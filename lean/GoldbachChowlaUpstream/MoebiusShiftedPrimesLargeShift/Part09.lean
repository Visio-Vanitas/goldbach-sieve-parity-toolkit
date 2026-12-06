import GoldbachChowlaUpstream.MoebiusShiftedPrimesLargeShift.Part08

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

-- The preceding module closes its noncomputable section at EOF.

noncomputable section
namespace GoldbachMod8b
section Mod8bMinorBridge
open scoped Real Classical FourierTransform
open Complex MeasureTheory Filter Topology
open GoldbachQuasiRh GoldbachTypeI GoldbachVaughan GoldbachMod8a
private lemma qet {l:Type*} [DecidableEq l] (s:Finset l) (f:l->ℝ)
  (o:∀ i∈s,0<=f i) (v:∀ i∈s,f i<=1):∏ i∈s,f i<=1:=by
 induction s using z5 with
 | empty=>simp
 | @insert a s ha ih=>
  rw[zm ha]
  exact ff (v a (vo a s))
   (zt fun i hi=>o i (qv hi))
   (ih (fun i hi=>o i (qv hi)) (fun i hi=>v i (qv hi)))
private lemma q1q {v:Type*} [DecidableEq v] (s:Finset v) (f g:v->ℝ)
  (o:∀ i∈s,0<=f i) (l:∀ i∈s,f i<=g i):∏ i∈s,f i<=∏ i∈s,g i:=by
 induction s using z5 with
 | empty=>simp
 | @insert a s ha ih=>
  rw[zm ha,zm ha]
  exact ql (l a (vo a s))
   (ih (fun i hi=>o i (qv hi)) (fun i hi=>l i (qv hi)))
   (zt fun i hi=>o i (qv hi))
   ((o a (vo a s)).trans (l a (vo a s)))
structure SmoothBumpData where
 ψ:ℝ->ℝ
 ψ_hat:ℝ->ℂ
 C_hat:ℝ
 hC_hat:0<=C_hat
 h_even:∀ u,ψ (-u)=ψ u
 h_nonneg:∀ u,0<=ψ u
 h_le_one:∀ u,ψ u<=1
 h_one_four:∀ u,|u|<=4->ψ u=1
 h_zero_five:∀ u,5<=|u|->ψ u=0
 h_hat_meas:AEStronglyMeasurable ψ_hat volume
 h_hat_decay:∀ v,‖ψ_hat v‖<=C_hat/(1+|v|)^2
 h_inv:∀ u,(ψ u:ℂ)=∫ v:ℝ,ψ_hat v*eC (v*u)
def q9g (b:SmoothBumpData) (h:ℕ) (A0 L Y:ℝ) (t a b':ℤ):ℂ:=(b.ψ ((t:ℝ)/((h:ℝ)*Y)):ℂ)*∫ θ in q8w h A0 L Y,eC (θ*((t:ℝ)+(h:ℝ)*((b':ℝ)-(a:ℝ))))
def q6u (b:SmoothBumpData) (h:ℕ) (A0 L Y:ℝ) (t a b':ℤ):ℂ:=(b.ψ ((t:ℝ)/((h:ℝ)*Y)):ℂ)*∫ θ in qb5 h A0 L Y,eC (θ*((t:ℝ)+(h:ℝ)*((b':ℝ)-(a:ℝ))))
def q6s (b:SmoothBumpData) (A0 L Y:ℝ) (t a b':ℤ):ℂ:=(b.ψ ((t:ℝ)/Y):ℂ)*∫ φ in q4r A0 L Y,eC (φ*(-(t:ℝ)-(b':ℝ)+(a:ℝ)))
def q2k (b:SmoothBumpData) (A0 L Y:ℝ) (t a b':ℤ):ℂ:=(b.ψ ((t:ℝ)/Y):ℂ)*∫ φ in q2i A0 L Y,eC (φ*(-(t:ℝ)-(b':ℝ)+(a:ℝ)))
lemma q33 (b:SmoothBumpData) {h:ℕ} (hh:1<=h)
   {A0 L Y:ℝ} (hY:0< Y) {t a b':ℤ}
   (h9:Y<=(a:ℝ)) (h8:(a:ℝ)<=4*Y)
   (hb:Y<=(b':ℝ)) (ha:(b':ℝ)<=4*Y) :
   (if t=(h:ℤ)*(a-b') then (1:ℂ) else 0)=q9g b h A0 L Y t a b'+q6u b h A0 L Y t a b':=by
 dsimp[q9g,q6u];rw[<-sb];have h1:q8w h A0 L Y⊆go (0:ℝ) 1:=fun _ h=>h.1;have h0:q8w h A0 L Y∪qb5 h A0 L Y=go (0:ℝ) 1:=jl h1;have h3:Disjoint (q8w h A0 L Y) (qb5 h A0 L Y):=disjoint_sdiff_self_right;have o:MeasurableSet (qb5 h A0 L Y):=measurableSet_Ico.diff (qa3 h A0 L Y);have h2:Continuous (fun θ:ℝ=>eC (θ*((t:ℝ)+(h:ℝ)*((b':ℝ)-(a:ℝ))))):=by unfold eC;fun_prop
 have i:IntegrableOn (fun θ:ℝ=>eC (θ*((t:ℝ)+(h:ℝ)*((b':ℝ)-(a:ℝ)))))
    (go (0:ℝ) 1):=
   (h2.continuousOn.integrableOn_compact isCompact_Icc).mono_set Set.Ico_subset_Icc_self
 rw[<-MeasureTheory.setIntegral_union h3 o (i.mono_set h1) (i.mono_set u6),h0]
 have z:(fun θ:ℝ=>eC (θ*((t:ℝ)+(h:ℝ)*((b':ℝ)-(a:ℝ)))))=fun θ:ℝ=>eC (θ*((t+(h:ℤ)*(b'-a):ℤ):ℝ)):=by
   funext θ;push_cast;rfl
 rw[z,q7m]
 have l:t+(h:ℤ)*(b'-a)=0<->t=(h:ℤ)*(a-b'):=by
   have h7:(h:ℤ)*(b'-a)=-((h:ℤ)*(a-b')):=(by ring);constructor <;> intro hE <;> linarith
 by_cases v:t=(h:ℤ)*(a-b')
 {
rw[v8 v,v8 (l.mpr v),wh]
have h4:(0:ℝ)<(h:ℝ):=by exact_mod_cast hh
have h5:|(t:ℝ)/((h:ℝ)*Y)|<=4:=by
 have h6:(t:ℝ)=(h:ℝ)*((a:ℝ)-(b':ℝ)):=by exact_mod_cast v
 rw[h6,show (h:ℝ)*((a:ℝ)-(b':ℝ))/((h:ℝ)*Y)=((a:ℝ)-(b':ℝ))/Y by
  field_simp [h4.ne',hY.ne']]
 rw[fu,wi hY,vy hY,d5];constructor <;> linarith
rw[b.h_one_four _ h5,gl]}
 . rw[qu v,qu (mt l.mp v),zk]
lemma q7p (b:SmoothBumpData) {h:ℕ} (hh:1<=h)
   {A0 L Y:ℝ} (hY:0< Y) (t a b':ℤ) :
   q9g b h A0 L Y t a b'=if (h:ℤ) ∣ t then q6s b A0 L Y (t/(h:ℤ)) a b' else 0:=by
 have l:(0:ℝ)<(h:ℝ):=by exact_mod_cast hh
 unfold q9g q6s;rw[show q8w h A0 L Y={θ∈go (0:ℝ) 1 | Int.fract (-(h:ℝ)*θ)∈q4r A0 L Y} from rfl,qb7 hh (q4r A0 L Y) (q9j A0 L Y) (q62 A0 L Y)]
 by_cases i:(h:ℤ) ∣ t
 {
rw[v8 i,v8 i]
obtain ⟨u,rfl⟩:=i;have v:((h:ℤ)*u)/(h:ℤ)=u:=d7 u (by omega)
rw[v];have o:(((h:ℤ)*u:ℤ):ℝ)/((h:ℝ)*Y)=(u:ℝ)/Y:=(by push_cast;field_simp [l.ne',hY.ne']);rw[o]}
 . rw[qu i,qu i,zk]
lemma q5j (b:SmoothBumpData) {h:ℕ} (hh:1<=h)
   {A0 L Y:ℝ} (hY:0< Y) (t a b':ℤ) :
   q6u b h A0 L Y t a b'=if (h:ℤ) ∣ t then q2k b A0 L Y (t/(h:ℤ)) a b' else 0:=by
 have l:(0:ℝ)<(h:ℝ):=by exact_mod_cast hh
 unfold q6u q2k
 have o:qb5 h A0 L Y={θ∈go (0:ℝ) 1 | Int.fract (-(h:ℝ)*θ)∈q2i A0 L Y}:=by{
ext θ;simp only[qb5,q8w,q2i,Set.mem_sdiff,nq,xk,x9,Int.fract_lt_one,bg]
tauto}
 rw[o,qb7 hh (q2i A0 L Y) (fun _ h=>h.1) (measurableSet_Ico.diff (q62 A0 L Y))]
 by_cases i:(h:ℤ) ∣ t
 {
rw[v8 i,v8 i]
obtain ⟨u,rfl⟩:=i;have z:((h:ℤ)*u)/(h:ℤ)=u:=d7 u (by omega)
rw[z];have v:(((h:ℤ)*u:ℤ):ℝ)/((h:ℝ)*Y)=(u:ℝ)/Y:=(by push_cast;field_simp [l.ne',hY.ne']);rw[v]}
 . rw[qu i,qu i,zk]
lemma qn5 (b:SmoothBumpData) {h:ℕ} (hh:1<=h)
  (A0 L Y:ℝ) (t a b':ℤ) :
  starRingEnd ℂ (q9g b h A0 L Y (-t) b' a)=q9g b h A0 L Y t a b':=by
 have _:=hh;dsimp[q9g];rw[dd,Complex.conj_ofReal,po,neg_div,b.h_even,<-integral_conj];refine qt ((b.ψ ((t:ℝ)/((h:ℝ)*Y)):ℂ)*·) ?_;refine gp (qa3 h A0 L Y) fun θ _=>?_;rw[<-qpz];congr 1;ring
lemma qn6 (b:SmoothBumpData) {h:ℕ} (hh:1<=h)
  {A0 L Y:ℝ} (hY:0< Y) {t a b':ℤ}
  (v:Y<=(a:ℝ)) (o:(a:ℝ)<=4*Y)
  (h0:Y<=(b':ℝ)) (z:(b':ℝ)<=4*Y) :
  starRingEnd ℂ (q6u b h A0 L Y (-t) b' a)=q6u b h A0 L Y t a b':=by
 have h1:=q33 b hh hY (A0:=A0) (L:=L) (t:=-t) (a:=b') (b':=a) h0 z v o;have h2:=q33 b hh hY (A0:=A0) (L:=L) (t:=t) (a:=a) (b':=b') v o h0 z;have h3:q6u b h A0 L Y (-t) b' a=(if -t=(h:ℤ)*(b'-a) then (1:ℂ) else 0)-q9g b h A0 L Y (-t) b' a:=r4 h1.symm;have h4:q6u b h A0 L Y t a b'=(if t=(h:ℤ)*(a-b') then (1:ℂ) else 0)-q9g b h A0 L Y t a b':=r4 h2.symm;rw[h3,h4,map_sub,qn5 b hh A0 L Y t a b'];refine qt (· - q9g b h A0 L Y t a b') ?_
 have l : -t=(h:ℤ)*(b'-a)<->t=(h:ℤ)*(a-b'):=by
  have h5:(h:ℤ)*(b'-a)=-((h:ℤ)*(a-b')):=by ring
  constructor <;> intro hE <;> linarith
 by_cases i:t=(h:ℤ)*(a-b')
 . rw[v8 (l.mpr i),v8 i,map_one]
 . rw[qu (mt l.mp i),qu i,RingHom.map_zero]
lemma q9l (b:SmoothBumpData) {A0 L Y:ℝ} (hY:0< Y) {t a b':ℤ}
  (l:Y<=(a:ℝ)) (i:(a:ℝ)<=4*Y)
  (v:Y<=(b':ℝ)) (o:(b':ℝ)<=4*Y) :
  starRingEnd ℂ (q2k b A0 L Y (-t) b' a)=q2k b A0 L Y t a b':=by
 have z:=qn6 b (h:=1) zo hY l i v o (A0:=A0) (L:=L) (t:=t);rw[q5j b (h:=1) zo hY,q5j b (h:=1) zo hY] at z;simpa using z
lemma q7s (b:SmoothBumpData) {A0 L Y:ℝ} (h0:1<=L^A0) (hY:0< Y)
   (t a b':ℤ) :
   ‖q6s b A0 L Y t a b'‖<=(if |(t:ℝ)|<=5*Y then 8*(L^A0)^2*L^A0/Y else 0):=by
 unfold q6s
 by_cases ht:|(t:ℝ)|<=5*Y
 {
rw[v8 ht,vn,ve,vb,vz (b.h_nonneg _)];have h1:b.ψ ((t:ℝ)/Y)<=1:=b.h_le_one _
have h2:‖∫ φ in q4r A0 L Y,eC (φ*(-(t:ℝ)-(b':ℝ)+(a:ℝ)))‖<=8*(L^A0)^2*L^A0/Y:=by{
have z:volume (q4r A0 L Y)< ⊤:=
 (kh (q9j A0 L Y)).trans_lt (by simp[Real.volume_Ico])
have v:IntegrableOn (fun φ:ℝ=>eC (φ*(-(t:ℝ)-(b':ℝ)+(a:ℝ)))) (q4r A0 L Y):=by
 have l:Continuous (fun φ:ℝ=>eC (φ*(-(t:ℝ)-(b':ℝ)+(a:ℝ)))):=by unfold eC;fun_prop
 exact (l.continuousOn.integrableOn_compact isCompact_Icc).mono_set
  ((q9j A0 L Y).trans Set.Ico_subset_Icc_self)
have i:‖∫ φ in q4r A0 L Y,eC (φ*(-(t:ℝ)-(b':ℝ)+(a:ℝ)))‖<=∫ _φ in q4r A0 L Y,(1:ℝ):=(gx _).trans
  (bm v.norm (integrableOn_const (hs:=z.ne)) (q62 A0 L Y) fun φ _=>(qc4 _).le)
rw[MeasureTheory.setIntegral_const,kq,wh] at i;have o:volume.real (q4r A0 L Y)<=8*(L^A0)^2*L^A0/Y:=(by simpa[MeasureTheory.Measure.real] using qm5 h0 hY);exact i.trans o}
exact (ql h1 h2 (v7 _) wm).trans_eq (zf _)}
 . rw[qu ht];have h3:5<=|(t:ℝ)/Y|:=(by rw[fu,wi hY,wd hY];linarith [n9.mp ht]);rw[b.h_zero_five _ h3];simp
lemma qj9 (b:SmoothBumpData) {h:ℕ} (hh:1<=h) {A0 L Y:ℝ}
   (h1:1<=L^A0) (hY:0< Y) (t a b':ℤ) :
   ‖q9g b h A0 L Y t a b'‖<=if (h:ℤ) ∣ t/\|(t:ℝ)|<=5*(h:ℝ)*Y then 8*(L^A0)^2*L^A0/Y else 0:=by
 have l:(0:ℝ)<(h:ℝ):=by exact_mod_cast hh
 rw[q7p b hh hY]
 by_cases i:(h:ℤ) ∣ t
 {
rw[v8 i]
have v:((t/(h:ℤ):ℤ):ℝ)=(t:ℝ)/(h:ℝ):=by
 obtain ⟨u,rfl⟩:=i;rw[d7 u (by omega)];push_cast;field_simp [l.ne']
have o:|((t/(h:ℤ):ℤ):ℝ)|<=5*Y<->|(t:ℝ)|<=5*(h:ℝ)*Y:=(by rw[v,fu,wi l,vy l];constructor <;> intro h <;> linarith);have z:=q7s b h1 hY (t/(h:ℤ)) a b'
by_cases ht:|(t:ℝ)|<=5*(h:ℝ)*Y
. rw[v8 ⟨i,ht⟩];rwa[v8 (o.mpr ht)] at z
. rw[qu (fun h'=>ht h'.2)];rwa[qu (mt o.mp ht)] at z}
 . rw[qu i,qu (fun h'=>i h'.1),gr]
private lemma q91 {o:Type*} [DecidableEq o]
  (s:Finset o) (f:o->ℝ->ℂ) (z:∀ i∈s,wl (f i) volume) :
  wl (fun v=>∑ i∈s,f i v) volume:=by
 induction s using z5 with
 | empty=>simp
 | @insert a U ha ih=>
  have h1:=z a (vo a U);have h2:=ih fun i hi=>z i (qv hi)
  have l:(fun v=>∑ i∈insert a U,f i v)=f a+fun v=>∑ i∈U,f i v:=by
   funext v;exact yv ha
  rw[l];exact h1.add h2
private lemma qcu {o:Type*} [DecidableEq o]
  (s:Finset o) (f:o->ℝ->ℂ) (l:∀ i∈s,wl (f i) volume) :
  (∫ v:ℝ,∑ i∈s,f i v)=∑ i∈s,∫ v:ℝ,f i v:=by
 induction s using z5 with
 | empty=>simp
 | @insert a U ha ih=>
  have z:=l a (vo a U);have h2:wl (fun v=>∑ i∈U,f i v) volume:=q91 U f fun i hi=>l i (qv hi);simp_rw[yv ha];rw[f8 z h2,ih fun i hi=>l i (qv hi)]
private lemma qe4 {l:Type*} [Fintype l] [DecidableEq l]
   (b:SmoothBumpData) {Y T Bmain Btail Mtriv:ℝ} (hY_pos:0< Y) (hp:0<=T)
   (z:0<=Bmain) (h0:0<=Mtriv)
   (ja:(2*b.C_hat/(1+T))*Mtriv=Y*Btail)
   (K:l->l->ℂ) (Mv:ℝ->l->l->ℂ) (f:l->ℂ)
   (h9:∀ p q:l,Measurable (fun v:ℝ=>Mv v p q))
   (hb:∀ v:ℝ,∀ p q:l,‖Mv v p q‖=1)
   (o:∀ p:l,q0k (fun _=>(1:ℝ)) K f p=((1/Y:ℝ):ℂ)*∫ v:ℝ,b.ψ_hat v*q0k (fun _=>(1:ℝ)) (Mv v) f p)
   (h7:∀ v∈wg (-T) T,q26 (fun _=>(1:ℝ)) (q0k (fun _=>(1:ℝ)) (Mv v) f)<=(Y*Bmain)*q26 (fun _=>(1:ℝ)) f)
   (h8:∀ v:ℝ,q26 (fun _=>(1:ℝ)) (q0k (fun _=>(1:ℝ)) (Mv v) f)<=Mtriv*q26 (fun _=>(1:ℝ)) f) :
   q1k (fun _=>(1:ℝ)) (q0k (fun _=>(1:ℝ)) K f)<=(2*b.C_hat*Bmain+Btail)^2*q1k (fun _=>(1:ℝ)) f:=by
 have jt:0<=b.C_hat:=b.hC_hat;set g:l->ℂ:=q0k (fun _=>(1:ℝ)) K f
 have h5:∀ p q:l,wl (fun v:ℝ=>starRingEnd ℂ (g p)*(b.ψ_hat v*(Mv v p q*f q))) volume:=fun p q=>by{
have hw:AEStronglyMeasurable (fun v:ℝ=>starRingEnd ℂ (g p)*(b.ψ_hat v*(Mv v p q*f q))) volume:=aestronglyMeasurable_const.mul (b.h_hat_meas.mul ((h9 p q).aestronglyMeasurable.mul aestronglyMeasurable_const))
refine (q1w.const_mul (‖g p‖*b.C_hat*‖f q‖)).mono' hw
  (qn fun v=>?_)
rw[vn,vn,vn,kc,hb v p q,zf,
  z8 (by positivity),show (2:ℝ)=((2:ℕ):ℝ) by norm_num,qq]
have ho:=b.h_hat_decay v;rw[z7] at ho
calc
  ‖g p‖*(‖b.ψ_hat v‖*‖f q‖)
    <= ‖g p‖*((b.C_hat*((1+|v|)^2)⁻¹)*‖f q‖):=q5 (q7 ho (v7 _)) (v7 _)
  _ = ‖g p‖*b.C_hat*‖f q‖*((1+|v|)^2)⁻¹:=by ring}
 let Φ:ℝ->ℂ:=fun v=>b.ψ_hat v*q2c (fun _=>(1:ℝ)) g (q0k (fun _=>(1:ℝ)) (Mv v) f)
 have hΦ_eq:∀ v:ℝ,Φ v=∑ p:l,starRingEnd ℂ (g p)*(b.ψ_hat v*q0k (fun _=>(1:ℝ)) (Mv v) f p):=by
   intro v;dsimp[Φ];unfold q2c;simp only[gl,zf];rw[qd];refine q6 rfl fun p _=>by ring
 have h6:∀ p:l,wl (fun v:ℝ=>starRingEnd ℂ (g p)*(b.ψ_hat v*q0k (fun _=>(1:ℝ)) (Mv v) f p)) volume:=fun p=>by{
have hj:(fun v:ℝ=>starRingEnd ℂ (g p)*(b.ψ_hat v*q0k (fun _=>(1:ℝ)) (Mv v) f p))=fun v=>∑ q:l,starRingEnd ℂ (g p)*(b.ψ_hat v*(Mv v p q*f q)):=by
  funext v;unfold q0k;simp only[gl,wh,qd]
rw[hj];exact q91 qa _ fun q _=>h5 p q}
 have hΦ_int:wl Φ volume:=by{
have hj:Φ=fun v=>∑ p:l,starRingEnd ℂ (g p)*(b.ψ_hat v*q0k (fun _=>(1:ℝ)) (Mv v) f p):=
  funext hΦ_eq
rw[hj];exact q91 qa _ fun p _=>h6 p}
 have j2:(q1k (fun _=>(1:ℝ)) g:ℂ)=((1/Y:ℝ):ℂ)*∫ v:ℝ,Φ v:=by{
rw[<-q7k];unfold q2c
have hl:(∑ p:l,((1:ℝ):ℂ)*starRingEnd ℂ (g p)*g p)=∑ p:l,starRingEnd ℂ (g p)*(((1/Y:ℝ):ℂ)*∫ v:ℝ,b.ψ_hat v*q0k (fun _=>(1:ℝ)) (Mv v) f p):=by
  refine q6 rfl fun p _=>?_;rw[gl,zf];exact qt (starRingEnd ℂ (g p)*·) (o p)
rw[hl]
have hz:(∑ p:l,starRingEnd ℂ (g p)*(((1/Y:ℝ):ℂ)*∫ v:ℝ,b.ψ_hat v*q0k (fun _=>(1:ℝ)) (Mv v) f p))=((1/Y:ℝ):ℂ)*∑ p:l,starRingEnd ℂ (g p)*∫ v:ℝ,b.ψ_hat v*q0k (fun _=>(1:ℝ)) (Mv v) f p:=by
  rw[qd];refine q6 rfl fun p _=>by ring
have j0:(∑ p:l,starRingEnd ℂ (g p)*∫ v:ℝ,b.ψ_hat v*q0k (fun _=>(1:ℝ)) (Mv v) f p)=∫ v:ℝ,∑ p:l,starRingEnd ℂ (g p)*(b.ψ_hat v*q0k (fun _=>(1:ℝ)) (Mv v) f p):=by
  simp_rw[<-wf];exact (qcu qa _ fun p _=>h6 p).symm
rw[hz,j0]
exact qt (((1/Y:ℝ):ℂ)*·)
  (zq (qn fun v=>(hΦ_eq v).symm))}
 have hy:q1k (fun _=>(1:ℝ)) g=(1/Y)*‖∫ v:ℝ,Φ v‖:=by
   have h1:=qt norm j2;rw[ve,vb,vz (q3z (fun _=>wm) g),vn,ve,vb,wi (px.mpr hY_pos)] at h1;exact h1
 let Sbody:Set ℝ:=wg (-T) T
 have i:∀ (U:ℝ) (hU:0<=U),(∫ v in (wg (-U) U)ᶜ,b.C_hat/(1+|v|)^2)<=2*b.C_hat/(1+U):=fun U hU=>by{
have ht:=q8f (T:=U) hU
have heq:(∫ v in (wg (-U) U)ᶜ,b.C_hat/(1+|v|)^2)=(b.C_hat/48)*∫ v in (wg (-U) U)ᶜ,(48:ℝ)/(1+|v|)^2:=by
  rw[<-wf];refine gp measurableSet_Icc.compl fun v _=>by ring
rw[heq];exact (q5 ht (by positivity)).trans_eq (by ring)}
 have h3:‖∫ v in Sbody,Φ v‖<=2*b.C_hat*(Y*Bmain)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=by{
have he:IntegrableOn (fun v:ℝ=>(b.C_hat/(1+|v|)^2)*((Y*Bmain)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g)) Sbody:=by
  have h1:=((q1w.const_mul b.C_hat).mul_const ((Y*Bmain)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g)).integrableOn (s:=Sbody);refine h1.congr_fun (fun v _=>?_) measurableSet_Icc;dsimp only;rw[z8 (by positivity),show (2:ℝ)=((2:ℕ):ℝ) by norm_num,qq,z7]
have hg:=(gx _).trans
  (bm hΦ_int.norm.integrableOn he measurableSet_Icc fun v hv=>?_)
. rw[ck] at hg
  have hf:(∫ v in Sbody,b.C_hat/(1+|v|)^2)<=2*b.C_hat:=by{
have jb:wl (fun v:ℝ=>b.C_hat/(1+|v|)^2) volume:=by
 refine (q1w.const_mul b.C_hat).congr (qn fun v=>?_);dsimp only;rw[z8 (by positivity),show (2:ℝ)=((2:ℕ):ℝ) by norm_num,qq,z7]
have js:=eu (s:=Sbody) jb (qn fun v=>by positivity)
have hm:=i 0 zo
have hd:(wg (-(0:ℝ)) 0)ᶜ =ᵐ[volume] (Set.univ:Set ℝ):=by
 rw[j3];have : ((wg (-(0:ℝ)) 0)ᶜ)ᶜ={(0:ℝ)}:=by simp
 rw[this,Real.volume_singleton]
rw[ez hd,MeasureTheory.setIntegral_univ] at hm;linarith [js,hm,show 2*b.C_hat/(1+0)=2*b.C_hat by ring]}
  have hi:0<=(Y*Bmain)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=qs (qs (qs hY_pos.le z) (q2q _ _)) (q2q _ _);exact hg.trans ((q7 hf hi).trans_eq (by ring))
. dsimp[Φ];rw[vn];have hq:=q7z (fun _=>wm) g (q0k (fun _=>(1:ℝ)) (Mv v) f)
  have h2:‖q2c (fun _=>(1:ℝ)) g (q0k (fun _=>(1:ℝ)) (Mv v) f)‖<=(Y*Bmain)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=by{
calc
 _ <=q26 (fun _=>(1:ℝ)) g*((Y*Bmain)*q26 (fun _=>(1:ℝ)) f):=hq.trans (q5 (h7 v hv) (q2q _ _))
 _ = _:=by ring}
  exact ql (b.h_hat_decay v) h2 (v7 _) (by positivity)}
 have h4:‖∫ v in Sbodyᶜ,Φ v‖<=(Y*Btail)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=by{
have he:IntegrableOn (fun v:ℝ=>(b.C_hat/(1+|v|)^2)*(Mtriv*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g)) Sbodyᶜ:=by
  have h1:=((q1w.const_mul b.C_hat).mul_const (Mtriv*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g)).integrableOn (s:=Sbodyᶜ);refine h1.congr_fun (fun v _=>?_) measurableSet_Icc.compl;dsimp only;rw[z8 (by positivity),show (2:ℝ)=((2:ℕ):ℝ) by norm_num,qq,z7]
have hg:=(gx _).trans
  (bm hΦ_int.norm.integrableOn he measurableSet_Icc.compl fun v _=>?_)
. rw[ck] at hg;have ht:=i T hp;have ha:0<=Mtriv*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=qs (qs h0 (q2q _ _)) (q2q _ _)
  calc
   _ <=(2*b.C_hat/(1+T))*(Mtriv*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g):=hg.trans (q7 ht ha)
   _ = (Y*Btail)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=by rw[<-ja];ring
. dsimp[Φ];rw[vn];have hq:=q7z (fun _=>wm) g (q0k (fun _=>(1:ℝ)) (Mv v) f)
  have h2:‖q2c (fun _=>(1:ℝ)) g (q0k (fun _=>(1:ℝ)) (Mv v) f)‖<=Mtriv*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=by{
calc
 _ <=q26 (fun _=>(1:ℝ)) g*(Mtriv*q26 (fun _=>(1:ℝ)) f):=hq.trans (q5 (h8 v) (q2q _ _))
 _ = _:=by ring}
  exact ql (b.h_hat_decay v) h2 (v7 _) (by positivity)}
 have hu:q1k (fun _=>(1:ℝ)) g<=(2*b.C_hat*Bmain+Btail)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=by{
rw[hy,<-us measurableSet_Icc hΦ_int]
calc
  (1/Y)*‖(∫ v in Sbody,Φ v)+(∫ v in Sbodyᶜ,Φ v)‖
    <= (1/Y)*(2*b.C_hat*(Y*Bmain)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g+(Y*Btail)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g):=
     q5 ((k9 _ _).trans (by exact zb h3 h4)) (by positivity)
  _ = (2*b.C_hat*Bmain+Btail)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=by field_simp [hY_pos.ne']}
 by_cases ji:q26 (fun _=>(1:ℝ)) g=0
 . have : q1k (fun _=>(1:ℝ)) g=0:=(by rw[<-qat (fun _=>wm),ji];norm_num);rw[this];exact qs (z4 _) (q3z (fun _=>wm) f)
 {
have hr:0< q26 (fun _=>(1:ℝ)) g:=ki (q2q _ _) (Ne.symm ji)
have h1:q26 (fun _=>(1:ℝ)) g<=(2*b.C_hat*Bmain+Btail)*q26 (fun _=>(1:ℝ)) f:=by
  have k0:q26 (fun _=>(1:ℝ)) g*q26 (fun _=>(1:ℝ)) g<=((2*b.C_hat*Bmain+Btail)*q26 (fun _=>(1:ℝ)) f)*q26 (fun _=>(1:ℝ)) g:=(by rw[<-sq,qat (fun _=>wm)];linarith);exact td k0 hr
have h2:=qp (q2q _ _) h1 2;rwa[qat (fun _=>wm),b6,qat (fun _=>wm)] at h2}
lemma qd7 (b:SmoothBumpData) {A' B':ℕ} {A0 L Y θ:ℝ}
  (hj:1<=L^A0) (hY:2*(L^A0)^2< Y) (j2:θ∈q2i A0 L Y) :
  let IA:={ h:ℤ // h∈q9 (-(A':ℤ)) (A':ℤ) };let IB:={ k:ℤ // k∈q9 (-(B':ℤ)) (B':ℤ) };let K:(IA × IB)->(IA × IB)->ℂ:=fun k l=>((1/Y:ℝ):ℂ)*(b.ψ ((q21 (k.1.1,k.2.1) (l.1.1,l.2.1):ℝ)/Y):ℂ)*eC (θ*(q21 (k.1.1,k.2.1) (l.1.1,l.2.1):ℝ));let Bmain:ℝ:=(48/Y)*(2*(A':ℝ)*(2*(B':ℝ)+1)/L^A0+(2*(A':ℝ)+(Y/L^A0+1))*(1+q3 (Y/L^A0+1))+(2*(B':ℝ)+1));let Btail:ℝ:=((2*(A':ℝ)+1)*(2*(B':ℝ)+1)/Y)*(2*b.C_hat/(1+L^A0/2))
  q0x (fun _=>(1:ℝ)) K (2*b.C_hat*Bmain+Btail):=by
 intro IA IB K Bmain Btail;have i:0< L^A0:=by linarith
 have hY_pos:0< Y:=by nlinarith
 have hy:0<=b.C_hat:=b.hC_hat
 have h2:0<=Bmain:=by{
dsimp[Bmain]
have ja:0<=q3 (Y/L^A0+1):=w7 (by
 have : 0< Y/L^A0:=nb hY_pos i;linarith)
positivity}
 have hf:0<=Btail:=by dsimp[Btail];positivity
 have o:wl (fun v:ℝ=>‖b.ψ_hat v‖) volume:=by{
refine (q1w.const_mul b.C_hat).mono' b.h_hat_meas.norm (qn fun v=>?_)
rw[lj (v7 _),z8 (by positivity),
 show (2:ℝ)=((2:ℕ):ℝ) by norm_num,qq,<-z7]
exact b.h_hat_decay v}
 refine ⟨by positivity,fun f=>?_⟩
 let Mv:ℝ->(IA × IB)->(IA × IB)->ℂ:=fun v k l=>eC ((θ+v/Y)*(q21 (k.1.1,k.2.1) (l.1.1,l.2.1):ℝ))
 have z:∀ p:IA × IB,q0k (fun _=>(1:ℝ)) K f p=((1/Y:ℝ):ℂ)*∫ v:ℝ,b.ψ_hat v*q0k (fun _=>(1:ℝ)) (Mv v) f p:=fun p=>by{
unfold q0k K Mv;simp only[gl,wh]
have hq:∀ q:IA × IB,wl (fun v:ℝ=>b.ψ_hat v*(eC ((θ+v/Y)*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ))*f q)) volume:=fun q=>by
 have hg:Continuous (fun v:ℝ=>eC ((θ+v/Y)*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ))*f q):=by unfold eC;fun_prop
 refine (o.mul_const ‖f q‖).mono' (b.h_hat_meas.mul hg.aestronglyMeasurable)
  (qn fun v=>?_)
 rw[vn,vn,qc4,zf]
calc
 ∑ q:IA × IB,((1/Y:ℝ):ℂ)*(b.ψ ((q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ)/Y):ℂ)*eC (θ*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ))*f q
  = ((1/Y:ℝ):ℂ)*∑ q:IA × IB,(∫ v:ℝ,b.ψ_hat v*eC (v*((q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ)/Y)))*(eC (θ*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ))*f q):=by
   rw[qd];refine q6 rfl fun q _=>by rw[b.h_inv];ring
 _ = ((1/Y:ℝ):ℂ)*∑ q:IA × IB,∫ v:ℝ,b.ψ_hat v*(eC ((θ+v/Y)*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ))*f q):=by{
congr 1;refine q6 rfl fun q _=>?_;rw[<-ck];refine zq (qn fun v=>?_);dsimp only
have heq:b.ψ_hat v*eC (v*((q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ)/Y))*(eC (θ*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ))*f q)=b.ψ_hat v*((eC (θ*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ))*
 eC (v*((q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ)/Y)))*f q):=by ring
rw[heq,<-qj1];congr 3;ring}
 _ = ((1/Y:ℝ):ℂ)*∫ v:ℝ,b.ψ_hat v*∑ q:IA × IB,eC ((θ+v/Y)*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ))*f q:=by
   congr 1;rw[<-qcu qa _ fun q _=>hq q];refine zq (qn fun v=>?_);dsimp only;rw[qd]}
 have h8:∀ v∈wg (-(L^A0/2)) (L^A0/2),q26 (fun _=>(1:ℝ)) (q0k (fun _=>(1:ℝ)) (Mv v) f)<=(Y*Bmain)*q26 (fun _=>(1:ℝ)) f:=by{
intro v hv;have hn:|v|<=L^A0/2:=d5.mpr hv;obtain ⟨c,d,j0,h3,hb,ho,h0⟩:=qcc hj hY j2 hn;have j1:=qhz (A':=A') (B':=B') (ξ:=θ+v/Y) (c:=c) (q:=d) j0 ho h0;have h4:(0:ℝ)<(d:ℝ):=os i h3
have hr:q3 (d:ℝ)<=q3 (Y/L^A0+1):=we h4 (by
  have h1:(d:ℝ)<=(⌈Y/L^A0⌉₊:ℝ):=by exact_mod_cast hb
  exact h1.trans (cb (by positivity)).le)
have h7:(1:ℝ)<=(d:ℝ):=hj.trans h3.le;have he:(d:ℝ)⁻¹<=(L^A0)⁻¹:=inv_anti₀ i h3.le
have hd:48*((2*(A':ℝ)/(d:ℝ)+1)*((2*(B':ℝ)+1)+(d:ℝ)*(1+q3 (d:ℝ))))<=Y*Bmain:=by{
have hm:Y≠0:=hY_pos.ne';have hi:(d:ℝ)≠0:=h4.ne';have hp:(2*(A':ℝ)/(d:ℝ)+1)*((2*(B':ℝ)+1)+(d:ℝ)*(1+q3 (d:ℝ)))=2*(A':ℝ)*(2*(B':ℝ)+1)/(d:ℝ)+(2*(A':ℝ)+(d:ℝ))*(1+q3 (d:ℝ))+(2*(B':ℝ)+1):=(by field_simp [hi];ring);have hz:Y*Bmain=48*(2*(A':ℝ)*(2*(B':ℝ)+1)/L^A0+(2*(A':ℝ)+(Y/L^A0+1))*(1+q3 (Y/L^A0+1))+(2*(B':ℝ)+1)):=(by dsimp[Bmain];field_simp [hm]);rw[hp,hz]
have js:2*(A':ℝ)*(2*(B':ℝ)+1)/(d:ℝ)<=2*(A':ℝ)*(2*(B':ℝ)+1)/L^A0:=by
 rw[z7,z7];exact q5 he (by positivity)
have hu:(d:ℝ)<=Y/L^A0+1:=by
 have h1:(d:ℝ)<=(⌈Y/L^A0⌉₊:ℝ):=(by exact_mod_cast hb);exact h1.trans (cb (by positivity)).le
have ht:0<=q3 (d:ℝ):=w7 h7
have jt:(2*(A':ℝ)+(d:ℝ))*(1+q3 (d:ℝ))<=(2*(A':ℝ)+(Y/L^A0+1))*(1+q3 (Y/L^A0+1)):=
 ql (by linarith) (by linarith) (by linarith) (by positivity)
linarith}
exact (q87 (fun _=>wm) j1 f).trans
 (q7 hd (q2q _ _))}
 have h9:∀ v:ℝ,q26 (fun _=>(1:ℝ)) (q0k (fun _=>(1:ℝ)) (Mv v) f)<=((2*(A':ℝ)+1)*(2*(B':ℝ)+1))*q26 (fun _=>(1:ℝ)) f:=fun v=>by{
have ha:((qa:Finset (IA × IB)).card:ℝ)=(2*(A':ℝ)+1)*(2*(B':ℝ)+1):=by
 rw[wj,l3,lu,lu];have hA:((q9 (-(A':ℤ)) (A':ℤ)).card:ℝ)=2*(A':ℝ)+1:=(by rw[q3l];push_cast;ring);have hB:((q9 (-(B':ℤ)) (B':ℤ)).card:ℝ)=2*(B':ℝ)+1:=(by rw[q3l];push_cast;ring);push_cast;rw[hA,hB]
have h5:=q4d (fun _ : IA × IB=>wm) (Mv v)
 (R:=(2*(A':ℝ)+1)*(2*(B':ℝ)+1))
 (C:=(2*(A':ℝ)+1)*(2*(B':ℝ)+1)) (by positivity) (by positivity)
 (fun _=>by unfold q3j Mv;simp only[wh,qc4,qz,w4];exact ha.le)
 (fun _=>by unfold q98 Mv;simp only[wh,qc4,qz,w4];exact ha.le)
rw[ad (by positivity)] at h5
exact q87 (fun _=>wm) h5 f}
 have hl:(2*b.C_hat/(1+L^A0/2))*((2*(A':ℝ)+1)*(2*(B':ℝ)+1))=Y*Btail:=by dsimp[Btail];field_simp [hY_pos.ne']
 have h6:∀ p q:IA × IB,Measurable (fun v:ℝ=>Mv v p q):=fun p q=>by
  have hc:Continuous (fun v:ℝ=>eC ((θ+v/Y)*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ))):=by unfold eC;fun_prop
  exact hc.measurable
 exact qe4 b hY_pos (by positivity) h2 (by positivity) hl
  K Mv f h6 (fun _ _ _=>qc4 _) z h8 h9
lemma qe0 {a b h:ℕ} {Y:ℝ} (hh:1<=h) (hY:0< Y)
   (hb:Y<=(a:ℝ)) (h3:a.Coprime h) (k0 Kmax:ℕ) :
   ((q9 1 Kmax).filter (fun l0:ℕ=>(h:ℤ) ∣ ((b*k0:ℤ)-(a*l0:ℤ))/\
    |((b*k0:ℤ)-(a*l0:ℤ):ℝ)|<=5*(h:ℝ)*Y)).card<=11:=by
 have k1:1<=a:=by
   have : (0:ℝ)<(a:ℝ):=y6 hY hb;exact_mod_cast this
 let S:=(q9 1 Kmax).filter (fun l0:ℕ=>(h:ℤ) ∣ ((b*k0:ℤ)-(a*l0:ℤ))/\
   |((b*k0:ℤ)-(a*l0:ℤ):ℝ)|<=5*(h:ℝ)*Y)
 by_cases hq:S.Nonempty
 {
obtain ⟨i,v,l⟩:=Finset.exists_min_image S id hq;have o:=(q4.mp v).2
have hn:ko (fun l0:ℕ=>(l0-i)/h) S:=by{
intro z h1 l2 h2 heq;have hu:=(q4.mp h1).2;have hv:=(q4.mp h2).2;have h9:i<=z:=l z h1;have ha:i<=l2:=l l2 h2
have hd:(h:ℤ) ∣ (a:ℤ)*((z:ℤ)-(i:ℤ)):=by
 have h8:(a:ℤ)*((z:ℤ)-(i:ℤ))=
   ((b*k0:ℤ)-(a*i:ℤ))-((b*k0:ℤ)-(a*z:ℤ)):=by ring
 rw[h8];exact dvd_sub o.1 hu.1
have he:(h:ℤ) ∣ (a:ℤ)*((l2:ℤ)-(i:ℤ)):=by
 have h8:(a:ℤ)*((l2:ℤ)-(i:ℤ))=
   ((b*k0:ℤ)-(a*i:ℤ))-((b*k0:ℤ)-(a*l2:ℤ)):=by ring
 rw[h8];exact dvd_sub o.1 hv.1
have j0:h ∣ z-i:=by
 have h4:qy h a:=h3.symm
 have h6:h ∣ a*(z-i):=by
  have : ((a*(z-i):ℕ):ℤ)=(a:ℤ)*((z:ℤ)-(i:ℤ)):=(by rw[zj,di h9]);exact yz.mp (this ▸ hd)
 exact h4.dvd_of_dvd_mul_left h6
have j1:h ∣ l2-i:=by
 have h4:qy h a:=h3.symm
 have h6:h ∣ a*(l2-i):=by
  have : ((a*(l2-i):ℕ):ℤ)=(a:ℤ)*((l2:ℤ)-(i:ℤ)):=(by rw[zj,di ha]);exact yz.mp (this ▸ he)
 exact h4.dvd_of_dvd_mul_left h6
have hi:(z-i)=h*((z-i)/h):=(vd j0).symm;have hj:(l2-i)=h*((l2-i)/h):=(vd j1).symm;have hm:(z-i)/h=(l2-i)/h:=heq;have hr:z-i=l2-i:=(by rw[hi,hj,hm]);omega}
have hg:tt (fun l0:ℕ=>(l0-i)/h) S (qi 11):=by{
intro l0 ho;have hp:=(q4.mp ho).2;have hz:i<=l0:=l l0 ho;rw[zx,vv]
have hl:(a:ℝ)*((l0-i:ℕ):ℝ)<=10*(h:ℝ)*Y:=by
 have hw:(a:ℝ)*((l0-i:ℕ):ℝ)=(((b*k0:ℤ)-(a*i:ℤ):ℤ):ℝ)-(((b*k0:ℤ)-(a*l0:ℤ):ℤ):ℝ):=(by rw[di hz];push_cast;ring);have j2:=abs_sub (((b*k0:ℤ)-(a*i:ℤ):ℤ):ℝ) (((b*k0:ℤ)-(a*l0:ℤ):ℤ):ℝ);have ja:0<=(a:ℝ)*((l0-i:ℕ):ℝ):=(by positivity);rw[<-hw,vz ja] at j2;have js:|(((b*k0:ℤ)-(a*i:ℤ):ℤ):ℝ)|<=5*(h:ℝ)*Y:=(by simpa using o.2);have jt:|(((b*k0:ℤ)-(a*l0:ℤ):ℤ):ℝ)|<=5*(h:ℝ)*Y:=(by simpa using hp.2);linarith
have hf:((l0-i:ℕ):ℝ)<=10*(h:ℝ):=by
 have ht:Y*((l0-i:ℕ):ℝ)<=(a:ℝ)*((l0-i:ℕ):ℝ):=q7 hb (qf _);nlinarith [hY]
have h7:l0-i<=10*h:=by exact_mod_cast hf
have h5:(l0-i)/h<=10:=by
 calc
  (l0-i)/h<=(10*h)/h:=du h7
  _ = 10:=ii 10 hh
exact Nat.lt_succ_of_le h5}
exact (zy _ hg hn).trans_eq (ky 11)}
 . have hy:S=∅:=yu.mp hq;change S.card<=11;rw[hy,cr];omega
private lemma qh5 {X4 pDiv:ℕ} (h7:1<=X4) (o:1<=pDiv) :(∑ l0∈(q9 1 X4).filter (fun l0=>pDiv ∣ l0),(l0.divisors.card:ℝ)^2)<=(pDiv.divisors.card:ℝ)^2*((X4:ℝ)/(pDiv:ℝ))*(1+q3 (X4:ℝ))^3:=by{
have v:(0:ℝ)<(pDiv:ℝ):=by exact_mod_cast o
let U:ℕ:=X4/pDiv
have hf :(∑ l0∈(q9 1 X4).filter (fun l0=>pDiv ∣ l0),(l0.divisors.card:ℝ)^2)=∑ u∈q9 1 U,((pDiv*u).divisors.card:ℝ)^2:=by{
refine cu (fun l0 _=>l0/pDiv) ?_ ?_ ?_ ?_
. intro l0 h6;have h1:=qk.mp (q4.mp h6).1;have h2:=(q4.mp h6).2;rw[qk];exact ⟨dy (g6 (by omega) h2) o,du h1.2⟩
. intro l1 h1 l2 h2 heq;have hn:=(q4.mp h1).2;have ho:=(q4.mp h2).2;rw[<-vd hn,<-vd ho,heq]
. intro u hu;have hp:=qk.mp hu
  refine ⟨pDiv*u,q4.mpr ⟨qk.mpr ⟨by nlinarith,?_⟩,v6 _ _⟩,
   fd u o⟩
  exact (ye pDiv hp.2).trans (rn X4 pDiv)
. intro l0 h6;rw[vd (q4.mp h6).2]}
rw[hf]
have h3:∀ u:ℕ,1<=u->(pDiv*u).divisors.card<=pDiv.divisors.card*u.divisors.card:=by{
intro u hu
have hj:(pDiv*u).divisors⊆(pDiv.divisors ×ˢ u.divisors).image (fun p=>p.1*p.2):=by{
intro d hd;have h4:=(ww.mp hd).1;let g:=bl d pDiv;have i:g ∣ d:=g5 d pDiv;have l:g ∣ pDiv:=yp d pDiv;have z:0< g:=sf d o;have hg:qy (d/g) (pDiv/g):=oj z
have h5:d/g ∣ u:=by
 have hi:g*(d/g) ∣ g*((pDiv/g)*u):=(by rw[vd i,<-w8,vd l];exact h4);exact hg.dvd_of_dvd_mul_left ((j5 z).mp hi)
rw[vl]
refine ⟨(g,d/g),v9.mpr ⟨ww.mpr ⟨l,by omega⟩,
 ww.mpr ⟨h5,by omega⟩⟩,vd i⟩}
exact (wk hj).trans (Finset.card_image_le.trans_eq (fo _ _))}
have h8:0<=q3 (X4:ℝ):=w7 (by exact_mod_cast h7)
by_cases he:U=0
. rw[he];simp
  exact qs (qs (z4 _) (yx (qf _) v.le))
    (gj (by linarith) 3)
. have hU1:1<=U:=cf.mpr he
  have h0:(U:ℝ)<=(X4:ℝ)/(pDiv:ℝ):=by rw[wd v];exact_mod_cast fq X4 pDiv
  have h9:q3 (U:ℝ)<=q3 (X4:ℝ):=
    we (by exact_mod_cast hU1) (by exact_mod_cast fp X4 pDiv)
  have ha:0<=q3 (U:ℝ):=w7 (by exact_mod_cast hU1)
  calc
    ∑ u∈q9 1 U,((pDiv*u).divisors.card:ℝ)^2
      <= ∑ u∈q9 1 U,(pDiv.divisors.card:ℝ)^2*(u.divisors.card:ℝ)^2:=by{
refine qc fun u hu=>?_;have h1:((pDiv*u).divisors.card:ℝ)<=(pDiv.divisors.card:ℝ)*(u.divisors.card:ℝ):=(by exact_mod_cast h3 u (qk.mp hu).1);rw[<-b6];exact qp (qf _) h1 2}
    _ = (pDiv.divisors.card:ℝ)^2*∑ u∈q9 1 U,(u.divisors.card:ℝ)^2:=(qd _ _ _).symm
    _ <=(pDiv.divisors.card:ℝ)^2*((U:ℝ)*(1+q3 (U:ℝ))^3):=q5 (qf4 hU1) (z4 _)
    _ <=(pDiv.divisors.card:ℝ)^2*(((X4:ℝ)/(pDiv:ℝ))*(1+q3 (X4:ℝ))^3):=q5
        (ql h0 (qp (by linarith) (by linarith) 3)
         (gj (by linarith) 3) (yx (qf _) v.le))
        (z4 _)
    _ = _:=by ring}
lemma qaz {a b h M N pDiv:ℕ} {Y:ℝ}
  (hh:1<=h) (hM:1<=M) (hN:1<=N) (hY:0< Y)
  (j1:Y<=(a:ℝ)) (ja:Y<=(b:ℝ)) (hu:a.Coprime h) (hv:b.Coprime h)
  (hg:1<=pDiv) :
  (∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),if pDiv ∣ r*s/\(h:ℤ) ∣ ((b*m*n:ℤ)-(a*r*s:ℤ))/\
       |((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)|<=5*(h:ℝ)*Y then (1:ℝ) else 0)<=
   22*((pDiv.divisors.card:ℝ)*(4*(M*N:ℝ))/vq (pDiv:ℝ))*(1+q3 ((4*(M*N):ℕ):ℝ))^3:=by
 let X4:ℕ:=4*(M*N);have h5:1<=X4:=by exact yf (by omega) (yf hM hN)
 have ha:(0:ℝ)<(M*N:ℝ):=by positivity
 have l:(0:ℝ)<(pDiv:ℝ):=by exact_mod_cast hg
 have o:∀ k0∈q9 1 X4,(((q8 M (2*M) ×ˢ q8 N (2*N)).filter (fun mn=>mn.1*mn.2=k0)).card:ℝ)<=(k0.divisors.card:ℝ):=fun k0 hk0=>by{
have hd:k0≠0:=by have:=(qk.mp hk0).1;omega
have ji:ko Prod.fst
  (((q8 M (2*M) ×ˢ q8 N (2*N)).filter (fun mn=>mn.1*mn.2=k0)):Set (ℕ × ℕ)):=by
 intro x hx y hy heq;have ho:=q4.mp hx;have uv:=q4.mp hy;have hi:0< x.1:=(by have:=(qr.mp (v9.mp ho.1).1).1;omega);exact yk heq (yc hi (ho.2.trans (heq ▸ uv.2.symm)))
have j0:tt Prod.fst
  (((q8 M (2*M) ×ˢ q8 N (2*N)).filter (fun mn=>mn.1*mn.2=k0)):Set (ℕ × ℕ))
  (k0.divisors:Set ℕ):=by
 intro x hx;have ho:=(q4.mp hx).2;exact zx.mpr (ww.mpr ⟨⟨x.2,ho.symm⟩,hd⟩)
exact_mod_cast zy _ j0 ji}
 let cond (k0 l0:ℕ):Prop:=(h:ℤ) ∣ ((b*k0:ℤ)-(a*l0:ℤ))/\|((b*k0:ℤ)-(a*l0:ℤ):ℝ)|<=5*(h:ℝ)*Y
 have hl :(∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),if pDiv ∣ r*s/\(h:ℤ) ∣ ((b*m*n:ℤ)-(a*r*s:ℤ))/\
        |((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)|<=5*(h:ℝ)*Y then (1:ℝ) else 0)<=
   ∑ k0∈q9 1 X4,∑ l0∈q9 1 X4,if pDiv ∣ l0/\cond k0 l0 then (k0.divisors.card:ℝ)*(l0.divisors.card:ℝ) else 0:=by
  have h3:∀ m∈q8 M (2*M),∀ n∈q8 N (2*N),m*n∈q9 1 X4:=by
   intro m hm n hn;have va:=qr.mp hm;have vc:=qr.mp hn;rw[qk];dsimp[X4];constructor <;> nlinarith
  have kd :(∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),if pDiv ∣ r*s/\(h:ℤ) ∣ ((b*m*n:ℤ)-(a*r*s:ℤ))/\
          |((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)|<=5*(h:ℝ)*Y then (1:ℝ) else 0)=
    ∑ k0∈q9 1 X4,∑ l0∈q9 1 X4,if pDiv ∣ l0/\cond k0 l0 then (((q8 M (2*M) ×ˢ q8 N (2*N)).filter (fun mn=>mn.1*mn.2=k0)).card:ℝ)*(((q8 M (2*M) ×ˢ q8 N (2*N)).filter (fun rs=>rs.1*rs.2=l0)).card:ℝ)
      else 0:=by
   have h6:∀ k0 l0:ℕ,(if pDiv ∣ l0/\cond k0 l0 then (((q8 M (2*M) ×ˢ q8 N (2*N)).filter (fun mn=>mn.1*mn.2=k0)).card:ℝ)*(((q8 M (2*M) ×ˢ q8 N (2*N)).filter (fun rs=>rs.1*rs.2=l0)).card:ℝ) else 0)=∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),if m*n=k0/\r*s=l0/\pDiv ∣ l0/\cond k0 l0 then (1:ℝ) else 0:=by{
intro k0 l0
by_cases hc:pDiv ∣ l0/\cond k0 l0
. rw[v8 hc]
  have h1:(((q8 M (2*M) ×ˢ q8 N (2*N)).filter (fun mn=>mn.1*mn.2=k0)).card:ℝ)=∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),if m*n=k0 then (1:ℝ) else 0:=(by rw[cd,f9,y4];simp);have h2:(((q8 M (2*M) ×ˢ q8 N (2*N)).filter (fun rs=>rs.1*rs.2=l0)).card:ℝ)=∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),if r*s=l0 then (1:ℝ) else 0:=(by rw[cd,f9,y4];simp);rw[h1,h2,vj];refine q6 rfl fun m _=>?_;rw[vj];refine q6 rfl fun n _=>?_;rw[qd];refine q6 rfl fun r _=>?_;rw[qd];refine q6 rfl fun s _=>?_
  by_cases hm:m*n=k0 <;> by_cases hr:r*s=l0 <;> simp[hm,hr,hc]
. rw[qu hc];symm
  refine qx fun m _=>qx fun n _=>
   qx fun r _=>qx fun s _=>by simp[hc]}
   simp_rw[h6]
   have jt:∀ (F:ℕ->ℕ->ℕ->ℕ->ℕ->ℕ->ℝ),(∑ k0∈q9 1 X4,∑ l0∈q9 1 X4,∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),F k0 l0 m n r s)=∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),∑ k0∈q9 1 X4,∑ l0∈q9 1 X4,F k0 l0 m n r s:=fun F=>by{
have h1:∀ k0,(∑ l0∈q9 1 X4,∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),F k0 l0 m n r s)=∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),∑ l0∈q9 1 X4,F k0 l0 m n r s:=fun k0=>by
  rw[qo];refine q6 rfl fun m _=>?_;rw[qo];refine q6 rfl fun n _=>?_;rw[qo];refine q6 rfl fun r _=>qo
simp_rw[h1];rw[qo];refine q6 rfl fun m _=>?_;rw[qo];refine q6 rfl fun n _=>?_;rw[qo];refine q6 rfl fun r _=>qo}
   rw[jt];refine q6 rfl fun m hm=>q6 rfl fun n hn=>q6 rfl fun r hr=>q6 rfl fun s hs=>?_
   rw[yo (m*n)
    (fun k0 _ hne=>qx fun l0 _=>by simp[Ne.symm hne])
    (fun hnot=>False.elim (hnot (h3 m hm n hn)))]
   rw[yo (r*s)
    (fun l0 _ hne=>by simp[Ne.symm hne])
    (fun hnot=>False.elim (hnot (h3 r hr s hs)))]
   dsimp[cond];simp only[bg,w8]
  rw[kd];refine qc fun k0 hk0=>qc fun l0 hl0=>?_
  split_ifs
  . exact ql (o k0 hk0) (o l0 hl0) (qf _) (qf _)
  . exact zo
 have h9:(∑ k0∈q9 1 X4,(k0.divisors.card:ℝ)^2)<=(X4:ℝ)*(1+q3 (X4:ℝ))^3:=qf4 h5;have h7:(∑ l0∈(q9 1 X4).filter (fun l0=>pDiv ∣ l0),(l0.divisors.card:ℝ)^2)<=(pDiv.divisors.card:ℝ)^2*((X4:ℝ)/(pDiv:ℝ))*(1+q3 (X4:ℝ))^3:=qh5 h5 hg
 have up:(1:ℝ)<=(pDiv.divisors.card:ℝ):=by
  exact_mod_cast fz.mpr ⟨1,er.mpr (by omega)⟩
 have js:0<=q3 (X4:ℝ):=w7 (by exact_mod_cast h5)
 have h8:(X4:ℝ)=4*(M*N:ℝ):=by dsimp[X4];push_cast;ring
 have h4 :(∑ k0∈q9 1 X4,∑ l0∈q9 1 X4,if pDiv ∣ l0/\cond k0 l0 then (k0.divisors.card:ℝ)*(l0.divisors.card:ℝ) else 0)<=(11*(pDiv.divisors.card:ℝ)/(2*vq (pDiv:ℝ)))*(∑ k0∈q9 1 X4,(k0.divisors.card:ℝ)^2)+(11*vq (pDiv:ℝ)/(2*(pDiv.divisors.card:ℝ)))*(∑ l0∈(q9 1 X4).filter (fun l0=>pDiv ∣ l0),(l0.divisors.card:ℝ)^2):=by{
let i:ℝ:=vq (pDiv:ℝ)/(pDiv.divisors.card:ℝ);have v:0< i:=nb (au.mpr l) (by linarith)
have u2:∀ k0 l0:ℕ,(if pDiv ∣ l0/\cond k0 l0 then (k0.divisors.card:ℝ)*(l0.divisors.card:ℝ) else 0)<=(if cond k0 l0 then (k0.divisors.card:ℝ)^2/(2*i) else 0)+(if pDiv ∣ l0/\cond k0 l0 then i*(l0.divisors.card:ℝ)^2/2 else 0):=fun k0 l0=>by
 by_cases h1:pDiv ∣ l0/\cond k0 l0
 . rw[v8 h1,v8 h1.2,v8 h1];have v1:((k0.divisors.card:ℝ)^2/(2*i)+i*(l0.divisors.card:ℝ)^2/2) - (k0.divisors.card:ℝ)*(l0.divisors.card:ℝ)=((k0.divisors.card:ℝ)-i*(l0.divisors.card:ℝ))^2/(2*i):=(by field_simp [v.ne'];ring);have hf:0<=((k0.divisors.card:ℝ)-i*(l0.divisors.card:ℝ))^2/(2*i):=(by positivity);linarith
 . rw[qu h1];split_ifs <;> positivity
calc
 _ <=(∑ k0∈q9 1 X4,∑ l0∈q9 1 X4,if cond k0 l0 then (k0.divisors.card:ℝ)^2/(2*i) else 0)+(∑ k0∈q9 1 X4,∑ l0∈q9 1 X4,if pDiv ∣ l0/\cond k0 l0 then i*(l0.divisors.card:ℝ)^2/2 else 0):=by
  rw[<-zc];refine qc fun k0 _=>?_;rw[<-zc];refine qc fun l0 _=>u2 k0 l0
 _ <=_:=by{
refine zb ?_ ?_
. rw[qd];refine qc fun k0 _=>?_;rw[<-wb,qz,w4]
  have hb:(((q9 1 X4).filter (fun l0=>cond k0 l0)).card:ℝ)<=11:=by
   have ht:((q9 1 X4).filter (fun l0=>cond k0 l0)).card<=11:=qe0 (b:=b) hh hY j1 hu k0 X4;exact_mod_cast ht
  have hf:0<=(k0.divisors.card:ℝ)^2/(2*i):=(by positivity);have h1:=q7 hb hf
  have hq:11*((k0.divisors.card:ℝ)^2/(2*i))=11*(pDiv.divisors.card:ℝ)/(2*vq (pDiv:ℝ))*(k0.divisors.card:ℝ)^2:=by
   dsimp[i];field_simp [(au.mpr l).ne',(show (pDiv.divisors.card:ℝ)≠0 by linarith)]
  linarith
. rw[qo,qd]
  have hq:(∑ l0∈q9 1 X4,∑ k0∈q9 1 X4,if pDiv ∣ l0/\cond k0 l0 then i*(l0.divisors.card:ℝ)^2/2 else 0)=∑ l0∈(q9 1 X4).filter (fun l0=>pDiv ∣ l0),∑ k0∈q9 1 X4,if cond k0 l0 then i*(l0.divisors.card:ℝ)^2/2 else 0:=by{
rw[wb];refine q6 rfl fun l0 _=>?_
by_cases hp:pDiv ∣ l0
. rw[v8 hp];refine q6 rfl fun k0 _=>by simp[hp]
. rw[qu hp];exact qx fun k0 _=>by simp[hp]}
  rw[hq];refine qc fun l0 _=>?_;rw[<-wb,qz,w4]
  have k1:∀ k0:ℕ,cond k0 l0<->((h:ℤ) ∣ ((a*l0:ℤ)-(b*k0:ℤ))/\
     |(((a*l0:ℤ)-(b*k0:ℤ):ℤ):ℝ)|<=5*(h:ℝ)*Y):=fun k0=>by
   dsimp[cond];have he:((a*l0:ℤ)-(b*k0:ℤ))=-((b*k0:ℤ)-(a*l0:ℤ)):=(by ring);have j2:|(((a*l0:ℤ)-(b*k0:ℤ):ℤ):ℝ)| = |((b*k0:ℤ)-(a*l0:ℤ):ℝ)|:=(by rw[he,po,mi];push_cast;rfl);rw[he,dvd_neg,<-he,j2]
  have hb:(((q9 1 X4).filter (fun k0=>cond k0 l0)).card:ℝ)<=11:=by{
have hz:(q9 1 X4).filter (fun k0:ℕ=>cond k0 l0)=(q9 1 X4).filter (fun k0:ℕ=>(h:ℤ) ∣ ((a*l0:ℤ)-(b*k0:ℤ))/\
    |((a*l0:ℤ)-(b*k0:ℤ):ℝ)|<=5*(h:ℝ)*Y):=by
 ext k0;simp only[q4,k1];push_cast;rfl
rw[hz];have ht:=qe0 (a:=b) (b:=a) hh hY ja hv l0 X4;exact_mod_cast ht}
  have hf:0<=i*(l0.divisors.card:ℝ)^2/2:=(by positivity);have h1:=q7 hb hf
  have uf:11*(i*(l0.divisors.card:ℝ)^2/2)=11*vq (pDiv:ℝ)/(2*(pDiv.divisors.card:ℝ))*(l0.divisors.card:ℝ)^2:=by
   dsimp[i];field_simp [(show (pDiv.divisors.card:ℝ)≠0 by linarith)]
  linarith}}
 have hw :(11*(pDiv.divisors.card:ℝ)/(2*vq (pDiv:ℝ)))*((X4:ℝ)*(1+q3 (X4:ℝ))^3)+(11*vq (pDiv:ℝ)/(2*(pDiv.divisors.card:ℝ)))*((pDiv.divisors.card:ℝ)^2*((X4:ℝ)/(pDiv:ℝ))*(1+q3 (X4:ℝ))^3)=11*((pDiv.divisors.card:ℝ)*(4*(M*N:ℝ))/vq (pDiv:ℝ))*(1+q3 (X4:ℝ))^3:=by
  have ug:vq (pDiv:ℝ)*vq (pDiv:ℝ)=(pDiv:ℝ):=Real.mul_self_sqrt l.le;rw[<-h8];field_simp [(au.mpr l).ne',l.ne',(show (pDiv.divisors.card:ℝ)≠0 by linarith)]
  nlinarith [ug]
 have z:0<=11*(pDiv.divisors.card:ℝ)/(2*vq (pDiv:ℝ)):=
  yx (qs (by norm_num) (qf _)) (qs (by norm_num) (c6 _))
 have h0:0<=11*vq (pDiv:ℝ)/(2*(pDiv.divisors.card:ℝ)):=
  yx (qs (by norm_num) (c6 _)) (qs (by norm_num) (qf _))
 have jb:=hl.trans (h4.trans (zb (q5 h9 z) (q5 h7 h0)));rw[hw] at jb
 have hf:0<=((pDiv.divisors.card:ℝ)*(4*(M*N:ℝ))/vq (pDiv:ℝ))*(1+q3 (X4:ℝ))^3:=
  qs (yx (qs (qf _) (qs (by norm_num) ha.le))
   (c6 _)) (gj (by linarith) 3)
 linarith
def q06 (leftMode:Bool) (h:ℕ) (lam:ℕ) (v:ℤ × ℤ):ℤ × ℤ:=if leftMode then (v.1,(lam:ℤ)*v.1+(h:ℤ)*v.2)
 else ((h:ℤ)*v.1+(lam:ℤ)*v.2,v.2)
lemma q83 (leftMode:Bool) (h lam:ℕ) (v i:ℤ × ℤ) :q21 (q06 leftMode h lam v) (q06 leftMode h lam i)=(h:ℤ)*q21 v i:=by
 cases leftMode <;> unfold q06 q21 <;> simp <;> ring
lemma qfc (leftMode:Bool) {h u v2:ℕ}
  (hh:1<=h) (hu:2<=u) (_hg:2<=v2) (he:u.Coprime v2)
  (i:if leftMode then u.Coprime h else v2.Coprime h) :
  let c_h:=q0f h u v2;let d_h:=q3v h u v2
  ∃ (lam:ℕ) (g11 g12 g21 g22:ℤ),lam< h/\g11*g22-g12*g21=1/\∀ w:ℤ × ℤ,((u:ℤ)*w.1+(c_h:ℤ)*w.2,(v2:ℤ)*w.1+(d_h:ℤ)*w.2)=q06 leftMode h lam (g11*w.1+g12*w.2,g21*w.1+g22*w.2):=by
 have:NeZero h:=⟨by omega⟩
 have:NeZero u:=⟨by omega⟩
 intro c_h d_h;have h5:u*d_h=h+v2*c_h:=q6m (by omega) he
 have l:(u:ℤ)*(d_h:ℤ)-(v2:ℤ)*(c_h:ℤ)=(h:ℤ):=by
  have : (u:ℤ)*(d_h:ℤ)=(h:ℤ)+(v2:ℤ)*(c_h:ℤ):=by exact_mod_cast h5
  linarith
 cases leftMode with
 | true=>
  simp only[↓reduceIte] at i;let h3:ZMod h:=((ZMod.unitOfCoprime u i)⁻¹:(ZMod h)ˣ);let lam:ℕ:=((v2:ZMod h)*h3).val;have v:lam< h:=ZMod.val_lt _
  have z:((v2:ℤ)-(lam:ℤ)*(u:ℤ):ZMod h)=0:=by
    have h1:(lam:ZMod h)=(v2:ZMod h)*h3:=yl _;push_cast;rw[h1,w8];have hd:h3*(u:ZMod h)=1:=(by dsimp[h3];exact Units.inv_mul (ZMod.unitOfCoprime u i));rw[hd,wh,ks]
  have o:(h:ℤ) ∣ ((v2:ℤ)-(lam:ℤ)*(u:ℤ)):=
    (ze _ h).mp (by simpa using z)
  have h2:(h:ℤ) ∣ ((d_h:ℤ)-(lam:ℤ)*(c_h:ℤ)):=by{
have h6:(h:ℤ) ∣ (u:ℤ)*((d_h:ℤ)-(lam:ℤ)*(c_h:ℤ)):=by
 have heq:(u:ℤ)*((d_h:ℤ)-(lam:ℤ)*(c_h:ℤ))=
   (h:ℤ)+(c_h:ℤ)*((v2:ℤ)-(lam:ℤ)*(u:ℤ)):=by linarith [l]
 rw[heq];exact dvd_add dvd_rfl (yb o _)
have h0:IsCoprime (h:ℤ) (u:ℤ):=km.mpr (by simpa using i.symm)
exact h0.dvd_of_dvd_mul_left h6}
  obtain ⟨g21,h9⟩:=o;obtain ⟨g22,ha⟩:=h2;refine ⟨lam,(u:ℤ),(c_h:ℤ),g21,g22,v,?_,?_⟩
  {
have h1:(h:ℤ)*((u:ℤ)*g22-(c_h:ℤ)*g21)=(h:ℤ)*1:=by{
calc
 (h:ℤ)*((u:ℤ)*g22-(c_h:ℤ)*g21)
   = (u:ℤ)*((h:ℤ)*g22)-(c_h:ℤ)*((h:ℤ)*g21):=by ring
 _ = (u:ℤ)*((d_h:ℤ)-(lam:ℤ)*(c_h:ℤ))-(c_h:ℤ)*((v2:ℤ)-(lam:ℤ)*(u:ℤ)):=by rw[<-h9,<-ha]
 _ = (u:ℤ)*(d_h:ℤ)-(v2:ℤ)*(c_h:ℤ):=by ring
 _ = (h:ℤ)*1:=by linarith [l]}
exact d6 (by exact_mod_cast (by omega:h≠0):(h:ℤ)≠0) h1}
  {
intro w;unfold q06;simp only[↓reduceIte];ext
. rfl
. dsimp only;linear_combination w.1*h9+w.2*ha}
 | false=>
  simp only[Bool.false_eq_true,↓reduceIte] at i;let h4:ZMod h:=((ZMod.unitOfCoprime v2 i)⁻¹:(ZMod h)ˣ);let lam:ℕ:=((u:ZMod h)*h4).val;have v:lam< h:=ZMod.val_lt _
  have z:((u:ℤ)-(lam:ℤ)*(v2:ℤ):ZMod h)=0:=by
    have h1:(lam:ZMod h)=(u:ZMod h)*h4:=yl _;push_cast;rw[h1,w8];have hf:h4*(v2:ZMod h)=1:=(by dsimp[h4];exact Units.inv_mul (ZMod.unitOfCoprime v2 i));rw[hf,wh,ks]
  have o:(h:ℤ) ∣ ((u:ℤ)-(lam:ℤ)*(v2:ℤ)):=
    (ze _ h).mp (by simpa using z)
  have h2:(h:ℤ) ∣ ((c_h:ℤ)-(lam:ℤ)*(d_h:ℤ)):=by{
have h6:(h:ℤ) ∣ (v2:ℤ)*((c_h:ℤ)-(lam:ℤ)*(d_h:ℤ)):=by
 have heq:(v2:ℤ)*((c_h:ℤ)-(lam:ℤ)*(d_h:ℤ))=
   -(h:ℤ)+(d_h:ℤ)*((u:ℤ)-(lam:ℤ)*(v2:ℤ)):=by linarith [l]
 rw[heq];exact dvd_add (dvd_neg.mpr dvd_rfl) (yb o _)
have h0:IsCoprime (h:ℤ) (v2:ℤ):=km.mpr (by simpa using i.symm)
exact h0.dvd_of_dvd_mul_left h6}
  obtain ⟨g11,h7⟩:=o;obtain ⟨g12,h8⟩:=h2;refine ⟨lam,g11,g12,(v2:ℤ),(d_h:ℤ),v,?_,?_⟩
  {
have h1:(h:ℤ)*(g11*(d_h:ℤ)-g12*(v2:ℤ))=(h:ℤ)*1:=by{
calc
 (h:ℤ)*(g11*(d_h:ℤ)-g12*(v2:ℤ))
   = ((h:ℤ)*g11)*(d_h:ℤ)-((h:ℤ)*g12)*(v2:ℤ):=by ring
 _ = ((u:ℤ)-(lam:ℤ)*(v2:ℤ))*(d_h:ℤ)-((c_h:ℤ)-(lam:ℤ)*(d_h:ℤ))*(v2:ℤ):=by rw[<-h7,<-h8]
 _ = (u:ℤ)*(d_h:ℤ)-(v2:ℤ)*(c_h:ℤ):=by ring
 _ = (h:ℤ)*1:=by linarith [l]}
exact d6 (by exact_mod_cast (by omega:h≠0):(h:ℤ)≠0) h1}
  {
intro w;unfold q06;simp only[Bool.false_eq_true,↓reduceIte];ext
. dsimp only;linear_combination w.1*h7+w.2*h8
. rfl}
lemma q93 {i l o v:ℤ} (hdet:i*v-l*o=1)
   (w:ℤ × ℤ) :
   qy (i*w.1+l*w.2).natAbs (o*w.1+v*w.2).natAbs<->qy w.1.natAbs w.2.natAbs:=by
 have h1:∀ a b c d:ℤ,a*d-b*c=1->∀ x y:ℤ,qy x.natAbs y.natAbs->qy (a*x+b*y).natAbs (c*x+d*y).natAbs:=by{
intro a b c d hd x y h8;rw[ci];apply sy.mp;let g:=bl (a*x+b*y).natAbs (c*x+d*y).natAbs;have h3:(g:ℤ) ∣ a*x+b*y:=f7.mp (yz.mpr (g5 _ _));have h4:(g:ℤ) ∣ c*x+d*y:=f7.mp (yz.mpr (yp _ _))
have h6:(g:ℤ) ∣ x:=by
 have : x=d*(a*x+b*y)-b*(c*x+d*y):=(by linear_combination -x*hd);rw[this];exact dvd_sub (yb h3 d) (yb h4 b)
have h7:(g:ℤ) ∣ y:=by
 have : y=a*(c*x+d*y)-c*(a*x+b*y):=(by linear_combination -y*hd);rw[this];exact dvd_sub (yb h4 a) (yb h3 c)
have z:g ∣ x.natAbs:=yz.mp (f7.mpr h6);have h0:g ∣ y.natAbs:=yz.mp (f7.mpr h7);exact (bo z h0).trans (by rw[h8.gcd_eq_one])}
 constructor
 {
intro h2
have h5:=h1 v (-l) (-o) i (by linarith) (i*w.1+l*w.2) (o*w.1+v*w.2) h2
have hx:v*(i*w.1+l*w.2)+-l*(o*w.1+v*w.2)=w.1:=(by linear_combination w.1*hdet);have hy : -o*(i*w.1+l*w.2)+i*(o*w.1+v*w.2)=w.2:=(by linear_combination w.2*hdet);rwa[hx,hy] at h5}
 . exact h1 i l o v hdet w.1 w.2
lemma qjh {PhysState BaseV:Type*}
  [Fintype PhysState] [DecidableEq PhysState] [Fintype BaseV] [DecidableEq BaseV]
  {μ:PhysState->ℝ} (z:∀ s,0<=μ s)
  (A:PhysState->PhysState->ℂ) (h8:qoo A=A)
  (projV:PhysState->BaseV) (GoodV:Finset BaseV)
  (cV:BaseV->ℂ) (he:∀ v,v ∉ GoodV->cV v=0)
  {sup_f D Y deg:ℝ} (h5:0<=sup_f) (hD:0< D) (hY:0< Y) (hdeg_nn:0<=deg)
  (hcV_le:∀ v∈GoodV,‖cV v‖<=sup_f)
  (R_pow:ℕ)
  (adj:BaseV->Finset BaseV)
  (hadj_symm:∀ v v',v'∈adj v<->v∈adj v')
  (hadj_card:∀ v∈GoodV,((adj v∩GoodV).card:ℝ)<=deg)
  (hzero_path:∀ v∈GoodV,∀ v'∈GoodV,v' ∉ adj v->q2c μ (q1l μ A (2^R_pow) (fun s=>if projV s=v then 1 else 0)) (q1l μ A (2^R_pow) (fun s=>if projV s=v' then 1 else 0))=0) :
  let R:ℕ:=2^R_pow;let f:PhysState->ℂ:=fun s=>cV (projV s);let T_R:ℝ:=∑ v∈GoodV,q1k μ (q1l μ A R (fun s=>if projV s=v then 1 else 0))
  ‖q2c μ f (q0k μ A f)‖<=(deg/(D*Y))^(1/(2*(R:ℝ)))*(q26 μ f)^((2:ℝ)-1/(R:ℝ))*(D*Y*sup_f^2*T_R)^(1/(2*(R:ℝ))):=by
 intro R f T_R;have h6:(0:ℝ)<(R:ℝ):=by exact_mod_cast (ru R_pow)
 have hg:(0:ℝ)<2*(R:ℝ):=by positivity
 have l:0< D*Y:=b9 hD hY;let u (v:BaseV):PhysState->ℂ:=fun s=>if projV s=v then 1 else 0
 have h7:f=fun s=>∑ v∈GoodV,cV v*u v s:=by{
funext s
by_cases hm:projV s∈GoodV
. rw[yo (projV s)
   (fun v _ hne=>by simp[u,Ne.symm hne])
   (fun hnot=>False.elim (hnot hm))]
  simp[f,u]
. rw[qx fun v hv=>by
   have hne:projV s≠v:=fun heq=>hm (heq ▸ hv)
   simp[u,hne]]
  exact he (projV s) hm}
 have h2:∀ k:ℕ,q1l μ A k f=fun s=>∑ v∈GoodV,cV v*q1l μ A k (u v) s:=by{
intro k
induction k with
| zero=>simpa[q1l] using h7
| succ k ih=>
  funext s
  simp only[q1l,ih,q0k];simp_rw[qd,vj];rw[qo];refine q6 rfl fun v _=>?_;refine q6 rfl fun t _=>by ring}
 let x (v:BaseV):ℝ:=q26 μ (q1l μ A R (u v));have hf:∀ v,x v^2=q1k μ (q1l μ A R (u v)):=fun v=>qat z _
 have i:q1k μ (q1l μ A R f)<=deg*sup_f^2*T_R:=by{
have o:(q1k μ (q1l μ A R f):ℂ)=∑ v∈GoodV,∑ v'∈GoodV,starRingEnd ℂ (cV v)*cV v'*q2c μ (q1l μ A R (u v)) (q1l μ A R (u v')):=by{
have h1:(q1k μ (q1l μ A R f):ℂ)=q2c μ (q1l μ A R f) (q1l μ A R f):=(q7k μ _).symm;rw[h1,h2 R];unfold q2c
have hp:∀ s:PhysState,(μ s:ℂ)*starRingEnd ℂ (∑ v∈GoodV,cV v*q1l μ A R (u v) s)*(∑ v'∈GoodV,cV v'*q1l μ A R (u v') s)=∑ v∈GoodV,∑ v'∈GoodV,starRingEnd ℂ (cV v)*cV v'*((μ s:ℂ)*starRingEnd ℂ (q1l μ A R (u v) s)*q1l μ A R (u v') s):=by
 intro s;rw[map_sum,qd (a:=(μ s:ℂ)),vj];refine q6 rfl fun v _=>?_;rw[qd];refine q6 rfl fun v' _=>?_;rw[dd];ring
simp_rw[hp];rw[qo];refine q6 rfl fun v _=>?_;rw[qo];refine q6 rfl fun v' _=>by rw[<-qd]}
have h1:q1k μ (q1l μ A R f)=‖(q1k μ (q1l μ A R f):ℂ)‖:=by rw[ve,vb,vz (q3z z _)]
rw[h1,o]
calc
  ‖∑ v∈GoodV,∑ v'∈GoodV,starRingEnd ℂ (cV v)*cV v'*q2c μ (q1l μ A R (u v)) (q1l μ A R (u v'))‖
   <= ∑ v∈GoodV,∑ v'∈GoodV,if v'∈adj v then sup_f^2*((x v^2+x v'^2)/2) else 0:=by{
refine ((zh _ _).trans (qc fun v hv=>zh _ _)).trans
  (qc fun v hv=>qc fun v' hv'=>?_)
by_cases h9:v'∈adj v
. rw[v8 h9,vn,vn,RCLike.norm_conj]
  have hn:=q7z z (q1l μ A R (u v)) (q1l μ A R (u v'));have hl:‖cV v‖*‖cV v'‖<=sup_f^2:=(by rw[sq];exact ql (hcV_le v hv) (hcV_le v' hv') (v7 _) h5);have ha:x v*x v'<=(x v^2+x v'^2)/2:=(by nlinarith [z4 (x v-x v')])
  exact (ql hl hn (v7 _) (z4 _)).trans
   (q5 ha (z4 _))
. rw[qu h9,hzero_path v hv v' hv' h9,zk,gr]}
  _ = sup_f^2*(∑ v∈GoodV,((adj v∩GoodV).card:ℝ)*x v^2):=by{
trans (sup_f^2*((∑ v∈GoodV,∑ v'∈GoodV,if v'∈adj v then x v^2/2 else 0)+(∑ v∈GoodV,∑ v'∈GoodV,if v'∈adj v then x v'^2/2 else 0)))
. rw[sb,qd,qd,<-zc];refine q6 rfl fun v _=>?_;rw[qd,qd,<-zc];refine q6 rfl fun v' _=>?_
  by_cases h:v'∈adj v <;> simp[h] ; ring
. congr 1
  have h3 :(∑ v∈GoodV,∑ v'∈GoodV,if v'∈adj v then x v'^2/2 else 0)=∑ v∈GoodV,∑ v'∈GoodV,if v'∈adj v then x v^2/2 else 0:=by
   rw[qo];refine q6 rfl fun v _=>q6 rfl fun v' _=>?_;simp only[hadj_symm v' v]
  rw[h3,<-two_mul,qd];refine q6 rfl fun v _=>?_;rw[<-wb,qz,w4];have hb:GoodV.filter (fun v'=>v'∈adj v)=adj v∩GoodV:=(by ext v';simp[and_comm]);rw[hb];ring}
  _ <=sup_f^2*(∑ v∈GoodV,deg*x v^2):=q5 (qc fun v hv=>q7 (hadj_card v hv) (z4 _)) (z4 _)
  _ = deg*sup_f^2*T_R:=by rw[<-qd];dsimp[T_R];simp_rw[hf];ring}
 have h4:=qjk z A h8 f R_pow;have hi:0<=T_R:=qw fun _ _=>q3z z _
 have h0:(q26 μ (q1l μ A R f))^(1/(R:ℝ))<=(deg/(D*Y))^(1/(2*(R:ℝ)))*(D*Y*sup_f^2*T_R)^(1/(2*(R:ℝ))):=by{
have hd:(q26 μ (q1l μ A R f))^(1/(R:ℝ))=(q1k μ (q1l μ A R f))^(1/(2*(R:ℝ))):=by
  unfold q26;rw[ux,<-z3 (q3z z _)];congr 1;field_simp [h6.ne']
rw[hd]
calc
  (q1k μ (q1l μ A R f))^(1/(2*(R:ℝ)))
    <= (deg*sup_f^2*T_R)^(1/(2*(R:ℝ))):=
      z2 (q3z z _) i (by positivity)
  _ = ((deg/(D*Y))*(D*Y*sup_f^2*T_R))^(1/(2*(R:ℝ))):=by congr 1;field_simp [l.ne']
  _ = (deg/(D*Y))^(1/(2*(R:ℝ)))*(D*Y*sup_f^2*T_R)^(1/(2*(R:ℝ))):=
      Real.mul_rpow (yx hdeg_nn l.le) (by positivity)}
 calc
  ‖q2c μ f (q0k μ A f)‖
     <= (q26 μ f)^((2:ℝ)-1/(R:ℝ))*(q26 μ (q1l μ A R f))^(1/(R:ℝ)):=h4
  _ <=(q26 μ f)^((2:ℝ)-1/(R:ℝ))*((deg/(D*Y))^(1/(2*(R:ℝ)))*(D*Y*sup_f^2*T_R)^(1/(2*(R:ℝ)))):=q5 h0 (vg (q2q _ _) _)
  _ = _:=by ring
def q4k {k:ℕ} (J:Finset ℕ) (hcard:(q0i J k).card=k) (i:Fin k):ℕ:=
 ((q0i J k).sort (·<=·))[i.1]'(by rw[Finset.length_sort,hcard];exact i.2)
lemma q4v {k:ℕ} (J:Finset ℕ) (hcard:(q0i J k).card=k) (i:Fin k) :q4k J hcard i∈q0i J k:=(lm (·<=·)).mp (List.getElem_mem _)
lemma qcm {k:ℕ} (J:Finset ℕ) (i:(q0i J k).card=k) :StrictMono (q4k J i):=by{
intro a b l
have o:=(ku.mp (Finset.pairwise_sort (q0i J k) (·<=·)))
 a.1 b.1 (by rw[Finset.length_sort,i];exact a.2) (by rw[Finset.length_sort,i];exact b.2) l
have v:=(ku.mp (Finset.sort_nodup (q0i J k) (·<=·)))
 a.1 b.1 (by rw[Finset.length_sort,i];exact a.2) (by rw[Finset.length_sort,i];exact b.2) l
exact ki o v}
lemma qpk {k:ℕ} {J:Finset ℕ} (hJcard:J.card=3*k)
  (hcard:(q0i J k).card=k) {a b:Fin k} (hab:a< b) :
  q4k J hcard a+3<=q4k J hcard b:=
 qnm hJcard (q4v J hcard a) (q4v J hcard b)
  (qcm J hcard hab)
def q3s {x h k:ℕ} (hx:1<=x) (J:Finset ℕ) (hcard:(q0i J k).card=k)
  (hVpos:∀ j∈q0i J k,0< ∑ p∈q02 x h j,(1/(p:ℝ))) :
  PrimePoolData k where
 pool i:=q02 x h (q4k J hcard i)
 prime_mem i _ hp:=q1z hp
 disjoint_pools i1 i2 hne:=q3c hx fun h=>hne ((qcm J hcard).injective h)
 V i:=∑ p∈q02 x h (q4k J hcard i),(1/(p:ℝ))
 V_pos i:=hVpos _ (q4v J hcard i)
 V_mass_le_one i:=by{
have hVp:0< ∑ p∈q02 x h (q4k J hcard i),(1/(p:ℝ)):=hVpos _ (q4v J hcard i)
have hle:(∑ p∈q02 x h (q4k J hcard i),(1:ℝ)/((∑ q∈q02 x h (q4k J hcard i),(1/(q:ℝ)))*((p:ℝ)+1)))<=(1/(∑ q∈q02 x h (q4k J hcard i),(1/(q:ℝ))))*∑ p∈q02 x h (q4k J hcard i),(1/(p:ℝ)):=by
 rw[qd];refine qc fun p hp=>?_;have hp_pos:(0:ℝ)<(p:ℝ):=wc.mpr (q1z hp).pos;rw[one_div_mul_one_div];exact gh (by positivity) (by nlinarith)
exact hle.trans_eq (by field_simp [hVp.ne'])}
lemma q8r {x h k:ℕ} (hx:1<=x) (J:Finset ℕ)
  (l:(q0i J k).card=k)
  (v:∀ j∈q0i J k,0< ∑ p∈q02 x h j,(1/(p:ℝ))) :
  (∏ i:Fin k,(q3s hx J l v).V i)=q27 x h k J:=by
 unfold q3s q27;refine p7 (fun (i:Fin k) _=>q4k J l i) ?_ ?_ ?_ ?_
 . intro i _;exact q4v J l i
 . intro i1 _ i2 _ heq;exact (qcm J l).injective heq
 . intro j hj;have h1:j∈(q0i J k).sort (·<=·):=(lm (·<=·)).mpr hj;obtain ⟨h0,o,rfl⟩:=List.getElem_of_mem h1;have z:h0< k:=(by rw[Finset.length_sort,l] at o;exact o);exact ⟨⟨h0,z⟩,qe _,rfl⟩
 . intro _ _;rfl
private lemma q17 {v:Type*} [DecidableEq v] {p:ℕ} (z:vm p)
  (s:Finset v) (f:v->ℕ) (l:p ∣ ∏ i∈s,f i) :
  ∃ i∈s,p ∣ f i:=by
 induction s using z5 with
 | empty=>simp at l;exact cy l z.ne_one
 | @insert a s ha ih=>
  rw[zm ha] at l
  rcases z.dvd_mul.mp l with h1 | h2
  . exact ⟨a,vo a s,h1⟩
  . obtain ⟨i,hi,o⟩:=ih h2;exact ⟨i,qv hi,o⟩
lemma qed {x h:ℕ} (L:List ℕ) :q15 x h L=(Fintype.piFinset fun i:Fin L.length=>q02 x h (L.get i)).image
      (fun tup=>∏ i:Fin L.length,tup i):=by
 induction L with
 | nil=>
  ext a;simp only[q15,zl,vl,bc];constructor
  . rintro rfl;exact ⟨fun i=>Fin.elim0 i,fun i=>Fin.elim0 i,by simp⟩
  . rintro ⟨_,_,rfl⟩;simp
 | cons j rest ih=>
  ext a;simp only[q15,vl,v9,bc];constructor
  {
rintro ⟨⟨p,b⟩,⟨hp,hb⟩,rfl⟩;rw[ih,vl] at hb;obtain ⟨t,l,rfl⟩:=hb;rw[bc] at l;refine ⟨Fin.cons p t,fun i=>?_,?_⟩
. refine Fin.cases ?_ (fun i'=>?_) i
  . simpa using hp
  . simpa using l i'
. dsimp only;simp only[List.length_cons,ri];rfl}
  {
rintro ⟨tup,htup,rfl⟩
refine ⟨(tup 0,∏ i:Fin rest.length,tup i.succ),⟨by simpa using htup 0,?_⟩,?_⟩
. rw[ih,vl];exact ⟨fun i=>tup i.succ,bc.mpr fun i=>by simpa using htup i.succ,rfl⟩
. dsimp only;simp only[List.length_cons,ri]}
lemma q8a {k:ℕ} (P:PrimePoolData k) :Function.Injective (fun tup:(i:Fin k)->q01 P i=>∏ i:Fin k,(tup i).1):=by{
intro t1 o heq;dsimp only at heq
funext i
apply y3;have z:vm (t1 i).1:=P.prime_mem i _ (t1 i).2;have v:(t1 i).1 ∣ ∏ j:Fin k,(o j).1:=by rw[<-heq];exact vr _ (qe i)
obtain ⟨j,_,hj⟩:=q17 z qa (fun j=>(o j).1) v;have h2:vm (o j).1:=P.prime_mem j _ (o j).2;have l:(t1 i).1=(o j).1:=(zz z h2).mp hj
have h1:i=j:=by
 by_contra hne;exact wr.mp (P.disjoint_pools i j hne) (t1 i).2 (l ▸ (o j).2)
subst h1;exact l}
lemma q8g {x h k:ℕ} (hx:1<=x) (J:Finset ℕ)
   (o:(q0i J k).card=k)
   (v:∀ j∈q0i J k,0< ∑ p∈q02 x h j,(1/(p:ℝ))) :
   let P:=q3s hx J o v
   jx x h k J=(qa:Finset ((i:Fin k)->q01 P i)).image (fun tup=>∏ i:Fin k,(tup i).1):=by
 intro P;unfold jx;rw[qed];set Ls:=(q0i J k).sort (·<=·);have l:Ls.length=k:=by rw[Finset.length_sort,o]
 ext a;simp only[vl,bc,qe,bg];constructor
 {
rintro ⟨t,ht,rfl⟩
refine ⟨fun i=>⟨t ⟨i.1,l.symm ▸ i.2⟩,by simpa[P,q3s,q4k,Ls] using ht ⟨i.1,l.symm ▸ i.2⟩⟩,?_⟩
symm
refine p7 (fun (i:Fin Ls.length) _=>(⟨i.1,l ▸ i.2⟩:Fin k))
 (fun _ _=>qe _) ?_ ?_ (fun _ _=>rfl)
. intro z _ i2 _ h;exact y7 (by simpa using qt Fin.val h)
. intro i _;exact ⟨⟨i.1,l.symm ▸ i.2⟩,qe _,y7 rfl⟩}
 {
rintro ⟨t,rfl⟩
refine ⟨fun i=>(t ⟨i.1,l ▸ i.2⟩).1,fun i=>by simpa[P,q3s,q4k,Ls] using (t ⟨i.1,l ▸ i.2⟩).2,?_⟩
refine p7 (fun (i:Fin Ls.length) _=>(⟨i.1,l ▸ i.2⟩:Fin k))
 (fun _ _=>qe _) ?_ ?_ (fun _ _=>rfl)
. intro z _ i2 _ h;exact y7 (by simpa using qt Fin.val h)
. intro i _;exact ⟨⟨i.1,l.symm ▸ i.2⟩,qe _,y7 rfl⟩}
def q32 (vt:ℤ × ℤ):ℤ × ℤ:=(-Int.gcdB vt.1 vt.2,Int.gcdA vt.1 vt.2)
lemma q53 {o:ℤ × ℤ} (l:Int.gcd o.1 o.2=1) :q21 o (q32 o)=1:=by
 unfold q21 q32;have i:=Int.gcd_eq_gcd_ab o.1 o.2;rw[l] at i;push_cast at i;linarith
def qb6 (leftMode:Bool) (h lam:ℕ) (vt:ℤ × ℤ):ℝ:=Int.fract (((q06 leftMode h lam (q32 vt)).1:ℝ)/((q06 leftMode h lam vt).1:ℝ))
lemma qdm (leftMode:Bool) (h lam:ℕ) {l i:ℤ × ℤ}
  (v:Int.gcd l.1 l.2=1) (hdet:q21 l i=1)
  (hg:(q06 leftMode h lam l).1≠0) :
  qb6 leftMode h lam l=Int.fract (((q06 leftMode h lam i).1:ℝ)/((q06 leftMode h lam l).1:ℝ)):=by
 have h6:q21 l (q32 l)=1:=q53 v;have o:l.1*(i.2-(q32 l).2)=l.2*(i.1-(q32 l).1):=by unfold q21 at hdet h6;linarith
 have h5:IsCoprime l.1 l.2:=oa.mpr v
 have h7:∃ m:ℤ,i.1-(q32 l).1=m*l.1/\i.2-(q32 l).2=m*l.2:=by{
by_cases h3:l.1=0
. have h4:l.2 ∣ i.2-(q32 l).2:=by
   have h1:|l.2| = 1:=by
    have hf:l.2.natAbs=1:=(by simpa[h3] using v);rw[<-lb,hf];rfl
   rcases abs_cases l.2 with ⟨h2,_⟩ | ⟨h2,_⟩
   . rw[show l.2=1 by omega];exact one_dvd _
   . rw[show l.2=-1 by omega];exact neg_dvd.mpr (one_dvd _)
  obtain ⟨m,hm⟩:=h4
  have hb:i.1-(q32 l).1=0:=by{
have h8:l.2≠0:=fun h0=>by simp[h3,h0] at v
rw[h3,zn] at o;exact (ly.mp o.symm).resolve_left h8}
  exact ⟨m,by rw[h3,zk,hb],by linarith⟩
. obtain ⟨m,hm⟩:=h5.dvd_of_dvd_mul_left ⟨i.2-(q32 l).2,o.symm⟩
  refine ⟨m,by linarith,?_⟩
  apply d6 h3
  calc
   l.1*(i.2-(q32 l).2)=l.2*(i.1-(q32 l).1):=o
   _ = l.2*(l.1*m):=by rw[hm]
   _ = l.1*(m*l.2):=by ring}
 obtain ⟨m,hd,he⟩:=h7
 have z:(q06 leftMode h lam i).1=(q06 leftMode h lam (q32 l)).1+m*(q06 leftMode h lam l).1:=by{
cases leftMode
. unfold q06;simp only[Bool.false_eq_true,↓reduceIte];linear_combination (h:ℤ)*hd+(lam:ℤ)*he
. unfold q06;simp only[↓reduceIte];linarith}
 have ha:((q06 leftMode h lam l).1:ℝ)≠0:=by exact_mod_cast hg
 have h9:((q06 leftMode h lam i).1:ℝ)/((q06 leftMode h lam l).1:ℝ)=((q06 leftMode h lam (q32 l)).1:ℝ)/((q06 leftMode h lam l).1:ℝ)+(m:ℝ):=by rw[z];push_cast;field_simp [ha]
 unfold qb6;rw[h9,jq]
lemma qa8 (leftMode:Bool) {h u v2 lam:ℕ} {o v z h1:ℤ}
  (hu:0< u) (hb:u.Coprime v2) (h4:o*h1-v*z=1)
  (h8:∀ w:ℤ × ℤ,q1o h u v2 w=q06 leftMode h lam (o*w.1+v*w.2,z*w.1+h1*w.2))
  {w wHat:ℤ × ℤ} (h7:Int.gcd w.1 w.2=1) (hdet:q21 w wHat=1)
  (h5:jy ((q0f h u v2:ℝ)/(u:ℝ)) w≠0) :
  qb6 leftMode h lam (o*w.1+v*w.2,z*w.1+h1*w.2)=Int.fract (jy ((q0f h u v2:ℝ)/(u:ℝ)) wHat/jy ((q0f h u v2:ℝ)/(u:ℝ)) w):=by
 let vt:ℤ × ℤ:=(o*w.1+v*w.2,z*w.1+h1*w.2);let l:ℤ × ℤ:=(o*wHat.1+v*wHat.2,z*wHat.1+h1*wHat.2)
 have h2:Int.gcd vt.1 vt.2=1:=by
  change qy (o*w.1+v*w.2).natAbs (z*w.1+h1*w.2).natAbs;exact (q93 h4 w).mpr (by simpa[Int.gcd] using h7)
 have h6:q21 vt l=1:=by
  unfold q21 at hdet ⊢;dsimp[vt,l];linear_combination (w.1*wHat.2-w.2*wHat.1)*h4+hdet
 have i:((q06 leftMode h lam vt).1:ℝ)=(u:ℝ)*jy ((q0f h u v2:ℝ)/(u:ℝ)) w:=by rw[<-h8 w];exact (qju hu hb w).1
 have h3:((q06 leftMode h lam l).1:ℝ)=(u:ℝ)*jy ((q0f h u v2:ℝ)/(u:ℝ)) wHat:=by rw[<-h8 wHat];exact (qju hu hb wHat).1
 have ha:(u:ℝ)≠0:=ds.mpr hu.ne'
 have hd:(q06 leftMode h lam vt).1≠0:=by
  intro h0;have : ((q06 leftMode h lam vt).1:ℝ)=0:=by exact_mod_cast h0
  rw[i] at this;exact (gw ha h5) this
 rw[qdm leftMode h lam h2 h6 hd,i,h3,mul_div_mul_left _ _ ha]
structure Mod8bDynCfg where
 x:ℕ
 h:ℕ
 k:ℕ
 M:ℕ
 N:ℕ
 J_aux:ℕ
 R_pow:ℕ
 D_idx:ℕ
 hx:16<=x
 hh:1<=h
 hk:1<=k
 hM:1<=M
 hN:1<=N
 P:PrimePoolData k
 hV_eq:∀ i:Fin k,P.V i=∑ p∈P.pool i,(1:ℝ)/(p:ℝ)
 hPoolCopH:∀ i p,p∈P.pool i->p.Coprime h
 j:ℤ
 A0:ℝ
 L:ℝ
 hL:2<=L
 b:SmoothBumpData
 α:ℕ->ℂ
 β:ℕ->ℂ
namespace Mod8bDynCfg
def Y (cfg:Mod8bDynCfg):ℝ:=(2:ℝ)^cfg.j
def D (cfg:Mod8bDynCfg):ℝ:=(2:ℝ)^cfg.D_idx
def R (cfg:Mod8bDynCfg):ℕ:=2^cfg.R_pow
def A_box (cfg:Mod8bDynCfg):ℝ:=cfg.D*cfg.Y*(cfg.M:ℝ)
def B_box (cfg:Mod8bDynCfg):ℝ:=(cfg.N:ℝ)
def leftMode (cfg:Mod8bDynCfg):Bool:=decide (cfg.A_box<=cfg.B_box)
def V_tot (cfg:Mod8bDynCfg):ℝ:=∏ i:Fin cfg.k,cfg.P.V i
def κ_J (cfg:Mod8bDynCfg):ℝ:=(((cfg.J_aux+1).factorial:ℝ)^cfg.k)*(cfg.V_tot^(-((cfg.J_aux+1:ℕ):ℝ)))
lemma Y_pos (i:Mod8bDynCfg):0< i.Y:=by unfold Y;positivity
lemma D_pos (i:Mod8bDynCfg):0< i.D:=by unfold D;positivity
lemma A_box_pos (i:Mod8bDynCfg):0< i.A_box:=by
 unfold A_box;have:=i.D_pos;have:=i.Y_pos;have : (0:ℝ)<(i.M:ℝ):=wc.mpr i.hM;positivity
lemma B_box_pos (i:Mod8bDynCfg):0< i.B_box:=by unfold B_box;exact wc.mpr i.hN
lemma V_tot_pos (cfg:Mod8bDynCfg):0< cfg.V_tot:=vp fun i _=>cfg.P.V_pos i
lemma κ_J_pos (i:Mod8bDynCfg):0< i.κ_J:=by
 unfold κ_J;have l:(0:ℝ)<((i.J_aux+1).factorial:ℝ):=wc.mpr (dj _);have o:0< i.V_tot:=i.V_tot_pos;positivity
def vtBound (cfg:Mod8bDynCfg):ℕ:=cfg.h*(⌊16*cfg.A_box⌋₊+⌊2*cfg.B_box⌋₊+2)+2
def physBaseVFinset (cfg:Mod8bDynCfg):Finset (Fin cfg.h × (ℤ × ℤ)):=(qa ×ˢ (q9 (-(cfg.vtBound:ℤ)) (cfg.vtBound:ℤ) ×ˢ q9 (-(cfg.vtBound:ℤ)) (cfg.vtBound:ℤ))).filter fun lv=>Int.gcd lv.2.1 lv.2.2=1/\cfg.A_box<=((q06 cfg.leftMode cfg.h lv.1.1 lv.2).1:ℝ)/\((q06 cfg.leftMode cfg.h lv.1.1 lv.2).1:ℝ)<=16*cfg.A_box/\cfg.B_box<=((q06 cfg.leftMode cfg.h lv.1.1 lv.2).2:ℝ)/\((q06 cfg.leftMode cfg.h lv.1.1 lv.2).2:ℝ)<=2*cfg.B_box
lemma mem_physBaseVFinset_of_box (i:Mod8bDynCfg) (l:Fin i.h × (ℤ × ℤ))
  (h4:Int.gcd l.2.1 l.2.2=1)
  (h6:i.A_box<=((q06 i.leftMode i.h l.1.1 l.2).1:ℝ))
  (h7:((q06 i.leftMode i.h l.1.1 l.2).1:ℝ)<=16*i.A_box)
  (h9:i.B_box<=((q06 i.leftMode i.h l.1.1 l.2).2:ℝ))
  (ha:((q06 i.leftMode i.h l.1.1 l.2).2:ℝ)<=2*i.B_box) :
  l∈i.physBaseVFinset:=by
 have hb:0< i.A_box:=i.A_box_pos;have hd:0< i.B_box:=i.B_box_pos
 have v:((q06 i.leftMode i.h l.1.1 l.2).1:ℤ)<=(⌊16*i.A_box⌋₊:ℤ)+1:=by
  have : ((q06 i.leftMode i.h l.1.1 l.2).1:ℝ)<((⌊16*i.A_box⌋₊:ℕ):ℝ)+1:=h7.trans_lt (gb _);exact_mod_cast this.le
 have z:((q06 i.leftMode i.h l.1.1 l.2).2:ℤ)<=(⌊2*i.B_box⌋₊:ℤ)+1:=by
  have : ((q06 i.leftMode i.h l.1.1 l.2).2:ℝ)<((⌊2*i.B_box⌋₊:ℕ):ℝ)+1:=ha.trans_lt (gb _);exact_mod_cast this.le
 have h5:(0:ℤ)<=(q06 i.leftMode i.h l.1.1 l.2).1:=by
  have : (0:ℝ)<=((q06 i.leftMode i.h l.1.1 l.2).1:ℝ):=hb.le.trans h6;exact_mod_cast this
 have h8:(0:ℤ)<=(q06 i.leftMode i.h l.1.1 l.2).2:=by
  have : (0:ℝ)<=((q06 i.leftMode i.h l.1.1 l.2).2:ℝ):=hd.le.trans h9;exact_mod_cast this
 have hf:(l.1.1:ℤ)<=(i.h:ℤ):=by exact_mod_cast l.1.2.le
 have hg:(1:ℤ)<=(i.h:ℤ):=by exact_mod_cast i.hh
 have o : -(i.vtBound:ℤ)<=l.2.1/\l.2.1<=(i.vtBound:ℤ)/\-(i.vtBound:ℤ)<=l.2.2/\l.2.2<=(i.vtBound:ℤ):=by{
unfold vtBound
cases hm:i.leftMode
. simp only[hm,q06,Bool.false_eq_true,↓reduceIte] at h5 h8 v z;have h3 : -(i.h*(⌊16*i.A_box⌋₊+⌊2*i.B_box⌋₊+2)+2:ℤ)<=l.2.2:=(by nlinarith);have h2:l.2.2<=(i.h*(⌊16*i.A_box⌋₊+⌊2*i.B_box⌋₊+2)+2:ℤ):=(by nlinarith);have he:(i.h:ℤ)*l.2.1=((i.h:ℤ)*l.2.1+(l.1.1:ℤ)*l.2.2)-(l.1.1:ℤ)*l.2.2:=(by ring);have h1 : -(i.h*(⌊16*i.A_box⌋₊+⌊2*i.B_box⌋₊+2)+2:ℤ)<=l.2.1:=(by nlinarith);have h0:l.2.1<=(i.h*(⌊16*i.A_box⌋₊+⌊2*i.B_box⌋₊+2)+2:ℤ):=(by nlinarith);push_cast;exact ⟨by linarith,by linarith,by linarith,by linarith⟩
. simp only[hm,q06,↓reduceIte] at h5 h8 v z;have h1 : -(i.h*(⌊16*i.A_box⌋₊+⌊2*i.B_box⌋₊+2)+2:ℤ)<=l.2.1:=(by nlinarith);have h0:l.2.1<=(i.h*(⌊16*i.A_box⌋₊+⌊2*i.B_box⌋₊+2)+2:ℤ):=(by nlinarith);have h3 : -(i.h*(⌊16*i.A_box⌋₊+⌊2*i.B_box⌋₊+2)+2:ℤ)<=l.2.2:=(by nlinarith);have h2:l.2.2<=(i.h*(⌊16*i.A_box⌋₊+⌊2*i.B_box⌋₊+2)+2:ℤ):=(by nlinarith);push_cast;exact ⟨by linarith,by linarith,by linarith,by linarith⟩}
 simp only[physBaseVFinset,q4,v9,qe,qk,bg];exact ⟨⟨⟨o.1,o.2.1⟩,⟨o.2.2.1,o.2.2.2⟩⟩,h4,h6,h7,h9,ha⟩
abbrev PhysBaseV (cfg:Mod8bDynCfg):={ lv:Fin cfg.h × (ℤ × ℤ) // lv∈cfg.physBaseVFinset }
def PhysBaseV.vec {cfg:Mod8bDynCfg} (v:cfg.PhysBaseV):ℤ × ℤ:=q06 cfg.leftMode cfg.h v.1.1.1 v.1.2
lemma PhysBaseV.vec_pos {i:Mod8bDynCfg} (v:i.PhysBaseV) :0< v.vec.1/\0< v.vec.2:=by
 have l:=(q4.mp v.2).2;have o:(0:ℝ)<(v.vec.1:ℝ):=y6 i.A_box_pos l.2.1;have z:(0:ℝ)<(v.vec.2:ℝ):=y6 i.B_box_pos l.2.2.2.1;exact ⟨by exact_mod_cast o,by exact_mod_cast z⟩
def physGoodV (cfg:Mod8bDynCfg):Finset cfg.PhysBaseV:=qa.filter fun v=>qy v.vec.1.natAbs v.vec.2.natAbs/\(if cfg.leftMode then qy v.vec.1.natAbs cfg.h else qy v.vec.2.natAbs cfg.h)
lemma card_physGoodV_filter_eq_ghBoxCount (i:Mod8bDynCfg)
   (S:ℕ) (G0:MatResidue S i.h) (a1 b1 a2 b2 a3 b3:ℝ)
   (vw:1<=a1) (w1:b1<=16) (w0:1<=a2) (w2:b2<=2) :
   (i.physGoodV.filter fun v=>v.vec.1.natAbs∈q9 ⌈i.A_box*a1⌉₊ ⌊i.A_box*b1⌋₊/\v.vec.2.natAbs∈q9 ⌈i.B_box*a2⌉₊ ⌊i.B_box*b2⌋₊/\q2p S i.h G0 v.vec.1.natAbs v.vec.2.natAbs/\a3*(v.vec.1.natAbs:ℝ)<=(q0f i.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)/\(q0f i.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)<=b3*(v.vec.1.natAbs:ℝ)).card=q5g i.h S G0 i.A_box i.B_box a1 b1 a2 b2 a3 b3:=by
 have:NeZero i.h:=⟨by have:=i.hh;omega⟩
 have hw:=i.A_box_pos;have hy:=i.B_box_pos;let ht:=(q9 ⌈i.A_box*a1⌉₊ ⌊i.A_box*b1⌋₊ ×ˢ q9 ⌈i.B_box*a2⌉₊ ⌊i.B_box*b2⌋₊).filter fun uv=>uv.1.Coprime uv.2/\(if i.leftMode then uv.1.Coprime i.h else uv.2.Coprime i.h)/\q2p S i.h G0 uv.1 uv.2/\a3*(uv.1:ℝ)<=(q0f i.h uv.1 uv.2:ℝ)/\(q0f i.h uv.1 uv.2:ℝ)<=b3*(uv.1:ℝ)
 have he:ht.card=q5g i.h S G0 i.A_box i.B_box a1 b1 a2 b2 a3 b3:=by{
unfold q5g q2x q2f ht leftMode
by_cases vt:i.A_box<=i.B_box <;> simp[vt]}
 rw[<-he];refine cz (fun (v:i.PhysBaseV) _=>(v.vec.1.natAbs,v.vec.2.natAbs)) ?_ ?_ ?_
 . intro v hv;simp only[q4,physGoodV,qe,bg] at hv;simp only[ht,q4,v9];exact ⟨⟨hv.2.1,hv.2.2.1⟩,hv.1.1,hv.1.2,hv.2.2.2⟩
 {
intro o hp v2 hq heq
simp only[Prod.mk.injEq] at heq;have k2:=o.vec_pos;have wt:=v2.vec_pos;have z:o.vec=v2.vec:=(by apply yk <;> omega);have h5:=(q4.mp (q4.mp hp).1).2
have h6:o.1.1=v2.1.1:=by{
apply y7
cases hm:i.leftMode with
| false=>
  simp only[hm,Bool.false_eq_true,↓reduceIte] at h5
  have j0:(o.1.1.1:ZMod i.h)*(o.vec.2:ZMod i.h)=(o.vec.1:ZMod i.h):=by
    unfold PhysBaseV.vec q06;simp only[hm,Bool.false_eq_true,↓reduceIte];push_cast;simp[]
  have j1:(v2.1.1.1:ZMod i.h)*(o.vec.2:ZMod i.h)=(o.vec.1:ZMod i.h):=by
    rw[z];unfold PhysBaseV.vec q06;simp only[hm,Bool.false_eq_true,↓reduceIte];push_cast;simp[]
  have h7:IsUnit (o.vec.2:ZMod i.h):=by{
have ji:(o.vec.2:ZMod i.h)=(o.vec.2.natAbs:ZMod i.h):=by
 have : (o.vec.2.natAbs:ℤ)=o.vec.2:=g8 k2.2.le
 calc (o.vec.2:ZMod i.h)=((o.vec.2.natAbs:ℤ):ZMod i.h):=by rw[this]
  _ = (o.vec.2.natAbs:ZMod i.h):=zd _
rw[ji];exact (ya _ _).mpr h5.2}
  have hz:(o.1.1.1:ZMod i.h)=(v2.1.1.1:ZMod i.h):=h7.mul_right_cancel (j0.trans j1.symm);have h8:=o.1.1.2;have h9:=v2.1.1.2;rw[<-g4 h8,<-g4 h9,hz]
| true=>
  simp only[hm,↓reduceIte] at h5
  have j0:(o.1.1.1:ZMod i.h)*(o.vec.1:ZMod i.h)=(o.vec.2:ZMod i.h):=by
    unfold PhysBaseV.vec q06;simp only[hm,↓reduceIte];push_cast;simp[]
  have j1:(v2.1.1.1:ZMod i.h)*(o.vec.1:ZMod i.h)=(o.vec.2:ZMod i.h):=by
    rw[z];unfold PhysBaseV.vec q06;simp only[hm,↓reduceIte];push_cast;simp[]
  have h7:IsUnit (o.vec.1:ZMod i.h):=by{
have jb:(o.vec.1:ZMod i.h)=(o.vec.1.natAbs:ZMod i.h):=by
 have : (o.vec.1.natAbs:ℤ)=o.vec.1:=g8 k2.1.le
 calc (o.vec.1:ZMod i.h)=((o.vec.1.natAbs:ℤ):ZMod i.h):=by rw[this]
  _ = (o.vec.1.natAbs:ZMod i.h):=zd _
rw[jb];exact (ya _ _).mpr h5.2}
  have hz:(o.1.1.1:ZMod i.h)=(v2.1.1.1:ZMod i.h):=h7.mul_right_cancel (j0.trans j1.symm);have h8:=o.1.1.2;have h9:=v2.1.1.2;rw[<-g4 h8,<-g4 h9,hz]}
have hr:o.1.2=v2.1.2:=by{
have k1:(i.h:ℤ)≠0:=(by have:=i.hh;omega);unfold PhysBaseV.vec q06 at z;rw[h6] at z
cases hm:i.leftMode
. simp only[hm,Bool.false_eq_true,↓reduceIte,Prod.mk.injEq] at z;have h1:=z.1;have h2:=z.2;rw[h2] at h1;refine yk (d6 k1 (by linarith)) h2
. simp only[hm,↓reduceIte,Prod.mk.injEq] at z;have h1:=z.1;have h2:=z.2;rw[h1] at h2;refine yk h1 (d6 k1 (by linarith))}
exact y3 (yk h6 hr)}
 {
intro uv u1;simp only[ht,q4,v9,qk] at u1
rcases u1 with ⟨⟨⟨hu1,hu2⟩,⟨hp,hq⟩⟩,huv_cop,hcopH,hcong,hc1,hc2⟩
have hf:i.A_box<=(uv.1:ℝ):=by
  have h1:i.A_box*a1<=(⌈i.A_box*a1⌉₊:ℝ):=Nat.le_ceil _;have h2:(⌈i.A_box*a1⌉₊:ℝ)<=(uv.1:ℝ):=(by exact_mod_cast hu1);nlinarith
have hl:0<=i.A_box*b1:=by{
by_contra hneg;push Not at hneg;rw[Nat.floor_of_nonpos hneg.le] at hu2
have k0:1<=⌈i.A_box*a1⌉₊:=cf.mpr (by
  intro h0;have:=e0.mp h0;nlinarith)
omega}
have ja:(uv.1:ℝ)<=16*i.A_box:=by
  have h1:(uv.1:ℝ)<=(⌊i.A_box*b1⌋₊:ℝ):=(by exact_mod_cast hu2);have h2:(⌊i.A_box*b1⌋₊:ℝ)<=i.A_box*b1:=zu hl;nlinarith
have hg:i.B_box<=(uv.2:ℝ):=by
  have h1:i.B_box*a2<=(⌈i.B_box*a2⌉₊:ℝ):=Nat.le_ceil _;have h2:(⌈i.B_box*a2⌉₊:ℝ)<=(uv.2:ℝ):=(by exact_mod_cast hp);nlinarith
have hn:0<=i.B_box*b2:=by{
by_contra hneg;push Not at hneg;rw[Nat.floor_of_nonpos hneg.le] at hq
have k0:1<=⌈i.B_box*a2⌉₊:=cf.mpr (by
  intro h0;have:=e0.mp h0;nlinarith)
omega}
have js:(uv.2:ℝ)<=2*i.B_box:=by
  have h1:(uv.2:ℝ)<=(⌊i.B_box*b2⌋₊:ℝ):=(by exact_mod_cast hq);have h2:(⌊i.B_box*b2⌋₊:ℝ)<=i.B_box*b2:=zu hn;nlinarith
have v3:0< uv.1:=(by have : (0:ℝ)<(uv.1:ℝ):=y6 hw hf;exact_mod_cast this);have va:0< uv.2:=(by have : (0:ℝ)<(uv.2:ℝ):=y6 hy hg;exact_mod_cast this)
have ho:∃ lv:Fin i.h × (ℤ × ℤ),Int.gcd lv.2.1 lv.2.2=1/\q06 i.leftMode i.h lv.1.1 lv.2=((uv.1:ℤ),(uv.2:ℤ)):=by{
cases hm:i.leftMode
. simp only[hm,Bool.false_eq_true,↓reduceIte] at hcopH;let hj:ZMod i.h:=((ZMod.unitOfCoprime uv.2 hcopH)⁻¹:(ZMod i.h)ˣ);let lam:ℕ:=((uv.1:ZMod i.h)*hj).val;have h3:lam< i.h:=ZMod.val_lt _
  have h4:(((uv.1:ℤ)-(lam:ℤ)*(uv.2:ℤ):ℤ):ZMod i.h)=0:=by
    have h1:(lam:ZMod i.h)=(uv.1:ZMod i.h)*hj:=yl _;push_cast;rw[h1,w8];have u2:hj*(uv.2:ZMod i.h)=1:=Units.inv_mul (ZMod.unitOfCoprime uv.2 hcopH);rw[u2,wh,ks]
  obtain ⟨x1,u3⟩:=(ze _ i.h).mp h4;refine ⟨(⟨lam,h3⟩,(x1,(uv.2:ℤ))),?_,?_⟩
  {
change qy x1.natAbs uv.2;rw[ci];apply sy.mp;let g:=bl x1.natAbs uv.2;have h5:(g:ℤ) ∣ x1:=f7.mp (yz.mpr (g5 _ _));have j2:(g:ℤ) ∣ (uv.2:ℤ):=yz.mpr (yp _ _)
have vi:(g:ℤ) ∣ (uv.1:ℤ):=by
 have : (uv.1:ℤ)=(i.h:ℤ)*x1+(lam:ℤ)*(uv.2:ℤ):=(by linarith [u3]);rw[this];exact dvd_add (yb h5 _) (yb j2 _)
exact (bo (yz.mp vi) (yp _ _)).trans (by rw[huv_cop.gcd_eq_one])}
  . unfold q06;rw[qu (by simp[])];ext <;> dsimp only ; linarith [u3]
. simp only[hm,↓reduceIte] at hcopH;let hi:ZMod i.h:=((ZMod.unitOfCoprime uv.1 hcopH)⁻¹:(ZMod i.h)ˣ);let lam:ℕ:=((uv.2:ZMod i.h)*hi).val;have h3:lam< i.h:=ZMod.val_lt _
  have h4:(((uv.2:ℤ)-(lam:ℤ)*(uv.1:ℤ):ℤ):ZMod i.h)=0:=by
    have h1:(lam:ZMod i.h)=(uv.2:ZMod i.h)*hi:=yl _;push_cast;rw[h1,w8];have kd:hi*(uv.1:ZMod i.h)=1:=Units.inv_mul (ZMod.unitOfCoprime uv.1 hcopH);rw[kd,wh,ks]
  obtain ⟨y1,uf⟩:=(ze _ i.h).mp h4;refine ⟨(⟨lam,h3⟩,((uv.1:ℤ),y1)),?_,?_⟩
  {
change qy uv.1 y1.natAbs;rw[ci];apply sy.mp;let g:=bl uv.1 y1.natAbs;have h5:(g:ℤ) ∣ (uv.1:ℤ):=yz.mpr (g5 _ _);have j2:(g:ℤ) ∣ y1:=f7.mp (yz.mpr (yp _ _))
have vs:(g:ℤ) ∣ (uv.2:ℤ):=by
 have : (uv.2:ℤ)=(lam:ℤ)*(uv.1:ℤ)+(i.h:ℤ)*y1:=(by linarith [uf]);rw[this];exact dvd_add (yb h5 _) (yb j2 _)
exact (bo (g5 _ _) (yz.mp vs)).trans (by rw[huv_cop.gcd_eq_one])}
  . unfold q06;simp only[↓reduceIte];ext <;> dsimp only ; linarith [uf]}
obtain ⟨lv,ha,l⟩:=ho
have hd:lv∈i.physBaseVFinset:=
  i.mem_physBaseVFinset_of_box lv ha (by rw[l];exact_mod_cast hf)
    (by rw[l];exact_mod_cast ja) (by rw[l];exact_mod_cast hg)
    (by rw[l];exact_mod_cast js)
refine ⟨⟨lv,hd⟩,?_,?_⟩
. rw[q4,physGoodV,q4];refine ⟨⟨qe _,?_⟩,?_⟩
  . simp only[PhysBaseV.vec,l,Int.natAbs_natCast];exact ⟨huv_cop,hcopH⟩
  . simp only[PhysBaseV.vec,l,Int.natAbs_natCast,qk];exact ⟨⟨hu1,hu2⟩,⟨hp,hq⟩,hcong,hc1,hc2⟩
. simp only[PhysBaseV.vec,l,Int.natAbs_natCast]}
abbrev PhysPrimeTuple (cfg:Mod8bDynCfg):=(i:Fin cfg.k)->{ S:Finset ℕ // S∈(cfg.P.pool i).powersetCard (cfg.J_aux+1) }
def cProd {cfg:Mod8bDynCfg} (c:cfg.PhysPrimeTuple):ℕ:=∏ i:Fin cfg.k,∏ p∈(c i).1,p
lemma cProd_pos {l:Mod8bDynCfg} (c:l.PhysPrimeTuple):0< cProd c:=by
 unfold cProd;refine vp fun i _=>vp fun p hp=>?_;have o:=(qh.mp (c i).2).1;exact (l.P.prime_mem i p (o hp)).pos
abbrev PhysState (cfg:Mod8bDynCfg):={ vc:cfg.PhysBaseV × cfg.PhysPrimeTuple // ((cProd vc.2:ℕ):ℤ) ∣ vc.1.vec.1 }
def activeDivProd (cfg:Mod8bDynCfg) (u:ℕ):ℕ:=∏ i:Fin cfg.k,∏ p∈(cfg.P.pool i).filter (· ∣ u),p
def cV (cfg:Mod8bDynCfg) (v:cfg.PhysBaseV):ℂ:=
 let u:=v.vec.1.natAbs;let y:=v.vec.2.natAbs;let cAct:=cfg.activeDivProd u
 if v∈cfg.physGoodV/\(∀ i:Fin cfg.k,((cfg.P.pool i).filter (· ∣ u)).card=cfg.J_aux+1)/\cAct ∣ u/\u/cAct∈q8 cfg.M (2*cfg.M)/\y∈q8 cfg.N (2*cfg.N) then starRingEnd ℂ (cfg.α (u/cAct))*cfg.β y
 else 0
def fD (cfg:Mod8bDynCfg) (s:cfg.PhysState):ℂ:=cfg.cV s.1.1
lemma fD_norm_le (l:Mod8bDynCfg) {sup_f:ℝ} (ab:0<=sup_f)
  (w0:∀ v∈l.physGoodV,‖l.cV v‖<=sup_f) :
  q26 (fun _ : l.PhysState=>l.κ_J) l.fD<=4*vq (l.D*l.Y*(l.M:ℝ)*(l.N:ℝ))*sup_f:=by
 have hd:=l.κ_J_pos;have vt:=l.A_box_pos;have vu:=l.B_box_pos
 have hb:l.κ_J*(∑ c:l.PhysPrimeTuple,(1:ℝ)/(cProd c:ℝ))<=1:=by{
have h7:(∑ c:l.PhysPrimeTuple,(1:ℝ)/(cProd c:ℝ))=∏ i:Fin l.k,∑ S∈(l.P.pool i).powersetCard (l.J_aux+1),∏ p∈S,(1:ℝ)/(p:ℝ):=by
 have heq:(∑ c:l.PhysPrimeTuple,(1:ℝ)/(cProd c:ℝ))=∑ c:l.PhysPrimeTuple,∏ i:Fin l.k,∏ p∈(c i).1,(1:ℝ)/(p:ℝ):=by
   refine q6 rfl fun c _=>?_;unfold cProd;simp only[d4,de,bk]
 rw[heq,<-dl (fun i (S:{ S:Finset ℕ // S∈(l.P.pool i).powersetCard (l.J_aux+1) })=>∏ p∈S.1,(1:ℝ)/(p:ℝ))];refine vx rfl fun i _=>?_;exact bv ((l.P.pool i).powersetCard (l.J_aux+1)) (fun S=>∏ p∈S,(1:ℝ)/(p:ℝ))
rw[h7];unfold κ_J V_tot
have k0:∀ i:Fin l.k,(((l.J_aux+1).factorial:ℝ)*(l.P.V i)^(-((l.J_aux+1:ℕ):ℝ)))*(∑ S∈(l.P.pool i).powersetCard (l.J_aux+1),∏ p∈S,(1:ℝ)/(p:ℝ))<=1:=by{
intro i
have h9:=q59 (A:=l.P.pool i) (f:=fun p=>(1:ℝ)/(p:ℝ))
  (fun _ _=>by positivity) (l.J_aux+1)
rw[<-l.hV_eq i] at h9;have h5:0< l.P.V i:=l.P.V_pos i;have hl:(0:ℝ)<((l.J_aux+1).factorial:ℝ):=wc.mpr (dj _)
have up:(((l.J_aux+1).factorial:ℝ)*(l.P.V i)^(-((l.J_aux+1:ℕ):ℝ)))*(∑ S∈(l.P.pool i).powersetCard (l.J_aux+1),∏ p∈S,(1:ℝ)/(p:ℝ))<=(((l.J_aux+1).factorial:ℝ)*(l.P.V i)^(-((l.J_aux+1:ℕ):ℝ)))*((l.P.V i)^(l.J_aux+1)/((l.J_aux+1).factorial:ℝ)):=
  q5 h9 (by positivity)
refine up.trans_eq ?_;rw[z8 h5.le,qq];field_simp [h5.ne',hl.ne']}
have hn:(∏ i:Fin l.k,(((l.J_aux+1).factorial:ℝ)*(l.P.V i)^(-((l.J_aux+1:ℕ):ℝ)))*(∑ S∈(l.P.pool i).powersetCard (l.J_aux+1),∏ p∈S,(1:ℝ)/(p:ℝ)))<=1:=qet qa _ (fun i _=>by
   have b4:=l.P.V_pos i
   exact qs (by positivity) (qw fun _ _=>zt fun _ _=>by positivity))
   (fun i _=>k0 i)
have ha:(∏ i:Fin l.k,l.P.V i)^(-((l.J_aux+1:ℕ):ℝ))=∏ i:Fin l.k,(l.P.V i)^(-((l.J_aux+1:ℕ):ℝ)):=by
 have hw:0< ∏ i:Fin l.k,l.P.V i:=vp fun i _=>l.P.V_pos i;rw[z8 hw.le,qq,<-p8,<-bk];refine vx rfl fun i _=>?_;rw[z8 (l.P.V_pos i).le,qq]
have v3:(((l.J_aux+1).factorial:ℝ)^l.k*(∏ i:Fin l.k,l.P.V i)^(-((l.J_aux+1:ℕ):ℝ)))*(∏ i:Fin l.k,∑ S∈(l.P.pool i).powersetCard (l.J_aux+1),∏ p∈S,(1:ℝ)/(p:ℝ))=∏ i:Fin l.k,(((l.J_aux+1).factorial:ℝ)*(l.P.V i)^(-((l.J_aux+1:ℕ):ℝ)))*(∑ S∈(l.P.pool i).powersetCard (l.J_aux+1),∏ p∈S,(1:ℝ)/(p:ℝ)):=by rw[ha,zi,zi,zr,wj,wn]
exact v3.le.trans hn}
 have he:∀ c:l.PhysPrimeTuple,((qa.filter fun v:l.PhysBaseV=>v∈l.physGoodV/\((cProd c:ℕ):ℤ) ∣ v.vec.1/\v.vec.2.natAbs∈q8 l.N (2*l.N)).card:ℝ)<=16*l.D*l.Y*(l.M:ℝ)*(l.N:ℝ)/(cProd c:ℝ):=by{
intro c;let U:ℕ:=⌊16*l.A_box⌋₊;let S:=qa.filter fun v:l.PhysBaseV=>v∈l.physGoodV/\((cProd c:ℕ):ℤ) ∣ v.vec.1/\v.vec.2.natAbs∈q8 l.N (2*l.N);let T:=((q9 1 U).filter (fun u=>cProd c ∣ u)) ×ˢ q8 l.N (2*l.N)
have k1:tt (fun v:l.PhysBaseV=>(v.vec.1.natAbs,v.vec.2.natAbs)) (S:Set l.PhysBaseV)
   (T:Set (ℕ × ℕ)):=by
 intro v hv;simp only[zx,S,q4,qe,bg] at hv;have hp:=v.vec_pos;have u1:=(q4.mp v.2).2;have w2:1<=v.vec.1.natAbs:=(by omega)
 have wt:v.vec.1.natAbs<=U:=by{
refine Nat.le_floor ?_;have h1:(v.vec.1.natAbs:ℤ)=v.vec.1:=g8 hp.1.le
have jb:(v.vec.1.natAbs:ℝ)=(v.vec.1:ℝ):=by
  calc (v.vec.1.natAbs:ℝ)=((v.vec.1.natAbs:ℤ):ℝ):=(zd _).symm
   _ = (v.vec.1:ℝ):=by rw[h1]
rw[jb];exact u1.2.2.1}
 have hq:cProd c ∣ v.vec.1.natAbs:=yz.mp (f7.mpr hv.2.1);simp only[zx,T,v9,q4,qk];exact ⟨⟨⟨w2,wt⟩,hq⟩,hv.2.2⟩
have ug:ko (fun v:l.PhysBaseV=>(v.vec.1.natAbs,v.vec.2.natAbs)) (S:Set l.PhysBaseV):=by{
intro z vi v2 a0 heq
have:NeZero l.h:=⟨by have:=l.hh;omega⟩
simp only[zx,S,q4,qe,bg] at vi a0;simp only[Prod.mk.injEq] at heq;have uv:=z.vec_pos;have bi:=v2.vec_pos;have o:z.vec=v2.vec:=(by apply yk <;> omega);have ht:=(q4.mp vi.1).2
have h8:z.1.1=v2.1.1:=by{
apply y7
cases hm:l.leftMode with
| false=>
  simp only[hm,Bool.false_eq_true,↓reduceIte] at ht;have js:(z.1.1.1:ZMod l.h)*(z.vec.2:ZMod l.h)=(z.vec.1:ZMod l.h):=(by unfold PhysBaseV.vec q06;simp only[hm,Bool.false_eq_true,↓reduceIte];push_cast;simp[]);have jt:(v2.1.1.1:ZMod l.h)*(z.vec.2:ZMod l.h)=(z.vec.1:ZMod l.h):=(by rw[o];unfold PhysBaseV.vec q06;simp only[hm,Bool.false_eq_true,↓reduceIte];push_cast;simp[])
  have hf:IsUnit (z.vec.2:ZMod l.h):=by{
have kd:(z.vec.2:ZMod l.h)=(z.vec.2.natAbs:ZMod l.h):=by
 have : (z.vec.2.natAbs:ℤ)=z.vec.2:=g8 uv.2.le
 calc (z.vec.2:ZMod l.h)=((z.vec.2.natAbs:ℤ):ZMod l.h):=by rw[this]
  _ = (z.vec.2.natAbs:ZMod l.h):=zd _
rw[kd];exact (ya _ _).mpr ht.2}
  have hz:=hf.mul_right_cancel (js.trans jt.symm);rw[<-g4 z.1.1.2,<-g4 v2.1.1.2,hz]
| true=>
  simp only[hm,↓reduceIte] at ht;have js:(z.1.1.1:ZMod l.h)*(z.vec.1:ZMod l.h)=(z.vec.2:ZMod l.h):=(by unfold PhysBaseV.vec q06;simp only[hm,↓reduceIte];push_cast;simp[]);have jt:(v2.1.1.1:ZMod l.h)*(z.vec.1:ZMod l.h)=(z.vec.2:ZMod l.h):=(by rw[o];unfold PhysBaseV.vec q06;simp only[hm,↓reduceIte];push_cast;simp[])
  have hf:IsUnit (z.vec.1:ZMod l.h):=by{
have k2:(z.vec.1:ZMod l.h)=(z.vec.1.natAbs:ZMod l.h):=by
 have : (z.vec.1.natAbs:ℤ)=z.vec.1:=g8 uv.1.le
 calc (z.vec.1:ZMod l.h)=((z.vec.1.natAbs:ℤ):ZMod l.h):=by rw[this]
  _ = (z.vec.1.natAbs:ZMod l.h):=zd _
rw[k2];exact (ya _ _).mpr ht.2}
  have hz:=hf.mul_right_cancel (js.trans jt.symm);rw[<-g4 z.1.1.2,<-g4 v2.1.1.2,hz]}
have j2:z.1.2=v2.1.2:=by{
have uf:(l.h:ℤ)≠0:=(by have:=l.hh;omega);unfold PhysBaseV.vec q06 at o;rw[h8] at o
cases hm:l.leftMode
. simp only[hm,Bool.false_eq_true,↓reduceIte,Prod.mk.injEq] at o;have h1:=o.1;have h2:=o.2;rw[h2] at h1;exact yk (d6 uf (by linarith)) h2
. simp only[hm,↓reduceIte,Prod.mk.injEq] at o;have h1:=o.1;have h2:=o.2;rw[h1] at h2;exact yk h1 (d6 uf (by linarith))}
exact y3 (yk h8 j2)}
have ho:S.card<=T.card:=zy _ k1 ug
have h6:((q9 1 U).filter (fun u=>cProd c ∣ u)).card<=U/cProd c:=by{
have ji:=cProd_pos c
have va:(q9 1 U).filter (fun u=>cProd c ∣ u) ⊆
    (q9 1 (U/cProd c)).image (fun q=>cProd c*q):=by
  intro u hu;simp only[q4,qk] at hu;obtain ⟨q,rfl⟩:=hu.2;refine vl.mpr ⟨q,qk.mpr ⟨?_,?_⟩,rfl⟩
  . by_contra h0;push Not at h0;have w1:q=0:=(by omega);subst w1;simp at hu
  . exact (rq ji).mpr (by rw[wy];exact hu.1.2)
exact (wk va).trans (dh.trans (by simp))}
have ja:(T.card:ℝ)<=(16*l.A_box/(cProd c:ℝ))*(l.N:ℝ):=by
 dsimp[T];rw[fo,zj,t8,show 2*l.N-l.N=l.N by omega]
 refine q7 ?_ (qf _);have hi:(0:ℝ)<(cProd c:ℝ):=wc.mpr (cProd_pos c);have h1:(((q9 1 U).filter (fun u=>cProd c ∣ u)).card:ℝ)<=((U/cProd c:ℕ):ℝ):=(by exact_mod_cast h6);have h2:((U/cProd c:ℕ):ℝ)<=(U:ℝ)/(cProd c:ℝ):=(by rw[wd hi];exact_mod_cast fq U (cProd c));have h3:(U:ℝ)<=16*l.A_box:=zu (by linarith [l.A_box_pos])
 exact h1.trans (h2.trans (qm h3 hi.le))
have vw:(S.card:ℝ)<=(T.card:ℝ):=by exact_mod_cast ho
calc
 (S.card:ℝ)<=(16*l.A_box/(cProd c:ℝ))*(l.N:ℝ):=vw.trans ja
 _ = 16*l.D*l.Y*(l.M:ℝ)*(l.N:ℝ)/(cProd c:ℝ):=by unfold A_box;ring}
 have j1:q1k (fun _ : l.PhysState=>l.κ_J) l.fD<=(4*vq (l.D*l.Y*(l.M:ℝ)*(l.N:ℝ))*sup_f)^2:=by{
have hj:0<=l.D*l.Y*(l.M:ℝ)*(l.N:ℝ):=by have:=l.D_pos;have:=l.Y_pos;positivity
unfold q1k fD;rw[<-qd]
have j0:(∑ s:l.PhysState,‖l.cV s.1.1‖^2)<=∑ c:l.PhysPrimeTuple,∑ v:l.PhysBaseV,if v∈l.physGoodV/\((cProd c:ℕ):ℤ) ∣ v.vec.1/\v.vec.2.natAbs∈q8 l.N (2*l.N)
     then sup_f^2 else 0:=by
 have h1:(∑ s:l.PhysState,‖l.cV s.1.1‖^2)=∑ vc:l.PhysBaseV × l.PhysPrimeTuple,if ((cProd vc.2:ℕ):ℤ) ∣ vc.1.vec.1 then ‖l.cV vc.1‖^2 else 0:=by{
rw[<-wb]
refine cu (fun s _=>s.1)
  (fun s _=>q4.mpr ⟨qe _,s.2⟩)
  (fun a _ b _ h=>y3 h)
  (fun vc hvc=>⟨⟨vc,(q4.mp hvc).2⟩,qe _,rfl⟩)
  (fun _ _=>rfl)}
 rw[h1,oh];refine qc fun c _=>qc fun v _=>?_
 by_cases h4:v∈l.physGoodV/\((cProd c:ℕ):ℤ) ∣ v.vec.1/\v.vec.2.natAbs∈q8 l.N (2*l.N)
 . rw[v8 h4.2.1,v8 h4];exact qp (v7 _) (w0 v h4.1) 2
 {
rw[qu h4]
split_ifs with hq
. have u2:l.cV v=0:=by
   unfold cV;rw[qu];rintro ⟨hg,_,_,_,hy⟩;exact h4 ⟨hg,hq,hy⟩
  simp[u2]
. exact zo}
calc
 l.κ_J*(∑ s:l.PhysState,‖l.cV s.1.1‖^2)
     <= l.κ_J*(∑ c:l.PhysPrimeTuple,∑ v:l.PhysBaseV,if v∈l.physGoodV/\((cProd c:ℕ):ℤ) ∣ v.vec.1/\v.vec.2.natAbs∈q8 l.N (2*l.N) then sup_f^2 else 0):=q5 j0 hd.le
 _ = l.κ_J*∑ c:l.PhysPrimeTuple,((qa.filter fun v:l.PhysBaseV=>v∈l.physGoodV/\((cProd c:ℕ):ℤ) ∣ v.vec.1/\v.vec.2.natAbs∈q8 l.N (2*l.N)).card:ℝ)*sup_f^2:=by{
congr 1;refine q6 rfl fun c _=>by rw[<-wb,qz,w4]}
 _ <=l.κ_J*∑ c:l.PhysPrimeTuple,(16*l.D*l.Y*(l.M:ℝ)*(l.N:ℝ)/(cProd c:ℝ))*sup_f^2:=q5 (qc fun c _=>q7 (he c) (z4 _)) hd.le
 _ = (16*l.D*l.Y*(l.M:ℝ)*(l.N:ℝ)*sup_f^2)*(l.κ_J*∑ c:l.PhysPrimeTuple,(1:ℝ)/(cProd c:ℝ)):=by{
rw[qd,qd,qd];refine q6 rfl fun c _=>by ring}
 _ <=(16*l.D*l.Y*(l.M:ℝ)*(l.N:ℝ)*sup_f^2)*1:=
      q5 hb (by have:=l.D_pos;have:=l.Y_pos;positivity)
 _ = (4*vq (l.D*l.Y*(l.M:ℝ)*(l.N:ℝ))*sup_f)^2:=by rw[wh,b6,b6,l6 hj];ring}
 unfold q26;have:=l.D_pos;have:=l.Y_pos;exact (Real.sqrt_le_iff).mpr ⟨by positivity,j1⟩
def isSwapPair {cfg:Mod8bDynCfg} (c c':cfg.PhysPrimeTuple):Prop:=∀ i:Fin cfg.k,((c i).1 \ (c' i).1).card=1/\((c' i).1 \ (c i).1).card=1
instance {cfg:Mod8bDynCfg} (c c':cfg.PhysPrimeTuple):Decidable (isSwapPair c c'):=by unfold isSwapPair;infer_instance
def swapSharedD {cfg:Mod8bDynCfg} (c c':cfg.PhysPrimeTuple):ℕ:=∏ i:Fin cfg.k,∏ p∈(c i).1∩(c' i).1,p
def swapDiffProd {cfg:Mod8bDynCfg} (c c':cfg.PhysPrimeTuple):ℕ:=∏ i:Fin cfg.k,∏ p∈(c i).1 \ (c' i).1,p
lemma swapSharedD_symm {l:Mod8bDynCfg} (c o:l.PhysPrimeTuple) :swapSharedD o c=swapSharedD c o:=by
 unfold swapSharedD;refine vx rfl fun i _=>by rw[Finset.inter_comm]
lemma swapSharedD_pos {l:Mod8bDynCfg} (c v:l.PhysPrimeTuple):0< swapSharedD c v:=by
 unfold swapSharedD;refine vp fun i _=>vp fun p hp=>?_;have o:=(qh.mp (c i).2).1;exact (l.P.prime_mem i p (o (m8.mp hp).1)).pos
lemma swapDiff_mul_shared {l:Mod8bDynCfg} (c o:l.PhysPrimeTuple) :swapDiffProd c o*swapSharedD c o=cProd c:=by
 unfold swapDiffProd swapSharedD cProd;rw[<-zi];refine vx rfl fun i _=>?_;rw[<-uo (Finset.sdiff_disjoint.mono_right Finset.inter_subset_right),Finset.sdiff_union_inter]
def TD (cfg:Mod8bDynCfg) (s t:cfg.PhysState):ℂ:=if s.1.1.1.1=t.1.1.1.1/\isSwapPair s.1.2 t.1.2/\cfg.D<=(swapSharedD s.1.2 t.1.2:ℝ)/\(swapSharedD s.1.2 t.1.2:ℝ)<2*cfg.D/\((swapSharedD s.1.2 t.1.2:ℕ):ℤ) ∣ q21 s.1.1.1.2 t.1.1.1.2 then
  let d:=swapSharedD s.1.2 t.1.2;let bVal:=swapDiffProd s.1.2 t.1.2;let aVal:=swapDiffProd t.1.2 s.1.2
  ((1/cfg.κ_J:ℝ):ℂ)*((1/(((cfg.J_aux+1:ℕ):ℝ)^cfg.k):ℝ):ℂ)*((cfg.D/(d:ℝ):ℝ):ℂ)*((1/cfg.V_tot:ℝ):ℂ)*(jv cfg.j aVal:ℂ)*(jv cfg.j bVal:ℂ)*q2k cfg.b cfg.A0 cfg.L cfg.Y (q21 s.1.1.1.2 t.1.1.1.2/(d:ℤ)) (aVal:ℤ) (bVal:ℤ)
 else 0
lemma TD_selfAdj (l:Mod8bDynCfg):qoo l.TD=l.TD:=by{
funext s t
unfold qoo TD
have h3 :(t.1.1.1.1=s.1.1.1.1/\isSwapPair t.1.2 s.1.2/\l.D<=(swapSharedD t.1.2 s.1.2:ℝ)/\(swapSharedD t.1.2 s.1.2:ℝ)<2*l.D/\((swapSharedD t.1.2 s.1.2:ℕ):ℤ) ∣ q21 t.1.1.1.2 s.1.1.1.2)<->(s.1.1.1.1=t.1.1.1.1/\isSwapPair s.1.2 t.1.2/\l.D<=(swapSharedD s.1.2 t.1.2:ℝ)/\(swapSharedD s.1.2 t.1.2:ℝ)<2*l.D/\((swapSharedD s.1.2 t.1.2:ℕ):ℤ) ∣ q21 s.1.1.1.2 t.1.1.1.2):=by
  have hdet:q21 t.1.1.1.2 s.1.1.1.2=-q21 s.1.1.1.2 t.1.1.1.2:=(by unfold q21;ring);have h6:isSwapPair t.1.2 s.1.2<->isSwapPair s.1.2 t.1.2:=(by unfold isSwapPair;exact ⟨fun h i=>⟨(h i).2,(h i).1⟩,fun h i=>⟨(h i).2,(h i).1⟩⟩);rw[swapSharedD_symm,hdet,dvd_neg,h6,eq_comm]
by_cases hc:s.1.1.1.1=t.1.1.1.1/\isSwapPair s.1.2 t.1.2/\l.D<=(swapSharedD s.1.2 t.1.2:ℝ)/\(swapSharedD s.1.2 t.1.2:ℝ)<2*l.D/\((swapSharedD s.1.2 t.1.2:ℕ):ℤ) ∣ q21 s.1.1.1.2 t.1.1.1.2
. rw[v8 (h3.mpr hc),v8 hc]
  simp only[dd,Complex.conj_ofReal,swapSharedD_symm];have hdet:q21 t.1.1.1.2 s.1.1.1.2=-q21 s.1.1.1.2 t.1.1.1.2:=(by unfold q21;ring)
  have z:q21 t.1.1.1.2 s.1.1.1.2/(swapSharedD s.1.2 t.1.2:ℤ)=-(q21 s.1.1.1.2 t.1.1.1.2/(swapSharedD s.1.2 t.1.2:ℤ)):=by
    obtain ⟨q,hq⟩:=hc.2.2.2.2;have h4:(swapSharedD s.1.2 t.1.2:ℤ)≠0:=(by have:=swapSharedD_pos s.1.2 t.1.2;omega);rw[hdet,hq,<-mul_neg,d7 _ h4,d7 _ h4]
  rw[z]
  by_cases h0:jv l.j (swapDiffProd t.1.2 s.1.2)=0\/jv l.j (swapDiffProd s.1.2 t.1.2)=0
  {
rcases h0 with h1 | h2
. simp[h1]
. simp[h2]}
  {
push Not at h0;have o:=q0v h0.1;have v:=q0v h0.2
have hH:=q9l l.b (A0:=l.A0) (L:=l.L) l.Y_pos
 (by rw[zd];simpa[Y] using o.2.1.le)
 (by rw[zd];simpa[Y] using o.2.2.le)
 (by rw[zd];simpa[Y] using v.2.1.le)
 (by rw[zd];simpa[Y] using v.2.2.le)
 (t:=q21 s.1.1.1.2 t.1.1.1.2/(swapSharedD s.1.2 t.1.2:ℤ))
rw[hH];ring}
. rw[qu (mt h3.mp hc),qu hc,map_zero]}
def physAdj (cfg:Mod8bDynCfg) (v:cfg.PhysBaseV):Finset cfg.PhysBaseV:=qa.filter fun v'=>v'.1.1=v.1.1/\|(q21 v.1.2 v'.1.2:ℝ)|<=5120*(cfg.R:ℝ)*cfg.D*cfg.Y
lemma physAdj_symm (i:Mod8bDynCfg) (v l:i.PhysBaseV) :l∈i.physAdj v<->v∈i.physAdj l:=by
 unfold physAdj;have hdet:q21 l.1.2 v.1.2=-q21 v.1.2 l.1.2:=by unfold q21;ring
 simp only[q4,qe,bg,hdet,po,mi,eq_comm]
lemma physAdj_card_le (i:Mod8bDynCfg) (ji:1<=i.D*i.Y) (v:i.PhysBaseV) :((i.physAdj v∩i.physGoodV).card:ℝ)<=200000*(i.R:ℝ)*i.D*i.Y:=by{
have hz:i.physAdj v∩i.physGoodV⊆i.physAdj v:=ow;refine (kn.mpr (wk hz)).trans ?_;let Bdet:ℕ:=⌊5120*(i.R:ℝ)*i.D*i.Y⌋₊;have js:(1:ℝ)<=(i.R:ℝ):=by exact_mod_cast (ro:1<=i.R)
have hv:(Bdet:ℝ)<=5120*(i.R:ℝ)*i.D*i.Y:=by
 have:=i.D_pos;have:=i.Y_pos;exact zu (by positivity)
have h5:(i.physAdj v).card<=16*(2*Bdet+1):=by{
cases hm:i.leftMode
·
 let φ:i.PhysBaseV->ℤ × ℤ:=fun u=>(u.1.2.2,-u.1.2.1)
 have hi:ko φ ((i.physAdj v):Set i.PhysBaseV):=by
  intro u1 hq u2 hr heq;have h1:=(q4.mp hq).2.1;have h2:=(q4.mp hr).2.1;simp only[φ,Prod.mk.injEq,neg_inj] at heq;exact y3 (yk (h1.trans h2.symm) (yk heq.2 heq.1))
 have l:(i.physAdj v).card=((i.physAdj v).image φ).card:=(rj hi).symm;rw[l];have z:=(q4.mp v.2).2;have hn:Int.gcd (φ v).1 (φ v).2=1:=(by dsimp[φ];simp only[Int.gcd,Int.natAbs_neg];rw[uw];exact z.1)
 have j0:(i.N:ℤ)<=(φ v).1:=by
  have h1:(i.N:ℝ)<=(v.1.2.2:ℝ):=(by simpa[q06,hm,B_box] using z.2.2.2.1);exact_mod_cast h1
 refine qah i.hN j0 hn ((i.physAdj v).image φ) ?_;intro w hw;obtain ⟨u,hu,rfl⟩:=vl.mp hw;have o:=(q4.mp u.2).2;have h8:=(q4.mp hu).2
 have hb:(i.N:ℤ)<=(φ u).1:=by
  have h1:(i.N:ℝ)<=(u.1.2.2:ℝ):=(by simpa[q06,hm,B_box] using o.2.2.2.1);exact_mod_cast h1
 have ha:(φ u).1<=16*(i.N:ℤ):=by
  have h1:(u.1.2.2:ℝ)<=2*(i.N:ℝ):=(by simpa[q06,hm,B_box] using o.2.2.2.2);have h2:(u.1.2.2:ℤ)<=2*(i.N:ℤ):=(by exact_mod_cast h1);dsimp[φ];omega
 have hg:q21 (φ v) (φ u)=q21 v.1.2 u.1.2:=by unfold q21 φ;ring
 have h4:|q21 (φ v) (φ u)|<=(Bdet:ℤ):=by{
rw[hg];have h1:((|q21 v.1.2 u.1.2|:ℤ):ℝ)<=5120*(i.R:ℝ)*i.D*i.Y:=(by rw[n6];exact h8.2);have h3:((|q21 v.1.2 u.1.2|).toNat:ℤ)=|q21 v.1.2 u.1.2|:=kr (z9 _)
have ho:((|q21 v.1.2 u.1.2|).toNat:ℝ)=((|q21 v.1.2 u.1.2|:ℤ):ℝ):=by
 calc ((|q21 v.1.2 u.1.2|).toNat:ℝ)=(((|q21 v.1.2 u.1.2|).toNat:ℤ):ℝ):=(zd _).symm
  _ = ((|q21 v.1.2 u.1.2|:ℤ):ℝ):=by rw[h3]
have h2:(|q21 v.1.2 u.1.2|).toNat<=Bdet:=Nat.le_floor (by rwa[ho])
have j1:((|q21 v.1.2 u.1.2|).toNat:ℤ)<=(Bdet:ℤ):=(by exact_mod_cast h2);omega}
 exact ⟨hb,ha,h4⟩
·
 have hi:ko (fun u:i.PhysBaseV=>u.1.2) ((i.physAdj v):Set i.PhysBaseV):=by
  intro u1 hq u2 hr heq;have h1:=(q4.mp hq).2.1;have h2:=(q4.mp hr).2.1;exact y3 (yk (h1.trans h2.symm) heq)
 have l:(i.physAdj v).card=((i.physAdj v).image (fun u=>u.1.2)).card:=(rj hi).symm;rw[l];have z:=(q4.mp v.2).2
 have he:1<=⌈i.A_box⌉₊:=by
  have : (0:ℝ)< i.A_box:=i.A_box_pos;exact cf.mpr (by intro h0;have:=e0.mp h0;linarith)
 have ht:(⌈i.A_box⌉₊:ℤ)<=v.1.2.1:=by{
have h2:i.A_box<=(v.1.2.1:ℝ):=(by simpa[q06,hm] using z.2.1);have hl:(0:ℤ)<=v.1.2.1:=(by have : (0:ℝ)<=(v.1.2.1:ℝ):=i.A_box_pos.le.trans h2;exact_mod_cast this);have h6:(v.1.2.1.toNat:ℤ)=v.1.2.1:=kr hl
have h7:(v.1.2.1.toNat:ℝ)=(v.1.2.1:ℝ):=by
 calc (v.1.2.1.toNat:ℝ)=((v.1.2.1.toNat:ℤ):ℝ):=(zd _).symm
  _ = (v.1.2.1:ℝ):=by rw[h6]
have hj:⌈i.A_box⌉₊<=v.1.2.1.toNat:=uk.mpr (by rwa[h7])
have hp:(⌈i.A_box⌉₊:ℤ)<=(v.1.2.1.toNat:ℤ):=(by exact_mod_cast hj);omega}
 refine qah he ht z.1 ((i.physAdj v).image (fun u=>u.1.2)) ?_;intro w hw;obtain ⟨u,hu,rfl⟩:=vl.mp hw;have o:=(q4.mp u.2).2;have h8:=(q4.mp hu).2
 have hb:(⌈i.A_box⌉₊:ℤ)<=u.1.2.1:=by{
have h2:i.A_box<=(u.1.2.1:ℝ):=(by simpa[q06,hm] using o.2.1);have hl:(0:ℤ)<=u.1.2.1:=(by have : (0:ℝ)<=(u.1.2.1:ℝ):=i.A_box_pos.le.trans h2;exact_mod_cast this);have h6:(u.1.2.1.toNat:ℤ)=u.1.2.1:=kr hl
have h7:(u.1.2.1.toNat:ℝ)=(u.1.2.1:ℝ):=by
 calc (u.1.2.1.toNat:ℝ)=((u.1.2.1.toNat:ℤ):ℝ):=(zd _).symm
  _ = (u.1.2.1:ℝ):=by rw[h6]
have hj:⌈i.A_box⌉₊<=u.1.2.1.toNat:=uk.mpr (by rwa[h7])
have hp:(⌈i.A_box⌉₊:ℤ)<=(u.1.2.1.toNat:ℤ):=(by exact_mod_cast hj);omega}
 have ha:u.1.2.1<=16*(⌈i.A_box⌉₊:ℤ):=by
  have h2:(u.1.2.1:ℝ)<=16*i.A_box:=(by simpa[q06,hm] using o.2.2.1);have jt:i.A_box<=(⌈i.A_box⌉₊:ℝ):=Nat.le_ceil _;have h3:(u.1.2.1:ℝ)<=16*(⌈i.A_box⌉₊:ℝ):=(by linarith);exact_mod_cast h3
 have h4:|q21 v.1.2 u.1.2|<=(Bdet:ℤ):=by{
have h1:((|q21 v.1.2 u.1.2|:ℤ):ℝ)<=5120*(i.R:ℝ)*i.D*i.Y:=(by rw[n6];exact h8.2);have h3:((|q21 v.1.2 u.1.2|).toNat:ℤ)=|q21 v.1.2 u.1.2|:=kr (z9 _)
have ho:((|q21 v.1.2 u.1.2|).toNat:ℝ)=((|q21 v.1.2 u.1.2|:ℤ):ℝ):=by
 calc ((|q21 v.1.2 u.1.2|).toNat:ℝ)=(((|q21 v.1.2 u.1.2|).toNat:ℤ):ℝ):=(zd _).symm
  _ = ((|q21 v.1.2 u.1.2|:ℤ):ℝ):=by rw[h3]
have h2:(|q21 v.1.2 u.1.2|).toNat<=Bdet:=Nat.le_floor (by rwa[ho])
have j1:((|q21 v.1.2 u.1.2|).toNat:ℤ)<=(Bdet:ℤ):=(by exact_mod_cast h2);omega}
 exact ⟨hb,ha,h4⟩}
have h6:((i.physAdj v).card:ℝ)<=16*(2*(Bdet:ℝ)+1):=by exact_mod_cast h5
nlinarith}
lemma physAdj_path_zero (i:Mod8bDynCfg) (z:i.PhysState->Prop) [DecidablePred z]
   (v v':i.PhysBaseV) (hr:v' ∉ i.physAdj v) :
   q2c (fun _ : i.PhysState=>i.κ_J)
     (q1l (fun _=>i.κ_J) (qo4 z i.TD) i.R (fun s=>if s.1.1=v then 1 else 0))
     (q1l (fun _=>i.κ_J) (qo4 z i.TD) i.R (fun s=>if s.1.1=v' then 1 else 0))=0:=by
 let A:=qo4 z i.TD;have hj:qoo A=A:=by rw[qpp,i.TD_selfAdj]
 rw[<-qaf (fun _=>i.κ_J) A hj i.R,<-qha,<-two_mul]
 have h1:∀ s t:i.PhysState,A s t≠0->s.1.1.1.1=t.1.1.1.1/\|(q21 s.1.1.1.2 t.1.1.1.2:ℝ)|<=10*i.D*i.Y:=by{
intro s t o;unfold A qo4 TD at o
by_cases hg:z s/\z t
. rw[v8 hg] at o
  by_cases hc:s.1.1.1.1=t.1.1.1.1/\isSwapPair s.1.2 t.1.2/\i.D<=(swapSharedD s.1.2 t.1.2:ℝ)/\(swapSharedD s.1.2 t.1.2:ℝ)<2*i.D/\((swapSharedD s.1.2 t.1.2:ℕ):ℤ) ∣ q21 s.1.1.1.2 t.1.1.1.2
  {
rw[v8 hc] at o;refine ⟨hc.1,?_⟩;set d:=swapSharedD s.1.2 t.1.2;have hb:(0:ℝ)<(d:ℝ):=wc.mpr (swapSharedD_pos s.1.2 t.1.2)
have h8:i.b.ψ (((q21 s.1.1.1.2 t.1.1.1.2/(d:ℤ):ℤ):ℝ)/i.Y)≠0:=by
 intro h0;apply o;unfold q2k;simp[h0]
have h6:|((q21 s.1.1.1.2 t.1.1.1.2/(d:ℤ):ℤ):ℝ)/i.Y| < 5:=by
 by_contra hge;push Not at hge;exact h8 (i.b.h_zero_five _ hge)
obtain ⟨q,hq⟩:=hc.2.2.2.2;have hv:(d:ℤ)≠0:=(by have:=swapSharedD_pos s.1.2 t.1.2;omega);have hn:q21 s.1.1.1.2 t.1.1.1.2/(d:ℤ)=q:=(by rw[hq,d7 _ hv]);rw[hn,fu,wi i.Y_pos,ma i.Y_pos] at h6;have hm:(q21 s.1.1.1.2 t.1.1.1.2:ℝ)=(d:ℝ)*(q:ℝ):=(by exact_mod_cast hq);rw[hm,gk,wi hb];have j0:(d:ℝ)<2*i.D:=hc.2.2.2.1;nlinarith [z9 (q:ℝ),i.Y_pos]}
  . rw[qu hc] at o;exact cy rfl o
. rw[qu hg] at o;exact cy rfl o}
 have h3:∀ (n:ℕ) (s:i.PhysState),q1l (fun _=>i.κ_J) A n (fun u=>if u.1.1=v' then 1 else 0) s≠0->∃ path:Fin (n+1)->i.PhysState,path 0=s/\(path (v5 n)).1.1=v'/\∀ j:Fin n,A (path j.castSucc) (path j.succ)≠0:=by{
intro n
induction n with
| zero=>
  intro s hs;simp only[q1l] at hs;have h9:s.1.1=v':=(by by_contra o;simp[o] at hs);exact ⟨fun _=>s,rfl,h9,fun j=>Fin.elim0 j⟩
| succ n ih=>
  intro s hs;simp only[q1l,q0k] at hs
  have hw:∃ t:i.PhysState,A s t*q1l (fun _=>i.κ_J) A n
     (fun u=>if u.1.1=v' then 1 else 0) t*(i.κ_J:ℂ)≠0:=by
    by_contra hall;push Not at hall;exact hs (qx fun t _=>hall t)
  obtain ⟨t,ht⟩:=hw;have hp:A s t≠0:=fun h0=>ht (by simp[h0])
  have hz:q1l (fun _=>i.κ_J) A n (fun u=>if u.1.1=v' then 1 else 0) t≠0:=
    fun h0=>ht (by simp[h0])
  obtain ⟨p,hf,hi,l⟩:=ih t hz;refine ⟨Fin.cons s p,rfl,by simpa using hi,fun j=>?_⟩
  refine Fin.cases ?_ (fun j'=>?_) j
  . simpa[hf] using hp
  . simpa using l j'}
 unfold q2c;refine qx fun s _=>?_
 by_cases h9:s.1.1=v
 {
by_cases hu:q1l (fun _=>i.κ_J) A (2*i.R) (fun u=>if u.1.1=v' then 1 else 0) s=0
. simp[hu]
. exfalso;obtain ⟨p,hf,hi,l⟩:=h3 (2*i.R) s hu
  have h5:∀ j:Fin (2*i.R+1),(p j).1.1.1.1=v.1.1:=by{
intro j
induction j using Fin.induction with
| zero=>rw[hf,h9]
| succ j ihj=>exact ((h1 _ _ (l j)).1).symm.trans ihj}
  have h2:v'.1.1=v.1.1:=by have:=h5 (v5 (2*i.R));rwa[hi] at this
  have h7:=qni (L:=2*i.R) (X0:=i.A_box)
    (Cdet:=10*(i.h:ℝ)) (S:=i.D*i.Y) i.A_box_pos
    (fun j=>(p j).1.1.vec)
    (fun j=>(q4.mp (p j).1.1.2).2.2.1)
    (fun j=>(q4.mp (p j).1.1.2).2.2.2.1)
    (fun j=>by
     have he:=h1 _ _ (l j);unfold PhysBaseV.vec;rw[<-he.1,q83];push_cast;rw[gk,wi (wc.mpr i.hh)];have : (i.h:ℝ)*|(q21 (p j.castSucc).1.1.1.2 (p j.succ).1.1.1.2:ℝ)|<=(i.h:ℝ)*(10*i.D*i.Y):=q5 he.2 (qf _)
     linarith)
  have h4:|(q21 (p 0).1.1.vec (p (v5 (2*i.R))).1.1.vec:ℝ)| =(i.h:ℝ)*|(q21 v.1.2 v'.1.2:ℝ)|:=by
    rw[hf,h9,hi];unfold PhysBaseV.vec;rw[h2,q83];push_cast;rw[gk,wi (wc.mpr i.hh)]
  rw[h4] at h7;have hy:(0:ℝ)<(i.h:ℝ):=wc.mpr i.hh
  have hd:|(q21 v.1.2 v'.1.2:ℝ)|<=5120*(i.R:ℝ)*i.D*i.Y:=by
    have hl:((2*i.R:ℕ):ℝ)=2*(i.R:ℝ):=(by push_cast;ring);rw[hl] at h7;nlinarith
  exact hr (q4.mpr ⟨qe _,h2,hd⟩)}
 . simp[h9]
end Mod8bDynCfg
def q4y:SmoothBumpData where
 ψ:=q5e
 ψ_hat:=𝓕 q39
 C_hat:=y8 (q7a 2)
 hC_hat:=(wp (q7a 2)).1
 h_even:=qpl
 h_nonneg:=qoz
 h_le_one:=qoy
 h_one_four:=fun _ h=>qbo h
 h_zero_five:=fun _ h=>q8j h
 h_hat_meas:=by{
have hint_f:wl q39 volume:=(g7.comp q8n).integrable_of_hasCompactSupport
 q6x
exact (VectorFourier.fourierIntegral_continuous fi continuous_inner hint_f).aestronglyMeasurable}
 h_hat_decay:=fun v=>by
  have h:=(wp (q7a 2)).2 v;rw[z8 (by positivity),qq,<-z7] at h
  exact h
 h_inv:=qc5
lemma qgk:q9g q4y=q5f:=rfl
lemma qn7:q6u q4y=q4z:=rfl
lemma qow {x h k:ℕ} (hx:1<=x) (J:Finset ℕ) (j:ℤ) :(∑ a∈jx x h k J,if jv j a≠0 then (1:ℝ) else 0)<=4*(2:ℝ)^j*q27 x h k J:=by{
have v:(0:ℝ)<(2:ℝ)^j:=by positivity
calc
 (∑ a∈jx x h k J,if jv j a≠0 then (1:ℝ) else 0)
  <= ∑ a∈jx x h k J,(4*(2:ℝ)^j)*(1/(a:ℝ)):=by{
refine qc fun a _=>?_
by_cases o:jv j a≠0
. rw[v8 o];have i:=q0v o;have l:(0:ℝ)<(a:ℝ):=wc.mpr i.1;rw[pw,lg l];exact i.2.2.le
. rw[qu o];positivity}
 _ = 4*(2:ℝ)^j*∑ a∈jx x h k J,(1/(a:ℝ)):=(qd _ _ _).symm
 _ = 4*(2:ℝ)^j*q27 x h k J:=by rw[q99 hx J]}
lemma qis {x h k:ℕ} (hx:1<=x) (J:Finset ℕ)
  (v:(q0i J k).card=k)
  (l:∀ i∈q0i J k,0< ∑ p∈q02 x h i,(1/(p:ℝ)))
  (j:ℤ) {pMin Vmin:ℝ} (ha:0< pMin) (ht:0< Vmin)
  (hq:∀ i:Fin k,∀ p∈(q3s hx J v l).pool i,pMin<=(p:ℝ))
  (he:∀ i:Fin k,Vmin<=(q3s hx J v l).V i) :
  (q27 x h k J)^(-2:ℝ)*(∑ a∈jx x h k J,∑ b∈jx x h k J,if ¬ qy a b/\jv j a≠0/\jv j b≠0 then (1:ℝ) else 0)<=16*((2:ℝ)^j)^2*((k:ℝ)/(pMin*Vmin)):=by
 let P:=q3s hx J v l;let Y:ℝ:=(2:ℝ)^j;have k2:0< Y:=by dsimp[Y];positivity
 have h8:(∏ i:Fin k,P.V i)=q27 x h k J:=q8r hx J v l;have o:0< q27 x h k J:=h8 ▸ vp fun i _=>P.V_pos i;have ho:=q8g hx J v l;have hl:=q8a P
 have hf :(∑ a∈jx x h k J,∑ b∈jx x h k J,if ¬ qy a b/\jv j a≠0/\jv j b≠0 then (1:ℝ) else 0)<=16*Y^2*∑ t1:(i:Fin k)->q01 P i,∑ t2:(i:Fin k)->q01 P i,if ∃ i0:Fin k,t1 i0=t2 i0 then (∏ i:Fin k,(1/((t1 i).1:ℝ)))*(∏ i:Fin k,(1/((t2 i).1:ℝ)))
      else 0:=by
  rw[ho,ba (fun a _ b _ h=>hl h),qd];refine qc fun t1 _=>?_;rw[ba (fun a _ b _ h=>hl h),qd];refine qc fun t2 _=>?_
  by_cases hc:¬ qy (∏ i:Fin k,(t1 i).1) (∏ i:Fin k,(t2 i).1)/\jv j (∏ i:Fin k,(t1 i).1)≠0/\jv j (∏ i:Fin k,(t2 i).1)≠0
  {
rw[v8 hc]
have h9:∃ i0:Fin k,t1 i0=t2 i0:=by{
have jb:bl (∏ i:Fin k,(t1 i).1) (∏ i:Fin k,(t2 i).1)≠1:=hc.1;obtain ⟨p,hp,ji⟩:=Nat.exists_prime_and_dvd jb;have hz:=ji.trans (g5 _ _);have j0:=ji.trans (yp _ _);obtain ⟨i1,_,u1⟩:=q17 hp qa _ hz;obtain ⟨i2,_,u2⟩:=q17 hp qa _ j0;have j1:p=(t1 i1).1:=(zz hp (P.prime_mem i1 _ (t1 i1).2)).mp u1;have j2:p=(t2 i2).1:=(zz hp (P.prime_mem i2 _ (t2 i2).2)).mp u2
have z:i1=i2:=by
  by_contra hne;exact wr.mp (P.disjoint_pools i1 i2 hne) (t1 i1).2 ((j1.symm.trans j2) ▸ (t2 i2).2)
subst z;exact ⟨i1,y3 (j1.symm.trans j2)⟩}
rw[v8 h9];have hb:=q0v hc.2.1;have hd:=q0v hc.2.2;have u3:(0:ℝ)<((∏ i:Fin k,(t1 i).1:ℕ):ℝ):=wc.mpr hb.1;have uf:(0:ℝ)<((∏ i:Fin k,(t2 i).1:ℕ):ℝ):=wc.mpr hd.1;have h1:(1:ℝ)<=(4*Y)/((∏ i:Fin k,(t1 i).1:ℕ):ℝ):=(lg u3).mpr hb.2.2.le;have h2:(1:ℝ)<=(4*Y)/((∏ i:Fin k,(t2 i).1:ℕ):ℝ):=(lg uf).mpr hd.2.2.le;have hm:=ql h1 h2 wm (by positivity)
rw[zf] at hm;refine hm.trans_eq ?_;simp only[d4,de,bk];ring}
  . rw[qu hc];positivity
 have hg :(∑ t1:(i:Fin k)->q01 P i,∑ t2:(i:Fin k)->q01 P i,if ∃ i0:Fin k,t1 i0=t2 i0 then (∏ i:Fin k,(1/((t1 i).1:ℝ)))*(∏ i:Fin k,(1/((t2 i).1:ℝ))) else 0)<=(q27 x h k J)^2*((k:ℝ)/(pMin*Vmin)):=by{
have hj :(∑ t1:(i:Fin k)->q01 P i,∑ t2:(i:Fin k)->q01 P i,if ∃ i0:Fin k,t1 i0=t2 i0 then (∏ i:Fin k,(1/((t1 i).1:ℝ)))*(∏ i:Fin k,(1/((t2 i).1:ℝ))) else 0)<=∑ i0:Fin k,∑ t1:(i:Fin k)->q01 P i,∑ t2:(i:Fin k)->q01 P i,if t1 i0=t2 i0 then (∏ i:Fin k,(1/((t1 i).1:ℝ)))*(∏ i:Fin k,(1/((t2 i).1:ℝ)))
      else 0:=by
  conv_rhs=>rw[qo]
  have jt:∀ t1:(i:Fin k)->q01 P i,(∑ i0:Fin k,∑ t2:(i:Fin k)->q01 P i,if t1 i0=t2 i0 then (∏ i:Fin k,(1/((t1 i).1:ℝ)))*(∏ i:Fin k,(1/((t2 i).1:ℝ))) else 0)=∑ t2:(i:Fin k)->q01 P i,∑ i0:Fin k,if t1 i0=t2 i0 then (∏ i:Fin k,(1/((t1 i).1:ℝ)))*(∏ i:Fin k,(1/((t2 i).1:ℝ))) else 0:=fun _=>qo;simp_rw[jt];refine qc fun t1 _=>qc fun t2 _=>?_
  by_cases h9:∃ i0:Fin k,t1 i0=t2 i0
  {
rw[v8 h9];obtain ⟨i0,kd⟩:=h9
have h1:=gn
  (f:=fun i:Fin k=>if t1 i=t2 i then (∏ j:Fin k,(1/((t1 j).1:ℝ)))*(∏ j:Fin k,(1/((t2 j).1:ℝ))) else 0)
  (fun _ _=>by split_ifs <;> positivity) (qe i0)
rwa[v8 kd] at h1}
  . rw[qu h9];exact qw fun _ _=>by split_ifs <;> positivity
refine hj.trans ?_
have hu:∀ i0:Fin k,(∑ t1:(i:Fin k)->q01 P i,∑ t2:(i:Fin k)->q01 P i,if t1 i0=t2 i0 then (∏ i:Fin k,(1/((t1 i).1:ℝ)))*(∏ i:Fin k,(1/((t2 i).1:ℝ))) else 0)<=(q27 x h k J)^2*(1/(pMin*Vmin)):=by{
intro i0
have ja :(∑ t1:(i:Fin k)->q01 P i,∑ t2:(i:Fin k)->q01 P i,if t1 i0=t2 i0 then (∏ i:Fin k,(1/((t1 i).1:ℝ)))*(∏ i:Fin k,(1/((t2 i).1:ℝ))) else 0)=∏ i:Fin k,if i=i0 then ∑ p:q01 P i,(1/((p.1:ℝ)^2))
      else (P.V i)^2:=by
  have js:∀ i:Fin k,(if i=i0 then ∑ p:q01 P i,(1/((p.1:ℝ)^2)) else (P.V i)^2)=∑ pq:q01 P i × q01 P i,if i=i0 then (if pq.1=pq.2 then (1/(pq.1.1:ℝ))*(1/(pq.2.1:ℝ)) else 0)
       else (1/(pq.1.1:ℝ))*(1/(pq.2.1:ℝ)):=by
    intro i
    by_cases z:i=i0
    . rw[v8 z];simp_rw[v8 z,yq];refine q6 rfl fun p _=>?_;rw[ak qa p];simp[sq]
    . rw[qu z];simp_rw[qu z,yq];have hr:P.V i=∑ p:q01 P i,(1/(p.1:ℝ)):=(by rw[bv (P.pool i) (fun p=>1/(p:ℝ))];rfl);rw[hr,sq,vj];simp_rw[qd]
  simp_rw[js];rw[dl]
  let e:(((i:Fin k)->q01 P i) × ((i:Fin k)->q01 P i)) ≃
      ((i:Fin k)->q01 P i × q01 P i):=
    { toFun:=fun t i=>(t.1 i,t.2 i)
      invFun:=fun f=>(fun i=>(f i).1,fun i=>(f i).2)
      left_inv:=fun ⟨_,_⟩=>rfl
      right_inv:=fun _=>rfl }
  rw[<-ur,<-sl e];refine q6 rfl fun t _=>?_
  by_cases heq:t.1 i0=t.2 i0
  {
rw[v8 heq,<-zi];refine vx rfl fun i _=>?_
by_cases z:i=i0
. subst z;simp[e,heq]
. simp[e,z]}
  . rw[qu heq];symm;exact ca (qe i0) (by simp[e,heq])
rw[ja]
have h6:(∑ p:q01 P i0,(1/((p.1:ℝ)^2)))<=(1/pMin)*P.V i0:=by
  have hr:P.V i0=∑ p:q01 P i0,(1/(p.1:ℝ)):=(by rw[bv (P.pool i0) (fun p=>1/(p:ℝ))];rfl);rw[hr,qd];refine qc fun p _=>?_;have hn:pMin<=(p.1:ℝ):=hq i0 p.1 p.2;have k1:(0:ℝ)<(p.1:ℝ):=y6 ha hn;rw[sq,<-one_div_mul_one_div];exact q7 (gh ha hn) (by positivity)
have h0 :(∏ i:Fin k,if i=i0 then ∑ p:q01 P i,(1/((p.1:ℝ)^2)) else (P.V i)^2)=(∑ p:q01 P i0,(1/((p.1:ℝ)^2)))*∏ i∈qa.erase i0,(P.V i)^2:=by
  rw[<-dw qa _ (qe i0),v8 rfl];congr 1;refine vx rfl fun i hi=>by rw[qu (gq.mp hi).1]
have h3:(q27 x h k J)^2=(P.V i0)^2*∏ i∈qa.erase i0,(P.V i)^2:=(by rw[<-h8,<-p8,<-dw qa _ (qe i0)]);have h5:0< P.V i0:=P.V_pos i0;have h7:Vmin<=P.V i0:=he i0;have h4:0<=∏ i∈qa.erase i0,(P.V i)^2:=zt fun i _=>z4 _;rw[h0,h3]
calc
  (∑ p:q01 P i0,(1/((p.1:ℝ)^2)))*∏ i∈qa.erase i0,(P.V i)^2
      <= ((1/pMin)*P.V i0)*∏ i∈qa.erase i0,(P.V i)^2:=q7 h6 h4
  _ <=((P.V i0)^2*(1/(pMin*Vmin)))*∏ i∈qa.erase i0,(P.V i)^2:=by{
refine q7 ?_ h4
have h1:(1:ℝ)/pMin<=P.V i0*(1/(pMin*Vmin)):=by
 rw[de,de,mul_inv,wy (pMin⁻¹),<-w8];refine kk (by positivity) ?_
 rw[<-z7];exact (lg ht).mpr h7
calc (1/pMin)*P.V i0<=(P.V i0*(1/(pMin*Vmin)))*P.V i0:=q7 h1 h5.le
 _ = (P.V i0)^2*(1/(pMin*Vmin)):=by ring}
  _ = _:=by ring}
calc
  (∑ i0:Fin k,_)<=∑ _i0:Fin k,(q27 x h k J)^2*(1/(pMin*Vmin)):=qc fun i0 _=>hu i0
  _ = (q27 x h k J)^2*((k:ℝ)/(pMin*Vmin)):=by rw[qz,wj,wn,w4];ring}
 calc
  (q27 x h k J)^(-2:ℝ)*_
      <= (q27 x h k J)^(-2:ℝ)*(16*Y^2*((q27 x h k J)^2*((k:ℝ)/(pMin*Vmin)))):=
        q5 (hf.trans (q5 hg (by positivity))) (by positivity)
  _ = 16*Y^2*((k:ℝ)/(pMin*Vmin)):=by{
rw[show (-2:ℝ)=-((2:ℕ):ℝ) by norm_num,z8 o.le,qq]
field_simp [o.ne']}
lemma qm2 {x h k M N:ℕ} (hx:1<=x) (hh:1<=h) (hM:1<=M) (hN:1<=N)
  (J:Finset ℕ) (o:(q0i J k).card=k)
  (l:∀ i∈q0i J k,0< ∑ p∈q02 x h i,(1/(p:ℝ)))
  (α β:ℕ->ℂ) (j:ℤ) {A0 Cα Cβ pMin Vmin:ℝ}
  (k0:1<=(q3 ((M*N:ℕ):ℝ))^A0)
  (hy:0<=Cα) (hz:0<=Cβ) (hu:0< pMin) (ho:0< Vmin)
  (hl:∀ i:Fin k,∀ p∈(q3s hx J o l).pool i,pMin<=(p:ℝ))
  (hd:∀ i:Fin k,Vmin<=(q3s hx J o l).V i)
  (j1:∀ m∈q8 M (2*M),‖α m‖<=Cα)
  (j2:∀ n∈q8 N (2*N),‖β n‖<=Cβ) :
  let Y:ℝ:=(2:ℝ)^j;let L:ℝ:=q3 ((M*N:ℕ):ℝ)
  ‖((((q27 x h k J)^(-2:ℝ):ℝ)):ℂ)*∑ a∈jx x h k J,∑ b∈jx x h k J,if ¬ qy a b then ∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q5f h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)
      else 0‖<=
    11264*((k:ℝ)/(pMin*Vmin))*((M*N:ℕ):ℝ)*Y*Cα^2*Cβ^2*((L^A0)^2*L^A0)*(1+q3 ((4*(M*N):ℕ):ℝ))^3:=by
 intro Y L;have z:0< Y:=by dsimp[Y];positivity
 have v:0< q27 x h k J:=q8r hx J o l ▸ vp fun i _=>(q3s hx J o l).V_pos i
 have jb:0<=1+q3 ((4*(M*N):ℕ):ℝ):=by
  have h1:(1:ℝ)<=((4*(M*N):ℕ):ℝ):=by exact_mod_cast (by nlinarith:1<=4*(M*N))
  linarith [w7 h1]
 have hv:∀ a∈jx x h k J,∀ b∈jx x h k J,jv j a≠0->jv j b≠0->‖∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q5f h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)‖<=Cα^2*Cβ^2*(8*(L^A0)^2*L^A0/Y)*(22*(4*((M*N:ℕ):ℝ))*(1+q3 ((4*(M*N):ℕ):ℝ))^3):=by{
intro a ha b hb k2 u1;have hf:=q1v hx (Finset.sort_nodup (q0i J k) (·<=·)) a ha;have hg:=q1v hx (Finset.sort_nodup (q0i J k) (·<=·)) b hb;have hp:=q0v k2;have hq:=q0v u1
have h5 :‖∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q5f h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)‖<=∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(Cα^2*Cβ^2*(8*(L^A0)^2*L^A0/Y))*(if (1:ℕ) ∣ r*s/\(h:ℤ) ∣ ((b*m*n:ℤ)-(a*r*s:ℤ))/\
        |((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)|<=5*(h:ℝ)*Y then (1:ℝ) else 0):=by
  refine (zh _ _).trans (qc fun m hm=>(zh _ _).trans (qc fun n hn=>(zh _ _).trans (qc fun r hr=>(zh _ _).trans (qc fun s hs=>?_))));simp only[vn,ve,vb,RCLike.norm_conj];have u2:|jv j a|<=1:=(by rw[vz (q1g j a)];exact q2s j a);have u3:|jv j b|<=1:=(by rw[vz (q1g j b)];exact q2s j b)
  have ht:|jv j a| * |jv j b| * ‖α m‖*‖α r‖*‖β n‖*‖β s‖<=Cα^2*Cβ^2:=by{
have h1:|jv j a| * |jv j b|<=1:=ff u2 (z9 _) u3;have h2:‖α m‖*‖α r‖<=Cα^2:=(by rw[sq];exact ql (j1 m hm) (j1 r hr) (v7 _) hy);have h3:‖β n‖*‖β s‖<=Cβ^2:=(by rw[sq];exact ql (j2 n hn) (j2 s hs) (v7 _) hz)
have h4:(|jv j a| * |jv j b|)*(‖α m‖*‖α r‖)*(‖β n‖*‖β s‖)<=1*Cα^2*Cβ^2:=
 ql (ql h1 h2 (by positivity) wm) h3 (by positivity) (by positivity)
linarith}
  have hH:=qj9 q4y hh k0 z
    ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)
  rw[qgk] at hH
  have h6:((((b*m*n:ℤ)-(a*r*s:ℤ):ℤ):ℝ))=
     ((b*m*n:ℤ)-(a*r*s:ℤ):ℝ):=by push_cast;rfl
  rw[h6] at hH
  have jt:‖q5f h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)‖<=(8*(L^A0)^2*L^A0/Y)*(if (1:ℕ) ∣ r*s/\(h:ℤ) ∣ ((b*m*n:ℤ)-(a*r*s:ℤ))/\
       |((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)|<=5*(h:ℝ)*Y then (1:ℝ) else 0):=by
    simpa only [one_dvd,bg,mul_ite,wh,zk] using hH
  calc
    _ <=(Cα^2*Cβ^2)*((8*(L^A0)^2*L^A0/Y)*(if (1:ℕ) ∣ r*s/\(h:ℤ) ∣ ((b*m*n:ℤ)-(a*r*s:ℤ))/\
        |((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)|<=5*(h:ℝ)*Y then (1:ℝ) else 0)):=
      ql ht jt (v7 _) (by positivity)
    _ = _:=by ring
refine h5.trans ?_;simp_rw[<-qd]
have h8:=qaz (a:=a) (b:=b) (h:=h) (M:=M) (N:=N) (pDiv:=1)
  hh hM hN z hp.2.1.le hq.2.1.le hf.2.2.1 hg.2.2.1 zo
simp only[Nat.divisors_one,x6,b8,Real.sqrt_one,zf,div_one] at h8;have h7:(M:ℝ)*(N:ℝ)=((M*N:ℕ):ℝ):=by push_cast;rfl
rw[h7] at h8;exact q5 h8 (by positivity)}
 rw[vn,ve,vb,wi (wx v _)]
 have h9 :‖∑ a∈jx x h k J,∑ b∈jx x h k J,if ¬ qy a b then ∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q5f h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)
      else 0‖<=
    (∑ a∈jx x h k J,∑ b∈jx x h k J,if ¬ qy a b/\jv j a≠0/\jv j b≠0 then (1:ℝ) else 0)*
    (Cα^2*Cβ^2*(8*(L^A0)^2*L^A0/Y)*(22*(4*((M*N:ℕ):ℝ))*(1+q3 ((4*(M*N):ℕ):ℝ))^3)):=by
  rw[vj];simp_rw[vj];refine (zh _ _).trans (qc fun a ha=>(zh _ _).trans (qc fun b hb=>?_))
  by_cases hi:¬ qy a b
  {
rw[v8 hi]
by_cases he:jv j a≠0/\jv j b≠0
. rw[v8 ⟨hi,he.1,he.2⟩,zf];exact hv a ha b hb he.1 he.2
. rw[qu (fun h'=>he ⟨h'.2.1,h'.2.2⟩),zn]
  have h0:jv j a=0\/jv j b=0:=by tauto
  have hw:(∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q5f h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ))=0:=qx fun _ _=>qx fun _ _=>
    qx fun _ _=>qx fun _ _=>by rcases h0 with h0 | h0 <;> simp[h0]
  rw[hw,gr]}
  . rw[qu hi,qu (fun h'=>hi h'.1),gr,zn]
 have hj:=qis hx J o l j hu ho hl hd
 calc
  (q27 x h k J)^(-2:ℝ)*‖_‖
      <= ((q27 x h k J)^(-2:ℝ)*(∑ a∈jx x h k J,∑ b∈jx x h k J,if ¬ qy a b/\jv j a≠0/\jv j b≠0 then (1:ℝ) else 0))*(Cα^2*Cβ^2*(8*(L^A0)^2*L^A0/Y)*(22*(4*((M*N:ℕ):ℝ))*(1+q3 ((4*(M*N):ℕ):ℝ))^3)):=by{
rw[w8];exact q5 h9 (by positivity)}
  _ <=(16*Y^2*((k:ℝ)/(pMin*Vmin)))*(Cα^2*Cβ^2*(8*(L^A0)^2*L^A0/Y)*(22*(4*((M*N:ℕ):ℝ))*(1+q3 ((4*(M*N):ℕ):ℝ))^3)):=
       q7 hj (by positivity)
  _ = 11264*((k:ℝ)/(pMin*Vmin))*((M*N:ℕ):ℝ)*Y*Cα^2*Cβ^2*((L^A0)^2*L^A0)*(1+q3 ((4*(M*N):ℕ):ℝ))^3:=by field_simp [z.ne'];ring
lemma qiq {x h k M N a b:ℕ} (hx:1<=x) (hh:1<=h) (hM:1<=M) (hN:1<=N)
  (J:Finset ℕ) (α β:ℕ->ℂ) (j:ℤ) {A0 Cα Cβ:ℝ}
  (w0:1<=(q3 ((M*N:ℕ):ℝ))^A0) (h9:0<=Cα) (j1:0<=Cβ)
  (ha:a∈jx x h k J) (hb:b∈jx x h k J)
  (v3:qy a b) (wv:jv j a≠0) (a0:jv j b≠0)
  (k2:∀ m∈q8 M (2*M),‖α m‖<=Cα)
  (kd:∀ n∈q8 N (2*N),‖β n‖<=Cβ)
  (hz:∀ m∈q8 M (2*M),α m≠0->qy m h)
  (j0:∀ n∈q8 N (2*N),β n≠0->qy n h) :
  let Y:ℝ:=(2:ℝ)^j;let L:ℝ:=q3 ((M*N:ℕ):ℝ)
  (∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),‖(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)‖)<=Cα^2*Cβ^2*(4*((4*((M*N:ℕ):ℝ)/Y)*(1+q3 ((4*(M*N):ℕ):ℝ))^3+((4*(M*N):ℕ):ℝ)^(3/4:ℝ)*(1+q3 ((4*(M*N):ℕ):ℝ))^2)+(8*(L^A0)^2*L^A0/Y)*(88*((M*N:ℕ):ℝ)*(1+q3 ((4*(M*N):ℕ):ℝ))^3)):=by
 intro Y L;have l:0< Y:=by dsimp[Y];positivity
 have v:=q1v hx (Finset.sort_nodup (q0i J k) (·<=·)) a ha;have z:=q1v hx (Finset.sort_nodup (q0i J k) (·<=·)) b hb;have i:=q0v wv;have o:=q0v a0;let Qtop:ℕ:=⌊((4*M*N+h:ℕ):ℝ)/Y⌋₊+1
 have bb:∀ m∈q8 M (2*M),∀ n∈q8 N (2*N),∀ r∈q8 M (2*M),∀ s∈q8 N (2*N),‖(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)‖<=(∑ q∈q9 1 Qtop,if m*n+h=a*q/\r*s+h=b*q then ‖α m‖*‖α r‖*‖β n‖*‖β s‖ else 0)+(Cα^2*Cβ^2*(8*(L^A0)^2*L^A0/Y))*(if (1:ℕ) ∣ r*s/\(h:ℤ) ∣ ((b*m*n:ℤ)-(a*r*s:ℤ))/\
        |((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)|<=5*(h:ℝ)*Y then (1:ℝ) else 0):=by
  intro m hm n hn r hr s hs
  have hy:=q89 hh l (A0:=A0) (L:=L)
   (t:=(b*m*n:ℤ)-(a*r*s:ℤ)) (a:=(a:ℤ)) (b:=(b:ℤ))
   (by exact_mod_cast i.2.1.le) (by exact_mod_cast i.2.2.le)
   (by exact_mod_cast o.2.1.le) (by exact_mod_cast o.2.2.le)
  have hi:q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)=(if (b*m*n:ℤ)-(a*r*s:ℤ)=(h:ℤ)*((a:ℤ)-(b:ℤ)) then (1:ℂ) else 0) - q5f h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ):=r4 hy.symm
  have uv:‖q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)‖<=(if (b*m*n:ℤ)-(a*r*s:ℤ)=(h:ℤ)*((a:ℤ)-(b:ℤ)) then (1:ℝ) else 0)+‖q5f h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)‖:=by{
rw[hi];refine (nf _ _).trans (zb ?_ zo)
split_ifs <;> simp}
  have ab:|jv j a|<=1:=by rw[vz (q1g j a)];exact q2s j a
  have b0:|jv j b|<=1:=by rw[vz (q1g j b)];exact q2s j b
  have h1:|jv j a| * |jv j b|<=1:=ff ab (z9 _) b0
  have ho :(‖α m‖*‖α r‖*‖β n‖*‖β s‖)*(if (b*m*n:ℤ)-(a*r*s:ℤ)=(h:ℤ)*((a:ℤ)-(b:ℤ)) then (1:ℝ) else 0)<=∑ q∈q9 1 Qtop,if m*n+h=a*q/\r*s+h=b*q then ‖α m‖*‖α r‖*‖β n‖*‖β s‖ else 0:=by{
by_cases hdet:(b*m*n:ℤ)-(a*r*s:ℤ)=(h:ℤ)*((a:ℤ)-(b:ℤ))
. rw[v8 hdet,wh];obtain ⟨q0,k1,bi⟩:=(qek i.1 o.1 v3).mpr hdet;have va:=qr.mp hm;have vc:=qr.mp hn
  have hj:1<=q0:=by{
by_contra h0;push Not at h0;have : q0=0:=by omega
subst this;simp at k1;omega}
  have hv:q0<=Qtop:=by{
dsimp[Qtop];refine (Nat.le_floor ?_).trans (Nat.le_succ _);rw[wd l];have jt:a*q0<=4*M*N+h:=(by rw[<-k1];nlinarith [va.2,vc.2])
calc (q0:ℝ)*Y<=(q0:ℝ)*(a:ℝ):=q5 i.2.1.le (qf _)
  _ = ((a*q0:ℕ):ℝ):=by rw[zj];ring
  _ <=((4*M*N+h:ℕ):ℝ):=by exact_mod_cast jt}
  have hu:=gn
   (f:=fun q=>if m*n+h=a*q/\r*s+h=b*q then ‖α m‖*‖α r‖*‖β n‖*‖β s‖ else 0)
   (fun _ _=>by split_ifs <;> positivity) (qk.mpr ⟨hj,hv⟩)
  rwa[v8 ⟨k1,bi⟩] at hu
. rw[qu hdet,zk];exact qw fun _ _=>by split_ifs <;> positivity}
  have hg :(‖α m‖*‖α r‖*‖β n‖*‖β s‖)*‖q5f h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)‖<=(Cα^2*Cβ^2*(8*(L^A0)^2*L^A0/Y))*(if (1:ℕ) ∣ r*s/\(h:ℤ) ∣ ((b*m*n:ℤ)-(a*r*s:ℤ))/\
          |((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)|<=5*(h:ℝ)*Y then (1:ℝ) else 0):=by
   have jb:‖α m‖*‖α r‖*‖β n‖*‖β s‖<=Cα^2*Cβ^2:=by{
have h2:‖α m‖*‖α r‖<=Cα^2:=(by rw[sq];exact ql (k2 m hm) (k2 r hr) (v7 _) h9);have h3:‖β n‖*‖β s‖<=Cβ^2:=(by rw[sq];exact ql (kd n hn) (kd s hs) (v7 _) j1)
calc ‖α m‖*‖α r‖*‖β n‖*‖β s‖=(‖α m‖*‖α r‖)*(‖β n‖*‖β s‖):=by ring
 _ <=Cα^2*Cβ^2:=ql h2 h3 (by positivity) (z4 _)}
   have hH:=qj9 q4y hh w0 l
     ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)
   rw[qgk] at hH
   have h6:((((b*m*n:ℤ)-(a*r*s:ℤ):ℤ):ℝ))=
      ((b*m*n:ℤ)-(a*r*s:ℤ):ℝ):=by push_cast;rfl
   rw[h6] at hH
   have vw:‖q5f h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)‖<=(8*(L^A0)^2*L^A0/Y)*(if (1:ℕ) ∣ r*s/\(h:ℤ) ∣ ((b*m*n:ℤ)-(a*r*s:ℤ))/\
           |((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)|<=5*(h:ℝ)*Y then (1:ℝ) else 0):=by
     simpa only [one_dvd,bg,mul_ite,wh,zk] using hH
   calc
     _ <=(Cα^2*Cβ^2)*((8*(L^A0)^2*L^A0/Y)*(if (1:ℕ) ∣ r*s/\(h:ℤ) ∣ ((b*m*n:ℤ)-(a*r*s:ℤ))/\
            |((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)|<=5*(h:ℝ)*Y then (1:ℝ) else 0)):=
        ql jb vw (v7 _) (by positivity)
     _ = _:=by ring
  simp only[vn,ve,vb,RCLike.norm_conj]
  calc
   |jv j a| * |jv j b| * ‖α m‖*‖α r‖*‖β n‖*‖β s‖*‖q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)‖
      <= 1*(‖α m‖*‖α r‖*‖β n‖*‖β s‖)*((if (b*m*n:ℤ)-(a*r*s:ℤ)=(h:ℤ)*((a:ℤ)-(b:ℤ)) then (1:ℝ) else 0)+‖q5f h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)‖):=by{
have h7:|jv j a| * |jv j b| * ‖α m‖*‖α r‖*‖β n‖*‖β s‖<=1*(‖α m‖*‖α r‖*‖β n‖*‖β s‖):=by{
have : |jv j a| * |jv j b| * ‖α m‖*‖α r‖*‖β n‖*‖β s‖=
  (|jv j a| * |jv j b|)*(‖α m‖*‖α r‖*‖β n‖*‖β s‖):=by ring
rw[this];exact q7 h1 (by positivity)}
exact ql h7 uv (v7 _) (by positivity)}
   _ = (‖α m‖*‖α r‖*‖β n‖*‖β s‖)*(if (b*m*n:ℤ)-(a*r*s:ℤ)=(h:ℤ)*((a:ℤ)-(b:ℤ)) then (1:ℝ) else 0)+(‖α m‖*‖α r‖*‖β n‖*‖β s‖)*
        ‖q5f h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)‖:=by ring
   _ <=_:=zb ho hg
 have h5 :(∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),‖(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)‖)<=(∑ q∈q9 1 Qtop,(∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),if m*n+h=a*q then ‖α m‖*‖β n‖ else 0)*(∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),if r*s+h=b*q then ‖α r‖*‖β s‖ else 0))+(Cα^2*Cβ^2*(8*(L^A0)^2*L^A0/Y))*(∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),if (1:ℕ) ∣ r*s/\(h:ℤ) ∣ ((b*m*n:ℤ)-(a*r*s:ℤ))/\
           |((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)|<=5*(h:ℝ)*Y then (1:ℝ) else 0):=by
  have h1 :(∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),‖(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)‖)<=(∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(∑ q∈q9 1 Qtop,if m*n+h=a*q/\r*s+h=b*q then ‖α m‖*‖α r‖*‖β n‖*‖β s‖ else 0))+(Cα^2*Cβ^2*(8*(L^A0)^2*L^A0/Y))*(∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),if (1:ℕ) ∣ r*s/\(h:ℤ) ∣ ((b*m*n:ℤ)-(a*r*s:ℤ))/\
            |((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)|<=5*(h:ℝ)*Y then (1:ℝ) else 0):=by
   have h0 :(∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),‖(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)‖)<=∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),((∑ q∈q9 1 Qtop,if m*n+h=a*q/\r*s+h=b*q then ‖α m‖*‖α r‖*‖β n‖*‖β s‖ else 0)+(Cα^2*Cβ^2*(8*(L^A0)^2*L^A0/Y))*(if (1:ℕ) ∣ r*s/\(h:ℤ) ∣ ((b*m*n:ℤ)-(a*r*s:ℤ))/\
             |((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)|<=5*(h:ℝ)*Y then (1:ℝ) else 0)):=
     qc fun m hm=>qc fun n hn=>qc fun r hr=>qc fun s hs=>bb m hm n hn r hr s hs
   refine h0.trans_eq ?_;simp_rw[zc,<-qd]
  refine h1.trans_eq (qt (·+_) ?_)
  have c3:∀ (f:ℕ->ℕ->ℕ->ℕ->ℕ->ℝ),(∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),∑ q∈q9 1 Qtop,f m n r s q)=∑ q∈q9 1 Qtop,∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),f m n r s q:=fun f=>by
   have w1:∀ m n r,(∑ s∈q8 N (2*N),∑ q∈q9 1 Qtop,f m n r s q)=∑ q∈q9 1 Qtop,∑ s∈q8 N (2*N),f m n r s q:=fun _ _ _=>qo;have w2:∀ m n,(∑ r∈q8 M (2*M),∑ q∈q9 1 Qtop,∑ s∈q8 N (2*N),f m n r s q)=∑ q∈q9 1 Qtop,∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),f m n r s q:=fun _ _=>qo;have wt:∀ m,(∑ n∈q8 N (2*N),∑ q∈q9 1 Qtop,∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),f m n r s q)=∑ q∈q9 1 Qtop,∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),f m n r s q:=fun _=>qo;simp_rw[w1,w2,wt];exact qo
  rw[c3];refine q6 rfl fun q _=>?_;rw[vj];refine q6 rfl fun m _=>?_;rw[vj];refine q6 rfl fun n _=>?_;rw[qd];refine q6 rfl fun r _=>?_;rw[qd];refine q6 rfl fun s _=>?_
  by_cases hu:m*n+h=a*q <;> by_cases ug:r*s+h=b*q <;> simp[hu,ug] ; ring
 let Bdiv:ℝ:=4*((4*((M*N:ℕ):ℝ)/Y)*(1+q3 ((4*(M*N):ℕ):ℝ))^3+((4*(M*N):ℕ):ℝ)^(3/4:ℝ)*(1+q3 ((4*(M*N):ℕ):ℝ))^2)
 have uf:0<=Bdiv:=by
  have h1:(1:ℝ)<=((4*(M*N):ℕ):ℝ):=by exact_mod_cast (by nlinarith:1<=4*(M*N))
  have:=w7 h1;dsimp[Bdiv];positivity
 let cnt (ℓ q:ℕ):ℝ:=∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),if m*n+h=ℓ*q then ‖α m‖*‖β n‖ else 0
 have h4:∀ ℓ:ℕ,1<=ℓ->Y<=(ℓ:ℝ)->qy ℓ h->(∑ q∈q9 1 Qtop,(cnt ℓ q)^2)<=(Cα*Cβ)^2*Bdiv:=by{
intro ℓ u1 u2 hp;let Qgood:=(q9 1 Qtop).filter (fun q=>h< ℓ*q/\ℓ*q<=4*(M*N)+h/\qy (ℓ*q-h) h)
have k0:∀ q∈q9 1 Qtop,(cnt ℓ q)^2<=if q∈Qgood then (Cα*Cβ)^2*(((ℓ*q-h).divisors.card:ℝ))^2 else 0:=by{
intro q hq
by_cases hw:q∈Qgood
. rw[v8 hw,<-b6]
  have he:cnt ℓ q<=Cα*Cβ*((ℓ*q-h).divisors.card:ℝ):=by{
let Pairs:=((q8 M (2*M)) ×ˢ (q8 N (2*N))).filter (fun mn=>mn.1*mn.2+h=ℓ*q);have up:cnt ℓ q=∑ mn∈Pairs,‖α mn.1‖*‖β mn.2‖:=(by dsimp[cnt,Pairs];rw[wb,y4])
have h8:Pairs.card<=(ℓ*q-h).divisors.card:=by{
refine zy (fun mn:ℕ × ℕ=>mn.1) (fun mn hmn=>?_) (fun p1 h1 p2 h2 hEq=>?_)
. have h1:=q4.mp (zx.mp hmn);have h2:=v9.mp h1.1;have d1:1<=mn.1:=(by have:=(qr.mp h2.1).1;omega);have c4:=(q4.mp hw).2;rw[zx,ww];dsimp only;exact ⟨⟨mn.2,by omega⟩,by omega⟩
. dsimp only at hEq;have hu:=(q4.mp (zx.mp h1)).2;have ug:=(q4.mp (zx.mp h2)).2;have b4:0< p1.1:=(by have:=(qr.mp (v9.mp (q4.mp (zx.mp h1)).1).1).1;omega);have j2:p1.1*p1.2=p2.1*p2.2:=(by omega);rw[hEq] at j2;exact yk hEq (yc (hEq ▸ b4) j2)}
rw[up]
calc
  (∑ mn∈Pairs,‖α mn.1‖*‖β mn.2‖)<=∑ _mn∈Pairs,(Cα*Cβ):=qc fun mn hmn=>by
    have hm:=v9.mp (q4.mp hmn).1;exact ql (k2 mn.1 hm.1) (kd mn.2 hm.2) (v7 _) h9
  _ = (Pairs.card:ℝ)*(Cα*Cβ):=by simp
  _ <=((ℓ*q-h).divisors.card:ℝ)*(Cα*Cβ):=
     q7 (by exact_mod_cast h8) (qs h9 j1)
  _ = Cα*Cβ*((ℓ*q-h).divisors.card:ℝ):=by ring}
  have js:0<=cnt ℓ q:=qw fun _ _=>qw fun _ _=>by split_ifs <;> positivity
  exact qp js he 2
. rw[qu hw]
  have h0:cnt ℓ q=0:=qx fun m hm=>qx fun n hn=>by{
split_ifs with hEq
. by_cases hZ:α m=0\/β n=0
  . rcases hZ with h0 | h0 <;> simp[h0]
  {
push Not at hZ;exfalso;apply hw
have va:=qr.mp hm;have vc:=qr.mp hn;refine q4.mpr ⟨hq,by nlinarith,by nlinarith,?_⟩
have v1:ℓ*q-h=m*n:=(by omega);rw[v1];exact (hz m hm hZ.1).mul_left (j0 n hn hZ.2)}
. rfl}
  rw[h0];norm_num}
calc
 (∑ q∈q9 1 Qtop,(cnt ℓ q)^2)
    <= ∑ q∈q9 1 Qtop,if q∈Qgood then (Cα*Cβ)^2*(((ℓ*q-h).divisors.card:ℝ))^2 else 0:=qc k0
 _ = (Cα*Cβ)^2*∑ q∈Qgood,(((ℓ*q-h).divisors.card:ℝ))^2:=by{
rw[<-wb,qd];congr 1;ext q;simp only[Qgood,q4];tauto}
 _ <=(Cα*Cβ)^2*Bdiv:=q5 (qbp u1 hh (yf hM hN) l u2 hp Qtop) (z4 _)}
 have hl:(∑ q∈q9 1 Qtop,cnt a q*cnt b q)<=Cα^2*Cβ^2*Bdiv:=by{
have a4:=d9 (q9 1 Qtop) (cnt a) (cnt b);have vs:=h4 a v.1 i.2.1.le v.2.2.1;have vt:=h4 b z.1 o.2.1.le z.2.2.1
have js:0<=∑ q∈q9 1 Qtop,cnt a q*cnt b q:=qw fun q _=>qs
   (qw fun _ _=>qw fun _ _=>by split_ifs <;> positivity)
   (qw fun _ _=>qw fun _ _=>by split_ifs <;> positivity)
have c2:(∑ q∈q9 1 Qtop,cnt a q*cnt b q)^2<=(Cα^2*Cβ^2*Bdiv)^2:=by
 have hm:=ql vs vt (qw fun _ _=>z4 _) (by positivity)
 calc (∑ q∈q9 1 Qtop,cnt a q*cnt b q)^2<=_:=a4
   _ <=((Cα*Cβ)^2*Bdiv)*((Cα*Cβ)^2*Bdiv):=hm
   _ = (Cα^2*Cβ^2*Bdiv)^2:=by ring
exact (sq_le_sq₀ js (by positivity)).mp c2}
 have hf:=qaz (a:=a) (b:=b) (h:=h) (M:=M) (N:=N) (pDiv:=1)
  hh hM hN l i.2.1.le o.2.1.le v.2.2.1 z.2.2.1 zo
 simp only[Nat.divisors_one,x6,b8,Real.sqrt_one,zf,div_one] at hf;have hd:(M:ℝ)*(N:ℝ)=((M*N:ℕ):ℝ):=by push_cast;rfl
 rw[hd] at hf;refine h5.trans ?_;have h2:=q5 hf (by positivity:0<=Cα^2*Cβ^2*(8*(L^A0)^2*L^A0/Y))
 calc
  (∑ q∈q9 1 Qtop,cnt a q*cnt b q)+_
     <= Cα^2*Cβ^2*Bdiv+(Cα^2*Cβ^2*(8*(L^A0)^2*L^A0/Y))*(22*(4*((M*N:ℕ):ℝ))*(1+q3 ((4*(M*N):ℕ):ℝ))^3):=
      by exact zb hl h2
  _ = _:=by dsimp[Bdiv];ring
lemma qix (A:Finset ℕ) (W:ℕ) (J:ℕ) (V:ℝ) (hV:0< V) :
  let Tuples:=Fin J->{ p:ℕ // p∈A };let good:Tuples->Prop:=fun t=>Function.Injective (fun l=>(t l).1)/\∀ l,¬ ((t l).1 ∣ W)
  (((J.factorial:ℝ)*V^(-(J:ℝ)))*∑ S∈(A.filter (fun p=>¬ (p ∣ W))).powersetCard J,(1:ℝ)/((∏ p∈S,p:ℕ):ℝ))=
  ∑ t:Tuples,if good t then ∏ l:Fin J,(1:ℝ)/(((t l).1:ℝ)*V) else 0:=by
 intro Tuples good;let A':Finset ℕ:=A.filter (fun p=>¬ (p ∣ W));let GoodFin:Finset Tuples:=qa.filter fun t=>good t;have z :(∑ t:Tuples,if good t then ∏ l:Fin J,(1:ℝ)/(((t l).1:ℝ)*V) else 0)=∑ t∈GoodFin,∏ l:Fin J,(1:ℝ)/(((t l).1:ℝ)*V):=by rw[wb]
 rw[z];let i:Tuples->Finset ℕ:=fun t=>qa.image (fun l:Fin J=>(t l).1)
 have h9:∀ t∈GoodFin,i t∈A'.powersetCard J:=by{
intro t ht;have hg:=(q4.mp ht).2;rw[qh];refine ⟨fun p hp=>?_,?_⟩
. obtain ⟨l,_,rfl⟩:=vl.mp hp;exact q4.mpr ⟨(t l).2,hg.2 l⟩
. rw[sn _ hg.1,wj,wn]}
 rw[<-mj h9,qd];refine q6 rfl fun S hS=>?_;obtain ⟨h8,h6⟩:=qh.mp hS
 have v:∀ t∈GoodFin.filter (fun t=>i t=S),(∏ l:Fin J,(1:ℝ)/(((t l).1:ℝ)*V))=V^(-(J:ℝ))*((1:ℝ)/((∏ p∈S,p:ℕ):ℝ)):=by{
intro t ht;have hg:=(q4.mp (q4.mp ht).1).2;have h3:i t=S:=(q4.mp ht).2;have h2:(∏ l:Fin J,(t l).1)=∏ p∈S,p:=by rw[<-h3];exact (aj (f:=id) (g:=fun l:Fin J=>(t l).1) fun a _ b _ h=>hg.1 h).symm
have hd:(∏ l:Fin J,(1:ℝ)/(((t l).1:ℝ)*V))=(∏ _l:Fin J,V⁻¹)*(∏ l:Fin J,((t l).1:ℝ)⁻¹):=by
  rw[<-zi];refine vx rfl fun l _=>by rw[de,mul_inv,wy]
have h4:(∏ l:Fin J,((t l).1:ℝ)⁻¹)=((∏ p∈S,p:ℕ):ℝ)⁻¹:=by rw[bk,<-d4,h2]
rw[hd,zr,wj,wn,h4,z8 hV.le,qq,de,inv_pow]}
 rw[q6 rfl v,qz,w4]
 have o:(GoodFin.filter (fun t=>i t=S)).card=J.factorial:=by{
have h0:Fintype.card ↥S=J:=by rw[lu,h6]
have h1:Fintype.card (Fin J ≃ ↥S)=J.factorial:=by{
rw[Fintype.card_congr (Equiv.equivCongr (Equiv.refl (Fin J))
 (Fintype.equivOfCardEq (by rw[wn,h0])).symm),
 uq,wn]}
rw[<-h1,<-wj]
refine cz (fun (t:Tuples) (ht:t∈GoodFin.filter (fun t=>i t=S))=>
  let hg:=(q4.mp (q4.mp ht).1).2;let h3:i t=S:=(q4.mp ht).2
  Equiv.ofBijective (fun l:Fin J=>(⟨(t l).1,h3 ▸ ch _ (qe l)⟩:↥S))
   ((Fintype.bijective_iff_injective_and_card _).mpr ⟨fun a b h=>hg.1 (qt (Subtype.val:↥S->ℕ) h),
    by rw[wn,h0]⟩)) ?_ ?_ ?_
. intro _ _;exact qe _
. intro t1 _ t2 _ heq
  funext l
  exact y3 (qt (fun (e:Fin J ≃ ↥S)=>(e l).1) heq)
. intro e _
  let t:Tuples:=fun l=>
   let val:=(e l).1;have he:val∈S:=(e l).2
   ⟨val,(q4.mp (h8 he)).1⟩
  have h5:good t:=by
   refine ⟨fun a b h=>e.injective (y3 h),fun l=>?_⟩;exact (q4.mp (h8 (e l).2)).2
  have h7:i t=S:=by{
ext p;simp only[i,t,vl,qe,bg];constructor
. rintro ⟨l,rfl⟩;exact (e l).2
. intro hp;exact ⟨e.symm ⟨p,hp⟩,qt Subtype.val (e.apply_symm_apply ⟨p,hp⟩)⟩}
  refine ⟨t,q4.mpr ⟨q4.mpr ⟨qe _,h5⟩,h7⟩,?_⟩;ext l;rfl}
 rw[o];ring
lemma qdn {k J:ℕ} (P:PrimePoolData k) (W:ℕ) :
  let Tuples:=(i:Fin k)->Fin J->q01 P i;let wt:Tuples->ℝ:=fun tup=>∏ i:Fin k,∏ l:Fin J,(1:ℝ)/(((tup i l).1:ℝ)*P.V i);let goodTup:Tuples->Prop:=fun tup=>(∀ i:Fin k,Function.Injective (fun l:Fin J=>(tup i l).1))/\(∀ i:Fin k,∀ l:Fin J,¬ ((tup i l).1 ∣ W));let Unord:=(i:Fin k)->{ S:Finset ℕ // S∈((P.pool i).filter (fun p=>¬ (p ∣ W))).powersetCard J }
  (((J.factorial:ℝ)^k*(∏ i:Fin k,P.V i)^(-(J:ℝ)))*∑ S:Unord,(1:ℝ)/((∏ i:Fin k,∏ p∈(S i).1,p:ℕ):ℝ))=
  ∑ tup:Tuples,if goodTup tup then wt tup else 0:=by
 intro Tuples wt goodTup Unord
 have z:(∏ i:Fin k,P.V i)^(-(J:ℝ))=∏ i:Fin k,(P.V i)^(-(J:ℝ)):=by
  have h3:0< ∏ i:Fin k,P.V i:=vp fun i _=>P.V_pos i;rw[z8 h3.le,qq,<-p8,<-bk];refine vx rfl fun i _=>by rw[z8 (P.V_pos i).le,qq]
 have v:((J.factorial:ℝ)^k)=∏ _i:Fin k,(J.factorial:ℝ):=by simp
 have h0 :(((J.factorial:ℝ)^k*(∏ i:Fin k,P.V i)^(-(J:ℝ)))*∑ S:Unord,(1:ℝ)/((∏ i:Fin k,∏ p∈(S i).1,p:ℕ):ℝ))=∏ i:Fin k,(((J.factorial:ℝ)*(P.V i)^(-(J:ℝ)))*∑ S∈((P.pool i).filter (fun p=>¬ (p ∣ W))).powersetCard J,(1:ℝ)/((∏ p∈S,p:ℕ):ℝ)):=by{
have o :(∑ S:Unord,(1:ℝ)/((∏ i:Fin k,∏ p∈(S i).1,p:ℕ):ℝ))=∏ i:Fin k,∑ S∈((P.pool i).filter (fun p=>¬ (p ∣ W))).powersetCard J,(1:ℝ)/((∏ p∈S,p:ℕ):ℝ):=by
 have h4:(∑ S:Unord,(1:ℝ)/((∏ i:Fin k,∏ p∈(S i).1,p:ℕ):ℝ))=∑ S:Unord,∏ i:Fin k,(1:ℝ)/((∏ p∈(S i).1,p:ℕ):ℝ):=by
  refine q6 rfl fun S _=>?_;simp only[d4,de,bk]
 rw[h4,<-dl (fun i (S:{ S:Finset ℕ // S∈((P.pool i).filter (fun p=>¬ (p ∣ W))).powersetCard J })=>(1:ℝ)/((∏ p∈S.1,p:ℕ):ℝ))];refine vx rfl fun i _=>bv _ (fun S=>(1:ℝ)/((∏ p∈S,p:ℕ):ℝ))
rw[o,v,z,<-zi,<-zi]}
 rw[h0]
 have h5:∀ i:Fin k,(((J.factorial:ℝ)*(P.V i)^(-(J:ℝ)))*∑ S∈((P.pool i).filter (fun p=>¬ (p ∣ W))).powersetCard J,(1:ℝ)/((∏ p∈S,p:ℕ):ℝ))=∑ t:Fin J->q01 P i,if Function.Injective (fun l=>(t l).1)/\∀ l,¬ ((t l).1 ∣ W) then ∏ l:Fin J,(1:ℝ)/(((t l).1:ℝ)*P.V i)
    else 0:=fun i=>qix (P.pool i) W J (P.V i) (P.V_pos i)
 simp_rw[h5];rw[dl];refine q6 rfl fun tup _=>?_
 by_cases hg:goodTup tup
 . rw[v8 hg];refine vx rfl fun i _=>by rw[v8 ⟨hg.1 i,hg.2 i⟩]
 . rw[qu hg];have h2:∃ i:Fin k,¬ (Function.Injective (fun l=>(tup i l).1)/\∀ l,¬ ((tup i l).1 ∣ W)):=(by by_contra hall;push Not at hall;exact hg ⟨fun i=>(hall i).1,fun i=>(hall i).2⟩);obtain ⟨i0,h6⟩:=h2;apply ca (qe i0);exact qu h6
lemma qcn (i:Mod8bDynCfg) {u y:ℕ}
  (hr:i.A_box<=(u:ℝ)) (hp:(u:ℝ)<=16*i.A_box)
  (hu:i.B_box<=(y:ℝ)) (ht:(y:ℝ)<=2*i.B_box)
  (hd:qy u y)
  (o:if i.leftMode then qy u i.h else qy y i.h) :
  ∃! v:i.PhysBaseV,v∈i.physGoodV/\v.vec=((u:ℤ),(y:ℤ)):=by
 have:NeZero i.h:=⟨by have:=i.hh;omega⟩
 have hv:(i.h:ℤ)≠0:=by have:=i.hh;omega
 have j0:∃ lv:Fin i.h × (ℤ × ℤ),q06 i.leftMode i.h lv.1.1 lv.2=((u:ℤ),(y:ℤ))/\Int.gcd lv.2.1 lv.2.2=1:=by{
cases hm:i.leftMode with
| false=>
 simp only[hm,Bool.false_eq_true,↓reduceIte] at o;have h0:IsUnit (y:ZMod i.h):=(ya y i.h).mpr o;let h7:ZMod i.h:=(u:ZMod i.h)*(h0.unit⁻¹:ZMod i.h);let lam:Fin i.h:=⟨h7.val,ZMod.val_lt h7⟩;have hg:(lam.1:ZMod i.h)*(y:ZMod i.h)=(u:ZMod i.h):=(by dsimp[lam,h7];rw[yl,w8,s9 _ h0,wh]);have he:(i.h:ℤ) ∣ (u:ℤ)-(lam.1:ℤ)*(y:ℤ):=(by rw[<-ze];push_cast;rw[hg,ks]);obtain ⟨q,hq⟩:=he;refine ⟨(lam,(q,(y:ℤ))),?_,?_⟩
 . unfold q06;simp only[Bool.false_eq_true,↓reduceIte];ext <;> dsimp ; linarith
 {
have h8:Int.gcd q (y:ℤ) ∣ bl u y:=by
 have hi:(Int.gcd q (y:ℤ):ℤ) ∣ q:=az _ _;have hj:(Int.gcd q (y:ℤ):ℤ) ∣ (y:ℤ):=al _ _
 have hw:(Int.gcd q (y:ℤ):ℤ) ∣ (u:ℤ):=by
  have : (u:ℤ)=(i.h:ℤ)*q+(lam.1:ℤ)*(y:ℤ):=(by linarith);rw[this];exact dvd_add (yb hi _) (yb hj _)
 exact bo (yz.mp hw) (yz.mp hj)
rw[hd.gcd_eq_one] at h8;exact sy.mp h8}
| true=>
 simp only[hm,↓reduceIte] at o;have h0:IsUnit (u:ZMod i.h):=(ya u i.h).mpr o;let h7:ZMod i.h:=(y:ZMod i.h)*(h0.unit⁻¹:ZMod i.h);let lam:Fin i.h:=⟨h7.val,ZMod.val_lt h7⟩;have hg:(lam.1:ZMod i.h)*(u:ZMod i.h)=(y:ZMod i.h):=(by dsimp[lam,h7];rw[yl,w8,s9 _ h0,wh]);have he:(i.h:ℤ) ∣ (y:ℤ)-(lam.1:ℤ)*(u:ℤ):=(by rw[<-ze];push_cast;rw[hg,ks]);obtain ⟨q,hq⟩:=he;refine ⟨(lam,((u:ℤ),q)),?_,?_⟩
 . unfold q06;simp only[↓reduceIte];ext <;> dsimp ; linarith
 {
have h8:Int.gcd (u:ℤ) q ∣ bl u y:=by
 have hi:(Int.gcd (u:ℤ) q:ℤ) ∣ (u:ℤ):=az _ _;have hj:(Int.gcd (u:ℤ) q:ℤ) ∣ q:=al _ _
 have hy:(Int.gcd (u:ℤ) q:ℤ) ∣ (y:ℤ):=by
  have : (y:ℤ)=(lam.1:ℤ)*(u:ℤ)+(i.h:ℤ)*q:=(by linarith);rw[this];exact dvd_add (yb hi _) (yb hj _)
 exact bo (yz.mp hi) (yz.mp hy)
rw[hd.gcd_eq_one] at h8;exact sy.mp h8}}
 obtain ⟨lv,h3,ha⟩:=j0
 have hf:lv∈i.physBaseVFinset:=
  i.mem_physBaseVFinset_of_box lv ha (by rw[h3];exact_mod_cast hr)
   (by rw[h3];exact_mod_cast hp) (by rw[h3];exact_mod_cast hu)
   (by rw[h3];exact_mod_cast ht)
 let v0:i.PhysBaseV:=⟨lv,hf⟩;have l:v0.vec=((u:ℤ),(y:ℤ)):=h3
 have hb:v0∈i.physGoodV:=by
  rw[Mod8bDynCfg.physGoodV,q4];refine ⟨qe _,?_⟩;simp only[l,Int.natAbs_natCast];exact ⟨hd,o⟩
 refine ⟨v0,⟨hb,l⟩,fun v ⟨hv_good,hv_vec⟩=>?_⟩
 have h9:v.1.1=v0.1.1:=by{
apply y7
cases hm:i.leftMode with
| false=>
 simp only[hm,Bool.false_eq_true,↓reduceIte] at o;have h0:IsUnit (y:ZMod i.h):=(ya y i.h).mpr o
 have hn:(v.1.1.1:ZMod i.h)*(y:ZMod i.h)=(u:ZMod i.h):=by
   have h1:=qt (fun z:ℤ × ℤ=>(z.1:ZMod i.h)) hv_vec;have h2:=qt (fun z:ℤ × ℤ=>(z.2:ZMod i.h)) hv_vec;unfold Mod8bDynCfg.PhysBaseV.vec q06 at h1 h2;simp only[hm,Bool.false_eq_true,↓reduceIte] at h1 h2;push_cast at h1 h2;simp only[gy,zn,m7] at h1;rw[<-h2];exact h1
 have ho:(v0.1.1.1:ZMod i.h)*(y:ZMod i.h)=(u:ZMod i.h):=by
   have h1:=qt (fun z:ℤ × ℤ=>(z.1:ZMod i.h)) l;have h2:=qt (fun z:ℤ × ℤ=>(z.2:ZMod i.h)) l;unfold Mod8bDynCfg.PhysBaseV.vec q06 at h1 h2;simp only[hm,Bool.false_eq_true,↓reduceIte] at h1 h2;push_cast at h1 h2;simp only[gy,zn,m7] at h1;rw[<-h2];exact h1
 have hz:=h0.mul_right_cancel (hn.trans ho.symm);rw[<-g4 v.1.1.2,<-g4 v0.1.1.2,hz]
| true=>
 simp only[hm,↓reduceIte] at o;have h0:IsUnit (u:ZMod i.h):=(ya u i.h).mpr o
 have hn:(v.1.1.1:ZMod i.h)*(u:ZMod i.h)=(y:ZMod i.h):=by
   have h1:=qt (fun z:ℤ × ℤ=>(z.1:ZMod i.h)) hv_vec;have h2:=qt (fun z:ℤ × ℤ=>(z.2:ZMod i.h)) hv_vec;unfold Mod8bDynCfg.PhysBaseV.vec q06 at h1 h2;simp only[hm,↓reduceIte] at h1 h2;push_cast at h1 h2;simp only[gy,zn,dk] at h2;rw[<-h1];exact h2
 have ho:(v0.1.1.1:ZMod i.h)*(u:ZMod i.h)=(y:ZMod i.h):=by
   have h1:=qt (fun z:ℤ × ℤ=>(z.1:ZMod i.h)) l;have h2:=qt (fun z:ℤ × ℤ=>(z.2:ZMod i.h)) l;unfold Mod8bDynCfg.PhysBaseV.vec q06 at h1 h2;simp only[hm,↓reduceIte] at h1 h2;push_cast at h1 h2;simp only[gy,zn,dk] at h2;rw[<-h1];exact h2
 have hz:=h0.mul_right_cancel (hn.trans ho.symm);rw[<-g4 v.1.1.2,<-g4 v0.1.1.2,hz]}
 have hl:v.1.2=v0.1.2:=by{
have h6:v.vec=v0.vec:=hv_vec.trans l.symm;unfold Mod8bDynCfg.PhysBaseV.vec q06 at h6;rw[h9] at h6
cases hm:i.leftMode
. simp only[hm,Bool.false_eq_true,↓reduceIte,Prod.mk.injEq] at h6;have h1:=h6.1;have h2:=h6.2;rw[h2] at h1;exact yk (d6 hv (by linarith)) h2
. simp only[hm,↓reduceIte,Prod.mk.injEq] at h6;have h1:=h6.1;have h2:=h6.2;rw[h1] at h2;exact yk h1 (d6 hv (by linarith))}
 exact y3 (yk h9 hl)
lemma qh3 (i:Mod8bDynCfg) {v o:i.PhysBaseV}
   (hv:v∈i.physGoodV) (ha:o∈i.physGoodV) :
   v.1.1=o.1.1<->(i.h:ℤ) ∣ q21 v.vec o.vec:=by
 have:NeZero i.h:=⟨by have:=i.hh;omega⟩
 constructor
 . intro heq;unfold Mod8bDynCfg.PhysBaseV.vec;rw[heq,q83];exact v6 _ _
 {
intro h7;have l:(q21 v.vec o.vec:ZMod i.h)=0:=(ze _ i.h).mpr h7;have h1:=(q4.mp hv).2;have h2:=(q4.mp ha).2;have h8:=v.vec_pos;have h9:=o.vec_pos;apply y7
cases hm:i.leftMode with
| false=>
 simp only[hm,Bool.false_eq_true,↓reduceIte] at h1 h2
 have h5:IsUnit (v.vec.2:ZMod i.h):=by{
have z:(v.vec.2:ZMod i.h)=(v.vec.2.natAbs:ZMod i.h):=by
 have : (v.vec.2.natAbs:ℤ)=v.vec.2:=g8 h8.2.le
 calc (v.vec.2:ZMod i.h)=((v.vec.2.natAbs:ℤ):ZMod i.h):=by rw[this]
  _ = (v.vec.2.natAbs:ZMod i.h):=zd _
rw[z];exact (ya _ _).mpr h1.2}
 have h6:IsUnit (o.vec.2:ZMod i.h):=by{
have z:(o.vec.2:ZMod i.h)=(o.vec.2.natAbs:ZMod i.h):=by
 have : (o.vec.2.natAbs:ℤ)=o.vec.2:=g8 h9.2.le
 calc (o.vec.2:ZMod i.h)=((o.vec.2.natAbs:ℤ):ZMod i.h):=by rw[this]
  _ = (o.vec.2.natAbs:ZMod i.h):=zd _
rw[z];exact (ya _ _).mpr h2.2}
 have h3:(v.vec.1:ZMod i.h)=(v.1.1.1:ZMod i.h)*(v.vec.2:ZMod i.h):=by
  unfold Mod8bDynCfg.PhysBaseV.vec q06;simp only[hm,Bool.false_eq_true,↓reduceIte];push_cast;simp[]
 have h4:(o.vec.1:ZMod i.h)=(o.1.1.1:ZMod i.h)*(o.vec.2:ZMod i.h):=by
  unfold Mod8bDynCfg.PhysBaseV.vec q06;simp only[hm,Bool.false_eq_true,↓reduceIte];push_cast;simp[]
 unfold q21 at l;push_cast at l;rw[h3,h4] at l;have h0:((v.1.1.1:ZMod i.h)-(o.1.1.1:ZMod i.h))*((v.vec.2:ZMod i.h)*(o.vec.2:ZMod i.h))=0:=(by linear_combination l);have hz:(v.1.1.1:ZMod i.h)=(o.1.1.1:ZMod i.h):=mz.mp ((h5.mul h6).mul_left_eq_zero.mp h0);rw[<-g4 v.1.1.2,<-g4 o.1.1.2,hz]
| true=>
 simp only[hm,↓reduceIte] at h1 h2
 have h5:IsUnit (v.vec.1:ZMod i.h):=by{
have z:(v.vec.1:ZMod i.h)=(v.vec.1.natAbs:ZMod i.h):=by
 have : (v.vec.1.natAbs:ℤ)=v.vec.1:=g8 h8.1.le
 calc (v.vec.1:ZMod i.h)=((v.vec.1.natAbs:ℤ):ZMod i.h):=by rw[this]
  _ = (v.vec.1.natAbs:ZMod i.h):=zd _
rw[z];exact (ya _ _).mpr h1.2}
 have h6:IsUnit (o.vec.1:ZMod i.h):=by{
have z:(o.vec.1:ZMod i.h)=(o.vec.1.natAbs:ZMod i.h):=by
 have : (o.vec.1.natAbs:ℤ)=o.vec.1:=g8 h9.1.le
 calc (o.vec.1:ZMod i.h)=((o.vec.1.natAbs:ℤ):ZMod i.h):=by rw[this]
  _ = (o.vec.1.natAbs:ZMod i.h):=zd _
rw[z];exact (ya _ _).mpr h2.2}
 have h3:(v.vec.2:ZMod i.h)=(v.1.1.1:ZMod i.h)*(v.vec.1:ZMod i.h):=by
  unfold Mod8bDynCfg.PhysBaseV.vec q06;simp only[hm,↓reduceIte];push_cast;simp[]
 have h4:(o.vec.2:ZMod i.h)=(o.1.1.1:ZMod i.h)*(o.vec.1:ZMod i.h):=by
  unfold Mod8bDynCfg.PhysBaseV.vec q06;simp only[hm,↓reduceIte];push_cast;simp[]
 unfold q21 at l;push_cast at l;rw[h3,h4] at l;have h0:((o.1.1.1:ZMod i.h)-(v.1.1.1:ZMod i.h))*((v.vec.1:ZMod i.h)*(o.vec.1:ZMod i.h))=0:=(by linear_combination l);have hz:(v.1.1.1:ZMod i.h)=(o.1.1.1:ZMod i.h):=(mz.mp ((h5.mul h6).mul_left_eq_zero.mp h0)).symm;rw[<-g4 v.1.1.2,<-g4 o.1.1.2,hz]}
lemma qay (l:Mod8bDynCfg) (c:l.PhysPrimeTuple) (m:ℕ)
  (o:∀ i:Fin l.k,∀ p∈l.P.pool i,¬ (p ∣ m)) :
  (∀ i:Fin l.k,(l.P.pool i).filter (· ∣ l.cProd c*m)=(c i).1)/\
  l.activeDivProd (l.cProd c*m)=l.cProd c:=by
 have h1:∀ i:Fin l.k,(l.P.pool i).filter (· ∣ l.cProd c*m)=(c i).1:=by{
intro i;ext p;have z:=(qh.mp (c i).2).1;simp only[q4];constructor
. rintro ⟨hp_pool,hdvd⟩;have hp:vm p:=l.P.prime_mem i p hp_pool
  rcases hp.dvd_mul.mp hdvd with hpc | hpm
  {
unfold Mod8bDynCfg.cProd at hpc;obtain ⟨j,_,hj⟩:=q17 hp qa _ hpc;obtain ⟨q,hq,h3⟩:=q17 hp (c j).1 _ hj;have v:=(qh.mp (c j).2).1 hq;have heq:p=q:=(zz hp (l.P.prime_mem j q v)).mp h3
have h2:i=j:=by
 by_contra hne;exact wr.mp (l.P.disjoint_pools i j hne) hp_pool (heq ▸ v)
subst h2;rwa[heq]}
  . exact cy hpm (o i p hp_pool)
. intro hpc;refine ⟨z hpc,fr ?_ m⟩;unfold Mod8bDynCfg.cProd;exact dvd_trans (vr _ hpc) (vr _ (qe i))}
 refine ⟨h1,?_⟩;change (∏ i:Fin l.k,∏ p∈(l.P.pool i).filter (· ∣ l.cProd c*m),p)=∏ i:Fin l.k,∏ p∈(c i).1,p;exact vx rfl fun i _=>by rw[h1 i]
private lemma q8p (l:Mod8bDynCfg) {i v2:l.PhysBaseV}
  (h1:i∈l.physGoodV) (h2:v2∈l.physGoodV) (heq:i.vec=v2.vec):i=v2:=by
 have h5:=i.vec_pos;have v:((i.vec.1.natAbs:ℕ):ℤ)=i.vec.1:=g8 h5.1.le;have h0:((i.vec.2.natAbs:ℕ):ℤ)=i.vec.2:=g8 h5.2.le;have z:i.vec=((i.vec.1.natAbs:ℤ),(i.vec.2.natAbs:ℤ)):=yk v.symm h0.symm;have h3:=(q4.mp i.2).2;have h4:=(q4.mp h1).2
 have o:l.A_box<=(i.vec.1.natAbs:ℝ)/\(i.vec.1.natAbs:ℝ)<=16*l.A_box/\l.B_box<=(i.vec.2.natAbs:ℝ)/\(i.vec.2.natAbs:ℝ)<=2*l.B_box:=by{
have h7:(i.vec.1.natAbs:ℝ)=(i.vec.1:ℝ):=by
 calc (i.vec.1.natAbs:ℝ)=(((i.vec.1.natAbs:ℕ):ℤ):ℝ):=(zd _).symm
  _ = (i.vec.1:ℝ):=by rw[v]
have h8:(i.vec.2.natAbs:ℝ)=(i.vec.2:ℝ):=by
 calc (i.vec.2.natAbs:ℝ)=(((i.vec.2.natAbs:ℕ):ℤ):ℝ):=(zd _).symm
  _ = (i.vec.2:ℝ):=by rw[h0]
rw[h7,h8];exact ⟨h3.2.1,h3.2.2.1,h3.2.2.2.1,h3.2.2.2.2⟩}
 obtain ⟨vU,_,h6⟩:=qcn l o.1 o.2.1 o.2.2.1 o.2.2.2 h4.1 h4.2;exact (h6 i ⟨h1,z⟩).trans (h6 v2 ⟨h2,heq.symm.trans z⟩).symm
private abbrev qbr (cfg:Mod8bDynCfg):=((i:Fin cfg.k)->q01 cfg.P i) × ((i:Fin cfg.k)->q01 cfg.P i) ×
 ((i:Fin cfg.k)->Finset ℕ) × ℕ × ℕ × ℕ × ℕ
private def q7r (cfg:Mod8bDynCfg) (x:qbr cfg):Prop:=
 let ta:=x.1;let tb:=x.2.1;let S:=x.2.2.1;let m:=x.2.2.2.1;let n:=x.2.2.2.2.1;let r:=x.2.2.2.2.2.1;let s:=x.2.2.2.2.2.2;let a:=∏ i:Fin cfg.k,(ta i).1;let b:=∏ i:Fin cfg.k,(tb i).1;let d:=∏ i:Fin cfg.k,∏ p∈S i,p
 qy a b/\
 (∀ i:Fin cfg.k,S i∈((cfg.P.pool i).filter (fun p=>¬ (p ∣ a*b))).powersetCard cfg.J_aux)/\
 cfg.D<=(d:ℝ)/\(d:ℝ)<2*cfg.D/\
 m∈q8 cfg.M (2*cfg.M)/\n∈q8 cfg.N (2*cfg.N)/\
 r∈q8 cfg.M (2*cfg.M)/\s∈q8 cfg.N (2*cfg.N)/\
 jv cfg.j a≠0/\jv cfg.j b≠0/\
 cfg.α m≠0/\cfg.α r≠0/\cfg.β n≠0/\cfg.β s≠0/\
 (cfg.h:ℤ) ∣ ((b*m*n:ℤ)-(a*r*s:ℤ))/\
 |((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)| < 5*(cfg.h:ℝ)*cfg.Y
private def qhr (cfg:Mod8bDynCfg):Finset (qbr cfg):=(qa ×ˢ qa ×ˢ (Fintype.piFinset fun i:Fin cfg.k=>(cfg.P.pool i).powersetCard cfg.J_aux) ×ˢ q8 cfg.M (2*cfg.M) ×ˢ q8 cfg.N (2*cfg.N) ×ˢ q8 cfg.M (2*cfg.M) ×ˢ q8 cfg.N (2*cfg.N)).filter (q7r cfg)
private def qd2 (cfg:Mod8bDynCfg) (x:qbr cfg):ℂ:=
 let ta:=x.1;let tb:=x.2.1;let S:=x.2.2.1;let m:=x.2.2.2.1;let n:=x.2.2.2.2.1;let r:=x.2.2.2.2.2.1;let s:=x.2.2.2.2.2.2;let a:=∏ i:Fin cfg.k,(ta i).1;let b:=∏ i:Fin cfg.k,(tb i).1;let d:=∏ i:Fin cfg.k,∏ p∈S i,p;let cPad:ℝ:=((cfg.J_aux.factorial:ℝ)^cfg.k)*(cfg.V_tot^(-(cfg.J_aux:ℝ)));let cV2:ℂ:=((cfg.V_tot^(-2:ℝ):ℝ):ℂ)
 cV2*((cPad*((1:ℝ)/(d:ℝ)):ℝ):ℂ)*(jv cfg.j a:ℂ)*(jv cfg.j b:ℂ)*cfg.α m*starRingEnd ℂ (cfg.α r)*cfg.β n*starRingEnd ℂ (cfg.β s)*q6u cfg.b cfg.h cfg.A0 cfg.L cfg.Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)
private def qe2 (cfg:Mod8bDynCfg):Finset (cfg.PhysState × cfg.PhysState):=qa.filter fun st=>cfg.fD st.1≠0/\cfg.fD st.2≠0/\st.1.1.1.1.1=st.2.1.1.1.1/\Mod8bDynCfg.isSwapPair st.1.1.2 st.2.1.2/\cfg.D<=(Mod8bDynCfg.swapSharedD st.1.1.2 st.2.1.2:ℝ)/\(Mod8bDynCfg.swapSharedD st.1.1.2 st.2.1.2:ℝ)<2*cfg.D/\((Mod8bDynCfg.swapSharedD st.1.1.2 st.2.1.2:ℕ):ℤ) ∣ q21 st.1.1.1.1.2 st.2.1.1.1.2/\jv cfg.j (Mod8bDynCfg.swapDiffProd st.2.1.2 st.1.1.2)≠0/\jv cfg.j (Mod8bDynCfg.swapDiffProd st.1.1.2 st.2.1.2)≠0/\
 |(q21 st.1.1.1.1.2 st.2.1.1.1.2/(Mod8bDynCfg.swapSharedD st.1.1.2 st.2.1.2:ℤ):ℝ)| < 5*cfg.Y
private lemma qiw (l:Mod8bDynCfg)
   (v:∀ i:Fin l.k,∀ p∈l.P.pool i,p<=q1n l.x)
   (h0j:5*l.Y<(q1n l.x:ℝ))
   (k1:∀ m∈q8 l.M (2*l.M),l.α m≠0->m.Coprime l.h/\∀ p∈m.primeFactors,q1n l.x< p)
   (k2:∀ n∈q8 l.N (2*l.N),l.β n≠0->n.Coprime l.h/\∀ p∈n.primeFactors,q1n l.x< p)
   (x:qbr l) (hx:x∈qhr l) :
   ∃ st:l.PhysState × l.PhysState,st∈qe2 l/\
     let ta:=x.1;let tb:=x.2.1;let S:=x.2.2.1;let m:=x.2.2.2.1;let n:=x.2.2.2.2.1;let r:=x.2.2.2.2.2.1;let s:=x.2.2.2.2.2.2;let a:=∏ i:Fin l.k,(ta i).1;let b:=∏ i:Fin l.k,(tb i).1;let d:=∏ i:Fin l.k,∏ p∈S i,p
     st.1.1.1.vec=(((b*d*m:ℕ):ℤ),(s:ℤ))/\
     st.2.1.1.vec=(((a*d*r:ℕ):ℤ),(n:ℤ))/\
     (∀ i:Fin l.k,(st.1.1.2 i).1=insert (tb i).1 (S i))/\
     (∀ i:Fin l.k,(st.2.1.2 i).1=insert (ta i).1 (S i))/\
     (l.κ_J:ℂ)*starRingEnd ℂ (l.fD st.1)*l.TD st.1 st.2*l.fD st.2*(l.κ_J:ℂ)/(l.D:ℂ)=qd2 l x:=by
 have vi:=l.D_pos;have h06:=l.Y_pos;have ht:=l.V_tot_pos;have h00:=l.κ_J_pos;have hw:(0:ℝ)<(l.h:ℝ):=wc.mpr l.hh;have hh0:(l.h:ℤ)≠0:=by have:=l.hh;omega
 have u1:(0:ℝ)<((l.J_aux+1:ℕ):ℝ):=by positivity
 let h03:ℝ:=((l.J_aux.factorial:ℝ)^l.k)*(l.V_tot^(-(l.J_aux:ℝ)));let cV2:ℂ:=((l.V_tot^(-2:ℝ):ℝ):ℂ)
 have d3:∀ d:ℕ,0< d->(((l.κ_J:ℂ)*((1/l.κ_J:ℝ):ℂ)*((1/(((l.J_aux+1:ℕ):ℝ)^l.k):ℝ):ℂ)*((l.D/(d:ℝ):ℝ):ℂ)*((1/l.V_tot:ℝ):ℂ)*(l.κ_J:ℂ))/(l.D:ℂ))=cV2*((h03*((1:ℝ)/(d:ℝ)):ℝ):ℂ):=by{
intro d hd;have h5:(0:ℝ)<(d:ℝ):=wc.mpr hd;dsimp only[cV2,h03,Mod8bDynCfg.κ_J]
rw[show (-2:ℝ)=-((2:ℕ):ℝ) by norm_num,z8 ht.le,qq,
  z8 ht.le,qq,z8 ht.le,qq]
have h0u:((l.J_aux+1).factorial:ℝ)=((l.J_aux+1:ℕ):ℝ)*(l.J_aux.factorial:ℝ):=(by rw[Nat.factorial_succ];push_cast;ring);rw[h0u,b6,pow_succ];have h0h:(l.κ_J:ℂ)≠0:=(by exact_mod_cast h00.ne');have h0l:(l.D:ℂ)≠0:=(by exact_mod_cast vi.ne');have h0s:(d:ℂ)≠0:=(by exact_mod_cast h5.ne');have h0n:(l.V_tot:ℂ)≠0:=(by exact_mod_cast ht.ne');have h0m:(((l.J_aux+1:ℕ):ℂ))≠0:=(by exact_mod_cast u1.ne');have h05:(((l.J_aux+1:ℕ):ℝ))≠0:=u1.ne';push_cast;field_simp [h0h,h0l,h0s,h0n,h0m,h05,ht.ne']}
 have o:∀ {m:ℕ},1<=m->(∀ p∈m.primeFactors,q1n l.x< p)->∀ i:Fin l.k,∀ p∈l.P.pool i,¬ (p ∣ m):=by{
intro m hm1 hmR i p hp h0t;have uf:p∈m.primeFactors:=gu.mpr ⟨l.P.prime_mem i p hp,h0t,by omega⟩
have h1:=hmR p uf;have h2:=v i p hp;omega}
 have h6:∀ (ta tb:(i:Fin l.k)->q01 l.P i) {m n r s:ℕ},1<=m->1<=n->qy (∏ i,(ta i).1) (∏ i,(tb i).1)->(∀ p∈m.primeFactors,q1n l.x< p)->(∀ p∈n.primeFactors,q1n l.x< p)->(((∏ i,(tb i).1)*m*n:ℤ)-((∏ i,(ta i).1)*r*s:ℤ))≠0:=by{
intro ta tb m n r s hm1 hn1 u2 hmR hnR heq;have h0:Fin l.k:=⟨0,l.hk⟩;set p0:=(ta h0).1;have hp0:vm p0:=l.P.prime_mem h0 p0 (ta h0).2;have j0:p0 ∣ ∏ i,(ta i).1:=vr _ (qe h0)
have c4:(∏ i,(tb i).1)*m*n=(∏ i,(ta i).1)*r*s:=by{
have hz:(((∏ i,(tb i).1)*m*n:ℕ):ℤ)=(((∏ i,(ta i).1)*r*s:ℕ):ℤ):=by
  rw[zj,zj,zj,zj];exact mz.mp heq
exact_mod_cast hz}
have kd:p0 ∣ (∏ i,(tb i).1)*m*n:=(by rw[c4];exact fr (fr j0 r) s);have ug:¬ (p0 ∣ ∏ i,(tb i).1):=fun h=>hp0.not_dvd_one (u2.gcd_eq_one ▸ bo j0 h)
rcases hp0.dvd_mul.mp kd with hbm | hn_d
. rcases hp0.dvd_mul.mp hbm with hb_d | hm_d
  . exact ug hb_d
  . exact o hm1 hmR h0 p0 (ta h0).2 hm_d
. exact o hn1 hnR h0 p0 (ta h0).2 hn_d}
 rcases x with ⟨ta,tb,S,m,n,r,s⟩
 have hv:=(q4.mp hx).2;dsimp only[q7r] at hv
 rcases hv with ⟨u2,hS_pc,hd_lo,hd_hi,hmI,hnI,hrI,hsI,haE,hbE,hαm,hαr,hβn,hβs,hdvdH,hlt5⟩
 set a:=∏ i:Fin l.k,(ta i).1;set b:=∏ i:Fin l.k,(tb i).1;set d:=∏ i:Fin l.k,∏ p∈S i,p;have vu:=q0v haE;have w0:=q0v hbE;have z:=k1 m hmI hαm;have hb:=k1 r hrI hαr;have ha:=k2 n hnI hβn;have up:=k2 s hsI hβs;have hm1:1<=m:=by have:=(qr.mp hmI).1;omega
 have hn1:1<=n:=by have:=(qr.mp hnI).1;omega
 have hr1:1<=r:=by have:=(qr.mp hrI).1;omega
 have hs1:1<=s:=by have:=(qr.mp hsI).1;omega
 have h5:0< d:=vp fun i _=>vp fun p hp=>(l.P.prime_mem i p (q4.mp ((qh.mp (hS_pc i)).1 hp)).1).pos;have bb:a.Coprime l.h:=pg fun i _=>l.hPoolCopH i _ (ta i).2;have c1:b.Coprime l.h:=pg fun i _=>l.hPoolCopH i _ (tb i).2;have u3:d.Coprime l.h:=pg fun i _=>pg fun p hp=>l.hPoolCopH i p (q4.mp ((qh.mp (hS_pc i)).1 hp)).1
 have w1:qy (b*d) s:=by{
apply ce;intro p hp h13 hps;have h1b:q1n l.x< p:=up.2 p (gu.mpr ⟨hp,hps,by omega⟩)
rcases hp.dvd_mul.mp h13 with hpb | hpd
. obtain ⟨i,_,hi⟩:=q17 hp qa _ hpb;have heq:=(zz hp (l.P.prime_mem i _ (tb i).2)).mp hi;have:=v i _ (tb i).2;omega
. obtain ⟨i,_,hi⟩:=q17 hp qa _ hpd;obtain ⟨q,hq,hpq⟩:=q17 hp (S i) _ hi;have d1:=(q4.mp ((qh.mp (hS_pc i)).1 hq)).1;have heq:=(zz hp (l.P.prime_mem i q d1)).mp hpq;have:=v i q d1;omega}
 have vw:qy (a*d) n:=by{
apply ce;intro p hp h12 hpn;have h1a:q1n l.x< p:=ha.2 p (gu.mpr ⟨hp,hpn,by omega⟩)
rcases hp.dvd_mul.mp h12 with hpa | hpd
. obtain ⟨i,_,hi⟩:=q17 hp qa _ hpa;have heq:=(zz hp (l.P.prime_mem i _ (ta i).2)).mp hi;have:=v i _ (ta i).2;omega
. obtain ⟨i,_,hi⟩:=q17 hp qa _ hpd;obtain ⟨q,hq,hpq⟩:=q17 hp (S i) _ hi;have d1:=(q4.mp ((qh.mp (hS_pc i)).1 hq)).1;have heq:=(zz hp (l.P.prime_mem i q d1)).mp hpq;have:=v i q d1;omega}
 have c3:qy m s:=by{
apply ce;intro p hp hpm hps;have wt:q1n l.x< p:=z.2 p (gu.mpr ⟨hp,hpm,by omega⟩)
have cv:=h6 ta tb (r:=r) (s:=s) hm1 hn1 u2 z.2 ha.2
have j2:(p:ℤ) ∣ ((b*m*n:ℤ)-(a*r*s:ℤ)):=dvd_sub (fr (yb (yz.mpr hpm) _) _)
    (yb (yz.mpr hps) _)
have j1:p.Coprime l.h:=ce fun q hq hqp hqh=>hq.not_dvd_one
    (z.1.gcd_eq_one ▸ bo (hqp.trans hpm) hqh)
obtain ⟨qH,hn⟩:=hdvdH
have hj:(p:ℤ) ∣ qH:=by
  rw[hn] at j2;exact (km.mpr (by simpa using j1)).dvd_of_dvd_mul_left j2
have wv:qH≠0:=fun h0=>cv (by rw[hn,h0,zk])
have hg:p<=qH.natAbs:=g6 (a9.mpr wv) (yz.mp (f7.mpr hj))
have h0g:(qH.natAbs:ℝ)<5*l.Y:=by{
have h1:((l.h:ℤ)*qH:ℝ)=((b*m*n:ℤ)-(a*r*s:ℤ):ℝ):=by have:=qt (Int.cast (R:=ℝ)) hn.symm;simpa using this
have h2:(l.h:ℝ)*|(qH:ℝ)| < 5*(l.h:ℝ)*l.Y:=by{
calc (l.h:ℝ)*|(qH:ℝ)| = |((l.h:ℤ)*qH:ℝ)|:=by{
push_cast;rw[gk,wi hw]}
 _ = |((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)|:=by rw[h1]
 _ < 5*(l.h:ℝ)*l.Y:=hlt5}
have h3:(qH.natAbs:ℝ)=|(qH:ℝ)|:=(by rw[<-zd,lb,n6]);nlinarith}
have g1:(q1n l.x:ℝ)<(p:ℝ):=(by exact_mod_cast wt);have g2:(p:ℝ)<=(qH.natAbs:ℝ):=(by exact_mod_cast hg);linarith}
 have d2:qy r n:=by{
apply ce;intro p hp hpr hpn;have wt:q1n l.x< p:=hb.2 p (gu.mpr ⟨hp,hpr,by omega⟩)
have cv:=h6 ta tb (r:=r) (s:=s) hm1 hn1 u2 z.2 ha.2
have j2:(p:ℤ) ∣ ((b*m*n:ℤ)-(a*r*s:ℤ)):=dvd_sub (yb (yz.mpr hpn) _)
    (fr (yb (yz.mpr hpr) _) _)
have j1:p.Coprime l.h:=ce fun q hq hqp hqh=>hq.not_dvd_one
    (hb.1.gcd_eq_one ▸ bo (hqp.trans hpr) hqh)
obtain ⟨qH,hn⟩:=hdvdH
have hj:(p:ℤ) ∣ qH:=by
  rw[hn] at j2;exact (km.mpr (by simpa using j1)).dvd_of_dvd_mul_left j2
have wv:qH≠0:=fun h0=>cv (by rw[hn,h0,zk])
have hg:p<=qH.natAbs:=g6 (a9.mpr wv) (yz.mp (f7.mpr hj))
have h0g:(qH.natAbs:ℝ)<5*l.Y:=by{
have h1:((l.h:ℤ)*qH:ℝ)=((b*m*n:ℤ)-(a*r*s:ℤ):ℝ):=by have:=qt (Int.cast (R:=ℝ)) hn.symm;simpa using this
have h2:(l.h:ℝ)*|(qH:ℝ)| < 5*(l.h:ℝ)*l.Y:=by{
calc (l.h:ℝ)*|(qH:ℝ)| = |((l.h:ℤ)*qH:ℝ)|:=by{
push_cast;rw[gk,wi hw]}
 _ = |((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)|:=by rw[h1]
 _ < 5*(l.h:ℝ)*l.Y:=hlt5}
have h3:(qH.natAbs:ℝ)=|(qH:ℝ)|:=(by rw[<-zd,lb,n6]);nlinarith}
have g1:(q1n l.x:ℝ)<(p:ℝ):=(by exact_mod_cast wt);have g2:(p:ℝ)<=(qH.natAbs:ℝ):=(by exact_mod_cast hg);linarith}
 have ho:l.A_box<=((b*d*m:ℕ):ℝ)/\((b*d*m:ℕ):ℝ)<=16*l.A_box/\l.B_box<=(s:ℝ)/\(s:ℝ)<=2*l.B_box:=by{
have hmB:=qr.mp hmI;have hsB:=qr.mp hsI;have h0w:(l.M:ℝ)<=(m:ℝ):=(by exact_mod_cast hmB.1.le);have h0x:(m:ℝ)<=2*(l.M:ℝ):=(by exact_mod_cast hmB.2);have h17:(l.N:ℝ)<=(s:ℝ):=(by exact_mod_cast hsB.1.le);have h18:(s:ℝ)<=2*(l.N:ℝ):=(by exact_mod_cast hsB.2);have h0r:l.Y<=(b:ℝ):=w0.2.1.le;have h0q:(b:ℝ)<=4*l.Y:=w0.2.2.le;unfold Mod8bDynCfg.A_box Mod8bDynCfg.B_box;refine ⟨?_,?_,h17,h18⟩
. rw[zj,zj]
  have h1:l.D*l.Y<=(b:ℝ)*(d:ℝ):=by{
calc l.D*l.Y=l.Y*l.D:=wy _ _
 _ <=(b:ℝ)*(d:ℝ):=ql h0r hd_lo vi.le (qf _)}
  exact ql h1 h0w (qf _) (qs (qf _) (qf _))
. rw[zj,zj]
  have h1:(b:ℝ)*(d:ℝ)<=8*l.D*l.Y:=
    (ql h0q hd_hi.le (qf _) (by positivity)).trans_eq (by ring)
  exact (ql h1 h0x (qf _) (by positivity)).trans_eq (by ring)}
 have hr:l.A_box<=((a*d*r:ℕ):ℝ)/\((a*d*r:ℕ):ℝ)<=16*l.A_box/\l.B_box<=(n:ℝ)/\(n:ℝ)<=2*l.B_box:=by{
have hrB:=qr.mp hrI;have hnB:=qr.mp hnI;have h14:(l.M:ℝ)<=(r:ℝ):=(by exact_mod_cast hrB.1.le);have h15:(r:ℝ)<=2*(l.M:ℝ):=(by exact_mod_cast hrB.2);have h0z:(l.N:ℝ)<=(n:ℝ):=(by exact_mod_cast hnB.1.le);have h10:(n:ℝ)<=2*(l.N:ℝ):=(by exact_mod_cast hnB.2);have h0p:l.Y<=(a:ℝ):=vu.2.1.le;have h0o:(a:ℝ)<=4*l.Y:=vu.2.2.le;unfold Mod8bDynCfg.A_box Mod8bDynCfg.B_box;refine ⟨?_,?_,h0z,h10⟩
. rw[zj,zj]
  have h1:l.D*l.Y<=(a:ℝ)*(d:ℝ):=by{
calc l.D*l.Y=l.Y*l.D:=wy _ _
 _ <=(a:ℝ)*(d:ℝ):=ql h0p hd_lo vi.le (qf _)}
  exact ql h1 h14 (qf _) (qs (qf _) (qf _))
. rw[zj,zj]
  have h1:(a:ℝ)*(d:ℝ)<=8*l.D*l.Y:=
    (ql h0o hd_hi.le (qf _) (by positivity)).trans_eq (by ring)
  exact (ql h1 h15 (qf _) (by positivity)).trans_eq (by ring)}
 have e2:qy (b*d*m) s:=w1.mul_left c3;have f4:qy (a*d*r) n:=vw.mul_left d2
 have b0:if l.leftMode then qy (b*d*m) l.h else qy s l.h:=by{
split_ifs
. exact (c1.mul_left u3).mul_left z.1
. exact up.1}
 have b4:if l.leftMode then qy (a*d*r) l.h else qy n l.h:=by{
split_ifs
. exact (bb.mul_left u3).mul_left hb.1
. exact ha.1}
 obtain ⟨vs,⟨jt,he⟩,_⟩:=qcn l ho.1 ho.2.1 ho.2.2.1 ho.2.2.2 e2 b0;obtain ⟨vt,⟨k0,hf⟩,_⟩:=qcn l hr.1 hr.2.1 hr.2.2.1 hr.2.2.2 f4 b4
 have hm:∀ i:Fin l.k,(tb i).1 ∉ S i:=fun i uf=>(q4.mp ((qh.mp (hS_pc i)).1 uf)).2
     (yb (vr _ (qe i)) a)
 have hl:∀ i:Fin l.k,(ta i).1 ∉ S i:=fun i uf=>(q4.mp ((qh.mp (hS_pc i)).1 uf)).2
     (fr (vr _ (qe i)) b)
 have h7:∀ i:Fin l.k,(ta i).1≠(tb i).1:=fun i heq=>by
   have hp:=l.P.prime_mem i _ (ta i).2;have h1:(ta i).1 ∣ a:=vr _ (qe i);have h2:(ta i).1 ∣ b:=heq ▸ vr _ (qe i);exact hp.not_dvd_one (u2.gcd_eq_one ▸ bo h1 h2)
 let cs:l.PhysPrimeTuple:=fun i=>⟨insert (tb i).1 (S i),qh.mpr ⟨nm (tb i).2 ((qh.mp (hS_pc i)).1.trans (zp _ _)),
      by rw[fy (hm i),(qh.mp (hS_pc i)).2]⟩⟩
 let ct:l.PhysPrimeTuple:=fun i=>⟨insert (ta i).1 (S i),qh.mpr ⟨nm (ta i).2 ((qh.mp (hS_pc i)).1.trans (zp _ _)),
      by rw[fy (hl i),(qh.mp (hS_pc i)).2]⟩⟩
 have jb:l.cProd cs=b*d:=by
   unfold Mod8bDynCfg.cProd;dsimp only[cs,b,d];rw[<-zi];exact vx rfl fun i _=>zm (hm i)
 have ji:l.cProd ct=a*d:=by
   unfold Mod8bDynCfg.cProd;dsimp only[ct,a,d];rw[<-zi];exact vx rfl fun i _=>zm (hl i)
 let st1:l.PhysState:=⟨(vs,cs),by rw[he,jb];dsimp only;exact_mod_cast v6 (b*d) m⟩
 let st2:l.PhysState:=⟨(vt,ct),by rw[hf,ji];dsimp only;exact_mod_cast v6 (a*d) r⟩
 have w2:∀ i:Fin l.k,(cs i).1∩(ct i).1=S i:=fun i=>by{
ext p;simp only[cs,ct,m8,wz];constructor
. rintro ⟨rfl | hp,h2 | hp'⟩
  . exact cy h2.symm (h7 i)
  . exact hp'
  . exact hp
  . exact hp
. intro hp;exact ⟨Or.inr hp,Or.inr hp⟩}
 have uv:∀ i:Fin l.k,(cs i).1 \ (ct i).1={(tb i).1}:=fun i=>by{
ext p;simp only[cs,ct,zg,wz,zl];constructor
. rintro ⟨rfl | hp,hnot⟩
  . rfl
  . exact cy (Or.inr hp) hnot
. rintro rfl;refine ⟨Or.inl rfl,?_⟩;rintro (h1 | h2)
  . exact h7 i h1.symm
  . exact hm i h2}
 have v1:∀ i:Fin l.k,(ct i).1 \ (cs i).1={(ta i).1}:=fun i=>by{
ext p;simp only[cs,ct,zg,wz,zl];constructor
. rintro ⟨rfl | hp,hnot⟩
  . rfl
  . exact cy (Or.inr hp) hnot
. rintro rfl;refine ⟨Or.inl rfl,?_⟩;rintro (h1 | h2)
  . exact h7 i h1
  . exact hl i h2}
 have dq:Mod8bDynCfg.isSwapPair cs ct:=fun i=>by rw[uv i,v1 i];simp
 have h4:Mod8bDynCfg.swapSharedD cs ct=d:=by
   unfold Mod8bDynCfg.swapSharedD;refine vx rfl fun i _=>by rw[w2 i]
 have c2:Mod8bDynCfg.swapDiffProd cs ct=b:=by
   unfold Mod8bDynCfg.swapDiffProd;refine vx rfl fun i _=>by rw[uv i,mc]
 have bi:Mod8bDynCfg.swapDiffProd ct cs=a:=by
   unfold Mod8bDynCfg.swapDiffProd;refine vx rfl fun i _=>by rw[v1 i,mc]
 have a0:l.fD st1=starRingEnd ℂ (l.α m)*l.β s:=by{
unfold Mod8bDynCfg.fD Mod8bDynCfg.cV;dsimp only[st1];rw[he];simp only[Int.natAbs_natCast];have hu:=qay l cs m (o hm1 z.2);rw[jb] at hu;rw[hu.2,fd m (yf w0.1 h5)]
rw[v8 ⟨jt,fun i=>by rw[hu.1 i];exact (qh.mp (cs i).2).2,
  v6 _ _,hmI,hsI⟩]}
 have a4:l.fD st2=starRingEnd ℂ (l.α r)*l.β n:=by{
unfold Mod8bDynCfg.fD Mod8bDynCfg.cV;dsimp only[st2];rw[hf];simp only[Int.natAbs_natCast];have hu:=qay l ct r (o hr1 hb.2);rw[ji] at hu;rw[hu.2,fd r (yf vu.1 h5)]
rw[v8 ⟨k0,fun i=>by rw[hu.1 i];exact (qh.mp (ct i).2).2,
  v6 _ _,hrI,hnI⟩]}
 have js:q21 vs.vec vt.vec=(d:ℤ)*((b*m*n:ℤ)-(a*r*s:ℤ)):=by rw[he,hf];unfold q21;push_cast;ring
 have hy:vs.1.1=vt.1.1:=
   (qh3 l jt k0).mpr (by rw[js];exact yb hdvdH _)
 obtain ⟨qH,hn⟩:=hdvdH
 have h9:q21 vs.1.2 vt.1.2=(d:ℤ)*qH:=by{
have h1:(l.h:ℤ)*q21 vs.1.2 vt.1.2=(l.h:ℤ)*((d:ℤ)*qH):=by
  have hB:q21 vs.vec vt.vec=(l.h:ℤ)*q21 vs.1.2 vt.1.2:=(by unfold Mod8bDynCfg.PhysBaseV.vec;rw[hy,q83]);rw[<-hB,js,hn];ring
exact d6 hh0 h1}
 have f5:q21 vs.1.2 vt.1.2/(d:ℤ)=((b*m*n:ℤ)-(a*r*s:ℤ))/(l.h:ℤ):=by
   have hd0:(d:ℤ)≠0:=(by omega);rw[h9,hn,d7 _ hd0,d7 _ hh0]
 have f6:|(q21 vs.1.2 vt.1.2/(d:ℤ):ℝ)| < 5*l.Y:=by{
have hdR:(d:ℝ)≠0:=ds.mpr h5.ne'
have hR1:(q21 vs.1.2 vt.1.2:ℝ)/(d:ℝ)=((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)/(l.h:ℝ):=by
  have h1:(q21 vs.1.2 vt.1.2:ℝ)=(d:ℝ)*(qH:ℝ):=(by exact_mod_cast h9);have h2:((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)=(l.h:ℝ)*(qH:ℝ):=(by exact_mod_cast hn);rw[h1,h2,mul_div_cancel_left₀ _ hdR,mul_div_cancel_left₀ _ hw.ne']
rw[zd,hR1,fu,wi hw,ma hw];exact hlt5.trans_eq (by ring)}
 refine ⟨(st1,st2),?_,he,hf,fun _=>rfl,fun _=>rfl,?_⟩
 {
unfold qe2
refine q4.mpr ⟨qe _,?_,?_,hy,dq,
  by rw[h4];exact hd_lo,by rw[h4];exact hd_hi,
  by rw[h4];exact ⟨qH,h9⟩,by rw[bi];exact haE,by rw[c2];exact hbE,
  by rw[h4];exact f6⟩
. rw[a0];exact gw (fun h0=>hαm ((map_eq_zero_iff (starRingEnd ℂ) (RingHom.injective _)).mp h0)) hβs
. rw[a4];exact gw (fun h0=>hαr ((map_eq_zero_iff (starRingEnd ℂ) (RingHom.injective _)).mp h0)) hβn}
 {
unfold Mod8bDynCfg.TD
dsimp only[st1,st2];rw[v8 ⟨hy,dq,by rw[h4];exact hd_lo,by rw[h4];exact hd_hi,by rw[h4];exact ⟨qH,h9⟩⟩]
rw[h4,c2,bi,a0,a4,f5];have h04:q2k l.b l.A0 l.L l.Y (((b*m*n:ℤ)-(a*r*s:ℤ))/(l.h:ℤ)) (a:ℤ) (b:ℤ)=q6u l.b l.h l.A0 l.L l.Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ):=(by rw[q5j l.b l.hh h06,v8 ⟨qH,hn⟩]);rw[h04,dd,starRingEnd_self_apply];have hsc:=d3 d h5;unfold qd2;dsimp only
calc
  (l.κ_J:ℂ)*(l.α m*starRingEnd ℂ (l.β s))*(((1/l.κ_J:ℝ):ℂ)*((1/(((l.J_aux+1:ℕ):ℝ)^l.k):ℝ):ℂ)*((l.D/(d:ℝ):ℝ):ℂ)*((1/l.V_tot:ℝ):ℂ)*(jv l.j a:ℂ)*(jv l.j b:ℂ)*q6u l.b l.h l.A0 l.L l.Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ))*(starRingEnd ℂ (l.α r)*l.β n)*(l.κ_J:ℂ)/(l.D:ℂ)
     = (((l.κ_J:ℂ)*((1/l.κ_J:ℝ):ℂ)*((1/(((l.J_aux+1:ℕ):ℝ)^l.k):ℝ):ℂ)*((l.D/(d:ℝ):ℝ):ℂ)*((1/l.V_tot:ℝ):ℂ)*(l.κ_J:ℂ))/(l.D:ℂ))*((jv l.j a:ℂ)*(jv l.j b:ℂ)*l.α m*starRingEnd ℂ (l.α r)*l.β n*starRingEnd ℂ (l.β s)*
      q6u l.b l.h l.A0 l.L l.Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)):=by ring
  _ = _:=by rw[hsc];ring}
lemma qk8 (l:Mod8bDynCfg)
  (h9:∀ i:Fin l.k,∀ p∈l.P.pool i,p<=q1n l.x)
  (vc:5*l.Y<(q1n l.x:ℝ))
  (w0:∀ m∈q8 l.M (2*l.M),l.α m≠0->m.Coprime l.h/\∀ p∈m.primeFactors,q1n l.x< p)
  (w1:∀ n∈q8 l.N (2*l.N),l.β n≠0->n.Coprime l.h/\∀ p∈n.primeFactors,q1n l.x< p) :
  let Unord:=fun (W:ℕ)=>(i:Fin l.k)->{ S:Finset ℕ // S∈((l.P.pool i).filter (fun p=>¬ (p ∣ W))).powersetCard l.J_aux };let dOf:=fun {W:ℕ} (S:Unord W)=>∏ i:Fin l.k,∏ p∈(S i).1,p;let cPad:ℝ:=((l.J_aux.factorial:ℝ)^l.k)*(l.V_tot^(-(l.J_aux:ℝ)));let cV2:ℂ:=((l.V_tot^(-2:ℝ):ℝ):ℂ)
  q2c (fun _ : l.PhysState=>l.κ_J) l.fD
      (q0k (fun _ : l.PhysState=>l.κ_J) l.TD l.fD)/(l.D:ℂ)=
    cV2*∑ ta:(i:Fin l.k)->q01 l.P i,∑ tb:(i:Fin l.k)->q01 l.P i,
        let a:=∏ i:Fin l.k,(ta i).1;let b:=∏ i:Fin l.k,(tb i).1
        if qy a b then ∑ m∈q8 l.M (2*l.M),∑ n∈q8 l.N (2*l.N),∑ r∈q8 l.M (2*l.M),∑ s∈q8 l.N (2*l.N),(jv l.j a:ℂ)*(jv l.j b:ℂ)*l.α m*starRingEnd ℂ (l.α r)*l.β n*starRingEnd ℂ (l.β s)*q6u l.b l.h l.A0 l.L l.Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)*((cPad*∑ S:Unord (a*b),if l.D<=(dOf S:ℝ)/\(dOf S:ℝ)<2*l.D then (1:ℝ)/(dOf S:ℝ) else 0:ℝ):ℂ)
        else 0:=by
 intro Unord dOf cPad cV2;have hl:=l.Y_pos;have u1:(0:ℝ)<(l.h:ℝ):=wc.mpr l.hh;have hh0:(l.h:ℤ)≠0:=by have:=l.hh;omega
 have wt:∀ {m:ℕ},1<=m->(∀ p∈m.primeFactors,q1n l.x< p)->∀ i:Fin l.k,∀ p∈l.P.pool i,¬ (p ∣ m):=by
  intro m hm1 hmR i p hp hdvd;have ha:p∈m.primeFactors:=gu.mpr ⟨l.P.prime_mem i p hp,hdvd,by omega⟩
  have h1:=hmR p ha;have h2:=h9 i p hp;omega
 have vi :q2c (fun _ : l.PhysState=>l.κ_J) l.fD
        (q0k (fun _ : l.PhysState=>l.κ_J) l.TD l.fD)/(l.D:ℂ)=
    ∑ st:l.PhysState × l.PhysState,(l.κ_J:ℂ)*starRingEnd ℂ (l.fD st.1)*l.TD st.1 st.2*l.fD st.2*(l.κ_J:ℂ)/(l.D:ℂ):=by
  unfold q2c q0k;rw[ls,yq];refine q6 rfl fun s _=>?_;rw[qd,ls];refine q6 rfl fun t _=>by ring
 rw[vi];let h4:=q7r l;let Iset:=qhr l;let hw:=qd2 l
 have wv :cV2*(∑ ta:(i:Fin l.k)->q01 l.P i,∑ tb:(i:Fin l.k)->q01 l.P i,
        let a:=∏ i:Fin l.k,(ta i).1;let b:=∏ i:Fin l.k,(tb i).1
        if qy a b then ∑ m∈q8 l.M (2*l.M),∑ n∈q8 l.N (2*l.N),∑ r∈q8 l.M (2*l.M),∑ s∈q8 l.N (2*l.N),(jv l.j a:ℂ)*(jv l.j b:ℂ)*l.α m*starRingEnd ℂ (l.α r)*l.β n*starRingEnd ℂ (l.β s)*q6u l.b l.h l.A0 l.L l.Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)*((cPad*∑ S:Unord (a*b),if l.D<=(dOf S:ℝ)/\(dOf S:ℝ)<2*l.D then (1:ℝ)/(dOf S:ℝ) else 0:ℝ):ℂ)
        else 0)=
    ∑ x∈Iset,hw x:=by
  have k0:(∑ x∈Iset,hw x)=∑ ta:(i:Fin l.k)->q01 l.P i,∑ tb:(i:Fin l.k)->q01 l.P i,∑ S∈Fintype.piFinset (fun i:Fin l.k=>(l.P.pool i).powersetCard l.J_aux),∑ m∈q8 l.M (2*l.M),∑ n∈q8 l.N (2*l.N),∑ r∈q8 l.M (2*l.M),∑ s∈q8 l.N (2*l.N),if h4 (ta,tb,S,m,n,r,s) then hw (ta,tb,S,m,n,r,s) else 0:=by
    dsimp only[Iset,qhr];rw[wb,y4];refine q6 rfl fun ta _=>?_;rw[y4];refine q6 rfl fun tb _=>?_;rw[y4];refine q6 rfl fun S _=>?_;rw[y4];refine q6 rfl fun m _=>?_;rw[y4];refine q6 rfl fun n _=>?_;rw[y4]
  rw[k0,qd];refine q6 rfl fun ta _=>?_;rw[qd];refine q6 rfl fun tb _=>?_;set a:=∏ i:Fin l.k,(ta i).1;set b:=∏ i:Fin l.k,(tb i).1
  by_cases ab:qy a b
  {
rw[v8 ab]
have h0q:∀ (F:((i:Fin l.k)->Finset ℕ)->ℕ->ℕ->ℕ->ℕ->ℂ),(∑ S∈Fintype.piFinset (fun i:Fin l.k=>(l.P.pool i).powersetCard l.J_aux),∑ m∈q8 l.M (2*l.M),∑ n∈q8 l.N (2*l.N),∑ r∈q8 l.M (2*l.M),∑ s∈q8 l.N (2*l.N),F S m n r s)=∑ m∈q8 l.M (2*l.M),∑ n∈q8 l.N (2*l.N),∑ r∈q8 l.M (2*l.M),∑ s∈q8 l.N (2*l.N),∑ S∈Fintype.piFinset (fun i:Fin l.k=>(l.P.pool i).powersetCard l.J_aux),F S m n r s:=fun F=>by
  rw[qo];refine q6 rfl fun m _=>?_;rw[qo];refine q6 rfl fun n _=>?_;rw[qo];refine q6 rfl fun r _=>qo
rw[h0q,qd];refine q6 rfl fun m hm=>?_;rw[qd];refine q6 rfl fun n hn=>?_;rw[qd];refine q6 rfl fun r hr=>?_;rw[qd];refine q6 rfl fun s hs=>?_
by_cases hnz:jv l.j a≠0/\jv l.j b≠0/\l.α m≠0/\l.α r≠0/\l.β n≠0/\l.β s≠0/\(l.h:ℤ) ∣ ((b*m*n:ℤ)-(a*r*s:ℤ))/\
    |((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)| < 5*(l.h:ℝ)*l.Y
·
  have h03 :((cPad*∑ S:Unord (a*b),if l.D<=(dOf S:ℝ)/\(dOf S:ℝ)<2*l.D then (1:ℝ)/(dOf S:ℝ) else 0:ℝ):ℂ)=∑ S∈Fintype.piFinset (fun i:Fin l.k=>(l.P.pool i).powersetCard l.J_aux),if (∀ i:Fin l.k,S i∈((l.P.pool i).filter (fun p=>¬ (p ∣ a*b))).powersetCard l.J_aux)/\l.D<=((∏ i:Fin l.k,∏ p∈S i,p:ℕ):ℝ)/\((∏ i:Fin l.k,∏ p∈S i,p:ℕ):ℝ)<2*l.D then ((cPad*((1:ℝ)/((∏ i:Fin l.k,∏ p∈S i,p:ℕ):ℝ)):ℝ):ℂ)
       else 0:=by
    have j1 :(∑ S∈Fintype.piFinset (fun i:Fin l.k=>(l.P.pool i).powersetCard l.J_aux),if (∀ i:Fin l.k,S i∈((l.P.pool i).filter (fun p=>¬ (p ∣ a*b))).powersetCard l.J_aux)/\l.D<=((∏ i:Fin l.k,∏ p∈S i,p:ℕ):ℝ)/\((∏ i:Fin l.k,∏ p∈S i,p:ℕ):ℝ)<2*l.D then ((cPad*((1:ℝ)/((∏ i:Fin l.k,∏ p∈S i,p:ℕ):ℝ)):ℝ):ℂ) else 0)=∑ S∈(Fintype.piFinset (fun i:Fin l.k=>(l.P.pool i).powersetCard l.J_aux)).filter
         (fun S=>∀ i:Fin l.k,S i∈((l.P.pool i).filter (fun p=>¬ (p ∣ a*b))).powersetCard l.J_aux),
        if l.D<=((∏ i:Fin l.k,∏ p∈S i,p:ℕ):ℝ)/\((∏ i:Fin l.k,∏ p∈S i,p:ℕ):ℝ)<2*l.D then ((cPad*((1:ℝ)/((∏ i:Fin l.k,∏ p∈S i,p:ℕ):ℝ)):ℝ):ℂ)
        else 0:=by
     rw[wb];refine q6 rfl fun S _=>?_
     by_cases h1:∀ i:Fin l.k,S i∈((l.P.pool i).filter (fun p=>¬ (p ∣ a*b))).powersetCard l.J_aux
     {
by_cases h2:l.D<=((∏ i:Fin l.k,∏ p∈S i,p:ℕ):ℝ)/\((∏ i:Fin l.k,∏ p∈S i,p:ℕ):ℝ)<2*l.D
. rw[v8 ⟨h1,h2⟩,v8 h1,v8 h2]
. rw[qu (fun h=>h2 h.2),v8 h1,qu h2]}
     . rw[qu (fun h=>h1 h.1),qu h1]
    rw[j1,qd,ml];refine cu (fun (S:Unord (a*b)) _=>fun i=>(S i).1) ?_ ?_ ?_ ?_
    . intro S _;rw[q4,bc];refine ⟨fun i=>?_,fun i=>(S i).2⟩;have h1:=qh.mp (S i).2;exact qh.mpr ⟨h1.1.trans (zp _ _),h1.2⟩
    . intro S1 _ S2 _ heq;funext i;exact y3 (congrFun heq i)
    . intro S hS;have hSf:=(q4.mp hS).2;exact ⟨fun i=>⟨S i,hSf i⟩,qe _,rfl⟩
    . intro S _;dsimp only[dOf];split_ifs <;> simp
  rw[h03,qd,qd];refine q6 rfl fun S _=>?_;have g2:h4 (ta,tb,S,m,n,r,s)<->(∀ i:Fin l.k,S i∈((l.P.pool i).filter (fun p=>¬ (p ∣ a*b))).powersetCard l.J_aux)/\l.D<=((∏ i:Fin l.k,∏ p∈S i,p:ℕ):ℝ)/\((∏ i:Fin l.k,∏ p∈S i,p:ℕ):ℝ)<2*l.D:=(by dsimp only[h4,q7r];tauto)
  by_cases d3:h4 (ta,tb,S,m,n,r,s)
  . rw[v8 d3,v8 (g2.mp d3)];dsimp only[hw,qd2,cPad,cV2];ring
  . rw[qu d3,qu (mt g2.mpr d3)];ring
·
  have h01:(∑ S∈Fintype.piFinset (fun i:Fin l.k=>(l.P.pool i).powersetCard l.J_aux),if h4 (ta,tb,S,m,n,r,s) then hw (ta,tb,S,m,n,r,s) else 0)=0:=
    qx fun S _=>by rw[qu];intro hv;exact hnz ⟨hv.2.2.2.2.2.2.2.2.1,hv.2.2.2.2.2.2.2.2.2.1,
     hv.2.2.2.2.2.2.2.2.2.2.1,hv.2.2.2.2.2.2.2.2.2.2.2.1,hv.2.2.2.2.2.2.2.2.2.2.2.2.1,
     hv.2.2.2.2.2.2.2.2.2.2.2.2.2.1,hv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,hv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2⟩
  rw[h01]
  by_cases hH0:q6u l.b l.h l.A0 l.L l.Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)=0
  . simp[hH0]
  {
have c3:=q5j l.b l.hh (A0:=l.A0) (L:=l.L) hl ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)
have hdvd:(l.h:ℤ) ∣ ((b*m*n:ℤ)-(a*r*s:ℤ)):=by by_contra hnd;rw[qu hnd] at c3;exact hH0 c3
have f4:|((b*m*n:ℤ)-(a*r*s:ℤ):ℝ)| < 5*(l.h:ℝ)*l.Y:=by{
by_contra hge;push Not at hge;apply hH0;unfold q6u
have bi:5<=|(((b*m*n:ℤ)-(a*r*s:ℤ):ℤ):ℝ)/((l.h:ℝ)*l.Y)|:=by{
rw[fu,wi (b9 u1 hl),wd (b9 u1 hl)]
have h04:((((b*m*n:ℤ)-(a*r*s:ℤ):ℤ):ℝ))=
  ((b*m*n:ℤ)-(a*r*s:ℤ):ℝ):=by push_cast;rfl
rw[h04];linarith}
rw[l.b.h_zero_five _ bi];simp}
have h05:jv l.j a=0\/jv l.j b=0\/l.α m=0\/l.α r=0\/l.β n=0\/l.β s=0:=by
 by_contra hall;push Not at hall;exact hnz ⟨hall.1,hall.2.1,hall.2.2.1,hall.2.2.2.1,hall.2.2.2.2.1,hall.2.2.2.2.2,hdvd,f4⟩
rcases h05 with h0 | h0 | h0 | h0 | h0 | h0 <;> simp[h0]}}
  . rw[qu ab,zk];symm;refine qx fun S _=>qx fun m _=>qx fun n _=>qx fun r _=>qx fun s _=>?_;rw[qu];intro hv;exact ab hv.1
 rw[wv];let d1:=qe2 l
 have hz :(∑ st:l.PhysState × l.PhysState,(l.κ_J:ℂ)*starRingEnd ℂ (l.fD st.1)*l.TD st.1 st.2*l.fD st.2*(l.κ_J:ℂ)/(l.D:ℂ))=∑ st∈d1,(l.κ_J:ℂ)*starRingEnd ℂ (l.fD st.1)*l.TD st.1 st.2*l.fD st.2*(l.κ_J:ℂ)/(l.D:ℂ):=by{
symm;refine bj (Finset.subset_univ _) fun st _ hnot=>?_
by_cases hf1:l.fD st.1=0
. simp[hf1]
by_cases hf2:l.fD st.2=0
. simp[hf2]
unfold Mod8bDynCfg.TD
by_cases h6:st.1.1.1.1.1=st.2.1.1.1.1/\Mod8bDynCfg.isSwapPair st.1.1.2 st.2.1.2/\l.D<=(Mod8bDynCfg.swapSharedD st.1.1.2 st.2.1.2:ℝ)/\(Mod8bDynCfg.swapSharedD st.1.1.2 st.2.1.2:ℝ)<2*l.D/\((Mod8bDynCfg.swapSharedD st.1.1.2 st.2.1.2:ℕ):ℤ) ∣ q21 st.1.1.1.1.2 st.2.1.1.1.2
. rw[v8 h6];dsimp only
  by_cases hea:jv l.j (Mod8bDynCfg.swapDiffProd st.2.1.2 st.1.1.2)=0
  . simp[hea]
  by_cases heb:jv l.j (Mod8bDynCfg.swapDiffProd st.1.1.2 st.2.1.2)=0
  . simp[heb]
  have bi:5*l.Y<=|(q21 st.1.1.1.1.2 st.2.1.1.1.2/(Mod8bDynCfg.swapSharedD st.1.1.2 st.2.1.2:ℤ):ℝ)|:=by
    by_contra f4;push Not at f4;exact hnot (q4.mpr ⟨qe _,hf1,hf2,h6.1,h6.2.1,h6.2.2.1,h6.2.2.2.1,h6.2.2.2.2,hea,heb,f4⟩)
  have h0d:l.b.ψ (((q21 st.1.1.1.1.2 st.2.1.1.1.2/(Mod8bDynCfg.swapSharedD st.1.1.2 st.2.1.2:ℤ):ℤ):ℝ)/l.Y)=0:=by{
refine l.b.h_zero_five _ ?_;rw[fu,wi hl,wd hl];obtain ⟨q,hq⟩:=h6.2.2.2.2;have e2:(Mod8bDynCfg.swapSharedD st.1.1.2 st.2.1.2:ℤ)≠0:=(by have:=Mod8bDynCfg.swapSharedD_pos st.1.1.2 st.2.1.2;omega);have h0p:q21 st.1.1.1.1.2 st.2.1.1.1.2/(Mod8bDynCfg.swapSharedD st.1.1.2 st.2.1.2:ℤ)=q:=(by rw[hq,d7 _ e2])
have hR:(q21 st.1.1.1.1.2 st.2.1.1.1.2:ℝ)/((Mod8bDynCfg.swapSharedD st.1.1.2 st.2.1.2:ℕ):ℝ)=(q:ℝ):=by
  have : (q21 st.1.1.1.1.2 st.2.1.1.1.2:ℝ)=((Mod8bDynCfg.swapSharedD st.1.1.2 st.2.1.2:ℕ):ℝ)*(q:ℝ):=(by exact_mod_cast hq);rw[this];field_simp [show ((Mod8bDynCfg.swapSharedD st.1.1.2 st.2.1.2:ℕ):ℝ)≠0 by exact_mod_cast e2]
rw[h0p];rw[<-hR];exact bi}
  unfold q2k;simp[h0d]
. rw[qu h6];simp}
 rw[hz];have h7:=qiw l h9 vc w0 w1;symm
 refine cu (fun x hx=>y8 (h7 x hx))
  (fun x hx=>(wp (h7 x hx)).1) ?_ ?_
  (fun x hx=>(wp (h7 x hx)).2.2.2.2.2.symm)
 ·
  intro x1 hx1 x2 hx2 heq;have ho:=wp (h7 x1 hx1);have hy:=wp (h7 x2 hx2);rw[heq] at ho
  rcases x1 with ⟨ta1,tb1,S1,m1,n1,r1,s1⟩
  rcases x2 with ⟨ta2,tb2,S2,m2,n2,r2,s2⟩
  have cs:=(q4.mp hx1).2;have hv2:=(q4.mp hx2).2;dsimp only[h4,q7r] at cs hv2;have ug:∀ i,insert (tb1 i).1 (S1 i)=insert (tb2 i).1 (S2 i):=fun i=>(ho.2.2.2.1 i).symm.trans (hy.2.2.2.1 i);have up:∀ i,insert (ta1 i).1 (S1 i)=insert (ta2 i).1 (S2 i):=fun i=>(ho.2.2.2.2.1 i).symm.trans (hy.2.2.2.2.1 i)
  have h02:S1=S2:=by{
funext i
have h1:insert (tb1 i).1 (S1 i)∩insert (ta1 i).1 (S1 i)=S1 i:=by{
ext p;simp only[m8,wz];constructor
. rintro ⟨rfl | hp,h2 | hp'⟩
  . exfalso;have hp0:=l.P.prime_mem i _ (ta1 i).2;have ha1:(ta1 i).1 ∣ ∏ j,(ta1 j).1:=vr _ (qe i);have hb1:(ta1 i).1 ∣ ∏ j,(tb1 j).1:=h2 ▸ vr _ (qe i);exact hp0.not_dvd_one (cs.1.gcd_eq_one ▸ bo ha1 hb1)
  . exact hp'
  . exact hp
  . exact hp
. intro hp;exact ⟨Or.inr hp,Or.inr hp⟩}
have h2:insert (tb2 i).1 (S2 i)∩insert (ta2 i).1 (S2 i)=S2 i:=by{
ext p;simp only[m8,wz];constructor
. rintro ⟨rfl | hp,h2 | hp'⟩
  . exfalso;have hp0:=l.P.prime_mem i _ (ta2 i).2;have ha2:(ta2 i).1 ∣ ∏ j,(ta2 j).1:=vr _ (qe i);have hb2:(ta2 i).1 ∣ ∏ j,(tb2 j).1:=h2 ▸ vr _ (qe i);exact hp0.not_dvd_one (hv2.1.gcd_eq_one ▸ bo ha2 hb2)
  . exact hp'
  . exact hp
  . exact hp
. intro hp;exact ⟨Or.inr hp,Or.inr hp⟩}
rw[<-h1,ug i,up i,h2]}
  subst h02
  have g1:tb1=tb2:=by{
funext i;apply y3
have u2:(tb1 i).1 ∉ S1 i:=fun hm=>(q4.mp ((qh.mp (cs.2.1 i)).1 hm)).2
    (yb (vr _ (qe i)) _)
have ha:(tb1 i).1∈insert (tb2 i).1 (S1 i):=ug i ▸ vo _ _;exact (wz.mp ha).resolve_right u2}
  have f6:ta1=ta2:=by{
funext i;apply y3
have u2:(ta1 i).1 ∉ S1 i:=fun hm=>(q4.mp ((qh.mp (cs.2.1 i)).1 hm)).2
    (fr (vr _ (qe i)) _)
have ha:(ta1 i).1∈insert (ta2 i).1 (S1 i):=up i ▸ vo _ _;exact (wz.mp ha).resolve_right u2}
  subst f6 g1;have j2:=ho.2.1.symm.trans hy.2.1;have ja:=ho.2.2.1.symm.trans hy.2.2.1;simp only[Prod.mk.injEq,Int.ofNat_inj] at j2 ja;have hi:0< ∏ i:Fin l.k,∏ p∈S1 i,p:=vp fun i _=>vp fun p hp=>(l.P.prime_mem i p (q4.mp ((qh.mp (cs.2.1 i)).1 hp)).1).pos;have dq:0< ∏ i:Fin l.k,(ta1 i).1:=vp fun i _=>(l.P.prime_mem i _ (ta1 i).2).pos;have dt:0< ∏ i:Fin l.k,(tb1 i).1:=vp fun i _=>(l.P.prime_mem i _ (tb1 i).2).pos;have h07:m1=m2:=yc (yf dt hi) j2.1;have h0e:r1=r2:=yc (yf dq hi) ja.1;rw[h07,h0e,j2.2,ja.2]
 ·
  intro st hst;have hf:=(q4.mp hst).2
  rcases hf with ⟨hf1_ne,hf2_ne,hlam_eq,hswap,hd_lo,hd_hi,hd_dvd,haE,hbE,hlt_vt⟩
  have o:∀ i:Fin l.k,∃ p,(st.1.1.2 i).1 \ (st.2.1.2 i).1={p}:=fun i=>t5.mp (hswap i).1;have v:∀ i:Fin l.k,∃ p,(st.2.1.2 i).1 \ (st.1.1.2 i).1={p}:=fun i=>t5.mp (hswap i).2
  let tb:(i:Fin l.k)->q01 l.P i:=fun i=>⟨y8 (o i),by
      have h5:=wp (o i);set p:=y8 (o i);have ha:p∈(st.1.1.2 i).1 \ (st.2.1.2 i).1:=(by rw[h5];exact g9 p)
      exact (qh.mp (st.1.1.2 i).2).1 (zg.mp ha).1⟩
  let ta:(i:Fin l.k)->q01 l.P i:=fun i=>⟨y8 (v i),by
      have h5:=wp (v i);set p:=y8 (v i);have ha:p∈(st.2.1.2 i).1 \ (st.1.1.2 i).1:=(by rw[h5];exact g9 p)
      exact (qh.mp (st.2.1.2 i).2).1 (zg.mp ha).1⟩
  let S:(i:Fin l.k)->Finset ℕ:=fun i=>(st.1.1.2 i).1∩(st.2.1.2 i).1
  have a0:(∏ i:Fin l.k,(ta i).1)=Mod8bDynCfg.swapDiffProd st.2.1.2 st.1.1.2:=by{
unfold Mod8bDynCfg.swapDiffProd
refine vx rfl fun i _=>by
  dsimp only[ta];have h5:=wp (v i);set p:=y8 (v i);rw[h5,mc]}
  have a4:(∏ i:Fin l.k,(tb i).1)=Mod8bDynCfg.swapDiffProd st.1.1.2 st.2.1.2:=by{
unfold Mod8bDynCfg.swapDiffProd
refine vx rfl fun i _=>by
  dsimp only[tb];have h5:=wp (o i);set p:=y8 (o i);rw[h5,mc]}
  have hg:(∏ i:Fin l.k,∏ p∈S i,p)=Mod8bDynCfg.swapSharedD st.1.1.2 st.2.1.2:=rfl
  have b0:qy (∏ i:Fin l.k,(ta i).1) (∏ i:Fin l.k,(tb i).1):=by{
apply ce;intro p hp hpa hpb;obtain ⟨i1,_,hi1⟩:=q17 hp qa _ hpa;obtain ⟨i2,_,hi2⟩:=q17 hp qa _ hpb;have he1:=(zz hp (l.P.prime_mem i1 _ (ta i1).2)).mp hi1;have he2:=(zz hp (l.P.prime_mem i2 _ (tb i2).2)).mp hi2
have hii:i1=i2:=by
  by_contra hne;exact wr.mp (l.P.disjoint_pools i1 i2 hne) (ta i1).2 ((he1.symm.trans he2) ▸ (tb i2).2)
subst hii
have hmt:(ta i1).1∈(st.2.1.2 i1).1 \ (st.1.1.2 i1).1:=by
  dsimp only[ta];have h5:=wp (v i1);set q:=y8 (v i1);rw[h5];exact g9 q
have hms:(tb i1).1∈(st.1.1.2 i1).1 \ (st.2.1.2 i1).1:=by
  dsimp only[tb];have h5:=wp (o i1);set q:=y8 (o i1);rw[h5];exact g9 q
exact (zg.mp hmt).2 ((he1.symm.trans he2) ▸ (zg.mp hms).1)}
  have k1:∀ i:Fin l.k,S i∈((l.P.pool i).filter (fun p=>¬ (p ∣ (∏ j,(ta j).1)*(∏ j,(tb j).1)))).powersetCard l.J_aux:=by{
intro i
have e1:(S i).card=l.J_aux:=by
  have hu:=il (st.1.1.2 i).1 (st.2.1.2 i).1;have h1:=(hswap i).1;have h2:=(qh.mp (st.1.1.2 i).2).2;rw[h1,h2] at hu;dsimp only[S];omega
refine qh.mpr ⟨fun p hp=>?_,e1⟩;have h1:=m8.mp hp;have f5:p∈l.P.pool i:=(qh.mp (st.1.1.2 i).2).1 h1.1;refine q4.mpr ⟨f5,fun hdvd=>?_⟩;have c2:=l.P.prime_mem i p f5
rcases c2.dvd_mul.mp hdvd with hpa | hpb
. obtain ⟨j,_,hj⟩:=q17 c2 qa _ hpa
  have heq:=(zz c2 (l.P.prime_mem j _ (ta j).2)).mp hj;have hij:i=j:=(by by_contra hne;exact wr.mp (l.P.disjoint_pools i j hne) f5 (heq ▸ (ta j).2));subst hij
  have hmt:(ta i).1∈(st.2.1.2 i).1 \ (st.1.1.2 i).1:=by
    dsimp only[ta];have h5:=wp (v i);set q:=y8 (v i);rw[h5];exact g9 q
  exact (zg.mp hmt).2 (heq ▸ h1.1)
. obtain ⟨j,_,hj⟩:=q17 c2 qa _ hpb
  have heq:=(zz c2 (l.P.prime_mem j _ (tb j).2)).mp hj;have hij:i=j:=(by by_contra hne;exact wr.mp (l.P.disjoint_pools i j hne) f5 (heq ▸ (tb j).2));subst hij
  have hms:(tb i).1∈(st.1.1.2 i).1 \ (st.2.1.2 i).1:=by
    dsimp only[tb];have h5:=wp (o i);set q:=y8 (o i);rw[h5];exact g9 q
  exact (zg.mp hms).2 (heq ▸ h1.2)}
  have z:st.1.1.1∈l.physGoodV/\(∀ i:Fin l.k,((l.P.pool i).filter (· ∣ st.1.1.1.vec.1.natAbs)).card=l.J_aux+1)/\l.activeDivProd st.1.1.1.vec.1.natAbs ∣ st.1.1.1.vec.1.natAbs/\st.1.1.1.vec.1.natAbs/l.activeDivProd st.1.1.1.vec.1.natAbs∈q8 l.M (2*l.M)/\st.1.1.1.vec.2.natAbs∈q8 l.N (2*l.N)/\l.α (st.1.1.1.vec.1.natAbs/l.activeDivProd st.1.1.1.vec.1.natAbs)≠0/\l.β st.1.1.1.vec.2.natAbs≠0:=by{
unfold Mod8bDynCfg.fD Mod8bDynCfg.cV at hf1_ne
by_cases hc:st.1.1.1∈l.physGoodV/\(∀ i:Fin l.k,((l.P.pool i).filter (· ∣ st.1.1.1.vec.1.natAbs)).card=l.J_aux+1)/\l.activeDivProd st.1.1.1.vec.1.natAbs ∣ st.1.1.1.vec.1.natAbs/\st.1.1.1.vec.1.natAbs/l.activeDivProd st.1.1.1.vec.1.natAbs∈q8 l.M (2*l.M)/\st.1.1.1.vec.2.natAbs∈q8 l.N (2*l.N)
. rw[v8 hc] at hf1_ne
  exact ⟨hc.1,hc.2.1,hc.2.2.1,hc.2.2.2.1,hc.2.2.2.2,
    fun h0=>hf1_ne (by simp[h0]),fun h0=>hf1_ne (by simp[h0])⟩
. rw[qu hc] at hf1_ne;exact cy rfl hf1_ne}
  have h3:st.2.1.1∈l.physGoodV/\(∀ i:Fin l.k,((l.P.pool i).filter (· ∣ st.2.1.1.vec.1.natAbs)).card=l.J_aux+1)/\l.activeDivProd st.2.1.1.vec.1.natAbs ∣ st.2.1.1.vec.1.natAbs/\st.2.1.1.vec.1.natAbs/l.activeDivProd st.2.1.1.vec.1.natAbs∈q8 l.M (2*l.M)/\st.2.1.1.vec.2.natAbs∈q8 l.N (2*l.N)/\l.α (st.2.1.1.vec.1.natAbs/l.activeDivProd st.2.1.1.vec.1.natAbs)≠0/\l.β st.2.1.1.vec.2.natAbs≠0:=by{
unfold Mod8bDynCfg.fD Mod8bDynCfg.cV at hf2_ne
by_cases hc:st.2.1.1∈l.physGoodV/\(∀ i:Fin l.k,((l.P.pool i).filter (· ∣ st.2.1.1.vec.1.natAbs)).card=l.J_aux+1)/\l.activeDivProd st.2.1.1.vec.1.natAbs ∣ st.2.1.1.vec.1.natAbs/\st.2.1.1.vec.1.natAbs/l.activeDivProd st.2.1.1.vec.1.natAbs∈q8 l.M (2*l.M)/\st.2.1.1.vec.2.natAbs∈q8 l.N (2*l.N)
. rw[v8 hc] at hf2_ne
  exact ⟨hc.1,hc.2.1,hc.2.2.1,hc.2.2.2.1,hc.2.2.2.2,
    fun h0=>hf2_ne (by simp[h0]),fun h0=>hf2_ne (by simp[h0])⟩
. rw[qu hc] at hf2_ne;exact cy rfl hf2_ne}
  have k2:l.activeDivProd st.1.1.1.vec.1.natAbs=l.cProd st.1.1.2:=by{
unfold Mod8bDynCfg.activeDivProd Mod8bDynCfg.cProd;refine vx rfl fun i _=>qt (Finset.prod · id) ?_
have c4:(st.1.1.2 i).1⊆(l.P.pool i).filter (· ∣ st.1.1.1.vec.1.natAbs):=fun p hp=>by
  refine q4.mpr ⟨(qh.mp (st.1.1.2 i).2).1 hp,?_⟩;have h1:p ∣ l.cProd st.1.1.2:=dvd_trans (vr _ hp) (vr _ (qe i));exact dvd_trans h1 (yz.mp (f7.mpr st.1.2))
exact (so c4 (by
  rw[z.2.1 i,(qh.mp (st.1.1.2 i).2).2])).symm}
  have kd:l.activeDivProd st.2.1.1.vec.1.natAbs=l.cProd st.2.1.2:=by{
unfold Mod8bDynCfg.activeDivProd Mod8bDynCfg.cProd;refine vx rfl fun i _=>qt (Finset.prod · id) ?_
have c4:(st.2.1.2 i).1⊆(l.P.pool i).filter (· ∣ st.2.1.1.vec.1.natAbs):=fun p hp=>by
  refine q4.mpr ⟨(qh.mp (st.2.1.2 i).2).1 hp,?_⟩;have h1:p ∣ l.cProd st.2.1.2:=dvd_trans (vr _ hp) (vr _ (qe i));exact dvd_trans h1 (yz.mp (f7.mpr st.2.2))
exact (so c4 (by
  rw[h3.2.1 i,(qh.mp (st.2.1.2 i).2).2])).symm}
  let m:=st.1.1.1.vec.1.natAbs/l.cProd st.1.1.2;let s:=st.1.1.1.vec.2.natAbs;let r:=st.2.1.1.vec.1.natAbs/l.cProd st.2.1.2;let n:=st.2.1.1.vec.2.natAbs
  have v3:st.1.1.1.vec.1.natAbs=(∏ i,(tb i).1)*(∏ i,∏ p∈S i,p)*m:=by
    have hd1:l.cProd st.1.1.2 ∣ st.1.1.1.vec.1.natAbs:=k2 ▸ z.2.2.1;rw[a4,hg,Mod8bDynCfg.swapDiff_mul_shared];exact (vd hd1).symm
  have va:st.2.1.1.vec.1.natAbs=(∏ i,(ta i).1)*(∏ i,∏ p∈S i,p)*r:=by
    have hd2:l.cProd st.2.1.2 ∣ st.2.1.1.vec.1.natAbs:=kd ▸ h3.2.2.1;rw[a0,hg,<-Mod8bDynCfg.swapSharedD_symm st.1.1.2 st.2.1.2,Mod8bDynCfg.swapDiff_mul_shared];exact (vd hd2).symm
  have hd:=st.1.1.1.vec_pos;have he:=st.2.1.1.vec_pos
  have j0:q21 st.1.1.1.vec st.2.1.1.vec=((∏ i,∏ p∈S i,p:ℕ):ℤ)*(((∏ i,(tb i).1)*m*n:ℤ)-((∏ i,(ta i).1)*r*s:ℤ)):=by
    have h1:st.1.1.1.vec=(((st.1.1.1.vec.1.natAbs:ℕ):ℤ),((s:ℕ):ℤ)):=yk (g8 hd.1.le).symm (g8 hd.2.le).symm;have h2:st.2.1.1.vec=(((st.2.1.1.vec.1.natAbs:ℕ):ℤ),((n:ℕ):ℤ)):=yk (g8 he.1.le).symm (g8 he.2.le).symm;rw[h1,h2,v3,va];unfold q21;push_cast;ring
  obtain ⟨qD,hqD⟩:=hd_dvd
  have jb:((∏ i,(tb i).1)*m*n:ℤ)-((∏ i,(ta i).1)*r*s:ℤ)=(l.h:ℤ)*qD:=by
    have hB:q21 st.1.1.1.vec st.2.1.1.vec=(l.h:ℤ)*q21 st.1.1.1.1.2 st.2.1.1.1.2:=(by unfold Mod8bDynCfg.PhysBaseV.vec;rw[hlam_eq,q83]);have h0m:((∏ i,∏ p∈S i,p:ℕ):ℤ)*(((∏ i,(tb i).1)*m*n:ℤ)-((∏ i,(ta i).1)*r*s:ℤ))=((∏ i,∏ p∈S i,p:ℕ):ℤ)*((l.h:ℤ)*qD):=(by rw[<-j0,hB,hqD,<-hg];ring);have e2:((∏ i,∏ p∈S i,p:ℕ):ℤ)≠0:=(by have:=Mod8bDynCfg.swapSharedD_pos st.1.1.2 st.2.1.2;rw[<-hg] at this;omega);exact d6 e2 h0m
  have c1:|(((∏ i,(tb i).1)*m*n:ℤ)-((∏ i,(ta i).1)*r*s:ℤ):ℝ)| < 5*(l.h:ℝ)*l.Y:=by{
have hqR:(q21 st.1.1.1.1.2 st.2.1.1.1.2:ℝ)/((Mod8bDynCfg.swapSharedD st.1.1.2 st.2.1.2:ℕ):ℝ)=(qD:ℝ):=by
  have h1:(q21 st.1.1.1.1.2 st.2.1.1.1.2:ℝ)=((Mod8bDynCfg.swapSharedD st.1.1.2 st.2.1.2:ℕ):ℝ)*(qD:ℝ):=(by exact_mod_cast hqD);have hi:(0:ℝ)<((Mod8bDynCfg.swapSharedD st.1.1.2 st.2.1.2:ℕ):ℝ):=wc.mpr (Mod8bDynCfg.swapSharedD_pos _ _);rw[h1];field_simp [hi.ne']
rw[zd] at hlt_vt;rw[hqR] at hlt_vt;have hR2:(((∏ i,(tb i).1)*m*n:ℤ)-((∏ i,(ta i).1)*r*s:ℤ):ℝ)=(l.h:ℝ)*(qD:ℝ):=(by exact_mod_cast jb);rw[hR2,gk,wi u1];nlinarith}
  let x0:qbr l:=(ta,tb,S,m,n,r,s);have uv:m∈q8 l.M (2*l.M):=by dsimp only[m];rw[<-k2];exact z.2.2.2.1
  have v1:r∈q8 l.M (2*l.M):=by dsimp only[r];rw[<-kd];exact h3.2.2.2.1
  have ct:l.α m≠0:=by dsimp only[m];rw[<-k2];exact z.2.2.2.2.2.1
  have cv:l.α r≠0:=by dsimp only[r];rw[<-kd];exact h3.2.2.2.2.2.1
  have ht:x0∈Iset:=by{
refine q4.mpr ⟨?_,?_⟩
. exact v9.mpr ⟨qe _,v9.mpr ⟨qe _,v9.mpr ⟨bc.mpr fun i=>qh.mpr ⟨(qh.mp (k1 i)).1.trans (zp _ _),(qh.mp (k1 i)).2⟩,v9.mpr ⟨uv,v9.mpr ⟨h3.2.2.2.2.1,v9.mpr ⟨v1,z.2.2.2.2.1⟩⟩⟩⟩⟩⟩
. dsimp only[x0,h4,q7r];exact ⟨b0,k1,hg ▸ hd_lo,hg ▸ hd_hi,uv,h3.2.2.2.2.1,v1,z.2.2.2.2.1,a0 ▸ haE,a4 ▸ hbE,ct,cv,h3.2.2.2.2.2.2,z.2.2.2.2.2.2,⟨qD,jb⟩,c1⟩}
  refine ⟨x0,ht,?_⟩;have h5:=wp (h7 x0 ht);set w2:=y8 (h7 x0 ht)
  have ji:w2.1.1.1∈l.physGoodV:=by
    have b4:=(q4.mp h5.1).2.1;unfold Mod8bDynCfg.fD Mod8bDynCfg.cV at b4;by_contra hng;rw[qu (fun h=>hng h.1)] at b4;exact b4 rfl
  have js:w2.2.1.1∈l.physGoodV:=by
    have bb:=(q4.mp h5.1).2.2.1;unfold Mod8bDynCfg.fD Mod8bDynCfg.cV at bb;by_contra hng;rw[qu (fun h=>hng h.1)] at bb;exact bb rfl
  have vu:w2.1.1.1=st.1.1.1:=by
    have u3:st.1.1.1.vec=(((((∏ i,(tb i).1)*(∏ i,∏ p∈S i,p)*m):ℕ):ℤ),(s:ℤ)):=(by rw[<-v3];exact yk (g8 hd.1.le).symm (g8 hd.2.le).symm);exact q8p l ji z.1 (h5.2.1.trans u3.symm)
  have vw:w2.2.1.1=st.2.1.1:=by
    have u3:st.2.1.1.vec=(((((∏ i,(ta i).1)*(∏ i,∏ p∈S i,p)*r):ℕ):ℤ),(n:ℤ)):=(by rw[<-va];exact yk (g8 he.1.le).symm (g8 he.2.le).symm);exact q8p l js h3.1 (h5.2.2.1.trans u3.symm)
  have vs:w2.1.1.2=st.1.1.2:=by{
funext i;apply y3;rw[h5.2.2.2.1 i]
have h1:(st.1.1.2 i).1=((st.1.1.2 i).1 \ (st.2.1.2 i).1)∪((st.1.1.2 i).1∩(st.2.1.2 i).1):=(Finset.sdiff_union_inter _ _).symm;have ho:=wp (o i);set q:=y8 (o i)
conv_rhs=>rw[h1,ho]
rw[Finset.singleton_union]}
  have vt:w2.2.1.2=st.2.1.2:=by{
funext i;apply y3;rw[h5.2.2.2.2.1 i]
have h1:(st.2.1.2 i).1=((st.2.1.2 i).1 \ (st.1.1.2 i).1)∪((st.2.1.2 i).1∩(st.1.1.2 i).1):=(Finset.sdiff_union_inter _ _).symm;have hy:=wp (v i);set q:=y8 (v i)
conv_rhs=>rw[h1,hy]
rw[Finset.singleton_union,Finset.inter_comm]}
  exact yk (y3 (yk vu vs)) (y3 (yk vw vt))
lemma qf2 {x h k M N J_aux R_pow D_cnt:ℕ}
  (hx:16<=x) (hh:1<=h) (hk:1<=k) (hM:1<=M) (hN:1<=N)
  (J:Finset ℕ) (o:(q0i J k).card=k)
  (v1:∀ j0∈q0i J k,j0< q6j x)
  (h3:∀ j0∈q0i J k,0< ∑ p∈q02 x h j0,(1/(p:ℝ)))
  (α β:ℕ->ℂ) (j:ℤ) {A0 Cα Cβ pMin Vmin:ℝ}
  (c3:2<=q3 ((M*N:ℕ):ℝ))
  (wt:1<=(q3 ((M*N:ℕ):ℝ))^A0)
  (k0:0<=Cα) (k1:0<=Cβ) (hv:0< pMin) (ho:0< Vmin)
  (hz:5*(2:ℝ)^j<(q1n x:ℝ))
  (uv:∀ d:ℕ,(∀ i:Fin k,∀ p,p ∣ d->p∈(q3s (by omega:1<=x) J o h3).pool i->True)->
    (d:ℝ)<=(∏ i:Fin k,(⌊qb (2*q12 x (q4k J o i))⌋₊:ℝ)^J_aux)->
    (d:ℝ)<(2:ℝ)^D_cnt)
  (hl:∀ i:Fin k,∀ p∈(q3s (by omega:1<=x) J o h3).pool i,pMin<=(p:ℝ))
  (hy:∀ i:Fin k,Vmin<=(q3s (by omega:1<=x) J o h3).V i)
  (hb:∀ m∈q8 M (2*M),‖α m‖<=Cα)
  (hd:∀ n∈q8 N (2*N),‖β n‖<=Cβ)
  (h5:∀ m∈q8 M (2*M),α m≠0->m.Coprime h/\∀ p∈m.primeFactors,q1n x< p)
  (h6:∀ n∈q8 N (2*N),β n≠0->n.Coprime h/\∀ p∈n.primeFactors,q1n x< p) :
  let P:=q3s (by omega:1<=x) J o h3
  let cfgOf:ℕ->Mod8bDynCfg:=fun D_idx=>
    { x:=x,h:=h,k:=k,M:=M,N:=N,J_aux:=J_aux,R_pow:=R_pow,D_idx:=D_idx,
      hx:=hx,hh:=hh,hk:=hk,hM:=hM,hN:=hN,P:=P,
      hV_eq:=fun _=>rfl,hPoolCopH:=fun _ _ hp=>q5k hp,
      j:=j,A0:=A0,L:=q3 ((M*N:ℕ):ℝ),hL:=c3,
      b:=q4y,α:=α,β:=β }
  let Y:ℝ:=(2:ℝ)^j;let L:ℝ:=q3 ((M*N:ℕ):ℝ);let Bpair:ℝ:=Cα^2*Cβ^2*(4*((4*((M*N:ℕ):ℝ)/Y)*(1+q3 ((4*(M*N):ℕ):ℝ))^3+((4*(M*N):ℕ):ℝ)^(3/4:ℝ)*(1+q3 ((4*(M*N):ℕ):ℝ))^2)+(8*(L^A0)^2*L^A0/Y)*(88*((M*N:ℕ):ℝ)*(1+q3 ((4*(M*N):ℕ):ℝ))^3))
  ‖q5c x h k J M N α β j A0 - ∑ D_idx∈qi D_cnt,q2c (fun _ : (cfgOf D_idx).PhysState=>(cfgOf D_idx).κ_J) (cfgOf D_idx).fD
        (q0k (fun _ : (cfgOf D_idx).PhysState=>(cfgOf D_idx).κ_J) (cfgOf D_idx).TD (cfgOf D_idx).fD)/
        ((cfgOf D_idx).D:ℂ)‖<=
    16*Y^2*(((k*J_aux^2+k*J_aux*(2*k):ℕ):ℝ)*(1/(pMin*Vmin)))*Bpair+
    (q27 x h k J)^(-2:ℝ)*(16*Y^2*(∑ p∈(q0i J k).biUnion (fun i=>q02 x h i),(1/((p:ℝ)^2)))*(Cα^2*Cβ^2*(4*((4*((M*N:ℕ):ℝ)/Y)*(1+q3 ((4*(M*N):ℕ):ℝ))^3+((4*(M*N):ℕ):ℝ)^(3/4:ℝ)*(1+q3 ((4*(M*N):ℕ):ℝ))^2))))+
    11264*((k:ℝ)/(pMin*Vmin))*((M*N:ℕ):ℝ)*Y*Cα^2*Cβ^2*((L^A0)^2*L^A0)*(1+q3 ((4*(M*N):ℕ):ℝ))^3:=by
 intro P cfgOf Y L Bpair;have hw:1<=x:=by omega
 have cs:0< Y:=by dsimp[Y];positivity
 have hq:(∏ i:Fin k,P.V i)=q27 x h k J:=q8r hw J o h3;have v:0< q27 x h k J:=hq ▸ vp fun i _=>P.V_pos i;have h9:∀ i:Fin k,∀ p∈P.pool i,p<=q1n x:=fun i p hp=>q9q hx (v1 _ (q4v J o i)) hp;have k2:=q74 (k:=k) hw hh hM hN J α β j A0;dsimp only at k2
 have ht :(∑ D_idx∈qi D_cnt,q2c (fun _ : (cfgOf D_idx).PhysState=>(cfgOf D_idx).κ_J) (cfgOf D_idx).fD (q0k (fun _ : (cfgOf D_idx).PhysState=>(cfgOf D_idx).κ_J) (cfgOf D_idx).TD (cfgOf D_idx).fD)/((cfgOf D_idx).D:ℂ))=((((q27 x h k J)^(-2:ℝ):ℝ)):ℂ)*∑ ta:(i:Fin k)->q01 P i,∑ tb:(i:Fin k)->q01 P i,
        let a:=∏ i:Fin k,(ta i).1;let b:=∏ i:Fin k,(tb i).1
        if qy a b then ∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)*((∑ tup:(i:Fin k)->Fin J_aux->q01 P i,if (∀ i:Fin k,Function.Injective (fun l:Fin J_aux=>(tup i l).1))/\(∀ i:Fin k,∀ l:Fin J_aux,¬ ((tup i l).1 ∣ a*b)) then ∏ i:Fin k,∏ l:Fin J_aux,(1:ℝ)/(((tup i l).1:ℝ)*P.V i) else 0:ℝ):ℂ)
        else 0:=by
  have w1:∀ D_idx∈qi D_cnt,q2c (fun _ : (cfgOf D_idx).PhysState=>(cfgOf D_idx).κ_J) (cfgOf D_idx).fD
        (q0k (fun _ : (cfgOf D_idx).PhysState=>(cfgOf D_idx).κ_J) (cfgOf D_idx).TD (cfgOf D_idx).fD)/
        ((cfgOf D_idx).D:ℂ)=
      ((((q27 x h k J)^(-2:ℝ):ℝ)):ℂ)*∑ ta:(i:Fin k)->q01 P i,∑ tb:(i:Fin k)->q01 P i,
          let a:=∏ i:Fin k,(ta i).1;let b:=∏ i:Fin k,(tb i).1
          if qy a b then ∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)*((((J_aux.factorial:ℝ)^k*(q27 x h k J)^(-(J_aux:ℝ)))*∑ S:(i:Fin k)->{ S:Finset ℕ // S∈((P.pool i).filter (fun p=>¬ (p ∣ a*b))).powersetCard J_aux },if (2:ℝ)^D_idx<=((∏ i:Fin k,∏ p∈(S i).1,p:ℕ):ℝ)/\((∏ i:Fin k,∏ p∈(S i).1,p:ℕ):ℝ)<2*(2:ℝ)^D_idx then (1:ℝ)/((∏ i:Fin k,∏ p∈(S i).1,p:ℕ):ℝ) else 0:ℝ):ℂ)
          else 0:=fun D_idx _=>by
    have h1:=qk8 (cfgOf D_idx) h9 hz h5 h6;simpa only [cfgOf,Mod8bDynCfg.V_tot,hq,Mod8bDynCfg.D,Mod8bDynCfg.Y,qn7] using h1
  rw[q6 rfl w1,<-qd];congr 1;rw[qo];refine q6 rfl fun ta _=>?_;rw[qo];refine q6 rfl fun tb _=>?_;set a:=∏ i:Fin k,(ta i).1;set b:=∏ i:Fin k,(tb i).1
  by_cases z:qy a b
  {
simp_rw[v8 z];rw[qo (s:=qi D_cnt)];refine q6 rfl fun m _=>?_;rw[qo (s:=qi D_cnt)];refine q6 rfl fun n _=>?_;rw[qo (s:=qi D_cnt)];refine q6 rfl fun r _=>?_;rw[qo (s:=qi D_cnt)];refine q6 rfl fun s _=>?_;rw[<-qd,<-ml,<-qd];congr 2;rw[qo]
have hg :(∑ S:(i:Fin k)->{ S:Finset ℕ // S∈((P.pool i).filter (fun p=>¬ (p ∣ a*b))).powersetCard J_aux },∑ D_idx∈qi D_cnt,if (2:ℝ)^D_idx<=((∏ i:Fin k,∏ p∈(S i).1,p:ℕ):ℝ)/\((∏ i:Fin k,∏ p∈(S i).1,p:ℕ):ℝ)<2*(2:ℝ)^D_idx then (1:ℝ)/((∏ i:Fin k,∏ p∈(S i).1,p:ℕ):ℝ) else 0)=∑ S:(i:Fin k)->{ S:Finset ℕ // S∈((P.pool i).filter (fun p=>¬ (p ∣ a*b))).powersetCard J_aux },(1:ℝ)/((∏ i:Fin k,∏ p∈(S i).1,p:ℕ):ℝ):=by{
refine q6 rfl fun S _=>?_;set d:=∏ i:Fin k,∏ p∈(S i).1,p;have dt:1<=d:=vp fun i _=>vp fun p hp=>(P.prime_mem i p (q4.mp ((qh.mp (S i).2).1 hp)).1).pos
have hf:(d:ℝ)<=∏ i:Fin k,(⌊qb (2*q12 x (q4k J o i))⌋₊:ℝ)^J_aux:=by{
have wv:d<=∏ i:Fin k,(⌊qb (2*q12 x (q4k J o i))⌋₊)^J_aux:=by{
dsimp only[d];refine co fun i _=>?_;have kd:=(qh.mp (S i).2).2
calc
 (∏ p∈(S i).1,p)<=∏ _p∈(S i).1,⌊qb (2*q12 x (q4k J o i))⌋₊:=by
  refine co fun p hp=>?_;have d2:=(q4.mp ((qh.mp (S i).2).1 hp)).1;exact (qr.mp (q4.mp d2).1).2
 _ = (⌊qb (2*q12 x (q4k J o i))⌋₊)^J_aux:=by rw[zr,kd]}
exact_mod_cast wv}
have ct:(d:ℝ)<(2:ℝ)^D_cnt:=uv d (fun _ _ _ _=>trivial) hf;let h4:ℕ:=fg 2 d;have jb:(2:ℝ)^h4<=(d:ℝ):=by exact_mod_cast r8 2 (by omega)
have ja:(d:ℝ)<2*(2:ℝ)^h4:=by
  have h1:d<2^(h4+1):=ps (by norm_num) d
  have h2:(d:ℝ)<(2:ℝ)^(h4+1):=(by exact_mod_cast h1);rwa[pow_succ'] at h2
have hu:h4∈qi D_cnt:=by
  rw[vv];by_contra hge;push Not at hge;have dq:(2:ℝ)^D_cnt<=(2:ℝ)^h4:=gg (by norm_num) hge
  linarith
rw[yo h4]
. rw[v8 ⟨jb,ja⟩]
. intro b0 _ ha;rw[qu];rintro ⟨hlo,hhi⟩
  rcases lt_or_gt_of_ne ha with hlt | hgt
  {
have : 2*(2:ℝ)^b0<=(2:ℝ)^h4:=by
 rw[<-pow_succ'];exact gg (by norm_num) (fh hlt)
linarith}
  {
have : 2*(2:ℝ)^h4<=(2:ℝ)^b0:=by
 rw[<-pow_succ'];exact gg (by norm_num) (fh hgt)
linarith}
. intro a0;exact cy hu a0}
rw[hg,<-hq];exact qdn P (a*b)}
  . simp[z]
 have hr :‖((((q27 x h k J)^(-2:ℝ):ℝ)):ℂ)*(∑ a∈jx x h k J,∑ b∈jx x h k J,if qy a b then ∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ) else 0) - ∑ D_idx∈qi D_cnt,q2c (fun _ : (cfgOf D_idx).PhysState=>(cfgOf D_idx).κ_J) (cfgOf D_idx).fD
          (q0k (fun _ : (cfgOf D_idx).PhysState=>(cfgOf D_idx).κ_J) (cfgOf D_idx).TD (cfgOf D_idx).fD)/
          ((cfgOf D_idx).D:ℂ)‖<=
    16*Y^2*(((k*J_aux^2+k*J_aux*(2*k):ℕ):ℝ)*(1/(pMin*Vmin)))*Bpair:=by
  rw[ht,<-u7,vn,ve,vb,wi (wx v _)];have h8:=q8g hw J o h3;have u1:=q8a P
  have jt :(∑ a∈jx x h k J,∑ b∈jx x h k J,if qy a b then ∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ) else 0) - (∑ ta:(i:Fin k)->q01 P i,∑ tb:(i:Fin k)->q01 P i,
        let a:=∏ i:Fin k,(ta i).1;let b:=∏ i:Fin k,(tb i).1
        if qy a b then ∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)*((∑ tup:(i:Fin k)->Fin J_aux->q01 P i,if (∀ i:Fin k,Function.Injective (fun l:Fin J_aux=>(tup i l).1))/\(∀ i:Fin k,∀ l:Fin J_aux,¬ ((tup i l).1 ∣ a*b)) then ∏ i:Fin k,∏ l:Fin J_aux,(1:ℝ)/(((tup i l).1:ℝ)*P.V i) else 0:ℝ):ℂ)
        else 0)=
      ∑ ta:(i:Fin k)->q01 P i,∑ tb:(i:Fin k)->q01 P i,
        let a:=∏ i:Fin k,(ta i).1;let b:=∏ i:Fin k,(tb i).1
        if qy a b then ((1 - ∑ tup:(i:Fin k)->Fin J_aux->q01 P i,if (∀ i:Fin k,Function.Injective (fun l:Fin J_aux=>(tup i l).1))/\(∀ i:Fin k,∀ l:Fin J_aux,¬ ((tup i l).1 ∣ a*b)) then ∏ i:Fin k,∏ l:Fin J_aux,(1:ℝ)/(((tup i l).1:ℝ)*P.V i) else 0:ℝ):ℂ)*∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)
        else 0:=by
    have js :(∑ a∈jx x h k J,∑ b∈jx x h k J,if qy a b then ∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ) else 0)=∑ ta:(i:Fin k)->q01 P i,∑ tb:(i:Fin k)->q01 P i,if qy (∏ i:Fin k,(ta i).1) (∏ i:Fin k,(tb i).1) then ∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j (∏ i:Fin k,(ta i).1):ℂ)*(jv j (∏ i:Fin k,(tb i).1):ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q4z h A0 L Y (((∏ i:Fin k,(tb i).1)*m*n:ℤ)-((∏ i:Fin k,(ta i).1)*r*s:ℤ))
             ((∏ i:Fin k,(ta i).1:ℕ):ℤ) ((∏ i:Fin k,(tb i).1:ℕ):ℤ)
          else 0:=by
      rw[h8,ba (fun a _ b _ h=>u1 h)];exact q6 rfl fun ta _=>ba (fun a _ b _ h=>u1 h)
    rw[js,<-ym];refine q6 rfl fun ta _=>?_;rw[<-ym];refine q6 rfl fun tb _=>?_;dsimp only
    by_cases z:qy (∏ i:Fin k,(ta i).1) (∏ i:Fin k,(tb i).1)
    . rw[v8 z,v8 z,v8 z,qd];rw[<-ym];refine q6 rfl fun m _=>?_;rw[qd,<-ym];refine q6 rfl fun n _=>?_;rw[qd,<-ym];refine q6 rfl fun r _=>?_;rw[qd,<-ym];refine q6 rfl fun s _=>?_;push_cast;ring
    . simp[z]
  rw[jt]
  have v3:∀ i:Fin k,(∑ p∈P.pool i,(1:ℝ)/((p:ℝ)*P.V i))=1:=fun i=>by{
have c4:0< P.V i:=P.V_pos i
calc (∑ p∈P.pool i,(1:ℝ)/((p:ℝ)*P.V i))
    = (1/P.V i)*∑ p∈P.pool i,(1/(p:ℝ)):=by{
rw[qd];refine q6 rfl fun p _=>by ring}
  _ = (1/P.V i)*P.V i:=rfl
  _ = 1:=by field_simp [c4.ne']}
  have vt:∀ i:Fin k,∀ p∈P.pool i,(1:ℝ)/((p:ℝ)*P.V i)<=1/(pMin*Vmin):=fun i p hp=>gh (b9 hv ho) (ql (hl i p hp) (hy i) ho.le (c9 hv.le (hl i p hp)))
  have ug :‖∑ ta:(i:Fin k)->q01 P i,∑ tb:(i:Fin k)->q01 P i,
        let a:=∏ i:Fin k,(ta i).1;let b:=∏ i:Fin k,(tb i).1
        if qy a b then ((1 - ∑ tup:(i:Fin k)->Fin J_aux->q01 P i,if (∀ i:Fin k,Function.Injective (fun l:Fin J_aux=>(tup i l).1))/\(∀ i:Fin k,∀ l:Fin J_aux,¬ ((tup i l).1 ∣ a*b)) then ∏ i:Fin k,∏ l:Fin J_aux,(1:ℝ)/(((tup i l).1:ℝ)*P.V i) else 0:ℝ):ℂ)*∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)
        else 0‖<=
      (∑ a∈jx x h k J,if jv j a≠0 then (1:ℝ) else 0)*
      (∑ b∈jx x h k J,if jv j b≠0 then (1:ℝ) else 0)*
      (((k*J_aux^2+k*J_aux*(2*k):ℕ):ℝ)*(1/(pMin*Vmin))*Bpair):=by
    have j2 :(∑ a∈jx x h k J,if jv j a≠0 then (1:ℝ) else 0)*(∑ b∈jx x h k J,if jv j b≠0 then (1:ℝ) else 0)=∑ ta:(i:Fin k)->q01 P i,∑ tb:(i:Fin k)->q01 P i,if jv j (∏ i,(ta i).1)≠0/\jv j (∏ i,(tb i).1)≠0 then (1:ℝ) else 0:=by{
rw[h8,ba (fun a _ b _ h=>u1 h),vj];refine q6 rfl fun ta _=>?_;rw[qd];refine q6 rfl fun tb _=>by by_cases h1:jv j (∏ i,(ta i).1)≠0 <;> by_cases h2:jv j (∏ i,(tb i).1)≠0 <;> simp[h1,h2]}
    rw[j2,vj];simp_rw[vj];refine (zh _ _).trans (qc fun ta _=>(zh _ _).trans (qc fun tb _=>?_));set a:=∏ i:Fin k,(ta i).1;set b:=∏ i:Fin k,(tb i).1
    by_cases z:qy a b
    {
rw[v8 z]
by_cases he:jv j a≠0/\jv j b≠0
. rw[v8 he,zf,vn,ve,vb];have vc:1<=a:=vp fun i _=>(P.prime_mem i _ (ta i).2).pos;have vs:1<=b:=vp fun i _=>(P.prime_mem i _ (tb i).2).pos
  have w0:=qnn (J:=J_aux) P.pool P.V (fun i p hp=>P.prime_mem i p hp)
    P.V_pos v3 vt (yf vc vs)
  have vw:(a*b).primeFactors.card<=2*k:=by{
have ab:(a*b).primeFactors ⊆
  (qa.image fun i:Fin k=>(ta i).1)∪(qa.image fun i:Fin k=>(tb i).1):=by
 intro p hp
 rcases gu.mp hp with ⟨hpr,hdvd,_⟩
 rw[bp,vl,vl]
 rcases hpr.dvd_mul.mp hdvd with hpa | hpb
 . obtain ⟨i,_,hi⟩:=q17 hpr qa _ hpa;exact Or.inl ⟨i,qe _,((zz hpr (P.prime_mem i _ (ta i).2)).mp hi).symm⟩
 . obtain ⟨i,_,hi⟩:=q17 hpr qa _ hpb;exact Or.inr ⟨i,qe _,((zz hpr (P.prime_mem i _ (tb i).2)).mp hi).symm⟩
calc (a*b).primeFactors.card
  <= ((qa.image fun i:Fin k=>(ta i).1)∪(qa.image fun i:Fin k=>(tb i).1)).card:=wk ab
 _ <=(qa.image fun i:Fin k=>(ta i).1).card+(qa.image fun i:Fin k=>(tb i).1).card:=br _ _
 _ <=k+k:=ss (dh.trans (by simp)) (dh.trans (by simp))
 _ = 2*k:=by omega}
  have u2:|1 - ∑ tup:(i:Fin k)->Fin J_aux->q01 P i,if (∀ i:Fin k,Function.Injective (fun l:Fin J_aux=>(tup i l).1))/\(∀ i:Fin k,∀ l:Fin J_aux,¬ ((tup i l).1 ∣ a*b)) then ∏ i:Fin k,∏ l:Fin J_aux,(1:ℝ)/(((tup i l).1:ℝ)*P.V i)
     else 0|<=((k*J_aux^2+k*J_aux*(2*k):ℕ):ℝ)*(1/(pMin*Vmin)):=by
    rw[vz w0.1];refine w0.2.trans (q7 ?_ (by positivity))
    exact_mod_cast (ua (ye (k*J_aux) vw) (k*J_aux^2))
  have va:a∈jx x h k J:=h8 ▸ ch _ (qe ta);have vi:b∈jx x h k J:=h8 ▸ ch _ (qe tb)
  have ji :‖∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)‖<=Bpair:=((zh _ _).trans (qc fun _ _=>(zh _ _).trans (qc fun _ _=>(zh _ _).trans (qc fun _ _=>zh _ _)))).trans
     (qiq hw hh hM hN J α β j wt k0 k1 va vi z he.1 he.2 hb hd (fun m hm ha=>(h5 m hm ha).1) (fun n hn ha=>(h6 n hn ha).1))
  exact ql u2 ji (v7 _) (by positivity)
. rw[qu he,zn]
  have h0:jv j a=0\/jv j b=0:=by tauto
  have w2:(∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ))=0:=qx fun _ _=>qx fun _ _=>
     qx fun _ _=>qx fun _ _=>by rcases h0 with h0 | h0 <;> simp[h0]
  rw[w2,zk,gr]}
    {
rw[qu z,gr]
have hj:0<=Bpair:=by
  have h1:(1:ℝ)<=((4*(M*N):ℕ):ℝ):=by exact_mod_cast (by nlinarith:1<=4*(M*N))
  have:=w7 h1;dsimp[Bpair];positivity
split_ifs <;> positivity}
  have h7:=qow (h:=h) (k:=k) hw J j
  have j1:0<=∑ a∈jx x h k J,if jv j a≠0 then (1:ℝ) else 0:=
    qw fun _ _=>by split_ifs <;> norm_num
  have hj:0<=Bpair:=by{
have h1:(1:ℝ)<=((4*(M*N):ℕ):ℝ):=by exact_mod_cast (by nlinarith:1<=4*(M*N))
have:=w7 h1;dsimp[Bpair];positivity}
  calc
    (q27 x h k J)^(-2:ℝ)*‖_‖
        <= (q27 x h k J)^(-2:ℝ)*((4*Y*q27 x h k J)*(4*Y*q27 x h k J)*(((k*J_aux^2+k*J_aux*(2*k):ℕ):ℝ)*(1/(pMin*Vmin))*Bpair)):=by{
refine q5 (ug.trans ?_) (by positivity)
exact q7 (ql h7 h7 j1 (by positivity)) (by positivity)}
    _ = 16*Y^2*(((k*J_aux^2+k*J_aux*(2*k):ℕ):ℝ)*(1/(pMin*Vmin)))*Bpair:=by{
rw[show (-2:ℝ)=-((2:ℕ):ℝ) by norm_num,z8 v.le,qq]
field_simp [v.ne'];ring}
 have u3 :‖((((q27 x h k J)^(-2:ℝ):ℝ)):ℂ)*∑ a∈jx x h k J,∑ b∈jx x h k J,if ¬ qy a b then (jv j a:ℂ)*(jv j b:ℂ)*∑ q∈q9 1 (⌊((4*M*N+h:ℕ):ℝ)/Y⌋₊+1),∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),if m*n+h=a*q/\r*s+h=b*q then α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s) else 0
        else 0‖<=
    (q27 x h k J)^(-2:ℝ)*(16*Y^2*(∑ p∈(q0i J k).biUnion (fun i=>q02 x h i),(1/((p:ℝ)^2)))*(Cα^2*Cβ^2*(4*((4*((M*N:ℕ):ℝ)/Y)*(1+q3 ((4*(M*N):ℕ):ℝ))^3+((4*(M*N):ℕ):ℝ)^(3/4:ℝ)*(1+q3 ((4*(M*N):ℕ):ℝ))^2)))):=by
  rw[vn,ve,vb,wi (wx v _)];refine q5 ?_ (by positivity)
  have b4 :‖∑ a∈jx x h k J,∑ b∈jx x h k J,if ¬ qy a b then (jv j a:ℂ)*(jv j b:ℂ)*∑ q∈q9 1 (⌊((4*M*N+h:ℕ):ℝ)/Y⌋₊+1),∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),if m*n+h=a*q/\r*s+h=b*q then α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s) else 0
        else 0‖<=
      ∑ a∈jx x h k J,∑ b∈jx x h k J,if ¬ qy a b then jv j a*jv j b*∑ q∈q9 1 (⌊((4*M*N+h:ℕ):ℝ)/Y⌋₊+1),∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),if m*n+h=a*q/\r*s+h=b*q then ‖α m‖*‖α r‖*‖β n‖*‖β s‖ else 0
        else 0:=by
    refine (zh _ _).trans (qc fun a _=>(zh _ _).trans (qc fun b _=>?_))
    by_cases vu:¬ qy a b
    {
rw[v8 vu,v8 vu,vn,vn,ve,ve,vb,vb,vz (q1g j a),vz (q1g j b)];refine q5 ?_ (qs (q1g j a) (q1g j b));refine (zh _ _).trans (qc fun _ _=>(zh _ _).trans (qc fun _ _=>(zh _ _).trans (qc fun _ _=>(zh _ _).trans (qc fun _ _=>(zh _ _).trans (qc fun _ _=>?_)))))
split_ifs
. simp only[vn,RCLike.norm_conj];rfl
. simp}
    . rw[qu vu,qu vu,gr]
  exact b4.trans (qhg hw hh hM hN J j k0 k1 hb hd (fun m hm ha=>(h5 m hm ha).1) (fun n hn ha=>(h6 n hn ha).1))
 have uf:=qm2 hw hh hM hN J o h3 α β j wt k0 k1 hv ho hl hy hb hd;rw[k2];have a4:∀ (c1 s1 s2 d1:ℂ),(c1+s1-s2)-d1=(c1-d1)+s1-s2:=fun _ _ _ _=>by ring
 rw[a4]
 calc
  ‖_‖<=‖_+_‖+‖_‖:=nf _ _
  _ <=(‖_‖+‖_‖)+‖_‖:=zb (k9 _ _) zo
  _ <=_:=zb (zb hr u3) uf
def q0q {cfg:Mod8bDynCfg} (c:cfg.PhysPrimeTuple):Finset ℕ:=(Fintype.piFinset fun i:Fin cfg.k=>(c i).1).image fun b=>cfg.cProd c/∏ i:Fin cfg.k,b i
lemma qn4 {l:Mod8bDynCfg} (c:l.PhysPrimeTuple) :(q0q c).card<=(l.J_aux+1)^l.k:=by
 unfold q0q;refine dh.trans ?_;rw[pe];have o:∀ i:Fin l.k,(c i).1.card=l.J_aux+1:=fun i=>(qh.mp (c i).2).2;simp[o]
lemma ql7 {o:Mod8bDynCfg} (c:o.PhysPrimeTuple) :∀ d∈q0q c,0< d:=by
 intro d hd;obtain ⟨b,hb,rfl⟩:=vl.mp hd;have l:=bc.mp hb
 have z:(∏ i:Fin o.k,b i) ∣ o.cProd c:=by
  unfold Mod8bDynCfg.cProd;exact mg _ _ fun i _=>vr _ (l i)
 have h0:=o.cProd_pos c;have v:0< ∏ i:Fin o.k,b i:=vp fun i _=>(o.P.prime_mem i (b i) ((qh.mp (c i).2).1 (l i))).pos;exact dy (g6 h0 z) v
def q08 (cfg:Mod8bDynCfg) (lam:Fin cfg.k->ℝ) (Dset:Finset ℕ) (r:ℝ):Prop:=q4q Dset ⌊cfg.Y^(1/5:ℝ)⌋₊ (cfg.Y^(-(7/10:ℝ))) r/\∀ (I:Finset (Fin cfg.k)) (hI:I.Nonempty),q2u Dset cfg.P.pool (fun i p=>(1:ℝ)/((p:ℝ)*cfg.P.V i)) lam I hI r<=qb (-lam (I.max' hI)/4)
def q10 (cfg:Mod8bDynCfg) (lam:Fin cfg.k->ℝ) (s:cfg.PhysState):Prop:=q08 cfg lam (q0q s.1.2)
 (qb6 cfg.leftMode cfg.h s.1.1.1.1.1 s.1.1.1.2)
def q5q (cfg:Mod8bDynCfg) (lam:Fin cfg.k->ℝ):cfg.PhysState->cfg.PhysState->ℂ:=qo4 (q10 cfg lam) cfg.TD
lemma ql6 (i:Mod8bDynCfg) (lam:Fin i.k->ℝ) :qoo (q5q i lam)=q5q i lam:=by rw[q5q,qpp,i.TD_selfAdj]
def qgl (S h:ℕ) :MatResidue S h ≃
  { t:ZMod S × ZMod S × ZMod S × ZMod S // t.1*t.2.2.2-t.2.2.1*t.2.1=(h:ZMod S) } where
 toFun G:=⟨(G.u0,G.c0,G.v0,G.d0),G.hdet⟩
 invFun t:=⟨t.1.1,t.1.2.1,t.1.2.2.1,t.1.2.2.2,t.2⟩
 left_inv:=fun ⟨_,_,_,_,_⟩=>rfl
 right_inv:=fun ⟨⟨_,_,_,_⟩,_⟩=>rfl
instance mod8b_instDecEqMatRes (S h:ℕ):DecidableEq (MatResidue S h):=Equiv.decidableEq (qgl S h)
instance mod8b_instFintypeMatRes (S h:ℕ) [NeZero S]:Fintype (MatResidue S h):=Fintype.ofEquiv _ (qgl S h).symm
def q1t {S d h:ℕ} (hd:d ∣ S) (G:MatResidue S h):MatResidue d h where
 u0:=yr hd (ZMod d) G.u0
 c0:=yr hd (ZMod d) G.c0
 v0:=yr hd (ZMod d) G.v0
 d0:=yr hd (ZMod d) G.d0
 hdet:=by
  have h1:=qt (yr hd (ZMod d)) G.hdet;simpa only [map_sub,dd,nc] using h1
private lemma q8s {m n:ℕ} (f g:ZMod m →+* ZMod n) (x:ZMod m):f x=g x:=by
 obtain ⟨k,rfl⟩:=nr x;rw[kp,kp]
def q92 {a b h:ℕ} (hcop:qy a b) :MatResidue (a*b) h ≃ MatResidue a h × MatResidue b h where
 toFun G:=(q1t (v6 a b) G,q1t (gz b a) G)
 invFun p:=
  let e:=(ZMod.chineseRemainder hcop).symm
  { u0:=e (p.1.u0,p.2.u0)
    c0:=e (p.1.c0,p.2.c0)
    v0:=e (p.1.v0,p.2.v0)
    d0:=e (p.1.d0,p.2.d0)
    hdet:=by
     apply (ZMod.chineseRemainder hcop).injective;simp only[e,map_sub,dd,nc,RingEquiv.apply_symm_apply]
     exact yk p.1.hdet p.2.hdet }
 left_inv G:=by{
have hcr:∀ x:ZMod (a*b),(ZMod.chineseRemainder hcop) x=(yr (v6 a b) (ZMod a) x,yr (gz b a) (ZMod b) x):=fun x=>yk
   (q8s ((RingHom.fst _ _).comp (ZMod.chineseRemainder hcop).toRingHom) (yr (v6 a b) (ZMod a)) x)
   (q8s ((RingHom.snd _ _).comp (ZMod.chineseRemainder hcop).toRingHom) (yr (gz b a) (ZMod b)) x)
have hproj:∀ x:ZMod (a*b),(ZMod.chineseRemainder hcop).symm
    (yr (v6 a b) (ZMod a) x,yr (gz b a) (ZMod b) x)=x:=fun x=>by
  rw[<-hcr x];exact (ZMod.chineseRemainder hcop).symm_apply_apply x
cases G with | mk u c v d hd=>
  dsimp only[q1t];simp only[hproj]}
 right_inv p:=by{
rcases p with ⟨Ga,Gb⟩
have h1:∀ (x:ZMod a) (y:ZMod b),yr (v6 a b) (ZMod a) ((ZMod.chineseRemainder hcop).symm (x,y))=x:=fun x y=>by{
have hheq:=q8s (yr (v6 a b) (ZMod a))
 ((RingHom.fst _ _).comp (ZMod.chineseRemainder hcop).toRingHom) ((ZMod.chineseRemainder hcop).symm (x,y))
rw[hheq];exact qt Prod.fst ((ZMod.chineseRemainder hcop).apply_symm_apply (x,y))}
have h2:∀ (x:ZMod a) (y:ZMod b),yr (gz b a) (ZMod b) ((ZMod.chineseRemainder hcop).symm (x,y))=y:=fun x y=>by{
have hheq:=q8s (yr (gz b a) (ZMod b))
 ((RingHom.snd _ _).comp (ZMod.chineseRemainder hcop).toRingHom) ((ZMod.chineseRemainder hcop).symm (x,y))
rw[hheq];exact qt Prod.snd ((ZMod.chineseRemainder hcop).apply_symm_apply (x,y))}
cases Ga;cases Gb
refine yk ?_ ?_ <;> (dsimp only[q1t];simp only[h1,h2])}
def q4g {p h:ℕ} (hp:vm p) (G:MatResidue p h):Fin (p+1):=haveI:Fact p.Prime:=⟨hp⟩
 if G.u0≠0 then ⟨(-G.c0*G.u0⁻¹).val,Nat.lt_succ_of_lt (ZMod.val_lt _)⟩
 else ⟨p,Nat.lt_succ_self p⟩
lemma qf1 {p h:ℕ} (hp:vm p) (h5:p.Coprime h)
   (G:MatResidue p h) (w:ℤ × ℤ) :
   G.u0*(w.1:ZMod p)+G.c0*(w.2:ZMod p)=0<->q47 p w (q4g hp G):=by
 have : Fact p.Prime:=⟨hp⟩;have v:(h:ZMod p)≠0:=by intro i;exact hp.not_dvd_one (h5.gcd_eq_one ▸ bo dvd_rfl ((nj h p).mp i))
 unfold q4g q47
 by_cases l:G.u0≠0
 {
rw[v8 l];have h3:(-G.c0*G.u0⁻¹).val< p:=ZMod.val_lt _;simp only[h3,↓reduceIte,yl];constructor
. intro i
  have h1:G.u0*((w.1:ZMod p)-(-G.c0*G.u0⁻¹)*(w.2:ZMod p))=0:=by{
calc G.u0*((w.1:ZMod p)-(-G.c0*G.u0⁻¹)*(w.2:ZMod p))
  = G.u0*(w.1:ZMod p)+(G.u0*G.u0⁻¹)*G.c0*(w.2:ZMod p):=by ring
 _ = G.u0*(w.1:ZMod p)+G.c0*(w.2:ZMod p):=by rw[nd l,zf]
 _ = 0:=i}
  exact mz.mp ((ly.mp h1).resolve_left l)
. intro i;rw[i]
  calc G.u0*((-G.c0*G.u0⁻¹)*(w.2:ZMod p))+G.c0*(w.2:ZMod p)
    = -(G.u0*G.u0⁻¹)*G.c0*(w.2:ZMod p)+G.c0*(w.2:ZMod p):=by ring
   _ = 0:=by rw[nd l];ring}
 . push Not at l;rw[qu (not_not.mpr l)];simp only[lt_irrefl,↓reduceIte,l,zn,m7];have o:G.c0≠0:=(by intro z;have hd:=G.hdet;rw[l,z] at hd;simp at hd;exact v hd.symm);exact ⟨fun i=>(ly.mp i).resolve_left o,fun i=>by rw[i,zk]⟩
lemma qlv {p h:ℕ} (hp:vm p) (j1:p.Coprime h) (o:Fin (p+1)) :letI:NeZero p:=⟨hp.ne_zero⟩
   (qa.filter fun G:MatResidue p h=>q4g hp G=o).card=p*(p-1):=by
 have:Fact p.Prime:=⟨hp⟩
 have he:(h:ZMod p)≠0:=by intro h0;exact hp.not_dvd_one (j1.gcd_eq_one ▸ bo dvd_rfl ((nj h p).mp h0))
 have hb:Fintype.card { x:ZMod p // x≠0 }=p-1:=by rw[Fintype.card_subtype_compl,ZMod.card,Fintype.card_subtype_eq]
 have h9:(qa:Finset ({ x:ZMod p // x≠0 } × ZMod p)).card=p*(p-1):=by rw[wj,l3,hb,ZMod.card,wy]
 rw[<-h9]
 by_cases j0:o.1< p
 {
refine cz (fun G hG=>(⟨G.u0,by
  intro j2;have ha:=(q4.mp hG).2;unfold q4g at ha;rw[qu (not_not.mpr j2)] at ha;have h5:p=o.1:=qt Fin.val ha
  omega⟩,G.v0)) ?_ ?_ ?_
. intro _ _;exact qe _
. intro G1 hG1 G2 hG2 heq;have h1:=(q4.mp hG1).2;have h2:=(q4.mp hG2).2;have l:G1.u0=G2.u0:=qt (fun x=>x.1.1) heq;have z:G1.v0=G2.v0:=qt Prod.snd heq
  have h7:G1.u0≠0:=by
    intro h0;unfold q4g at h1;rw[qu (not_not.mpr h0)] at h1;have h5:p=o.1:=qt Fin.val h1;omega
  have h8:G2.u0≠0:=l ▸ h7;unfold q4g at h1 h2;rw[v8 h7] at h1;rw[v8 h8] at h2;have h5:(-G1.c0*G1.u0⁻¹).val=(-G2.c0*G2.u0⁻¹).val:=(qt Fin.val h1).trans (qt Fin.val h2).symm;have hz:=ZMod.val_injective p h5
  have i:G1.c0=G2.c0:=by
    have hm:=qt (·*G1.u0) hz;rw[w8,fj h7,wh,l,w8,fj h8,wh] at hm;exact neg_inj.mp hm
  have h3:G1.d0=G2.d0:=by
    have h4:=G1.hdet;have h6:=G2.hdet;rw[l,i,z] at h4;have : G2.u0*(G1.d0-G2.d0)=0:=(by linear_combination h4-h6);exact mz.mp ((ly.mp this).resolve_left h8)
  cases G1;cases G2;dsimp only at l i z h3;subst l i z h3;rfl
. intro xt _
  let u:=xt.1.1;have hu:u≠0:=xt.1.2;let c:=-u*(o.1:ZMod p);let v:=xt.2;let d:=u⁻¹*((h:ZMod p)+v*c);let G:MatResidue p h:=⟨u,c,v,d,by dsimp only[d];rw[<-w8,nd hu];ring⟩
  refine ⟨G,q4.mpr ⟨qe _,?_⟩,?_⟩
  {
unfold q4g;rw[v8 hu];apply y7;dsimp only[G,c]
have hj : -(-u*(o.1:ZMod p))*u⁻¹=(o.1:ZMod p):=by
 calc -(-u*(o.1:ZMod p))*u⁻¹=(u*u⁻¹)*(o.1:ZMod p):=by ring
  _ = (o.1:ZMod p):=by rw[nd hu,zf]
rw[hj,g4 j0]}
  . exact yk (y3 rfl) rfl}
 {
have ht:o.1=p:=by omega
refine cz (fun G hG=>(⟨G.c0,by
  intro ho;have ha:=(q4.mp hG).2;unfold q4g at ha
  by_cases hu:G.u0≠0
  . rw[v8 hu] at ha;have h5:(-G.c0*G.u0⁻¹).val=o.1:=qt Fin.val ha;have:=ZMod.val_lt (-G.c0*G.u0⁻¹);omega
  . push Not at hu;have hd:=G.hdet;rw[hu,ho] at hd;simp at hd;exact he hd.symm⟩,G.d0)) ?_ ?_ ?_
. intro _ _;exact qe _
. intro G1 hG1 G2 hG2 heq;have h1:=(q4.mp hG1).2;have h2:=(q4.mp hG2).2;have i:G1.c0=G2.c0:=qt (fun x=>x.1.1) heq;have h3:G1.d0=G2.d0:=qt Prod.snd heq
  have hr:G1.u0=0:=by
    by_contra hu;unfold q4g at h1;rw[v8 hu] at h1;have h5:(-G1.c0*G1.u0⁻¹).val=o.1:=qt Fin.val h1;have:=ZMod.val_lt (-G1.c0*G1.u0⁻¹);omega
  have hl:G2.u0=0:=by
    by_contra hu;unfold q4g at h2;rw[v8 hu] at h2;have h5:(-G2.c0*G2.u0⁻¹).val=o.1:=qt Fin.val h2;have:=ZMod.val_lt (-G2.c0*G2.u0⁻¹);omega
  have hi:G2.c0≠0:=by intro ho;have hd:=G2.hdet;rw[hl,ho] at hd;simp at hd;exact he hd.symm
  have z:G1.v0=G2.v0:=by
    have h4:=G1.hdet;have h6:=G2.hdet;rw[hr,i] at h4;rw[hl] at h6;have : (G1.v0-G2.v0)*G2.c0=0:=(by linear_combination h6-h4);exact mz.mp ((ly.mp this).resolve_right hi)
  cases G1;cases G2;dsimp only at hr hl i z h3
  have l:_ = _:=hr.trans hl.symm;subst l i z h3;rfl
. intro xt _;let c:=xt.1.1;have hc:c≠0:=xt.1.2;let d:=xt.2;let v:=-(h:ZMod p)*c⁻¹
  let G:MatResidue p h:=⟨0,c,v,d,by
    dsimp only[v]
    calc (0:ZMod p)*d-(-(h:ZMod p)*c⁻¹)*c=(h:ZMod p)*(c⁻¹*c):=by ring
     _ = (h:ZMod p):=by rw[fj hc,wh]⟩
  refine ⟨G,q4.mpr ⟨qe _,?_⟩,?_⟩
  . unfold q4g;simp only[G,ne_eq,not_true_eq_false,↓reduceIte];exact y7 ht.symm
  . exact yk (y3 rfl) rfl}
lemma qeq {h:ℕ} (Ps:Finset ℕ)
  (o:∀ p∈Ps,vm p) (h6:∀ p∈Ps,p.Coprime h)
  (W:ℕ->Finset (ℤ × ℤ))
  (ha:∀ p∈Ps,(W p).Nonempty)
  (h0:∀ p∈Ps,∀ w∈W p,q7u p w) :
  let S:=∏ p∈Ps,p
  haveI:NeZero S:=⟨(vp fun p hp=>(o p hp).pos).ne'⟩
  (((qa.filter fun G0:MatResidue S h=>∀ p (hp:p∈Ps),∀ w∈W p,(q1t (vr _ hp) G0).u0*(w.1:ZMod p)+(q1t (vr _ hp) G0).c0*(w.2:ZMod p)=0).card:ℝ)/(q1j S:ℝ))=
  ∏ p∈Ps,if ∃ ℓ:Fin (p+1),∀ w∈W p,q47 p w ℓ then (1:ℝ)/((p:ℝ)+1) else 0:=by
 induction Ps using z5 with
 | empty=>
  have kd:q1j 1=1:=by unfold q1j;simp
  simp only[na,Finset.notMem_empty,IsEmpty.forall_iff,implies_true,Finset.filter_true,kd,b8,div_one]
  have:Unique (MatResidue 1 h):=
   { default:=⟨0,0,0,0,Subsingleton.elim _ _⟩
     uniq:=fun G=>by cases G;congr <;> exact Subsingleton.elim _ _ }
  exact_mod_cast (Fintype.card_unique (α:=MatResidue 1 h))
 | @insert p Ps hp_not ih=>
  have hp:vm p:=o p (vo p Ps);have j2:p.Coprime h:=h6 p (vo p Ps);have z:∀ q∈Ps,vm q:=fun q hq=>o q (qv hq);have he:∀ q∈Ps,q.Coprime h:=fun q hq=>h6 q (qv hq);have hf:∀ q∈Ps,(W q).Nonempty:=fun q hq=>ha q (qv hq);have hg:∀ q∈Ps,∀ w∈W q,q7u q w:=fun q hq=>h0 q (qv hq);set S':=∏ q∈Ps,q;have v:0< S':=vp fun q hq=>(z q hq).pos
  have:NeZero p:=⟨hp.ne_zero⟩
  have:NeZero S':=⟨v.ne'⟩
  have i:p.Coprime S':=n7 fun q hq=>by
   have k0:p≠q:=fun heq=>hp_not (heq ▸ hq);exact (mv hp (z q hq)).mpr k0
  have l:(∏ q∈insert p Ps,q)=p*S':=zm hp_not
  have:NeZero (p*S'):=⟨(yf hp.pos v).ne'⟩
  have:NeZero (∏ q∈insert p Ps,q):=⟨by rw[l];exact (yf hp.pos v).ne'⟩
  have hb :((qa.filter fun Gp:MatResidue p h=>∀ w∈W p,Gp.u0*(w.1:ZMod p)+Gp.c0*(w.2:ZMod p)=0).card:ℝ)/((p*(p^2-1):ℕ):ℝ)=if ∃ ℓ:Fin (p+1),∀ w∈W p,q47 p w ℓ then (1:ℝ)/((p:ℝ)+1) else 0:=by{
have h5:∀ Gp:MatResidue p h,(∀ w∈W p,Gp.u0*(w.1:ZMod p)+Gp.c0*(w.2:ZMod p)=0)<->(∀ w∈W p,q47 p w (q4g hp Gp)):=fun Gp=>forall₂_congr fun w _=>qf1 hp j2 Gp w
by_cases hi:∃ ℓ:Fin (p+1),∀ w∈W p,q47 p w ℓ
. rw[v8 hi];obtain ⟨hm,hd⟩:=hi;obtain ⟨w0,hj⟩:=ha p (vo p Ps)
  have ho:(qa.filter fun Gp:MatResidue p h=>∀ w∈W p,Gp.u0*(w.1:ZMod p)+Gp.c0*(w.2:ZMod p)=0)=qa.filter fun Gp:MatResidue p h=>q4g hp Gp=hm:=by{
ext Gp;simp only[q4,qe,bg,h5];constructor
. intro hall;have h1:=(q4a hp (h0 p (vo p Ps) w0 hj) _).mp (hall w0 hj);have h2:=(q4a hp (h0 p (vo p Ps) w0 hj) _).mp (hd w0 hj);exact h1.trans h2.symm
. rintro rfl;exact hd}
  rw[ho,qlv hp j2 hm];have u1:2<=p:=hp.two_le
  have hv:p*(p^2-1)=p*(p-1)*(p+1):=by{
have : p^2-1=(p-1)*(p+1):=by zify [show 1<=p by omega,show 1<=p^2 by nlinarith];ring
rw[this];ring}
  rw[hv];push_cast;have hz:(p:ℝ)≠0:=ds.mpr hp.ne_zero;have j0:((p-1:ℕ):ℝ)≠0:=by exact_mod_cast (by omega:p-1≠0)
  have j1:(p:ℝ)+1≠0:=(by positivity);field_simp [hz,j0,j1]
. rw[qu hi]
  have ht:(qa.filter fun Gp:MatResidue p h=>∀ w∈W p,Gp.u0*(w.1:ZMod p)+Gp.c0*(w.2:ZMod p)=0)=∅:=by
    rw[bs];intro Gp hGp;exact hi ⟨q4g hp Gp,(h5 Gp).mp (q4.mp hGp).2⟩
  rw[ht,cr,k7,zero_div]}
  have h9:q1j (p*S')=(p*(p^2-1))*q1j S':=by{
unfold q1j
rw[ts hp.ne_zero v.ne',hp.primeFactors,uo (Finset.disjoint_singleton_left.mpr fun hmem=>by
    have hr:p ∣ S':=bq hmem;obtain ⟨q,hq,k1⟩:=q17 hp Ps id hr;have : p=q:=(zz hp (z q hq)).mp k1
    exact hp_not (this ▸ hq)),
  mc]}
  have h8 :(qa.filter fun G0:MatResidue (p*S') h=>∀ q (hq:q∈insert p Ps),∀ w∈W q,(q1t (l ▸ vr _ hq) G0).u0*(w.1:ZMod q)+(q1t (l ▸ vr _ hq) G0).c0*(w.2:ZMod q)=0).card=(qa.filter fun Gp:MatResidue p h=>∀ w∈W p,Gp.u0*(w.1:ZMod p)+Gp.c0*(w.2:ZMod p)=0).card*(qa.filter fun Gs:MatResidue S' h=>∀ q (hq:q∈Ps),∀ w∈W q,(q1t (vr _ hq) Gs).u0*(w.1:ZMod q)+(q1t (vr _ hq) Gs).c0*(w.2:ZMod q)=0).card:=by{
rw[<-fo];refine cz (fun G0 _=>q92 i G0) ?_ ?_ ?_
. intro G0 hG0;have hall:=(q4.mp hG0).2;refine v9.mpr ⟨q4.mpr ⟨qe _,fun w hw=>?_⟩,q4.mpr ⟨qe _,fun q hq w hw=>?_⟩⟩
  . exact hall p (vo p Ps) w hw
  {
have h3:∀ x:ZMod (p*S'),yr (vr _ hq) (ZMod q) (yr (gz S' p) (ZMod S') x)=yr (l ▸ vr _ (qv hq)) (ZMod q) x:=fun x=>by
 have:=RingHom.congr_fun (ZMod.castHom_comp (vr _ hq) (gz S' p)) x;exact this
have hu:(q1t (vr _ hq) (q92 i G0).2).u0=(q1t (l ▸ vr _ (qv hq)) G0).u0:=h3 G0.u0;have hc:(q1t (vr _ hq) (q92 i G0).2).c0=(q1t (l ▸ vr _ (qv hq)) G0).c0:=h3 G0.c0;rw[hu,hc];exact hall q (qv hq) w hw}
. intro G1 _ G2 _ heq;exact (q92 i).injective heq
. intro pr k2
  rcases v9.mp k2 with ⟨hp_m,hs_m⟩
  have h1:=(q4.mp hp_m).2;have h2:=(q4.mp hs_m).2;let G0:=(q92 i).symm pr;have h4:q92 i G0=pr:=(q92 i).apply_symm_apply pr;refine ⟨G0,q4.mpr ⟨qe _,fun q hq w hw=>?_⟩,h4⟩
  rcases wz.mp hq with rfl | hqPs
  . have hGp:q1t (v6 q S') G0=pr.1:=qt Prod.fst h4;dsimp only[q1t] at hGp ⊢;have hu:yr (l ▸ vr _ (vo q Ps)) (ZMod q) G0.u0=pr.1.u0:=qt MatResidue.u0 hGp;have hc:yr (l ▸ vr _ (vo q Ps)) (ZMod q) G0.c0=pr.1.c0:=qt MatResidue.c0 hGp;rw[hu,hc];exact h1 w hw
  . have hn:q1t (gz S' p) G0=pr.2:=qt Prod.snd h4;have h3:∀ x:ZMod (p*S'),yr (l ▸ vr _ (qv hqPs)) (ZMod q) x=yr (vr _ hqPs) (ZMod q) (yr (gz S' p) (ZMod S') x):=fun x=>(RingHom.congr_fun (ZMod.castHom_comp (vr _ hqPs) (gz S' p)) x).symm;dsimp only[q1t] at hn ⊢;rw[h3,h3];have hu:yr (gz S' p) (ZMod S') G0.u0=pr.2.u0:=qt MatResidue.u0 hn;have hc:yr (gz S' p) (ZMod S') G0.c0=pr.2.c0:=qt MatResidue.c0 hn;rw[hu,hc];exact h2 q hqPs w hw}
  have jt:=ih z he hf hg
  have h7 :(((qa.filter fun G0:MatResidue (∏ q∈insert p Ps,q) h=>∀ q (hq:q∈insert p Ps),∀ w∈W q,(q1t (vr _ hq) G0).u0*(w.1:ZMod q)+(q1t (vr _ hq) G0).c0*(w.2:ZMod q)=0).card:ℝ)/(q1j (∏ q∈insert p Ps,q):ℝ))=(((qa.filter fun G0:MatResidue (p*S') h=>∀ q (hq:q∈insert p Ps),∀ w∈W q,(q1t (l ▸ vr _ hq) G0).u0*(w.1:ZMod q)+(q1t (l ▸ vr _ hq) G0).c0*(w.2:ZMod q)=0).card:ℝ)/(q1j (p*S'):ℝ)):=by
   have hy:∀ (S1:ℕ) [NeZero S1] (heq:(∏ q∈insert p Ps,q)=S1),(((qa.filter fun G0:MatResidue (∏ q∈insert p Ps,q) h=>∀ q (hq:q∈insert p Ps),∀ w∈W q,(q1t (vr _ hq) G0).u0*(w.1:ZMod q)+(q1t (vr _ hq) G0).c0*(w.2:ZMod q)=0).card:ℝ)/(q1j (∏ q∈insert p Ps,q):ℝ))=(((qa.filter fun G0:MatResidue S1 h=>∀ q (hq:q∈insert p Ps),∀ w∈W q,(q1t (heq ▸ vr _ hq) G0).u0*(w.1:ZMod q)+(q1t (heq ▸ vr _ hq) G0).c0*(w.2:ZMod q)=0).card:ℝ)/(q1j S1:ℝ)):=(by intro S1 _ heq;subst heq;rfl);exact hy (p*S') l
  dsimp only;rw[h7,h8,h9,zm hp_not,<-hb,<-jt];push_cast;ring
lemma qas {S p h u v:ℕ} (l:p ∣ S) {G0:MatResidue S h}
  (i:q2p S h G0 u v) (w:ℤ × ℤ) :
  (p:ℤ) ∣ (q1o h u v w).1<->(q1t l G0).u0*(w.1:ZMod p)+(q1t l G0).c0*(w.2:ZMod p)=0:=by
 rw[<-ze];unfold q1o q1t;push_cast;have o:(u:ZMod p)=yr l (ZMod p) G0.u0:=by rw[<-i.1,nc]
 have hc:(q0f h u v:ZMod p)=yr l (ZMod p) G0.c0:=by rw[<-i.2.1,nc]
 rw[o,hc]
lemma qoa {w wHat:ℤ × ℤ} (hdet:q21 w wHat=1) {i l:ℝ}
  (v:jy i w≠0) (z:jy l w≠0) :
  jy l wHat/jy l w-jy i wHat/jy i w=(l-i)/(jy i w*jy l w):=by
 rw[div_sub_div _ _ z v]
 have o:jy l wHat*jy i w-jy l w*jy i wHat=l-i:=by
  have hd:(w.1:ℝ)*(wHat.2:ℝ)-(w.2:ℝ)*(wHat.1:ℝ)=1:=by unfold q21 at hdet;exact_mod_cast hdet
  unfold jy;linear_combination (l-i)*hd
 rw[o,wy (jy l w) (jy i w)]
lemma qam {N:ℕ} (hN:1<=N) (I_sub:Finset (Fin N))
  (g:ℝ->ℝ) {g0 V:ℝ} (_hV:0<=V) (α:ℝ)
  (hl:∀ i∈I_sub,∀ j∈I_sub,∀ r1 r2:ℝ,(i.1:ℝ)/(N:ℝ)<=r1->r1<=((i.1+1:ℕ):ℝ)/(N:ℝ)->(j.1:ℝ)/(N:ℝ)<=r2->r2<=((j.1+1:ℕ):ℝ)/(N:ℝ)->r1< r2->g r1< g r2)
  (hn:∀ i∈I_sub,∀ r:ℝ,(i.1:ℝ)/(N:ℝ)<=r->r<=((i.1+1:ℕ):ℝ)/(N:ℝ)->g0<=g r/\g r<=g0+V) :
  (I_sub.filter fun i=>∃ m:ℤ,g ((i.1:ℝ)/(N:ℝ))<=(m:ℝ)+α/\(m:ℝ)+α<=g (((i.1+1:ℕ):ℝ)/(N:ℝ))).card<=2*(⌈V⌉₊+2):=by
 have v:(0:ℝ)<(N:ℝ):=wc.mpr hN;set S:=I_sub.filter fun i=>∃ m:ℤ,g ((i.1:ℝ)/(N:ℝ))<=(m:ℝ)+α/\(m:ℝ)+α<=g (((i.1+1:ℕ):ℝ)/(N:ℝ));let h7:ℤ:=⌊g0 - α⌋;let h6:ℤ:=⌈g0+V - α⌉;let Mset:Finset ℤ:=q9 h7 h6
 have h8:Mset.card<=⌈V⌉₊+2:=by{
dsimp only[Mset];rw[xw]
have h1:(h6+1-h7:ℤ)<=(⌈V⌉₊:ℤ)+2:=by
  have k1:(g0 - α)-1<(h7:ℝ):=Int.sub_one_lt_floor _;have jt:(h6:ℝ)<(g0+V - α)+1:=Int.ceil_lt_add_one _;have hz:V<=(⌈V⌉₊:ℝ):=Nat.le_ceil V;have hR:((h6+1-h7:ℤ):ℝ)<((⌈V⌉₊:ℤ)+3:ℝ):=(by push_cast;linarith);have hZ:h6+1-h7<(⌈V⌉₊:ℤ)+3:=(by exact_mod_cast hR);omega
omega}
 let o:Fin N->ℤ:=fun i=>if h:∃ m:ℤ,g ((i.1:ℝ)/(N:ℝ))<=(m:ℝ)+α/\(m:ℝ)+α<=g (((i.1+1:ℕ):ℝ)/(N:ℝ))
  then y8 h else 0
 have hg:∀ i∈S,o i∈Mset:=by{
intro i hi;have ha:i∈I_sub:=(q4.mp hi).1;have ho:=(q4.mp hi).2;have hm:g ((i.1:ℝ)/(N:ℝ))<=(o i:ℝ)+α/\(o i:ℝ)+α<=g (((i.1+1:ℕ):ℝ)/(N:ℝ)):=by dsimp only[o];rw[dc ho];exact wp ho
have h3:(i.1:ℝ)/(N:ℝ)<=((i.1+1:ℕ):ℝ)/(N:ℝ):=by apply qm _ v.le;push_cast;linarith
have ji:=hn i ha ((i.1:ℝ)/(N:ℝ)) zo h3;have js:=hn i ha (((i.1+1:ℕ):ℝ)/(N:ℝ)) h3 zo;exact qk.mpr ⟨Int.floor_le_iff.mpr (by linarith),Int.le_ceil_iff.mpr (by linarith)⟩}
 have h9:∀ m∈Mset,(S.filter fun i=>o i=m).card<=2:=by{
intro m _;set F:=S.filter fun i=>o i=m
by_cases h0:F.Nonempty
. let l:=F.min' h0
  have hp:F⊆{l,⟨min (l.1+1) (N-1),by omega⟩}:=by{
intro j hj;have k0:l<=j:=Finset.min'_le F j hj;by_contra hnot;rw[wz,zl,not_or] at hnot
have hq:l.1+1< j.1:=by
 have j1:j.1≠l.1:=fun h=>hnot.1 (y7 h);have j2:j.1≠min (l.1+1) (N-1):=fun h=>hnot.2 (y7 h);have j0:j.1< N:=j.2;omega
have z:l∈F:=Finset.min'_mem F h0;have hd:=(q4.mp z).1;have he:=(q4.mp hj).1;have ha:=(q4.mp hd).1;have ht:=(q4.mp he).1
have hv:g ((l.1:ℝ)/(N:ℝ))<=(m:ℝ)+α/\(m:ℝ)+α<=g (((l.1+1:ℕ):ℝ)/(N:ℝ)):=by
 rw[<-(q4.mp z).2];dsimp only[o];rw[dc (q4.mp hd).2];exact wp (q4.mp hd).2
have hw:g ((j.1:ℝ)/(N:ℝ))<=(m:ℝ)+α/\(m:ℝ)+α<=g (((j.1+1:ℕ):ℝ)/(N:ℝ)):=by
 rw[<-(q4.mp hj).2];dsimp only[o];rw[dc (q4.mp he).2];exact wp (q4.mp he).2
have h4:(l.1:ℝ)/(N:ℝ)<=((l.1+1:ℕ):ℝ)/(N:ℝ):=
 qm (by push_cast;linarith) v.le
have h5:(j.1:ℝ)/(N:ℝ)<=((j.1+1:ℕ):ℝ)/(N:ℝ):=
 qm (by push_cast;linarith) v.le
have hf:((l.1+1:ℕ):ℝ)/(N:ℝ)<(j.1:ℝ)/(N:ℝ):=
 div_lt_div_of_pos_right (by exact_mod_cast hq) v
have hu:=hl l ha j ht _ _ h4 zo zo h5 hf;linarith [hv.2,hw.1]}
  exact (wk hp).trans (Finset.card_le_two)
. rw[yu.mp h0,cr];omega}
 calc
  S.card=∑ m∈Mset,(S.filter fun i=>o i=m).card:=by{
rw[<-sh]
. congr 1;ext i;simp only[w6,q4];exact ⟨fun hi=>⟨o i,hg i hi,hi,rfl⟩,fun ⟨_,_,hi,_⟩=>hi⟩
. intro m1 _ m2 _ h0;dsimp only[Function.onFun];rw[wr];intro i h1 h2;exact h0 ((q4.mp h1).2.symm.trans (q4.mp h2).2)}
  _ <=∑ _m∈Mset,2:=qc h9
  _ = 2*Mset.card:=by rw[qz,kq];ring
  _ <=2*(⌈V⌉₊+2):=ye 2 h8
structure Mod8bGrid where
 N1:ℕ
 N2:ℕ
 N3:ℕ
 hN1:1<=N1
 hN2:1<=N2
 hN3:1<=N3
namespace Mod8bGrid
abbrev Cell (G:Mod8bGrid):=Fin G.N1 × Fin G.N2 × Fin G.N3
def a1 (G:Mod8bGrid) (i:Fin G.N1):ℝ:=1+15*(i.1:ℝ)/(G.N1:ℝ)
def b1 (G:Mod8bGrid) (i:Fin G.N1):ℝ:=1+15*((i.1+1:ℕ):ℝ)/(G.N1:ℝ)
def a2 (G:Mod8bGrid) (i:Fin G.N2):ℝ:=1+(i.1:ℝ)/(G.N2:ℝ)
def b2 (G:Mod8bGrid) (i:Fin G.N2):ℝ:=1+((i.1+1:ℕ):ℝ)/(G.N2:ℝ)
def a3 (G:Mod8bGrid) (i:Fin G.N3):ℝ:=(i.1:ℝ)/(G.N3:ℝ)
def b3 (G:Mod8bGrid) (i:Fin G.N3):ℝ:=((i.1+1:ℕ):ℝ)/(G.N3:ℝ)
def vol (G:Mod8bGrid):ℝ:=15/((G.N1*G.N2*G.N3:ℕ):ℝ)
lemma cell_bounds (G:Mod8bGrid) (Q:G.Cell) :1<=G.a1 Q.1/\G.a1 Q.1<=G.b1 Q.1/\G.b1 Q.1<=16/\G.b1 Q.1-G.a1 Q.1=15/(G.N1:ℝ)/\1<=G.a2 Q.2.1/\G.a2 Q.2.1<=G.b2 Q.2.1/\G.b2 Q.2.1<=2/\G.b2 Q.2.1-G.a2 Q.2.1=1/(G.N2:ℝ)/\0<=G.a3 Q.2.2/\G.a3 Q.2.2<=G.b3 Q.2.2/\G.b3 Q.2.2<=1/\G.b3 Q.2.2-G.a3 Q.2.2=1/(G.N3:ℝ):=by{
have i:(0:ℝ)<(G.N1:ℝ):=wc.mpr G.hN1;have l:(0:ℝ)<(G.N2:ℝ):=wc.mpr G.hN2;have o:(0:ℝ)<(G.N3:ℝ):=wc.mpr G.hN3;have h0:((Q.1.1+1:ℕ):ℝ)<=(G.N1:ℝ):=by exact_mod_cast Q.1.2
have v:((Q.2.1.1+1:ℕ):ℝ)<=(G.N2:ℝ):=by exact_mod_cast Q.2.1.2
have z:((Q.2.2.1+1:ℕ):ℝ)<=(G.N3:ℝ):=by exact_mod_cast Q.2.2.2
unfold a1 b1 a2 b2 a3 b3
refine ⟨by linarith [show 0<=15*(Q.1.1:ℝ)/(G.N1:ℝ) by positivity],?_,?_,?_,
  by linarith [show 0<=(Q.2.1.1:ℝ)/(G.N2:ℝ) by positivity],?_,?_,?_,by positivity,?_,?_,?_⟩
. have : (Q.1.1:ℝ)<=((Q.1.1+1:ℕ):ℝ):=by push_cast;linarith
  have:=qm (q5 this (by norm_num:(0:ℝ)<=15)) i.le
  linarith
. have : 15*((Q.1.1+1:ℕ):ℝ)/(G.N1:ℝ)<=15:=(by rw[vy i];nlinarith);linarith
. push_cast;field_simp [i.ne'];ring
. have : (Q.2.1.1:ℝ)<=((Q.2.1.1+1:ℕ):ℝ):=(by push_cast;linarith);have:=qm this l.le;linarith
. have : ((Q.2.1.1+1:ℕ):ℝ)/(G.N2:ℝ)<=1:=(gm l).mpr v;linarith
. push_cast;field_simp [l.ne'];ring
. exact qm (by push_cast;linarith) o.le
. exact (gm o).mpr z
. push_cast;field_simp [o.ne'];ring}
lemma vol_eq_prod (G:Mod8bGrid) (Q:G.Cell) :(G.b1 Q.1-G.a1 Q.1)*(G.b2 Q.2.1-G.a2 Q.2.1)*(G.b3 Q.2.2-G.a3 Q.2.2)=G.vol:=by
 have i:=G.cell_bounds Q;rw[i.2.2.2.1,i.2.2.2.2.2.2.2.1,i.2.2.2.2.2.2.2.2.2.2.2];unfold vol;push_cast;ring
def inCell (G:Mod8bGrid) (cfg:Mod8bDynCfg) (Q:G.Cell) (v:cfg.PhysBaseV):Prop:=v.vec.1.natAbs∈q9 ⌈cfg.A_box*G.a1 Q.1⌉₊ ⌊cfg.A_box*G.b1 Q.1⌋₊/\v.vec.2.natAbs∈q9 ⌈cfg.B_box*G.a2 Q.2.1⌉₊ ⌊cfg.B_box*G.b2 Q.2.1⌋₊/\G.a3 Q.2.2*(v.vec.1.natAbs:ℝ)<=(q0f cfg.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)/\(q0f cfg.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)<=G.b3 Q.2.2*(v.vec.1.natAbs:ℝ)
instance (G:Mod8bGrid) (cfg:Mod8bDynCfg) (Q:G.Cell) (v:cfg.PhysBaseV) :
 Decidable (G.inCell cfg Q v):=by unfold inCell;infer_instance
lemma exists_inCell (G:Mod8bGrid) (l:Mod8bDynCfg) (v:l.PhysBaseV) :∃ Q:G.Cell,G.inCell l Q v:=by{
have hv:=(q4.mp v.2).2;have hp:=v.vec_pos
have hf:(v.vec.1.natAbs:ℝ)=(v.vec.1:ℝ):=by{
have : (v.vec.1.natAbs:ℤ)=v.vec.1:=g8 hp.1.le
calc (v.vec.1.natAbs:ℝ)=((v.vec.1.natAbs:ℤ):ℝ):=(zd _).symm
  _ = (v.vec.1:ℝ):=by rw[this]}
have hu:(v.vec.2.natAbs:ℝ)=(v.vec.2:ℝ):=by{
have : (v.vec.2.natAbs:ℤ)=v.vec.2:=g8 hp.2.le
calc (v.vec.2.natAbs:ℝ)=((v.vec.2.natAbs:ℤ):ℝ):=(zd _).symm
  _ = (v.vec.2:ℝ):=by rw[this]}
have h3:∀ (M:ℕ) (hM:1<=M) (x:ℝ),0<=x->x<=1->∃ i:Fin M,(i.1:ℝ)/(M:ℝ)<=x/\x<=((i.1+1:ℕ):ℝ)/(M:ℝ):=by{
intro M hM x hx0 hx1;have h0:(0:ℝ)<(M:ℝ):=wc.mpr hM
by_cases ja:x<1
. let ho:=⌊x*(M:ℝ)⌋₊
  have h6:ho< M:=by{
have h1:(ho:ℝ)<=x*(M:ℝ):=zu (by positivity)
have h2:x*(M:ℝ)<(M:ℝ):=(by nlinarith);exact_mod_cast (h1.trans_lt h2)}
  refine ⟨⟨ho,h6⟩,?_,?_⟩
  . rw[vy h0];exact zu (by positivity)
  . rw[wd h0];push_cast;exact (gb (x*(M:ℝ))).le
. have h7:x=1:=xn hx1 (rd.mp ja)
  refine ⟨⟨M-1,by omega⟩,?_,?_⟩
  . rw[h7];exact (gm h0).mpr (by exact_mod_cast (by omega:M-1<=M))
  . rw[h7,c5 hM,div_self h0.ne']}
have o:=l.A_box_pos;have z:=l.B_box_pos;have h5:l.A_box<=(v.vec.1:ℝ):=hv.2.1;have hz:(v.vec.1:ℝ)<=16*l.A_box:=hv.2.2.1;have h9:l.B_box<=(v.vec.2:ℝ):=hv.2.2.2.1;have j0:(v.vec.2:ℝ)<=2*l.B_box:=hv.2.2.2.2;have h4:(0:ℝ)<(v.vec.1.natAbs:ℝ):=by rw[hf];exact y6 o h5
have hg:0<=((v.vec.1.natAbs:ℝ)/l.A_box-1)/15:=by
  have : 1<=(v.vec.1.natAbs:ℝ)/l.A_box:=(lg o).mpr (hf ▸ h5);linarith
have hi:((v.vec.1.natAbs:ℝ)/l.A_box-1)/15<=1:=by
  have : (v.vec.1.natAbs:ℝ)/l.A_box<=16:=(vy o).mpr (by rw[hf];linarith)
  linarith
have hj:0<=(v.vec.2.natAbs:ℝ)/l.B_box-1:=by
  have : 1<=(v.vec.2.natAbs:ℝ)/l.B_box:=(lg z).mpr (hu ▸ h9);linarith
have hl:(v.vec.2.natAbs:ℝ)/l.B_box-1<=1:=by
  have : (v.vec.2.natAbs:ℝ)/l.B_box<=2:=(vy z).mpr (by rw[hu];linarith)
  linarith
have he:q0f l.h v.vec.1.natAbs v.vec.2.natAbs< v.vec.1.natAbs:=by{
have jb:0< v.vec.1.natAbs:=by omega
have:NeZero v.vec.1.natAbs:=⟨jb.ne'⟩
exact ZMod.val_lt _}
have hm:0<=(q0f l.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)/(v.vec.1.natAbs:ℝ):=by positivity
have hn:(q0f l.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)/(v.vec.1.natAbs:ℝ)<=1:=
  (gm h4).mpr (by exact_mod_cast he.le)
obtain ⟨i1,ji,js⟩:=h3 G.N1 G.hN1 _ hg hi;obtain ⟨i2,jt,k0⟩:=h3 G.N2 G.hN2 _ hj hl;obtain ⟨i3,hr,ht⟩:=h3 G.N3 G.hN3 _ hm hn;refine ⟨(i1,i2,i3),?_,?_,?_,?_⟩
. rw[qk]
  have ha:l.A_box*G.a1 i1<=(v.vec.1.natAbs:ℝ):=by{
unfold a1;have h1:1+15*((i1.1:ℝ)/(G.N1:ℝ))<=(v.vec.1.natAbs:ℝ)/l.A_box:=(by linarith)
have h2:=(wd o).mp h1;linarith [show l.A_box*(1+15*(i1.1:ℝ)/(G.N1:ℝ))=
 (1+15*((i1.1:ℝ)/(G.N1:ℝ)))*l.A_box by ring]}
  have hb:(v.vec.1.natAbs:ℝ)<=l.A_box*G.b1 i1:=by{
unfold b1;have h1:(v.vec.1.natAbs:ℝ)/l.A_box<=1+15*(((i1.1+1:ℕ):ℝ)/(G.N1:ℝ)):=(by linarith)
have h2:=(vy o).mp h1;linarith [show l.A_box*(1+15*((i1.1+1:ℕ):ℝ)/(G.N1:ℝ))=
 (1+15*(((i1.1+1:ℕ):ℝ)/(G.N1:ℝ)))*l.A_box by ring]}
  exact ⟨uk.mpr ha,Nat.le_floor hb⟩
. rw[qk]
  have ha:l.B_box*G.a2 i2<=(v.vec.2.natAbs:ℝ):=by
    unfold a2;have h1:1+(i2.1:ℝ)/(G.N2:ℝ)<=(v.vec.2.natAbs:ℝ)/l.B_box:=(by linarith);have h2:=(wd z).mp h1;linarith
  have hb:(v.vec.2.natAbs:ℝ)<=l.B_box*G.b2 i2:=by
    unfold b2;have h1:(v.vec.2.natAbs:ℝ)/l.B_box<=1+((i2.1+1:ℕ):ℝ)/(G.N2:ℝ):=(by linarith);have h2:=(vy z).mp h1;linarith
  exact ⟨uk.mpr ha,Nat.le_floor hb⟩
. unfold a3;exact (wd h4).mp hr
. unfold b3;exact (vy h4).mp ht}
def cellOf (G:Mod8bGrid) (cfg:Mod8bDynCfg) (v:cfg.PhysBaseV):G.Cell:=y8 (G.exists_inCell cfg v)
lemma inCell_cellOf (G:Mod8bGrid) (cfg:Mod8bDynCfg) (v:cfg.PhysBaseV) :G.inCell cfg (G.cellOf cfg v) v:=wp (G.exists_inCell cfg v)
private lemma qhv (G:Mod8bGrid) (i:Mod8bDynCfg) (S:ℕ)
  (Q:G.Cell) (G0:MatResidue S i.h) :
  let fib:Finset i.PhysBaseV:=i.physGoodV.filter fun v=>G.cellOf i v=Q/\q2p S i.h G0 v.vec.1.natAbs v.vec.2.natAbs;let box:Finset i.PhysBaseV:=i.physGoodV.filter fun v=>G.inCell i Q v/\q2p S i.h G0 v.vec.1.natAbs v.vec.2.natAbs
  ((box.card:ℝ)-(fib.card:ℝ))<=(q5g i.h S G0 i.A_box i.B_box (G.a1 Q.1) (G.a1 Q.1) (G.a2 Q.2.1) (G.b2 Q.2.1) (G.a3 Q.2.2) (G.b3 Q.2.2):ℝ)+(q5g i.h S G0 i.A_box i.B_box (G.b1 Q.1) (G.b1 Q.1) (G.a2 Q.2.1) (G.b2 Q.2.1) (G.a3 Q.2.2) (G.b3 Q.2.2):ℝ)+(q5g i.h S G0 i.A_box i.B_box (G.a1 Q.1) (G.b1 Q.1) (G.a2 Q.2.1) (G.a2 Q.2.1) (G.a3 Q.2.2) (G.b3 Q.2.2):ℝ)+(q5g i.h S G0 i.A_box i.B_box (G.a1 Q.1) (G.b1 Q.1) (G.b2 Q.2.1) (G.b2 Q.2.1) (G.a3 Q.2.2) (G.b3 Q.2.2):ℝ)+(q5g i.h S G0 i.A_box i.B_box (G.a1 Q.1) (G.b1 Q.1) (G.a2 Q.2.1) (G.b2 Q.2.1) (G.a3 Q.2.2) (G.a3 Q.2.2):ℝ)+(q5g i.h S G0 i.A_box i.B_box (G.a1 Q.1) (G.b1 Q.1) (G.a2 Q.2.1) (G.b2 Q.2.1) (G.b3 Q.2.2) (G.b3 Q.2.2):ℝ):=by
 intro fib box
 have o:fib⊆box:=fun v hv=>by
  have hf:=q4.mp hv;exact q4.mpr ⟨hf.1,hf.2.1 ▸ G.inCell_cellOf i v,hf.2.2⟩
 have z:=G.cell_bounds Q;let Fset (la1 lb1 la2 lb2 la3 lb3:ℝ):Finset i.PhysBaseV:=i.physGoodV.filter fun v=>v.vec.1.natAbs∈q9 ⌈i.A_box*la1⌉₊ ⌊i.A_box*lb1⌋₊/\v.vec.2.natAbs∈q9 ⌈i.B_box*la2⌉₊ ⌊i.B_box*lb2⌋₊/\q2p S i.h G0 v.vec.1.natAbs v.vec.2.natAbs/\la3*(v.vec.1.natAbs:ℝ)<=(q0f i.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)/\(q0f i.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)<=lb3*(v.vec.1.natAbs:ℝ)
 have h0:∀ la1 lb1 la2 lb2 la3 lb3,1<=la1->lb1<=16->1<=la2->lb2<=2->((Fset la1 lb1 la2 lb2 la3 lb3).card:ℝ)=(q5g i.h S G0 i.A_box i.B_box la1 lb1 la2 lb2 la3 lb3:ℝ):=fun la1 lb1 la2 lb2 la3 lb3 h1' h2' h3' h4'=>by
  exact_mod_cast i.card_physGoodV_filter_eq_ghBoxCount S G0 la1 lb1 la2 lb2 la3 lb3 h1' h2' h3' h4'
 have hz:box \ fib ⊆
    Fset (G.a1 Q.1) (G.a1 Q.1) (G.a2 Q.2.1) (G.b2 Q.2.1) (G.a3 Q.2.2) (G.b3 Q.2.2) ∪
    Fset (G.b1 Q.1) (G.b1 Q.1) (G.a2 Q.2.1) (G.b2 Q.2.1) (G.a3 Q.2.2) (G.b3 Q.2.2) ∪
    Fset (G.a1 Q.1) (G.b1 Q.1) (G.a2 Q.2.1) (G.a2 Q.2.1) (G.a3 Q.2.2) (G.b3 Q.2.2) ∪
    Fset (G.a1 Q.1) (G.b1 Q.1) (G.b2 Q.2.1) (G.b2 Q.2.1) (G.a3 Q.2.2) (G.b3 Q.2.2) ∪
    Fset (G.a1 Q.1) (G.b1 Q.1) (G.a2 Q.2.1) (G.b2 Q.2.1) (G.a3 Q.2.2) (G.a3 Q.2.2) ∪
    Fset (G.a1 Q.1) (G.b1 Q.1) (G.a2 Q.2.1) (G.b2 Q.2.1) (G.b3 Q.2.2) (G.b3 Q.2.2):=by
  intro v hv
  rcases zg.mp hv with ⟨hvb,hvnf⟩
  rcases q4.mp hvb with ⟨hvg,hincQ,hcg⟩
  set Q':=G.cellOf i v;have l:=G.inCell_cellOf i v;have hy:Q'≠Q:=fun heq=>hvnf (q4.mpr ⟨hvg,heq,hcg⟩);have hj:∀ r:ℝ,0<=r->0<=i.A_box*r:=fun r hr=>qs i.A_box_pos.le hr;have hl:∀ r:ℝ,0<=r->0<=i.B_box*r:=fun r hr=>qs i.B_box_pos.le hr;have h4:=G.cell_bounds Q'
  have hd:i.A_box*G.a1 Q'.1<=(v.vec.1.natAbs:ℝ):=
    (Nat.le_ceil _).trans (by exact_mod_cast (qk.mp l.1).1)
  have he:(v.vec.1.natAbs:ℝ)<=i.A_box*G.b1 Q'.1:=
    (by exact_mod_cast (qk.mp l.1).2:(v.vec.1.natAbs:ℝ)<=(⌊i.A_box*G.b1 Q'.1⌋₊:ℝ)).trans
      (zu (hj _ (by linarith [h4.1,h4.2.1])))
  have hg:i.B_box*G.a2 Q'.2.1<=(v.vec.2.natAbs:ℝ):=
    (Nat.le_ceil _).trans (by exact_mod_cast (qk.mp l.2.1).1)
  have hi:(v.vec.2.natAbs:ℝ)<=i.B_box*G.b2 Q'.2.1:=
    (by exact_mod_cast (qk.mp l.2.1).2:(v.vec.2.natAbs:ℝ)<=(⌊i.B_box*G.b2 Q'.2.1⌋₊:ℝ)).trans
      (zu (hl _ (by linarith [h4.2.2.2.2.1,h4.2.2.2.2.2.1])))
  by_cases h5:Q'.1≠Q.1
  {
rcases lt_or_gt_of_ne h5 with hlt | hgt
. have h1:G.b1 Q'.1<=G.a1 Q.1:=by
    unfold b1 a1;have : ((Q'.1.1+1:ℕ):ℝ)<=(Q.1.1:ℝ):=(by exact_mod_cast fh hlt);have h7:(0:ℝ)<(G.N1:ℝ):=wc.mpr G.hN1;have:=qm (q5 this (by norm_num:(0:ℝ)<=15)) h7.le
    linarith
  have hp:(v.vec.1.natAbs:ℝ)<=i.A_box*G.a1 Q.1:=he.trans (q5 h1 i.A_box_pos.le);simp only[bp];exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (q4.mpr ⟨hvg,qk.mpr ⟨(qk.mp hincQ.1).1,Nat.le_floor hp⟩,hincQ.2.1,hcg,hincQ.2.2.1,hincQ.2.2.2⟩)))))
. have h1:G.b1 Q.1<=G.a1 Q'.1:=by
    unfold b1 a1;have : ((Q.1.1+1:ℕ):ℝ)<=(Q'.1.1:ℝ):=(by exact_mod_cast fh hgt);have h7:(0:ℝ)<(G.N1:ℝ):=wc.mpr G.hN1;have:=qm (q5 this (by norm_num:(0:ℝ)<=15)) h7.le
    linarith
  have ho:i.A_box*G.b1 Q.1<=(v.vec.1.natAbs:ℝ):=(q5 h1 i.A_box_pos.le).trans hd;simp only[bp];exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inr (q4.mpr ⟨hvg,qk.mpr ⟨uk.mpr ho,(qk.mp hincQ.1).2⟩,hincQ.2.1,hcg,hincQ.2.2.1,hincQ.2.2.2⟩)))))}
  {
by_cases h6:Q'.2.1≠Q.2.1
. rcases lt_or_gt_of_ne h6 with hlt | hgt
  {
have h1:G.b2 Q'.2.1<=G.a2 Q.2.1:=by
 unfold b2 a2;have : ((Q'.2.1.1+1:ℕ):ℝ)<=(Q.2.1.1:ℝ):=(by exact_mod_cast fh hlt);have h8:(0:ℝ)<(G.N2:ℝ):=wc.mpr G.hN2;linarith [qm this h8.le]
have ht:(v.vec.2.natAbs:ℝ)<=i.B_box*G.a2 Q.2.1:=hi.trans (q5 h1 i.B_box_pos.le);simp only[bp];exact Or.inl (Or.inl (Or.inl (Or.inr (q4.mpr ⟨hvg,hincQ.1,qk.mpr ⟨(qk.mp hincQ.2.1).1,Nat.le_floor ht⟩,hcg,hincQ.2.2.1,hincQ.2.2.2⟩))))}
  {
have h1:G.b2 Q.2.1<=G.a2 Q'.2.1:=by
 unfold b2 a2;have : ((Q.2.1.1+1:ℕ):ℝ)<=(Q'.2.1.1:ℝ):=(by exact_mod_cast fh hgt);have h8:(0:ℝ)<(G.N2:ℝ):=wc.mpr G.hN2;linarith [qm this h8.le]
have hq:i.B_box*G.b2 Q.2.1<=(v.vec.2.natAbs:ℝ):=(q5 h1 i.B_box_pos.le).trans hg;simp only[bp];exact Or.inl (Or.inl (Or.inr (q4.mpr ⟨hvg,hincQ.1,qk.mpr ⟨uk.mpr hq,(qk.mp hincQ.2.1).2⟩,hcg,hincQ.2.2.1,hincQ.2.2.2⟩)))}
. have hw:Q'.2.2≠Q.2.2:=by
    intro hu;apply hy;push Not at h5 h6;exact yk h5 (yk h6 hu)
  rcases lt_or_gt_of_ne hw with hlt | hgt
  {
have h1:G.b3 Q'.2.2<=G.a3 Q.2.2:=by
 unfold b3 a3;have : ((Q'.2.2.1+1:ℕ):ℝ)<=(Q.2.2.1:ℝ):=(by exact_mod_cast fh hlt);exact qm this (qf _)
have hn:(q0f i.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)<=G.a3 Q.2.2*(v.vec.1.natAbs:ℝ):=l.2.2.2.trans (q7 h1 (qf _));simp only[bp];exact Or.inl (Or.inr (q4.mpr ⟨hvg,hincQ.1,hincQ.2.1,hcg,hincQ.2.2.1,hn⟩))}
  {
have h1:G.b3 Q.2.2<=G.a3 Q'.2.2:=by
 unfold b3 a3;have : ((Q.2.2.1+1:ℕ):ℝ)<=(Q'.2.2.1:ℝ):=(by exact_mod_cast fh hgt);exact qm this (qf _)
have hm:G.b3 Q.2.2*(v.vec.1.natAbs:ℝ)<=(q0f i.h v.vec.1.natAbs v.vec.2.natAbs:ℝ):=(q7 h1 (qf _)).trans l.2.2.1;simp only[bp];exact Or.inr (q4.mpr ⟨hvg,hincQ.1,hincQ.2.1,hcg,hm,hincQ.2.2.2⟩)}}
 have h3:box.card-fib.card=(box \ fib).card:=(ra o).symm;have ha:fib.card<=box.card:=wk o;have h2:(box.card:ℝ)-(fib.card:ℝ)=((box \ fib).card:ℝ):=by rw[<-h3,di ha]
 rw[h2]
 have h9:(box \ fib).card<=(Fset (G.a1 Q.1) (G.a1 Q.1) (G.a2 Q.2.1) (G.b2 Q.2.1) (G.a3 Q.2.2) (G.b3 Q.2.2)).card+(Fset (G.b1 Q.1) (G.b1 Q.1) (G.a2 Q.2.1) (G.b2 Q.2.1) (G.a3 Q.2.2) (G.b3 Q.2.2)).card+(Fset (G.a1 Q.1) (G.b1 Q.1) (G.a2 Q.2.1) (G.a2 Q.2.1) (G.a3 Q.2.2) (G.b3 Q.2.2)).card+(Fset (G.a1 Q.1) (G.b1 Q.1) (G.b2 Q.2.1) (G.b2 Q.2.1) (G.a3 Q.2.2) (G.b3 Q.2.2)).card+(Fset (G.a1 Q.1) (G.b1 Q.1) (G.a2 Q.2.1) (G.b2 Q.2.1) (G.a3 Q.2.2) (G.a3 Q.2.2)).card+(Fset (G.a1 Q.1) (G.b1 Q.1) (G.a2 Q.2.1) (G.b2 Q.2.1) (G.b3 Q.2.2) (G.b3 Q.2.2)).card:=by{
calc (box \ fib).card<=_:=wk hz
  _ <=_:=br _ _
  _ <=_:=c8 (br _ _) _
  _ <=_:=c8 (c8 (br _ _) _) _
  _ <=_:=c8 (c8 (c8 (br _ _) _) _) _
  _ <=_:=c8 (c8 (c8 (c8 (br _ _) _) _) _) _}
 have hR:((box \ fib).card:ℝ)<=((Fset (G.a1 Q.1) (G.a1 Q.1) (G.a2 Q.2.1) (G.b2 Q.2.1) (G.a3 Q.2.2) (G.b3 Q.2.2)).card:ℝ)+((Fset (G.b1 Q.1) (G.b1 Q.1) (G.a2 Q.2.1) (G.b2 Q.2.1) (G.a3 Q.2.2) (G.b3 Q.2.2)).card:ℝ)+((Fset (G.a1 Q.1) (G.b1 Q.1) (G.a2 Q.2.1) (G.a2 Q.2.1) (G.a3 Q.2.2) (G.b3 Q.2.2)).card:ℝ)+((Fset (G.a1 Q.1) (G.b1 Q.1) (G.b2 Q.2.1) (G.b2 Q.2.1) (G.a3 Q.2.2) (G.b3 Q.2.2)).card:ℝ)+((Fset (G.a1 Q.1) (G.b1 Q.1) (G.a2 Q.2.1) (G.b2 Q.2.1) (G.a3 Q.2.2) (G.a3 Q.2.2)).card:ℝ)+((Fset (G.a1 Q.1) (G.b1 Q.1) (G.a2 Q.2.1) (G.b2 Q.2.1) (G.b3 Q.2.2) (G.b3 Q.2.2)).card:ℝ):=by exact_mod_cast h9
 rw[h0 _ _ _ _ _ _ z.1 (z.2.1.trans z.2.2.1) z.2.2.2.2.1 z.2.2.2.2.2.2.1,h0 _ _ _ _ _ _ (z.1.trans z.2.1) z.2.2.1 z.2.2.2.2.1 z.2.2.2.2.2.2.1,h0 _ _ _ _ _ _ z.1 z.2.2.1 z.2.2.2.2.1 (z.2.2.2.2.2.1.trans z.2.2.2.2.2.2.1),h0 _ _ _ _ _ _ z.1 z.2.2.1 (z.2.2.2.2.1.trans z.2.2.2.2.2.1) z.2.2.2.2.2.2.1,h0 _ _ _ _ _ _ z.1 z.2.2.1 z.2.2.2.2.1 z.2.2.2.2.2.2.1,h0 _ _ _ _ _ _ z.1 z.2.2.1 z.2.2.2.2.1 z.2.2.2.2.2.2.1] at hR;exact hR
private lemma qmg (G:Mod8bGrid) (l:Mod8bDynCfg) (S:ℕ)
   (i:Finset (MatResidue S l.h))
   (P_phys:l.PhysBaseV->Prop) [DecidablePred P_phys]
   (P_cell:G.Cell->Prop) [DecidablePred P_cell]
   (BndCells:Finset G.Cell)
   (z:∀ v∈l.physGoodV,G.cellOf l v ∉ BndCells->(P_phys v<->P_cell (G.cellOf l v))) :
   let fib (Q:G.Cell) (G0:MatResidue S l.h):Finset l.PhysBaseV:=l.physGoodV.filter fun v=>G.cellOf l v=Q/\q2p S l.h G0 v.vec.1.natAbs v.vec.2.natAbs;let box (Q:G.Cell) (G0:MatResidue S l.h):Finset l.PhysBaseV:=l.physGoodV.filter fun v=>G.inCell l Q v/\q2p S l.h G0 v.vec.1.natAbs v.vec.2.natAbs;let IntQ:Finset G.Cell:=qa.filter fun Q=>Q ∉ BndCells/\P_cell Q;let IntP:Finset (G.Cell × MatResidue S l.h):=IntQ ×ˢ i;let BndP:Finset (G.Cell × MatResidue S l.h):=BndCells ×ˢ i;let AllG:Finset (G.Cell × MatResidue S l.h):=(qa:Finset G.Cell) ×ˢ i;let faceCount (fa1 fb1 fa2 fb2 fa3 fb3:G.Cell->ℝ) (Q:G.Cell) (G0:MatResidue S l.h):ℝ:=(q5g l.h S G0 l.A_box l.B_box (fa1 Q) (fb1 Q) (fa2 Q) (fb2 Q) (fa3 Q) (fb3 Q):ℝ)
   (∑ Q:G.Cell,∑ G0∈i,(((fib Q G0).filter P_phys).card:ℝ))<=(∑ p∈IntP,((box p.1 p.2).card:ℝ))+∑ p∈BndP,((box p.1 p.2).card:ℝ)/\
   (∑ p∈IntP,((box p.1 p.2).card:ℝ)) - (∑ p∈AllG,(faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.a1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2) p.1 p.2+faceCount (fun Q=>G.b1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2) p.1 p.2+faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2) p.1 p.2+faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2) p.1 p.2+faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.a3 Q.2.2) p.1 p.2+faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.b3 Q.2.2) (fun Q=>G.b3 Q.2.2) p.1 p.2))<=∑ Q:G.Cell,∑ G0∈i,(((fib Q G0).filter P_phys).card:ℝ):=by
 intro fib box IntQ IntP BndP AllG faceCount
 have o:∀ Q G0,fib Q G0⊆box Q G0:=fun Q G0 v hv=>by
   have hf:=q4.mp hv;exact q4.mpr ⟨hf.1,hf.2.1 ▸ G.inCell_cellOf l v,hf.2.2⟩
 constructor
 {
rw[<-bw qa (fun Q:G.Cell=>Q ∉ BndCells)]
have h9:(∑ Q∈qa.filter (fun Q:G.Cell=>¬ Q ∉ BndCells),∑ G0∈i,(((fib Q G0).filter P_phys).card:ℝ))<=∑ p∈BndP,((box p.1 p.2).card:ℝ):=by
 have hf:qa.filter (fun Q:G.Cell=>¬ Q ∉ BndCells)=BndCells:=(by ext Q;simp);rw[hf,y4]
 exact qc fun Q _=>qc fun G0 _=>by
  exact_mod_cast (wk (zp _ _)).trans (wk (o Q G0))
have h0:(∑ Q∈qa.filter (fun Q:G.Cell=>Q ∉ BndCells),∑ G0∈i,(((fib Q G0).filter P_phys).card:ℝ))<=∑ p∈IntP,((box p.1 p.2).card:ℝ):=by{
rw[y4];have h3:IntQ⊆qa.filter (fun Q:G.Cell=>Q ∉ BndCells):=fun Q hQ=>q4.mpr ⟨qe _,(q4.mp hQ).2.1⟩
have h2:(∑ Q∈qa.filter (fun Q:G.Cell=>Q ∉ BndCells),∑ G0∈i,(((fib Q G0).filter P_phys).card:ℝ))=∑ Q∈IntQ,∑ G0∈i,((fib Q G0).card:ℝ):=by{
symm;refine Finset.sum_subset_zero_on_sdiff h3 (fun Q hQ=>?_) (fun Q hQ=>?_)
. rcases zg.mp hQ with ⟨hnb_m,hnotI⟩
  have h1:Q ∉ BndCells:=(q4.mp hnb_m).2;have h8:¬ P_cell Q:=fun hpc=>hnotI (q4.mpr ⟨qe _,h1,hpc⟩);refine qx fun G0 _=>?_
  have h5:(fib Q G0).filter P_phys=∅:=by{
rw[bs];intro v hv
rcases q4.mp hv with ⟨hvf,hp⟩
rcases q4.mp hvf with ⟨hvg,hcq,_⟩
exact h8 (hcq ▸ ((z v hvg (hcq.symm ▸ h1)).mp hp))}
  rw[h5];simp
. rcases (q4.mp hQ).2 with ⟨h1,hpc⟩
  refine q6 rfl fun G0 _=>?_
  rw[Finset.filter_true_of_mem fun v hvf=>by
     rcases q4.mp hvf with ⟨hvg,hcq,_⟩
     exact (z v hvg (hcq.symm ▸ h1)).mpr (hcq.symm ▸ hpc)]}
rw[h2];exact qc fun Q _=>qc fun G0 _=>by exact_mod_cast wk (o Q G0)}
exact zb h0 h9}
 {
have h7:(∑ p∈IntP,((fib p.1 p.2).card:ℝ))<=∑ Q:G.Cell,∑ G0∈i,(((fib Q G0).filter P_phys).card:ℝ):=by{
rw[y4]
calc (∑ Q∈IntQ,∑ G0∈i,((fib Q G0).card:ℝ))
   = ∑ Q∈IntQ,∑ G0∈i,(((fib Q G0).filter P_phys).card:ℝ):=by{
refine q6 rfl fun Q hQ=>q6 rfl fun G0 _=>?_
rcases (q4.mp hQ).2 with ⟨h1,hpc⟩
rw[Finset.filter_true_of_mem fun v hvf=>by
 rcases q4.mp hvf with ⟨hvg,hcq,_⟩
 exact (z v hvg (hcq.symm ▸ h1)).mpr (hcq.symm ▸ hpc)]}
 _ <=∑ Q:G.Cell,∑ G0∈i,(((fib Q G0).filter P_phys).card:ℝ):=wu (Finset.subset_univ _) fun _ _ _=>qw fun _ _=>qf _}
have h4:(∑ p∈IntP,((box p.1 p.2).card:ℝ))-(∑ p∈IntP,((fib p.1 p.2).card:ℝ))<=∑ p∈AllG,(faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.a1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2) p.1 p.2+faceCount (fun Q=>G.b1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2) p.1 p.2+faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2) p.1 p.2+faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2) p.1 p.2+faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.a3 Q.2.2) p.1 p.2+faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.b3 Q.2.2) (fun Q=>G.b3 Q.2.2) p.1 p.2):=by
 rw[<-ym];refine (qc fun p _=>qhv G l S p.1 p.2).trans ?_
 exact wu (xg (Finset.subset_univ _) Finset.Subset.rfl)
  fun _ _ _=>by exact fk (fk (fk (fk (fk (qf _) (qf _))
       (qf _)) (qf _)) (qf _)) (qf _)
linarith}
lemma mod8b_grid_count_approx {δ0:ℝ} (hu:0< δ0) (ja:δ0<=1) :∃ C:ℝ,0< C/\∀ (G:Mod8bGrid) (cfg:Mod8bDynCfg) (x_ag:ℝ) (S:ℕ)
   (goodG:Finset (MatResidue S cfg.h))
   (P_phys:cfg.PhysBaseV->Prop) [DecidablePred P_phys]
   (P_cell:G.Cell->Prop) [DecidablePred P_cell]
   (BndCells:Finset G.Cell),
   let c:=δ0/100;let h1:=x_ag^(-(c/5));let h3:=x_ag^(-(c/10))
   16<=x_ag->(cfg.h:ℝ)<=2*x_ag->
   1<=S->Squarefree S->S.Coprime cfg.h->
   2<=cfg.A_box->2<=cfg.B_box->x_ag^δ0<=cfg.A_box->x_ag^δ0<=cfg.B_box->
   (cfg.h:ℝ)< cfg.A_box*cfg.B_box->
   15/(G.N1:ℝ)<=h1->1/(G.N2:ℝ)<=h1->1/(G.N3:ℝ)<=h3->
   (∀ v∈cfg.physGoodV,G.cellOf cfg v ∉ BndCells->(P_phys v<->P_cell (G.cellOf cfg v)))->
   |(((cfg.physGoodV.filter fun v=>
      (∃ G0∈goodG,q2p S cfg.h G0 v.vec.1.natAbs v.vec.2.natAbs)/\P_phys v).card:ℝ)/
     (cfg.A_box*cfg.B_box)) -
    (∑ Q:G.Cell,if P_cell Q then G.vol*q0d cfg.h*(6/v4^2)*((goodG.card:ℝ)/(q1j S:ℝ)) else 0)|<=
    30*((BndCells.card:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ))*((goodG.card:ℝ)/(q1j S:ℝ))+
    8*C*((G.N1*G.N2*G.N3:ℕ):ℝ)*(goodG.card:ℝ)*((S:ℝ)^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10))/(q1j S:ℝ)):=by
 obtain ⟨C,hw,vc⟩:=qhe hu ja;refine ⟨C,hw,?_⟩
 intro G cfg x_ag S goodG P_phys _ P_cell _ BndCells c h1 h3
  hx_ag hh2x hS1 hSsf hSh hA2 hB2 hxA hxB hhAB hN1_le hN2_le hN3_le hconst
 have hi:0< cfg.A_box*cfg.B_box:=b9 cfg.A_box_pos cfg.B_box_pos;have hd:(0:ℝ)<(q1j S:ℝ):=wc.mpr (qc6 S);have z:(0:ℝ)<((G.N1*G.N2*G.N3:ℕ):ℝ):=by exact_mod_cast yf (yf G.hN1 G.hN2) G.hN3
 have hz:q0d cfg.h*(6/v4^2)<=1:=by{
have o:q0d cfg.h<=1:=q6i cfg.h;have e1:0<=q0d cfg.h:=q5x cfg.h
have b0:(6:ℝ)/v4^2<=1:=by
 have h3:(3:ℝ)< v4:=Real.pi_gt_three;rw[gm (by positivity)];nlinarith
exact ff o (by positivity) b0}
 set Err:ℝ:=C*((G.N1*G.N2*G.N3:ℕ):ℝ)*(goodG.card:ℝ)*((S:ℝ)^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10))/(q1j S:ℝ))
 have uf:0<=Err:=by
  have k2:0< x_ag:=by linarith
  dsimp only[Err,h1,h3];positivity
 have h7:∀ (cells:Finset (G.Cell × MatResidue S cfg.h)),cells⊆(qa:Finset G.Cell) ×ˢ goodG->∀ (fa1 fb1 fa2 fb2 fa3 fb3:G.Cell->ℝ),(∀ Q:G.Cell,1<=fa1 Q/\fa1 Q<=fb1 Q/\fb1 Q<=16/\fb1 Q-fa1 Q<=h1/\1<=fa2 Q/\fa2 Q<=fb2 Q/\fb2 Q<=2/\fb2 Q-fa2 Q<=h1/\0<=fa3 Q/\fa3 Q<=fb3 Q/\fb3 Q<=1/\fb3 Q-fa3 Q<=h3)->
   |(∑ p∈cells,(q5g cfg.h S p.2 cfg.A_box cfg.B_box (fa1 p.1) (fb1 p.1) (fa2 p.1) (fb2 p.1) (fa3 p.1) (fb3 p.1):ℝ))/(cfg.A_box*cfg.B_box) - ∑ p∈cells,((fb1 p.1-fa1 p.1)*(fb2 p.1-fa2 p.1)*(fb3 p.1-fa3 p.1)*q0d cfg.h*(6/v4^2)/(q1j S:ℝ))|<=Err:=by
  intro cells w1 fa1 fb1 fa2 fb2 fa3 fb3 a0
  have o:=vc cells x_ag cfg.h S (fun p=>p.2) cfg.A_box cfg.B_box
   (fun p=>fa1 p.1) (fun p=>fb1 p.1) (fun p=>fa2 p.1) (fun p=>fb2 p.1)
   (fun p=>fa3 p.1) (fun p=>fb3 p.1) (fun _=>(1:ℝ))
   hx_ag cfg.hh hh2x hS1 hSsf hSh hA2 hB2 hxA hxB hhAB (fun p _=>by
    obtain ⟨a1,a2,a3,a4,b1,b2,b3,b4,c1,c2,c3,c4⟩:=a0 p.1
    exact ⟨a1,a2,a3,a4,b1,b2,by linarith,b4,c1,c2,c3,c4⟩)
  simp only[zf,jm,qz,w4,wh] at o;refine o.trans ?_
  have hq:(cells.card:ℝ)<=((G.N1*G.N2*G.N3:ℕ):ℝ)*(goodG.card:ℝ):=by{
have hy:cells.card<=G.N1*G.N2*G.N3*goodG.card:=(wk w1).trans_eq (by
  rw[fo,wj,l3,l3,wn,wn,wn];ring)
exact_mod_cast hy}
  dsimp only[Err]
  have ht:0<=(S:ℝ)^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10))/(q1j S:ℝ):=by
   have k2:0< x_ag:=(by linarith);dsimp only[h1,h3];positivity
  have wt:=q5 hq hw.le
  calc C*(cells.card:ℝ)*_ <=(C*(((G.N1*G.N2*G.N3:ℕ):ℝ)*(goodG.card:ℝ)))*_:=q7 wt ht
   _ = _:=by ring
 have hl:∀ u y:ℕ,∀ G1 G2:MatResidue S cfg.h,q2p S cfg.h G1 u y->q2p S cfg.h G2 u y->G1=G2:=by{
intro u y G1 G2 o h2'
cases G1;cases G2
unfold q2p at o h2';dsimp only at o h2';congr 1
. exact o.1.symm.trans h2'.1
. exact o.2.1.symm.trans h2'.2.1
. exact o.2.2.1.symm.trans h2'.2.2.1
. exact o.2.2.2.symm.trans h2'.2.2.2}
 let fib (Q:G.Cell) (G0:MatResidue S cfg.h):Finset cfg.PhysBaseV:=cfg.physGoodV.filter fun v=>G.cellOf cfg v=Q/\q2p S cfg.h G0 v.vec.1.natAbs v.vec.2.natAbs;let box (Q:G.Cell) (G0:MatResidue S cfg.h):Finset cfg.PhysBaseV:=cfg.physGoodV.filter fun v=>G.inCell cfg Q v/\q2p S cfg.h G0 v.vec.1.natAbs v.vec.2.natAbs
 have ha:∀ Q G0,((box Q G0).card:ℝ)=(q5g cfg.h S G0 cfg.A_box cfg.B_box (G.a1 Q.1) (G.b1 Q.1) (G.a2 Q.2.1) (G.b2 Q.2.1) (G.a3 Q.2.2) (G.b3 Q.2.2):ℝ):=by{
intro Q G0;have hb:=G.cell_bounds Q
have heq:=cfg.card_physGoodV_filter_eq_ghBoxCount S G0 (G.a1 Q.1) (G.b1 Q.1) (G.a2 Q.2.1) (G.b2 Q.2.1)
 (G.a3 Q.2.2) (G.b3 Q.2.2) hb.1 hb.2.2.1 hb.2.2.2.2.1 hb.2.2.2.2.2.2.1
rw[<-heq]
have w0:box Q G0=cfg.physGoodV.filter fun v=>v.vec.1.natAbs∈q9 ⌈cfg.A_box*G.a1 Q.1⌉₊ ⌊cfg.A_box*G.b1 Q.1⌋₊/\v.vec.2.natAbs∈q9 ⌈cfg.B_box*G.a2 Q.2.1⌉₊ ⌊cfg.B_box*G.b2 Q.2.1⌋₊/\q2p S cfg.h G0 v.vec.1.natAbs v.vec.2.natAbs/\G.a3 Q.2.2*(v.vec.1.natAbs:ℝ)<=(q0f cfg.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)/\(q0f cfg.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)<=G.b3 Q.2.2*(v.vec.1.natAbs:ℝ):=by
 ext v;change v∈cfg.physGoodV.filter _ ↔ v∈cfg.physGoodV.filter _;rw[q4,q4];unfold Mod8bGrid.inCell;constructor
 . rintro ⟨hv,⟨h1,h2,h3,h4⟩,h5⟩;exact ⟨hv,h1,h2,h5,h3,h4⟩
 . rintro ⟨hv,h1,h2,h5,h3,h4⟩;exact ⟨hv,⟨h1,h2,h3,h4⟩,h5⟩
rw[w0]}
 have jb:∀ Q G0,fib Q G0⊆box Q G0:=fun Q G0 v hv=>by
  have hf:=q4.mp hv;exact q4.mpr ⟨hf.1,hf.2.1 ▸ G.inCell_cellOf cfg v,hf.2.2⟩
 have j0 :((cfg.physGoodV.filter fun v=>(∃ G0∈goodG,q2p S cfg.h G0 v.vec.1.natAbs v.vec.2.natAbs)/\P_phys v).card:ℝ)=∑ Q:G.Cell,∑ G0∈goodG,(((fib Q G0).filter P_phys).card:ℝ):=by{
have hy :(cfg.physGoodV.filter fun v=>(∃ G0∈goodG,q2p S cfg.h G0 v.vec.1.natAbs v.vec.2.natAbs)/\P_phys v).card=∑ Q:G.Cell,∑ G0∈goodG,((fib Q G0).filter P_phys).card:=by{
have w2:(cfg.physGoodV.filter fun v=>(∃ G0∈goodG,q2p S cfg.h G0 v.vec.1.natAbs v.vec.2.natAbs)/\P_phys v)=(qa:Finset G.Cell).biUnion fun Q=>goodG.biUnion fun G0=>(fib Q G0).filter P_phys:=by
 ext v;simp only[q4,w6,qe,bg,fib];constructor
 . rintro ⟨hv,⟨G0,hG0,hc0⟩,hp⟩;exact ⟨G.cellOf cfg v,G0,hG0,⟨hv,rfl,hc0⟩,hp⟩
 . rintro ⟨_,G0,hG0,⟨hv,_,hc0⟩,hp⟩;exact ⟨hv,⟨G0,hG0,hc0⟩,hp⟩
rw[w2,sh]
. refine q6 rfl fun Q _=>sh fun G1 _ G2 _ hne=>?_;dsimp only[Function.onFun];rw[wr];intro v o h2';exact hne (hl _ _ G1 G2 (q4.mp (q4.mp o).1).2.2 (q4.mp (q4.mp h2').1).2.2)
. intro Q1 _ Q2 _ hne;dsimp only[Function.onFun];rw[wr];intro v o h2';obtain ⟨G1,_,bi⟩:=w6.mp o;obtain ⟨G2,_,cs⟩:=w6.mp h2';exact hne ((q4.mp (q4.mp bi).1).2.1.symm.trans (q4.mp (q4.mp cs).1).2.1)}
exact_mod_cast hy}
 let faceCount (fa1 fb1 fa2 fb2 fa3 fb3:G.Cell->ℝ) (Q:G.Cell) (G0:MatResidue S cfg.h):ℝ:=(q5g cfg.h S G0 cfg.A_box cfg.B_box (fa1 Q) (fb1 Q) (fa2 Q) (fb2 Q) (fa3 Q) (fb3 Q):ℝ);have k1:∀ Q G0,((box Q G0).card:ℝ)-((fib Q G0).card:ℝ)<=faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.a1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2) Q G0+faceCount (fun Q=>G.b1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2) Q G0+faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2) Q G0+faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2) Q G0+faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.a3 Q.2.2) Q G0+faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.b3 Q.2.2) (fun Q=>G.b3 Q.2.2) Q G0:=fun Q G0=>qhv G cfg S Q G0;let IntQ:Finset G.Cell:=qa.filter fun Q=>Q ∉ BndCells/\P_cell Q;let IntP:Finset (G.Cell × MatResidue S cfg.h):=IntQ ×ˢ goodG;let BndP:Finset (G.Cell × MatResidue S cfg.h):=BndCells ×ˢ goodG;let AllG:Finset (G.Cell × MatResidue S cfg.h):=(qa:Finset G.Cell) ×ˢ goodG
 have i:∀ Q:G.Cell,1<=G.a1 Q.1/\G.a1 Q.1<=G.b1 Q.1/\G.b1 Q.1<=16/\G.b1 Q.1-G.a1 Q.1<=h1/\1<=G.a2 Q.2.1/\G.a2 Q.2.1<=G.b2 Q.2.1/\G.b2 Q.2.1<=2/\G.b2 Q.2.1-G.a2 Q.2.1<=h1/\0<=G.a3 Q.2.2/\G.a3 Q.2.2<=G.b3 Q.2.2/\G.b3 Q.2.2<=1/\G.b3 Q.2.2-G.a3 Q.2.2<=h3:=fun Q=>by
  have hb:=G.cell_bounds Q;exact ⟨hb.1,hb.2.1,hb.2.2.1,hb.2.2.2.1.le.trans hN1_le,hb.2.2.2.2.1,hb.2.2.2.2.2.1,hb.2.2.2.2.2.2.1,hb.2.2.2.2.2.2.2.1.le.trans hN2_le,hb.2.2.2.2.2.2.2.2.1,hb.2.2.2.2.2.2.2.2.2.1,hb.2.2.2.2.2.2.2.2.2.2.1,hb.2.2.2.2.2.2.2.2.2.2.2.le.trans hN3_le⟩
 have l:∀ (fa1 fb1 fa2 fb2 fa3 fb3:G.Cell->ℝ),(∀ Q,1<=fa1 Q/\fa1 Q<=fb1 Q/\fb1 Q<=16/\fb1 Q-fa1 Q<=h1/\1<=fa2 Q/\fa2 Q<=fb2 Q/\fb2 Q<=2/\fb2 Q-fa2 Q<=h1/\0<=fa3 Q/\fa3 Q<=fb3 Q/\fb3 Q<=1/\fb3 Q-fa3 Q<=h3)->(∀ Q,(fb1 Q-fa1 Q)*(fb2 Q-fa2 Q)*(fb3 Q-fa3 Q)=0)->(∑ p∈AllG,faceCount fa1 fb1 fa2 fb2 fa3 fb3 p.1 p.2)/(cfg.A_box*cfg.B_box)<=Err:=by{
intro fa1 fb1 fa2 fb2 fa3 fb3 ab kd;have vi:=h7 AllG Finset.Subset.rfl fa1 fb1 fa2 fb2 fa3 fb3 ab
have h0:(∑ p∈AllG,((fb1 p.1-fa1 p.1)*(fb2 p.1-fa2 p.1)*(fb3 p.1-fa3 p.1)*q0d cfg.h*(6/v4^2)/(q1j S:ℝ)))=0:=
 qx fun p _=>by rw[kd p.1];ring
rw[h0,sub_zero] at vi;exact (sz _).trans vi}
 have ug:=l (fun Q=>G.a1 Q.1) (fun Q=>G.a1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2)
  (fun Q=>by have h:=i Q;exact ⟨h.1,zo,h.2.1.trans h.2.2.1,by rw[ks];linarith [h.1,h.2.1,h.2.2.2.1],h.2.2.2.2.1,h.2.2.2.2.2.1,h.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.2.2.2⟩)
  (fun _=>by ring)
 have up:=l (fun Q=>G.b1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2)
  (fun Q=>by have h:=i Q;exact ⟨h.1.trans h.2.1,zo,h.2.2.1,by rw[ks];linarith [h.2.1,h.2.2.2.1],h.2.2.2.2.1,h.2.2.2.2.2.1,h.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.2.2.2⟩)
  (fun _=>by ring)
 have uv:=l (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2)
  (fun Q=>by have h:=i Q;exact ⟨h.1,h.2.1,h.2.2.1,h.2.2.2.1,h.2.2.2.2.1,zo,h.2.2.2.2.2.1.trans h.2.2.2.2.2.2.1,by rw[ks];linarith [h.2.2.2.2.2.1,h.2.2.2.2.2.2.2.1],h.2.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.2.2.2⟩)
  (fun _=>by ring)
 have v1:=l (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2)
  (fun Q=>by have h:=i Q;exact ⟨h.1,h.2.1,h.2.2.1,h.2.2.2.1,h.2.2.2.2.1.trans h.2.2.2.2.2.1,zo,h.2.2.2.2.2.2.1,by rw[ks];linarith [h.2.2.2.2.2.1,h.2.2.2.2.2.2.2.1],h.2.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.2.2.2⟩)
  (fun _=>by ring)
 have v3:=l (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.a3 Q.2.2)
  (fun Q=>by have h:=i Q;exact ⟨h.1,h.2.1,h.2.2.1,h.2.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2.1,h.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.1,zo,h.2.2.2.2.2.2.2.2.2.1.trans h.2.2.2.2.2.2.2.2.2.2.1,by rw[ks];linarith [h.2.2.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.2.2.2]⟩)
  (fun _=>by ring)
 have va:=l (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.b3 Q.2.2) (fun Q=>G.b3 Q.2.2)
  (fun Q=>by have h:=i Q;exact ⟨h.1,h.2.1,h.2.2.1,h.2.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2.1,h.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.1.trans h.2.2.2.2.2.2.2.2.2.1,zo,h.2.2.2.2.2.2.2.2.2.2.1,by rw[ks];linarith [h.2.2.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.2.2.2]⟩)
  (fun _=>by ring)
 have h6:=h7 IntP (xg (Finset.subset_univ _) Finset.Subset.rfl)
  (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2) i
 have he:=h7 BndP (xg (Finset.subset_univ _) Finset.Subset.rfl)
  (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2) i
 have h9:∀ (Qs:Finset G.Cell),(∑ p∈Qs ×ˢ goodG,((G.b1 p.1.1-G.a1 p.1.1)*(G.b2 p.1.2.1-G.a2 p.1.2.1)*(G.b3 p.1.2.2-G.a3 p.1.2.2)*q0d cfg.h*(6/v4^2)/(q1j S:ℝ)))=(Qs.card:ℝ)*(G.vol*q0d cfg.h*(6/v4^2)*((goodG.card:ℝ)/(q1j S:ℝ))):=fun Qs=>by{
have bb:∀ p∈Qs ×ˢ goodG,(G.b1 p.1.1-G.a1 p.1.1)*(G.b2 p.1.2.1-G.a2 p.1.2.1)*(G.b3 p.1.2.2-G.a3 p.1.2.2)*q0d cfg.h*(6/v4^2)/(q1j S:ℝ)=
  G.vol*q0d cfg.h*(6/v4^2)/(q1j S:ℝ):=fun p _=>by rw[G.vol_eq_prod p.1]
rw[q6 rfl bb,qz,fo,w4];push_cast;ring}
 have u1:(BndCells.card:ℝ)*(G.vol*q0d cfg.h*(6/v4^2)*((goodG.card:ℝ)/(q1j S:ℝ)))<=15*((BndCells.card:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ))*((goodG.card:ℝ)/(q1j S:ℝ)):=by{
unfold vol;have vu:0<=(15:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ):=yx (by norm_num) z.le
have vw:0<=(goodG.card:ℝ)/(q1j S:ℝ):=yx (qf _) hd.le;have o:(BndCells.card:ℝ)*(15/((G.N1*G.N2*G.N3:ℕ):ℝ)*(q0d cfg.h*(6/v4^2))*((goodG.card:ℝ)/(q1j S:ℝ)))<=(BndCells.card:ℝ)*(15/((G.N1*G.N2*G.N3:ℕ):ℝ)*1*((goodG.card:ℝ)/(q1j S:ℝ))):=q5 (q7 (q5 hz vu) vw) (qf _)
calc
 (BndCells.card:ℝ)*(15/((G.N1*G.N2*G.N3:ℕ):ℝ)*q0d cfg.h*(6/v4^2)*((goodG.card:ℝ)/(q1j S:ℝ)))
   = (BndCells.card:ℝ)*(15/((G.N1*G.N2*G.N3:ℕ):ℝ)*(q0d cfg.h*(6/v4^2))*((goodG.card:ℝ)/(q1j S:ℝ))):=by ring
 _ <=(BndCells.card:ℝ)*(15/((G.N1*G.N2*G.N3:ℕ):ℝ)*1*((goodG.card:ℝ)/(q1j S:ℝ))):=o
 _ = 15*((BndCells.card:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ))*((goodG.card:ℝ)/(q1j S:ℝ)):=by ring}
 obtain ⟨j1,j2⟩:=qmg G cfg S goodG P_phys P_cell BndCells hconst;have hm :(∑ Q:G.Cell,if P_cell Q then G.vol*q0d cfg.h*(6/v4^2)*((goodG.card:ℝ)/(q1j S:ℝ)) else 0)=((qa.filter P_cell).card:ℝ)*(G.vol*q0d cfg.h*(6/v4^2)*((goodG.card:ℝ)/(q1j S:ℝ))):=by rw[<-wb,qz,w4]
 have h8:(IntQ.card:ℝ)<=((qa.filter P_cell).card:ℝ)/\((qa.filter P_cell).card:ℝ)<=(IntQ.card:ℝ)+(BndCells.card:ℝ):=by{
have o:IntQ⊆qa.filter P_cell:=fun Q hQ=>q4.mpr ⟨qe _,(q4.mp hQ).2.2⟩
have h2':qa.filter P_cell⊆IntQ∪BndCells:=fun Q hQ=>by
 by_cases hb:Q∈BndCells
 . exact g3 _ hb
 . exact b7 _ (q4.mpr ⟨qe _,hb,(q4.mp hQ).2⟩)
exact ⟨by exact_mod_cast wk o,
 by exact_mod_cast (wk h2').trans (br _ _)⟩}
 rw[j0,hm];rw[h9 IntQ] at h6;rw[h9 BndCells] at he;have ho:(∑ p∈IntP,((box p.1 p.2).card:ℝ))=∑ p∈IntP,(q5g cfg.h S p.2 cfg.A_box cfg.B_box (G.a1 p.1.1) (G.b1 p.1.1) (G.a2 p.1.2.1) (G.b2 p.1.2.1) (G.a3 p.1.2.2) (G.b3 p.1.2.2):ℝ):=q6 rfl fun p _=>ha p.1 p.2;have hn:(∑ p∈BndP,((box p.1 p.2).card:ℝ))=∑ p∈BndP,(q5g cfg.h S p.2 cfg.A_box cfg.B_box (G.a1 p.1.1) (G.b1 p.1.1) (G.a2 p.1.2.1) (G.b2 p.1.2.1) (G.a3 p.1.2.2) (G.b3 p.1.2.2):ℝ):=q6 rfl fun p _=>ha p.1 p.2
 have k0 :(∑ p∈AllG,(faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.a1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2) p.1 p.2+faceCount (fun Q=>G.b1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2) p.1 p.2+faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2) p.1 p.2+faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.b3 Q.2.2) p.1 p.2+faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.a3 Q.2.2) (fun Q=>G.a3 Q.2.2) p.1 p.2+faceCount (fun Q=>G.a1 Q.1) (fun Q=>G.b1 Q.1) (fun Q=>G.a2 Q.2.1) (fun Q=>G.b2 Q.2.1) (fun Q=>G.b3 Q.2.2) (fun Q=>G.b3 Q.2.2) p.1 p.2))/(cfg.A_box*cfg.B_box)<=6*Err:=by
  simp only[zc,add_div];linarith [ug,up,uv,v1,v3,va]
 have hj:0<=G.vol*q0d cfg.h*(6/v4^2)*((goodG.card:ℝ)/(q1j S:ℝ)):=by{
unfold vol
exact qs (qs (qs (yx (by norm_num) z.le)
 (q5x cfg.h)) (yx (by norm_num) (z4 _)))
 (yx (qf _) hd.le)}
 have vs:(∑ Q:G.Cell,∑ G0∈goodG,(((fib Q G0).filter P_phys).card:ℝ))/(cfg.A_box*cfg.B_box)<=(∑ p∈IntP,((box p.1 p.2).card:ℝ))/(cfg.A_box*cfg.B_box)+(∑ p∈BndP,((box p.1 p.2).card:ℝ))/(cfg.A_box*cfg.B_box):=by rw[<-add_div];exact qm j1 hi.le
 have vt:(∑ p∈IntP,((box p.1 p.2).card:ℝ))/(cfg.A_box*cfg.B_box)-6*Err<=(∑ Q:G.Cell,∑ G0∈goodG,(((fib Q G0).filter P_phys).card:ℝ))/(cfg.A_box*cfg.B_box):=by
  have o:=qm j2 hi.le;rw[sub_div] at o;linarith
 have js:=(d5.mp h6).1;have jt:=(d5.mp h6).2;have ji:=(d5.mp he).2;rw[<-ho] at js jt;rw[<-hn] at ji;have u2:=q7 h8.1 hj;have hr:=q7 h8.2 hj;rw[lk] at hr;rw[d5]
 have u3:0<=15*((BndCells.card:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ))*((goodG.card:ℝ)/(q1j S:ℝ)):=
  qs (qs (by norm_num) (yx (qf _) z.le))
   (yx (qf _) hd.le)
 constructor <;> linarith
end Mod8bGrid
lemma qhs (i:Mod8bDynCfg) (hj:2<=i.A_box) (hl:2<=i.B_box)
  {v:i.PhysBaseV} (hv:v∈i.physGoodV) :
  let u:=v.vec.1.natAbs;let y:=v.vec.2.natAbs
  ∃ g11 g12 g21 g22:ℤ,g11*g22-g12*g21=1/\(g11,g21)=v.1.2/\(∀ w:ℤ × ℤ,q1o i.h u y w=q06 i.leftMode i.h v.1.1.1 (g11*w.1+g12*w.2,g21*w.1+g22*w.2))/\qb6 i.leftMode i.h v.1.1.1 v.1.2=(q0f i.h u y:ℝ)/(u:ℝ):=by
 have:NeZero i.h:=⟨by have:=i.hh;omega⟩
 intro u y;have hp:=v.vec_pos;have hd:=(q4.mp v.2).2;have h4:=(q4.mp hv).2;have h8:(u:ℤ)=v.vec.1:=g8 hp.1.le;have h9:(y:ℤ)=v.vec.2:=g8 hp.2.le
 have ho:2<=u:=by
  have : (2:ℝ)<=(v.vec.1:ℝ):=hj.trans hd.2.1;have : (2:ℤ)<=v.vec.1:=by exact_mod_cast this
  omega
 have hq:2<=y:=by
  have : (2:ℝ)<=(v.vec.2:ℝ):=hl.trans hd.2.2.2.1;have : (2:ℤ)<=v.vec.2:=by exact_mod_cast this
  omega
 obtain ⟨lam,g11,g12,g21,g22,h0,h6,he⟩:=qfc i.leftMode i.hh ho hq h4.1 h4.2
 have h7:lam=v.1.1.1:=by{
have z:=he (1,0);simp only[wh,zk,dk] at z;have o:((u:ℤ),(y:ℤ))=q06 i.leftMode i.h v.1.1.1 v.1.2:=yk h8 h9;have heq:=z.symm.trans o
cases hm:i.leftMode
. simp only[hm,Bool.false_eq_true,↓reduceIte] at h4 heq
  have h1:(lam:ZMod i.h)*(y:ZMod i.h)=(u:ZMod i.h):=by
   have hx:=qt (fun p:ℤ × ℤ=>(p.1:ZMod i.h)) z;have l:=qt Prod.snd z;unfold q06 at hx l;simp only[hm,Bool.false_eq_true,↓reduceIte] at hx l;push_cast at hx;simp only[gy,zn,m7] at hx;rw[<-l] at hx;simpa using hx.symm
  have h2:(v.1.1.1:ZMod i.h)*(y:ZMod i.h)=(u:ZMod i.h):=by
   have hx:=qt (fun p:ℤ × ℤ=>(p.1:ZMod i.h)) o;have l:=qt Prod.snd o;unfold q06 at hx l;simp only[hm,Bool.false_eq_true,↓reduceIte] at hx l;push_cast at hx;simp only[gy,zn,m7] at hx;rw[<-l] at hx;simpa using hx.symm
  have h5:IsUnit (y:ZMod i.h):=(ya _ _).mpr h4.2;have hz:(lam:ZMod i.h)=(v.1.1.1:ZMod i.h):=h5.mul_right_cancel (h1.trans h2.symm);rw[<-g4 h0,<-g4 v.1.1.2,hz]
. simp only[hm,↓reduceIte] at h4 heq
  have h1:(lam:ZMod i.h)*(u:ZMod i.h)=(y:ZMod i.h):=by
   have l:=qt (fun p:ℤ × ℤ=>(p.2:ZMod i.h)) z;have hx:=qt Prod.fst z;unfold q06 at hx l;simp only[hm,↓reduceIte] at hx l;push_cast at l;simp only[gy,zn,dk] at l;rw[<-hx] at l;simpa using l.symm
  have h2:(v.1.1.1:ZMod i.h)*(u:ZMod i.h)=(y:ZMod i.h):=by
   have l:=qt (fun p:ℤ × ℤ=>(p.2:ZMod i.h)) o;have hx:=qt Prod.fst o;unfold q06 at hx l;simp only[hm,↓reduceIte] at hx l;push_cast at l;simp only[gy,zn,dk] at l;rw[<-hx] at l;simpa using l.symm
  have h5:IsUnit (u:ZMod i.h):=(ya _ _).mpr h4.2;have hz:(lam:ZMod i.h)=(v.1.1.1:ZMod i.h):=h5.mul_right_cancel (h1.trans h2.symm);rw[<-g4 h0,<-g4 v.1.1.2,hz]}
 subst h7;have h3:∀ w:ℤ × ℤ,q1o i.h u y w=q06 i.leftMode i.h v.1.1.1 (g11*w.1+g12*w.2,g21*w.1+g22*w.2):=he
 have hf:(g11,g21)=v.1.2:=by{
have z:=h3 (1,0);simp only[q1o,wh,zk,dk] at z;have o:((u:ℤ),(y:ℤ))=q06 i.leftMode i.h v.1.1.1 v.1.2:=yk h8 h9;have heq:=z.symm.trans o;have hg:(i.h:ℤ)≠0:=by have:=i.hh;omega
cases hm:i.leftMode
. unfold q06 at heq;simp only[hm,Bool.false_eq_true,↓reduceIte,Prod.mk.injEq] at heq;have h2:=heq.2;have h1:(i.h:ℤ)*g11=(i.h:ℤ)*v.1.2.1:=(by rw[h2] at heq;linarith [heq.1]);exact yk (d6 hg h1) h2
. unfold q06 at heq;simp only[hm,↓reduceIte,Prod.mk.injEq] at heq;have h1:=heq.1;have h2:(i.h:ℤ)*g21=(i.h:ℤ)*v.1.2.2:=(by rw[h1] at heq;linarith [heq.2]);exact yk h1 (d6 hg h2)}
 refine ⟨g11,g12,g21,g22,h6,hf,h3,?_⟩
 have hi:=qa8 i.leftMode (h:=i.h) (u:=u) (v2:=y) (lam:=v.1.1.1)
  (by omega) h4.1 h6 h3 (w:=(1,0)) (wHat:=(0,1))
  (by norm_num) (by unfold q21;norm_num) (by unfold jy;norm_num)
 simp only[wh,zk,dk,hf,jy,Int.cast_one,oy,m7,div_one] at hi;rw[hi]
 have:NeZero u:=⟨by omega⟩
 have hn:(q0f i.h u y:ℝ)/(u:ℝ)<1:=
  (div_lt_one (by exact_mod_cast (by omega:0< u))).mpr (by exact_mod_cast ZMod.val_lt _)
 exact Int.fract_eq_self.mpr ⟨by positivity,hn⟩
lemma qkz (x:ℝ) (k:ℤ):q18 (x+(k:ℝ))=q18 x:=by{
apply xn
. calc q18 (x+(k:ℝ))<=|(x+(k:ℝ))-((round x+k:ℤ):ℝ)|:=q44 _ _
   _ = |x-(round x:ℝ)|:=by push_cast;ring_nf
. calc q18 x<=|x-((round (x+(k:ℝ))-k:ℤ):ℝ)|:=q44 _ _
   _ = |(x+(k:ℝ))-(round (x+(k:ℝ)):ℝ)|:=by push_cast;ring_nf}
lemma qcx (m:ℤ) (x:ℝ) :q18 ((m:ℝ)*Int.fract x)=q18 ((m:ℝ)*x):=by
 rw[Int.fract,u7];have heq:(m:ℝ)*x-(m:ℝ)*(⌊x⌋:ℝ)=(m:ℝ)*x+((-(m*⌊x⌋):ℤ):ℝ):=by push_cast;ring
 rw[heq,qkz]
lemma q4o (i:Mod8bDynCfg) (lam:Fin i.k->ℝ) (Dset:Finset ℕ) (x:ℝ) :q08 i lam Dset (Int.fract x)<->q08 i lam Dset x:=by
 unfold q08 q4q q2u
 have l:∀ n:ℕ,q18 ((n:ℝ)*Int.fract x)=q18 ((n:ℝ)*x):=fun n=>by
  simpa only [zd] using qcx (n:ℤ) x
 have o:∀ z:ℤ,q18 ((z:ℝ)*Int.fract x)=q18 ((z:ℝ)*x):=fun z=>qcx z x;simp only[l,o]
lemma q6q {N:ℕ} (hN:1<=N) (I_sub:Finset (Fin N))
   (g:ℝ->ℝ) {g0 V:ℝ} (hV:0<=V) {m:ℤ} (hm:m≠0) (δ:ℝ)
   (hf:∀ i∈I_sub,∀ j∈I_sub,∀ r1 r2:ℝ,(i.1:ℝ)/(N:ℝ)<=r1->r1<=((i.1+1:ℕ):ℝ)/(N:ℝ)->(j.1:ℝ)/(N:ℝ)<=r2->r2<=((j.1+1:ℕ):ℝ)/(N:ℝ)->r1< r2->g r1< g r2)
   (hv:∀ i∈I_sub,∀ r:ℝ,(i.1:ℝ)/(N:ℝ)<=r->r<=((i.1+1:ℕ):ℝ)/(N:ℝ)->g0<=g r/\g r<=g0+V) :
   let Jcells:=I_sub.filter fun i=>(∃ k:ℤ,(m.natAbs:ℝ)*g ((i.1:ℝ)/(N:ℝ))<=(k:ℝ)+δ/\(k:ℝ)+δ<=(m.natAbs:ℝ)*g (((i.1+1:ℕ):ℝ)/(N:ℝ)))\/(∃ k:ℤ,(m.natAbs:ℝ)*g ((i.1:ℝ)/(N:ℝ))<=(k:ℝ)+(-δ)/\(k:ℝ)+(-δ)<=(m.natAbs:ℝ)*g (((i.1+1:ℕ):ℝ)/(N:ℝ)))
   Jcells.card<=4*(⌈(m.natAbs:ℝ)*V⌉₊+2)/\
   (∀ i∈I_sub,i ∉ Jcells->∀ r1 r2:ℝ,(i.1:ℝ)/(N:ℝ)<=r1->r1<=((i.1+1:ℕ):ℝ)/(N:ℝ)->(i.1:ℝ)/(N:ℝ)<=r2->r2<=((i.1+1:ℕ):ℝ)/(N:ℝ)->(q18 ((m:ℝ)*g r1)<=δ<->q18 ((m:ℝ)*g r2)<=δ)/\(q18 ((m:ℝ)*g r1)< δ<->q18 ((m:ℝ)*g r2)< δ)):=by
 intro Jcells;have o:(0:ℝ)<(m.natAbs:ℝ):=wc.mpr (a9.mpr hm)
 have h3:∀ x:ℝ,q18 ((m:ℝ)*x)=q18 ((m.natAbs:ℝ)*x):=fun x=>by{
rcases Int.natAbs_eq m with hpos | hneg
. have : (m:ℝ)=(m.natAbs:ℝ):=(by conv_lhs=>rw[hpos];rw[zd]);rw[this]
. have : (m:ℝ)=-(m.natAbs:ℝ):=(by conv_lhs=>rw[hneg];rw[po,zd]);rw[this,neg_mul,qh8]}
 have l:∀ i∈I_sub,∀ j∈I_sub,∀ r1 r2:ℝ,(i.1:ℝ)/(N:ℝ)<=r1->r1<=((i.1+1:ℕ):ℝ)/(N:ℝ)->(j.1:ℝ)/(N:ℝ)<=r2->r2<=((j.1+1:ℕ):ℝ)/(N:ℝ)->r1< r2->(m.natAbs:ℝ)*g r1<(m.natAbs:ℝ)*g r2:=fun i hi j hj r1 r2 a1 a2 b1 b2 hlt=>mul_lt_mul_of_pos_left (hf i hi j hj r1 r2 a1 a2 b1 b2 hlt) o
 have h4:∀ i∈I_sub,∀ r:ℝ,(i.1:ℝ)/(N:ℝ)<=r->r<=((i.1+1:ℕ):ℝ)/(N:ℝ)->(m.natAbs:ℝ)*g0<=(m.natAbs:ℝ)*g r/\(m.natAbs:ℝ)*g r<=(m.natAbs:ℝ)*g0+(m.natAbs:ℝ)*V:=fun i hi r h1 h2=>by
    have hb:=hv i hi r h1 h2;exact ⟨q5 hb.1 o.le,(q5 hb.2 o.le).trans_eq (sb _ _ _)⟩
 constructor
 {
have hu:Jcells ⊆
   (I_sub.filter fun i=>∃ k:ℤ,(m.natAbs:ℝ)*g ((i.1:ℝ)/(N:ℝ))<=(k:ℝ)+δ/\(k:ℝ)+δ<=(m.natAbs:ℝ)*g (((i.1+1:ℕ):ℝ)/(N:ℝ))) ∪
   (I_sub.filter fun i=>∃ k:ℤ,(m.natAbs:ℝ)*g ((i.1:ℝ)/(N:ℝ))<=(k:ℝ)+(-δ)/\(k:ℝ)+(-δ)<=(m.natAbs:ℝ)*g (((i.1+1:ℕ):ℝ)/(N:ℝ))):=by
 intro i hi;rcases q4.mp hi with ⟨hiI,h1 | h2⟩
 . exact b7 _ (q4.mpr ⟨hiI,h1⟩)
 . exact g3 _ (q4.mpr ⟨hiI,h2⟩)
have hy:=qam hN I_sub (fun r=>(m.natAbs:ℝ)*g r) (qs o.le hV) δ l h4;have hz:=qam hN I_sub (fun r=>(m.natAbs:ℝ)*g r) (qs o.le hV) (-δ) l h4;have j0:=(wk hu).trans (br _ _);omega}
 {
intro i hiI h8 r1 r2 hp hq hr ht;have he:(0:ℝ)<(N:ℝ):=wc.mpr hN
have h7:(i.1:ℝ)/(N:ℝ)<=((i.1+1:ℕ):ℝ)/(N:ℝ):=
 qm (by push_cast;linarith) he.le
have z:∀ r,(i.1:ℝ)/(N:ℝ)<=r->r<=((i.1+1:ℕ):ℝ)/(N:ℝ)->(m.natAbs:ℝ)*g ((i.1:ℝ)/(N:ℝ))<=(m.natAbs:ℝ)*g r/\(m.natAbs:ℝ)*g r<=(m.natAbs:ℝ)*g (((i.1+1:ℕ):ℝ)/(N:ℝ)):=fun r ha hb=>by{
constructor
. rcases eq_or_lt_of_le ha with rfl | hlt
  . exact zo
  . exact (l i hiI i hiI _ _ zo h7 ha hb hlt).le
. rcases eq_or_lt_of_le hb with rfl | hlt
  . exact zo
  . exact (l i hiI i hiI _ _ ha hb h7 zo hlt).le}
have h1:=z r1 hp hq;have h2:=z r2 hr ht
have v:∀ (x y:ℝ),(m.natAbs:ℝ)*g ((i.1:ℝ)/(N:ℝ))<=x->x<=(m.natAbs:ℝ)*g (((i.1+1:ℕ):ℝ)/(N:ℝ))->(m.natAbs:ℝ)*g ((i.1:ℝ)/(N:ℝ))<=y->y<=(m.natAbs:ℝ)*g (((i.1+1:ℕ):ℝ)/(N:ℝ))->¬ (q18 x<=δ/\δ< q18 y)/\¬ (q18 x< δ/\δ<=q18 y):=by{
intro x y j2 ja jb ji;constructor
. rintro ⟨hle,hgt⟩;set k:=round x;have h6:|x-(k:ℝ)|<=δ:=hle;have h5:δ < |y-(k:ℝ)|:=hgt.trans_le (q44 y k)
  rcases lt_or_gt_of_ne (show y-(k:ℝ)≠0 from fun h0=>by rw[h0,tv] at h5;linarith [z9 (x-(k:ℝ))]) with hneg | hpos
  . have hl:y<(k:ℝ)+(-δ):=(by rw[abs_of_neg hneg] at h5;linarith);have hg:(k:ℝ)+(-δ)<=x:=(by linarith [(d5.mp h6).1]);exact h8 (q4.mpr ⟨hiI,Or.inr ⟨k,by linarith,by linarith⟩⟩)
  . have hl:(k:ℝ)+δ< y:=(by rw[wi hpos] at h5;linarith);have hg:x<=(k:ℝ)+δ:=(by linarith [(d5.mp h6).2]);exact h8 (q4.mpr ⟨hiI,Or.inl ⟨k,by linarith,by linarith⟩⟩)
. rintro ⟨hlt,hge⟩;set k:=round x;have h6:|x-(k:ℝ)| < δ:=hlt;have h5:δ<=|y-(k:ℝ)|:=hge.trans (q44 y k)
  rcases lt_or_ge (y-(k:ℝ)) 0 with hneg | hnn
  . have hl:y<=(k:ℝ)+(-δ):=(by rw[abs_of_neg hneg] at h5;linarith);have hg:(k:ℝ)+(-δ)< x:=(by linarith [(abs_lt.mp h6).1]);exact h8 (q4.mpr ⟨hiI,Or.inr ⟨k,by linarith,by linarith⟩⟩)
  . have hl:(k:ℝ)+δ<=y:=(by rw[vz hnn] at h5;linarith);have hg:x<(k:ℝ)+δ:=(by linarith [(abs_lt.mp h6).2]);exact h8 (q4.mpr ⟨hiI,Or.inl ⟨k,by linarith,by linarith⟩⟩)}
rw[h3,h3];have h9:=v _ _ h1.1 h1.2 h2.1 h2.2;have hd:=v _ _ h2.1 h2.2 h1.1 h1.2
exact ⟨⟨fun h=>by by_contra hn;exact h9.1 ⟨h,n9.mp hn⟩,
     fun h=>by by_contra hn;exact hd.1 ⟨h,n9.mp hn⟩⟩,
    ⟨fun h=>by by_contra hn;exact h9.2 ⟨h,rd.mp hn⟩,
     fun h=>by by_contra hn;exact hd.2 ⟨h,rd.mp hn⟩⟩⟩}
lemma q9z (G:Mod8bGrid) (o:Mod8bDynCfg)
   (lam:Fin o.k->ℝ) (Dset:Finset ℕ) {dMax pMax:ℕ}
   (h3:∀ d∈Dset,0< d/\d<=dMax)
   (h7:∀ i:Fin o.k,∀ p∈o.P.pool i,p<=pMax)
   (I_sub:Finset (Fin G.N3)) (g:ℝ->ℝ) {g0 V_g:ℝ} (hp:0<=V_g)
   (h5:∀ i∈I_sub,∀ j∈I_sub,∀ r1 r2:ℝ,G.a3 i<=r1->r1<=G.b3 i->G.a3 j<=r2->r2<=G.b3 j->r1< r2->g r1< g r2)
   (hy:∀ i∈I_sub,∀ r:ℝ,G.a3 i<=r->r<=G.b3 i->g0<=g r/\g r<=g0+V_g) :
   let Lmax:=⌊o.Y^(1/5:ℝ)⌋₊;let Pcard:=∏ i:Fin o.k,(o.P.pool i).card
   ∃ BndI3:Finset (Fin G.N3),BndI3⊆I_sub/\BndI3.card<=4*(Dset.card*Lmax*(⌈((Lmax*dMax:ℕ):ℝ)*V_g⌉₊+2)+2^o.k*(Dset.card*Pcard)^2*Pcard*(⌈((dMax*pMax^o.k:ℕ):ℝ)*V_g⌉₊+2))/\∀ i3∈I_sub,i3 ∉ BndI3->∀ r:ℝ,G.a3 i3<=r->r<=G.b3 i3->(q08 o lam Dset (Int.fract (g r))<->q08 o lam Dset (Int.fract (g (G.a3 i3)))):=by
 intro Lmax Pcard;let jOf (m:ℤ) (δ:ℝ):Finset (Fin G.N3):=I_sub.filter fun i=>(∃ k:ℤ,(m.natAbs:ℝ)*g (G.a3 i)<=(k:ℝ)+δ/\(k:ℝ)+δ<=(m.natAbs:ℝ)*g (G.b3 i))\/(∃ k:ℤ,(m.natAbs:ℝ)*g (G.a3 i)<=(k:ℝ)+(-δ)/\(k:ℝ)+(-δ)<=(m.natAbs:ℝ)*g (G.b3 i));let B1:Finset (Fin G.N3):=Dset.biUnion fun d=>(q9 1 Lmax).biUnion fun l=>jOf ((l*d:ℕ):ℤ) (o.Y^(-(7/10:ℝ)))
 let B2_I (I:Finset (Fin o.k)):Finset (Fin G.N3):=if hI:I.Nonempty then
     let DZ:=q6d Dset o.P.pool I hI;let Qs:=Fintype.piFinset fun i:{j:Fin o.k // j ∉ I}=>o.P.pool i.1
     DZ.biUnion fun a=>(DZ.erase a).biUnion fun b=>Qs.biUnion fun q=>jOf (((a:ℤ)-(b:ℤ))*((∏ i:{j:Fin o.k // j ∉ I},q i:ℕ):ℤ))
         (100*qb (-lam (I.max' hI)))
   else ∅
 let BndI3:Finset (Fin G.N3):=B1∪(qa:Finset (Finset (Fin o.k))).biUnion B2_I;have he:∀ m δ,jOf m δ⊆I_sub:=fun _ _=>zp _ _
 have hn:BndI3⊆I_sub:=by{
intro i hi;rcases bp.mp hi with h1 | h2
. obtain ⟨d,_,hd⟩:=w6.mp h1;obtain ⟨l,_,hl⟩:=w6.mp hd;exact he _ _ hl
. obtain ⟨I,_,hI⟩:=w6.mp h2;dsimp only[B2_I] at hI
  split_ifs at hI with hIn
  . obtain ⟨a,_,ha⟩:=w6.mp hI;obtain ⟨b,_,hb⟩:=w6.mp ha;obtain ⟨q,_,hq⟩:=w6.mp hb;exact he _ _ hq
  . simp at hI}
 have v:∀ i:Fin o.k,1<=(o.P.pool i).card:=fun i=>by{
by_contra h0;push Not at h0;have u1:o.P.pool i=∅:=r6.mp (by omega)
have vc:=o.hV_eq i;rw[u1,fc] at vc;linarith [o.P.V_pos i]}
 have z:∀ (S:Finset (Fin o.k)),(∏ i:{j:Fin o.k // j∈S},(o.P.pool i.1).card)<=Pcard:=fun S=>by{
dsimp only[Pcard];rw[rv S (fun j=>(o.P.pool j).card)];have h1:(∏ j∈S,(o.P.pool j).card)*(∏ j∈qa \ S,(o.P.pool j).card)=∏ j:Fin o.k,(o.P.pool j).card:=(by rw[<-uo disjoint_sdiff_self_right,Finset.union_sdiff_of_subset (Finset.subset_univ S)]);have h2:1<=∏ j∈qa \ S,(o.P.pool j).card:=Finset.one_le_prod fun i _=>v i
calc (∏ j∈S,(o.P.pool j).card)=(∏ j∈S,(o.P.pool j).card)*1:=(wh _).symm
  _ <=(∏ j∈S,(o.P.pool j).card)*(∏ j∈qa \ S,(o.P.pool j).card):=ye _ h2
  _ = ∏ j:Fin o.k,(o.P.pool j).card:=h1}
 have hf:B1.card<=4*(Dset.card*Lmax*(⌈((Lmax*dMax:ℕ):ℝ)*V_g⌉₊+2)):=by{
calc B1.card<=∑ d∈Dset,∑ l∈q9 1 Lmax,(jOf ((l*d:ℕ):ℤ) (o.Y^(-(7/10:ℝ)))).card:=k6.trans (qc fun _ _=>k6)
  _ <=∑ _d∈Dset,∑ _l∈q9 1 Lmax,(4*(⌈((Lmax*dMax:ℕ):ℝ)*V_g⌉₊+2)):=by{
refine qc fun d hd=>qc fun l hl=>?_;have hm:((l*d:ℕ):ℤ)≠0:=(by have:=(qk.mp hl).1;have:=(h3 d hd).1;positivity);have hj:=(q6q G.hN3 I_sub g hp hm (o.Y^(-(7/10:ℝ))) h5 hy).1;have k0:(((l*d:ℕ):ℤ).natAbs:ℝ)<=((Lmax*dMax:ℕ):ℝ):=(by rw[Int.natAbs_natCast];exact_mod_cast mw (qk.mp hl).2 (h3 d hd).2);have h8:=Nat.ceil_mono (q7 k0 hp);exact hj.trans (ye 4 (c8 h8 2))}
  _ = _:=by{
simp only[qz,m3,show Lmax+1-1=Lmax by omega,kq];ring}}
 have hg:((qa:Finset (Finset (Fin o.k))).biUnion B2_I).card<=4*(2^o.k*(Dset.card*Pcard)^2*Pcard*(⌈((dMax*pMax^o.k:ℕ):ℝ)*V_g⌉₊+2)):=by{
calc ((qa:Finset (Finset (Fin o.k))).biUnion B2_I).card
   <= ∑ I:Finset (Fin o.k),(B2_I I).card:=k6
  _ <=∑ _I:Finset (Fin o.k),4*((Dset.card*Pcard)^2*Pcard*(⌈((dMax*pMax^o.k:ℕ):ℝ)*V_g⌉₊+2)):=by{
refine qc fun I _=>?_;dsimp only[B2_I]
split_ifs with hI
. set DZ:=q6d Dset o.P.pool I hI;set Qs:=Fintype.piFinset fun i:{j:Fin o.k // j ∉ I}=>o.P.pool i.1
  have h4:DZ.card<=Dset.card*Pcard:=by{
calc DZ.card<=(Dset ×ˢ Fintype.piFinset fun i:{j:Fin o.k // j∈I.erase (I.max' hI)}=>o.P.pool i.1).card:=dh
 _ = Dset.card*∏ i:{j:Fin o.k // j∈I.erase (I.max' hI)},(o.P.pool i.1).card:=by rw[fo,pe]
 _ <=Dset.card*Pcard:=ye _ (z _)}
  have ho:Qs.card<=Pcard:=by{
dsimp only[Qs];rw[pe]
have heq:(∏ i:{j:Fin o.k // j ∉ I},(o.P.pool i.1).card)=∏ i:{j:Fin o.k // j∈(qa \ I)},(o.P.pool i.1).card:=by
 refine p7 (fun i _=>⟨i.1,zg.mpr ⟨qe _,i.2⟩⟩)
  (fun _ _=>qe _)
  (fun _ _ _ _ h=>y3 (qt (fun x:{j:Fin o.k // j∈(qa \ I)}=>x.1) h))
  (fun i _=>⟨⟨i.1,(zg.mp i.2).2⟩,qe _,y3 rfl⟩) (fun _ _=>rfl)
rw[heq];exact z _}
  have h9:∀ a∈DZ,a<=dMax*pMax^(I.erase (I.max' hI)).card:=fun a ha=>by{
obtain ⟨⟨d,qI⟩,hdq,rfl⟩:=vl.mp ha
rcases v9.mp hdq with ⟨hd,hqI⟩
refine mw (h3 d hd).2 ?_
calc (∏ i:{j:Fin o.k // j∈I.erase (I.max' hI)},qI i)
  <= ∏ _i:{j:Fin o.k // j∈I.erase (I.max' hI)},pMax:=co fun i _=>h7 i.1 _ (bc.mp hqI i)
 _ = pMax^(I.erase (I.max' hI)).card:=by rw[zr,wj,lu]}
  have hv:∀ q∈Qs,(∏ i:{j:Fin o.k // j ∉ I},q i)<=pMax^(o.k-I.card):=fun q hq=>by{
calc (∏ i:{j:Fin o.k // j ∉ I},q i)
  <= ∏ _i:{j:Fin o.k // j ∉ I},pMax:=co fun i _=>h7 i.1 _ (bc.mp hq i)
 _ = pMax^(qa.filter fun j:Fin o.k=>j ∉ I).card:=by rw[zr,wj,Fintype.card_subtype]
 _ = pMax^(o.k-I.card):=by{
congr 1;have js:(qa.filter fun j:Fin o.k=>j ∉ I)=qa \ I:=(by ext j;simp);rw[js,ra (Finset.subset_univ _),wj,wn]}}
  have h6:(DZ.biUnion fun a=>(DZ.erase a).biUnion fun b=>Qs.biUnion fun q=>jOf (((a:ℤ)-(b:ℤ))*((∏ i:{j:Fin o.k // j ∉ I},q i:ℕ):ℤ)) (100*qb (-lam (I.max' hI)))).card<=DZ.card*DZ.card*Qs.card*(4*(⌈((dMax*pMax^o.k:ℕ):ℝ)*V_g⌉₊+2)):=by{
calc _ <=∑ a∈DZ,∑ b∈DZ.erase a,∑ q∈Qs,(jOf (((a:ℤ)-(b:ℤ))*((∏ i:{j:Fin o.k // j ∉ I},q i:ℕ):ℤ)) (100*qb (-lam (I.max' hI)))).card:=k6.trans (qc fun _ _=>k6.trans (qc fun _ _=>k6))
 _ <=∑ a∈DZ,∑ _b∈DZ.erase a,∑ _q∈Qs,(4*(⌈((dMax*pMax^o.k:ℕ):ℝ)*V_g⌉₊+2)):=by{
refine qc fun a ha=>qc fun b hb=>qc fun q hq=>?_;have ja:0< ∏ i:{j:Fin o.k // j ∉ I},q i:=vp fun i _=>(o.P.prime_mem i.1 _ (bc.mp hq i)).pos;have v3:b≠a:=(gq.mp hb).1
have hm:((a:ℤ)-(b:ℤ))*((∏ i:{j:Fin o.k // j ∉ I},q i:ℕ):ℤ)≠0:=
 gw (by omega) (by omega)
have hj:=(q6q G.hN3 I_sub g hp hm (100*qb (-lam (I.max' hI))) h5 hy).1;have hw:((a:ℤ)-(b:ℤ)).natAbs<=dMax*pMax^(I.erase (I.max' hI)).card:=(by have w0:=h9 a ha;have w1:=h9 b (yy hb);omega)
have hr:(((a:ℤ)-(b:ℤ))*((∏ i:{j:Fin o.k // j ∉ I},q i:ℕ):ℤ)).natAbs<=dMax*pMax^o.k:=by{
rw[a8,Int.natAbs_natCast];have h1:=mw hw (hv q hq)
have u2:(I.erase (I.max' hI)).card+(o.k-I.card)<=o.k:=by
 have va:I.card<=o.k:=(by simpa using p4 I);have vw:(I.erase (I.max' hI)).card<=I.card:=Finset.card_erase_le;omega
have vt:1<=pMax:=by
 obtain ⟨p0,up⟩:=fz.mp (Nat.lt_of_lt_of_le Nat.zero_lt_one (v ⟨0,o.hk⟩));exact c9 (o.P.prime_mem ⟨0,o.hk⟩ p0 up).pos (h7 ⟨0,o.hk⟩ p0 up)
calc _ <=dMax*pMax^(I.erase (I.max' hI)).card*pMax^(o.k-I.card):=h1
 _ = dMax*pMax^((I.erase (I.max' hI)).card+(o.k-I.card)):=by rw[w8,<-pow_add]
 _ <=dMax*pMax^o.k:=ye _ (gc vt u2)}
have h8:=Nat.ceil_mono (q7 (kn (α:=ℝ).mpr hr) hp);exact hj.trans (ye 4 (c8 h8 2))}
 _ <=∑ _a∈DZ,∑ _b∈DZ,∑ _q∈Qs,(4*(⌈((dMax*pMax^o.k:ℕ):ℝ)*V_g⌉₊+2)):=qc fun a _=>og (xq a DZ)
 _ = DZ.card*DZ.card*Qs.card*(4*(⌈((dMax*pMax^o.k:ℕ):ℝ)*V_g⌉₊+2)):=by simp only[qz,kq];ring}
  calc _ <=DZ.card*DZ.card*Qs.card*(4*(⌈((dMax*pMax^o.k:ℕ):ℝ)*V_g⌉₊+2)):=h6
   _ <=(Dset.card*Pcard)*(Dset.card*Pcard)*Pcard*(4*(⌈((dMax*pMax^o.k:ℕ):ℝ)*V_g⌉₊+2)):=yw _ (mw (mw h4 h4) ho)
   _ = _:=by ring
. simp}
  _ = _:=by rw[qz,wj,u9,wn,kq];ring}
 refine ⟨BndI3,hn,?_,?_⟩
 {
have vi:=br B1 ((qa:Finset (Finset (Fin o.k))).biUnion B2_I)
calc BndI3.card<=B1.card+((qa:Finset (Finset (Fin o.k))).biUnion B2_I).card:=vi
  _ <=4*(Dset.card*Lmax*(⌈((Lmax*dMax:ℕ):ℝ)*V_g⌉₊+2))+4*(2^o.k*(Dset.card*Pcard)^2*Pcard*(⌈((dMax*pMax^o.k:ℕ):ℝ)*V_g⌉₊+2)):=ss hf hg
  _ = _:=by ring}
 {
intro i3 u3 jb r uv v1;rw[q4o,q4o];have h6:G.a3 i3<=G.b3 i3:=(G.cell_bounds (⟨0,G.hN1⟩,⟨0,G.hN2⟩,i3)).2.2.2.2.2.2.2.2.2.1;have uf:i3 ∉ B1:=fun h=>jb (b7 _ h);have ug:∀ I:Finset (Fin o.k),i3 ∉ B2_I I:=fun I h=>jb (g3 _ (w6.mpr ⟨I,qe I,h⟩))
have hz:q4q Dset Lmax (o.Y^(-(7/10:ℝ))) (g r)<->q4q Dset Lmax (o.Y^(-(7/10:ℝ))) (g (G.a3 i3)):=by
  unfold q4q;refine forall₂_congr fun d hd=>forall₂_congr fun l hl=>?_;have hm:((l*d:ℕ):ℤ)≠0:=(by have:=(qk.mp hl).1;have:=(h3 d hd).1;positivity);have k2:i3 ∉ jOf ((l*d:ℕ):ℤ) (o.Y^(-(7/10:ℝ))):=fun h=>uf (w6.mpr ⟨d,hd,w6.mpr ⟨l,hl,h⟩⟩);have ht:=((q6q G.hN3 I_sub g hp hm (o.Y^(-(7/10:ℝ))) h5 hy).2 i3 u3 k2 r (G.a3 i3) uv v1 zo h6).1;simpa only [zd,n9] using ht.not
have j0:∀ (I:Finset (Fin o.k)) (hI:I.Nonempty),q2u Dset o.P.pool (fun i p=>(1:ℝ)/((p:ℝ)*o.P.V i)) lam I hI (g r)=q2u Dset o.P.pool (fun i p=>(1:ℝ)/((p:ℝ)*o.P.V i)) lam I hI (g (G.a3 i3)):=by{
intro I hI;unfold q2u;refine q6 rfl fun q hq=>?_
have hu :(∃ a∈q6d Dset o.P.pool I hI,∃ b∈q6d Dset o.P.pool I hI,a≠b/\q18 ((((a:ℤ)-(b:ℤ))*((∏ i:{j:Fin o.k // j ∉ I},q i:ℕ):ℤ):ℤ)*g r) < 100*qb (-lam (I.max' hI)))<->(∃ a∈q6d Dset o.P.pool I hI,∃ b∈q6d Dset o.P.pool I hI,a≠b/\q18 ((((a:ℤ)-(b:ℤ))*((∏ i:{j:Fin o.k // j ∉ I},q i:ℕ):ℤ):ℤ)*g (G.a3 i3)) < 100*qb (-lam (I.max' hI))):=by{
refine exists_congr fun a=>and_congr_right fun ha=>exists_congr fun b=>and_congr_right fun hb=>and_congr_right fun hab=>?_;have ja:0< ∏ i:{j:Fin o.k // j ∉ I},q i:=vp fun i _=>(o.P.prime_mem i.1 _ (bc.mp hq i)).pos
have hm:((a:ℤ)-(b:ℤ))*((∏ i:{j:Fin o.k // j ∉ I},q i:ℕ):ℤ)≠0:=
   gw (by omega) (by omega)
have k2:i3 ∉ jOf (((a:ℤ)-(b:ℤ))*((∏ i:{j:Fin o.k // j ∉ I},q i:ℕ):ℤ))
     (100*qb (-lam (I.max' hI))):=fun h=>by
   apply ug I;dsimp only[B2_I];rw[dc hI];exact w6.mpr ⟨a,ha,w6.mpr ⟨b,gq.mpr ⟨hab.symm,hb⟩,w6.mpr ⟨q,hq,h⟩⟩⟩
have ht:=((q6q G.hN3 I_sub g hp hm (100*qb (-lam (I.max' hI))) h5 hy).2 i3 u3 k2 r (G.a3 i3) uv v1 zo h6).2;exact ht}
simp only[hu]}
unfold q08;exact and_congr hz (forall₂_congr fun I hI=>by rw[j0 I hI])}
lemma qk2 (G:Mod8bGrid) (l:Mod8bDynCfg)
  (lam:Fin l.k->ℝ) {lamMin:ℝ} (Dset:Finset ℕ) (BndI3:Finset (Fin G.N3))
  (he:∀ d∈Dset,0< d)
  (h4:∀ i,0<=lam i)
  (hl:∀ i j:Fin l.k,i< j->8*lam i<=lam j)
  (h8:∀ i,((l.P.pool i).card:ℝ)<=qb (2*lam i))
  (h3:∀ i,lamMin<=lam i)
  (h9:∀ i3:Fin G.N3,i3 ∉ BndI3->∀ r:ℝ,G.a3 i3<=r->r<=G.b3 i3->(q08 l lam Dset r<->q08 l lam Dset (G.a3 i3))) :
  (((qa.filter fun i3:Fin G.N3=>i3 ∉ BndI3/\¬ q08 l lam Dset (G.a3 i3)).card:ℝ)/(G.N3:ℝ))<=2*(Dset.card:ℝ)*(⌊l.Y^(1/5:ℝ)⌋₊:ℝ)*l.Y^(-(7/10:ℝ))+(2^l.k:ℝ)*200*(Dset.card:ℝ)^2*qb (-(5/28:ℝ)*lamMin):=by
 set o:=qa.filter fun i3:Fin G.N3=>i3 ∉ BndI3/\¬ q08 l lam Dset (G.a3 i3)
 let BadSet:Set ℝ:={r∈wg (0:ℝ) 1 | ¬ q4q Dset ⌊l.Y^(1/5:ℝ)⌋₊ (l.Y^(-(7/10:ℝ))) r} ∪
  ⋃ (I:Finset (Fin l.k)) (hI:I.Nonempty),
    {r∈wg (0:ℝ) 1 | qb (-lam (I.max' hI)/4) < q2u Dset l.P.pool (fun i p=>(1:ℝ)/((p:ℝ)*l.P.V i)) lam I hI r}
 have hm:(⋃ i3∈o,go (G.a3 i3) (G.b3 i3))⊆BadSet:=by{
intro r hr;obtain ⟨i3,ho,ha⟩:=s8.mp hr
rcases (q4.mp ho).2 with ⟨hnb,hng⟩
have hb:=(G.cell_bounds (⟨0,G.hN1⟩,⟨0,G.hN2⟩,i3)).2.2.2.2.2.2.2.2;have hd:r∈wg (0:ℝ) 1:=⟨hb.1.trans ha.1,ha.2.le.trans hb.2.2.1⟩;have h6:¬ q08 l lam Dset r:=fun hg=>hng ((h9 i3 hnb r ha.1 ha.2.le).mp hg);unfold q08 at h6;rw[not_and_or] at h6
rcases h6 with h1 | h2
. exact Or.inl ⟨hd,h1⟩
. push Not at h2;obtain ⟨I,hI,hj⟩:=h2;exact Or.inr (s8.mpr ⟨I,hI,hd,hj⟩)}
 have hf:(o:Set (Fin G.N3)).PairwiseDisjoint fun i3=>go (G.a3 i3) (G.b3 i3):=by{
intro i _ j _ hp;rw[Function.onFun,mh];intro r h1 h2;have v:(0:ℝ)<(G.N3:ℝ):=wc.mpr G.hN3
rcases lt_or_gt_of_ne (Fin.val_ne_of_ne hp) with hlt | hj
. have : G.b3 i<=G.a3 j:=qm (by exact_mod_cast fh hlt) v.le
  linarith [h1.2,h2.1]
. have : G.b3 j<=G.a3 i:=qm (by exact_mod_cast fh hj) v.le
  linarith [h2.2,h1.1]}
 have h7:z0 (⋃ i3∈o,go (G.a3 i3) (G.b3 i3))=y5 ((o.card:ℝ)/(G.N3:ℝ)):=by{
rw[MeasureTheory.measure_biUnion_finset hf (fun _ _=>measurableSet_Ico)]
have hi:∀ i3∈o,z0 (go (G.a3 i3) (G.b3 i3))=y5 (1/(G.N3:ℝ)):=fun i3 _=>by
  rw[Real.volume_Ico,(G.cell_bounds (⟨0,G.hN1⟩,⟨0,G.hN2⟩,i3)).2.2.2.2.2.2.2.2.2.2.2]
rw[q6 rfl hi,qz,w4,<-r9,← rh (qf _),pw]}
 have z:y5 ((o.card:ℝ)/(G.N3:ℝ))<=z0 BadSet:=h7 ▸ kh hm
 have h0:=qf7 Dset l.P.pool
  (fun i p=>(1:ℝ)/((p:ℝ)*l.P.V i)) lam he
  (fun i q hq=>(l.P.prime_mem i q hq).pos)
  (fun i q hq=>by have:=(l.P.prime_mem i q hq).pos;have:=l.P.V_pos i;positivity)
  (fun i=>by
    have hn:=l.P.V_pos i
    have heq:(∑ q∈l.P.pool i,(1:ℝ)/((q:ℝ)*l.P.V i))=(1/l.P.V i)*∑ q∈l.P.pool i,(1:ℝ)/(q:ℝ):=by{
rw[qd];refine q6 rfl fun q _=>by ring}
    rw[heq,<-l.hV_eq i,pl hn.ne'])
  h4 hl h8 ⌊l.Y^(1/5:ℝ)⌋₊ (δ1:=l.Y^(-(7/10:ℝ))) (by have:=l.Y_pos;positivity) h3
 have h5:y5 ((o.card:ℝ)/(G.N3:ℝ))<=y5 _:=z.trans h0;exact (ENNReal.ofReal_le_ofReal_iff (by have:=l.Y_pos;positivity)).mp h5
private lemma qir (i:Mod8bDynCfg) (lam:Fin i.k->ℝ)
  {sup_f:ℝ} (z:0<=sup_f) (h5:∀ v∈i.physGoodV,‖i.cV v‖<=sup_f) :
  ‖q2c (fun _ : i.PhysState=>i.κ_J) i.fD
    (q0k (fun _ : i.PhysState=>i.κ_J) i.TD i.fD) -
   q2c (fun _ : i.PhysState=>i.κ_J) i.fD
    (q0k (fun _ : i.PhysState=>i.κ_J) (q5q i lam) i.fD)‖<=
  2*sup_f^2*∑ s:i.PhysState,if s.1.1∈i.physGoodV/\¬ q10 i lam s then ∑ t:i.PhysState,if t.1.1∈i.physGoodV then i.κ_J^2*‖i.TD s t‖ else 0
   else 0:=by
 have h0:=i.κ_J_pos;rw[q5q,qje];let Gf:i.PhysState->ℂ:=fun s=>if q10 i lam s then i.fD s else 0;let Bf:i.PhysState->ℂ:=fun s=>if q10 i lam s then 0 else i.fD s
 have l:∀ s:i.PhysState,‖i.fD s‖<=if s.1.1∈i.physGoodV then sup_f else 0:=fun s=>by{
unfold Mod8bDynCfg.fD Mod8bDynCfg.cV
by_cases hg:s.1.1∈i.physGoodV
. rw[v8 hg];exact h5 s.1.1 hg
. rw[qu hg,qu (fun h=>hg h.1),gr]}
 have h6:‖q2c (fun _=>i.κ_J) Bf (q0k (fun _=>i.κ_J) i.TD i.fD)‖<=sup_f^2*∑ s:i.PhysState,if s.1.1∈i.physGoodV/\¬ q10 i lam s then ∑ t:i.PhysState,if t.1.1∈i.physGoodV then i.κ_J^2*‖i.TD s t‖ else 0 else 0:=by{
unfold q2c q0k;simp_rw[qd]
calc ‖∑ s:i.PhysState,∑ t:i.PhysState,_‖
  <= ∑ s:i.PhysState,∑ t:i.PhysState,‖(i.κ_J:ℂ)*starRingEnd ℂ (Bf s)*(i.TD s t*i.fD t*(i.κ_J:ℂ))‖:=(zh _ _).trans (qc fun _ _=>zh _ _)
 _ <=∑ s:i.PhysState,if s.1.1∈i.physGoodV/\¬ q10 i lam s then ∑ t:i.PhysState,if t.1.1∈i.physGoodV then sup_f^2*(i.κ_J^2*‖i.TD s t‖) else 0 else 0:=by{
refine qc fun s _=>?_
by_cases hs:s.1.1∈i.physGoodV/\¬ q10 i lam s
. rw[v8 hs];refine qc fun t _=>?_
  by_cases ht:t.1.1∈i.physGoodV
  {
rw[v8 ht]
simp only[vn,ve,vb,wi h0,kc];have h1:‖Bf s‖<=sup_f:=(by dsimp only[Bf];rw[qu hs.2];simpa[hs.1] using l s);have h2:‖i.fD t‖<=sup_f:=(by simpa[ht] using l t);have h8:‖Bf s‖*‖i.fD t‖<=sup_f^2:=(by rw[sq];exact ql h1 h2 (v7 _) z)
calc i.κ_J*‖Bf s‖*(‖i.TD s t‖*‖i.fD t‖*i.κ_J)
  = (‖Bf s‖*‖i.fD t‖)*(i.κ_J^2*‖i.TD s t‖):=by ring
 _ <=sup_f^2*(i.κ_J^2*‖i.TD s t‖):=q7 h8 (by positivity)}
  . rw[qu ht];have ha:i.fD t=0:=(by have o:=l t;rw[qu ht] at o;exact norm_le_zero_iff.mp o);simp[ha]
. rw[qu hs]
  have h9:Bf s=0:=by{
dsimp only[Bf];by_cases hg:q10 i lam s
. rw[v8 hg]
. rw[qu hg];have hb:s.1.1 ∉ i.physGoodV:=fun h=>hs ⟨h,hg⟩;have o:=l s;rw[qu hb] at o;exact norm_le_zero_iff.mp o}
  simp[h9]}
 _ = _:=by{
symm;refine q6 rfl fun s _=>?_
by_cases hs:s.1.1∈i.physGoodV/\¬ q10 i lam s
. rw[v8 hs,v8 hs,qd];refine q6 rfl fun t _=>?_
  by_cases ht:t.1.1∈i.physGoodV <;> simp[ht]
. simp[hs]}}
 have h7:‖q2c (fun _=>i.κ_J) Gf (q0k (fun _=>i.κ_J) i.TD Bf)‖<=sup_f^2*∑ s:i.PhysState,if s.1.1∈i.physGoodV/\¬ q10 i lam s then ∑ t:i.PhysState,if t.1.1∈i.physGoodV then i.κ_J^2*‖i.TD s t‖ else 0 else 0:=by{
have hd:q2c (fun _=>i.κ_J) Gf (q0k (fun _=>i.κ_J) i.TD Bf)=starRingEnd ℂ (q2c (fun _=>i.κ_J) Bf (q0k (fun _=>i.κ_J) i.TD Gf)):=(by rw[qp4,qbq,i.TD_selfAdj]);rw[hd,kc];unfold q2c q0k;simp_rw[qd]
calc ‖∑ s:i.PhysState,∑ t:i.PhysState,_‖
  <= ∑ s:i.PhysState,∑ t:i.PhysState,‖(i.κ_J:ℂ)*starRingEnd ℂ (Bf s)*(i.TD s t*Gf t*(i.κ_J:ℂ))‖:=(zh _ _).trans (qc fun _ _=>zh _ _)
 _ <=∑ s:i.PhysState,if s.1.1∈i.physGoodV/\¬ q10 i lam s then ∑ t:i.PhysState,if t.1.1∈i.physGoodV then sup_f^2*(i.κ_J^2*‖i.TD s t‖) else 0 else 0:=by{
refine qc fun s _=>?_
by_cases hs:s.1.1∈i.physGoodV/\¬ q10 i lam s
. rw[v8 hs];refine qc fun t _=>?_
  by_cases ht:t.1.1∈i.physGoodV
  {
rw[v8 ht]
simp only[vn,ve,vb,wi h0,kc];have h1:‖Bf s‖<=sup_f:=(by dsimp only[Bf];rw[qu hs.2];simpa[hs.1] using l s)
have h2:‖Gf t‖<=sup_f:=by
 dsimp only[Gf];split_ifs
 . simpa[ht] using l t
 . rw[gr];exact z
have h8:‖Bf s‖*‖Gf t‖<=sup_f^2:=by rw[sq];exact ql h1 h2 (v7 _) z
calc i.κ_J*‖Bf s‖*(‖i.TD s t‖*‖Gf t‖*i.κ_J)
  = (‖Bf s‖*‖Gf t‖)*(i.κ_J^2*‖i.TD s t‖):=by ring
 _ <=sup_f^2*(i.κ_J^2*‖i.TD s t‖):=q7 h8 (by positivity)}
  {
rw[qu ht]
have ha:Gf t=0:=by
 dsimp only[Gf];split_ifs
 . have o:=l t;rw[qu ht] at o;exact norm_le_zero_iff.mp o
 . rfl
simp[ha]}
. rw[qu hs]
  have h9:Bf s=0:=by{
dsimp only[Bf];by_cases hg:q10 i lam s
. rw[v8 hg]
. rw[qu hg];have hb:s.1.1 ∉ i.physGoodV:=fun h=>hs ⟨h,hg⟩;have o:=l s;rw[qu hb] at o;exact norm_le_zero_iff.mp o}
  simp[h9]}
 _ = _:=by{
symm;refine q6 rfl fun s _=>?_
by_cases hs:s.1.1∈i.physGoodV/\¬ q10 i lam s
. rw[v8 hs,v8 hs,qd];refine q6 rfl fun t _=>?_
  by_cases ht:t.1.1∈i.physGoodV <;> simp[ht]
. simp[hs]}}
 exact (k9 _ _).trans (by linarith [h6,h7])
private def q9p (cfg:Mod8bDynCfg)
  (S_sh:(i:Fin cfg.k)->{ S:Finset ℕ // S∈(cfg.P.pool i).powersetCard cfg.J_aux })
  (tb ta:(i:Fin cfg.k)->q01 cfg.P i):Prop:=
 (∀ i:Fin cfg.k,(tb i).1 ∉ (S_sh i).1/\(ta i).1 ∉ (S_sh i).1/\(ta i).1≠(tb i).1)/\
 cfg.D<=((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℝ)/\
 ((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℝ)<2*cfg.D/\
 jv cfg.j (∏ i:Fin cfg.k,(ta i).1)≠0/\
 jv cfg.j (∏ i:Fin cfg.k,(tb i).1)≠0
private lemma qht (G:Mod8bGrid) (i:Mod8bDynCfg) (x_ag:ℝ)
  (lam:Fin i.k->ℝ) (o:i.PhysPrimeTuple) (a b d:ℕ) (Ps:Finset ℕ)
  (BndI3:Finset (Fin G.N3)) (Δ w1:ℤ) (C c h1 h3 Smax:ℝ)
  (h7:0< x_ag) (k1:0< C) (hg:0<=h3) (hl:0<=Smax)
  (h2:∀ p∈Ps,vm p) (hj:∀ p∈Ps,p.Coprime i.h)
  (h9:(∏ p∈Ps,p)=a*b*d)
  (k2:((∏ p∈Ps,p:ℕ):ℝ)<=Smax)
  (he:(q1j (∏ p∈Ps,p):ℝ)<=Smax^3)
  (hm:∀ i3:Fin G.N3,i3 ∉ BndI3->∀ r:ℝ,G.a3 i3<=r->r<=G.b3 i3->(q08 i lam (q0q o) r<->q08 i lam (q0q o) (G.a3 i3)))
  (u1:Int.gcd w1 ((d:ℤ)*Δ)=1)
  (ja:∀ (goodG:Finset (MatResidue (∏ p∈Ps,p) i.h)) (P_phys:i.PhysBaseV->Prop) [DecidablePred P_phys] (P_cell:G.Cell->Prop) [DecidablePred P_cell] (BndCells:Finset G.Cell),(∀ v∈i.physGoodV,G.cellOf i v ∉ BndCells->(P_phys v<->P_cell (G.cellOf i v)))->
    |(((i.physGoodV.filter fun v=>
      (∃ G0∈goodG,q2p (∏ p∈Ps,p) i.h G0 v.vec.1.natAbs v.vec.2.natAbs)/\P_phys v).card:ℝ)/
      (i.A_box*i.B_box)) -
     ∑ Q:G.Cell,if P_cell Q then G.vol*q0d i.h*(6/v4^2)*((goodG.card:ℝ)/(q1j (∏ p∈Ps,p):ℝ)) else 0|<=
     30*((BndCells.card:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ))*((goodG.card:ℝ)/(q1j (∏ p∈Ps,p):ℝ))+
     8*C*((G.N1*G.N2*G.N3:ℕ):ℝ)*(goodG.card:ℝ)*(((∏ p∈Ps,p:ℕ):ℝ)^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10))/(q1j (∏ p∈Ps,p):ℝ))) :
  let P_cell_w:G.Cell->Prop:=fun Q=>¬ q08 i lam (q0q o) (G.a3 Q.2.2)/\(0:ℝ)<=(w1:ℝ)+G.a3 Q.2.2*((d:ℤ)*Δ:ℝ)/\(w1:ℝ)+G.a3 Q.2.2*((d:ℤ)*Δ:ℝ)<=17;let BndCells_w:Finset G.Cell:=qa.filter fun Q:G.Cell=>Q.2.2∈BndI3/\(0:ℝ)<=(w1:ℝ)+G.a3 Q.2.2*((d:ℤ)*Δ:ℝ)/\(w1:ℝ)+G.a3 Q.2.2*((d:ℤ)*Δ:ℝ)<=17
  (((i.physGoodV.filter fun v=>¬ q08 i lam (q0q o) ((q0f i.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)/(v.vec.1.natAbs:ℝ))/\(0:ℝ)<=(w1:ℝ)+G.a3 (G.cellOf i v).2.2*((d:ℤ)*Δ:ℝ)/\(w1:ℝ)+G.a3 (G.cellOf i v).2.2*((d:ℤ)*Δ:ℝ)<=17/\((b*d:ℕ):ℤ) ∣ v.vec.1/\((a*d:ℕ):ℤ) ∣ (q1o i.h v.vec.1.natAbs v.vec.2.natAbs (w1,(d:ℤ)*Δ)).1).card:ℝ)/(i.A_box*i.B_box))<=
  (∑ Q:G.Cell,if P_cell_w Q then G.vol else 0)*(∏ p∈Ps,(1:ℝ)/((p:ℝ)+1))+
  30*((BndCells_w.card:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ))*(∏ p∈Ps,(1:ℝ)/((p:ℝ)+1))+
  8*C*((G.N1*G.N2*G.N3:ℕ):ℝ)*Smax^3*(Smax^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10))):=by
 intro P_cell_w BndCells_w;set S:=∏ p∈Ps,p;have js:0< S:=vp fun p hp=>(h2 p hp).pos
 have:NeZero S:=⟨js.ne'⟩
 have ht:0< i.A_box*i.B_box:=b9 i.A_box_pos i.B_box_pos;have ji:(1:ℝ)<=(q1j S:ℝ):=by exact_mod_cast (qc6 S)
 have hu:q0d i.h*(6/v4^2)<=1:=by{
have h6:q0d i.h<=1:=q6i i.h
have vt:(6:ℝ)/v4^2<=1:=by
  have hr:(3:ℝ)< v4:=Real.pi_gt_three;rw[gm (by positivity)];nlinarith
exact ff h6 (by positivity) vt}
 let W (p:ℕ):Finset (ℤ × ℤ):=(if p ∣ b*d then {(1,0)} else ∅)∪(if p ∣ a*d then {(w1,(d:ℤ)*Δ)} else ∅)
 have kd:∀ p∈Ps,(W p).Nonempty:=fun p hp=>by{
have vs:p ∣ a*b*d:=h9 ▸ vr _ hp;have jb:=h2 p hp
rcases jb.dvd_mul.mp vs with hab | hdd
. rcases jb.dvd_mul.mp hab with ha | hb
  . exact ⟨(w1,(d:ℤ)*Δ),g3 _ (by rw[v8 (fr ha d)];simp)⟩
  . exact ⟨(1,0),b7 _ (by rw[v8 (fr hb d)];simp)⟩
. exact ⟨(1,0),b7 _ (by rw[v8 (yb hdd b)];simp)⟩}
 have hy:∀ p∈Ps,∀ w∈W p,q7u p w:=fun p hp w hw=>by{
have jb:=h2 p hp
have:NeZero p:=⟨jb.ne_zero⟩
have k0:∀ z:ℤ × ℤ,Int.gcd z.1 z.2=1->q7u p z:=fun z hzg=>by{
unfold q7u;by_contra h0;push Not at h0;have h6:(p:ℤ) ∣ z.1:=(ze z.1 p).mp h0.1;have hq:(p:ℤ) ∣ z.2:=(ze z.2 p).mp h0.2
have hr:p ∣ Int.gcd z.1 z.2:=bo (yz.mp (f7.mpr h6))
 (yz.mp (f7.mpr hq))
rw[hzg] at hr;exact jb.not_dvd_one hr}
rcases bp.mp hw with hL | hR
. split_ifs at hL with hbd
  . rw[zl.mp hL];exact k0 (1,0) (by decide)
  . simp at hL
. split_ifs at hR with had
  . rw[zl.mp hR];exact k0 (w1,(d:ℤ)*Δ) u1
  . simp at hR}
 let goodG:Finset (MatResidue S i.h):=qa.filter fun G0=>∀ p (hp:p∈Ps),∀ w∈W p,(q1t (vr _ hp) G0).u0*(w.1:ZMod p)+(q1t (vr _ hp) G0).c0*(w.2:ZMod p)=0
 have l:((goodG.card:ℝ)/(q1j S:ℝ))<=∏ p∈Ps,(1:ℝ)/((p:ℝ)+1):=by{
have heq:=qeq Ps h2 hj W kd hy;change ((goodG.card:ℝ)/(q1j S:ℝ))=_ at heq;rw[heq];refine q1q Ps _ _ (fun p _=>by split_ifs <;> positivity) (fun p _=>?_)
split_ifs
. exact zo
. positivity}
 have hd:(goodG.card:ℝ)<=Smax^3:=by{
have h6:(goodG.card:ℝ)/(q1j S:ℝ)<=1:=l.trans
  (qet Ps _ (fun _ _=>by positivity) (fun p _=>by
   rw[gm (by positivity)];linarith [qf (α:=ℝ) p]))
have hq:(goodG.card:ℝ)<=(q1j S:ℝ):=(gm (wc.mpr (qc6 S))).mp h6;exact hq.trans he}
 let P_phys (v:i.PhysBaseV):Prop:=¬ q08 i lam (q0q o) ((q0f i.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)/(v.vec.1.natAbs:ℝ))/\(0:ℝ)<=(w1:ℝ)+G.a3 (G.cellOf i v).2.2*((d:ℤ)*Δ:ℝ)/\(w1:ℝ)+G.a3 (G.cellOf i v).2.2*((d:ℤ)*Δ:ℝ)<=17
 have hf :(i.physGoodV.filter fun v=>P_phys v/\((b*d:ℕ):ℤ) ∣ v.vec.1/\((a*d:ℕ):ℤ) ∣ (q1o i.h v.vec.1.natAbs v.vec.2.natAbs (w1,(d:ℤ)*Δ)).1) ⊆
    (i.physGoodV.filter fun v=>(∃ G0∈goodG,q2p S i.h G0 v.vec.1.natAbs v.vec.2.natAbs)/\P_phys v):=by
  intro v hv
  rcases q4.mp hv with ⟨hvg,hP,hbd_dvd,had_dvd⟩
  refine q4.mpr ⟨hvg,⟨?_,hP⟩⟩;set u:=v.vec.1.natAbs;set y:=v.vec.2.natAbs;have vu:=v.vec_pos;have h4:0< u:=by omega
  have j1:u.Coprime y:=(q4.mp hvg).2.1;have j2:=q6m (h:=i.h) h4 j1
  let G0:MatResidue S i.h:=⟨(u:ZMod S),(q0f i.h u y:ZMod S),(y:ZMod S),(q3v i.h u y:ZMod S),by
     have hz:=qt (Nat.cast:ℕ->ZMod S) j2;push_cast at hz;linear_combination hz⟩
  have j0:q2p S i.h G0 u y:=⟨rfl,rfl,rfl,rfl⟩;refine ⟨G0,q4.mpr ⟨qe _,fun p hp w hw=>?_⟩,j0⟩;rw[<-qas (vr _ hp) j0 w]
  rcases bp.mp hw with hL | hR
  {
split_ifs at hL with hpb
. rw[zl.mp hL];have va:(q1o i.h u y (1,0)).1=v.vec.1:=(by unfold q1o;simp only[wh,zk,dk];exact g8 vu.1.le);rw[va];exact (yz.mpr hpb).trans hbd_dvd
. simp at hL}
  {
split_ifs at hR with hpa
. rw[zl.mp hR];exact (yz.mpr hpa).trans had_dvd
. simp at hR}
 have hn:∀ v∈i.physGoodV,G.cellOf i v ∉ BndCells_w->(P_phys v<->P_cell_w (G.cellOf i v)):=by{
intro v _ vi
by_cases hi:(0:ℝ)<=(w1:ℝ)+G.a3 (G.cellOf i v).2.2*((d:ℤ)*Δ:ℝ)/\(w1:ℝ)+G.a3 (G.cellOf i v).2.2*((d:ℤ)*Δ:ℝ)<=17
. have v1:(G.cellOf i v).2.2 ∉ BndI3:=fun h=>vi (q4.mpr ⟨qe _,h,hi.1,hi.2⟩)
  have jt:=(G.inCell_cellOf i v).2.2;have h4:(0:ℝ)<(v.vec.1.natAbs:ℝ):=wc.mpr (by have:=v.vec_pos.1;omega)
  have uv:=hm (G.cellOf i v).2.2 v1 _ ((wd h4).mpr jt.1) ((vy h4).mpr jt.2);dsimp only[P_phys,P_cell_w];exact and_congr (not_congr uv) Iff.rfl
. dsimp only[P_phys,P_cell_w];exact ⟨fun h=>cy h.2 hi,fun h=>cy h.2 hi⟩}
 have vc:=ja goodG P_phys P_cell_w BndCells_w hn
 have u3:(((i.physGoodV.filter fun v=>¬ q08 i lam (q0q o) ((q0f i.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)/(v.vec.1.natAbs:ℝ))/\(0:ℝ)<=(w1:ℝ)+G.a3 (G.cellOf i v).2.2*((d:ℤ)*Δ:ℝ)/\(w1:ℝ)+G.a3 (G.cellOf i v).2.2*((d:ℤ)*Δ:ℝ)<=17/\((b*d:ℕ):ℤ) ∣ v.vec.1/\((a*d:ℕ):ℤ) ∣ (q1o i.h v.vec.1.natAbs v.vec.2.natAbs (w1,(d:ℤ)*Δ)).1).card:ℝ)/(i.A_box*i.B_box))<=(((i.physGoodV.filter fun v=>(∃ G0∈goodG,q2p S i.h G0 v.vec.1.natAbs v.vec.2.natAbs)/\P_phys v).card:ℝ)/(i.A_box*i.B_box)):=by{
refine qm ?_ ht.le
exact_mod_cast (wk fun v hv=>by
  rcases q4.mp hv with ⟨hvg,h6,hq,hr,h4',h5'⟩
  exact hf (q4.mpr ⟨hvg,⟨h6,by simpa[rc] using hq,by simpa[rc] using hr⟩,h4',h5'⟩))}
 have v3:=(abs_sub_le_iff.mp vc).1
 have uf :(∑ Q:G.Cell,if P_cell_w Q then G.vol*q0d i.h*(6/v4^2)*((goodG.card:ℝ)/(q1j S:ℝ)) else 0)<=(∑ Q:G.Cell,if P_cell_w Q then G.vol else 0)*(∏ p∈Ps,(1:ℝ)/((p:ℝ)+1)):=by{
rw[vj];refine qc fun Q _=>?_
split_ifs
. have h8:0<=G.vol:=(by unfold Mod8bGrid.vol;positivity);have h6:G.vol*q0d i.h*(6/v4^2)<=G.vol:=(by rw[w8];exact (q5 hu h8).trans_eq (wh _));exact ql h6 l (yx (qf _) (qf _)) h8
. rw[zn]}
 have ug :30*((BndCells_w.card:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ))*((goodG.card:ℝ)/(q1j S:ℝ))<=30*((BndCells_w.card:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ))*(∏ p∈Ps,(1:ℝ)/((p:ℝ)+1)):=
  q5 l (qs (by norm_num) (yx (qf _) (qf _)))
 have up :8*C*((G.N1*G.N2*G.N3:ℕ):ℝ)*(goodG.card:ℝ)*((S:ℝ)^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10))/(q1j S:ℝ))<=8*C*((G.N1*G.N2*G.N3:ℕ):ℝ)*Smax^3*(Smax^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10))):=by{
have u2:(S:ℝ)^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10))/(q1j S:ℝ)<=Smax^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10)):=by
  refine zb (q7 (qp (qf _) k2 2) (vg h7.le _)) ?_;exact div_le_self (qs (qs (z4 _) hg) (vg h7.le _)) ji
have h5:0<=8*C*((G.N1*G.N2*G.N3:ℕ):ℝ):=
  qs (qs (by norm_num) k1.le) (qf _)
have ho:0<=(S:ℝ)^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10))/(q1j S:ℝ):=by
  exact fk (qs (z4 _) (vg h7.le _))
   (yx (qs (qs (z4 _) hg) (vg h7.le _)) (qf _))
exact ql (q5 hd h5) u2 ho
  (qs h5 (gj hl 3))}
 linarith
private lemma qhu (G:Mod8bGrid) (W1prim:Finset ℤ)
   (P_i3:Fin G.N3->Prop) [DecidablePred P_i3] (BndI3:Finset (Fin G.N3))
   (step BadMeas:ℝ) (BndMax:ℕ)
   (v:BndI3.card<=BndMax)
   (h3:(((qa.filter fun i3:Fin G.N3=>i3 ∉ BndI3/\P_i3 i3).card:ℝ)/(G.N3:ℝ))<=BadMeas) :
   (∑ w1∈W1prim,∑ Q:G.Cell,if P_i3 Q.2.2/\(0:ℝ)<=(w1:ℝ)+G.a3 Q.2.2*step/\(w1:ℝ)+G.a3 Q.2.2*step<=17 then G.vol else 0)<=270*(BadMeas+((BndMax:ℝ)/(G.N3:ℝ)))/\
   (∑ w1∈W1prim,30*((((qa.filter fun Q:G.Cell=>Q.2.2∈BndI3/\(0:ℝ)<=(w1:ℝ)+G.a3 Q.2.2*step/\(w1:ℝ)+G.a3 Q.2.2*step<=17).card:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ))))<=540*((BndMax:ℝ)/(G.N3:ℝ)):=by
 have hN1:(G.N1:ℝ)≠0:=ds.mpr (by have:=G.hN1;omega)
 have hN2:(G.N2:ℝ)≠0:=ds.mpr (by have:=G.hN2;omega)
 have i:(0:ℝ)<(G.N3:ℝ):=wc.mpr G.hN3
 have o:∀ Q:G.Cell,((W1prim.filter fun w1:ℤ=>(0:ℝ)<=(w1:ℝ)+G.a3 Q.2.2*step/\(w1:ℝ)+G.a3 Q.2.2*step<=17).card:ℝ)<=18:=fun Q=>by{
set α:ℝ:=G.a3 Q.2.2*step;let lo:ℤ:=⌊-α⌋;let hi:ℤ:=lo+17
have hf:(W1prim.filter fun w1:ℤ=>(0:ℝ)<=(w1:ℝ)+α/\(w1:ℝ)+α<=17)⊆q9 lo hi:=fun w1 hw1=>by
 rcases (q4.mp hw1).2 with ⟨hlo,hhi⟩
 have h5:(lo:ℝ)<= -α:=t6 (-α);have ho : -α<(lo:ℝ)+1:=mr (-α);have hd:lo<=w1:=by exact_mod_cast (show (lo:ℝ)<=(w1:ℝ) by linarith)
 have hn:w1< lo+18:=by exact_mod_cast (show (w1:ℝ)<((lo+18:ℤ):ℝ) by push_cast;linarith)
 exact qk.mpr ⟨hd,by omega⟩
have h8:(q9 lo hi).card<=18:=(by rw[xw];dsimp only[hi];omega);exact_mod_cast (wk hf).trans h8}
 constructor
 {
rw[qo]
have h2:∀ Q:G.Cell,(∑ w1∈W1prim,if P_i3 Q.2.2/\(0:ℝ)<=(w1:ℝ)+G.a3 Q.2.2*step/\(w1:ℝ)+G.a3 Q.2.2*step<=17 then G.vol else 0)<=if P_i3 Q.2.2 then 18*G.vol else 0:=fun Q=>by{
by_cases hp:P_i3 Q.2.2
. rw[v8 hp]
  have heq:(∑ w1∈W1prim,if P_i3 Q.2.2/\(0:ℝ)<=(w1:ℝ)+G.a3 Q.2.2*step/\(w1:ℝ)+G.a3 Q.2.2*step<=17 then G.vol else 0)=((W1prim.filter fun w1:ℤ=>(0:ℝ)<=(w1:ℝ)+G.a3 Q.2.2*step/\(w1:ℝ)+G.a3 Q.2.2*step<=17).card:ℝ)*G.vol:=by
   rw[<-wb,qz,w4];refine qt (fun S:Finset ℤ=>(S.card:ℝ)*G.vol) (Finset.ext fun w1=>?_);rw[q4,q4];exact ⟨fun h=>⟨h.1,h.2.2⟩,fun h=>⟨h.1,hp,h.2⟩⟩
  rw[heq];exact q7 (o Q) (by unfold Mod8bGrid.vol;positivity)
. rw[qu hp];exact (qx fun w1 _=>by rw[qu (fun h=>hp h.1)]).le}
refine (qc fun Q _=>h2 Q).trans ?_
have l:(∑ Q:G.Cell,if P_i3 Q.2.2 then 18*G.vol else 0)=270*(((qa.filter fun i3:Fin G.N3=>P_i3 i3).card:ℝ)/(G.N3:ℝ)):=by
 have h5:(∑ Q:G.Cell,if P_i3 Q.2.2 then 18*G.vol else 0)=∑ _i1:Fin G.N1,∑ _i2:Fin G.N2,∑ i3:Fin G.N3,if P_i3 i3 then 18*G.vol else 0:=(by rw[yq];refine q6 rfl fun _ _=>yq _);rw[h5,qz,wj,wn,w4,qz,wj,wn,w4,← wb,qz,w4];unfold Mod8bGrid.vol;push_cast;field_simp [hN1,hN2,i.ne'];ring
rw[l];refine q5 ?_ (by norm_num)
have h6:(qa.filter fun i3:Fin G.N3=>P_i3 i3).card<=(qa.filter fun i3:Fin G.N3=>i3 ∉ BndI3/\P_i3 i3).card+BndI3.card:=by
 refine (wk fun i3 hi3=>?_).trans (br _ _)
 by_cases hb:i3∈BndI3
 . exact g3 _ hb
 . exact b7 _ (q4.mpr ⟨qe _,hb,(q4.mp hi3).2⟩)
have h4:(((qa.filter fun i3:Fin G.N3=>P_i3 i3).card:ℝ)/(G.N3:ℝ))<=(((qa.filter fun i3:Fin G.N3=>i3 ∉ BndI3/\P_i3 i3).card:ℝ)/(G.N3:ℝ))+((BndI3.card:ℝ)/(G.N3:ℝ)):=by
 rw[<-add_div];exact qm (by exact_mod_cast h6) i.le
exact h4.trans (zb h3 (qm (by exact_mod_cast v) i.le))}
 {
have h0:(∑ w1∈W1prim,((qa.filter fun Q:G.Cell=>Q.2.2∈BndI3/\(0:ℝ)<=(w1:ℝ)+G.a3 Q.2.2*step/\(w1:ℝ)+G.a3 Q.2.2*step<=17).card:ℝ))<=18*((G.N1*G.N2:ℕ):ℝ)*(BndMax:ℝ):=by{
have he:(∑ w1∈W1prim,((qa.filter fun Q:G.Cell=>Q.2.2∈BndI3/\(0:ℝ)<=(w1:ℝ)+G.a3 Q.2.2*step/\(w1:ℝ)+G.a3 Q.2.2*step<=17).card:ℝ))=∑ Q:G.Cell,if Q.2.2∈BndI3 then ((W1prim.filter fun w1:ℤ=>(0:ℝ)<=(w1:ℝ)+G.a3 Q.2.2*step/\(w1:ℝ)+G.a3 Q.2.2*step<=17).card:ℝ) else 0:=by{
have h9:∀ w1∈W1prim,((qa.filter fun Q:G.Cell=>Q.2.2∈BndI3/\(0:ℝ)<=(w1:ℝ)+G.a3 Q.2.2*step/\(w1:ℝ)+G.a3 Q.2.2*step<=17).card:ℝ)=∑ Q:G.Cell,if Q.2.2∈BndI3/\(0:ℝ)<=(w1:ℝ)+G.a3 Q.2.2*step/\(w1:ℝ)+G.a3 Q.2.2*step<=17 then (1:ℝ) else 0:=
 fun w1 _=>by rw[<-wb,qz,w4,wh]
rw[q6 rfl h9,qo];refine q6 rfl fun Q _=>?_
by_cases hb:Q.2.2∈BndI3
. rw[v8 hb,<-wb,qz,w4,wh];refine qt (fun S:Finset ℤ=>(S.card:ℝ)) (Finset.ext fun w1=>?_);rw[q4,q4];exact ⟨fun h=>⟨h.1,h.2.2⟩,fun h=>⟨h.1,hb,h.2⟩⟩
. rw[qu hb];exact qx fun w1 _=>by rw[qu (fun h=>hb h.1)]}
rw[he]
refine (qc (g:=fun Q:G.Cell=>if Q.2.2∈BndI3 then (18:ℝ) else 0) fun Q _=>by
  by_cases hb:Q.2.2∈BndI3
  . rw[v8 hb,v8 hb];exact o Q
  . rw[qu hb,qu hb]).trans ?_
have ha:(∑ Q:G.Cell,if Q.2.2∈BndI3 then (18:ℝ) else 0)=∑ _i1:Fin G.N1,∑ _i2:Fin G.N2,∑ i3:Fin G.N3,if i3∈BndI3 then (18:ℝ) else 0:=(by rw[yq];refine q6 rfl fun _ _=>yq _);rw[ha,qz,wj,wn,w4,qz,wj,wn,w4,← wb,qz,w4];have hl:(qa.filter fun i3:Fin G.N3=>i3∈BndI3).card=BndI3.card:=(by congr 1;ext i3;simp);rw[hl];push_cast;have h5:(BndI3.card:ℝ)<=(BndMax:ℝ):=(by exact_mod_cast v)
have hj:(G.N1:ℝ)*((G.N2:ℝ)*((BndI3.card:ℝ)*18))=
   (18*((G.N1:ℝ)*(G.N2:ℝ)))*(BndI3.card:ℝ):=by ring
rw[hj];exact q5 h5 (by positivity)}
have l:(∑ w1∈W1prim,30*((((qa.filter fun Q:G.Cell=>Q.2.2∈BndI3/\(0:ℝ)<=(w1:ℝ)+G.a3 Q.2.2*step/\(w1:ℝ)+G.a3 Q.2.2*step<=17).card:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ))))=(30/((G.N1*G.N2*G.N3:ℕ):ℝ))*∑ w1∈W1prim,((qa.filter fun Q:G.Cell=>Q.2.2∈BndI3/\(0:ℝ)<=(w1:ℝ)+G.a3 Q.2.2*step/\(w1:ℝ)+G.a3 Q.2.2*step<=17).card:ℝ):=by
 rw[qd];refine q6 rfl fun _ _=>by ring
rw[l];have z:(0:ℝ)<((G.N1*G.N2*G.N3:ℕ):ℝ):=(by exact_mod_cast yf (yf G.hN1 G.hN2) G.hN3);refine (q5 h0 (yx (by norm_num) z.le)).trans_eq ?_
push_cast;field_simp [hN1,hN2,i.ne'];ring}
private lemma qg8 {δ0:ℝ} (hr:0< δ0) (hz:δ0<=1) :∃ C:ℝ,0< C/\∀ (G:Mod8bGrid) (cfg:Mod8bDynCfg) (x_ag:ℝ) (lam:Fin cfg.k->ℝ) {lamMin:ℝ}
    {pMax:ℕ},
    let c:=δ0/100;let h1:=x_ag^(-(c/5));let h3:=x_ag^(-(c/10))
    16<=x_ag->(cfg.h:ℝ)<=2*x_ag->
    2<=cfg.A_box->2<=cfg.B_box->x_ag^δ0<=cfg.A_box->x_ag^δ0<=cfg.B_box->
    (cfg.h:ℝ)< cfg.A_box*cfg.B_box->
    15/(G.N1:ℝ)<=h1->1/(G.N2:ℝ)<=h1->1/(G.N3:ℝ)<=h3->
    (∀ i,0<=lam i)->(∀ i j:Fin cfg.k,i< j->8*lam i<=lam j)->
    (∀ i,((cfg.P.pool i).card:ℝ)<=qb (2*lam i))->
    (∀ i,lamMin<=lam i)->
    (∀ i:Fin cfg.k,∀ p∈cfg.P.pool i,p<=pMax)->
    ∀ (S_sh:(i:Fin cfg.k)->{ S:Finset ℕ // S∈(cfg.P.pool i).powersetCard cfg.J_aux })
       (tb ta:(i:Fin cfg.k)->q01 cfg.P i) (hval:q9p cfg S_sh tb ta)
       (Δ:ℤ),
    let Dmax:ℕ:=⌊8*cfg.D*cfg.Y⌋₊+1;let Lmax:ℕ:=⌊cfg.Y^(1/5:ℝ)⌋₊;let Pcard:ℕ:=∏ i:Fin cfg.k,(cfg.P.pool i).card;let BndMax:ℕ:=4*((cfg.J_aux+1)^cfg.k*Lmax*(⌈((Lmax*Dmax:ℕ):ℝ)⌉₊+2)+2^cfg.k*((cfg.J_aux+1)^cfg.k*Pcard)^2*Pcard*(⌈((Dmax*pMax^cfg.k:ℕ):ℝ)⌉₊+2));let BadMeas:ℝ:=2*(((cfg.J_aux+1)^cfg.k:ℕ):ℝ)*(Lmax:ℝ)*cfg.Y^(-(7/10:ℝ))+(2^cfg.k:ℝ)*200*(((cfg.J_aux+1)^cfg.k:ℕ):ℝ)^2*qb (-(5/28:ℝ)*lamMin);let Smax:ℝ:=2*cfg.D*(4*cfg.Y)^2;let W1max:ℕ:=16+⌊10*cfg.D*cfg.Y⌋₊+1;let W1set:Finset ℤ:=q9 (-(W1max:ℤ)) (W1max:ℤ)
    let c_tup:cfg.PhysPrimeTuple:=fun i=>⟨insert (tb i).1 (S_sh i).1,qh.mpr ⟨nm (tb i).2 (qh.mp (S_sh i).2).1,
         by rw[fy (hval.1 i).1,(qh.mp (S_sh i).2).2]⟩⟩
    let d:=∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p;let b:=∏ i:Fin cfg.k,(tb i).1;let a:=∏ i:Fin cfg.k,(ta i).1;let Ps:Finset ℕ:=Finset.univ.biUnion fun i:Fin cfg.k=>insert (ta i).1 (insert (tb i).1 (S_sh i).1)
    (∑ w1∈W1set.filter (fun w1=>Int.gcd w1 ((d:ℤ)*Δ)=1),(((cfg.physGoodV.filter fun v=>¬ q08 cfg lam (q0q c_tup) ((q0f cfg.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)/(v.vec.1.natAbs:ℝ))/\(0:ℝ)<=(w1:ℝ)+G.a3 (G.cellOf cfg v).2.2*((d:ℤ)*Δ:ℝ)/\(w1:ℝ)+G.a3 (G.cellOf cfg v).2.2*((d:ℤ)*Δ:ℝ)<=17/\((b*d:ℕ):ℤ) ∣ v.vec.1/\((a*d:ℕ):ℤ) ∣ (q1o cfg.h v.vec.1.natAbs v.vec.2.natAbs (w1,(d:ℤ)*Δ)).1).card:ℝ)/(cfg.A_box*cfg.B_box)))<=(270*BadMeas+810*((BndMax:ℝ)/(G.N3:ℝ)))*(∏ p∈Ps,(1:ℝ)/((p:ℝ)+1))+8*C*((2*W1max+1:ℕ):ℝ)*((G.N1*G.N2*G.N3:ℕ):ℝ)*Smax^3*(Smax^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10))):=by
 obtain ⟨C,h9,u1⟩:=Mod8bGrid.mod8b_grid_count_approx hr hz;refine ⟨C,h9,?_⟩
 intro G cfg x_ag lam lamMin pMax c h1 h3
  hx_ag hh2x hA2 hB2 hxA hxB hhAB hN1_le hN2_le hN3_le
  hlam_nn hsep hPcard hlamMin hP_le
  S_sh tb ta hval Δ Dmax Lmax Pcard BndMax BadMeas Smax W1max W1set c_tup d b a Ps
 let S:=∏ p∈Ps,p;have u3:0< cfg.A_box*cfg.B_box:=b9 cfg.A_box_pos cfg.B_box_pos;have hY_pos:=cfg.Y_pos;have j1:=cfg.D_pos;have uf:(0:ℝ)<(G.N3:ℝ):=wc.mpr G.hN3;have vt:0< d:=vp fun i _=>vp fun p hp=>(cfg.P.prime_mem i p ((qh.mp (S_sh i).2).1 hp)).pos;have vs:0< b:=vp fun i _=>(cfg.P.prime_mem i _ (tb i).2).pos;have vi:0< a:=vp fun i _=>(cfg.P.prime_mem i _ (ta i).2).pos
 have h7:∀ p∈Ps,vm p:=fun p hp=>by{
obtain ⟨i,_,hi⟩:=w6.mp hp
rcases wz.mp hi with rfl | hi1
. exact cfg.P.prime_mem i _ (ta i).2
. rcases wz.mp hi1 with rfl | hi2
  . exact cfg.P.prime_mem i _ (tb i).2
  . exact cfg.P.prime_mem i _ ((qh.mp (S_sh i).2).1 hi2)}
 have h0:∀ p∈Ps,p.Coprime cfg.h:=fun p hp=>by{
obtain ⟨i,_,hi⟩:=w6.mp hp
rcases wz.mp hi with rfl | hi1
. exact cfg.hPoolCopH i _ (ta i).2
. rcases wz.mp hi1 with rfl | hi2
  . exact cfg.hPoolCopH i _ (tb i).2
  . exact cfg.hPoolCopH i _ ((qh.mp (S_sh i).2).1 hi2)}
 have hm:0< S:=vp fun p hp=>(h7 p hp).pos
 have:NeZero S:=⟨hm.ne'⟩
 have hv:Squarefree S:=by{
have : ∀ (T:Finset ℕ),(∀ p∈T,vm p)->Squarefree (∏ p∈T,p):=by{
intro T;induction T using z5 with
| empty=>intro _;simp
| @insert p T hnot ih=>
   intro u2;rw[zm hnot];have hp:=u2 p (vo p T);have hT:=ih fun q hq=>u2 q (qv hq);refine (tc ?_).mpr ⟨hp.squarefree,hT⟩;exact n7 fun q hq=>(mv hp (u2 q (qv hq))).mpr fun heq=>hnot (heq ▸ hq)}
exact this Ps h7}
 have ht:S.Coprime cfg.h:=pg h0
 have o:S=a*b*d:=by{
have kd:pv (qa:Finset (Fin cfg.k))
     (fun i=>insert (ta i).1 (insert (tb i).1 (S_sh i).1)):=by
  intro i _ j _ w0;dsimp only[Function.onFun];rw[wr];intro p hi hj;have jt:∀ l:Fin cfg.k,insert (ta l).1 (insert (tb l).1 (S_sh l).1)⊆cfg.P.pool l:=fun l=>nm (ta l).2 (nm (tb l).2 (qh.mp (S_sh l).2).1);exact wr.mp (cfg.P.disjoint_pools i j w0) (jt i hi) (jt j hj)
dsimp only[S,Ps];rw[ew kd]
have wv:∀ i:Fin cfg.k,(∏ p∈insert (ta i).1 (insert (tb i).1 (S_sh i).1),p)=(ta i).1*(tb i).1*(∏ p∈(S_sh i).1,p):=fun i=>by
  rw[zm (by simp[(hval.1 i).2.2,(hval.1 i).2.1]),
      zm (hval.1 i).1];ring
simp_rw[wv,zi];rfl}
 have hu:(S:ℝ)<=Smax:=by{
rw[o];push_cast;have vw:(a:ℝ)<=4*cfg.Y:=(q0v hval.2.2.2.1).2.2.le;have ug:(b:ℝ)<=4*cfg.Y:=(q0v hval.2.2.2.2).2.2.le;have uv:=hval.2.2.1.le;dsimp only[Smax];have h8:(a:ℝ)*(b:ℝ)<=(4*cfg.Y)^2:=by rw[sq];exact ql vw ug (qf _) (by positivity)
have j0:=ql h8 uv (qf _) (by positivity)
linarith}
 have k0:∀ d0∈q0q c_tup,0< d0/\d0<=Dmax:=fun d0 hd0=>by{
refine ⟨ql7 c_tup d0 hd0,?_⟩;obtain ⟨bb,_,rfl⟩:=vl.mp hd0
have k2:cfg.cProd c_tup=b*d:=by
  unfold Mod8bDynCfg.cProd;dsimp only[c_tup,b,d];rw[<-zi];exact vx rfl fun i _=>zm (hval.1 i).1
have ja:cfg.cProd c_tup/∏ i:Fin cfg.k,bb i<=b*d:=k2 ▸ fp _ _;have ug:(b:ℝ)<=4*cfg.Y:=(q0v hval.2.2.2.2).2.2.le;have uv:=hval.2.2.1.le;have up:((b*d:ℕ):ℝ)<=8*cfg.D*cfg.Y:=by push_cast;nlinarith [j1,hY_pos]
have v3:b*d<=⌊8*cfg.D*cfg.Y⌋₊:=Nat.le_floor up;exact ja.trans (v3.trans (Nat.le_succ _))}
 obtain ⟨BndI3,_,h4,z⟩:=q9z G cfg lam (q0q c_tup)
  (dMax:=Dmax) (pMax:=pMax) k0 hP_le (qa:Finset (Fin G.N3)) id (g0:=0) (V_g:=1)
  wm
  (fun _ _ _ _ _ _ _ _ _ _ hlt=>hlt)
  (fun i _ r hr1 hr2=>by
    have hb:=(G.cell_bounds (⟨0,G.hN1⟩,⟨0,G.hN2⟩,i)).2.2.2.2.2.2.2.2;have wt:(0:ℝ)<=r:=hb.1.trans hr1;have b0:r<=1:=hr2.trans hb.2.2.1
    exact ⟨wt,by dsimp only[id];linarith⟩)
 have h6:=qn4 c_tup
 have h5:BndI3.card<=BndMax:=by{
dsimp only[BndMax];have h8:(q0q c_tup).card*Lmax*(⌈((Lmax*Dmax:ℕ):ℝ)*1⌉₊+2)<=(cfg.J_aux+1)^cfg.k*Lmax*(⌈((Lmax*Dmax:ℕ):ℝ)⌉₊+2):=by rw[wh];exact yw _ (yw Lmax h6)
have vu:2^cfg.k*((q0q c_tup).card*Pcard)^2*Pcard*(⌈((Dmax*pMax^cfg.k:ℕ):ℝ)*1⌉₊+2)<=2^cfg.k*((cfg.J_aux+1)^cfg.k*Pcard)^2*Pcard*(⌈((Dmax*pMax^cfg.k:ℕ):ℝ)⌉₊+2):=by
  rw[wh];exact yw _ (yw Pcard (ye (2^cfg.k) (p5 (yw Pcard h6) 2)))
exact h4.trans (ye 4 (ss h8 vu))}
 have h2:∀ i3:Fin G.N3,i3 ∉ BndI3->∀ r:ℝ,G.a3 i3<=r->r<=G.b3 i3->(q08 cfg lam (q0q c_tup) r<->q08 cfg lam (q0q c_tup) (G.a3 i3)):=by
  intro i3 va r hr1 hr2;have v1:=z i3 (qe i3) va r hr1 hr2;rwa[q4o,q4o] at v1
 have ha:=qk2 G cfg lam (q0q c_tup) BndI3
  (ql7 c_tup) hlam_nn hsep hPcard hlamMin h2
 have hd :(((qa.filter fun i3:Fin G.N3=>i3 ∉ BndI3/\¬ q08 cfg lam (q0q c_tup) (G.a3 i3)).card:ℝ)/(G.N3:ℝ))<=BadMeas:=by{
refine ha.trans ?_;dsimp only[BadMeas,Lmax];have js:((q0q c_tup).card:ℝ)<=(((cfg.J_aux+1)^cfg.k:ℕ):ℝ):=by exact_mod_cast h6
have jb:2*((q0q c_tup).card:ℝ)*(⌊cfg.Y^(1/5:ℝ)⌋₊:ℝ)*cfg.Y^(-(7/10:ℝ))<=2*(((cfg.J_aux+1)^cfg.k:ℕ):ℝ)*(⌊cfg.Y^(1/5:ℝ)⌋₊:ℝ)*cfg.Y^(-(7/10:ℝ)):=q7 (q7 (q5 js zero_le_two) (qf _))
     (vg hY_pos.le _)
have ji:(2^cfg.k:ℝ)*200*((q0q c_tup).card:ℝ)^2*qb (-(5/28:ℝ)*lamMin)<=(2^cfg.k:ℝ)*200*(((cfg.J_aux+1)^cfg.k:ℕ):ℝ)^2*qb (-(5/28:ℝ)*lamMin):=q7 (q5 (qp (qf _) js 2)
     (qs (gj zero_le_two _) (by norm_num))) (pb _)
exact zb jb ji}
 let W1prim:Finset ℤ:=W1set.filter (fun w1=>Int.gcd w1 ((d:ℤ)*Δ)=1);let P_cell_w (w1:ℤ) (Q:G.Cell):Prop:=¬ q08 cfg lam (q0q c_tup) (G.a3 Q.2.2)/\(0:ℝ)<=(w1:ℝ)+G.a3 Q.2.2*((d:ℤ)*Δ:ℝ)/\(w1:ℝ)+G.a3 Q.2.2*((d:ℤ)*Δ:ℝ)<=17;let BndCells_w (w1:ℤ):Finset G.Cell:=qa.filter fun Q:G.Cell=>Q.2.2∈BndI3/\(0:ℝ)<=(w1:ℝ)+G.a3 Q.2.2*((d:ℤ)*Δ:ℝ)/\(w1:ℝ)+G.a3 Q.2.2*((d:ℤ)*Δ:ℝ)<=17;have vc:(1:ℝ)<=(q1j S:ℝ):=by exact_mod_cast (qc6 S)
 have he:(q1j S:ℝ)<=Smax^3:=by{
have h8:q1j S<=S^3:=by{
have j2:=ud hv
calc q1j S=∏ p∈S.primeFactors,p*(p^2-1):=rfl
   _ <=∏ p∈S.primeFactors,p^3:=co fun p _=>by{
have w2:p^2-1<=p^2:=Nat.sub_le _ _
calc p*(p^2-1)<=p*p^2:=ye p w2
 _ = p^3:=by ring}
   _ = (∏ p∈S.primeFactors,p)^3:=p8 _ _ _
   _ = S^3:=by rw[j2]}
have j0:(q1j S:ℝ)<=(S:ℝ)^3:=by exact_mod_cast h8
exact j0.trans (qp (qf _) hu 3)}
 have hy:∀ w1∈W1prim,(((cfg.physGoodV.filter fun v=>¬ q08 cfg lam (q0q c_tup) ((q0f cfg.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)/(v.vec.1.natAbs:ℝ))/\(0:ℝ)<=(w1:ℝ)+G.a3 (G.cellOf cfg v).2.2*((d:ℤ)*Δ:ℝ)/\(w1:ℝ)+G.a3 (G.cellOf cfg v).2.2*((d:ℤ)*Δ:ℝ)<=17/\((b*d:ℕ):ℤ) ∣ v.vec.1/\((a*d:ℕ):ℤ) ∣ (q1o cfg.h v.vec.1.natAbs v.vec.2.natAbs (w1,(d:ℤ)*Δ)).1).card:ℝ)/(cfg.A_box*cfg.B_box))<=(∑ Q:G.Cell,if P_cell_w w1 Q then G.vol else 0)*(∏ p∈Ps,(1:ℝ)/((p:ℝ)+1))+30*(((BndCells_w w1).card:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ))*(∏ p∈Ps,(1:ℝ)/((p:ℝ)+1))+8*C*((G.N1*G.N2*G.N3:ℕ):ℝ)*Smax^3*(Smax^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10))):=fun w1 hw1=>qht G cfg x_ag lam c_tup a b d Ps BndI3 Δ w1 C c h1 h3 Smax
    (by linarith) h9 (vg (by linarith) _) (by dsimp only[Smax];positivity) h7 h0 o hu he h2
    (q4.mp hw1).2
    (fun goodG P_phys _ P_cell _ BndCells hconst=>u1 G cfg x_ag S goodG P_phys P_cell BndCells hx_ag hh2x hm hv ht hA2 hB2 hxA hxB hhAB hN1_le hN2_le hN3_le hconst)
 obtain ⟨hf,ho⟩:=qhu G W1prim
  (fun i3=>¬ q08 cfg lam (q0q c_tup) (G.a3 i3)) BndI3 (((d:ℤ)*Δ:ℝ)) BadMeas BndMax
  h5 hd
 have hn:(W1prim.card:ℝ)<=((2*W1max+1:ℕ):ℝ):=by
  have h8:W1prim.card<=W1set.card:=wk (zp _ _);have j0:W1set.card=2*W1max+1:=q3l W1max;exact_mod_cast h8.trans_eq j0
 calc (∑ w1∈W1prim,_)
    <= ∑ w1∈W1prim,((∑ Q:G.Cell,if P_cell_w w1 Q then G.vol else 0)*(∏ p∈Ps,(1:ℝ)/((p:ℝ)+1))+30*(((BndCells_w w1).card:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ))*(∏ p∈Ps,(1:ℝ)/((p:ℝ)+1))+8*C*((G.N1*G.N2*G.N3:ℕ):ℝ)*Smax^3*(Smax^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10)))):=qc hy
  _ = (∑ w1∈W1prim,∑ Q:G.Cell,if P_cell_w w1 Q then G.vol else 0)*(∏ p∈Ps,(1:ℝ)/((p:ℝ)+1))+(∑ w1∈W1prim,30*(((BndCells_w w1).card:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ)))*(∏ p∈Ps,(1:ℝ)/((p:ℝ)+1))+(W1prim.card:ℝ)*(8*C*((G.N1*G.N2*G.N3:ℕ):ℝ)*Smax^3*(Smax^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10)))):=by rw[zc,zc,<-vj,<-vj,qz,w4]
  _ <=(270*(BadMeas+((BndMax:ℝ)/(G.N3:ℝ))))*(∏ p∈Ps,(1:ℝ)/((p:ℝ)+1))+(540*((BndMax:ℝ)/(G.N3:ℝ)))*(∏ p∈Ps,(1:ℝ)/((p:ℝ)+1))+((2*W1max+1:ℕ):ℝ)*(8*C*((G.N1*G.N2*G.N3:ℕ):ℝ)*Smax^3*(Smax^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10)))):=by{
have hl:0<=∏ p∈Ps,(1:ℝ)/((p:ℝ)+1):=zt fun _ _=>by positivity
have hg:0< x_ag:=by linarith
have hw:0<=8*C*((G.N1*G.N2*G.N3:ℕ):ℝ)*Smax^3*(Smax^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10))):=by
 have k1:0<=Smax:=by dsimp only[Smax];positivity
 exact qs (qs (qs (qs (by norm_num) h9.le) (qf _)) (gj k1 3))
   (fk (qs (z4 _) (vg hg.le _)) (qs (qs (z4 _) (vg hg.le _)) (vg hg.le _)))
exact zb (zb (q7 hf hl) (q7 ho hl)) (q7 hn hw)}
  _ = _:=by ring
private def qd3 {cfg:Mod8bDynCfg}
  {S_sh:(i:Fin cfg.k)->{ S:Finset ℕ // S∈(cfg.P.pool i).powersetCard cfg.J_aux }}
  {tb ta:(i:Fin cfg.k)->q01 cfg.P i} (hval:q9p cfg S_sh tb ta) :
  cfg.PhysPrimeTuple:=fun i=>
 ⟨insert (tb i).1 (S_sh i).1,qh.mpr ⟨nm (tb i).2 (qh.mp (S_sh i).2).1,
   by rw[fy (hval.1 i).1,(qh.mp (S_sh i).2).2]⟩⟩
private def q6b (cfg:Mod8bDynCfg) (a b:ℕ) (Δ:ℤ):ℝ:=(if Δ=(a:ℤ)-(b:ℤ) then (1:ℝ) else 0)+8*cfg.L^cfg.A0*(cfg.L^cfg.A0)^2/cfg.Y
private abbrev qdq (cfg:Mod8bDynCfg):=((i:Fin cfg.k)->{ S:Finset ℕ // S∈(cfg.P.pool i).powersetCard cfg.J_aux }) ×
 ((i:Fin cfg.k)->q01 cfg.P i) ×
 ((i:Fin cfg.k)->q01 cfg.P i) × ℤ × ℤ × cfg.PhysBaseV
private def qbm (G:Mod8bGrid) (cfg:Mod8bDynCfg) (lam:Fin cfg.k->ℝ)
  (q:qdq cfg):Prop:=
 let S_sh:=q.1;let tb:=q.2.1;let ta:=q.2.2.1;let Δ:=q.2.2.2.1;let w1:=q.2.2.2.2.1;let v:=q.2.2.2.2.2;let d:=∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p;let b:=∏ i:Fin cfg.k,(tb i).1;let a:=∏ i:Fin cfg.k,(ta i).1
 ∃ hval:q9p cfg S_sh tb ta,Int.gcd w1 ((d:ℤ)*Δ)=1/\¬ q08 cfg lam (q0q (qd3 hval))
   ((q0f cfg.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)/(v.vec.1.natAbs:ℝ))/\
  (0:ℝ)<=(w1:ℝ)+G.a3 (G.cellOf cfg v).2.2*((d:ℤ)*Δ:ℝ)/\
  (w1:ℝ)+G.a3 (G.cellOf cfg v).2.2*((d:ℤ)*Δ:ℝ)<=17/\
  ((b*d:ℕ):ℤ) ∣ v.vec.1/\
  ((a*d:ℕ):ℤ) ∣ (q1o cfg.h v.vec.1.natAbs v.vec.2.natAbs (w1,(d:ℤ)*Δ)).1
private def q55 (cfg:Mod8bDynCfg) (q:qdq cfg):ℝ:=cfg.κ_J*(1/(((cfg.J_aux+1:ℕ):ℝ)^cfg.k))*(1/cfg.V_tot)*q6b cfg (∏ i:Fin cfg.k,(q.2.2.1 i).1) (∏ i:Fin cfg.k,(q.2.1 i).1) q.2.2.2.1
private lemma qcv {S:Finset ℕ} {p:ℕ} (h:S={p}):p∈S:=h.symm ▸ g9 p
private lemma qec (l:Mod8bDynCfg)
   (z c2:l.PhysPrimeTuple) (h1:Mod8bDynCfg.isSwapPair z c2) :
   ∃ (S_sh:(i:Fin l.k)->{ S:Finset ℕ // S∈(l.P.pool i).powersetCard l.J_aux })
     (tb ta:(i:Fin l.k)->q01 l.P i),
     (∀ i:Fin l.k,(z i).1=insert (tb i).1 (S_sh i).1)/\
     (∀ i:Fin l.k,(c2 i).1=insert (ta i).1 (S_sh i).1)/\
     (∀ i:Fin l.k,(tb i).1 ∉ (S_sh i).1/\(ta i).1 ∉ (S_sh i).1/\(ta i).1≠(tb i).1)/\
     (∏ i:Fin l.k,(ta i).1)=Mod8bDynCfg.swapDiffProd c2 z/\
     (∏ i:Fin l.k,(tb i).1)=Mod8bDynCfg.swapDiffProd z c2/\
     (∏ i:Fin l.k,∏ p∈(S_sh i).1,p)=Mod8bDynCfg.swapSharedD z c2:=by
 let S_sh:(i:Fin l.k)->{ S:Finset ℕ // S∈(l.P.pool i).powersetCard l.J_aux }:=fun i=>⟨(z i).1∩(c2 i).1,qh.mpr ⟨ow.trans (qh.mp (z i).2).1,by
      have h6:=il (z i).1 (c2 i).1;have h7:=(h1 i).1;have h8:=(qh.mp (z i).2).2
      omega⟩⟩
 have v:∀ i:Fin l.k,∃ p,(z i).1 \ (c2 i).1={p}:=fun i=>t5.mp (h1 i).1;have o:∀ i:Fin l.k,∃ p,(c2 i).1 \ (z i).1={p}:=fun i=>t5.mp (h1 i).2;let tb:(i:Fin l.k)->q01 l.P i:=fun i=>⟨y8 (v i),(qh.mp (z i).2).1 (zg.mp (qcv (wp (v i)))).1⟩;let ta:(i:Fin l.k)->q01 l.P i:=fun i=>⟨y8 (o i),(qh.mp (c2 i).2).1 (zg.mp (qcv (wp (o i)))).1⟩;refine ⟨S_sh,tb,ta,?_,?_,?_,?_,?_,rfl⟩
 {
intro i;have h3:(z i).1 \ (c2 i).1={(tb i).1}:=wp (v i);refine Finset.ext fun p=>?_;simp only[S_sh,wz,m8];constructor
. intro hp1
  by_cases h0:p∈(c2 i).1
  . exact Or.inr ⟨hp1,h0⟩
  . left;exact zl.mp (h3 ▸ zg.mpr ⟨hp1,h0⟩)
. rintro (rfl | ⟨hp1,_⟩)
  . exact (zg.mp (by rw[h3];exact g9 _)).1
  . exact hp1}
 {
intro i;have h3:(c2 i).1 \ (z i).1={(ta i).1}:=wp (o i);refine Finset.ext fun p=>?_;simp only[S_sh,wz,m8];constructor
. intro h0
  by_cases hp1:p∈(z i).1
  . exact Or.inr ⟨hp1,h0⟩
  . left;exact zl.mp (h3 ▸ zg.mpr ⟨h0,hp1⟩)
. rintro (rfl | ⟨_,h0⟩)
  . exact (zg.mp (by rw[h3];exact g9 _)).1
  . exact h0}
 {
intro i
have h5:=zg.mp (by rw[wp (v i)];exact g9 (tb i).1)
have h4:=zg.mp (by rw[wp (o i)];exact g9 (ta i).1)
exact ⟨fun h=>h5.2 (m8.mp h).2,fun h=>h4.2 (m8.mp h).1,fun h=>h5.2 (h ▸ h4.1)⟩}
 . unfold Mod8bDynCfg.swapDiffProd;exact vx rfl fun i _=>by rw[wp (o i),mc]
 . unfold Mod8bDynCfg.swapDiffProd;exact vx rfl fun i _=>by rw[wp (v i),mc]
private lemma qfe (G:Mod8bGrid) (l:Mod8bDynCfg) (lam:Fin l.k->ℝ)
  (bi:2<=l.A_box) (c1:2<=l.B_box)
  (w2:1<=l.L^l.A0) (jb:10*l.D*l.Y/(G.N3:ℝ)<=1/16)
  (o:l.PhysState × l.PhysState)
  (h7:o.1.1.1∈l.physGoodV) (jt:¬ q10 l lam o.1)
  (_bb:o.2.1.1∈l.physGoodV) (h3:l.TD o.1 o.2≠0) :
  let Δmax:ℕ:=⌊5*l.Y⌋₊;let W1max:ℕ:=16+⌊10*l.D*l.Y⌋₊+1;let Qset:Finset (qdq l):=(qa ×ˢ qa ×ˢ qa ×ˢ q9 (-(Δmax:ℤ)) (Δmax:ℤ) ×ˢ q9 (-(W1max:ℤ)) (W1max:ℤ) ×ˢ l.physGoodV).filter (qbm G l lam)
  ∃ q∈Qset,o.1.1.1=q.2.2.2.2.2/\(∀ i:Fin l.k,(o.1.1.2 i).1=insert (q.2.1 i).1 (q.1 i).1)/\(∀ i:Fin l.k,(o.2.1.2 i).1=insert (q.2.2.1 i).1 (q.1 i).1)/\o.2.1.1.vec=q1o l.h o.1.1.1.vec.1.natAbs o.1.1.1.vec.2.natAbs
    (q.2.2.2.2.1,((∏ i:Fin l.k,∏ p∈(q.1 i).1,p:ℕ):ℤ)*q.2.2.2.1)/\
   l.κ_J^2*‖l.TD o.1 o.2‖<=q55 l q:=by
 intro Δmax W1max Qset;have hd:=l.κ_J_pos;have hV_pos:=l.V_tot_pos;have hY_pos:=l.Y_pos;have hi:=l.D_pos;let Δset:Finset ℤ:=q9 (-(Δmax:ℤ)) (Δmax:ℤ);let W1set:Finset ℤ:=q9 (-(W1max:ℤ)) (W1max:ℤ);have v1:o.1.1.1.1.1=o.2.1.1.1.1/\Mod8bDynCfg.isSwapPair o.1.1.2 o.2.1.2/\l.D<=(Mod8bDynCfg.swapSharedD o.1.1.2 o.2.1.2:ℝ)/\(Mod8bDynCfg.swapSharedD o.1.1.2 o.2.1.2:ℝ)<2*l.D/\((Mod8bDynCfg.swapSharedD o.1.1.2 o.2.1.2:ℕ):ℤ) ∣ q21 o.1.1.1.1.2 o.2.1.1.1.2:=by by_contra hnc;apply h3;unfold Mod8bDynCfg.TD;rw[qu hnc]
 rcases v1 with ⟨hlam_eq,hswap,hd_lo,hd_hi,hd_dvd⟩
 set d:=Mod8bDynCfg.swapSharedD o.1.1.2 o.2.1.2;set b:=Mod8bDynCfg.swapDiffProd o.1.1.2 o.2.1.2;set a:=Mod8bDynCfg.swapDiffProd o.2.1.2 o.1.1.2;set Δ:ℤ:=q21 o.1.1.1.1.2 o.2.1.1.1.2/(d:ℤ);have hj:0< d:=Mod8bDynCfg.swapSharedD_pos o.1.1.2 o.2.1.2;have hd_mul_Δ:(d:ℤ)*Δ=q21 o.1.1.1.1.2 o.2.1.1.1.2:=lw hd_dvd
 have hl:jv l.j a≠0:=fun h0=>by
  apply h3;unfold Mod8bDynCfg.TD;rw[v8 ⟨hlam_eq,hswap,hd_lo,hd_hi,hd_dvd⟩];simp[a,h0]
 have hm:jv l.j b≠0:=fun h0=>by
  apply h3;unfold Mod8bDynCfg.TD;rw[v8 ⟨hlam_eq,hswap,hd_lo,hd_hi,hd_dvd⟩];simp[b,h0]
 have hΔ_lt:|(Δ:ℝ)| < 5*l.Y:=by{
by_contra hge;push Not at hge;apply h3;unfold Mod8bDynCfg.TD;rw[v8 ⟨hlam_eq,hswap,hd_lo,hd_hi,hd_dvd⟩]
have vi:l.b.ψ ((Δ:ℝ)/l.Y)=0:=l.b.h_zero_five _ (by
 rw[fu,wi hY_pos,wd hY_pos];linarith)
unfold q2k;simp[d,Δ,vi]}
 have hΔ_mem:Δ∈Δset:=by
  rw[qk];have h1:(Δ.natAbs:ℝ)<5*l.Y:=(by rw[<-zd,lb,n6];exact hΔ_lt);have hp:Δ.natAbs<=Δmax:=Nat.le_floor h1.le;omega
 obtain ⟨S_sh,tb,ta,hn,k0,hu,he,hf,z⟩:=qec l o.1.1.2 o.2.1.2 hswap;have hz:q9p l S_sh tb ta:=⟨hu,z.symm ▸ hd_lo,z.symm ▸ hd_hi,he.symm ▸ hl,hf.symm ▸ hm⟩;have up:qd3 hz=o.1.1.2:=funext fun i=>y3 (hn i).symm;obtain ⟨u3,vt,uf,vu,hv,b0,ab,vs⟩:=qhs l bi c1 h7;let w1:ℤ:=vu*o.2.1.1.1.2.1-vt*o.2.1.1.1.2.2
 have ct : -uf*o.2.1.1.1.2.1+u3*o.2.1.1.1.2.2=(d:ℤ)*Δ:=by
  have h1:u3=o.1.1.1.1.2.1:=qt Prod.fst b0;have hp:uf=o.1.1.1.1.2.2:=qt Prod.snd b0;rw[h1,hp,hd_mul_Δ];unfold q21;ring
 have va:(u3*w1+vt*((d:ℤ)*Δ),uf*w1+vu*((d:ℤ)*Δ))=o.2.1.1.1.2:=by{
rw[<-ct];ext <;> dsimp only[w1]
. linear_combination o.2.1.1.1.2.1*hv
. linear_combination o.2.1.1.1.2.2*hv}
 have h4:q1o l.h o.1.1.1.vec.1.natAbs o.1.1.1.vec.2.natAbs (w1,(d:ℤ)*Δ)=o.2.1.1.vec:=by rw[ab (w1,(d:ℤ)*Δ),va,hlam_eq];rfl
 have v3:Int.gcd w1 ((d:ℤ)*Δ)=1:=by
  have vc:=(q4.mp o.2.1.1.2).2.1;set g0:=Int.gcd w1 ((d:ℤ)*Δ);have a0:(g0:ℤ) ∣ w1:=az _ _;have a4:(g0:ℤ) ∣ (d:ℤ)*Δ:=al _ _;have c4:(g0:ℤ) ∣ o.2.1.1.1.2.1:=(by have:=qt Prod.fst va;rw[<-this];exact dvd_add (yb a0 _) (yb a4 _));have cs:(g0:ℤ) ∣ o.2.1.1.1.2.2:=(by have:=qt Prod.snd va;rw[<-this];exact dvd_add (yb a0 _) (yb a4 _));have k2:g0 ∣ Int.gcd o.2.1.1.1.2.1 o.2.1.1.1.2.2:=bo (yz.mp (f7.mpr c4)) (yz.mp (f7.mpr cs));rw[vc] at k2;exact sy.mp k2
 set u:=o.1.1.1.vec.1.natAbs;set y:=o.1.1.1.vec.2.natAbs;have c3:=o.1.1.1.vec_pos;have f4:=o.2.1.1.vec_pos;have hy:(u:ℤ)=o.1.1.1.vec.1:=g8 c3.1.le;have v:(0:ℝ)<(u:ℝ):=by exact_mod_cast (by omega:0< u)
 have ha:=(q4.mp o.1.1.1.2).2;have hb:=(q4.mp o.2.1.1.2).2
 have h5:(w1:ℝ)+((q0f l.h u y:ℝ)/(u:ℝ))*((d:ℤ)*Δ:ℝ)=(o.2.1.1.vec.1:ℝ)/(u:ℝ):=by
  have h1:(o.2.1.1.vec.1:ℤ)=(u:ℤ)*w1+(q0f l.h u y:ℤ)*((d:ℤ)*Δ):=(by rw[<-h4];rfl);have hp:(o.2.1.1.vec.1:ℝ)=(u:ℝ)*(w1:ℝ)+(q0f l.h u y:ℝ)*((d:ℤ)*Δ:ℝ):=(by exact_mod_cast h1);rw[hp];field_simp [v.ne']
 have h9:(1/16:ℝ)<=(o.2.1.1.vec.1:ℝ)/(u:ℝ):=by{
have h1:(u:ℝ)<=16*l.A_box:=by
 have : (u:ℝ)=(o.1.1.1.vec.1:ℝ):=(by exact_mod_cast hy);rw[this];exact ha.2.2.1
have w0:l.A_box<=(o.2.1.1.vec.1:ℝ):=hb.2.1;rw[gs (by norm_num:(0:ℝ)<16) v];nlinarith [w0,l.A_box_pos]}
 have h8:(o.2.1.1.vec.1:ℝ)/(u:ℝ)<=16:=by{
have h1:l.A_box<=(u:ℝ):=by
 have : (u:ℝ)=(o.1.1.1.vec.1:ℝ):=(by exact_mod_cast hy);rw[this];exact ha.2.1
have vw:(o.2.1.1.vec.1:ℝ)<=16*l.A_box:=hb.2.2.1;rw[vy v];nlinarith [vw,l.A_box_pos]}
 have hdΔ_abs:|((d:ℤ)*Δ:ℝ)|<=10*l.D*l.Y:=by
  rw[gk,zd,vz (qf d)];nlinarith [hd_hi,hΔ_lt,hi,hY_pos]
 have kd:=(G.inCell_cellOf l o.1.1.1).2.2
 have ht:|((q0f l.h u y:ℝ)/(u:ℝ))-G.a3 (G.cellOf l o.1.1.1).2.2|<=1/(G.N3:ℝ):=by
  have d2:=(G.cell_bounds (G.cellOf l o.1.1.1)).2.2.2.2.2.2.2.2.2.2.2;have e2:=(wd v).mpr kd.1;have e1:=(vy v).mpr kd.2;rw[d5];constructor <;> linarith
 have ho:|((w1:ℝ)+G.a3 (G.cellOf l o.1.1.1).2.2*((d:ℤ)*Δ:ℝ)) - ((w1:ℝ)+((q0f l.h u y:ℝ)/(u:ℝ))*((d:ℤ)*Δ:ℝ))|<=1/16:=by{
have h1:((w1:ℝ)+G.a3 (G.cellOf l o.1.1.1).2.2*((d:ℤ)*Δ:ℝ)) - ((w1:ℝ)+((q0f l.h u y:ℝ)/(u:ℝ))*((d:ℤ)*Δ:ℝ))=
  -((((q0f l.h u y:ℝ)/(u:ℝ))-G.a3 (G.cellOf l o.1.1.1).2.2)*((d:ℤ)*Δ:ℝ)):=by ring
rw[h1,mi,gk]
calc _ <=(1/(G.N3:ℝ))*(10*l.D*l.Y):=ql ht hdΔ_abs (z9 _) (by positivity)
 _ = 10*l.D*l.Y/(G.N3:ℝ):=by ring
 _ <=1/16:=jb}
 have ja:(0:ℝ)<=(w1:ℝ)+G.a3 (G.cellOf l o.1.1.1).2.2*((d:ℤ)*Δ:ℝ):=by linarith [(d5.mp ho).1,h5,h9]
 have j2:(w1:ℝ)+G.a3 (G.cellOf l o.1.1.1).2.2*((d:ℤ)*Δ:ℝ)<=17:=by linarith [(d5.mp ho).2,h5,h8]
 have j1:w1∈W1set:=by{
have:NeZero u:=⟨by omega⟩
have uv:q0f l.h u y< u:=ZMod.val_lt _
have u2:(0:ℝ)<=(q0f l.h u y:ℝ)/(u:ℝ)/\(q0f l.h u y:ℝ)/(u:ℝ)<=1:=
 ⟨yx (qf _) v.le,(gm v).mpr (by exact_mod_cast uv.le)⟩
have j0:|(w1:ℝ)|<=(W1max:ℝ):=by{
have k1:(w1:ℝ)=(o.2.1.1.vec.1:ℝ)/(u:ℝ) -
  ((q0f l.h u y:ℝ)/(u:ℝ))*((d:ℤ)*Δ:ℝ):=by linarith [h5]
rw[k1]
have h1:|((q0f l.h u y:ℝ)/(u:ℝ))*((d:ℤ)*Δ:ℝ)|<=10*l.D*l.Y:=by
 rw[gk,vz u2.1]
 calc _ <=1*(10*l.D*l.Y):=ql u2.2 hdΔ_abs (z9 _) wm
  _ = 10*l.D*l.Y:=zf _
have hp:|(o.2.1.1.vec.1:ℝ)/(u:ℝ)|<=16:=by
 rw[vz (by linarith [h9])];exact h8
have dq:10*l.D*l.Y<=(⌊10*l.D*l.Y⌋₊:ℝ)+1:=(gb _).le;have dt:(W1max:ℝ)=16+(⌊10*l.D*l.Y⌋₊:ℝ)+1:=(by dsimp only[W1max];push_cast;ring);have d3:=abs_sub ((o.2.1.1.vec.1:ℝ)/(u:ℝ)) (((q0f l.h u y:ℝ)/(u:ℝ))*((d:ℤ)*Δ:ℝ));linarith}
rw[qk];have h1:(w1.natAbs:ℝ)<=(W1max:ℝ):=(by rw[<-zd,lb,n6];exact j0);have hp:w1.natAbs<=W1max:=(by exact_mod_cast h1);omega}
 have js:¬ q08 l lam (q0q (qd3 hz))
   ((q0f l.h u y:ℝ)/(u:ℝ)):=by
  rw[up,<-vs];exact jt
 have hr:((b*d:ℕ):ℤ) ∣ o.1.1.1.vec.1:=by
  have : b*d=l.cProd o.1.1.2:=Mod8bDynCfg.swapDiff_mul_shared o.1.1.2 o.2.1.2;rw[this];exact o.1.2
 have hq:((a*d:ℕ):ℤ) ∣ (q1o l.h u y (w1,(d:ℤ)*Δ)).1:=by
  rw[h4];have : a*d=l.cProd o.2.1.2:=(by dsimp only[a,d];rw[Mod8bDynCfg.swapSharedD_symm];exact Mod8bDynCfg.swapDiff_mul_shared o.2.1.2 o.1.1.2);rw[this];exact o.2.2
 have ji:l.κ_J^2*‖l.TD o.1 o.2‖<=q55 l (S_sh,tb,ta,Δ,w1,o.1.1.1):=by{
unfold Mod8bDynCfg.TD;rw[v8 ⟨hlam_eq,hswap,hd_lo,hd_hi,hd_dvd⟩];unfold q55;rw[he,hf];simp only[vn,ve,vb];rw[wi (px.mpr hd),wi (px.mpr (n8 (wc.mpr (yn _)) _)),wi (nb hi (wc.mpr hj)),wi (px.mpr hV_pos),vz (q1g l.j a),vz (q1g l.j b)]
have ug:‖q2k l.b l.A0 l.L l.Y Δ (a:ℤ) (b:ℤ)‖<=q6b l a b Δ:=by{
have wt:=q0v hl;have wv:=q0v hm
have h1:=q33 l.b (h:=1) zo hY_pos (A0:=l.A0) (L:=l.L)
 (t:=Δ) (a:=(a:ℤ)) (b':=(b:ℤ)) (by exact_mod_cast wt.2.1.le) (by exact_mod_cast wt.2.2.le)
 (by exact_mod_cast wv.2.1.le) (by exact_mod_cast wv.2.2.le)
rw[q7p l.b (h:=1) zo hY_pos,q5j l.b (h:=1) zo hY_pos] at h1;simp only[b8,one_dvd,↓reduceIte,iq,zf] at h1;have hw:q2k l.b l.A0 l.L l.Y Δ (a:ℤ) (b:ℤ)=(if Δ=(a:ℤ)-(b:ℤ) then (1:ℂ) else 0)-q6s l.b l.A0 l.L l.Y Δ (a:ℤ) (b:ℤ):=r4 h1.symm;rw[hw];have u1:=q7s l.b w2 hY_pos Δ (a:ℤ) (b:ℤ);rw[v8 hΔ_lt.le] at u1
have b4:‖if Δ=(a:ℤ)-(b:ℤ) then (1:ℂ) else 0‖=if Δ=(a:ℤ)-(b:ℤ) then (1:ℝ) else 0:=by
 split_ifs <;> simp
calc ‖(if Δ=(a:ℤ)-(b:ℤ) then (1:ℂ) else 0)-q6s l.b l.A0 l.L l.Y Δ (a:ℤ) (b:ℤ)‖
  <= ‖if Δ=(a:ℤ)-(b:ℤ) then (1:ℂ) else 0‖+‖q6s l.b l.A0 l.L l.Y Δ (a:ℤ) (b:ℤ)‖:=nf _ _
 _ <=(if Δ=(a:ℤ)-(b:ℤ) then (1:ℝ) else 0)+8*(l.L^l.A0)^2*l.L^l.A0/l.Y:=by rw[b4];exact zb zo u1
 _ = q6b l a b Δ:=by unfold q6b;ring}
have c2:l.D/(d:ℝ)<=1:=(gm (wc.mpr hj)).mpr hd_lo
have hg:(l.D/(d:ℝ))*jv l.j a*jv l.j b<=1:=ff (ff c2 (q1g l.j a) (q2s l.j a))
  (q1g l.j b) (q2s l.j b)
have h6:0<=l.κ_J*(1/(((l.J_aux+1:ℕ):ℝ)^l.k))*(1/l.V_tot):=by positivity
calc l.κ_J^2*(1/l.κ_J*(1/(((l.J_aux+1:ℕ):ℝ)^l.k))*(l.D/(d:ℝ))*(1/l.V_tot)*jv l.j a*jv l.j b*‖q2k l.b l.A0 l.L l.Y Δ (a:ℤ) (b:ℤ)‖)
  = (l.κ_J*(1/(((l.J_aux+1:ℕ):ℝ)^l.k))*(1/l.V_tot))*((l.D/(d:ℝ))*jv l.j a*jv l.j b)*‖q2k l.b l.A0 l.L l.Y Δ (a:ℤ) (b:ℤ)‖:=by field_simp [hd.ne']
 _ <=(l.κ_J*(1/(((l.J_aux+1:ℕ):ℝ)^l.k))*(1/l.V_tot))*1*q6b l a b Δ:=ql (q5 hg h6) ug (v7 _) (qs h6 wm)
 _ = _:=by ring}
 refine ⟨(S_sh,tb,ta,Δ,w1,o.1.1.1),q4.mpr ⟨?_,?_⟩,rfl,hn,k0,z.symm ▸ h4.symm,ji⟩
 . exact v9.mpr ⟨qe _,v9.mpr ⟨qe _,v9.mpr ⟨qe _,v9.mpr ⟨hΔ_mem,v9.mpr ⟨j1,h7⟩⟩⟩⟩⟩
 . exact ⟨hz,z.symm ▸ v3,js,z.symm ▸ ja,z.symm ▸ j2,hf.symm ▸ z.symm ▸ hr,he.symm ▸ z.symm ▸ hq⟩
private lemma qg7 (G:Mod8bGrid) (l:Mod8bDynCfg) (lam:Fin l.k->ℝ)
   (ho:2<=l.A_box) (hp:2<=l.B_box)
   (hg:1<=l.L^l.A0) (h9:10*l.D*l.Y/(G.N3:ℝ)<=1/16) :
   let Δmax:ℕ:=⌊5*l.Y⌋₊;let W1max:ℕ:=16+⌊10*l.D*l.Y⌋₊+1;let Qset:Finset (qdq l):=(qa ×ˢ qa ×ˢ qa ×ˢ q9 (-(Δmax:ℤ)) (Δmax:ℤ) ×ˢ q9 (-(W1max:ℤ)) (W1max:ℤ) ×ˢ l.physGoodV).filter (qbm G l lam)
   (∑ s:l.PhysState,if s.1.1∈l.physGoodV/\¬ q10 l lam s then ∑ t:l.PhysState,if t.1.1∈l.physGoodV then l.κ_J^2*‖l.TD s t‖ else 0 else 0)<=
   ∑ q∈Qset,q55 l q:=by
 intro Δmax W1max Qset;let BadST:Finset (l.PhysState × l.PhysState):=qa.filter fun st=>st.1.1.1∈l.physGoodV/\¬ q10 l lam st.1/\st.2.1.1∈l.physGoodV/\l.TD st.1 st.2≠0
 have o:∀ st∈BadST,∃ q∈Qset,st.1.1.1=q.2.2.2.2.2/\(∀ i:Fin l.k,(st.1.1.2 i).1=insert (q.2.1 i).1 (q.1 i).1)/\(∀ i:Fin l.k,(st.2.1.2 i).1=insert (q.2.2.1 i).1 (q.1 i).1)/\st.2.1.1.vec=q1o l.h st.1.1.1.vec.1.natAbs st.1.1.1.vec.2.natAbs
       (q.2.2.2.2.1,((∏ i:Fin l.k,∏ p∈(q.1 i).1,p:ℕ):ℤ)*q.2.2.2.1)/\
     l.κ_J^2*‖l.TD st.1 st.2‖<=q55 l q:=fun st hst=>by
   rcases (q4.mp hst).2 with ⟨h1,h2,h3,h4⟩
   exact qfe G l lam ho hp hg h9 st h1 h2 h3 h4
 have h6 :(∑ s:l.PhysState,if s.1.1∈l.physGoodV/\¬ q10 l lam s then ∑ t:l.PhysState,if t.1.1∈l.physGoodV then l.κ_J^2*‖l.TD s t‖ else 0 else 0)=∑ st∈BadST,l.κ_J^2*‖l.TD st.1 st.2‖:=by{
have he:(∑ s:l.PhysState,if s.1.1∈l.physGoodV/\¬ q10 l lam s then ∑ t:l.PhysState,if t.1.1∈l.physGoodV then l.κ_J^2*‖l.TD s t‖ else 0 else 0)=∑ s:l.PhysState,∑ t:l.PhysState,if s.1.1∈l.physGoodV/\¬ q10 l lam s then if t.1.1∈l.physGoodV then l.κ_J^2*‖l.TD s t‖ else 0 else 0:=q6 rfl fun s _=>by
    by_cases h0:s.1.1∈l.physGoodV/\¬ q10 l lam s <;> simp[h0]
rw[he,<-ur,wb];refine q6 rfl fun st _=>?_
by_cases h0:st.1.1.1∈l.physGoodV/\¬ q10 l lam st.1
. rw[v8 h0]
  by_cases h5:st.2.1.1∈l.physGoodV
  {
rw[v8 h5]
by_cases h8:l.TD st.1 st.2≠0
. rw[v8 ⟨h0.1,h0.2,h5,h8⟩]
. push Not at h8;rw[qu (fun h=>h.2.2.2 h8),h8,gr,zk]}
  . rw[qu h5,qu (fun h=>h5 h.2.2.1)]
. rw[qu h0,qu (fun h=>h0 ⟨h.1,h.2.1⟩)]}
 have ha:∀ st:{ x // x∈BadST },y8 (o st.1 st.2)∈Qset:=fun st=>(wp (o st.1 st.2)).1
 have h7:ko (fun st:{ x // x∈BadST }=>y8 (o st.1 st.2))
     (qa:Finset { x // x∈BadST }):=by
   intro v _ z _ heq;set q1:=y8 (o v.1 v.2);set q2:=y8 (o z.1 z.2);have h0:=(wp (o v.1 v.2)).2;have h5:=(wp (o z.1 z.2)).2;have hi:v.1.1.1.1=z.1.1.1.1:=h0.1.trans ((qt (fun q=>q.2.2.2.2.2) heq).trans h5.1.symm);have hr:v.1.1.1.2=z.1.1.1.2:=funext fun i=>y3 ((h0.2.1 i).trans ((qt (fun q=>insert (q.2.1 i).1 (q.1 i).1) heq).trans (h5.2.1 i).symm));have ht:v.1.2.1.2=z.1.2.1.2:=funext fun i=>y3 ((h0.2.2.1 i).trans ((qt (fun q=>insert (q.2.2.1 i).1 (q.1 i).1) heq).trans (h5.2.2.1 i).symm))
   have hf:v.1.2.1.1.vec=z.1.2.1.1.vec:=by{
have hq:q1=q2:=heq
have hm:v.1.2.1.1.vec=q1o l.h v.1.1.1.1.vec.1.natAbs v.1.1.1.1.vec.2.natAbs
    (q1.2.2.2.2.1,((∏ i:Fin l.k,∏ p∈(q1.1 i).1,p:ℕ):ℤ)*q1.2.2.2.1):=h0.2.2.2.1
have hn:z.1.2.1.1.vec=q1o l.h z.1.1.1.1.vec.1.natAbs z.1.1.1.1.vec.2.natAbs
    (q2.2.2.2.2.1,((∏ i:Fin l.k,∏ p∈(q2.1 i).1,p:ℕ):ℤ)*q2.2.2.2.1):=h5.2.2.2.1
rw[hm,hn,hi,hq]}
   have hb:v.1.2.1.1∈l.physGoodV:=(q4.mp v.2).2.2.2.1;have hd:z.1.2.1.1∈l.physGoodV:=(q4.mp z.2).2.2.2.1;have hv:v.1.2.1.1=z.1.2.1.1:=q8p l hb hd hf;exact y3 (yk (y3 (yk hi hr)) (y3 (yk hv ht)))
 rw[h6,<-Finset.sum_attach BadST]
 calc (∑ st∈BadST.attach,l.κ_J^2*‖l.TD st.1.1 st.1.2‖)
     <= ∑ st∈BadST.attach,q55 l (y8 (o st.1 st.2)):=qc fun st _=>(wp (o st.1 st.2)).2.2.2.2.2
   _ = ∑ q∈BadST.attach.image (fun st=>y8 (o st.1 st.2)),q55 l q:=(ba fun a _ b _ h=>h7 (qe a) (qe b) h).symm
   _ <=∑ q∈Qset,q55 l q:=by{
refine wu (fun q hq=>?_) (fun q _ _=>?_)
. obtain ⟨st,_,rfl⟩:=vl.mp hq;exact ha st
. have:=l.κ_J_pos;have:=l.V_tot_pos;have:=l.Y_pos;have : 0<=l.L^l.A0:=(by linarith);unfold q55 q6b;split_ifs <;> positivity}
lemma qff {δ0:ℝ} (j2:0< δ0) (k0:δ0<=1) :∃ C:ℝ,0< C/\∀ (G:Mod8bGrid) (cfg:Mod8bDynCfg) (x_ag:ℝ) (lam:Fin cfg.k->ℝ) {lamMin sup_f:ℝ}
   {pMax:ℕ},
   let c:=δ0/100;let h1:=x_ag^(-(c/5));let h3:=x_ag^(-(c/10))
   16<=x_ag->(cfg.h:ℝ)<=2*x_ag->
   2<=cfg.A_box->2<=cfg.B_box->x_ag^δ0<=cfg.A_box->x_ag^δ0<=cfg.B_box->
   (cfg.h:ℝ)< cfg.A_box*cfg.B_box->
   15/(G.N1:ℝ)<=h1->1/(G.N2:ℝ)<=h1->1/(G.N3:ℝ)<=h3->
   0<=sup_f->(∀ v∈cfg.physGoodV,‖cfg.cV v‖<=sup_f)->
   1<=cfg.L^cfg.A0->1<=cfg.Y->
   (∀ i,0<=lam i)->(∀ i j:Fin cfg.k,i< j->8*lam i<=lam j)->
   (∀ i,((cfg.P.pool i).card:ℝ)<=qb (2*lam i))->
   (∀ i,lamMin<=lam i)->
   (∀ i:Fin cfg.k,∀ p∈cfg.P.pool i,p<=pMax)->
   10*cfg.D*cfg.Y/(G.N3:ℝ)<=1/16->
   let Dmax:ℕ:=⌊8*cfg.D*cfg.Y⌋₊+1;let Lmax:ℕ:=⌊cfg.Y^(1/5:ℝ)⌋₊;let Pcard:ℕ:=∏ i:Fin cfg.k,(cfg.P.pool i).card;let BndMax:ℕ:=4*((cfg.J_aux+1)^cfg.k*Lmax*(⌈((Lmax*Dmax:ℕ):ℝ)⌉₊+2)+2^cfg.k*((cfg.J_aux+1)^cfg.k*Pcard)^2*Pcard*(⌈((Dmax*pMax^cfg.k:ℕ):ℝ)⌉₊+2));let BadMeas:ℝ:=2*(((cfg.J_aux+1)^cfg.k:ℕ):ℝ)*(Lmax:ℝ)*cfg.Y^(-(7/10:ℝ))+(2^cfg.k:ℝ)*200*(((cfg.J_aux+1)^cfg.k:ℕ):ℝ)^2*qb (-(5/28:ℝ)*lamMin);let Smax:ℝ:=2*cfg.D*(4*cfg.Y)^2;let W1max:ℕ:=16+⌊10*cfg.D*cfg.Y⌋₊+1
   ‖q2c (fun _ : cfg.PhysState=>cfg.κ_J) cfg.fD
       (q0k (fun _ : cfg.PhysState=>cfg.κ_J) cfg.TD cfg.fD) -
     q2c (fun _ : cfg.PhysState=>cfg.κ_J) cfg.fD
       (q0k (fun _ : cfg.PhysState=>cfg.κ_J) (q5q cfg lam) cfg.fD)‖/
       (cfg.A_box*cfg.B_box)<=
     2*sup_f^2*(1+88*cfg.L^cfg.A0*(cfg.L^cfg.A0)^2)*(270*BadMeas+810*((BndMax:ℝ)/(G.N3:ℝ))+8*C*cfg.κ_J*(1/cfg.V_tot)*(Pcard:ℝ)^(cfg.J_aux+2)*((2*W1max+1:ℕ):ℝ)*((G.N1*G.N2*G.N3:ℕ):ℝ)*Smax^3*(Smax^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10)))):=by
 obtain ⟨C,jb,vu⟩:=qg8 j2 k0;refine ⟨C,jb,?_⟩
 intro G cfg x_ag lam lamMin sup_f pMax c h1 h3
  hx_ag hh2x hA2 hB2 hxA hxB hhAB hN1_le hN2_le hN3_le
  hsup_nn hcV_bd hLA1 hY1 hlam_nn hsep hPcard hlamMin hP_le hDY_N3
  Dmax Lmax Pcard BndMax BadMeas Smax W1max
 have hd:0< cfg.A_box*cfg.B_box:=b9 cfg.A_box_pos cfg.B_box_pos;have he:=cfg.κ_J_pos;have hV_pos:=cfg.V_tot_pos;have hY_pos:=cfg.Y_pos;have a4:=cfg.D_pos;have ji:(0:ℝ)<(G.N3:ℝ):=wc.mpr G.hN3;have uf:=qir cfg lam hsup_nn hcV_bd;let SShType:=(i:Fin cfg.k)->{ S:Finset ℕ // S∈(cfg.P.pool i).powersetCard cfg.J_aux };let Ptuple:=(i:Fin cfg.k)->q01 cfg.P i;let h4:=q9p cfg;let Δmax:ℕ:=⌊5*cfg.Y⌋₊;let Δset:Finset ℤ:=q9 (-(Δmax:ℤ)) (Δmax:ℤ);let W1set:Finset ℤ:=q9 (-(W1max:ℤ)) (W1max:ℤ);let o:=q6b cfg;let h6:=@qd3 cfg;let QuadT:=qdq cfg;let QuadAmb:Finset QuadT:=qa ×ˢ qa ×ˢ qa ×ˢ Δset ×ˢ W1set ×ˢ cfg.physGoodV;let z:=qbm G cfg lam;let Qset:Finset QuadT:=QuadAmb.filter z;let h0:=q55 cfg
 have hb:∀ a b:ℕ,(∑ Δ∈Δset,o a b Δ)<=1+88*cfg.L^cfg.A0*(cfg.L^cfg.A0)^2:=by{
intro a b;dsimp only[o];unfold q6b;rw[zc];have h1:(∑ Δ∈Δset,if Δ=(a:ℤ)-(b:ℤ) then (1:ℝ) else 0)<=1:=(by rw[rk];split_ifs <;> norm_num)
have vi:(Δset.card:ℝ)<=11*cfg.Y:=by
 have hc:Δset.card=2*Δmax+1:=q3l Δmax;rw[hc];push_cast;have c4:(Δmax:ℝ)<=5*cfg.Y:=zu (by positivity)
 linarith
have h2:(∑ _Δ∈Δset,8*cfg.L^cfg.A0*(cfg.L^cfg.A0)^2/cfg.Y)<=88*cfg.L^cfg.A0*(cfg.L^cfg.A0)^2:=by{
rw[qz,w4]
calc (Δset.card:ℝ)*(8*cfg.L^cfg.A0*(cfg.L^cfg.A0)^2/cfg.Y)
    <= (11*cfg.Y)*(8*cfg.L^cfg.A0*(cfg.L^cfg.A0)^2/cfg.Y):=
      q7 vi (by positivity)
  _ = 88*cfg.L^cfg.A0*(cfg.L^cfg.A0)^2:=by field_simp [hY_pos.ne'];ring}
linarith}
 have hq:=fun S_sh tb ta hval Δ (_ : Δ∈Δset)=>vu G cfg x_ag lam hx_ag hh2x hA2 hB2 hxA hxB hhAB hN1_le hN2_le hN3_le hlam_nn hsep hPcard hlamMin hP_le S_sh tb ta hval Δ;have ha:=qg7 G cfg lam hA2 hB2 hLA1 hDY_N3
 have hf :(∑ q∈Qset,h0 q)/(cfg.A_box*cfg.B_box)<=(1+88*cfg.L^cfg.A0*(cfg.L^cfg.A0)^2)*(270*BadMeas+810*((BndMax:ℝ)/(G.N3:ℝ))+8*C*cfg.κ_J*(1/cfg.V_tot)*(Pcard:ℝ)^(cfg.J_aux+2)*((2*W1max+1:ℕ):ℝ)*((G.N1*G.N2*G.N3:ℕ):ℝ)*Smax^3*(Smax^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10)))):=by{
have v3:(∑ q∈Qset,h0 q)/(cfg.A_box*cfg.B_box)=cfg.κ_J*(1/(((cfg.J_aux+1:ℕ):ℝ)^cfg.k))*(1/cfg.V_tot)*∑ S_sh:SShType,∑ tb:Ptuple,∑ ta:Ptuple,if hval:h4 S_sh tb ta then
        let d:=∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p;let b:=∏ i:Fin cfg.k,(tb i).1;let a:=∏ i:Fin cfg.k,(ta i).1
        ∑ Δ∈Δset,o a b Δ*∑ w1∈W1set.filter (fun w1=>Int.gcd w1 ((d:ℤ)*Δ)=1),(((cfg.physGoodV.filter fun v=>¬ q08 cfg lam (q0q (h6 hval)) ((q0f cfg.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)/(v.vec.1.natAbs:ℝ))/\(0:ℝ)<=(w1:ℝ)+G.a3 (G.cellOf cfg v).2.2*((d:ℤ)*Δ:ℝ)/\(w1:ℝ)+G.a3 (G.cellOf cfg v).2.2*((d:ℤ)*Δ:ℝ)<=17/\((b*d:ℕ):ℤ) ∣ v.vec.1/\((a*d:ℕ):ℤ) ∣ (q1o cfg.h v.vec.1.natAbs v.vec.2.natAbs (w1,(d:ℤ)*Δ)).1).card:ℝ)/(cfg.A_box*cfg.B_box))
       else 0:=by
 dsimp only[Qset,QuadAmb];rw[wb,y4,ls,qd];refine q6 rfl fun S_sh _=>?_;rw[y4,ls,qd];refine q6 rfl fun tb _=>?_;rw[y4,ls,qd];refine q6 rfl fun ta _=>?_
 by_cases hval:h4 S_sh tb ta
 {
rw[dc hval,y4,ls,qd];refine q6 rfl fun Δ _=>?_;rw[y4,ls,qd,qd];rw[wb];refine q6 rfl fun w1 _=>?_
by_cases hu:Int.gcd w1 (((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℤ)*Δ)=1
. rw[v8 hu,ls]
  have w0 :(∑ v∈cfg.physGoodV,(if z (S_sh,tb,ta,Δ,w1,v) then h0 (S_sh,tb,ta,Δ,w1,v) else 0)/(cfg.A_box*cfg.B_box))=(cfg.κ_J*(1/(((cfg.J_aux+1:ℕ):ℝ)^cfg.k))*(1/cfg.V_tot))*(o (∏ i:Fin cfg.k,(ta i).1) (∏ i:Fin cfg.k,(tb i).1) Δ*(((cfg.physGoodV.filter fun v=>¬ q08 cfg lam (q0q (h6 hval)) ((q0f cfg.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)/(v.vec.1.natAbs:ℝ))/\(0:ℝ)<=(w1:ℝ)+G.a3 (G.cellOf cfg v).2.2*(((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℤ)*Δ:ℝ)/\(w1:ℝ)+G.a3 (G.cellOf cfg v).2.2*(((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℤ)*Δ:ℝ)<=17/\(((∏ i:Fin cfg.k,(tb i).1)*(∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p):ℕ):ℤ) ∣ v.vec.1/\(((∏ i:Fin cfg.k,(ta i).1)*(∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p):ℕ):ℤ) ∣ (q1o cfg.h v.vec.1.natAbs v.vec.2.natAbs (w1,((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℤ)*Δ)).1).card:ℝ)/(cfg.A_box*cfg.B_box))):=by{
have vt:(∑ v∈cfg.physGoodV,(if z (S_sh,tb,ta,Δ,w1,v) then h0 (S_sh,tb,ta,Δ,w1,v) else 0)/(cfg.A_box*cfg.B_box))=((cfg.physGoodV.filter fun v=>z (S_sh,tb,ta,Δ,w1,v)).card:ℝ)*((cfg.κ_J*(1/(((cfg.J_aux+1:ℕ):ℝ)^cfg.k))*(1/cfg.V_tot)*o (∏ i:Fin cfg.k,(ta i).1) (∏ i:Fin cfg.k,(tb i).1) Δ)/(cfg.A_box*cfg.B_box)):=by
 rw[<-ls,<-wb];unfold h0 q55;dsimp only;rw[qz,w4,fe]
have hw:(cfg.physGoodV.filter fun v=>z (S_sh,tb,ta,Δ,w1,v))=(cfg.physGoodV.filter fun v=>¬ q08 cfg lam (q0q (h6 hval)) ((q0f cfg.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)/(v.vec.1.natAbs:ℝ))/\(0:ℝ)<=(w1:ℝ)+G.a3 (G.cellOf cfg v).2.2*(((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℤ)*Δ:ℝ)/\(w1:ℝ)+G.a3 (G.cellOf cfg v).2.2*(((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℤ)*Δ:ℝ)<=17/\(((∏ i:Fin cfg.k,(tb i).1)*(∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p):ℕ):ℤ) ∣ v.vec.1/\(((∏ i:Fin cfg.k,(ta i).1)*(∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p):ℕ):ℤ) ∣ (q1o cfg.h v.vec.1.natAbs v.vec.2.natAbs (w1,((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℤ)*Δ)).1):=by
 ext v;simp only[q4,z,qbm,h6,hu,bg];constructor
 . rintro ⟨hv,_,hrest⟩;exact ⟨hv,hrest⟩
 . rintro ⟨hv,hrest⟩;exact ⟨hv,hval,hrest⟩
rw[vt,hw];ring}
  exact w0
. rw[qu hu,ls]
  exact qx fun v _=>by
    have c2:¬ z (S_sh,tb,ta,Δ,w1,v):=fun ⟨_,hg,_⟩=>hu hg;rw[qu c2,zero_div]}
 {
rw[ll hval,zk]
have hz:∀ x∈Δset ×ˢ W1set ×ˢ cfg.physGoodV,(if z (S_sh,tb,ta,x) then h0 (S_sh,tb,ta,x) else 0)=0:=fun x _=>by
  rw[qu];rintro ⟨hv,_⟩;exact hval hv
rw[qx hz,zero_div]}
rw[v3];set ErrQ:ℝ:=8*C*((2*W1max+1:ℕ):ℝ)*((G.N1*G.N2*G.N3:ℕ):ℝ)*Smax^3*(Smax^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10)));set MainC:ℝ:=270*BadMeas+810*((BndMax:ℝ)/(G.N3:ℝ));set Wsum:ℝ:=1+88*cfg.L^cfg.A0*(cfg.L^cfg.A0)^2
have h5:0<=MainC:=by
 dsimp only[MainC,BadMeas]
 exact fk (qs (by norm_num) (fk (qs (qs (qs (by norm_num) (qf _)) (qf _)) (vg hY_pos.le _))
   (qs (qs (qs (gj zero_le_two _) (by norm_num)) (z4 _)) (pb _))))
   (qs (by norm_num) (yx (qf _) ji.le))
have h7:0<=ErrQ:=by
 have ht:0< x_ag:=(by linarith);have vc:0<=Smax:=(by dsimp only[Smax];positivity);dsimp only[ErrQ]
 exact qs (qs (qs (qs (qs (by norm_num) jb.le) (qf _)) (qf _)) (gj vc 3))
   (fk (qs (z4 _) (vg ht.le _)) (qs (qs (z4 _) (vg ht.le _)) (vg ht.le _)))
have hr :(∑ S_sh:SShType,∑ tb:Ptuple,∑ ta:Ptuple,if hval:h4 S_sh tb ta then
       let d:=∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p;let b:=∏ i:Fin cfg.k,(tb i).1;let a:=∏ i:Fin cfg.k,(ta i).1
       ∑ Δ∈Δset,o a b Δ*∑ w1∈W1set.filter (fun w1=>Int.gcd w1 ((d:ℤ)*Δ)=1),(((cfg.physGoodV.filter fun v=>¬ q08 cfg lam (q0q (h6 hval)) ((q0f cfg.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)/(v.vec.1.natAbs:ℝ))/\(0:ℝ)<=(w1:ℝ)+G.a3 (G.cellOf cfg v).2.2*((d:ℤ)*Δ:ℝ)/\(w1:ℝ)+G.a3 (G.cellOf cfg v).2.2*((d:ℤ)*Δ:ℝ)<=17/\((b*d:ℕ):ℤ) ∣ v.vec.1/\((a*d:ℕ):ℤ) ∣ (q1o cfg.h v.vec.1.natAbs v.vec.2.natAbs (w1,(d:ℤ)*Δ)).1).card:ℝ)/(cfg.A_box*cfg.B_box))
     else 0)<=
   Wsum*(MainC*∑ S_sh:SShType,∑ tb:Ptuple,∑ ta:Ptuple,(1:ℝ)/((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℝ)*((1:ℝ)/((∏ i:Fin cfg.k,(tb i).1:ℕ):ℝ))*((1:ℝ)/((∏ i:Fin cfg.k,(ta i).1:ℕ):ℝ)))+
   Wsum*(ErrQ*((Fintype.card SShType * Fintype.card Ptuple*Fintype.card Ptuple:ℕ):ℝ)):=by
 have vw:∀ (S_sh:SShType) (tb ta:Ptuple),(if hval:h4 S_sh tb ta then
       let d:=∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p;let b:=∏ i:Fin cfg.k,(tb i).1;let a:=∏ i:Fin cfg.k,(ta i).1
       ∑ Δ∈Δset,o a b Δ*∑ w1∈W1set.filter (fun w1=>Int.gcd w1 ((d:ℤ)*Δ)=1),(((cfg.physGoodV.filter fun v=>¬ q08 cfg lam (q0q (h6 hval)) ((q0f cfg.h v.vec.1.natAbs v.vec.2.natAbs:ℝ)/(v.vec.1.natAbs:ℝ))/\(0:ℝ)<=(w1:ℝ)+G.a3 (G.cellOf cfg v).2.2*((d:ℤ)*Δ:ℝ)/\(w1:ℝ)+G.a3 (G.cellOf cfg v).2.2*((d:ℤ)*Δ:ℝ)<=17/\((b*d:ℕ):ℤ) ∣ v.vec.1/\((a*d:ℕ):ℤ) ∣ (q1o cfg.h v.vec.1.natAbs v.vec.2.natAbs (w1,(d:ℤ)*Δ)).1).card:ℝ)/(cfg.A_box*cfg.B_box))
     else 0)<=
     Wsum*(MainC*((1:ℝ)/((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℝ)*((1:ℝ)/((∏ i:Fin cfg.k,(tb i).1:ℕ):ℝ))*((1:ℝ)/((∏ i:Fin cfg.k,(ta i).1:ℕ):ℝ))))+Wsum*ErrQ:=by
   intro S_sh tb ta
   by_cases hval:h4 S_sh tb ta
   {
rw[dc hval];set d:=∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p;set b:=∏ i:Fin cfg.k,(tb i).1;set a:=∏ i:Fin cfg.k,(ta i).1;set Ps:Finset ℕ:=Finset.univ.biUnion fun i:Fin cfg.k=>insert (ta i).1 (insert (tb i).1 (S_sh i).1)
have k2:(∏ p∈Ps,(1:ℝ)/((p:ℝ)+1))<=(1:ℝ)/(d:ℝ)*((1:ℝ)/(b:ℝ))*((1:ℝ)/(a:ℝ)):=by{
have va:(∏ p∈Ps,p)=a*b*d:=by{
have vs:pv (qa:Finset (Fin cfg.k))
     (fun i=>insert (ta i).1 (insert (tb i).1 (S_sh i).1)):=by
   intro i _ j _ bi;dsimp only[Function.onFun];rw[wr];intro p hi hj;have v1:∀ l:Fin cfg.k,insert (ta l).1 (insert (tb l).1 (S_sh l).1)⊆cfg.P.pool l:=fun l=>nm (ta l).2 (nm (tb l).2 (qh.mp (S_sh l).2).1);exact wr.mp (cfg.P.disjoint_pools i j bi) (v1 i hi) (v1 j hj)
dsimp only[Ps];rw[ew vs]
have c3:∀ i:Fin cfg.k,(∏ p∈insert (ta i).1 (insert (tb i).1 (S_sh i).1),p)=(ta i).1*(tb i).1*(∏ p∈(S_sh i).1,p):=fun i=>by{
rw[zm (by simp[(hval.1 i).2.2,(hval.1 i).2.1]),
   zm (hval.1 i).1];ring}
simp_rw[c3,zi];rfl}
have h9:(∏ p∈Ps,(1:ℝ)/((p:ℝ)+1))<=∏ p∈Ps,(1:ℝ)/(p:ℝ):=by{
refine q1q Ps _ _ (fun _ _=>by positivity) fun p hp=>?_
have u3:(0:ℝ)<(p:ℝ):=by{
obtain ⟨i,_,hi⟩:=w6.mp hp
rcases wz.mp hi with rfl | hi1
. exact wc.mpr (cfg.P.prime_mem i _ (ta i).2).pos
. rcases wz.mp hi1 with rfl | hi2
  . exact wc.mpr (cfg.P.prime_mem i _ (tb i).2).pos
  . exact wc.mpr (cfg.P.prime_mem i _ ((qh.mp (S_sh i).2).1 hi2)).pos}
exact gh u3 (by linarith)}
refine h9.trans_eq ?_;have ja:(∏ p∈Ps,(1:ℝ)/(p:ℝ))=(1:ℝ)/((∏ p∈Ps,p:ℕ):ℝ):=(by simp only[de,bk,d4]);rw[ja,va,zj,zj];ring}
have uv:∀ Δ:ℤ,0<=o a b Δ:=fun Δ=>by
  dsimp only[o];unfold q6b;split_ifs <;> positivity
calc (∑ Δ∈Δset,o a b Δ*_)
   <= ∑ Δ∈Δset,o a b Δ*(MainC*(∏ p∈Ps,(1:ℝ)/((p:ℝ)+1))+ErrQ):=qc fun Δ hΔ=>q5 (hq S_sh tb ta hval Δ hΔ) (uv Δ)
  _ = (∑ Δ∈Δset,o a b Δ)*(MainC*(∏ p∈Ps,(1:ℝ)/((p:ℝ)+1))+ErrQ):=(vj _ _ _).symm
  _ <=Wsum*(MainC*((1:ℝ)/(d:ℝ)*((1:ℝ)/(b:ℝ))*((1:ℝ)/(a:ℝ)))+ErrQ):=by{
have u1:=zb (q5 k2 h5) (le_refl ErrQ)
have hm:0<=MainC*(∏ p∈Ps,(1:ℝ)/((p:ℝ)+1))+ErrQ:=by
  exact fk (qs h5 (zt fun _ _=>by positivity)) h7
exact ql (hb a b) u1 hm (by dsimp only[Wsum];positivity)}
  _ = _:=by ring}
   {
rw[ll hval]
exact fk (qs (by dsimp only[Wsum];positivity) (qs h5 (by positivity)))
  (qs (by dsimp only[Wsum];positivity) h7)}
 refine (qc fun S_sh _=>qc fun tb _=>qc fun ta _=>vw S_sh tb ta).trans_eq ?_;simp only[zc,<-qd,qz,wj,w4];push_cast;ring
have ho :cfg.κ_J*(1/(((cfg.J_aux+1:ℕ):ℝ)^cfg.k))*(1/cfg.V_tot)*(∑ S_sh:SShType,∑ tb:Ptuple,∑ ta:Ptuple,(1:ℝ)/((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℝ)*((1:ℝ)/((∏ i:Fin cfg.k,(tb i).1:ℕ):ℝ))*((1:ℝ)/((∏ i:Fin cfg.k,(ta i).1:ℕ):ℝ)))<=1:=by{
have jt :(∑ S_sh:SShType,∑ tb:Ptuple,∑ ta:Ptuple,(1:ℝ)/((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℝ)*((1:ℝ)/((∏ i:Fin cfg.k,(tb i).1:ℕ):ℝ))*((1:ℝ)/((∏ i:Fin cfg.k,(ta i).1:ℕ):ℝ)))=(∑ S_sh:SShType,(1:ℝ)/((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℝ))*(∑ tb:Ptuple,(1:ℝ)/((∏ i:Fin cfg.k,(tb i).1:ℕ):ℝ))*(∑ ta:Ptuple,(1:ℝ)/((∏ i:Fin cfg.k,(ta i).1:ℕ):ℝ)):=by simp_rw[<-qd,<-vj,<-qd,<-vj]
have k1:(∑ t:Ptuple,(1:ℝ)/((∏ i:Fin cfg.k,(t i).1:ℕ):ℝ))=cfg.V_tot:=by{
have h9:(∑ t:Ptuple,(1:ℝ)/((∏ i:Fin cfg.k,(t i).1:ℕ):ℝ))=∑ t:Ptuple,∏ i:Fin cfg.k,(1:ℝ)/((t i).1:ℝ):=
  q6 rfl fun t _=>by simp only[d4,de,bk]
rw[h9,<-dl (fun i (p:q01 cfg.P i)=>(1:ℝ)/(p.1:ℝ))];unfold Mod8bDynCfg.V_tot;refine vx rfl fun i _=>?_;rw[bv (cfg.P.pool i) (fun p=>(1:ℝ)/(p:ℝ)),<-cfg.hV_eq i]}
have kd:(∑ S_sh:SShType,(1:ℝ)/((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℝ))<=cfg.V_tot^cfg.J_aux/((cfg.J_aux.factorial:ℝ)^cfg.k):=by{
have h9:(∑ S_sh:SShType,(1:ℝ)/((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℝ))=∏ i:Fin cfg.k,∑ S∈(cfg.P.pool i).powersetCard cfg.J_aux,∏ p∈S,(1:ℝ)/(p:ℝ):=by{
have ja:(∑ S_sh:SShType,(1:ℝ)/((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℝ))=∑ S_sh:SShType,∏ i:Fin cfg.k,∏ p∈(S_sh i).1,(1:ℝ)/(p:ℝ):=
  q6 rfl fun S_sh _=>by simp only[d4,de,bk]
rw[ja,<-dl (fun i (S:{ S:Finset ℕ // S∈(cfg.P.pool i).powersetCard cfg.J_aux })=>∏ p∈S.1,(1:ℝ)/(p:ℝ))];refine vx rfl fun i _=>bv ((cfg.P.pool i).powersetCard cfg.J_aux) (fun S=>∏ p∈S,(1:ℝ)/(p:ℝ))}
rw[h9]
have c1:(∏ i:Fin cfg.k,∑ S∈(cfg.P.pool i).powersetCard cfg.J_aux,∏ p∈S,(1:ℝ)/(p:ℝ))<=∏ i:Fin cfg.k,(cfg.P.V i)^cfg.J_aux/(cfg.J_aux.factorial:ℝ):=q1q qa _ _
    (fun _ _=>qw fun _ _=>zt fun _ _=>by positivity)
    fun i _=>by{
have hp:=q59 (A:=cfg.P.pool i) (f:=fun p=>(1:ℝ)/(p:ℝ))
   (fun _ _=>by positivity) cfg.J_aux
rwa[<-cfg.hV_eq i] at hp}
refine c1.trans_eq ?_;unfold Mod8bDynCfg.V_tot;rw[py,p8,zr,wj,wn]}
rw[jt,k1];have js:((cfg.J_aux+1).factorial:ℝ)=((cfg.J_aux+1:ℕ):ℝ)*(cfg.J_aux.factorial:ℝ):=(by rw[Nat.factorial_succ];push_cast;ring)
have j0:cfg.κ_J*(1/(((cfg.J_aux+1:ℕ):ℝ)^cfg.k))*(1/cfg.V_tot)=(cfg.J_aux.factorial:ℝ)^cfg.k*cfg.V_tot^(-((cfg.J_aux+2:ℕ):ℝ)):=by
  unfold Mod8bDynCfg.κ_J;rw[js,b6,z8 hV_pos.le,z8 hV_pos.le,qq,qq];have ab:(((cfg.J_aux+1:ℕ):ℝ)^cfg.k)≠0:=tz _ (ds.mpr (xb _));rw[pow_succ cfg.V_tot (cfg.J_aux+1)];field_simp [ab,hV_pos.ne']
rw[j0];refine (q5 (q7 (q7 kd hV_pos.le) hV_pos.le) (qs (gj (qf _) _) (vg hV_pos.le _))).trans_eq ?_;have b0:(cfg.J_aux.factorial:ℝ)^cfg.k≠0:=tz _ (ds.mpr (pj _));rw[z8 hV_pos.le,qq,show cfg.J_aux+2=cfg.J_aux+1+1 by omega,pow_succ,pow_succ]
field_simp [b0,hV_pos.ne']}
have hl:((Fintype.card SShType * Fintype.card Ptuple*Fintype.card Ptuple:ℕ):ℝ)<=(Pcard:ℝ)^(cfg.J_aux+2):=by{
have b4:∀ n r:ℕ,n.choose r<=n^r:=fun n r=>by{
induction r with
| zero=>simp
| succ r ih=>
  have h9:=Nat.choose_succ_right_eq n r
  have ja:n.choose (r+1)*(r+1)<=n^(r+1):=by{
calc n.choose (r+1)*(r+1)=n.choose r*(n-r):=h9
 _ <=n^r*n:=mw ih (Nat.sub_le n r)
 _ = n^(r+1):=by rw[pow_succ]}
  exact c9 (e4 _ (yn r)) ja}
have wt:Fintype.card SShType<=Pcard^cfg.J_aux:=by
  dsimp only[SShType,Pcard];rw[eb,<-p8];refine co fun i _=>?_;rw[lu,ni];exact b4 _ _
have w2:Fintype.card Ptuple=Pcard:=by
  dsimp only[Ptuple,Pcard,q01];rw[eb];exact vx rfl fun i _=>lu _
have wv:Fintype.card SShType * Fintype.card Ptuple*Fintype.card Ptuple<=Pcard^(cfg.J_aux+2):=by
  rw[w2,show cfg.J_aux+2=cfg.J_aux+1+1 by omega,pow_succ,pow_succ]
  exact yw _ (yw _ wt)
exact_mod_cast wv}
have j1:0<=cfg.κ_J*(1/(((cfg.J_aux+1:ℕ):ℝ)^cfg.k))*(1/cfg.V_tot):=by positivity
have hn:(1:ℝ)/(((cfg.J_aux+1:ℕ):ℝ)^cfg.k)<=1:=by
 rw[gm (n8 (wc.mpr (yn _)) _)];exact gi (by exact_mod_cast (yn cfg.J_aux))
have h8:0<=Wsum:=(by dsimp only[Wsum];positivity);have h9:=q5 hr j1;rw[sb] at h9
have ug :(cfg.κ_J*(1/(((cfg.J_aux+1:ℕ):ℝ)^cfg.k))*(1/cfg.V_tot))*(Wsum*(MainC*∑ S_sh:SShType,∑ tb:Ptuple,∑ ta:Ptuple,(1:ℝ)/((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℝ)*((1:ℝ)/((∏ i:Fin cfg.k,(tb i).1:ℕ):ℝ))*((1:ℝ)/((∏ i:Fin cfg.k,(ta i).1:ℕ):ℝ))))<=Wsum*MainC:=by
 have a0:(cfg.κ_J*(1/(((cfg.J_aux+1:ℕ):ℝ)^cfg.k))*(1/cfg.V_tot))*(Wsum*(MainC*∑ S_sh:SShType,∑ tb:Ptuple,∑ ta:Ptuple,(1:ℝ)/((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℝ)*((1:ℝ)/((∏ i:Fin cfg.k,(tb i).1:ℕ):ℝ))*((1:ℝ)/((∏ i:Fin cfg.k,(ta i).1:ℕ):ℝ))))=(Wsum*MainC)*((cfg.κ_J*(1/(((cfg.J_aux+1:ℕ):ℝ)^cfg.k))*(1/cfg.V_tot))*∑ S_sh:SShType,∑ tb:Ptuple,∑ ta:Ptuple,(1:ℝ)/((∏ i:Fin cfg.k,∏ p∈(S_sh i).1,p:ℕ):ℝ)*((1:ℝ)/((∏ i:Fin cfg.k,(tb i).1:ℕ):ℝ))*
        ((1:ℝ)/((∏ i:Fin cfg.k,(ta i).1:ℕ):ℝ))):=by ring
 rw[a0];exact (q5 ho (qs h8 h5)).trans_eq (wh _)
have up :(cfg.κ_J*(1/(((cfg.J_aux+1:ℕ):ℝ)^cfg.k))*(1/cfg.V_tot))*(Wsum*(ErrQ*((Fintype.card SShType * Fintype.card Ptuple*Fintype.card Ptuple:ℕ):ℝ)))<=Wsum*(cfg.κ_J*(1/cfg.V_tot)*(Pcard:ℝ)^(cfg.J_aux+2)*ErrQ):=by{
have hy:cfg.κ_J*(1/(((cfg.J_aux+1:ℕ):ℝ)^cfg.k))*(1/cfg.V_tot)<=cfg.κ_J*(1/cfg.V_tot):=by
  have:=q5 hn he.le;rw[wh] at this;exact q7 this (one_div_nonneg.mpr hV_pos.le)
have u2:Wsum*(ErrQ*((Fintype.card SShType * Fintype.card Ptuple*Fintype.card Ptuple:ℕ):ℝ))<=Wsum*(ErrQ*(Pcard:ℝ)^(cfg.J_aux+2)):=q5 (q5 hl h7) h8
calc _ <=(cfg.κ_J*(1/cfg.V_tot))*(Wsum*(ErrQ*(Pcard:ℝ)^(cfg.J_aux+2))):=ql hy u2 (qs h8 (qs h7 (qf _)))
       (qs he.le (one_div_nonneg.mpr hV_pos.le))
  _ = _:=by ring}
calc _ <=Wsum*MainC+Wsum*(cfg.κ_J*(1/cfg.V_tot)*(Pcard:ℝ)^(cfg.J_aux+2)*ErrQ):=h9.trans (zb ug up)
 _ = Wsum*(MainC+cfg.κ_J*(1/cfg.V_tot)*(Pcard:ℝ)^(cfg.J_aux+2)*ErrQ):=by ring
 _ = _:=by dsimp only[Wsum,MainC,ErrQ];ring}
 calc ‖q2c (fun _ : cfg.PhysState=>cfg.κ_J) cfg.fD
       (q0k (fun _ : cfg.PhysState=>cfg.κ_J) cfg.TD cfg.fD) -
     q2c (fun _ : cfg.PhysState=>cfg.κ_J) cfg.fD
       (q0k (fun _ : cfg.PhysState=>cfg.κ_J) (q5q cfg lam) cfg.fD)‖/
       (cfg.A_box*cfg.B_box)
   <= (2*sup_f^2*∑ s:cfg.PhysState,if s.1.1∈cfg.physGoodV/\¬ q10 cfg lam s then ∑ t:cfg.PhysState,if t.1.1∈cfg.physGoodV then cfg.κ_J^2*‖cfg.TD s t‖ else 0 else 0)/(cfg.A_box*cfg.B_box):=qm uf hd.le
  _ = 2*sup_f^2*((∑ s:cfg.PhysState,if s.1.1∈cfg.physGoodV/\¬ q10 cfg lam s then ∑ t:cfg.PhysState,if t.1.1∈cfg.physGoodV then cfg.κ_J^2*‖cfg.TD s t‖ else 0 else 0)/
       (cfg.A_box*cfg.B_box)):=by ring
  _ <=2*sup_f^2*((∑ q∈Qset,h0 q)/(cfg.A_box*cfg.B_box)):=q5 (qm ha hd.le) (qs zero_le_two (z4 _))
  _ <=_:=(q5 hf (qs zero_le_two (z4 _))).trans_eq (by ring)
def q1c (cfg:Mod8bDynCfg):ℕ:=⌊82000*(cfg.R:ℝ)*cfg.D*cfg.Y⌋₊+32
def ju (cfg:Mod8bDynCfg):Finset (ℤ × ℤ):=
 let W:=q1c cfg
 (q9 (-(W:ℤ)) (W:ℤ) ×ˢ q9 (-(W:ℤ)) (W:ℤ)).filter fun w=>Int.gcd w.1 w.2=1
def q13 (cfg:Mod8bDynCfg):{ z:ℤ × ℤ // z∈ju cfg }:=⟨(1,0),by
 unfold ju q1c;simp only[q4,v9,qk]
 refine ⟨⟨⟨by omega,by omega⟩,⟨by omega,by omega⟩⟩,by decide⟩⟩
abbrev js (cfg:Mod8bDynCfg) (M0:ℕ):=LifetimeState cfg.P cfg.J_aux M0 (ju cfg)
def q0m (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (w:ℤ × ℤ):Prop:=
 let s:=G.a1 Q.1;let t0:=G.a2 Q.2.1;let r:=G.a3 Q.2.2;let τ:=jy r w
 (1:ℝ)<=s*τ/\s*τ<=16/\
 (1:ℝ)<=t0*τ+((cfg.h:ℝ)/(cfg.A_box*cfg.B_box*s))*(w.2:ℝ)/\
 t0*τ+((cfg.h:ℝ)/(cfg.A_box*cfg.B_box*s))*(w.2:ℝ)<=2
lemma q31 {o:Mod8bDynCfg} {G:Mod8bGrid} {Q:G.Cell} {w:ℤ × ℤ}
  (h:q0m o G Q w) :
  (1/16:ℝ)<=jy (G.a3 Q.2.2) w/\jy (G.a3 Q.2.2) w<=16:=by
 have v:=G.cell_bounds Q;have h2:(1:ℝ)<=G.a1 Q.1:=v.1;have z:G.a1 Q.1<=16:=v.2.1.trans v.2.2.1;have l:(0:ℝ)< G.a1 Q.1:=by linarith
 have h1:(1:ℝ)<=G.a1 Q.1*jy (G.a3 Q.2.2) w:=h.1;have h0:G.a1 Q.1*jy (G.a3 Q.2.2) w<=16:=h.2.1;have i:(0:ℝ)< jy (G.a3 Q.2.2) w:=by nlinarith
 exact ⟨by nlinarith,by nlinarith⟩
def q1d (r:ℝ) (w:ℤ × ℤ):ℝ:=jy r (q32 w)/jy r w
def q4l {cfg:Mod8bDynCfg}
  (act:(i:Fin cfg.k)->Fin (cfg.J_aux+1)->q01 cfg.P i):Finset ℕ:=
 (qa:Finset (Fin cfg.k->Fin (cfg.J_aux+1))).image fun idx=>(∏ i:Fin cfg.k,∏ h:Fin (cfg.J_aux+1),(act i h).1)/(∏ i:Fin cfg.k,(act i (idx i)).1)
lemma qc0 {l:Mod8bDynCfg}
  (o:(i:Fin l.k)->Fin (l.J_aux+1)->q01 l.P i) :
  (∏ i:Fin l.k,∏ h:Fin l.J_aux,(o i h.castSucc).1)∈q4l o:=by
 refine vl.mpr ⟨fun _=>v5 l.J_aux,qe _,?_⟩
 have v:(∏ i:Fin l.k,∏ h:Fin (l.J_aux+1),(o i h).1)=(∏ i:Fin l.k,∏ h:Fin l.J_aux,(o i h.castSucc).1)*(∏ i:Fin l.k,(o i (v5 l.J_aux)).1):=by
  rw[<-zi];exact vx rfl fun i _=>kx (fun h=>(o i h).1)
 have z:0< ∏ i:Fin l.k,(o i (v5 l.J_aux)).1:=vp fun i _=>(l.P.prime_mem i _ (o i (v5 l.J_aux)).2).pos;rw[v,ii _ z]
def q14 (cfg:Mod8bDynCfg) (lam:Fin cfg.k->ℝ) (r:ℝ) {M0:ℕ}
  (s:js cfg M0):Prop:=
 q08 cfg lam (q4l s.active) (q1d r s.w.1)
abbrev q19 (cfg:Mod8bDynCfg):=(i:Fin cfg.k)->ws (Fin (cfg.J_aux+1))
def jw {cfg:Mod8bDynCfg} {M0:ℕ} (perm:q19 cfg)
  (s:js cfg M0):js cfg M0:=
 ⟨s.w,fun i h=>s.active i (perm i h),s.inactive⟩
lemma qnw {cfg:Mod8bDynCfg} {M0:ℕ} (p1 p2:q19 cfg)
 (s:js cfg M0) :
 jw p1 (jw p2 s)=jw (fun i=>p2 i*p1 i) s:=rfl
lemma qer {o:Mod8bDynCfg} {M0:ℕ} (l:q19 o)
  (s t:js o M0) :
  jw l s=t<->jw (fun i=>(l i).symm) t=s:=by
 constructor <;> rintro rfl
 . cases s;unfold jw;simp
 . cases t;unfold jw;simp
lemma qf0 {l:Mod8bDynCfg} {M0:ℕ} (o:q19 l)
  (s:js l M0) :
  jz l.P (ju l) (jw o s)=jz l.P (ju l) s:=by
 unfold jz jw;refine vx rfl fun i _=>qt (·*_) ?_;exact ue (o i) (fun h=>q00 l.P i (s.active i h).1)
lemma qcw {o:Mod8bDynCfg} {M0:ℕ} (l:q19 o)
  (s:js o M0) :
  q4l (jw l s).active=q4l s.active:=by
 have v:∀ i:Fin o.k,(∏ h:Fin (o.J_aux+1),(s.active i (l i h)).1)=∏ h:Fin (o.J_aux+1),(s.active i h).1:=fun i=>ue (l i) (fun h=>(s.active i h).1);ext d;simp only[q4l,jw,vl,qe,bg];simp_rw[v];constructor
 . rintro ⟨idx,rfl⟩;exact ⟨fun i=>l i (idx i),rfl⟩
 . rintro ⟨idx,rfl⟩;exact ⟨fun i=>(l i).symm (idx i),by simp⟩
lemma qbl {i:Mod8bDynCfg} {M0:ℕ} (lam:Fin i.k->ℝ) (r:ℝ)
  (l:q19 i) (s:js i M0) :
  q14 i lam r (jw l s)<->q14 i lam r s:=by
 unfold q14;rw[qcw];rfl
lemma q6f {o:Mod8bDynCfg} {M0:ℕ} (l:q19 o)
  (s:js o M0) :
  q0p (jw l s)<->q0p s:=by
 unfold q0p qgg jw;refine and_congr (forall_congr' fun i=>?_) Iff.rfl
 have v:((List.finRange (o.J_aux+1)).map (l i)).Perm (List.finRange (o.J_aux+1)):=(List.perm_ext_iff_of_nodup ((List.nodup_finRange _).map (l i).injective) (List.nodup_finRange _)).mpr
   fun x=>by simp only[e8,List.mem_finRange,bg,iff_true];exact ⟨(l i).symm x,by simp⟩
 have z:(List.ofFn fun h:Fin (o.J_aux+1)=>(s.active i (l i h)).1).Perm
   (List.ofFn fun h:Fin (o.J_aux+1)=>(s.active i h).1):=by
  rw[o3,o3,
   show (fun h:Fin (o.J_aux+1)=>(s.active i (l i h)).1)=(fun h:Fin (o.J_aux+1)=>(s.active i h).1) ∘ l i from rfl,
   ← List.map_map]
  exact v.map _
 exact (z.append_right _).nodup_iff
abbrev q0l (cfg:Mod8bDynCfg):={ z:ℤ × ℤ // z∈ju cfg }
abbrev q1r (cfg:Mod8bDynCfg):=(i:Fin cfg.k)->q01 cfg.P i
def q1h (cfg:Mod8bDynCfg) (M0:ℕ) (s t:js cfg M0):ℂ:=((((qa.filter fun perm:q19 cfg=>jw perm s=t).card:ℝ)/((((cfg.J_aux+1).factorial:ℝ)^cfg.k)*jz cfg.P (ju cfg) t):ℝ):ℂ)
lemma qbi (i:Mod8bDynCfg) :(Fintype.card (q19 i):ℝ)=(((i.J_aux+1).factorial:ℝ)^i.k):=by
 unfold q19;rw[eb];simp only[uq,wn,zr,wj,kj]
private lemma qkv {S P:Type*} [Fintype S] [DecidableEq S] [Fintype P]
  {μ:S->ℝ} (h0:∀ t,μ t≠0) {F:ℝ} (_h1:F≠0) (i:P->S) (f:S->ℂ) :
  (∑ t:S,((((qa.filter fun p:P=>i p=t).card:ℝ)/(F*μ t):ℝ):ℂ)*f t*(μ t:ℂ))=((1/F:ℝ):ℂ)*∑ p:P,f (i p):=by
 have v:∀ t:S,((((qa.filter fun p:P=>i p=t).card:ℝ)/(F*μ t):ℝ):ℂ)*f t*(μ t:ℂ)=((1/F:ℝ):ℂ)*∑ p:P,if i p=t then f (i p) else 0:=fun t=>by{
set l:ℕ:=(qa.filter fun p:P=>i p=t).card
have z:(∑ p:P,if i p=t then f (i p) else 0)=((l:ℝ):ℂ)*f t:=by{
rw[<-wb]
calc (∑ p∈qa.filter (fun p:P=>i p=t),f (i p))
  = ∑ _p∈qa.filter (fun p:P=>i p=t),f t:=
      q6 rfl fun p hp=>by rw[(q4.mp hp).2]
 _ = _:=by rw[qz,w4,yt]}
have o:(l:ℝ)/(F*μ t)*μ t=(1/F)*(l:ℝ):=by rw[div_mul_eq_div_div,div_mul_cancel₀ _ (h0 t),one_div_mul_eq_div]
rw[z,mul_right_comm,<-dz,o,dz,w8]}
 simp_rw[v];rw[<-qd,qo];congr 1;refine q6 rfl fun p _=>?_;rw[ak,v8 (qe _)]
lemma qa6 (i:Mod8bDynCfg) (M0:ℕ) (f:js i M0->ℂ)
  (s:js i M0) :
  q0k (jz i.P (ju i)) (q1h i M0) f s=((1/(((i.J_aux+1).factorial:ℝ)^i.k):ℝ):ℂ)*∑ perm:q19 i,f (jw perm s):=by
 unfold q0k q1h
 exact qkv
  (fun t=>(q7n i.P (ju i) t).ne')
  (tz _ (ds.mpr (pj _)))
  (fun perm:q19 i=>jw perm s) f
lemma qj6 (l:Mod8bDynCfg) (M0:ℕ) :qoo (q1h l M0)=q1h l M0:=by{
funext s t
unfold qoo q1h;rw[Complex.conj_ofReal];congr 1
have v:(qa.filter fun perm:q19 l=>jw perm t=s).card=(qa.filter fun perm:q19 l=>jw perm s=t).card:=by{
refine cz (fun perm _=>fun i=>(perm i).symm) ?_ ?_ ?_
. intro perm o;exact q4.mpr ⟨qe _,(qer perm t s).mp (q4.mp o).2⟩
. intro p1 _ p2 _ h;funext i;exact Equiv.symm_bijective.injective (congrFun h i)
. intro perm o;refine ⟨fun i=>(perm i).symm,q4.mpr ⟨qe _,?_⟩,?_⟩
  . exact (qer (fun i=>(perm i).symm) t s).mpr (by simpa using (q4.mp o).2)
  . funext i;simp}
by_cases h0:(qa.filter fun perm:q19 l=>jw perm s=t).card=0
. rw[v,h0];simp
. obtain ⟨p0,z⟩:=fz.mp (z6 h0);have h1:jz l.P (ju l) s=jz l.P (ju l) t:=(by rw[<-(q4.mp z).2,qf0]);rw[v,h1]}
lemma q9m (i:Mod8bDynCfg) (M0:ℕ) (s:js i M0) :q3j (jz i.P (ju i)) (q1h i M0) s=1:=by{
unfold q3j q1h;have l:(0:ℝ)<(((i.J_aux+1).factorial:ℝ)^i.k):=n8 (wc.mpr (dj _)) _
have v:∀ t:js i M0,‖((((qa.filter fun perm:q19 i=>jw perm s=t).card:ℝ)/((((i.J_aux+1).factorial:ℝ)^i.k)*jz i.P (ju i) t):ℝ):ℂ)‖*jz i.P (ju i) t=((qa.filter fun perm:q19 i=>jw perm s=t).card:ℝ)/(((i.J_aux+1).factorial:ℝ)^i.k):=fun t=>by
 have o:=q7n i.P (ju i) t;rw[ve,vb,vz (by positivity)]
 field_simp [l.ne',o.ne']
simp_rw[v];rw[<-ls,<-f9]
have z:(∑ t:js i M0,(qa.filter fun perm:q19 i=>jw perm s=t).card)=Fintype.card (q19 i):=by
 rw[<-wj (α:=q19 i)];exact md qa qa (fun perm=>jw perm s) |>.trans (by simp)
rw[z,qbi,div_self l.ne']}
lemma qhq (i:Mod8bDynCfg) (M0:ℕ) :q0x (jz i.P (ju i)) (q1h i M0) 1:=by{
have l:∀ t,q98 (jz i.P (ju i)) (q1h i M0) t<=1:=fun t=>by
 have heq:q98 (jz i.P (ju i)) (q1h i M0) t=q3j (jz i.P (ju i)) (q1h i M0) t:=by
  unfold q98 q3j;refine q6 rfl fun s _=>?_;have o:=congrFun (congrFun (qj6 i M0) t) s;unfold qoo at o;rw[<-o,kc]
 rw[heq,q9m]
simpa using q4d (q29 i.P (ju i)) (q1h i M0)
 wm wm (fun s=>(q9m i M0 s).le) l}
lemma qfd (i:Mod8bDynCfg) (M0:ℕ)
  (K:js i M0->js i M0->ℂ) (s t:js i M0) :
  qhb (jz i.P (ju i)) (q1h i M0) K s t=((1/(((i.J_aux+1).factorial:ℝ)^i.k):ℝ):ℂ)*∑ perm:q19 i,K (jw perm s) t:=by
 have h:=qa6 i M0 (fun u=>K u t) s;unfold q0k at h;unfold qhb;refine (q6 rfl fun u _=>by ring).trans h
def q4s (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (lam:Fin cfg.k->ℝ) {M0:ℕ}
  (Kval:ℤ->ℕ->ℕ->ℂ) (s t:js cfg M0):ℂ:=
 let d:ℕ:=∏ i:Fin cfg.k,∏ h:Fin cfg.J_aux,(s.active i h.castSucc).1;let b:ℕ:=∏ i:Fin cfg.k,(s.active i (v5 cfg.J_aux)).1;let a:ℕ:=∏ i:Fin cfg.k,(t.active i (v5 cfg.J_aux)).1
 if q0m cfg G Q s.w.1/\q0m cfg G Q t.w.1/\q14 cfg lam (G.a3 Q.2.2) s/\q14 cfg lam (G.a3 Q.2.2) t/\(∀ i:Fin cfg.k,s.active i (v5 cfg.J_aux)≠t.active i (v5 cfg.J_aux))/\cfg.D<=(d:ℝ)/\(d:ℝ)<2*cfg.D/\((d:ℕ):ℤ) ∣ q21 s.w.1 t.w.1 then ((cfg.D/(d:ℝ):ℝ):ℂ)*(jv cfg.j a:ℂ)*(jv cfg.j b:ℂ)*Kval (q21 s.w.1 t.w.1/(d:ℤ)) a b
 else 0
def q3f (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (lam:Fin cfg.k->ℝ) {M0:ℕ} :js cfg M0->js cfg M0->ℂ:=q4s cfg G Q lam fun Δ a b=>if Δ=(a:ℤ)-(b:ℤ) then (1:ℂ) else 0
def q4t (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (lam:Fin cfg.k->ℝ) {M0:ℕ} :js cfg M0->js cfg M0->ℂ:=q4s cfg G Q lam fun Δ a b=>q6s cfg.b cfg.A0 cfg.L cfg.Y Δ (a:ℤ) (b:ℤ)
def q05 (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (lam:Fin cfg.k->ℝ) {M0:ℕ} :js cfg M0->js cfg M0->ℂ:=q4s cfg G Q lam fun Δ a b=>q2k cfg.b cfg.A0 cfg.L cfg.Y Δ (a:ℤ) (b:ℤ)
lemma qlw (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (lam:Fin l.k->ℝ) {M0:ℕ}
   (s t:js l M0) :
   q05 l G Q lam s t=q3f l G Q lam s t-q4t l G Q lam s t:=by
 unfold q05 q3f q4t q4s;dsimp only;let d:=∏ i:Fin l.k,∏ h:Fin l.J_aux,(s.active i h.castSucc).1;let a:=∏ i:Fin l.k,(t.active i (v5 l.J_aux)).1;let b:=∏ i:Fin l.k,(s.active i (v5 l.J_aux)).1;change (if q0m l G Q s.w.1/\q0m l G Q t.w.1/\q14 l lam (G.a3 Q.2.2) s/\q14 l lam (G.a3 Q.2.2) t/\(∀ i:Fin l.k,s.active i (v5 l.J_aux)≠t.active i (v5 l.J_aux))/\l.D<=(d:ℝ)/\(d:ℝ)<2*l.D/\((d:ℕ):ℤ) ∣ q21 s.w.1 t.w.1 then ((l.D/(d:ℝ):ℝ):ℂ)*(jv l.j a:ℂ)*(jv l.j b:ℂ)*q2k l.b l.A0 l.L l.Y (q21 s.w.1 t.w.1/(d:ℤ)) (a:ℤ) (b:ℤ) else 0)=(if q0m l G Q s.w.1/\q0m l G Q t.w.1/\q14 l lam (G.a3 Q.2.2) s/\q14 l lam (G.a3 Q.2.2) t/\(∀ i:Fin l.k,s.active i (v5 l.J_aux)≠t.active i (v5 l.J_aux))/\l.D<=(d:ℝ)/\(d:ℝ)<2*l.D/\((d:ℕ):ℤ) ∣ q21 s.w.1 t.w.1 then ((l.D/(d:ℝ):ℝ):ℂ)*(jv l.j a:ℂ)*(jv l.j b:ℂ)*(if q21 s.w.1 t.w.1/(d:ℤ)=(a:ℤ)-(b:ℤ) then (1:ℂ) else 0) else 0) - (if q0m l G Q s.w.1/\q0m l G Q t.w.1/\q14 l lam (G.a3 Q.2.2) s/\q14 l lam (G.a3 Q.2.2) t/\(∀ i:Fin l.k,s.active i (v5 l.J_aux)≠t.active i (v5 l.J_aux))/\l.D<=(d:ℝ)/\(d:ℝ)<2*l.D/\((d:ℕ):ℤ) ∣ q21 s.w.1 t.w.1 then ((l.D/(d:ℝ):ℝ):ℂ)*(jv l.j a:ℂ)*(jv l.j b:ℂ)*q6s l.b l.A0 l.L l.Y (q21 s.w.1 t.w.1/(d:ℤ)) (a:ℤ) (b:ℤ) else 0)
 by_cases o:q0m l G Q s.w.1/\q0m l G Q t.w.1/\q14 l lam (G.a3 Q.2.2) s/\q14 l lam (G.a3 Q.2.2) t/\(∀ i:Fin l.k,s.active i (v5 l.J_aux)≠t.active i (v5 l.J_aux))/\l.D<=(d:ℝ)/\(d:ℝ)<2*l.D/\((d:ℕ):ℤ) ∣ q21 s.w.1 t.w.1
 {
rw[v8 o,v8 o,v8 o]
by_cases ha:jv l.j a=0
. simp[ha]
. by_cases hb:jv l.j b=0
  . simp[hb]
  {
have z:=q0v ha;have h0:=q0v hb
have h1:=q33 l.b (h:=1) zo l.Y_pos (A0:=l.A0) (L:=l.L)
 (t:=q21 s.w.1 t.w.1/(d:ℤ)) (a:=(a:ℤ)) (b':=(b:ℤ))
 (by exact_mod_cast z.2.1.le) (by exact_mod_cast z.2.2.le)
 (by exact_mod_cast h0.2.1.le) (by exact_mod_cast h0.2.2.le)
rw[q7p l.b (h:=1) zo l.Y_pos,q5j l.b (h:=1) zo l.Y_pos] at h1;simp only[b8,one_dvd,↓reduceIte,iq,zf] at h1;have v:=r4 h1.symm
by_cases hΔ:q21 s.w.1 t.w.1/(d:ℤ)=(a:ℤ)-(b:ℤ)
. rw[v8 hΔ] at v ⊢;rw[v,u7]
. rw[qu hΔ] at v ⊢;rw[v,u7]}}
 . rw[qu o,qu o,qu o,ks]
def q23 (cfg:Mod8bDynCfg) (M0:ℕ)
  (geomK:js cfg M0->js cfg M0->ℂ)
  (Sset Iset:Finset (Fin cfg.k)):js cfg M0->js cfg M0->ℂ:=
 qhb (jz cfg.P (ju cfg)) (q1h cfg M0)
  (qhb (jz cfg.P (ju cfg)) (q1s cfg.P (ju cfg) geomK Sset Iset) (q1h cfg M0))
lemma ql8 {α:Type*} [Fintype α] (μ:α->ℝ) (K₁ K₂:α->α->ℂ) :qoo (qhb μ K₁ K₂)=qhb μ (qoo K₂) (qoo K₁):=by
 funext s t;unfold qoo qhb;rw[map_sum]
 refine q6 rfl fun u _=>by simp only[dd,Complex.conj_ofReal];ring
lemma qkt (l:Mod8bDynCfg) (M0:ℕ)
  (h0 o:js l M0->js l M0->ℂ)
  (h4:∀ s t,(∀ i:Fin l.k,∀ h:Fin l.J_aux,s.active i h.castSucc=t.active i h.castSucc)->starRingEnd ℂ (h0 t s)=o s t)
  (Sset Iset:Finset (Fin l.k)) (s t:js l M0) :
  qoo (q23 l M0 h0 Sset Iset) s t=((((∏ i∈Sset,l.P.V i)/(∏ i∈Iset,l.P.V i):ℝ):ℂ))*q23 l M0 o Iset Sset s t:=by
 let h3:js l M0->js l M0->ℂ:=fun a b=>if ∀ i:Fin l.k,∀ h:Fin l.J_aux,a.active i h.castSucc=b.active i h.castSucc then h0 a b else 0;let z:js l M0->js l M0->ℂ:=fun a b=>if ∀ i:Fin l.k,∀ h:Fin l.J_aux,a.active i h.castSucc=b.active i h.castSucc then o a b else 0
 have h6:q1s l.P (ju l) h0 Sset Iset=q1s l.P (ju l) h3 Sset Iset:=by
  funext a b;unfold q1s h3;split_ifs with h1 h2 <;> simp_all
 have h7:q1s l.P (ju l) o Iset Sset=q1s l.P (ju l) z Iset Sset:=by
  funext a b;unfold q1s z;split_ifs with h1 h2 <;> simp_all
 have h8:∀ a b,starRingEnd ℂ (h3 b a)=z a b:=fun a b=>by{
dsimp only[h3,z]
by_cases h:∀ i:Fin l.k,∀ h:Fin l.J_aux,a.active i h.castSucc=b.active i h.castSucc
. rw[v8 (fun i j=>(h i j).symm),v8 h,h4 a b h]
. rw[qu (fun h'=>h fun i j=>(h' i j).symm),qu h,map_zero]}
 unfold q23;rw[h6,h7,ql8,ql8,qj6]
 have h5:qoo (q1s l.P (ju l) h3 Sset Iset)=fun a b=>(((∏ i∈Sset,l.P.V i)/(∏ i∈Iset,l.P.V i):ℝ):ℂ)*q1s l.P (ju l) z Iset Sset a b:=by
  funext a b;exact qlc l.P (ju l) h3 z h8 Sset Iset a b
 rw[h5];unfold qhb;simp_rw[qd,vj];rw[qo];refine q6 rfl fun u _=>q6 rfl fun v _=>by ring
private lemma qhw {k M0:ℕ} (P:PrimePoolData k) (i:Fin k)
  (u3 jt:Bool) (o:q0s P M0 i) (q p':q01 P i) (h0 v:ℕ) :
  (∑ mt:q0s P M0 i,q09 P i u3 jt o mt q p' h0 v/(q00 P i q.1*((1/((o.1.1).factorial:ℝ))*∏ l:Fin o.1.1,q00 P i (o.2 l).1.1)))<=
  if jt then (1/P.V i)*((qa.filter fun r:Fin o.1.1=>(o.2 r).1=p'/\(o.2 r).2.1=v).card:ℝ)
  else q00 P i p'.1:=by
 have he:0< q00 P i q.1:=q1e P i q.1;have hp:0< q00 P i p'.1:=q1e P i p'.1;have hV_pos:0< P.V i:=P.V_pos i;have h9:0< ∏ l:Fin o.1.1,q00 P i (o.2 l).1.1:=vp fun _ _=>q1e P i _;have h6:(0:ℝ)<((o.1.1).factorial:ℝ):=wc.mpr (dj _)
 cases u3 <;> cases jt
 ·
  simp only[Bool.false_eq_true,↓reduceIte,q09];rw[yo o]
  . rw[v8 rfl];field_simp [he.ne',h9.ne',h6.ne'];exact zo
  . intro mt _ hne;rw[qu (Ne.symm hne),zero_div]
  . intro h;exact cy (qe _) h
 ·
  simp only[↓reduceIte,q09]
  have h4:∀ mt:q0s P M0 i,(if h:mt.1.1+1=o.1.1 then (1/P.V i)*((qa.filter fun r:Fin (mt.1.1+1)=>(o.2 ⟨r.1,w3 r.2 h⟩).1=p'/\(o.2 ⟨r.1,w3 r.2 h⟩).2.1=v/\∀ j:Fin mt.1.1,mt.2 j=o.2 ⟨(r.succAbove j).1,w3 (r.succAbove j).2 h⟩).card:ℝ)*q00 P i q.1*q00 P i p'.1*(1/((mt.1.1+1).factorial:ℝ))*(∏ l:Fin mt.1.1,q00 P i (mt.2 l).1.1) else 0)/(q00 P i q.1*((1/((o.1.1).factorial:ℝ))*∏ l:Fin o.1.1,q00 P i (o.2 l).1.1))=(1/P.V i)*∑ r:Fin o.1.1,if (o.2 r).1=p'/\(o.2 r).2.1=v/\(∃ h:mt.1.1+1=o.1.1,∀ j:Fin mt.1.1,mt.2 j=o.2 ⟨((⟨r.1,w3 r.2 h.symm⟩:Fin (mt.1.1+1)).succAbove j).1,w3 ((⟨r.1,w3 r.2 h.symm⟩:Fin (mt.1.1+1)).succAbove j).2 h⟩)
        then (1:ℝ) else 0:=fun mt=>by
    by_cases h:mt.1.1+1=o.1.1
    {
rw[dc h];set S_r:=qa.filter fun r:Fin (mt.1.1+1)=>(o.2 ⟨r.1,w3 r.2 h⟩).1=p'/\(o.2 ⟨r.1,w3 r.2 h⟩).2.1=v/\∀ j:Fin mt.1.1,mt.2 j=o.2 ⟨(r.succAbove j).1,w3 (r.succAbove j).2 h⟩
have h5:(∑ r:Fin o.1.1,if (o.2 r).1=p'/\(o.2 r).2.1=v/\(∃ h':mt.1.1+1=o.1.1,∀ j:Fin mt.1.1,mt.2 j=o.2 ⟨((⟨r.1,w3 r.2 h'.symm⟩:Fin (mt.1.1+1)).succAbove j).1,w3 ((⟨r.1,w3 r.2 h'.symm⟩:Fin (mt.1.1+1)).succAbove j).2 h'⟩) then (1:ℝ) else 0)=(S_r.card:ℝ):=by{
rw[<-wb,qz,w4,wh]
exact_mod_cast (cz (fun (r:Fin o.1.1) _=>(⟨r.1,w3 r.2 h.symm⟩:Fin (mt.1.1+1))) (fun r hr=>q4.mpr ⟨qe _,by
      rcases (q4.mp hr).2 with ⟨h1,h2,_,h3⟩;exact ⟨h1,h2,h3⟩⟩)
    (fun r1 _ r2 _ heq=>y7 (Fin.mk.inj heq))
    (fun r hr=>⟨⟨r.1,w3 r.2 h⟩,q4.mpr ⟨qe _,by
      rcases (q4.mp hr).2 with ⟨h1,h2,h3⟩;exact ⟨h1,h2,h,h3⟩⟩,y7 rfl⟩))}
rw[h5]
by_cases hne:S_r.Nonempty
. obtain ⟨r0,uv⟩:=hne
  rcases (q4.mp uv).2 with ⟨hr_p,_,hr_rest⟩
  have ht:(∏ l:Fin o.1.1,q00 P i (o.2 l).1.1)=q00 P i p'.1*∏ l:Fin mt.1.1,q00 P i (mt.2 l).1.1:=by{
let e:Fin (mt.1.1+1) ≃ Fin o.1.1:=finCongr h;rw[<-ue e (fun l=>q00 P i (o.2 l).1.1),aw _ r0];have hq:(o.2 (e r0)).1=p':=hr_p;rw[hq];congr 1;exact vx rfl fun j _=>by rw[hr_rest j];rfl}
  have hy:((mt.1.1+1).factorial:ℝ)=((o.1.1).factorial:ℝ):=(by rw[h]);rw[ht,hy];have hz:0< ∏ l:Fin mt.1.1,q00 P i (mt.2 l).1.1:=vp fun _ _=>q1e P i _;field_simp [he.ne',hp.ne',hz.ne',h6.ne',hV_pos.ne']
. have uf:S_r.card=0:=r6.mpr (yu.mp hne);rw[uf];simp}
    . rw[ll h,zero_div];symm;rw[ly];right;exact qx fun r _=>by rw[qu (fun h'=>h h'.2.2.choose)]
  simp_rw[h4];rw[<-qd,qo];refine q5 ?_ (by positivity)
  rw[cd,f9];simp only[Nat.cast_ite,b8,k7];refine qc fun r _=>?_
  by_cases hr:(o.2 r).1=p'/\(o.2 r).2.1=v
  {
rw[v8 hr]
have js:∀ mt1 mt2:q0s P M0 i,(∃ h:mt1.1.1+1=o.1.1,∀ j:Fin mt1.1.1,mt1.2 j=o.2 ⟨((⟨r.1,w3 r.2 h.symm⟩:Fin (mt1.1.1+1)).succAbove j).1,w3 ((⟨r.1,w3 r.2 h.symm⟩:Fin (mt1.1.1+1)).succAbove j).2 h⟩)->(∃ h:mt2.1.1+1=o.1.1,∀ j:Fin mt2.1.1,mt2.2 j=o.2 ⟨((⟨r.1,w3 r.2 h.symm⟩:Fin (mt2.1.1+1)).succAbove j).1,w3 ((⟨r.1,w3 r.2 h.symm⟩:Fin (mt2.1.1+1)).succAbove j).2 h⟩)->mt1=mt2:=fun mt1 mt2 ⟨h1,hf1⟩ ⟨h2,hf2⟩=>by
  rcases mt1 with ⟨⟨l1,hl1⟩,f1⟩;rcases mt2 with ⟨⟨l2,hl2⟩,f2⟩
  dsimp only at h1 h2 hf1 hf2;have hl:l1=l2:=(by omega);subst hl;refine Sigma.ext rfl (heq_of_eq (funext fun j=>(hf1 j).trans (hf2 j).symm))
rw[<-wb,qz,w4,wh];have ho:(qa.filter fun mt:q0s P M0 i=>(o.2 r).1=p'/\(o.2 r).2.1=v/\(∃ h:mt.1.1+1=o.1.1,∀ j:Fin mt.1.1,mt.2 j=o.2 ⟨((⟨r.1,w3 r.2 h.symm⟩:Fin (mt.1.1+1)).succAbove j).1,w3 ((⟨r.1,w3 r.2 h.symm⟩:Fin (mt.1.1+1)).succAbove j).2 h⟩)).card<=1:=ui.mpr fun a ha b hb=>js a b (q4.mp ha).2.2.2 (q4.mp hb).2.2.2;exact_mod_cast ho}
  . rw[qu hr];exact (qx fun mt _=>by rw[qu (fun h=>hr ⟨h.1,h.2.1⟩)]).le
 ·
  simp only[Bool.false_eq_true,↓reduceIte,q09];have ji:(((o.1.1+1).factorial:ℝ))=((o.1.1+1:ℕ):ℝ)*((o.1.1).factorial:ℝ):=(by rw[Nat.factorial_succ];push_cast;ring)
  have h4:∀ mt:q0s P M0 i,(if h:o.1.1+1=mt.1.1 then ((qa.filter fun r:Fin (o.1.1+1)=>(mt.2 ⟨r.1,w3 r.2 h⟩).1=q/\(mt.2 ⟨r.1,w3 r.2 h⟩).2.1=h0/\∀ j:Fin o.1.1,o.2 j=mt.2 ⟨(r.succAbove j).1,w3 (r.succAbove j).2 h⟩).card:ℝ)*q00 P i q.1*q00 P i p'.1*(1/((o.1.1+1).factorial:ℝ))*(∏ l:Fin o.1.1,q00 P i (o.2 l).1.1) else 0)/(q00 P i q.1*((1/((o.1.1).factorial:ℝ))*∏ l:Fin o.1.1,q00 P i (o.2 l).1.1))=(q00 P i p'.1/((o.1.1+1:ℕ):ℝ))*∑ r:Fin (o.1.1+1),if ∃ h:o.1.1+1=mt.1.1,(mt.2 ⟨r.1,w3 r.2 h⟩).1=q/\(mt.2 ⟨r.1,w3 r.2 h⟩).2.1=h0/\∀ j:Fin o.1.1,o.2 j=mt.2 ⟨(r.succAbove j).1,w3 (r.succAbove j).2 h⟩ then (1:ℝ) else 0:=fun mt=>by{
by_cases h:o.1.1+1=mt.1.1
. rw[dc h]
  have h5:(∑ r:Fin (o.1.1+1),if ∃ h':o.1.1+1=mt.1.1,(mt.2 ⟨r.1,w3 r.2 h'⟩).1=q/\(mt.2 ⟨r.1,w3 r.2 h'⟩).2.1=h0/\∀ j:Fin o.1.1,o.2 j=mt.2 ⟨(r.succAbove j).1,w3 (r.succAbove j).2 h'⟩ then (1:ℝ) else 0)=((qa.filter fun r:Fin (o.1.1+1)=>(mt.2 ⟨r.1,w3 r.2 h⟩).1=q/\(mt.2 ⟨r.1,w3 r.2 h⟩).2.1=h0/\∀ j:Fin o.1.1,o.2 j=mt.2 ⟨(r.succAbove j).1,w3 (r.succAbove j).2 h⟩).card:ℝ):=by
    rw[<-wb,qz,w4,wh];congr 1;congr 1;ext r;simp[h]
  rw[h5,ji];have j2:((o.1.1+1:ℕ):ℝ)≠0:=ds.mpr (xb _);field_simp [he.ne',h9.ne',h6.ne',j2]
. rw[ll h,zero_div];symm;rw[ly];right;exact qx fun r _=>by rw[qu (fun h'=>h h'.choose)]}
  simp_rw[h4];rw[<-qd,qo]
  have j0:∀ r:Fin (o.1.1+1),(∑ mt:q0s P M0 i,if ∃ h:o.1.1+1=mt.1.1,(mt.2 ⟨r.1,w3 r.2 h⟩).1=q/\(mt.2 ⟨r.1,w3 r.2 h⟩).2.1=h0/\∀ j:Fin o.1.1,o.2 j=mt.2 ⟨(r.succAbove j).1,w3 (r.succAbove j).2 h⟩ then (1:ℝ) else 0)<=1:=fun r=>by{
rw[<-wb,qz,w4,wh]
have ho:(qa.filter fun mt:q0s P M0 i=>∃ h:o.1.1+1=mt.1.1,(mt.2 ⟨r.1,w3 r.2 h⟩).1=q/\(mt.2 ⟨r.1,w3 r.2 h⟩).2.1=h0/\∀ j:Fin o.1.1,o.2 j=mt.2 ⟨(r.succAbove j).1,w3 (r.succAbove j).2 h⟩).card<=1:=by{
refine ui.mpr fun mt1 h1 mt2 h2=>?_;obtain ⟨hl1,k1,hi,hr1⟩:=(q4.mp h1).2;obtain ⟨hl2,k2,hm,u2⟩:=(q4.mp h2).2
rcases mt1 with ⟨⟨l1,hl1'⟩,f1⟩;rcases mt2 with ⟨⟨l2,hl2'⟩,f2⟩
dsimp only at hl1 hl2 k1 k2 hi hm hr1 u2;have hl:l1=l2:=hl1.symm.trans hl2;subst hl;refine Sigma.ext rfl (heq_of_eq (funext fun idx=>?_));let hn:Fin (o.1.1+1):=⟨idx.1,w3 idx.2 hl1.symm⟩
by_cases heq:hn=r
. have hf:idx=⟨r.1,w3 r.2 hl1⟩:=y7 (by simpa[hn] using qt Fin.val heq)
  rw[hf]
  have hw:∀ {x y:q22 P i},x.1=y.1->x.2.1=y.2.1->x=y:=by{
intro x y hq hv;rcases x with ⟨p1,⟨e1,he1⟩⟩;rcases y with ⟨p2,⟨e2,he2⟩⟩;dsimp only at hq hv;subst hq hv;rfl}
  exact hw (k1.trans k2.symm) (hi.trans hm.symm)
. obtain ⟨j,hj⟩:=Fin.exists_succAbove_eq heq
  have hf:idx=⟨(r.succAbove j).1,w3 (r.succAbove j).2 hl1⟩:=
      y7 (by simpa[hn] using qt Fin.val hj.symm)
  rw[hf];exact (hr1 j).symm.trans (u2 j)}
exact_mod_cast ho}
  have hg:(∑ r:Fin (o.1.1+1),∑ mt:q0s P M0 i,if ∃ h:o.1.1+1=mt.1.1,(mt.2 ⟨r.1,w3 r.2 h⟩).1=q/\(mt.2 ⟨r.1,w3 r.2 h⟩).2.1=h0/\∀ j:Fin o.1.1,o.2 j=mt.2 ⟨(r.succAbove j).1,w3 (r.succAbove j).2 h⟩ then (1:ℝ) else 0)<=((o.1.1+1:ℕ):ℝ):=by
    refine (qc fun r _=>j0 r).trans_eq ?_;simp
  have hd:(0:ℝ)<((o.1.1+1:ℕ):ℝ):=wc.mpr (yn _);exact (q5 hg (by positivity)).trans_eq (div_mul_cancel₀ _ hd.ne')
 ·
  simp only[↓reduceIte,q09]
  by_cases h8:0< o.1.1
  {
set m:=o.1.1-1;have z:m+1=o.1.1:=c5 h8;have hd:(0:ℝ)<((m+1:ℕ):ℝ):=wc.mpr (yn m)
have h4:∀ mt:q0s P M0 i,(if h:o.1.1=mt.1.1/\0< o.1.1 then (1/P.V i)*((qa.filter fun rp:Fin (o.1.1-1+1) × Fin (o.1.1-1+1)=>(o.2 ⟨rp.1.1,w3 rp.1.2 (c5 h.2)⟩).1=p'/\(o.2 ⟨rp.1.1,w3 rp.1.2 (c5 h.2)⟩).2.1=v/\(mt.2 ⟨rp.2.1,w3 rp.2.2 ((c5 h.2).trans h.1)⟩).1=q/\(mt.2 ⟨rp.2.1,w3 rp.2.2 ((c5 h.2).trans h.1)⟩).2.1=h0/\∀ j:Fin (o.1.1-1),o.2 ⟨(rp.1.succAbove j).1,w3 (rp.1.succAbove j).2 (c5 h.2)⟩=mt.2 ⟨(rp.2.succAbove j).1,w3 (rp.2.succAbove j).2 ((c5 h.2).trans h.1)⟩).card:ℝ)*q00 P i q.1*q00 P i p'.1*(1/(((o.1.1-1+1).factorial:ℝ)*((o.1.1-1+1:ℕ):ℝ)))*(∏ l:Fin o.1.1,q00 P i (o.2 l).1.1)/q00 P i p'.1 else 0)/(q00 P i q.1*((1/((o.1.1).factorial:ℝ))*∏ l:Fin o.1.1,q00 P i (o.2 l).1.1))=((1/P.V i)/((m+1:ℕ):ℝ))*∑ rp:Fin (m+1) × Fin (m+1),if ∃ h:o.1.1=mt.1.1,(o.2 ⟨rp.1.1,w3 rp.1.2 z⟩).1=p'/\(o.2 ⟨rp.1.1,w3 rp.1.2 z⟩).2.1=v/\(mt.2 ⟨rp.2.1,w3 rp.2.2 (z.trans h)⟩).1=q/\(mt.2 ⟨rp.2.1,w3 rp.2.2 (z.trans h)⟩).2.1=h0/\∀ j:Fin m,o.2 ⟨(rp.1.succAbove j).1,w3 (rp.1.succAbove j).2 z⟩=mt.2 ⟨(rp.2.succAbove j).1,w3 (rp.2.succAbove j).2 (z.trans h)⟩ then (1:ℝ) else 0:=fun mt=>by{
by_cases heq:o.1.1=mt.1.1
. rw[dc ⟨heq,h8⟩]
  have h5:(∑ rp:Fin (m+1) × Fin (m+1),if ∃ h:o.1.1=mt.1.1,(o.2 ⟨rp.1.1,w3 rp.1.2 z⟩).1=p'/\(o.2 ⟨rp.1.1,w3 rp.1.2 z⟩).2.1=v/\(mt.2 ⟨rp.2.1,w3 rp.2.2 (z.trans h)⟩).1=q/\(mt.2 ⟨rp.2.1,w3 rp.2.2 (z.trans h)⟩).2.1=h0/\∀ j:Fin m,o.2 ⟨(rp.1.succAbove j).1,w3 (rp.1.succAbove j).2 z⟩=mt.2 ⟨(rp.2.succAbove j).1,w3 (rp.2.succAbove j).2 (z.trans h)⟩ then (1:ℝ) else 0)=((qa.filter fun rp:Fin (o.1.1-1+1) × Fin (o.1.1-1+1)=>(o.2 ⟨rp.1.1,w3 rp.1.2 (c5 h8)⟩).1=p'/\(o.2 ⟨rp.1.1,w3 rp.1.2 (c5 h8)⟩).2.1=v/\(mt.2 ⟨rp.2.1,w3 rp.2.2 ((c5 h8).trans heq)⟩).1=q/\(mt.2 ⟨rp.2.1,w3 rp.2.2 ((c5 h8).trans heq)⟩).2.1=h0/\∀ j:Fin (o.1.1-1),o.2 ⟨(rp.1.succAbove j).1,w3 (rp.1.succAbove j).2 (c5 h8)⟩=mt.2 ⟨(rp.2.succAbove j).1,w3 (rp.2.succAbove j).2 ((c5 h8).trans heq)⟩).card:ℝ):=by{
rw[<-wb,qz,w4,wh];congr 1;congr 1;ext rp;simp[heq,m]}
  rw[h5];have up:((o.1.1-1+1).factorial:ℝ)=((o.1.1).factorial:ℝ):=(by rw[c5 h8]);rw[up];have j1:((o.1.1-1+1:ℕ):ℝ)=((m+1:ℕ):ℝ):=rfl;rw[j1];field_simp [he.ne',hp.ne',h9.ne',h6.ne',hV_pos.ne',hd.ne']
. rw[ll (fun h=>heq h.1),zero_div];symm;rw[ly];right;exact qx fun rp _=>by rw[qu (fun h'=>heq h'.choose)]}
simp_rw[h4];rw[<-qd,qo,yq]
have hu:∀ (r1 r2:Fin (m+1)),(∑ mt:q0s P M0 i,if ∃ h:o.1.1=mt.1.1,(o.2 ⟨r1.1,w3 r1.2 z⟩).1=p'/\(o.2 ⟨r1.1,w3 r1.2 z⟩).2.1=v/\(mt.2 ⟨r2.1,w3 r2.2 (z.trans h)⟩).1=q/\(mt.2 ⟨r2.1,w3 r2.2 (z.trans h)⟩).2.1=h0/\∀ j:Fin m,o.2 ⟨(r1.succAbove j).1,w3 (r1.succAbove j).2 z⟩=mt.2 ⟨(r2.succAbove j).1,w3 (r2.succAbove j).2 (z.trans h)⟩ then (1:ℝ) else 0)<=if (o.2 ⟨r1.1,w3 r1.2 z⟩).1=p'/\(o.2 ⟨r1.1,w3 r1.2 z⟩).2.1=v then (1:ℝ) else 0:=fun r1 r2=>by{
by_cases hr1:(o.2 ⟨r1.1,w3 r1.2 z⟩).1=p'/\(o.2 ⟨r1.1,w3 r1.2 z⟩).2.1=v
. rw[v8 hr1,<-wb,qz,w4,wh]
  have ho:(qa.filter fun mt:q0s P M0 i=>∃ h:o.1.1=mt.1.1,(o.2 ⟨r1.1,w3 r1.2 z⟩).1=p'/\(o.2 ⟨r1.1,w3 r1.2 z⟩).2.1=v/\(mt.2 ⟨r2.1,w3 r2.2 (z.trans h)⟩).1=q/\(mt.2 ⟨r2.1,w3 r2.2 (z.trans h)⟩).2.1=h0/\∀ j:Fin m,o.2 ⟨(r1.succAbove j).1,w3 (r1.succAbove j).2 z⟩=mt.2 ⟨(r2.succAbove j).1,w3 (r2.succAbove j).2 (z.trans h)⟩).card<=1:=by{
refine ui.mpr fun mt1 h1 mt2 h2=>?_;obtain ⟨hl1,_,_,kd,hi,ja⟩:=(q4.mp h1).2;obtain ⟨hl2,_,_,u1,hm,jb⟩:=(q4.mp h2).2
rcases mt1 with ⟨⟨l1,hl1'⟩,f1⟩;rcases mt2 with ⟨⟨l2,hl2'⟩,f2⟩
dsimp only at hl1 hl2 kd u1 hi hm ja jb;have hl:l1=l2:=hl1.symm.trans hl2;subst hl;refine Sigma.ext rfl (heq_of_eq (funext fun idx=>?_));let hn:Fin (m+1):=⟨idx.1,w3 idx.2 (z.trans hl1).symm⟩
by_cases heq:hn=r2
. have hf:idx=⟨r2.1,w3 r2.2 (z.trans hl1)⟩:=
   y7 (by simpa[hn] using qt Fin.val heq)
  rw[hf]
  have hw:∀ {x y:q22 P i},x.1=y.1->x.2.1=y.2.1->x=y:=by
   intro x y hq hv;rcases x with ⟨p1,⟨e1,he1⟩⟩;rcases y with ⟨p2,⟨e2,he2⟩⟩;dsimp only at hq hv;subst hq hv;rfl
  exact hw (kd.trans u1.symm) (hi.trans hm.symm)
. obtain ⟨j,hj⟩:=Fin.exists_succAbove_eq heq
  have hf:idx=⟨(r2.succAbove j).1,w3 (r2.succAbove j).2 (z.trans hl1)⟩:=
   y7 (by simpa[hn] using qt Fin.val hj.symm)
  rw[hf];exact (ja j).symm.trans (jb j)}
  exact_mod_cast ho
. rw[qu hr1];exact (qx fun mt _=>by
      rw[qu];rintro ⟨_,h1,h2,_⟩;exact hr1 ⟨h1,h2⟩).le}
have hg:(∑ r1:Fin (m+1),∑ r2:Fin (m+1),∑ mt:q0s P M0 i,if ∃ h:o.1.1=mt.1.1,(o.2 ⟨r1.1,w3 r1.2 z⟩).1=p'/\(o.2 ⟨r1.1,w3 r1.2 z⟩).2.1=v/\(mt.2 ⟨r2.1,w3 r2.2 (z.trans h)⟩).1=q/\(mt.2 ⟨r2.1,w3 r2.2 (z.trans h)⟩).2.1=h0/\∀ j:Fin m,o.2 ⟨(r1.succAbove j).1,w3 (r1.succAbove j).2 z⟩=mt.2 ⟨(r2.succAbove j).1,w3 (r2.succAbove j).2 (z.trans h)⟩ then (1:ℝ) else 0)<=((m+1:ℕ):ℝ)*((qa.filter fun r:Fin o.1.1=>(o.2 r).1=p'/\(o.2 r).2.1=v).card:ℝ):=by{
calc _ <=∑ r1:Fin (m+1),∑ _r2:Fin (m+1),if (o.2 ⟨r1.1,w3 r1.2 z⟩).1=p'/\(o.2 ⟨r1.1,w3 r1.2 z⟩).2.1=v then (1:ℝ) else 0:=qc fun r1 _=>qc fun r2 _=>hu r1 r2
  _ = ((m+1:ℕ):ℝ)*∑ r1:Fin (m+1),if (o.2 ⟨r1.1,w3 r1.2 z⟩).1=p'/\(o.2 ⟨r1.1,w3 r1.2 z⟩).2.1=v then (1:ℝ) else 0:=by simp only[qz,wj,wn,w4,<-qd]
  _ = ((m+1:ℕ):ℝ)*((qa.filter fun r:Fin o.1.1=>(o.2 r).1=p'/\(o.2 r).2.1=v).card:ℝ):=by{
congr 1;rw[<-wb,qz,w4,wh];exact_mod_cast (cz (s:=qa.filter fun r:Fin (m+1)=>(o.2 ⟨r.1,w3 r.2 z⟩).1=p'/\(o.2 ⟨r.1,w3 r.2 z⟩).2.1=v) (t:=qa.filter fun r:Fin o.1.1=>(o.2 r).1=p'/\(o.2 r).2.1=v) (fun r _=>(⟨r.1,w3 r.2 z⟩:Fin o.1.1)) (fun r hr=>q4.mpr ⟨qe _,(q4.mp hr).2⟩) (fun r1 _ r2 _ heq=>y7 (Fin.mk.inj heq)) (fun r hr=>⟨⟨r.1,w3 r.2 z.symm⟩,q4.mpr ⟨qe _,(q4.mp hr).2⟩,y7 rfl⟩))}}
exact (q5 hg (by positivity)).trans_eq (by field_simp [hd.ne'])}
  . refine (qx fun mt _=>by rw[ll (fun h=>h8 h.2),zero_div]).le.trans (by positivity)
private lemma q7i (h5:Mod8bDynCfg) (r:ℝ) (w:ℤ × ℤ)
  (o:Int.gcd w.1 w.2=1) (l:jy r w≠0) (v:ℤ) :
  ((ju h5).filter fun w':ℤ × ℤ=>q21 w w'=v/\(1/16:ℝ)<=jy r w'/jy r w/\jy r w'/jy r w<=16).card<=17:=by
 let wHat:=q32 w;have hdet:q21 w wHat=1:=q53 o;let ρ:=q1d r w;let z:ℤ:=⌊(1/16:ℝ)-(v:ℝ)*ρ⌋;let S:=(ju h5).filter fun w':ℤ × ℤ=>q21 w w'=v/\(1/16:ℝ)<=jy r w'/jy r w/\jy r w'/jy r w<=16;let j0Of (w':ℤ × ℤ):ℤ:=q21 w' wHat
 have i:∀ w'∈S,w'=(v*wHat.1+j0Of w'*w.1,v*wHat.2+j0Of w'*w.2):=fun w' hw'=>by{
have h3:q21 w w'=v:=(q4.mp hw').2.1;unfold q21 at hdet h3;unfold j0Of q21;ext <;> dsimp only
. linear_combination -w'.1*hdet+wHat.1*h3
. linear_combination -w'.2*hdet+wHat.2*h3}
 have h8:ko j0Of S:=fun w1 h1 w2 h2 heq=>by
  rw[i w1 h1,i w2 h2,heq]
 have h4:tt j0Of S (q9 z (z+16)):=fun w' hw'=>by{
rcases (q4.mp hw').2 with ⟨_,hlo,hhi⟩
have ha:jy r w'/jy r w=(j0Of w':ℝ)+(v:ℝ)*ρ:=by{
have h7:=i w' hw'
have h6:jy r w'=(v:ℝ)*jy r wHat+(j0Of w':ℝ)*jy r w:=by
 conv_lhs=>rw[h7]
 unfold jy;push_cast;ring
rw[h6];unfold ρ q1d;field_simp [l];ring}
have h6:(z:ℝ)<=(1/16:ℝ)-(v:ℝ)*ρ:=t6 _;have he:(1/16:ℝ)-(v:ℝ)*ρ<(z:ℝ)+1:=mr _;have h9:z<=j0Of w':=by exact_mod_cast (show (z:ℝ)<=(j0Of w':ℝ) by linarith)
have hd:j0Of w'< z+17:=by exact_mod_cast (show (j0Of w':ℝ)<((z+17:ℤ):ℝ) by push_cast;linarith)
exact qk.mpr ⟨h9,by omega⟩}
 have h0:(q9 z (z+16)).card<=17:=by rw[xw];omega
 exact (zy j0Of h4 h8).trans h0
private def q6t {cfg:Mod8bDynCfg} {M0:ℕ} (s:js cfg M0)
  (p':(i:Fin cfg.k)->q01 cfg.P i) :
  (i:Fin cfg.k)->Fin (cfg.J_aux+1)->q01 cfg.P i:=
 fun i=>Fin.snoc (fun h:Fin cfg.J_aux=>s.active i h.castSucc) (p' i)
private lemma q60 (o:Mod8bDynCfg) (M0:ℕ)
   (v:js o M0->js o M0->ℂ)
   (B_w:js o M0->{ z:ℤ × ℤ // z∈ju o }->((i:Fin o.k)->q01 o.P i)->ℝ)
   (he:∀ s w' p',0<=B_w s w' p')
   (hm:∀ s t:js o M0,q0p s->q0p t->(∀ i:Fin o.k,∀ h:Fin o.J_aux,s.active i h.castSucc=t.active i h.castSucc)->‖v s t‖<=B_w s t.w (fun i=>t.active i (v5 o.J_aux)))
   (Sset Iset:Finset (Fin o.k)) (s:js o M0) :
   q3j (jz o.P (ju o))
    (q1s o.P (ju o) v Sset Iset) s<=
   if q0p s then ∑ w':{ z:ℤ × ℤ // z∈ju o },∑ p':(i:Fin o.k)->q01 o.P i,B_w s w' p'*∏ i:Fin o.k,if i∈Iset then (1/o.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=p' i/\((s.inactive i).2 r).2.1=(q04 (p' i).1 w'.1).1).card:ℝ)
         else q00 o.P i (p' i).1
   else 0:=by
 by_cases hs:q0p s
 {
rw[v8 hs];let μ:=jz (J:=o.J_aux) (M0:=M0) o.P (ju o)
let h5:{ z:ℤ × ℤ // z∈ju o } × ((i:Fin o.k)->q01 o.P i) ×
   ((i:Fin o.k)->q0s o.P M0 i)->js o M0:=
 fun x=>⟨x.1,q6t s x.2.1,x.2.2⟩
have ha:Function.Injective h5:=by
 intro x y hq;have hw:x.1=y.1:=qt LifetimeState.w hq;have hi:x.2.2=y.2.2:=qt LifetimeState.inactive hq
 have hp:x.2.1=y.2.1:=funext fun i=>by
   have h1:=congrFun (congrFun (qt LifetimeState.active hq) i) (v5 o.J_aux);simpa only [h5,q6t,Fin.snoc_last] using h1
 exact yk hw (yk hp hi)
have ho:∀ t:js o M0,t ∉ qa.image h5->‖q1s o.P (ju o) v Sset Iset s t‖*μ t=0:=fun t hnot=>by{
have hu:¬ (q0p s/\q0p t/\∀ i:Fin o.k,∀ h:Fin o.J_aux,s.active i h.castSucc=t.active i h.castSucc):=fun hc=>by{
apply hnot;refine vl.mpr ⟨(t.w,fun i=>t.active i (v5 o.J_aux),t.inactive),qe _,?_⟩
cases t with | mk tw ta ti=>
 dsimp only[h5];congr 1;funext i;funext j;refine Fin.lastCases ?_ ?_ j
 . simp[q6t]
 . intro h;simp[q6t,hc.2.2 i h]}
unfold q1s;rw[qu hu,gr,zn]}
have hb:q3j μ (q1s o.P (ju o) v Sset Iset) s=∑ w':{ z:ℤ × ℤ // z∈ju o },∑ p':(i:Fin o.k)->q01 o.P i,∑ inact':(i:Fin o.k)->q0s o.P M0 i,‖q1s o.P (ju o) v Sset Iset s (h5 (w',p',inact'))‖*μ (h5 (w',p',inact')):=by
 unfold q3j;rw[<-bj (Finset.subset_univ (qa.image h5)) (fun t _ h=>ho t h),ba (fun a _ b _ h=>ha h),yq];refine q6 rfl fun _ _=>yq _
rw[hb];refine qc fun w' _=>qc fun p' _=>?_
have h0:∀ (i:Fin o.k) (mt:q0s o.P M0 i),0<=q09 o.P i (decide (i∈Sset)) (decide (i∈Iset)) (s.inactive i) mt
    (s.active i (v5 o.J_aux)) (p' i)
    (q04 (s.active i (v5 o.J_aux)).1 s.w.1).1 (q04 (p' i).1 w'.1).1:=fun i mt=>by
 unfold q09
 cases decide (i∈Sset) <;> cases decide (i∈Iset) <;> dsimp only <;>
   split_ifs <;> try exact zo
 all_goals
   have hV:=o.P.V_pos i;have h1:=q1e o.P i (s.active i (v5 o.J_aux)).1;have h2:=q1e o.P i (p' i).1;have h3:0<=∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1:=zt fun _ _=>(q1e o.P i _).le;have h4:0<=∏ l:Fin mt.1.1,q00 o.P i (mt.2 l).1.1:=zt fun _ _=>(q1e o.P i _).le;positivity
have hf:∀ i:Fin o.k,(∏ h:Fin (o.J_aux+1),q00 o.P i (s.active i h).1)=(∏ h:Fin o.J_aux,q00 o.P i (s.active i h.castSucc).1)*q00 o.P i (s.active i (v5 o.J_aux)).1:=fun i=>kx (fun h=>q00 o.P i (s.active i h).1)
have hd:∀ inact':(i:Fin o.k)->q0s o.P M0 i,‖q1s o.P (ju o) v Sset Iset s (h5 (w',p',inact'))‖*μ (h5 (w',p',inact'))<=B_w s w' p'*∏ i:Fin o.k,q09 o.P i (decide (i∈Sset)) (decide (i∈Iset)) (s.inactive i) (inact' i)
     (s.active i (v5 o.J_aux)) (p' i)
     (q04 (s.active i (v5 o.J_aux)).1 s.w.1).1 (q04 (p' i).1 w'.1).1/
    (q00 o.P i (s.active i (v5 o.J_aux)).1*((1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1)):=fun inact'=>by
 let t:=h5 (w',p',inact');unfold q1s
 by_cases hc:q0p s/\q0p t/\∀ i:Fin o.k,∀ h:Fin o.J_aux,s.active i h.castSucc=t.active i h.castSucc
 {
rw[v8 hc];have h6:0< μ s:=q7n _ _ _;have h7:0< μ t:=q7n _ _ _;have hg:0<=∏ i:Fin o.k,∏ h:Fin o.J_aux,q00 o.P i (s.active i h.castSucc).1:=zt fun _ _=>zt fun _ _=>(q1e _ _ _).le
have hl:0<=∏ i:Fin o.k,q09 o.P i (decide (i∈Sset)) (decide (i∈Iset)) (s.inactive i) (inact' i)
   (s.active i (v5 o.J_aux)) (p' i)
   (q04 (s.active i (v5 o.J_aux)).1 s.w.1).1 (q04 (p' i).1 w'.1).1:=
 zt fun i _=>h0 i (inact' i)
have hr:(∏ i:Fin o.k,∏ h:Fin o.J_aux,q00 o.P i (s.active i h.castSucc).1)*(∏ i:Fin o.k,q09 o.P i (decide (i∈Sset)) (decide (i∈Iset)) (s.inactive i) (inact' i) (s.active i (v5 o.J_aux)) (p' i) (q04 (s.active i (v5 o.J_aux)).1 s.w.1).1 (q04 (p' i).1 w'.1).1)/(μ s*μ t)*μ t=∏ i:Fin o.k,q09 o.P i (decide (i∈Sset)) (decide (i∈Iset)) (s.inactive i) (inact' i)
    (s.active i (v5 o.J_aux)) (p' i)
    (q04 (s.active i (v5 o.J_aux)).1 s.w.1).1 (q04 (p' i).1 w'.1).1/
   (q00 o.P i (s.active i (v5 o.J_aux)).1*((1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1)):=by
 have ht:(∏ i:Fin o.k,∏ h:Fin o.J_aux,q00 o.P i (s.active i h.castSucc).1)*(∏ i:Fin o.k,q09 o.P i (decide (i∈Sset)) (decide (i∈Iset)) (s.inactive i) (inact' i) (s.active i (v5 o.J_aux)) (p' i) (q04 (s.active i (v5 o.J_aux)).1 s.w.1).1 (q04 (p' i).1 w'.1).1)/(μ s*μ t)*μ t=((∏ i:Fin o.k,∏ h:Fin o.J_aux,q00 o.P i (s.active i h.castSucc).1)*(∏ i:Fin o.k,q09 o.P i (decide (i∈Sset)) (decide (i∈Iset)) (s.inactive i) (inact' i) (s.active i (v5 o.J_aux)) (p' i) (q04 (s.active i (v5 o.J_aux)).1 s.w.1).1 (q04 (p' i).1 w'.1).1))/μ s:=(by field_simp [h6.ne',h7.ne']);rw[ht]
 have h9:μ s=(∏ i:Fin o.k,∏ h:Fin o.J_aux,q00 o.P i (s.active i h.castSucc).1)*(∏ i:Fin o.k,q00 o.P i (s.active i (v5 o.J_aux)).1*((1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1)):=by
  dsimp only[μ];unfold jz;simp_rw[hf,w8,zi]
 rw[h9,mul_div_mul_left _ _ (vp fun _ _=>vp fun _ _=>q1e _ _ _).ne',py]
have h8:(fun i=>t.active i (v5 o.J_aux))=p':=funext fun i=>by simp[t,h5,q6t]
have hn:‖v s t‖<=B_w s w' p':=by simpa[t,h5,h8] using hm s t hc.1 hc.2.1 hc.2.2
have hj:(∏ i:Fin o.k,q09 o.P i (decide (i∈Sset)) (decide (i∈Iset)) (s.inactive i) (t.inactive i) (s.active i (v5 o.J_aux)) (t.active i (v5 o.J_aux)) (q04 (s.active i (v5 o.J_aux)).1 s.w.1).1 (q04 (t.active i (v5 o.J_aux)).1 t.w.1).1)=∏ i:Fin o.k,q09 o.P i (decide (i∈Sset)) (decide (i∈Iset)) (s.inactive i) (inact' i)
    (s.active i (v5 o.J_aux)) (p' i)
    (q04 (s.active i (v5 o.J_aux)).1 s.w.1).1 (q04 (p' i).1 w'.1).1:=
 vx rfl fun i _=>by rw[congrFun h8 i]
rw[vn,ve,vb,w8,hj,
  show jz o.P (ju o) s=μ s from rfl,
  show jz o.P (ju o) t=μ t from rfl,
  vz (yx (qs hg hl) (b9 h6 h7).le),hr]
exact q7 hn (zt fun i _=>yx (h0 i (inact' i))
 (b9 (q1e _ _ _) (b9 (by have:=dj (s.inactive i).1.1;positivity)
  (vp fun _ _=>q1e _ _ _))).le)}
 {
rw[qu hc,gr,zn]
exact qs (he s w' p') (zt fun i _=>yx (h0 i (inact' i))
 (b9 (q1e _ _ _) (b9 (by have:=dj (s.inactive i).1.1;positivity)
  (vp fun _ _=>q1e _ _ _))).le)}
refine (qc fun inact' _=>hd inact').trans ?_;rw[<-qd];refine q5 ?_ (he s w' p');rw[<-dl (fun i (mt:q0s o.P M0 i)=>q09 o.P i (decide (i∈Sset)) (decide (i∈Iset)) (s.inactive i) mt (s.active i (v5 o.J_aux)) (p' i) (q04 (s.active i (v5 o.J_aux)).1 s.w.1).1 (q04 (p' i).1 w'.1).1/(q00 o.P i (s.active i (v5 o.J_aux)).1*((1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1)))]
refine q1q qa _ _ (fun i _=>qw fun mt _=>yx (h0 i mt) (b9 (q1e _ _ _)
   (b9 (by have:=dj (s.inactive i).1.1;positivity)
    (vp fun _ _=>q1e _ _ _))).le) fun i _=>?_
simpa only [decide_eq_true_eq] using qhw o.P i (decide (i∈Sset)) (decide (i∈Iset))
 (s.inactive i) (s.active i (v5 o.J_aux)) (p' i)
 (q04 (s.active i (v5 o.J_aux)).1 s.w.1).1 (q04 (p' i).1 w'.1).1}
 . rw[qu hs];exact (qx fun t _=>by unfold q1s;rw[qu (fun h=>hs h.1),gr,zn]).le
private lemma qgm (i:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (h8:1<=i.L^i.A0) (hj:1<=i.Y)
  (w:q0l i) (d a b:ℕ)
  (v:q0m i G Q w.1) (_h7:0< d)
  (h4:jv i.j a≠0) (h5:jv i.j b≠0) :
  (∑ w':q0l i,if q0m i G Q w'.1/\((d:ℕ):ℤ) ∣ q21 w.1 w'.1 then ‖q2k i.b i.A0 i.L i.Y (q21 w.1 w'.1/(d:ℤ)) (a:ℤ) (b:ℤ)‖ else 0)<=17+1496*(i.L^i.A0)^3:=by
 have hY_pos:=i.Y_pos;have he:=q31 v;have l:0< jy (G.a3 Q.2.2) w.1:=by linarith
 have h1:Int.gcd w.1.1 w.1.2=1:=(q4.mp w.2).2;let Δmax:ℕ:=⌊5*i.Y⌋₊;let Δset:Finset ℤ:=q9 (-(Δmax:ℤ)) (Δmax:ℤ)
 have hg:∀ w':q0l i,(if q0m i G Q w'.1/\((d:ℕ):ℤ) ∣ q21 w.1 w'.1 then ‖q2k i.b i.A0 i.L i.Y (q21 w.1 w'.1/(d:ℤ)) (a:ℤ) (b:ℤ)‖ else 0)<=∑ Δ∈Δset,if q21 w.1 w'.1=(d:ℤ)*Δ/\(1/16:ℝ)<=jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) w.1/\jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) w.1<=16 then (if Δ=(a:ℤ)-(b:ℤ) then (1:ℝ) else 0)+8*(i.L^i.A0)^3/i.Y
      else 0:=fun w'=>by
  split_ifs with hc
  {
set Δ:ℤ:=q21 w.1 w'.1/(d:ℤ);have hdΔ:q21 w.1 w'.1=(d:ℤ)*Δ:=(lw hc.2).symm
by_cases hΔ5:|(Δ:ℝ)|<=5*i.Y
. have hΔ_mem:Δ∈Δset:=by
   rw[qk];have o:(Δ.natAbs:ℝ)<=5*i.Y:=(by rw[<-zd,lb,n6];exact hΔ5);have hf:Δ.natAbs<=Δmax:=Nat.le_floor o;omega
  have z:(1/16:ℝ)<=jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) w.1/\jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) w.1<=16:=by{
have o:=G.cell_bounds Q
exact ⟨(gs (by norm_num:(0:ℝ)<16) l).mpr (by nlinarith [v.2.1,hc.1.1,o.1]),
 (vy l).mpr (by nlinarith [v.1,hc.1.2.1,o.1])⟩}
  have h3:‖q2k i.b i.A0 i.L i.Y Δ (a:ℤ) (b:ℤ)‖<=(if Δ=(a:ℤ)-(b:ℤ) then (1:ℝ) else 0)+8*(i.L^i.A0)^3/i.Y:=by{
have h9:=q0v h4;have ha:=q0v h5
have o:=q33 i.b (h:=1) zo hY_pos (A0:=i.A0) (L:=i.L)
 (t:=Δ) (a:=(a:ℤ)) (b':=(b:ℤ)) (by exact_mod_cast h9.2.1.le) (by exact_mod_cast h9.2.2.le)
 (by exact_mod_cast ha.2.1.le) (by exact_mod_cast ha.2.2.le)
rw[q7p i.b (h:=1) zo hY_pos,q5j i.b (h:=1) zo hY_pos] at o;simp only[b8,one_dvd,↓reduceIte,iq,zf] at o;rw[r4 o.symm];have h2:=q7s i.b h8 hY_pos Δ (a:ℤ) (b:ℤ);rw[v8 hΔ5] at h2
have hd:‖if Δ=(a:ℤ)-(b:ℤ) then (1:ℂ) else 0‖=if Δ=(a:ℤ)-(b:ℤ) then (1:ℝ) else 0:=by
 split_ifs <;> simp
calc _ <=‖if Δ=(a:ℤ)-(b:ℤ) then (1:ℂ) else 0‖+‖q6s i.b i.A0 i.L i.Y Δ (a:ℤ) (b:ℤ)‖:=nf _ _
 _ <=(if Δ=(a:ℤ)-(b:ℤ) then (1:ℝ) else 0)+8*(i.L^i.A0)^2*i.L^i.A0/i.Y:=by rw[hd];exact zb zo h2
 _ = _:=by ring}
  have h0:=gn
   (f:=fun Δ':ℤ=>if q21 w.1 w'.1=(d:ℤ)*Δ'/\(1/16:ℝ)<=jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) w.1/\jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) w.1<=16 then (if Δ'=(a:ℤ)-(b:ℤ) then (1:ℝ) else 0)+8*(i.L^i.A0)^3/i.Y else 0)
   (fun _ _=>by split_ifs <;> positivity) hΔ_mem
  rw[v8 ⟨hdΔ,z.1,z.2⟩] at h0;exact h3.trans h0
. have h6:i.b.ψ ((Δ:ℝ)/i.Y)=0:=i.b.h_zero_five _ (by
   rw[fu,wi hY_pos,wd hY_pos];linarith [n9.mp hΔ5])
  have hz:q2k i.b i.A0 i.L i.Y Δ (a:ℤ) (b:ℤ)=0:=(by unfold q2k;simp[h6]);simp only[Δ] at hz;rw[hz,gr];exact qw fun _ _=>by split_ifs <;> positivity}
  . exact qw fun _ _=>by split_ifs <;> positivity
 refine (qc fun w' _=>hg w').trans ?_;rw[qo]
 have heach_Δ:∀ Δ∈Δset,(∑ w':q0l i,if q21 w.1 w'.1=(d:ℤ)*Δ/\(1/16:ℝ)<=jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) w.1/\jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) w.1<=16 then (if Δ=(a:ℤ)-(b:ℤ) then (1:ℝ) else 0)+8*(i.L^i.A0)^3/i.Y else 0)<=17*((if Δ=(a:ℤ)-(b:ℤ) then (1:ℝ) else 0)+8*(i.L^i.A0)^3/i.Y):=fun Δ _=>by{
rw[<-wb,qz,w4];refine q7 ?_ (by split_ifs <;> positivity)
have hb:(qa.filter fun w':q0l i=>q21 w.1 w'.1=(d:ℤ)*Δ/\(1/16:ℝ)<=jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) w.1/\jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) w.1<=16).card=((ju i).filter fun w':ℤ × ℤ=>q21 w.1 w'=(d:ℤ)*Δ/\(1/16:ℝ)<=jy (G.a3 Q.2.2) w'/jy (G.a3 Q.2.2) w.1/\jy (G.a3 Q.2.2) w'/jy (G.a3 Q.2.2) w.1<=16).card:=cz (fun w' _=>w'.1) (fun w' hw'=>q4.mpr ⟨w'.2,(q4.mp hw').2⟩)
    (fun _ _ _ _ h=>y3 h)
    (fun w' hw'=>⟨⟨w',(q4.mp hw').1⟩,q4.mpr ⟨qe _,(q4.mp hw').2⟩,rfl⟩)
exact_mod_cast hb.symm ▸ q7i i (G.a3 Q.2.2) w.1 h1 l.ne' ((d:ℤ)*Δ)}
 refine (qc heach_Δ).trans ?_;rw[<-qd,zc];have o:(∑ Δ∈Δset,if Δ=(a:ℤ)-(b:ℤ) then (1:ℝ) else 0)<=1:=by rw[rk];split_ifs <;> norm_num
 have hcardΔ:(Δset.card:ℝ)<=11*i.Y:=by
  rw[q3l Δmax];push_cast;linarith [zu (by positivity:(0:ℝ)<=5*i.Y)]
 have hf:(∑ _Δ∈Δset,8*(i.L^i.A0)^3/i.Y)<=88*(i.L^i.A0)^3:=by{
rw[qz,w4]
calc _ <=(11*i.Y)*(8*(i.L^i.A0)^3/i.Y):=q7 hcardΔ (by positivity)
  _ = 88*(i.L^i.A0)^3:=by field_simp [hY_pos.ne'];ring}
 linarith
private lemma qk7 (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
   (lam:Fin l.k->ℝ) {M0:ℕ} (h3:1<=l.L^l.A0) (h5:1<=l.Y)
   (s:js l M0) (p':q1r l) :
   (∑ w':q0l l,‖q05 l G Q lam s ⟨w',q6t s p',s.inactive⟩‖)<=
   17+1496*(l.L^l.A0)^3:=by
 set d:=∏ i:Fin l.k,∏ h:Fin l.J_aux,(s.active i h.castSucc).1;set b:=∏ i:Fin l.k,(s.active i (v5 l.J_aux)).1;set a:=∏ i:Fin l.k,(p' i).1;have v:0< d:=vp fun i _=>vp fun h _=>(l.P.prime_mem i _ (s.active i h.castSucc).2).pos;have h1:(∏ i:Fin l.k,(q6t s p' i (v5 l.J_aux)).1)=a:=by simp[q6t,a]
 by_cases o:q0m l G Q s.w.1/\l.D<=(d:ℝ)/\jv l.j a≠0/\jv l.j b≠0
 {
refine (qc fun w' _=>?_).trans
  (qgm l G Q h3 h5 s.w d a b o.1 v o.2.2.1 o.2.2.2)
unfold q05 q4s;dsimp only;rw[h1]
split_ifs with hc1 hc2
. have h4:(l.D/(d:ℝ))*jv l.j a*jv l.j b<=1:=ff (ff ((gm (wc.mpr v)).mpr o.2.1) (q1g _ _) (q2s _ _)) (q1g _ _) (q2s _ _);have z:0< l.D/(d:ℝ):=nb l.D_pos (wc.mpr v);change ‖((l.D/(d:ℝ):ℝ):ℂ)*(jv l.j a:ℂ)*(jv l.j b:ℂ)*q2k l.b l.A0 l.L l.Y (q21 s.w.1 w'.1/(d:ℤ)) (a:ℤ) (b:ℤ)‖<=_;rw[vn,vn,vn,ve,ve,ve,vb,vb,vb,wi z,vz (q1g _ _),vz (q1g _ _)];exact (q7 h4 (v7 (q2k l.b l.A0 l.L l.Y (q21 s.w.1 w'.1/(d:ℤ)) (a:ℤ) (b:ℤ)))).trans_eq (zf _)
. exact cy ⟨hc1.2.1,hc1.2.2.2.2.2.2.2⟩ hc2
. rw[gr];exact v7 _
. exact gr.le}
 {
refine (qx fun w' _=>?_).le.trans (by positivity)
unfold q05 q4s;dsimp only;rw[h1]
split_ifs with hc
. have h2:¬ (jv l.j a≠0/\jv l.j b≠0):=fun h=>o ⟨hc.1,hc.2.2.2.2.2.1,h.1,h.2⟩;rw[not_and_or,not_not,not_not] at h2
  rcases h2 with h0 | h0
  . simp[h0]
  . dsimp only[b] at h0;simp[h0]
. exact gr}
lemma qaj (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
   (lam:Fin l.k->ℝ) {M0:ℕ} {Δ:ℝ}
   (he:1<=l.L^l.A0) (hu:1<=l.Y) (hΔ_nn:0<=Δ)
   (hΔ_ge:∀ (i:Fin l.k) (p:q01 l.P i),q00 l.P i p.1<=Δ)
   (Sset Iset:Finset (Fin l.k))
   (o:(i:Fin l.k)->Option (q01 l.P i))
   (h0:js l M0->js l M0->ℂ)
   (h8:∀ s t,‖h0 s t‖<=1)
   (h3:∀ s t,h0 s t≠0->∀ i:Fin l.k,
     match o i with | some p=>t.active i (v5 l.J_aux)=p | none=>True)
   (s:js l M0) :
   let s_pres:=(qa.filter fun i:Fin l.k=>i ∉ Iset/\(o i).isSome).card
   q3j (jz l.P (ju l))
     (q1s l.P (ju l) (fun a b=>h0 a b*q05 l G Q lam a b) Sset Iset) s<=
     (17+1496*(l.L^l.A0)^3)*(∏ i∈Iset,(M0:ℝ)/l.P.V i)*Δ^s_pres:=by
 intro s_pres
 let pMatch (i:Fin l.k) (q:q01 l.P i):Prop:=
   match o i with | some p=>q=p | none=>True
 have:∀ i q,Decidable (pMatch i q):=fun i q=>by
   dsimp only[pMatch];cases o i <;> infer_instance
 let Pmatch (p':(i:Fin l.k)->q01 l.P i):Prop:=∀ i:Fin l.k,pMatch i (p' i)
 let B_w (a:js l M0) (w':{ z:ℤ × ℤ // z∈ju l })
     (p':(i:Fin l.k)->q01 l.P i):ℝ:=
   if Pmatch p' then ‖q05 l G Q lam a ⟨w',q6t a p',a.inactive⟩‖ else 0
 have hb:∀ a b:js l M0,q0p a->q0p b->(∀ i:Fin l.k,∀ h:Fin l.J_aux,a.active i h.castSucc=b.active i h.castSucc)->‖h0 a b*q05 l G Q lam a b‖<=B_w a b.w (fun i=>b.active i (v5 l.J_aux)):=by{
intro a b _ _ hq
by_cases hp:h0 a b=0
. rw[hp,zn,gr];dsimp only[B_w];split_ifs <;> positivity
. have h6:Pmatch (fun i=>b.active i (v5 l.J_aux)):=h3 a b hp;dsimp only[B_w];rw[v8 h6,vn]
  have hl:q05 l G Q lam a b=q05 l G Q lam a ⟨b.w,q6t a (fun i=>b.active i (v5 l.J_aux)),a.inactive⟩:=by{
have hf:b.active=q6t a (fun i=>b.active i (v5 l.J_aux)):=funext fun i=>funext fun j=>
 Fin.lastCases (by simp[q6t]) (fun h=>by simp[q6t,hq i h]) j
unfold q05 q4s q14;dsimp only
conv_lhs=>rw[hf]}
  rw[hl];exact (q7 (h8 a b) (v7 _)).trans_eq (zf _)}
 have hv:=q60 l M0
   (fun a b=>h0 a b*q05 l G Q lam a b) B_w (fun _ _ _=>by dsimp[B_w];split_ifs <;> positivity)
   hb Sset Iset s
 refine hv.trans ?_
 by_cases hs:q0p s
 {
rw[v8 hs,qo]
have h2:∀ (i:Fin l.k) (q:q01 l.P i) (w':{ z:ℤ × ℤ // z∈ju l }),0<=if i∈Iset then (1/l.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=q/\((s.inactive i).2 r).2.1=(q04 q.1 w'.1).1).card:ℝ)
     else q00 l.P i q.1:=fun i q w'=>by
  have:=l.P.V_pos i;have:=q1e l.P i q.1;split_ifs <;> positivity
have v:∀ (i:Fin l.k) (q:q01 l.P i),0<=if i∈Iset then (1/l.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=q).card:ℝ)
     else q00 l.P i q.1:=fun i q=>by
  have:=l.P.V_pos i;have:=q1e l.P i q.1;split_ifs <;> positivity
have h1:∀ (p':(i:Fin l.k)->q01 l.P i) (w':{ z:ℤ × ℤ // z∈ju l }),(∏ i:Fin l.k,if i∈Iset then (1/l.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=p' i/\((s.inactive i).2 r).2.1=(q04 (p' i).1 w'.1).1).card:ℝ) else q00 l.P i (p' i).1)<=∏ i:Fin l.k,if i∈Iset then (1/l.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=p' i).card:ℝ)
     else q00 l.P i (p' i).1:=fun p' w'=>
  q1q qa _ _ (fun i _=>h2 i (p' i) w')
    fun i _=>by{
split_ifs
. refine q5 ?_ (by have:=l.P.V_pos i;positivity)
  exact_mod_cast wk (s:=qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=p' i/\((s.inactive i).2 r).2.1=(q04 (p' i).1 w'.1).1)
   (t:=qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=p' i)
   fun r hr=>q4.mpr ⟨qe _,(q4.mp hr).2.1⟩
. exact zo}
have h9:∀ p':(i:Fin l.k)->q01 l.P i,(∑ w':{ z:ℤ × ℤ // z∈ju l },B_w s w' p'*∏ i:Fin l.k,if i∈Iset then (1/l.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=p' i/\((s.inactive i).2 r).2.1=(q04 (p' i).1 w'.1).1).card:ℝ) else q00 l.P i (p' i).1)<=(17+1496*(l.L^l.A0)^3)*∏ i:Fin l.k,(if pMatch i (p' i) then (1:ℝ) else 0)*(if i∈Iset then (1/l.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=p' i).card:ℝ) else q00 l.P i (p' i).1):=fun p'=>by{
by_cases h6:Pmatch p'
. have h4:(∏ i:Fin l.k,if pMatch i (p' i) then (1:ℝ) else 0)=1:=mq fun i _=>v8 (h6 i);rw[zi,h4,zf]
  calc _ <=∑ w':{ z:ℤ × ℤ // z∈ju l },‖q05 l G Q lam s ⟨w',q6t s p',s.inactive⟩‖*∏ i:Fin l.k,if i∈Iset then (1/l.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=p' i).card:ℝ)
        else q00 l.P i (p' i).1:=
     qc fun w' _=>by{
dsimp only[B_w];rw[v8 h6];exact q5 (h1 p' w') (v7 _)}
   _ = (∑ w':{ z:ℤ × ℤ // z∈ju l },‖q05 l G Q lam s ⟨w',q6t s p',s.inactive⟩‖)*_:=(vj _ _ _).symm
   _ <=_:=q7 (qk7 l G Q lam he hu s p')
       (zt fun i _=>v i (p' i))
. have hz:∀ w',B_w s w' p'=0:=fun w'=>qu h6;simp_rw[hz,zn,cp]
  exact qs (by positivity) (zt fun i _=>qs (by split_ifs <;> positivity)
   (v i (p' i)))}
refine (qc fun p' _=>h9 p').trans ?_;rw[<-qd,<-dl (fun i (q:q01 l.P i)=>(if pMatch i q then (1:ℝ) else 0)*(if i∈Iset then (1/l.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=q).card:ℝ) else q00 l.P i q.1))]
have h7:∀ i:Fin l.k,(∑ q:q01 l.P i,(if pMatch i q then (1:ℝ) else 0)*(if i∈Iset then (1/l.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=q).card:ℝ) else q00 l.P i q.1))<=(if i∈Iset then (M0:ℝ)/l.P.V i else 1)*(if i ∉ Iset/\(o i).isSome then Δ else 1):=fun i=>by{
by_cases hi:i∈Iset
. rw[v8 hi,qu (fun h=>h.1 hi),wh]
  have hm:(∑ q:q01 l.P i,(if pMatch i q then (1:ℝ) else 0)*((1/l.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=q).card:ℝ)))<=(1/l.P.V i)*∑ q:q01 l.P i,((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=q).card:ℝ):=by{
rw[qd];refine qc fun q _=>?_;have hw:0<=(1/l.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=q).card:ℝ):=(by have:=l.P.V_pos i;positivity)
split_ifs <;> linarith}
  have hj:(∑ q:q01 l.P i,((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=q).card:ℝ))=((s.inactive i).1.1:ℝ):=by{
rw[<-f9]
have ho:=md (qa:Finset (Fin (s.inactive i).1.1))
  (qa:Finset (q01 l.P i)) (fun r=>((s.inactive i).2 r).1)
simpa using qt (Nat.cast (R:=ℝ)) ho}
  have hn:((s.inactive i).1.1:ℝ)<=(M0:ℝ):=(by exact_mod_cast xp.mp (s.inactive i).1.2);simp_rw[v8 hi];refine hm.trans ?_;rw[hj,one_div_mul_eq_div];exact qm hn (l.P.V_pos i).le
. rw[qu hi,zf];simp_rw[qu hi];have ht:∀ q:q01 l.P i,pMatch i q=match o i with | some p=>q=p | none=>True:=fun _=>rfl
  cases hpr:o i with
  | none=>
   rw[qu (by simp)]
   have hg:∀ q:q01 l.P i,pMatch i q:=fun q=>by dsimp only[pMatch];rw[hpr];trivial
   simp_rw[v8 (hg _),zf];rw[bv (l.P.pool i) (fun p=>q00 l.P i p)];exact q86 l.P i
  | some pStar=>
   rw[v8 ⟨hi,by simp⟩]
   have ha:∀ q:q01 l.P i,pMatch i q<->q=pStar:=fun q=>by dsimp only[pMatch];rw[hpr]
   rw[yo pStar (fun q _ hne=>by rw[qu (mt (ha q).mp hne),zn])
     (fun h=>cy (qe _) h)]
   rw[v8 ((ha pStar).mpr rfl),zf];exact hΔ_ge i pStar}
have h5:(∏ i:Fin l.k,∑ q:q01 l.P i,(if pMatch i q then (1:ℝ) else 0)*(if i∈Iset then (1/l.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=q).card:ℝ) else q00 l.P i q.1))<=(∏ i∈Iset,(M0:ℝ)/l.P.V i)*Δ^s_pres:=by{
refine (q1q qa _ _ (fun i _=>qw fun q _=>
  qs (by split_ifs <;> positivity) (v i q))
  fun i _=>h7 i).trans_eq ?_
rw[zi,Finset.prod_ite_mem,Finset.univ_inter,<-ia,zr]}
rw[w8];exact q5 h5 (by positivity)}
 {
rw[qu hs]
exact qs (qs (by positivity) (zt fun i _=>yx (qf _) (l.P.V_pos i).le))
  (gj hΔ_nn _)}
private lemma qou (l:Mod8bDynCfg)
  (v:∀ i:Fin l.k,(1/8:ℝ)<=l.P.V i) (o:∀ i:Fin l.k,l.P.V i<=3)
  (Sset Iset:Finset (Fin l.k)) :
  (∏ i∈Sset,l.P.V i)/(∏ i∈Iset,l.P.V i)<=(24:ℝ)^l.k:=by
 have h0:(∏ i∈Sset,l.P.V i)<=(3:ℝ)^l.k:=(q1q Sset _ _ (fun i _=>(l.P.V_pos i).le) fun i _=>o i).trans
   (by rw[zr];exact gg (by norm_num) ((p4 Sset).trans_eq (wn l.k)))
 have z:(1/8:ℝ)^l.k<=∏ i∈Iset,l.P.V i:=by{
have h1:(1/8:ℝ)^l.k<=(1/8:ℝ)^Iset.card:=
 pow_le_pow_of_le_one (by norm_num) (by norm_num) ((p4 Iset).trans_eq (wn l.k))
exact h1.trans (by rw[<-zr];exact q1q Iset _ _ (fun _ _=>by norm_num) fun i _=>v i)}
 rw[vy (vp fun i _=>l.P.V_pos i)]
 calc (∏ i∈Sset,l.P.V i)<=(3:ℝ)^l.k:=h0
  _ = (24:ℝ)^l.k*(1/8:ℝ)^l.k:=by rw[<-b6];norm_num
  _ <=(24:ℝ)^l.k*∏ i∈Iset,l.P.V i:=q5 z (by positivity)
private lemma qar (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
   (lam:Fin l.k->ℝ) {M0:ℕ} (Kval:ℤ->ℕ->ℕ->ℂ)
   (h2:∀ Δ a b,jv l.j a≠0->jv l.j b≠0->starRingEnd ℂ (Kval (-Δ) b a)=Kval Δ a b)
   (s t:js l M0)
   (h3:∀ i:Fin l.k,∀ h:Fin l.J_aux,s.active i h.castSucc=t.active i h.castSucc) :
   starRingEnd ℂ (q4s l G Q lam Kval t s)=q4s l G Q lam Kval s t:=by
 unfold q4s;dsimp only
 have o:(∏ i:Fin l.k,∏ h:Fin l.J_aux,(t.active i h.castSucc).1)=∏ i:Fin l.k,∏ h:Fin l.J_aux,(s.active i h.castSucc).1:=
   vx rfl fun i _=>vx rfl fun h _=>by rw[h3 i h]
 have v:q21 t.w.1 s.w.1=-q21 s.w.1 t.w.1:=by unfold q21;ring
 have z:(((∏ i:Fin l.k,∏ h:Fin l.J_aux,(t.active i h.castSucc).1:ℕ):ℤ) ∣ q21 t.w.1 s.w.1)<->(((∏ i:Fin l.k,∏ h:Fin l.J_aux,(s.active i h.castSucc).1:ℕ):ℤ) ∣ q21 s.w.1 t.w.1):=by rw[o,v,dvd_neg]
 set cs:=q0m l G Q s.w.1/\q0m l G Q t.w.1/\q14 l lam (G.a3 Q.2.2) s/\q14 l lam (G.a3 Q.2.2) t/\(∀ i:Fin l.k,s.active i (v5 l.J_aux)≠t.active i (v5 l.J_aux))/\l.D<=((∏ i:Fin l.k,∏ h:Fin l.J_aux,(s.active i h.castSucc).1:ℕ):ℝ)/\((∏ i:Fin l.k,∏ h:Fin l.J_aux,(s.active i h.castSucc).1:ℕ):ℝ)<2*l.D/\((∏ i:Fin l.k,∏ h:Fin l.J_aux,(s.active i h.castSucc).1:ℕ):ℤ) ∣ q21 s.w.1 t.w.1;have h1:(q0m l G Q t.w.1/\q0m l G Q s.w.1/\q14 l lam (G.a3 Q.2.2) t/\q14 l lam (G.a3 Q.2.2) s/\(∀ i:Fin l.k,t.active i (v5 l.J_aux)≠s.active i (v5 l.J_aux))/\l.D<=((∏ i:Fin l.k,∏ h:Fin l.J_aux,(t.active i h.castSucc).1:ℕ):ℝ)/\((∏ i:Fin l.k,∏ h:Fin l.J_aux,(t.active i h.castSucc).1:ℕ):ℝ)<2*l.D/\((∏ i:Fin l.k,∏ h:Fin l.J_aux,(t.active i h.castSucc).1:ℕ):ℤ) ∣ q21 t.w.1 s.w.1)<->cs:=⟨fun h=>⟨h.2.1,h.1,h.2.2.2.1,h.2.2.1,fun i=>(h.2.2.2.2.1 i).symm,o ▸ h.2.2.2.2.2.1,o ▸ h.2.2.2.2.2.2.1,z.mp h.2.2.2.2.2.2.2⟩,fun h=>⟨h.2.1,h.1,h.2.2.2.1,h.2.2.1,fun i=>(h.2.2.2.2.1 i).symm,o.symm ▸ h.2.2.2.2.2.1,o.symm ▸ h.2.2.2.2.2.2.1,z.mpr h.2.2.2.2.2.2.2⟩⟩
 by_cases hc:cs
 {
rw[v8 (h1.mpr hc),v8 hc,o];set a:=∏ i:Fin l.k,(t.active i (v5 l.J_aux)).1;set b:=∏ i:Fin l.k,(s.active i (v5 l.J_aux)).1
by_cases ha:jv l.j a=0
. simp[ha]
. by_cases hb:jv l.j b=0
  . simp[hb]
  {
have h0:q21 t.w.1 s.w.1/((∏ i:Fin l.k,∏ h:Fin l.J_aux,(s.active i h.castSucc).1:ℕ):ℤ)=-(q21 s.w.1 t.w.1/((∏ i:Fin l.k,∏ h:Fin l.J_aux,(s.active i h.castSucc).1:ℕ):ℤ)):=by
 rw[v];exact Int.neg_ediv_of_dvd hc.2.2.2.2.2.2.2
rw[h0];simp only[dd,Complex.conj_ofReal];rw[h2 _ _ _ ha hb];ring}}
 . rw[qu (mt h1.mp hc),qu hc,map_zero]
private lemma q8m (l:Mod8bDynCfg) (M0:ℕ)
  (h0:∀ i:Fin l.k,(1/8:ℝ)<=l.P.V i) (z:∀ i:Fin l.k,l.P.V i<=3)
  (v o:js l M0->js l M0->ℂ)
  (h1:∀ s t,(∀ i:Fin l.k,∀ h:Fin l.J_aux,s.active i h.castSucc=t.active i h.castSucc)->starRingEnd ℂ (v t s)=o s t)
  (Sset Iset:Finset (Fin l.k)) (t:js l M0) :
  q98 (jz l.P (ju l)) (q23 l M0 v Sset Iset) t<=(24:ℝ)^l.k*q3j (jz l.P (ju l)) (q23 l M0 o Iset Sset) t:=by
 let μ:=jz (J:=l.J_aux) (M0:=M0) l.P (ju l);have h3:=q29 (J:=l.J_aux) (M0:=M0) l.P (ju l)
 have heq:q98 μ (q23 l M0 v Sset Iset) t=((∏ i∈Sset,l.P.V i)/(∏ i∈Iset,l.P.V i))*q3j μ (q23 l M0 o Iset Sset) t:=by
  unfold q98 q3j;rw[qd];refine q6 rfl fun s _=>?_;have h2:=qkt l M0 v o h1 Sset Iset t s;unfold qoo at h2;rw[<-kc,h2,vn,ve,vb,vz (yx (zt fun i _=>(l.P.V_pos i).le) (zt fun i _=>(l.P.V_pos i).le))];ring
 rw[heq]
 exact q7 (qou l h0 z Sset Iset)
  (qw fun _ _=>qs (v7 _) (h3 _))
private lemma qk9 {S:Type*} [Fintype S] (μ:S->ℝ) (A B C:S->S->ℂ) :qhb μ A (qhb μ B C)=qhb μ (qhb μ A B) C:=by
 funext a b;unfold qhb;simp_rw[vj,qd];rw[qo]
 exact q6 rfl fun u _=>q6 rfl fun v _=>by ring
private lemma qmn {S:Type*} [Fintype S] {μ:S->ℝ} (i:∀ s,0<=μ s)
  (K U:S->S->ℂ) (l:∀ u,q3j μ U u<=1) (s:S) :
  q3j μ (qhb μ K U) s<=q3j μ K s:=by
 unfold q3j qhb
 calc (∑ t,‖∑ u,K s u*(μ u:ℂ)*U u t‖*μ t)
   <= ∑ t,(∑ u,‖K s u‖*μ u*‖U u t‖)*μ t:=qc fun t _=>q7
       ((zh _ _).trans (qc fun u _=>by
        rw[vn,vn,ve,vb,vz (i u)])) (i t)
  _ = ∑ u,‖K s u‖*μ u*q3j μ U u:=by
    simp_rw[vj];rw[qo];refine q6 rfl fun u _=>?_;unfold q3j;rw[qd];exact q6 rfl fun t _=>by ring
  _ <=∑ u,‖K s u‖*μ u:=qc fun u _=>(q5 (l u) (qs (v7 _) (i u))).trans_eq (wh _)
private lemma qb0 (cfg:Mod8bDynCfg) (M0:ℕ)
  (K:js cfg M0->js cfg M0->ℂ) (s:js cfg M0) :
  q3j (jz cfg.P (ju cfg))
   (qhb (jz cfg.P (ju cfg)) K (q1h cfg M0)) s<=
   q3j (jz cfg.P (ju cfg)) K s:=
 qmn (q29 cfg.P (ju cfg)) K (q1h cfg M0)
  (fun u=>(q9m cfg M0 u).le) s
private lemma q5z (i:Mod8bDynCfg) (M0:ℕ)
  (G_kern:js i M0->js i M0->ℂ)
  (Sset Iset:Finset (Fin i.k)) {B:ℝ}
  (v:∀ s,q3j (jz i.P (ju i)) (q1s i.P (ju i) G_kern Sset Iset) s<=B)
  (s:js i M0) :
  q3j (jz i.P (ju i)) (q23 i M0 G_kern Sset Iset) s<=B:=by
 let μ:=jz (J:=i.J_aux) (M0:=M0) i.P (ju i);have o:=q29 (J:=i.J_aux) (M0:=M0) i.P (ju i);unfold q23;rw[qk9];refine (qb0 i M0 _ s).trans ?_;unfold q3j;simp_rw[qfd];have l:(0:ℝ)<(((i.J_aux+1).factorial:ℝ)^i.k):=n8 (wc.mpr (dj _)) _
 calc (∑ t,‖((1/(((i.J_aux+1).factorial:ℝ)^i.k):ℝ):ℂ)*∑ perm:q19 i,q1s i.P (ju i) G_kern Sset Iset (jw perm s) t‖*μ t)
   <= (1/(((i.J_aux+1).factorial:ℝ)^i.k))*∑ perm:q19 i,q3j μ (q1s i.P (ju i) G_kern Sset Iset) (jw perm s):=by{
unfold q3j
conv_rhs=>rw[qd];arg 2;ext perm;rw[qd]
rw[qo];refine qc fun t _=>?_;rw[vn,ve,vb,wi (px.mpr l),w8,<-qd,<-vj];exact q5 (q7 (zh _ _) (o t)) (by positivity)}
  _ <=(1/(((i.J_aux+1).factorial:ℝ)^i.k))*∑ _perm:q19 i,B:=
       q5 (qc fun perm _=>v _) (by positivity)
  _ = B:=by rw[qz,wj,w4,qbi,<-w8,pl l.ne',zf]
lemma qio (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin l.k->ℝ) {M0:ℕ}
  (hd:1<=l.L^l.A0) (hl:1<=l.Y)
  (h3:∀ i:Fin l.k,(1/8:ℝ)<=l.P.V i) (h7:∀ i:Fin l.k,l.P.V i<=3)
  (o:Finset (Fin l.k)->Finset (Fin l.k)->js l M0->js l M0->ℂ)
  (h1:∀ S I s t,‖o S I s t‖<=1) :
  let E_ph:js l M0->js l M0->ℂ:=fun s t=>∑ Sset:Finset (Fin l.k),∑ Iset:Finset (Fin l.k),q23 l M0 (fun a b=>o Sset Iset a b*q05 l G Q lam a b) Sset Iset s t
  q0x (jz l.P (ju l)) E_ph
   (((4:ℝ)^l.k)*((24:ℝ)^l.k)*(8*max (M0:ℝ) 1)^l.k*(17+1496*(l.L^l.A0)^3)):=by
 intro E_ph;let μ:=jz (J:=l.J_aux) (M0:=M0) l.P (ju l);have h6:=q29 (J:=l.J_aux) (M0:=M0) l.P (ju l);set B0:ℝ:=(8*max (M0:ℝ) 1)^l.k*(17+1496*(l.L^l.A0)^3);have h0:0<=B0:=by positivity
 have h2:∀ Iset:Finset (Fin l.k),(∏ i∈Iset,(M0:ℝ)/l.P.V i)<=(8*max (M0:ℝ) 1)^l.k:=fun Iset=>by{
calc (∏ i∈Iset,(M0:ℝ)/l.P.V i)
  <= ∏ _i∈Iset,(8*max (M0:ℝ) 1):=q1q Iset _ _
      (fun i _=>yx (qf _) (l.P.V_pos i).le) fun i _=>by{
rw[vy (l.P.V_pos i)];nlinarith [h3 i,vk (M0:ℝ) 1,vf (M0:ℝ) 1]}
 _ = (8*max (M0:ℝ) 1)^Iset.card:=zr _
 _ <=(8*max (M0:ℝ) 1)^l.k:=gg (by linarith [vf (M0:ℝ) 1])
      ((p4 Iset).trans_eq (wn l.k))}
 have z:∀ s t:js l M0,(∀ i:Fin l.k,∀ h:Fin l.J_aux,s.active i h.castSucc=t.active i h.castSucc)->starRingEnd ℂ (q05 l G Q lam t s)=q05 l G Q lam s t:=qar l G Q lam _ fun Δ a b ha hb=>by{
have he:=q0v ha;have hg:=q0v hb
exact q9l l.b l.Y_pos (by exact_mod_cast he.2.1.le) (by exact_mod_cast he.2.2.le)
 (by exact_mod_cast hg.2.1.le) (by exact_mod_cast hg.2.2.le)}
 have v:∀ (Sset Iset:Finset (Fin l.k)) (ph:js l M0->js l M0->ℂ),(∀ a b,‖ph a b‖<=1)->∀ s,q3j μ (q23 l M0 (fun a b=>ph a b*q05 l G Q lam a b) Sset Iset) s<=B0:=fun Sset Iset ph hph s=>q5z l M0 (fun a b=>ph a b*q05 l G Q lam a b) Sset Iset (fun s'=>by
   have h5:=qaj l G Q lam hd hl wm
    (fun i p=>(gn (fun q _=>(q1e l.P i q).le) p.2).trans (q86 l.P i))
    Sset Iset (fun _=>none) ph hph (fun _ _ _ _=>trivial) s'
   simp only[Option.isSome_none,Bool.false_eq_true,and_false,Finset.filter_false,cr,pow_zero,wh] at h5
   exact h5.trans (by rw[wy];exact q7 (h2 Iset) (by positivity))) s
 have h9:∀ Sset Iset:Finset (Fin l.k),q0x μ (q23 l M0 (fun a b=>o Sset Iset a b*q05 l G Q lam a b) Sset Iset)
    (((24:ℝ)^l.k)*B0):=fun Sset Iset=>by
  have hi:∀ t,q98 μ (q23 l M0 (fun a b=>o Sset Iset a b*q05 l G Q lam a b) Sset Iset) t<=((24:ℝ)^l.k)*B0:=fun t=>
   (q8m l M0 h3 h7 _ _ (fun a b hp=>by rw[dd,z a b hp]) Sset Iset t).trans
    (q5 (v Iset Sset _ (fun a b=>by rw[kc];exact h1 Sset Iset b a) t) (by positivity))
  have hm:=q4d h6 _ h0 (qs (by positivity) h0) (v Sset Iset _ (h1 Sset Iset)) hi
  refine q5u h6 hm ?_;have hn:(1:ℝ)<=(24:ℝ)^l.k:=gi (by norm_num)
  have h5:B0*((24:ℝ)^l.k*B0)<=((24:ℝ)^l.k*B0)^2:=by nlinarith [z4 B0]
  exact (kf h5).trans_eq (u5 (by positivity))
 have h4:∀ (U:Finset (Finset (Fin l.k) × Finset (Fin l.k))),q0x μ (fun s t=>∑ p∈U,q23 l M0 (fun a b=>o p.1 p.2 a b*q05 l G Q lam a b) p.1 p.2 s t)
    ((U.card:ℝ)*(((24:ℝ)^l.k)*B0)):=by
  intro U;induction U using z5 with
  | empty=>
   refine ⟨by simp,fun f=>?_⟩
   have : q1k μ (q0k μ (fun _ _=>(0:ℂ)) f)=0:=(by unfold q1k q0k;simp);simpa using this.le
  | @insert a U ha ih=>
   have hf:=qb2 h6 (h9 a.1 a.2) ih
   have heq:(fun s t=>∑ p∈insert a U,q23 l M0 (fun x y=>o p.1 p.2 x y*q05 l G Q lam x y) p.1 p.2 s t)=(fun s t=>q23 l M0 (fun x y=>o a.1 a.2 x y*q05 l G Q lam x y) a.1 a.2 s t+∑ p∈U,q23 l M0 (fun x y=>o p.1 p.2 x y*q05 l G Q lam x y) p.1 p.2 s t):=by
    funext s t;exact yv ha
   rw[heq];refine q5u h6 hf (le_of_eq ?_);rw[fy ha];push_cast;ring
 have h8:((qa:Finset (Finset (Fin l.k) × Finset (Fin l.k))).card:ℝ)=(4:ℝ)^l.k:=by
  rw[wj,l3,u9,wn];push_cast;rw[<-b6];norm_num
 have hj:E_ph=fun s t=>∑ p:Finset (Fin l.k) × Finset (Fin l.k),q23 l M0 (fun a b=>o p.1 p.2 a b*q05 l G Q lam a b) p.1 p.2 s t:=by
  funext s t;dsimp only[E_ph];rw[yq]
 rw[hj];simpa only [h8,B0,w8] using h4 qa
private lemma qlt (l:Mod8bDynCfg) (F:(Fin l.k->Fin (l.J_aux+1))->ℝ) :(1/(((l.J_aux+1).factorial:ℝ)^l.k))*(∑ perm:q19 l,F (fun i=>perm i (v5 l.J_aux)))=(1/((l.J_aux+1:ℝ)^l.k))*∑ idx:Fin l.k->Fin (l.J_aux+1),F idx:=by{
have h1:∀ j:Fin (l.J_aux+1),((qa.filter fun σ:ws (Fin (l.J_aux+1))=>σ (v5 l.J_aux)=j).card:ℝ)*((l.J_aux+1:ℕ):ℝ)=((l.J_aux+1).factorial:ℝ):=fun j=>by{
have v:∀ j':Fin (l.J_aux+1),(qa.filter fun σ:ws (Fin (l.J_aux+1))=>σ (v5 l.J_aux)=j').card=(qa.filter fun σ:ws (Fin (l.J_aux+1))=>σ (v5 l.J_aux)=j).card:=fun j'=>cz (fun σ _=>lr j' j*σ)
  (fun σ hσ=>q4.mpr ⟨qe _,by
      simp[(q4.mp hσ).2]⟩)
  (fun s1 _ s2 _ h=>by exact mul_left_cancel h)
  (fun σ hσ=>⟨lr j' j*σ,q4.mpr ⟨qe _,by
      simp[(q4.mp hσ).2]⟩,by simp[<-w8]⟩)
have o:=md
 (qa:Finset (ws (Fin (l.J_aux+1))))
 (qa:Finset (Fin (l.J_aux+1))) (fun σ=>σ (v5 l.J_aux))
rw[q6 rfl (fun j' _=>v j'),qz,wj,wn,kq] at o;simp only[qe,Finset.filter_true,wj,uq,wn] at o;exact_mod_cast (wy _ _).trans o}
have z:∀ idx:Fin l.k->Fin (l.J_aux+1),((qa.filter fun perm:q19 l=>(fun i=>perm i (v5 l.J_aux))=idx).card:ℝ)/(((l.J_aux+1).factorial:ℝ)^l.k)=1/((l.J_aux+1:ℝ)^l.k):=fun idx=>by{
have h0:(qa.filter fun perm:q19 l=>(fun i=>perm i (v5 l.J_aux))=idx).card=∏ i:Fin l.k,(qa.filter fun σ:ws (Fin (l.J_aux+1))=>σ (v5 l.J_aux)=idx i).card:=by
 have heq:(qa.filter fun perm:q19 l=>(fun i=>perm i (v5 l.J_aux))=idx)=Fintype.piFinset fun i:Fin l.k=>qa.filter fun σ:ws (Fin (l.J_aux+1))=>σ (v5 l.J_aux)=idx i:=(by ext perm;rw[q4,bc];simp[funext_iff]);rw[heq,pe]
rw[h0,d4];have h4:((l.J_aux+1).factorial:ℝ)≠0:=ds.mpr (pj _);have h5:((l.J_aux+1:ℝ))≠0:=by positivity
have h3:∀ i:Fin l.k,((qa.filter fun σ:ws (Fin (l.J_aux+1))=>σ (v5 l.J_aux)=idx i).card:ℝ)/((l.J_aux+1).factorial:ℝ)=1/((l.J_aux+1:ℝ)):=fun i=>by
 have h6:=h1 (idx i);push_cast at h6;field_simp [h4,h5];linarith
calc (∏ i:Fin l.k,((qa.filter fun σ:ws (Fin (l.J_aux+1))=>σ (v5 l.J_aux)=idx i).card:ℝ))/(((l.J_aux+1).factorial:ℝ)^l.k)
  = ∏ i:Fin l.k,(((qa.filter fun σ:ws (Fin (l.J_aux+1))=>σ (v5 l.J_aux)=idx i).card:ℝ)/((l.J_aux+1).factorial:ℝ)):=by rw[py,zr,wj,wn]
 _ = ∏ _i:Fin l.k,(1/((l.J_aux+1:ℝ))):=vx rfl fun i _=>h3 i
 _ = 1/((l.J_aux+1:ℝ)^l.k):=by rw[zr,wj,wn,one_div_pow]}
have h2:(∑ perm:q19 l,F (fun i=>perm i (v5 l.J_aux)))=∑ idx:Fin l.k->Fin (l.J_aux+1),((qa.filter fun perm:q19 l=>(fun i=>perm i (v5 l.J_aux))=idx).card:ℝ)*F idx:=by{
rw[<-mj (s:=qa) (t:=qa) (g:=fun perm:q19 l=>fun i=>perm i (v5 l.J_aux)) (fun _ _=>qe _)];refine q6 rfl fun idx _=>?_
calc (∑ perm∈qa.filter (fun perm:q19 l=>(fun i=>perm i (v5 l.J_aux))=idx),F (fun i=>perm i (v5 l.J_aux)))
  = ∑ _perm∈qa.filter (fun perm:q19 l=>(fun i=>perm i (v5 l.J_aux))=idx),F idx:=
      q6 rfl fun perm hperm=>by rw[(q4.mp hperm).2]
 _ = _:=by rw[qz,w4]}
rw[h2,qd,qd];refine q6 rfl fun idx _=>?_;rw[<-w8,one_div_mul_eq_div,z idx]}
private lemma qf3 {S Λ:Type*} [Fintype S] [DecidableEq Λ]
  {μ:S->ℝ} (_h4:∀ s,0<=μ s) (i:S->Λ) (K:S->S->ℂ) {B:ℝ} (hB:0<=B)
  (z:∀ s t,K s t≠0->i s=i t)
  (h1:∀ lam:Λ,q0x μ (qeu i lam K) B) :
  q0x μ K B:=by
 refine ⟨hB,fun f=>?_⟩;let o:Finset Λ:=qa.image i
 have l:∀ g:S->ℂ,q1k μ g=∑ lam∈o,q1k μ (qc9 i lam g):=fun g=>by{
unfold q1k qc9
have h2:∀ lam∈o,(∑ s:S,μ s*‖if i s=lam then g s else 0‖^2)=∑ s∈qa.filter (fun s=>i s=lam),μ s*‖g s‖^2:=fun lam _=>by
  rw[wb];refine q6 rfl fun s _=>by split_ifs <;> simp
rw[q6 rfl h2,mj (fun s _=>ch i (qe s))]}
 have v:∀ lam:Λ,qc9 i lam (q0k μ K f)=q0k μ (qeu i lam K) (qc9 i lam f):=fun lam=>by{
funext s;unfold qc9 q0k qeu
by_cases hs:i s=lam
. rw[v8 hs];refine q6 rfl fun t _=>?_
  by_cases ht:i t=lam
  . simp[hs,ht]
  . have h0:K s t=0:=(by by_contra hne;exact ht ((z s t hne).symm.trans hs));simp[hs,ht,h0]
. rw[qu hs];symm;exact qx fun t _=>by simp[hs]}
 rw[l (q0k μ K f),l f,qd];refine qc fun lam _=>?_;rw[v lam];exact (h1 lam).2 (qc9 i lam f)
private lemma q6v {w:ℤ × ℤ} (z:Int.gcd w.1 w.2=1) {p:ℕ} (v:vm p) :q7u p w:=by
 by_contra h;unfold q7u at h;push Not at h;have l:(p:ℤ) ∣ w.1:=(ze w.1 p).mp h.1;have o:(p:ℤ) ∣ w.2:=(ze w.2 p).mp h.2;have i:p ∣ Int.gcd w.1 w.2:=Int.dvd_gcd l o;rw[z] at i;exact v.not_dvd_one i
private lemma q84 {z:Mod8bDynCfg} {M0:ℕ} {s:js z M0}
  (hs:q0p s) (o:Fin z.k) (h0:Fin (s.inactive o).1.1) :
  ¬ (((s.inactive o).2 h0).1.1 ∣ ∏ i:Fin z.k,∏ h:Fin (z.J_aux+1),(s.active i h).1):=by
 set v:=((s.inactive o).2 h0).1;have l:vm v.1:=z.P.prime_mem o v.1 v.2;intro h4
 obtain ⟨i,_,hi⟩:=q17 l qa
  (fun i=>∏ h:Fin (z.J_aux+1),(s.active i h).1) h4
 obtain ⟨h,_,hh⟩:=q17 l qa
  (fun h=>(s.active i h).1) hi
 have heq:v.1=(s.active i h).1:=(zz l (z.P.prime_mem i _ (s.active i h).2)).mp hh
 by_cases h2:i=o
 . subst h2;have h5:=List.nodup_append.mp (hs.1 i);have h1:(s.active i h).1∈List.ofFn (fun j:Fin (z.J_aux+1)=>(s.active i j).1):=nt.mpr ⟨h,rfl⟩;have h3:v.1∈List.ofFn (fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1.1):=nt.mpr ⟨h0,rfl⟩;exact h5.2.2 _ h1 _ (heq ▸ h3) rfl
 . exact wr.mp (z.P.disjoint_pools o i (Ne.symm h2)) v.2 (heq ▸ (s.active i h).2)
private lemma qme (b:SmoothBumpData) {A0 L Y:ℝ} (hY:0< Y) {t a b':ℤ}
  (l:Y<=(a:ℝ)) (i:(a:ℝ)<=4*Y)
  (v:Y<=(b':ℝ)) (o:(b':ℝ)<=4*Y) :
  starRingEnd ℂ (q6s b A0 L Y (-t) b' a)=q6s b A0 L Y t a b':=by
 have h1:=q33 b (h:=1) zo hY (A0:=A0) (L:=L) (t:=t) (a:=a) (b':=b') l i v o;have h2:=q33 b (h:=1) zo hY (A0:=A0) (L:=L) (t:=-t) (a:=b') (b':=a) v o l i;rw[q7p b (h:=1) zo hY,q5j b (h:=1) zo hY] at h1 h2;simp only[b8,one_dvd,↓reduceIte,iq,zf] at h1 h2;have h4:=q9l b (A0:=A0) (L:=L) hY (t:=t) l i v o
 have h3:starRingEnd ℂ (if -t=b'-a then (1:ℂ) else 0)=if t=a-b' then (1:ℂ) else 0:=by
  have h0:(-t=b'-a)<->(t=a-b'):=by omega
  by_cases ht:t=a-b' <;> simp[h0,ht]
 have z:=qt (starRingEnd ℂ) h2;rw[map_add,h3,h4] at z;exact add_right_cancel (z.symm.trans h1)
def q7d (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (lam:Fin cfg.k->ℝ) {M0:ℕ} :js cfg M0->js cfg M0->ℂ:=fun s t=>∑ Sset:Finset (Fin cfg.k),∑ Iset:Finset (Fin cfg.k),if Sset.Nonempty\/Iset.Nonempty then q23 cfg M0 (q4t cfg G Q lam) Sset Iset s t
 else 0
private def q50 (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (lam:Fin cfg.k->ℝ) {M0:ℕ}
  (a:js cfg M0) (w':q0l cfg):ℝ:=
 let d:=∏ i:Fin cfg.k,∏ h:Fin cfg.J_aux,(a.active i h.castSucc).1
 if q0m cfg G Q a.w.1/\q0m cfg G Q w'.1/\q14 cfg lam (G.a3 Q.2.2) a/\cfg.D<=(d:ℝ)/\((d:ℕ):ℤ) ∣ q21 a.w.1 w'.1/\|((q21 a.w.1 w'.1/(d:ℤ):ℤ):ℝ)|<=5*cfg.Y then 8*(cfg.L^cfg.A0)^3/cfg.Y
 else 0
private lemma qey (i:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin i.k->ℝ) {M0:ℕ} (l:1<=i.L^i.A0)
  (a:js i M0) (v:q0l i) :
  0<=q50 i G Q lam a v:=by
 unfold q50;dsimp only;have hY_pos:=i.Y_pos;have o:0<=i.L^i.A0:=wm.trans l
 split_ifs <;> positivity
private lemma qe5 (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin l.k->ℝ) {M0:ℕ} (v:1<=l.L^l.A0) (s t:js l M0) :
  ‖q4t l G Q lam s t‖<=q50 l G Q lam s t.w:=by
 unfold q4t q4s q50;dsimp only;set d:=∏ i:Fin l.k,∏ h:Fin l.J_aux,(s.active i h.castSucc).1;set a:=∏ i:Fin l.k,(t.active i (v5 l.J_aux)).1;set b:=∏ i:Fin l.k,(s.active i (v5 l.J_aux)).1;set Δ:ℤ:=q21 s.w.1 t.w.1/(d:ℤ);have o:0< d:=vp fun i _=>vp fun h _=>(l.P.prime_mem i _ (s.active i h.castSucc).2).pos;have hY_pos:=l.Y_pos;have h1:0<=l.L^l.A0:=wm.trans v
 split_ifs with hc hok
 . have z:=q7s l.b v hY_pos Δ (a:ℤ) (b:ℤ);rw[v8 hok.2.2.2.2.2] at z;have h0:(l.D/(d:ℝ))*jv l.j a*jv l.j b<=1:=ff (ff ((gm (wc.mpr o)).mpr hc.2.2.2.2.2.1) (q1g _ _) (q2s _ _)) (q1g _ _) (q2s _ _);rw[vn,vn,vn,ve,ve,ve,vb,vb,vb,wi (nb l.D_pos (wc.mpr o)),vz (q1g _ _),vz (q1g _ _)];have h2:((l.D/(d:ℝ))*jv l.j a*jv l.j b)*‖q6s l.b l.A0 l.L l.Y Δ (a:ℤ) (b:ℤ)‖<=1*(8*(l.L^l.A0)^2*l.L^l.A0/l.Y):=ql h0 z (v7 _) wm;linarith [show 1*(8*(l.L^l.A0)^2*l.L^l.A0/l.Y)=8*(l.L^l.A0)^3/l.Y by ring]
 . have h5:¬ |(Δ:ℝ)|<=5*l.Y:=fun h=>hok ⟨hc.1,hc.2.1,hc.2.2.1,hc.2.2.2.2.2.1,hc.2.2.2.2.2.2.2,h⟩;have z:=q7s l.b v hY_pos Δ (a:ℤ) (b:ℤ);rw[qu h5] at z;have hz:q6s l.b l.A0 l.L l.Y Δ (a:ℤ) (b:ℤ)=0:=norm_eq_zero.mp (xn z (v7 _));rw[hz,zk,gr]
 . rw[gr];positivity
 . exact gr.le
private lemma qch (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
   (lam:Fin l.k->ℝ) {M0:ℕ} (h6:1<=l.L^l.A0) (hb:1<=l.Y)
   (Sset:Finset (Fin l.k)) (s:js l M0) :
   q3j (jz l.P (ju l))
    (q1s l.P (ju l) (q4t l G Q lam) Sset ∅) s<=
    1496*(l.L^l.A0)^3:=by
 have hY_pos:=l.Y_pos
 have h9:=q60 l M0 (q4t l G Q lam)
   (fun a w' _=>q50 l G Q lam a w')
   (fun a w' _=>qey l G Q lam h6 a w')
   (fun a b _ _ _=>qe5 l G Q lam h6 a b) Sset ∅ s
 refine h9.trans ?_
 by_cases hs:q0p s
 {
rw[v8 hs];simp only[Finset.notMem_empty,↓reduceIte]
have h1:(∑ p':q1r l,∏ i:Fin l.k,q00 l.P i (p' i).1)<=1:=by
 rw[<-dl (fun i (q:q01 l.P i)=>q00 l.P i q.1)]
 exact (q1q qa _ _ (fun i _=>qw fun q _=>(q1e _ _ _).le)
   fun i _=>by rw[bv (l.P.pool i) (fun p=>q00 l.P i p)];exact q86 l.P i).trans_eq
   mb
have h5:(∑ w':q0l l,q50 l G Q lam s w')<=1496*(l.L^l.A0)^3:=by{
set d:=∏ i:Fin l.k,∏ h:Fin l.J_aux,(s.active i h.castSucc).1
by_cases v:q0m l G Q s.w.1
. have o:0< jy (G.a3 Q.2.2) s.w.1:=(by linarith [(q31 v).1]);have h3:Int.gcd s.w.1.1 s.w.1.2=1:=(q4.mp s.w.2).2;let Δmax:ℕ:=⌊5*l.Y⌋₊;let Δset:Finset ℤ:=q9 (-(Δmax:ℤ)) (Δmax:ℤ)
  have h8:∀ w':q0l l,q50 l G Q lam s w'<=∑ Δ∈Δset,if q21 s.w.1 w'.1=(d:ℤ)*Δ/\(1/16:ℝ)<=jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) s.w.1/\jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) s.w.1<=16 then 8*(l.L^l.A0)^3/l.Y else 0:=fun w'=>by{
unfold q50;dsimp only;split_ifs with hc
. set Δ:=q21 s.w.1 w'.1/(d:ℤ);have hdΔ:q21 s.w.1 w'.1=(d:ℤ)*Δ:=(lw hc.2.2.2.2.1).symm
  have hΔ_mem:Δ∈Δset:=by{
rw[qk];have h4:(Δ.natAbs:ℝ)<=5*l.Y:=(by rw[<-zd,lb,n6];exact hc.2.2.2.2.2);have ha:Δ.natAbs<=Δmax:=Nat.le_floor h4;omega}
  have z:(1/16:ℝ)<=jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) s.w.1/\jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) s.w.1<=16:=by{
have h4:=G.cell_bounds Q
exact ⟨(gs (by norm_num:(0:ℝ)<16) o).mpr (by nlinarith [v.2.1,hc.2.1.1,h4.1]),
 (vy o).mpr (by nlinarith [v.1,hc.2.1.2.1,h4.1])⟩}
  have h2:=gn
     (f:=fun Δ':ℤ=>if q21 s.w.1 w'.1=(d:ℤ)*Δ'/\(1/16:ℝ)<=jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) s.w.1/\jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) s.w.1<=16 then 8*(l.L^l.A0)^3/l.Y else 0)
     (fun _ _=>by split_ifs <;> positivity) hΔ_mem
  rw[v8 ⟨hdΔ,z.1,z.2⟩] at h2;exact h2
. exact qw fun _ _=>by split_ifs <;> positivity}
  refine (qc fun w' _=>h8 w').trans ?_;rw[qo]
  have hcardΔ:(Δset.card:ℝ)<=11*l.Y:=by
   rw[q3l Δmax];push_cast;linarith [zu (by positivity:(0:ℝ)<=5*l.Y)]
  calc _ <=∑ _Δ∈Δset,17*(8*(l.L^l.A0)^3/l.Y):=qc fun Δ _=>by{
rw[<-wb,qz,w4];refine q7 ?_ (by positivity)
have h7:(qa.filter fun w':q0l l=>q21 s.w.1 w'.1=(d:ℤ)*Δ/\(1/16:ℝ)<=jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) s.w.1/\jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) s.w.1<=16).card=((ju l).filter fun w':ℤ × ℤ=>q21 s.w.1 w'=(d:ℤ)*Δ/\(1/16:ℝ)<=jy (G.a3 Q.2.2) w'/jy (G.a3 Q.2.2) s.w.1/\jy (G.a3 Q.2.2) w'/jy (G.a3 Q.2.2) s.w.1<=16).card:=cz (fun w' _=>w'.1) (fun w' hw'=>q4.mpr ⟨w'.2,(q4.mp hw').2⟩)
  (fun _ _ _ _ h=>y3 h)
  (fun w' hw'=>⟨⟨w',(q4.mp hw').1⟩,q4.mpr ⟨qe _,(q4.mp hw').2⟩,rfl⟩)
exact_mod_cast h7.symm ▸ q7i l (G.a3 Q.2.2) s.w.1 h3 o.ne' ((d:ℤ)*Δ)}
   _ = (Δset.card:ℝ)*(136*(l.L^l.A0)^3/l.Y):=by rw[qz,w4];ring
   _ <=(11*l.Y)*(136*(l.L^l.A0)^3/l.Y):=q7 hcardΔ (by positivity)
   _ = 1496*(l.L^l.A0)^3:=by field_simp [hY_pos.ne'];ring
. have hz:∀ w',q50 l G Q lam s w'=0:=fun w'=>qu (fun h=>v h.1);simp_rw[hz,cp];positivity}
have h0:(∑ w':q0l l,∑ p':q1r l,q50 l G Q lam s w'*∏ i:Fin l.k,q00 l.P i (p' i).1)=(∑ w':q0l l,q50 l G Q lam s w')*(∑ p':q1r l,∏ i:Fin l.k,q00 l.P i (p' i).1):=(by rw[vj];refine q6 rfl fun w' _=>(qd _ _ _).symm);rw[h0]
exact (ql h5 h1 (qw fun _ _=>zt fun _ _=>(q1e _ _ _).le)
 (by positivity)).trans_eq (wh _)}
 . rw[qu hs];positivity
private lemma qlo {Y lamG p_min pStar:ℝ} (h7:1<=Y) (v:0< p_min)
  (h6:p_min<=pStar) (l:Y^(-(4/5:ℝ))<=lamG) (o:lamG<=2*Y^(-(1/2:ℝ))) :
  let A':ℕ:=⌊42/lamG⌋₊;let B':ℕ:=⌊21*Y*lamG⌋₊
  9*((((A':ℝ)+1)*((B':ℝ)+1))/pStar+((A':ℝ)+(B':ℝ)+2))<=8712*Y*(p_min⁻¹+Y^(-(1/10:ℝ))):=by
 intro A' B';have hY_pos:0< Y:=by linarith
 have i:0< lamG:=y6 (wx hY_pos _) l
 have h1:(A':ℝ)+1<=44/lamG:=by{
have ha:(A':ℝ)<=42/lamG:=zu (by positivity)
have hf:lamG<=2:=o.trans (by nlinarith [gf h7 (by norm_num:(-(1/2:ℝ))<=0)])
have hi:(1:ℝ)<=2/lamG:=(wd i).mpr (by linarith)
have hj:42/lamG+2/lamG=44/lamG:=by ring
linarith}
 have h2:(B':ℝ)+1<=22*Y*lamG:=by{
have ha:(B':ℝ)<=21*Y*lamG:=zu (by positivity)
have hf:(1:ℝ)<=Y*lamG:=by{
have hl:(1:ℝ)<=Y^(1/5:ℝ):=y9 h7 (by norm_num)
have hg:Y*Y^(-(4/5:ℝ))=Y^(1/5:ℝ):=by{
calc Y*Y^(-(4/5:ℝ))=Y^(1:ℝ)*Y^(-(4/5:ℝ)):=by rw[za]
 _ = Y^((1:ℝ)+-(4/5:ℝ)):=(vh hY_pos _ _).symm
 _ = Y^(1/5:ℝ):=by norm_num}
nlinarith [q5 l hY_pos.le]}
linarith}
 have h8:((A':ℝ)+1)*((B':ℝ)+1)/pStar<=968*Y*p_min⁻¹:=by{
have he:((A':ℝ)+1)*((B':ℝ)+1)<=968*Y:=by
 calc _ <=(44/lamG)*(22*Y*lamG):=ql h1 h2 (by positivity) (by positivity)
     _ = 968*Y:=by field_simp [i.ne'];ring
rw[z7];exact ql he (inv_anti₀ v h6) (fl.mpr (c9 v.le h6)) (by positivity)}
 have h3:1/lamG<=Y^(4/5:ℝ):=by{
rw[vy i]
calc (1:ℝ)=Y^(4/5:ℝ)*Y^(-(4/5:ℝ)):=by rw[<-vh hY_pos];norm_num
 _ <=Y^(4/5:ℝ)*lamG:=q5 l (vg hY_pos.le _)}
 have h4:Y*lamG<=2*Y^(1/2:ℝ):=by{
calc Y*lamG<=Y*(2*Y^(-(1/2:ℝ))):=q5 o hY_pos.le
 _ = 2*(Y^(1:ℝ)*Y^(-(1/2:ℝ))):=by rw[za];ring
 _ = 2*Y^((1:ℝ)+-(1/2:ℝ)):=by rw[<-vh hY_pos]
 _ = 2*Y^(1/2:ℝ):=by norm_num}
 have h0:Y^(4/5:ℝ)<=Y*Y^(-(1/10:ℝ)):=by{
have ha:Y*Y^(-(1/10:ℝ))=Y^(9/10:ℝ):=by
 calc Y*Y^(-(1/10:ℝ))=Y^(1:ℝ)*Y^(-(1/10:ℝ)):=by rw[za]
     _ = Y^((1:ℝ)+-(1/10:ℝ)):=(vh hY_pos _ _).symm
     _ = Y^(9/10:ℝ):=by norm_num
rw[ha];exact qg h7 (by norm_num)}
 have z:Y^(1/2:ℝ)<=Y^(4/5:ℝ):=qg h7 (by norm_num)
 have h9:(A':ℝ)+(B':ℝ)+2<=88*Y*Y^(-(1/10:ℝ)):=by{
have hb:44/lamG<=44*Y^(4/5:ℝ):=by
 calc 44/lamG=44*(1/lamG):=by ring
     _ <=44*Y^(4/5:ℝ):=q5 h3 (by norm_num)
have hd:22*Y*lamG<=44*Y^(1/2:ℝ):=by
 calc 22*Y*lamG=22*(Y*lamG):=by ring
     _ <=22*(2*Y^(1/2:ℝ)):=q5 h4 (by norm_num)
     _ = 44*Y^(1/2:ℝ):=by ring
linarith only [h1,h2,hb,hd,z,h0]}
 have h5:0<=Y*Y^(-(1/10:ℝ)):=qs hY_pos.le (vg hY_pos.le _)
 calc 9*((((A':ℝ)+1)*((B':ℝ)+1))/pStar+((A':ℝ)+(B':ℝ)+2))
   <= 9*(968*Y*p_min⁻¹+88*Y*Y^(-(1/10:ℝ))):=
       q5 (zb h8 h9) (by norm_num)
  _ <=9*(968*Y*p_min⁻¹+968*(Y*Y^(-(1/10:ℝ)))):=by linarith only [h5]
  _ = 8712*Y*(p_min⁻¹+Y^(-(1/10:ℝ))):=by ring
private lemma qlp (o:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin o.k->ℝ) {M0:ℕ} {h3:ℝ}
  (uv:1<=o.L^o.A0) (v1:1<=o.Y) (hz:0< h3)
  (hy:∀ (i:Fin o.k) (p:q01 o.P i),h3<=(p.1:ℝ))
  (s:js o M0) (hs:q0p s) (he:q0m o G Q s.w.1)
  (hj:q14 o lam (G.a3 Q.2.2) s)
  (z:Fin o.k) (h5:Fin (s.inactive z).1.1) :
  let pStar:=((s.inactive z).2 h5).1;let ℓStar:=((s.inactive z).2 h5).2
  (∑ w':q0l o,if (q04 pStar.1 w'.1).1=ℓStar.1 then q50 o G Q lam s w' else 0)<=
  69696*(o.L^o.A0)^3*(h3⁻¹+o.Y^(-(1/10:ℝ))):=by
 dsimp only;have hY_pos:=o.Y_pos;set d:=∏ i:Fin o.k,∏ h:Fin o.J_aux,(s.active i h.castSucc).1;set pStar:=((s.inactive z).2 h5).1;set ℓStar:=((s.inactive z).2 h5).2;have h0:vm pStar.1:=o.P.prime_mem z pStar.1 pStar.2;have hp:Int.gcd s.w.1.1 s.w.1.2=1:=(q4.mp s.w.2).2;let wHat:=q32 s.w.1;have h4:q21 s.w.1 wHat=1:=q53 hp;let ρ:=q1d (G.a3 Q.2.2) s.w.1;have v:0< jy (G.a3 Q.2.2) s.w.1:=by linarith [(q31 he).1]
 have hv:∀ m:ℕ,1<=m->(m:ℝ)<=o.Y^(1/5:ℝ)->o.Y^(-(7/10:ℝ))< q18 ((m:ℝ)*((d:ℝ)*ρ)):=fun m hm1 hm2=>by
  have hd:=hj.1 d (qc0 s.active) m (qk.mpr ⟨hm1,Nat.le_floor hm2⟩);simpa[zj,w8] using hd
 obtain ⟨b1,b2,hq,ht,hb,hl,_,v3⟩:=q8k (d:=d) v1 h4 hv
 have h6:¬ (pStar.1 ∣ d):=fun hdvd=>by
  apply q84 hs z h5;have heq:(∏ i:Fin o.k,∏ h:Fin (o.J_aux+1),(s.active i h).1)=d*∏ i:Fin o.k,(s.active i (v5 o.J_aux)).1:=(by dsimp only[d];simp_rw[kx,zi]);exact hdvd.trans (heq ▸ v6 _ _)
 let A':ℕ:=⌊42/hq⌋₊;let B':ℕ:=⌊21*o.Y*hq⌋₊;have uf:0< hq:=y6 (wx hY_pos _) hb;let u1:ℤ:=if ℓStar.1< pStar.1 then 1 else 0;let u2:ℤ:=if ℓStar.1< pStar.1 then -(ℓStar.1:ℤ) else 1;let a0:ℤ:=u1*b1.1+u2*b1.2;let b0:ℤ:=u1*b2.1+u2*b2.2
 have vs:¬ ((pStar.1:ℤ) ∣ a0/\(pStar.1:ℤ) ∣ b0):=fun ⟨ha0,hb0⟩=>by{
have h7:(pStar.1:ℤ) ∣ q21 b1 b2:=by
 by_cases h9:ℓStar.1< pStar.1
 . have k1:q21 b1 b2=b2.2*a0-b1.2*b0:=(by unfold q21 a0 b0 u1 u2;simp[h9];ring);rw[k1];exact dvd_sub (yb ha0 _) (yb hb0 _)
 . have k1:q21 b1 b2=b1.1*b0-b2.1*a0:=(by unfold q21 a0 b0 u1 u2;simp[h9];ring);rw[k1];exact dvd_sub (yb hb0 _) (yb ha0 _)
rw[ht] at h7;exact h6 (yz.mp h7)}
 let Wset:=qa.filter fun w':q0l o=>(q04 pStar.1 w'.1).1=ℓStar.1/\q0m o G Q w'.1/\((d:ℕ):ℤ) ∣ q21 s.w.1 w'.1/\|((q21 s.w.1 w'.1/(d:ℤ):ℤ):ℝ)|<=5*o.Y
 have hg:(Wset.card:ℝ)<=8712*o.Y*(h3⁻¹+o.Y^(-(1/10:ℝ))):=by{
let jb:=((q9 (-(A':ℤ)) (A':ℤ)) ×ˢ (q9 (-(B':ℤ)) (B':ℤ))).filter
 fun k:ℤ × ℤ=>(pStar.1:ℤ) ∣ a0*k.1+b0*k.2
have hu:∀ w'∈Wset,∃ k∈jb,w'.1=(k.1*b1.1+k.2*b2.1,k.1*b1.2+k.2*b2.2):=fun w' hw'=>by{
rcases (q4.mp hw').2 with ⟨hℓ,hchi_w,hdvd,hΔ5⟩
set l:ℤ:=q21 s.w.1 w'.1/(d:ℤ);set h:ℤ:=q21 w'.1 wHat
have ha:w'.1=(h*s.w.1.1+l*(d:ℤ)*wHat.1,h*s.w.1.2+l*(d:ℤ)*wHat.2):=by{
have k0:q21 s.w.1 w'.1=l*(d:ℤ):=(by rw[wy];exact (lw hdvd).symm);unfold q21 at h4 k0;unfold h q21;ext <;> dsimp only
. linear_combination -w'.1.1*h4+wHat.1*k0
. linear_combination -w'.1.2*h4+wHat.2*k0}
have hn:(h:ℝ)+(l:ℝ)*((d:ℝ)*ρ)=jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) s.w.1:=by{
have hd:jy (G.a3 Q.2.2) w'.1=(h:ℝ)*jy (G.a3 Q.2.2) s.w.1+(l:ℝ)*(d:ℝ)*jy (G.a3 Q.2.2) wHat:=by
  conv_lhs=>rw[ha]
  unfold jy;push_cast;ring
rw[hd];unfold ρ q1d;field_simp [v.ne'];ring}
have j0:|(h:ℝ)+(l:ℝ)*((d:ℝ)*ρ)|<=16:=by{
rw[hn,wi (nb (by linarith [(q31 hchi_w).1]) v)]
have hd:=G.cell_bounds Q;exact (vy v).mpr (by nlinarith [he.1,hchi_w.2.1,hd.1])}
obtain ⟨k,k2,a4,ab⟩:=v3 h l (by norm_num:(0:ℝ)<=5) (by norm_num:(0:ℝ)<=16) hΔ5 j0
have ho:w'.1=(k.1*b1.1+k.2*b2.1,k.1*b1.2+k.2*b2.2):=ha.trans k2
have hw:k∈jb:=by{
rw[q4,v9,qk,qk];have vt:k.1.natAbs<=A':=Nat.le_floor (by rw[<-zd,lb,n6];linarith)
have vu:k.2.natAbs<=B':=Nat.le_floor (by rw[<-zd,lb,n6];linarith)
refine ⟨⟨⟨by omega,by omega⟩,⟨by omega,by omega⟩⟩,?_⟩
have hm:q47 pStar.1 w'.1 ℓStar:=(q4a h0 (q6v (q4.mp w'.2).2 h0) ℓStar).mpr (y7 hℓ.symm);rw[<-ze];have ji:a0*k.1+b0*k.2=u1*w'.1.1+u2*w'.1.2:=(by rw[ho];dsimp only[a0,b0];ring);rw[ji];unfold q47 at hm
by_cases h9:ℓStar.1< pStar.1
. rw[v8 h9] at hm;dsimp only[u1,u2];rw[v8 h9,v8 h9];push_cast;rw[hm];ring
. rw[qu h9] at hm;dsimp only[u1,u2];rw[qu h9,qu h9];push_cast;rw[hm];ring}
exact ⟨k,hw,ho⟩}
have hf:Wset.card<=jb.card:=by{
let f:q0l o->ℤ × ℤ:=fun w'=>if hw':w'∈Wset then (hu w' hw').choose else (0,0)
refine zy f (fun w' hw'=>by
    have ja:w'∈Wset:=zx.mp hw'
    dsimp[f];rw[dc ja];exact zx.mpr (hu w' ja).choose_spec.1) ?_
intro w1 h1 w2 h2 heq;have ug:w1∈Wset:=zx.mp h1;have up:w2∈Wset:=zx.mp h2;have hd:=(hu w1 ug).choose_spec.2;have vi:=(hu w2 up).choose_spec.2;dsimp[f] at heq;rw[dc ug,dc up] at heq;exact y3 (hd.trans (by rw[heq];exact vi.symm))}
have jt:=qic (A':=A') (B':=B') h0 vs;exact (kn.mpr hf).trans (jt.trans (qlo v1 hz (hy z pStar) hb hl))}
 calc (∑ w':q0l o,if (q04 pStar.1 w'.1).1=ℓStar.1 then q50 o G Q lam s w' else 0)
   <= ∑ _w'∈Wset,(8*(o.L^o.A0)^3/o.Y):=by{
rw[wb];refine qc fun w' _=>?_;have hr:0<=o.L^o.A0:=wm.trans uv
by_cases h8:(q04 pStar.1 w'.1).1=ℓStar.1
. rw[v8 h8];unfold q50;dsimp only
  by_cases hi:q0m o G Q s.w.1/\q0m o G Q w'.1/\q14 o lam (G.a3 Q.2.2) s/\o.D<=(d:ℝ)/\((d:ℕ):ℤ) ∣ q21 s.w.1 w'.1/\|((q21 s.w.1 w'.1/(d:ℤ):ℤ):ℝ)|<=5*o.Y
  . rw[v8 hi,v8 ⟨h8,hi.2.1,hi.2.2.2.2.1,hi.2.2.2.2.2⟩]
  {
rw[qu hi]
by_cases va:(q04 pStar.1 w'.1).1=ℓStar.1/\q0m o G Q w'.1/\((d:ℕ):ℤ) ∣ q21 s.w.1 w'.1/\|((q21 s.w.1 w'.1/(d:ℤ):ℤ):ℝ)|<=5*o.Y
. rw[v8 va];exact yx (qs (by norm_num) (gj hr 3)) hY_pos.le
. rw[qu va]}
. rw[qu h8,qu (fun h=>h8 h.1)]}
  _ = (Wset.card:ℝ)*(8*(o.L^o.A0)^3/o.Y):=by rw[qz,w4]
  _ <=(8712*o.Y*(h3⁻¹+o.Y^(-(1/10:ℝ))))*(8*(o.L^o.A0)^3/o.Y):=
       q7 hg (by positivity)
  _ = 69696*(o.L^o.A0)^3*(h3⁻¹+o.Y^(-(1/10:ℝ))):=by field_simp [hY_pos.ne'];ring
private lemma qil (o:Mod8bDynCfg) {M0:ℕ}
   (Iset:Finset (Fin o.k)) (s:js o M0) (l:Fin o.k) (p0:q01 o.P l) :
   (∑ p':q1r o,(if p' l=p0 then (1:ℝ) else 0)*∏ i∈qa.erase l,if i∈Iset then (1/o.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=p' i).card:ℝ) else q00 o.P i (p' i).1)<=
   ∏ i∈qa.erase l,if i∈Iset then (M0:ℝ)/o.P.V i else 1:=by
 have h1:(∑ p':q1r o,(if p' l=p0 then (1:ℝ) else 0)*∏ i∈qa.erase l,if i∈Iset then (1/o.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=p' i).card:ℝ) else q00 o.P i (p' i).1)=∑ p':q1r o,∏ i:Fin o.k,if i=l then (if (p' i).1=p0.1 then (1:ℝ) else 0)
     else if i∈Iset then (1/o.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=p' i).card:ℝ)
     else q00 o.P i (p' i).1:=
   q6 rfl fun p' _=>by{
rw[<-dw qa _ (qe l),v8 rfl];refine congrArg₂ (·*·) (by simp only[ee]) ?_
exact vx rfl fun i hi=>by rw[qu (un hi)]}
 rw[h1,<-dl (fun i (q:q01 o.P i)=>if i=l then (if q.1=p0.1 then (1:ℝ) else 0) else if i∈Iset then (1/o.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=q).card:ℝ) else q00 o.P i q.1),← dw qa _ (qe l)];have h3:(∑ q:q01 o.P l,if l=l then (if q.1=p0.1 then (1:ℝ) else 0) else if l∈Iset then (1/o.P.V l)*((qa.filter fun r:Fin (s.inactive l).1.1=>((s.inactive l).2 r).1=q).card:ℝ) else q00 o.P l q.1)=1:=by simp only[↓reduceIte,<-ee,rk,qe]
 rw[h3,zf]
 refine q1q _ _ _ (fun i _=>qw fun q _=>by
   have:=o.P.V_pos i;have:=q1e o.P i q.1;split_ifs <;> positivity) fun i hi=>?_
 simp_rw[qu (un hi)]
 by_cases v:i∈Iset
 {
simp_rw[v8 v,<-qd,<-f9]
have z:=md (qa:Finset (Fin (s.inactive i).1.1))
 (qa:Finset (q01 o.P i)) (fun r=>((s.inactive i).2 r).1)
have h0:((s.inactive i).1.1:ℝ)<=(M0:ℝ):=by exact_mod_cast xp.mp (s.inactive i).1.2
rw[show (∑ q:q01 o.P i,(qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=q).card)=
 (s.inactive i).1.1 by simpa using z,one_div_mul_eq_div]
exact qm h0 (o.P.V_pos i).le}
 . simp_rw[qu v];rw[bv (o.P.pool i) (fun p=>q00 o.P i p)];exact q86 o.P i
private lemma qen (o:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
   (lam:Fin o.k->ℝ) {M0:ℕ} {v:ℝ}
   (h0:1<=o.L^o.A0) (hi:1<=o.Y) (hd:0< v)
   (hb:∀ (i:Fin o.k) (p:q01 o.P i),v<=(p.1:ℝ))
   (he:∀ i:Fin o.k,(1/8:ℝ)<=o.P.V i)
   (Sset Iset:Finset (Fin o.k)) (hI:Iset.Nonempty) (s:js o M0) :
   q3j (jz o.P (ju o))
    (q1s o.P (ju o) (q4t o G Q lam) Sset Iset) s<=
    69696*(o.L^o.A0)^3*(8*max (M0:ℝ) 1)^o.k*(v⁻¹+o.Y^(-(1/10:ℝ))):=by
 have hY_pos:=o.Y_pos
 have hj:=q60 o M0 (q4t o G Q lam)
   (fun a w' _=>q50 o G Q lam a w')
   (fun a w' _=>qey o G Q lam h0 a w')
   (fun a b _ _ _=>qe5 o G Q lam h0 a b) Sset Iset s
 refine hj.trans ?_;set d:=∏ i:Fin o.k,∏ h:Fin o.J_aux,(s.active i h.castSucc).1
 by_cases h5:q0p s/\q0m o G Q s.w.1/\q14 o lam (G.a3 Q.2.2) s/\o.D<=(d:ℝ)
 {
rcases h5 with ⟨hs,hchi_s,hgood_s,_⟩
rw[v8 hs];set l:=Iset.max' hI;have z:l∈Iset:=Iset.max'_mem hI
let Pother (p':q1r o):ℝ:=∏ i∈qa.erase l,if i∈Iset then (1/o.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=p' i).card:ℝ)
   else q00 o.P i (p' i).1
have h3:∀ p',0<=Pother p':=fun p'=>zt fun i _=>by
 have:=o.P.V_pos i;have:=q1e o.P i (p' i).1;split_ifs <;> positivity
have h4:∀ (w':q0l o) (p':q1r o),(∏ i:Fin o.k,if i∈Iset then (1/o.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=p' i/\((s.inactive i).2 r).2.1=(q04 (p' i).1 w'.1).1).card:ℝ) else q00 o.P i (p' i).1)<=((1/o.P.V l)*∑ rStar:Fin (s.inactive l).1.1,if ((s.inactive l).2 rStar).1=p' l/\(q04 ((s.inactive l).2 rStar).1.1 w'.1).1=((s.inactive l).2 rStar).2.1 then (1:ℝ) else 0)*Pother p':=fun w' p'=>by{
rw[<-dw qa _ (qe l),v8 z]
refine ql ?_ ?_ (zt fun i _=>by have:=o.P.V_pos i;have:=q1e o.P i (p' i).1;split_ifs <;> positivity)
  (by have:=o.P.V_pos l;exact qs (by positivity) (qw fun _ _=>by split_ifs <;> positivity))
. refine q5 (le_of_eq ?_) (by have:=o.P.V_pos l;positivity)
  rw[<-wb,qz,w4,wh];congr 1;congr 1;ext r;simp only[q4,qe,bg];exact ⟨fun ⟨h1,h2⟩=>⟨h1,(qt (fun p:q01 o.P l=>(q04 p.1 w'.1).1) h1).trans h2.symm⟩,fun ⟨h1,h2⟩=>⟨h1,h2.symm.trans (qt (fun p:q01 o.P l=>(q04 p.1 w'.1).1) h1)⟩⟩
. refine q1q _ _ _ (fun i _=>by have:=o.P.V_pos i;have:=q1e o.P i (p' i).1;split_ifs <;> positivity)
   fun i _=>by{
split_ifs
. exact q5 (kn.mpr (wk fun r hr=>q4.mpr ⟨qe _,(q4.mp hr).2.1⟩))
   (by have:=o.P.V_pos i;positivity)
. exact zo}}
have h9:(∏ i:Fin o.k,if i∈Iset then (M0:ℝ)/o.P.V i else 1)<=(8*max (M0:ℝ) 1)^o.k:=by{
calc _ <=∏ _i:Fin o.k,(8*max (M0:ℝ) 1):=q1q qa _ _
      (fun i _=>by have:=o.P.V_pos i;split_ifs <;> positivity) fun i _=>by{
split_ifs
. rw[vy (o.P.V_pos i)];nlinarith [he i,vk (M0:ℝ) 1,vf (M0:ℝ) 1]
. linarith [vf (M0:ℝ) 1]}
  _ = (8*max (M0:ℝ) 1)^o.k:=by rw[zr,wj,wn]}
have h7:(∑ w':q0l o,∑ p':q1r o,q50 o G Q lam s w'*(((1/o.P.V l)*∑ rStar:Fin (s.inactive l).1.1,if ((s.inactive l).2 rStar).1=p' l/\(q04 ((s.inactive l).2 rStar).1.1 w'.1).1=((s.inactive l).2 rStar).2.1 then (1:ℝ) else 0)*Pother p'))=(1/o.P.V l)*∑ rStar:Fin (s.inactive l).1.1,(∑ w':q0l o,if (q04 ((s.inactive l).2 rStar).1.1 w'.1).1=((s.inactive l).2 rStar).2.1 then q50 o G Q lam s w' else 0)*(∑ p':q1r o,(if p' l=((s.inactive l).2 rStar).1 then (1:ℝ) else 0)*Pother p'):=by{
have hL:∀ (w':q0l o) (p':q1r o),q50 o G Q lam s w'*(((1/o.P.V l)*∑ rStar:Fin (s.inactive l).1.1,if ((s.inactive l).2 rStar).1=p' l/\(q04 ((s.inactive l).2 rStar).1.1 w'.1).1=((s.inactive l).2 rStar).2.1 then (1:ℝ) else 0)*Pother p')=∑ rStar:Fin (s.inactive l).1.1,(1/o.P.V l)*((if (q04 ((s.inactive l).2 rStar).1.1 w'.1).1=((s.inactive l).2 rStar).2.1 then q50 o G Q lam s w' else 0)*((if p' l=((s.inactive l).2 rStar).1 then (1:ℝ) else 0)*Pother p')):=fun w' p'=>by{
rw[qd,vj,qd];refine q6 rfl fun rStar _=>?_
by_cases h8:((s.inactive l).2 rStar).1=p' l <;>
 by_cases h6:(q04 ((s.inactive l).2 rStar).1.1 w'.1).1=((s.inactive l).2 rStar).2.1
. rw[v8 ⟨h8,h6⟩,v8 h6,v8 h8.symm];ring
. rw[qu (fun h=>h6 h.2),qu h6];ring
. rw[qu (fun h=>h8 h.1),v8 h6,qu (fun h=>h8 h.symm)];ring
. rw[qu (fun h=>h8 h.1),qu h6];ring}
rw[q6 rfl fun w' _=>q6 rfl fun p' _=>hL w' p'];rw[qo];have hg:∀ p':q1r o,(∑ w':q0l o,∑ rStar:Fin (s.inactive l).1.1,(1/o.P.V l)*((if (q04 ((s.inactive l).2 rStar).1.1 w'.1).1=((s.inactive l).2 rStar).2.1 then q50 o G Q lam s w' else 0)*((if p' l=((s.inactive l).2 rStar).1 then (1:ℝ) else 0)*Pother p')))=∑ rStar:Fin (s.inactive l).1.1,∑ w':q0l o,(1/o.P.V l)*((if (q04 ((s.inactive l).2 rStar).1.1 w'.1).1=((s.inactive l).2 rStar).2.1 then q50 o G Q lam s w' else 0)*((if p' l=((s.inactive l).2 rStar).1 then (1:ℝ) else 0)*Pother p')):=fun _=>qo;rw[q6 rfl fun p' _=>hg p'];rw[qo,qd];refine q6 rfl fun rStar _=>?_;rw[vj,qd,qo];refine q6 rfl fun w' _=>?_;rw[qd,qd]}
have ha:0<=69696*(o.L^o.A0)^3*(v⁻¹+o.Y^(-(1/10:ℝ))):=by have : 0<=o.L^o.A0:=wm.trans h0;positivity
calc _ <=∑ w':q0l o,∑ p':q1r o,q50 o G Q lam s w'*(((1/o.P.V l)*∑ rStar:Fin (s.inactive l).1.1,if ((s.inactive l).2 rStar).1=p' l/\(q04 ((s.inactive l).2 rStar).1.1 w'.1).1=((s.inactive l).2 rStar).2.1 then (1:ℝ) else 0)*Pother p'):=qc fun w' _=>qc fun p' _=>q5 (h4 w' p') (qey o G Q lam h0 s w')
 _ = (1/o.P.V l)*∑ rStar:Fin (s.inactive l).1.1,(∑ w':q0l o,if (q04 ((s.inactive l).2 rStar).1.1 w'.1).1=((s.inactive l).2 rStar).2.1 then q50 o G Q lam s w' else 0)*(∑ p':q1r o,(if p' l=((s.inactive l).2 rStar).1 then (1:ℝ) else 0)*Pother p'):=h7
 _ <=(1/o.P.V l)*∑ _rStar:Fin (s.inactive l).1.1,(69696*(o.L^o.A0)^3*(v⁻¹+o.Y^(-(1/10:ℝ))))*(∏ i∈qa.erase l,if i∈Iset then (M0:ℝ)/o.P.V i else 1):=q5 (qc fun rStar _=>ql (qlp o G Q lam h0 hi hd hb s hs hchi_s hgood_s l rStar) (qil o Iset s l ((s.inactive l).2 rStar).1)
       (qw fun p' _=>qs (by split_ifs <;> norm_num) (h3 p'))
       ha) (by have:=o.P.V_pos l;positivity)
 _ = ((s.inactive l).1.1:ℝ)/o.P.V l*(∏ i∈qa.erase l,if i∈Iset then (M0:ℝ)/o.P.V i else 1)*(69696*(o.L^o.A0)^3*(v⁻¹+o.Y^(-(1/10:ℝ)))):=by rw[qz,wj,wn,w4];ring
 _ <=(∏ i:Fin o.k,if i∈Iset then (M0:ℝ)/o.P.V i else 1)*(69696*(o.L^o.A0)^3*(v⁻¹+o.Y^(-(1/10:ℝ)))):=by{
rw[<-dw qa _ (qe l),v8 z];have hf:((s.inactive l).1.1:ℝ)<=(M0:ℝ):=(by exact_mod_cast xp.mp (s.inactive l).1.2)
refine q7 (q7 (qm hf (o.P.V_pos l).le)
   (zt fun i _=>by have:=o.P.V_pos i;split_ifs <;> positivity)) (by positivity)}
 _ <=_:=by{
have:=q7 h9 (by positivity:0<=69696*(o.L^o.A0)^3*(v⁻¹+o.Y^(-(1/10:ℝ))))
linarith}}
 {
by_cases hs:q0p s
. rw[v8 hs];have hz:∀ w',q50 o G Q lam s w'=0:=fun w'=>qu (fun h=>h5 ⟨hs,h.1,h.2.2.1,h.2.2.2.1⟩);simp_rw[hz,zn,cp];positivity
. rw[qu hs];positivity}
lemma qjy (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin l.k->ℝ) {M0:ℕ} {z:ℝ}
  (h1:1<=l.L^l.A0) (h6:1<=l.Y) (h3:0< z)
  (h2:∀ (i:Fin l.k) (p:q01 l.P i),z<=(p.1:ℝ))
  (v:∀ i:Fin l.k,(1/8:ℝ)<=l.P.V i) (h5:∀ i:Fin l.k,l.P.V i<=3) :
  let C_hit:ℝ:=(24:ℝ)^l.k*69696*(l.L^l.A0)^3*(8*max (M0:ℝ) 1)^l.k;let eps:ℝ:=C_hit*(z⁻¹+l.Y^(-(1/10:ℝ)));let C_crude:ℝ:=max ((24:ℝ)^l.k*1496*(l.L^l.A0)^3) eps
  q0x (jz l.P (ju l)) (q7d l G Q lam (M0:=M0))
   (((2:ℝ)^(2*l.k))*vq (C_crude*eps)):=by
 intro C_hit eps C_crude;let μ:=jz (J:=l.J_aux) (M0:=M0) l.P (ju l);have he:=q29 (J:=l.J_aux) (M0:=M0) l.P (ju l);have hY_pos:=l.Y_pos;have h0:0<=eps:=by positivity
 have h4:0<=C_crude:=c9 h0 (vf _ _)
 have o:∀ s t:js l M0,(∀ i:Fin l.k,∀ h:Fin l.J_aux,s.active i h.castSucc=t.active i h.castSucc)->starRingEnd ℂ (q4t l G Q lam t s)=q4t l G Q lam s t:=qar l G Q lam _ fun Δ a b ha hb=>by{
have h8:=q0v ha;have h9:=q0v hb
exact qme l.b l.Y_pos (by exact_mod_cast h8.2.1.le) (by exact_mod_cast h8.2.2.le)
 (by exact_mod_cast h9.2.1.le) (by exact_mod_cast h9.2.2.le)}
 have h7:(1:ℝ)<=(24:ℝ)^l.k:=gi (by norm_num)
 exact linked_raw_op_norm he (fun Sset Iset=>q23 l M0 (q4t l G Q lam) Sset Iset)
  h0 h4 (vf _ _)
  (fun Sset Iset hI s=>(q5z l M0 _ Sset Iset (qen l G Q lam h1 h6 h3 h2 v Sset Iset hI) s).trans (by
    have hd:0<=69696*(l.L^l.A0)^3*(8*max (M0:ℝ) 1)^l.k*(z⁻¹+l.Y^(-(1/10:ℝ))):=by positivity
    dsimp only[eps,C_hit];nlinarith))
  (fun Sset s=>(q5z l M0 _ Sset ∅ (qch l G Q lam h1 h6 Sset) s).trans ((by
    have hd:0<=1496*(l.L^l.A0)^3:=by positivity
    nlinarith:1496*(l.L^l.A0)^3<=(24:ℝ)^l.k*1496*(l.L^l.A0)^3).trans (vk _ _)))
  (fun Sset Iset hS t=>(q8m l M0 v h5 _ _ o Sset Iset t).trans (by
   have:=q5z l M0 _ Iset Sset
    (qen l G Q lam h1 h6 h3 h2 v Iset Sset hS) t
   have hf:=q5 this (by positivity:(0:ℝ)<=(24:ℝ)^l.k)
   dsimp only[eps,C_hit];linarith))
  (fun Iset t=>(q8m l M0 v h5 _ _ o ∅ Iset t).trans ((q5 (q5z l M0 _ Iset ∅
    (qch l G Q lam h1 h6 Iset) t) (by positivity)).trans
    (by linarith [vk ((24:ℝ)^l.k*1496*(l.L^l.A0)^3) eps])))
private lemma qlz {k:ℕ} (P:PrimePoolData k) (A:Finset (Fin k)) :Function.Injective (fun tup:(i:{j:Fin k // j∈A})->q01 P i.1=>∏ i:{j:Fin k // j∈A},(tup i).1):=by{
intro t1 z heq;dsimp only at heq
funext i0
have h3:vm (t1 i0).1:=P.prime_mem i0.1 (t1 i0).1 (t1 i0).2;have h1:(t1 i0).1 ∣ ∏ i:{j:Fin k // j∈A},(z i).1:=by rw[<-heq];exact vr _ (qe i0)
obtain ⟨l,_,h4⟩:=q17 h3 qa (fun i=>(z i).1) h1;have h5:vm (z l).1:=P.prime_mem l.1 (z l).1 (z l).2;have o:(t1 i0).1=(z l).1:=(zz h3 h5).mp h4
have v:l=i0:=by
 by_contra hne;have h2:i0.1≠l.1:=fun h=>hne (y3 h.symm);exact wr.mp (P.disjoint_pools i0.1 l.1 h2) (t1 i0).2 (o ▸ (z l).2)
subst v;exact y3 o}
private def qa7 (p:ℕ) (ℓ:Fin (p+1)):Fin (p+1):=if h:ℓ.1< p then
  if ℓ.1=0 then ⟨0,by omega⟩ else ⟨p - ℓ.1,by omega⟩
 else ⟨p,Nat.lt_succ_self p⟩
private lemma qmi {p:ℕ} (w:ℤ × ℤ) (l:Fin (p+1))
   (h:q47 p w l):q47 p (w.1,-w.2) (qa7 p l):=by
 unfold q47 at h ⊢;unfold qa7
 by_cases i:l.1< p
 {
rw[v8 i] at h;rw[dc i]
by_cases o:l.1=0
. rw[v8 o];dsimp only;rw[v8 (by omega:0< p)]
  simp only[o,k7,zn] at h ⊢;exact h
. rw[qu o];dsimp only;rw[v8 (by omega:p-l.1< p)]
  rw[di i.le,gy,zero_sub,po];rw[neg_mul_neg];exact h}
 . rw[qu i] at h;rw[ll i];dsimp only;rw[qu (lt_irrefl p)];rw[po,h,neg_zero]
def q7e (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (lam:Fin cfg.k->ℝ) {M0:ℕ} :js cfg M0->js cfg M0->ℂ:=fun s t=>∑ Sset:Finset (Fin cfg.k),∑ Iset:Finset (Fin cfg.k),if Sset.Nonempty\/Iset.Nonempty then q23 cfg M0 (q3f cfg G Q lam) Sset Iset s t
 else 0
private def q2d (cfg:Mod8bDynCfg) (Iset:Finset (Fin cfg.k)) :q1r cfg ≃
    ((i:{j:Fin cfg.k // j∈Iset})->q01 cfg.P i.1) ×
    ((i:{j:Fin cfg.k // j ∉ Iset})->q01 cfg.P i.1):=
 { toFun:=fun p'=>(fun i=>p' i.1,fun i=>p' i.1)
   invFun:=fun pq i=>if h:i∈Iset then pq.1 ⟨i,h⟩ else pq.2 ⟨i,h⟩
   left_inv:=fun p'=>funext fun i=>by dsimp;split_ifs <;> rfl
   right_inv:=fun pq=>yk (funext fun i=>by simp[i.2]) (funext fun i=>by simp[i.2]) }
private def q7y (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (lam:Fin cfg.k->ℝ)
  {M0:ℕ} (s:js cfg M0) (Iset:Finset (Fin cfg.k)) (hI:Iset.Nonempty)
  (pF:(i:{j:Fin cfg.k // j ∉ Iset})->q01 cfg.P i.1):Prop:=
 ∃ a1∈q6d (q4l s.active) cfg.P.pool Iset hI,∃ a2∈q6d (q4l s.active) cfg.P.pool Iset hI,a1≠a2/\q18 ((((a1:ℤ)-(a2:ℤ))*((∏ i:{j:Fin cfg.k // j ∉ Iset},(pF i).1:ℕ):ℤ):ℤ)*q1d (G.a3 Q.2.2) s.w.1)<100*qb (-lam (Iset.max' hI))
private def q4h (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) {M0:ℕ}
  (s:js cfg M0) (Iset:Finset (Fin cfg.k)) (hI:Iset.Nonempty)
  (pF:(i:{j:Fin cfg.k // j ∉ Iset})->q01 cfg.P i.1)
  (rStar:Fin (s.inactive (Iset.max' hI)).1.1)
  (ip:(Fin cfg.k->Fin (cfg.J_aux+1)) × ((i:{j:Fin cfg.k // j∈Iset})->q01 cfg.P i.1)):Prop:=
 let iStar:=Iset.max' hI;let c:=∏ i:Fin cfg.k,∏ h:Fin (cfg.J_aux+1),(s.active i h).1
 ip.2 ⟨iStar,Iset.max'_mem hI⟩=((s.inactive iStar).2 rStar).1/\
 (∀ i:{j:Fin cfg.k // j∈Iset},∃ r:Fin (s.inactive i.1).1.1,((s.inactive i.1).2 r).1=ip.2 i)/\
 ∃ w':q0l cfg,q0m cfg G Q w'.1/\(q04 ((s.inactive iStar).2 rStar).1.1 w'.1).1=((s.inactive iStar).2 rStar).2.1/\q21 s.w.1 w'.1=(((c/(∏ i:Fin cfg.k,(s.active i (ip.1 i)).1):ℕ):ℤ)*(((∏ i:Fin cfg.k,((q2d cfg Iset).symm (ip.2,pF) i).1:ℕ):ℤ) - ((∏ i:Fin cfg.k,(s.active i (ip.1 i)).1:ℕ):ℤ)))
private lemma qbf (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
   (lam:Fin l.k->ℝ) {M0:ℕ} (Sset Iset:Finset (Fin l.k)) (s:js l M0) :
   q3j (jz l.P (ju l))
    (q23 l M0 (q3f l G Q lam) Sset Iset) s<=
   if q0p s/\q0m l G Q s.w.1/\q14 l lam (G.a3 Q.2.2) s then (1/((l.J_aux+1:ℝ)^l.k))*∑ idx:Fin l.k->Fin (l.J_aux+1),∑ w':q0l l,∑ p':q1r l,
       let c:=∏ i:Fin l.k,∏ h:Fin (l.J_aux+1),(s.active i h).1;let b_idx:=∏ i:Fin l.k,(s.active i (idx i)).1;let d_idx:=c/b_idx;let a:=∏ i:Fin l.k,(p' i).1
       (if q0m l G Q w'.1/\q21 s.w.1 w'.1=(d_idx:ℤ)*((a:ℤ)-(b_idx:ℤ)) then (1:ℝ) else 0)*
       ∏ i:Fin l.k,if i∈Iset then (1/l.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=p' i/\((s.inactive i).2 r).2.1=(q04 (p' i).1 w'.1).1).card:ℝ)
        else q00 l.P i (p' i).1
   else 0:=by
 let μ:=jz (J:=l.J_aux) (M0:=M0) l.P (ju l);have he:=q29 (J:=l.J_aux) (M0:=M0) l.P (ju l)
 let Braw (a:js l M0) (w':q0l l) (p':q1r l):ℝ:=
   let d:=∏ i:Fin l.k,∏ h:Fin l.J_aux,(a.active i h.castSucc).1;let b:=∏ i:Fin l.k,(a.active i (v5 l.J_aux)).1;let aP:=∏ i:Fin l.k,(p' i).1
   if q0m l G Q a.w.1/\q0m l G Q w'.1/\q14 l lam (G.a3 Q.2.2) a/\q21 a.w.1 w'.1=(d:ℤ)*((aP:ℤ)-(b:ℤ)) then 1 else 0
 have h1:∀ a b:js l M0,q0p a->q0p b->(∀ i:Fin l.k,∀ h:Fin l.J_aux,a.active i h.castSucc=b.active i h.castSucc)->‖q3f l G Q lam a b‖<=Braw a b.w (fun i=>b.active i (v5 l.J_aux)):=fun a b _ _ _=>by{
unfold q3f q4s Braw;dsimp only;set d:=∏ i:Fin l.k,∏ h:Fin l.J_aux,(a.active i h.castSucc).1;have h0:0< d:=vp fun i _=>vp fun h _=>(l.P.prime_mem i _ (a.active i h.castSucc).2).pos
split_ifs with hc hΔ hok
. have h9:(l.D/(d:ℝ))*jv l.j (∏ i,(b.active i (v5 l.J_aux)).1)*jv l.j (∏ i,(a.active i (v5 l.J_aux)).1)<=1:=ff (ff ((gm (wc.mpr h0)).mpr hc.2.2.2.2.2.1) (q1g _ _) (q2s _ _)) (q1g _ _) (q2s _ _);simp only[wh,vn,ve,vb,wi (nb l.D_pos (wc.mpr h0)),vz (q1g _ _)];exact h9
. exfalso;exact hok ⟨hc.1,hc.2.1,hc.2.2.1,by rw[<-hΔ,lw hc.2.2.2.2.2.2.2]⟩
. rw[zk,gr];positivity
. rw[zk,gr]
. rw[gr];positivity
. exact gr.le}
 unfold q23;rw[qk9];refine (qb0 l M0 _ s).trans ?_;have h2:(0:ℝ)<(((l.J_aux+1).factorial:ℝ)^l.k):=n8 (wc.mpr (dj _)) _
 have h7:q3j μ (qhb μ (q1h l M0) (q1s l.P (ju l) (q3f l G Q lam) Sset Iset)) s<=(1/(((l.J_aux+1).factorial:ℝ)^l.k))*∑ perm:q19 l,q3j μ (q1s l.P (ju l) (q3f l G Q lam) Sset Iset) (jw perm s):=by{
unfold q3j;dsimp only[μ];simp_rw[qfd]
conv_rhs=>rw[qd];arg 2;ext perm;rw[qd]
rw[qo];refine qc fun t _=>?_;rw[vn,ve,vb,wi (px.mpr h2),w8,<-qd,<-vj];exact q5 (q7 (zh _ _) (he t)) (by positivity)}
 refine h7.trans ?_
 by_cases o:q0p s/\q0m l G Q s.w.1/\q14 l lam (G.a3 Q.2.2) s
 {
rw[v8 o]
let Fidx (idx:Fin l.k->Fin (l.J_aux+1)):ℝ:=∑ w':q0l l,∑ p':q1r l,
  let c:=∏ i:Fin l.k,∏ h:Fin (l.J_aux+1),(s.active i h).1;let b_idx:=∏ i:Fin l.k,(s.active i (idx i)).1;let d_idx:=c/b_idx;let a:=∏ i:Fin l.k,(p' i).1
  (if q0m l G Q w'.1/\q21 s.w.1 w'.1=(d_idx:ℤ)*((a:ℤ)-(b_idx:ℤ)) then (1:ℝ) else 0)*
  ∏ i:Fin l.k,if i∈Iset then (1/l.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=p' i/\((s.inactive i).2 r).2.1=(q04 (p' i).1 w'.1).1).card:ℝ)
   else q00 l.P i (p' i).1
have v:∀ perm:q19 l,q3j μ (q1s l.P (ju l) (q3f l G Q lam) Sset Iset) (jw perm s)<=Fidx (fun i=>perm i (v5 l.J_aux)):=fun perm=>by{
dsimp only[Fidx]
have hb:=q60 l M0 (q3f l G Q lam) Braw
 (fun _ _ _=>by dsimp only[Braw];split_ifs <;> positivity) h1 Sset Iset (jw perm s)
rw[v8 ((q6f perm s).mpr o.1)] at hb;refine hb.trans_eq ?_
have h6:(∏ i:Fin l.k,∏ h:Fin l.J_aux,((jw perm s).active i h.castSucc).1)=(∏ i:Fin l.k,∏ h:Fin (l.J_aux+1),(s.active i h).1)/(∏ i:Fin l.k,(s.active i (perm i (v5 l.J_aux))).1):=by{
have ha:(∏ i:Fin l.k,∏ h:Fin (l.J_aux+1),(s.active i h).1)=(∏ i:Fin l.k,∏ h:Fin l.J_aux,((jw perm s).active i h.castSucc).1)*(∏ i:Fin l.k,(s.active i (perm i (v5 l.J_aux))).1):=by
 have hd:∀ i:Fin l.k,(∏ h:Fin (l.J_aux+1),(s.active i h).1)=(∏ h:Fin l.J_aux,(s.active i (perm i h.castSucc)).1)*(s.active i (perm i (v5 l.J_aux))).1:=fun i=>by
  rw[<-ue (perm i) (fun h=>(s.active i h).1),kx]
 simp_rw[hd,zi];rfl
have h4:0< ∏ i:Fin l.k,(s.active i (perm i (v5 l.J_aux))).1:=vp fun i _=>(l.P.prime_mem i _ (s.active i _).2).pos;rw[ha,ii _ h4]}
have h3:q14 l lam (G.a3 Q.2.2) (jw perm s):=(qbl lam (G.a3 Q.2.2) perm s).mpr o.2.2;refine q6 rfl fun w' _=>q6 rfl fun p' _=>?_;dsimp only[Braw];have z:(q0m l G Q (jw perm s).w.1/\q0m l G Q w'.1/\q14 l lam (G.a3 Q.2.2) (jw perm s)/\q21 (jw perm s).w.1 w'.1=((∏ i:Fin l.k,∏ h:Fin l.J_aux,((jw perm s).active i h.castSucc).1:ℕ):ℤ)*(((∏ i:Fin l.k,(p' i).1:ℕ):ℤ)-((∏ i:Fin l.k,((jw perm s).active i (v5 l.J_aux)).1:ℕ):ℤ)))<->(q0m l G Q w'.1/\q21 s.w.1 w'.1=(((∏ i:Fin l.k,∏ h:Fin (l.J_aux+1),(s.active i h).1)/(∏ i:Fin l.k,(s.active i (perm i (v5 l.J_aux))).1):ℕ):ℤ)*(((∏ i:Fin l.k,(p' i).1:ℕ):ℤ)-((∏ i:Fin l.k,(s.active i (perm i (v5 l.J_aux))).1:ℕ):ℤ))):=(by rw[h6];exact ⟨fun h=>⟨h.2.1,h.2.2.2⟩,fun h=>⟨o.2.1,h.1,h3,h.2⟩⟩);rw[if_congr z rfl rfl];rfl}
refine (q5 (qc fun perm _=>v perm) (by positivity)).trans_eq ?_
exact qlt l Fidx}
 {
rw[qu o]
have hz:∀ perm:q19 l,q3j μ (q1s l.P (ju l) (q3f l G Q lam) Sset Iset) (jw perm s)=0:=fun perm=>by
 unfold q3j;refine qx fun t _=>?_;unfold q1s q3f q4s;dsimp only
 by_cases h5:q0p (jw perm s)/\q0p t/\∀ i:Fin l.k,∀ h:Fin l.J_aux,(jw perm s).active i h.castSucc=t.active i h.castSucc
 . rw[v8 h5];have h8:¬ (q0m l G Q (jw perm s).w.1/\q0m l G Q t.w.1/\q14 l lam (G.a3 Q.2.2) (jw perm s)/\q14 l lam (G.a3 Q.2.2) t/\(∀ i:Fin l.k,(jw perm s).active i (v5 l.J_aux)≠t.active i (v5 l.J_aux))/\l.D<=((∏ i:Fin l.k,∏ h:Fin l.J_aux,((jw perm s).active i h.castSucc).1:ℕ):ℝ)/\((∏ i:Fin l.k,∏ h:Fin l.J_aux,((jw perm s).active i h.castSucc).1:ℕ):ℝ)<2*l.D/\((∏ i:Fin l.k,∏ h:Fin l.J_aux,((jw perm s).active i h.castSucc).1:ℕ):ℤ) ∣ q21 (jw perm s).w.1 t.w.1):=fun h=>o ⟨(q6f perm s).mp h5.1,h.1,(qbl lam _ perm s).mp h.2.2.1⟩;rw[qu h8,zn,gr,zn]
 . rw[qu h5,gr,zn]
simp_rw[hz,cp,zk];exact zo}
private lemma qci (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
   (lam:Fin l.k->ℝ) {M0:ℕ} (Sset:Finset (Fin l.k)) (s:js l M0) :
   q3j (jz l.P (ju l))
    (q23 l M0 (q3f l G Q lam) Sset ∅) s<=17:=by
 refine (qbf l G Q lam Sset ∅ s).trans ?_
 by_cases v:q0p s/\q0m l G Q s.w.1/\q14 l lam (G.a3 Q.2.2) s
 {
rw[v8 v];simp only[Finset.notMem_empty,↓reduceIte]
have h2:Int.gcd s.w.1.1 s.w.1.2=1:=(q4.mp s.w.2).2;have o:0< jy (G.a3 Q.2.2) s.w.1:=(by linarith [(q31 v.2.1).1])
have z:∀ idx:Fin l.k->Fin (l.J_aux+1),(∑ w':q0l l,∑ p':q1r l,
      let c:=∏ i:Fin l.k,∏ h:Fin (l.J_aux+1),(s.active i h).1;let h0:=∏ i:Fin l.k,(s.active i (idx i)).1;let h3:=c/h0;let a:=∏ i:Fin l.k,(p' i).1
      (if q0m l G Q w'.1/\q21 s.w.1 w'.1=(h3:ℤ)*((a:ℤ)-(h0:ℤ)) then (1:ℝ) else 0)*
      ∏ i:Fin l.k,q00 l.P i (p' i).1)<=17:=fun idx=>by
 rw[qo]
 have h1:∀ p':q1r l,(∑ w':q0l l,if q0m l G Q w'.1/\q21 s.w.1 w'.1=(((∏ i:Fin l.k,∏ h:Fin (l.J_aux+1),(s.active i h).1)/(∏ i:Fin l.k,(s.active i (idx i)).1):ℕ):ℤ)*(((∏ i:Fin l.k,(p' i).1:ℕ):ℤ)-((∏ i:Fin l.k,(s.active i (idx i)).1:ℕ):ℤ)) then (1:ℝ) else 0)<=17:=fun p'=>by{
rw[<-wb,qz,w4,wh];set j1:ℤ:=(((∏ i:Fin l.k,∏ h:Fin (l.J_aux+1),(s.active i h).1)/(∏ i:Fin l.k,(s.active i (idx i)).1):ℕ):ℤ)*(((∏ i:Fin l.k,(p' i).1:ℕ):ℤ)-((∏ i:Fin l.k,(s.active i (idx i)).1:ℕ):ℤ))
have h4:(qa.filter fun w':q0l l=>q0m l G Q w'.1/\q21 s.w.1 w'.1=j1).card<=((ju l).filter fun w':ℤ × ℤ=>q21 s.w.1 w'=j1/\(1/16:ℝ)<=jy (G.a3 Q.2.2) w'/jy (G.a3 Q.2.2) s.w.1/\jy (G.a3 Q.2.2) w'/jy (G.a3 Q.2.2) s.w.1<=16).card:=by{
refine zy (fun w':q0l l=>w'.1) (fun w' hw'=>?_) (fun _ _ _ _ h=>y3 h)
rcases (q4.mp hw').2 with ⟨hchi_w,hdet⟩
have h5:=G.cell_bounds Q
exact q4.mpr ⟨w'.2,hdet,
 (gs (by norm_num:(0:ℝ)<16) o).mpr (by nlinarith [v.2.1.2.1,hchi_w.1,h5.1]),
 (vy o).mpr (by nlinarith [v.2.1.1,hchi_w.2.1,h5.1])⟩}
exact_mod_cast h4.trans (q7i l (G.a3 Q.2.2) s.w.1 h2 o.ne' j1)}
 calc _ = ∑ p':q1r l,(∑ w':q0l l,if q0m l G Q w'.1/\q21 s.w.1 w'.1=(((∏ i:Fin l.k,∏ h:Fin (l.J_aux+1),(s.active i h).1)/(∏ i:Fin l.k,(s.active i (idx i)).1):ℕ):ℤ)*(((∏ i:Fin l.k,(p' i).1:ℕ):ℤ)-((∏ i:Fin l.k,(s.active i (idx i)).1:ℕ):ℤ)) then (1:ℝ) else 0)*∏ i:Fin l.k,q00 l.P i (p' i).1:=q6 rfl fun p' _=>(vj _ _ _).symm
  _ <=∑ p':q1r l,17*∏ i:Fin l.k,q00 l.P i (p' i).1:=qc fun p' _=>q7 (h1 p') (zt fun _ _=>(q1e _ _ _).le)
  _ = 17*∏ i:Fin l.k,∑ q:q01 l.P i,q00 l.P i q.1:=by rw[<-qd,<-dl (fun i (q:q01 l.P i)=>q00 l.P i q.1)]
  _ <=17*1:=q5 ((q1q qa _ _ (fun i _=>qw fun q _=>(q1e _ _ _).le) fun i _=>by
        rw[bv (l.P.pool i) (fun p=>q00 l.P i p)];exact q86 l.P i).trans_eq mb) (by norm_num)
  _ = 17:=wh _
have h6:((l.J_aux+1:ℝ)^l.k)≠0:=by positivity
calc _ <=(1/((l.J_aux+1:ℝ)^l.k))*∑ _idx:Fin l.k->Fin (l.J_aux+1),(17:ℝ):=
      q5 (qc fun idx _=>z idx) (by positivity)
 _ = 17:=by{
rw[qz,wj,x8,wn,wn,w4];push_cast;field_simp [h6]}}
 . rw[qu v];norm_num
private lemma qjg (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) {M0:ℕ}
  (h1:∀ i:Fin l.k,(1/8:ℝ)<=l.P.V i)
  (Iset:Finset (Fin l.k)) (s:js l M0) (v:q0m l G Q s.w.1)
  (pF:(i:{j:Fin l.k // j ∉ Iset})->q01 l.P i.1) :
  let c:=∏ i:Fin l.k,∏ h:Fin (l.J_aux+1),(s.active i h).1
  (∑ idx:Fin l.k->Fin (l.J_aux+1),∑ pI:(i:{j:Fin l.k // j∈Iset})->q01 l.P i.1,∑ w':q0l l,
        let b_idx:=∏ i:Fin l.k,(s.active i (idx i)).1;let d_idx:=c/b_idx;let a:=∏ i:Fin l.k,((q2d l Iset).symm (pI,pF) i).1
        (if q0m l G Q w'.1/\q21 s.w.1 w'.1=(d_idx:ℤ)*((a:ℤ)-(b_idx:ℤ)) then (1:ℝ) else 0)*
        ∏ i:{j:Fin l.k // j∈Iset},(1/l.P.V i.1)*((qa.filter fun r:Fin (s.inactive i.1).1.1=>((s.inactive i.1).2 r).1=pI i/\((s.inactive i.1).2 r).2.1=(q04 (pI i).1 w'.1).1).card:ℝ))<=
  ((l.J_aux+1:ℝ)^l.k)*(17*(8*max (M0:ℝ) 1)^l.k):=by
 dsimp only;set c:=∏ i:Fin l.k,∏ h:Fin (l.J_aux+1),(s.active i h).1;have h0:Int.gcd s.w.1.1 s.w.1.2=1:=(q4.mp s.w.2).2;have o:0< jy (G.a3 Q.2.2) s.w.1:=by linarith [(q31 v).1]
 have z:∀ idx:Fin l.k->Fin (l.J_aux+1),(∑ pI:(i:{j:Fin l.k // j∈Iset})->q01 l.P i.1,∑ w':q0l l,
        let b_idx:=∏ i:Fin l.k,(s.active i (idx i)).1;let d_idx:=c/b_idx;let a:=∏ i:Fin l.k,((q2d l Iset).symm (pI,pF) i).1
        (if q0m l G Q w'.1/\q21 s.w.1 w'.1=(d_idx:ℤ)*((a:ℤ)-(b_idx:ℤ)) then (1:ℝ) else 0)*
        ∏ i:{j:Fin l.k // j∈Iset},(1/l.P.V i.1)*((qa.filter fun r:Fin (s.inactive i.1).1.1=>((s.inactive i.1).2 r).1=pI i/\((s.inactive i.1).2 r).2.1=(q04 (pI i).1 w'.1).1).card:ℝ))<=
   17*(8*max (M0:ℝ) 1)^l.k:=fun idx=>by
  calc _ <=∑ pI:(i:{j:Fin l.k // j∈Iset})->q01 l.P i.1,17*∏ i:{j:Fin l.k // j∈Iset},(1/l.P.V i.1)*((qa.filter fun r:Fin (s.inactive i.1).1.1=>((s.inactive i.1).2 r).1=pI i).card:ℝ):=by{
refine qc fun pI _=>?_
have h3:∀ w':q0l l,(∏ i:{j:Fin l.k // j∈Iset},(1/l.P.V i.1)*((qa.filter fun r:Fin (s.inactive i.1).1.1=>((s.inactive i.1).2 r).1=pI i/\((s.inactive i.1).2 r).2.1=(q04 (pI i).1 w'.1).1).card:ℝ))<=∏ i:{j:Fin l.k // j∈Iset},(1/l.P.V i.1)*((qa.filter fun r:Fin (s.inactive i.1).1.1=>((s.inactive i.1).2 r).1=pI i).card:ℝ):=fun w'=>
 q1q qa _ _ (fun i _=>by have:=l.P.V_pos i.1;positivity) fun i _=>
  q5 (kn.mpr (wk fun r hr=>q4.mpr ⟨qe _,(q4.mp hr).2.1⟩))
      (by have:=l.P.V_pos i.1;positivity)
calc _ <=(∑ w':q0l l,if q0m l G Q w'.1/\q21 s.w.1 w'.1=(((c/(∏ i:Fin l.k,(s.active i (idx i)).1):ℕ):ℤ)*(((∏ i:Fin l.k,((q2d l Iset).symm (pI,pF) i).1:ℕ):ℤ)-((∏ i:Fin l.k,(s.active i (idx i)).1:ℕ):ℤ))) then (1:ℝ) else 0)*∏ i:{j:Fin l.k // j∈Iset},(1/l.P.V i.1)*((qa.filter fun r:Fin (s.inactive i.1).1.1=>((s.inactive i.1).2 r).1=pI i).card:ℝ):=by{
rw[vj];exact qc fun w' _=>
 q5 (h3 w') (by split_ifs <;> positivity)}
 _ <=_:=q7 (by
      rw[<-wb,qz,w4,wh];set j1:ℤ:=((c/(∏ i:Fin l.k,(s.active i (idx i)).1):ℕ):ℤ)*(((∏ i:Fin l.k,((q2d l Iset).symm (pI,pF) i).1:ℕ):ℤ)-((∏ i:Fin l.k,(s.active i (idx i)).1:ℕ):ℤ))
      have h2:(qa.filter fun w':q0l l=>q0m l G Q w'.1/\q21 s.w.1 w'.1=j1).card<=((ju l).filter fun w':ℤ × ℤ=>q21 s.w.1 w'=j1/\(1/16:ℝ)<=jy (G.a3 Q.2.2) w'/jy (G.a3 Q.2.2) s.w.1/\jy (G.a3 Q.2.2) w'/jy (G.a3 Q.2.2) s.w.1<=16).card:=by{
refine zy (fun w'=>w'.1) (fun w' hw'=>?_) (fun _ _ _ _ h=>y3 h)
rcases (q4.mp hw').2 with ⟨hchi_w,hdet⟩
have h4:=G.cell_bounds Q
exact q4.mpr ⟨w'.2,hdet,
 (gs (by norm_num:(0:ℝ)<16) o).mpr (by nlinarith [v.2.1,hchi_w.1,h4.1]),
 (vy o).mpr (by nlinarith [v.1,hchi_w.2.1,h4.1])⟩}
      exact_mod_cast h2.trans (q7i l (G.a3 Q.2.2) s.w.1 h0 o.ne' j1))
      (zt fun i _=>by have:=l.P.V_pos i.1;positivity)}
   _ = 17*∏ i:{j:Fin l.k // j∈Iset},(1/l.P.V i.1)*((s.inactive i.1).1.1:ℝ):=by{
rw[<-qd,<-dl (fun (i:{j:Fin l.k // j∈Iset}) (q:q01 l.P i.1)=>(1/l.P.V i.1)*((qa.filter fun r:Fin (s.inactive i.1).1.1=>((s.inactive i.1).2 r).1=q).card:ℝ))];congr 1;refine vx rfl fun i _=>?_;rw[<-qd,<-f9]
have h5:=md (qa:Finset (Fin (s.inactive i.1).1.1))
 (qa:Finset (q01 l.P i.1)) (fun r=>((s.inactive i.1).2 r).1)
simpa using qt (fun n:ℕ=>(1/l.P.V i.1)*(n:ℝ)) h5}
   _ <=17*(8*max (M0:ℝ) 1)^l.k:=by{
refine q5 ?_ (by norm_num)
calc _ <=∏ _i:{j:Fin l.k // j∈Iset},(8*max (M0:ℝ) 1):=
      q1q qa _ _ (fun i _=>by have:=l.P.V_pos i.1;positivity) fun i _=>by{
have h8:((s.inactive i.1).1.1:ℝ)<=(M0:ℝ):=(by exact_mod_cast xp.mp (s.inactive i.1).1.2);rw[one_div_mul_eq_div,vy (l.P.V_pos i.1)];nlinarith [h1 i.1,vk (M0:ℝ) 1,vf (M0:ℝ) 1]}
 _ = (8*max (M0:ℝ) 1)^Iset.card:=by rw[zr,wj,lu]
 _ <=(8*max (M0:ℝ) 1)^l.k:=gg (by linarith [vf (M0:ℝ) 1])
       ((p4 Iset).trans_eq (wn l.k))}
 refine (qc fun idx _=>z idx).trans_eq ?_;rw[qz,wj,x8,wn,wn,w4];push_cast;rfl
private lemma qin (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin l.k->ℝ) {M0:ℕ}
  (hf:∀ (i:Fin l.k) (p:q01 l.P i),qb (lam i)<=(p.1:ℝ))
  (Iset:Finset (Fin l.k)) (hI:Iset.Nonempty) (s:js l M0)
  (hs:q0p s) (hb:q0m l G Q s.w.1)
  (pF:(i:{j:Fin l.k // j ∉ Iset})->q01 l.P i.1)
  (ja:¬ q7y l G Q lam s Iset hI pF)
  (h8:Fin (s.inactive (Iset.max' hI)).1.1)
  (v3 va:(Fin l.k->Fin (l.J_aux+1)) × ((i:{j:Fin l.k // j∈Iset})->q01 l.P i.1))
  (h1:q4h l G Q s Iset hI pF h8 v3)
  (h2:q4h l G Q s Iset hI pF h8 va):v3=va:=by
 rcases v3 with ⟨idx1,pI1⟩;rcases va with ⟨idx2,pI2⟩
 let v:=Iset.max' hI;have h0:v∈Iset:=Iset.max'_mem hI;dsimp only[q4h] at h1 h2
 rcases h1 with ⟨hp1_star,hin1,w1,hchi1,hℓ1,hdet1⟩
 rcases h2 with ⟨hp2_star,hin2,w2,hchi2,hℓ2,hdet2⟩
 set c:=∏ i:Fin l.k,∏ h:Fin (l.J_aux+1),(s.active i h).1;set Tf:ℕ:=∏ i:{j:Fin l.k // j ∉ Iset},(pF i).1;have ht:0< Tf:=vp fun i _=>(l.P.prime_mem i.1 _ (pF i).2).pos;have ji:Int.gcd s.w.1.1 s.w.1.2=1:=(q4.mp s.w.2).2;let wHat:=q32 s.w.1;have h6:q21 s.w.1 wHat=1:=q53 ji;let ρ:=q1d (G.a3 Q.2.2) s.w.1;have h5:0< jy (G.a3 Q.2.2) s.w.1:=by linarith [(q31 hb).1]
 set o:=((s.inactive v).2 h8).1;set h4:=((s.inactive v).2 h8).2;have h3:vm o.1:=l.P.prime_mem v o.1 o.2;have hm:¬ (o.1 ∣ c):=q84 hs v h8
 have hd:∀ (idx:Fin l.k->Fin (l.J_aux+1))
   (pI:(i:{j:Fin l.k // j∈Iset})->q01 l.P i.1) (w':q0l l),
   pI ⟨v,h0⟩=o->q0m l G Q w'.1->
   (q04 o.1 w'.1).1=h4.1->
   q21 s.w.1 w'.1=(((c/(∏ i:Fin l.k,(s.active i (idx i)).1):ℕ):ℤ)*(((∏ i:Fin l.k,((q2d l Iset).symm (pI,pF) i).1:ℕ):ℤ)-((∏ i:Fin l.k,(s.active i (idx i)).1:ℕ):ℤ)))->
   let z:=c/(∏ i:Fin l.k,(s.active i (idx i)).1);let Z:=∏ i:{j:Fin l.k // j∈Iset.erase v},(pI ⟨i.1,yy i.2⟩).1
   z*Z∈q6d (q4l s.active) l.P.pool Iset hI/\
   q47 o.1
    ((((c:ℤ)-(o.1:ℤ)*((z*Z*Tf:ℕ):ℤ))*(-wHat.1)+q21 w'.1 wHat*s.w.1.1,((c:ℤ)-(o.1:ℤ)*((z*Z*Tf:ℕ):ℤ))*wHat.2+q21 w'.1 wHat*(-s.w.1.2)))
    (qa7 o.1 h4)/\
   ((1/16:ℝ)<=(q21 w'.1 wHat:ℝ)+((c:ℝ)-(o.1:ℝ)*((z*Z*Tf:ℕ):ℝ))*(-ρ)/\(q21 w'.1 wHat:ℝ)+((c:ℝ)-(o.1:ℝ)*((z*Z*Tf:ℕ):ℝ))*(-ρ)<=16):=
  fun idx pI w' hpstar hchi_w hℓw hdetw=>by{
dsimp only;set ho:=∏ i:Fin l.k,(s.active i (idx i)).1;set z:=c/ho;set Z:=∏ i:{j:Fin l.k // j∈Iset.erase v},(pI ⟨i.1,yy i.2⟩).1;have w0:z*ho=c:=ig (mg _ _ fun i _=>vr _ (qe (idx i)))
have ha:(∏ i:Fin l.k,((q2d l Iset).symm (pI,pF) i).1)=o.1*Z*Tf:=by{
rw[(fs (s:=(qa:Finset (Fin l.k))) (p:=fun i=>i∈Iset) (f:=fun i=>((q2d l Iset).symm (pI,pF) i).1)).symm]
have h9:(∏ i∈qa.filter (fun i=>i∈Iset),((q2d l Iset).symm (pI,pF) i).1)=o.1*Z:=by
 rw[ol,Finset.univ_inter,<-dw Iset _ h0];have wt:((q2d l Iset).symm (pI,pF) v).1=o.1:=(by simp[q2d,h0,hpstar]);rw[wt];congr 1;rw[<-rv (Iset.erase v)];exact vx rfl fun i _=>by simp[q2d,yy i.2]
have hq:(∏ i∈qa.filter (fun i=>i ∉ Iset),((q2d l Iset).symm (pI,pF) i).1)=Tf:=by{
dsimp only[Tf];rw[<-rv (qa.filter (fun i=>i ∉ Iset))]
refine p7 (fun i _=>⟨i.1,(q4.mp i.2).2⟩) (fun _ _=>qe _)
 (fun _ _ _ _ h=>y3 (qt (fun x:{j:Fin l.k // j ∉ Iset}=>x.1) h))
 (fun i _=>⟨⟨i.1,q4.mpr ⟨qe _,i.2⟩⟩,qe _,rfl⟩)
 (fun i _=>by simp[q2d,(q4.mp i.2).2])}
rw[h9,hq]}
have h7:q21 s.w.1 w'.1=(o.1:ℤ)*((z*Z*Tf:ℕ):ℤ)-(c:ℤ):=by rw[hdetw,ha];push_cast;rw[u7,<-w0];push_cast;ring
have j1:z*Z∈q6d (q4l s.active) l.P.pool Iset hI:=by
 unfold q6d;rw[vl];exact ⟨(z,fun i=>(pI ⟨i.1,yy i.2⟩).1),v9.mpr ⟨vl.mpr ⟨idx,qe _,rfl⟩,bc.mpr fun i=>(pI ⟨i.1,yy i.2⟩).2⟩,rfl⟩
have hz:w'.1.1=q21 s.w.1 w'.1*wHat.1+q21 w'.1 wHat*s.w.1.1:=(by unfold q21 at h6 ⊢;linear_combination -w'.1.1*h6);have j0:w'.1.2=q21 s.w.1 w'.1*wHat.2+q21 w'.1 wHat*s.w.1.2:=(by unfold q21 at h6 ⊢;linear_combination -w'.1.2*h6)
have hl:(w'.1.1,-w'.1.2)=(((c:ℤ)-(o.1:ℤ)*((z*Z*Tf:ℕ):ℤ))*(-wHat.1)+q21 w'.1 wHat*s.w.1.1,((c:ℤ)-(o.1:ℤ)*((z*Z*Tf:ℕ):ℤ))*wHat.2+q21 w'.1 wHat*(-s.w.1.2)):=by
 ext <;> dsimp only
 . rw[hz,h7];ring
 . rw[j0,h7];ring
have ug:q47 o.1 (w'.1.1,-w'.1.2) (qa7 o.1 h4):=qmi w'.1 h4 ((q4a h3 (q6v (q4.mp w'.2).2 h3) h4).mpr (y7 hℓw.symm))
have vu:(1/16:ℝ)<=(q21 w'.1 wHat:ℝ)+((c:ℝ)-(o.1:ℝ)*((z*Z*Tf:ℕ):ℝ))*(-ρ)/\(q21 w'.1 wHat:ℝ)+((c:ℝ)-(o.1:ℝ)*((z*Z*Tf:ℕ):ℝ))*(-ρ)<=16:=by{
have jb:(q21 w'.1 wHat:ℝ)+((c:ℝ)-(o.1:ℝ)*((z*Z*Tf:ℕ):ℝ))*(-ρ)=jy (G.a3 Q.2.2) w'.1/jy (G.a3 Q.2.2) s.w.1:=by
 have h9:jy (G.a3 Q.2.2) w'.1=(q21 s.w.1 w'.1:ℝ)*jy (G.a3 Q.2.2) wHat+
   (q21 w'.1 wHat:ℝ)*jy (G.a3 Q.2.2) s.w.1:=by unfold jy;rw[hz,j0];push_cast;ring
 rw[h9,h7];push_cast;unfold ρ q1d;field_simp [h5.ne'];ring
rw[jb];have h9:=G.cell_bounds Q
exact ⟨(gs (by norm_num:(0:ℝ)<16) h5).mpr (by nlinarith [hb.2.1,hchi_w.1,h9.1]),
 (vy h5).mpr (by nlinarith [hb.1,hchi_w.2.1,h9.1])⟩}
exact ⟨j1,hl ▸ ug,vu⟩}
 obtain ⟨vc,vs,uv⟩:=hd idx1 pI1 w1 hp1_star hchi1 hℓ1 hdet1;obtain ⟨vi,vt,v1⟩:=hd idx2 pI2 w2 hp2_star hchi2 hℓ2 hdet2;set d1:=c/(∏ i:Fin l.k,(s.active i (idx1 i)).1);set d2:=c/(∏ i:Fin l.k,(s.active i (idx2 i)).1);set Z1:=∏ i:{j:Fin l.k // j∈Iset.erase v},(pI1 ⟨i.1,yy i.2⟩).1;set Z2:=∏ i:{j:Fin l.k // j∈Iset.erase v},(pI2 ⟨i.1,yy i.2⟩).1;have he:q21 (s.w.1.1,-s.w.1.2) (-wHat.1,wHat.2)=1:=by unfold q21 at h6 ⊢;linarith
 have u2:((d1*Z1*Tf:ℕ):ℤ)=((d2*Z2*Tf:ℕ):ℤ):=qf8 h3 hm he (qa7 o.1 h4)
   (hf v o) vs vt uv v1 (fun hne=>by
    have up:d1*Z1≠d2*Z2:=fun h=>hne (by rw[h])
    have k0:¬ q18 (((((d1*Z1:ℕ):ℤ)-((d2*Z2:ℕ):ℤ))*(Tf:ℤ):ℤ)*ρ) < 100*qb (-lam v):=fun hlt=>ja ⟨d1*Z1,vc,d2*Z2,vi,up,hlt⟩
    have vw:((((d1*Z1*Tf:ℕ):ℤ)-((d2*Z2*Tf:ℕ):ℤ):ℤ):ℝ)*(-ρ)=
      -(((((d1*Z1:ℕ):ℤ)-((d2*Z2:ℕ):ℤ))*(Tf:ℤ):ℤ)*ρ):=by push_cast;ring
    rw[vw,qh8];exact rd.mp k0)
 have ha:d1*Z1=d2*Z2:=mul_right_cancel₀ ht.ne' (Int.ofNat.inj u2)
 have u1:∀ (pI:(i:{j:Fin l.k // j∈Iset})->q01 l.P i.1),(∀ i:{j:Fin l.k // j∈Iset},∃ r:Fin (s.inactive i.1).1.1,((s.inactive i.1).2 r).1=pI i)->qy c (∏ i:{j:Fin l.k // j∈Iset.erase v},(pI ⟨i.1,yy i.2⟩).1):=fun pI hin=>n7 fun i _=>by
   obtain ⟨r,hr⟩:=hin ⟨i.1,yy i.2⟩;have hp:vm (pI ⟨i.1,yy i.2⟩).1:=l.P.prime_mem i.1 _ (pI _).2;exact (hp.coprime_iff_not_dvd.mpr (by rw[<-hr];exact q84 hs i.1 r)).symm
 have hv:d1 ∣ c:=k4 (mg _ _ fun i _=>vr _ (qe (idx1 i)));have hw:d2 ∣ c:=k4 (mg _ _ fun i _=>vr _ (qe (idx2 i)))
 have hy:d1=d2:=by{
have h9:bl c (d1*Z1)=d1:=by rw[uw,(u1 pI1 hin1).symm.gcd_mul_right_cancel,uw,Nat.gcd_eq_right hv]
have hq:bl c (d2*Z2)=d2:=by rw[uw,(u1 pI2 hin2).symm.gcd_mul_right_cancel,uw,Nat.gcd_eq_right hw]
rw[<-h9,<-hq,ha]}
 have hg:0< d1:=dy (g6 (vp fun i _=>vp fun h _=>(l.P.prime_mem i _ (s.active i h).2).pos) (mg _ _ fun i _=>vr _ (qe (idx1 i))))
  (vp fun i _=>(l.P.prime_mem i _ (s.active i _).2).pos)
 have uf:(∏ i:Fin l.k,(s.active i (idx1 i)).1)=∏ i:Fin l.k,(s.active i (idx2 i)).1:=by
  have h9:d1*(∏ i:Fin l.k,(s.active i (idx1 i)).1)=c:=ig (mg _ _ fun i _=>vr _ (qe (idx1 i)));have hq:d2*(∏ i:Fin l.k,(s.active i (idx2 i)).1)=c:=ig (mg _ _ fun i _=>vr _ (qe (idx2 i)));exact d6 hg.ne' (h9.trans (hy ▸ hq.symm))
 have j2:idx1=idx2:=funext fun i=>by
  have hu:=congrFun (q8a l.P uf) i;exact ((List.nodup_ofFn).mp (List.nodup_append.mp (hs.1 i)).1) (qt Subtype.val hu)
 have u3:Z1=Z2:=d6 hg.ne' (ha.trans (by rw[hy]))
 have k1:pI1=pI2:=funext fun i=>by{
by_cases hi:i.1=v
. have heq:i=⟨v,h0⟩:=y3 hi;rw[heq,hp1_star,hp2_star]
. exact congrFun (qlz l.P (Iset.erase v) u3) ⟨i.1,gq.mpr ⟨hi,i.2⟩⟩}
 exact yk j2 k1
private lemma qjz (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
   {M0:ℕ} (hj:∀ i:Fin l.k,(1/8:ℝ)<=l.P.V i)
   (Iset:Finset (Fin l.k)) (hI:Iset.Nonempty) (s:js l M0)
   (hs:q0p s) (h5:q0m l G Q s.w.1)
   (pF:(i:{j:Fin l.k // j ∉ Iset})->q01 l.P i.1)
   (hb:Fin l.k->Fin (l.J_aux+1))
   (pI:(i:{j:Fin l.k // j∈Iset})->q01 l.P i.1) :
   let c:=∏ i:Fin l.k,∏ h:Fin (l.J_aux+1),(s.active i h).1;let b_idx:=∏ i:Fin l.k,(s.active i (hb i)).1;let d_idx:=c/b_idx;let a:=∏ i:Fin l.k,((q2d l Iset).symm (pI,pF) i).1
   (∑ w':q0l l,(if q0m l G Q w'.1/\q21 s.w.1 w'.1=(d_idx:ℤ)*((a:ℤ)-(b_idx:ℤ)) then (1:ℝ) else 0)*∏ i:{j:Fin l.k // j∈Iset},(1/l.P.V i.1)*((qa.filter fun r:Fin (s.inactive i.1).1.1=>((s.inactive i.1).2 r).1=pI i/\((s.inactive i.1).2 r).2.1=(q04 (pI i).1 w'.1).1).card:ℝ))<=
   ∑ rStar:Fin (s.inactive (Iset.max' hI)).1.1,if q4h l G Q s Iset hI pF rStar (hb,pI) then 17*(8:ℝ)^l.k else 0:=by
 dsimp only;let v:=Iset.max' hI;have h7:v∈Iset:=Iset.max'_mem hI;set c:=∏ i:Fin l.k,∏ h:Fin (l.J_aux+1),(s.active i h).1;have he:Int.gcd s.w.1.1 s.w.1.2=1:=(q4.mp s.w.2).2;have o:0< jy (G.a3 Q.2.2) s.w.1:=by linarith [(q31 h5).1]
 have z:∀ (i:Fin l.k) (p:q01 l.P i),(qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=p).card<=1:=fun i p=>by{
refine ui.mpr fun r1 h1 r2 h2=>?_
exact ((List.nodup_ofFn).mp (List.nodup_append.mp (hs.1 i)).2.1)
 (qt Subtype.val ((q4.mp h1).2.trans (q4.mp h2).2.symm))}
 have h6:(∏ i:{j:Fin l.k // j∈Iset},(1/l.P.V i.1))<=(8:ℝ)^l.k:=by{
calc _ <=∏ _i:{j:Fin l.k // j∈Iset},(8:ℝ):=
      q1q qa _ _ (fun i _=>by have:=l.P.V_pos i.1;positivity) fun i _=>by{
rw[vy (l.P.V_pos i.1)];linarith [hj i.1]}
 _ = (8:ℝ)^Iset.card:=by rw[zr,wj,lu]
 _ <=(8:ℝ)^l.k:=gg (by norm_num) ((p4 Iset).trans_eq (wn l.k))}
 set j1:ℤ:=((c/(∏ i:Fin l.k,(s.active i (hb i)).1):ℕ):ℤ)*(((∏ i:Fin l.k,((q2d l Iset).symm (pI,pF) i).1:ℕ):ℤ)-((∏ i:Fin l.k,(s.active i (hb i)).1:ℕ):ℤ))
 by_cases hi:∃ rStar:Fin (s.inactive v).1.1,q4h l G Q s Iset hI pF rStar (hb,pI)
 {
obtain ⟨r0,ht⟩:=hi
have h8:∀ (i:{j:Fin l.k // j∈Iset}) (w':q0l l),((qa.filter fun r:Fin (s.inactive i.1).1.1=>((s.inactive i.1).2 r).1=pI i/\((s.inactive i.1).2 r).2.1=(q04 (pI i).1 w'.1).1).card:ℝ)<=1:=fun i w'=>by
 exact_mod_cast (wk (s:=qa.filter fun r:Fin (s.inactive i.1).1.1=>((s.inactive i.1).2 r).1=pI i/\((s.inactive i.1).2 r).2.1=(q04 (pI i).1 w'.1).1) (t:=qa.filter fun r:Fin (s.inactive i.1).1.1=>((s.inactive i.1).2 r).1=pI i) fun r hr=>q4.mpr ⟨qe _,(q4.mp hr).2.1⟩).trans (z i.1 (pI i))
have h9:∀ w':q0l l,(∏ i:{j:Fin l.k // j∈Iset},(1/l.P.V i.1)*((qa.filter fun r:Fin (s.inactive i.1).1.1=>((s.inactive i.1).2 r).1=pI i/\((s.inactive i.1).2 r).2.1=(q04 (pI i).1 w'.1).1).card:ℝ))<=(8:ℝ)^l.k:=fun w'=>
 (q1q qa _ _ (fun i _=>by have:=l.P.V_pos i.1;positivity) fun i _=>
   (q5 (h8 i w') (by have:=l.P.V_pos i.1;positivity)).trans_eq (wh _)).trans h6
have hg:(∑ w':q0l l,if q0m l G Q w'.1/\q21 s.w.1 w'.1=j1 then (1:ℝ) else 0)<=17:=by{
rw[<-wb,qz,w4,wh]
have hl:(qa.filter fun w':q0l l=>q0m l G Q w'.1/\q21 s.w.1 w'.1=j1).card<=((ju l).filter fun w':ℤ × ℤ=>q21 s.w.1 w'=j1/\(1/16:ℝ)<=jy (G.a3 Q.2.2) w'/jy (G.a3 Q.2.2) s.w.1/\jy (G.a3 Q.2.2) w'/jy (G.a3 Q.2.2) s.w.1<=16).card:=by{
refine zy (fun w'=>w'.1) (fun w' hw'=>?_) (fun _ _ _ _ h=>y3 h)
rcases (q4.mp hw').2 with ⟨hchi_w,hdet⟩
have ho:=G.cell_bounds Q
exact q4.mpr ⟨w'.2,hdet,
   (gs (by norm_num:(0:ℝ)<16) o).mpr (by nlinarith [h5.2.1,hchi_w.1,ho.1]),
   (vy o).mpr (by nlinarith [h5.1,hchi_w.2.1,ho.1])⟩}
exact_mod_cast hl.trans (q7i l (G.a3 Q.2.2) s.w.1 he o.ne' j1)}
have hd:=gn
 (f:=fun rStar:Fin (s.inactive v).1.1=>if q4h l G Q s Iset hI pF rStar (hb,pI) then 17*(8:ℝ)^l.k else 0)
 (fun _ _=>by split_ifs <;> positivity) (qe r0)
rw[v8 ht] at hd
calc _ <=(∑ w':q0l l,if q0m l G Q w'.1/\q21 s.w.1 w'.1=j1 then (1:ℝ) else 0)*(8:ℝ)^l.k:=by{
rw[vj];exact qc fun w' _=>q5 (h9 w') (by split_ifs <;> positivity)}
 _ <=17*(8:ℝ)^l.k:=q7 hg (by positivity)
 _ <=_:=hd}
 {
have hz:∀ w':q0l l,(if q0m l G Q w'.1/\q21 s.w.1 w'.1=j1 then (1:ℝ) else 0)*(∏ i:{j:Fin l.k // j∈Iset},(1/l.P.V i.1)*((qa.filter fun r:Fin (s.inactive i.1).1.1=>((s.inactive i.1).2 r).1=pI i/\((s.inactive i.1).2 r).2.1=(q04 (pI i).1 w'.1).1).card:ℝ))=0:=fun w'=>by{
by_cases ha:q0m l G Q w'.1/\q21 s.w.1 w'.1=j1
. rw[v8 ha,zf];by_contra hne0
  have h4:∀ i:{j:Fin l.k // j∈Iset},0<(qa.filter fun r:Fin (s.inactive i.1).1.1=>((s.inactive i.1).2 r).1=pI i/\((s.inactive i.1).2 r).2.1=(q04 (pI i).1 w'.1).1).card:=fun i=>by{
by_contra h0
have hq:(qa.filter fun r:Fin (s.inactive i.1).1.1=>
  ((s.inactive i.1).2 r).1=pI i/\((s.inactive i.1).2 r).2.1=(q04 (pI i).1 w'.1).1).card=0:=by omega
exact hne0 (ca (qe i) (by simp[hq]))}
  obtain ⟨rStar,hf⟩:=fz.mp (h4 ⟨v,h7⟩)
  rcases (q4.mp hf).2 with ⟨hp_st,hℓ_st⟩
  apply hi;refine ⟨rStar,hp_st.symm,fun i=>?_,w',ha.1,?_,ha.2⟩
  . obtain ⟨r,hr⟩:=fz.mp (h4 i);exact ⟨r,(q4.mp hr).2.1⟩
  . exact (qt (fun p:q01 l.P v=>(q04 p.1 w'.1).1) hp_st).trans hℓ_st.symm
. rw[qu ha,zn]}
simp_rw[hz,cp];exact qw fun _ _=>by split_ifs <;> positivity}
private lemma qim (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin l.k->ℝ) {M0:ℕ}
  (h4:∀ i:Fin l.k,(1/8:ℝ)<=l.P.V i)
  (v:∀ (i:Fin l.k) (p:q01 l.P i),qb (lam i)<=(p.1:ℝ))
  (Iset:Finset (Fin l.k)) (hI:Iset.Nonempty) (s:js l M0)
  (hs:q0p s) (z:q0m l G Q s.w.1)
  (pF:(i:{j:Fin l.k // j ∉ Iset})->q01 l.P i.1)
  (h1:¬ q7y l G Q lam s Iset hI pF) :
  let c:=∏ i:Fin l.k,∏ h:Fin (l.J_aux+1),(s.active i h).1
  (∑ idx:Fin l.k->Fin (l.J_aux+1),∑ pI:(i:{j:Fin l.k // j∈Iset})->q01 l.P i.1,∑ w':q0l l,
   let b_idx:=∏ i:Fin l.k,(s.active i (idx i)).1;let d_idx:=c/b_idx;let a:=∏ i:Fin l.k,((q2d l Iset).symm (pI,pF) i).1
   (if q0m l G Q w'.1/\q21 s.w.1 w'.1=(d_idx:ℤ)*((a:ℤ)-(b_idx:ℤ)) then (1:ℝ) else 0)*
   ∏ i:{j:Fin l.k // j∈Iset},(1/l.P.V i.1)*((qa.filter fun r:Fin (s.inactive i.1).1.1=>((s.inactive i.1).2 r).1=pI i/\((s.inactive i.1).2 r).2.1=(q04 (pI i).1 w'.1).1).card:ℝ))<=
  17*(8:ℝ)^l.k*(M0:ℝ):=by
 dsimp only;let o:=Iset.max' hI
 have h0:∀ rStar:Fin (s.inactive o).1.1,(∑ ip:(Fin l.k->Fin (l.J_aux+1)) × ((i:{j:Fin l.k // j∈Iset})->q01 l.P i.1),if q4h l G Q s Iset hI pF rStar ip then 17*(8:ℝ)^l.k else 0)<=17*(8:ℝ)^l.k:=fun rStar=>by{
rw[<-wb,qz,w4]
have h5:(qa.filter (q4h l G Q s Iset hI pF rStar)).card<=1:=ui.mpr fun a ha b hb=>qin l G Q lam v Iset hI s hs z pF h1 rStar a b
 (q4.mp ha).2 (q4.mp hb).2
exact (q7 (kn.mpr h5) (by positivity)).trans_eq (by simp)}
 calc _ <=∑ idx:Fin l.k->Fin (l.J_aux+1),∑ pI:(i:{j:Fin l.k // j∈Iset})->q01 l.P i.1,∑ rStar:Fin (s.inactive o).1.1,if q4h l G Q s Iset hI pF rStar (idx,pI) then 17*(8:ℝ)^l.k else 0:=qc fun idx _=>qc fun pI _=>qjz l G Q h4 Iset hI s hs z pF idx pI
  _ = ∑ ip:(Fin l.k->Fin (l.J_aux+1)) × ((i:{j:Fin l.k // j∈Iset})->q01 l.P i.1),∑ rStar:Fin (s.inactive o).1.1,if q4h l G Q s Iset hI pF rStar ip then 17*(8:ℝ)^l.k else 0:=(ur (fun idx pI=>∑ rStar:Fin (s.inactive o).1.1,if q4h l G Q s Iset hI pF rStar (idx,pI) then 17*(8:ℝ)^l.k else 0)).symm
  _ = ∑ rStar:Fin (s.inactive o).1.1,∑ ip:(Fin l.k->Fin (l.J_aux+1)) × ((i:{j:Fin l.k // j∈Iset})->q01 l.P i.1),if q4h l G Q s Iset hI pF rStar ip then 17*(8:ℝ)^l.k else 0:=qo
  _ <=∑ _rStar:Fin (s.inactive o).1.1,(17*(8:ℝ)^l.k):=qc fun rStar _=>h0 rStar
  _ = ((s.inactive o).1.1:ℝ)*(17*(8:ℝ)^l.k):=by rw[qz,wj,wn,w4]
  _ <=(M0:ℝ)*(17*(8:ℝ)^l.k):=q7 (by exact_mod_cast xp.mp (s.inactive o).1.2) (by positivity)
  _ = 17*(8:ℝ)^l.k*(M0:ℝ):=by ring
private lemma qeo (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
   (lam:Fin l.k->ℝ) {M0:ℕ} {lamMin:ℝ}
   (h9:∀ i:Fin l.k,(1/8:ℝ)<=l.P.V i)
   (h3:∀ (i:Fin l.k) (p:q01 l.P i),qb (lam i)<=(p.1:ℝ))
   (h6:∀ i:Fin l.k,lamMin<=lam i)
   (Sset Iset:Finset (Fin l.k)) (hI:Iset.Nonempty) (s:js l M0) :
   q3j (jz l.P (ju l))
     (q23 l M0 (q3f l G Q lam) Sset Iset) s<=
     17*(8:ℝ)^l.k*(M0:ℝ)/((l.J_aux+1:ℝ)^l.k)+17*(8*max (M0:ℝ) 1)^l.k*qb (-lamMin/4):=by
 refine (qbf l G Q lam Sset Iset s).trans ?_
 by_cases h4:q0p s/\q0m l G Q s.w.1/\q14 l lam (G.a3 Q.2.2) s
 {
rw[v8 h4];rcases h4 with ⟨hs,hchi_s,hgood_s⟩;set ha:=Iset.max' hI;set c:=∏ i:Fin l.k,∏ h:Fin (l.J_aux+1),(s.active i h).1;let o:=q2d l Iset
have h1:(∑ idx:Fin l.k->Fin (l.J_aux+1),∑ w':q0l l,∑ p':q1r l,
      let v:=∏ i:Fin l.k,(s.active i (idx i)).1;let h2:=c/v;let a:=∏ i:Fin l.k,(p' i).1
      (if q0m l G Q w'.1/\q21 s.w.1 w'.1=(h2:ℤ)*((a:ℤ)-(v:ℤ)) then (1:ℝ) else 0)*
      ∏ i:Fin l.k,if i∈Iset then (1/l.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=p' i/\((s.inactive i).2 r).2.1=(q04 (p' i).1 w'.1).1).card:ℝ)
        else q00 l.P i (p' i).1)=
    ∑ pF:(i:{j:Fin l.k // j ∉ Iset})->q01 l.P i.1,(∏ i:{j:Fin l.k // j ∉ Iset},q00 l.P i.1 (pF i).1)*(∑ idx:Fin l.k->Fin (l.J_aux+1),∑ pI:(i:{j:Fin l.k // j∈Iset})->q01 l.P i.1,∑ w':q0l l,
          let v:=∏ i:Fin l.k,(s.active i (idx i)).1;let h2:=c/v;let a:=∏ i:Fin l.k,(o.symm (pI,pF) i).1
          (if q0m l G Q w'.1/\q21 s.w.1 w'.1=(h2:ℤ)*((a:ℤ)-(v:ℤ)) then (1:ℝ) else 0)*
          ∏ i:{j:Fin l.k // j∈Iset},(1/l.P.V i.1)*((qa.filter fun r:Fin (s.inactive i.1).1.1=>((s.inactive i.1).2 r).1=pI i/\((s.inactive i.1).2 r).2.1=(q04 (pI i).1 w'.1).1).card:ℝ)):=by
  have h0:∀ (pI:(i:{j:Fin l.k // j∈Iset})->q01 l.P i.1)
      (pF:(i:{j:Fin l.k // j ∉ Iset})->q01 l.P i.1) (w':q0l l),
      (∏ i:Fin l.k,if i∈Iset then (1/l.P.V i)*((qa.filter fun r:Fin (s.inactive i).1.1=>((s.inactive i).2 r).1=o.symm (pI,pF) i/\((s.inactive i).2 r).2.1=(q04 (o.symm (pI,pF) i).1 w'.1).1).card:ℝ) else q00 l.P i (o.symm (pI,pF) i).1)=
      (∏ i:{j:Fin l.k // j ∉ Iset},q00 l.P i.1 (pF i).1)*
      (∏ i:{j:Fin l.k // j∈Iset},(1/l.P.V i.1)*((qa.filter fun r:Fin (s.inactive i.1).1.1=>((s.inactive i.1).2 r).1=pI i/\((s.inactive i.1).2 r).2.1=(q04 (pI i).1 w'.1).1).card:ℝ)):=fun pI pF w'=>by
    rw[<-fs (s:=(qa:Finset (Fin l.k))) (p:=fun i=>i∈Iset),wy];congr 1
    {
rw[<-rv]
refine p7 (fun i _=>⟨i.1,(q4.mp i.2).2⟩) (fun _ _=>qe _)
  (fun _ _ _ _ h=>y3 (qt (fun x:{j:Fin l.k // j ∉ Iset}=>x.1) h))
  (fun i _=>⟨⟨i.1,q4.mpr ⟨qe _,i.2⟩⟩,qe _,rfl⟩)
  (fun i _=>by have hi:=(q4.mp i.2).2;simp[o,q2d,hi])}
    {
rw[<-rv]
refine p7 (fun i _=>⟨i.1,(q4.mp i.2).2⟩) (fun _ _=>qe _)
  (fun _ _ _ _ h=>y3 (qt (fun x:{j:Fin l.k // j∈Iset}=>x.1) h))
  (fun i _=>⟨⟨i.1,q4.mpr ⟨qe _,i.2⟩⟩,qe _,rfl⟩)
  (fun i _=>by
    have hi:i.1∈Iset:=(q4.mp i.2).2;dsimp only;rw[v8 hi];have hj:o.symm (pI,pF) i.1=pI ⟨i.1,hi⟩:=(by simp only[o,q2d,Equiv.coe_fn_symm_mk,dc hi])
    rw[hj])}
  calc _ = ∑ idx:Fin l.k->Fin (l.J_aux+1),∑ pF:(i:{j:Fin l.k // j ∉ Iset})->q01 l.P i.1,(∏ i:{j:Fin l.k // j ∉ Iset},q00 l.P i.1 (pF i).1)*(∑ pI:(i:{j:Fin l.k // j∈Iset})->q01 l.P i.1,∑ w':q0l l,(if q0m l G Q w'.1/\q21 s.w.1 w'.1=(((c/(∏ i:Fin l.k,(s.active i (idx i)).1):ℕ):ℤ)*(((∏ i:Fin l.k,(o.symm (pI,pF) i).1:ℕ):ℤ) - ((∏ i:Fin l.k,(s.active i (idx i)).1:ℕ):ℤ))) then (1:ℝ) else 0)*∏ i:{j:Fin l.k // j∈Iset},(1/l.P.V i.1)*((qa.filter fun r:Fin (s.inactive i.1).1.1=>((s.inactive i.1).2 r).1=pI i/\((s.inactive i.1).2 r).2.1=(q04 (pI i).1 w'.1).1).card:ℝ)):=by{
refine q6 rfl fun idx _=>?_;rw[qo,<-sl o.symm,oh];refine q6 rfl fun pF _=>?_;rw[qd];refine q6 rfl fun pI _=>?_;rw[qd];refine q6 rfl fun w' _=>?_;rw[h0 pI pF w'];ring}
    _ = _:=by rw[qo];refine q6 rfl fun pF _=>(qd _ _ _).symm
rw[h1]
have h7:(∑ pF:(i:{j:Fin l.k // j ∉ Iset})->q01 l.P i.1,∏ i:{j:Fin l.k // j ∉ Iset},q00 l.P i.1 (pF i).1)<=1:=by{
rw[<-dl (fun (i:{j:Fin l.k // j ∉ Iset}) (q:q01 l.P i.1)=>q00 l.P i.1 q.1)]
exact (q1q qa _ _ (fun i _=>qw fun q _=>(q1e _ _ _).le)
  fun i _=>by rw[bv (l.P.pool i.1) (fun p=>q00 l.P i.1 p)];exact q86 l.P i.1).trans_eq
  mb}
have z:(∑ pF:(i:{j:Fin l.k // j ∉ Iset})->q01 l.P i.1,if q7y l G Q lam s Iset hI pF then ∏ i:{j:Fin l.k // j ∉ Iset},q00 l.P i.1 (pF i).1 else 0)<=qb (-lamMin/4):=by{
have hb:(∑ pF:(i:{j:Fin l.k // j ∉ Iset})->q01 l.P i.1,if q7y l G Q lam s Iset hI pF then ∏ i:{j:Fin l.k // j ∉ Iset},q00 l.P i.1 (pF i).1 else 0)<=q2u (q4l s.active) l.P.pool (fun i p=>(1:ℝ)/((p:ℝ)*l.P.V i)) lam Iset hI
      (q1d (G.a3 Q.2.2) s.w.1):=by
  unfold q2u
  have hf:(∑ q∈Fintype.piFinset (fun i:{j:Fin l.k // j ∉ Iset}=>l.P.pool i.1),if (∃ a∈q6d (q4l s.active) l.P.pool Iset hI,∃ b∈q6d (q4l s.active) l.P.pool Iset hI,a≠b/\q18 ((((a:ℤ)-(b:ℤ))*((∏ i:{j:Fin l.k // j ∉ Iset},q i:ℕ):ℤ):ℤ)*q1d (G.a3 Q.2.2) s.w.1) < 100*qb (-lam ha)) then ∏ i:{j:Fin l.k // j ∉ Iset},(1:ℝ)/((q i:ℝ)*l.P.V i.1) else 0)=∑ pF:(i:{j:Fin l.k // j ∉ Iset})->q01 l.P i.1,if q7y l G Q lam s Iset hI pF then ∏ i:{j:Fin l.k // j ∉ Iset},(1:ℝ)/(((pF i).1:ℝ)*l.P.V i.1) else 0:=by{
symm
refine cu (fun pF _=>fun i=>(pF i).1)
  (fun pF _=>bc.mpr fun i=>(pF i).2)
  (fun p1 _ p2 _ h=>funext fun i=>y3 (congrFun h i))
  (fun q hq=>⟨fun i=>⟨q i,bc.mp hq i⟩,qe _,rfl⟩)
  (fun pF _=>by unfold q7y;split_ifs <;> rfl)}
  rw[hf];refine qc fun pF _=>?_
  split_ifs
  . refine q1q qa _ _ (fun i _=>(q1e _ _ _).le) fun i _=>?_;unfold q00;have hV:=l.P.V_pos i.1;have hl:(0:ℝ)<((pF i).1:ℝ):=wc.mpr (l.P.prime_mem i.1 _ (pF i).2).pos;exact gh (by positivity) (by nlinarith)
  . exact zo
exact hb.trans ((hgood_s.2 Iset hI).trans (w9.mpr (by linarith [h6 ha])))}
have hd:((l.J_aux+1:ℝ)^l.k)≠0:=by positivity
calc (1/((l.J_aux+1:ℝ)^l.k))*∑ pF:(i:{j:Fin l.k // j ∉ Iset})->q01 l.P i.1,(∏ i:{j:Fin l.k // j ∉ Iset},q00 l.P i.1 (pF i).1)*_
    <= (1/((l.J_aux+1:ℝ)^l.k))*∑ pF:(i:{j:Fin l.k // j ∉ Iset})->q01 l.P i.1,((∏ i:{j:Fin l.k // j ∉ Iset},q00 l.P i.1 (pF i).1)*(17*(8:ℝ)^l.k*(M0:ℝ))+(if q7y l G Q lam s Iset hI pF then ∏ i:{j:Fin l.k // j ∉ Iset},q00 l.P i.1 (pF i).1 else 0)*(((l.J_aux+1:ℝ)^l.k)*(17*(8*max (M0:ℝ) 1)^l.k))):=by{
refine q5 (qc fun pF _=>?_) (by positivity)
have h5:0<=∏ i:{j:Fin l.k // j ∉ Iset},q00 l.P i.1 (pF i).1:=zt fun _ _=>(q1e _ _ _).le
by_cases he:q7y l G Q lam s Iset hI pF
. rw[v8 he];exact (q5 (qjg l G Q h9 Iset s hchi_s pF) h5).trans (le_add_of_nonneg_left (by positivity))
. rw[qu he,zn,dk];exact q5 (qim l G Q lam h9 h3 Iset hI s hs hchi_s pF he) h5}
  _ = (∑ pF:(i:{j:Fin l.k // j ∉ Iset})->q01 l.P i.1,∏ i:{j:Fin l.k // j ∉ Iset},q00 l.P i.1 (pF i).1)*(17*(8:ℝ)^l.k*(M0:ℝ)/((l.J_aux+1:ℝ)^l.k))+(∑ pF:(i:{j:Fin l.k // j ∉ Iset})->q01 l.P i.1,if q7y l G Q lam s Iset hI pF then ∏ i:{j:Fin l.k // j ∉ Iset},q00 l.P i.1 (pF i).1 else 0)*(17*(8*max (M0:ℝ) 1)^l.k):=by{
rw[zc,<-vj,<-vj,sb];exact congrArg₂ (·+·) (by ring) (by field_simp [hd])}
  _ <=1*(17*(8:ℝ)^l.k*(M0:ℝ)/((l.J_aux+1:ℝ)^l.k))+qb (-lamMin/4)*(17*(8*max (M0:ℝ) 1)^l.k):=by{
exact zb (q7 h7 (by positivity)) (q7 z (by positivity))}
  _ = _:=by ring}
 . rw[qu h4];positivity
lemma qk0 (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin l.k->ℝ) {M0:ℕ} {lamMin:ℝ}
  (h0:∀ i:Fin l.k,(1/8:ℝ)<=l.P.V i) (h3:∀ i:Fin l.k,l.P.V i<=3)
  (o:∀ (i:Fin l.k) (p:q01 l.P i),qb (lam i)<=(p.1:ℝ))
  (z:∀ i:Fin l.k,lamMin<=lam i) :
  let eps:ℝ:=(24:ℝ)^l.k*(17*(8:ℝ)^l.k*(M0:ℝ)/((l.J_aux+1:ℝ)^l.k)+17*(8*max (M0:ℝ) 1)^l.k*qb (-lamMin/4));let C_raw:ℝ:=max ((24:ℝ)^l.k*17) eps
  q0x (jz l.P (ju l)) (q7e l G Q lam (M0:=M0))
   (((2:ℝ)^(2*l.k))*vq (C_raw*eps)):=by
 intro eps C_raw;let μ:=jz (J:=l.J_aux) (M0:=M0) l.P (ju l);have h6:=q29 (J:=l.J_aux) (M0:=M0) l.P (ju l);have h1:0<=eps:=by positivity
 have h2:0<=C_raw:=c9 h1 (vf _ _);have h4:(1:ℝ)<=(24:ℝ)^l.k:=gi (by norm_num)
 have v:∀ s t:js l M0,(∀ i:Fin l.k,∀ h:Fin l.J_aux,s.active i h.castSucc=t.active i h.castSucc)->starRingEnd ℂ (q3f l G Q lam t s)=q3f l G Q lam s t:=qar l G Q lam _ fun Δ a b _ _=>by{
have h5:(-Δ=(b:ℤ)-(a:ℤ))<->(Δ=(a:ℤ)-(b:ℤ)):=by omega
by_cases hΔ:Δ=(a:ℤ)-(b:ℤ) <;> simp[h5,hΔ]}
 exact linked_raw_op_norm h6 (fun Sset Iset=>q23 l M0 (q3f l G Q lam) Sset Iset)
  h1 h2 (vf _ _)
  (fun Sset Iset hI s=>(qeo l G Q lam h0 o z Sset Iset hI s).trans (by
   have h7:0<=17*(8:ℝ)^l.k*(M0:ℝ)/((l.J_aux+1:ℝ)^l.k)+
    17*(8*max (M0:ℝ) 1)^l.k*qb (-lamMin/4):=by positivity
   dsimp only[eps];nlinarith))
  (fun Sset s=>(qci l G Q lam Sset s).trans ((by nlinarith:(17:ℝ)<=(24:ℝ)^l.k*17).trans (vk _ _)))
  (fun Sset Iset hS t=>(q8m l M0 h0 h3 _ _ v Sset Iset t).trans (by
   have:=q5 (qeo l G Q lam h0 o z Iset Sset hS t) (by positivity:(0:ℝ)<=(24:ℝ)^l.k)
   dsimp only[eps];linarith))
  (fun Iset t=>(q8m l M0 h0 h3 _ _ v ∅ Iset t).trans
   ((q5 (qci l G Q lam Iset t) (by positivity)).trans (vk _ _)))
private lemma q8z {ι α E:Type*} [TopologicalSpace α] [AddCommMonoid E]
  [TopologicalSpace E] [ContinuousAdd E] (s:Finset ι) (f:ι->α->E)
  (o:∀ i∈s,Continuous (f i)):Continuous (fun x=>∑ i∈s,f i x):=by
 induction s using z5 with
 | empty=>simpa using (continuous_const:Continuous fun _ : α=>(0:E))
 | @insert a U ha ih=>
  have v:=o a (vo a U);have z:=ih fun i hi=>o i (qv hi)
  have l:(fun x=>∑ i∈insert a U,f i x)=fun x=>f a x+∑ i∈U,f i x:=
   funext fun x=>yv ha
  rw[l];exact v.add z
private lemma q40 {ι E:Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  (s:Finset ι) (A:Set ℝ) (f:ι->ℝ->E)
  (o:∀ i∈s,ga (f i) A) :
  ga (fun φ=>∑ i∈s,f i φ) A:=by
 induction s using z5 with
 | empty=>simp
 | @insert a U ha ih=>
  have v:=o a (vo a U);have z:=ih fun i hi=>o i (qv hi)
  have l:(fun φ=>∑ i∈insert a U,f i φ)=fun φ=>f a φ+∑ i∈U,f i φ:=
   funext fun φ=>yv ha
  rw[l];exact v.add z
private lemma q3a {ι E:Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [CompleteSpace E] (s:Finset ι) (A:Set ℝ) (f:ι->ℝ->E)
  (l:∀ i∈s,ga (f i) A) :
  (∫ φ in A,∑ i∈s,f i φ)=∑ i∈s,∫ φ in A,f i φ:=by
 induction s using z5 with
 | empty=>simp
 | @insert a U ha ih=>
  have o:=l a (vo a U);have v:ga (fun φ=>∑ i∈U,f i φ) A:=q40 U A f fun i hi=>l i (qv hi);simp_rw[yv ha];rw[f8 o v,ih fun i hi=>l i (qv hi)]
private lemma qnu {ι:Type*} [Fintype ι] (b:ι->ℤ) (ha:Function.Injective b)
  (h:ℝ->ℂ) (hh:ga h (go (0:ℝ) 1))
  (he:ga (fun φ=>‖h φ‖^2) (go (0:ℝ) 1)) :
  (∑ q:ι,‖∫ φ in go (0:ℝ) 1,eC (-φ*(b q:ℝ))*h φ‖^2)<=∫ φ in go (0:ℝ) 1,‖h φ‖^2:=by
 let c:ι->ℂ:=fun q=>∫ φ in go (0:ℝ) 1,eC (-φ*(b q:ℝ))*h φ;let S_tr:ℝ->ℂ:=fun φ=>∑ q:ι,c q*eC (φ*(b q:ℝ))
 have v:∀ x:ℝ,starRingEnd ℂ (eC x)=eC (-x):=fun x=>by
  unfold eC;rw[<-av];congr 1;simp only[dd,map_ofNat,Complex.conj_ofReal,Complex.conj_I,a5];ring
 have h7:∀ x y:ℝ,eC x*eC y=eC (x+y):=fun x y=>by
  unfold eC;rw[<-kb];congr 1;push_cast;ring
 have h6:Continuous S_tr:=q8z _ _ fun q _=>
  continuous_const.mul (by unfold eC;fun_prop)
 have h4:ga (fun φ=>‖S_tr φ‖^2) (go (0:ℝ) 1):=(h6.norm.pow 2).integrableOn_Icc.mono_set Set.Ico_subset_Icc_self
 have i:∀ q:ι,ga (fun φ=>eC (-φ*(b q:ℝ))*h φ) (go (0:ℝ) 1):=fun q=>by{
refine hh.bdd_mul (c:=(1:ℝ)) (Continuous.aestronglyMeasurable (by unfold eC;fun_prop)) (qn fun φ=>?_)
have h3:‖eC (-φ*(b q:ℝ))‖=1:=by
  unfold eC;rw[show (2:ℂ)*↑v4*Complex.I*↑(-φ*↑(b q))=↑(2*v4*(-φ*↑(b q)))*Complex.I by push_cast;ring]
  exact pt _
rw[h3]}
 have o:(fun φ=>(h φ*starRingEnd ℂ (S_tr φ)).re)=fun φ=>∑ q:ι,(starRingEnd ℂ (c q)*(eC (-φ*(b q:ℝ))*h φ)).re:=funext fun φ=>by
  dsimp only[S_tr];rw[map_sum,qd,a6];refine q6 rfl fun q _=>qt Complex.re ?_;rw[dd,v];ring
 have l:ga (fun φ=>(h φ*starRingEnd ℂ (S_tr φ)).re) (go (0:ℝ) 1):=by rw[o];exact q40 _ _ _ fun q _=>((i q).const_mul (starRingEnd ℂ (c q))).re
 have h1:(∫ φ in go (0:ℝ) 1,(h φ*starRingEnd ℂ (S_tr φ)).re)=∑ q:ι,‖c q‖^2:=by
  rw[o,q3a qa (go (0:ℝ) 1) (fun q φ=>(starRingEnd ℂ (c q)*(eC (-φ*(b q:ℝ))*h φ)).re) (fun q _=>((i q).const_mul (starRingEnd ℂ (c q))).re)];refine q6 rfl fun q _=>?_;change (∫ φ in go (0:ℝ) 1,Complex.reCLM (starRingEnd ℂ (c q)*(eC (-φ*(b q:ℝ))*h φ)))=‖c q‖^2;rw[Complex.reCLM.integral_comp_comm ((i q).const_mul _)];change (∫ φ in go (0:ℝ) 1,starRingEnd ℂ (c q)*(eC (-φ*(b q:ℝ))*h φ)).re=‖c q‖^2;rw[wf,Complex.conj_mul',<-dr,fv]
 have h5:(∫ φ in go (0:ℝ) 1,‖S_tr φ‖^2)=∑ q:ι,‖c q‖^2:=by{
have heq:(fun φ=>‖S_tr φ‖^2)=fun φ=>∑ q1:ι,∑ q2:ι,(c q1*starRingEnd ℂ (c q2)*eC (φ*((b q1-b q2:ℤ):ℝ))).re:=funext fun φ=>by{
have h3:‖S_tr φ‖^2=(S_tr φ*starRingEnd ℂ (S_tr φ)).re:=(by rw[Complex.mul_conj',<-dr,fv]);rw[h3];dsimp only[S_tr];rw[map_sum,vj,a6];refine q6 rfl fun q1 _=>?_;rw[qd,a6];refine q6 rfl fun q2 _=>qt Complex.re ?_;rw[dd,v]
calc c q1*eC (φ*(b q1:ℝ))*(starRingEnd ℂ (c q2)*eC (-(φ*(b q2:ℝ))))
  = c q1*starRingEnd ℂ (c q2)*(eC (φ*(b q1:ℝ))*eC (-(φ*(b q2:ℝ)))):=by ring
 _ = _:=by rw[h7];congr 2;push_cast;ring}
rw[heq,q3a _ _ _ fun q1 _=>q40 _ _ _ fun q2 _=>
  ((Continuous.integrableOn_Icc (by unfold eC;fun_prop)).mono_set Set.Ico_subset_Icc_self)]
refine q6 rfl fun q1 _=>?_
rw[q3a _ _ _ fun q2 _=>
  ((Continuous.integrableOn_Icc (by unfold eC;fun_prop)).mono_set Set.Ico_subset_Icc_self)]
rw[yo q1]
. have h0:=q7m 0;rw[v8 rfl] at h0
  have z:ga (fun φ=>c q1*starRingEnd ℂ (c q1)*eC (φ*((b q1-b q1:ℤ):ℝ))) (go (0:ℝ) 1):=
   (Continuous.integrableOn_Icc (by unfold eC;fun_prop)).mono_set Set.Ico_subset_Icc_self
  change (∫ φ in go (0:ℝ) 1,Complex.reCLM (c q1*starRingEnd ℂ (c q1)*eC (φ*((b q1-b q1:ℤ):ℝ))))=‖c q1‖^2;rw[Complex.reCLM.integral_comp_comm z];change (∫ φ in go (0:ℝ) 1,c q1*starRingEnd ℂ (c q1)*eC (φ*((b q1-b q1:ℤ):ℝ))).re=‖c q1‖^2;rw[wf,ks,h0,wh,Complex.mul_conj',<-dr,fv]
. intro q2 _ hl
  have z:ga (fun φ=>c q1*starRingEnd ℂ (c q2)*eC (φ*((b q1-b q2:ℤ):ℝ))) (go (0:ℝ) 1):=
   (Continuous.integrableOn_Icc (by unfold eC;fun_prop)).mono_set Set.Ico_subset_Icc_self
  change (∫ φ in go (0:ℝ) 1,Complex.reCLM (c q1*starRingEnd ℂ (c q2)*eC (φ*((b q1-b q2:ℤ):ℝ))))=0;rw[Complex.reCLM.integral_comp_comm z];change (∫ φ in go (0:ℝ) 1,c q1*starRingEnd ℂ (c q2)*eC (φ*((b q1-b q2:ℤ):ℝ))).re=0;rw[wf,q7m (b q1-b q2),qu (sd.mpr (fun h'=>hl (ha h').symm)),zk,Complex.zero_re]
. intro h';exact cy (qe _) h'}
 have h2:(fun φ=>‖h φ - S_tr φ‖^2)=fun φ=>(‖h φ‖^2-2*(h φ*starRingEnd ℂ (S_tr φ)).re)+‖S_tr φ‖^2:=funext fun φ=>by{
have h3:‖h φ - S_tr φ‖^2=((h φ - S_tr φ)*starRingEnd ℂ (h φ - S_tr φ)).re:=by rw[Complex.mul_conj',<-dr,fv]
have hg:‖h φ‖^2=(h φ*starRingEnd ℂ (h φ)).re:=by rw[Complex.mul_conj',<-dr,fv]
have hi:‖S_tr φ‖^2=(S_tr φ*starRingEnd ℂ (S_tr φ)).re:=by rw[Complex.mul_conj',<-dr,fv]
have hj:(S_tr φ*starRingEnd ℂ (h φ)).re=(h φ*starRingEnd ℂ (S_tr φ)).re:=by
  rw[<-Complex.conj_re (S_tr φ*starRingEnd ℂ (h φ)),dd,RingHomCompTriple.comp_apply,RingHom.id_apply];congr 1;ring
rw[h3,hg,hi,map_sub,o0,u7,u7];simp only[Complex.sub_re,hj];ring}
 have hf:0<=∫ φ in go (0:ℝ) 1,‖h φ - S_tr φ‖^2:=p9 fun _=>z4 _;rw[h2] at hf;have hb:(∫ φ in go (0:ℝ) 1,(‖h φ‖^2-2*(h φ*starRingEnd ℂ (S_tr φ)).re)+‖S_tr φ‖^2)=(∫ φ in go (0:ℝ) 1,‖h φ‖^2-2*(h φ*starRingEnd ℂ (S_tr φ)).re)+(∫ φ in go (0:ℝ) 1,‖S_tr φ‖^2):=f8 (he.sub (l.const_mul 2)) h4;have hd:(∫ φ in go (0:ℝ) 1,‖h φ‖^2-2*(h φ*starRingEnd ℂ (S_tr φ)).re)=(∫ φ in go (0:ℝ) 1,‖h φ‖^2)-(∫ φ in go (0:ℝ) 1,2*(h φ*starRingEnd ℂ (S_tr φ)).re):=on he (l.const_mul 2);have h9:(∫ φ in go (0:ℝ) 1,2*(h φ*starRingEnd ℂ (S_tr φ)).re)=2*(∫ φ in go (0:ℝ) 1,(h φ*starRingEnd ℂ (S_tr φ)).re):=wf (2:ℝ) (fun φ=>(h φ*starRingEnd ℂ (S_tr φ)).re);rw[hb,hd,h9,h1,h5] at hf;linarith
private lemma qmj {v:Type*} [Fintype v] (b:v->ℤ) (z:Function.Injective b)
   (a:v->ℂ) :
   (∫ φ in go (0:ℝ) 1,‖∑ q:v,eC (φ*(b q:ℝ))*a q‖^2)=∑ q:v,‖a q‖^2:=by
 have l:∀ x:ℝ,starRingEnd ℂ (eC x)=eC (-x):=fun x=>by
   unfold eC;rw[<-av];congr 1;simp only[dd,map_ofNat,Complex.conj_ofReal,Complex.conj_I,a5];ring
 have o:∀ x y:ℝ,eC x*eC y=eC (x+y):=fun x y=>by
   unfold eC;rw[<-kb];congr 1;push_cast;ring
 have heq:(fun φ:ℝ=>‖∑ q:v,eC (φ*(b q:ℝ))*a q‖^2)=fun φ=>∑ q1:v,∑ q2:v,(a q1*starRingEnd ℂ (a q2)*eC (φ*((b q1-b q2:ℤ):ℝ))).re:=funext fun φ=>by{
have h1:‖∑ q:v,eC (φ*(b q:ℝ))*a q‖^2=((∑ q:v,eC (φ*(b q:ℝ))*a q)*starRingEnd ℂ (∑ q:v,eC (φ*(b q:ℝ))*a q)).re:=(by rw[Complex.mul_conj',<-dr,fv]);rw[h1,map_sum,vj,a6];refine q6 rfl fun q1 _=>?_;rw[qd,a6];refine q6 rfl fun q2 _=>qt Complex.re ?_;rw[dd,l]
calc eC (φ*(b q1:ℝ))*a q1*(eC (-(φ*(b q2:ℝ)))*starRingEnd ℂ (a q2))
  = a q1*starRingEnd ℂ (a q2)*(eC (φ*(b q1:ℝ))*eC (-(φ*(b q2:ℝ)))):=by ring
 _ = _:=by rw[o];congr 2;push_cast;ring}
 rw[heq,q3a _ _ _ fun q1 _=>q40 _ _ _ fun q2 _=>
   ((Continuous.integrableOn_Icc (by unfold eC;fun_prop)).mono_set Set.Ico_subset_Icc_self)]
 refine q6 rfl fun q1 _=>?_
 rw[q3a _ _ _ fun q2 _=>
   ((Continuous.integrableOn_Icc (by unfold eC;fun_prop)).mono_set Set.Ico_subset_Icc_self)]
 rw[yo q1]
 {
have h0:=q7m 0;rw[v8 rfl] at h0
have i:ga (fun φ=>a q1*starRingEnd ℂ (a q1)*eC (φ*((b q1-b q1:ℤ):ℝ))) (go (0:ℝ) 1):=
 (Continuous.integrableOn_Icc (by unfold eC;fun_prop)).mono_set Set.Ico_subset_Icc_self
change (∫ φ in go (0:ℝ) 1,Complex.reCLM (a q1*starRingEnd ℂ (a q1)*eC (φ*((b q1-b q1:ℤ):ℝ))))=‖a q1‖^2;rw[Complex.reCLM.integral_comp_comm i];change (∫ φ in go (0:ℝ) 1,a q1*starRingEnd ℂ (a q1)*eC (φ*((b q1-b q1:ℤ):ℝ))).re=‖a q1‖^2;rw[wf,ks,h0,wh,Complex.mul_conj',<-dr,fv]}
 {
intro q2 _ h2
have i:ga (fun φ=>a q1*starRingEnd ℂ (a q2)*eC (φ*((b q1-b q2:ℤ):ℝ))) (go (0:ℝ) 1):=
 (Continuous.integrableOn_Icc (by unfold eC;fun_prop)).mono_set Set.Ico_subset_Icc_self
change (∫ φ in go (0:ℝ) 1,Complex.reCLM (a q1*starRingEnd ℂ (a q2)*eC (φ*((b q1-b q2:ℤ):ℝ))))=0;rw[Complex.reCLM.integral_comp_comm i];change (∫ φ in go (0:ℝ) 1,a q1*starRingEnd ℂ (a q2)*eC (φ*((b q1-b q2:ℤ):ℝ))).re=0;rw[wf,q7m (b q1-b q2),qu (sd.mpr (fun h'=>h2 (z h').symm)),zk,Complex.zero_re]}
 . intro h';exact cy (qe _) h'
def q7w (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (lam:Fin cfg.k->ℝ) {M0:ℕ} :js cfg M0->js cfg M0->ℂ:=q23 cfg M0 (q05 cfg G Q lam) ∅ ∅
private abbrev q5b (cfg:Mod8bDynCfg):=(i:Fin cfg.k)->Fin cfg.J_aux->q01 cfg.P i
private abbrev q4e (cfg:Mod8bDynCfg) (M0:ℕ):=(i:Fin cfg.k)->q0s cfg.P M0 i
private abbrev q67 (cfg:Mod8bDynCfg):=(i:Fin cfg.k)->Fin cfg.J_aux->ℕ
private abbrev qof (cfg:Mod8bDynCfg) (M0:ℕ):=q5b cfg × q4e cfg M0 × q67 cfg
private def q4w (cfg:Mod8bDynCfg) (M0:ℕ) (s:js cfg M0):qof cfg M0:=(fun i h=>s.active i h.castSucc,s.inactive,fun i h=>(q04 (s.active i h.castSucc).1 s.w.1).1)
private def q1a (cfg:Mod8bDynCfg) {M0:ℕ} (pre:q5b cfg) (inact:q4e cfg M0):ℝ:=(∏ i:Fin cfg.k,∏ h:Fin cfg.J_aux,q00 cfg.P i (pre i h).1)*(∏ i:Fin cfg.k,(1/((inact i).1.1.factorial:ℝ))*∏ l:Fin (inact i).1.1,q00 cfg.P i ((inact i).2 l).1.1)
private def q28 (cfg:Mod8bDynCfg) {M0:ℕ} (pre:q5b cfg) (inact:q4e cfg M0)
  (w:q0l cfg) (q:q1r cfg):js cfg M0:=
 ⟨w,fun i=>Fin.snoc (pre i) (q i),inact⟩
private def q2n (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (lam:Fin cfg.k->ℝ) {M0:ℕ}
  (pre:q5b cfg) (inact:q4e cfg M0) (ℓ_pre:q67 cfg)
  (s:js cfg M0):Prop:=
 let d:=∏ i:Fin cfg.k,∏ h:Fin cfg.J_aux,(pre i h).1
 q4w cfg M0 s=(pre,inact,ℓ_pre)/\q0p s/\q0m cfg G Q s.w.1/\
 q14 cfg lam (G.a3 Q.2.2) s/\cfg.D<=(d:ℝ)/\(d:ℝ)<2*cfg.D
private def q2v (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) {M0:ℕ}
  (pre:q5b cfg) (inact:q4e cfg M0) (ℓ_pre:q67 cfg)
  (w:q0l cfg):Prop:=
 let d:=∏ i:Fin cfg.k,∏ h:Fin cfg.J_aux,(pre i h).1
 q0m cfg G Q w.1/\
 (∀ i h,(q04 (pre i h).1 w.1).1=ℓ_pre i h)/\
 q4q {d} ⌊cfg.Y^(1/5:ℝ)⌋₊ (cfg.Y^(-(7/10:ℝ))) (q1d (G.a3 Q.2.2) w.1)/\
 (∃ q:q1r cfg,q0p (q28 cfg pre inact w q))
private def q35 (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) {M0:ℕ}
  (pre:q5b cfg) (inact:q4e cfg M0) (ℓ_pre:q67 cfg)
  (φ:ℝ) (w w':q0l cfg):ℂ:=
 let d:=∏ i:Fin cfg.k,∏ h:Fin cfg.J_aux,(pre i h).1
 if q2v cfg G Q pre inact ℓ_pre w/\q2v cfg G Q pre inact ℓ_pre w' then ((1/cfg.Y:ℝ):ℂ)*(cfg.b.ψ (((q21 w.1 w'.1/(d:ℤ):ℤ):ℝ)/cfg.Y):ℂ)*eC (-φ*((q21 w.1 w'.1/(d:ℤ):ℤ):ℝ))
 else 0
private def q20 (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (lam:Fin cfg.k->ℝ) {M0:ℕ}
  (pre:q5b cfg) (inact:q4e cfg M0) (ℓ_pre:q67 cfg)
  (s t:js cfg M0):ℂ:=
 let d:=∏ i:Fin cfg.k,∏ h:Fin cfg.J_aux,(pre i h).1
 if q2n cfg G Q lam pre inact ℓ_pre s/\q2n cfg G Q lam pre inact ℓ_pre t/\((d:ℕ):ℤ) ∣ q21 s.w.1 t.w.1 then ((1/q1a cfg pre inact:ℝ):ℂ)*((cfg.D/(d:ℝ):ℝ):ℂ)*(jv cfg.j (∏ i:Fin cfg.k,(t.active i (v5 cfg.J_aux)).1):ℂ)*(jv cfg.j (∏ i:Fin cfg.k,(s.active i (v5 cfg.J_aux)).1):ℂ)*q2k cfg.b cfg.A0 cfg.L cfg.Y (q21 s.w.1 t.w.1/(d:ℤ))
   (∏ i:Fin cfg.k,(t.active i (v5 cfg.J_aux)).1:ℤ)
   (∏ i:Fin cfg.k,(s.active i (v5 cfg.J_aux)).1:ℤ)
 else 0
private def q2j (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (lam:Fin cfg.k->ℝ) {M0:ℕ}
  (pre:q5b cfg) (inact:q4e cfg M0) (ℓ_pre:q67 cfg)
  (s t:js cfg M0):ℂ:=
 if ∃ i:Fin cfg.k,s.active i (v5 cfg.J_aux)=t.active i (v5 cfg.J_aux) then q20 cfg G Q lam pre inact ℓ_pre s t
 else 0
private lemma q94 (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) {M0:ℕ}
  (o:q5b l) (h5:q4e l M0) (z:q67 l)
  (w w':q0l l) (hw:q2v l G Q o h5 z w)
  (hi:q2v l G Q o h5 z w') :
  (((∏ i:Fin l.k,∏ h:Fin l.J_aux,(o i h).1:ℕ):ℤ)) ∣ q21 w.1 w'.1:=by
 obtain ⟨q0,hg⟩:=hw.2.2.2;rw[Int.natCast_dvd]
 have h7:Set.Pairwise ((qa:Finset (Fin l.k × Fin l.J_aux)):Set (Fin l.k × Fin l.J_aux))
    fun a b=>qy (o a.1 a.2).1 (o b.1 b.2).1:=fun a _ b _ hab=>by
  have h3:=l.P.prime_mem a.1 _ (o a.1 a.2).2;have hf:=l.P.prime_mem b.1 _ (o b.1 b.2).2;refine (mv h3 hf).mpr fun heq=>hab ?_
  by_cases h6:a.1=b.1
  {
rcases a with ⟨i1,h1⟩;rcases b with ⟨i2,h2⟩;dsimp only at h6 heq;subst h6
have he:=(List.nodup_append.mp (hg.1 i1)).1;have hd:h1.castSucc=h2.castSucc:=((List.nodup_ofFn).mp he) (by simpa[q28,Fin.snoc_castSucc] using heq)
exact yk rfl (Fin.castSucc_injective _ hd)}
  . exact cy (heq ▸ (o a.1 a.2).2) (wr.mp (l.P.disjoint_pools b.1 a.1 (Ne.symm h6)) (o b.1 b.2).2)
 have h0:∀ a:Fin l.k × Fin l.J_aux,(o a.1 a.2).1 ∣ (q21 w.1 w'.1).natAbs:=fun a=>by
  have h3:=l.P.prime_mem a.1 _ (o a.1 a.2).2;have h4:q04 (o a.1 a.2).1 w.1=q04 (o a.1 a.2).1 w'.1:=y7 ((hw.2.1 a.1 a.2).trans (hi.2.1 a.1 a.2).symm);exact Int.natCast_dvd.mp ((q9e h3 (q6v (q4.mp w.2).2 h3) (q6v (q4.mp w'.2).2 h3)).mp h4)
 have v:(∏ i:Fin l.k,∏ h:Fin l.J_aux,(o i h).1)=∏ a:Fin l.k × Fin l.J_aux,(o a.1 a.2).1:=(e7 (fun a:Fin l.k × Fin l.J_aux=>(o a.1 a.2).1)).symm;rw[v]
 suffices hnat:∀ s:Finset (Fin l.k × Fin l.J_aux),(∏ a∈s,(o a.1 a.2).1) ∣ (q21 w.1 w'.1).natAbs from
  hnat qa
 intro s
 induction s using z5 with
 | empty=>simp
 | @insert a s ha ih=>
  rw[zm ha];have h9:qy (o a.1 a.2).1 (∏ b∈s,(o b.1 b.2).1):=n7 fun b hb=>h7 (qe a) (qe b) (fun h=>ha (h ▸ hb));exact h9.mul_dvd_of_dvd_of_dvd (h0 a) ih
private lemma qk1 (i:Mod8bDynCfg) {l:ℝ}
  (h9:1<=i.L^i.A0) (hY_big:4*(i.L^i.A0)^5<=i.Y)
  (h0:i.Y^(-(4/5:ℝ))<=l) (h3:l<=2*i.Y^(-(1/2:ℝ))) :
  let A':ℕ:=⌊2*(655872+256:ℝ)/l⌋₊;let B':ℕ:=⌊(655872+256:ℝ)*i.Y*l⌋₊
  2*i.b.C_hat*((48/i.Y)*(2*(B':ℝ)*(2*(A':ℝ)+1)/i.L^i.A0+(2*(B':ℝ)+(i.Y/i.L^i.A0+1))*(1+q3 (i.Y/i.L^i.A0+1))+(2*(A':ℝ)+1)))+((2*(B':ℝ)+1)*(2*(A':ℝ)+1)/i.Y)*(2*i.b.C_hat/(1+i.L^i.A0/2))<=(5*(10:ℝ)^(14:ℕ))*i.b.C_hat*(1+q3 (i.Y+1))/i.L^i.A0:=by
 intro A' B';have hY_pos:=i.Y_pos;have o:0< i.L^i.A0:=by linarith
 have hl:1<=i.Y:=by have : (1:ℝ)<=(i.L^i.A0)^5:=gi h9;linarith
 have v:0< l:=y6 (wx hY_pos _) h0;have ja:(A':ℝ)<=1312256/l:=(zu (by positivity)).trans_eq (by ring)
 have jb:(B':ℝ)<=656128*i.Y*l:=(zu (by positivity)).trans_eq (by ring)
 have hn:l<=2:=h3.trans (by
  nlinarith [gf hl (by norm_num:(-(1/2:ℝ))<=0)])
 have j1:(1:ℝ)<=2/l:=(wd v).mpr (by linarith)
 have ho:(1:ℝ)<=i.Y*l:=by{
have k2:(1:ℝ)<=i.Y^(1/5:ℝ):=y9 hl (by norm_num)
have ji:i.Y*i.Y^(-(4/5:ℝ))=i.Y^(1/5:ℝ):=by
 calc i.Y*i.Y^(-(4/5:ℝ))=i.Y^(1:ℝ)*i.Y^(-(4/5:ℝ)):=by rw[za]
     _ = i.Y^((1:ℝ)+-(4/5:ℝ)):=(vh hY_pos _ _).symm
     _ = i.Y^(1/5:ℝ):=by norm_num
nlinarith [q5 h0 hY_pos.le]}
 have hg:2*(A':ℝ)+1<=2624514/l:=by
  have k1:2*(1312256/l)+2/l=2624514/l:=by ring
  linarith
 have hq:2*(B':ℝ)+1<=1312257*i.Y*l:=by linarith
 have h1:(2*(B':ℝ)+1)*(2*(A':ℝ)+1)/i.Y<=4*(10:ℝ)^(12:ℕ):=by{
have hw:(2*(B':ℝ)+1)*(2*(A':ℝ)+1)<=(1312257*i.Y*l)*(2624514/l):=
 ql hq hg (by positivity) (by positivity)
rw[vy hY_pos];have hm:(1312257*i.Y*l)*(2624514/l)=3444036868098*i.Y:=by field_simp [v.ne'];ring
linarith only [hw,hm,hY_pos]}
 have hf:i.L^i.A0<=i.Y^(1/5:ℝ):=by{
have h4:(i.L^i.A0)^(5:ℝ)<=i.Y:=by
 rw[show (5:ℝ)=((5:ℕ):ℝ) by norm_num,qq];linarith
calc i.L^i.A0=((i.L^i.A0)^(5:ℝ))^(1/5:ℝ):=by rw[<-z3 o.le];norm_num
 _ <=i.Y^(1/5:ℝ):=z2 (by positivity) h4 (by norm_num)}
 have h2:i.Y^(-(1/5:ℝ))<=1/i.L^i.A0:=by rw[wd o,z8 hY_pos.le,inv_mul_le_iff₀ (wx hY_pos _),wh];exact hf
 have ha:i.Y^(-(1/2:ℝ))<=1/i.L^i.A0:=(qg hl (by norm_num)).trans h2
 have hi:(2*(A':ℝ)+1)/i.Y<=2624514/i.L^i.A0:=by{
have h4:1/(i.Y*l)<=i.Y^(-(1/5:ℝ)):=by{
rw[vy (b9 hY_pos v)]
have hv:i.Y^(-(1/5:ℝ))*i.Y=i.Y^(4/5:ℝ):=by{
calc i.Y^(-(1/5:ℝ))*i.Y=i.Y^(-(1/5:ℝ))*i.Y^(1:ℝ):=by rw[za]
 _ = i.Y^(-(1/5:ℝ)+(1:ℝ)):=(vh hY_pos _ _).symm
 _ = i.Y^(4/5:ℝ):=by norm_num}
calc (1:ℝ)=i.Y^(4/5:ℝ)*i.Y^(-(4/5:ℝ)):=by rw[<-vh hY_pos];norm_num
    _ <=i.Y^(4/5:ℝ)*l:=q5 h0 (vg hY_pos.le _)
    _ = i.Y^(-(1/5:ℝ))*(i.Y*l):=by rw[<-hv];ring}
calc (2*(A':ℝ)+1)/i.Y<=(2624514/l)/i.Y:=qm hg hY_pos.le
 _ = 2624514*(1/(i.Y*l)):=by field_simp [hY_pos.ne',v.ne']
 _ <=2624514*(1/i.L^i.A0):=q5 (h4.trans h2) (by norm_num)
 _ = 2624514/i.L^i.A0:=by ring}
 have j2:(2*(B':ℝ))/i.Y<=2624512/i.L^i.A0:=by{
calc (2*(B':ℝ))/i.Y<=(1312256*i.Y*l)/i.Y:=qm (by linarith) hY_pos.le
 _ = 1312256*l:=by field_simp [hY_pos.ne']
 _ <=1312256*(2*i.Y^(-(1/2:ℝ))):=q5 h3 (by norm_num)
 _ <=1312256*(2*(1/i.L^i.A0)):=q5 (q5 ha (by norm_num)) (by norm_num)
 _ = 2624512/i.L^i.A0:=by ring}
 have he:1+q3 (i.Y/i.L^i.A0+1)<=1+q3 (i.Y+1):=by
  have hb:i.Y/i.L^i.A0<=i.Y:=div_le_self hY_pos.le h9;exact zb zo (we (by positivity) (zb hb zo))
 have z:(1:ℝ)<=1+q3 (i.Y+1):=by linarith [w7 (by linarith:(1:ℝ)<=i.Y+1)]
 have h7:i.L^i.A0<=i.Y:=by have : i.L^i.A0<=(i.L^i.A0)^5:=le_self_pow₀ h9 (by norm_num);linarith
 have h5:(48/i.Y)*(2*(B':ℝ)*(2*(A':ℝ)+1)/i.L^i.A0+(2*(B':ℝ)+(i.Y/i.L^i.A0+1))*(1+q3 (i.Y/i.L^i.A0+1))+(2*(A':ℝ)+1))<=2*(10:ℝ)^(14:ℕ)*(1+q3 (i.Y+1))/i.L^i.A0:=by{
have js:2*(B':ℝ)*(2*(A':ℝ)+1)/i.L^i.A0/i.Y<=4*(10:ℝ)^(12:ℕ)/i.L^i.A0:=by
 rw[div_right_comm]
 have h4:2*(B':ℝ)*(2*(A':ℝ)+1)/i.Y<=(2*(B':ℝ)+1)*(2*(A':ℝ)+1)/i.Y:=
     qm (q7 (by linarith) (by positivity)) hY_pos.le
 exact qm (h4.trans h1) o.le
have jt:(2*(B':ℝ)+(i.Y/i.L^i.A0+1))/i.Y<=2624514/i.L^i.A0:=by
 have k0:1/i.Y<=1/i.L^i.A0:=gh o h7;have ht:(2*(B':ℝ)+(i.Y/i.L^i.A0+1))/i.Y=(2*(B':ℝ))/i.Y+1/i.L^i.A0+1/i.Y:=(by field_simp [hY_pos.ne',o.ne'];ring);have hz:2624512/i.L^i.A0+1/i.L^i.A0+1/i.L^i.A0=2624514/i.L^i.A0:=(by ring);linarith
have hy:(48/i.Y)*(2*(B':ℝ)*(2*(A':ℝ)+1)/i.L^i.A0+(2*(B':ℝ)+(i.Y/i.L^i.A0+1))*(1+q3 (i.Y/i.L^i.A0+1))+(2*(A':ℝ)+1))=48*(2*(B':ℝ)*(2*(A':ℝ)+1)/i.L^i.A0/i.Y+((2*(B':ℝ)+(i.Y/i.L^i.A0+1))/i.Y)*(1+q3 (i.Y/i.L^i.A0+1))+
      (2*(A':ℝ)+1)/i.Y):=by ring
rw[hy]
have hu:((2*(B':ℝ)+(i.Y/i.L^i.A0+1))/i.Y)*(1+q3 (i.Y/i.L^i.A0+1))<=(2624514/i.L^i.A0)*(1+q3 (i.Y+1)):=
 ql jt he (by have:=w7 (by linarith [yx hY_pos.le o.le]:(1:ℝ)<=i.Y/i.L^i.A0+1);linarith) (by positivity)
have j0:4*(10:ℝ)^(12:ℕ)/i.L^i.A0<=(4*(10:ℝ)^(12:ℕ)/i.L^i.A0)*(1+q3 (i.Y+1)):=
 ny (by positivity) z
have hp:2624514/i.L^i.A0<=(2624514/i.L^i.A0)*(1+q3 (i.Y+1)):=
 ny (by positivity) z
have hd:0<=(1+q3 (i.Y+1))/i.L^i.A0:=yx (by linarith) o.le
calc 48*(2*(B':ℝ)*(2*(A':ℝ)+1)/i.L^i.A0/i.Y+((2*(B':ℝ)+(i.Y/i.L^i.A0+1))/i.Y)*(1+q3 (i.Y/i.L^i.A0+1))+(2*(A':ℝ)+1)/i.Y)
     <= 48*((4*(10:ℝ)^(12:ℕ)/i.L^i.A0)*(1+q3 (i.Y+1))+(2624514/i.L^i.A0)*(1+q3 (i.Y+1))+(2624514/i.L^i.A0)*(1+q3 (i.Y+1))):=by{
refine q5 (zb (zb (js.trans j0) hu) (hi.trans hp)) (by norm_num)}
 _ = (48*(4*(10:ℝ)^(12:ℕ)+2624514+2624514))*((1+q3 (i.Y+1))/i.L^i.A0):=by ring
 _ <=(2*(10:ℝ)^(14:ℕ))*((1+q3 (i.Y+1))/i.L^i.A0):=
       q7 (by norm_num) hd
 _ = 2*(10:ℝ)^(14:ℕ)*(1+q3 (i.Y+1))/i.L^i.A0:=by ring}
 have h6:((2*(B':ℝ)+1)*(2*(A':ℝ)+1)/i.Y)*(2*i.b.C_hat/(1+i.L^i.A0/2))<=16*(10:ℝ)^(12:ℕ)*i.b.C_hat*(1+q3 (i.Y+1))/i.L^i.A0:=by{
have hr:2*i.b.C_hat/(1+i.L^i.A0/2)<=4*i.b.C_hat/i.L^i.A0:=by
 rw[gs (by positivity) o];nlinarith [i.b.hC_hat]
calc _ <=(4*(10:ℝ)^(12:ℕ))*(4*i.b.C_hat/i.L^i.A0):=
      ql h1 hr (by have:=i.b.hC_hat;positivity) (by positivity)
 _ = (16*(10:ℝ)^(12:ℕ)*i.b.C_hat/i.L^i.A0)*1:=by ring
 _ <=(16*(10:ℝ)^(12:ℕ)*i.b.C_hat/i.L^i.A0)*(1+q3 (i.Y+1)):=
      q5 z (by have:=i.b.hC_hat;positivity)
 _ = _:=by ring}
 have hj:=i.b.hC_hat;have h4:=q5 h5 (by positivity:0<=2*i.b.C_hat)
 have h8:0<=i.b.C_hat*(1+q3 (i.Y+1))/i.L^i.A0:=
  yx (qs hj (by linarith)) o.le
 calc _ <=2*i.b.C_hat*(2*(10:ℝ)^(14:ℕ)*(1+q3 (i.Y+1))/i.L^i.A0)+16*(10:ℝ)^(12:ℕ)*i.b.C_hat*(1+q3 (i.Y+1))/i.L^i.A0:=zb h4 h6
  _ = (4*(10:ℝ)^(14:ℕ)+16*(10:ℝ)^(12:ℕ))*(i.b.C_hat*(1+q3 (i.Y+1))/i.L^i.A0):=by ring
  _ <=(5*(10:ℝ)^(14:ℕ))*(i.b.C_hat*(1+q3 (i.Y+1))/i.L^i.A0):=
       q7 (by norm_num) h8
  _ = _:=by ring
private lemma qee (i:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  {d:ℕ} (hd:0< d) (hg:i.D<=(d:ℝ))
  (z w:q0l i) (hi:q0m i G Q z.1) (hj:q0m i G Q w.1)
  (he:(d:ℤ) ∣ q21 z.1 w.1)
  (h1:|((⌊(w.1.2:ℝ)/(jy (G.a3 Q.2.2) w.1*(i.D*i.Y))⌋ - ⌊(z.1.2:ℝ)/(jy (G.a3 Q.2.2) z.1*(i.D*i.Y))⌋:ℤ):ℝ)|<=2561) :
  let wHat0:=q32 z.1;let ρ0:=q1d (G.a3 Q.2.2) z.1;let l:ℤ:=q21 z.1 w.1/(d:ℤ);let h:ℤ:=q21 w.1 wHat0
  w.1=(h*z.1.1+l*(d:ℤ)*wHat0.1,h*z.1.2+l*(d:ℤ)*wHat0.2)/\
  |(l:ℝ)|<=655872*i.Y/\|(h:ℝ)+(l:ℝ)*((d:ℝ)*ρ0)|<=256:=by
 intro wHat0 ρ0 l h;have hY_pos:=i.Y_pos;have h0:=i.D_pos;have h8:Int.gcd z.1.1 z.1.2=1:=(q4.mp z.2).2;have h4:q21 z.1 wHat0=1:=q53 h8;have hp:=q31 hi;have hq:=q31 hj;have o:0< jy (G.a3 Q.2.2) z.1:=by linarith
 have v:0< jy (G.a3 Q.2.2) w.1:=by linarith
 have h3:w.1=(h*z.1.1+l*(d:ℤ)*wHat0.1,h*z.1.2+l*(d:ℤ)*wHat0.2):=by{
have hl:q21 z.1 w.1=l*(d:ℤ):=by rw[wy];exact (lw he).symm
unfold q21 at h4 hl;unfold h q21;ext <;> dsimp only
. linear_combination -w.1.1*h4+wHat0.1*hl
. linear_combination -w.1.2*h4+wHat0.2*hl}
 have ho:|(l:ℝ)|<=655872*i.Y:=by{
have h6:(q21 z.1 w.1:ℝ)=jy (G.a3 Q.2.2) z.1*jy (G.a3 Q.2.2) w.1*(i.D*i.Y)*((w.1.2:ℝ)/(jy (G.a3 Q.2.2) w.1*(i.D*i.Y)) - (z.1.2:ℝ)/(jy (G.a3 Q.2.2) z.1*(i.D*i.Y))):=by
 have h9:(w.1.2:ℝ)/(jy (G.a3 Q.2.2) w.1*(i.D*i.Y)) - (z.1.2:ℝ)/(jy (G.a3 Q.2.2) z.1*(i.D*i.Y))=((w.1.2:ℝ)*jy (G.a3 Q.2.2) z.1-(z.1.2:ℝ)*jy (G.a3 Q.2.2) w.1)/(jy (G.a3 Q.2.2) z.1*jy (G.a3 Q.2.2) w.1*(i.D*i.Y)):=(by field_simp [o.ne',v.ne',h0.ne',hY_pos.ne']);rw[h9,mul_div_cancel₀ _ (b9 (b9 o v) (b9 h0 hY_pos)).ne'];unfold q21 jy;push_cast;ring
have hr:=t6 ((z.1.2:ℝ)/(jy (G.a3 Q.2.2) z.1*(i.D*i.Y)));have ht:=mr ((z.1.2:ℝ)/(jy (G.a3 Q.2.2) z.1*(i.D*i.Y)));have hu:=t6 ((w.1.2:ℝ)/(jy (G.a3 Q.2.2) w.1*(i.D*i.Y)));have hv:=mr ((w.1.2:ℝ)/(jy (G.a3 Q.2.2) w.1*(i.D*i.Y)));rw[d5] at h1;have h7:|(w.1.2:ℝ)/(jy (G.a3 Q.2.2) w.1*(i.D*i.Y)) - (z.1.2:ℝ)/(jy (G.a3 Q.2.2) z.1*(i.D*i.Y))|<=2562:=by rw[d5];constructor <;> (push_cast at h1;linarith)
have hm:(l:ℝ)*(d:ℝ)=(q21 z.1 w.1:ℝ):=by
 exact_mod_cast (show l*(d:ℤ)=q21 z.1 w.1 by rw[wy];exact lw he)
have h5:|(q21 z.1 w.1:ℝ)|<=256*(i.D*i.Y)*2562:=by
 rw[h6,gk,wi (b9 (b9 o v) (b9 h0 hY_pos))]
 have hb:jy (G.a3 Q.2.2) z.1*jy (G.a3 Q.2.2) w.1<=256:=
  (ql hp.2 hq.2 v.le (by norm_num)).trans_eq (by norm_num)
 exact ql (q7 hb (b9 h0 hY_pos).le) h7 (z9 _) (by positivity)
have h2:(0:ℝ)<(d:ℝ):=wc.mpr hd
have hf:|(l:ℝ)| * (d:ℝ)<=655872*i.Y*(d:ℝ):=by{
calc |(l:ℝ)| * (d:ℝ)=|(l:ℝ)*(d:ℝ)|:=by rw[gk,wi h2]
 _ = |(q21 z.1 w.1:ℝ)|:=by rw[hm]
 _ <=256*(i.D*i.Y)*2562:=h5
 _ = 655872*i.Y*i.D:=by ring
 _ <=655872*i.Y*(d:ℝ):=q5 hg (by positivity)}
exact td hf h2}
 have hn:|(h:ℝ)+(l:ℝ)*((d:ℝ)*ρ0)|<=256:=by{
have ha:(h:ℝ)+(l:ℝ)*((d:ℝ)*ρ0)=jy (G.a3 Q.2.2) w.1/jy (G.a3 Q.2.2) z.1:=by
 have hf:jy (G.a3 Q.2.2) w.1=(h:ℝ)*jy (G.a3 Q.2.2) z.1+(l:ℝ)*(d:ℝ)*jy (G.a3 Q.2.2) wHat0:=by
  conv_lhs=>rw[h3]
  unfold jy;push_cast;ring
 rw[hf];unfold ρ0 q1d;field_simp [o.ne'];ring
rw[ha,wi (nb v o),vy o];nlinarith}
 exact ⟨h3,ho,hn⟩
private lemma qky {α β:Type*} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]
  (S T:Finset α) (i:α->β)
  (v:∀ {a},a∈S∪T->∀ {b},b∈S∪T->i a=i b->a=b)
  (M:α->α->ℂ) (K:β->β->ℂ) {B:ℝ}
  (h1:∀ a∈S,∀ b∈T,M a b=K (i a) (i b))
  (hK:q0x (fun _ : β=>(1:ℝ)) K B) (f:α->ℂ) :
  (∑ a∈S,‖∑ b∈T,M a b*f b‖^2)<=B^2*∑ b∈T,‖f b‖^2:=by
 let g:β->ℂ:=fun p=>if hp:∃ b∈T,i b=p then f hp.choose else 0
 have o:q1k (fun _ : β=>(1:ℝ)) g=∑ b∈T,‖f b‖^2:=by{
unfold q1k;simp_rw[zf]
rw[<-bj (Finset.subset_univ (T.image i)) fun p _ hp=>by
 have h0:¬ ∃ b∈T,i b=p:=fun ⟨b,hb,heq⟩=>hp (vl.mpr ⟨b,hb,heq⟩)
 dsimp only[g];rw[ll h0];simp]
rw[ba fun a ha b hb h=>v (g3 _ ha) (g3 _ hb) h];refine q6 rfl fun b hb=>?_;have l:∃ b'∈T,i b'=i b:=⟨b,hb,rfl⟩;dsimp only[g];rw[dc l];rw[v (g3 _ l.choose_spec.1) (g3 _ hb) l.choose_spec.2]}
 have z:∀ a∈S,(∑ b∈T,M a b*f b)=q0k (fun _ : β=>(1:ℝ)) K g (i a):=fun a ha=>by{
unfold q0k;simp only[gl,wh]
rw[<-bj (Finset.subset_univ (T.image i)) fun p _ hp=>by
 have h0:¬ ∃ b∈T,i b=p:=fun ⟨b,hb,heq⟩=>hp (vl.mpr ⟨b,hb,heq⟩)
 dsimp only[g];rw[ll h0,zk]]
rw[ba fun x hx y hy h=>v (g3 _ hx) (g3 _ hy) h];refine q6 rfl fun b hb=>?_;have l:∃ b'∈T,i b'=i b:=⟨b,hb,rfl⟩;have heq:=v (g3 _ l.choose_spec.1) (g3 _ hb) l.choose_spec.2;dsimp only[g];rw[dc l,heq,h1 a ha b hb]}
 calc (∑ a∈S,‖∑ b∈T,M a b*f b‖^2)
   = ∑ a∈S,‖q0k (fun _ : β=>(1:ℝ)) K g (i a)‖^2:=
       q6 rfl fun a ha=>by rw[z a ha]
  _ = ∑ p∈S.image i,‖q0k (fun _ : β=>(1:ℝ)) K g p‖^2:=(ba (f:=fun p=>‖q0k (fun _ : β=>(1:ℝ)) K g p‖^2) fun x hx y hy h=>v (b7 _ hx) (b7 _ hy) h).symm
  _ <=q1k (fun _ : β=>(1:ℝ)) (q0k (fun _ : β=>(1:ℝ)) K g):=by unfold q1k;simp_rw[zf];exact nw fun _=>z4 _
  _ <=B^2*q1k (fun _ : β=>(1:ℝ)) g:=hK.2 g
  _ = B^2*∑ b∈T,‖f b‖^2:=by rw[o]
private lemma qg5 (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) {M0:ℕ}
   (h6:q5b l) (h4:q4e l M0) (z:q67 l)
   (h7:1<=l.L^l.A0) (hY_big:4*(l.L^l.A0)^5<=l.Y)
   (hy:l.D<=((∏ i:Fin l.k,∏ h:Fin l.J_aux,(h6 i h).1:ℕ):ℝ)/\((∏ i:Fin l.k,∏ h:Fin l.J_aux,(h6 i h).1:ℕ):ℝ)<2*l.D)
   {φ:ℝ} (uf:φ∈q2i l.A0 l.L l.Y)
   {h0:ℤ} (kd:h0∈q9 (-2561:ℤ) 2561) (m:ℤ) (f:q0l l->ℂ) :
   let bucket (w:q0l l):ℤ:=⌊(w.1.2:ℝ)/(jy (G.a3 Q.2.2) w.1*(l.D*l.Y))⌋;let Bset (m0:ℤ):=qa.filter fun w:q0l l=>q2v l G Q h6 h4 z w/\bucket w=m0;let B_unif:ℝ:=(5*(10:ℝ)^(14:ℕ))*l.b.C_hat*(1+q3 (l.Y+1))/l.L^l.A0
   (∑ w∈Bset m,‖∑ w'∈Bset (m+h0),q35 l G Q h6 h4 z φ w w'*f w'‖^2)<=B_unif^2*∑ w'∈Bset (m+h0),‖f w'‖^2:=by
 intro bucket Bset B_unif;have hY_pos:=l.Y_pos;have he:0< l.L^l.A0:=by linarith
 have u1:1<=l.Y:=by have : (1:ℝ)<=(l.L^l.A0)^5:=gi h7;linarith
 have hf:2*(l.L^l.A0)^2< l.Y:=by{
have hd:(l.L^l.A0)^2<=(l.L^l.A0)^5:=gg h7 (by norm_num)
have hv:0<(l.L^l.A0)^5:=n8 he 5;linarith}
 set d:ℕ:=∏ i:Fin l.k,∏ h:Fin l.J_aux,(h6 i h).1;have h8:0< d:=vp fun i _=>vp fun h _=>(l.P.prime_mem i _ (h6 i h).2).pos
 by_cases k0:(Bset m).Nonempty
 {
obtain ⟨w0,k1⟩:=k0
have h3:=(q4.mp k1).2.1;have ja:=(q4.mp k1).2.2;have hb:Int.gcd w0.1.1 w0.1.2=1:=(q4.mp w0.2).2;let hq:=q32 w0.1;have hz:q21 w0.1 hq=1:=q53 hb;let ug:=q1d (G.a3 Q.2.2) w0.1;have v3:=q31 h3.1;have jb:0< jy (G.a3 Q.2.2) w0.1:=(by linarith)
have ht:∀ n:ℕ,1<=n->(n:ℝ)<=l.Y^(1/5:ℝ)->l.Y^(-(7/10:ℝ))< q18 ((n:ℝ)*((d:ℝ)*ug)):=fun n hn1 hn2=>by
 have hd:=h3.2.2.1 d (g9 d) n (qk.mpr ⟨hn1,Nat.le_floor hn2⟩);simpa[zj,w8] using hd
obtain ⟨b1,b2,hu,_,hl,hj,ha,ji⟩:=q8k (d:=d) u1 hz ht;let A':ℕ:=⌊2*(655872+256:ℝ)/hu⌋₊;let B':ℕ:=⌊(655872+256:ℝ)*l.Y*hu⌋₊
have hm:∀ w∈Bset m∪Bset (m+h0),∃ p:{ h:ℤ // h∈q9 (-(B':ℤ)) (B':ℤ) } × { k:ℤ // k∈q9 (-(A':ℤ)) (A':ℤ) },w.1=(p.2.1*b1.1+p.1.1*b2.1,p.2.1*b1.2+p.1.1*b2.2):=fun w hw=>by{
have k2:q2v l G Q h6 h4 z w:=by
 rcases bp.mp hw with h | h <;> (dsimp only[Bset] at h;exact (q4.mp h).2.1)
have h9:|((bucket w-bucket w0:ℤ):ℝ)|<=2561:=by{
rw[ja]
rcases bp.mp hw with h | h
. dsimp only[Bset] at h;rw[(q4.mp h).2.2,ks];norm_num
. dsimp only[Bset] at h;rw[(q4.mp h).2.2,sk]
  rcases qk.mp kd with ⟨hd,hv⟩;rw[d5];constructor <;> exact_mod_cast (by omega:_)}
have jt:=q94 l G Q h6 h4 z w0 w h3 k2;obtain ⟨hg,j2,j0⟩:=qee l G Q h8 hy.1 w0 w h3.1 k2.1 jt h9;obtain ⟨k,j1,u2,u3⟩:=ji (q21 w.1 hq) (q21 w0.1 w.1/(d:ℤ)) (by norm_num) (by norm_num) j2 j0
have uv:k.1.natAbs<=A':=Nat.le_floor (by rw[<-zd,lb,n6];exact u2)
have v1:k.2.natAbs<=B':=Nat.le_floor (by rw[<-zd,lb,n6];exact u3)
exact ⟨(⟨k.2,qk.mpr ⟨by omega,by omega⟩⟩,⟨k.1,qk.mpr ⟨by omega,by omega⟩⟩),hg.trans j1⟩}
let IA:={ h:ℤ // h∈q9 (-(B':ℤ)) (B':ℤ) };let IB:={ k:ℤ // k∈q9 (-(A':ℤ)) (A':ℤ) };let K_sm:(IA × IB)->(IA × IB)->ℂ:=fun p q=>((1/l.Y:ℝ):ℂ)*(l.b.ψ ((q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ)/l.Y):ℂ)*eC (φ*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ))
have hr:=q5u (fun _=>wm)
 (qd7 l.b (A':=B') (B':=A') h7 hf uf)
 (qk1 l h7 hY_big hl hj)
have h5:∀ w:q0l l,∃ p:IA × IB,w∈Bset m∪Bset (m+h0)->w.1=(p.2.1*b1.1+p.1.1*b2.1,p.2.1*b1.2+p.1.1*b2.2):=fun w=>by
 by_cases hw:w∈Bset m∪Bset (m+h0)
 . obtain ⟨p,hp⟩:=hm w hw;exact ⟨p,fun _=>hp⟩
 . exact ⟨(⟨0,qk.mpr ⟨by omega,by omega⟩⟩,⟨0,qk.mpr ⟨by omega,by omega⟩⟩),fun h=>cy h hw⟩
let o:q0l l->IA × IB:=fun w=>(h5 w).choose;have v:∀ w∈Bset m∪Bset (m+h0),w.1=((o w).2.1*b1.1+(o w).1.1*b2.1,(o w).2.1*b1.2+(o w).1.1*b2.2):=fun w hw=>(h5 w).choose_spec hw
have hn:∀ {w1},w1∈Bset m∪Bset (m+h0)->∀ {w2},w2∈Bset m∪Bset (m+h0)->o w1=o w2->w1=w2:=
 fun {_w1} h1 {_w2} h2 heq=>y3 ((v _ h1).trans (by rw[heq];exact (v _ h2).symm))
refine qky (Bset m) (Bset (m+h0)) o hn _ K_sm (fun w hw w' hw'=>?_) hr f
have hi:q21 w.1 w'.1/(d:ℤ)=-q21 ((o w).1.1,(o w).2.1) ((o w').1.1,(o w').2.1):=by
 have hd:=v w (b7 _ hw);have hv:=v w' (g3 _ hw');have js:=ha ((o w).2.1,(o w).1.1) ((o w').2.1,(o w').1.1);rw[<-hd,<-hv] at js;rw[js,d7 _ (Int.ofNat_ne_zero.mpr h8.ne')];unfold q21;ring
unfold q35;dsimp only[K_sm];rw[v8 ⟨(q4.mp hw).2.1,(q4.mp hw').2.1⟩,hi];push_cast;rw[neg_div,l.b.h_even,neg_mul_neg]}
 . rw[yu.mp k0,fc];positivity
private lemma qlr (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) {M0:ℕ}
  (h0:q5b l) (v:q4e l M0) (o:q67 l)
  (hu:1<=l.L^l.A0) (hY_big:4*(l.L^l.A0)^5<=l.Y)
  (hm:l.D<=((∏ i:Fin l.k,∏ h:Fin l.J_aux,(h0 i h).1:ℕ):ℝ)/\((∏ i:Fin l.k,∏ h:Fin l.J_aux,(h0 i h).1:ℕ):ℝ)<2*l.D)
  {φ:ℝ} (ja:φ∈q2i l.A0 l.L l.Y) :
  q0x (fun _ : q0l l=>(1:ℝ)) (q35 l G Q h0 v o φ)
   (5123*((5*(10:ℝ)^(14:ℕ))*l.b.C_hat*(1+q3 (l.Y+1))/l.L^l.A0)):=by
 have hY_pos:=l.Y_pos;have u1:1<=l.Y:=by have : (1:ℝ)<=(l.L^l.A0)^5:=gi hu;linarith
 set d:ℕ:=∏ i:Fin l.k,∏ h:Fin l.J_aux,(h0 i h).1;have ht:0< d:=vp fun i _=>vp fun h _=>(l.P.prime_mem i _ (h0 i h).2).pos;set B_unif:ℝ:=(5*(10:ℝ)^(14:ℕ))*l.b.C_hat*(1+q3 (l.Y+1))/l.L^l.A0
 have h7:0<=B_unif:=by
  have:=w7 (by linarith:(1:ℝ)<=l.Y+1);have:=l.b.hC_hat;positivity
 let bucket (w:q0l l):ℤ:=⌊(w.1.2:ℝ)/(jy (G.a3 Q.2.2) w.1*(l.D*l.Y))⌋;let M_diag (δm:ℤ) (w w':q0l l):ℂ:=if bucket w'-bucket w=δm then q35 l G Q h0 v o φ w w' else 0
 have hr:q35 l G Q h0 v o φ=fun w w'=>∑ δm∈q9 (-2561:ℤ) 2561,M_diag δm w w':=
  funext fun w=>funext fun w'=>by{
dsimp only[M_diag];rw[ak]
by_cases ho:bucket w'-bucket w∈q9 (-2561:ℤ) 2561
. rw[v8 ho]
. rw[qu ho];unfold q35
  by_cases hg:q2v l G Q h0 v o w/\q2v l G Q h0 v o w'
  {
rw[v8 hg]
have hp:l.b.ψ (((q21 w.1 w'.1/(d:ℤ):ℤ):ℝ)/l.Y)=0:=by{
apply l.b.h_zero_five;by_contra hlt5;push Not at hlt5;apply ho;rw[qk];have j1:=q94 l G Q h0 v o w w' hg.1 hg.2
have j0:|(q21 w.1 w'.1:ℝ)|<=10*l.D*l.Y:=by
 have h6:q21 w.1 w'.1=(d:ℤ)*(q21 w.1 w'.1/(d:ℤ)):=(lw j1).symm;rw[h6,rc,zd,gk,wi (wc.mpr ht)];rw[fu,wi hY_pos,ma hY_pos] at hlt5;nlinarith [hm.2]
have k2:=q31 hg.1.1;have j2:=q31 hg.2.1;have h4:0< jy (G.a3 Q.2.2) w.1:=(by linarith);have h3:0< jy (G.a3 Q.2.2) w'.1:=(by linarith);have hf:(w'.1.2:ℝ)/jy (G.a3 Q.2.2) w'.1-(w.1.2:ℝ)/jy (G.a3 Q.2.2) w.1=(q21 w.1 w'.1:ℝ)/(jy (G.a3 Q.2.2) w.1*jy (G.a3 Q.2.2) w'.1):=(by field_simp [h4.ne',h3.ne'];unfold q21 jy;push_cast;ring)
have hi:|(w'.1.2:ℝ)/(jy (G.a3 Q.2.2) w'.1*(l.D*l.Y)) - (w.1.2:ℝ)/(jy (G.a3 Q.2.2) w.1*(l.D*l.Y))|<=2560:=by
 have h6:(w'.1.2:ℝ)/(jy (G.a3 Q.2.2) w'.1*(l.D*l.Y)) - (w.1.2:ℝ)/(jy (G.a3 Q.2.2) w.1*(l.D*l.Y))=((w'.1.2:ℝ)/jy (G.a3 Q.2.2) w'.1-(w.1.2:ℝ)/jy (G.a3 Q.2.2) w.1)/(l.D*l.Y):=(by field_simp [h4.ne',h3.ne',l.D_pos.ne',hY_pos.ne']);rw[h6,hf,fu,fu,wi (b9 l.D_pos hY_pos),wi (b9 h4 h3),vy (b9 l.D_pos hY_pos),vy (b9 h4 h3)];have hj:(1/256:ℝ)<=jy (G.a3 Q.2.2) w.1*jy (G.a3 Q.2.2) w'.1:=(by nlinarith);have hl:0< l.D*l.Y:=b9 l.D_pos hY_pos;have kd:10*l.D*l.Y<=2560*(l.D*l.Y)*(jy (G.a3 Q.2.2) w.1*jy (G.a3 Q.2.2) w'.1):=(by nlinarith [q5 hj hl.le]);linarith
have jb:=t6 ((w.1.2:ℝ)/(jy (G.a3 Q.2.2) w.1*(l.D*l.Y)));have ji:=mr ((w.1.2:ℝ)/(jy (G.a3 Q.2.2) w.1*(l.D*l.Y)));have js:=t6 ((w'.1.2:ℝ)/(jy (G.a3 Q.2.2) w'.1*(l.D*l.Y)));have jt:=mr ((w'.1.2:ℝ)/(jy (G.a3 Q.2.2) w'.1*(l.D*l.Y)));rw[d5] at hi;have k1:(-2562:ℤ)< bucket w'-bucket w:=by exact_mod_cast (by linarith:(-2562:ℝ)<(bucket w':ℝ)-(bucket w:ℝ))
have k0:bucket w'-bucket w<(2562:ℤ):=by exact_mod_cast (by linarith:(bucket w':ℝ)-(bucket w:ℝ)<2562)
omega}
dsimp only[d] at hp;rw[hp];simp}
  . rw[qu hg]}
 have he:∀ δm∈q9 (-2561:ℤ) 2561,q0x (fun _ : q0l l=>(1:ℝ)) (M_diag δm) B_unif:=fun δm hδm=>by{
refine ⟨h7,fun f=>?_⟩;let h5:=qa.image bucket;let Bset (m:ℤ):=qa.filter fun w:q0l l=>q2v l G Q h0 v o w/\bucket w=m;unfold q1k;simp_rw[zf]
have hd:∀ w:q0l l,¬ q2v l G Q h0 v o w->q0k (fun _=>(1:ℝ)) (M_diag δm) f w=0:=fun w hw=>by
 unfold q0k;exact qx fun w' _=>by dsimp[M_diag,q35];split_ifs <;> simp_all
have h9:(∑ w:q0l l,‖q0k (fun _=>(1:ℝ)) (M_diag δm) f w‖^2)=∑ m∈h5,∑ w∈Bset m,‖∑ w'∈Bset (m+δm),q35 l G Q h0 v o φ w w'*f w'‖^2:=by{
have h6:(∑ w:q0l l,‖q0k (fun _=>(1:ℝ)) (M_diag δm) f w‖^2)=∑ w∈qa.filter (q2v l G Q h0 v o),‖q0k (fun _=>(1:ℝ)) (M_diag δm) f w‖^2:=(bj (zp _ _) fun w _ hw=>by
    rw[hd w (by simpa using hw),gr,sq,zk]).symm
rw[h6,<-mj (s:=qa.filter (q2v l G Q h0 v o)) (t:=h5) (g:=bucket) (fun w _=>ch bucket (qe w))];refine q6 rfl fun m _=>?_;have hv:(qa.filter (q2v l G Q h0 v o)).filter (fun w=>bucket w=m)=Bset m:=(by ext w;simp[Bset]);rw[hv];refine q6 rfl fun w hw=>qt (fun z:ℂ=>‖z‖^2) ?_;unfold q0k;simp only[gl,wh]
rw[<-bj (Finset.subset_univ (Bset (m+δm))) fun w' _ hw'=>by
  dsimp only[M_diag,q35]
  by_cases hn:bucket w'-bucket w=δm/\q2v l G Q h0 v o w/\q2v l G Q h0 v o w'
  . exfalso;apply hw';exact q4.mpr ⟨qe _,hn.2.2,by have u2:=(q4.mp hw).2.2;omega⟩
  . split_ifs with h6 h2'
    . exact cy ⟨h6,h2'.1,h2'.2⟩ hn
    . exact zn _
    . exact zn _]
refine q6 rfl fun w' hw'=>?_;dsimp only[M_diag];rw[v8 (by rw[(q4.mp hw).2.2,(q4.mp hw').2.2];ring)]}
have hb:(∑ m∈h5,∑ w'∈Bset (m+δm),‖f w'‖^2)<=∑ w':q0l l,‖f w'‖^2:=by
 rw[<-k3 (fun m1 _ m2 _ hne=>wr.mpr fun w' h1 h2=>
   hne (by have:=(q4.mp h1).2.2;have:=(q4.mp h2).2.2;omega))]
 exact nw fun _=>z4 _
calc _ = ∑ m∈h5,∑ w∈Bset m,‖∑ w'∈Bset (m+δm),q35 l G Q h0 v o φ w w'*f w'‖^2:=h9
 _ <=∑ m∈h5,B_unif^2*∑ w'∈Bset (m+δm),‖f w'‖^2:=qc fun m _=>qg5 l G Q h0 v o hu hY_big hm ja hδm m f
 _ = B_unif^2*∑ m∈h5,∑ w'∈Bset (m+δm),‖f w'‖^2:=(qd _ _ _).symm
 _ <=B_unif^2*∑ w':q0l l,‖f w'‖^2:=q5 hb (z4 _)}
 have hq:∀ U:Finset ℤ,U⊆q9 (-2561:ℤ) 2561->q0x (fun _ : q0l l=>(1:ℝ)) (fun w w'=>∑ δm∈U,M_diag δm w w') ((U.card:ℝ)*B_unif):=fun U hU=>by{
induction U using z5 with
| empty=>
 refine ⟨by simp,fun f=>?_⟩
 have : q1k (fun _=>(1:ℝ)) (q0k (fun _=>(1:ℝ)) (fun _ _=>(0:ℂ)) f)=0:=(by unfold q1k q0k;simp);simpa using this.le
| @insert a U ha ih=>
 have h6:=qb2 (fun _=>wm) (he a (hU (vo a U)))
   (ih (Finset.Subset.trans (Finset.subset_insert a U) hU))
 have heq:(fun w w'=>∑ δm∈insert a U,M_diag δm w w')=(fun w w'=>M_diag a w w'+∑ δm∈U,M_diag δm w w'):=funext fun w=>funext fun w'=>yv ha;rw[heq];refine q5u (fun _=>wm) h6 (le_of_eq ?_);rw[fy ha];push_cast;ring}
 have h8:((q9 (-2561:ℤ) 2561).card:ℝ)=5123:=by rw[xw];norm_num
 rw[hr];simpa[h8] using hq (q9 (-2561:ℤ) 2561) (Finset.Subset.refl _)
private lemma qlq (o:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
   (lam:Fin o.k->ℝ) {M0:ℕ}
   (h2:q5b o) (v:q4e o M0) (h0:q67 o)
   (vt:1<=o.L^o.A0) (hY_big:4*(o.L^o.A0)^5<=o.Y)
   (vw:∀ i:Fin o.k,(1/8:ℝ)<=o.P.V i) :
   q0x (jz o.P (ju o))
    (q20 o G Q lam h2 v h0)
    ((3*(10:ℝ)^(18:ℕ))*(8:ℝ)^o.k*o.b.C_hat*(1+q3 (o.Y+1))/o.L^o.A0):=by
 let μ:=jz (J:=o.J_aux) (M0:=M0) o.P (ju o);have wv:=q29 (J:=o.J_aux) (M0:=M0) o.P (ju o);have hY_pos:=o.Y_pos;have d3:1<=o.Y:=by have : (1:ℝ)<=(o.L^o.A0)^5:=gi vt;linarith
 set d:ℕ:=∏ i:Fin o.k,∏ h:Fin o.J_aux,(h2 i h).1;have hr:0< d:=vp fun i _=>vp fun h _=>(o.P.prime_mem i _ (h2 i h).2).pos
 have h9:0< q1a o h2 v:=b9
   (vp fun _ _=>vp fun _ _=>q1e _ _ _)
   (vp fun i _=>b9 (by have:=dj (v i).1.1;positivity)
    (vp fun _ _=>q1e _ _ _))
 let h1:=q28 o h2 v;let ν_q (q:q1r o):ℝ:=∏ i:Fin o.k,q00 o.P i (q i).1;have h6:∀ q,0< ν_q q:=fun q=>vp fun _ _=>q1e _ _ _
 have hb:∀ w q,μ (h1 w q)=q1a o h2 v*ν_q q:=fun w q=>by
   dsimp only[μ,q1a,ν_q,h1,q28];unfold jz;simp_rw[kx,Fin.snoc_castSucc,Fin.snoc_last,zi];ring
 have ha:Function.Injective (fun p:q0l o × q1r o=>h1 p.1 p.2):=fun p1 p2 h=>yk (qt LifetimeState.w h) (funext fun i=>by
    simpa[h1,q28,Fin.snoc_last] using congrFun (congrFun (qt LifetimeState.active h) i) (v5 o.J_aux))
 set B_unif:ℝ:=(5*(10:ℝ)^(14:ℕ))*o.b.C_hat*(1+q3 (o.Y+1))/o.L^o.A0
 have hu:0<=B_unif:=by
   have:=w7 (by linarith:(1:ℝ)<=o.Y+1);have:=o.b.hC_hat;positivity
 set B_big:ℝ:=(3*(10:ℝ)^(18:ℕ))*(8:ℝ)^o.k*o.b.C_hat*(1+q3 (o.Y+1))/o.L^o.A0
 have hd:0<=B_big:=by
   have:=w7 (by linarith:(1:ℝ)<=o.Y+1);have:=o.b.hC_hat;positivity
 by_cases j2:o.D<=(d:ℝ)/\(d:ℝ)<2*o.D
 {
have k2:∀ q,jv o.j (∏ i:Fin o.k,(q i).1)≠0->ν_q q<=(8:ℝ)^o.k/o.Y:=fun q hne=>by{
have hS:=q0v hne
have hn:ν_q q<=(8:ℝ)^o.k/((∏ i:Fin o.k,(q i).1:ℕ):ℝ):=by{
dsimp only[ν_q]
calc (∏ i:Fin o.k,q00 o.P i (q i).1)
    <= ∏ i:Fin o.k,((8:ℝ)/((q i).1:ℝ)):=q1q qa _ _ (fun i _=>(q1e _ _ _).le) fun i _=>by{
unfold q00;have hV:=o.P.V_pos i;have hq:(0:ℝ)<((q i).1:ℝ):=wc.mpr (o.P.prime_mem i _ (q i).2).pos;rw[gs (by positivity) hq];nlinarith [vw i]}
  _ = (8:ℝ)^o.k/((∏ i:Fin o.k,(q i).1:ℕ):ℝ):=by rw[py,zr,wj,wn,d4]}
exact hn.trans (yd (by positivity) hY_pos hS.2.1.le)}
have j1:(8:ℝ)^o.k*(5123*B_unif)<=B_big:=by{
have cs:0<=(8:ℝ)^o.k*o.b.C_hat*(1+q3 (o.Y+1))/o.L^o.A0:=by
  have:=w7 (by linarith:(1:ℝ)<=o.Y+1);have:=o.b.hC_hat;positivity
calc (8:ℝ)^o.k*(5123*B_unif)
    = (25615*(10:ℝ)^(14:ℕ))*((8:ℝ)^o.k*o.b.C_hat*(1+q3 (o.Y+1))/o.L^o.A0):=by dsimp only[B_unif];ring
  _ <=(3*(10:ℝ)^(18:ℕ))*((8:ℝ)^o.k*o.b.C_hat*(1+q3 (o.Y+1))/o.L^o.A0):=
      q7 (by norm_num) cs
  _ = B_big:=by dsimp only[B_big];ring}
refine ⟨hd,fun f=>?_⟩;let bQ (q:q1r o):ℤ:=((∏ i:Fin o.k,(q i).1:ℕ):ℤ);have hw:Function.Injective bQ:=fun q1 q2 h=>q8a o.P (Int.ofNat.inj h);let g (w:q0l o) (q:q1r o):ℂ:=if q2n o G Q lam h2 v h0 (h1 w q) then (jv o.j (∏ i:Fin o.k,(q i).1):ℂ)*f (h1 w q) else 0;let F_φ (φ:ℝ) (w:q0l o):ℂ:=∑ q:q1r o,eC (φ*(bQ q:ℝ))*g w q*(ν_q q:ℂ);let H (w:q0l o) (φ:ℝ):ℂ:=q0k (fun _=>(1:ℝ)) (q35 o G Q h2 v h0 φ) (F_φ φ) w
have hi:∀ w q,q2n o G Q lam h2 v h0 (h1 w q)->q2v o G Q h2 v h0 w:=fun w q hok=>by
 refine ⟨hok.2.2.1,fun i h=>?_,?_,q,hok.2.1⟩
 . have hn:=congrFun (congrFun (qt (fun x=>x.2.2) hok.1) i) h;dsimp only[q4w,h1,q28] at hn;rwa[Fin.snoc_castSucc] at hn
 . intro d' c2 l hl;rw[zl.mp c2];have c3:d∈q4l (h1 w q).active:=(by simpa[h1,q28,Fin.snoc_castSucc,d] using qc0 (h1 w q).active);exact hok.2.2.2.1.1 d c3 l hl
have h3:MeasurableSet (q2i o.A0 o.L o.Y):=measurableSet_Ico.diff (q62 _ _ _);have h4:q2i o.A0 o.L o.Y⊆go (0:ℝ) 1:=Set.sdiff_subset
have h8:∀ w',Continuous (fun φ=>F_φ φ w'):=fun w'=>q8z _ _ fun q' _=>
   ((by unfold eC;fun_prop:Continuous fun φ=>eC (φ*(bQ q':ℝ))).mul continuous_const).mul continuous_const
have hf:∀ w w',Continuous (fun φ=>q35 o G Q h2 v h0 φ w w'):=fun w w'=>by
 unfold q35;split_ifs
 . exact continuous_const.mul (by unfold eC;fun_prop)
 . exact continuous_const
have he:∀ w,Continuous (H w):=fun w=>q8z _ _ fun w' _=>((hf w w').mul (h8 w')).mul continuous_const
have hp:∀ w q,q0k μ (q20 o G Q lam h2 v h0) f (h1 w q)=if q2n o G Q lam h2 v h0 (h1 w q) then ((o.D/(d:ℝ):ℝ):ℂ)*(jv o.j (∏ i:Fin o.k,(q i).1):ℂ)*(o.Y:ℂ)*∫ φ in q2i o.A0 o.L o.Y,eC (-φ*(bQ q:ℝ))*H w φ
   else 0:=fun w q=>by
 unfold q0k
 by_cases h5:q2n o G Q lam h2 v h0 (h1 w q)
 {
rw[v8 h5]
have wt:∀ t:js o M0,t ∉ qa.image (fun p:q0l o × q1r o=>h1 p.1 p.2)->q20 o G Q lam h2 v h0 (h1 w q) t*f t*(μ t:ℂ)=0:=fun t hnot=>by{
unfold q20;rw[qu (fun hc=>by
  apply hnot;refine vl.mpr ⟨(t.w,fun i=>t.active i (v5 o.J_aux)),qe _,?_⟩;have k1:(fun i h=>t.active i h.castSucc)=h2:=qt Prod.fst hc.2.1.1;have uv:t.inactive=v:=qt (fun x=>x.2.1) hc.2.1.1
  cases t with | mk tw ta ti=>
    dsimp only[h1,q28] at k1 uv ⊢;subst uv;congr 1
    funext i;funext j;refine Fin.lastCases (by simp) (fun h=>by simp[<-k1]) j),zn,zn]}
rw[<-bj (Finset.subset_univ _) (fun t _ ht=>wt t ht),ba (fun _ _ _ _ h=>ha h),yq]
have u2:∀ (w':q0l o) (q':q1r o),q20 o G Q lam h2 v h0 (h1 w q) (h1 w' q')*f (h1 w' q')*(μ (h1 w' q'):ℂ)=((o.D/(d:ℝ):ℝ):ℂ)*(jv o.j (∏ i:Fin o.k,(q i).1):ℂ)*(o.Y:ℂ)*∫ φ in q2i o.A0 o.L o.Y,eC (-φ*(bQ q:ℝ))*(q35 o G Q h2 v h0 φ w w'*(eC (φ*(bQ q':ℝ))*g w' q'*(ν_q q':ℂ))):=fun w' q'=>by{
by_cases hj:q2n o G Q lam h2 v h0 (h1 w' q')
. have u3:=hi w q h5;have uf:=hi w' q' hj;have a4:=q94 o G Q h2 v h0 w w' u3 uf;unfold q20 q35;dsimp only[g];have c4:q2v o G Q h2 v h0 w/\q2v o G Q h2 v h0 w':=⟨u3,uf⟩;rw[v8 ⟨h5,hj,a4⟩,v8 hj];simp_rw[v8 c4];rw[hb w' q'];unfold q2k
  have hm:(∫ φ in q2i o.A0 o.L o.Y,eC (-φ*(bQ q:ℝ))*((((1/o.Y:ℝ):ℂ)*(o.b.ψ (((q21 w.1 w'.1/(d:ℤ):ℤ):ℝ)/o.Y):ℂ)*eC (-φ*((q21 w.1 w'.1/(d:ℤ):ℤ):ℝ)))*(eC (φ*(bQ q':ℝ))*((jv o.j (∏ i:Fin o.k,(q' i).1):ℂ)*f (h1 w' q'))*(ν_q q':ℂ))))=(((1/o.Y:ℝ):ℂ)*(o.b.ψ (((q21 w.1 w'.1/(d:ℤ):ℤ):ℝ)/o.Y):ℂ)*(jv o.j (∏ i:Fin o.k,(q' i).1):ℂ)*f (h1 w' q')*(ν_q q':ℂ))*∫ φ in q2i o.A0 o.L o.Y,eC (φ*(-((q21 w.1 w'.1/(d:ℤ):ℤ):ℝ)-(bQ q:ℝ)+(bQ q':ℝ))):=by{
rw[<-wf];refine gp h3 fun φ _=>?_;have bi:eC (-φ*(bQ q:ℝ))*eC (-φ*((q21 w.1 w'.1/(d:ℤ):ℤ):ℝ))*eC (φ*(bQ q':ℝ))=eC (φ*(-((q21 w.1 w'.1/(d:ℤ):ℤ):ℝ)-(bQ q:ℝ)+(bQ q':ℝ))):=(by unfold eC;rw[<-kb,<-kb];congr 1;push_cast;ring)
calc _ = (((1/o.Y:ℝ):ℂ)*(o.b.ψ (((q21 w.1 w'.1/(d:ℤ):ℤ):ℝ)/o.Y):ℂ)*(jv o.j (∏ i:Fin o.k,(q' i).1):ℂ)*f (h1 w' q')*(ν_q q':ℂ))*
      (eC (-φ*(bQ q:ℝ))*eC (-φ*((q21 w.1 w'.1/(d:ℤ):ℤ):ℝ))*eC (φ*(bQ q':ℝ))):=by ring
  _ = _:=by rw[bi]}
  rw[hm];have a0:(q1a o h2 v:ℂ)≠0:=cc.mpr h9.ne';have c1:(o.Y:ℂ)≠0:=cc.mpr hY_pos.ne';have kd:((1/q1a o h2 v:ℝ):ℂ)*((q1a o h2 v*ν_q q':ℝ):ℂ)=(ν_q q':ℂ):=(by push_cast;field_simp [a0]);have u1:(o.Y:ℂ)*((1/o.Y:ℝ):ℂ)=1:=(by push_cast;field_simp [c1]);have j0:(∫ φ in q2i o.A0 o.L o.Y,eC (φ*(-((q21 w.1 w'.1/(d:ℤ):ℤ):ℝ)-((∏ i:Fin o.k,(q i).1:ℤ):ℝ)+((∏ i:Fin o.k,(q' i).1:ℤ):ℝ))))=∫ φ in q2i o.A0 o.L o.Y,eC (φ*(-((q21 w.1 w'.1/(d:ℤ):ℤ):ℝ)-(bQ q:ℝ)+(bQ q':ℝ))):=(by dsimp only[bQ];simp only[<-d4]);dsimp only[h1,q28,d] at hm j0 ⊢;simp only[Fin.snoc_last];rw[j0]
  calc (((1/q1a o h2 v:ℝ):ℂ)*((o.D/((∏ i,∏ h,(h2 i h).1:ℕ):ℝ):ℝ):ℂ)*(jv o.j (∏ i,(q' i).1):ℂ)*(jv o.j (∏ i,(q i).1):ℂ)*((o.b.ψ (((q21 w.1 w'.1/((∏ i,∏ h,(h2 i h).1:ℕ):ℤ):ℤ):ℝ)/o.Y):ℂ)*∫ φ in q2i o.A0 o.L o.Y,eC (φ*(-((q21 w.1 w'.1/((∏ i,∏ h,(h2 i h).1:ℕ):ℤ):ℤ):ℝ)-(bQ q:ℝ)+(bQ q':ℝ))))*f (q28 o h2 v w' q')*((q1a o h2 v*ν_q q':ℝ):ℂ))
      = (((1/q1a o h2 v:ℝ):ℂ)*((q1a o h2 v*ν_q q':ℝ):ℂ))*(((o.D/((∏ i,∏ h,(h2 i h).1:ℕ):ℝ):ℝ):ℂ)*(jv o.j (∏ i,(q i).1):ℂ)*(o.b.ψ (((q21 w.1 w'.1/((∏ i,∏ h,(h2 i h).1:ℕ):ℤ):ℤ):ℝ)/o.Y):ℂ)*(jv o.j (∏ i,(q' i).1):ℂ)*f (q28 o h2 v w' q')*∫ φ in q2i o.A0 o.L o.Y,
            eC (φ*(-((q21 w.1 w'.1/((∏ i,∏ h,(h2 i h).1:ℕ):ℤ):ℤ):ℝ)-(bQ q:ℝ)+(bQ q':ℝ)))):=by ring
    _ = ((o.Y:ℂ)*((1/o.Y:ℝ):ℂ))*(ν_q q':ℂ)*(((o.D/((∏ i,∏ h,(h2 i h).1:ℕ):ℝ):ℝ):ℂ)*(jv o.j (∏ i,(q i).1):ℂ)*(o.b.ψ (((q21 w.1 w'.1/((∏ i,∏ h,(h2 i h).1:ℕ):ℤ):ℤ):ℝ)/o.Y):ℂ)*(jv o.j (∏ i,(q' i).1):ℂ)*f (q28 o h2 v w' q')*∫ φ in q2i o.A0 o.L o.Y,eC (φ*(-((q21 w.1 w'.1/((∏ i,∏ h,(h2 i h).1:ℕ):ℤ):ℤ):ℝ)-(bQ q:ℝ)+(bQ q':ℝ)))):=by rw[kd,u1,zf]
    _ = _:=by dsimp only[q28];ring
. unfold q20;dsimp only[g];rw[qu (fun h=>hj h.2.1),qu hj];simp}
simp_rw[u2,<-qd];congr 1
have vs:∀ w' q',ga
    (fun φ=>eC (-φ*(bQ q:ℝ))*(q35 o G Q h2 v h0 φ w w'*(eC (φ*(bQ q':ℝ))*g w' q'*(ν_q q':ℂ))))
    (q2i o.A0 o.L o.Y):=fun w' q'=>
  ((by unfold eC;fun_prop:Continuous fun φ=>eC (-φ*(bQ q:ℝ))).mul
    ((hf w w').mul (((by unfold eC;fun_prop:Continuous fun φ=>eC (φ*(bQ q':ℝ))).mul continuous_const).mul continuous_const))).integrableOn_Icc.mono_set
    (h4.trans Set.Ico_subset_Icc_self)
have vc:∀ w',(∑ q':q1r o,∫ φ in q2i o.A0 o.L o.Y,eC (-φ*(bQ q:ℝ))*(q35 o G Q h2 v h0 φ w w'*(eC (φ*(bQ q':ℝ))*g w' q'*(ν_q q':ℂ))))=∫ φ in q2i o.A0 o.L o.Y,eC (-φ*(bQ q:ℝ))*(q35 o G Q h2 v h0 φ w w'*F_φ φ w'*(1:ℂ)):=fun w'=>by
  rw[<-q3a _ _ _ fun q' _=>vs w' q'];refine gp h3 fun φ _=>?_;dsimp only[F_φ];rw[wh,qd,qd]
simp_rw[vc]
rw[<-q3a qa (q2i o.A0 o.L o.Y) (fun w' φ=>eC (-φ*(bQ q:ℝ))*(q35 o G Q h2 v h0 φ w w'*F_φ φ w'*(1:ℂ)))
  (fun w' _=>((by unfold eC;fun_prop:Continuous fun φ=>eC (-φ*(bQ q:ℝ))).mul
    (((hf w w').mul (h8 w')).mul continuous_const)).integrableOn_Icc.mono_set
    (h4.trans Set.Ico_subset_Icc_self))]
refine gp h3 fun φ _=>?_;dsimp only[H,q0k];rw[qd];simp only[gl]}
 . rw[qu h5];exact qx fun t _=>by unfold q20;rw[qu (fun h=>h5 h.1),zn,zn]
have ji:∀ s:js o M0,s ∉ qa.image (fun p:q0l o × q1r o=>h1 p.1 p.2)->μ s*‖q0k μ (q20 o G Q lam h2 v h0) f s‖^2=0:=fun s hnot=>by{
have ct:¬ q2n o G Q lam h2 v h0 s:=fun hs=>hnot (vl.mpr ⟨(s.w,fun i=>s.active i (v5 o.J_aux)),qe _,by
    have k0:(fun i h=>s.active i h.castSucc)=h2:=qt Prod.fst hs.1;have up:s.inactive=v:=qt (fun x=>x.2.1) hs.1
    cases s with | mk sw sa si=>
      dsimp only[h1,q28] at k0 up ⊢;subst up;congr 1
      funext i;funext j;refine Fin.lastCases (by simp) (fun h=>by simp[<-k0]) j⟩)
have hz:q0k μ (q20 o G Q lam h2 v h0) f s=0:=qx fun t _=>by
  unfold q20;rw[qu (fun h=>ct h.1),zn,zn]
rw[hz,gr,sq,zn,zk]}
have ja:∀ w:q0l o,(∑ q:q1r o,‖q0k μ (q20 o G Q lam h2 v h0) f (h1 w q)‖^2*ν_q q)<=((8:ℝ)^o.k*o.Y)*∫ φ in q2i o.A0 o.L o.Y,‖H w φ‖^2:=fun w=>by{
let hg:ℝ->ℂ:=(q2i o.A0 o.L o.Y).indicator (H w);have va:ga hg (go (0:ℝ) 1):=((he w).integrableOn_Icc.mono_set Set.Ico_subset_Icc_self).indicator h3
have jt:(fun φ=>‖hg φ‖^2)=(q2i o.A0 o.L o.Y).indicator (fun φ=>‖H w φ‖^2):=
  funext fun φ=>by dsimp only[hg,Set.indicator];split_ifs <;> simp
have ug:ga (fun φ=>‖hg φ‖^2) (go (0:ℝ) 1):=by rw[jt];exact (((he w).norm.pow 2).integrableOn_Icc.mono_set Set.Ico_subset_Icc_self).indicator h3
have vi:∀ q,(∫ φ in q2i o.A0 o.L o.Y,eC (-φ*(bQ q:ℝ))*H w φ)=∫ φ in go (0:ℝ) 1,eC (-φ*(bQ q:ℝ))*hg φ:=fun q=>by{
have hn:(fun φ=>eC (-φ*(bQ q:ℝ))*hg φ)=(q2i o.A0 o.L o.Y).indicator (fun φ=>eC (-φ*(bQ q:ℝ))*H w φ):=
  funext fun φ=>by dsimp only[hg,Set.indicator];split_ifs <;> simp
rw[hn,MeasureTheory.setIntegral_indicator h3,Set.inter_eq_right.mpr h4]}
have jb:(∫ φ in go (0:ℝ) 1,‖hg φ‖^2)=∫ φ in q2i o.A0 o.L o.Y,‖H w φ‖^2:=(by rw[jt,MeasureTheory.setIntegral_indicator h3,Set.inter_eq_right.mpr h4]);have vu:=qnu bQ hw hg va ug;rw[jb] at vu
calc _ <=∑ q:q1r o,((8:ℝ)^o.k*o.Y)*‖∫ φ in go (0:ℝ) 1,eC (-φ*(bQ q:ℝ))*hg φ‖^2:=by{
refine qc fun q _=>?_;rw[hp w q,<-vi q]
by_cases h5:q2n o G Q lam h2 v h0 (h1 w q)
. rw[v8 h5]
  by_cases hy:jv o.j (∏ i:Fin o.k,(q i).1)=0
  . simp[hy];positivity
  {
have ab:(o.D/(d:ℝ))*jv o.j (∏ i:Fin o.k,(q i).1)<=1:=ff ((gm (wc.mpr hr)).mpr j2.1) (q1g _ _) (q2s _ _);simp only[vn,ve,vb,wi (nb o.D_pos (wc.mpr hr)),vz (q1g _ _),wi hY_pos]
have cv:(o.D/(d:ℝ)*jv o.j (∏ i:Fin o.k,(q i).1)*o.Y*‖∫ φ in q2i o.A0 o.L o.Y,eC (-φ*(bQ q:ℝ))*H w φ‖)^2<=o.Y^2*‖∫ φ in q2i o.A0 o.L o.Y,eC (-φ*(bQ q:ℝ))*H w φ‖^2:=by{
rw[b6,b6];have hn:(o.D/(d:ℝ)*jv o.j (∏ i:Fin o.k,(q i).1))^2<=1:=(by rw[sq];exact ff ab (qs (nb o.D_pos (wc.mpr hr)).le (q1g _ _)) ab);have bb:0<=o.Y^2*‖∫ φ in q2i o.A0 o.L o.Y,eC (-φ*(bQ q:ℝ))*H w φ‖^2:=(by positivity)
calc _ = (o.D/(d:ℝ)*jv o.j (∏ i:Fin o.k,(q i).1))^2*
       (o.Y^2*‖∫ φ in q2i o.A0 o.L o.Y,eC (-φ*(bQ q:ℝ))*H w φ‖^2):=by ring
   _ <=1*(o.Y^2*‖∫ φ in q2i o.A0 o.L o.Y,eC (-φ*(bQ q:ℝ))*H w φ‖^2):=q7 hn bb
   _ = _:=zf _}
calc _ <=(o.Y^2*‖∫ φ in q2i o.A0 o.L o.Y,eC (-φ*(bQ q:ℝ))*H w φ‖^2)*((8:ℝ)^o.k/o.Y):=
      ql cv (k2 q hy) (h6 q).le (by positivity)
 _ = (8:ℝ)^o.k*(o.Y^2/o.Y)*‖∫ φ in q2i o.A0 o.L o.Y,eC (-φ*(bQ q:ℝ))*H w φ‖^2:=by ring
 _ = ((8:ℝ)^o.k*o.Y)*‖∫ φ in q2i o.A0 o.L o.Y,eC (-φ*(bQ q:ℝ))*H w φ‖^2:=by rw[sq,mul_div_cancel_right₀ _ hY_pos.ne']}
. rw[qu h5,gr,sq,zn,zn];positivity}
  _ = ((8:ℝ)^o.k*o.Y)*∑ q,‖∫ φ in go (0:ℝ) 1,eC (-φ*(bQ q:ℝ))*hg φ‖^2:=(qd _ _ _).symm
  _ <=((8:ℝ)^o.k*o.Y)*∫ φ in q2i o.A0 o.L o.Y,‖H w φ‖^2:=q5 vu (by positivity)}
have hv:∀ w,ga (fun φ=>‖H w φ‖^2) (q2i o.A0 o.L o.Y):=fun w=>((he w).norm.pow 2).integrableOn_Icc.mono_set (h4.trans Set.Ico_subset_Icc_self);have ho:∀ w,ga (fun φ=>‖F_φ φ w‖^2) (q2i o.A0 o.L o.Y):=fun w=>((h8 w).norm.pow 2).integrableOn_Icc.mono_set (h4.trans Set.Ico_subset_Icc_self);have h7:∀ w,ga (fun φ=>‖F_φ φ w‖^2) (go (0:ℝ) 1):=fun w=>((h8 w).norm.pow 2).integrableOn_Icc.mono_set Set.Ico_subset_Icc_self
have v1:∀ w:q0l o,(∫ φ in go (0:ℝ) 1,‖F_φ φ w‖^2)<=((8:ℝ)^o.k/o.Y)*∑ q:q1r o,‖f (h1 w q)‖^2*ν_q q:=fun w=>by{
have w2:(∫ φ in go (0:ℝ) 1,‖F_φ φ w‖^2)=∑ q:q1r o,‖g w q*(ν_q q:ℂ)‖^2:=by{
have b0:(fun φ=>‖F_φ φ w‖^2)=fun φ=>‖∑ q,eC (φ*(bQ q:ℝ))*(g w q*(ν_q q:ℂ))‖^2:=
  funext fun φ=>qt (fun z:ℂ=>‖z‖^2) (q6 rfl fun q _=>w8 _ _ _)
rw[b0];exact qmj bQ hw (fun q=>g w q*(ν_q q:ℂ))}
rw[w2,qd];refine qc fun q _=>?_;rw[vn,ve,vb,wi (h6 q),b6];dsimp only[g]
by_cases h5:q2n o G Q lam h2 v h0 (h1 w q)
. rw[v8 h5]
  by_cases hy:jv o.j (∏ i:Fin o.k,(q i).1)=0
  . simp[hy];exact qs (by positivity) (qs (z4 _) (h6 q).le)
  {
rw[vn,ve,vb,vz (q1g _ _),b6]
have w0:jv o.j (∏ i:Fin o.k,(q i).1)^2<=1:=by nlinarith [q1g o.j (∏ i:Fin o.k,(q i).1),q2s o.j (∏ i:Fin o.k,(q i).1)]
have hn:jv o.j (∏ i:Fin o.k,(q i).1)^2*‖f (h1 w q)‖^2*ν_q q^2<=1*‖f (h1 w q)‖^2*(ν_q q*((8:ℝ)^o.k/o.Y)):=ql (q7 w0 (z4 _))
    (by rw[sq];exact q5 (k2 q hy) (h6 q).le) (z4 _) (by positivity)
linarith}
. rw[qu h5,gr,sq,zn,zn];exact qs (by positivity) (qs (z4 _) (h6 q).le)}
calc q1k μ (q0k μ (q20 o G Q lam h2 v h0) f)
   = ∑ w:q0l o,∑ q:q1r o,(q1a o h2 v*ν_q q)*‖q0k μ (q20 o G Q lam h2 v h0) f (h1 w q)‖^2:=by{
unfold q1k;rw[<-bj (Finset.subset_univ _) (fun s _ hs=>ji s hs),ba (fun _ _ _ _ h=>ha h),yq];exact q6 rfl fun w _=>q6 rfl fun q _=>by rw[hb w q]}
 _ = q1a o h2 v*∑ w,∑ q,‖q0k μ (q20 o G Q lam h2 v h0) f (h1 w q)‖^2*ν_q q:=by{
rw[qd];refine q6 rfl fun w _=>?_;rw[qd];exact q6 rfl fun q _=>by ring}
 _ <=q1a o h2 v*∑ w,((8:ℝ)^o.k*o.Y)*∫ φ in q2i o.A0 o.L o.Y,‖H w φ‖^2:=q5 (qc fun w _=>ja w) h9.le
 _ = q1a o h2 v*((8:ℝ)^o.k*o.Y)*∫ φ in q2i o.A0 o.L o.Y,∑ w,‖H w φ‖^2:=by rw[<-qd,<-q3a _ _ _ fun w _=>hv w];ring
 _ <=q1a o h2 v*((8:ℝ)^o.k*o.Y)*∫ φ in q2i o.A0 o.L o.Y,(5123*B_unif)^2*∑ w,‖F_φ φ w‖^2:=by{
refine q5 ?_ (by positivity)
refine bm (q40 _ _ _ fun w _=>hv w)
  ((q40 _ _ _ fun w _=>ho w).const_mul _) h3 fun φ hφ=>?_
have w1:=(qlr o G Q h2 v h0 vt hY_big j2 hφ).2 (F_φ φ);unfold q1k at w1;simp_rw[zf] at w1;exact w1}
 _ = q1a o h2 v*((8:ℝ)^o.k*o.Y)*(5123*B_unif)^2*∫ φ in q2i o.A0 o.L o.Y,∑ w,‖F_φ φ w‖^2:=by rw[wf];ring
 _ <=q1a o h2 v*((8:ℝ)^o.k*o.Y)*(5123*B_unif)^2*∫ φ in go (0:ℝ) 1,∑ w,‖F_φ φ w‖^2:=by{
refine q5 ?_ (by positivity)
exact MeasureTheory.setIntegral_mono_set (q40 _ _ _ fun w _=>h7 w)
  (qn fun φ=>qw fun _ _=>z4 _) (qn h4)}
 _ = q1a o h2 v*((8:ℝ)^o.k*o.Y)*(5123*B_unif)^2*∑ w,∫ φ in go (0:ℝ) 1,‖F_φ φ w‖^2:=by rw[q3a _ _ _ fun w _=>h7 w]
 _ <=q1a o h2 v*((8:ℝ)^o.k*o.Y)*(5123*B_unif)^2*∑ w,((8:ℝ)^o.k/o.Y)*∑ q,‖f (h1 w q)‖^2*ν_q q:=
     q5 (qc fun w _=>v1 w) (by positivity)
 _ = ((8:ℝ)^o.k*(5123*B_unif))^2*∑ w,∑ q,μ (h1 w q)*‖f (h1 w q)‖^2:=by{
rw[<-qd]
have v3:q1a o h2 v*∑ w,∑ q,‖f (h1 w q)‖^2*ν_q q=∑ w,∑ q,μ (h1 w q)*‖f (h1 w q)‖^2:=by
  rw[qd];refine q6 rfl fun w _=>?_;rw[qd];exact q6 rfl fun q _=>by rw[hb w q];ring
calc _ = ((8:ℝ)^o.k*o.Y*(5123*B_unif)^2*((8:ℝ)^o.k/o.Y))*
       (q1a o h2 v*∑ w,∑ q,‖f (h1 w q)‖^2*ν_q q):=by ring
  _ = _:=by rw[v3];field_simp [hY_pos.ne']}
 _ <=B_big^2*q1k μ f:=by{
have b4:(∑ w,∑ q,μ (h1 w q)*‖f (h1 w q)‖^2)<=q1k μ f:=by
  unfold q1k;rw[<-ur (f:=fun w q=>μ (h1 w q)*‖f (h1 w q)‖^2),← ba (f:=fun s=>μ s*‖f s‖^2) (g:=fun p:q0l o × q1r o=>h1 p.1 p.2) (fun _ _ _ _ h=>ha h)];exact nw fun s=>qs (wv s) (z4 _)
exact ql (qp (qs (by positivity) (qs (by norm_num) hu)) j1 2) b4
  (qw fun _ _=>qw fun _ _=>qs (wv _) (z4 _)) (z4 _)}}
 {
refine ⟨hd,fun f=>?_⟩
have hz:q20 o G Q lam h2 v h0=fun _ _=>0:=funext fun s=>funext fun t=>by
 unfold q20 q2n;exact qu (fun h=>j2 ⟨h.1.2.2.2.2.1,h.1.2.2.2.2.2⟩)
rw[hz];unfold q1k q0k;simp only[zn,cp,gr,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,zero_pow,zk];exact qs (z4 _) (q3z wv f)}
private lemma qgy (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
   (lam:Fin l.k->ℝ) {M0:ℕ}
   (h1:q5b l) (o:q4e l M0) (h4:q67 l)
   (hb:1<=l.L^l.A0) (hd:1<=l.Y)
   (s:js l M0) (h6:q2n l G Q lam h1 o h4 s)
   (q':q1r l) :
   (∑ w':q0l l,‖q20 l G Q lam h1 o h4 s (q28 l h1 o w' q')‖*jz l.P (ju l) (q28 l h1 o w' q'))<=
   (17+1496*(l.L^l.A0)^3)*(∏ i:Fin l.k,q00 l.P i (q' i).1):=by
 let d:ℕ:=∏ i:Fin l.k,∏ h:Fin l.J_aux,(h1 i h).1;have h2:0< d:=vp fun i _=>vp fun h _=>(l.P.prime_mem i _ (h1 i h).2).pos
 have v:0< q1a l h1 o:=b9
   (vp fun _ _=>vp fun _ _=>q1e _ _ _)
   (vp fun i _=>b9 (by have:=dj (o i).1.1;positivity)
    (vp fun _ _=>q1e _ _ _))
 let h3:ℝ:=∏ i:Fin l.k,q00 l.P i (q' i).1;have z:0< h3:=vp fun _ _=>q1e _ _ _
 have h5:∀ w':q0l l,jz l.P (ju l) (q28 l h1 o w' q')=q1a l h1 o*h3:=fun w'=>by
   unfold jz q1a q28;dsimp only[h3];simp_rw[kx,Fin.snoc_castSucc,Fin.snoc_last,zi];ring
 let a:=∏ i:Fin l.k,(q' i).1;let b:=∏ i:Fin l.k,(s.active i (v5 l.J_aux)).1
 by_cases h8:jv l.j a≠0/\jv l.j b≠0
 {
calc _ <=(∑ w':q0l l,if q0m l G Q w'.1/\((d:ℕ):ℤ) ∣ q21 s.w.1 w'.1 then ‖q2k l.b l.A0 l.L l.Y (q21 s.w.1 w'.1/(d:ℤ)) (a:ℤ) (b:ℤ)‖ else 0)*h3:=by{
rw[vj];refine qc fun w' _=>?_;rw[h5 w'];unfold q20;dsimp only;split_ifs with hc1 hc2
. dsimp only[d] at h2;simp only[q28,Fin.snoc_last,vn,ve,vb,wi (px.mpr v),wi (nb l.D_pos (wc.mpr h2)),vz (q1g _ _),<-d4];have h9:(l.D/(d:ℝ))*jv l.j a*jv l.j b<=1:=ff (ff ((gm (wc.mpr h2)).mpr h6.2.2.2.2.1) (q1g _ _) (q2s _ _)) (q1g _ _) (q2s _ _);have h7:(1/q1a l h1 o)*(l.D/(d:ℝ))*jv l.j a*jv l.j b*‖q2k l.b l.A0 l.L l.Y (q21 s.w.1 w'.1/(d:ℤ)) (a:ℤ) (b:ℤ)‖*(q1a l h1 o*h3)=((l.D/(d:ℝ))*jv l.j a*jv l.j b)*(‖q2k l.b l.A0 l.L l.Y (q21 s.w.1 w'.1/(d:ℤ)) (a:ℤ) (b:ℤ)‖*h3):=(by field_simp [v.ne']);dsimp only[d,a,b] at h7 h9 ⊢;rw[h7];exact (q7 h9 (qs (v7 _) z.le)).trans_eq (zf _)
. exact cy ⟨hc1.2.1.2.2.1,hc1.2.2⟩ hc2
. rw[gr,zn];exact qs (v7 _) z.le
. rw[gr,zn,zn]}
 _ <=(17+1496*(l.L^l.A0)^3)*h3:=q7 (qgm l G Q hb hd s.w d a b h6.2.2.1 h2 h8.1 h8.2) z.le}
 {
have hz:∀ w',‖q20 l G Q lam h1 o h4 s (q28 l h1 o w' q')‖*jz l.P (ju l) (q28 l h1 o w' q')=0:=fun w'=>by{
unfold q20;dsimp only;split_ifs with hc
. simp only[q28,Fin.snoc_last];rw[not_and_or,not_not,not_not] at h8
  rcases h8 with h0 | h0
  . dsimp only[a] at h0;simp[h0]
  . dsimp only[b] at h0;simp[h0]
. simp}
simp_rw[hz,cp];exact qs (by positivity) z.le}
private lemma qku (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin l.k->ℝ) {M0:ℕ} {h3:ℝ}
  (h0:q5b l) (v:q4e l M0) (o:q67 l)
  (ji:1<=l.L^l.A0) (u3:1<=l.Y)
  (hy:0< h3) (hw:∀ (i:Fin l.k) (p:q01 l.P i),h3<=(p.1:ℝ))
  (j1:∀ i:Fin l.k,(1/8:ℝ)<=l.P.V i) :
  q0x (jz l.P (ju l))
    (q2j l G Q lam h0 v o)
    ((l.k:ℝ)*(8/h3)*(17+1496*(l.L^l.A0)^3)):=by
 let μ:=jz (J:=l.J_aux) (M0:=M0) l.P (ju l);have kd:=q29 (J:=l.J_aux) (M0:=M0) l.P (ju l);set d:ℕ:=∏ i:Fin l.k,∏ h:Fin l.J_aux,(h0 i h).1;have u1:0< d:=vp fun i _=>vp fun h _=>(l.P.prime_mem i _ (h0 i h).2).pos
 have j0:0< q1a l h0 v:=b9
  (vp fun _ _=>vp fun _ _=>q1e _ _ _)
  (vp fun i _=>b9 (by have:=dj (v i).1.1;positivity)
    (vp fun _ _=>q1e _ _ _))
 let z:=q28 l h0 v;let ν_q (q:q1r l):ℝ:=∏ i:Fin l.k,q00 l.P i (q i).1;have h9:∀ q,0< ν_q q:=fun q=>vp fun _ _=>q1e _ _ _
 have jb:∀ w q,μ (z w q)=q1a l h0 v*ν_q q:=fun w q=>by
  dsimp only[μ,q1a,ν_q,z,q28];unfold jz;simp_rw[kx,Fin.snoc_castSucc,Fin.snoc_last,zi];ring
 have hl:Function.Injective (fun p:q0l l × q1r l=>z p.1 p.2):=fun p1 p2 h=>yk (qt LifetimeState.w h) (funext fun i=>by
    simpa[z,q28,Fin.snoc_last] using congrFun (congrFun (qt LifetimeState.active h) i) (v5 l.J_aux))
 have h6:∀ s t:js l M0,starRingEnd ℂ (q2j l G Q lam h0 v o t s)=q2j l G Q lam h0 v o s t:=fun s t=>by{
unfold q2j q20;have h4:(∃ i:Fin l.k,t.active i (v5 l.J_aux)=s.active i (v5 l.J_aux))<->(∃ i:Fin l.k,s.active i (v5 l.J_aux)=t.active i (v5 l.J_aux)):=exists_congr fun _=>eq_comm;have h7:q21 t.w.1 s.w.1=-q21 s.w.1 t.w.1:=by unfold q21;ring
have h8:(((d:ℕ):ℤ) ∣ q21 t.w.1 s.w.1)<->(((d:ℕ):ℤ) ∣ q21 s.w.1 t.w.1):=by rw[h7,dvd_neg]
by_cases hd:∃ i:Fin l.k,s.active i (v5 l.J_aux)=t.active i (v5 l.J_aux)
. rw[v8 (h4.mpr hd),v8 hd]
  by_cases hc:q2n l G Q lam h0 v o s/\q2n l G Q lam h0 v o t/\((d:ℕ):ℤ) ∣ q21 s.w.1 t.w.1
  {
rw[v8 ⟨hc.2.1,hc.1,h8.mpr hc.2.2⟩,v8 hc];set a:=∏ i:Fin l.k,(t.active i (v5 l.J_aux)).1;set b:=∏ i:Fin l.k,(s.active i (v5 l.J_aux)).1
by_cases ha:jv l.j a=0
. simp[ha]
. by_cases hb:jv l.j b=0
  . simp[hb]
  {
have jt:=q0v ha;have k0:=q0v hb
have hj:q21 t.w.1 s.w.1/(d:ℤ)=-(q21 s.w.1 t.w.1/(d:ℤ)):=(by rw[h7];exact Int.neg_ediv_of_dvd hc.2.2);rw[hj];simp only[dd,Complex.conj_ofReal]
rw[q9l l.b (A0:=l.A0) (L:=l.L) l.Y_pos (t:=q21 s.w.1 t.w.1/(d:ℤ))
 (by exact_mod_cast jt.2.1.le) (by exact_mod_cast jt.2.2.le)
 (by exact_mod_cast k0.2.1.le) (by exact_mod_cast k0.2.2.le)];ring}}
  . rw[qu (fun h=>hc ⟨h.2.1,h.1,h8.mp h.2.2⟩),qu hc,map_zero]
. rw[qu (mt h4.mp hd),qu hd,map_zero]}
 have h5:∀ s:js l M0,q3j μ (q2j l G Q lam h0 v o) s<=(l.k:ℝ)*(8/h3)*(17+1496*(l.L^l.A0)^3):=fun s=>by{
by_cases j2:q2n l G Q lam h0 v o s
. have ja:∀ t:js l M0,t ∉ qa.image (fun p:q0l l × q1r l=>z p.1 p.2)->‖q2j l G Q lam h0 v o s t‖*μ t=0:=fun t hnot=>by
    unfold q2j q20;dsimp only
    have ug:¬ q2n l G Q lam h0 v o t:=fun ht=>hnot (vl.mpr ⟨(t.w,fun i=>t.active i (v5 l.J_aux)),qe _,by
        have hg:(fun i h=>t.active i h.castSucc)=h0:=qt Prod.fst ht.1;have hq:t.inactive=v:=qt (fun x=>x.2.1) ht.1
        cases t with | mk tw ta ti=>
         dsimp only[z,q28] at hg hq ⊢;subst hq;congr 1
         funext i;funext j;refine Fin.lastCases (by simp) (fun h=>by simp[<-hg]) j⟩)
    split_ifs with h1 h2
    . exact cy h2.2.1 ug
    . simp
    . simp
  unfold q3j;rw[<-bj (Finset.subset_univ _) (fun t _ ht=>ja t ht),ba (fun _ _ _ _ h=>hl h),yq,qo];have hf:∀ q':q1r l,(∑ w':q0l l,‖q20 l G Q lam h0 v o s (z w' q')‖*μ (z w' q'))<=(17+1496*(l.L^l.A0)^3)*ν_q q':=fun q'=>qgy l G Q lam h0 v o ji u3 s j2 q'
  have hm:∀ q':q1r l,(∑ w':q0l l,‖q2j l G Q lam h0 v o s (z w' q')‖*μ (z w' q'))<=(∑ i0:Fin l.k,if q' i0=s.active i0 (v5 l.J_aux) then (1:ℝ) else 0)*((17+1496*(l.L^l.A0)^3)*ν_q q'):=fun q'=>by{
by_cases hd:∃ i0:Fin l.k,s.active i0 (v5 l.J_aux)=q' i0
. obtain ⟨i0,uf⟩:=hd
  have k1:(1:ℝ)<=∑ i:Fin l.k,if q' i=s.active i (v5 l.J_aux) then (1:ℝ) else 0:=by{
have u2:=gn (f:=fun i:Fin l.k=>if q' i=s.active i (v5 l.J_aux) then (1:ℝ) else 0)
 (fun _ _=>by split_ifs <;> positivity) (qe i0)
simpa[uf.symm] using u2}
  have hr:(∑ w':q0l l,‖q2j l G Q lam h0 v o s (z w' q')‖*μ (z w' q'))<=(17+1496*(l.L^l.A0)^3)*ν_q q':=
    (qc fun w' _=>by unfold q2j;split_ifs;exact zo;rw[gr,zn];exact qs (v7 _) (kd _)).trans (hf q')
  calc _ <=1*((17+1496*(l.L^l.A0)^3)*ν_q q'):=by rw[zf];exact hr
    _ <=_:=q7 k1 (qs (by positivity) (h9 q').le)
. have hz:∀ w',‖q2j l G Q lam h0 v o s (z w' q')‖*μ (z w' q')=0:=fun w'=>by
    unfold q2j;simp only[z,q28,Fin.snoc_last];rw[qu hd,gr,zn]
  simp_rw[hz,cp];exact qs (qw fun _ _=>by split_ifs <;> positivity) (qs (by positivity) (h9 q').le)}
  calc (∑ q',∑ w',‖q2j l G Q lam h0 v o s (z w' q')‖*μ (z w' q'))
      <= ∑ q',(∑ i0:Fin l.k,if q' i0=s.active i0 (v5 l.J_aux) then (1:ℝ) else 0)*((17+1496*(l.L^l.A0)^3)*ν_q q'):=qc fun q' _=>hm q'
    _ = (17+1496*(l.L^l.A0)^3)*∑ i0:Fin l.k,∑ q':q1r l,(if q' i0=s.active i0 (v5 l.J_aux) then (1:ℝ) else 0)*ν_q q':=by{
simp_rw[vj];rw[qo,qd];refine q6 rfl fun i0 _=>?_;rw[qd];exact q6 rfl fun q' _=>by ring}
    _ <=(17+1496*(l.L^l.A0)^3)*∑ _i0:Fin l.k,(8/h3):=by{
refine q5 (qc fun i0 _=>?_) (by positivity)
have k2:(∑ q':q1r l,(if q' i0=s.active i0 (v5 l.J_aux) then (1:ℝ) else 0)*ν_q q')=∑ q':q1r l,∏ i:Fin l.k,if i=i0 then (if (q' i).1=(s.active i0 (v5 l.J_aux)).1 then q00 l.P i (q' i).1 else 0) else q00 l.P i (q' i).1:=q6 rfl fun q' _=>by{
dsimp only[ν_q]
conv_lhs=>rw[<-dw qa (fun i=>q00 l.P i (q' i).1) (qe i0)]
conv_rhs=>rw[<-dw qa _ (qe i0)]
rw[v8 rfl]
have hu:(∏ i∈qa.erase i0,if i=i0 then (if (q' i).1=(s.active i0 (v5 l.J_aux)).1 then q00 l.P i (q' i).1 else 0) else q00 l.P i (q' i).1)=∏ i∈qa.erase i0,q00 l.P i (q' i).1:=
 vx rfl fun i hi=>by rw[qu (un hi)]
rw[hu];simp only[<-ee];split_ifs <;> ring}
rw[k2,<-dl (fun i (p:q01 l.P i)=>if i=i0 then (if p.1=(s.active i0 (v5 l.J_aux)).1 then q00 l.P i p.1 else 0) else q00 l.P i p.1),← dw qa _ (qe i0)];have ho:(∑ p:q01 l.P i0,if i0=i0 then (if p.1=(s.active i0 (v5 l.J_aux)).1 then q00 l.P i0 p.1 else 0) else q00 l.P i0 p.1)=q00 l.P i0 (s.active i0 (v5 l.J_aux)).1:=(by simp only[↓reduceIte,<-ee,rk,qe])
have hv:q00 l.P i0 (s.active i0 (v5 l.J_aux)).1<=8/h3:=by
 unfold q00;have hV:=l.P.V_pos i0;have hp:=hw i0 (s.active i0 (v5 l.J_aux));rw[gs (by positivity) hy];nlinarith [j1 i0]
have hn:(∏ i∈qa.erase i0,∑ p:q01 l.P i,if i=i0 then (if p.1=(s.active i0 (v5 l.J_aux)).1 then q00 l.P i p.1 else 0) else q00 l.P i p.1)<=1:=(q1q _ _ _ (fun i _=>qw fun p _=>by
  have:=q1e l.P i p.1;split_ifs <;> positivity) fun i hi=>by
   simp_rw[qu (un hi)]
   rw[bv (l.P.pool i) (fun p=>q00 l.P i p)];exact q86 l.P i).trans_eq mb
rw[ho]
exact (ql hv hn (zt fun i _=>qw fun p _=>by
 have:=q1e l.P i p.1;split_ifs <;> positivity) (by positivity)).trans_eq (wh _)}
    _ = (l.k:ℝ)*(8/h3)*(17+1496*(l.L^l.A0)^3):=by rw[qz,wj,wn,w4];ring
. unfold q3j;exact (qx fun t _=>by unfold q2j q20;split_ifs <;> simp_all).le.trans (by positivity)}
 have he:∀ t:js l M0,q98 μ (q2j l G Q lam h0 v o) t<=(l.k:ℝ)*(8/h3)*(17+1496*(l.L^l.A0)^3):=fun t=>by{
have heq:q98 μ (q2j l G Q lam h0 v o) t=q3j μ (q2j l G Q lam h0 v o) t:=by
  unfold q98 q3j;exact q6 rfl fun s _=>by rw[<-h6 t s,kc]
rw[heq];exact h5 t}
 simpa[ad (by positivity:0<=(l.k:ℝ)*(8/h3)*(17+1496*(l.L^l.A0)^3))] using
  q4d kd (q2j l G Q lam h0 v o) (by positivity) (by positivity) h5 he
lemma qls (o:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin o.k->ℝ) {M0:ℕ} {h5:ℝ}
  (he:1<=o.L^o.A0) (hY_big:4*(o.L^o.A0)^5<=o.Y)
  (hq:0< h5) (hp:∀ (i:Fin o.k) (p:q01 o.P i),h5<=(p.1:ℝ))
  (hf:∀ i:Fin o.k,(1/8:ℝ)<=o.P.V i) :
  q0x (jz o.P (ju o)) (q7w o G Q lam (M0:=M0))
    ((3*(10:ℝ)^(18:ℕ))*(8:ℝ)^o.k*o.b.C_hat*(1+q3 (o.Y+1))/o.L^o.A0+(o.k:ℝ)*(8/h5)*(17+1496*(o.L^o.A0)^3)):=by
 let μ:=jz (J:=o.J_aux) (M0:=M0) o.P (ju o);have u3:=q29 (J:=o.J_aux) (M0:=M0) o.P (ju o);have uf:1<=o.Y:=by have : (1:ℝ)<=(o.L^o.A0)^5:=gi he;linarith
 suffices hcore:q0x μ (q1s o.P (ju o) (q05 o G Q lam) ∅ ∅)
    ((3*(10:ℝ)^(18:ℕ))*(8:ℝ)^o.k*o.b.C_hat*(1+q3 (o.Y+1))/o.L^o.A0+(o.k:ℝ)*(8/h5)*(17+1496*(o.L^o.A0)^3)) by
  have hU:=qhq o M0;unfold q7w q23;simpa[zf,wh] using qkf hU (qkf hcore hU)
 let K0:=q1s (M0:=M0) o.P (ju o) (q05 o G Q lam (M0:=M0)) ∅ ∅
 have j1:∀ s t:js o M0,K0 s t≠0->q4w o M0 s=q4w o M0 t:=fun s t hne=>by{
unfold K0 q1s at hne
by_cases hc:q0p s/\q0p t/\∀ (i:Fin o.k) (h:Fin o.J_aux),s.active i h.castSucc=t.active i h.castSucc
. rw[v8 hc] at hne;dsimp only at hne;have h8:q05 o G Q lam s t≠0:=left_ne_zero_of_mul hne
  have hw:(∏ i:Fin o.k,q09 o.P i (decide (i∈(∅:Finset (Fin o.k)))) (decide (i∈(∅:Finset (Fin o.k)))) (s.inactive i) (t.inactive i) (s.active i (v5 o.J_aux)) (t.active i (v5 o.J_aux)) (q04 (s.active i (v5 o.J_aux)).1 s.w.1).1 (q04 (t.active i (v5 o.J_aux)).1 t.w.1).1)≠0:=fun hz=>
    hne (by rw[hz,zk,zero_div,fm,zk])
  have hn:s.inactive=t.inactive:=funext fun i=>by
    by_contra hne_i;exact hw (ca (qe i) (by simp[q09,hne_i]))
  have hl:(fun (i:Fin o.k) (h:Fin o.J_aux)=>s.active i h.castSucc)=(fun (i:Fin o.k) (h:Fin o.J_aux)=>t.active i h.castSucc):=
    funext fun i=>funext fun h=>hc.2.2 i h
  have k0:((∏ i:Fin o.k,∏ h:Fin o.J_aux,(s.active i h.castSucc).1:ℕ):ℤ) ∣ q21 s.w.1 t.w.1:=by
    unfold q05 q4s at h8;dsimp only at h8;by_contra hnd;apply h8;rw[qu (fun h=>hnd h.2.2.2.2.2.2.2)]
  have hm:(fun (i:Fin o.k) (h:Fin o.J_aux)=>(q04 (s.active i h.castSucc).1 s.w.1).1)=(fun (i:Fin o.k) (h:Fin o.J_aux)=>(q04 (t.active i h.castSucc).1 t.w.1).1):=funext fun i=>funext fun h=>by
    rw[<-hc.2.2 i h];have z:=o.P.prime_mem i _ (s.active i h.castSucc).2;have ho:((s.active i h.castSucc).1:ℤ) ∣ q21 s.w.1 t.w.1:=(yz.mpr ((vr (fun h0:Fin o.J_aux=>(s.active i h0.castSucc).1) (qe h)).trans (vr (fun i0:Fin o.k=>∏ h0:Fin o.J_aux,(s.active i0 h0.castSucc).1) (qe i)))).trans k0;exact qt Fin.val ((q9e z (q6v (q4.mp s.w.2).2 z) (q6v (q4.mp t.w.2).2 z)).mpr ho)
  exact yk hl (yk hn hm)
. rw[qu hc] at hne;exact cy rfl hne}
 have j0:0<=(3*(10:ℝ)^(18:ℕ))*(8:ℝ)^o.k*o.b.C_hat*(1+q3 (o.Y+1))/o.L^o.A0+(o.k:ℝ)*(8/h5)*(17+1496*(o.L^o.A0)^3):=by
  have:=w7 (by linarith:(1:ℝ)<=o.Y+1);have:=o.b.hC_hat;positivity
 refine qf3 u3 (q4w o M0) K0 j0 j1 fun bkey=>?_
 rcases bkey with ⟨pre,inact,ℓ_pre⟩
 have h9:0< q1a o pre inact:=b9
  (vp fun _ _=>vp fun _ _=>q1e _ _ _)
  (vp fun i _=>b9 (by have:=dj (inact i).1.1;positivity)
    (vp fun _ _=>q1e _ _ _))
 have hd:qeu (q4w o M0) (pre,inact,ℓ_pre) K0=fun s t=>q20 o G Q lam pre inact ℓ_pre s t-q2j o G Q lam pre inact ℓ_pre s t:=
  funext fun s=>funext fun t=>by{
have ha:qeu (q4w o M0) (pre,inact,ℓ_pre) K0 s t=if q4w o M0 s=(pre,inact,ℓ_pre)/\q4w o M0 t=(pre,inact,ℓ_pre)/\q0p s/\q0p t then ((1/q1a o pre inact:ℝ):ℂ)*q05 o G Q lam s t else 0:=by{
unfold qeu K0 q1s
by_cases h1:q4w o M0 s=(pre,inact,ℓ_pre)/\q4w o M0 t=(pre,inact,ℓ_pre)
. rw[v8 h1];have h3:(fun i h=>s.active i h.castSucc)=pre:=qt Prod.fst h1.1;have hr:(fun i h=>t.active i h.castSucc)=pre:=qt Prod.fst h1.2;have j2:∀ i,s.inactive i=inact i:=congrFun (qt (fun x=>x.2.1) h1.1);have ja:∀ i,t.inactive i=inact i:=congrFun (qt (fun x=>x.2.1) h1.2)
  by_cases h2:q0p s/\q0p t
  {
rw[v8 ⟨h2.1,h2.2,fun i h=>(congrFun (congrFun h3 i) h).trans (congrFun (congrFun hr i) h).symm⟩,v8 ⟨h1.1,h1.2,h2.1,h2.2⟩];dsimp only
have h7:∀ u:js o M0,q4w o M0 u=(pre,inact,ℓ_pre)->μ u=q1a o pre inact*∏ i:Fin o.k,q00 o.P i (u.active i (v5 o.J_aux)).1:=fun u hu=>by{
have k2:∀ i h,u.active i h.castSucc=pre i h:=fun i h=>congrFun (congrFun (qt Prod.fst hu) i) h;have k1:∀ i,u.inactive i=inact i:=congrFun (qt (fun x=>x.2.1) hu);dsimp only[μ,q1a];unfold jz
have ji:(∏ i:Fin o.k,∏ h:Fin (o.J_aux+1),q00 o.P i (u.active i h).1)=(∏ i:Fin o.k,∏ h:Fin o.J_aux,q00 o.P i (pre i h).1)*(∏ i:Fin o.k,q00 o.P i (u.active i (v5 o.J_aux)).1):=by
 simp_rw[kx,zi];congr 1;exact vx rfl fun i _=>vx rfl fun h _=>by rw[k2 i h]
have ug:(∏ i:Fin o.k,(1/((u.inactive i).1.1.factorial:ℝ))*∏ l:Fin (u.inactive i).1.1,q00 o.P i ((u.inactive i).2 l).1.1)=∏ i:Fin o.k,(1/((inact i).1.1.factorial:ℝ))*∏ l:Fin (inact i).1.1,q00 o.P i ((inact i).2 l).1.1:=
 vx rfl fun i _=>by rw[k1 i]
rw[zi,ji,ug];ring}
have hy:∀ i:Fin o.k,q09 o.P i (decide (i∈(∅:Finset (Fin o.k))))
  (decide (i∈(∅:Finset (Fin o.k)))) (s.inactive i) (t.inactive i)
  (s.active i (v5 o.J_aux)) (t.active i (v5 o.J_aux))
  (q04 (s.active i (v5 o.J_aux)).1 s.w.1).1
  (q04 (t.active i (v5 o.J_aux)).1 t.w.1).1=
  q00 o.P i (s.active i (v5 o.J_aux)).1*
  q00 o.P i (t.active i (v5 o.J_aux)).1*
  ((1/((inact i).1.1.factorial:ℝ))*∏ l:Fin (inact i).1.1,q00 o.P i ((inact i).2 l).1.1):=fun i=>by
 have u1:=j2 i;have u2:=ja i;generalize s.inactive i=xi at u1 ⊢;subst u1;generalize t.inactive i=yi at u2 ⊢;subst u2;simp only[Finset.notMem_empty,decide_false,q09,↓reduceIte];ring
have hv:(∏ i:Fin o.k,q09 o.P i (decide (i∈(∅:Finset (Fin o.k)))) (decide (i∈(∅:Finset (Fin o.k)))) (s.inactive i) (t.inactive i) (s.active i (v5 o.J_aux)) (t.active i (v5 o.J_aux)) (q04 (s.active i (v5 o.J_aux)).1 s.w.1).1 (q04 (t.active i (v5 o.J_aux)).1 t.w.1).1)=(∏ i:Fin o.k,q00 o.P i (s.active i (v5 o.J_aux)).1)*(∏ i:Fin o.k,q00 o.P i (t.active i (v5 o.J_aux)).1)*(∏ i:Fin o.k,(1/((inact i).1.1.factorial:ℝ))*∏ l:Fin (inact i).1.1,q00 o.P i ((inact i).2 l).1.1):=by rw[vx rfl fun i _=>hy i,zi,zi]
have kd:(∏ i:Fin o.k,∏ h:Fin o.J_aux,q00 o.P i (s.active i h.castSucc).1)*(∏ i:Fin o.k,q09 o.P i (decide (i∈(∅:Finset (Fin o.k)))) (decide (i∈(∅:Finset (Fin o.k)))) (s.inactive i) (t.inactive i) (s.active i (v5 o.J_aux)) (t.active i (v5 o.J_aux)) (q04 (s.active i (v5 o.J_aux)).1 s.w.1).1 (q04 (t.active i (v5 o.J_aux)).1 t.w.1).1)/(μ s*μ t)=1/q1a o pre inact:=by
 have ht:(∏ i:Fin o.k,∏ h:Fin o.J_aux,q00 o.P i (s.active i h.castSucc).1)=∏ i:Fin o.k,∏ h:Fin o.J_aux,q00 o.P i (pre i h).1:=
  vx rfl fun i _=>vx rfl fun h _=>by rw[congrFun (congrFun h3 i) h]
 rw[ht,hv,h7 s h1.1,h7 t h1.2];have up:0< ∏ i:Fin o.k,q00 o.P i (s.active i (v5 o.J_aux)).1:=vp fun _ _=>q1e _ _ _;have uv:0< ∏ i:Fin o.k,q00 o.P i (t.active i (v5 o.J_aux)).1:=vp fun _ _=>q1e _ _ _;dsimp only[q1a];field_simp [h9.ne',up.ne',uv.ne']
rw[show jz o.P (ju o) s=μ s from rfl,
  show jz o.P (ju o) t=μ t from rfl,kd,wy]}
  . rw[qu (fun h=>h2 ⟨h.1,h.2.1⟩),qu (fun h=>h2 ⟨h.2.2.1,h.2.2.2⟩)]
. rw[qu h1,qu (fun h=>h1 ⟨h.1,h.2.1⟩)]}
rw[ha]
by_cases h1:q4w o M0 s=(pre,inact,ℓ_pre)/\q4w o M0 t=(pre,inact,ℓ_pre)/\q0p s/\q0p t
. rw[v8 h1];unfold q2j q20 q2n q05 q4s;dsimp only
  have jt:(∏ i:Fin o.k,∏ h:Fin o.J_aux,(s.active i h.castSucc).1)=∏ i:Fin o.k,∏ h:Fin o.J_aux,(pre i h).1:=by
    have h3:(fun i h=>s.active i h.castSucc)=pre:=qt Prod.fst h1.1;exact vx rfl fun i _=>vx rfl fun h _=>qt Subtype.val (congrFun (congrFun h3 i) h)
  rw[jt]
  by_cases h4:∃ i:Fin o.k,s.active i (v5 o.J_aux)=t.active i (v5 o.J_aux)
  . rw[v8 h4,ks];have hj:¬ ∀ i:Fin o.k,s.active i (v5 o.J_aux)≠t.active i (v5 o.J_aux):=(by push Not;exact h4);rw[qu (fun h=>hj h.2.2.2.2.1),zk]
  {
rw[qu h4,sub_zero]
have hg:∀ i:Fin o.k,s.active i (v5 o.J_aux)≠t.active i (v5 o.J_aux):=(by push Not at h4;exact h4);set d:=∏ i:Fin o.k,∏ h:Fin o.J_aux,(pre i h).1
by_cases v:q0m o G Q s.w.1/\q0m o G Q t.w.1/\q14 o lam (G.a3 Q.2.2) s/\q14 o lam (G.a3 Q.2.2) t/\o.D<=(d:ℝ)/\(d:ℝ)<2*o.D/\((d:ℕ):ℤ) ∣ q21 s.w.1 t.w.1
. rw[v8 ⟨v.1,v.2.1,v.2.2.1,v.2.2.2.1,hg,v.2.2.2.2.1,v.2.2.2.2.2.1,v.2.2.2.2.2.2⟩,v8 ⟨⟨h1.1,h1.2.2.1,v.1,v.2.2.1,v.2.2.2.2.1,v.2.2.2.2.2.1⟩,⟨h1.2.1,h1.2.2.2,v.2.1,v.2.2.2.1,v.2.2.2.2.1,v.2.2.2.2.2.1⟩,v.2.2.2.2.2.2⟩];simp only[d4];ring
. rw[qu (fun h=>v ⟨h.1,h.2.1,h.2.2.1,h.2.2.2.1,h.2.2.2.2.2.1,h.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2⟩),qu (fun h=>v ⟨h.1.2.2.1,h.2.1.2.2.1,h.1.2.2.2.1,h.2.1.2.2.2.1,h.1.2.2.2.2.1,h.1.2.2.2.2.2,h.2.2⟩),zk]}
. rw[qu h1];have hb:q20 o G Q lam pre inact ℓ_pre s t=0:=(by unfold q20 q2n;exact qu (fun h=>h1 ⟨h.1.1,h.2.1.1,h.1.2.1,h.2.1.2.1⟩));have hi:q2j o G Q lam pre inact ℓ_pre s t=0:=(by unfold q2j;rw[hb];split_ifs <;> rfl);rw[hb,hi,sub_zero]}
 rw[hd]
 exact qlb u3
  (qlq o G Q lam pre inact ℓ_pre he hY_big hf)
  (qku o G Q lam pre inact ℓ_pre he uf hq hp hf)
end Mod8bMinorBridge
end GoldbachMod8b
