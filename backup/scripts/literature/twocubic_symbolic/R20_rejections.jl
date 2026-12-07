# Exact certificates for each nonsufficient source item, with both orientations
# where interchange of the first two roots is a symmetry of the printed item.
# julia R20_rejections.jl path/to/R20_check.jl
base=isempty(ARGS) ? joinpath(@__DIR__,"..","twocubic","R20_check.jl") : abspath(ARGS[1])
include(base)
const WITNESSES=[
    (9,(1,4,0),(-2,1,0),0,1,0x10b),
    (11,(-3,-2,0),(-3,2,0),-6,0,0x10a),
    (20,(1,2,0),(3,2,0),0,7,0x113),
    (30,(-3,-2,0),(-1,1,0),-3,-1,0x08c)
]
function audit(k,A,B,h,l,m)
    vals=unique([A[i]+B[j] for i in 1:3 for j in 1:3 if occupied(m,i,j)])
    hit=unique(sort([i for (j,i,sup) in clause_masks(A,B,1,1,h,l) if k==j && (m & sup)==m]))
    @assert !isempty(hit) && any(s->s!=h && s!=l,vals)
    println(k,"\t",join(hit,","),"\t",id(m),"\t",join((h,l),","),"\t",join(sort!(vals),","));return hit
end
println("item\tindex\tmask\tclaimed_roots\tactual_spectrum")
for (k,A,B,h,l,m) in WITNESSES
    first=audit(k,A,B,h,l,m)
    Ap,Bp,mp=permute_instance(A,B,m,(2,1,3),(1,2,3))
    second=audit(k,Ap,Bp,h,l,mp)
    @assert union(first,second)==[1,2] || sort!(union(first,second))==[1,2]
end
@assert audit(25,(11//4,7//4,3//4),(5,4,0),19//4,23//4,0x055)==[2]
