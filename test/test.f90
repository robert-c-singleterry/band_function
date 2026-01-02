Program test
!
  Use kind_parameters_mod
  Use command_line_argument_data_mod
  Use band_function_data_mod
!
  Implicit None
!
  Integer(KIND=ikind)                         :: i, N=10, LU
!
  Real(KIND=rkind)                            :: J0, R0, G1, G2, R1, tol, E, E0=0.01_rkind, EN=10000.0_rkind, cvt=1000.0_rkind
  Real(KIND=rkind), Allocatable, Dimension(:) :: R, F, G
  Character(LEN=1024)                         :: FILE, ctol, string
  Logical                                     :: Error
!
  Type ( Command_Line_Argument_Data )         :: CLAD
  Type (Band_Function_Data )                  :: BF
!
! Allocate Answer (F) and band function value (G)
!
  Allocate ( R(N), F(N), G(N) )
!
! Get the file name 
! Read Tylka data for Episode 16 GLE 24 (J0/R0/G1/G2)
!
  Error = CLAD%Command_Line_Argument ( 1, FILE )
  Open ( newunit=LU, file=FILE, status='old' )
  Read ( unit=LU, fmt=* ) J0, R0, G1, G2, tol
  Close ( unit=LU )
!
! Convert tol to a character for print out
!
  Write ( ctol, '(1pe14.7)' ) tol
!
! Determine the answers by perfomring the band function calculation
!
  Do i = 1, N
     E = ( (i-1) * ( EN - E0 ) / real ( N - 1 ) + E0 ) / cvt           ! GeV
     R(i) = Sqrt ( E*E + ( 2.0_rkind * 0.9382720881629_rkind * E ) )   ! GV
     R1 = ( G2 - G1 ) * R0
     If ( R(i) .lt. R1 ) Then
        F(i) = J0 * (R(i))**(-G1) * exp(-R(i)/R0)
     Else
        F(i) = J0 * (R1  )**(-G1) * exp(-R1  /R0) * (R(i)/R1)**(-G2)
     End If
  End Do
!
! Set the 4 parameters needed
!
  Call BF%set_Parameters ( J0, G1, G2, R0 )
!
! Check the values
!
  If (       absolute_error ( BF%get_J0(),     J0 ) .gt. tol   ) Error Stop "J0 not the same"
  If (       absolute_error ( BF%get_Gamma1(), G1 ) .gt. tol   ) Error Stop "Gamma1 not the same"
  If (       absolute_error ( BF%get_Gamma2(), G2 ) .gt. tol   ) Error Stop "Gamma2 not the same"
  If (       absolute_error ( BF%get_R0(),     R0 ) .gt. tol   ) Error Stop "R0 not the same"
!
! Get the individual values
!
  Do i = 1, N
     G(i) = BF%Band_Function ( R(i) )
  End Do
!
! Check the values
!
  If ( ANY ( absolute_error ( G, F ) .gt. tol ) ) Then
     string = "Individual Incorrect Band Function to " // trim(ctol)
     Error Stop string
  End If
!
! Get the array values
!
  G = BF%Band_Function ( R )
!
! Check the values
!
  If ( ANY ( absolute_error ( G, F ) .gt. tol ) ) Then
     string = "Array Incorrect Band Function to " // trim(ctol)
     Error Stop string
  End If
!
! All passed
!
  Print *, "Test passed."
!
Contains
!
   Elemental Function absolute_error(expected, actual) Result(abs_err)
     Real(rkind), Intent(In) :: expected, actual
     Real(rkind) :: abs_err
     abs_err = Abs( ( actual - expected )/ expected )
   End Function
!
End Program test
