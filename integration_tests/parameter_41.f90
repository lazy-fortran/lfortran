! A named constant array indexed by a variable inside the subscript of a
! derived type component in an assignment.
module m
    implicit none
    integer, parameter :: ZIGZAG(0:63) = [0, 1, 8, 16, 9, 2, 3, 10, 17, 24, 32, 25, 18, 11, &
        4, 5, 12, 19, 26, 33, 40, 48, 41, 34, 27, 20, 13, 6, 7, 14, 21, 28, 35, 42, 49, 56, &
        57, 50, 43, 36, 29, 22, 15, 23, 30, 37, 44, 51, 58, 59, 52, 45, 38, 31, 39, 46, 53, &
        60, 61, 54, 47, 55, 62, 63]
    type :: decoder_t
        integer :: quant(0:63, 0:3) = 0
    end type
contains
    subroutine f(d, tq)
        type(decoder_t), intent(inout) :: d
        integer, intent(in) :: tq
        integer :: k
        do k = 0, 63
            d%quant(ZIGZAG(k), tq) = k
        end do
    end subroutine
end module
program p
    use m
    type(decoder_t) :: d
    call f(d, 2)
    if (d%quant(63, 2) /= 63 .or. d%quant(1, 2) /= 1) error stop 1
    print *, "ok"
end program
