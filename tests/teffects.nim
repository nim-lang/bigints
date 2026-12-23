# The effects of the public API, checked at compile time: each proc below
# fails to compile if the call it wraps can raise more than it lists.
# The forward declarations of `succ`, `inc` and `dec` once had no raises
# list, which made everything that reaches them (`shr`, and through it the
# division) look like it could raise `Exception`.
import bigints

let
  a = 17.initBigInt
  b = 5.initBigInt
  m = 7.initBigInt

proc shrNoRaise(): BigInt {.raises: [].} = a shr 1
proc divNoRaise(): BigInt {.raises: [].} = a div b
proc modNoRaise(): BigInt {.raises: [].} = a mod b
proc divmodNoRaise(): tuple[q, r: BigInt] {.raises: [].} = divmod(a, b)
proc gcdNoRaise(): BigInt {.raises: [].} = gcd(a, b)
proc succNoRaise(): BigInt {.raises: [].} = succ(a)
proc predNoRaise(): BigInt {.raises: [].} = pred(a)
proc invmodRaisesValueError(): BigInt {.raises: [ValueError].} = invmod(a, m)
proc powmodRaisesValueError(): BigInt {.raises: [ValueError].} = powmod(a, b, m)

doAssert shrNoRaise() == 8.initBigInt
doAssert divNoRaise() == 3.initBigInt
doAssert modNoRaise() == 2.initBigInt
doAssert divmodNoRaise() == (3.initBigInt, 2.initBigInt)
doAssert gcdNoRaise() == 1.initBigInt
doAssert succNoRaise() == 18.initBigInt
doAssert predNoRaise() == 16.initBigInt
doAssert invmodRaisesValueError() == 5.initBigInt
doAssert powmodRaisesValueError() == 5.initBigInt
