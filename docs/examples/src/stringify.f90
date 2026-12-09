!< Numbers to strings and back: the exact string, the shortest exact one, zero padding, parsing, the round trip.
program stringify
use penf
implicit none
real(R8P)    :: x     !< A real.
integer(I4P) :: exact(2) !< Values read back exactly, by str and by compact str.
integer(I4P) :: k     !< Counter.

x = 0.1_R8P
print '(A)', 'str(n=x)                        '//trim(str(n=x))
print '(A)', 'str(n=x, compact=.true.)        '//trim(str(n=x, compact=.true.))
print '(A)', 'str(n=x/3, compact=.true.)      '//trim(str(n=x/3, compact=.true.))
print '(A)', "str(n=[x, -x], compact=.true.)  "//trim(str(n=[x, -x], compact=.true.))
print '(A)', 'strz(n=42_I4P, nz_pad=6)        '//trim(strz(n=42_I4P, nz_pad=6))
print '(A)', "cton(str='-1.5', knd=x)         "//trim(str(n=cton(str='-1.5', knd=x), compact=.true.))
print '(A)', "cton(str='-15', knd=1_I8P)      "//trim(str(n=cton(str='-15', knd=1_I8P)))
print '(A)', ''
exact = 0
do k = 1, 100000
  x = 1._R8P / k
  if (cton(str=str(n=x), knd=x) == x) exact(1) = exact(1) + 1
  if (cton(str=str(n=x, compact=.true.), knd=x) == x) exact(2) = exact(2) + 1
enddo
print '(A)', 'read back exactly by cton, x = 1._R8P/k for k = 1..100000:'
print '(A)', '  str(n=x)                      '//trim(str(n=exact(1), no_sign=.true.))//' of 100000'
print '(A)', '  str(n=x, compact=.true.)      '//trim(str(n=exact(2), no_sign=.true.))//' of 100000'
endprogram stringify
