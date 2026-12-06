import GoldbachChowlaUpstream.MoebiusShiftedPrimesLargeShift.Part03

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
open Complex Finset BigOperators MeasureTheory
open scoped ComplexConjugate Classical
noncomputable section
section GroupExpansionModQH
def q2h (x:ℝ):ℂ:=wo (2*v4*I*(x:ℂ))
lemma qpo (x y:ℝ):q2h (x+y)=q2h x*q2h y:=by
 unfold q2h;rw[<-kb];congr 1;push_cast;ring
lemma qq1 (k:ℤ):q2h (k:ℝ)=1:=by
 unfold q2h;have h:(2:ℂ)*v4*I*((k:ℝ):ℂ)=(k:ℂ)*(2*v4*I):=by push_cast;ring
 rw[h];exact nv k
lemma qjc (x:ℝ) (k:ℤ):q2h (x+(k:ℝ))=q2h x:=by rw[qpo,qq1,wh]
lemma qhx (x:ℝ):‖q2h x‖=1:=by
 unfold q2h;have h:(2:ℂ)*v4*I*(x:ℂ)=((2*v4*x:ℝ):ℂ)*I:=by push_cast;ring
 rw[h];exact pt (2*v4*x)
lemma q75 {N:ℕ} [NeZero N] (o:DirichletCharacter ℂ N)
  (u:(ZMod N)ˣ):‖o (u:ZMod N)‖=1:=by
 have l:IsOfFinOrder u:=isOfFinOrder_of_finite u;rw[isOfFinOrder_iff_pow_eq_one] at l;obtain ⟨k,i,v⟩:=l;have h1:(o (u:ZMod N))^k=1:=by rw[<-map_pow,<-Units.val_pow_eq_pow_val,v,Units.val_one,map_one]
 have h2:‖o (u:ZMod N)‖^k=1:=by rw[<-sc,h1,xo]
 have z:0<=‖o (u:ZMod N)‖:=v7 _;by_contra hne
 rcases lt_or_gt_of_ne hne with hlt | hgt
 . have : ‖o (u:ZMod N)‖^k<1^k:=pow_lt_pow_left₀ hlt z i.ne';rw[one_pow] at this;linarith
 . have : (1:ℝ)^k<‖o (u:ZMod N)‖^k:=pow_lt_pow_left₀ hgt wm i.ne';rw[one_pow] at this;linarith
lemma qds {N:ℕ} [NeZero N] (l:DirichletCharacter ℂ N)
  (u:(ZMod N)ˣ):star (l (u:ZMod N))=l ((u⁻¹:(ZMod N)ˣ):ZMod N):=by
 have i:‖l (u:ZMod N)‖=1:=q75 l u;have z:l (u:ZMod N)≠0:=by intro h0;rw[h0,gr] at i;norm_num at i
 have o:star (l (u:ZMod N))*l (u:ZMod N)=1:=by
  rw[Complex.star_def,wy,Complex.mul_conj,kt,i];norm_num
 have v:l ((u⁻¹:(ZMod N)ˣ):ZMod N)*l (u:ZMod N)=1:=by rw[<-dd,<-Units.val_mul,uz,Units.val_one,map_one]
 exact mul_right_cancel₀ z (o.trans v.symm)
lemma q6l {N:ℕ} [NeZero N] (i:DirichletCharacter ℂ N) (x:ZMod N) :star (i x)=i⁻¹ x:=by{
by_cases z:IsUnit x
. obtain ⟨u,rfl⟩:=z;have h1:star (i (u:ZMod N))=i ((u⁻¹:(ZMod N)ˣ):ZMod N):=qds i u
  have h2:i⁻¹ (u:ZMod N)*i (u:ZMod N)=1:=by
   have l:(i⁻¹*i) (u:ZMod N)=(1:DirichletCharacter ℂ N) (u:ZMod N):=(by rw[uz]);rw[MulChar.mul_apply,MulChar.one_apply u.isUnit] at l;exact l
  have o:i ((u⁻¹:(ZMod N)ˣ):ZMod N)*i (u:ZMod N)=1:=(by rw[<-dd,<-Units.val_mul,uz,Units.val_one,map_one]);have v:i (u:ZMod N)≠0:=(by intro h0;rw[h0,zk] at o;exact zero_ne_one o);rw[h1];exact mul_right_cancel₀ v (o.trans h2.symm)
. rw[r7 i z,r7 i⁻¹ z,star_zero]}
lemma q7h {N:ℕ} [NeZero N] (u v:(ZMod N)ˣ) :(∑ χ:DirichletCharacter ℂ N,star (χ (u:ZMod N))*χ (v:ZMod N))=if u=v then (N.totient:ℂ) else 0:=by
 have l:(∑ χ:DirichletCharacter ℂ N,star (χ (u:ZMod N))*χ (v:ZMod N))=∑ χ:DirichletCharacter ℂ N,χ ((u:ZMod N)⁻¹)*χ (v:ZMod N):=by
  refine q6 rfl fun χ _=>?_;rw[qds,ZMod.inv_coe_unit]
 rw[l,e5 ℂ u.isUnit];have i:(u:ZMod N)=(v:ZMod N)<->u=v:=Units.ext_iff.symm;simp only[i]
private lemma qij {p:ℕ} (o:vm p) :∀ s:Finset ℕ,p ∣ ∏ r∈s,r->∃ r∈s,p ∣ r:=by{
intro s
induction s using z5 with
| empty=>
 intro h;rw[na] at h;exact False.elim (o.not_dvd_one h)
| @insert r s hr ih=>
 intro h;rw[zm hr] at h
 rcases o.dvd_mul.mp h with h1 | h2
 . exact ⟨r,vo r s,h1⟩
 . obtain ⟨v,l,i⟩:=ih h2;exact ⟨v,qv l,i⟩}
lemma q36 (q h:ℕ) [NeZero q] [NeZero h] :Function.Surjective (ZMod.unitsMap (v6 q h)):=by{
intro u;let a:ℕ:=u.val.val
have h3:a.Coprime q:=by
 have hu:IsUnit (a:ZMod q):=by simp[a]
 exact (ya a q).mp hu
let P:ℕ:=∏ p∈(q*h).primeFactors.filter (fun p=>¬ (p ∣ q)/\¬ (p ∣ a)),p;let b:ℕ:=a+q*P
have h4:b.Coprime (q*h):=by{
rw[ci];by_contra hne;obtain ⟨p,i,o⟩:=Nat.exists_prime_and_dvd hne;have h2:p ∣ b:=o.trans (g5 b (q*h));have ha:p ∣ q*h:=o.trans (yp b (q*h));have h6:p∈(q*h).primeFactors:=gu.mpr ⟨i,ha,gw (NeZero.ne q) (NeZero.ne h)⟩
by_cases h8:p ∣ q
. have l:p ∣ q*P:=h8.trans (v6 q P);have h1:p ∣ a:=(e3 l).mp h2;exact i.not_dvd_one (h3 ▸ bo h1 h8)
. by_cases h7:p ∣ a
  . have l:p ∣ q*P:=(am h7).mp h2;have h0:p ∣ P:=(i.dvd_mul.mp l).resolve_left h8;obtain ⟨r,h9,hd⟩:=qij i _ h0;have v:=q4.mp h9;have z:vm r:=(gu.mp v.1).1;have hb:p=r:=(z.eq_one_or_self_of_dvd p hd).resolve_left i.ne_one;subst hb;exact v.2.2 h7
  . have h5:p∈(q*h).primeFactors.filter (fun r=>¬ (r ∣ q)/\¬ (r ∣ a)):=q4.mpr ⟨h6,h8,h7⟩;have h0:p ∣ P:=vr (fun r=>r) h5;have l:p ∣ q*P:=h0.trans (gz P q);have h1:p ∣ a:=(e3 l).mp h2;exact h7 h1}
refine ⟨ZMod.unitOfCoprime b h4,?_⟩;apply Units.ext;rw[ZMod.unitsMap_val,ZMod.coe_unitOfCoprime,iw (v6 q h)];dsimp[b];push_cast;simp[a]}
def qc2 (q h:ℕ) [NeZero q] [NeZero h]:Subgroup (ZMod (q*h))ˣ:=(ZMod.unitsMap (v6 q h)).ker
lemma qjb (q h:ℕ) [NeZero q] [NeZero h] :Function.Injective (fun ξ:DirichletCharacter ℂ q=>qj (v6 q h) ξ):=by
 intro i l o;ext u;obtain ⟨z,v⟩:=q36 q h u;have h1:i (u:ZMod q)=(qj (v6 q h) i) (z:ZMod (q*h)):=by rw[<-v,ZMod.unitsMap_val,<-ft]
 have h2:l (u:ZMod q)=(qj (v6 q h) l) (z:ZMod (q*h)):=by rw[<-v,ZMod.unitsMap_val,<-ft]
 dsimp only at o;rw[h1,h2,o]
lemma qdt (q h:ℕ) [NeZero q] [NeZero h]
  (ψ:DirichletCharacter ℂ (q*h))
  (z:∀ r∈qc2 q h,ψ (r:ZMod (q*h))=1) :
  ∃ ξ:DirichletCharacter ℂ q,qj (v6 q h) ξ=ψ:=by
 let f:(ZMod q)ˣ →* ℂˣ:=
  { toFun:=fun u=>
     let i:=y8 (q36 q h u)
     ψ.toUnitHom i
    map_one':=by{
let i:=y8 (q36 q h 1);have h1:i∈qc2 q h:=wp (q36 q h 1);apply Units.ext;simpa[MulChar.toUnitHom] using z i h1}
    map_mul':=fun u v=>by
     let i:=y8 (q36 q h u);let v1:=y8 (q36 q h v);let w:=y8 (q36 q h (u*v));have h1:ZMod.unitsMap (v6 q h) i=u:=wp (q36 q h u);have h3:ZMod.unitsMap (v6 q h) v1=v:=wp (q36 q h v);have hw:ZMod.unitsMap (v6 q h) w=u*v:=wp (q36 q h (u*v))
     have l:w*(i*v1)⁻¹∈qc2 q h:=by{
show ZMod.unitsMap (v6 q h) (w*(i*v1)⁻¹)=1
rw[dd,map_inv,dd,hw,h1,h3,mul_inv_cancel]}
     have h0:ψ ((w*(i*v1)⁻¹:(ZMod (q*h))ˣ):ZMod (q*h))=1:=z _ l;apply Units.ext;change ψ (w:ZMod (q*h))=ψ (i:ZMod (q*h))*ψ (v1:ZMod (q*h));have o:(w:ZMod (q*h))=((w*(i*v1)⁻¹:(ZMod (q*h))ˣ):ZMod (q*h))*((i:ZMod (q*h))*(v1:ZMod (q*h))):=(by rw[<-Units.val_mul,<-Units.val_mul,inv_mul_cancel_right])
     rw[o,dd,h0,zf,dd] }
 let ξ:DirichletCharacter ℂ q:=MulChar.ofUnitHom f;refine ⟨ξ,?_⟩;ext i;let u:=ZMod.unitsMap (v6 q h) i;rw[ft,<-ZMod.unitsMap_val];change ξ (u:ZMod q)=ψ (i:ZMod (q*h));rw[show ξ (u:ZMod q)=(f u:ℂ) from MulChar.ofUnitHom_coe f u];let w:=y8 (q36 q h u);have hw:ZMod.unitsMap (v6 q h) w=u:=wp (q36 q h u)
 have l:w*i⁻¹∈qc2 q h:=by
  show ZMod.unitsMap (v6 q h) (w*i⁻¹)=1
  rw[dd,map_inv,hw,mul_inv_cancel]
 have h0:ψ ((w*i⁻¹:(ZMod (q*h))ˣ):ZMod (q*h))=1:=z _ l;change ψ (w:ZMod (q*h))=ψ (i:ZMod (q*h));have o:(w:ZMod (q*h))=((w*i⁻¹:(ZMod (q*h))ˣ):ZMod (q*h))*(i:ZMod (q*h)):=by rw[<-Units.val_mul,inv_mul_cancel_right]
 rw[o,dd,h0,zf]
def q51 (q h:ℕ) (j:ℤ) (U V:ℕ):ℂ:=if (h:ℤ) ∣ ((U:ℤ)-(V:ℤ)) then q2h ((j:ℝ)*(((U:ℤ)-(V:ℤ):ℤ):ℝ)/((q*h:ℕ):ℝ))
 else 0
lemma ql9 {q h:ℕ} [NeZero q] [NeZero h] (j:ℤ)
   {U U' V V':ℕ}
   (hU:(U:ZMod (q*h))=(U':ZMod (q*h)))
   (hV:(V:ZMod (q*h))=(V':ZMod (q*h))) :
   q51 q h j U V=q51 q h j U' V':=by
 have v:(0:ℝ)<((q*h:ℕ):ℝ):=by exact_mod_cast z6 (gw (NeZero.ne q) (NeZero.ne h))
 have l:(((U:ℤ)-(V:ℤ):ℤ):ZMod (q*h))=(((U':ℤ)-(V':ℤ):ℤ):ZMod (q*h)):=by push_cast;rw[hU,hV]
 have o:((q*h:ℕ):ℤ) ∣ (((U:ℤ)-(V:ℤ))-((U':ℤ)-(V':ℤ))):=by
   rw[<-ze];push_cast;exact mz.mpr (by simpa using l)
 obtain ⟨m,hm⟩:=o
 have i:(h:ℤ) ∣ (((U:ℤ)-(V:ℤ))-((U':ℤ)-(V':ℤ))):=by
   refine ⟨(q:ℤ)*m,?_⟩;rw[hm];push_cast;ring
 have h0:((h:ℤ) ∣ ((U:ℤ)-(V:ℤ)))<->((h:ℤ) ∣ ((U':ℤ)-(V':ℤ))):=by{
constructor <;> intro hd
. have : (h:ℤ) ∣ (((U:ℤ)-(V:ℤ))-(((U:ℤ)-(V:ℤ))-((U':ℤ)-(V':ℤ)))):=dvd_sub hd i;simpa using this
. have : (h:ℤ) ∣ (((U':ℤ)-(V':ℤ))+(((U:ℤ)-(V:ℤ))-((U':ℤ)-(V':ℤ)))):=dvd_add hd i;simpa using this}
 unfold q51
 by_cases hd:(h:ℤ) ∣ ((U:ℤ)-(V:ℤ))
 {
have h1:(h:ℤ) ∣ ((U':ℤ)-(V':ℤ)):=h0.mp hd;rw[v8 hd,v8 h1]
have h2:((j:ℝ)*(((U:ℤ)-(V:ℤ):ℤ):ℝ)/((q*h:ℕ):ℝ))=((j:ℝ)*(((U':ℤ)-(V':ℤ):ℤ):ℝ)/((q*h:ℕ):ℝ))+((j*m:ℤ):ℝ):=by
 have h3:(((U:ℤ)-(V:ℤ):ℤ):ℝ)-(((U':ℤ)-(V':ℤ):ℤ):ℝ)=((q*h:ℕ):ℝ)*(m:ℝ):=(by exact_mod_cast hm);have z:((q*h:ℕ):ℝ)≠0:=v.ne';field_simp [z];push_cast at h3 ⊢;linear_combination (j:ℝ)*h3
rw[h2,qjc]}
 . have h1:¬ ((h:ℤ) ∣ ((U':ℤ)-(V':ℤ))):=fun h'=>hd (h0.mpr h');rw[qu hd,qu h1]
def q2y (q h:ℕ) [NeZero q] [NeZero h] (j:ℤ)
  (u v:(ZMod (q*h))ˣ):ℂ:=
 q51 q h j u.val.val v.val.val
lemma qoc {q h:ℕ} [NeZero q] [NeZero h] (j:ℤ)
  {U V:ℕ} (i:U.Coprime (q*h)) (l:V.Coprime (q*h)) :
  q51 q h j U V=q2y q h j (ZMod.unitOfCoprime U i) (ZMod.unitOfCoprime V l):=by
 unfold q2y;refine ql9 j ?_ ?_
 . rw[yl,ZMod.coe_unitOfCoprime]
 . rw[yl,ZMod.coe_unitOfCoprime]
lemma qka (q h:ℕ) [NeZero q] [NeZero h] (j:ℤ)
   {r:(ZMod (q*h))ˣ} (hr:r∈qc2 q h) (u v:(ZMod (q*h))ˣ) :
   q2y q h j (r*u) (r*v)=q2y q h j u v:=by
 have h0:(0:ℝ)<((q*h:ℕ):ℝ):=by exact_mod_cast z6 (gw (NeZero.ne q) (NeZero.ne h))
 let R:ℕ:=r.val.val;let U:ℕ:=u.val.val;let V:ℕ:=v.val.val;have he:((r*u).val.val:ZMod (q*h))=((R*U:ℕ):ZMod (q*h)):=by rw[yl,Units.val_mul,zj,yl,yl]
 have hf:((r*v).val.val:ZMod (q*h))=((R*V:ℕ):ZMod (q*h)):=by rw[yl,Units.val_mul,zj,yl,yl]
 change q51 q h j (r*u).val.val (r*v).val.val=q51 q h j U V;rw[ql9 j he hf]
 have i:R.Coprime (q*h):=by
   have hu:IsUnit (R:ZMod (q*h)):=(by simp[R]);exact (ya R (q*h)).mp hu
 have l:R.Coprime h:=(db.mp i).2
 have o:(q:ℤ) ∣ ((R:ℤ)-1):=by{
rw[<-ze];have h1:ZMod.unitsMap (v6 q h) r=1:=hr
have h2:(yr (v6 q h) (ZMod q)) (r:ZMod (q*h))=1:=by
 have hv:=(ZMod.unitsMap_val (v6 q h) r).symm;rw[h1,Units.val_one] at hv;rw[ZMod.castHom_apply];exact hv
have h3:(R:ZMod q)=1:=by
 rw[<-iw (v6 q h),yl];exact h2
push_cast;exact mz.mpr h3}
 have z:((R*U:ℕ):ℤ)-((R*V:ℕ):ℤ)=(R:ℤ)*((U:ℤ)-(V:ℤ)):=by push_cast;ring
 have h6:((h:ℤ) ∣ (((R*U:ℕ):ℤ)-((R*V:ℕ):ℤ)))<->((h:ℤ) ∣ ((U:ℤ)-(V:ℤ))):=by{
rw[z];constructor
. intro hd;have h7:IsCoprime (h:ℤ) (R:ℤ):=(by exact_mod_cast l.symm.isCoprime);exact h7.dvd_of_dvd_mul_left hd
. intro hd;exact yb hd (R:ℤ)}
 unfold q51
 by_cases hd:(h:ℤ) ∣ ((U:ℤ)-(V:ℤ))
 {
have h8:(h:ℤ) ∣ (((R*U:ℕ):ℤ)-((R*V:ℕ):ℤ)):=h6.mpr hd;rw[v8 h8,v8 hd];obtain ⟨k1,hg⟩:=o;obtain ⟨k2,hi⟩:=hd
have h9:(((R*U:ℕ):ℤ)-((R*V:ℕ):ℤ))-((U:ℤ)-(V:ℤ))=((q*h:ℕ):ℤ)*(k1*k2):=by
 have : ((R*U:ℕ):ℤ)-((R*V:ℕ):ℤ)-((U:ℤ)-(V:ℤ))=
  ((R:ℤ)-1)*((U:ℤ)-(V:ℤ)):=by push_cast;ring
 rw[this,hg,hi];push_cast;ring
have ha:((j:ℝ)*((((R*U:ℕ):ℤ)-((R*V:ℕ):ℤ):ℤ):ℝ)/((q*h:ℕ):ℝ))=((j:ℝ)*(((U:ℤ)-(V:ℤ):ℤ):ℝ)/((q*h:ℕ):ℝ))+((j*(k1*k2):ℤ):ℝ):=by
 have h5:((((R*U:ℕ):ℤ)-((R*V:ℕ):ℤ):ℤ):ℝ) - (((U:ℤ)-(V:ℤ):ℤ):ℝ)=((q*h:ℕ):ℝ)*((k1*k2:ℤ):ℝ):=(by exact_mod_cast h9);have h4:((q*h:ℕ):ℝ)≠0:=h0.ne';field_simp [h4];push_cast;have hb:=qt ((j:ℝ)*·) h5;push_cast at hb;linarith
rw[ha,qjc]}
 . have h8:¬ ((h:ℤ) ∣ (((R*U:ℕ):ℤ)-((R*V:ℕ):ℤ))):=fun h'=>hd (h6.mp h');rw[qu h8,qu hd]
def q4p (q h:ℕ) [NeZero q] [NeZero h] (j:ℤ)
  (χ:DirichletCharacter ℂ (q*h)) (ξ:DirichletCharacter ℂ q):ℂ:=
 (((q*h).totient:ℂ)^2)⁻¹*∑ u:(ZMod (q*h))ˣ,∑ v:(ZMod (q*h))ˣ,q2y q h j u v*star (χ (u:ZMod (q*h)))*(χ*qj (v6 q h) ξ) (v:ZMod (q*h))
lemma qjt (q h:ℕ) [NeZero q] [NeZero h] (j:ℤ)
   {U V:ℕ} (hU:U.Coprime (q*h)) (hV:V.Coprime (q*h)) :
   q51 q h j U V=∑ χ:DirichletCharacter ℂ (q*h),∑ ξ:DirichletCharacter ℂ q,q4p q h j χ ξ*χ (U:ZMod (q*h))*star ((χ*qj (v6 q h) ξ) (V:ZMod (q*h))):=by
 have:NeZero (q*h):=⟨gw (NeZero.ne q) (NeZero.ne h)⟩
 let u0:(ZMod (q*h))ˣ:=ZMod.unitOfCoprime U hU;let v0:(ZMod (q*h))ˣ:=ZMod.unitOfCoprime V hV;have h6:(U:ZMod (q*h))=(u0:ZMod (q*h)):=(ZMod.coe_unitOfCoprime U hU).symm;have hV_eq:(V:ZMod (q*h))=(v0:ZMod (q*h)):=(ZMod.coe_unitOfCoprime V hV).symm;rw[qoc j hU hV,h6,hV_eq];have z:((q*h).totient:ℂ)≠0:=by exact_mod_cast (m6.mpr (z6 (NeZero.ne (q*h)))).ne'
 let fhat (χ ψ:DirichletCharacter ℂ (q*h)):ℂ:=(((q*h).totient:ℂ)^2)⁻¹*∑ u:(ZMod (q*h))ˣ,∑ v:(ZMod (q*h))ˣ,q2y q h j u v*star (χ (u:ZMod (q*h)))*(χ*ψ) (v:ZMod (q*h))
 have h7 :q2y q h j u0 v0=∑ χ:DirichletCharacter ℂ (q*h),∑ ψ:DirichletCharacter ℂ (q*h),fhat χ ψ*χ (u0:ZMod (q*h))*star ((χ*ψ) (v0:ZMod (q*h))):=by{
have o :(∑ χ:DirichletCharacter ℂ (q*h),∑ ψ:DirichletCharacter ℂ (q*h),fhat χ ψ*χ (u0:ZMod (q*h))*star ((χ*ψ) (v0:ZMod (q*h))))=(((q*h).totient:ℂ)^2)⁻¹*∑ u:(ZMod (q*h))ˣ,∑ v:(ZMod (q*h))ˣ,q2y q h j u v*(∑ χ:DirichletCharacter ℂ (q*h),star (χ (u:ZMod (q*h)))*χ (u0:ZMod (q*h)))*(∑ χ₂:DirichletCharacter ℂ (q*h),star (χ₂ (v0:ZMod (q*h)))*χ₂ (v:ZMod (q*h))):=by{
have h3:∀ χ:DirichletCharacter ℂ (q*h),(∑ ψ:DirichletCharacter ℂ (q*h),fhat χ ψ*χ (u0:ZMod (q*h))*star ((χ*ψ) (v0:ZMod (q*h))))=∑ χ₂:DirichletCharacter ℂ (q*h),(((q*h).totient:ℂ)^2)⁻¹*(∑ u:(ZMod (q*h))ˣ,∑ v:(ZMod (q*h))ˣ,q2y q h j u v*(star (χ (u:ZMod (q*h)))*χ (u0:ZMod (q*h)))*(star (χ₂ (v0:ZMod (q*h)))*χ₂ (v:ZMod (q*h)))):=by
  intro χ;refine ry (Equiv.mulLeft χ) _ _ fun ψ=>?_;dsimp[fhat];simp only[qd,vj];refine q6 rfl fun u _=>q6 rfl fun v _=>?_;ring
simp_rw[h3];simp_rw[<-qd];congr 1
calc
  (∑ χ:DirichletCharacter ℂ (q*h),∑ χ₂:DirichletCharacter ℂ (q*h),∑ u:(ZMod (q*h))ˣ,∑ v:(ZMod (q*h))ˣ,q2y q h j u v*(star (χ (u:ZMod (q*h)))*χ (u0:ZMod (q*h)))*(star (χ₂ (v0:ZMod (q*h)))*χ₂ (v:ZMod (q*h))))
   = ∑ u:(ZMod (q*h))ˣ,∑ v:(ZMod (q*h))ˣ,∑ χ:DirichletCharacter ℂ (q*h),∑ χ₂:DirichletCharacter ℂ (q*h),q2y q h j u v*(star (χ (u:ZMod (q*h)))*χ (u0:ZMod (q*h)))*(star (χ₂ (v0:ZMod (q*h)))*χ₂ (v:ZMod (q*h))):=by{
trans ∑ χ:DirichletCharacter ℂ (q*h),∑ u:(ZMod (q*h))ˣ,∑ v:(ZMod (q*h))ˣ,∑ χ₂:DirichletCharacter ℂ (q*h),q2y q h j u v*(star (χ (u:ZMod (q*h)))*χ (u0:ZMod (q*h)))*(star (χ₂ (v0:ZMod (q*h)))*χ₂ (v:ZMod (q*h)))
. refine q6 rfl fun χ _=>?_;rw[qo];refine q6 rfl fun u _=>?_;rw[qo]
. rw[qo];refine q6 rfl fun u _=>?_;rw[qo]}
  _ = ∑ u:(ZMod (q*h))ˣ,∑ v:(ZMod (q*h))ˣ,q2y q h j u v*(∑ χ:DirichletCharacter ℂ (q*h),star (χ (u:ZMod (q*h)))*χ (u0:ZMod (q*h)))*(∑ χ₂:DirichletCharacter ℂ (q*h),star (χ₂ (v0:ZMod (q*h)))*χ₂ (v:ZMod (q*h))):=by{
refine q6 rfl fun u _=>q6 rfl fun v _=>?_;trans ∑ χ:DirichletCharacter ℂ (q*h),(q2y q h j u v*(star (χ (u:ZMod (q*h)))*χ (u0:ZMod (q*h))))*∑ χ₂:DirichletCharacter ℂ (q*h),star (χ₂ (v0:ZMod (q*h)))*χ₂ (v:ZMod (q*h))
. refine q6 rfl fun χ _=>(qd _ _ _).symm
. rw[<-vj,<-qd]}}
rw[o];simp_rw[q7h]
have l :(∑ u:(ZMod (q*h))ˣ,∑ v:(ZMod (q*h))ˣ,q2y q h j u v*(if u=u0 then ((q*h).totient:ℂ) else 0)*(if v0=v then ((q*h).totient:ℂ) else 0))=q2y q h j u0 v0*((q*h).totient:ℂ)^2:=by{
rw[yo u0]
. rw[yo v0]
  . simp[sq,w8]
  . intro v _ hv;simp[Ne.symm hv]
  . intro h;exact cy (qe v0) h
. intro u _ hu;refine qx fun v _=>?_;simp[hu]
. intro h;exact cy (qe u0) h}
rw[l];field_simp [z]}
 have h0:∀ (χ ψ:DirichletCharacter ℂ (q*h)),(∃ r∈qc2 q h,ψ (r:ZMod (q*h))≠1)->fhat χ ψ=0:=by{
intro χ ψ ⟨r,hr,hψr⟩
have h4:fhat χ ψ=ψ (r:ZMod (q*h))*fhat χ ψ:=by{
dsimp only[fhat];rw[n3];congr 1;rw[qd];refine (ry (Equiv.mulLeft r) _ _ fun u=>?_).symm;rw[qd];refine ry (Equiv.mulLeft r) _ _ fun v=>?_;simp only[Equiv.coe_mulLeft];rw[qka q h j hr u v]
have hb:star (χ (r:ZMod (q*h)))*χ (r:ZMod (q*h))=1:=by
  rw[Complex.star_def,wy,Complex.mul_conj,kt,q75 χ r];norm_num
have h1:star (χ ((r*u:(ZMod (q*h))ˣ):ZMod (q*h)))=star (χ (r:ZMod (q*h)))*star (χ (u:ZMod (q*h))):=(by rw[Units.val_mul,dd,star_mul']);have h2:(χ*ψ) ((r*v:(ZMod (q*h))ˣ):ZMod (q*h))=χ (r:ZMod (q*h))*ψ (r:ZMod (q*h))*(χ*ψ) (v:ZMod (q*h)):=(by rw[Units.val_mul,dd,MulChar.mul_apply]);rw[h1,h2]
calc
  ψ (r:ZMod (q*h))*(q2y q h j u v*star (χ (u:ZMod (q*h)))*(χ*ψ) (v:ZMod (q*h)))
   = (star (χ (r:ZMod (q*h)))*χ (r:ZMod (q*h)))*(ψ (r:ZMod (q*h))*(q2y q h j u v*star (χ (u:ZMod (q*h)))*
     (χ*ψ) (v:ZMod (q*h)))):=by rw[hb,zf]
  _ = q2y q h j u v*(star (χ (r:ZMod (q*h)))*star (χ (u:ZMod (q*h))))*
    (χ (r:ZMod (q*h))*ψ (r:ZMod (q*h))*(χ*ψ) (v:ZMod (q*h))):=by ring}
have ha:(1 - ψ (r:ZMod (q*h)))*fhat χ ψ=0:=(by linear_combination h4);have h9:1 - ψ (r:ZMod (q*h))≠0:=sd.mpr (Ne.symm hψr);exact (ly.mp ha).resolve_left h9}
 rw[h7];refine q6 rfl fun χ _=>?_;let hd:DirichletCharacter ℂ q->DirichletCharacter ℂ (q*h):=qj (v6 q h);rw[<-bj (s₁:=qa.image hd) (Finset.subset_univ _)]
 . rw[ba (fun a _ b _ hab=>qjb q h hab)];rfl
 {
intro ψ _ h5
have i:¬ (∀ r∈qc2 q h,ψ (r:ZMod (q*h))=1):=by
 intro h8;obtain ⟨ξ,hg⟩:=qdt q h ψ h8;exact h5 (vl.mpr ⟨ξ,qe ξ,hg⟩)
push Not at i;rw[h0 χ ψ i,zn,zn]}
lemma qh6 (q h:ℕ) [NeZero q] [NeZero h] (j:ℤ)
  (χ:DirichletCharacter ℂ (q*h)) (ξ:DirichletCharacter ℂ q) :
  ‖q4p q h j χ ξ‖<=(q:ℝ)/((q*h).totient:ℝ):=by
 have:NeZero (q*h):=⟨gw (NeZero.ne q) (NeZero.ne h)⟩
 have z:(0:ℝ)<((q*h).totient:ℝ):=by exact_mod_cast m6.mpr (z6 (NeZero.ne (q*h)))
 have he:0< q*h:=z6 (NeZero.ne (q*h));have hh_pos:0< h:=z6 (NeZero.ne h)
 have o:∀ u:(ZMod (q*h))ˣ,((qa.filter fun v:(ZMod (q*h))ˣ=>(h:ℤ) ∣ ((u.val.val:ℤ)-(v.val.val:ℤ))).card:ℝ)<=(q:ℝ):=by{
intro u
suffices hle:(qa.filter fun v:(ZMod (q*h))ˣ=>(h:ℤ) ∣ ((u.val.val:ℤ)-(v.val.val:ℤ))).card<=q by
 exact_mod_cast hle
let f:(ZMod (q*h))ˣ->Fin q:=fun v=>⟨v.val.val/h,Nat.div_lt_of_lt_mul (by
  have hl:v.val.val< q*h:=ZMod.val_lt v.val
  linarith [wy q h])⟩
have hb:ko f (qa.filter fun v:(ZMod (q*h))ˣ=>(h:ℤ) ∣ ((u.val.val:ℤ)-(v.val.val:ℤ))):=by{
intro i h9 l ha heq;have h7:(h:ℤ) ∣ ((u.val.val:ℤ)-(i.val.val:ℤ)):=(q4.mp h9).2;have h8:(h:ℤ) ∣ ((u.val.val:ℤ)-(l.val.val:ℤ)):=(q4.mp ha).2;have h0:i.val.val/h=l.val.val/h:=qt Fin.val heq
have h1:i.val.val % h=l.val.val % h:=by{
have hf:(h:ℤ) ∣ ((i.val.val:ℤ)-(l.val.val:ℤ)):=by
 have : (i.val.val:ℤ)-(l.val.val:ℤ)=
   ((u.val.val:ℤ)-(l.val.val:ℤ))-((u.val.val:ℤ)-(i.val.val:ℤ)):=by ring
 rw[this];exact dvd_sub h8 h7
have h6:(i.val.val:ZMod h)=(l.val.val:ZMod h):=by
 have hz:(((i.val.val:ℤ)-(l.val.val:ℤ):ℤ):ZMod h)=0:=(ze _ h).mpr hf;push_cast at hz;exact mz.mp hz
exact (r5 i.val.val l.val.val h).mp h6}
have h3:i.val.val=l.val.val:=(by rw[<-dp i.val.val h,<-dp l.val.val h,h0,h1]);apply Units.ext;exact ZMod.val_injective (q*h) h3}
have h5:=zy f (fun _ _=>qe _) hb;simpa using h5}
 unfold q4p;rw[vn,norm_inv,sc,bh]
 have h2 :‖∑ u:(ZMod (q*h))ˣ,∑ v:(ZMod (q*h))ˣ,q2y q h j u v*star (χ (u:ZMod (q*h)))*(χ*qj (v6 q h) ξ) (v:ZMod (q*h))‖<=((q*h).totient:ℝ)*(q:ℝ):=by{
calc
 _ <=∑ u:(ZMod (q*h))ˣ,‖∑ v:(ZMod (q*h))ˣ,q2y q h j u v*star (χ (u:ZMod (q*h)))*(χ*qj (v6 q h) ξ) (v:ZMod (q*h))‖:=zh _ _
 _ <=∑ u:(ZMod (q*h))ˣ,(q:ℝ):=by{
refine qc fun u _=>?_
calc
 _ <=∑ v:(ZMod (q*h))ˣ,‖q2y q h j u v*star (χ (u:ZMod (q*h)))*(χ*qj (v6 q h) ξ) (v:ZMod (q*h))‖:=zh _ _
 _ <=∑ v:(ZMod (q*h))ˣ,if (h:ℤ) ∣ ((u.val.val:ℤ)-(v.val.val:ℤ)) then (1:ℝ) else 0:=by{
refine qc fun v _=>?_;unfold q2y q51
by_cases hd:(h:ℤ) ∣ ((u.val.val:ℤ)-(v.val.val:ℤ))
. rw[v8 hd,v8 hd,vn,vn,qhx,norm_star,q75 χ u,q75 _ v];norm_num
. rw[qu hd,qu hd];simp}
 _ = ((qa.filter fun v:(ZMod (q*h))ˣ=>(h:ℤ) ∣ ((u.val.val:ℤ)-(v.val.val:ℤ))).card:ℝ):=by rw[ax]
 _ <=(q:ℝ):=o u}
 _ = ((q*h).totient:ℝ)*(q:ℝ):=by rw[qz,wj,tu,w4]}
 calc
  (((q*h).totient:ℝ)^2)⁻¹*‖∑ u:(ZMod (q*h))ˣ,∑ v:(ZMod (q*h))ˣ,q2y q h j u v*star (χ (u:ZMod (q*h)))*(χ*qj (v6 q h) ξ) (v:ZMod (q*h))‖
    <= (((q*h).totient:ℝ)^2)⁻¹*(((q*h).totient:ℝ)*(q:ℝ)):=
     q5 h2 (by positivity)
  _ = (q:ℝ)/((q*h).totient:ℝ):=by{
have hi:((q*h).totient:ℝ)≠0:=z.ne';field_simp [hi]}
def q2t (q:ℕ) [NeZero q] (j:ℤ) (ψ:DirichletCharacter ℂ q):ℂ:=(q.totient:ℂ)⁻¹*∑ u:(ZMod q)ˣ,q2h ((j:ℝ)*(u.val.val:ℝ)/(q:ℝ))*star (ψ (u:ZMod q))
lemma qan (q:ℕ) [NeZero q] (j:ℤ)
  (ψ:DirichletCharacter ℂ q):‖q2t q j ψ‖<=1:=by
 have i:(0:ℝ)<(q.totient:ℝ):=by exact_mod_cast m6.mpr (z6 (NeZero.ne q))
 unfold q2t;rw[vn,norm_inv,bh]
 calc
  (q.totient:ℝ)⁻¹*‖∑ u:(ZMod q)ˣ,q2h ((j:ℝ)*(u.val.val:ℝ)/(q:ℝ))*star (ψ (u:ZMod q))‖
   <= (q.totient:ℝ)⁻¹*∑ u:(ZMod q)ˣ,‖q2h ((j:ℝ)*(u.val.val:ℝ)/(q:ℝ))*star (ψ (u:ZMod q))‖:=
    q5 (zh _ _) (by positivity)
  _ = (q.totient:ℝ)⁻¹*∑ _u:(ZMod q)ˣ,(1:ℝ):=by
    congr 1;refine q6 rfl fun u _=>?_;rw[vn,qhx,norm_star,q75 ψ u,wh]
  _ = 1:=by rw[qz,wj,tu,w4,wh,fj i.ne']
lemma qau (q:ℕ) [NeZero q] (j:ℤ)
  {a:ℕ} (ha:a.Coprime q) :
  q2h ((j:ℝ)*(a:ℝ)/(q:ℝ))=∑ ψ:DirichletCharacter ℂ q,q2t q j ψ*ψ (a:ZMod q):=by
 have i:(q.totient:ℂ)≠0:=by exact_mod_cast (m6.mpr (z6 (NeZero.ne q))).ne'
 have z:(q:ℝ)≠0:=by exact_mod_cast NeZero.ne q
 let u0:(ZMod q)ˣ:=ZMod.unitOfCoprime a ha;have o:(a:ZMod q)=(u0:ZMod q):=(ZMod.coe_unitOfCoprime a ha).symm
 have l:q2h ((j:ℝ)*(a:ℝ)/(q:ℝ))=q2h ((j:ℝ)*(u0.val.val:ℝ)/(q:ℝ)):=by{
have v:(a:ZMod q)=(u0.val.val:ZMod q):=by rw[o,yl]
have h2:(q:ℤ) ∣ ((a:ℤ)-(u0.val.val:ℤ)):=by
 rw[<-ze];push_cast;exact mz.mpr v
obtain ⟨m,hm⟩:=h2
have h1:(j:ℝ)*(a:ℝ)/(q:ℝ)=(j:ℝ)*(u0.val.val:ℝ)/(q:ℝ)+((j*m:ℤ):ℝ):=by
 have h3:(a:ℝ)-(u0.val.val:ℝ)=(q:ℝ)*(m:ℝ):=(by exact_mod_cast hm);field_simp [z];push_cast;linarith [qt ((j:ℝ)*·) h3]
rw[h1,qjc]}
 rw[l,o];unfold q2t;simp_rw[w8,<-qd]
 have h0 :(∑ ψ:DirichletCharacter ℂ q,(∑ u:(ZMod q)ˣ,q2h ((j:ℝ)*(u.val.val:ℝ)/(q:ℝ))*star (ψ (u:ZMod q)))*ψ (u0:ZMod q))=∑ u:(ZMod q)ˣ,q2h ((j:ℝ)*(u.val.val:ℝ)/(q:ℝ))*∑ ψ:DirichletCharacter ℂ q,star (ψ (u:ZMod q))*ψ (u0:ZMod q):=by
  simp_rw[vj,w8];rw[qo];refine q6 rfl fun u _=>?_;rw[<-qd]
 rw[h0];simp_rw[q7h];rw[yo u0]
 . simp[];field_simp [i]
 . intro u _ hu;simp[hu]
 . intro h;exact cy (qe u0) h
def q2a (q h:ℕ) [NeZero q] [NeZero h] (j:ℤ)
  (χ:DirichletCharacter ℂ (q*h)) (ξ ψ₁ ψ₂:DirichletCharacter ℂ q):ℂ:=
 q4p q h (-j) χ ξ*q2t q (-j) ψ₁*q2t q j ψ₂⁻¹
lemma qgb (q h:ℕ) [NeZero q] [NeZero h] (j:ℤ)
  (v:DirichletCharacter ℂ (q*h)) (ξ i l:DirichletCharacter ℂ q) :
  ‖q2a q h j v ξ i l‖<=(q:ℝ)/((q*h).totient:ℝ):=by
 unfold q2a;rw[vn,vn];have z:=qh6 q h (-j) v ξ;have h2:=qan q (-j) i;have h3:=qan q j l⁻¹;have o:0<=(q:ℝ)/((q*h).totient:ℝ):=by positivity
 calc
  ‖q4p q h (-j) v ξ‖*‖q2t q (-j) i‖*‖q2t q j l⁻¹‖
   <= ((q:ℝ)/((q*h).totient:ℝ)*1)*1:=
    ql (ql z h2 (v7 _) o) h3 (v7 _) (by positivity)
  _ = (q:ℝ)/((q*h).totient:ℝ):=by ring
lemma qgu (q h:ℕ) [NeZero q] [NeZero h] (j:ℤ)
  {a b m n r s:ℕ}
  (ha:a.Coprime (q*h)) (hb:b.Coprime (q*h))
  (hm:m.Coprime (q*h)) (hn:n.Coprime (q*h))
  (hr:r.Coprime (q*h)) (hs:s.Coprime (q*h)) :
  q51 q h (-j) (b*m*n) (a*r*s)*q2h ((-(j:ℝ))*(b:ℝ)/(q:ℝ))*q2h ((j:ℝ)*(a:ℝ)/(q:ℝ))=∑ ξ:DirichletCharacter ℂ q,∑ ψ₁:DirichletCharacter ℂ q,∑ ψ₂:DirichletCharacter ℂ q,∑ χ:DirichletCharacter ℂ (q*h),q2a q h j χ ξ ψ₁ ψ₂*((χ*qj (v6 q h) ψ₁) (b:ZMod (q*h))*χ (m:ZMod (q*h))*χ (n:ZMod (q*h)))*star ((χ*qj (v6 q h) ξ*qj (v6 q h) ψ₂) (a:ZMod (q*h))*(χ*qj (v6 q h) ξ) (r:ZMod (q*h))*(χ*qj (v6 q h) ξ) (s:ZMod (q*h))):=by
 have:NeZero (q*h):=⟨gw (NeZero.ne q) (NeZero.ne h)⟩
 have hU:(b*m*n).Coprime (q*h):=(hb.mul_left hm).mul_left hn;have hV:(a*r*s).Coprime (q*h):=(ha.mul_left hr).mul_left hs;have l:a.Coprime q:=(db.mp ha).1;have o:b.Coprime q:=(db.mp hb).1;have z:=qjt q h (-j) hU hV
 have h2:q2h ((-(j:ℝ))*(b:ℝ)/(q:ℝ))=∑ ψ₁:DirichletCharacter ℂ q,q2t q (-j) ψ₁*(qj (v6 q h) ψ₁) (b:ZMod (q*h)):=by
  have he:=qau q (-j) o;push_cast at he;rw[he];refine q6 rfl fun ψ₁ _=>?_;congr 1;have i:=q5y (q:=q) (H:=h) ψ₁ b;rw[v8 (db.mp hb).2,wh] at i;exact i.symm
 have h3:q2h ((j:ℝ)*(a:ℝ)/(q:ℝ))=∑ ψ₂:DirichletCharacter ℂ q,q2t q j ψ₂⁻¹*star ((qj (v6 q h) ψ₂) (a:ZMod (q*h))):=by
  rw[qau q j l];refine ry (Equiv.inv (DirichletCharacter ℂ q)) _ _ fun ψ₂=>?_;simp only[Equiv.inv_apply,inv_inv];congr 1;have i:=q5y (q:=q) (H:=h) ψ₂⁻¹ a;rw[v8 (db.mp ha).2,wh] at i;rw[i,q6l,inv_inv]
 rw[z,h2,h3]
 have v :(∑ χ:DirichletCharacter ℂ (q*h),∑ ξ:DirichletCharacter ℂ q,q4p q h (-j) χ ξ*χ ((b*m*n:ℕ):ZMod (q*h))*star ((χ*qj (v6 q h) ξ) ((a*r*s:ℕ):ZMod (q*h))))*(∑ ψ₁:DirichletCharacter ℂ q,q2t q (-j) ψ₁*(qj (v6 q h) ψ₁) (b:ZMod (q*h)))*(∑ ψ₂:DirichletCharacter ℂ q,q2t q j ψ₂⁻¹*star ((qj (v6 q h) ψ₂) (a:ZMod (q*h))))=∑ ξ:DirichletCharacter ℂ q,∑ ψ₁:DirichletCharacter ℂ q,∑ ψ₂:DirichletCharacter ℂ q,∑ χ:DirichletCharacter ℂ (q*h),(q4p q h (-j) χ ξ*χ ((b*m*n:ℕ):ZMod (q*h))*star ((χ*qj (v6 q h) ξ) ((a*r*s:ℕ):ZMod (q*h))))*(q2t q (-j) ψ₁*(qj (v6 q h) ψ₁) (b:ZMod (q*h)))*(q2t q j ψ₂⁻¹*star ((qj (v6 q h) ψ₂) (a:ZMod (q*h)))):=by{
trans ∑ χ:DirichletCharacter ℂ (q*h),∑ ξ:DirichletCharacter ℂ q,∑ ψ₁:DirichletCharacter ℂ q,∑ ψ₂:DirichletCharacter ℂ q,(q4p q h (-j) χ ξ*χ ((b*m*n:ℕ):ZMod (q*h))*star ((χ*qj (v6 q h) ξ) ((a*r*s:ℕ):ZMod (q*h))))*(q2t q (-j) ψ₁*(qj (v6 q h) ψ₁) (b:ZMod (q*h)))*(q2t q j ψ₂⁻¹*star ((qj (v6 q h) ψ₂) (a:ZMod (q*h))))
. rw[vj,vj];refine q6 rfl fun χ _=>?_;rw[vj,vj];refine q6 rfl fun ξ _=>?_;have z:(q4p q h (-j) χ ξ*χ ((b*m*n:ℕ):ZMod (q*h))*star ((χ*qj (v6 q h) ξ) ((a*r*s:ℕ):ZMod (q*h))))*(∑ ψ₁:DirichletCharacter ℂ q,q2t q (-j) ψ₁*(qj (v6 q h) ψ₁) (b:ZMod (q*h)))=∑ ψ₁:DirichletCharacter ℂ q,(q4p q h (-j) χ ξ*χ ((b*m*n:ℕ):ZMod (q*h))*star ((χ*qj (v6 q h) ξ) ((a*r*s:ℕ):ZMod (q*h))))*(q2t q (-j) ψ₁*(qj (v6 q h) ψ₁) (b:ZMod (q*h))):=qd _ _ _;rw[z,vj];refine q6 rfl fun ψ₁ _=>qd _ _ _
. rw[qo];refine q6 rfl fun ξ _=>?_;rw[qo];refine q6 rfl fun ψ₁ _=>?_;rw[qo]}
 rw[v];refine q6 rfl fun ξ _=>q6 rfl fun ψ₁ _=>q6 rfl fun ψ₂ _=>q6 rfl fun χ _=>?_;unfold q2a;have h6:χ ((b*m*n:ℕ):ZMod (q*h))=χ (b:ZMod (q*h))*χ (m:ZMod (q*h))*χ (n:ZMod (q*h)):=by push_cast;simp[dd]
 have h4:(χ*qj (v6 q h) ξ) ((a*r*s:ℕ):ZMod (q*h))=(χ*qj (v6 q h) ξ) (a:ZMod (q*h))*(χ*qj (v6 q h) ξ) (r:ZMod (q*h))*(χ*qj (v6 q h) ξ) (s:ZMod (q*h)):=by push_cast;simp[dd]
 rw[h6,h4];simp only[MulChar.mul_apply,star_mul'];ring
end GroupExpansionModQH
section ElementaryArithBounds
private lemma qjv {ι:Type*} (s:Finset ι) {f g:ι->ℝ}
  (o:∀ i∈s,0<=f i) (l:∀ i∈s,f i<=g i) :
  (∏ i∈s,f i)<=∏ i∈s,g i:=by
 induction s using z5 with
 | empty=>simp
 | @insert a s ha ih=>
  rw[zm ha,zm ha];have z:0<=∏ i∈s,f i:=zt fun i hi=>o i (qv hi);have v:0<=g a:=(o a (vo a s)).trans (l a (vo a s))
  exact ql (l a (vo a s))
   (ih (fun i hi=>o i (qv hi)) (fun i hi=>l i (qv hi))) z v
lemma qc3 {n:ℕ} (_hn:1<=n) :(n:ℝ)<=(n.totient:ℝ)*((n.primeFactors.card:ℝ)+1):=by{
have z:(n.totient:ℝ)=(n:ℝ)*∏ p∈n.primeFactors,(1-(p:ℝ)⁻¹):=by
 have h6:(n.totient:ℚ)=(n:ℚ)*∏ p∈n.primeFactors,(1-(p:ℚ)⁻¹):=x4 n;have hR:=qt (Rat.cast (K:=ℝ)) h6;simpa[j6] using hR
have i:0< ∏ p∈n.primeFactors,(1-(p:ℝ)⁻¹):=by
 refine vp fun p hp=>?_;have he:(2:ℝ)<=(p:ℝ):=by exact_mod_cast (w5 hp).two_le
 have : (p:ℝ)⁻¹<1:=inv_lt_one_of_one_lt₀ (by linarith)
 linarith
let S:=n.primeFactors;let r:=S.card;let e:Fin r ≃o S:=S.orderIsoOfFin rfl
have ha:∀ k:Fin r,k.1+2<=(e k).1:=by{
intro k;obtain ⟨m,hm⟩:=k
induction m with
| zero=>
 exact (w5 (e ⟨0,hm⟩).2).two_le
| succ m ih=>
 have h0:m< r:=Nat.lt_of_succ_lt hm
 have hi:(e ⟨m,h0⟩).1<(e ⟨m+1,hm⟩).1:=
   e.strictMono (show (⟨m,h0⟩:Fin r)< ⟨m+1,hm⟩ by exact Nat.lt_succ_self m)
 have hg:m+2<=(e ⟨m,h0⟩).1:=ih h0;change m+1+2<=(e ⟨m+1,hm⟩).1;omega}
have l:(∏ p∈S,(1-(p:ℝ)⁻¹)⁻¹)<=(r:ℝ)+1:=by{
have h7:(∏ p∈S,(1-(p:ℝ)⁻¹)⁻¹)=∏ k:Fin r,(1-((e k).1:ℝ)⁻¹)⁻¹:=by
 rw[<-rv S (fun p=>(1-(p:ℝ)⁻¹)⁻¹)];exact (Fintype.prod_equiv e.toEquiv _ _ fun _=>rfl).symm
rw[h7]
have h3:(∏ k:Fin r,(1-((e k).1:ℝ)⁻¹)⁻¹)<=∏ k:Fin r,((k.1+2:ℝ)/(k.1+1:ℝ)):=by{
refine qjv qa (fun k _=>?_) (fun k _=>?_)
. have he:(2:ℝ)<=((e k).1:ℝ):=by exact_mod_cast (w5 (e k).2).two_le
  have : ((e k).1:ℝ)⁻¹<1:=inv_lt_one_of_one_lt₀ (by linarith)
  exact fl.mpr (by linarith)
. have hd:((k.1+2:ℕ):ℝ)<=((e k).1:ℝ):=by exact_mod_cast ha k
  push_cast at hd;have h2:(0:ℝ)<((e k).1:ℝ):=(by linarith);have hb:(0:ℝ)<(k.1:ℝ)+1:=(by positivity)
  have h1:(1-((e k).1:ℝ)⁻¹)⁻¹=((e k).1:ℝ)/(((e k).1:ℝ)-1):=by
   have h8:((e k).1:ℝ)-1≠0:=(by linarith);field_simp [h2.ne',h8]
  rw[h1,gs (by linarith) hb]
  nlinarith}
have h4:∀ m:ℕ,(∏ k:Fin m,(((k.1:ℝ)+2)/((k.1:ℝ)+1)))=(m:ℝ)+1:=by{
intro m
induction m with
| zero=>simp
| succ m ih=>
  rw[kx];simp only[Fin.val_castSucc,Fin.val_last];rw[ih];push_cast;have hm:(m:ℝ)+1≠0:=(by positivity);field_simp [hm];ring}
exact h3.trans_eq (h4 r)}
have h1:(∏ p∈S,(1-(p:ℝ)⁻¹))⁻¹=∏ p∈S,(1-(p:ℝ)⁻¹)⁻¹:=by rw[bk]
have v:(∏ p∈S,(1-(p:ℝ)⁻¹))⁻¹<=(r:ℝ)+1:=h1 ▸ l
have h5:(1:ℝ)<=(∏ p∈S,(1-(p:ℝ)⁻¹))*((r:ℝ)+1):=by
 have:=q5 v i.le;rwa[nd i.ne'] at this
calc
 (n:ℝ)=(n:ℝ)*1:=(wh _).symm
 _ <=(n:ℝ)*((∏ p∈S,(1-(p:ℝ)⁻¹))*((r:ℝ)+1)):=q5 h5 (qf n)
 _ = ((n:ℝ)*∏ p∈S,(1-(p:ℝ)⁻¹))*((r:ℝ)+1):=by ring
 _ = (n.totient:ℝ)*((r:ℝ)+1):=by rw[<-z]}
lemma ql2 {n:ℕ} (hn:1<=n) :(n:ℝ)/(2*q3 (n:ℝ)+2)<=(n.totient:ℝ):=by{
have h0:(n.primeFactors.card:ℝ)<=2*q3 (n:ℝ):=by{
have z:2^n.primeFactors.card<=n:=by
 have h1:(∏ _p∈n.primeFactors,(2:ℕ))<=∏ p∈n.primeFactors,p:=co fun p hp=>(w5 hp).two_le;rw[zr] at h1;exact h1.trans (g6 hn (ag n))
have l:(2:ℝ)^n.primeFactors.card<=(n:ℝ):=by exact_mod_cast z
have o:=we (by positivity) l
rw[bf] at o;have h2:(1/2:ℝ)<=q3 2:=by linarith [Real.log_two_gt_d9]
nlinarith [qf (α:=ℝ) n.primeFactors.card]}
have i:(0:ℝ)<2*q3 (n:ℝ)+2:=by
 have v:0<=q3 (n:ℝ):=w7 (by exact_mod_cast hn)
 linarith
rw[vy i]
calc
 (n:ℝ)<=(n.totient:ℝ)*((n.primeFactors.card:ℝ)+1):=qc3 hn
 _ <=(n.totient:ℝ)*(2*q3 (n:ℝ)+2):=
   q5 (by linarith) (qf _)}
lemma qhk {N:ℕ} (hN:1<=N) :(∑ k∈q9 1 N,(1:ℝ)/(k:ℝ))<=1+q3 (N:ℝ):=by{
induction N with
| zero=>omega
| succ m ih=>
 by_cases hm:m=0
 . subst hm;simp
 {
have v:1<=m:=cf.mpr hm
have o:q9 1 (m+1)=insert (m+1) (q9 1 m):=(by ext k;simp only[qk,wz];omega);have z:m+1 ∉ q9 1 m:=(by simp);rw[o,yv z]
have h0:(1:ℝ)/((m+1:ℕ):ℝ)<=q3 ((m+1:ℕ):ℝ)-q3 (m:ℝ):=by{
have l:(0:ℝ)<(m:ℝ):=(by exact_mod_cast v);have i:(0:ℝ)<((m+1:ℕ):ℝ):=(by positivity);rw[<-l5 i.ne' l.ne'];have h1:((m+1:ℕ):ℝ)/(m:ℝ)=(1-1/((m+1:ℕ):ℝ))⁻¹:=(by push_cast;field_simp [l.ne',i.ne'];ring);rw[h1,iu]
have h4:=dm (show (0:ℝ)<1-1/((m+1:ℕ):ℝ) by
 have : 1/((m+1:ℕ):ℝ)<1:=by rw[div_lt_one i];push_cast;linarith
 linarith)
linarith}
linarith [ih v]}}
lemma qf4 {X:ℕ} (hX:1<=X) :(∑ u∈q9 1 X,(u.divisors.card:ℝ)^2)<=(X:ℝ)*(1+q3 (X:ℝ))^3:=by{
have hi :(∑ u∈q9 1 X,(u.divisors.card:ℝ)^2)=∑ d₁∈q9 1 X,∑ d₂∈q9 1 X,(((q9 1 X).filter (fun u=>Nat.lcm d₁ d₂ ∣ u)).card:ℝ):=by{
have h1:∀ u∈q9 1 X,(u.divisors.card:ℝ)^2=∑ d₁∈q9 1 X,∑ d₂∈q9 1 X,if Nat.lcm d₁ d₂ ∣ u then (1:ℝ) else 0:=by{
intro u hu;have h3:0< u:=(qk.mp hu).1;have j2:u<=X:=(qk.mp hu).2
have ji:(u.divisors.card:ℝ)=∑ d∈q9 1 X,if d ∣ u then (1:ℝ) else 0:=by{
rw[ax]
exact_mod_cast qt Finset.card (by
 ext d;simp only[ww,q4,qk];constructor
 . rintro ⟨hd,_⟩;exact ⟨⟨rr hd h3,(g6 h3 hd).trans j2⟩,hd⟩
 . rintro ⟨_,hd⟩
   exact ⟨hd,h3.ne'⟩)}
rw[sq,ji,vj];refine q6 rfl fun d₁ _=>?_;rw[qd];refine q6 rfl fun d₂ _=>?_
by_cases h1:d₁ ∣ u <;> by_cases h2:d₂ ∣ u <;> simp[h1,h2,Nat.lcm_dvd_iff]}
rw[q6 rfl h1,qo];refine q6 rfl fun d₁ _=>?_;rw[qo];refine q6 rfl fun d₂ _=>?_;rw[ax]}
have he:∀ d₁∈q9 1 X,∀ d₂∈q9 1 X,(((q9 1 X).filter (fun u=>Nat.lcm d₁ d₂ ∣ u)).card:ℝ)<=(X:ℝ)*((bl d₁ d₂:ℝ)/((d₁:ℝ)*(d₂:ℝ))):=by{
intro d₁ h5 d₂ h6;have l:0< d₁:=(qk.mp h5).1;have o:0< d₂:=(qk.mp h6).1;let L:=Nat.lcm d₁ d₂;have v:0< L:=Nat.lcm_pos l o
have h8:((q9 1 X).filter (fun u=>L ∣ u)).card<=X/L:=by{
let f:ℕ->ℕ:=fun u=>u/L
have h7:∀ u∈(q9 1 X).filter (fun u=>L ∣ u),f u∈q9 1 (X/L):=by{
intro u hu;have k2:=qk.mp (q4.mp hu).1;have js:=(q4.mp hu).2;refine qk.mpr ⟨?_,du k2.2⟩;obtain ⟨k,hk⟩:=js
have k1:0< k:=by
 by_contra h0;push Not at h0;have : k=0:=(by omega);rw[this,zk] at hk;omega
rw[show f u=k by dsimp[f];rw[hk,fd _ v]]
exact k1}
have hj:ko f ((q9 1 X).filter (fun u=>L ∣ u)):=by
 intro u1 ja u2 jb heq;have h1:=vd (q4.mp ja).2;have h2:=vd (q4.mp jb).2;dsimp[f] at heq;rw[<-h1,<-h2,heq]
have hc:=zy f h7 hj;simpa[m3] using hc}
have hf:((X/L:ℕ):ℝ)<=(X:ℝ)/(L:ℝ):=by
 rw[wd (by exact_mod_cast v)]
 exact_mod_cast fq X L
have h9:(bl d₁ d₂:ℝ)*(L:ℝ)=(d₁:ℝ)*(d₂:ℝ):=by exact_mod_cast Nat.gcd_mul_lcm d₁ d₂
calc
 (((q9 1 X).filter (fun u=>L ∣ u)).card:ℝ)<=((X/L:ℕ):ℝ):=by exact_mod_cast h8
 _ <=(X:ℝ)/(L:ℝ):=hf
 _ = (X:ℝ)*((bl d₁ d₂:ℝ)/((d₁:ℝ)*(d₂:ℝ))):=by
  have hy:(L:ℝ)≠0:=(by exact_mod_cast v.ne');have ht:(d₁:ℝ)≠0:=(by exact_mod_cast l.ne');have hw:(d₂:ℝ)≠0:=(by exact_mod_cast o.ne');field_simp [hy,ht,hw];nlinarith [h9]}
have z :(∑ d₁∈q9 1 X,∑ d₂∈q9 1 X,(bl d₁ d₂:ℝ)/((d₁:ℝ)*(d₂:ℝ)))<=(∑ k∈q9 1 X,(1:ℝ)/(k:ℝ))^3:=by{
let S2:=(q9 1 X) ×ˢ (q9 1 X);let S3:=(q9 1 X) ×ˢ ((q9 1 X) ×ˢ (q9 1 X))
let φ:ℕ × ℕ->ℕ × (ℕ × ℕ):=fun p=>
 let g:=bl p.1 p.2
 (g,(p.1/g,p.2/g))
have h7:∀ p∈S2,φ p∈S3:=by
 intro ⟨d₁,d₂⟩ hp;have h1:=qk.mp (v9.mp hp).1;have h2:=qk.mp (v9.mp hp).2;have i:0< bl d₁ d₂:=df d₂ h1.1;have j1:bl d₁ d₂<=X:=(ob d₂ h1.1).trans h1.2;have hn:0< d₁/bl d₁ d₂:=dy (ob d₂ h1.1) i;have ho:0< d₂/bl d₁ d₂:=dy (Nat.gcd_le_right d₁ h2.1) i;exact v9.mpr ⟨qk.mpr ⟨i,j1⟩,v9.mpr ⟨qk.mpr ⟨hn,(fp _ _).trans h1.2⟩,qk.mpr ⟨ho,(fp _ _).trans h2.2⟩⟩⟩
have hj:ko φ S2:=by
 intro ⟨d₁,d₂⟩ _ ⟨e₁,e₂⟩ _ heq;dsimp[φ] at heq;have hg:bl d₁ d₂=bl e₁ e₂:=qt Prod.fst heq;have ha:d₁/bl d₁ d₂=e₁/bl e₁ e₂:=qt (fun x=>x.2.1) heq;have hb:d₂/bl d₁ d₂=e₂/bl e₁ e₂:=qt (fun x=>x.2.2) heq;have h1:d₁=e₁:=(by rw[<-vd (g5 d₁ d₂),← vd (g5 e₁ e₂),ha,hg]);have h2:d₂=e₂:=(by rw[<-vd (yp d₁ d₂),← vd (yp e₁ e₂),hb,hg]);exact yk h1 h2
have k0:∀ p∈S2,(bl p.1 p.2:ℝ)/((p.1:ℝ)*(p.2:ℝ))=((1:ℝ)/((φ p).1:ℝ))*(((1:ℝ)/((φ p).2.1:ℝ))*((1:ℝ)/((φ p).2.2:ℝ))):=by
 intro ⟨d₁,d₂⟩ hp;have h1:=qk.mp (v9.mp hp).1;have h2:=qk.mp (v9.mp hp).2;have i:(0:ℝ)<(bl d₁ d₂:ℝ):=(by exact_mod_cast df d₂ h1.1);have hr:(d₁:ℝ)=(bl d₁ d₂:ℝ)*((d₁/bl d₁ d₂:ℕ):ℝ):=(by exact_mod_cast (vd (g5 d₁ d₂)).symm);have hv:(d₂:ℝ)=(bl d₁ d₂:ℝ)*((d₂/bl d₁ d₂:ℕ):ℝ):=(by exact_mod_cast (vd (yp d₁ d₂)).symm);dsimp[φ];rw[hr,hv];have hz:((d₁/bl d₁ d₂:ℕ):ℝ)≠0:=(by exact_mod_cast (dy (ob d₂ h1.1) (df d₂ h1.1)).ne');have j0:((d₂/bl d₁ d₂:ℕ):ℝ)≠0:=(by exact_mod_cast (dy (Nat.gcd_le_right d₁ h2.1) (df d₂ h1.1)).ne');field_simp [i.ne',hz,j0]
calc
 (∑ d₁∈q9 1 X,∑ d₂∈q9 1 X,(bl d₁ d₂:ℝ)/((d₁:ℝ)*(d₂:ℝ)))
   = ∑ p∈S2,(bl p.1 p.2:ℝ)/((p.1:ℝ)*(p.2:ℝ)):=by rw[y4]
 _ = ∑ p∈S2,((1:ℝ)/((φ p).1:ℝ))*(((1:ℝ)/((φ p).2.1:ℝ))*((1:ℝ)/((φ p).2.2:ℝ))):=q6 rfl k0
 _ <=∑ q∈S3,((1:ℝ)/(q.1:ℝ))*(((1:ℝ)/(q.2.1:ℝ))*((1:ℝ)/(q.2.2:ℝ))):=by{
rw[<-ba (f:=fun q:ℕ × (ℕ × ℕ)=>((1:ℝ)/(q.1:ℝ))*(((1:ℝ)/(q.2.1:ℝ))*((1:ℝ)/(q.2.2:ℝ)))) hj];refine wu ?_ (fun q _ _=>by positivity)
intro q hq;obtain ⟨p,hp,rfl⟩:=vl.mp hq;exact h7 p hp}
 _ = (∑ k∈q9 1 X,(1:ℝ)/(k:ℝ))^3:=by{
simp only[S3,y4,<-qd,<-vj];ring}}
calc
 (∑ u∈q9 1 X,(u.divisors.card:ℝ)^2)
   = ∑ d₁∈q9 1 X,∑ d₂∈q9 1 X,(((q9 1 X).filter (fun u=>Nat.lcm d₁ d₂ ∣ u)).card:ℝ):=hi
 _ <=∑ d₁∈q9 1 X,∑ d₂∈q9 1 X,(X:ℝ)*((bl d₁ d₂:ℝ)/((d₁:ℝ)*(d₂:ℝ))):=qc fun d₁ h5=>qc fun d₂ h6=>he d₁ h5 d₂ h6
 _ = (X:ℝ)*∑ d₁∈q9 1 X,∑ d₂∈q9 1 X,(bl d₁ d₂:ℝ)/((d₁:ℝ)*(d₂:ℝ)):=by simp_rw[<-qd]
 _ <=(X:ℝ)*(∑ k∈q9 1 X,(1:ℝ)/(k:ℝ))^3:=q5 z (qf X)
 _ <=(X:ℝ)*(1+q3 (X:ℝ))^3:=by{
refine q5 ?_ (qf X)
exact qp (qw fun k _=>by positivity)
 (qhk hX) 3}}
lemma qe9 {Q M N:ℕ} [NeZero Q]
  (hM:1<=M) (hN:1<=N)
  {α β:ℕ->ℂ} {Amax Bmax:ℝ} (hA:0<=Amax) (hB:0<=Bmax)
  (v1:∀ m∈q8 M (2*M),‖α m‖<=Amax)
  (v3:∀ n∈q8 N (2*N),‖β n‖<=Bmax)
  (t:ℝ) :
  ((Q.totient:ℝ)⁻¹*∑ χ:DirichletCharacter ℂ Q,‖((M:ℂ)⁻¹*∑ m∈q8 M (2*M),α m*χ (m:ZMod Q)*(m:ℂ)^((t:ℂ)*I))*((N:ℂ)⁻¹*∑ n∈q8 N (2*N),β n*χ (n:ZMod Q)*(n:ℂ)^((t:ℂ)*I))‖^2)<=(4*Amax^2*Bmax^2/((M*N:ℕ):ℝ))*((4*((M*N:ℕ):ℝ)/(Q:ℝ))+1)*(1+q3 ((4*(M*N):ℕ):ℝ))^3:=by
 have h4:0< Q:=z6 (NeZero.ne Q);have z:(0:ℝ)<(Q.totient:ℝ):=by exact_mod_cast m6.mpr h4
 have hM_pos:(0:ℝ)<(M:ℝ):=by exact_mod_cast hM
 have hN_pos:(0:ℝ)<(N:ℝ):=by exact_mod_cast hN
 let X:=M*N;have vt:1<=X:=yf hM hN;have hv:1<=4*X:=by omega
 let c:ℕ->ℂ:=fun u=>∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),if m*n=u then α m*β n*(u:ℂ)^((t:ℂ)*I) else 0
 have hr:∀ χ:DirichletCharacter ℂ Q,((M:ℂ)⁻¹*∑ m∈q8 M (2*M),α m*χ (m:ZMod Q)*(m:ℂ)^((t:ℂ)*I))*((N:ℂ)⁻¹*∑ n∈q8 N (2*N),β n*χ (n:ZMod Q)*(n:ℂ)^((t:ℂ)*I))=(X:ℂ)⁻¹*∑ u∈q9 1 (4*X),c u*χ (u:ZMod Q):=by{
intro χ;have hMN:((M:ℂ)⁻¹*(N:ℂ)⁻¹)=(X:ℂ)⁻¹:=by dsimp[X];push_cast;rw[mul_inv]
calc
 _ = (X:ℂ)⁻¹*((∑ m∈q8 M (2*M),α m*χ (m:ZMod Q)*(m:ℂ)^((t:ℂ)*I))*(∑ n∈q8 N (2*N),β n*χ (n:ZMod Q)*(n:ℂ)^((t:ℂ)*I))):=by rw[<-hMN];ring
 _ = (X:ℂ)⁻¹*∑ u∈q9 1 (4*X),c u*χ (u:ZMod Q):=by{
congr 1;rw[vj];simp_rw[qd]
have ji:(∑ u∈q9 1 (4*X),c u*χ (u:ZMod Q))=∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ u∈q9 1 (4*X),(if m*n=u then α m*β n*(u:ℂ)^((t:ℂ)*I)*χ (u:ZMod Q) else 0):=by
  dsimp only[c];simp_rw[vj,ite_mul,zn];rw[qo];refine q6 rfl fun m _=>?_;rw[qo]
rw[ji];refine q6 rfl fun m hm=>q6 rfl fun n hn=>?_;have u1:=qr.mp hm;have u3:=qr.mp hn
have j1:m*n∈q9 1 (4*X):=by{
refine qk.mpr ⟨yf (by omega) (by omega),?_⟩
calc
 m*n<=(2*M)*(2*N):=mw u1.2 u3.2
 _ = 4*X:=by dsimp[X];ring}
rw[ak (q9 1 (4*X)) (m*n) _,v8 j1];have ja:((m*n:ℕ):ℂ)^((t:ℂ)*I)=(m:ℂ)^((t:ℂ)*I)*(n:ℂ)^((t:ℂ)*I):=(by rw[zj,<-yt,<-yt,n5 (qf m) (qf n),yt,yt]);have va:χ ((m*n:ℕ):ZMod Q)=χ (m:ZMod Q)*χ (n:ZMod Q):=(by rw[zj,dd]);rw[ja,va];ring}}
 have h6:∀ u∈q9 1 (4*X),‖c u‖<=Amax*Bmax*(u.divisors.card:ℝ):=by{
intro u hu;have h5:0< u:=(qk.mp hu).1;dsimp only[c]
calc
 ‖∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),if m*n=u then α m*β n*(u:ℂ)^((t:ℂ)*I) else 0‖
     <= ∑ m∈q8 M (2*M),‖∑ n∈q8 N (2*N),if m*n=u then α m*β n*(u:ℂ)^((t:ℂ)*I) else 0‖:=zh _ _
 _ <=∑ m∈q8 M (2*M),if m ∣ u then Amax*Bmax else 0:=by{
refine qc fun m hm=>?_;have hf:0< m:=(by have:=(qr.mp hm).1;omega)
by_cases hd:m ∣ u
. rw[v8 hd];obtain ⟨k,hk⟩:=hd
  have h9:∀ n∈q8 N (2*N),m*n=u<->n=k:=fun n _=>by{
constructor
. intro u2;exact yc hf (u2.trans hk)
. rintro rfl;exact hk.symm}
  by_cases h2:k∈q8 N (2*N)
  {
rw[yo k]
. rw[v8 hk.symm,vn,vn,yg h5];simp only[mul_I_re,ofReal_im,neg_zero,cj,wh];exact ql (v1 m hm) (v3 k h2) (v7 _) hA
. intro n hn ug;rw[qu (fun h=>ug ((h9 n hn).mp h))]
. intro h;exact cy h2 h}
  {
have h3:(∑ n∈q8 N (2*N),if m*n=u then α m*β n*(u:ℂ)^((t:ℂ)*I) else 0)=0:=by
 refine qx fun n hn=>?_;rw[qu (fun h=>h2 ((h9 n hn).mp h ▸ hn))]
rw[h3,gr];exact qs hA hB}
. rw[qu hd]
  have h3:(∑ n∈q8 N (2*N),if m*n=u then α m*β n*(u:ℂ)^((t:ℂ)*I) else 0)=0:=by
    refine qx fun n _=>?_;rw[qu (fun h=>hd ⟨n,h.symm⟩)]
  rw[h3,gr]}
 _ = Amax*Bmax*(((q8 M (2*M)).filter (fun m=>m ∣ u)).card:ℝ):=by rw[<-wb,qz,w4,wy]
 _ <=Amax*Bmax*(u.divisors.card:ℝ):=by{
refine q5 ?_ (qs hA hB);exact_mod_cast wk (fun m hm=>ww.mpr ⟨(q4.mp hm).2,h5.ne'⟩)}}
 have hq :((Q.totient:ℝ)⁻¹*∑ χ:DirichletCharacter ℂ Q,‖∑ u∈q9 1 (4*X),c u*χ (u:ZMod Q)‖^2)<=((4*(X:ℝ)/(Q:ℝ))+1)*∑ u∈q9 1 (4*X),‖c u‖^2:=by{
have hC:(((∑ χ:DirichletCharacter ℂ Q,‖∑ u∈q9 1 (4*X),c u*χ (u:ZMod Q)‖^2):ℝ):ℂ)=(Q.totient:ℂ)*∑ u₁∈q9 1 (4*X),∑ u₂∈q9 1 (4*X),if u₁.Coprime Q/\(u₁:ZMod Q)=(u₂:ZMod Q) then c u₁*star (c u₂) else 0:=by{
push_cast
have up:∀ χ:DirichletCharacter ℂ Q,(‖∑ u∈q9 1 (4*X),c u*χ (u:ZMod Q)‖:ℂ)^2=∑ u₁∈q9 1 (4*X),∑ u₂∈q9 1 (4*X),c u₁*star (c u₂)*(star (χ (u₂:ZMod Q))*χ (u₁:ZMod Q)):=by
  intro χ;rw[<-dr,<-kt,<-Complex.mul_conj,<-Complex.star_def,star_sum,vj];refine q6 rfl fun u₁ _=>?_;rw[qd];refine q6 rfl fun u₂ _=>?_;rw[star_mul'];ring
simp_rw[up];rw[qo];rw[qd];refine q6 rfl fun u₁ _=>?_;rw[qo,qd];refine q6 rfl fun u₂ _=>?_;rw[<-qd]
by_cases l:u₂.Coprime Q
. let hl:(ZMod Q)ˣ:=ZMod.unitOfCoprime u₂ l;have v:(u₂:ZMod Q)=(hl:ZMod Q):=(ZMod.coe_unitOfCoprime u₂ l).symm
  by_cases i:u₁.Coprime Q
  {
let hj:(ZMod Q)ˣ:=ZMod.unitOfCoprime u₁ i;have o:(u₁:ZMod Q)=(hj:ZMod Q):=(ZMod.coe_unitOfCoprime u₁ i).symm;rw[o,v,q7h]
by_cases heq:hl=hj
. have jt:(u₁:ZMod Q)=(u₂:ZMod Q):=(by rw[o,v,heq]);rw[v8 heq,v8 ⟨i,jt⟩];ring
. have k0:(u₁:ZMod Q)≠(u₂:ZMod Q):=by
    rw[o,v];exact fun h=>heq (Units.ext h.symm)
  rw[qu heq,qu (fun hc=>k0 hc.2)];ring}
  {
have h8:¬ IsUnit (u₁:ZMod Q):=fun hu=>i ((ya u₁ Q).mp hu)
have hz:(∑ χ:DirichletCharacter ℂ Q,star (χ (u₂:ZMod Q))*χ (u₁:ZMod Q))=0:=by
  refine qx fun χ _=>?_;rw[r7 χ h8,zk]
rw[hz,qu (fun hc=>i hc.1)];ring}
. have h8:¬ IsUnit (u₂:ZMod Q):=fun hu=>l ((ya u₂ Q).mp hu)
  have hz:(∑ χ:DirichletCharacter ℂ Q,star (χ (u₂:ZMod Q))*χ (u₁:ZMod Q))=0:=by
    refine qx fun χ _=>?_;rw[r7 χ h8,star_zero,zn]
  have uf:¬ (u₁.Coprime Q/\(u₁:ZMod Q)=(u₂:ZMod Q)):=by
    rintro ⟨h1,heq⟩;apply l;rw[<-ya,<-heq,ya];exact h1
  rw[hz,qu uf];ring}
have h7:=qt norm hC;rw[ve,vb,vz (qw fun _ _=>z4 _),vn,bh] at h7;rw[inv_mul_le_iff₀ z,h7];refine q5 ?_ z.le
have he:∀ u₁∈q9 1 (4*X),(((q9 1 (4*X)).filter (fun u₂:ℕ=>(u₁:ZMod Q)=(u₂:ZMod Q))).card:ℝ)<=4*(X:ℝ)/(Q:ℝ)+1:=by{
intro u₁ _;let F:Finset ℕ:=(q9 1 (4*X)).filter (fun u₂:ℕ=>(u₁:ZMod Q)=(u₂:ZMod Q))
have h0:F.card<=4*X/Q+1:=by{
have j0:ko (fun u₂:ℕ=>u₂/Q) (F:Set ℕ):=by
  intro a ha b hb heq;have hw:(u₁:ZMod Q)=(a:ZMod Q):=(q4.mp ha).2;have hy:(u₁:ZMod Q)=(b:ZMod Q):=(q4.mp hb).2;have j2:a % Q=b % Q:=(r5 a b Q).mp (hw.symm.trans hy);dsimp only at heq;rw[<-dp a Q,<-dp b Q,heq,j2]
have hp:∀ a∈F,a/Q∈qi (4*X/Q+1):=by
  intro a ha;rw[vv];exact Nat.lt_succ_of_le (du (qk.mp (q4.mp ha).1).2)
have hc:=zy (fun u₂:ℕ=>u₂/Q) hp j0;simpa using hc}
have vi:((4*X/Q:ℕ):ℝ)<=4*(X:ℝ)/(Q:ℝ):=by
  rw[wd (by exact_mod_cast h4)]
  exact_mod_cast fq (4*X) Q
calc
  (F.card:ℝ)
      <= ((4*X/Q+1:ℕ):ℝ):=by exact_mod_cast h0
  _ = ((4*X/Q:ℕ):ℝ)+1:=by push_cast;rfl
  _ <=4*(X:ℝ)/(Q:ℝ)+1:=by linarith}
calc
 ‖∑ u₁∈q9 1 (4*X),∑ u₂∈q9 1 (4*X),if u₁.Coprime Q/\(u₁:ZMod Q)=(u₂:ZMod Q) then c u₁*star (c u₂) else 0‖
     <= ∑ u₁∈q9 1 (4*X),∑ u₂∈q9 1 (4*X),if (u₁:ZMod Q)=(u₂:ZMod Q) then (‖c u₁‖^2+‖c u₂‖^2)/2 else 0:=by{
refine (zh _ _).trans (qc fun u₁ _=>(zh _ _).trans (qc fun u₂ _=>?_))
by_cases heq:(u₁:ZMod Q)=(u₂:ZMod Q)
. rw[v8 heq]
  by_cases hc:u₁.Coprime Q
  . rw[v8 ⟨hc,heq⟩,vn,norm_star];nlinarith [z4 (‖c u₁‖ - ‖c u₂‖)]
  . rw[qu (fun h=>hc h.1),gr];positivity
. rw[qu heq,qu (fun h=>heq h.2),gr]}
 _ = ∑ u₁∈q9 1 (4*X),‖c u₁‖^2*(((q9 1 (4*X)).filter (fun u₂:ℕ=>(u₁:ZMod Q)=(u₂:ZMod Q))).card:ℝ):=by{
have hg :(∑ u₁∈q9 1 (4*X),∑ u₂∈q9 1 (4*X),if (u₁:ZMod Q)=(u₂:ZMod Q) then (‖c u₁‖^2+‖c u₂‖^2)/2 else 0)=(∑ u₁∈q9 1 (4*X),∑ u₂∈q9 1 (4*X),if (u₁:ZMod Q)=(u₂:ZMod Q) then ‖c u₁‖^2/2 else 0)+(∑ u₁∈q9 1 (4*X),∑ u₂∈q9 1 (4*X),if (u₁:ZMod Q)=(u₂:ZMod Q) then ‖c u₂‖^2/2 else 0):=by
  rw[<-zc];refine q6 rfl fun u₁ _=>?_;rw[<-zc];refine q6 rfl fun u₂ _=>?_
  split_ifs <;> ring
rw[hg]
have js :(∑ u₁∈q9 1 (4*X),∑ u₂∈q9 1 (4*X),if (u₁:ZMod Q)=(u₂:ZMod Q) then ‖c u₂‖^2/2 else 0)=(∑ u₁∈q9 1 (4*X),∑ u₂∈q9 1 (4*X),if (u₁:ZMod Q)=(u₂:ZMod Q) then ‖c u₁‖^2/2 else 0):=by
  rw[qo];refine q6 rfl fun u₂ _=>q6 rfl fun u₁ _=>?_;simp only[eq_comm]
rw[js,<-two_mul,qd];refine q6 rfl fun u₁ _=>?_;rw[qd]
have : (∑ u₂∈q9 1 (4*X),2*if (u₁:ZMod Q)=(u₂:ZMod Q) then ‖c u₁‖^2/2 else 0)=∑ _u₂∈(q9 1 (4*X)).filter (fun u₂:ℕ=>(u₁:ZMod Q)=(u₂:ZMod Q)),‖c u₁‖^2:=by
  rw[wb];refine q6 rfl fun u₂ _=>?_
  split_ifs <;> ring
rw[this,qz,w4,wy]}
 _ <=∑ u₁∈q9 1 (4*X),‖c u₁‖^2*(4*(X:ℝ)/(Q:ℝ)+1):=qc fun u₁ hu₁=>q5 (he u₁ hu₁) (z4 _)
 _ = (4*(X:ℝ)/(Q:ℝ)+1)*∑ u₁∈q9 1 (4*X),‖c u₁‖^2:=by rw[<-vj,wy]}
 have hi:(∑ u∈q9 1 (4*X),‖c u‖^2)<=Amax^2*Bmax^2*((4*X:ℕ):ℝ)*(1+q3 ((4*X:ℕ):ℝ))^3:=by{
calc
 (∑ u∈q9 1 (4*X),‖c u‖^2)
     <= ∑ u∈q9 1 (4*X),(Amax*Bmax*(u.divisors.card:ℝ))^2:=qc fun u hu=>qp (v7 _) (h6 u hu) 2
 _ = Amax^2*Bmax^2*∑ u∈q9 1 (4*X),(u.divisors.card:ℝ)^2:=by{
rw[qd];refine q6 rfl fun u _=>by ring}
 _ <=Amax^2*Bmax^2*(((4*X:ℕ):ℝ)*(1+q3 ((4*X:ℕ):ℝ))^3):=
       q5 (qf4 hv) (by positivity)
 _ = Amax^2*Bmax^2*((4*X:ℕ):ℝ)*(1+q3 ((4*X:ℕ):ℝ))^3:=by ring}
 have jb :((Q.totient:ℝ)⁻¹*∑ χ:DirichletCharacter ℂ Q,‖((M:ℂ)⁻¹*∑ m∈q8 M (2*M),α m*χ (m:ZMod Q)*(m:ℂ)^((t:ℂ)*I))*((N:ℂ)⁻¹*∑ n∈q8 N (2*N),β n*χ (n:ZMod Q)*(n:ℂ)^((t:ℂ)*I))‖^2)=((X:ℝ)^2)⁻¹*((Q.totient:ℝ)⁻¹*∑ χ:DirichletCharacter ℂ Q,‖∑ u∈q9 1 (4*X),c u*χ (u:ZMod Q)‖^2):=by
  simp_rw[hr,vn,norm_inv,bh,b6,inv_pow,<-qd];ring
 rw[jb]
 calc
  ((X:ℝ)^2)⁻¹*((Q.totient:ℝ)⁻¹*∑ χ:DirichletCharacter ℂ Q,‖∑ u∈q9 1 (4*X),c u*χ (u:ZMod Q)‖^2)
     <= ((X:ℝ)^2)⁻¹*(((4*(X:ℝ)/(Q:ℝ))+1)*∑ u∈q9 1 (4*X),‖c u‖^2):=
       q5 hq (by positivity)
  _ <=((X:ℝ)^2)⁻¹*(((4*(X:ℝ)/(Q:ℝ))+1)*(Amax^2*Bmax^2*((4*X:ℕ):ℝ)*(1+q3 ((4*X:ℕ):ℝ))^3)):=
       q5 (q5 hi (by positivity)) (by positivity)
  _ = (4*Amax^2*Bmax^2/(X:ℝ))*((4*(X:ℝ)/(Q:ℝ))+1)*(1+q3 ((4*X:ℕ):ℝ))^3:=by{
have ho:(X:ℝ)≠0:=by exact_mod_cast (z6 (by omega:X≠0)).ne'
push_cast;field_simp [ho]}
end ElementaryArithBounds
section SparseCharsAndHalaszMontgomery
def q2l (S_P:Finset ℕ) (v:ℕ->ℂ) (Q:ℕ)
  (χ:DirichletCharacter ℂ Q) (τ:ℝ):ℂ:=
 ∑ p∈S_P,v p*χ (p:ZMod Q)*(p:ℂ)^((τ:ℂ)*I)/(p:ℂ)
lemma q85 {S_P:Finset ℕ} {P Q:ℕ} (hP:1<=P)
  (hS:∀ p∈S_P,P<=p/\p<2*P)
  {v:ℕ->ℂ} (hv:∀ p∈S_P,‖v p‖<=1)
  (χ:DirichletCharacter ℂ Q) (τ:ℝ) :
  ‖q2l S_P v Q χ τ‖<=1:=by
 have h3:S_P⊆bz P (2*P):=fun p hp=>kz.mpr (hS p hp)
 have z:(S_P.card:ℝ)<=(P:ℝ):=by
  have hc:S_P.card<=(bz P (2*P)).card:=wk h3;have h1:(bz P (2*P)).card=P:=by rw[Nat.card_Ico];omega
  exact_mod_cast hc.trans_eq h1
 have i:(0:ℝ)<(P:ℝ):=by exact_mod_cast hP
 unfold q2l
 calc
  ‖∑ p∈S_P,v p*χ (p:ZMod Q)*(p:ℂ)^((τ:ℂ)*I)/(p:ℂ)‖
   <= ∑ p∈S_P,‖v p*χ (p:ZMod Q)*(p:ℂ)^((τ:ℂ)*I)/(p:ℂ)‖:=zh _ _
  _ <=∑ _p∈S_P,(P:ℝ)⁻¹:=by{
refine qc fun p hp=>?_;have l:P<=p:=(hS p hp).1;have o:0< p:=y6 hP l;rw[iz,vn,vn,bh,yg o];simp only[mul_I_re,ofReal_im,neg_zero,cj,wh];have h2:‖v p‖*‖χ (p:ZMod Q)‖<=1:=(ql (hv p hp) (χ.norm_le_one _) (v7 _) wm).trans_eq (wh 1)
calc
 ‖v p‖*‖χ (p:ZMod Q)‖/(p:ℝ)<=1/(p:ℝ):=qm h2 (qf p)
 _ <=(P:ℝ)⁻¹:=by
  rw[de];exact inv_anti₀ i (by exact_mod_cast l)}
  _ = (S_P.card:ℝ)*(P:ℝ)⁻¹:=by rw[qz,w4]
  _ <=(P:ℝ)*(P:ℝ)⁻¹:=q7 z (by positivity)
  _ = 1:=nd i.ne'
private lemma q6r :∀ (ℓ:ℕ) (f:Fin ℓ->ℕ),(∀ r,vm (f r))->(∏ r:Fin ℓ,f r).primeFactorsList.Perm (List.ofFn f)
 | 0,f,_=>by simp
 | m+1,f,hf=>by{
rw[ri,List.ofFn_succ];have h0:f 0≠0:=(hf 0).ne_zero;have hrest:(∏ r:Fin m,f r.succ)≠0:=sp.mpr fun r _=>(hf r.succ).ne_zero;have hmul:=Nat.perm_primeFactorsList_mul h0 hrest;rw[Nat.primeFactorsList_prime (hf 0)] at hmul;exact hmul.trans ((q6r m (fun r=>f r.succ) (fun r=>hf r.succ)).cons (f 0))}
private lemma q9a {α:Type*} :∀ (ℓ:ℕ) (f g:Fin ℓ->α),(List.ofFn f).Perm (List.ofFn g)->∃ σ:ws (Fin ℓ),g=f ∘ σ
 | 0,f,g,_=>⟨1,funext fun x=>Fin.elim0 x⟩
 | m+1,f,g,hperm=>by{
have hmem:g 0∈List.ofFn f:=by
 rw[hperm.mem_iff];exact nt.mpr ⟨0,rfl⟩
obtain ⟨i,hi⟩:=nt.mp hmem;let z:ws (Fin (m+1)):=lr 0 i;let v:Fin (m+1)->α:=f ∘ z;have h3:v 0=g 0:=(by simp[v,z,hi])
have o:(List.ofFn v).Perm (List.ofFn f):=by{
rw[<-Multiset.coe_eq_coe]
have h5:∀ h:Fin (m+1)->α,(List.ofFn h:Multiset α)=(qa:Finset (Fin (m+1))).val.map h:=fun h=>by
  rw[o3,<-Multiset.map_coe];rfl
rw[h5 v,h5 f];have h0:(qa:Finset (Fin (m+1))).val.map v=((qa:Finset (Fin (m+1))).val.map z).map f:=(by rw[Multiset.map_map]);rw[h0];congr 1
have h4:Finset.univ.map z.toEmbedding=(qa:Finset (Fin (m+1))):=by
  ext x;simp only[Finset.mem_map,qe,Equiv.coe_toEmbedding,bg,iff_true];exact ⟨z.symm x,z.apply_symm_apply x⟩
simp}
have l:(List.ofFn (v ∘ mf)).Perm (List.ofFn (g ∘ mf)):=by
 have h1:(List.ofFn v).Perm (List.ofFn g):=o.trans hperm;rw[List.ofFn_succ,List.ofFn_succ,h3] at h1;exact (List.perm_cons (g 0)).mp h1
obtain ⟨τ,h6⟩:=q9a m (v ∘ mf) (g ∘ mf) l
let h2:ws (Fin (m+1)):=
 { toFun:=Fin.cases 0 (fun j=>(τ j).succ)
   invFun:=Fin.cases 0 (fun j=>(τ.symm j).succ)
   left_inv:=fun x=>by refine Fin.cases ?_ ?_ x <;> simp
   right_inv:=fun x=>by refine Fin.cases ?_ ?_ x <;> simp }
refine ⟨z*h2,funext fun x=>?_⟩;refine Fin.cases ?_ ?_ x
. simp[h2,z,hi]
. intro j;have hj:=congrFun h6 j;simpa[h2,v] using hj}
lemma qdh {S_P:Finset ℕ}
  (o:∀ p∈S_P,vm p) (i:ℕ) (f:Fin i->S_P) :
  (qa.filter fun g:Fin i->S_P=>(∏ r:Fin i,(g r).1)=(∏ r:Fin i,(f r).1)).card<=i.factorial:=by
 let φ:ws (Fin i)->(Fin i->S_P):=fun σ=>f ∘ σ
 have h0:(qa.filter fun g:Fin i->S_P=>(∏ r:Fin i,(g r).1)=(∏ r:Fin i,(f r).1))⊆qa.image φ:=by{
intro g hg;have v:(∏ r:Fin i,(g r).1)=(∏ r:Fin i,(f r).1):=(q4.mp hg).2;have z:=q6r i (fun r=>(f r).1) (fun r=>o _ (f r).2);have h1:=q6r i (fun r=>(g r).1) (fun r=>o _ (g r).2)
have l:(List.ofFn fun r=>(f r).1).Perm (List.ofFn fun r=>(g r).1):=by
 rw[<-v] at z;exact z.symm.trans h1
obtain ⟨σ,h2⟩:=q9a i (fun r=>(f r).1) (fun r=>(g r).1) l;refine vl.mpr ⟨σ,qe σ,?_⟩
funext r
exact y3 (congrFun h2 r).symm}
 calc
  (qa.filter fun g:Fin i->S_P=>(∏ r:Fin i,(g r).1)=(∏ r:Fin i,(f r).1)).card
    <= (qa.image φ).card:=wk h0
  _ <=(qa:Finset (ws (Fin i))).card:=dh
  _ = i.factorial:=by rw[wj,uq,wn]
lemma qfm {S_P:Finset ℕ} {P Q ℓ:ℕ} [NeZero Q]
  (hP:2<=P) (hu:1<=ℓ) (ho:(2*P)^ℓ<=Q)
  (hS:∀ p∈S_P,vm p/\P<=p/\p<2*P/\p.Coprime Q)
  {v:ℕ->ℂ} (hv:∀ p∈S_P,‖v p‖<=1) (τ:ℝ) :
  ((Q.totient:ℝ)⁻¹*∑ χ:DirichletCharacter ℂ Q,‖q2l S_P v Q χ τ‖^(2*ℓ))<=(ℓ.factorial:ℝ)/(P:ℝ)^ℓ:=by
 have h9:0< Q:=z6 (NeZero.ne Q);have o:(0:ℝ)<(Q.totient:ℝ):=by exact_mod_cast m6.mpr h9
 have z:(0:ℝ)<(P:ℝ):=by exact_mod_cast (by omega:0< P)
 let w:(Fin ℓ->S_P)->ℂ:=fun f=>∏ r:Fin ℓ,v (f r).1*((f r).1:ℂ)^((τ:ℂ)*I)/((f r).1:ℂ)
 have hr:∀ χ:DirichletCharacter ℂ Q,(q2l S_P v Q χ τ)^ℓ=∑ f:Fin ℓ->S_P,w f*χ ((∏ r:Fin ℓ,(f r).1:ℕ):ZMod Q):=by
  intro χ;unfold q2l;rw[<-bv S_P,Fintype.sum_pow];refine q6 rfl fun f _=>?_;dsimp only[w];have h8:χ ((∏ r:Fin ℓ,(f r).1:ℕ):ZMod Q)=∏ r:Fin ℓ,χ ((f r).1:ZMod Q):=by rw[d4,map_prod]
  rw[h8,<-zi];refine vx rfl fun r _=>by ring
 have l:∀ f:Fin ℓ->S_P,(∏ r:Fin ℓ,(f r).1)< Q:=by{
intro f
have h5:∀ m:ℕ,1<=m->∀ g:Fin m->ℕ,(∀ r,g r<2*P)->(∏ r:Fin m,g r)<(2*P)^m:=by{
intro m hm
induction m with
| zero=>omega
| succ k ih=>
 intro g hg
 by_cases hk:k=0
 . subst hk;simpa using hg 0
 {
rw[ri,pow_succ'];have h1:g 0<2*P:=hg 0
have h2:(∏ r:Fin k,g r.succ)<(2*P)^k:=
 ih (by omega) (fun r=>g r.succ) (fun r=>hg r.succ)
by_cases h0:(∏ r:Fin k,g r.succ)=0
. rw[h0,zk];exact yf (by omega) (mx (by omega))
. exact Nat.mul_lt_mul_of_lt_of_le' h1 h2.le (z6 h0)}}
exact y6 (h5 ℓ hu (fun r=>(f r).1) (fun r=>(hS _ (f r).2).2.2.1)) ho}
 have i:∀ f:Fin ℓ->S_P,(∏ r:Fin ℓ,(f r).1).Coprime Q:=fun f=>u8.mpr fun r _=>(hS _ (f r).2).2.2.2
 have hC:(((∑ χ:DirichletCharacter ℂ Q,‖q2l S_P v Q χ τ‖^(2*ℓ)):ℝ):ℂ)=(Q.totient:ℂ)*∑ f:Fin ℓ->S_P,∑ g:Fin ℓ->S_P,if (∏ r:Fin ℓ,(g r).1)=(∏ r:Fin ℓ,(f r).1) then w f*star (w g) else 0:=by{
push_cast
have hj:∀ χ:DirichletCharacter ℂ Q,(‖q2l S_P v Q χ τ‖:ℂ)^(2*ℓ)=∑ f:Fin ℓ->S_P,∑ g:Fin ℓ->S_P,w f*star (w g)*(star (χ ((∏ r:Fin ℓ,(g r).1:ℕ):ZMod Q))*χ ((∏ r:Fin ℓ,(f r).1:ℕ):ZMod Q)):=by
 intro χ;have hf:‖q2l S_P v Q χ τ‖^(2*ℓ)=‖(q2l S_P v Q χ τ)^ℓ‖^2:=(by rw[sc,<-pow_mul,wy]);rw[<-dr,hf,<-kt,<-Complex.mul_conj,<-Complex.star_def,hr χ,star_sum,vj];refine q6 rfl fun f _=>?_;rw[qd];refine q6 rfl fun g _=>?_;rw[star_mul'];ring
simp_rw[hj];rw[qo,qd];refine q6 rfl fun f _=>?_;rw[qo,qd];refine q6 rfl fun g _=>?_;rw[<-qd];let uf:=ZMod.unitOfCoprime (∏ r:Fin ℓ,(f r).1) (i f);let ug:=ZMod.unitOfCoprime (∏ r:Fin ℓ,(g r).1) (i g);have hl:((∏ r:Fin ℓ,(f r).1:ℕ):ZMod Q)=(uf:ZMod Q):=(ZMod.coe_unitOfCoprime _ _).symm;have hn:((∏ r:Fin ℓ,(g r).1:ℕ):ZMod Q)=(ug:ZMod Q):=(ZMod.coe_unitOfCoprime _ _).symm;rw[hl,hn,q7h]
have hb:ug=uf<->(∏ r:Fin ℓ,(g r).1)=(∏ r:Fin ℓ,(f r).1):=by
 constructor
 . intro h;have hz:((∏ r:Fin ℓ,(g r).1:ℕ):ZMod Q)=((∏ r:Fin ℓ,(f r).1:ℕ):ZMod Q):=(by rw[hn,hl,h]);have hd:=(r5 _ _ Q).mp hz;rw[cn (l g),cn (l f)] at hd;exact hd
 . intro h;apply Units.ext;rw[<-hn,<-hl,h]
by_cases heq:(∏ r:Fin ℓ,(g r).1)=(∏ r:Fin ℓ,(f r).1)
. rw[v8 (hb.mpr heq),v8 heq];ring
. rw[qu (fun h=>heq (hb.mp h)),qu heq];ring}
 have h7:∀ f:Fin ℓ->S_P,‖w f‖<=((P:ℝ)^ℓ)⁻¹:=by{
intro f;dsimp only[w];rw[norm_prod,<-inv_pow]
calc
 ∏ r:Fin ℓ,‖v (f r).1*((f r).1:ℂ)^((τ:ℂ)*I)/((f r).1:ℂ)‖
    <= ∏ _r:Fin ℓ,(P:ℝ)⁻¹:=by{
refine qjv qa (fun _ _=>v7 _) fun r _=>?_;have hi:P<=(f r).1:=(hS _ (f r).2).2.1;have ha:0<(f r).1:=(by omega);rw[iz,vn,bh,yg ha];simp only[mul_I_re,ofReal_im,neg_zero,cj,wh]
calc
 ‖v (f r).1‖/((f r).1:ℝ)<=1/((f r).1:ℝ):=qm (hv _ (f r).2) (qf _)
 _ <=(P:ℝ)⁻¹:=by rw[de];exact inv_anti₀ z (by exact_mod_cast hi)}
 _ = ((P:ℝ)⁻¹)^ℓ:=by rw[zr,wj,wn]}
 have h4:(S_P.card:ℝ)<=(P:ℝ):=by
  have ht:S_P⊆bz P (2*P):=fun p hp=>kz.mpr ⟨(hS p hp).2.1,(hS p hp).2.2.1⟩;have hc:=wk ht;rw[Nat.card_Ico] at hc;exact_mod_cast hc.trans_eq (by omega:2*P-P=P)
 have h6:=qt norm hC;rw[ve,vb,vz (qw fun _ _=>gj (v7 _) _),vn,bh] at h6;rw[inv_mul_le_iff₀ o,h6];refine q5 ?_ o.le
 calc
  ‖∑ f:Fin ℓ->S_P,∑ g:Fin ℓ->S_P,if (∏ r:Fin ℓ,(g r).1)=(∏ r:Fin ℓ,(f r).1) then w f*star (w g) else 0‖
    <= ∑ f:Fin ℓ->S_P,∑ g:Fin ℓ->S_P,if (∏ r:Fin ℓ,(g r).1)=(∏ r:Fin ℓ,(f r).1) then (((P:ℝ)^ℓ)⁻¹)^2 else 0:=by{
refine (zh _ _).trans (qc fun f _=>(zh _ _).trans (qc fun g _=>?_))
split_ifs
. rw[vn,norm_star,sq];exact ql (h7 f) (h7 g) (v7 _) (by positivity)
. simp}
  _ = ∑ f:Fin ℓ->S_P,(((qa.filter fun g:Fin ℓ->S_P=>(∏ r:Fin ℓ,(g r).1)=(∏ r:Fin ℓ,(f r).1)).card:ℝ)*(((P:ℝ)^ℓ)⁻¹)^2):=by{
refine q6 rfl fun f _=>?_;rw[<-wb,qz,w4]}
  _ <=∑ _f:Fin ℓ->S_P,(ℓ.factorial:ℝ)*(((P:ℝ)^ℓ)⁻¹)^2:=by{
refine qc fun f _=>q7 (by
  exact_mod_cast qdh (fun p hp=>(hS p hp).1) ℓ f)
  (by positivity)}
  _ = ((S_P.card:ℝ)^ℓ)*((ℓ.factorial:ℝ)*(((P:ℝ)^ℓ)⁻¹)^2):=by rw[qz,wj,x8,lu,wn,w4,kj]
  _ <=((P:ℝ)^ℓ)*((ℓ.factorial:ℝ)*(((P:ℝ)^ℓ)⁻¹)^2):=
      q7 (qp (qf _) h4 ℓ) (by positivity)
  _ = (ℓ.factorial:ℝ)/(P:ℝ)^ℓ:=by{
have h3:(P:ℝ)^ℓ≠0:=tz ℓ z.ne';field_simp [h3]}
lemma qmx {S_P:Finset ℕ} {P Q ℓ:ℕ} [NeZero Q]
  (hP:2<=P) (h4:1<=ℓ) (h2:(2*P)^ℓ<=Q)
  (hS:∀ p∈S_P,vm p/\P<=p/\p<2*P/\p.Coprime Q)
  {v:ℕ->ℂ} (hv:∀ p∈S_P,‖v p‖<=1) (τ:ℝ) {Δ:ℝ} (hΔ:0< Δ) :
  (((qa.filter fun χ:DirichletCharacter ℂ Q=>Δ<‖q2l S_P v Q χ τ‖).card:ℝ))<=(Q.totient:ℝ)*(ℓ.factorial:ℝ)/(Δ^(2*ℓ)*(P:ℝ)^ℓ):=by
 have h0:0< Q:=z6 (NeZero.ne Q);have l:(0:ℝ)<(Q.totient:ℝ):=by exact_mod_cast m6.mpr h0
 have z:(0:ℝ)<(P:ℝ):=by exact_mod_cast (by omega:0< P)
 let Xbad:=qa.filter fun χ:DirichletCharacter ℂ Q=>Δ<‖q2l S_P v Q χ τ‖
 have o:(Xbad.card:ℝ)*Δ^(2*ℓ)<=∑ χ:DirichletCharacter ℂ Q,‖q2l S_P v Q χ τ‖^(2*ℓ):=by{
calc
 (Xbad.card:ℝ)*Δ^(2*ℓ)
   = ∑ _χ∈Xbad,Δ^(2*ℓ):=by rw[qz,w4]
 _ <=∑ χ∈Xbad,‖q2l S_P v Q χ τ‖^(2*ℓ):=qc fun χ hχ=>qp hΔ.le (q4.mp hχ).2.le (2*ℓ)
 _ <=∑ χ:DirichletCharacter ℂ Q,‖q2l S_P v Q χ τ‖^(2*ℓ):=nw fun _=>gj (v7 _) _}
 have h1:=qfm hP h4 h2 hS hv τ;rw[inv_mul_le_iff₀ l] at h1;have i:0< Δ^(2*ℓ)*(P:ℝ)^ℓ:=by positivity
 rw[wd i]
 calc
  (Xbad.card:ℝ)*(Δ^(2*ℓ)*(P:ℝ)^ℓ)
    = ((Xbad.card:ℝ)*Δ^(2*ℓ))*(P:ℝ)^ℓ:=by ring
  _ <=((Q.totient:ℝ)*((ℓ.factorial:ℝ)/(P:ℝ)^ℓ))*(P:ℝ)^ℓ:=
     q7 (o.trans h1) (by positivity)
  _ = (Q.totient:ℝ)*(ℓ.factorial:ℝ):=by{
have h5:(P:ℝ)^ℓ≠0:=tz ℓ z.ne';field_simp [h5]}
lemma qgs {Q N:ℕ} [NeZero Q] (hN:1<=N)
  (Xset:Finset (DirichletCharacter ℂ Q))
  {b:ℕ->ℂ} {B G_off:ℝ} (_hB:0<=B) (hG:0<=G_off)
  (hb:∀ n∈q8 N (2*N),‖b n‖<=B)
  (he:∀ χ₁∈Xset,∀ χ₂∈Xset,χ₁≠χ₂->‖∑ n∈q8 N (2*N),(χ₁*χ₂⁻¹) (n:ZMod Q)‖<=G_off) :
  (∑ χ∈Xset,‖(N:ℂ)⁻¹*∑ n∈q8 N (2*N),b n*χ (n:ZMod Q)‖^2)<=B^2*(1+(Xset.card:ℝ)*G_off/(N:ℝ)):=by
 have hN_pos:(0:ℝ)<(N:ℝ):=by exact_mod_cast hN
 let S:ℝ:=∑ χ∈Xset,‖(N:ℂ)⁻¹*∑ n∈q8 N (2*N),b n*χ (n:ZMod Q)‖^2;have l:0<=S:=qw fun _ _=>z4 _
 by_cases hf:S=0
 . change S<=_;rw[hf];positivity
 have h3:0< S:=ki l (Ne.symm hf);let c:DirichletCharacter ℂ Q->ℂ:=fun χ=>star ((N:ℂ)⁻¹*∑ n∈q8 N (2*N),b n*χ (n:ZMod Q))
 have i:(∑ χ∈Xset,‖c χ‖^2)=S:=by
  refine q6 rfl fun χ _=>?_;dsimp only[c];rw[norm_star]
 have h7:(S:ℂ)=(N:ℂ)⁻¹*∑ n∈q8 N (2*N),b n*(∑ χ∈Xset,c χ*χ (n:ZMod Q)):=by{
have h1:(S:ℂ)=∑ χ∈Xset,c χ*((N:ℂ)⁻¹*∑ n∈q8 N (2*N),b n*χ (n:ZMod Q)):=by
 dsimp only[S,c];push_cast;refine q6 rfl fun χ _=>?_;rw[<-dr,<-kt,<-Complex.mul_conj,<-Complex.star_def,wy]
rw[h1]
calc
 (∑ χ∈Xset,c χ*((N:ℂ)⁻¹*∑ n∈q8 N (2*N),b n*χ (n:ZMod Q)))
   = (N:ℂ)⁻¹*∑ χ∈Xset,∑ n∈q8 N (2*N),c χ*(b n*χ (n:ZMod Q)):=by
    rw[qd];refine q6 rfl fun χ _=>?_;rw[n3,qd]
 _ = (N:ℂ)⁻¹*∑ n∈q8 N (2*N),b n*(∑ χ∈Xset,c χ*χ (n:ZMod Q)):=by
    congr 1;rw[qo];refine q6 rfl fun n _=>?_;rw[qd];refine q6 rfl fun χ _=>by ring}
 have h8:S^2<=((N:ℝ)^2)⁻¹*(∑ n∈q8 N (2*N),‖b n‖^2)*(∑ n∈q8 N (2*N),‖∑ χ∈Xset,c χ*χ (n:ZMod Q)‖^2):=by{
have h6:S<=(N:ℝ)⁻¹*∑ n∈q8 N (2*N),‖b n‖*‖∑ χ∈Xset,c χ*χ (n:ZMod Q)‖:=by
 have h0:=qt norm h7;rw[ve,vb,vz l,vn,norm_inv,bh] at h0;rw[h0];refine q5 ((zh _ _).trans ?_) (by positivity)
 exact qc fun n _=>by rw[vn]
have ha:=d9 (q8 N (2*N))
 (fun n=>‖b n‖) (fun n=>‖∑ χ∈Xset,c χ*χ (n:ZMod Q)‖)
calc
 S^2<=((N:ℝ)⁻¹*∑ n∈q8 N (2*N),‖b n‖*‖∑ χ∈Xset,c χ*χ (n:ZMod Q)‖)^2:=qp l h6 2
 _ = ((N:ℝ)^2)⁻¹*(∑ n∈q8 N (2*N),
   ‖b n‖*‖∑ χ∈Xset,c χ*χ (n:ZMod Q)‖)^2:=by rw[b6,inv_pow]
 _ <=((N:ℝ)^2)⁻¹*((∑ n∈q8 N (2*N),‖b n‖^2)*(∑ n∈q8 N (2*N),‖∑ χ∈Xset,c χ*χ (n:ZMod Q)‖^2)):=
  q5 ha (by positivity)
 _ = _:=by ring}
 have h4:(∑ n∈q8 N (2*N),‖b n‖^2)<=(N:ℝ)*B^2:=by{
have h9:(q8 N (2*N)).card=N:=by rw[t8];omega
calc
 (∑ n∈q8 N (2*N),‖b n‖^2)
   <= ∑ _n∈q8 N (2*N),B^2:=qc fun n hn=>qp (v7 _) (hb n hn) 2
 _ = (N:ℝ)*B^2:=by rw[qz,h9,w4]}
 have o:(∑ n∈q8 N (2*N),‖∑ χ∈Xset,c χ*χ (n:ZMod Q)‖^2)<=((N:ℝ)+(Xset.card:ℝ)*G_off)*S:=by{
have hC:(((∑ n∈q8 N (2*N),‖∑ χ∈Xset,c χ*χ (n:ZMod Q)‖^2):ℝ):ℂ)=∑ χ₁∈Xset,∑ χ₂∈Xset,c χ₁*star (c χ₂)*∑ n∈q8 N (2*N),(χ₁*χ₂⁻¹) (n:ZMod Q):=by
 push_cast
 have hg:∀ n:ℕ,(‖∑ χ∈Xset,c χ*χ (n:ZMod Q)‖:ℂ)^2=∑ χ₁∈Xset,∑ χ₂∈Xset,c χ₁*star (c χ₂)*(χ₁*χ₂⁻¹) (n:ZMod Q):=by
  intro n;rw[<-dr,<-kt,<-Complex.mul_conj,<-Complex.star_def,star_sum,vj];refine q6 rfl fun χ₁ _=>?_;rw[qd];refine q6 rfl fun χ₂ _=>?_;rw[star_mul',MulChar.mul_apply,q6l];ring
 simp_rw[hg];rw[qo];refine q6 rfl fun χ₁ _=>?_;rw[qo];refine q6 rfl fun χ₂ _=>?_;rw[<-qd]
have h2:=qt norm hC;rw[ve,vb,vz (qw fun _ _=>z4 _)] at h2;rw[h2];have h5:(q8 N (2*N)).card=N:=(by rw[t8];omega)
have hd:∀ χ₁∈Xset,‖∑ n∈q8 N (2*N),(χ₁*χ₁⁻¹) (n:ZMod Q)‖<=(N:ℝ):=fun χ₁ _=>by{
calc
 ‖∑ n∈q8 N (2*N),(χ₁*χ₁⁻¹) (n:ZMod Q)‖
   <= ∑ n∈q8 N (2*N),‖(χ₁*χ₁⁻¹) (n:ZMod Q)‖:=zh _ _
 _ <=∑ _n∈q8 N (2*N),(1:ℝ):=qc fun n _=>(χ₁*χ₁⁻¹).norm_le_one _
 _ = (N:ℝ):=by rw[qz,h5,w4,wh]}
have v:(∑ χ∈Xset,‖c χ‖)^2<=(Xset.card:ℝ)*S:=by
 have ha:=d9 Xset (fun _=>(1:ℝ)) (fun χ=>‖c χ‖);simpa[i] using ha
calc
 ‖∑ χ₁∈Xset,∑ χ₂∈Xset,c χ₁*star (c χ₂)*∑ n∈q8 N (2*N),(χ₁*χ₂⁻¹) (n:ZMod Q)‖
   <= ∑ χ₁∈Xset,∑ χ₂∈Xset,((if χ₁=χ₂ then (N:ℝ)*‖c χ₁‖^2 else 0)+G_off*(‖c χ₁‖*‖c χ₂‖)):=by{
refine (zh _ _).trans (qc fun χ₁ hχ₁=>(zh _ _).trans (qc fun χ₂ hχ₂=>?_));rw[vn,vn,norm_star (c χ₂)]
by_cases heq:χ₁=χ₂
. subst heq;rw[v8 rfl]
  have h1:=q5 (hd χ₁ hχ₁)
   (qs (v7 (c χ₁)) (v7 (c χ₁)))
  nlinarith [qs hG (qs (v7 (c χ₁)) (v7 (c χ₁)))]
. rw[qu heq,m7]
  have h1:=q5 (he χ₁ hχ₁ χ₂ hχ₂ heq)
   (qs (v7 (c χ₁)) (v7 (c χ₂)))
  linarith}
 _ = (N:ℝ)*S+G_off*(∑ χ∈Xset,‖c χ‖)^2:=by{
simp_rw[zc];congr 1
. rw[<-i,qd];refine q6 rfl fun χ₁ hχ₁=>?_;rw[yo χ₁]
  . simp
  . intro χ₂ _ hj;simp[Ne.symm hj]
  . intro h;exact cy hχ₁ h
. simp_rw[<-qd,<-vj,sq]}
 _ <=(N:ℝ)*S+G_off*((Xset.card:ℝ)*S):=by exact zb zo (q5 v hG)
 _ = ((N:ℝ)+(Xset.card:ℝ)*G_off)*S:=by ring}
 have z:S^2<=B^2*(1+(Xset.card:ℝ)*G_off/(N:ℝ))*S:=by{
calc
 S^2<=((N:ℝ)^2)⁻¹*((N:ℝ)*B^2)*(((N:ℝ)+(Xset.card:ℝ)*G_off)*S):=
  h8.trans (ql (q5 h4 (by positivity)) o
   (qw fun _ _=>z4 _) (by positivity))
 _ = B^2*(1+(Xset.card:ℝ)*G_off/(N:ℝ))*S:=by field_simp [hN_pos.ne']}
 rw[sq] at z;exact td z h3
lemma qhj {Θ eps:ℝ} (hΘlo:1/2<=Θ) (hΘhi:Θ<1)
  (h6:q7f Θ) (h7:0< eps) :
  ∃ C_HM:ℝ,1<=C_HM/\∀ (Q N:ℕ) [NeZero Q],1<=N->∀ (Xset:Finset (DirichletCharacter ℂ Q)) (β:ℕ->ℂ) (B:ℝ),0<=B->(∀ n∈q8 N (2*N),‖β n‖<=B)->∀ t:ℝ,(∑ χ∈Xset,‖(N:ℂ)⁻¹*∑ n∈q8 N (2*N),β n*χ (n:ZMod Q)*(n:ℂ)^((t:ℂ)*I)‖^2)<=B^2*(1+2*C_HM*(Xset.card:ℝ)*(Q:ℝ)^eps*((2*N:ℕ):ℝ)^(q0a Θ+eps)/(N:ℝ)):=by
 obtain ⟨C,hC,l⟩:=qd8 hΘlo hΘhi h6 h7;refine ⟨C,hC,?_⟩;intro Q N _ hN Xset β B hB hβ t;let b:ℕ->ℂ:=fun n=>β n*(n:ℂ)^((t:ℂ)*I)
 have hb:∀ n∈q8 N (2*N),‖b n‖<=B:=by
  intro n hn;have z:0< n:=by have:=(qr.mp hn).1;omega
  dsimp only[b];rw[vn,yg z];simpa only [mul_I_re,ofReal_im,neg_zero,cj,wh] using hβ n hn
 let G_off:ℝ:=2*C*(Q:ℝ)^eps*((2*N:ℕ):ℝ)^(q0a Θ+eps)
 have h5:∀ χ₁∈Xset,∀ χ₂∈Xset,χ₁≠χ₂->‖∑ n∈q8 N (2*N),(χ₁*χ₂⁻¹) (n:ZMod Q)‖<=G_off:=by{
intro χ₁ _ χ₂ _ hd;have i:χ₁*χ₂⁻¹≠1:=fun h=>hd (mul_inv_eq_one.mp h)
have h0:(∑ n∈q8 N (2*N),(χ₁*χ₂⁻¹) (n:ZMod Q))=(∑ n∈q9 1 (2*N),(χ₁*χ₂⁻¹) (n:ZMod Q)*(if n.Coprime 1 then (1:ℂ) else 0)) - (∑ n∈q9 1 N,(χ₁*χ₂⁻¹) (n:ZMod Q)*(if n.Coprime 1 then (1:ℂ) else 0)):=by
 have ha:∀ n:ℕ,(if n.Coprime 1 then (1:ℂ) else 0)=1:=fun n=>v8 (ei n);simp_rw[ha,wh]
 have h4:Disjoint (q9 1 N) (q8 N (2*N)):=wr.mpr fun n h1 h2=>by
   have:=(qk.mp h1).2;have:=(qr.mp h2).1;omega
 have h3:q9 1 (2*N)=q9 1 N∪q8 N (2*N):=(by ext n;simp only[qk,bp,qr];omega);rw[h3,x7 h4,sk]
rw[h0];have h1:=l Q 1 (2*N) (by omega) (χ₁*χ₂⁻¹) i
have h2:=l Q 1 N hN (χ₁*χ₂⁻¹) i;simp only[b8,wh] at h1 h2;have hi:=q58 hΘlo hΘhi
have o:(N:ℝ)^(q0a Θ+eps)<=((2*N:ℕ):ℝ)^(q0a Θ+eps):=
 z2 (qf N) (by exact_mod_cast (by omega:N<=2*N)) (by linarith)
calc
 ‖_-_‖<=‖∑ n∈q9 1 (2*N),(χ₁*χ₂⁻¹) (n:ZMod Q)*(if n.Coprime 1 then (1:ℂ) else 0)‖+‖∑ n∈q9 1 N,(χ₁*χ₂⁻¹) (n:ZMod Q)*(if n.Coprime 1 then (1:ℂ) else 0)‖:=nf _ _
 _ <=C*(Q:ℝ)^eps*((2*N:ℕ):ℝ)^(q0a Θ+eps)+C*(Q:ℝ)^eps*(N:ℝ)^(q0a Θ+eps):=zb h1 h2
 _ <=C*(Q:ℝ)^eps*((2*N:ℕ):ℝ)^(q0a Θ+eps)+C*(Q:ℝ)^eps*((2*N:ℕ):ℝ)^(q0a Θ+eps):=by
  exact zb zo (q5 o (by positivity))
 _ = G_off:=by dsimp only[G_off];ring}
 have h8:=qgs hN Xset hB (by dsimp only[G_off];positivity) hb h5
 have h9:(∑ χ∈Xset,‖(N:ℂ)⁻¹*∑ n∈q8 N (2*N),β n*χ (n:ZMod Q)*(n:ℂ)^((t:ℂ)*I)‖^2)=∑ χ∈Xset,‖(N:ℂ)⁻¹*∑ n∈q8 N (2*N),b n*χ (n:ZMod Q)‖^2:=by{
refine q6 rfl fun χ _=>?_
have v:(∑ n∈q8 N (2*N),β n*χ (n:ZMod Q)*(n:ℂ)^((t:ℂ)*I))=∑ n∈q8 N (2*N),b n*χ (n:ZMod Q):=
 q6 rfl fun n _=>by dsimp only[b];ring
rw[v]}
 rw[h9]
 calc
  _ <=B^2*(1+(Xset.card:ℝ)*G_off/(N:ℝ)):=h8
  _ = B^2*(1+2*C*(Xset.card:ℝ)*(Q:ℝ)^eps*((2*N:ℕ):ℝ)^(q0a Θ+eps)/(N:ℝ)):=by dsimp only[G_off];ring
end SparseCharsAndHalaszMontgomery
section FourierCutoffAndRoughMoebius
lemma qav {B0 R:ℝ} {j:ℕ}
  (h1:0< B0) (hR:0<=R) (hj:2<=j) :
  IntegrableOn (fun x:ℝ=>(1+x/B0)^(-(j:ℝ))) (be R) volume/\(∫ x in be R,(1+x/B0)^(-(j:ℝ)))=B0/((j:ℝ)-1)*(1+R/B0)^(1-(j:ℝ)):=by
 have h4:(0:ℝ)<(j:ℝ)-1:=by
  have : (2:ℝ)<=(j:ℝ):=by exact_mod_cast hj
  linarith
 let F:ℝ->ℝ:=fun x=>-(B0/((j:ℝ)-1))*(1+x/B0)^(1-(j:ℝ))
 have i:∀ x∈Set.Ici R,HasDerivAt F ((1+x/B0)^(-(j:ℝ))) x:=by{
intro x hx;have he:0<=x:=hR.trans hx;have h7:0<1+x/B0:=by positivity
have h5:HasDerivAt (fun t:ℝ=>1+t/B0) (1/B0) x:=((hasDerivAt_id' x).div_const B0).const_add (1:ℝ);have h0:=h5.rpow_const (p:=1-(j:ℝ)) (Or.inl h7.ne');have h6:=h0.const_mul (-(B0/((j:ℝ)-1)))
convert h6 using 1
have h3:(1-(j:ℝ))-1=-(j:ℝ):=by ring
rw[h3];field_simp [h1.ne',h4.ne'];ring}
 have l:∀ x∈be R,0<=(1+x/B0)^(-(j:ℝ)):=fun x hx=>
  vg (by have : 0<=x:=hR.trans (le_of_lt hx);positivity) _
 have o:a7 F u4 (nhds 0):=by{
have z:a7 (fun x:ℝ=>1+x/B0) u4 u4:=by
 have h2:a7 (fun x:ℝ=>x/B0) u4 u4:=Filter.Tendsto.atTop_div_const h1 Filter.tendsto_id;exact Filter.tendsto_atTop_add_const_left u4 1 h2
have h8:a7 (fun x:ℝ=>(1+x/B0)^(-((j:ℝ)-1))) u4 (nhds 0):=(tendsto_rpow_neg_atTop h4).comp z
have ha:a7 (fun x:ℝ=>(1+x/B0)^(1-(j:ℝ))) u4 (nhds 0):=by
 simpa[show -((j:ℝ)-1)=1-(j:ℝ) by ring] using h8
simpa[F] using ha.const_mul (-(B0/((j:ℝ)-1)))}
 have v:IntegrableOn (fun x:ℝ=>(1+x/B0)^(-(j:ℝ))) (be R) volume:=integrableOn_Ioi_deriv_of_nonneg' i l o;have h9:=integral_Ioi_of_hasDerivAt_of_tendsto' i v o;refine ⟨v,?_⟩;rw[h9];dsimp only[F];ring
private lemma qaw {f:ℝ->ℝ} (i:∀ x,f (-x)=f x) (R:ℝ) :(∫ x in Set.Iio (-R),f x)=∫ x in be R,f x:=by
 rw[<-t7,<-integral_comp_neg_Ioi R];simp only[i]
lemma q7l {B0:ℝ} {j:ℕ} (ha:0< B0) (hj:2<=j) :wl (fun x:ℝ=>(1+|x| / B0)^(-(j:ℝ))) volume/\(∫ x:ℝ,(1+|x| / B0)^(-(j:ℝ)))=2*B0/((j:ℝ)-1):=by{
obtain ⟨i,l⟩:=qav ha zo hj
have o:IntegrableOn (fun x:ℝ=>(1+|x| / B0)^(-(j:ℝ))) (be 0) volume:=
 i.congr_fun (fun x hx=>by rw[wi hx]) b5
have h5:IntegrableOn (fun x:ℝ=>(1+|x| / B0)^(-(j:ℝ))) (Set.Iio 0) volume:=by
 rw[<-integrable_indicator_iff measurableSet_Iio];have h1:wl (fun x:ℝ=>Set.indicator (be (0:ℝ)) (fun t=>(1+|t| / B0)^(-(j:ℝ))) (-x)) volume:=((integrable_indicator_iff b5).mpr o).comp_neg;refine h1.congr (qn fun x=>?_)
 by_cases hx:x<0
 . have hp:0 < -x:=(by linarith);simp[Set.indicator,hx,hp]
 . have hp:¬ (0 < -x):=(by linarith);simp[Set.indicator,hx,hp]
have h4:IntegrableOn (fun x:ℝ=>(1+|x| / B0)^(-(j:ℝ))) (Set.Iio 0∪be 0) volume:=h5.union o
have h7:(Set.Iio (0:ℝ)∪be 0) =ᵐ[volume] Set.univ:=by
 change volume {x:ℝ | ¬ (x∈Set.Iio (0:ℝ)∪be 0<->x∈Set.univ)}=0
 have h9:{x:ℝ | ¬ (x∈Set.Iio (0:ℝ)∪be 0<->x∈Set.univ)}={0}:=by
  ext x;simp only[nq,jk,iff_true,th,lh,k5,Set.mem_singleton_iff,not_or,rd];exact ⟨fun ⟨h1,h2⟩=>xn h2 h1,fun h=>⟨by linarith,by linarith⟩⟩
 rw[h9,Real.volume_singleton]
have h8:wl (fun x:ℝ=>(1+|x| / B0)^(-(j:ℝ))) volume:=by
 rw[<-integrableOn_univ];exact h4.congr_set_ae h7.symm
refine ⟨h8,?_⟩;have h3:(∫ x:ℝ,(1+|x| / B0)^(-(j:ℝ)))=(∫ x in Set.Iio 0,(1+|x| / B0)^(-(j:ℝ)))+(∫ x in be 0,(1+|x| / B0)^(-(j:ℝ))):=by rw[<-MeasureTheory.setIntegral_univ,<-setIntegral_congr_set h7,setIntegral_union (mh.mpr fun x h1 h2=>lt_asymm (lh.mp h1) (k5.mp h2)) b5 h5 o]
have v:(∫ x in Set.Iio 0,(1+|x| / B0)^(-(j:ℝ)))=∫ x in be 0,(1+|x| / B0)^(-(j:ℝ)):=by
 simpa only [neg_zero] using qaw
  (f:=fun x:ℝ=>(1+|x| / B0)^(-(j:ℝ))) (fun x=>by simp[]) 0
have z:(∫ x in be 0,(1+|x| / B0)^(-(j:ℝ)))=B0/((j:ℝ)-1):=by
 have h0:(∫ x in be 0,(1+|x| / B0)^(-(j:ℝ)))=∫ x in be 0,(1+x/B0)^(-(j:ℝ)):=
  gp b5 fun x hx=>by rw[wi hx]
 rw[h0,l];simp
rw[h3,v,z];ring}
lemma qdi {B0 B1:ℝ} {j:ℕ}
  (h4:0< B0) (h5:0<=B1) (hj:2<=j) :
  wl (fun x:ℝ=>if B1 < |x| then (1+|x| / B0)^(-(j:ℝ)) else 0) volume/\(∫ x:ℝ,if B1 < |x| then (1+|x| / B0)^(-(j:ℝ)) else 0)=2*B0/((j:ℝ)-1)*(1+B1/B0)^(1-(j:ℝ)):=by
 have l:MeasurableSet {x:ℝ | B1 < |x|}:=measurableSet_lt measurable_const measurable_norm
 have h6:{x:ℝ | B1 < |x|}=Set.Iio (-B1)∪be B1:=by{
ext x;simp only[nq,th,lh,k5,lt_abs];constructor
. rintro (h | h);exact Or.inr h;exact Or.inl (by linarith)
. rintro (h | h);exact Or.inr (by linarith);exact Or.inl h}
 have i:=(q7l h4 hj).1
 have h0:(fun x:ℝ=>if B1 < |x| then (1+|x| / B0)^(-(j:ℝ)) else 0)=Set.indicator {x:ℝ | B1 < |x|} (fun x:ℝ=>(1+|x| / B0)^(-(j:ℝ))):=by
  funext x;simp[Set.indicator]
 refine ⟨by rw[h0];exact i.indicator l,?_⟩
 rw[h0,integral_indicator l,h6]
 have h3:Disjoint (Set.Iio (-B1)) (be B1):=
  mh.mpr fun x h1 h2=>by linarith [lh.mp h1,k5.mp h2]
 rw[setIntegral_union h3 b5 i.integrableOn i.integrableOn]
 have o:(∫ x in Set.Iio (-B1),(1+|x| / B0)^(-(j:ℝ)))=∫ x in be B1,(1+|x| / B0)^(-(j:ℝ)):=qaw
   (f:=fun x:ℝ=>(1+|x| / B0)^(-(j:ℝ))) (fun x=>by simp[]) B1
 have v:(∫ x in be B1,(1+|x| / B0)^(-(j:ℝ)))=B0/((j:ℝ)-1)*(1+B1/B0)^(1-(j:ℝ)):=by{
have z:(∫ x in be B1,(1+|x| / B0)^(-(j:ℝ)))=∫ x in be B1,(1+x/B0)^(-(j:ℝ)):=gp b5 fun x hx=>by
  rw[wi (sv h5 hx)]
rw[z,(qav h4 h5 hj).2]}
 rw[o,v];ring
lemma qki {F:ℝ->ℝ->ℂ} {G:ℝ->ℝ->ℝ}
  {C_F B0 B1 E_bulk E_tail:ℝ} {j:ℕ}
  (j0:0<=C_F) (hm:0< B0) (hp:0<=B1) (j1:0<=E_bulk) (j2:0<=E_tail)
  (hj:2<=j)
  (hd:∀ t u,0<=G t u)
  (h9:∀ t u,‖F t u‖<=C_F*(1+|t| / B0)^(-(j:ℝ))*(1+|u| / B0)^(-(j:ℝ)))
  (he:∀ t u,G t u<=E_tail)
  (hb:∀ t u,|t|<=B1->|u|<=B1->G t u<=E_bulk)
  (z:∀ u,wl (fun t=>‖F t u‖*G t u) volume)
  (h0:wl (fun u=>∫ t,‖F t u‖*G t u) volume) :
  (∫ u:ℝ,∫ t:ℝ,‖F t u‖*G t u)<=C_F*(2*B0/((j:ℝ)-1))^2*(E_bulk+2*E_tail*(1+B1/B0)^(1-(j:ℝ))):=by
 let w:ℝ->ℝ:=fun x=>(1+|x| / B0)^(-(j:ℝ));let o:ℝ->ℝ:=fun x=>if B1 < |x| then (1+|x| / B0)^(-(j:ℝ)) else 0;obtain ⟨i,h7⟩:=q7l hm hj;obtain ⟨l,h5⟩:=qdi hm hp hj;have v:∀ x,0<=w x:=fun x=>vg (by positivity) _
 have h8:∀ x,0<=o x:=fun x=>by dsimp only[o];split_ifs;exact v x;exact zo
 have h6:∀ u:ℝ,(∫ t:ℝ,‖F t u‖*G t u)<=(C_F*E_bulk*(2*B0/((j:ℝ)-1))+C_F*E_tail*(2*B0/((j:ℝ)-1))*(1+B1/B0)^(1-(j:ℝ)))*w u+(C_F*E_tail*(2*B0/((j:ℝ)-1)))*o u:=by{
intro u
have hq:∀ t:ℝ,‖F t u‖*G t u<=(C_F*E_bulk*w u)*w t+(C_F*E_tail*w u)*o t+(C_F*E_tail*o u)*w t:=by{
intro t;have hn:‖F t u‖<=C_F*w t*w u:=h9 t u
by_cases hi:|t|<=B1/\|u|<=B1
. have h1:=ql hn (hb t u hi.1 hi.2) (hd t u) (by positivity)
  have h2:0<=(C_F*E_tail*w u)*o t:=qs (by positivity) (h8 t)
  have h3:0<=(C_F*E_tail*o u)*w t:=qs (by positivity) (v t)
  linarith
. have h1:=ql hn (he t u) (hd t u) (by positivity)
  have hl:0<=(C_F*E_bulk*w u)*w t:=qs (by positivity) (v t)
  by_cases ht:B1 < |t|
  {
have hf:o t=w t:=v8 ht
have h3:0<=(C_F*E_tail*o u)*w t:=qs (by positivity) (v t)
rw[hf];linarith}
  {
have hu:B1 < |u|:=by
 by_contra hnu;exact hi ⟨rd.mp ht,rd.mp hnu⟩
have hg:o u=w u:=v8 hu;have h2:0<=(C_F*E_tail*w u)*o t:=qs (by positivity) (h8 t)
rw[hg];linarith}}
have ha:wl (fun t=>(C_F*E_bulk*w u)*w t+(C_F*E_tail*w u)*o t+(C_F*E_tail*o u)*w t) volume:=((i.const_mul _).add (l.const_mul _)).add (i.const_mul _)
calc
 (∫ t:ℝ,‖F t u‖*G t u)
     <= ∫ t:ℝ,((C_F*E_bulk*w u)*w t+(C_F*E_tail*w u)*o t+(C_F*E_tail*o u)*w t):=integral_mono (z u) ha hq
 _ = (C_F*E_bulk*w u)*(∫ t,w t)+(C_F*E_tail*w u)*(∫ t,o t)+(C_F*E_tail*o u)*(∫ t,w t):=by{
have ho:wl (fun t=>(C_F*E_bulk*w u)*w t+(C_F*E_tail*w u)*o t) volume:=(i.const_mul _).add (l.const_mul _);rw[f8 ho (i.const_mul _),f8 (i.const_mul _) (l.const_mul _),wf,wf,wf]}
 _ = _:=by rw[h7,h5];ring}
 have h4:wl (fun u=>(C_F*E_bulk*(2*B0/((j:ℝ)-1))+C_F*E_tail*(2*B0/((j:ℝ)-1))*(1+B1/B0)^(1-(j:ℝ)))*w u+(C_F*E_tail*(2*B0/((j:ℝ)-1)))*o u) volume:=(i.const_mul _).add (l.const_mul _)
 calc
  (∫ u:ℝ,∫ t:ℝ,‖F t u‖*G t u)
     <= ∫ u:ℝ,((C_F*E_bulk*(2*B0/((j:ℝ)-1))+C_F*E_tail*(2*B0/((j:ℝ)-1))*(1+B1/B0)^(1-(j:ℝ)))*w u+(C_F*E_tail*(2*B0/((j:ℝ)-1)))*o u):=integral_mono h0 h4 h6
  _ = (C_F*E_bulk*(2*B0/((j:ℝ)-1))+C_F*E_tail*(2*B0/((j:ℝ)-1))*(1+B1/B0)^(1-(j:ℝ)))*(∫ u,w u)+(C_F*E_tail*(2*B0/((j:ℝ)-1)))*(∫ u,o u):=by rw[integral_add (i.const_mul _) (l.const_mul _),wf,wf]
  _ = C_F*(2*B0/((j:ℝ)-1))^2*(E_bulk+2*E_tail*(1+B1/B0)^(1-(j:ℝ))):=by rw[h7,h5];ring
lemma qfp {Θ eps:ℝ} (hΘlo:1/2<=Θ) (hΘhi:Θ<1)
  (h3:q7f Θ) (h4:0< eps) :
  ∃ C_M:ℝ,1<=C_M/\∀ (Q H M Z T:ℕ) [NeZero Q] [NeZero H],1<=M->8<=Z->1<=T->T<=M->∀ (χ:DirichletCharacter ℂ Q) (t0:ℝ),‖(M:ℂ)⁻¹*∑ m∈q8 M (2*M),χ (m:ZMod Q)*(if m.Coprime H then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 Z m*(m:ℂ)^((t0:ℂ)*I)‖<=2*C_M*((Q:ℝ)*(H:ℝ)*(2+|t0|))^eps*(T:ℝ)*((2*M:ℕ):ℝ)^(q0a Θ+eps)/(M:ℝ)+192*qb 6*(Z:ℝ)^6*(T:ℝ)^(-(1/q3 (Z:ℝ))):=by
 obtain ⟨C,hC,z⟩:=qdp hΘlo hΘhi h3 h4;refine ⟨C,hC,?_⟩;intro Q H M Z T _ _ hM hZ hT hTM χ t0;have hM_pos:(0:ℝ)<(M:ℝ):=by exact_mod_cast hM
 have l :(∑ m∈q8 M (2*M),χ (m:ZMod Q)*(if m.Coprime H then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 Z m*(m:ℂ)^((t0:ℂ)*I))=(∑ m∈q9 1 (2*M),χ (m:ZMod Q)*(if m.Coprime H then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 Z m*(m:ℂ)^((t0:ℂ)*I)) - (∑ m∈q9 1 M,χ (m:ZMod Q)*(if m.Coprime H then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 Z m*(m:ℂ)^((t0:ℂ)*I)):=by{
have h0:Disjoint (q9 1 M) (q8 M (2*M)):=wr.mpr fun m h1 h2=>by
 have:=(qk.mp h1).2;have:=(qr.mp h2).1;omega
have v:q9 1 (2*M)=q9 1 M∪q8 M (2*M):=by ext m;simp only[qk,bp,qr];omega
rw[v,x7 h0,sk]}
 have h1:=z Q H (2*M) Z T (by omega) hZ hT (by omega) χ t0
 have h2:=z Q H M Z T hM hZ hT hTM χ t0;have h8:=q58 hΘlo hΘhi
 have i:(M:ℝ)^(q0a Θ+eps)<=((2*M:ℕ):ℝ)^(q0a Θ+eps):=
  z2 (qf M) (by exact_mod_cast (by omega:M<=2*M)) (by linarith)
 rw[vn,norm_inv,bh,l,inv_mul_eq_div,vy hM_pos];have h5:=(nf _ _).trans (zb h1 h2)
 have o:C*((Q:ℝ)*(H:ℝ)*(2+|t0|))^eps*(T:ℝ)*(M:ℝ)^(q0a Θ+eps)<=C*((Q:ℝ)*(H:ℝ)*(2+|t0|))^eps*(T:ℝ)*((2*M:ℕ):ℝ)^(q0a Θ+eps):=
  q5 i (by positivity)
 have h6:((2*M:ℕ):ℝ)=2*(M:ℝ):=by push_cast;ring
 calc
  ‖_-_‖<=(2*C*((Q:ℝ)*(H:ℝ)*(2+|t0|))^eps*(T:ℝ)*((2*M:ℕ):ℝ)^(q0a Θ+eps))+192*qb 6*(M:ℝ)*(Z:ℝ)^6*(T:ℝ)^(-(1/q3 (Z:ℝ))):=by
    rw[h6] at h5 o ⊢;linarith
  _ = (2*C*((Q:ℝ)*(H:ℝ)*(2+|t0|))^eps*(T:ℝ)*((2*M:ℕ):ℝ)^(q0a Θ+eps)/(M:ℝ)+192*qb 6*(Z:ℝ)^6*(T:ℝ)^(-(1/q3 (Z:ℝ))))*(M:ℝ):=by field_simp [hM_pos.ne']
end FourierCutoffAndRoughMoebius
section MajorArcInputAndTotalBound
lemma qo6 {w a:ℝ->ℝ}
   (o:∀ ξ,0<=w ξ) (_h6:∀ ξ,0<=a ξ)
   (z:wl w volume)
   (l:wl (fun ξ=>w ξ*a ξ) volume)
   (i:wl (fun ξ=>w ξ*(a ξ)^2) volume) :
   (∫ ξ:ℝ,w ξ*a ξ)^2<=(∫ ξ:ℝ,w ξ)*(∫ ξ:ℝ,w ξ*(a ξ)^2):=by
 let W:=∫ ξ:ℝ,w ξ;let S1:=∫ ξ:ℝ,w ξ*a ξ;let S2:=∫ ξ:ℝ,w ξ*(a ξ)^2;have h3:0<=W:=p9 o
 by_cases h2:W=0
 {
have h4:∀ᵐ ξ ∂volume,w ξ=0:=(integral_eq_zero_iff_of_nonneg o z).mp h2
have h1:S1=0:=integral_eq_zero_of_ae (h4.mono fun ξ hξ=>by simp[hξ])
change S1^2<=W*S2;rw[h1,h2];norm_num}
 {
have v:0< W:=ki h3 (Ne.symm h2);let c:ℝ:=S1/W;have h5:0<=∫ ξ:ℝ,w ξ*(a ξ - c)^2:=p9 fun ξ=>qs (o ξ) (z4 _)
have heq:(fun ξ=>w ξ*(a ξ - c)^2)=fun ξ=>(w ξ*(a ξ)^2-(2*c)*(w ξ*a ξ))+(c^2)*w ξ:=by
 funext ξ;ring
have h0:wl (fun ξ=>w ξ*(a ξ)^2-(2*c)*(w ξ*a ξ)) volume:=i.sub (l.const_mul (2*c));rw[heq,f8 h0 (z.const_mul (c^2)),on i (l.const_mul (2*c)),wf,wf] at h5;have h8:0<=W*(S2-2*c*S1+c^2*W):=qs v.le h5;have h7:W*(S2-2*c*S1+c^2*W)=W*S2-S1^2:=(by dsimp only[c];field_simp [v.ne'];ring);linarith}
def q2w (M h Z:ℕ) (v0:ℝ) (Q:ℕ) (χ:DirichletCharacter ℂ Q) (t:ℝ):ℂ:=(M:ℂ)⁻¹*∑ m∈q8 M (2*M),χ (m:ZMod Q)*(if m.Coprime h then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 Z m*(m:ℂ)^(((t+v0:ℝ):ℂ)*I)
def q30 (N:ℕ) (β:ℕ->ℂ) (Q:ℕ) (χ:DirichletCharacter ℂ Q) (t:ℝ):ℂ:=(N:ℂ)⁻¹*∑ n∈q8 N (2*N),β n*χ (n:ZMod Q)*(n:ℂ)^((t:ℂ)*I)
def q34 (A_set:Finset ℕ) (V Y ω:ℝ) (η:ℕ->ℂ)
  (Q:ℕ) (χ:DirichletCharacter ℂ Q) (t:ℝ):ℂ:=
 ((Y*V:ℝ):ℂ)⁻¹*∑ b∈A_set,η b*q2h (-ω*(b:ℝ)/Y)*χ (b:ZMod Q)*(b:ℂ)^((t:ℂ)*I)
def q72 (A_set:Finset ℕ) (M N q h Z:ℕ) (V Y v0 ω:ℝ) (j:ℤ)
  (η β:ℕ->ℂ) (K_sep:ℝ->ℕ->ℕ->ℕ->ℕ->ℕ->ℕ->ℂ):ℂ:=
 ((V^2:ℝ):ℂ)⁻¹*∑ a∈A_set,∑ b∈A_set,η a*η b*∑ m∈q8 M (2*M),∑ r∈q8 M (2*M),∑ n∈q8 N (2*N),∑ s∈q8 N (2*N),(((if m.Coprime h then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 Z m*(m:ℂ)^((v0:ℂ)*I))*star ((if r.Coprime h then (1:ℂ) else 0)*((wq r:ℤ):ℂ)*q25 Z r*(r:ℂ)^((v0:ℂ)*I))*β n*star (β s))*(q51 q h (-j) (b*m*n) (a*r*s)*q2h ((-(j:ℝ))*(b:ℝ)/(q:ℝ))*q2h ((j:ℝ)*(a:ℝ)/(q:ℝ))*q2h (-ω*(b:ℝ)/Y)*q2h (ω*(a:ℝ)/Y)*K_sep ω a b m n r s)
structure MajorArcInput where
 X:ℕ
 M:ℕ
 N:ℕ
 h:ℕ
 Z:ℕ
 Y:ℝ
 L:ℝ
 A0:ℝ
 C_beta:ℝ
 C_0:ℝ
 K_h:ℝ
 C_eta:ℝ
 C_P:ℝ
 C_B:ℝ
 C_F:ℕ->ℝ
 V:ℝ
 v0:ℝ
 A_set:Finset ℕ
 η:ℕ->ℂ
 β:ℕ->ℂ
 dyadP:Finset ℕ
 S_P:ℕ->Finset ℕ
 v_P:ℕ->ℕ->ℂ
 g_hat:ℝ->ℝ->ℂ
 F_hat:ℝ->ℝ->ℝ->ℂ
 K_sep:ℝ->ℕ->ℕ->ℕ->ℕ->ℕ->ℕ->ℂ
 hMN:M*N=X
 hM_pos:1<=M
 hN_pos:1<=N
 hh_pos:1<=h
 hZ_ge:8<=Z
 hX_ge:2<=X
 hY_pos:0< Y
 hV_pos:0< V
 hL_eq:L=q3 (X:ℝ)
 hL_ge:1<=L
 hA0_nn:0<=A0
 hCbeta_nn:0<=C_beta
 hC0_nn:0<=C_0
 hKh_pos:0< K_h
 hCeta_nn:0<=C_eta
 hCP_nn:0<=C_P
 hCB_nn:0<=C_B
 hCF_nn:∀ j,0<=C_F j
 hv0_le:|v0|<=(X:ℝ)^C_0
 h_ratio:(X:ℝ)<=K_h*(h:ℝ)
 hQmax_le_Z:⌊L^A0⌋₊<=Z
 h_A_cop:∀ a∈A_set,∀ q∈q9 1 ⌊L^A0⌋₊,a.Coprime (q*h)
 h_β_bound:∀ n∈q8 N (2*N),‖β n‖<=L^C_beta
 h_β_cop:∀ n∈q8 N (2*N),β n≠0->n.Coprime h/\∀ p∈n.primeFactors,Z< p
 h_dyadP_card:(dyadP.card:ℝ)<=C_P*L
 h_S_P:∀ P∈dyadP,2<=P/\∀ p∈S_P P,vm p/\P<=p/\p<2*P/\∀ q∈q9 1 ⌊L^A0⌋₊,p.Coprime (q*h)
 h_v_P:∀ P∈dyadP,∀ p∈S_P P,‖v_P P p‖<=1
 h_B_sup:∀ (q:ℕ),q∈q9 1 ⌊L^A0⌋₊->∀ ω∈wg (-2*L^A0) (2*L^A0),∀ (χ:DirichletCharacter ℂ (q*h)) (t:ℝ),‖q34 A_set V Y ω η (q*h) χ t‖<=C_B/\‖q34 A_set V Y (-ω) η (q*h) χ t‖<=C_B
 h_g_hat_int:∀ ω∈wg (-2*L^A0) (2*L^A0),wl (fun ξ=>‖g_hat ω ξ‖) volume/\(∫ ξ:ℝ,‖g_hat ω ξ‖)<=C_eta*(1+|ω|)
 h_B_mellin:∀ (q:ℕ),q∈q9 1 ⌊L^A0⌋₊->∀ ω∈wg (-2*L^A0) (2*L^A0),∀ (χ:DirichletCharacter ℂ (q*h)) (t:ℝ),‖q34 A_set V Y ω η (q*h) χ t‖<=∫ ξ:ℝ,‖g_hat ω ξ‖*‖∑ P∈dyadP,q2l (S_P P) (v_P P) (q*h) χ (t+ξ)‖/\‖q34 A_set V Y (-ω) η (q*h) χ t‖<=∫ ξ:ℝ,‖g_hat ω ξ‖*‖∑ P∈dyadP,q2l (S_P P) (v_P P) (q*h) χ (t+ξ)‖
 h_B_mellin_meas:∀ (q:ℕ),q∈q9 1 ⌊L^A0⌋₊->∀ ω∈wg (-2*L^A0) (2*L^A0),∀ (χ:DirichletCharacter ℂ (q*h)) (t:ℝ),AEStronglyMeasurable (fun ξ:ℝ=>‖∑ P∈dyadP,q2l (S_P P) (v_P P) (q*h) χ (t+ξ)‖) volume
 h_K_sep:∀ ω∈wg (-2*L^A0) (2*L^A0),∀ a∈A_set,∀ b∈A_set,∀ m∈q8 M (2*M),∀ r∈q8 M (2*M),∀ n∈q8 N (2*N),∀ s∈q8 N (2*N),K_sep ω a b m n r s=∫ u:ℝ,∫ t:ℝ,F_hat ω t u*(((Y*(X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*((b*m*n:ℕ):ℂ)^((t:ℂ)*I)*((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I)
 h_F_decay:∀ j:ℕ,2<=j->∀ ω∈wg (-2*L^A0) (2*L^A0),∀ t u:ℝ,‖F_hat ω t u‖<=C_F j*(1+|t| / (1+|ω|))^(-(j:ℝ))*(1+|u| / (1+|ω|))^(-(j:ℝ))
 h_F_meas:∀ ω∈wg (-2*L^A0) (2*L^A0),(∀ u:ℝ,AEStronglyMeasurable (fun t:ℝ=>F_hat ω t u) volume)/\AEStronglyMeasurable (Function.uncurry (fun u t:ℝ=>F_hat ω t u)) (volume.prod volume)
 h_pullback_int:∀ (q:ℕ),q∈q9 1 ⌊L^A0⌋₊->∀ ω∈wg (-2*L^A0) (2*L^A0),∀ (a b m r n s:ℕ),(∀ u:ℝ,wl (fun t:ℝ=>F_hat ω t u*(((Y*(X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*((b*m*n:ℕ):ℂ)^((t:ℂ)*I)*((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I)) volume)/\wl (fun u:ℝ=>∫ t:ℝ,F_hat ω t u*(((Y*(X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*((b*m*n:ℕ):ℂ)^((t:ℂ)*I)*((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I)) volume
def q8l (D:MajorArcInput):ℂ:=(D.Y:ℂ)⁻¹*∑ q∈q9 1 ⌊D.L^D.A0⌋₊,∑ j∈(qi q).filter (fun j=>j.Coprime q),∫ ω in wg (-2*D.L^D.A0) (2*D.L^D.A0),q72 D.A_set D.M D.N q D.h D.Z D.V D.Y D.v0 ω (j:ℤ) D.η D.β D.K_sep
private lemma q8d (D:MajorArcInput)
  {q:ℕ} (h5:1<=q) [NeZero (q*D.h)]
  (i:ℝ) (h9:ℕ->ℂ)
  (h8:∀ n∈q8 D.N (2*D.N),‖h9 n‖<=D.L^D.C_beta) (t:ℝ) :
  (((q*D.h).totient:ℝ)⁻¹*∑ χ:DirichletCharacter ℂ (q*D.h),‖q2w D.M D.h D.Z i (q*D.h) χ t*q30 D.N h9 (q*D.h) χ t‖^2)<=(4*(D.L^D.C_beta)^2/(D.X:ℝ))*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3:=by
 have o:0<=D.L^D.C_beta:=vg (by linarith [D.hL_ge]) _
 let v:ℕ->ℂ:=fun m=>(if m.Coprime D.h then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 D.Z m*(m:ℂ)^((i:ℂ)*I)
 have h7:∀ m∈q8 D.M (2*D.M),‖v m‖<=1:=fun m hm=>by{
have l:0< m:=by have:=(qr.mp hm).1;have:=D.hM_pos;omega
dsimp only[v];rw[vn,vn,vn,yg l];simp only[mul_I_re,ofReal_im,neg_zero,cj,wh];have h1:‖if m.Coprime D.h then (1:ℂ) else 0‖<=1:=by split_ifs <;> simp
have h2:‖((wq m:ℤ):ℂ)‖<=1:=by rw[tn];exact_mod_cast yh (n:=m)
have h3:‖q25 D.Z m‖<=1:=by unfold q25;split_ifs <;> simp
exact (ql (ql h1 h2 (v7 _) wm) h3 (v7 _) (by norm_num)).trans_eq (by norm_num)}
 have h6:∀ χ:DirichletCharacter ℂ (q*D.h),q2w D.M D.h D.Z i (q*D.h) χ t=(D.M:ℂ)⁻¹*∑ m∈q8 D.M (2*D.M),v m*χ (m:ZMod (q*D.h))*(m:ℂ)^((t:ℂ)*I):=fun χ=>by{
unfold q2w;refine qt ((D.M:ℂ)⁻¹*·) (q6 rfl fun m hm=>?_);have l:0< m:=by have:=(qr.mp hm).1;have:=D.hM_pos;omega
have z:(m:ℂ)^(((t+i:ℝ):ℂ)*I)=(m:ℂ)^((i:ℂ)*I)*(m:ℂ)^((t:ℂ)*I):=by
 rw[<-nl _ _ (by exact_mod_cast l.ne')];congr 1;push_cast;ring
dsimp only[v];rw[z];ring}
 simp_rw[h6,q30];have h4:=qe9 (Q:=q*D.h) D.hM_pos D.hN_pos wm o h7 h8 t;rw[D.hMN] at h4
 have hb:4*(D.X:ℝ)/((q*D.h:ℕ):ℝ)<=4*D.K_h:=by{
have hg:(1:ℝ)<=(q:ℝ):=by exact_mod_cast h5
have hf:(0:ℝ)<(D.h:ℝ):=by exact_mod_cast D.hh_pos
rw[vy (by exact_mod_cast yf h5 D.hh_pos)];push_cast;nlinarith [D.h_ratio,D.hKh_pos]}
 have h0:0<=q3 ((4*D.X:ℕ):ℝ):=
  w7 (by exact_mod_cast (by have:=D.hX_ge;omega:1<=4*D.X))
 refine h4.trans ?_;have h1:4*1^2*(D.L^D.C_beta)^2/(D.X:ℝ)=4*(D.L^D.C_beta)^2/(D.X:ℝ):=by ring
 rw[h1];exact q7 (q5 (by linarith) (by positivity)) (by positivity)
private lemma qcf {ι α E:Type*} [TopologicalSpace α]
  [AddCommMonoid E] [TopologicalSpace E] [ContinuousAdd E]
  (s:Finset ι) (f:ι->α->E) (l:∀ i∈s,Continuous (f i)) :
  Continuous (fun a:α=>∑ i∈s,f i a):=by
 induction s using z5 with
 | empty=>simpa using (continuous_const:Continuous fun _ : α=>(0:E))
 | @insert a s ha ih=>
  have heq:(fun x:α=>∑ i∈insert a s,f i x)=fun x:α=>f a x+∑ i∈s,f i x:=by
   funext x;exact yv ha
  rw[heq];exact (l a (vo a s)).add (ih fun i hi=>l i (qv hi))
private lemma qcg {ι E:Type*} [NormedAddCommGroup E]
  (s:Finset ι) (f:ι->ℝ->E) (l:∀ i∈s,wl (f i) volume) :
  wl (fun x:ℝ=>∑ i∈s,f i x) volume:=by
 induction s using z5 with
 | empty=>simp
 | @insert a s ha ih=>
  have heq:(fun x:ℝ=>∑ i∈insert a s,f i x)=fun x:ℝ=>f a x+∑ i∈s,f i x:=by
   funext x;exact yv ha
  rw[heq];exact (l a (vo a s)).add (ih fun i hi=>l i (qv hi))
private lemma qa4 {ι E:Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  (s:Finset ι) (f:ι->ℝ->E) (l:∀ i∈s,wl (f i) volume) :
  (∫ x:ℝ,∑ i∈s,f i x)=∑ i∈s,∫ x:ℝ,f i x:=by
 induction s using z5 with
 | empty=>simp
 | @insert a s ha ih=>
  have heq:(fun x:ℝ=>∑ i∈insert a s,f i x)=fun x:ℝ=>f a x+∑ i∈s,f i x:=by
   funext x;exact yv ha
  rw[heq,f8 (l a (vo a s)) (qcg s f fun i hi=>l i (qv hi)),yv ha,ih fun i hi=>l i (qv hi)]
private lemma qdj (D:MajorArcInput) {Q:ℕ}
  (o:DirichletCharacter ℂ Q) (t:ℝ) :
  Continuous (fun ξ:ℝ=>∑ P∈D.dyadP,‖q2l (D.S_P P) (D.v_P P) Q o (t+ξ)‖^2):=by
 refine qcf _ _ fun P hP=>(Continuous.norm ?_).pow 2;unfold q2l;refine qcf _ _ fun p hp=>?_;have i:(0:ℝ)<(p:ℝ):=by exact_mod_cast (Nat.Prime.pos ((D.h_S_P P hP).2 p hp).1)
 refine Continuous.div_const (Continuous.mul continuous_const ?_) _
 have l:(fun ξ:ℝ=>(p:ℂ)^(((t+ξ:ℝ):ℂ)*I))=fun ξ:ℝ=>wo (Complex.log (p:ℂ)*(((t+ξ:ℝ):ℂ)*I)):=by
  funext ξ;rw[zs (by exact_mod_cast i.ne')]
 rw[l]
 exact bu.comp
  (continuous_const.mul ((g7.comp (continuous_const.add continuous_id)).mul continuous_const))
private lemma qoh (D:MajorArcInput)
  {q:ℕ} (h6:q∈q9 1 ⌊D.L^D.A0⌋₊) [NeZero q] [NeZero D.h] [NeZero (q*D.h)]
  (ψ:DirichletCharacter ℂ q) (i:ℝ) (v:ℕ->ℂ)
  (hf:∀ n∈q8 D.N (2*D.N),‖v n‖<=D.L^D.C_beta) (t:ℝ)
  {Δ M_sup G_HM:ℝ} (_h9:0<=M_sup) (ha:0<=G_HM)
  (h0:∀ χ:DirichletCharacter ℂ (q*D.h),‖q2w D.M D.h D.Z i (q*D.h) χ t‖<=M_sup)
  (l:∀ P∈D.dyadP,∀ ξ:ℝ,
   let Xbad:=qa.filter fun χ:DirichletCharacter ℂ (q*D.h)=>Δ<‖q2l (D.S_P P) (D.v_P P) (q*D.h)
     (χ*qj (v6 q D.h) ψ) (t+ξ)‖
   (∑ χ∈Xbad,‖q30 D.N v (q*D.h) χ t‖^2)<=(D.L^D.C_beta)^2*(1+G_HM))
  {P:ℕ} (hP:P∈D.dyadP) (ξ:ℝ) :
  (((q*D.h).totient:ℝ)⁻¹*∑ χ:DirichletCharacter ℂ (q*D.h),‖q2l (D.S_P P) (D.v_P P) (q*D.h) (χ*qj (v6 q D.h) ψ) (t+ξ)‖^2*‖q2w D.M D.h D.Z i (q*D.h) χ t*q30 D.N v (q*D.h) χ t‖^2)<=Δ^2*((4*(D.L^D.C_beta)^2/(D.X:ℝ))*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3)+(2*q3 ((q*D.h:ℕ):ℝ)+2)/((q*D.h:ℕ):ℝ)*M_sup^2*(D.L^D.C_beta)^2*(1+G_HM):=by
 have he:1<=q:=(qk.mp h6).1;have z:1<=q*D.h:=yf he D.hh_pos;have h4:(0:ℝ)<((q*D.h).totient:ℝ):=by exact_mod_cast m6.mpr z
 let E_orth:ℝ:=(4*(D.L^D.C_beta)^2/(D.X:ℝ))*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3;let E_large:ℝ:=(2*q3 ((q*D.h:ℕ):ℝ)+2)/((q*D.h:ℕ):ℝ)*M_sup^2*(D.L^D.C_beta)^2*(1+G_HM);let MN (χ:DirichletCharacter ℂ (q*D.h)):ℝ:=‖q2w D.M D.h D.Z i (q*D.h) χ t*q30 D.N v (q*D.h) χ t‖^2
 let Psq (χ:DirichletCharacter ℂ (q*D.h)):ℝ:=‖q2l (D.S_P P) (D.v_P P) (q*D.h)
   (χ*qj (v6 q D.h) ψ) (t+ξ)‖^2
 have o:(((q*D.h).totient:ℝ)⁻¹*∑ χ,MN χ)<=E_orth:=q8d D he i v hf t
 let Xbad:=qa.filter fun χ:DirichletCharacter ℂ (q*D.h)=>Δ<‖q2l (D.S_P P) (D.v_P P) (q*D.h)
   (χ*qj (v6 q D.h) ψ) (t+ξ)‖
 let Xgood:=qa.filter fun χ:DirichletCharacter ℂ (q*D.h)=>¬ (Δ<‖q2l (D.S_P P) (D.v_P P) (q*D.h) (χ*qj (v6 q D.h) ψ) (t+ξ)‖);have h7:(∑ χ,Psq χ*MN χ)=(∑ χ∈Xgood,Psq χ*MN χ)+(∑ χ∈Xbad,Psq χ*MN χ):=by rw[xm,bw]
 have h8:(((q*D.h).totient:ℝ)⁻¹*∑ χ∈Xgood,Psq χ*MN χ)<=Δ^2*E_orth:=by{
calc
 _ <=((q*D.h).totient:ℝ)⁻¹*∑ χ∈Xgood,Δ^2*MN χ:=q5 (qc fun χ hχ=>q7 (qp (v7 _) (rd.mp (q4.mp hχ).2) 2)
      (z4 _)) (by positivity)
 _ <=((q*D.h).totient:ℝ)⁻¹*∑ χ,Δ^2*MN χ:=
    q5 (nw fun _=>by positivity) (by positivity)
 _ = Δ^2*(((q*D.h).totient:ℝ)⁻¹*∑ χ,MN χ):=by rw[<-qd];ring
 _ <=Δ^2*E_orth:=q5 o (z4 _)}
 have hd:(((q*D.h).totient:ℝ)⁻¹*∑ χ∈Xbad,Psq χ*MN χ)<=E_large:=by{
have h1:(((q*D.h).totient:ℝ)⁻¹)<=(2*q3 ((q*D.h:ℕ):ℝ)+2)/((q*D.h:ℕ):ℝ):=by
 have hi:=ql2 z
 have h2:0<2*q3 ((q*D.h:ℕ):ℝ)+2:=by
  have:=w7 (show (1:ℝ)<=((q*D.h:ℕ):ℝ) by exact_mod_cast z);linarith
 have h5:(0:ℝ)<((q*D.h:ℕ):ℝ):=(by exact_mod_cast z);rw[inv_le_iff_one_le_mul₀ h4,div_mul_eq_mul_div,wd h5,zf];rw[vy h2] at hi;linarith
have h3:(∑ χ∈Xbad,Psq χ*MN χ)<=M_sup^2*((D.L^D.C_beta)^2*(1+G_HM)):=by{
calc
 _ <=∑ χ∈Xbad,1^2*(M_sup^2*‖q30 D.N v (q*D.h) χ t‖^2):=by{
refine qc fun χ _=>?_
have hg:=q85 (by have:=(D.h_S_P P hP).1;omega)
 (fun p hp=>⟨((D.h_S_P P hP).2 p hp).2.1,((D.h_S_P P hP).2 p hp).2.2.1⟩) (D.h_v_P P hP)
 (χ*qj (v6 q D.h) ψ) (t+ξ)
dsimp only[Psq,MN];rw[vn,b6]
exact ql (qp (v7 _) hg 2)
 (q7 (qp (v7 _) (h0 χ) 2) (z4 _))
 (by positivity) (by norm_num)}
 _ = M_sup^2*∑ χ∈Xbad,‖q30 D.N v (q*D.h) χ t‖^2:=by simp only[one_pow,zf,<-qd]
 _ <=M_sup^2*((D.L^D.C_beta)^2*(1+G_HM)):=q5 (l P hP ξ) (z4 _)}
calc
 _ <=((q*D.h).totient:ℝ)⁻¹*(M_sup^2*((D.L^D.C_beta)^2*(1+G_HM))):=
    q5 h3 (by positivity)
 _ <=((2*q3 ((q*D.h:ℕ):ℝ)+2)/((q*D.h:ℕ):ℝ))*(M_sup^2*((D.L^D.C_beta)^2*(1+G_HM))):=
    q7 h1 (by positivity)
 _ = E_large:=by dsimp only[E_large];ring}
 change (((q*D.h).totient:ℝ)⁻¹*∑ χ,Psq χ*MN χ)<=Δ^2*E_orth+E_large;rw[h7,sb];exact zb h8 hd
lemma qce (D:MajorArcInput)
  {q:ℕ} (v:q∈q9 1 ⌊D.L^D.A0⌋₊)
  {i:ℝ} (hm:i∈wg (-2*D.L^D.A0) (2*D.L^D.A0))
  (hw:Bool) (ψ:DirichletCharacter ℂ q) (o:ℝ) (ha:ℕ->ℂ)
  (hv:∀ n∈q8 D.N (2*D.N),‖ha n‖<=D.L^D.C_beta) (t:ℝ)
  {Δ M_sup G_HM:ℝ} (_hΔ:0< Δ) (hd:0<=M_sup) (hg:0<=G_HM)
  (hb:∀ χ:DirichletCharacter ℂ (q*D.h),‖q2w D.M D.h D.Z o (q*D.h) χ t‖<=M_sup)
  (h9:∀ P∈D.dyadP,∀ ξ:ℝ,
   let Xbad:=qa.filter fun χ:DirichletCharacter ℂ (q*D.h)=>Δ<‖q2l (D.S_P P) (D.v_P P) (q*D.h)
     (χ*qj (v6 q D.h) ψ) (t+ξ)‖
   (∑ χ∈Xbad,‖q30 D.N ha (q*D.h) χ t‖^2)<=(D.L^D.C_beta)^2*(1+G_HM)) :
  let ω':=if hw then i else -i
  (((q*D.h).totient:ℝ)⁻¹*∑ χ:DirichletCharacter ℂ (q*D.h),‖q34 D.A_set D.V D.Y ω' D.η (q*D.h) (χ*qj (v6 q D.h) ψ) t*q2w D.M D.h D.Z o (q*D.h) χ t*q30 D.N ha (q*D.h) χ t‖^2)<=(D.C_eta*(1+|i|)*(D.C_P*D.L))^2*(Δ^2*((4*(D.L^D.C_beta)^2/(D.X:ℝ))*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3)+(2*q3 ((q*D.h:ℕ):ℝ)+2)/((q*D.h:ℕ):ℝ)*M_sup^2*(D.L^D.C_beta)^2*(1+G_HM)):=by
 intro ω';have hz:1<=q:=(qk.mp v).1
 have:NeZero q:=⟨by omega⟩
 have:NeZero D.h:=⟨by have:=D.hh_pos;omega⟩
 have:NeZero (q*D.h):=⟨gw (NeZero.ne q) (NeZero.ne D.h)⟩
 have hu:1<=q*D.h:=yf hz D.hh_pos;obtain ⟨l,h0⟩:=D.h_g_hat_int i hm;let E_orth:ℝ:=(4*(D.L^D.C_beta)^2/(D.X:ℝ))*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3;let E_large:ℝ:=(2*q3 ((q*D.h:ℕ):ℝ)+2)/((q*D.h:ℕ):ℝ)*M_sup^2*(D.L^D.C_beta)^2*(1+G_HM)
 have h6:0<=E_large:=by
  have:=w7 (show (1:ℝ)<=((q*D.h:ℕ):ℝ) by exact_mod_cast hu)
  dsimp only[E_large];positivity
 let MN (χ:DirichletCharacter ℂ (q*D.h)):ℝ:=‖q2w D.M D.h D.Z o (q*D.h) χ t*q30 D.N ha (q*D.h) χ t‖^2
 let Psq (χ:DirichletCharacter ℂ (q*D.h)) (P:ℕ) (ξ:ℝ):ℝ:=‖q2l (D.S_P P) (D.v_P P) (q*D.h)
   (χ*qj (v6 q D.h) ψ) (t+ξ)‖^2
 have he:∀ P∈D.dyadP,∀ ξ:ℝ,(((q*D.h).totient:ℝ)⁻¹*∑ χ,Psq χ P ξ*MN χ)<=Δ^2*E_orth+E_large:=fun P hP ξ=>qoh D v ψ o ha hv t hd hg hb h9 hP ξ
 have z:∀ χ:DirichletCharacter ℂ (q*D.h),wl (fun ξ:ℝ=>‖D.g_hat i ξ‖*∑ P∈D.dyadP,Psq χ P ξ) volume:=fun χ=>by{
refine Integrable.mono' (l.mul_const (D.dyadP.card:ℝ))
 (l.aestronglyMeasurable.mul (qdj D _ t).aestronglyMeasurable)
 (qn fun ξ=>?_)
rw[lj (qs (v7 _) (qw fun _ _=>z4 _))];refine q5 ?_ (v7 _)
calc
 ∑ P∈D.dyadP,Psq χ P ξ<=∑ _P∈D.dyadP,(1:ℝ):=qc fun P hP=>by{
have j2:=q85 (by have:=(D.h_S_P P hP).1;omega)
 (fun p hp=>⟨((D.h_S_P P hP).2 p hp).2.1,((D.h_S_P P hP).2 p hp).2.2.1⟩) (D.h_v_P P hP)
 (χ*qj (v6 q D.h) ψ) (t+ξ)
dsimp only[Psq];nlinarith [v7 (q2l (D.S_P P) (D.v_P P) (q*D.h) (χ*qj (v6 q D.h) ψ) (t+ξ))]}
 _ = (D.dyadP.card:ℝ):=by rw[qz,w4,wh]}
 have hq:∀ χ:DirichletCharacter ℂ (q*D.h),‖q34 D.A_set D.V D.Y ω' D.η (q*D.h)
     (χ*qj (v6 q D.h) ψ) t‖^2<=
   (D.C_eta*(1+|i|))*(D.dyadP.card:ℝ)*∫ ξ:ℝ,‖D.g_hat i ξ‖*∑ P∈D.dyadP,Psq χ P ξ:=fun χ=>by
  let h5:=χ*qj (v6 q D.h) ψ;let a:ℝ->ℝ:=fun ξ=>‖∑ P∈D.dyadP,q2l (D.S_P P) (D.v_P P) (q*D.h) h5 (t+ξ)‖
  have hi:∀ ξ,a ξ<=(D.dyadP.card:ℝ):=fun ξ=>(zh _ _).trans ((qc fun P hP=>
    q85 (by have:=(D.h_S_P P hP).1;omega)
     (fun p hp=>⟨((D.h_S_P P hP).2 p hp).2.1,((D.h_S_P P hP).2 p hp).2.2.1⟩) (D.h_v_P P hP) _ _).trans_eq
    (by rw[qz,w4,wh]))
  have h7:=D.h_B_mellin_meas q v i hm h5 t
  have hj:wl (fun ξ=>‖D.g_hat i ξ‖*a ξ) volume:=Integrable.mono' (l.mul_const (D.dyadP.card:ℝ)) (l.aestronglyMeasurable.mul h7)
    (qn fun ξ=>by
     rw[lj (qs (v7 _) (v7 _))]
     exact q5 (hi ξ) (v7 _))
  have h4:wl (fun ξ=>‖D.g_hat i ξ‖*(a ξ)^2) volume:=Integrable.mono' (l.mul_const ((D.dyadP.card:ℝ)^2)) (l.aestronglyMeasurable.mul (h7.pow 2))
    (qn fun ξ=>by
     rw[lj (qs (v7 _) (z4 _))]
     exact q5 (qp (v7 _) (hi ξ) 2) (v7 _))
  have ho:‖q34 D.A_set D.V D.Y ω' D.η (q*D.h) h5 t‖<=∫ ξ,‖D.g_hat i ξ‖*a ξ:=by
   cases hw;exact (D.h_B_mellin q v i hm h5 t).2;exact (D.h_B_mellin q v i hm h5 t).1
  have hf:∀ ξ,(a ξ)^2<=(D.dyadP.card:ℝ)*∑ P∈D.dyadP,Psq χ P ξ:=fun ξ=>by{
have h1:=qp (v7 _) (zh D.dyadP (fun P=>q2l (D.S_P P) (D.v_P P) (q*D.h) h5 (t+ξ))) 2
have h2:=d9 D.dyadP (fun _=>(1:ℝ))
 (fun P=>‖q2l (D.S_P P) (D.v_P P) (q*D.h) h5 (t+ξ)‖)
simp only[zf,one_pow,qz,w4,wh] at h2;simpa[a,Psq,h5] using h1.trans h2}
  calc
   ‖q34 D.A_set D.V D.Y ω' D.η (q*D.h) h5 t‖^2
     <= (∫ ξ,‖D.g_hat i ξ‖*a ξ)^2:=qp (v7 _) ho 2
   _ <=(∫ ξ,‖D.g_hat i ξ‖)*(∫ ξ,‖D.g_hat i ξ‖*(a ξ)^2):=qo6 (fun _=>v7 _) (fun _=>v7 _) l hj h4
   _ <=(D.C_eta*(1+|i|))*(∫ ξ,‖D.g_hat i ξ‖*(a ξ)^2):=q7 h0 (p9 fun _=>qs (v7 _) (z4 _))
   _ <=(D.C_eta*(1+|i|))*∫ ξ,(D.dyadP.card:ℝ)*(‖D.g_hat i ξ‖*∑ P∈D.dyadP,Psq χ P ξ):=q5 (integral_mono h4 ((z χ).const_mul _) fun ξ=>by
        have:=q5 (hf ξ) (v7 (D.g_hat i ξ));linarith)
        (qs D.hCeta_nn (by positivity))
   _ = (D.C_eta*(1+|i|))*(D.dyadP.card:ℝ)*∫ ξ,‖D.g_hat i ξ‖*∑ P∈D.dyadP,Psq χ P ξ:=by rw[wf];ring
 calc
  (((q*D.h).totient:ℝ)⁻¹*∑ χ,‖q34 D.A_set D.V D.Y ω' D.η (q*D.h) (χ*qj (v6 q D.h) ψ) t*q2w D.M D.h D.Z o (q*D.h) χ t*q30 D.N ha (q*D.h) χ t‖^2)
    <= (D.C_eta*(1+|i|))*(D.dyadP.card:ℝ)*(((q*D.h).totient:ℝ)⁻¹*∑ χ,∫ ξ,(‖D.g_hat i ξ‖*∑ P∈D.dyadP,Psq χ P ξ)*MN χ):=by{
have ht:(∑ χ,‖q34 D.A_set D.V D.Y ω' D.η (q*D.h) (χ*qj (v6 q D.h) ψ) t*q2w D.M D.h D.Z o (q*D.h) χ t*q30 D.N ha (q*D.h) χ t‖^2)<=(D.C_eta*(1+|i|))*(D.dyadP.card:ℝ)*∑ χ,∫ ξ,(‖D.g_hat i ξ‖*∑ P∈D.dyadP,Psq χ P ξ)*MN χ:=by{
rw[qd];refine qc fun χ _=>?_;rw[w8,vn,b6]
calc
 _ <=((D.C_eta*(1+|i|))*(D.dyadP.card:ℝ)*∫ ξ,‖D.g_hat i ξ‖*∑ P∈D.dyadP,Psq χ P ξ)*MN χ:=q7 (hq χ) (z4 _)
 _ = _:=by rw[w8,<-ck]}
have:=q5 ht (by positivity:(0:ℝ)<=((q*D.h).totient:ℝ)⁻¹)
linarith}
  _ = (D.C_eta*(1+|i|))*(D.dyadP.card:ℝ)*∫ ξ,‖D.g_hat i ξ‖*(((q*D.h).totient:ℝ)⁻¹*∑ χ,(∑ P∈D.dyadP,Psq χ P ξ)*MN χ):=by{
congr 1;rw[<-qa4 _ _ (fun χ _=>(z χ).mul_const _),<-wf];refine zq (qn fun ξ=>?_);dsimp only
have h1:(∑ χ,(‖D.g_hat i ξ‖*∑ P∈D.dyadP,Psq χ P ξ)*MN χ)=‖D.g_hat i ξ‖*∑ χ,(∑ P∈D.dyadP,Psq χ P ξ)*MN χ:=by
  rw[qd];exact q6 rfl fun χ _=>by ring
rw[h1];ring}
  _ <=(D.C_eta*(1+|i|))*(D.dyadP.card:ℝ)*∫ ξ,‖D.g_hat i ξ‖*((D.dyadP.card:ℝ)*(Δ^2*E_orth+E_large)):=by{
have hr:=D.hCeta_nn;refine q5 (integral_mono ?_ (l.mul_const _) fun ξ=>?_) (by positivity)
. have hl:=(qcg qa (fun χ ξ=>(‖D.g_hat i ξ‖*∑ P∈D.dyadP,Psq χ P ξ)*MN χ) (fun χ _=>(z χ).mul_const (MN χ))).const_mul (((q*D.h).totient:ℝ)⁻¹);refine hl.congr (qn fun ξ=>?_);dsimp only
  have h1:(∑ χ,(‖D.g_hat i ξ‖*∑ P∈D.dyadP,Psq χ P ξ)*MN χ)=‖D.g_hat i ξ‖*∑ χ,(∑ P∈D.dyadP,Psq χ P ξ)*MN χ:=by
   rw[qd];exact q6 rfl fun χ _=>by ring
  rw[h1];ring
. refine q5 ?_ (v7 _);have j0:(((q*D.h).totient:ℝ)⁻¹*∑ χ,(∑ P∈D.dyadP,Psq χ P ξ)*MN χ)=∑ P∈D.dyadP,(((q*D.h).totient:ℝ)⁻¹*∑ χ,Psq χ P ξ*MN χ):=(by simp_rw[vj];rw[qo,qd]);rw[j0];exact (qc fun P hP=>he P hP ξ).trans_eq (by rw[qz,w4])}
  _ <=(D.C_eta*(1+|i|)*(D.C_P*D.L))^2*(Δ^2*E_orth+E_large):=by{
have hr:=D.hCeta_nn
have h8:0<=E_orth:=by
  have:=w7 (show (1:ℝ)<=((4*D.X:ℕ):ℝ) by exact_mod_cast (by have:=D.hX_ge;omega))
  have:=D.hKh_pos;have:=D.hL_ge;dsimp only[E_orth];positivity
rw[ck]
have h1:(D.C_eta*(1+|i|))*(D.dyadP.card:ℝ)*((∫ ξ,‖D.g_hat i ξ‖)*((D.dyadP.card:ℝ)*(Δ^2*E_orth+E_large)))=((D.C_eta*(1+|i|))*(∫ ξ,‖D.g_hat i ξ‖))*(D.dyadP.card:ℝ)^2*
    (Δ^2*E_orth+E_large):=by ring
rw[h1]
have h2:(D.C_eta*(1+|i|))*(∫ ξ,‖D.g_hat i ξ‖)<=(D.C_eta*(1+|i|))^2:=by
  rw[sq];exact q5 h0 (by positivity)
have h3:(D.dyadP.card:ℝ)^2<=(D.C_P*D.L)^2:=qp (qf _) D.h_dyadP_card 2
calc
  _ <=(D.C_eta*(1+|i|))^2*(D.C_P*D.L)^2*(Δ^2*E_orth+E_large):=q7 (ql h2 h3 (z4 _) (z4 _))
     (fk (qs (z4 _) h8) h6)
  _ = _:=by ring}
private def q42 (D:MajorArcInput) (q:ℕ) [NeZero q] [NeZero D.h]
  (j:ℤ) (ω:ℝ) (ξ ψ₁ ψ₂:DirichletCharacter ℂ q)
  (a b m r n s:ℕ) (u t:ℝ):ℂ:=
 D.F_hat ω t u*(((D.Y*(D.X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*∑ χ:DirichletCharacter ℂ (q*D.h),q2a q D.h j χ ξ ψ₁ ψ₂*((D.η b*q2h (-ω*(b:ℝ)/D.Y)*(χ*qj (v6 q D.h) ψ₁) (b:ZMod (q*D.h))*(b:ℂ)^((t:ℂ)*I))*(χ (m:ZMod (q*D.h))*(if m.Coprime D.h then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 D.Z m*(m:ℂ)^(((t+D.v0:ℝ):ℂ)*I))*(D.β n*χ (n:ZMod (q*D.h))*(n:ℂ)^((t:ℂ)*I)))*((D.η a*q2h (-(-ω)*(a:ℝ)/D.Y)*((χ*qj (v6 q D.h) ξ)⁻¹*qj (v6 q D.h) ψ₂⁻¹) (a:ZMod (q*D.h))*(a:ℂ)^(((u-t:ℝ):ℂ)*I))*((χ*qj (v6 q D.h) ξ)⁻¹ (r:ZMod (q*D.h))*(if r.Coprime D.h then (1:ℂ) else 0)*((wq r:ℤ):ℂ)*q25 D.Z r*(r:ℂ)^((((u-t)+(-D.v0):ℝ):ℂ)*I))*(star (D.β s)*(χ*qj (v6 q D.h) ξ)⁻¹ (s:ZMod (q*D.h))*(s:ℂ)^(((u-t:ℝ):ℂ)*I)))
private def qnp (D:MajorArcInput) (q:ℕ) (ω:ℝ)
  (ψ₁:DirichletCharacter ℂ q) (χ:DirichletCharacter ℂ (q*D.h)) (t:ℝ):ℂ:=
 q34 D.A_set D.V D.Y ω D.η (q*D.h)
  (χ*qj (v6 q D.h) ψ₁) t*
 q2w D.M D.h D.Z D.v0 (q*D.h) χ t*
 q30 D.N D.β (q*D.h) χ t
private def qog (D:MajorArcInput) (q:ℕ) (ω:ℝ)
  (ψ₂:DirichletCharacter ℂ q) (χ:DirichletCharacter ℂ (q*D.h)) (s:ℝ):ℂ:=
 q34 D.A_set D.V D.Y (-ω) D.η (q*D.h)
  (χ⁻¹*qj (v6 q D.h) ψ₂⁻¹) s*
 q2w D.M D.h D.Z (-D.v0) (q*D.h) χ⁻¹ s*
 q30 D.N (fun n=>star (D.β n)) (q*D.h) χ⁻¹ s
private lemma qmv (x y z:ℕ) (c:ℂ) :((x*y*z:ℕ):ℂ)^c=(x:ℂ)^c*(y:ℂ)^c*(z:ℂ)^c:=by rw[zj,zj,<-yt,<-yt,← yt,<-dz,n5 (qs (qf x) (qf y)) (qf z),dz,n5 (qf x) (qf y)]
private lemma qnk (v0:ℝ) {r:ℕ} (i:0< r) :star ((r:ℂ)^((v0:ℂ)*I))=(r:ℂ)^(((-v0:ℝ):ℂ)*I):=by{
rw[zs (by exact_mod_cast i.ne'),
 zs (by exact_mod_cast i.ne'),Complex.star_def,<-av]
congr 1
rw[dd,dd,Complex.conj_I,Complex.conj_ofReal,
 show Complex.log (r:ℂ)=((q3 (r:ℝ):ℝ):ℂ) from (kg (qf r)).symm,
 Complex.conj_ofReal]
push_cast;ring}
private lemma qo7 (D:MajorArcInput)
   {q:ℕ} (o:q∈q9 1 ⌊D.L^D.A0⌋₊) [NeZero q] [NeZero D.h]
   (j:ℤ) {ω:ℝ} (j1:ω∈wg (-2*D.L^D.A0) (2*D.L^D.A0))
   {a b m r n s:ℕ} (ha:a∈D.A_set) (hb:b∈D.A_set)
   (hm:m∈q8 D.M (2*D.M)) (hr:r∈q8 D.M (2*D.M))
   (hn:n∈q8 D.N (2*D.N)) (hs:s∈q8 D.N (2*D.N)) :
   D.η a*D.η b*(((if m.Coprime D.h then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 D.Z m*(m:ℂ)^((D.v0:ℂ)*I))*star ((if r.Coprime D.h then (1:ℂ) else 0)*((wq r:ℤ):ℂ)*q25 D.Z r*(r:ℂ)^((D.v0:ℂ)*I))*D.β n*star (D.β s))*(q51 q D.h (-j) (b*m*n) (a*r*s)*q2h ((-(j:ℝ))*(b:ℝ)/(q:ℝ))*q2h ((j:ℝ)*(a:ℝ)/(q:ℝ))*q2h (-ω*(b:ℝ)/D.Y)*q2h (ω*(a:ℝ)/D.Y)*D.K_sep ω a b m n r s)=
   ∑ ξ:DirichletCharacter ℂ q,∑ ψ₁:DirichletCharacter ℂ q,∑ ψ₂:DirichletCharacter ℂ q,∫ u:ℝ,∫ t:ℝ,q42 D q j ω ξ ψ₁ ψ₂ a b m r n s u t:=by
 have k2:1<=q:=(qk.mp o).1;have kd:q<=D.Z:=(qk.mp o).2.trans D.hQmax_le_Z;have v:0< m:=by have:=(qr.mp hm).1;have:=D.hM_pos;omega
 have l:0< r:=by have:=(qr.mp hr).1;have:=D.hM_pos;omega
 have hf:0< n:=by have:=(qr.mp hn).1;have:=D.hN_pos;omega
 have hi:0< s:=by have:=(qr.mp hs).1;have:=D.hN_pos;omega
 have i:∀ k:ℕ,0< k->k.Coprime D.h->(∀ p∈k.primeFactors,D.Z< p)->k.Coprime (q*D.h):=fun k hk hkh hkr=>db.mpr ⟨by
    rw[ci];by_contra hne;obtain ⟨p,hp,ho⟩:=Nat.exists_prime_and_dvd hne;have:=hkr p (gu.mpr ⟨hp,ho.trans (g5 k q),hk.ne'⟩);have:=g6 (by omega) (ho.trans (yp k q))
    omega,hkh⟩
 by_cases hl:(m.Coprime D.h/\∀ p∈m.primeFactors,D.Z< p)/\(r.Coprime D.h/\∀ p∈r.primeFactors,D.Z< p)/\D.β n≠0/\D.β s≠0
 {
rcases hl with ⟨⟨hmc,hmr⟩,⟨hrc,hrr⟩,hbn,hbs⟩
rw[D.h_K_sep ω j1 a ha b hb m hm r hr n hn s hs,qgu q D.h j (D.h_A_cop a ha q o) (D.h_A_cop b hb q o) (i m v hmc hmr) (i n hf (D.h_β_cop n hn hbn).1 (D.h_β_cop n hn hbn).2) (i r l hrc hrr) (i s hi (D.h_β_cop s hs hbs).1 (D.h_β_cop s hs hbs).2)]
have h7:∀ ψ₂:DirichletCharacter ℂ q,(qj (v6 q D.h) ψ₂)⁻¹=qj (v6 q D.h) ψ₂⁻¹:=fun ψ₂=>by
 ext u0;rw[<-q6l,ft,ft,q6l]
simp_rw[vj,qd];refine q6 rfl fun ξ _=>q6 rfl fun ψ₁ _=>q6 rfl fun ψ₂ _=>?_
have h6:∀ C0:ℂ,C0*(∫ u:ℝ,∫ t:ℝ,D.F_hat ω t u*(((D.Y*(D.X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*((b*m*n:ℕ):ℂ)^((t:ℂ)*I)*((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I))=∫ u:ℝ,∫ t:ℝ,D.F_hat ω t u*(((D.Y*(D.X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*(C0*((b*m*n:ℕ):ℂ)^((t:ℂ)*I)*((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I)):=fun C0=>by
 rw[<-wf];refine zq (qn fun u=>?_);dsimp only;rw[<-wf];refine zq (qn fun t=>by dsimp only;ring)
have hg :(∑ χ:DirichletCharacter ℂ (q*D.h),D.η a*D.η b*(((if m.Coprime D.h then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 D.Z m*(m:ℂ)^((D.v0:ℂ)*I))*star ((if r.Coprime D.h then (1:ℂ) else 0)*((wq r:ℤ):ℂ)*q25 D.Z r*(r:ℂ)^((D.v0:ℂ)*I))*D.β n*star (D.β s))*(q2a q D.h j χ ξ ψ₁ ψ₂*((χ*qj (v6 q D.h) ψ₁) (b:ZMod (q*D.h))*χ (m:ZMod (q*D.h))*χ (n:ZMod (q*D.h)))*star ((χ*qj (v6 q D.h) ξ*qj (v6 q D.h) ψ₂) (a:ZMod (q*D.h))*(χ*qj (v6 q D.h) ξ) (r:ZMod (q*D.h))*(χ*qj (v6 q D.h) ξ) (s:ZMod (q*D.h)))*q2h (-ω*(b:ℝ)/D.Y)*q2h (ω*(a:ℝ)/D.Y)*(∫ u:ℝ,∫ t:ℝ,D.F_hat ω t u*(((D.Y*(D.X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*((b*m*n:ℕ):ℂ)^((t:ℂ)*I)*((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I))))=(∑ χ:DirichletCharacter ℂ (q*D.h),D.η a*D.η b*(((if m.Coprime D.h then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 D.Z m*(m:ℂ)^((D.v0:ℂ)*I))*star ((if r.Coprime D.h then (1:ℂ) else 0)*((wq r:ℤ):ℂ)*q25 D.Z r*(r:ℂ)^((D.v0:ℂ)*I))*D.β n*star (D.β s))*q2a q D.h j χ ξ ψ₁ ψ₂*((χ*qj (v6 q D.h) ψ₁) (b:ZMod (q*D.h))*χ (m:ZMod (q*D.h))*χ (n:ZMod (q*D.h)))*star ((χ*qj (v6 q D.h) ξ*qj (v6 q D.h) ψ₂) (a:ZMod (q*D.h))*(χ*qj (v6 q D.h) ξ) (r:ZMod (q*D.h))*(χ*qj (v6 q D.h) ξ) (s:ZMod (q*D.h)))*q2h (-ω*(b:ℝ)/D.Y)*q2h (ω*(a:ℝ)/D.Y))*(∫ u:ℝ,∫ t:ℝ,D.F_hat ω t u*(((D.Y*(D.X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*((b*m*n:ℕ):ℂ)^((t:ℂ)*I)*((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I)):=by
 rw[vj];refine q6 rfl fun χ _=>by ring
rw[hg,h6];refine zq (qn fun u=>?_);dsimp only;refine zq (qn fun t=>?_);dsimp only;unfold q42;congr 1;rw[vj,vj];refine q6 rfl fun χ _=>?_
have z:(m:ℂ)^(((t+D.v0:ℝ):ℂ)*I)=(m:ℂ)^((D.v0:ℂ)*I)*(m:ℂ)^((t:ℂ)*I):=by
 rw[<-nl _ _ (by exact_mod_cast v.ne')];congr 1;push_cast;ring
have h0:(r:ℂ)^((((u-t)+(-D.v0):ℝ):ℂ)*I)=(r:ℂ)^(((-D.v0:ℝ):ℂ)*I)*(r:ℂ)^(((u-t:ℝ):ℂ)*I):=by
 rw[<-nl _ _ (by exact_mod_cast l.ne')];congr 1;push_cast;ring
have h8:star (if r.Coprime D.h then (1:ℂ) else 0)=if r.Coprime D.h then (1:ℂ) else 0:=(by split_ifs ; simp);have h9:star (q25 D.Z r)=q25 D.Z r:=(by unfold q25;split_ifs ; simp);have he:q2h (-(-ω)*(a:ℝ)/D.Y)=q2h (ω*(a:ℝ)/D.Y):=(by congr 1;ring);rw[qmv b m n,qmv a r s,z,h0,he];simp only[star_mul',q6l,mul_inv,MulChar.mul_apply,h7,h8,h9,qnk D.v0 l,Complex.star_def,kp];ring}
 {
have hd:(if m.Coprime D.h then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 D.Z m*(m:ℂ)^((D.v0:ℂ)*I)=0\/(if r.Coprime D.h then (1:ℂ) else 0)*((wq r:ℤ):ℂ)*q25 D.Z r*(r:ℂ)^((D.v0:ℂ)*I)=0\/D.β n=0\/D.β s=0:=by{
by_cases h1:m.Coprime D.h/\∀ p∈m.primeFactors,D.Z< p
. by_cases h2:r.Coprime D.h/\∀ p∈r.primeFactors,D.Z< p
  {
by_cases h3:D.β n≠0
. right;right;right;by_contra h4;exact hl ⟨h1,h2,h3,h4⟩
. right;right;left;exact not_not.mp h3}
  {
right;left
by_cases hrc:r.Coprime D.h
. have hy:¬ ∀ p∈r.primeFactors,D.Z< p:=fun h=>h2 ⟨hrc,h⟩;have ht:q25 D.Z r=0:=qu hy;rw[ht];ring
. simp[hrc]}
. left
  by_cases hmc:m.Coprime D.h
  . have hw:¬ ∀ p∈m.primeFactors,D.Z< p:=fun h=>h1 ⟨hmc,h⟩;have ht:q25 D.Z m=0:=qu hw;rw[ht];ring
  . simp[hmc]}
have hq:D.η a*D.η b*(((if m.Coprime D.h then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 D.Z m*(m:ℂ)^((D.v0:ℂ)*I))*star ((if r.Coprime D.h then (1:ℂ) else 0)*((wq r:ℤ):ℂ)*q25 D.Z r*(r:ℂ)^((D.v0:ℂ)*I))*D.β n*star (D.β s))=0:=by{
rcases hd with hz | hz | hz | hz
. rw[hz];ring
. rw[hz,star_zero];ring
. rw[hz];ring
. rw[hz,star_zero];ring}
have hj:∀ ξ ψ₁ ψ₂ u t,q42 D q j ω ξ ψ₁ ψ₂ a b m r n s u t=0:=fun ξ ψ₁ ψ₂ u t=>by{
unfold q42;apply mul_eq_zero_of_right;refine qx fun χ _=>?_
have z:(m:ℂ)^(((t+D.v0:ℝ):ℂ)*I)=(m:ℂ)^((D.v0:ℂ)*I)*(m:ℂ)^((t:ℂ)*I):=by
  rw[<-nl _ _ (by exact_mod_cast v.ne')];congr 1;push_cast;ring
have h0:(r:ℂ)^((((u-t)+(-D.v0):ℝ):ℂ)*I)=star ((r:ℂ)^((D.v0:ℂ)*I))*(r:ℂ)^(((u-t:ℝ):ℂ)*I):=by
  rw[qnk D.v0 l,<-nl _ _ (by exact_mod_cast l.ne')];congr 1;push_cast;ring
rcases hd with hz | hz | hz | hz
. have : (if m.Coprime D.h then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 D.Z m*(m:ℂ)^(((t+D.v0:ℝ):ℂ)*I)=0:=by
    rw[z,<-w8,hz,zn]
  rw[show χ (m:ZMod (q*D.h))*(if m.Coprime D.h then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 D.Z m*(m:ℂ)^(((t+D.v0:ℝ):ℂ)*I)=χ (m:ZMod (q*D.h))*((if m.Coprime D.h then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*
     q25 D.Z m*(m:ℂ)^(((t+D.v0:ℝ):ℂ)*I)) by ring,this];simp
. have j0:star ((if r.Coprime D.h then (1:ℂ) else 0)*((wq r:ℤ):ℂ)*
     q25 D.Z r*(r:ℂ)^((D.v0:ℂ)*I))=0:=by rw[hz,star_zero]
  have h8:star (if r.Coprime D.h then (1:ℂ) else 0)=if r.Coprime D.h then (1:ℂ) else 0:=(by split_ifs <;> simp);have h9:star (q25 D.Z r)=q25 D.Z r:=(by unfold q25;split_ifs <;> simp)
  have hu:(if r.Coprime D.h then (1:ℂ) else 0)*((wq r:ℤ):ℂ)*q25 D.Z r*star ((r:ℂ)^((D.v0:ℂ)*I))=0:=by
    have:=j0;simp only[star_mul',h8,h9,Complex.star_def,kp] at this;rw[<-Complex.star_def] at this;linear_combination this
  have : (if r.Coprime D.h then (1:ℂ) else 0)*((wq r:ℤ):ℂ)*q25 D.Z r*(r:ℂ)^((((u-t)+(-D.v0):ℝ):ℂ)*I)=0:=by rw[h0,<-w8,hu,zn]
  rw[show (χ*qj (v6 q D.h) ξ)⁻¹ (r:ZMod (q*D.h))*(if r.Coprime D.h then (1:ℂ) else 0)*((wq r:ℤ):ℂ)*q25 D.Z r*(r:ℂ)^((((u-t)+(-D.v0):ℝ):ℂ)*I)=(χ*qj (v6 q D.h) ξ)⁻¹ (r:ZMod (q*D.h))*((if r.Coprime D.h then (1:ℂ) else 0)*((wq r:ℤ):ℂ)*
     q25 D.Z r*(r:ℂ)^((((u-t)+(-D.v0):ℝ):ℂ)*I)) by ring,this];simp
. simp[hz]
. simp[hz]}
rw[hq,zn];symm;refine qx fun ξ _=>qx fun ψ₁ _=>qx fun ψ₂ _=>?_;simp[hj ξ ψ₁ ψ₂]}
private lemma qot (s1 s2 s3 s4 s5 z:Finset ℕ)
  (C0:ℂ) (f1 f2 f3 l o v:ℕ->ℂ) :
  (∑ a∈s1,∑ b∈s2,∑ m∈s3,∑ r∈s4,∑ n∈s5,∑ s∈z,C0*(f2 b*f3 m*o n)*(f1 a*l r*v s))=
  C0*((∑ b∈s2,f2 b)*(∑ m∈s3,f3 m)*(∑ n∈s5,o n))*((∑ a∈s1,f1 a)*(∑ r∈s4,l r)*(∑ s∈z,v s)):=by
 have i:∀ a b m r n,(∑ s∈z,C0*(f2 b*f3 m*o n)*(f1 a*l r*v s))=C0*f1 a*f2 b*f3 m*l r*o n*∑ s∈z,v s:=fun a b m r n=>by
  rw[qd];exact q6 rfl fun s _=>by ring
 simp_rw[i,<-vj,<-qd];simp_rw[<-vj,<-qd];simp_rw[<-vj,<-qd];simp_rw[<-vj,<-qd];simp_rw[<-vj,<-qd];ring
private lemma qps (D:MajorArcInput)
  {q:ℕ} (h1:q∈q9 1 ⌊D.L^D.A0⌋₊) [NeZero q] [NeZero D.h]
  (j:ℤ) {v:ℝ} (h5:v∈wg (-2*D.L^D.A0) (2*D.L^D.A0))
  (ξ i l:DirichletCharacter ℂ q) (a b:ℕ)
  {m r:ℕ} (hm:m∈q8 D.M (2*D.M)) (hr:r∈q8 D.M (2*D.M)) (n s:ℕ) :
  (∀ u:ℝ,wl (fun t=>q42 D q j v ξ i l a b m r n s u t) volume)/\
  wl (fun u=>∫ t,q42 D q j v ξ i l a b m r n s u t) volume:=by
 have z:0< m:=by have:=(qr.mp hm).1;have:=D.hM_pos;omega
 have h2:0< r:=by have:=(qr.mp hr).1;have:=D.hM_pos;omega
 have o:=D.h_pullback_int q h1 v h5 a b m r n s;let C0:ℂ:=∑ χ:DirichletCharacter ℂ (q*D.h),q2a q D.h j χ ξ i l*(D.η b*q2h (-v*(b:ℝ)/D.Y)*(χ*qj (v6 q D.h) i) (b:ZMod (q*D.h))*χ (m:ZMod (q*D.h))*(if m.Coprime D.h then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 D.Z m*(m:ℂ)^((D.v0:ℂ)*I)*D.β n*χ (n:ZMod (q*D.h)))*(D.η a*q2h (-(-v)*(a:ℝ)/D.Y)*((χ*qj (v6 q D.h) ξ)⁻¹*qj (v6 q D.h) l⁻¹) (a:ZMod (q*D.h))*(χ*qj (v6 q D.h) ξ)⁻¹ (r:ZMod (q*D.h))*(if r.Coprime D.h then (1:ℂ) else 0)*((wq r:ℤ):ℂ)*q25 D.Z r*(r:ℂ)^(((-D.v0:ℝ):ℂ)*I)*star (D.β s)*(χ*qj (v6 q D.h) ξ)⁻¹ (s:ZMod (q*D.h)))
 have h4:∀ u t:ℝ,q42 D q j v ξ i l a b m r n s u t=C0*(D.F_hat v t u*(((D.Y*(D.X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*((b*m*n:ℕ):ℂ)^((t:ℂ)*I)*((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I)):=fun u t=>by{
unfold q42;dsimp only[C0];rw[qmv b m n,qmv a r s,qd,vj];refine q6 rfl fun χ _=>?_
have h0:(m:ℂ)^(((t+D.v0:ℝ):ℂ)*I)=(m:ℂ)^((D.v0:ℂ)*I)*(m:ℂ)^((t:ℂ)*I):=by
 rw[<-nl _ _ (by exact_mod_cast z.ne')];congr 1;push_cast;ring
have h3:(r:ℂ)^((((u-t)+(-D.v0):ℝ):ℂ)*I)=(r:ℂ)^(((-D.v0:ℝ):ℂ)*I)*(r:ℂ)^(((u-t:ℝ):ℂ)*I):=by
 rw[<-nl _ _ (by exact_mod_cast h2.ne')];congr 1;push_cast;ring
rw[h0,h3];ring}
 refine ⟨fun u=>by simpa only [h4 u] using (o.1 u).const_mul C0,?_⟩
 have heq:(fun u=>∫ t,q42 D q j v ξ i l a b m r n s u t)=fun u=>C0*∫ t,D.F_hat v t u*(((D.Y*(D.X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*((b*m*n:ℕ):ℂ)^((t:ℂ)*I)*((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I):=by
  funext u;rw[<-wf];refine zq (qn (h4 u))
 rw[heq];exact o.2.const_mul C0
private lemma qpi (D:MajorArcInput)
  {q:ℕ} (i:q∈q9 1 ⌊D.L^D.A0⌋₊) [NeZero q] [NeZero D.h]
  (j:ℤ) {l:ℝ} (o:l∈wg (-2*D.L^D.A0) (2*D.L^D.A0)) :
  (∑ a∈D.A_set,∑ b∈D.A_set,D.η a*D.η b*∑ m∈q8 D.M (2*D.M),∑ r∈q8 D.M (2*D.M),∑ n∈q8 D.N (2*D.N),∑ s∈q8 D.N (2*D.N),(((if m.Coprime D.h then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 D.Z m*(m:ℂ)^((D.v0:ℂ)*I))*star ((if r.Coprime D.h then (1:ℂ) else 0)*((wq r:ℤ):ℂ)*q25 D.Z r*(r:ℂ)^((D.v0:ℂ)*I))*D.β n*star (D.β s))*(q51 q D.h (-j) (b*m*n) (a*r*s)*q2h ((-(j:ℝ))*(b:ℝ)/(q:ℝ))*q2h ((j:ℝ)*(a:ℝ)/(q:ℝ))*q2h (-l*(b:ℝ)/D.Y)*q2h (l*(a:ℝ)/D.Y)*D.K_sep l a b m n r s))=
  ∑ a∈D.A_set,∑ b∈D.A_set,∑ m∈q8 D.M (2*D.M),∑ r∈q8 D.M (2*D.M),∑ n∈q8 D.N (2*D.N),∑ s∈q8 D.N (2*D.N),∑ ξ:DirichletCharacter ℂ q,∑ ψ₁:DirichletCharacter ℂ q,∑ ψ₂:DirichletCharacter ℂ q,∫ u:ℝ,∫ t:ℝ,q42 D q j l ξ ψ₁ ψ₂ a b m r n s u t:=by
 refine q6 rfl fun a ha=>q6 rfl fun b hb=>?_;rw[qd];refine q6 rfl fun m hm=>?_;rw[qd];refine q6 rfl fun r hr=>?_;rw[qd];refine q6 rfl fun n hn=>?_;rw[qd];refine q6 rfl fun s hs=>?_;rw[<-w8];exact qo7 D i j o ha hb hm hr hn hs
private lemma qm8 (v z s3 s4 s5 s6:Finset ℕ)
  (C0:ℂ) (f1 f2 f3 i l o:ℕ->ℂ) :
  (∑ x∈v ×ˢ (z ×ˢ (s3 ×ˢ (s4 ×ˢ (s5 ×ˢ s6)))),C0*(f2 x.2.1*f3 x.2.2.1*l x.2.2.2.2.1)*(f1 x.1*i x.2.2.2.1*o x.2.2.2.2.2))=
  C0*((∑ b∈z,f2 b)*(∑ m∈s3,f3 m)*(∑ n∈s5,l n))*((∑ a∈v,f1 a)*(∑ r∈s4,i r)*(∑ s∈s6,o s)):=by
 simp only[y4];exact qot v z s3 s4 s5 s6 C0 f1 f2 f3 i l o
private lemma qo8 (V Y:ℝ) (M N X:ℕ)
  (l:(V:ℂ)≠0) (hY:(Y:ℂ)≠0) (hM:(M:ℂ)≠0) (hN:(N:ℂ)≠0)
  (o:(X:ℂ)=(M:ℂ)*(N:ℂ)) (C0 S1 S2 S3 S4 S5 S6:ℂ) :
  ((V^2:ℝ):ℂ)⁻¹*(C0*(S2*S3*S5)*(S1*S4*S6))=
  ((X:ℂ)^2*(Y:ℂ)^2)*(C0*(((Y*V:ℝ):ℂ)⁻¹*S2*((M:ℂ)⁻¹*S3)*((N:ℂ)⁻¹*S5))*(((Y*V:ℝ):ℂ)⁻¹*S1*((M:ℂ)⁻¹*S4)*((N:ℂ)⁻¹*S6))):=by
 have i:((V^2:ℝ):ℂ)⁻¹=((X:ℂ)^2*(Y:ℂ)^2)*((((Y*V:ℝ):ℂ)⁻¹*(M:ℂ)⁻¹*(N:ℂ)⁻¹)*(((Y*V:ℝ):ℂ)⁻¹*(M:ℂ)⁻¹*(N:ℂ)⁻¹)):=by rw[o];push_cast;field_simp [l,hY,hM,hN]
 rw[i];ring
private lemma qnq (D:MajorArcInput)
  (q:ℕ) [NeZero q] [NeZero D.h]
  (j:ℤ) (ω:ℝ) (ξ i l:DirichletCharacter ℂ q)
  (o:DirichletCharacter ℂ (q*D.h)) (u t:ℝ) :
  ((D.V^2:ℝ):ℂ)⁻¹*∑ x∈D.A_set ×ˢ (D.A_set ×ˢ (q8 D.M (2*D.M) ×ˢ (q8 D.M (2*D.M) ×ˢ (q8 D.N (2*D.N) ×ˢ q8 D.N (2*D.N))))),q2a q D.h j o ξ i l*((D.η x.2.1*q2h (-ω*(x.2.1:ℝ)/D.Y)*(o*qj (v6 q D.h) i) (x.2.1:ZMod (q*D.h))*(x.2.1:ℂ)^((t:ℂ)*I))*(o (x.2.2.1:ZMod (q*D.h))*(if x.2.2.1.Coprime D.h then (1:ℂ) else 0)*((wq x.2.2.1:ℤ):ℂ)*q25 D.Z x.2.2.1*(x.2.2.1:ℂ)^(((t+D.v0:ℝ):ℂ)*I))*(D.β x.2.2.2.2.1*o (x.2.2.2.2.1:ZMod (q*D.h))*(x.2.2.2.2.1:ℂ)^((t:ℂ)*I)))*((D.η x.1*q2h (-(-ω)*(x.1:ℝ)/D.Y)*((o*qj (v6 q D.h) ξ)⁻¹*qj (v6 q D.h) l⁻¹) (x.1:ZMod (q*D.h))*(x.1:ℂ)^(((u-t:ℝ):ℂ)*I))*((o*qj (v6 q D.h) ξ)⁻¹ (x.2.2.2.1:ZMod (q*D.h))*(if x.2.2.2.1.Coprime D.h then (1:ℂ) else 0)*((wq x.2.2.2.1:ℤ):ℂ)*q25 D.Z x.2.2.2.1*(x.2.2.2.1:ℂ)^((((u-t)+(-D.v0):ℝ):ℂ)*I))*(star (D.β x.2.2.2.2.2)*(o*qj (v6 q D.h) ξ)⁻¹ (x.2.2.2.2.2:ZMod (q*D.h))*(x.2.2.2.2.2:ℂ)^(((u-t:ℝ):ℂ)*I)))=
  ((D.X:ℂ)^2*(D.Y:ℂ)^2)*(q2a q D.h j o ξ i l*qnp D q ω i o t*qog D q ω l (o*qj (v6 q D.h) ξ) (u-t)):=by
 have h0:(D.V:ℂ)≠0:=by exact_mod_cast D.hV_pos.ne'
 have h2:(D.Y:ℂ)≠0:=by exact_mod_cast D.hY_pos.ne'
 have v:(D.M:ℂ)≠0:=by exact_mod_cast (by have:=D.hM_pos;omega:D.M≠0)
 have z:(D.N:ℂ)≠0:=by exact_mod_cast (by have:=D.hN_pos;omega:D.N≠0)
 have h1:(D.X:ℂ)=(D.M:ℂ)*(D.N:ℂ):=by exact_mod_cast D.hMN.symm
 unfold qnp qog q34 q2w q30;let f1:ℕ->ℂ:=fun a=>D.η a*q2h (-(-ω)*(a:ℝ)/D.Y)*((o*qj (v6 q D.h) ξ)⁻¹*qj (v6 q D.h) l⁻¹) (a:ZMod (q*D.h))*(a:ℂ)^(((u-t:ℝ):ℂ)*I);let f2:ℕ->ℂ:=fun b=>D.η b*q2h (-ω*(b:ℝ)/D.Y)*(o*qj (v6 q D.h) i) (b:ZMod (q*D.h))*(b:ℂ)^((t:ℂ)*I);let f3:ℕ->ℂ:=fun m=>o (m:ZMod (q*D.h))*(if m.Coprime D.h then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 D.Z m*(m:ℂ)^(((t+D.v0:ℝ):ℂ)*I);let f4:ℕ->ℂ:=fun r=>(o*qj (v6 q D.h) ξ)⁻¹ (r:ZMod (q*D.h))*(if r.Coprime D.h then (1:ℂ) else 0)*((wq r:ℤ):ℂ)*q25 D.Z r*(r:ℂ)^((((u-t)+(-D.v0):ℝ):ℂ)*I);let f5:ℕ->ℂ:=fun n=>D.β n*o (n:ZMod (q*D.h))*(n:ℂ)^((t:ℂ)*I);let f6:ℕ->ℂ:=fun s=>star (D.β s)*(o*qj (v6 q D.h) ξ)⁻¹ (s:ZMod (q*D.h))*(s:ℂ)^(((u-t:ℝ):ℂ)*I)
 have h3:=qm8 D.A_set D.A_set (q8 D.M (2*D.M)) (q8 D.M (2*D.M))
  (q8 D.N (2*D.N)) (q8 D.N (2*D.N))
  (q2a q D.h j o ξ i l) f1 f2 f3 f4 f5 f6
 exact (qt (((D.V^2:ℝ):ℂ)⁻¹*·) h3).trans
  (qo8 D.V D.Y D.M D.N D.X h0 h2 v z h1 (q2a q D.h j o ξ i l) (∑ a∈D.A_set,f1 a) (∑ b∈D.A_set,f2 b) (∑ m∈q8 D.M (2*D.M),f3 m) (∑ r∈q8 D.M (2*D.M),f4 r) (∑ n∈q8 D.N (2*D.N),f5 n) (∑ s∈q8 D.N (2*D.N),f6 s))
private lemma qm7 (D:MajorArcInput)
  (q:ℕ) [NeZero q] [NeZero D.h]
  (j:ℤ) (o:ℝ) (ξ i l:DirichletCharacter ℂ q) (u t:ℝ) :
  let idxSet:=D.A_set ×ˢ (D.A_set ×ˢ (q8 D.M (2*D.M) ×ˢ (q8 D.M (2*D.M) ×ˢ (q8 D.N (2*D.N) ×ˢ q8 D.N (2*D.N)))))
  ((D.V^2:ℝ):ℂ)⁻¹*∑ x∈idxSet,q42 D q j o ξ i l x.1 x.2.1 x.2.2.1 x.2.2.2.1 x.2.2.2.2.1 x.2.2.2.2.2 u t=
  ((D.X:ℂ)^2*(D.Y:ℂ)^2)*(D.F_hat o t u*(((D.Y*(D.X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*∑ χ:DirichletCharacter ℂ (q*D.h),q2a q D.h j χ ξ i l*qnp D q o i χ t*qog D q o l (χ*qj (v6 q D.h) ξ) (u-t)):=by
 intro idxSet;unfold q42;rw[<-qd,qo];rw[n3 (((D.V^2:ℝ):ℂ)⁻¹),n3 ((D.X:ℂ)^2*(D.Y:ℂ)^2)];refine qt _ ?_;rw[qd,qd];exact q6 rfl fun χ _=>qnq D q j o ξ i l χ u t
private lemma qmz (D:MajorArcInput)
  {q:ℕ} (o:q∈q9 1 ⌊D.L^D.A0⌋₊) [NeZero q] [NeZero D.h]
  (j:ℤ) {v:ℝ} (h0:v∈wg (-2*D.L^D.A0) (2*D.L^D.A0)) :
  q72 D.A_set D.M D.N q D.h D.Z D.V D.Y D.v0 v j D.η D.β D.K_sep=
  ((D.X:ℂ)^2*(D.Y:ℂ)^2)*∑ ξ:DirichletCharacter ℂ q,∑ ψ₁:DirichletCharacter ℂ q,∑ ψ₂:DirichletCharacter ℂ q,∫ u:ℝ,∫ t:ℝ,D.F_hat v t u*(((D.Y*(D.X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*∑ χ:DirichletCharacter ℂ (q*D.h),q2a q D.h j χ ξ ψ₁ ψ₂*qnp D q v ψ₁ χ t*qog D q v ψ₂ (χ*qj (v6 q D.h) ξ) (u-t):=by
 let i:=D.A_set ×ˢ (D.A_set ×ˢ (q8 D.M (2*D.M) ×ˢ (q8 D.M (2*D.M) ×ˢ (q8 D.N (2*D.N) ×ˢ q8 D.N (2*D.N)))));unfold q72;rw[qpi D o j h0]
 have z:(∑ a∈D.A_set,∑ b∈D.A_set,∑ m∈q8 D.M (2*D.M),∑ r∈q8 D.M (2*D.M),∑ n∈q8 D.N (2*D.N),∑ s∈q8 D.N (2*D.N),∑ ξ:DirichletCharacter ℂ q,∑ ψ₁:DirichletCharacter ℂ q,∑ ψ₂:DirichletCharacter ℂ q,∫ u:ℝ,∫ t:ℝ,q42 D q j v ξ ψ₁ ψ₂ a b m r n s u t)=∑ ξ:DirichletCharacter ℂ q,∑ ψ₁:DirichletCharacter ℂ q,∑ ψ₂:DirichletCharacter ℂ q,∑ x∈i,∫ u:ℝ,∫ t:ℝ,q42 D q j v ξ ψ₁ ψ₂ x.1 x.2.1 x.2.2.1 x.2.2.2.1 x.2.2.2.2.1 x.2.2.2.2.2 u t:=by{
have h1:∀ f:ℕ->ℕ->ℕ->ℕ->ℕ->ℕ->ℂ,(∑ a∈D.A_set,∑ b∈D.A_set,∑ m∈q8 D.M (2*D.M),∑ r∈q8 D.M (2*D.M),∑ n∈q8 D.N (2*D.N),∑ s∈q8 D.N (2*D.N),f a b m r n s)=∑ x∈i,f x.1 x.2.1 x.2.2.1 x.2.2.2.1 x.2.2.2.2.1 x.2.2.2.2.2:=fun _=>by
 simp only[i,y4]
rw[h1,qo];refine q6 rfl fun ξ _=>?_;rw[qo];refine q6 rfl fun ψ₁ _=>?_;rw[qo]}
 rw[z,qd,qd];refine q6 rfl fun ξ _=>?_;rw[qd,qd];refine q6 rfl fun ψ₁ _=>?_;rw[qd,qd];refine q6 rfl fun ψ₂ _=>?_
 have l:∀ x∈i,(∀ u:ℝ,wl (fun t=>q42 D q j v ξ ψ₁ ψ₂ x.1 x.2.1 x.2.2.1 x.2.2.2.1 x.2.2.2.2.1 x.2.2.2.2.2 u t) volume)/\wl (fun u=>∫ t,q42 D q j v ξ ψ₁ ψ₂ x.1 x.2.1 x.2.2.1 x.2.2.2.1 x.2.2.2.2.1 x.2.2.2.2.2 u t) volume:=by
  intro x hx;simp only[i,v9] at hx;exact qps D o j h0 ξ ψ₁ ψ₂ x.1 x.2.1 hx.2.2.1 hx.2.2.2.1 x.2.2.2.2.1 x.2.2.2.2.2
 rw[<-qa4 i _ (fun x hx=>(l x hx).2),<-wf,<-wf];refine zq (qn fun u=>?_);dsimp only;rw[<-qa4 i _ (fun x hx=>(l x hx).1 u),<-wf,<-wf];refine zq (qn fun t=>?_);exact qm7 D q j v ξ ψ₁ ψ₂ u t
lemma qjf (D:MajorArcInput)
  {q:ℕ} (z:q∈q9 1 ⌊D.L^D.A0⌋₊)
  (j:ℤ) {l:ℝ} (h8:l∈wg (-2*D.L^D.A0) (2*D.L^D.A0))
  {i:ℕ} (h0:2<=i) {B1 Δ M_sup G_HM:ℝ}
  (ug:0<=B1) (hΔ:0< Δ) (ha:0<=M_sup) (hf:0<=G_HM)
  (h9:∀ (χ:DirichletCharacter ℂ (q*D.h)) (s_v:ℝ) (t:ℝ),(s_v=D.v0\/s_v=-D.v0)->|t|<=2*B1->‖q2w D.M D.h D.Z s_v (q*D.h) χ t‖<=M_sup)
  (h5:∀ (P:ℕ),P∈D.dyadP->∀ (ψ:DirichletCharacter ℂ q) (t ξ:ℝ),
   |t|<=2*B1->∀ (β':ℕ->ℂ),(∀ n∈q8 D.N (2*D.N),‖β' n‖<=D.L^D.C_beta)->
     let Xbad:=qa.filter fun χ:DirichletCharacter ℂ (q*D.h)=>Δ<‖q2l (D.S_P P) (D.v_P P) (q*D.h)
       (χ*qj (v6 q D.h) ψ) (t+ξ)‖
     (∑ χ∈Xbad,‖q30 D.N β' (q*D.h) χ t‖^2)<=(D.L^D.C_beta)^2*(1+G_HM)) :
  ‖q72 D.A_set D.M D.N q D.h D.Z D.V D.Y D.v0 l j D.η D.β D.K_sep‖<=(q:ℝ)^4*(D.X:ℝ)^2*D.Y^2*D.C_F i*(2*(1+|l|)/((i:ℝ)-1))^2*((D.C_eta*(1+|l|)*(D.C_P*D.L))^2*(Δ^2*((4*(D.L^D.C_beta)^2/(D.X:ℝ))*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3)+(2*q3 ((q*D.h:ℕ):ℝ)+2)/((q*D.h:ℕ):ℝ)*M_sup^2*(D.L^D.C_beta)^2*(1+G_HM))+2*(D.C_B^2*((4*(D.L^D.C_beta)^2/(D.X:ℝ))*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3))*(1+B1/(1+|l|))^(1-(i:ℝ))):=by
 have k2:1<=q:=(qk.mp z).1
 have:NeZero q:=⟨by omega⟩
 have:NeZero D.h:=⟨by have:=D.hh_pos;omega⟩
 have u2:1<=q*D.h:=yf k2 D.hh_pos;have hd:(0:ℝ)<1+|l|:=by positivity
 let Q1:=qnp D q l;let Q2:=qog D q l;have hq:=qmz D z j h8;change _ <=_;let E_orth:ℝ:=(4*(D.L^D.C_beta)^2/(D.X:ℝ))*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3;let E_large:ℝ:=(2*q3 ((q*D.h:ℕ):ℝ)+2)/((q*D.h:ℕ):ℝ)*M_sup^2*(D.L^D.C_beta)^2*(1+G_HM);let E_bulk:ℝ:=(D.C_eta*(1+|l|)*(D.C_P*D.L))^2*(Δ^2*E_orth+E_large);let E_tail:ℝ:=D.C_B^2*E_orth
 have hi:0<=E_orth:=by
  have:=w7 (show (1:ℝ)<=((4*D.X:ℕ):ℝ) by exact_mod_cast (by have:=D.hX_ge;omega))
  have:=D.hKh_pos;dsimp only[E_orth];positivity
 have he:0<=E_large:=by
  have:=w7 (show (1:ℝ)<=((q*D.h:ℕ):ℝ) by exact_mod_cast u2)
  dsimp only[E_large];positivity
 have hj:0<=E_bulk:=qs (z4 _) (fk (by positivity) he)
 have hl:0<=E_tail:=qs (z4 _) hi
 have hm:∀ ψ₁ t,(((q*D.h).totient:ℝ)⁻¹*∑ χ,‖Q1 ψ₁ χ t‖^2)<=E_tail:=fun ψ₁ t=>by{
calc
 _ <=((q*D.h).totient:ℝ)⁻¹*∑ χ,D.C_B^2*‖q2w D.M D.h D.Z D.v0 (q*D.h) χ t*q30 D.N D.β (q*D.h) χ t‖^2:=q5 (qc fun χ _=>by
     dsimp only[Q1,qnp];rw[w8,vn,b6]
     exact q7
      (qp (v7 _) (D.h_B_sup q z l h8 _ t).1 2) (z4 _)) (by positivity)
 _ = D.C_B^2*(((q*D.h).totient:ℝ)⁻¹*∑ χ,‖q2w D.M D.h D.Z D.v0 (q*D.h) χ t*q30 D.N D.β (q*D.h) χ t‖^2):=by rw[<-qd];ring
 _ <=E_tail:=q5 (q8d D k2 D.v0 D.β D.h_β_bound t) (z4 _)}
 have ho:∀ ψ₂ s,(((q*D.h).totient:ℝ)⁻¹*∑ χ,‖Q2 ψ₂ χ s‖^2)<=E_tail:=fun ψ₂ s=>by{
have hy:(∑ χ:DirichletCharacter ℂ (q*D.h),‖Q2 ψ₂ χ s‖^2)=∑ χ:DirichletCharacter ℂ (q*D.h),‖q34 D.A_set D.V D.Y (-l) D.η (q*D.h)
      (χ*qj (v6 q D.h) ψ₂⁻¹) s*
     q2w D.M D.h D.Z (-D.v0) (q*D.h) χ s*
     q30 D.N (fun n=>star (D.β n)) (q*D.h) χ s‖^2:=
 ry (Equiv.inv _) _ _ fun _=>rfl
rw[hy]
calc
 _ <=((q*D.h).totient:ℝ)⁻¹*∑ χ,D.C_B^2*‖q2w D.M D.h D.Z (-D.v0) (q*D.h) χ s*q30 D.N (fun n=>star (D.β n)) (q*D.h) χ s‖^2:=q5 (qc fun χ _=>by
     rw[w8,vn,b6]
     exact q7
      (qp (v7 _) (D.h_B_sup q z l h8 _ s).2 2) (z4 _)) (by positivity)
 _ = D.C_B^2*(((q*D.h).totient:ℝ)⁻¹*∑ χ,‖q2w D.M D.h D.Z (-D.v0) (q*D.h) χ s*q30 D.N (fun n=>star (D.β n)) (q*D.h) χ s‖^2):=by rw[<-qd];ring
 _ <=E_tail:=q5
     (q8d D k2 (-D.v0) (fun n=>star (D.β n))
      (fun n hn=>by rw[norm_star];exact D.h_β_bound n hn) s) (z4 _)}
 have j0:∀ (ξ ψ₁ ψ₂:DirichletCharacter ℂ q),‖∫ u:ℝ,∫ t:ℝ,D.F_hat l t u*(((D.Y*(D.X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*∑ χ:DirichletCharacter ℂ (q*D.h),q2a q D.h j χ ξ ψ₁ ψ₂*Q1 ψ₁ χ t*Q2 ψ₂ (χ*qj (v6 q D.h) ξ) (u-t)‖<=(q:ℝ)*D.C_F i*(2*(1+|l|)/((i:ℝ)-1))^2*(E_bulk+2*E_tail*(1+B1/(1+|l|))^(1-(i:ℝ))):=by{
intro ξ ψ₁ ψ₂;let G:ℝ->ℝ->ℝ:=fun t u=>(((q*D.h).totient:ℝ)⁻¹*∑ χ:DirichletCharacter ℂ (q*D.h),‖Q1 ψ₁ χ t‖*‖Q2 ψ₂ (χ*qj (v6 q D.h) ξ) (u-t)‖)
have hv:∀ t u,G t u<=vq (((q*D.h).totient:ℝ)⁻¹*∑ χ,‖Q1 ψ₁ χ t‖^2)*vq (((q*D.h).totient:ℝ)⁻¹*∑ χ,‖Q2 ψ₂ χ (u-t)‖^2):=fun t u=>by{
have ja:(∑ χ:DirichletCharacter ℂ (q*D.h),‖Q2 ψ₂ (χ*qj (v6 q D.h) ξ) (u-t)‖^2)=∑ χ,‖Q2 ψ₂ χ (u-t)‖^2:=ry (Equiv.mulRight _) _ _ fun _=>rfl
have kd:=d9 qa
  (fun χ:DirichletCharacter ℂ (q*D.h)=>‖Q1 ψ₁ χ t‖)
  (fun χ=>‖Q2 ψ₂ (χ*qj (v6 q D.h) ξ) (u-t)‖)
rw[ja] at kd;rw[<-sg (by positivity)]
refine (u5 (by dsimp only[G];positivity)).symm.trans_le (kf ?_)
dsimp only[G];rw[b6];exact (q5 kd (z4 _)).trans_eq (by ring)}
have h4:∀ t u,G t u<=E_tail:=fun t u=>(hv t u).trans ((ql (kf (hm ψ₁ t)) (kf (ho ψ₂ (u-t))) (c6 _) (c6 _)).trans_eq (Real.mul_self_sqrt hl))
have hr:∀ t u,|t|<=B1->|u|<=B1->G t u<=E_bulk:=fun t u ht hu=>by{
have u3:|t|<=2*B1:=(by linarith);have js:|u-t|<=2*B1:=(by have:=abs_sub u t;linarith)
have h1:(((q*D.h).totient:ℝ)⁻¹*∑ χ,‖Q1 ψ₁ χ t‖^2)<=E_bulk:=qce D z h8 true ψ₁ D.v0 D.β D.h_β_bound t hΔ ha hf
   (fun χ=>h9 χ D.v0 t (Or.inl rfl) u3)
   (fun P hP ξ'=>h5 P hP ψ₁ t ξ' u3 D.β D.h_β_bound)
have h2:(((q*D.h).totient:ℝ)⁻¹*∑ χ,‖Q2 ψ₂ χ (u-t)‖^2)<=E_bulk:=by{
have hy:(∑ χ:DirichletCharacter ℂ (q*D.h),‖Q2 ψ₂ χ (u-t)‖^2)=∑ χ,‖q34 D.A_set D.V D.Y (-l) D.η (q*D.h)
    (χ*qj (v6 q D.h) ψ₂⁻¹) (u-t)*
   q2w D.M D.h D.Z (-D.v0) (q*D.h) χ (u-t)*
   q30 D.N (fun n=>star (D.β n)) (q*D.h) χ (u-t)‖^2:=
 ry (Equiv.inv _) _ _ fun _=>rfl
rw[hy]
exact qce D z h8 false ψ₂⁻¹ (-D.v0) (fun n=>star (D.β n))
 (fun n hn=>by rw[norm_star];exact D.h_β_bound n hn) (u-t) hΔ ha hf
 (fun χ=>h9 χ (-D.v0) (u-t) (Or.inr rfl) js)
 (fun P hP ξ'=>h5 P hP ψ₂⁻¹ (u-t) ξ' js (fun n=>star (D.β n))
  (fun n hn=>by rw[norm_star];exact D.h_β_bound n hn))}
exact (hv t u).trans ((ql (kf h1) (kf h2) (c6 _) (c6 _)).trans_eq (Real.mul_self_sqrt hj))}
have hp:∀ u t,‖D.F_hat l t u*(((D.Y*(D.X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*∑ χ:DirichletCharacter ℂ (q*D.h),q2a q D.h j χ ξ ψ₁ ψ₂*Q1 ψ₁ χ t*Q2 ψ₂ (χ*qj (v6 q D.h) ξ) (u-t)‖<=(q:ℝ)*(‖D.F_hat l t u‖*G t u):=fun u t=>by{
have hw:(0:ℝ)< D.Y*(D.X:ℝ):=b9 D.hY_pos (by exact_mod_cast (by have:=D.hX_ge;omega:0< D.X))
have j2:‖(((D.Y*(D.X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))‖=1:=(by rw[c7 hw];simp[cj]);rw[vn,vn,j2,wh]
have hz:‖∑ χ,q2a q D.h j χ ξ ψ₁ ψ₂*Q1 ψ₁ χ t*Q2 ψ₂ (χ*qj (v6 q D.h) ξ) (u-t)‖<=(q:ℝ)*G t u:=by{
calc
 _ <=∑ χ,‖q2a q D.h j χ ξ ψ₁ ψ₂*Q1 ψ₁ χ t*Q2 ψ₂ (χ*qj (v6 q D.h) ξ) (u-t)‖:=zh _ _
 _ <=∑ χ,((q:ℝ)/((q*D.h).totient:ℝ))*(‖Q1 ψ₁ χ t‖*‖Q2 ψ₂ (χ*qj (v6 q D.h) ξ) (u-t)‖):=qc fun χ _=>by{
rw[vn,vn,w8]
exact q7 (qgb q D.h j χ ξ ψ₁ ψ₂)
 (qs (v7 _) (v7 _))}
 _ = (q:ℝ)*G t u:=by rw[<-qd];dsimp only[G];ring}
exact (q5 hz (v7 _)).trans_eq (by ring)}
have o:∀ n:ℕ,Measurable (fun s:ℝ=>(n:ℂ)^((s:ℂ)*I)):=fun n=>by{
by_cases hn:n=0
. subst hn
  have : (fun s:ℝ=>((0:ℕ):ℂ)^((s:ℂ)*I))=fun s=>if s=0 then (1:ℂ) else 0:=by{
funext s;by_cases hs:s=0
. subst hs;simp
. simp[hs,Complex.zero_cpow (gw (cc.mpr hs) Complex.I_ne_zero)]}
  rw[this];exact Measurable.ite (measurableSet_eq_fun measurable_id measurable_const) measurable_const measurable_const
. have up:(fun s:ℝ=>(n:ℂ)^((s:ℂ)*I))=fun s:ℝ=>wo (Complex.log (n:ℂ)*((s:ℂ)*I)):=by
   funext s;rw[zs (by exact_mod_cast hn)]
  rw[up];exact (bu.comp (continuous_const.mul (Complex.continuous_ofReal.mul continuous_const))).measurable}
have jt:∀ χ:DirichletCharacter ℂ (q*D.h),Measurable (fun p:ℝ × ℝ=>‖Q1 ψ₁ χ p.2‖):=fun χ=>by
 refine Measurable.norm ?_;dsimp only[Q1,qnp,q34,q2w,q30]
 exact ((measurable_const.mul (ng _ fun b _=>measurable_const.mul ((o b).comp measurable_snd))).mul (measurable_const.mul (ng _ fun m _=>measurable_const.mul ((o m).comp (measurable_snd.add measurable_const))))).mul
   (measurable_const.mul (ng _ fun n _=>measurable_const.mul ((o n).comp measurable_snd)))
have k0:∀ χ:DirichletCharacter ℂ (q*D.h),Measurable (fun p:ℝ × ℝ=>‖Q2 ψ₂ (χ*qj (v6 q D.h) ξ) (p.1-p.2)‖):=fun χ=>by
 refine Measurable.norm ?_;dsimp only[Q2,qog,q34,q2w,q30]
 exact ((measurable_const.mul (ng _ fun a _=>measurable_const.mul ((o a).comp (measurable_fst.sub measurable_snd)))).mul (measurable_const.mul (ng _ fun r _=>measurable_const.mul ((o r).comp ((measurable_fst.sub measurable_snd).add measurable_const))))).mul
   (measurable_const.mul (ng _ fun s _=>measurable_const.mul ((o s).comp (measurable_fst.sub measurable_snd))))
have h6:Measurable (Function.uncurry (fun u t:ℝ=>G t u)):=measurable_const.mul (ng _ fun χ _=>(jt χ).mul (k0 χ));obtain ⟨hb,jb⟩:=q7l hd h0;have ji:=D.hCF_nn i
have v:∀ u:ℝ,wl (fun t:ℝ=>‖D.F_hat l t u‖*G t u) volume:=fun u=>by{
refine Integrable.mono'
  (hb.const_mul (D.C_F i*(1+|u| / (1+|l|))^(-(i:ℝ))*E_tail))
  (((D.h_F_meas l h8).1 u).norm.mul (h6.comp (measurable_const.prodMk measurable_id)).aestronglyMeasurable)
  (qn fun t=>?_)
rw[lj (qs (v7 _) (by dsimp only[G];positivity))]
have h1:=ql (D.h_F_decay i h0 l h8 t u) (h4 t u)
  (by dsimp only[G];positivity) (by positivity)
linarith}
have h3:wl (fun u:ℝ=>∫ t:ℝ,‖D.F_hat l t u‖*G t u) volume:=by{
have k1:AEStronglyMeasurable (fun u:ℝ=>∫ t:ℝ,‖D.F_hat l t u‖*G t u) volume:=((D.h_F_meas l h8).2.norm.mul h6.aestronglyMeasurable).integral_prod_right'
refine Integrable.mono'
  (hb.const_mul (D.C_F i*E_tail*(2*(1+|l|)/((i:ℝ)-1)))) k1
  (qn fun u=>?_)
rw[lj (p9 fun t=>qs (v7 _) (by dsimp only[G];positivity))]
calc
  (∫ t:ℝ,‖D.F_hat l t u‖*G t u)
    <= ∫ t:ℝ,(D.C_F i*(1+|u| / (1+|l|))^(-(i:ℝ))*E_tail)*(1+|t| / (1+|l|))^(-(i:ℝ)):=integral_mono (v u) (hb.const_mul _) fun t=>by{
have:=ql (D.h_F_decay i h0 l h8 t u) (h4 t u)
 (by dsimp only[G];positivity) (by positivity)
linarith}
  _ = (D.C_F i*(1+|u| / (1+|l|))^(-(i:ℝ))*E_tail)*(2*(1+|l|)/((i:ℝ)-1)):=by rw[wf,jb]
  _ = _:=by ring}
have u1:=qki ji hd ug hj hl h0
 (fun t u=>by dsimp only[G];positivity) (D.h_F_decay i h0 l h8)
 h4 hr v h3
have j1:wl (fun u:ℝ=>∫ t:ℝ,(q:ℝ)*(‖D.F_hat l t u‖*G t u)) volume:=by simpa only [wf] using h3.const_mul (q:ℝ)
calc
 ‖∫ u:ℝ,∫ t:ℝ,_‖<=∫ u:ℝ,‖∫ t:ℝ,_‖:=gx _
 _ <=∫ u:ℝ,∫ t:ℝ,(q:ℝ)*(‖D.F_hat l t u‖*G t u):=rt (qn fun _=>v7 _)
     j1 (qn fun u=>(gx _).trans (rt (qn fun _=>v7 _) ((v u).const_mul (q:ℝ)) (qn fun t=>hp u t)))
 _ = (q:ℝ)*∫ u:ℝ,∫ t:ℝ,‖D.F_hat l t u‖*G t u:=by simp_rw[wf]
 _ <=_:=(q5 u1 (qf q)).trans_eq (by ring)}
 rw[hq,vn,vn,sc,sc,bh,ve,vb,wi D.hY_pos]
 have hg:(Fintype.card (DirichletCharacter ℂ q):ℝ)<=(q:ℝ):=by
  have h1:Fintype.card (DirichletCharacter ℂ q)=q.totient:=by simpa only [aq] using pc ℂ q
  rw[h1];exact_mod_cast Nat.totient_le q
 have h7 :‖∑ ξ:DirichletCharacter ℂ q,∑ ψ₁:DirichletCharacter ℂ q,∑ ψ₂:DirichletCharacter ℂ q,∫ u:ℝ,∫ t:ℝ,D.F_hat l t u*(((D.Y*(D.X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*∑ χ:DirichletCharacter ℂ (q*D.h),q2a q D.h j χ ξ ψ₁ ψ₂*Q1 ψ₁ χ t*Q2 ψ₂ (χ*qj (v6 q D.h) ξ) (u-t)‖<=(q:ℝ)^4*D.C_F i*(2*(1+|l|)/((i:ℝ)-1))^2*(E_bulk+2*E_tail*(1+B1/(1+|l|))^(1-(i:ℝ))):=by{
calc
 _ <=∑ _ξ:DirichletCharacter ℂ q,∑ _ψ₁:DirichletCharacter ℂ q,∑ _ψ₂:DirichletCharacter ℂ q,((q:ℝ)*D.C_F i*(2*(1+|l|)/((i:ℝ)-1))^2*(E_bulk+2*E_tail*(1+B1/(1+|l|))^(1-(i:ℝ)))):=((zh _ _).trans (qc fun _ _=>(zh _ _).trans (qc fun _ _=>zh _ _))).trans
     (qc fun ξ _=>qc fun ψ₁ _=>qc fun ψ₂ _=>j0 ξ ψ₁ ψ₂)
 _ = (Fintype.card (DirichletCharacter ℂ q):ℝ)^3*((q:ℝ)*D.C_F i*(2*(1+|l|)/((i:ℝ)-1))^2*(E_bulk+2*E_tail*(1+B1/(1+|l|))^(1-(i:ℝ)))):=by simp only[qz,wj,w4];ring
 _ <=(q:ℝ)^3*_:=q7 (qp (qf _) hg 3)
     (by have ji:=D.hCF_nn i;positivity)
 _ = _:=by ring}
 exact (q5 h7 (by positivity)).trans_eq (by ring)
lemma qhn (D:MajorArcInput)
  {i:ℕ} (h6:2<=i) {B1 Δ M_sup G_HM:ℝ}
  (ht:0<=B1) (hΔ:0< Δ) (h9:0<=M_sup) (ha:0<=G_HM)
  (h8:∀ q∈q9 1 ⌊D.L^D.A0⌋₊,∀ (χ:DirichletCharacter ℂ (q*D.h)) (s_v:ℝ) (t:ℝ),(s_v=D.v0\/s_v=-D.v0)->|t|<=2*B1->‖q2w D.M D.h D.Z s_v (q*D.h) χ t‖<=M_sup)
  (h1:∀ q∈q9 1 ⌊D.L^D.A0⌋₊,∀ P∈D.dyadP,∀ (ψ:DirichletCharacter ℂ q) (t ξ:ℝ),
    |t|<=2*B1->∀ (β':ℕ->ℂ),(∀ n∈q8 D.N (2*D.N),‖β' n‖<=D.L^D.C_beta)->
     let Xbad:=qa.filter fun χ:DirichletCharacter ℂ (q*D.h)=>Δ<‖q2l (D.S_P P) (D.v_P P) (q*D.h)
       (χ*qj (v6 q D.h) ψ) (t+ξ)‖
     (∑ χ∈Xbad,‖q30 D.N β' (q*D.h) χ t‖^2)<=(D.L^D.C_beta)^2*(1+G_HM)) :
  ‖q8l D‖<=(D.X:ℝ)*D.Y*(4*(D.L^D.A0)^7*D.C_F i*(6*D.L^D.A0/((i:ℝ)-1))^2*((D.C_eta*(3*D.L^D.A0)*(D.C_P*D.L))^2*(Δ^2*(4*(D.L^D.C_beta)^2*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3)+D.K_h*(2*q3 ((⌊D.L^D.A0⌋₊*D.h:ℕ):ℝ)+2)*M_sup^2*(D.L^D.C_beta)^2*(1+G_HM))+2*(D.C_B^2*(4*(D.L^D.C_beta)^2*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3))*(1+B1/(3*D.L^D.A0))^(1-(i:ℝ)))):=by
 have hb:1<=D.L^D.A0:=y9 D.hL_ge D.hA0_nn;have h2:(⌊D.L^D.A0⌋₊:ℝ)<=D.L^D.A0:=zu (by positivity)
 have he:(0:ℝ)<(i:ℝ)-1:=by
  have : (2:ℝ)<=(i:ℝ):=by exact_mod_cast h6
  linarith
 have h5:(0:ℝ)<(D.X:ℝ):=by exact_mod_cast (by have:=D.hX_ge;omega:0< D.X)
 have ho:0<=q3 ((4*D.X:ℕ):ℝ):=
  w7 (by exact_mod_cast (by have:=D.hX_ge;omega:1<=4*D.X))
 have v:1<=⌊D.L^D.A0⌋₊*D.h:=yf (ar.mpr hb) D.hh_pos;have hl:0<=q3 ((⌊D.L^D.A0⌋₊*D.h:ℕ):ℝ):=w7 (by exact_mod_cast v)
 let U:ℝ:=(D.L^D.A0)^4*(D.X:ℝ)*D.Y^2*D.C_F i*(6*D.L^D.A0/((i:ℝ)-1))^2*((D.C_eta*(3*D.L^D.A0)*(D.C_P*D.L))^2*(Δ^2*(4*(D.L^D.C_beta)^2*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3)+D.K_h*(2*q3 ((⌊D.L^D.A0⌋₊*D.h:ℕ):ℝ)+2)*M_sup^2*(D.L^D.C_beta)^2*(1+G_HM))+2*(D.C_B^2*(4*(D.L^D.C_beta)^2*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3))*(1+B1/(3*D.L^D.A0))^(1-(i:ℝ)));have j1:0<=U:=by dsimp only[U];have:=D.hCF_nn i;have:=D.hKh_pos;positivity
 have hd:∀ q∈q9 1 ⌊D.L^D.A0⌋₊,∀ j:ℕ,∀ ω∈wg (-2*D.L^D.A0) (2*D.L^D.A0),‖q72 D.A_set D.M D.N q D.h D.Z D.V D.Y D.v0 ω (j:ℤ) D.η D.β D.K_sep‖<=U:=by{
intro q hq j ω hg;have hj:1<=q:=(qk.mp hq).1;have l:q<=⌊D.L^D.A0⌋₊:=(qk.mp hq).2;have hr:(q:ℝ)<=D.L^D.A0:=(by exact_mod_cast l:(q:ℝ)<=(⌊D.L^D.A0⌋₊:ℝ)).trans h2
have hy:|ω|<=2*D.L^D.A0:=d5.mpr ⟨by linarith [(l7.mp hg).1],(l7.mp hg).2⟩
have o:1+|ω|<=3*D.L^D.A0:=by linarith
have h7:(0:ℝ)<1+|ω|:=by positivity
have h0:=qjf D hq (j:ℤ) hg h6 ht hΔ h9 ha
 (h8 q hq) (h1 q hq)
have h3:(D.X:ℝ)/((q*D.h:ℕ):ℝ)<=D.K_h:=by
 have jb:(1:ℝ)<=(q:ℝ):=(by exact_mod_cast hj);have ja:(0:ℝ)<(D.h:ℝ):=(by exact_mod_cast D.hh_pos);rw[vy (by exact_mod_cast yf hj D.hh_pos)];push_cast;nlinarith [D.h_ratio,D.hKh_pos]
have hv:q3 ((q*D.h:ℕ):ℝ)<=q3 ((⌊D.L^D.A0⌋₊*D.h:ℕ):ℝ):=
 we (by exact_mod_cast yf hj D.hh_pos)
  (by exact_mod_cast yw D.h l)
have z:(1+B1/(1+|ω|))^(1-(i:ℝ))<=(1+B1/(3*D.L^D.A0))^(1-(i:ℝ)):=
 cw (by positivity)
  (zb zo (yd ht h7 o)) (by linarith)
have j2:=w7 (show (1:ℝ)<=((q*D.h:ℕ):ℝ) by exact_mod_cast yf hj D.hh_pos)
have hm:(D.X:ℝ)*((D.C_eta*(1+|ω|)*(D.C_P*D.L))^2*(Δ^2*((4*(D.L^D.C_beta)^2/(D.X:ℝ))*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3)+(2*q3 ((q*D.h:ℕ):ℝ)+2)/((q*D.h:ℕ):ℝ)*M_sup^2*(D.L^D.C_beta)^2*(1+G_HM))+2*(D.C_B^2*((4*(D.L^D.C_beta)^2/(D.X:ℝ))*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3))*(1+B1/(1+|ω|))^(1-(i:ℝ)))<=(D.C_eta*(3*D.L^D.A0)*(D.C_P*D.L))^2*(Δ^2*(4*(D.L^D.C_beta)^2*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3)+D.K_h*(2*q3 ((⌊D.L^D.A0⌋₊*D.h:ℕ):ℝ)+2)*M_sup^2*(D.L^D.C_beta)^2*(1+G_HM))+2*(D.C_B^2*(4*(D.L^D.C_beta)^2*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3))*(1+B1/(3*D.L^D.A0))^(1-(i:ℝ)):=by{
have hw:(D.X:ℝ)*((D.C_eta*(1+|ω|)*(D.C_P*D.L))^2*(Δ^2*((4*(D.L^D.C_beta)^2/(D.X:ℝ))*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3)+(2*q3 ((q*D.h:ℕ):ℝ)+2)/((q*D.h:ℕ):ℝ)*M_sup^2*(D.L^D.C_beta)^2*(1+G_HM))+2*(D.C_B^2*((4*(D.L^D.C_beta)^2/(D.X:ℝ))*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3))*(1+B1/(1+|ω|))^(1-(i:ℝ)))=(D.C_eta*(1+|ω|)*(D.C_P*D.L))^2*(Δ^2*(4*(D.L^D.C_beta)^2*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3)+((D.X:ℝ)/((q*D.h:ℕ):ℝ))*(2*q3 ((q*D.h:ℕ):ℝ)+2)*M_sup^2*(D.L^D.C_beta)^2*(1+G_HM))+2*(D.C_B^2*(4*(D.L^D.C_beta)^2*(4*D.K_h+1)*(1+q3 ((4*D.X:ℕ):ℝ))^3))*
   (1+B1/(1+|ω|))^(1-(i:ℝ)):=by field_simp [h5.ne']
rw[hw];refine zb ?_ (q5 z (by have:=D.hKh_pos;positivity))
have hz:0< D.L:=by linarith [D.hL_ge]
refine ql
 (qp (by have:=D.hCeta_nn;have:=D.hCP_nn;positivity)
  (q7 (q5 o D.hCeta_nn) (by have:=D.hCP_nn;positivity)) 2)
 (zb zo (q7 (q7 (q7
  (ql h3 (by linarith) (by linarith) D.hKh_pos.le) (z4 _)) (z4 _)) (by linarith)))
 (by have:=D.hKh_pos;positivity) (z4 _)}
have hf :(q:ℝ)^4*(D.X:ℝ)*D.Y^2*D.C_F i*(2*(1+|ω|)/((i:ℝ)-1))^2<=(D.L^D.A0)^4*(D.X:ℝ)*D.Y^2*D.C_F i*(6*D.L^D.A0/((i:ℝ)-1))^2:=by{
have j0:=D.hCF_nn i;have hY:=D.hY_pos
exact ql
 (q7 (q7 (q7 (qp (qf q) hr 4) h5.le) (z4 _)) j0)
 (qp (by positivity) (qm (by linarith) he.le) 2)
 (z4 _) (by positivity)}
have hn:(q:ℝ)^4*(D.X:ℝ)^2*D.Y^2*D.C_F i*(2*(1+|ω|)/((i:ℝ)-1))^2=
  ((q:ℝ)^4*(D.X:ℝ)*D.Y^2*D.C_F i*(2*(1+|ω|)/((i:ℝ)-1))^2)*(D.X:ℝ):=by ring
rw[hn,w8] at h0;exact h0.trans (ql hf hm (by have:=D.hKh_pos;positivity) (by have:=D.hCF_nn i;positivity))}
 unfold q8l;rw[vn,norm_inv,ve,vb,wi D.hY_pos]
 have hp:volume.real (wg (-2*D.L^D.A0) (2*D.L^D.A0))=4*D.L^D.A0:=by
  rw[Real.volume_real_Icc_of_le (by linarith)];ring
 have h4 :‖∑ q∈q9 1 ⌊D.L^D.A0⌋₊,∑ j∈(qi q).filter (fun j=>j.Coprime q),∫ ω in wg (-2*D.L^D.A0) (2*D.L^D.A0),q72 D.A_set D.M D.N q D.h D.Z D.V D.Y D.v0 ω (j:ℤ) D.η D.β D.K_sep‖<=(D.L^D.A0)^2*(4*D.L^D.A0*U):=by{
calc
 _ <=∑ q∈q9 1 ⌊D.L^D.A0⌋₊,∑ _j∈(qi q).filter (fun j=>j.Coprime q),(4*D.L^D.A0*U):=((zh _ _).trans (qc fun _ _=>zh _ _)).trans
    (qc fun q hq=>qc fun j _=>by
     have hu:=norm_setIntegral_le_of_norm_le_const (μ:=volume)
      (s:=wg (-2*D.L^D.A0) (2*D.L^D.A0))
      (hs:=isCompact_Icc.measure_lt_top)
      (f:=fun ω=>q72 D.A_set D.M D.N q D.h D.Z D.V D.Y D.v0 ω (j:ℤ) D.η D.β D.K_sep)
      (C:=U) (fun ω hg=>hd q hq j ω hg)
     rw[hp,wy U] at hu
     exact hu)
 _ = ∑ q∈q9 1 ⌊D.L^D.A0⌋₊,(((qi q).filter (fun j=>j.Coprime q)).card:ℝ)*(4*D.L^D.A0*U):=
   q6 rfl fun _ _=>by rw[qz,w4]
 _ <=∑ _q∈q9 1 ⌊D.L^D.A0⌋₊,(D.L^D.A0)*(4*D.L^D.A0*U):=qc fun q hq=>q7
    ((by exact_mod_cast ((ef _ _).trans_eq (ky q)).trans (qk.mp hq).2 :
     _ <=(⌊D.L^D.A0⌋₊:ℝ)).trans h2) (by positivity)
 _ = ((q9 1 ⌊D.L^D.A0⌋₊).card:ℝ)*((D.L^D.A0)*(4*D.L^D.A0*U)):=by rw[qz,w4]
 _ <=(D.L^D.A0)*((D.L^D.A0)*(4*D.L^D.A0*U)):=q7
    ((by rw[m3];exact_mod_cast (by omega:⌊D.L^D.A0⌋₊+1-1<=⌊D.L^D.A0⌋₊) :
     _ <=(⌊D.L^D.A0⌋₊:ℝ)).trans h2) (by positivity)
 _ = _:=by ring}
 calc
  D.Y⁻¹*‖_‖<=D.Y⁻¹*((D.L^D.A0)^2*(4*D.L^D.A0*U)):=q5 h4 (fl.mpr D.hY_pos.le)
  _ = _:=by dsimp only[U];field_simp [D.hY_pos.ne']
end MajorArcInputAndTotalBound
end
end GoldbachQuasiRh
