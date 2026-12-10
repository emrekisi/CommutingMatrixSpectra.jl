# Confirmed no-solution system numbers, in increasing disjoint intervals.
struct NoSolutionIndex{I<:Integer}
    ranges::Vector{UnitRange{I}}
end

function Base.in(number::Integer, ns::NoSolutionIndex)
    i = searchsortedlast(ns.ranges, number:number; by=first)
    i > 0 && number <= last(ns.ranges[i])
end

function record_ns!(ns, lo, hi)
    lo > hi && return
    if !isempty(ns.ranges) && last(ns.ranges[end]) + 1 == lo
        ns.ranges[end] = first(ns.ranges[end]):hi
    else
        push!(ns.ranges, lo:hi)
    end
end

# Column d gives binomial(N-row,d) for formula (3). Extend only to a visited
# intersection level; the direct levels already enumerate consecutive numbers.
function extend_ranks!(columns::Vector{Vector{I}}, n) where I
    if isempty(columns)
        push!(columns, [I(n-i) for i in 1:n])
        return
    end
    previous = columns[end]
    values = zeros(I,n)
    for i in n-1:-1:1
        values[i] = values[i+1] + previous[i+1]
    end
    push!(columns,values)
end

function candidate_number(columns, upper, ids)
    num = upper
    k = length(ids)
    for p in 1:k
        num -= columns[k-p+1][ids[p]]
    end
    num
end

function rejected_parent(ns::NoSolutionIndex{I}, columns, ids, right_number) where I
    k = length(ids)
    # The right parent deletes position k-1. Moving the deletion from h+1
    # to h changes just one summand in the lexicographic system number.
    num = I(right_number)
    for h in k-2:-1:1
        terms = columns[k-h]
        num += terms[ids[h]] - terms[ids[h+1]]
        num in ns && return true
    end
    false
end

# Merge the ordered member lists already held by the groups. Each cursor
# ends at the preceding level, even if later batches append to that group.
function each_level_member(visit, groups, level)
    heads = Tuple{BigInt,Int,Int,Int}[]
    for (g,group) in enumerate(groups)
        members = group.members
        length(members[end].ids) == level || continue
        p = something(findlast(v -> length(v.ids) < level, members),0) + 1
        push!(heads,(members[p].num,g,p,length(members)))
    end
    sort!(heads)  # Initially a min-heap; thereafter only its root advances.
    while !isempty(heads)
        _,g,p,stop = heads[1]
        members = groups[g].members
        member = members[p]
        next = p < stop ? (members[p+1].num,g,p+1,stop) : pop!(heads)
        if !isempty(heads)
            i = 1
            while 2i <= length(heads)
                child = 2i
                if child < length(heads) && heads[child+1][1] < heads[child][1]
                    child += 1
                end
                next[1] <= heads[child][1] && break
                heads[i] = heads[child]
                i = child
            end
            heads[i] = next
        end
        visit(g,member)
    end
end

struct Candidate
    ids::Tuple{Vararg{Int}}
    left::Tuple{Int,Int}  # group and representative-to-member action
    right::Tuple{Int,Int}
end

function each_intersection_candidate(visit, groups, k, ns, columns)
    siblings = Tuple{Int,Member}[]
    function join_siblings!()
        for i in 1:length(siblings)-1, j in i+1:length(siblings)
            g,left = siblings[i]
            h,right = siblings[j]
            ids = (left.ids...,right.ids[end])
            rejected_parent(ns,columns,ids,right.num) && continue
            visit(Candidate(ids,(g,left.action),(h,right.action)))
        end
        empty!(siblings)
    end
    each_level_member(groups,k-1) do g,member
        if !isempty(siblings)
            first_ids = siblings[1][2].ids
            all(i -> first_ids[i] == member.ids[i],1:k-2) || join_siblings!()
        end
        push!(siblings,(g,member))
    end
    join_siblings!()
end
