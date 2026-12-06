program readings_above_mean
    implicit none
    real, dimension(:), allocatable :: v
    integer :: n, i, count_above
    real :: avg

    do
        print *, "How many readings (1 to 20)?"
        read *, n
        if (n >= 1 .and. n <= 20) exit
        print *, "Choose a length from 1 to 20."
    end do

    allocate(v(n))

    do i = 1, ubound(v, 1)
        print *, "Reading", i
        read *, v(i)
    end do

    avg = mean_of(v)
    print *, "Mean:", avg

    count_above = 0
    do i = 1, ubound(v, 1)
        if (v(i) > avg) then
            print *, "Index:", i, "Value:", v(i)
            count_above = count_above + 1
        end if
    end do
    
    print *, "Total values above the mean:", count_above

    deallocate(v)

contains
    real function mean_of(x) result(average)
        implicit none
        real, dimension(:), intent(in) :: x
        average = sum(x) / size(x)
    end function mean_of

end program readings_above_mean
