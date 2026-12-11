using Test
include(joinpath(@__DIR__,"query.jl"))
const SC = SpectralCatalogue

# Independent check. Restrict to a basis of the selected rows, enumerate
# all right-hand sides on the basis, and check the remaining rows directly.
function check_rows(name,ids)
    data = row_problem(name)
    A = [data.rows[i][j] for i in ids, j in 1:data.m]
    _,_,basis = SC.elimination(permutedims(A))
    base = SC.multiple_rhs(A[basis,:],data.target)
    expected = [d for d in base.rhs if all(i ->
        sum(A[i,j]*d[h] for (h,j) in enumerate(base.pivots)) in data.target,axes(A,1))]
    q = row_solution(name,reverse(ids))
    @test length(expected) == length(q.rhs)
    if !isempty(expected)
        @test base.R == q.R && base.pivots == q.pivots
        @test Set(expected) == Set(q.rhs)
    end
    q
end

@testset "On-demand coefficients" begin
    @test length(check_rows("3_tripotent",[1,6,8,12]).rhs)==14
    for (name,N) in [("4_tripotent",40),("5_tripotent",121),("6_tripotent",364),
                     ("4_quadripotent",85),("5_quadripotent",341)]
        d = row_problem(name)
        @test length(d.rows)==N
        @test length(check_rows(name,[1]).pivots)==1
        check_rows(name,collect(1:d.m+2))
        unitids = findall(r -> count(!iszero,r)==1,d.rows)
        @test length(check_rows(name,unitids).rhs)==length(d.units)^d.m
        unitplus = sort(union(unitids,[1]))
        check_rows(name,unitplus)
        @test !isempty(check_rows(name,[i for (i,r) in enumerate(d.rows) if sum(r) in d.target]).rhs)
        @test isempty(check_rows(name,1:N).rhs)
        @test occursin("\\varnothing",sprint(io->write_solution(io,name,1:N)))
        @test !occursin("representative",sprint(io->write_solution(io,name,[1])))
        @test_throws ArgumentError row_solution(name,Int[])
        @test_throws ArgumentError row_solution(name,[1,1])
        @test_throws ArgumentError row_solution(name,[0])
        @test_throws ArgumentError row_solution(name,[N+1])
    end
    for name in ["4_tripotent","5_tripotent","4_quadripotent"]
        p=row_problem(name)
        i=findnext(x->all(!iszero,x),p.rows,2)
        t=group_queries(name,[[i],[1],[length(p.rows)]])
        @test length(t.groups)==1 && length(only(t.groups).members)==2
        @test length(t.zmc)==1 && isempty(t.ns)
    end
end
