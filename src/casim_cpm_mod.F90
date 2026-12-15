! *****************************COPYRIGHT*******************************
! (C) Crown copyright Met Office. All rights reserved.
! For further details please refer to the file COPYRIGHT.txt
! which you should have received as part of this distribution.
! *****************************COPYRIGHT*******************************

module casim_cpm_mod

use variable_precision,      only: wp
use mphys_constants,         only: L_con_ref, L_fus_ref, Tm

implicit none

public :: cpv_cpm, cl_cpm, ci_cpm
! Latent heats extrapolated to 0 K, consistent with the heat capacities
public :: L_con_0, L_fus_0, L_sub_0
public :: set_casim_cp_coeffs

real(kind=wp) :: cpv_cpm = 0.0_wp
real(kind=wp) :: cl_cpm  = 0.0_wp
real(kind=wp) :: ci_cpm  = 0.0_wp

real(kind=wp) :: L_con_0 = 0.0_wp
real(kind=wp) :: L_fus_0 = 0.0_wp
real(kind=wp) :: L_sub_0 = 0.0_wp

contains

subroutine set_casim_cp_coeffs(cpv_in, cl_in, ci_in)

real :: cpv_in, cl_in, ci_in

cpv_cpm = real(cpv_in, kind=wp)
cl_cpm  = real(cl_in, kind=wp)
ci_cpm  = real(ci_in, kind=wp)

! L(T) = L_0 - (c_a - c_b) * T, with L_0 = L_ref + (c_a - c_b) * Tm
L_con_0 = L_con_ref + (cl_cpm - cpv_cpm) * Tm
L_fus_0 = L_fus_ref + (ci_cpm - cl_cpm) * Tm
L_sub_0 = L_con_0 + L_fus_0

end subroutine set_casim_cp_coeffs

end module casim_cpm_mod
