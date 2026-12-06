import GoldbachChowlaUpstream.MoebiusShiftedPrimesLargeShift.Part01

set_option autoImplicit false
set_option relaxedAutoImplicit false
set_option Elab.async false

open AddChar renaming map_add_eq_mul->t3,sum_eq_zero_of_ne_one->o5
open ArithmeticFunction renaming moebius->wq,abs_moebius_le_one->yh,vonMangoldt_nonneg->yj,vonMangoldt_le_log->n4,moebius_eq_zero_of_not_squarefree->xs,vonMangoldt_eq_zero_iff->e6,moebius_mul_coe_zeta->ej,coe_mul_zeta_apply->et,vonMangoldt_sum->i4
open Classical renaming choose_spec->wp,choose->y8
open Complex renaming norm_real->ve,exp->wo,cpow_def_of_ne_zero->zs,norm_natCast_cpow_of_pos->yg,ofReal_natCast->yt,continuous_ofReal->g7,ofReal_one->gl,norm_natCast->bh,continuous_exp->bu,norm_cpow_eq_rpow_re_of_pos->c7,ofReal_ne_zero->cc,ofReal_pow->dr,ofReal_mul->dz,ofReal_zero->fm,ofReal_re->fv,exp_add->kb,norm_conj->kc,ofReal_log->kg,normSq_eq_norm_sq->kt,ofReal_sum->ml,mul_cpow_ofReal_nonneg->n5,cpow_add->nl,abs_re_le_norm->ns,abs_im_le_norm->nu,exp_int_mul_two_pi_mul_I->nv,ofReal_exp->pk,norm_exp_ofReal_mul_I->pt,norm_ofNat->t4,norm_intCast->tn,re_le_norm->uh
open Complex renaming ofReal_im->um,ofReal_div->xz,ofReal_neg->a5,re_sum->a6,norm_le_of_forall_mem_frontier_norm_le->ap,exp_conj->av,ofReal_inv->i5,ofReal_sub->i6,exp_zero->o1,norm_I->ok,ofReal_intCast->j9
open DirichletCharacter renaming changeLevel->qj,changeLevel_eq_cast_of_dvd->ft,card_eq_totient_of_hasEnoughRootsOfUnity->pc,sum_char_inv_mul_char_eq->e5,changeLevel_one->i7
open ENNReal renaming ofReal->y5,ofReal_natCast->r9,ofReal_mul->rh,ofReal_le_ofReal->ub,ofReal_ne_top->x5,ofReal_add->i8,sum_ne_top->i9,ofReal_sum_of_nonneg->o9
open Equiv renaming Perm->ws,swap->lr,swap_apply_of_ne_of_ne->nk,sum_comp->sl,prod_comp->ue
open Equiv.Perm renaming mem_support->lz,support_eq_empty_iff->x3
open Filter renaming atTop->u4,Tendsto->a7
open Filter.Eventually renaming of_forall->qn
open Filter.Tendsto renaming const_mul_atTop->sm
open Fin renaming last->v5,ext->y7,prod_univ_castSucc->kx,succ->mf,prod_univ_succ->ri,castSucc_ne_last->xf,prod_univ_succAbove->aw,cons_zero->ey
open Finset renaming mem_filter->q4,sum_congr->q6,Ioc->q8,Icc->q9,univ->qa,sum_le_sum->qc,mul_sum->qd,mem_univ->qe,mem_powersetCard->qh,range->qi,mem_Icc->qk,sum_comm->qo,mem_Ioc->qr,mem_insert_of_mem->qv,sum_nonneg->qw,sum_eq_zero->qx,sum_const->qz,mem_product->v9,sum_mul->vj,mem_image->vl,mem_insert_self->vo,prod_pos->vp,dvd_prod_of_mem->vr,mem_range->vv,prod_congr->vx,mem_biUnion->w6,sum_filter->wb,card_univ->wj,card_le_card->wk,disjoint_left->wr
open Finset renaming sum_le_sum_of_subset_of_nonneg->wu,mem_insert->wz,induction_on->z5,sum_add_distrib->zc,mem_sdiff->zg,prod_mul_distrib->zi,mem_singleton->zl,prod_insert->zm,filter_subset->zp,prod_const->zr,prod_nonneg->zt,abs_sum_le_sum_abs->zv,mem_coe->zx,card_le_card_of_injOn->zy,sum_product->y4,sum_sub_distrib->ym,sum_eq_single->yo,not_nonempty_iff_eq_empty->yu,sum_insert->yv,mem_of_mem_erase->yy,mem_union_right->g3,mem_singleton_self->g9,single_le_sum->gn,mem_erase->gq,mem_union_left->b7,sum_image->ba,sum_subset->bj,prod_inv_distrib->bk,mem_union->bp,card_union_le->br
open Finset renaming eq_empty_iff_forall_notMem->bs,sum_coe_sort->bv,sum_filter_add_sum_filter_not->bw,Ico->bz,prod_eq_zero->ca,card_filter->cd,mem_image_of_mem->ch,prod_le_prod->co,sum_const_zero->cp,card_empty->cr,sum_bij->cu,card_bij->cz,mem_sigma->d8,sum_mul_sq_le_sq_mul_sq->d9,card_image_le->dh,mul_prod_erase->dw,prod_le_prod₀->f0,sum_empty->fc,card_product->fo,prod_filter_mul_prod_filter_not->fs,card_insert_of_notMem->fy,card_pos->fz,sum_biUnion->k3,card_biUnion_le->k6,card_range->ky,mem_Ico->kz,mem_sort->lm,sum_div->ls,nonempty_iff_ne_empty->m5,mem_inter->m8
open Finset renaming prod_const_one->mb,prod_singleton->mc,sum_card_fiberwise_eq_card_filter->md,prod_dvd_prod_of_dvd->mg,sum_fiberwise_of_maps_to->mj,add_sum_erase->mm,filter_eq_empty_iff->mo,prod_eq_one->mq,prod_empty->na,measurable_sum->ng,sum_range_succ->nh,card_powersetCard->ni,insert_subset->nm,sum_le_univ_sum_of_nonneg->nw,card_le_univ->p4,prod_bij->p7,prod_pow->p8,card_insert_le->pd,card_union_of_disjoint->pu,prod_div_distrib->py,card_eq_zero->r6,card_sdiff_of_subset->ra,sum_neg_distrib->rb,card_image_of_injOn->rj,sum_ite_eq'->rk,prod_coe_sort->rv,sum_sigma'->rx,card_biUnion->sh,mem_powerset->sj,card_image_of_injective->sn
open Finset renaming eq_of_subset_of_card_le->so,prod_ne_zero_iff->sp,card_eq_one->t5,card_erase_of_mem->uc,card_le_one->ui,ne_of_mem_erase->un,prod_union->uo,card_singleton->x6,sum_union->x7,product_subset_product->xg,erase_subset->xq,filter_subset_filter->xu,sum_range_eq_add_Ico->xv,prod_image->aj,sum_ite_eq->ak,sum_boole->ax,card_filter_le->ef,prod_eq_single->eg,card_filter_add_card_filter_not->el,prod_biUnion->ew,prod_filter->ia,sum_Ico_sub->ib,sum_mul_sum->ic,card_eq_sum_card_fiberwise->ik,card_sdiff_add_card_inter->il,range_mono->io,sum_eq_single_of_mem->oe,sum_le_sum_of_subset->og,filter_mem_eq_inter->ol,card_erase_add_one->ot
open Finset renaming inter_subset_left->ow,univ_eq_empty_iff->ox,sum_filter_of_ne->j7,sum_sdiff_eq_sub->j8,disjoint_filter->jc,sum_range_succ'->jd,image_eq_empty->jo,sum_range_sub'->jp
open Fintype renaming card_fin->wn,sum_prod_type->yq,mem_piFinset->bc,prod_sum->dl,card_prod->l3,card_coe->lu,card_piFinset->pe,sum_equiv->ry,card_finset->u9,card_perm->uq,sum_prod_type'->ur,card_fun->x8,prod_prod_type->e7,card_pi->eb,sum_prod_type_right->oh
open Function renaming mem_support->xh
open Int renaming cast_natCast->zd,ofNat_dvd->yz,natAbs_of_nonneg->g8,mul_ediv_cancel_left->d7,dvd_natAbs->f7,isCoprime_iff_nat_coprime->km,toNat_of_nonneg->kr,natCast_natAbs->lb,mul_ediv_cancel'->lw,lt_floor_add_one->mr,cast_abs->n6,cast_neg->po,cast_mul->rc,floor_le->t6,fract_nonneg->x9,card_Icc->xw,cast_sub->xx,natAbs_mul->a8,natAbs_pos->a9,gcd_dvd_right->al,cast_ne_zero->ay,gcd_dvd_left->az,emod_nonneg->ec,ofNat_dvd_left->ie,ediv_one->iq,isCoprime_iff_gcd_eq_one->oa,one_le_abs->om,cast_zero->oy,cast_add->je,cast_sum->jf
open Int renaming fract_add_intCast->jq
open List renaming pairwise_iff_getElem->ku,mem_cons_self->ld,mem_cons_of_mem->mu,mem_ofFn->nt,mem_toFinset->tj,getD_eq_getElem->tp,map_cons->xc,prod_cons->aa,mem_map->e8,mem_filter->ed,mem_range->en,mem_iff_get->o2,ofFn_eq_map->o3,toFinset_card_of_nodup->oi,mem_cons->oz
open MeasureTheory renaming integral_const_mul->wf,Integrable->wl,volume->z0,integral_congr_ae->zq,IntegrableOn->ga,setIntegral_congr_fun->gp,norm_integral_le_integral_norm->gx,setIntegral_mono_on->bm,integral_mul_const->ck,integral_add->f8,measure_mono->kh,integral_add_right_eq_self->me,integral_nonneg->p9,integral_mono_of_nonneg->rt,integral_Iic_eq_integral_Iio->t7,integral_add_compl->us,integral_Icc_eq_integral_Ioc->e9,integral_add_left_eq_self->ek,setIntegral_le_integral->eu,setIntegral_congr_set->ez,integrable_zero->o6,integral_sub->on,ae_eq_univ->j3
open Metric renaming ball_mem_nhds->nn,mem_closedBall->eh
open MulChar renaming map_nonunit->r7
open Nat renaming cast_nonneg->qf,Coprime->qy,mul_div_cancel'->vd,Prime->vm,prime_of_mem_primeFactors->w5,factorial->wa,cast_pos->wc,mem_divisors->ww,pos_of_ne_zero->z6,cast_mul->zj,floor_le->zu,prime_dvd_prime_iff_eq->zz,eq_of_mul_eq_mul_left->yc,mul_le_mul_left->ye,mul_pos->yf,succ_pos->yn,gcd_dvd_right->yp,mul_le_mul_right->yw,gcd_dvd_left->g5,le_of_dvd->g6,lt_floor_add_one->gb,pow_le_pow_right->gc,mem_primeFactors->gu,cast_one->b8,gcd->bl,dvd_gcd->bo,dvd_of_mem_primeFactors->bq,sub_add_cancel->c5,add_le_add_right->c8,ceil_lt_add_one->cb
open Nat renaming coprime_of_dvd->ce,one_le_iff_ne_zero->cf,coprime_iff_gcd_eq_one->ci,mod_eq_of_lt->cn,div_lt_iff_lt_mul->cq,cast_prod->d4,choose->da,coprime_mul_iff_right->db,gcd_pos_of_pos_left->df,cast_sub->di,factorial_pos->dj,div_add_mod->dp,cast_ne_zero->ds,div_le_div_right->du,div_pos->dy,cast_sum->f9,lt_of_lt_of_eq->fa,mul_div_cancel_left->fd,log->fg,succ_le_of_lt->fh,div_le_self->fp,div_mul_le_self->fq,add_sub_cancel_left->fw,div_dvd_of_dvd->k4,cast_zero->k7,cast_pow->kj,cast_le->kn,cast_ofNat->l4,cast_add->li,mul_add_mod->ln
open Nat renaming card_Icc->m3,le_mul_of_pos_left->m4,totient_pos->m6,coprime_primes->mv,mul_le_mul->mw,pow_pos->mx,div_eq_of_lt->no,dvd_mul_left->np,pow_le_pow_left->p5,mul_add_div->pa,factorial_ne_zero->pj,coprime_mul_iff_left->pp,lt_pow_succ_log_self->ps,pow_log_le_self->r8,add_mul_mod_self_right->rl,add_sub_cancel->rm,mul_div_le->rn,one_le_two_pow->ro,le_div_iff_mul_le->rq,pos_of_dvd_of_pos->rr,two_pow_pos->ru,gcd_pos_of_pos_right->sf,add_le_add->ss,strong_induction_on->su,dvd_one->sy,card_Ioc->t8,ne_of_gt->t9,squarefree_mul->tc,coprime_prod_right_iff->tq,mul_dvd_mul_left->tr
open Nat renaming primeFactors_mul->ts,coprime_prod_left_iff->u8,add_le_add_left->ua,prod_primeFactors_of_squarefree->ud,ceil_le->uk,div_div_eq_div_mul->ut,dvd_of_mod_eq_zero->uu,gcd_comm->uw,totient_eq_mul_prod_factors->x4,le_of_not_lt->xa,succ_ne_zero->xb,lt_succ_iff->xp,prod_primeFactors_dvd->ag,dvd_add_right->am,card_eq_fintype_card->aq,floor_pos->ar,ceil_eq_zero->e0,dvd_add_left->e3,le_mul_of_pos_right->e4,coprime_one_right->ei,coprime_one_left->eo,floor_mono->ep,one_mem_divisors->er,lt_mul_div_succ->ex,div_mul_cancel->ig,mul_div_cancel->ii,zero_lt_succ->o4,exists_eq_succ_of_ne_zero->o7,mul_sub->o8,gcd_le_left->ob
open Nat renaming le_self_pow->oc,coprime_div_gcd_div_gcd->oj,eq_of_mul_eq_mul_right->oo,le_of_mul_le_mul_left->ou,sub_lt_left_of_lt_add->ov,choose_eq_zero_of_lt->j4,mul_dvd_mul_iff_left->j5,add_sub_add_right->jr
open Nat.Coprime renaming prod_right->n7,prod_left->pg
open Prod renaming ext->yk,swap_prod_mk->tk,fst_mul->ir,snd_mul->it
open Rat renaming cast_prod->j6,cast_inv->jg
open Real renaming log->q3,exp->qb,rpow_le_rpow_of_exponent_le->qg,rpow_natCast->qq,pi->v4,norm_eq_abs->vb,rpow_nonneg->vg,rpow_add->vh,sqrt->vq,log_nonneg->w7,exp_le_exp->w9,log_le_log->we,rpow_pos_of_pos->wx,exp_pos->z1,rpow_le_rpow->z2,rpow_mul->z3,rpow_neg->z8,rpow_one->za,one_le_rpow->y9,exp_nat_mul->gd,rpow_le_one_of_one_le_of_nonpos->gf,rpow_def_of_pos->gv,log_pow->bf,exp_one_lt_d9->bn,rpow_lt_one_of_one_lt_of_neg->bt,exp_add->bx,sqrt_nonneg->c6,rpow_zero->cj,exp_log->cl,log_exp->cm
open Real renaming rpow_le_rpow_of_nonpos->cw,tendsto_log_atTop->cx,add_one_le_exp->dg,log_le_sub_one_of_pos->dm,log_mul->dv,log_pos->fb,continuous_fourierChar->fi,rpow_two->k8,one_sub_inv_le_log_of_pos->ka,rpow_neg_one->ke,sqrt_le_sqrt->kf,sum_le_exp_of_nonneg->kv,log_div->l5,sq_sqrt->l6,norm_of_nonneg->lj,log_lt_log->lq,log_le_rpow_div->lx,rpow_sub->m9,sin->nx,exp_nonneg->pb,exp_mul->rz,exp_neg->s7,sqrt_mul->sg,one_le_exp->tf,pi_ne_zero->tg,sqrt_sq->u5,norm_fourier_le_integral_norm->uj,sqrt_eq_rpow->ux,log_rpow->xd,pi_pos->xj
open Real renaming continuous_sin->xr,cos->ac,sqrt_mul_self->ad,summable_nat_pow_inv->ah,sqrt_pos->au,log_le_iff_le_exp->ea,log_two_lt_d9->ij,log_inv->iu,rpow_intCast->iv,exp_lt_exp->od,summable_nat_rpow_inv->oq,exp_sum->jh,le_log_iff_exp_le->jj
open Set renaming Icc->wg,Ico->go,Ioi->be,mem_Ioi->k5,InjOn->ko,mem_Icc->l7,mem_Iio->lh,disjoint_left->mh,mem_ofPred_eq->nq,PairwiseDisjoint->pv,mem_inter_iff->pz,mem_iUnion₂->s8,mem_union->th,MapsTo->tt,sdiff_subset->u6,mem_iUnion->uy,mem_Ico->xk,uIcc->xl,mem_compl_iff->an,mem_univ->jk,union_sdiff_cancel->jl
open Subtype renaming ext->y3,ext_iff->ee
open ZMod renaming intCast_zmod_eq_zero_iff_dvd->ze,stdAddChar->zw,isUnit_iff_coprime->ya,natCast_zmod_val->yl,castHom->yr,val_natCast_of_lt->g4,natCast_self->gy,natCast_eq_zero_iff->nj,intCast_surjective->nr,natCast_eq_natCast_iff'->r5,inv_mul_of_unit->s9,card_units_eq_totient->tu,cast_natCast->iw
open intervalIntegral renaming integral_congr->bd,integral_eq_sub_of_hasDerivAt->dn,integral_add_adjacent_intervals->kw,norm_integral_le_of_norm_le_const->my,integral_const_mul->rf,norm_integral_le_integral_norm_uIoc->xy,integral_mul_deriv_eq_deriv_mul->ai


namespace GoldbachTypeI
open Complex Filter Metric Set ArithmeticFunction GoldbachQuasiRh
open scoped BigOperators Classical ArithmeticFunction.Moebius Topology
noncomputable section
def q0z (Θ:ℝ):ℝ:=(1 - Θ)/10
lemma qb4 {Θ:ℝ} (hΘhi:Θ<1):0< q0z Θ:=by dsimp[q0z];linarith
lemma qm3 {Θ:ℝ} (hΘlo:1/2<=Θ):q0z Θ<=1/20:=by dsimp[q0z];linarith
def q6j (x:ℕ):ℕ:=⌊(1/10:ℝ)*q3 (q3 (x:ℝ))/q3 2⌋₊
def q12 (x j:ℕ):ℝ:=(2:ℝ)^j*(q3 (x:ℝ))^(1/10:ℝ)
def q1n (x:ℕ):ℕ:=⌊qb ((q3 (x:ℝ))^(3/10:ℝ))⌋₊
def q02 (x h j:ℕ):Finset ℕ:=(q8 ⌊qb (q12 x j)⌋₊ ⌊qb (2*q12 x j)⌋₊).filter
 (fun p=>vm p/\¬ (p ∣ h))
lemma q1z {x h j p:ℕ} (hp:p∈q02 x h j):vm p:=(q4.mp hp).2.1
lemma q5k {x h j p:ℕ} (l:p∈q02 x h j):qy p h:=by
 have i:=q4.mp l;exact i.2.1.coprime_iff_not_dvd.mpr i.2.2
lemma qoe {x:ℕ} (hx:1<=x) (j:ℕ):0<=q12 x j:=by
 dsimp[q12];have hL:0<=q3 (x:ℝ):=w7 (by exact_mod_cast hx)
 positivity
lemma qp1 (x j:ℕ):q12 x (j+1)=2*q12 x j:=by
 dsimp[q12];rw[pow_succ'];ring
lemma qp0 {x i l:ℕ} (hx:1<=x) (h:i<=l) :q12 x i<=q12 x l:=by
 dsimp[q12];have hL:0<=q3 (x:ℝ):=w7 (by exact_mod_cast hx)
 exact q7 (gg (by norm_num) h) (vg hL _)
lemma q3c {x h l o:ℕ} (hx:1<=x) (z:l≠o) :Disjoint (q02 x h l) (q02 x h o):=by{
wlog hlt:l< o generalizing l o
. exact (this z.symm (by omega)).symm
rw[wr];intro p h0 h3;have h1:=qr.mp (q4.mp h0).1;have h2:=qr.mp (q4.mp h3).1
have i:2*q12 x l<=q12 x o:=by
 rw[<-qp1];exact qp0 hx (fh hlt)
have v:qb (2*q12 x l)<=qb (q12 x o):=w9.mpr i;have h4:⌊qb (2*q12 x l)⌋₊<=⌊qb (q12 x o)⌋₊:=ep v;omega}
lemma q57 {x j:ℕ} (hx:16<=x) (hj:j< q6j x) :2*q12 x j<=(q3 (x:ℝ))^(1/5:ℝ):=by{
have z:1< q3 (x:ℝ):=by
 have h3:qb 1<3:=by linarith [bn]
 have h2:(3:ℝ)<(x:ℝ):=by exact_mod_cast (by omega:3< x)
 rw[<-cm 1];exact lq (z1 1) (h3.trans h2)
have o:0< q3 (x:ℝ):=zero_lt_one.trans z;have i:0< q3 2:=fb (by norm_num)
have hB:((q6j x:ℕ):ℝ)<=(1/10:ℝ)*q3 (q3 (x:ℝ))/q3 2:=by
 dsimp[q6j];exact zu (yx (qs (by norm_num) (w7 z.le)) i.le)
have h4:((j+1:ℕ):ℝ)<=(q6j x:ℝ):=by exact_mod_cast fh hj
have h0:((j+1:ℕ):ℝ)*q3 2<=(1/10:ℝ)*q3 (q3 (x:ℝ)):=by
 have h1:=h4.trans hB;exact (wd i).mp h1
have v:(2:ℝ)^(j+1)<=(q3 (x:ℝ))^(1/10:ℝ):=by
 have l:(0:ℝ)<2:=by norm_num
 rw[<-qq,gv l,gv o];exact w9.mpr (by linarith)
calc
 2*q12 x j=(2:ℝ)^(j+1)*(q3 (x:ℝ))^(1/10:ℝ):=by dsimp[q12];rw[pow_succ'];ring
 _ <=(q3 (x:ℝ))^(1/10:ℝ)*(q3 (x:ℝ))^(1/10:ℝ):=q7 v (vg o.le _)
 _ = (q3 (x:ℝ))^(1/5:ℝ):=by rw[<-vh o];congr 1;norm_num}
lemma q9q {x h j p:ℕ} (hx:16<=x) (hj:j< q6j x)
  (hp:p∈q02 x h j):p<=q1n x:=by
 have i:=(qr.mp (q4.mp hp).1).2
 have o:1<=q3 (x:ℝ):=by{
have v:qb 1<3:=by linarith [bn]
have l:(3:ℝ)<(x:ℝ):=by exact_mod_cast (by omega:3< x)
rw[<-cm 1];exact (lq (z1 1) (v.trans l)).le}
 have z:2*q12 x j<=(q3 (x:ℝ))^(3/10:ℝ):=(q57 hx hj).trans
   (qg o (by norm_num))
 exact i.trans (ep (w9.mpr z))
def q3m (x h j n:ℕ):ℕ:=((q02 x h j).filter (fun p=>p ∣ n)).card
def q9h (x h n:ℕ):Finset ℕ:=(qi (q6j x)).filter (fun j=>0< q3m x h j n)
def qhl (x h k n:ℕ):Prop:=3*k<=(q9h x h n).card
def q6p (x h k n:ℕ):Prop:=(q9h x h n).card<3*k
def qdd (x h k:ℕ) (J:Finset ℕ) (n:ℕ):Prop:=J⊆q9h x h n/\J.card=3*k/\∀ j∈q9h x h n,j ∉ J->∀ i∈J,i< j
def q1f (x h k:ℕ) (J:Finset ℕ) (n:ℕ):ℝ:=if qdd x h k J n then 1 else 0
def qbu (S:Finset ℕ) (m:ℕ):Finset ℕ:=((S.sort (·<=·)).take m).toFinset
lemma qor {S:Finset ℕ} {m:ℕ} (hm:m<=S.card) :qbu S m⊆S/\(qbu S m).card=m/\∀ j∈S,j ∉ qbu S m->∀ i∈qbu S m,i< j:=by{
let L:=S.sort (·<=·);have hd:L.length=S.card:=Finset.length_sort (·<=·);have h3:L.Nodup:=Finset.sort_nodup S (·<=·)
have h4:L.Pairwise (·< ·):=Finset.pairwise_sort S (·<=·) |> fun h=>by
  have hg:L.Pairwise (·≠·):=h3;rw[ku] at h hg ⊢;intro i j hi hj he;exact ki (h i j hi hj he) (hg i j hi hj he)
have h2:(L.take m).Nodup:=h3.sublist (List.take_sublist m L);have v:(L.take m).length=m:=by rw[List.length_take,hd,min_eq_left hm]
refine ⟨?_,?_,?_⟩
. intro x hx;rw[qbu,tj] at hx;exact (lm (·<=·)).mp (List.mem_of_mem_take hx)
. rw[qbu,oi h2,v]
. intro j hl h6 i hb;rw[qbu,tj] at hb h6;obtain ⟨l,h7,rfl⟩:=List.getElem_of_mem hb
  have h0:l< m:=by
   have h1:=h7;rwa[v] at h1
  have z:l< L.length:=y6 h0 (by omega)
  have ha:j∈L:=(lm (·<=·)).mpr hl;obtain ⟨o,h8,rfl⟩:=List.getElem_of_mem ha
  have h9:m<=o:=by
   by_contra hlt;have hf:o<(L.take m).length:=(by omega);apply h6;have heq:(L.take m)[o]=L[o]:=List.getElem_take;rw[<-heq];exact List.getElem_mem hf
  have h5:(L.take m)[l]=L[l]:=List.getElem_take;rw[h5];exact (ku.mp h4) l o z h8 (by omega)}
lemma qnz {x h k:ℕ} {J1 J2:Finset ℕ} {n:ℕ}
  (h1:qdd x h k J1 n) (h2:qdd x h k J2 n):J1=J2:=by
 by_contra hne
 have l:¬ (J1⊆J2):=by
  intro o;exact hne (so o (by rw[h1.2.1,h2.2.1]))
 have i:¬ (J2⊆J1):=by
  intro o;exact hne (so o (by rw[h1.2.1,h2.2.1])).symm
 obtain ⟨a,v,h4⟩:=Finset.not_subset.mp l;obtain ⟨b,z,h5⟩:=Finset.not_subset.mp i;have h6:b< a:=h2.2.2 a (h1.1 v) h4 b z;have h7:a< b:=h1.2.2 b (h2.1 z) h5 a v;omega
lemma ql3 (x h k n:ℕ) :(if qhl x h k n then (1:ℝ) else 0)=∑ J∈(qi (q6j x)).powersetCard (3*k),q1f x h k J n:=by{
by_cases o:qhl x h k n
. rw[v8 o];let J0:=qbu (q9h x h n) (3*k);have i:=qor (S:=q9h x h n) (m:=3*k) o;have v:qdd x h k J0 n:=i
  have z:J0∈(qi (q6j x)).powersetCard (3*k):=by
   rw[qh];exact ⟨i.1.trans (zp _ _),i.2.1⟩
  rw[oe J0 z]
  . simp[q1f,v]
  . intro J _ hJne;simp only[q1f];rw[qu];intro l;exact hJne (qnz l v)
. rw[qu o];symm;refine qx fun J _=>?_;simp only[q1f];rw[qu];intro l;apply o;dsimp[qhl];rw[<-l.2.1];exact wk l.1}
def q0i (J:Finset ℕ) (k:ℕ):Finset ℕ:=(qi k).image (fun i=>(J.sort (·<=·)).getD (3*i) 0)
def qdc (J:Finset ℕ) (k:ℕ):Finset ℕ:=J \ q0i J k
def q6o (J:Finset ℕ):Finset ℕ:=if hne:J.Nonempty then (qi (J.max' hne)).filter (fun j=>j ∉ J) else ∅
def qfk (x h k:ℕ) (J:Finset ℕ) (n:ℕ):ℝ:=if ∀ j∈q0i J k,0< q3m x h j n then 1 else 0
def q6w (x h k:ℕ) (J:Finset ℕ) (n:ℕ):ℝ:=if (∀ j∈qdc J k,0< q3m x h j n)/\(∀ j∈q6o J,q3m x h j n=0)
 then 1 else 0
lemma q5m {J:Finset ℕ} {k:ℕ} (o:J.card=3*k) :q0i J k⊆J:=by
 intro j v;rw[q0i,vl] at v;obtain ⟨i,z,rfl⟩:=v;have l:3*i<(J.sort (·<=·)).length:=by rw[Finset.length_sort,o];have:=vv.mp z;omega
 rw[tp _ _ l];exact (lm (·<=·)).mp (List.getElem_mem l)
lemma qb3 {J:Finset ℕ} {k:ℕ} (o:J.card=3*k) :(q0i J k).card=k:=by
 let L:=J.sort (·<=·);have l:L.length=3*k:=by rw[Finset.length_sort,o]
 have i:L.Nodup:=Finset.sort_nodup J (·<=·);rw[q0i,rj]
 . simp
 . intro i1 v i2 z heq;have h1:3*i1< L.length:=(by rw[l];have:=vv.mp v;omega);have h2:3*i2< L.length:=(by rw[l];have:=vv.mp z;omega);dsimp only at heq;change L.getD (3*i1) 0=L.getD (3*i2) 0 at heq;rw[tp _ _ h1,tp _ _ h2] at heq;have h0:=(List.Nodup.getElem_inj_iff i).mp heq;omega
lemma qnm {J:Finset ℕ} {k:ℕ} (h0:J.card=3*k)
  {j1 j2:ℕ} (h1:j1∈q0i J k) (h2:j2∈q0i J k) (h5:j1< j2) :
  j1+3<=j2:=by
 let L:=J.sort (·<=·);have o:L.length=3*k:=by rw[Finset.length_sort,h0]
 have i:L.Pairwise (·< ·):=by
  have h:=Finset.pairwise_sort J (·<=·);have h6:L.Pairwise (·≠·):=Finset.sort_nodup J (·<=·);rw[ku] at h h6 ⊢;intro a b ha hb h4;exact ki (h a b ha hb h4) (h6 a b ha hb h4)
 rw[q0i,vl] at h1 h2;obtain ⟨l,hd,rfl⟩:=h1;obtain ⟨i2,he,rfl⟩:=h2;have v:3*l< L.length:=by rw[o];have:=vv.mp hd;omega
 have z:3*i2< L.length:=by rw[o];have:=vv.mp he;omega
 rw[tp _ _ v,tp _ _ z] at h5 ⊢
 have ho:l< i2:=by{
by_contra hge;have hf:i2<=l:=le_of_not_gt hge
rcases eq_or_lt_of_le hf with rfl | hgt
. exact lt_irrefl _ h5
. have:=(ku.mp i) (3*i2) (3*l) z v (by omega)
  omega}
 have h7:L[3*l]< L[3*l+1]:=
  (ku.mp i) (3*l) (3*l+1) v (by omega) (by omega)
 have h8:L[3*l+1]< L[3*l+2]:=
  (ku.mp i) (3*l+1) (3*l+2) (by omega) (by omega) (by omega)
 have h9:L[3*l+2]< L[3*i2]:=
  (ku.mp i) (3*l+2) (3*i2) (by omega) z (by omega)
 omega
lemma qef {x h k:ℕ} {J:Finset ℕ}
   (h0:J⊆qi (q6j x)) (o:J.card=3*k) (n:ℕ) :
   q1f x h k J n=qfk x h k J n*q6w x h k J n:=by
 have z:q0i J k⊆J:=q5m o
 by_cases hP:qdd x h k J n
 {
have ha:∀ j∈q0i J k,0< q3m x h j n:=fun j hj=>(q4.mp (hP.1 (z hj))).2;have h7:∀ j∈qdc J k,0< q3m x h j n:=fun j hj=>(q4.mp (hP.1 (zg.mp hj).1)).2
have h8:∀ j∈q6o J,q3m x h j n=0:=by{
intro j hj;dsimp[q6o] at hj
split_ifs at hj with hne
. have h1:=q4.mp hj;have he:j< J.max' hne:=vv.mp h1.1;have v:J.max' hne∈J:=Finset.max'_mem J hne
  have h4:j∈qi (q6j x):=by
    have h6:=vv.mp (h0 v);exact vv.mpr (he.trans h6)
  by_contra hpos;have l:j∈q9h x h n:=q4.mpr ⟨h4,z6 hpos⟩;have hq:=hP.2.2 j l h1.2 (J.max' hne) v;omega
. exact False.elim (Finset.notMem_empty j hj)}
have hb:(∀ j∈qdc J k,0< q3m x h j n)/\(∀ j∈q6o J,q3m x h j n=0):=⟨h7,h8⟩;simp only[q1f,qfk,q6w,v8 hP,v8 ha,v8 hb,wh]}
 {
simp only[q1f,qu hP]
by_cases hA:∀ j∈q0i J k,0< q3m x h j n
. by_cases hB:(∀ j∈qdc J k,0< q3m x h j n)/\(∀ j∈q6o J,q3m x h j n=0)
  {
exfalso;apply hP;refine ⟨?_,o,?_⟩
. intro j hj;refine q4.mpr ⟨h0 hj,?_⟩
  by_cases hf:j∈q0i J k
  . exact hA j hf
  . exact hB.1 j (zg.mpr ⟨hj,hf⟩)
. intro j l h3 i hd;have hne:J.Nonempty:=⟨i,hd⟩;have hn:0< q3m x h j n:=(q4.mp l).2;have hg:i<=J.max' hne:=Finset.le_max' J i hd;by_contra hle
  have h2:j< J.max' hne:=by
   have hi:j≠J.max' hne:=fun heq=>h3 (heq ▸ Finset.max'_mem J hne);omega
  have h5:j∈q6o J:=by
   dsimp[q6o];rw[dc hne];exact q4.mpr ⟨vv.mpr h2,h3⟩
  have ho:=hB.2 j h5;omega}
  . simp[qfk,q6w,hB]
. simp[qfk,hA]}
lemma qfl (x h k:ℕ) (J:Finset ℕ) (n:ℕ) :
  |q6w x h k J n|<=1:=by
 dsimp[q6w];split_ifs <;> norm_num
lemma qi0 {x h k:ℕ} (hx:1<=x) {J:Finset ℕ}
  (h3:J.card=3*k) {j0 p n:ℕ}
  (h6:j0∈q0i J k) (hp:p∈q02 x h j0) :
  q6w x h k J (p*n)=q6w x h k J n:=by
 have h0:vm p:=q1z hp
 have i:∀ j:ℕ,j≠j0->q3m x h j (p*n)=q3m x h j n:=by{
intro j h7;dsimp[q3m];congr 1;ext q;simp only[q4,and_congr_right_iff];intro hq;have z:vm q:=q1z hq;have h9:q≠p:=fun heq=>(wr.mp (q3c hx h7) hq) (heq ▸ hp);constructor
. intro h5
  rcases z.dvd_mul.mp h5 with hqpDvd | hqn
  . exact False.elim (h9 ((zz z h0).mp hqpDvd))
  . exact hqn
. intro hqn;exact yb hqn p}
 have v:∀ j∈qdc J k,j≠j0:=fun j hj heq=>(zg.mp hj).2 (heq ▸ h6)
 have l:∀ j∈q6o J,j≠j0:=by{
intro j hj heq;dsimp[q6o] at hj
split_ifs at hj with hne
. exact (q4.mp hj).2 (heq ▸ q5m h3 h6)
. exact Finset.notMem_empty j hj}
 dsimp[q6w]
 have h4 :((∀ j∈qdc J k,0< q3m x h j (p*n))/\(∀ j∈q6o J,q3m x h j (p*n)=0))<->((∀ j∈qdc J k,0< q3m x h j n)/\(∀ j∈q6o J,q3m x h j n=0)):=by{
constructor
. rintro ⟨h1,h2⟩
  exact ⟨fun j hj=>by rw[<-i j (v j hj)];exact h1 j hj,
   fun j hj=>by rw[<-i j (l j hj)];exact h2 j hj⟩
. rintro ⟨h1,h2⟩
  exact ⟨fun j hj=>by rw[i j (v j hj)];exact h1 j hj,
   fun j hj=>by rw[i j (l j hj)];exact h2 j hj⟩}
 by_cases o:(∀ j∈qdc J k,0< q3m x h j n)/\(∀ j∈q6o J,q3m x h j n=0)
 . rw[v8 (h4.mpr o),v8 o]
 . rw[qu (fun hc=>o (h4.mp hc)),qu o]
lemma ql4 {N:ℕ} (hN:1<=N) (R:ℕ) :(∑ r∈qi (R+1),(-1:ℝ)^r*(da N r:ℝ))=(-1:ℝ)^R*(da (N-1) R:ℝ):=by{
induction R with
| zero=>simp
| succ R ih=>
 rw[nh,ih]
 have i:da N (R+1)=da (N-1) R+da (N-1) (R+1):=by{
cases N with
| zero=>omega
| succ M=>simp[Nat.choose_succ_succ]}
 rw[i,li,pow_succ];ring}
private lemma qde (n k:ℕ) :(n+1)*da n k=(k+1)*da (n+1) (k+1):=by{
induction n generalizing k with
| zero=>
 cases k with
 | zero=>simp
 | succ k=>simp[j4 (by omega:1< k+1+1)]
| succ n ih=>
 cases k with
 | zero=>simp
 | succ k=>
  have i:=ih k;have l:=ih (k+1);rw[Nat.choose_succ_succ n k] at i;rw[Nat.choose_succ_succ (n+1) (k+1),Nat.choose_succ_succ n k];simp only[Nat.succ_eq_add_one] at i l ⊢;linarith}
lemma qid (N R:ℕ) (hN:1<=N) :da (N-1) R<=da N (R+1):=by{
cases N with
| zero=>omega
| succ M=>
 by_cases v:R<=M
 {
have l:(M+1)*da M R=(R+1)*da (M+1) (R+1):=qde M R
have i:(R+1)*da M R<=(R+1)*da (M+1) (R+1):=by
 rw[<-l];exact yw _ (by omega)
exact ou i (yn R)}
 . have o:M< R:=lt_of_not_ge v;simp only[rm];rw[j4 o];exact Nat.zero_le _}
lemma qev (n r:ℕ):da n r<=n^r:=by{
induction r generalizing n with
| zero=>simp
| succ r ih=>
 cases n with
 | zero=>simp
 | succ m=>
  have l:(r+1)*da (m+1) (r+1)=(m+1)*da m r:=(qde m r).symm
  have i:(r+1)*da (m+1) (r+1)<=(r+1)*(m+1)^(r+1):=by
   rw[l,pow_succ'];have o:da m r<=(m+1)^r:=(ih m).trans (p5 (Nat.le_succ m) r);have v:(m+1)*da m r<=(m+1)*(m+1)^r:=ye _ o;exact v.trans (m4 _ (yn r))
  exact ou i (yn r)}
lemma qkg (N m:ℕ) :(if N=0 then (1:ℝ) else 0)<=∑ r∈qi (2*m+1),(-1:ℝ)^r*(da N r:ℝ):=by{
by_cases hN:N=0
. subst hN;rw[v8 rfl,yo 0]
  . simp
  {
intro r _ l;simp[l]
cases r with
| zero=>exact False.elim (l rfl)
| succ k=>simp}
  . intro o;exact False.elim (o (vv.mpr (yn _)))
. rw[qu hN,ql4 (z6 hN) (2*m)];have i:(-1:ℝ)^(2*m)=1:=(by rw[pow_mul];norm_num);rw[i,zf];exact qf _}
lemma q9b (N R:ℕ) :
   |(if N=0 then (1:ℝ) else 0) - ∑ r∈qi (R+1),(-1:ℝ)^r*(da N r:ℝ)|<=(da N (R+1):ℝ):=by
 by_cases hN:N=0
 {
subst hN
have i:(∑ r∈qi (R+1),(-1:ℝ)^r*(da 0 r:ℝ))=1:=by{
rw[yo 0]
. simp
. intro r _ l
  cases r with
  | zero=>exact False.elim (l rfl)
  | succ k=>simp
. intro o;exact False.elim (o (vv.mpr (yn _)))}
rw[v8 rfl,i,ks,tv];exact qf _}
 . rw[qu hN,ql4 (z6 hN) R,zero_sub,mi,gk];simp only[abs_pow,mi,jm,one_pow,zf,Nat.abs_cast];exact_mod_cast qid N R (z6 hN)
lemma qja (N R:ℕ) :
  |(if 0< N then (1:ℝ) else 0) - ∑ r∈q9 1 R,(-1:ℝ)^(r+1)*(da N r:ℝ)|<=(da N (R+1):ℝ):=by
 have v:(if 0< N then (1:ℝ) else 0)=1-(if N=0 then (1:ℝ) else 0):=by
  by_cases hN:N=0 <;> simp[hN,z6]
 have l:(∑ r∈qi (R+1),(-1:ℝ)^r*(da N r:ℝ))=1 - ∑ r∈q9 1 R,(-1:ℝ)^(r+1)*(da N r:ℝ):=by{
have i:qi (R+1)=insert 0 (q9 1 R):=by ext r;simp;omega
rw[i,yv (by simp),Nat.choose_zero_right,pow_zero,b8,
 zf,sub_eq_add_neg,<-rb]
congr 1;refine q6 rfl fun r _=>?_;rw[pow_succ];ring}
 rw[v];have o:(1-(if N=0 then (1:ℝ) else 0)) - ∑ r∈q9 1 R,(-1:ℝ)^(r+1)*(da N r:ℝ)=-((if N=0 then (1:ℝ) else 0) - ∑ r∈qi (R+1),(-1:ℝ)^r*(da N r:ℝ)):=by rw[l];ring
 rw[o,mi];exact q9b N R
lemma qi1 {T:Finset ℕ} (hT:∀ p∈T,vm p) (n:ℕ) :(∏ p∈T,p) ∣ n<->∀ p∈T,p ∣ n:=by{
induction T using z5 with
| empty=>simp
| insert a S ha ih=>
 have v:vm a:=hT a (vo a S);have o:∀ p∈S,vm p:=fun p hp=>hT p (qv hp);rw[zm ha]
 have l:qy a (∏ p∈S,p):=by
  apply tq.mpr;intro p hp;have h0:=o p hp;have z:a≠p:=fun heq=>ha (heq ▸ hp);exact (mv v h0).mpr z
 have i:(a*∏ p∈S,p) ∣ n<->a ∣ n/\(∏ p∈S,p) ∣ n:=⟨fun h=>⟨(v6 _ _).trans h,(gz _ _).trans h⟩,fun h=>l.mul_dvd_of_dvd_of_dvd h.1 h.2⟩;rw[i,ih o];simp}
lemma q3r {A:Finset ℕ}
  (i:∀ p∈A,vm p) (r n:ℕ) :
  (da (A.filter (fun p=>p ∣ n)).card r:ℝ)=∑ T∈A.powersetCard r,if (∏ p∈T,p) ∣ n then (1:ℝ) else 0:=by
 rw[<-wb,qz,w4,wh,<-ni];congr 1;congr 1;ext T;simp only[qh,q4];constructor
 . rintro ⟨hTsub,hTcard⟩;refine ⟨⟨hTsub.trans (zp _ _),hTcard⟩,?_⟩;rw[qi1 (fun p hp=>i p ((zp _ _) (hTsub hp)))];exact fun p hp=>(q4.mp (hTsub hp)).2
 . rintro ⟨⟨hTsub,hTcard⟩,hdvd⟩;refine ⟨fun p hp=>q4.mpr ⟨hTsub hp,?_⟩,hTcard⟩;exact (qi1 (fun q hq=>i q (hTsub hq)) n).mp hdvd p hp
lemma q59 {A:Finset ℕ} {f:ℕ->ℝ} (hf:∀ p∈A,0<=f p) (r:ℕ) :(∑ T∈A.powersetCard r,∏ p∈T,f p)<=(∑ p∈A,f p)^r/(wa r:ℝ):=by{
induction r with
| zero=>simp
| succ r ih=>
 have o:((r+1:ℕ):ℝ)*(∑ T∈A.powersetCard (r+1),∏ p∈T,f p)<=(∑ p∈A,f p)*(∑ S∈A.powersetCard r,∏ p∈S,f p):=by{
have z:((r+1:ℕ):ℝ)*(∑ T∈A.powersetCard (r+1),∏ p∈T,f p)=∑ T∈A.powersetCard (r+1),∑ p∈T,∏ q∈T,f q:=by
 rw[qd];refine q6 rfl fun T hT=>?_;rw[qz,(qh.mp hT).2,w4]
rw[z]
have h0:(∑ p∈A,f p)*(∑ S∈A.powersetCard r,∏ q∈S,f q)=∑ p∈A,∑ S∈A.powersetCard r,f p*∏ q∈S,f q:=by
 rw[vj];refine q6 rfl fun p _=>qd _ _ _
rw[h0,rx,rx];let Φ:(Σ _ : Finset ℕ,ℕ)->(Σ _ : ℕ,Finset ℕ):=fun x=>⟨x.2,x.1.erase x.2⟩
have l:∀ x∈(A.powersetCard (r+1)).sigma (fun T=>T),Φ x∈A.sigma (fun _=>A.powersetCard r):=by
 intro ⟨T,p⟩ hx;rw[d8,qh] at hx;dsimp only at hx;rw[d8,qh];dsimp only[Φ];refine ⟨hx.1.1 hx.2,(xq p T).trans hx.1.1,?_⟩;rw[uc hx.2,hx.1.2];omega
have v:ko Φ ((A.powersetCard (r+1)).sigma (fun T=>T)):=by
 intro ⟨T1,p1⟩ h1 ⟨T2,p2⟩ h2 heq;rw[zx,d8] at h1 h2;dsimp only[Φ] at h1 h2 heq;have hp:p1=p2:=qt Sigma.fst heq;have h4:T1.erase p1=T2.erase p2:=(by have:=qt Sigma.snd heq;simpa using this);have hT:T1=T2:=(by rw[<-Finset.insert_erase h1.2,<-Finset.insert_erase h2.2,h4,hp]);exact Sigma.ext hT (heq_of_eq hp)
have h3:∀ x∈(A.powersetCard (r+1)).sigma (fun T=>T),(∏ q∈x.1,f q)=f (Φ x).1*∏ q∈(Φ x).2,f q:=by
 intro ⟨T,p⟩ hx;rw[d8] at hx;dsimp only[Φ] at hx ⊢;exact (dw T f hx.2).symm
let G:(Σ _ : ℕ,Finset ℕ)->ℝ:=fun y=>f y.1*∏ q∈y.2,f q
calc
 (∑ x∈(A.powersetCard (r+1)).sigma (fun T=>T),∏ q∈x.1,f q)
  = ∑ x∈(A.powersetCard (r+1)).sigma (fun T=>T),G (Φ x):=q6 rfl h3
 _ = ∑ y∈((A.powersetCard (r+1)).sigma (fun T=>T)).image Φ,G y:=(ba (f:=G) (fun a ha b hb h=>v ha hb h)).symm
 _ <=∑ y∈A.sigma (fun _=>A.powersetCard r),G y:=wu
   (fun y hy=>by obtain ⟨x,hx,rfl⟩:=vl.mp hy;exact l x hx)
   (fun y hy _=>by
    rw[d8,qh] at hy
    exact qs (hf y.1 hy.1) (zt fun q hq=>hf q (hy.2.1 hq)))}
 have h6:(0:ℝ)<((r+1:ℕ):ℝ):=by exact_mod_cast yn r
 have i:(wa (r+1):ℝ)=((r+1:ℕ):ℝ)*(wa r:ℝ):=by rw[Nat.factorial_succ,zj]
 rw[i,wy ((r+1:ℕ):ℝ),<-div_div,le_div_iff₀' h6]
 calc
  ((r+1:ℕ):ℝ)*(∑ T∈A.powersetCard (r+1),∏ p∈T,f p)
   <= (∑ p∈A,f p)*(∑ S∈A.powersetCard r,∏ p∈S,f p):=o
  _ <=(∑ p∈A,f p)*((∑ p∈A,f p)^r/(wa r:ℝ)):=q5 ih (qw hf)
  _ = (∑ p∈A,f p)^(r+1)/(wa r:ℝ):=by rw[pow_succ',fe]}
lemma q8t {u:ℝ} (hu:0<=u) {n:ℕ} (hn:1<=n) :u^n/(wa n:ℝ)<=(qb 1*u/(n:ℝ))^n:=by{
have o:∀ k:ℕ,(k:ℝ)^k/(wa k:ℝ)<=qb (k:ℝ):=by{
intro k
induction k with
| zero=>simp
| succ k ih=>
 by_cases z:k=0
 . subst z;simp[]
 have i:(0:ℝ)<(k:ℝ):=by exact_mod_cast z6 z
 have v:(1+1/(k:ℝ))^k<=qb 1:=by{
calc
 (1+1/(k:ℝ))^k<=(qb (1/(k:ℝ)))^k:=
  qp (by positivity) (by linarith [dg (1/(k:ℝ))]) k
 _ = qb ((k:ℝ)*(1/(k:ℝ))):=(gd _ k).symm
 _ = qb 1:=by rw[mul_one_div_cancel i.ne']}
 have h2:(((k+1:ℕ):ℝ)^(k+1))/(wa (k+1):ℝ)=(1+1/(k:ℝ))^k*((k:ℝ)^k/(wa k:ℝ)):=by{
rw[Nat.factorial_succ,zj,pow_succ',li,b8]
have h1:(1+1/(k:ℝ))^k*(k:ℝ)^k=((k:ℝ)+1)^k:=by
 rw[<-b6];congr 1;field_simp [i.ne']
have h4:(wa k:ℝ)≠0:=(by exact_mod_cast pj k);have h3:(k:ℝ)+1≠0:=(by positivity)
calc
 ((k:ℝ)+1)*((k:ℝ)+1)^k/(((k:ℝ)+1)*(wa k:ℝ))
  = ((k:ℝ)+1)^k/(wa k:ℝ):=mul_div_mul_left _ _ h3
 _ = (1+1/(k:ℝ))^k*(k:ℝ)^k/(wa k:ℝ):=by rw[h1]
 _ = (1+1/(k:ℝ))^k*((k:ℝ)^k/(wa k:ℝ)):=by rw[fe]}
 rw[h2,li,b8,bx]
 exact ql ih v (by positivity) (pb _) |> fun h=>by
  rw[wy] at h;exact h}
have l:(0:ℝ)<(n:ℝ):=by exact_mod_cast hn
have h1:=o n
rw[show qb (n:ℝ)=(qb 1)^n by
 rw[<-gd,wh]] at h1
calc
 u^n/(wa n:ℝ)
  = (u/(n:ℝ))^n*((n:ℝ)^n/(wa n:ℝ)):=by rw[ev];field_simp [l.ne']
 _ <=(u/(n:ℝ))^n*(qb 1)^n:=q5 h1 (gj (yx hu l.le) n)
 _ = (qb 1*u/(n:ℝ))^n:=by rw[<-b6];congr 1;ring}
lemma qhf {A:Finset ℕ} {f:ℕ->ℝ}
   (h6:∀ p∈A,0<=f p) (m:ℕ)
   (he:2*(∑ p∈A,f p)<=((2*m+1:ℕ):ℝ)) :
   (∑ r∈qi (2*m+1),(-1:ℝ)^r*(∑ T∈A.powersetCard r,∏ p∈T,f p))<=(∏ p∈A,(1-f p))+2*(∑ p∈A,f p)^(2*m+1)/(wa (2*m+1):ℝ):=by
 let S:ℝ:=∑ p∈A,f p;have hn:0<=S:=qw h6
 have i:(∏ p∈A,(1-f p))=∑ r∈qi (A.card+1),(-1:ℝ)^r*(∑ T∈A.powersetCard r,∏ p∈T,f p):=by{
have h1:(∏ p∈A,(1-f p))=∑ T∈A.powerset,(-1:ℝ)^T.card*∏ p∈T,f p:=by
 have h:=Finset.prod_add (fun p=>-f p) (fun _=>(1:ℝ)) A
 have ha:(∏ p∈A,(1-f p))=∏ p∈A,(-f p+1):=
   vx rfl fun p _=>by ring
 rw[ha,h];refine q6 rfl fun T _=>by simp[Finset.prod_neg]
rw[h1]
have h4:(∑ T∈A.powerset,(-1:ℝ)^T.card*∏ p∈T,f p)=∑ r∈qi (A.card+1),∑ T∈A.powersetCard r,(-1:ℝ)^r*∏ p∈T,f p:=by{
have o:(∑ r∈qi (A.card+1),∑ T∈A.powersetCard r,(-1:ℝ)^r*∏ p∈T,f p)=∑ r∈qi (A.card+1),∑ T∈A.powersetCard r,(-1:ℝ)^T.card*∏ p∈T,f p:=q6 rfl fun r _=>q6 rfl fun T hT=>by
   rw[(qh.mp hT).2]
rw[o,<-k3]
. congr 1;ext T;simp only[sj,w6,vv,qh];constructor
  . intro l;exact ⟨T.card,Nat.lt_succ_of_le (wk l),l,rfl⟩
  . rintro ⟨_,_,l,_⟩;exact l
. intro r1 _ r2 _ hj;dsimp[Function.onFun];rw[wr];intro T h1 h2;exact hj ((qh.mp h1).2.symm.trans (qh.mp h2).2)}
rw[h4];refine q6 rfl fun r _=>(qd _ _ _).symm}
 by_cases hi:A.card<2*m+1
 {
have hf:(∑ r∈qi (2*m+1),(-1:ℝ)^r*(∑ T∈A.powersetCard r,∏ p∈T,f p))=∏ p∈A,(1-f p):=by
 rw[i];symm;refine bj (io (by omega)) fun r _ hrNot=>?_
 have hg:A.card< r:=(by rw[vv] at hrNot;omega);simp[Finset.powersetCard_eq_empty.mpr hg]
rw[hf];linarith [show (0:ℝ)<=2*S^(2*m+1)/(wa (2*m+1):ℝ) by positivity]}
 {
have ho:2*m+1<=A.card:=le_of_not_gt hi
have h0:(∑ r∈qi (2*m+1),(-1:ℝ)^r*(∑ T∈A.powersetCard r,∏ p∈T,f p))-(∏ p∈A,(1-f p))=-(∑ r∈bz (2*m+1) (A.card+1),(-1:ℝ)^r*(∑ T∈A.powersetCard r,∏ p∈T,f p)):=by
 rw[i,<-Finset.sum_range_add_sum_Ico _ (by omega:2*m+1<=A.card+1)]
 ring
suffices hTail:|∑ r∈bz (2*m+1) (A.card+1),(-1:ℝ)^r*(∑ T∈A.powersetCard r,∏ p∈T,f p)|<=2*S^(2*m+1)/(wa (2*m+1):ℝ) by
 have h9:|(∑ r∈qi (2*m+1),(-1:ℝ)^r*(∑ T∈A.powersetCard r,∏ p∈T,f p))-(∏ p∈A,(1-f p))|<=2*S^(2*m+1)/(wa (2*m+1):ℝ):=(by rw[h0,mi];exact hTail);linarith [(d5.mp h9).2]
have h5:∀ r∈bz (2*m+1) (A.card+1),S^r/(wa r:ℝ)<=(1/2:ℝ)^(r-(2*m+1))*(S^(2*m+1)/(wa (2*m+1):ℝ)):=by{
intro r hr;have z:2*m+1<=r:=(kz.mp hr).1;obtain ⟨k,rfl⟩:=Nat.exists_eq_add_of_le z;rw[fw];clear hr z
induction k with
| zero=>simp
| succ k ih=>
  have h3:S^(2*m+1+(k+1))/(wa (2*m+1+(k+1)):ℝ)<=(1/2:ℝ)*(S^(2*m+1+k)/(wa (2*m+1+k):ℝ)):=by{
rw[show 2*m+1+(k+1)=(2*m+1+k)+1 by omega,pow_succ',Nat.factorial_succ,
 zj,<-div_div]
have hd:(0:ℝ)<(((2*m+1+k)+1:ℕ):ℝ):=by positivity
have hb:S/(((2*m+1+k)+1:ℕ):ℝ)<=1/2:=by
 rw[gs hd (by norm_num)]
 have hm:((2*m+1:ℕ):ℝ)<=(((2*m+1+k)+1:ℕ):ℝ):=by
  exact_mod_cast (by omega:2*m+1<=2*m+1+k+1)
 linarith
calc
 S*S^(2*m+1+k)/(((2*m+1+k)+1:ℕ):ℝ)/(wa (2*m+1+k):ℝ)
  = (S/(((2*m+1+k)+1:ℕ):ℝ))*
    (S^(2*m+1+k)/(wa (2*m+1+k):ℝ)):=by ring
 _ <=(1/2:ℝ)*(S^(2*m+1+k)/(wa (2*m+1+k):ℝ)):=
   q7 hb (by positivity)}
  calc
   S^(2*m+1+(k+1))/(wa (2*m+1+(k+1)):ℝ)
    <= (1/2:ℝ)*(S^(2*m+1+k)/(wa (2*m+1+k):ℝ)):=h3
   _ <=(1/2:ℝ)*((1/2:ℝ)^k*(S^(2*m+1)/(wa (2*m+1):ℝ))):=
     q5 ih (by norm_num)
   _ = (1/2:ℝ)^(k+1)*(S^(2*m+1)/(wa (2*m+1):ℝ)):=by rw[pow_succ'];ring}
calc
 |∑ r∈bz (2*m+1) (A.card+1),(-1:ℝ)^r*(∑ T∈A.powersetCard r,∏ p∈T,f p)|
   <= ∑ r∈bz (2*m+1) (A.card+1),
     |(-1:ℝ)^r*(∑ T∈A.powersetCard r,∏ p∈T,f p)|:=zv _ _
 _ <=∑ r∈bz (2*m+1) (A.card+1),(1/2:ℝ)^(r-(2*m+1))*(S^(2*m+1)/(wa (2*m+1):ℝ)):=by
    refine qc fun r hr=>?_;rw[gk,abs_pow,mi,jm,one_pow,zf,vz (qw fun T hT=>zt fun p hp=>h6 p ((qh.mp hT).1 hp))];exact (q59 h6 r).trans (h5 r hr)
 _ = (∑ r∈bz (2*m+1) (A.card+1),(1/2:ℝ)^(r-(2*m+1)))*(S^(2*m+1)/(wa (2*m+1):ℝ)):=(vj _ _ _).symm
 _ <=2*(S^(2*m+1)/(wa (2*m+1):ℝ)):=by{
refine q7 ?_ (by positivity)
have v:(∑ r∈bz (2*m+1) (A.card+1),(1/2:ℝ)^(r-(2*m+1)))=∑ k∈qi (A.card+1-(2*m+1)),(1/2:ℝ)^k:=by
 refine cu (fun r _=>r-(2*m+1)) ?_ ?_ ?_ (fun _ _=>rfl)
 . intro r hr;rw[kz] at hr;rw[vv];omega
 . intro r1 h1 r2 h2 heq;rw[kz] at h1 h2;omega
 . intro k hk;rw[vv] at hk;refine ⟨k+(2*m+1),kz.mpr ⟨by omega,by omega⟩,by omega⟩
rw[v,geom_sum_eq (by norm_num:(1/2:ℝ)≠1)]
have hq:(0:ℝ)<=(1/2:ℝ)^(A.card+1-(2*m+1)):=by positivity
have hl:((1/2:ℝ)^(A.card+1-(2*m+1))-1)/((1/2:ℝ)-1)=
  2-2*(1/2:ℝ)^(A.card+1-(2*m+1)):=by ring
linarith}
 _ = 2*S^(2*m+1)/(wa (2*m+1):ℝ):=by ring}
lemma qo2 {T:Finset ℕ} (v:∀ p∈T,vm p) :(∏ p∈T,p).totient=∏ p∈T,(p-1):=by{
induction T using z5 with
| empty=>simp
| insert a S ha ih=>
 have o:vm a:=v a (vo a S);have l:∀ p∈S,vm p:=fun p hp=>v p (qv hp)
 have i:qy a (∏ p∈S,p):=by
  apply tq.mpr;intro p hp;exact (mv o (l p hp)).mpr (fun heq=>ha (heq ▸ hp))
 rw[zm ha,zm ha,Nat.totient_mul i,Nat.totient_prime o,ih l]}
lemma qba {T:Finset ℕ} (v:∀ p∈T,vm p) :Squarefree (∏ p∈T,p):=by{
induction T using z5 with
| empty=>simp
| insert a S ha ih=>
 have o:vm a:=v a (vo a S);have l:∀ p∈S,vm p:=fun p hp=>v p (qv hp)
 have i:qy a (∏ p∈S,p):=by
  apply tq.mpr;intro p hp;exact (mv o (l p hp)).mpr (fun heq=>ha (heq ▸ hp))
 rw[zm ha];exact (tc i).mpr ⟨o.squarefree,ih l⟩}
structure PatternDivisorData where
 D_main:Finset ℕ
 D_err:Finset ℕ
 c:ℕ->ℝ
 e:ℕ->ℝ
def q5v (P:Finset ℕ) (b:Bool) (n:ℕ):ℝ:=if b then (if 0<(P.filter (fun p=>p ∣ n)).card then 1 else 0)
 else (if (P.filter (fun p=>p ∣ n)).card=0 then 1 else 0)
private lemma qaa {p:ℕ} (l:vm p) {T:Finset ℕ}
  (h:p ∣ ∏ q∈T,q):∃ q∈T,p ∣ q:=by
 induction T using z5 with
 | empty=>rw[na] at h;exact False.elim (l.not_dvd_one h)
 | insert a U ha ih=>
  rw[zm ha] at h
  rcases l.dvd_mul.mp h with hpa | hpU
  . exact ⟨a,vo a U,hpa⟩
  . obtain ⟨q,o,i⟩:=ih hpU;exact ⟨q,qv o,i⟩
private lemma qdr (L:List (Finset ℕ × Bool)) (n:ℕ) :
  |(L.map (fun x=>q5v x.1 x.2 n)).prod|<=1:=by
 induction L with
 | nil=>simp
 | cons y ys ih=>
  simp only[xc,aa,gk];have i:|q5v y.1 y.2 n|<=1:=by dsimp[q5v];split_ifs <;> norm_num
  exact (ql i ih (z9 _) wm).trans_eq (wh 1)
set_option maxHeartbeats 2000000 in
theorem qhm (L:List (Finset ℕ × Bool)) (R Mmax:ℕ) (Smax:ℝ)
  (_hR:1<=R) (hMmax:1<=Mmax) (hSmax:0<=Smax)
  (hPrimes:∀ x∈L,∀ p∈x.1,vm p/\p<=Mmax)
  (hMass:∀ x∈L,(∑ p∈x.1,(1/(p:ℝ)))<=Smax)
  (hDisj:L.Pairwise (fun x y=>Disjoint x.1 y.1)) :
  ∃ data:PatternDivisorData,(∀ d∈data.D_main,1<=d/\Squarefree d/\d<=Mmax^(L.length*R)/\(∀ p:ℕ,vm p->p ∣ d->∃ x∈L,p∈x.1))/\(∀ d∈data.D_err,1<=d/\Squarefree d/\d<=Mmax^(L.length*(R+1))/\(∀ p:ℕ,vm p->p ∣ d->∃ x∈L,p∈x.1))/\(∀ d,0<=data.e d)/\(∀ n:ℕ,1<=n->
     |(L.map (fun x=>q5v x.1 x.2 n)).prod - ∑ d∈data.D_main,data.c d*(if d ∣ n then (1:ℝ) else 0)|<=∑ d∈data.D_err,data.e d*(if d ∣ n then (1:ℝ) else 0))/\
   (∑ d∈data.D_main,|data.c d| / (d:ℝ))<=qb ((L.length:ℝ)*Smax)/\
   (∑ d∈data.D_err,data.e d/(d:ℝ))<=(L.length:ℝ)*qb ((L.length:ℝ)*Smax)*(Smax^(R+1)/(wa (R+1):ℝ)):=by
 induction L with
 | nil=>
  refine ⟨⟨{1},∅,fun d=>if d=1 then 1 else 0,fun _=>0⟩,?_,?_,?_,?_,?_,?_⟩
  . intro d hd;rw[zl.mp hd];exact ⟨zo,squarefree_one,by simp,fun p hp hp1=>False.elim (hp.not_dvd_one hp1)⟩
  . intro d hd;exact False.elim (Finset.notMem_empty d hd)
  . intro _;exact zo
  . intro n _;simp
  . simp
  . simp
 | cons head tail ih=>
  rcases head with ⟨P,b⟩
  have hPprime:∀ p∈P,vm p:=fun p hp=>(hPrimes (P,b) ld p hp).1;have hPle:∀ p∈P,p<=Mmax:=fun p hp=>(hPrimes (P,b) ld p hp).2;have hPmass:(∑ p∈P,(1/(p:ℝ)))<=Smax:=hMass (P,b) ld;have hDisjTail:tail.Pairwise (fun x y=>Disjoint x.1 y.1):=(List.pairwise_cons.mp hDisj).2;have hDisjHead:∀ y∈tail,Disjoint P y.1:=(List.pairwise_cons.mp hDisj).1
  obtain ⟨dt,hDtMain,hDtErr,hDtEnn,hDtApprox,hDtMassMain,hDtMassErr⟩:=ih (fun x hx=>hPrimes x (mu _ hx))
      (fun x hx=>hMass x (mu _ hx)) hDisjTail
  let rRange:Finset ℕ:=if b then q9 1 R else qi (R+1);let signH:ℕ->ℝ:=fun r=>if b then (-1:ℝ)^(r+1) else (-1:ℝ)^r;let prodVal:Finset ℕ->ℕ:=fun T=>∏ p∈T,p
  have hProdCop (T:Finset ℕ) (hT:T⊆P) (d:ℕ)
     (hdP:∀ p:ℕ,vm p->p ∣ d->∃ y∈tail,p∈y.1) :
     qy (prodVal T) d:=by
   apply u8.mpr;intro p hp;have hpP:=hPprime p (hT hp);apply hpP.coprime_iff_not_dvd.mpr;intro hpd;obtain ⟨y,hy,hpy⟩:=hdP p hpP hpd;exact wr.mp (hDisjHead y hy) (hT hp) hpy
  have hProdInj {S1:Finset (Finset ℕ)} (hS1:∀ T∈S1,T⊆P) :ko prodVal S1:=by{
intro T1 h1 T2 h2 heq;ext p
have hiff (T:Finset ℕ) (hT:T⊆P):p∈T<->p∈(prodVal T).primeFactors:=by{
constructor
. intro hp;have hpP:=hPprime p (hT hp)
  have hpos:prodVal T≠0:=by
    dsimp[prodVal];exact sp.mpr fun q hq=>(hPprime q (hT hq)).ne_zero
  exact gu.mpr ⟨hpP,vr _ hp,hpos⟩
. intro hp;have hpP:=w5 hp;have hpd:=bq hp
  have hExists:∃ q∈T,p ∣ q:=by{
dsimp[prodVal] at hpd;clear hp h1 h2 heq
induction T using z5 with
| empty=>rw[na] at hpd;exact False.elim (hpP.not_dvd_one hpd)
| insert a U ha ihU=>
  rw[zm ha] at hpd
  rcases hpP.dvd_mul.mp hpd with hpa | hpU
  . exact ⟨a,vo a U,hpa⟩
  . obtain ⟨q,hq,hpq⟩:=ihU (fun q hq=>hT (qv hq)) hpU;exact ⟨q,qv hq,hpq⟩}
  obtain ⟨q,hqT,hpq⟩:=hExists;have hEq:=(zz hpP (hPprime q (hT hqT))).mp hpq;rwa[hEq]}
rw[hiff T1 (hS1 T1 h1),hiff T2 (hS1 T2 h2),heq]}
  let P_main:Finset (Finset ℕ):=rRange.biUnion (fun r=>P.powersetCard r);let P_abs:Finset (Finset ℕ):=(qi (R+1)).biUnion (fun r=>P.powersetCard r);let P_err:Finset (Finset ℕ):=P.powersetCard (R+1)
  have hP_main_sub:∀ T∈P_main,T⊆P/\T.card<=R:=by{
intro T hT;obtain ⟨r,hr,hTr⟩:=w6.mp hT;have h1:=qh.mp hTr
have hrLe:r<=R:=by
  dsimp[rRange] at hr
  split_ifs at hr <;> simp at hr <;> omega
exact ⟨h1.1,by omega⟩}
  have hP_abs_sub:∀ T∈P_abs,T⊆P/\T.card<=R:=by
   intro T hT;obtain ⟨r,hr,hTr⟩:=w6.mp hT;have h1:=qh.mp hTr;have hrLe:r<=R:=(by simp at hr;omega);exact ⟨h1.1,by omega⟩
  have hP_err_sub:∀ T∈P_err,T⊆P/\T.card=R+1:=fun T hT=>qh.mp hT
  have hMulInj {U:Finset (Finset ℕ)} {V:Finset ℕ}
     (hU:∀ T∈U,T⊆P)
     (hV:∀ d∈V,1<=d/\∀ p:ℕ,vm p->p ∣ d->∃ y∈tail,p∈y.1) :
     ko (fun x:Finset ℕ × ℕ=>prodVal x.1*x.2) (U ×ˢ V):=by
   intro ⟨T1,d1⟩ h1 ⟨T2,d2⟩ h2 heq;rw[Set.mem_prod,zx,zx] at h1 h2;dsimp only at heq;have hCop12:=hProdCop T1 (hU T1 h1.1) d2 (hV d2 h2.2).2;have hCop21:=hProdCop T2 (hU T2 h2.1) d1 (hV d1 h1.2).2;have hdvd12:prodVal T1 ∣ prodVal T2:=hCop12.dvd_of_dvd_mul_right ⟨d1,heq.symm⟩;have hdvd21:prodVal T2 ∣ prodVal T1:=hCop21.dvd_of_dvd_mul_right ⟨d2,heq⟩;have hProdEq:prodVal T1=prodVal T2:=Nat.dvd_antisymm hdvd12 hdvd21;have hTeq:T1=T2:=hProdInj hU h1.1 h2.1 hProdEq;have hPos:0< prodVal T1:=vp fun p hp=>(hPprime p (hU T1 h1.1 hp)).pos;have hdeq:d1=d2:=yc hPos (by rw[heq,hProdEq])
   exact yk hTeq hdeq
  let D_main_new:Finset ℕ:=(P_main ×ˢ dt.D_main).image (fun x=>prodVal x.1*x.2);let D_err_1:Finset ℕ:=(P_err ×ˢ ({1}:Finset ℕ)).image (fun x=>prodVal x.1*x.2);let D_err_2:Finset ℕ:=(P_abs ×ˢ dt.D_err).image (fun x=>prodVal x.1*x.2);let D_err_new:Finset ℕ:=D_err_1∪D_err_2;let c_new:ℕ->ℝ:=fun d=>∑ x∈(P_main ×ˢ dt.D_main).filter (fun x=>prodVal x.1*x.2=d),signH x.1.card*dt.c x.2;let e_new:ℕ->ℝ:=fun d=>(∑ T∈P_err.filter (fun T=>prodVal T=d),(1:ℝ))+(∑ x∈(P_abs ×ˢ dt.D_err).filter (fun x=>prodVal x.1*x.2=d),dt.e x.2)
  have hFib {α:Type} (S:Finset α) (φ:α->ℕ) (g:α->ℝ) (h:ℕ->ℝ) :(∑ d∈S.image φ,(∑ x∈S.filter (fun x=>φ x=d),g x)*h d)=∑ x∈S,g x*h (φ x):=by{
have h1:∀ d∈S.image φ,(∑ x∈S.filter (fun x=>φ x=d),g x)*h d=∑ x∈S.filter (fun x=>φ x=d),g x*h (φ x):=by
  intro d _;rw[vj];refine q6 rfl fun x hx=>by rw[(q4.mp hx).2]
rw[q6 rfl h1,<-k3]
. congr 1;ext x;simp only[w6,vl,q4];constructor
  . rintro ⟨_,_,hx,_⟩;exact hx
  . intro hx;exact ⟨φ x,⟨x,hx,rfl⟩,hx,rfl⟩
. intro d1 _ d2 _ hne;dsimp[Function.onFun];rw[wr];intro x h1 h2;exact hne ((q4.mp h1).2.symm.trans (q4.mp h2).2)}
  have hProdLe (T:Finset ℕ) (hT:T⊆P):prodVal T<=Mmax^T.card:=by{
calc
  prodVal T=∏ p∈T,p:=rfl
  _ <=∏ _p∈T,Mmax:=co fun p hp=>hPle p (hT hp)
  _ = Mmax^T.card:=zr Mmax}
  have hHeadT (n:ℕ) :(∑ T∈P_main,signH T.card*(if prodVal T ∣ n then (1:ℝ) else 0))=∑ r∈rRange,signH r*(da (P.filter (fun p=>p ∣ n)).card r:ℝ):=by{
rw[k3]
. refine q6 rfl fun r _=>?_;rw[q3r hPprime r n,qd];refine q6 rfl fun T hT=>by rw[(qh.mp hT).2]
. intro r1 _ r2 _ hne;dsimp[Function.onFun];rw[wr];intro T h1 h2;exact hne ((qh.mp h1).2.symm.trans (qh.mp h2).2)}
  have hHeadAbs (n:ℕ) :
     |(∑ T∈P_main,signH T.card*(if prodVal T ∣ n then (1:ℝ) else 0))|<=∑ T∈P_abs,(if prodVal T ∣ n then (1:ℝ) else 0):=by
   have hSub:P_main⊆P_abs:=by{
intro T hT;obtain ⟨r,hr,hTr⟩:=w6.mp hT;refine w6.mpr ⟨r,?_,hTr⟩;dsimp[rRange] at hr
split_ifs at hr <;> simp at hr ⊢ <;> omega}
   calc
     |∑ T∈P_main,signH T.card*(if prodVal T ∣ n then (1:ℝ) else 0)|
       <= ∑ T∈P_main,|signH T.card*(if prodVal T ∣ n then (1:ℝ) else 0)|:=zv _ _
     _ = ∑ T∈P_main,(if prodVal T ∣ n then (1:ℝ) else 0):=by{
refine q6 rfl fun T _=>?_;rw[gk];have hs1:|signH T.card| = 1:=(by dsimp[signH];split_ifs <;> simp);rw[hs1,zf,vz (by split_ifs <;> norm_num)]}
     _ <=∑ T∈P_abs,(if prodVal T ∣ n then (1:ℝ) else 0):=
         wu hSub fun _ _ _=>by split_ifs <;> norm_num
  have hHeadErr (n:ℕ) :
     |q5v P b n - ∑ T∈P_main,signH T.card*(if prodVal T ∣ n then (1:ℝ) else 0)|<=∑ T∈P_err,(if prodVal T ∣ n then (1:ℝ) else 0):=by
   rw[hHeadT n,<-q3r hPprime (R+1) n]
   cases b
   . simpa[q5v,rRange,signH] using q9b (P.filter (fun p=>p ∣ n)).card R
   . simpa[q5v,rRange,signH] using qja (P.filter (fun p=>p ∣ n)).card R
  have hRecipAbs:(∑ T∈P_abs,(1/(prodVal T:ℝ)))<=qb Smax:=by{
rw[k3]
. calc
    (∑ r∈qi (R+1),∑ T∈P.powersetCard r,(1/(prodVal T:ℝ)))
      <= ∑ r∈qi (R+1),Smax^r/(wa r:ℝ):=by{
refine qc fun r _=>?_
have hEq:(∑ T∈P.powersetCard r,(1/(prodVal T:ℝ)))=∑ T∈P.powersetCard r,∏ p∈T,(1/(p:ℝ)):=by
 refine q6 rfl fun T _=>?_;dsimp[prodVal];rw[d4,de,<-bk];simp only[de]
rw[hEq]
exact (q59 (fun _ _=>by positivity) r).trans
 (qm (qp (qw fun _ _=>by positivity) hPmass r)
  (qf _))}
    _ <=qb Smax:=kv hSmax (R+1)
. intro r1 _ r2 _ hne;dsimp[Function.onFun];rw[wr];intro T h1 h2;exact hne ((qh.mp h1).2.symm.trans (qh.mp h2).2)}
  have hRecipMain:(∑ T∈P_main,(1/(prodVal T:ℝ)))<=qb Smax:=by{
have hSub:P_main⊆P_abs:=by
  intro T hT;obtain ⟨r,hr,hTr⟩:=w6.mp hT;refine w6.mpr ⟨r,?_,hTr⟩;dsimp[rRange] at hr;split_ifs at hr <;> simp at hr ⊢ <;> omega
exact (wu hSub fun _ _ _=>by positivity).trans hRecipAbs}
  have hRecipErr:(∑ T∈P_err,(1/(prodVal T:ℝ)))<=Smax^(R+1)/(wa (R+1):ℝ):=by{
have hEq:(∑ T∈P_err,(1/(prodVal T:ℝ)))=∑ T∈P_err,∏ p∈T,(1/(p:ℝ)):=by
  refine q6 rfl fun T _=>?_;dsimp[prodVal];rw[d4,de,<-bk];simp only[de]
rw[hEq]
exact (q59 (fun _ _=>by positivity) (R+1)).trans
  (qm (qp (qw fun _ _=>by positivity) hPmass (R+1))
    (qf _))}
  refine ⟨⟨D_main_new,D_err_new,c_new,e_new⟩,?_,?_,?_,?_,?_,?_⟩
  ·
   intro d hd;obtain ⟨⟨T,d0⟩,hMem,rfl⟩:=vl.mp hd;rw[v9] at hMem;have hT:=hP_main_sub T hMem.1;have hd0:=hDtMain d0 hMem.2;have hCop:=hProdCop T hT.1 d0 hd0.2.2.2;have hPosT:1<=prodVal T:=vp fun p hp=>(hPprime p (hT.1 hp)).pos;refine ⟨yf hPosT hd0.1,(tc hCop).mpr ⟨qba (fun p hp=>hPprime p (hT.1 hp)),hd0.2.1⟩,?_,?_⟩
   {
calc
  prodVal T*d0<=Mmax^T.card*Mmax^(tail.length*R):=mw (hProdLe T hT.1) hd0.2.2.1
  _ <=Mmax^R*Mmax^(tail.length*R):=yw _ (gc hMmax hT.2)
  _ = Mmax^((tail.length+1)*R):=by rw[<-pow_add];congr 1;ring}
   {
intro p hp hpd
rcases hp.dvd_mul.mp hpd with hpT | hpd0
. obtain ⟨q,hqT,hpq⟩:=qaa hp hpT;have heq:=(zz hp (hPprime q (hT.1 hqT))).mp hpq;exact ⟨(P,b),ld,heq ▸ hT.1 hqT⟩
. obtain ⟨y,hy,hpy⟩:=hd0.2.2.2 p hp hpd0;exact ⟨y,mu _ hy,hpy⟩}
  ·
   intro d hd
   rcases bp.mp hd with hd1 | hd2
   {
obtain ⟨⟨T,u⟩,hMem,rfl⟩:=vl.mp hd1;rw[v9,zl] at hMem
rcases hMem with ⟨hTmem,rfl⟩
rw[wh];have hT:=hP_err_sub T hTmem;have hPosT:1<=prodVal T:=vp fun p hp=>(hPprime p (hT.1 hp)).pos;refine ⟨hPosT,qba (fun p hp=>hPprime p (hT.1 hp)),?_,?_⟩
. calc
    prodVal T<=Mmax^(R+1):=by rw[<-hT.2];exact hProdLe T hT.1
    _ <=Mmax^((tail.length+1)*(R+1)):=gc hMmax (m4 _ (yn _))
. intro p hp hpT;obtain ⟨q,hqT,hpq⟩:=qaa hp hpT;have heq:=(zz hp (hPprime q (hT.1 hqT))).mp hpq;exact ⟨(P,b),ld,heq ▸ hT.1 hqT⟩}
   {
obtain ⟨⟨T,d0⟩,hMem,rfl⟩:=vl.mp hd2;rw[v9] at hMem;have hT:=hP_abs_sub T hMem.1;have hd0:=hDtErr d0 hMem.2;have hCop:=hProdCop T hT.1 d0 hd0.2.2.2;have hPosT:1<=prodVal T:=vp fun p hp=>(hPprime p (hT.1 hp)).pos;refine ⟨yf hPosT hd0.1,(tc hCop).mpr ⟨qba (fun p hp=>hPprime p (hT.1 hp)),hd0.2.1⟩,?_,?_⟩
. calc
    prodVal T*d0<=Mmax^T.card*Mmax^(tail.length*(R+1)):=mw (hProdLe T hT.1) hd0.2.2.1
    _ <=Mmax^(R+1)*Mmax^(tail.length*(R+1)):=
      yw _ (gc hMmax (by omega))
    _ = Mmax^((tail.length+1)*(R+1)):=by rw[<-pow_add];congr 1;ring
. intro p hp hpd
  rcases hp.dvd_mul.mp hpd with hpT | hpd0
  . obtain ⟨q,hqT,hpq⟩:=qaa hp hpT;have heq:=(zz hp (hPprime q (hT.1 hqT))).mp hpq;exact ⟨(P,b),ld,heq ▸ hT.1 hqT⟩
  . obtain ⟨y,hy,hpy⟩:=hd0.2.2.2 p hp hpd0;exact ⟨y,mu _ hy,hpy⟩}
  ·
   intro d
   exact fk (qw fun _ _=>wm)
     (qw fun x _=>hDtEnn x.2)
  ·
   intro n hn;let Q_h:=q5v P b n;let Q_t:=(tail.map (fun x=>q5v x.1 x.2 n)).prod;let T_h:=∑ T∈P_main,signH T.card*(if prodVal T ∣ n then (1:ℝ) else 0);let T_t:=∑ d∈dt.D_main,dt.c d*(if d ∣ n then (1:ℝ) else 0);have hQtAbs:|Q_t|<=1:=qdr tail n
   have hMainEq:(∑ d∈D_main_new,c_new d*(if d ∣ n then (1:ℝ) else 0))=T_h*T_t:=by{
dsimp[D_main_new,c_new];rw[hFib (P_main ×ˢ dt.D_main) (fun x=>prodVal x.1*x.2) (fun x=>signH x.1.card*dt.c x.2) (fun d=>if d ∣ n then (1:ℝ) else 0)];rw[y4];dsimp[T_h,T_t];rw[vj];refine q6 rfl fun T hT=>?_;rw[qd];refine q6 rfl fun d0 hd0=>?_;have hCop:=hProdCop T (hP_main_sub T hT).1 d0 (hDtMain d0 hd0).2.2.2;have hdvdIff:(prodVal T*d0 ∣ n)<->(prodVal T ∣ n/\d0 ∣ n):=⟨fun h=>⟨(v6 _ _).trans h,(gz _ _).trans h⟩,fun h=>hCop.mul_dvd_of_dvd_of_dvd h.1 h.2⟩
have hIfEq:(if prodVal T*d0 ∣ n then (1:ℝ) else 0)=(if prodVal T ∣ n then (1:ℝ) else 0)*(if d0 ∣ n then (1:ℝ) else 0):=by{
by_cases h1:prodVal T ∣ n
. by_cases h2:d0 ∣ n
  . rw[v8 (hdvdIff.mpr ⟨h1,h2⟩),v8 h1,v8 h2,wh]
  . rw[qu (fun h=>h2 (hdvdIff.mp h).2),v8 h1,qu h2,zk]
. rw[qu (fun h=>h1 (hdvdIff.mp h).1),qu h1,zn]}
rw[hIfEq];ring}
   have hErrGe :(∑ T∈P_err,(if prodVal T ∣ n then (1:ℝ) else 0))+(∑ T∈P_abs,(if prodVal T ∣ n then (1:ℝ) else 0))*(∑ d∈dt.D_err,dt.e d*(if d ∣ n then (1:ℝ) else 0))<=∑ d∈D_err_new,e_new d*(if d ∣ n then (1:ℝ) else 0):=by{
have hSplit1:(∑ T∈P_err,(if prodVal T ∣ n then (1:ℝ) else 0))=∑ d∈D_err_1,(∑ T∈P_err.filter (fun T=>prodVal T=d),(1:ℝ))*(if d ∣ n then (1:ℝ) else 0):=by
  have hD1:D_err_1=P_err.image prodVal:=(by ext d;simp[D_err_1]);rw[hD1,hFib P_err prodVal (fun _=>(1:ℝ)) (fun d=>if d ∣ n then (1:ℝ) else 0)];simp
have hSplit2:(∑ T∈P_abs,(if prodVal T ∣ n then (1:ℝ) else 0))*(∑ d∈dt.D_err,dt.e d*(if d ∣ n then (1:ℝ) else 0))=∑ d∈D_err_2,(∑ x∈(P_abs ×ˢ dt.D_err).filter (fun x=>prodVal x.1*x.2=d),dt.e x.2)*(if d ∣ n then (1:ℝ) else 0):=by{
dsimp[D_err_2];rw[hFib (P_abs ×ˢ dt.D_err) (fun x=>prodVal x.1*x.2) (fun x=>dt.e x.2) (fun d=>if d ∣ n then (1:ℝ) else 0),y4,vj];refine q6 rfl fun T hT=>?_;rw[qd];refine q6 rfl fun d0 hd0=>?_;have hCop:=hProdCop T (hP_abs_sub T hT).1 d0 (hDtErr d0 hd0).2.2.2;have hdvdIff:(prodVal T*d0 ∣ n)<->(prodVal T ∣ n/\d0 ∣ n):=⟨fun h=>⟨(v6 _ _).trans h,(gz _ _).trans h⟩,fun h=>hCop.mul_dvd_of_dvd_of_dvd h.1 h.2⟩
have hIfEq:(if prodVal T*d0 ∣ n then (1:ℝ) else 0)=(if prodVal T ∣ n then (1:ℝ) else 0)*(if d0 ∣ n then (1:ℝ) else 0):=by{
by_cases h1:prodVal T ∣ n
. by_cases h2:d0 ∣ n
  . rw[v8 (hdvdIff.mpr ⟨h1,h2⟩),v8 h1,v8 h2,wh]
  . rw[qu (fun h=>h2 (hdvdIff.mp h).2),v8 h1,qu h2,zk]
. rw[qu (fun h=>h1 (hdvdIff.mp h).1),qu h1,zn]}
rw[hIfEq];ring}
have hSumAdd:(∑ d∈D_err_new,e_new d*(if d ∣ n then (1:ℝ) else 0))=(∑ d∈D_err_new,(∑ T∈P_err.filter (fun T=>prodVal T=d),(1:ℝ))*(if d ∣ n then (1:ℝ) else 0))+(∑ d∈D_err_new,(∑ x∈(P_abs ×ˢ dt.D_err).filter (fun x=>prodVal x.1*x.2=d),dt.e x.2)*(if d ∣ n then (1:ℝ) else 0)):=by
  rw[<-zc];refine q6 rfl fun d _=>by dsimp[e_new];ring
rw[hSplit1,hSplit2,hSumAdd]
exact zb
  (wu Finset.subset_union_left fun _ _ _=>
    qs (qw fun _ _=>wm) (by split_ifs <;> norm_num))
  (wu Finset.subset_union_right fun _ _ _=>
    qs (qw fun x _=>hDtEnn x.2) (by split_ifs <;> norm_num))}
   change |Q_h*Q_t - ∑ d∈D_main_new,c_new d*(if d ∣ n then (1:ℝ) else 0)|<=_;rw[hMainEq];have hTele:Q_h*Q_t-T_h*T_t=(Q_h-T_h)*Q_t+T_h*(Q_t-T_t):=(by ring);rw[hTele]
   calc
     |(Q_h-T_h)*Q_t+T_h*(Q_t-T_t)|
       <= |Q_h-T_h| * |Q_t|+|T_h| * |Q_t-T_t|:=by rw[<-gk,<-gk];exact lf _ _
     _ <=(∑ T∈P_err,(if prodVal T ∣ n then (1:ℝ) else 0))*1+(∑ T∈P_abs,(if prodVal T ∣ n then (1:ℝ) else 0))*(∑ d∈dt.D_err,dt.e d*(if d ∣ n then (1:ℝ) else 0)):=(zb (ql (hHeadErr n) hQtAbs (z9 _)
            (qw fun _ _=>by split_ifs <;> norm_num))
           (ql (hHeadAbs n) (hDtApprox n hn) (z9 _)
            (qw fun _ _=>by split_ifs <;> norm_num)))
     _ <=∑ d∈D_err_new,e_new d*(if d ∣ n then (1:ℝ) else 0):=by rw[wh];exact hErrGe
  ·
   have hAbsC:∀ d∈D_main_new,|c_new d| / (d:ℝ)<=(∑ x∈(P_main ×ˢ dt.D_main).filter (fun x=>prodVal x.1*x.2=d),|dt.c x.2|)*(1/(d:ℝ)):=by{
intro d _;rw[pw];refine qm ?_ (qf d)
calc
  |c_new d|<=∑ x∈(P_main ×ˢ dt.D_main).filter (fun x=>prodVal x.1*x.2=d),
      |signH x.1.card*dt.c x.2|:=zv _ _
  _ = ∑ x∈(P_main ×ˢ dt.D_main).filter (fun x=>prodVal x.1*x.2=d),|dt.c x.2|:=by{
refine q6 rfl fun x _=>?_;rw[gk];have hs1:|signH x.1.card| = 1:=by dsimp[signH];split_ifs <;> simp
rw[hs1,zf]}}
   calc
     (∑ d∈D_main_new,|c_new d| / (d:ℝ))
       <= ∑ d∈D_main_new,(∑ x∈(P_main ×ˢ dt.D_main).filter (fun x=>prodVal x.1*x.2=d),|dt.c x.2|)*(1/(d:ℝ)):=qc hAbsC
     _ = ∑ x∈P_main ×ˢ dt.D_main,|dt.c x.2| * (1/((prodVal x.1*x.2:ℕ):ℝ)):=hFib (P_main ×ˢ dt.D_main) (fun x=>prodVal x.1*x.2) (fun x=>|dt.c x.2|)
           (fun d=>1/(d:ℝ))
     _ = (∑ T∈P_main,(1/(prodVal T:ℝ)))*(∑ d0∈dt.D_main,|dt.c d0| / (d0:ℝ)):=by{
rw[y4,vj];refine q6 rfl fun T _=>?_;rw[qd];refine q6 rfl fun d0 _=>by rw[zj];ring}
     _ <=qb Smax*qb ((tail.length:ℝ)*Smax):=ql hRecipMain hDtMassMain
           (qw fun _ _=>yx (z9 _) (qf _))
           (pb _)
     _ = qb (((tail.length+1:ℕ):ℝ)*Smax):=by rw[<-bx,li,b8];congr 1;ring
  ·
   have hPart1:(∑ d∈D_err_new,(∑ T∈P_err.filter (fun T=>prodVal T=d),(1:ℝ))/(d:ℝ))=∑ T∈P_err,(1/(prodVal T:ℝ)):=by{
have hSub:P_err.image prodVal⊆D_err_new:=by
  intro d hd;apply b7;obtain ⟨T,hT,rfl⟩:=vl.mp hd;exact vl.mpr ⟨(T,1),v9.mpr ⟨hT,g9 1⟩,by simp⟩
have hZeroOut:∀ d∈D_err_new,d ∉ P_err.image prodVal->(∑ T∈P_err.filter (fun T=>prodVal T=d),(1:ℝ))/(d:ℝ)=0:=by{
intro d _ hdNot
have hEmpty:P_err.filter (fun T=>prodVal T=d)=∅:=by
  rw[mo];intro T hT heq;exact hdNot (vl.mpr ⟨T,hT,heq⟩)
rw[hEmpty,fc,zero_div]}
rw[<-bj hSub hZeroOut]
have hMulDiv1:(∑ d∈P_err.image prodVal,(∑ T∈P_err.filter (fun T=>prodVal T=d),(1:ℝ))/(d:ℝ))=∑ d∈P_err.image prodVal,(∑ T∈P_err.filter (fun T=>prodVal T=d),(1:ℝ))*(1/(d:ℝ)):=
  q6 rfl fun d _=>by ring
rw[hMulDiv1,hFib P_err prodVal (fun _=>(1:ℝ)) (fun d=>1/(d:ℝ))];simp}
   have hPart2:(∑ d∈D_err_new,(∑ x∈(P_abs ×ˢ dt.D_err).filter (fun x=>prodVal x.1*x.2=d),dt.e x.2)/(d:ℝ))=(∑ T∈P_abs,(1/(prodVal T:ℝ)))*(∑ d0∈dt.D_err,dt.e d0/(d0:ℝ)):=by{
have hSub:D_err_2⊆D_err_new:=Finset.subset_union_right
have hZeroOut:∀ d∈D_err_new,d ∉ D_err_2->(∑ x∈(P_abs ×ˢ dt.D_err).filter (fun x=>prodVal x.1*x.2=d),dt.e x.2)/(d:ℝ)=0:=by{
intro d _ hdNot
have hEmpty:(P_abs ×ˢ dt.D_err).filter (fun x=>prodVal x.1*x.2=d)=∅:=by
  rw[mo];intro x hx heq;exact hdNot (vl.mpr ⟨x,hx,heq⟩)
rw[hEmpty,fc,zero_div]}
rw[<-bj hSub hZeroOut]
have hMulDiv2:(∑ d∈D_err_2,(∑ x∈(P_abs ×ˢ dt.D_err).filter (fun x=>prodVal x.1*x.2=d),dt.e x.2)/(d:ℝ))=∑ d∈D_err_2,(∑ x∈(P_abs ×ˢ dt.D_err).filter (fun x=>prodVal x.1*x.2=d),dt.e x.2)*(1/(d:ℝ)):=
  q6 rfl fun d _=>by ring
rw[hMulDiv2,hFib (P_abs ×ˢ dt.D_err) (fun x=>prodVal x.1*x.2) (fun x=>dt.e x.2) (fun d=>1/(d:ℝ)),y4,vj];refine q6 rfl fun T _=>?_;rw[qd];refine q6 rfl fun d0 _=>by rw[zj];ring}
   have hSumSplit:(∑ d∈D_err_new,e_new d/(d:ℝ))=(∑ d∈D_err_new,(∑ T∈P_err.filter (fun T=>prodVal T=d),(1:ℝ))/(d:ℝ))+(∑ d∈D_err_new,(∑ x∈(P_abs ×ˢ dt.D_err).filter (fun x=>prodVal x.1*x.2=d),dt.e x.2)/(d:ℝ)):=by{
rw[<-zc];refine q6 rfl fun d _=>by dsimp[e_new];rw[add_div]}
   rw[hSumSplit,hPart1,hPart2];have hExpGe1:(1:ℝ)<=qb (((tail.length+1:ℕ):ℝ)*Smax):=tf (qs (qf _) hSmax);have hComb:qb Smax*qb ((tail.length:ℝ)*Smax)=qb (((tail.length+1:ℕ):ℝ)*Smax):=(by rw[<-bx,li,b8];congr 1;ring)
   calc
     (∑ T∈P_err,(1/(prodVal T:ℝ)))+(∑ T∈P_abs,(1/(prodVal T:ℝ)))*(∑ d0∈dt.D_err,dt.e d0/(d0:ℝ))
       <= Smax^(R+1)/(wa (R+1):ℝ)+qb Smax*((tail.length:ℝ)*qb ((tail.length:ℝ)*Smax)*(Smax^(R+1)/(wa (R+1):ℝ))):=
       (zb hRecipErr (ql hRecipAbs hDtMassErr (qw fun d0 _=>yx (hDtEnn d0) (qf d0)) (pb _)))
     _ <=1*qb (((tail.length+1:ℕ):ℝ)*Smax)*(Smax^(R+1)/(wa (R+1):ℝ))+(tail.length:ℝ)*qb (((tail.length+1:ℕ):ℝ)*Smax)*(Smax^(R+1)/(wa (R+1):ℝ)):=by{
apply zb
. rw[zf];exact kk (by positivity) hExpGe1
. rw[show qb Smax*((tail.length:ℝ)*qb ((tail.length:ℝ)*Smax)*(Smax^(R+1)/(wa (R+1):ℝ)))=(tail.length:ℝ)*(qb Smax*qb ((tail.length:ℝ)*Smax))*
      (Smax^(R+1)/(wa (R+1):ℝ)) by ring,hComb]}
     _ = ((tail.length+1:ℕ):ℝ)*qb (((tail.length+1:ℕ):ℝ)*Smax)*(Smax^(R+1)/(wa (R+1):ℝ)):=by rw[li,b8];ring
lemma q4x {a:ℝ} (ha:a<0) (b:ℕ) :Tendsto (fun x:ℕ=>(x:ℝ)^a*(q3 (x:ℝ))^b) atTop (𝓝 0):=by{
have h3:0 < -a:=neg_pos.mpr ha;let δ:ℝ:=(-a)/(2*((b:ℝ)+1));have h4:0< δ:=by dsimp[δ];positivity
have o:∀ᶠ x:ℕ in atTop,
  |(x:ℝ)^a*(q3 (x:ℝ))^b|<=(1/δ)^b*(x:ℝ)^(a/2):=by
 filter_upwards [Filter.eventually_ge_atTop 2] with x hx
 have i:(0:ℝ)<(x:ℝ):=by exact_mod_cast (by omega:0< x)
 have l:0<=q3 (x:ℝ):=w7 (by exact_mod_cast (by omega:1<=x))
 rw[vz (qs (vg i.le _) (gj l b))];have h0:q3 (x:ℝ)<=(x:ℝ)^δ/δ:=lx i.le h4
 have h2:(q3 (x:ℝ))^b<=(1/δ)^b*(x:ℝ)^((b:ℝ)*δ):=by{
calc
 (q3 (x:ℝ))^b<=((x:ℝ)^δ/δ)^b:=qp l h0 b
 _ = (1/δ)^b*((x:ℝ)^δ)^b:=by rw[ev,one_div_pow];ring
 _ = (1/δ)^b*(x:ℝ)^((b:ℝ)*δ):=by rw[<-qq ((x:ℝ)^δ) b,<-z3 i.le,wy δ (b:ℝ)]}
 have z:a+(b:ℝ)*δ<=a/2:=by{
dsimp[δ]
have h1:(b:ℝ)*((-a)/(2*((b:ℝ)+1)))<=(-a)/2:=by
 rw[mul_div_assoc',gs (by positivity) (by norm_num)]
 nlinarith [qf (α:=ℝ) b]
linarith}
 calc
  (x:ℝ)^a*(q3 (x:ℝ))^b
   <= (x:ℝ)^a*((1/δ)^b*(x:ℝ)^((b:ℝ)*δ)):=q5 h2 (vg i.le _)
  _ = (1/δ)^b*((x:ℝ)^a*(x:ℝ)^((b:ℝ)*δ)):=by ring
  _ = (1/δ)^b*(x:ℝ)^(a+(b:ℝ)*δ):=by rw[<-vh i]
  _ <=(1/δ)^b*(x:ℝ)^(a/2):=q5
    (qg (by exact_mod_cast (by omega:1<=x)) z)
    (by positivity)
have v:Tendsto (fun x:ℕ=>(1/δ)^b*(x:ℝ)^(a/2)) atTop (𝓝 0):=by
 have h:=(tendsto_const_nhds (x:=(1/δ)^b)).mul
  ((tendsto_rpow_neg_atTop (show 0 < -(a/2) by linarith)).comp tendsto_natCast_atTop_atTop)
 simpa only [zk,Function.comp_def,neg_neg] using h
exact squeeze_zero_norm' (by
 filter_upwards [o] with x hx;simpa only [vb] using hx) v}
lemma qkd :∃ Cpp:ℝ,0<=Cpp/\∀ y N:ℕ,(∑ n∈(q8 y N).filter (fun n=>¬ vm n),vonMangoldt n/(n:ℝ))<=Cpp:=by{
have hg:Summable (fun m:ℕ=>((m:ℝ)^(3/2:ℝ))⁻¹):=
 oq.mpr (by norm_num)
let Cpp:ℝ:=4*∑' m:ℕ,((m:ℝ)^(3/2:ℝ))⁻¹;refine ⟨Cpp,qs (by norm_num) (tsum_nonneg fun _=>by positivity),?_⟩
intro y N;let A:=(q8 y N).filter (fun n=>¬ vm n/\IsPrimePow n)
have hq:(∑ n∈(q8 y N).filter (fun n=>¬ vm n),vonMangoldt n/(n:ℝ))=∑ n∈A,vonMangoldt n/(n:ℝ):=by
 symm
 refine bj (fun n hn=>by
  rw[q4] at hn ⊢;exact ⟨hn.1,hn.2.1⟩) fun n hn hnot=>?_
 rw[q4] at hn;have h9:¬ IsPrimePow n:=fun hpp=>hnot (q4.mpr ⟨hn.1,hn.2,hpp⟩);rw[ArithmeticFunction.vonMangoldt_apply,qu h9,zero_div]
rw[hq];let φ:ℕ->ℕ × ℕ:=fun n=>(n.minFac,n.factorization n.minFac)
have o:∀ n∈A,
  let p:=n.minFac;let k:=n.factorization p
  vm p/\2<=p/\p<=N/\2<=k/\k<=N/\p^k=n/\vonMangoldt n=q3 (p:ℝ):=by
 intro n hn;rw[q4,qr] at hn;obtain ⟨q,k,h5,js,h6⟩:=hn.2.2;have l:vm q:=Nat.prime_iff.mpr h5
 have i:n.minFac=q:=by{
have h4:q^k≠1:=by
 have h2:2<=q^k:=c9 l.two_le (oc (by omega) q)
 omega
have hy:vm (q^k).minFac:=Nat.minFac_prime h4;have jt:(q^k).minFac ∣ q^k:=Nat.minFac_dvd (q^k);rw[<-h6];exact (zz hy l).mp (hy.dvd_of_dvd_pow jt)}
 have h3:n.factorization q=k:=by rw[<-h6,l.factorization_pow,Finsupp.single_eq_same]
 have ji:2<=k:=by
  by_contra hlt;have jb:k=1:=(by omega);apply hn.2.1;rw[<-h6,jb,pow_one];exact l
 have hl:q<=N:=by
  have h1:q<=q^k:=oc (by omega) q
  omega
 have hi:k<=N:=by
  have h1:k<2^k:=Nat.lt_two_pow_self;have h2:2^k<=q^k:=p5 l.two_le k;omega
 have ht:vonMangoldt n=q3 (q:ℝ):=by
  rw[<-h6,ArithmeticFunction.vonMangoldt_apply_pow (by omega),
   ArithmeticFunction.vonMangoldt_apply_prime l]
 refine ⟨i ▸ l,i ▸ l.two_le,i ▸ hl,
  by rw[i,h3];exact ji,by rw[i,h3];exact hi,
  by rw[i,h3];exact h6,by rw[i];exact ht⟩
have hr:ko φ A:=by
 intro a ha b hb hw;have h1:a.minFac=b.minFac:=qt Prod.fst hw;have h2:a.factorization a.minFac=b.factorization b.minFac:=qt Prod.snd hw;rw[<-(o a ha).2.2.2.2.2.1,<-(o b hb).2.2.2.2.2.1,h2,h1]
have hf:∀ n∈A,φ n∈(q9 2 N) ×ˢ (q9 2 N):=by
 intro n hn;have hs:=o n hn;exact v9.mpr ⟨qk.mpr ⟨hs.2.1,hs.2.2.1⟩,qk.mpr ⟨hs.2.2.2.1,hs.2.2.2.2.1⟩⟩
let G:ℕ × ℕ->ℝ:=fun x=>q3 (x.1:ℝ)/((x.1:ℝ)^x.2)
have hv:∀ n∈A,vonMangoldt n/(n:ℝ)=G (φ n):=by
 intro n hn;have hs:=o n hn;dsimp[G,φ];rw[hs.2.2.2.2.2.2]
 nth_rw 2 [<-hs.2.2.2.2.2.1]
 rw[kj]
have z:∀ p∈q9 2 N,(∑ k∈q9 2 N,q3 (p:ℝ)/((p:ℝ)^k))<=4*((p:ℝ)^(3/2:ℝ))⁻¹:=by{
intro p hp;have u3:(2:ℝ)<=(p:ℝ):=by exact_mod_cast (qk.mp hp).1
have v:(0:ℝ)<(p:ℝ):=by linarith
have h0:(p:ℝ)⁻¹<1:=inv_lt_one_of_one_lt₀ (by linarith)
have he:(∑ k∈q9 2 N,((p:ℝ)⁻¹)^k)<=2/((p:ℝ)^2):=by{
by_cases hN2:N<2
. rw[Finset.Icc_eq_empty (by omega),fc];positivity
have h8:(∑ k∈q9 2 N,((p:ℝ)⁻¹)^k)=((p:ℝ)⁻¹)^2*∑ j∈qi (N-1),((p:ℝ)⁻¹)^j:=by{
rw[qd];refine cu (fun k _=>k-2) ?_ ?_ ?_ ?_
. intro k hk;rw[qk] at hk;rw[vv];omega
. intro k1 h1 k2 h2 heq;rw[qk] at h1 h2;omega
. intro j hj;rw[vv] at hj;exact ⟨j+2,qk.mpr ⟨by omega,by omega⟩,by omega⟩
. intro k hk;rw[qk] at hk;rw[<-pow_add];congr 1;omega}
rw[h8,geom_sum_eq h0.ne]
have h1:(((p:ℝ)⁻¹)^(N-1)-1)/((p:ℝ)⁻¹ - 1)<=2:=by
 have h4:(p:ℝ)⁻¹ - 1≠0:=(by linarith);have hz:1-(p:ℝ)⁻¹≠0:=(by linarith);have j1:(((p:ℝ)⁻¹)^(N-1)-1)/((p:ℝ)⁻¹ - 1)=(1-((p:ℝ)⁻¹)^(N-1))/(1-(p:ℝ)⁻¹):=(by rw[div_eq_div_iff h4 hz];ring);rw[j1,vy (ao.mpr h0)]
 have j0:(p:ℝ)⁻¹<=1/2:=by
  rw[l9 v (by norm_num)];linarith
 have u1:(0:ℝ)<=((p:ℝ)⁻¹)^(N-1):=(by positivity);linarith
calc
 ((p:ℝ)⁻¹)^2*((((p:ℝ)⁻¹)^(N-1)-1)/((p:ℝ)⁻¹ - 1))
  <= ((p:ℝ)⁻¹)^2*2:=q5 h1 (by positivity)
 _ = 2/((p:ℝ)^2):=by rw[inv_pow];ring}
have hu:q3 (p:ℝ)<=2*(p:ℝ)^(1/2:ℝ):=by
 have h:=lx v.le (show (0:ℝ)<1/2 by norm_num)
 linarith [show (p:ℝ)^(1/2:ℝ)/(1/2:ℝ)=2*(p:ℝ)^(1/2:ℝ) by ring]
have h7:(p:ℝ)^(1/2:ℝ)/((p:ℝ)^2)=((p:ℝ)^(3/2:ℝ))⁻¹:=by
 rw[<-k8,<-m9 v,show (1/2:ℝ)-2=-(3/2:ℝ) by norm_num,
  z8 v.le]
calc
 (∑ k∈q9 2 N,q3 (p:ℝ)/((p:ℝ)^k))
  = q3 (p:ℝ)*∑ k∈q9 2 N,((p:ℝ)⁻¹)^k:=by
   rw[qd];refine q6 rfl fun k _=>by rw[inv_pow,z7]
 _ <=(2*(p:ℝ)^(1/2:ℝ))*(2/((p:ℝ)^2)):=
   ql hu he (qw fun _ _=>by positivity) (by positivity)
 _ = 4*((p:ℝ)^(1/2:ℝ)/((p:ℝ)^2)):=by ring
 _ = 4*((p:ℝ)^(3/2:ℝ))⁻¹:=by rw[h7]}
calc
 (∑ n∈A,vonMangoldt n/(n:ℝ))
  = ∑ n∈A,G (φ n):=q6 rfl hv
 _ = ∑ x∈A.image φ,G x:=(ba (f:=G) (fun a ha b hb h=>hr ha hb h)).symm
 _ <=∑ x∈(q9 2 N) ×ˢ (q9 2 N),G x:=wu
    (fun x hx=>by obtain ⟨n,hn,rfl⟩:=vl.mp hx;exact hf n hn)
    (fun x hx _=>by
     dsimp[G];have k0:(1:ℝ)<=(x.1:ℝ):=by exact_mod_cast (by have:=(qk.mp (v9.mp hx).1).1;omega:1<=x.1)
     exact yx (w7 k0) (by positivity))
 _ = ∑ p∈q9 2 N,∑ k∈q9 2 N,q3 (p:ℝ)/((p:ℝ)^k):=y4 _ _ _
 _ <=∑ p∈q9 2 N,4*((p:ℝ)^(3/2:ℝ))⁻¹:=qc z
 _ = 4*∑ p∈q9 2 N,((p:ℝ)^(3/2:ℝ))⁻¹:=(qd _ _ _).symm
 _ <=4*∑' m:ℕ,((m:ℝ)^(3/2:ℝ))⁻¹:=q5
    (hg.sum_le_tsum (q9 2 N) fun _ _=>by positivity) (by norm_num)}
lemma qjo {y M:ℕ} (_hy:1<=y) (hM:y<=M) :(∑ n∈q8 y M,vonMangoldt n/(n:ℝ))=(∑ k∈qi (M+1),vonMangoldt k)/(M:ℝ) - (∑ k∈qi (y+1),vonMangoldt k)/(y:ℝ)+∑ n∈bz y M,(∑ k∈qi (n+1),vonMangoldt k)*(1/(n:ℝ)-1/((n:ℝ)+1)):=by{
let ψ:ℕ->ℝ:=fun m=>∑ k∈qi (m+1),vonMangoldt k
induction M,hM using Nat.le_induction with
| base=>simp
| succ m hm ih=>
 have z:q8 y (m+1)=insert (m+1) (q8 y m):=by ext k;simp only[qr,wz];omega
 have v:bz y (m+1)=insert m (bz y m):=by ext k;simp only[kz,wz];omega
 have l:m+1 ∉ q8 y m:=by simp
 have i:m ∉ bz y m:=by simp
 rw[z,yv l,ih,v,yv i];have o:(∑ k∈qi (m+1+1),vonMangoldt k)=(∑ k∈qi (m+1),vonMangoldt k)+vonMangoldt (m+1):=nh _ (m+1);rw[o,li,b8];ring}
lemma qeg {Θ:ℝ} (hΘlo:1/2<=Θ) (hΘhi:Θ<1)
   (u2:q7f Θ) :
   ∃ y0:ℕ,16<=y0/\∀ y:ℕ,y0<=y->(1/4:ℝ)<=(∑ p∈(q8 y (y^2)).filter vm,(1/(p:ℝ)))/\(∑ p∈(q8 y (y^2)).filter vm,(1/(p:ℝ)))<=2:=by
 obtain ⟨Cpsi,vc,hw⟩:=q9s hΘlo hΘhi u2;obtain ⟨Cpp,w0,vi⟩:=qkd
 have h8:∀ n:ℕ,2<=n->
    |(∑ k∈qi (n+1),vonMangoldt k)-(n:ℝ)|<=Cpsi*(n:ℝ)^(q11 Θ)*(q3 (2*(n:ℝ)))^2:=by
   intro n hn;have o:=hw 1 (1:DirichletCharacter ℂ 1) n hn
   have k1:GoldbachProgression.twistedVonMangoldt (1:DirichletCharacter ℂ 1) n=((∑ k∈qi (n+1),vonMangoldt k:ℝ):ℂ):=by
    simp only[GoldbachProgression.twistedVonMangoldt,ml];refine q6 rfl fun k _=>?_;have hu:IsUnit (k:ZMod 1):=(by rw[Subsingleton.elim (k:ZMod 1) 1];exact isUnit_one);rw[MulChar.one_apply hu,zf]
   have k2:GoldbachProgression.principalMainTerm (1:DirichletCharacter ℂ 1) n=(n:ℂ):=(by simp[GoldbachProgression.principalMainTerm]);rw[k1,k2,<-yt,<-i6,ve,vb] at o;simpa only [b8,wh] using o
 let η:ℝ:=(1-q11 Θ)/2;have up:0< η:=by dsimp[η];linarith [qbn hΘhi]
 have hf:Summable (fun n:ℕ=>((n:ℝ)^(1+η))⁻¹):=
   oq.mpr (by linarith)
 let Clog:ℝ:=(4/η)^2*(2:ℝ)^(η/2)
 have v:∀ n:ℕ,2<=n->
    |(∑ k∈qi (n+1),vonMangoldt k)-(n:ℝ)| / ((n:ℝ)*((n:ℝ)+1))<=Cpsi*Clog*((n:ℝ)^(1+η))⁻¹:=by
   intro n hn;have i:(0:ℝ)<(n:ℝ):=by exact_mod_cast (by omega:0< n)
   have z:q3 (2*(n:ℝ))<=(4/η)*(2*(n:ℝ))^(η/4):=by{
have h:=lx (by positivity:0<=2*(n:ℝ)) (by positivity:0< η/4)
calc
 q3 (2*(n:ℝ))<=(2*(n:ℝ))^(η/4)/(η/4):=h
 _ = (4/η)*(2*(n:ℝ))^(η/4):=by field_simp [up.ne']}
   have h0:(q3 (2*(n:ℝ)))^2<=Clog*(n:ℝ)^(η/2):=by{
have j0:0<=q3 (2*(n:ℝ)):=w7 (by exact_mod_cast (by omega:1<=2*n))
calc
 (q3 (2*(n:ℝ)))^2<=((4/η)*(2*(n:ℝ))^(η/4))^2:=qp j0 z 2
 _ = (4/η)^2*((2*(n:ℝ))^(η/4))^2:=b6 _ _ 2
 _ = (4/η)^2*(2*(n:ℝ))^(η/2):=by
  rw[<-qq ((2*(n:ℝ))^(η/4)) 2,<-z3 (by positivity)]
  congr 2;norm_num;ring
 _ = Clog*(n:ℝ)^(η/2):=by
  dsimp[Clog];rw[Real.mul_rpow (by norm_num) i.le];ring}
   have hq:(n:ℝ)^2<=(n:ℝ)*((n:ℝ)+1):=by nlinarith
   have hr:(n:ℝ)^(q11 Θ)*(n:ℝ)^(η/2)/((n:ℝ)^2)<=((n:ℝ)^(1+η))⁻¹:=by{
rw[<-vh i,<-k8,<-m9 i,<-z8 i.le];apply qg (by exact_mod_cast (by omega:1<=n))
dsimp[η];linarith [qbn hΘhi]}
   calc
    |(∑ k∈qi (n+1),vonMangoldt k)-(n:ℝ)| / ((n:ℝ)*((n:ℝ)+1))
     <= (Cpsi*(n:ℝ)^(q11 Θ)*(q3 (2*(n:ℝ)))^2)/((n:ℝ)^2):=by{
refine (qm (h8 n hn) (by positivity)).trans ?_
exact yd (by positivity) (by positivity) hq}
    _ <=(Cpsi*(n:ℝ)^(q11 Θ)*(Clog*(n:ℝ)^(η/2)))/((n:ℝ)^2):=qm
       (q5 h0 (by positivity)) (by positivity)
    _ = Cpsi*Clog*((n:ℝ)^(q11 Θ)*(n:ℝ)^(η/2)/((n:ℝ)^2)):=by ring
    _ <=Cpsi*Clog*((n:ℝ)^(1+η))⁻¹:=
      q5 hr (by positivity)
 have h6:∀ n:ℕ,2<=n->
    |(∑ k∈qi (n+1),vonMangoldt k)-(n:ℝ)| / (n:ℝ)<=Cpsi*Clog:=by
   intro n hn;have o:=v n hn;have i:(0:ℝ)<(n:ℝ):=by exact_mod_cast (by omega:0< n)
   have u3:(1:ℝ)<=(n:ℝ):=by exact_mod_cast (by omega:1<=n)
   have uv:((n:ℝ)^(1+η))⁻¹*((n:ℝ)+1)<=2:=by
    have k0:(1:ℝ)<=1+η:=(by linarith);have v3:(n:ℝ)<=(n:ℝ)^(1+η):=(by simpa only [za] using qg u3 k0);rw[<-l8,vy (wx i _)];have uf:(2:ℝ)<=(n:ℝ):=(by exact_mod_cast hn);nlinarith
   have h2:|(∑ k∈qi (n+1),vonMangoldt k)-(n:ℝ)| / (n:ℝ)=(|(∑ k∈qi (n+1),vonMangoldt k)-(n:ℝ)| / ((n:ℝ)*((n:ℝ)+1)))*
      ((n:ℝ)+1):=by field_simp [i.ne',(show (n:ℝ)+1≠0 by positivity)]
   have h3:(|(∑ k∈qi (n+1),vonMangoldt k)-(n:ℝ)| / ((n:ℝ)*((n:ℝ)+1)))*((n:ℝ)+1)<=(Cpsi*Clog*((n:ℝ)^(1+η))⁻¹)*((n:ℝ)+1):=
    q7 o (by positivity)
   have z:q3 (2*(n:ℝ))<=(4/η)*(2*(n:ℝ))^(η/4):=by{
have h:=lx (by positivity:0<=2*(n:ℝ)) (by positivity:0< η/4)
calc
 q3 (2*(n:ℝ))<=(2*(n:ℝ))^(η/4)/(η/4):=h
 _ = (4/η)*(2*(n:ℝ))^(η/4):=by field_simp [up.ne']}
   have h0:(q3 (2*(n:ℝ)))^2<=Clog*(n:ℝ)^(η/2):=by{
have j0:0<=q3 (2*(n:ℝ)):=w7 (by exact_mod_cast (by omega:1<=2*n))
calc
 (q3 (2*(n:ℝ)))^2<=((4/η)*(2*(n:ℝ))^(η/4))^2:=qp j0 z 2
 _ = (4/η)^2*(2*(n:ℝ))^(η/2):=by
  rw[b6,<-qq ((2*(n:ℝ))^(η/4)) 2,<-z3 (by positivity)]
  congr 2;norm_num;ring
 _ = Clog*(n:ℝ)^(η/2):=by
  dsimp[Clog];rw[Real.mul_rpow (by norm_num) i.le];ring}
   have hl:(n:ℝ)^(q11 Θ)*(n:ℝ)^(η/2)/(n:ℝ)<=1:=by{
rw[<-vh i]
nth_rw 2 [<-za (n:ℝ)]
rw[<-m9 i];have hj:q11 Θ+η/2-1<=0:=(by dsimp[η];linarith [qbn hΘhi]);simpa only [cj] using qg u3 hj}
   calc
    |(∑ k∈qi (n+1),vonMangoldt k)-(n:ℝ)| / (n:ℝ)
     <= (Cpsi*(n:ℝ)^(q11 Θ)*(q3 (2*(n:ℝ)))^2)/(n:ℝ):=qm (h8 n hn) i.le
    _ <=(Cpsi*(n:ℝ)^(q11 Θ)*(Clog*(n:ℝ)^(η/2)))/(n:ℝ):=
      qm (q5 h0 (by positivity)) i.le
    _ = Cpsi*Clog*((n:ℝ)^(q11 Θ)*(n:ℝ)^(η/2)/(n:ℝ)):=by ring
    _ <=Cpsi*Clog*1:=q5 hl (by positivity)
    _ = Cpsi*Clog:=wh _
 let Cerr:ℝ:=2*Cpsi*Clog+Cpsi*Clog*(∑' n:ℕ,((n:ℝ)^(1+η))⁻¹)+Cpp+2
 have va:0<=Cerr:=by{
dsimp[Cerr];have a4:0<=∑' n:ℕ,((n:ℝ)^(1+η))⁻¹:=tsum_nonneg fun _=>by positivity
positivity}
 let y0:ℕ:=max 16 (⌈qb (4*Cerr+4)⌉₊+1);refine ⟨y0,vk _ _,?_⟩;intro y hy;have wt:16<=y:=(vk _ _).trans hy;have vu:2<=y:=by omega
 have hm:y<=y^2:=by nlinarith
 have h5:(0:ℝ)<(y:ℝ):=by exact_mod_cast (by omega:0< y)
 have v1:4*Cerr+4<=q3 (y:ℝ):=by{
have ug:qb (4*Cerr+4)<(y:ℝ):=by
 have o:⌈qb (4*Cerr+4)⌉₊+1<=y:=(vf _ _).trans hy;have h2:qb (4*Cerr+4)<=(⌈qb (4*Cerr+4)⌉₊:ℝ):=Nat.le_ceil _;have h3:((⌈qb (4*Cerr+4)⌉₊:ℝ)+1)<=(y:ℝ):=(by exact_mod_cast o);linarith
rw[<-cm (4*Cerr+4)];exact (lq (z1 _) ug).le}
 have h7:0< q3 (y:ℝ):=by linarith
 have ji:=qjo (by omega:1<=y) hm
 let E:ℕ->ℝ:=fun n=>(∑ k∈qi (n+1),vonMangoldt k)-(n:ℝ)
 have hi :(∑ n∈q8 y (y^2),vonMangoldt n/(n:ℝ)) - (∑ n∈bz y (y^2),(1/((n:ℝ)+1)))=E (y^2)/((y^2:ℕ):ℝ)-E y/(y:ℝ)+∑ n∈bz y (y^2),E n/((n:ℝ)*((n:ℝ)+1)):=by{
rw[ji]
have jt:∀ n∈bz y (y^2),(∑ k∈qi (n+1),vonMangoldt k)*(1/(n:ℝ)-1/((n:ℝ)+1))=1/((n:ℝ)+1)+E n/((n:ℝ)*((n:ℝ)+1)):=by
 intro n hn
 have i:(0:ℝ)<(n:ℝ):=by
  exact_mod_cast (by have:=(kz.mp hn).1;omega:0< n)
 have hz:(0:ℝ)<(n:ℝ)+1:=(by positivity);dsimp[E];field_simp [i.ne',hz.ne'];ring
rw[q6 rfl jt,zc];have j1:(0:ℝ)<((y^2:ℕ):ℝ):=(by positivity);dsimp[E];field_simp [h5.ne',j1.ne'];ring}
 have l :
    |(∑ n∈q8 y (y^2),vonMangoldt n/(n:ℝ)) - (∑ n∈bz y (y^2),(1/((n:ℝ)+1)))|<=2*Cpsi*Clog+Cpsi*Clog*(∑' n:ℕ,((n:ℝ)^(1+η))⁻¹):=by
   rw[hi]
   have o:|E (y^2)/((y^2:ℕ):ℝ)|<=Cpsi*Clog:=by{
rw[fu,wi (by positivity:(0:ℝ)<((y^2:ℕ):ℝ))]
exact h6 (y^2) (by nlinarith)}
   have h2:|E y/(y:ℝ)|<=Cpsi*Clog:=by
    rw[fu,wi h5];exact h6 y vu
   have h3:|∑ n∈bz y (y^2),E n/((n:ℝ)*((n:ℝ)+1))|<=Cpsi*Clog*(∑' n:ℕ,((n:ℝ)^(1+η))⁻¹):=by{
calc
 |∑ n∈bz y (y^2),E n/((n:ℝ)*((n:ℝ)+1))|
  <= ∑ n∈bz y (y^2),|E n/((n:ℝ)*((n:ℝ)+1))|:=zv _ _
 _ <=∑ n∈bz y (y^2),Cpsi*Clog*((n:ℝ)^(1+η))⁻¹:=by{
refine qc fun n hn=>?_;have uf:2<=n:=(by have:=(kz.mp hn).1;omega);rw[fu,wi (by positivity:(0:ℝ)<(n:ℝ)*((n:ℝ)+1))]
exact v n uf}
 _ = Cpsi*Clog*∑ n∈bz y (y^2),((n:ℝ)^(1+η))⁻¹:=(qd _ _ _).symm
 _ <=Cpsi*Clog*∑' n:ℕ,((n:ℝ)^(1+η))⁻¹:=q5
    (hf.sum_le_tsum (bz y (y^2)) fun _ _=>by positivity) (by positivity)}
   have w1:=lf (E (y^2)/((y^2:ℕ):ℝ)-E y/(y:ℝ))
    (∑ n∈bz y (y^2),E n/((n:ℝ)*((n:ℝ)+1)))
   have vt:=abs_sub (E (y^2)/((y^2:ℕ):ℝ)) (E y/(y:ℝ));linarith
 have u1:q3 (y:ℝ)-1<=∑ n∈bz y (y^2),(1/((n:ℝ)+1)):=by{
have h9:∀ n∈bz y (y^2),q3 ((n:ℝ)+2)-q3 ((n:ℝ)+1)<=1/((n:ℝ)+1):=by
 intro n _;have o:0<(n:ℝ)+1:=(by positivity);have h2:=dm (nb (by positivity:0<(n:ℝ)+2) o)
 rw[l5 (by positivity) o.ne'] at h2
 have js:((n:ℝ)+2)/((n:ℝ)+1)-1=1/((n:ℝ)+1):=(by field_simp [o.ne'];ring);linarith
have ha:(∑ n∈bz y (y^2),(q3 ((n:ℝ)+2)-q3 ((n:ℝ)+1)))=q3 (((y^2:ℕ):ℝ)+1)-q3 ((y:ℝ)+1):=by
 have h:=ib (f:=fun n:ℕ=>q3 ((n:ℝ)+1)) hm;simpa only [li,b8,p6,show (1:ℝ)+1=2 by norm_num] using h
have he:q3 (y:ℝ)-1<=q3 (((y^2:ℕ):ℝ)+1)-q3 ((y:ℝ)+1):=by{
have a0:q3 ((y:ℝ)+1)<=q3 (y:ℝ)+1:=by{
have b0:(1:ℝ)<=(y:ℝ):=by exact_mod_cast (by omega:1<=y)
have o:(y:ℝ)+1<=2*(y:ℝ):=(by linarith);have h2:q3 ((y:ℝ)+1)<=q3 (2*(y:ℝ)):=we (by positivity) o
rw[dv (by norm_num) h5.ne'] at h2
have vs:q3 2<=1:=by linarith [dm (by norm_num:(0:ℝ)<2)]
linarith}
have wv:2*q3 (y:ℝ)<=q3 (((y^2:ℕ):ℝ)+1):=by
 rw[show 2*q3 (y:ℝ)=q3 (((y^2:ℕ):ℝ)) by
  rw[kj,bf];norm_num]
 exact we (by positivity) (by linarith)
linarith}
exact he.trans (ha ▸ qc h9)}
 have kd:(∑ n∈bz y (y^2),(1/((n:ℝ)+1)))<=q3 (y:ℝ):=by{
have h9:∀ n∈bz y (y^2),1/((n:ℝ)+1)<=q3 ((n:ℝ)+1)-q3 (n:ℝ):=by{
intro n hn
have i:(0:ℝ)<(n:ℝ):=by
 exact_mod_cast (by have:=(kz.mp hn).1;omega:0< n)
have o:=ka (nb (by positivity:0<(n:ℝ)+1) i)
rw[l5 (by positivity) i.ne',inv_div] at o
have js:1-(n:ℝ)/((n:ℝ)+1)=1/((n:ℝ)+1):=by
 field_simp [(show (n:ℝ)+1≠0 by positivity)];ring
linarith}
have ha:(∑ n∈bz y (y^2),(q3 ((n:ℝ)+1)-q3 (n:ℝ)))=q3 ((y^2:ℕ):ℝ)-q3 (y:ℝ):=by
 have h:=ib (f:=fun n:ℕ=>q3 (n:ℝ)) hm;simpa only [li,b8] using h
have js:q3 ((y^2:ℕ):ℝ)-q3 (y:ℝ)=q3 (y:ℝ):=(by rw[kj,bf];norm_num;ring);exact (qc h9).trans (by rw[ha,js])}
 have ho :(∑ n∈q8 y (y^2),vonMangoldt n/(n:ℝ))=(∑ p∈(q8 y (y^2)).filter vm,q3 (p:ℝ)/(p:ℝ))+(∑ n∈(q8 y (y^2)).filter (fun n=>¬ vm n),vonMangoldt n/(n:ℝ)):=by
   rw[<-bw (q8 y (y^2)) vm];congr 1;refine q6 rfl fun p hp=>?_;rw[ArithmeticFunction.vonMangoldt_apply_prime (q4.mp hp).2]
 have hv:q3 (y:ℝ)-Cerr<=∑ p∈(q8 y (y^2)).filter vm,q3 (p:ℝ)/(p:ℝ):=by
   have o:=(d5.mp l).1;have h2:=vi y (y^2);dsimp[Cerr];linarith
 have ht :(∑ p∈(q8 y (y^2)).filter vm,q3 (p:ℝ)/(p:ℝ))<=q3 (y:ℝ)+Cerr:=by
   have o:=(d5.mp l).2;have j0:0<=∑ n∈(q8 y (y^2)).filter (fun n=>¬ vm n),vonMangoldt n/(n:ℝ):=qw fun n _=>yx yj (qf n);dsimp[Cerr];linarith
 have ja :(∑ p∈(q8 y (y^2)).filter vm,q3 (p:ℝ)/(p:ℝ))<=(2*q3 (y:ℝ))*∑ p∈(q8 y (y^2)).filter vm,(1/(p:ℝ)):=by{
rw[qd];refine qc fun p hp=>?_;have hd:=qr.mp (q4.mp hp).1;have h4:(0:ℝ)<(p:ℝ):=by exact_mod_cast (by omega:0< p)
have hb:q3 (p:ℝ)<=2*q3 (y:ℝ):=by
 have o:q3 (p:ℝ)<=q3 ((y^2:ℕ):ℝ):=
  we h4 (by exact_mod_cast hd.2)
 rwa[kj,bf,l4] at o
rw[pw];exact qm hb h4.le}
 have j2 :q3 (y:ℝ)*(∑ p∈(q8 y (y^2)).filter vm,(1/(p:ℝ)))<=∑ p∈(q8 y (y^2)).filter vm,q3 (p:ℝ)/(p:ℝ):=by{
rw[qd];refine qc fun p hp=>?_;have hd:=qr.mp (q4.mp hp).1;have h4:(0:ℝ)<(p:ℝ):=by exact_mod_cast (by omega:0< p)
have hb:q3 (y:ℝ)<=q3 (p:ℝ):=
 we h5 (by exact_mod_cast hd.1.le)
rw[pw];exact qm hb h4.le}
 constructor
 {
rw[show (1/4:ℝ)=(1/2*q3 (y:ℝ))/(2*q3 (y:ℝ)) by
 field_simp [h7.ne'];ring]
rw[vy (by positivity:0<2*q3 (y:ℝ)),wy]
linarith}
 {
have o:q3 (y:ℝ)*(∑ p∈(q8 y (y^2)).filter vm,(1/(p:ℝ)))<=
  q3 (y:ℝ)*2:=by linarith
exact le_of_mul_le_mul_left o h7}
lemma q56 {Θ:ℝ} (hΘlo:1/2<=Θ) (hΘhi:Θ<1)
   (u2:q7f Θ) :
   ∃ x0:ℕ,16<=x0/\∀ x h:ℕ,x0<=x->1<=h->h<=x^2->∀ j <  q6j x,(1/8:ℝ)<=(∑ p∈q02 x h j,(1/(p:ℝ)))/\(∑ p∈q02 x h j,(1/(p:ℝ)))<=3:=by
 obtain ⟨y0,w2,hd⟩:=qeg hΘlo hΘhi u2
 have hl:Tendsto (fun x:ℕ=>(8*q3 (x:ℝ)+8)/qb ((q3 (x:ℝ))^(1/10:ℝ))) atTop (𝓝 0):=by{
have hv:∀ᶠ x:ℕ in atTop,
  |(8*q3 (x:ℝ)+8)/qb ((q3 (x:ℝ))^(1/10:ℝ))|<=(16*(wa 11:ℝ))*(q3 (x:ℝ))^(-(1/10:ℝ)):=by
 filter_upwards [Filter.eventually_ge_atTop 16] with x hx
 have ab:(16:ℝ)<=(x:ℝ):=by exact_mod_cast hx
 have vi:1< q3 (x:ℝ):=by
  have wv:qb 1<3:=(by linarith [bn]);rw[<-cm 1];exact lq (z1 1) (by linarith)
 have l:0< q3 (x:ℝ):=zero_lt_one.trans vi;let u:ℝ:=(q3 (x:ℝ))^(1/10:ℝ);have hr:0< u:=wx l _
 have hy:u^11/(wa 11:ℝ)<=qb u:=by{
have h1:=kv hr.le 12
have h2:u^11/(wa 11:ℝ)<=∑ k∈qi 12,u^k/(wa k:ℝ):=gn (f:=fun k=>u^k/(wa k:ℝ))
  (fun _ _=>by positivity) (vv.mpr (by omega:11<12))
exact h2.trans h1}
 have uf:u^10=q3 (x:ℝ):=(by dsimp[u];rw[<-qq,<-z3 l.le];norm_num);have ug:u^11=q3 (x:ℝ)*u:=(by rw[pow_succ,uf]);rw[vz (yx (by linarith) (z1 _).le)]
 rw[vy (z1 u)]
 calc
  8*q3 (x:ℝ)+8<=16*q3 (x:ℝ):=by linarith
  _ = (16*(wa 11:ℝ))*(q3 (x:ℝ))^(-(1/10:ℝ))*(u^11/(wa 11:ℝ)):=by
    rw[ug,z8 l.le];change 16*q3 (x:ℝ)=(16*(wa 11:ℝ))*u⁻¹*(q3 (x:ℝ)*u/(wa 11:ℝ));have jb:(wa 11:ℝ)≠0:=(by exact_mod_cast pj 11);field_simp [hr.ne',jb]
  _ <=(16*(wa 11:ℝ))*(q3 (x:ℝ))^(-(1/10:ℝ))*qb u:=
    q5 hy (by positivity)
have u1:Tendsto (fun x:ℕ=>(16*(wa 11:ℝ))*(q3 (x:ℝ))^(-(1/10:ℝ))) atTop (𝓝 0):=by
 simpa only [zk,Function.comp_def] using (tendsto_const_nhds.mul
  ((tendsto_rpow_neg_atTop (by norm_num:(0:ℝ)<1/10)).comp
   (cx.comp tendsto_natCast_atTop_atTop)))
exact squeeze_zero_norm' (by
 filter_upwards [hv] with x hx;simpa only [vb] using hx) u1}
 have h5:Tendsto (fun x:ℕ=>qb ((q3 (x:ℝ))^(1/10:ℝ))) atTop atTop:=Real.tendsto_exp_atTop.comp
    ((tendsto_rpow_atTop (by norm_num:(0:ℝ)<1/10)).comp
     (cx.comp tendsto_natCast_atTop_atTop))
 have k2:∀ᶠ x:ℕ in atTop,(max (y0:ℝ) 64+2)<=qb ((q3 (x:ℝ))^(1/10:ℝ)):=h5.eventually_ge_atTop _
 have kd:∀ᶠ x:ℕ in atTop,(8*q3 (x:ℝ)+8)/qb ((q3 (x:ℝ))^(1/10:ℝ))<=1/16:=by{
have ja:=hl.eventually (nn (0:ℝ) (by norm_num:(0:ℝ)<1/16))
filter_upwards [ja] with x hx
rw[Real.dist_eq,sub_zero] at hx;exact (sz _).trans hx.le}
 obtain ⟨x1,w1⟩:=Filter.eventually_atTop.mp (k2.and kd);refine ⟨max 16 x1,vk _ _,?_⟩;intro x h hx a0 vw j _;have wt:16<=x:=(vk 16 x1).trans hx;have js:x1<=x:=(vf 16 x1).trans hx;obtain ⟨hj,z⟩:=w1 x js;have l:0< q3 (x:ℝ):=fb (by exact_mod_cast (by omega:1< x))
 have o:(q3 (x:ℝ))^(1/10:ℝ)<=q12 x j:=by{
dsimp[q12];have h1:(1:ℝ)<=(2:ℝ)^j:=gi (by norm_num)
exact kk (vg l.le _) h1}
 let E1:ℝ:=qb (q12 x j);let y:ℕ:=⌊E1⌋₊;let U:ℕ:=⌊qb (2*q12 x j)⌋₊;have vc:max (y0:ℝ) 64+2<=E1:=hj.trans (w9.mpr o);have h8:0< E1:=z1 _
 have v1:E1-1<(y:ℝ):=by
   have h:=gb E1;linarith
 have uv:(y:ℝ)<=E1:=zu h8.le
 have h4:max y0 64<=y:=by{
have h1:(max y0 64:ℝ)+1<=(y:ℝ):=by
 have hm:(max y0 64:ℝ)=max (y0:ℝ) 64:=(by rfl);rw[hm];linarith
have h2:(max y0 64:ℝ)<=(y:ℝ):=(by linarith);exact_mod_cast h2}
 have j0:y0<=y:=(vk _ _).trans h4;have h9:64<=y:=(vf _ _).trans h4;have hi:qb (2*q12 x j)=E1^2:=by dsimp[E1];rw[two_mul,bx,sq]
 have ht:y^2<=U:=by
   dsimp[U];rw[hi];apply Nat.le_floor;rw[kj];exact qp (qf y) uv 2
 have up:U<(y+1)^2:=by{
have h1:(U:ℝ)<((y+1:ℕ):ℝ)^2:=by{
calc
 (U:ℝ)<=qb (2*q12 x j):=zu (z1 _).le
 _ = E1^2:=hi
 _ < ((y:ℝ)+1)^2:=by nlinarith [gb E1,h8]
 _ = ((y+1:ℕ):ℝ)^2:=by push_cast;ring}
exact_mod_cast (by simpa[kj] using h1:(U:ℝ)<(((y+1)^2:ℕ):ℝ))}
 have he:=hd y j0
 have h3:(q8 y (y^2)).filter vm⊆(q8 y U).filter vm:=by
   intro p i;rw[q4,qr] at i ⊢;exact ⟨⟨i.1.1,i.1.2.trans ht⟩,i.2⟩
 have hq:(1/4:ℝ)<=∑ p∈(q8 y U).filter vm,(1/(p:ℝ)):=
   he.1.trans (wu h3 fun _ _ _=>by positivity)
 have v:(∑ p∈((q8 y U).filter vm \ (q8 y (y^2)).filter vm),(1/(p:ℝ)))<=1/16:=by{
let D:=(q8 y U).filter vm \ (q8 y (y^2)).filter vm
have hg:D⊆q8 (y^2) ((y+1)^2):=by
 intro p i;rw[zg,q4,q4,qr,qr] at i;rw[qr];refine ⟨?_,i.1.1.2.trans up.le⟩;by_contra hle;exact i.2 ⟨⟨i.1.1.1,rd.mp hle⟩,i.1.2⟩
have hf:D.card<=2*y+1:=by{
calc
 D.card<=(q8 (y^2) ((y+1)^2)).card:=wk hg
 _ = (y+1)^2-y^2:=t8 _ _
 _ = 2*y+1:=by
  have : (y+1)^2=y^2+(2*y+1):=(by ring);omega}
calc
 (∑ p∈D,(1/(p:ℝ)))<=∑ _p∈D,(1/((y^2:ℕ):ℝ)):=by{
refine qc fun p i=>?_;have ji:=(qr.mp (hg i)).1
exact gh (by exact_mod_cast (by nlinarith:0< y^2))
 (by exact_mod_cast ji.le)}
 _ = (D.card:ℝ)/((y^2:ℕ):ℝ):=by simp[z7]
 _ <=((2*y+1:ℕ):ℝ)/((y^2:ℕ):ℝ):=
   qm (by exact_mod_cast hf) (by positivity)
 _ <=1/16:=by{
rw[gs (by exact_mod_cast (by nlinarith:0< y^2)) (by norm_num)]
have b0:(64:ℝ)<=(y:ℝ):=(by exact_mod_cast h9);push_cast;nlinarith}}
 have ho:(∑ p∈(q8 y U).filter vm,(1/(p:ℝ)))<=3:=by
   rw[<-Finset.sum_sdiff h3];linarith [he.2,v]
 let R:=((q8 y U).filter vm).filter (fun p=>p ∣ h)
 have h0:(∑ p∈(q8 y U).filter vm,(1/(p:ℝ)))=(∑ p∈R,(1/(p:ℝ)))+(∑ p∈q02 x h j,(1/(p:ℝ))):=by{
have hw:((q8 y U).filter vm).filter (fun p=>¬ (p ∣ h))=q02 x h j:=by
 ext p;simp only[q4,q02,y,U,E1,and_assoc]
rw[<-hw];exact (bw _ (fun p=>p ∣ h) _).symm}
 have h6:(∏ p∈R,p) ∣ h:=by{
have k0:∀ p∈R,vm p/\p ∣ h:=fun p i=>⟨(q4.mp (q4.mp i).1).2,(q4.mp i).2⟩
suffices ∀ T:Finset ℕ,(∀ p∈T,vm p/\p ∣ h)->(∏ p∈T,p) ∣ h from this R k0
intro T hTall
induction T using z5 with
| empty=>simp
| insert a S ha ih=>
 have vu:=(hTall a (vo a S)).1;have vt:=(hTall a (vo a S)).2;have vs:=ih fun p i=>hTall p (qv i)
 have k1:qy a (∏ p∈S,p):=by{
apply tq.mpr;intro p i
exact (mv vu (hTall p (qv i)).1).mpr
 (fun heq=>ha (heq ▸ i))}
 rw[zm ha];exact k1.mul_dvd_of_dvd_of_dvd vt vs}
 have hb:2^R.card<=x^2:=by{
calc
 2^R.card=∏ _p∈R,2:=(zr 2).symm
 _ <=∏ p∈R,p:=co fun p i=>(q4.mp (q4.mp i).1).2.two_le
 _ <=h:=g6 (by omega) h6
 _ <=x^2:=vw}
 have hz:(R.card:ℝ)<=4*q3 (x:ℝ):=by{
have w0:(1/2:ℝ)<=q3 2:=by
 have h:=ka (show (0:ℝ)<2 by norm_num)
 linarith
have h1:q3 ((2^R.card:ℕ):ℝ)<=q3 ((x^2:ℕ):ℝ):=
 we (by positivity) (by exact_mod_cast hb)
rw[kj,kj,bf,bf] at h1;push_cast at h1;nlinarith [qf (α:=ℝ) R.card]}
 have h7:qb ((q3 (x:ℝ))^(1/10:ℝ))/2<=(y:ℝ):=by
   have h1:qb ((q3 (x:ℝ))^(1/10:ℝ))<=E1:=w9.mpr o;have h2:(64:ℝ)<=(y:ℝ):=(by exact_mod_cast h9);linarith [v1]
 have j2:(∑ p∈R,(1/(p:ℝ)))<=1/16:=by{
have jt:(0:ℝ)<(y:ℝ):=by exact_mod_cast (by omega:0< y)
have hn:0< qb ((q3 (x:ℝ))^(1/10:ℝ)):=z1 _
calc
 (∑ p∈R,(1/(p:ℝ)))<=∑ _p∈R,(1/(y:ℝ)):=by
  refine qc fun p i=>?_;have ji:=(qr.mp (q4.mp (q4.mp i).1).1).1;exact gh jt (by exact_mod_cast ji.le)
 _ = (R.card:ℝ)/(y:ℝ):=by simp[z7]
 _ <=(4*q3 (x:ℝ))/(qb ((q3 (x:ℝ))^(1/10:ℝ))/2):=by
   exact div_le_div₀ (by linarith) hz (by positivity) h7
 _ = (8*q3 (x:ℝ))/qb ((q3 (x:ℝ))^(1/10:ℝ)):=by ring
 _ <=(8*q3 (x:ℝ)+8)/qb ((q3 (x:ℝ))^(1/10:ℝ)):=
   qm (by linarith) hn.le
 _ <=1/16:=z}
 constructor
 . linarith [hq,h0,j2]
 . have u3:0<=∑ p∈R,(1/(p:ℝ)):=qw fun _ _=>by positivity
   linarith [ho,h0,u3]
lemma q4n {C β c:ℝ} (v:β<1) (hc:0< c) :∀ᶠ x:ℕ in atTop,qb (C*(q3 (x:ℝ))^β)<=(x:ℝ)^c:=by{
have z:0<1 - β:=ao.mpr v
have o:Tendsto (fun x:ℕ=>c*(q3 (x:ℝ))^(1 - β)) atTop atTop:=sm hc
  ((tendsto_rpow_atTop z).comp (cx.comp tendsto_natCast_atTop_atTop))
filter_upwards [Filter.eventually_ge_atTop 2,o.eventually_ge_atTop (max C 0)] with x hx hBig
have l:(0:ℝ)<(x:ℝ):=by exact_mod_cast (by omega:0< x)
have i:0< q3 (x:ℝ):=fb (by exact_mod_cast (by omega:1< x))
rw[gv l,wy (q3 (x:ℝ)) c];apply w9.mpr;have hC:C<=c*(q3 (x:ℝ))^(1 - β):=(vk C 0).trans hBig
calc
 C*(q3 (x:ℝ))^β<=(c*(q3 (x:ℝ))^(1 - β))*(q3 (x:ℝ))^β:=q7 hC (vg i.le _)
 _ = c*((q3 (x:ℝ))^(1 - β)*(q3 (x:ℝ))^β):=by ring
 _ = c*(q3 (x:ℝ))^((1 - β)+β):=by rw[<-vh i]
 _ = c*q3 (x:ℝ):=by simp[]}
lemma q8b {x:ℕ} (hx:16<=x) :(q6j x:ℝ)<=(1/5:ℝ)*q3 (q3 (x:ℝ)):=by{
have z:1< q3 (x:ℝ):=by
 have h0:qb 1<3:=by linarith [bn]
 have v:(3:ℝ)<(x:ℝ):=by exact_mod_cast (by omega:3< x)
 rw[<-cm 1];exact lq (z1 1) (h0.trans v)
have o:(1/2:ℝ)<=q3 2:=by
 have h:=ka (show (0:ℝ)<2 by norm_num)
 linarith
have i:0< q3 2:=by linarith
have l:0<=q3 (q3 (x:ℝ)):=w7 z.le;dsimp[q6j]
calc
 ((⌊(1/10:ℝ)*q3 (q3 (x:ℝ))/q3 2⌋₊:ℕ):ℝ)
  <= (1/10:ℝ)*q3 (q3 (x:ℝ))/q3 2:=
   zu (yx (qs (by norm_num) l) i.le)
 _ <=(1/10:ℝ)*q3 (q3 (x:ℝ))/(1/2:ℝ):=
   yd (qs (by norm_num) l) (by norm_num) o
 _ = (1/5:ℝ)*q3 (q3 (x:ℝ)):=by ring}
lemma qhd:Tendsto q6j atTop atTop:=by{
have i:0< q3 2:=fb (by norm_num)
have l:Tendsto (fun x:ℕ=>(1/10:ℝ)*q3 (q3 (x:ℝ))/q3 2) atTop atTop:=by{
have o:Tendsto (fun x:ℕ=>q3 (q3 (x:ℝ))) atTop atTop:=cx.comp (cx.comp tendsto_natCast_atTop_atTop)
have v:Tendsto (fun x:ℕ=>((1/10:ℝ)/q3 2)*q3 (q3 (x:ℝ)))
  atTop atTop:=
 sm (nb (by norm_num) i) o
refine v.congr fun x=>by ring}
rw[Filter.tendsto_atTop_atTop] at l ⊢;intro b;obtain ⟨N,hN⟩:=l (b:ℝ);refine ⟨N,fun x hx=>?_⟩;exact Nat.le_floor (hN x hx)}
private lemma qcy (m:ℕ) :Tendsto (fun B:ℕ=>(B:ℝ)^m*qb (-(B:ℝ)/16)) atTop (𝓝 0):=by{
have i:∀ᶠ B:ℕ in atTop,
  |(B:ℝ)^m*qb (-(B:ℝ)/16)|<=((16:ℝ)^(m+1)*(wa (m+1):ℝ))*(B:ℝ)^(-1:ℝ):=by
 filter_upwards [Filter.eventually_ge_atTop 1] with B hB
 have o:(0:ℝ)<(B:ℝ):=by exact_mod_cast hB
 rw[vz (by positivity)]
 have l:((B:ℝ)/16)^(m+1)/(wa (m+1):ℝ)<=qb ((B:ℝ)/16):=by{
have h1:=kv (by positivity:(0:ℝ)<=(B:ℝ)/16) (m+2)
have h2:=gn (f:=fun k=>((B:ℝ)/16)^k/(wa k:ℝ))
 (fun _ _=>by positivity) (vv.mpr (by omega:m+1< m+2))
exact h2.trans h1}
 rw[show -(B:ℝ)/16=-((B:ℝ)/16) by ring,s7,ke]
 rw[<-z7,vy (z1 _)];have v:(wa (m+1):ℝ)≠0:=by exact_mod_cast pj (m+1)
 calc
  (B:ℝ)^m=((16:ℝ)^(m+1)*(wa (m+1):ℝ))*(B:ℝ)⁻¹*(((B:ℝ)/16)^(m+1)/(wa (m+1):ℝ)):=by
    rw[ev,pow_succ];field_simp [o.ne',v];ring
  _ <=((16:ℝ)^(m+1)*(wa (m+1):ℝ))*(B:ℝ)⁻¹*qb ((B:ℝ)/16):=
    q5 l (by positivity)
have z:Tendsto (fun B:ℕ=>((16:ℝ)^(m+1)*(wa (m+1):ℝ))*(B:ℝ)^(-1:ℝ)) atTop (𝓝 0):=by
 simpa only [zk,Function.comp_def] using (tendsto_const_nhds.mul
  ((tendsto_rpow_neg_atTop (by norm_num:(0:ℝ)<1)).comp tendsto_natCast_atTop_atTop))
exact squeeze_zero_norm' (by
 filter_upwards [i] with B hB;simpa only [vb] using hB) z}
lemma qgp {Θ:ℝ} (hΘlo:1/2<=Θ) (hΘhi:Θ<1)
  (hm:q7f Θ) :
  ∃ C:ℝ,0< C/\∀ x h d:ℕ,2<=x->1<=d->qy d h->
    |(∑ n∈q8 x (2*x),if d ∣ n+h then vonMangoldt n else 0) - (x:ℝ)/(d.totient:ℝ)|<=C*((2*x:ℕ):ℝ)^(q11 Θ)*(q3 (4*(d:ℝ)*(x:ℝ)))^2:=by
 obtain ⟨Cap,hg,he⟩:=qbb hΘlo hΘhi hm;refine ⟨2*Cap,by linarith,?_⟩
 intro x h d hx hd h8;let a:ℕ:=d-h % d;have h7:h % d<=d:=(Nat.mod_lt h (by omega)).le
 have hf:a+h % d=d:=c5 h7
 have h5:qy a d:=by{
rw[ci];apply sy.mp;have hz:bl a d ∣ a:=g5 a d;have ha:bl a d ∣ d:=yp a d
have hb:bl a d ∣ h % d:=by
  have h4:h % d=d-a:=(by omega);rw[h4];exact Nat.dvd_sub ha hz
have j0:bl a d ∣ h:=by
  rw[<-dp h d];exact dvd_add (fr ha _) hb
have o:bl a d ∣ bl d h:=bo ha j0;rwa[h8.gcd_eq_one] at o}
 have v:∀ n:ℕ,d ∣ n+h<->n % d=a % d:=by{
intro n
by_cases h9:d=1
. subst h9;simp[a,Nat.mod_one]
. have ht:0< h % d:=by
    by_contra h0;have hj:h % d=0:=(by omega);have hy:d ∣ h:=uu hj;have h1:d ∣ bl d h:=bo dvd_rfl hy;rw[h8.gcd_eq_one] at h1;exact h9 (sy.mp h1)
  have hp:a< d:=(by omega);rw[cn hp];constructor
  {
intro hq
have h0:(n+h) % d=0:=Nat.mod_eq_zero_of_dvd hq;rw[Nat.add_mod] at h0;have jt:n % d< d:=Nat.mod_lt n (by omega)
have js:h % d< d:=Nat.mod_lt h (by omega)
have hn:0< n % d+h % d:=(by omega);have hr:n % d+h % d<2*d:=(by omega);have hi:d ∣ n % d+h % d:=uu h0;obtain ⟨k,hk⟩:=hi;have j1:k=1:=(by nlinarith);rw[j1,wh] at hk;omega}
  . intro hw;apply uu;rw[Nat.add_mod,hw,hf,Nat.mod_self]}
 have i :(∑ n∈q8 x (2*x),if d ∣ n+h then vonMangoldt n else 0)=(∑ k∈(qi (2*x+1)).filter (fun k=>k % d=a % d),vonMangoldt k) - (∑ k∈(qi (x+1)).filter (fun k=>k % d=a % d),vonMangoldt k):=by{
have hl:q8 x (2*x)=qi (2*x+1) \ qi (x+1):=by ext n;simp only[qr,zg,vv];omega
have h4:qi (x+1)⊆qi (2*x+1):=io (by omega)
rw[hl,j8 h4];simp_rw[v,<-wb]}
 have hu:=he d a (2*x) (by omega) h5 (by omega)
 have hv:=he d a x (by omega) h5 hx
 have l :(∑ n∈q8 x (2*x),if d ∣ n+h then vonMangoldt n else 0) - (x:ℝ)/(d.totient:ℝ)=((∑ k∈(qi (2*x+1)).filter (fun k=>k % d=a % d),vonMangoldt k) - ((2*x:ℕ):ℝ)/(d.totient:ℝ)) - ((∑ k∈(qi (x+1)).filter (fun k=>k % d=a % d),vonMangoldt k) - (x:ℝ)/(d.totient:ℝ)):=by rw[i];push_cast;ring
 rw[l];have h3:0<=q11 Θ:=by dsimp[q11];linarith
 have ho:(x:ℝ)^(q11 Θ)<=((2*x:ℕ):ℝ)^(q11 Θ):=
  z2 (qf x) (by exact_mod_cast (by omega:x<=2*x)) h3
 have z:q3 (2*(d:ℝ)*((2*x:ℕ):ℝ))=q3 (4*(d:ℝ)*(x:ℝ)):=by push_cast;ring_nf
 have h2:q3 (2*(d:ℝ)*(x:ℝ))<=q3 (4*(d:ℝ)*(x:ℝ)):=
  we (by positivity) (by nlinarith [qf (α:=ℝ) d,qf (α:=ℝ) x])
 have h6:0<=q3 (2*(d:ℝ)*(x:ℝ)):=by{
apply w7;have h9:(1:ℝ)<=(d:ℝ):=by exact_mod_cast hd
have k1:(2:ℝ)<=(x:ℝ):=by exact_mod_cast hx
nlinarith}
 have ja:|(∑ k∈(qi (2*x+1)).filter (fun k=>k % d=a % d),vonMangoldt k) - ((2*x:ℕ):ℝ)/(d.totient:ℝ)|<=Cap*((2*x:ℕ):ℝ)^(q11 Θ)*(q3 (4*(d:ℝ)*(x:ℝ)))^2:=by rwa[z] at hu
 have jb:|(∑ k∈(qi (x+1)).filter (fun k=>k % d=a % d),vonMangoldt k) - (x:ℝ)/(d.totient:ℝ)|<=Cap*((2*x:ℕ):ℝ)^(q11 Θ)*(q3 (4*(d:ℝ)*(x:ℝ)))^2:=by{
calc
  _ <=Cap*(x:ℝ)^(q11 Θ)*(q3 (2*(d:ℝ)*(x:ℝ)))^2:=hv
  _ <=Cap*((2*x:ℕ):ℝ)^(q11 Θ)*(q3 (4*(d:ℝ)*(x:ℝ)))^2:=ql (q5 ho hg.le)
     (qp h6 h2 2) (z4 _) (by positivity)}
 have ji:=abs_sub
  ((∑ k∈(qi (2*x+1)).filter (fun k=>k % d=a % d),vonMangoldt k) - ((2*x:ℕ):ℝ)/(d.totient:ℝ))
  ((∑ k∈(qi (x+1)).filter (fun k=>k % d=a % d),vonMangoldt k) - (x:ℝ)/(d.totient:ℝ))
 linarith
set_option maxHeartbeats 2000000 in
theorem qea {Θ:ℝ} (hΘlo:1/2<=Θ) (hΘhi:Θ<1)
   (hQRH:q7f Θ) (k:ℕ) (η:ℝ) (hη:0< η) :
   ∃ x0:ℕ,16<=x0/\∀ x h:ℕ,x0<=x->1<=h->h<=x^2->(∑ n∈q8 x (2*x),if q6p x h k (n+h) then vonMangoldt n else 0)<=η*(x:ℝ):=by
 by_cases hk0:k=0
 {
subst hk0;refine ⟨16,zo,fun x h hx _ _=>?_⟩
have hZ:(∑ n∈q8 x (2*x),if q6p x h 0 (n+h) then vonMangoldt n else 0)=0:=by
  refine qx fun n _=>?_;rw[qu];intro hExc;dsimp[q6p] at hExc;omega
rw[hZ];positivity}
 have hk1:1<=k:=cf.mpr hk0;obtain ⟨xRec,hxRec16,hRec⟩:=q56 hΘlo hΘhi hQRH;obtain ⟨Cap,hCap,hAP⟩:=qgp hΘlo hΘhi hQRH;have hPsiLt:q11 Θ<1:=qbn hΘhi;let γ:ℝ:=(1-q11 Θ)/4;have hγPos:0< γ:=by dsimp[γ];linarith
 have hMainLim:Tendsto (fun x:ℕ=>3*((q6j x:ℝ)^(3*k)*qb (-(q6j x:ℝ)/16))) atTop (𝓝 0):=by simpa only [zk,Function.comp_def] using ((tendsto_const_nhds (x:=(3:ℝ))).mul ((qcy (3*k)).comp qhd))
 have hEvMain:∀ᶠ x:ℕ in atTop,3*((q6j x:ℝ)^(3*k)*qb (-(q6j x:ℝ)/16))<=η/2:=by{
have hball:=hMainLim.eventually (nn (0:ℝ) (half_pos hη))
filter_upwards [hball] with x hx
rw[Real.dist_eq,sub_zero] at hx;exact (sz _).trans hx.le}
 have hEvB:∀ᶠ x:ℕ in atTop,6*k+16<=q6j x:=qhd.eventually_ge_atTop (6*k+16)
 have hEvZ:∀ᶠ x:ℕ in atTop,qb (80*(q3 (x:ℝ))^(2/5:ℝ))<=(x:ℝ)^γ:=
   q4n (by norm_num) hγPos
 have hEvZ2:∀ᶠ x:ℕ in atTop,qb (80*(q3 (x:ℝ))^(2/5:ℝ))<=(x:ℝ)^(1/2:ℝ):=
   q4n (by norm_num) (by norm_num)
 have hErrLim:Tendsto (fun x:ℕ=>(36*Cap*(41:ℝ)^(3*k+1))*((x:ℝ)^(-(3*γ))*(q3 (x:ℝ))^(3*k+3))) atTop (𝓝 0):=by{
simpa only [zk] using
  (tendsto_const_nhds.mul (q4x (by linarith : -(3*γ)<0) (3*k+3)))}
 have hEvErr:∀ᶠ x:ℕ in atTop,(36*Cap*(41:ℝ)^(3*k+1))*((x:ℝ)^(-(3*γ))*(q3 (x:ℝ))^(3*k+3))<=η/2:=by{
have hball:=hErrLim.eventually (nn (0:ℝ) (half_pos hη))
filter_upwards [hball] with x hx
rw[Real.dist_eq,sub_zero] at hx;exact (sz _).trans hx.le}
 obtain ⟨x1,hx1⟩:=Filter.eventually_atTop.mp
   (hEvMain.and (hEvB.and (hEvZ.and (hEvZ2.and (hEvErr.and (Filter.eventually_ge_atTop (max xRec 16)))))))
 refine ⟨max 16 x1,vk _ _,?_⟩;intro x h hx hh1 hh2;have hx1Le:x1<=x:=(vf 16 x1).trans hx;obtain ⟨hMainSmall,hBbig,hZpow,hZhalf,hErrSmall,hxRecLe⟩:=hx1 x hx1Le;have hx16:16<=x:=(vf xRec 16).trans hxRecLe;have hxRecX:xRec<=x:=(vk xRec 16).trans hxRecLe;have hxPos:(0:ℝ)<(x:ℝ):=by exact_mod_cast (by omega:0< x)
 have hL1:1< q3 (x:ℝ):=by
   have he1:qb 1<3:=(by linarith [bn]);rw[<-cm 1];exact lq (z1 1) (by linarith [show (16:ℝ)<=(x:ℝ) by exact_mod_cast hx16])
 have hLpos:0< q3 (x:ℝ):=zero_lt_one.trans hL1;let B:ℕ:=q6j x;let m:ℕ:=20*B;let A_of (S:Finset ℕ):Finset ℕ:=(qi B \ S).biUnion (fun j=>q02 x h j)
 have hCover:∀ n:ℕ,(if q6p x h k (n+h) then vonMangoldt n else 0)<=∑ S∈(qi B).powersetCard (3*k-1),(if ((A_of S).filter (fun p=>p ∣ n+h)).card=0 then vonMangoldt n else 0):=by{
intro n
by_cases hExc:q6p x h k (n+h)
. rw[v8 hExc]
  have hHitSub:q9h x h (n+h)⊆qi B:=zp _ _;have hHitCard:(q9h x h (n+h)).card<=3*k-1:=(by dsimp[q6p] at hExc;omega);have hRemCard:(3*k-1)-(q9h x h (n+h)).card<=(qi B \ q9h x h (n+h)).card:=(by rw[ra hHitSub,ky];omega);obtain ⟨U,hUsub,hUcard⟩:=Finset.exists_subset_card_eq hRemCard;let S0:Finset ℕ:=q9h x h (n+h)∪U;have hDisj:Disjoint (q9h x h (n+h)) U:=Finset.disjoint_of_subset_right hUsub Finset.sdiff_disjoint.symm
  have hS0mem:S0∈(qi B).powersetCard (3*k-1):=by
   rw[qh];refine ⟨Finset.union_subset hHitSub (hUsub.trans Finset.sdiff_subset),?_⟩;rw[pu hDisj,hUcard];omega
  have hNoHit:((A_of S0).filter (fun p=>p ∣ n+h)).card=0:=by
   rw[r6,mo];intro p hp hpd;obtain ⟨j,hj,hpj⟩:=w6.mp hp;have hjNotS0:j ∉ S0:=(zg.mp hj).2;have hjB:j∈qi B:=(zg.mp hj).1;apply hjNotS0;apply b7;rw[q9h,q4];refine ⟨hjB,?_⟩;dsimp[q3m];exact fz.mpr ⟨p,q4.mpr ⟨hpj,hpd⟩⟩
  have hSingle:=gn
   (f:=fun S=>if ((A_of S).filter (fun p=>p ∣ n+h)).card=0 then vonMangoldt n else 0)
   (fun _ _=>by split_ifs <;> [exact yj;exact zo])
   hS0mem
  rwa[v8 hNoHit] at hSingle
. rw[qu hExc]
  exact qw fun _ _=>by
   split_ifs <;> [exact yj;exact zo]}
 have hZpowB:((q1n x:ℝ)^(40*B))<=qb (80*(q3 (x:ℝ))^(2/5:ℝ)):=by{
have hZle:(q1n x:ℝ)<=qb ((q3 (x:ℝ))^(3/10:ℝ)):=zu (z1 _).le;have hBle:(B:ℝ)<=(1/5:ℝ)*q3 (q3 (x:ℝ)):=q8b hx16
have hLL:q3 (q3 (x:ℝ))<=10*(q3 (x:ℝ))^(1/10:ℝ):=by
  have h:=lx hLpos.le (by norm_num:(0:ℝ)<1/10)
  linarith
have hProd:((40*B:ℕ):ℝ)*(q3 (x:ℝ))^(3/10:ℝ)<=80*(q3 (x:ℝ))^(2/5:ℝ):=by{
push_cast
calc
 40*(B:ℝ)*(q3 (x:ℝ))^(3/10:ℝ)
  <= 40*((1/5:ℝ)*(10*(q3 (x:ℝ))^(1/10:ℝ)))*(q3 (x:ℝ))^(3/10:ℝ):=by
   have h1:(B:ℝ)<=(1/5:ℝ)*(10*(q3 (x:ℝ))^(1/10:ℝ)):=(by linarith);exact q7 (q5 h1 (by norm_num)) (by positivity)
 _ = 80*((q3 (x:ℝ))^(1/10:ℝ)*(q3 (x:ℝ))^(3/10:ℝ)):=by ring
 _ = 80*(q3 (x:ℝ))^((1/10:ℝ)+(3/10:ℝ)):=by rw[<-vh hLpos]
 _ = 80*(q3 (x:ℝ))^(2/5:ℝ):=by congr 2;norm_num}
calc
  (q1n x:ℝ)^(40*B)<=(qb ((q3 (x:ℝ))^(3/10:ℝ)))^(40*B):=qp (qf _) hZle _
  _ = qb (((40*B:ℕ):ℝ)*(q3 (x:ℝ))^(3/10:ℝ)):=by rw[<-gd]
  _ <=qb (80*(q3 (x:ℝ))^(2/5:ℝ)):=w9.mpr hProd}
 have hSingleS:∀ S∈(qi B).powersetCard (3*k-1),(∑ n∈q8 x (2*x),if ((A_of S).filter (fun p=>p ∣ n+h)).card=0 then vonMangoldt n else 0)<=3*(x:ℝ)*qb (-(B:ℝ)/16)+(40*(B:ℝ)+1)*((q1n x:ℝ)^(40*B))*(Cap*((2*x:ℕ):ℝ)^(q11 Θ)*(4*q3 (x:ℝ))^2):=by{
intro S hS;have hSsub:S⊆qi B:=(qh.mp hS).1;have hScard:S.card=3*k-1:=(qh.mp hS).2;let A:=A_of S
have hAprime:∀ p∈A,vm p:=by
  intro p hp;obtain ⟨j,_,hpj⟩:=w6.mp hp;exact q1z hpj
have hAcop:∀ p∈A,qy p h:=by
  intro p hp;obtain ⟨j,_,hpj⟩:=w6.mp hp;exact q5k hpj
have hAleZ:∀ p∈A,p<=q1n x:=by
  intro p hp;obtain ⟨j,hj,hpj⟩:=w6.mp hp;exact q9q hx16 (vv.mp (zg.mp hj).1) hpj
have hAcardLeZ:A.card<=q1n x:=by{
have hSubZ:A⊆q9 1 (q1n x):=by
 intro p hp;exact qk.mpr ⟨(hAprime p hp).one_lt.le,hAleZ p hp⟩
calc
 A.card<=(q9 1 (q1n x)).card:=wk hSubZ
 _ = q1n x:=by simp}
have hBonfSum :(∑ n∈q8 x (2*x),if (A.filter (fun p=>p ∣ n+h)).card=0 then vonMangoldt n else 0)<=∑ r∈qi (2*m+1),(-1:ℝ)^r*∑ T∈A.powersetCard r,∑ n∈q8 x (2*x),if (∏ p∈T,p) ∣ n+h then vonMangoldt n else 0:=by{
have hPoint:∀ n∈q8 x (2*x),(if (A.filter (fun p=>p ∣ n+h)).card=0 then vonMangoldt n else 0)<=(∑ r∈qi (2*m+1),(-1:ℝ)^r*∑ T∈A.powersetCard r,if (∏ p∈T,p) ∣ n+h then (1:ℝ) else 0)*vonMangoldt n:=by
 intro n _
 have hEq1:(if (A.filter (fun p=>p ∣ n+h)).card=0 then vonMangoldt n else 0)=(if (A.filter (fun p=>p ∣ n+h)).card=0 then (1:ℝ) else 0)*vonMangoldt n:=by
  split_ifs <;> ring
 rw[hEq1];refine q7 ?_ yj;have hB:=qkg (A.filter (fun p=>p ∣ n+h)).card m;refine hB.trans_eq ?_;refine q6 rfl fun r _=>?_;rw[q3r hAprime r (n+h)]
calc
 (∑ n∈q8 x (2*x),if (A.filter (fun p=>p ∣ n+h)).card=0 then vonMangoldt n else 0)
  <= ∑ n∈q8 x (2*x),(∑ r∈qi (2*m+1),(-1:ℝ)^r*∑ T∈A.powersetCard r,if (∏ p∈T,p) ∣ n+h then (1:ℝ) else 0)*vonMangoldt n:=qc hPoint
 _ = ∑ r∈qi (2*m+1),(-1:ℝ)^r*∑ T∈A.powersetCard r,∑ n∈q8 x (2*x),if (∏ p∈T,p) ∣ n+h then vonMangoldt n else 0:=by
   simp_rw[vj,w8,vj];rw[qo];refine q6 rfl fun r _=>?_;rw[<-qd];congr 1;rw[qo];refine q6 rfl fun T _=>?_;refine q6 rfl fun n _=>by split_ifs <;> ring}
let f:ℕ->ℝ:=fun p=>1/((p:ℝ)-1)
have hf0:∀ p∈A,0<=f p:=by
  intro p hp;have hp2:(2:ℝ)<=(p:ℝ):=(by exact_mod_cast (hAprime p hp).two_le);have hpos:(0:ℝ)<(p:ℝ)-1:=(by linarith);dsimp[f];positivity
have hTotEq:∀ r∈qi (2*m+1),∀ T∈A.powersetCard r,(x:ℝ)/(((∏ p∈T,p).totient:ℕ):ℝ)=(x:ℝ)*∏ p∈T,f p:=by
  intro r _ T hT;have hTsub:=(qh.mp hT).1;rw[qo2 (fun p hp=>hAprime p (hTsub hp)),d4];rw[z7,<-bk];congr 1;refine vx rfl fun p hp=>?_;have hp1:1<=p:=(hAprime p (hTsub hp)).one_lt.le;dsimp[f];rw[di hp1,b8,de]
have hEachErr:∀ r∈qi (2*m+1),∀ T∈A.powersetCard r,
   |(∑ n∈q8 x (2*x),if (∏ p∈T,p) ∣ n+h then vonMangoldt n else 0) - (x:ℝ)*∏ p∈T,f p|<=Cap*((2*x:ℕ):ℝ)^(q11 Θ)*(4*q3 (x:ℝ))^2:=by
  intro r hr T hT;rw[<-hTotEq r hr T hT];have hTsub:=(qh.mp hT).1;have hTcard:=(qh.mp hT).2;have hrLe:r<=40*B:=(by rw[vv] at hr;dsimp[m] at hr;omega);let d:ℕ:=∏ p∈T,p;have hd1:1<=d:=vp fun p hp=>(hAprime p (hTsub hp)).pos;have hdCop:qy d h:=u8.mpr fun p hp=>hAcop p (hTsub hp)
  have hdLe:(d:ℝ)<=(x:ℝ)^(1/2:ℝ):=by{
have h1:d<=(q1n x)^r:=by
 calc
  d=∏ p∈T,p:=rfl
  _ <=∏ _p∈T,q1n x:=co fun p hp=>hAleZ p (hTsub hp)
  _ = (q1n x)^r:=by rw[zr,hTcard]
have hZ1:1<=q1n x:=by
 have h0:(1:ℝ)<=qb ((q3 (x:ℝ))^(3/10:ℝ)):=tf (vg hLpos.le _);exact Nat.le_floor h0
have h2:(d:ℝ)<=(q1n x:ℝ)^(40*B):=by
 have hle:d<=(q1n x)^(40*B):=h1.trans (gc hZ1 hrLe);exact_mod_cast hle
exact h2.trans (hZpowB.trans hZhalf)}
  have hLog4:q3 (4*(d:ℝ)*(x:ℝ))<=4*q3 (x:ℝ):=by{
have hxSq:(x:ℝ)^(1/2:ℝ)<=(x:ℝ):=by
 calc
  (x:ℝ)^(1/2:ℝ)<=(x:ℝ)^(1:ℝ):=
   qg (by exact_mod_cast (by omega:1<=x)) (by norm_num)
  _ = (x:ℝ):=za _
have h4x:4*(d:ℝ)*(x:ℝ)<=(x:ℝ)^4:=by
 have hx16R:(16:ℝ)<=(x:ℝ):=(by exact_mod_cast hx16);have hdLeX:(d:ℝ)<=(x:ℝ):=hdLe.trans hxSq;have h4le:(4:ℝ)<=(x:ℝ)^2:=(by nlinarith);have hd0:(0:ℝ)<=(d:ℝ):=qf d;nlinarith [z4 ((x:ℝ)-4)]
calc
 q3 (4*(d:ℝ)*(x:ℝ))<=q3 ((x:ℝ)^4):=
  we (by positivity) h4x
 _ = 4*q3 (x:ℝ):=by rw[bf];norm_num}
  have hLogNn:0<=q3 (4*(d:ℝ)*(x:ℝ)):=by{
apply w7;have hd1R:(1:ℝ)<=(d:ℝ):=(by exact_mod_cast hd1);have hx2R:(2:ℝ)<=(x:ℝ):=by exact_mod_cast (by omega:2<=x)
nlinarith}
  exact (hAP x h d (by omega) hd1 hdCop).trans
   (q5 (qp hLogNn hLog4 2) (by positivity))
have hMainErrSplit :(∑ r∈qi (2*m+1),(-1:ℝ)^r*∑ T∈A.powersetCard r,∑ n∈q8 x (2*x),if (∏ p∈T,p) ∣ n+h then vonMangoldt n else 0)<=(x:ℝ)*(∑ r∈qi (2*m+1),(-1:ℝ)^r*∑ T∈A.powersetCard r,∏ p∈T,f p)+(40*(B:ℝ)+1)*((q1n x:ℝ)^(40*B))*(Cap*((2*x:ℕ):ℝ)^(q11 Θ)*(4*q3 (x:ℝ))^2):=by{
let E0:ℝ:=Cap*((2*x:ℕ):ℝ)^(q11 Θ)*(4*q3 (x:ℝ))^2
have hRewrite :(∑ r∈qi (2*m+1),(-1:ℝ)^r*∑ T∈A.powersetCard r,∑ n∈q8 x (2*x),if (∏ p∈T,p) ∣ n+h then vonMangoldt n else 0) - (x:ℝ)*(∑ r∈qi (2*m+1),(-1:ℝ)^r*∑ T∈A.powersetCard r,∏ p∈T,f p)=∑ r∈qi (2*m+1),(-1:ℝ)^r*∑ T∈A.powersetCard r,((∑ n∈q8 x (2*x),if (∏ p∈T,p) ∣ n+h then vonMangoldt n else 0) - (x:ℝ)*∏ p∈T,f p):=by
 rw[qd,<-ym];refine q6 rfl fun r _=>?_;rw[n3,<-u7,qd,<-ym]
have hAbsErr :
  |∑ r∈qi (2*m+1),(-1:ℝ)^r*∑ T∈A.powersetCard r,((∑ n∈q8 x (2*x),if (∏ p∈T,p) ∣ n+h then vonMangoldt n else 0) - (x:ℝ)*∏ p∈T,f p)|<=(40*(B:ℝ)+1)*((q1n x:ℝ)^(40*B))*E0:=by
 have hZ1:1<=q1n x:=Nat.le_floor (tf (vg hLpos.le _))
 calc
  _ <=∑ r∈qi (2*m+1),
     |(-1:ℝ)^r*∑ T∈A.powersetCard r,((∑ n∈q8 x (2*x),if (∏ p∈T,p) ∣ n+h then vonMangoldt n else 0) - (x:ℝ)*∏ p∈T,f p)|:=zv _ _
  _ <=∑ r∈qi (2*m+1),((q1n x:ℝ)^(40*B))*E0:=by{
refine qc fun r hr=>?_;rw[gk,abs_pow,mi,jm,one_pow,zf];have hrLe:r<=40*B:=(by rw[vv] at hr;dsimp[m] at hr;omega)
have hCardLe:((A.powersetCard r).card:ℝ)<=(q1n x:ℝ)^(40*B):=by
 have h1:(A.powersetCard r).card<=A.card^r:=by
  rw[ni];exact qev A.card r
 have h2:A.card^r<=(q1n x)^(40*B):=(p5 hAcardLeZ r).trans (gc hZ1 hrLe);exact_mod_cast (h1.trans h2)
calc
 |∑ T∈A.powersetCard r,((∑ n∈q8 x (2*x),if (∏ p∈T,p) ∣ n+h then vonMangoldt n else 0) - (x:ℝ)*∏ p∈T,f p)|
  <= ∑ T∈A.powersetCard r,
    |(∑ n∈q8 x (2*x),if (∏ p∈T,p) ∣ n+h then vonMangoldt n else 0) - (x:ℝ)*∏ p∈T,f p|:=zv _ _
 _ <=∑ _T∈A.powersetCard r,E0:=qc fun T hT=>hEachErr r hr T hT
 _ = ((A.powersetCard r).card:ℝ)*E0:=by simp
 _ <=((q1n x:ℝ)^(40*B))*E0:=
   q7 hCardLe (by dsimp[E0];positivity)}
  _ = ((2*m+1:ℕ):ℝ)*(((q1n x:ℝ)^(40*B))*E0):=by simp
  _ = (40*(B:ℝ)+1)*((q1n x:ℝ)^(40*B))*E0:=by dsimp[m];push_cast;ring
have h1:=(d5.mp (hRewrite ▸ hAbsErr)).2;linarith}
have hSumFbounds:(B:ℝ)/16<=(∑ p∈A,f p)/\(∑ p∈A,f p)<=6*(B:ℝ):=by{
have hSumDisj:(∑ p∈A,(1/(p:ℝ)))=∑ j∈qi B \ S,∑ p∈q02 x h j,(1/(p:ℝ)):=by
 dsimp[A,A_of];exact k3 fun j1 _ j2 _ hne=>q3c (by omega) hne
have hCardDiff:(qi B \ S).card=B-(3*k-1):=by rw[ra hSsub,ky,hScard]
have hRecLo:(B:ℝ)/16<=∑ p∈A,(1/(p:ℝ)):=by
 rw[hSumDisj];have h1:∑ j∈qi B \ S,(1/8:ℝ)<=∑ j∈qi B \ S,∑ p∈q02 x h j,(1/(p:ℝ)):=qc fun j hj=>(hRec x h hxRecX hh1 hh2 j (vv.mp (zg.mp hj).1)).1;rw[qz,hCardDiff,w4] at h1
 have hBhalf:(B:ℝ)/2<=((B-(3*k-1):ℕ):ℝ):=by
  have hNat:B<=2*(B-(3*k-1)):=(by omega);have hR:(B:ℝ)<=2*((B-(3*k-1):ℕ):ℝ):=(by exact_mod_cast hNat);linarith
 linarith
have hRecHi:(∑ p∈A,(1/(p:ℝ)))<=3*(B:ℝ):=by
 rw[hSumDisj];have h1:(∑ j∈qi B \ S,∑ p∈q02 x h j,(1/(p:ℝ)))<=∑ _j∈qi B \ S,(3:ℝ):=qc fun j hj=>(hRec x h hxRecX hh1 hh2 j (vv.mp (zg.mp hj).1)).2;rw[qz,hCardDiff,w4] at h1;have hLeB:((B-(3*k-1):ℕ):ℝ)<=(B:ℝ):=(by exact_mod_cast Nat.sub_le B (3*k-1));linarith
have hCompLo:(∑ p∈A,(1/(p:ℝ)))<=∑ p∈A,f p:=by
 refine qc fun p hp=>?_;have hp2:(2:ℝ)<=(p:ℝ):=(by exact_mod_cast (hAprime p hp).two_le);dsimp[f];exact gh (by linarith) (by linarith)
have hCompHi:(∑ p∈A,f p)<=2*∑ p∈A,(1/(p:ℝ)):=by
 rw[qd];refine qc fun p hp=>?_;have hp2:(2:ℝ)<=(p:ℝ):=(by exact_mod_cast (hAprime p hp).two_le);dsimp[f];rw[pw,gs (by linarith) (by linarith)]
 linarith
exact ⟨hRecLo.trans hCompLo,hCompHi.trans (by linarith)⟩}
have hMainEuler :(∑ r∈qi (2*m+1),(-1:ℝ)^r*∑ T∈A.powersetCard r,∏ p∈T,f p)<=3*qb (-(B:ℝ)/16):=by{
have hSmall:2*(∑ p∈A,f p)<=((2*m+1:ℕ):ℝ):=(by dsimp[m];push_cast;linarith [hSumFbounds.2]);have hBonf:=qhf hf0 m hSmall
have hProdLe:(∏ p∈A,(1-f p))<=qb (-(B:ℝ)/16):=by{
have hEach:∀ p∈A,1-f p<=qb (-f p):=by
 intro p _;have h:=dg (-f p);linarith
have hNn:∀ p∈A,0<=1-f p:=by
 intro p hp;have hp2:(2:ℝ)<=(p:ℝ):=(by exact_mod_cast (hAprime p hp).two_le);dsimp[f];have hle1:1/((p:ℝ)-1)<=1:=div_le_one_of_le₀ (by linarith) (by linarith)
 linarith
calc
 (∏ p∈A,(1-f p))<=∏ p∈A,qb (-f p):=f0 hNn hEach
 _ = qb (∑ p∈A,-f p):=(jh A (fun p=>-f p)).symm
 _ = qb (-(∑ p∈A,f p)):=by rw[rb]
 _ <=qb (-(B:ℝ)/16):=w9.mpr (by linarith [hSumFbounds.1])}
have hTailLe:2*(∑ p∈A,f p)^(2*m+1)/(wa (2*m+1):ℝ)<=2*qb (-(B:ℝ)/16):=by{
have hSnn:0<=∑ p∈A,f p:=qw hf0;have hFac:=q8t hSnn (by omega:0<2*m+1)
have hRatioHalf:qb 1*(∑ p∈A,f p)/((2*m+1:ℕ):ℝ)<=1/2:=by{
rw[gs (by positivity) (by norm_num)]
have he3:qb 1<=3:=by linarith only [bn]
have h1:qb 1*(∑ p∈A,f p)<=3*(6*(B:ℝ)):=
 ql he3 hSumFbounds.2 hSnn (by norm_num)
have h2:((2*m+1:ℕ):ℝ)=40*(B:ℝ)+1:=(by dsimp[m];push_cast;ring);have hBnn:(0:ℝ)<=(B:ℝ):=qf B;linarith only [h1,h2,hBnn]}
have hHalfPow:(1/2:ℝ)^(2*m+1)<=qb (-(B:ℝ)/16):=by{
have hHalfLeExp:(1/2:ℝ)<=qb (-(1/16:ℝ)):=by
 have h:=dg (-(1/16:ℝ));linarith only [h]
have h1:(1/2:ℝ)^(2*m+1)<=(1/2:ℝ)^B:=
 pow_le_pow_of_le_one (by norm_num) (by norm_num) (by dsimp[m];omega)
calc
 (1/2:ℝ)^(2*m+1)<=(1/2:ℝ)^B:=h1
 _ <=(qb (-(1/16:ℝ)))^B:=qp (by norm_num) hHalfLeExp B
 _ = qb ((B:ℝ)*(-(1/16:ℝ))):=(gd _ B).symm
 _ = qb (-(B:ℝ)/16):=by ring_nf}
calc
 2*(∑ p∈A,f p)^(2*m+1)/(wa (2*m+1):ℝ)
  = 2*((∑ p∈A,f p)^(2*m+1)/(wa (2*m+1):ℝ)):=by ring
 _ <=2*(qb 1*(∑ p∈A,f p)/((2*m+1:ℕ):ℝ))^(2*m+1):=
   q5 hFac (by norm_num)
 _ <=2*(1/2:ℝ)^(2*m+1):=
   q5 (qp (by positivity) hRatioHalf _) (by norm_num)
 _ <=2*qb (-(B:ℝ)/16):=q5 hHalfPow (by norm_num)}
linarith only [hBonf,hProdLe,hTailLe]}
have hFinal:=hBonfSum.trans hMainErrSplit;have hMul:=q5 hMainEuler hxPos.le;linarith only [hFinal,hMul]}
 have hNumS:(((qi B).powersetCard (3*k-1)).card:ℝ)<=(B:ℝ)^(3*k):=by{
have h1:((qi B).powersetCard (3*k-1)).card<=B^(3*k-1):=by
  rw[ni,ky];exact qev B (3*k-1)
have h2:B^(3*k-1)<=B^(3*k):=
  gc (by dsimp[B];omega) (by omega)
exact_mod_cast (h1.trans h2)}
 have hBleL:(B:ℝ)<=q3 (x:ℝ):=by{
have h1:=q8b hx16
have h2:q3 (q3 (x:ℝ))<=q3 (x:ℝ):=
  (dm hLpos).trans (by linarith)
linarith}
 have hErrTotal :(B:ℝ)^(3*k)*((40*(B:ℝ)+1)*((q1n x:ℝ)^(40*B))*(Cap*((2*x:ℕ):ℝ)^(q11 Θ)*(4*q3 (x:ℝ))^2))<=(η/2)*(x:ℝ):=by{
have hB1:(1:ℝ)<=(B:ℝ):=by exact_mod_cast (by dsimp[B];omega:1<=B)
have h41:40*(B:ℝ)+1<=41*q3 (x:ℝ):=by linarith
have hPowB:(B:ℝ)^(3*k)*(40*(B:ℝ)+1)<=(41:ℝ)^(3*k+1)*(q3 (x:ℝ))^(3*k+1):=by{
calc
 (B:ℝ)^(3*k)*(40*(B:ℝ)+1)
  <= (q3 (x:ℝ))^(3*k)*(41*q3 (x:ℝ)):=
   ql (qp (by positivity) hBleL _) h41 (by positivity) (by positivity)
 _ = 41*(q3 (x:ℝ))^(3*k+1):=by rw[pow_succ];ring
 _ <=(41:ℝ)^(3*k+1)*(q3 (x:ℝ))^(3*k+1):=by{
refine q7 ?_ (by positivity)
calc
 (41:ℝ)=(41:ℝ)^1:=(pow_one 41).symm
 _ <=(41:ℝ)^(3*k+1):=gg (by norm_num) (by omega)}}
have h2xPow:((2*x:ℕ):ℝ)^(q11 Θ)<=2*(x:ℝ)^(q11 Θ):=by{
rw[zj,l4,Real.mul_rpow (by norm_num) hxPos.le]
refine q7 ?_ (by positivity)
calc
 (2:ℝ)^(q11 Θ)<=(2:ℝ)^(1:ℝ):=
  qg (by norm_num) hPsiLt.le
 _ = 2:=za 2}
have hXexp:(x:ℝ)^γ*(x:ℝ)^(q11 Θ)=(x:ℝ)*(x:ℝ)^(-(3*γ)):=by{
rw[<-vh hxPos,show (x:ℝ)*(x:ℝ)^(-(3*γ))=
 (x:ℝ)^(1:ℝ)*(x:ℝ)^(-(3*γ)) by rw[za],<-vh hxPos]
congr 1;dsimp[γ];ring}
calc
  (B:ℝ)^(3*k)*((40*(B:ℝ)+1)*((q1n x:ℝ)^(40*B))*(Cap*((2*x:ℕ):ℝ)^(q11 Θ)*(4*q3 (x:ℝ))^2))
   = ((B:ℝ)^(3*k)*(40*(B:ℝ)+1))*((q1n x:ℝ)^(40*B))*
     (Cap*((2*x:ℕ):ℝ)^(q11 Θ)*(16*(q3 (x:ℝ))^2)):=by ring
  _ <=((41:ℝ)^(3*k+1)*(q3 (x:ℝ))^(3*k+1))*((x:ℝ)^γ)*(Cap*(2*(x:ℝ)^(q11 Θ))*(16*(q3 (x:ℝ))^2)):=by{
refine ql (ql hPowB (hZpowB.trans hZpow) (by positivity) (by positivity))
 (q7 (q5 h2xPow hCap.le) (by positivity))
 (by positivity) (by positivity)}
  _ = (32*Cap*(41:ℝ)^(3*k+1))*(((x:ℝ)^γ*(x:ℝ)^(q11 Θ))*(q3 (x:ℝ))^(3*k+3)):=by
    rw[show 3*k+3=(3*k+1)+2 by omega,pow_add];ring
  _ = (x:ℝ)*((32*Cap*(41:ℝ)^(3*k+1))*((x:ℝ)^(-(3*γ))*(q3 (x:ℝ))^(3*k+3))):=by rw[hXexp];ring
  _ <=(x:ℝ)*((36*Cap*(41:ℝ)^(3*k+1))*((x:ℝ)^(-(3*γ))*(q3 (x:ℝ))^(3*k+3))):=by{
refine q5 (q7 ?_ (by positivity)) hxPos.le
nlinarith [gj (by norm_num:(0:ℝ)<=41) (3*k+1)]}
  _ <=(x:ℝ)*(η/2):=q5 hErrSmall hxPos.le
  _ = (η/2)*(x:ℝ):=by ring}
 calc
   (∑ n∈q8 x (2*x),if q6p x h k (n+h) then vonMangoldt n else 0)
     <= ∑ n∈q8 x (2*x),∑ S∈(qi B).powersetCard (3*k-1),if ((A_of S).filter (fun p=>p ∣ n+h)).card=0 then vonMangoldt n else 0:=qc fun n _=>hCover n
   _ = ∑ S∈(qi B).powersetCard (3*k-1),∑ n∈q8 x (2*x),if ((A_of S).filter (fun p=>p ∣ n+h)).card=0 then vonMangoldt n else 0:=qo
   _ <=∑ _S∈(qi B).powersetCard (3*k-1),(3*(x:ℝ)*qb (-(B:ℝ)/16)+(40*(B:ℝ)+1)*((q1n x:ℝ)^(40*B))*(Cap*((2*x:ℕ):ℝ)^(q11 Θ)*(4*q3 (x:ℝ))^2)):=qc hSingleS
   _ = (((qi B).powersetCard (3*k-1)).card:ℝ)*(3*(x:ℝ)*qb (-(B:ℝ)/16)+(40*(B:ℝ)+1)*((q1n x:ℝ)^(40*B))*(Cap*((2*x:ℕ):ℝ)^(q11 Θ)*(4*q3 (x:ℝ))^2)):=by rw[qz,w4]
   _ <=(B:ℝ)^(3*k)*(3*(x:ℝ)*qb (-(B:ℝ)/16)+(40*(B:ℝ)+1)*((q1n x:ℝ)^(40*B))*(Cap*((2*x:ℕ):ℝ)^(q11 Θ)*(4*q3 (x:ℝ))^2)):=
      q7 hNumS (by positivity)
   _ = (x:ℝ)*(3*((B:ℝ)^(3*k)*qb (-(B:ℝ)/16)))+(B:ℝ)^(3*k)*((40*(B:ℝ)+1)*((q1n x:ℝ)^(40*B))*
        (Cap*((2*x:ℕ):ℝ)^(q11 Θ)*(4*q3 (x:ℝ))^2)):=by ring
   _ <=(x:ℝ)*(η/2)+(η/2)*(x:ℝ):=(zb (q5 hMainSmall hxPos.le) hErrTotal)
   _ = η*(x:ℝ):=by ring
def q2z (Z n:ℕ):ℝ:=if ∀ p∈n.primeFactors,Z< p then 1 else 0
lemma qmp (Z n:ℕ):|q2z Z n|<=1:=by dsimp[q2z];split_ifs <;> norm_num
lemma qpm {Z m n:ℕ} (hm:m≠0) (hn:n≠0) :q2z Z (m*n)=q2z Z m*q2z Z n:=by{
dsimp[q2z];have z:(m*n).primeFactors=m.primeFactors∪n.primeFactors:=ts hm hn
by_cases l:∀ p∈m.primeFactors,Z< p
. by_cases o:∀ p∈n.primeFactors,Z< p
  . have v:∀ p∈(m*n).primeFactors,Z< p:=fun p hp=>(bp.mp (z ▸ hp)).elim (l p) (o p);rw[v8 v,v8 l,v8 o,wh]
  . have i:¬ ∀ p∈(m*n).primeFactors,Z< p:=fun h=>o fun p hp=>h p (z ▸ g3 _ hp);rw[qu i,v8 l,qu o,zk]
. have i:¬ ∀ p∈(m*n).primeFactors,Z< p:=fun h=>l fun p hp=>h p (z ▸ b7 _ hp);rw[qu i,qu l,zn]}
lemma q63 {N:ℕ} (hN:1<=N) :(∑ n∈q9 1 N,(1/(n:ℝ)))<=1+q3 (N:ℝ):=by{
induction N with
| zero=>omega
| succ k ih=>
 by_cases v:k=0
 . subst v;simp
 have z:1<=k:=cf.mpr v;have o:q9 1 (k+1)=insert (k+1) (q9 1 k):=by ext n;simp only[qk,wz];omega
 have i:k+1 ∉ q9 1 k:=by simp
 rw[o,yv i]
 have h0:1/((k+1:ℕ):ℝ)<=q3 ((k+1:ℕ):ℝ)-q3 (k:ℝ):=by{
have l:(0:ℝ)<(k:ℝ):=(by exact_mod_cast z);have h1:=ka (nb (by positivity:(0:ℝ)<(k:ℝ)+1) l)
rw[l5 (by positivity) l.ne',inv_div] at h1
have h3:1-(k:ℝ)/((k:ℝ)+1)=1/((k:ℝ)+1):=by
 field_simp [(show (k:ℝ)+1≠0 by positivity)];ring
push_cast;linarith}
 linarith [ih z]}
lemma qao {q r e h N1 N2:ℕ}
  (hr:1<=r) (he:1<=e) (h6:qy e h) (hN:N1<=N2) :
  (((q8 N1 N2).filter (fun m=>r ∣ m/\e ∣ q*m+h)).card:ℝ)<=((N2-N1:ℕ):ℝ)/((r*e:ℕ):ℝ)+1:=by
 let S:=(q8 N1 N2).filter (fun m=>r ∣ m/\e ∣ q*m+h)
 by_cases hb:qy e (q*r)
 ·
  let D:ℕ:=r*e;have o:0< D:=yf hr he
  have hu:ko (fun m=>(m-(N1+1))/D) S:=by{
intro m1 h1 m2 h2 heq;have h8:=q4.mp h1;have h9:=q4.mp h2;have v:=qr.mp h8.1;have z:=qr.mp h9.1
wlog hle:m1<=m2 generalizing m1 m2
. exact (this h2 h1 heq.symm h9 h8 z v (le_of_not_ge hle)).symm
obtain ⟨k1,hy⟩:=h8.2.1;obtain ⟨k2,hz⟩:=h9.2.1
have kd:k1<=k2:=by
 by_contra hlt;have : k2< k1:=n9.mp hlt;nlinarith
have h5:(q*m2+h)-(q*m1+h)=q*r*(k2-k1):=by
 have hg:q*m1=q*r*k1:=(by rw[hy];ring);have j1:q*m2=q*r*k2:=(by rw[hz];ring);rw[jr,hg,j1,<-o8]
have i:e ∣ q*r*(k2-k1):=by
 rw[<-h5];exact Nat.dvd_sub h9.2.2 h8.2.2
have h7:e ∣ k2-k1:=hb.dvd_of_dvd_mul_left i;obtain ⟨t,ht⟩:=h7
have ha:m2-m1=D*t:=by
 have hg:m2-m1=r*(k2-k1):=(by rw[hy,hz,<-o8]);rw[hg,ht];dsimp[D];ring
have h4:m2-(N1+1)=(m1-(N1+1))+D*t:=(by omega);have l:(m2-(N1+1))/D=(m1-(N1+1))/D+t:=(by rw[h4,Nat.add_mul_div_left _ _ o]);dsimp only at heq;have js:t=0:=(by rw[heq] at l;omega);rw[js,zk] at ha;omega}
  have hj:tt (fun m=>(m-(N1+1))/D) S (qi ((N2-N1)/D+1)):=by{
intro m hm;have ji:=qr.mp (q4.mp hm).1;rw[zx,vv];have j2:(m-(N1+1))/D<=(N2-N1)/D:=du (by omega)
exact Nat.lt_succ_of_le j2}
  have hi:S.card<=(N2-N1)/D+1:=by simpa only [ky] using zy _ hj hu
  have hq:(((N2-N1)/D:ℕ):ℝ)<=((N2-N1:ℕ):ℝ)/(D:ℝ):=by{
rw[wd (by exact_mod_cast o)]
exact_mod_cast fq (N2-N1) D}
  have j0:(S.card:ℝ)<=(((N2-N1)/D:ℕ):ℝ)+1:=by exact_mod_cast hi
  linarith
 ·
  have h3:S=∅:=by
   rw[mo];intro m _ h0;apply hb;rw[ci];apply sy.mp;have hv:bl e (q*r) ∣ e:=g5 e (q*r);have ja:bl e (q*r) ∣ q*r:=yp e (q*r);have hw:bl e (q*r) ∣ q*m:=ja.trans (tr q h0.1);have hn:bl e (q*r) ∣ q*m+h:=hv.trans h0.2;have jb:bl e (q*r) ∣ h:=(am hw).mp hn;have hl:bl e (q*r) ∣ bl e h:=bo hv jb;rwa[h6.gcd_eq_one] at hl
  change (S.card:ℝ)<=_;rw[h3,cr,k7];positivity
lemma qkb {Θ eps:ℝ} (hΘlo:1/2<=Θ) (hΘhi:Θ<1)
   (b0:q7f Θ) (u3:0< eps) :
   ∃ C:ℝ,1<=C/\∀ q r e h N1 N2:ℕ,1<=q->1<=r->1<=e->1<=h->qy q h->qy r h->qy e h->N1<=N2->
     |∑ m∈q8 N1 N2,if r ∣ m/\e ∣ q*m+h/\qy m h then (μ (q*m+h):ℝ) else 0|<=C*((q:ℝ)*(r:ℝ)*(e:ℝ)*(h:ℝ))^eps*((q*N2+h:ℕ):ℝ)^(q0a Θ+eps):=by
 obtain ⟨C1,hC1,e1⟩:=q9r hΘlo hΘhi b0 u3;refine ⟨2*C1*(2:ℝ)^eps,?_,?_⟩
 . have d1:(1:ℝ)<=(2:ℝ)^eps:=y9 (by norm_num) u3.le
   nlinarith
 intro q r e h N1 N2 hq hr he hh hqCopH hrCopH heCopH hN
 by_cases hj:qy e (q*r)
 {
let M:ℕ:=q*r;have ha:0< M:=yf hq hr
have:NeZero M:=⟨t9 ha⟩
have:NeZero (e*h):=⟨t9 (yf he hh)⟩
have js:qy M h:=hqCopH.mul_left hrCopH;have z:IsUnit (e:ZMod M):=(ya e M).mpr hj;have u1:IsUnit (h:ZMod M):=(ya h M).mpr js.symm;let a:ZMod M:=(h:ZMod M)*(e:ZMod M)⁻¹;have hb:IsUnit ((e:ZMod M)⁻¹):=isUnit_of_dvd_one ⟨(e:ZMod M),(s9 _ z).symm⟩;have kd:IsUnit a:=u1.mul hb;let L1:ℕ:=(q*N1+h)/e;let L2:ℕ:=(q*N2+h)/e;have ho:L1<=L2:=du (by nlinarith)
let Sm:Finset ℕ:=(q8 N1 N2).filter (fun m=>r ∣ m/\e ∣ q*m+h/\qy m h);let Sn:Finset ℕ:=(q8 L1 L2).filter (fun n:ℕ=>(n:ZMod M)=a/\qy n h)
have wt:(∑ m∈Sm,(μ (q*m+h):ℝ))=(μ e:ℝ)*∑ n∈Sn,if qy n e then (μ n:ℝ) else 0:=by{
have hd:∀ m:ℕ,qy m h<->qy (q*m+h) h:=by
  intro m;rw[ci,ci,uw (q*m+h) h,Nat.gcd_add_self_right,uw h (q*m),← ci,<-ci,pp];exact ⟨fun hm=>⟨hqCopH,hm⟩,fun h1=>h1.2⟩
have wv:(∑ m∈Sm,(μ (q*m+h):ℝ))=∑ n∈Sn,(μ (e*n):ℝ):=by{
refine cu (fun m _=>(q*m+h)/e) ?_ ?_ ?_ ?_
. intro m hm;have c3:=q4.mp hm;have hv:=qr.mp c3.1;obtain ⟨w1,vt,hmCopH⟩:=c3.2;have hg:e*((q*m+h)/e)=q*m+h:=vd vt
  have up:L1<(q*m+h)/e:=by
    by_contra hle;have h1:(q*m+h)/e<=L1:=rd.mp hle;have h2:e*((q*m+h)/e)<=e*L1:=ye e h1;have h3:e*L1<=q*N1+h:=rn (q*N1+h) e;nlinarith
  have uv:(q*m+h)/e<=L2:=
    du (by nlinarith)
  have a4:(((q*m+h)/e:ℕ):ZMod M)=a:=by{
have v3:(e:ZMod M)*(((q*m+h)/e:ℕ):ZMod M)=(h:ZMod M):=by{
rw[<-zj,hg,li,zj];obtain ⟨k,hk⟩:=w1
have v:((q*m:ℕ):ZMod M)=0:=by
 rw[hk,show q*(r*k)=M*k by dsimp[M];ring,zj,
  gy,zn]
push_cast at v ⊢;rw[v,m7]}
calc
 (((q*m+h)/e:ℕ):ZMod M)
  = ((e:ZMod M)⁻¹*(e:ZMod M))*(((q*m+h)/e:ℕ):ZMod M):=by rw[s9 _ z,zf]
 _ = (e:ZMod M)⁻¹*((e:ZMod M)*(((q*m+h)/e:ℕ):ZMod M)):=by ring
 _ = (e:ZMod M)⁻¹*(h:ZMod M):=by rw[v3]
 _ = a:=by dsimp[a];ring}
  have h0:qy ((q*m+h)/e) h:=by
    have h1:qy (e*((q*m+h)/e)) h:=(by rw[hg];exact (hd m).mp hmCopH);exact (pp.mp h1).2
  exact q4.mpr ⟨qr.mpr ⟨up,uv⟩,a4,h0⟩
. intro m1 h1 m2 h2 dq;have e2:=(q4.mp h1).2.2.1;have f4:=(q4.mp h2).2.2.1;have h04:q*m1+h=q*m2+h:=(by rw[<-vd e2,<-vd f4,dq]);have hqm:q*m1=q*m2:=(by omega);exact yc hq hqm
. intro n hn;have cs:=q4.mp hn;have hw:=qr.mp cs.1;obtain ⟨w0,h0⟩:=cs.2
  have d2:q*N1+h< e*n:=by
    have h1:L1+1<=n:=hw.1;have h2:q*N1+h< e*(L1+1):=ex (q*N1+h) he;exact y6 h2 (ye e h1)
  have d3:e*n<=q*N2+h:=(ye e hw.2).trans (rn (q*N2+h) e)
  have jt:((e*n:ℕ):ZMod M)=(h:ZMod M):=by
    rw[zj,w0];dsimp[a];rw[n3,ZMod.mul_inv_of_unit _ z,wh]
  have cv:(e*n) % M=h % M:=(r5 (e*n) h M).mp jt
  have v1:M ∣ e*n-h:=by
    apply uu;have g1:h<=e*n:=(by omega);have h1:=dp (e*n) M;have h2:=dp h M;have h05:h/M<=(e*n)/M:=du g1;have ug:e*n-h=M*((e*n)/M-h/M):=(by rw[o8];omega);rw[ug,Nat.mul_mod_right]
  obtain ⟨k,hk⟩:=v1;let m:ℕ:=r*k
  have ht:q*m+h=e*n:=by
    have h1:q*m=M*k:=(by dsimp[m,M];ring);omega
  have hv:m∈q8 N1 N2:=by rw[qr];constructor <;> nlinarith
  have hmCopH:qy m h:=by
    rw[hd,ht];exact heCopH.mul_left h0
  refine ⟨m,q4.mpr ⟨hv,v6 r k,⟨n,ht⟩,hmCopH⟩,?_⟩;rw[ht,fd n he]
. intro m hm;rw[vd (q4.mp hm).2.2.1]}
rw[wv,qd];refine q6 rfl fun n _=>?_
by_cases o:qy n e
. rw[v8 o,ArithmeticFunction.isMultiplicative_moebius.map_mul_of_coprime o.symm];push_cast;ring
. rw[qu o,zk]
  have hp:¬ Squarefree (e*n):=by{
intro b4;apply o;rw[ci];by_contra hne1;have f6:0< bl n e:=sf n he;have c1:2<=bl n e:=(by omega);obtain ⟨p,hy,ct⟩:=Nat.exists_prime_and_dvd (by omega:bl n e≠1)
have hpn:p ∣ n:=ct.trans (g5 n e);have hpe:p ∣ e:=ct.trans (yp n e);have g2:p*p ∣ e*n:=Nat.mul_dvd_mul hpe hpn;exact hy.ne_one (Nat.isUnit_iff.mp (b4 p g2))}
  have c4:μ (e*n)=0:=xs hp;simp[c4]}
have ji:(∑ m∈q8 N1 N2,if r ∣ m/\e ∣ q*m+h/\qy m h then (μ (q*m+h):ℝ) else 0)=(μ e:ℝ)*∑ n∈Sn,if qy n e then (μ n:ℝ) else 0:=by
  rw[<-wb];exact wt
rw[ji,gk];have ab:|(μ e:ℝ)|<=1:=(by exact_mod_cast (yh (n:=e)));refine (dx (z9 _) ab).trans ?_
by_cases h5:L1=L2
. have j2:Sn=∅:=by
    dsimp[Sn];rw[h5,Finset.Ioc_self,Finset.filter_empty]
  rw[j2,fc,tv];positivity
have hf:1<=L2:=by
  have dt:L1< L2:=ki ho h5;exact fh (sv (Nat.zero_le L1) dt)
have h6:((∑ n∈Sn,if qy n e then (μ n:ℝ) else 0:ℝ):ℂ)=(M.totient:ℂ)⁻¹*∑ χ:DirichletCharacter ℂ M,χ a⁻¹*∑ n∈q8 L1 L2,χ (n:ZMod M)*(if n.Coprime (e*h) then (1:ℂ) else 0)*((μ n:ℤ):ℂ):=by{
have vi:(M.totient:ℂ)≠0:=by exact_mod_cast (m6.mpr ha).ne'
have k1:((∑ n∈Sn,if qy n e then (μ n:ℝ) else 0:ℝ):ℂ)=∑ n∈q8 L1 L2,(if a=(n:ZMod M) then (1:ℂ) else 0)*(if n.Coprime (e*h) then (1:ℂ) else 0)*((μ n:ℤ):ℂ):=by{
rw[ml,wb];refine q6 rfl fun n _=>?_
by_cases hA:a=(n:ZMod M)
. by_cases hC1:n.Coprime e
  {
by_cases h7:n.Coprime h
. have h9:(n:ZMod M)=a/\n.Coprime h:=⟨hA.symm,h7⟩;have vc:n.Coprime (e*h):=db.mpr ⟨hC1,h7⟩;rw[v8 h9,v8 hC1,v8 hA,v8 vc,zf,zf,j9]
. have i:¬ ((n:ZMod M)=a/\n.Coprime h):=fun hc=>h7 hc.2;have l:¬ n.Coprime (e*h):=fun hc=>h7 (db.mp hc).2;rw[qu i,v8 hA,qu l,zk,zn]}
  {
have l:¬ n.Coprime (e*h):=fun hc=>hC1 (db.mp hc).1;rw[v8 hA,qu l,zk,zn]
by_cases h7:n.Coprime h
. have h9:(n:ZMod M)=a/\n.Coprime h:=⟨hA.symm,h7⟩;rw[v8 h9,qu hC1,fm]
. have i:¬ ((n:ZMod M)=a/\n.Coprime h):=fun hc=>h7 hc.2;rw[qu i]}
. have i:¬ ((n:ZMod M)=a/\n.Coprime h):=fun hc=>hA hc.1.symm;rw[qu i,qu hA,zn,zn]}
rw[k1]
have k2:∀ n∈q8 L1 L2,(if a=(n:ZMod M) then (1:ℂ) else 0)*(if n.Coprime (e*h) then (1:ℂ) else 0)*((μ n:ℤ):ℂ)=(M.totient:ℂ)⁻¹*∑ χ:DirichletCharacter ℂ M,χ a⁻¹*(χ (n:ZMod M)*(if n.Coprime (e*h) then (1:ℂ) else 0)*((μ n:ℤ):ℂ)):=by{
intro n _;have va:=e5 ℂ kd (n:ZMod M)
have a0:(if a=(n:ZMod M) then (1:ℂ) else 0)=(M.totient:ℂ)⁻¹*∑ χ:DirichletCharacter ℂ M,χ a⁻¹*χ (n:ZMod M):=by{
rw[va]
split_ifs
. rw[fj vi]
. simp}
rw[a0,w8,w8,vj];congr 1;refine q6 rfl fun χ _=>by ring}
rw[q6 rfl k2,<-qd,qo];congr 1;refine q6 rfl fun χ _=>(qd _ _ _).symm}
have h4:∀ χ:DirichletCharacter ℂ M,‖∑ n∈q8 L1 L2,χ (n:ZMod M)*(if n.Coprime (e*h) then (1:ℂ) else 0)*((μ n:ℤ):ℂ)‖<=2*C1*(2:ℝ)^eps*((q:ℝ)*(r:ℝ)*(e:ℝ)*(h:ℝ))^eps*((q*N2+h:ℕ):ℝ)^(q0a Θ+eps):=by{
intro χ;let term:ℕ->ℂ:=fun n=>χ (n:ZMod M)*(if n.Coprime (e*h) then (1:ℂ) else 0)*((μ n:ℤ):ℂ)
have hAtX (X:ℕ) (hX1:1<=X) (hXle:X<=q*N2+h) :‖∑ n∈q9 1 X,term n‖<=C1*(2:ℝ)^eps*((q:ℝ)*(r:ℝ)*(e:ℝ)*(h:ℝ))^eps*((q*N2+h:ℕ):ℝ)^(q0a Θ+eps):=by{
have hz:=e1 M (e*h) X hX1 χ 0
have hl:(∑ n∈q9 1 X,χ (n:ZMod M)*(if n.Coprime (e*h) then (1:ℂ) else 0)*((μ n:ℤ):ℂ)*(n:ℂ)^(((0:ℝ):ℂ)*I))=∑ n∈q9 1 X,term n:=by
  refine q6 rfl fun n _=>by simp[term]
rw[hl] at hz;have hσ:=q58 hΘlo hΘhi
have vs:(X:ℝ)^(q0a Θ+eps)<=((q*N2+h:ℕ):ℝ)^(q0a Θ+eps):=
  z2 (qf X) (by exact_mod_cast hXle) (by linarith [hσ.1])
have j0:((M:ℝ)*((e*h:ℕ):ℝ)*(2+|(0:ℝ)|))^eps=(2:ℝ)^eps*((q:ℝ)*(r:ℝ)*(e:ℝ)*(h:ℝ))^eps:=by
  dsimp[M];simp only[tv,dk,zj];rw[wy _ (2:ℝ),Real.mul_rpow (by norm_num) (by positivity)]
  ring_nf
rw[j0,<-w8] at hz;exact hz.trans (q5 vs (by positivity))}
have h8:L2<=q*N2+h:=fp _ _
by_cases u2:L1=0
. have ja:q8 L1 L2=q9 1 L2:=by
    ext n;simp only[qr,qk,u2];omega
  rw[ja];have h1:=hAtX L2 hf h8
  have hnn:0<=C1*(2:ℝ)^eps*((q:ℝ)*(r:ℝ)*(e:ℝ)*(h:ℝ))^eps*
      ((q*N2+h:ℕ):ℝ)^(q0a Θ+eps):=by positivity
  linarith
. have jb:1<=L1:=cf.mpr u2
  have k0:q8 L1 L2=q9 1 L2 \ q9 1 L1:=(by ext n;simp only[qr,zg,qk];omega);have bb:q9 1 L1⊆q9 1 L2:=Finset.Icc_subset_Icc_right ho;have hi:(∑ n∈q8 L1 L2,term n)=(∑ n∈q9 1 L2,term n)-(∑ n∈q9 1 L1,term n):=(by rw[k0,j8 bb]);rw[hi];have h1:=hAtX L2 hf h8;have h2:=hAtX L1 jb (ho.trans h8)
  calc
    ‖(∑ n∈q9 1 L2,term n)-(∑ n∈q9 1 L1,term n)‖
      <= ‖∑ n∈q9 1 L2,term n‖+‖∑ n∈q9 1 L1,term n‖:=nf _ _
    _ <=2*C1*(2:ℝ)^eps*((q:ℝ)*(r:ℝ)*(e:ℝ)*(h:ℝ))^eps*
        ((q*N2+h:ℕ):ℝ)^(q0a Θ+eps):=by linarith}
have j1:Fintype.card (DirichletCharacter ℂ M)=M.totient:=(by simpa only [aq] using pc ℂ M);have hu:(0:ℝ)<(M.totient:ℝ):=(by exact_mod_cast m6.mpr ha);rw[<-vb,<-ve,h6,vn,norm_inv,bh,← l8,vy hu]
calc
  ‖∑ χ:DirichletCharacter ℂ M,χ a⁻¹*∑ n∈q8 L1 L2,χ (n:ZMod M)*(if n.Coprime (e*h) then (1:ℂ) else 0)*((μ n:ℤ):ℂ)‖
    <= ∑ χ:DirichletCharacter ℂ M,‖χ a⁻¹*∑ n∈q8 L1 L2,χ (n:ZMod M)*(if n.Coprime (e*h) then (1:ℂ) else 0)*((μ n:ℤ):ℂ)‖:=zh _ _
  _ <=∑ _χ:DirichletCharacter ℂ M,(2*C1*(2:ℝ)^eps*((q:ℝ)*(r:ℝ)*(e:ℝ)*(h:ℝ))^eps*((q*N2+h:ℕ):ℝ)^(q0a Θ+eps)):=by{
refine qc fun χ _=>?_;rw[vn];exact (dx (v7 _) (χ.norm_le_one _)).trans (h4 χ)}
  _ = (2*C1*(2:ℝ)^eps*((q:ℝ)*(r:ℝ)*(e:ℝ)*(h:ℝ))^eps*((q*N2+h:ℕ):ℝ)^(q0a Θ+eps))*(M.totient:ℝ):=by simp only[qz,wj,j1,w4,wy]}
 ·
   have v:(∑ m∈q8 N1 N2,if r ∣ m/\e ∣ q*m+h/\qy m h then (μ (q*m+h):ℝ) else 0)=0:=by{
refine qx fun m _=>?_;rw[qu];rintro ⟨w1,vt,_⟩;apply hj;rw[ci];apply sy.mp;have bi:bl e (q*r) ∣ e:=g5 e (q*r);have c1:bl e (q*r) ∣ q*r:=yp e (q*r);have c2:bl e (q*r) ∣ q*m:=c1.trans (tr q w1);have vw:bl e (q*r) ∣ q*m+h:=bi.trans vt;have f5:bl e (q*r) ∣ h:=(am c2).mp vw;have vu:bl e (q*r) ∣ bl e h:=bo bi f5;rwa[heCopH.gcd_eq_one] at vu}
   rw[v,tv];positivity
lemma ql0 {x h k:ℕ} {J:Finset ℕ}
   (hJ:J∈(qi (q6j x)).powersetCard (3*k)) :
   ∃ L:List (Finset ℕ × Bool),L.length<=q6j x/\(∀ y∈L,∃ j <  q6j x,y.1=q02 x h j)/\(1<=x->L.Pairwise (fun y1 y2=>Disjoint y1.1 y2.1))/\(∀ n:ℕ,q1f x h k J n=(L.map (fun y=>q5v y.1 y.2 n)).prod):=by
 have h6:J⊆qi (q6j x):=(qh.mp hJ).1;have z:J.card=3*k:=(qh.mp hJ).2
 by_cases h3:J.Nonempty
 {
let M:=J.max' h3;have hq:M< q6j x:=vv.mp (h6 (Finset.max'_mem J h3));let L:List (Finset ℕ × Bool):=(List.range (M+1)).map (fun j=>(q02 x h j,decide (j∈J)));refine ⟨L,?_,?_,?_,?_⟩
. simp only[L,List.length_map,List.length_range];omega
. intro y hy;obtain ⟨j,hj,rfl⟩:=e8.mp hy;exact ⟨j,by rw[en] at hj;omega,rfl⟩
. intro ho;rw[List.pairwise_map];refine List.Pairwise.imp_of_mem ?_ List.pairwise_lt_range;intro j1 j2 _ _ hn;exact q3c ho (ne_of_lt hn)
. intro n
  have o:(L.map (fun y=>q5v y.1 y.2 n)).prod=if ∀ j∈List.range (M+1),(if j∈J then 0< q3m x h j n else q3m x h j n=0) then 1 else 0:=by{
have hg:∀ l:List ℕ,(l.map (fun j=>q5v (q02 x h j) (decide (j∈J)) n)).prod=if ∀ j∈l,(if j∈J then 0< q3m x h j n else q3m x h j n=0)
    then 1 else 0:=by
  intro l
  induction l with
  | nil=>simp
  | cons a t ih=>
   simp only[xc,aa,ih]
   have hd:q5v (q02 x h a) (decide (a∈J)) n=if (if a∈J then 0< q3m x h a n else q3m x h a n=0) then 1 else 0:=by{
dsimp[q5v,q3m]
by_cases ha:a∈J <;> simp[ha]}
   rw[hd]
   by_cases h1:(if a∈J then 0< q3m x h a n else q3m x h a n=0) <;>
    by_cases h2:∀ j∈t,(if j∈J then 0< q3m x h j n else q3m x h j n=0) <;>
    simp[h1,h2]
rw[show (L.map (fun y=>q5v y.1 y.2 n)).prod=((List.range (M+1)).map (fun j=>q5v (q02 x h j) (decide (j∈J)) n)).prod by
  simp only[L,List.map_map,Function.comp_def]]
convert hg (List.range (M+1))}
  rw[o,q1f];congr 1;apply propext;constructor
  {
intro h9 j hj
have hb:j<=M:=by rw[en] at hj;omega
by_cases h4:j∈J
. rw[v8 h4];exact (q4.mp (h9.1 h4)).2
. rw[qu h4];by_contra hne0;have h7:0< q3m x h j n:=z6 hne0
  have v:j∈q9h x h n:=
   q4.mpr ⟨vv.mpr (by omega),h7⟩
  have hw:=h9.2.2 j v h4 M (Finset.max'_mem J h3);omega}
  {
intro h8;refine ⟨?_,z,?_⟩
. intro j hj
  have hb:j<=M:=Finset.le_max' J j hj;have hf:j∈List.range (M+1):=en.mpr (by omega)
  have h7:0< q3m x h j n:=(by simpa[hj] using h8 j hf);exact q4.mpr ⟨h6 hj,h7⟩
. intro j v he i hl;have hr:i<=M:=Finset.le_max' J i hl;have hm:0< q3m x h j n:=(q4.mp v).2
  have ht:M< j:=by{
by_contra hle;have hb:j<=M:=rd.mp hle;have hf:j∈List.range (M+1):=en.mpr (by omega)
have h0:q3m x h j n=0:=(by simpa[he] using h8 j hf);omega}
  omega}}
 ·
   have h5:J=∅:=yu.mp h3;refine ⟨[],by simp,by simp,fun _=>List.Pairwise.nil,fun n=>?_⟩
   subst h5;simp only[q1f,List.map_nil,List.prod_nil];rw[v8];exact ⟨Finset.empty_subset _,z,fun _ _ _ _ hi=>False.elim (Finset.notMem_empty _ hi)⟩
set_option maxHeartbeats 2000000 in
theorem qi9 {Θ:ℝ} (hΘlo:1/2<=Θ) (hΘhi:Θ<1)
  (hQRH:q7f Θ) (Ch k:ℕ) (hCh:1<=Ch) (A:ℝ) :
  ∃ x0:ℕ,16<=x0/\∀ x h q N1 N2:ℕ,∀ J:Finset ℕ,x0<=x->1<=h->h<=Ch*x->1<=q->(q:ℝ)<=(x:ℝ)^(2*q0z Θ)->qy q h->N1<=N2->q*N2<=2*x->J∈(qi (q6j x)).powersetCard (3*k)->
    |∑ m∈q8 N1 N2,q2z (q1n x) m*(if qy m h then (1:ℝ) else 0)*(μ (q*m+h):ℝ)*q1f x h k J (q*m+h)|<=(x:ℝ)/((q:ℝ)*(q3 (x:ℝ))^A):=by
 have hdPos:0< q0z Θ:=qb4 hΘhi;have hdLe:q0z Θ<=1/20:=qm3 hΘlo;let eps:ℝ:=q0z Θ/4;have hepsPos:0< eps:=by dsimp[eps];positivity
 obtain ⟨xRec,_,hRec⟩:=q56 hΘlo hΘhi hQRH;obtain ⟨Cmob,hCmob,hMobAP⟩:=qkb hΘlo hΘhi hQRH hepsPos;let Apos:ℝ:=max A 0;let An:ℕ:=⌈Apos⌉₊;have hAleAn:A<=(An:ℝ):=(vk A 0).trans (Nat.le_ceil Apos);let A1:ℝ:=Apos+10;have hA1pos:0< A1:=by dsimp[A1,Apos];linarith [vf A 0]
 let Cpat:ℝ:=20*(A1+50)
 have hEvPatMax:∀ᶠ x:ℕ in atTop,qb (Cpat*(q3 (x:ℝ))^(1/2:ℝ))<=(x:ℝ)^(q0z Θ/10):=
  q4n (by norm_num) (by positivity)
 have hEvRoughMax:∀ᶠ x:ℕ in atTop,qb (13*(q3 (x:ℝ))^(3/5:ℝ))<=(x:ℝ)^(q0z Θ/10):=
  q4n (by norm_num) (by positivity)
 have hEvExpSZ:∀ᶠ x:ℕ in atTop,qb (2*(q3 (x:ℝ))^(3/10:ℝ))<=(x:ℝ)^(q0z Θ/10):=
  q4n (by norm_num) (by positivity)
 have hEvExp3B:∀ᶠ x:ℕ in atTop,qb (3*(q3 (x:ℝ))^(1/10:ℝ))<=(x:ℝ)^(q0z Θ/10):=
  q4n (by norm_num) (by positivity)
 have hRoughTailLim:Tendsto (fun x:ℕ=>(q3 (x:ℝ))^(An+3)*qb (-5*(q3 (x:ℝ))^(3/10:ℝ)))
    atTop (𝓝 0):=by
  let M:ℕ:=4*(An+3)+1
  have hBound:∀ᶠ x:ℕ in atTop,
      |(q3 (x:ℝ))^(An+3)*qb (-5*(q3 (x:ℝ))^(3/10:ℝ))|<=((wa M:ℝ)/(5:ℝ)^M)*(q3 (x:ℝ))^(-(1/5:ℝ)):=by
    filter_upwards [Filter.eventually_ge_atTop 16] with x hx
    have hL1:1< q3 (x:ℝ):=by{
have he1:qb 1<3:=(by linarith [bn]);rw[<-cm 1];exact lq (z1 1) (by linarith [show (16:ℝ)<=(x:ℝ) by exact_mod_cast hx])}
    have hLpos:0< q3 (x:ℝ):=zero_lt_one.trans hL1;let u:ℝ:=5*(q3 (x:ℝ))^(3/10:ℝ);have huPos:0< u:=(by dsimp[u];positivity)
    have hExpGe:u^M/(wa M:ℝ)<=qb u:=by{
have h1:=kv huPos.le (M+1)
have h2:=gn (f:=fun k=>u^k/(wa k:ℝ))
  (fun _ _=>by positivity) (vv.mpr (Nat.lt_succ_self M))
exact h2.trans h1}
    rw[vz (by positivity)]
    rw[show -5*(q3 (x:ℝ))^(3/10:ℝ)=-u by dsimp[u];ring,s7,
      ← z7,vy (z1 u)]
    have hExpCmp:((An+3:ℕ):ℝ)+(1/5:ℝ)<=(M:ℝ)*(3/10:ℝ):=by dsimp[M];push_cast;linarith
    have hPowL:(q3 (x:ℝ))^(An+3)*(q3 (x:ℝ))^(1/5:ℝ)<=((q3 (x:ℝ))^(3/10:ℝ))^M:=by{
rw[<-qq (q3 (x:ℝ)) (An+3),<-vh hLpos,← qq _ M,<-z3 hLpos.le,wy (3/10:ℝ)];exact qg hL1.le hExpCmp}
    have hfac0:(wa M:ℝ)≠0:=(by exact_mod_cast pj M);have h50:(5:ℝ)^M≠0:=(by positivity)
    calc
      (q3 (x:ℝ))^(An+3)
        = (q3 (x:ℝ))^(-(1/5:ℝ))*((q3 (x:ℝ))^(An+3)*(q3 (x:ℝ))^(1/5:ℝ)):=by rw[n3,<-vh hLpos,neg_add_cancel,cj,wh]
      _ <=(q3 (x:ℝ))^(-(1/5:ℝ))*(((q3 (x:ℝ))^(3/10:ℝ))^M):=
          q5 hPowL (by positivity)
      _ = ((wa M:ℝ)/(5:ℝ)^M)*(q3 (x:ℝ))^(-(1/5:ℝ))*(u^M/(wa M:ℝ)):=by dsimp[u];rw[b6];field_simp [hfac0,h50]
      _ <=((wa M:ℝ)/(5:ℝ)^M)*(q3 (x:ℝ))^(-(1/5:ℝ))*qb u:=
          q5 hExpGe (by positivity)
  have hLim:Tendsto (fun x:ℕ=>((wa M:ℝ)/(5:ℝ)^M)*(q3 (x:ℝ))^(-(1/5:ℝ))) atTop (𝓝 0):=by{
simpa only [zk,Function.comp_def] using (tendsto_const_nhds.mul
  ((tendsto_rpow_neg_atTop (by norm_num:(0:ℝ)<1/5)).comp
    (cx.comp tendsto_natCast_atTop_atTop)))}
  exact squeeze_zero_norm' (by
    filter_upwards [hBound] with x hx;simpa only [vb] using hx) hLim
 have hEvRoughTail:∀ᶠ x:ℕ in atTop,2*((q3 (x:ℝ))^(An+3)*qb (-5*(q3 (x:ℝ))^(3/10:ℝ)))<=1/3:=by{
have h2Lim:Tendsto (fun x:ℕ=>2*((q3 (x:ℝ))^(An+3)*qb (-5*(q3 (x:ℝ))^(3/10:ℝ))))
    atTop (𝓝 0):=by
  simpa only [zk] using (tendsto_const_nhds (x:=(2:ℝ))).mul hRoughTailLim
have hball:=h2Lim.eventually
  (nn (0:ℝ) (by norm_num:(0:ℝ)<1/3))
filter_upwards [hball] with x hx
rw[Real.dist_eq,sub_zero] at hx;exact (sz _).trans hx.le}
 let Cmain:ℝ:=4+Cmob*(Ch:ℝ)*(2+(Ch:ℝ))
 have hMainLim:Tendsto (fun x:ℕ=>Cmain*((x:ℝ)^(-(2*q0z Θ))*(q3 (x:ℝ))^An)) atTop (𝓝 0):=by
  simpa only [zk] using
    (tendsto_const_nhds.mul (q4x (by linarith : -(2*q0z Θ)<0) An))
 have hEvMain:∀ᶠ x:ℕ in atTop,Cmain*((x:ℝ)^(-(2*q0z Θ))*(q3 (x:ℝ))^An)<=1/3:=by{
have hball:=hMainLim.eventually (nn (0:ℝ) (by norm_num:(0:ℝ)<1/3))
filter_upwards [hball] with x hx
rw[Real.dist_eq,sub_zero] at hx;exact (sz _).trans hx.le}
 have hEvLogBig:∀ᶠ x:ℕ in atTop,(6:ℝ)<=q3 (x:ℝ):=(cx.comp tendsto_natCast_atTop_atTop).eventually_ge_atTop 6;have hEvCh:∀ᶠ x:ℕ in atTop,max (max xRec Ch) 16<=x:=Filter.eventually_ge_atTop _
 obtain ⟨x1,hx1⟩:=Filter.eventually_atTop.mp
  (hEvPatMax.and (hEvRoughMax.and (hEvExpSZ.and (hEvExp3B.and (hEvRoughTail.and (hEvMain.and (hEvLogBig.and hEvCh)))))))
 refine ⟨max 16 x1,vk _ _,?_⟩;intro x h q N1 N2 J hx hh1 hhLe hq1 hqLe hqCopH hN hqN2 hJ;have hx1Le:x1<=x:=(vf 16 x1).trans hx;obtain ⟨hPatMaxPow,hRoughMaxPow,hExpSZPow,hExp3BPow,hRoughTailSmall,hMainSmall,hLogBig,hMaxBase⟩:=hx1 x hx1Le;have hx16:16<=x:=(vf _ _).trans hMaxBase;have hxRecX:xRec<=x:=((vk _ _).trans (vk _ _)).trans hMaxBase;have hChLeX:Ch<=x:=((vf _ _).trans (vk _ _)).trans hMaxBase;have hhLeSq:h<=x^2:=hhLe.trans (by nlinarith)
 have hxPos:(0:ℝ)<(x:ℝ):=by exact_mod_cast (by omega:0< x)
 have hxGe1:(1:ℝ)<=(x:ℝ):=by exact_mod_cast (by omega:1<=x)
 have hqPos:(0:ℝ)<(q:ℝ):=by exact_mod_cast (by omega:0< q)
 have hLpos:0< q3 (x:ℝ):=by linarith
 have hLge1:1<=q3 (x:ℝ):=by linarith
 have hZ1:1<=q1n x:=Nat.le_floor (tf (vg hLpos.le _));have hZleExp:(q1n x:ℝ)<=qb ((q3 (x:ℝ))^(3/10:ℝ)):=zu (z1 _).le;obtain ⟨Lpat,hLpatLen,hLpatMem,hLpatDisj,hLpatEq⟩:=ql0 hJ;let R1:ℕ:=⌈(A1+10)*q3 (q3 (x:ℝ))⌉₊+30;have hR1ge:1<=R1:=by dsimp[R1];omega
 have hLpatPrimes:∀ y∈Lpat,∀ p∈y.1,vm p/\p<=q1n x:=by
  intro y hy p hp;obtain ⟨j,hj,hyEq⟩:=hLpatMem y hy;rw[hyEq] at hp;exact ⟨q1z hp,q9q hx16 hj hp⟩
 have hLpatMass:∀ y∈Lpat,(∑ p∈y.1,(1/(p:ℝ)))<=3:=by
  intro y hy;obtain ⟨j,hj,hyEq⟩:=hLpatMem y hy;rw[hyEq];exact (hRec x h hxRecX hh1 hhLeSq j hj).2
 obtain ⟨dt,hDtMain,hDtErr,hDtEnn,hDtApprox,hDtMassMain,hDtMassErr⟩:=
  qhm Lpat R1 (q1n x) 3 hR1ge hZ1 (by norm_num)
    hLpatPrimes hLpatMass (hLpatDisj (by omega))
 have hCopOfLpat:∀ e:ℕ,(∀ p:ℕ,vm p->p ∣ e->∃ y∈Lpat,p∈y.1)->qy e h:=by
  intro e heP;apply ce;intro p hp hpe hph;obtain ⟨y,hy,hpy⟩:=heP p hp hpe;obtain ⟨j,_,hyEq⟩:=hLpatMem y hy;rw[hyEq] at hpy;exact (q4.mp hpy).2.2 hph
 have hPatMaxLe:((q1n x:ℝ)^(Lpat.length*(R1+1)))<=(x:ℝ)^(q0z Θ/10):=by{
have hLL:q3 (q3 (x:ℝ))<=10*(q3 (x:ℝ))^(1/10:ℝ):=by
  have h:=lx hLpos.le (by norm_num:(0:ℝ)<1/10)
  linarith
have hLenLe:(Lpat.length:ℝ)<=2*(q3 (x:ℝ))^(1/10:ℝ):=by
  have h1:(Lpat.length:ℝ)<=(q6j x:ℝ):=(by exact_mod_cast hLpatLen);have h2:=q8b hx16;linarith
have hR1le:((R1+1:ℕ):ℝ)<=10*(A1+50)*(q3 (x:ℝ))^(1/10:ℝ):=by{
have hCeil:((⌈(A1+10)*q3 (q3 (x:ℝ))⌉₊:ℕ):ℝ)<=(A1+10)*q3 (q3 (x:ℝ))+1:=
  (cb (qs (by linarith) (w7 hLge1))).le
have h1L:(1:ℝ)<=(q3 (x:ℝ))^(1/10:ℝ):=
  y9 hLge1 (by norm_num)
dsimp[R1];push_cast;nlinarith}
have hExpProd:((Lpat.length*(R1+1):ℕ):ℝ)*(q3 (x:ℝ))^(3/10:ℝ)<=Cpat*(q3 (x:ℝ))^(1/2:ℝ):=by{
rw[zj]
calc
  (Lpat.length:ℝ)*((R1+1:ℕ):ℝ)*(q3 (x:ℝ))^(3/10:ℝ)
    <= (2*(q3 (x:ℝ))^(1/10:ℝ))*(10*(A1+50)*(q3 (x:ℝ))^(1/10:ℝ))*(q3 (x:ℝ))^(3/10:ℝ):=by{
refine q7 (ql hLenLe hR1le (by positivity) (by positivity))
 (by positivity)}
  _ = Cpat*(((q3 (x:ℝ))^(1/10:ℝ)*(q3 (x:ℝ))^(1/10:ℝ))*
       (q3 (x:ℝ))^(3/10:ℝ)):=by dsimp[Cpat];ring
  _ = Cpat*(q3 (x:ℝ))^(1/2:ℝ):=by rw[<-vh hLpos,<-vh hLpos];congr 2;norm_num}
calc
  (q1n x:ℝ)^(Lpat.length*(R1+1))
    <= (qb ((q3 (x:ℝ))^(3/10:ℝ)))^(Lpat.length*(R1+1)):=qp (qf _) hZleExp _
  _ = qb (((Lpat.length*(R1+1):ℕ):ℝ)*(q3 (x:ℝ))^(3/10:ℝ)):=by rw[<-gd]
  _ <=qb (Cpat*(q3 (x:ℝ))^(1/2:ℝ)):=w9.mpr hExpProd
  _ <=(x:ℝ)^(q0z Θ/10):=hPatMaxPow}
 have hExp3Len:qb ((Lpat.length:ℝ)*3)<=q3 (x:ℝ):=by{
have h1:(Lpat.length:ℝ)<=(q6j x:ℝ):=by exact_mod_cast hLpatLen
have h2:=q8b hx16
have h3:(Lpat.length:ℝ)*3<=q3 (q3 (x:ℝ)):=by
  have hLLnn:0<=q3 (q3 (x:ℝ)):=w7 hLge1;linarith
calc
  qb ((Lpat.length:ℝ)*3)<=qb (q3 (q3 (x:ℝ))):=w9.mpr h3
  _ = q3 (x:ℝ):=cl hLpos}
 have hExp3LenPow:qb ((Lpat.length:ℝ)*3)<=(x:ℝ)^(q0z Θ/10):=by{
have h1:(Lpat.length:ℝ)<=(q6j x:ℝ):=by exact_mod_cast hLpatLen
have h2:=q8b hx16
have hLL3:q3 (q3 (x:ℝ))<=(10/3:ℝ)*(q3 (x:ℝ))^(3/10:ℝ):=by
  have h:=lx hLpos.le (by norm_num:(0:ℝ)<3/10)
  linarith
have h3:(Lpat.length:ℝ)*3<=2*(q3 (x:ℝ))^(3/10:ℝ):=by linarith
exact (w9.mpr h3).trans hExpSZPow}
 have hPatTailMass:(∑ e∈dt.D_err,dt.e e/(e:ℝ))<=(1/6:ℝ)/(q3 (x:ℝ))^An:=by{
have hFac:=q8t (by norm_num:(0:ℝ)<=3) (by omega:0< R1+1)
have hRatioExp:qb 1*3/((R1+1:ℕ):ℝ)<=qb (-1):=by{
have he3:qb 1<3:=(by linarith [bn]);have hR1ge31:(31:ℝ)<=((R1+1:ℕ):ℝ):=by exact_mod_cast (by dsimp[R1];omega:31<=R1+1)
rw[s7,vy (by positivity),inv_mul_eq_div,wd (z1 1)]
nlinarith [z1 1]}
have hFacLe:(3:ℝ)^(R1+1)/(wa (R1+1):ℝ)<=(q3 (x:ℝ))^(-(A1+10)):=by{
have hR1lb:(A1+10)*q3 (q3 (x:ℝ))<=((R1+1:ℕ):ℝ):=by
  have hCeil:=Nat.le_ceil ((A1+10)*q3 (q3 (x:ℝ)));dsimp[R1];push_cast;linarith
calc
  (3:ℝ)^(R1+1)/(wa (R1+1):ℝ)
    <= (qb 1*3/((R1+1:ℕ):ℝ))^(R1+1):=hFac
  _ <=(qb (-1))^(R1+1):=qp (by positivity) hRatioExp _
  _ = qb (-((R1+1:ℕ):ℝ)):=by rw[<-gd];ring_nf
  _ <=qb (-((A1+10)*q3 (q3 (x:ℝ)))):=
      w9.mpr (by linarith)
  _ = (q3 (x:ℝ))^(-(A1+10)):=by rw[gv hLpos];ring_nf}
have hLenLeL:(Lpat.length:ℝ)<=q3 (x:ℝ):=by{
have h1:(Lpat.length:ℝ)<=(q6j x:ℝ):=(by exact_mod_cast hLpatLen);have h2:=q8b hx16
have h3:q3 (q3 (x:ℝ))<=q3 (x:ℝ):=
  (dm hLpos).trans (by linarith)
linarith}
calc
  (∑ e∈dt.D_err,dt.e e/(e:ℝ))
    <= (Lpat.length:ℝ)*qb ((Lpat.length:ℝ)*3)*((3:ℝ)^(R1+1)/(wa (R1+1):ℝ)):=hDtMassErr
  _ <=q3 (x:ℝ)*q3 (x:ℝ)*(q3 (x:ℝ))^(-(A1+10)):=by{
refine ql (ql hLenLeL hExp3Len (pb _) hLpos.le) hFacLe
  (by positivity) (by positivity)}
  _ = (q3 (x:ℝ))^(2-(A1+10)):=by{
rw[show q3 (x:ℝ)*q3 (x:ℝ)=(q3 (x:ℝ))^(2:ℝ) by
  rw[k8,sq],<-vh hLpos];ring_nf}
  _ <=(q3 (x:ℝ))^(-(An:ℝ)-1):=by{
refine qg hLge1 ?_;have hAnLe:(An:ℝ)<=Apos+1:=(cb (vf A 0)).le;dsimp[A1];linarith}
  _ = (q3 (x:ℝ))⁻¹/(q3 (x:ℝ))^An:=by{
rw[show -(An:ℝ)-1=-1+-(An:ℝ) by ring,vh hLpos,
  ke,z8 hLpos.le,qq,z7]}
  _ <=(1/6:ℝ)/(q3 (x:ℝ))^An:=by{
refine qm ?_ (by positivity)
rw[l9 hLpos (by norm_num)];linarith}}
 let Pz:Finset ℕ:=(q9 1 (q1n x)).filter (fun p=>vm p/\¬ (p ∣ h));have hPzPrime:∀ p∈Pz,vm p:=fun p hp=>(q4.mp hp).2.1;have hPzCopH:∀ p∈Pz,qy p h:=fun p hp=>(q4.mp hp).2.1.coprime_iff_not_dvd.mpr (q4.mp hp).2.2;have hPzLeZ:∀ p∈Pz,p<=q1n x:=fun p hp=>(qk.mp (q4.mp hp).1).2
 have hRoughIff:∀ m:ℕ,1<=m->qy m h->q2z (q1n x) m=if (Pz.filter (fun p=>p ∣ m)).card=0 then (1:ℝ) else 0:=by{
intro m hm1 hmCopH;dsimp[q2z];congr 1;apply propext;rw[r6,mo];constructor
. intro hAll p hp hpm
  have hpP:=hPzPrime p hp;have hpMem:p∈m.primeFactors:=gu.mpr ⟨hpP,hpm,by omega⟩
  exact (te (hAll p hpMem)) (hPzLeZ p hp)
. intro hNone p hp;have hpP:=w5 hp;have hpm:=bq hp;by_contra hle;have hpLeZ:p<=q1n x:=rd.mp hle
  have hNotH:¬ (p ∣ h):=by
    intro hph;have h1:p ∣ bl m h:=bo hpm hph;rw[hmCopH.gcd_eq_one] at h1;exact hpP.not_dvd_one h1
  exact hNone (q4.mpr ⟨qk.mpr ⟨hpP.one_lt.le,hpLeZ⟩,hpP,hNotH⟩) hpm}
 let R0:ℕ:=⌈10*(q3 (x:ℝ))^(3/10:ℝ)⌉₊+1;let Sz:ℝ:=∑ p∈Pz,(1/(p:ℝ));have hSzNn:0<=Sz:=qw fun _ _=>by positivity
 have hSzLe:Sz<=2*(q3 (x:ℝ))^(3/10:ℝ):=by{
have hSub:Pz⊆q9 1 (q1n x):=zp _ _
have h1:Sz<=∑ n∈q9 1 (q1n x),(1/(n:ℝ)):=
  wu hSub fun _ _ _=>by positivity
have h2:(∑ n∈q9 1 (q1n x),(1/(n:ℝ)))<=1+q3 (q1n x:ℝ):=q63 hZ1
have h3:q3 (q1n x:ℝ)<=(q3 (x:ℝ))^(3/10:ℝ):=by{
calc
  q3 (q1n x:ℝ)<=q3 (qb ((q3 (x:ℝ))^(3/10:ℝ))):=
    we (by exact_mod_cast hZ1) hZleExp
  _ = (q3 (x:ℝ))^(3/10:ℝ):=cm _}
have hPow1:(1:ℝ)<=(q3 (x:ℝ))^(3/10:ℝ):=
  y9 hLge1 (by norm_num)
linarith}
 let P_rmain:Finset (Finset ℕ):=(qi (R0+1)).biUnion (fun s=>Pz.powersetCard s);let P_rerr:Finset (Finset ℕ):=Pz.powersetCard (R0+1)
 have hR0le:((R0+1:ℕ):ℝ)<=13*(q3 (x:ℝ))^(3/10:ℝ):=by{
have hCeil:((⌈10*(q3 (x:ℝ))^(3/10:ℝ)⌉₊:ℕ):ℝ)<=10*(q3 (x:ℝ))^(3/10:ℝ)+1:=
  (cb (by positivity)).le
have hPow1:(1:ℝ)<=(q3 (x:ℝ))^(3/10:ℝ):=y9 hLge1 (by norm_num)
dsimp[R0];push_cast;linarith}
 have hRoughMaxLe:((q1n x:ℝ)^(R0+1))<=(x:ℝ)^(q0z Θ/10):=by{
have hProd:((R0+1:ℕ):ℝ)*(q3 (x:ℝ))^(3/10:ℝ)<=13*(q3 (x:ℝ))^(3/5:ℝ):=by{
calc
  ((R0+1:ℕ):ℝ)*(q3 (x:ℝ))^(3/10:ℝ)
    <= (13*(q3 (x:ℝ))^(3/10:ℝ))*(q3 (x:ℝ))^(3/10:ℝ):=
      q7 hR0le (by positivity)
  _ = 13*((q3 (x:ℝ))^(3/10:ℝ)*(q3 (x:ℝ))^(3/10:ℝ)):=by ring
  _ = 13*(q3 (x:ℝ))^(3/5:ℝ):=by rw[<-vh hLpos];congr 2;norm_num}
calc
  (q1n x:ℝ)^(R0+1)<=(qb ((q3 (x:ℝ))^(3/10:ℝ)))^(R0+1):=qp (qf _) hZleExp _
  _ = qb (((R0+1:ℕ):ℝ)*(q3 (x:ℝ))^(3/10:ℝ)):=by rw[<-gd]
  _ <=qb (13*(q3 (x:ℝ))^(3/5:ℝ)):=w9.mpr hProd
  _ <=(x:ℝ)^(q0z Θ/10):=hRoughMaxPow}
 have hRoughMainRecip:(∑ T∈P_rmain,(1/((∏ p∈T,p:ℕ):ℝ)))<=(x:ℝ)^(q0z Θ/10):=by{
have hDisj:∀ s1∈qi (R0+1),∀ s2∈qi (R0+1),s1≠s2->Disjoint (Pz.powersetCard s1) (Pz.powersetCard s2):=by
  intro s1 _ s2 _ hne;rw[wr];intro T h1 h2;exact hne ((qh.mp h1).2.symm.trans (qh.mp h2).2)
have h1:(∑ T∈P_rmain,(1/((∏ p∈T,p:ℕ):ℝ)))<=qb Sz:=by{
dsimp[P_rmain];rw[k3 hDisj]
calc
  (∑ s∈qi (R0+1),∑ T∈Pz.powersetCard s,(1/((∏ p∈T,p:ℕ):ℝ)))
    <= ∑ s∈qi (R0+1),Sz^s/(wa s:ℝ):=by{
refine qc fun s _=>?_
have hEq:(∑ T∈Pz.powersetCard s,(1/((∏ p∈T,p:ℕ):ℝ)))=∑ T∈Pz.powersetCard s,∏ p∈T,(1/(p:ℝ)):=by
 refine q6 rfl fun T _=>by rw[d4,de,<-bk];simp[]
rw[hEq];exact q59 (fun _ _=>by positivity) s}
  _ <=qb Sz:=kv hSzNn (R0+1)}
exact h1.trans ((w9.mpr hSzLe).trans hExpSZPow)}
 have hRoughErrRecip:(∑ T∈P_rerr,(1/((∏ p∈T,p:ℕ):ℝ)))<=qb (-5*(q3 (x:ℝ))^(3/10:ℝ)):=by{
have h1:(∑ T∈P_rerr,(1/((∏ p∈T,p:ℕ):ℝ)))<=Sz^(R0+1)/(wa (R0+1):ℝ):=by{
have hEq:(∑ T∈P_rerr,(1/((∏ p∈T,p:ℕ):ℝ)))=∑ T∈Pz.powersetCard (R0+1),∏ p∈T,(1/(p:ℝ)):=by
  refine q6 rfl fun T _=>by rw[d4,de,<-bk];simp[]
rw[hEq];exact q59 (fun _ _=>by positivity) (R0+1)}
have hFac:=q8t hSzNn (by omega:0< R0+1)
have hRatio:qb 1*Sz/((R0+1:ℕ):ℝ)<=qb (-(1/2:ℝ)):=by{
have he1:qb 1<25/9:=by linarith [bn]
have hExpHalf:(3/5:ℝ)<=qb (-(1/2:ℝ)):=by{
rw[s7,le_inv_comm₀ (by norm_num) (z1 _),
  show (3/5:ℝ)⁻¹=5/3 by norm_num]
have hsq:(qb (1/2:ℝ))^2<=(5/3:ℝ)^2:=by
  rw[sq,<-bx,show (1/2:ℝ)+(1/2:ℝ)=1 by norm_num]
  linarith
exact (sq_le_sq₀ (z1 _).le (by norm_num)).mp hsq}
have hR0lb:10*(q3 (x:ℝ))^(3/10:ℝ)<=((R0+1:ℕ):ℝ):=by
  have hCeil:=Nat.le_ceil (10*(q3 (x:ℝ))^(3/10:ℝ));dsimp[R0];push_cast;linarith
have hLe35:qb 1*Sz/((R0+1:ℕ):ℝ)<=3/5:=by
  rw[gs (by positivity) (by norm_num)]
  have he3:qb 1<=3:=(by linarith [bn]);nlinarith [hSzLe,hR0lb,hSzNn]
exact hLe35.trans hExpHalf}
have hR0lb:10*(q3 (x:ℝ))^(3/10:ℝ)<=((R0+1:ℕ):ℝ):=by
  have hCeil:=Nat.le_ceil (10*(q3 (x:ℝ))^(3/10:ℝ));dsimp[R0];push_cast;linarith
calc
  (∑ T∈P_rerr,(1/((∏ p∈T,p:ℕ):ℝ)))
    <= Sz^(R0+1)/(wa (R0+1):ℝ):=h1
  _ <=(qb 1*Sz/((R0+1:ℕ):ℝ))^(R0+1):=hFac
  _ <=(qb (-(1/2:ℝ)))^(R0+1):=qp (by positivity) hRatio _
  _ = qb (-((R0+1:ℕ):ℝ)/2):=by rw[<-gd];ring_nf
  _ <=qb (-5*(q3 (x:ℝ))^(3/10:ℝ)):=w9.mpr (by linarith)}
 let w (m:ℕ):ℝ:=(if qy m h then (1:ℝ) else 0)*(μ (q*m+h):ℝ)
 have hwAbs:∀ m,|w m|<=1:=by{
intro m;dsimp[w];rw[gk];have h1:|(if qy m h then (1:ℝ) else 0)|<=1:=by split_ifs <;> norm_num
have h2:|(μ (q*m+h):ℝ)|<=1:=by exact_mod_cast (yh (n:=q*m+h))
exact (ql h1 h2 (z9 _) wm).trans_eq (wh 1)}
 let G (m:ℕ):ℝ:=∑ e∈dt.D_main,dt.c e*(if e ∣ q*m+h then (1:ℝ) else 0);let F (m:ℕ):ℝ:=∑ T∈P_rmain,(-1:ℝ)^T.card*(if (∏ p∈T,p) ∣ m then (1:ℝ) else 0)
 have hDiffDecomp :(∑ m∈q8 N1 N2,q2z (q1n x) m*(if qy m h then (1:ℝ) else 0)*(μ (q*m+h):ℝ)*q1f x h k J (q*m+h))=(∑ m∈q8 N1 N2,q2z (q1n x) m*w m*(q1f x h k J (q*m+h)-G m))+(∑ m∈q8 N1 N2,(q2z (q1n x) m-F m)*w m*G m)+(∑ m∈q8 N1 N2,F m*w m*G m):=by
  rw[<-zc,<-zc];refine q6 rfl fun m _=>by dsimp[w];ring
 have hN2sub:((N2-N1:ℕ):ℝ)<=2*(x:ℝ)/(q:ℝ):=by{
rw[wd hqPos]
have h1:(N2-N1)*q<=2*x:=by
  have : (N2-N1)*q<=q*N2:=(by rw[wy];exact ye q (Nat.sub_le N2 N1));exact this.trans hqN2
exact_mod_cast h1}
 have hPart1 :
    |∑ m∈q8 N1 N2,q2z (q1n x) m*w m*(q1f x h k J (q*m+h)-G m)|<=(1/3:ℝ)*(x:ℝ)/((q:ℝ)*(q3 (x:ℝ))^An)+(x:ℝ)^(q0z Θ/10):=by
  calc
    |∑ m∈q8 N1 N2,q2z (q1n x) m*w m*(q1f x h k J (q*m+h)-G m)|
      <= ∑ m∈q8 N1 N2,
          |q2z (q1n x) m*w m*(q1f x h k J (q*m+h)-G m)|:=
        zv _ _
    _ <=∑ m∈q8 N1 N2,∑ e∈dt.D_err,dt.e e*(if e ∣ q*m+h then (1:ℝ) else 0):=by{
refine qc fun m _=>?_;rw[gk,gk];have h1:|q2z (q1n x) m| * |w m|<=1:=(ql (qmp _ _) (hwAbs m) (z9 _) wm).trans_eq (wh 1);refine (dx (z9 _) h1).trans ?_;rw[hLpatEq (q*m+h)];exact hDtApprox (q*m+h) (by omega)}
    _ = ∑ e∈dt.D_err,dt.e e*(((q8 N1 N2).filter (fun m=>1 ∣ m/\e ∣ q*m+h)).card:ℝ):=by{
rw[qo];refine q6 rfl fun e _=>?_;rw[<-qd];congr 1;rw[cd,f9];refine q6 rfl fun m _=>by simp}
    _ <=∑ e∈dt.D_err,dt.e e*((2*(x:ℝ)/(q:ℝ))/(e:ℝ)+1):=by{
refine qc fun e he=>?_;have heProp:=hDtErr e he;have heCopH:qy e h:=hCopOfLpat e heProp.2.2.2
have hCard:=qao (q:=q) (r:=1) (e:=e) (h:=h)
  zo heProp.1 heCopH hN
simp only[zf] at hCard;refine q5 (hCard.trans ?_) (hDtEnn e);exact zb (qm hN2sub (qf e)) zo}
    _ = (2*(x:ℝ)/(q:ℝ))*(∑ e∈dt.D_err,dt.e e/(e:ℝ))+∑ e∈dt.D_err,dt.e e:=by{
rw[qd,<-zc];refine q6 rfl fun e _=>by ring}
    _ <=(1/3:ℝ)*(x:ℝ)/((q:ℝ)*(q3 (x:ℝ))^An)+(x:ℝ)^(q0z Θ/10):=by{
apply zb
. calc
   (2*(x:ℝ)/(q:ℝ))*(∑ e∈dt.D_err,dt.e e/(e:ℝ))
    <= (2*(x:ℝ)/(q:ℝ))*((1/6:ℝ)/(q3 (x:ℝ))^An):=
     q5 hPatTailMass (by positivity)
   _ = (1/3:ℝ)*(x:ℝ)/((q:ℝ)*(q3 (x:ℝ))^An):=by ring
. have hSumE:(∑ e∈dt.D_err,dt.e e)<=((q1n x:ℝ)^(Lpat.length*(R1+1)))*(∑ e∈dt.D_err,dt.e e/(e:ℝ)):=by
   rw[qd];refine qc fun e he=>?_;have heProp:=hDtErr e he;have hePos:(0:ℝ)<(e:ℝ):=(by exact_mod_cast heProp.1);have heLe:(e:ℝ)<=(q1n x:ℝ)^(Lpat.length*(R1+1)):=(by exact_mod_cast heProp.2.2.1);rw[mul_div_assoc',wd hePos,wy (dt.e e)];exact q7 heLe (hDtEnn e)
  have hTailLe1:(∑ e∈dt.D_err,dt.e e/(e:ℝ))<=1:=by
   refine hPatTailMass.trans ?_;have h1:(1:ℝ)<=(q3 (x:ℝ))^An:=gi hLge1;rw[gm (by positivity)];linarith
  exact hSumE.trans ((cg (by positivity) hTailLe1).trans hPatMaxLe)}
 have hPart2 :
    |∑ m∈q8 N1 N2,(q2z (q1n x) m-F m)*w m*G m|<=(1/3:ℝ)*(x:ℝ)/((q:ℝ)*(q3 (x:ℝ))^An)+(x:ℝ)^(3*q0z Θ/10):=by
  have hRoughApprox:∀ m∈q8 N1 N2,qy m h->
      |q2z (q1n x) m-F m|<=∑ T∈P_rerr,(if (∏ p∈T,p) ∣ m then (1:ℝ) else 0):=by
    intro m hm hmCopH;have hm1:1<=m:=(by have:=(qr.mp hm).1;omega);rw[hRoughIff m hm1 hmCopH]
    have hFeq:F m=∑ s∈qi (R0+1),(-1:ℝ)^s*(da (Pz.filter (fun p=>p ∣ m)).card s:ℝ):=by{
dsimp[F,P_rmain];rw[k3]
. refine q6 rfl fun s _=>?_;rw[q3r hPzPrime s m,qd];refine q6 rfl fun T hT=>by rw[(qh.mp hT).2]
. intro s1 _ s2 _ hne;dsimp[Function.onFun];rw[wr];intro T h1 h2;exact hne ((qh.mp h1).2.symm.trans (qh.mp h2).2)}
    rw[hFeq,<-q3r hPzPrime (R0+1) m];exact q9b (Pz.filter (fun p=>p ∣ m)).card R0
  have hTermBound:∀ m∈q8 N1 N2,
      |(q2z (q1n x) m-F m)*w m*G m|<=(∑ T∈P_rerr,(if (∏ p∈T,p) ∣ m then (1:ℝ) else 0))*(∑ e∈dt.D_main,|dt.c e| * (if e ∣ q*m+h then (1:ℝ) else 0)):=by
    intro m hm
    by_cases hmCopH:qy m h
    {
rw[gk,gk];have hw1:|w m|<=1:=hwAbs m
have hG:|G m|<=∑ e∈dt.D_main,|dt.c e| * (if e ∣ q*m+h then (1:ℝ) else 0):=by
  dsimp[G];refine (zv _ _).trans (qc fun e _=>?_);rw[gk,vz (show (0:ℝ)<=if e ∣ q*m+h then 1 else 0 by split_ifs <;> norm_num)]
have h1:|q2z (q1n x) m-F m| * |w m|<=∑ T∈P_rerr,(if (∏ p∈T,p) ∣ m then (1:ℝ) else 0):=(cg (z9 _) hw1).trans (hRoughApprox m hm hmCopH);exact ql h1 hG (z9 _) (qw fun _ _=>by split_ifs <;> norm_num)}
    {
have hw0:w m=0:=(by dsimp[w];simp[hmCopH]);rw[hw0,zk,zn,tv]
exact qs (qw fun _ _=>by split_ifs <;> norm_num)
  (qw fun _ _=>qs (z9 _) (by split_ifs <;> norm_num))}
  calc
    |∑ m∈q8 N1 N2,(q2z (q1n x) m-F m)*w m*G m|
      <= ∑ m∈q8 N1 N2,|(q2z (q1n x) m-F m)*w m*G m|:=zv _ _
    _ <=∑ m∈q8 N1 N2,(∑ T∈P_rerr,(if (∏ p∈T,p) ∣ m then (1:ℝ) else 0))*(∑ e∈dt.D_main,|dt.c e| * (if e ∣ q*m+h then (1:ℝ) else 0)):=qc hTermBound
    _ = ∑ T∈P_rerr,∑ e∈dt.D_main,|dt.c e| *(((q8 N1 N2).filter (fun m=>(∏ p∈T,p) ∣ m/\e ∣ q*m+h)).card:ℝ):=by{
simp_rw[vj,qd];rw[qo];refine q6 rfl fun T _=>?_;rw[qo];refine q6 rfl fun e _=>?_;rw[cd,f9,qd]
refine q6 rfl fun m _=>by
  by_cases h1:(∏ p∈T,p) ∣ m <;> by_cases h2:e ∣ q*m+h <;> simp[h1,h2]}
    _ <=∑ T∈P_rerr,∑ e∈dt.D_main,|dt.c e| *((2*(x:ℝ)/(q:ℝ))/(((∏ p∈T,p)*e:ℕ):ℝ)+1):=by{
refine qc fun T hT=>qc fun e he=>?_;have hTsub:=(qh.mp hT).1;have hr1:1<=∏ p∈T,p:=vp fun p hp=>(hPzPrime p (hTsub hp)).pos;have heProp:=hDtMain e he;have heCopH:qy e h:=hCopOfLpat e heProp.2.2.2
have hCard:=qao (q:=q) (r:=∏ p∈T,p) (e:=e) (h:=h)
  hr1 heProp.1 heCopH hN
refine q5 (hCard.trans ?_) (z9 _);exact zb (qm hN2sub (qf _)) zo}
    _ = (2*(x:ℝ)/(q:ℝ))*((∑ T∈P_rerr,(1/((∏ p∈T,p:ℕ):ℝ)))*(∑ e∈dt.D_main,|dt.c e| / (e:ℝ)))+(P_rerr.card:ℝ)*(∑ e∈dt.D_main,|dt.c e|):=by{
have hSplit:∀ T∈P_rerr,(∑ e∈dt.D_main,|dt.c e| *((2*(x:ℝ)/(q:ℝ))/(((∏ p∈T,p)*e:ℕ):ℝ)+1))=(2*(x:ℝ)/(q:ℝ))*((1/((∏ p∈T,p:ℕ):ℝ))*(∑ e∈dt.D_main,|dt.c e| / (e:ℝ)))+(∑ e∈dt.D_main,|dt.c e|):=by{
intro T _;rw[qd,qd,<-zc]
refine q6 rfl fun e _=>by
 simp only[z7,zj,mul_inv];ring}
rw[q6 rfl hSplit,zc,<-qd,← vj,qz,w4]}
    _ <=(1/3:ℝ)*(x:ℝ)/((q:ℝ)*(q3 (x:ℝ))^An)+(x:ℝ)^(3*q0z Θ/10):=by{
apply zb
. have hProdLe:(∑ T∈P_rerr,(1/((∏ p∈T,p:ℕ):ℝ)))*(∑ e∈dt.D_main,|dt.c e| / (e:ℝ))<=qb (-5*(q3 (x:ℝ))^(3/10:ℝ))*q3 (x:ℝ):=ql hRoughErrRecip (hDtMassMain.trans hExp3Len)
    (qw fun _ _=>yx (z9 _) (qf _))
    (pb _)
  have hSmall2:2*(qb (-5*(q3 (x:ℝ))^(3/10:ℝ))*q3 (x:ℝ))<=(1/3:ℝ)/(q3 (x:ℝ))^An:=by{
rw[wd (by positivity:0<(q3 (x:ℝ))^An)]
have hLpow:(q3 (x:ℝ))^(An+1)<=(q3 (x:ℝ))^(An+3):=
 gg hLge1 (by omega)
calc
 2*(qb (-5*(q3 (x:ℝ))^(3/10:ℝ))*q3 (x:ℝ))*(q3 (x:ℝ))^An
  = 2*((q3 (x:ℝ))^(An+1)*qb (-5*(q3 (x:ℝ))^(3/10:ℝ))):=by rw[pow_succ];ring
 _ <=2*((q3 (x:ℝ))^(An+3)*qb (-5*(q3 (x:ℝ))^(3/10:ℝ))):=
   q5 (q7 hLpow (pb _)) (by norm_num)
 _ <=1/3:=hRoughTailSmall}
  calc
   (2*(x:ℝ)/(q:ℝ))*((∑ T∈P_rerr,(1/((∏ p∈T,p:ℕ):ℝ)))*(∑ e∈dt.D_main,|dt.c e| / (e:ℝ)))
    = ((x:ℝ)/(q:ℝ))*(2*((∑ T∈P_rerr,(1/((∏ p∈T,p:ℕ):ℝ)))*(∑ e∈dt.D_main,|dt.c e| / (e:ℝ)))):=by ring
   _ <=((x:ℝ)/(q:ℝ))*(2*(qb (-5*(q3 (x:ℝ))^(3/10:ℝ))*q3 (x:ℝ))):=
     q5 (q5 hProdLe (by norm_num)) (by positivity)
   _ <=((x:ℝ)/(q:ℝ))*((1/3:ℝ)/(q3 (x:ℝ))^An):=
     q5 hSmall2 (by positivity)
   _ = (1/3:ℝ)*(x:ℝ)/((q:ℝ)*(q3 (x:ℝ))^An):=by ring
·
  have hCardRerr:(P_rerr.card:ℝ)<=(x:ℝ)^(q0z Θ/10):=by{
have hPzCard:Pz.card<=q1n x:=by
 have hSub:Pz⊆q9 1 (q1n x):=zp _ _;exact (wk hSub).trans (by simp)
have h1:P_rerr.card<=Pz.card^(R0+1):=by
 dsimp[P_rerr];rw[ni];exact qev Pz.card (R0+1)
have h2:Pz.card^(R0+1)<=(q1n x)^(R0+1):=p5 hPzCard _
exact (show (P_rerr.card:ℝ)<=(q1n x:ℝ)^(R0+1) by exact_mod_cast (h1.trans h2)).trans
 hRoughMaxLe}
  have hSumCabs:(∑ e∈dt.D_main,|dt.c e|)<=(x:ℝ)^(2*q0z Θ/10):=by{
have h1:(∑ e∈dt.D_main,|dt.c e|)<=((q1n x:ℝ)^(Lpat.length*(R1+1)))*(∑ e∈dt.D_main,|dt.c e| / (e:ℝ)):=by
 rw[qd];refine qc fun e he=>?_;have heProp:=hDtMain e he;have hePos:(0:ℝ)<(e:ℝ):=(by exact_mod_cast heProp.1)
 have heLe:(e:ℝ)<=(q1n x:ℝ)^(Lpat.length*(R1+1)):=by
  have hle:e<=(q1n x)^(Lpat.length*(R1+1)):=heProp.2.2.1.trans (gc hZ1 (ye _ (Nat.le_succ R1)));exact_mod_cast hle
 rw[mul_div_assoc',wd hePos,wy |dt.c e|];exact q7 heLe (z9 _)
calc
 (∑ e∈dt.D_main,|dt.c e|)
  <= (x:ℝ)^(q0z Θ/10)*(x:ℝ)^(q0z Θ/10):=h1.trans (ql hPatMaxLe (hDtMassMain.trans hExp3LenPow)
    (qw fun _ _=>yx (z9 _) (qf _)) (by positivity))
 _ = (x:ℝ)^(2*q0z Θ/10):=by rw[<-vh hxPos];congr 1;ring}
  calc
   (P_rerr.card:ℝ)*(∑ e∈dt.D_main,|dt.c e|)
    <= (x:ℝ)^(q0z Θ/10)*(x:ℝ)^(2*q0z Θ/10):=
     ql hCardRerr hSumCabs (qw fun _ _=>z9 _) (by positivity)
   _ = (x:ℝ)^(3*q0z Θ/10):=by rw[<-vh hxPos];congr 1;ring}
 have hPart3 :
    |∑ m∈q8 N1 N2,F m*w m*G m|<=(Cmob*(Ch:ℝ)*(2+(Ch:ℝ)))*(x:ℝ)^(1-4*q0z Θ):=by
  have hSwap:(∑ m∈q8 N1 N2,F m*w m*G m)=∑ T∈P_rmain,∑ e∈dt.D_main,((-1:ℝ)^T.card*dt.c e)*∑ m∈q8 N1 N2,if (∏ p∈T,p) ∣ m/\e ∣ q*m+h/\qy m h
           then (μ (q*m+h):ℝ) else 0:=by
    dsimp[F,G,w];simp_rw[vj,qd];rw[qo];refine q6 rfl fun T _=>?_;rw[qo];refine q6 rfl fun e _=>?_
    refine q6 rfl fun m _=>by{
by_cases h1:(∏ p∈T,p) ∣ m
. by_cases h2:e ∣ q*m+h
  {
by_cases h3:qy m h
. have hAll:(∏ p∈T,p) ∣ m/\e ∣ q*m+h/\m.Coprime h:=⟨h1,h2,h3⟩;rw[v8 h1,v8 h2,v8 h3,v8 hAll];ring
. have hNot:¬ ((∏ p∈T,p) ∣ m/\e ∣ q*m+h/\m.Coprime h):=fun hc=>h3 hc.2.2;rw[v8 h1,v8 h2,qu h3,qu hNot];ring}
  . have hNot:¬ ((∏ p∈T,p) ∣ m/\e ∣ q*m+h/\m.Coprime h):=fun hc=>h2 hc.2.1;rw[v8 h1,qu h2,qu hNot];ring
. have hNot:¬ ((∏ p∈T,p) ∣ m/\e ∣ q*m+h/\m.Coprime h):=fun hc=>h1 hc.1;rw[qu h1,qu hNot];ring}
  rw[hSwap]
  have hEachTerm:∀ T∈P_rmain,∀ e∈dt.D_main,
      |∑ m∈q8 N1 N2,if (∏ p∈T,p) ∣ m/\e ∣ q*m+h/\qy m h
          then (μ (q*m+h):ℝ) else 0|<=
        (Cmob*(Ch:ℝ)*(2+(Ch:ℝ)))*(x:ℝ)^(1-89*q0z Θ/20):=by
    intro T hT e he;obtain ⟨s,hs,hTs⟩:=w6.mp hT;have hTsub:=(qh.mp hTs).1;have hTcard:=(qh.mp hTs).2;have hsLe:s<=R0+1:=(by rw[vv] at hs;omega);let r:ℕ:=∏ p∈T,p;have hr1:1<=r:=vp fun p hp=>(hPzPrime p (hTsub hp)).pos;have hrCopH:qy r h:=u8.mpr fun p hp=>hPzCopH p (hTsub hp);have heProp:=hDtMain e he;have heCopH:qy e h:=hCopOfLpat e heProp.2.2.2
    have hrLe:(r:ℝ)<=(x:ℝ)^(q0z Θ/10):=by{
have h1:r<=(q1n x)^(R0+1):=by{
calc
  r=∏ p∈T,p:=rfl
  _ <=∏ _p∈T,q1n x:=co fun p hp=>hPzLeZ p (hTsub hp)
  _ = (q1n x)^s:=by rw[zr,hTcard]
  _ <=(q1n x)^(R0+1):=gc hZ1 hsLe}
exact (show (r:ℝ)<=(q1n x:ℝ)^(R0+1) by exact_mod_cast h1).trans hRoughMaxLe}
    have heLe:(e:ℝ)<=(x:ℝ)^(q0z Θ/10):=by{
have h1:e<=(q1n x)^(Lpat.length*(R1+1)):=heProp.2.2.1.trans (gc hZ1 (ye _ (Nat.le_succ R1)));exact (show (e:ℝ)<=(q1n x:ℝ)^(Lpat.length*(R1+1)) by exact_mod_cast h1).trans hPatMaxLe}
    have hRaw:=hMobAP q r e h N1 N2 hq1 hr1 heProp.1 hh1 hqCopH hrCopH heCopH hN
    have hBaseProd:(q:ℝ)*(r:ℝ)*(e:ℝ)*(h:ℝ)<=(Ch:ℝ)*(x:ℝ)^(1+11*q0z Θ/5):=by{
have hhR:(h:ℝ)<=(Ch:ℝ)*(x:ℝ):=by exact_mod_cast hhLe
calc
  (q:ℝ)*(r:ℝ)*(e:ℝ)*(h:ℝ)
    <= (x:ℝ)^(2*q0z Θ)*(x:ℝ)^(q0z Θ/10)*(x:ℝ)^(q0z Θ/10)*((Ch:ℝ)*(x:ℝ)):=by{
refine ql (ql (ql hqLe hrLe (by positivity) (by positivity))
 heLe (by positivity) (by positivity)) hhR (by positivity) (by positivity)}
  _ = (Ch:ℝ)*((x:ℝ)^(1:ℝ)*(x:ℝ)^(2*q0z Θ)*
      (x:ℝ)^(q0z Θ/10)*(x:ℝ)^(q0z Θ/10)):=by rw[za];ring
  _ = (Ch:ℝ)*(x:ℝ)^(1+11*q0z Θ/5):=by{
rw[<-vh hxPos,<-vh hxPos,<-vh hxPos];congr 2;ring}}
    have hPow1:((q:ℝ)*(r:ℝ)*(e:ℝ)*(h:ℝ))^eps<=(Ch:ℝ)*(x:ℝ)^(3*q0z Θ/10):=by{
have hChGe1:(1:ℝ)<=(Ch:ℝ):=(by exact_mod_cast hCh);have hEpsLe1:eps<=1:=(by dsimp[eps];linarith)
have hChEps:(Ch:ℝ)^eps<=(Ch:ℝ):=by{
calc
  (Ch:ℝ)^eps<=(Ch:ℝ)^(1:ℝ):=qg hChGe1 hEpsLe1
  _ = (Ch:ℝ):=za _}
have hExpLe:(1+11*q0z Θ/5)*eps<=3*q0z Θ/10:=by dsimp[eps];nlinarith only [hdPos,hdLe]
calc
  ((q:ℝ)*(r:ℝ)*(e:ℝ)*(h:ℝ))^eps
    <= ((Ch:ℝ)*(x:ℝ)^(1+11*q0z Θ/5))^eps:=
     z2 (by positivity) hBaseProd hepsPos.le
  _ = (Ch:ℝ)^eps*(x:ℝ)^((1+11*q0z Θ/5)*eps):=by{
rw[Real.mul_rpow (by positivity) (by positivity),<-z3 hxPos.le]}
  _ <=(Ch:ℝ)*(x:ℝ)^(3*q0z Θ/10):=
     ql hChEps (qg hxGe1 hExpLe) (by positivity) (by positivity)}
    have hPow2:((q*N2+h:ℕ):ℝ)^(q0a Θ+eps)<=(2+(Ch:ℝ))*(x:ℝ)^(1-19*q0z Θ/4):=by{
have hArg:((q*N2+h:ℕ):ℝ)<=(2+(Ch:ℝ))*(x:ℝ):=by
  have h1:q*N2+h<=(2+Ch)*x:=(by rw[lk];exact ss hqN2 hhLe);exact_mod_cast h1
have hSigEq:q0a Θ+eps=1-19*q0z Θ/4:=(by dsimp[q0a,q0z,eps];ring);have hSigPos:0<=q0a Θ+eps:=(by rw[hSigEq];linarith only [hdPos,hdLe]);have hSigLe1:q0a Θ+eps<=1:=(by rw[hSigEq];linarith only [hdPos,hdLe])
have h2Ch:(2+(Ch:ℝ))^(q0a Θ+eps)<=2+(Ch:ℝ):=by{
calc
  (2+(Ch:ℝ))^(q0a Θ+eps)<=(2+(Ch:ℝ))^(1:ℝ):=
   qg (by linarith only [show (1:ℝ)<=(Ch:ℝ) by exact_mod_cast hCh]) hSigLe1
  _ = 2+(Ch:ℝ):=za _}
calc
  ((q*N2+h:ℕ):ℝ)^(q0a Θ+eps)
    <= ((2+(Ch:ℝ))*(x:ℝ))^(q0a Θ+eps):=z2 (qf _) hArg hSigPos
  _ = (2+(Ch:ℝ))^(q0a Θ+eps)*(x:ℝ)^(1-19*q0z Θ/4):=by{
rw[Real.mul_rpow (by positivity) hxPos.le,hSigEq]}
  _ <=(2+(Ch:ℝ))*(x:ℝ)^(1-19*q0z Θ/4):=
     q7 h2Ch (by positivity)}
    have hCombExp:(3*q0z Θ/10)+(1-19*q0z Θ/4)<=1-89*q0z Θ/20:=by linarith only [hdPos]
    calc
      _ <=Cmob*((Ch:ℝ)*(x:ℝ)^(3*q0z Θ/10))*((2+(Ch:ℝ))*(x:ℝ)^(1-19*q0z Θ/4)):=
          hRaw.trans (ql (q5 hPow1 (by positivity)) hPow2
           (by positivity) (by positivity))
      _ = (Cmob*(Ch:ℝ)*(2+(Ch:ℝ)))*
           ((x:ℝ)^(3*q0z Θ/10)*(x:ℝ)^(1-19*q0z Θ/4)):=by ring
      _ = (Cmob*(Ch:ℝ)*(2+(Ch:ℝ)))*(x:ℝ)^((3*q0z Θ/10)+(1-19*q0z Θ/4)):=by rw[<-vh hxPos]
      _ <=(Cmob*(Ch:ℝ)*(2+(Ch:ℝ)))*(x:ℝ)^(1-89*q0z Θ/20):=
          q5 (qg hxGe1 hCombExp) (by positivity)
  have hPrmainCard:(P_rmain.card:ℝ)<=(x:ℝ)^(2*q0z Θ/10):=by{
have h1:(P_rmain.card:ℝ)<=((q1n x:ℝ)^(R0+1))*(∑ T∈P_rmain,(1/((∏ p∈T,p:ℕ):ℝ))):=by{
rw[qd];have hCardEq:(P_rmain.card:ℝ)=∑ _T∈P_rmain,(1:ℝ):=(by simp);rw[hCardEq];refine qc fun T hT=>?_;obtain ⟨s,hs,hTs⟩:=w6.mp hT;have hTsub:=(qh.mp hTs).1;have hTcard:=(qh.mp hTs).2;have hsLe:s<=R0+1:=(by rw[vv] at hs;omega);have hrPos:(0:ℝ)<((∏ p∈T,p:ℕ):ℝ):=(by exact_mod_cast vp fun p hp=>(hPzPrime p (hTsub hp)).pos)
have hrLe:((∏ p∈T,p:ℕ):ℝ)<=(q1n x:ℝ)^(R0+1):=by{
have hle:(∏ p∈T,p)<=(q1n x)^(R0+1):=(co fun p hp=>hPzLeZ p (hTsub hp)).trans
   (by rw[zr,hTcard];exact gc hZ1 hsLe)
exact_mod_cast hle}
rw[pw,lg hrPos];exact hrLe}
calc
  (P_rmain.card:ℝ)<=(x:ℝ)^(q0z Θ/10)*(x:ℝ)^(q0z Θ/10):=h1.trans (ql hRoughMaxLe hRoughMainRecip
      (qw fun _ _=>by positivity) (by positivity))
  _ = (x:ℝ)^(2*q0z Θ/10):=by rw[<-vh hxPos];congr 1;ring}
  have hSumCabs:(∑ e∈dt.D_main,|dt.c e|)<=(x:ℝ)^(2*q0z Θ/10):=by{
have h1:(∑ e∈dt.D_main,|dt.c e|)<=((q1n x:ℝ)^(Lpat.length*(R1+1)))*(∑ e∈dt.D_main,|dt.c e| / (e:ℝ)):=by{
rw[qd];refine qc fun e he=>?_;have heProp:=hDtMain e he;have hePos:(0:ℝ)<(e:ℝ):=(by exact_mod_cast heProp.1)
have heLe:(e:ℝ)<=(q1n x:ℝ)^(Lpat.length*(R1+1)):=by
  have hle:e<=(q1n x)^(Lpat.length*(R1+1)):=heProp.2.2.1.trans (gc hZ1 (ye _ (Nat.le_succ R1)));exact_mod_cast hle
rw[mul_div_assoc',wd hePos,wy |dt.c e|];exact q7 heLe (z9 _)}
calc
  (∑ e∈dt.D_main,|dt.c e|)
    <= (x:ℝ)^(q0z Θ/10)*(x:ℝ)^(q0z Θ/10):=h1.trans (ql hPatMaxLe (hDtMassMain.trans hExp3LenPow)
       (qw fun _ _=>yx (z9 _) (qf _)) (by positivity))
  _ = (x:ℝ)^(2*q0z Θ/10):=by rw[<-vh hxPos];congr 1;ring}
  let M0:ℝ:=(Cmob*(Ch:ℝ)*(2+(Ch:ℝ)))*(x:ℝ)^(1-89*q0z Θ/20)
  calc
    |∑ T∈P_rmain,∑ e∈dt.D_main,((-1:ℝ)^T.card*dt.c e)*∑ m∈q8 N1 N2,if (∏ p∈T,p) ∣ m/\e ∣ q*m+h/\qy m h
           then (μ (q*m+h):ℝ) else 0|
      <= ∑ T∈P_rmain,∑ e∈dt.D_main,|dt.c e| * M0:=by{
refine (zv _ _).trans (qc fun T hT=>?_);refine (zv _ _).trans (qc fun e he=>?_);rw[gk,gk,abs_pow,mi,jm,one_pow,zf];exact q5 (hEachTerm T hT e he) (z9 _)}
    _ = (P_rmain.card:ℝ)*(∑ e∈dt.D_main,|dt.c e|)*M0:=by simp_rw[<-vj,qz,w4]
    _ <=(x:ℝ)^(2*q0z Θ/10)*(x:ℝ)^(2*q0z Θ/10)*M0:=q7
          (ql hPrmainCard hSumCabs (qw fun _ _=>z9 _) (by positivity))
          (by dsimp[M0];positivity)
    _ = (Cmob*(Ch:ℝ)*(2+(Ch:ℝ)))*(x:ℝ)^(2*q0z Θ/10+2*q0z Θ/10+(1-89*q0z Θ/20)):=by{
dsimp[M0];rw[<-vh hxPos,n3,<-vh hxPos]}
    _ <=(Cmob*(Ch:ℝ)*(2+(Ch:ℝ)))*(x:ℝ)^(1-4*q0z Θ):=
        q5 (qg hxGe1 (by linarith only [hdPos])) (by positivity)
 have hTailTotal :(x:ℝ)^(q0z Θ/10)+(x:ℝ)^(3*q0z Θ/10)+(Cmob*(Ch:ℝ)*(2+(Ch:ℝ)))*(x:ℝ)^(1-4*q0z Θ)<=(1/3:ℝ)*(x:ℝ)/((q:ℝ)*(q3 (x:ℝ))^An):=by{
have hPowSmall1:(x:ℝ)^(q0z Θ/10)<=(x:ℝ)^(1-4*q0z Θ):=
  qg hxGe1 (by linarith only [hdLe])
have hPowSmall2:(x:ℝ)^(3*q0z Θ/10)<=(x:ℝ)^(1-4*q0z Θ):=
  qg hxGe1 (by linarith only [hdLe])
have hSumPow:(x:ℝ)^(q0z Θ/10)+(x:ℝ)^(3*q0z Θ/10)+(Cmob*(Ch:ℝ)*(2+(Ch:ℝ)))*(x:ℝ)^(1-4*q0z Θ)<=Cmain*(x:ℝ)^(1-4*q0z Θ):=by dsimp[Cmain];linarith only [hPowSmall1,hPowSmall2,vg hxPos.le (1-4*q0z Θ)]
rw[wd (by positivity:0<(q:ℝ)*(q3 (x:ℝ))^An)]
calc
  ((x:ℝ)^(q0z Θ/10)+(x:ℝ)^(3*q0z Θ/10)+(Cmob*(Ch:ℝ)*(2+(Ch:ℝ)))*(x:ℝ)^(1-4*q0z Θ))*((q:ℝ)*(q3 (x:ℝ))^An)
    <= (Cmain*(x:ℝ)^(1-4*q0z Θ))*((x:ℝ)^(2*q0z Θ)*(q3 (x:ℝ))^An):=
      ql hSumPow (q7 hqLe (by positivity)) (by positivity) (by positivity)
  _ = (x:ℝ)*(Cmain*((x:ℝ)^(-(2*q0z Θ))*(q3 (x:ℝ))^An)):=by{
have hExp:(x:ℝ)^(1-4*q0z Θ)*(x:ℝ)^(2*q0z Θ)=(x:ℝ)*(x:ℝ)^(-(2*q0z Θ)):=by{
calc
 (x:ℝ)^(1-4*q0z Θ)*(x:ℝ)^(2*q0z Θ)
  = (x:ℝ)^(1+-(2*q0z Θ)):=by rw[<-vh hxPos];congr 1;ring
 _ = (x:ℝ)*(x:ℝ)^(-(2*q0z Θ)):=by rw[vh hxPos,za]}
calc
  _ = Cmain*(((x:ℝ)^(1-4*q0z Θ)*(x:ℝ)^(2*q0z Θ))*(q3 (x:ℝ))^An):=by ring
  _ = _:=by rw[hExp];ring}
  _ <=(x:ℝ)*(1/3:ℝ):=q5 hMainSmall hxPos.le
  _ = (1/3:ℝ)*(x:ℝ):=by ring}
 have hLogMon:(q3 (x:ℝ))^A<=(q3 (x:ℝ))^An:=by
  rw[<-qq];exact qg hLge1 hAleAn
 have hDenMon:(x:ℝ)/((q:ℝ)*(q3 (x:ℝ))^An)<=(x:ℝ)/((q:ℝ)*(q3 (x:ℝ))^A):=yd hxPos.le (b9 hqPos (wx hLpos A))
    (q5 hLogMon hqPos.le)
 rw[hDiffDecomp]
 have hTri1:=lf
  ((∑ m∈q8 N1 N2,q2z (q1n x) m*w m*(q1f x h k J (q*m+h)-G m))+(∑ m∈q8 N1 N2,(q2z (q1n x) m-F m)*w m*G m))
  (∑ m∈q8 N1 N2,F m*w m*G m)
 have hTri2:=lf
  (∑ m∈q8 N1 N2,q2z (q1n x) m*w m*(q1f x h k J (q*m+h)-G m))
  (∑ m∈q8 N1 N2,(q2z (q1n x) m-F m)*w m*G m)
 have hSumOne:(1/3:ℝ)*(x:ℝ)/((q:ℝ)*(q3 (x:ℝ))^An)+(1/3:ℝ)*(x:ℝ)/((q:ℝ)*(q3 (x:ℝ))^An)+(1/3:ℝ)*(x:ℝ)/((q:ℝ)*(q3 (x:ℝ))^An)=
    (x:ℝ)/((q:ℝ)*(q3 (x:ℝ))^An):=by ring
 linarith only [hTri1,hTri2,hPart1,hPart2,hPart3,hTailTotal,hDenMon,hSumOne]
end
end GoldbachTypeI
