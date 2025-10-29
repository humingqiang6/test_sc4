! Test program for the vector dot product subroutine
      program test_dot_product
      implicit none
      
      ! Array size
      integer, parameter :: n = 3
      
      ! Declare vectors
      real :: vector1(n)
      real :: vector2(n)
      real :: result
      
      ! Initialize test vectors
      vector1(1) = 1.0
      vector1(2) = 2.0
      vector1(3) = 3.0
      
      vector2(1) = 4.0
      vector2(2) = 5.0
      vector2(3) = 6.0
      
      ! Call the dot product subroutine
      call vector_dot_product(vector1, vector2, n, result)
      
      ! Print the result
      print *, 'Vector 1: ', vector1
      print *, 'Vector 2: ', vector2
      print *, 'Dot product: ', result
      
      end program test_dot_product

! Fortran subprogram to calculate the dot product of two vectors
      subroutine vector_dot_product(vec1, vec2, n, result)
      implicit none
      
      ! Input parameters
      integer, intent(in) :: n                    ! Size of vectors
      real, intent(in) :: vec1(n)                ! First vector
      real, intent(in) :: vec2(n)                ! Second vector
      real, intent(out) :: result                ! Result of dot product
      
      ! Local variables
      integer :: i
      real :: sum
      
      ! Initialize sum
      sum = 0.0
      
      ! Calculate dot product
      do i = 1, n
         sum = sum + vec1(i) * vec2(i)
      end do
      
      ! Assign result
      result = sum
      
      end subroutine vector_dot_product