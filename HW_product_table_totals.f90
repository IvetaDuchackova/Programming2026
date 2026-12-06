program product_table_totals
    implicit none
    integer, dimension(:,:), allocatable :: a
    integer :: n_rows, n_cols, i, j

    do
        print *, "Number of rows (1 to 5)?"
        read *, n_rows
        if (n_rows >= 1 .and. n_rows <= 5) exit
        print *, "Choose a length from 1 to 5."
    end do

    do
        print *, "Number of columns (1 to 5)?"
        read *, n_cols
        if (n_cols >= 1 .and. n_cols <= 5) exit
        print *, "Choose a length from 1 to 5."
    end do

    allocate(a(n_rows, n_cols))  

    do i = 1, ubound(a, 1)   
        do j = 1, ubound(a, 2)
            a(i, j) = i * j
        end do
    end do

    call print_row_totals(a)

    deallocate(a)

contains
    subroutine print_row_totals(m)
        implicit none
        integer, dimension(:,:), intent(in) :: m
        integer :: i

        do i = 1, ubound(m, 1)
            print *, "Row:", i, "Total:", sum(m(i, :))
        end do
    end subroutine print_row_totals

end program product_table_totals
