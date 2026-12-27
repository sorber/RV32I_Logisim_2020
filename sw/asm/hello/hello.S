.equ    TTYADDRESS, 0xff000004

.section .data
.balign 4
msg:
    .asciz "Hello, World!"

.section .text
.global _start

_start:
    la      t0, msg          # source address in RAM
1:
    lbu     t1, 0(t0)        # read byte from t0[0]
    beqz    t1, 2f
    li      t2, TTYADDRESS   # load the TTY address
    sb      t1, 0(t2)        # write byte to TTYADDRESS
    addi    t0, t0, 1
    j       1b
    
2:
    ebreak
