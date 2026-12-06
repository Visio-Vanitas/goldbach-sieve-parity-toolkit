import GoldbachChowlaUpstream.MoebiusShiftedPrimesLargeShift.Part04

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
open Finset Filter MeasureTheory ArithmeticFunction
open MathlibNt.AnalyticNumberTheory.LargeSieve.LiLiuPrereqFouvry
open scoped BigOperators Classical Topology ArithmeticFunction.Moebius
noncomputable section
def q0d (h:ℕ):ℝ:=∏ p∈h.primeFactors,(p:ℝ)/((p:ℝ)+1)
lemma qi4 (h:ℕ):0< q0d h:=by
 apply vp;intro p l;have i:(0:ℝ)<(p:ℝ):=wc.mpr (w5 l).pos;positivity
lemma q5x (h:ℕ):0<=q0d h:=(qi4 h).le
private lemma q9k {v:Type*} (s:Finset v) (f:v->ℝ)
  (l:∀ i∈s,0<=f i) (o:∀ i∈s,f i<=1):∏ i∈s,f i<=1:=by
 classical
 induction s using z5 with
 | empty=>simp
 | @insert a t hat ih=>
  rw[zm hat];have z:=l a (vo a t);have h2:=o a (vo a t);have h3:0<=∏ i∈t,f i:=zt fun i hi=>l i (qv hi)
  have h4:∏ i∈t,f i<=1:=ih (fun i hi=>l i (qv hi))
   (fun i hi=>o i (qv hi))
  nlinarith
private lemma qlj {ι:Type*} (s:Finset ι) (f g:ι->ℝ)
  (z:∀ i∈s,0<=f i) (o:∀ i∈s,f i<=g i):∏ i∈s,f i<=∏ i∈s,g i:=by
 classical
 induction s using z5 with
 | empty=>simp
 | @insert a t hat ih=>
  rw[zm hat,zm hat];have h1:=z a (vo a t);have l:=o a (vo a t);have h2:0<=∏ i∈t,f i:=zt fun i hi=>z i (qv hi)
  have v:∏ i∈t,f i<=∏ i∈t,g i:=ih (fun i hi=>z i (qv hi))
   (fun i hi=>o i (qv hi))
  exact ql l v h2 (h1.trans l)
lemma q6i (h:ℕ):q0d h<=1:=by{
apply q9k
. intro p l;have i:(0:ℝ)<(p:ℝ):=wc.mpr (w5 l).pos;positivity
. intro p l
  have i:(0:ℝ)<(p:ℝ):=wc.mpr (w5 l).pos;rw[gm (by linarith)]
  linarith}
def q1j (S:ℕ):ℕ:=∏ p∈S.primeFactors,p*(p^2-1)
lemma qc6 (S:ℕ):0< q1j S:=by
 apply vp;intro p i;have l:2<=p:=(w5 i).two_le;have o:4<=p^2:=by nlinarith
 have v:1<=p^2-1:=by omega
 positivity
lemma q70 {S:ℕ} (hS:Squarefree S) (_hS0:S≠0) :(∏ p∈S.primeFactors,p)=S:=ud hS
lemma qmr {S:ℕ} (hS:Squarefree S) (o:S≠0) :(q1j S:ℝ)=(S:ℝ)^3*∏ p∈S.primeFactors,(1-((p:ℝ)^2)⁻¹):=by
 unfold q1j;rw[d4];have i:(S:ℝ)=∏ p∈S.primeFactors,(p:ℝ):=by rw[<-d4,q70 hS o]
 rw[i,<-p8,<-zi];apply vx rfl;intro p z;have h1:2<=p:=(w5 z).two_le;have l:(0:ℝ)<(p:ℝ):=by exact_mod_cast (w5 z).pos
 have v:1<=p^2:=by nlinarith
 rw[zj,di v,kj,b8];field_simp [l.ne']
lemma qe6 (P:Finset ℕ) (l:∀ p∈P,vm p) :0< ∏ p∈P,(1-((p:ℝ)^2)⁻¹):=by{
apply vp;intro p o;have v:(2:ℝ)<=(p:ℝ):=by exact_mod_cast (l p o).two_le
have z:(4:ℝ)<=(p:ℝ)^2:=by nlinarith
have i:((p:ℝ)^2)⁻¹<=(1/4:ℝ):=by
 rw[l9 (by positivity) (by norm_num)]
 linarith
linarith}
private lemma qg0 {u:ℕ} (hu:u≠0) {T:Finset ℕ}
  (hT:T⊆u.primeFactors):(∏ p∈T,p)∈u.divisors:=by
 rw[ww];refine ⟨?_,hu⟩
 induction T using z5 with
 | empty=>simp
 | @insert p s hps ih=>
  have l:p∈u.primeFactors:=hT (vo p s);have o:s⊆u.primeFactors:=fun q hq=>hT (qv hq);have i:vm p:=w5 l;have z:p ∣ u:=bq l;have h0:(∏ q∈s,q) ∣ u:=ih o
  have h1:qy p (∏ q∈s,q):=by
   refine n7 fun q hq=>?_;have v:vm q:=w5 (o hq);have h2:p≠q:=fun h=>hps (h ▸ hq);exact (i.coprime_iff_not_dvd).mpr (fun hd=>h2 ((v.dvd_iff_eq i.ne_one).mp hd).symm)
  rw[zm hps];exact h1.mul_dvd_of_dvd_of_dvd z h0
private lemma q8e {T:Finset ℕ} (l:∀ p∈T,vm p) :(∏ p∈T,p).primeFactors=T:=by{
induction T using z5 with
| empty=>simp
| @insert p s hps ih=>
 have o:vm p:=l p (vo p s);have hs:∀ q∈s,vm q:=fun q hq=>l q (qv hq)
 have i:(∏ q∈s,q)≠0:=by
  apply sp.mpr;intro q hq;exact (hs q hq).ne_zero
 rw[zm hps,ts o.ne_zero i,o.primeFactors,ih hs];ext q;simp[wz]}
private lemma qho {T:Finset ℕ} (z:∀ p∈T,vm p) :Squarefree (∏ p∈T,p):=by{
induction T using z5 with
| empty=>simp
| @insert p s hps ih=>
 have v:vm p:=z p (vo p s);have hs:∀ q∈s,vm q:=fun q hq=>z q (qv hq)
 have l:qy p (∏ q∈s,q):=by
  refine n7 fun q hq=>?_;have i:=hs q hq;have o:p≠q:=fun h=>hps (h ▸ hq);exact (v.coprime_iff_not_dvd).mpr (fun hd=>o ((i.dvd_iff_eq v.ne_one).mp hd).symm)
 rw[zm hps];exact (tc l).mpr ⟨v.squarefree,ih hs⟩}
private lemma qjw {T:Finset ℕ} (z:∀ p∈T,vm p) :((μ (∏ p∈T,p):ℤ):ℝ)=(-1:ℝ)^T.card:=by{
induction T using z5 with
| empty=>simp
| @insert p s hps ih=>
 have v:vm p:=z p (vo p s);have hs:∀ q∈s,vm q:=fun q hq=>z q (qv hq)
 have l:qy p (∏ q∈s,q):=by
  refine n7 fun q hq=>?_;have i:=hs q hq;have o:p≠q:=fun h=>hps (h ▸ hq);exact (v.coprime_iff_not_dvd).mpr (fun hd=>o ((i.dvd_iff_eq v.ne_one).mp hd).symm)
 rw[zm hps,fy hps,ArithmeticFunction.isMultiplicative_moebius.map_mul_of_coprime l,ArithmeticFunction.moebius_apply_prime v,rc,po,Int.cast_one,ih hs,pow_succ']}
lemma qac {u:ℕ} (hu:u≠0) (P:Finset ℕ)
   (hP:P⊆u.primeFactors) :
   (∑ d∈u.divisors.filter (fun d=>d.primeFactors⊆P),((μ d:ℤ):ℝ)/(d:ℝ))=∏ p∈P,(1-(p:ℝ)⁻¹):=by
 have i:∀ p∈P,vm p:=fun p hp=>w5 (hP hp)
 have h3:∏ p∈P,(1-(p:ℝ)⁻¹)=∑ T∈P.powerset,∏ p∈T,(-(p:ℝ)⁻¹):=by{
have h1:∀ p∈P,(1-(p:ℝ)⁻¹)=(-(p:ℝ)⁻¹)+1:=fun p _=>by ring
rw[vx rfl h1,Finset.prod_add];simp only[mb,wh]}
 rw[h3];let Ssf:=u.divisors.filter (fun d=>d.primeFactors⊆P/\Squarefree d)
 have h0 :(∑ d∈u.divisors.filter (fun d=>d.primeFactors⊆P),((μ d:ℤ):ℝ)/(d:ℝ))=∑ d∈Ssf,((μ d:ℤ):ℝ)/(d:ℝ):=by{
symm;apply bj
. intro d o;simp only[Ssf,q4] at o ⊢;exact ⟨o.1,o.2.1⟩
. intro d o v;simp only[Ssf,q4] at o v;have h5:¬ Squarefree d:=fun h=>v ⟨o.1,o.2,h⟩;rw[xs h5];simp}
 rw[h0];symm;refine cu (fun T _=>∏ p∈T,p) ?_ ?_ ?_ ?_
 . intro T hT;have z:T⊆P:=sj.mp hT;have l:∀ p∈T,vm p:=fun p hp=>i p (z hp);simp only[Ssf,q4];refine ⟨qg0 hu (z.trans hP),?_,qho l⟩;rw[q8e l];exact z
 . intro T1 hT1 T2 hT2 heq;have h1:=q8e (fun p hp=>i p (sj.mp hT1 hp));have h2:=q8e (fun p hp=>i p (sj.mp hT2 hp));rw[<-h1,<-h2,heq]
 . intro d o;simp only[Ssf,q4] at o;have h7:d≠0:=(ww.mp o.1).2 |> fun _=>t9 (rr (ww.mp o.1).1 (z6 hu));refine ⟨d.primeFactors,sj.mpr o.2.1,?_⟩;exact q70 o.2.2 h7
 {
intro T hT;have l:∀ p∈T,vm p:=fun p hp=>i p (sj.mp hT hp);rw[qjw l,d4,z7,<-bk]
have h4:(∏ p∈T,(-(p:ℝ)⁻¹))=(-1:ℝ)^T.card*∏ p∈T,(p:ℝ)⁻¹:=by
 have : ∀ p∈T,-(p:ℝ)⁻¹=(-1:ℝ)*(p:ℝ)⁻¹:=fun p _=>by ring
 rw[vx rfl this,zi,zr]
exact h4}
lemma qf5 {u M:ℕ} (hu:u≠0) (_hM:M≠0) :(∑ d∈u.divisors.filter (fun d=>d.Coprime M),((μ d:ℤ):ℝ)/(d:ℝ))=∏ p∈u.primeFactors.filter (fun p=>¬ p ∣ M),(1-(p:ℝ)⁻¹):=by
 have h0:u.primeFactors.filter (fun p=>¬ p ∣ M)⊆u.primeFactors:=zp _ _;rw[<-qac hu _ h0];apply q6 _ (fun _ _=>rfl);ext d;simp only[q4,ww];constructor
 . rintro ⟨⟨hd_dvd,_⟩,hcop⟩;refine ⟨⟨hd_dvd,hu⟩,?_⟩;intro p hp;have i:=w5 hp;have l:=bq hp;simp only[q4];refine ⟨gu.mpr ⟨i,l.trans hd_dvd,hu⟩,?_⟩;intro z;have o:p ∣ 1:=hcop.gcd_eq_one ▸ bo l z;exact i.not_dvd_one o
 . rintro ⟨⟨hd_dvd,_⟩,hpf⟩;refine ⟨⟨hd_dvd,hu⟩,?_⟩;refine ce fun p hp hpd hpM=>?_;have v:p∈d.primeFactors:=gu.mpr ⟨hp,hpd,t9 (rr hd_dvd (z6 hu))⟩;exact (q4.mp (hpf v)).2 hpM
lemma qi7 {u S:ℕ} (hu:u≠0) (_hS:Squarefree S) (_hb:S≠0) :((u*u.gcd S).totient:ℝ)/((u:ℝ)*((u.gcd S).totient:ℝ))=∏ p∈u.primeFactors.filter (fun p=>¬ p ∣ S),(1-(p:ℝ)⁻¹):=by{
set S1:=u.gcd S;have i:0< S1:=df S (z6 hu);have l:S1≠0:=i.ne';have h9:u*S1≠0:=gw hu l
have h3:(u*S1).primeFactors=u.primeFactors:=by
 rw[ts hu l];ext p;simp only[bp,or_iff_left_iff_imp];intro hp
 exact gu.mpr
  ⟨w5 hp,(bq hp).trans (g5 u S),hu⟩
have h2:S1.primeFactors=u.primeFactors.filter (fun p=>p ∣ S):=by
 ext p;simp only[q4,gu];constructor
 . rintro ⟨hp,hpS1,_⟩;exact ⟨⟨hp,hpS1.trans (g5 u S),hu⟩,hpS1.trans (yp u S)⟩
 . rintro ⟨⟨hp,hpu,_⟩,hpS⟩;exact ⟨hp,bo hpu hpS,l⟩
have v:((u*S1).totient:ℝ)=((u*S1:ℕ):ℝ)*∏ p∈u.primeFactors,(1-(p:ℝ)⁻¹):=by
 have hq:=qt (fun x:ℚ=>(x:ℝ)) (x4 (u*S1));rw[h3] at hq;simpa[Rat.cast_mul,j6,Rat.cast_sub,jg] using hq
have h0:(S1.totient:ℝ)=(S1:ℝ)*∏ p∈u.primeFactors.filter (fun p=>p ∣ S),(1-(p:ℝ)⁻¹):=by
 have hq:=qt (fun x:ℚ=>(x:ℝ)) (x4 S1);rw[h2] at hq;simpa[Rat.cast_mul,j6,Rat.cast_sub,jg] using hq
have h4:=(fs u.primeFactors (fun p=>p ∣ S) (fun p=>(1-(p:ℝ)⁻¹))).symm;have h1:(0:ℝ)<(S1.totient:ℝ):=wc.mpr (m6.mpr i);have h5:(0:ℝ)<(u:ℝ):=wc.mpr (z6 hu);have o:(0:ℝ)<(S1:ℝ):=wc.mpr i
have z:0< ∏ p∈u.primeFactors.filter (fun p=>p ∣ S),(1-(p:ℝ)⁻¹):=by{
apply vp;intro p hp
have hd:(2:ℝ)<=(p:ℝ):=
 by exact_mod_cast (w5 (q4.mp hp).1).two_le
have ha:(p:ℝ)⁻¹<=(1/2:ℝ):=by
 rw[l9 (by linarith) (by norm_num)]
 linarith
linarith}
rw[v,h0,h4,zj];field_simp [h5.ne',o.ne',z.ne']}
lemma q7v:Summable (fun n:ℕ=>((n:ℝ)^2)⁻¹):=by
 simp
lemma qmu:(∑' n:ℕ,((n:ℝ)^2)⁻¹)=v4^2/6:=by simpa[de] using hasSum_zeta_two.tsum_eq
lemma qfr (P:Finset ℕ) :Summable (fun n:ℕ=>if ∀ p∈P,¬ p ∣ n then ((n:ℝ)^2)⁻¹ else 0):=by
 apply Summable.of_nonneg_of_le
 . intro n;split_ifs <;> positivity
 . intro n;split_ifs <;> [exact zo;positivity]
 . exact q7v
lemma qke (P:Finset ℕ) (hP:∀ p∈P,vm p) :(∑' n:ℕ,if ∀ p∈P,¬ p ∣ n then ((n:ℝ)^2)⁻¹ else 0)=(∏ p∈P,(1-((p:ℝ)^2)⁻¹))*(v4^2/6):=by{
induction P using z5 with
| empty=>
 simp[qmu]
| @insert p s hps ih=>
 have hp:vm p:=hP p (vo p s);have hs:∀ q∈s,vm q:=fun q hq=>hP q (qv hq);let f:ℕ->ℝ:=fun n=>if ∀ q∈s,¬ q ∣ n then ((n:ℝ)^2)⁻¹ else 0;let v:ℕ->ℝ:=fun n=>if ∀ q∈insert p s,¬ q ∣ n then ((n:ℝ)^2)⁻¹ else 0;let i:ℕ->ℝ:=fun n=>if p ∣ n then f n else 0;have hb:Summable f:=qfr s;have h2:Summable v:=qfr (insert p s)
 have h1:Summable i:=by{
apply Summable.of_nonneg_of_le
. intro n;dsimp only[i,f];split_ifs <;> positivity
. intro n;dsimp only[i,f];split_ifs <;> [exact zo;positivity;positivity]
. exact q7v}
 have h4:∀ n:ℕ,f n=v n+i n:=by{
intro n;dsimp only[f,v,i]
by_cases z:p ∣ n
. have h8:¬ (∀ q∈insert p s,¬ q ∣ n):=fun h=>h p (vo p s) z;simp[z]
. have heq:(∀ q∈insert p s,¬ q ∣ n)<->(∀ q∈s,¬ q ∣ n):=by
    constructor
    . intro h q hq;exact h q (qv hq)
    {
intro h q hq
rcases wz.mp hq with rfl | hqs
. exact z
. exact h q hqs}
  simp[z]}
 have he:(∑' n,f n)=(∑' n,v n)+(∑' n,i n):=by
  rw[<-h2.tsum_add h1];exact tsum_congr h4
 have ha:(∑' n,i n)=((p:ℝ)^2)⁻¹*(∑' k,f k):=by{
rw[<-tsum_mul_left];have h7:Function.Injective (fun k:ℕ=>p*k):=fun a b hab=>yc hp.pos hab
have o:(∑' n,i n)=∑' k,i (p*k):=by{
symm;apply Function.Injective.tsum_eq h7;intro n hn;dsimp only[i] at hn
by_cases z:p ∣ n
. obtain ⟨k,rfl⟩:=z;exact ⟨k,rfl⟩
. simp[z] at hn}
rw[o];apply tsum_congr;intro k;dsimp only[i,f];have h6:p ∣ p*k:=v6 p k
have h0:(∀ q∈s,¬ q ∣ p*k)<->(∀ q∈s,¬ q ∣ k):=by{
constructor
. intro h q hq h5;exact h q hq (h5.trans (gz k p))
. intro h q hq h9;have l:=hs q hq
  rcases l.dvd_mul.mp h9 with hqp | h5
  . have h3:q=p:=((hp.dvd_iff_eq l.ne_one).mp hqp).symm;exact hps (h3 ▸ hq)
  . exact h q hq h5}
simp only[h6,ite_true,h0]
split_ifs
. rw[zj,b6,mul_inv]
. simp}
 rw[zm hps,w8,<-ih hs];change (∑' n,v n)=(1-((p:ℝ)^2)⁻¹)*(∑' n,f n);linarith}
private lemma qd5 {n M:ℕ} (hM:M≠0) :n.Coprime M<->∀ p∈M.primeFactors,¬ p ∣ n:=by
 constructor
 . intro v p hp o;have i:=w5 hp;have z:=bq hp;exact i.not_dvd_one (v.gcd_eq_one ▸ bo o z)
 . intro l;refine ce fun p hp o hpM=>?_;exact l p (gu.mpr ⟨hp,hpM,hM⟩) o
lemma qo3 {M:ℕ} (hM:M≠0) :(∑' n:ℕ,if n.Coprime M then ((n:ℝ)^2)⁻¹ else 0)=(∏ p∈M.primeFactors,(1-((p:ℝ)^2)⁻¹))*(v4^2/6):=by
 rw[<-qke M.primeFactors (fun p hp=>w5 hp)];exact tsum_congr fun n=>by simp[qd5 hM]
lemma qad (M:ℕ) :Summable (fun n:ℕ=>if n.Coprime M then ((μ n:ℤ):ℝ)/(n:ℝ)^2 else 0):=by{
apply Summable.of_norm_bounded (g:=fun n:ℕ=>((n:ℝ)^2)⁻¹) q7v;intro n
split_ifs
. rw[vb,fu,vz (z4 (n:ℝ)),z7]
  have i:|((μ n:ℤ):ℝ)|<=1:=by
   have h:=yh (n:=n);exact_mod_cast h
  nlinarith [fl.mpr (z4 (n:ℝ))]
. simp}
private lemma qel {a b:ℕ} (ha:1<=a) :(∑ n∈q8 a b,((n:ℝ)^2)⁻¹)<=2/(a:ℝ):=by{
by_cases h6:b<=a
. have h3:q8 a b=∅:=Finset.Ioc_eq_empty (by omega)
  rw[h3,fc];positivity
. have h7:a< b:=by omega
  have h0 :(∑ n∈q8 a b,((n:ℝ)^2)⁻¹)<=∑ n∈q8 a b,(((n-1:ℕ):ℝ)⁻¹ - (n:ℝ)⁻¹):=by{
apply qc;intro n hn;have h8:1< n:=(by have:=(qr.mp hn).1;omega);have l:(0:ℝ)<(n:ℝ):=by exact_mod_cast (by omega:0< n)
have h1:(0:ℝ)<((n-1:ℕ):ℝ):=by exact_mod_cast (by omega:0< n-1)
have z:((n-1:ℕ):ℝ)=(n:ℝ)-1:=di (by omega)
rw[z]
have o:((n:ℝ)-1)⁻¹ - (n:ℝ)⁻¹=((n:ℝ)*((n:ℝ)-1))⁻¹:=by
 field_simp [l.ne',(show (n:ℝ)-1≠0 by linarith)]
 ring
rw[o];apply inv_anti₀ (b9 l (by linarith))
nlinarith}
  have i :(∑ n∈q8 a b,(((n-1:ℕ):ℝ)⁻¹ - (n:ℝ)⁻¹))=(a:ℝ)⁻¹ - (b:ℝ)⁻¹:=by{
have h2 :(∑ n∈q8 a b,(((n-1:ℕ):ℝ)⁻¹ - (n:ℝ)⁻¹))=∑ k∈qi (b-a),(((a+k:ℕ):ℝ)⁻¹ - (((a+k)+1:ℕ):ℝ)⁻¹):=by{
symm;refine cu (fun k _=>a+k+1) ?_ ?_ ?_ ?_
. intro k hk;simp only[vv] at hk;simp only[qr];omega
. intro k1 _ k2 _ h;omega
. intro n hn;simp only[qr] at hn;exact ⟨n-a-1,vv.mpr (by omega),by omega⟩
. intro k _;simp[]}
rw[h2];have o:=jp (fun k=>((a+k:ℕ):ℝ)⁻¹) (b-a);simpa[Nat.add_zero,show a+(b-a)=b by omega,p6] using o}
  have v:(0:ℝ)<(a:ℝ):=by exact_mod_cast ha
  calc
   (∑ n∈q8 a b,((n:ℝ)^2)⁻¹)<=(a:ℝ)⁻¹ - (b:ℝ)⁻¹:=h0.trans_eq i
   _ <=(a:ℝ)⁻¹:=by linarith [fl.mpr (qf (α:=ℝ) b)]
   _ <=2/(a:ℝ):=by rw[z7];nlinarith [jn.mpr v]}
lemma qi8 {M:ℕ} (hM:M≠0) :(∑' n:ℕ,if n.Coprime M then ((μ n:ℤ):ℝ)/(n:ℝ)^2 else 0)=(6/v4^2)*(∏ p∈M.primeFactors,(1-((p:ℝ)^2)⁻¹))⁻¹:=by{
let f:ℕ->ℝ:=fun n=>if n.Coprime M then ((μ n:ℤ):ℝ)/(n:ℝ)^2 else 0;let g:ℕ->ℝ:=fun n=>if n.Coprime M then ((n:ℝ)^2)⁻¹ else 0;have hl:Summable f:=qad M
have ho:Summable g:=by
 apply Summable.of_nonneg_of_le
 . intro n;dsimp only[g];split_ifs <;> positivity
 . intro n;dsimp only[g];split_ifs <;> [exact zo;positivity]
 . exact q7v
have i:(∑' n,f n)*(∑' m,g m)=1:=by{
have vu:Tendsto (fun N:ℕ=>∑ n∈qi (N+1),f n) atTop (nhds (∑' n,f n)):=(hl.hasSum.tendsto_sum_nat).comp (tendsto_add_atTop_nat 1);have vw:Tendsto (fun N:ℕ=>∑ m∈qi (N+1),g m) atTop (nhds (∑' m,g m)):=(ho.hasSum.tendsto_sum_nat).comp (tendsto_add_atTop_nat 1)
have k0:Tendsto (fun N:ℕ=>(∑ n∈qi (N+1),f n)*(∑ m∈qi (N+1),g m))
  atTop (nhds ((∑' n,f n)*(∑' m,g m))):=vu.mul vw
have up:Tendsto (fun N:ℕ=>(∑ n∈qi (N+1),f n)*(∑ m∈qi (N+1),g m))
  atTop (nhds (1:ℝ)):=by
 rw[Metric.tendsto_atTop];intro ε w0;have wt:(0:ℝ)< v4^2/6:=(by positivity);obtain ⟨K,hK⟩:=exists_nat_gt (16*(v4^2/6)/ε);refine ⟨(max K 1)^2,fun N hN=>?_⟩;have j1:1<=(max K 1)^2:=(by have:=vf K 1;nlinarith);have hN1:1<=N:=j1.trans hN;have hy:max K 1<=Nat.sqrt N:=Nat.le_sqrt.mpr (by simpa[sq] using hN)
 have hw:1<=Nat.sqrt N:=c9 (vf K 1) hy;have v3:f 0=0:=(by simp[f]);have vc:g 0=0:=(by simp[g])
 have vs:(∑ n∈qi (N+1),f n)=∑ n∈q9 1 N,f n:=by
  rw[xv _ (by omega:0< N+1),v3,m7]
  rfl
 have vt:(∑ m∈qi (N+1),g m)=∑ m∈q9 1 N,g m:=by
  rw[xv _ (by omega:0< N+1),vc,m7]
  rfl
 rw[Real.dist_eq,vs,vt,ic,<-Finset.sum_product'];let P_le:=(q9 1 N ×ˢ q9 1 N).filter (fun p=>p.1*p.2<=N);let P_gt:=(q9 1 N ×ˢ q9 1 N).filter (fun p=>¬ (p.1*p.2<=N));rw[<-bw (q9 1 N ×ˢ q9 1 N) (fun p:ℕ × ℕ=>p.1*p.2<=N)]
 have v:(∑ p∈P_le,f p.1*g p.2)=1:=by{
have hn :(∑ p∈P_le,f p.1*g p.2)=∑ k∈q9 1 N,∑ d∈k.divisors,f d*g (k/d):=by{
rw[rx];symm;refine cu (fun kd _=>(kd.2,kd.1/kd.2)) ?_ ?_ ?_ ?_
. intro kd u2;simp only[d8,qk,ww] at u2
  rcases u2 with ⟨⟨hk1,hkN⟩,⟨hd_dvd,hk0⟩⟩
  have z:0< kd.2:=rr hd_dvd (by omega)
  have ht:0< kd.1/kd.2:=dy (g6 (by omega) hd_dvd) z
  have l:kd.2*(kd.1/kd.2)=kd.1:=vd hd_dvd;simp only[P_le,q4,v9,qk]
  exact ⟨⟨⟨z,(g6 (by omega) hd_dvd).trans hkN⟩,
   ⟨ht,(fp _ _).trans hkN⟩⟩,by omega⟩
. rintro ⟨a1,a2⟩ ha ⟨b1,b2⟩ hb heq;simp only[d8,qk,ww] at ha hb;simp only[Prod.mk.injEq] at heq;have hf:a2*(a1/a2)=a1:=vd ha.2.1;have hg:b2*(b1/b2)=b1:=vd hb.2.1;have h4:a1=b1:=(by rw[<-hf,<-hg,heq.2,heq.1]);exact Sigma.ext h4 (by subst h4;simp[heq.1])
. intro p hp;simp only[P_le,q4,v9,qk] at hp;refine ⟨⟨p.1*p.2,p.1⟩,?_,?_⟩
  . simp only[d8,qk,ww];exact ⟨⟨yf hp.1.1.1 hp.1.2.1,hp.2⟩,⟨v6 p.1 p.2,(yf hp.1.1.1 hp.1.2.1).ne'⟩⟩
  . exact yk rfl (fd p.2 hp.1.1.1)
. intro kd _;rfl}
rw[hn]
have hq:∀ k∈q9 1 N,(∑ d∈k.divisors,f d*g (k/d))=if k=1 then (1:ℝ) else 0:=by{
intro k hk;have hk1:1<=k:=(qk.mp hk).1
by_cases o:k.Coprime M
. have jt:∀ d∈k.divisors,f d*g (k/d)=((k:ℝ)^2)⁻¹*((μ d:ℤ):ℝ):=by
   intro d hd;have hd_dvd:d ∣ k:=(ww.mp hd).1;have hr:k/d ∣ k:=k4 hd_dvd;have v1:d.Coprime M:=o.coprime_dvd_left hd_dvd;have vi:(k/d).Coprime M:=o.coprime_dvd_left hr;have l:(d:ℝ)*((k/d:ℕ):ℝ)=(k:ℝ):=(by exact_mod_cast vd hd_dvd);dsimp only[f,g];rw[v8 v1,v8 vi,z7,wy ((μ d:ℤ):ℝ),w8,wy ((μ d:ℤ):ℝ),<-w8,<-mul_inv,<-b6,l]
  rw[q6 rfl jt,<-qd]
  have h6:(∑ d∈k.divisors,((μ d:ℤ):ℝ))=if k=1 then 1 else 0:=by{
have hz:((μ:ArithmeticFunction ℤ)*↑zeta) k=∑ d∈k.divisors,μ d:=et
have h1:=qt (fun F:ArithmeticFunction ℤ=>F k)
 ej
rw[hz] at h1;have j2:(∑ d∈k.divisors,((μ d:ℤ):ℝ))=(((1:ArithmeticFunction ℤ) k:ℤ):ℝ):=(by exact_mod_cast h1);rw[j2]
by_cases h5:k=1
. simp[h5]
. simp[h5,ArithmeticFunction.one_apply_ne h5]}
  rw[h6]
  split_ifs with h5
  . simp[h5]
  . simp
. have u3:k≠1:=fun h=>o (h ▸ eo M);rw[qu u3];apply qx;intro d hd;have hd_dvd:d ∣ k:=(ww.mp hd).1;have l:d*(k/d)=k:=vd hd_dvd
  have h0:¬ (d.Coprime M/\(k/d).Coprime M):=by
   rintro ⟨h1,h2⟩;exact o (l ▸ h1.mul_left h2)
  by_cases h1:d.Coprime M
  . have h2:¬ (k/d).Coprime M:=fun h2=>h0 ⟨h1,h2⟩;simp[g,h2]
  . simp[f,h1]}
rw[q6 rfl hq,rk (q9 1 N) 1];simp[qk,hN1]}
 rw[v,sk]
 have js:|∑ p∈P_gt,f p.1*g p.2|<=4*(v4^2/6)/(Nat.sqrt N:ℝ):=by{
have ug:P_gt ⊆
   (q8 (Nat.sqrt N) N ×ˢ q9 1 N) ∪
   (q9 1 N ×ˢ q8 (Nat.sqrt N) N):=by
 intro p hp;simp only[P_gt,q4,v9,qk] at hp
 rcases hp with ⟨⟨⟨h1a,h1b⟩,⟨h2a,h2b⟩⟩,hgt⟩
 simp only[bp,v9,qr,qk]
 by_cases h1:Nat.sqrt N< p.1
 . exact Or.inl ⟨⟨h1,h1b⟩,⟨h2a,h2b⟩⟩
 {
have k1:p.1<=Nat.sqrt N:=xa h1
have k2:Nat.sqrt N< p.2:=by
 by_contra h2;have u1:p.2<=Nat.sqrt N:=xa h2;have l:p.1*p.2<=Nat.sqrt N*Nat.sqrt N:=mw k1 u1;have wv:Nat.sqrt N*Nat.sqrt N<=N:=Nat.sqrt_le N;omega
exact Or.inr ⟨⟨h1a,h1b⟩,⟨k2,h2b⟩⟩}
have hm:∀ p:ℕ × ℕ,|f p.1*g p.2|<=((p.1:ℝ)^2)⁻¹*((p.2:ℝ)^2)⁻¹:=by{
intro p;rw[gk]
have jb:|f p.1|<=((p.1:ℝ)^2)⁻¹:=by{
dsimp only[f];split_ifs
. rw[fu,vz (z4 (p.1:ℝ)),z7];have w2:|((μ p.1:ℤ):ℝ)|<=1:=(by exact_mod_cast yh (n:=p.1));nlinarith [fl.mpr (z4 (p.1:ℝ))]
. simp}
have ji:|g p.2|<=((p.2:ℝ)^2)⁻¹:=by{
dsimp only[g];split_ifs
. rw[vz (by positivity)]
. simp}
exact ql jb ji (z9 _) (by positivity)}
have va:(∑ n∈q9 1 N,((n:ℝ)^2)⁻¹)<=v4^2/6:=by
 rw[<-qmu];exact q7v.sum_le_tsum (q9 1 N) (fun _ _=>by positivity)
have j0:(∑ n∈q8 (Nat.sqrt N) N,((n:ℝ)^2)⁻¹)<=2/(Nat.sqrt N:ℝ):=qel hw
calc
 |∑ p∈P_gt,f p.1*g p.2|
   <= ∑ p∈P_gt,|f p.1*g p.2|:=zv _ _
 _ <=∑ p∈P_gt,((p.1:ℝ)^2)⁻¹*((p.2:ℝ)^2)⁻¹:=qc fun p _=>hm p
 _ <=∑ p∈(q8 (Nat.sqrt N) N ×ˢ q9 1 N) ∪
     (q9 1 N ×ˢ q8 (Nat.sqrt N) N),
     ((p.1:ℝ)^2)⁻¹*((p.2:ℝ)^2)⁻¹:=
    wu ug (fun _ _ _=>by positivity)
 _ <=(∑ p∈q8 (Nat.sqrt N) N ×ˢ q9 1 N,((p.1:ℝ)^2)⁻¹*((p.2:ℝ)^2)⁻¹)+(∑ p∈q9 1 N ×ˢ q8 (Nat.sqrt N) N,((p.1:ℝ)^2)⁻¹*((p.2:ℝ)^2)⁻¹):=by{
have hu:=Finset.sum_union_inter
 (s₁:=q8 (Nat.sqrt N) N ×ˢ q9 1 N)
 (s₂:=q9 1 N ×ˢ q8 (Nat.sqrt N) N)
 (f:=fun p:ℕ × ℕ=>((p.1:ℝ)^2)⁻¹*((p.2:ℝ)^2)⁻¹)
have hi:0<=∑ p∈(q8 (Nat.sqrt N) N ×ˢ q9 1 N) ∩
  (q9 1 N ×ˢ q8 (Nat.sqrt N) N),
  ((p.1:ℝ)^2)⁻¹*((p.2:ℝ)^2)⁻¹:=
 qw fun _ _=>by positivity
linarith}
 _ = (∑ n∈q8 (Nat.sqrt N) N,((n:ℝ)^2)⁻¹)*(∑ m∈q9 1 N,((m:ℝ)^2)⁻¹)+(∑ n∈q9 1 N,((n:ℝ)^2)⁻¹)*(∑ m∈q8 (Nat.sqrt N) N,((m:ℝ)^2)⁻¹):=by rw[y4,ic,y4,ic]
 _ <=(2/(Nat.sqrt N:ℝ))*(v4^2/6)+(v4^2/6)*(2/(Nat.sqrt N:ℝ)):=by gcongr
 _ = 4*(v4^2/6)/(Nat.sqrt N:ℝ):=by ring}
 have h9:(0:ℝ)<(Nat.sqrt N:ℝ):=by exact_mod_cast hw
 have hv:16*(v4^2/6)/ε<(Nat.sqrt N:ℝ):=
  y6 hK (by exact_mod_cast (c9 (vk K 1) hy))
 have hj:4*(v4^2/6)/(Nat.sqrt N:ℝ)< ε:=by
  rw[ma h9];have l:=(ma w0).mp hv;nlinarith
 exact js.trans_lt hj
exact tendsto_nhds_unique k0 up}
rw[qo3 hM] at i;have h8:(0:ℝ)< v4^2/6:=by positivity
have h7:0< ∏ p∈M.primeFactors,(1-((p:ℝ)^2)⁻¹):=qe6 M.primeFactors (fun p hp=>w5 hp);have ja:(∏ p∈M.primeFactors,(1-((p:ℝ)^2)⁻¹))*(v4^2/6)≠0:=(b9 h7 h8).ne';have uf:(∑' n,f n)=((∏ p∈M.primeFactors,(1-((p:ℝ)^2)⁻¹))*(v4^2/6))⁻¹:=eq_inv_of_mul_eq_one_left i;rw[show (∑' n:ℕ,if n.Coprime M then ((μ n:ℤ):ℝ)/(n:ℝ)^2 else 0)=∑' n,f n from rfl,uf,mul_inv,inv_div];ring}
lemma qf6 (M R:ℕ) (hR:1<=R) :
  |(∑ n∈q9 1 R with n.Coprime M,((μ n:ℤ):ℝ)/(n:ℝ)^2) - (∑' n:ℕ,if n.Coprime M then ((μ n:ℤ):ℝ)/(n:ℝ)^2 else 0)|<=2/(R:ℝ):=by
 let f:ℕ->ℝ:=fun n=>if n.Coprime M then ((μ n:ℤ):ℝ)/(n:ℝ)^2 else 0;have v:Summable f:=qad M;have h4:f 0=0:=by simp[f]
 have h0:(∑ n∈q9 1 R with n.Coprime M,((μ n:ℤ):ℝ)/(n:ℝ)^2)=∑ n∈qi (R+1),f n:=by
  rw[xv _ (by omega:0< R+1),h4,m7]
  rw[show bz 1 (R+1)=q9 1 R from rfl];rw[wb]
 rw[h0];have h3:=v.sum_add_tsum_nat_add (R+1);have h1:(∑ n∈qi (R+1),f n)-(∑' n,f n)=-(∑' n,f (n+(R+1))):=by linarith
 rw[h1,mi];have l:Summable (fun n:ℕ=>f (n+(R+1))):=(summable_nat_add_iff (R+1)).mpr v;have i:Summable (fun n:ℕ=>(((n+(R+1):ℕ):ℝ)^2)⁻¹):=(summable_nat_add_iff (R+1)).mpr q7v
 have z:|∑' n,f (n+(R+1))|<=∑' n,(((n+(R+1):ℕ):ℝ)^2)⁻¹:=by{
calc
 |∑' n,f (n+(R+1))|<=∑' n,|f (n+(R+1))|:=by simpa[vb] using norm_tsum_le_tsum_norm l.norm
 _ <=∑' n,(((n+(R+1):ℕ):ℝ)^2)⁻¹:=by{
apply l.abs.tsum_le_tsum _ i;intro n;dsimp only[f]
split_ifs
. rw[fu,vz (z4 ((n+(R+1):ℕ):ℝ)),z7];have h6:|((μ (n+(R+1)):ℤ):ℝ)|<=1:=(by exact_mod_cast yh (n:=n+(R+1)));nlinarith [fl.mpr (z4 ((n+(R+1):ℕ):ℝ))]
. simp only[tv];positivity}}
 have o:(∑' n:ℕ,(((n+(R+1):ℕ):ℝ)^2)⁻¹)<=2/(R:ℝ):=by{
apply le_of_tendsto' i.hasSum.tendsto_sum_nat;intro m
have h2:(∑ n∈qi m,(((n+(R+1):ℕ):ℝ)^2)⁻¹)=∑ k∈q8 R (R+m),((k:ℝ)^2)⁻¹:=by{
refine cu (fun n _=>n+(R+1)) ?_ ?_ ?_ ?_
. intro n hn;simp only[vv] at hn;simp only[qr];omega
. intro a _ b _ h;omega
. intro k hk;simp only[qr] at hk;exact ⟨k-(R+1),vv.mpr (by omega),by omega⟩
. intro _ _;rfl}
rw[h2];exact qel hR}
 exact z.trans o
lemma qo5 {S h:ℕ} (hS:Squarefree S) (h0:S≠0) (h7:h≠0)
  (h6:S.Coprime h) :
  (∏ p∈h.primeFactors,(1-(p:ℝ)⁻¹))*((6/v4^2)*(∏ p∈(S*h).primeFactors,(1-((p:ℝ)^2)⁻¹))⁻¹)/(S:ℝ)^3=
  q0d h*(6/v4^2)/(q1j S:ℝ):=by
 have o:Disjoint S.primeFactors h.primeFactors:=by
  rw[wr];intro p h4 h9;have hp:=w5 h4;exact hp.not_dvd_one (h6.gcd_eq_one ▸ bo (bq h4) (bq h9))
 rw[ts h0 h7,uo o,mul_inv,qmr hS h0]
 have l :(∏ p∈h.primeFactors,(1-(p:ℝ)⁻¹))*(∏ p∈h.primeFactors,(1-((p:ℝ)^2)⁻¹))⁻¹=q0d h:=by{
unfold q0d;rw[<-bk,<-zi];apply vx rfl;intro p hp;have hg:(2:ℝ)<=(p:ℝ):=by exact_mod_cast (w5 hp).two_le
have i:(0:ℝ)<(p:ℝ):=by linarith
have h1:(1-(p:ℝ)⁻¹)≠0:=by
 have : (p:ℝ)⁻¹<=1/2:=by rw[l9 i (by norm_num)];linarith
 linarith
have h2:(1-((p:ℝ)^2)⁻¹)≠0:=by
 have : ((p:ℝ)^2)⁻¹<=1/4:=by rw[l9 (by positivity) (by norm_num)];nlinarith
 linarith
have h8:(p:ℝ)+1≠0:=by linarith
have v:(p:ℝ)^2-1≠0:=by nlinarith
have ha:1-(p:ℝ)⁻¹=((p:ℝ)-1)/(p:ℝ):=by field_simp [i.ne']
have hb:1-((p:ℝ)^2)⁻¹=((p:ℝ)^2-1)/(p:ℝ)^2:=by field_simp [i.ne']
rw[ha,hb];field_simp [i.ne',h8,v];ring}
 have h5:(0:ℝ)<(S:ℝ)^3:=by positivity
 have z:0< ∏ p∈S.primeFactors,(1-((p:ℝ)^2)⁻¹):=qe6 S.primeFactors (fun p hp=>w5 hp)
 calc
  (∏ p∈h.primeFactors,(1-(p:ℝ)⁻¹))*((6/v4^2)*((∏ p∈S.primeFactors,(1-((p:ℝ)^2)⁻¹))⁻¹*(∏ p∈h.primeFactors,(1-((p:ℝ)^2)⁻¹))⁻¹))/(S:ℝ)^3
   = ((∏ p∈h.primeFactors,(1-(p:ℝ)⁻¹))*(∏ p∈h.primeFactors,(1-((p:ℝ)^2)⁻¹))⁻¹)*(6/v4^2)*((S:ℝ)^3*∏ p∈S.primeFactors,(1-((p:ℝ)^2)⁻¹))⁻¹:=by
    rw[mul_inv,z7];ring
  _ = q0d h*(6/v4^2)/((S:ℝ)^3*∏ p∈S.primeFactors,(1-((p:ℝ)^2)⁻¹)):=by
    rw[l,z7];ring
def q0f (h u v:ℕ):ℕ:=((-(h:ZMod u))*(v:ZMod u)⁻¹).val
def q3v (h u v:ℕ):ℕ:=(h+v*q0f h u v)/u
lemma qap (h u v:ℕ) [NeZero u]:q0f h u v< u:=ZMod.val_lt _
lemma q6m {h u v:ℕ} (hu:0< u) (l:u.Coprime v) :u*q3v h u v=h+v*q0f h u v:=by{
have:NeZero u:=⟨hu.ne'⟩
have i:IsUnit (v:ZMod u):=(ya v u).mpr l.symm
have z:((h+v*q0f h u v:ℕ):ZMod u)=0:=by
 push_cast;unfold q0f;rw[yl,wy (v:ZMod u),w8,s9 _ i,wh,add_neg_cancel]
have o:u ∣ h+v*q0f h u v:=(nj _ u).mp z;exact vd o}
lemma qjd {h u v c d:ℕ} (hu:0< u) (z:u.Coprime v)
  (hc:c< u) (hdet:u*d=h+v*c) :
  c=q0f h u v/\d=q3v h u v:=by
 have:NeZero u:=⟨hu.ne'⟩
 have o:IsUnit (v:ZMod u):=(ya v u).mpr z.symm
 have h3:(v:ZMod u)*(c:ZMod u)=-(h:ZMod u):=by
  have h0:((h+v*c:ℕ):ZMod u)=0:=by rw[<-hdet,zj,gy,zn]
  push_cast at h0;linear_combination h0
 have l:(c:ZMod u)=(-(h:ZMod u))*(v:ZMod u)⁻¹:=by{
calc
 (c:ZMod u)=((v:ZMod u)*(c:ZMod u))*(v:ZMod u)⁻¹:=by rw[wy (v:ZMod u),w8,ZMod.mul_inv_of_unit _ o,wh]
 _ = (-(h:ZMod u))*(v:ZMod u)⁻¹:=by rw[h3]}
 have i:c=q0f h u v:=by
  unfold q0f;rw[<-l,g4 hc]
 have h2:d=q3v h u v:=by
  have h1:=q6m (h:=h) hu z;rw[<-i,<-hdet] at h1;exact yc hu h1.symm
 exact ⟨i,h2⟩
structure MatResidue (S h:ℕ) where
 u0:ZMod S
 c0:ZMod S
 v0:ZMod S
 d0:ZMod S
 hdet:u0*d0-v0*c0=(h:ZMod S)
def MatResidue.transpose0 {S h:ℕ} (G0:MatResidue S h):MatResidue S h where
 u0:=G0.v0
 c0:=G0.v0-G0.d0
 v0:=G0.u0
 d0:=G0.u0-G0.c0
 hdet:=by linear_combination G0.hdet
def MatResidue.transpose1 {S h:ℕ} (G0:MatResidue S h):MatResidue S h where
 u0:=G0.v0
 c0:=2*G0.v0-G0.d0
 v0:=G0.u0
 d0:=2*G0.u0-G0.c0
 hdet:=by linear_combination G0.hdet
def q2p (S h:ℕ) (G0:MatResidue S h) (u v:ℕ):Prop:=(u:ZMod S)=G0.u0/\(q0f h u v:ZMod S)=G0.c0/\(v:ZMod S)=G0.v0/\(q3v h u v:ZMod S)=G0.d0
def qdg (h u S:ℕ) (G0:MatResidue S h) :Finset (ZMod (u*S) × ZMod (u*S)):=if hq:u*S=0 then ∅
 else letI:NeZero (u*S):=⟨hq⟩
  qa.filter fun cv=>yr (np S u) (ZMod S) cv.1=G0.c0/\yr (np S u) (ZMod S) cv.2=G0.v0/\cv.1*cv.2=(((u:ℤ)*(G0.d0.val:ℤ)-(h:ℤ):ℤ):ZMod (u*S))
private lemma qdx {h u S:ℕ} [NeZero u] [NeZero S] (G0:MatResidue S h)
  (i:ZMod (u*S) × ZMod (u*S)) :
  i∈qdg h u S G0<->yr (np S u) (ZMod S) i.1=G0.c0/\yr (np S u) (ZMod S) i.2=G0.v0/\i.1*i.2=(((u:ℤ)*(G0.d0.val:ℤ)-(h:ℤ):ℤ):ZMod (u*S)):=by
 have l:u*S≠0:=gw (NeZero.ne u) (NeZero.ne S);simp[qdg,l]
lemma qdy {h u S:ℕ} [NeZero u] [NeZero S]
   (hg:u.Coprime h) (G0:MatResidue S h) (hf:(u:ZMod S)=G0.u0)
   {c v:ℕ} (hc:c< u) :
   ((c:ZMod (u*S)),(v:ZMod (u*S)))∈qdg h u S G0<->u.Coprime v/\c=q0f h u v/\q2p S h G0 u v:=by
 have o:0< u:=NeZero.pos u;have hb:0< S:=NeZero.pos S;simp only[qdx,nc];constructor
 {
rintro ⟨hc0,hv0,hcv⟩
have h7:(((c:ℤ)*(v:ℤ)-((u:ℤ)*(G0.d0.val:ℤ)-(h:ℤ)):ℤ):ZMod (u*S))=0:=by
 push_cast at hcv ⊢;linear_combination hcv
obtain ⟨k,hk⟩:=(ze _ (u*S)).mp h7
have h0:((u:ℤ)*((G0.d0.val:ℤ)+(S:ℤ)*k))=(h:ℤ)+(v:ℤ)*(c:ℤ):=by
 push_cast at hk;linarith
have h3:0<=(G0.d0.val:ℤ)+(S:ℤ)*k:=by
 have : (0:ℤ)<=(u:ℤ)*((G0.d0.val:ℤ)+(S:ℤ)*k):=(by rw[h0];positivity);exact nonneg_of_mul_nonneg_right this (by exact_mod_cast o)
let d:ℕ:=((G0.d0.val:ℤ)+(S:ℤ)*k).toNat;have z:(d:ℤ)=(G0.d0.val:ℤ)+(S:ℤ)*k:=kr h3
have l:u*d=h+v*c:=by
 have : (u:ℤ)*(d:ℤ)=(h:ℤ)+(v:ℤ)*(c:ℤ):=(by rw[z];exact h0);exact_mod_cast this
have i:u.Coprime v:=by
 refine ce fun p hp hpu hpv=>?_
 have he:p ∣ h:=by
  have h1:p ∣ h+v*c:=l ▸ fr hpu d;have h2:p ∣ v*c:=fr hpv c;exact (e3 h2).mp h1
 exact hp.not_dvd_one (hg.gcd_eq_one ▸ bo hpu he)
obtain ⟨h4,ha⟩:=qjd o i hc l
have h9:(d:ZMod S)=G0.d0:=by
 have hz:((d:ℤ):ZMod S)=(G0.d0.val:ZMod S):=by
  rw[z];push_cast;simp[]
 simpa[yl] using hz
refine ⟨i,h4,hf,h4 ▸ hc0,hv0,ha ▸ h9⟩}
 {
rintro ⟨i,rfl,_,hc0,hv0,h9⟩;refine ⟨hc0,hv0,?_⟩;have hdet:=q6m (h:=h) o i
have h5:(((q3v h u v:ℤ)-(G0.d0.val:ℤ):ℤ):ZMod S)=0:=by
 push_cast;rw[yl,h9,ks]
obtain ⟨m,hm⟩:=(ze _ S).mp h5
have h8:(q0f h u v:ℤ)*(v:ℤ)-((u:ℤ)*(G0.d0.val:ℤ)-(h:ℤ))=((u*S:ℕ):ℤ)*m:=by
 have h6:(u:ℤ)*(q3v h u v:ℤ)=(h:ℤ)+(v:ℤ)*(q0f h u v:ℤ):=(by exact_mod_cast hdet);push_cast;linear_combination (u:ℤ)*hm-h6
have hz:((((q0f h u v:ℤ)*(v:ℤ)-((u:ℤ)*(G0.d0.val:ℤ)-(h:ℤ)):ℤ)) :ZMod (u*S))=0:=(ze _ (u*S)).mpr ⟨m,h8⟩;push_cast at hz ⊢;linear_combination hz}
private lemma qfz {G H:Type*} [Group G] [Group H]
  [Fintype G] [Fintype H] (f:G →* H) (hf:Function.Surjective f) (z:H) :
  (qa.filter (fun x:G=>f x=z)).card*Fintype.card H=Fintype.card G:=by
 classical
 have i:∀ y:H,(qa.filter (fun x:G=>f x=y)).card=(qa.filter (fun x:G=>f x=z)).card:=by{
intro y;obtain ⟨g0,o⟩:=hf z;obtain ⟨g1,v⟩:=hf y;refine cz (fun x _=>g0*g1⁻¹*x) ?_ ?_ ?_
. intro x hx;simp only[q4,qe,bg] at hx ⊢;rw[dd,dd,map_inv,o,v,hx,w8,uz,wh]
. intro x1 _ x2 _ heq;exact mul_left_cancel heq
. intro x hx;simp only[q4,qe,bg] at hx;refine ⟨g1*g0⁻¹*x,?_,?_⟩
  . simp only[q4,qe,bg];rw[dd,dd,map_inv,o,v,hx,w8,uz,wh]
  . group}
 have l :Fintype.card G=∑ y:H,(qa.filter (fun x:G=>f x=y)).card:=by rw[<-wj,ik (f:=f) (s:=(qa:Finset G)) (t:=(qa:Finset H)) (fun _ _=>qe _)]
 rw[l];simp_rw[i];rw[qz,wj,kq,wy]
lemma qbc {u S:ℕ} (hS:Squarefree S) (_h1:S≠0) :(u*u.gcd S).Coprime (S/u.gcd S):=by{
set S1:=u.gcd S;set S2:=S/S1;have i:S1 ∣ S:=yp u S;have o:S1*S2=S:=vd i;refine ce fun p hp hp1 hp2=>?_;have z:p ∣ S:=o ▸ yb hp2 S1
have l:p ∣ S1:=by
 rcases hp.dvd_mul.mp hp1 with hpu | l
 . exact bo hpu z
 . exact l
have v:p*p ∣ S:=o ▸ mul_dvd_mul l hp2;exact hp.not_isUnit (hS p v)}
lemma qjp {h u S:ℕ} (h0:u.Coprime h) (G0:MatResidue S h) :((u*u.gcd S):ℕ).Coprime (((u:ℤ)*(G0.d0.val:ℤ)-(h:ℤ)).natAbs):=by{
set S1:=u.gcd S;refine ce fun p hp hp_uS1 hp_rhs=>?_
have v:p ∣ u:=by
 rcases hp.dvd_mul.mp hp_uS1 with v | hpS1
 . exact v
 . exact hpS1.trans (g5 u S)
have o:(p:ℤ) ∣ (u:ℤ)*(G0.d0.val:ℤ)-(h:ℤ):=ie.mpr hp_rhs;have l:(p:ℤ) ∣ (u:ℤ)*(G0.d0.val:ℤ):=fr (yz.mpr v) _
have i:(p:ℤ) ∣ (h:ℤ):=by
 have:=dvd_sub l o;simpa using this
have z:p ∣ h:=yz.mp i;exact hp.not_dvd_one (h0.gcd_eq_one ▸ bo v z)}
lemma qd0 {h u S:ℕ} [NeZero S]
  (h0:S.Coprime h) (G0:MatResidue S h) (h1:(u:ZMod S)=G0.u0) :
  IsUnit (yr (yp u S) (ZMod (u.gcd S)) G0.c0):=by
 set S1:=u.gcd S;have i:S1 ∣ S:=yp u S;have l:S1 ∣ u:=g5 u S
 have:NeZero S1:=⟨(sf u (NeZero.pos S)).ne'⟩
 have hdet:=qt (yr i (ZMod S1)) G0.hdet;simp only[map_sub,dd,nc] at hdet
 have z:yr i (ZMod S1) G0.u0=0:=by
  rw[<-h1,nc,nj];exact l
 rw[z,zn,zero_sub] at hdet;have o:IsUnit (-(h:ZMod S1)):=((ya h S1).mpr (h0.symm.coprime_dvd_right i)).neg;have v:yr i (ZMod S1) G0.v0*yr i (ZMod S1) G0.c0=-(h:ZMod S1):=by linear_combination -hdet
 exact isUnit_of_mul_isUnit_right (v.symm ▸ o)
lemma qq0 {h u S:ℕ} [NeZero u] [NeZero S]
   (hS:Squarefree S) (js:S.Coprime h) (k2:u.Coprime h)
   (G0:MatResidue S h) (hr:(u:ZMod S)=G0.u0) :
   (qdg h u S G0).card*(u.gcd S).totient=(u*u.gcd S).totient:=by
 classical
 set S1:=u.gcd S;set S2:=S/S1;have ha:0< S1:=df S (NeZero.pos u);have h4:S1 ∣ S:=yp u S;have hw:S1 ∣ u:=g5 u S;have hg:S1*S2=S:=vd h4;have ho:0< S2:=dy (g6 (NeZero.pos S) h4) ha
 have:NeZero S1:=⟨ha.ne'⟩
 have:NeZero S2:=⟨ho.ne'⟩
 have hi:(u*S1).Coprime S2:=qbc hS (NeZero.ne S);have hp:S1.Coprime S2:=hi.coprime_dvd_left (gz S1 u);have hv:u*S=(u*S1)*S2:=by rw[<-hg,w8]
 let v:ℤ:=(u:ℤ)*(G0.d0.val:ℤ)-(h:ℤ)
 have hf:IsUnit (v:ZMod (u*S1)):=by{
have jt:=qjp k2 G0;have h1:IsUnit (v.natAbs:ZMod (u*S1)):=(ya v.natAbs (u*S1)).mpr jt.symm
rcases Int.natAbs_eq v with hpos | hneg
. have heq:(v:ZMod (u*S1))=(v.natAbs:ZMod (u*S1)):=by
    rw[<-zd];exact qt (Int.cast:ℤ->ZMod (u*S1)) hpos
  rw[heq];exact h1
. have heq:(v:ZMod (u*S1))=-(v.natAbs:ZMod (u*S1)):=by
    rw[<-zd,<-po];exact qt (Int.cast:ℤ->ZMod (u*S1)) hneg
  rw[heq];exact h1.neg}
 let o:(ZMod S1)ˣ:=(qd0 js G0 hr).unit;let f:(ZMod (u*S1))ˣ →* (ZMod S1)ˣ:=ZMod.unitsMap (gz S1 u)
 have h9 :(qa.filter (fun x:(ZMod (u*S1))ˣ=>f x=o)).card*S1.totient=(u*S1).totient:=by{
have h:=qfz f (ZMod.unitsMap_surjective (gz S1 u)) o;rw[tu,tu] at h
convert h}
 rw[<-h9];congr 1;let l:ZMod (u*S) ≃+* ZMod (u*S1) × ZMod S2:=(ZMod.ringEquivCongr hv).trans (ZMod.chineseRemainder hi);let i:ZMod S ≃+* ZMod S1 × ZMod S2:=(ZMod.ringEquivCongr hg.symm).trans (ZMod.chineseRemainder hp)
 have h2:∀ k:ℕ,i (k:ZMod S)=((k:ZMod S1),(k:ZMod S2)):=fun k=>by
   rw[nc];rfl
 have h5:∀ k:ℤ,i (k:ZMod S)=((k:ZMod S1),(k:ZMod S2)):=fun k=>by
   rw[kp];rfl
 have h3:∀ z:ZMod (u*S),i (yr (np S u) (ZMod S) z)=(yr (gz S1 u) (ZMod S1) (l z).1,(l z).2):=by
   intro z;obtain ⟨n,rfl⟩:=nr z;rw[kp,h5,kp];apply yk <;> simp[]
 have he:(i G0.c0).2*(i G0.v0).2=(v:ZMod S2):=by
   have h6:=qt (fun x=>(i x).2) G0.hdet;have ja:(i G0.u0).2=(u:ZMod S2):=(by rw[<-hr,h2]);have j1:(i G0.d0).2=(G0.d0.val:ZMod S2):=(by simpa only [yl] using qt Prod.snd (h2 G0.d0.val));simp only[map_sub,dd,nc,Prod.snd_sub,it,Prod.snd_natCast,ja,j1] at h6;simp only[v,xx,rc,zd];linear_combination -h6
 have hd:(i G0.c0).1*(i G0.v0).1=(v:ZMod S1):=by
   have h6:=qt (fun x=>(i x).1) G0.hdet;have j2:(i G0.u0).1=(u:ZMod S1):=(by rw[<-hr,h2]);have j0:(i G0.d0).1=(G0.d0.val:ZMod S1):=(by simpa only [yl] using qt Prod.fst (h2 G0.d0.val));simp only[map_sub,dd,nc,Prod.fst_sub,ir,Prod.fst_natCast,j2,j0] at h6;simp only[v,xx,rc,zd];linear_combination -h6
 have h0:(i G0.c0).1=(o:ZMod S1):=by
   have h1:(o:ZMod S1)=yr h4 (ZMod S1) G0.c0:=(qd0 js G0 hr).unit_spec;rw[h1];obtain ⟨n,hn⟩:=nr G0.c0;rw[<-hn,h5,kp]
 symm
 refine cz
   (fun (x:(ZMod (u*S1))ˣ) _=>(l.symm ((x:ZMod (u*S1)),(i G0.c0).2),l.symm ((v:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1)),(i G0.v0).2)))
   ?_ ?_ ?_
 {
intro x hx;simp only[q4,qe,bg] at hx;simp only[qdx]
have hb:yr (gz S1 u) (ZMod S1) (x:ZMod (u*S1))=(i G0.c0).1:=by
  rw[h0,<-hx];rfl
have hz:yr (np S u) (ZMod S)
    (l.symm ((x:ZMod (u*S1)),(i G0.c0).2))=G0.c0:=by
  apply i.injective;rw[h3,l.apply_symm_apply];exact yk hb rfl
have ht:yr (gz S1 u) (ZMod S1)
    ((v:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1)))=(i G0.v0).1:=by
  have k1:(i G0.c0).1*yr (gz S1 u) (ZMod S1) ((v:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1)))=(i G0.c0).1*(i G0.v0).1:=(by rw[hd,<-hb,<-dd,wy (x:ZMod (u*S1)),w8,Units.inv_mul,wh,kp]);have hy:IsUnit (i G0.c0).1:=h0 ▸ o.isUnit;exact hy.mul_left_cancel k1
have jb:yr (np S u) (ZMod S)
    (l.symm ((v:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1)),(i G0.v0).2))=G0.v0:=by
  apply i.injective;rw[h3,l.apply_symm_apply];exact yk ht rfl
have hm :l.symm ((x:ZMod (u*S1)),(i G0.c0).2)*l.symm ((v:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1)),(i G0.v0).2)=(v:ZMod (u*S)):=by{
apply l.injective;rw[dd,l.apply_symm_apply,l.apply_symm_apply,kp];apply yk
. simp only[ir,Prod.fst_intCast];rw[n3,Units.mul_inv,wh]
. simp only[it,Prod.snd_intCast,he]}
exact ⟨hz,jb,hm⟩}
 . intro x1 _ x2 _ heq;have h1:=qt (fun p=>(l p.1).1) heq;simp only[l.apply_symm_apply] at h1;exact Units.ext h1
 {
intro cv k0;simp only[qdx] at k0
rcases k0 with ⟨hc0,hv0,hprod⟩
have h8:=qt i hc0;rw[h3] at h8;have hl:=qt i hv0;rw[h3] at hl;have h7:=qt l hprod;rw[dd,kp] at h7;have hj:(l cv.1).1*(l cv.2).1=(v:ZMod (u*S1)):=qt Prod.fst h7;have hq:IsUnit (l cv.1).1:=isUnit_of_mul_isUnit_left (hj.symm ▸ hf);let x:(ZMod (u*S1))ˣ:=hq.unit;refine ⟨x,?_,?_⟩
. simp only[q4,qe,bg];apply Units.ext;change yr (gz S1 u) (ZMod S1) (l cv.1).1=(o:ZMod S1);rw[<-h0];exact qt Prod.fst h8
. apply yk
  . apply l.injective;rw[l.apply_symm_apply];exact yk rfl (qt Prod.snd h8).symm
  {
apply l.injective;rw[l.apply_symm_apply];apply yk
. have : (x:ZMod (u*S1))*((v:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1)))=(x:ZMod (u*S1))*(l cv.2).1:=by
   rw[n3,Units.mul_inv,wh];exact hj.symm
  exact x.isUnit.mul_left_cancel this
. exact (qt Prod.snd hl).symm}}
lemma qp8 {h u S:ℕ} [NeZero u] [NeZero S]
  (hS:Squarefree S) (v:S.Coprime h) (h0:u.Coprime h)
  (G0:MatResidue S h) (z:(u:ZMod S)=G0.u0) :
  ((qdg h u S G0).card:ℝ)=(u:ℝ)*∏ p∈u.primeFactors.filter (fun p=>¬ p ∣ S),(1-(p:ℝ)⁻¹):=by
 have h1:=qq0 hS v h0 G0 z;have o:=qi7 (NeZero.ne u) hS (NeZero.ne S);have l:(0:ℝ)<(u:ℝ):=wc.mpr (NeZero.pos u);have i:(0:ℝ)<((u.gcd S).totient:ℝ):=wc.mpr (m6.mpr (df S (NeZero.pos u)))
 have h4:((qdg h u S G0).card:ℝ)*((u.gcd S).totient:ℝ)=
   ((u*u.gcd S).totient:ℝ):=by exact_mod_cast h1
 rw[<-o];field_simp [l.ne',i.ne'];linarith
def q4f (h u S:ℕ) [NeZero u] [NeZero S] (G0:MatResidue S h)
  (m1 m2:ZMod (u*S)):ℂ:=
 ∑ cv∈qdg h u S G0,zw (m1*cv.1+m2*cv.2)
lemma qpq (h u S:ℕ) [NeZero u] [NeZero S] (G0:MatResidue S h) :q4f h u S G0 0 0=((qdg h u S G0).card:ℂ):=by simp[q4f]
private lemma qpr {u S1:ℕ} (hu:0< u) (ho:0< S1)
  (γ hd:ℤ) (hw:(u*S1).Coprime γ.natAbs) (hv:(u*S1).Coprime hd.natAbs)
  (m1 m2 j:ℕ) :
  (u*S1).gcd
    ((((γ*(m1:ℤ)+(j:ℤ)*(u:ℤ)):ZMod (u*S1)).val).gcd (γ*(m2:ℤ)*hd).natAbs)<=
   S1*u.gcd (m1.gcd m2):=by
 set Q1:=u*S1;have o:0< Q1:=yf hu ho
 have:NeZero Q1:=⟨o.ne'⟩
 set a:ZMod Q1:=((γ*(m1:ℤ)+(j:ℤ)*(u:ℤ)):ZMod Q1);set g:=Q1.gcd (a.val.gcd (γ*(m2:ℤ)*hd).natAbs);have hn:g ∣ Q1:=g5 _ _;have hq:g ∣ a.val:=(yp _ _).trans (g5 _ _);have hr:g ∣ (γ*(m2:ℤ)*hd).natAbs:=(yp _ _).trans (yp _ _);set l:=g.gcd u;set g2:=g/l;have hz:0< g:=df _ o;have v:0< l:=sf g hu;have hb:g=l*g2:=(vd (g5 g u)).symm
 have z:g2 ∣ S1:=by{
have h6:g2.Coprime (u/l):=oj v
have hp:l*g2 ∣ l*((u/l)*S1):=by
 rw[<-hb,<-w8,vd (yp g u)];exact hn
have hm:g2 ∣ (u/l)*S1:=(j5 v).mp hp;exact h6.dvd_of_dvd_mul_left hm}
 have h0:l ∣ u:=yp g u;have i:l ∣ Q1:=h0.trans (v6 u S1)
 have hg:l ∣ m1:=by{
have h1:(l:ℤ) ∣ (a.val:ℤ):=yz.mpr ((g5 g u).trans hq);have ht:(((γ*(m1:ℤ)+(j:ℤ)*(u:ℤ)-(a.val:ℤ):ℤ)):ZMod Q1)=0:=by push_cast;simp[a]
have h5:(Q1:ℤ) ∣ γ*(m1:ℤ)+(j:ℤ)*(u:ℤ)-(a.val:ℤ):=(ze _ Q1).mp ht
have h9:(l:ℤ) ∣ γ*(m1:ℤ)+(j:ℤ)*(u:ℤ):=by
 have:=dvd_add ((yz.mpr i).trans h5) h1;simpa using this
have h8:(l:ℤ) ∣ γ*(m1:ℤ):=by
 have:=dvd_sub h9 (yb (yz.mpr h0) (j:ℤ));simpa using this
have ha:l ∣ γ.natAbs*m1:=by
 have:=ie.mp h8;simpa[a8] using this
exact (hw.coprime_dvd_left i).dvd_of_dvd_mul_left ha}
 have hi:l ∣ m2:=by
  have h1:l ∣ (γ*(m2:ℤ)*hd).natAbs:=(g5 g u).trans hr;rw[a8,a8,Int.natAbs_natCast] at h1;have h2:l ∣ γ.natAbs*m2:=(hv.coprime_dvd_left i).dvd_of_dvd_mul_right h1;exact (hw.coprime_dvd_left i).dvd_of_dvd_mul_left h2
 have h7:l ∣ u.gcd (m1.gcd m2):=bo h0 (bo hg hi);have hj:g2<=S1:=g6 ho z;have hf:l<=u.gcd (m1.gcd m2):=g6 (df _ hu) h7
 calc
  g=g2*l:=by rw[hb,wy]
  _ <=S1*u.gcd (m1.gcd m2):=mw hj hf
set_option maxHeartbeats 800000 in
private theorem qjq (u S1:ℕ) [NeZero u] [NeZero S1]
  (c0_S1_unit:(ZMod S1)ˣ) (a b:ℤ) :
  let f:(ZMod (u*S1))ˣ →* (ZMod S1)ˣ:=ZMod.unitsMap (gz S1 u)
  ∑ x∈qa.filter (fun x:(ZMod (u*S1))ˣ=>f x=c0_S1_unit),zw ((a:ZMod (u*S1))*(x:ZMod (u*S1))+(b:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1)))=(S1:ℂ)⁻¹*∑ j∈qi S1,zw (-(j:ZMod S1)*(c0_S1_unit:ZMod S1))*completeKloosterman (u*S1)
     (((a+(j:ℤ)*(u:ℤ):ℤ):ZMod (u*S1))) b:=by
 classical
 intro f;have hS1_pos:0< S1:=NeZero.pos S1
 have horth:∀ x:(ZMod (u*S1))ˣ,(if f x=c0_S1_unit then (1:ℂ) else 0)=(S1:ℂ)⁻¹*∑ j∈qi S1,zw (-(j:ZMod S1)*(c0_S1_unit:ZMod S1))*zw (((j*u:ℕ):ZMod (u*S1))*(x:ZMod (u*S1))):=by{
intro x;let t:ZMod S1:=(f x:ZMod S1)-(c0_S1_unit:ZMod S1);have hfx_cast:(f x:ZMod S1)=yr (gz S1 u) (ZMod S1) (x:ZMod (u*S1)):=rfl
have hterm:∀ j:ℕ,zw (-(j:ZMod S1)*(c0_S1_unit:ZMod S1))*zw (((j*u:ℕ):ZMod (u*S1))*(x:ZMod (u*S1)))=zw ((j:ZMod S1)*t):=by{
intro j;obtain ⟨n,hn⟩:=nr (x:ZMod (u*S1))
have hstd_mul:zw (((j*u:ℕ):ZMod (u*S1))*(x:ZMod (u*S1)))=zw ((j:ZMod S1)*(f x:ZMod S1)):=by
 have hx1:(f x:ZMod S1)=(n:ZMod S1):=(by rw[hfx_cast,<-hn,kp]);rw[<-hn,hx1]
 have hl:((j*u:ℕ):ZMod (u*S1))*(n:ZMod (u*S1))=
   (((j:ℤ)*(u:ℤ)*n:ℤ):ZMod (u*S1)):=by push_cast;ring
 have hr:(j:ZMod S1)*(n:ZMod S1)=(((j:ℤ)*n:ℤ):ZMod S1):=(by push_cast;ring);rw[hl,hr,ZMod.stdAddChar_coe,ZMod.stdAddChar_coe];congr 1;push_cast;have huC:(u:ℂ)≠0:=(by exact_mod_cast NeZero.ne u);have hS1C:(S1:ℂ)≠0:=(by exact_mod_cast hS1_pos.ne');field_simp [huC,hS1C]
rw[hstd_mul,<-t3];apply qt (fun z:ZMod S1=>zw z);dsimp only[t];ring}
simp_rw[hterm]
have hsum_zmod:(∑ j∈qi S1,zw ((j:ZMod S1)*t))=∑ j:ZMod S1,zw (t*j):=by{
refine cu (fun j _=>(j:ZMod S1)) ?_ ?_ ?_ ?_
. intro _ _;exact qe _
. intro j1 hj1 j2 hj2 heq;have h1:=qt ZMod.val heq;rwa[g4 (vv.mp hj1),g4 (vv.mp hj2)] at h1
. intro z _;exact ⟨z.val,vv.mpr (ZMod.val_lt z),yl z⟩
. intro j _;rw[wy]}
rw[hsum_zmod];have ht_zero:t=0<->f x=c0_S1_unit:=by simp only[t,mz,Units.ext_iff]
by_cases hfx:f x=c0_S1_unit
. have ht0:t=0:=ht_zero.mpr hfx;rw[v8 hfx,ht0];simp only[zn,AddChar.map_zero_eq_one,qz,wj,ZMod.card,w4,wh];have hS1C:(S1:ℂ)≠0:=(by exact_mod_cast hS1_pos.ne');exact (fj hS1C).symm
. have ht0:t≠0:=fun h=>hfx (ht_zero.mp h);have hvan:=o5 (ZMod.isPrimitive_stdAddChar S1 ht0);have hvan':∑ j:ZMod S1,zw (t*j)=0:=(by simpa[AddChar.mulShift_apply,wy] using hvan);rw[qu hfx,hvan',zk]}
 rw[wb]
 have hrew:∀ x:(ZMod (u*S1))ˣ,(if f x=c0_S1_unit then zw ((a:ZMod (u*S1))*(x:ZMod (u*S1))+(b:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1))) else 0)=(S1:ℂ)⁻¹*∑ j∈qi S1,zw (-(j:ZMod S1)*(c0_S1_unit:ZMod S1))*zw
     ((((a+(j:ℤ)*(u:ℤ):ℤ):ZMod (u*S1)))*(x:ZMod (u*S1))+(b:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1))):=by
  intro x
  have h1:(if f x=c0_S1_unit then zw ((a:ZMod (u*S1))*(x:ZMod (u*S1))+(b:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1))) else 0)=(if f x=c0_S1_unit then (1:ℂ) else 0)*zw ((a:ZMod (u*S1))*(x:ZMod (u*S1))+(b:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1))):=by
   split_ifs <;> simp
  rw[h1,horth x,w8,vj];apply qt ((S1:ℂ)⁻¹*·);apply q6 rfl;intro j _;rw[w8,<-t3];apply qt (zw (-(j:ZMod S1)*(c0_S1_unit:ZMod S1))*·);apply qt (fun z:ZMod (u*S1)=>zw z);push_cast;ring
 rw[q6 rfl (fun x _=>hrew x),<-qd];apply qt ((S1:ℂ)⁻¹*·);rw[qo];apply q6 rfl;intro j _;rw[<-qd];apply qt (zw (-(j:ZMod S1)*(c0_S1_unit:ZMod S1))*·);rw[completeKloosterman_eq_sum_units]
lemma qla {h u S:ℕ} [NeZero u] [NeZero S]
  (hS:Squarefree S) (vc:S.Coprime h) (wv:u.Coprime h)
  (G0:MatResidue S h) (u1:(u:ZMod S)=G0.u0)
  (m1 m2:ZMod (u*S)) :
  ‖q4f h u S G0 m1 m2‖<=((u*u.gcd S).divisors.card:ℝ)*vq ((u*u.gcd S:ℕ):ℝ)*vq (((u.gcd S)*u.gcd (m1.val.gcd m2.val):ℕ):ℝ):=by
 classical
 set S1:=u.gcd S;set S2:=S/S1;have h8:0< S1:=df S (NeZero.pos u);have h7:S1 ∣ S:=yp u S;have hy:S1*S2=S:=vd h7;have jb:0< S2:=dy (g6 (NeZero.pos S) h7) h8
 have:NeZero S1:=⟨h8.ne'⟩
 have:NeZero S2:=⟨jb.ne'⟩
 have h9:(u*S1).Coprime S2:=qbc hS (NeZero.ne S);have ji:S1.Coprime S2:=h9.coprime_dvd_left (gz S1 u);have ht:u*S=(u*S1)*S2:=by rw[<-hy,w8]
 let o:ℤ:=(u:ℤ)*(G0.d0.val:ℤ)-(h:ℤ);let γ:ℤ:=(u*S1).gcdB S2
 have k0:(u*S1:ℤ)*(u*S1).gcdA S2+(S2:ℤ)*γ=1:=by
  have hh:=Nat.gcd_eq_gcd_ab (u*S1) S2;rw[h9.gcd_eq_one] at hh;simpa[γ] using hh.symm
 have k1:(u*S1).Coprime γ.natAbs:=by
  refine ce fun p hp hp1 hp2=>?_;have h1:(p:ℤ) ∣ (u*S1:ℤ)*(u*S1).gcdA S2:=fr (yz.mpr hp1) _;have h2:(p:ℤ) ∣ (S2:ℤ)*γ:=yb (ie.mpr hp2) _;have h3:(p:ℤ) ∣ 1:=k0 ▸ dvd_add h1 h2;exact hp.not_dvd_one (yz.mp h3)
 have hi:(u*S1).Coprime o.natAbs:=qjp wv G0
 have hw:IsUnit (o:ZMod (u*S1)):=by{
have h1:IsUnit (o.natAbs:ZMod (u*S1)):=(ya o.natAbs (u*S1)).mpr hi.symm
rcases Int.natAbs_eq o with hpos | hneg
. have heq:(o:ZMod (u*S1))=(o.natAbs:ZMod (u*S1)):=by
    rw[<-zd];exact qt (Int.cast:ℤ->ZMod (u*S1)) hpos
  rw[heq];exact h1
. have heq:(o:ZMod (u*S1))=-(o.natAbs:ZMod (u*S1)):=by
    rw[<-zd,<-po];exact qt (Int.cast:ℤ->ZMod (u*S1)) hneg
  rw[heq];exact h1.neg}
 let l:ZMod (u*S) ≃+* ZMod (u*S1) × ZMod S2:=(ZMod.ringEquivCongr ht).trans (ZMod.chineseRemainder h9);let i:ZMod S ≃+* ZMod S1 × ZMod S2:=(ZMod.ringEquivCongr hy.symm).trans (ZMod.chineseRemainder ji)
 have h4:∀ k:ℕ,i (k:ZMod S)=((k:ZMod S1),(k:ZMod S2)):=fun k=>by
  rw[nc];rfl
 have hb:∀ k:ℤ,i (k:ZMod S)=((k:ZMod S1),(k:ZMod S2)):=fun k=>by
  rw[kp];rfl
 have ha:∀ k:ℕ,l (k:ZMod (u*S))=((k:ZMod (u*S1)),(k:ZMod S2)):=fun k=>by
  rw[nc];rfl
 let v:(ZMod S1)ˣ:=(qd0 vc G0 u1).unit;let f:(ZMod (u*S1))ˣ →* (ZMod S1)ˣ:=ZMod.unitsMap (gz S1 u);let h5:ℂ:=zw (((u*S1).gcdA S2:ZMod S2)*((m1.val:ZMod S2)*(i G0.c0).2+(m2.val:ZMod S2)*(i G0.v0).2));have hl:‖h5‖=1:=stdAddChar_norm _
 have ho :q4f h u S G0 m1 m2=h5*∑ x∈qa.filter (fun x:(ZMod (u*S1))ˣ=>f x=v),zw (((γ*(m1.val:ℤ):ℤ):ZMod (u*S1))*(x:ZMod (u*S1))+((γ*(m2.val:ℤ)*o:ℤ):ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1))):=by{
rw[qd];unfold q4f
have h6:∀ z:ZMod (u*S),i (yr (np S u) (ZMod S) z)=(yr (gz S1 u) (ZMod S1) (l z).1,(l z).2):=by
  intro z;obtain ⟨n,rfl⟩:=nr z;rw[kp,hb,kp];apply yk <;> simp[]
have hv:(i G0.c0).2*(i G0.v0).2=(o:ZMod S2):=by
  have hd:=qt (fun x=>(i x).2) G0.hdet;have uv:(i G0.u0).2=(u:ZMod S2):=(by rw[<-u1,h4]);have ug:(i G0.d0).2=(G0.d0.val:ZMod S2):=(by simpa only [yl] using qt Prod.snd (h4 G0.d0.val));simp only[map_sub,dd,nc,Prod.snd_sub,it,Prod.snd_natCast,uv,ug] at hd;simp only[o,xx,rc,zd];linear_combination -hd
have hu:(i G0.c0).1*(i G0.v0).1=(o:ZMod S1):=by
  have hd:=qt (fun x=>(i x).1) G0.hdet;have up:(i G0.u0).1=(u:ZMod S1):=(by rw[<-u1,h4]);have uf:(i G0.d0).1=(G0.d0.val:ZMod S1):=(by simpa only [yl] using qt Prod.fst (h4 G0.d0.val));simp only[map_sub,dd,nc,Prod.fst_sub,ir,Prod.fst_natCast,up,uf] at hd;simp only[o,xx,rc,zd];linear_combination -hd
have h0:(i G0.c0).1=(v:ZMod S1):=by
  have h1:(v:ZMod S1)=yr h7 (ZMod S1) G0.c0:=(qd0 vc G0 u1).unit_spec;rw[h1];obtain ⟨n,hn⟩:=nr G0.c0;rw[<-hn,hb,kp]
symm
refine cu
  (fun (x:(ZMod (u*S1))ˣ) _=>(l.symm ((x:ZMod (u*S1)),(i G0.c0).2),l.symm ((o:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1)),(i G0.v0).2)))
  ?_ ?_ ?_ ?_
. intro x hx
  simp only[q4,qe,bg] at hx;simp only[qdx];have hq:yr (gz S1 u) (ZMod S1) (x:ZMod (u*S1))=(i G0.c0).1:=(by rw[h0,<-hx];rfl)
  have u3:yr (np S u) (ZMod S)
      (l.symm ((x:ZMod (u*S1)),(i G0.c0).2))=G0.c0:=by
    apply i.injective;rw[h6,l.apply_symm_apply];exact yk hq rfl
  have v1:yr (np S u) (ZMod S)
      (l.symm ((o:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1)),(i G0.v0).2))=G0.v0:=by
    have u2:yr (gz S1 u) (ZMod S1)
        ((o:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1)))=(i G0.v0).1:=by
      have vt:(i G0.c0).1*yr (gz S1 u) (ZMod S1) ((o:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1)))=(i G0.c0).1*(i G0.v0).1:=(by rw[hu,<-hq,<-dd,wy (x:ZMod (u*S1)),w8,Units.inv_mul,wh,kp]);exact (h0 ▸ v.isUnit).mul_left_cancel vt
    apply i.injective;rw[h6,l.apply_symm_apply];exact yk u2 rfl
  have j2 :l.symm ((x:ZMod (u*S1)),(i G0.c0).2)*l.symm ((o:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1)),(i G0.v0).2)=(o:ZMod (u*S)):=by{
apply l.injective;rw[dd,l.apply_symm_apply,l.apply_symm_apply,kp];apply yk
. simp only[ir,Prod.fst_intCast];rw[n3,Units.mul_inv,wh]
. simp only[it,Prod.snd_intCast,hv]}
  exact ⟨u3,v1,j2⟩
. intro x1 _ x2 _ heq;have h1:=qt (fun p=>(l p.1).1) heq;simp only[l.apply_symm_apply] at h1;exact Units.ext h1
. intro cv vi;simp only[qdx] at vi
  rcases vi with ⟨hc0,hv0,hprod⟩
  have hj:=qt i hc0;rw[h6] at hj;have j0:=qt i hv0;rw[h6] at j0
  have hz:(l cv.1).1*(l cv.2).1=(o:ZMod (u*S1)):=by
    have he:=qt l hprod;rw[dd,kp] at he;exact qt Prod.fst he
  have jt:IsUnit (l cv.1).1:=isUnit_of_mul_isUnit_left (hz.symm ▸ hw);let x:(ZMod (u*S1))ˣ:=jt.unit;refine ⟨x,?_,?_⟩
  . simp only[q4,qe,bg];apply Units.ext;change yr (gz S1 u) (ZMod S1) (l cv.1).1=(v:ZMod S1);rw[<-h0];exact qt Prod.fst hj
  {
apply yk
. apply l.injective;rw[l.apply_symm_apply];exact yk rfl (qt Prod.snd hj).symm
. apply l.injective;rw[l.apply_symm_apply];apply yk
  {
have : (x:ZMod (u*S1))*((o:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1)))=(x:ZMod (u*S1))*(l cv.2).1:=by
 rw[n3,Units.mul_inv,wh];exact hz.symm
exact x.isUnit.mul_left_cancel this}
  . exact (qt Prod.snd j0).symm}
. intro x _;let z:ZMod (u*S):=m1*l.symm ((x:ZMod (u*S1)),(i G0.c0).2)+m2*l.symm ((o:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1)),(i G0.v0).2);let z':ZMod ((u*S1)*S2):=ZMod.ringEquivCongr ht z
  have js:zw z=zw z':=by
    obtain ⟨n,hn⟩:=nr z;rw[<-hn];have a0:z'=(n:ZMod ((u*S1)*S2)):=(by dsimp only[z'];rw[<-hn,kp]);rw[a0,ZMod.stdAddChar_coe,ZMod.stdAddChar_coe,ht]
  rw[js,stdAddChar_crt (u*S1) S2 h9 z'];have kd:ZMod.chineseRemainder h9 z'=l z:=rfl;rw[kd]
  have w0:l z=((m1.val:ZMod (u*S1))*(x:ZMod (u*S1))+(m2.val:ZMod (u*S1))*((o:ZMod (u*S1))*(↑x⁻¹:ZMod (u*S1))),(m1.val:ZMod S2)*(i G0.c0).2+(m2.val:ZMod S2)*(i G0.v0).2):=by
    have w2:l m1=((m1.val:ZMod (u*S1)),(m1.val:ZMod S2)):=(by simpa only [yl] using ha m1.val);have wt:l m2=((m2.val:ZMod (u*S1)),(m2.val:ZMod S2)):=(by simpa only [yl] using ha m2.val);simp only[z,map_add,dd,w2,wt,l.apply_symm_apply];rfl
  rw[w0,wy h5];congr 1;dsimp only[γ];congr 1;push_cast;ring}
 have hm:=qjq u S1 v
  (γ*(m1.val:ℤ)) (γ*(m2.val:ℤ)*o)
 rw[ho,hm,vn,hl,zf,vn,norm_inv,bh];have j1:(0:ℝ)<(S1:ℝ):=by exact_mod_cast h8
 have ja:∀ j∈qi S1,‖zw (-(j:ZMod S1)*(v:ZMod S1))*completeKloosterman (u*S1)
        (((γ*(m1.val:ℤ)+(j:ℤ)*(u:ℤ):ℤ):ZMod (u*S1)))
        (γ*(m2.val:ℤ)*o)‖<=
    ((u*S1).divisors.card:ℝ)*vq ((u*S1:ℕ):ℝ)*vq ((S1*u.gcd (m1.val.gcd m2.val):ℕ):ℝ):=by
  intro j _;rw[vn,stdAddChar_norm,zf]
  have v3:=completeKloosterman_weil_zmod (u*S1)
    (((γ*(m1.val:ℤ)+(j:ℤ)*(u:ℤ):ℤ):ZMod (u*S1)))
    (γ*(m2.val:ℤ)*o)
  have vs:=qpr (NeZero.pos u) h8 γ o k1 hi m1.val m2.val j
  have w1 :(((u*S1).gcd ((((γ*(m1.val:ℤ)+(j:ℤ)*(u:ℤ):ℤ):ZMod (u*S1)).val).gcd (γ*(m2.val:ℤ)*o).natAbs):ℕ):ℝ)<=
      ((S1*u.gcd (m1.val.gcd m2.val):ℕ):ℝ):=by exact_mod_cast vs
  calc
    ‖completeKloosterman (u*S1) _ _‖
      <= ((u*S1).divisors.card:ℝ)*vq (((u*S1).gcd _ : ℕ):ℝ)*vq ((u*S1:ℕ):ℝ):=v3
    _ <=((u*S1).divisors.card:ℝ)*vq ((S1*u.gcd (m1.val.gcd m2.val):ℕ):ℝ)*vq ((u*S1:ℕ):ℝ):=by gcongr
    _ = ((u*S1).divisors.card:ℝ)*vq ((u*S1:ℕ):ℝ)*
        vq ((S1*u.gcd (m1.val.gcd m2.val):ℕ):ℝ):=by ring
 calc
  (S1:ℝ)⁻¹*‖∑ j∈qi S1,_‖
    <= (S1:ℝ)⁻¹*∑ j∈qi S1,((u*S1).divisors.card:ℝ)*vq ((u*S1:ℕ):ℝ)*vq ((S1*u.gcd (m1.val.gcd m2.val):ℕ):ℝ):=by{
apply q5 _ (by positivity)
exact (zh _ _).trans (qc ja)}
  _ = ((u*S1).divisors.card:ℝ)*vq ((u*S1:ℕ):ℝ)*vq ((S1*u.gcd (m1.val.gcd m2.val):ℕ):ℝ):=by rw[qz,ky,w4,<-w8,fj j1.ne',zf]
def q3e (h u S:ℕ) (G0:MatResidue S h) (lc hc lv hv:ℕ):ℕ:=((q9 lc hc ×ˢ q9 lv hv).filter fun cv=>((cv.1:ZMod (u*S)),(cv.2:ZMod (u*S)))∈qdg h u S G0).card
private lemma qkk {h u S:ℕ} [NeZero u] [NeZero S]
  (G0:MatResidue S h) (c v:ℕ) :
  (if ((c:ZMod (u*S)),(v:ZMod (u*S)))∈qdg h u S G0 then (1:ℂ) else 0)=(((u*S:ℕ):ℂ)^2)⁻¹*∑ m1:ZMod (u*S),∑ m2:ZMod (u*S),zw (-m1*(c:ZMod (u*S)))*zw (-m2*(v:ZMod (u*S)))*q4f h u S G0 m1 m2:=by
 classical
 set Q:=u*S;have l:(Q:ℂ)≠0:=by exact_mod_cast (gw (NeZero.ne u) (NeZero.ne S))
 have:NeZero Q:=⟨gw (NeZero.ne u) (NeZero.ne S)⟩
 unfold q4f
 have z :∑ m1:ZMod Q,∑ m2:ZMod Q,zw (-m1*(c:ZMod Q))*zw (-m2*(v:ZMod Q))*∑ cv∈qdg h u S G0,zw (m1*cv.1+m2*cv.2)=∑ cv∈qdg h u S G0,(∑ m1:ZMod Q,zw ((cv.1-(c:ZMod Q))*m1))*(∑ m2:ZMod Q,zw ((cv.2-(v:ZMod Q))*m2)):=by{
calc
  _ = ∑ m1:ZMod Q,∑ m2:ZMod Q,∑ cv∈qdg h u S G0,zw ((cv.1-(c:ZMod Q))*m1)*zw ((cv.2-(v:ZMod Q))*m2):=by
   apply q6 rfl;intro m1 _;apply q6 rfl;intro m2 _;rw[qd];apply q6 rfl;intro cv _;rw[t3,<-w8,mul_right_comm (zw (-m1*(c:ZMod Q))),w8,<-t3,<-t3];congr 2 <;> ring
  _ = ∑ cv∈qdg h u S G0,∑ m1:ZMod Q,∑ m2:ZMod Q,zw ((cv.1-(c:ZMod Q))*m1)*zw ((cv.2-(v:ZMod Q))*m2):=by
   have o :(∑ m1:ZMod Q,∑ m2:ZMod Q,∑ cv∈qdg h u S G0,zw ((cv.1-(c:ZMod Q))*m1)*zw ((cv.2-(v:ZMod Q))*m2))=∑ m1:ZMod Q,∑ cv∈qdg h u S G0,∑ m2:ZMod Q,zw ((cv.1-(c:ZMod Q))*m1)*zw ((cv.2-(v:ZMod Q))*m2):=q6 rfl fun _ _=>qo;rw[o,qo]
  _ = _:=by
   apply q6 rfl;intro cv _;simp_rw[<-qd,<-vj]}
 rw[z]
 have i:∀ t:ZMod Q,(∑ m:ZMod Q,zw (t*m))=if t=0 then (Q:ℂ) else 0:=by{
intro t
by_cases ht:t=0
. simp[ht]
. simp only[ht,ite_false];exact o5 (ZMod.isPrimitive_stdAddChar Q ht)}
 simp_rw[i]
 have h0:∀ cv∈qdg h u S G0,(if cv.1-(c:ZMod Q)=0 then (Q:ℂ) else 0)*(if cv.2-(v:ZMod Q)=0 then (Q:ℂ) else 0)=if cv=((c:ZMod Q),(v:ZMod Q)) then (Q:ℂ)^2 else 0:=by{
intro cv _
by_cases h1:cv.1=(c:ZMod Q)
. by_cases h2:cv.2=(v:ZMod Q)
  . have hp:cv=((c:ZMod Q),(v:ZMod Q)):=yk h1 h2;simp[hp,sq]
  . have hp:cv≠((c:ZMod Q),(v:ZMod Q)):=fun h=>h2 (qt Prod.snd h);simp[h1,mz,h2,hp]
. have hp:cv≠((c:ZMod Q),(v:ZMod Q)):=fun h=>h1 (qt Prod.fst h);simp[mz,h1,hp]}
 rw[q6 rfl h0,rk]
 split_ifs
 . exact (fj (tz 2 l)).symm
 . simp
lemma qlf {h u S:ℕ} [NeZero u] [NeZero S]
  (G0:MatResidue S h) (i hc l o:ℕ) :
  (q3e h u S G0 i hc l o:ℂ)=(((u*S:ℕ):ℂ)^2)⁻¹*∑ m1:ZMod (u*S),∑ m2:ZMod (u*S),intervalFourier (u*S) (i:ℤ) (q9 i hc).card (-m1)*intervalFourier (u*S) (l:ℤ) (q9 l o).card (-m2)*q4f h u S G0 m1 m2:=by
 classical
 set Q:=u*S
 have:NeZero Q:=⟨gw (NeZero.ne u) (NeZero.ne S)⟩
 unfold q3e;rw[<-ax,y4];simp_rw[qkk G0,<-qd];congr 1
 calc
  _ = ∑ c∈q9 i hc,∑ v∈q9 l o,∑ m1:ZMod Q,∑ m2:ZMod Q,zw (-m1*(c:ZMod Q))*zw (-m2*(v:ZMod Q))*q4f h u S G0 m1 m2:=rfl
  _ = ∑ m1:ZMod Q,∑ m2:ZMod Q,∑ c∈q9 i hc,∑ v∈q9 l o,zw (-m1*(c:ZMod Q))*zw (-m2*(v:ZMod Q))*q4f h u S G0 m1 m2:=by{
trans (∑ c∈q9 i hc,∑ m1:ZMod Q,∑ m2:ZMod Q,∑ v∈q9 l o,zw (-m1*(c:ZMod Q))*zw (-m2*(v:ZMod Q))*q4f h u S G0 m1 m2)
. apply q6 rfl;intro c _;rw[qo];apply q6 rfl;intro m1 _;exact qo
. rw[qo];apply q6 rfl;intro m1 _;exact qo}
  _ = _:=by
   apply q6 rfl;intro m1 _;apply q6 rfl;intro m2 _;simp_rw[<-vj,<-qd,<-vj];have z:=HD8006.sum_interval_cast (q:=Q) i hc (fun x:ZMod Q=>zw (-m1*x));have h2:=HD8006.sum_interval_cast (q:=Q) l o (fun y:ZMod Q=>zw (-m2*y));rw[z,h2];simp only[intervalFourier,zd]
lemma q6y {h u S:ℕ} [NeZero u] [NeZero S]
  (hS:Squarefree S) (hz:S.Coprime h) (ji:u.Coprime h)
  (G0:MatResidue S h) (jb:(u:ZMod S)=G0.u0)
  (lc hc lv hv:ℕ)
  (ho:(q9 lc hc).card<=u*S) (hp:(q9 lv hv).card<=u*S) :
  |(q3e h u S G0 lc hc lv hv:ℝ) - ((q9 lc hc).card:ℝ)*((q9 lv hv).card:ℝ)*((qdg h u S G0).card:ℝ)/((u*S:ℕ):ℝ)^2|<=6*(((u*S).divisors.card:ℝ)*(3+2*q3 (u*S:ℕ)))^2*(u.gcd S:ℝ)*vq (u:ℝ):=by
 classical
 set Q:=u*S;set S1:=u.gcd S;have l:0< Q:=yf (NeZero.pos u) (NeZero.pos S)
 have:NeZero Q:=⟨l.ne'⟩
 have k0:(0:ℝ)<(Q:ℝ):=wc.mpr l;have h0:S1 ∣ S:=yp u S;have z:u*S1 ∣ Q:=tr u h0;have ja:((u*S1).divisors.card:ℝ)<=(Q.divisors.card:ℝ):=by exact_mod_cast wk (Nat.divisors_subset_of_dvd l.ne' z)
 let Lc:=(q9 lc hc).card;let Lv:=(q9 lv hv).card;let Fc:ZMod Q->ℂ:=fun m=>intervalFourier Q (lc:ℤ) Lc (-m);let Fv:ZMod Q->ℂ:=fun m=>intervalFourier Q (lv:ℤ) Lv (-m);have h5:Fc 0=(Lc:ℂ):=by simp[Fc,intervalFourier]
 have h7:Fv 0=(Lv:ℂ):=by simp[Fv,intervalFourier]
 have hb :(((q3e h u S G0 lc hc lv hv:ℝ) - (Lc:ℝ)*(Lv:ℝ)*((qdg h u S G0).card:ℝ)/(Q:ℝ)^2:ℝ):ℂ)=((Q:ℂ)^2)⁻¹*((∑ m1∈qa.erase (0:ZMod Q),Fc m1*Fv 0*q4f h u S G0 m1 0)+(∑ m2∈qa.erase (0:ZMod Q),Fc 0*Fv m2*q4f h u S G0 0 m2)+(∑ m1∈qa.erase (0:ZMod Q),∑ m2∈qa.erase (0:ZMod Q),Fc m1*Fv m2*q4f h u S G0 m1 m2)):=by{
have hf:=qlf (u:=u) (S:=S) G0 lc hc lv hv;change (q3e h u S G0 lc hc lv hv:ℂ)=((Q:ℂ)^2)⁻¹*∑ m1:ZMod Q,∑ m2:ZMod Q,Fc m1*Fv m2*q4f h u S G0 m1 m2 at hf
have hi :(∑ m1:ZMod Q,∑ m2:ZMod Q,Fc m1*Fv m2*q4f h u S G0 m1 m2)=Fc 0*Fv 0*q4f h u S G0 0 0+(∑ m1∈qa.erase (0:ZMod Q),Fc m1*Fv 0*q4f h u S G0 m1 0)+(∑ m2∈qa.erase (0:ZMod Q),Fc 0*Fv m2*q4f h u S G0 0 m2)+(∑ m1∈qa.erase (0:ZMod Q),∑ m2∈qa.erase (0:ZMod Q),Fc m1*Fv m2*q4f h u S G0 m1 m2):=by
 rw[<-mm _ _ (qe (0:ZMod Q))];rw[<-mm (s:=(qa:Finset (ZMod Q))) (f:=fun m2=>Fc 0*Fv m2*q4f h u S G0 0 m2) (qe 0)];have hg:∀ m1∈qa.erase (0:ZMod Q),(∑ m2:ZMod Q,Fc m1*Fv m2*q4f h u S G0 m1 m2)=Fc m1*Fv 0*q4f h u S G0 m1 0+∑ m2∈qa.erase (0:ZMod Q),Fc m1*Fv m2*q4f h u S G0 m1 m2:=fun m1 _=>(mm _ _ (qe (0:ZMod Q))).symm;rw[q6 rfl hg,zc];ring
rw[hi,h5,h7,qpq] at hf;push_cast;rw[hf,h5,h7,z7];ring}
 have ha :
   |(q3e h u S G0 lc hc lv hv:ℝ) - (Lc:ℝ)*(Lv:ℝ)*((qdg h u S G0).card:ℝ)/(Q:ℝ)^2| =
   ‖(((q3e h u S G0 lc hc lv hv:ℝ) - (Lc:ℝ)*(Lv:ℝ)*((qdg h u S G0).card:ℝ)/(Q:ℝ)^2:ℝ):ℂ)‖:=by
  rw[ve,vb]
 rw[ha,hb,vn,norm_inv,sc,bh];set Dlog:=3+2*q3 (Q:ℝ);have j0:0<=q3 (Q:ℝ):=w7 (by exact_mod_cast l)
 have hn:0< Dlog:=by dsimp only[Dlog];linarith
 have i:∀ (A:ℤ) (L:ℕ),L<=Q->∑ m∈qa.erase (0:ZMod Q),‖intervalFourier Q A L (-m)‖*vq (Q.gcd m.val:ℝ)<=(Q:ℝ)*(Q.divisors.card:ℝ)*Dlog:=by{
intro A L _
have hF:∀ k:ℕ,0< k->k< Q->‖intervalFourier Q A L (-(k:ZMod Q))‖<=(Q:ℝ)*((k:ℝ)⁻¹+((Q-k:ℕ):ℝ)⁻¹):=by
 intro k uf k2;have j1 : -(k:ZMod Q)=((Q-k:ℕ):ZMod Q):=(by rw[di k2.le,gy,zero_sub]);rw[j1];have hl:=intervalFourier_norm_le_reciprocals (q:=Q) A L (Q-k) (by omega) (by omega)
 rw[show Q-(Q-k)=k by omega,xm] at hl
 exact hl
have hw:=FareyHD8006.sum_weighted_intervalFourier Q (fun m=>‖intervalFourier Q A L (-m)‖) hF
calc
 _ <=2*(Q:ℝ)*(Q.divisors.card:ℝ)*(1+q3 (Q:ℝ)):=hw
 _ = (Q:ℝ)*(Q.divisors.card:ℝ)*(2+2*q3 (Q:ℝ)):=by ring
 _ <=(Q:ℝ)*(Q.divisors.card:ℝ)*Dlog:=by
  gcongr;dsimp only[Dlog];linarith}
 have h9:∀ (A:ℤ) (L:ℕ),L<=Q->∑ m∈qa.erase (0:ZMod Q),‖intervalFourier Q A L (-m)‖<=(Q:ℝ)*Dlog:=by
  intro A L hL;have j2 :(∑ m∈qa.erase (0:ZMod Q),‖intervalFourier Q A L (-m)‖)<=∑ m:ZMod Q,‖intervalFourier Q A L (-m)‖:=wu (xq _ _) (fun _ _ _=>v7 _);have h2 :(∑ m:ZMod Q,‖intervalFourier Q A L (-m)‖)=∑ m:ZMod Q,‖intervalFourier Q A L m‖:=sl (Equiv.neg (ZMod Q)) (fun m=>‖intervalFourier Q A L m‖);exact j2.trans (h2.le.trans (intervalFourier_lone (q:=Q) A L hL))
 have o:vq ((u*S1:ℕ):ℝ)*vq ((S1:ℕ):ℝ)=(S1:ℝ)*vq (u:ℝ):=by rw[zj,sg (qf u),w8,Real.mul_self_sqrt (qf S1),wy]
 have hd:∀ m1 m2:ZMod Q,‖q4f h u S G0 m1 m2‖<=(Q.divisors.card:ℝ)*(S1:ℝ)*vq (u:ℝ)*vq (Q.gcd m1.val:ℝ):=by{
intro m1 m2;have h1:=qla hS hz ji G0 jb m1 m2
have he:u.gcd (m1.val.gcd m2.val)<=Q.gcd m1.val:=g6 (df _ l)
  (bo ((g5 _ _).trans (v6 u S)) ((yp _ _).trans (g5 _ _)))
have hu:vq ((S1*u.gcd (m1.val.gcd m2.val):ℕ):ℝ)<=vq (S1:ℝ)*vq (Q.gcd m1.val:ℝ):=by
 rw[zj,sg (qf S1)];gcongr
calc
 ‖q4f h u S G0 m1 m2‖
  <= ((u*S1).divisors.card:ℝ)*vq ((u*S1:ℕ):ℝ)*(vq (S1:ℝ)*vq (Q.gcd m1.val:ℝ)):=
   h1.trans (q5 hu (by positivity))
 _ = ((u*S1).divisors.card:ℝ)*(vq ((u*S1:ℕ):ℝ)*vq (S1:ℝ))*
    vq (Q.gcd m1.val:ℝ):=by ring
 _ = ((u*S1).divisors.card:ℝ)*((S1:ℝ)*vq (u:ℝ))*
    vq (Q.gcd m1.val:ℝ):=by rw[o]
 _ <=(Q.divisors.card:ℝ)*((S1:ℝ)*vq (u:ℝ))*
    vq (Q.gcd m1.val:ℝ):=by gcongr
 _ = _:=by ring}
 have v:∀ m1 m2:ZMod Q,‖q4f h u S G0 m1 m2‖<=(Q.divisors.card:ℝ)*(S1:ℝ)*vq (u:ℝ)*vq (Q.gcd m2.val:ℝ):=by{
intro m1 m2;have h1:=qla hS hz ji G0 jb m1 m2
have he:u.gcd (m1.val.gcd m2.val)<=Q.gcd m2.val:=g6 (df _ l)
  (bo ((g5 _ _).trans (v6 u S)) ((yp _ _).trans (yp _ _)))
have hu:vq ((S1*u.gcd (m1.val.gcd m2.val):ℕ):ℝ)<=vq (S1:ℝ)*vq (Q.gcd m2.val:ℝ):=by
 rw[zj,sg (qf S1)];gcongr
calc
 ‖q4f h u S G0 m1 m2‖
  <= ((u*S1).divisors.card:ℝ)*vq ((u*S1:ℕ):ℝ)*(vq (S1:ℝ)*vq (Q.gcd m2.val:ℝ)):=
   h1.trans (q5 hu (by positivity))
 _ = ((u*S1).divisors.card:ℝ)*(vq ((u*S1:ℕ):ℝ)*vq (S1:ℝ))*
    vq (Q.gcd m2.val:ℝ):=by ring
 _ = ((u*S1).divisors.card:ℝ)*((S1:ℝ)*vq (u:ℝ))*
    vq (Q.gcd m2.val:ℝ):=by rw[o]
 _ <=(Q.divisors.card:ℝ)*((S1:ℝ)*vq (u:ℝ))*
    vq (Q.gcd m2.val:ℝ):=by gcongr
 _ = _:=by ring}
 set B:ℝ:=(Q.divisors.card:ℝ)*(S1:ℝ)*vq (u:ℝ);have jt:0<=B:=by positivity
 have hm:(1:ℝ)<=Dlog:=by dsimp only[Dlog];linarith
 have hq :‖∑ m1∈qa.erase (0:ZMod Q),Fc m1*Fv 0*q4f h u S G0 m1 0‖<=(Q:ℝ)^2*(Q.divisors.card:ℝ)*Dlog*B:=by{
have h8:‖Fv 0‖<=(Q:ℝ):=by rw[h7,bh];exact_mod_cast hp
calc
 ‖∑ m1∈qa.erase (0:ZMod Q),Fc m1*Fv 0*q4f h u S G0 m1 0‖
  <= ∑ m1∈qa.erase (0:ZMod Q),‖Fc m1‖*‖Fv 0‖*‖q4f h u S G0 m1 0‖:=by
   refine (zh _ _).trans (qc fun m1 _=>?_);rw[vn,vn]
 _ <=∑ m1∈qa.erase (0:ZMod Q),‖Fc m1‖*(Q:ℝ)*(B*vq (Q.gcd m1.val:ℝ)):=by{
apply qc;intro m1 _
exact ql (q5 h8 (v7 _))
 (hd m1 0) (v7 _) (by positivity)}
 _ = (Q:ℝ)*B*∑ m1∈qa.erase (0:ZMod Q),‖Fc m1‖*vq (Q.gcd m1.val:ℝ):=by rw[qd];apply q6 rfl;intro m1 _;ring
 _ <=(Q:ℝ)*B*((Q:ℝ)*(Q.divisors.card:ℝ)*Dlog):=by
   gcongr;exact i (lc:ℤ) Lc ho
 _ = (Q:ℝ)^2*(Q.divisors.card:ℝ)*Dlog*B:=by ring}
 have hr :‖∑ m2∈qa.erase (0:ZMod Q),Fc 0*Fv m2*q4f h u S G0 0 m2‖<=(Q:ℝ)^2*(Q.divisors.card:ℝ)*Dlog*B:=by{
have h6:‖Fc 0‖<=(Q:ℝ):=by rw[h5,bh];exact_mod_cast ho
calc
 ‖∑ m2∈qa.erase (0:ZMod Q),Fc 0*Fv m2*q4f h u S G0 0 m2‖
  <= ∑ m2∈qa.erase (0:ZMod Q),‖Fc 0‖*‖Fv m2‖*‖q4f h u S G0 0 m2‖:=by
   refine (zh _ _).trans (qc fun m2 _=>?_);rw[vn,vn]
 _ <=∑ m2∈qa.erase (0:ZMod Q),(Q:ℝ)*‖Fv m2‖*(B*vq (Q.gcd m2.val:ℝ)):=by{
apply qc;intro m2 _
exact ql (q7 h6 (v7 _))
 (v 0 m2) (v7 _) (by positivity)}
 _ = (Q:ℝ)*B*∑ m2∈qa.erase (0:ZMod Q),‖Fv m2‖*vq (Q.gcd m2.val:ℝ):=by rw[qd];apply q6 rfl;intro m2 _;ring
 _ <=(Q:ℝ)*B*((Q:ℝ)*(Q.divisors.card:ℝ)*Dlog):=by
   gcongr;exact i (lv:ℤ) Lv hp
 _ = (Q:ℝ)^2*(Q.divisors.card:ℝ)*Dlog*B:=by ring}
 have ht :‖∑ m1∈qa.erase (0:ZMod Q),∑ m2∈qa.erase (0:ZMod Q),Fc m1*Fv m2*q4f h u S G0 m1 m2‖<=(Q:ℝ)^2*(Q.divisors.card:ℝ)*Dlog^2*B:=by{
calc
 _ <=∑ m1∈qa.erase (0:ZMod Q),∑ m2∈qa.erase (0:ZMod Q),‖Fc m1‖*‖Fv m2‖*(B*vq (Q.gcd m2.val:ℝ)):=by
   refine (zh _ _).trans (qc fun m1 _=>?_);refine (zh _ _).trans (qc fun m2 _=>?_);rw[vn,vn];exact q5 (v m1 m2) (by positivity)
 _ = (∑ m1∈qa.erase (0:ZMod Q),‖Fc m1‖)*(B*∑ m2∈qa.erase (0:ZMod Q),‖Fv m2‖*vq (Q.gcd m2.val:ℝ)):=by
   rw[vj];apply q6 rfl;intro m1 _;rw[wy B,<-w8,qd,vj];apply q6 rfl;intro m2 _;ring
 _ <=((Q:ℝ)*Dlog)*(B*((Q:ℝ)*(Q.divisors.card:ℝ)*Dlog)):=by{
gcongr
. exact h9 (lc:ℤ) Lc ho
. exact i (lv:ℤ) Lv hp}
 _ = (Q:ℝ)^2*(Q.divisors.card:ℝ)*Dlog^2*B:=by ring}
 have hy :‖(∑ m1∈qa.erase (0:ZMod Q),Fc m1*Fv 0*q4f h u S G0 m1 0)+(∑ m2∈qa.erase (0:ZMod Q),Fc 0*Fv m2*q4f h u S G0 0 m2)+(∑ m1∈qa.erase (0:ZMod Q),∑ m2∈qa.erase (0:ZMod Q),Fc m1*Fv m2*q4f h u S G0 m1 m2)‖<=6*(Q:ℝ)^2*(Q.divisors.card:ℝ)*Dlog^2*B:=by{
have kd:Dlog<=Dlog^2:=by nlinarith
have h1:=(k9 _ _).trans (zb ((k9 _ _).trans (zb hq hr)) ht)
have u2:(Q:ℝ)^2*(Q.divisors.card:ℝ)*Dlog*B<=(Q:ℝ)^2*(Q.divisors.card:ℝ)*Dlog^2*B:=by
 have : 0<=(Q:ℝ)^2*(Q.divisors.card:ℝ)*B:=(by positivity);nlinarith
nlinarith}
 calc
  ((Q:ℝ)^2)⁻¹*‖_‖
   <= ((Q:ℝ)^2)⁻¹*(6*(Q:ℝ)^2*(Q.divisors.card:ℝ)*Dlog^2*B):=
    q5 hy (by positivity)
  _ = 6*((Q.divisors.card:ℝ)*Dlog)^2*(S1:ℝ)*vq (u:ℝ):=by
    dsimp only[B];field_simp [k0.ne']
lemma qdv {h u S:ℕ} [NeZero u] [NeZero S]
  (hS:Squarefree S) (hg:S.Coprime h) (hm:u.Coprime h)
  (G0:MatResidue S h) (hl:(u:ZMod S)=G0.u0)
  (z hc i l:ℕ) (hf:(q9 z hc).card<=u*S) :
  |(q3e h u S G0 z hc i l:ℝ) - ((q9 z hc).card:ℝ)*((q9 i l).card:ℝ)*((qdg h u S G0).card:ℝ)/((u*S:ℕ):ℝ)^2|<=((((q9 i l).card:ℝ)/((u*S:ℕ):ℝ))+1)*(6*(((u*S).divisors.card:ℝ)*(3+2*q3 (u*S:ℕ)))^2*(u.gcd S:ℝ)*vq (u:ℝ)):=by
 set Q:=u*S;have o:0< Q:=yf (NeZero.pos u) (NeZero.pos S);have hr:(0:ℝ)<(Q:ℝ):=wc.mpr o;set E:=6*((Q.divisors.card:ℝ)*(3+2*q3 (Q:ℕ)))^2*(u.gcd S:ℝ)*vq (u:ℝ)
 have he:0<=E:=by
  have j0:0<=q3 (Q:ℝ):=w7 (by exact_mod_cast o)
  dsimp only[E];positivity
 suffices hgen:∀ n:ℕ,∀ i l:ℕ,(q9 i l).card/Q<=n->
    |(q3e h u S G0 z hc i l:ℝ) - ((q9 z hc).card:ℝ)*((q9 i l).card:ℝ)*((qdg h u S G0).card:ℝ)/(Q:ℝ)^2|<=((n:ℝ)+1)*E by
  have h0:=hgen ((q9 i l).card/Q) i l zo
  have ho:(((q9 i l).card/Q:ℕ):ℝ)<=((q9 i l).card:ℝ)/(Q:ℝ):=by
    rw[wd hr];exact_mod_cast fq (q9 i l).card Q
  exact h0.trans (q7 (by linarith) he)
 intro n
 induction n with
 | zero=>
  intro i l hd
  have hb:(q9 i l).card<=Q:=by
    have : (q9 i l).card< Q:=(Nat.div_eq_zero_iff_lt o).mp (Nat.le_zero.mp hd);exact this.le
  simpa only [k7,m7,zf] using q6y hS hg hm G0 hl z hc i l hf hb
 | succ n ih=>
  intro i l hd
  by_cases hb:(q9 i l).card<=Q
  . have h1:=q6y hS hg hm G0 hl z hc i l hf hb;have jb:(1:ℝ)<=((n+1:ℕ):ℝ)+1:=(by push_cast;linarith);exact h1.trans (by nlinarith)
  {
have ja:Q<(q9 i l).card:=lt_of_not_ge hb
have hn:(q9 i l).card=l+1-i:=m3 i l;have hq:i+Q-1< l:=(by omega);have h4:q9 i l=q9 i (i+Q-1)∪q9 (i+Q) l:=(by ext x;simp only[qk,bp];omega)
have h8:Disjoint (q9 i (i+Q-1)) (q9 (i+Q) l):=by
 rw[wr];intro x hy hz;simp only[qk] at hy hz;omega
have h3:(q9 i (i+Q-1)).card=Q:=(by rw[m3];omega);have v:(q9 i l).card=(q9 i (i+Q-1)).card+(q9 (i+Q) l).card:=(by rw[h4,pu h8])
have h5:q3e h u S G0 z hc i l=q3e h u S G0 z hc i (i+Q-1)+q3e h u S G0 z hc (i+Q) l:=by{
unfold q3e
have h7 :q9 z hc ×ˢ q9 i l=(q9 z hc ×ˢ q9 i (i+Q-1)) ∪
   (q9 z hc ×ˢ q9 (i+Q) l):=by
 rw[h4,Finset.product_union]
have h9:Disjoint
  (q9 z hc ×ˢ q9 i (i+Q-1))
  (q9 z hc ×ˢ q9 (i+Q) l):=by
 rw[wr];intro p hu hw;exact wr.mp h8 (v9.mp hu).2 (v9.mp hw).2
rw[h7,Finset.filter_union,pu (h9.mono (zp _ _) (zp _ _))]}
have h6:(q9 (i+Q) l).card/Q<=n:=by
 have ha:(q9 i l).card=Q+(q9 (i+Q) l).card:=(by rw[v,h3]);have hp:(q9 i l).card/Q=(q9 (i+Q) l).card/Q+1:=(by rw[ha,xm,Nat.add_div_right _ o]);omega
have hi:=q6y hS hg hm G0 hl z hc i (i+Q-1)
 hf (le_of_eq h3)
have hj:=ih (i+Q) l h6
have h2 :(q3e h u S G0 z hc i l:ℝ) - ((q9 z hc).card:ℝ)*((q9 i l).card:ℝ)*((qdg h u S G0).card:ℝ)/(Q:ℝ)^2=((q3e h u S G0 z hc i (i+Q-1):ℝ) - ((q9 z hc).card:ℝ)*((q9 i (i+Q-1)).card:ℝ)*((qdg h u S G0).card:ℝ)/(Q:ℝ)^2)+((q3e h u S G0 z hc (i+Q) l:ℝ) - ((q9 z hc).card:ℝ)*((q9 (i+Q) l).card:ℝ)*((qdg h u S G0).card:ℝ)/(Q:ℝ)^2):=by
 rw[h5,v];push_cast;ring
rw[h2]
calc
 |_+_|<=|_|+|_|:=lf _ _
 _ <=E+((n:ℝ)+1)*E:=zb hi hj
 _ = (((n+1:ℕ):ℝ)+1)*E:=by push_cast;ring}
def q2x (h S:ℕ) (G0:MatResidue S h)
  (A B0 a1 b1 a2 b2 a3 b3:ℝ):ℕ:=
 ((q9 ⌈A*a1⌉₊ ⌊A*b1⌋₊ ×ˢ q9 ⌈B0*a2⌉₊ ⌊B0*b2⌋₊).filter fun uv=>uv.1.Coprime uv.2/\uv.1.Coprime h/\q2p S h G0 uv.1 uv.2/\a3*(uv.1:ℝ)<=(q0f h uv.1 uv.2:ℝ)/\(q0f h uv.1 uv.2:ℝ)<=b3*(uv.1:ℝ)).card
def q2f (h S:ℕ) (G0:MatResidue S h)
  (A B0 a1 b1 a2 b2 a3 b3:ℝ):ℕ:=
 ((q9 ⌈A*a1⌉₊ ⌊A*b1⌋₊ ×ˢ q9 ⌈B0*a2⌉₊ ⌊B0*b2⌋₊).filter fun uv=>uv.1.Coprime uv.2/\uv.2.Coprime h/\q2p S h G0 uv.1 uv.2/\a3*(uv.1:ℝ)<=(q0f h uv.1 uv.2:ℝ)/\(q0f h uv.1 uv.2:ℝ)<=b3*(uv.1:ℝ)).card
def q5g (h S:ℕ) (G0:MatResidue S h)
  (A B0 a1 b1 a2 b2 a3 b3:ℝ):ℕ:=
 if A<=B0 then q2x h S G0 A B0 a1 b1 a2 b2 a3 b3
 else q2f h S G0 A B0 a1 b1 a2 b2 a3 b3
private lemma q7o {x y:ℝ} (hx:0<=x) (o:x<=y) :
   |((q9 ⌈x⌉₊ ⌊y⌋₊).card:ℝ)-(y-x)|<=2:=by
 have h2:(⌊y⌋₊:ℝ)<=y:=zu (hx.trans o);have h0:y<(⌊y⌋₊:ℝ)+1:=gb y;have v:x<=(⌈x⌉₊:ℝ):=Nat.le_ceil x;have z:(⌈x⌉₊:ℝ)< x+1:=cb hx;rw[m3]
 by_cases h4:⌈x⌉₊<=⌊y⌋₊
 {
have i:((⌊y⌋₊+1 - ⌈x⌉₊:ℕ):ℝ)=(⌊y⌋₊:ℝ)+1-(⌈x⌉₊:ℝ):=by
 have h1:⌈x⌉₊<=⌊y⌋₊+1:=(by omega);rw[di h1,li,b8]
rw[i,d5];constructor <;> linarith}
 {
have l:⌊y⌋₊+1 - ⌈x⌉₊=0:=by omega
rw[l,k7,zero_sub,mi,vz (pn.mpr o)];have h5:(⌊y⌋₊:ℝ)+1<=(⌈x⌉₊:ℝ):=by exact_mod_cast (show ⌊y⌋₊+1<=⌈x⌉₊ by omega)
linarith}
private lemma qli {u:ℕ} (hu:1<=u) {a3 b3:ℝ}
   (h4:0<=a3) (h5:a3<=b3) (h9:b3<=1) :
   |((q9 ⌈a3*(u:ℝ)⌉₊ (min ⌊b3*(u:ℝ)⌋₊ (u-1))).card:ℝ) - (b3-a3)*(u:ℝ)|<=2:=by
 have hd:(0:ℝ)<(u:ℝ):=wc.mpr hu;have h0:0<=b3:=h4.trans h5;have i:(⌊b3*(u:ℝ)⌋₊:ℝ)<=b3*(u:ℝ):=zu (by positivity)
 have h3:b3*(u:ℝ)<(⌊b3*(u:ℝ)⌋₊:ℝ)+1:=gb _;have h1:a3*(u:ℝ)<=(⌈a3*(u:ℝ)⌉₊:ℝ):=Nat.le_ceil _;have h2:(⌈a3*(u:ℝ)⌉₊:ℝ)< a3*(u:ℝ)+1:=cb (by positivity)
 have h7:((min ⌊b3*(u:ℝ)⌋₊ (u-1):ℕ):ℝ)<=b3*(u:ℝ):=by exact_mod_cast (kn (α:=ℝ)).mpr (la _ _) |>.trans i
 have h6:b3*(u:ℝ)-1<=((min ⌊b3*(u:ℝ)⌋₊ (u-1):ℕ):ℝ):=by{
by_cases h:⌊b3*(u:ℝ)⌋₊<=u-1
. rw[min_eq_left h];linarith
. rw[min_eq_right (le_of_not_ge h),di hu,b8];have : b3*(u:ℝ)<=(u:ℝ):=(by nlinarith);linarith}
 rw[m3];set v:=min ⌊b3*(u:ℝ)⌋₊ (u-1);set z:=⌈a3*(u:ℝ)⌉₊
 by_cases ha:z<=v
 {
have l:((v+1-z:ℕ):ℝ)=(v:ℝ)+1-(z:ℝ):=by
 rw[di (by omega),li,b8]
rw[l,d5];constructor <;> nlinarith}
 {
have o:v+1-z=0:=by omega
rw[o,k7,zero_sub,mi,vz (by nlinarith)]
have hb:(v:ℝ)+1<=(z:ℝ):=by exact_mod_cast (show v+1<=z by omega)
nlinarith}
private lemma qkn (L R m:ℕ) (hm:0< m) (r:ZMod m) :
  |(((q9 L R).filter (fun u:ℕ=>(u:ZMod m)=r)).card:ℝ) - ((q9 L R).card:ℝ)/(m:ℝ)|<=1:=by
 have:NeZero m:=⟨hm.ne'⟩
 have h9:(0:ℝ)<(m:ℝ):=wc.mpr hm;let cnt (a n:ℕ):ℕ:=((qi n).filter (fun k=>((a+k:ℕ):ZMod m)=r)).card
 have l:∀ a:ℕ,cnt a m=1:=by{
intro a
have h5:cnt a m=(qa.filter (fun z:ZMod m=>z=r)).card:=by{
unfold cnt;refine cz (fun k _=>((a+k:ℕ):ZMod m)) ?_ ?_ ?_
. intro k hk;simp only[q4,vv,qe,bg] at hk ⊢;exact hk.2
. intro k1 h6 k2 h7 heq;simp only[q4,vv] at h6 h7
  have hb:(k1:ZMod m)=(k2:ZMod m):=by
   push_cast at heq;exact add_left_cancel heq
  have hd:=qt ZMod.val hb;rwa[g4 h6.1,g4 h7.1] at hd
. intro z hz;simp only[q4,qe,bg] at hz;let k:=(z-(a:ZMod m)).val;refine ⟨k,?_,?_⟩
  . simp only[q4,vv];refine ⟨ZMod.val_lt _,?_⟩;push_cast;simp[k,hz]
  . push_cast;simp[k]}
rw[h5,Finset.filter_eq'];simp}
 have h8:∀ a n:ℕ,n<=m->cnt a n<=1:=by{
intro a n hn
calc
  cnt a n<=cnt a m:=wk (xu _ (io hn))
  _ = 1:=l a}
 have h3:∀ a n1 n2:ℕ,cnt a (n1+n2)=cnt a n1+cnt (a+n1) n2:=by{
intro a n1 n2;unfold cnt
have hr:qi (n1+n2)=qi n1∪(qi n2).image (fun k=>n1+k):=by{
ext x;simp only[vv,bp,vl];constructor
. intro hx
  by_cases h1:x< n1
  . exact Or.inl h1
  . exact Or.inr ⟨x-n1,by omega,by omega⟩
. rintro (h1 | ⟨k,hk,rfl⟩) <;> omega}
have h4:Disjoint (qi n1) ((qi n2).image (fun k=>n1+k)):=by
  rw[wr];intro x ht he;simp only[vv,vl] at ht he
  rcases he with ⟨k,_,rfl⟩;omega
rw[hr,Finset.filter_union,pu (h4.mono (zp _ _) (zp _ _))];congr 1;rw[Finset.filter_image,sn _ (fun x y h=>by omega)]
congr 1;ext k;simp[Nat.add_assoc]}
 have ha:∀ a q:ℕ,cnt a (q*m)=q:=by{
intro a q
induction q generalizing a with
| zero=>simp[cnt]
| succ q ih=>
  rw[Nat.succ_mul,xm,h3,l,ih,xm]}
 have h0:((q9 L R).filter (fun u:ℕ=>(u:ZMod m)=r)).card=cnt L (q9 L R).card:=by{
unfold cnt;rw[m3];refine cz (fun u _=>u-L) ?_ ?_ ?_
. intro u hu;simp only[q4,qk,vv] at hu ⊢;exact ⟨by omega,by rw[Nat.add_sub_cancel' hu.1.1];exact hu.2⟩
. intro u1 hp u2 hq heq;simp only[q4,qk] at hp hq;omega
. intro k hk
  simp only[q4,vv] at hk;refine ⟨L+k,?_,by omega⟩
  simp only[q4,qk];exact ⟨⟨by omega,by omega⟩,hk.2⟩}
 rw[h0];set N:=(q9 L R).card;set q:=N/m;set v:=N % m;have hN:N=q*m+v:=by rw[wy];exact (dp N m).symm
 have h2:v< m:=Nat.mod_lt N hm;have i:cnt L N=q+cnt (L+q*m) v:=by rw[hN,h3,ha]
 have o:cnt (L+q*m) v<=1:=h8 _ _ h2.le;rw[i,d5]
 have hl:(q:ℝ)<=(N:ℝ)/(m:ℝ):=by
  rw[wd h9];exact_mod_cast fq N m
 have hj:(N:ℝ)/(m:ℝ)<(q:ℝ)+1:=by{
rw[ma h9]
have : N<(q+1)*m:=by
  have:=dp N m;nlinarith
exact_mod_cast this}
 have hf:(0:ℝ)<=(cnt (L+q*m) v:ℝ):=qf _;have hg:(cnt (L+q*m) v:ℝ)<=1:=by exact_mod_cast o
 push_cast;constructor <;> linarith
set_option maxHeartbeats 800000 in
private theorem qn0 {h S:ℕ} [NeZero S]
   (hh:1<=h) (hS:Squarefree S) (hSh:S.Coprime h)
   (u0:ZMod S) {A a1 b1:ℝ} (hA:2<=A) (ha1:1<=a1) (hab1:a1<=b1) (hb1:b1<=16) :
   |(∑ u∈(q9 ⌈A*a1⌉₊ ⌊A*b1⌋₊).filter (fun u:ℕ=>(u:ZMod S)=u0/\u.Coprime h),∏ p∈u.primeFactors.filter (fun p=>¬ p ∣ S),(1-(p:ℝ)⁻¹)) - A*(b1-a1)*q0d h*(6/v4^2)*(S:ℝ)^2/(q1j S:ℝ)|<=128*(h.divisors.card:ℝ)*(1+q3 A):=by
 classical
 have hh0:h≠0:=by omega
 have hS0:S≠0:=NeZero.ne S;have hS_pos:0< S:=NeZero.pos S;have hSR:(0:ℝ)<(S:ℝ):=wc.mpr hS_pos;have hSh0:S*h≠0:=gw hS0 hh0;have hA_pos:0< A:=by linarith
 have ha1_pos:0< a1:=by linarith
 have hb1_pos:0< b1:=by linarith
 set L1:=⌈A*a1⌉₊;set R1:=⌊A*b1⌋₊
 have hL1_ge2:2<=L1:=by
   have : (2:ℝ)<=A*a1:=(by nlinarith);exact_mod_cast (this.trans (Nat.le_ceil (A*a1)))
 have hR1_le:(R1:ℝ)<=16*A:=(zu (by positivity)).trans (by nlinarith)
 have hlogA_nn:0<=q3 A:=w7 (by linarith)
 have hdiv_h_ge1:(1:ℝ)<=(h.divisors.card:ℝ):=by exact_mod_cast (fz.mpr ⟨1,er.mpr hh0⟩)
 by_cases hemp:R1< L1
 {
have hIcc_emp:q9 L1 R1=∅:=Finset.Icc_eq_empty (by omega)
rw[hIcc_emp,Finset.filter_empty,fc,zero_sub,mi]
have hdiff_le:A*(b1-a1)<=2:=by
 have h1:A*a1<=(L1:ℝ):=Nat.le_ceil _;have h2:(R1:ℝ)+1<=(L1:ℝ):=(by exact_mod_cast hemp);have h3:A*b1<(R1:ℝ)+1:=gb _;have h4:(L1:ℝ)< A*a1+1:=cb (by positivity)
 linarith
have hS2_le_sl2:(S:ℝ)^2<=(q1j S:ℝ):=by{
have hnat:S^2<=q1j S:=by{
have hSprod:(∏ p∈S.primeFactors,p)=S:=q70 hS hS0
conv_lhs=>rw[<-hSprod,<-p8]
unfold q1j;apply co;intro p hp;have hp2:2<=p:=(w5 hp).two_le;have hsq:2*p<=p^2:=(by nlinarith);have h1:p<=p^2-1:=(by omega);nlinarith}
exact_mod_cast hnat}
have hpi_ge:(6/v4^2:ℝ)<=1:=by
 have hpi3:(3:ℝ)< v4:=Real.pi_gt_three;rw[gm (by positivity)]
 nlinarith
have hmain_nn:0<=A*(b1-a1)*q0d h*(6/v4^2)*(S:ℝ)^2/(q1j S:ℝ):=by
 have:=qi4 h;have:=qc6 S;positivity
rw[vz hmain_nn];have hratio:(S:ℝ)^2/(q1j S:ℝ)<=1:=(gm (wc.mpr (qc6 S))).mpr hS2_le_sl2
have hle2:A*(b1-a1)*q0d h*(6/v4^2)*(S:ℝ)^2/(q1j S:ℝ)<=2:=by{
have hSh0:0<=q0d h:=q5x h;have hSh1:q0d h<=1:=q6i h
calc
  _ = (A*(b1-a1))*q0d h*(6/v4^2)*((S:ℝ)^2/(q1j S:ℝ)):=by ring
  _ <=2*1*1*1:=by gcongr
  _ = 2:=by ring}
nlinarith}
 {
have hL1_le_R1:L1<=R1:=rd.mp hemp
have hR1_pos:1<=R1:=by omega
have hterm_eq:∀ u∈q9 L1 R1,(if (u:ZMod S)=u0/\u.Coprime h then ∏ p∈u.primeFactors.filter (fun p=>¬ p ∣ S),(1-(p:ℝ)⁻¹) else 0)=∑ e∈h.divisors,∑ l∈(q9 1 R1).filter (fun l=>l.Coprime (S*h)),if (u:ZMod S)=u0/\e ∣ u/\l ∣ u then ((μ e:ℤ):ℝ)*(((μ l:ℤ):ℝ)/(l:ℝ))
     else 0:=by
 intro u hu;have hu_ge2:2<=u:=c9 hL1_ge2 (qk.mp hu).1;have hu_le_R1:u<=R1:=(qk.mp hu).2;have hu0:u≠0:=(by omega)
 by_cases huS:(u:ZMod S)=u0
 {
simp only[huS,bg]
have hmu_cop:(if u.Coprime h then (1:ℝ) else 0)=∑ e∈h.divisors,if e ∣ u then ((μ e:ℤ):ℝ) else 0:=by{
have h1:(∑ e∈(u.gcd h).divisors,((μ e:ℤ):ℝ))=if u.gcd h=1 then 1 else 0:=by{
have hz:((μ:ArithmeticFunction ℤ)*↑zeta) (u.gcd h)=∑ e∈(u.gcd h).divisors,μ e:=et
have hmo:=qt (fun F:ArithmeticFunction ℤ=>F (u.gcd h))
 ej
rw[hz] at hmo
have hcast:(∑ e∈(u.gcd h).divisors,((μ e:ℤ):ℝ))=
  (((1:ArithmeticFunction ℤ) (u.gcd h):ℤ):ℝ):=by exact_mod_cast hmo
rw[hcast]
by_cases h1:u.gcd h=1
. simp[h1]
. simp[h1,ArithmeticFunction.one_apply_ne h1]}
have hcop_eq:(if u.Coprime h then (1:ℝ) else 0)=if u.gcd h=1 then 1 else 0:=rfl;rw[hcop_eq,<-h1,<-wb];apply q6 _ (fun _ _=>rfl);ext e;simp only[q4,ww];have hgcd0:u.gcd h≠0:=(df h (by omega)).ne'
simp only[Nat.dvd_gcd_iff,hgcd0,hh0,ne_eq,not_false_eq_true,and_true]
tauto}
have hprod_l :(∑ l∈(q9 1 R1).filter (fun l=>l.Coprime (S*h)),if l ∣ u then ((μ l:ℤ):ℝ)/(l:ℝ) else 0)=∏ p∈u.primeFactors.filter (fun p=>¬ p ∣ S*h),(1-(p:ℝ)⁻¹):=by{
rw[<-qf5 hu0 hSh0,<-wb];apply q6 _ (fun _ _=>rfl);ext l;simp only[q4,qk,ww];constructor
. rintro ⟨⟨⟨hl1,_⟩,hlcop⟩,hlu⟩;exact ⟨⟨hlu,hu0⟩,hlcop⟩
. rintro ⟨⟨hlu,_⟩,hlcop⟩
  have hl_pos:1<=l:=rr hlu (by omega)
  have hl_le:l<=R1:=(g6 (by omega) hlu).trans hu_le_R1
  exact ⟨⟨⟨hl_pos,hl_le⟩,hlcop⟩,hlu⟩}
have hfactor :(∑ e∈h.divisors,∑ l∈(q9 1 R1).filter (fun l=>l.Coprime (S*h)),if e ∣ u/\l ∣ u then ((μ e:ℤ):ℝ)*(((μ l:ℤ):ℝ)/(l:ℝ)) else 0)=(∑ e∈h.divisors,if e ∣ u then ((μ e:ℤ):ℝ) else 0)*(∑ l∈(q9 1 R1).filter (fun l=>l.Coprime (S*h)),if l ∣ u then ((μ l:ℤ):ℝ)/(l:ℝ) else 0):=by
  rw[vj];apply q6 rfl;intro e _;rw[qd];apply q6 rfl;intro l _
  by_cases he:e ∣ u <;> by_cases hl:l ∣ u <;> simp[he,hl]
rw[hfactor,<-hmu_cop,hprod_l]
by_cases huc:u.Coprime h
. rw[v8 huc,v8 huc,zf];apply vx _ (fun _ _=>rfl);ext p;simp only[q4];constructor
  {
rintro ⟨hp,hpS⟩;refine ⟨hp,fun hpSh=>?_⟩;have hpr:=w5 hp
rcases hpr.dvd_mul.mp hpSh with hpS' | hph
. exact hpS hpS'
. exact hpr.not_dvd_one (huc.gcd_eq_one ▸ bo (bq hp) hph)}
  . rintro ⟨hp,hpSh⟩;exact ⟨hp,fun hpS=>hpSh (hpS.trans (v6 S h))⟩
. simp[huc]}
 . simp[huS]
rw[wb,q6 rfl hterm_eq];rw[qo]
have hswap2 :(∑ e∈h.divisors,∑ u∈q9 L1 R1,∑ l∈(q9 1 R1).filter (fun l=>l.Coprime (S*h)),if (u:ZMod S)=u0/\e ∣ u/\l ∣ u then ((μ e:ℤ):ℝ)*(((μ l:ℤ):ℝ)/(l:ℝ)) else 0)=∑ e∈h.divisors,∑ l∈(q9 1 R1).filter (fun l=>l.Coprime (S*h)),((μ e:ℤ):ℝ)*(((μ l:ℤ):ℝ)/(l:ℝ))*(((q9 L1 R1).filter (fun u:ℕ=>(u:ZMod S)=u0/\e ∣ u/\l ∣ u)).card:ℝ):=by
 apply q6 rfl;intro e _;rw[qo];apply q6 rfl;intro l _;rw[Finset.sum_ite,cp,dk,qz,w4,wy]
rw[hswap2]
have hap_count:∀ e∈h.divisors,∀ l∈(q9 1 R1).filter (fun l=>l.Coprime (S*h)),
   |(((q9 L1 R1).filter (fun u:ℕ=>(u:ZMod S)=u0/\e ∣ u/\l ∣ u)).card:ℝ) - A*(b1-a1)/((e:ℝ)*(l:ℝ)*(S:ℝ))|<=3:=by
 intro e he l hl;have he_dvd:e ∣ h:=(ww.mp he).1;have he_pos:0< e:=rr he_dvd (by omega)
 have hl_mem:=q4.mp hl;have hl_pos:0< l:=(qk.mp hl_mem.1).1;have hl_cop:l.Coprime (S*h):=hl_mem.2;have hcop_el:e.Coprime l:=(hl_cop.coprime_dvd_right (he_dvd.trans (gz h S))).symm;have hcop_eS:e.Coprime S:=(hSh.coprime_dvd_right he_dvd).symm;have hcop_lS:l.Coprime S:=hl_cop.coprime_dvd_right (v6 S h);have hcop_el_S:(e*l).Coprime S:=hcop_eS.mul_left hcop_lS;let m:=(e*l)*S;have hm_pos:0< m:=yf (yf he_pos hl_pos) hS_pos;let r:ZMod m:=(ZMod.chineseRemainder hcop_el_S).symm (0,u0)
 have hfilt_eq :(q9 L1 R1).filter (fun u:ℕ=>(u:ZMod S)=u0/\e ∣ u/\l ∣ u)=(q9 L1 R1).filter (fun u:ℕ=>(u:ZMod m)=r):=by{
apply Finset.filter_congr;intro u _;constructor
. rintro ⟨huS,heu,hlu⟩;apply (ZMod.chineseRemainder hcop_el_S).injective;rw[RingEquiv.apply_symm_apply];apply yk
  . simp only[nc,Prod.fst_natCast,nj];exact hcop_el.mul_dvd_of_dvd_of_dvd heu hlu
  . simp only[nc,Prod.snd_natCast];exact huS
. intro hur;have hcrt:=qt (ZMod.chineseRemainder hcop_el_S) hur;rw[RingEquiv.apply_symm_apply] at hcrt;have h1:(u:ZMod (e*l))=0:=(by simpa using qt Prod.fst hcrt);have h2:(u:ZMod S)=u0:=(by simpa using qt Prod.snd hcrt);have hel_u:e*l ∣ u:=(nj u (e*l)).mp h1;exact ⟨h2,(v6 e l).trans hel_u,(gz l e).trans hel_u⟩}
 rw[hfilt_eq];have h1:=qkn L1 R1 m hm_pos r;have h2:=q7o (x:=A*a1) (y:=A*b1) (by positivity) (by nlinarith)
 have hm_ge1:(1:ℝ)<=(m:ℝ):=(by exact_mod_cast hm_pos);have hm_cast:(m:ℝ)=(e:ℝ)*(l:ℝ)*(S:ℝ):=(by push_cast [m];ring);rw[hm_cast] at h1
 calc
   |(((q9 L1 R1).filter (fun u:ℕ=>(u:ZMod m)=r)).card:ℝ) - A*(b1-a1)/((e:ℝ)*(l:ℝ)*(S:ℝ))|
     <= |(((q9 L1 R1).filter (fun u:ℕ=>(u:ZMod m)=r)).card:ℝ) - ((q9 L1 R1).card:ℝ)/((e:ℝ)*(l:ℝ)*(S:ℝ))|+
       |(((q9 L1 R1).card:ℝ)-A*(b1-a1))/((e:ℝ)*(l:ℝ)*(S:ℝ))|:=by
       have:=lf
        ((((q9 L1 R1).filter (fun u:ℕ=>(u:ZMod m)=r)).card:ℝ) - ((q9 L1 R1).card:ℝ)/((e:ℝ)*(l:ℝ)*(S:ℝ)))
        ((((q9 L1 R1).card:ℝ)-A*(b1-a1))/((e:ℝ)*(l:ℝ)*(S:ℝ)))
       simpa[sub_div] using this
   _ <=1+2:=by{
apply zb h1;have hden_pos:0<(e:ℝ)*(l:ℝ)*(S:ℝ):=(by rw[<-hm_cast];positivity);rw[fu,wi hden_pos,vy hden_pos];have h2':|((q9 L1 R1).card:ℝ)-A*(b1-a1)|<=2:=(by simpa[u7] using h2);have : (2:ℝ)<=2*((e:ℝ)*(l:ℝ)*(S:ℝ)):=(by nlinarith [hm_cast]);exact h2'.trans this}
   _ = 3:=by norm_num
let MainTrunc:ℝ:=(A*(b1-a1)/(S:ℝ))*(∑ e∈h.divisors,((μ e:ℤ):ℝ)/(e:ℝ))*(∑ l∈(q9 1 R1).filter (fun l=>l.Coprime (S*h)),((μ l:ℤ):ℝ)/(l:ℝ)^2)
have hMainTrunc_eq :MainTrunc=∑ e∈h.divisors,∑ l∈(q9 1 R1).filter (fun l=>l.Coprime (S*h)),((μ e:ℤ):ℝ)*(((μ l:ℤ):ℝ)/(l:ℝ))*(A*(b1-a1)/((e:ℝ)*(l:ℝ)*(S:ℝ))):=by
 dsimp only[MainTrunc];rw[qd (s:=h.divisors),vj];apply q6 rfl;intro e _;rw[qd];apply q6 rfl;intro l _;ring
have herr_ap :
   |(∑ e∈h.divisors,∑ l∈(q9 1 R1).filter (fun l=>l.Coprime (S*h)),((μ e:ℤ):ℝ)*(((μ l:ℤ):ℝ)/(l:ℝ))*(((q9 L1 R1).filter (fun u:ℕ=>(u:ZMod S)=u0/\e ∣ u/\l ∣ u)).card:ℝ)) - MainTrunc|<=
   3*(h.divisors.card:ℝ)*(1+q3 (R1:ℝ)):=by
 rw[hMainTrunc_eq,<-ym]
 calc
   _ <=∑ e∈h.divisors,
        |∑ l∈(q9 1 R1).filter (fun l=>l.Coprime (S*h)),((μ e:ℤ):ℝ)*(((μ l:ℤ):ℝ)/(l:ℝ))*((((q9 L1 R1).filter (fun u:ℕ=>(u:ZMod S)=u0/\e ∣ u/\l ∣ u)).card:ℝ) - A*(b1-a1)/((e:ℝ)*(l:ℝ)*(S:ℝ)))|:=by
       refine (zv _ _).trans (qc fun e _=>?_);rw[<-ym];apply le_of_eq;congr 1;apply q6 rfl;intro l _;ring
   _ <=∑ e∈h.divisors,∑ l∈(q9 1 R1).filter (fun l=>l.Coprime (S*h)),3*(l:ℝ)⁻¹:=by{
apply qc;intro e he;refine (zv _ _).trans (qc fun l hl=>?_);have hl_nn:(0:ℝ)<=(l:ℝ):=qf l;rw[gk,gk,fu,vz hl_nn];have hmue:|((μ e:ℤ):ℝ)|<=1:=(by exact_mod_cast yh (n:=e));have hmul:|((μ l:ℤ):ℝ)|<=1:=(by exact_mod_cast yh (n:=l));have hap:=hap_count e he l hl
have h1:|((μ e:ℤ):ℝ)| * (|((μ l:ℤ):ℝ)| / (l:ℝ))<=(l:ℝ)⁻¹:=by
 have h0:|((μ e:ℤ):ℝ)| * |((μ l:ℤ):ℝ)|<=1:=(by nlinarith [z9 ((μ e:ℤ):ℝ),z9 ((μ l:ℤ):ℝ)]);rw[z7,<-w8];exact (q7 h0 (fl.mpr hl_nn)).trans_eq (zf _)
have h2:|((μ e:ℤ):ℝ)| * (|((μ l:ℤ):ℝ)| / (l:ℝ))*
  |(((q9 L1 R1).filter (fun u:ℕ=>(u:ZMod S)=u0/\e ∣ u/\l ∣ u)).card:ℝ) - A*(b1-a1)/((e:ℝ)*(l:ℝ)*(S:ℝ))|<=(l:ℝ)⁻¹*3:=
 ql h1 hap (z9 _) (fl.mpr (qf l))
linarith}
   _ <=∑ _e∈h.divisors,3*(1+q3 (R1:ℝ)):=by{
apply qc;intro e _;rw[<-qd];apply q5 _ (by norm_num)
calc
 (∑ l∈(q9 1 R1).filter (fun l=>l.Coprime (S*h)),(l:ℝ)⁻¹)
  <= ∑ l∈q9 1 R1,(l:ℝ)⁻¹:=
   wu (zp _ _) (fun _ _ _=>by positivity)
 _ = (harmonic R1:ℝ):=by
   rw[harmonic_eq_sum_Icc,Rat.cast_sum];simp[jg,Rat.cast_natCast]
 _ <=1+q3 (R1:ℝ):=harmonic_le_one_add_log R1}
   _ = 3*(h.divisors.card:ℝ)*(1+q3 (R1:ℝ)):=by rw[qz,w4];ring
have hsum_e_eq:(∑ e∈h.divisors,((μ e:ℤ):ℝ)/(e:ℝ))=∏ p∈h.primeFactors,(1-(p:ℝ)⁻¹):=by
 have hsub:h.divisors.filter (fun d=>d.primeFactors⊆h.primeFactors)=h.divisors:=by
   apply Finset.filter_true_of_mem;intro d hd;exact Nat.primeFactors_mono (ww.mp hd).1 hh0
 rw[<-hsub,qac hh0 h.primeFactors Subset.rfl]
have hMainInf_eq :(A*(b1-a1)/(S:ℝ))*(∑ e∈h.divisors,((μ e:ℤ):ℝ)/(e:ℝ))*(∑' l:ℕ,if l.Coprime (S*h) then ((μ l:ℤ):ℝ)/(l:ℝ)^2 else 0)=A*(b1-a1)*q0d h*(6/v4^2)*(S:ℝ)^2/(q1j S:ℝ):=by{
rw[hsum_e_eq,qi8 hSh0];have heul:=qo5 hS hS0 hh0 hSh
calc
  _ = (A*(b1-a1)*(S:ℝ)^2)*((∏ p∈h.primeFactors,(1-(p:ℝ)⁻¹))*((6/v4^2)*(∏ p∈(S*h).primeFactors,(1-((p:ℝ)^2)⁻¹))⁻¹)/(S:ℝ)^3):=by field_simp [hSR.ne']
  _ = (A*(b1-a1)*(S:ℝ)^2)*
      (q0d h*(6/v4^2)/(q1j S:ℝ)):=by rw[heul]
  _ = _:=by ring}
have hprod_e_le:|∑ e∈h.divisors,((μ e:ℤ):ℝ)/(e:ℝ)|<=1:=by{
rw[hsum_e_eq,vz]
. apply q9k
  {
intro p hp
have hp2:(2:ℝ)<=(p:ℝ):=(by exact_mod_cast (w5 hp).two_le);have : (p:ℝ)⁻¹<=1/2:=by rw[l9 (by linarith) (by norm_num)];linarith
linarith}
  . intro p hp;linarith [fl.mpr (qf (α:=ℝ) p)]
. apply zt
  intro p hp;have hp2:(2:ℝ)<=(p:ℝ):=(by exact_mod_cast (w5 hp).two_le);have : (p:ℝ)⁻¹<=1/2:=by rw[l9 (by linarith) (by norm_num)];linarith
  linarith}
have hR1_ge:A/2<=(R1:ℝ):=by
 have h1:A*b1<(R1:ℝ)+1:=gb _;have h2:A<=A*b1:=(by nlinarith);linarith
have herr_tail :
   |MainTrunc-A*(b1-a1)*q0d h*(6/v4^2)*(S:ℝ)^2/(q1j S:ℝ)|<=64:=by
 rw[<-hMainInf_eq];have hfac:MainTrunc-(A*(b1-a1)/(S:ℝ))*(∑ e∈h.divisors,((μ e:ℤ):ℝ)/(e:ℝ))*(∑' l:ℕ,if l.Coprime (S*h) then ((μ l:ℤ):ℝ)/(l:ℝ)^2 else 0)=(A*(b1-a1)/(S:ℝ))*(∑ e∈h.divisors,((μ e:ℤ):ℝ)/(e:ℝ))*((∑ l∈(q9 1 R1).filter (fun l=>l.Coprime (S*h)),((μ l:ℤ):ℝ)/(l:ℝ)^2) - (∑' l:ℕ,if l.Coprime (S*h) then ((μ l:ℤ):ℝ)/(l:ℝ)^2 else 0)):=(by dsimp only[MainTrunc];ring);rw[hfac,gk,gk];have htail:=qf6 (S*h) R1 hR1_pos;have hS1:(1:ℝ)<=(S:ℝ):=(by exact_mod_cast hS_pos)
 have hAb:|A*(b1-a1)/(S:ℝ)|<=16*A:=by{
have hba:0<=b1-a1:=(by linarith);rw[vz (by positivity)]
rw[vy hSR];nlinarith}
 have h2R:2/(R1:ℝ)<=4/A:=by{
have hR1R_pos:(0:ℝ)<(R1:ℝ):=(by linarith);rw[gs hR1R_pos (by linarith)]
linarith}
 calc
   |A*(b1-a1)/(S:ℝ)| * |∑ e∈h.divisors,((μ e:ℤ):ℝ)/(e:ℝ)| * |_|
     <= (16*A)*1*(4/A):=by{
gcongr;exact htail.trans h2R}
   _ = 64:=by field_simp [(show A≠0 by linarith)];ring
have hlogR1:1+q3 (R1:ℝ)<=4*(1+q3 A):=by{
have hlog16:q3 16<=3:=by{
have h16:(16:ℝ)<=qb 3:=by
  have he:=Real.exp_one_gt_d9;have h2:(2.7:ℝ)<=qb 1:=(by linarith);have hsq:(7:ℝ)<=(qb 1)^2:=(by nlinarith);have h3:qb 3=(qb 1)^3:=(by rw[<-gd];norm_num);rw[h3];nlinarith
exact (we (by norm_num) h16).trans_eq (cm 3)}
have hR1_rpos:(0:ℝ)<(R1:ℝ):=wc.mpr hR1_pos;have hle:q3 (R1:ℝ)<=q3 (16*A):=we hR1_rpos hR1_le;rw[dv (by norm_num) (by linarith)] at hle
linarith}
have htot:=(lf ((∑ e∈h.divisors,∑ l∈(q9 1 R1).filter (fun l=>l.Coprime (S*h)),((μ e:ℤ):ℝ)*(((μ l:ℤ):ℝ)/(l:ℝ))*(((q9 L1 R1).filter (fun u:ℕ=>(u:ZMod S)=u0/\e ∣ u/\l ∣ u)).card:ℝ))-MainTrunc) (MainTrunc-A*(b1-a1)*q0d h*(6/v4^2)*(S:ℝ)^2/(q1j S:ℝ)))
have htot' :
   |(∑ e∈h.divisors,∑ l∈(q9 1 R1).filter (fun l=>l.Coprime (S*h)),((μ e:ℤ):ℝ)*(((μ l:ℤ):ℝ)/(l:ℝ))*(((q9 L1 R1).filter (fun u:ℕ=>(u:ZMod S)=u0/\e ∣ u/\l ∣ u)).card:ℝ)) - A*(b1-a1)*q0d h*(6/v4^2)*(S:ℝ)^2/(q1j S:ℝ)|<=
   |(∑ e∈h.divisors,∑ l∈(q9 1 R1).filter (fun l=>l.Coprime (S*h)),((μ e:ℤ):ℝ)*(((μ l:ℤ):ℝ)/(l:ℝ))*(((q9 L1 R1).filter (fun u:ℕ=>(u:ZMod S)=u0/\e ∣ u/\l ∣ u)).card:ℝ))-MainTrunc|+
   |MainTrunc-A*(b1-a1)*q0d h*(6/v4^2)*(S:ℝ)^2/(q1j S:ℝ)|:=by
 simpa only [sub_add_sub_cancel] using htot
have hsim:=htot'.trans (zb herr_ap herr_tail);have hfin:3*(h.divisors.card:ℝ)*(1+q3 (R1:ℝ))+64<=128*(h.divisors.card:ℝ)*(1+q3 A):=(by nlinarith [hlogR1,hdiv_h_ge1,hlogA_nn]);exact hsim.trans hfin}
set_option maxHeartbeats 1200000 in
theorem qj2 :∃ C:ℝ,0< C/\∀ (h S:ℕ) (G0:MatResidue S h) (A B0 a1 b1 a2 b2 a3 b3:ℝ),1<=h->1<=S->Squarefree S->S.Coprime h->2<=A->A<=B0->1<=a1->a1<=b1->b1<=16->1<=a2->a2<=b2->b2<=16->0<=a3->a3<=b3->b3<=1->
    |(q2x h S G0 A B0 a1 b1 a2 b2 a3 b3:ℝ) - A*B0*(b1-a1)*(b2-a2)*(b3-a3)*q0d h*(6/v4^2)/(q1j S:ℝ)|<=C*(A*B0*(S:ℝ)^2*A^(-(1/100:ℝ))+B0*(h.divisors.card:ℝ)*(1+q3 A)):=by
 obtain ⟨Cdiv,hCdiv_pos,hdiv_loss⟩:=divisors_completion_loss (ε:=(1/200:ℝ)) (by norm_num)
 refine ⟨max (60000*Cdiv^2+50000) 50000,by positivity,?_⟩
 intro h S G0 A B0 a1 b1 a2 b2 a3 b3 hh hS1 hSsf hSh hA hAB ha1 hab1 hb1 ha2 hab2 hb2 ha3 hab3 hb3
 have:NeZero S:=⟨by omega⟩
 have hSR:(0:ℝ)<(S:ℝ):=wc.mpr hS1;have hS_ge1:(1:ℝ)<=(S:ℝ):=by exact_mod_cast hS1
 have hA_pos:0< A:=by linarith
 have hB0_pos:0< B0:=by linarith
 have ha1_pos:0< a1:=by linarith
 have hb1_pos:0< b1:=by linarith
 have ha2_pos:0< a2:=by linarith
 have hb2_pos:0< b2:=by linarith
 have hb3_nn:0<=b3:=ha3.trans hab3;set L1:=⌈A*a1⌉₊;set R1:=⌊A*b1⌋₊;set L2:=⌈B0*a2⌉₊;set R2:=⌊B0*b2⌋₊;set Uset:=(q9 L1 R1).filter (fun u:ℕ=>(u:ZMod S)=G0.u0/\u.Coprime h)
 have hcount_eq:(q2x h S G0 A B0 a1 b1 a2 b2 a3 b3:ℝ)=∑ u∈Uset,(q3e h u S G0 ⌈a3*(u:ℝ)⌉₊ (min ⌊b3*(u:ℝ)⌋₊ (u-1)) L2 R2:ℝ):=by{
rw[<-f9];congr 1;unfold q2x;rw[ik (f:=Prod.fst) (t:=Uset)]
. apply q6 rfl;intro u hu;have hu_mem:=q4.mp hu;have hu_Icc:=qk.mp hu_mem.1
  have hu_ge2:2<=u:=by
    have : (2:ℝ)<=A*a1:=(by nlinarith);exact c9 (by exact_mod_cast (this.trans (Nat.le_ceil _))) hu_Icc.1
  have:NeZero u:=⟨by omega⟩
  unfold q3e;refine cz (fun uv _=>(q0f h u uv.2,uv.2)) ?_ ?_ ?_
  {
intro uv huv;simp only[q4,v9] at huv ⊢
rcases huv with ⟨⟨⟨_,hv⟩,hcop,hch,hcong,hca,hcb⟩,rfl⟩
have hc_lt:q0f h uv.1 uv.2< uv.1:=qap h uv.1 uv.2;refine ⟨⟨qk.mpr ⟨uk.mpr hca,tx (Nat.le_floor hcb) (by omega)⟩,hv⟩,?_⟩
exact (qdy hu_mem.2.2 G0 hu_mem.2.1 hc_lt).mpr ⟨hcop,rfl,hcong⟩}
  . intro uv1 huv1 uv2 huv2 heq;simp only[q4] at huv1 huv2;exact yk (huv1.2.trans huv2.2.symm) (Prod.mk.inj heq).2
  {
intro cv hcv;simp only[q4,v9,qk] at hcv
rcases hcv with ⟨⟨⟨hclo,hchi⟩,hv⟩,hru⟩
have hc_lt:cv.1< u:=(by have:=c9 hchi (fx _ _);omega);obtain ⟨hcop,hc_eq,hcong⟩:=(qdy hu_mem.2.2 G0 hu_mem.2.1 hc_lt).mp hru;refine ⟨(u,cv.2),?_,yk hc_eq.symm rfl⟩;simp only[q4,v9];refine ⟨⟨⟨hu_mem.1,qk.mpr hv⟩,hcop,hu_mem.2.2,hcong,?_,?_⟩,trivial⟩
. rw[<-hc_eq];exact (uk).mp hclo
. rw[<-hc_eq];exact (Nat.le_floor_iff (by positivity)).mp (c9 hchi (la _ _))}
. intro uv huv;have h1:=q4.mp huv;have h2:=v9.mp h1.1;exact q4.mpr ⟨h2.1,h1.2.2.2.1.1,h1.2.2.1⟩}
 let prodU (u:ℕ):ℝ:=∏ p∈u.primeFactors.filter (fun p=>¬ p ∣ S),(1-(p:ℝ)⁻¹)
 have hprodU_le1:∀ u:ℕ,0<=prodU u/\prodU u<=1:=by{
intro u;constructor
. apply zt;intro p hp
  have hp2:(2:ℝ)<=(p:ℝ):=
    by exact_mod_cast (w5 (q4.mp hp).1).two_le
  have : (p:ℝ)⁻¹<=1/2:=by rw[l9 (by linarith) (by norm_num)];linarith
  linarith
. apply q9k
  {
intro p hp
have hp2:(2:ℝ)<=(p:ℝ):=
 by exact_mod_cast (w5 (q4.mp hp).1).two_le
have : (p:ℝ)⁻¹<=1/2:=by rw[l9 (by linarith) (by norm_num)];linarith
linarith}
  . intro p _;linarith [fl.mpr (qf (α:=ℝ) p)]}
 have hLv_approx:|((q9 L2 R2).card:ℝ)-B0*(b2-a2)|<=2:=by
  simpa[u7] using q7o (x:=B0*a2) (y:=B0*b2) (by positivity) (by nlinarith)
 have hLv_le:((q9 L2 R2).card:ℝ)<=17*B0:=by
  have : B0*(b2-a2)<=15*B0:=by nlinarith
  linarith [(d5.mp hLv_approx).2]
 have hper_u:∀ u∈Uset,
    |(q3e h u S G0 ⌈a3*(u:ℝ)⌉₊ (min ⌊b3*(u:ℝ)⌋₊ (u-1)) L2 R2:ℝ) - B0*(b2-a2)*(b3-a3)/(S:ℝ)^2*prodU u|<=
    (200*Cdiv^2*(B0/(u:ℝ)+1)*(u:ℝ)^(51/100:ℝ)*(S:ℝ)^2)+
    (40*B0/(u:ℝ)+4):=by
  intro u hu;have hu_mem:=q4.mp hu;have hu_Icc:=qk.mp hu_mem.1
  have hu_geA:A<=(u:ℝ):=by
    have h1:A<=A*a1:=(by nlinarith);exact h1.trans ((Nat.le_ceil _).trans (by exact_mod_cast hu_Icc.1))
  have hu_le16A:(u:ℝ)<=16*A:=
    (by exact_mod_cast hu_Icc.2:(u:ℝ)<=(R1:ℝ)).trans ((zu (by positivity)).trans (by nlinarith))
  have hu_pos:0< u:=by
    have : (2:ℝ)<=(u:ℝ):=(by linarith);exact_mod_cast (by linarith:(0:ℝ)<(u:ℝ))
  have:NeZero u:=⟨hu_pos.ne'⟩
  have huR_pos:(0:ℝ)<(u:ℝ):=wc.mpr hu_pos;set lc:=⌈a3*(u:ℝ)⌉₊;set hc:=min ⌊b3*(u:ℝ)⌋₊ (u-1)
  have hLc_le_u:(q9 lc hc).card<=u:=by
    rw[m3];have : hc<=u-1:=fx _ _;omega
  have hLc_le_Q:(q9 lc hc).card<=u*S:=hLc_le_u.trans (e4 u hS1)
  have herr_klo:=qdv hSsf hSh hu_mem.2.2 G0 hu_mem.2.1
    lc hc L2 R2 hLc_le_Q
  have hRu_eq:=qp8 hSsf hSh hu_mem.2.2 G0 hu_mem.2.1;have hQ_pos:0< u*S:=yf hu_pos hS1;have hQR_pos:(0:ℝ)<((u*S:ℕ):ℝ):=wc.mpr hQ_pos;have hdl:=hdiv_loss (u*S) hQ_pos;have hS1_le_S:(u.gcd S:ℝ)<=(S:ℝ):=by exact_mod_cast g6 hS1 (yp u S)
  have hsqrt_u:vq (u:ℝ)=(u:ℝ)^(1/2:ℝ):=ux _;have hpow_sq:((((u*S:ℕ):ℝ)^(1/200:ℝ))^2)=((u*S:ℕ):ℝ)^(1/100:ℝ):=by rw[<-qq,<-z3 hQR_pos.le];norm_num
  have hpow_split:((u*S:ℕ):ℝ)^(1/100:ℝ)=(u:ℝ)^(1/100:ℝ)*(S:ℝ)^(1/100:ℝ):=by rw[zj,Real.mul_rpow huR_pos.le hSR.le]
  have hS_pow_le:(S:ℝ)^(1/100:ℝ)<=(S:ℝ):=by{
calc (S:ℝ)^(1/100:ℝ)<=(S:ℝ)^(1:ℝ):=
      qg hS_ge1 (by norm_num)
  _ = (S:ℝ):=za _}
  have hu_pow_comb:(u:ℝ)^(1/100:ℝ)*vq (u:ℝ)=(u:ℝ)^(51/100:ℝ):=by rw[hsqrt_u,<-vh huR_pos];norm_num
  have hE_le :((((q9 L2 R2).card:ℝ)/((u*S:ℕ):ℝ))+1)*(6*(((u*S).divisors.card:ℝ)*(3+2*q3 (u*S:ℕ)))^2*(u.gcd S:ℝ)*vq (u:ℝ))<=200*Cdiv^2*(B0/(u:ℝ)+1)*(u:ℝ)^(51/100:ℝ)*(S:ℝ)^2:=by{
have hfac1:(((q9 L2 R2).card:ℝ)/((u*S:ℕ):ℝ))+1<=17*(B0/(u:ℝ)+1):=by{
have h1:((q9 L2 R2).card:ℝ)/((u*S:ℕ):ℝ)<=(17*B0)/(u:ℝ):=by
 rw[zj,div_mul_eq_div_div]
 calc ((q9 L2 R2).card:ℝ)/(u:ℝ)/(S:ℝ)
      <= ((q9 L2 R2).card:ℝ)/(u:ℝ):=div_le_self (by positivity) hS_ge1
    _ <=(17*B0)/(u:ℝ):=qm hLv_le huR_pos.le
linarith [show (17*B0)/(u:ℝ)=17*(B0/(u:ℝ)) by ring]}
have hfac2 :6*(((u*S).divisors.card:ℝ)*(3+2*q3 (u*S:ℕ)))^2*(u.gcd S:ℝ)*vq (u:ℝ)<=6*Cdiv^2*(u:ℝ)^(51/100:ℝ)*(S:ℝ)^2:=by{
have hdl_nn:0<=((u*S).divisors.card:ℝ)*(3+2*q3 (u*S:ℕ)):=by
 have : 0<=q3 ((u*S:ℕ):ℝ):=w7 (by exact_mod_cast hQ_pos)
 positivity
calc
 _ <=6*(Cdiv*((u*S:ℕ):ℝ)^(1/200:ℝ))^2*(S:ℝ)*vq (u:ℝ):=by gcongr
 _ = 6*Cdiv^2*(((u*S:ℕ):ℝ)^(1/200:ℝ))^2*(S:ℝ)*vq (u:ℝ):=by ring
 _ = 6*Cdiv^2*((u:ℝ)^(1/100:ℝ)*vq (u:ℝ))*((S:ℝ)^(1/100:ℝ)*(S:ℝ)):=by rw[hpow_sq,hpow_split];ring
 _ <=6*Cdiv^2*(u:ℝ)^(51/100:ℝ)*((S:ℝ)*(S:ℝ)):=by
    rw[hu_pow_comb];gcongr
 _ = 6*Cdiv^2*(u:ℝ)^(51/100:ℝ)*(S:ℝ)^2:=by ring}
have h6x17:17*(B0/(u:ℝ)+1)*(6*Cdiv^2*(u:ℝ)^(51/100:ℝ)*(S:ℝ)^2)<=200*Cdiv^2*(B0/(u:ℝ)+1)*(u:ℝ)^(51/100:ℝ)*(S:ℝ)^2:=by
  have hnn:0<=Cdiv^2*(B0/(u:ℝ)+1)*(u:ℝ)^(51/100:ℝ)*(S:ℝ)^2:=(by positivity);nlinarith
exact (ql hfac1 hfac2 (by positivity) (by positivity)).trans h6x17}
  have hLc_approx:=qli (u:=u) hu_pos ha3 hab3 hb3
  have hround :
      |((q9 lc hc).card:ℝ)*((q9 L2 R2).card:ℝ)*((qdg h u S G0).card:ℝ)/((u*S:ℕ):ℝ)^2 - B0*(b2-a2)*(b3-a3)/(S:ℝ)^2*prodU u|<=
      40*B0/(u:ℝ)+4:=by
    have hrew :((q9 lc hc).card:ℝ)*((q9 L2 R2).card:ℝ)*((qdg h u S G0).card:ℝ)/((u*S:ℕ):ℝ)^2 - B0*(b2-a2)*(b3-a3)/(S:ℝ)^2*prodU u=prodU u/((u:ℝ)*(S:ℝ)^2)*((((q9 lc hc).card:ℝ)-(b3-a3)*(u:ℝ))*((q9 L2 R2).card:ℝ)+((b3-a3)*(u:ℝ))*(((q9 L2 R2).card:ℝ)-B0*(b2-a2))):=by{
rw[hRu_eq,zj,b6];field_simp [huR_pos.ne',hSR.ne'];dsimp only[prodU];ring}
    rw[hrew,gk]
    have hfac_le:|prodU u/((u:ℝ)*(S:ℝ)^2)|<=(u:ℝ)⁻¹:=by{
rw[vz (yx (hprodU_le1 u).1 (by positivity))]
have hS2:(1:ℝ)<=(S:ℝ)^2:=by nlinarith
calc prodU u/((u:ℝ)*(S:ℝ)^2)<=1/((u:ℝ)*1):=by{
gcongr;exact (hprodU_le1 u).2}
 _ = (u:ℝ)⁻¹:=by simp}
    have hsum_le :
       |(((q9 lc hc).card:ℝ)-(b3-a3)*(u:ℝ))*((q9 L2 R2).card:ℝ)+((b3-a3)*(u:ℝ))*(((q9 L2 R2).card:ℝ)-B0*(b2-a2))|<=
       34*B0+2*(u:ℝ):=by
      calc
       _ <=|(((q9 lc hc).card:ℝ)-(b3-a3)*(u:ℝ))| * |((q9 L2 R2).card:ℝ)|+
            |(b3-a3)*(u:ℝ)| * |((q9 L2 R2).card:ℝ)-B0*(b2-a2)|:=by
            exact (lf _ _).trans (zb (by rw[gk]) (by rw[gk]))
       _ <=2*(17*B0)+(1*(u:ℝ))*2:=by{
apply zb
. rw[vz (qf (α:=ℝ) (q9 L2 R2).card)];exact ql hLc_approx hLv_le (qf _) (by norm_num)
. rw[vz (by nlinarith)]
  exact ql (by nlinarith) hLv_approx (z9 _) (by positivity)}
       _ = 34*B0+2*(u:ℝ):=by ring
    calc
      _ <=(u:ℝ)⁻¹*(34*B0+2*(u:ℝ)):=
       ql hfac_le hsum_le (z9 _) (by positivity)
      _ = 34*B0/(u:ℝ)+2:=by field_simp [huR_pos.ne']
      _ <=40*B0/(u:ℝ)+4:=by{
have hnn:0<=B0/(u:ℝ):=(by positivity);have h1:34*B0/(u:ℝ)=34*(B0/(u:ℝ)):=(by ring);have h2:40*B0/(u:ℝ)=40*(B0/(u:ℝ)):=(by ring);linarith}
  have htri:=(lf ((q3e h u S G0 lc hc L2 R2:ℝ) - ((q9 lc hc).card:ℝ)*((q9 L2 R2).card:ℝ)*((qdg h u S G0).card:ℝ)/((u*S:ℕ):ℝ)^2) (((q9 lc hc).card:ℝ)*((q9 L2 R2).card:ℝ)*((qdg h u S G0).card:ℝ)/((u*S:ℕ):ℝ)^2 - B0*(b2-a2)*(b3-a3)/(S:ℝ)^2*prodU u));simpa only [sub_add_sub_cancel] using htri.trans (zb (herr_klo.trans hE_le) hround)
 have hU_card:(Uset.card:ℝ)<=17*A:=by{
have hle:Uset.card<=(q9 L1 R1).card:=wk (zp _ _);have hap:=q7o (x:=A*a1) (y:=A*b1) (by positivity) (by nlinarith)
have h1:((q9 L1 R1).card:ℝ)<=A*(b1-a1)+2:=by have:=(d5.mp hap).2;linarith
have h2:A*(b1-a1)<=15*A:=by nlinarith
exact ((kn (α:=ℝ)).mpr hle).trans (by linarith)}
 have hsum_per_u :
    |(q2x h S G0 A B0 a1 b1 a2 b2 a3 b3:ℝ) - (B0*(b2-a2)*(b3-a3)/(S:ℝ)^2)*(∑ u∈Uset,prodU u)|<=
    (40000*Cdiv^2+1500)*A*B0*(S:ℝ)^2*A^(-(1/100:ℝ)):=by
  rw[hcount_eq,qd,<-ym]
  have hterm_uni:∀ u∈Uset,(200*Cdiv^2*(B0/(u:ℝ)+1)*(u:ℝ)^(51/100:ℝ)*(S:ℝ)^2)+(40*B0/(u:ℝ)+4)<=(2000*Cdiv^2+88)*B0*(S:ℝ)^2*A^(-(1/100:ℝ)):=by{
intro u hu;have hu_Icc:=qk.mp (q4.mp hu).1
have hu_geA:A<=(u:ℝ):=
  (show A<=A*a1 by nlinarith).trans ((Nat.le_ceil _).trans (by exact_mod_cast hu_Icc.1))
have hu_le16A:(u:ℝ)<=16*A:=
  (by exact_mod_cast hu_Icc.2:(u:ℝ)<=(R1:ℝ)).trans ((zu (by positivity)).trans (by nlinarith))
have huR_pos:(0:ℝ)<(u:ℝ):=by linarith
have hBu_le:B0/(u:ℝ)+1<=2*(B0/A):=by{
have h1:B0/(u:ℝ)<=B0/A:=yd (by linarith) (by linarith) hu_geA
have h2:(1:ℝ)<=B0/A:=(lg (by linarith)).mpr hAB
linarith}
have hu51_le:(u:ℝ)^(51/100:ℝ)<=5*A^(99/100:ℝ):=by{
have h16_pow:(16:ℝ)^(51/100:ℝ)<=5:=by{
have : (16:ℝ)^(51/100:ℝ)<=(16:ℝ)^(58/100:ℝ):=
   qg (by norm_num) (by norm_num)
have h58:(16:ℝ)^(58/100:ℝ)<=5:=by{
rw[<-Real.rpow_le_rpow_iff (by positivity) (by norm_num) (by norm_num:(0:ℝ)<100)]
rw[<-z3 (by norm_num)]
norm_num}
exact this.trans h58}
have hA_pow:A^(51/100:ℝ)<=A^(99/100:ℝ):=
 qg (by linarith) (by norm_num)
calc
 (u:ℝ)^(51/100:ℝ)<=(16*A)^(51/100:ℝ):=
    z2 huR_pos.le hu_le16A (by norm_num)
 _ = (16:ℝ)^(51/100:ℝ)*A^(51/100:ℝ):=Real.mul_rpow (by norm_num) (by linarith)
 _ <=5*A^(99/100:ℝ):=ql h16_pow hA_pow (by positivity) (by norm_num)}
have hA_split:(B0/A)*A^(99/100:ℝ)=B0*A^(-(1/100:ℝ)):=by
  rw[z7,w8,<-ke A,<-vh (by linarith)]
  norm_num
have hpart1 :200*Cdiv^2*(B0/(u:ℝ)+1)*(u:ℝ)^(51/100:ℝ)*(S:ℝ)^2<=2000*Cdiv^2*B0*(S:ℝ)^2*A^(-(1/100:ℝ)):=by{
calc
 _ <=200*Cdiv^2*(2*(B0/A))*(5*A^(99/100:ℝ))*(S:ℝ)^2:=by gcongr
 _ = 2000*Cdiv^2*((B0/A)*A^(99/100:ℝ))*(S:ℝ)^2:=by ring
 _ = 2000*Cdiv^2*B0*(S:ℝ)^2*A^(-(1/100:ℝ)):=by rw[hA_split];ring}
have hpart2:40*B0/(u:ℝ)+4<=88*B0*(S:ℝ)^2*A^(-(1/100:ℝ)):=by{
have h1:40*B0/(u:ℝ)+4<=44*(B0/A):=by
 have : B0/(u:ℝ)<=B0/A:=yd (by linarith) (by linarith) hu_geA
 have : (1:ℝ)<=B0/A:=(lg (by linarith)).mpr hAB
 linarith [show 40*B0/(u:ℝ)=40*(B0/(u:ℝ)) by ring]
have h2:B0/A<=B0*A^(-(1/100:ℝ)):=by
 rw[z7,<-ke A]
 exact q5
    (qg (by linarith:(1:ℝ)<=A) (by norm_num)) hB0_pos.le
have hS2:(1:ℝ)<=(S:ℝ)^2:=(by nlinarith);have hnn:0<=B0*A^(-(1/100:ℝ)):=(by positivity);nlinarith}
linarith}
  calc
    _ <=∑ u∈Uset,
          |(q3e h u S G0 ⌈a3*(u:ℝ)⌉₊ (min ⌊b3*(u:ℝ)⌋₊ (u-1)) L2 R2:ℝ) - B0*(b2-a2)*(b3-a3)/(S:ℝ)^2*prodU u|:=zv _ _
    _ <=∑ _u∈Uset,(2000*Cdiv^2+88)*B0*(S:ℝ)^2*A^(-(1/100:ℝ)):=qc fun u hu=>(hper_u u hu).trans (hterm_uni u hu)
    _ = (Uset.card:ℝ)*((2000*Cdiv^2+88)*B0*(S:ℝ)^2*A^(-(1/100:ℝ))):=by rw[qz,w4]
    _ <=(17*A)*((2000*Cdiv^2+88)*B0*(S:ℝ)^2*A^(-(1/100:ℝ))):=by{
exact q7 hU_card (by positivity)}
    _ <=(40000*Cdiv^2+1500)*A*B0*(S:ℝ)^2*A^(-(1/100:ℝ)):=by{
have hnn:0<=A*B0*(S:ℝ)^2*A^(-(1/100:ℝ)):=(by positivity);have hnnC:0<=Cdiv^2*A*B0*(S:ℝ)^2*A^(-(1/100:ℝ)):=(by positivity);nlinarith}
 have hmain_u:=qn0 hh hSsf hSh G0.u0 hA ha1 hab1 hb1
 have hmain_err :
    |(B0*(b2-a2)*(b3-a3)/(S:ℝ)^2)*(∑ u∈Uset,prodU u) - A*B0*(b1-a1)*(b2-a2)*(b3-a3)*q0d h*(6/v4^2)/(q1j S:ℝ)|<=
    2048*B0*(h.divisors.card:ℝ)*(1+q3 A):=by
  have hfac :(B0*(b2-a2)*(b3-a3)/(S:ℝ)^2)*(∑ u∈Uset,prodU u) - A*B0*(b1-a1)*(b2-a2)*(b3-a3)*q0d h*(6/v4^2)/(q1j S:ℝ)=(B0*(b2-a2)*(b3-a3)/(S:ℝ)^2)*((∑ u∈Uset,prodU u) - A*(b1-a1)*q0d h*(6/v4^2)*(S:ℝ)^2/(q1j S:ℝ)):=by field_simp [hSR.ne']
  rw[hfac,gk]
  have hcoeff_le:|B0*(b2-a2)*(b3-a3)/(S:ℝ)^2|<=16*B0:=by{
have hb2a2:0<=b2-a2:=(by linarith);have hb3a3:0<=b3-a3:=(by linarith);rw[vz (by positivity)]
have hS2:(1:ℝ)<=(S:ℝ)^2:=(by nlinarith);rw[vy (by positivity)]
have h23:(b2-a2)*(b3-a3)<=16:=(by nlinarith);have hB23:B0*((b2-a2)*(b3-a3))<=16*B0:=(by nlinarith);nlinarith}
  calc
    _ <=(16*B0)*(128*(h.divisors.card:ℝ)*(1+q3 A)):=
      ql hcoeff_le hmain_u (z9 _) (by positivity)
    _ = 2048*B0*(h.divisors.card:ℝ)*(1+q3 A):=by ring
 have htri:=lf
  ((q2x h S G0 A B0 a1 b1 a2 b2 a3 b3:ℝ) - (B0*(b2-a2)*(b3-a3)/(S:ℝ)^2)*(∑ u∈Uset,prodU u))
  ((B0*(b2-a2)*(b3-a3)/(S:ℝ)^2)*(∑ u∈Uset,prodU u) - A*B0*(b1-a1)*(b2-a2)*(b3-a3)*q0d h*(6/v4^2)/(q1j S:ℝ))
 have htri':|(q2x h S G0 A B0 a1 b1 a2 b2 a3 b3:ℝ) - A*B0*(b1-a1)*(b2-a2)*(b3-a3)*q0d h*(6/v4^2)/(q1j S:ℝ)|<=
    |(q2x h S G0 A B0 a1 b1 a2 b2 a3 b3:ℝ) - (B0*(b2-a2)*(b3-a3)/(S:ℝ)^2)*(∑ u∈Uset,prodU u)|+
    |(B0*(b2-a2)*(b3-a3)/(S:ℝ)^2)*(∑ u∈Uset,prodU u) - A*B0*(b1-a1)*(b2-a2)*(b3-a3)*q0d h*(6/v4^2)/(q1j S:ℝ)|:=by
  simpa only [sub_add_sub_cancel] using htri
 have hcomb:=htri'.trans (zb hsum_per_u hmain_err)
 have hC1:40000*Cdiv^2+1500<=max (60000*Cdiv^2+50000) 50000:=
  c9 (by nlinarith) (vk _ _)
 have hC2:(2048:ℝ)<=max (60000*Cdiv^2+50000) 50000:=
  c9 (by norm_num) (vf _ _)
 have hnn1:0<=A*B0*(S:ℝ)^2*A^(-(1/100:ℝ)):=by positivity
 have hnn2:0<=B0*(h.divisors.card:ℝ)*(1+q3 A):=by
  have : 0<=q3 A:=w7 (by linarith);positivity
 exact hcomb.trans (by nlinarith)
private lemma q97 {h u v S:ℕ} (hh:1<=h) (hu:2<=u) (hv:2<=v)
   (ha:u.Coprime v) (hf:v.Coprime h) (hd:h< u*v) (G0:MatResidue S h) :
   let c:=q0f h u v;let d:=q3v h u v
   (0< d/\d<2*v/\d≠v)/\
   (d< v->q0f h v u=v-d/\q3v h v u=u-c/\(q2p S h G0 u v<->q2p S h G0.transpose0 v u))/\
   (v< d->q0f h v u=2*v-d/\q3v h v u=2*u-c/\(q2p S h G0 u v<->q2p S h G0.transpose1 v u)):=by
 have:NeZero u:=⟨by omega⟩
 have:NeZero v:=⟨by omega⟩
 set c:=q0f h u v;set d:=q3v h u v;have z:c< u:=qap h u v;have hdet:u*d=h+v*c:=q6m (h:=h) (by omega) ha
 have h6:0< d:=by
   by_contra h0;have h4:d=0:=(by omega);rw[h4,zk] at hdet;omega
 have i:d<2*v:=by{
have h1:u*d< u*(2*v):=by{
calc u*d=h+v*c:=hdet
 _ < u*v+v*u:=by nlinarith
 _ = u*(2*v):=by ring}
exact Nat.lt_of_mul_lt_mul_left h1}
 have h5:d≠v:=by{
intro h7;rw[h7] at hdet
have hb:v ∣ h:=by
  have h1:v ∣ u*v:=gz v u;have h2:v ∣ v*c:=v6 v c;rw[hdet] at h1;exact (e3 h2).mp h1
have he:v ∣ 1:=hf.gcd_eq_one ▸ bo dvd_rfl hb;have:=g6 (by decide) he
omega}
 refine ⟨⟨h6,i,h5⟩,?_,?_⟩
 {
intro h7
have l:v*(u-c)=h+u*(v-d):=by{
have h1:(v:ℤ)*((u-c:ℕ):ℤ)=(h:ℤ)+(u:ℤ)*((v-d:ℕ):ℤ):=by
 rw[di z.le,di h7.le];have h9:(u:ℤ)*(d:ℤ)=(h:ℤ)+(v:ℤ)*(c:ℤ):=(by exact_mod_cast hdet);linarith
exact_mod_cast h1}
obtain ⟨o,h3⟩:=qjd (h:=h) (by omega) ha.symm (by omega:v-d< v) l
refine ⟨o.symm,h3.symm,?_⟩;simp only[q2p,MatResidue.transpose0,<-o,<-h3];rw[di h7.le,di z.le];constructor
. rintro ⟨hu0,hc0,hv0,h4⟩;exact ⟨hv0,by rw[hv0,h4],hu0,by rw[hu0,hc0]⟩
. rintro ⟨hv0,hvd,hu0,huc⟩;refine ⟨hu0,?_,hv0,?_⟩
  . linear_combination hu0-huc
  . linear_combination hv0-hvd}
 {
intro hvd
have l:v*(2*u-c)=h+u*(2*v-d):=by{
have h1:(v:ℤ)*((2*u-c:ℕ):ℤ)=(h:ℤ)+(u:ℤ)*((2*v-d:ℕ):ℤ):=by
 rw[di (by omega:c<=2*u),di i.le]
 push_cast;have h9:(u:ℤ)*(d:ℤ)=(h:ℤ)+(v:ℤ)*(c:ℤ):=(by exact_mod_cast hdet);linarith
exact_mod_cast h1}
obtain ⟨o,h3⟩:=qjd (h:=h) (by omega) ha.symm (by omega:2*v-d< v) l
refine ⟨o.symm,h3.symm,?_⟩;simp only[q2p,MatResidue.transpose1,<-o,<-h3];rw[di i.le,di (by omega:c<=2*u)]
push_cast;constructor
. rintro ⟨hu0,hc0,hv0,h4⟩;exact ⟨hv0,by rw[hv0,h4],hu0,by rw[hu0,hc0]⟩
. rintro ⟨hv0,hvd,hu0,huc⟩;refine ⟨hu0,?_,hv0,?_⟩
  . linear_combination 2*hu0-huc
  . linear_combination 2*hv0-hvd}
set_option maxHeartbeats 1200000 in
private theorem q6c {h S:ℕ} (G0:MatResidue S h)
  {A B0 a1 b1 a2 b2:ℝ} (hA:2<=A) (hB0:2<=B0) (hh:1<=h) (hh_lt:(h:ℝ)< A*B0)
  (ha1:1<=a1) (hab1:a1<=b1) (_hb1:b1<=16)
  (ha2:1<=a2) (hab2:a2<=b2) (_hb2:b2<=16)
  {p q:ℝ} (hp:0<=p) (hpq:p<=q) (hq:q<=1) :
  let σmin:ℝ:=(h:ℝ)/(A*B0*b1*b2);let σmax:ℝ:=(h:ℝ)/(A*B0*a1*a2)
  (q<=1 - σmax->(q2x h S G0.transpose0 B0 A a2 b2 a1 b1 (max 0 (1-q - σmin)) (min 1 (max 0 (1-p - σmax))):ℝ)<=(((q9 ⌈A*a1⌉₊ ⌊A*b1⌋₊ ×ˢ q9 ⌈B0*a2⌉₊ ⌊B0*b2⌋₊).filter fun uv=>uv.1.Coprime uv.2/\uv.2.Coprime h/\q2p S h G0 uv.1 uv.2/\p*(uv.1:ℝ)<=(q0f h uv.1 uv.2:ℝ)/\(q0f h uv.1 uv.2:ℝ)<=q*(uv.1:ℝ)/\q3v h uv.1 uv.2< uv.2).card:ℝ)/\(q2f h S G0 A B0 a1 b1 a2 b2 p q:ℝ)<=(q2x h S G0.transpose0 B0 A a2 b2 a1 b1 (max 0 (1-q - σmax)) (min 1 (1-p - σmin)):ℝ))/\
  (1 - σmin<=p->(q2x h S G0.transpose1 B0 A a2 b2 a1 b1 (max 0 (2-q - σmin)) (min 1 (max 0 (2-p - σmax))):ℝ)-1<=(((q9 ⌈A*a1⌉₊ ⌊A*b1⌋₊ ×ˢ q9 ⌈B0*a2⌉₊ ⌊B0*b2⌋₊).filter fun uv=>uv.1.Coprime uv.2/\uv.2.Coprime h/\q2p S h G0 uv.1 uv.2/\p*(uv.1:ℝ)<=(q0f h uv.1 uv.2:ℝ)/\(q0f h uv.1 uv.2:ℝ)<=q*(uv.1:ℝ)/\uv.2< q3v h uv.1 uv.2).card:ℝ)/\(q2f h S G0 A B0 a1 b1 a2 b2 p q:ℝ)<=(q2x h S G0.transpose1 B0 A a2 b2 a1 b1 (max 0 (2-q - σmax)) (min 1 (2-p - σmin)):ℝ))/\
  (1 - σmax<=p/\q<=1 - σmin->(q2f h S G0 A B0 a1 b1 a2 b2 p q:ℝ)<=(q2x h S G0.transpose0 B0 A a2 b2 a1 b1 0 (min 1 (σmax - σmin)):ℝ)+(q2x h S G0.transpose1 B0 A a2 b2 a1 b1 (max 0 (1-(σmax - σmin))) 1:ℝ)):=by
 set σmin:ℝ:=(h:ℝ)/(A*B0*b1*b2);set σmax:ℝ:=(h:ℝ)/(A*B0*a1*a2);have hA_pos:0< A:=by linarith
 have hB0_pos:0< B0:=by linarith
 have ha1_pos:0< a1:=by linarith
 have hb1_pos:0< b1:=by linarith
 have ha2_pos:0< a2:=by linarith
 have hb2_pos:0< b2:=by linarith
 have hσmax_lt1:σmax<1:=by{
dsimp only[σmax];rw[div_lt_one (by positivity)]
have ha12:(1:ℝ)<=a1*a2:=by nlinarith
have h1:A*B0<=A*B0*(a1*a2):=by nlinarith
linarith}
 have hσ_bounds:∀ {u v:ℕ},u∈q9 ⌈A*a1⌉₊ ⌊A*b1⌋₊->v∈q9 ⌈B0*a2⌉₊ ⌊B0*b2⌋₊->2<=u/\2<=v/\h< u*v/\σmin<=(h:ℝ)/((u:ℝ)*(v:ℝ))/\(h:ℝ)/((u:ℝ)*(v:ℝ))<=σmax:=by{
intro u v hu hv;have hu_lo:A*a1<=(u:ℝ):=(Nat.le_ceil _).trans ((kn (α:=ℝ)).mpr (qk.mp hu).1);have hu_hi:(u:ℝ)<=A*b1:=((kn (α:=ℝ)).mpr (qk.mp hu).2).trans (zu (by positivity))
have hv_lo:B0*a2<=(v:ℝ):=(Nat.le_ceil _).trans ((kn (α:=ℝ)).mpr (qk.mp hv).1);have hv_hi:(v:ℝ)<=B0*b2:=((kn (α:=ℝ)).mpr (qk.mp hv).2).trans (zu (by positivity))
have hu2:2<=u:=by exact_mod_cast (show (2:ℝ)<=(u:ℝ) by nlinarith)
have hv2:2<=v:=by exact_mod_cast (show (2:ℝ)<=(v:ℝ) by nlinarith)
have huv_gt:(h:ℝ)<(u:ℝ)*(v:ℝ):=by
  have huA:A<=(u:ℝ):=(by nlinarith);have hvB:B0<=(v:ℝ):=(by nlinarith);have : A*B0<=(u:ℝ)*(v:ℝ):=(by nlinarith);linarith
have hh_lt_nat:h< u*v:=by exact_mod_cast huv_gt
have hlo:σmin<=(h:ℝ)/((u:ℝ)*(v:ℝ)):=by{
dsimp only[σmin];apply yd (qf h) (by positivity)
have : (u:ℝ)*(v:ℝ)<=(A*b1)*(B0*b2):=ql hu_hi hv_hi (by positivity) (by positivity)
linarith}
have hhi:(h:ℝ)/((u:ℝ)*(v:ℝ))<=σmax:=by{
dsimp only[σmax];apply yd (qf h) (by positivity)
have : (A*a1)*(B0*a2)<=(u:ℝ)*(v:ℝ):=ql hu_lo hv_lo (by positivity) (by positivity)
linarith}
exact ⟨hu2,hv2,hh_lt_nat,hlo,hhi⟩}
 have hratio_eq:∀ {u v:ℕ},2<=u->2<=v->u.Coprime v->v.Coprime h->h< u*v->(q3v h u v< v->(q0f h v u:ℝ)/(v:ℝ)=1-(q0f h u v:ℝ)/(u:ℝ)-(h:ℝ)/((u:ℝ)*(v:ℝ)))/\(v< q3v h u v->(q0f h v u:ℝ)/(v:ℝ)=2-(q0f h u v:ℝ)/(u:ℝ)-(h:ℝ)/((u:ℝ)*(v:ℝ))):=by{
intro u v hu2 hv2 huv hvh hh_lt_uv;obtain ⟨⟨_,hd_lt2v,_⟩,hq0,hq1⟩:=q97 hh hu2 hv2 huv hvh hh_lt_uv G0
have hdet:(u:ℝ)*(q3v h u v:ℝ)=(h:ℝ)+(v:ℝ)*(q0f h u v:ℝ):=by
  exact_mod_cast q6m (h:=h) (by omega) huv
have huR:(0:ℝ)<(u:ℝ):=by exact_mod_cast (by omega:0< u)
have hvR:(0:ℝ)<(v:ℝ):=by exact_mod_cast (by omega:0< v)
constructor
. intro hdv;rw[(hq0 hdv).1,di hdv.le];field_simp [huR.ne',hvR.ne'];linarith
. intro hvd;rw[(hq1 hvd).1,di hd_lt2v.le];push_cast;field_simp [huR.ne',hvR.ne'];linarith}
 refine ⟨?_,?_,?_⟩
 ·
  intro hq_cut;constructor
  {
exact_mod_cast by{
unfold q2x;refine zy Prod.swap ?_ (fun _ _ _ _ h=>Prod.swap_injective h);rintro ⟨v,u⟩ hvu;simp only[zx,q4,v9,tk] at hvu ⊢
rcases hvu with ⟨⟨hv,hu⟩,hvu_cop,hvh,hcong0,hlo,hhi⟩
obtain ⟨hu2,hv2,hh_uv,hσlo,hσhi⟩:=hσ_bounds hu hv
have:NeZero u:=⟨by omega⟩
have:NeZero v:=⟨by omega⟩
obtain ⟨⟨_,_,hd_ne⟩,hq0,_⟩:=q97 hh hu2 hv2 hvu_cop.symm hvh hh_uv G0;have huR:(0:ℝ)<(u:ℝ):=by exact_mod_cast (by omega:0< u)
have hvR:(0:ℝ)<(v:ℝ):=by exact_mod_cast (by omega:0< v)
have hdv:q3v h u v< v:=by{
by_contra hnot;have hvd:v< q3v h u v:=(by omega);have hrat:=(hratio_eq hu2 hv2 hvu_cop.symm hvh hh_uv).2 hvd
have hcu_lt1:(q0f h u v:ℝ)/(u:ℝ)<1:=
 (div_lt_one huR).mpr (by exact_mod_cast qap h u v)
have hcv_gt:1 - σmax<(q0f h v u:ℝ)/(v:ℝ):=(by linarith);have hcv_le:(q0f h v u:ℝ)/(v:ℝ)<=max 0 (1-p - σmax):=(vy hvR).mpr (hhi.trans (q7 (fx _ _) hvR.le));have hmax_le:max 0 (1-p - σmax)<=1 - σmax:=ty (by linarith) (by linarith)
linarith}
have hrat:=(hratio_eq hu2 hv2 hvu_cop.symm hvh hh_uv).1 hdv;have hlo':1-q - σmin<=(q0f h v u:ℝ)/(v:ℝ):=(wd hvR).mpr ((q7 (vf _ _) hvR.le).trans hlo);have hhi':(q0f h v u:ℝ)/(v:ℝ)<=max 0 (1-p - σmax):=(vy hvR).mpr (hhi.trans (q7 (fx _ _) hvR.le))
have hhi'':(q0f h v u:ℝ)/(v:ℝ)<=1-p - σmax:=by
 have : 0<=1-p - σmax:=(by linarith);rwa[kl this] at hhi'
refine ⟨⟨hu,hv⟩,hvu_cop.symm,hvh,(hq0 hdv).2.2.mpr hcong0,?_,?_,hdv⟩
. exact (wd huR).mp (by linarith)
. exact (vy huR).mp (by linarith)}}
  {
exact_mod_cast by{
unfold q2x q2f;refine zy Prod.swap ?_ (fun _ _ _ _ h=>Prod.swap_injective h);rintro ⟨u,v⟩ huv;simp only[zx,q4,v9,tk] at huv ⊢
rcases huv with ⟨⟨hu,hv⟩,huv_cop,hvh,hcong,hlo,hhi⟩
obtain ⟨hu2,hv2,hh_uv,hσlo,hσhi⟩:=hσ_bounds hu hv
have:NeZero u:=⟨by omega⟩
have:NeZero v:=⟨by omega⟩
obtain ⟨⟨_,_,hd_ne⟩,hq0,_⟩:=q97 hh hu2 hv2 huv_cop hvh hh_uv G0;have huR:(0:ℝ)<(u:ℝ):=by exact_mod_cast (by omega:0< u)
have hvR:(0:ℝ)<(v:ℝ):=by exact_mod_cast (by omega:0< v)
have hcu_hi:(q0f h u v:ℝ)/(u:ℝ)<=q:=(vy huR).mpr hhi;have hcu_lo:p<=(q0f h u v:ℝ)/(u:ℝ):=(wd huR).mpr hlo
have hdv:q3v h u v< v:=by{
have hdet:(u:ℝ)*(q3v h u v:ℝ)=(h:ℝ)+(v:ℝ)*(q0f h u v:ℝ):=by
 exact_mod_cast q6m (h:=h) (by omega) huv_cop
have hle_v:(q3v h u v:ℝ)<=(v:ℝ):=by
 have h1:(q0f h u v:ℝ)/(u:ℝ)+(h:ℝ)/((u:ℝ)*(v:ℝ))<=1:=(by linarith);have h2:(q3v h u v:ℝ)/(v:ℝ)=(q0f h u v:ℝ)/(u:ℝ)+(h:ℝ)/((u:ℝ)*(v:ℝ)):=(by field_simp [huR.ne',hvR.ne'];linarith);exact (gm hvR).mp (h2.le.trans h1)
have hle_nat:q3v h u v<=v:=(by exact_mod_cast hle_v);omega}
have hrat:=(hratio_eq hu2 hv2 huv_cop hvh hh_uv).1 hdv;have hcv_nn:0<=(q0f h v u:ℝ)/(v:ℝ):=(by positivity)
have hcv_le1:(q0f h v u:ℝ)/(v:ℝ)<=1:=
 (gm hvR).mpr (by exact_mod_cast (qap h v u).le)
refine ⟨⟨hv,hu⟩,huv_cop.symm,hvh,(hq0 hdv).2.2.mp hcong,?_,?_⟩
. exact (wd hvR).mp (ty hcv_nn (by linarith))
. exact (vy hvR).mp (tx hcv_le1 (by linarith))}}
 ·
  intro hp_cut;constructor
  {
set Slhs:=(q9 ⌈B0*a2⌉₊ ⌊B0*b2⌋₊ ×ˢ q9 ⌈A*a1⌉₊ ⌊A*b1⌋₊).filter fun vu=>vu.1.Coprime vu.2/\vu.1.Coprime h/\q2p S h G0.transpose1 vu.1 vu.2/\max 0 (2-q - σmin)*(vu.1:ℝ)<=(q0f h vu.1 vu.2:ℝ)/\(q0f h vu.1 vu.2:ℝ)<=min 1 (max 0 (2-p - σmax))*(vu.1:ℝ);set Srhs:=(q9 ⌈A*a1⌉₊ ⌊A*b1⌋₊ ×ˢ q9 ⌈B0*a2⌉₊ ⌊B0*b2⌋₊).filter fun uv=>uv.1.Coprime uv.2/\uv.2.Coprime h/\q2p S h G0 uv.1 uv.2/\p*(uv.1:ℝ)<=(q0f h uv.1 uv.2:ℝ)/\(q0f h uv.1 uv.2:ℝ)<=q*(uv.1:ℝ)/\uv.2< q3v h uv.1 uv.2;set corner:ℕ × ℕ:=(⌊B0*b2⌋₊,⌊A*b1⌋₊)
have hcard_erase:(Slhs.card:ℝ)-1<=((Slhs.erase corner).card:ℝ):=by{
by_cases hc:corner∈Slhs
. have h1:(Slhs.erase corner).card+1=Slhs.card:=ot hc;have h1R:((Slhs.erase corner).card:ℝ)+1=(Slhs.card:ℝ):=(by exact_mod_cast h1);linarith
. rw[Finset.erase_eq_of_notMem hc];linarith}
have hinj:(Slhs.erase corner).card<=Srhs.card:=by{
refine zy Prod.swap ?_ (fun _ _ _ _ h=>Prod.swap_injective h);rintro ⟨v,u⟩ hvu;simp only[zx,gq,Slhs,Srhs,q4,v9,tk] at hvu ⊢
rcases hvu with ⟨hne_corner,⟨hv,hu⟩,hvu_cop,hvh,hcong1,hlo,hhi⟩
obtain ⟨hu2,hv2,hh_uv,hσlo,hσhi⟩:=hσ_bounds hu hv
have:NeZero u:=⟨by omega⟩
have:NeZero v:=⟨by omega⟩
obtain ⟨⟨_,_,hd_ne⟩,_,hq1⟩:=q97 hh hu2 hv2 hvu_cop.symm hvh hh_uv G0;have huR:(0:ℝ)<(u:ℝ):=by exact_mod_cast (by omega:0< u)
have hvR:(0:ℝ)<(v:ℝ):=by exact_mod_cast (by omega:0< v)
have hlo':2-q - σmin<=(q0f h v u:ℝ)/(v:ℝ):=(wd hvR).mpr ((q7 (vf _ _) hvR.le).trans hlo);have hhi':(q0f h v u:ℝ)/(v:ℝ)<=max 0 (2-p - σmax):=(vy hvR).mpr (hhi.trans (q7 (fx _ _) hvR.le))
have hhi'':(q0f h v u:ℝ)/(v:ℝ)<=2-p - σmax:=by
 have : 0<=2-p - σmax:=(by linarith);rwa[kl this] at hhi'
have hvd:v< q3v h u v:=by{
by_contra hnot;have hdv:q3v h u v< v:=(by omega);have hrat:=(hratio_eq hu2 hv2 hvu_cop.symm hvh hh_uv).1 hdv;have hcu_nn:0<=(q0f h u v:ℝ)/(u:ℝ):=(by positivity);have hσ_eq:(h:ℝ)/((u:ℝ)*(v:ℝ))=σmin:=(by linarith);have hhR_pos:(0:ℝ)<(h:ℝ):=wc.mpr hh
have huv_eq:(u:ℝ)*(v:ℝ)=(A*b1)*(B0*b2):=by
 dsimp only[σmin] at hσ_eq
 have h1:(h:ℝ)*(A*B0*b1*b2)=(h:ℝ)*((u:ℝ)*(v:ℝ)):=by
  have hden:A*B0*b1*b2≠0:=(by positivity);have hden2:(u:ℝ)*(v:ℝ)≠0:=(by positivity);have hcross:=(div_eq_div_iff hden2 hden).mp hσ_eq;linarith
 have h2:=d6 hhR_pos.ne' h1;linarith
have hu_le_fl:(u:ℝ)<=(⌊A*b1⌋₊:ℝ):=(by exact_mod_cast (qk.mp hu).2);have hv_le_fl:(v:ℝ)<=(⌊B0*b2⌋₊:ℝ):=(by exact_mod_cast (qk.mp hv).2);have hfl_u:(⌊A*b1⌋₊:ℝ)<=A*b1:=zu (by positivity)
have hfl_v:(⌊B0*b2⌋₊:ℝ)<=B0*b2:=zu (by positivity)
have hu_eq:(u:ℝ)=(⌊A*b1⌋₊:ℝ):=(by nlinarith);have hv_eq:(v:ℝ)=(⌊B0*b2⌋₊:ℝ):=(by nlinarith);have hu_nat:u=⌊A*b1⌋₊:=(by exact_mod_cast hu_eq);have hv_nat:v=⌊B0*b2⌋₊:=(by exact_mod_cast hv_eq);exact hne_corner (yk hv_nat hu_nat)}
have hrat:=(hratio_eq hu2 hv2 hvu_cop.symm hvh hh_uv).2 hvd;refine ⟨⟨hu,hv⟩,hvu_cop.symm,hvh,(hq1 hvd).2.2.mpr hcong1,?_,?_,hvd⟩
. exact (wd huR).mp (by linarith)
. exact (vy huR).mp (by linarith)}
exact hcard_erase.trans (by exact_mod_cast hinj)}
  {
exact_mod_cast by{
unfold q2x q2f;refine zy Prod.swap ?_ (fun _ _ _ _ h=>Prod.swap_injective h);rintro ⟨u,v⟩ huv;simp only[zx,q4,v9,tk] at huv ⊢
rcases huv with ⟨⟨hu,hv⟩,huv_cop,hvh,hcong,hlo,hhi⟩
obtain ⟨hu2,hv2,hh_uv,hσlo,hσhi⟩:=hσ_bounds hu hv
have:NeZero u:=⟨by omega⟩
have:NeZero v:=⟨by omega⟩
obtain ⟨⟨_,_,hd_ne⟩,_,hq1⟩:=q97 hh hu2 hv2 huv_cop hvh hh_uv G0;have huR:(0:ℝ)<(u:ℝ):=by exact_mod_cast (by omega:0< u)
have hvR:(0:ℝ)<(v:ℝ):=by exact_mod_cast (by omega:0< v)
have hcu_hi:(q0f h u v:ℝ)/(u:ℝ)<=q:=(vy huR).mpr hhi;have hcu_lo:p<=(q0f h u v:ℝ)/(u:ℝ):=(wd huR).mpr hlo
have hvd:v< q3v h u v:=by{
have hdet:(u:ℝ)*(q3v h u v:ℝ)=(h:ℝ)+(v:ℝ)*(q0f h u v:ℝ):=by
 exact_mod_cast q6m (h:=h) (by omega) huv_cop
have hge_v:(v:ℝ)<=(q3v h u v:ℝ):=by
 have h1:1<=(q0f h u v:ℝ)/(u:ℝ)+(h:ℝ)/((u:ℝ)*(v:ℝ)):=(by linarith);have h2:(q3v h u v:ℝ)/(v:ℝ)=(q0f h u v:ℝ)/(u:ℝ)+(h:ℝ)/((u:ℝ)*(v:ℝ)):=(by field_simp [huR.ne',hvR.ne'];linarith);exact (lg hvR).mp (h1.trans h2.symm.le)
have hge_nat:v<=q3v h u v:=(by exact_mod_cast hge_v);omega}
have hrat:=(hratio_eq hu2 hv2 huv_cop hvh hh_uv).2 hvd;have hcv_nn:0<=(q0f h v u:ℝ)/(v:ℝ):=(by positivity)
have hcv_le1:(q0f h v u:ℝ)/(v:ℝ)<=1:=
 (gm hvR).mpr (by exact_mod_cast (qap h v u).le)
refine ⟨⟨hv,hu⟩,huv_cop.symm,hvh,(hq1 hvd).2.2.mp hcong,?_,?_⟩
. exact (wd hvR).mp (ty hcv_nn (by linarith))
. exact (vy hvR).mp (tx hcv_le1 (by linarith))}}
 ·
  rintro ⟨hp_buf,hq_buf⟩
  exact_mod_cast by{
unfold q2f q2x;set Sbuf:=(q9 ⌈A*a1⌉₊ ⌊A*b1⌋₊ ×ˢ q9 ⌈B0*a2⌉₊ ⌊B0*b2⌋₊).filter fun uv=>uv.1.Coprime uv.2/\uv.2.Coprime h/\q2p S h G0 uv.1 uv.2/\p*(uv.1:ℝ)<=(q0f h uv.1 uv.2:ℝ)/\(q0f h uv.1 uv.2:ℝ)<=q*(uv.1:ℝ);rw[<-el (s:=Sbuf) (p:=fun uv=>q3v h uv.1 uv.2< uv.2)];apply ss
. refine zy Prod.swap ?_ (fun _ _ _ _ h=>Prod.swap_injective h);rintro ⟨u,v⟩ huv;simp only[Sbuf,zx,q4,v9,tk] at huv ⊢
  rcases huv with ⟨⟨⟨hu,hv⟩,huv_cop,hvh,hcong,hlo,hhi⟩,hdv⟩
  obtain ⟨hu2,hv2,hh_uv,hσlo,hσhi⟩:=hσ_bounds hu hv
  have:NeZero u:=⟨by omega⟩
  have:NeZero v:=⟨by omega⟩
  obtain ⟨_,hq0,_⟩:=q97 hh hu2 hv2 huv_cop hvh hh_uv G0;have huR:(0:ℝ)<(u:ℝ):=by exact_mod_cast (by omega:0< u)
  have hvR:(0:ℝ)<(v:ℝ):=by exact_mod_cast (by omega:0< v)
  have hcu_lo:p<=(q0f h u v:ℝ)/(u:ℝ):=(wd huR).mpr hlo;have hrat:=(hratio_eq hu2 hv2 huv_cop hvh hh_uv).1 hdv
  have hcv_le1:(q0f h v u:ℝ)/(v:ℝ)<=1:=
   (gm hvR).mpr (by exact_mod_cast (qap h v u).le)
  refine ⟨⟨hv,hu⟩,huv_cop.symm,hvh,(hq0 hdv).2.2.mp hcong,?_,?_⟩
  . simp
  . exact (vy hvR).mp (tx hcv_le1 (by linarith))
. refine zy Prod.swap ?_ (fun _ _ _ _ h=>Prod.swap_injective h);rintro ⟨u,v⟩ huv;simp only[Sbuf,zx,q4,v9,tk] at huv ⊢
  rcases huv with ⟨⟨⟨hu,hv⟩,huv_cop,hvh,hcong,hlo,hhi⟩,hnot⟩
  obtain ⟨hu2,hv2,hh_uv,hσlo,hσhi⟩:=hσ_bounds hu hv
  have:NeZero u:=⟨by omega⟩
  have:NeZero v:=⟨by omega⟩
  obtain ⟨⟨_,_,hd_ne⟩,_,hq1⟩:=q97 hh hu2 hv2 huv_cop hvh hh_uv G0;have hvd:v< q3v h u v:=(by omega);have huR:(0:ℝ)<(u:ℝ):=by exact_mod_cast (by omega:0< u)
  have hvR:(0:ℝ)<(v:ℝ):=by exact_mod_cast (by omega:0< v)
  have hcu_hi:(q0f h u v:ℝ)/(u:ℝ)<=q:=(vy huR).mpr hhi;have hrat:=(hratio_eq hu2 hv2 huv_cop hvh hh_uv).2 hvd;have hcv_nn:0<=(q0f h v u:ℝ)/(v:ℝ):=(by positivity)
  have hcv_le1:(q0f h v u:ℝ)/(v:ℝ)<=1:=
   (gm hvR).mpr (by exact_mod_cast (qap h v u).le)
  refine ⟨⟨hv,hu⟩,huv_cop.symm,hvh,(hq1 hvd).2.2.mp hcong,?_,?_⟩
  . exact (wd hvR).mp (ty hcv_nn (by linarith))
  . simp[];exact_mod_cast (qap h v u).le}
set_option maxHeartbeats 1200000 in
theorem qif :∃ C:ℝ,0< C/\∀ (h S:ℕ) (G0:MatResidue S h) (A B0 a1 b1 a2 b2 a3 b3:ℝ),1<=h->1<=S->Squarefree S->S.Coprime h->2<=B0->B0< A->(h:ℝ)< A*B0->1<=a1->a1<=b1->b1<=16->1<=a2->a2<=b2->b2<=16->0<=a3->a3<=b3->b3<=1->
     |(q2f h S G0 A B0 a1 b1 a2 b2 a3 b3:ℝ) - A*B0*(b1-a1)*(b2-a2)*(b3-a3)*q0d h*(6/v4^2)/(q1j S:ℝ)|<=C*(A*B0*(S:ℝ)^2*B0^(-(1/100:ℝ))+A*(h.divisors.card:ℝ)*(1+q3 B0)+(h:ℝ)*(b1-a1)*(b2-a2)*((b1-a1)+(b2-a2))/(q1j S:ℝ)):=by
 obtain ⟨C0,hC0_pos,heq_le⟩:=qj2;refine ⟨4*C0+128,by positivity,?_⟩
 intro h S G0 A B0 a1 b1 a2 b2 a3 b3 hh hS1 hSsf hSh hB0 hBA hh_lt ha1 hab1 hb1 ha2 hab2 hb2 ha3 hab3 hb3;have hA:2<=A:=by linarith
 have hA_pos:0< A:=by linarith
 have hB0_pos:0< B0:=by linarith
 have ha1_pos:0< a1:=by linarith
 have hb1_pos:0< b1:=by linarith
 have ha2_pos:0< a2:=by linarith
 have hb2_pos:0< b2:=by linarith
 set σmin:ℝ:=(h:ℝ)/(A*B0*b1*b2);set σmax:ℝ:=(h:ℝ)/(A*B0*a1*a2);set Δσ:ℝ:=σmax - σmin;have hσmin_nn:0<=σmin:=by dsimp only[σmin];positivity
 have hσmax_lt1:σmax<1:=by{
dsimp only[σmax];rw[div_lt_one (by positivity)]
have ha12:(1:ℝ)<=a1*a2:=(by nlinarith);have hAB12:A*B0<=A*B0*(a1*a2):=(by nlinarith);linarith}
 have hσ_le:σmin<=σmax:=by{
dsimp only[σmin,σmax];apply yd (qf h) (by positivity)
have h1:a1*a2<=b1*b2:=ql hab1 hab2 (by positivity) (by positivity)
nlinarith}
 have hΔσ_nn:0<=Δσ:=pn.mpr hσ_le
 have hΔσ_le:Δσ<=16*((h:ℝ)/(A*B0))*((b1-a1)+(b2-a2)):=by{
have hnum:Δσ=((h:ℝ)/(A*B0))*((b1*b2-a1*a2)/(a1*a2*b1*b2)):=by
  dsimp only[Δσ,σmax,σmin];have hAB_ne:A*B0≠0:=(by positivity);have ha1_ne:a1≠0:=(by linarith);have ha2_ne:a2≠0:=(by linarith);have hb1_ne:b1≠0:=(by linarith);have hb2_ne:b2≠0:=(by linarith);field_simp [hAB_ne,ha1_ne,ha2_ne,hb1_ne,hb2_ne]
rw[hnum];have ha12:(1:ℝ)<=a1*a2:=(by nlinarith);have hb12:(1:ℝ)<=b1*b2:=(by nlinarith);have hden:(1:ℝ)<=a1*a2*b1*b2:=(by nlinarith)
have hdiff_le:b1*b2-a1*a2<=16*((b1-a1)+(b2-a2)):=by
  have : b1*b2-a1*a2=(b1-a1)*b2+a1*(b2-a2):=(by ring);rw[this];nlinarith
have hfrac:(b1*b2-a1*a2)/(a1*a2*b1*b2)<=16*((b1-a1)+(b2-a2)):=by{
calc (b1*b2-a1*a2)/(a1*a2*b1*b2)
    <= (b1*b2-a1*a2)/1:=yd (by nlinarith) (by norm_num) hden
  _ = b1*b2-a1*a2:=div_one _
  _ <=16*((b1-a1)+(b2-a2)):=hdiff_le}
calc ((h:ℝ)/(A*B0))*((b1*b2-a1*a2)/(a1*a2*b1*b2))
    <= ((h:ℝ)/(A*B0))*(16*((b1-a1)+(b2-a2))):=
      q5 hfrac (by positivity)
  _ = 16*((h:ℝ)/(A*B0))*((b1-a1)+(b2-a2)):=by ring}
 set Mbase:ℝ:=A*B0*(b1-a1)*(b2-a2)*q0d h*(6/v4^2)/(q1j S:ℝ);set E0:ℝ:=C0*(A*B0*(S:ℝ)^2*B0^(-(1/100:ℝ))+A*(h.divisors.card:ℝ)*(1+q3 B0))
 have hMbase_nn:0<=Mbase:=by
   have hSh_nn:0<=q0d h:=q5x h;have h1:0<=b1-a1:=(by linarith);have h2:0<=b2-a2:=(by linarith);dsimp only[Mbase];positivity
 have hMbase_le:Mbase<=A*B0*(b1-a1)*(b2-a2)/(q1j S:ℝ):=by{
dsimp only[Mbase]
have hpi:(6/v4^2:ℝ)<=1:=by
  have h3:(3:ℝ)< v4:=Real.pi_gt_three;rw[gm (by positivity)];nlinarith
have hSh1:q0d h<=1:=q6i h;have hSh0:0<=q0d h:=q5x h;have hprod1:q0d h*(6/v4^2)<=1:=(by nlinarith);have h1:0<=b1-a1:=(by linarith);have h2:0<=b2-a2:=(by linarith);apply qm _ (qf _)
calc A*B0*(b1-a1)*(b2-a2)*q0d h*(6/v4^2)
    = (A*B0*(b1-a1)*(b2-a2))*(q0d h*(6/v4^2)):=by ring
  _ <=(A*B0*(b1-a1)*(b2-a2))*1:=
      q5 hprod1 (by positivity)
  _ = A*B0*(b1-a1)*(b2-a2):=wh _}
 have hE0_nn:0<=E0:=by{
have : 0<=q3 B0:=w7 (by linarith)
dsimp only[E0];positivity}
 have hShift_le:Δσ*Mbase<=16*(h:ℝ)*(b1-a1)*(b2-a2)*((b1-a1)+(b2-a2))/(q1j S:ℝ):=by{
calc Δσ*Mbase
    <= (16*((h:ℝ)/(A*B0))*((b1-a1)+(b2-a2)))*(A*B0*(b1-a1)*(b2-a2)/(q1j S:ℝ)):=
      ql hΔσ_le hMbase_le hMbase_nn (by positivity)
  _ = 16*(h:ℝ)*(b1-a1)*(b2-a2)*((b1-a1)+(b2-a2))/(q1j S:ℝ):=by{
have hAB_ne:A*B0≠0:=(by positivity);field_simp [hAB_ne]}}
 have hcall:∀ (G':MatResidue S h) (u3 v3:ℝ),0<=u3->u3<=v3->v3<=1->
     |(q2x h S G' B0 A a2 b2 a1 b1 u3 v3:ℝ)-Mbase*(v3-u3)|<=E0:=by
   intro G' u3 v3 hu3 huv3 hv3
   have hle:=heq_le h S G' B0 A a2 b2 a1 b1 u3 v3 hh hS1 hSsf hSh hB0 hBA.le
     ha2 hab2 hb2 ha1 hab1 hb1 hu3 huv3 hv3
   have hmain_eq:B0*A*(b2-a2)*(b1-a1)*(v3-u3)*q0d h*(6/v4^2)/(q1j S:ℝ)=Mbase*(v3-u3):=(by dsimp only[Mbase];ring);have herr_eq:C0*(B0*A*(S:ℝ)^2*B0^(-(1/100:ℝ))+A*(h.divisors.card:ℝ)*(1+q3 B0))=E0:=(by dsimp only[E0];ring);rwa[hmain_eq,herr_eq] at hle
 set q1:=min b3 (1 - σmax);set p2:=max a3 (1 - σmax);set q2:=min b3 (1 - σmin);set p3:=max a3 (1 - σmin);set L1:=max 0 (q1-a3);set L2:=max 0 (q2-p2);set L3:=max 0 (b3-p3)
 have hL_sum:L1+L2+L3=b3-a3:=by{
dsimp only[L1,L2,L3,q1,p2,q2,p3];simp only[max_def,min_def]
split_ifs <;> linarith}
 have hL2_le:L2<=Δσ:=by
   dsimp only[L2,q2,p2,Δσ];exact ty hΔσ_nn (by linarith [fx b3 (1 - σmin),vf a3 (1 - σmax)])
 have hupper:(q2f h S G0 A B0 a1 b1 a2 b2 a3 b3:ℝ)<=Mbase*(b3-a3)+4*(Δσ*Mbase)+4*E0:=by{
have hcov :q2f h S G0 A B0 a1 b1 a2 b2 a3 b3<=(if a3<=1 - σmax then q2f h S G0 A B0 a1 b1 a2 b2 a3 q1 else 0)+(if p2<=q2 then q2f h S G0 A B0 a1 b1 a2 b2 p2 q2 else 0)+(if 1 - σmin<=b3 then q2f h S G0 A B0 a1 b1 a2 b2 p3 b3 else 0):=by{
unfold q2f;set Base:=q9 ⌈A*a1⌉₊ ⌊A*b1⌋₊ ×ˢ q9 ⌈B0*a2⌉₊ ⌊B0*b2⌋₊;let Sfull:=Base.filter fun uv=>uv.1.Coprime uv.2/\uv.2.Coprime h/\q2p S h G0 uv.1 uv.2/\a3*(uv.1:ℝ)<=(q0f h uv.1 uv.2:ℝ)/\(q0f h uv.1 uv.2:ℝ)<=b3*(uv.1:ℝ)
let S1:=if a3<=1 - σmax then Base.filter fun uv=>uv.1.Coprime uv.2/\uv.2.Coprime h/\q2p S h G0 uv.1 uv.2/\a3*(uv.1:ℝ)<=(q0f h uv.1 uv.2:ℝ)/\(q0f h uv.1 uv.2:ℝ)<=q1*(uv.1:ℝ)
    else ∅
let S2:=if p2<=q2 then Base.filter fun uv=>uv.1.Coprime uv.2/\uv.2.Coprime h/\q2p S h G0 uv.1 uv.2/\p2*(uv.1:ℝ)<=(q0f h uv.1 uv.2:ℝ)/\(q0f h uv.1 uv.2:ℝ)<=q2*(uv.1:ℝ)
    else ∅
let S3:=if 1 - σmin<=b3 then Base.filter fun uv=>uv.1.Coprime uv.2/\uv.2.Coprime h/\q2p S h G0 uv.1 uv.2/\p3*(uv.1:ℝ)<=(q0f h uv.1 uv.2:ℝ)/\(q0f h uv.1 uv.2:ℝ)<=b3*(uv.1:ℝ)
    else ∅
have hsub:Sfull⊆(S1∪S2)∪S3:=by{
intro uv huv;simp only[Sfull,q4] at huv
rcases huv with ⟨hbase,hcop,hvh,hcong,hlo,hhi⟩
have hu_lo:A*a1<=(uv.1:ℝ):=
  (Nat.le_ceil _).trans (by exact_mod_cast (qk.mp (v9.mp hbase).1).1)
have huR:(0:ℝ)<(uv.1:ℝ):=(by nlinarith);have hlo':a3<=(q0f h uv.1 uv.2:ℝ)/(uv.1:ℝ):=(wd huR).mpr hlo;have hhi':(q0f h uv.1 uv.2:ℝ)/(uv.1:ℝ)<=b3:=(vy huR).mpr hhi;simp only[bp]
by_cases hc1:(q0f h uv.1 uv.2:ℝ)/(uv.1:ℝ)<=1 - σmax
. left;left;have hcond:a3<=1 - σmax:=hlo'.trans hc1;simp only[S1,hcond,ite_true,q4];refine ⟨hbase,hcop,hvh,hcong,hlo,?_⟩;exact (vy huR).mp (tx hhi' hc1)
. by_cases hc2:(q0f h uv.1 uv.2:ℝ)/(uv.1:ℝ)<=1 - σmin
  {
left;right
have hcond:p2<=q2:=ty (tx hab3 (by linarith)) (tx (by linarith) (by linarith))
simp only[S2,hcond,ite_true,q4];refine ⟨hbase,hcop,hvh,hcong,?_,?_⟩
. exact (wd huR).mp (ty hlo' (by linarith))
. exact (vy huR).mp (tx hhi' hc2)}
  . right;have hcond:1 - σmin<=b3:=(by linarith);simp only[S3,hcond,ite_true,q4];refine ⟨hbase,hcop,hvh,hcong,?_,hhi⟩;exact (wd huR).mp (ty hlo' (by linarith))}
have hcard_le:Sfull.card<=S1.card+S2.card+S3.card:=(wk hsub).trans ((br _ _).trans (c8 (br _ _) _));have h1:S1.card=if a3<=1 - σmax then (Base.filter fun uv=>uv.1.Coprime uv.2/\uv.2.Coprime h/\q2p S h G0 uv.1 uv.2/\a3*(uv.1:ℝ)<=(q0f h uv.1 uv.2:ℝ)/\(q0f h uv.1 uv.2:ℝ)<=q1*(uv.1:ℝ)).card else 0:=(by dsimp only[S1];split_ifs <;> simp);have h2:S2.card=if p2<=q2 then (Base.filter fun uv=>uv.1.Coprime uv.2/\uv.2.Coprime h/\q2p S h G0 uv.1 uv.2/\p2*(uv.1:ℝ)<=(q0f h uv.1 uv.2:ℝ)/\(q0f h uv.1 uv.2:ℝ)<=q2*(uv.1:ℝ)).card else 0:=(by dsimp only[S2];split_ifs <;> simp);have h3:S3.card=if 1 - σmin<=b3 then (Base.filter fun uv=>uv.1.Coprime uv.2/\uv.2.Coprime h/\q2p S h G0 uv.1 uv.2/\p3*(uv.1:ℝ)<=(q0f h uv.1 uv.2:ℝ)/\(q0f h uv.1 uv.2:ℝ)<=b3*(uv.1:ℝ)).card else 0:=(by dsimp only[S3];split_ifs <;> simp);rw[<-h1,<-h2,<-h3];exact hcard_le}
have hcovR:(q2f h S G0 A B0 a1 b1 a2 b2 a3 b3:ℝ)<=(if a3<=1 - σmax then (q2f h S G0 A B0 a1 b1 a2 b2 a3 q1:ℝ) else 0)+(if p2<=q2 then (q2f h S G0 A B0 a1 b1 a2 b2 p2 q2:ℝ) else 0)+(if 1 - σmin<=b3 then (q2f h S G0 A B0 a1 b1 a2 b2 p3 b3:ℝ) else 0):=by
  have:=(kn (α:=ℝ)).mpr hcov;push_cast at this;simpa only [apply_ite (Nat.cast (R:=ℝ)),k7] using this
have hp1_le:(if a3<=1 - σmax then (q2f h S G0 A B0 a1 b1 a2 b2 a3 q1:ℝ) else 0)<=Mbase*(L1+Δσ)+E0:=by{
split_ifs with hc1
. have hq1_le:q1<=1 - σmax:=fx _ _
  have haq1:a3<=q1:=tx hab3 hc1;have hq1_le1:q1<=1:=(la _ _).trans hb3;have hsp:=(q6c G0 hA hB0 hh hh_lt ha1 hab1 hb1 ha2 hab2 hb2 ha3 haq1 hq1_le1).1 hq1_le;set u3:=max 0 (1-q1 - σmax);set v3:=min 1 (1-a3 - σmin);have hu3_eq:u3=1-q1 - σmax:=kl (by linarith)
  have huv3:u3<=v3:=by
    rw[hu3_eq];exact tx (by linarith) (by linarith)
  have hc:=hcall G0.transpose0 u3 v3 (vk _ _) huv3 (la _ _)
  have hlen:v3-u3<=L1+Δσ:=by
    rw[hu3_eq];have h1:v3<=1-a3 - σmin:=fx _ _;have h2:q1-a3<=L1:=vf _ _;dsimp only[Δσ];linarith
  calc (q2f h S G0 A B0 a1 b1 a2 b2 a3 q1:ℝ)
      <= (q2x h S G0.transpose0 B0 A a2 b2 a1 b1 u3 v3:ℝ):=hsp.2
    _ <=Mbase*(v3-u3)+E0:=by linarith [(d5.mp hc).2]
    _ <=Mbase*(L1+Δσ)+E0:=by nlinarith
. have : 0<=L1:=vk _ _;nlinarith}
have hp2_le:(if p2<=q2 then (q2f h S G0 A B0 a1 b1 a2 b2 p2 q2:ℝ) else 0)<=Mbase*(2*Δσ)+2*E0:=by{
split_ifs with hc2
. have hp2_nn:0<=p2:=ha3.trans (vk _ _);have hq2_le1:q2<=1:=(la _ _).trans hb3
  have hsp:=(q6c G0 hA hB0 hh hh_lt ha1 hab1 hb1 ha2 hab2 hb2 hp2_nn hc2 hq2_le1).2.2
    ⟨vf _ _,fx _ _⟩
  have hcA:=hcall G0.transpose0 0 (min 1 Δσ) zo (tx wm hΔσ_nn) (la _ _);have hcB:=hcall G0.transpose1 (max 0 (1 - Δσ)) 1 (vk _ _) (ty wm (by linarith)) zo
  have hlenA:min 1 Δσ - 0<=Δσ:=(by linarith [fx (1:ℝ) Δσ]);have hlenB:1-max 0 (1 - Δσ)<=Δσ:=(by linarith [vf (0:ℝ) (1 - Δσ)])
  calc (q2f h S G0 A B0 a1 b1 a2 b2 p2 q2:ℝ)
      <= (q2x h S G0.transpose0 B0 A a2 b2 a1 b1 0 (min 1 Δσ):ℝ)+(q2x h S G0.transpose1 B0 A a2 b2 a1 b1 (max 0 (1 - Δσ)) 1:ℝ):=hsp
    _ <=(Mbase*(min 1 Δσ - 0)+E0)+(Mbase*(1-max 0 (1 - Δσ))+E0):=by linarith [(d5.mp hcA).2,(d5.mp hcB).2]
    _ <=Mbase*(2*Δσ)+2*E0:=by nlinarith
. nlinarith}
have hp3_le:(if 1 - σmin<=b3 then (q2f h S G0 A B0 a1 b1 a2 b2 p3 b3:ℝ) else 0)<=Mbase*(L3+Δσ)+E0:=by{
split_ifs with hc3
. have hp3_ge:1 - σmin<=p3:=vf _ _
  have hp3_nn:0<=p3:=ha3.trans (vk _ _);have hp3b3:p3<=b3:=ty hab3 hc3;have hsp:=(q6c G0 hA hB0 hh hh_lt ha1 hab1 hb1 ha2 hab2 hb2 hp3_nn hp3b3 hb3).2.1 hp3_ge;set u3:=max 0 (2-b3 - σmax);set v3:=min 1 (2-p3 - σmin);have hu3_eq:u3=2-b3 - σmax:=kl (by linarith)
  have huv3:u3<=v3:=by
    rw[hu3_eq];exact tx (by linarith) (by linarith)
  have hc:=hcall G0.transpose1 u3 v3 (vk _ _) huv3 (la _ _)
  have hlen:v3-u3<=L3+Δσ:=by
    rw[hu3_eq];have h1:v3<=2-p3 - σmin:=fx _ _;have h2:b3-p3<=L3:=vf _ _;dsimp only[Δσ];linarith
  calc (q2f h S G0 A B0 a1 b1 a2 b2 p3 b3:ℝ)
      <= (q2x h S G0.transpose1 B0 A a2 b2 a1 b1 u3 v3:ℝ):=hsp.2
    _ <=Mbase*(v3-u3)+E0:=by linarith [(d5.mp hc).2]
    _ <=Mbase*(L3+Δσ)+E0:=by nlinarith
. have : 0<=L3:=vk _ _;nlinarith}
have hL2_nn:0<=L2:=vk _ _;have hsum_le:L1+L3<=b3-a3:=(by linarith);nlinarith [hcovR,hp1_le,hp2_le,hp3_le]}
 have hlower:Mbase*(b3-a3)-3*(Δσ*Mbase)-2*E0-1<=(q2f h S G0 A B0 a1 b1 a2 b2 a3 b3:ℝ):=by{
set Base:=q9 ⌈A*a1⌉₊ ⌊A*b1⌋₊ ×ˢ q9 ⌈B0*a2⌉₊ ⌊B0*b2⌋₊;set Sfull:=Base.filter fun uv=>uv.1.Coprime uv.2/\uv.2.Coprime h/\q2p S h G0 uv.1 uv.2/\a3*(uv.1:ℝ)<=(q0f h uv.1 uv.2:ℝ)/\(q0f h uv.1 uv.2:ℝ)<=b3*(uv.1:ℝ);set S0:=Sfull.filter fun uv=>q3v h uv.1 uv.2< uv.2;set S1:=Sfull.filter fun uv=>uv.2< q3v h uv.1 uv.2
have hdisj:Disjoint S0 S1:=by
  rw[wr];intro uv h0 h1;have h0':=(q4.mp h0).2;have h1':=(q4.mp h1).2;omega
have hsub:S0∪S1⊆Sfull:=Finset.union_subset (zp _ _) (zp _ _)
have hcard_ge:(S0.card:ℝ)+(S1.card:ℝ)<=(q2f h S G0 A B0 a1 b1 a2 b2 a3 b3:ℝ):=by{
have : S0.card+S1.card<=Sfull.card:=by
  rw[<-pu hdisj];exact wk hsub
exact_mod_cast this}
have hS0_ge:Mbase*(L1 - Δσ)-E0<=(S0.card:ℝ):=by{
by_cases hc1:Δσ<=q1-a3
. have hq1_le:q1<=1 - σmax:=fx _ _
  have haq1:a3<=q1:=(by linarith);have hq1_le1:q1<=1:=(la _ _).trans hb3;have hsp:=(q6c G0 hA hB0 hh hh_lt ha1 hab1 hb1 ha2 hab2 hb2 ha3 haq1 hq1_le1).1 hq1_le
  have hS0_mono :(((Base.filter fun uv=>uv.1.Coprime uv.2/\uv.2.Coprime h/\q2p S h G0 uv.1 uv.2/\a3*(uv.1:ℝ)<=(q0f h uv.1 uv.2:ℝ)/\(q0f h uv.1 uv.2:ℝ)<=q1*(uv.1:ℝ)/\q3v h uv.1 uv.2< uv.2).card:ℝ))<=(S0.card:ℝ):=by{
exact_mod_cast wk fun uv huv=>by{
simp only[S0,Sfull,q4] at huv ⊢
rcases huv with ⟨hb,h1,h2,h3,h4,h5,h6⟩
refine ⟨⟨hb,h1,h2,h3,h4,h5.trans ?_⟩,h6⟩;exact q7 (la _ _) (qf _)}}
  set u3:=max 0 (1-q1 - σmin);set v3:=min 1 (max 0 (1-a3 - σmax));have hu3_eq:u3=1-q1 - σmin:=kl (by dsimp only[Δσ] at *;linarith)
  have hv3_eq:v3=1-a3 - σmax:=by
    dsimp only[v3];rw[kl (by linarith),min_eq_right (by linarith)]
  have huv3:u3<=v3:=(by rw[hu3_eq,hv3_eq];dsimp only[Δσ] at hc1;linarith);have hc:=hcall G0.transpose0 u3 v3 (vk _ _) huv3 (la _ _);have hL1_eq:L1=q1-a3:=kl (by linarith)
  have hlen:v3-u3=L1 - Δσ:=(by rw[hu3_eq,hv3_eq,hL1_eq];dsimp only[Δσ];ring);have h1:=(d5.mp hc).1;rw[hlen] at h1;linarith [hsp.1,hS0_mono]
. have hL1_le:L1 - Δσ<=0:=by
    dsimp only[L1];apply sub_nonpos.mpr;exact ty hΔσ_nn (by linarith)
  have hS0_nn:(0:ℝ)<=(S0.card:ℝ):=qf _;nlinarith}
have hS1_ge:Mbase*(L3 - Δσ)-E0-1<=(S1.card:ℝ):=by{
by_cases hc3:Δσ<=b3-p3
. have hp3_ge:1 - σmin<=p3:=vf _ _
  have hp3_nn:0<=p3:=ha3.trans (vk _ _);have hp3b3:p3<=b3:=(by linarith);have hsp:=(q6c G0 hA hB0 hh hh_lt ha1 hab1 hb1 ha2 hab2 hb2 hp3_nn hp3b3 hb3).2.1 hp3_ge
  have hS1_mono :(((Base.filter fun uv=>uv.1.Coprime uv.2/\uv.2.Coprime h/\q2p S h G0 uv.1 uv.2/\p3*(uv.1:ℝ)<=(q0f h uv.1 uv.2:ℝ)/\(q0f h uv.1 uv.2:ℝ)<=b3*(uv.1:ℝ)/\uv.2< q3v h uv.1 uv.2).card:ℝ))<=(S1.card:ℝ):=by{
exact_mod_cast wk fun uv huv=>by{
simp only[S1,Sfull,q4] at huv ⊢
rcases huv with ⟨hb,h1,h2,h3,h4,h5,h6⟩
refine ⟨⟨hb,h1,h2,h3,(q7 (vk _ _) (qf _)).trans h4,h5⟩,h6⟩}}
  set u3:=max 0 (2-b3 - σmin);set v3:=min 1 (max 0 (2-p3 - σmax));have hu3_eq:u3=2-b3 - σmin:=kl (by linarith)
  have hv3_eq:v3=2-p3 - σmax:=by
    dsimp only[v3];rw[kl (by linarith),min_eq_right (by linarith)]
  have huv3:u3<=v3:=(by rw[hu3_eq,hv3_eq];dsimp only[Δσ] at hc3;linarith);have hc:=hcall G0.transpose1 u3 v3 (vk _ _) huv3 (la _ _);have hL3_eq:L3=b3-p3:=kl (by linarith)
  have hlen:v3-u3=L3 - Δσ:=(by rw[hu3_eq,hv3_eq,hL3_eq];dsimp only[Δσ];ring);have h1:=(d5.mp hc).1;rw[hlen] at h1;linarith [hsp.1,hS1_mono]
. have hL3_le:L3 - Δσ<=0:=by
    dsimp only[L3];apply sub_nonpos.mpr;exact ty hΔσ_nn (by linarith)
  have hS1_nn:(0:ℝ)<=(S1.card:ℝ):=qf _;have hmul_np:Mbase*(L3 - Δσ)<=0:=mul_nonpos_of_nonneg_of_nonpos hMbase_nn hL3_le;linarith}
have hdiff:b3-a3-L2=L1+L3:=(by linarith);have hL2_mul:L2*Mbase<=Δσ*Mbase:=q7 hL2_le hMbase_nn
have hmul_lin:Mbase*(b3-a3)-L2*Mbase=Mbase*L1+Mbase*L3:=by
  have hba_eq:b3-a3=L1+L2+L3:=hL_sum.symm;rw[hba_eq];ring
have hS0_exp:Mbase*L1 - Δσ*Mbase-E0<=(S0.card:ℝ):=(by linarith [hS0_ge]);have hS1_exp:Mbase*L3 - Δσ*Mbase-E0-1<=(S1.card:ℝ):=(by linarith [hS1_ge]);linarith [hcard_ge,hS0_exp,hS1_exp,hmul_lin,hL2_mul]}
 have h1_le_err:(1:ℝ)<=A*(h.divisors.card:ℝ)*(1+q3 B0):=by{
have hdh:(1:ℝ)<=(h.divisors.card:ℝ):=by
  exact_mod_cast fz.mpr ⟨1,er.mpr (by omega)⟩
have hlog:0<=q3 B0:=w7 (by linarith)
have hAd:(1:ℝ)<=A*(h.divisors.card:ℝ):=(by nlinarith);nlinarith}
 have hmain_eq:Mbase*(b3-a3)=A*B0*(b1-a1)*(b2-a2)*(b3-a3)*q0d h*(6/v4^2)/(q1j S:ℝ):=by dsimp only[Mbase];ring
 rw[<-hmain_eq,d5];set T1:ℝ:=A*B0*(S:ℝ)^2*B0^(-(1/100:ℝ));set T2:ℝ:=A*(h.divisors.card:ℝ)*(1+q3 B0);set T3:ℝ:=(h:ℝ)*(b1-a1)*(b2-a2)*((b1-a1)+(b2-a2))/(q1j S:ℝ);have hnn1:0<=T1:=by dsimp only[T1];positivity
 have hnn2:0<=T2:=by dsimp only[T2];linarith
 have hnn3:0<=T3:=by
   have : 0<=b1-a1:=(by linarith);have : 0<=b2-a2:=(by linarith);dsimp only[T3];positivity
 have hE0_def:E0=C0*(T1+T2):=rfl;have hC0T3:0<=C0*T3:=qs hC0_pos.le hnn3
 have hShift_T3:Δσ*Mbase<=16*T3:=by
   have hrew:16*T3=16*(h:ℝ)*(b1-a1)*(b2-a2)*((b1-a1)+(b2-a2))/(q1j S:ℝ):=(by dsimp only[T3];ring);rw[hrew];exact hShift_le
 have h1_T2:(1:ℝ)<=T2:=h1_le_err;have h4C0:(4*C0+128)*(T1+T2+T3)=4*E0+4*(C0*T3)+128*T1+128*T2+128*T3:=by rw[hE0_def];ring
 constructor
 . linarith [hlower,hShift_T3,h1_T2,hE0_nn,hnn1,hnn2,hnn3,hC0T3,h4C0]
 . linarith [hupper,hShift_T3,hE0_nn,hnn1,hnn2,hnn3,hC0T3,h4C0]
lemma qp9 :∃ C:ℝ,0< C/\∀ (h S:ℕ) (G0:MatResidue S h) (A B0 a1 b1 a2 b2 a3 b3:ℝ),1<=h->1<=S->Squarefree S->S.Coprime h->2<=A->2<=B0->(h:ℝ)< A*B0->1<=a1->a1<=b1->b1<=16->1<=a2->a2<=b2->b2<=16->0<=a3->a3<=b3->b3<=1->
    |(q5g h S G0 A B0 a1 b1 a2 b2 a3 b3:ℝ) - A*B0*(b1-a1)*(b2-a2)*(b3-a3)*q0d h*(6/v4^2)/(q1j S:ℝ)|<=C*(A*B0*(S:ℝ)^2*(min A B0)^(-(1/100:ℝ))+max A B0*(h.divisors.card:ℝ)*(1+q3 (min A B0))+(h:ℝ)*(b1-a1)*(b2-a2)*((b1-a1)+(b2-a2))/(q1j S:ℝ)):=by
 obtain ⟨C1,i,h1⟩:=qj2;obtain ⟨C2,v,h2⟩:=qif;refine ⟨max C1 C2,y6 i (vk _ _),?_⟩;intro h S G0 A B0 a1 b1 a2 b2 a3 b3 hh hS1 hSsf hSh hA hB0 hh_lt ha1 hab1 hb1 ha2 hab2 hb2 ha3 hab3 hb3;have z:0< A:=by linarith
 have o:0< B0:=by linarith
 unfold q5g
 split_ifs with hAB
 {
have hb:=h1 h S G0 A B0 a1 b1 a2 b2 a3 b3 hh hS1 hSsf hSh hA hAB ha1 hab1 hb1 ha2 hab2 hb2 ha3 hab3 hb3;rw[min_eq_left hAB,kl hAB]
have h6:0<=(h:ℝ)*(b1-a1)*(b2-a2)*((b1-a1)+(b2-a2))/(q1j S:ℝ):=by
 have : 0<=b1-a1:=(by linarith);have : 0<=b2-a2:=(by linarith);positivity
have h0:C1<=max C1 C2:=vk _ _
have h5:0<=A*B0*(S:ℝ)^2*A^(-(1/100:ℝ))+B0*(h.divisors.card:ℝ)*(1+q3 A):=by
 have : 0<=q3 A:=w7 (by linarith);positivity
exact hb.trans (by nlinarith)}
 {
have l:B0< A:=lt_of_not_ge hAB;have hb:=h2 h S G0 A B0 a1 b1 a2 b2 a3 b3 hh hS1 hSsf hSh hB0 l hh_lt ha1 hab1 hb1 ha2 hab2 hb2 ha3 hab3 hb3;rw[min_eq_right l.le,ul l.le];have h3:C2<=max C1 C2:=vf _ _
have h9:0<=A*B0*(S:ℝ)^2*B0^(-(1/100:ℝ))+A*(h.divisors.card:ℝ)*(1+q3 B0)+(h:ℝ)*(b1-a1)*(b2-a2)*((b1-a1)+(b2-a2))/(q1j S:ℝ):=by
 have : 0<=q3 B0:=w7 (by linarith)
 have : 0<=b1-a1:=(by linarith);have : 0<=b2-a2:=(by linarith);positivity
exact hb.trans (by nlinarith)}
set_option maxHeartbeats 800000 in
theorem qhh {δ0:ℝ} (hδ0_pos:0< δ0) (hδ0_le:δ0<=1) :∃ C:ℝ,0< C/\∀ (x:ℝ) (h S:ℕ) (G0:MatResidue S h) (A B0 a1 b1 a2 b2 a3 b3:ℝ),
   let c:=δ0/100;let h1:=x^(-(c/5));let h3:=x^(-(c/10))
   16<=x->1<=h->(h:ℝ)<=2*x->
   1<=S->Squarefree S->S.Coprime h->
   2<=A->2<=B0->x^δ0<=A->x^δ0<=B0->(h:ℝ)< A*B0->
   1<=a1->a1<=b1->b1<=16->b1-a1<=h1->
   1<=a2->a2<=b2->b2<=16->b2-a2<=h1->
   0<=a3->a3<=b3->b3<=1->b3-a3<=h3->
   |(q5g h S G0 A B0 a1 b1 a2 b2 a3 b3:ℝ) - A*B0*(b1-a1)*(b2-a2)*(b3-a3)*q0d h*(6/v4^2)/(q1j S:ℝ)|<=C*(A*B0*(S:ℝ)^2*x^(-c)+A*B0*h1^2*h3*x^(-(c/10))/(q1j S:ℝ)):=by
 set c:ℝ:=δ0/100;have hc_pos:0< c:=by dsimp only[c];linarith
 obtain ⟨Cbox,hCbox_pos,hbox⟩:=qp9;obtain ⟨Cdiv,hCdiv_pos,hdiv⟩:=divisors_completion_loss (ε:=c/4) (by linarith)
 refine ⟨Cbox*(1+4*Cdiv)+2*Cbox,by positivity,?_⟩
 intro x h S G0 A B0 a1 b1 a2 b2 a3 b3 c' h1 h3 hx hh hh2x hS1 hSsf hSh hA hB0 hxA hxB hh_lt
  ha1 hab1 hb1 hba1 ha2 hab2 hb2 hba2 ha3 hab3 hb3 hba3
 have hc'_eq:c'=c:=rfl;have hx_pos:0< x:=by linarith
 have hA_pos:0< A:=by linarith
 have hB0_pos:0< B0:=by linarith
 have hmin_ge:x^δ0<=min A B0:=tx hxA hxB;have hmin_ge2:2<=min A B0:=tx hA hB0;have hmin_pos:0< min A B0:=by linarith
 have hlog_min_nn:0<=q3 (min A B0):=w7 (by linarith)
 have hb:=hbox h S G0 A B0 a1 b1 a2 b2 a3 b3 hh hS1 hSsf hSh hA hB0 hh_lt
  ha1 hab1 hb1 ha2 hab2 hb2 ha3 hab3 hb3
 have hterm1:(min A B0)^(-(1/100:ℝ))<=x^(-c):=by{
calc (min A B0)^(-(1/100:ℝ))
  <= (x^δ0)^(-(1/100:ℝ)):=
      cw (wx hx_pos δ0) hmin_ge (by norm_num)
 _ = x^(-c):=by rw[<-z3 hx_pos.le];congr 1;dsimp only[c];ring}
 have hterm2:max A B0*(h.divisors.card:ℝ)*(1+q3 (min A B0))<=4*Cdiv*(A*B0*(S:ℝ)^2*x^(-c)):=by{
have hlog_le:1+q3 (min A B0)<=2*vq (min A B0):=by
 have hsq_pos:0< vq (min A B0):=au.mpr hmin_pos;have h1:q3 (vq (min A B0))<=vq (min A B0)-1:=dm hsq_pos;have h2:q3 (min A B0)=2*q3 (vq (min A B0)):=(by rw[Real.log_sqrt hmin_pos.le];ring);linarith
have htau_le:(h.divisors.card:ℝ)<=2*Cdiv*x^(c/4):=by{
have h1:=hdiv h hh;have hlogh:0<=q3 (h:ℝ):=w7 (by exact_mod_cast hh)
have htau1:(h.divisors.card:ℝ)<=Cdiv*(h:ℝ)^(c/4):=by
 have h3:(1:ℝ)<=3+2*q3 (h:ℝ):=(by linarith);nlinarith [qf (α:=ℝ) h.divisors.card]
have h2pow:(2:ℝ)^(c/4)<=2:=by
 have hc4:c/4<=1:=by dsimp only[c];linarith
 calc (2:ℝ)^(c/4)<=(2:ℝ)^(1:ℝ):=
       qg (by norm_num) hc4
     _ = 2:=za 2
calc (h.divisors.card:ℝ)<=Cdiv*(h:ℝ)^(c/4):=htau1
 _ <=Cdiv*(2*x)^(c/4):=by gcongr
 _ = Cdiv*((2:ℝ)^(c/4)*x^(c/4)):=by{
rw[Real.mul_rpow (by norm_num) hx_pos.le]}
 _ <=2*Cdiv*x^(c/4):=by{
have : 0<=Cdiv*x^(c/4):=(by positivity);nlinarith}}
have hprod_AB:max A B0*min A B0=A*B0:=max_mul_min A B0
have hmin_inv:(1+q3 (min A B0))/min A B0<=2*x^(-(δ0/2)):=by{
have hsq:vq (min A B0)/min A B0=(min A B0)^(-(1/2:ℝ)):=by
 rw[ux,z7,<-ke,<-vh hmin_pos];norm_num
calc (1+q3 (min A B0))/min A B0
     <= (2*vq (min A B0))/min A B0:=qm hlog_le hmin_pos.le
 _ = 2*(min A B0)^(-(1/2:ℝ)):=by rw[fe,hsq]
 _ <=2*(x^δ0)^(-(1/2:ℝ)):=q5
       (cw (wx hx_pos δ0) hmin_ge (by norm_num))
       (by norm_num)
 _ = 2*x^(-(δ0/2)):=by rw[<-z3 hx_pos.le];congr 2;ring}
have hexp:x^(c/4)*x^(-(δ0/2))<=x^(-c):=by
 rw[<-vh hx_pos];exact qg (by linarith) (by dsimp only[c];linarith)
have hS2:(1:ℝ)<=(S:ℝ)^2:=by
 have : (1:ℝ)<=(S:ℝ):=(by exact_mod_cast hS1);nlinarith
calc max A B0*(h.divisors.card:ℝ)*(1+q3 (min A B0))
  = (A*B0)*(h.divisors.card:ℝ)*((1+q3 (min A B0))/min A B0):=by rw[<-hprod_AB];field_simp [hmin_pos.ne']
 _ <=(A*B0)*(2*Cdiv*x^(c/4))*(2*x^(-(δ0/2))):=by gcongr
 _ = 4*Cdiv*A*B0*(x^(c/4)*x^(-(δ0/2))):=by ring
 _ <=4*Cdiv*A*B0*x^(-c):=by{
have : 0<=4*Cdiv*A*B0:=(by positivity);nlinarith}
 _ <=4*Cdiv*(A*B0*(S:ℝ)^2*x^(-c)):=by{
have : 0<=4*Cdiv*A*B0*x^(-c):=(by positivity);nlinarith}}
 have hterm3 :(h:ℝ)*(b1-a1)*(b2-a2)*((b1-a1)+(b2-a2))/(q1j S:ℝ)<=2*(A*B0*h1^2*h3*x^(-(c/10))/(q1j S:ℝ)):=by{
have hh1_split:h1=h3*x^(-(c/10)):=by
 dsimp only[h1,h3,c',c];rw[<-vh hx_pos];congr 1;ring
have hba1_nn:0<=b1-a1:=by linarith
have hba2_nn:0<=b2-a2:=by linarith
have hprod_le:(h:ℝ)*(b1-a1)*(b2-a2)*((b1-a1)+(b2-a2))<=(A*B0)*h1*h1*(2*h1):=by{
have hsum_le:(b1-a1)+(b2-a2)<=2*h1:=(by linarith);have h12:(b1-a1)*(b2-a2)<=h1*h1:=ql hba1 hba2 hba2_nn (by positivity)
have h123:(b1-a1)*(b2-a2)*((b1-a1)+(b2-a2))<=h1*h1*(2*h1):=
 ql h12 hsum_le (by linarith) (by positivity)
have h1234:=ql hh_lt.le h123 (by positivity) (by positivity)
linarith}
have hrew:(A*B0)*h1*h1*(2*h1)=2*(A*B0*h1^2*h3*x^(-(c/10))):=by
 calc (A*B0)*h1*h1*(2*h1)=2*(A*B0*h1^2*h1):=by ring
  _ = 2*(A*B0*h1^2*(h3*x^(-(c/10)))):=by rw[hh1_split]
  _ = 2*(A*B0*h1^2*h3*x^(-(c/10))):=by ring
rw[hrew] at hprod_le
calc _ <=(2*(A*B0*h1^2*h3*x^(-(c/10))))/(q1j S:ℝ):=qm hprod_le (qf _)
 _ = 2*(A*B0*h1^2*h3*x^(-(c/10))/(q1j S:ℝ)):=by ring}
 have h1':A*B0*(S:ℝ)^2*(min A B0)^(-(1/100:ℝ))<=
   A*B0*(S:ℝ)^2*x^(-c):=by gcongr
 have hnnA:0<=A*B0*(S:ℝ)^2*x^(-c):=by positivity
 have hnnB:0<=A*B0*h1^2*h3*x^(-(c/10))/(q1j S:ℝ):=by positivity
 have hsum_le :A*B0*(S:ℝ)^2*(min A B0)^(-(1/100:ℝ))+max A B0*(h.divisors.card:ℝ)*(1+q3 (min A B0))+(h:ℝ)*(b1-a1)*(b2-a2)*((b1-a1)+(b2-a2))/(q1j S:ℝ)<=(1+4*Cdiv)*(A*B0*(S:ℝ)^2*x^(-c))+2*(A*B0*h1^2*h3*x^(-(c/10))/(q1j S:ℝ)):=by linarith [h1',hterm2,hterm3]
 have hmul:=q5 hsum_le hCbox_pos.le
 have hfinal :Cbox*((1+4*Cdiv)*(A*B0*(S:ℝ)^2*x^(-c))+2*(A*B0*h1^2*h3*x^(-(c/10))/(q1j S:ℝ)))<=(Cbox*(1+4*Cdiv)+2*Cbox)*(A*B0*(S:ℝ)^2*x^(-c)+A*B0*h1^2*h3*x^(-(c/10))/(q1j S:ℝ)):=by{
have hpos1:0<=Cbox*(1+4*Cdiv)*(A*B0*h1^2*h3*x^(-(c/10))/(q1j S:ℝ)):=by positivity
have hpos2:0<=2*Cbox*(A*B0*(S:ℝ)^2*x^(-c)):=by positivity
linarith}
 exact hb.trans (hmul.trans hfinal)
noncomputable def q18 (x:ℝ):ℝ:=|x-(round x:ℝ)|
lemma q44 (x:ℝ) (k:ℤ):q18 x<=|x-(k:ℝ)|:=by{
unfold q18
by_cases h:x-(round x:ℝ)=0
. rw[h,tv];exact z9 _
. by_cases l:|x-(k:ℝ)| < |x-(round x:ℝ)|
  {
exfalso;have h0:=abs_sub_round x;have z:|x-(k:ℝ)| < 1/2:=y6 l h0
have o:|(k:ℝ)-(round x:ℝ)| < 1:=by{
calc |(k:ℝ)-(round x:ℝ)|
  = |((k:ℝ)-x)+(x-(round x:ℝ))|:=by ring_nf
 _ <=|(k:ℝ)-x|+|x-(round x:ℝ)|:=lf _ _
 _ = |x-(k:ℝ)|+|x-(round x:ℝ)|:=by rw[abs_sub_comm]
 _ < 1/2+1/2:=add_lt_add_of_lt_of_le z h0
 _ = 1:=by norm_num}
have i:|(k-round x:ℤ)| < 1:=by
 have : ((|(k-round x:ℤ)|:ℤ):ℝ)<(1:ℝ):=(by simpa[n6,xx] using o);exact_mod_cast this
have v:k=round x:=by
 rw[abs_lt] at i;omega
rw[v] at l;exact lt_irrefl _ l}
  . exact le_of_not_gt l}
lemma qh8 (x:ℝ):q18 (-x)=q18 x:=by{
apply xn
. calc q18 (-x)<=|-x-(-(round x):ℤ)|:=q44 (-x) (-(round x))
   _ = |-(x-(round x:ℝ))|:=by push_cast;ring_nf
   _ = q18 x:=mi _
. calc q18 x<=|x-(-(round (-x)):ℤ)|:=q44 x (-(round (-x)))
   _ = |-(-x-(round (-x):ℝ))|:=by push_cast;ring_nf
   _ = q18 (-x):=mi _}
lemma qf9 (m:ℤ) (δ:ℝ) :MeasurableSet {r:ℝ | q18 ((m:ℝ)*r)< δ}:=by{
by_cases l:m=0
. subst l;have : {r:ℝ | q18 (((0:ℤ):ℝ)*r)< δ}=if 0< δ then Set.univ else ∅:=(by ext r;simp[q18,round_zero]);rw[this];split_ifs <;> simp
. have o:(m:ℝ)≠0:=by exact_mod_cast l
  have i:{r:ℝ | q18 ((m:ℝ)*r)< δ}=⋃ k:ℤ,{r:ℝ | |(m:ℝ)*r-(k:ℝ)| < δ}:=by{
ext r;simp only[nq,uy];constructor
. intro h;exact ⟨round ((m:ℝ)*r),h⟩
. rintro ⟨k,hk⟩;exact sv (q44 _ k) hk}
  rw[i];refine MeasurableSet.iUnion fun k=>?_
  exact isOpen_lt (continuous_abs.comp ((continuous_const.mul continuous_id).sub continuous_const))
   continuous_const |>.measurableSet}
lemma qc8 {m:ℕ} (hm:0< m) {δ:ℝ} (hj:0<=δ) :z0 {r∈wg (0:ℝ) 1 | q18 ((m:ℝ)*r)<=δ}<=y5 (2*δ):=by{
by_cases h0:1/2<=δ
. calc z0 {r∈wg (0:ℝ) 1 | q18 ((m:ℝ)*r)<=δ}
     <= z0 (wg (0:ℝ) 1):=kh (fun _ hr=>hr.1)
   _ = y5 (1-0):=Real.volume_Icc
   _ <=y5 (2*δ):=ub (by linarith)
. have ha:δ<1/2:=lt_of_not_ge h0;have i:(0:ℝ)<(m:ℝ):=wc.mpr hm
  have h7:{r∈wg (0:ℝ) 1 | q18 ((m:ℝ)*r)<=δ} ⊆
     wg 0 (δ/(m:ℝ))∪wg (1 - δ/(m:ℝ)) 1 ∪
     ⋃ j∈q9 1 (m-1),wg (((j:ℝ) - δ)/(m:ℝ)) (((j:ℝ)+δ)/(m:ℝ)):=by
   intro r hr
   rcases hr with ⟨⟨hr0,hr1⟩,htd⟩
   set k:ℤ:=round ((m:ℝ)*r);have z:|(m:ℝ)*r-(k:ℝ)|<=δ:=htd;have hi:(m:ℝ)*r - δ<=(k:ℝ):=(by linarith [(d5.mp z).2]);have hg:(k:ℝ)<=(m:ℝ)*r+δ:=(by linarith [(d5.mp z).1])
   have v:(0:ℤ)<=k:=by{
have h1:(-1:ℝ)<(k:ℝ):=by
  have : 0<=(m:ℝ)*r:=(by positivity);linarith
have h2:(-1:ℤ)< k:=(by exact_mod_cast h1);omega}
   have h9:k<=(m:ℤ):=by{
have h1:(k:ℝ)<(m:ℝ)+1:=by
  have : (m:ℝ)*r<=(m:ℝ):=(by nlinarith);linarith
have h2:k<(m:ℤ)+1:=(by exact_mod_cast h1);omega}
   set j:ℕ:=k.toNat
   have l:(j:ℝ)=(k:ℝ):=by{
have : (j:ℤ)=k:=kr v;exact_mod_cast this}
   have h8:j<=m:=by omega
   by_cases hb:j=0
   . left;left;refine ⟨hr0,?_⟩;rw[hb,k7] at l;rw[wd i];linarith
   {
by_cases hd:j=m
. left;right
  refine ⟨?_,hr1⟩;rw[hd] at l;have : (m:ℝ) - δ<=(m:ℝ)*r:=(by linarith);rw[sub_le_iff_le_add];have h1:(m:ℝ)<=(m:ℝ)*r+δ:=(by linarith)
  calc (1:ℝ)=(m:ℝ)/(m:ℝ):=(div_self i.ne').symm
    _ <=((m:ℝ)*r+δ)/(m:ℝ):=qm h1 i.le
    _ = r+δ/(m:ℝ):=by field_simp [i.ne']
. right
  refine s8.mpr ⟨j,qk.mpr ⟨by omega,by omega⟩,?_,?_⟩
  . rw[vy i];linarith
  . rw[wd i];linarith}
  have h4:z0 {r∈wg (0:ℝ) 1 | q18 ((m:ℝ)*r)<=δ}<=z0 (wg 0 (δ/(m:ℝ))∪wg (1 - δ/(m:ℝ)) 1 ∪ ⋃ j∈q9 1 (m-1),wg (((j:ℝ) - δ)/(m:ℝ)) (((j:ℝ)+δ)/(m:ℝ))):=kh h7
  have h5:z0 (wg 0 (δ/(m:ℝ))∪wg (1 - δ/(m:ℝ)) 1 ∪ ⋃ j∈q9 1 (m-1),wg (((j:ℝ) - δ)/(m:ℝ)) (((j:ℝ)+δ)/(m:ℝ)))<=z0 (wg 0 (δ/(m:ℝ)))+z0 (wg (1 - δ/(m:ℝ)) 1)+∑ j∈q9 1 (m-1),z0 (wg (((j:ℝ) - δ)/(m:ℝ)) (((j:ℝ)+δ)/(m:ℝ))):=by{
calc _ <=z0 (wg 0 (δ/(m:ℝ))∪wg (1 - δ/(m:ℝ)) 1)+z0 (⋃ j∈q9 1 (m-1),wg (((j:ℝ) - δ)/(m:ℝ)) (((j:ℝ)+δ)/(m:ℝ))):=MeasureTheory.measure_union_le _ _
  _ <=(z0 (wg 0 (δ/(m:ℝ)))+z0 (wg (1 - δ/(m:ℝ)) 1))+∑ j∈q9 1 (m-1),z0 (wg (((j:ℝ) - δ)/(m:ℝ)) (((j:ℝ)+δ)/(m:ℝ))):=
    by exact zb (MeasureTheory.measure_union_le _ _) (MeasureTheory.measure_biUnion_finset_le _ _)}
  have o :z0 (wg 0 (δ/(m:ℝ)))+z0 (wg (1 - δ/(m:ℝ)) 1)+∑ j∈q9 1 (m-1),z0 (wg (((j:ℝ) - δ)/(m:ℝ)) (((j:ℝ)+δ)/(m:ℝ)))=y5 (2*δ):=by{
simp only[Real.volume_Icc,sub_zero,sub_sub_cancel];have h3:∀ j:ℕ,(((j:ℝ)+δ)/(m:ℝ))-(((j:ℝ) - δ)/(m:ℝ))=2*δ/(m:ℝ):=(by intro j;ring);simp_rw[h3]
rw[qz,m3,show m-1+1-1=m-1 by omega,w4,
  ← r9,<-rh (qf _),
  ← i8 (by positivity) (by positivity),
  ← i8 (by positivity) (by positivity)]
congr 1;rw[di hm,b8];field_simp [i.ne'];ring}
  exact (h4.trans h5).trans_eq o}
lemma qia {m:ℤ} (v:m≠0) {δ:ℝ} (o:0<=δ) :z0 {r∈wg (0:ℝ) 1 | q18 ((m:ℝ)*r)<=δ}<=y5 (2*δ):=by{
have i:0< m.natAbs:=a9.mpr v
have l:{r∈wg (0:ℝ) 1 | q18 ((m:ℝ)*r)<=δ}={r∈wg (0:ℝ) 1 | q18 ((m.natAbs:ℝ)*r)<=δ}:=by{
ext r;simp only[nq]
rcases Int.natAbs_eq m with hpos | hneg
. have : (m:ℝ)=(m.natAbs:ℝ):=by
   rw[<-zd];exact qt (Int.cast:ℤ->ℝ) hpos
  rw[this]
. have : (m:ℝ)=-(m.natAbs:ℝ):=by
   rw[<-zd,<-po];exact qt (Int.cast:ℤ->ℝ) hneg
  rw[this,neg_mul,qh8]}
rw[l];exact qc8 i o}
lemma qft {m:ℤ} (o:m≠0) {δ:ℝ} (l:0<=δ) :z0 {r∈wg (0:ℝ) 1 | q18 ((m:ℝ)*r)< δ}<=y5 (2*δ):=by
 have i:{r∈wg (0:ℝ) 1 | q18 ((m:ℝ)*r)< δ} ⊆
  {r∈wg (0:ℝ) 1 | q18 ((m:ℝ)*r)<=δ}:=fun _ hr=>⟨hr.1,hr.2.le⟩
 exact (kh i).trans (qia o l)
def q4q (Dset:Finset ℕ) (Lmax:ℕ) (δ1:ℝ) (r:ℝ):Prop:=∀ d∈Dset,∀ l∈q9 1 Lmax,δ1< q18 (((l*d:ℕ):ℝ)*r)
lemma qig (Dset:Finset ℕ) (o:∀ d∈Dset,0< d)
  (Lmax:ℕ) {δ1:ℝ} (z:0<=δ1) :
  z0 {r∈wg (0:ℝ) 1 | ¬ q4q Dset Lmax δ1 r}<=y5 (2*(Dset.card:ℝ)*(Lmax:ℝ)*δ1):=by
 have v:{r∈wg (0:ℝ) 1 | ¬ q4q Dset Lmax δ1 r} ⊆
   ⋃ d∈Dset,⋃ l∈q9 1 Lmax,{r∈wg (0:ℝ) 1 | q18 (((l*d:ℕ):ℝ)*r)<=δ1}:=by
  intro r hr
  rcases hr with ⟨hr01,hnot⟩
  unfold q4q at hnot;push Not at hnot
  rcases hnot with ⟨d,hd,l,hl,hle⟩
  exact s8.mpr ⟨d,hd,s8.mpr ⟨l,hl,hr01,hle⟩⟩
 calc z0 {r∈wg (0:ℝ) 1 | ¬ q4q Dset Lmax δ1 r}
   <= z0 (⋃ d∈Dset,⋃ l∈q9 1 Lmax,{r∈wg (0:ℝ) 1 | q18 (((l*d:ℕ):ℝ)*r)<=δ1}):=kh v
  _ <=∑ d∈Dset,z0 (⋃ l∈q9 1 Lmax,{r∈wg (0:ℝ) 1 | q18 (((l*d:ℕ):ℝ)*r)<=δ1}):=MeasureTheory.measure_biUnion_finset_le _ _
  _ <=∑ d∈Dset,∑ l∈q9 1 Lmax,z0 {r∈wg (0:ℝ) 1 | q18 (((l*d:ℕ):ℝ)*r)<=δ1}:=qc fun _ _=>MeasureTheory.measure_biUnion_finset_le _ _
  _ <=∑ _d∈Dset,∑ _l∈q9 1 Lmax,y5 (2*δ1):=by{
apply qc;intro d hd;apply qc;intro l hl;have i:0< l:=(qk.mp hl).1;exact qc8 (yf i (o d hd)) z}
  _ = y5 (2*(Dset.card:ℝ)*(Lmax:ℝ)*δ1):=by{
simp only[qz,m3,show Lmax+1-1=Lmax by omega,w4,
 ← w8]
rw[<-r9,<-r9,
 ← rh (qf _),<-rh (by positivity)]
congr 1;ring}
lemma qd4 {ι:Type*} [DecidableEq ι]
  (DZset:Finset ℕ) (Tidx:Finset ι) (Tval:ι->ℕ) (Twt:ι->ℝ)
  (h5:∀ t∈Tidx,0< Tval t) (l:∀ t∈Tidx,0<=Twt t)
  (h8:∑ t∈Tidx,Twt t<=1) {δ η:ℝ} (hq:0<=δ) (hl:0< η) :
  let F:ℝ->ℝ:=fun r=>∑ t∈Tidx,if (∃ a∈DZset,∃ b∈DZset,a≠b/\q18 ((((a:ℤ)-(b:ℤ))*(Tval t:ℤ):ℤ)*r)< δ) then Twt t else 0
  z0 {r∈wg (0:ℝ) 1 | η< F r}<=y5 (2*δ*(DZset.card:ℝ)^2/η):=by
 classical
 intro F
 let B:ι->Set ℝ:=fun t=>
  {r∈wg (0:ℝ) 1 | ∃ a∈DZset,∃ b∈DZset,a≠b/\q18 ((((a:ℤ)-(b:ℤ))*(Tval t:ℤ):ℤ)*r)< δ}
 have i:∀ t∈Tidx,MeasurableSet (B t):=by{
intro t _
have hi:B t=wg (0:ℝ) 1 ∩
   ⋃ a∈DZset,⋃ b∈DZset.erase a,{r:ℝ | q18 ((((a:ℤ)-(b:ℤ))*(Tval t:ℤ):ℤ)*r)< δ}:=by
  ext r;simp only[B,nq,pz,uy,gq,ne_comm]
  tauto
rw[hi];refine measurableSet_Icc.inter (MeasurableSet.biUnion DZset.countable_toSet fun a _=>MeasurableSet.biUnion (DZset.erase a).countable_toSet fun b _=>?_);exact_mod_cast qf9 (((a:ℤ)-(b:ℤ))*(Tval t:ℤ)) δ}
 have h4:∀ t∈Tidx,z0 (B t)<=y5 (2*δ*(DZset.card:ℝ)^2):=by{
intro t ht
have hj:B t⊆⋃ a∈DZset,⋃ b∈DZset.erase a,{r∈wg (0:ℝ) 1 | q18 ((((a:ℤ)-(b:ℤ))*(Tval t:ℤ):ℤ)*r)< δ}:=by{
intro r hr
rcases hr with ⟨hr01,a,ha,b,hb,hab,hlt⟩
exact s8.mpr ⟨a,ha,s8.mpr ⟨b,gq.mpr ⟨hab.symm,hb⟩,hr01,hlt⟩⟩}
calc z0 (B t)
   <= ∑ a∈DZset,∑ b∈DZset.erase a,z0 {r∈wg (0:ℝ) 1 | q18 ((((a:ℤ)-(b:ℤ))*(Tval t:ℤ):ℤ)*r)< δ}:=(kh hj).trans ((MeasureTheory.measure_biUnion_finset_le _ _).trans (qc fun _ _=>MeasureTheory.measure_biUnion_finset_le _ _))
  _ <=∑ a∈DZset,∑ _b∈DZset.erase a,y5 (2*δ):=by{
apply qc;intro a _;apply qc;intro b hb
have ho:((a:ℤ)-(b:ℤ))*(Tval t:ℤ)≠0:=by
 apply gw
 . have : b≠a:=(gq.mp hb).1;omega
 . exact_mod_cast (h5 t ht).ne'
simpa only [rc,xx,zd] using qft ho hq}
  _ <=∑ _a∈DZset,∑ _b∈DZset,y5 (2*δ):=qc fun a _=>og (xq a DZset)
  _ = y5 (2*δ*(DZset.card:ℝ)^2):=by{
simp only[qz,w4,<-w8]
rw[<-r9,<-rh (qf _),
 ← rh (by positivity)]
congr 1;ring}}
 let g:ℝ->ENNReal:=fun r=>∑ t∈Tidx,(B t).indicator (fun _=>y5 (Twt t)) r;have o:Measurable g:=ng Tidx fun t ht=>measurable_const.indicator (i t ht);have z:AEMeasurable g z0:=o.aemeasurable
 have h6:∀ r∈wg (0:ℝ) 1,g r=y5 (F r):=by{
intro r hr01;dsimp only[g,F];rw[o9]
. apply q6 rfl;intro t _
  by_cases hp:∃ a∈DZset,∃ b∈DZset,a≠b/\q18 ((((a:ℤ)-(b:ℤ))*(Tval t:ℤ):ℤ)*r)< δ
  . have he:r∈B t:=⟨hr01,hp⟩;rw[Set.indicator_of_mem he,v8 hp]
  . have hf:r ∉ B t:=fun h=>hp h.2;rw[Set.indicator_of_notMem hf,qu hp,ENNReal.ofReal_zero]
. intro t ht;split_ifs;exact l t ht;exact zo}
 have h9:{r∈wg (0:ℝ) 1 | η< F r}⊆{r:ℝ | y5 η<=g r}:=by
  intro r hr;simp only[nq] at hr ⊢;rw[h6 r hr.1];exact ub hr.2.le
 have h0:y5 η*z0 {r∈wg (0:ℝ) 1 | η< F r}<=∫⁻ r,g r ∂z0:=by{
calc y5 η*z0 {r∈wg (0:ℝ) 1 | η< F r}
   <= y5 η*z0 {r:ℝ | y5 η<=g r}:=by gcongr
  _ <=∫⁻ r,g r ∂z0:=MeasureTheory.mul_meas_ge_le_lintegral₀ z (y5 η)}
 have h7:∫⁻ r,g r ∂z0<=y5 (2*δ*(DZset.card:ℝ)^2):=by{
dsimp only[g]
have v:∀ s:Finset ι,(∀ t∈s,MeasurableSet (B t))->∫⁻ r,(∑ t∈s,(B t).indicator (fun _=>y5 (Twt t)) r) ∂z0=∑ t∈s,∫⁻ r,(B t).indicator (fun _=>y5 (Twt t)) r ∂z0:=by{
intro s
induction s using z5 with
| empty=>intro _;simp
| @insert a s has ih=>
 intro hs;have hn:Measurable (fun r=>(B a).indicator (fun _=>y5 (Twt a)) r):=measurable_const.indicator (hs a (vo a s));simp_rw[yv has];rw[MeasureTheory.lintegral_add_left hn,ih (fun t ht=>hs t (qv ht))]}
rw[v Tidx i]
calc ∑ t∈Tidx,∫⁻ r,(B t).indicator (fun _=>y5 (Twt t)) r ∂z0
   = ∑ t∈Tidx,y5 (Twt t)*z0 (B t):=by{
apply q6 rfl;intro t ht;rw[MeasureTheory.lintegral_indicator (i t ht),MeasureTheory.setLIntegral_const]}
  _ <=∑ t∈Tidx,y5 (Twt t)*y5 (2*δ*(DZset.card:ℝ)^2):=by{
apply qc;intro t ht;gcongr;exact h4 t ht}
  _ = (∑ t∈Tidx,y5 (Twt t))*y5 (2*δ*(DZset.card:ℝ)^2):=by rw[vj]
  _ = y5 (∑ t∈Tidx,Twt t)*y5 (2*δ*(DZset.card:ℝ)^2):=by rw[o9 l]
  _ <=y5 1*y5 (2*δ*(DZset.card:ℝ)^2):=by gcongr
  _ = y5 (2*δ*(DZset.card:ℝ)^2):=by simp}
 have h2:y5 η≠0:=(ENNReal.ofReal_pos.mpr hl).ne';have h3:y5 η≠⊤:=x5;rw[ENNReal.ofReal_div_of_pos hl,ENNReal.le_div_iff_mul_le (Or.inl h2) (Or.inl h3),wy];exact h0.trans h7
lemma qfq {K:ℕ} {lam:Fin K->ℝ}
  (h3:∀ i,0<=lam i) (h4:∀ i j:Fin K,i< j->8*lam i<=lam j)
  (l:Fin K) :
  ∑ i∈qa.filter (fun i:Fin K=>i< l),lam i<=(1/7:ℝ)*lam l:=by
 suffices hgen:∀ m:ℕ,(hm:m< K)->∑ i∈qa.filter (fun i:Fin K=>i.val< m),lam i<=(1/7:ℝ)*lam ⟨m,hm⟩ by
  simpa only [Fin.lt_def] using hgen l.val l.isLt
 intro m
 induction m with
 | zero=>
  intro hm;have h0:qa.filter (fun i:Fin K=>i.val<0)=∅:=by ext i;simp
  rw[h0,fc];have:=h3 ⟨0,hm⟩;linarith
 | succ m ih=>
  intro hm;have o:m< K:=Nat.lt_of_succ_lt hm
  have z:qa.filter (fun i:Fin K=>i.val< m+1)=insert ⟨m,o⟩ (qa.filter (fun i:Fin K=>i.val< m)):=by
   ext i;simp only[q4,qe,bg,wz,Fin.ext_iff];omega
  have v:(⟨m,o⟩:Fin K) ∉ qa.filter (fun i:Fin K=>i.val< m):=by simp
  rw[z,yv v];have h1:=ih o;have h2:8*lam ⟨m,o⟩<=lam ⟨m+1,hm⟩:=h4 ⟨m,o⟩ ⟨m+1,hm⟩ (by simp[Fin.lt_def])
  linarith
noncomputable def q6d {K:ℕ} (Dset:Finset ℕ) (P:Fin K->Finset ℕ)
  (I:Finset (Fin K)) (hI:I.Nonempty):Finset ℕ:=
 (Dset ×ˢ Fintype.piFinset (fun i:{j:Fin K // j∈I.erase (I.max' hI)}=>P i.1)).image
  fun dq=>dq.1*∏ i:{j:Fin K // j∈I.erase (I.max' hI)},dq.2 i
noncomputable def q2u {K:ℕ} (Dset:Finset ℕ) (P:Fin K->Finset ℕ)
  (w:(i:Fin K)->ℕ->ℝ) (lam:Fin K->ℝ)
  (I:Finset (Fin K)) (hI:I.Nonempty) (r:ℝ):ℝ:=
 ∑ q∈Fintype.piFinset (fun i:{j:Fin K // j ∉ I}=>P i.1),if (∃ a∈q6d Dset P I hI,∃ b∈q6d Dset P I hI,a≠b/\q18 ((((a:ℤ)-(b:ℤ))*((∏ i:{j:Fin K // j ∉ I},q i:ℕ):ℤ):ℤ)*r) < 100*qb (-lam (I.max' hI)))
  then ∏ i:{j:Fin K // j ∉ I},w i.1 (q i)
  else 0
lemma qdw {K:ℕ} (Dset:Finset ℕ)
  (P:Fin K->Finset ℕ) (w:(i:Fin K)->ℕ->ℝ) (lam:Fin K->ℝ)
  (h7:∀ i,∀ q∈P i,0< q)
  (h3:∀ i,∀ q∈P i,0<=w i q)
  (h6:∀ i,∑ q∈P i,w i q<=1)
  (z:∀ i,0<=lam i)
  (hg:∀ i j:Fin K,i< j->8*lam i<=lam j)
  (h5:∀ i,((P i).card:ℝ)<=qb (2*lam i))
  (I:Finset (Fin K)) (hI:I.Nonempty) :
  z0 {r∈wg (0:ℝ) 1 | qb (-lam (I.max' hI)/4)< q2u Dset P w lam I hI r}<=y5 (200*(Dset.card:ℝ)^2*qb (-(5/28:ℝ)*lam (I.max' hI))):=by
 classical
 set l:=I.max' hI;set Tidx:=Fintype.piFinset (fun i:{j:Fin K // j ∉ I}=>P i.1);let Tval:(∀ i:{j:Fin K // j ∉ I},ℕ)->ℕ:=fun q=>∏ i,q i;let Twt:(∀ i:{j:Fin K // j ∉ I},ℕ)->ℝ:=fun q=>∏ i,w i.1 (q i)
 have h8:∀ q∈Tidx,0< Tval q:=by
  intro q hq;refine vp fun i _=>h7 i.1 (q i) (bc.mp hq i)
 have h2:∀ q∈Tidx,0<=Twt q:=by
  intro q hq;refine zt fun i _=>h3 i.1 (q i) (bc.mp hq i)
 have h0:∑ q∈Tidx,Twt q<=1:=by{
have h1:∑ q∈Tidx,Twt q=∏ i:{j:Fin K // j ∉ I},∑ a∈P i.1,w i.1 a:=by
 dsimp only[Tidx,Twt];exact (Finset.prod_univ_sum (t:=fun i:{j:Fin K // j ∉ I}=>P i.1) (f:=fun i a=>w i.1 a)).symm
rw[h1]
exact q9k _ _
 (fun i _=>qw fun a ha=>h3 i.1 a ha)
 (fun i _=>h6 i.1)}
 have h9:((q6d Dset P I hI).card:ℝ)^2<=(Dset.card:ℝ)^2*qb ((4/7:ℝ)*lam l):=by{
have v:(q6d Dset P I hI).card<=Dset.card*∏ i:{j:Fin K // j∈I.erase l},(P i.1).card:=by
 unfold q6d
 calc _ <=(Dset ×ˢ Fintype.piFinset (fun i:{j:Fin K // j∈I.erase l}=>P i.1)).card:=dh
  _ = Dset.card*(Fintype.piFinset (fun i:{j:Fin K // j∈I.erase l}=>P i.1)).card:=fo _ _
  _ = Dset.card*∏ i:{j:Fin K // j∈I.erase l},(P i.1).card:=by rw[pe]
have hb:∑ i:{j:Fin K // j∈I.erase l},lam i.1<=(1/7:ℝ)*lam l:=by{
have he:(∑ i:{j:Fin K // j∈I.erase l},lam i.1)=∑ i∈I.erase l,lam i:=(by rw[bv]);rw[he]
have hj:I.erase l⊆qa.filter (fun i:Fin K=>i< l):=by
 intro i hi;rw[gq] at hi;rw[q4];exact ⟨qe _,ki (Finset.le_max' I i hi.2) hi.1⟩
exact (wu hj fun i _ _=>z i).trans
 (qfq z hg l)}
have o:((q6d Dset P I hI).card:ℝ)<=(Dset.card:ℝ)*qb ((2/7:ℝ)*lam l):=by{
calc ((q6d Dset P I hI).card:ℝ)
    <= (Dset.card:ℝ)*∏ i:{j:Fin K // j∈I.erase l},((P i.1).card:ℝ):=by exact_mod_cast v
 _ <=(Dset.card:ℝ)*∏ i:{j:Fin K // j∈I.erase l},qb (2*lam i.1):=by{
apply q5 _ (qf _);exact qlj _ _ _ (fun _ _=>qf _) (fun i _=>h5 i.1)}
 _ = (Dset.card:ℝ)*qb (∑ i:{j:Fin K // j∈I.erase l},2*lam i.1):=by rw[jh]
 _ = (Dset.card:ℝ)*qb (2*∑ i:{j:Fin K // j∈I.erase l},lam i.1):=by rw[<-qd]
 _ <=(Dset.card:ℝ)*qb ((2/7:ℝ)*lam l):=by{
apply q5 (w9.mpr (by linarith)) (qf _)}}
have hn:=mul_self_le_mul_self (qf _) o
have hf:((Dset.card:ℝ)*qb ((2/7:ℝ)*lam l))*((Dset.card:ℝ)*qb ((2/7:ℝ)*lam l))=(Dset.card:ℝ)^2*qb ((4/7:ℝ)*lam l):=by
 rw[show (Dset.card:ℝ)*qb ((2/7:ℝ)*lam l)*((Dset.card:ℝ)*qb ((2/7:ℝ)*lam l))=
       (Dset.card:ℝ)^2*(qb ((2/7:ℝ)*lam l)*qb ((2/7:ℝ)*lam l)) by ring,
  ← bx]
 congr 2;ring
simpa only [sq,hf] using hn}
 have hd:=qd4 (q6d Dset P I hI) Tidx Tval Twt
  h8 h2 h0 (δ:=100*qb (-lam l)) (η:=qb (-lam l/4))
  (by positivity) (z1 _)
 refine hd.trans (ub ?_)
 calc 2*(100*qb (-lam l))*((q6d Dset P I hI).card:ℝ)^2/qb (-lam l/4)
   <= 2*(100*qb (-lam l))*((Dset.card:ℝ)^2*qb ((4/7:ℝ)*lam l))/
       qb (-lam l/4):=by gcongr
  _ = 200*(Dset.card:ℝ)^2*
       (qb (-lam l)*qb ((4/7:ℝ)*lam l)/qb (-lam l/4)):=by ring
  _ = 200*(Dset.card:ℝ)^2*qb (-(5/28:ℝ)*lam l):=by
    rw[<-bx,<-Real.exp_sub];congr 2;ring
lemma qf7 {K:ℕ} (Dset:Finset ℕ)
  (P:Fin K->Finset ℕ) (w:(i:Fin K)->ℕ->ℝ) (lam:Fin K->ℝ)
  (h0:∀ d∈Dset,0< d)
  (h1:∀ i,∀ q∈P i,0< q)
  (h5:∀ i,∀ q∈P i,0<=w i q)
  (z:∀ i,∑ q∈P i,w i q<=1)
  (o:∀ i,0<=lam i)
  (h6:∀ i j:Fin K,i< j->8*lam i<=lam j)
  (v:∀ i,((P i).card:ℝ)<=qb (2*lam i))
  (Lmax:ℕ) {δ1 lamMin:ℝ} (h7:0<=δ1) (l:∀ i,lamMin<=lam i) :
  z0
    ({r∈wg (0:ℝ) 1 | ¬ q4q Dset Lmax δ1 r} ∪ ⋃ (I:Finset (Fin K)) (hI:I.Nonempty),
         {r∈wg (0:ℝ) 1 | qb (-lam (I.max' hI)/4)< q2u Dset P w lam I hI r})<=
   y5 (2*(Dset.card:ℝ)*(Lmax:ℝ)*δ1+(2^K:ℝ)*200*(Dset.card:ℝ)^2*qb (-(5/28:ℝ)*lamMin)):=by
 classical
 let B2:Finset (Fin K)->Set ℝ:=fun I=>if hI:I.Nonempty then
   {r∈wg (0:ℝ) 1 | qb (-lam (I.max' hI)/4)< q2u Dset P w lam I hI r}
  else ∅
 have h2:(⋃ (I:Finset (Fin K)) (hI:I.Nonempty),
   {r∈wg (0:ℝ) 1 | qb (-lam (I.max' hI)/4)< q2u Dset P w lam I hI r}) ⊆
   ⋃ I∈(qa:Finset (Finset (Fin K))),B2 I:=by
  intro r hr;simp only[uy] at hr ⊢
  rcases hr with ⟨I,hI,hmem⟩
  exact ⟨I,qe I,by simp only[B2,hI,dite_true];exact hmem⟩
 have h4:z0 (⋃ (I:Finset (Fin K)) (hI:I.Nonempty),
   {r∈wg (0:ℝ) 1 | qb (-lam (I.max' hI)/4)< q2u Dset P w lam I hI r})<=
   y5 ((2^K:ℝ)*200*(Dset.card:ℝ)^2*qb (-(5/28:ℝ)*lamMin)):=by
  calc _ <=z0 (⋃ I∈(qa:Finset (Finset (Fin K))),B2 I):=kh h2
   _ <=∑ I∈(qa:Finset (Finset (Fin K))),z0 (B2 I):=MeasureTheory.measure_biUnion_finset_le _ _
   _ <=∑ _I∈(qa:Finset (Finset (Fin K))),y5 (200*(Dset.card:ℝ)^2*qb (-(5/28:ℝ)*lamMin)):=by{
apply qc;intro I _;dsimp only[B2]
split_ifs with hI
. refine (qdw Dset P w lam h1 h5 z o h6 v I hI).trans ?_;apply ub;have h9:=l (I.max' hI);exact q5 (w9.mpr (by linarith)) (by positivity)
. simp}
   _ = y5 ((2^K:ℝ)*200*(Dset.card:ℝ)^2*qb (-(5/28:ℝ)*lamMin)):=by{
rw[qz,wj,u9,wn,w4,← r9,<-rh (qf _)];congr 1;push_cast;ring}
 have h3:=qig Dset h0 Lmax h7
 calc z0 _
   <= z0 {r∈wg (0:ℝ) 1 | ¬ q4q Dset Lmax δ1 r}+z0 (⋃ (I:Finset (Fin K)) (hI:I.Nonempty),
        {r∈wg (0:ℝ) 1 | qb (-lam (I.max' hI)/4)< q2u Dset P w lam I hI r}):=
    MeasureTheory.measure_union_le _ _
  _ <=y5 (2*(Dset.card:ℝ)*(Lmax:ℝ)*δ1)+y5 ((2^K:ℝ)*200*(Dset.card:ℝ)^2*qb (-(5/28:ℝ)*lamMin)):=
    by exact zb h3 h4
  _ = y5 _:=by
    rw[<-i8 (by positivity) (by positivity)]
end
end GoldbachQuasiRh
