# Description

The band function is executed.

```
R1 = (gamma2-gamma1)*R0
        |
        | J0 * R ^(-gamma1) * e^(-R /R0)                 for  R <  R1
BF(R) = |
        | J0 * R1^(-gamma1) * e^(-R1/R0) * (R/R1)^gamma2 for  R >= R1
        |
```
where,
- J0 has units of particles/cm^2
- R, R0, and R1 have units of GV
- gamma1 and gamma2 are unitless

# Objects Created

Objects created: Band_Function_Data

Public functions:
- Band_Function ( R )
   * Rigidity - rkind: the rigidity in GV
   * Results  - rkind: the fluence in particles/cm^2
- Band_Function ( R )
   * Rigidity - rkind,alloc,dimen(:): rigidities in GV
   * Results  - rkind,alloc,dimen(:): fluence values in particles/cm^2
- get_J0()
   * Results - rkind: the J0 values used by Band_Function
- get_Gamma1()
   * Results - rkind: the Gamma1 values used by Band_Function
- get_Gamma2()
   * Results - rkind: the Gamma2 values used by Band_Function
- get_R0()
   * Results - rkind: the R0 values used by Band_Function

Public subroutines:
- set_Parameters ( J0, G1, G2, R0 )
   * J0 - rkind: Fitting parameter in particles/cm^2
   * G1 - rkind, a fitting parameter that is unitless
   * G3 - rkind, a fitting parameter that is unitless
   * R0 - rkind, a fitting parameter that is unitless

Public data: none

# Use

```fortran
Use band_function_data_mod
Real(KIND=rkind)               :: J0, G1, G2, R0, R, F
Real(KIND=rkind), Dimension(2) :: Ra, Fa
Type ( Band_Function_Data )    :: BF
!
Call BF%set_Parameters ( J0, G1, G2, R0 )
R = 1.5_rkind
F = BF%Band_Function ( R )
!
Ra(1) = 1.5_rkind
Ra(1) = 15.0_rkind
Fa = BF%Band_Function ( Ra )
```

# Called Objects

- kind_parameters_mod

# Testing

No extra testing was created.

# Left to do

none
