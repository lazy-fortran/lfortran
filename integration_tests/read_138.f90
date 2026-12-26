program read_138
    ! An integer that does not fit gives an error instead of another value.
    use iso_fortran_env, only: int8, int16, int32, int64
    implicit none
    integer(int8) :: i1
    integer(int16) :: i2
    integer(int32) :: i4
    integer(int64) :: i8
    integer :: ios
    character(len=:), allocatable :: s

    s = '9223372036854775808'
    read (s, *, iostat=ios) i8
    if (ios == 0) error stop 1
    read (s, '(i19)', iostat=ios) i8
    if (ios == 0) error stop 2
    s = '-9223372036854775809'
    read (s, *, iostat=ios) i8
    if (ios == 0) error stop 3
    s = '-9223372036854775808'
    read (s, *, iostat=ios) i8
    if (ios /= 0 .or. i8 /= -huge(i8) - 1_int64) error stop 4
    read (s, '(i20)', iostat=ios) i8
    if (ios /= 0 .or. i8 /= -huge(i8) - 1_int64) error stop 5

    s = '2147483648'
    read (s, *, iostat=ios) i4
    if (ios == 0) error stop 6
    read (s, '(i10)', iostat=ios) i4
    if (ios == 0) error stop 7
    read (s, '(g10.0)', iostat=ios) i4
    if (ios == 0) error stop 8
    s = '-2147483648'
    read (s, *, iostat=ios) i4
    if (ios /= 0 .or. i4 /= -huge(i4) - 1) error stop 9
    read (s, '(i11)', iostat=ios) i4
    if (ios /= 0 .or. i4 /= -huge(i4) - 1) error stop 10

    s = '32768'
    read (s, *, iostat=ios) i2
    if (ios == 0) error stop 11
    s = '128'
    read (s, *, iostat=ios) i1
    if (ios == 0) error stop 12
    read (s, '(i3)', iostat=ios) i1
    if (ios == 0) error stop 13
    s = '-128'
    read (s, *, iostat=ios) i1
    if (ios /= 0 .or. i1 /= -huge(i1) - 1) error stop 14
end program read_138
