module tools
    use types, only: ikind, rkind
    use records, only: somestr
    implicit none
    private
    public :: printrecors, totalvalue

contains

  subroutine printrecors(items)
    implicit none
    type(somestr), dimension(:), intent(in) :: items
    integer(kind=ikind) :: i 
    do i = 1, ubound(items,1)
        print *, items(i)%id, items(i)%value
    end do
    end subroutine printrecors

  function totalvalue(items) result(total)
    implicit none
    type(somestr), dimension(:), intent(in) :: items
    real(kind=rkind) :: total
    integer(kind=ikind) :: i
    total = 0.0_rkind
    do i = 1, ubound(items,1)
        total = total + items(i)%value
    end do
    end function totalvalue

end module tools
