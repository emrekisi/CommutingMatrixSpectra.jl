# Independent pointwise translation of the 34 tests in Demirkol--Unluturk,
# Axioms 14 (2025), 848, Theorem 8, doi:10.3390/axioms14110848.
# An input supplies the scalar values on a joint eigenspace. One of the two
# choices of the FIRST spectrum's p/q indices must work for ALL its rows.

function scalar_clause(branch, c1, c2, c3, c4, c5, p, q, s, t, u, v, dx, dy, k, ui)
    if branch == 1
        return c1 == 0 &&
               c3 ==-c2*dy - k*u*s &&
               c4 ==-s*(c2 + k*u) &&
               c5 ==-c3
    elseif branch == 2
        return c3 ==-v*(c1 + k*s) - c2*dy &&
               c4 == c1*dx - s*(c2 + k*v) &&
               c5 ==-c1*dx + c2*dy + k*v*s
    elseif branch == 3
        return c1 ==-k*s &&
               c4 ==-s*(c2 + k*u) &&
               c5 == c2*dy + k*u*s &&
               c3 ==-c2*dy
    elseif branch == 4
        return c3 ==-c1*u &&
               c4 ==-c2*t &&
               c5 == 0 &&
               - c1*dx + c2*dy ==-k*v*s
    elseif branch == 5
        return c1 ==-k*s &&
               c3 ==-c2*dy &&
               c4 ==-c2*t &&
               c5 == 0
    elseif branch == 6
        return c4 ==-c2*t &&
               c5 == 0 &&
               c3 ==-u*(c1 + k*t) &&
               c1*dx - c2*dy == k*(v*s - u*t) != 0
    elseif branch == 7
        return c3 ==-u*(c1 + k*t) &&
               c4 ==-c2*t &&
               c5 == 0 &&
               c1*dx == c2*dy &&
               u*t == v*s
    elseif branch == 8
        return c1 ==-k*s &&
               c3 == k*s*u &&
               c4 ==-c2*t &&
               c2*dy ==-k*u*s &&
               c5 == 0
    elseif branch == 9
        return c1 ==-k*s &&
               c2 ==-k*u &&
               c3 == k*s*u &&
               c4 == k*u*t &&
               c5 == 0
    elseif branch == 10
        return c1 ==-k*t &&
               c2 ==-k*u &&
               c5 == 0 &&
               c4 == k*u*t - c3
    elseif branch == 11
        return c4 ==-u*(c1 + k*s) - c2*s - c3 &&
               c5 == 0 &&
               - c1*dx - c2*dy == k*(s*u - v*t) != 0
    elseif branch == 12
        return c5 == 0 &&
               c4 ==-u*(c1 + k*s) - c2*s - c3 &&
               c1*(-dx) == c2*dy &&
               u*s == v*t
    elseif branch == 13
        return c1 ==-k*s &&
               c2 ==-k*u &&
               c5 == 0 &&
               c4 == k*u*s - c3
    elseif branch == 14
        return c3 ==-c1*v &&
               c5 == 0 &&
               c4 ==-c2*s &&
               - c1*dx + c2*dy == k*u*t
    elseif branch == 15
        return c4 ==-c2*s &&
               c1 ==-k*t &&
               c3 == c2*dy &&
               c5 == 0
    elseif branch == 16
        return c1 ==-k*t &&
               c2 ==-k*u &&
               c3 ==-k*u*dy &&
               c4 == k*u*s &&
               c5 == 0
    elseif branch == 17
        return c4 ==-c2*s &&
               c5 == 0 &&
               c3 ==-v*(c1 + k*s) &&
               - c1*dx + c2*dy == k*(t*u - v*s) != 0
    elseif branch == 18
        return c3 ==-v*(c1 + k*s) &&
               c4 ==-c2*s &&
               c5 == 0 &&
               c1*dx == c2*dy &&
               v*s == u*t
    elseif branch == 19
        return c2 ==-k*v &&
               c3 ==-c1*u &&
               c4 == k*v*s &&
               c1*dx == k*v*s &&
               c5 == 0
    elseif branch == 20
        return c1 ==-k*t &&
               c2 ==-k*u &&
               c3 ==-k*u*dy &&
               c4 ==-k*u*s &&
               c5 == 0
    elseif branch == 21
        return c2 == 0 &&
               c3 ==-u*(c1 + k*t) &&
               c4 ==-c1*dx - k*u*t &&
               c5 == c1*dx + k*u*t
    elseif branch == 22
        return c1 == c2 == 0 &&
               c5 ==-c3 ==-c4
    elseif branch == 23
        return c1 == c2 == 0 &&
               c4 ==-k*u*s &&
               c5 ==-c3 ==-c4
    elseif branch == 24
        return c2 == 0 &&
               c3 ==-v*(c1 + k*s) &&
               c4 == c1*dx - k*v*s &&
               c5 ==-c4
    elseif branch == 25
        return c2 == 0 &&
               c3 ==-u*(c1 + k*t) &&
               c4 ==-k*v*s &&
               c5 ==-c4 &&
               c1*dx == k*(v*s - t*ui) != 0
    elseif branch == 26
        return c1 == c2 == 0 &&
               c3 ==-k*u*t &&
               c4 ==-k*v*s &&
               c5 ==-c4 &&
               v*s == t*u
    elseif branch == 27
        return c1 == c2 == 0 &&
               c4 ==-k*u*s &&
               c5 ==-c4 ==-c3
    elseif branch == 28
        return c3 ==-u*(c1 + k*t) + c2*dy &&
               c4 ==-c1*dx - t*(c2 + k*u) &&
               c5 == c1*dx - c2*dy + k*u*t
    elseif branch == 29
        return c3 ==-v*(c1 + k*s) &&
               c4 ==-s*(c2 + k*v) &&
               c5 == k*v*s &&
               - c1*dx + c2*dy == k*(u*t - s*v)
    elseif branch == 30
        return c2 ==-k*v &&
               c3 ==-v*(c1 + k*s) &&
               c4 == c1*dx &&
               c5 ==-c1*dx + k*v*s
    elseif branch == 31
        return c3 ==-v*(c1 + k*s) &&
               c4 ==-c2*s &&
               c5 == 0 &&
               - c1*dx + c2*dy == k*(u*t - v*s) != 0
    elseif branch == 32
        return c3 ==-v*(c1 + k*s) &&
               c4 ==-c2*s &&
               c5 == 0 &&
               c1*dx == c2*dy &&
               v*s == u*t
    elseif branch == 33
        return c1 ==-k*t &&
               c2 ==-k*u &&
               c5 == 0 &&
               c3 ==-k*u*dy &&
               c4 == k*u*s
    elseif branch == 34
        return c2 == 0 &&
               c5 ==-c4 &&
               c3 ==-v*(c1 + k*s) &&
               c4 == c1*dx - k*v*s
    end
    throw(ArgumentError("unrecognized branch"))
end

function row_clause(branch, p, q, s, t, u, v, dx, dy, x, y, left, right)
    if branch == 1
        return y == s*right + dy*(left - 1) &&
               x*y == s*u*(left + right - 1)
    elseif branch == 2
        return x == v*left + dx*(1 - right) &&
               y == s*right + dy*(left - 1) &&
               left + right == 1 + left*right
    elseif branch == 3
        return y == dy*(left - 1) + s*right &&
               x*y == s*(x + u*(right - 1))
    elseif branch == 4
        return dx*x*y ==-v*s*(x - u*left) &&
               dy*x*y == v*s*(y - t*right)
    elseif branch == 5
        return y == dy*left + t*right &&
               x*y == s*x
    elseif branch == 6
        return dx*x*y == (u*t - v*s)*x + p*q*dy*left &&
               dy*x*y == u*t*dy*left + (v*s - u*t)*(y - t*right)
    elseif branch == 7
        return dy*(x - u*left) + dx*(y - t*right) == 0 &&
               x*y == u*t*left
    elseif branch == 8
        return dy*x*y == s*dy*(x - u*left) + s*u*(y - t*right)
    elseif branch == 9
        return x*y == s*x + u*(y - dy*left - t*right)
    elseif branch == 10
        return x*y == u*y + t*(x - u*left) &&
               left == right
    elseif branch == 11
        return dx*x*y == p*q*dy*left + (u*t - s*v)*x &&
               dy*x*y == s*t*dx*right + (s*v - u*t)*y &&
               left == right
    elseif branch == 12
        return x*y == u*s*left &&
               left == right
    elseif branch == 13
        return x*y == u*y + s*(x - u*left) &&
               left == right
    elseif branch == 14
        return dx*x*y == u*t*(x - v*left) &&
               dy*x*y ==-u*t*(y - s*right)
    elseif branch == 15
        return y ==-dy*left + s*right &&
               x*y == t*x
    elseif branch == 16
        return x*y == t*x + u*(y - s*right) + u*dy*left
    elseif branch == 17
        return dx*x*y == (u*t - s*v)*x + p*q*dy*left &&
               dy*x*y == v*dy*s*left + (v*s - t*u)*(y - s*right)
    elseif branch == 18
        return dy*(x - v*left) + dx*(y - s*right) == 0 &&
               x*y == v*s*left
    elseif branch == 19
        return dx*x*y == dx*v*(y - s*right) - v*s*(x - u*left)
    elseif branch == 20
        return x*y == t*x + u*(y + dy*left - s*right)
    elseif branch == 21
        return x == u*left + dx*(right - 1) &&
               x*y == u*t*(left + right - 1)
    elseif branch == 22
        return x*y == 0 &&
               left + right == 1
    elseif branch == 23
        return x*y == u*s*(left + right - 1)
    elseif branch == 24
        return x == v*left - dx*(right - 1) &&
               x*y == v*s*(left + right - 1)
    elseif branch == 25
        return dx*x*y == (t*u - v*s)*x + u*v*dy*left + dx*v*s*(right - 1)
    elseif branch == 26
        return x*y == t*u*(left + right - 1)
    elseif branch == 27
        return x*y == 0 &&
               left + right == 1
    elseif branch == 28
        return x == u*left + dx*(right - 1) &&
               y == t*right - dy*(left - 1) &&
               left + right == 1 + left*right
    elseif branch == 29
        return x == u*left + dx*(right - 1) &&
               y == t*right - dy*(left - 1) &&
               left + right == 1 + left*right
    elseif branch == 30
        return x == v*left - dx*(right - 1) &&
               x*y == v*(y - s*(left - 1))
    elseif branch == 31
        return dx*x*y == (u*t - v*s)*x + p*q*dy*left &&
               dy*x*y == (v*s - u*t)*y + dx*t*s*right &&
               left == right
    elseif branch == 32
        return x*y == v*s*left &&
               left == right
    elseif branch == 33
        return x*y == t*(x - u*left) + u*y &&
               left == right
    elseif branch == 34
        return x == v*left - dx*(right - 1) &&
               x*y == v*s*(left + right - 1)
    end
    throw(ArgumentError("unrecognized branch"))
end
