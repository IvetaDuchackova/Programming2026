program main
    use types, only: ikind, rkind
    use records, only: somestr
    use tools, only: printrecors, totalvalue
    implicit none

    type(somestr) :: a, b
    type(somestr), dimension(:), allocatable :: items
    integer(kind=ikind) :: i
    print *, "Defaults: ", a%id, a%value, b%id, b%value
    a%id = 10_ikind
    a%value = 3.0_rkind
    b%id = 20_ikind
    b%value = 7.5_rkind
    print *, a%id, a%value, b%id, b%value

    a = somestr(id=10_ikind, value=3.0_rkind)
    b = somestr(id=20_ikind, value=7.5_rkind)
    a = b
    b%value = 9.0_rkind

    print *, a%id, a%value
    print *, b%id, b%value

    allocate(items(3))

    items(1) = a
    items(2) = b

    call printrecors(items)
    items = [somestr(10_ikind, 4.0_rkind), somestr(20_ikind, 9.0_rkind), somestr(30_ikind, 9.0_rkind)]
    print *, items(2)%id, items(2)%value

    deallocate(items)

end program main
