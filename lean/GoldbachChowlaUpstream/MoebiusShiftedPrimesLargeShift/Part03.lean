import GoldbachChowlaUpstream.MoebiusShiftedPrimesLargeShift.Part02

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


namespace GoldbachVaughan
open Complex Filter Metric Set MeasureTheory ArithmeticFunction GoldbachQuasiRh GoldbachTypeI
open scoped BigOperators Classical ArithmeticFunction.Moebius Topology
noncomputable section
def q6k (Θ:ℝ) (x:ℕ):ℕ:=⌊(x:ℝ)^(q0z Θ)⌋₊
def q5i (V r:ℕ):ℝ:=∑ ℓ∈r.divisors.filter (fun ℓ=>V< ℓ),vonMangoldt ℓ
lemma qp7 (V r:ℕ):0<=q5i V r:=qw fun _ _=>yj
lemma qp6 {V r:ℕ} (_i:1<=r):q5i V r<=q3 (r:ℝ):=by{
dsimp[q5i]
calc
 (∑ ℓ∈r.divisors.filter (fun ℓ=>V< ℓ),vonMangoldt ℓ)
  <= ∑ ℓ∈r.divisors,vonMangoldt ℓ:=wu (zp _ _)
   (fun _ _ _=>yj)
 _ = q3 (r:ℝ):=i4}
lemma qld {V r:ℕ} (v:r<=V):q5i V r=0:=by
 dsimp[q5i];refine qx fun ℓ hℓ=>?_;exfalso;have l:=q4.mp hℓ;have i:=ww.mp l.1;have o:ℓ<=r:=g6 (z6 i.2) i.1;omega
lemma qms {n:ℕ} (hn:1<=n) (f:ℕ->ℕ->ℝ) :(∑ d∈n.divisors,∑ ℓ∈(n/d).divisors,f d ℓ)=∑ ℓ∈n.divisors,∑ d∈(n/ℓ).divisors,f d ℓ:=by{
rw[rx,rx];refine cu (fun x _=>⟨x.2,x.1⟩) ?_ ?_ ?_ (fun _ _=>rfl)
. intro ⟨d,ℓ⟩ hx;rw[d8,ww,ww] at hx
  rcases hx with ⟨⟨hdn,hn0⟩,⟨hℓnd,hnd0⟩⟩
  have z:0< d:=z6 fun h=>hn0 (nz.mp (h ▸ hdn));have v:0< ℓ:=z6 fun h=>hnd0 (nz.mp (h ▸ hℓnd))
  have o:d*ℓ ∣ n:=by
   obtain ⟨k,hk⟩:=hℓnd;refine ⟨k,?_⟩;have h1:=vd hdn;rw[hk] at h1;linarith
  have i:ℓ ∣ n:=(gz ℓ d).trans o
  have l:d ∣ n/ℓ:=by
   obtain ⟨k,hk⟩:=o;refine ⟨k,?_⟩;apply yc v;rw[vd i,hk];ring
  exact d8.mpr ⟨ww.mpr ⟨i,hn0⟩,
   ww.mpr ⟨l,t9 (dy (g6 (by omega) i) v)⟩⟩
. intro ⟨d1,ℓ1⟩ _ ⟨d2,ℓ2⟩ _ heq;have h1:ℓ1=ℓ2:=qt Sigma.fst heq;have h2:d1=d2:=(by have:=qt Sigma.snd heq;simpa using this);exact Sigma.ext h2 (heq_of_eq h1)
. intro ⟨ℓ,d⟩ hy;rw[d8,ww,ww] at hy
  rcases hy with ⟨⟨i,hn0⟩,⟨l,hnℓ0⟩⟩
  have v:0< ℓ:=z6 fun h=>hn0 (nz.mp (h ▸ i));have z:0< d:=z6 fun h=>hnℓ0 (nz.mp (h ▸ l))
  have o:d*ℓ ∣ n:=by
   obtain ⟨k,hk⟩:=l;refine ⟨k,?_⟩;have h1:=vd i;rw[hk] at h1;linarith
  have hdn:d ∣ n:=(v6 d ℓ).trans o
  have hℓnd:ℓ ∣ n/d:=by
   obtain ⟨k,hk⟩:=o;refine ⟨k,?_⟩;apply yc z;rw[vd hdn,hk];ring
  exact ⟨⟨d,ℓ⟩,d8.mpr ⟨ww.mpr ⟨hdn,hn0⟩,
   ww.mpr ⟨hℓnd,t9 (dy (g6 (by omega) hdn) z)⟩⟩,rfl⟩}
lemma qh9 (U V n:ℕ) (hn:1<=n) :vonMangoldt n=(if n<=V then vonMangoldt n else 0)+(∑ d∈n.divisors.filter (fun d=>d<=U),(μ d:ℝ)*q3 ((n/d:ℕ):ℝ)) - (∑ d∈n.divisors.filter (fun d=>d<=U),∑ ℓ∈(n/d).divisors.filter (fun ℓ=>ℓ<=V),(μ d:ℝ)*vonMangoldt ℓ)+(∑ d∈n.divisors.filter (fun d=>U< d),(μ d:ℝ)*q5i V (n/d)):=by{
have o :(∑ d∈n.divisors.filter (fun d=>d<=U),(μ d:ℝ)*q3 ((n/d:ℕ):ℝ))=(∑ d∈n.divisors.filter (fun d=>d<=U),∑ ℓ∈(n/d).divisors.filter (fun ℓ=>ℓ<=V),(μ d:ℝ)*vonMangoldt ℓ)+(∑ d∈n.divisors.filter (fun d=>d<=U),∑ ℓ∈(n/d).divisors.filter (fun ℓ=>V< ℓ),(μ d:ℝ)*vonMangoldt ℓ):=by
 rw[<-zc];refine q6 rfl fun d _=>?_;rw[<-i4,qd];have h8:=(bw (n/d).divisors (fun ℓ=>ℓ<=V) (fun ℓ=>(μ d:ℝ)*vonMangoldt ℓ)).symm;refine h8.trans ?_;congr 1;refine q6 (by ext ℓ;simp only[q4,n9]) (fun _ _=>rfl)
have h0 :(∑ d∈n.divisors.filter (fun d=>d<=U),∑ ℓ∈(n/d).divisors.filter (fun ℓ=>V< ℓ),(μ d:ℝ)*vonMangoldt ℓ)+(∑ d∈n.divisors.filter (fun d=>U< d),(μ d:ℝ)*q5i V (n/d))=∑ d∈n.divisors,∑ ℓ∈(n/d).divisors,if V< ℓ then (μ d:ℝ)*vonMangoldt ℓ else 0:=by
 have h1:(∑ d∈n.divisors.filter (fun d=>U< d),(μ d:ℝ)*q5i V (n/d))=∑ d∈n.divisors.filter (fun d=>¬ (d<=U)),∑ ℓ∈(n/d).divisors.filter (fun ℓ=>V< ℓ),(μ d:ℝ)*vonMangoldt ℓ:=by
  refine q6 (by ext d;simp only[q4,n9]) fun d _=>?_
  dsimp[q5i];exact qd _ _ _
 rw[h1,bw];refine q6 rfl fun d _=>wb _ _
have z :(∑ d∈n.divisors,∑ ℓ∈(n/d).divisors,if V< ℓ then (μ d:ℝ)*vonMangoldt ℓ else 0)=if V< n then vonMangoldt n else 0:=by{
rw[qms hn]
have h3:∀ ℓ∈n.divisors,(∑ d∈(n/ℓ).divisors,if V< ℓ then (μ d:ℝ)*vonMangoldt ℓ else 0)=if ℓ=n then (if V< n then vonMangoldt n else 0) else 0:=by{
intro ℓ h5
by_cases l:V< ℓ
. simp_rw[v8 l];rw[<-vj]
  have v:(∑ d∈(n/ℓ).divisors,(μ d:ℝ))=if n/ℓ=1 then 1 else 0:=by{
have hZ:(∑ d∈(n/ℓ).divisors,μ d)=(1:ArithmeticFunction ℤ) (n/ℓ):=(by rw[<-coe_mul_zeta_apply (f:=μ),moebius_mul_coe_zeta]);have h6:(∑ d∈(n/ℓ).divisors,(μ d:ℝ))=(((1:ArithmeticFunction ℤ) (n/ℓ):ℤ):ℝ):=(by rw[<-jf,hZ]);rw[h6,ArithmeticFunction.one_apply]
split_ifs <;> simp}
  rw[v]
  have i:n/ℓ=1<->ℓ=n:=by{
have h2:=(ww.mp h5).1
have h9:0< ℓ:=z6 fun h=>by
 have:=(ww.mp h5).2;exact this (nz.mp (h ▸ h2))
constructor
. intro h1;have h4:=vd h2;rw[h1,wh] at h4;exact h4
. intro heq;subst heq;exact Nat.div_self (by omega)}
  by_cases heq:ℓ=n
  . subst heq;rw[v8 (i.mpr rfl),zf,v8 rfl,v8 l]
  . rw[qu (mt i.mp heq),zn,qu heq]
. simp_rw[qu l,cp]
  by_cases heq:ℓ=n
  . subst heq;rw[v8 rfl,qu l]
  . rw[qu heq]}
rw[q6 rfl h3,rk];rw[v8 (ww.mpr ⟨dvd_rfl,by omega⟩)]}
rw[o]
have h7 :(if n<=V then vonMangoldt n else 0)+((∑ d∈n.divisors.filter (fun d=>d<=U),∑ ℓ∈(n/d).divisors.filter (fun ℓ=>ℓ<=V),(μ d:ℝ)*vonMangoldt ℓ)+(∑ d∈n.divisors.filter (fun d=>d<=U),∑ ℓ∈(n/d).divisors.filter (fun ℓ=>V< ℓ),(μ d:ℝ)*vonMangoldt ℓ)) - (∑ d∈n.divisors.filter (fun d=>d<=U),∑ ℓ∈(n/d).divisors.filter (fun ℓ=>ℓ<=V),(μ d:ℝ)*vonMangoldt ℓ)+(∑ d∈n.divisors.filter (fun d=>U< d),(μ d:ℝ)*q5i V (n/d))=(if n<=V then vonMangoldt n else 0)+((∑ d∈n.divisors.filter (fun d=>d<=U),∑ ℓ∈(n/d).divisors.filter (fun ℓ=>V< ℓ),(μ d:ℝ)*vonMangoldt ℓ)+
     (∑ d∈n.divisors.filter (fun d=>U< d),(μ d:ℝ)*q5i V (n/d))):=by ring
rw[h7,h0,z]
by_cases hV:n<=V
. rw[v8 hV,qu (by omega),dk]
. rw[qu hV,v8 (by omega),m7]}
def q07 (Z h n:ℕ):ℝ:=q2z Z n*(if qy n h then 1 else 0)
lemma qi3 (Z h n:ℕ):0<=q07 Z h n:=by dsimp[q07,q2z];split_ifs <;> norm_num
lemma qi2 (Z h n:ℕ):q07 Z h n<=1:=by dsimp[q07,q2z];split_ifs <;> norm_num
lemma q8u (Z h n:ℕ):|q07 Z h n|<=1:=by
 rw[vz (qi3 Z h n)];exact qi2 Z h n
lemma qgf {Z h m n:ℕ} (hm:m≠0) (hn:n≠0) :q07 Z h (m*n)=q07 Z h m*q07 Z h n:=by{
dsimp[q07];rw[qpm hm hn]
have z:(if qy (m*n) h then (1:ℝ) else 0)=(if qy m h then (1:ℝ) else 0)*(if qy n h then (1:ℝ) else 0):=by{
by_cases l:qy m h
. by_cases o:qy n h
  . have v:qy (m*n) h:=pp.mpr ⟨l,o⟩;rw[v8 v,v8 l,v8 o,wh]
  . have i:¬ qy (m*n) h:=fun hc=>o (pp.mp hc).2;rw[qu i,v8 l,qu o,zk]
. have i:¬ qy (m*n) h:=fun hc=>l (pp.mp hc).1;rw[qu i,qu l,zn]}
rw[z];ring}
private lemma qgd {p k:ℕ} (v:vm p) (hk:1<=k) :(p^k).minFac=p:=by
 have l:p^k≠1:=by
  have z:2<=p^k:=c9 v.two_le (oc (by omega) p)
  omega
 have i:vm (p^k).minFac:=Nat.minFac_prime l;have o:(p^k).minFac ∣ p^k:=Nat.minFac_dvd (p^k);exact (zz i v).mp (i.dvd_of_dvd_pow o)
lemma qjm {x h:ℕ} (hx:16<=x) (w0:1<=h) (uf:h<=x^2)
  (F:ℕ->ℝ) (hF:∀ n,|F n|<=1) :
  |(∑ n∈q8 x (2*x),vonMangoldt n*F n) - (∑ n∈q8 x (2*x),vonMangoldt n*q07 (q1n x) h n*F n)|<=((q1n x:ℝ)+4*q3 (x:ℝ))*q3 ((2*x:ℕ):ℝ):=by
 have hl :(∑ n∈q8 x (2*x),vonMangoldt n*F n) - (∑ n∈q8 x (2*x),vonMangoldt n*q07 (q1n x) h n*F n)=∑ n∈q8 x (2*x),vonMangoldt n*(1-q07 (q1n x) h n)*F n:=by
  rw[<-ym];refine q6 rfl fun n _=>by ring
 rw[hl]
 let Bad:=(q8 x (2*x)).filter
  (fun n=>IsPrimePow n/\(n.minFac<=q1n x\/n.minFac ∣ h))
 let Pbad:Finset ℕ:=((q9 1 (q1n x)).filter vm)∪h.primeFactors
 have h5:∀ n∈q8 x (2*x),n ∉ Bad->vonMangoldt n*(1-q07 (q1n x) h n)*F n=0:=by{
intro n hn j1
by_cases hr:IsPrimePow n
. have v3:=qr.mp hn
  have va:n≠0:=(by omega);have vc:n≠1:=(by omega);obtain ⟨p,k,o,ug,hu⟩:=(isPrimePow_nat_iff n).mp hr
  have h8:n.minFac=p:=by
    rw[<-hu,qgd o (by omega)]
  have i:¬ (p<=q1n x\/p ∣ h):=by
    intro hc;apply j1;exact q4.mpr ⟨hn,hr,h8 ▸ hc⟩
  push Not at i
  have u3:n.primeFactors={p}:=by
    rw[<-hu,Nat.primeFactors_pow p (by omega),o.primeFactors]
  have h9:q2z (q1n x) n=1:=by
    dsimp[q2z];rw[v8];intro q hq;rw[u3,zl] at hq;subst hq;exact i.1
  have hj:qy n h:=by
    rw[<-hu];exact (o.coprime_iff_not_dvd.mpr i.2).pow_left k
  have he:q07 (q1n x) h n=1:=(by dsimp[q07];rw[h9,v8 hj,wh]);rw[he,ks,zk,zn]
. rw[e6.mpr hr,zn,zn]}
 have ha:Bad⊆q8 x (2*x):=zp _ _;rw[<-bj ha h5]
 have hz:ko Nat.minFac Bad:=by{
intro n1 h1 n2 h2 u2;have hw:=q4.mp h1;have hy:=q4.mp h2;have k0:=qr.mp hw.1;have kd:=qr.mp hy.1;obtain ⟨p1,k1,hd,w1,v⟩:=(isPrimePow_nat_iff n1).mp hw.2.1;obtain ⟨p2,k2,vi,w2,z⟩:=(isPrimePow_nat_iff n2).mp hy.2.1;have uv:n1.minFac=p1:=by rw[<-v,qgd hd (by omega)]
have v1:n2.minFac=p2:=by rw[<-z,qgd vi (by omega)]
have ji:p1=p2:=by rw[<-uv,<-v1,u2]
subst ji
have ja:k1=k2:=by{
by_contra hne
rcases lt_or_gt_of_ne hne with hlt | hgt
. have ht:p1^(k1+1)<=p1^k2:=gc hd.pos hlt
  have hi:2*n1<=n2:=by{
calc
 2*n1<=p1*n1:=yw n1 hd.two_le
 _ = p1^(k1+1):=by rw[<-v,pow_succ']
 _ <=p1^k2:=ht
 _ = n2:=z}
  omega
. have ht:p1^(k2+1)<=p1^k1:=gc hd.pos hgt
  have hi:2*n2<=n1:=by{
calc
 2*n2<=p1*n2:=yw n2 hd.two_le
 _ = p1^(k2+1):=by rw[<-z,pow_succ']
 _ <=p1^k1:=ht
 _ = n1:=v}
  omega}
rw[<-v,<-z,ja]}
 have hm:tt Nat.minFac Bad Pbad:=by{
intro n hn;have jb:=q4.mp hn;have hb:=qr.mp jb.1;have l:vm n.minFac:=Nat.minFac_prime (by omega)
rw[zx]
rcases jb.2.2 with hLeZ | hDvdH
. exact b7 _ (q4.mpr ⟨qk.mpr ⟨l.one_lt.le,hLeZ⟩,l⟩)
. exact g3 _ (gu.mpr ⟨l,hDvdH,by omega⟩)}
 have h0:(Bad.card:ℝ)<=(q1n x:ℝ)+4*q3 (x:ℝ):=by{
have h1:Bad.card<=Pbad.card:=zy _ hm hz;have h2:Pbad.card<=((q9 1 (q1n x)).filter vm).card+h.primeFactors.card:=br _ _
have h3:((q9 1 (q1n x)).filter vm).card<=q1n x:=
  (wk (zp _ _)).trans (by simp)
have h4:(h.primeFactors.card:ℝ)<=4*q3 (x:ℝ):=by{
have j2:2^h.primeFactors.card<=x^2:=by{
calc
 2^h.primeFactors.card=∏ _p∈h.primeFactors,2:=(zr 2).symm
 _ <=∏ p∈h.primeFactors,p:=co fun p hp=>(w5 hp).two_le
 _ <=h:=g6 (by omega) (ag h)
 _ <=x^2:=uf}
have up:(1/2:ℝ)<=q3 2:=by
  have h:=ka (show (0:ℝ)<2 by norm_num)
  linarith
have hL:=we (by positivity:(0:ℝ)<((2^h.primeFactors.card:ℕ):ℝ))
  (by exact_mod_cast j2:((2^h.primeFactors.card:ℕ):ℝ)<=((x^2:ℕ):ℝ))
rw[kj,kj,bf,bf] at hL;push_cast at hL;nlinarith [qf (α:=ℝ) h.primeFactors.card]}
have u1:(Bad.card:ℝ)<=(q1n x:ℝ)+(h.primeFactors.card:ℝ):=by exact_mod_cast (h1.trans (h2.trans (c8 h3 _)))
linarith}
 have h7:0<=q3 ((2*x:ℕ):ℝ):=
  w7 (by exact_mod_cast (by omega:1<=2*x))
 calc
  |∑ n∈Bad,vonMangoldt n*(1-q07 (q1n x) h n)*F n|
    <= ∑ n∈Bad,|vonMangoldt n*(1-q07 (q1n x) h n)*F n|:=zv _ _
  _ <=∑ _n∈Bad,q3 ((2*x:ℕ):ℝ):=by{
refine qc fun n hn=>?_;have hb:=qr.mp (q4.mp hn).1;rw[gk,gk,vz yj]
have ho:|1-q07 (q1n x) h n|<=1:=by
 rw[vz (by linarith [qi2 (q1n x) h n])]
 linarith [qi3 (q1n x) h n]
have j0:vonMangoldt n<=q3 ((2*x:ℕ):ℝ):=n4.trans
  (we (by exact_mod_cast (by omega:0< n)) (by exact_mod_cast hb.2))
calc
 vonMangoldt n*|1-q07 (q1n x) h n| * |F n|
  <= vonMangoldt n*1*1:=ql (q5 ho yj)
   (hF n) (z9 _) (by positivity)
 _ = vonMangoldt n:=by ring
 _ <=q3 ((2*x:ℕ):ℝ):=j0}
  _ = (Bad.card:ℝ)*q3 ((2*x:ℕ):ℝ):=by simp
  _ <=((q1n x:ℝ)+4*q3 (x:ℝ))*q3 ((2*x:ℕ):ℝ):=q7 h0 h7
lemma qop {N1 N2:ℕ} (hN:N1<=N2) (hN2:1<=N2) {f:ℕ->ℝ} {B:ℝ} (hB:0<=B)
  (v:∀ M:ℕ,N1<=M->M<=N2->|∑ k∈q8 N1 M,f k|<=B) :
  |∑ k∈q8 N1 N2,q3 (k:ℝ)*f k|<=2*q3 (N2:ℝ)*B:=by
 by_cases h7:N1=N2
 . rw[h7,Finset.Ioc_self,fc,tv];exact qs (qs (by norm_num) (w7 (by exact_mod_cast hN2))) hB
 have ho:N1< N2:=ki hN h7;let S:ℕ->ℝ:=fun m=>∑ k∈q8 N1 m,f k;have hb:S N1=0:=by simp[S]
 have h5:∀ k∈q8 N1 N2,f k=S k-S (k-1):=by
  intro k hk;have he:=qr.mp hk;dsimp[S];have h9:q8 N1 k=insert k (q8 N1 (k-1)):=(by ext j;simp only[qr,wz];omega);rw[h9,yv (by simp only[qr];omega)]
  ring
 have hd:(∑ k∈q8 N1 N2,q3 (k:ℝ)*f k)=q3 (N2:ℝ)*S N2 - ∑ m∈q8 N1 (N2-1),(q3 ((m+1:ℕ):ℝ)-q3 (m:ℝ))*S m:=by{
have ha:(∑ k∈q8 N1 N2,q3 (k:ℝ)*f k)=(∑ k∈q8 N1 N2,q3 (k:ℝ)*S k) - (∑ k∈q8 N1 N2,q3 (k:ℝ)*S (k-1)):=by
 rw[<-ym];refine q6 rfl fun k hk=>by rw[h5 k hk];ring
rw[ha]
have h0:(∑ k∈q8 N1 N2,q3 (k:ℝ)*S k)=q3 (N2:ℝ)*S N2+∑ m∈q8 N1 (N2-1),q3 (m:ℝ)*S m:=by
 have i:q8 N1 N2=insert N2 (q8 N1 (N2-1)):=(by ext m;simp only[qr,wz];omega);rw[i,yv (by simp only[qr];omega)]
have z:(∑ k∈q8 N1 N2,q3 (k:ℝ)*S (k-1))=∑ m∈q8 N1 (N2-1),q3 ((m+1:ℕ):ℝ)*S m:=by{
have i:q8 N1 N2=insert (N1+1) (q8 (N1+1) N2):=(by ext k;simp only[qr,wz];omega);rw[i,yv (by simp),rm,hb,zk,m7]
refine cu (fun k _=>k-1) ?_ ?_ ?_ ?_
. intro k hk;rw[qr] at hk ⊢;omega
. intro k1 h1 k2 h2 heq;rw[qr] at h1 h2;omega
. intro m hm;rw[qr] at hm;exact ⟨m+1,qr.mpr ⟨by omega,by omega⟩,by omega⟩
. intro k hk;rw[qr] at hk;rw[show k-1+1=k by omega]}
rw[h0,z]
have hj:(∑ m∈q8 N1 (N2-1),q3 (m:ℝ)*S m) - (∑ m∈q8 N1 (N2-1),q3 ((m+1:ℕ):ℝ)*S m)=-(∑ m∈q8 N1 (N2-1),(q3 ((m+1:ℕ):ℝ)-q3 (m:ℝ))*S m):=by
 rw[<-ym,<-rb];refine q6 rfl fun m _=>by ring
linarith}
 rw[hd];have o:0<=q3 (N2:ℝ):=w7 (by exact_mod_cast hN2)
 have h3:|q3 (N2:ℝ)*S N2|<=q3 (N2:ℝ)*B:=by
  rw[gk,vz o];exact q5 (v N2 hN zo) o
 have h6:(∑ m∈q8 N1 (N2-1),(q3 ((m+1:ℕ):ℝ)-q3 (m:ℝ)))=q3 (N2:ℝ)-q3 ((N1+1:ℕ):ℝ):=by
  have h8:q8 N1 (N2-1)=bz (N1+1) N2:=(by ext m;simp only[qr,kz];omega);rw[h8];exact ib (f:=fun m:ℕ=>q3 (m:ℝ)) (by omega)
 have h4:|∑ m∈q8 N1 (N2-1),(q3 ((m+1:ℕ):ℝ)-q3 (m:ℝ))*S m|<=q3 (N2:ℝ)*B:=by{
calc
 _ <=∑ m∈q8 N1 (N2-1),
    |(q3 ((m+1:ℕ):ℝ)-q3 (m:ℝ))*S m|:=zv _ _
 _ <=∑ m∈q8 N1 (N2-1),(q3 ((m+1:ℕ):ℝ)-q3 (m:ℝ))*B:=by{
refine qc fun m hm=>?_;have hg:=qr.mp hm
have l:0<=q3 ((m+1:ℕ):ℝ)-q3 (m:ℝ):=
 pn.mpr (we (by exact_mod_cast (by omega:0< m))
  (by exact_mod_cast (by omega:m<=m+1)))
rw[gk,vz l];exact q5 (v m (by omega) (by omega)) l}
 _ = (q3 (N2:ℝ)-q3 ((N1+1:ℕ):ℝ))*B:=by rw[<-vj,h6]
 _ <=q3 (N2:ℝ)*B:=by
   refine q7 ?_ hB;linarith [w7 (by exact_mod_cast (by omega:1<=N1+1):(1:ℝ)<=((N1+1:ℕ):ℝ))]}
 calc
  |q3 (N2:ℝ)*S N2 - ∑ m∈q8 N1 (N2-1),(q3 ((m+1:ℕ):ℝ)-q3 (m:ℝ))*S m|
   <= |q3 (N2:ℝ)*S N2|+
    |∑ m∈q8 N1 (N2-1),(q3 ((m+1:ℕ):ℝ)-q3 (m:ℝ))*S m|:=
    abs_sub _ _
  _ <=q3 (N2:ℝ)*B+q3 (N2:ℝ)*B:=zb h3 h4
  _ = 2*q3 (N2:ℝ)*B:=by ring
private lemma qon {x h Z U:ℕ} (jb:U<=x) (F:ℕ->ℝ) :(∑ n∈q8 x (2*x),vonMangoldt n*q07 Z h n*F n)=(∑ d∈q9 1 U,(μ d:ℝ)*q07 Z h d*∑ m∈q8 (x/d) (2*x/d),q3 (m:ℝ)*q07 Z h m*F (d*m)) - (∑ d∈q9 1 U,∑ ℓ∈q9 1 U,(μ d:ℝ)*vonMangoldt ℓ*q07 Z h (d*ℓ)*∑ m∈q8 (x/(d*ℓ)) (2*x/(d*ℓ)),q07 Z h m*F (d*ℓ*m))+(∑ d∈q8 U (2*x),∑ r∈q8 U (2*x),if x< d*r/\d*r<=2*x then (μ d:ℝ)*q07 Z h d*(q5i U r*q07 Z h r)*F (d*r) else 0):=by{
have ho:∀ n∈q8 x (2*x),vonMangoldt n*q07 Z h n*F n=(∑ d∈n.divisors.filter (fun d=>d<=U),(μ d:ℝ)*q3 ((n/d:ℕ):ℝ)*q07 Z h n*F n) - (∑ d∈n.divisors.filter (fun d=>d<=U),∑ ℓ∈(n/d).divisors.filter (fun ℓ=>ℓ<=U),(μ d:ℝ)*vonMangoldt ℓ*q07 Z h n*F n)+(∑ d∈n.divisors.filter (fun d=>U< d),(μ d:ℝ)*q5i U (n/d)*q07 Z h n*F n):=by
 intro n hn;have hg:=qr.mp hn;have j0:=qh9 U U n (by omega)
 rw[qu (by omega:¬ (n<=U)),m7] at j0
 rw[j0,lk,o0,lk,o0];simp_rw[vj]
rw[q6 rfl ho,zc,ym]
have hw:(∑ n∈q8 x (2*x),∑ d∈n.divisors.filter (fun d=>d<=U),(μ d:ℝ)*q3 ((n/d:ℕ):ℝ)*q07 Z h n*F n)=∑ d∈q9 1 U,(μ d:ℝ)*q07 Z h d*∑ m∈q8 (x/d) (2*x/d),q3 (m:ℝ)*q07 Z h m*F (d*m):=by{
have h6:∀ n∈q8 x (2*x),(∑ d∈n.divisors.filter (fun d=>d<=U),(μ d:ℝ)*q3 ((n/d:ℕ):ℝ)*q07 Z h n*F n)=∑ d∈q9 1 U,if d ∣ n then (μ d:ℝ)*q3 ((n/d:ℕ):ℝ)*q07 Z h n*F n else 0:=by{
intro n hn;rw[<-wb];refine q6 ?_ (fun _ _=>rfl);ext d;have o:0< n:=(by have:=(qr.mp hn).1;omega);simp only[q4,ww,qk];constructor
. rintro ⟨⟨hdn,_⟩,hdU⟩
  have h3:1<=d:=z6 fun h0=>by subst h0;simp at hdn;omega
  exact ⟨⟨h3,hdU⟩,hdn⟩
. rintro ⟨⟨_,hdU⟩,hdn⟩;exact ⟨⟨hdn,by omega⟩,hdU⟩}
rw[q6 rfl h6,qo];refine q6 rfl fun d hd=>?_;have h3:1<=d:=(qk.mp hd).1;rw[<-wb,qd];refine cu (fun n _=>n/d) ?_ ?_ ?_ ?_
. intro n hn;have i:=q4.mp hn;have z:=qr.mp i.1;rw[qr];refine ⟨?_,du z.2⟩;by_contra hle;have h1:d*(n/d)<=d*(x/d):=ye d (rd.mp hle);rw[vd i.2] at h1;have h2:d*(x/d)<=x:=rn x d;omega
. intro n1 h1 n2 h2 heq;have he:=(q4.mp h1).2;have hf:=(q4.mp h2).2;rw[<-vd he,<-vd hf,heq]
. intro m hm;have h4:=qr.mp hm
  have hb:x< d*m:=by
    have h1:x/d+1<=m:=h4.1;exact y6 (ex x h3) (ye d h1)
  have h8:d*m<=2*x:=(ye d h4.2).trans (rn (2*x) d);refine ⟨d*m,q4.mpr ⟨qr.mpr ⟨hb,h8⟩,v6 d m⟩,fd m h3⟩
. intro n hn
  have i:=q4.mp hn;have o:0< n:=(by have:=(qr.mp i.1).1;omega);have ht:0< n/d:=dy (g6 o i.2) h3;have v:d*(n/d)=n:=vd i.2
  have l:q07 Z h (d*(n/d))=q07 Z h d*q07 Z h (n/d):=
    qgf (by omega) (by omega)
  rw[v] at l;rw[l,v];ring}
have hy:(∑ n∈q8 x (2*x),∑ d∈n.divisors.filter (fun d=>d<=U),∑ ℓ∈(n/d).divisors.filter (fun ℓ=>ℓ<=U),(μ d:ℝ)*vonMangoldt ℓ*q07 Z h n*F n)=∑ d∈q9 1 U,∑ ℓ∈q9 1 U,(μ d:ℝ)*vonMangoldt ℓ*q07 Z h (d*ℓ)*∑ m∈q8 (x/(d*ℓ)) (2*x/(d*ℓ)),q07 Z h m*F (d*ℓ*m):=by{
have h6:∀ n∈q8 x (2*x),(∑ d∈n.divisors.filter (fun d=>d<=U),∑ ℓ∈(n/d).divisors.filter (fun ℓ=>ℓ<=U),(μ d:ℝ)*vonMangoldt ℓ*q07 Z h n*F n)=∑ d∈q9 1 U,∑ ℓ∈q9 1 U,if d*ℓ ∣ n then (μ d:ℝ)*vonMangoldt ℓ*q07 Z h n*F n else 0:=by{
intro n hn;have o:0< n:=(by have:=(qr.mp hn).1;omega)
have hl:(∑ d∈n.divisors.filter (fun d=>d<=U),∑ ℓ∈(n/d).divisors.filter (fun ℓ=>ℓ<=U),(μ d:ℝ)*vonMangoldt ℓ*q07 Z h n*F n)=∑ d∈q9 1 U,if d ∣ n then ∑ ℓ∈(n/d).divisors.filter (fun ℓ=>ℓ<=U),(μ d:ℝ)*vonMangoldt ℓ*q07 Z h n*F n else 0:=by{
rw[<-wb];refine q6 ?_ (fun _ _=>rfl);ext d;simp only[q4,ww,qk];constructor
. rintro ⟨⟨hdn,_⟩,hdU⟩
  have h3:1<=d:=z6 fun h0=>by subst h0;simp at hdn;omega
  exact ⟨⟨h3,hdU⟩,hdn⟩
. rintro ⟨⟨_,hdU⟩,hdn⟩;exact ⟨⟨hdn,by omega⟩,hdU⟩}
rw[hl];refine q6 rfl fun d hd=>?_;have h3:1<=d:=(qk.mp hd).1
by_cases hdn:d ∣ n
. rw[v8 hdn]
  have hj:(∑ ℓ∈(n/d).divisors.filter (fun ℓ=>ℓ<=U),(μ d:ℝ)*vonMangoldt ℓ*q07 Z h n*F n)=∑ ℓ∈q9 1 U,if ℓ ∣ n/d then (μ d:ℝ)*vonMangoldt ℓ*q07 Z h n*F n else 0:=by{
rw[<-wb];refine q6 ?_ (fun _ _=>rfl);ext ℓ;simp only[q4,ww,qk];have hp:0< n/d:=dy (g6 o hdn) h3;constructor
. rintro ⟨⟨hℓnd,_⟩,hℓU⟩;have ha:1<=ℓ:=z6 fun h0=>hp.ne' (nz.mp (h0 ▸ hℓnd));exact ⟨⟨ha,hℓU⟩,hℓnd⟩
. rintro ⟨⟨_,hℓU⟩,hℓnd⟩;exact ⟨⟨hℓnd,by omega⟩,hℓU⟩}
  rw[hj];refine q6 rfl fun ℓ _=>?_
  have j1:ℓ ∣ n/d<->d*ℓ ∣ n:=by{
constructor
. rintro ⟨k,hk⟩;refine ⟨k,?_⟩;have h1:=vd hdn;rw[hk] at h1;linarith
. rintro ⟨k,hk⟩;refine ⟨k,?_⟩;apply yc h3;rw[vd hdn,hk];ring}
  simp only[j1]
. rw[qu hdn];symm;refine qx fun ℓ _=>?_;rw[qu];intro ji;exact hdn ((v6 d ℓ).trans ji)}
rw[q6 rfl h6,qo];refine q6 rfl fun d hd=>?_;rw[qo];refine q6 rfl fun ℓ hℓ=>?_;have h3:1<=d:=(qk.mp hd).1;have ha:1<=ℓ:=(qk.mp hℓ).1;have hu:1<=d*ℓ:=yf h3 ha;rw[<-wb,qd];refine cu (fun n _=>n/(d*ℓ)) ?_ ?_ ?_ ?_
. intro n hn;have i:=q4.mp hn;have z:=qr.mp i.1;rw[qr];refine ⟨?_,du z.2⟩;by_contra hle;have h1:(d*ℓ)*(n/(d*ℓ))<=(d*ℓ)*(x/(d*ℓ)):=ye (d*ℓ) (rd.mp hle);rw[vd i.2] at h1;have h2:(d*ℓ)*(x/(d*ℓ))<=x:=rn x (d*ℓ);omega
. intro n1 h1 n2 h2 heq;have he:=(q4.mp h1).2;have hf:=(q4.mp h2).2;rw[<-vd he,<-vd hf,heq]
. intro m hm;have h4:=qr.mp hm
  have hb:x< d*ℓ*m:=by
    have h1:x/(d*ℓ)+1<=m:=h4.1;exact y6 (ex x hu) (ye (d*ℓ) h1)
  have h8:d*ℓ*m<=2*x:=(ye (d*ℓ) h4.2).trans (rn (2*x) (d*ℓ));refine ⟨d*ℓ*m,q4.mpr ⟨qr.mpr ⟨hb,h8⟩,v6 (d*ℓ) m⟩,fd m hu⟩
. intro n hn
  have i:=q4.mp hn;have o:0< n:=(by have:=(qr.mp i.1).1;omega);have ht:0< n/(d*ℓ):=dy (g6 o i.2) hu;have v:(d*ℓ)*(n/(d*ℓ))=n:=vd i.2
  have l:q07 Z h ((d*ℓ)*(n/(d*ℓ)))=q07 Z h (d*ℓ)*q07 Z h (n/(d*ℓ)):=
    qgf (by omega) (by omega)
  rw[v] at l;rw[l,v];ring}
have hz:(∑ n∈q8 x (2*x),∑ d∈n.divisors.filter (fun d=>U< d),(μ d:ℝ)*q5i U (n/d)*q07 Z h n*F n)=∑ d∈q8 U (2*x),∑ r∈q8 U (2*x),if x< d*r/\d*r<=2*x then (μ d:ℝ)*q07 Z h d*(q5i U r*q07 Z h r)*F (d*r)
     else 0:=by
 have h6:∀ n∈q8 x (2*x),(∑ d∈n.divisors.filter (fun d=>U< d),(μ d:ℝ)*q5i U (n/d)*q07 Z h n*F n)=∑ d∈q8 U (2*x),if d ∣ n then (μ d:ℝ)*q5i U (n/d)*q07 Z h n*F n else 0:=by{
intro n hn;have hg:=qr.mp hn;rw[<-wb];refine q6 ?_ (fun _ _=>rfl);ext d;simp only[q4,ww,qr];constructor
. rintro ⟨⟨hdn,_⟩,hUd⟩;exact ⟨⟨hUd,(g6 (by omega) hdn).trans hg.2⟩,hdn⟩
. rintro ⟨⟨hUd,_⟩,hdn⟩;exact ⟨⟨hdn,by omega⟩,hUd⟩}
 rw[q6 rfl h6,qo];refine q6 rfl fun d hd=>?_;have h9:0< d:=by have:=(qr.mp hd).1;omega
 rw[<-wb]
 have j2:(∑ r∈q8 U (2*x),if x< d*r/\d*r<=2*x then (μ d:ℝ)*q07 Z h d*(q5i U r*q07 Z h r)*F (d*r) else 0)=∑ r∈(q8 0 (2*x)).filter (fun r=>x< d*r/\d*r<=2*x),(μ d:ℝ)*q07 Z h d*(q5i U r*q07 Z h r)*F (d*r):=by{
rw[<-wb];refine bj (fun r hr=>?_) (fun r hr hNot=>?_)
. rw[q4,qr] at hr ⊢;exact ⟨⟨by omega,hr.1.2⟩,hr.2⟩
. rw[q4,qr] at hr hNot
  have hv:r<=U:=by
    by_contra hgt;exact hNot ⟨⟨n9.mp hgt,hr.1.2⟩,hr.2⟩
  rw[qld hv,zn,zk,zn]}
 rw[j2];refine cu (fun n _=>n/d) ?_ ?_ ?_ ?_
 {
intro n hn
have i:=q4.mp hn;have z:=qr.mp i.1;have v:=vd i.2;have hi:0< n/d:=dy (g6 (by omega) i.2) h9
have ja:n/d<=2*x:=(fp n d).trans z.2;exact q4.mpr ⟨qr.mpr ⟨hi,ja⟩,by rw[v];exact z⟩}
 . intro n1 h1 n2 h2 heq;rw[<-vd (q4.mp h1).2,← vd (q4.mp h2).2,heq]
 . intro r hr;have jt:=q4.mp hr;refine ⟨d*r,q4.mpr ⟨qr.mpr jt.2,v6 d r⟩,fd r h9⟩
 {
intro n hn
have i:=q4.mp hn;have o:0< n:=(by have:=(qr.mp i.1).1;omega);have hi:0< n/d:=dy (g6 o i.2) h9;have v:=vd i.2
have l:q07 Z h (d*(n/d))=q07 Z h d*q07 Z h (n/d):=
  qgf (by omega) (by omega)
rw[v] at l;rw[l,v];ring}
rw[hw,hy,hz]}
private lemma qp2 {Θ A:ℝ} {x h k U:ℕ} {J:Finset ℕ}
  (ht:16<=x) (h5:(40:ℝ)<=q3 (x:ℝ)) (hU1:1<=U) (hb:U<=x)
  (ha:(U:ℝ)<=(x:ℝ)^(q0z Θ)) (hn:0< q0z Θ)
  (h9:∀ q N1 N2:ℕ,1<=q->(q:ℝ)<=(x:ℝ)^(2*q0z Θ)->qy q h->N1<=N2->q*N2<=2*x->
    |∑ m∈q8 N1 N2,q2z (q1n x) m*(if qy m h then (1:ℝ) else 0)*(μ (q*m+h):ℝ)*q1f x h k J (q*m+h)|<=(x:ℝ)/((q:ℝ)*(q3 (x:ℝ))^(A+4))) :
  |∑ d∈q9 1 U,(μ d:ℝ)*q07 (q1n x) h d*∑ m∈q8 (x/d) (2*x/d),q3 (m:ℝ)*q07 (q1n x) h m*((μ (d*m+h):ℝ)*q1f x h k J (d*m+h))|<=(1/3:ℝ)*(x:ℝ)/(q3 (x:ℝ))^A:=by
 have v:(0:ℝ)<(x:ℝ):=by exact_mod_cast (by omega:0< x)
 have hf:(1:ℝ)<=(x:ℝ):=by exact_mod_cast (by omega:1<=x)
 have i:0< q3 (x:ℝ):=by linarith
 have h3:(∑ d∈q9 1 U,(1/(d:ℝ)))<=2*q3 (x:ℝ):=by{
have h1:=q63 hU1
have h2:q3 (U:ℝ)<=q3 (x:ℝ):=
  we (by exact_mod_cast hU1) (by exact_mod_cast hb)
linarith}
 have h4:q3 ((2*x:ℕ):ℝ)<=2*q3 (x:ℝ):=by{
rw[zj,l4,dv (by norm_num) v.ne']
have hp:q3 2<=1:=by linarith [dm (by norm_num:(0:ℝ)<2)]
linarith}
 have z:∀ d∈q9 1 U,
    |(μ d:ℝ)*q07 (q1n x) h d*∑ m∈q8 (x/d) (2*x/d),q3 (m:ℝ)*q07 (q1n x) h m*((μ (d*m+h):ℝ)*q1f x h k J (d*m+h))|<=(4*q3 (x:ℝ))*((x:ℝ)/((d:ℝ)*(q3 (x:ℝ))^(A+4))):=by
  intro d hd;have hl:1<=d:=(qk.mp hd).1;have ho:d<=U:=(qk.mp hd).2
  by_cases o:qy d h
  {
rw[gk,gk]
have h8:|(μ d:ℝ)| * |q07 (q1n x) h d|<=1:=
 (ql (by exact_mod_cast (yh (n:=d)))
   (q8u _ _ _) (z9 _) wm).trans_eq (wh 1)
refine (dx (z9 _) h8).trans ?_;have l:1<=2*x/d:=dy (by omega) hl
have hi:x/d<=2*x/d:=du (by omega)
have hj:(∑ m∈q8 (x/d) (2*x/d),q3 (m:ℝ)*q07 (q1n x) h m*((μ (d*m+h):ℝ)*q1f x h k J (d*m+h)))=∑ m∈q8 (x/d) (2*x/d),q3 (m:ℝ)*(q07 (q1n x) h m*((μ (d*m+h):ℝ)*q1f x h k J (d*m+h))):=
 q6 rfl fun m _=>by ring
rw[hj]
have h7:=qop hi l (B:=(x:ℝ)/((d:ℝ)*(q3 (x:ℝ))^(A+4)))
 (by positivity) fun M hM1 hM2=>by{
have he:(d:ℝ)<=(x:ℝ)^(2*q0z Θ):=by
 calc
  (d:ℝ)<=(U:ℝ):=by exact_mod_cast ho
  _ <=(x:ℝ)^(q0z Θ):=ha
  _ <=(x:ℝ)^(2*q0z Θ):=qg hf (by linarith)
have hm:d*M<=2*x:=(ye d hM2).trans (rn (2*x) d);have hr:=h9 d (x/d) M hl he o hM1 hm
have h6:(∑ m∈q8 (x/d) M,q07 (q1n x) h m*((μ (d*m+h):ℝ)*q1f x h k J (d*m+h)))=∑ m∈q8 (x/d) M,q2z (q1n x) m*(if qy m h then (1:ℝ) else 0)*(μ (d*m+h):ℝ)*q1f x h k J (d*m+h):=
 q6 rfl fun m _=>by dsimp[q07];ring
rwa[h6]}
have hg:q3 ((2*x/d:ℕ):ℝ)<=2*q3 (x:ℝ):=
 (we (by exact_mod_cast l) (by exact_mod_cast fp (2*x) d)).trans h4
exact h7.trans (q7 (by linarith) (by positivity))}
  . have h0:q07 (q1n x) h d=0:=(by dsimp[q07];rw[qu o,zk]);rw[h0,zk,zn,tv];positivity
 calc
  |∑ d∈q9 1 U,(μ d:ℝ)*q07 (q1n x) h d*∑ m∈q8 (x/d) (2*x/d),q3 (m:ℝ)*q07 (q1n x) h m*((μ (d*m+h):ℝ)*q1f x h k J (d*m+h))|
    <= ∑ d∈q9 1 U,
       |(μ d:ℝ)*q07 (q1n x) h d*∑ m∈q8 (x/d) (2*x/d),q3 (m:ℝ)*q07 (q1n x) h m*((μ (d*m+h):ℝ)*q1f x h k J (d*m+h))|:=
     zv _ _
  _ <=∑ d∈q9 1 U,(4*q3 (x:ℝ))*((x:ℝ)/((d:ℝ)*(q3 (x:ℝ))^(A+4))):=qc z
  _ = (4*q3 (x:ℝ)*(x:ℝ)/(q3 (x:ℝ))^(A+4))*∑ d∈q9 1 U,(1/(d:ℝ)):=by{
rw[qd];refine q6 rfl fun d _=>by simp only[z7,mul_inv];ring}
  _ <=(4*q3 (x:ℝ)*(x:ℝ)/(q3 (x:ℝ))^(A+4))*(2*q3 (x:ℝ)):=
     q5 h3 (by positivity)
  _ = (8/(q3 (x:ℝ))^(2:ℝ))*((x:ℝ)/(q3 (x:ℝ))^A):=by{
rw[vh i,show (q3 (x:ℝ))^(4:ℝ)=(q3 (x:ℝ))^(2:ℝ)*(q3 (x:ℝ))^(2:ℝ) by
   rw[<-vh i];norm_num,k8,sq]
field_simp [i.ne',(wx i A).ne'];ring}
  _ <=(1/3:ℝ)*(x:ℝ)/(q3 (x:ℝ))^A:=by{
rw[fe];refine q7 ?_ (yx v.le (wx i A).le);rw[k8,gs (xe i) (by norm_num)]
nlinarith only [h5]}
private lemma qp3 {Θ A:ℝ} {x h k U:ℕ} {J:Finset ℕ}
  (hu:16<=x) (hb:(40:ℝ)<=q3 (x:ℝ)) (hU1:1<=U) (h4:U<=x)
  (z:(U:ℝ)<=(x:ℝ)^(q0z Θ))
  (hg:∀ q N1 N2:ℕ,1<=q->(q:ℝ)<=(x:ℝ)^(2*q0z Θ)->qy q h->N1<=N2->q*N2<=2*x->
    |∑ m∈q8 N1 N2,q2z (q1n x) m*(if qy m h then (1:ℝ) else 0)*(μ (q*m+h):ℝ)*q1f x h k J (q*m+h)|<=(x:ℝ)/((q:ℝ)*(q3 (x:ℝ))^(A+4))) :
  |∑ d∈q9 1 U,∑ ℓ∈q9 1 U,(μ d:ℝ)*vonMangoldt ℓ*q07 (q1n x) h (d*ℓ)*∑ m∈q8 (x/(d*ℓ)) (2*x/(d*ℓ)),q07 (q1n x) h m*((μ (d*ℓ*m+h):ℝ)*q1f x h k J (d*ℓ*m+h))|<=(1/3:ℝ)*(x:ℝ)/(q3 (x:ℝ))^A:=by
 have h6:(0:ℝ)<(x:ℝ):=by exact_mod_cast (by omega:0< x)
 have i:0< q3 (x:ℝ):=by linarith
 have l:(∑ d∈q9 1 U,(1/(d:ℝ)))<=2*q3 (x:ℝ):=by{
have h1:=q63 hU1
have h2:q3 (U:ℝ)<=q3 (x:ℝ):=
  we (by exact_mod_cast hU1) (by exact_mod_cast h4)
linarith}
 have v:∀ d∈q9 1 U,∀ ℓ∈q9 1 U,
    |(μ d:ℝ)*vonMangoldt ℓ*q07 (q1n x) h (d*ℓ)*∑ m∈q8 (x/(d*ℓ)) (2*x/(d*ℓ)),q07 (q1n x) h m*((μ (d*ℓ*m+h):ℝ)*q1f x h k J (d*ℓ*m+h))|<=(2*q3 (x:ℝ))*((x:ℝ)/(((d*ℓ:ℕ):ℝ)*(q3 (x:ℝ))^(A+4))):=by
  intro d hd ℓ o;have hm:1<=d:=(qk.mp hd).1;have hn:d<=U:=(qk.mp hd).2;have h7:1<=ℓ:=(qk.mp o).1;have h8:ℓ<=U:=(qk.mp o).2;let q:ℕ:=d*ℓ;have ho:1<=q:=yf hm h7
  by_cases h5:qy q h
  {
rw[gk,gk,gk,vz yj]
have ha:vonMangoldt ℓ<=2*q3 (x:ℝ):=n4.trans
  ((we (by exact_mod_cast h7)
   (show (ℓ:ℝ)<=(x:ℝ) by exact_mod_cast (h8.trans h4))).trans (by linarith))
have hf:|(μ d:ℝ)| * vonMangoldt ℓ*|q07 (q1n x) h q|<=2*q3 (x:ℝ):=by
 have h1:|(μ d:ℝ)|<=1:=(by exact_mod_cast (yh (n:=d)));have h2:|q07 (q1n x) h q|<=1:=q8u _ _ _;have h3:|(μ d:ℝ)| * vonMangoldt ℓ<=2*q3 (x:ℝ):=(dx yj h1).trans ha;exact (cg (by positivity) h2).trans h3
have hi:(q:ℝ)<=(x:ℝ)^(2*q0z Θ):=by{
calc
 (q:ℝ)=(d:ℝ)*(ℓ:ℝ):=by dsimp[q];rw[zj]
 _ <=(x:ℝ)^(q0z Θ)*(x:ℝ)^(q0z Θ):=
   ql ((show (d:ℝ)<=(U:ℝ) by exact_mod_cast hn).trans z)
    ((show (ℓ:ℝ)<=(U:ℝ) by exact_mod_cast h8).trans z) (by positivity) (by positivity)
 _ = (x:ℝ)^(2*q0z Θ):=by rw[<-vh h6];congr 1;ring}
have hj:x/q<=2*x/q:=du (by omega)
have hp:q*(2*x/q)<=2*x:=rn (2*x) q;have ht:=hg q (x/q) (2*x/q) ho hi h5 hj hp
have h9:|∑ m∈q8 (x/q) (2*x/q),q07 (q1n x) h m*((μ (q*m+h):ℝ)*q1f x h k J (q*m+h))|<=(x:ℝ)/((q:ℝ)*(q3 (x:ℝ))^(A+4)):=by
 have he:(∑ m∈q8 (x/q) (2*x/q),q07 (q1n x) h m*((μ (q*m+h):ℝ)*q1f x h k J (q*m+h)))=∑ m∈q8 (x/q) (2*x/q),q2z (q1n x) m*(if qy m h then (1:ℝ) else 0)*(μ (q*m+h):ℝ)*q1f x h k J (q*m+h):=
  q6 rfl fun m _=>by dsimp[q07];ring
 rwa[he]
exact ql hf h9 (z9 _) (by positivity)}
  . have h0:q07 (q1n x) h q=0:=(by dsimp[q07];rw[qu h5,zk]);change |(μ d:ℝ)*vonMangoldt ℓ*q07 (q1n x) h q*_|<=_;rw[h0,zk,zn,tv];positivity
 calc
  |∑ d∈q9 1 U,∑ ℓ∈q9 1 U,(μ d:ℝ)*vonMangoldt ℓ*q07 (q1n x) h (d*ℓ)*∑ m∈q8 (x/(d*ℓ)) (2*x/(d*ℓ)),q07 (q1n x) h m*((μ (d*ℓ*m+h):ℝ)*q1f x h k J (d*ℓ*m+h))|
    <= ∑ d∈q9 1 U,∑ ℓ∈q9 1 U,
      |(μ d:ℝ)*vonMangoldt ℓ*q07 (q1n x) h (d*ℓ)*∑ m∈q8 (x/(d*ℓ)) (2*x/(d*ℓ)),q07 (q1n x) h m*((μ (d*ℓ*m+h):ℝ)*q1f x h k J (d*ℓ*m+h))|:=
     (zv _ _).trans (qc fun _ _=>zv _ _)
  _ <=∑ d∈q9 1 U,∑ ℓ∈q9 1 U,(2*q3 (x:ℝ))*((x:ℝ)/(((d*ℓ:ℕ):ℝ)*(q3 (x:ℝ))^(A+4))):=qc fun d hd=>qc fun ℓ o=>v d hd ℓ o
  _ = (2*q3 (x:ℝ)*(x:ℝ)/(q3 (x:ℝ))^(A+4))*((∑ d∈q9 1 U,(1/(d:ℝ)))*(∑ ℓ∈q9 1 U,(1/(ℓ:ℝ)))):=by{
simp only[vj,qd]
refine q6 rfl fun d _=>q6 rfl fun ℓ _=>by
 simp only[z7,zj,mul_inv];ring}
  _ <=(2*q3 (x:ℝ)*(x:ℝ)/(q3 (x:ℝ))^(A+4))*((2*q3 (x:ℝ))*(2*q3 (x:ℝ))):=
     q5 (ql l l (qw fun _ _=>by positivity) (by positivity))
      (by positivity)
  _ = (8/q3 (x:ℝ))*((x:ℝ)/(q3 (x:ℝ))^A):=by{
rw[vh i,show (q3 (x:ℝ))^(4:ℝ)=(q3 (x:ℝ))^4 by
 exact_mod_cast qq (q3 (x:ℝ)) 4]
field_simp [i.ne',(wx i A).ne'];ring}
  _ <=(1/3:ℝ)*(x:ℝ)/(q3 (x:ℝ))^A:=by{
rw[fe];refine q7 ?_ (yx h6.le (wx i A).le);rw[gs i (by norm_num)]
linarith only [hb]}
lemma qfs {Θ:ℝ} (hΘlo:1/2<=Θ) (hΘhi:Θ<1)
  (js:q7f Θ) (Ch k:ℕ) (u2:1<=Ch) (A:ℝ) :
  ∃ x0:ℕ,16<=x0/\∀ x h:ℕ,∀ J:Finset ℕ,x0<=x->1<=h->h<=Ch*x->J∈(qi (q6j x)).powersetCard (3*k)->
   |(∑ n∈q8 x (2*x),vonMangoldt n*(μ (n+h):ℝ)*q1f x h k J (n+h)) - (∑ d∈q8 (q6k Θ x) (2*x),∑ r∈q8 (q6k Θ x) (2*x),if x< d*r/\d*r<=2*x then (μ d:ℝ)*q07 (q1n x) h d*(q5i (q6k Θ x) r*q07 (q1n x) h r)*(μ (d*r+h):ℝ)*q1f x h k J (d*r+h) else 0)|<=(x:ℝ)/(q3 (x:ℝ))^A:=by
 have hg:0< q0z Θ:=qb4 hΘhi;have k2:q0z Θ<=1/20:=qm3 hΘlo;let Apos:ℝ:=max A 0;let An:ℕ:=⌈Apos⌉₊;have hj:A<=(An:ℝ):=(vk A 0).trans (Nat.le_ceil Apos);obtain ⟨kd,_,uf⟩:=qi9 hΘlo hΘhi js Ch k u2 (A+4)
 have ji:∀ᶠ x:ℕ in atTop,qb ((q3 (x:ℝ))^(3/10:ℝ))<=(x:ℝ)^(1/2:ℝ):=by{
filter_upwards [q4n (C:=1) (β:=3/10) (c:=1/2)
 (by norm_num) (by norm_num)] with x hx
simpa only [zf] using hx}
 have hb:Tendsto (fun x:ℕ=>10*((x:ℝ)^(-(1/2:ℝ))*(q3 (x:ℝ))^(An+2))) atTop (𝓝 0):=by
  simpa only [zk] using ((tendsto_const_nhds (x:=(10:ℝ))).mul
    (q4x (by norm_num : -(1/2:ℝ)<0) (An+2)))
 have hm:∀ᶠ x:ℕ in atTop,10*((x:ℝ)^(-(1/2:ℝ))*(q3 (x:ℝ))^(An+2))<=1/3:=by{
have hz:=hb.eventually (nn (0:ℝ) (by norm_num:(0:ℝ)<1/3))
filter_upwards [hz] with x hx
rw[Real.dist_eq,sub_zero] at hx;exact (sz _).trans hx.le}
 have hn:∀ᶠ x:ℕ in atTop,(40:ℝ)<=q3 (x:ℝ):=(cx.comp tendsto_natCast_atTop_atTop).eventually_ge_atTop 40
 have jb:∀ᶠ x:ℕ in atTop,1<=q6k Θ x:=by
  filter_upwards [Filter.eventually_ge_atTop 2] with x hx
  exact Nat.le_floor (y9 (by exact_mod_cast (by omega:1<=x)) hg.le)
 have ha:∀ᶠ x:ℕ in atTop,max (max kd Ch) 16<=x:=Filter.eventually_ge_atTop _
 obtain ⟨x1,ug⟩:=Filter.eventually_atTop.mp
  (ji.and (hm.and (hn.and (jb.and ha))))
 refine ⟨max 16 x1,vk _ _,?_⟩;intro x h J hx hh1 hhLe hJ;have j1:x1<=x:=(vf 16 x1).trans hx;obtain ⟨hr,v,i,hU1,o⟩:=ug x j1;have hi:16<=x:=(vf _ _).trans o;have hu:kd<=x:=((vk _ _).trans (vk _ _)).trans o;have hl:Ch<=x:=((vf _ _).trans (vk _ _)).trans o;have ht:h<=x^2:=hhLe.trans (by rw[sq];exact yw x hl)
 have l:(0:ℝ)<(x:ℝ):=by exact_mod_cast (by omega:0< x)
 have j2:(1:ℝ)<=(x:ℝ):=by exact_mod_cast (by omega:1<=x)
 have hw:0< q3 (x:ℝ):=by linarith only [i]
 have hd:1<=q3 (x:ℝ):=by linarith only [i]
 have z:(q6k Θ x:ℝ)<=(x:ℝ)^(q0z Θ):=zu (by positivity)
 have h0:q6k Θ x<=x:=by{
have h1:(q6k Θ x:ℝ)<=(x:ℝ):=by
 calc
  (q6k Θ x:ℝ)<=(x:ℝ)^(q0z Θ):=z
  _ <=(x:ℝ)^(1:ℝ):=qg j2 (by linarith only [k2])
  _ = (x:ℝ):=za _
exact_mod_cast h1}
 have hv:∀ n,|(μ (n+h):ℝ)*q1f x h k J (n+h)|<=1:=by{
intro n;dsimp[q1f];rw[gk];have h1:|(μ (n+h):ℝ)|<=1:=by exact_mod_cast (yh (n:=n+h))
have h2:|(if qdd x h k J (n+h) then (1:ℝ) else 0)|<=1:=by split_ifs <;> norm_num
exact (ql h1 h2 (z9 _) wm).trans_eq (wh 1)}
 have h9 :
   |(∑ n∈q8 x (2*x),vonMangoldt n*((μ (n+h):ℝ)*q1f x h k J (n+h))) - (∑ n∈q8 x (2*x),vonMangoldt n*q07 (q1n x) h n*((μ (n+h):ℝ)*q1f x h k J (n+h)))|<=(1/3:ℝ)*(x:ℝ)/(q3 (x:ℝ))^A:=by
  have jt:=qjm hi hh1 ht
   (fun n=>(μ (n+h):ℝ)*q1f x h k J (n+h)) hv
  have hp:q3 ((2*x:ℕ):ℝ)<=2*q3 (x:ℝ):=by{
rw[zj,l4,dv (by norm_num) l.ne']
have j0:q3 2<=1:=by linarith [dm (by norm_num:(0:ℝ)<2)]
linarith only [j0,hd]}
  have k1:(q1n x:ℝ)<=(x:ℝ)^(1/2:ℝ):=(zu (z1 _).le).trans hr
  have h5:q3 (x:ℝ)<=2*(x:ℝ)^(1/2:ℝ):=by{
have h:=lx l.le (by norm_num:(0:ℝ)<1/2)
linarith}
  have he:(q3 (x:ℝ))^A<=(q3 (x:ℝ))^An:=by
   rw[<-qq];exact qg hd hj
  have hq:((q1n x:ℝ)+4*q3 (x:ℝ))*q3 ((2*x:ℕ):ℝ)<=(1/3:ℝ)*(x:ℝ)/(q3 (x:ℝ))^An:=by{
rw[wd (by positivity)]
have h1:(q1n x:ℝ)+4*q3 (x:ℝ)<=9*(x:ℝ)^(1/2:ℝ):=by linarith only [k1,h5]
have k0:(x:ℝ)^(1/2:ℝ)=(x:ℝ)*(x:ℝ)^(-(1/2:ℝ)):=by
 calc
  (x:ℝ)^(1/2:ℝ)=(x:ℝ)^(1+-(1/2:ℝ)):=by norm_num
  _ = (x:ℝ)*(x:ℝ)^(-(1/2:ℝ)):=by rw[vh l,za]
have u1:(9:ℝ)*2<=10*q3 (x:ℝ):=by linarith only [i]
calc
 ((q1n x:ℝ)+4*q3 (x:ℝ))*q3 ((2*x:ℕ):ℝ)*(q3 (x:ℝ))^An
  <= (9*(x:ℝ)^(1/2:ℝ))*(2*q3 (x:ℝ))*(q3 (x:ℝ))^An:=
   q7 (ql h1 hp (w7 (by exact_mod_cast (by omega:1<=2*x))) (by positivity)) (by positivity)
 _ = (9*2)*((x:ℝ)^(1/2:ℝ)*(q3 (x:ℝ))^(An+1)):=by rw[pow_succ];ring
 _ <=(10*q3 (x:ℝ))*((x:ℝ)^(1/2:ℝ)*(q3 (x:ℝ))^(An+1)):=
   q7 u1 (by positivity)
 _ = (x:ℝ)*(10*((x:ℝ)^(-(1/2:ℝ))*(q3 (x:ℝ))^(An+2))):=by
   rw[k0,show An+2=(An+1)+1 by omega,pow_succ];ring
 _ <=(x:ℝ)*(1/3:ℝ):=q5 v l.le
 _ = (1/3:ℝ)*(x:ℝ):=by ring}
  exact (jt.trans hq).trans (yd (by positivity)
   (wx hw A) he)
 have hf:∀ q N1 N2:ℕ,1<=q->(q:ℝ)<=(x:ℝ)^(2*q0z Θ)->qy q h->N1<=N2->q*N2<=2*x->
   |∑ m∈q8 N1 N2,q2z (q1n x) m*(if qy m h then (1:ℝ) else 0)*(μ (q*m+h):ℝ)*q1f x h k J (q*m+h)|<=(x:ℝ)/((q:ℝ)*(q3 (x:ℝ))^(A+4)):=
  fun q N1 N2 hq1 hqPow hqCop hN hqN2=>uf x h q N1 N2 J hu hh1 hhLe hq1 hqPow hqCop hN hqN2 hJ
 have h6:=qp2 hi i hU1 h0 z hg hf;have h7:=qp3 hi i hU1 h0 z hf
 have h4:=qon (Z:=q1n x) (h:=h) h0
  (fun n=>(μ (n+h):ℝ)*q1f x h k J (n+h))
 have ho:(∑ n∈q8 x (2*x),vonMangoldt n*(μ (n+h):ℝ)*q1f x h k J (n+h))=∑ n∈q8 x (2*x),vonMangoldt n*((μ (n+h):ℝ)*q1f x h k J (n+h)):=
  q6 rfl fun n _=>by ring
 have hy:(∑ d∈q8 (q6k Θ x) (2*x),∑ r∈q8 (q6k Θ x) (2*x),if x< d*r/\d*r<=2*x then (μ d:ℝ)*q07 (q1n x) h d*(q5i (q6k Θ x) r*q07 (q1n x) h r)*((μ (d*r+h):ℝ)*q1f x h k J (d*r+h)) else 0)=∑ d∈q8 (q6k Θ x) (2*x),∑ r∈q8 (q6k Θ x) (2*x),if x< d*r/\d*r<=2*x then (μ d:ℝ)*q07 (q1n x) h d*(q5i (q6k Θ x) r*q07 (q1n x) h r)*(μ (d*r+h):ℝ)*q1f x h k J (d*r+h)
    else 0:=
  q6 rfl fun d _=>q6 rfl fun r _=>by
   split_ifs <;> ring
 have h8:∀ a b c d e B:ℝ,b=c-d+e->
   |a-b|<=B->|c|<=B->|d|<=B->|a-e|<=3*B:=by
  intro a b c d e B hSplit h1 h2 h3;have u3:a-e=(a-b)+(c-d):=by linarith
  rw[u3];have t1:=lf (a-b) (c-d);have t2:=abs_sub c d;linarith
 rw[ho,<-hy]
 exact (h8 _ _ _ _ _ ((1/3:ℝ)*(x:ℝ)/(q3 (x:ℝ))^A)
  h4 h9 h6 h7).trans_eq (by ring)
def q15 (x h:ℕ):List ℕ->Finset ℕ
 | []=>{1}
 | j :: rest=>
  ((q02 x h j) ×ˢ (q15 x h rest)).image (fun p=>p.1*p.2)
def jx (x h k:ℕ) (J:Finset ℕ):Finset ℕ:=q15 x h ((q0i J k).sort (·<=·))
def q27 (x h k:ℕ) (J:Finset ℕ):ℝ:=∏ j∈q0i J k,∑ p∈q02 x h j,(1/(p:ℝ))
def q7b (x h k:ℕ) (J:Finset ℕ) (q:ℕ):ℝ:=∏ j∈q0i J k,((q3m x h j q+1:ℕ):ℝ)
lemma q1v {x h:ℕ} (hx:1<=x) {L:List ℕ} (l:L.Nodup) :∀ a∈q15 x h L,1<=a/\Squarefree a/\qy a h/\μ a=(-1:ℤ)^L.length/\(∀ p:ℕ,vm p->p ∣ a->∃ j∈L,p∈q02 x h j):=by{
induction L with
| nil=>
 intro a ha;rw[q15,zl] at ha;subst ha
 refine ⟨zo,squarefree_one,eo h,by simp,fun p hp hp1=>
   False.elim (hp.not_dvd_one hp1)⟩
| cons j rest ih=>
 rw[List.nodup_cons] at l;intro a ha;rw[q15,vl] at ha;obtain ⟨⟨p,b⟩,hMem,rfl⟩:=ha;rw[v9] at hMem;have i:vm p:=q1z hMem.1;have v:qy p h:=q5k hMem.1;have hb:=ih l.2 b hMem.2
 have o:qy p b:=by
   apply i.coprime_iff_not_dvd.mpr;intro h7;obtain ⟨j',z,h2⟩:=hb.2.2.2.2 p i h7;have h6:j≠j':=fun heq=>l.1 (heq ▸ z);exact wr.mp (q3c hx h6) hMem.1 h2
 refine ⟨yf i.pos hb.1,(tc o).mpr ⟨i.squarefree,hb.2.1⟩,v.mul_left hb.2.2.1,?_,?_⟩
 . rw[ArithmeticFunction.isMultiplicative_moebius.map_mul_of_coprime o,ArithmeticFunction.moebius_apply_prime i,hb.2.2.2.1,List.length_cons,pow_succ']
 {
intro q hq h4
rcases hq.dvd_mul.mp h4 with hqp | hqb
. have h5:=(zz hq i).mp hqp;exact ⟨j,ld,h5 ▸ hMem.1⟩
. obtain ⟨j',z,h3⟩:=hb.2.2.2.2 q hq hqb;exact ⟨j',mu _ z,h3⟩}}
lemma q9t {x h j:ℕ} (hx:1<=x) {l:List ℕ}
  (z:j ∉ l) (i:l.Nodup) :
  ko (fun p:ℕ × ℕ=>p.1*p.2)
   (((q02 x h j) ×ˢ (q15 x h l):Finset (ℕ × ℕ)):Set (ℕ × ℕ)):=by
 intro ⟨p1,b1⟩ h1 ⟨p2,b2⟩ h2 hEq;rw[zx,v9] at h1 h2;dsimp only at hEq;have v:=q1z h1.1;have h8:=q1z h2.1;have h9:=q1v hx i b1 h1.2;have h6:=q1v hx i b2 h2.2
 have o:qy p1 b2:=by
  apply v.coprime_iff_not_dvd.mpr;intro h0;obtain ⟨j',h7,h4⟩:=h6.2.2.2.2 p1 v h0;exact wr.mp (q3c hx (fun (heq:j=j')=>z (heq ▸ h7))) h1.1 h4
 have h5:p1 ∣ p2:=o.dvd_of_dvd_mul_right ⟨b1,hEq.symm⟩;have h3:p1=p2:=(zz v h8).mp h5;subst h3;exact yk rfl (yc v.pos hEq)
lemma qco {x h:ℕ} (hx:1<=x) {L:List ℕ} (i:L.Nodup) :(∑ a∈q15 x h L,(1/(a:ℝ)))=(L.map (fun j=>∑ p∈q02 x h j,(1/(p:ℝ)))).prod:=by
 induction L with
 | nil=>simp[q15]
 | cons j rest ih=>
  rw[List.nodup_cons] at i;rw[q15,ba (fun x hx1 y hy1 h=>q9t hx i.1 i.2 (zx.mpr hx1) (zx.mpr hy1) h),y4];simp only[xc,aa,<-ih i.2];rw[vj];refine q6 rfl fun p _=>?_;rw[qd];refine q6 rfl fun b _=>by simp only[de,zj,mul_inv]
private lemma qb9 {α:Type*} [DecidableEq α] (f:α->ℝ) {L:List α}
  (i:L.Nodup):∏ a∈L.toFinset,f a=(L.map f).prod:=by
 induction L with
 | nil=>simp
 | cons a rest ih=>
  rw[List.nodup_cons] at i
  rw[List.toFinset_cons,zm (by simpa using i.1),
   xc,aa,ih i.2]
lemma q99 {x h k:ℕ} (hx:1<=x) (J:Finset ℕ) :(∑ a∈jx x h k J,(1/(a:ℝ)))=q27 x h k J:=by
 dsimp[jx,q27];rw[qco hx (Finset.sort_nodup (q0i J k) (·<=·))];have l:((q0i J k).sort (·<=·)).toFinset=q0i J k:=by ext j;simp
 have i:=Finset.sort_nodup (q0i J k) (·<=·)
 conv_rhs=>rw[<-l,qb9 _ i]
private lemma qfj {x h j' v c:ℕ} (i:c ∣ v)
  (z:∀ p∈q02 x h j',qy p c) :
  q3m x h j' (v/c)=q3m x h j' v:=by
 dsimp[q3m];congr 1;ext p;simp only[q4];constructor
 . rintro ⟨hp,hpd⟩;exact ⟨hp,hpd.trans (k4 i)⟩
 . rintro ⟨hp,hpv⟩;refine ⟨hp,?_⟩;have l:=z p hp;have o:=vd i;rw[<-o] at hpv;exact l.dvd_of_dvd_mul_left hpv
private lemma qhy {x h j v p:ℕ} (hp:p∈q02 x h j) (o:p ∣ v) :q3m x h j (v/p)+1=q3m x h j v+(if p^2 ∣ v then 1 else 0):=by{
have i:vm p:=q1z hp;dsimp[q3m]
by_cases h0:p^2 ∣ v
. rw[v8 h0]
  have h2:(q02 x h j).filter (fun q=>q ∣ v/p)=(q02 x h j).filter (fun q=>q ∣ v):=by{
ext q;simp only[q4];constructor
. rintro ⟨hq,hqd⟩;exact ⟨hq,hqd.trans (k4 o)⟩
. rintro ⟨hq,hqv⟩;refine ⟨hq,?_⟩
  by_cases h1:q=p
  . subst h1;obtain ⟨k,hk⟩:=h0;refine ⟨k,?_⟩;apply yc i.pos;rw[vd o,hk];ring
  . have z:qy q p:=(mv (q1z hq) i).mpr h1;have l:=vd o;rw[<-l] at hqv;exact z.dvd_of_dvd_mul_left hqv}
  rw[h2]
. rw[qu h0,dk]
  have h2:(q02 x h j).filter (fun q=>q ∣ v/p)=((q02 x h j).filter (fun q=>q ∣ v)).erase p:=by{
ext q;simp only[q4,gq];constructor
. rintro ⟨hq,hqd⟩
  have h3:q≠p:=by
   intro h1;subst h1;apply h0;obtain ⟨k,hk⟩:=hqd;refine ⟨k,?_⟩;have l:=vd o;rw[hk] at l;linarith
  exact ⟨h3,hq,hqd.trans (k4 o)⟩
. rintro ⟨h3,hq,hqv⟩;refine ⟨hq,?_⟩;have z:qy q p:=(mv (q1z hq) i).mpr h3;have l:=vd o;rw[<-l] at hqv;exact z.dvd_of_dvd_mul_left hqv}
  have h4:p∈(q02 x h j).filter (fun q=>q ∣ v):=q4.mpr ⟨hp,o⟩;rw[h2,ot h4]}
private lemma ql5 {x h v:ℕ} (hx:1<=x) {L:List ℕ} (i:L.Nodup) :(∑ a∈(q15 x h L).filter (fun a=>a ∣ v),1/(L.map (fun j=>((q3m x h j (v/a)+1:ℕ):ℝ))).prod)<=1/\((∀ j∈L,0< q3m x h j v)->(∀ j∈L,∀ p∈q02 x h j,¬ (p^2 ∣ v))->(∑ a∈(q15 x h L).filter (fun a=>a ∣ v),1/(L.map (fun j=>((q3m x h j (v/a)+1:ℕ):ℝ))).prod)=1):=by{
induction L with
| nil=>
 have hl:({1}:Finset ℕ).filter (fun a=>a ∣ v)={1}:=by
   ext a;simp only[q4,zl];exact ⟨fun h=>h.1,fun h=>⟨h,h ▸ one_dvd v⟩⟩
 simp[q15,hl]
| cons j rest ih=>
 rw[List.nodup_cons] at i;obtain ⟨j0,hz⟩:=ih i.2
 have h4 :(∑ a∈(q15 x h (j :: rest)).filter (fun a=>a ∣ v),1/(((j :: rest).map (fun j'=>((q3m x h j' (v/a)+1:ℕ):ℝ))).prod))=(∑ p∈(q02 x h j).filter (fun p=>p ∣ v),(1/((q3m x h j (v/p)+1:ℕ):ℝ)))*(∑ b∈(q15 x h rest).filter (fun b=>b ∣ v),1/(rest.map (fun j'=>((q3m x h j' (v/b)+1:ℕ):ℝ))).prod):=by{
have hu:(q15 x h (j :: rest)).filter (fun a=>a ∣ v)=(((q02 x h j).filter (fun p=>p ∣ v)) ×ˢ ((q15 x h rest).filter (fun b=>b ∣ v))).image (fun x=>x.1*x.2):=by{
ext a;simp only[q15,q4,vl,v9];constructor
. rintro ⟨⟨⟨p,b⟩,⟨hp,hb⟩,rfl⟩,hpbv⟩;exact ⟨⟨p,b⟩,⟨⟨hp,(v6 p b).trans hpbv⟩,⟨hb,(gz b p).trans hpbv⟩⟩,rfl⟩
. rintro ⟨⟨p,b⟩,⟨⟨hp,hpv⟩,⟨hb,hbv⟩⟩,rfl⟩;have h1:=q1z hp;have l:=q1v hx i.2 b hb
  have h0:qy p b:=by
   apply h1.coprime_iff_not_dvd.mpr;intro ha;obtain ⟨j',hj',hd⟩:=l.2.2.2.2 p h1 ha;exact wr.mp (q3c hx (fun (heq:j=j')=>i.1 (heq ▸ hj'))) hp hd
  exact ⟨⟨⟨p,b⟩,⟨hp,hb⟩,rfl⟩,h0.mul_dvd_of_dvd_of_dvd hpv hbv⟩}
rw[hu,ba (fun x hx1 y hy1 h=>q9t hx i.1 i.2 (zx.mpr (v9.mpr ⟨(q4.mp (v9.mp hx1).1).1,(q4.mp (v9.mp hx1).2).1⟩)) (zx.mpr (v9.mpr ⟨(q4.mp (v9.mp hy1).1).1,(q4.mp (v9.mp hy1).2).1⟩)) h)];rw[y4,vj];refine q6 rfl fun p hp=>?_;rw[qd];refine q6 rfl fun b hb=>?_;have o:=q4.mp hp;have hn:=q4.mp hb;have h1:=q1z o.1;have l:=q1v hx i.2 b hn.1
have h0:qy p b:=by
  apply h1.coprime_iff_not_dvd.mpr;intro ha;obtain ⟨j',hj',hd⟩:=l.2.2.2.2 p h1 ha;exact wr.mp (q3c hx (fun (heq:j=j')=>i.1 (heq ▸ hj'))) o.1 hd
have hpbv:p*b ∣ v:=h0.mul_dvd_of_dvd_of_dvd o.2 hn.2
have h5:q3m x h j (v/(p*b))=q3m x h j (v/p):=by{
rw[<-ut]
have hm:b ∣ v/p:=by
  obtain ⟨k,hk⟩:=hpbv;refine ⟨k,?_⟩;apply yc h1.pos;rw[vd o.2,hk];ring
refine qfj hm fun q hq=>?_;have hf:=q1z hq;apply hf.coprime_iff_not_dvd.mpr;intro j2;obtain ⟨j',hj',hw⟩:=l.2.2.2.2 q hf j2;exact wr.mp (q3c hx (fun (heq:j=j')=>i.1 (heq ▸ hj'))) hq hw}
have h9:∀ j'∈rest,q3m x h j' (v/(p*b))=q3m x h j' (v/b):=by{
intro j' hj';rw[wy p b,<-ut]
have ho:p ∣ v/b:=by
  obtain ⟨k,hk⟩:=hpbv;refine ⟨k,?_⟩;apply yc l.1;rw[vd hn.2,hk];ring
refine qfj ho fun q hq=>?_;have hf:=q1z hq;have j1:j≠j':=fun heq=>i.1 (heq ▸ hj');have hv:q≠p:=fun heq=>wr.mp (q3c hx j1) o.1 (heq ▸ hq);exact (mv hf h1).mpr hv}
simp only[xc,aa,h5]
have he:rest.map (fun j'=>((q3m x h j' (v/(p*b))+1:ℕ):ℝ))=rest.map (fun j'=>((q3m x h j' (v/b)+1:ℕ):ℝ)):=
  List.map_congr_left fun j' hj'=>by rw[h9 j' hj']
rw[he];simp only[de,mul_inv]}
 rw[h4]
 have h3:(∑ p∈(q02 x h j).filter (fun p=>p ∣ v),(1/((q3m x h j (v/p)+1:ℕ):ℝ)))<=1:=by{
by_cases hg:q3m x h j v=0
. have ht:(q02 x h j).filter (fun p=>p ∣ v)=∅:=r6.mp hg;rw[ht,fc];norm_num
. have z:(0:ℝ)<(q3m x h j v:ℝ):=by exact_mod_cast z6 hg
  calc
    (∑ p∈(q02 x h j).filter (fun p=>p ∣ v),(1/((q3m x h j (v/p)+1:ℕ):ℝ)))
     <= ∑ _p∈(q02 x h j).filter (fun p=>p ∣ v),(1/(q3m x h j v:ℝ)):=by{
refine qc fun p hp=>?_;have o:=q4.mp hp;have hj:=qhy o.1 o.2;exact gh z (by exact_mod_cast (by omega:q3m x h j v<=q3m x h j (v/p)+1))}
    _ = (q3m x h j v:ℝ)*(1/(q3m x h j v:ℝ)):=by rw[qz,w4];rfl
    _ = 1:=mul_one_div_cancel z.ne'}
 have h8:0<=∑ b∈(q15 x h rest).filter (fun b=>b ∣ v),1/(rest.map (fun j'=>((q3m x h j' (v/b)+1:ℕ):ℝ))).prod:=by{
refine qw fun b _=>yx wm ?_
exact List.prod_nonneg fun y hy=>by
  obtain ⟨j',_,rfl⟩:=e8.mp hy;exact qf _}
 constructor
 . exact (ql h3 j0 h8 wm).trans_eq (wh 1)
 {
intro hi h6
have h7:=hz (fun j' hj'=>hi j' (mu _ hj'))
  (fun j' hj'=>h6 j' (mu _ hj'))
have z:(0:ℝ)<(q3m x h j v:ℝ):=by exact_mod_cast hi j ld
have h2:(∑ p∈(q02 x h j).filter (fun p=>p ∣ v),(1/((q3m x h j (v/p)+1:ℕ):ℝ)))=1:=by{
have hr:∀ p∈(q02 x h j).filter (fun p=>p ∣ v),(1/((q3m x h j (v/p)+1:ℕ):ℝ))=1/(q3m x h j v:ℝ):=by
  intro p hp;have o:=q4.mp hp;have hj:=qhy o.1 o.2;rw[qu (h6 j ld p o.1),dk] at hj;rw[hj]
rw[q6 rfl hr,qz,w4];exact mul_one_div_cancel z.ne'}
rw[h2,h7,wh]}}
lemma qok {x h k:ℕ} (hx:1<=x) (J:Finset ℕ) (v:ℕ) :(∑ a∈(jx x h k J).filter (fun a=>a ∣ v),1/q7b x h k J (v/a))<=1:=by{
let L:=(q0i J k).sort (·<=·);have i:L.Nodup:=Finset.sort_nodup (q0i J k) (·<=·)
have l:∀ q:ℕ,q7b x h k J q=(L.map (fun j=>((q3m x h j q+1:ℕ):ℝ))).prod:=by
 intro q;dsimp[q7b];have o:L.toFinset=q0i J k:=by ext j;simp[L]
 rw[<-o,qb9 _ i]
simp_rw[l];exact (ql5 hx i).1}
lemma qpe {x h k v:ℕ} (hx:1<=x) {J:Finset ℕ}
   (hr:J⊆qi (q6j x)) (z:J.card=3*k)
   (h9:∀ j∈q0i J k,∀ p∈q02 x h j,¬ (p^2 ∣ v)) :
   (μ v:ℝ)*q1f x h k J v=(-1:ℝ)^k*∑ a∈(jx x h k J).filter (fun a=>a ∣ v),((μ (v/a):ℝ)*q6w x h k J (v/a))/q7b x h k J (v/a):=by
 let L:=(q0i J k).sort (·<=·);have h0:L.Nodup:=Finset.sort_nodup (q0i J k) (·<=·);have hz:L.length=k:=by rw[Finset.length_sort,qb3 z]
 have he:∀ q:ℕ,q7b x h k J q=(L.map (fun j=>((q3m x h j q+1:ℕ):ℝ))).prod:=by
   intro q;dsimp[q7b];have hu:L.toFinset=q0i J k:=(by ext j;simp[L]);rw[<-hu,qb9 _ h0]
 rw[qef hr z]
 by_cases h5:∀ j∈q0i J k,0< q3m x h j v
 {
have h7:qfk x h k J v=1:=(by dsimp[qfk];rw[v8 h5]);rw[h7,zf]
have hd:∀ a∈(jx x h k J).filter (fun a=>a ∣ v),(-1:ℝ)^k*(((μ (v/a):ℝ)*q6w x h k J (v/a))/q7b x h k J (v/a))=((μ v:ℝ)*q6w x h k J v)*(1/q7b x h k J (v/a)):=by{
intro a ha;have h2:=q4.mp ha;have o:=q1v hx h0 a h2.1
have hn:qy a (v/a):=by
 apply ce;intro p hp hl jb;obtain ⟨j,hjL,h4⟩:=o.2.2.2.2 p hp hl;have h3:j∈q0i J k:=(lm (·<=·)).mp hjL;apply h9 j h3 p h4;have j2:=vd h2.2;rw[<-j2,sq];exact Nat.mul_dvd_mul hl jb
have ht:(-1:ℝ)^k*(μ (v/a):ℝ)=(μ v:ℝ):=by
 have h1:μ v=μ a*μ (v/a):=by
  conv_lhs=>rw[<-vd h2.2]
  exact ArithmeticFunction.isMultiplicative_moebius.map_mul_of_coprime hn
 have j1:(μ a:ℝ)=(-1:ℝ)^k:=(by rw[o.2.2.2.1,hz];push_cast;rfl);have js:(μ v:ℝ)=(μ a:ℝ)*(μ (v/a):ℝ):=(by exact_mod_cast h1);rw[js,j1]
have hg:q6w x h k J (v/a)=q6w x h k J v:=by{
have hy:∀ (S:Finset ℕ) (m:ℕ),(∀ p∈S,vm p/\∃ j∈q0i J k,p∈q02 x h j)->q6w x h k J ((∏ p∈S,p)*m)=q6w x h k J m:=by{
intro S m hS
induction S using z5 generalizing m with
| empty=>simp
| insert p U hp ihU=>
 rw[zm hp,w8];obtain ⟨_,j,h3,h4⟩:=hS p (vo p U);rw[qi0 hx z h3 h4];exact ihU m fun q hq=>hS q (qv hq)}
have h8:(∏ p∈a.primeFactors,p)=a:=ud o.2.1
have hw:∀ p∈a.primeFactors,vm p/\∃ j∈q0i J k,p∈q02 x h j:=by
 intro p hp;have ja:=w5 hp;obtain ⟨j,hjL,h4⟩:=o.2.2.2.2 p ja (bq hp);exact ⟨ja,j,(lm (·<=·)).mp hjL,h4⟩
have hm:=hy a.primeFactors (v/a) hw;rw[h8,vd h2.2] at hm;exact hm.symm}
rw[<-hg,<-ht];ring}
rw[qd,q6 rfl hd,<-qd]
have hf:(∑ a∈(jx x h k J).filter (fun a=>a ∣ v),1/q7b x h k J (v/a))=1:=by
 simp_rw[he]
 exact (ql5 hx h0).2
  (fun j hj=>h5 j ((lm (·<=·)).mp hj))
  (fun j hj=>h9 j ((lm (·<=·)).mp hj))
rw[hf,wh]}
 {
have h6:qfk x h k J v=0:=(by dsimp[qfk];rw[qu h5]);rw[h6,zn,zk];symm;rw[ly];right;refine qx fun a ha=>?_;exfalso;have h2:=q4.mp ha;apply h5;intro j hj;have hjL:j∈L:=(lm (·<=·)).mpr hj
have ho:∀ (l:List ℕ) (b:ℕ),b∈q15 x h l->∀ i∈l,∃ p∈q02 x h i,p ∣ b:=by{
intro l
induction l with
| nil=>intro _ _ _ hi;simp at hi
| cons j0 rest ih=>
 intro b hb i hi;rw[q15,vl] at hb;obtain ⟨⟨p,b'⟩,hMem,rfl⟩:=hb;rw[v9] at hMem
 rcases oz.mp hi with rfl | hiRest
 . exact ⟨p,hMem.1,v6 p b'⟩
 . obtain ⟨q,hq,ji⟩:=ih b' hMem.2 i hiRest;exact ⟨q,hq,yb ji p⟩}
obtain ⟨p,h4,hl⟩:=ho L a h2.1 j hjL;dsimp[q3m];exact fz.mpr ⟨p,q4.mpr ⟨h4,hl.trans h2.2⟩⟩}
def qa1 (u:ℝ):ℝ:=max 0 (1 - |u-1|)
lemma qi6 (u:ℝ):0<=qa1 u:=vk _ _
lemma qmt (u:ℝ):qa1 u<=1:=by
 dsimp[qa1];exact ty wm (by linarith [z9 (u-1)])
lemma q96 {u:ℝ} (l:u<=0):qa1 u=0:=by
 dsimp[qa1];have i:|u-1| = 1-u:=by rw[abs_of_nonpos (by linarith)];ring
 rw[i];exact ul (by linarith)
lemma q9f {u:ℝ} (l:2<=u):qa1 u=0:=by
 dsimp[qa1];have i:|u-1| = u-1:=vz (by linarith)
 rw[i];exact ul (by linarith)
def jv (j:ℤ) (a:ℕ):ℝ:=if a=0 then 0 else qa1 (q3 (a:ℝ)/q3 2-(j:ℝ))
lemma q1g (j:ℤ) (a:ℕ):0<=jv j a:=by
 dsimp[jv]
 split_ifs
 . exact zo
 . exact qi6 _
lemma q2s (j:ℤ) (a:ℕ):jv j a<=1:=by
 dsimp[jv]
 split_ifs
 . exact wm
 . exact qmt _
lemma q0v {j:ℤ} {a:ℕ} (o:jv j a≠0) :1<=a/\(2:ℝ)^j<(a:ℝ)/\(a:ℝ)<4*(2:ℝ)^j:=by{
have z:a≠0:=by intro h;subst h;simp[jv] at o
have h0:1<=a:=cf.mpr z;have l:(0:ℝ)<(a:ℝ):=by exact_mod_cast h0
have i:0< q3 2:=fb (by norm_num)
dsimp[jv] at o;rw[qu z] at o;have h6:0< q3 (a:ℝ)/q3 2-(j:ℝ):=by by_contra hle;exact o (q96 (rd.mp hle))
have h5:q3 (a:ℝ)/q3 2-(j:ℝ)<2:=by by_contra hge;exact o (q9f (rd.mp hge))
have h4:(j:ℝ)*q3 2< q3 (a:ℝ):=by
  have h1:(j:ℝ)< q3 (a:ℝ)/q3 2:=(by linarith);exact (lt_div_iff₀ i).mp h1
have h3:q3 (a:ℝ)<((j:ℝ)+2)*q3 2:=by
  have h1:q3 (a:ℝ)/q3 2<(j:ℝ)+2:=(by linarith);exact (ma i).mp h1
refine ⟨h0,?_,?_⟩
. have v:(2:ℝ)^j=qb ((j:ℝ)*q3 2):=by
   rw[<-iv,gv (by norm_num:(0:ℝ)<2),wy]
  rw[v,<-cl l];exact od.mpr h4
. have v:4*(2:ℝ)^j=qb (((j:ℝ)+2)*q3 2):=by
   rw[<-iv,gv (by norm_num:(0:ℝ)<2),
    show ((j:ℝ)+2)*q3 2=q3 2*(j:ℝ)+q3 4 by
     rw[show (4:ℝ)=2^2 by norm_num,bf];push_cast;ring,
    bx,cl (by norm_num:(0:ℝ)<4),wy]
  rw[v,<-cl l];exact od.mpr h3}
lemma qnj {a K:ℕ} (h4:1<=a) (h9:a<2^K) :(∑ j∈q9 (-1:ℤ) (K:ℤ),jv j a)=1:=by{
have z:a≠0:=by omega
have h0:(0:ℝ)<(a:ℝ):=by exact_mod_cast h4
have i:0< q3 2:=fb (by norm_num)
let u:ℝ:=q3 (a:ℝ)/q3 2;have h7:0<=u:=yx (w7 (by exact_mod_cast h4)) i.le
have h3:u<(K:ℝ):=by
 dsimp[u];rw[ma i]
 have h1:q3 (a:ℝ)< q3 ((2^K:ℕ):ℝ):=
  lq h0 (by exact_mod_cast h9)
 rwa[kj,bf,l4] at h1
let n:ℤ:=⌊u⌋;have hd:(0:ℤ)<=n:=Int.floor_nonneg.mpr h7;have he:n<(K:ℤ):=Int.floor_lt.mpr (by exact_mod_cast h3)
have l:({n-1,n}:Finset ℤ)⊆q9 (-1:ℤ) (K:ℤ):=by
 intro j hj;rw[wz,zl] at hj;rw[qk]
 rcases hj with rfl | rfl <;> omega
have o:∀ j∈q9 (-1:ℤ) (K:ℤ),j ∉ ({n-1,n}:Finset ℤ)->jv j a=0:=by
 intro j _ v;rw[wz,zl,not_or] at v;dsimp[jv];rw[qu z];have h5:(n:ℝ)<=u:=t6 u;have h6:u<(n:ℝ)+1:=mr u
 rcases lt_or_gt_of_ne v.2 with hlt | hgt
 . have hb:j<=n-2:=(by omega);have hi:(j:ℝ)<=(n:ℝ)-2:=(by exact_mod_cast hb);exact q9f (by linarith)
 . have ha:n+1<=j:=(by omega);have hf:(n:ℝ)+1<=(j:ℝ):=(by exact_mod_cast ha);exact q96 (by linarith)
rw[<-bj l o,Finset.sum_pair (by omega:n-1≠n)]
dsimp[jv,qa1];rw[qu z,qu z];have h5:(n:ℝ)<=u:=t6 u;have h6:u<(n:ℝ)+1:=mr u
have h1:|u-((n-1:ℤ):ℝ)-1| = u-(n:ℝ):=by
 push_cast;rw[show u-((n:ℝ)-1)-1=u-(n:ℝ) by ring,vz (by linarith)]
have h2:|u-(n:ℝ)-1| = 1-(u-(n:ℝ)):=by
 rw[abs_of_nonpos (by linarith)];ring
rw[h1,h2,kl (by linarith),kl (by linarith)]
ring}
def q7g (u:ℝ):ℝ:=max 0 (min 1 ((8 - |u|)/4))
lemma qge {u:ℝ} (i:|u|<=4):q7g u=1:=by
 dsimp[q7g];rw[min_eq_left (by linarith),kl wm]
lemma qab {u:ℝ} (i:8<=|u|):q7g u=0:=by
 dsimp[q7g];rw[min_eq_right (by linarith),ul (by linarith)]
def q37 (v:ℝ):ℝ:=if v=0 then 12
 else nx (12*v4*v)*nx (4*v4*v)/(4*v4^2*v^2)
lemma qa2 (v:ℝ):|q37 v|<=48/(1+|v|)^2:=by{
dsimp[q37]
split_ifs with hv
. subst hv;norm_num
. by_cases h9:|v|<=1
  {
have h3:|nx (12*v4*v)|<=12*v4*|v|:=by
 have h:=Real.abs_sin_le_abs (x:=12*v4*v);rwa[gk,wi (by positivity:0<12*v4)] at h
have h4:|nx (4*v4*v)|<=4*v4*|v|:=by
 have h:=Real.abs_sin_le_abs (x:=4*v4*v);rwa[gk,wi (by positivity:0<4*v4)] at h
have i:0<4*v4^2*v^2:=by positivity
have z:|nx (12*v4*v)*nx (4*v4*v)/(4*v4^2*v^2)|<=12:=by{
rw[fu,gk,wi i,vy i]
calc
 |nx (12*v4*v)| * |nx (4*v4*v)|
  <= (12*v4*|v|)*(4*v4*|v|):=
   ql h3 h4 (z9 _) (by positivity)
 _ = 12*(4*v4^2*|v|^2):=by ring
 _ = 12*(4*v4^2*v^2):=by rw[sq_abs]}
have h8:(1+|v|)^2<=4:=by nlinarith [z9 v]
have o:(12:ℝ)<=48/(1+|v|)^2:=by
 rw[wd (by positivity)];nlinarith
exact z.trans o}
  {
have ha:1 < |v|:=n9.mp h9
have i:0<4*v4^2*v^2:=(by positivity);have h7:2<=v4:=(by linarith [Real.pi_gt_three])
have h6:|nx (12*v4*v)*nx (4*v4*v)|<=1:=by
 rw[gk];exact (ql (Real.abs_sin_le_one _) (Real.abs_sin_le_one _) (z9 _) wm).trans_eq (wh 1)
have l:|nx (12*v4*v)*nx (4*v4*v)/(4*v4^2*v^2)|<=1/v^2:=by{
rw[fu,wi i]
calc
 _ <=1/(4*v4^2*v^2):=qm h6 i.le
 _ <=1/v^2:=by{
refine gh (by positivity) ?_
have h0:(4:ℝ)<=v4^2:=(by nlinarith);nlinarith [tm hv,h0]}}
have h5:1/v^2<=48/(1+|v|)^2:=by
 rw[gs (tm hv) (by positivity)]
 have h1:1+|v|<=2*|v|:=(by linarith);have h2:(1+|v|)^2<=4*|v|^2:=(by nlinarith [z9 v]);rw[sq_abs] at h2;nlinarith [tm hv]
exact l.trans h5}}
def q5t (x h k:ℕ) (J:Finset ℕ) (M N:ℕ) (α β:ℕ->ℂ):ℂ:=∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),α m*β n*((μ (m*n+h):ℤ):ℂ)*(q1f x h k J (m*n+h):ℂ)
def q8c (x h k:ℕ) (J:Finset ℕ) (M N:ℕ) (α β:ℕ->ℂ) (j:ℤ) (q:ℕ):ℂ:=∑ a∈jx x h k J,∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),if m*n+h=a*q then (jv j a:ℂ)*α m*β n else 0
def q68 (x h k:ℕ) (J:Finset ℕ) (M N:ℕ) (α β:ℕ->ℂ) (j:ℤ):ℝ:=(q27 x h k J)^(-2:ℝ)*∑ q∈q9 1 (⌊((4*M*N+h:ℕ):ℝ)/(2:ℝ)^j⌋₊+1),‖q8c x h k J M N α β j q‖^2
lemma qmo {x h k M N:ℕ} (hx:16<=x) (hM:1<=M) (hN:1<=N)
  {J:Finset ℕ} (he:J⊆qi (q6j x)) (h7:J.card=3*k)
  {α β:ℕ->ℂ} {Cα Cβ:ℝ} (k0:0<=Cα) (vt:0<=Cβ)
  (hi:∀ m∈q8 M (2*M),‖α m‖<=Cα)
  (hl:∀ n∈q8 N (2*N),‖β n‖<=Cβ)
  (_vi:∀ m∈q8 M (2*M),α m≠0->∀ p∈m.primeFactors,q1n x< p)
  (h6:0< q27 x h k J)
  {K:ℕ} (hK:∀ a∈jx x h k J,a<2^K) :
  ‖q5t x h k J M N α β‖<=2*Cα*Cβ*((M:ℝ)*(N:ℝ)*(∑ j∈q0i J k,∑ p∈q02 x h j,(1/((p:ℝ)^2)))+(M:ℝ)*((q0i J k).biUnion (fun j=>q02 x h j)).card)+q27 x h k J*∑ j∈q9 (-1:ℤ) (K:ℤ),vq ((((⌊((4*M*N+h:ℕ):ℝ)/(2:ℝ)^j⌋₊+1:ℕ):ℝ))*q68 x h k J M N α β j):=by
 let P0:Finset ℕ:=(q0i J k).biUnion (fun j=>q02 x h j);let cWt (q:ℕ):ℂ:=(((μ q:ℝ)*q6w x h k J q/q7b x h k J q:ℝ):ℂ)
 have ji:∀ q,‖cWt q‖<=1:=by{
intro q;dsimp[cWt];rw[ve,vb,fu]
have v:1<=q7b x h k J q:=by
 have w0:1<=∏ j∈q0i J k,(q3m x h j q+1):=vp fun _ _=>yn _
 simpa only [q7b,d4] using
   (show (1:ℝ)<=((∏ j∈q0i J k,(q3m x h j q+1):ℕ):ℝ) by exact_mod_cast w0)
rw[wi (zero_lt_one.trans_le v),gm (zero_lt_one.trans_le v)];rw[gk];have h1:|(μ q:ℝ)|<=1:=by exact_mod_cast (yh (n:=q))
have h2:|q6w x h k J q|<=1:=qfl x h k J q;exact ((ql h1 h2 (z9 _) wm).trans_eq (wh 1)).trans v}
 let Rsum:ℂ:=(-1:ℂ)^k*∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),α m*β n*∑ a∈(jx x h k J).filter (fun a=>a ∣ m*n+h),cWt ((m*n+h)/a)
 have hv:‖q5t x h k J M N α β - Rsum‖<=2*Cα*Cβ*((M:ℝ)*(N:ℝ)*(∑ j∈q0i J k,∑ p∈q02 x h j,(1/((p:ℝ)^2)))+(M:ℝ)*(P0.card:ℝ)):=by{
let BadPairs:=((q8 M (2*M)) ×ˢ (q8 N (2*N))).filter
 (fun mn=>α mn.1≠0/\∃ p∈P0,p^2 ∣ mn.1*mn.2+h)
have kd:q5t x h k J M N α β - Rsum=∑ mn∈BadPairs,α mn.1*β mn.2*(((μ (mn.1*mn.2+h):ℤ):ℂ)*(q1f x h k J (mn.1*mn.2+h):ℂ) - (-1:ℂ)^k*∑ a∈(jx x h k J).filter (fun a=>a ∣ mn.1*mn.2+h),cWt ((mn.1*mn.2+h)/a)):=by{
have u3:q5t x h k J M N α β - Rsum=∑ mn∈(q8 M (2*M)) ×ˢ (q8 N (2*N)),α mn.1*β mn.2*(((μ (mn.1*mn.2+h):ℤ):ℂ)*(q1f x h k J (mn.1*mn.2+h):ℂ) - (-1:ℂ)^k*∑ a∈(jx x h k J).filter (fun a=>a ∣ mn.1*mn.2+h),cWt ((mn.1*mn.2+h)/a)):=by
  dsimp[q5t,Rsum];rw[qd,<-ym,y4];refine q6 rfl fun m _=>?_;rw[qd,<-ym];refine q6 rfl fun n _=>by ring
rw[u3];symm;refine bj (zp _ _) fun ⟨m,n⟩ hmn hNot=>?_
by_cases i:α m=0
. simp[i]
. have uf:∀ j∈q0i J k,∀ p∈q02 x h j,¬ (p^2 ∣ m*n+h):=by
    intro j hj p hp v3;apply hNot;exact q4.mpr ⟨hmn,i,p,w6.mpr ⟨j,hj,hp⟩,v3⟩
  have bi:=qpe (by omega:1<=x) he h7 uf
  have vu:(((μ (m*n+h):ℤ):ℂ)*(q1f x h k J (m*n+h):ℂ))=(-1:ℂ)^k*∑ a∈(jx x h k J).filter (fun a=>a ∣ m*n+h),cWt ((m*n+h)/a):=by
    have hC:=qt (fun r:ℝ=>(r:ℂ)) bi;simpa only [cWt,dz,dr,a5,gl,ml,j9] using hC
  rw[vu,ks,zk]}
rw[kd]
have h4:∀ mn∈BadPairs,‖α mn.1*β mn.2*(((μ (mn.1*mn.2+h):ℤ):ℂ)*(q1f x h k J (mn.1*mn.2+h):ℂ) - (-1:ℂ)^k*∑ a∈(jx x h k J).filter (fun a=>a ∣ mn.1*mn.2+h),cWt ((mn.1*mn.2+h)/a))‖<=2*Cα*Cβ:=by{
intro ⟨m,n⟩ hmn;have k1:=v9.mp (q4.mp hmn).1;rw[vn,vn];have b4:‖α m‖*‖β n‖<=Cα*Cβ:=ql (hi m k1.1) (hl n k1.2) (v7 _) k0
have h9:‖((μ (m*n+h):ℤ):ℂ)*(q1f x h k J (m*n+h):ℂ) - (-1:ℂ)^k*∑ a∈(jx x h k J).filter (fun a=>a ∣ m*n+h),cWt ((m*n+h)/a)‖<=2:=by{
have h1:‖((μ (m*n+h):ℤ):ℂ)*(q1f x h k J (m*n+h):ℂ)‖<=1:=by
  rw[vn,tn,ve,vb];have ha:|(μ (m*n+h):ℝ)|<=1:=(by exact_mod_cast (yh (n:=m*n+h)));have hb:|q1f x h k J (m*n+h)|<=1:=(by dsimp[q1f];split_ifs <;> norm_num);have c2:(|(μ (m*n+h):ℤ)|:ℝ)<=1:=(by exact_mod_cast (yh (n:=m*n+h)));exact (ql c2 hb (z9 _) wm).trans_eq (wh 1)
have h2:‖(-1:ℂ)^k*∑ a∈(jx x h k J).filter (fun a=>a ∣ m*n+h),cWt ((m*n+h)/a)‖<=1:=by{
rw[vn,sc,af,xo,one_pow,zf]
calc
  ‖∑ a∈(jx x h k J).filter (fun a=>a ∣ m*n+h),cWt ((m*n+h)/a)‖
   <= ∑ a∈(jx x h k J).filter (fun a=>a ∣ m*n+h),‖cWt ((m*n+h)/a)‖:=zh _ _
  _ <=∑ a∈(jx x h k J).filter (fun a=>a ∣ m*n+h),1/q7b x h k J ((m*n+h)/a):=by{
refine qc fun a _=>?_;dsimp[cWt];rw[ve,vb,fu]
have h0:0< q7b x h k J ((m*n+h)/a):=
 vp fun j _=>by exact_mod_cast yn _
rw[wi h0];refine qm ?_ h0.le;rw[gk]
exact (ql (by exact_mod_cast (yh (n:=(m*n+h)/a)))
 (qfl _ _ _ _ _) (z9 _) wm).trans_eq (wh 1)}
  _ <=1:=qok (by omega:1<=x) J (m*n+h)}
exact (nf _ _).trans (by linarith)}
calc
  ‖α m‖*‖β n‖*_ <=(Cα*Cβ)*2:=ql b4 h9 (v7 _) (qs k0 vt)
  _ = 2*Cα*Cβ:=by ring}
have h8:(BadPairs.card:ℝ)<=(M:ℝ)*(N:ℝ)*(∑ j∈q0i J k,∑ p∈q02 x h j,(1/((p:ℝ)^2)))+(M:ℝ)*(P0.card:ℝ):=by{
have ht:(BadPairs.card:ℝ)<=∑ p∈P0,∑ m∈q8 M (2*M),if α m≠0 then (((q8 N (2*N)).filter (fun n=>p^2 ∣ m*n+h)).card:ℝ) else 0:=by{
have hq:(BadPairs.card:ℝ)=∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),if α m≠0/\∃ p∈P0,p^2 ∣ m*n+h then (1:ℝ) else 0:=by
  dsimp[BadPairs];rw[cd,f9,y4];refine q6 rfl fun m _=>q6 rfl fun n _=>by split_ifs <;> simp
rw[hq]
have c1:∀ m∈q8 M (2*M),∀ n∈q8 N (2*N),(if α m≠0/\∃ p∈P0,p^2 ∣ m*n+h then (1:ℝ) else 0)<=∑ p∈P0,if α m≠0/\p^2 ∣ m*n+h then (1:ℝ) else 0:=by{
intro m _ n _
split_ifs with hc
. obtain ⟨i,p,hp,v3⟩:=hc
  have hS:=gn
   (f:=fun p=>if α m≠0/\p^2 ∣ m*n+h then (1:ℝ) else 0)
   (fun _ _=>by split_ifs <;> norm_num) hp
  rwa[v8 ⟨i,v3⟩] at hS
. exact qw fun _ _=>by split_ifs <;> norm_num}
calc
  _ <=∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ p∈P0,if α m≠0/\p^2 ∣ m*n+h then (1:ℝ) else 0:=qc fun m hm=>qc fun n hn=>c1 m hm n hn
  _ = ∑ p∈P0,∑ m∈q8 M (2*M),if α m≠0 then (((q8 N (2*N)).filter (fun n=>p^2 ∣ m*n+h)).card:ℝ) else 0:=by{
rw[qo];have j0:∀ m∈q8 M (2*M),(∑ n∈q8 N (2*N),∑ p∈P0,if α m≠0/\p^2 ∣ m*n+h then (1:ℝ) else 0)=∑ p∈P0,∑ n∈q8 N (2*N),if α m≠0/\p^2 ∣ m*n+h then (1:ℝ) else 0:=fun _ _=>qo;rw[<-qo];rw[q6 rfl j0,qo];refine q6 rfl fun p _=>q6 rfl fun m _=>?_
by_cases i:α m≠0
. rw[v8 i,cd,f9];refine q6 rfl fun n _=>by simp[i]
. rw[qu i];refine qx fun n _=>by simp[i]}}
have hu:∀ p∈P0,∀ m∈q8 M (2*M),(if α m≠0 then (((q8 N (2*N)).filter (fun n=>p^2 ∣ m*n+h)).card:ℝ) else 0)<=(N:ℝ)/((p:ℝ)^2)+1:=by{
intro p hp m hm
by_cases i:α m≠0
. rw[v8 i];obtain ⟨j,hj,a4⟩:=w6.mp hp;have c4:=q1z a4;have d2:j< q6j x:=vv.mp (he (q5m h7 hj));have js:qy (p^2) h:=(q5k a4).pow_left 2
  have k2:=qao (q:=m) (r:=1) (e:=p^2) (h:=h) (N1:=N) (N2:=2*N)
    zo (mx c4.pos) js (by omega)
  have hy:(q8 N (2*N)).filter (fun n=>p^2 ∣ m*n+h)=(q8 N (2*N)).filter (fun n=>1 ∣ n/\p^2 ∣ m*n+h):=(by ext n;simp);rw[hy];simpa only [zf,kj,show 2*N-N=N by omega] using k2
. rw[qu i];positivity}
have hz:(∑ p∈P0,(1/((p:ℝ)^2)))=∑ j∈q0i J k,∑ p∈q02 x h j,(1/((p:ℝ)^2)):=by
  dsimp[P0];exact k3 fun j1 _ j2 _ hne=>q3c (by omega) hne
calc
  (BadPairs.card:ℝ)
    <= ∑ p∈P0,∑ _m∈q8 M (2*M),((N:ℝ)/((p:ℝ)^2)+1):=ht.trans (qc fun p hp=>qc fun m hm=>hu p hp m hm)
  _ = (M:ℝ)*(N:ℝ)*(∑ p∈P0,(1/((p:ℝ)^2)))+(M:ℝ)*(P0.card:ℝ):=by{
have hr:(q8 M (2*M)).card=M:=(by rw[t8];omega);simp_rw[qz,hr,w4,sb,zc,qz,w4];rw[qd];congr 1
. refine q6 rfl fun p _=>by ring
. ring}
  _ = (M:ℝ)*(N:ℝ)*(∑ j∈q0i J k,∑ p∈q02 x h j,(1/((p:ℝ)^2)))+
      (M:ℝ)*(P0.card:ℝ):=by rw[hz]}
calc
 ‖∑ mn∈BadPairs,_‖<=∑ mn∈BadPairs,(2*Cα*Cβ):=(zh _ _).trans (qc h4)
 _ = (2*Cα*Cβ)*(BadPairs.card:ℝ):=by simp[wy]
 _ <=2*Cα*Cβ*((M:ℝ)*(N:ℝ)*(∑ j∈q0i J k,∑ p∈q02 x h j,(1/((p:ℝ)^2)))+(M:ℝ)*(P0.card:ℝ)):=
     q5 h8 (by positivity)}
 have h3:‖Rsum‖<=q27 x h k J*∑ j∈q9 (-1:ℤ) (K:ℤ),vq ((((⌊((4*M*N+h:ℕ):ℝ)/(2:ℝ)^j⌋₊+1:ℕ):ℝ))*q68 x h k J M N α β j):=by{
let Qmax (j:ℤ):ℕ:=⌊((4*M*N+h:ℕ):ℝ)/(2:ℝ)^j⌋₊+1
have z:Rsum=(-1:ℂ)^k*∑ j∈q9 (-1:ℤ) (K:ℤ),∑ q∈q9 1 (Qmax j),cWt q*q8c x h k J M N α β j q:=by{
dsimp[Rsum];congr 1
have hw :(∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),α m*β n*∑ a∈(jx x h k J).filter (fun a=>a ∣ m*n+h),cWt ((m*n+h)/a))=∑ j∈q9 (-1:ℤ) (K:ℤ),∑ a∈jx x h k J,∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),if a ∣ m*n+h then cWt ((m*n+h)/a)*((jv j a:ℂ)*α m*β n) else 0:=by{
have vw:∀ m∈q8 M (2*M),∀ n∈q8 N (2*N),α m*β n*∑ a∈(jx x h k J).filter (fun a=>a ∣ m*n+h),cWt ((m*n+h)/a)=∑ j∈q9 (-1:ℤ) (K:ℤ),∑ a∈jx x h k J,if a ∣ m*n+h then cWt ((m*n+h)/a)*((jv j a:ℂ)*α m*β n) else 0:=by{
intro m _ n _;rw[qo,qd,wb];refine q6 rfl fun a ha=>?_
have o:=q1v (by omega:1<=x)
  (Finset.sort_nodup (q0i J k) (·<=·)) a ha
have u2:(∑ j∈q9 (-1:ℤ) (K:ℤ),(jv j a:ℂ))=1:=by rw[<-ml,qnj o.1 (hK a ha),gl]
by_cases l:a ∣ m*n+h
. simp_rw[v8 l,show ∀ j:ℤ,cWt ((m*n+h)/a)*((jv j a:ℂ)*α m*β n)=
   (jv j a:ℂ)*(α m*β n*cWt ((m*n+h)/a)) by intro j;ring]
  rw[<-vj,u2,zf]
. simp[l]}
rw[q6 rfl fun m hm=>q6 rfl fun n hn=>vw m hm n hn]
have ja:∀ m∈q8 M (2*M),(∑ n∈q8 N (2*N),∑ j∈q9 (-1:ℤ) (K:ℤ),∑ a∈jx x h k J,if a ∣ m*n+h then cWt ((m*n+h)/a)*((jv j a:ℂ)*α m*β n) else 0)=∑ j∈q9 (-1:ℤ) (K:ℤ),∑ a∈jx x h k J,∑ n∈q8 N (2*N),if a ∣ m*n+h then cWt ((m*n+h)/a)*((jv j a:ℂ)*α m*β n) else 0:=by
  intro m _;rw[qo];exact q6 rfl fun _ _=>qo
rw[q6 rfl ja,qo];refine q6 rfl fun j _=>?_;rw[qo]}
rw[hw];refine q6 rfl fun j _=>?_;dsimp[q8c];simp_rw[qd]
have jb:(∑ q∈q9 1 (Qmax j),∑ a∈jx x h k J,∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),cWt q*(if m*n+h=a*q then (jv j a:ℂ)*α m*β n else 0))=∑ a∈jx x h k J,∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ q∈q9 1 (Qmax j),if m*n+h=a*q then cWt q*((jv j a:ℂ)*α m*β n) else 0:=by
  rw[qo];refine q6 rfl fun a _=>?_;rw[qo];refine q6 rfl fun m _=>?_;rw[qo];refine q6 rfl fun n _=>q6 rfl fun q _=>by split_ifs <;> ring
rw[jb];refine q6 rfl fun a ha=>q6 rfl fun m hm=>q6 rfl fun n hn=>?_
have o:=q1v (by omega:1<=x)
  (Finset.sort_nodup (q0i J k) (·<=·)) a ha
have up:=qr.mp hm;have uv:=qr.mp hn
by_cases hd:jv j a=0
. simp[hd]
. have ug:=q0v hd
  by_cases l:a ∣ m*n+h
  {
rw[v8 l]
let q0:ℕ:=(m*n+h)/a;have h5:m*n+h=a*q0:=(vd l).symm;have jt:1<=q0:=dy (g6 (by nlinarith) l) o.1
have va:q0<=Qmax j:=by{
dsimp[Qmax]
have h1:(q0:ℝ)<=((4*M*N+h:ℕ):ℝ)/(2:ℝ)^j:=by{
rw[wd (by positivity:(0:ℝ)<(2:ℝ)^j)]
have hf:a*q0<=4*M*N+h:=by rw[<-h5];nlinarith [up.2,uv.2]
calc
 (q0:ℝ)*(2:ℝ)^j<=(q0:ℝ)*(a:ℝ):=q5 ug.2.1.le (qf q0)
 _ = ((a*q0:ℕ):ℝ):=by rw[zj];ring
 _ <=((4*M*N+h:ℕ):ℝ):=by exact_mod_cast hf}
exact (Nat.le_floor h1).trans (Nat.le_succ _)}
symm;rw[yo q0]
. rw[v8 h5]
. intro q _ ab;rw[qu];intro u1;exact ab (yc o.1 (u1.symm.trans h5))
. intro hNot;exact False.elim (hNot (qk.mpr ⟨jt,va⟩))}
  . rw[qu l];symm;refine qx fun q _=>?_;rw[qu];intro u1;exact l ⟨q,u1⟩}
rw[z,vn,sc,af,xo,one_pow,zf,qd];refine (zh _ _).trans (qc fun j _=>?_)
have bb:‖∑ q∈q9 1 (Qmax j),cWt q*q8c x h k J M N α β j q‖^2<=((Qmax j:ℝ))*∑ q∈q9 1 (Qmax j),‖q8c x h k J M N α β j q‖^2:=by{
have h1:‖∑ q∈q9 1 (Qmax j),cWt q*q8c x h k J M N α β j q‖<=∑ q∈q9 1 (Qmax j),1*‖q8c x h k J M N α β j q‖:=by
  refine (zh _ _).trans (qc fun q _=>?_);rw[vn,zf];exact dx (v7 _) (ji q)
have h2:=d9 (q9 1 (Qmax j)) (fun _=>(1:ℝ))
  (fun q=>‖q8c x h k J M N α β j q‖)
have b0:((q9 1 (Qmax j)).card:ℝ)=(Qmax j:ℝ):=(by simp);have w2:(∑ _q∈q9 1 (Qmax j),(1:ℝ)^2)=(Qmax j:ℝ):=(by simp);rw[w2] at h2;exact (qp (v7 _) h1 2).trans h2}
have wv:(q27 x h k J)^2*q68 x h k J M N α β j=∑ q∈q9 1 (Qmax j),‖q8c x h k J M N α β j q‖^2:=by
 dsimp[q68,Qmax];rw[<-w8,<-k8,<-vh h6,add_neg_cancel,cj,zf]
have hg:‖∑ q∈q9 1 (Qmax j),cWt q*q8c x h k J M N α β j q‖^2<=(q27 x h k J*vq ((Qmax j:ℝ)*q68 x h k J M N α β j))^2:=by
 have w1:0<=q68 x h k J M N α β j:=qs (vg h6.le _) (qw fun _ _=>z4 _);rw[b6,l6 (qs (qf _) w1)]
 calc
   _ <=(Qmax j:ℝ)*∑ q∈q9 1 (Qmax j),‖q8c x h k J M N α β j q‖^2:=bb
   _ = (q27 x h k J)^2*((Qmax j:ℝ)*q68 x h k J M N α β j):=by rw[<-wv];ring
exact (sq_le_sq₀ (v7 _) (qs h6.le (c6 _))).mp hg}
 have wt:=norm_le_norm_sub_add (q5t x h k J M N α β) Rsum;linarith only [wt,hv,h3]
set_option maxHeartbeats 800000 in
theorem qno {x M N:ℕ} (hx:16<=x) (hM:1<=M) (hN:1<=N)
  {α β:ℕ->ℂ} {W:ℕ->ℕ->ℂ} {Cα Cβ T Bbox:ℝ}
  (hCα:0<=Cα) (_hCβ:0<=Cβ) (hT:1<=T) (_hBbox:0<=Bbox)
  (hαNorm:∀ m∈q8 M (2*M),‖α m‖<=Cα)
  (hβNorm:∀ n∈q8 N (2*N),‖β n‖<=Cβ)
  (hWNorm:∀ m∈q8 M (2*M),∀ n∈q8 N (2*N),‖W m n‖<=1)
  (hBox:∀ t∈wg (-T) T,
    let s:ℂ:=((1/q3 (x:ℝ):ℝ):ℂ)+(t:ℂ)*I
    ‖∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),(α m*(m:ℂ)^(-s))*(β n*(n:ℂ)^(-s))*W m n‖<=Bbox) :
  ‖∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),if x< m*n/\m*n<=2*x then α m*β n*W m n else 0‖<=6*(1+q3 (T*q3 (x:ℝ)))*Bbox+72*(M:ℝ)*(N:ℝ)*Cα*Cβ*(x:ℝ)/T:=by
 have hxPos:(0:ℝ)<(x:ℝ):=by exact_mod_cast (by omega:0< x)
 have hL1:1< q3 (x:ℝ):=by
  have he1:qb 1<3:=by linarith [bn]
  rw[<-cm 1];exact lq (z1 1) (by linarith [show (16:ℝ)<=(x:ℝ) by exact_mod_cast hx])
 have hLpos:0< q3 (x:ℝ):=zero_lt_one.trans hL1;let σ:ℝ:=1/q3 (x:ℝ);have hσPos:0< σ:=px.mpr hLpos;have hσLe1:σ<=1:=by dsimp[σ];rw[gm hLpos];exact hL1.le
 let Kdiff (s:ℂ):ℂ:=GoldbachSmoothing.kernel (2*(x:ℝ)) (1/2) s-GoldbachSmoothing.kernel (x:ℝ) (1/2) s
 let Fbox (t:ℝ):ℂ:=
  let s:ℂ:=(σ:ℂ)+(t:ℂ)*I
  ∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),(α m*(m:ℂ)^(-s))*(β n*(n:ℂ)^(-s))*W m n
 have hIndEq:∀ m∈q8 M (2*M),∀ n∈q8 N (2*N),(if x< m*n/\m*n<=2*x then (1:ℂ) else 0)=(1/(2*v4)) • ∫ t:ℝ,Kdiff ((σ:ℂ)+(t:ℂ)*I)*(((m*n:ℕ):ℝ):ℂ)^(-((σ:ℂ)+(t:ℂ)*I)):=by{
intro m hm n hn;have hmPos:0< m:=by have:=(qr.mp hm).1;omega
have hnPos:0< n:=by have:=(qr.mp hn).1;omega
have hmnPos:(0:ℝ)<((m*n:ℕ):ℝ):=by exact_mod_cast yf hmPos hnPos
have hCut2x:GoldbachSmoothing.cutoff (2*(x:ℝ)) (1/2) ((m*n:ℕ):ℝ)=if m*n<=2*x then (1:ℂ) else 0:=by{
by_cases hle:m*n<=2*x
. rw[v8 hle];exact GoldbachSmoothing.cutoff_eq_one (by norm_num) (by exact_mod_cast hle)
. rw[qu hle]
  have hge:2*x+1<=m*n:=by omega
  exact GoldbachSmoothing.cutoff_eq_zero (by norm_num) (by
   have : (2*(x:ℝ)+1:ℝ)<=((m*n:ℕ):ℝ):=by exact_mod_cast hge
   linarith)}
have hCutx:GoldbachSmoothing.cutoff (x:ℝ) (1/2) ((m*n:ℕ):ℝ)=if m*n<=x then (1:ℂ) else 0:=by{
by_cases hle:m*n<=x
. rw[v8 hle];exact GoldbachSmoothing.cutoff_eq_one (by norm_num) (by exact_mod_cast hle)
. rw[qu hle]
  have hge:x+1<=m*n:=by omega
  exact GoldbachSmoothing.cutoff_eq_zero (by norm_num) (by
   have : ((x:ℝ)+1:ℝ)<=((m*n:ℕ):ℝ):=by exact_mod_cast hge
   linarith)}
have hDiffCut:(if x< m*n/\m*n<=2*x then (1:ℂ) else 0)=GoldbachSmoothing.cutoff (2*(x:ℝ)) (1/2) ((m*n:ℕ):ℝ) - GoldbachSmoothing.cutoff (x:ℝ) (1/2) ((m*n:ℕ):ℝ):=by{
rw[hCut2x,hCutx]
by_cases h1:m*n<=x
. by_cases h2:m*n<=2*x
  . rw[qu (by omega),v8 h2,v8 h1,ks]
  . omega
. by_cases h2:m*n<=2*x
  . rw[v8 ⟨by omega,h2⟩,v8 h2,qu h1,sub_zero]
  . rw[qu (by omega),qu h2,qu h1,ks]}
rw[hDiffCut,
  ← GoldbachSmoothing.mellinInv_kernel_eq (by positivity) (by norm_num) hσPos hmnPos,
  ← GoldbachSmoothing.mellinInv_kernel_eq hxPos (by norm_num) hσPos hmnPos]
have hInt2:=(GoldbachSmoothing.kernel_verticalIntegrable (x:=2*(x:ℝ)) (h:=1/2)
  (by positivity) (by norm_num) hσPos)
have hInt1:=(GoldbachSmoothing.kernel_verticalIntegrable (x:=(x:ℝ)) (h:=1/2)
  hxPos (by norm_num) hσPos)
have hIntMul (X:ℝ) (hX:0< X) :wl (fun t:ℝ=>GoldbachSmoothing.kernel X (1/2) ((σ:ℂ)+(t:ℂ)*I)*(((m*n:ℕ):ℝ):ℂ)^(-((σ:ℂ)+(t:ℂ)*I))):=by{
have hV:=GoldbachSmoothing.kernel_verticalIntegrable hX (by norm_num:(0:ℝ)<1/2) hσPos
refine (hV.norm.const_mul (((m*n:ℕ):ℝ)^(-σ))).mono' ?_ (qn fun t=>?_)
. refine hV.aestronglyMeasurable.mul ?_
  have hCont:Continuous (fun t:ℝ=>(((m*n:ℕ):ℝ):ℂ)^(-((σ:ℂ)+(t:ℂ)*I))):=by
   simp_rw[zs (cc.mpr hmnPos.ne')];exact bu.comp (continuous_const.mul (continuous_const.add (Complex.continuous_ofReal.mul continuous_const)).neg)
  exact hCont.aestronglyMeasurable
. rw[vn,c7 hmnPos];simp only[Complex.neg_re,Complex.add_re,fv,Complex.mul_re,Complex.I_re,zk,um,Complex.I_im,wh,ks,dk];rw[wy]}
have hMellinEq (X:ℝ) (hX:0< X) :mellinInv σ (GoldbachSmoothing.kernel X (1/2)) ((m*n:ℕ):ℝ)=(1/(2*v4)) • ∫ t:ℝ,GoldbachSmoothing.kernel X (1/2) ((σ:ℂ)+(t:ℂ)*I)*(((m*n:ℕ):ℝ):ℂ)^(-((σ:ℂ)+(t:ℂ)*I)):=by
  unfold mellinInv;rw[de];refine qt ((2*v4)⁻¹ • ·) ?_;refine zq (qn fun t=>?_);simp only[kq,wy]
rw[hMellinEq (2*(x:ℝ)) (by positivity),hMellinEq (x:ℝ) hxPos,<-smul_sub,
  ← integral_sub (hIntMul (2*(x:ℝ)) (by positivity)) (hIntMul (x:ℝ) hxPos)]
exact qt ((1/(2*v4)) • ·)
  (zq (qn fun t=>by dsimp[Kdiff];ring))}
 have hIntegrandInt:∀ m∈q8 M (2*M),∀ n∈q8 N (2*N),wl (fun t:ℝ=>Kdiff ((σ:ℂ)+(t:ℂ)*I)*((α m*(m:ℂ)^(-((σ:ℂ)+(t:ℂ)*I)))*(β n*(n:ℂ)^(-((σ:ℂ)+(t:ℂ)*I)))*W m n)):=by{
intro m hm n hn;have hmPos:(0:ℝ)<(m:ℝ):=by exact_mod_cast (by have:=(qr.mp hm).1;omega:0< m)
have hnPos:(0:ℝ)<(n:ℝ):=by exact_mod_cast (by have:=(qr.mp hn).1;omega:0< n)
have hV2:=GoldbachSmoothing.kernel_verticalIntegrable (x:=2*(x:ℝ)) (h:=1/2)
  (by positivity) (by norm_num) hσPos
have hV1:=GoldbachSmoothing.kernel_verticalIntegrable (x:=(x:ℝ)) (h:=1/2)
  hxPos (by norm_num) hσPos
have hVK:wl (fun t:ℝ=>Kdiff ((σ:ℂ)+(t:ℂ)*I)):=hV2.sub hV1;refine (hVK.norm.const_mul (‖α m‖*‖β n‖*‖W m n‖)).mono' ?_ (qn fun t=>?_)
. refine hVK.aestronglyMeasurable.mul ?_
  have hCont (a:ℕ) (ha:(0:ℝ)<(a:ℝ)) :Continuous (fun t:ℝ=>(a:ℂ)^(-((σ:ℂ)+(t:ℂ)*I))):=by{
simp_rw[zs (by exact_mod_cast ha.ne':(a:ℂ)≠0)]
exact bu.comp (continuous_const.mul (continuous_const.add (Complex.continuous_ofReal.mul continuous_const)).neg)}
  exact (((continuous_const.mul (hCont m hmPos)).mul (continuous_const.mul (hCont n hnPos))).mul continuous_const).aestronglyMeasurable
. rw[vn,vn,vn,vn,vn]
  have hmp:‖(m:ℂ)^(-((σ:ℂ)+(t:ℂ)*I))‖<=1:=by{
rw[show (m:ℂ)=((m:ℝ):ℂ) by simp,c7 hmPos]
simp only[Complex.neg_re,Complex.add_re,fv,Complex.mul_re,Complex.I_re,zk,um,Complex.I_im,wh,ks,dk];exact gf (by exact_mod_cast (by have:=(qr.mp hm).1;omega:1<=m)) (by linarith)}
  have hnp:‖(n:ℂ)^(-((σ:ℂ)+(t:ℂ)*I))‖<=1:=by{
rw[show (n:ℂ)=((n:ℝ):ℂ) by simp,c7 hnPos]
simp only[Complex.neg_re,Complex.add_re,fv,Complex.mul_re,Complex.I_re,zk,um,Complex.I_im,wh,ks,dk];exact gf (by exact_mod_cast (by have:=(qr.mp hn).1;omega:1<=n)) (by linarith)}
  calc
    ‖Kdiff ((σ:ℂ)+(t:ℂ)*I)‖*((‖α m‖*‖(m:ℂ)^(-((σ:ℂ)+(t:ℂ)*I))‖)*(‖β n‖*‖(n:ℂ)^(-((σ:ℂ)+(t:ℂ)*I))‖)*‖W m n‖)
     <= ‖Kdiff ((σ:ℂ)+(t:ℂ)*I)‖*((‖α m‖*1)*(‖β n‖*1)*‖W m n‖):=by{
refine q5 (q7 (ql (q5 hmp (v7 _))
  (q5 hnp (v7 _)) (by positivity) (by positivity))
 (v7 _)) (v7 _)}
    _ = ‖α m‖*‖β n‖*‖W m n‖*‖Kdiff ((σ:ℂ)+(t:ℂ)*I)‖:=by ring}
 have hIntFinset:∀ (s:Finset ℕ) (f:ℕ->ℝ->ℂ),(∀ i∈s,wl (f i))->wl (fun t:ℝ=>∑ i∈s,f i t):=by{
intro s f hf
induction s using z5 with
| empty=>simp
| insert a s ha ih=>
  simp_rw[yv ha]
  exact (hf a (vo a s)).add
    (ih fun i hi=>hf i (qv hi))}
 have hMainEq:(∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),if x< m*n/\m*n<=2*x then α m*β n*W m n else 0)=(1/(2*v4)) • ∫ t:ℝ,Kdiff ((σ:ℂ)+(t:ℂ)*I)*Fbox t:=by{
have hTerm:∀ m∈q8 M (2*M),∀ n∈q8 N (2*N),(if x< m*n/\m*n<=2*x then α m*β n*W m n else 0)=(1/(2*v4)) • ∫ t:ℝ,Kdiff ((σ:ℂ)+(t:ℂ)*I)*((α m*(m:ℂ)^(-((σ:ℂ)+(t:ℂ)*I)))*(β n*(n:ℂ)^(-((σ:ℂ)+(t:ℂ)*I)))*W m n):=by{
intro m hm n hn
have hMulInd:(if x< m*n/\m*n<=2*x then α m*β n*W m n else 0)=(α m*β n*W m n)*(if x< m*n/\m*n<=2*x then (1:ℂ) else 0):=by
  split_ifs <;> ring
rw[hMulInd,hIndEq m hm n hn,mul_smul_comm,<-wf];refine qt ((1/(2*v4)) • ·) ?_;refine zq (qn fun t=>?_);have hmPos:(0:ℝ)<(m:ℝ):=by exact_mod_cast (by have:=(qr.mp hm).1;omega:0< m)
have hnPos:(0:ℝ)<(n:ℝ):=by exact_mod_cast (by have:=(qr.mp hn).1;omega:0< n)
have hPowMul:(((m*n:ℕ):ℝ):ℂ)^(-((σ:ℂ)+(t:ℂ)*I))=(m:ℂ)^(-((σ:ℂ)+(t:ℂ)*I))*(n:ℂ)^(-((σ:ℂ)+(t:ℂ)*I)):=by
  rw[zj,dz,n5 hmPos.le hnPos.le];simp only[yt]
dsimp only;rw[hPowMul];ring}
rw[q6 rfl fun m hm=>q6 rfl fun n hn=>hTerm m hm n hn];simp_rw[<-Finset.smul_sum];refine qt ((1/(2*v4)) • ·) ?_
have hIntSum:∀ (s:Finset ℕ) (f:ℕ->ℝ->ℂ),(∀ i∈s,wl (f i))->(∫ t:ℝ,∑ i∈s,f i t)=∑ i∈s,∫ t:ℝ,f i t:=by{
intro s f hf
induction s using z5 with
| empty=>simp
| insert a s ha ih=>
  have hfa:wl (f a):=hf a (vo a s);have hfs:wl (fun t=>∑ i∈s,f i t):=hIntFinset s f fun i hi=>hf i (qv hi);simp_rw[yv ha];rw[f8 hfa hfs,ih (fun i hi=>hf i (qv hi))]}
have hInnerInt:∀ m∈q8 M (2*M),(∑ n∈q8 N (2*N),∫ t:ℝ,Kdiff ((σ:ℂ)+(t:ℂ)*I)*((α m*(m:ℂ)^(-((σ:ℂ)+(t:ℂ)*I)))*(β n*(n:ℂ)^(-((σ:ℂ)+(t:ℂ)*I)))*W m n))=∫ t:ℝ,∑ n∈q8 N (2*N),Kdiff ((σ:ℂ)+(t:ℂ)*I)*((α m*(m:ℂ)^(-((σ:ℂ)+(t:ℂ)*I)))*(β n*(n:ℂ)^(-((σ:ℂ)+(t:ℂ)*I)))*W m n):=fun m hm=>(hIntSum _ _ fun n hn=>hIntegrandInt m hm n hn).symm;rw[q6 rfl hInnerInt,← hIntSum _ _ fun m hm=>hIntFinset _ _ fun n hn=>hIntegrandInt m hm n hn];refine zq (qn fun t=>?_);dsimp[Fbox];rw[qd];refine q6 rfl fun m _=>(qd _ _ _).symm}
 have hFullInt:wl (fun t:ℝ=>Kdiff ((σ:ℂ)+(t:ℂ)*I)*Fbox t):=by{
have hSum:(fun t:ℝ=>Kdiff ((σ:ℂ)+(t:ℂ)*I)*Fbox t)=fun t:ℝ=>∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),Kdiff ((σ:ℂ)+(t:ℂ)*I)*((α m*(m:ℂ)^(-((σ:ℂ)+(t:ℂ)*I)))*(β n*(n:ℂ)^(-((σ:ℂ)+(t:ℂ)*I)))*W m n):=by
  funext t;dsimp[Fbox];rw[qd]
  exact q6 rfl fun m _=>qd _ _ _
rw[hSum];exact hIntFinset _ _ fun m hm=>hIntFinset _ _ fun n hn=>hIntegrandInt m hm n hn}
 have hXpow9:∀ X:ℝ,0< X->X<=2*(x:ℝ)->(X+1/2)^σ<=9:=by{
intro X hX hXle;have h1:X+1/2<=3*(x:ℝ):=by linarith [show (16:ℝ)<=(x:ℝ) by exact_mod_cast hx]
have h3:(3:ℝ)^σ<=3:=by{
calc
  (3:ℝ)^σ<=(3:ℝ)^(1:ℝ):=qg (by norm_num) hσLe1
  _ = 3:=za 3}
have hxSig:(x:ℝ)^σ=qb 1:=by rw[gv hxPos];dsimp[σ];rw[mul_one_div_cancel hLpos.ne']
have he3:qb 1<=3:=by linarith [bn]
calc
  (X+1/2)^σ<=(3*(x:ℝ))^σ:=z2 (by positivity) h1 hσPos.le
  _ = (3:ℝ)^σ*(x:ℝ)^σ:=Real.mul_rpow (by norm_num) hxPos.le
  _ <=3*3:=ql h3 (hxSig ▸ he3) (by positivity) (by norm_num)
  _ = 9:=by norm_num}
 have hKbody:∀ t:ℝ,‖Kdiff ((σ:ℂ)+(t:ℂ)*I)‖<=18/max σ |t|:=by{
intro t;let z:ℂ:=(σ:ℂ)+(t:ℂ)*I;have hzRe:z.re=σ:=by simp[z]
have hzIm:z.im=t:=by simp[z]
have hzGe:max σ |t|<=‖z‖:=ty (hzRe ▸ uh z) (hzIm ▸ nu z);have hzPos:0< max σ |t|:=y6 hσPos (vk _ _)
have h1:=GoldbachSmoothing.norm_kernel_le (x:=2*(x:ℝ)) (h:=1/2)
  (by positivity) (by norm_num) (s:=z) (by rw[hzRe];exact hσPos)
have h2:=GoldbachSmoothing.norm_kernel_le (x:=(x:ℝ)) (h:=1/2)
  hxPos (by norm_num) (s:=z) (by rw[hzRe];exact hσPos)
rw[hzRe] at h1 h2
have h1':‖GoldbachSmoothing.kernel (2*(x:ℝ)) (1/2) z‖<=9/max σ |t|:=
  h1.trans (div_le_div₀ (by norm_num) (hXpow9 _ (by positivity) zo) hzPos hzGe)
have h2':‖GoldbachSmoothing.kernel (x:ℝ) (1/2) z‖<=9/max σ |t|:=
  h2.trans (div_le_div₀ (by norm_num) (hXpow9 _ hxPos (by linarith)) hzPos hzGe)
calc
  ‖Kdiff z‖<=‖GoldbachSmoothing.kernel (2*(x:ℝ)) (1/2) z‖+‖GoldbachSmoothing.kernel (x:ℝ) (1/2) z‖:=nf _ _
  _ <=9/max σ |t|+9/max σ |t|:=zb h1' h2'
  _ = 18/max σ |t|:=by ring}
 have hKtail:∀ t:ℝ,t≠0->‖Kdiff ((σ:ℂ)+(t:ℂ)*I)‖<=216*(x:ℝ)/t^2:=by{
intro t ht;let z:ℂ:=(σ:ℂ)+(t:ℂ)*I;have hzRe:z.re=σ:=by simp[z]
have hzIm:z.im=t:=by simp[z]
have hz1Im:(z+1).im=t:=by simp[z]
have hzGe:|t|<=‖z‖:=hzIm ▸ nu z;have hz1Ge:|t|<=‖z+1‖:=hz1Im ▸ nu (z+1)
have hDenGe:(1/2:ℝ)*t^2<=(1/2:ℝ)*‖z‖*‖z+1‖:=by
  have hsq:t^2=|t| * |t|:=(by rw[<-sq,sq_abs]);rw[hsq,w8];exact q5 (ql hzGe hz1Ge (z9 t) (v7 z)) (by norm_num)
have hEach (X:ℝ) (hX:0< X) (hXle:X<=2*(x:ℝ)) :‖GoldbachSmoothing.kernel X (1/2) z‖<=108*(x:ℝ)/t^2:=by{
have hRaw:=GoldbachSmoothing.norm_kernel_le_tail hX (by norm_num:(0:ℝ)<1/2) (s:=z)
rw[hzRe] at hRaw
have hNum:(X+1/2)^(σ+1)+X^(σ+1)<=54*(x:ℝ):=by{
have h1:(X+1/2)^(σ+1)<=27*(x:ℝ):=by
 rw[vh (by positivity),za]
 have hA:(X+1/2)^σ<=9:=hXpow9 X hX hXle;have hB:X+1/2<=3*(x:ℝ):=by linarith [show (16:ℝ)<=(x:ℝ) by exact_mod_cast hx]
 exact (ql hA hB (by positivity) (by norm_num)).trans_eq (by ring)
have h2:X^(σ+1)<=(X+1/2)^(σ+1):=
 z2 hX.le (by linarith) (by positivity)
linarith}
calc
  ‖GoldbachSmoothing.kernel X (1/2) z‖
   <= ((X+1/2)^(σ+1)+X^(σ+1))/((1/2:ℝ)*‖z‖*‖z+1‖):=hRaw
  _ <=(54*(x:ℝ))/((1/2:ℝ)*t^2):=
    div_le_div₀ (by positivity) hNum (by positivity) hDenGe
  _ = 108*(x:ℝ)/t^2:=by ring}
calc
  ‖Kdiff z‖<=‖GoldbachSmoothing.kernel (2*(x:ℝ)) (1/2) z‖+‖GoldbachSmoothing.kernel (x:ℝ) (1/2) z‖:=nf _ _
  _ <=108*(x:ℝ)/t^2+108*(x:ℝ)/t^2:=
     (zb (hEach _ (by positivity) zo) (hEach _ hxPos (by linarith)))
  _ = 216*(x:ℝ)/t^2:=by ring}
 have hFboxTriv:∀ t:ℝ,‖Fbox t‖<=(M:ℝ)*(N:ℝ)*Cα*Cβ:=by{
intro t;dsimp[Fbox];have hCardM:((q8 M (2*M)).card:ℝ)=(M:ℝ):=by rw[t8];exact_mod_cast (by omega:2*M-M=M)
have hCardN:((q8 N (2*N)).card:ℝ)=(N:ℝ):=by rw[t8];exact_mod_cast (by omega:2*N-N=N)
calc
  ‖∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),_‖
    <= ∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),Cα*Cβ:=by{
refine (zh _ _).trans (qc fun m hm=>(zh _ _).trans (qc fun n hn=>?_));have hmPos:(0:ℝ)<(m:ℝ):=by exact_mod_cast (by have:=(qr.mp hm).1;omega:0< m)
have hnPos:(0:ℝ)<(n:ℝ):=by exact_mod_cast (by have:=(qr.mp hn).1;omega:0< n)
rw[vn,vn,vn,vn]
have hmp:‖(m:ℂ)^(-((σ:ℂ)+(t:ℂ)*I))‖<=1:=by
 rw[show (m:ℂ)=((m:ℝ):ℂ) by simp,c7 hmPos]
 simp only[Complex.neg_re,Complex.add_re,fv,Complex.mul_re,Complex.I_re,zk,um,Complex.I_im,wh,ks,dk];exact gf (by exact_mod_cast (by have:=(qr.mp hm).1;omega:1<=m)) (by linarith)
have hnp:‖(n:ℂ)^(-((σ:ℂ)+(t:ℂ)*I))‖<=1:=by
 rw[show (n:ℂ)=((n:ℝ):ℂ) by simp,c7 hnPos]
 simp only[Complex.neg_re,Complex.add_re,fv,Complex.mul_re,Complex.I_re,zk,um,Complex.I_im,wh,ks,dk];exact gf (by exact_mod_cast (by have:=(qr.mp hn).1;omega:1<=n)) (by linarith)
have h1:‖α m‖*‖(m:ℂ)^(-((σ:ℂ)+(t:ℂ)*I))‖<=Cα:=(cg (v7 _) hmp).trans (hαNorm m hm);have h2:‖β n‖*‖(n:ℂ)^(-((σ:ℂ)+(t:ℂ)*I))‖<=Cβ:=(cg (v7 _) hnp).trans (hβNorm n hn);exact (cg (by positivity) (hWNorm m hm n hn)).trans (ql h1 h2 (by positivity) hCα)}
  _ = (M:ℝ)*(N:ℝ)*Cα*Cβ:=by simp only[qz,w4,hCardM,hCardN];ring}
 have hBodyInt:‖∫ t in wg (-T) T,Kdiff ((σ:ℂ)+(t:ℂ)*I)*Fbox t‖<=36*(1+q3 (T*q3 (x:ℝ)))*Bbox:=by{
have hContAbs:Continuous (fun t:ℝ=>18/max σ |t|):=continuous_const.div (continuous_const.max continuous_abs) fun t=>(y6 hσPos (vk _ _)).ne';have hContId:Continuous (fun t:ℝ=>18/max σ t):=continuous_const.div (continuous_const.max continuous_id) fun t=>(y6 hσPos (vk _ _)).ne';have hDomCont:ContinuousOn (fun t:ℝ=>(18/max σ |t|)*Bbox) (wg (-T) T):=hContAbs.continuousOn.mul continuousOn_const;have hDomInt:IntegrableOn (fun t:ℝ=>(18/max σ |t|)*Bbox) (wg (-T) T):=hDomCont.integrableOn_compact isCompact_Icc
have hLeDom:‖∫ t in wg (-T) T,Kdiff ((σ:ℂ)+(t:ℂ)*I)*Fbox t‖<=∫ t in wg (-T) T,(18/max σ |t|)*Bbox:=by
  refine (gx _).trans ?_;refine bm hFullInt.norm.integrableOn hDomInt measurableSet_Icc fun t ht=>?_;rw[vn];exact ql (hKbody t) (hBox t ht) (v7 _) (by positivity)
have hEval:(∫ t in wg (-T) T,(18/max σ |t|))=36*(1+q3 (T*q3 (x:ℝ))):=by{
have hIoc:(∫ t in wg (-T) T,(18/max σ |t|))=∫ t in (-T)..T,(18/max σ |t|):=by
  rw[e9,<-intervalIntegral.integral_of_le (by linarith)]
rw[hIoc]
have hEven:(∫ t in (-T)..T,(18/max σ |t|))=2*∫ t in (0:ℝ)..T,(18/max σ t):=by{
have hSplit:(∫ t in (-T)..T,(18/max σ |t|))=(∫ t in (-T)..(0:ℝ),(18/max σ |t|))+(∫ t in (0:ℝ)..T,(18/max σ |t|)):=(kw (hContAbs.intervalIntegrable (-T) 0) (hContAbs.intervalIntegrable 0 T)).symm;rw[hSplit]
have hNeg:(∫ t in (-T)..(0:ℝ),(18/max σ |t|))=∫ t in (0:ℝ)..T,(18/max σ |t|):=by
 have h1:=intervalIntegral.integral_comp_neg (a:=(0:ℝ)) (b:=T) (f:=fun t=>18/max σ |t|);simpa only [neg_zero,mi] using h1.symm
have hPosEq:(∫ t in (0:ℝ)..T,(18/max σ |t|))=∫ t in (0:ℝ)..T,(18/max σ t):=bd fun t ht=>by
  rw[Set.uIcc_of_le (by linarith:(0:ℝ)<=T)] at ht
  rw[vz ht.1]
rw[hNeg,hPosEq];ring}
rw[hEven];have hσLeT:σ<=T:=hσLe1.trans hT;have hSplitPos:(∫ t in (0:ℝ)..T,(18/max σ t))=(∫ t in (0:ℝ)..σ,(18/max σ t))+(∫ t in σ..T,(18/max σ t)):=(kw (hContId.intervalIntegrable 0 σ) (hContId.intervalIntegrable σ T)).symm;rw[hSplitPos]
have hP1:(∫ t in (0:ℝ)..σ,(18/max σ t))=18:=by{
have hEq:(∫ t in (0:ℝ)..σ,(18/max σ t))=∫ _t in (0:ℝ)..σ,(18/σ):=bd fun t ht=>by
  rw[Set.uIcc_of_le hσPos.le] at ht;rw[ul ht.2]
rw[hEq,intervalIntegral.integral_const,sub_zero,kq];field_simp [hσPos.ne']}
have hP2:(∫ t in σ..T,(18/max σ t))=18*q3 (T*q3 (x:ℝ)):=by{
have hEq:(∫ t in σ..T,(18/max σ t))=∫ t in σ..T,18*t⁻¹:=bd fun t ht=>by
  rw[Set.uIcc_of_le hσLeT] at ht;rw[kl ht.1,z7]
rw[hEq,rf,
 integral_inv_of_pos hσPos (by linarith),
 show T/σ=T*q3 (x:ℝ) by dsimp[σ];rw[de,div_inv_eq_mul]]}
rw[hP1,hP2];ring}
calc
  _ <=∫ t in wg (-T) T,(18/max σ |t|)*Bbox:=hLeDom
  _ = (∫ t in wg (-T) T,(18/max σ |t|))*Bbox:=ck _ _
  _ = 36*(1+q3 (T*q3 (x:ℝ)))*Bbox:=by rw[hEval]}
 have hTailInt:‖∫ t in (wg (-T) T)ᶜ,Kdiff ((σ:ℂ)+(t:ℂ)*I)*Fbox t‖<=432*(M:ℝ)*(N:ℝ)*Cα*Cβ*(x:ℝ)/T:=by{
have hComplEq:(wg (-T) T)ᶜ=Set.Iio (-T)∪be T:=by{
ext t;simp only[an,l7,th,lh,k5];constructor
. intro h
  by_cases h1:t < -T
  . exact Or.inl h1
  . exact Or.inr (by push Not at h h1;exact h h1)
. rintro (h | h) ⟨h1,h2⟩ <;> linarith}
have hDisj:Disjoint (Set.Iio (-T)) (be T):=by rw[mh];intro t h1 h2;simp only[lh,k5] at h1 h2;linarith
have hInvEq:Set.EqOn (fun t:ℝ=>t^(-2:ℝ)) (fun t:ℝ=>(t^2)⁻¹) (be T):=by
  intro t ht;have htPos:0< t:=os (by linarith:(0:ℝ)< T) ht
  dsimp only;rw[z8 htPos.le,k8]
have hInvSqIoi:(∫ t in be T,(t^2)⁻¹)=T⁻¹:=by
  have h1:=integral_Ioi_rpow_of_lt (a:=(-2:ℝ)) (by norm_num) (c:=T) (by linarith)
  rw[<-gp b5 hInvEq,h1];rw[show (-2:ℝ)+1=-1 by norm_num,ke];ring
have hInvSqIntIoi:IntegrableOn (fun t:ℝ=>(t^2)⁻¹) (be T):=by
  have h1:=integrableOn_Ioi_rpow_of_lt (a:=(-2:ℝ)) (c:=T) (by norm_num) (by linarith)
  exact h1.congr_fun hInvEq b5
have hInvSqIio:(∫ t in Set.Iio (-T),(t^2)⁻¹)=T⁻¹:=by
  rw[<-t7,<-integral_comp_neg_Ioi T];simpa only [neg_sq] using hInvSqIoi
have hInvSqIntIio:IntegrableOn (fun t:ℝ=>(t^2)⁻¹) (Set.Iio (-T)):=by
  rw[<-Measure.map_neg_eq_self (volume:Measure ℝ)];have hm:MeasurableEmbedding (fun x:ℝ=>-x):=(Homeomorph.neg ℝ).measurableEmbedding;rw[hm.integrableOn_map_iff];have hPre:(fun x:ℝ=>-x) ⁻¹' Set.Iio (-T)=be T:=(by ext t;simp[k5]);rw[hPre];simpa only [Function.comp_def,neg_sq] using hInvSqIntIoi
let Ctail:ℝ:=216*(M:ℝ)*(N:ℝ)*Cα*Cβ*(x:ℝ)
have hDomInt:IntegrableOn (fun t:ℝ=>Ctail*(t^2)⁻¹) (wg (-T) T)ᶜ:=by
  rw[hComplEq];exact MeasureTheory.IntegrableOn.union (hInvSqIntIio.const_mul Ctail) (hInvSqIntIoi.const_mul Ctail)
have hLeDom:‖∫ t in (wg (-T) T)ᶜ,Kdiff ((σ:ℂ)+(t:ℂ)*I)*Fbox t‖<=∫ t in (wg (-T) T)ᶜ,Ctail*(t^2)⁻¹:=by{
refine (gx _).trans ?_
refine bm hFullInt.norm.integrableOn hDomInt
  measurableSet_Icc.compl fun t ht=>?_
have htNe:t≠0:=by
  intro h0;subst h0;apply ht;exact ⟨by linarith,by linarith⟩
rw[vn]
calc
  ‖Kdiff ((σ:ℂ)+(t:ℂ)*I)‖*‖Fbox t‖
   <= (216*(x:ℝ)/t^2)*((M:ℝ)*(N:ℝ)*Cα*Cβ):=
    ql (hKtail t htNe) (hFboxTriv t) (v7 _) (by positivity)
  _ = Ctail*(t^2)⁻¹:=by dsimp[Ctail];ring}
calc
  _ <=∫ t in (wg (-T) T)ᶜ,Ctail*(t^2)⁻¹:=hLeDom
  _ = (∫ t in Set.Iio (-T),Ctail*(t^2)⁻¹)+(∫ t in be T,Ctail*(t^2)⁻¹):=by rw[hComplEq,MeasureTheory.setIntegral_union hDisj b5 (hInvSqIntIio.const_mul Ctail) (hInvSqIntIoi.const_mul Ctail)]
  _ = Ctail*T⁻¹+Ctail*T⁻¹:=by rw[wf,wf,hInvSqIio,hInvSqIoi]
  _ = 432*(M:ℝ)*(N:ℝ)*Cα*Cβ*(x:ℝ)/T:=by dsimp[Ctail];ring}
 rw[hMainEq,<-us measurableSet_Icc hFullInt,norm_smul,
  vb,wi (by positivity:0<1/(2*v4))]
 have hPi3:(1/(2*v4):ℝ)<=1/6:=by
  rw[one_div_le_one_div (by positivity) (by norm_num)]
  linarith [Real.pi_gt_three]
 calc
  (1/(2*v4))*‖(∫ t in wg (-T) T,Kdiff ((σ:ℂ)+(t:ℂ)*I)*Fbox t)+(∫ t in (wg (-T) T)ᶜ,Kdiff ((σ:ℂ)+(t:ℂ)*I)*Fbox t)‖
    <= (1/6:ℝ)*(36*(1+q3 (T*q3 (x:ℝ)))*Bbox+432*(M:ℝ)*(N:ℝ)*Cα*Cβ*(x:ℝ)/T):=by{
refine ql hPi3 ((k9 _ _).trans (zb hBodyInt hTailInt))
 (v7 _) (by norm_num)}
  _ = 6*(1+q3 (T*q3 (x:ℝ)))*Bbox+
      72*(M:ℝ)*(N:ℝ)*Cα*Cβ*(x:ℝ)/T:=by ring
def qpg (d:ℕ):ℕ:=∑ a∈d.divisors,(d/a).divisors.card
lemma qi5 {u:ℕ} (hu:1<=u) :((u.divisors.card:ℝ))^2<=4*∑ d∈u.divisors.filter (fun d:ℕ=>(d:ℝ)<=(u:ℝ)^(3/4:ℝ)),(qpg d:ℝ):=by{
let Quad:=(u.divisors ×ˢ u.divisors ×ˢ u.divisors ×ˢ u.divisors).filter
 (fun q=>q.1*q.2.1*q.2.2.1*q.2.2.2=u)
have h6:u.divisors.card^2<=Quad.card:=by{
let Φ:ℕ × ℕ->ℕ × ℕ × ℕ × ℕ:=fun p=>
 let g:=bl p.1 p.2
 (g,p.1/g,p.2/g,u/(g*(p.1/g)*(p.2/g)))
have hn:ko Φ ((u.divisors ×ˢ u.divisors:Finset (ℕ × ℕ)):Set (ℕ × ℕ)):=by
 intro p1 h1 p2 h2 hEq;rw[zx,v9,ww,ww] at h1 h2;have uf:bl p1.1 p1.2=bl p2.1 p2.2:=qt Prod.fst hEq;have vw:p1.1/bl p1.1 p1.2=p2.1/bl p2.1 p2.2:=qt (fun x=>x.2.1) hEq;have w0:p1.2/bl p1.1 p1.2=p2.2/bl p2.1 p2.2:=qt (fun x=>x.2.2.1) hEq;have v3:p1.1=p2.1:=(by rw[<-vd (g5 p1.1 p1.2),← vd (g5 p2.1 p2.2),vw,uf]);have va:p1.2=p2.2:=(by rw[<-vd (yp p1.1 p1.2),← vd (yp p2.1 p2.2),w0,uf]);exact yk v3 va
have hf:tt Φ ((u.divisors ×ˢ u.divisors:Finset (ℕ × ℕ)):Set (ℕ × ℕ)) Quad:=by{
intro ⟨d1,d2⟩ hMem;rw[zx,v9,ww,ww] at hMem;rw[zx,q4,v9,v9,v9];let g:=bl d1 d2;have hg:0< g:=df d2 (z6 fun h=>hMem.1.2 (nz.mp (h ▸ hMem.1.1)));have j0:d1/g ∣ u:=(k4 (g5 d1 d2)).trans hMem.1.1;have j1:d2/g ∣ u:=(k4 (yp d1 d2)).trans hMem.2.1;have h8:g ∣ u:=(g5 d1 d2).trans hMem.1.1
have ji:qy (d1/g) (d2/g):=by{
apply ce;intro p hp h1 h2
have ug:g*p ∣ d1:=by
 obtain ⟨k,hk⟩:=h1;refine ⟨k,?_⟩;rw[w8,<-hk,vd (g5 d1 d2)]
have up:g*p ∣ d2:=by
 obtain ⟨k,hk⟩:=h2;refine ⟨k,?_⟩;rw[w8,<-hk,vd (yp d1 d2)]
have wt:g*p ∣ g:=bo ug up;have bb:g*p<=g:=g6 hg wt;have : g*2<=g*p:=ye g hp.two_le;omega}
have h7:g*(d1/g)*(d2/g) ∣ u:=by{
have h1:d1 ∣ u:=hMem.1.1
have h2:d2/g ∣ u/g:=by
 obtain ⟨k,hk⟩:=hMem.2.1;refine ⟨k,?_⟩;apply yc hg;rw[vd h8,<-w8,vd (yp d1 d2),hk]
have h3:d1/g ∣ u/g:=by
 obtain ⟨k,hk⟩:=hMem.1.1;refine ⟨k,?_⟩;apply yc hg;rw[vd h8,<-w8,vd (g5 d1 d2),hk]
have h4:(d1/g)*(d2/g) ∣ u/g:=ji.mul_dvd_of_dvd_of_dvd h3 h2;rw[w8];obtain ⟨k,hk⟩:=h4;refine ⟨k,?_⟩;have h5:=vd h8;rw[hk] at h5;linarith}
have jt:u/(g*(d1/g)*(d2/g)) ∣ u:=k4 h7
refine ⟨⟨ww.mpr ⟨h8,by omega⟩,ww.mpr ⟨j0,by omega⟩,
  ww.mpr ⟨j1,by omega⟩,ww.mpr ⟨jt,by omega⟩⟩,?_⟩
exact vd h7}
calc
 u.divisors.card^2=(u.divisors ×ˢ u.divisors).card:=by rw[fo,sq]
 _ <=Quad.card:=zy Φ hf hn}
let Good3:Finset ℕ:=u.divisors.filter (fun d:ℕ=>(d:ℝ)<=(u:ℝ)^(3/4:ℝ));let Quad4:=Quad.filter (fun q=>(q.1*q.2.1*q.2.2.1:ℝ)<=(u:ℝ)^(3/4:ℝ))
have h9:Quad4.card<=∑ d∈Good3,qpg d:=by{
have k1:Quad4.card=∑ d∈Good3,(Quad4.filter (fun q=>q.1*q.2.1*q.2.2.1=d)).card:=by{
have hEq:Quad4=Good3.biUnion (fun d=>Quad4.filter (fun q=>q.1*q.2.1*q.2.2.1=d)):=by{
ext q;simp only[w6,q4,Good3,Quad4,Quad,ww];constructor
. intro hq;refine ⟨q.1*q.2.1*q.2.2.1,⟨⟨⟨q.2.2.2,hq.1.2.symm⟩,by omega⟩,by simpa only [zj] using hq.2⟩,hq,rfl⟩
. rintro ⟨_,_,hq,_⟩;exact hq}
conv_lhs=>rw[hEq]
rw[sh];intro d1 _ d2 _ w2;dsimp[Function.onFun];rw[wr];intro q h1 h2;exact w2 ((q4.mp h1).2.symm.trans (q4.mp h2).2)}
rw[k1];refine qc fun d hd=>?_
have ho:0< d:=z6 fun h=>by
 have:=(ww.mp (q4.mp hd).1).2;have u3:=(ww.mp (q4.mp hd).1).1;exact this (nz.mp (h ▸ u3))
have hn:ko (fun q:ℕ × ℕ × ℕ × ℕ=>(⟨q.1,q.2.1⟩:Σ _ : ℕ,ℕ))
   (Quad4.filter (fun q=>q.1*q.2.1*q.2.2.1=d)):=by
 intro q1 h1 q2 h2 hEq;have hz:=q4.mp (zx.mp h1);have ja:=q4.mp (zx.mp h2);have vc:=q4.mp (q4.mp hz.1).1;have vs:=q4.mp (q4.mp ja.1).1;have ha:q1.1=q2.1:=qt Sigma.fst hEq;have hb:q1.2.1=q2.2.1:=(by have:=qt Sigma.snd hEq;simpa using this)
 have v:0< q1.1*q1.2.1:=by
   have k0:=hz.2;by_contra h0;have : q1.1*q1.2.1=0:=(by omega);rw[this,zn] at k0;omega
 have hc:q1.2.2.1=q2.2.2.1:=
   yc v (by rw[hz.2,<-ja.2,ha,hb])
 have js:d*q1.2.2.2=d*q2.2.2.2:=by{
calc
 d*q1.2.2.2=q1.1*q1.2.1*q1.2.2.1*q1.2.2.2:=by rw[hz.2]
 _ = u:=vc.2
 _ = q2.1*q2.2.1*q2.2.2.1*q2.2.2.2:=vs.2.symm
 _ = d*q2.2.2.2:=by rw[ja.2]}
 have w1:q1.2.2.2=q2.2.2.2:=yc ho js;exact yk ha (yk hb (yk hc w1))
have hf:tt (fun q:ℕ × ℕ × ℕ × ℕ=>(⟨q.1,q.2.1⟩:Σ _ : ℕ,ℕ))
   (Quad4.filter (fun q=>q.1*q.2.1*q.2.2.1=d))
   (d.divisors.sigma fun a=>(d/a).divisors):=by
 intro q hq;have wv:=q4.mp (zx.mp hq);have hm:=wv.2
 have v:0< q.1:=by{
by_contra h0;have : q.1=0:=by omega
rw[this,zn,zn] at hm;omega}
 have j2:q.1 ∣ d:=⟨q.2.1*q.2.2.1,by rw[<-hm];ring⟩
 have vi:q.2.1 ∣ d/q.1:=⟨q.2.2.1,by
   apply yc v;rw[vd j2,<-hm];ring⟩
 rw[zx,d8,ww,ww];exact ⟨⟨j2,by omega⟩,⟨vi,t9 (dy (g6 ho j2) v)⟩⟩
calc
 (Quad4.filter (fun q=>q.1*q.2.1*q.2.2.1=d)).card
   <= (d.divisors.sigma fun a=>(d/a).divisors).card:=zy _ hf hn
 _ = qpg d:=by rw[Finset.card_sigma];rfl}
have he:Quad.card<=4*Quad4.card:=by{
let ht:ℕ × ℕ × ℕ × ℕ->ℕ × ℕ × ℕ × ℕ:=fun q=>(q.2.1,q.2.2.1,q.2.2.2,q.1);let hv:ℕ × ℕ × ℕ × ℕ->ℕ × ℕ × ℕ × ℕ:=fun q=>(q.2.2.1,q.2.2.2,q.1,q.2.1);let hw:ℕ × ℕ × ℕ × ℕ->ℕ × ℕ × ℕ × ℕ:=fun q=>(q.2.2.2,q.1,q.2.1,q.2.2.1)
have u2:Quad⊆Quad4∪(Quad4.image ht∪(Quad4.image hv∪Quad4.image hw)):=by{
intro q hq;have z:=(q4.mp hq).2;have i:=(q4.mp hq).1;rw[v9,v9,v9] at i
have k2:(u:ℝ)^(1/4:ℝ)<=(q.2.2.2:ℝ)\/(u:ℝ)^(1/4:ℝ)<=(q.1:ℝ)\/(u:ℝ)^(1/4:ℝ)<=(q.2.1:ℝ)\/(u:ℝ)^(1/4:ℝ)<=(q.2.2.1:ℝ):=by{
by_contra hAll;push Not at hAll
have u1:(q.1:ℝ)*(q.2.1:ℝ)*(q.2.2.1:ℝ)*(q.2.2.2:ℝ)<(u:ℝ):=by{
have l:(0:ℝ)<(u:ℝ):=by exact_mod_cast hu
have h4:((u:ℝ)^(1/4:ℝ))*((u:ℝ)^(1/4:ℝ))*((u:ℝ)^(1/4:ℝ))*((u:ℝ)^(1/4:ℝ))=(u:ℝ):=by
 rw[<-vh l,<-vh l,<-vh l];norm_num
have v1:(q.1:ℝ)*(q.2.1:ℝ)<(u:ℝ)^(1/4:ℝ)*(u:ℝ)^(1/4:ℝ):=mul_lt_mul'' hAll.2.1 hAll.2.2.1 (qf _) (qf _);have vu:(q.2.2.1:ℝ)*(q.2.2.2:ℝ)<(u:ℝ)^(1/4:ℝ)*(u:ℝ)^(1/4:ℝ):=mul_lt_mul'' hAll.2.2.2 hAll.1 (qf _) (qf _)
calc
 (q.1:ℝ)*(q.2.1:ℝ)*(q.2.2.1:ℝ)*(q.2.2.2:ℝ)
  = ((q.1:ℝ)*(q.2.1:ℝ))*((q.2.2.1:ℝ)*(q.2.2.2:ℝ)):=by ring
 _ < ((u:ℝ)^(1/4:ℝ)*(u:ℝ)^(1/4:ℝ))*((u:ℝ)^(1/4:ℝ)*(u:ℝ)^(1/4:ℝ)):=
   mul_lt_mul'' v1 vu (by positivity) (by positivity)
 _ = (u:ℝ):=by linarith}
have a0:(q.1:ℝ)*(q.2.1:ℝ)*(q.2.2.1:ℝ)*(q.2.2.2:ℝ)=(u:ℝ):=(by exact_mod_cast z);linarith}
have hTo34 (A B:ℝ) (hA0:0<=A) (hB:(u:ℝ)^(1/4:ℝ)<=B) (hAB:A*B=(u:ℝ)) :A<=(u:ℝ)^(3/4:ℝ):=by
  have l:(0:ℝ)<(u:ℝ):=(by exact_mod_cast hu);have h1:A*(u:ℝ)^(1/4:ℝ)<=(u:ℝ):=(q5 hB hA0).trans hAB.le;have h2:(u:ℝ)=(u:ℝ)^(3/4:ℝ)*(u:ℝ)^(1/4:ℝ):=(by rw[<-vh l];norm_num);exact td (h1.trans_eq h2) (wx l _)
have o:(q.1:ℝ)*(q.2.1:ℝ)*(q.2.2.1:ℝ)*(q.2.2.2:ℝ)=(u:ℝ):=by exact_mod_cast z
rcases k2 with h4 | h1 | h2 | h3
. apply b7;exact q4.mpr ⟨hq,hTo34 _ _ (by positivity) h4 o⟩
. apply g3;apply g3;apply g3
  refine vl.mpr ⟨(q.2.1,q.2.2.1,q.2.2.2,q.1),?_,rfl⟩;refine q4.mpr ⟨q4.mpr ⟨?_,by rw[<-z];ring⟩,?_⟩
  . exact v9.mpr ⟨i.2.1,v9.mpr ⟨i.2.2.1,v9.mpr ⟨i.2.2.2,i.1⟩⟩⟩
  . exact hTo34 _ _ (by positivity) h1 (by rw[<-o];ring)
. apply g3;apply g3;apply b7
  refine vl.mpr ⟨(q.2.2.1,q.2.2.2,q.1,q.2.1),?_,rfl⟩;refine q4.mpr ⟨q4.mpr ⟨?_,by rw[<-z];ring⟩,?_⟩
  . exact v9.mpr ⟨i.2.2.1,v9.mpr ⟨i.2.2.2,v9.mpr ⟨i.1,i.2.1⟩⟩⟩
  . exact hTo34 _ _ (by positivity) h2 (by rw[<-o];ring)
. apply g3;apply b7
  refine vl.mpr ⟨(q.2.2.2,q.1,q.2.1,q.2.2.1),?_,rfl⟩;refine q4.mpr ⟨q4.mpr ⟨?_,by rw[<-z];ring⟩,?_⟩
  . exact v9.mpr ⟨i.2.2.2,v9.mpr ⟨i.1,v9.mpr ⟨i.2.1,i.2.2.1⟩⟩⟩
  . exact hTo34 _ _ (by positivity) h3 (by rw[<-o];ring)}
calc
 Quad.card<=(Quad4∪(Quad4.image ht∪(Quad4.image hv∪Quad4.image hw))).card:=wk u2
 _ <=Quad4.card+((Quad4.image ht).card+((Quad4.image hv).card+(Quad4.image hw).card)):=(br _ _).trans (ua ((br _ _).trans (ua (br _ _) _)) _)
 _ <=Quad4.card+(Quad4.card+(Quad4.card+Quad4.card)):=ua (ss dh (ss dh dh)) _
 _ = 4*Quad4.card:=by omega}
have kd:u.divisors.card^2<=4*∑ d∈Good3,qpg d:=h6.trans (he.trans (ye 4 h9));have jb:((u.divisors.card:ℝ))^2<=4*∑ d∈Good3,(qpg d:ℝ):=by exact_mod_cast kd
exact jb}
lemma qpf {X:ℕ} (hX:1<=X) :(∑ d∈q9 1 X,(qpg d:ℝ)/(d:ℝ))<=(1+q3 (X:ℝ))^3/\(∑ d∈q9 1 X,(qpg d:ℝ))<=(X:ℝ)*(1+q3 (X:ℝ))^2:=by{
let Tri:=((q9 1 X) ×ˢ (q9 1 X) ×ˢ (q9 1 X)).filter (fun t=>t.1*t.2.1*t.2.2<=X)
have z:∀ d∈q9 1 X,(qpg d:ℝ)=((Tri.filter (fun t=>t.1*t.2.1*t.2.2=d)).card:ℝ):=by{
intro d hd;have he:1<=d:=(qk.mp hd).1;have hf:d<=X:=(qk.mp hd).2
have hg:qpg d=(Tri.filter (fun t=>t.1*t.2.1*t.2.2=d)).card:=by{
dsimp[qpg];rw[<-Finset.card_sigma];refine cz (fun x _=>(x.1,x.2,d/(x.1*x.2))) ?_ ?_ ?_
. intro ⟨a,b⟩ hx;rw[d8,ww,ww] at hx;have h5:1<=a:=z6 fun h=>hx.1.2 (nz.mp (h ▸ hx.1.1));have h9:1<=b:=z6 fun h=>hx.2.2 (nz.mp (h ▸ hx.2.1))
  have h0:a*b ∣ d:=by
   obtain ⟨k,hk⟩:=hx.2.1;refine ⟨k,?_⟩;have h1:=vd hx.1.1;rw[hk] at h1;linarith
  have hz:1<=d/(a*b):=dy (g6 he h0) (yf h5 h9);have i:a*b*(d/(a*b))=d:=vd h0;have hn:a<=X:=(g6 he hx.1.1).trans hf;have ho:b<=X:=((g6 he (hx.2.1.trans (k4 hx.1.1)))).trans hf;have hp:d/(a*b)<=X:=(fp d (a*b)).trans hf;exact q4.mpr ⟨q4.mpr ⟨v9.mpr ⟨qk.mpr ⟨h5,hn⟩,v9.mpr ⟨qk.mpr ⟨h9,ho⟩,qk.mpr ⟨hz,hp⟩⟩⟩,i.le.trans hf⟩,i⟩
. intro ⟨a1,b1⟩ _ ⟨a2,b2⟩ _ hEq;have ha:a1=a2:=qt Prod.fst hEq;have hb:b1=b2:=qt (fun x=>x.2.1) hEq;exact Sigma.ext ha (heq_of_eq hb)
. intro ⟨a,b,c⟩ ht
  have hq:=q4.mp ht;have i:=hq.2;have h7:=v9.mp (q4.mp hq.1).1;have h5:1<=a:=(qk.mp h7.1).1;have h9:1<=b:=(qk.mp (v9.mp h7.2).1).1;have hi:a ∣ d:=⟨b*c,by rw[<-i];ring⟩
  have hy:b ∣ d/a:=⟨c,by apply yc h5;rw[vd hi,<-i];ring⟩
  refine ⟨⟨a,b⟩,d8.mpr ⟨ww.mpr ⟨hi,by omega⟩,
   ww.mpr ⟨hy,t9 (dy (g6 he hi) h5)⟩⟩,?_⟩
  refine yk rfl (yk rfl ?_);rw[<-i,fd c (yf h5 h9)]}
exact_mod_cast hg}
have v:Tri=(q9 1 X).biUnion (fun d=>Tri.filter (fun t=>t.1*t.2.1*t.2.2=d)):=by{
ext t;simp only[w6,q4,qk,Tri,v9];constructor
. intro ht;have h1:1<=t.1*t.2.1*t.2.2:=yf (yf ht.1.1.1 ht.1.2.1.1) ht.1.2.2.1;exact ⟨t.1*t.2.1*t.2.2,⟨h1,ht.2⟩,ht,rfl⟩
. rintro ⟨_,_,ht,_⟩;exact ht}
have l:pv (q9 1 X:Set ℕ)
   (fun d=>Tri.filter (fun t=>t.1*t.2.1*t.2.2=d)):=by
  intro d1 _ d2 _ j0;dsimp[Function.onFun];rw[wr];intro t h1 h2;exact j0 ((q4.mp h1).2.symm.trans (q4.mp h2).2)
have h6:=q63 hX;constructor
. have o:(∑ d∈q9 1 X,(qpg d:ℝ)/(d:ℝ))=∑ t∈Tri,(1/((t.1:ℝ)*(t.2.1:ℝ)*(t.2.2:ℝ))):=by
   conv_rhs=>rw[v,k3 l]
   refine q6 rfl fun d hd=>?_;rw[z d hd]
   have hj:∀ t∈Tri.filter (fun t=>t.1*t.2.1*t.2.2=d),(1/((t.1:ℝ)*(t.2.1:ℝ)*(t.2.2:ℝ)))=1/(d:ℝ):=by{
intro t ht;have h:=(q4.mp ht).2;have hR:(t.1:ℝ)*(t.2.1:ℝ)*(t.2.2:ℝ)=(d:ℝ):=(by exact_mod_cast h);rw[hR]}
   rw[q6 rfl hj,qz,w4,pw]
  rw[o]
  calc
   (∑ t∈Tri,(1/((t.1:ℝ)*(t.2.1:ℝ)*(t.2.2:ℝ))))
     <= ∑ t∈(q9 1 X) ×ˢ (q9 1 X) ×ˢ (q9 1 X),(1/((t.1:ℝ)*(t.2.1:ℝ)*(t.2.2:ℝ))):=
      wu (zp _ _) fun _ _ _=>by positivity
   _ = (∑ n∈q9 1 X,(1/(n:ℝ)))^3:=by{
simp_rw[y4];rw[pow_three];simp only[vj,qd]
refine q6 rfl fun a _=>q6 rfl fun b _=>
 q6 rfl fun c _=>by simp only[de,mul_inv];ring}
   _ <=(1+q3 (X:ℝ))^3:=
      qp (qw fun _ _=>by positivity) h6 3
. have o:(∑ d∈q9 1 X,(qpg d:ℝ))=(Tri.card:ℝ):=by
   have h1:(∑ d∈q9 1 X,(qpg d:ℝ))=∑ d∈q9 1 X,((Tri.filter (fun t=>t.1*t.2.1*t.2.2=d)).card:ℝ):=q6 rfl z;rw[h1,<-f9,<-sh l,<-v]
  rw[o]
  have h4:(Tri.card:ℝ)<=∑ a∈q9 1 X,∑ b∈q9 1 X,(X:ℝ)/((a:ℝ)*(b:ℝ)):=by{
have h1:(Tri.card:ℝ)=∑ a∈q9 1 X,∑ b∈q9 1 X,(((q9 1 X).filter (fun c=>a*b*c<=X)).card:ℝ):=by
  dsimp[Tri];rw[cd,f9];simp_rw[y4];refine q6 rfl fun a _=>q6 rfl fun b _=>?_;rw[cd,f9]
rw[h1];refine qc fun a ha=>qc fun b hb=>?_;have h3:0< a*b:=yf (qk.mp ha).1 (qk.mp hb).1
have hm:(q9 1 X).filter (fun c=>a*b*c<=X)⊆q9 1 (X/(a*b)):=by
  intro c hc;rw[q4,qk] at hc;rw[qk];exact ⟨hc.1.1,(rq h3).mpr (by rw[wy];exact hc.2)⟩
have hu:((q9 1 X).filter (fun c=>a*b*c<=X)).card<=X/(a*b):=
  (wk hm).trans (by simp)
have hl:((X/(a*b):ℕ):ℝ)<=(X:ℝ)/((a:ℝ)*(b:ℝ)):=by
  rw[wd (by exact_mod_cast h3)]
  exact_mod_cast (show (X/(a*b))*(a*b)<=X from fq X (a*b))
exact (show (((q9 1 X).filter (fun c=>a*b*c<=X)).card:ℝ)<=((X/(a*b):ℕ):ℝ) by exact_mod_cast hu).trans hl}
  calc
   (Tri.card:ℝ)<=∑ a∈q9 1 X,∑ b∈q9 1 X,(X:ℝ)/((a:ℝ)*(b:ℝ)):=h4
   _ = (X:ℝ)*((∑ n∈q9 1 X,(1/(n:ℝ)))^2):=by{
rw[sq,vj,qd];refine q6 rfl fun a _=>?_;rw[qd,qd];refine q6 rfl fun b _=>by simp only[z7,mul_inv];ring}
   _ <=(X:ℝ)*(1+q3 (X:ℝ))^2:=
      q5 (qp (qw fun _ _=>by positivity) h6 2) (qf X)}
lemma qbp {ℓ h X:ℕ} {Y:ℝ} (hl:1<=ℓ) (_hh:1<=h) (hX:1<=X)
  (hr:0< Y) (ja:Y<=(ℓ:ℝ)) (_v1:qy ℓ h) (Qtop:ℕ) :
  (∑ q∈(q9 1 Qtop).filter (fun q=>h< ℓ*q/\ℓ*q<=4*X+h/\qy (ℓ*q-h) h),(((ℓ*q-h).divisors.card:ℝ))^2)<=4*((4*(X:ℝ)/Y)*(1+q3 ((4*X:ℕ):ℝ))^3+((4*X:ℕ):ℝ)^(3/4:ℝ)*(1+q3 ((4*X:ℕ):ℝ))^2):=by
 let Qset:=(q9 1 Qtop).filter (fun q=>h< ℓ*q/\ℓ*q<=4*X+h/\qy (ℓ*q-h) h);let Dmax:ℕ:=⌊((4*X:ℕ):ℝ)^(3/4:ℝ)⌋₊;have l:1<=Dmax:=Nat.le_floor (y9 (by exact_mod_cast (by omega:1<=4*X)) (by norm_num))
 have z:(Dmax:ℝ)<=((4*X:ℕ):ℝ)^(3/4:ℝ):=zu (by positivity)
 have h4:Dmax<=4*X:=by{
have h1:(Dmax:ℝ)<=((4*X:ℕ):ℝ):=z.trans
  (by calc _ <=((4*X:ℕ):ℝ)^(1:ℝ):=qg (by exact_mod_cast (by omega:1<=4*X)) (by norm_num)
       _ = ((4*X:ℕ):ℝ):=za _)
exact_mod_cast h1}
 have o:(∑ q∈Qset,(((ℓ*q-h).divisors.card:ℝ))^2)<=4*∑ d∈(q9 1 Dmax).filter (fun d=>qy d ℓ),(qpg d:ℝ)*((Qset.filter (fun q=>d ∣ ℓ*q-h)).card:ℝ):=by{
have u2:∀ q∈Qset,(((ℓ*q-h).divisors.card:ℝ))^2<=4*∑ d∈(q9 1 Dmax).filter (fun d=>qy d ℓ),if d ∣ ℓ*q-h then (qpg d:ℝ) else 0:=by{
intro q hq;have k1:=(q4.mp hq).2;have uv:1<=ℓ*q-h:=(by omega);have k2:ℓ*q-h<=4*X:=(by omega);refine (qi5 uv).trans ?_;refine q5 ?_ (by norm_num)
rw[<-wb]
refine wu (fun d hd=>?_)
 (fun d _ _=>(qf (qpg d):(0:ℝ)<=(qpg d:ℝ)))
rw[q4,ww] at hd;have ht:1<=d:=z6 fun h0=>hd.1.2 (nz.mp (h0 ▸ hd.1.1));have hv:d<=Dmax:=Nat.le_floor (hd.2.trans (z2 (qf _) (by exact_mod_cast k2) (by norm_num)))
have hj:qy d h:=k1.2.2.coprime_dvd_left hd.1.1
have v:qy d ℓ:=by{
apply ce;intro p hp ji hy;have js:p ∣ ℓ*q:=hy.trans (v6 ℓ q);have hw:p ∣ ℓ*q-h:=ji.trans hd.1.1
have u3:p ∣ h:=by
  have he:(ℓ*q-h)+h=ℓ*q:=c5 (by omega)
  exact (am hw).mp (he.symm ▸ js)
have h1:p ∣ bl d h:=bo ji u3;rw[hj.gcd_eq_one] at h1;exact hp.not_dvd_one h1}
exact q4.mpr ⟨q4.mpr ⟨qk.mpr ⟨ht,hv⟩,v⟩,hd.1.1⟩}
calc
  (∑ q∈Qset,(((ℓ*q-h).divisors.card:ℝ))^2)
   <= ∑ q∈Qset,4*∑ d∈(q9 1 Dmax).filter (fun d=>qy d ℓ),if d ∣ ℓ*q-h then (qpg d:ℝ) else 0:=qc u2
  _ = 4*∑ d∈(q9 1 Dmax).filter (fun d=>qy d ℓ),(qpg d:ℝ)*((Qset.filter (fun q=>d ∣ ℓ*q-h)).card:ℝ):=by{
rw[<-qd,qo];congr 1;refine q6 rfl fun d _=>?_;rw[cd,f9,qd];refine q6 rfl fun q _=>by split_ifs <;> simp}}
 have h8:∀ d∈(q9 1 Dmax).filter (fun d=>qy d ℓ),((Qset.filter (fun q=>d ∣ ℓ*q-h)).card:ℝ)<=(4*(X:ℝ)/Y)/(d:ℝ)+1:=by{
intro d hd;have jb:=q4.mp hd;have ht:1<=d:=(qk.mp jb.1).1;have v:qy d ℓ:=jb.2;let S:=Qset.filter (fun q=>d ∣ ℓ*q-h)
by_cases h9:S.Nonempty
. let q0:=S.min' h9;have h7:q0∈S:=Finset.min'_mem S h9;have va:h< ℓ*q0:=(q4.mp (q4.mp h7).1).2.1;have jt:d ∣ ℓ*q0-h:=(q4.mp h7).2
  have i:∀ q∈S,d ∣ q-q0/\q0<=q/\q-q0<=(4*X)/ℓ:=by{
intro q hq;have k0:q0<=q:=Finset.min'_le S q hq;have k1:=(q4.mp (q4.mp hq).1).2;have uf:d ∣ ℓ*q-h:=(q4.mp hq).2;have h6:(ℓ*q-h)-(ℓ*q0-h)=ℓ*(q-q0):=(by rw[o8];omega);have hu:d ∣ ℓ*(q-q0):=h6 ▸ Nat.dvd_sub uf jt
have hf:ℓ*(q-q0)<=4*X:=by
  have : (ℓ*q-h)-(ℓ*q0-h)<=4*X:=(by omega);rwa[h6] at this
exact ⟨v.dvd_of_dvd_mul_left hu,k0,(rq hl).mpr (by rw[wy];exact hf)⟩}
  have j2:ko (fun q=>(q-q0)/d) S:=by
   intro q1 h1 q2 h2 he;dsimp only at he;have ug:=i q1 (zx.mp h1);have up:=i q2 (zx.mp h2);have v3:q1-q0=q2-q0:=(by rw[<-vd ug.1,<-vd up.1,he]);omega
  have ho:tt (fun q=>(q-q0)/d) S (qi ((4*X/ℓ)/d+1)):=by
   intro q hq;rw[zx,vv];exact Nat.lt_succ_of_le (du (i q (zx.mp hq)).2.2)
  have hm:S.card<=(4*X/ℓ)/d+1:=by simpa only [ky] using zy _ ho j2
  have u1:(((4*X/ℓ)/d:ℕ):ℝ)<=(4*(X:ℝ)/Y)/(d:ℝ):=by{
have o:(((4*X/ℓ)/d:ℕ):ℝ)<=((4*X/ℓ:ℕ):ℝ)/(d:ℝ):=by
  rw[wd (by exact_mod_cast ht)]
  exact_mod_cast fq (4*X/ℓ) d
have hg:((4*X/ℓ:ℕ):ℝ)<=4*(X:ℝ)/(ℓ:ℝ):=by
  rw[wd (by exact_mod_cast hl)]
  exact_mod_cast fq (4*X) ℓ
have hi:4*(X:ℝ)/(ℓ:ℝ)<=4*(X:ℝ)/Y:=
  yd (by positivity) hr ja
exact o.trans (qm (hg.trans hi) (qf d))}
  have kd:(S.card:ℝ)<=(((4*X/ℓ)/d:ℕ):ℝ)+1:=(by exact_mod_cast hm);linarith
. have hb:S=∅:=yu.mp h9;change (S.card:ℝ)<=_;rw[hb,cr,k7];positivity}
 have h5:1+q3 (Dmax:ℝ)<=1+q3 ((4*X:ℕ):ℝ):=by{
have hn:(0:ℝ)<(Dmax:ℝ):=by exact_mod_cast (by omega:0< Dmax)
have j1:(Dmax:ℝ)<=((4*X:ℕ):ℝ):=by exact_mod_cast h4
linarith [we hn j1]}
 have ha:=qpf l
 calc
  (∑ q∈Qset,(((ℓ*q-h).divisors.card:ℝ))^2)
    <= 4*∑ d∈(q9 1 Dmax).filter (fun d=>qy d ℓ),(qpg d:ℝ)*((4*(X:ℝ)/Y)/(d:ℝ)+1):=o.trans (q5 (qc fun d hd=>
       q5 (h8 d hd) (qf _)) (by norm_num))
  _ <=4*∑ d∈q9 1 Dmax,(qpg d:ℝ)*((4*(X:ℝ)/Y)/(d:ℝ)+1):=q5 (wu (zp _ _)
       fun _ _ _=>by positivity) (by norm_num)
  _ = 4*((4*(X:ℝ)/Y)*(∑ d∈q9 1 Dmax,(qpg d:ℝ)/(d:ℝ))+∑ d∈q9 1 Dmax,(qpg d:ℝ)):=by{
congr 1;rw[qd,<-zc];refine q6 rfl fun d _=>by ring}
  _ <=4*((4*(X:ℝ)/Y)*(1+q3 ((4*X:ℕ):ℝ))^3+((4*X:ℕ):ℝ)^(3/4:ℝ)*(1+q3 ((4*X:ℕ):ℝ))^2):=by{
refine q5 (zb ?_ ?_) (by norm_num)
. exact q5 (ha.1.trans (qp
   (by linarith [w7 (by exact_mod_cast l:(1:ℝ)<=(Dmax:ℝ))]) h5 3)) (by positivity)
. exact ha.2.trans (ql z (qp
   (by linarith [w7 (by exact_mod_cast l:(1:ℝ)<=(Dmax:ℝ))]) h5 2)
   (by positivity) (by positivity))}
lemma qhg {x h k M N:ℕ} (hx:1<=x) (hh:1<=h) (hM:1<=M) (hN:1<=N)
  (J:Finset ℕ) (j:ℤ) {α β:ℕ->ℂ} {Cα Cβ:ℝ} (hv:0<=Cα) (k2:0<=Cβ)
  (hi:∀ m∈q8 M (2*M),‖α m‖<=Cα)
  (hj:∀ n∈q8 N (2*N),‖β n‖<=Cβ)
  (h8:∀ m∈q8 M (2*M),α m≠0->qy m h)
  (h9:∀ n∈q8 N (2*N),β n≠0->qy n h) :
  (∑ a∈jx x h k J,∑ b∈jx x h k J,if ¬ qy a b then jv j a*jv j b*∑ q∈q9 1 (⌊((4*M*N+h:ℕ):ℝ)/(2:ℝ)^j⌋₊+1),∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),if m*n+h=a*q/\r*s+h=b*q then ‖α m‖*‖α r‖*‖β n‖*‖β s‖ else 0 else 0)<=
  16*((2:ℝ)^j)^2*(∑ p∈(q0i J k).biUnion (fun i=>q02 x h i),(1/((p:ℝ)^2)))*(Cα^2*Cβ^2*(4*((4*((M*N:ℕ):ℝ)/(2:ℝ)^j)*(1+q3 ((4*(M*N):ℕ):ℝ))^3+((4*(M*N):ℕ):ℝ)^(3/4:ℝ)*(1+q3 ((4*(M*N):ℕ):ℝ))^2))):=by
 let Y:ℝ:=(2:ℝ)^j;have j2:0< Y:=by dsimp[Y];positivity
 let Qtop:ℕ:=⌊((4*M*N+h:ℕ):ℝ)/Y⌋₊+1;let Bdiv:ℝ:=4*((4*((M*N:ℕ):ℝ)/Y)*(1+q3 ((4*(M*N):ℕ):ℝ))^3+((4*(M*N):ℕ):ℝ)^(3/4:ℝ)*(1+q3 ((4*(M*N):ℕ):ℝ))^2)
 have k1:0<=Bdiv:=by{
have u2:1<=4*(M*N):=by nlinarith
have w2:0<=q3 ((4*(M*N):ℕ):ℝ):=w7 (by exact_mod_cast u2)
dsimp[Bdiv];positivity}
 let A_Y:Finset ℕ:=(jx x h k J).filter (fun a=>jv j a≠0)
 have h4:∀ a∈A_Y,∀ b∈A_Y,(∑ q∈q9 1 Qtop,∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),if m*n+h=a*q/\r*s+h=b*q then ‖α m‖*‖α r‖*‖β n‖*‖β s‖ else 0)<=Cα^2*Cβ^2*Bdiv:=by{
intro a ha b hb;have ja:=(q4.mp ha).1;have ji:=(q4.mp hb).1;have o:=q1v hx (Finset.sort_nodup (q0i J k) (·<=·)) a ja;have h7:=q1v hx (Finset.sort_nodup (q0i J k) (·<=·)) b ji;have v:=q0v (q4.mp ha).2;have hu:=q0v (q4.mp hb).2;let Qgood (ℓ:ℕ):Finset ℕ:=(q9 1 Qtop).filter (fun q=>h< ℓ*q/\ℓ*q<=4*(M*N)+h/\qy (ℓ*q-h) h);let cnt (ℓ q:ℕ):ℝ:=∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),if m*n+h=ℓ*q then ‖α m‖*‖β n‖ else 0
have hCntLe (ℓ q:ℕ) (hqIcc:q∈q9 1 Qtop) :cnt ℓ q<=if q∈Qgood ℓ then Cα*Cβ*((ℓ*q-h).divisors.card:ℝ) else 0:=by{
by_cases h3:q∈Qgood ℓ
. rw[v8 h3]
  have bi:=(q4.mp h3).2;let Pairs:=((q8 M (2*M)) ×ˢ (q8 N (2*N))).filter (fun mn=>mn.1*mn.2+h=ℓ*q);have kd:cnt ℓ q=∑ mn∈Pairs,‖α mn.1‖*‖β mn.2‖:=(by dsimp[cnt,Pairs];rw[wb,y4])
  have he:Pairs.card<=(ℓ*q-h).divisors.card:=by{
refine zy (fun mn:ℕ × ℕ=>mn.1) (fun mn hmn=>?_) (fun p1 h1 p2 h2 hEq=>?_)
. have h1:=q4.mp (zx.mp hmn);have h2:=v9.mp h1.1;have b0:1<=mn.1:=(by have:=(qr.mp h2.1).1;omega);rw[zx,ww];dsimp only;exact ⟨⟨mn.2,by omega⟩,by omega⟩
. dsimp only at hEq;have a0:=(q4.mp (zx.mp h1)).2;have a4:=(q4.mp (zx.mp h2)).2;have w0:0< p1.1:=(by have:=(qr.mp (v9.mp (q4.mp (zx.mp h1)).1).1).1;omega);have hg:p1.1*p1.2=p2.1*p2.2:=(by omega);rw[hEq] at hg;exact yk hEq (yc (hEq ▸ w0) hg)}
  rw[kd]
  calc
    (∑ mn∈Pairs,‖α mn.1‖*‖β mn.2‖)<=∑ _mn∈Pairs,(Cα*Cβ):=by{
refine qc fun mn hmn=>?_;have hm:=v9.mp (q4.mp hmn).1;exact ql (hi mn.1 hm.1) (hj mn.2 hm.2) (v7 _) hv}
    _ = (Pairs.card:ℝ)*(Cα*Cβ):=by simp
    _ <=((ℓ*q-h).divisors.card:ℝ)*(Cα*Cβ):=
        q7 (by exact_mod_cast he) (qs hv k2)
    _ = Cα*Cβ*((ℓ*q-h).divisors.card:ℝ):=by ring
. rw[qu h3];refine le_of_eq (qx fun m hm=>qx fun n hn=>?_)
  split_ifs with hEq
  {
by_cases l:α m=0\/β n=0
. rcases l with h0 | h0 <;> simp[h0]
. push Not at l
  exfalso;apply h3;have vs:=qr.mp hm;have vt:=qr.mp hn;refine q4.mpr ⟨hqIcc,by nlinarith,by nlinarith,?_⟩
  have h5:ℓ*q-h=m*n:=(by omega);rw[h5];exact (h8 m hm l.1).mul_left (h9 n hn l.2)}
  . rfl}
have hd:∀ q∈q9 1 Qtop,(∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),if m*n+h=a*q/\r*s+h=b*q then ‖α m‖*‖α r‖*‖β n‖*‖β s‖ else 0)=cnt a q*cnt b q:=by
 intro q _;dsimp[cnt];rw[vj];refine q6 rfl fun m _=>?_;rw[vj];refine q6 rfl fun n _=>?_;rw[qd];refine q6 rfl fun r _=>?_;rw[qd]
 refine q6 rfl fun s _=>by{
by_cases h1:m*n+h=a*q <;> by_cases h2:r*s+h=b*q <;>
  simp[h1,h2] ; ring}
have hSumSq (ℓ:ℕ) (hℓ1:1<=ℓ) (hℓY:Y<=(ℓ:ℝ)) (hℓCop:qy ℓ h) :(∑ q∈q9 1 Qtop,(cnt ℓ q)^2)<=(Cα*Cβ)^2*Bdiv:=by{
calc
  (∑ q∈q9 1 Qtop,(cnt ℓ q)^2)
    <= ∑ q∈q9 1 Qtop,(if q∈Qgood ℓ then Cα*Cβ*((ℓ*q-h).divisors.card:ℝ) else 0)^2:=by{
refine qc fun q hq=>?_;have vu:0<=cnt ℓ q:=qw fun _ _=>qw fun _ _=>by split_ifs <;> positivity
by_cases h3:q∈Qgood ℓ
. exact qp vu (by simpa[h3] using hCntLe ℓ q hq) 2
. have l:cnt ℓ q=0:=by
   refine qx fun m hm=>qx fun n hn=>?_
   split_ifs with hEq
   {
by_cases hZ:α m=0\/β n=0
. rcases hZ with h0 | h0 <;> simp[h0]
. push Not at hZ;exfalso;apply h3
  have b4:=qr.mp hm;have bb:=qr.mp hn;refine q4.mpr ⟨hq,by nlinarith,by nlinarith,?_⟩
  have h5:ℓ*q-h=m*n:=(by omega);rw[h5];exact (h8 m hm hZ.1).mul_left (h9 n hn hZ.2)}
   . rfl
  rw[l,qu h3]}
  _ = (Cα*Cβ)^2*∑ q∈Qgood ℓ,(((ℓ*q-h).divisors.card:ℝ))^2:=by{
have j1:Qgood ℓ=(q9 1 Qtop).filter (fun q=>q∈Qgood ℓ):=by
  ext q;simp only[q4];exact ⟨fun h3=>⟨(q4.mp h3).1,h3⟩,fun h=>h.2⟩
conv_rhs=>rw[j1]
rw[qd,wb];refine q6 rfl fun q _=>?_
by_cases hG:q∈Qgood ℓ
. rw[v8 hG,v8 hG,b6]
. rw[qu hG,qu hG,zero_pow two_ne_zero]}
  _ <=(Cα*Cβ)^2*Bdiv:=q5 (qbp hℓ1 hh (yf hM hN) j2 hℓY hℓCop Qtop) (z4 _)}
have va:=d9 (q9 1 Qtop) (fun q=>cnt a q) (fun q=>cnt b q);have v1:=hSumSq a o.1 v.2.1.le o.2.2.1;have v3:=hSumSq b h7.1 hu.2.1.le h7.2.2.1
have ht:0<=∑ q∈q9 1 Qtop,cnt a q*cnt b q:=qw fun _ _=>qs
   (qw fun _ _=>qw fun _ _=>by split_ifs <;> positivity)
   (qw fun _ _=>qw fun _ _=>by split_ifs <;> positivity)
rw[q6 rfl hd]
have vc:(∑ q∈q9 1 Qtop,cnt a q*cnt b q)^2<=(Cα^2*Cβ^2*Bdiv)^2:=by{
calc
  _ <=(∑ q∈q9 1 Qtop,(cnt a q)^2)*(∑ q∈q9 1 Qtop,(cnt b q)^2):=va
  _ <=((Cα*Cβ)^2*Bdiv)*((Cα*Cβ)^2*Bdiv):=
      ql v1 v3 (qw fun _ _=>z4 _) (by positivity)
  _ = (Cα^2*Cβ^2*Bdiv)^2:=by ring}
exact (sq_le_sq₀ ht (by positivity)).mp vc}
 let P0:Finset ℕ:=(q0i J k).biUnion (fun i=>q02 x h i)
 have h6:(((A_Y ×ˢ A_Y).filter (fun ab=>¬ qy ab.1 ab.2)).card:ℝ)<=16*Y^2*∑ p∈P0,(1/((p:ℝ)^2)):=by{
have hl:((A_Y ×ˢ A_Y).filter (fun ab=>¬ qy ab.1 ab.2)).card<=∑ p∈P0,((A_Y.filter (fun a=>p ∣ a)).card)^2:=by{
have h5:(A_Y ×ˢ A_Y).filter (fun ab=>¬ qy ab.1 ab.2) ⊆
    P0.biUnion (fun p=>(A_Y.filter (fun a=>p ∣ a)) ×ˢ (A_Y.filter (fun b=>p ∣ b))):=by
  intro ⟨a,b⟩ hab;have h1:=q4.mp hab;have h2:=v9.mp h1.1;have o:=q1v hx (Finset.sort_nodup (q0i J k) (·<=·)) a (q4.mp h2.1).1;have js:bl a b≠1:=fun h=>h1.2 (ci.mpr h);obtain ⟨p,hpP,uf⟩:=Nat.exists_prime_and_dvd js;have u3:p ∣ a:=uf.trans (g5 a b);have w1:p ∣ b:=uf.trans (yp a b);obtain ⟨i,vi,k0⟩:=o.2.2.2.2 p hpP u3;refine w6.mpr ⟨p,w6.mpr ⟨i,(lm (·<=·)).mp vi,k0⟩,v9.mpr ⟨q4.mpr ⟨h2.1,u3⟩,q4.mpr ⟨h2.2,w1⟩⟩⟩
calc
  ((A_Y ×ˢ A_Y).filter (fun ab=>¬ qy ab.1 ab.2)).card
    <= (P0.biUnion (fun p=>(A_Y.filter (fun a=>p ∣ a)) ×ˢ (A_Y.filter (fun b=>p ∣ b)))).card:=wk h5
  _ <=∑ p∈P0,((A_Y.filter (fun a=>p ∣ a)) ×ˢ (A_Y.filter (fun b=>p ∣ b))).card:=k6
  _ = ∑ p∈P0,((A_Y.filter (fun a=>p ∣ a)).card)^2:=by{
refine q6 rfl fun p _=>by rw[fo,sq]}}
have ho:∀ p∈P0,(((A_Y.filter (fun a=>p ∣ a)).card:ℝ))<=4*Y/(p:ℝ):=by{
intro p hp;obtain ⟨i,_,k0⟩:=w6.mp hp;have hpP:=q1z k0;have jt:(0:ℝ)<(p:ℝ):=(by exact_mod_cast hpP.pos)
have u1:ko (fun a=>a/p) (A_Y.filter (fun a=>p ∣ a)):=by
  intro a1 h1 a2 h2 hEq;dsimp only at hEq;rw[<-vd (q4.mp (zx.mp h1)).2,← vd (q4.mp (zx.mp h2)).2,hEq]
have j0:tt (fun a=>a/p) (A_Y.filter (fun a=>p ∣ a))
    (q9 1 ⌊4*Y/(p:ℝ)⌋₊):=by
  intro a ha;have jb:=q4.mp (zx.mp ha);have v:=q0v (q4.mp jb.1).2;have h1:1<=a/p:=dy (g6 v.1 jb.2) hpP.pos
  have h2:a/p<=⌊4*Y/(p:ℝ)⌋₊:=by{
apply Nat.le_floor;rw[wd jt]
have hg:((a/p:ℕ):ℝ)*(p:ℝ)=(a:ℝ):=by
  exact_mod_cast (by rw[wy];exact vd jb.2)
linarith [v.2.2]}
  exact zx.mpr (qk.mpr ⟨h1,h2⟩)
have hy:(A_Y.filter (fun a=>p ∣ a)).card<=⌊4*Y/(p:ℝ)⌋₊:=by simpa only [m3,rm] using zy _ j0 u1
exact (show (((A_Y.filter (fun a=>p ∣ a)).card:ℝ))<=((⌊4*Y/(p:ℝ)⌋₊:ℕ):ℝ) by exact_mod_cast hy).trans
  (zu (by positivity))}
have hz:(((A_Y ×ˢ A_Y).filter (fun ab=>¬ qy ab.1 ab.2)).card:ℝ)<=
   ∑ p∈P0,(((A_Y.filter (fun a=>p ∣ a)).card:ℝ))^2:=by exact_mod_cast hl
calc
 _ <=∑ p∈P0,(4*Y/(p:ℝ))^2:=hz.trans (qc fun p hp=>qp (qf _) (ho p hp) 2)
 _ = 16*Y^2*∑ p∈P0,(1/((p:ℝ)^2)):=by{
rw[qd];refine q6 rfl fun p _=>by rw[ev];ring}}
 calc
  _ = ∑ ab∈(A_Y ×ˢ A_Y).filter (fun ab=>¬ qy ab.1 ab.2),jv j ab.1*jv j ab.2*∑ q∈q9 1 Qtop,∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),if m*n+h=ab.1*q/\r*s+h=ab.2*q then ‖α m‖*‖α r‖*‖β n‖*‖β s‖ else 0:=by{
rw[<-Finset.sum_product',<-wb];symm;refine bj (fun ab hab=>?_) (fun ab hab hNot=>?_)
. have h1:=q4.mp hab;have h2:=v9.mp h1.1;exact q4.mpr ⟨v9.mpr ⟨(q4.mp h2.1).1,(q4.mp h2.2).1⟩,h1.2⟩
. have hf:=q4.mp hab
  have l:jv j ab.1=0\/jv j ab.2=0:=by
    by_contra hBoth;push Not at hBoth;apply hNot;have z:=v9.mp hf.1;exact q4.mpr ⟨v9.mpr ⟨q4.mpr ⟨z.1,hBoth.1⟩,q4.mpr ⟨z.2,hBoth.2⟩⟩,hf.2⟩
  rcases l with h0 | h0 <;> simp[h0]}
  _ <=∑ _ab∈(A_Y ×ˢ A_Y).filter (fun ab=>¬ qy ab.1 ab.2),(Cα^2*Cβ^2*Bdiv):=by{
refine qc fun ab hab=>?_;have z:=v9.mp (q4.mp hab).1;have hr:jv j ab.1*jv j ab.2<=1:=(ql (q2s j ab.1) (q2s j ab.2) (q1g _ _) wm).trans_eq (wh 1)
exact (dx (qw fun _ _=>qw fun _ _=>
  qw fun _ _=>qw fun _ _=>qw fun _ _=>by split_ifs <;> positivity)
  hr).trans (h4 ab.1 z.1 ab.2 z.2)}
  _ = (((A_Y ×ˢ A_Y).filter (fun ab=>¬ qy ab.1 ab.2)).card:ℝ)*(Cα^2*Cβ^2*Bdiv):=by simp
  _ <=(16*Y^2*∑ p∈P0,(1/((p:ℝ)^2)))*(Cα^2*Cβ^2*Bdiv):=
     q7 h6 (by positivity)
def eC (θ:ℝ):ℂ:=wo (2*v4*Complex.I*(θ:ℂ))
lemma qj1 (x y:ℝ):eC (x+y)=eC x*eC y:=by dsimp[eC];rw[Complex.ofReal_add,sb,kb]
lemma qpz (x:ℝ):eC (-x)=starRingEnd ℂ (eC x):=by
 dsimp[eC];rw[a5,mul_neg,<-av];congr 1;simp only[dd,map_ofNat,Complex.conj_ofReal,Complex.conj_I];ring
lemma qpy (m:ℤ):eC (m:ℝ)=1:=by
 dsimp[eC];rw[<-nv m];congr 1;ring
lemma qc4 (i:ℝ):‖eC i‖=1:=by
 dsimp[eC];rw[show 2*v4*Complex.I*(i:ℂ)=((2*v4*i:ℝ):ℂ)*Complex.I by push_cast;ring]
 exact pt _
lemma q7m (m:ℤ) :(∫ θ in go (0:ℝ) 1,eC (θ*(m:ℝ)))=if m=0 then (1:ℂ) else 0:=by{
rw[MeasureTheory.integral_Ico_eq_integral_Ioc,<-intervalIntegral.integral_of_le wm]
by_cases z:m=0
. subst z;simp[eC]
. rw[qu z];let c:ℂ:=2*v4*Complex.I*(m:ℂ)
  have hc:c≠0:=by
   dsimp[c];exact gw (gw (gw two_ne_zero (cc.mpr tg)) Complex.I_ne_zero) (ay.mpr z)
  have v:(fun θ:ℝ=>eC (θ*(m:ℝ)))=fun θ:ℝ=>wo (c*(θ:ℂ)):=by
   funext θ;dsimp[eC,c];push_cast;ring_nf
  rw[v]
  have i:∀ θ∈xl (0:ℝ) 1,HasDerivAt (fun t:ℝ=>wo (c*(t:ℂ))/c) (wo (c*(θ:ℂ))) θ:=by
   intro θ _;have o:HasDerivAt (fun t:ℝ=>c*(t:ℂ)) c θ:=(by simpa only [Complex.ofRealCLM_apply,gl,wh] using (Complex.ofRealCLM.hasDerivAt (x:=θ)).const_mul c);have h2:=o.cexp;simpa only [mul_div_cancel_right₀ _ hc] using h2.div_const c
  have l:IntervalIntegrable (fun θ:ℝ=>wo (c*(θ:ℂ))) volume 0 1:=(bu.comp (continuous_const.mul g7)).intervalIntegrable 0 1;rw[dn i l]
  have o:wo c=1:=by{
dsimp[c];rw[show 2*v4*Complex.I*(m:ℂ)=(m:ℂ)*(2*v4*Complex.I) by ring]
exact nv m}
  simp[o]}
def q4r (A0 L Y:ℝ):Set ℝ:=
 {φ∈go (0:ℝ) 1 | ∃ q:ℕ,1<=q/\(q:ℝ)<=L^A0/\∃ j:ℕ,j<=q/\qy j q/\|φ - (j:ℝ)/(q:ℝ)|<=2*L^A0/Y}
def q2i (A0 L Y:ℝ):Set ℝ:=go (0:ℝ) 1 \ q4r A0 L Y
def q8w (h:ℕ) (A0 L Y:ℝ):Set ℝ:={θ∈go (0:ℝ) 1 | Int.fract (-(h:ℝ)*θ)∈q4r A0 L Y}
def qb5 (h:ℕ) (A0 L Y:ℝ):Set ℝ:=go (0:ℝ) 1 \ q8w h A0 L Y
lemma q9j (A0 L Y:ℝ):q4r A0 L Y⊆go (0:ℝ) 1:=fun _ h=>h.1
lemma q62 (A0 L Y:ℝ):MeasurableSet (q4r A0 L Y):=by{
have i:q4r A0 L Y=go (0:ℝ) 1 ∩
  ⋃ q:ℕ,⋃ (_ : 1<=q/\(q:ℝ)<=L^A0),⋃ j:ℕ,⋃ (_ : j<=q/\qy j q),wg ((j:ℝ)/(q:ℝ)-2*L^A0/Y) ((j:ℝ)/(q:ℝ)+2*L^A0/Y):=by
 ext φ;simp only[q4r,nq,pz,uy,l7,d5];constructor
 . rintro ⟨hI,q,hq1,hqL,j,hjq,hcop,hlo,hhi⟩;exact ⟨hI,q,⟨hq1,hqL⟩,j,⟨hjq,hcop⟩,by linarith,by linarith⟩
 . rintro ⟨hI,q,⟨hq1,hqL⟩,j,⟨hjq,hcop⟩,hlo,hhi⟩;exact ⟨hI,q,hq1,hqL,j,hjq,hcop,by linarith,by linarith⟩
rw[i];exact measurableSet_Ico.inter (MeasurableSet.iUnion fun _=>MeasurableSet.iUnion fun _=>MeasurableSet.iUnion fun _=>MeasurableSet.iUnion fun _=>measurableSet_Icc)}
lemma qa3 (h:ℕ) (A0 L Y:ℝ):MeasurableSet (q8w h A0 L Y):=measurableSet_Ico.inter
 ((q62 A0 L Y).preimage (measurable_fract.comp (measurable_const.mul measurable_id)))
lemma qm5 {A0 L Y:ℝ} (hd:1<=L^A0) (hY:0< Y) :(volume (q4r A0 L Y)).toReal<=8*(L^A0)^2*L^A0/Y:=by{
let Q:ℕ:=⌊L^A0⌋₊
have h0:q4r A0 L Y ⊆
  ⋃ q∈q9 1 Q,⋃ j∈q9 0 q,wg ((j:ℝ)/(q:ℝ)-2*L^A0/Y) ((j:ℝ)/(q:ℝ)+2*L^A0/Y):=by
 intro φ h8;obtain ⟨_,q,h6,h7,j,h5,_,h3⟩:=h8;rw[d5] at h3
 exact Set.mem_biUnion (qk.mpr ⟨h6,Nat.le_floor h7⟩)
  (Set.mem_biUnion (qk.mpr ⟨Nat.zero_le j,h5⟩) ⟨by linarith,by linarith⟩)
have z:volume (⋃ q∈q9 1 Q,⋃ j∈q9 0 q,wg ((j:ℝ)/(q:ℝ)-2*L^A0/Y) ((j:ℝ)/(q:ℝ)+2*L^A0/Y))<=∑ q∈q9 1 Q,∑ _j∈q9 0 q,y5 (4*L^A0/Y):=by
 refine (MeasureTheory.measure_biUnion_finset_le _ _).trans (qc fun q _=>?_);refine (MeasureTheory.measure_biUnion_finset_le _ _).trans (qc fun j _=>?_);rw[Real.volume_Icc]
 have h4:((j:ℝ)/(q:ℝ)+2*L^A0/Y)-((j:ℝ)/(q:ℝ)-2*L^A0/Y)=
   4*L^A0/Y:=by ring
 rw[h4]
have i:(volume (q4r A0 L Y)).toReal<=∑ q∈q9 1 Q,∑ _j∈q9 0 q,(4*L^A0/Y):=by
 have h1:=(kh h0).trans z;have o:(∑ q∈q9 1 Q,∑ _j∈q9 0 q,y5 (4*L^A0/Y))≠⊤:=i9.mpr fun _ _=>i9.mpr fun _ _=>x5;have h2:=ENNReal.toReal_mono o h1;rw[ENNReal.toReal_sum (fun _ _=>i9.mpr fun _ _=>x5)] at h2;refine h2.trans_eq ?_;refine q6 rfl fun q _=>?_;rw[ENNReal.toReal_sum (fun _ _=>x5)];refine q6 rfl fun _ _=>ENNReal.toReal_ofReal (by positivity)
have l:(∑ q∈q9 1 Q,((q+1:ℕ):ℝ))<=2*(L^A0)^2:=by{
have v:(Q:ℝ)<=L^A0:=zu (by linarith)
calc
 (∑ q∈q9 1 Q,((q+1:ℕ):ℝ))
  <= ∑ _q∈q9 1 Q,(2*L^A0):=by{
refine qc fun q hq=>?_;have ha:(q:ℝ)<=L^A0:=(show (q:ℝ)<=(Q:ℝ) by exact_mod_cast (qk.mp hq).2).trans v
push_cast;linarith}
 _ = (Q:ℝ)*(2*L^A0):=by simp
 _ <=L^A0*(2*L^A0):=q7 v (by linarith)
 _ = 2*(L^A0)^2:=by ring}
calc
 (volume (q4r A0 L Y)).toReal
  <= ∑ q∈q9 1 Q,((q+1:ℕ):ℝ)*(4*L^A0/Y):=by
   refine i.trans_eq (q6 rfl fun q _=>?_);rw[qz,m3,w4];simp
 _ = (∑ q∈q9 1 Q,((q+1:ℕ):ℝ))*(4*L^A0/Y):=(vj _ _ _).symm
 _ <=(2*(L^A0)^2)*(4*L^A0/Y):=q7 l (by positivity)
 _ = 8*(L^A0)^2*L^A0/Y:=by ring}
private lemma qih {F:Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (g:ℝ->F) (a b:ℝ) :
  (∫ x:ℝ,g (a*x+b))=|a|⁻¹ • ∫ y:ℝ,g y:=by
 have i:(∫ x:ℝ,g (a*x+b))=∫ x:ℝ,(fun y=>g (y+b)) (a*x):=rfl;rw[i,Measure.integral_comp_mul_left (fun y=>g (y+b)) a,me g b,abs_inv]
lemma qb7 {h:ℕ} (hh:1<=h) (M1:Set ℝ) (h9:M1⊆go (0:ℝ) 1)
   (h3:MeasurableSet M1) (t a b:ℤ) :
   (∫ θ in {θ∈go (0:ℝ) 1 | Int.fract (-(h:ℝ)*θ)∈M1},eC (θ*((t:ℝ)+(h:ℝ)*((b:ℝ)-(a:ℝ)))))=if (h:ℤ) ∣ t then ∫ φ in M1,eC (φ*(-((t/(h:ℤ):ℤ):ℝ)-(b:ℝ)+(a:ℝ)))
     else 0:=by
 have i:(0:ℝ)<(h:ℝ):=by exact_mod_cast hh
 let S:Set ℝ:={θ∈go (0:ℝ) 1 | Int.fract (-(h:ℝ)*θ)∈M1};let g (θ:ℝ):ℂ:=eC (θ*((t:ℝ)+(h:ℝ)*((b:ℝ)-(a:ℝ))));let Ir (r:ℕ):Set ℝ:=go ((r:ℝ)/(h:ℝ)) (((r+1:ℕ):ℝ)/(h:ℝ))
 have j2:S=⋃ r∈qi h,(S∩Ir r):=by{
ext θ;simp only[uy,pz,Ir,vv];constructor
. intro h6
  have h0:=h6.1.1;have h1:=h6.1.2;let r:ℕ:=⌊(h:ℝ)*θ⌋₊;have u3:r< h:=(Nat.floor_lt (qs i.le h0)).mpr (by nlinarith)
  have u2:(r:ℝ)/(h:ℝ)<=θ:=(vy i).mpr (by rw[wy];exact zu (by positivity))
  have u1:θ<((r+1:ℕ):ℝ)/(h:ℝ):=
    (lt_div_iff₀ i).mpr (by rw[wy];push_cast;exact gb _)
  exact ⟨r,u3,h6,u2,u1⟩
. rintro ⟨_,_,h6,_⟩;exact h6}
 have hz:pv (qi h:Set ℕ) (fun r=>S∩Ir r):=by{
intro r1 vs r2 vt vc;dsimp[Function.onFun];rw[mh];intro θ h1 h2
wlog hlt:r1< r2 generalizing r1 r2
. exact this vt vs vc.symm h2 h1 (by omega)
have up:θ<((r1+1:ℕ):ℝ)/(h:ℝ):=h1.2.2;have ug:(r2:ℝ)/(h:ℝ)<=θ:=h2.2.1
have v3:((r1+1:ℕ):ℝ)/(h:ℝ)<=(r2:ℝ)/(h:ℝ):=
  qm (by exact_mod_cast fh hlt) i.le
linarith}
 have ha:MeasurableSet S:=measurableSet_Ico.inter
   (h3.preimage (measurable_fract.comp (measurable_const.mul measurable_id)))
 have hIntPiece (r:ℕ):IntegrableOn g (S∩Ir r):=by{
have hy:Continuous g:=by
  dsimp[g,eC];exact bu.comp (continuous_const.mul (g7.comp (continuous_id.mul continuous_const)))
have hj:S∩Ir r⊆wg (0:ℝ) 1:=fun θ h6=>⟨h6.1.1.1,h6.1.1.2.le⟩;exact (hy.continuousOn.integrableOn_compact isCompact_Icc).mono_set hj}
 have hPieceVal (r:ℕ) (hr:r< h) :(∫ θ in S∩Ir r,g θ)=((h:ℂ)⁻¹*eC (((r+1:ℕ):ℝ)*(t:ℝ)/(h:ℝ)))*∫ φ in M1,eC (φ*(-(t:ℝ)/(h:ℝ)-(b:ℝ)+(a:ℝ))):=by{
rw[<-MeasureTheory.integral_indicator (ha.inter measurableSet_Ico)];let v:ℝ:=-((h:ℝ)⁻¹);let cB:ℝ:=((r+1:ℕ):ℝ)/(h:ℝ);have hd:=qih ((S∩Ir r).indicator g) v cB;have ht:|v|⁻¹=(h:ℝ):=(by dsimp[v];rw[mi,wi (jn.mpr i),inv_inv]);rw[ht] at hd
have js:(∫ θ,(S∩Ir r).indicator g θ)=((h:ℝ)⁻¹) • ∫ φ,(S∩Ir r).indicator g (v*φ+cB):=by
  have hb:=qt (fun z:ℂ=>((h:ℝ)⁻¹) • z) hd;rw[smul_smul,fj i.ne',one_smul] at hb;exact hb.symm
rw[js]
have hw:(fun φ:ℝ=>(S∩Ir r).indicator g (v*φ+cB)) =ᵐ[volume]
    M1.indicator (fun φ:ℝ=>eC (((r+1:ℕ):ℝ)*(t:ℝ)/(h:ℝ))*eC (φ*(-(t:ℝ)/(h:ℝ)-(b:ℝ)+(a:ℝ)))):=by
  have ho:∀ᵐ φ:ℝ ∂volume,φ≠0/\φ≠1:=
    (ae_iff.mpr (by simp)).and (ae_iff.mpr (by simp))
  filter_upwards [ho] with φ ⟨hφ0,hφ1⟩
  have k2 : -(h:ℝ)*(v*φ+cB)=φ - ((r+1:ℕ):ℝ):=by dsimp[v,cB];field_simp [i.ne'];ring
  by_cases o:0< φ/\φ<1
  {
have h8:v*φ+cB∈Ir r:=by{
dsimp[Ir,v,cB];constructor
. rw[show -((h:ℝ)⁻¹)*φ+((r+1:ℕ):ℝ)/(h:ℝ)=((r:ℝ)+(1 - φ))/(h:ℝ) by
   push_cast;field_simp [i.ne'];ring]
  exact qm (by linarith) i.le
. rw[show -((h:ℝ)⁻¹)*φ+((r+1:ℕ):ℝ)/(h:ℝ)=(((r+1:ℕ):ℝ) - φ)/(h:ℝ) by
   field_simp [i.ne'];ring]
  exact div_lt_div_of_pos_right (by linarith) i}
have hn:v*φ+cB∈go (0:ℝ) 1:=by
 refine ⟨c9 (yx (qf r) i.le) h8.1,
   y6 h8.2 ((gm i).mpr (by exact_mod_cast fh hr))⟩
have hm:Int.fract (-(h:ℝ)*(v*φ+cB))=φ:=by
 rw[k2,show φ - ((r+1:ℕ):ℝ)=φ+((-((r+1:ℤ)):ℤ):ℝ) by push_cast;ring,
   jq,Int.fract_eq_self.mpr ⟨o.1.le,o.2⟩]
have h4:v*φ+cB∈S∩Ir r<->φ∈M1:=by simp only[pz,S,nq,h8,hn,hm,bg,and_true]
by_cases hM:φ∈M1
. rw[Set.indicator_of_mem (h4.mpr hM),Set.indicator_of_mem hM];dsimp[g];have jb:(v*φ+cB)*((t:ℝ)+(h:ℝ)*((b:ℝ)-(a:ℝ)))=(((r+1:ℕ):ℝ)*(t:ℝ)/(h:ℝ))+(φ*(-(t:ℝ)/(h:ℝ)-(b:ℝ)+(a:ℝ)))+((((r+1:ℤ)*(b-a):ℤ):ℝ)):=(by dsimp[v,cB];push_cast;field_simp [i.ne'];ring);rw[jb,qj1,qj1,qpy,wh]
. rw[Set.indicator_of_notMem (mt h4.mp hM),Set.indicator_of_notMem hM]}
  {
have hq:φ ∉ M1:=fun hM=>o ⟨ki (h9 hM).1 hφ0.symm,(h9 hM).2⟩
have hp:v*φ+cB ∉ Ir r:=by{
intro j1;apply o;dsimp[Ir,v,cB] at j1
have h1:φ<=1:=by{
have hj:(r:ℝ)<=((r+1:ℕ):ℝ) - φ:=by
 have hb:=q7 j1.1 i.le;have hL:(r:ℝ)/(h:ℝ)*(h:ℝ)=(r:ℝ):=div_mul_cancel₀ _ i.ne'
 have hR:(-((h:ℝ)⁻¹)*φ+((r+1:ℕ):ℝ)/(h:ℝ))*(h:ℝ)=
   ((r+1:ℕ):ℝ) - φ:=by field_simp [i.ne'];ring
 linarith
push_cast at hj;linarith}
have h2:0< φ:=by{
have hb:=mul_lt_mul_of_pos_right j1.2 i
have hL:(-((h:ℝ)⁻¹)*φ+((r+1:ℕ):ℝ)/(h:ℝ))*(h:ℝ)=
  ((r+1:ℕ):ℝ) - φ:=by field_simp [i.ne'];ring
have hR:((r+1:ℕ):ℝ)/(h:ℝ)*(h:ℝ)=((r+1:ℕ):ℝ):=div_mul_cancel₀ _ i.ne';linarith}
exact ⟨h2,ki h1 hφ1⟩}
have hi:v*φ+cB ∉ S∩Ir r:=fun hc=>hp hc.2;rw[Set.indicator_of_notMem hi,Set.indicator_of_notMem hq]}
rw[zq hw,MeasureTheory.integral_indicator h3,wf,Complex.real_smul,i5,yt,w8]}
 have h5:(∫ θ in S,g θ)=((h:ℂ)⁻¹*∑ r∈qi h,eC (((r+1:ℕ):ℝ)*(t:ℝ)/(h:ℝ)))*∫ φ in M1,eC (φ*(-(t:ℝ)/(h:ℝ)-(b:ℝ)+(a:ℝ))):=by{
conv_lhs=>rw[j2]
rw[MeasureTheory.integral_biUnion_finset (qi h) (fun r _=>ha.inter measurableSet_Ico) hz (fun r _=>hIntPiece r)];rw[q6 rfl fun r hr=>hPieceVal r (vv.mp hr),← vj,<-qd]}
 have hf:(h:ℂ)⁻¹*(∑ r∈qi h,eC (((r+1:ℕ):ℝ)*(t:ℝ)/(h:ℝ)))=if (h:ℤ) ∣ t then (1:ℂ) else 0:=by{
let ω:ℂ:=eC ((t:ℝ)/(h:ℝ))
have kd:∀ r:ℕ,eC (((r+1:ℕ):ℝ)*(t:ℝ)/(h:ℝ))=ω*ω^r:=by
  intro r;dsimp[ω,eC];rw[<-Complex.exp_nat_mul,<-kb];congr 1;push_cast;ring
simp_rw[kd,<-qd]
have ja:ω^h=1:=by{
dsimp[ω,eC];rw[<-Complex.exp_nat_mul]
have j0:(h:ℂ)*(2*v4*Complex.I*(((t:ℝ)/(h:ℝ):ℝ):ℂ))=(t:ℂ)*(2*v4*Complex.I):=by
  have va:(h:ℂ)≠0:=(by exact_mod_cast i.ne');push_cast;field_simp [va]
rw[j0];exact nv t}
by_cases l:(h:ℤ) ∣ t
. rw[v8 l];obtain ⟨k,rfl⟩:=l
  have uf:ω=1:=by
    dsimp[ω];have j0:(((h:ℤ)*k:ℤ):ℝ)/(h:ℝ)=(k:ℝ):=(by push_cast;field_simp [i.ne']);rw[j0];exact qpy k
  rw[uf,zf];simp[fj (by exact_mod_cast i.ne':(h:ℂ)≠0)]
. rw[qu l]
  have hu:ω≠1:=by{
intro h1;apply l;dsimp[ω,eC] at h1;rw[Complex.exp_eq_one_iff] at h1;obtain ⟨k,hk⟩:=h1;have vi:(2*v4*Complex.I:ℂ)≠0:=gw (gw two_ne_zero (cc.mpr tg)) Complex.I_ne_zero
have jt:(((t:ℝ)/(h:ℝ):ℝ):ℂ)=(k:ℂ):=by
 apply d6 vi;rw[hk];ring
have k0:(t:ℝ)/(h:ℝ)=(k:ℝ):=(by exact_mod_cast jt);have k1:(t:ℝ)=(h:ℝ)*(k:ℝ):=(by rw[<-k0];field_simp [i.ne']);exact ⟨k,by exact_mod_cast k1⟩}
  have hg:=geom_sum_eq hu h;rw[ja,ks,zero_div] at hg;rw[hg,zk,zk]}
 change (∫ θ in S,g θ)=_;rw[h5,hf]
 split_ifs with l
 {
rw[zf]
obtain ⟨k,rfl⟩:=l;have ji:((h:ℤ)*k)/(h:ℤ)=k:=d7 k (by omega)
have he : -(((h:ℤ)*k:ℤ):ℝ)/(h:ℝ)=-(k:ℝ):=(by push_cast;field_simp [i.ne']);rw[ji,he]}
 . rw[zn]
lemma qek {a b m n r s h:ℕ} (ha:1<=a) (_hb:1<=b) (o:qy a b) :(∃ q:ℕ,m*n+h=a*q/\r*s+h=b*q)<->((b*m*n:ℤ)-(a*r*s:ℤ)=(h:ℤ)*((a:ℤ)-(b:ℤ))):=by{
constructor
. rintro ⟨q,h1,h2⟩
  have v:(m:ℤ)*(n:ℤ)+(h:ℤ)=(a:ℤ)*(q:ℤ):=(by exact_mod_cast h1);have z:(r:ℤ)*(s:ℤ)+(h:ℤ)=(b:ℤ)*(q:ℤ):=(by exact_mod_cast h2)
  linarith [show (b:ℤ)*((m:ℤ)*(n:ℤ)+(h:ℤ))=(a:ℤ)*((r:ℤ)*(s:ℤ)+(h:ℤ)) by
   rw[v,z];ring]
. intro h3
  have i:b*(m*n+h)=a*(r*s+h):=by
   have hZ:((b*(m*n+h):ℕ):ℤ)=((a*(r*s+h):ℕ):ℤ):=(by push_cast;linarith);exact_mod_cast hZ
  have l:a ∣ m*n+h:=o.dvd_of_dvd_mul_left ⟨r*s+h,i⟩;have h0:b ∣ r*s+h:=o.symm.dvd_of_dvd_mul_left ⟨m*n+h,i.symm⟩;refine ⟨(m*n+h)/a,(vd l).symm,?_⟩;apply yc ha
  calc
   a*(r*s+h)=b*(m*n+h):=i.symm
   _ = b*(a*((m*n+h)/a)):=by rw[vd l]
   _ = a*(b*((m*n+h)/a)):=by ring}
end
end GoldbachVaughan
