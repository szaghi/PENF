!< The portable kinds: the bits and bytes of each, its output format (exact when read back), its largest value.
program kinds
use penf
implicit none

call penf_init
print '(A)', 'kind  bits bytes  format      largest value'
call row('R16P', int(BIR16P), int(BYR16P), FR16P, str(n=MaxR16P))
call row('R8P',  int(BIR8P),  int(BYR8P),  FR8P,  str(n=MaxR8P))
call row('R4P',  int(BIR4P),  int(BYR4P),  FR4P,  str(n=MaxR4P))
call row('I8P',  int(BII8P),  int(BYI8P),  FI8P,  str(n=MaxI8P))
call row('I4P',  int(BII4P),  int(BYI4P),  FI4P,  str(n=MaxI4P))
call row('I2P',  int(BII2P),  int(BYI2P),  FI2P,  str(n=MaxI2P))
call row('I1P',  int(BII1P),  int(BYI1P),  FI1P,  str(n=MaxI1P))
print '(A)', ''
print '(A)', 'print FR8P, -1._R8P'
print FR8P, -1._R8P
print '(A)', 'print FI4P, -1_I4P'
print FI4P, -1_I4P
contains
  subroutine row(kind_name, bits, bytes, fmt, largest)
  !< Print the row of one kind.
  character(*), intent(in) :: kind_name !< The name of the kind.
  integer,      intent(in) :: bits      !< Its bits.
  integer,      intent(in) :: bytes     !< Its bytes.
  character(*), intent(in) :: fmt       !< Its output format.
  character(*), intent(in) :: largest   !< Its largest value.
  character(4)             :: name_     !< The name, left aligned.
  character(12)            :: fmt_      !< The format, left aligned.

  name_ = kind_name
  fmt_ = fmt
  print '(A,I6,I6,2X,A,A)', name_, bits, bytes, fmt_, trim(largest)
  endsubroutine row
endprogram kinds
