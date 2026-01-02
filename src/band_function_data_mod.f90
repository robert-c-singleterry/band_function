Module band_function_data_mod
!
  Use kind_parameters_mod
!
  Implicit None
!
  Private
  Public :: Band_Function_Data
!
  Type Band_Function_Data
     Private
     Real(KIND=rkind) :: J0, Gamma1, Gamma2, R0
  Contains
     Procedure, Public  :: set_Parameters
     Procedure, Private ::                  Band_Function_element, Band_Function_array
     Generic,   Public  :: Band_Function => Band_Function_element, Band_Function_array
     Procedure, Public  :: get_J0
     Procedure, Public  :: get_Gamma1
     Procedure, Public  :: get_Gamma2
     Procedure, Public  :: get_R0
  End Type Band_Function_Data
!
  Interface
!
     Module Subroutine set_Parameters ( BF, J0, Gamma1, Gamma2, R0 )
       Implicit None
       Class ( Band_Function_Data ), Intent(inout) :: BF
       Real(KIND=rkind),             Intent(in)    :: J0, Gamma1, Gamma2, R0
     End Subroutine set_Parameters
!
     Module Function Band_Function_element ( BF, R ) Result ( ans )
       Implicit None
       Class ( Band_Function_Data ), Intent(inout) :: BF
       Real(KIND=rkind),             Intent(in)    :: R 
       Real(KIND=rkind)                            :: ans
     End Function Band_Function_element
!
     Module Function Band_Function_array ( BF, R ) Result ( ans )
       Implicit None
       Class ( Band_Function_Data ),                Intent(inout) :: BF
       Real(KIND=rkind), Allocatable, Dimension(:), Intent(in)    :: R 
       Real(KIND=rkind), Allocatable, Dimension(:)                :: ans
     End Function Band_Function_array
!
     Module Function get_J0 ( BF ) Result ( ans )
       Implicit None
       Class ( Band_Function_Data ), Intent(inout) :: BF
       Real(KIND=rkind)                            :: ans
     End Function get_J0
!
     Module Function get_Gamma1 ( BF ) Result ( ans )
       Implicit None
       Class ( Band_Function_Data ), Intent(inout) :: BF
       Real(KIND=rkind)                            :: ans
     End Function get_Gamma1
!
     Module Function get_Gamma2 ( BF ) Result ( ans )
       Implicit None
       Class ( Band_Function_Data ), Intent(inout) :: BF
       Real(KIND=rkind)                            :: ans
     End Function get_Gamma2
!
     Module Function get_R0 ( BF ) Result ( ans )
       Implicit None
       Class ( Band_Function_Data ), Intent(inout) :: BF
       Real(KIND=rkind)                            :: ans
     End Function get_R0
!
  End Interface
!
End Module band_function_data_mod
