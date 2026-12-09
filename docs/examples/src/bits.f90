!< Bits and bytes: the sizes of reals and strings, the bit patterns of numbers, the byte order of the machine.
program bits
use penf
implicit none

call penf_init
print '(A,I4)', 'bit_size(1._R16P)  ', bit_size(1._R16P)
print '(A,I4)', 'bit_size(1._R4P)   ', bit_size(1._R4P)
print '(A,I4)', "bit_size('PENF')   ", bit_size('PENF')
print '(A,I4)', 'byte_size(1._R8P)  ', byte_size(1._R8P)
print '(A,I4)', 'byte_size(1_I2P)   ', byte_size(1_I2P)
print '(A,I4)', 'digit(-2026_I4P)   ', digit(-2026_I4P)
print '(A)', ''
print '(A)', 'bstr(n=1._R4P)     '//bstr(n=1._R4P)
print '(A)', 'bstr(n=-1._R4P)    '//bstr(n=-1._R4P)
print '(A)', 'bstr(n=-1_I2P)     '//bstr(n=-1_I2P)
print '(A)', 'bcton(bstr(n=-1._R4P), knd=1._R4P) '//trim(str(n=bcton(bstr(n=-1._R4P), knd=1._R4P), compact=.true.))
print '(A)', ''
call check_endian
if (endian == endianL) then
  print '(A)', 'check_endian: little endian (endian == endianL)'
else
  print '(A)', 'check_endian: big endian (endian == endianB)'
endif
endprogram bits
