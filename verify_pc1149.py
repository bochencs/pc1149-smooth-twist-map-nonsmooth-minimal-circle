"""Exact checks of the algebra for a separatrix replacement.

The Laurent identities are symbolic. The separate finite orbit tests cover
the specified range of periods. Analysis and the limiting construction
are arguments of the proof and are outside the scope of these checks.
"""
from itertools import product
from math import gcd


class Laurent:
    """Finite sums of integer multiples of monomials with signed exponents."""

    def __init__(self, terms):
        self.terms = {key: value for key, value in terms.items() if value}

    @staticmethod
    def constant(c):
        return Laurent({(): c})

    @staticmethod
    def variable(name, exponent=1):
        return Laurent({((name, exponent),): 1})

    def __add__(self, other):
        if isinstance(other, int):
            other = Laurent.constant(other)
        result = self.terms.copy()
        for key, value in other.terms.items():
            result[key] = result.get(key, 0) + value
        return Laurent(result)

    __radd__ = __add__

    def __neg__(self):
        return Laurent({m: -v for m, v in self.terms.items()})

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return other + (-self)

    def __mul__(self, other):
        if isinstance(other, int):
            other = Laurent.constant(other)
        result = {}
        for (m, c), (n, d) in product(self.terms.items(), other.terms.items()):
            powers = dict(m)
            for x, k in n:
                powers[x] = powers.get(x, 0) + k
            key = tuple(sorted((x, k) for x, k in powers.items() if k))
            result[key] = result.get(key, 0) + c * d
        return Laurent(result)

    __rmul__ = __mul__

    def reciprocal(self):
        if len(self.terms) != 1:
            raise ValueError("monomial required")
        ((powers, c),) = self.terms.items()
        if abs(c) != 1:
            raise ValueError("unit coefficient required")
        return Laurent({tuple((x, -k) for x, k in powers): c})


def variables(names):
    return tuple(Laurent.variable(n) for n in names.split())


def equal(label, lhs, rhs):
    residual = lhs - rhs
    if residual.terms:
        raise AssertionError((label, residual.terms))


def check_transit():
    a, eps, z, xi, eta, alpha, beta = variables("a eps z xi eta alpha beta")
    # z is a to the i-th power. The physical coordinates are rescaled
    # before and after a single step of the nonlinear saddle map.
    u = eps * z * xi
    v = z.reciprocal() * eta
    equal("scale product", u * v, eps * xi * eta)
    u_new = a * u * (1 + u * v * alpha)
    v_new = a.reciprocal() * v * (1 + u * v * beta)
    equal("scaled expanding update", u_new * (a * z * eps).reciprocal(),
          xi + eps * xi * xi * eta * alpha)
    equal("scaled contracting update", v_new * a * z,
          eta + eps * xi * eta * eta * beta)
    V, W, Vt, Ws = variables("V W Vt Ws")
    P, J = -Vt * W, V * Ws
    equal("entry scale", -P * Vt.reciprocal(), W)
    equal("exit scale", J * Ws.reciprocal(), V)
    equal("input periodicity", -(Vt * a.reciprocal()) * (W * a), P)
    equal("output periodicity", (V * a.reciprocal()) * (Ws * a), J)


def check_return():
    # b = partial_s P, c = partial_t P, d = partial_s J.
    # partial_t J = -b by the area identity.
    b, c, d, A = variables("b c d A")
    inv = b.reciprocal()
    x, y = -c * inv, inv
    z, w = -b + d * x, d * inv
    equal("return determinant", x * w - y * z, 1)
    kick = b * (A + A.reciprocal() - x - w)
    z, w = z + kick * x, w + kick * y
    equal("translated determinant", x * w - y * z, 1)
    equal("translated trace", x + w, A + A.reciprocal())
    for mu in (A, A.reciprocal()):
        slope = b * (mu - x)
        equal("horizontal eigenvector component", x + y * slope, mu)
        equal("vertical eigenvector component", z + w * slope, mu * slope)
    # The seam formula has matching first derivatives even though the
    # two branches are distinct. Matching of all orders uses the germs.
    equal("right seam derivative", c + b * A + b * A.reciprocal() - d, kick)
    equal("left seam derivative", c + b * A.reciprocal() + b * A - d, kick)


def check_slopes():
    # Horizontal components of the unstable and reversed stable axis
    # vectors are respectively h and k, both positive.
    a, A, p, m, h, k, right, left = variables("a A p m h k R L")
    inv = A.reciprocal()
    # p = W'(0) and m = -V'(0).
    equal("previous arc expanding component", a.reciprocal() * (a * p) * inv,
          p * inv)
    equal("previous arc contracting component", a * (-a.reciprocal() * m), -m)
    u, v = p * h, m * k
    xr, yr = A * u + v, A * u * right + v * left
    xl, yl = inv * u + v, inv * u * right + v * left
    equal("right slope error numerator", right * xr - yr, v * (right - left))
    equal("left slope error numerator", yl - left * xl, inv * u * (right - left))
    equal("slope separation numerator", yr * xl - yl * xr,
          u * v * (A - inv) * (right - left))


def check_action():
    # Let B(k) be the sum of action increments up to step k.
    # Each interval sum from h to h+k equals B(h+k)-B(h).
    b0, bq, bM, bsum, chart = variables("s0 sq sM sSum chart")
    difference = (bsum - bq) - (bM - b0)
    end_term = (bsum - bM + chart) - (bq - b0 + chart)
    equal("integral cancellation", difference - end_term, 0)
    # Product rule for the differentiated partition of unity.
    a, b, da, db, K, k = variables("a b da db K k")
    translated = ((a, da), (b, db), (1 - a - b, -da - db))
    equal("periodized translation", sum(d * K + c * k for c, d in translated), k)


def check_orbits():
    cases = 0
    for q in range(1, 25):
        for p in range(q):
            if gcd(p, q) != 1:
                continue
            r = (-pow(p, -1, q)) % q if q > 1 else 0
            for m in (24, 26, 30):
                M = m * q + r
                if (-r * p - 1) % q or gcd(q, M) != 1:
                    raise AssertionError("incorrect adjacent gap")
                order = [(q * i) % M for i in range(M)]
                if len(set(order)) != M:
                    raise AssertionError("disconnected endpoint cycle")
                step = (M * p + 1) // q
                if any(order[(i + step) % M] != (j + 1) % M
                       for i, j in enumerate(order)):
                    raise AssertionError("incorrect cyclic order of the dynamics")
                cases += 1
    return cases


def main():
    check_transit()
    check_return()
    check_slopes()
    check_action()
    cases = check_orbits()
    print("Exact Laurent identities passed.")
    print(f"Endpoint cycle and rotation tests passed for {cases} cases.")


if __name__ == "__main__":
    main()
