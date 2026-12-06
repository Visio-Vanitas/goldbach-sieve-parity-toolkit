import GoldbachChowlaUpstream.MoebiusShiftedPrimesLargeShift.Part05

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


namespace GoldbachQuasiRh
open Complex Finset BigOperators
open scoped ComplexConjugate Classical
noncomputable section
section WeightedL2
variable {S:Type*} [Fintype S]
def q2c (μ:S->ℝ) (f g:S->ℂ):ℂ:=∑ s:S,(μ s:ℂ)*conj (f s)*g s
def q1k (μ:S->ℝ) (f:S->ℂ):ℝ:=∑ s:S,μ s*‖f s‖^2
def q26 (μ:S->ℝ) (f:S->ℂ):ℝ:=vq (q1k μ f)
def q0k (μ:S->ℝ) (K:S->S->ℂ) (f:S->ℂ) (s:S):ℂ:=∑ t:S,K s t*f t*(μ t:ℂ)
def qoo (K:S->S->ℂ) (s t:S):ℂ:=conj (K t s)
def qhb (μ:S->ℝ) (K₁ K₂:S->S->ℂ) (s u:S):ℂ:=∑ t:S,K₁ s t*(μ t:ℂ)*K₂ t u
def qo4 (P:S->Prop) [DecidablePred P] (K:S->S->ℂ) (s t:S):ℂ:=if P s/\P t then K s t else 0
def q3j (μ:S->ℝ) (K:S->S->ℂ) (s:S):ℝ:=∑ t:S,‖K s t‖*μ t
def q98 (μ:S->ℝ) (K:S->S->ℂ) (t:S):ℝ:=∑ s:S,‖K s t‖*μ s
def q0x (μ:S->ℝ) (K:S->S->ℂ) (B:ℝ):Prop:=0<=B/\∀ f:S->ℂ,q1k μ (q0k μ K f)<=B^2*q1k μ f
lemma q3z {μ:S->ℝ} (hμ:∀ s,0<=μ s) (f:S->ℂ) :0<=q1k μ f:=qw fun s _=>qs (hμ s) (z4 _)
lemma q2q (μ:S->ℝ) (f:S->ℂ):0<=q26 μ f:=c6 _
lemma qat {μ:S->ℝ} (hμ:∀ s,0<=μ s) (f:S->ℂ) :(q26 μ f)^2=q1k μ f:=l6 (q3z hμ f)
lemma q7k (μ:S->ℝ) (f:S->ℂ) :q2c μ f f=(q1k μ f:ℂ):=by
 unfold q2c q1k;push_cast;refine q6 rfl fun s _=>?_;have i:conj (f s)*f s=((‖f s‖^2:ℝ):ℂ):=by rw[wy,Complex.mul_conj,kt]
 rw[w8,i,dr]
lemma qp4 (μ:S->ℝ) (f g:S->ℂ) :conj (q2c μ f g)=q2c μ g f:=by
 unfold q2c;rw[map_sum];refine q6 rfl fun s _=>?_;simp only[dd,Complex.conj_ofReal,starRingEnd_self_apply];ring
lemma qq2 (μ:S->ℝ) (K₁ K₂:S->S->ℂ) (f:S->ℂ) (s:S) :q0k μ (fun a b=>K₁ a b+K₂ a b) f s=q0k μ K₁ f s+q0k μ K₂ f s:=by
 unfold q0k;rw[<-zc];refine q6 rfl fun t _=>by ring
lemma qq3 (μ:S->ℝ) (K:S->S->ℂ) (f:S->ℂ) (s:S) :q0k μ (fun a b=>-K a b) f s=-q0k μ K f s:=by
 unfold q0k;rw[<-rb];refine q6 rfl fun t _=>by ring
lemma qpx (μ:S->ℝ) (K₁ K₂:S->S->ℂ) (f:S->ℂ) (s:S) :q0k μ (qhb μ K₁ K₂) f s=q0k μ K₁ (q0k μ K₂ f) s:=by
 unfold q0k qhb;simp_rw[vj,qd,vj];rw[qo];refine q6 rfl fun t _=>q6 rfl fun u _=>by ring
lemma qbq (μ:S->ℝ) (K:S->S->ℂ) (f g:S->ℂ) :q2c μ f (q0k μ K g)=q2c μ (q0k μ (qoo K) f) g:=by
 unfold q2c q0k qoo;simp_rw[qd];rw[qo];refine q6 rfl fun t _=>?_;rw[map_sum,qd,vj];refine q6 rfl fun s _=>?_;simp only[dd,Complex.conj_ofReal,starRingEnd_self_apply];ring
end WeightedL2

lemma qpp {S : Type*} (P:S->Prop) [DecidablePred P] (K:S->S->ℂ) :qoo (qo4 P K)=qo4 P (qoo K):=by
 funext s t
 unfold qoo qo4
 by_cases hs:P s <;> by_cases i:P t <;> simp[hs,i]
section WeightedL2
variable {S : Type*} [Fintype S]

lemma q7z {μ:S->ℝ} (i:∀ s,0<=μ s) (f g:S->ℂ) :‖q2c μ f g‖<=q26 μ f*q26 μ g:=by{
have h1:‖q2c μ f g‖<=∑ s:S,(vq (μ s)*‖f s‖)*(vq (μ s)*‖g s‖):=by{
calc
 ‖q2c μ f g‖<=∑ s:S,‖(μ s:ℂ)*conj (f s)*g s‖:=zh _ _
 _ = ∑ s:S,(vq (μ s)*‖f s‖)*(vq (μ s)*‖g s‖):=by{
refine q6 rfl fun s _=>?_;simp only[vn,ve,vb,vz (i s),kc]
calc
 μ s*‖f s‖*‖g s‖=(vq (μ s)*vq (μ s))*‖f s‖*‖g s‖:=by rw[Real.mul_self_sqrt (i s)]
 _ = vq (μ s)*‖f s‖*(vq (μ s)*‖g s‖):=by ring}}
have z:=d9 (qa:Finset S)
 (fun s=>vq (μ s)*‖f s‖) (fun s=>vq (μ s)*‖g s‖)
have l:∑ s:S,(vq (μ s)*‖f s‖)^2=q1k μ f:=by
 unfold q1k;refine q6 rfl fun s _=>?_;rw[b6,l6 (i s)]
have o:∑ s:S,(vq (μ s)*‖g s‖)^2=q1k μ g:=by
 unfold q1k;refine q6 rfl fun s _=>?_;rw[b6,l6 (i s)]
rw[l,o] at z
have v:∑ s:S,(vq (μ s)*‖f s‖)*(vq (μ s)*‖g s‖)<=q26 μ f*q26 μ g:=by{
have h0:0<=∑ s:S,(vq (μ s)*‖f s‖)*(vq (μ s)*‖g s‖):=qw fun s _=>qs (qs (c6 _) (v7 _))
  (qs (c6 _) (v7 _))
rw[<-u5 h0]
calc
 vq ((∑ s:S,(vq (μ s)*‖f s‖)*(vq (μ s)*‖g s‖))^2)
   <= vq (q1k μ f*q1k μ g):=kf z
 _ = q26 μ f*q26 μ g:=sg (q3z i f) (q1k μ g)}
exact h1.trans v}
lemma qol {μ:S->ℝ} (i:∀ s,0<=μ s) (K:S->S->ℂ)
  {R C:ℝ} (hR:0<=R) (_hC:0<=C)
  (z:∀ s,q3j μ K s<=R) (v:∀ t,q98 μ K t<=C)
  (f:S->ℂ) :
  q1k μ (q0k μ K f)<=R*C*q1k μ f:=by
 have h5:∀ s:S,‖q0k μ K f s‖^2<=R*∑ t:S,‖K s t‖*μ t*‖f t‖^2:=by{
intro s
have h1:‖q0k μ K f s‖<=∑ t:S,vq (‖K s t‖*μ t)*(vq (‖K s t‖*μ t)*‖f t‖):=by{
calc
 ‖q0k μ K f s‖<=∑ t:S,‖K s t*f t*(μ t:ℂ)‖:=zh _ _
 _ = ∑ t:S,vq (‖K s t‖*μ t)*(vq (‖K s t‖*μ t)*‖f t‖):=by{
refine q6 rfl fun t _=>?_;have h4:0<=‖K s t‖*μ t:=qs (v7 _) (i t);simp only[vn,ve,vb,vz (i t)]
calc
 ‖K s t‖*‖f t‖*μ t=(‖K s t‖*μ t)*‖f t‖:=by ring
 _ = (vq (‖K s t‖*μ t)*vq (‖K s t‖*μ t))*‖f t‖:=by rw[Real.mul_self_sqrt h4]
 _ = vq (‖K s t‖*μ t)*(vq (‖K s t‖*μ t)*‖f t‖):=by ring}}
have h0:=d9 (qa:Finset S)
 (fun t=>vq (‖K s t‖*μ t))
 (fun t=>vq (‖K s t‖*μ t)*‖f t‖)
have h2:∑ t:S,(vq (‖K s t‖*μ t))^2=q3j μ K s:=by
 unfold q3j;refine q6 rfl fun t _=>l6 (qs (v7 _) (i t))
have h3:∑ t:S,(vq (‖K s t‖*μ t)*‖f t‖)^2=∑ t:S,‖K s t‖*μ t*‖f t‖^2:=by
 refine q6 rfl fun t _=>by
  rw[b6,l6 (qs (v7 _) (i t))]
rw[h2,h3] at h0;have o:‖q0k μ K f s‖^2<=q3j μ K s*∑ t:S,‖K s t‖*μ t*‖f t‖^2:=(qp (v7 _) h1 2).trans h0;have l:0<=∑ t:S,‖K s t‖*μ t*‖f t‖^2:=qw fun t _=>qs (qs (v7 _) (i t)) (z4 _);exact o.trans (q7 (z s) l)}
 unfold q1k
 calc
  ∑ s:S,μ s*‖q0k μ K f s‖^2
    <= ∑ s:S,μ s*(R*∑ t:S,‖K s t‖*μ t*‖f t‖^2):=
   qc fun s _=>q5 (h5 s) (i s)
  _ = R*∑ s:S,∑ t:S,μ s*(‖K s t‖*μ t*‖f t‖^2):=by
   simp_rw[qd];refine q6 rfl fun s _=>q6 rfl fun t _=>by ring
  _ = R*∑ t:S,(q98 μ K t)*(μ t*‖f t‖^2):=by
   rw[qo];congr 1;refine q6 rfl fun t _=>?_;unfold q98;rw[vj];refine q6 rfl fun s _=>by ring
  _ <=R*∑ t:S,C*(μ t*‖f t‖^2):=by
   refine q5 (qc fun t _=>?_) hR;exact q7 (v t) (qs (i t) (z4 _))
  _ = R*C*∑ t:S,μ t*‖f t‖^2:=by rw[<-qd];ring
lemma q4d {μ:S->ℝ} (o:∀ s,0<=μ s) (K:S->S->ℂ)
  {R C:ℝ} (z:0<=R) (v:0<=C)
  (l:∀ s,q3j μ K s<=R) (i:∀ t,q98 μ K t<=C) :
  q0x μ K (vq (R*C)):=by
 refine ⟨c6 _,fun f=>?_⟩;rw[l6 (qs z v)];exact qol o K z v l i f
lemma q5u {μ:S->ℝ} (o:∀ s,0<=μ s) {K:S->S->ℂ} {B₁ B₂:ℝ}
  (l:q0x μ K B₁) (i:B₁<=B₂):q0x μ K B₂:=by
 refine ⟨l.1.trans i,fun f=>(l.2 f).trans ?_⟩;exact q7 (qp l.1 i 2) (q3z o f)
lemma q87 {μ:S->ℝ} (_l:∀ s,0<=μ s) {K:S->S->ℂ} {B:ℝ}
  (i:q0x μ K B) (f:S->ℂ) :
  q26 μ (q0k μ K f)<=B*q26 μ f:=by
 unfold q26
 calc
  vq (q1k μ (q0k μ K f))
   <= vq (B^2*q1k μ f):=kf (i.2 f)
  _ = vq (B^2)*vq (q1k μ f):=sg (z4 B) _
  _ = B*vq (q1k μ f):=by rw[u5 i.1]
lemma qpn {μ:S->ℝ} (i:∀ s,0<=μ s) (f g:S->ℂ) :q1k μ (fun s=>f s+g s)<=(q26 μ f+q26 μ g)^2:=by{
have h1:q1k μ (fun s=>f s+g s)<=q1k μ f+2*(q26 μ f*q26 μ g)+q1k μ g:=by{
have h3:∀ s,‖f s+g s‖^2<=‖f s‖^2+2*(‖f s‖*‖g s‖)+‖g s‖^2:=by
 intro s;have z:‖f s+g s‖<=‖f s‖+‖g s‖:=k9 _ _;have h7:=qp (v7 _) z 2;linarith
have h4:q1k μ (fun s=>f s+g s)<=q1k μ f+2*(∑ s:S,μ s*(‖f s‖*‖g s‖))+q1k μ g:=by{
unfold q1k
calc
 ∑ s:S,μ s*‖f s+g s‖^2
   <= ∑ s:S,μ s*(‖f s‖^2+2*(‖f s‖*‖g s‖)+‖g s‖^2):=
  qc fun s _=>q5 (h3 s) (i s)
 _ = (∑ s:S,μ s*‖f s‖^2)+2*(∑ s:S,μ s*(‖f s‖*‖g s‖))+(∑ s:S,μ s*‖g s‖^2):=by simp_rw[sb,zc,<-w8,wy _ (2:ℝ),w8,<-qd]}
have h0:∑ s:S,μ s*(‖f s‖*‖g s‖)<=q26 μ f*q26 μ g:=by{
have heq:∑ s:S,μ s*(‖f s‖*‖g s‖)=∑ s:S,(vq (μ s)*‖f s‖)*(vq (μ s)*‖g s‖):=by
 refine q6 rfl fun s _=>?_
 calc
  μ s*(‖f s‖*‖g s‖)=(vq (μ s)*vq (μ s))*(‖f s‖*‖g s‖):=by rw[Real.mul_self_sqrt (i s)]
  _ = vq (μ s)*‖f s‖*(vq (μ s)*‖g s‖):=by ring
rw[heq]
have v:=d9 (qa:Finset S)
 (fun s=>vq (μ s)*‖f s‖) (fun s=>vq (μ s)*‖g s‖)
have l:∑ s:S,(vq (μ s)*‖f s‖)^2=q1k μ f:=by
 unfold q1k;exact q6 rfl fun s _=>by rw[b6,l6 (i s)]
have o:∑ s:S,(vq (μ s)*‖g s‖)^2=q1k μ g:=by
 unfold q1k;exact q6 rfl fun s _=>by rw[b6,l6 (i s)]
rw[l,o] at v
have h2:0<=∑ s:S,(vq (μ s)*‖f s‖)*(vq (μ s)*‖g s‖):=qw fun s _=>qs (qs (c6 _) (v7 _))
  (qs (c6 _) (v7 _))
rw[<-u5 h2];exact (kf v).trans_eq (sg (q3z i f) _)}
linarith}
have h5:=qat i f;have h6:=qat i g;nlinarith}
lemma qb2 {μ:S->ℝ} (i:∀ s,0<=μ s) {K₁ K₂:S->S->ℂ} {B₁ B₂:ℝ}
  (v:q0x μ K₁ B₁) (z:q0x μ K₂ B₂) :
  q0x μ (fun s t=>K₁ s t+K₂ s t) (B₁+B₂):=by
 refine ⟨fk v.1 z.1,fun f=>?_⟩;have heq:q0k μ (fun s t=>K₁ s t+K₂ s t) f=fun s=>q0k μ K₁ f s+q0k μ K₂ f s:=funext (qq2 μ K₁ K₂ f);rw[heq];have o:=qpn i (q0k μ K₁ f) (q0k μ K₂ f)
 have l:q26 μ (q0k μ K₁ f)+q26 μ (q0k μ K₂ f)<=(B₁+B₂)*q26 μ f:=by
  have h0:=q87 i v f;have h3:=q87 i z f;linarith
 calc
  q1k μ (fun s=>q0k μ K₁ f s+q0k μ K₂ f s)
   <= (q26 μ (q0k μ K₁ f)+q26 μ (q0k μ K₂ f))^2:=o
  _ <=((B₁+B₂)*q26 μ f)^2:=qp (fk (q2q _ _) (q2q _ _)) l 2
  _ = (B₁+B₂)^2*q1k μ f:=by rw[b6,qat i f]
lemma qp5 {μ:S->ℝ} {K:S->S->ℂ} {B:ℝ}
  (i:q0x μ K B) :
  q0x μ (fun s t=>-K s t) B:=by
 refine ⟨i.1,fun f=>?_⟩
 have heq:q1k μ (q0k μ (fun s t=>-K s t) f)=q1k μ (q0k μ K f):=by
  unfold q1k;refine q6 rfl fun s _=>by rw[qq3,af]
 rw[heq];exact i.2 f
lemma qlb {μ:S->ℝ} (i:∀ s,0<=μ s) {K₁ K₂:S->S->ℂ} {B₁ B₂:ℝ}
  (l:q0x μ K₁ B₁) (o:q0x μ K₂ B₂) :
  q0x μ (fun s t=>K₁ s t-K₂ s t) (B₁+B₂):=by
 have heq:(fun s t=>K₁ s t-K₂ s t)=(fun s t=>K₁ s t+(-K₂ s t)):=by
  funext s t;ring
 rw[heq];exact qb2 i l (qp5 o)
lemma qkf {μ:S->ℝ} {K₁ K₂:S->S->ℂ} {B₁ B₂:ℝ}
  (i:q0x μ K₁ B₁) (l:q0x μ K₂ B₂) :
  q0x μ (qhb μ K₁ K₂) (B₁*B₂):=by
 refine ⟨qs i.1 l.1,fun f=>?_⟩
 have heq:q0k μ (qhb μ K₁ K₂) f=q0k μ K₁ (q0k μ K₂ f):=
  funext (qpx μ K₁ K₂ f)
 rw[heq]
 calc
  q1k μ (q0k μ K₁ (q0k μ K₂ f))
   <= B₁^2*q1k μ (q0k μ K₂ f):=i.2 _
  _ <=B₁^2*(B₂^2*q1k μ f):=q5 (l.2 f) (z4 B₁)
  _ = (B₁*B₂)^2*q1k μ f:=by ring
def q2o (μ:S->ℝ):(m:ℕ)->(Fin m->S->S->ℂ)->(S->ℂ)->(S->ℂ)
 | 0,_,f=>f
 | m+1,E,f=>q0k μ (E 0) (q2o μ m (fun i=>E i.succ) f)
lemma qgo {μ:S->ℝ} (l:∀ s,0<=μ s) :∀ (m:ℕ) (E:Fin m->S->S->ℂ) (B:Fin m->ℝ)
                  (_hB:∀ j,q0x μ (E j) (B j)) (f:S->ℂ),
                  q26 μ (q2o μ m E f)<=(∏ j:Fin m,B j)*q26 μ f
 | 0,_,_,_,f=>by simp[q2o]
 | m+1,E,B,hB,f=>by{
simp only[q2o,ri];have h0:=q87 l (hB 0) (q2o μ m (fun i=>E i.succ) f)
have ih:=qgo l m (fun i=>E i.succ) (fun i=>B i.succ)
 (fun i=>hB i.succ) f
calc
 q26 μ (q0k μ (E 0) (q2o μ m (fun i=>E i.succ) f))
  <= B 0*q26 μ (q2o μ m (fun i=>E i.succ) f):=h0
 _ <=B 0*((∏ j:Fin m,B j.succ)*q26 μ f):=q5 ih (hB 0).1
 _ = B 0*(∏ j:Fin m,B j.succ)*q26 μ f:=by ring}
lemma qiy {μ:S->ℝ} (i:∀ s,0<=μ s)
  (m:ℕ) (E:Fin m->S->S->ℂ) (B:Fin m->ℝ)
  (v:∀ j,q0x μ (E j) (B j)) (f g:S->ℂ) :
  ‖q2c μ f (q2o μ m E g)‖<=(∏ j:Fin m,B j)*q26 μ f*q26 μ g:=by
 have o:=q7z i f (q2o μ m E g);have l:=qgo i m E B v g
 calc
  ‖q2c μ f (q2o μ m E g)‖
   <= q26 μ f*q26 μ (q2o μ m E g):=o
  _ <=q26 μ f*((∏ j:Fin m,B j)*q26 μ g):=q5 l (q2q _ _)
  _ = (∏ j:Fin m,B j)*q26 μ f*q26 μ g:=by ring
def q1l (μ:S->ℝ) (A:S->S->ℂ):ℕ->(S->ℂ)->(S->ℂ)
 | 0,f=>f
 | r+1,f=>q0k μ A (q1l μ A r f)
lemma qha (μ:S->ℝ) (A:S->S->ℂ) (r s:ℕ) (f:S->ℂ) :q1l μ A (r+s) f=q1l μ A r (q1l μ A s f):=by
 induction r with
 | zero=>simp[q1l]
 | succ r ih=>
  rw[Nat.succ_add];simp only[q1l,ih]
lemma qaf (μ:S->ℝ) (A:S->S->ℂ) (i:qoo A=A)
  (r:ℕ) (f g:S->ℂ) :
  q2c μ f (q1l μ A r g)=q2c μ (q1l μ A r f) g:=by
 induction r generalizing f g with
 | zero=>rfl
 | succ r ih=>
  simp only[q1l];rw[qbq,i,ih];change q2c μ (q1l μ A r (q1l μ A 1 f)) g=q2c μ (q1l μ A (r+1) f) g;rw[<-qha]
lemma qdf {μ:S->ℝ} (i:∀ s,0<=μ s)
        (A:S->S->ℂ) (v:qoo A=A) (f:S->ℂ) :
        ∀ m:ℕ,(q26 μ (q1l μ A 1 f))^(2^m)<=(q26 μ f)^(2^m-1)*q26 μ (q1l μ A (2^m) f)
 | 0=>by simp
 | m+1=>by{
have ih:=qdf i A v f m
have hstep:q1k μ (q1l μ A (2^m) f)<=q26 μ f*q26 μ (q1l μ A (2^(m+1)) f):=by
 have o:((q1k μ (q1l μ A (2^m) f):ℝ):ℂ)=q2c μ f (q1l μ A (2^(m+1)) f):=by
  rw[<-q7k,<-qaf μ A v (2^m),
   ← qha,show 2^m+2^m=2^(m+1) by ring]
 have l:q1k μ (q1l μ A (2^m) f)=‖q2c μ f (q1l μ A (2^(m+1)) f)‖:=(by rw[<-o,ve,vb,vz (q3z i _)]);rw[l];exact q7z i f _
have z:=qp (gj (q2q _ _) _) ih 2;rw[<-pow_mul,show 2^m*2=2^(m+1) by ring,b6,<-pow_mul,qat i] at z
have h0:2^m-1+(2^m-1)+1=2^(m+1)-1:=by
 have h1:1<=2^m:=ro;omega
calc
 (q26 μ (q1l μ A 1 f))^(2^(m+1))
   <= (q26 μ f)^((2^m-1)*2)*(q26 μ f*q26 μ (q1l μ A (2^(m+1)) f)):=
  z.trans (q5 hstep (gj (q2q _ _) _))
 _ = (q26 μ f)^(2^(m+1)-1)*q26 μ (q1l μ A (2^(m+1)) f):=by
  rw[<-w8,<-pow_succ,show (2^m-1)*2+1=2^(m+1)-1 by omega]}
lemma qgc {μ:S->ℝ} (l:∀ s,0<=μ s)
  (A:S->S->ℂ) (o:qoo A=A) (f:S->ℂ) (m:ℕ) :
  ‖q2c μ f (q0k μ A f)‖^(2^m)<=(q26 μ f)^(2*2^m-1)*q26 μ (q1l μ A (2^m) f):=by
 have h1:‖q2c μ f (q0k μ A f)‖<=q26 μ f*q26 μ (q1l μ A 1 f):=by simpa[q1l] using q7z l f (q0k μ A f)
 have v:=qp (v7 _) h1 (2^m);rw[b6] at v;have h2:=qdf l A o f m
 have i:2^m+(2^m-1)=2*2^m-1:=by
  have z:1<=2^m:=ro;omega
 calc
  ‖q2c μ f (q0k μ A f)‖^(2^m)
    <= (q26 μ f)^(2^m)*((q26 μ f)^(2^m-1)*q26 μ (q1l μ A (2^m) f)):=
   v.trans (q5 h2 (gj (q2q _ _) _))
  _ = (q26 μ f)^(2*2^m-1)*q26 μ (q1l μ A (2^m) f):=by rw[<-w8,<-pow_add,i]
lemma qjk {μ:S->ℝ} (h4:∀ s,0<=μ s)
  (A:S->S->ℂ) (h3:qoo A=A) (f:S->ℂ) (m:ℕ) :
  ‖q2c μ f (q0k μ A f)‖<=(q26 μ f)^((2:ℝ)-1/((2^m:ℕ):ℝ))*(q26 μ (q1l μ A (2^m) f))^(1/((2^m:ℕ):ℝ)):=by
 set R:ℕ:=2^m;have o:(0:ℝ)<(R:ℝ):=by exact_mod_cast (show 0< R by exact ru m)
 have i:(R:ℝ)≠0:=o.ne';have h0:=qgc h4 A h3 f m;have l:(0:ℝ)<=1/(R:ℝ):=by positivity
 have h1:=z2 (gj (v7 _) R) h0 l;rw[<-qq,<-z3 (v7 _),mul_one_div_cancel i,za] at h1;rw[Real.mul_rpow (gj (q2q _ _) _) (q2q _ _),← qq,<-z3 (q2q _ _)] at h1
 have z:((2*R-1:ℕ):ℝ)*(1/(R:ℝ))=2-1/(R:ℝ):=by{
have v:1<=2*R:=by
 have : 1<=R:=ro;omega
rw[di v,zj,l4,b8];field_simp [i]}
 rw[z] at h1;exact h1
end WeightedL2
section ProjectiveLine
def q47 (p:ℕ) (w:ℤ × ℤ) (ℓ:Fin (p+1)):Prop:=if ℓ.val< p then (w.1:ZMod p)=(ℓ.val:ZMod p)*(w.2:ZMod p)
 else (w.2:ZMod p)=0
instance (p:ℕ) (w:ℤ × ℤ) (ℓ:Fin (p+1)):Decidable (q47 p w ℓ):=by
 unfold q47
 infer_instance
def q7u (p:ℕ) (w:ℤ × ℤ):Prop:=(w.1:ZMod p)≠0\/(w.2:ZMod p)≠0
def q21 (u v:ℤ × ℤ):ℤ:=u.1*v.2-u.2*v.1
def q04 (p:ℕ) (w:ℤ × ℤ):Fin (p+1):=
 if h0:p=0 then ⟨0,by omega⟩
 else haveI:NeZero p:=⟨h0⟩
  if (w.2:ZMod p)=0 then ⟨p,Nat.lt_succ_self p⟩
  else ⟨((w.1:ZMod p)*(w.2:ZMod p)⁻¹).val,Nat.lt_succ_of_lt (ZMod.val_lt _)⟩
lemma q4a {p:ℕ} (hp:vm p)
   {w:ℤ × ℤ} (hw:q7u p w) (i:Fin (p+1)) :
   q47 p w i<->i=q04 p w:=by
 have:Fact p.Prime:=⟨hp⟩
 have h1:p≠0:=hp.ne_zero;unfold q47 q04;rw[ll h1]
 by_cases v:(w.2:ZMod p)=0
 {
simp only[v,↓reduceIte];have h2:(w.1:ZMod p)≠0:=hw.resolve_right (not_not.mpr v)
by_cases o:i.val< p
. simp only[o,↓reduceIte,zk,h2,false_iff];intro heq;have l:i.val=p:=qt Fin.val heq;omega
. have l:i.val=p:=(by omega);simp only[o,↓reduceIte,true_iff];exact y7 l}
 {
simp only[v,↓reduceIte]
by_cases o:i.val< p
. simp only[o,↓reduceIte];constructor
  . intro h0;apply y7;have z:((w.1:ZMod p)*(w.2:ZMod p)⁻¹)=(i.val:ZMod p):=(by rw[h0,w8,nd v,wh]);dsimp only;rw[z,ZMod.val_natCast,cn o]
  . intro heq;have l:i.val=((w.1:ZMod p)*(w.2:ZMod p)⁻¹).val:=qt Fin.val heq;rw[l,yl,w8,fj v,wh]
. simp only[o,↓reduceIte,false_iff];intro heq;have l:i.val=((w.1:ZMod p)*(w.2:ZMod p)⁻¹).val:=qt Fin.val heq;have h3:=ZMod.val_lt ((w.1:ZMod p)*(w.2:ZMod p)⁻¹);omega}
lemma q9e {p:ℕ} (hp:vm p)
   {u v:ℤ × ℤ} (hu:q7u p u) (hv:q7u p v) :
   q04 p u=q04 p v<->(p:ℤ) ∣ q21 u v:=by
 have:Fact p.Prime:=⟨hp⟩
 have z:p≠0:=hp.ne_zero;rw[<-ze];unfold q21 q04;rw[ll z,ll z];push_cast
 by_cases i:(u.2:ZMod p)=0 <;> by_cases l:(v.2:ZMod p)=0
 . simp[i,l]
 {
simp only[i,l,↓reduceIte,zn,sub_zero];have h2:(u.1:ZMod p)≠0:=hu.resolve_right (not_not.mpr i);constructor
. intro heq;have o:p=((v.1:ZMod p)*(v.2:ZMod p)⁻¹).val:=qt Fin.val heq;have h1:=ZMod.val_lt ((v.1:ZMod p)*(v.2:ZMod p)⁻¹);omega
. intro hmul;exact cy hmul (gw h2 l)}
 {
simp only[i,l,↓reduceIte,zk,zero_sub,neg_eq_zero];have h3:(v.1:ZMod p)≠0:=hv.resolve_right (not_not.mpr l);constructor
. intro heq;have o:((u.1:ZMod p)*(u.2:ZMod p)⁻¹).val=p:=qt Fin.val heq;have h1:=ZMod.val_lt ((u.1:ZMod p)*(u.2:ZMod p)⁻¹);omega
. intro hmul;exact cy hmul (gw i h3)}
 {
simp only[i,l,↓reduceIte];constructor
. intro heq;have o:((u.1:ZMod p)*(u.2:ZMod p)⁻¹).val=((v.1:ZMod p)*(v.2:ZMod p)⁻¹).val:=qt Fin.val heq;have hz:=ZMod.val_injective p o
  have hmul:(u.1:ZMod p)*(v.2:ZMod p)=(u.2:ZMod p)*(v.1:ZMod p):=by{
calc
 (u.1:ZMod p)*(v.2:ZMod p)
  = (u.1:ZMod p)*((u.2:ZMod p)⁻¹*(u.2:ZMod p))*(v.2:ZMod p):=by rw[fj i,wh]
 _ = ((u.1:ZMod p)*(u.2:ZMod p)⁻¹)*(u.2:ZMod p)*(v.2:ZMod p):=by ring
 _ = ((v.1:ZMod p)*(v.2:ZMod p)⁻¹)*(u.2:ZMod p)*(v.2:ZMod p):=by rw[hz]
 _ = (u.2:ZMod p)*((v.1:ZMod p)*((v.2:ZMod p)⁻¹*(v.2:ZMod p))):=by ring
 _ = (u.2:ZMod p)*(v.1:ZMod p):=by rw[fj l,wh]}
  exact mz.mpr hmul
. intro h0;have hmul:(u.1:ZMod p)*(v.2:ZMod p)=(u.2:ZMod p)*(v.1:ZMod p):=mz.mp h0
  have hz:(u.1:ZMod p)*(u.2:ZMod p)⁻¹=(v.1:ZMod p)*(v.2:ZMod p)⁻¹:=by{
apply mul_right_cancel₀ i;apply mul_right_cancel₀ l
calc
 (u.1:ZMod p)*(u.2:ZMod p)⁻¹*(u.2:ZMod p)*(v.2:ZMod p)
  = (u.1:ZMod p)*((u.2:ZMod p)⁻¹*(u.2:ZMod p))*(v.2:ZMod p):=by ring
 _ = (u.1:ZMod p)*(v.2:ZMod p):=by rw[fj i,wh]
 _ = (u.2:ZMod p)*(v.1:ZMod p):=hmul
 _ = (v.1:ZMod p)*((v.2:ZMod p)⁻¹*(v.2:ZMod p))*(u.2:ZMod p):=by rw[fj l,wh,wy]
 _ = (v.1:ZMod p)*(v.2:ZMod p)⁻¹*(u.2:ZMod p)*(v.2:ZMod p):=by ring}
  exact y7 (qt ZMod.val hz)}
end ProjectiveLine
section UndampedLifetimes
structure PrimePoolData (k:ℕ) where
 pool:Fin k->Finset ℕ
 prime_mem:∀ i p,p∈pool i->vm p
 disjoint_pools:∀ i₁ i₂,i₁≠i₂->Disjoint (pool i₁) (pool i₂)
 V:Fin k->ℝ
 V_pos:∀ i,0< V i
 V_mass_le_one:∀ i,(∑ p∈pool i,(1:ℝ)/(V i*((p:ℝ)+1)))<=1
def q00 {k:ℕ} (P:PrimePoolData k) (i:Fin k) (p:ℕ):ℝ:=1/(P.V i*((p:ℝ)+1))
lemma q1e {k:ℕ} (P:PrimePoolData k) (i:Fin k) (p:ℕ) :0< q00 P i p:=by
 unfold q00;have l:=P.V_pos i;positivity
def qmw {k:ℕ} (P:PrimePoolData k) (i:Fin k):ℝ:=∑ p∈P.pool i,q00 P i p
lemma q86 {k:ℕ} (P:PrimePoolData k) (i:Fin k):qmw P i<=1:=P.V_mass_le_one i
abbrev q01 {k:ℕ} (P:PrimePoolData k) (i:Fin k):={ p:ℕ // p∈P.pool i }
abbrev q22 {k:ℕ} (P:PrimePoolData k) (i:Fin k):=Σ p:q01 P i,Fin (p.1+1)
abbrev q0s {k:ℕ} (P:PrimePoolData k) (M0:ℕ) (i:Fin k):=Σ len:Fin (M0+1),Fin len.1->q22 P i
structure LifetimeState {k:ℕ} (P:PrimePoolData k) (J M0:ℕ) (Z0:Finset (ℤ × ℤ)) where
 w:{ z:ℤ × ℤ // z∈Z0 }
 active:(i:Fin k)->Fin (J+1)->q01 P i
 inactive:(i:Fin k)->q0s P M0 i
instance instFintypeLifetimeState {k J M0:ℕ} (P:PrimePoolData k) (Z0:Finset (ℤ × ℤ)) :Fintype (LifetimeState P J M0 Z0):=Fintype.ofEquiv
 ({ z:ℤ × ℤ // z∈Z0 } × ((i:Fin k)->Fin (J+1)->q01 P i) × ((i:Fin k)->q0s P M0 i))
 { toFun:=fun x=>⟨x.1,x.2.1,x.2.2⟩
   invFun:=fun s=>(s.w,s.active,s.inactive)
   left_inv:=fun ⟨_,_,_⟩=>rfl
   right_inv:=fun ⟨_,_,_⟩=>rfl }
def qgg {k J M0:ℕ} {P:PrimePoolData k} {Z0:Finset (ℤ × ℤ)}
  (s:LifetimeState P J M0 Z0) (i:Fin k):List ℕ:=
 (List.ofFn fun h:Fin (J+1)=>(s.active i h).1) ++(List.ofFn fun l:Fin (s.inactive i).1.1=>((s.inactive i).2 l).1.1)
def q0p {k J M0:ℕ} {P:PrimePoolData k} {Z0:Finset (ℤ × ℤ)}
  (s:LifetimeState P J M0 Z0):Prop:=
 (∀ i:Fin k,(qgg s i).Nodup)/\(∑ i:Fin k,(s.inactive i).1.1)<=M0
def jz {k J M0:ℕ} (P:PrimePoolData k) (Z0:Finset (ℤ × ℤ))
  (s:LifetimeState P J M0 Z0):ℝ:=
 ∏ i:Fin k,(∏ h:Fin (J+1),q00 P i (s.active i h).1)*((1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 P i ((s.inactive i).2 l).1.1)
lemma q7n {k J M0:ℕ} (P:PrimePoolData k) (Z0:Finset (ℤ × ℤ))
   (s:LifetimeState P J M0 Z0):0< jz P Z0 s:=by
 unfold jz;refine vp fun i _=>b9 ?_ (b9 ?_ ?_)
 . exact vp fun h _=>q1e P i _
 {
have o:(0:ℝ)<(((s.inactive i).1.1).factorial:ℝ):=by
 exact_mod_cast dj _
positivity}
 . exact vp fun l _=>q1e P i _
lemma q29 {k J M0:ℕ} (P:PrimePoolData k) (Z0:Finset (ℤ × ℤ))
  (s:LifetimeState P J M0 Z0):0<=jz P Z0 s:=
 (q7n P Z0 s).le
def q7c {α:Type*} {m:ℕ} (t:Fin m->α) (r:Fin (m+1)) (x:α) :Fin (m+1)->α:=r.insertNth (α:=fun _=>α) x t
lemma q76 {α:Type*} {m:ℕ} (t:Fin m->α) (r:Fin (m+1)) (x:α) :q7c t r x r=x:=Fin.insertNth_apply_same (α:=fun _=>α) r x t
def q09 {k M0:ℕ} (P:PrimePoolData k) (i:Fin k)
  (inS inI:Bool) (ms mt:q0s P M0 i)
  (q p':q01 P i) (ℓq ℓp':ℕ):ℝ:=
 match inS,inI with
 | false,false=>
   if ms=mt then q00 P i q.1*q00 P i p'.1*(1/((ms.1.1).factorial:ℝ))*(∏ l:Fin ms.1.1,q00 P i (ms.2 l).1.1)
   else 0
 | true,false=>
   if h:ms.1.1+1=mt.1.1 then
    let m:=ms.1.1;let cnt:ℕ:=(qa.filter fun r:Fin (m+1)=>(mt.2 ⟨r.1,h ▸ r.2⟩).1=q/\(mt.2 ⟨r.1,h ▸ r.2⟩).2.1=ℓq/\∀ j:Fin m,ms.2 j=mt.2 ⟨(r.succAbove j).1,h ▸ (r.succAbove j).2⟩).card
    (cnt:ℝ)*q00 P i q.1*q00 P i p'.1*(1/((m+1).factorial:ℝ))*(∏ l:Fin m,q00 P i (ms.2 l).1.1)
   else 0
 | false,true=>
   if h:mt.1.1+1=ms.1.1 then
    let m:=mt.1.1;let cnt:ℕ:=(qa.filter fun r:Fin (m+1)=>(ms.2 ⟨r.1,h ▸ r.2⟩).1=p'/\(ms.2 ⟨r.1,h ▸ r.2⟩).2.1=ℓp'/\∀ j:Fin m,mt.2 j=ms.2 ⟨(r.succAbove j).1,h ▸ (r.succAbove j).2⟩).card
    (1/P.V i)*(cnt:ℝ)*q00 P i q.1*q00 P i p'.1*(1/((m+1).factorial:ℝ))*(∏ l:Fin m,q00 P i (mt.2 l).1.1)
   else 0
 | true,true=>
   if h:ms.1.1=mt.1.1/\0< ms.1.1 then
    let m:=ms.1.1-1;have hm1:m+1=ms.1.1:=c5 h.2;have hm2:m+1=mt.1.1:=hm1.trans h.1;let cnt:ℕ:=(qa.filter fun rp:Fin (m+1) × Fin (m+1)=>(ms.2 ⟨rp.1.1,hm1 ▸ rp.1.2⟩).1=p'/\(ms.2 ⟨rp.1.1,hm1 ▸ rp.1.2⟩).2.1=ℓp'/\(mt.2 ⟨rp.2.1,hm2 ▸ rp.2.2⟩).1=q/\(mt.2 ⟨rp.2.1,hm2 ▸ rp.2.2⟩).2.1=ℓq/\∀ j:Fin m,ms.2 ⟨(rp.1.succAbove j).1,hm1 ▸ (rp.1.succAbove j).2⟩=mt.2 ⟨(rp.2.succAbove j).1,hm2 ▸ (rp.2.succAbove j).2⟩).card
    (1/P.V i)*(cnt:ℝ)*q00 P i q.1*q00 P i p'.1*(1/(((m+1).factorial:ℝ)*((m+1:ℕ):ℝ)))*(∏ l:Fin ms.1.1,q00 P i (ms.2 l).1.1)/q00 P i p'.1
   else 0
lemma qhi {k M0:ℕ} (P:PrimePoolData k) (i:Fin k)
  (hb ha:Bool) (ms mt:q0s P M0 i)
  (q p':q01 P i) (h2 v:ℕ) :
  q09 P i hb ha ms mt q p' h2 v=((if hb then P.V i else 1)/(if ha then P.V i else 1))*q09 P i ha hb mt ms p' q v h2:=by
 have h5:P.V i≠0:=(P.V_pos i).ne'
 cases hb <;> cases ha
 ·
  simp only[q09,Bool.false_eq_true,↓reduceIte,div_one,zf]
  by_cases heq:ms=mt
  . subst heq;simp only[↓reduceIte];ring
  . have h8:mt≠ms:=Ne.symm heq;simp only[heq,h8,↓reduceIte]
 ·
  simp only[q09,Bool.false_eq_true,↓reduceIte]
  split_ifs with h
  . field_simp [h5]
  . ring
 ·
  simp only[q09,Bool.false_eq_true,↓reduceIte]
  split_ifs with h
  . field_simp [h5]
  . ring
 ·
  rw[v8 (rfl:true=true),div_self h5,zf]
  rcases ms with ⟨⟨msL,hmsL⟩,msF⟩
  rcases mt with ⟨⟨mtL,hmtL⟩,mtF⟩
  unfold q09;dsimp only
  by_cases h:msL=mtL/\0< msL
  {
obtain ⟨rfl,h7⟩:=h;have h':msL=msL/\0< msL:=⟨rfl,h7⟩;rw[dc h',dc h'];let m:=msL-1;have hm:m+1=msL:=c5 h7;let S1:Finset (Fin (m+1) × Fin (m+1)):=qa.filter fun rp:Fin (m+1) × Fin (m+1)=>(msF ⟨rp.1.1,fa rp.1.2 hm⟩).1=p'/\(msF ⟨rp.1.1,fa rp.1.2 hm⟩).2.1=v/\(mtF ⟨rp.2.1,fa rp.2.2 hm⟩).1=q/\(mtF ⟨rp.2.1,fa rp.2.2 hm⟩).2.1=h2/\∀ j:Fin m,msF ⟨(rp.1.succAbove j).1,fa (rp.1.succAbove j).2 hm⟩=mtF ⟨(rp.2.succAbove j).1,fa (rp.2.succAbove j).2 hm⟩;let S2:Finset (Fin (m+1) × Fin (m+1)):=qa.filter fun rp:Fin (m+1) × Fin (m+1)=>(mtF ⟨rp.1.1,fa rp.1.2 hm⟩).1=q/\(mtF ⟨rp.1.1,fa rp.1.2 hm⟩).2.1=h2/\(msF ⟨rp.2.1,fa rp.2.2 hm⟩).1=p'/\(msF ⟨rp.2.1,fa rp.2.2 hm⟩).2.1=v/\∀ j:Fin m,mtF ⟨(rp.1.succAbove j).1,fa (rp.1.succAbove j).2 hm⟩=msF ⟨(rp.2.succAbove j).1,fa (rp.2.succAbove j).2 hm⟩
have h4:S1.card=S2.card:=by
 refine cz (fun rp _=>(rp.2,rp.1)) ?_ ?_ ?_
 . intro rp o;simp only[S1,S2,q4,qe,bg] at o ⊢;exact ⟨o.2.2.1,o.2.2.2.1,o.1,o.2.1,fun j=>(o.2.2.2.2 j).symm⟩
 . intro a _ b _ he;exact yk (qt Prod.snd he) (qt Prod.fst he)
 . intro rp o;refine ⟨(rp.2,rp.1),?_,rfl⟩;simp only[S1,S2,q4,qe,bg] at o ⊢;exact ⟨o.2.2.1,o.2.2.2.1,o.1,o.2.1,fun j=>(o.2.2.2.2 j).symm⟩
have z :(S1.card:ℝ)*(∏ l:Fin msL,q00 P i (msF l).1.1)/q00 P i p'.1=(S2.card:ℝ)*(∏ l:Fin msL,q00 P i (mtF l).1.1)/q00 P i q.1:=by{
by_cases h8:S1.Nonempty
. obtain ⟨⟨r1,r2⟩,o⟩:=h8;simp only[S1,q4,qe,bg] at o
  have h3 :(∏ l:Fin msL,q00 P i (msF l).1.1)/q00 P i p'.1=(∏ l:Fin msL,q00 P i (mtF l).1.1)/q00 P i q.1:=by{
have h6:∀ (g:Fin msL->ℝ) (r:Fin (m+1)),(∏ l:Fin msL,g l)=g ⟨r.1,fa r.2 hm⟩*∏ j:Fin m,g ⟨(r.succAbove j).1,fa (r.succAbove j).2 hm⟩:=by
 intro g r;let e:Fin (m+1) ≃ Fin msL:=finCongr hm;rw[<-ue e g,aw _ r];rfl
rw[h6 (fun l=>q00 P i (msF l).1.1) r1,h6 (fun l=>q00 P i (mtF l).1.1) r2];rw[o.1,o.2.2.1]
have hf:(∏ j:Fin m,q00 P i (msF ⟨(r1.succAbove j).1,fa (r1.succAbove j).2 hm⟩).1.1)=(∏ j:Fin m,q00 P i (mtF ⟨(r2.succAbove j).1,fa (r2.succAbove j).2 hm⟩).1.1):=by
 refine vx rfl fun j _=>?_;rw[o.2.2.2.2 j]
rw[hf];have h9:q00 P i p'.1≠0:=(q1e P i p'.1).ne';have hd:q00 P i q.1≠0:=(q1e P i q.1).ne';field_simp [h9,hd]}
  rw[h4,fe,fe,h3]
. have hl:S1.card=0:=r6.mpr (yu.mp h8);rw[<-h4,hl];simp}
calc
 (1/P.V i)*(S1.card:ℝ)*q00 P i q.1*q00 P i p'.1*(1/(((m+1).factorial:ℝ)*((m+1:ℕ):ℝ)))*(∏ l:Fin msL,q00 P i (msF l).1.1)/q00 P i p'.1
    = ((1/P.V i)*q00 P i q.1*q00 P i p'.1*(1/(((m+1).factorial:ℝ)*((m+1:ℕ):ℝ))))*((S1.card:ℝ)*(∏ l:Fin msL,q00 P i (msF l).1.1)/q00 P i p'.1):=by ring
 _ = ((1/P.V i)*q00 P i q.1*q00 P i p'.1*(1/(((m+1).factorial:ℝ)*((m+1:ℕ):ℝ))))*((S2.card:ℝ)*(∏ l:Fin msL,q00 P i (mtF l).1.1)/q00 P i q.1):=by rw[z]
 _ = (1/P.V i)*(S2.card:ℝ)*q00 P i p'.1*q00 P i q.1*(1/(((m+1).factorial:ℝ)*((m+1:ℕ):ℝ)))*(∏ l:Fin msL,q00 P i (mtF l).1.1)/q00 P i q.1:=by ring}
  {
have h':¬(mtL=msL/\0< mtL):=fun ⟨heq,h7⟩=>h ⟨heq.symm,by omega⟩
rw[ll h,ll h']}
def q1s {k J M0:ℕ} (P:PrimePoolData k) (Z0:Finset (ℤ × ℤ))
  (geomK:LifetimeState P J M0 Z0->LifetimeState P J M0 Z0->ℂ)
  (Sset Iset:Finset (Fin k))
  (s t:LifetimeState P J M0 Z0):ℂ:=
 if q0p s/\q0p t/\(∀ i:Fin k,∀ h:Fin J,s.active i h.castSucc=t.active i h.castSucc) then
  let sharedWeight:ℝ:=∏ i:Fin k,∏ h:Fin J,q00 P i (s.active i h.castSucc).1
  let transf:ℝ:=∏ i:Fin k,
   let q:=s.active i (v5 J);let p':=t.active i (v5 J);let ℓq:=(q04 q.1 s.w.1).1;let ℓp':=(q04 p'.1 t.w.1).1
   q09 P i (i∈Sset) (i∈Iset) (s.inactive i) (t.inactive i) q p' ℓq ℓp'
  geomK s t*((sharedWeight*transf/(jz P Z0 s*jz P Z0 t):ℝ):ℂ)
 else 0
lemma qlc {k J M0:ℕ} (P:PrimePoolData k) (Z0:Finset (ℤ × ℤ))
   (o l:LifetimeState P J M0 Z0->LifetimeState P J M0 Z0->ℂ)
   (h4:∀ s t,conj (o t s)=l s t)
   (Sset Iset:Finset (Fin k)) (s t:LifetimeState P J M0 Z0) :
   qoo (q1s P Z0 o Sset Iset) s t=(((∏ i∈Sset,P.V i)/(∏ i∈Iset,P.V i):ℝ):ℂ)*q1s P Z0 l Iset Sset s t:=by
 unfold qoo q1s;have v :(q0p t/\q0p s/\∀ i:Fin k,∀ h:Fin J,t.active i h.castSucc=s.active i h.castSucc)<->(q0p s/\q0p t/\∀ i:Fin k,∀ h:Fin J,s.active i h.castSucc=t.active i h.castSucc):=by constructor <;> rintro ⟨h1,h2,h3⟩ <;> exact ⟨h2,h1,fun i h=>(h3 i h).symm⟩
 by_cases hc:q0p s/\q0p t/\∀ i:Fin k,∀ h:Fin J,s.active i h.castSucc=t.active i h.castSucc
 {
have h0:=v.mpr hc;rw[v8 h0,v8 hc];simp only[dd,Complex.conj_ofReal,h4]
have h5 :(∏ i:Fin k,∏ h:Fin J,q00 P i (t.active i h.castSucc).1)=(∏ i:Fin k,∏ h:Fin J,q00 P i (s.active i h.castSucc).1):=by
 refine vx rfl fun i _=>vx rfl fun h _=>?_;rw[hc.2.2 i h]
have h6 :(∏ i:Fin k,q09 P i (i∈Sset) (i∈Iset) (t.inactive i) (s.inactive i) (t.active i (v5 J)) (s.active i (v5 J)) (q04 (t.active i (v5 J)).1 t.w.1).1 (q04 (s.active i (v5 J)).1 s.w.1).1)=((∏ i∈Sset,P.V i)/(∏ i∈Iset,P.V i))*(∏ i:Fin k,q09 P i (i∈Iset) (i∈Sset) (s.inactive i) (t.inactive i) (s.active i (v5 J)) (t.active i (v5 J)) (q04 (s.active i (v5 J)).1 s.w.1).1 (q04 (t.active i (v5 J)).1 t.w.1).1):=by{
have z:∀ i:Fin k,q09 P i (i∈Sset) (i∈Iset) (t.inactive i) (s.inactive i)
   (t.active i (v5 J)) (s.active i (v5 J))
   (q04 (t.active i (v5 J)).1 t.w.1).1
   (q04 (s.active i (v5 J)).1 s.w.1).1=
  ((if i∈Sset then P.V i else 1)/(if i∈Iset then P.V i else 1))*
  q09 P i (i∈Iset) (i∈Sset) (s.inactive i) (t.inactive i)
   (s.active i (v5 J)) (t.active i (v5 J))
   (q04 (s.active i (v5 J)).1 s.w.1).1
   (q04 (t.active i (v5 J)).1 t.w.1).1:=by
 intro i
 simpa using qhi P i (decide (i∈Sset)) (decide (i∈Iset))
  (t.inactive i) (s.inactive i) (t.active i (v5 J)) (s.active i (v5 J))
  (q04 (t.active i (v5 J)).1 t.w.1).1
  (q04 (s.active i (v5 J)).1 s.w.1).1
calc
 _ = ∏ i:Fin k,(((if i∈Sset then P.V i else 1)/(if i∈Iset then P.V i else 1))*_):=vx rfl fun i _=>z i
 _ = (∏ i:Fin k,((if i∈Sset then P.V i else 1)/(if i∈Iset then P.V i else 1)))*_:=zi
 _ = ((∏ i∈Sset,P.V i)/(∏ i∈Iset,P.V i))*_:=by
  congr 1;rw[py];simp[Finset.prod_ite_mem]}
rw[h5,h6,wy (jz P Z0 t) (jz P Z0 s)];push_cast;ring}
 . have h0:¬(q0p t/\q0p s/\∀ i:Fin k,∀ h:Fin J,t.active i h.castSucc=s.active i h.castSucc):=fun h=>hc (v.mp h);rw[qu h0,qu hc];simp
def q1m {k J M0:ℕ} (P:PrimePoolData k) (Z0:Finset (ℤ × ℤ))
  (w0:{ z:ℤ × ℤ // z∈Z0 }) (s:LifetimeState P J M0 Z0):ℂ:=
 if s.w=w0/\(∀ i:Fin k,(s.inactive i).1.1=0)/\q0p s then 1 else 0
lemma qib {k J M0:ℕ} (P:PrimePoolData k) (Z0:Finset (ℤ × ℤ))
  (w0:{ z:ℤ × ℤ // z∈Z0 }) :
  q1k (jz (J:=J) (M0:=M0) P Z0) (q1m (J:=J) (M0:=M0) P Z0 w0)<=∏ i:Fin k,(qmw P i)^(J+1):=by
 have h1:q1k (jz (J:=J) (M0:=M0) P Z0)
   (q1m (J:=J) (M0:=M0) P Z0 w0)<=
   ∑ act:(i:Fin k)->Fin (J+1)->q01 P i,∏ i:Fin k,∏ h:Fin (J+1),q00 P i (act i h).1:=by
  let l:(i:Fin k)->q0s P M0 i:=fun i=>⟨⟨0,o4 M0⟩,Fin.elim0⟩;let o:((i:Fin k)->Fin (J+1)->q01 P i)->LifetimeState P J M0 Z0:=fun act=>⟨w0,act,l⟩
  have v:Function.Injective o:=by{
intro a b h6
cases h6
rfl}
  unfold q1k q1m
  calc
   ∑ s:LifetimeState P J M0 Z0,jz P Z0 s*‖if s.w=w0/\(∀ i,(s.inactive i).1.1=0)/\q0p s then (1:ℂ) else 0‖^2
     <= ∑ s∈qa.image o,jz P Z0 s:=by{
rw[<-bj (Finset.subset_univ (qa.image o))]
. refine qc fun s _=>?_
  by_cases hc:s.w=w0/\(∀ i,(s.inactive i).1.1=0)/\q0p s
  . rw[v8 hc];simp
  . rw[qu hc];simpa using q29 P Z0 s
. intro s _ h4
  have h3:¬(s.w=w0/\(∀ i,(s.inactive i).1.1=0)/\q0p s):=by{
rintro ⟨hw,hlen,_⟩;apply h4;rw[vl];refine ⟨s.active,qe _,?_⟩
cases s with
| mk sw sa si=>
 dsimp only[o,l] at hw hlen ⊢;subst hw;congr 1
 funext i
 rcases hi:si i with ⟨⟨len,hlen'⟩,fn⟩
 have h0:len=0:=(by simpa[hi] using hlen i);subst h0;refine Sigma.ext rfl (heq_of_eq ?_)
 funext x
 exact Fin.elim0 x}
  rw[qu h3];simp}
   _ = ∑ act:(i:Fin k)->Fin (J+1)->q01 P i,jz P Z0 (o act):=by rw[ba (fun a _ b _ h=>v h)]
   _ = ∑ act:(i:Fin k)->Fin (J+1)->q01 P i,∏ i:Fin k,∏ h:Fin (J+1),q00 P i (act i h).1:=by
    refine q6 rfl fun act _=>?_;unfold jz o l;simp
 have h2:(∑ act:(i:Fin k)->Fin (J+1)->q01 P i,∏ i:Fin k,∏ h:Fin (J+1),q00 P i (act i h).1)=∏ i:Fin k,(qmw P i)^(J+1):=by
  rw[(dl (fun i (g:Fin (J+1)->q01 P i)=>∏ h:Fin (J+1),q00 P i (g h).1)).symm];refine vx rfl fun i _=>?_;rw[(dl (fun (_ : Fin (J+1)) (p:q01 P i)=>q00 P i p.1)).symm];simp only[zr,wj,wn];congr 1;unfold qmw;rw[bv (P.pool i) (fun p=>q00 P i p)]
 exact h1.trans_eq h2
lemma qbs {k J M0:ℕ} (P:PrimePoolData k) (Z0:Finset (ℤ × ℤ))
  (o:{ z:ℤ × ℤ // z∈Z0 }) :
  q1k (jz (J:=J) (M0:=M0) P Z0)
   (q1m (J:=J) (M0:=M0) P Z0 o)<=1:=by
 refine (qib (J:=J) (M0:=M0) P Z0 o).trans ?_;have l:∀ i:Fin k,0<=qmw P i:=fun i=>qw fun p _=>(q1e P i p).le
 suffices ∀ (s:Finset (Fin k)),∏ i∈s,(qmw P i)^(J+1)<=1 from this qa
 intro s
 induction s using z5 with
 | empty=>simp
 | @insert a s ha ih=>
  rw[zm ha]
  exact ff (pow_le_one₀ (l a) (q86 P a))
   (zt fun i _=>gj (l i) _) ih
def q2r (T:ℕ) (A:Fin (T+1)->Finset ℕ) (p:ℕ):ℕ:=(if p∈A 0 then 1 else 0)+∑ t:Fin T,if p ∉ A t.castSucc/\p∈A t.succ then 1 else 0
lemma qom {T J:ℕ} (U:Finset ℕ) (A:Fin (T+1)->Finset ℕ)
  (z:∀ t,A t⊆U)
  (h0:(A 0).card=J+1)
  (v:∀ t:Fin T,(A t.succ \ A t.castSucc).card=1) :
  ∑ p∈U,q2r T A p=(J+1)+T:=by
 unfold q2r;rw[zc,qo];have o:(∑ p∈U,if p∈A 0 then (1:ℕ) else 0)=J+1:=by rw[<-cd,ol,Finset.inter_eq_right.mpr (z 0),h0]
 have i:∀ t:Fin T,(∑ p∈U,if p ∉ A t.castSucc/\p∈A t.succ then (1:ℕ) else 0)=1:=by{
intro t
have l:U.filter (fun p=>p ∉ A t.castSucc/\p∈A t.succ)=A t.succ \ A t.castSucc:=by
 ext p;simp only[q4,zg];constructor
 . rintro ⟨_,h1,h2⟩;exact ⟨h2,h1⟩
 . rintro ⟨h2,h1⟩;exact ⟨z t.succ h2,h1,h2⟩
rw[<-cd,l,v t]}
 rw[o,q6 rfl (fun t _=>i t),qz,wj,wn,kq,wh]
lemma qkc {k:ℕ} (P:PrimePoolData k) (i:Fin k) (p:ℕ)
  {l:ℕ} (h1:1<=l) :
  q00 P i p*(P.V i)^(-(l-1:ℤ))=(P.V i)^(-(l:ℤ))/((p:ℝ)+1):=by
 have o:P.V i≠0:=(P.V_pos i).ne';have h0:((p:ℝ)+1)≠0:=by positivity
 unfold q00;have z : -(l:ℤ)=-1+-((l-1:ℕ):ℤ):=by omega
 have v : -((l:ℤ)-1)=-((l-1:ℕ):ℤ):=by omega
 rw[v,z,zpow_add₀ o,zpow_neg_one];field_simp [o,h0]
lemma qfw {k J R:ℕ} (P:PrimePoolData k) (i:Fin k)
  (A:Fin (2*R+1)->Finset ℕ)
  (hA:∀ t,A t⊆P.pool i)
  (h0:(A 0).card=J+1)
  (h1:∀ t:Fin (2*R),(A t.succ \ A t.castSucc).card=1) :
  (∏ p∈(P.pool i).filter (fun p=>1<=q2r (2*R) A p),q00 P i p*(P.V i)^(-(q2r (2*R) A p-1:ℤ)))=(P.V i)^(-(((J+1)+2*R:ℕ):ℤ))*∏ p∈(P.pool i).filter (fun p=>1<=q2r (2*R) A p),(1:ℝ)/((p:ℝ)+1):=by
 set S_act:=(P.pool i).filter (fun p=>1<=q2r (2*R) A p);have h2:P.V i≠0:=(P.V_pos i).ne'
 have z :(∏ p∈S_act,q00 P i p*(P.V i)^(-(q2r (2*R) A p-1:ℤ)))=∏ p∈S_act,(P.V i)^(-(q2r (2*R) A p:ℤ))*((1:ℝ)/((p:ℝ)+1)):=by
  refine vx rfl fun p hp=>?_;have h3:1<=q2r (2*R) A p:=(q4.mp hp).2;rw[qkc P i p h3,div_eq_mul_one_div]
 rw[z,zi];congr 1
 have o:∑ p∈S_act,(-(q2r (2*R) A p:ℤ))=-(((J+1)+2*R:ℕ):ℤ):=by{
rw[rb];congr 1
have v:∑ p∈S_act,q2r (2*R) A p=(J+1)+2*R:=by
 rw[<-qom (P.pool i) A hA h0 h1];refine bj (zp _ _) fun p hp hpnot=>?_;simp only[S_act,q4,hp,bg,n9] at hpnot;omega
exact_mod_cast v}
 have l:∀ (s:Finset ℕ) (f:ℕ->ℤ),(∏ p∈s,(P.V i)^(f p))=(P.V i)^(∑ p∈s,f p):=by{
intro s f
induction s using z5 with
| empty=>simp
| insert a s ha ih=>
 rw[zm ha,yv ha,ih,zpow_add₀ h2]}
 rw[l,o]
lemma qjn {k J R:ℕ} (P:PrimePoolData k)
  (A:Fin k->Fin (2*R+1)->Finset ℕ)
  (hA:∀ i t,A i t⊆P.pool i)
  (h0:∀ i,(A i 0).card=J+1)
  (z:∀ i (t:Fin (2*R)),(A i t.succ \ A i t.castSucc).card=1) :
  (((J+1).factorial:ℝ)^k)*(∏ i:Fin k,∏ p∈(P.pool i).filter (fun p=>1<=q2r (2*R) (A i) p),q00 P i p*(P.V i)^(-(q2r (2*R) (A i) p-1:ℤ)))=((((J+1).factorial:ℝ)^k*(∏ i:Fin k,P.V i)^(-((J+1:ℕ):ℤ)))*(∏ i:Fin k,P.V i)^(-((2*R:ℕ):ℤ)))*(∏ i:Fin k,∏ p∈(P.pool i).filter (fun p=>1<=q2r (2*R) (A i) p),(1:ℝ)/((p:ℝ)+1)):=by
 have v:∀ i:Fin k,(∏ p∈(P.pool i).filter (fun p=>1<=q2r (2*R) (A i) p),q00 P i p*(P.V i)^(-(q2r (2*R) (A i) p-1:ℤ)))=(P.V i)^(-(((J+1)+2*R:ℕ):ℤ))*∏ p∈(P.pool i).filter (fun p=>1<=q2r (2*R) (A i) p),(1:ℝ)/((p:ℝ)+1):=fun i=>qfw P i (A i) (hA i) (h0 i) (z i);simp_rw[v,zi];have l:(∏ i:Fin k,P.V i)≠0:=sp.mpr fun i _=>(P.V_pos i).ne'
 have o :(∏ i:Fin k,(P.V i)^(-(((J+1)+2*R:ℕ):ℤ)))=(∏ i:Fin k,P.V i)^(-((J+1:ℕ):ℤ))*(∏ i:Fin k,P.V i)^(-((2*R:ℕ):ℤ)):=by
  rw[<-zpow_add₀ l,<-Finset.prod_zpow];congr 1;push_cast;ring
 rw[o];ring
end UndampedLifetimes
section CollisionRankEngine
private lemma q5a {n:ℕ} (i:ws (Fin n))
  (h:i.support.Nonempty) :
  (lr (i.support.max' h) (i (i.support.max' h))*i).support.card < i.support.card:=by
 set a:=i.support.max' h;set b:=i a;set v:=lr a b*i;have l:a∈i.support:=Finset.max'_mem _ h;have z:b≠a:=lz.mp l
 have h0:v.support⊆i.support.erase a:=by{
intro x hx;rw[lz] at hx;rw[gq,lz];constructor
. intro hxa;subst hxa;apply hx;simp[v,b]
. intro o
  apply hx;have hxa:x≠a:=fun h1=>z (by rw[h1] at o;exact o)
  have h5:x≠b:=by
   intro h1;have h4:i b=b:=h1 ▸ o;have h2:b=a:=i.injective h4;exact z h2
  simp[v,o,nk hxa h5]}
 have h3:(i.support.erase a).card< i.support.card:=Finset.card_erase_lt_of_mem l;exact (wk h0).trans_lt h3
def q0t {n:ℕ} (σ:ws (Fin n)):ℕ:=if h:σ.support.Nonempty then 1+q0t (lr (σ.support.max' h) (σ (σ.support.max' h))*σ)
 else 0
termination_by σ.support.card
decreasing_by
 exact q5a σ h
def q0o {n:ℕ} (σ:ws (Fin n)):List (Fin n × Fin n):=if h:σ.support.Nonempty then
  let a:=σ.support.max' h;let b:=σ a
  (a,b) :: q0o (lr a b*σ)
 else []
termination_by σ.support.card
decreasing_by
 exact q5a σ h
lemma qgn {n:ℕ} (i:ws (Fin n)) :q0t i=0<->i=1:=by{
rw[q0t]
split_ifs with h
. constructor
  . intro o;omega
  . intro l;subst l;simp at h
. simp only[true_iff];exact x3.mp (yu.mp h)}
lemma q3b {n:ℕ} (i:ws (Fin n)) :(q0o i).length=q0t i:=by{
induction hn:i.support.card using su generalizing i with
| ind k ih=>
 rw[q0o,q0t]
 split_ifs with h
 . simp only[List.length_cons];have l:(lr (i.support.max' h) (i (i.support.max' h))*i).support.card< k:=hn ▸ q5a i h;rw[ih _ l _ rfl];omega
 . rfl}
lemma qeh {n:ℕ} (l:ws (Fin n)) :l.support.card<=2*q0t l:=by{
induction hn:l.support.card using su generalizing l with
| ind k ih=>
 rw[q0t]
 split_ifs with h
 {
set a:=l.support.max' h;set b:=l a;set i:=lr a b*l;have h8:i.support.card< k:=hn ▸ q5a l h;have ha:=ih _ h8 i rfl
have h6:l.support⊆insert a (insert b i.support):=by{
intro x hx
by_cases o:x=a
. simp[o]
. by_cases v:x=b
  . simp[v]
  {
simp only[wz,o,v,false_or,lz];intro h5;have h1:l x≠x:=lz.mp hx;have z:lr a b (l x)=x:=h5
by_cases h3:l x=a
. rw[h3,Equiv.swap_apply_left] at z;exact v z.symm
. by_cases h4:l x=b
  . rw[h4,Equiv.swap_apply_right] at z;exact o z.symm
  . rw[nk h3 h4] at z;exact h1 z}}
have h7:l.support.card<=i.support.card+2:=by{
calc
  l.support.card<=(insert a (insert b i.support)).card:=wk h6
  _ <=(insert b i.support).card+1:=pd _ _
  _ <=(i.support.card+1)+1:=c8 (pd _ _) 1
  _ = i.support.card+2:=by omega}
omega}
 . have h0:l.support.card=0:=r6.mpr (yu.mp h);omega}
lemma qgh (n κ:ℕ) :(qa.filter fun σ:ws (Fin n)=>q0t σ=κ).card<=n^(2*κ):=by{
induction κ with
| zero=>
 have hg:(qa.filter fun σ:ws (Fin n)=>q0t σ=0)⊆{1}:=by
   intro σ h3;simp only[q4,qe,bg,qgn] at h3;simp[h3]
 exact (wk hg).trans (by simp)
| succ κ ih=>
 let S_next:=qa.filter fun σ:ws (Fin n)=>q0t σ=κ+1
 by_cases hb:n=0
 {
subst hb
have z:S_next=∅:=by
 rw[bs];intro σ h3;have hr:q0t σ=κ+1:=(q4.mp h3).2;have h1:σ=1:=Subsingleton.elim σ 1;rw[(qgn σ).mpr h1] at hr;omega
rw[show (qa.filter fun σ:ws (Fin 0)=>q0t σ=κ+1)=S_next from rfl,z,cr];exact Nat.zero_le _}
 {
let S_prev:=qa.filter fun σ:ws (Fin n)=>q0t σ=κ;let ha:=(qa:Finset (Fin n × Fin n)) ×ˢ S_prev
let f:ws (Fin n)->(Fin n × Fin n) × ws (Fin n):=fun σ=>if h:σ.support.Nonempty then ((σ.support.max' h,σ (σ.support.max' h)),lr (σ.support.max' h) (σ (σ.support.max' h))*σ)
 else ((⟨0,z6 hb⟩,⟨0,z6 hb⟩),1)
have h5:∀ σ∈S_next,f σ∈ha:=by{
intro σ h3;have hr:q0t σ=κ+1:=(q4.mp h3).2
have h7:σ.support.Nonempty:=by
 by_contra z;have h0:q0t σ=0:=(by rw[q0t,ll z]);omega
have hm:q0t (lr (σ.support.max' h7) (σ (σ.support.max' h7))*σ)=κ:=by
 rw[q0t,dc h7] at hr;omega
dsimp only[f];rw[dc h7];exact v9.mpr ⟨qe _,q4.mpr ⟨qe _,hm⟩⟩}
have h6:ko f S_next:=by
 intro i h8 l h9 heq;have hd:q0t i=κ+1:=(q4.mp h8).2;have he:q0t l=κ+1:=(q4.mp h9).2;have o:i.support.Nonempty:=(by by_contra z;rw[q0t,ll z] at hd;omega);have v:l.support.Nonempty:=(by by_contra z;rw[q0t,ll z] at he;omega);dsimp only[f] at heq;rw[dc o,dc v] at heq;have hi:i.support.max' o=l.support.max' v:=qt (fun x=>x.1.1) heq;have hj:i (i.support.max' o)=l (l.support.max' v):=qt (fun x=>x.1.2) heq;have hf:lr (i.support.max' o) (i (i.support.max' o))*i=lr (l.support.max' v) (l (l.support.max' v))*l:=qt Prod.snd heq;rw[hj,hi] at hf;exact mul_left_cancel hf
have h4:=zy f h5 h6;rw[fo,wj,l3,wn] at h4
calc
 S_next.card<=n*n*S_prev.card:=h4
 _ <=n*n*n^(2*κ):=ye (n*n) ih
 _ = n^(2*(κ+1)):=by ring}}
lemma qle {n:ℕ} {α:Type*} [DecidableEq α] (p:Fin n->α) :(∑ σ∈qa.filter (fun σ:ws (Fin n)=>∀ x,p (σ x)=p x),(Equiv.Perm.sign σ:ℤ))=if Function.Injective p then (1:ℤ) else 0:=by{
set F:=qa.filter (fun σ:ws (Fin n)=>∀ x,p (σ x)=p x)
by_cases i:Function.Injective p
. rw[v8 i]
  have hF:F={1}:=by{
ext σ;simp only[F,q4,qe,bg,zl];constructor
. intro h1;apply Equiv.ext;intro x;exact i (h1 x)
. rintro rfl x;rfl}
  rw[hF];simp
. rw[qu i];unfold Function.Injective at i;push Not at i;obtain ⟨a,b,h0,h6⟩:=i;let v:ws (Fin n):=lr a b
  have o:∀ x,p (v x)=p x:=by{
intro x
by_cases h4:x=a
. subst h4;simp[v,h0]
. by_cases h5:x=b
  . subst h5;simp[v,h0]
  . simp[v,nk h4 h5]}
  have l:∀ σ∈F,v*σ∈F:=by
   intro σ z;rw[q4] at z ⊢;exact ⟨qe _,fun x=>(o (σ x)).trans (z.2 x)⟩
  have h3:(∑ σ∈F,(Equiv.Perm.sign (v*σ):ℤ))=∑ σ∈F,(Equiv.Perm.sign σ:ℤ):=by{
refine cu (fun σ _=>v*σ) l ?_ ?_ (fun _ _=>rfl)
. intro h7 _ h8 _ h;exact mul_left_cancel h
. intro σ z;refine ⟨v*σ,l σ z,?_⟩;simp[v,<-w8]}
  have h2:(∑ σ∈F,(Equiv.Perm.sign σ:ℤ))=-(∑ σ∈F,(Equiv.Perm.sign σ:ℤ)):=by{
calc
  ∑ σ∈F,(Equiv.Perm.sign σ:ℤ)
   = ∑ σ∈F,(Equiv.Perm.sign (v*σ):ℤ):=h3.symm
  _ = ∑ σ∈F,-(Equiv.Perm.sign σ:ℤ):=by
    refine q6 rfl fun σ _=>?_;rw[dd,Equiv.Perm.sign_swap h6];simp
  _ = -(∑ σ∈F,(Equiv.Perm.sign σ:ℤ)):=by rw[rb]}
  omega}
lemma q5s {n:ℕ} (v:ws (Fin n)) :(∀ ab∈q0o v,ab.2< ab.1/\ab.1∈v.support/\ab.2∈v.support)/\((q0o v).map Prod.fst).Pairwise (·> ·):=by{
induction hn:v.support.card using su generalizing v with
| ind k ih=>
 rw[q0o]
 split_ifs with h
 {
set a:=v.support.max' h;set b:=v a;set h5:=lr a b*v;have z:a∈v.support:=Finset.max'_mem _ h;have h6:b≠a:=lz.mp z
have h0:b∈v.support:=by
  rw[lz];intro hd;exact h6 (v.injective hd)
have h7:b< a:=ki (Finset.le_max' _ b h0) h6
have i:h5.support⊆v.support.erase a:=by{
intro x hx;rw[lz] at hx;rw[gq,lz];refine ⟨?_,?_⟩
. rintro rfl;exact hx (by simp[h5,b])
. intro o
  apply hx;have he:x≠a:=fun h1=>h6 (by rw[h1] at o;exact o)
  have hf:x≠b:=fun h1=>h6 (v.injective (by rw[h1] at o;exact o))
  simp[h5,o,nk he hf]}
have ha:h5.support.card< k:=hn ▸ q5a v h;obtain ⟨h4,h8⟩:=ih _ ha h5 rfl;refine ⟨?_,?_⟩
. intro ab l
  rcases oz.mp l with rfl | htail
  . exact ⟨h7,z,h0⟩
  . obtain ⟨h1,h2,h3⟩:=h4 ab htail;exact ⟨h1,yy (i h2),yy (i h3)⟩
. simp only[xc,List.pairwise_cons];refine ⟨fun x hx=>?_,h8⟩;obtain ⟨ab,l,rfl⟩:=e8.mp hx;have h1:ab.1∈v.support.erase a:=i (h4 ab l).2.1;have hb:ab.1≠a:=(gq.mp h1).1;have h9:ab.1<=a:=Finset.le_max' _ ab.1 (yy h1);exact ki h9 hb}
 . have h1:v=1:=x3.mp (yu.mp h);subst h1;simp}
lemma q8i {n:ℕ} {α:Type*} (σ:ws (Fin n)) (p:Fin n->α) :(∀ x,p (σ x)=p x)<->(∀ ab∈q0o σ,p ab.1=p ab.2):=by{
induction hn:σ.support.card using su generalizing σ with
| ind k ih=>
 rw[q0o]
 split_ifs with h
 {
set a:=σ.support.max' h;set b:=σ a;set v:=lr a b*σ;have h8:v.support.card< k:=hn ▸ q5a σ h;have o:=ih _ h8 v rfl;constructor
. intro i ab z
  rcases oz.mp z with rfl | htail
  . exact (i a).symm
  {
apply o.mp _ ab htail;intro x
have l:∀ y,p (lr a b y)=p y:=by{
intro y
by_cases h0:y=a
. subst h0;simp[b,i a]
. by_cases h2:y=b
  . subst h2;simp[b,(i a).symm]
  . simp[nk h0 h2]}
exact (l (σ x)).trans (i x)}
. intro h5 x;have h6:p a=p b:=h5 (a,b) ld;have h4:∀ y,p (v y)=p y:=o.mpr fun ab hmem=>h5 ab (mu _ hmem)
  have l:∀ y,p (lr a b y)=p y:=by{
intro y
by_cases h0:y=a
. subst h0;simp[h6]
. by_cases h2:y=b
  . subst h2;simp[h6]
  . simp[nk h0 h2]}
  have h7:σ x=lr a b (v x):=(by simp[v,Equiv.Perm.mul_apply]);rw[h7,l (v x),h4 x]}
 . have h1:σ=1:=x3.mp (yu.mp h);subst h1;simp}
def qbt (θ:ℝ) (m:ℤ):ℂ:=wo ((2:ℂ)*(v4:ℂ)*Complex.I*(m:ℂ)*(θ:ℂ))
lemma qpd (i:ℝ) (m:ℤ):‖qbt i m‖=1:=by
 unfold qbt;have heq:(2:ℂ)*(v4:ℂ)*Complex.I*(m:ℂ)*(i:ℂ)=(((2*v4*(m:ℝ)*i:ℝ):ℂ))*Complex.I:=by push_cast;ring
 rw[heq];exact pt _
lemma ql1 (a b:ℕ) :(∫ θ in (0:ℝ)..1,qbt θ ((a:ℤ)-(b:ℤ)))=if a=b then (1:ℂ) else 0:=by{
by_cases l:a=b
. subst l;simp[qbt]
. rw[qu l]
  let m:ℤ:=(a:ℤ)-(b:ℤ);have hm:m≠0:=sd.mpr (by exact_mod_cast l)
  let c:ℂ:=(2:ℂ)*(v4:ℂ)*Complex.I*(m:ℂ)
  have hc:c≠0:=by
   have h3:(v4:ℂ)≠0:=cc.mpr tg;have h0:(m:ℂ)≠0:=ay.mpr hm;exact gw (gw (gw two_ne_zero h3) Complex.I_ne_zero) h0
  have v:(fun θ:ℝ=>qbt θ m)=fun θ:ℝ=>wo (c*(θ:ℂ)):=by
   funext θ;unfold qbt c;ring_nf
  rw[v]
  have i:∀ θ∈xl (0:ℝ) 1,HasDerivAt (fun x:ℝ=>wo (c*(x:ℂ))/c) (wo (c*(θ:ℂ))) θ:=by
   intro θ _;have h1:HasDerivAt (fun x:ℝ=>c*(x:ℂ)) c θ:=(by simpa using (Complex.ofRealCLM.hasDerivAt (x:=θ)).const_mul c);have h2:=h1.cexp.div_const c;simpa[mul_div_cancel_right₀ _ hc] using h2
  have z:IntervalIntegrable (fun θ:ℝ=>wo (c*(θ:ℂ))) z0 0 1:=
   (Continuous.intervalIntegrable (by fun_prop) 0 1)
  rw[dn i z]
  have o:wo (c*(1:ℂ))=1:=by
   have heq:c*(1:ℂ)=(m:ℂ)*(2*(v4:ℂ)*Complex.I):=(by unfold c;ring);rw[heq];exact nv m
  simp only[gl,fm,zk,o1,o,ks]}
def q0j:(m:ℕ)->((Fin m->ℝ)->ℂ)->ℂ
 | 0,F=>F Fin.elim0
 | m+1,F=>∫ θ in (0:ℝ)..1,q0j m (fun θs=>F (Fin.cons (α:=fun _=>ℝ) θ θs))
lemma q9v :∀ (m:ℕ) {α:Type*} [TopologicalSpace α] (F:α->(Fin m->ℝ)->ℂ),Continuous (fun p:α × (Fin m->ℝ)=>F p.1 p.2)->Continuous (fun a:α=>q0j m (F a))
 | 0,α,_,F,hF=>by{
have hcomp:Continuous (fun a:α=>(a,(Fin.elim0:Fin 0->ℝ))):=Continuous.prodMk continuous_id continuous_const;exact hF.comp hcomp}
 | m+1,α,_,F,hF=>by{
simp only[q0j]
have hinner:Continuous (fun p:(α × ℝ) × (Fin m->ℝ)=>F p.1.1 (Fin.cons (α:=fun _=>ℝ) p.1.2 p.2)):=by{
have l:Continuous (fun p:(α × ℝ) × (Fin m->ℝ)=>(p.1.1,Fin.cons (α:=fun _=>ℝ) p.1.2 p.2)):=by
 refine Continuous.prodMk (continuous_fst.comp continuous_fst) ?_;rw[continuous_pi_iff];intro i;refine Fin.cases ?_ ?_ i
 . exact continuous_snd.comp continuous_fst
 . intro j;exact (continuous_apply j).comp continuous_snd
exact hF.comp l}
have o:Continuous (fun p:α × ℝ=>q0j m (fun θs=>F p.1 (Fin.cons (α:=fun _=>ℝ) p.2 θs))):=q9v m
  (fun (p:α × ℝ) θs=>F p.1 (Fin.cons (α:=fun _=>ℝ) p.2 θs)) hinner
exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' o 0 1}
lemma qb1 :∀ (m:ℕ) (F:(Fin m->ℝ)->ℂ) {B:ℝ} (_hB:0<=B)
                       (_hbound:∀ θs,‖F θs‖<=B),
                       ‖q0j m F‖<=B
 | 0,F,_,_,hbound=>hbound Fin.elim0
 | m+1,F,B,hB,hbound=>by{
simp only[q0j]
have hinner:∀ θ∈Set.uIoc (0:ℝ) 1,‖q0j m (fun θs=>F (Fin.cons (α:=fun _=>ℝ) θ θs))‖<=B:=fun θ _=>qb1 m (fun θs=>F (Fin.cons (α:=fun _=>ℝ) θ θs)) hB
  (fun θs=>hbound (Fin.cons (α:=fun _=>ℝ) θ θs))
have hle:=my hinner;simpa using hle}
lemma q0w {z:Type*} (s:Finset z) :∀ (m:ℕ) (G:z->(Fin m->ℝ)->ℂ) (_hcont:∀ i∈s,Continuous (G i)),q0j m (fun θs=>∑ i∈s,G i θs)=∑ i∈s,q0j m (G i)
 | 0,G,_=>by simp[q0j]
 | m+1,G,hcont=>by{
simp only[q0j]
have hcongr:∀ θ:ℝ,q0j m (fun θs=>∑ i∈s,G i (Fin.cons (α:=fun _=>ℝ) θ θs))=∑ i∈s,q0j m (fun θs=>G i (Fin.cons (α:=fun _=>ℝ) θ θs)):=by{
intro θ
refine q0w s m
 (fun i θs=>G i (Fin.cons (α:=fun _=>ℝ) θ θs)) ?_
intro i v
have l:Continuous (fun θs:Fin m->ℝ=>Fin.cons (α:=fun _=>ℝ) θ θs):=by
 rw[continuous_pi_iff];intro j;refine Fin.cases continuous_const (fun k=>continuous_apply k) j
exact (hcont i v).comp l}
simp_rw[hcongr];rw[intervalIntegral.integral_finsetSum];intro i v
have o:Continuous (fun p:ℝ × (Fin m->ℝ)=>G i (Fin.cons (α:=fun _=>ℝ) p.1 p.2)):=by
 have l:Continuous (fun p:ℝ × (Fin m->ℝ)=>Fin.cons (α:=fun _=>ℝ) p.1 p.2):=by
  rw[continuous_pi_iff];intro j;refine Fin.cases continuous_fst (fun k=>(continuous_apply k).comp continuous_snd) j
 exact (hcont i v).comp l
exact (q9v m (fun θ θs=>G i (Fin.cons (α:=fun _=>ℝ) θ θs)) o).intervalIntegrable 0 1}
lemma q1y :∀ (m:ℕ) (c:ℂ) (F:(Fin m->ℝ)->ℂ),q0j m (fun θs=>c*F θs)=c*q0j m F
 | 0,_,_=>rfl
 | m+1,c,F=>by{
simp only[q0j];simp_rw[q1y m c];exact rf c _}
lemma qcd :∀ (m:ℕ) (g:Fin m->ℝ->ℂ),q0j m (fun θs=>∏ i:Fin m,g i (θs i))=∏ i:Fin m,∫ θ in (0:ℝ)..1,g i θ
 | 0,_=>by simp[q0j]
 | m+1,g=>by{
simp only[q0j,ri,ey,Fin.cons_succ];simp_rw[q1y m];rw[intervalIntegral.integral_mul_const];congr 1;exact qcd m (fun i=>g i.succ)}
def q7j {n:ℕ} (σ:ws (Fin n)) (θs:Fin (q0t σ)->ℝ) (x:Fin n):ℝ:=∑ r:Fin (q0t σ),
 let ab:=(q0o σ).get ⟨r.1,by rw[q3b];exact r.2⟩
 (if x=ab.1 then θs r else 0)-(if x=ab.2 then θs r else 0)
lemma q95 {n:ℕ} (l:ws (Fin n))
  (h0:Fin (q0t l)->ℝ) {x:Fin n} (hx:x ∉ l.support) :
  q7j l h0 x=0:=by
 unfold q7j;refine qx fun r _=>?_
 have o:(q0o l).get ⟨r.1,by rw[q3b];exact r.2⟩∈q0o l:=
  List.get_mem _ _
 have i:=(q5s l).1 _ o
 have v:x≠((q0o l).get ⟨r.1,by rw[q3b];exact r.2⟩).1:=
  fun h=>hx (h ▸ i.2.1)
 have z:x≠((q0o l).get ⟨r.1,by rw[q3b];exact r.2⟩).2:=
  fun h=>hx (h ▸ i.2.2)
 dsimp only;rw[qu v,qu z];ring
private lemma qie {o α:Type*} [TopologicalSpace α]
  (s:Finset o) (g:o->α->ℝ) (l:∀ i∈s,Continuous (g i)) :
  Continuous (fun a:α=>∑ i∈s,g i a):=by
 induction s using z5 with
 | empty=>simpa using (continuous_const:Continuous fun _ : α=>(0:ℝ))
 | insert a s ha ih=>
  have heq:(fun x:α=>∑ i∈insert a s,g i x)=fun x:α=>g a x+∑ i∈s,g i x:=by
   funext x;exact yv ha
  rw[heq]
  exact (l a (vo a s)).add
   (ih fun i hi=>l i (qv hi))
private lemma qcb {i:Type*} (P:Prop) [Decidable P] (r:i) :Continuous (fun θs:i->ℝ=>if P then θs r else 0):=by
 by_cases h:P
 . simpa[h] using (continuous_apply r:Continuous (fun θs:i->ℝ=>θs r))
 . simpa[h] using (continuous_const:Continuous (fun _ : i->ℝ=>(0:ℝ)))
lemma qmy {n:ℕ} (i:ws (Fin n)) (x:Fin n) :Continuous (fun θs:Fin (q0t i)->ℝ=>q7j i θs x):=by
 unfold q7j;refine qie qa _ fun r _=>?_;dsimp only;exact (qcb _ r).sub (qcb _ r)
lemma qae {n:ℕ} (l:ws (Fin n)) (p:Fin n->ℕ) :q0j (q0t l)
    (fun θs=>∏ x:Fin n,qbt (q7j l θs x) (p x:ℤ))=
    if ∀ x:Fin n,p (l x)=p x then (1:ℂ) else 0:=by
 have v:∀ θs:Fin (q0t l)->ℝ,(∏ x:Fin n,qbt (q7j l θs x) (p x:ℤ))=∏ r:Fin (q0t l),
     let i:=(q0o l).get ⟨r.1,by rw[q3b];exact r.2⟩
     qbt (θs r) ((p i.1:ℤ)-(p i.2:ℤ)):=by
   intro θs;unfold qbt;rw[<-Complex.exp_sum,<-Complex.exp_sum];congr 1
   have h7 :(∑ x:Fin n,(2:ℂ)*(v4:ℂ)*Complex.I*((p x:ℤ):ℂ)*(q7j l θs x:ℂ))=∑ r:Fin (q0t l),
      let i:=(q0o l).get ⟨r.1,by rw[q3b];exact r.2⟩
      (2:ℂ)*(v4:ℂ)*Complex.I*(((p i.1:ℤ)-(p i.2:ℤ):ℤ):ℂ)*(θs r:ℂ):=by
    unfold q7j;simp_rw[ml,qd];rw[qo];refine q6 rfl fun r _=>?_;set i:=(q0o l).get ⟨r.1,by rw[q3b];exact r.2⟩
    simp_rw[i6,u7];rw[ym]
    have ha:(∑ x:Fin n,(2:ℂ)*(v4:ℂ)*Complex.I*((p x:ℤ):ℂ)*((if x=i.1 then θs r else 0:ℝ):ℂ))=(2:ℂ)*(v4:ℂ)*Complex.I*((p i.1:ℤ):ℂ)*(θs r:ℂ):=by{
have h1:∀ x:Fin n,(2:ℂ)*(v4:ℂ)*Complex.I*((p x:ℤ):ℂ)*((if x=i.1 then θs r else 0:ℝ):ℂ)=if x=i.1 then (2:ℂ)*(v4:ℂ)*Complex.I*((p i.1:ℤ):ℂ)*(θs r:ℂ) else 0:=(by intro x;split_ifs with h <;> simp[h]);simp_rw[h1];simp}
    have hb:(∑ x:Fin n,(2:ℂ)*(v4:ℂ)*Complex.I*((p x:ℤ):ℂ)*((if x=i.2 then θs r else 0:ℝ):ℂ))=(2:ℂ)*(v4:ℂ)*Complex.I*((p i.2:ℤ):ℂ)*(θs r:ℂ):=by{
have h2:∀ x:Fin n,(2:ℂ)*(v4:ℂ)*Complex.I*((p x:ℤ):ℂ)*((if x=i.2 then θs r else 0:ℝ):ℂ)=if x=i.2 then (2:ℂ)*(v4:ℂ)*Complex.I*((p i.2:ℤ):ℂ)*(θs r:ℂ) else 0:=(by intro x;split_ifs with h <;> simp[h]);simp_rw[h2];simp}
    rw[ha,hb];push_cast;ring
   exact h7
 simp_rw[v]
 rw[qcd (q0t l) (fun r θ=>
   qbt θ ((p ((q0o l).get ⟨r.1,by rw[q3b];exact r.2⟩).1:ℤ) -
    (p ((q0o l).get ⟨r.1,by rw[q3b];exact r.2⟩).2:ℤ)))]
 simp_rw[ql1];have h0:=q8i l p
 by_cases o:∀ x:Fin n,p (l x)=p x
 . rw[v8 o];have h4:=h0.mp o;refine mq fun r _=>?_;exact v8 (h4 _ (List.get_mem _ _))
 {
rw[qu o]
have h3:¬(∀ i∈q0o l,p i.1=p i.2):=fun h=>o (h0.mpr h);push Not at h3;obtain ⟨i,z,h9⟩:=h3;obtain ⟨h8,h6⟩:=o2.mp z;let r:Fin (q0t l):=⟨h8.1,by rw[<-q3b l];exact h8.2⟩
refine ca (qe r) ?_;have h5:(q0o l).get ⟨r.1,by rw[q3b];exact r.2⟩=i:=h6
rw[h5];exact qu h9}
end CollisionRankEngine
section CollisionRankBound
lemma qos {q:ℝ} (i:0<=q) (h9:q<=1/2) (κ0 N:ℕ) :(∑ κ∈bz κ0 (N+1),q^κ)<=2*q^κ0:=by{
by_cases h7:κ0<=N
. have l:(∑ κ∈bz κ0 (N+1),q^κ)=q^κ0*∑ j∈qi (N+1 - κ0),q^j:=by
   rw[qd];refine cu (fun κ _=>κ - κ0) ?_ ?_ ?_ ?_
   . intro κ v;rw[kz] at v;rw[vv];omega
   . intro a ha b hb h4;rw[kz] at ha hb;omega
   . intro j hj;rw[vv] at hj;refine ⟨κ0+j,kz.mpr ⟨by omega,by omega⟩,by omega⟩
   . intro κ v;rw[kz] at v;rw[<-pow_add,show κ0+(κ - κ0)=κ by omega]
  rw[l]
  have o:(∑ j∈qi (N+1 - κ0),q^j)<=2:=by{
have h1:(1-q)*(∑ j∈qi (N+1 - κ0),q^j)=1-q^(N+1 - κ0):=by
 have h:=geom_sum_mul q (N+1 - κ0);linarith
have h8:0<=q^(N+1 - κ0):=gj i _;have h2:(1/2:ℝ)<=1-q:=(by linarith);have h0:0<=∑ j∈qi (N+1 - κ0),q^j:=qw fun j _=>gj i _;nlinarith}
  exact (q5 o (gj i κ0)).trans_eq (wy _ 2)
. have z:bz κ0 (N+1)=∅:=Finset.Ico_eq_empty (by omega)
  rw[z,fc];exact qs (by norm_num) (gj i κ0)}
lemma qkh
  {nB R κ0:ℕ} {L E0 E1 c_crude C_atom Δ lam1 C_low C0:ℝ}
  (Iterm:ws (Fin nB)->ℂ)
  (hL:2<=L) (hR:1<=R)
  (jb:E1=E0+5) (hE0:0<=E0)
  (hc:0<=c_crude) (hCatom:0<=C_atom) (hΔ:0<=Δ)
  (hlam1:0< lam1) (hClow:0<=C_low)
  (h_small_q:C_atom*((nB:ℝ)^2)*Δ<=qb (-(lam1/2)))
  (h_half:qb (-(lam1/2))<=1/2)
  (h_κ0_hi:(C0*(2*(R:ℝ)*q3 L))/lam1<=(κ0:ℝ))
  (hC0:2*(2*c_crude+E0+5)<=C0)
  (h_κ0_lo:1<=κ0->((κ0:ℝ)*(2*q3 (max (nB:ℝ) 1)+2*(c_crude+E1)*q3 L))+q3 (κ0:ℝ)<=2*(R:ℝ)*q3 L)
  (h_high:∀ σ:ws (Fin nB),‖Iterm σ‖<=L^(c_crude*(2*(R:ℝ)+1))*(C_atom*Δ)^(q0t σ))
  (h_low:∀ σ:ws (Fin nB),q0t σ< κ0->‖Iterm σ‖<=C_low*L^(-(E1*(2*(R:ℝ)))+2*(c_crude+E1)*(q0t σ:ℝ))) :
  ‖∑ σ:ws (Fin nB),((Equiv.Perm.sign σ:ℤ):ℂ)*Iterm σ‖<=(2+C_low)*L^(-(2*(R:ℝ))*(E0+4)):=by
 have i:0< L:=by linarith
 have hl:1< L:=by linarith
 have l:0< q3 L:=fb hl;have k2:(0:ℝ)<(R:ℝ):=by exact_mod_cast (show 0< R by omega)
 have he:∀ σ:ws (Fin nB),q0t σ<=nB:=by{
intro σ
have hy:∀ (τ:ws (Fin nB)),q0t τ<=τ.support.card:=by{
intro τ
induction hn:τ.support.card using su generalizing τ with
| ind k ih=>
 rw[q0t]
 split_ifs with h
 . have u2:=q5a τ h;have uv:=ih _ (hn ▸ u2) _ rfl;omega
 . omega}
exact (hy σ).trans (by simpa using p4 σ.support)}
 have k0:‖∑ σ:ws (Fin nB),((Equiv.Perm.sign σ:ℤ):ℂ)*Iterm σ‖<=∑ κ∈qi (nB+1),∑ σ∈qa.filter (fun σ:ws (Fin nB)=>q0t σ=κ),‖Iterm σ‖:=by{
have hp:‖∑ σ:ws (Fin nB),((Equiv.Perm.sign σ:ℤ):ℂ)*Iterm σ‖<=∑ σ:ws (Fin nB),‖Iterm σ‖:=by{
calc
 _ <=∑ σ:ws (Fin nB),‖((Equiv.Perm.sign σ:ℤ):ℂ)*Iterm σ‖:=zh _ _
 _ = ∑ σ:ws (Fin nB),‖Iterm σ‖:=by{
refine q6 rfl fun σ _=>?_;rw[vn]
have hs:‖((Equiv.Perm.sign σ:ℤ):ℂ)‖=1:=by
 rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with h1 | h1 <;> simp[h1]
rw[hs,zf]}}
have ho:(∑ σ:ws (Fin nB),‖Iterm σ‖)=∑ κ∈qi (nB+1),∑ σ∈qa.filter (fun σ:ws (Fin nB)=>q0t σ=κ),‖Iterm σ‖:=by
  rw[<-mj (g:=q0t)];intro σ _;exact vv.mpr (Nat.lt_succ_of_le (he σ))
exact hp.trans_eq ho}
 have hu :(∑ κ∈qi (nB+1),∑ σ∈qa.filter (fun σ:ws (Fin nB)=>q0t σ=κ),‖Iterm σ‖)=(∑ κ∈(qi (nB+1)).filter (fun κ=>κ< κ0),∑ σ∈qa.filter (fun σ:ws (Fin nB)=>q0t σ=κ),‖Iterm σ‖)+(∑ κ∈(qi (nB+1)).filter (fun κ=>¬(κ< κ0)),∑ σ∈qa.filter (fun σ:ws (Fin nB)=>q0t σ=κ),‖Iterm σ‖):=(bw _ _ _).symm
 have h4 :(∑ κ∈(qi (nB+1)).filter (fun κ=>¬(κ< κ0)),∑ σ∈qa.filter (fun σ:ws (Fin nB)=>q0t σ=κ),‖Iterm σ‖)<=2*L^(-(2*(R:ℝ))*(E0+4)):=by{
have hb:(qi (nB+1)).filter (fun κ=>¬(κ< κ0))=bz κ0 (nB+1):=by
  ext κ;simp only[q4,vv,kz,rd];exact ⟨fun ⟨h1,h2⟩=>⟨h2,h1⟩,fun ⟨h2,h1⟩=>⟨h1,h2⟩⟩
rw[hb];set q:ℝ:=C_atom*((nB:ℝ)^2)*Δ;have js:0<=q:=by positivity
have hi:q<=qb (-(lam1/2)):=h_small_q;have hg:q<=1/2:=hi.trans h_half
have h9:∀ κ∈bz κ0 (nB+1),(∑ σ∈qa.filter (fun σ:ws (Fin nB)=>q0t σ=κ),‖Iterm σ‖)<=L^(c_crude*(2*(R:ℝ)+1))*q^κ:=by{
intro κ _
have h5:∀ σ∈qa.filter (fun σ:ws (Fin nB)=>q0t σ=κ),‖Iterm σ‖<=L^(c_crude*(2*(R:ℝ)+1))*(C_atom*Δ)^κ:=by
 intro σ j1;have hr:=(q4.mp j1).2;simpa[hr] using h_high σ
calc
 _ <=∑ _σ∈qa.filter (fun σ:ws (Fin nB)=>q0t σ=κ),L^(c_crude*(2*(R:ℝ)+1))*(C_atom*Δ)^κ:=qc h5
 _ = ((qa.filter (fun σ:ws (Fin nB)=>q0t σ=κ)).card:ℝ)*(L^(c_crude*(2*(R:ℝ)+1))*(C_atom*Δ)^κ):=by rw[qz,w4]
 _ <=((nB^(2*κ):ℕ):ℝ)*(L^(c_crude*(2*(R:ℝ)+1))*(C_atom*Δ)^κ):=by
  refine q7 ?_ (by positivity)
  exact_mod_cast qgh nB κ
 _ = L^(c_crude*(2*(R:ℝ)+1))*q^κ:=by
  dsimp only[q];rw[kj,pow_mul,b6,b6];ring}
have h1:(∑ κ∈bz κ0 (nB+1),∑ σ∈qa.filter (fun σ:ws (Fin nB)=>q0t σ=κ),‖Iterm σ‖)<=L^(c_crude*(2*(R:ℝ)+1))*(2*q^κ0):=by{
calc
 _ <=∑ κ∈bz κ0 (nB+1),L^(c_crude*(2*(R:ℝ)+1))*q^κ:=qc h9
 _ = L^(c_crude*(2*(R:ℝ)+1))*∑ κ∈bz κ0 (nB+1),q^κ:=(qd _ _ _).symm
 _ <=L^(c_crude*(2*(R:ℝ)+1))*(2*q^κ0):=
  q5 (qos js hg κ0 nB) (by positivity)}
have ht:q^κ0<=L^(-(C0*(R:ℝ))):=by{
calc
 q^κ0<=(qb (-(lam1/2)))^κ0:=qp js hi κ0
 _ = qb (-(lam1/2)*(κ0:ℝ)):=by rw[<-gd];congr 1;ring
 _ <=qb (-(C0*(R:ℝ))*q3 L):=by{
apply w9.mpr
have uf:C0*(2*(R:ℝ)*q3 L)<=lam1*(κ0:ℝ):=by
 have:=(vy hlam1).mp h_κ0_hi;linarith
linarith}
 _ = L^(-(C0*(R:ℝ))):=by rw[gv i,wy]}
have hw:L^(c_crude*(2*(R:ℝ)+1))*L^(-(C0*(R:ℝ)))<=L^(-(2*(R:ℝ))*(E0+4)):=by
  rw[<-vh i];apply qg (by linarith)
  have up:(1:ℝ)<=(R:ℝ):=(by exact_mod_cast hR);nlinarith
calc
  _ <=L^(c_crude*(2*(R:ℝ)+1))*(2*q^κ0):=h1
  _ = 2*(L^(c_crude*(2*(R:ℝ)+1))*q^κ0):=by ring
  _ <=2*(L^(c_crude*(2*(R:ℝ)+1))*L^(-(C0*(R:ℝ)))):=
   q5 (q5 ht (by positivity)) (by norm_num)
  _ <=2*L^(-(2*(R:ℝ))*(E0+4)):=
   q5 hw (by norm_num)}
 have hd :(∑ κ∈(qi (nB+1)).filter (fun κ=>κ< κ0),∑ σ∈qa.filter (fun σ:ws (Fin nB)=>q0t σ=κ),‖Iterm σ‖)<=C_low*L^(-(2*(R:ℝ))*(E0+4)):=by{
by_cases h6:κ0=0
. subst h6;have ji:(qi (nB+1)).filter (fun κ=>κ<0)=∅:=(by ext κ;simp);rw[ji,fc];exact qs hClow (by positivity)
. have hf:1<=κ0:=by omega
  have o:(0:ℝ)<(κ0:ℝ):=by exact_mod_cast (show 0< κ0 by omega)
  have v:=h_κ0_lo hf;have ja:(1:ℝ)<=max (nB:ℝ) 1:=vf _ _;have hv:(nB:ℝ)<=max (nB:ℝ) 1:=vk _ _;have j2:0<=q3 (max (nB:ℝ) 1):=w7 ja;have k1:0<=E1:=(by linarith)
  have ha:∀ κ∈(qi (nB+1)).filter (fun κ=>κ< κ0),(∑ σ∈qa.filter (fun σ:ws (Fin nB)=>q0t σ=κ),‖Iterm σ‖)<=(C_low/(κ0:ℝ))*L^(-(2*(R:ℝ))*(E0+4)):=by{
intro κ hz;have hj:κ< κ0:=(q4.mp hz).2;have j0:(κ:ℝ)<=(κ0:ℝ):=(by exact_mod_cast hj.le)
have h5:∀ σ∈qa.filter (fun σ:ws (Fin nB)=>q0t σ=κ),‖Iterm σ‖<=C_low*L^(-(E1*(2*(R:ℝ)))+2*(c_crude+E1)*(κ:ℝ)):=by
 intro σ j1;have hr:=(q4.mp j1).2;simpa[hr] using h_low σ (hr ▸ hj)
have h7:((qa.filter (fun σ:ws (Fin nB)=>q0t σ=κ)).card:ℝ)<=(max (nB:ℝ) 1)^(2*κ):=by
 calc
  _ <=((nB^(2*κ):ℕ):ℝ):=by exact_mod_cast qgh nB κ
  _ = (nB:ℝ)^(2*κ):=kj nB (2*κ)
  _ <=(max (nB:ℝ) 1)^(2*κ):=qp (qf _) hv _
have z:(max (nB:ℝ) 1)^(2*κ)*L^(-(E1*(2*(R:ℝ)))+2*(c_crude+E1)*(κ:ℝ))<=(1/(κ0:ℝ))*L^(-(2*(R:ℝ))*(E0+4)):=by{
have hq:0< max (nB:ℝ) 1:=y6 zero_lt_one ja;rw[<-qq,gv hq,gv i,gv i,<-bx];have h8:(1/(κ0:ℝ))*qb (q3 L*(-(2*(R:ℝ))*(E0+4)))=qb (-Real.log (κ0:ℝ)+q3 L*(-(2*(R:ℝ))*(E0+4))):=(by rw[bx,s7,cl o,de]);rw[h8];apply w9.mpr
have h3:(κ:ℝ)*(2*q3 (max (nB:ℝ) 1)+2*(c_crude+E1)*q3 L)<=(κ0:ℝ)*(2*q3 (max (nB:ℝ) 1)+2*(c_crude+E1)*q3 L):=by
 refine q7 j0 ?_;have : 0<=(c_crude+E1)*q3 L:=qs (by linarith) l.le
 linarith
have hm:((2*κ:ℕ):ℝ)=2*(κ:ℝ):=(by push_cast;ring);rw[hm,jb];rw[jb] at h3 v;nlinarith [h3,v,l]}
calc
 _ <=∑ _σ∈qa.filter (fun σ:ws (Fin nB)=>q0t σ=κ),C_low*L^(-(E1*(2*(R:ℝ)))+2*(c_crude+E1)*(κ:ℝ)):=qc h5
 _ = ((qa.filter (fun σ:ws (Fin nB)=>q0t σ=κ)).card:ℝ)*(C_low*L^(-(E1*(2*(R:ℝ)))+2*(c_crude+E1)*(κ:ℝ))):=by rw[qz,w4]
 _ <=(max (nB:ℝ) 1)^(2*κ)*(C_low*L^(-(E1*(2*(R:ℝ)))+2*(c_crude+E1)*(κ:ℝ))):=
  q7 h7 (by positivity)
 _ = C_low*((max (nB:ℝ) 1)^(2*κ)*
   L^(-(E1*(2*(R:ℝ)))+2*(c_crude+E1)*(κ:ℝ))):=by ring
 _ <=C_low*((1/(κ0:ℝ))*L^(-(2*(R:ℝ))*(E0+4))):=q5 z hClow
 _ = (C_low/(κ0:ℝ))*L^(-(2*(R:ℝ))*(E0+4)):=by ring}
  have h0:(((qi (nB+1)).filter (fun κ=>κ< κ0)).card:ℝ)<=(κ0:ℝ):=by{
have jt:(qi (nB+1)).filter (fun κ=>κ< κ0)⊆qi κ0:=by
 intro κ hz;exact vv.mpr (q4.mp hz).2
have u1:=(wk jt).trans_eq (ky κ0);exact_mod_cast u1}
  calc
   _ <=∑ _κ∈(qi (nB+1)).filter (fun κ=>κ< κ0),(C_low/(κ0:ℝ))*L^(-(2*(R:ℝ))*(E0+4)):=qc ha
   _ = (((qi (nB+1)).filter (fun κ=>κ< κ0)).card:ℝ)*((C_low/(κ0:ℝ))*L^(-(2*(R:ℝ))*(E0+4))):=by rw[qz,w4]
   _ <=(κ0:ℝ)*((C_low/(κ0:ℝ))*L^(-(2*(R:ℝ))*(E0+4))):=
    q7 h0 (by positivity)
   _ = C_low*L^(-(2*(R:ℝ))*(E0+4)):=by
    have u3:(κ0:ℝ)≠0:=o.ne';field_simp [u3]}
 linarith [k0,hu,h4,hd]
lemma qkm {S:Type*} [Fintype S] [DecidableEq S]
  {μ:S->ℝ} (h2:∀ s,0<=μ s)
  {nB R:ℕ} (σ:ws (Fin nB))
  {L E1 c_crude:ℝ} (hL:1<=L) (hb:0<=E1) (hc:0<=c_crude)
  (v:S->ℂ)
  (Emod:(Fin (q0t σ)->ℝ)->Fin (2*R)->S->S->ℂ)
  (i:Finset (Fin (2*R)))
  (o:i.card<=2*q0t σ)
  (h0:∀ θs (j:Fin (2*R)),j ∉ i->q0x μ (Emod θs j) (L^(-E1)))
  (h4:∀ θs (j:Fin (2*R)),j∈i->q0x μ (Emod θs j) (L^c_crude)) :
  ‖q0j (q0t σ) (fun θs=>q2c μ v (q2o μ (2*R) (Emod θs) v))‖<=q1k μ v*L^(-(E1*(2*(R:ℝ)))+2*(c_crude+E1)*(q0t σ:ℝ)):=by
 have l:0< L:=y6 zero_lt_one hL
 refine qb1 (q0t σ) _
  (qs (q3z h2 v) (vg l.le _)) fun θs=>?_
 let B:Fin (2*R)->ℝ:=fun j=>if j∈i then L^c_crude else L^(-E1)
 have hB:∀ j,q0x μ (Emod θs j) (B j):=by{
intro j;dsimp only[B]
split_ifs with hj
. exact h4 θs j hj
. exact h0 θs j hj}
 have h8:=qiy h2 (2*R) (Emod θs) B hB v v
 have h5:(∏ j:Fin (2*R),B j)<=L^(-(E1*(2*(R:ℝ)))+2*(c_crude+E1)*(q0t σ:ℝ)):=by{
have z:(∏ j:Fin (2*R),B j)=(∏ j∈i,L^c_crude)*(∏ j∈(qa:Finset (Fin (2*R))) \ i,L^(-E1)):=by{
rw[<-fs qa (fun j=>j∈i) B];congr 1
. have hf:qa.filter (fun j=>j∈i)=i:=by
   ext j;simp
  rw[hf];refine vx rfl fun j hj=>by simp[B,hj]
. have hf:qa.filter (fun j=>j ∉ i)=qa \ i:=by
   ext j;simp
  rw[hf]
  refine vx rfl fun j hj=>by
   have h6:=(zg.mp hj).2;simp[B,h6]}
rw[z,zr,zr,ra (Finset.subset_univ _),wj,wn];rw[<-qq (L^c_crude),<-qq (L^(-E1)),← z3 l.le,<-z3 l.le,<-vh l];apply qg hL;have h1:i.card<=2*R:=by simpa using p4 i
have h7:(i.card:ℝ)<=2*(q0t σ:ℝ):=by exact_mod_cast o
rw[di h1,zj,l4];nlinarith}
 calc
  ‖q2c μ v (q2o μ (2*R) (Emod θs) v)‖
     <= (∏ j:Fin (2*R),B j)*q26 μ v*q26 μ v:=h8
  _ = (∏ j:Fin (2*R),B j)*q1k μ v:=by rw[w8,<-sq,qat h2]
  _ <=L^(-(E1*(2*(R:ℝ)))+2*(c_crude+E1)*(q0t σ:ℝ))*q1k μ v:=q7 h5 (q3z h2 v)
  _ = q1k μ v*L^(-(E1*(2*(R:ℝ)))+2*(c_crude+E1)*(q0t σ:ℝ)):=by ring
end CollisionRankBound
section MinorArcAssembly
structure MinorOpBundle where
 State:Type
 [fintypeState:Fintype State]
 [decEqState:DecidableEq State]
 μ:State->ℝ
 μ_nonneg:∀ s,0<=μ s
 nB:ℕ
 R_pow:ℕ
 κ0:ℕ
 L:ℝ
 D:ℝ
 Y:ℝ
 M:ℝ
 N:ℝ
 E0:ℝ
 C_exp:ℝ
 c_crude:ℝ
 C_atom:ℝ
 Δ:ℝ
 lam1:ℝ
 C0:ℝ
 C_low:ℝ
 hL:2<=L
 hD:0< D
 hY:0< Y
 hM:0< M
 hN:0< N
 hE0:0<=E0
 hc:0<=c_crude
 hCatom:0<=C_atom
 hΔ:0<=Δ
 hlam1:0< lam1
 hClow:0<=C_low
 h_small_q:C_atom*((nB:ℝ)^2)*Δ<=qb (-(lam1/2))
 h_half:qb (-(lam1/2))<=1/2
 h_κ0_hi:(C0*(2*((2^R_pow:ℕ):ℝ)*q3 L))/lam1<=(κ0:ℝ)
 hC0:2*(2*c_crude+E0+5)<=C0
 h_κ0_lo:1<=κ0->((κ0:ℝ)*(2*q3 (max (nB:ℝ) 1)+2*(c_crude+(E0+5))*q3 L))+q3 (κ0:ℝ)<=2*((2^R_pow:ℕ):ℝ)*q3 L
 E_unlink:Fin (2*2^R_pow)->State->State->ℂ
 E_link_raw:Fin (2*2^R_pow)->State->State->ℂ
 E_link_maj:Fin (2*2^R_pow)->State->State->ℂ
 unlinked_minor_op_norm:∀ j,q0x μ (E_unlink j) (L^(-(E0+5))/3)
 linked_raw_op_norm:∀ j,q0x μ (E_link_raw j) (L^(-(E0+5))/3)
 linked_maj_op_norm:∀ j,q0x μ (E_link_maj j) (L^(-(E0+5))/3)
 T_R:ℝ
 hTR_nonneg:0<=T_R
 Iterm:ws (Fin nB)->ℂ
 C_avg:ℝ
 hCavg:0<=C_avg
 root_average_bridge :
  |T_R/(D*Y*M*N) - (∑ σ:ws (Fin nB),((Equiv.Perm.sign σ:ℤ):ℂ)*Iterm σ).re|<=C_avg*L^(-(2*((2^R_pow:ℕ):ℝ))*(E0+4))
 h_high:∀ σ:ws (Fin nB),‖Iterm σ‖<=L^(c_crude*(2*((2^R_pow:ℕ):ℝ)+1))*(C_atom*Δ)^(q0t σ)
 h_low:∀ σ:ws (Fin nB),q0t σ< κ0->‖Iterm σ‖<=C_low*L^(-((E0+5)*(2*((2^R_pow:ℕ):ℝ)))+2*(c_crude+(E0+5))*(q0t σ:ℝ))
 pair_val:ℂ
 f_norm:ℝ
 sup_f:ℝ
 C_interp:ℝ
 C_DY:ℝ
 C_f:ℝ
 hf_norm_nn:0<=f_norm
 hsup_f_nn:0<=sup_f
 hCinterp:0<=C_interp
 hCDY:0<=C_DY
 hCf:0<=C_f
 h_f_norm_le:f_norm<=C_f*vq (D*Y*M*N)*L^(2*C_exp)
 h_sup_f_le:sup_f<=L^(2*C_exp)
 h_DY_rpow:(D*Y)^(1/(2*((2^R_pow:ℕ):ℝ)))<=C_DY
 h_block_interp :‖pair_val‖<=C_interp*f_norm^((2:ℝ)-1/((2^R_pow:ℕ):ℝ))*(D*Y*sup_f^2*T_R)^(1/(2*((2^R_pow:ℕ):ℝ)))
instance (B:MinorOpBundle):Fintype B.State:=B.fintypeState
instance (B:MinorOpBundle):DecidableEq B.State:=B.decEqState
lemma qm6 (B:MinorOpBundle) :B.T_R/(B.D*B.Y*B.M*B.N)<=(2+B.C_low+B.C_avg)*B.L^(-(2*((2^B.R_pow:ℕ):ℝ))*(B.E0+4)):=by{
have l:1<=2^B.R_pow:=ro
have o:=qkh
 (nB:=B.nB) (R:=2^B.R_pow) (κ0:=B.κ0)
 (L:=B.L) (E0:=B.E0) (E1:=B.E0+5) (c_crude:=B.c_crude)
 (C_atom:=B.C_atom) (Δ:=B.Δ) (lam1:=B.lam1) (C_low:=B.C_low) (C0:=B.C0)
 B.Iterm B.hL l rfl B.hE0 B.hc B.hCatom B.hΔ B.hlam1 B.hClow
 B.h_small_q B.h_half B.h_κ0_hi B.hC0 B.h_κ0_lo B.h_high B.h_low
have v:|(∑ σ:ws (Fin B.nB),((Equiv.Perm.sign σ:ℤ):ℂ)*B.Iterm σ).re|<=(2+B.C_low)*B.L^(-(2*((2^B.R_pow:ℕ):ℝ))*(B.E0+4)):=(ns _).trans o;have i:=(d5.mp B.root_average_bridge).2;have z:=(d5.mp v).2;linarith}
lemma qii (B:MinorOpBundle)
  (hq:1<=B.C_f) (_hl:0<=B.C_exp) :
  ‖B.pair_val‖<=B.C_interp*B.C_f^2*B.C_DY*(2+B.C_low+B.C_avg)^(1/(2*((2^B.R_pow:ℕ):ℝ)))*(B.D*B.Y*B.M*B.N)*B.L^(4*B.C_exp-(B.E0+4)):=by
 set R:ℕ:=2^B.R_pow;have h3:0< R:=ru B.R_pow;have z:(0:ℝ)<(R:ℝ):=by exact_mod_cast h3
 have hp:(0:ℝ)<2*(R:ℝ):=by positivity
 have h9:(1:ℝ)<=(R:ℝ):=by exact_mod_cast (show 1<=R by exact ro)
 have i:0< B.D*B.Y*B.M*B.N:=by have:=B.hD;have:=B.hY;have:=B.hM;have:=B.hN;positivity
 have l:0< B.L:=by linarith [B.hL]
 have hv:=qm6 B;have hj:B.T_R<=(B.D*B.Y*B.M*B.N)*((2+B.C_low+B.C_avg)*B.L^(-(2*(R:ℝ))*(B.E0+4))):=by rwa[vy i,wy] at hv
 have h4:0<=(2:ℝ)-1/(R:ℝ):=by
  have : 1/(R:ℝ)<=1:=div_le_one_of_le₀ h9 z.le;linarith
 have h7:B.f_norm^((2:ℝ)-1/(R:ℝ))<=B.C_f^2*(B.D*B.Y*B.M*B.N)^(1-1/(2*(R:ℝ)))*B.L^(2*B.C_exp*(2-1/(R:ℝ))):=by{
have h1:=z2 B.hf_norm_nn B.h_f_norm_le h4
rw[Real.mul_rpow (qs B.hCf (c6 _)) (by positivity),
 Real.mul_rpow B.hCf (c6 _)] at h1
have ha:B.C_f^((2:ℝ)-1/(R:ℝ))<=B.C_f^2:=by
 have hu:(0:ℝ)<1/(R:ℝ):=(by positivity);rw[<-qq B.C_f 2,l4];exact qg hq (by linarith)
have h6:(vq (B.D*B.Y*B.M*B.N))^((2:ℝ)-1/(R:ℝ))=(B.D*B.Y*B.M*B.N)^(1-1/(2*(R:ℝ))):=by
 rw[ux,<-z3 i.le];congr 1;field_simp [z.ne']
have hi:(B.L^(2*B.C_exp))^((2:ℝ)-1/(R:ℝ))=B.L^(2*B.C_exp*(2-1/(R:ℝ))):=(z3 l.le _ _).symm;rw[h6,hi] at h1
exact h1.trans (q7
 (q7 ha (by positivity)) (by positivity))}
 have h2:(B.D*B.Y*B.sup_f^2*B.T_R)^(1/(2*(R:ℝ)))<=B.C_DY*(2+B.C_low+B.C_avg)^(1/(2*(R:ℝ)))*(B.D*B.Y*B.M*B.N)^(1/(2*(R:ℝ)))*B.L^(2*B.C_exp/(R:ℝ)-(B.E0+4)):=by{
have ho:B.sup_f^2<=B.L^(4*B.C_exp):=by
 calc
  B.sup_f^2<=(B.L^(2*B.C_exp))^2:=qp B.hsup_f_nn B.h_sup_f_le 2
  _ = B.L^(4*B.C_exp):=by rw[<-qq,<-z3 l.le];congr 1;ring
have h8:B.D*B.Y*B.sup_f^2*B.T_R<=(B.D*B.Y)*(2+B.C_low+B.C_avg)*(B.D*B.Y*B.M*B.N)*(B.L^(4*B.C_exp)*B.L^(-(2*(R:ℝ))*(B.E0+4))):=by
 have o:0< B.D*B.Y:=b9 B.hD B.hY;have hn:B.D*B.Y*B.sup_f^2<=B.D*B.Y*B.L^(4*B.C_exp):=q5 ho o.le;have ht:=ql hn hj B.hTR_nonneg (by positivity)
 linarith [show (B.D*B.Y*B.L^(4*B.C_exp))*((B.D*B.Y*B.M*B.N)*((2+B.C_low+B.C_avg)*B.L^(-(2*(R:ℝ))*(B.E0+4))))=(B.D*B.Y)*(2+B.C_low+B.C_avg)*(B.D*B.Y*B.M*B.N)*
   (B.L^(4*B.C_exp)*B.L^(-(2*(R:ℝ))*(B.E0+4))) by ring]
have v:0<=2+B.C_low+B.C_avg:=by linarith [B.hClow,B.hCavg]
have o:0< B.D*B.Y:=b9 B.hD B.hY
have hg:=z2
 (qs (qs o.le (z4 _)) B.hTR_nonneg)
 h8 (by positivity:(0:ℝ)<=1/(2*(R:ℝ)))
have hf :((B.D*B.Y)*(2+B.C_low+B.C_avg)*(B.D*B.Y*B.M*B.N)*(B.L^(4*B.C_exp)*B.L^(-(2*(R:ℝ))*(B.E0+4))))^(1/(2*(R:ℝ)))=(B.D*B.Y)^(1/(2*(R:ℝ)))*(2+B.C_low+B.C_avg)^(1/(2*(R:ℝ)))*(B.D*B.Y*B.M*B.N)^(1/(2*(R:ℝ)))*B.L^(2*B.C_exp/(R:ℝ)-(B.E0+4)):=by
 rw[<-vh l,Real.mul_rpow (qs (qs o.le v) i.le) (vg l.le _),Real.mul_rpow (qs o.le v) i.le,Real.mul_rpow o.le v,← z3 l.le];congr 1;congr 1;field_simp [z.ne'];ring
rw[hf] at hg;exact hg.trans (q7 (q7 (q7 B.h_DY_rpow (vg v _)) (vg i.le _)) (vg l.le _))}
 have hm:=B.h_block_interp;have hd:0<=(B.D*B.Y*B.sup_f^2*B.T_R)^(1/(2*(R:ℝ))):=vg (qs (qs (b9 B.hD B.hY).le (z4 _)) B.hTR_nonneg) _;have h5:0<=B.C_f^2*(B.D*B.Y*B.M*B.N)^(1-1/(2*(R:ℝ)))*B.L^(2*B.C_exp*(2-1/(R:ℝ))):=qs (qs (z4 _) (vg i.le _)) (vg l.le _);have he:=ql h7 h2 hd h5;have h0 :(B.D*B.Y*B.M*B.N)^(1-1/(2*(R:ℝ)))*(B.D*B.Y*B.M*B.N)^(1/(2*(R:ℝ)))=B.D*B.Y*B.M*B.N:=by rw[<-vh i,es,za]
 have hb :B.L^(2*B.C_exp*(2-1/(R:ℝ)))*B.L^(2*B.C_exp/(R:ℝ)-(B.E0+4))=B.L^(4*B.C_exp-(B.E0+4)):=by
  rw[<-vh l];congr 1;field_simp [z.ne'];ring
 calc
  ‖B.pair_val‖
    <= B.C_interp*(B.f_norm^((2:ℝ)-1/(R:ℝ))*(B.D*B.Y*B.sup_f^2*B.T_R)^(1/(2*(R:ℝ)))):=by linarith [hm]
  _ <=B.C_interp*((B.C_f^2*(B.D*B.Y*B.M*B.N)^(1-1/(2*(R:ℝ)))*B.L^(2*B.C_exp*(2-1/(R:ℝ))))*(B.C_DY*(2+B.C_low+B.C_avg)^(1/(2*(R:ℝ)))*(B.D*B.Y*B.M*B.N)^(1/(2*(R:ℝ)))*B.L^(2*B.C_exp/(R:ℝ)-(B.E0+4)))):=q5 he B.hCinterp
  _ = B.C_interp*B.C_f^2*B.C_DY*(2+B.C_low+B.C_avg)^(1/(2*(R:ℝ)))*((B.D*B.Y*B.M*B.N)^(1-1/(2*(R:ℝ)))*(B.D*B.Y*B.M*B.N)^(1/(2*(R:ℝ))))*(B.L^(2*B.C_exp*(2-1/(R:ℝ)))*
      B.L^(2*B.C_exp/(R:ℝ)-(B.E0+4))):=by ring
  _ = B.C_interp*B.C_f^2*B.C_DY*(2+B.C_low+B.C_avg)^(1/(2*(R:ℝ)))*(B.D*B.Y*B.M*B.N)*B.L^(4*B.C_exp-(B.E0+4)):=by rw[h0,hb]
end MinorArcAssembly
end
end GoldbachQuasiRh
