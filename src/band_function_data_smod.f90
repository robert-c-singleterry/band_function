Submodule ( band_function_data_mod ) band_function_data_smod
!
  Implicit None
!
Contains
!
!****************************************************************************************************
! R in GV
! ans in #/cm^2
!
! J0 in #/cm^2
! R0 in GV
! Gamma1 and Gamma2 are unitless
!
! Local
!   R1 - Breakpoint Rigidity (GV)
!****************************************************************************************************
!
  Module Procedure set_Parameters
     BF%J0     = J0
     BF%R0     = R0
     BF%Gamma1 = Gamma1
     BF%Gamma2 = Gamma2
  End Procedure set_Parameters
!
  Module Procedure Band_Function_element
    Real(KIND=rkind) :: R1
    R1 = ( BF%Gamma2 - BF%Gamma1 ) * BF%R0
    If ( R .lt. R1 ) Then
        ans = BF%J0 * ( (R )**(-BF%Gamma1) ) * exp ( -(R /BF%R0) )
    Else
        ans = BF%J0 * ( (R1)**(-BF%Gamma1) ) * exp ( -(R1/BF%R0) ) * (R /R1)**(-BF%Gamma2)
    End If
  End Procedure Band_Function_element
!
  Module Procedure Band_Function_array
    Integer(KIND=ikind) :: n
    Real(KIND=rkind)    :: R1
    Allocate ( ans(Size(R)) )
    R1 = ( BF%Gamma2 - BF%Gamma1 ) * BF%R0
    Do n = 1, Size(R)
       If ( R(n) .lt. R1 ) Then
          ans(n) = BF%J0 * ( (R(n))**(-BF%Gamma1) ) * exp ( -(R(n)/BF%R0) )
       Else
          ans(n) = BF%J0 * ( (R1  )**(-BF%Gamma1) ) * exp ( -(R1  /BF%R0) ) * (R(n)/R1)**(-BF%Gamma2)
       End If
    End Do
  End Procedure Band_Function_array
!
  Module Procedure get_J0
     ans = BF%J0
  End Procedure get_J0
!
  Module Procedure get_Gamma1
     ans = BF%Gamma1
  End Procedure get_Gamma1
!
  Module Procedure get_Gamma2
     ans = BF%Gamma2
  End Procedure get_Gamma2
!
  Module Procedure get_R0
     ans = BF%R0
  End Procedure get_R0
!
End Submodule band_function_data_smod
