program repeat_null_01
    ! A constant with the character NUL keeps its length in repeat.
    implicit none
    character(len=*), parameter :: part = 'a' // achar(0) // 'b'
    character(len=:), allocatable :: text
    text = repeat(part, 2)
    if (len(text) /= 6) error stop 1
    if (iachar(text(2:2)) /= 0 .or. text(3:4) /= 'ba' .or. text(6:6) /= 'b') error stop 2
    if (len(repeat(achar(0), 3)) /= 3) error stop 3
    if (len(repeat(part, 0)) /= 0) error stop 4
end program repeat_null_01
