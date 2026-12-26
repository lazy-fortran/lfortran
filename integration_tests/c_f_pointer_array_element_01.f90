program c_f_pointer_array_element_01
    use iso_c_binding
    implicit none
    integer(c_int), target :: a(3) = [1, 2, 3], b(3) = [4, 5, 6]
    type(c_ptr) :: list(2)
    type(c_ptr), pointer :: view(:)
    integer(c_int), pointer :: x(:), y
    list = [c_loc(a), c_loc(b)]
    call c_f_pointer(list(2), x, [3])
    if (any(x /= [4, 5, 6])) error stop 1
    call c_f_pointer(list(1), y)
    if (y /= 1) error stop 2
    call c_f_pointer(c_loc_of(list), view, [2])
    call c_f_pointer(view(2), x, [3])
    if (any(x /= [4, 5, 6])) error stop 3
contains
    type(c_ptr) function c_loc_of(l)
        type(c_ptr), target, intent(in) :: l(2)
        c_loc_of = c_loc(l)
    end function
end program
