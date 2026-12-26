! Under --fast, memcmp compares strings of equal constant length. Its length
! argument is a size_t, 32 bits on wasm32, where a call with 64 bits traps.
module string_compare_constant_length_01_mod
    implicit none
contains
    integer function compare(a, b) result(r)
        character(len=48), intent(in) :: a, b
        r = 0
        if (a == b) r = r + 1
        if (a < b) r = r + 2
        if (a > b) r = r + 4
    end function compare
end module string_compare_constant_length_01_mod

program string_compare_constant_length_01
    use string_compare_constant_length_01_mod
    implicit none
    character(len=48) :: x, y
    x = 'abcdefgh'
    y = x
    if (compare(x, y) /= 1) error stop 1
    y(48:48) = '!'
    if (compare(x, y) /= 2) error stop 2
    if (compare(y, x) /= 4) error stop 3
end program string_compare_constant_length_01
