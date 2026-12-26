! A large component whose default gives all elements the same value: the
! default is assigned in a loop, not element by element.
module default_init_uniform_array_01_mod
    implicit none
    type :: base_t
        integer :: grid(0:255, 256) = 0
        integer :: n = 1
    end type base_t
    type, extends(base_t) :: extended_t
        real :: weight(100) = 1.5
        real :: zero(100) = -0.0
        logical :: seen(100) = .true.
        integer :: mixed(100) = [1, spread(2, 1, 99)]
    end type extended_t
contains
    subroutine reset(x)
        class(base_t), intent(out) :: x
        x%n = x%n + 1
    end subroutine reset
end module default_init_uniform_array_01_mod

program default_init_uniform_array_01
    use default_init_uniform_array_01_mod
    implicit none
    type(extended_t), allocatable :: x
    allocate (x)
    x%grid = 7
    x%weight = 3.0
    x%zero = 4.0
    x%seen = .false.
    x%mixed = 9
    call reset(x)
    if (x%n /= 2) error stop 1
    if (any(x%grid /= 0)) error stop 2
    if (any(x%weight /= 1.5)) error stop 3
    if (any(x%zero /= 0.0) .or. any(sign(1.0, x%zero) > 0.0)) error stop 4
    if (.not. all(x%seen)) error stop 5
    if (x%mixed(1) /= 1 .or. any(x%mixed(2:) /= 2)) error stop 6
end program default_init_uniform_array_01
