# Main results
# The 14 main results. Each pair gives a problem name and its usual access method.
# Use query.jl for a chosen support of a large problem. The generic instances
# reproduce the labelled support calculations, not all specializations.
const main_problems = (
    "2_cubic_example_3_5" => :catalogue,
    "3_cubic" => :generic,
    "3_quadratic" => :generic,
    "4_quadratic" => :generic,
    "2_quadripotent" => :catalogue,
    "3_quadripotent" => :catalogue,
    "4_quadripotent" => :query,
    "5_quadripotent" => :query,
    "2_tripotent" => :catalogue,
    "3_tripotent" => :catalogue,
    "4_tripotent" => :query,
    "5_tripotent" => :query,
    "6_tripotent" => :query,
    "4_involutive" => :catalogue,
)

const catalogue_titles = Dict(
    "2_cubic" => "Cubicity for two commuting cubic matrices",
    "2_quadripotent" => "Quadripotency for two commuting quadripotents",
    "2_tripotent" => "Tripotency of linear combinations of two commuting tripotent matrices",
    "3_quadripotent" => "Quadripotency for three commuting quadripotents",
    "3_tripotent" => "Tripotency for three commuting tripotents",
    "4_involutive" => "Tripotency for four commuting involutions",
)

function two_tripotent_statement(spectrum)
    raw"Let $A_1,A_2\in\mathbb C^{n\times n}$ be nonzero commuting tripotent matrices. " *
    raw"We determine all $(c_1,c_2)\in(\mathbb C^\times)^2$ for which $c_1A_1+c_2A_2$ is tripotent. " *
    raw"For this purpose, we take $`\Lambda_1=\Lambda_2=\Gamma=" * spectrum * raw"`$."
end

function two_tripotent_rows()
    raw"Let $\mathcal R$ denote the set of joint eigenvalue pairs of $A_1$ and $A_2$. " *
    raw"Since $\Gamma=-\Gamma$, opposite rows yield the same condition on the coefficients. " *
    raw"The row $(0,0)$ imposes no restriction. " *
    raw"Thus, the eight nonzero rows in $\Gamma^2$ yield the following four representatives."
end

function two_tripotent_support()
    raw"Let $S$ be the set of indices $j$ for which $r_j$ or $-r_j$ belongs to $\mathcal R$. " *
    raw"Then $c_1A_1+c_2A_2$ is tripotent if and only if the equations indexed by $S$ hold simultaneously. " *
    raw"We denote the set of admissible pairs by $F(S)$."
end

function two_tripotent_zmc(a, b)
    "The systems with a zero column are $(a.label) and $(b.label). " *
    "Both are feasible, but they require $(a.condition) and $(b.condition), respectively."
end

function two_tripotent_ns(labels)
    "The following systems have no admissible solution.\n\n```math\n" * labels * ".\n```"
end

function two_tripotent_group_intro(groups)
    total = sum(g -> length(g.members), groups; init=0)
    n = length(groups)
    words = ("one", "two", "three", "four", "five", "six", "seven", "eight", "nine")
    number = 1 <= n <= length(words) ? words[n] : count_text(n)
    "The $(count_text(total)) feasible systems with no zero column form $number groups. " *
    "An asterisk indicates that every system in the group is overdetermined."
end

function generic_instance(m, d)
    # Encode the generic minors as in the reference verification. A determinant
    # monomial uses at most one root per column; the exponent digits separate
    # the monomials and the base exceeds the sum of their coefficient magnitudes.
    base = big(nextpow(2, factorial(m + 1) + 2))
    alphabets = [[base^(t * (d + 1)^j) for t in 1:d] for j in 0:m]
    return alphabets[1:m], alphabets[end], [1]
end

# Keep the historical 47-group benchmark "2_cubic" separate from the 59
# groups of Example 3.5. Alphabet order determines the equation numbers.
function problem(name; with_units=false)
    T = Rational{Int}[1,0,-1]
    I = Rational{Int}[1,-1]
    D = Eis[ω,ω^2,1,0]
    U = Eis[1,ω,ω^2]
    data = if name == "2_cubic_example_3_5"
        ([[1,2,3], [10,11,12]], [12,13,14], [1])
    elseif name == "3_cubic_example_3_12_a"
        ([[1,2,3], [10,12,14], [20,24,28]], [52,56,60], [1])
    elseif name == "3_cubic_example_3_12_b"
        ([[1,2,3], [10,12,14], [-36,-32,-28]], [-4,0,4], [1])
    elseif name in ("2_cubic_generic", "3_cubic_generic", "3_quadratic_generic", "4_quadratic_generic",
                    "3_cubic", "3_quadratic", "4_quadratic")
        generic_instance(parse(Int, first(split(name,'_'))), occursin("cubic",name) ? 3 : 2)
    elseif name == "2_cubic"
        ([[1,2,4], [7,11,16]], [8,13,20], [1])
    elseif name in ("4_involutive", "5_involutive")
        (fill(I, parse(Int, first(split(name, '_')))), T, I)
    elseif name in ("2_tripotent","3_tripotent","4_tripotent","5_tripotent","6_tripotent")
        (fill(T, parse(Int, first(split(name, '_')))), T, I)
    elseif name in ("2_quadripotent","3_quadripotent","4_quadripotent","5_quadripotent")
        (fill(D, parse(Int, first(split(name, '_')))), D, U)
    else
        throw(ArgumentError("unknown example: $name"))
    end
    with_units ? data : (data[1], data[2])
end

# Literature comparisons
# Fixed spectra and support restrictions for the literature comparisons.
# Within a year the letters follow the alphabetical order of the filenames.
# P idempotent, V involutive, T tripotent, D quadripotent, X identity, Z zero.
# In PP_T the two inputs are P and P and the target is T.
# Restrictions refer to feasible systems without a zero column. A missing
# restriction keeps all such systems. An empty list keeps none. Some additional
# hypotheses concern the matrices themselves and must be checked separately.
const literature_problems = Dict(
    # J. K. Baksalary, O. M. Baksalary.
    "2000" => (
        page = "2000, Idempotency of linear combinations of two idempotent matrices.md",
        fixed = Dict{Symbol,Symbol}(:G => :PP_P),
        retained = Dict{Symbol,Vector{Int}}(:G => Int[4; 5; 6]),
        variable = nothing,
        conditions = "Distinct nonzero idempotents over C. The characteristic-two example is separate.",
    ),
    # J. K. Baksalary, O. M. Baksalary, G. P. H. Styan.
    "2002" => (
        page = "2002, Idempotency of linear combinations of an idempotent matrix and a tripotent matrix.md",
        fixed = Dict{Symbol,Symbol}(:G => :PT_P),
        retained = Dict{Symbol,Vector{Int}}(),
        variable = nothing,
        conditions = "Theorem 1 needs both signs of the tripotent (systems 7,9,13,18,22). The reductions allow a signed idempotent. Check the Hermitian hypotheses separately.",
    ),
    # C. Coll, N. Thome.
    "2003" => (
        page = "2003, Oblique projectors and group involutory matrices.md",
        fixed = Dict{Symbol,Symbol}(:G => :PP_T),
        retained = Dict{Symbol,Vector{Int}}(:G => collect(4:7)),
        variable = nothing,
        conditions = "Distinct nonzero commuting idempotents.",
    ),
    # J. K. Baksalary, O. M. Baksalary, H. Özdemir.
    "2004a" => (
        page = "2004, A note on linear combinations of commuting tripotent matrices.md",
        fixed = Dict{Symbol,Symbol}(:G => :TT_T, :P => :PP_T),
        retained = Dict{Symbol,Vector{Int}}(:G => Int[5:10; 12; 14], :P => collect(4:7)),
        variable = nothing,
        conditions = "Exclude equality up to sign for the tripotents and equality for the idempotents.",
    ),
    # O. M. Baksalary.
    "2004b" => (
        page = "2004, Idempotency of linear combinations of three idempotent matrices, two of which are disjoint.md",
        fixed = Dict{Symbol,Symbol}(:G => :PPP_P),
        retained = Dict{Symbol,Vector{Int}}(:G => Int[14; 18; 21; 44; 46; 47; 50; 53; 55; 59; 62; 89]),
        variable = nothing,
        conditions = "The second and third idempotents have zero product. Impose the Hermitian conditions when required.",
    ),
    # J. K. Baksalary, O. M. Baksalary.
    "2006" => (
        page = "2006, When is a linear combination of two idempotent matrices the group involutory matrix.md",
        fixed = Dict{Symbol,Symbol}(:G => :PP_T),
        retained = Dict{Symbol,Vector{Int}}(),
        variable = nothing,
        conditions = "Equality of the two idempotents is allowed.",
    ),
    # O. M. Baksalary, J. Benítez.
    "2007" => (
        page = "2007, Idempotency of linear combinations of three idempotent matrices, two of which are commuting.md",
        fixed = Dict{Symbol,Symbol}(:G => :PPP_P),
        retained = Dict{Symbol,Vector{Int}}(),
        variable = nothing,
        conditions = "Permute each coefficient with its input in Theorem 1.",
    ),
    # O. M. Baksalary, J. Benítez.
    "2008a" => (
        page = "2008, On linear combinations of two commuting hypergeneralized projectors.md",
        fixed = Dict{Symbol,Symbol}(:G => :DD_D),
        retained = Dict{Symbol,Vector{Int}}(:G => collect(6:15)),
        variable = nothing,
        conditions = "Exclude scalar multiples. The fourth-power test must be supplemented by the Hermitian test on the cube.",
    ),
    # M. Sarduvan, H. Özdemir.
    "2008b" => (
        page = "2008, On linear combinations of two tripotent, idempotent, and involutive matrices.md",
        fixed = Dict{Symbol,Symbol}(:T => :VV_T, :I => :VV_P, :V => :TT_V, :W => :VV_V, :P => :PP_V),
        retained = Dict{Symbol,Vector{Int}}(:T => Int[3], :I => Int[5; 6; 9:14], :V => Int[5; 7:10], :W => Int[]),
        variable = nothing,
        conditions = "Theorems 2.1–2.4 exclude equality up to sign. Theorem 2.5 allows equality.",
    ),
    # H. Özdemir, M. Sarduvan, A. Y. Özban, N. Güler.
    "2009" => (
        page = "2009, On idempotency and tripotency of linear combinations of two commuting tripotent matrices.md",
        fixed = Dict{Symbol,Symbol}(:G => :TT_T, :I => :TT_P),
        retained = Dict{Symbol,Vector{Int}}(:G => Int[5:10; 12; 14], :I => Int[9:14; 16:19; 21; 22; 23; 25; 26; 28:36; 39; 42; 45; 47; 50; 51; 54; 56; 57; 58; 60; 64; 69; 74; 77; 78; 80; 81; 88; 89; 104; 123; 129; 154]),
        variable = nothing,
        conditions = "The two tripotents are distinct up to sign.",
    ),
    # C. Deng, D. S. Cvetković-Ilić, Y. Wei.
    "2012a" => (
        page = "2012, Properties of the combinations of commutative idempotents.md",
        fixed = Dict{Symbol,Symbol}(:P => :PP_P, :G => :PPP_P),
        retained = Dict{Symbol,Vector{Int}}(),
        variable = nothing,
        conditions = "Commuting idempotents only. Invertibility also depends on the zero row.",
    ),
    # C. Xu, R. Xu.
    "2012b" => (
        page = "2012, Tripotency of a linear combination of two involutory matrices and a tripotent matrix that mutually commute.md",
        fixed = Dict{Symbol,Symbol}(:V => :VVV_T, :S => :VVT_T),
        retained = Dict{Symbol,Vector{Int}}(:S => Int[7; 10; 12; 13; 15; 17; 19; 21:25; 27; 29; 31:38; 40:48; 50:57; 59; 60; 62]),
        variable = nothing,
        conditions = "V uses an involutive third input. S needs zero and a nonzero third level. Include the 2015 corrigendum.",
    ),
    # M. Tošić.
    "2014" => (
        page = "2014, On some linear combinations of commuting involutive and idempotent matrices.md",
        fixed = Dict{Symbol,Symbol}(:I => :VV_P, :P => :PP_V, :G => :XPP_V),
        retained = Dict{Symbol,Vector{Int}}(:I => Int[5; 6; 9:14], :G => Int[5; 8; 12; 14]),
        variable = :K,
        conditions = "Include the identity column in G. The variable k-potency conditions use the prescribed target.",
    ),
    # T. Petik, M. Uç, H. Özdemir.
    "2015a" => (
        page = "2015, Generalized quadraticity of linear combination of two generalized quadratic matrices.md",
        fixed = Dict{Symbol,Symbol}(:P => :PP_P, :I => :VV_P, :W => :VV_V, :V => :PP_V),
        retained = Dict{Symbol,Vector{Int}}(:P => Int[4; 5; 6], :I => Int[5; 6; 9:14], :W => Int[]),
        variable = :Q,
        conditions = "Work on the range of the common idempotent. Distinct nonzero normalized idempotents in Theorem 2.1. Include degeneracies in Corollary 2.5.",
    ),
    # C. Xu.
    "2015b" => (
        page = "2015, On the idempotency, involution and nilpotency of a linear combination of two matrices.md",
        fixed = Dict{Symbol,Symbol}(:N => :PP_Z, :Z => :PT_Z, :I => :TV_P, :V => :TV_V),
        retained = Dict{Symbol,Vector{Int}}(),
        variable = nothing,
        conditions = "N and Z have target zero. Normalize the first coefficient to one.",
    ),
    # M. Uç, H. Özdemir, A. Y. Özban.
    "2015c" => (
        page = "2015, On the quadraticity of linear combinations of quadratic matrices.md",
        fixed = Dict{Symbol,Symbol}(:P => :PP_P, :W => :PP_V, :I => :PV_P, :V => :PV_V, :J => :VV_P, :K => :VV_V),
        retained = Dict{Symbol,Vector{Int}}(:P => Int[4; 5; 6], :W => Int[6], :I => Int[7; 8], :V => Int[7; 8; 13; 14], :J => Int[8; 11:14], :K => Int[2]),
        variable = :Q,
        conditions = "Both roots of each input must occur. Distinct involutions can be opposite.",
    ),
    # M. Uç, T. Petik, H. Özdemir.
    "2016" => (
        page = "2016, The generalized quadraticity of linear combinations of two commuting quadratic matrices.md",
        fixed = Dict{Symbol,Symbol}(:V => :VV_T),
        retained = Dict{Symbol,Vector{Int}}(:V => Int[3]),
        variable = :Q,
        conditions = "Use the block conditions on the auxiliary idempotent. Both input roots occur in Theorem 2.2. V excludes equality up to sign.",
    ),
    # E. Kişi, M. Sarduvan, H. Özdemir, N. Kalaycı.
    "2021" => (
        page = "2021, On the spectrum of linear combinations of finitely many diagonalizable matrices that mutually commute.md",
        fixed = Dict{Symbol,Symbol}(:D => :DD_D, :T => :TTT_T, :V => :VVVV_T),
        retained = Dict{Symbol,Vector{Int}}(),
        variable = :C,
        conditions = "Use the original order of the cubic roots. Transform coefficients with the signed permutations of the inputs.",
    ),
    # T. Petik, H. Özdemir, B. T. Gökmen.
    "2022" => (
        page = "2022, Notes on the quadraticity of linear combinations of a cubic matrix and a quadratic matrix that commute.md",
        fixed = Dict{Symbol,Symbol}(:P => :PT_P, :B => :PP_P, :I => :TV_P, :V => :VV_P),
        retained = Dict{Symbol,Vector{Int}}(:B => Int[4; 5; 6], :V => Int[5; 6; 9:14]),
        variable = :C,
        conditions = "Missing roots are allowed. Catalogue P reverses the coefficient order to (b,a).",
    ),
    # T. Demirkol, İ. G. Ünlütürk.
    "2025" => (
        page = "2025, On quadraticity of linear combinations of two essentially cubic matrices that commute.md",
        fixed = Dict{Symbol,Symbol}(),
        retained = Dict{Symbol,Vector{Int}}(),
        variable = :C,
        conditions = "Both cubics attain all three roots. Check the prescribed block order and target on the occupied support.",
    ),
)
function literature_alphabet(c)
    c == 'P' && return [1, 0]
    c == 'V' && return [1, -1]
    c == 'T' && return [1, 0, -1]
    c == 'X' && return [1]
    c == 'Z' && return [0]
    throw(ArgumentError("unsupported alphabet $c"))
end

"""Get ordered inputs, target and U for a fixed catalogue on a comparison page.

Example: catalogue(literature_problem("2000", :G)...). This computes the full
catalogue before imposing the paper's restrictions. For variable roots the
page specifies the row tests and which roots must occur.
"""
function literature_problem(id::AbstractString, label::Symbol)
    haskey(literature_problems, id) || throw(ArgumentError("unknown publication $id"))
    entry = literature_problems[id]
    label === entry.variable && throw(ArgumentError("supply the roots to catalogue as specified on the page for $id"))
    haskey(entry.fixed,label) || throw(ArgumentError("no fixed catalogue $label for $id"))
    code = entry.fixed[label]
    code == :DD_D && return problem("2_quadripotent"; with_units=true)
    left,right = split(string(code),'_')
    U = all(c -> c in ('T','V'),left*right) ? [1,-1] : [1]
    return [literature_alphabet(c) for c in left], literature_alphabet(only(right)), U
end

# User-defined problem
"""Ordered input spectra, target and common multipliers. Edit a copy for a new problem."""
function custom_problem()
    spectra = [[1, 0], [1, 0]]
    target = [1, 0]
    multipliers = [1]
    return spectra, target, multipliers
end
