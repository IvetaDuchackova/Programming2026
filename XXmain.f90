program main
    use types, only: ikind, rkind
    use records, only: somestr
    use tools, only: printrecors, totalvalue
    implicit none

    type(somestr) :: a, b
    type(somestr), dimension(:), allocatable :: items       !!!allocatable
    integer(kind=ikind) :: i

    allocate(items(1))
    items(1)%value = 10.0_rkind
    print *, totalvalue(items)
    deallocate(items)               !!!deallocate

    allocate(items(3))
    items%value = [5.0_rkind, 10.0_rkind, 15.0_rkind]
    print *, totalvalue(items)
    items%value = [-5.0_rkind, 20.0_rkind, 30.0_rkind]
    print *, totalvalue(items)
    items%value = 0.0_rkind
    print *, totalvalue(items)
    deallocate(items)               !!!deallocate

end program main
