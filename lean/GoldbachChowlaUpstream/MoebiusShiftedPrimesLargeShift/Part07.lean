import GoldbachChowlaUpstream.MoebiusShiftedPrimesLargeShift.Part06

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
open Complex Finset BigOperators MeasureTheory GoldbachVaughan
open scoped ComplexConjugate Classical
noncomputable section
section IndexHBlocks
def qc9 {S Λ:Type*} [DecidableEq Λ] (blk:S->Λ) (lam:Λ) (f:S->ℂ) (s:S):ℂ:=if blk s=lam then f s else 0
def qeu {S Λ:Type*} [DecidableEq Λ] (blk:S->Λ) (lam:Λ)
  (K:S->S->ℂ) (s t:S):ℂ:=
 if blk s=lam/\blk t=lam then K s t else 0
def q1o (h u v:ℕ) (w:ℤ × ℤ):ℤ × ℤ:=((u:ℤ)*w.1+(q0f h u v:ℤ)*w.2,(v:ℤ)*w.1+(q3v h u v:ℤ)*w.2)
def jy (r:ℝ) (w:ℤ × ℤ):ℝ:=(w.1:ℝ)+r*(w.2:ℝ)
lemma qju {h u v:ℕ} (z:0< u) (l:u.Coprime v) (w:ℤ × ℤ) :
  let r:ℝ:=(q0f h u v:ℝ)/(u:ℝ)
  ((q1o h u v w).1:ℝ)=(u:ℝ)*jy r w/\
  ((q1o h u v w).2:ℝ)=(v:ℝ)*jy r w+(h:ℝ)*(w.2:ℝ)/(u:ℝ):=by
 have o:(u:ℝ)≠0:=ds.mpr z.ne';have i:(u:ℝ)*(q3v h u v:ℝ)=(h:ℝ)+(v:ℝ)*(q0f h u v:ℝ):=by exact_mod_cast q6m (h:=h) z l
 dsimp only[q1o,jy];push_cast;constructor
 . field_simp [o]
 . field_simp [o];linear_combination (w.2:ℝ)*i
end IndexHBlocks
section BlockInterpolation
lemma qe8 {v:ℤ × ℤ} {X0:ℕ} (ho:1<=X0)
   (hq:(X0:ℤ)<=v.1) (h6:Int.gcd v.1 v.2=1) (Δ:ℤ)
   (B:Finset (ℤ × ℤ))
   (hB:∀ v'∈B,(X0:ℤ)<=v'.1/\v'.1<=16*(X0:ℤ)/\q21 v v'=Δ) :
   B.card<=16:=by
 by_cases hb:B.Nonempty
 {
obtain ⟨v0,he⟩:=hb
have h0:=hB v0 he;have o:(0:ℤ)< v.1:=(by omega);obtain ⟨i,h7,h1⟩:=Finset.exists_min_image B Prod.fst ⟨v0,he⟩;have hm:=hB i h7
have l:∀ v'∈B,∃ k:ℕ,k<16/\v'=(i.1+(k:ℤ)*v.1,i.2+(k:ℤ)*v.2):=by{
intro v' h3;have h':=hB v' h3
have z:v.1*(v'.2-i.2)=v.2*(v'.1-i.1):=by
 have e1:v.1*v'.2-v.2*v'.1=Δ:=h'.2.2;have e2:v.1*i.2-v.2*i.1=Δ:=hm.2.2;linarith
have h4:IsCoprime v.1 v.2:=oa.mpr h6;have h8:v.1 ∣ v'.1-i.1:=h4.dvd_of_dvd_mul_left ⟨v'.2-i.2,z.symm⟩;obtain ⟨kZ,hi⟩:=h8;have hp:i.1<=v'.1:=h1 v' h3
have h5:0<=kZ:=by
 by_contra hneg;push Not at hneg;have : v.1*kZ<0:=mul_neg_of_pos_of_neg o hneg;linarith
have ha:kZ<16:=by
 by_contra hge;push Not at hge;have : 16*(X0:ℤ)<=v.1*kZ:=(by nlinarith);linarith [h'.2.1,hm.1]
refine ⟨kZ.toNat,by omega,?_⟩
have h9:(kZ.toNat:ℤ)=kZ:=kr h5;rw[h9]
have hl:v'.2-i.2=kZ*v.2:=by{
apply d6 o.ne'
calc
 v.1*(v'.2-i.2)=v.2*(v'.1-i.1):=z
 _ = v.2*(v.1*kZ):=by rw[hi]
 _ = v.1*(kZ*v.2):=by ring}
ext <;> dsimp only <;> linarith}
let hf:ℕ->ℤ × ℤ:=fun k=>(i.1+(k:ℤ)*v.1,i.2+(k:ℤ)*v.2)
have hd:B⊆(qi 16).image hf:=by
 intro v' h3;obtain ⟨k,hk,rfl⟩:=l v' h3;exact vl.mpr ⟨k,vv.mpr hk,rfl⟩
exact (wk hd).trans (dh.trans (by simp))}
 . rw[yu.mp hb];simp
lemma q3l (N:ℕ) :(q9 (-(N:ℤ)) (N:ℤ)).card=2*N+1:=by{
have i:(q9 (-(N:ℤ)) (N:ℤ)).card=(qi (2*N+1)).card:=by
 refine cz (fun x _=>(x+(N:ℤ)).toNat) ?_ ?_ ?_
 . intro x hx;rw[qk] at hx;rw[vv];omega
 . intro a l b o h;rw[qk] at l o;omega
 . intro k hk;rw[vv] at hk;exact ⟨(k:ℤ)-(N:ℤ),qk.mpr ⟨by omega,by omega⟩,by omega⟩
simpa using i}
lemma qah {v:ℤ × ℤ} {X0 Bdet:ℕ} (z:1<=X0)
  (h0:(X0:ℤ)<=v.1) (l:Int.gcd v.1 v.2=1)
  (B:Finset (ℤ × ℤ))
  (hB:∀ v'∈B,(X0:ℤ)<=v'.1/\v'.1<=16*(X0:ℤ)/\|q21 v v'|<=(Bdet:ℤ)) :
  B.card<=16*(2*Bdet+1):=by
 let Dset:Finset ℤ:=q9 (-(Bdet:ℤ)) (Bdet:ℤ)
 have o:B⊆Dset.biUnion (fun Δ=>B.filter (fun v'=>q21 v v'=Δ)):=by
  intro v' i;refine w6.mpr ⟨q21 v v',?_,q4.mpr ⟨i,rfl⟩⟩;exact qk.mpr (d5.mp (hB v' i).2.2)
 calc
  B.card<=(Dset.biUnion (fun Δ=>B.filter (fun v'=>q21 v v'=Δ))).card:=wk o
  _ <=∑ Δ∈Dset,(B.filter (fun v'=>q21 v v'=Δ)).card:=k6
  _ <=∑ _Δ∈Dset,16:=by
   refine qc fun Δ _=>qe8 z h0 l Δ _ ?_;intro v' i;have hf:=q4.mp i;have hb:=hB v' hf.1;exact ⟨hb.1,hb.2.1,hf.2⟩
  _ = Dset.card*16:=by simp
  _ = 16*(2*Bdet+1):=by rw[show Dset.card=2*Bdet+1 from q3l Bdet];ring
lemma qni {L:ℕ} {X0 Cdet S:ℝ} (o:0< X0)
  (v:Fin (L+1)->ℤ × ℤ)
  (l:∀ j,X0<=((v j).1:ℝ)) (h8:∀ j,((v j).1:ℝ)<=16*X0)
  (h5:∀ j:Fin L,|(q21 (v j.castSucc) (v j.succ):ℝ)|<=Cdet*S) :
  |(q21 (v 0) (v (v5 L)):ℝ)|<=256*(L:ℝ)*(Cdet*S):=by
 have h7:∀ j:Fin L,
   |((v j.succ).2:ℝ)/((v j.succ).1:ℝ)-((v j.castSucc).2:ℝ)/((v j.castSucc).1:ℝ)|<=(Cdet*S)/X0^2:=by
  intro j;have h1:0<((v j.castSucc).1:ℝ):=y6 o (l j.castSucc);have h2:0<((v j.succ).1:ℝ):=y6 o (l j.succ);have hd:((v j.succ).2:ℝ)/((v j.succ).1:ℝ) - ((v j.castSucc).2:ℝ)/((v j.castSucc).1:ℝ)=(q21 (v j.castSucc) (v j.succ):ℝ)/(((v j.castSucc).1:ℝ)*((v j.succ).1:ℝ)):=by unfold q21;push_cast;field_simp [h1.ne',h2.ne']
  rw[hd,fu,wi (b9 h1 h2)];have hb:X0^2<=((v j.castSucc).1:ℝ)*((v j.succ).1:ℝ):=by rw[sq];exact ql (l j.castSucc) (l j.succ) o.le h1.le
  exact (qm (h5 j) (b9 h1 h2).le).trans
   (yd (c9 (z9 _) (h5 j)) (xe o) hb)
 have z:∀ (n:ℕ) (a:Fin (n+1)->ℝ),a (v5 n)-a 0=∑ j:Fin n,(a j.succ-a j.castSucc):=by{
intro n
induction n with
| zero=>intro a;simp
| succ n ih=>
 intro a;rw[Fin.sum_univ_castSucc];simp only[Fin.succ_castSucc];rw[<-ih (fun i=>a i.castSucc)];simp only[Fin.castSucc_zero,Fin.succ_last];ring}
 have h9 :
   |((v (v5 L)).2:ℝ)/((v (v5 L)).1:ℝ)-((v 0).2:ℝ)/((v 0).1:ℝ)|<=(L:ℝ)*((Cdet*S)/X0^2):=by
  rw[z L (fun i=>((v i).2:ℝ)/((v i).1:ℝ))]
  calc
   |∑ j:Fin L,(((v j.succ).2:ℝ)/((v j.succ).1:ℝ)-((v j.castSucc).2:ℝ)/((v j.castSucc).1:ℝ))|
     <= ∑ j:Fin L,|((v j.succ).2:ℝ)/((v j.succ).1:ℝ)-((v j.castSucc).2:ℝ)/((v j.castSucc).1:ℝ)|:=zv _ _
   _ <=∑ _j:Fin L,((Cdet*S)/X0^2):=qc fun j _=>h7 j
   _ = (L:ℝ)*((Cdet*S)/X0^2):=by simp
 have h3:0<((v 0).1:ℝ):=y6 o (l 0);have h4:0<((v (v5 L)).1:ℝ):=y6 o (l (v5 L));have h6:(q21 (v 0) (v (v5 L)):ℝ)=(((v 0).1:ℝ)*((v (v5 L)).1:ℝ))*(((v (v5 L)).2:ℝ)/((v (v5 L)).1:ℝ)-((v 0).2:ℝ)/((v 0).1:ℝ)):=by unfold q21;push_cast;field_simp [h3.ne',h4.ne']
 rw[h6,gk,wi (b9 h3 h4)]
 have h0:((v 0).1:ℝ)*((v (v5 L)).1:ℝ)<=256*X0^2:=by
  have h1:=h8 0;have h2:=h8 (v5 L);nlinarith
 calc
  (((v 0).1:ℝ)*((v (v5 L)).1:ℝ))*
    |((v (v5 L)).2:ℝ)/((v (v5 L)).1:ℝ)-((v 0).2:ℝ)/((v 0).1:ℝ)|
    <= (256*X0^2)*((L:ℝ)*((Cdet*S)/X0^2)):=
     ql h0 h9 (z9 _) (by positivity)
  _ = 256*(L:ℝ)*(Cdet*S):=by field_simp [o.ne']
end BlockInterpolation
section GaussLatticeBox
def q0h (Y α:ℝ) (hl:ℤ × ℤ):ℝ:=((hl.2:ℝ)/Y)^2+((hl.1:ℝ)+(hl.2:ℝ)*α)^2
def q77 (Y α:ℝ) (u v:ℤ × ℤ):ℝ:=((u.2:ℝ)/Y)*((v.2:ℝ)/Y)+((u.1:ℝ)+(u.2:ℝ)*α)*((v.1:ℝ)+(v.2:ℝ)*α)
lemma q80 (Y α:ℝ) (i:ℤ × ℤ):0<=q0h Y α i:=by unfold q0h;positivity
lemma qj3 {Y:ℝ} (hY:0< Y) (α:ℝ) {i:ℤ × ℤ} (z:i≠(0,0)) :0< q0h Y α i:=by
 unfold q0h
 by_cases o:i.2=0
 . have h1:i.1≠0:=fun h=>z (yk h o);have l:(i.1:ℝ)≠0:=ay.mpr h1;simp only[o,oy,zero_div,zn,dk,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,zero_pow,m7];exact tm l
 . have v:(i.2:ℝ)/Y≠0:=div_ne_zero (ay.mpr o) hY.ne';exact add_pos_of_pos_of_nonneg (tm v) (z4 _)
lemma qcj {Y:ℝ} (hY:Y≠0) (α:ℝ) (u v:ℤ × ℤ) :q0h Y α u*q0h Y α v-(q77 Y α u v)^2=(((u.2*v.1-u.1*v.2:ℤ):ℝ)/Y)^2:=by
 unfold q0h q77;push_cast;field_simp [hY];ring
lemma qpa {Y:ℝ} (hY:1<=Y) (α:ℝ) :∃ (u1 u2:ℤ × ℤ) (lam:ℝ),u1≠(0,0)/\u1.2*u2.1-u1.1*u2.2=1/\0< lam/\lam^2=q0h Y α u1/\lam<=2/vq Y/\(∀ hl:ℤ × ℤ,hl≠(0,0)->lam^2<=q0h Y α hl)/\(∀ hl:ℤ × ℤ,∃ k1 k2:ℤ,hl.1=k1*u1.1+k2*u2.1/\hl.2=k1*u1.2+k2*u2.2/\
     |(k1:ℝ)|<=2*vq (q0h Y α hl)/lam/\
     |(k2:ℝ)|<=Y*lam*vq (q0h Y α hl)):=by
 have i:0< Y:=by linarith
 let Lmax:ℤ:=(⌊Y⌋₊:ℤ)+1;let Hmax:ℤ:=(⌊1+(Lmax:ℝ)*|α|⌋₊:ℤ)+1;let Box:Finset (ℤ × ℤ):=((q9 (-Hmax) Hmax) ×ˢ (q9 (-Lmax) Lmax)).filter (fun hl=>hl≠(0,0))
 have h6:((1:ℤ),(0:ℤ))∈Box:=by{
have c1:1<=Hmax:=by dsimp[Hmax];omega
have c2:0<=Lmax:=by dsimp[Lmax];omega
simp only[Box,q4,v9,qk,ne_eq,Prod.mk.injEq,one_ne_zero,and_true,not_false_eq_true];omega}
 obtain ⟨u1,ht,h7⟩:=Finset.exists_min_image Box (q0h Y α) ⟨(1,0),h6⟩;have h5:u1≠(0,0):=(q4.mp ht).2
 have vi:q0h Y α u1<=1:=by
  have vt:q0h Y α (1,0)=1:=by unfold q0h;norm_num
  exact (h7 (1,0) h6).trans_eq vt
 have h4:∀ hl:ℤ × ℤ,hl≠(0,0)->q0h Y α u1<=q0h Y α hl:=by{
intro hl kd
by_cases ji:q0h Y α hl<=1
. have j1:hl∈Box:=by
   have b4:((hl.2:ℝ)/Y)^2<=1:=(by unfold q0h at ji;linarith [z4 ((hl.1:ℝ)+(hl.2:ℝ)*α)]);have bb:((hl.1:ℝ)+(hl.2:ℝ)*α)^2<=1:=(by unfold q0h at ji;linarith [z4 ((hl.2:ℝ)/Y)])
   have v3:|(hl.2:ℝ)|<=Y:=by
    have ha:|(hl.2:ℝ)/Y|<=1:=(by nlinarith [sq_abs ((hl.2:ℝ)/Y)]);rw[fu,wi i,gm i] at ha;exact ha
   have hd:|hl.2|<=Lmax:=by{
have : ((|hl.2|:ℤ):ℝ)<=(Lmax:ℝ):=by
 push_cast [Lmax];have a4:=gb Y;linarith
exact_mod_cast this}
   have v1:|(hl.1:ℝ)|<=1+(Lmax:ℝ)*|α|:=by{
have hb:|(hl.1:ℝ)+(hl.2:ℝ)*α|<=1:=by nlinarith [sq_abs ((hl.1:ℝ)+(hl.2:ℝ)*α)]
have hc:|(hl.2:ℝ)*α|<=(Lmax:ℝ)*|α|:=by
 rw[gk];refine q7 ?_ (z9 α);have h1:((|hl.2|:ℤ):ℝ)<=(Lmax:ℝ):=(by exact_mod_cast hd);rw[n6] at h1;exact h1
have vc:=abs_sub ((hl.1:ℝ)+(hl.2:ℝ)*α) ((hl.2:ℝ)*α);have heq:((hl.1:ℝ)+(hl.2:ℝ)*α)-(hl.2:ℝ)*α=(hl.1:ℝ):=(by ring);rw[heq] at vc;linarith}
   have j0:|hl.1|<=Hmax:=by{
have : ((|hl.1|:ℤ):ℝ)<=(Hmax:ℝ):=by
 push_cast [Hmax];have a4:=gb (1+(Lmax:ℝ)*|α|);linarith
exact_mod_cast this}
   simp only[Box,q4,v9,qk];exact ⟨⟨d5.mp j0,d5.mp hd⟩,kd⟩
  exact h7 hl j1
. linarith}
 have k0:Int.gcd u1.1 u1.2=1:=by{
set g:=Int.gcd u1.1 u1.2
have wt:0< g:=Int.gcd_pos_iff.mpr (by
  by_contra h0;push Not at h0;exact h5 (yk h0.1 h0.2))
by_contra hne1;have w2:2<=g:=by omega
have w0:(g:ℤ) ∣ u1.1:=az u1.1 u1.2;have w1:(g:ℤ) ∣ u1.2:=al u1.1 u1.2;obtain ⟨a1,ug⟩:=w0;obtain ⟨a2,up⟩:=w1
have hj:(a1,a2)≠(0,0):=by
  intro h0;have h1:a1=0:=qt Prod.fst h0;have h2:a2=0:=qt Prod.snd h0;apply h5;exact yk (by rw[ug,h1,zk]) (by rw[up,h2,zk])
have hi:q0h Y α u1=((g:ℝ)^2)*q0h Y α (a1,a2):=by
  unfold q0h;rw[ug,up];push_cast;ring
have vw:0< q0h Y α (a1,a2):=qj3 i α hj;have a0:=h4 (a1,a2) hj;rw[hi] at a0
have b0:(4:ℝ)<=(g:ℝ)^2:=by
  have : (2:ℝ)<=(g:ℝ):=(by exact_mod_cast w2);nlinarith
nlinarith}
 let u0:ℤ × ℤ:=(Int.gcdB u1.1 u1.2,-Int.gcdA u1.1 u1.2)
 have jt:u1.2*u0.1-u1.1*u0.2=1:=by
  have ja:=Int.gcd_eq_gcd_ab u1.1 u1.2;rw[k0] at ja;push_cast at ja;dsimp[u0];linarith
 have o:0< q0h Y α u1:=qj3 i α h5;let q:ℤ:=round (q77 Y α u1 u0/q0h Y α u1);let u2:ℤ × ℤ:=(u0.1-q*u1.1,u0.2-q*u1.2);have z:u1.2*u2.1-u1.1*u2.2=1:=by dsimp[u2];linear_combination jt
 have j2:u2≠(0,0):=by
  intro h0;have h1:u2.1=0:=qt Prod.fst h0;have h2:u2.2=0:=qt Prod.snd h0;rw[h1,h2] at z;norm_num at z
 have hn:|q77 Y α u1 u2|<=(1/2:ℝ)*q0h Y α u1:=by{
have hm:q77 Y α u1 u2=q77 Y α u1 u0-(q:ℝ)*q0h Y α u1:=by unfold q77 q0h;dsimp[u2];push_cast;ring
rw[hm];have hr:=abs_sub_round (q77 Y α u1 u0/q0h Y α u1);have uv:q77 Y α u1 u0-(q:ℝ)*q0h Y α u1=(q77 Y α u1 u0/q0h Y α u1-(q:ℝ))*q0h Y α u1:=by field_simp [o.ne']
rw[uv,gk,wi o];exact q7 hr o.le}
 have h8:q0h Y α u1<=q0h Y α u2:=h4 u2 j2;have jb:=qcj i.ne' α u1 u2;rw[z] at jb
 have uf:(3/4:ℝ)*(q0h Y α u1*q0h Y α u2)<=(1/Y)^2:=by{
have va:(q77 Y α u1 u2)^2<=(1/4:ℝ)*(q0h Y α u1*q0h Y α u2):=by
  have h1:(q77 Y α u1 u2)^2<=((1/2:ℝ)*q0h Y α u1)^2:=(by rw[<-sq_abs];exact qp (z9 _) hn 2);nlinarith
have vu:(((1:ℤ):ℝ)/Y)^2=(1/Y)^2:=by norm_num
rw[vu] at jb;linarith}
 set lam:ℝ:=vq (q0h Y α u1);have l:0< lam:=au.mpr o;have v:lam^2=q0h Y α u1:=l6 o.le
 have hq:lam<=2/vq Y:=by{
have wv:(3/4:ℝ)*(lam^2)^2<=(1/Y)^2:=by
  have h1:lam^2*lam^2<=q0h Y α u1*q0h Y α u2:=(by rw[v];exact q5 h8 o.le);nlinarith
have he:lam^2<=4/Y:=by{
have hf:(lam^2)^2<=(4/Y)^2:=by
 have : (1/Y)^2<=(3/4:ℝ)*(4/Y)^2:=by
  have : 0<=(1/Y)^2:=z4 _;nlinarith [show (4/Y)^2=16*(1/Y)^2 by ring]
 linarith
exact (sq_le_sq₀ (z4 _) (by positivity)).mp hf}
have u3:(2/vq Y)^2=4/Y:=by rw[ev,l6 i.le];norm_num
exact (sq_le_sq₀ l.le (by positivity)).mp (u3 ▸ he)}
 have hu:vq (q0h Y α u2)<=2/(Y*lam):=by{
have hf:q0h Y α u2<=(2/(Y*lam))^2:=by{
have h1:lam^2*q0h Y α u2<=(4/3:ℝ)*(1/Y)^2:=(by rw[v];linarith);have h2:(4/3:ℝ)*(1/Y)^2<=4*(1/Y)^2:=(by have : 0<=(1/Y)^2:=z4 _;linarith)
have h3:lam^2*q0h Y α u2<=lam^2*(2/(Y*lam))^2:=by
 have heq:lam^2*(2/(Y*lam))^2=4*(1/Y)^2:=(by field_simp [i.ne',l.ne'];ring);rw[heq];linarith
exact le_of_mul_le_mul_left h3 (xe l)}
exact (sq_le_sq₀ (c6 _) (by positivity)).mp (by rwa[l6 (q80 Y α u2)])}
 refine ⟨u1,u2,lam,h5,z,l,v,hq,fun hl kd=>v.symm ▸ h4 hl kd,?_⟩;intro hl;let k1:ℤ:=hl.2*u2.1-hl.1*u2.2;let k2:ℤ:=hl.1*u1.2-hl.2*u1.1;have hv:hl.1=k1*u1.1+k2*u2.1:=by dsimp[k1,k2];linear_combination hl.1*z.symm
 have hy:hl.2=k1*u1.2+k2*u2.2:=by dsimp[k1,k2];linear_combination hl.2*z.symm
 have hz:|(k2:ℝ)|<=Y*lam*vq (q0h Y α hl):=by{
have js:=qcj i.ne' α u1 hl;have hp:u1.2*hl.1-u1.1*hl.2=k2:=by dsimp[k2];ring
rw[hp] at js;have hf:((k2:ℝ)/Y)^2<=q0h Y α u1*q0h Y α hl:=by linarith [z4 (q77 Y α u1 hl)]
have h9:|(k2:ℝ)/Y|<=lam*vq (q0h Y α hl):=by
  apply (sq_le_sq₀ (z9 _) (qs l.le (c6 _))).mp;rw[sq_abs,b6,v,l6 (q80 Y α hl)];exact hf
rw[fu,wi i,vy i] at h9;linarith}
 have hw:|(k1:ℝ)|<=2*vq (q0h Y α hl)/lam:=by{
have js:=qcj i.ne' α hl u2;have ho:hl.2*u2.1-hl.1*u2.2=k1:=rfl;rw[ho] at js;have hf:((k1:ℝ)/Y)^2<=q0h Y α hl*q0h Y α u2:=by linarith [z4 (q77 Y α hl u2)]
have h9:|(k1:ℝ)/Y|<=vq (q0h Y α hl)*vq (q0h Y α u2):=by
  apply (sq_le_sq₀ (z9 _) (qs (c6 _) (c6 _))).mp;rw[sq_abs,b6,l6 (q80 Y α hl),l6 (q80 Y α u2)];exact hf
rw[fu,wi i,vy i] at h9
calc
  |(k1:ℝ)|<=vq (q0h Y α hl)*vq (q0h Y α u2)*Y:=h9
  _ <=vq (q0h Y α hl)*(2/(Y*lam))*Y:=by{
have h1:=q5 hu (c6 (q0h Y α hl));exact q7 h1 i.le}
  _ = 2*vq (q0h Y α hl)/lam:=by field_simp [i.ne',l.ne']}
 exact ⟨k1,k2,hv,hy,hw,hz⟩
lemma q8k {d:ℕ} {Y α:ℝ} (hY:1<=Y)
   {o i:ℤ × ℤ} (h9:q21 o i=1)
   (hm:∀ k:ℕ,1<=k->(k:ℝ)<=Y^(1/5:ℝ)->Y^(-(7/10:ℝ))< q18 ((k:ℝ)*α)) :
   ∃ (b1 b2:ℤ × ℤ) (lam:ℝ),q21 b1 b2=(d:ℤ)/\Y^(-(4/5:ℝ))<=lam/\lam<=2*Y^(-(1/2:ℝ))/\(∀ k k':ℤ × ℤ,q21 (k.1*b1.1+k.2*b2.1,k.1*b1.2+k.2*b2.2) (k'.1*b1.1+k'.2*b2.1,k'.1*b1.2+k'.2*b2.2)=(d:ℤ)*q21 k k')/\(∀ (h l:ℤ) {C1 C2:ℝ},0<=C1->0<=C2->
      |(l:ℝ)|<=C1*Y->|(h:ℝ)+(l:ℝ)*α|<=C2->
      ∃ k:ℤ × ℤ,(h*o.1+l*(d:ℤ)*i.1,h*o.2+l*(d:ℤ)*i.2)=(k.1*b1.1+k.2*b2.1,k.1*b1.2+k.2*b2.2)/\
        |(k.1:ℝ)|<=2*(C1+C2)/lam/\
        |(k.2:ℝ)|<=(C1+C2)*Y*lam):=by
 have z:0< Y:=by linarith
 obtain ⟨v,u2,lam,hp,hl,h0,h7,j1,hy,hi⟩:=qpa hY α
 have hd:Y^(-(4/5:ℝ))<=lam:=by{
by_contra hlt;push Not at hlt;have kd:lam<1:=hlt.trans_le (gf hY (by norm_num))
have h1:|(v.2:ℝ)/Y| < Y^(-(4/5:ℝ)):=by
  have js:((v.2:ℝ)/Y)^2<=lam^2:=(by rw[h7];unfold q0h;linarith [z4 ((v.1:ℝ)+(v.2:ℝ)*α)]);have hw:|(v.2:ℝ)/Y|<=lam:=(sq_le_sq₀ (z9 _) h0.le).mp (by rwa[sq_abs])
  exact hw.trans_lt hlt
have h2:|(v.1:ℝ)+(v.2:ℝ)*α| < Y^(-(4/5:ℝ)):=by
  have js:((v.1:ℝ)+(v.2:ℝ)*α)^2<=lam^2:=(by rw[h7];unfold q0h;linarith [z4 ((v.2:ℝ)/Y)]);have hw:|(v.1:ℝ)+(v.2:ℝ)*α|<=lam:=(sq_le_sq₀ (z9 _) h0.le).mp (by rwa[sq_abs])
  exact hw.trans_lt hlt
by_cases hv:v.2=0
. have ji:v.1≠0:=fun h=>hp (yk h hv);have k0:(1:ℝ)<=|(v.1:ℝ)|:=(by exact_mod_cast om ji);simp only[hv,oy,zn,dk] at h2;linarith [gf hY (by norm_num:(-(4/5:ℝ))<=0)]
. let k:ℕ:=v.2.natAbs
  have ha:1<=k:=a9.mpr hv;have ht:(k:ℝ)=|(v.2:ℝ)|:=(by dsimp[k];rw[<-n6,<-lb,zd])
  have hu:(k:ℝ)<=Y^(1/5:ℝ):=by{
rw[fu,wi z,ma z] at h1
have j2:Y^(-(4/5:ℝ))*Y=Y^(1/5:ℝ):=by
  conv_lhs=>rhs;rw[<-za Y]
  rw[<-vh z];norm_num
linarith [ht,h1,j2]}
  have uf:=hm k ha hu
  have ja:q18 ((k:ℝ)*α)<=|(v.1:ℝ)+(v.2:ℝ)*α|:=by{
by_cases hq:0<=v.2
. have hb:(k:ℝ)=(v.2:ℝ):=by rw[ht,vz (by exact_mod_cast hq)]
  rw[hb];have he:=q44 ((v.2:ℝ)*α) (-v.1);simpa[sub_neg_eq_add,xm] using he
. have hb:(k:ℝ)=-(v.2:ℝ):=by rw[ht,abs_of_neg (by exact_mod_cast n9.mp hq)]
  rw[hb,neg_mul,qh8];have he:=q44 ((v.2:ℝ)*α) (-v.1);simpa[sub_neg_eq_add,xm] using he}
  have hz:Y^(-(4/5:ℝ))<=Y^(-(7/10:ℝ)):=
   qg hY (by norm_num)
  linarith}
 let b1:ℤ × ℤ:=(u2.1*o.1+u2.2*(d:ℤ)*i.1,u2.1*o.2+u2.2*(d:ℤ)*i.2);let b2:ℤ × ℤ:=(v.1*o.1+v.2*(d:ℤ)*i.1,v.1*o.2+v.2*(d:ℤ)*i.2)
 have hj:q21 b1 b2=(d:ℤ):=by{
unfold q21 at h9 ⊢;dsimp only[b1,b2]
have j0 :(u2.1*o.1+u2.2*(d:ℤ)*i.1)*(v.1*o.2+v.2*(d:ℤ)*i.2) - (u2.1*o.2+u2.2*(d:ℤ)*i.2)*(v.1*o.1+v.2*(d:ℤ)*i.1)=
   (v.2*u2.1-v.1*u2.2)*(d:ℤ)*(o.1*i.2-o.2*i.1):=by ring
rw[j0,hl,h9];ring}
 have h8:lam<=2*Y^(-(1/2:ℝ)):=by
   have heq:2/vq Y=2*Y^(-(1/2:ℝ)):=(by rw[ux,z8 z.le,z7]);rwa[<-heq]
 let h3:ℤ × ℤ:=b2;let h4:ℤ × ℤ:=(-b1.1,-b1.2)
 have h6:q21 h3 h4=(d:ℤ):=by
   have : q21 h3 h4=q21 b1 b2:=(by unfold q21;dsimp[h3,h4];ring);rw[this,hj]
 refine ⟨h3,h4,lam,h6,hd,h8,?_,?_⟩
 {
intro k k'
have hg :q21 (k.1*h3.1+k.2*h4.1,k.1*h3.2+k.2*h4.2)
      (k'.1*h3.1+k'.2*h4.1,k'.1*h3.2+k'.2*h4.2)=
   q21 h3 h4*q21 k k':=by unfold q21;ring
rw[hg,h6]}
 {
intro h l C1 C2 hC1 hC2 hl_le hh_le;obtain ⟨k1,k2,ha,hr,hn,ho⟩:=hi (h,l)
have h5:vq (q0h Y α (h,l))<=C1+C2:=by{
apply (sq_le_sq₀ (c6 _) (fk hC1 hC2)).mp;rw[l6 (q80 Y α (h,l))];unfold q0h
have h1:((l:ℝ)/Y)^2<=C1^2:=by
 rw[<-sq_abs,fu,wi z];exact qp (by positivity) ((vy z).mpr hl_le) 2
have h2:((h:ℝ)+(l:ℝ)*α)^2<=C2^2:=(by rw[<-sq_abs];exact qp (z9 _) hh_le 2);nlinarith}
refine ⟨(k1,-k2),?_,?_,?_⟩
. dsimp only at ha hr;ext <;> dsimp only[h3,h4,b1,b2]
  . rw[ha,hr];ring
  . rw[ha,hr];ring
. exact hn.trans (qm (q5 h5 (by norm_num)) h0.le)
. rw[po,mi]
  calc
   |(k2:ℝ)|<=Y*lam*vq (q0h Y α (h,l)):=ho
   _ <=Y*lam*(C1+C2):=q5 h5 (by positivity)
   _ = (C1+C2)*Y*lam:=by ring}
lemma qic {p A' B':ℕ} (hp:vm p) {a0 b0:ℤ}
   (hw:¬ ((p:ℤ) ∣ a0/\(p:ℤ) ∣ b0)) :
   ((((q9 (-(A':ℤ)) (A':ℤ)) ×ˢ (q9 (-(B':ℤ)) (B':ℤ))).filter (fun k=>(p:ℤ) ∣ a0*k.1+b0*k.2)).card:ℝ)<=9*(((A':ℝ)+1)*((B':ℝ)+1)/(p:ℝ)+((A':ℝ)+(B':ℝ)+2)):=by
 have i:(0:ℝ)<(p:ℝ):=wc.mpr hp.pos
 have hi:∀ (N:ℕ) (c r:ℤ),¬ ((p:ℤ) ∣ c)->(((q9 (-(N:ℤ)) (N:ℤ)).filter (fun x=>(p:ℤ) ∣ c*x+r)).card:ℝ)<=(2*(N:ℝ)+1)/(p:ℝ)+1:=by{
intro N c r hnc;set S:=(q9 (-(N:ℤ)) (N:ℤ)).filter (fun x=>(p:ℤ) ∣ c*x+r)
by_cases hm:S.Nonempty
. obtain ⟨x0,ho,h0⟩:=Finset.exists_min_image S id hm
  have he:IsCoprime (p:ℤ) c:=by
   have hb:qy p c.natAbs:=hp.coprime_iff_not_dvd.mpr fun hd=>hnc (f7.mp (yz.mpr hd));exact km.mpr (by simpa using hb)
  have hf:∀ x∈S,∃ t:ℕ,t<(2*N)/p+1/\x=x0+(t:ℤ)*(p:ℤ):=by{
intro x hx;have h1:(p:ℤ) ∣ c*x+r:=(q4.mp hx).2;have h2:(p:ℤ) ∣ c*x0+r:=(q4.mp ho).2
have h8:(p:ℤ) ∣ c*(x-x0):=by
 have : c*(x-x0)=(c*x+r)-(c*x0+r):=(by ring);rw[this];exact dvd_sub h1 h2
have hl:(p:ℤ) ∣ x-x0:=he.dvd_of_dvd_mul_left h8;obtain ⟨tZ,jb⟩:=hl;have j0:x0<=x:=h0 x hx;have ji:=qk.mp (q4.mp hx).1;have j1:=qk.mp (q4.mp ho).1;have hy:(0:ℤ)<(p:ℤ):=(by exact_mod_cast hp.pos)
have z:0<=tZ:=by
 by_contra hneg;push Not at hneg;have : (p:ℤ)*tZ<0:=mul_neg_of_pos_of_neg hy hneg;linarith
have l:p*tZ.toNat<=2*N:=by
 have hu:(p:ℤ)*(tZ.toNat:ℤ)<=2*(N:ℤ):=(by rw[kr z];linarith);exact_mod_cast hu
have hz:tZ.toNat<=(2*N)/p:=(rq hp.pos).mpr (by rw[wy];exact l)
refine ⟨tZ.toNat,by omega,?_⟩
rw[kr z];linarith}
  have hn:S⊆(qi ((2*N)/p+1)).image (fun t:ℕ=>x0+(t:ℤ)*(p:ℤ)):=by
   intro x hx;obtain ⟨t,ht,rfl⟩:=hf x hx;exact vl.mpr ⟨t,vv.mpr ht,rfl⟩
  have h7:S.card<=(2*N)/p+1:=
   (wk hn).trans (dh.trans (by simp))
  have hv:(((2*N)/p:ℕ):ℝ)<=(2*(N:ℝ)+1)/(p:ℝ):=by
   rw[wd i];have h1:(((2*N)/p:ℕ):ℝ)*(p:ℝ)<=((2*N:ℕ):ℝ):=(by exact_mod_cast fq (2*N) p);push_cast at h1;linarith
  have hq:(S.card:ℝ)<=(((2*N)/p:ℕ):ℝ)+1:=(by exact_mod_cast h7);linarith
. rw[yu.mp hm,cr,k7];positivity}
 have h5:((q9 (-(A':ℤ)) (A':ℤ)).card:ℝ)=2*(A':ℝ)+1:=by rw[q3l];push_cast;ring
 have h6:((q9 (-(B':ℤ)) (B':ℤ)).card:ℝ)=2*(B':ℝ)+1:=by rw[q3l];push_cast;ring
 have o:¬ ((p:ℤ) ∣ b0)\/¬ ((p:ℤ) ∣ a0):=by by_contra hboth;push Not at hboth;exact hw ⟨hboth.2,hboth.1⟩
 rcases o with hnb | hna
 {
have v:((((q9 (-(A':ℤ)) (A':ℤ)) ×ˢ (q9 (-(B':ℤ)) (B':ℤ))).filter (fun k=>(p:ℤ) ∣ a0*k.1+b0*k.2)).card:ℝ)=∑ k1∈q9 (-(A':ℤ)) (A':ℤ),(((q9 (-(B':ℤ)) (B':ℤ)).filter (fun k2=>(p:ℤ) ∣ b0*k2+a0*k1)).card:ℝ):=by
  rw[cd,f9,y4];refine q6 rfl fun k1 _=>?_;rw[cd,f9];refine q6 rfl fun k2 _=>by rw[xm (a0*k1) (b0*k2)]
rw[v]
calc
  _ <=∑ _k1∈q9 (-(A':ℤ)) (A':ℤ),((2*(B':ℝ)+1)/(p:ℝ)+1):=qc fun k1 _=>hi B' b0 (a0*k1) hnb
  _ = (2*(A':ℝ)+1)*((2*(B':ℝ)+1)/(p:ℝ)+1):=by rw[qz,w4,h5]
  _ <=9*(((A':ℝ)+1)*((B':ℝ)+1)/(p:ℝ)+((A':ℝ)+(B':ℝ)+2)):=by{
have h1:(2*(A':ℝ)+1)*(2*(B':ℝ)+1)<=9*(((A':ℝ)+1)*((B':ℝ)+1)):=by nlinarith
have hj:(2*(A':ℝ)+1)*((2*(B':ℝ)+1)/(p:ℝ))<=9*(((A':ℝ)+1)*((B':ℝ)+1)/(p:ℝ)):=by
 rw[<-fe,<-fe];exact qm h1 i.le
nlinarith}}
 {
have v:((((q9 (-(A':ℤ)) (A':ℤ)) ×ˢ (q9 (-(B':ℤ)) (B':ℤ))).filter (fun k=>(p:ℤ) ∣ a0*k.1+b0*k.2)).card:ℝ)=∑ k2∈q9 (-(B':ℤ)) (B':ℤ),(((q9 (-(A':ℤ)) (A':ℤ)).filter (fun k1=>(p:ℤ) ∣ a0*k1+b0*k2)).card:ℝ):=by
  rw[cd,f9,y4,qo];refine q6 rfl fun k2 _=>?_;rw[cd,f9]
rw[v]
calc
  _ <=∑ _k2∈q9 (-(B':ℤ)) (B':ℤ),((2*(A':ℝ)+1)/(p:ℝ)+1):=qc fun k2 _=>hi A' a0 (b0*k2) hna
  _ = (2*(B':ℝ)+1)*((2*(A':ℝ)+1)/(p:ℝ)+1):=by rw[qz,w4,h6]
  _ <=9*(((A':ℝ)+1)*((B':ℝ)+1)/(p:ℝ)+((A':ℝ)+(B':ℝ)+2)):=by{
have h1:(2*(B':ℝ)+1)*(2*(A':ℝ)+1)<=9*(((A':ℝ)+1)*((B':ℝ)+1)):=by nlinarith
have hj:(2*(B':ℝ)+1)*((2*(A':ℝ)+1)/(p:ℝ))<=9*(((A':ℝ)+1)*((B':ℝ)+1)/(p:ℝ)):=by
 rw[<-fe,<-fe];exact qm h1 i.le
nlinarith}}
end GaussLatticeBox
section MinorOpNorms
lemma q1w :wl (fun v:ℝ=>(1+|v|)^(-2:ℝ)) volume:=by
 have i:wl (fun v:ℝ=>(1+‖v‖)^(-(2:ℝ))) volume:=by
  simpa[z8 (by positivity:(0:ℝ)<=1+‖(_ : ℝ)‖)] using
   (integrable_one_add_norm (E:=ℝ) (μ:=volume) (r:=(2:ℝ)) (by norm_num))
 simpa only [vb] using i
lemma q8f {T:ℝ} (hT:0<=T) :(∫ v in (wg (-T) T)ᶜ,(48:ℝ)/(1+|v|)^2)<=96/(1+T):=by{
have z:(wg (-T) T)ᶜ=Set.Iio (-T)∪be T:=by ext v;simp only[an,l7,th,lh,k5,not_and_or,n9]
have h5:Disjoint (Set.Iio (-T)) (be T):=by rw[mh];intro v h1 h2;simp only[lh,k5] at h1 h2;linarith
have o:IntegrableOn (fun v:ℝ=>(48:ℝ)/(1+|v|)^2) (be T):=by
 have i:=(q1w.const_mul (48:ℝ)).integrableOn (s:=be T);refine i.congr_fun (fun v _=>?_) b5;dsimp only;rw[z8 (by positivity),show (2:ℝ)=((2:ℕ):ℝ) by norm_num,qq,z7]
have l:IntegrableOn (fun v:ℝ=>(48:ℝ)/(1+|v|)^2) (Set.Iio (-T)):=by
 have i:=(q1w.const_mul (48:ℝ)).integrableOn (s:=Set.Iio (-T));refine i.congr_fun (fun v _=>?_) measurableSet_Iio;dsimp only;rw[z8 (by positivity),show (2:ℝ)=((2:ℕ):ℝ) by norm_num,qq,z7]
have h4:(∫ v in be T,(48:ℝ)/(1+|v|)^2)=48/(1+T):=by{
have h0:(∫ v in be T,(48:ℝ)/(1+|v|)^2)=48*∫ v in be T,(1+v)^(-2:ℝ):=by
 rw[<-wf];refine gp b5 fun v hv=>?_;have h7:0<=v:=c9 hT (k5.mp hv).le
 rw[vz h7,z8 (by positivity),show (2:ℝ)=((2:ℕ):ℝ) by norm_num,
  qq,z7]
rw[h0]
have h3:(∫ v in be T,(1+v)^(-2:ℝ))=∫ u in be (1+T),u^(-2:ℝ):=by
 rw[<-MeasureTheory.integral_indicator b5,← MeasureTheory.integral_indicator b5,← me (fun u:ℝ=>(be (1+T)).indicator (fun y=>y^(-2:ℝ)) u) 1];congr 1;funext v
 by_cases hv:T< v
 . rw[Set.indicator_of_mem hv,Set.indicator_of_mem (show 1+T< v+1 by linarith),xm v 1]
 . rw[Set.indicator_of_notMem hv,Set.indicator_of_notMem (show ¬ (1+T< v+1) by linarith)]
rw[h3,integral_Ioi_rpow_of_lt (by norm_num:(-2:ℝ) < -1) (by linarith:0<1+T)]
rw[show (-2:ℝ)+1=-1 by norm_num,ke]
ring}
have h6:(∫ v in Set.Iio (-T),(48:ℝ)/(1+|v|)^2)=48/(1+T):=by
 rw[<-t7,<-integral_comp_neg_Ioi T];simpa only [mi] using h4
rw[z,MeasureTheory.setIntegral_union h5 b5 l o,h6,h4];ring_nf;exact zo}
lemma qfv (v:ℝ) :FourierTransform.fourier (fun t:ℝ=>(q7g t:ℂ)) v=(q37 v:ℂ):=by{
rw[Real.fourier_eq']
have hb:(fun t:ℝ=>wo (↑(-2*v4*inner ℝ t v)*Complex.I) • (q7g t:ℂ))=fun t:ℝ=>(q7g t:ℂ)*wo ((-2*v4*v:ℂ)*Complex.I*(t:ℂ)):=by
  funext t
  simp only[kq,RCLike.inner_apply,conj_trivial];push_cast;rw[wy];congr 2;ring
rw[hb]
have hd:(∫ t:ℝ,(q7g t:ℂ)*wo ((-2*v4*v:ℂ)*Complex.I*(t:ℂ)))=∫ t in (-8:ℝ)..8,(q7g t:ℂ)*wo ((-2*v4*v:ℂ)*Complex.I*(t:ℂ)):=by{
rw[intervalIntegral.integral_of_le (by norm_num:(-8:ℝ)<=8),
  ← e9,
  ← MeasureTheory.integral_indicator measurableSet_Icc]
congr 1;funext t
by_cases i:t∈wg (-8:ℝ) 8
. rw[Set.indicator_of_mem i]
. rw[Set.indicator_of_notMem i]
  have hg:8<=|t|:=by{
simp only[l7,not_and_or,n9] at i
rcases i with h1 | h2
. rw[abs_of_neg (by linarith)];linarith
. rw[wi (by linarith)];linarith}
  rw[qab hg,fm,zn]}
rw[hd]
have l:Continuous (fun t:ℝ=>(q7g t:ℂ)*wo ((-2*v4*v:ℂ)*Complex.I*(t:ℂ))):=by{
have hi:Continuous q7g:=by
  unfold q7g;exact continuous_const.max (continuous_const.min ((continuous_const.sub continuous_abs).div_const 4))
exact (g7.comp hi).mul
  (bu.comp (continuous_const.mul g7))}
rw[<-kw (b:=(-4:ℝ)) (l.intervalIntegrable _ _) (l.intervalIntegrable _ _),← kw (a:=(-4:ℝ)) (b:=(4:ℝ)) (c:=(8:ℝ)) (l.intervalIntegrable _ _) (l.intervalIntegrable _ _)]
have hL:∀ t∈xl (-8:ℝ) (-4),q7g t=(8+t)/4:=by{
intro t i;rw[Set.uIcc_of_le (by norm_num)] at i
rcases i with ⟨ht1,ht2⟩
unfold q7g;rw[abs_of_nonpos (by linarith),min_eq_right (by linarith),kl (by linarith)];ring}
have hM:∀ t∈xl (-4:ℝ) 4,q7g t=1:=by
  intro t i;rw[Set.uIcc_of_le (by norm_num)] at i
  exact qge (d5.mpr i)
have hR:∀ t∈xl (4:ℝ) 8,q7g t=(8-t)/4:=by{
intro t i;rw[Set.uIcc_of_le (by norm_num)] at i
rcases i with ⟨ht1,ht2⟩
unfold q7g;rw[vz (by linarith),min_eq_right (by linarith),kl (by linarith)]}
by_cases hv:v=0
. subst hv;simp only[q37,↓reduceIte,fm,zk,zn,o1,wh]
  have i1:(∫ t in (-8:ℝ)..(-4),(q7g t:ℂ))=∫ t in (-8:ℝ)..(-4),(((8+t)/4:ℝ):ℂ):=
    bd fun t i=>by rw[hL t i]
  have i2:(∫ t in (-4:ℝ)..4,(q7g t:ℂ))=∫ _t in (-4:ℝ)..4,(1:ℂ):=
    bd fun t i=>by rw[hM t i,gl]
  have i3:(∫ t in (4:ℝ)..8,(q7g t:ℂ))=∫ t in (4:ℝ)..8,(((8-t)/4:ℝ):ℂ):=
    bd fun t i=>by rw[hR t i]
  rw[i1,i2,i3]
  have d1:∀ t∈xl (-8:ℝ) (-4),HasDerivAt (fun x:ℝ=>(((8+x)^2/8:ℝ):ℂ)) ((((8+t)/4:ℝ):ℂ)) t:=by{
intro t _
have h9:(fun x:ℝ=>(((8+x)^2/8:ℝ):ℂ))=fun x:ℝ=>(8+(x:ℂ))^2/8:=by
 funext x;push_cast;rfl
rw[h9]
have h1:HasDerivAt (fun x:ℝ=>(8:ℂ)+(x:ℂ)) (1:ℂ) t:=by
 have h0:=(hasDerivAt_const t (8:ℂ)).add (Complex.ofRealCLM.hasDerivAt (x:=t));change HasDerivAt (fun x:ℝ=>(8:ℂ)+(x:ℂ)) (0+Complex.ofRealCLM 1) t at h0;simpa only [m7,Complex.ofRealCLM_apply,gl] using h0
have h2:=(h1.pow 2).div_const (8:ℂ)
convert h2 using 1;push_cast;ring}
  have d3:∀ t∈xl (4:ℝ) 8,HasDerivAt (fun x:ℝ=>(-((8-x)^2/8):ℂ)) ((((8-t)/4:ℝ):ℂ)) t:=by{
intro t _
have h9:(fun x:ℝ=>(-((8-x)^2/8):ℂ))=fun x:ℝ=>-((8-(x:ℂ))^2/8):=by
 funext x;rfl
rw[h9]
have h1:HasDerivAt (fun x:ℝ=>(8:ℂ)-(x:ℂ)) (-1:ℂ) t:=by
 have h0:=(hasDerivAt_const t (8:ℂ)).sub (Complex.ofRealCLM.hasDerivAt (x:=t));change HasDerivAt (fun x:ℝ=>(8:ℂ)-(x:ℂ)) (0-Complex.ofRealCLM 1) t at h0;simpa only [zero_sub,Complex.ofRealCLM_apply,gl] using h0
have h2:=((h1.pow 2).div_const (8:ℂ)).neg
convert h2 using 1;push_cast;ring}
  rw[dn d1 ((by fun_prop:Continuous _).intervalIntegrable _ _),
    intervalIntegral.integral_const,
    dn d3 ((by fun_prop:Continuous _).intervalIntegrable _ _)]
  norm_num
. set c:ℂ:=(-2*v4*v:ℂ)*Complex.I
  have hc:c≠0:=by{
dsimp[c]
exact gw (gw (gw (by norm_num) (cc.mpr tg))
 (cc.mpr hv)) Complex.I_ne_zero}
  have i1:(∫ t in (-8:ℝ)..(-4),(q7g t:ℂ)*wo (c*(t:ℂ)))=∫ t in (-8:ℝ)..(-4),((8+(t:ℂ))/4)*wo (c*(t:ℂ)):=
    bd fun t i=>by rw[hL t i];push_cast;rfl
  have i2:(∫ t in (-4:ℝ)..4,(q7g t:ℂ)*wo (c*(t:ℂ)))=∫ t in (-4:ℝ)..4,wo (c*(t:ℂ)):=
    bd fun t i=>by rw[hM t i,gl,zf]
  have i3:(∫ t in (4:ℝ)..8,(q7g t:ℂ)*wo (c*(t:ℂ)))=∫ t in (4:ℝ)..8,((8-(t:ℂ))/4)*wo (c*(t:ℂ)):=
    bd fun t i=>by rw[hR t i];push_cast;rfl
  rw[i1,i2,i3]
  have z:∀ t:ℝ,HasDerivAt (fun x:ℝ=>wo (c*(x:ℂ))) (c*wo (c*(t:ℂ))) t:=by
    intro t;have h1:HasDerivAt (fun x:ℝ=>c*(x:ℂ)) c t:=(by simpa using (Complex.ofRealCLM.hasDerivAt (x:=t)).const_mul c);simpa[wy] using h1.cexp
  have d1:∀ t∈xl (-8:ℝ) (-4),HasDerivAt (fun x:ℝ=>((8+(x:ℂ))/4)*wo (c*(x:ℂ))/c - wo (c*(x:ℂ))/(4*c^2))
      (((8+(t:ℂ))/4)*wo (c*(t:ℂ))) t:=by
    intro t _;have ha:HasDerivAt (fun x:ℝ=>(8+(x:ℂ))/4) (1/4:ℂ) t:=(by simpa using ((hasDerivAt_const t (8:ℂ)).add (Complex.ofRealCLM.hasDerivAt (x:=t))).div_const 4);have h1:=((ha.mul (z t)).div_const c).sub ((z t).div_const (4*c^2))
    convert h1 using 1;field_simp [hc];ring
  have d2:∀ t∈xl (-4:ℝ) 4,HasDerivAt (fun x:ℝ=>wo (c*(x:ℂ))/c) (wo (c*(t:ℂ))) t:=by{
intro t _;have h1:=(z t).div_const c
convert h1 using 1;field_simp [hc]}
  have d3:∀ t∈xl (4:ℝ) 8,HasDerivAt (fun x:ℝ=>((8-(x:ℂ))/4)*wo (c*(x:ℂ))/c+wo (c*(x:ℂ))/(4*c^2))
      (((8-(t:ℂ))/4)*wo (c*(t:ℂ))) t:=by
    intro t _;have ha:HasDerivAt (fun x:ℝ=>(8-(x:ℂ))/4) (-(1/4:ℂ)) t:=(by simpa[neg_div] using ((hasDerivAt_const t (8:ℂ)).sub (Complex.ofRealCLM.hasDerivAt (x:=t))).div_const 4);have h1:=((ha.mul (z t)).div_const c).add ((z t).div_const (4*c^2))
    convert h1 using 1;field_simp [hc];ring
  rw[dn d1 ((by fun_prop:Continuous _).intervalIntegrable _ _),
    dn d2 ((by fun_prop:Continuous _).intervalIntegrable _ _),
    dn d3 ((by fun_prop:Continuous _).intervalIntegrable _ _)]
  have o :(((8+((-4:ℝ):ℂ))/4*wo (c*((-4:ℝ):ℂ))/c - wo (c*((-4:ℝ):ℂ))/(4*c^2)) - ((8+((-8:ℝ):ℂ))/4*wo (c*((-8:ℝ):ℂ))/c - wo (c*((-8:ℝ):ℂ))/(4*c^2)))+((wo (c*((4:ℝ):ℂ))/c-wo (c*((-4:ℝ):ℂ))/c)+(((8-((8:ℝ):ℂ))/4*wo (c*((8:ℝ):ℂ))/c+wo (c*((8:ℝ):ℂ))/(4*c^2)) - ((8-((4:ℝ):ℂ))/4*wo (c*((4:ℝ):ℂ))/c+wo (c*((4:ℝ):ℂ))/(4*c^2))))=((wo (c*8)+wo (-(c*8))) - (wo (c*4)+wo (-(c*4))))/(4*c^2):=by
    have hq:c*((-4:ℝ):ℂ)=-(c*4):=(by push_cast;ring);have hr:c*((-8:ℝ):ℂ)=-(c*8):=(by push_cast;ring);have hu:c*((4:ℝ):ℂ)=c*4:=(by push_cast;rfl);have hw:c*((8:ℝ):ℂ)=c*8:=(by push_cast;rfl);rw[hq,hr,hu,hw];push_cast;field_simp [hc];ring
  rw[o]
  have h7:∀ k:ℝ,wo (c*(k:ℂ))+wo (-(c*(k:ℂ)))=2*(ac (2*v4*v*k):ℂ):=by
    intro k;have hp:c*(k:ℂ)=-(((2*v4*v*k:ℝ):ℂ)*Complex.I):=(by dsimp[c];push_cast;ring);rw[hp,neg_neg,Complex.ofReal_cos,Complex.cos];ring
  have ho:4*c^2=-(16*(v4:ℂ)^2*(v:ℂ)^2):=by{
dsimp[c]
calc
 4*(-2*(v4:ℂ)*(v:ℂ)*Complex.I)^2
   = 16*(v4:ℂ)^2*(v:ℂ)^2*(Complex.I^2):=by ring
 _ = -(16*(v4:ℂ)^2*(v:ℂ)^2):=by rw[Complex.I_sq];ring}
  have h8:wo (c*8)+wo (-(c*8))=2*(ac (16*v4*v):ℂ):=by
    simpa[show (2*v4*v*8:ℝ)=16*v4*v by ring] using h7 8
  have h4:wo (c*4)+wo (-(c*4))=2*(ac (8*v4*v):ℂ):=by
    simpa[show (2*v4*v*4:ℝ)=8*v4*v by ring] using h7 4
  rw[h8,h4,ho];dsimp[q37];rw[qu hv]
  have he:ac (8*v4*v)-ac (16*v4*v)=2*nx (12*v4*v)*nx (4*v4*v):=by
    have h1:8*v4*v=12*v4*v-4*v4*v:=(by ring);have h2:16*v4*v=12*v4*v+4*v4*v:=(by ring);rw[h1,h2,Real.cos_sub,Real.cos_add];ring
  have h3:(4*(v4:ℂ)^2*(v:ℂ)^2)≠0:=by{
exact gw (gw (by norm_num) (tz 2 (cc.mpr tg)))
 (tz 2 (cc.mpr hv))}
  have h6:(ac (8*v4*v):ℂ)-(ac (16*v4*v):ℂ)=2*(nx (12*v4*v):ℂ)*(nx (4*v4*v):ℂ):=(by exact_mod_cast he);have h5:2*(ac (16*v4*v):ℂ)-2*(ac (8*v4*v):ℂ)=-(4*(nx (12*v4*v):ℂ)*(nx (4*v4*v):ℂ)):=(by linear_combination -2*h6);rw[h5,xz,dz,dz,dz,dr,dr,Complex.ofReal_ofNat];field_simp [h3];ring}
lemma qjl (u:ℝ) :(q7g u:ℂ)=∫ v:ℝ,(q37 v:ℂ)*eC (u*v):=by{
let f:ℝ->ℂ:=fun t=>(q7g t:ℂ)
have i:Continuous f:=by
 have h5:Continuous q7g:=by
  unfold q7g;exact continuous_const.max (continuous_const.min ((continuous_const.sub continuous_abs).div_const 4))
 exact g7.comp h5
have h0:wl f volume:=by{
refine i.integrable_of_hasCompactSupport ?_;refine HasCompactSupport.of_support_subset_isCompact (isCompact_Icc (a:=(-8:ℝ)) (b:=8)) ?_;intro t ht;by_contra hnot;apply ht
have h4:8<=|t|:=by
 simp only[l7,not_and_or,n9] at hnot
 rcases hnot with h1 | h2
 . rw[abs_of_neg (by linarith)];linarith
 . rw[wi (by linarith)];linarith
simp[f,qab h4]}
have l:FourierTransform.fourier f=fun v:ℝ=>(q37 v:ℂ):=
 funext qfv
have o:wl (FourierTransform.fourier f) volume:=by{
rw[l]
have h3:AEStronglyMeasurable (fun v:ℝ=>(q37 v:ℂ)) volume:=by{
have h1:Measurable q37:=by
 unfold q37
 exact Measurable.ite (measurableSet_singleton 0) measurable_const
  (((xr.comp (continuous_const.mul continuous_id)).measurable.mul (xr.comp (continuous_const.mul continuous_id)).measurable).div (continuous_const.mul (continuous_id.pow 2)).measurable)
exact (Complex.continuous_ofReal.measurable.comp h1).aestronglyMeasurable}
refine (q1w.const_mul (48:ℝ)).mono' h3
 (qn fun v=>?_)
rw[ve,vb,z8 (by positivity),
 show (2:ℝ)=((2:ℕ):ℝ) by norm_num,qq,<-z7]
exact qa2 v}
have z:=congrFun (i.fourierInv_fourier_eq h0 o) u;rw[l,Real.fourierInv_eq'] at z;dsimp only[f] at z;rw[<-z];refine zq (qn fun v=>?_);simp only[kq,RCLike.inner_apply,conj_trivial,eC];push_cast;rw[wy];congr 2;ring}
lemma qm9 (ξ:ℝ) {Q:ℕ} (hQ:1<=Q) :∃ (c:ℤ) (q:ℕ),1<=q/\q<=Q/\qy c.natAbs q/\
   |ξ - (c:ℝ)/(q:ℝ)|<=1/((q:ℝ)*(Q:ℝ)):=by
 have i:(0:ℝ)<(Q:ℝ):=wc.mpr hQ
 let v:Fin (Q+1)->Fin Q:=fun k=>⟨⌊(Q:ℝ)*Int.fract ((k.1:ℝ)*ξ)⌋₊,by
   have hf:=Int.fract_lt_one ((k.1:ℝ)*ξ)
   exact (Nat.floor_lt (qs i.le (x9 _))).mpr (by nlinarith)⟩
 have hl:Fintype.card (Fin Q)< Fintype.card (Fin (Q+1)):=by simp
 obtain ⟨k1,k2,j0,hi⟩:=Fintype.exists_ne_map_eq_of_card_lt v hl
 have hd:∃ a b:Fin (Q+1),a.1< b.1/\v a=v b:=by{
rcases lt_or_gt_of_ne (Fin.val_ne_of_ne j0) with hlt | hgt
. exact ⟨k1,k2,hlt,hi⟩
. exact ⟨k2,k1,hgt,hi.symm⟩}
 obtain ⟨a,b,hw,hy⟩:=hd;let l:ℕ:=b.1-a.1;have o:1<=l:=by omega
 have hg:l<=Q:=by omega
 let c0:ℤ:=⌊(b.1:ℝ)*ξ⌋ - ⌊(a.1:ℝ)*ξ⌋
 have z:|Int.fract ((b.1:ℝ)*ξ)-Int.fract ((a.1:ℝ)*ξ)|<=1/(Q:ℝ):=by{
have hj:⌊(Q:ℝ)*Int.fract ((a.1:ℝ)*ξ)⌋₊=⌊(Q:ℝ)*Int.fract ((b.1:ℝ)*ξ)⌋₊:=qt Fin.val hy;set m:=⌊(Q:ℝ)*Int.fract ((a.1:ℝ)*ξ)⌋₊;have k0:(m:ℝ)<=(Q:ℝ)*Int.fract ((a.1:ℝ)*ξ):=zu (qs i.le (x9 _));have kd:(Q:ℝ)*Int.fract ((a.1:ℝ)*ξ)<(m:ℝ)+1:=gb _;have u1:(m:ℝ)<=(Q:ℝ)*Int.fract ((b.1:ℝ)*ξ):=by rw[hj];exact zu (qs i.le (x9 _))
have u2:(Q:ℝ)*Int.fract ((b.1:ℝ)*ξ)<(m:ℝ)+1:=by rw[hj];exact gb _
rw[wd i,<-wi i,<-gk,o0,wy _ (Q:ℝ),wy _ (Q:ℝ)];exact d5.mpr ⟨by linarith,by linarith⟩}
 have hm:|(l:ℝ)*ξ - (c0:ℝ)|<=1/(Q:ℝ):=by{
have heq:(l:ℝ)*ξ - (c0:ℝ)=Int.fract ((b.1:ℝ)*ξ)-Int.fract ((a.1:ℝ)*ξ):=by
 dsimp only[l,c0];rw[Int.fract,Int.fract,di hw.le];push_cast;ring
rw[heq];exact z}
 set g:ℕ:=bl c0.natAbs l;have h5:0< g:=sf _ o;have h0:g ∣ l:=yp _ _;have h9:(g:ℤ) ∣ c0:=f7.mp (yz.mpr (g5 _ _));let q:ℕ:=l/g;let c:ℤ:=c0/(g:ℤ);have ht:1<=q:=dy (g6 o h0) h5;have ho:q<=Q:=(fp l g).trans hg
 have hq:qy c.natAbs q:=by{
have h8:c0.natAbs=g*c.natAbs:=by
 have hr:c0=(g:ℤ)*c:=(lw h9).symm;rw[hr,a8,Int.natAbs_natCast]
have ha:l=g*q:=(vd h0).symm;apply ce;intro p hp j1 j2;have h1:g*p ∣ c0.natAbs:=h8 ▸ tr g j1;have h2:g*p ∣ l:=ha ▸ tr g j2;have h3:g*p ∣ g:=bo h1 h2;have h4:g*p<=g:=g6 h5 h3;have uf:2<=p:=hp.two_le;nlinarith}
 have hu:(c:ℝ)/(q:ℝ)=(c0:ℝ)/(l:ℝ):=by{
have he:(l:ℝ)=(g:ℝ)*(q:ℝ):=by exact_mod_cast (vd h0).symm
have hb:(c0:ℝ)=(g:ℝ)*(c:ℝ):=by exact_mod_cast (lw h9).symm
have hz:(g:ℝ)≠0:=ds.mpr h5.ne';have hn:(q:ℝ)≠0:=ds.mpr (by omega)
rw[hb,he];field_simp [hz,hn]}
 refine ⟨c,q,ht,ho,hq,?_⟩;rw[hu];have h6:(0:ℝ)<(l:ℝ):=wc.mpr o;have hn:(0:ℝ)<(q:ℝ):=wc.mpr ht;have h7:(q:ℝ)<=(l:ℝ):=by exact_mod_cast fp l g
 have h1:|ξ - (c0:ℝ)/(l:ℝ)|<=1/((l:ℝ)*(Q:ℝ)):=by{
have heq:ξ - (c0:ℝ)/(l:ℝ)=((l:ℝ)*ξ - (c0:ℝ))/(l:ℝ):=by field_simp [h6.ne']
rw[heq,fu,wi h6,vy h6]
calc
 |(l:ℝ)*ξ - (c0:ℝ)|<=1/(Q:ℝ):=hm
 _ = 1/((l:ℝ)*(Q:ℝ))*(l:ℝ):=by field_simp [h6.ne',i.ne']}
 exact h1.trans (gh (b9 hn i) (q7 h7 i.le))
lemma qcc {A0 L Y θ v:ℝ}
  (hw:1<=L^A0) (hY:2*(L^A0)^2< Y)
  (hg:θ∈q2i A0 L Y) (hv:|v|<=L^A0/2) :
  let Q:ℕ:=⌈Y/L^A0⌉₊
  ∃ (c:ℤ) (q:ℕ),1<=q/\L^A0<(q:ℝ)/\q<=Q/\qy c.natAbs q/\
   |(θ+v/Y)-(c:ℝ)/(q:ℝ)|<=1/((q:ℝ)^2):=by
 intro Q;have l:0< L^A0:=by linarith
 have hY_pos:0< Y:=by nlinarith
 have hl:1<=Q:=by{
dsimp[Q]
exact cf.mpr (by
 intro h0;have h4:Y/L^A0<=0:=e0.mp h0;have hp:0< Y/L^A0:=nb hY_pos l
 linarith)}
 obtain ⟨c,q,h5,hf,hb,hd⟩:=qm9 (θ+v/Y) hl;have h2:(0:ℝ)<(q:ℝ):=wc.mpr h5;have hy:Y/L^A0<=(Q:ℝ):=Nat.le_ceil _
 have h6:L^A0<(q:ℝ):=by{
by_contra h4;push Not at h4
have o:|θ - (c:ℝ)/(q:ℝ)|<=(3/2:ℝ)*L^A0/Y:=by{
have hr:|θ - (c:ℝ)/(q:ℝ)|<=|(θ+v/Y)-(c:ℝ)/(q:ℝ)|+|v/Y|:=by
  have : θ - (c:ℝ)/(q:ℝ)=((θ+v/Y)-(c:ℝ)/(q:ℝ))-v/Y:=(by ring);rw[this];exact abs_sub _ _
have hz:1/((q:ℝ)*(Q:ℝ))<=L^A0/Y:=by{
have h1:Y/L^A0<=(q:ℝ)*(Q:ℝ):=by
 have : (1:ℝ)<=(q:ℝ):=(by exact_mod_cast h5);nlinarith
calc
 1/((q:ℝ)*(Q:ℝ))<=1/(Y/L^A0):=gh (nb hY_pos l) h1
 _ = L^A0/Y:=one_div_div Y (L^A0)}
have j0:|v/Y|<=(L^A0/2)/Y:=(by rw[fu,wi hY_pos];exact qm hv hY_pos.le);have hm:(L^A0/2)/Y=(1/2:ℝ)*(L^A0/Y):=(by ring);have hu:(3/2:ℝ)*L^A0/Y=(3/2:ℝ)*(L^A0/Y):=(by ring);linarith}
have i:|θ - (c:ℝ)/(q:ℝ)| < 1/(q:ℝ):=by
 have h1:(3/2:ℝ)*L^A0/Y<1/(q:ℝ):=by
   rw[div_lt_div_iff₀ hY_pos h2];have hq:L^A0*(q:ℝ)<=(L^A0)^2:=(by rw[sq];exact q5 h4 l.le);nlinarith
 exact o.trans_lt h1
have hi:0<=θ/\θ<1:=hg.1
have h3:0<=c:=by
 by_contra hneg;push Not at hneg;have h8:(c:ℝ)<= -1:=by exact_mod_cast (show c<= -1 by omega)
 have he:(c:ℝ)/(q:ℝ)<= -1/(q:ℝ):=qm h8 h2.le;have hn : -1/(q:ℝ)=-(1/(q:ℝ)):=(by ring);have h7:=(abs_lt.mp i).2;linarith
have ha:c<=(q:ℤ):=by
 by_contra hgt;push Not at hgt;have h8:(q:ℝ)+1<=(c:ℝ):=by exact_mod_cast (show (q:ℤ)+1<=c by omega)
 have he:1+1/(q:ℝ)<=(c:ℝ)/(q:ℝ):=(by rw[wd h2];field_simp [h2.ne'];linarith);have h7:=(abs_lt.mp i).1;linarith
have z:θ∈q4r A0 L Y:=by{
refine ⟨hi,q,h5,h4,c.toNat,by omega,?_,?_⟩
. have heq:c.toNat=c.natAbs:=(by omega);rwa[heq]
. have h9:(c.toNat:ℝ)=(c:ℝ):=(by exact_mod_cast kr h3);rw[h9]
  have : (3/2:ℝ)*L^A0/Y<=2*L^A0/Y:=
   qm (by linarith) hY_pos.le
  exact o.trans this}
exact hg.2 z}
 refine ⟨c,q,h5,h6,hf,hb,?_⟩
 have ho:(q:ℝ)^2<=(q:ℝ)*(Q:ℝ):=by
  rw[sq];exact q5 (by exact_mod_cast hf) h2.le
 exact hd.trans (gh (xe h2) ho)
lemma qax (α:ℝ) :4*q18 α<=‖(1:ℂ)-eC α‖:=by{
let m:ℤ:=round α;let t:ℝ:=α - (m:ℝ);have h0:|t|<=1/2:=abs_sub_round α;have h6:q18 α<=|t|:=q44 α m
have l:eC α=eC t:=by
 have h1:α=t+(m:ℝ):=by dsimp[t];ring
 rw[h1,qj1,qpy,wh]
rw[l]
have i:‖(1:ℂ)-eC t‖=2*|nx (v4*t)|:=by{
have h3:(1:ℂ)-eC t=-(wo (((v4*t:ℝ):ℂ)*Complex.I))*(2*Complex.I*(nx (v4*t):ℂ)):=by
 unfold eC;rw[Complex.ofReal_sin];have h2:2*(v4:ℂ)*Complex.I*(t:ℂ)=((v4*t:ℝ):ℂ)*Complex.I+((v4*t:ℝ):ℂ)*Complex.I:=(by push_cast;ring);rw[h2,kb];set z:ℂ:=((v4*t:ℝ):ℂ);rw[Complex.sin];have h4:wo (z*Complex.I)*wo (-(z*Complex.I))=1:=(by rw[<-kb,add_neg_cancel,o1]);have h7:Complex.I^2=-1:=Complex.I_sq
 have v:(2*Complex.I)*((wo (-z*Complex.I) - wo (z*Complex.I))*Complex.I/2)=-(wo (-(z*Complex.I))-wo (z*Complex.I)):=by
  rw[neg_mul];linear_combination (wo (-(z*Complex.I))-wo (z*Complex.I))*h7
 rw[v];linear_combination h4.symm
rw[h3,vn,af,pt,zf,vn,vn,t4,ok,wh,ve,vb]}
rw[i]
have o:|v4*t|<=v4/2:=by
 rw[gk,wi xj];exact (q5 h0 xj.le).trans_eq (by ring)
have h5:=Real.mul_abs_le_abs_sin o;rw[gk,wi xj] at h5
have ha:2*|t|<=|nx (v4*t)|:=by
 have : 2/v4*(v4*|t|)=2*|t|:=by field_simp [tg]
 linarith
linarith}
lemma qn1 (B:ℕ) (α:ℝ) :‖∑ k∈q9 (-(B:ℤ)) (B:ℤ),eC (α*(k:ℝ))‖<=2*(B:ℝ)+1/\(0< q18 α->‖∑ k∈q9 (-(B:ℤ)) (B:ℤ),eC (α*(k:ℝ))‖<=1/(2*q18 α)):=by{
constructor
. have z:((q9 (-(B:ℤ)) (B:ℤ)).card:ℝ)=2*(B:ℝ)+1:=by
   rw[q3l];push_cast;ring
  calc
   ‖∑ k∈q9 (-(B:ℤ)) (B:ℤ),eC (α*(k:ℝ))‖
      <= ∑ k∈q9 (-(B:ℤ)) (B:ℤ),‖eC (α*(k:ℝ))‖:=zh _ _
   _ = ((q9 (-(B:ℤ)) (B:ℤ)).card:ℝ):=by simp[qc4]
   _ = 2*(B:ℝ)+1:=z
. intro he
  have v:=qax α;have hd:(1:ℂ)-eC α≠0:=(by intro h0;rw[h0,gr] at v;linarith)
  have h3:((1:ℂ)-eC α)*(∑ k∈q9 (-(B:ℤ)) (B:ℤ),eC (α*(k:ℝ)))=eC (α*(-(B:ℤ):ℝ))-eC (α*((B+1:ℤ):ℝ)):=by{
have o:(∑ k∈q9 (-(B:ℤ)) (B:ℤ),eC (α*(k:ℝ)))=eC (α*(-(B:ℤ):ℝ))*∑ j∈qi (2*B+1),(eC α)^j:=by{
rw[qd];refine cu (fun k _=>(k+(B:ℤ)).toNat) ?_ ?_ ?_ ?_
. intro k hk;rw[qk] at hk;rw[vv];omega
. intro a ha b hb heq;rw[qk] at ha hb;omega
. intro j hj;rw[vv] at hj;refine ⟨(j:ℤ)-(B:ℤ),qk.mpr ⟨by omega,by omega⟩,by omega⟩
. intro k hk;rw[qk] at hk
  have l:∀ n:ℕ,(eC α)^n=eC (α*(n:ℝ)):=by{
intro n;induction n with
| zero=>simp[eC]
| succ n ih=>rw[pow_succ,ih,<-qj1];congr 1;push_cast;ring}
  rw[l,<-qj1];congr 1
  have h5:(((k+(B:ℤ)).toNat:ℕ):ℝ)=(k:ℝ)+(B:ℝ):=by{
have : ((k+(B:ℤ)).toNat:ℤ)=k+(B:ℤ):=kr (by omega)
exact_mod_cast this}
  rw[h5];push_cast;ring}
rw[o]
have h2:((1:ℂ)-eC α)*∑ j∈qi (2*B+1),(eC α)^j=1-(eC α)^(2*B+1):=by
 have h:=geom_sum_mul (eC α) (2*B+1);linear_combination -h
have l:(eC α)^(2*B+1)=eC (α*((2*B+1:ℕ):ℝ)):=by{
have h4:∀ n:ℕ,(eC α)^n=eC (α*(n:ℝ)):=by{
intro n;induction n with
| zero=>simp[eC]
| succ n ih=>rw[pow_succ,ih,<-qj1];congr 1;push_cast;ring}
exact h4 (2*B+1)}
calc
 ((1:ℂ)-eC α)*(eC (α*(-(B:ℤ):ℝ))*∑ j∈qi (2*B+1),(eC α)^j)
    = eC (α*(-(B:ℤ):ℝ))*(((1:ℂ)-eC α)*∑ j∈qi (2*B+1),(eC α)^j):=by ring
 _ = eC (α*(-(B:ℤ):ℝ))*(1-eC (α*((2*B+1:ℕ):ℝ))):=by rw[h2,l]
 _ = eC (α*(-(B:ℤ):ℝ))-eC (α*(-(B:ℤ):ℝ))*eC (α*((2*B+1:ℕ):ℝ)):=by ring
 _ = eC (α*(-(B:ℤ):ℝ))-eC (α*((B+1:ℤ):ℝ)):=by rw[<-qj1];congr 2;push_cast;ring}
  have i:‖(1:ℂ)-eC α‖*‖∑ k∈q9 (-(B:ℤ)) (B:ℤ),eC (α*(k:ℝ))‖<=2:=by
   rw[<-vn,h3];exact (nf _ _).trans (by rw[qc4,qc4];norm_num)
  have h1:(4*q18 α)*‖∑ k∈q9 (-(B:ℤ)) (B:ℤ),eC (α*(k:ℝ))‖<=2:=(q7 v (v7 _)).trans i;rw[wd (by positivity:(0:ℝ)<2*q18 α)]
  linarith}
lemma qg1 {H q:ℕ} {M ξ:ℝ} {c:ℤ}
  (hq:1<=q) (hM:0<=M) (b0:qy c.natAbs q)
  (bb:|ξ - (c:ℝ)/(q:ℝ)|<=1/((q:ℝ)^2)) :
  (∑ u∈q9 (-(H:ℤ)) (H:ℤ),min M (if 0< q18 ((u:ℝ)*ξ) then 1/(2*q18 ((u:ℝ)*ξ)) else M))<=48*(((H:ℝ)/(q:ℝ)+1)*(M+(q:ℝ)*(1+q3 (q:ℝ)))):=by
 have l:(0:ℝ)<(q:ℝ):=wc.mpr hq;let term:ℤ->ℝ:=fun u=>min M (if 0< q18 ((u:ℝ)*ξ) then 1/(2*q18 ((u:ℝ)*ξ)) else M);have ht:∀ u,0<=term u:=fun u=>tx hM (by split_ifs <;> positivity)
 have h4:∀ u,term u<=M:=fun u=>la _ _;let m:ℕ:=max 1 (q/2);have ug:1<=m:=vk 1 (q/2);have hb:m<=q:=ty hq (fp q 2)
 have k2:∀ u0:ℤ,(∑ r∈qi m,term (u0+(r:ℤ)))<=6*M+2*(q:ℝ)*(1+q3 (q:ℝ)):=by{
intro u0
by_cases c3:q<=5
. have ct:(m:ℝ)<=6:=by exact_mod_cast (show m<=6 by omega)
  calc
   (∑ r∈qi m,term (u0+(r:ℤ)))
     <= ∑ _r∈qi m,M:=qc fun r _=>h4 _
   _ = (m:ℝ)*M:=by simp
   _ <=6*M+2*(q:ℝ)*(1+q3 (q:ℝ)):=by{
have h06:0<=q3 (q:ℝ):=w7 (by exact_mod_cast hq)
nlinarith}
. have hq6:6<=q:=by omega
  have vu:m=q/2:=kl (by omega)
  let x0:ℝ:=Int.fract ((u0:ℝ)*ξ);let n0:ℤ:=(⌊(q:ℝ)*x0⌋₊:ℤ);let i:ℕ->ℕ:=fun r=>((n0+(r:ℤ)*c) % (q:ℤ)).toNat
  have o:∀ r,i r< q:=by{
intro r;have h1:0<=(n0+(r:ℤ)*c) % (q:ℤ):=ec _ (by exact_mod_cast l.ne')
have h2:(n0+(r:ℤ)*c) % (q:ℤ)<(q:ℤ):=Int.emod_lt_of_pos _ (by exact_mod_cast hq)
dsimp[i];omega}
  have h3:ko i (qi m):=by{
intro r1 w1 r2 w2 heq;have ja:r1< m:=vv.mp (zx.mp w1);have jb:r2< m:=vv.mp (zx.mp w2)
have hw:(n0+(r1:ℤ)*c) % (q:ℤ)=(n0+(r2:ℤ)*c) % (q:ℤ):=by
 have h1:0<=(n0+(r1:ℤ)*c) % (q:ℤ):=ec _ (by exact_mod_cast l.ne')
 have h2:0<=(n0+(r2:ℤ)*c) % (q:ℤ):=ec _ (by exact_mod_cast l.ne')
 dsimp[i] at heq;omega
have bi:(q:ℤ) ∣ ((r1:ℤ)-(r2:ℤ))*c:=by
 have h0:((n0+(r1:ℤ)*c)-(n0+(r2:ℤ)*c)) % (q:ℤ)=0:=(by rw[Int.sub_emod,hw,ks,Int.zero_emod]);have h1:(q:ℤ) ∣ (n0+(r1:ℤ)*c)-(n0+(r2:ℤ)*c):=Int.dvd_of_emod_eq_zero h0;simpa[o0] using h1
have va:IsCoprime (q:ℤ) c:=km.mpr (by simpa using b0.symm)
have u3:(q:ℤ) ∣ (r1:ℤ)-(r2:ℤ):=va.dvd_of_dvd_mul_right bi;obtain ⟨k,hk⟩:=u3
have d2:k=0:=by{
by_contra hne
have h1:(q:ℤ)<=|(r1:ℤ)-(r2:ℤ)|:=by
 rw[hk,gk,vz (qf q)];have : (1:ℤ)<=|k|:=om hne;nlinarith
have h2:|(r1:ℤ)-(r2:ℤ)| < (q:ℤ):=by
 have : r1< q:=y6 ja hb;have : r2< q:=y6 jb hb;rw[abs_lt];omega
linarith}
rw[d2,zk] at hk;omega}
  have hj:∀ r∈qi m,
    let d:=min (i r) (q-i r)
    3<=d->((d:ℝ)/(2*(q:ℝ)))<=q18 (((u0+(r:ℤ):ℤ):ℝ)*ξ):=by
   intro r hr d hd3;have hrm:r< q/2:=(by rw[<-vu];exact vv.mp hr);let δ:ℝ:=ξ - (c:ℝ)/(q:ℝ);let η:ℝ:=(q:ℝ)*x0-(n0:ℝ)
   have h08:0<=η:=by
    dsimp only[η,n0];rw[zd];linarith [zu (qs l.le (x9 ((u0:ℝ)*ξ)))]
   have h09:η<1:=by
    dsimp only[η,n0];rw[zd];linarith [gb ((q:ℝ)*x0)]
   have v1:|(q:ℝ)*(r:ℝ)*δ|<=1/2:=by{
have wt:(r:ℝ)<=(q:ℝ)/2:=by
 have : 2*r<=q:=(by omega);have : (2:ℝ)*(r:ℝ)<=(q:ℝ):=(by exact_mod_cast this);linarith
rw[gk,gk,wi l,vz (qf r)]
calc
 (q:ℝ)*(r:ℝ)*|δ|<=(q:ℝ)*((q:ℝ)/2)*(1/(q:ℝ)^2):=
   ql (q5 wt l.le) bb (z9 _) (by positivity)
 _ = 1/2:=by field_simp [l.ne']}
   have h03:|(η+(q:ℝ)*(r:ℝ)*δ)/(q:ℝ)|<=3/(2*(q:ℝ)):=by{
rw[fu,wi l,show 3/(2*(q:ℝ))=(3/2:ℝ)/(q:ℝ) by ring]
refine qm ?_ l.le;have h1:=(d5.mp v1).1;have h2:=(d5.mp v1).2;exact d5.mpr ⟨by linarith,by linarith⟩}
   let v:ℤ:=⌊(u0:ℝ)*ξ⌋+(n0+(r:ℤ)*c)/(q:ℤ)
   have k0:(((u0+(r:ℤ):ℤ):ℝ)*ξ)=(v:ℝ)+(i r:ℝ)/(q:ℝ)+(η+(q:ℝ)*(r:ℝ)*δ)/(q:ℝ):=by{
have ha:(n0:ℝ)+(r:ℝ)*(c:ℝ)=(((n0+(r:ℤ)*c)/(q:ℤ):ℤ):ℝ)*(q:ℝ)+(i r:ℝ):=by{
have hy:0<=(n0+(r:ℤ)*c) % (q:ℤ):=ec _ (by exact_mod_cast l.ne')
have hz:n0+(r:ℤ)*c=(q:ℤ)*((n0+(r:ℤ)*c)/(q:ℤ))+((i r:ℕ):ℤ):=by
  dsimp only[i];rw[kr hy,Int.mul_ediv_add_emod]
have w0:((n0+(r:ℤ)*c:ℤ):ℝ)=(((q:ℤ)*((n0+(r:ℤ)*c)/(q:ℤ))+((i r:ℕ):ℤ):ℤ):ℝ):=(by exact_mod_cast hz);simp only[je,rc] at w0
rw[show ((q:ℤ):ℝ)=(q:ℝ) from zd q,
  show ((r:ℤ):ℝ)=(r:ℝ) from zd r,
  show (((i r:ℕ):ℤ):ℝ)=(i r:ℝ) from zd (i r)] at w0
linear_combination w0}
have up:(u0:ℝ)*ξ=(⌊(u0:ℝ)*ξ⌋:ℝ)+x0:=(by dsimp only[x0];rw[Int.fract];ring);dsimp only[v,δ,η];rw[je,je,zd];field_simp [l.ne'];linear_combination (q:ℝ)*up+ha}
   have hg:∀ z:ℤ,(d:ℝ)/(2*(q:ℝ))<=|(((u0+(r:ℤ):ℤ):ℝ)*ξ)-(z:ℝ)|:=by{
intro z
have e2:(d:ℝ)/(q:ℝ)<=|(i r:ℝ)/(q:ℝ)-((z-v:ℤ):ℝ)|:=by{
have ji:i r< q:=o r;have u1:(d:ℝ)<=(i r:ℝ):=(by exact_mod_cast la (i r) (q-i r))
have u2:(d:ℝ)<=(q:ℝ)-(i r:ℝ):=by
  have : d<=q-i r:=fx _ _;have : (d:ℝ)<=((q-i r:ℕ):ℝ):=(by exact_mod_cast this);rwa[di ji.le] at this
by_cases f6:z-v<=0
. have g2:((z-v:ℤ):ℝ)<=0:=by exact_mod_cast f6
  have dt:0<=(i r:ℝ)/(q:ℝ)-((z-v:ℤ):ℝ):=by
   have : 0<=(i r:ℝ)/(q:ℝ):=(by positivity);linarith
  rw[vz dt];exact (qm u1 l.le).trans (by linarith)
. have g1:1<=z-v:=by omega
  have g2:(1:ℝ)<=((z-v:ℤ):ℝ):=(by exact_mod_cast g1);have h05:(i r:ℝ)/(q:ℝ)<=1:=(gm l).mpr (by exact_mod_cast ji.le)
  rw[abs_of_nonpos (by linarith)]
  have wv:((q:ℝ)-(i r:ℝ))/(q:ℝ)=1-(i r:ℝ)/(q:ℝ):=(by field_simp [l.ne']);exact (qm u2 l.le).trans (by rw[wv];linarith)}
have h07:|(i r:ℝ)/(q:ℝ)-((z-v:ℤ):ℝ)| - |(η+(q:ℝ)*(r:ℝ)*δ)/(q:ℝ)|<=
   |(((u0+(r:ℤ):ℤ):ℝ)*ξ)-(z:ℝ)|:=by
 have heq:(i r:ℝ)/(q:ℝ)-((z-v:ℤ):ℝ)=((((u0+(r:ℤ):ℤ):ℝ)*ξ)-(z:ℝ))-(η+(q:ℝ)*(r:ℝ)*δ)/(q:ℝ):=(by rw[k0];push_cast;ring);have h1:=abs_sub ((((u0+(r:ℤ):ℤ):ℝ)*ξ)-(z:ℝ)) ((η+(q:ℝ)*(r:ℝ)*δ)/(q:ℝ));rw[<-heq] at h1;linarith
have h02:(3:ℝ)<=(d:ℝ):=by exact_mod_cast hd3
have h04:(d:ℝ)/(2*(q:ℝ))<=(d:ℝ)/(q:ℝ)-3/(2*(q:ℝ)):=by
 have heq:(d:ℝ)/(q:ℝ)-3/(2*(q:ℝ))=(2*(d:ℝ)-3)/(2*(q:ℝ)):=by
   rw[sub_div,mul_div_mul_left _ _ (by norm_num:(2:ℝ)≠0)]
 rw[heq];exact qm (by linarith) (by positivity)
linarith}
   exact hg (round (((u0+(r:ℤ):ℤ):ℝ)*ξ))
  let Small:=(qi m).filter (fun r=>min (i r) (q-i r)<=2);let Large:=(qi m).filter (fun r=>¬ (min (i r) (q-i r)<=2))
  have h7:Small.card<=5:=by{
have js:Small.image i⊆({0,1,2,q-2,q-1}:Finset ℕ):=by
 intro s hs;obtain ⟨r,hr,rfl⟩:=vl.mp hs;have h1:=(q4.mp hr).2;have dq:=o r;simp only[wz,zl];omega
have vs:ko i Small:=h3.mono (by exact_mod_cast zp _ _)
calc
 Small.card=(Small.image i).card:=(rj vs).symm
 _ <=({0,1,2,q-2,q-1}:Finset ℕ).card:=wk js
 _ <=5:=by
  exact (pd _ _).trans (c8 ((pd _ _).trans (c8 ((pd _ _).trans (c8
      ((pd _ _).trans (by simp)) 1)) 1)) 1)}
  have h9:(∑ r∈Small,term (u0+(r:ℤ)))<=6*M:=by{
calc
 _ <=∑ _r∈Small,M:=qc fun _ _=>h4 _
 _ = (Small.card:ℝ)*M:=by simp
 _ <=6*M:=q7 (by exact_mod_cast (h7.trans (by omega))) hM}
  have h8:(∑ r∈Large,term (u0+(r:ℤ)))<=2*(q:ℝ)*(1+q3 (q:ℝ)):=by{
have e1:∀ r∈Large,term (u0+(r:ℤ))<=(q:ℝ)/((min (i r) (q-i r):ℕ):ℝ):=by{
intro r hr;have hf:=q4.mp hr;have hd3:3<=min (i r) (q-i r):=(by omega);have uv:=hj r hf.1 hd3;have cs:(0:ℝ)<((min (i r) (q-i r):ℕ):ℝ):=by exact_mod_cast (by omega:0< min (i r) (q-i r))
have jt:0< q18 (((u0+(r:ℤ):ℤ):ℝ)*ξ):=y6 (by positivity) uv
refine (fx _ _).trans ?_;rw[v8 jt]
have h2:((min (i r) (q-i r):ℕ):ℝ)/(q:ℝ)<=2*q18 (((u0+(r:ℤ):ℤ):ℝ)*ξ):=by
 have:=q5 uv (by norm_num:(0:ℝ)<=2)
 field_simp [l.ne'] at this ⊢;linarith
calc
 1/(2*q18 (((u0+(r:ℤ):ℤ):ℝ)*ξ))
    <= 1/(((min (i r) (q-i r):ℕ):ℝ)/(q:ℝ)):=
     gh (by positivity) h2
 _ = (q:ℝ)/((min (i r) (q-i r):ℕ):ℝ):=one_div_div _ _}
have uf:(∑ r∈Large,(q:ℝ)/((min (i r) (q-i r):ℕ):ℝ))<=2*(q:ℝ)*∑ d∈q9 1 q,(1/(d:ℝ)):=by{
have vw:∀ r∈Large,min (i r) (q-i r)∈q9 1 q:=by
 intro r hr;have hd3:3<=min (i r) (q-i r):=(by have:=(q4.mp hr).2;omega);have d3:min (i r) (q-i r)<=q:=(la _ _).trans (o r).le;exact qk.mpr ⟨by omega,d3⟩
rw[<-mj vw];rw[qd];refine qc fun d hd=>?_
have kd:(Large.filter (fun r=>min (i r) (q-i r)=d)).card<=2:=by{
have js:(Large.filter (fun r=>min (i r) (q-i r)=d)).image i⊆{d,q-d}:=by
  intro s hs;obtain ⟨r,hr,rfl⟩:=vl.mp hs;have h1:=(q4.mp hr).2;have dq:=o r;simp only[wz,zl];omega
have vi:ko i (Large.filter (fun r=>min (i r) (q-i r)=d)):=
  h3.mono (by exact_mod_cast (zp _ _).trans (zp _ _))
calc
  (Large.filter (fun r=>min (i r) (q-i r)=d)).card
    = ((Large.filter (fun r=>min (i r) (q-i r)=d)).image i).card:=(rj vi).symm
  _ <=({d,q-d}:Finset ℕ).card:=wk js
  _ <=2:=(pd _ _).trans (by simp)}
calc
 (∑ r∈Large.filter (fun r=>min (i r) (q-i r)=d),(q:ℝ)/((min (i r) (q-i r):ℕ):ℝ))
    = ((Large.filter (fun r=>min (i r) (q-i r)=d)).card:ℝ)*((q:ℝ)/(d:ℝ)):=by{
have ab:∀ r∈Large.filter (fun r=>min (i r) (q-i r)=d),(q:ℝ)/((min (i r) (q-i r):ℕ):ℝ)=(q:ℝ)/(d:ℝ):=(by intro r hr;rw[(q4.mp hr).2]);rw[q6 rfl ab,qz,w4]}
 _ <=2*((q:ℝ)/(d:ℝ)):=q7 (by exact_mod_cast kd) (by positivity)
 _ = 2*(q:ℝ)*(1/(d:ℝ)):=by ring}
have vc:=GoldbachTypeI.q63 hq;exact (qc e1).trans (uf.trans (q5 vc (by positivity)))}
  rw[<-bw (qi m) (fun r=>min (i r) (q-i r)<=2)];exact zb h9 h8}
 let K:ℕ:=(2*H)/m+1
 have b4:q9 (-(H:ℤ)) (H:ℤ) ⊆
    (qi K).biUnion (fun j=>(qi m).image (fun r=>-(H:ℤ)+((j*m+r:ℕ):ℤ))):=by
  intro u hu;rw[qk] at hu;let h5:ℕ:=(u+(H:ℤ)).toNat;have hv:h5<=2*H:=by dsimp[h5];omega
  have vt:h5/m< K:=by dsimp[K];exact Nat.lt_succ_of_le (du hv)
  refine w6.mpr ⟨h5/m,vv.mpr vt,vl.mpr ⟨h5 % m,vv.mpr (Nat.mod_lt h5 ug),?_⟩⟩;have d1:h5/m*m+h5 % m=h5:=by rw[wy];exact dp h5 m
  rw[d1];dsimp[h5];omega
 have he:pv (qi K:Set ℕ)
    (fun j=>(qi m).image (fun r=>-(H:ℤ)+((j*m+r:ℕ):ℤ))):=by
  intro j1 _ j2 _ hne;dsimp[Function.onFun];rw[wr];intro x f4 f5;obtain ⟨r1,w1,rfl⟩:=vl.mp f4;obtain ⟨r2,w2,heq⟩:=vl.mp f5;have ja:=vv.mp w1;have jb:=vv.mp w2;have c2:j1*m+r1=j2*m+r2:=by omega
  have ha:(j1*m+r1)/m=(j2*m+r2)/m:=qt (·/m) c2;rw[wy j1 m,wy j2 m,pa ug,pa ug,no ja,no jb,dk,dk] at ha;exact hne ha
 have hp:(∑ u∈q9 (-(H:ℤ)) (H:ℤ),term u)<=(K:ℝ)*(6*M+2*(q:ℝ)*(1+q3 (q:ℝ))):=by{
calc
  (∑ u∈q9 (-(H:ℤ)) (H:ℤ),term u)
    <= ∑ u∈(qi K).biUnion (fun j=>(qi m).image (fun r=>-(H:ℤ)+((j*m+r:ℕ):ℤ))),term u:=wu b4 fun _ _ _=>ht _
  _ = ∑ j∈qi K,∑ u∈(qi m).image (fun r=>-(H:ℤ)+((j*m+r:ℕ):ℤ)),term u:=k3 he
  _ = ∑ j∈qi K,∑ r∈qi m,term ((-(H:ℤ)+((j*m:ℕ):ℤ))+(r:ℤ)):=by{
refine q6 rfl fun j _=>?_;rw[ba (fun r1 _ r2 _ h=>by omega)]
refine q6 rfl fun r _=>by congr 1;push_cast;ring}
  _ <=∑ _j∈qi K,(6*M+2*(q:ℝ)*(1+q3 (q:ℝ))):=qc fun j _=>k2 _
  _ = (K:ℝ)*(6*M+2*(q:ℝ)*(1+q3 (q:ℝ))):=by rw[qz,ky,w4]}
 have v3:(K:ℝ)<=8*((H:ℝ)/(q:ℝ)+1):=by{
have ho:(q:ℝ)<=3*(m:ℝ):=by{
have : q<=3*m:=by
 dsimp[m]
 by_cases h2:2<=q
 . have:=vf 1 (q/2);omega
 . have:=vk 1 (q/2);omega
exact_mod_cast this}
have hl:(0:ℝ)<(m:ℝ):=wc.mpr ug
have ha:(((2*H)/m:ℕ):ℝ)<=2*(H:ℝ)/(m:ℝ):=by
  rw[wd hl];exact_mod_cast fq (2*H) m
have cv:2*(H:ℝ)/(m:ℝ)<=6*((H:ℝ)/(q:ℝ)):=by{
rw[vy hl]
calc
 2*(H:ℝ)=2*((H:ℝ)/(q:ℝ))*(q:ℝ):=by field_simp [l.ne']
 _ <=2*((H:ℝ)/(q:ℝ))*(3*(m:ℝ)):=
     q5 ho (by positivity)
 _ = 6*((H:ℝ)/(q:ℝ))*(m:ℝ):=by ring}
dsimp[K];push_cast;linarith}
 have c1:0<=q3 (q:ℝ):=w7 (by exact_mod_cast hq)
 have hi:6*M+2*(q:ℝ)*(1+q3 (q:ℝ))<=
    6*(M+(q:ℝ)*(1+q3 (q:ℝ))):=by nlinarith
 calc
  (∑ u∈q9 (-(H:ℤ)) (H:ℤ),term u)
     <= (K:ℝ)*(6*M+2*(q:ℝ)*(1+q3 (q:ℝ))):=hp
  _ <=(8*((H:ℝ)/(q:ℝ)+1))*(6*(M+(q:ℝ)*(1+q3 (q:ℝ)))):=
      ql v3 hi (by positivity) (by positivity)
  _ = 48*(((H:ℝ)/(q:ℝ)+1)*(M+(q:ℝ)*(1+q3 (q:ℝ)))):=by ring
lemma qhz {A' B' q:ℕ} {ξ:ℝ} {c:ℤ}
  (hq:1<=q) (hi:qy c.natAbs q)
  (hl:|ξ - (c:ℝ)/(q:ℝ)|<=1/((q:ℝ)^2)) :
  let IA:={ h:ℤ // h∈q9 (-(A':ℤ)) (A':ℤ) };let IB:={ k:ℤ // k∈q9 (-(B':ℤ)) (B':ℤ) };let M:(IA × IB)->(IA × IB)->ℂ:=fun k l=>eC (ξ*(q21 (k.1.1,k.2.1) (l.1.1,l.2.1):ℝ))
  q0x (fun _=>(1:ℝ)) M
   (48*((2*(A':ℝ)/(q:ℝ)+1)*((2*(B':ℝ)+1)+(q:ℝ)*(1+q3 (q:ℝ))))):=by
 intro IA IB M;set R_gram:ℝ:=48*((2*(A':ℝ)/(q:ℝ)+1)*((2*(B':ℝ)+1)+(q:ℝ)*(1+q3 (q:ℝ))));have ho:0<=q3 (q:ℝ):=w7 (by exact_mod_cast hq)
 have i:0<=R_gram:=by dsimp[R_gram];positivity
 let G:IA->IA->ℂ:=fun h1 h2=>∑ k:IB,eC (ξ*(((h1.1-h2.1:ℤ):ℝ)*(k.1:ℝ)))
 have h3:∀ h1:IA,q3j (fun _=>(1:ℝ)) G h1<=R_gram:=by{
intro h1;unfold q3j;simp only[wh]
have hz:∀ h2:IA,‖G h1 h2‖<=min (2*(B':ℝ)+1)
   (if 0< q18 (((h1.1-h2.1:ℤ):ℝ)*ξ) then 1/(2*q18 (((h1.1-h2.1:ℤ):ℝ)*ξ)) else 2*(B':ℝ)+1):=by
 intro h2
 have he:G h1 h2=∑ k∈q9 (-(B':ℤ)) (B':ℤ),eC ((((h1.1-h2.1:ℤ):ℝ)*ξ)*(k:ℝ)):=by
  unfold G;rw[Finset.univ_eq_attach];rw[<-Finset.sum_attach (q9 (-(B':ℤ)) (B':ℤ)) (fun k=>eC ((((h1.1-h2.1:ℤ):ℝ)*ξ)*(k:ℝ)))];refine q6 rfl fun k _=>by congr 1;ring
 rw[he];have hg:=qn1 B' (((h1.1-h2.1:ℤ):ℝ)*ξ);refine tx hg.1 ?_
 split_ifs with hpos
 . exact hg.2 hpos
 . exact hg.1
have hn:Function.Injective (fun h2:IA=>h1.1-h2.1):=by
 intro x y heq;dsimp only at heq;exact y3 (by omega)
have hd:∀ h2:IA,h1.1-h2.1∈q9 (-((2*A':ℕ):ℤ)) ((2*A':ℕ):ℤ):=by
 intro h2;have j2:=qk.mp h1.2;have ja:=qk.mp h2.2;exact qk.mpr ⟨by push_cast;omega,by push_cast;omega⟩
calc
 (∑ h2:IA,‖G h1 h2‖)
   <= ∑ h2:IA,min (2*(B':ℝ)+1)
     (if 0< q18 (((h1.1-h2.1:ℤ):ℝ)*ξ) then 1/(2*q18 (((h1.1-h2.1:ℤ):ℝ)*ξ)) else 2*(B':ℝ)+1):=
    qc fun h2 _=>hz h2
 _ <=∑ u∈q9 (-((2*A':ℕ):ℤ)) ((2*A':ℕ):ℤ),min (2*(B':ℝ)+1)
     (if 0< q18 ((u:ℝ)*ξ) then 1/(2*q18 ((u:ℝ)*ξ)) else 2*(B':ℝ)+1):=by
    rw[<-ba (f:=fun u:ℤ=>min (2*(B':ℝ)+1) (if 0< q18 ((u:ℝ)*ξ) then 1/(2*q18 ((u:ℝ)*ξ)) else 2*(B':ℝ)+1)) (g:=fun h2:IA=>h1.1-h2.1) (fun x _ y _ h=>hn h)];refine wu (fun u hu=>?_) (fun u _ _=>tx (by positivity) (by split_ifs <;> positivity))
    obtain ⟨h2,_,rfl⟩:=vl.mp hu;exact hd h2
 _ <=R_gram:=by{
have h6:=qg1 (H:=2*A') (q:=q) (M:=2*(B':ℝ)+1)
 (ξ:=ξ) (c:=c) hq (by positivity) hi hl
simpa[R_gram,zj,l4] using h6}}
 have h8:∀ h2:IA,q98 (fun _=>(1:ℝ)) G h2<=R_gram:=by{
intro h2
have h9:∀ h1:IA,‖G h1 h2‖=‖G h2 h1‖:=by
 intro h1
 have hb:G h1 h2=conj (G h2 h1):=by
  unfold G;rw[map_sum];refine q6 rfl fun k _=>?_;rw[<-qpz];congr 1;push_cast;ring
 rw[hb,kc]
unfold q98;simp_rw[h9];exact h3 h2}
 have hf:q0x (fun _=>(1:ℝ)) G R_gram:=by simpa[ad i] using q4d (fun _ : IA=>(wm:(0:ℝ)<=1)) G i i h3 h8
 have v:∀ g:IA->ℂ,(∑ k:IB,‖∑ h:IA,eC (-(ξ*((h.1:ℝ)*(k.1:ℝ))))*g h‖^2)<=R_gram*∑ h:IA,‖g h‖^2:=by{
intro g
have h0:((∑ k:IB,‖∑ h:IA,eC (-(ξ*((h.1:ℝ)*(k.1:ℝ))))*g h‖^2:ℝ):ℂ)=q2c (fun _=>(1:ℝ)) g (q0k (fun _=>(1:ℝ)) G g):=by{
unfold q2c q0k G;rw[ml]
have h1:∀ k:IB,((‖∑ h:IA,eC (-(ξ*((h.1:ℝ)*(k.1:ℝ))))*g h‖^2:ℝ):ℂ)=∑ h1:IA,∑ h2:IA,conj (g h1)*g h2*eC (ξ*(((h1.1-h2.1:ℤ):ℝ)*(k.1:ℝ))):=by
 intro k;rw[<-kt,<-Complex.mul_conj,map_sum,vj];simp_rw[qd];rw[qo];refine q6 rfl fun h1 _=>q6 rfl fun h2 _=>?_;rw[dd,<-qpz,neg_neg]
 have h4:ξ*((h1.1:ℝ)*(k.1:ℝ))+-(ξ*((h2.1:ℝ)*(k.1:ℝ)))=
   ξ*(((h1.1-h2.1:ℤ):ℝ)*(k.1:ℝ)):=by push_cast;ring
 have ht:eC (-(ξ*((h2.1:ℝ)*(k.1:ℝ))))*g h2*(eC (ξ*((h1.1:ℝ)*(k.1:ℝ)))*conj (g h1))=conj (g h1)*g h2*(eC (ξ*((h1.1:ℝ)*(k.1:ℝ)))*eC (-(ξ*((h2.1:ℝ)*(k.1:ℝ))))):=(by ring);rw[ht,<-qj1,h4]
simp_rw[h1];rw[qo];refine q6 rfl fun h1 _=>?_;rw[qo];simp only[gl,zf,wh];rw[qd];refine q6 rfl fun h2 _=>?_;rw[vj,qd];refine q6 rfl fun k _=>by ring}
have o:(∑ k:IB,‖∑ h:IA,eC (-(ξ*((h.1:ℝ)*(k.1:ℝ))))*g h‖^2)=‖q2c (fun _=>(1:ℝ)) g (q0k (fun _=>(1:ℝ)) G g)‖:=by rw[<-h0,ve,vb,vz (qw fun _ _=>z4 _)]
rw[o]
calc
 ‖q2c (fun _=>(1:ℝ)) g (q0k (fun _=>(1:ℝ)) G g)‖
   <= q26 (fun _=>(1:ℝ)) g*q26 (fun _=>(1:ℝ)) (q0k (fun _=>(1:ℝ)) G g):=q7z (fun _=>wm) _ _
 _ <=q26 (fun _=>(1:ℝ)) g*(R_gram*q26 (fun _=>(1:ℝ)) g):=q5 (q87 (fun _=>wm) hf g) (q2q _ _)
 _ = R_gram*∑ h:IA,‖g h‖^2:=by
    have:=qat (fun _ : IA=>(wm:(0:ℝ)<=1)) g;unfold q1k at this;simp only[zf] at this;nlinarith [this]}
 have h5:∀ f:IB->ℂ,(∑ h:IA,‖∑ k:IB,eC (ξ*((h.1:ℝ)*(k.1:ℝ)))*f k‖^2)<=R_gram*∑ k:IB,‖f k‖^2:=by{
intro f;set g:IA->ℂ:=fun h=>∑ k:IB,eC (ξ*((h.1:ℝ)*(k.1:ℝ)))*f k
have h0:((∑ h:IA,‖g h‖^2:ℝ):ℂ)=∑ k:IB,conj (∑ h:IA,eC (-(ξ*((h.1:ℝ)*(k.1:ℝ))))*g h)*f k:=by{
have h1:((∑ h:IA,‖g h‖^2:ℝ):ℂ)=∑ h:IA,conj (g h)*g h:=by
 push_cast;refine q6 rfl fun h _=>?_;rw[wy,Complex.mul_conj,kt,dr]
rw[h1]
have h2:(∑ h:IA,conj (g h)*g h)=∑ h:IA,∑ k:IB,conj (g h)*eC (ξ*((h.1:ℝ)*(k.1:ℝ)))*f k:=by
 refine q6 rfl fun h _=>?_
 conv_lhs=>rhs;dsimp only[g]
 rw[qd];refine q6 rfl fun k _=>by ring
rw[h2,qo];refine q6 rfl fun k _=>?_;rw[map_sum,vj];refine q6 rfl fun h _=>?_;rw[dd,<-qpz,neg_neg];ring}
have hr:(∑ h:IA,‖g h‖^2)<=vq (∑ k:IB,‖∑ h:IA,eC (-(ξ*((h.1:ℝ)*(k.1:ℝ))))*g h‖^2)*vq (∑ k:IB,‖f k‖^2):=by{
have o:(∑ h:IA,‖g h‖^2)=‖∑ k:IB,conj (∑ h:IA,eC (-(ξ*((h.1:ℝ)*(k.1:ℝ))))*g h)*f k‖:=(by rw[<-h0,ve,vb,vz (qw fun _ _=>z4 _)]);rw[o]
have h7:=zh (qa:Finset IB)
 (fun k=>conj (∑ h:IA,eC (-(ξ*((h.1:ℝ)*(k.1:ℝ))))*g h)*f k)
have hj:=d9 (qa:Finset IB)
 (fun k=>‖∑ h:IA,eC (-(ξ*((h.1:ℝ)*(k.1:ℝ))))*g h‖) (fun k=>‖f k‖)
have hy:0<=∑ k:IB,‖∑ h:IA,eC (-(ξ*((h.1:ℝ)*(k.1:ℝ))))*g h‖*‖f k‖:=qw fun _ _=>qs (v7 _) (v7 _)
have h1:(∑ k:IB,‖conj (∑ h:IA,eC (-(ξ*((h.1:ℝ)*(k.1:ℝ))))*g h)*f k‖)=∑ k:IB,‖∑ h:IA,eC (-(ξ*((h.1:ℝ)*(k.1:ℝ))))*g h‖*‖f k‖:=by
 refine q6 rfl fun k _=>by rw[vn,kc]
rw[h1] at h7;refine h7.trans ?_;rw[<-u5 hy];exact (kf hj).trans_eq (sg (qw fun _ _=>z4 _) _)}
have hp:=qp (qw fun _ _=>z4 _) hr 2;rw[b6,l6 (qw fun _ _=>z4 _),l6 (qw fun _ _=>z4 _)] at hp;have j0:=hp.trans (q7 (v g) (qw fun _ _=>z4 _))
by_cases hm:(∑ h:IA,‖g h‖^2)=0
. rw[hm];exact qs i (qw fun _ _=>z4 _)
. have hw:0< ∑ h:IA,‖g h‖^2:=ki (qw fun _ _=>z4 _) (Ne.symm hm);nlinarith}
 refine ⟨i,fun f=>?_⟩;let z:IA->IA->ℂ:=fun k1 l1=>∑ l2:IB,eC (ξ*((k1.1:ℝ)*(l2.1:ℝ)))*f (l1,l2)
 have ha:∀ k1:IA,∀ k2:IB,q0k (fun _=>(1:ℝ)) M f (k1,k2)=∑ l1:IA,eC (-(ξ*((l1.1:ℝ)*(k2.1:ℝ))))*z k1 l1:=by{
intro k1 k2;unfold q0k M z q21;simp only[gl,wh,yq];refine q6 rfl fun l1 _=>?_;rw[qd];refine q6 rfl fun l2 _=>?_
have h4:ξ*((k1.1*l2.1-k2.1*l1.1:ℤ):ℝ)=
  -(ξ*((l1.1:ℝ)*(k2.1:ℝ)))+ξ*((k1.1:ℝ)*(l2.1:ℝ)):=by push_cast;ring
rw[h4,qj1];ring}
 unfold q1k;simp only[zf,yq]
 calc
  ∑ k1:IA,∑ k2:IB,‖q0k (fun _=>(1:ℝ)) M f (k1,k2)‖^2
    = ∑ k1:IA,∑ k2:IB,‖∑ l1:IA,eC (-(ξ*((l1.1:ℝ)*(k2.1:ℝ))))*z k1 l1‖^2:=by{
refine q6 rfl fun k1 _=>q6 rfl fun k2 _=>by rw[ha k1 k2]}
  _ <=∑ k1:IA,R_gram*∑ l1:IA,‖z k1 l1‖^2:=qc fun k1 _=>v (z k1)
  _ = R_gram*∑ l1:IA,∑ k1:IA,‖z k1 l1‖^2:=by rw[<-qd,qo]
  _ <=R_gram*∑ l1:IA,R_gram*∑ l2:IB,‖f (l1,l2)‖^2:=q5 (qc fun l1 _=>h5 (fun l2=>f (l1,l2))) i
  _ = R_gram^2*∑ l1:IA,∑ l2:IB,‖f (l1,l2)‖^2:=by rw[<-qd];ring
private lemma q9c {o:Type*} [DecidableEq o]
  (s:Finset o) (f:o->ℝ->ℂ) (z:∀ i∈s,wl (f i) volume) :
  wl (fun v=>∑ i∈s,f i v) volume:=by
 induction s using z5 with
 | empty=>simp
 | @insert a U ha ih=>
  have h1:=z a (vo a U);have h2:=ih fun i hi=>z i (qv hi)
  have l:(fun v=>∑ i∈insert a U,f i v)=f a+fun v=>∑ i∈U,f i v:=by
   funext v;exact yv ha
  rw[l];exact h1.add h2
private lemma qd9 {o:Type*} [DecidableEq o]
  (s:Finset o) (f:o->ℝ->ℂ) (l:∀ i∈s,wl (f i) volume) :
  (∫ v:ℝ,∑ i∈s,f i v)=∑ i∈s,∫ v:ℝ,f i v:=by
 induction s using z5 with
 | empty=>simp
 | @insert a U ha ih=>
  have z:=l a (vo a U);have h2:wl (fun v=>∑ i∈U,f i v) volume:=q9c U f fun i hi=>l i (qv hi);simp_rw[yv ha];rw[f8 z h2,ih fun i hi=>l i (qv hi)]
private lemma qeb {i:Type*} [Fintype i] [DecidableEq i]
   {Y T Bmain Btail Mtriv:ℝ} (hY_pos:0< Y) (ho:0<=T)
   (o:0<=Bmain) (z:0<=Mtriv)
   (jb:(96/(1+T))*Mtriv=Y*Btail)
   (K:i->i->ℂ) (Mv:ℝ->i->i->ℂ) (f:i->ℂ)
   (h4:Measurable q37)
   (ha:∀ p q:i,Measurable (fun v:ℝ=>Mv v p q))
   (hd:∀ v:ℝ,∀ p q:i,‖Mv v p q‖=1)
   (l:∀ p:i,q0k (fun _=>(1:ℝ)) K f p=((1/Y:ℝ):ℂ)*∫ v:ℝ,(q37 v:ℂ)*q0k (fun _=>(1:ℝ)) (Mv v) f p)
   (h8:∀ v∈wg (-T) T,q26 (fun _=>(1:ℝ)) (q0k (fun _=>(1:ℝ)) (Mv v) f)<=(Y*Bmain)*q26 (fun _=>(1:ℝ)) f)
   (h9:∀ v:ℝ,q26 (fun _=>(1:ℝ)) (q0k (fun _=>(1:ℝ)) (Mv v) f)<=Mtriv*q26 (fun _=>(1:ℝ)) f) :
   q1k (fun _=>(1:ℝ)) (q0k (fun _=>(1:ℝ)) K f)<=(96*Bmain+Btail)^2*q1k (fun _=>(1:ℝ)) f:=by
 set g:i->ℂ:=q0k (fun _=>(1:ℝ)) K f
 have h6:∀ p q:i,wl (fun v:ℝ=>conj (g p)*((q37 v:ℂ)*(Mv v p q*f q))) volume:=by{
intro p q;have hu:AEStronglyMeasurable (fun v:ℝ=>conj (g p)*((q37 v:ℂ)*(Mv v p q*f q))) volume:=(measurable_const.mul ((Complex.continuous_ofReal.measurable.comp h4).mul ((ha p q).mul measurable_const))).aestronglyMeasurable
refine (q1w.const_mul (‖g p‖*48*‖f q‖)).mono' hu
  (qn fun v=>?_)
rw[vn,vn,vn,kc,hd v p q,zf,
  ve,vb,z8 (by positivity),
  show (2:ℝ)=((2:ℕ):ℝ) by norm_num,qq]
have hn:=qa2 v;rw[z7] at hn
calc
  ‖g p‖*(|q37 v| * ‖f q‖)
    <= ‖g p‖*((48*((1+|v|)^2)⁻¹)*‖f q‖):=q5 (q7 hn (v7 _)) (v7 _)
  _ = ‖g p‖*48*‖f q‖*((1+|v|)^2)⁻¹:=by ring}
 let Φ:ℝ->ℂ:=fun v=>(q37 v:ℂ)*q2c (fun _=>(1:ℝ)) g (q0k (fun _=>(1:ℝ)) (Mv v) f)
 have hΦ_eq:∀ v:ℝ,Φ v=∑ p:i,conj (g p)*((q37 v:ℂ)*q0k (fun _=>(1:ℝ)) (Mv v) f p):=by
   intro v;dsimp[Φ];unfold q2c;simp only[gl,zf];rw[qd];refine q6 rfl fun p _=>by ring
 have h7:∀ p:i,wl (fun v:ℝ=>conj (g p)*((q37 v:ℂ)*q0k (fun _=>(1:ℝ)) (Mv v) f p)) volume:=by{
intro p
have hj:(fun v:ℝ=>conj (g p)*((q37 v:ℂ)*q0k (fun _=>(1:ℝ)) (Mv v) f p))=fun v=>∑ q:i,conj (g p)*((q37 v:ℂ)*(Mv v p q*f q)):=by
  funext v;unfold q0k;simp only[gl,wh,qd]
rw[hj];exact q9c qa _ fun q _=>h6 p q}
 have hΦ_int:wl Φ volume:=by{
have hj:Φ=fun v=>∑ p:i,conj (g p)*((q37 v:ℂ)*q0k (fun _=>(1:ℝ)) (Mv v) f p):=
  funext hΦ_eq
rw[hj];exact q9c qa _ fun p _=>h7 p}
 have ja:(q1k (fun _=>(1:ℝ)) g:ℂ)=((1/Y:ℝ):ℂ)*∫ v:ℝ,Φ v:=by{
rw[<-q7k];unfold q2c
have hl:(∑ p:i,((1:ℝ):ℂ)*conj (g p)*g p)=∑ p:i,conj (g p)*(((1/Y:ℝ):ℂ)*∫ v:ℝ,(q37 v:ℂ)*q0k (fun _=>(1:ℝ)) (Mv v) f p):=by
  refine q6 rfl fun p _=>?_;rw[gl,zf];exact qt (conj (g p)*·) (l p)
rw[hl]
have hz:(∑ p:i,conj (g p)*(((1/Y:ℝ):ℂ)*∫ v:ℝ,(q37 v:ℂ)*q0k (fun _=>(1:ℝ)) (Mv v) f p))=((1/Y:ℝ):ℂ)*∑ p:i,conj (g p)*∫ v:ℝ,(q37 v:ℂ)*q0k (fun _=>(1:ℝ)) (Mv v) f p:=by
  rw[qd];refine q6 rfl fun p _=>by ring
have j0:(∑ p:i,conj (g p)*∫ v:ℝ,(q37 v:ℂ)*q0k (fun _=>(1:ℝ)) (Mv v) f p)=∫ v:ℝ,∑ p:i,conj (g p)*((q37 v:ℂ)*q0k (fun _=>(1:ℝ)) (Mv v) f p):=by
  simp_rw[<-wf];exact (qd9 qa _ fun p _=>h7 p).symm
rw[hz,j0]
exact qt (((1/Y:ℝ):ℂ)*·)
  (zq (qn fun v=>(hΦ_eq v).symm))}
 have hy:q1k (fun _=>(1:ℝ)) g=(1/Y)*‖∫ v:ℝ,Φ v‖:=by
   have h1:=qt norm ja;rw[ve,vb,vz (q3z (fun _=>wm) g),vn,ve,vb,wi (px.mpr hY_pos)] at h1;exact h1
 let Sbody:Set ℝ:=wg (-T) T
 have h0:‖∫ v in Sbody,Φ v‖<=96*(Y*Bmain)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=by{
have hf:IntegrableOn (fun v:ℝ=>(48/(1+|v|)^2)*((Y*Bmain)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g)) Sbody:=by
  have h1:=((q1w.const_mul (48:ℝ)).mul_const ((Y*Bmain)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g)).integrableOn (s:=Sbody);refine h1.congr_fun (fun v _=>?_) measurableSet_Icc;dsimp only;rw[z8 (by positivity),show (2:ℝ)=((2:ℕ):ℝ) by norm_num,qq,z7]
have hg:=(gx _).trans
  (bm hΦ_int.norm.integrableOn hf measurableSet_Icc fun v hv=>?_)
. rw[ck] at hg
  have h3:(∫ v in Sbody,(48:ℝ)/(1+|v|)^2)<=96:=by{
have k0:(∫ v in Sbody,(48:ℝ)/(1+|v|)^2)<=∫ v:ℝ,(48:ℝ)/(1+|v|)^2:=by
 have ji:wl (fun v:ℝ=>(48:ℝ)/(1+|v|)^2) volume:=by
  refine (q1w.const_mul (48:ℝ)).congr (qn fun v=>?_);dsimp only;rw[z8 (by positivity),show (2:ℝ)=((2:ℕ):ℝ) by norm_num,qq,z7]
 exact eu ji (qn fun v=>by positivity)
have j1:=q8f (T:=0) zo
have he:(wg (-(0:ℝ)) 0)ᶜ =ᵐ[volume] (Set.univ:Set ℝ):=by
 rw[j3];have : ((wg (-(0:ℝ)) 0)ᶜ)ᶜ={(0:ℝ)}:=(by simp);rw[this,Real.volume_singleton]
rw[ez he,MeasureTheory.setIntegral_univ] at j1;linarith [show (96:ℝ)/(1+0)=96 by norm_num]}
  have hi:0<=(Y*Bmain)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=qs (qs (qs hY_pos.le o) (q2q _ _)) (q2q _ _);exact hg.trans ((q7 h3 hi).trans_eq (by ring))
. dsimp[Φ];rw[vn,ve,vb];have hp:=q7z (fun _=>wm) g (q0k (fun _=>(1:ℝ)) (Mv v) f);have hw:=h8 v hv
  have h2:‖q2c (fun _=>(1:ℝ)) g (q0k (fun _=>(1:ℝ)) (Mv v) f)‖<=(Y*Bmain)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=by{
calc
 _ <=q26 (fun _=>(1:ℝ)) g*((Y*Bmain)*q26 (fun _=>(1:ℝ)) f):=hp.trans (q5 hw (q2q _ _))
 _ = (Y*Bmain)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=by ring}
  exact ql (qa2 v) h2 (v7 _) (by positivity)}
 have h5:‖∫ v in Sbodyᶜ,Φ v‖<=(Y*Btail)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=by{
have hf:IntegrableOn (fun v:ℝ=>(48/(1+|v|)^2)*(Mtriv*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g)) Sbodyᶜ:=by
  have h1:=((q1w.const_mul (48:ℝ)).mul_const (Mtriv*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g)).integrableOn (s:=Sbodyᶜ);refine h1.congr_fun (fun v _=>?_) measurableSet_Icc.compl;dsimp only;rw[z8 (by positivity),show (2:ℝ)=((2:ℕ):ℝ) by norm_num,qq,z7]
have hg:=(gx _).trans
  (bm hΦ_int.norm.integrableOn hf measurableSet_Icc.compl fun v _=>?_)
. rw[ck] at hg;have ht:=q8f (T:=T) ho;have hb:0<=Mtriv*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=qs (qs z (q2q _ _)) (q2q _ _)
  calc
   _ <=(96/(1+T))*(Mtriv*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g):=hg.trans (q7 ht hb)
   _ = (Y*Btail)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=by rw[<-jb];ring
. dsimp[Φ];rw[vn,ve,vb];have hp:=q7z (fun _=>wm) g (q0k (fun _=>(1:ℝ)) (Mv v) f);have hw:=h9 v
  have h2:‖q2c (fun _=>(1:ℝ)) g (q0k (fun _=>(1:ℝ)) (Mv v) f)‖<=Mtriv*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=by{
calc
 _ <=q26 (fun _=>(1:ℝ)) g*(Mtriv*q26 (fun _=>(1:ℝ)) f):=hp.trans (q5 hw (q2q _ _))
 _ = Mtriv*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=by ring}
  exact ql (qa2 v) h2 (v7 _) (by positivity)}
 have hr:q1k (fun _=>(1:ℝ)) g<=(96*Bmain+Btail)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=by{
rw[hy,<-us measurableSet_Icc hΦ_int]
calc
  (1/Y)*‖(∫ v in Sbody,Φ v)+(∫ v in Sbodyᶜ,Φ v)‖
    <= (1/Y)*(96*(Y*Bmain)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g+(Y*Btail)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g):=
     q5 ((k9 _ _).trans (by exact zb h0 h5)) (by positivity)
  _ = (96*Bmain+Btail)*q26 (fun _=>(1:ℝ)) f*q26 (fun _=>(1:ℝ)) g:=by field_simp [hY_pos.ne']}
 by_cases js:q26 (fun _=>(1:ℝ)) g=0
 . have : q1k (fun _=>(1:ℝ)) g=0:=(by rw[<-qat (fun _=>wm),js];norm_num);rw[this];exact qs (z4 _) (q3z (fun _=>wm) f)
 {
have hq:0< q26 (fun _=>(1:ℝ)) g:=ki (q2q _ _) (Ne.symm js)
have h1:q26 (fun _=>(1:ℝ)) g<=(96*Bmain+Btail)*q26 (fun _=>(1:ℝ)) f:=by
  have jt:q26 (fun _=>(1:ℝ)) g*q26 (fun _=>(1:ℝ)) g<=((96*Bmain+Btail)*q26 (fun _=>(1:ℝ)) f)*q26 (fun _=>(1:ℝ)) g:=(by rw[<-sq,qat (fun _=>wm)];linarith);exact td jt hq
have h2:=qp (q2q _ _) h1 2;rwa[qat (fun _=>wm),b6,qat (fun _=>wm)] at h2}
lemma unlinked_minor_op_norm {A' B':ℕ} {A0 L Y θ:ℝ}
  (j1:1<=L^A0) (hY:2*(L^A0)^2< Y) (ja:θ∈q2i A0 L Y) :
  let IA:={ h:ℤ // h∈q9 (-(A':ℤ)) (A':ℤ) };let IB:={ k:ℤ // k∈q9 (-(B':ℤ)) (B':ℤ) };let K:(IA × IB)->(IA × IB)->ℂ:=fun k l=>((1/Y:ℝ):ℂ)*(q7g ((q21 (k.1.1,k.2.1) (l.1.1,l.2.1):ℝ)/Y):ℂ)*eC (θ*(q21 (k.1.1,k.2.1) (l.1.1,l.2.1):ℝ));let Bmain:ℝ:=(48/Y)*(2*(A':ℝ)/L^A0+1)*((2*(B':ℝ)+1)+(Y/L^A0+1)*(1+q3 (Y/L^A0+1)));let Btail:ℝ:=((2*(A':ℝ)+1)*(2*(B':ℝ)+1)/Y)*(96/(1+L^A0/2))
  q0x (fun _=>(1:ℝ)) K (96*Bmain+Btail):=by
 intro IA IB K Bmain Btail
 have i:Measurable q37:=by{
unfold q37;refine Measurable.ite (measurableSet_singleton 0) measurable_const ?_
exact Measurable.div
 ((xr.comp (continuous_const.mul continuous_id)).mul (xr.comp (continuous_const.mul continuous_id))).measurable
 (continuous_const.mul (continuous_id.pow 2)).measurable}
 have o:0< L^A0:=by linarith
 have hY_pos:0< Y:=by nlinarith
 have hz:2< Y:=by nlinarith
 have h0:0<=Bmain:=by{
dsimp[Bmain]
have jb:0<=q3 (Y/L^A0+1):=w7 (by
 have : 0< Y/L^A0:=nb hY_pos o;linarith)
positivity}
 have hf:0<=Btail:=by dsimp[Btail];positivity
 refine ⟨by positivity,fun f=>?_⟩
 let Mv:ℝ->(IA × IB)->(IA × IB)->ℂ:=fun v k l=>eC ((θ+v/Y)*(q21 (k.1.1,k.2.1) (l.1.1,l.2.1):ℝ))
 have z:∀ p:IA × IB,q0k (fun _=>(1:ℝ)) K f p=((1/Y:ℝ):ℂ)*∫ v:ℝ,(q37 v:ℂ)*q0k (fun _=>(1:ℝ)) (Mv v) f p:=by{
intro p;unfold q0k K Mv;simp only[gl,wh]
have ht:∀ q:IA × IB,wl (fun v:ℝ=>(q37 v:ℂ)*(eC ((θ+v/Y)*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ))*f q)) volume:=by{
intro q
have hg:AEStronglyMeasurable (fun v:ℝ=>(q37 v:ℂ)*(eC ((θ+v/Y)*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ))*f q)) volume:=by
 have h2:Continuous (fun v:ℝ=>eC ((θ+v/Y)*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ))):=by
   unfold eC;exact bu.comp (continuous_const.mul (g7.comp ((continuous_const.add (continuous_id.div_const Y)).mul continuous_const)))
 exact ((Complex.continuous_ofReal.measurable.comp i).mul (h2.measurable.mul measurable_const)).aestronglyMeasurable
refine (q1w.const_mul (48*‖f q‖)).mono' hg
 (qn fun v=>?_)
rw[vn,vn,qc4,zf,ve,vb,
 show (-2:ℝ)=-((2:ℕ):ℝ) by norm_num,Real.rpow_neg_natCast]
have he:=qa2 v;rw[z7] at he
calc
 |q37 v| * ‖f q‖<=(48*((1+|v|)^2)⁻¹)*‖f q‖:=q7 he (v7 _)
 _ = 48*‖f q‖*((1+|v|)^2)⁻¹:=by ring}
have h7:(∫ v:ℝ,(q37 v:ℂ)*∑ q:IA × IB,eC ((θ+v/Y)*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ))*f q)=∑ q:IA × IB,∫ v:ℝ,(q37 v:ℂ)*(eC ((θ+v/Y)*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ))*f q):=by
 simp_rw[qd];exact qd9 qa _ fun q _=>ht q
rw[h7,qd];refine q6 rfl fun q _=>?_;rw[qjl ((q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ)/Y)]
have hi:(∫ v:ℝ,(q37 v:ℂ)*(eC ((θ+v/Y)*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ))*f q))=(∫ v:ℝ,(q37 v:ℂ)*eC (((q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ)/Y)*v))*(eC (θ*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ))*f q):=by
 rw[<-ck];congr 1;funext v
 have ho:(θ+v/Y)*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ)=((q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ)/Y)*v+
    θ*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ):=by ring
 rw[ho,qj1];ring
rw[hi];ring}
 have h4:∀ v∈wg (-(L^A0/2)) (L^A0/2),q26 (fun _=>(1:ℝ)) (q0k (fun _=>(1:ℝ)) (Mv v) f)<=(Y*Bmain)*q26 (fun _=>(1:ℝ)) f:=by{
intro v hv;obtain ⟨c,q,hj,hl,j2,hq,hr⟩:=qcc j1 hY ja (d5.mpr hv);have hd:=qhz (A':=A') (B':=B') hj hq hr
have h3:(q:ℝ)<=Y/L^A0+1:=by
 have h1:(q:ℝ)<=((⌈Y/L^A0⌉₊:ℕ):ℝ):=(by exact_mod_cast j2);exact h1.trans (cb (yx hY_pos.le o.le)).le
have ha:(0:ℝ)<(q:ℝ):=wc.mpr hj
have hb:48*((2*(A':ℝ)/(q:ℝ)+1)*((2*(B':ℝ)+1)+(q:ℝ)*(1+q3 (q:ℝ))))<=Y*Bmain:=by{
have hy:2*(A':ℝ)/(q:ℝ)<=2*(A':ℝ)/L^A0:=
 yd (by positivity) o hl.le
have hu:q3 (q:ℝ)<=q3 (Y/L^A0+1):=we ha h3
have hn:(q:ℝ)*(1+q3 (q:ℝ))<=(Y/L^A0+1)*(1+q3 (Y/L^A0+1)):=by
 have h1:0<=1+q3 (q:ℝ):=by linarith [w7 (by exact_mod_cast hj:(1:ℝ)<=(q:ℝ))]
 exact ql h3 (by linarith) h1 (by positivity)
have h8:Y*Bmain=48*(2*(A':ℝ)/L^A0+1)*((2*(B':ℝ)+1)+(Y/L^A0+1)*(1+q3 (Y/L^A0+1))):=(by dsimp[Bmain];field_simp [hY_pos.ne']);rw[h8]
have hm:=ql (by linarith:2*(A':ℝ)/(q:ℝ)+1<=2*(A':ℝ)/L^A0+1)
 (by linarith:(2*(B':ℝ)+1)+(q:ℝ)*(1+q3 (q:ℝ))<=
   (2*(B':ℝ)+1)+(Y/L^A0+1)*(1+q3 (Y/L^A0+1)))
 (by positivity) (by positivity)
linarith}
exact (q87 (fun _=>wm) hd f).trans
 (q7 hb (q2q _ _))}
 have h5:∀ v:ℝ,q26 (fun _=>(1:ℝ)) (q0k (fun _=>(1:ℝ)) (Mv v) f)<=((2*(A':ℝ)+1)*(2*(B':ℝ)+1))*q26 (fun _=>(1:ℝ)) f:=by{
intro v
have h9:((qa:Finset (IA × IB)).card:ℝ)=(2*(A':ℝ)+1)*(2*(B':ℝ)+1):=by
 rw[wj,l3,lu,lu];have hA:((q9 (-(A':ℤ)) (A':ℤ)).card:ℝ)=2*(A':ℝ)+1:=(by rw[q3l];push_cast;ring);have hB:((q9 (-(B':ℤ)) (B':ℤ)).card:ℝ)=2*(B':ℝ)+1:=(by rw[q3l];push_cast;ring);push_cast;rw[hA,hB]
have hw:∀ p:IA × IB,q3j (fun _=>(1:ℝ)) (Mv v) p<=(2*(A':ℝ)+1)*(2*(B':ℝ)+1):=by
 intro p;unfold q3j Mv;simp only[wh,qc4,qz,w4];exact h9.le
have hp:∀ q:IA × IB,q98 (fun _=>(1:ℝ)) (Mv v) q<=(2*(A':ℝ)+1)*(2*(B':ℝ)+1):=by
 intro q;unfold q98 Mv;simp only[wh,qc4,qz,w4];exact h9.le
have hd:=q4d (fun _ : IA × IB=>wm) (Mv v) (by positivity) (by positivity) hw hp
rw[ad (by positivity)] at hd
exact q87 (fun _=>wm) hd f}
 have h8:(96/(1+L^A0/2))*((2*(A':ℝ)+1)*(2*(B':ℝ)+1))=Y*Btail:=by dsimp[Btail];field_simp [hY_pos.ne']
 have h6:∀ p q:IA × IB,Measurable (fun v:ℝ=>Mv v p q):=by{
intro p q
have hc:Continuous (fun v:ℝ=>eC ((θ+v/Y)*(q21 (p.1.1,p.2.1) (q.1.1,q.2.1):ℝ))):=by
 unfold eC;exact bu.comp (continuous_const.mul (g7.comp ((continuous_const.add (continuous_id.div_const Y)).mul continuous_const)))
exact hc.measurable}
 exact qeb hY_pos (by positivity) h0 (by positivity) h8
  K Mv f i h6 (fun v p q=>qc4 _) z h4 h5
lemma qf8 {i:ℕ} (hp:vm i)
  {c:ℕ} (hz:¬ (i ∣ c))
  {w wHat:ℤ × ℤ} (hdet:q21 w wHat=1)
  (o:Fin (i+1)) {ρ h2:ℝ} (hd:qb h2<=(i:ℝ))
  {U1 U2 j01 j02:ℤ}
  (l:q47 i (((c:ℤ)-(i:ℤ)*U1)*wHat.1+j01*w.1,((c:ℤ)-(i:ℤ)*U1)*wHat.2+j01*w.2) o)
  (v:q47 i (((c:ℤ)-(i:ℤ)*U2)*wHat.1+j02*w.1,((c:ℤ)-(i:ℤ)*U2)*wHat.2+j02*w.2) o)
  (hr:(1/16:ℝ)<=(j01:ℝ)+((c:ℝ)-(i:ℝ)*(U1:ℝ))*ρ/\(j01:ℝ)+((c:ℝ)-(i:ℝ)*(U1:ℝ))*ρ<=16)
  (ht:(1/16:ℝ)<=(j02:ℝ)+((c:ℝ)-(i:ℝ)*(U2:ℝ))*ρ/\(j02:ℝ)+((c:ℝ)-(i:ℝ)*(U2:ℝ))*ρ<=16)
  (ha:U1≠U2->100*qb (-h2)<=q18 (((U1-U2:ℤ):ℝ)*ρ)) :
  U1=U2:=by
 have:Fact i.Prime:=⟨hp⟩
 have h4:(0:ℝ)<(i:ℝ):=wc.mpr hp.pos
 have hb:(i:ℤ) ∣ j01-j02:=by{
rw[<-ze];have h7:(c:ZMod i)≠0:=by intro h0;exact hz ((nj c i).mp h0)
have h3:(w.1:ZMod i)*(wHat.2:ZMod i)-(w.2:ZMod i)*(wHat.1:ZMod i)=1:=by
  have h1:=qt (fun z:ℤ=>(z:ZMod i)) hdet;unfold q21 at h1;push_cast at h1;exact h1
unfold q47 at l v
by_cases ho:o.val< i
. rw[v8 ho] at l v
  push_cast at l v;simp only[gy,zn,sub_zero] at l v;have h9:((j01-j02:ℤ):ZMod i)*((w.1:ZMod i)-(o.val:ZMod i)*(w.2:ZMod i))=0:=(by push_cast;linear_combination l-v)
  have h6:(w.1:ZMod i)-(o.val:ZMod i)*(w.2:ZMod i)≠0:=by{
intro h0;have j0:(w.1:ZMod i)=(o.val:ZMod i)*(w.2:ZMod i):=mz.mp h0
have hj:(wHat.1:ZMod i)-(o.val:ZMod i)*(wHat.2:ZMod i)=0:=by
 have : (c:ZMod i)*((wHat.1:ZMod i)-(o.val:ZMod i)*(wHat.2:ZMod i))=0:=(by linear_combination l-(j01:ZMod i)*h0);exact (ly.mp this).resolve_left h7
have hf:(wHat.1:ZMod i)=(o.val:ZMod i)*(wHat.2:ZMod i):=mz.mp hj;rw[j0,hf] at h3;have : (0:ZMod i)=1:=(by linear_combination h3);exact zero_ne_one this}
  exact (ly.mp h9).resolve_right h6
. rw[qu ho] at l v
  push_cast at l v;simp only[gy,zn,sub_zero] at l v;have h9:((j01-j02:ℤ):ZMod i)*(w.2:ZMod i)=0:=(by push_cast;linear_combination l-v)
  have he:(w.2:ZMod i)≠0:=by{
intro h0
have hg:(wHat.2:ZMod i)=0:=by
 have : (c:ZMod i)*(wHat.2:ZMod i)=0:=(by linear_combination l-(j01:ZMod i)*h0);exact (ly.mp this).resolve_left h7
rw[h0,hg] at h3;have : (0:ZMod i)=1:=(by linear_combination h3);exact zero_ne_one this}
  exact (ly.mp h9).resolve_right he}
 obtain ⟨m,hm⟩:=hb;by_contra hne;have ja:=ha hne
 have hv:q18 (((U1-U2:ℤ):ℝ)*ρ)<=16/(i:ℝ):=by{
have hw:=q44 (((U1-U2:ℤ):ℝ)*ρ) m;refine hw.trans ?_
have h8:|(j01:ℝ)-(j02:ℝ)-(i:ℝ)*(((U1-U2:ℤ):ℝ)*ρ)|<=16:=by{
have heq:(j01:ℝ)-(j02:ℝ)-(i:ℝ)*(((U1-U2:ℤ):ℝ)*ρ)=((j01:ℝ)+((c:ℝ)-(i:ℝ)*(U1:ℝ))*ρ) -
  ((j02:ℝ)+((c:ℝ)-(i:ℝ)*(U2:ℝ))*ρ):=by push_cast;ring
rw[heq];exact d5.mpr ⟨by linarith,by linarith⟩}
have hy:(j01:ℝ)-(j02:ℝ)=(i:ℝ)*(m:ℝ):=by exact_mod_cast hm
rw[hy] at h8
have hl:|((U1-U2:ℤ):ℝ)*ρ - (m:ℝ)| =
   |(i:ℝ)*(m:ℝ)-(i:ℝ)*(((U1-U2:ℤ):ℝ)*ρ)| / (i:ℝ):=by
  rw[abs_sub_comm,eq_div_iff h4.ne']
  calc
   |(m:ℝ)-((U1-U2:ℤ):ℝ)*ρ| * (i:ℝ)
     = |(m:ℝ)-((U1-U2:ℤ):ℝ)*ρ| * |(i:ℝ)|:=by rw[wi h4]
   _ = |((m:ℝ)-((U1-U2:ℤ):ℝ)*ρ)*(i:ℝ)|:=(gk _ _).symm
   _ = |(i:ℝ)*(m:ℝ)-(i:ℝ)*(((U1-U2:ℤ):ℝ)*ρ)|:=by congr 1;ring
rw[hl];exact qm h8 h4.le}
 have hq:16/(i:ℝ)<100*qb (-h2):=by{
have hn:1/(i:ℝ)<=qb (-h2):=by
  rw[s7,de];exact inv_anti₀ (z1 h2) hd
have j2:0< qb (-h2):=z1 _;have : 16/(i:ℝ)=16*(1/(i:ℝ)):=by ring
linarith [q5 hn (by norm_num:(0:ℝ)<=16)]}
 linarith
lemma linked_raw_op_norm {S:Type*} [Fintype S] {k:ℕ} {μ:S->ℝ} (h4:∀ s,0<=μ s)
  (K_SI:Finset (Fin k)->Finset (Fin k)->S->S->ℂ)
  {eps_k C_raw:ℝ} (o:0<=eps_k) (h5:0<=C_raw) (h3:eps_k<=C_raw)
  (z:∀ Sset Iset:Finset (Fin k),Iset.Nonempty->∀ s,q3j μ (K_SI Sset Iset) s<=eps_k)
  (h2:∀ Sset:Finset (Fin k),∀ s,q3j μ (K_SI Sset ∅) s<=C_raw)
  (v:∀ Sset Iset:Finset (Fin k),Sset.Nonempty->∀ t,q98 μ (K_SI Sset Iset) t<=eps_k)
  (h1:∀ Iset:Finset (Fin k),∀ t,q98 μ (K_SI ∅ Iset) t<=C_raw) :
  let E_link:S->S->ℂ:=fun s t=>∑ Sset:Finset (Fin k),∑ Iset:Finset (Fin k),if Sset.Nonempty\/Iset.Nonempty then K_SI Sset Iset s t else 0
  q0x μ E_link (((2:ℝ)^(2*k))*vq (C_raw*eps_k)):=by
 intro E_link
 have h7:∀ (U:Finset (Finset (Fin k) × Finset (Fin k)))
    (F:(Finset (Fin k) × Finset (Fin k))->S->S->ℂ) (B:ℝ),
    0<=B->(∀ i∈U,q0x μ (F i) B)->
    q0x μ (fun s t=>∑ i∈U,F i s t) ((U.card:ℝ)*B):=by
  intro U F B hB hF
  induction U using z5 with
  | empty=>
    refine ⟨by simp,fun f=>?_⟩
    have h0:q1k μ (q0k μ (fun _ _=>(0:ℂ)) f)=0:=(by unfold q1k q0k;simp);simpa using h0.le
  | @insert a U ha ih=>
    have ho:=hF a (vo a U);have hn:=ih fun i hi=>hF i (qv hi);have hg:=qb2 h4 ho hn;have hb:((insert a U).card:ℝ)*B=B+(U.card:ℝ)*B:=(by rw[fy ha];push_cast;ring)
    have heq:(fun s t=>∑ i∈insert a U,F i s t)=(fun s t=>F a s t+∑ i∈U,F i s t):=by{
funext s t;exact yv ha}
    rw[heq,hb];exact hg
 let l:Finset (Finset (Fin k) × Finset (Fin k)):=qa
 have hd:∀ p∈l,q0x μ (fun s t=>if p.1.Nonempty\/p.2.Nonempty then K_SI p.1 p.2 s t else 0)
      (vq (C_raw*eps_k)):=by
  rintro ⟨Sset,Iset⟩ _;dsimp only
  by_cases h9:Sset.Nonempty\/Iset.Nonempty
  {
simp only[h9,↓reduceIte]
rcases h9 with hS | hI
. by_cases he:Iset.Nonempty
  {
have h6:=q4d h4 (K_SI Sset Iset) o o
 (z Sset Iset he) (v Sset Iset hS)
exact q5u h4 h6 (kf (q7 h3 o))}
  {
have hp:Iset=∅:=yu.mp he;subst hp
exact q4d h4 (K_SI Sset ∅) h5 o
 (h2 Sset) (v Sset ∅ hS)}
. by_cases hf:Sset.Nonempty
  {
have h6:=q4d h4 (K_SI Sset Iset) o o
 (z Sset Iset hI) (v Sset Iset hf)
exact q5u h4 h6 (kf (q7 h3 o))}
  {
have hq:Sset=∅:=yu.mp hf;subst hq
have h6:=q4d h4 (K_SI ∅ Iset) o h5
 (z ∅ Iset hI) (h1 Iset)
simpa[wy] using h6}}
  . simp only[h9,↓reduceIte];refine ⟨c6 _,fun f=>?_⟩;have h0:q1k μ (q0k μ (fun _ _=>(0:ℂ)) f)=0:=(by unfold q1k q0k;simp);rw[h0];exact qs (z4 _) (q3z h4 f)
 have hl:=h7 l
  (fun (p:Finset (Fin k) × Finset (Fin k)) s t=>if p.1.Nonempty\/p.2.Nonempty then K_SI p.1 p.2 s t else 0)
  (vq (C_raw*eps_k)) (c6 _) hd
 have h8:(l.card:ℝ)=(2:ℝ)^(2*k):=by
  dsimp[l];rw[l3,u9,wn];push_cast;rw[<-pow_add,two_mul]
 have hj:E_link=fun s t=>∑ p∈l,if p.1.Nonempty\/p.2.Nonempty then K_SI p.1 p.2 s t else 0:=by
  funext s t;dsimp[E_link,l];rw[yq]
 rw[hj,<-h8];exact hl
lemma linked_maj_op_norm {S:Type*} [Fintype S] {k:ℕ} {μ:S->ℝ} (hμ:∀ s,0<=μ s)
  (K_SI:Finset (Fin k)->Finset (Fin k)->S->S->ℂ)
  {C_crude C_hit p_min Y:ℝ}
  (hCcr:0<=C_crude) (hChit:0<=C_hit) (hp:0< p_min) (hY:0< Y)
  (h_small:C_hit*(p_min⁻¹+Y^(-(1/10:ℝ)))<=C_crude)
  (hRow_I:∀ Sset Iset:Finset (Fin k),Iset.Nonempty->∀ s,q3j μ (K_SI Sset Iset) s<=C_hit*(p_min⁻¹+Y^(-(1/10:ℝ))))
  (hRow_empty:∀ Sset:Finset (Fin k),∀ s,q3j μ (K_SI Sset ∅) s<=C_crude)
  (hCol_S:∀ Sset Iset:Finset (Fin k),Sset.Nonempty->∀ t,q98 μ (K_SI Sset Iset) t<=C_hit*(p_min⁻¹+Y^(-(1/10:ℝ))))
  (hCol_empty:∀ Iset:Finset (Fin k),∀ t,q98 μ (K_SI ∅ Iset) t<=C_crude) :
  let E_maj:S->S->ℂ:=fun s t=>∑ Sset:Finset (Fin k),∑ Iset:Finset (Fin k),if Sset.Nonempty\/Iset.Nonempty then K_SI Sset Iset s t else 0
  q0x μ E_maj
   (((2:ℝ)^(2*k))*vq (C_crude*(C_hit*(p_min⁻¹+Y^(-(1/10:ℝ)))))):=
 linked_raw_op_norm hμ K_SI (by positivity) hCcr h_small hRow_I hRow_empty hCol_S hCol_empty
end MinorOpNorms
section EquidistAndReconstruction
lemma qnn {k J:ℕ} (P:Fin k->Finset ℕ) (V:Fin k->ℝ)
   (z:∀ i,∀ p∈P i,vm p)
   (hV_pos:∀ i,0< V i)
   (o:∀ i,(∑ p∈P i,(1:ℝ)/((p:ℝ)*V i))=1)
   {maxAtom:ℝ} (h5:∀ i,∀ p∈P i,(1:ℝ)/((p:ℝ)*V i)<=maxAtom)
   {W:ℕ} (hW:1<=W) :
   let Tuples:=(i:Fin k)->Fin J->{ p:ℕ // p∈P i };let wt:Tuples->ℝ:=fun tup=>∏ i:Fin k,∏ l:Fin J,(1:ℝ)/(((tup i l).1:ℝ)*V i);let goodTup:Tuples->Prop:=fun tup=>(∀ i:Fin k,Function.Injective (fun l:Fin J=>(tup i l).1))/\(∀ i:Fin k,∀ l:Fin J,¬ ((tup i l).1 ∣ W))
   0<=1-(∑ tup:Tuples,if goodTup tup then wt tup else 0)/\
   1-(∑ tup:Tuples,if goodTup tup then wt tup else 0)<=((k*J^2+k*J*W.primeFactors.card:ℕ):ℝ)*maxAtom:=by
 intro Tuples wt goodTup
 have h4:∀ (F:(i:Fin k)->(l:Fin J)->{ p:ℕ // p∈P i }->ℝ),(∏ i:Fin k,∏ l:Fin J,∑ p:{ p:ℕ // p∈P i },F i l p)=∑ tup:Tuples,∏ i:Fin k,∏ l:Fin J,F i l (tup i l):=by
   intro F;have h1:∀ i:Fin k,(∏ l:Fin J,∑ p:{ p:ℕ // p∈P i },F i l p)=∑ g:(Fin J->{ p:ℕ // p∈P i }),∏ l:Fin J,F i l (g l):=fun i=>dl (fun l p=>F i l p);simp_rw[h1];exact dl (fun i (g:Fin J->{ p:ℕ // p∈P i })=>∏ l:Fin J,F i l (g l))
 have v:∀ tup:Tuples,0<=wt tup:=fun tup=>zt fun i _=>zt fun l _=>by{
have hp:=(z i _ (tup i l).2).pos;have hn:=hV_pos i;positivity}
 have j2:(∑ tup:Tuples,wt tup)=1:=by
   unfold wt;rw[<-h4 (fun i _ p=>(1:ℝ)/((p.1:ℝ)*V i))];refine mq fun i _=>mq fun l _=>?_;rw[bv (P i) (fun p=>(1:ℝ)/((p:ℝ)*V i))];exact o i
 have h6:1-(∑ tup:Tuples,if goodTup tup then wt tup else 0)=∑ tup:Tuples,if ¬ goodTup tup then wt tup else 0:=by{
have h8:(∑ tup:Tuples,if goodTup tup then wt tup else 0)+(∑ tup:Tuples,if ¬ goodTup tup then wt tup else 0)=∑ tup:Tuples,wt tup:=by
  rw[<-zc];refine q6 rfl fun tup _=>by split_ifs <;> ring
linarith [j2,h8]}
 have ht:∀ (i0:Fin k) (l0:Fin J) (q:ℕ),(∑ tup:Tuples,if (tup i0 l0).1=q then wt tup else 0)<=maxAtom:=by{
intro i0 l0 q
have hf:(∑ tup:Tuples,if (tup i0 l0).1=q then wt tup else 0)=∏ i:Fin k,∏ l:Fin J,∑ p:{ p:ℕ // p∈P i },if i=i0/\l=l0 then (if p.1=q then (1:ℝ)/((p.1:ℝ)*V i) else 0)
        else (1:ℝ)/((p.1:ℝ)*V i):=by
  rw[h4 (fun i l p=>if i=i0/\l=l0 then (if p.1=q then (1:ℝ)/((p.1:ℝ)*V i) else 0) else (1:ℝ)/((p.1:ℝ)*V i))];refine q6 rfl fun tup _=>?_
  by_cases hq:(tup i0 l0).1=q
  {
rw[v8 hq];unfold wt;refine vx rfl fun i _=>vx rfl fun l _=>?_
split_ifs with h1 h2
. rfl
. exfalso;rcases h1 with ⟨rfl,rfl⟩;exact h2 hq
. rfl}
  . rw[qu hq];symm;refine ca (qe i0) ?_;refine ca (qe l0) ?_;simp[hq]
rw[hf]
have ha:(∏ i:Fin k,∏ l:Fin J,∑ p:{ p:ℕ // p∈P i },if i=i0/\l=l0 then (if p.1=q then (1:ℝ)/((p.1:ℝ)*V i) else 0) else (1:ℝ)/((p.1:ℝ)*V i))=∑ p:{ p:ℕ // p∈P i0 },if p.1=q then (1:ℝ)/((p.1:ℝ)*V i0) else 0:=by{
rw[eg i0]
. rw[eg l0]
  . simp only[bg,↓reduceIte]
  . intro l _ hl;simp only[hl,and_false,↓reduceIte];rw[bv (P i0) (fun p=>(1:ℝ)/((p:ℝ)*V i0))];exact o i0
  . intro h;exact cy (qe _) h
. intro i _ hi;refine mq fun l _=>?_;simp only[hi,false_and,↓reduceIte];rw[bv (P i) (fun p=>(1:ℝ)/((p:ℝ)*V i))];exact o i
. intro h;exact cy (qe _) h}
rw[ha]
by_cases hw:q∈P i0
. rw[yo ⟨q,hw⟩]
  . simp only[↓reduceIte];exact h5 i0 q hw
  . intro p _ hp;rw[qu];intro h;exact hp (y3 h)
  . intro h;exact cy (qe _) h
. have h0:(∑ p:{ p:ℕ // p∈P i0 },if p.1=q then (1:ℝ)/((p.1:ℝ)*V i0) else 0)=0:=
    qx fun p _=>by rw[qu];intro h;exact hw (h ▸ p.2)
  rw[h0];have k0:0<=(1:ℝ)/((q:ℝ)*V i0):=(by have:=hV_pos i0;positivity)
  have h7:(P i0).Nonempty:=by
    by_contra he;have jb:=o i0;rw[yu.mp he,fc] at jb;norm_num at jb
  obtain ⟨p0,hj⟩:=h7;have k1:=(z i0 p0 hj).pos;have u2:=hV_pos i0;exact c9 (by positivity) (h5 i0 p0 hj)}
 have ho:∀ (i0:Fin k) (l1 l2:Fin J),l1≠l2->(∑ tup:Tuples,if (tup i0 l1).1=(tup i0 l2).1 then wt tup else 0)<=maxAtom:=by{
intro i0 l1 l2 h7
have h8:(∑ tup:Tuples,if (tup i0 l1).1=(tup i0 l2).1 then wt tup else 0)=∑ q:{ p:ℕ // p∈P i0 },∑ tup:Tuples,if (tup i0 l1).1=q.1/\(tup i0 l2).1=q.1 then wt tup else 0:=by{
rw[qo];refine q6 rfl fun tup _=>?_
by_cases heq:(tup i0 l1).1=(tup i0 l2).1
. rw[v8 heq];symm;rw[yo (tup i0 l1)]
  . simp[heq]
  . intro q _ hq;rw[qu];rintro ⟨h1,_⟩;exact hq (y3 h1.symm)
  . intro h;exact cy (qe _) h
. rw[qu heq];symm;refine qx fun q _=>?_;rw[qu];rintro ⟨h1,h2⟩;exact heq (h1.trans h2.symm)}
rw[h8]
have hd:∀ q:{ p:ℕ // p∈P i0 },(∑ tup:Tuples,if (tup i0 l1).1=q.1/\(tup i0 l2).1=q.1 then wt tup else 0)=((1:ℝ)/((q.1:ℝ)*V i0))^2:=by{
intro q
have hf:(∑ tup:Tuples,if (tup i0 l1).1=q.1/\(tup i0 l2).1=q.1 then wt tup else 0)=∏ i:Fin k,∏ l:Fin J,∑ p:{ p:ℕ // p∈P i },if i=i0/\(l=l1\/l=l2) then (if p.1=q.1 then (1:ℝ)/((p.1:ℝ)*V i) else 0)
       else (1:ℝ)/((p.1:ℝ)*V i):=by
  rw[h4 (fun i l p=>if i=i0/\(l=l1\/l=l2) then (if p.1=q.1 then (1:ℝ)/((p.1:ℝ)*V i) else 0) else (1:ℝ)/((p.1:ℝ)*V i))];refine q6 rfl fun tup _=>?_
  by_cases hq:(tup i0 l1).1=q.1/\(tup i0 l2).1=q.1
  {
rw[v8 hq];unfold wt;refine vx rfl fun i _=>vx rfl fun l _=>?_
split_ifs with h1 h2
. rfl
. exfalso;rcases h1 with ⟨rfl,rfl | rfl⟩
  . exact h2 hq.1
  . exact h2 hq.2
. rfl}
  {
rw[qu hq];symm;rw[not_and_or] at hq;refine ca (qe i0) ?_
rcases hq with h1 | h2
. refine ca (qe l1) ?_;simp[h1]
. refine ca (qe l2) ?_;simp[h2]}
rw[hf,eg i0]
. have hv:({l1,l2}:Finset (Fin J))⊆qa:=Finset.subset_univ _;rw[<-Finset.prod_subset hv]
  {
rw[Finset.prod_pair h7,sq];congr 1
. rw[yo q]
  . simp only[bg,true_or,↓reduceIte]
  . intro p _ hp;rw[v8 ⟨rfl,Or.inl rfl⟩,qu (fun h=>hp (y3 h))]
  . intro h;exact cy (qe _) h
. rw[yo q]
  . simp only[bg,or_true,↓reduceIte]
  . intro p _ hp;rw[v8 ⟨rfl,Or.inr rfl⟩,qu (fun h=>hp (y3 h))]
  . intro h;exact cy (qe _) h}
  . intro l _ hl;rw[wz,zl,not_or] at hl;simp only[hl.1,hl.2,or_self,and_false,↓reduceIte];rw[bv (P i0) (fun p=>(1:ℝ)/((p:ℝ)*V i0))];exact o i0
. intro i _ hi;refine mq fun l _=>?_;simp only[hi,false_and,↓reduceIte];rw[bv (P i) (fun p=>(1:ℝ)/((p:ℝ)*V i))];exact o i
. intro h;exact cy (qe _) h}
simp_rw[hd]
calc
  (∑ q:{ p:ℕ // p∈P i0 },((1:ℝ)/((q.1:ℝ)*V i0))^2)
      <= ∑ q:{ p:ℕ // p∈P i0 },((1:ℝ)/((q.1:ℝ)*V i0))*maxAtom:=by{
refine qc fun q _=>?_;rw[sq];have k0:0<=(1:ℝ)/((q.1:ℝ)*V i0):=(by have:=(z i0 _ q.2).pos;have:=hV_pos i0;positivity);exact q5 (h5 i0 q.1 q.2) k0}
  _ = (∑ q:{ p:ℕ // p∈P i0 },(1:ℝ)/((q.1:ℝ)*V i0))*maxAtom:=(vj _ _ _).symm
  _ = maxAtom:=by rw[bv (P i0) (fun p=>(1:ℝ)/((p:ℝ)*V i0)),o i0,zf]}
 constructor
 {
rw[h6];exact qw fun tup _=>by{
by_cases hg:goodTup tup
. rw[qu (not_not.mpr hg)]
. rw[v8 hg];exact v tup}}
 {
rw[h6]
have u1:∀ tup:Tuples,(if ¬ goodTup tup then wt tup else 0)<=(∑ i:Fin k,∑ l1:Fin J,∑ l2:Fin J,if l1≠l2/\(tup i l1).1=(tup i l2).1 then wt tup else 0)+(∑ i:Fin k,∑ l:Fin J,∑ q∈W.primeFactors,if (tup i l).1=q then wt tup else 0):=by{
intro tup
have u3:0<=∑ i:Fin k,∑ l1:Fin J,∑ l2:Fin J,if l1≠l2/\(tup i l1).1=(tup i l2).1 then wt tup else 0:=qw fun _ _=>qw fun _ _=>qw fun _ _=>by
    split_ifs;exact v tup;exact zo
have uf:0<=∑ i:Fin k,∑ l:Fin J,∑ q∈W.primeFactors,if (tup i l).1=q then wt tup else 0:=qw fun _ _=>qw fun _ _=>qw fun _ _=>by
    split_ifs;exact v tup;exact zo
by_cases hg:goodTup tup
. rw[qu (not_not.mpr hg)];linarith
. rw[v8 hg];dsimp[goodTup] at hg;rw[not_and_or] at hg
  rcases hg with hninj | hdvdW
  {
push Not at hninj;obtain ⟨i0,hu⟩:=hninj;unfold Function.Injective at hu;push Not at hu;obtain ⟨l1,l2,heq,h7⟩:=hu
have h1:wt tup<=∑ l2':Fin J,if l1≠l2'/\(tup i0 l1).1=(tup i0 l2').1 then wt tup else 0:=by{
have:=gn
 (f:=fun l2':Fin J=>if l1≠l2'/\(tup i0 l1).1=(tup i0 l2').1 then wt tup else 0)
 (fun _ _=>by split_ifs;exact v tup;exact zo) (qe l2)
rwa[v8 ⟨h7,heq⟩] at this}
have h2:(∑ l2':Fin J,if l1≠l2'/\(tup i0 l1).1=(tup i0 l2').1 then wt tup else 0)<=∑ l1':Fin J,∑ l2':Fin J,if l1'≠l2'/\(tup i0 l1').1=(tup i0 l2').1 then wt tup else 0:=gn
   (f:=fun l1':Fin J=>∑ l2':Fin J,if l1'≠l2'/\(tup i0 l1').1=(tup i0 l2').1 then wt tup else 0)
   (fun _ _=>qw fun _ _=>by split_ifs;exact v tup;exact zo)
   (qe l1)
have h3:(∑ l1':Fin J,∑ l2':Fin J,if l1'≠l2'/\(tup i0 l1').1=(tup i0 l2').1 then wt tup else 0)<=∑ i:Fin k,∑ l1':Fin J,∑ l2':Fin J,if l1'≠l2'/\(tup i l1').1=(tup i l2').1 then wt tup else 0:=gn
   (f:=fun i:Fin k=>∑ l1':Fin J,∑ l2':Fin J,if l1'≠l2'/\(tup i l1').1=(tup i l2').1 then wt tup else 0)
   (fun _ _=>qw fun _ _=>qw fun _ _=>by split_ifs;exact v tup;exact zo)
   (qe i0)
linarith}
  {
push Not at hdvdW;obtain ⟨i0,l0,ji⟩:=hdvdW
have hy:(tup i0 l0).1∈W.primeFactors:=
  gu.mpr ⟨z i0 _ (tup i0 l0).2,ji,by omega⟩
have h1:wt tup<=∑ q∈W.primeFactors,if (tup i0 l0).1=q then wt tup else 0:=by{
have:=gn (f:=fun q=>if (tup i0 l0).1=q then wt tup else 0)
 (fun _ _=>by split_ifs;exact v tup;exact zo) hy
rwa[v8 rfl] at this}
have h2:(∑ q∈W.primeFactors,if (tup i0 l0).1=q then wt tup else 0)<=∑ l:Fin J,∑ q∈W.primeFactors,if (tup i0 l).1=q then wt tup else 0:=gn
   (f:=fun l:Fin J=>∑ q∈W.primeFactors,if (tup i0 l).1=q then wt tup else 0)
   (fun _ _=>qw fun _ _=>by split_ifs;exact v tup;exact zo)
   (qe l0)
have h3:(∑ l:Fin J,∑ q∈W.primeFactors,if (tup i0 l).1=q then wt tup else 0)<=∑ i:Fin k,∑ l:Fin J,∑ q∈W.primeFactors,if (tup i l).1=q then wt tup else 0:=gn
   (f:=fun i:Fin k=>∑ l:Fin J,∑ q∈W.primeFactors,if (tup i l).1=q then wt tup else 0)
   (fun _ _=>qw fun _ _=>qw fun _ _=>by split_ifs;exact v tup;exact zo)
   (qe i0)
linarith}}
have hz:(∑ tup:Tuples,∑ i:Fin k,∑ l1:Fin J,∑ l2:Fin J,if l1≠l2/\(tup i l1).1=(tup i l2).1 then wt tup else 0)<=((k*J^2:ℕ):ℝ)*maxAtom:=by{
have j1:(∑ tup:Tuples,∑ i:Fin k,∑ l1:Fin J,∑ l2:Fin J,if l1≠l2/\(tup i l1).1=(tup i l2).1 then wt tup else 0)=∑ i:Fin k,∑ l1:Fin J,∑ l2:Fin J,∑ tup:Tuples,if l1≠l2/\(tup i l1).1=(tup i l2).1 then wt tup else 0:=by
  rw[qo];refine q6 rfl fun i _=>?_;rw[qo];refine q6 rfl fun l1 _=>qo
rw[j1]
have hr:∀ (i:Fin k) (l1 l2:Fin J),(∑ tup:Tuples,if l1≠l2/\(tup i l1).1=(tup i l2).1 then wt tup else 0)<=maxAtom:=by{
intro i l1 l2
by_cases h7:l1≠l2
. simpa[h7] using ho i l1 l2 h7
. simp only[h7,false_and,↓reduceIte,cp]
  have jt:(P i).Nonempty:=by
    by_contra he;have hn:=o i;rw[yu.mp he,fc] at hn;norm_num at hn
  obtain ⟨p0,hj⟩:=jt;have:=(z i p0 hj).pos;have:=hV_pos i;exact c9 (by positivity) (h5 i p0 hj)}
calc
  _ <=∑ _i:Fin k,∑ _l1:Fin J,∑ _l2:Fin J,maxAtom:=qc fun i _=>qc fun l1 _=>qc fun l2 _=>hr i l1 l2
  _ = ((k*J^2:ℕ):ℝ)*maxAtom:=by simp[sq];ring}
have j0:(∑ tup:Tuples,∑ i:Fin k,∑ l:Fin J,∑ q∈W.primeFactors,if (tup i l).1=q then wt tup else 0)<=((k*J*W.primeFactors.card:ℕ):ℝ)*maxAtom:=by{
have j1:(∑ tup:Tuples,∑ i:Fin k,∑ l:Fin J,∑ q∈W.primeFactors,if (tup i l).1=q then wt tup else 0)=∑ i:Fin k,∑ l:Fin J,∑ q∈W.primeFactors,∑ tup:Tuples,if (tup i l).1=q then wt tup else 0:=by
  rw[qo];refine q6 rfl fun i _=>?_;rw[qo];refine q6 rfl fun l _=>qo
rw[j1]
calc
  _ <=∑ _i:Fin k,∑ _l:Fin J,∑ _q∈W.primeFactors,maxAtom:=qc fun i _=>qc fun l _=>qc fun q _=>ht i l q
  _ = ((k*J*W.primeFactors.card:ℕ):ℝ)*maxAtom:=by simp;ring}
calc
  (∑ tup:Tuples,if ¬ goodTup tup then wt tup else 0)
      <= (∑ tup:Tuples,∑ i:Fin k,∑ l1:Fin J,∑ l2:Fin J,if l1≠l2/\(tup i l1).1=(tup i l2).1 then wt tup else 0)+(∑ tup:Tuples,∑ i:Fin k,∑ l:Fin J,∑ q∈W.primeFactors,if (tup i l).1=q then wt tup else 0):=by rw[<-zc];exact qc fun tup _=>u1 tup
  _ <=((k*J^2:ℕ):ℝ)*maxAtom+((k*J*W.primeFactors.card:ℕ):ℝ)*maxAtom:=
        by exact zb hz j0
  _ = ((k*J^2+k*J*W.primeFactors.card:ℕ):ℝ)*maxAtom:=by push_cast;ring}
lemma qhe {δ0:ℝ} (v:0< δ0) (z:δ0<=1) :∃ C:ℝ,0< C/\∀ {ι:Type*} (cells:Finset ι) (x:ℝ) (h S:ℕ)
   (G0:ι->MatResidue S h) (A B0:ℝ)
   (a1 b1 a2 b2 a3 b3 wt:ι->ℝ),
   let c:=δ0/100;let h1:=x^(-(c/5));let h3:=x^(-(c/10))
   16<=x->1<=h->(h:ℝ)<=2*x->
   1<=S->Squarefree S->S.Coprime h->
   2<=A->2<=B0->x^δ0<=A->x^δ0<=B0->(h:ℝ)< A*B0->
   (∀ i∈cells,1<=a1 i/\a1 i<=b1 i/\b1 i<=16/\b1 i-a1 i<=h1/\1<=a2 i/\a2 i<=b2 i/\b2 i<=16/\b2 i-a2 i<=h1/\0<=a3 i/\a3 i<=b3 i/\b3 i<=1/\b3 i-a3 i<=h3)->
   |(∑ i∈cells,wt i*(q5g h S (G0 i) A B0 (a1 i) (b1 i) (a2 i) (b2 i) (a3 i) (b3 i):ℝ))/(A*B0) - ∑ i∈cells,wt i*((b1 i-a1 i)*(b2 i-a2 i)*(b3 i-a3 i)*q0d h*(6/v4^2)/(q1j S:ℝ))|<=C*(∑ i∈cells,|wt i|)*((S:ℝ)^2*x^(-c)+h1^2*h3*x^(-(c/10))/(q1j S:ℝ)):=by
 obtain ⟨C,h0,h9⟩:=qhh v z;refine ⟨C,h0,?_⟩;intro ι cells x h S G0 A B0 a1 b1 a2 b2 a3 b3 wt c h1 h3 hx hh hh2x hS1 hSsf hSh hA hB0 hxA hxB hh_lt hcells;have l:0< A*B0:=by nlinarith
 have o :(∑ i∈cells,wt i*(q5g h S (G0 i) A B0 (a1 i) (b1 i) (a2 i) (b2 i) (a3 i) (b3 i):ℝ))/(A*B0) - (∑ i∈cells,wt i*((b1 i-a1 i)*(b2 i-a2 i)*(b3 i-a3 i)*q0d h*(6/v4^2)/(q1j S:ℝ)))=∑ i∈cells,(wt i/(A*B0))*((q5g h S (G0 i) A B0 (a1 i) (b1 i) (a2 i) (b2 i) (a3 i) (b3 i):ℝ) - A*B0*(b1 i-a1 i)*(b2 i-a2 i)*(b3 i-a3 i)*q0d h*(6/v4^2)/(q1j S:ℝ)):=by
  rw[ls,<-ym];refine q6 rfl fun i _=>?_;field_simp [l.ne']
 rw[o]
 calc
  |∑ i∈cells,_|
    <= ∑ i∈cells,|(wt i/(A*B0))*_|:=zv _ _
  _ <=∑ i∈cells,|wt i| * (C*((S:ℝ)^2*x^(-c)+h1^2*h3*x^(-(c/10))/(q1j S:ℝ))):=by{
refine qc fun i hi=>?_;obtain ⟨hb,h2,hf,h6,hd,h4,hg,h7,he,h5,hj,h8⟩:=hcells i hi
have ha:=h9 x h S (G0 i) A B0 (a1 i) (b1 i) (a2 i) (b2 i) (a3 i) (b3 i)
 hx hh hh2x hS1 hSsf hSh hA hB0 hxA hxB hh_lt
 hb h2 hf h6 hd h4 hg h7 he h5 hj h8
rw[gk,fu,wi l]
calc
 |wt i| / (A*B0)*|_|
  <= (|wt i| / (A*B0))*(C*(A*B0*(S:ℝ)^2*x^(-c)+A*B0*h1^2*h3*x^(-(c/10))/(q1j S:ℝ))):=q5 ha (yx (z9 _) l.le)
 _ = |wt i| * (C*((S:ℝ)^2*x^(-c)+h1^2*h3*x^(-(c/10))/(q1j S:ℝ))):=by field_simp [l.ne']}
  _ = C*(∑ i∈cells,|wt i|)*((S:ℝ)^2*x^(-c)+h1^2*h3*x^(-(c/10))/(q1j S:ℝ)):=by rw[<-vj];ring
lemma qje {S:Type*} [Fintype S]
  (μ:S->ℝ) (i:S->Prop) [DecidablePred i]
  (T:S->S->ℂ) (f:S->ℂ) :
  let Gf:S->ℂ:=fun s=>if i s then f s else 0;let Bf:S->ℂ:=fun s=>if i s then 0 else f s
  q2c μ f (q0k μ T f)-q2c μ f (q0k μ (qo4 i T) f)=q2c μ Bf (q0k μ T f)+q2c μ Gf (q0k μ T Bf):=by
 intro Gf Bf
 have l:q2c μ f (q0k μ (qo4 i T) f)=q2c μ Gf (q0k μ T Gf):=by
  unfold q2c q0k qo4 Gf;simp_rw[qd];refine q6 rfl fun s _=>q6 rfl fun t _=>?_
  by_cases hs:i s <;> by_cases o:i t <;> simp[hs,o]
 rw[l];unfold q2c q0k Gf Bf;simp_rw[qd];rw[<-ym,<-zc];refine q6 rfl fun s _=>?_;rw[<-ym,<-zc];refine q6 rfl fun t _=>?_
 by_cases hs:i s <;> by_cases o:i t <;> simp[hs,o]
end EquidistAndReconstruction
section Mod7Bridge
structure MinorOpConstructionData where
 PhysState:Type
 [fintypePhys:Fintype PhysState]
 [decEqPhys:DecidableEq PhysState]
 BaseV:Type
 [fintypeBaseV:Fintype BaseV]
 [decEqBaseV:DecidableEq BaseV]
 μ_phys:PhysState->ℝ
 hμ_phys:∀ s,0<=μ_phys s
 A_op:PhysState->PhysState->ℂ
 hA_selfAdj:qoo A_op=A_op
 projV:PhysState->BaseV
 cV:BaseV->ℂ
 adj:BaseV->Finset BaseV
 hadj_symm:∀ v v',v'∈adj v<->v∈adj v'
 deg:ℝ
 hdeg_nn:0<=deg
 hadj_card:∀ v,((adj v).card:ℝ)<=deg
 R_pow:ℕ
 hzero_path:∀ v v',v' ∉ adj v->q2c μ_phys (q1l μ_phys A_op (2^R_pow) (fun s=>if projV s=v then 1 else 0))
   (q1l μ_phys A_op (2^R_pow) (fun s=>if projV s=v' then 1 else 0))=0
 LifeState:Type
 [fintypeLife:Fintype LifeState]
 [decEqLife:DecidableEq LifeState]
 μ_life:LifeState->ℝ
 hμ_life:∀ s,0<=μ_life s
 nB:ℕ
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
 C_avg:ℝ
 sup_f:ℝ
 C_DY:ℝ
 C_f:ℝ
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
 hCavg:0<=C_avg
 hsup_f_nn:0<=sup_f
 hCDY:0<=C_DY
 hCf:0<=C_f
 hcV_le:∀ v,‖cV v‖<=sup_f
 h_small_q:C_atom*((nB:ℝ)^2)*Δ<=qb (-(lam1/2))
 h_half:qb (-(lam1/2))<=1/2
 h_κ0_hi:(C0*(2*((2^R_pow:ℕ):ℝ)*q3 L))/lam1<=(κ0:ℝ)
 hC0:2*(2*c_crude+E0+5)<=C0
 h_κ0_lo:1<=κ0->((κ0:ℝ)*(2*q3 (max (nB:ℝ) 1)+2*(c_crude+(E0+5))*q3 L))+q3 (κ0:ℝ)<=2*((2^R_pow:ℕ):ℝ)*q3 L
 E_unlink:Fin (2*2^R_pow)->LifeState->LifeState->ℂ
 E_link_raw:Fin (2*2^R_pow)->LifeState->LifeState->ℂ
 E_link_maj:Fin (2*2^R_pow)->LifeState->LifeState->ℂ
 h_unlink:∀ j,q0x μ_life (E_unlink j) (L^(-(E0+5))/3)
 h_link_raw:∀ j,q0x μ_life (E_link_raw j) (L^(-(E0+5))/3)
 h_link_maj:∀ j,q0x μ_life (E_link_maj j) (L^(-(E0+5))/3)
 Iterm:ws (Fin nB)->ℂ
 h_root_avg :
  |(∑ v:BaseV,q1k μ_phys (q1l μ_phys A_op (2^R_pow) (fun s=>if projV s=v then 1 else 0)))/(D*Y*M*N) - (∑ σ:ws (Fin nB),((Equiv.Perm.sign σ:ℤ):ℂ)*Iterm σ).re|<=C_avg*L^(-(2*((2^R_pow:ℕ):ℝ))*(E0+4))
 h_high:∀ σ:ws (Fin nB),‖Iterm σ‖<=L^(c_crude*(2*((2^R_pow:ℕ):ℝ)+1))*(C_atom*Δ)^(q0t σ)
 h_low:∀ σ:ws (Fin nB),q0t σ< κ0->‖Iterm σ‖<=C_low*L^(-((E0+5)*(2*((2^R_pow:ℕ):ℝ)))+2*(c_crude+(E0+5))*(q0t σ:ℝ))
 h_f_norm_le:q26 μ_phys (fun s=>cV (projV s))<=C_f*vq (D*Y*M*N)*L^(2*C_exp)
 h_sup_f_le:sup_f<=L^(2*C_exp)
 h_DY_rpow:(D*Y)^(1/(2*((2^R_pow:ℕ):ℝ)))<=C_DY
instance (d:MinorOpConstructionData):Fintype d.PhysState:=d.fintypePhys
instance (d:MinorOpConstructionData):DecidableEq d.PhysState:=d.decEqPhys
instance (d:MinorOpConstructionData):Fintype d.BaseV:=d.fintypeBaseV
instance (d:MinorOpConstructionData):DecidableEq d.BaseV:=d.decEqBaseV
instance (d:MinorOpConstructionData):Fintype d.LifeState:=d.fintypeLife
instance (d:MinorOpConstructionData):DecidableEq d.LifeState:=d.decEqLife
end Mod7Bridge
end
end GoldbachQuasiRh
