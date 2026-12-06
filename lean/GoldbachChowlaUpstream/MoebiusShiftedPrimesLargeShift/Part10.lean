import GoldbachChowlaUpstream.MoebiusShiftedPrimesLargeShift.Part09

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
section Mod8b2MinorFinal
open scoped Real Classical FourierTransform
open Complex MeasureTheory Filter Topology
open GoldbachQuasiRh GoldbachTypeI GoldbachVaughan GoldbachMod8a
abbrev q73 (cfg:Mod8bDynCfg) (G:Mod8bGrid) (M0:ℕ):=G.Cell × js cfg M0
def q48 (cfg:Mod8bDynCfg) (G:Mod8bGrid) (M0:ℕ)
  (x:q73 cfg G M0):ℝ:=
 G.vol*jz cfg.P (ju cfg) x.2
lemma qj7 (i:Mod8bDynCfg) (G:Mod8bGrid) (M0:ℕ)
  (x:q73 i G M0):0<=q48 i G M0 x:=by
 unfold q48 Mod8bGrid.vol;exact qs (by positivity) (q29 _ _ _)
def q7q (cfg:Mod8bDynCfg) (G:Mod8bGrid) (M0:ℕ)
  (x:q73 cfg G M0):ℂ:=
 q1m cfg.P (ju cfg) (q13 cfg) x.2
lemma qlu (i:Mod8bDynCfg) (G:Mod8bGrid) (M0:ℕ) :q1k (q48 i G M0) (q7q i G M0)<=15:=by{
have o:(0:ℝ)<((G.N1*G.N2*G.N3:ℕ):ℝ):=by exact_mod_cast yf (yf G.hN1 G.hN2) G.hN3
have l:0<=G.vol:=by unfold Mod8bGrid.vol;positivity
unfold q1k q48 q7q;rw[yq]
calc ∑ Q:G.Cell,∑ s:js i M0,G.vol*jz i.P (ju i) s*‖q1m i.P (ju i) (q13 i) s‖^2
  = ∑ _Q:G.Cell,G.vol*q1k (jz i.P (ju i))
      (q1m i.P (ju i) (q13 i)):=
   q6 rfl fun Q _=>by{
unfold q1k;rw[qd];exact q6 rfl fun s _=>by ring}
 _ <=∑ _Q:G.Cell,G.vol*1:=qc fun _ _=>q5 (qbs _ _ _) l
 _ = 15:=by{
have v:(G.N1:ℝ)≠0:=ds.mpr (by have:=G.hN1;omega)
have z:(G.N2:ℝ)≠0:=ds.mpr (by have:=G.hN2;omega)
have h3:(G.N3:ℝ)≠0:=ds.mpr (by have:=G.hN3;omega)
rw[wh,qz,wj,l3,l3,wn,wn,wn,w4];unfold Mod8bGrid.vol;push_cast;field_simp [v,z,h3]}}
def q5o (cfg:Mod8bDynCfg) (G:Mod8bGrid) (M0:ℕ)
  (K:G.Cell->js cfg M0->js cfg M0->ℂ)
  (x y:q73 cfg G M0):ℂ:=
 if x.1=y.1 then ((1/G.vol:ℝ):ℂ)*K x.1 x.2 y.2 else 0
private lemma qbk (G:Mod8bGrid):0< G.vol:=by
 unfold Mod8bGrid.vol;have : (0:ℝ)<((G.N1*G.N2*G.N3:ℕ):ℝ):=by exact_mod_cast yf (yf G.hN1 G.hN2) G.hN3
 positivity
private lemma q78 {α:Type*} [DecidableEq α] (s:Finset α) (f g:α->ℝ)
  (l:∀ a∈s,0<=f a) (i:∀ a∈s,f a<=g a) :
  ∏ a∈s,f a<=∏ a∈s,g a:=by
 induction s using z5 with
 | empty=>simp
 | insert a s ha ih=>
   rw[zm ha,zm ha]
   exact ql (i a (vo a s))
    (ih (fun x hx=>l x (qv hx)) (fun x hx=>i x (qv hx)))
    (zt fun x hx=>l x (qv hx))
    ((l a (vo a s)).trans (i a (vo a s)))
private lemma q7t {α:Type*} [DecidableEq α] {q:ℕ} (o:vm q)
  (s:Finset α) (f:α->ℕ) (i:q ∣ ∏ a∈s,f a):∃ a∈s,q ∣ f a:=by
 induction s using z5 with
 | empty=>rw[na] at i;exact cy i o.not_dvd_one
 | insert a s ha ih=>
   rw[zm ha] at i
   rcases o.dvd_mul.mp i with h1 | h2
   . exact ⟨a,vo a s,h1⟩
   . obtain ⟨b,v,l⟩:=ih h2;exact ⟨b,qv v,l⟩
private lemma q2e {d:ℕ} (c:ℂ) (f:(Fin d->ℝ)->ℂ) (hf:Continuous f) :Continuous (fun θs=>c*f θs):=continuous_const.mul hf
private lemma qez {l:Type*} [DecidableEq l] {d:ℕ}
  (s:Finset l) (f:l->(Fin d->ℝ)->ℂ) (o:∀ i∈s,Continuous (f i)) :
  Continuous (fun θs=>∑ i∈s,f i θs):=by
 induction s using z5 with
 | empty=>simp only[fc];exact continuous_const
 | insert a s ha ih=>
   have heq:(fun θs=>∑ i∈insert a s,f i θs)=fun θs=>f a θs+∑ i∈s,f i θs:=
    funext fun θs=>yv ha
   rw[heq];exact (o a (vo a s)).add (ih fun i hi=>o i (qv hi))
private lemma qe1 {S:Type*} [Fintype S] {d:ℕ} (μ:S->ℝ) (u:S->ℂ)
  (v:(Fin d->ℝ)->S->ℂ) (i:∀ s,Continuous (fun θs=>v θs s)) :
  Continuous (fun θs=>q2c μ u (v θs)):=by
 unfold q2c;exact qez qa _ fun s _=>q2e _ _ (i s)
lemma qep (i:Mod8bDynCfg) (G:Mod8bGrid) (M0:ℕ)
  (K:G.Cell->js i M0->js i M0->ℂ)
  (f:q73 i G M0->ℂ) (x:q73 i G M0) :
  q0k (q48 i G M0) (q5o i G M0 K) f x=q0k (jz i.P (ju i)) (K x.1) (fun t=>f (x.1,t)) x.2:=by
 have l:(G.vol:ℂ)≠0:=cc.mpr (qbk G).ne';unfold q0k q5o q48;rw[yq,yo x.1]
 . refine q6 rfl fun t _=>?_;simp only[↓reduceIte,xz,gl,dz];field_simp [l]
 . intro Q _ hne;exact qx fun t _=>by rw[qu (Ne.symm hne),zn,zn]
 . intro h;exact cy (qe _) h
lemma qbx (cfg:Mod8bDynCfg) (G:Mod8bGrid) (M0:ℕ) :∀ (m:ℕ) (K:Fin m->G.Cell->js cfg M0->js cfg M0->ℂ)
                (f:q73 cfg G M0->ℂ) (Q:G.Cell) (s:js cfg M0),
  q2o (q48 cfg G M0) m (fun j=>q5o cfg G M0 (K j)) f (Q,s)=q2o (jz cfg.P (ju cfg)) m (fun j=>K j Q) (fun t=>f (Q,t)) s
 | 0,_,_,_,_=>rfl
 | m+1,K,f,Q,s=>by{
simp only[q2o];rw[qep];congr 1;funext t;exact qbx cfg G M0 m (fun i=>K i.succ) f Q t}
lemma qbh (i:Mod8bDynCfg) (G:Mod8bGrid) (M0:ℕ) (m:ℕ)
  (K:Fin m->G.Cell->js i M0->js i M0->ℂ) :
  q2c (q48 i G M0) (q7q i G M0)
   (q2o (q48 i G M0) m (fun j=>q5o i G M0 (K j)) (q7q i G M0))=
   ∑ Q:G.Cell,(G.vol:ℂ)*q2c (jz i.P (ju i))
    (q1m i.P (ju i) (q13 i))
    (q2o (jz i.P (ju i)) m (fun j=>K j Q) (q1m i.P (ju i) (q13 i))):=by
 unfold q2c;rw[yq];refine q6 rfl fun Q _=>?_;rw[qd];refine q6 rfl fun s _=>?_;rw[qbx];unfold q48 q7q;push_cast;ring
lemma q61 (i:Mod8bDynCfg) (G:Mod8bGrid) (M0:ℕ)
  (K:G.Cell->js i M0->js i M0->ℂ) {B:ℝ} (z:0<=B)
  (hK:∀ Q:G.Cell,q0x (jz i.P (ju i)) (K Q) B) :
  q0x (q48 i G M0) (q5o i G M0 K) B:=by
 refine ⟨z,fun f=>?_⟩;have l:=(qbk G).le;unfold q1k q48;rw[yq (f:=fun x:G.Cell × js i M0=>G.vol*jz i.P (ju i) x.2*‖q0k (fun y:q73 i G M0=>G.vol*jz i.P (ju i) y.2) (q5o i G M0 K) f x‖^2),yq (f:=fun x:G.Cell × js i M0=>G.vol*jz i.P (ju i) x.2*‖f x‖^2),qd];refine qc fun Q _=>?_
 have o:(∑ s:js i M0,G.vol*jz i.P (ju i) s*‖q0k (q48 i G M0) (q5o i G M0 K) f (Q,s)‖^2)=G.vol*q1k (jz i.P (ju i))
   (q0k (jz i.P (ju i)) (K Q) (fun t=>f (Q,t))):=by
  unfold q1k;rw[qd];exact q6 rfl fun s _=>by rw[qep];ring
 have v:B^2*∑ s:js i M0,G.vol*jz i.P (ju i) s*‖f (Q,s)‖^2=G.vol*(B^2*q1k (jz i.P (ju i)) (fun t=>f (Q,t))):=by
  unfold q1k;rw[qd,qd,qd];exact q6 rfl fun s _=>by ring
 dsimp only;change (∑ s:js i M0,G.vol*jz i.P (ju i) s*‖q0k (q48 i G M0) (q5o i G M0 K) f (Q,s)‖^2)<=B^2*∑ s:js i M0,G.vol*jz i.P (ju i) s*‖f (Q,s)‖^2;rw[o,v];exact q5 ((hK Q).2 (fun t=>f (Q,t))) l
def qbw (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (lam:Fin cfg.k->ℝ) {M0:ℕ} :js cfg M0->js cfg M0->ℂ:=fun s t=>∑ Sset:Finset (Fin cfg.k),∑ Iset:Finset (Fin cfg.k),q23 cfg M0 (q05 cfg G Q lam) Sset Iset s t
lemma qmd (i:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (lam:Fin i.k->ℝ)
  {M0:ℕ} (s t:js i M0) :
  qbw i G Q lam (M0:=M0) s t=q7w i G Q lam s t+q7e i G Q lam s t - q7d i G Q lam s t:=by
 have o:∀ Sset Iset:Finset (Fin i.k),q23 i M0 (q05 i G Q lam) Sset Iset s t=q23 i M0 (q3f i G Q lam) Sset Iset s t - q23 i M0 (q4t i G Q lam) Sset Iset s t:=fun Sset Iset=>by{
unfold q23 qhb;rw[<-ym];refine q6 rfl fun u _=>?_;rw[<-u7];refine qt (q1h i M0 s u*(jz (J:=i.J_aux) (M0:=M0) i.P (ju i) u:ℂ)*·) ?_;rw[<-ym];refine q6 rfl fun v _=>?_;rw[<-o0,<-o0];refine qt (·*(jz (J:=i.J_aux) (M0:=M0) i.P (ju i) v:ℂ)*q1h i M0 v t) ?_;unfold q1s;split_ifs
. rw[qlw];ring
. ring}
 unfold qbw q7w q7e q7d;rw[add_sub_assoc,<-ym]
 have z:(∑ Sset:Finset (Fin i.k),((∑ Iset:Finset (Fin i.k),if Sset.Nonempty\/Iset.Nonempty then q23 i M0 (q3f i G Q lam) Sset Iset s t else 0) - ∑ Iset:Finset (Fin i.k),if Sset.Nonempty\/Iset.Nonempty then q23 i M0 (q4t i G Q lam) Sset Iset s t else 0))=∑ Sset:Finset (Fin i.k),∑ Iset:Finset (Fin i.k),if Sset.Nonempty\/Iset.Nonempty then q23 i M0 (q05 i G Q lam) Sset Iset s t else 0:=q6 rfl fun Sset _=>by
   rw[<-ym];exact q6 rfl fun Iset _=>by split_ifs;exact (o Sset Iset).symm;ring
 rw[z]
 have h0:(∑ Iset:Finset (Fin i.k),if (∅:Finset (Fin i.k)).Nonempty\/Iset.Nonempty then q23 i M0 (q05 i G Q lam) ∅ Iset s t else 0)=∑ Iset∈qa.erase (∅:Finset (Fin i.k)),q23 i M0 (q05 i G Q lam) ∅ Iset s t:=by
  rw[<-mm _ _ (qe (∅:Finset (Fin i.k)))];simp only[Finset.not_nonempty_empty,or_self,↓reduceIte,m7];exact q6 rfl fun Iset hI=>v8 (Or.inr (m5.mpr (gq.mp hI).1))
 have l:(∑ Sset∈qa.erase (∅:Finset (Fin i.k)),∑ Iset:Finset (Fin i.k),if Sset.Nonempty\/Iset.Nonempty then q23 i M0 (q05 i G Q lam) Sset Iset s t else 0)=∑ Sset∈qa.erase (∅:Finset (Fin i.k)),∑ Iset:Finset (Fin i.k),q23 i M0 (q05 i G Q lam) Sset Iset s t:=q6 rfl fun Sset hS=>q6 rfl fun Iset _=>v8 (Or.inl (m5.mpr (gq.mp hS).1));have hL:(∑ Sset:Finset (Fin i.k),∑ Iset:Finset (Fin i.k),q23 i M0 (q05 i G Q lam) Sset Iset s t)=q23 i M0 (q05 i G Q lam) ∅ ∅ s t+(∑ Iset∈qa.erase (∅:Finset (Fin i.k)),q23 i M0 (q05 i G Q lam) ∅ Iset s t)+∑ Sset∈qa.erase (∅:Finset (Fin i.k)),∑ Iset:Finset (Fin i.k),q23 i M0 (q05 i G Q lam) Sset Iset s t:=by rw[<-mm _ _ (qe (∅:Finset (Fin i.k))),← mm _ _ (qe (∅:Finset (Fin i.k)))]
 have hR:(∑ Sset:Finset (Fin i.k),∑ Iset:Finset (Fin i.k),if Sset.Nonempty\/Iset.Nonempty then q23 i M0 (q05 i G Q lam) Sset Iset s t else 0)=(∑ Iset∈qa.erase (∅:Finset (Fin i.k)),q23 i M0 (q05 i G Q lam) ∅ Iset s t)+∑ Sset∈qa.erase (∅:Finset (Fin i.k)),∑ Iset:Finset (Fin i.k),q23 i M0 (q05 i G Q lam) Sset Iset s t:=by rw[<-mm _ _ (qe (∅:Finset (Fin i.k))),h0,l]
 rw[hL,hR];ring
def q0y (cfg:Mod8bDynCfg):ℕ:=cfg.k*(cfg.J_aux+1)+2*cfg.R*cfg.k
def q5d (cfg:Mod8bDynCfg):ℕ:=((qa:Finset (Fin cfg.k)).biUnion cfg.P.pool).sup id+1
private lemma q6a (l:Mod8bDynCfg) (i:Fin l.k) (p:q01 l.P i) :p.1< q5d l:=by
 unfold q5d;have o:p.1∈(qa:Finset (Fin l.k)).biUnion l.P.pool:=w6.mpr ⟨i,qe i,p.2⟩;exact Nat.lt_succ_of_le (Finset.le_sup (f:=id) o)
def q0u (cfg:Mod8bDynCfg) (i:Fin cfg.k) (h:Fin (cfg.J_aux+1)):Fin (q0y cfg):=⟨i.1*(cfg.J_aux+1)+h.1,by
 unfold q0y;have hi:i.1+1<=cfg.k:=i.2;have hh:h.1< cfg.J_aux+1:=h.2;nlinarith⟩
def q0g (cfg:Mod8bDynCfg) (j:Fin (2*cfg.R)) (i:Fin cfg.k):Fin (q0y cfg):=⟨cfg.k*(cfg.J_aux+1)+j.1*cfg.k+i.1,by
 unfold q0y;have hj:j.1+1<=2*cfg.R:=j.2;have hi:i.1< cfg.k:=i.2;nlinarith⟩
def qg9 (cfg:Mod8bDynCfg) (x:Fin (q0y cfg)):Fin (2*cfg.R):=if h:x.1< cfg.k*(cfg.J_aux+1) then
  ⟨0,by unfold Mod8bDynCfg.R;have:=ru cfg.R_pow;omega⟩
 else ⟨(x.1-cfg.k*(cfg.J_aux+1))/cfg.k,by
   have hk:=cfg.hk;have hx:=x.2;unfold q0y at hx
   exact (cq hk).mpr (by omega)⟩
def q0r (cfg:Mod8bDynCfg) (x:Fin (q0y cfg)):Fin cfg.k:=if h:x.1< cfg.k*(cfg.J_aux+1) then ⟨x.1/(cfg.J_aux+1),(cq (yn _)).mpr h⟩
 else ⟨(x.1-cfg.k*(cfg.J_aux+1)) % cfg.k,Nat.mod_lt _ cfg.hk⟩
private def qml (cfg:Mod8bDynCfg) :(Fin cfg.k × Fin (cfg.J_aux+1)) ⊕ (Fin (2*cfg.R) × Fin cfg.k) ≃ Fin (q0y cfg) where
 toFun
  | Sum.inl ih=>q0u cfg ih.1 ih.2
  | Sum.inr ji=>q0g cfg ji.1 ji.2
 invFun x:=if h:x.1< cfg.k*(cfg.J_aux+1) then Sum.inl (⟨x.1/(cfg.J_aux+1),(cq (yn _)).mpr h⟩,⟨x.1 % (cfg.J_aux+1),Nat.mod_lt _ (yn _)⟩)
  else Sum.inr (⟨(x.1-cfg.k*(cfg.J_aux+1))/cfg.k,
      (cq cfg.hk).mpr (by have hx:=x.2;unfold q0y at hx;omega)⟩,
     ⟨(x.1-cfg.k*(cfg.J_aux+1)) % cfg.k,Nat.mod_lt _ cfg.hk⟩)
 left_inv y:=by{
cases y with
| inl ih=>
  rcases ih with ⟨i,h⟩
  have hlt:(q0u cfg i h).1< cfg.k*(cfg.J_aux+1):=(by dsimp only[q0u];have hi:i.1+1<=cfg.k:=i.2;have hh:h.1< cfg.J_aux+1:=h.2;nlinarith);dsimp only;rw[dc hlt];refine qt Sum.inl (yk ?_ ?_)
  . apply y7;dsimp only[q0u];rw[wy i.1 (cfg.J_aux+1),pa (yn _),no h.2,dk]
  . apply y7;dsimp only[q0u];rw[wy i.1 (cfg.J_aux+1),ln,cn h.2]
| inr ji=>
  rcases ji with ⟨j,i⟩
  have hge:¬ (q0g cfg j i).1< cfg.k*(cfg.J_aux+1):=(by dsimp only[q0g];omega);dsimp only;rw[ll hge];refine qt Sum.inr (yk ?_ ?_)
  . apply y7;dsimp only[q0g];rw[p6,fw,wy j.1 cfg.k,pa cfg.hk,no i.2,dk]
  . apply y7;dsimp only[q0g];rw[p6,fw,wy j.1 cfg.k,ln,cn i.2]}
 right_inv x:=by{
by_cases h:x.1< cfg.k*(cfg.J_aux+1)
. simp only[h,↓reduceDIte,q0u];apply y7;dsimp only;rw[wy,dp]
. simp only[h,↓reduceDIte,q0g];apply y7;dsimp only
  have hsub:(x.1-cfg.k*(cfg.J_aux+1))/cfg.k*cfg.k+(x.1-cfg.k*(cfg.J_aux+1)) % cfg.k=
    x.1-cfg.k*(cfg.J_aux+1):=by rw[wy];exact dp _ _
  omega}
def q4u (cfg:Mod8bDynCfg) {M0:ℕ}
  (σ:ws (Fin (q0y cfg))) (θs:Fin (q0t σ)->ℝ)
  (s:js cfg M0):ℂ:=
 ∏ i:Fin cfg.k,∏ h:Fin (cfg.J_aux+1),qbt (q7j σ θs (q0u cfg i h)) ((s.active i h).1:ℤ)
def q43 (cfg:Mod8bDynCfg) {M0:ℕ}
  (σ:ws (Fin (q0y cfg))) (θs:Fin (q0t σ)->ℝ)
  (j:Fin (2*cfg.R)) (Iset:Finset (Fin cfg.k))
  (t:js cfg M0):ℂ:=
 ∏ i:Fin cfg.k,qbt (q7j σ θs (q0g cfg j i))
   (if i∈Iset then ((q5d cfg+(q0g cfg j i).1:ℕ):ℤ) else ((t.active i (v5 cfg.J_aux)).1:ℤ))
private lemma qnc (i:Mod8bDynCfg) {M0:ℕ}
  (o:ws (Fin (q0y i))) (l:Fin (q0t o)->ℝ)
  (s:js i M0):‖q4u i o l s‖=1:=by
 unfold q4u;simp only[norm_prod,qpd,mb]
private lemma qnd (i:Mod8bDynCfg) {M0:ℕ}
  (o:ws (Fin (q0y i))) (l:Fin (q0t o)->ℝ)
  (j:Fin (2*i.R)) (Iset:Finset (Fin i.k))
  (t:js i M0):‖q43 i o l j Iset t‖=1:=by
 unfold q43;simp only[norm_prod,qpd,mb]
def q4b (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (lam:Fin cfg.k->ℝ) (M0:ℕ)
  (σ:ws (Fin (q0y cfg))) (θs:Fin (q0t σ)->ℝ)
  (j:Fin (2*cfg.R)) (s t:js cfg M0):ℂ:=
 (if j.1=0 then q4u cfg σ θs s else 1)*∑ Sset:Finset (Fin cfg.k),∑ Iset:Finset (Fin cfg.k),q23 cfg M0
   (fun a b=>q43 cfg σ θs j Iset b*q05 cfg G Q lam a b) Sset Iset s t
def qhc (cfg:Mod8bDynCfg) (G:Mod8bGrid) (lam:Fin cfg.k->ℝ) (M0:ℕ)
  (σ:ws (Fin (q0y cfg))) (θs:Fin (q0t σ)->ℝ)
  (j:Fin (2*cfg.R)):q73 cfg G M0->q73 cfg G M0->ℂ:=
 q5o cfg G M0 (fun Q=>q4b cfg G Q lam M0 σ θs j)
def q6h (cfg:Mod8bDynCfg) (G:Mod8bGrid) (lam:Fin cfg.k->ℝ) (M0:ℕ)
  (σ:ws (Fin (q0y cfg))):ℂ:=
 ((q0d cfg.h*(6/v4^2):ℝ):ℂ)*q0j (q0t σ) fun θs=>q2c (q48 cfg G M0) (q7q cfg G M0)
   (q2o (q48 cfg G M0) (2*cfg.R) (qhc cfg G lam M0 σ θs) (q7q cfg G M0))
lemma qox (l:Mod8bDynCfg) (G:Mod8bGrid) (lam:Fin l.k->ℝ) (M0:ℕ)
  {E0 c_crude:ℝ} (hE0:0<=E0) (hc:0<=c_crude)
  (hl:1<=l.L^l.A0) (hp:1<=l.Y)
  (hd:∀ i:Fin l.k,(1/8:ℝ)<=l.P.V i) (hb:∀ i:Fin l.k,l.P.V i<=3)
  (h5:∀ Q:G.Cell,q0x (jz l.P (ju l)) (qbw l G Q lam (M0:=M0)) (l.L^(-(E0+5))))
  (z:((4:ℝ)^l.k)*((24:ℝ)^l.k)*(8*max (M0:ℝ) 1)^l.k*(17+1496*(l.L^l.A0)^3)<=l.L^c_crude)
  (v:ws (Fin (q0y l))) :
  ‖q6h l G lam M0 v‖<=15*l.L^(-((E0+5)*(2*(l.R:ℝ)))+2*(c_crude+(E0+5))*(q0t v:ℝ)):=by
 let μ:=jz (J:=l.J_aux) (M0:=M0) l.P (ju l);have hw:=q29 (J:=l.J_aux) (M0:=M0) l.P (ju l);have ho:1<=l.L:=by linarith [l.hL]
 have h2:0< l.L:=by linarith [l.hL]
 have h6:|q0d l.h*(6/v4^2)|<=1:=by{
have h0:=q5x l.h;have h1:=q6i l.h
have hu:(6:ℝ)/v4^2<=1:=by
 have h3:=Real.pi_gt_three;rw[gm (by positivity)];nlinarith
rw[vz (by positivity)]
exact ff h1 (by positivity) hu}
 let o:Finset (Fin (2*l.R)):=v.support.image (qg9 l);have h4:o.card<=2*q0t v:=dh.trans (qeh v)
 have h7:∀ θs (j:Fin (2*l.R)),j ∉ o->q0x (q48 l G M0) (qhc l G lam M0 v θs j) (l.L^(-(E0+5))):=by{
intro θs j hj;refine q61 l G M0 _ (vg h2.le _) fun Q=>?_
have heq:q4b l G Q lam M0 v θs j=qbw l G Q lam:=by{
funext s t;unfold q4b qbw
have h9:∀ i:Fin l.k,q7j v θs (q0g l j i)=0:=fun i=>by
    refine q95 v θs fun hmem=>hj ?_;refine vl.mpr ⟨q0g l j i,hmem,?_⟩;unfold qg9 q0g;have hq:¬ (l.k*(l.J_aux+1)+j.1*l.k+i.1)< l.k*(l.J_aux+1):=(by omega);rw[ll hq];apply y7;dsimp only;rw[p6,fw,wy j.1 l.k,pa l.hk,no i.2,dk]
have hn:∀ (Iset:Finset (Fin l.k)) (b:js l M0),q43 l v θs j Iset b=1:=fun Iset b=>by
    unfold q43;exact mq fun i _=>by rw[h9 i];unfold qbt;simp
have h8:(if j.1=0 then q4u l v θs s else 1)=1:=by{
split_ifs with hj0
. unfold q4u;refine mq fun i _=>mq fun h _=>?_
  have hf:q0u l i h ∉ v.support:=fun hmem=>hj <| by
   refine vl.mpr ⟨q0u l i h,hmem,?_⟩;unfold qg9 q0u;have hr:i.1*(l.J_aux+1)+h.1< l.k*(l.J_aux+1):=(by have hi:i.1+1<=l.k:=i.2;have hh:h.1< l.J_aux+1:=h.2;nlinarith);rw[dc hr];exact y7 hj0.symm
  rw[q95 v θs hf];unfold qbt;simp
. rfl}
simp_rw[h8,zf,hn,zf]}
rw[heq];exact h5 Q}
 have he:∀ θs (j:Fin (2*l.R)),j∈o->q0x (q48 l G M0) (qhc l G lam M0 v θs j) (l.L^c_crude):=by{
intro θs j _;refine q61 l G M0 _ (vg h2.le _) fun Q=>?_
have ha:=q5u hw
 (qio l G Q lam (M0:=M0) hl hp hd hb (fun _ Iset _ b=>q43 l v θs j Iset b) (fun _ Iset _ b=>(qnd l v θs j Iset b).le))
 z
refine ⟨ha.1,fun f=>?_⟩
have hv:∀ s,‖q0k μ (q4b l G Q lam M0 v θs j) f s‖=‖q0k μ (fun a b=>∑ Sset,∑ Iset,q23 l M0 (fun x y=>q43 l v θs j Iset y*q05 l G Q lam x y) Sset Iset a b) f s‖:=fun s=>by{
unfold q0k q4b
have hg:(∑ t,(if j.1=0 then q4u l v θs s else 1)*(∑ Sset,∑ Iset,q23 l M0 (fun x y=>q43 l v θs j Iset y*q05 l G Q lam x y) Sset Iset s t)*f t*(μ t:ℂ))=(if j.1=0 then q4u l v θs s else 1)*∑ t,(∑ Sset,∑ Iset,q23 l M0 (fun x y=>q43 l v θs j Iset y*q05 l G Q lam x y) Sset Iset s t)*f t*(μ t:ℂ):=by
    rw[qd];exact q6 rfl fun t _=>by ring
rw[hg,vn]
have ht:‖if j.1=0 then q4u l v θs s else 1‖=1:=by
    split_ifs;exact qnc l v θs s;exact xo
rw[ht,zf]}
have hf:q1k μ (q0k μ (q4b l G Q lam M0 v θs j) f)=q1k μ (q0k μ (fun a b=>∑ Sset,∑ Iset,q23 l M0 (fun x y=>q43 l v θs j Iset y*q05 l G Q lam x y) Sset Iset a b) f):=
 q6 rfl fun s _=>by rw[hv s]
rw[hf];exact ha.2 f}
 have hm:=qkm (qj7 l G M0) v ho (by linarith) hc
  (q7q l G M0) (qhc l G lam M0 v) o h4 h7 he
 unfold q6h;rw[vn,ve,vb]
 calc |q0d l.h*(6/v4^2)| * ‖_‖
   <= 1*(q1k (q48 l G M0) (q7q l G M0)*l.L^(-((E0+5)*(2*(l.R:ℝ)))+2*(c_crude+(E0+5))*(q0t v:ℝ))):=ql h6 hm (v7 _) wm
  _ <=15*l.L^(-((E0+5)*(2*(l.R:ℝ)))+2*(c_crude+(E0+5))*(q0t v:ℝ)):=by{
rw[zf];exact q7 (qlu l G M0) (vg h2.le _)}
private def q38 (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin cfg.k->ℝ) (M0:ℕ) (σ:ws (Fin (q0y cfg)))
  (θs:Fin (q0t σ)->ℝ) (j:Fin (2*cfg.R))
  (s t:js cfg M0):ℂ:=
 ∑ Sset:Finset (Fin cfg.k),∑ Iset:Finset (Fin cfg.k),q23 cfg M0
   (fun a b=>q43 cfg σ θs j Iset b*q05 cfg G Q lam a b) Sset Iset s t
private def q16 (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin cfg.k->ℝ) (M0:ℕ) (σ:ws (Fin (q0y cfg)))
  (θs:Fin (q0t σ)->ℝ):(m:ℕ)->m<=2*cfg.R->js cfg M0->ℂ
 | 0,_,s=>q1m cfg.P (ju cfg) (q13 cfg) s
 | m+1,hm,s=>
   q0k (jz cfg.P (ju cfg))
    (q38 cfg G Q lam M0 σ θs ⟨2*cfg.R-(m+1),by omega⟩)
    (q16 cfg G Q lam M0 σ θs m (by omega)) s
private lemma qa0 (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin l.k->ℝ) (M0:ℕ) (v:ws (Fin (q0y l)))
  (o:Fin (q0t v)->ℝ) :
  ∀ (m:ℕ) (hm:m<=2*l.R) (s:js l M0),q2o (jz l.P (ju l)) m
              (fun i:Fin m=>q38 l G Q lam M0 v o ⟨2*l.R-m+i.1,by omega⟩)
              (q1m l.P (ju l) (q13 l)) s=
              q16 l G Q lam M0 v o m hm s
 | 0,_,_=>rfl
 | m+1,hm,s=>by{
simp only[q2o,q16];refine qt (q0k (jz (J:=l.J_aux) (M0:=M0) l.P (ju l)) _ · s) (funext fun t=>?_)
have hsucc:(fun i:Fin m=>q38 l G Q lam M0 v o
  ⟨2*l.R-(m+1)+i.succ.1,by omega⟩)=
  (fun i:Fin m=>q38 l G Q lam M0 v o
   ⟨2*l.R-m+i.1,by omega⟩):=by
 funext i;congr 1;apply y7;dsimp only[mf];omega
rw[hsucc];exact qa0 l G Q lam M0 v o m (by omega) t}
private lemma q66 (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin l.k->ℝ) (M0:ℕ) (v:ws (Fin (q0y l)))
  (o:Fin (q0t v)->ℝ) (s:js l M0) :
  q2o (jz l.P (ju l)) (2*l.R)
   (q4b l G Q lam M0 v o)
   (q1m l.P (ju l) (q13 l)) s=
   q4u l v o s*q16 l G Q lam M0 v o (2*l.R) zo s:=by
 have h0:0<2*l.R:=by unfold Mod8bDynCfg.R;have:=ru l.R_pow;omega
 obtain ⟨m,hm⟩:=o7 h0.ne';have h5:=qa0 l G Q lam M0 v o (2*l.R) zo s
 have h3:(fun i:Fin (2*l.R)=>q38 l G Q lam M0 v o ⟨2*l.R-2*l.R+i.1,by omega⟩)=
   q38 l G Q lam M0 v o:=
  funext fun i=>qt (q38 l G Q lam M0 v o) (y7 (by simp))
 rw[h3] at h5;rw[<-h5]
 have h4:∀ (n:ℕ) (e:Fin (n+1) ≃ Fin (2*l.R)),(e 0).1=0->(∀ i:Fin n,(e i.succ).1≠0)->q2o (jz l.P (ju l)) (n+1)
    (fun i=>q4b l G Q lam M0 v o (e i))
    (q1m l.P (ju l) (q13 l)) s=
   q4u l v o s*q2o (jz l.P (ju l)) (n+1)
     (fun i=>q38 l G Q lam M0 v o (e i))
     (q1m l.P (ju l) (q13 l)) s:=by
  intro n e h6 h7;simp only[q2o]
  have h2:(fun i:Fin n=>q4b l G Q lam M0 v o (e i.succ))=(fun i:Fin n=>q38 l G Q lam M0 v o (e i.succ)):=by
   funext i a b;unfold q4b q38;rw[qu (h7 i),zf]
  rw[h2];unfold q0k;rw[qd];refine q6 rfl fun t _=>?_;unfold q4b q38;rw[v8 h6];ring
 let e:Fin (m+1) ≃ Fin (2*l.R):=finCongr hm.symm;have h1:=h4 m e rfl (fun i=>by dsimp[e];exact xb i.1)
 have z:∀ {n1 n2:ℕ} (h:n1=n2)
   (K:Fin n2->js l M0->js l M0->ℂ),
   q2o (jz (J:=l.J_aux) (M0:=M0) l.P (ju l)) n2 K
    (q1m l.P (ju l) (q13 l)) s=
   q2o (jz (J:=l.J_aux) (M0:=M0) l.P (ju l)) n1
    (fun i=>K (finCongr h i))
    (q1m l.P (ju l) (q13 l)) s:=by
  rintro n _ rfl K;rfl
 rw[z hm.symm (q4b l G Q lam M0 v o),z hm.symm (q38 l G Q lam M0 v o),h1]
private lemma qbj {n:ℕ} (i:ws (Fin n)) (x:Fin n) (m:ℤ) :Continuous (fun θs:Fin (q0t i)->ℝ=>qbt (q7j i θs x) m):=by
 unfold qbt
 exact bu.comp
  (continuous_const.mul (g7.comp (qmy i x)))
private lemma q0b {o α:Type*} [TopologicalSpace α] (s:Finset o)
  (g:o->α->ℂ) (l:∀ i∈s,Continuous (g i)) :
  Continuous (fun a:α=>∑ i∈s,g i a):=by
 induction s using z5 with
 | empty=>simpa using (continuous_const:Continuous fun _ : α=>(0:ℂ))
 | insert a s ha ih=>
   have heq:(fun x:α=>∑ i∈insert a s,g i x)=fun x=>g a x+∑ i∈s,g i x:=
    funext fun x=>yv ha
   rw[heq];exact (l a (vo a s)).add (ih fun i hi=>l i (qv hi))
private lemma qal {o α:Type*} [TopologicalSpace α] (s:Finset o)
  (g:o->α->ℂ) (l:∀ i∈s,Continuous (g i)) :
  Continuous (fun a:α=>∏ i∈s,g i a):=by
 induction s using z5 with
 | empty=>simpa using (continuous_const:Continuous fun _ : α=>(1:ℂ))
 | insert a s ha ih=>
   have heq:(fun x:α=>∏ i∈insert a s,g i x)=fun x=>g a x*∏ i∈s,g i x:=
    funext fun x=>zm ha
   rw[heq];exact (l a (vo a s)).mul (ih fun i hi=>l i (qv hi))
private lemma qip (cfg:Mod8bDynCfg) {M0:ℕ}
  (σ:ws (Fin (q0y cfg))) (j:Fin (2*cfg.R)) (Iset:Finset (Fin cfg.k))
  (v:js cfg M0) :
  Continuous (fun θs=>q43 cfg σ θs j Iset v):=
 qal qa _ fun _i _=>qbj σ _ _
private lemma q49 (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin cfg.k->ℝ) (M0:ℕ) (σ:ws (Fin (q0y cfg))) :
  ∀ (m:ℕ) (hm:m<=2*cfg.R) (s:js cfg M0),Continuous (fun θs=>q16 cfg G Q lam M0 σ θs m hm s)
 | 0,_,_=>continuous_const
 | m+1,hm,s=>by{
simp only[q16,q0k,q38,q23,qhb];refine q0b qa _ fun t _=>?_;refine Continuous.mul (Continuous.mul ?_ (q49 cfg G Q lam M0 σ m (by omega) t)) continuous_const
refine q0b qa _ fun Sset _=>q0b qa _ fun Iset _=>q0b qa _ fun u _=>Continuous.mul continuous_const <|
 q0b qa _ fun v _=>
 Continuous.mul (Continuous.mul ?_ continuous_const) continuous_const
unfold q1s;split_ifs
. exact Continuous.mul (Continuous.mul (qip cfg σ _ Iset v) continuous_const) continuous_const
. exact continuous_const}
private def q03 (cfg:Mod8bDynCfg) (m:ℕ):ℕ:=cfg.k*(cfg.J_aux+1)+(2*cfg.R-m)*cfg.k
private def q1p (cfg:Mod8bDynCfg) (σ:ws (Fin (q0y cfg)))
  (m:ℕ) (p:Fin (q0y cfg)->ℕ) (θs:Fin (q0t σ)->ℝ):ℂ:=
 ∏ x∈qa.filter (fun x:Fin (q0y cfg)=>x.1< q03 cfg m),qbt (q7j σ θs x) (p x:ℤ)
private lemma q5r (cfg:Mod8bDynCfg) (σ:ws (Fin (q0y cfg)))
  (m:ℕ) (p:Fin (q0y cfg)->ℕ):Continuous (q1p cfg σ m p):=
 qal _ _ fun x _=>qbj σ x _
private def q0c (cfg:Mod8bDynCfg) {M0:ℕ} (p:Fin (q0y cfg)->ℕ)
  (j:Fin (2*cfg.R)) (Iset:Finset (Fin cfg.k)) (v:js cfg M0)
  (x:Fin (q0y cfg)):ℕ:=
 if cfg.k*(cfg.J_aux+1)+j.1*cfg.k<=x.1/\x.1< cfg.k*(cfg.J_aux+1)+(j.1+1)*cfg.k then
  let i:Fin cfg.k:=q0r cfg x
  if i∈Iset then q5d cfg+x.1 else (v.active i (v5 cfg.J_aux)).1
 else p x
private lemma q8q (l:Mod8bDynCfg) {M0:ℕ}
   (σ:ws (Fin (q0y l))) {m:ℕ} (hm:m+1<=2*l.R)
   (p:Fin (q0y l)->ℕ) (Iset:Finset (Fin l.k)) (v:js l M0)
   (h4:Fin (q0t σ)->ℝ) :
   let j:Fin (2*l.R):=⟨2*l.R-(m+1),by omega⟩
   q1p l σ (m+1) p h4*q43 l σ h4 j Iset v=q1p l σ m (q0c l p j Iset v) h4:=by
 intro j;unfold q1p q43
 have h5:q03 l m=q03 l (m+1)+l.k:=by
   unfold q03;have o:2*l.R-m=(2*l.R-(m+1))+1:=(by omega);rw[o,lk,zf,p6]
 set A:=qa.filter (fun x:Fin (q0y l)=>x.1< q03 l (m+1));set B:=qa.filter (fun x:Fin (q0y l)=>q03 l (m+1)<=x.1/\x.1< q03 l m);have h0:Disjoint A B:=jc.mpr fun x _ h1 h2=>by omega
 have z:A∪B=qa.filter (fun x:Fin (q0y l)=>x.1< q03 l m):=by ext x;simp only[A,B,bp,q4,qe,bg];omega
 rw[<-z,uo h0];refine congrArg₂ (·*·) ?_ ?_
 . refine vx rfl fun x hx=>?_;have hb:x.1< q03 l (m+1):=(q4.mp hx).2;have hd:¬ (l.k*(l.J_aux+1)+j.1*l.k<=x.1/\x.1< l.k*(l.J_aux+1)+(j.1+1)*l.k):=(by unfold q03 at hb;dsimp only[j];omega);unfold q0c;rw[qu hd]
 {
refine p7 (fun (i:Fin l.k) _=>q0g l j i) ?_ ?_ ?_ ?_
. intro i _;refine q4.mpr ⟨qe _,?_⟩;dsimp only[q0g,q03,j];have hi:i.1< l.k:=i.2
  have o:(2*l.R-m)*l.k=(2*l.R-(m+1))*l.k+l.k:=by
   have : 2*l.R-m=(2*l.R-(m+1))+1:=(by omega);rw[this,lk,zf]
  rw[o];omega
. intro i1 _ i2 _ heq;have h1:(q0g l j i1).1=(q0g l j i2).1:=qt Fin.val heq;dsimp only[q0g] at h1;exact y7 (by omega)
. intro x hx;have h3:=(q4.mp hx).2
  let i:Fin l.k:=⟨x.1-(l.k*(l.J_aux+1)+j.1*l.k),by
   rw[h5] at h3;unfold q03 at h3;dsimp only[j];omega⟩
  refine ⟨i,qe i,y7 ?_⟩;dsimp only[q0g,i,j];unfold q03 at h3;omega
. intro i _
  have ha:l.k*(l.J_aux+1)+j.1*l.k<=(q0g l j i).1/\(q0g l j i).1< l.k*(l.J_aux+1)+(j.1+1)*l.k:=by dsimp only[q0g];have hi:i.1< l.k:=i.2;rw[lk,zf];omega
  have h6:q0r l (q0g l j i)=i:=by
   unfold q0r q0g;have h9:¬ (l.k*(l.J_aux+1)+j.1*l.k+i.1)< l.k*(l.J_aux+1):=(by omega);rw[ll h9];apply y7;dsimp only;rw[p6,fw,wy j.1 l.k,ln,cn i.2]
  have h7:q0c l p j Iset v (q0g l j i)=if i∈Iset then q5d l+(q0g l j i).1 else (v.active i (v5 l.J_aux)).1:=(by unfold q0c;rw[v8 ha,h6]);rw[h7];split_ifs <;> rfl}
private lemma qak (i:Mod8bDynCfg) (M0:ℕ)
  (o:js i M0->ℂ) (l:js i M0->js i M0->ℂ)
  (Sset Iset:Finset (Fin i.k)) (u v:js i M0) :
  q1s i.P (ju i) (fun a b=>o b*l a b) Sset Iset u v=o v*q1s i.P (ju i) l Sset Iset u v:=by
 unfold q1s;split_ifs <;> ring
private lemma qny {S ι:Type*} [Fintype S] [Fintype ι]
  (U:S->S->ℂ) (K:ι->ι->S->S->ℂ) (o:ι->S->ℂ) (μ:S->ℝ) (l:S->ℂ) (s:S) :
  (∑ t:S,(∑ Sset:ι,∑ Iset:ι,∑ u:S,U s u*(μ u:ℂ)*∑ v:S,o Iset v*K Sset Iset u v*(μ v:ℂ)*U v t)*l t*(μ t:ℂ))=∑ u:S,U s u*(μ u:ℂ)*∑ Sset:ι,∑ Iset:ι,∑ v:S,K Sset Iset u v*(μ v:ℂ)*∑ t:S,U v t*(μ t:ℂ)*(o Iset v*l t):=by
 have i:∀ t:S,(∑ Sset:ι,∑ Iset:ι,∑ u:S,U s u*(μ u:ℂ)*∑ v:S,o Iset v*K Sset Iset u v*(μ v:ℂ)*U v t)*l t*(μ t:ℂ)=∑ u:S,U s u*(μ u:ℂ)*∑ Sset:ι,∑ Iset:ι,∑ v:S,K Sset Iset u v*(μ v:ℂ)*(U v t*(μ t:ℂ)*(o Iset v*l t)):=fun t=>by{
rw[vj,vj];trans ∑ Sset:ι,∑ u:S,U s u*(μ u:ℂ)*∑ Iset:ι,∑ v:S,K Sset Iset u v*(μ v:ℂ)*(U v t*(μ t:ℂ)*(o Iset v*l t))
. refine q6 rfl fun Sset _=>?_;rw[vj,vj];trans ∑ Iset:ι,∑ u:S,U s u*(μ u:ℂ)*∑ v:S,K Sset Iset u v*(μ v:ℂ)*(U v t*(μ t:ℂ)*(o Iset v*l t))
  . refine q6 rfl fun Iset _=>?_;rw[vj,vj];refine q6 rfl fun u _=>?_;rw[w8,w8];refine qt (U s u*(μ u:ℂ)*·) ?_;rw[vj];exact q6 rfl fun v _=>by ring
  . rw[qo];exact q6 rfl fun u _=>by rw[<-qd]
. rw[qo];exact q6 rfl fun u _=>by rw[<-qd]}
 trans ∑ t:S,∑ u:S,U s u*(μ u:ℂ)*∑ Sset:ι,∑ Iset:ι,∑ v:S,K Sset Iset u v*(μ v:ℂ)*(U v t*(μ t:ℂ)*(o Iset v*l t))
 . exact q6 rfl fun t _=>i t
 . rw[qo];refine q6 rfl fun u _=>?_;rw[<-qd];refine qt (U s u*(μ u:ℂ)*·) ?_;rw[qo];refine q6 rfl fun Sset _=>?_;rw[qo];refine q6 rfl fun Iset _=>?_;rw[qo];refine q6 rfl fun v _=>?_;rw[<-qd]
private lemma q8h (i:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin i.k->ℝ) (M0:ℕ) (o:ws (Fin (q0y i)))
  {m:ℕ} (hm:m+1<=2*i.R) (s:js i M0) (l:Fin (q0t o)->ℝ) :
  let μ:=jz (J:=i.J_aux) (M0:=M0) i.P (ju i);let j:Fin (2*i.R):=⟨2*i.R-(m+1),by omega⟩
  q16 i G Q lam M0 o l (m+1) hm s=∑ u:js i M0,q1h i M0 s u*(μ u:ℂ)*∑ Sset:Finset (Fin i.k),∑ Iset:Finset (Fin i.k),∑ v:js i M0,q1s i.P (ju i) (q05 i G Q lam) Sset Iset u v*(μ v:ℂ)*∑ t:js i M0,q1h i M0 v t*(μ t:ℂ)*
    (q43 i o l j Iset v*q16 i G Q lam M0 o l m (by omega) t):=by
 intro μ j;let fT:js i M0->ℂ:=fun t=>q16 i G Q lam M0 o l m (by omega) t
 let U:js i M0->js i M0->ℂ:=q1h i M0;let K:Finset (Fin i.k)->Finset (Fin i.k)->js i M0->js i M0->ℂ:=q1s i.P (ju i) (q05 i G Q lam);let ph:Finset (Fin i.k)->js i M0->ℂ:=fun Iset v=>q43 i o l j Iset v
 have z:∀ t:js i M0,q38 i G Q lam M0 o l j s t=∑ Sset:Finset (Fin i.k),∑ Iset:Finset (Fin i.k),∑ u:js i M0,U s u*(μ u:ℂ)*∑ v:js i M0,ph Iset v*K Sset Iset u v*(μ v:ℂ)*U v t:=fun t=>by{
unfold q38 q23 qhb
refine q6 rfl fun Sset _=>q6 rfl fun Iset _=>q6 rfl fun u _=>qt (U s u*(μ u:ℂ)*·) <|
 q6 rfl fun v _=>?_
rw[qak]}
 rw[q16,q0k];refine (q6 rfl fun t _=>by rw[z t]).trans ?_
 exact qny U K ph μ fT s
private def q79 (cfg:Mod8bDynCfg) (m:ℕ) (p:Fin (q0y cfg)->ℕ):Prop:=(∀ x:Fin (q0y cfg),x.1< q03 cfg m->(p x< q5d cfg/\p x∈cfg.P.pool (q0r cfg x))\/p x=q5d cfg+x.1)/\(∀ (i:Fin cfg.k) (h1 h2:Fin (cfg.J_aux+1)),h1≠h2->p (q0u cfg i h1)≠p (q0u cfg i h2))
private lemma qa9 (l:Mod8bDynCfg) {M0:ℕ} {m:ℕ} (hm:m+1<=2*l.R)
   {p:Fin (q0y l)->ℕ} (z:q79 l (m+1) p)
   (Iset:Finset (Fin l.k)) (v:js l M0) :
   q79 l m (q0c l p ⟨2*l.R-(m+1),by omega⟩ Iset v):=by
 let j:Fin (2*l.R):=⟨2*l.R-(m+1),by omega⟩
 refine ⟨fun x hx=>?_,fun i h1 h2 hne=>?_⟩
 {
unfold q0c
by_cases o:l.k*(l.J_aux+1)+j.1*l.k<=x.1/\x.1< l.k*(l.J_aux+1)+(j.1+1)*l.k
. rw[v8 o];dsimp only;split_ifs
  . exact Or.inr rfl
  . exact Or.inl ⟨q6a l _ _,(v.active _ _).2⟩
. rw[qu o]
  have h4:x.1< q03 l (m+1):=by
   unfold q03 at hx ⊢;dsimp only[j] at o;have h3:2*l.R-m=(2*l.R-(m+1))+1:=(by omega);rw[h3,lk,zf] at hx;rw[lk,zf] at o;omega
  exact z.1 x h4}
 {
have h0:∀ h:Fin (l.J_aux+1),¬ (l.k*(l.J_aux+1)+j.1*l.k<=(q0u l i h).1/\(q0u l i h).1< l.k*(l.J_aux+1)+(j.1+1)*l.k):=fun h ⟨h1,_⟩=>by
  dsimp only[q0u] at h1;have hi:i.1+1<=l.k:=i.2;have hh:h.1< l.J_aux+1:=h.2;nlinarith
unfold q0c;rw[qu (h0 h1),qu (h0 h2)];exact z.2 i h1 h2 hne}
private def qe3 (cfg:Mod8bDynCfg) (σ:ws (Fin (q0y cfg))):Prop:=∀ ab∈q0o σ,cfg.k*(cfg.J_aux+1)<=ab.1.1/\q0r cfg ab.2=q0r cfg ab.1
private lemma qga (i:Mod8bDynCfg) {p:Fin (q0y i)->ℕ}
   (h0:q79 i 0 p) {a b:Fin (q0y i)} (h1:b< a)
   (h3:a.1< i.k*(i.J_aux+1)\/q0r i b≠q0r i a) :
   p a≠p b:=by
 have v:q03 i 0=q0y i:=by unfold q03 q0y;simp
 have ha:=h0.1 a (by rw[v];exact a.2)
 have hb:=h0.1 b (by rw[v];exact b.2)
 intro heq
 rcases ha with ⟨ha1,ha2⟩ | haS
 {
rcases hb with ⟨hb1,hb2⟩ | hbS
. by_cases z:q0r i b=q0r i a
  {
have h2:a.1< i.k*(i.J_aux+1):=h3.resolve_right (not_not.mpr z)
have h4:b.1< i.k*(i.J_aux+1):=os h1 h2;have l:a=q0u i (q0r i a) ⟨a.1 % (i.J_aux+1),Nat.mod_lt _ (yn _)⟩:=(by apply y7;unfold q0u q0r;rw[dc h2];dsimp only;rw[wy,dp]);have o:b=q0u i (q0r i a) ⟨b.1 % (i.J_aux+1),Nat.mod_lt _ (yn _)⟩:=(by rw[<-z];apply y7;unfold q0u q0r;rw[dc h4];dsimp only;rw[wy,dp])
have h6:(⟨a.1 % (i.J_aux+1),Nat.mod_lt _ (yn _)⟩:Fin (i.J_aux+1))≠⟨b.1 % (i.J_aux+1),Nat.mod_lt _ (yn _)⟩:=by
 intro h5;have : a=b:=by rw[l,o,h5]
 exact ne_of_gt h1 this
rw[l,o] at heq;exact h0.2 _ _ _ h6 heq}
  . exact wr.mp (i.P.disjoint_pools _ _ z) hb2 (heq ▸ ha2)
. omega}
 {
rcases hb with ⟨hb1,_⟩ | hbS
. omega
. have : a.1=b.1:=(by omega);exact ne_of_gt h1 (y7 this)}
private lemma q82 (i:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin i.k->ℝ) (M0:ℕ) (o:ws (Fin (q0y i)))
  (h4:¬ qe3 i o) :
  ∀ (m:ℕ) (hm:m<=2*i.R) (p:Fin (q0y i)->ℕ),q79 i m p->∀ s:js i M0,q0j (q0t o) (fun θs=>q1p i o m p θs*q16 i G Q lam M0 o θs m hm s)=0
 | 0,_,p,hinv,s=>by{
simp only[q16];have hcut0:q03 i 0=q0y i:=(by unfold q03 q0y;simp)
have h6:∀ θs,q1p i o 0 p θs=∏ x:Fin (q0y i),qbt (q7j o θs x) (p x:ℤ):=fun θs=>by
 unfold q1p;rw[hcut0];exact vx (Finset.filter_true_of_mem fun x _=>x.2) fun _ _=>rfl
simp_rw[h6,wy _ (q1m i.P (ju i) (q13 i) s)];rw[q1y,qae,if_congr (q8i o p) rfl rfl]
have h5:¬ ∀ ab∈q0o o,p ab.1=p ab.2:=by{
intro h2;apply h4;intro ab h0;by_contra hbad
have z:ab.1.1< i.k*(i.J_aux+1)\/q0r i ab.2≠q0r i ab.1:=by
 by_cases h1:i.k*(i.J_aux+1)<=ab.1.1
 . exact Or.inr fun heq=>hbad ⟨h1,heq⟩
 . exact Or.inl (Nat.lt_of_not_le h1)
exact qga i hinv ((q5s o).1 ab h0).1 z (h2 ab h0)}
rw[qu h5,zk]}
 | m+1,hm,p,hinv,s=>by{
let μ:=jz (J:=i.J_aux) (M0:=M0) i.P (ju i);let j:Fin (2*i.R):=⟨2*i.R-(m+1),by omega⟩
have h3:(fun θs=>q1p i o (m+1) p θs*q16 i G Q lam M0 o θs (m+1) hm s)=fun θs=>∑ u:js i M0,∑ Sset:Finset (Fin i.k),∑ Iset:Finset (Fin i.k),∑ v:js i M0,∑ t:js i M0,(q1h i M0 s u*(μ u:ℂ)*q1s i.P (ju i) (q05 i G Q lam) Sset Iset u v*(μ v:ℂ)*q1h i M0 v t*(μ t:ℂ))*(q1p i o m (q0c i p j Iset v) θs*
    q16 i G Q lam M0 o θs m (by omega) t):=by
 funext θs
 rw[q8h i G Q lam M0 o hm s θs];simp_rw[qd];refine q6 rfl fun u _=>q6 rfl fun Sset _=>q6 rfl fun Iset _=>q6 rfl fun v _=>q6 rfl fun t _=>?_;rw[<-q8q i o hm p Iset v θs];ring
rw[h3]
have l:∀ u Sset Iset v t,Continuous (fun θs=>(q1h i M0 s u*(μ u:ℂ)*q1s i.P (ju i) (q05 i G Q lam) Sset Iset u v*(μ v:ℂ)*q1h i M0 v t*(μ t:ℂ))*(q1p i o m (q0c i p j Iset v) θs*
   q16 i G Q lam M0 o θs m (by omega) t)):=fun _ _ _ _ _=>
 continuous_const.mul ((q5r i o m _).mul
  (q49 i G Q lam M0 o m (by omega) _))
rw[q0w _ _ _ (fun u _=>q0b _ _ fun Sset _=>q0b _ _ fun Iset _=>q0b _ _ fun v _=>q0b _ _ fun t _=>l u Sset Iset v t)];refine qx fun u _=>?_;rw[q0w _ _ _ (fun Sset _=>q0b _ _ fun Iset _=>q0b _ _ fun v _=>q0b _ _ fun t _=>l u Sset Iset v t)];refine qx fun Sset _=>?_;rw[q0w _ _ _ (fun Iset _=>q0b _ _ fun v _=>q0b _ _ fun t _=>l u Sset Iset v t)];refine qx fun Iset _=>?_;rw[q0w _ _ _ (fun v _=>q0b _ _ fun t _=>l u Sset Iset v t)];refine qx fun v _=>?_;rw[q0w _ _ _ (fun t _=>l u Sset Iset v t)];refine qx fun t _=>?_
rw[q1y,
 q82 i G Q lam M0 o h4 m (by omega)
  (q0c i p j Iset v) (qa9 i hm hinv Iset v) t,zk]}
private lemma qiu (l:Mod8bDynCfg)
   (σ:ws (Fin (q0y l))) {m:ℕ} (hm:m+1<=2*l.R) :
   let j:Fin (2*l.R):=⟨2*l.R-(m+1),by omega⟩
   let s_j:=(qa.filter fun i:Fin l.k=>∃ b:Fin (q0y l),(q0g l j i,b)∈q0o σ).card
   ((q0o σ).filter (fun ab=>decide (q03 l (m+1)<=ab.1.1))).length=s_j+((q0o σ).filter (fun ab=>decide (q03 l m<=ab.1.1))).length:=by
 intro j s_j
 have ji:q03 l m=q03 l (m+1)+l.k:=by
   unfold q03;have v:2*l.R-m=(2*l.R-(m+1))+1:=(by omega);rw[v,lk,zf,p6]
 have ja:=(q5s σ).2;have z:((q0o σ).map Prod.fst).Nodup:=ja.imp (fun {a b} h=>ne_of_gt h);have j2:(q0o σ).Nodup:=z.of_map Prod.fst
 have h0:∀ (L:List (Fin (q0y l) × Fin (q0y l))),(L.filter (fun ab=>decide (q03 l (m+1)<=ab.1.1))).length=(L.filter (fun ab=>decide (q03 l (m+1)<=ab.1.1/\ab.1.1< q03 l m))).length+(L.filter (fun ab=>decide (q03 l m<=ab.1.1))).length:=fun L=>by{
induction L with
| nil=>rfl
| cons ab tl ih=>
   simp only[List.filter_cons]
   by_cases h1:q03 l (m+1)<=ab.1.1
   {
by_cases h2:ab.1.1< q03 l m
. have h3:¬ q03 l m<=ab.1.1:=(by omega);simp only[decide_eq_true_eq,h1,h2,h3,and_self,↓reduceIte,List.length_cons];omega
. have h3:q03 l m<=ab.1.1:=(by omega);simp only[decide_eq_true_eq,h1,h2,h3,and_false,↓reduceIte,List.length_cons];omega}
   . have h2:¬ (q03 l (m+1)<=ab.1.1/\ab.1.1< q03 l m):=fun h=>h1 h.1;have h3:¬ q03 l m<=ab.1.1:=(by omega);simp only[decide_eq_true_eq,h1,h3,↓reduceIte];exact ih}
 rw[h0];congr 1
 set Lmid:=(q0o σ).filter
   (fun ab=>decide (q03 l (m+1)<=ab.1.1/\ab.1.1< q03 l m))
 have h5:Lmid.Nodup:=j2.filter _;rw[<-oi h5];refine cz (fun ab _=>q0r l ab.1) ?_ ?_ ?_
 {
intro ab hw
have hf:=ed.mp (tj.mp hw);have o:q03 l (m+1)<=ab.1.1/\ab.1.1< q03 l m:=(by simpa using hf.2)
have he:q0g l j (q0r l ab.1)=ab.1:=by{
unfold q0g q0r q03 at*
have h9:¬ ab.1.1< l.k*(l.J_aux+1):=(by omega);rw[ll h9];apply y7;dsimp only[j];have v:2*l.R-m=(2*l.R-(m+1))+1:=(by omega);rw[v,lk,zf] at o
have hr:(ab.1.1-l.k*(l.J_aux+1)) % l.k=ab.1.1-(l.k*(l.J_aux+1)+(2*l.R-(m+1))*l.k):=by
 have ha:ab.1.1-l.k*(l.J_aux+1)=(ab.1.1-(l.k*(l.J_aux+1)+(2*l.R-(m+1))*l.k))+(2*l.R-(m+1))*l.k:=by omega
 have h4:ab.1.1-(l.k*(l.J_aux+1)+(2*l.R-(m+1))*l.k)< l.k:=
   ov o.1 (by linarith [o.2])
 rw[ha,rl,cn h4]
rw[hr];omega}
exact q4.mpr ⟨qe _,⟨ab.2,he.symm ▸ hf.1⟩⟩}
 {
intro h6 hl h7 hn heq
have hp:=ed.mp (tj.mp hl);have hq:=ed.mp (tj.mp hn);have hz:q03 l (m+1)<=h6.1.1/\h6.1.1< q03 l m:=(by simpa using hp.2);have j0:q03 l (m+1)<=h7.1.1/\h7.1.1< q03 l m:=(by simpa using hq.2)
have h8:h6.1=h7.1:=by{
have he:∀ x:Fin (q0y l),q03 l (m+1)<=x.1/\x.1< q03 l m->q0g l j (q0r l x)=x:=fun x hx=>by{
unfold q0g q0r q03 at*
have h9:¬ x.1< l.k*(l.J_aux+1):=(by omega);rw[ll h9];apply y7;dsimp only[j];have v:2*l.R-m=(2*l.R-(m+1))+1:=(by omega);rw[v,lk,zf] at hx;have ha:x.1-l.k*(l.J_aux+1)=(x.1-(l.k*(l.J_aux+1)+(2*l.R-(m+1))*l.k))+(2*l.R-(m+1))*l.k:=(by omega)
have h4:x.1-(l.k*(l.J_aux+1)+(2*l.R-(m+1))*l.k)< l.k:=
  ov hx.1 (by linarith [hx.2])
rw[ha,rl,cn h4];exact Nat.add_sub_of_le hx.1}
rw[<-he h6.1 hz,<-he h7.1 j0,heq]}
have hg:∀ x y:Fin (q0y l) × Fin (q0y l),x∈q0o σ->y∈q0o σ->x.1=y.1->x=y:=by{
intro x y hx hy jb;obtain ⟨ix,rfl⟩:=o2.mp hx;obtain ⟨iy,rfl⟩:=o2.mp hy
have hi:ix=iy:=by
 by_contra hne;have ht:=List.nodup_iff_injective_get.mp z
 have ho:((q0o σ).map Prod.fst).get ⟨ix.1,by simp⟩=
    ((q0o σ).map Prod.fst).get ⟨iy.1,by simp⟩:=by simpa using jb
 have:=qt Fin.val (ht ho);exact hne (y7 this)
subst hi;rfl}
exact hg h6 h7 hp.1 hq.1 h8}
 {
intro i hi;obtain ⟨b,hb⟩:=(q4.mp hi).2;refine ⟨(q0g l j i,b),tj.mpr (ed.mpr ⟨hb,?_⟩),?_⟩
. simp only[decide_eq_true_eq];dsimp only[q0g,q03,j];have k1:i.1< l.k:=i.2
  have v:(2*l.R-m)*l.k=(2*l.R-(m+1))*l.k+l.k:=by
   have : 2*l.R-m=(2*l.R-(m+1))+1:=(by omega);rw[this,lk,zf]
  rw[v];omega
. unfold q0r q0g;have h9:¬ (l.k*(l.J_aux+1)+j.1*l.k+i.1)< l.k*(l.J_aux+1):=(by omega);rw[ll h9];apply y7;dsimp only;rw[p6,fw,wy j.1 l.k,ln,cn i.2]}
private lemma q8y (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
   (lam:Fin l.k->ℝ) (M0:ℕ) (z:ws (Fin (q0y l)))
   (he:qe3 l z) {Δ B_step:ℝ}
   (k1:1<=l.L^l.A0) (vc:1<=l.Y) (hΔ_nn:0<=Δ)
   (hΔ_ge:∀ (i:Fin l.k) (p:q01 l.P i),q00 l.P i p.1<=Δ)
   (hr:∀ i:Fin l.k,(1/8:ℝ)<=l.P.V i)
   (hg:((4:ℝ)^l.k)*(8*max (M0:ℝ) 1)^l.k*(17+1496*(l.L^l.A0)^3)<=B_step) :
   ∀ (m:ℕ) (hm:m<=2*l.R) (p:Fin (q0y l)->ℕ),q79 l m p->∀ s:js l M0,‖q0j (q0t z) (fun θs=>q1p l z m p θs*q16 l G Q lam M0 z θs m hm s)‖<=if ∀ ab∈q0o z,ab.1.1< q03 l m->p ab.1=p ab.2 then B_step^m*Δ^((q0o z).filter (fun ab=>decide (q03 l m<=ab.1.1))).length
     else 0
 | 0,_,p,_,s=>by{
simp only[q16];have hcut0:q03 l 0=q0y l:=(by unfold q03 q0y;simp)
have vw:∀ θs,q1p l z 0 p θs=∏ x:Fin (q0y l),qbt (q7j z θs x) (p x:ℤ):=fun θs=>by
  unfold q1p;rw[hcut0];exact vx (Finset.filter_true_of_mem fun x _=>x.2) fun _ _=>rfl
simp_rw[vw,wy _ (q1m l.P (ju l) (q13 l) s)];rw[q1y,qae,if_congr (q8i z p) rfl rfl]
have jb:((q0o z).filter (fun ab=>decide (q03 l 0<=ab.1.1))).length=0:=by
  rw[List.length_eq_zero_iff,List.filter_eq_nil_iff];intro ab _;rw[hcut0];simp[n9.mpr ab.1.2]
have k2:(∀ ab∈q0o z,p ab.1=p ab.2)<->(∀ ab∈q0o z,ab.1.1< q03 l 0->p ab.1=p ab.2):=
  ⟨fun h ab hab _=>h ab hab,fun h ab hab=>h ab hab (by rw[hcut0];exact ab.1.2)⟩
rw[jb,pow_zero,pow_zero,wh]
by_cases jt:∀ ab∈q0o z,ab.1.1< q03 l 0->p ab.1=p ab.2
. rw[v8 (k2.mpr jt),v8 jt,wh];unfold q1m;split_ifs <;> simp
. rw[qu (mt k2.mp jt),qu jt,zk,gr]}
 | m+1,hm,p,hinv,s=>by{
let μ:=jz (J:=l.J_aux) (M0:=M0) l.P (ju l);have ja:=q29 (J:=l.J_aux) (M0:=M0) l.P (ju l);let j:Fin (2*l.R):=⟨2*l.R-(m+1),by omega⟩
have a4:0<=B_step:=c9 (by positivity) hg
have c3:q03 l m=q03 l (m+1)+l.k:=by
  unfold q03;have ha:2*l.R-m=(2*l.R-(m+1))+1:=(by omega);rw[ha,lk,zf,p6]
have vs:(fun θs=>q1p l z (m+1) p θs*q16 l G Q lam M0 z θs (m+1) hm s)=fun θs=>∑ u:js l M0,∑ Sset:Finset (Fin l.k),∑ Iset:Finset (Fin l.k),∑ v:js l M0,∑ t:js l M0,(q1h l M0 s u*(μ u:ℂ)*q1s l.P (ju l) (q05 l G Q lam) Sset Iset u v*(μ v:ℂ)*q1h l M0 v t*(μ t:ℂ))*(q1p l z m (q0c l p j Iset v) θs*
          q16 l G Q lam M0 z θs m (by omega) t):=by
  funext θs
  rw[q8h l G Q lam M0 z hm s θs];simp_rw[qd];refine q6 rfl fun u _=>q6 rfl fun Sset _=>q6 rfl fun Iset _=>q6 rfl fun v _=>q6 rfl fun t _=>?_;rw[<-q8q l z hm p Iset v θs];ring
rw[vs]
have h4:∀ u Sset Iset v t,Continuous (fun θs=>(q1h l M0 s u*(μ u:ℂ)*q1s l.P (ju l) (q05 l G Q lam) Sset Iset u v*(μ v:ℂ)*q1h l M0 v t*(μ t:ℂ))*(q1p l z m (q0c l p j Iset v) θs*
      q16 l G Q lam M0 z θs m (by omega) t)):=fun _ _ _ _ _=>
  continuous_const.mul ((q5r l z m _).mul
    (q49 l G Q lam M0 z m (by omega) _))
rw[q0w _ _ _ (fun u _=>q0b _ _ fun Sset _=>q0b _ _ fun Iset _=>q0b _ _ fun v _=>q0b _ _ fun t _=>h4 u Sset Iset v t)]
have up:∀ u,q0j (q0t z) (fun θs=>∑ Sset,∑ Iset,∑ v,∑ t,(q1h l M0 s u*(μ u:ℂ)*q1s l.P (ju l) (q05 l G Q lam) Sset Iset u v*(μ v:ℂ)*q1h l M0 v t*(μ t:ℂ))*(q1p l z m (q0c l p j Iset v) θs*
        q16 l G Q lam M0 z θs m (by omega) t))=
    ∑ Sset,∑ Iset,∑ v,∑ t,(q1h l M0 s u*(μ u:ℂ)*q1s l.P (ju l) (q05 l G Q lam) Sset Iset u v*(μ v:ℂ)*q1h l M0 v t*(μ t:ℂ))*q0j (q0t z) (fun θs=>q1p l z m (q0c l p j Iset v) θs*
        q16 l G Q lam M0 z θs m (by omega) t):=fun u=>by
  rw[q0w _ _ _ (fun Sset _=>q0b _ _ fun Iset _=>q0b _ _ fun v _=>q0b _ _ fun t _=>h4 u Sset Iset v t)];refine q6 rfl fun Sset _=>?_;rw[q0w _ _ _ (fun Iset _=>q0b _ _ fun v _=>q0b _ _ fun t _=>h4 u Sset Iset v t)];refine q6 rfl fun Iset _=>?_;rw[q0w _ _ _ (fun v _=>q0b _ _ fun t _=>h4 u Sset Iset v t)];refine q6 rfl fun v _=>?_;rw[q0w _ _ _ (fun t _=>h4 u Sset Iset v t)];exact q6 rfl fun t _=>q1y _ _ _
simp_rw[up];set Rtail:=B_step^m*Δ^((q0o z).filter (fun ab=>decide (q03 l m<=ab.1.1))).length;have h8:0<=Rtail:=(by positivity)
have w2:‖∑ u,∑ Sset,∑ Iset,∑ v,∑ t,(q1h l M0 s u*(μ u:ℂ)*q1s l.P (ju l) (q05 l G Q lam) Sset Iset u v*(μ v:ℂ)*q1h l M0 v t*(μ t:ℂ))*q0j (q0t z) (fun θs=>q1p l z m (q0c l p j Iset v) θs*
        q16 l G Q lam M0 z θs m (by omega) t)‖<=
    ∑ u,(‖q1h l M0 s u‖*μ u)*∑ Sset,∑ Iset,∑ v,(if ∀ ab∈q0o z,ab.1.1< q03 l m->q0c l p j Iset v ab.1=q0c l p j Iset v ab.2 then ‖q1s l.P (ju l) (q05 l G Q lam) Sset Iset u v‖*μ v*Rtail else 0):=by
  refine (zh _ _).trans (qc fun u _=>?_);refine (zh _ _).trans ?_;rw[qd];refine qc fun Sset _=>?_;refine (zh _ _).trans ?_;rw[qd];refine qc fun Iset _=>?_;refine (zh _ _).trans ?_;rw[qd];refine qc fun v _=>?_;refine (zh _ _).trans ?_;have hq:∑ t,‖q1h l M0 v t‖*μ t=1:=q9m l M0 v
  have v1:=fun t=>q8y l G Q lam M0 z he k1 vc hΔ_nn hΔ_ge hr hg
    m (by omega) (q0c l p j Iset v) (qa9 l hm hinv Iset v) t
  by_cases hn:∀ ab∈q0o z,ab.1.1< q03 l m->q0c l p j Iset v ab.1=q0c l p j Iset v ab.2
  {
rw[v8 hn]
calc ∑ t,‖(q1h l M0 s u*(μ u:ℂ)*q1s l.P (ju l) (q05 l G Q lam) Sset Iset u v*(μ v:ℂ)*q1h l M0 v t*(μ t:ℂ))*_‖
    <= ∑ t,(‖q1h l M0 s u‖*μ u)*(‖q1s l.P (ju l) (q05 l G Q lam) Sset Iset u v‖*μ v*Rtail)*(‖q1h l M0 v t‖*μ t):=qc fun t _=>by{
have wv:0<=μ u:=ja u;have a0:0<=μ v:=ja v;have wt:0<=μ t:=ja t;have ht:=v1 t;rw[v8 hn] at ht
have c1:‖(q1h l M0 s u*(μ u:ℂ)*q1s l.P (ju l) (q05 l G Q lam) Sset Iset u v*(μ v:ℂ)*q1h l M0 v t*(μ t:ℂ))*q0j (q0t z) (fun θs=>q1p l z m (q0c l p j Iset v) θs*
      q16 l G Q lam M0 z θs m (by omega) t)‖=
    (‖q1h l M0 s u‖*μ u*‖q1s l.P (ju l) (q05 l G Q lam) Sset Iset u v‖*μ v*‖q1h l M0 v t‖*μ t)*
    ‖q0j (q0t z) (fun θs=>q1p l z m (q0c l p j Iset v) θs*
      q16 l G Q lam M0 z θs m (by omega) t)‖:=by
  simp only[vn,ve,vb,vz wv,vz a0,vz wt]
rw[c1];exact (q5 ht (by positivity)).trans_eq (by ring)}
  _ = (‖q1h l M0 s u‖*μ u)*(‖q1s l.P (ju l) (q05 l G Q lam) Sset Iset u v‖*μ v*Rtail)*
        ∑ t,‖q1h l M0 v t‖*μ t:=by rw[<-qd]
  _ = _:=by rw[hq,wh]}
  . rw[qu hn,zk];refine Finset.sum_nonpos fun t _=>?_;have ht:=v1 t;rw[qu hn] at ht;rw[vn,norm_le_zero_iff.mp ht,gr,zk]
refine w2.trans ?_
have h3:∀ (Iset:Finset (Fin l.k)) (v:js l M0) (x:Fin (q0y l)),x.1< q03 l (m+1)->q0c l p j Iset v x=p x:=fun Iset v x hx=>by
  unfold q0c;rw[qu];unfold q03 at hx;dsimp only[j];omega
by_cases h7:∀ ab∈q0o z,ab.1.1< q03 l (m+1)->p ab.1=p ab.2
. rw[v8 h7];let q9h:Finset (Fin l.k):=qa.filter fun i:Fin l.k=>∃ b:Fin (q0y l),(q0g l j i,b)∈q0o z
  have h1:∀ i (hi:i∈q9h),
      let b:=y8 (q4.mp hi).2
      b.1< q03 l (m+1)/\q0r l b=i:=fun i hi=>by
    let b:=y8 (q4.mp hi).2;have h0:(q0g l j i,b)∈q0o z:=wp (q4.mp hi).2;have u1:b< q0g l j i:=((q5s z).1 _ h0).1
    have ji:q0r l (q0g l j i)=i:=by{
unfold q0r q0g;have hu:¬ (l.k*(l.J_aux+1)+j.1*l.k+i.1)< l.k*(l.J_aux+1):=(by omega);rw[ll hu];apply y7;dsimp only;rw[p6,fw,wy j.1 l.k,ln,cn i.2]}
    have hl:q0r l b=i:=(he _ h0).2.trans ji;refine ⟨?_,hl⟩;by_contra hnot;have hf:q03 l (m+1)<=b.1:=xa hnot;have u3:b.1< l.k*(l.J_aux+1)+j.1*l.k+i.1:=u1;unfold q03 at hf;dsimp only[j] at hf u3;have vt:¬ b.1< l.k*(l.J_aux+1):=(by omega);have hz:(b.1-l.k*(l.J_aux+1)) % l.k=i.1:=(by have:=qt Fin.val hl;unfold q0r at this;rw[ll vt] at this;exact this);have j1:b.1-(l.k*(l.J_aux+1)+(2*l.R-(m+1))*l.k)< i.1:=(by omega);have w0:b.1-l.k*(l.J_aux+1)=(b.1-(l.k*(l.J_aux+1)+(2*l.R-(m+1))*l.k))+(2*l.R-(m+1))*l.k:=(by omega);rw[w0,rl,cn (os j1 i.2)] at hz;omega
  by_cases h2:∀ i (hi:i∈q9h),p (y8 (q4.mp hi).2)< q5d l
  {
let o:(i:Fin l.k)->Option (q01 l.P i):=fun i=>if hi:i∈q9h then
    let b:=y8 (q4.mp hi).2
    some ⟨p b,by
      have hj:=h1 i hi
      rcases hinv.1 b hj.1 with ⟨_,hp⟩ | hS
      . rwa[hj.2] at hp
      . have uf:=h2 i hi;dsimp only[b] at hS;omega⟩
  else none
have hd:∀ u Sset Iset,(∑ v,if ∀ ab∈q0o z,ab.1.1< q03 l m->q0c l p j Iset v ab.1=q0c l p j Iset v ab.2 then ‖q1s l.P (ju l) (q05 l G Q lam) Sset Iset u v‖*μ v*Rtail else 0)<=(17+1496*(l.L^l.A0)^3)*(8*max (M0:ℝ) 1)^l.k*Δ^q9h.card*Rtail:=by{
intro u Sset Iset
by_cases h5:∀ i∈q9h,i ∉ Iset
. let ph:js l M0->js l M0->ℂ:=fun _ v=>if ∀ i:Fin l.k,match o i with
        | some pStar=>v.active i (v5 l.J_aux)=pStar
        | none=>True
    then 1 else 0
  have kd:=qaj l G Q lam (M0:=M0) (Δ:=Δ)
    k1 vc hΔ_nn hΔ_ge Sset Iset o ph
    (fun _ _=>by dsimp only[ph];split_ifs <;> simp)
    (fun _ v hne=>by dsimp only[ph] at hne;by_contra hno;exact hne (qu hno)) u
  have k0:(qa.filter fun i:Fin l.k=>i ∉ Iset/\(o i).isSome).card=q9h.card:=by{
congr 1;ext i;simp only[q4,qe,bg,o]
by_cases hi:i∈q9h
. rw[dc hi];simp[h5 i hi,hi]
. rw[ll hi];simp[hi]}
  rw[k0] at kd
  have j0:(∏ i∈Iset,(M0:ℝ)/l.P.V i)<=(8*max (M0:ℝ) 1)^l.k:=by{
calc ∏ i∈Iset,(M0:ℝ)/l.P.V i
    <= ∏ _i∈Iset,(8*max (M0:ℝ) 1):=q78 Iset _ _ (fun i _=>yx (qf _) (l.P.V_pos i).le) fun i _=>by{
have b4:=hr i;have v3:(M0:ℝ)<=max (M0:ℝ) 1:=vk _ _;have c2:(0:ℝ)<=max (M0:ℝ) 1:=c9 wm (vf _ _);rw[vy (by linarith)]
calc (M0:ℝ)<=max (M0:ℝ) 1:=v3
  _ = 8*max (M0:ℝ) 1*(1/8):=by ring
  _ <=8*max (M0:ℝ) 1*l.P.V i:=q5 b4 (by linarith)}
  _ = (8*max (M0:ℝ) 1)^Iset.card:=by rw[zr]
  _ <=(8*max (M0:ℝ) 1)^l.k:=gg (by linarith [vf (M0:ℝ) 1]) (by simpa using Iset.card_le_univ)}
  have j2:(∑ v,if ∀ ab∈q0o z,ab.1.1< q03 l m->q0c l p j Iset v ab.1=q0c l p j Iset v ab.2 then ‖q1s l.P (ju l) (q05 l G Q lam) Sset Iset u v‖*μ v*Rtail else 0)<=q3j μ (q1s l.P (ju l) (fun a b=>ph a b*q05 l G Q lam a b) Sset Iset) u*Rtail:=by{
unfold q3j;rw[vj];refine qc fun v _=>?_
by_cases h6:∀ ab∈q0o z,ab.1.1< q03 l m->q0c l p j Iset v ab.1=q0c l p j Iset v ab.2
. rw[v8 h6]
  have vu:ph u v=1:=by{
dsimp only[ph];rw[v8];intro i;dsimp only[o];split_ifs with hi
. let b:=y8 (q4.mp hi).2;have h0:(q0g l j i,b)∈q0o z:=wp (q4.mp hi).2
  have h9:(q0g l j i).1< q03 l m:=by
    unfold q0g q03;dsimp only[j];have ha:2*l.R-m=(2*l.R-(m+1))+1:=(by omega);have hw:=i.2;rw[ha,lk,zf];omega
  have heq:=h6 _ h0 h9;have hy:l.k*(l.J_aux+1)+j.1*l.k<=(q0g l j i).1/\(q0g l j i).1< l.k*(l.J_aux+1)+(j.1+1)*l.k:=(by dsimp only[q0g];have hw:=i.2;rw[lk,zf];omega)
  have hv:q0r l (q0g l j i)=i:=by
    unfold q0r q0g;have hu:¬ (l.k*(l.J_aux+1)+j.1*l.k+i.1)< l.k*(l.J_aux+1):=(by omega);rw[ll hu];apply y7;dsimp only;rw[p6,fw,wy j.1 l.k,ln,cn i.2]
  rw[h3 Iset v b (h1 i hi).1] at heq;unfold q0c at heq;rw[v8 hy,hv,qu (h5 i hi)] at heq;exact y3 heq
. trivial}
  have ug:(if ∀ i:Fin l.k,match o i with | some pStar=>v.active i (v5 l.J_aux)=pStar | none=>True then (1:ℂ) else 0)=1:=vu;rw[qak,ug,zf]
. rw[qu h6];exact qs (qs (v7 _) (ja v)) h8}
  exact j2.trans (q7 (kd.trans (q7
    (q5 j0 (by positivity)) (by positivity))) h8)
. push Not at h5;obtain ⟨i,hi,bi⟩:=h5
  have hb:∀ v,¬ (∀ ab∈q0o z,ab.1.1< q03 l m->q0c l p j Iset v ab.1=q0c l p j Iset v ab.2):=fun v h6=>by{
let b:=y8 (q4.mp hi).2;have h0:=wp (q4.mp hi).2
have h9:(q0g l j i).1< q03 l m:=by
  unfold q0g q03;dsimp only[j];have ha:2*l.R-m=(2*l.R-(m+1))+1:=(by omega);have hw:=i.2;rw[ha,lk,zf];omega
have heq:=h6 _ h0 h9;rw[h3 Iset v b (h1 i hi).1] at heq;have hy:l.k*(l.J_aux+1)+j.1*l.k<=(q0g l j i).1/\(q0g l j i).1< l.k*(l.J_aux+1)+(j.1+1)*l.k:=(by dsimp only[q0g];have hw:=i.2;rw[lk,zf];omega)
have hv:q0r l (q0g l j i)=i:=by
  unfold q0r q0g;have hu:¬ (l.k*(l.J_aux+1)+j.1*l.k+i.1)< l.k*(l.J_aux+1):=(by omega);rw[ll hu];apply y7;dsimp only;rw[p6,fw,wy j.1 l.k,ln,cn i.2]
unfold q0c at heq;rw[v8 hy,hv,v8 bi] at heq;have uf:=h2 i hi;dsimp only[b] at heq;omega}
  simp_rw[hb,ite_false,cp];positivity}
have ho:(∑ u,(‖q1h l M0 s u‖*μ u)*∑ Sset:Finset (Fin l.k),∑ Iset:Finset (Fin l.k),∑ v,if ∀ ab∈q0o z,ab.1.1< q03 l m->q0c l p j Iset v ab.1=q0c l p j Iset v ab.2 then ‖q1s l.P (ju l) (q05 l G Q lam) Sset Iset u v‖*μ v*Rtail else 0)<=((4:ℝ)^l.k)*((17+1496*(l.L^l.A0)^3)*(8*max (M0:ℝ) 1)^l.k*Δ^q9h.card*Rtail):=by{
calc _ <=∑ u,(‖q1h l M0 s u‖*μ u)*(((4:ℝ)^l.k)*((17+1496*(l.L^l.A0)^3)*(8*max (M0:ℝ) 1)^l.k*Δ^q9h.card*Rtail)):=qc fun u _=>q5 (by
        have b0:=qc fun Sset (_ : Sset∈qa)=>qc fun Iset (_ : Iset∈qa)=>hd u Sset Iset;refine b0.trans_eq ?_;simp only[qz,wj,u9,wn,w4]
        push_cast;rw[<-w8,<-b6];norm_num) (qs (v7 _) (ja u))
  _ = (∑ u,‖q1h l M0 s u‖*μ u)*_:=by rw[<-vj]
  _ = _:=by
    have va:=q9m l M0 s;unfold q3j at va;dsimp only[μ];rw[va,zf]}
refine ho.trans ?_;rw[qiu l z hm]
calc ((4:ℝ)^l.k)*((17+1496*(l.L^l.A0)^3)*(8*max (M0:ℝ) 1)^l.k*Δ^q9h.card*Rtail)
    = (((4:ℝ)^l.k)*(8*max (M0:ℝ) 1)^l.k*(17+1496*(l.L^l.A0)^3))*(B_step^m*(Δ^q9h.card*Δ^((q0o z).filter (fun ab=>decide (q03 l m<=ab.1.1))).length)):=by dsimp only[Rtail];ring
  _ <=B_step*(B_step^m*Δ^(q9h.card+((q0o z).filter (fun ab=>decide (q03 l m<=ab.1.1))).length)):=by{
rw[pow_add];exact q7 hg (by positivity)}
  _ = B_step^(m+1)*_:=by rw[pow_succ',w8]}
  {
push Not at h2;obtain ⟨i,hi,bb⟩:=h2
have hb:∀ Iset v,¬ (∀ ab∈q0o z,ab.1.1< q03 l m->q0c l p j Iset v ab.1=q0c l p j Iset v ab.2):=fun Iset v h6=>by{
let b:=y8 (q4.mp hi).2;have h0:=wp (q4.mp hi).2;have u1:=((q5s z).1 _ h0).1
have h9:(q0g l j i).1< q03 l m:=by
  unfold q0g q03;dsimp only[j];have ha:2*l.R-m=(2*l.R-(m+1))+1:=(by omega);have hw:=i.2;rw[ha,lk,zf];omega
have heq:=h6 _ h0 h9;rw[h3 Iset v b (h1 i hi).1] at heq
have vi:p b=q5d l+b.1:=
  (hinv.1 b (h1 i hi).1).resolve_left fun h=>by dsimp only[b] at h;omega
have hy:l.k*(l.J_aux+1)+j.1*l.k<=(q0g l j i).1/\(q0g l j i).1< l.k*(l.J_aux+1)+(j.1+1)*l.k:=(by dsimp only[q0g];have hw:=i.2;rw[lk,zf];omega);unfold q0c at heq;rw[v8 hy] at heq;dsimp only at heq
split_ifs at heq
. have : (q0g l j i).1=b.1:=(by omega);exact ne_of_gt u1 (y7 this)
. have:=q6a l _ (v.active (q0r l (q0g l j i)) (v5 l.J_aux));omega}
simp_rw[hb,ite_false,cp,zk,cp];positivity}
. rw[qu h7]
  have hb:∀ Iset v,¬ (∀ ab∈q0o z,ab.1.1< q03 l m->q0c l p j Iset v ab.1=q0c l p j Iset v ab.2):=fun Iset v h6=>by{
apply h7;intro ab hab u2;have hj:ab.2.1< q03 l (m+1):=os ((q5s z).1 ab hab).1 u2;have heq:=h6 ab hab (y6 u2 (by omega))
rwa[h3 Iset v ab.1 u2,h3 Iset v ab.2 hj] at heq}
  simp_rw[hb,ite_false,cp,zk,cp];rfl}
lemma qoi (l:Mod8bDynCfg) (G:Mod8bGrid) (lam:Fin l.k->ℝ) (M0:ℕ)
  {c_crude Δ:ℝ} (ho:1<=l.L^l.A0) (hz:1<=l.Y)
  (hΔ_nn:0<=Δ)
  (hΔ_ge:∀ (i:Fin l.k) (p:q01 l.P i),q00 l.P i p.1<=Δ)
  (hm:∀ i:Fin l.k,(1/8:ℝ)<=l.P.V i)
  (hg:(15:ℝ)<=l.L^c_crude)
  (h5:((4:ℝ)^l.k)*(8*max (M0:ℝ) 1)^l.k*(17+1496*(l.L^l.A0)^3)<=l.L^c_crude)
  (o:ws (Fin (q0y l))) :
  ‖q6h l G lam M0 o‖<=l.L^(c_crude*(2*(l.R:ℝ)+1))*(1*Δ)^(q0t o):=by
 let μ:=jz (J:=l.J_aux) (M0:=M0) l.P (ju l);have hw:=q29 (J:=l.J_aux) (M0:=M0) l.P (ju l);have ha:0< l.L:=by linarith [l.hL]
 have hb:|q0d l.h*(6/v4^2)|<=1:=by{
have h0:=q5x l.h;have h1:=q6i l.h
have j2:(6:ℝ)/v4^2<=1:=by
  have h3:=Real.pi_gt_three;rw[gm (by positivity)];nlinarith
rw[vz (by positivity)];exact ff h1 (by positivity) j2}
 have h9:∑ _Q:G.Cell,G.vol=15:=by{
have h1:(G.N1:ℝ)≠0:=ds.mpr (by have:=G.hN1;omega)
have h2:(G.N2:ℝ)≠0:=ds.mpr (by have:=G.hN2;omega)
have h3:(G.N3:ℝ)≠0:=ds.mpr (by have:=G.hN3;omega)
rw[qz,wj,l3,l3,wn,wn,wn,w4];unfold Mod8bGrid.vol;push_cast;field_simp [h1,h2,h3]}
 have z:∀ (s:js l M0),∃ p:Fin (q0y l)->ℕ,(∀ θs,q4u l o θs s=q1p l o (2*l.R) p θs)/\(q0p s->q79 l (2*l.R) p):=fun s=>by{
let p:Fin (q0y l)->ℕ:=fun x=>if h:x.1< l.k*(l.J_aux+1) then (s.active ⟨x.1/(l.J_aux+1),(cq (yn _)).mpr h⟩ ⟨x.1 % (l.J_aux+1),Nat.mod_lt _ (yn _)⟩).1
  else q5d l+x.1
refine ⟨p,fun θs=>?_,fun hval=>⟨fun x hx=>?_,fun i h1 h2 hne=>?_⟩⟩
. unfold q4u q1p q03;simp only[Nat.sub_self,zn,dk];rw[<-e7 (f:=fun ih:Fin l.k × Fin (l.J_aux+1)=>qbt (q7j o θs (q0u l ih.1 ih.2)) ((s.active ih.1 ih.2).1:ℤ))];refine p7 (fun (ih:Fin l.k × Fin (l.J_aux+1)) _=>q0u l ih.1 ih.2) ?_ ?_ ?_ ?_
  . intro ih _;simp only[q4,qe,bg,q0u];have hi:ih.1.1+1<=l.k:=ih.1.2;have hh:ih.2.1< l.J_aux+1:=ih.2.2;nlinarith
  . intro ja _ jb _ heq;exact Sum.inl.inj ((qml l).injective (a₁:=Sum.inl ja) (a₂:=Sum.inl jb) heq)
  . intro x hx;have h4:x.1< l.k*(l.J_aux+1):=(q4.mp hx).2;refine ⟨(⟨x.1/(l.J_aux+1),(cq (yn _)).mpr h4⟩,⟨x.1 % (l.J_aux+1),Nat.mod_lt _ (yn _)⟩),qe _,y7 ?_⟩;dsimp only[q0u];rw[wy,dp]
  {
intro ih _
have h4:(q0u l ih.1 ih.2).1< l.k*(l.J_aux+1):=(by dsimp only[q0u];have hi:ih.1.1+1<=l.k:=ih.1.2;have hh:ih.2.1< l.J_aux+1:=ih.2.2;nlinarith);dsimp only[p];rw[dc h4]
have h8:(⟨(q0u l ih.1 ih.2).1/(l.J_aux+1),(cq (yn _)).mpr h4⟩:Fin l.k)=ih.1:=
  y7 (by dsimp only[q0u];rw[wy ih.1.1 (l.J_aux+1),pa (yn _),no ih.2.2,dk])
have h7:(⟨(q0u l ih.1 ih.2).1 % (l.J_aux+1),Nat.mod_lt _ (yn _)⟩:Fin (l.J_aux+1))=ih.2:=
  y7 (by dsimp only[q0u];rw[wy ih.1.1 (l.J_aux+1),ln,cn ih.2.2])
rw[h8,h7]}
. have h4:x.1< l.k*(l.J_aux+1):=(by unfold q03 at hx;simpa using hx);dsimp only[p];rw[dc h4];have ht:q0r l x=⟨x.1/(l.J_aux+1),(cq (yn _)).mpr h4⟩:=(by unfold q0r;rw[dc h4]);rw[ht];exact Or.inl ⟨q6a l _ _,(s.active _ _).2⟩
. have hr:∀ h:Fin (l.J_aux+1),p (q0u l i h)=(s.active i h).1:=fun h=>by
    have h4:(q0u l i h).1< l.k*(l.J_aux+1):=(by dsimp only[q0u];have hi:i.1+1<=l.k:=i.2;have hh:h.1< l.J_aux+1:=h.2;nlinarith);dsimp only[p];rw[dc h4]
    have h8:(⟨(q0u l i h).1/(l.J_aux+1),(cq (yn _)).mpr h4⟩:Fin l.k)=i:=
      y7 (by dsimp only[q0u];rw[wy i.1 (l.J_aux+1),pa (yn _),no h.2,dk])
    have h7:(⟨(q0u l i h).1 % (l.J_aux+1),Nat.mod_lt _ (yn _)⟩:Fin (l.J_aux+1))=h:=
      y7 (by dsimp only[q0u];rw[wy i.1 (l.J_aux+1),ln,cn h.2])
    rw[h8,h7]
  rw[hr h1,hr h2];have j1:=(List.nodup_append.mp (hval.1 i)).1;exact fun heq=>hne ((List.nodup_ofFn.mp j1) heq)}
 dsimp only[q6h]
 have hf:(fun θs=>q2c (q48 l G M0) (q7q l G M0) (q2o (q48 l G M0) (2*l.R) (qhc l G lam M0 o θs) (q7q l G M0)))=fun θs=>∑ Q:G.Cell,(G.vol:ℂ)*q2c μ (q1m l.P (ju l) (q13 l))
        (q2o μ (2*l.R) (q4b l G Q lam M0 o θs) (q1m l.P (ju l) (q13 l))):=
  funext fun θs=>qbh l G M0 (2*l.R) (fun j Q=>q4b l G Q lam M0 o θs j)
 rw[hf]
 have hj:∀ Q:G.Cell,‖q0j (q0t o) (fun θs=>q2c μ (q1m l.P (ju l) (q13 l)) (q2o μ (2*l.R) (q4b l G Q lam M0 o θs) (q1m l.P (ju l) (q13 l))))‖<=(l.L^c_crude)^(2*l.R)*Δ^(q0t o):=fun Q=>by{
unfold q2c
have hd:∀ s:js l M0,Continuous (fun θs=>(μ s:ℂ)*starRingEnd ℂ (q1m l.P (ju l) (q13 l) s)*q2o μ (2*l.R) (q4b l G Q lam M0 o θs) (q1m l.P (ju l) (q13 l)) s):=fun s=>by
  obtain ⟨p,hp,_⟩:=z s;dsimp only[μ];simp_rw[q66,hp];exact continuous_const.mul ((q5r l o (2*l.R) p).mul (q49 l G Q lam M0 o (2*l.R) zo s))
rw[q0w _ _ _ (fun s _=>hd s)];refine (zh _ _).trans ?_
calc ∑ s,‖q0j (q0t o) (fun θs=>(μ s:ℂ)*starRingEnd ℂ (q1m l.P (ju l) (q13 l) s)*_)‖
    <= ∑ s,(μ s*‖q1m l.P (ju l) (q13 l) s‖^2)*((l.L^c_crude)^(2*l.R)*Δ^(q0t o)):=qc fun s _=>by{
rw[q1y,vn,vn,ve,vb,vz (hw s),kc]
by_cases h6:q1m l.P (ju l) (q13 l) s=0
. rw[h6,gr,zk,zn,sq,zn,zk,zn]
. have hval:q0p s:=by
    unfold q1m at h6;split_ifs at h6 with hc;exact hc.2.2;exact cy rfl h6
  have j0:‖q1m l.P (ju l) (q13 l) s‖=1:=(by unfold q1m at h6 ⊢;split_ifs at h6 ⊢;exact xo;exact cy rfl h6);obtain ⟨p,hp,he⟩:=z s;dsimp only[μ];simp_rw[q66,hp];rw[j0,one_pow,wh];refine q5 ?_ (hw s)
  by_cases v:qe3 l o
  {
have hq:=q8y l G Q lam M0 o v ho hz hΔ_nn hΔ_ge hm h5
 (2*l.R) zo p (he hval) s
have hu:((q0o o).filter (fun ab=>decide (q03 l (2*l.R)<=ab.1.1))).length=q0t o:=by
 rw[<-q3b o];congr 1;refine List.filter_eq_self.mpr fun ab hab=>?_;simp only[decide_eq_true_eq,q03,Nat.sub_self,zn,dk];exact (v ab hab).1
rw[hu] at hq;refine hq.trans ?_;split_ifs;exact zo;positivity}
  . rw[q82 l G Q lam M0 o v (2*l.R) zo p (he hval) s,gr];positivity}
  _ = q1k μ (q1m l.P (ju l) (q13 l))*((l.L^c_crude)^(2*l.R)*Δ^(q0t o)):=by unfold q1k;rw[<-vj]
  _ <=1*((l.L^c_crude)^(2*l.R)*Δ^(q0t o)):=
      q7 (qbs _ _ _) (by positivity)
  _ = (l.L^c_crude)^(2*l.R)*Δ^(q0t o):=zf _}
 have hl:∀ Q:G.Cell,Continuous (fun θs=>(G.vol:ℂ)*q2c μ (q1m l.P (ju l) (q13 l)) (q2o μ (2*l.R) (q4b l G Q lam M0 o θs) (q1m l.P (ju l) (q13 l)))):=fun Q=>q2e (G.vol:ℂ) _ (qe1 μ _ _ fun s=>by
    obtain ⟨p,hp,_⟩:=z s;dsimp only[μ];simp_rw[q66,hp]
    exact (q5r l o (2*l.R) p).mul
      (q49 l G Q lam M0 o (2*l.R) zo s))
 rw[q0w qa (q0t o) _ (fun Q _=>hl Q)];rw[vn,ve,vb,zf]
 calc |q0d l.h*(6/v4^2)| * ‖∑ Q:G.Cell,_‖
    <= 1*∑ Q:G.Cell,G.vol*((l.L^c_crude)^(2*l.R)*Δ^(q0t o)):=ql hb ((zh _ _).trans (qc fun Q _=>by
        rw[q1y,vn,ve,vb,wi (qbk G)]
        exact q5 (hj Q) (qbk G).le)) (v7 _) wm
  _ = 15*((l.L^c_crude)^(2*l.R)*Δ^(q0t o)):=by rw[zf,<-vj,h9]
  _ <=l.L^c_crude*((l.L^c_crude)^(2*l.R)*Δ^(q0t o)):=
      q7 hg (by positivity)
  _ = l.L^(c_crude*(2*(l.R:ℝ)+1))*Δ^(q0t o):=by{
rw[<-w8,<-qq (l.L^c_crude),<-z3 ha.le,← vh ha];congr 2;push_cast;ring}
def qbg (cfg:Mod8bDynCfg) (lam:Fin cfg.k->ℝ):ℝ:=∑ v∈cfg.physGoodV,q1k (fun _ : cfg.PhysState=>cfg.κ_J)
 (q1l (fun _=>cfg.κ_J) (q5q cfg lam) cfg.R (fun s:cfg.PhysState=>if s.1.1=v then (1:ℂ) else 0))
lemma qmf (cfg:Mod8bDynCfg) (lam:Fin cfg.k->ℝ):0<=qbg cfg lam:=qw fun _ _=>q3z (fun _=>cfg.κ_J_pos.le) _
lemma qgz (i:Mod8bDynCfg) (lam:Fin i.k->ℝ)
  {sup_f:ℝ} (l:0<=sup_f) (h0:1<=i.D*i.Y)
  (hcV_le:∀ v∈i.physGoodV,‖i.cV v‖<=sup_f) :
  ‖q2c (fun _ : i.PhysState=>i.κ_J) i.fD
    (q0k (fun _=>i.κ_J) (q5q i lam) i.fD)‖<=
   (200000*(i.R:ℝ))^(1/(2*(i.R:ℝ)))*(q26 (fun _ : i.PhysState=>i.κ_J) i.fD)^((2:ℝ)-1/(i.R:ℝ))*(i.D*i.Y*sup_f^2*qbg i lam)^(1/(2*(i.R:ℝ))):=by
 have hdeg_nn:0<=200000*(i.R:ℝ)*i.D*i.Y:=by have:=i.D_pos;have:=i.Y_pos;positivity
 have o:=qjh
  (μ:=fun _ : i.PhysState=>i.κ_J) (fun _=>i.κ_J_pos.le)
  (q5q i lam) (ql6 i lam)
  (fun s:i.PhysState=>s.1.1) i.physGoodV i.cV
  (fun v hv=>by unfold Mod8bDynCfg.cV;dsimp only;rw[qu (fun h=>hv h.1)])
  l i.D_pos i.Y_pos hdeg_nn hcV_le i.R_pow
  i.physAdj i.physAdj_symm (fun v _=>i.physAdj_card_le h0 v)
  (fun v _ v' _ hnot=>i.physAdj_path_zero (q10 i lam) v v' hnot)
 have z:200000*(i.R:ℝ)*i.D*i.Y/(i.D*i.Y)=200000*(i.R:ℝ):=by field_simp [i.D_pos.ne',i.Y_pos.ne']
 change ‖q2c (fun _ : i.PhysState=>i.κ_J) i.fD (q0k (fun _=>i.κ_J) (q5q i lam) i.fD)‖<=(200000*(i.R:ℝ)*i.D*i.Y/(i.D*i.Y))^(1/(2*(i.R:ℝ)))*(q26 (fun _ : i.PhysState=>i.κ_J) i.fD)^((2:ℝ)-1/(i.R:ℝ))*(i.D*i.Y*sup_f^2*qbg i lam)^(1/(2*(i.R:ℝ))) at o;rwa[z] at o
private abbrev q1i (cfg:Mod8bDynCfg):=(Fin (2*cfg.R+1)->q0l cfg) × (Fin (2*cfg.R+1)->cfg.PhysPrimeTuple)
private def q3q (cfg:Mod8bDynCfg) (W:q1i cfg):Prop:=W.1 0=q13 cfg/\W.1 (v5 (2*cfg.R))=q13 cfg/\∀ t:Fin (2*cfg.R),Mod8bDynCfg.isSwapPair (W.2 t.castSucc) (W.2 t.succ)/\cfg.D<=(Mod8bDynCfg.swapSharedD (W.2 t.castSucc) (W.2 t.succ):ℝ)/\(Mod8bDynCfg.swapSharedD (W.2 t.castSucc) (W.2 t.succ):ℝ)<2*cfg.D/\((Mod8bDynCfg.swapSharedD (W.2 t.castSucc) (W.2 t.succ):ℕ):ℤ) ∣ q21 (W.1 t.castSucc).1 (W.1 t.succ).1
private def q2b (cfg:Mod8bDynCfg) (W:q1i cfg) (t:Fin (2*cfg.R)):ℂ:=
 let d:=Mod8bDynCfg.swapSharedD (W.2 t.castSucc) (W.2 t.succ);let b:=Mod8bDynCfg.swapDiffProd (W.2 t.castSucc) (W.2 t.succ);let a:=Mod8bDynCfg.swapDiffProd (W.2 t.succ) (W.2 t.castSucc)
 ((cfg.D/(d:ℝ):ℝ):ℂ)*(jv cfg.j a:ℂ)*(jv cfg.j b:ℂ)*q2k cfg.b cfg.A0 cfg.L cfg.Y (q21 (W.1 t.castSucc).1 (W.1 t.succ).1/(d:ℤ)) (a:ℤ) (b:ℤ)
private def q2m (cfg:Mod8bDynCfg) (W:q1i cfg):ℂ:=∏ t:Fin (2*cfg.R),q2b cfg W t
private def q4m (cfg:Mod8bDynCfg):ℝ:=cfg.κ_J*((1/(((cfg.J_aux+1:ℕ):ℝ)^cfg.k))*(1/cfg.V_tot))^(2*cfg.R)
private def q4j (cfg:Mod8bDynCfg) (W:q1i cfg):Finset ℕ:=(qa:Finset (Fin (2*cfg.R+1))).biUnion fun t=>(qa:Finset (Fin cfg.k)).biUnion fun i=>(W.2 t i).1
private def q4i (cfg:Mod8bDynCfg) (W:q1i cfg):Prop:=∀ p∈q4j cfg W,∃ ℓ:Fin (p+1),∀ t:Fin (2*cfg.R+1),(∃ i:Fin cfg.k,p∈(W.2 t i).1)->q47 p (W.1 t).1 ℓ
private def q3u (cfg:Mod8bDynCfg) (G:Mod8bGrid) (lam:Fin cfg.k->ℝ)
  (Q:G.Cell) (W:q1i cfg):Prop:=
 ∀ t:Fin (2*cfg.R+1),q0m cfg G Q (W.1 t).1/\q08 cfg lam (q0q (W.2 t)) (q1d (G.a3 Q.2.2) (W.1 t).1)
private def q5p (cfg:Mod8bDynCfg) (lam:Fin cfg.k->ℝ)
  (W:q1i cfg) (v:cfg.PhysBaseV):Prop:=
 let u:=v.vec.1.natAbs;let y:=v.vec.2.natAbs
 ∀ t:Fin (2*cfg.R+1),
  let wv:=q1o cfg.h u y (W.1 t).1
  cfg.A_box<=(wv.1:ℝ)/\(wv.1:ℝ)<=16*cfg.A_box/\
  cfg.B_box<=(wv.2:ℝ)/\(wv.2:ℝ)<=2*cfg.B_box/\
  q08 cfg lam (q0q (W.2 t))
   (q1d ((q0f cfg.h u y:ℝ)/(u:ℝ)) (W.1 t).1)
private lemma qc1 {S:Type*} [Fintype S] (μ:S->ℝ) (A:S->S->ℂ) :∀ (n:ℕ) (f:S->ℂ) (s:S),q1l μ A n f s=∑ path:Fin (n+1)->S,if path 0=s then (∏ j:Fin n,A (path j.castSucc) (path j.succ)*(μ (path j.succ):ℂ))*f (path (v5 n))
                else 0
 | 0,f,s=>by{
simp only[q1l,Finset.univ_eq_empty,na,zf]
let e:(Fin 1->S) ≃ S:=
  { toFun:=fun g=>g 0
    invFun:=fun x _=>x
    left_inv:=fun g=>funext fun i=>(by fin_cases i;rfl)
    right_inv:=fun _=>rfl }
rw[<-sl e.symm];simp[e,v5]}
 | n+1,f,s=>by{
simp only[q1l,q0k];simp_rw[qc1 μ A n f]
let e:(Fin (n+2)->S) ≃ S × (Fin (n+1)->S):=
  { toFun:=fun p=>(p 0,fun i=>p i.succ)
    invFun:=fun q=>Fin.cons q.1 q.2
    left_inv:=fun p=>funext fun i=>Fin.cases rfl (fun _=>rfl) i
    right_inv:=fun ⟨a,b⟩=>yk rfl (funext fun _=>rfl) }
symm;rw[<-sl e.symm,yq];simp only[e,Equiv.coe_fn_symm_mk,ey];rw[yo s (fun a _ hne=>qx fun _ _=>qu hne) (fun h=>cy (qe _) h)];simp only[↓reduceIte,ri,Fin.cons_succ];symm;trans ∑ t:S,∑ g:Fin (n+1)->S,A s t*(if g 0=t then (∏ j:Fin n,A (g j.castSucc) (g j.succ)*(μ (g j.succ):ℂ))*f (g (v5 n)) else 0)*(μ t:ℂ)
. refine q6 rfl fun t _=>by rw[qd,vj]
. rw[qo];refine q6 rfl fun g _=>?_
  rw[yo (g 0) (fun t _ hne=>by rw[qu (Ne.symm hne),zk,zn])
    (fun h=>cy (qe _) h),v8 rfl,<-Fin.succ_last]
  simp only[Fin.castSucc_zero,ey,<-Fin.succ_castSucc,Fin.cons_succ];ring}
private lemma qn8 (i:Mod8bDynCfg) (lam:Fin i.k->ℝ)
   (hA2:2<=i.A_box) (hB2:2<=i.B_box) :
   (qbg i lam:ℂ)=∑ W:q1i i,if q3q i W then (q4m i:ℂ)*q2m i W*((i.physGoodV.filter fun v=>(∀ t:Fin (2*i.R+1),((i.cProd (W.2 t):ℕ):ℤ) ∣ (q1o i.h v.vec.1.natAbs v.vec.2.natAbs (W.1 t).1).1)/\q5p i lam W v).card:ℂ)
     else 0:=by
 have ab:i.R+i.R=2*i.R:=by ring
 have bb:(i.κ_J:ℂ)≠0:=cc.mpr i.κ_J_pos.ne'
 have w0:∀ v∈i.physGoodV,(q1k (fun _ : i.PhysState=>i.κ_J) (q1l (fun _=>i.κ_J) (q5q i lam) i.R (fun s:i.PhysState=>if s.1.1=v then (1:ℂ) else 0)):ℂ)=∑ W:q1i i,if q3q i W/\(∀ t:Fin (2*i.R+1),((i.cProd (W.2 t):ℕ):ℤ) ∣ (q1o i.h v.vec.1.natAbs v.vec.2.natAbs (W.1 t).1).1)/\q5p i lam W v then (q4m i:ℂ)*q2m i W
     else 0:=fun v hv=>by
   let uV:i.PhysState->ℂ:=fun s=>if s.1.1=v then (1:ℂ) else 0;have h1:(q1k (fun _ : i.PhysState=>i.κ_J) (q1l (fun _=>i.κ_J) (q5q i lam) i.R uV):ℂ)=q2c (fun _=>i.κ_J) uV (q1l (fun _=>i.κ_J) (q5q i lam) (2*i.R) uV):=(by rw[<-q7k,<-qaf _ _ (ql6 i lam) i.R,← qha,ab]);rw[h1];unfold q2c;simp_rw[qc1 (fun _ : i.PhysState=>i.κ_J) (q5q i lam) (2*i.R) uV]
   have u2:(∑ s0:i.PhysState,(i.κ_J:ℂ)*starRingEnd ℂ (uV s0)*∑ path:Fin (2*i.R+1)->i.PhysState,if path 0=s0 then (∏ j:Fin (2*i.R),q5q i lam (path j.castSucc) (path j.succ)*(i.κ_J:ℂ))*uV (path (v5 (2*i.R))) else 0)=∑ path:Fin (2*i.R+1)->i.PhysState,if (path 0).1.1=v/\(path (v5 (2*i.R))).1.1=v/\(∀ t:Fin (2*i.R+1),q10 i lam (path t))/\(∀ j:Fin (2*i.R),(path j.castSucc).1.1.1.1=(path j.succ).1.1.1.1/\Mod8bDynCfg.isSwapPair (path j.castSucc).1.2 (path j.succ).1.2/\i.D<=(Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℝ)/\(Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℝ)<2*i.D/\((Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℕ):ℤ) ∣ q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2) then (i.κ_J:ℂ)*∏ j:Fin (2*i.R),i.TD (path j.castSucc) (path j.succ)*(i.κ_J:ℂ)
         else 0:=by
     simp_rw[qd];rw[qo];refine q6 rfl fun path _=>?_
     rw[yo (path 0) (fun s0 _ hne=>by rw[qu (Ne.symm hne),zk])
       (fun h=>cy (qe _) h)]
     rw[v8 rfl]
     by_cases h0:(path 0).1.1=v/\(path (v5 (2*i.R))).1.1=v
     {
have hu0:uV (path 0)=1:=v8 h0.1;have huL:uV (path (v5 (2*i.R)))=1:=v8 h0.2;rw[hu0,huL,map_one,wh,wh]
by_cases hm:(∀ t:Fin (2*i.R+1),q10 i lam (path t))/\(∀ j:Fin (2*i.R),(path j.castSucc).1.1.1.1=(path j.succ).1.1.1.1/\Mod8bDynCfg.isSwapPair (path j.castSucc).1.2 (path j.succ).1.2/\i.D<=(Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℝ)/\(Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℝ)<2*i.D/\((Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℕ):ℤ) ∣ q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2)
. rw[v8 ⟨h0.1,h0.2,hm.1,hm.2⟩];congr 1;refine vx rfl fun j _=>?_;unfold q5q qo4;rw[v8 ⟨hm.1 j.castSucc,hm.1 j.succ⟩]
. rw[qu (fun h=>hm ⟨h.2.2.1,h.2.2.2⟩)]
  have f4:∃ j:Fin (2*i.R),q5q i lam (path j.castSucc) (path j.succ)=0:=by{
by_contra hall;push Not at hall;apply hm;have g1:0<2*i.R:=(by unfold Mod8bDynCfg.R;have:=ru i.R_pow;omega);refine ⟨fun t=>?_,fun j=>?_⟩
. by_cases hlt:t.1<2*i.R
  . have hj:=hall ⟨t.1,hlt⟩;unfold q5q qo4 at hj;by_contra hng;exact hj (qu (fun h=>hng (by simpa using h.1)))
  {
have ct:t=(⟨2*i.R-1,by omega⟩:Fin (2*i.R)).succ:=by
  apply y7;dsimp only[mf];omega
have hj:=hall ⟨2*i.R-1,by omega⟩;unfold q5q qo4 at hj
by_contra hng;exact hj (qu (fun h=>hng (ct.symm ▸ h.2)))}
. have hj:=hall j;unfold q5q qo4 Mod8bDynCfg.TD at hj;by_contra hnc;apply hj
  by_cases h1:q10 i lam (path j.castSucc)/\q10 i lam (path j.succ)
  . rw[v8 h1,qu hnc]
  . rw[qu h1]}
  obtain ⟨j,hj⟩:=f4;rw[ca (qe j) (by rw[hj,zn]),zk]}
     {
rw[qu (fun h=>h0 ⟨h.1,h.2.1⟩)]
by_cases bi:(path 0).1.1=v
. have h02:(path (v5 (2*i.R))).1.1≠v:=fun h2=>h0 ⟨bi,h2⟩;simp[uV,bi,h02]
. simp[uV,bi]}
   refine (q6 rfl fun s0 _=>qt _ (q6 rfl fun path _=>by split_ifs <;> rfl)).trans (u2.trans ?_)
   set u:=v.vec.1.natAbs;set y:=v.vec.2.natAbs;have v3:=v.vec_pos;have vw:(u:ℤ)=v.vec.1:=g8 v3.1.le;have h0w:(y:ℤ)=v.vec.2:=g8 v3.2.le;have hl:0< u:=(by omega)
   have:NeZero u:=⟨hl.ne'⟩
   have v1:=(q4.mp v.2).2;have hgv:=(q4.mp hv).2;obtain ⟨k0,wv,k1,a0,h8,js,hf,_⟩:=qhs i hA2 hB2 hv;let h4:ℤ × ℤ->ℤ × ℤ:=fun w=>(k0*w.1+wv*w.2,k1*w.1+a0*w.2);let l:ℤ × ℤ->ℤ × ℤ:=fun z=>(a0*z.1-wv*z.2,-k1*z.1+k0*z.2)
   have hi:∀ w,l (h4 w)=w:=fun w=>yk (by dsimp[l,h4];linear_combination w.1*h8)
     (by dsimp[l,h4];linear_combination w.2*h8)
   have o:∀ z,h4 (l z)=z:=fun z=>yk (by dsimp[l,h4];linear_combination z.1*h8)
     (by dsimp[l,h4];linear_combination z.2*h8)
   have kd:a0*k0-(-wv)*(-k1)=1:=by linarith
   have hd:∀ w1 w2,q21 (h4 w1) (h4 w2)=q21 w1 w2:=fun w1 w2=>by{
unfold q21;dsimp[h4];linear_combination (w1.1*w2.2-w1.2*w2.1)*h8}
   have dq:0<=(q0f i.h u y:ℝ)/(u:ℝ):=by positivity
   have b0:(q0f i.h u y:ℝ)/(u:ℝ)<=1:=
     (gm (by exact_mod_cast hl)).mpr (by exact_mod_cast (qap i.h u y).le)
   have u3:∀ w:ℤ × ℤ,((q1o i.h u y w).1:ℝ)=(u:ℝ)*jy ((q0f i.h u y:ℝ)/(u:ℝ)) w:=fun w=>by{
unfold q1o jy;push_cast;field_simp [(show (u:ℝ)≠0 by exact_mod_cast hl.ne')]}
   have h7:∀ w:ℤ × ℤ,i.A_box<=((q1o i.h u y w).1:ℝ)->((q1o i.h u y w).1:ℝ)<=16*i.A_box->(1/16:ℝ)<=jy ((q0f i.h u y:ℝ)/(u:ℝ)) w/\jy ((q0f i.h u y:ℝ)/(u:ℝ)) w<=16:=fun w hlo hhi=>by{
rw[u3 w] at hlo hhi;have h0s:i.A_box<=(u:ℝ):=by exact_mod_cast (vw ▸ (by exact_mod_cast v1.2.1:i.A_box<=(v.vec.1:ℝ)))
have h0r:(u:ℝ)<=16*i.A_box:=by exact_mod_cast (vw ▸ (by exact_mod_cast v1.2.2.1:(v.vec.1:ℝ)<=16*i.A_box))
have h0b:=i.A_box_pos;exact ⟨by nlinarith,by nlinarith⟩}
   have h6:∀ (path:Fin (2*i.R+1)->i.PhysState),(path 0).1.1=v->(∀ j:Fin (2*i.R),(path j.castSucc).1.1.1.1=(path j.succ).1.1.1.1/\i.D<=(Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℝ)/\(Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℝ)<2*i.D/\((Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℕ):ℤ) ∣ q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2/\
         |(q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2:ℝ)|<=10*i.D*i.Y)->
       ∀ t:Fin (2*i.R+1),l (path t).1.1.1.2∈ju i:=by
     intro path h0 hst
     have h9:∀ t:Fin (2*i.R+1),(path t).1.1.1.1=v.1.1:=by{
intro t;rcases t with ⟨n,hn⟩
induction n with
| zero=>exact qt (fun x:i.PhysBaseV=>x.1.1) h0
| succ n ih=>exact ((hst ⟨n,by omega⟩).1).symm.trans (ih (by omega))}
     have va:∀ t:Fin (2*i.R+1),q1o i.h u y (l (path t).1.1.1.2)=(path t).1.1.vec:=fun t=>by{
rw[hf];change q06 i.leftMode i.h v.1.1 (h4 (l (path t).1.1.1.2))=(path t).1.1.vec;rw[o,<-h9 t];rfl}
     have ht:∀ t:Fin (2*i.R+1),(1/16:ℝ)<=jy ((q0f i.h u y:ℝ)/(u:ℝ)) (l (path t).1.1.1.2)/\jy ((q0f i.h u y:ℝ)/(u:ℝ)) (l (path t).1.1.1.2)<=16:=fun t=>by{
have jb:=(q4.mp (path t).1.1.2).2;exact h7 _ (by rw[va t];exact jb.2.1) (by rw[va t];exact jb.2.2.1)}
     have k2:∀ j:Fin (2*i.R),
         |((l (path j.succ).1.1.1.2).2:ℝ)/jy ((q0f i.h u y:ℝ)/(u:ℝ)) (l (path j.succ).1.1.1.2) - ((l (path j.castSucc).1.1.1.2).2:ℝ)/jy ((q0f i.h u y:ℝ)/(u:ℝ)) (l (path j.castSucc).1.1.1.2)|<=
         2560*i.D*i.Y:=fun j=>by
       set w1:=l (path j.castSucc).1.1.1.2;set w2:=l (path j.succ).1.1.1.2;set r:=(q0f i.h u y:ℝ)/(u:ℝ);have ht1:(1/16:ℝ)<=jy r w1:=(ht j.castSucc).1;have ht2:(1/16:ℝ)<=jy r w2:=(ht j.succ).1;have j1:0< jy r w1:=(by linarith);have jt:0< jy r w2:=(by linarith);have c4:(w2.2:ℝ)/jy r w2-(w1.2:ℝ)/jy r w1=(q21 w1 w2:ℝ)/(jy r w1*jy r w2):=(by field_simp [j1.ne',jt.ne'];unfold q21 jy;push_cast;ring);have vi:q21 w1 w2=q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2:=(by rw[<-hd w1 w2,o,o]);have j0:0< jy r w1*jy r w2:=b9 j1 jt
       have vc:(1/256:ℝ)<=jy r w1*jy r w2:=by{
calc (1/256:ℝ)=(1/16)*(1/16):=by norm_num
  _ <=jy r w1*jy r w2:=ql ht1 ht2 (by norm_num) j1.le}
       rw[c4,vi,fu,wi j0,vy j0];have hu:=(hst j).2.2.2.2;have c1:0<=i.D*i.Y:=qs i.D_pos.le i.Y_pos.le
       calc |(q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2:ℝ)|
           <= 10*i.D*i.Y:=hu
         _ = 2560*i.D*i.Y*(1/256):=by ring
         _ <=2560*i.D*i.Y*(jy r w1*jy r w2):=
             q5 vc (by linarith)
     have u1:∀ t:Fin (2*i.R+1),
         |((l (path t).1.1.1.2).2:ℝ)/jy ((q0f i.h u y:ℝ)/(u:ℝ)) (l (path t).1.1.1.2)|<=
         (t.1:ℝ)*(2560*i.D*i.Y):=fun t=>by
       rcases t with ⟨n,hn⟩
       induction n with
       | zero=>
           have f6:l (path 0).1.1.1.2=(1,0):=by{
have hz:h4 (1,0)=(k0,k1):=(by dsimp[h4];simp);rw[h0,<-js,<-hz];exact hi (1,0)}
           simp[f6]
       | succ n ih=>
           have h1:=abs_sub_le
             (((l (path ⟨n+1,hn⟩).1.1.1.2).2:ℝ)/jy ((q0f i.h u y:ℝ)/(u:ℝ)) (l (path ⟨n+1,hn⟩).1.1.1.2))
             (((l (path ⟨n,by omega⟩).1.1.1.2).2:ℝ)/jy ((q0f i.h u y:ℝ)/(u:ℝ)) (l (path ⟨n,by omega⟩).1.1.1.2)) 0
           rw[sub_zero,sub_zero] at h1;have h2:=k2 ⟨n,by omega⟩
           have hsc:(⟨n,by omega⟩:Fin (2*i.R)).succ=⟨n+1,hn⟩:=y7 rfl
           have hcs:(⟨n,by omega⟩:Fin (2*i.R)).castSucc=⟨n,by omega⟩:=y7 rfl
           rw[hsc,hcs] at h2;have h3:=ih (by omega)
           calc _ <=_:=h1
             _ <=2560*i.D*i.Y+(n:ℝ)*(2560*i.D*i.Y):=by exact zb h2 h3
             _ = ((n+1:ℕ):ℝ)*(2560*i.D*i.Y):=by push_cast;ring
     intro t;set w:=l (path t).1.1.1.2
     have h03:Int.gcd w.1 w.2=1:=by{
have cv:=(q4.mp (path t).1.1.2).2.1;have h00:=(q93 kd (path t).1.1.1.2).mpr cv;simpa[w,l,Int.gcd,sub_eq_add_neg,neg_mul] using h00}
     have h0o:(1/16:ℝ)<=jy ((q0f i.h u y:ℝ)/(u:ℝ)) w:=(ht t).1;have vu:jy ((q0f i.h u y:ℝ)/(u:ℝ)) w<=16:=(ht t).2;have he:0< jy ((q0f i.h u y:ℝ)/(u:ℝ)) w:=(by linarith)
     have hw2:|(w.2:ℝ)|<=81920*(i.R:ℝ)*i.D*i.Y:=by{
have hr:|(w.2:ℝ)/jy ((q0f i.h u y:ℝ)/(u:ℝ)) w|<=(t.1:ℝ)*(2560*i.D*i.Y):=u1 t;rw[fu,wi he,vy he] at hr;have dt:(t.1:ℝ)<=2*(i.R:ℝ):=by exact_mod_cast (show t.1<=2*i.R by omega)
have c1:0<=i.D*i.Y:=qs i.D_pos.le i.Y_pos.le;have ja:0<=2560*i.D*i.Y:=(by linarith)
calc |(w.2:ℝ)|
    <= (t.1:ℝ)*(2560*i.D*i.Y)*jy ((q0f i.h u y:ℝ)/(u:ℝ)) w:=hr
  _ <=(2*(i.R:ℝ))*(2560*i.D*i.Y)*16:=ql (q7 dt ja) vu he.le
        (qs (qs (by norm_num) (qf _)) ja)
  _ = 81920*(i.R:ℝ)*i.D*i.Y:=by ring}
     have hw1:|(w.1:ℝ)|<=16+81920*(i.R:ℝ)*i.D*i.Y:=by{
have h1:(w.1:ℝ)=jy ((q0f i.h u y:ℝ)/(u:ℝ)) w-((q0f i.h u y:ℝ)/(u:ℝ))*(w.2:ℝ):=(by unfold jy;ring);rw[h1]
calc _ <=|jy ((q0f i.h u y:ℝ)/(u:ℝ)) w|+|((q0f i.h u y:ℝ)/(u:ℝ))*(w.2:ℝ)|:=abs_sub _ _
  _ <=16+1*|(w.2:ℝ)|:=by{
rw[wi he,gk,vz dq];exact zb vu (q7 b0 (z9 _))}
  _ <=16+81920*(i.R:ℝ)*i.D*i.Y:=by linarith}
     have hwb:16+81920*(i.R:ℝ)*i.D*i.Y<=(q1c i:ℝ):=by{
unfold q1c;push_cast;have hfl:=gb (82000*(i.R:ℝ)*i.D*i.Y);have h0x:0<=(i.R:ℝ)*i.D*i.Y:=(by have:=i.D_pos;have:=i.Y_pos;positivity);linarith}
     unfold ju;simp only[q4,v9,qk]
     have e1 : -(q1c i:ℤ)<=w.1/\w.1<=(q1c i:ℤ):=by{
have : |(w.1:ℝ)|<=(q1c i:ℝ):=hw1.trans hwb;exact ⟨by exact_mod_cast (d5.mp this).1,by exact_mod_cast (d5.mp this).2⟩}
     have e2 : -(q1c i:ℤ)<=w.2/\w.2<=(q1c i:ℤ):=by{
have : |(w.2:ℝ)|<=(q1c i:ℝ):=hw2.trans (by linarith)
exact ⟨by exact_mod_cast (d5.mp this).1,by exact_mod_cast (d5.mp this).2⟩}
     exact ⟨⟨e1,e2⟩,h03⟩
   set Sp:=qa.filter fun path:Fin (2*i.R+1)->i.PhysState=>(path 0).1.1=v/\(path (v5 (2*i.R))).1.1=v/\(∀ t:Fin (2*i.R+1),q10 i lam (path t))/\(∀ j:Fin (2*i.R),(path j.castSucc).1.1.1.1=(path j.succ).1.1.1.1/\Mod8bDynCfg.isSwapPair (path j.castSucc).1.2 (path j.succ).1.2/\i.D<=(Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℝ)/\(Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℝ)<2*i.D/\((Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℕ):ℤ) ∣ q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2)/\(∀ j:Fin (2*i.R),|(q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2:ℝ)|<=10*i.D*i.Y);set Sw:=qa.filter fun W:q1i i=>q3q i W/\(∀ t:Fin (2*i.R+1),((i.cProd (W.2 t):ℕ):ℤ) ∣ (q1o i.h u y (W.1 t).1).1)/\q5p i lam W v/\(∀ j:Fin (2*i.R),|(q21 (W.1 j.castSucc).1 (W.1 j.succ).1:ℝ)|<=10*i.D*i.Y)
   have hL_eq:(∑ path:Fin (2*i.R+1)->i.PhysState,if (path 0).1.1=v/\(path (v5 (2*i.R))).1.1=v/\(∀ t:Fin (2*i.R+1),q10 i lam (path t))/\(∀ j:Fin (2*i.R),(path j.castSucc).1.1.1.1=(path j.succ).1.1.1.1/\Mod8bDynCfg.isSwapPair (path j.castSucc).1.2 (path j.succ).1.2/\i.D<=(Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℝ)/\(Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℝ)<2*i.D/\((Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℕ):ℤ) ∣ q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2) then (i.κ_J:ℂ)*∏ j:Fin (2*i.R),i.TD (path j.castSucc) (path j.succ)*(i.κ_J:ℂ) else 0)=∑ path∈Sp,(i.κ_J:ℂ)*∏ j:Fin (2*i.R),i.TD (path j.castSucc) (path j.succ)*(i.κ_J:ℂ):=by{
rw[wb];refine q6 rfl fun path _=>?_
by_cases h1:(path 0).1.1=v/\(path (v5 (2*i.R))).1.1=v/\(∀ t:Fin (2*i.R+1),q10 i lam (path t))/\(∀ j:Fin (2*i.R),(path j.castSucc).1.1.1.1=(path j.succ).1.1.1.1/\Mod8bDynCfg.isSwapPair (path j.castSucc).1.2 (path j.succ).1.2/\i.D<=(Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℝ)/\(Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℝ)<2*i.D/\((Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℕ):ℤ) ∣ q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2)
. by_cases hu:∀ j:Fin (2*i.R),|(q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2:ℝ)|<=10*i.D*i.Y
  . rw[v8 h1,v8 ⟨h1.1,h1.2.1,h1.2.2.1,h1.2.2.2,hu⟩]
  {
rw[v8 h1,qu (fun h=>hu h.2.2.2.2)];push Not at hu;obtain ⟨j,hj⟩:=hu
have g2:i.TD (path j.castSucc) (path j.succ)=0:=by{
unfold Mod8bDynCfg.TD;rw[v8 (h1.2.2.2 j)];dsimp only;set d:=Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2;have ji:(0:ℝ)<(d:ℝ):=(by exact_mod_cast Mod8bDynCfg.swapSharedD_pos _ _);have c3:(d:ℝ)<2*i.D:=(h1.2.2.2 j).2.2.2.1
have d1:5*i.Y < |(((q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2/(d:ℤ):ℤ):ℝ))|:=by{
obtain ⟨q,hq⟩:=(h1.2.2.2 j).2.2.2.2
have hy:q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2/(d:ℤ)=q:=by
  rw[hq,d7 _ (by exact_mod_cast (Mod8bDynCfg.swapSharedD_pos _ _).ne')]
rw[hy];have d2:(q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2:ℝ)=(d:ℝ)*(q:ℝ):=by exact_mod_cast hq
rw[d2,gk,wi ji] at hj;nlinarith [i.Y_pos]}
have hH0:∀ a b:ℤ,q2k i.b i.A0 i.L i.Y (q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2/(d:ℤ)) a b=0:=fun a b=>by
  unfold q2k;have h5:5<=|((q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2/(d:ℤ):ℤ):ℝ)/i.Y|:=(by rw[fu,wi i.Y_pos,wd i.Y_pos];exact d1.le);rw[i.b.h_zero_five _ h5,fm,zn]
rw[hH0,zk]}
rw[ca (qe j) (by rw[g2,zn]),zk]}
. rw[qu h1,qu (fun h=>h1 ⟨h.1,h.2.1,h.2.2.1,h.2.2.2.1⟩)]}
   have c2:(∑ W:q1i i,if q3q i W/\(∀ t,((i.cProd (W.2 t):ℕ):ℤ) ∣ (q1o i.h u y (W.1 t).1).1)/\q5p i lam W v then (q4m i:ℂ)*q2m i W else 0)=∑ W∈Sw,(q4m i:ℂ)*q2m i W:=by{
rw[wb];refine q6 rfl fun W _=>?_
by_cases h1:q3q i W/\(∀ t,((i.cProd (W.2 t):ℕ):ℤ) ∣ (q1o i.h u y (W.1 t).1).1)/\q5p i lam W v
. by_cases hu:∀ j:Fin (2*i.R),|(q21 (W.1 j.castSucc).1 (W.1 j.succ).1:ℝ)|<=10*i.D*i.Y
  . rw[v8 h1,v8 ⟨h1.1,h1.2.1,h1.2.2,hu⟩]
  {
rw[v8 h1,qu (fun h=>hu h.2.2.2)];push Not at hu;obtain ⟨j,hj⟩:=hu
have hg0:q2b i W j=0:=by{
unfold q2b;dsimp only;set d:=Mod8bDynCfg.swapSharedD (W.2 j.castSucc) (W.2 j.succ);have ji:(0:ℝ)<(d:ℝ):=(by exact_mod_cast Mod8bDynCfg.swapSharedD_pos _ _);have c3:(d:ℝ)<2*i.D:=(h1.1.2.2 j).2.2.1;obtain ⟨q,hq⟩:=(h1.1.2.2 j).2.2.2
have hy:q21 (W.1 j.castSucc).1 (W.1 j.succ).1/(d:ℤ)=q:=by
  rw[hq,d7 _ (by exact_mod_cast (Mod8bDynCfg.swapSharedD_pos _ _).ne')]
have d2:(q21 (W.1 j.castSucc).1 (W.1 j.succ).1:ℝ)=(d:ℝ)*(q:ℝ):=(by exact_mod_cast hq);rw[d2,gk,wi ji] at hj;have h5:5<=|((q21 (W.1 j.castSucc).1 (W.1 j.succ).1/(d:ℤ):ℤ):ℝ)/i.Y|:=(by rw[hy,fu,wi i.Y_pos,wd i.Y_pos];nlinarith [i.Y_pos]);unfold q2k;rw[i.b.h_zero_five _ h5,fm,zn,zk]}
unfold q2m;rw[ca (qe j) hg0,zk]}
. rw[qu h1,qu (fun h=>h1 ⟨h.1,h.2.1,h.2.2.1⟩)]}
   rw[hL_eq,c2]
   refine cu (fun path hpath=>
     let hp:=(q4.mp hpath).2
     (fun t=>⟨l (path t).1.1.1.2,h6 path hp.1 (fun j=>⟨(hp.2.2.2.1 j).1,(hp.2.2.2.1 j).2.2.1,(hp.2.2.2.1 j).2.2.2.1,(hp.2.2.2.1 j).2.2.2.2,hp.2.2.2.2 j⟩) t⟩,fun t=>(path t).1.2)) ?_ ?_ ?_ ?_
   {
intro path hpath;have hp:=(q4.mp hpath).2
have h9:∀ t:Fin (2*i.R+1),(path t).1.1.1.1=v.1.1:=by{
intro t;rcases t with ⟨n,hn⟩
induction n with
| zero=>exact qt (fun x:i.PhysBaseV=>x.1.1) hp.1
| succ n ih=>exact ((hp.2.2.2.1 ⟨n,by omega⟩).1).symm.trans (ih (by omega))}
refine q4.mpr ⟨qe _,⟨?_,?_,fun j=>?_⟩,fun t=>?_,fun t=>?_,fun j=>?_⟩
. apply y3;dsimp only[q13];have hz:h4 (1,0)=(k0,k1):=(by dsimp[h4];simp);rw[hp.1,<-js,<-hz];exact hi (1,0)
. apply y3;dsimp only[q13];have hz:h4 (1,0)=(k0,k1):=(by dsimp[h4];simp);rw[hp.2.1,<-js,<-hz];exact hi (1,0)
. have hg:q21 (l (path j.castSucc).1.1.1.2) (l (path j.succ).1.1.1.2)=q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2:=by
    rw[<-hd,o,o]
  rw[hg];exact (hp.2.2.2.1 j).2
. have ho:q1o i.h u y (l (path t).1.1.1.2)=(path t).1.1.vec:=by
    rw[hf];change q06 i.leftMode i.h v.1.1 (h4 (l (path t).1.1.1.2))=(path t).1.1.vec;rw[o,<-h9 t];rfl
  rw[ho];exact (path t).2
. have ho:q1o i.h u y (l (path t).1.1.1.2)=(path t).1.1.vec:=by
    rw[hf];change q06 i.leftMode i.h v.1.1 (h4 (l (path t).1.1.1.2))=(path t).1.1.vec;rw[o,<-h9 t];rfl
  have jb:=(q4.mp (path t).1.1.2).2;have vt:=h7 _ (by rw[ho];exact jb.2.1) (by rw[ho];exact jb.2.2.1)
  have d3:qb6 i.leftMode i.h (path t).1.1.1.1.1 (path t).1.1.1.2=Int.fract (q1d ((q0f i.h u y:ℝ)/(u:ℝ)) (l (path t).1.1.1.2)):=by{
rw[h9 t];have ha:Int.gcd (l (path t).1.1.1.2).1 (l (path t).1.1.1.2).2=1:=(q4.mp (h6 path hp.1 (fun j=>⟨(hp.2.2.2.1 j).1,(hp.2.2.2.1 j).2.2.1,(hp.2.2.2.1 j).2.2.2.1,(hp.2.2.2.1 j).2.2.2.2,hp.2.2.2.2 j⟩) t)).2
have b4:=qa8 i.leftMode hl hgv.1 h8 hf ha
  (q53 ha) (by linarith [vt.1])
have hga:(k0*(l (path t).1.1.1.2).1+wv*(l (path t).1.1.1.2).2,k1*(l (path t).1.1.1.2).1+a0*(l (path t).1.1.1.2).2)=(path t).1.1.1.2:=o _;rw[hga] at b4;exact b4}
  have vs:=hp.2.2.1 t;unfold q10 at vs;rw[d3,q4o] at vs
  refine ⟨by rw[ho];exact jb.2.1,by rw[ho];exact jb.2.2.1,
    by rw[ho];exact jb.2.2.2.1,by rw[ho];exact jb.2.2.2.2,vs⟩
. have hg:q21 (l (path j.castSucc).1.1.1.2) (l (path j.succ).1.1.1.2)=
      q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2:=by rw[<-hd,o,o]
  rw[hg];exact hp.2.2.2.2 j}
   {
intro p1 hp1 p2 hp2 heq;have h1:=(q4.mp hp1).2;have h2:=(q4.mp hp2).2
have hlam1:∀ t:Fin (2*i.R+1),(p1 t).1.1.1.1=v.1.1:=fun t=>by{
rcases t with ⟨n,hn⟩;induction n with
| zero=>exact qt (fun x:i.PhysBaseV=>x.1.1) h1.1
| succ n ih=>exact ((h1.2.2.2.1 ⟨n,by omega⟩).1).symm.trans (ih (by omega))}
have cs:∀ t:Fin (2*i.R+1),(p2 t).1.1.1.1=v.1.1:=fun t=>by{
rcases t with ⟨n,hn⟩;induction n with
| zero=>exact qt (fun x:i.PhysBaseV=>x.1.1) h2.1
| succ n ih=>exact ((h2.2.2.2.1 ⟨n,by omega⟩).1).symm.trans (ih (by omega))}
funext t;apply y3;apply yk
. apply y3;apply yk
  . rw[hlam1 t,cs t]
  . have hw:=qt (fun x:q1i i=>(x.1 t).1) heq;dsimp only at hw;rw[<-o (p1 t).1.1.1.2,<-o (p2 t).1.1.1.2,hw]
. exact qt (fun x:q1i i=>x.2 t) heq}
   {
intro W hW;have hw:=(q4.mp hW).2
let ug:Fin (2*i.R+1)->i.PhysBaseV:=fun t=>⟨(v.1.1,h4 (W.1 t).1),i.mem_physBaseVFinset_of_box (v.1.1,h4 (W.1 t).1) (by
        have hpr:=(q4.mp (W.1 t).2).2
        simpa[h4,Int.gcd] using (q93 h8 (W.1 t).1).mpr hpr)
    (by rw[<-hf];exact (hw.2.2.1 t).1) (by rw[<-hf];exact (hw.2.2.1 t).2.1)
    (by rw[<-hf];exact (hw.2.2.1 t).2.2.1) (by rw[<-hf];exact (hw.2.2.1 t).2.2.2.1)⟩
let path:Fin (2*i.R+1)->i.PhysState:=fun t=>⟨(ug t,W.2 t),by
                      show ((i.cProd (W.2 t):ℕ):ℤ) ∣ (q06 _ _ _ _).1
                      rw[<-hf];exact hw.2.1 t⟩
refine ⟨path,q4.mpr ⟨qe _,?_,?_,fun t=>?_,fun j=>?_,fun j=>?_⟩,?_⟩
. apply y3;dsimp only[path,ug];refine yk rfl ?_;dsimp only[h4];rw[hw.1.1];dsimp only[q13];simpa using js
. apply y3;dsimp only[path,ug];refine yk rfl ?_;dsimp only[h4];rw[hw.1.2.1];dsimp only[q13];simpa using js
. unfold q10;dsimp only[path,ug];have ha:=(q4.mp (W.1 t).2).2;have vt:=h7 (W.1 t).1 (hw.2.2.1 t).1 (hw.2.2.1 t).2.1
  have b4:=qa8 i.leftMode hl hgv.1 h8 hf ha
    (q53 ha) (by linarith [vt.1])
  rw[b4,q4o];exact (hw.2.2.1 t).2.2.2.2
. dsimp only[path,ug];rw[hd];exact ⟨rfl,hw.1.2.2 j⟩
. dsimp only[path,ug];rw[hd];exact hw.2.2.2 j
. exact yk (funext fun t=>y3 (by dsimp[path,ug];exact hi (W.1 t).1)) rfl}
   {
intro path hpath
have hp:=(q4.mp hpath).2;unfold q4m q2m q2b;push_cast;rw[w8];congr 1;have h05:(1/((i.J_aux:ℂ)+1)^i.k*(1/(i.V_tot:ℂ)))^(2*i.R)=∏ _j:Fin (2*i.R),(1/((i.J_aux:ℂ)+1)^i.k*(1/(i.V_tot:ℂ))):=(by rw[zr,wj,wn]);rw[h05,<-zi];refine vx rfl fun j _=>?_;unfold Mod8bDynCfg.TD;rw[v8 (hp.2.2.2.1 j)];dsimp only
have hg:q21 (l (path j.castSucc).1.1.1.2) (l (path j.succ).1.1.1.2)=
    q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2:=by rw[<-hd,o,o]
rw[hg];push_cast;have f5:(1/(i.κ_J:ℂ))*(i.κ_J:ℂ)=1:=pl bb
calc _ = ((1/(i.κ_J:ℂ))*(i.κ_J:ℂ))*((1/((i.J_aux:ℂ)+1)^i.k*(1/(i.V_tot:ℂ)))*((i.D:ℂ)/(Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℂ)*(jv i.j (Mod8bDynCfg.swapDiffProd (path j.succ).1.2 (path j.castSucc).1.2):ℂ)*(jv i.j (Mod8bDynCfg.swapDiffProd (path j.castSucc).1.2 (path j.succ).1.2):ℂ)*q2k i.b i.A0 i.L i.Y (q21 (path j.castSucc).1.1.1.2 (path j.succ).1.1.1.2/(Mod8bDynCfg.swapSharedD (path j.castSucc).1.2 (path j.succ).1.2:ℤ)) (Mod8bDynCfg.swapDiffProd (path j.succ).1.2 (path j.castSucc).1.2:ℤ)
          (Mod8bDynCfg.swapDiffProd (path j.castSucc).1.2 (path j.succ).1.2:ℤ))):=by ring
  _ = _:=by rw[f5,zf]}
 unfold qbg;push_cast;rw[q6 rfl fun v hv=>w0 v hv];rw[qo];refine q6 rfl fun W _=>?_
 by_cases up:q3q i W
 . rw[v8 up,<-wb,qz,w4,wy];refine qt (_*·) (qt (fun S:Finset i.PhysBaseV=>(S.card:ℂ)) ?_);ext v;simp[up]
 . rw[qu up];exact qx fun v _=>qu (fun h=>up h.1)
private def q24 (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin cfg.k->ℝ) (M0:ℕ) :
  (m:ℕ)->m<=2*cfg.R->(Fin (q0y cfg)->ℕ)->js cfg M0->ℂ
 | 0,_,p,s=>if Function.Injective p then q1m cfg.P (ju cfg) (q13 cfg) s else 0
 | m+1,hm,p,s=>
   let μ:=jz (J:=cfg.J_aux) (M0:=M0) cfg.P (ju cfg);let j:Fin (2*cfg.R):=⟨2*cfg.R-(m+1),by omega⟩
   ∑ u,q1h cfg M0 s u*(μ u:ℂ)*∑ Sset,∑ Iset,∑ v,q1s cfg.P (ju cfg) (q05 cfg G Q lam) Sset Iset u v*(μ v:ℂ)*∑ t,q1h cfg M0 v t*(μ t:ℂ)*
    q24 cfg G Q lam M0 m (by omega) (q0c cfg p j Iset v) t
private lemma qly {S ι P:Type*} [Fintype S] [Fintype ι] [Fintype P]
  (i:P->ℂ) (U:S->S->ℂ) (K:ι->ι->S->S->ℂ) (μ:S->ℝ) (F:P->ι->S->S->ℂ) (s:S) :
  (∑ σ:P,i σ*∑ u:S,U s u*(μ u:ℂ)*∑ Sset:ι,∑ Iset:ι,∑ v:S,K Sset Iset u v*(μ v:ℂ)*∑ t:S,U v t*(μ t:ℂ)*F σ Iset v t)=∑ u:S,U s u*(μ u:ℂ)*∑ Sset:ι,∑ Iset:ι,∑ v:S,K Sset Iset u v*(μ v:ℂ)*∑ t:S,U v t*(μ t:ℂ)*∑ σ:P,i σ*F σ Iset v t:=by
 simp_rw[qd];rw[qo];refine q6 rfl fun u _=>?_;rw[qo];refine q6 rfl fun Sset _=>?_;rw[qo];refine q6 rfl fun Iset _=>?_;rw[qo];refine q6 rfl fun v _=>?_;rw[qo];refine q6 rfl fun t _=>?_;exact q6 rfl fun σ _=>by ring
private lemma qk3 (i:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin i.k->ℝ) (M0:ℕ) :
  ∀ (m:ℕ) (hm:m<=2*i.R) (p:Fin (q0y i)->ℕ) (s:js i M0),(∑ σ:ws (Fin (q0y i)),((Equiv.Perm.sign σ:ℤ):ℂ)*q0j (q0t σ) (fun θs=>q1p i σ m p θs*q16 i G Q lam M0 σ θs m hm s))=q24 i G Q lam M0 m hm p s
 | 0,_,p,s=>by{
simp only[q16,q24];have hcut0:q03 i 0=q0y i:=(by unfold q03 q0y;simp)
have z:∀ σ:ws (Fin (q0y i)),q0j (q0t σ) (fun θs=>q1p i σ 0 p θs*q1m i.P (ju i) (q13 i) s)=q1m i.P (ju i) (q13 i) s*(if ∀ x,p (σ x)=p x then (1:ℂ) else 0):=fun σ=>by
 have h1:∀ θs,q1p i σ 0 p θs=∏ x,qbt (q7j σ θs x) (p x:ℤ):=fun θs=>by
  unfold q1p;rw[hcut0];exact vx (Finset.filter_true_of_mem fun x _=>x.2) fun _ _=>rfl
 simp_rw[h1,wy _ (q1m i.P (ju i) (q13 i) s)];rw[q1y,qae]
simp_rw[z]
have l:(∑ σ,((Equiv.Perm.sign σ:ℤ):ℂ)*(q1m i.P (ju i) (q13 i) s*if ∀ x,p (σ x)=p x then (1:ℂ) else 0))=q1m i.P (ju i) (q13 i) s*((∑ σ∈qa.filter (fun σ:ws (Fin (q0y i))=>∀ x,p (σ x)=p x),(Equiv.Perm.sign σ:ℤ):ℤ):ℂ):=by
 rw[jf,wb,qd];exact q6 rfl fun σ _=>by split_ifs <;> ring
rw[l,qle p];split_ifs <;> simp}
 | m+1,hm,p,s=>by{
let μ:=jz (J:=i.J_aux) (M0:=M0) i.P (ju i);let j:Fin (2*i.R):=⟨2*i.R-(m+1),by omega⟩
have o:∀ σ:ws (Fin (q0y i)),q0j (q0t σ) (fun θs=>q1p i σ (m+1) p θs*q16 i G Q lam M0 σ θs (m+1) hm s)=∑ u,q1h i M0 s u*(μ u:ℂ)*∑ Sset,∑ Iset,∑ v,q1s i.P (ju i) (q05 i G Q lam) Sset Iset u v*(μ v:ℂ)*∑ t,q1h i M0 v t*(μ t:ℂ)*q0j (q0t σ) (fun θs=>q1p i σ m (q0c i p j Iset v) θs*
    q16 i G Q lam M0 σ θs m (by omega) t):=fun σ=>by
 have h0:(fun θs=>q1p i σ (m+1) p θs*q16 i G Q lam M0 σ θs (m+1) hm s)=fun θs=>∑ u,q1h i M0 s u*(μ u:ℂ)*∑ Sset,∑ Iset,∑ v,q1s i.P (ju i) (q05 i G Q lam) Sset Iset u v*(μ v:ℂ)*∑ t,q1h i M0 v t*(μ t:ℂ)*(q1p i σ m (q0c i p j Iset v) θs*
     q16 i G Q lam M0 σ θs m (by omega) t):=funext fun θs=>by
  rw[q8h i G Q lam M0 σ hm s θs,qd];refine q6 rfl fun u _=>?_;rw[<-w8,wy (q1p i σ (m+1) p θs),w8,qd];refine qt (q1h i M0 s u*(μ u:ℂ)*·) ?_;refine q6 rfl fun Sset _=>?_;rw[qd];refine q6 rfl fun Iset _=>?_;rw[qd];refine q6 rfl fun v _=>?_;rw[<-w8,wy (q1p i σ (m+1) p θs),w8,qd];refine qt (q1s i.P (ju i) (q05 i G Q lam) Sset Iset u v*(μ v:ℂ)*·) ?_;exact q6 rfl fun t _=>by rw[<-q8q i σ hm p Iset v θs];ring
 rw[h0]
 have hc:∀ (Iset:Finset (Fin i.k)) (v t:js i M0),Continuous (fun θs=>q1p i σ m (q0c i p j Iset v) θs*
   q16 i G Q lam M0 σ θs m (by omega) t):=fun Iset v t=>
  (q5r i σ m _).mul (q49 i G Q lam M0 σ m (by omega) t)
 rw[q0w qa (q0t σ) _ (fun u _=>q2e _ _ <| q0b qa _ fun Sset _=>q0b qa _ fun Iset _=>q0b qa _ fun v _=>q2e _ _ <| q0b qa _ fun t _=>q2e _ _ (hc Iset v t))]
 refine q6 rfl fun u _=>by{
rw[q1y];congr 1;rw[q0w qa (q0t σ) _ (fun Sset _=>q0b qa _ fun Iset _=>q0b qa _ fun v _=>q2e _ _ <| q0b qa _ fun t _=>q2e _ _ (hc Iset v t))]
refine q6 rfl fun Sset _=>by{
rw[q0w qa (q0t σ) _ (fun Iset _=>q0b qa _ fun v _=>q2e _ _ <| q0b qa _ fun t _=>q2e _ _ (hc Iset v t))]
refine q6 rfl fun Iset _=>by
 rw[q0w qa (q0t σ) _ (fun v _=>q2e _ _ <| q0b qa _ fun t _=>q2e _ _ (hc Iset v t))]
 refine q6 rfl fun v _=>by
  rw[q1y];congr 1;rw[q0w qa (q0t σ) _ (fun t _=>q2e _ _ (hc Iset v t))];exact q6 rfl fun t _=>q1y _ _ _}}
simp_rw[o]
refine (qly (fun σ=>((Equiv.Perm.sign σ:ℤ):ℂ)) (q1h i M0) (q1s i.P (ju i) (q05 i G Q lam)) μ (fun σ Iset v t=>q0j (q0t σ) fun θs=>q1p i σ m (q0c i p j Iset v) θs*
  q16 i G Q lam M0 σ θs m (by omega) t) s).trans ?_
simp only[q24]
refine q6 rfl fun u _=>qt _ <| q6 rfl fun Sset _=>q6 rfl fun Iset _=>q6 rfl fun v _=>qt _ <|
 q6 rfl fun t _=>qt _ (qk3 i G Q lam M0 m (by omega) (q0c i p j Iset v) t)}
private lemma qlx (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin l.k->ℝ) (M0:ℕ) (m:ℕ) (z:m<=2*l.R)
  (p:Fin (q0y l)->ℕ) (o:q19 l) (s:js l M0) :
  q24 l G Q lam M0 m z p (jw o s)=q24 l G Q lam M0 m z p s:=by
 cases m with
 | zero=>
   by_cases hi:Function.Injective p
   . simp only[q24,v8 hi];unfold q1m;exact if_congr (and_congr Iff.rfl (and_congr Iff.rfl (q6f o s))) rfl rfl
   . simp only[q24,qu hi]
 | succ m=>
   let μ:=jz (J:=l.J_aux) (M0:=M0) l.P (ju l)
   let F:js l M0->ℂ:=fun u=>∑ Sset,∑ Iset,∑ v,q1s l.P (ju l) (q05 l G Q lam) Sset Iset u v*(μ v:ℂ)*∑ t,q1h l M0 v t*(μ t:ℂ)*
       q24 l G Q lam M0 m (by omega) (q0c l p ⟨2*l.R-(m+1),by omega⟩ Iset v) t
   have h1:q24 l G Q lam M0 (m+1) z p (jw o s)=q0k μ (q1h l M0) F (jw o s):=
    q6 rfl fun u _=>by ring
   have h2:q24 l G Q lam M0 (m+1) z p s=q0k μ (q1h l M0) F s:=
    q6 rfl fun u _=>by ring
   rw[h1,h2,qa6,qa6];refine qt (((1/(((l.J_aux+1).factorial:ℝ)^l.k):ℝ):ℂ)*·) ?_
   let e:q19 l ≃ q19 l:=
    { toFun:=fun q i=>o i*q i,invFun:=fun q i=>(o i)⁻¹*q i,
      left_inv:=fun q=>funext fun i=>by simp,right_inv:=fun q=>funext fun i=>by simp }
   rw[<-sl e (fun q=>F (jw q s))];exact q6 rfl fun q _=>by rw[qnw];rfl
private lemma qby (i:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin i.k->ℝ) (M0:ℕ) {m:ℕ} (z:m+1<=2*i.R)
  (p:Fin (q0y i)->ℕ) (s:js i M0) :
  let μ:=jz (J:=i.J_aux) (M0:=M0) i.P (ju i);let j:Fin (2*i.R):=⟨2*i.R-(m+1),by omega⟩
  q24 i G Q lam M0 (m+1) z p s=((1/(((i.J_aux+1).factorial:ℝ)^i.k):ℝ):ℂ)*∑ πL:q19 i,∑ Sset,∑ Iset,∑ v,q1s i.P (ju i) (q05 i G Q lam) Sset Iset (jw πL s) v*(μ v:ℂ)*
      q24 i G Q lam M0 m (by omega) (q0c i p j Iset v) v:=by
 intro μ j;have l:(((i.J_aux+1).factorial:ℝ)^i.k:ℝ)≠0:=(n8 (wc (α:=ℝ).mpr (dj _)) i.k).ne'
 have hR:∀ Iset v,(∑ t,q1h i M0 v t*(μ t:ℂ)*
    q24 i G Q lam M0 m (by omega) (q0c i p j Iset v) t)=
    q24 i G Q lam M0 m (by omega) (q0c i p j Iset v) v:=fun Iset v=>by
  have h1:(∑ t,q1h i M0 v t*(μ t:ℂ)*
     q24 i G Q lam M0 m (by omega) (q0c i p j Iset v) t)=
     q0k μ (q1h i M0) (q24 i G Q lam M0 m (by omega) (q0c i p j Iset v)) v:=
    q6 rfl fun t _=>by ring
  rw[h1,qa6];simp_rw[qlx];rw[qz,wj,w4,<-yt,qbi i,<-w8,<-dz];have o:(1/(((i.J_aux+1).factorial:ℝ)^i.k))*(((i.J_aux+1).factorial:ℝ)^i.k)=1:=div_mul_cancel₀ 1 l;rw[o,gl,zf]
 have hL:q24 i G Q lam M0 (m+1) z p s=q0k μ (q1h i M0) (fun u=>∑ Sset,∑ Iset,∑ v,q1s i.P (ju i) (q05 i G Q lam) Sset Iset u v*(μ v:ℂ)*
     q24 i G Q lam M0 m (by omega) (q0c i p j Iset v) v) s:=by
  dsimp only[q24,q0k];refine q6 rfl fun u _=>?_
  trans q1h i M0 s u*(μ u:ℂ)*∑ Sset,∑ Iset,∑ v,q1s i.P (ju i) (q05 i G Q lam) Sset Iset u v*(μ v:ℂ)*
     q24 i G Q lam M0 m (by omega) (q0c i p j Iset v) v
  {
refine qt (q1h i M0 s u*(μ u:ℂ)*·)
 (q6 rfl fun Sset _=>q6 rfl fun Iset _=>q6 rfl fun v _=>qt (q1s i.P (ju i) (q05 i G Q lam) Sset Iset u v*(μ v:ℂ)*·) (hR Iset v))}
  . ring
 rw[hL,qa6]
private lemma qk6 {k M0 m:ℕ} (P:PrimePoolData k) (i:Fin k)
  (hm:m+1<=M0) (z:Fin m->q22 P i) (q:q01 P i) (h0:Fin (q.1+1))
  (v:Finset ℕ) (F:Finset (q22 P i)->ℝ)
  (he:(List.ofFn fun j:Fin m=>(z j).1.1).Nodup)
  (o:∀ j:Fin m,(z j).1≠q)
  (h6:∀ j:Fin m,(z j).1.1 ∉ v) (h5:q.1 ∉ v) :
  (∑ mt:q0s P M0 i,if (List.ofFn fun l:Fin mt.1.1=>(mt.2 l).1.1).Nodup/\(∀ l,(mt.2 l).1.1 ∉ v) then (if h:m+1=mt.1.1 then ((qa.filter fun r:Fin (m+1)=>(mt.2 ⟨r.1,h ▸ r.2⟩).1=q/\(mt.2 ⟨r.1,h ▸ r.2⟩).2.1=h0.1/\∀ j:Fin m,z j=mt.2 ⟨(r.succAbove j).1,h ▸ (r.succAbove j).2⟩).card:ℝ) else 0)*F (qa.image mt.2) else 0)=
  ((m+1:ℕ):ℝ)*F (insert ⟨q,h0⟩ (qa.image z)):=by
 let h3:q22 P i:=⟨q,h0⟩;let insT (r:Fin (m+1)):q0s P M0 i:=⟨⟨m+1,Nat.lt_succ_of_le hm⟩,q7c z r h3⟩
 have h8:Function.Injective insT:=fun a b hab=>by
  by_contra hne;have hv:=congrFun (eq_of_heq (Sigma.mk.inj_iff.mp hab).2) a;rw[q76] at hv;obtain ⟨j,hj⟩:=Fin.exists_succAbove_eq hne;rw[<-hj] at hv;simp only[q7c,Fin.insertNth_apply_succAbove] at hv;exact o j (qt Sigma.fst hv).symm
 have h7:∀ r,qa.image (insT r).2=insert h3 (qa.image z):=fun r=>by{
ext x;simp only[insT,vl,qe,bg,wz];constructor
. rintro ⟨l,rfl⟩;by_cases h4:l=r
  . subst h4;exact Or.inl (q76 _ _ _)
  . obtain ⟨j,rfl⟩:=Fin.exists_succAbove_eq h4;exact Or.inr ⟨j,by simp[q7c,Fin.insertNth_apply_succAbove]⟩
. rintro (rfl | ⟨j,rfl⟩)
  . exact ⟨r,q76 _ _ _⟩
  . exact ⟨r.succAbove j,by simp[q7c,Fin.insertNth_apply_succAbove]⟩}
 have h9:∀ r,(List.ofFn fun l:Fin (insT r).1.1=>((insT r).2 l).1.1).Nodup/\(∀ l,((insT r).2 l).1.1 ∉ v):=fun r=>by{
refine ⟨List.nodup_ofFn.mpr fun a b hab=>?_,fun l=>?_⟩
. by_cases ha:a=r <;> by_cases hb:b=r
  . rw[ha,hb]
  . rw[ha] at hab;obtain ⟨j,hj⟩:=Fin.exists_succAbove_eq hb;rw[<-hj] at hab;have ho:((insT r).2 r).1=q:=(by dsimp[insT];rw[q76]);have hp:((insT r).2 (r.succAbove j)).1=(z j).1:=(by simp[insT,q7c,Fin.insertNth_apply_succAbove]);have hf:q.1=(z j).1.1:=(by rw[<-qt Subtype.val ho,<-qt Subtype.val hp];exact hab);exact cy (y3 hf.symm) (o j)
  . rw[hb] at hab;obtain ⟨j,hj⟩:=Fin.exists_succAbove_eq ha;rw[<-hj] at hab;have ho:((insT r).2 r).1=q:=(by dsimp[insT];rw[q76]);have hp:((insT r).2 (r.succAbove j)).1=(z j).1:=(by simp[insT,q7c,Fin.insertNth_apply_succAbove]);have hf:(z j).1.1=q.1:=(by rw[<-qt Subtype.val ho,<-qt Subtype.val hp];exact hab);exact cy (y3 hf) (o j)
  . obtain ⟨ja,j0⟩:=Fin.exists_succAbove_eq ha;obtain ⟨jb,j1⟩:=Fin.exists_succAbove_eq hb;rw[<-j0,<-j1] at hab ⊢;simp only[insT,q7c,Fin.insertNth_apply_succAbove] at hab;rw[(List.nodup_ofFn.mp he) hab]
. by_cases h4:l=r
  . rw[h4];simpa[insT,q76,h3] using h5
  . obtain ⟨j,hj⟩:=Fin.exists_succAbove_eq h4;rw[<-hj];simpa[insT,q7c,Fin.insertNth_apply_succAbove] using h6 j}
 have hl:∀ r:Fin (m+1),(qa.filter fun r':Fin (m+1)=>((insT r).2 r').1=q/\((insT r).2 r').2.1=h0.1/\∀ j:Fin m,z j=(insT r).2 (r'.succAbove j)).card=1:=fun r=>by{
have hn:(qa.filter fun r':Fin (m+1)=>((insT r).2 r').1=q/\((insT r).2 r').2.1=h0.1/\∀ j:Fin m,z j=(insT r).2 (r'.succAbove j))={r}:=by
  ext r';simp only[q4,qe,bg,zl];refine ⟨fun h=>?_,fun h=>by subst h;exact ⟨by dsimp only[insT];rw[q76],by dsimp only[insT];rw[q76],fun j=>by simp[insT,q7c,Fin.insertNth_apply_succAbove]⟩⟩
  by_contra hne;obtain ⟨j,hj⟩:=Fin.exists_succAbove_eq hne;rw[<-hj] at h;exact o j (by simpa[insT,q7c,Fin.insertNth_apply_succAbove] using h.1)
rw[hn,x6]}
 have hq:∀ mt:q0s P M0 i,mt ∉ qa.image insT->∀ h:m+1=mt.1.1,(qa.filter fun r:Fin (m+1)=>(mt.2 ⟨r.1,h ▸ r.2⟩).1=q/\(mt.2 ⟨r.1,h ▸ r.2⟩).2.1=h0.1/\∀ j:Fin m,z j=mt.2 ⟨(r.succAbove j).1,h ▸ (r.succAbove j).2⟩)=∅:=fun mt hnot h=>by{
rw[bs];intro r hr;have h1:=(q4.mp hr).2;apply hnot;refine vl.mpr ⟨r,qe _,?_⟩;have hi:(insT r).1=mt.1:=y7 h;rcases mt with ⟨len,f⟩;dsimp only at hi h h1 ⊢;subst hi;refine Sigma.ext rfl (heq_of_eq (funext fun l=>?_));dsimp only[insT]
by_cases h4:l=r
. rw[h4,q76];rcases hfl:f r with ⟨pf,ℓf⟩;rw[hfl] at h1;dsimp only at h1
  rcases h1 with ⟨rfl,hℓ,_⟩;exact Sigma.ext rfl (heq_of_eq (y7 hℓ.symm))
. obtain ⟨j,hj⟩:=Fin.exists_succAbove_eq h4;rw[<-hj];simp only[q7c,Fin.insertNth_apply_succAbove];exact (h1.2.2 j).trans (qt f (y7 rfl))}
 rw[<-bj (Finset.subset_univ (qa.image insT)) (fun mt _ hnot=>by
  by_cases h1:(List.ofFn fun l:Fin mt.1.1=>(mt.2 l).1.1).Nodup/\(∀ l,(mt.2 l).1.1 ∉ v)
  {
rw[v8 h1];by_cases h2:m+1=mt.1.1
. rw[dc h2,hq mt hnot h2,cr];simp
. rw[ll h2,zn]}
  . rw[qu h1])]
 rw[ba (fun a _ b _ h=>h8 h)]
 have ht:∀ r:Fin (m+1),(if (List.ofFn fun l:Fin (insT r).1.1=>((insT r).2 l).1.1).Nodup/\(∀ l,((insT r).2 l).1.1 ∉ v) then (if h:m+1=(insT r).1.1 then ((qa.filter fun r':Fin (m+1)=>((insT r).2 ⟨r'.1,h ▸ r'.2⟩).1=q/\((insT r).2 ⟨r'.1,h ▸ r'.2⟩).2.1=h0.1/\∀ j:Fin m,z j=(insT r).2 ⟨(r'.succAbove j).1,h ▸ (r'.succAbove j).2⟩).card:ℝ) else 0)*F (qa.image (insT r).2) else 0)=F (insert h3 (qa.image z)):=fun r=>by
  rw[v8 (h9 r),dc rfl,hl r,h7 r];simp
 simp_rw[ht,qz,wj,wn,w4];rfl
private lemma qfg {k M0:ℕ} (P:PrimePoolData k) (i:Fin k)
   (vc va:Bool) (o:q0s P M0 i)
   (q p':q01 P i) (h6:Fin (q.1+1)) (z:Fin (p'.1+1))
   (v:Finset ℕ) (F:Finset (q22 P i)->ℝ)
   (hn:(List.ofFn fun l:Fin o.1.1=>(o.2 l).1.1).Nodup)
   (hv:∀ l:Fin o.1.1,(o.2 l).1≠q)
   (h7:∀ l:Fin o.1.1,(o.2 l).1≠p'->(o.2 l).1.1 ∉ v)
   (ht:q.1 ∉ v) (hq:p'.1∈v) (jb:o.1.1+1<=M0) :
   let denom:ℝ:=q00 P i q.1*(1/((o.1.1).factorial:ℝ))*∏ l:Fin o.1.1,q00 P i (o.2 l).1.1;let B:Finset (q22 P i):=qa.image o.2
   (∑ mt:q0s P M0 i,if (List.ofFn fun l:Fin mt.1.1=>(mt.2 l).1.1).Nodup/\(∀ l,(mt.2 l).1.1 ∉ v) then (q09 P i vc va o mt q p' h6.1 z.1/denom)*F (qa.image mt.2) else 0)=
     match vc,va with
     | false,false=>if ∀ l:Fin o.1.1,(o.2 l).1≠p' then q00 P i p'.1*F B else 0
     | true,false=>if ∀ l:Fin o.1.1,(o.2 l).1≠p' then q00 P i p'.1*F (insert ⟨q,h6⟩ B) else 0
     | false,true=>if (⟨p',z⟩:q22 P i)∈B then (1/P.V i)*F (B.erase ⟨p',z⟩) else 0
     | true,true=>if (⟨p',z⟩:q22 P i)∈B then (1/P.V i)*F (insert ⟨q,h6⟩ (B.erase ⟨p',z⟩)) else 0:=by
 intro denom B;have h4:Function.Injective (fun l:Fin o.1.1=>(o.2 l).1):=fun a b h=>(List.nodup_ofFn.mp hn) (qt Subtype.val h);have hd:Function.Injective o.2:=fun a b h=>h4 (qt Sigma.fst h);have k0:P.V i≠0:=(P.V_pos i).ne';have u1:q00 P i p'.1≠0:=(q1e P i _).ne';have j0:q00 P i q.1≠0:=(q1e P i _).ne';have hy:((o.1.1).factorial:ℝ)≠0:=by exact_mod_cast (dj _).ne'
 have hz:(∏ l:Fin o.1.1,q00 P i (o.2 l).1.1)≠0:=(vp fun _ _=>q1e P i _).ne'
 cases vc <;> cases va
 {
simp only[q09]
rw[yo o (fun mt _ hne=>by rw[qu (Ne.symm hne)];split_ifs <;> simp) (fun h=>cy (qe _) h),v8 rfl]
have ug:(∀ l,(o.2 l).1.1 ∉ v)<->(∀ l,(o.2 l).1≠p'):=⟨fun h l he=>h l (he ▸ hq),fun h l=>h7 l (h l)⟩
by_cases hw:∀ l,(o.2 l).1≠p'
. rw[v8 ⟨hn,ug.mpr hw⟩,v8 hw];dsimp only[denom];field_simp [j0,hy,hz];ring
. rw[qu (fun h=>hw (ug.mp h.2)),qu hw]}
 {
simp only[q09]
by_cases hi:(⟨p',z⟩:q22 P i)∈B
. rw[v8 hi];obtain ⟨r0,_,hg⟩:=vl.mp hi
  have ho:0< o.1.1:=z6 (fun h0=>by have:=r0.2;omega)
  let m:=o.1.1-1;have hm:m+1=o.1.1:=c5 ho;let h3:Fin (m+1):=⟨r0.1,hm.symm ▸ r0.2⟩;let hp:q0s P M0 i:=⟨⟨m,by omega⟩,fun j=>o.2 ⟨(h3.succAbove j).1,hm ▸ (h3.succAbove j).2⟩⟩
  have ji:qa.image hp.2=B.erase ⟨p',z⟩:=by{
ext x;simp only[B,vl,qe,bg,gq,hp]
refine ⟨fun ⟨j,hj⟩=>⟨fun h=>Fin.succAbove_ne h3 j (y7 (by simpa[h3] using qt Fin.val (hd (hj.trans (h.trans hg.symm))))),⟨_,hj⟩⟩,
  fun ⟨hne,⟨l,hl⟩⟩=>by
   subst hl;obtain ⟨j,hj⟩:=Fin.exists_succAbove_eq (show (⟨l.1,hm.symm ▸ l.2⟩:Fin (m+1))≠h3 from fun h=>hne (by rw[show l=r0 from y7 (by simpa[h3] using qt Fin.val h),hg]))
   exact ⟨j,qt o.2 (y7 (by simpa using qt Fin.val hj))⟩⟩}
  have kd:(List.ofFn fun l:Fin hp.1.1=>(hp.2 l).1.1).Nodup/\(∀ l,(hp.2 l).1.1 ∉ v):=
    ⟨List.nodup_ofFn.mpr fun a b h=>Fin.succAbove_right_injective (y7 (by simpa using qt Fin.val ((List.nodup_ofFn.mp hn) h))),
     fun l=>h7 _ fun he=>Fin.succAbove_ne h3 l (y7 (by simpa[h3] using qt Fin.val (h4 (he.trans (qt Sigma.fst hg).symm))))⟩
  have v3:∀ mt:q0s P M0 i,mt≠hp->∀ h:mt.1.1+1=o.1.1,(qa.filter fun r:Fin (mt.1.1+1)=>(o.2 ⟨r.1,h ▸ r.2⟩).1=p'/\(o.2 ⟨r.1,h ▸ r.2⟩).2.1=z.1/\∀ j,mt.2 j=o.2 ⟨(r.succAbove j).1,h ▸ (r.succAbove j).2⟩)=∅:=fun mt hne h=>by{
rw[bs];intro r hr;have h1:=(q4.mp hr).2;have vs:(⟨r.1,h ▸ r.2⟩:Fin o.1.1)=r0:=h4 (h1.1.trans (qt Sigma.fst hg).symm);apply hne;have h5:mt.1=hp.1:=y7 (by dsimp[hp,m];omega);rcases mt with ⟨_,f⟩;dsimp only at h5 h h1 ⊢
subst h5;refine Sigma.ext rfl (heq_of_eq (funext fun j=>?_));dsimp only[hp];rw[h1.2.2 j];refine qt o.2 (y7 ?_);have v1:r=h3:=y7 (by simpa[h3] using qt Fin.val vs)
simp[v1]}
  rw[yo hp (fun mt _ hne=>by
    by_cases h1:(List.ofFn fun l:Fin mt.1.1=>(mt.2 l).1.1).Nodup/\(∀ l,(mt.2 l).1.1 ∉ v)
    {
rw[v8 h1];by_cases h2:mt.1.1+1=o.1.1
. rw[dc h2,v3 mt hne h2,cr];simp
. rw[ll h2];simp}
    . rw[qu h1])
    (fun h=>cy (qe _) h),v8 kd,dc hm,ji]
  have up:(qa.filter fun r:Fin (m+1)=>(o.2 ⟨r.1,hm ▸ r.2⟩).1=p'/\(o.2 ⟨r.1,hm ▸ r.2⟩).2.1=z.1/\∀ j,hp.2 j=o.2 ⟨(r.succAbove j).1,hm ▸ (r.succAbove j).2⟩).card=1:=by{
have hf:(qa.filter fun r:Fin (m+1)=>(o.2 ⟨r.1,hm ▸ r.2⟩).1=p'/\(o.2 ⟨r.1,hm ▸ r.2⟩).2.1=z.1/\∀ j,hp.2 j=o.2 ⟨(r.succAbove j).1,hm ▸ (r.succAbove j).2⟩)={h3}:=by{
ext r;simp only[q4,qe,bg,zl]
exact ⟨fun h=>y7 (by simpa[h3] using qt Fin.val (h4 (h.1.trans (qt Sigma.fst hg).symm))),
 by rintro rfl;exact ⟨qt Sigma.fst hg,qt (fun x:q22 P i=>x.2.1) hg,fun _=>rfl⟩⟩}
rw[hf,x6]}
  have j1:(∏ l:Fin o.1.1,q00 P i (o.2 l).1.1)=q00 P i p'.1*∏ j:Fin m,q00 P i (hp.2 j).1.1:=by
    let e:Fin (m+1) ≃ Fin o.1.1:=finCongr hm;rw[<-ue e,aw _ h3];rw[show (o.2 (e h3)).1.1=p'.1 from qt (fun x:q22 P i=>x.1.1) hg];rfl
  rw[up,show ((m+1).factorial:ℝ)=((o.1.1).factorial:ℝ) from by exact_mod_cast qt wa hm]
  dsimp only[denom];rw[j1,b8,wh];have u2:(∏ j:Fin m,q00 P i (hp.2 j).1.1)≠0:=(vp fun _ _=>q1e P i _).ne';field_simp [u1,j0,hy,u2,k0];rfl
. rw[qu hi];refine qx fun mt _=>?_;split_ifs with _ h5
  {
have he:(qa.filter fun r:Fin (mt.1.1+1)=>(o.2 ⟨r.1,h5 ▸ r.2⟩).1=p'/\(o.2 ⟨r.1,h5 ▸ r.2⟩).2.1=z.1/\∀ j,mt.2 j=o.2 ⟨(r.succAbove j).1,h5 ▸ (r.succAbove j).2⟩)=∅:=by{
rw[bs];intro r hr;have h1:=(q4.mp hr).2;apply hi;refine vl.mpr ⟨⟨r.1,h5 ▸ r.2⟩,qe _,?_⟩
rcases hmr:o.2 ⟨r.1,h5 ▸ r.2⟩ with ⟨pr,ℓr⟩;rw[hmr] at h1;dsimp only at h1
rcases h1 with ⟨rfl,hℓ,_⟩;exact Sigma.ext rfl (heq_of_eq (y7 hℓ))}
rw[he,cr];simp}
  . simp
  . rfl}
 {
simp only[q09]
by_cases hw:∀ l:Fin o.1.1,(o.2 l).1≠p'
. rw[v8 hw]
  have k1:=qk6 P i jb o.2 q h6 v F hn hv (fun l=>h7 l (hw l)) ht;have vi:((o.1.1+1).factorial:ℝ)=((o.1.1+1:ℕ):ℝ)*((o.1.1).factorial:ℝ):=(by exact_mod_cast Nat.factorial_succ _);have j2:((o.1.1+1:ℕ):ℝ)≠0:=(by positivity)
  have ja:(∑ mt:q0s P M0 i,if (List.ofFn fun l:Fin mt.1.1=>(mt.2 l).1.1).Nodup/\(∀ l,(mt.2 l).1.1 ∉ v) then (if h:o.1.1+1=mt.1.1 then ((qa.filter fun r:Fin (o.1.1+1)=>(mt.2 ⟨r.1,h ▸ r.2⟩).1=q/\(mt.2 ⟨r.1,h ▸ r.2⟩).2.1=h6.1/\∀ j,o.2 j=mt.2 ⟨(r.succAbove j).1,h ▸ (r.succAbove j).2⟩).card:ℝ)*q00 P i q.1*q00 P i p'.1*(1/((o.1.1+1).factorial:ℝ))*(∏ l:Fin o.1.1,q00 P i (o.2 l).1.1) else 0)/denom*F (qa.image mt.2) else 0)=(q00 P i p'.1/((o.1.1+1:ℕ):ℝ))*∑ mt:q0s P M0 i,if (List.ofFn fun l:Fin mt.1.1=>(mt.2 l).1.1).Nodup/\(∀ l,(mt.2 l).1.1 ∉ v) then (if h:o.1.1+1=mt.1.1 then ((qa.filter fun r:Fin (o.1.1+1)=>(mt.2 ⟨r.1,h ▸ r.2⟩).1=q/\(mt.2 ⟨r.1,h ▸ r.2⟩).2.1=h6.1/\∀ j,o.2 j=mt.2 ⟨(r.succAbove j).1,h ▸ (r.succAbove j).2⟩).card:ℝ) else 0)*F (qa.image mt.2) else 0:=by{
rw[qd];refine q6 rfl fun mt _=>?_;split_ifs with _ h
. dsimp only[denom];rw[vi];field_simp [j2,hy,j0,hz]
. ring
. ring}
  rw[ja,k1];field_simp [j2];ring
. rw[qu hw];push Not at hw;obtain ⟨l0,vt⟩:=hw;refine qx fun mt _=>?_;split_ifs with hok h5
  {
have he:(qa.filter fun r:Fin (o.1.1+1)=>(mt.2 ⟨r.1,h5 ▸ r.2⟩).1=q/\(mt.2 ⟨r.1,h5 ▸ r.2⟩).2.1=h6.1/\∀ j,o.2 j=mt.2 ⟨(r.succAbove j).1,h5 ▸ (r.succAbove j).2⟩)=∅:=by
  rw[bs];intro r hr;exact hok.2 ⟨(r.succAbove l0).1,h5 ▸ (r.succAbove l0).2⟩ (by rw[<-(q4.mp hr).2.2.2 l0,vt];exact hq)
rw[he,cr];simp}
  . simp
  . rfl}
 {
simp only[q09]
by_cases hi:(⟨p',z⟩:q22 P i)∈B
. rw[v8 hi];obtain ⟨r0,_,hg⟩:=vl.mp hi
  have ho:0< o.1.1:=z6 (fun h0=>by have:=r0.2;omega)
  let m:=o.1.1-1;have hm:m+1=o.1.1:=c5 ho;let h3:Fin (m+1):=⟨r0.1,hm.symm ▸ r0.2⟩;let jt:Fin m->q22 P i:=fun j=>o.2 ⟨(h3.succAbove j).1,hm ▸ (h3.succAbove j).2⟩
  have js:qa.image jt=B.erase ⟨p',z⟩:=by{
ext x;simp only[jt,B,vl,qe,bg,gq]
refine ⟨fun ⟨j,hj⟩=>⟨fun h=>Fin.succAbove_ne h3 j (y7 (by simpa[h3] using qt Fin.val (hd (hj.trans (h.trans hg.symm))))),⟨_,hj⟩⟩,
  fun ⟨hne,⟨l,hl⟩⟩=>by
   subst hl;obtain ⟨j,hj⟩:=Fin.exists_succAbove_eq (show (⟨l.1,hm.symm ▸ l.2⟩:Fin (m+1))≠h3 from fun h=>hne (by rw[show l=r0 from y7 (by simpa[h3] using qt Fin.val h),hg]))
   exact ⟨j,qt o.2 (y7 (by simpa using qt Fin.val hj))⟩⟩}
  have k1:=qk6 P i (by omega:m+1<=M0) jt q h6 v F
    (List.nodup_ofFn.mpr fun a b h=>Fin.succAbove_right_injective (y7 (by simpa using qt Fin.val ((List.nodup_ofFn.mp hn) h))))
    (fun j=>hv _)
    (fun j=>h7 _ fun he=>Fin.succAbove_ne h3 j (y7 (by simpa[h3] using qt Fin.val (h4 (he.trans (qt Sigma.fst hg).symm)))))
    ht
  have j2:((m+1:ℕ):ℝ)≠0:=by positivity
  have k2:∀ (mt:q0s P M0 i) (h:o.1.1=mt.1.1/\0< o.1.1),(qa.filter fun rp:Fin (m+1) × Fin (m+1)=>(o.2 ⟨rp.1.1,hm ▸ rp.1.2⟩).1=p'/\(o.2 ⟨rp.1.1,hm ▸ rp.1.2⟩).2.1=z.1/\(mt.2 ⟨rp.2.1,(hm.trans h.1) ▸ rp.2.2⟩).1=q/\(mt.2 ⟨rp.2.1,(hm.trans h.1) ▸ rp.2.2⟩).2.1=h6.1/\∀ j:Fin m,o.2 ⟨(rp.1.succAbove j).1,hm ▸ (rp.1.succAbove j).2⟩=mt.2 ⟨(rp.2.succAbove j).1,(hm.trans h.1) ▸ (rp.2.succAbove j).2⟩).card=(qa.filter fun r:Fin (m+1)=>(mt.2 ⟨r.1,(hm.trans h.1) ▸ r.2⟩).1=q/\(mt.2 ⟨r.1,(hm.trans h.1) ▸ r.2⟩).2.1=h6.1/\∀ j:Fin m,jt j=mt.2 ⟨(r.succAbove j).1,(hm.trans h.1) ▸ (r.succAbove j).2⟩).card:=fun mt h=>cz (fun rp _=>rp.2)
      (fun rp hrp=>by
       have h1:=(q4.mp hrp).2;have vu:rp.1=h3:=y7 (by simpa[h3] using qt Fin.val (h4 (h1.1.trans (qt Sigma.fst hg).symm)))
       exact q4.mpr ⟨qe _,h1.2.2.1,h1.2.2.2.1,fun j=>by simpa[jt,vu] using h1.2.2.2.2 j⟩)
      (fun a ha b hb heq=>by
       have h1:=(q4.mp ha).2;have h2:=(q4.mp hb).2
       exact yk (y7 (by simpa using qt Fin.val (h4 (h1.1.trans h2.1.symm)))) heq)
      (fun r hr=>⟨(h3,r),q4.mpr ⟨qe _,qt Sigma.fst hg,qt (fun x:q22 P i=>x.2.1) hg,(q4.mp hr).2⟩,rfl⟩)
  have ja:(∑ mt:q0s P M0 i,if (List.ofFn fun l:Fin mt.1.1=>(mt.2 l).1.1).Nodup/\(∀ l,(mt.2 l).1.1 ∉ v) then (if h:o.1.1=mt.1.1/\0< o.1.1 then (1/P.V i)*((qa.filter fun rp:Fin (m+1) × Fin (m+1)=>(o.2 ⟨rp.1.1,hm ▸ rp.1.2⟩).1=p'/\(o.2 ⟨rp.1.1,hm ▸ rp.1.2⟩).2.1=z.1/\(mt.2 ⟨rp.2.1,(hm.trans h.1) ▸ rp.2.2⟩).1=q/\(mt.2 ⟨rp.2.1,(hm.trans h.1) ▸ rp.2.2⟩).2.1=h6.1/\∀ j:Fin m,o.2 ⟨(rp.1.succAbove j).1,hm ▸ (rp.1.succAbove j).2⟩=mt.2 ⟨(rp.2.succAbove j).1,(hm.trans h.1) ▸ (rp.2.succAbove j).2⟩).card:ℝ)*q00 P i q.1*q00 P i p'.1*(1/(((m+1).factorial:ℝ)*((m+1:ℕ):ℝ)))*(∏ l:Fin o.1.1,q00 P i (o.2 l).1.1)/q00 P i p'.1 else 0)/denom*F (qa.image mt.2) else 0)=((1/P.V i)/((m+1:ℕ):ℝ))*∑ mt:q0s P M0 i,if (List.ofFn fun l:Fin mt.1.1=>(mt.2 l).1.1).Nodup/\(∀ l,(mt.2 l).1.1 ∉ v) then (if h:m+1=mt.1.1 then ((qa.filter fun r:Fin (m+1)=>(mt.2 ⟨r.1,h ▸ r.2⟩).1=q/\(mt.2 ⟨r.1,h ▸ r.2⟩).2.1=h6.1/\∀ j:Fin m,jt j=mt.2 ⟨(r.succAbove j).1,h ▸ (r.succAbove j).2⟩).card:ℝ) else 0)*F (qa.image mt.2) else 0:=by{
rw[qd];refine q6 rfl fun mt _=>?_
split_ifs with _ h1 h2 h2
. rw[k2 mt h1,show ((m+1).factorial:ℝ)=((o.1.1).factorial:ℝ) from by exact_mod_cast qt wa hm]
  dsimp only[denom];field_simp [j2,hy,u1,j0,hz,k0]
. exact cy (hm.trans h1.1) h2
. exact cy ⟨hm.symm.trans h2,ho⟩ h1
. ring
. ring}
  rw[ja,k1,js];field_simp [j2,k0]
. rw[qu hi];refine qx fun mt _=>?_;split_ifs with _ h5
  {
have he:(qa.filter fun rp:Fin (o.1.1-1+1) × Fin (o.1.1-1+1)=>
   (o.2 ⟨rp.1.1,by have:=rp.1.2;omega⟩).1=p'/\
   (o.2 ⟨rp.1.1,by have:=rp.1.2;omega⟩).2.1=z.1/\
   (mt.2 ⟨rp.2.1,by have:=rp.2.2;omega⟩).1=q/\
   (mt.2 ⟨rp.2.1,by have:=rp.2.2;omega⟩).2.1=h6.1/\
   ∀ j:Fin (o.1.1-1),o.2 ⟨(rp.1.succAbove j).1,by have:=(rp.1.succAbove j).2;omega⟩=
    mt.2 ⟨(rp.2.succAbove j).1,by have:=(rp.2.succAbove j).2;omega⟩)=∅:=by
  rw[bs];intro rp hrp;have h1:=(q4.mp hrp).2;apply hi;refine vl.mpr ⟨⟨rp.1.1,by have:=rp.1.2;omega⟩,qe _,?_⟩
  rcases hmr:o.2 ⟨rp.1.1,by have:=rp.1.2;omega⟩ with ⟨pr,ℓr⟩;rw[hmr] at h1;dsimp only at h1
  rcases h1 with ⟨rfl,hℓ,_⟩;exact Sigma.ext rfl (heq_of_eq (y7 hℓ))
rw[he,cr];simp}
  . simp
  . rfl}
private def q0n {k R:ℕ} (P:PrimePoolData k) (i:Fin k)
  (w:Fin (2*R+1)->ℤ × ℤ) (A:Fin (2*R+1)->Finset ℕ)
  (qArr pArr:Fin (2*R)->q01 P i) :
  (m:ℕ)->m<=2*R->Finset ℕ->Finset (q22 P i)->ℝ
 | 0,_,_,B=>if B=∅ then 1 else 0
 | m+1,hm,seen,B=>
   let t:Fin (2*R):=⟨2*R-(m+1),by omega⟩
   let q:=qArr t;let p':=pArr t;let qPair:q22 P i:=⟨q,q04 q.1 (w t.castSucc)⟩;let pPair:q22 P i:=⟨p',q04 p'.1 (w t.succ)⟩
   if p'.1∈seen then if pPair∈B then
     (1/P.V i)*(q0n P i w A qArr pArr m (by omega) seen (B.erase pPair)+
      q0n P i w A qArr pArr m (by omega) seen (insert qPair (B.erase pPair)))
    else 0
   else
    q00 P i p'.1*(q0n P i w A qArr pArr m (by omega) (insert p'.1 seen) B+
     q0n P i w A qArr pArr m (by omega) (insert p'.1 seen) (insert qPair B))
private def q52 {k R:ℕ} (P:PrimePoolData k) (i:Fin k)
  (w:Fin (2*R+1)->ℤ × ℤ) (A:Fin (2*R+1)->Finset ℕ)
  (t0:ℕ) (ht0:t0<=2*R) (seen:Finset ℕ) (B:Finset (q22 P i)):Prop:=
 (∀ p:q01 P i,(∃ ℓ:Fin (p.1+1),(⟨p,ℓ⟩:q22 P i)∈B)<->
  (p.1∈seen/\p.1 ∉ A ⟨t0,by omega⟩/\∃ r:Fin (2*R+1),t0< r.1/\p.1∈A r))/\
 (∀ x∈B,∀ r:Fin (2*R+1),t0< r.1->x.1.1∈A r->q04 x.1.1 (w r)=x.2)/\
 (∀ r1 r2:Fin (2*R+1),t0<=r1.1->r1.1<=r2.1->∀ p∈A r1,p∈A r2->q04 p (w r1)=q04 p (w r2))
private lemma qmh {k R:ℕ} (P:PrimePoolData k) (i:Fin k)
   (w:Fin (2*R+1)->ℤ × ℤ) (A:Fin (2*R+1)->Finset ℕ)
   (q p':q01 P i) (t:Fin (2*R)) (h6:Finset ℕ) (B:Finset (q22 P i))
   (h8:A t.castSucc \ A t.succ={q.1}) (hj:A t.succ \ A t.castSucc={p'.1})
   (hy:∀ p∈A t.castSucc∩A t.succ,q04 p (w t.castSucc)=q04 p (w t.succ))
   (hg:q.1∈h6) (v:∀ x∈B,x.1.1∈h6/\x.1.1 ∉ A t.castSucc)
   (hf:∀ x∈B,∀ y∈B,x.1=y.1->x=y)
   (jb:p'.1∈h6->(⟨p',q04 p'.1 (w t.succ)⟩:q22 P i)∈B) :
   let qPair:q22 P i:=⟨q,q04 q.1 (w t.castSucc)⟩;let pPair:q22 P i:=⟨p',q04 p'.1 (w t.succ)⟩;let Bbase:=if p'.1∈h6 then B.erase pPair else B;let seen1:=insert p'.1 h6;let willRet:Prop:=∃ r:Fin (2*R+1),t.1+1< r.1/\q.1∈A r
   (q52 P i w A t.1 t.2.le h6 B<->(q52 P i w A (t.1+1) t.2 seen1 Bbase/\¬ willRet)\/(q52 P i w A (t.1+1) t.2 seen1 (insert qPair Bbase)/\willRet))/\
   (q52 P i w A (t.1+1) t.2 seen1 Bbase->¬ willRet)/\
   (q52 P i w A (t.1+1) t.2 seen1 (insert qPair Bbase)->willRet):=by
 intro qPair pPair Bbase seen1 willRet;have hv:=zg.mp (by rw[h8];exact g9 _)
 have j0:=zg.mp (by rw[hj];exact g9 _)
 have hu:∀ x∈B,x.1≠q:=fun x hx he=>(v x hx).2 (he ▸ hv.1)
 have l:∀ x,x∈Bbase<->x∈B/\x.1≠p':=fun x=>by{
dsimp only[Bbase];split_ifs with hps
. simp only[gq];exact ⟨fun ⟨hne,hx⟩=>⟨hx,fun he=>hne (hf x hx pPair (jb hps) he)⟩,fun ⟨hx,hne⟩=>⟨fun he=>hne (qt Sigma.fst he),hx⟩⟩
. exact ⟨fun hx=>⟨hx,fun he=>hps (he ▸ (v x hx).1)⟩,fun ⟨hx,_⟩=>hx⟩}
 have h4:∀ z,z ∉ A t.castSucc->z≠p'.1->z ∉ A t.succ:=fun z h0 hne ha=>
   hne (by have:=zg.mpr ⟨ha,h0⟩;rw[hj,zl] at this;exact this)
 have hm:∀ z,z ∉ A t.succ->z≠q.1->z ∉ A t.castSucc:=fun z h1 hne ha=>
   hne (by have:=zg.mpr ⟨ha,h1⟩;rw[h8,zl] at this;exact this)
 have hd:q52 P i w A (t.1+1) t.2 seen1 Bbase->¬ willRet:=fun h hwr=>by
   obtain ⟨h5,o⟩:=(h.1 q).mpr ⟨qv hg,hv.2,hwr⟩;exact hu ⟨q,h5⟩ ((l _).mp o).1 rfl
 have hz:q52 P i w A (t.1+1) t.2 seen1 (insert qPair Bbase)->willRet:=fun h=>((h.1 q).mp ⟨q04 q.1 (w t.castSucc),vo _ _⟩).2.2;refine ⟨⟨?_,?_⟩,hd,hz⟩
 {
rintro ⟨hm0,hl0,ha0⟩
have hn:∀ (insQ:Bool),(insQ=true<->willRet)->q52 P i w A (t.1+1) t.2 seen1 (if insQ then insert qPair Bbase else Bbase):=fun insQ hins=>by{
refine ⟨fun p=>?_,fun x hx r hr hpA=>?_,fun r1 r2 h1 h2=>ha0 r1 r2 (by omega) h2⟩
. constructor
  {
rintro ⟨h5,o⟩
by_cases hq:insQ=true/\(⟨p,h5⟩:q22 P i)=qPair
. rcases Sigma.mk.inj_iff.mp hq.2 with ⟨rfl,_⟩
  exact ⟨qv hg,hv.2,hins.mp hq.1⟩
. have h3:(⟨p,h5⟩:q22 P i)∈Bbase:=by
    split_ifs at o with hi
    . exact (wz.mp o).resolve_left fun h=>hq ⟨hi,h⟩
    . exact o
  obtain ⟨k2,hne_p⟩:=(l _).mp h3;obtain ⟨h1,h2,r,hr,h9⟩:=(hm0 p).mp ⟨h5,k2⟩;have hb:p.1 ∉ A t.succ:=h4 p.1 h2 (fun he=>hne_p (y3 he));have h7:t.1+1< r.1:=by by_contra hle;exact hb ((show r=t.succ from y7 (by dsimp[mf];omega)) ▸ h9)
  exact ⟨qv h1,hb,⟨r,h7,h9⟩⟩}
  {
rintro ⟨h1,h2,r,hr,h9⟩;have hne_p:p.1≠p'.1:=fun he=>h2 (he ▸ j0.1);have jt:p.1∈h6:=(wz.mp h1).resolve_left hne_p
by_cases ht:p=q
. rw[ht];have hi:insQ=true:=hins.mpr ⟨r,hr,ht ▸ h9⟩;rw[v8 hi];exact ⟨q04 q.1 (w t.castSucc),vo _ _⟩
. obtain ⟨h5,o⟩:=(hm0 p).mpr ⟨jt,hm p.1 h2 (fun he=>ht (y3 he)),⟨r,by omega,h9⟩⟩
  have h3:(⟨p,h5⟩:q22 P i)∈Bbase:=(l _).mpr ⟨o,fun he=>hne_p (qt Subtype.val he)⟩;exact ⟨h5,by split_ifs;exact qv h3;exact h3⟩}
. split_ifs at hx with hi
  {
rcases wz.mp hx with rfl | hx'
. exact (ha0 t.castSucc r zo (by dsimp[Fin.castSucc];omega) q.1 hv.1 hpA).symm
. exact hl0 x ((l x).mp hx').1 r (by omega) hpA}
  . exact hl0 x ((l x).mp hx).1 r (by omega) hpA}
by_cases hwr:willRet
. exact Or.inr ⟨by simpa using hn true (by simp[hwr]),hwr⟩
. exact Or.inl ⟨by simpa using hn false (by simp[hwr]),hwr⟩}
 {
intro ja
have hw:∀ (insQ:Bool),(insQ=true<->willRet)->q52 P i w A (t.1+1) t.2 seen1 (if insQ then insert qPair Bbase else Bbase)->q52 P i w A t.1 t.2.le h6 B:=fun insQ hins ⟨hm1,hl1,ha1⟩=>by{
refine ⟨fun p=>?_,fun x hx r hr hpA=>?_,fun r1 r2 h1 h2 p hp1 hp2=>?_⟩
. constructor
  {
rintro ⟨h5,o⟩
by_cases hp:p=p'
. subst hp;exact ⟨(v _ o).1,j0.2,⟨t.succ,by dsimp[mf];omega,j0.1⟩⟩
. have h3:(⟨p,h5⟩:q22 P i)∈Bbase:=(l _).mpr ⟨o,hp⟩
  obtain ⟨_,_,r,hr,h9⟩:=(hm1 p).mp ⟨h5,by split_ifs;exact qv h3;exact h3⟩
  exact ⟨(v _ o).1,(v _ o).2,⟨r,by omega,h9⟩⟩}
  {
rintro ⟨h1,h2,r,hr,h9⟩
by_cases hp:p=p'
. rw[hp];exact ⟨q04 p'.1 (w t.succ),jb (hp ▸ h1)⟩
. have hb:p.1 ∉ A t.succ:=h4 p.1 h2 (fun he=>hp (y3 he))
  have h7:t.1+1< r.1:=by by_contra hle;exact hb ((show r=t.succ from y7 (by dsimp[mf];omega)) ▸ h9)
  obtain ⟨h5,o⟩:=(hm1 p).mpr ⟨qv h1,hb,⟨r,h7,h9⟩⟩
  have h3:(⟨p,h5⟩:q22 P i)∈Bbase:=by{
split_ifs at o with hi
. exact (wz.mp o).resolve_left fun h=>by rcases Sigma.mk.inj_iff.mp h with ⟨rfl,_⟩;exact h2 hv.1
. exact o}
  exact ⟨h5,((l _).mp h3).1⟩}
. by_cases j2:x.1=p'
  . have ji:x=pPair:=hf x hx pPair (jb (j2 ▸ (v x hx).1)) j2;subst ji;exact (ha1 t.succ r (by dsimp[mf];omega) (by dsimp[mf];omega) p'.1 j0.1 hpA).symm
  {
have h3:x∈Bbase:=(l x).mpr ⟨hx,j2⟩
have hb:x.1.1 ∉ A t.succ:=h4 x.1.1 (v x hx).2 (fun he=>j2 (y3 he));have h7:t.1+1< r.1:=by by_contra hle;exact hb ((show r=t.succ from y7 (by dsimp[mf];omega)) ▸ hpA)
exact hl1 x (by split_ifs;exact qv h3;exact h3) r h7 hpA}
. by_cases js:r1.1=t.1
  {
by_cases k1:r2.1=t.1
. rw[show r1=r2 from y7 (js.trans k1.symm)]
. have j1:r1=t.castSucc:=y7 js;rw[j1] at hp1 ⊢
  by_cases ht:p=q.1
  {
subst ht
have ho:t.1+1< r2.1:=by by_contra hle;exact hv.2 ((show r2=t.succ from y7 (by dsimp[mf];omega)) ▸ hp2)
have hi:insQ=true:=hins.mpr ⟨r2,ho,hp2⟩;exact (hl1 qPair (by rw[v8 hi];exact vo _ _) r2 ho hp2).symm}
  {
have hps:p∈A t.succ:=by by_contra hb;exact ht (by have:=zg.mpr ⟨hp1,hb⟩;rw[h8,zl] at this;exact this)
exact (hy p (m8.mpr ⟨hp1,hps⟩)).trans (ha1 t.succ r2 (by dsimp[mf];omega) (by dsimp[mf];omega) p hps hp2)}}
  . exact ha1 r1 r2 (by omega) h2 p hp1 hp2}
rcases ja with ⟨h1,hnw⟩ | ⟨h2,hwr⟩
. exact hw false (by simp[hnw]) (by simpa using h1)
. exact hw true (by simp[hwr]) (by simpa using h2)}
private lemma qn9 {k R:ℕ} (P:PrimePoolData k) (i:Fin k)
   (w:Fin (2*R+1)->ℤ × ℤ) (A:Fin (2*R+1)->Finset ℕ)
   (h3 l:Fin (2*R)->q01 P i)
   (jt:∀ t,A t⊆P.pool i)
   (ji:∀ t:Fin (2*R),A t.castSucc \ A t.succ={(h3 t).1})
   (o:∀ t:Fin (2*R),A t.succ \ A t.castSucc={(l t).1})
   (hg:∀ t:Fin (2*R+1),∀ p∈P.pool i,q7u p (w t))
   (hn:∀ t:Fin (2*R),∀ p∈A t.castSucc∩A t.succ,q04 p (w t.castSucc)=q04 p (w t.succ)) :
   let ever:Finset ℕ:=(P.pool i).filter fun p=>∃ t:Fin (2*R+1),p∈A t;let lineOk:Prop:=∀ p∈ever,∃ ℓ:Fin (p+1),∀ t:Fin (2*R+1),p∈A t->q47 p (w t) ℓ
   (∏ p∈A 0,q00 P i p)*q0n P i w A h3 l (2*R) zo (A 0) ∅=if lineOk then ∏ p∈(P.pool i).filter (fun p=>1<=q2r (2*R) A p),q00 P i p*(P.V i)^(-(q2r (2*R) A p-1:ℤ))
     else 0:=by
 intro ever lineOk;let seenAt (t:ℕ):Finset ℕ:=(qa.filter fun r:Fin (2*R+1)=>r.1<=t).biUnion A
 have jb:∀ (t:ℕ) (ht:t<2*R),seenAt (t+1)=insert (l ⟨t,ht⟩).1 (seenAt t):=fun t ht=>by{
ext p;simp only[seenAt,w6,q4,qe,bg,wz]
refine ⟨fun ⟨r,hr,hp⟩=>by
  by_cases uf:r.1<=t
  . exact Or.inr ⟨r,uf,hp⟩
  . have w0:r=(⟨t,ht⟩:Fin (2*R)).succ:=y7 (by dsimp[mf];omega)
    rw[w0] at hp
    by_cases up:p∈A (⟨t,ht⟩:Fin (2*R)).castSucc
    . exact Or.inr ⟨_,zo,up⟩
    . have hm:=zg.mpr ⟨hp,up⟩;rw[o ⟨t,ht⟩,zl] at hm;exact Or.inl hm,
  fun h=>by
    rcases h with rfl | ⟨r,hr,hp⟩
    {
exact ⟨(⟨t,ht⟩:Fin (2*R)).succ,by dsimp[mf];omega,
  (zg.mp (by rw[o ⟨t,ht⟩];exact g9 _)).1⟩}
    . exact ⟨r,by omega,hp⟩⟩}
 have ab:∀ (m:ℕ) (hm:m<=2*R) (B:Finset (q22 P i)),
     (∀ x∈B,x.1.1∈seenAt (2*R-m)/\x.1.1 ∉ A ⟨2*R-m,by omega⟩)->
     (∀ x∈B,∀ y∈B,x.1=y.1->x=y)->
     q0n P i w A h3 l m hm (seenAt (2*R-m)) B=
       if q52 P i w A (2*R-m) (by omega) (seenAt (2*R-m)) B then
         ∏ j∈qa.filter (fun j:Fin (2*R)=>2*R-m<=j.1),if (l j).1∈seenAt j.1 then 1/P.V i else q00 P i (l j).1
       else 0:=by
   intro m;induction m with
   | zero=>
       intro _ B _ _;simp only[q0n,Nat.sub_zero]
       have c3:(qa.filter fun j:Fin (2*R)=>2*R<=j.1)=∅:=
         bs.mpr fun j hj=>by have:=(q4.mp hj).2;omega
       rw[c3,na]
       by_cases u2:B=∅
       {
rw[v8 u2,v8 ⟨fun _=>⟨fun ⟨_,h⟩=>by simp[u2] at h,fun ⟨_,_,r,hr,_⟩=>by omega⟩,
  fun _ h=>by simp[u2] at h,fun r1 r2 h1 h2 _ _ _=>by rw[show r1=r2 from y7 (by omega)]⟩]}
       . rw[qu u2,qu];intro h;obtain ⟨⟨p,ℓ⟩,hm⟩:=m5.mpr u2;obtain ⟨_,_,r,hr,_⟩:=(h.1 p).mp ⟨ℓ,hm⟩;omega
   | succ m ih=>
       intro hm B hB_sub hB_uniq;let t:Fin (2*R):=⟨2*R-(m+1),by omega⟩
       have v3:2*R-m=t.1+1:=(by dsimp[t];omega);have z:seenAt (2*R-m)=insert (l t).1 (seenAt t.1):=(by rw[v3];exact jb t.1 t.2);have vw:=zg.mp (by rw[ji t];exact g9 _)
       have vu:=zg.mp (by rw[o t];exact g9 _)
       have ja:(h3 t).1∈seenAt t.1:=w6.mpr ⟨t.castSucc,q4.mpr ⟨qe _,zo⟩,vw.1⟩
       have hu:(qa.filter fun j:Fin (2*R)=>t.1<=j.1)=insert t (qa.filter fun j:Fin (2*R)=>2*R-m<=j.1):=by{
ext j;simp only[q4,qe,bg,wz,t]
exact ⟨fun h=>if he:j.1=2*R-(m+1) then Or.inl (y7 he) else Or.inr (by omega),
  fun h=>by rcases h with rfl | h;exact zo;omega⟩}
       have vi:t ∉ qa.filter (fun j:Fin (2*R)=>2*R-m<=j.1):=(by simp only[q4,qe,bg,t];omega);let h7:q22 P i:=⟨l t,q04 (l t).1 (w t.succ)⟩;let h5:q22 P i:=⟨h3 t,q04 (h3 t).1 (w t.castSucc)⟩;let Bbase:=if (l t).1∈seenAt t.1 then B.erase h7 else B
       have ho:((l t).1∈seenAt t.1->h7∈B)->(if (l t).1∈seenAt t.1 then 1/P.V i else q00 P i (l t).1)*
             (q0n P i w A h3 l m (by omega) (seenAt (2*R-m)) Bbase+
              q0n P i w A h3 l m (by omega) (seenAt (2*R-m)) (insert h5 Bbase))=
           if q52 P i w A t.1 t.2.le (seenAt t.1) B then ∏ j∈qa.filter (fun j:Fin (2*R)=>t.1<=j.1),if (l j).1∈seenAt j.1 then 1/P.V i else q00 P i (l j).1
           else 0:=fun hpB=>by
         have b0:∀ x∈Bbase,x.1.1∈seenAt (2*R-m)/\x.1.1 ∉ A ⟨2*R-m,by omega⟩:=fun x hx=>by{
have vs:x∈B:=(by dsimp[Bbase] at hx;split_ifs at hx;exact yy hx;exact hx);refine ⟨z ▸ qv (hB_sub x vs).1,fun hA=>?_⟩;have w2:x.1.1∈A t.succ \ A t.castSucc:=zg.mpr ⟨by simpa[mf,v3] using hA,(hB_sub x vs).2⟩
rw[o t,zl] at w2
by_cases h6:(l t).1∈seenAt t.1
. dsimp[Bbase] at hx;rw[v8 h6] at hx;exact (gq.mp hx).1 (hB_uniq x vs h7 (hpB h6) (y3 w2))
. exact h6 (w2 ▸ (hB_sub x vs).1)}
         have bb:∀ x∈Bbase,∀ y∈Bbase,x.1=y.1->x=y:=fun x hx y hy=>by{
dsimp[Bbase] at hx hy;split_ifs at hx hy
. exact hB_uniq x (yy hx) y (yy hy)
. exact hB_uniq x hx y hy}
         have hf:∀ x∈Bbase,x.1≠h3 t:=fun x hx he=>(hB_sub x (by dsimp[Bbase] at hx;split_ifs at hx;exact yy hx;exact hx)).2 (he ▸ vw.1)
         have cv:∀ x∈insert h5 Bbase,x.1.1∈seenAt (2*R-m)/\x.1.1 ∉ A ⟨2*R-m,by omega⟩:=fun x hx=>by{
rcases wz.mp hx with rfl | hx'
. exact ⟨z ▸ qv ja,by simpa[mf,v3] using vw.2⟩
. exact b0 x hx'}
         have d1:∀ x∈insert h5 Bbase,∀ y∈insert h5 Bbase,x.1=y.1->x=y:=fun x hx y hy hxy=>by{
rcases wz.mp hx with rfl | hx'
. rcases wz.mp hy with rfl | hy'
  . rfl
  . exact cy hxy.symm (hf y hy')
. rcases wz.mp hy with rfl | hy'
  . exact cy hxy (hf x hx')
  . exact bb x hx' y hy' hxy}
         rw[ih (by omega) Bbase b0 bb,ih (by omega) (insert h5 Bbase) cv d1,hu,zm vi]
         obtain ⟨u3,h1,h2⟩:=qmh P i w A (h3 t) (l t) t (seenAt t.1) B
           (ji t) (o t) (hn t) ja hB_sub hB_uniq hpB
         have k0:q52 P i w A (2*R-m) (by omega) (seenAt (2*R-m)) Bbase<->
             q52 P i w A (t.1+1) t.2 (insert (l t).1 (seenAt t.1)) Bbase:=by
           rw[z];generalize_proofs hp1 hp2;revert hp1;rw[v3];intro _;rfl
         have k1:q52 P i w A (2*R-m) (by omega) (seenAt (2*R-m)) (insert h5 Bbase)<->
             q52 P i w A (t.1+1) t.2 (insert (l t).1 (seenAt t.1)) (insert h5 Bbase):=by
           rw[z];generalize_proofs hp1 hp2;revert hp1;rw[v3];intro _;rfl
         by_cases hP:q52 P i w A t.1 t.2.le (seenAt t.1) B
         {
rw[v8 hP];rcases u3.mp hP with ⟨hB,hnw⟩ | ⟨hI,hw⟩
. rw[v8 (k0.mpr hB),qu (fun hi=>hnw (h2 (k1.mp hi))),dk]
. rw[qu (fun hb=>h1 (k0.mp hb) hw),v8 (k1.mpr hI),m7]}
         . rw[qu hP,qu (fun hb=>hP (u3.mpr (Or.inl ⟨k0.mp hb,h1 (k0.mp hb)⟩))),qu (fun hi=>hP (u3.mpr (Or.inr ⟨k1.mp hi,h2 (k1.mp hi)⟩))),dk,zk]
       simp only[q0n]
       by_cases h6:(l t).1∈seenAt t.1
       {
rw[v8 h6]
by_cases hpB:h7∈B
. rw[v8 hpB];have:=ho (fun _=>hpB);rwa[v8 h6,show Bbase=B.erase h7 from v8 h6,z,Finset.insert_eq_of_mem h6] at this
. rw[qu hpB,qu];intro h
  obtain ⟨ℓ,js⟩:=(h.1 (l t)).mpr ⟨h6,vu.2,⟨t.succ,by dsimp[mf,t];omega,vu.1⟩⟩
  have va:q04 (l t).1 (w t.succ)=ℓ:=h.2.1 ⟨l t,ℓ⟩ js t.succ (by dsimp[mf,t];omega) vu.1
  exact hpB (by dsimp only[h7];rw[va];exact js)}
       . rw[qu h6];have:=ho (fun h=>cy h h6);rwa[qu h6,show Bbase=B from qu h6,z] at this
 have vc:seenAt 0=A 0:=by
   ext p;simp only[seenAt,w6,q4,qe,bg];exact ⟨fun ⟨r,hr,hp⟩=>(show r=0 from y7 (Nat.eq_zero_of_le_zero hr)) ▸ hp,fun hp=>⟨0,zo,hp⟩⟩
 have h0:=ab (2*R) zo ∅ (fun _ h=>by simp at h) (fun _ h=>by simp at h)
 simp only[Nat.sub_self,vc,zero_le,Finset.filter_true] at h0
 have hd:q52 P i w A 0 (Nat.zero_le _) (A 0) ∅<->lineOk:=by{
constructor
. rintro ⟨_,_,hall⟩ p hp;obtain ⟨hp_p,t0,b4⟩:=q4.mp hp;refine ⟨q04 p (w t0),fun t ht=>(q4a (P.prime_mem i p hp_p) (hg t p hp_p) _).mpr ?_⟩
  rcases le_total t.1 t0.1 with uf | uf
  . exact (hall t t0 (Nat.zero_le _) uf p ht b4).symm
  . exact hall t0 t (Nat.zero_le _) uf p b4 ht
. intro hok;refine ⟨fun _=>⟨fun ⟨_,h⟩=>by simp at h,fun ⟨h1,h2,_⟩=>cy h1 h2⟩,fun _ h=>by simp at h,
    fun r1 r2 _ _ p hp1 hp2=>?_⟩
  have hp_p:=jt r1 hp1;obtain ⟨ℓ,js⟩:=hok p (q4.mpr ⟨hp_p,r1,hp1⟩)
  exact ((q4a (P.prime_mem i p hp_p) (hg r1 p hp_p) ℓ).mp (js r1 hp1)).symm.trans
    ((q4a (P.prime_mem i p hp_p) (hg r2 p hp_p) ℓ).mp (js r2 hp2))}
 rw[h0];by_cases hok:lineOk
 {
rw[v8 (hd.mpr hok),v8 hok]
have j2:∀ p (j:Fin (2*R)),(p=(l j).1)<->(p ∉ A j.castSucc/\p∈A j.succ):=fun p j=>by
  rw[<-zl,<-o j,zg];tauto
have hq:(P.pool i).filter (fun p=>1<=q2r (2*R) A p)=ever:=by{
ext p;change p∈(P.pool i).filter _ ↔ p∈(P.pool i).filter _;rw[q4,q4];unfold q2r;refine ⟨fun ⟨hp,hge⟩=>⟨hp,?_⟩,fun ⟨hp,t,ht⟩=>⟨hp,?_⟩⟩
. by_cases h9:p∈A 0;· exact ⟨0,h9⟩
  {
rw[qu h9,m7] at hge
have hv:∃ j:Fin (2*R),p ∉ A j.castSucc/\p∈A j.succ:=by
  by_contra ha;push Not at ha;have : (∑ j:Fin (2*R),if p ∉ A j.castSucc/\p∈A j.succ then (1:ℕ) else 0)=0:=qx fun j _=>qu (fun h=>ha j h.1 h.2);omega
obtain ⟨j,_,hj⟩:=hv;exact ⟨j.succ,hj⟩}
. by_cases h9:p∈A 0;· rw[v8 h9];omega
  {
let S:=qa.filter fun r:Fin (2*R+1)=>p∈A r
have hv:S.Nonempty:=⟨t,q4.mpr ⟨qe _,ht⟩⟩;let r0:=S.min' hv;have uv:0< r0.1:=z6 fun hz=>h9 ((show r0=0 from y7 hz) ▸ (q4.mp (Finset.min'_mem S hv)).2);let j0:Fin (2*R):=⟨r0.1-1,by omega⟩
have c4:p ∉ A j0.castSucc/\p∈A j0.succ:=
  ⟨fun hm=>n9.mpr (show j0.castSucc.1< r0.1 by dsimp[j0];omega) (Finset.min'_le S _ (q4.mpr ⟨qe _,hm⟩)),
   by rw[show j0.succ=r0 from y7 (by dsimp[j0,mf];omega)];exact (q4.mp (Finset.min'_mem S hv)).2⟩
have h1:1<=∑ j:Fin (2*R),if p ∉ A j.castSucc/\p∈A j.succ then (1:ℕ) else 0:=
  c9 (by rw[v8 c4]) (gn (f:=fun j:Fin (2*R)=>
    if p ∉ A j.castSucc/\p∈A j.succ then (1:ℕ) else 0) (fun _ _=>Nat.zero_le _) (qe j0))
omega}}
rw[hq]
have kd:∀ j:Fin (2*R),(if (l j).1∈seenAt j.1 then 1/P.V i else q00 P i (l j).1)=∏ p∈ever,if p=(l j).1 then (if p∈seenAt j.1 then 1/P.V i else q00 P i p) else 1:=fun j=>by
  rw[Finset.prod_ite_eq' ever (l j).1,v8 (q4.mpr ⟨(l j).2,j.succ,
    (zg.mp (by rw[o j];exact g9 _)).1⟩)]
simp_rw[kd];rw[Finset.prod_comm]
have k2:(∏ p∈A 0,q00 P i p)=∏ p∈ever,if p∈A 0 then q00 P i p else 1:=by
  rw[<-ia];congr 1;ext p;simp only[q4];exact ⟨fun h=>⟨q4.mpr ⟨jt 0 h,0,h⟩,h⟩,fun h=>h.2⟩
rw[k2,<-zi];refine vx rfl fun p hp=>?_;let v:=qa.filter fun j:Fin (2*R)=>p=(l j).1;have v1:q2r (2*R) A p=(if p∈A 0 then 1 else 0)+v.card:=(by unfold q2r;congr 1;rw[<-cd];congr 1;ext j;simp[v,j2]);rw[<-ia,v1]
by_cases h9:p∈A 0
. simp only[h9,↓reduceIte];have a4:(∏ j∈v,if p∈seenAt j.1 then 1/P.V i else q00 P i p)=∏ _j∈v,(1/P.V i):=vx rfl fun j _=>v8 (w6.mpr ⟨(0:Fin (2*R+1)),q4.mpr ⟨qe _,Nat.zero_le _⟩,h9⟩);rw[a4,zr,show ((1+v.card:ℕ):ℤ)-1=(v.card:ℤ) by omega,de,inv_pow,<-zpow_natCast,<-zpow_neg]
. simp only[h9,↓reduceIte,zf,m7]
  have hv:v.Nonempty:=by
    have ct:p∈(P.pool i).filter (fun p=>1<=q2r (2*R) A p):=hq.symm ▸ hp;have h1:1<=q2r (2*R) A p:=(q4.mp ct).2;rw[v1,qu h9,m7] at h1;exact fz.mp h1
  let h8:=v.min' hv;have h4:h8∈v:=Finset.min'_mem _ hv
  have hl:p ∉ seenAt h8.1:=by{
intro hm;obtain ⟨r,hr,a0⟩:=w6.mp hm;let S:=qa.filter fun u:Fin (2*R+1)=>p∈A u;have hS:S.Nonempty:=⟨r,q4.mpr ⟨qe _,a0⟩⟩;let r0:=S.min' hS;have bi:r0.1<=h8.1:=c9 (Finset.min'_le S r (q4.mpr ⟨qe _,a0⟩)) (q4.mp hr).2;have uv:0< r0.1:=z6 fun hz=>h9 ((show r0=0 from y7 hz) ▸ (q4.mp (Finset.min'_mem S hS)).2);let j1:Fin (2*R):=⟨r0.1-1,by omega⟩
have cs:j1∈v:=q4.mpr ⟨qe _,(j2 p j1).mpr
  ⟨fun h=>n9.mpr (show j1.castSucc.1< r0.1 by dsimp[j1];omega) (Finset.min'_le S _ (q4.mpr ⟨qe _,h⟩)),
   by rw[show j1.succ=r0 from y7 (by dsimp[j1,mf];omega)];exact (q4.mp (Finset.min'_mem S hS)).2⟩⟩
exact n9.mpr (show j1.1< h8.1 by dsimp[j1];omega) (Finset.min'_le v j1 cs)}
  have w1:∀ j∈v.erase h8,p∈seenAt j.1:=fun j hj=>by{
have dq:h8.1< j.1:=ki (Finset.min'_le v j (yy hj))
  (fun h=>(gq.mp hj).1 (y7 h).symm)
exact w6.mpr ⟨h8.succ,q4.mpr ⟨qe _,by dsimp[mf];omega⟩,
  ((j2 p h8).mp (q4.mp h4).2).2⟩}
  rw[<-dw _ _ h4,qu hl,vx rfl (fun j hj=>v8 (w1 j hj)),zr,uc h4];have d3:1<=v.card:=fz.mpr hv;rw[de,inv_pow,<-zpow_natCast,<-zpow_neg];congr 2;omega}
 . rw[qu (mt hd.mp hok),qu hok,zk]
private def q0e (cfg:Mod8bDynCfg) {M0:ℕ} (s:js cfg M0)
   (hs:q0p s):cfg.PhysPrimeTuple:=fun i=>
 ⟨qa.image (fun h:Fin (cfg.J_aux+1)=>(s.active i h).1),
  qh.mpr ⟨fun p hp=>by obtain ⟨h,_,rfl⟩:=vl.mp hp;exact (s.active i h).2,by
    have hnd:=(List.nodup_append.mp (hs.1 i)).1
    rw[sn _ (fun a b hab=>(List.nodup_ofFn.mp hnd) hab),wj,wn]⟩⟩
private lemma qit (n:ℕ) (a:Fin (n+1)) :(qa.filter fun piP:ws (Fin (n+1))=>piP (v5 n)=a).card=n.factorial:=by{
have heq:∀ b:Fin (n+1),(qa.filter fun piP:ws (Fin (n+1))=>piP (v5 n)=b).card=(qa.filter fun piP:ws (Fin (n+1))=>piP (v5 n)=a).card:=fun b=>cz (fun piP _=>lr b a*piP)
  (fun piP hpi=>q4.mpr ⟨qe _,by simp[(q4.mp hpi).2]⟩)
  (fun _ _ _ _ h=>mul_left_cancel h)
  (fun piP hpi=>⟨lr b a*piP,q4.mpr ⟨qe _,by simp[(q4.mp hpi).2]⟩,by simp[<-w8]⟩)
have i:∑ b:Fin (n+1),(qa.filter fun piP:ws (Fin (n+1))=>piP (v5 n)=b).card=(n+1).factorial:=by
 rw[<-sh (fun b1 _ b2 _ hne=>jc.mpr fun piP _ h1 h2=>hne (h1.symm.trans h2))];have l:(Finset.univ.biUnion fun b:Fin (n+1)=>qa.filter fun piP:ws (Fin (n+1))=>piP (v5 n)=b)=qa:=by ext piP;simp
 rw[l,wj,uq,wn]
simp_rw[heq] at i;rw[qz,wj,wn,kq,Nat.factorial_succ] at i;exact yc (yn n) i}
private def qdb (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (lam:Fin cfg.k->ℝ)
  (W:q1i cfg) (j:Fin (2*cfg.R)):Prop:=
 Mod8bDynCfg.isSwapPair (W.2 j.castSucc) (W.2 j.succ)/\
 cfg.D<=(Mod8bDynCfg.swapSharedD (W.2 j.castSucc) (W.2 j.succ):ℝ)/\
 (Mod8bDynCfg.swapSharedD (W.2 j.castSucc) (W.2 j.succ):ℝ)<2*cfg.D/\
 ((Mod8bDynCfg.swapSharedD (W.2 j.castSucc) (W.2 j.succ):ℕ):ℤ) ∣ q21 (W.1 j.castSucc).1 (W.1 j.succ).1/\
 q0m cfg G Q (W.1 j.castSucc).1/\q0m cfg G Q (W.1 j.succ).1/\
 q08 cfg lam (q0q (W.2 j.castSucc)) (q1d (G.a3 Q.2.2) (W.1 j.castSucc).1)/\
 q08 cfg lam (q0q (W.2 j.succ)) (q1d (G.a3 Q.2.2) (W.1 j.succ).1)
private def q4c (cfg:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell) (lam:Fin cfg.k->ℝ)
  (m:ℕ) (hm:m<=2*cfg.R) (w0:q0l cfg) (c0:cfg.PhysPrimeTuple) (W:q1i cfg):Prop:=
 (∀ r:Fin (2*cfg.R+1),r.1<2*cfg.R-m->W.1 r=w0/\W.2 r=c0)/\
 W.1 ⟨2*cfg.R-m,by omega⟩=w0/\W.2 ⟨2*cfg.R-m,by omega⟩=c0/\
 W.1 (v5 (2*cfg.R))=q13 cfg/\
 ∀ j:Fin (2*cfg.R),2*cfg.R-m<=j.1->qdb cfg G Q lam W j
private def q90 (cfg:Mod8bDynCfg) (M0:ℕ) (s:js cfg M0):Fin (q0y cfg)->ℕ:=fun x=>if h:x.1< cfg.k*(cfg.J_aux+1) then (s.active ⟨x.1/(cfg.J_aux+1),(cq (yn _)).mpr h⟩ ⟨x.1 % (cfg.J_aux+1),Nat.mod_lt _ (yn _)⟩).1
 else q5d cfg+x.1
private def q41 (cfg:Mod8bDynCfg) (W:q1i cfg) (i:Fin cfg.k) (j:Fin (2*cfg.R)) :q01 cfg.P i:=if h:((W.2 j.castSucc i).1 \ (W.2 j.succ i).1).Nonempty then ⟨((W.2 j.castSucc i).1 \ (W.2 j.succ i).1).min' h,(qh.mp (W.2 j.castSucc i).2).1 (zg.mp (Finset.min'_mem _ h)).1⟩
 else
  have hne:(W.2 0 i).1.Nonempty:=fz.mp (by rw[(qh.mp (W.2 0 i).2).2];omega)
  ⟨(W.2 0 i).1.min' hne,(qh.mp (W.2 0 i).2).1 (Finset.min'_mem _ hne)⟩
private def q3n (cfg:Mod8bDynCfg) (W:q1i cfg) (i:Fin cfg.k) (j:Fin (2*cfg.R)) :q01 cfg.P i:=if h:((W.2 j.succ i).1 \ (W.2 j.castSucc i).1).Nonempty then ⟨((W.2 j.succ i).1 \ (W.2 j.castSucc i).1).min' h,(qh.mp (W.2 j.succ i).2).1 (zg.mp (Finset.min'_mem _ h)).1⟩
 else
  have hne:(W.2 0 i).1.Nonempty:=fz.mp (by rw[(qh.mp (W.2 0 i).2).2];omega)
  ⟨(W.2 0 i).1.min' hne,(qh.mp (W.2 0 i).2).1 (Finset.min'_mem _ hne)⟩
private def q3d (cfg:Mod8bDynCfg) (m:ℕ) (p:Fin (q0y cfg)->ℕ) (i:Fin cfg.k):Finset ℕ:=(qa.filter fun x:Fin (q0y cfg)=>x.1< q03 cfg m/\p x< q5d cfg/\q0r cfg x=i).image p
private def q9n (cfg:Mod8bDynCfg) {M0:ℕ} (s:js cfg M0) (πL:q19 cfg)
  (wNext:q0l cfg) (pNext:(i:Fin cfg.k)->q01 cfg.P i)
  (mt:(i:Fin cfg.k)->q0s cfg.P M0 i):js cfg M0:=
 ⟨wNext,fun i=>Fin.lastCases (pNext i) (fun h=>(jw πL s).active i h.castSucc),mt⟩
private lemma qpw (cfg:Mod8bDynCfg) {M0:ℕ} (s:js cfg M0) (πL:q19 cfg)
 (wNext:q0l cfg) (pNext:(i:Fin cfg.k)->q01 cfg.P i)
 (mt:(i:Fin cfg.k)->q0s cfg.P M0 i) :
 (q9n cfg s πL wNext pNext mt).w=wNext:=rfl
private lemma qo9 (cfg:Mod8bDynCfg) {M0:ℕ} (s:js cfg M0) (πL:q19 cfg)
 (wNext:q0l cfg) (pNext:(i:Fin cfg.k)->q01 cfg.P i)
 (mt:(i:Fin cfg.k)->q0s cfg.P M0 i) :
 (q9n cfg s πL wNext pNext mt).inactive=mt:=rfl
private lemma q9o (l:Mod8bDynCfg) {M0:ℕ} (s:js l M0) (z:q19 l)
  (v:q0l l) (o:(i:Fin l.k)->q01 l.P i)
  (mt:(i:Fin l.k)->q0s l.P M0 i) (i:Fin l.k) :
  (q9n l s z v o mt).active i (v5 l.J_aux)=o i:=by
 unfold q9n;dsimp only;exact Fin.lastCases_last
private lemma qh1 (l:Mod8bDynCfg) (W:q1i l) (i:Fin l.k) (j:Fin (2*l.R))
  (h4:Mod8bDynCfg.isSwapPair (W.2 j.castSucc) (W.2 j.succ)) :
  (W.2 j.castSucc i).1 \ (W.2 j.succ i).1={(q41 l W i j).1}/\
  (W.2 j.succ i).1 \ (W.2 j.castSucc i).1={(q3n l W i j).1}:=by
 obtain ⟨h3,h2⟩:=h4 i;obtain ⟨q0,h0⟩:=t5.mp h3;obtain ⟨p0,z⟩:=t5.mp h2;have v:((W.2 j.castSucc i).1 \ (W.2 j.succ i).1).Nonempty:=h0 ▸ Finset.singleton_nonempty q0;have o:((W.2 j.succ i).1 \ (W.2 j.castSucc i).1).Nonempty:=z ▸ Finset.singleton_nonempty p0
 refine ⟨by
   dsimp[q41];rw[dc v];dsimp only;have hm:((W.2 j.castSucc i).1 \ (W.2 j.succ i).1).min' v∈({q0}:Finset ℕ):=(by rw[<-h0];exact Finset.min'_mem _ v)
   rw[zl] at hm;rw[hm,h0],
  by
   dsimp[q3n];rw[dc o];dsimp only;have hm:((W.2 j.succ i).1 \ (W.2 j.castSucc i).1).min' o∈({p0}:Finset ℕ):=(by rw[<-z];exact Finset.min'_mem _ o)
   rw[zl] at hm;rw[hm,z]⟩
private lemma qnb (i:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin i.k->ℝ) {M0:ℕ} :
  ∀ (m:ℕ) (hm:m<=2*i.R) (p:Fin (q0y i)->ℕ) (s:js i M0),(∃ x y:Fin (q0y i),x.1< q03 i m/\y.1< q03 i m/\x≠y/\p x=p y)->q24 i G Q lam M0 m hm p s=0:=by
 intro m;induction m with
 | zero=>intro _ p s ⟨x,y,_,_,hne,hpe⟩;simp only[q24];rw[qu (fun hi=>hne (hi hpe))]
 | succ m ih=>
   intro hm p s ⟨x,y,hx,hy,hne,hpe⟩;rw[qby,ly];right;refine qx fun _ _=>qx fun _ _=>qx fun Iset _=>qx fun v _=>?_
   have l:∀ z:Fin (q0y i),z.1< q03 i (m+1)->
     q0c i p ⟨2*i.R-(m+1),by omega⟩ Iset v z=p z:=fun z hz=>by
    unfold q0c;rw[qu];unfold q03 at hz;dsimp only;omega
   have o:q03 i (m+1)<=q03 i m:=by
    unfold q03;exact ua (yw i.k (by omega)) _
   rw[ih (by omega) _ v ⟨x,y,y6 hx o,y6 hy o,hne,by rw[l x hx,l y hy,hpe]⟩,zk]
private lemma qji (l:Mod8bDynCfg) {M0:ℕ}
  (u:js l M0) (z:q0p u) :
  q4l u.active=q0q (q0e l u z):=by
 have v:∀ i:Fin l.k,(∏ p∈(q0e l u z i).1,p)=∏ h:Fin (l.J_aux+1),(u.active i h).1:=fun i=>aj (fun a _ b _ h=>(List.nodup_ofFn.mp (List.nodup_append.mp (z.1 i)).1) h);ext d;simp only[q4l,q0q,vl,qe,bg]
 refine ⟨fun ⟨idx,h⟩=>⟨fun i=>(u.active i (idx i)).1,bc.mpr fun i=>ch _ (qe _),
  by rw[<-h];congr 1;unfold Mod8bDynCfg.cProd;exact vx rfl fun i _=>v i⟩,
  fun ⟨b,hb,h⟩=>?_⟩
 have o:∀ i,∃ h:Fin (l.J_aux+1),(u.active i h).1=b i:=fun i=>by
  obtain ⟨h,_,hh⟩:=vl.mp (bc.mp hb i);exact ⟨h,hh⟩
 exact ⟨fun i=>y8 (o i),by
  rw[<-h];congr 1
  . unfold Mod8bDynCfg.cProd;exact vx rfl fun i _=>(v i).symm
  . exact vx rfl fun i _=>wp (o i)⟩
private lemma qiv (l:Mod8bDynCfg) {M0:ℕ}
   (s:js l M0) (hs:q0p s) (o:q19 l)
   (F:js l M0->ℂ)
   (h4:∀ v:js l M0,q0p v->(∀ (i:Fin l.k) (h:Fin l.J_aux),(jw o s).active i h.castSucc=v.active i h.castSucc)->(∃ i:Fin l.k,(jw o s).active i (v5 l.J_aux)=v.active i (v5 l.J_aux))->F v=0) :
   (∑ v:js l M0,if q0p v/\∀ (i:Fin l.k) (h:Fin l.J_aux),(jw o s).active i h.castSucc=v.active i h.castSucc then F v else 0)=
   ∑ wNext:q0l l,∑ pNext:(i:Fin l.k)->q01 l.P i,∑ mt:(i:Fin l.k)->q0s l.P M0 i,
       let v:=q9n l s o wNext pNext mt
       if q0p v/\∀ i:Fin l.k,(pNext i).1 ∉ (q0e l s hs i).1 then F v else 0:=by
 let e1:(q0l l × (((i:Fin l.k)->q01 l.P i) × ((i:Fin l.k)->Fin l.J_aux->q01 l.P i)) × ((i:Fin l.k)->q0s l.P M0 i)) ≃ js l M0:=
   { toFun:=fun x=>⟨x.1,fun i=>Fin.lastCases (x.2.1.1 i) (x.2.1.2 i),x.2.2⟩
     invFun:=fun v=>(v.w,(fun i=>v.active i (v5 l.J_aux),fun i h=>v.active i h.castSucc),v.inactive)
     left_inv:=fun ⟨w,⟨pN,rest⟩,mt⟩=>by{
refine yk rfl (yk (yk ?_ ?_) rfl)
. funext i;dsimp only;exact Fin.lastCases_last
. funext i h;dsimp only;simp only[Fin.lastCases_castSucc]}
     right_inv:=fun ⟨vw,va,vi⟩=>by
       dsimp only;congr 1;funext i j
       exact Fin.lastCases Fin.lastCases_last (fun h=>by simp only[Fin.lastCases_castSucc]) j }
 rw[<-sl e1,yq];refine q6 rfl fun wNext _=>?_;rw[yq,yq];refine q6 rfl fun pNext _=>?_;rw[qo];refine q6 rfl fun mt _=>?_;let h3:(i:Fin l.k)->Fin l.J_aux->q01 l.P i:=fun i h=>(jw o s).active i h.castSucc;rw[yo h3]
 {
have h7:e1 (wNext,(pNext,h3),mt)=q9n l s o wNext pNext mt:=rfl
have h2:∀ (i:Fin l.k) (h:Fin l.J_aux),(jw o s).active i h.castSucc=(q9n l s o wNext pNext mt).active i h.castSucc:=
  fun i h=>by unfold q9n;simp only[Fin.lastCases_castSucc]
rw[h7];set v:=q9n l s o wNext pNext mt
by_cases hv:q0p v
. by_cases z:∀ i:Fin l.k,(pNext i).1 ∉ (q0e l s hs i).1
  . rw[v8 ⟨hv,h2⟩,v8 ⟨hv,z⟩]
  {
rw[v8 ⟨hv,h2⟩,qu (fun h=>z h.2)];push Not at z;obtain ⟨i,h5⟩:=z;dsimp only[q0e] at h5;obtain ⟨h,_,hh⟩:=vl.mp h5;let h0:=(o i).symm h
by_cases hl:h0=v5 l.J_aux
. have hf:(jw o s).active i (v5 l.J_aux)=v.active i (v5 l.J_aux):=
   y3 (calc ((jw o s).active i (v5 l.J_aux)).1
     = (s.active i (o i h0)).1:=by dsimp only[jw];rw[hl]
    _ = (s.active i h).1:=by simp[h0]
    _ = (pNext i).1:=hh
    _ = (v.active i (v5 l.J_aux)).1:=by rw[q9o])
  exact h4 v hv h2 ⟨i,hf⟩
. obtain ⟨h',hb⟩:=Fin.exists_castSucc_eq.mpr hl;have hd:=(List.nodup_append.mp (hv.1 i)).1
  have heq:(v.active i h'.castSucc).1=(v.active i (v5 l.J_aux)).1:=by
   rw[<-h2 i h',q9o];dsimp only[jw];rw[hb];simpa[h0] using hh
  exact cy ((List.nodup_ofFn.mp hd) heq) (xf h')}
. rw[qu (fun h=>hv h.1),qu (fun h=>hv h.1)]}
 {
intro rest _ he
exact qu fun hc=>he (funext fun i=>funext fun h=>by
  have h1:=hc.2 i h;simp only[e1,Equiv.coe_fn_mk,Fin.lastCases_castSucc] at h1;exact h1.symm)}
 . intro h;exact cy (qe h3) h
private lemma qpj (i:Mod8bDynCfg) (G:Mod8bGrid) (lam:Fin i.k->ℝ) (M0:ℕ) :(∑ σ:ws (Fin (q0y i)),((Equiv.Perm.sign σ:ℤ):ℂ)*q6h i G lam M0 σ)=∑ Q:G.Cell,((G.vol*q0d i.h*(6/v4^2):ℝ):ℂ)*∑ s0:js i M0,(jz (J:=i.J_aux) (M0:=M0) i.P (ju i) s0:ℂ)*starRingEnd ℂ (q1m i.P (ju i) (q13 i) s0)*q24 i G Q lam M0 (2*i.R) zo (q90 i M0 s0) s0:=by{
let μ:=jz (J:=i.J_aux) (M0:=M0) i.P (ju i);let l:=q90 i M0
have o:∀ σ s θs,q4u i σ θs s=q1p i σ (2*i.R) (l s) θs:=fun σ s θs=>by{
unfold q4u q1p q03;simp only[Nat.sub_self,zn,dk];rw[<-e7 (f:=fun ih:Fin i.k × Fin (i.J_aux+1)=>qbt (q7j σ θs (q0u i ih.1 ih.2)) ((s.active ih.1 ih.2).1:ℤ))]
refine p7 (fun (ih:Fin i.k × Fin (i.J_aux+1)) _=>q0u i ih.1 ih.2)
 (fun ih _=>q4.mpr ⟨qe _,by dsimp[q0u];have:=ih.1.2;have:=ih.2.2;nlinarith⟩)
 (fun a _ b _ h=>Sum.inl.inj ((qml i).injective (a₁:=Sum.inl a) (a₂:=Sum.inl b) h))
 (fun x hx=>⟨(⟨x.1/(i.J_aux+1),(cq (yn _)).mpr (q4.mp hx).2⟩,
  ⟨x.1 % (i.J_aux+1),Nat.mod_lt _ (yn _)⟩),qe _,y7 (by dsimp[q0u];rw[wy,dp])⟩)
 (fun ih _=>by
  have h4:(q0u i ih.1 ih.2).1< i.k*(i.J_aux+1):=(by dsimp[q0u];have:=ih.1.2;have:=ih.2.2;nlinarith);dsimp only[l,q90];rw[dc h4]
  have h1:(⟨(q0u i ih.1 ih.2).1/(i.J_aux+1),(cq (yn _)).mpr h4⟩:Fin i.k)=ih.1:=
   y7 (by dsimp[q0u];rw[wy ih.1.1 (i.J_aux+1),pa (yn _),no ih.2.2,dk])
  have h0:(⟨(q0u i ih.1 ih.2).1 % (i.J_aux+1),Nat.mod_lt _ (yn _)⟩:Fin (i.J_aux+1))=ih.2:=
   y7 (by dsimp[q0u];rw[wy ih.1.1 (i.J_aux+1),ln,cn ih.2.2])
  rw[h1,h0])}
unfold q6h
have h5:∀ σ,(fun θs=>q2c (q48 i G M0) (q7q i G M0) (q2o (q48 i G M0) (2*i.R) (qhc i G lam M0 σ θs) (q7q i G M0)))=fun θs=>∑ Q:G.Cell,(G.vol:ℂ)*q2c μ (q1m i.P (ju i) (q13 i))
    (q2o μ (2*i.R) (q4b i G Q lam M0 σ θs) (q1m i.P (ju i) (q13 i))):=fun σ=>
 funext fun θs=>qbh i G M0 (2*i.R) (fun j Q=>q4b i G Q lam M0 σ θs j)
simp_rw[h5]
have v:∀ σ,q0j (q0t σ) (fun θs=>∑ Q:G.Cell,(G.vol:ℂ)*q2c μ (q1m i.P (ju i) (q13 i)) (q2o μ (2*i.R) (q4b i G Q lam M0 σ θs) (q1m i.P (ju i) (q13 i))))=∑ Q:G.Cell,(G.vol:ℂ)*∑ s0,(μ s0:ℂ)*starRingEnd ℂ (q1m i.P (ju i) (q13 i) s0)*q0j (q0t σ) (fun θs=>q1p i σ (2*i.R) (l s0) θs*q16 i G Q lam M0 σ θs (2*i.R) zo s0):=fun σ=>by{
have h3:∀ Q s0,Continuous (fun θs=>q1p i σ (2*i.R) (l s0) θs*q16 i G Q lam M0 σ θs (2*i.R) zo s0):=fun Q s0=>(q5r i σ _ _).mul (q49 i G Q lam M0 σ _ zo s0)
have z:∀ Q:G.Cell,Continuous (fun θs=>(G.vol:ℂ)*q2c μ (q1m i.P (ju i) (q13 i)) (q2o μ (2*i.R) (q4b i G Q lam M0 σ θs) (q1m i.P (ju i) (q13 i)))):=fun Q=>q2e (G.vol:ℂ) _ (qe1 μ _ _ fun s0=>by
  dsimp only[μ];simp_rw[q66,o];exact h3 Q s0)
rw[q0w qa (q0t σ) _ (fun Q _=>z Q)]
refine q6 rfl fun Q _=>by
 rw[q1y];congr 1;unfold q2c;dsimp only[μ];simp_rw[q66,o];rw[q0w qa (q0t σ) _ (fun s0 _=>q2e _ _ (h3 Q s0))];exact q6 rfl fun s0 _=>q1y _ _ _}
simp_rw[v];refine (q6 rfl fun σ _=>by rw[qd,qd]).trans ?_
rw[qo];refine q6 rfl fun Q _=>?_
have h2:(∑ σ,((Equiv.Perm.sign σ:ℤ):ℂ)*(((q0d i.h*(6/v4^2):ℝ):ℂ)*((G.vol:ℂ)*∑ s0,(μ s0:ℂ)*starRingEnd ℂ (q1m i.P (ju i) (q13 i) s0)*q0j (q0t σ) (fun θs=>q1p i σ (2*i.R) (l s0) θs*q16 i G Q lam M0 σ θs (2*i.R) zo s0))))=((G.vol*q0d i.h*(6/v4^2):ℝ):ℂ)*∑ s0,(μ s0:ℂ)*starRingEnd ℂ (q1m i.P (ju i) (q13 i) s0)*∑ σ,((Equiv.Perm.sign σ:ℤ):ℂ)*q0j (q0t σ) (fun θs=>q1p i σ (2*i.R) (l s0) θs*q16 i G Q lam M0 σ θs (2*i.R) zo s0):=by
 simp_rw[qd];rw[qo];exact q6 rfl fun s0 _=>q6 rfl fun σ _=>by push_cast;ring
refine h2.trans (qt (((G.vol*q0d i.h*(6/v4^2):ℝ):ℂ)*·) (q6 rfl fun s0 _=>qt ((μ s0:ℂ)*starRingEnd ℂ (q1m i.P (ju i) (q13 i) s0)*·) (qk3 i G Q lam M0 (2*i.R) zo (l s0) s0)))}
private lemma qk4 (l:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
   (lam:Fin l.k->ℝ) (M0 m:ℕ) (hm:m+1<=2*l.R)
   (p:Fin (q0y l)->ℕ) (s:js l M0) (hs:q0p s)
   (j1:q19 l) (h4:q0l l) (v:(i:Fin l.k)->q01 l.P i)
   (o:l.PhysPrimeTuple)
   (ho:∀ i:Fin l.k,(o i).1=insert (v i).1 (((q0e l s hs) i).1.erase ((jw j1 s).active i (v5 l.J_aux)).1))
   (hd:∀ i:Fin l.k,((q0e l s hs) i).1 \ (o i).1={((jw j1 s).active i (v5 l.J_aux)).1})
   (hf:∀ i:Fin l.k,(o i).1 \ ((q0e l s hs) i).1={(v i).1})
   (uv:Mod8bDynCfg.isSwapPair (q0e l s hs) o) :
   (∑ W:q1i l,
     if q4c l G Q lam m (by omega) h4 o W/\
         l.D<=(Mod8bDynCfg.swapSharedD (q0e l s hs) o:ℝ)/\
         (Mod8bDynCfg.swapSharedD (q0e l s hs) o:ℝ)<2*l.D/\
         ((Mod8bDynCfg.swapSharedD (q0e l s hs) o:ℕ):ℤ) ∣ q21 s.w.1 h4.1/\
         q0m l G Q s.w.1/\q0m l G Q h4.1/\
         q08 l lam (q0q (q0e l s hs)) (q1d (G.a3 Q.2.2) s.w.1)/\
         q08 l lam (q0q o) (q1d (G.a3 Q.2.2) h4.1) then
       let d0:=Mod8bDynCfg.swapSharedD (q0e l s hs) o;let b0:=Mod8bDynCfg.swapDiffProd (q0e l s hs) o;let a0:=Mod8bDynCfg.swapDiffProd o (q0e l s hs)
       (((l.D/(d0:ℝ):ℝ):ℂ)*(jv l.j a0:ℂ)*(jv l.j b0:ℂ)*q2k l.b l.A0 l.L l.Y (q21 s.w.1 h4.1/(d0:ℤ)) (a0:ℤ) (b0:ℤ))*
       (((1/(((l.J_aux+1:ℕ):ℝ)^l.k))^m:ℝ):ℂ)*
       (∏ j∈qa.filter (fun j:Fin (2*l.R)=>2*l.R-m<=j.1),q2b l W j)*
       ((∏ i:Fin l.k,
         let q:=(jw j1 s).active i (v5 l.J_aux);let qPair:q22 l.P i:=⟨q,q04 q.1 s.w.1⟩;let pPair:q22 l.P i:=⟨v i,q04 (v i).1 h4.1⟩;let B:=qa.image (s.inactive i).2
         if (v i).1∈q3d l (m+1) p i then if pPair∈B then (1/l.P.V i)*(q0n l.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1)
             (q41 l W i) (q3n l W i) m (by omega) (q3d l (m+1) p i) (B.erase pPair)+
            q0n l.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1)
             (q41 l W i) (q3n l W i) m (by omega) (q3d l (m+1) p i) (insert qPair (B.erase pPair)))
           else 0
         else q00 l.P i (v i).1*(q0n l.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1)
            (q41 l W i) (q3n l W i) m (by omega) (insert (v i).1 (q3d l (m+1) p i)) B+
           q0n l.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1)
            (q41 l W i) (q3n l W i) m (by omega) (insert (v i).1 (q3d l (m+1) p i)) (insert qPair B)):ℝ):ℂ)
     else 0)=
   ∑ W:q1i l,if q4c l G Q lam (m+1) hm s.w (q0e l s hs) W/\
         W.1 (⟨2*l.R-(m+1),by omega⟩:Fin (2*l.R)).succ=h4/\
         (∀ i:Fin l.k,((jw j1 s).active i (v5 l.J_aux)).1=(q41 l W i ⟨2*l.R-(m+1),by omega⟩).1)/\
         (∀ i:Fin l.k,(v i).1=(q3n l W i ⟨2*l.R-(m+1),by omega⟩).1) then
       (((1/(((l.J_aux+1:ℕ):ℝ)^l.k))^m:ℝ):ℂ)*
       (∏ j∈qa.filter (fun j:Fin (2*l.R)=>2*l.R-(m+1)<=j.1),q2b l W j)*
       ((∏ i:Fin l.k,q0n l.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (q41 l W i) (q3n l W i) (m+1) hm (q3d l (m+1) p i) (qa.image (s.inactive i).2):ℝ):ℂ)
     else 0:=by
 let j0:Fin (2*l.R):=⟨2*l.R-(m+1),by omega⟩
 let c0:=q0e l s hs;have h5:=qh1 l;let extW (W:q1i l):q1i l:=(fun r=>if r.1<=2*l.R-(m+1) then s.w else W.1 r,fun r=>if r.1<=2*l.R-(m+1) then c0 else W.2 r);let truncW (W':q1i l):q1i l:=(fun r=>if r.1<=2*l.R-(m+1) then h4 else W'.1 r,fun r=>if r.1<=2*l.R-(m+1) then o else W'.2 r)
 have jb:∀ (W:q1i l),q4c l G Q lam m (by omega) h4 o W->
     ∀ (i:Fin l.k) (n:ℕ) (hn:n<=m) (se B),
     q0n l.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (q41 l W i) (q3n l W i) n (by omega) se B=
     q0n l.P i (fun r=>((extW W).1 r).1) (fun r=>((extW W).2 r i).1) (q41 l (extW W) i) (q3n l (extW W) i) n (by omega) se B:=by
   intro W hW i n;induction n with
   | zero=>intro _ _ _;rfl
   | succ n ihn=>
       intro hn se B;let jt:Fin (2*l.R):=⟨2*l.R-(n+1),by omega⟩
       have vc:¬ jt.castSucc.1<=2*l.R-(m+1):=(by rw[Fin.val_castSucc];dsimp[jt];omega);have vi:¬ jt.succ.1<=2*l.R-(m+1):=(by rw[Fin.val_succ];dsimp[jt];omega);have d1:(extW W).1 jt.castSucc=W.1 jt.castSucc:=qu vc;have d2:(extW W).1 jt.succ=W.1 jt.succ:=qu vi;have ht:(extW W).2 jt.castSucc=W.2 jt.castSucc:=qu vc;have hu:(extW W).2 jt.succ=W.2 jt.succ:=qu vi;have b4:Mod8bDynCfg.isSwapPair (W.2 jt.castSucc) (W.2 jt.succ):=(hW.2.2.2.2 jt (by dsimp[jt];omega)).1
       have u3:((W.2 jt.castSucc i).1 \ (W.2 jt.succ i).1).Nonempty:=fz.mp (by rw[(b4 i).1];omega)
       have u1:((W.2 jt.succ i).1 \ (W.2 jt.castSucc i).1).Nonempty:=fz.mp (by rw[(b4 i).2];omega)
       have uf:(((extW W).2 jt.castSucc i).1 \ ((extW W).2 jt.succ i).1).Nonempty:=(by rw[ht,hu];exact u3);have u2:(((extW W).2 jt.succ i).1 \ ((extW W).2 jt.castSucc i).1).Nonempty:=(by rw[ht,hu];exact u1);have vw:∀ (s1 s2:Finset ℕ) (h1:s1.Nonempty) (h2:s2.Nonempty),s1=s2->s1.min' h1=s2.min' h2:=(by rintro s1 _ h1 h2 rfl;rfl)
       have wt:q41 l (extW W) i jt=q41 l W i jt:=
         y3 (by unfold q41;dsimp only;rw[dc uf,dc u3];dsimp only;exact vw _ _ uf u3 (by rw[ht,hu]))
       have w2:q3n l (extW W) i jt=q3n l W i jt:=
         y3 (by unfold q3n;dsimp only;rw[dc u2,dc u1];dsimp only;exact vw _ _ u2 u1 (by rw[ht,hu]))
       have hb:=ihn (by omega)
       simp only[q0n];rw[show (⟨2*l.R-(n+1),by omega⟩:Fin (2*l.R))=jt from rfl,d1,d2,wt,w2]
       by_cases ha:(q3n l W i jt).1∈se
       {
rw[v8 ha,v8 ha]
by_cases hB:(⟨q3n l W i jt,q04 (q3n l W i jt).1 (W.1 jt.succ).1⟩:q22 l.P i)∈B
. rw[v8 hB,v8 hB,hb,hb]
. rw[qu hB,qu hB]}
       . rw[qu ha,qu ha,hb,hb]
 have hv:(qa.filter fun j:Fin (2*l.R)=>2*l.R-(m+1)<=j.1)=insert j0 (qa.filter fun j:Fin (2*l.R)=>2*l.R-m<=j.1):=by{
ext j;simp only[q4,qe,bg,wz,j0]
exact ⟨fun h=>if he:j.1=2*l.R-(m+1) then Or.inl (y7 he) else Or.inr (by omega),
  fun h=>by rcases h with rfl | h;exact zo;omega⟩}
 have ji:j0 ∉ qa.filter (fun j:Fin (2*l.R)=>2*l.R-m<=j.1):=by simp only[q4,qe,bg,j0];omega
 rw[<-wb,<-wb];refine cu (fun W _=>extW W) ?_ ?_ ?_ ?_
 {
intro W hW;obtain ⟨hS,c1,c2,a4,ht,hu,c3,c4⟩:=(q4.mp hW).2;have hp:(extW W).1 j0.castSucc=s.w:=v8 zo;have h8:(extW W).2 j0.castSucc=c0:=v8 zo
have hi:(extW W).1 j0.succ=h4:=by{
have : ¬ j0.succ.1<=2*l.R-(m+1):=by rw[Fin.val_succ];dsimp[j0];omega
rw[show (extW W).1 j0.succ=W.1 j0.succ from qu this,
  show j0.succ=⟨2*l.R-m,by omega⟩ from y7 (by rw[Fin.val_succ];dsimp[j0];omega)]
exact hS.2.1}
have h9:(extW W).2 j0.succ=o:=by{
have : ¬ j0.succ.1<=2*l.R-(m+1):=by rw[Fin.val_succ];dsimp[j0];omega
rw[show (extW W).2 j0.succ=W.2 j0.succ from qu this,
  show j0.succ=⟨2*l.R-m,by omega⟩ from y7 (by rw[Fin.val_succ];dsimp[j0];omega)]
exact hS.2.2.1}
have h6:Mod8bDynCfg.isSwapPair ((extW W).2 j0.castSucc) ((extW W).2 j0.succ):=by rw[h8,h9];exact uv
refine q4.mpr ⟨qe _,⟨fun r hr=>⟨v8 (by omega),v8 (by omega)⟩,
  v8 zo,v8 zo,by dsimp only[extW];rw[qu (by rw[Fin.val_last];omega)];exact hS.2.2.2.1,fun j hj=>?_⟩,
  hi,fun i=>?_,fun i=>?_⟩
. by_cases vt:j=j0
  . subst vt;unfold qdb;rw[hp,h8,hi,h9];exact ⟨uv,c1,c2,a4,ht,hu,c3,c4⟩
  . have d3:j.1≠2*l.R-(m+1):=fun h=>vt (y7 h);have ab:2*l.R-m<=j.1:=(by omega);have k0:¬ j.castSucc.1<=2*l.R-(m+1):=(by rw[Fin.val_castSucc];omega);have k1:¬ j.succ.1<=2*l.R-(m+1):=(by rw[Fin.val_succ];omega);unfold qdb;dsimp only[extW];simp only[qu k0,qu k1];exact hS.2.2.2.2 j ab
. have:=(h5 (extW W) i j0 h6).1;rw[h8,h9,hd i] at this;exact Finset.singleton_injective this
. have:=(h5 (extW W) i j0 h6).2;rw[h8,h9,hf i] at this;exact Finset.singleton_injective this}
 {
intro W1 hW1 W2 hW2 heq;have h1:=(q4.mp hW1).2.1;have h2:=(q4.mp hW2).2.1;refine yk (funext fun r=>?_) (funext fun r=>?_)
. by_cases hr:r.1<2*l.R-m
  . rw[(h1.1 r hr).1,(h2.1 r hr).1]
  . have ja:¬ r.1<=2*l.R-(m+1):=(by omega);have:=qt (fun x:q1i l=>x.1 r) heq;dsimp only[extW] at this;rwa[qu ja,qu ja] at this
. by_cases hr:r.1<2*l.R-m
  . rw[(h1.1 r hr).2,(h2.1 r hr).2]
  . have ja:¬ r.1<=2*l.R-(m+1):=(by omega);have:=qt (fun x:q1i l=>x.2 r) heq;dsimp only[extW] at this;rwa[qu ja,qu ja] at this}
 {
intro W' hW';obtain ⟨hg,w1,cv,ct⟩:=(q4.mp hW').2
have w0:=(hg.2.2.2.2 j0 zo).1;have vs:j0.castSucc=⟨2*l.R-(m+1),by omega⟩:=y7 rfl
have vu:j0.succ=⟨2*l.R-m,by omega⟩:=y7 (by rw[Fin.val_succ];dsimp[j0];omega)
have bb:W'.1 j0.castSucc=s.w:=(by rw[vs];exact hg.2.1);have j2:W'.2 j0.castSucc=c0:=(by rw[vs];exact hg.2.2.1)
have va:W'.2 j0.succ=o:=by{
funext i;apply y3;ext z
have ug:=(h5 W' i j0 w0).1;have up:=(h5 W' i j0 w0).2;rw[j2,<-cv i] at ug;rw[j2,<-ct i] at up;rw[ho i];simp only[wz,gq];constructor
. intro hz;by_cases hq:z∈(c0 i).1
  . right;refine ⟨fun hze=>?_,hq⟩;have hy:z∈(c0 i).1 \ (W'.2 j0.succ i).1:=(by rw[ug,zl];exact hze);exact (zg.mp hy).2 hz
  . left;have hy:z∈(W'.2 j0.succ i).1 \ (c0 i).1:=zg.mpr ⟨hz,hq⟩;rwa[up,zl] at hy
. rintro (rfl | ⟨hne,hq⟩)
  . exact (zg.mp (by rw[up];exact g9 _)).1
  . by_contra hno;have hy:z∈(c0 i).1 \ (W'.2 j0.succ i).1:=zg.mpr ⟨hq,hno⟩;rw[ug,zl] at hy;exact hne hy}
refine ⟨truncW W',q4.mpr ⟨qe _,⟨fun r hr=>⟨v8 (by omega),v8 (by omega)⟩,
  by dsimp only[truncW];rw[qu (by omega),<-vu];exact w1,
  by dsimp only[truncW];rw[qu (by omega),<-vu];exact va,
  by
    dsimp only[truncW];rw[qu (by rw[Fin.val_last];omega)];exact hg.2.2.2.1,fun j hj=>by
    have k0:¬ j.castSucc.1<=2*l.R-(m+1):=(by rw[Fin.val_castSucc];omega);have k1:¬ j.succ.1<=2*l.R-(m+1):=(by rw[Fin.val_succ];omega);unfold qdb;dsimp only[truncW];simp only[qu k0,qu k1]
    exact hg.2.2.2.2 j (by omega)⟩,
  by have h0:=hg.2.2.2.2 j0 zo;unfold qdb at h0;rw[bb,j2,w1,va] at h0;exact h0.2⟩,
  yk (funext fun r=>by
    dsimp only[extW,truncW]
    by_cases hr:r.1<=2*l.R-(m+1)
    {
rw[v8 hr]
by_cases k2:r.1<2*l.R-(m+1)
. exact (hg.1 r k2).1.symm
. have wv:r=⟨2*l.R-(m+1),by omega⟩:=y7 (Nat.le_antisymm hr (xa k2))
  rw[wv];exact hg.2.1.symm}
    . rw[qu hr,qu hr]) (funext fun r=>by
    dsimp only[extW,truncW]
    by_cases hr:r.1<=2*l.R-(m+1)
    {
rw[v8 hr]
by_cases k2:r.1<2*l.R-(m+1)
. exact (hg.1 r k2).2.symm
. have wv:r=⟨2*l.R-(m+1),by omega⟩:=y7 (Nat.le_antisymm hr (xa k2))
  rw[wv];exact hg.2.2.1.symm}
    . rw[qu hr,qu hr])⟩}
 {
intro W hW;have hS:=(q4.mp hW).2.1;have hp:(extW W).1 j0.castSucc=s.w:=v8 zo;have h8:(extW W).2 j0.castSucc=c0:=v8 zo
have hi:(extW W).1 j0.succ=h4:=by{
have kd:¬ j0.succ.1<=2*l.R-(m+1):=by rw[Fin.val_succ];dsimp[j0];omega
rw[show (extW W).1 j0.succ=W.1 j0.succ from qu kd,
  show j0.succ=⟨2*l.R-m,by omega⟩ from y7 (by rw[Fin.val_succ];dsimp[j0];omega)]
exact hS.2.1}
have h9:(extW W).2 j0.succ=o:=by{
have kd:¬ j0.succ.1<=2*l.R-(m+1):=by rw[Fin.val_succ];dsimp[j0];omega
rw[show (extW W).2 j0.succ=W.2 j0.succ from qu kd,
  show j0.succ=⟨2*l.R-m,by omega⟩ from y7 (by rw[Fin.val_succ];dsimp[j0];omega)]
exact hS.2.2.1}
have h6:Mod8bDynCfg.isSwapPair ((extW W).2 j0.castSucc) ((extW W).2 j0.succ):=by rw[h8,h9];exact uv
have v3:q2b l (extW W) j0=
    let d0:=Mod8bDynCfg.swapSharedD c0 o;let b0:=Mod8bDynCfg.swapDiffProd c0 o;let a0:=Mod8bDynCfg.swapDiffProd o c0
    ((l.D/(d0:ℝ):ℝ):ℂ)*(jv l.j a0:ℂ)*(jv l.j b0:ℂ)*q2k l.b l.A0 l.L l.Y (q21 s.w.1 h4.1/(d0:ℤ)) (a0:ℤ) (b0:ℤ):=by
  unfold q2b;rw[hp,h8,hi,h9]
have hl:(∏ j∈qa.filter (fun j:Fin (2*l.R)=>2*l.R-m<=j.1),q2b l W j)=∏ j∈qa.filter (fun j:Fin (2*l.R)=>2*l.R-m<=j.1),q2b l (extW W) j:=vx rfl fun j hj=>by
    have dt:=(q4.mp hj).2;have k0:¬ j.castSucc.1<=2*l.R-(m+1):=(by rw[Fin.val_castSucc];omega);have k1:¬ j.succ.1<=2*l.R-(m+1):=(by rw[Fin.val_succ];omega);unfold q2b;dsimp only[extW];simp only[qu k0,qu k1]
rw[hv,zm ji,<-hl,v3]
have hw:(∏ i:Fin l.k,q0n l.P i (fun r=>((extW W).1 r).1) (fun r=>((extW W).2 r i).1) (q41 l (extW W) i) (q3n l (extW W) i) (m+1) hm (q3d l (m+1) p i) (qa.image (s.inactive i).2))=∏ i:Fin l.k,
      let q:=(jw j1 s).active i (v5 l.J_aux);let qPair:q22 l.P i:=⟨q,q04 q.1 s.w.1⟩;let pPair:q22 l.P i:=⟨v i,q04 (v i).1 h4.1⟩;let B:=qa.image (s.inactive i).2
      if (v i).1∈q3d l (m+1) p i then if pPair∈B then (1/l.P.V i)*(q0n l.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1)
          (q41 l W i) (q3n l W i) m (by omega) (q3d l (m+1) p i) (B.erase pPair)+
         q0n l.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1)
          (q41 l W i) (q3n l W i) m (by omega) (q3d l (m+1) p i) (insert qPair (B.erase pPair)))
        else 0
      else q00 l.P i (v i).1*(q0n l.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1)
         (q41 l W i) (q3n l W i) m (by omega) (insert (v i).1 (q3d l (m+1) p i)) B+
        q0n l.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1)
         (q41 l W i) (q3n l W i) m (by omega) (insert (v i).1 (q3d l (m+1) p i)) (insert qPair B)):=
  vx rfl fun i _=>by{
have wt:q41 l (extW W) i j0=(jw j1 s).active i (v5 l.J_aux):=y3 (by
  have:=(h5 (extW W) i j0 h6).1;rw[h8,h9,hd i] at this;exact (Finset.singleton_injective this).symm)
have w2:q3n l (extW W) i j0=v i:=y3 (by
  have:=(h5 (extW W) i j0 h6).2;rw[h8,h9,hf i] at this;exact (Finset.singleton_injective this).symm)
have hb:=jb W hS i m zo;simp only[q0n];rw[show (⟨2*l.R-(m+1),by omega⟩:Fin (2*l.R))=j0 from rfl,wt,w2,hp,hi]
by_cases ha:(v i).1∈q3d l (m+1) p i
. rw[v8 ha,v8 ha]
  by_cases hB:(⟨v i,q04 (v i).1 h4.1⟩:q22 l.P i)∈qa.image (s.inactive i).2
  . rw[v8 hB,v8 hB,<-hb,<-hb]
  . rw[qu hB,qu hB]
. rw[qu ha,qu ha,<-hb,<-hb]}
rw[hw];ring}
private lemma qna (o:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
   (lam:Fin o.k->ℝ) (M0 m:ℕ) (hm:m+1<=2*o.R)
   (p:Fin (q0y o)->ℕ) (s:js o M0) (hs:q0p s)
   (wv:q79 o (m+1) p)
   (h04:∀ x y:Fin (q0y o),x.1< q03 o (m+1)->y.1< q03 o (m+1)->p x=p y->x=y)
   (h8:∀ i:Fin o.k,∀ l:Fin (s.inactive i).1.1,((s.inactive i).2 l).1.1∈q3d o (m+1) p i)
   (j2:∀ i:Fin o.k,(q0e o s hs i).1⊆q3d o (m+1) p i)
   (h05:(∑ i:Fin o.k,(s.inactive i).1.1)+(m+1)*o.k<=M0)
   (ih:∀ (hm':m<=2*o.R) (p':Fin (q0y o)->ℕ) (s':js o M0) (hs':q0p s'),q79 o m p'->(∀ x y:Fin (q0y o),x.1< q03 o m->y.1< q03 o m->p' x=p' y->x=y)->(∀ i:Fin o.k,∀ l:Fin (s'.inactive i).1.1,((s'.inactive i).2 l).1.1∈q3d o m p' i)->(∀ i:Fin o.k,(q0e o s' hs' i).1⊆q3d o m p' i)->(∑ i:Fin o.k,(s'.inactive i).1.1)+m*o.k<=M0->q24 o G Q lam M0 m hm' p' s'=∑ W:q1i o,if q4c o G Q lam m hm' s'.w (q0e o s' hs') W then (((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^m:ℝ):ℂ)*(∏ j∈qa.filter (fun j:Fin (2*o.R)=>2*o.R-m<=j.1),q2b o W j)*((∏ i:Fin o.k,q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (q41 o W i) (q3n o W i) m hm' (q3d o m p' i) (qa.image (s'.inactive i).2):ℝ):ℂ) else 0)
   (h5:q19 o) (h3:q0l o) (h0:(i:Fin o.k)->q01 o.P i) :
   (∑ Sset:Finset (Fin o.k),∑ Iset:Finset (Fin o.k),∑ mt:(i:Fin o.k)->q0s o.P M0 i,
     let v:=q9n o s h5 h3 h0 mt
     if q0p v/\∀ i:Fin o.k,(h0 i).1 ∉ (q0e o s hs i).1 then q05 o G Q lam (jw h5 s) v*((∏ i:Fin o.k,
           let q:=(jw h5 s).active i (v5 o.J_aux);let denom:=q00 o.P i q.1*(1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1
           q09 o.P i (decide (i∈Sset)) (decide (i∈Iset)) (s.inactive i) (mt i)
             q (h0 i) (q04 q.1 s.w.1).1 (q04 (h0 i).1 h3.1).1/denom:ℝ):ℂ)*
         q24 o G Q lam M0 m (by omega) (q0c o p ⟨2*o.R-(m+1),by omega⟩ Iset v) v
     else 0)=
   ∑ W:q1i o,if q4c o G Q lam (m+1) hm s.w (q0e o s hs) W/\
         W.1 (⟨2*o.R-(m+1),by omega⟩:Fin (2*o.R)).succ=h3/\
         (∀ i:Fin o.k,((jw h5 s).active i (v5 o.J_aux)).1=(q41 o W i ⟨2*o.R-(m+1),by omega⟩).1)/\
         (∀ i:Fin o.k,(h0 i).1=(q3n o W i ⟨2*o.R-(m+1),by omega⟩).1) then
       (((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^m:ℝ):ℂ)*
       (∏ j∈qa.filter (fun j:Fin (2*o.R)=>2*o.R-(m+1)<=j.1),q2b o W j)*
       ((∏ i:Fin o.k,q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (q41 o W i) (q3n o W i) (m+1) hm (q3d o (m+1) p i) (qa.image (s.inactive i).2):ℝ):ℂ)
     else 0:=by
 let j0:Fin (2*o.R):=⟨2*o.R-(m+1),by omega⟩
 let c0:=q0e o s hs
 let pickQ (W:q1i o) (i:Fin o.k) (j:Fin (2*o.R)):q01 o.P i:=if h:((W.2 j.castSucc i).1 \ (W.2 j.succ i).1).Nonempty then ⟨((W.2 j.castSucc i).1 \ (W.2 j.succ i).1).min' h,(qh.mp (W.2 j.castSucc i).2).1 (zg.mp (Finset.min'_mem _ h)).1⟩
   else have hd:(W.2 0 i).1.Nonempty:=fz.mp (by rw[(qh.mp (W.2 0 i).2).2];omega)
     ⟨(W.2 0 i).1.min' hd,(qh.mp (W.2 0 i).2).1 (Finset.min'_mem _ hd)⟩
 let pickP (W:q1i o) (i:Fin o.k) (j:Fin (2*o.R)):q01 o.P i:=if h:((W.2 j.succ i).1 \ (W.2 j.castSucc i).1).Nonempty then ⟨((W.2 j.succ i).1 \ (W.2 j.castSucc i).1).min' h,(qh.mp (W.2 j.succ i).2).1 (zg.mp (Finset.min'_mem _ h)).1⟩
   else have hd:(W.2 0 i).1.Nonempty:=fz.mp (by rw[(qh.mp (W.2 0 i).2).2];omega)
     ⟨(W.2 0 i).1.min' hd,(qh.mp (W.2 0 i).2).1 (Finset.min'_mem _ hd)⟩
 let seenOf (m':ℕ) (p':Fin (q0y o)->ℕ) (i:Fin o.k):Finset ℕ:=(qa.filter fun x:Fin (q0y o)=>x.1< q03 o m'/\p' x< q5d o/\q0r o x=i).image p'
 let mkV (πL':q19 o) (wN:q0l o) (pN:(i:Fin o.k)->q01 o.P i)
     (mt:(i:Fin o.k)->q0s o.P M0 i):js o M0:=
   ⟨wN,fun i=>Fin.lastCases (pN i) (fun h=>(jw πL' s).active i h.castSucc),mt⟩
 have vw:∀ W i j,Mod8bDynCfg.isSwapPair (W.2 j.castSucc) (W.2 j.succ)->(W.2 j.castSucc i).1 \ (W.2 j.succ i).1={(pickQ W i j).1}/\(W.2 j.succ i).1 \ (W.2 j.castSucc i).1={(pickP W i j).1}:=qh1 o;have ja:=qnb o G Q lam (M0:=M0);have b4:=qji o (M0:=M0);have jt:=(q6f h5 s).mpr hs
 have hf:∀ i:Fin o.k,((jw h5 s).active i (v5 o.J_aux)).1∈(c0 i).1:=fun i=>by
   dsimp[c0,q0e,jw];exact ch _ (qe _)
 have hj:q03 o m=q03 o (m+1)+o.k:=by
   unfold q03;have u1:2*o.R-m=(2*o.R-(m+1))+1:=(by omega);rw[u1,lk,zf,p6]
 have v1:∀ i:Fin o.k,(s.inactive i).1.1+1<=M0:=fun i=>by
   have:=gn (f:=fun r:Fin o.k=>(s.inactive r).1.1) (fun _ _=>Nat.zero_le _) (qe i);have:=o.hk;nlinarith
 change ∀ i:Fin o.k,∀ l:Fin (s.inactive i).1.1,((s.inactive i).2 l).1.1∈seenOf (m+1) p i at h8;change ∀ i:Fin o.k,(q0e o s hs i).1⊆seenOf (m+1) p i at j2
 change ∀ (hm':m<=2*o.R) (p':Fin (q0y o)->ℕ) (s':js o M0) (hs':q0p s'),q79 o m p'->(∀ x y:Fin (q0y o),x.1< q03 o m->y.1< q03 o m->p' x=p' y->x=y)->(∀ i:Fin o.k,∀ l:Fin (s'.inactive i).1.1,((s'.inactive i).2 l).1.1∈seenOf m p' i)->(∀ i:Fin o.k,(q0e o s' hs' i).1⊆seenOf m p' i)->(∑ i:Fin o.k,(s'.inactive i).1.1)+m*o.k<=M0->q24 o G Q lam M0 m hm' p' s'=∑ W:q1i o,if q4c o G Q lam m hm' s'.w (q0e o s' hs') W then (((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^m:ℝ):ℂ)*(∏ j∈qa.filter (fun j:Fin (2*o.R)=>2*o.R-m<=j.1),q2b o W j)*((∏ i:Fin o.k,q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (pickQ W i) (pickP W i) m hm' (seenOf m p' i) (qa.image (s'.inactive i).2):ℝ):ℂ)
         else 0 at ih
 change (∑ Sset:Finset (Fin o.k),∑ Iset:Finset (Fin o.k),∑ mt:(i:Fin o.k)->q0s o.P M0 i,
     let v:=mkV h5 h3 h0 mt
     if q0p v/\∀ i:Fin o.k,(h0 i).1 ∉ (c0 i).1 then q05 o G Q lam (jw h5 s) v*((∏ i:Fin o.k,
           let q:=(jw h5 s).active i (v5 o.J_aux);let denom:=q00 o.P i q.1*(1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1
           q09 o.P i (decide (i∈Sset)) (decide (i∈Iset)) (s.inactive i) (mt i)
             q (h0 i) (q04 q.1 s.w.1).1 (q04 (h0 i).1 h3.1).1/denom:ℝ):ℂ)*
         q24 o G Q lam M0 m (by omega) (q0c o p j0 Iset v) v
     else 0)=
   ∑ W:q1i o,if q4c o G Q lam (m+1) hm s.w c0 W/\W.1 j0.succ=h3/\(∀ i:Fin o.k,((jw h5 s).active i (v5 o.J_aux)).1=(pickQ W i j0).1)/\(∀ i:Fin o.k,(h0 i).1=(pickP W i j0).1) then (((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^m:ℝ):ℂ)*(∏ j∈qa.filter (fun j:Fin (2*o.R)=>2*o.R-(m+1)<=j.1),q2b o W j)*((∏ i:Fin o.k,q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (pickQ W i) (pickP W i) (m+1) hm (seenOf (m+1) p i) (qa.image (s.inactive i).2):ℝ):ℂ)
     else 0
 by_cases h7:∀ i:Fin o.k,(h0 i).1 ∉ (c0 i).1
 {
let h4:o.PhysPrimeTuple:=fun i=>⟨insert (h0 i).1 ((c0 i).1.erase ((jw h5 s).active i (v5 o.J_aux)).1),qh.mpr ⟨fun z hz=>by
      rcases wz.mp hz with rfl | hz';exact (h0 i).2
      exact (qh.mp (c0 i).2).1 (yy hz'),by
      rw[fy (fun h=>h7 i (yy h)),uc (hf i),(qh.mp (c0 i).2).2];omega⟩⟩
have ht:∀ i,(c0 i).1 \ (h4 i).1={((jw h5 s).active i (v5 o.J_aux)).1}:=fun i=>by{
ext z;simp only[h4,zg,wz,gq,zl]
exact ⟨fun ⟨hz,hn⟩=>by_contra fun hd=>hn (Or.inr ⟨hd,hz⟩),
  by rintro rfl;exact ⟨hf i,fun h=>by rcases h with he | ⟨hn,_⟩;exact h7 i (he ▸ hf i);exact hn rfl⟩⟩}
have hu:∀ i,(h4 i).1 \ (c0 i).1={(h0 i).1}:=fun i=>by
  ext z;simp only[h4,zg,wz,gq,zl];exact ⟨fun ⟨h,hn⟩=>by rcases h with rfl | ⟨_,hz⟩;rfl;exact cy hz hn,by rintro rfl;exact ⟨Or.inl rfl,h7 i⟩⟩
have h0h:Mod8bDynCfg.isSwapPair c0 h4:=fun i=>by rw[ht i,hu i];simp
have hq:∀ mt (hv:q0p (mkV h5 h3 h0 mt)),q0e o (mkV h5 h3 h0 mt) hv=h4:=fun mt hv=>by{
funext i;apply y3;ext z
simp only[q0e,mkV,h4,c0,vl,qe,bg,wz,gq]
refine ⟨fun ⟨h,hh⟩=>by
    revert hh
    refine Fin.lastCases (fun hh=>Or.inl (by simp only[Fin.lastCases_last] at hh;exact hh.symm))
      (fun h' hh=>Or.inr ⟨fun he=>xf h' ((List.nodup_ofFn.mp (List.nodup_append.mp (jt.1 i)).1)
         (by simp only[Fin.lastCases_castSucc] at hh;exact hh.trans he)),
      ⟨(h5 i) h'.castSucc,by simp only[Fin.lastCases_castSucc] at hh;exact hh⟩⟩) h,
  fun h=>by
    rcases h with rfl | ⟨hd,⟨h,rfl⟩⟩
    . exact ⟨v5 o.J_aux,by simp only[Fin.lastCases_last]⟩
    . obtain ⟨h',g2⟩:=Fin.exists_castSucc_eq.mpr (show (h5 i).symm h≠v5 o.J_aux from
        fun he=>hd (by dsimp[jw];rw[<-he];simp))
      exact ⟨h'.castSucc,by simp only[Fin.lastCases_castSucc];dsimp only[jw];rw[g2,Equiv.apply_symm_apply]⟩⟩}
have vi:∀ mt (hv:q0p (mkV h5 h3 h0 mt)),q05 o G Q lam (jw h5 s) (mkV h5 h3 h0 mt)=if o.D<=(Mod8bDynCfg.swapSharedD c0 h4:ℝ)/\(Mod8bDynCfg.swapSharedD c0 h4:ℝ)<2*o.D/\((Mod8bDynCfg.swapSharedD c0 h4:ℕ):ℤ) ∣ q21 s.w.1 h3.1/\q0m o G Q s.w.1/\q0m o G Q h3.1/\q08 o lam (q0q c0) (q1d (G.a3 Q.2.2) s.w.1)/\q08 o lam (q0q h4) (q1d (G.a3 Q.2.2) h3.1) then
      let d0:=Mod8bDynCfg.swapSharedD c0 h4;let b0:=Mod8bDynCfg.swapDiffProd c0 h4;let a0:=Mod8bDynCfg.swapDiffProd h4 c0
      ((o.D/(d0:ℝ):ℝ):ℂ)*(jv o.j a0:ℂ)*(jv o.j b0:ℂ)*q2k o.b o.A0 o.L o.Y (q21 s.w.1 h3.1/(d0:ℤ)) (a0:ℤ) (b0:ℤ)
    else 0:=fun mt hv=>by
  have f6:(∏ i:Fin o.k,∏ h:Fin o.J_aux,((jw h5 s).active i h.castSucc).1)=Mod8bDynCfg.swapSharedD c0 h4:=by{
unfold Mod8bDynCfg.swapSharedD;refine vx rfl fun i _=>?_;have d1:=(List.nodup_append.mp (jt.1 i)).1
have hi:(c0 i).1∩(h4 i).1=qa.image (fun h:Fin o.J_aux=>((jw h5 s).active i h.castSucc).1):=by{
ext z;simp only[h4,c0,q0e,m8,wz,gq,vl,qe,bg];constructor
. rintro ⟨⟨h,rfl⟩,hc⟩
  rcases hc with he | ⟨hd,_⟩
  . exact cy (ch _ (qe h)) (he ▸ h7 i)
  {
obtain ⟨h',g2⟩:=Fin.exists_castSucc_eq.mpr (show (h5 i).symm h≠v5 o.J_aux from
 fun he=>hd (by dsimp[jw];rw[<-he];simp))
exact ⟨h',by dsimp only[jw];rw[g2,Equiv.apply_symm_apply]⟩}
. rintro ⟨h',rfl⟩;exact ⟨⟨(h5 i) h'.castSucc,rfl⟩,Or.inr ⟨fun he=>xf h' ((List.nodup_ofFn.mp d1) he),⟨(h5 i) h'.castSucc,rfl⟩⟩⟩}
rw[hi,aj (fun a _ b _ h=>Fin.castSucc_injective _ ((List.nodup_ofFn.mp d1) h))]}
  have f4:(∏ i,((jw h5 s).active i (v5 o.J_aux)).1)=Mod8bDynCfg.swapDiffProd c0 h4:=by
    unfold Mod8bDynCfg.swapDiffProd;exact vx rfl fun i _=>by rw[ht i,mc]
  have e2:(∏ i,(h0 i).1)=Mod8bDynCfg.swapDiffProd h4 c0:=by
    unfold Mod8bDynCfg.swapDiffProd;exact vx rfl fun i _=>by rw[hu i,mc]
  unfold q05 q4s q14;dsimp only[mkV];simp only[Fin.lastCases_last];rw[qcw,b4 s hs,b4 _ hv,hq mt hv,f6,f4,e2];have h02:∀ i,(jw h5 s).active i (v5 o.J_aux)≠h0 i:=fun i h=>h7 i (h ▸ hf i);have h0a:(q0m o G Q (jw h5 s).w.1/\q0m o G Q h3.1/\q08 o lam (q0q (q0e o s hs)) (q1d (G.a3 Q.2.2) (jw h5 s).w.1)/\q08 o lam (q0q h4) (q1d (G.a3 Q.2.2) h3.1)/\(∀ i:Fin o.k,(jw h5 s).active i (v5 o.J_aux)≠h0 i)/\o.D<=(Mod8bDynCfg.swapSharedD c0 h4:ℝ)/\(Mod8bDynCfg.swapSharedD c0 h4:ℝ)<2*o.D/\((Mod8bDynCfg.swapSharedD c0 h4:ℕ):ℤ) ∣ q21 (jw h5 s).w.1 h3.1)<->(o.D<=(Mod8bDynCfg.swapSharedD c0 h4:ℝ)/\(Mod8bDynCfg.swapSharedD c0 h4:ℝ)<2*o.D/\((Mod8bDynCfg.swapSharedD c0 h4:ℕ):ℤ) ∣ q21 s.w.1 h3.1/\q0m o G Q s.w.1/\q0m o G Q h3.1/\q08 o lam (q0q c0) (q1d (G.a3 Q.2.2) s.w.1)/\q08 o lam (q0q h4) (q1d (G.a3 Q.2.2) h3.1)):=⟨fun h1=>⟨h1.2.2.2.2.2.1,h1.2.2.2.2.2.2.1,h1.2.2.2.2.2.2.2,h1.1,h1.2.1,h1.2.2.1,h1.2.2.2.1⟩,fun h2=>⟨h2.2.2.2.1,h2.2.2.2.2.1,h2.2.2.2.2.2.1,h2.2.2.2.2.2.2,h02,h2.1,h2.2.1,h2.2.2.1⟩⟩;exact if_congr h0a rfl rfl
let Istar:Finset (Fin o.k):=qa.filter fun i:Fin o.k=>(h0 i).1∈seenOf (m+1) p i
let h6:Fin (q0y o)->ℕ:=fun x=>if o.k*(o.J_aux+1)+j0.1*o.k<=x.1/\x.1< o.k*(o.J_aux+1)+(j0.1+1)*o.k then if q0r o x∈Istar then q5d o+x.1 else (h0 (q0r o x)).1
  else p x
have u3:∀ mt,q0c o p j0 Istar (mkV h5 h3 h0 mt)=h6:=fun _=>
  funext fun x=>by unfold q0c;dsimp only[h6,mkV];simp only[Fin.lastCases_last]
have hw:∀ i,seenOf m h6 i=if (h0 i).1∈seenOf (m+1) p i then seenOf (m+1) p i else insert (h0 i).1 (seenOf (m+1) p i):=fun i=>by{
have uv:∀ x:Fin (q0y o),x.1< q03 o (m+1)->¬ (o.k*(o.J_aux+1)+j0.1*o.k<=x.1/\x.1< o.k*(o.J_aux+1)+(j0.1+1)*o.k):=
  fun x hx=>by unfold q03 at hx;dsimp[j0];omega
by_cases ji:(h0 i).1∈seenOf (m+1) p i
. rw[v8 ji];ext z;simp only[seenOf,vl,q4,qe,bg]
  refine ⟨fun ⟨x,⟨hxm,hxs,hxg⟩,hpx⟩=>?_,fun ⟨x,⟨hlt,hxs,hxg⟩,hpx⟩=>
    ⟨x,⟨by omega,by dsimp[h6];rw[qu (uv x hlt)];exact hxs,hxg⟩,by dsimp[h6];rw[qu (uv x hlt)];exact hpx⟩⟩
  by_cases hlt:x.1< q03 o (m+1)
  . dsimp[h6] at hxs hpx;rw[qu (uv x hlt)] at hxs hpx;exact ⟨x,⟨hlt,hxs,hxg⟩,hpx⟩
  {
have hin:o.k*(o.J_aux+1)+j0.1*o.k<=x.1/\x.1< o.k*(o.J_aux+1)+(j0.1+1)*o.k:=by
  rw[hj] at hxm;unfold q03 at hlt hxm;dsimp[j0];rw[lk,zf];omega
have wt:i∈Istar:=q4.mpr ⟨qe _,ji⟩;dsimp[h6] at hxs;rw[v8 hin,hxg,v8 wt] at hxs;omega}
. rw[qu ji];ext z;simp only[seenOf,wz,vl,q4,qe,bg];refine ⟨fun ⟨x,⟨hxm,hxs,hxg⟩,hpx⟩=>?_,fun h=>?_⟩
  {
by_cases hlt:x.1< q03 o (m+1)
. dsimp[h6] at hxs hpx;rw[qu (uv x hlt)] at hxs hpx;exact Or.inr ⟨x,⟨hlt,hxs,hxg⟩,hpx⟩
. have hin:o.k*(o.J_aux+1)+j0.1*o.k<=x.1/\x.1< o.k*(o.J_aux+1)+(j0.1+1)*o.k:=by
    rw[hj] at hxm;unfold q03 at hlt hxm;dsimp[j0];rw[lk,zf];omega
  have hl:i ∉ Istar:=fun h=>ji (q4.mp h).2;dsimp[h6] at hpx;rw[v8 hin,hxg,qu hl] at hpx;exact Or.inl hpx.symm}
  {
rcases h with rfl | ⟨x,⟨hlt,hxs,hxg⟩,hpx⟩
. let y:=q0g o j0 i
  have jb:o.k*(o.J_aux+1)+j0.1*o.k<=y.1/\y.1< o.k*(o.J_aux+1)+(j0.1+1)*o.k:=by dsimp[y,q0g];have:=i.2;rw[lk,zf];omega
  have c4:q0r o y=i:=by{
unfold q0r;split_ifs with hlt
. dsimp only[y,q0g] at hlt;omega
. apply y7;dsimp only[y,q0g];rw[p6,fw,wy j0.1 o.k,ln,cn i.2]}
  have hl:i ∉ Istar:=fun h=>ji (q4.mp h).2
  exact ⟨y,⟨by rw[hj];dsimp[y,q0g,q03,j0];have:=i.2;omega,
    by dsimp[h6];rw[v8 jb,c4,qu hl];exact q6a o i (h0 i),c4⟩,
    by dsimp[h6];rw[v8 jb,c4,qu hl]⟩
. exact ⟨x,⟨by omega,by dsimp[h6];rw[qu (uv x hlt)];exact hxs,hxg⟩,by dsimp[h6];rw[qu (uv x hlt)];exact hpx⟩}}
have v3:∀ x y:Fin (q0y o),x.1< q03 o m->y.1< q03 o m->h6 x=h6 y->x=y:=by{
intro x y hx hy va
have c1:∀ z:Fin (q0y o),z.1< q03 o (m+1)->h6 z=p z:=fun z hz=>by
  dsimp[h6];rw[qu];unfold q03 at hz;dsimp[j0];omega
have k1:∀ a b:Fin (q0y o),a.1< q03 o (m+1)->¬ b.1< q03 o (m+1)->b.1< q03 o m->h6 a≠h6 b:=fun a b ha hnb hb he=>by{
have h06:o.k*(o.J_aux+1)+j0.1*o.k<=b.1/\b.1< o.k*(o.J_aux+1)+(j0.1+1)*o.k:=(by rw[hj] at hb;unfold q03 at hnb hb;dsimp[j0];rw[lk,zf];omega);rw[c1 a ha] at he;dsimp[h6] at he;rw[v8 h06] at he;split_ifs at he with hbI
. rcases wv.1 a ha with ⟨_,_⟩ | hS;omega;omega
. rcases wv.1 a ha with ⟨has,hap⟩ | hS
  {
have h08:q0r o a=q0r o b:=by
  by_contra hd;exact wr.mp (o.P.disjoint_pools _ _ hd) hap (he ▸ (h0 _).2)
exact hbI (q4.mpr ⟨qe _,vl.mpr ⟨a,q4.mpr ⟨qe _,ha,has,h08⟩,he⟩⟩)}
  . have:=q6a o _ (h0 (q0r o b));omega}
by_cases c2:x.1< q03 o (m+1) <;> by_cases c3:y.1< q03 o (m+1)
. exact h04 x y c2 c3 (by rw[<-c1 x c2,<-c1 y c3,va])
. exact cy va (k1 x y c2 c3 hy)
. exact cy va.symm (k1 y x c3 c2 hx)
. have dq:o.k*(o.J_aux+1)+j0.1*o.k<=x.1/\x.1< o.k*(o.J_aux+1)+(j0.1+1)*o.k:=by
    rw[hj] at hx;unfold q03 at c2 hx;dsimp[j0];rw[lk,zf];omega
  have jb:o.k*(o.J_aux+1)+j0.1*o.k<=y.1/\y.1< o.k*(o.J_aux+1)+(j0.1+1)*o.k:=by rw[hj] at hy;unfold q03 at c3 hy;dsimp[j0];rw[lk,zf];omega
  have hgi:q0r o x=q0r o y->x=y:=fun hg=>by{
have h1:=qt Fin.val hg;unfold q0r at h1;rw[ll (by omega),ll (by omega)] at h1;dsimp only at h1
have hrx:(x.1-o.k*(o.J_aux+1)) % o.k=x.1-(o.k*(o.J_aux+1)+j0.1*o.k):=by
  rw[show x.1-o.k*(o.J_aux+1)=(x.1-(o.k*(o.J_aux+1)+j0.1*o.k))+j0.1*o.k by omega,
    rl,cn (by rw[lk,zf] at dq;omega)]
have hry:(y.1-o.k*(o.J_aux+1)) % o.k=y.1-(o.k*(o.J_aux+1)+j0.1*o.k):=by
  rw[show y.1-o.k*(o.J_aux+1)=(y.1-(o.k*(o.J_aux+1)+j0.1*o.k))+j0.1*o.k by omega,
    rl,cn (by rw[lk,zf] at jb;omega)]
rw[hrx,hry] at h1;exact y7 (by omega)}
  dsimp[h6] at va;rw[v8 dq,v8 jb] at va;split_ifs at va
  . exact y7 (by omega)
  . have:=q6a o _ (h0 (q0r o y));omega
  . have:=q6a o _ (h0 (q0r o x));omega
  . exact hgi (by_contra fun hd=>wr.mp (o.P.disjoint_pools _ _ hd) (h0 _).2 (va ▸ (h0 _).2))}
have w0:∀ (Sset:Finset (Fin o.k)) Iset mt,Iset≠Istar->(if q0p (mkV h5 h3 h0 mt)/\∀ i,(h0 i).1 ∉ (c0 i).1 then q05 o G Q lam (jw h5 s) (mkV h5 h3 h0 mt)*((∏ i:Fin o.k,
          let q:=(jw h5 s).active i (v5 o.J_aux);let denom:=q00 o.P i q.1*(1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1
          q09 o.P i (decide (i∈Sset)) (decide (i∈Iset)) (s.inactive i) (mt i)
           q (h0 i) (q04 q.1 s.w.1).1 (q04 (h0 i).1 h3.1).1/denom:ℝ):ℂ)*
        q24 o G Q lam M0 m (by omega) (q0c o p j0 Iset (mkV h5 h3 h0 mt)) (mkV h5 h3 h0 mt)
    else 0)=0:=fun Sset Iset mt hneI=>by
  split_ifs with hv
  {
have g1:∃ i:Fin o.k,(i∈Iset/\(h0 i).1 ∉ seenOf (m+1) p i)\/(i ∉ Iset/\(h0 i).1∈seenOf (m+1) p i):=by
  by_contra ha;push Not at ha;apply hneI;ext i;simp only[Istar,q4,qe,bg];exact ⟨fun h=>(ha i).1 h,fun h=>by_contra fun hn=>(ha i).2 hn h⟩
rcases g1 with ⟨i,⟨wt,hp_not⟩ | ⟨hi_not,hp_in⟩⟩
. have h0i:q09 o.P i (decide (i∈Sset)) (decide (i∈Iset)) (s.inactive i) (mt i)
      ((jw h5 s).active i (v5 o.J_aux)) (h0 i)
      (q04 ((jw h5 s).active i (v5 o.J_aux)).1 s.w.1).1 (q04 (h0 i).1 h3.1).1=0:=by
    rw[decide_eq_true wt];cases decide (i∈Sset) <;> simp only[q09] <;> split_ifs with hlen
    {
rw[mo.mpr ?_,cr]
. simp
. intro r _ h;exact hp_not ((qt Subtype.val h.1) ▸ h8 i _)}
    . rfl
    {
rw[mo.mpr ?_,cr]
. simp
. intro rp _ h;exact hp_not ((qt Subtype.val h.1) ▸ h8 i _)}
    . rfl
  rw[ca (qe i) (by dsimp only;rw[h0i,zero_div]),fm,zk,zn]
. obtain ⟨x,hx,hpx⟩:=vl.mp hp_in;have hxb:=(q4.mp hx).2
  let y:=q0g o j0 i;have jb:o.k*(o.J_aux+1)+j0.1*o.k<=y.1/\y.1< o.k*(o.J_aux+1)+(j0.1+1)*o.k:=(by dsimp[y,q0g];have:=i.2;rw[lk,zf];omega)
  have c4:q0r o y=i:=by{
unfold q0r;split_ifs with hlt
. dsimp only[y,q0g] at hlt;omega
. apply y7;dsimp only[y,q0g];rw[p6,fw,wy j0.1 o.k,ln,cn i.2]}
  have hpy:q0c o p j0 Iset (mkV h5 h3 h0 mt) y=(h0 i).1:=by unfold q0c;rw[v8 jb,c4,qu hi_not];simp[mkV]
  have h0d:q0c o p j0 Iset (mkV h5 h3 h0 mt) x=(h0 i).1:=by
    unfold q0c;rw[qu (by unfold q03 at hxb;dsimp[j0];omega)];exact hpx
  rw[ja m (by omega) _ _ ⟨x,y,by omega,by rw[hj];dsimp[y,q0g,q03,j0];have:=i.2;omega,
    fun h=>by have:=hxb.1;rw[h] at this;unfold q03 at this;dsimp[j0] at jb;omega,h0d.trans hpy.symm⟩,zk]}
  . rfl
have f5:(∑ Sset,∑ Iset,∑ mt,_)=∑ Sset,∑ mt,if q0p (mkV h5 h3 h0 mt) then q05 o G Q lam (jw h5 s) (mkV h5 h3 h0 mt)*((∏ i:Fin o.k,
          let q:=(jw h5 s).active i (v5 o.J_aux);let denom:=q00 o.P i q.1*(1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1
          q09 o.P i (decide (i∈Sset)) (decide (i∈Istar)) (s.inactive i) (mt i)
           q (h0 i) (q04 q.1 s.w.1).1 (q04 (h0 i).1 h3.1).1/denom:ℝ):ℂ)*
        q24 o G Q lam M0 m (by omega) h6 (mkV h5 h3 h0 mt)
    else 0:=q6 rfl fun Sset _=>
  (yo Istar (fun Iset _ hd=>qx fun mt _=>w0 Sset Iset mt hd)
    (fun h=>cy (qe _) h)).trans (q6 rfl fun mt _=>by simp[h7,u3 mt])
rw[f5]
have ho:∀ (Sset:Finset (Fin o.k)) (mt:(i:Fin o.k)->q0s o.P M0 i),(∀ i,q09 o.P i (decide (i∈Sset)) (decide (i∈Istar)) (s.inactive i) (mt i) ((jw h5 s).active i (v5 o.J_aux)) (h0 i) (q04 ((jw h5 s).active i (v5 o.J_aux)).1 s.w.1).1 (q04 (h0 i).1 h3.1).1≠0)->(∑ i:Fin o.k,(mt i).1.1)+m*o.k<=M0/\∀ i l,((mt i).2 l).1.1∈seenOf m h6 i:=fun Sset mt hnz=>by{
have hli:∀ i,(mt i).1.1<=(s.inactive i).1.1+1/\∀ l,((mt i).2 l).1.1∈seenOf m h6 i:=fun i=>by{
have hl:=hnz i
have u1:∀ z∈seenOf (m+1) p i,z∈seenOf m h6 i:=fun z hz=>by{
rw[hw i];split_ifs
. exact hz
. exact qv hz}
have hqs:((jw h5 s).active i (v5 o.J_aux)).1∈seenOf m h6 i:=u1 _ (j2 i (hf i))
cases hS:decide (i∈Sset) <;> cases hI:decide (i∈Istar) <;> simp only[hS,hI,q09] at hl
. split_ifs at hl with he
  . rw[<-he];exact ⟨by omega,fun l=>u1 _ (h8 i l)⟩
  . exact cy rfl hl
. split_ifs at hl with hlen
  {
have hd:(qa.filter fun r:Fin ((mt i).1.1+1)=>((s.inactive i).2 ⟨r.1,hlen ▸ r.2⟩).1=h0 i/\((s.inactive i).2 ⟨r.1,hlen ▸ r.2⟩).2.1=(q04 (h0 i).1 h3.1).1/\∀ j:Fin (mt i).1.1,(mt i).2 j=(s.inactive i).2 ⟨(r.succAbove j).1,hlen ▸ (r.succAbove j).2⟩).Nonempty:=
  m5.mpr fun he=>by rw[he,cr] at hl;simp at hl
obtain ⟨r,hr⟩:=hd;exact ⟨by omega,fun l=>by rw[(q4.mp hr).2.2.2 l];exact u1 _ (h8 i _)⟩}
  . exact cy rfl hl
. split_ifs at hl with hlen
  {
have hd:(qa.filter fun r:Fin ((s.inactive i).1.1+1)=>((mt i).2 ⟨r.1,hlen ▸ r.2⟩).1=(jw h5 s).active i (v5 o.J_aux)/\((mt i).2 ⟨r.1,hlen ▸ r.2⟩).2.1=(q04 ((jw h5 s).active i (v5 o.J_aux)).1 s.w.1).1/\∀ j:Fin (s.inactive i).1.1,(s.inactive i).2 j=(mt i).2 ⟨(r.succAbove j).1,hlen ▸ (r.succAbove j).2⟩).Nonempty:=
  m5.mpr fun he=>by rw[he,cr] at hl;simp at hl
obtain ⟨r,hr⟩:=hd;refine ⟨by omega,fun l=>?_⟩
by_cases a4:(⟨l.1,hlen.symm ▸ l.2⟩:Fin ((s.inactive i).1.1+1))=r
. have k0:l.1=r.1:=qt Fin.val a4;rw[show l=⟨r.1,hlen ▸ r.2⟩ from y7 k0,qt Subtype.val (q4.mp hr).2.1];exact hqs
. obtain ⟨j',hj'⟩:=Fin.exists_succAbove_eq a4;rw[show l=⟨(r.succAbove j').1,hlen ▸ (r.succAbove j').2⟩ from y7 (qt Fin.val hj').symm,<-(q4.mp hr).2.2.2 j'];exact u1 _ (h8 i j')}
  . exact cy rfl hl
. split_ifs at hl with hlen
  {
have cv:(s.inactive i).1.1-1+1=(s.inactive i).1.1:=c5 hlen.2;have vu:(s.inactive i).1.1-1+1=(mt i).1.1:=cv.trans hlen.1
have hd:(qa.filter fun rp:Fin ((s.inactive i).1.1-1+1) × Fin ((s.inactive i).1.1-1+1)=>((s.inactive i).2 ⟨rp.1.1,w3 rp.1.2 cv⟩).1=h0 i/\((s.inactive i).2 ⟨rp.1.1,w3 rp.1.2 cv⟩).2.1=(q04 (h0 i).1 h3.1).1/\((mt i).2 ⟨rp.2.1,vu ▸ rp.2.2⟩).1=(jw h5 s).active i (v5 o.J_aux)/\((mt i).2 ⟨rp.2.1,vu ▸ rp.2.2⟩).2.1=(q04 ((jw h5 s).active i (v5 o.J_aux)).1 s.w.1).1/\∀ j:Fin ((s.inactive i).1.1-1),(s.inactive i).2 ⟨(rp.1.succAbove j).1,w3 (rp.1.succAbove j).2 cv⟩=(mt i).2 ⟨(rp.2.succAbove j).1,vu ▸ (rp.2.succAbove j).2⟩).Nonempty:=
  m5.mpr fun he=>by rw[he,cr] at hl;simp at hl
obtain ⟨rp,hrp⟩:=hd;refine ⟨by omega,fun l=>?_⟩
by_cases a4:(⟨l.1,vu.symm ▸ l.2⟩:Fin ((s.inactive i).1.1-1+1))=rp.2
. have k0:l.1=rp.2.1:=qt Fin.val a4;rw[show l=⟨rp.2.1,vu ▸ rp.2.2⟩ from y7 k0,qt Subtype.val (q4.mp hrp).2.2.2.1];exact hqs
. obtain ⟨j',hj'⟩:=Fin.exists_succAbove_eq a4;rw[show l=⟨(rp.2.succAbove j').1,vu ▸ (rp.2.succAbove j').2⟩ from y7 (qt Fin.val hj').symm,<-(q4.mp hrp).2.2.2.2.2 j'];exact u1 _ (h8 i _)}
  . exact cy rfl hl}
have h0g:∑ i:Fin o.k,(mt i).1.1<=(∑ i:Fin o.k,(s.inactive i).1.1)+o.k:=
  (qc fun i _=>(hli i).1).trans (by rw[zc];simp)
exact ⟨by nlinarith,fun i=>(hli i).2⟩}
have uf:∀ (Sset:Finset (Fin o.k)) (mt:(i:Fin o.k)->q0s o.P M0 i),(∀ i,q09 o.P i (decide (i∈Sset)) (decide (i∈Istar)) (s.inactive i) (mt i) ((jw h5 s).active i (v5 o.J_aux)) (h0 i) (q04 ((jw h5 s).active i (v5 o.J_aux)).1 s.w.1).1 (q04 (h0 i).1 h3.1).1≠0)->(q0p (mkV h5 h3 h0 mt)<->∀ i,(List.ofFn fun l:Fin (mt i).1.1=>((mt i).2 l).1.1).Nodup/\∀ l,((mt i).2 l).1.1 ∉ (h4 i).1):=fun Sset mt hnz=>by{
have w1:∀ i,(List.ofFn fun h:Fin (o.J_aux+1)=>((mkV h5 h3 h0 mt).active i h).1).Nodup:=fun i=>List.nodup_ofFn.mpr fun a b hab=>by{
have d1:=(List.nodup_append.mp (jt.1 i)).1;revert hab;refine Fin.lastCases ?_ (fun a'=>?_) a <;> refine Fin.lastCases ?_ (fun b'=>?_) b <;> intro hab
. rfl
. simp only[mkV,Fin.lastCases_last,Fin.lastCases_castSucc,jw] at hab;exact cy (by dsimp only[c0,q0e];rw[hab];exact ch (fun h:Fin (o.J_aux+1)=>(s.active i h).1) (qe ((h5 i) b'.castSucc))) (h7 i)
. simp only[mkV,Fin.lastCases_last,Fin.lastCases_castSucc,jw] at hab;exact cy (by dsimp only[c0,q0e];rw[<-hab];exact ch (fun h:Fin (o.J_aux+1)=>(s.active i h).1) (qe ((h5 i) a'.castSucc))) (h7 i)
. exact qt Fin.castSucc (Fin.castSucc_injective _ ((List.nodup_ofFn.mp d1) (by simpa[mkV] using hab)))}
refine ⟨fun hv i=>⟨(List.nodup_append.mp (hv.1 i)).2.1,fun l hm=>by
  rw[<-qt (fun t:o.PhysPrimeTuple=>(t i).1) (hq mt hv)] at hm;obtain ⟨h,_,hh⟩:=vl.mp hm
  exact (List.nodup_append.mp (hv.1 i)).2.2 _ (nt.mpr ⟨h,hh⟩) _ (nt.mpr ⟨l,rfl⟩) rfl⟩,
  fun hok=>⟨fun i=>List.nodup_append.mpr ⟨w1 i,(hok i).1,fun a ha b hb he=>by
    obtain ⟨h,rfl⟩:=nt.mp ha;obtain ⟨l,rfl⟩:=nt.mp hb;refine (hok i).2 l (he ▸ ?_);refine Fin.lastCases (by simp[h4,mkV]) (fun h'=>qv (gq.mpr ⟨?_,?_⟩)) h
    . exact fun he'=>xf h' ((List.nodup_ofFn.mp (List.nodup_append.mp (jt.1 i)).1) (by simpa[mkV] using he'))
    . simp only[c0,q0e,mkV,jw,Fin.lastCases_castSucc]
      exact ch (fun h:Fin (o.J_aux+1)=>(s.active i h).1) (qe ((h5 i) h'.castSucc))⟩,
    by dsimp only[mkV];have:=(ho Sset mt hnz).1;omega⟩⟩}
have vs:∀ (Sset:Finset (Fin o.k)) (mt:(i:Fin o.k)->q0s o.P M0 i),(if q0p (mkV h5 h3 h0 mt) then q05 o G Q lam (jw h5 s) (mkV h5 h3 h0 mt)*((∏ i:Fin o.k,
        let q:=(jw h5 s).active i (v5 o.J_aux);let denom:=q00 o.P i q.1*(1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1
        q09 o.P i (decide (i∈Sset)) (decide (i∈Istar)) (s.inactive i) (mt i)
          q (h0 i) (q04 q.1 s.w.1).1 (q04 (h0 i).1 h3.1).1/denom:ℝ):ℂ)*
      q24 o G Q lam M0 m (by omega) h6 (mkV h5 h3 h0 mt) else 0)=
    ∑ W:q1i o,
      if q4c o G Q lam m (by omega) h3 h4 W/\
          o.D<=(Mod8bDynCfg.swapSharedD c0 h4:ℝ)/\(Mod8bDynCfg.swapSharedD c0 h4:ℝ)<2*o.D/\
          ((Mod8bDynCfg.swapSharedD c0 h4:ℕ):ℤ) ∣ q21 s.w.1 h3.1/\
          q0m o G Q s.w.1/\q0m o G Q h3.1/\
          q08 o lam (q0q c0) (q1d (G.a3 Q.2.2) s.w.1)/\
          q08 o lam (q0q h4) (q1d (G.a3 Q.2.2) h3.1) then
        let d0:=Mod8bDynCfg.swapSharedD c0 h4;let b0:=Mod8bDynCfg.swapDiffProd c0 h4;let a0:=Mod8bDynCfg.swapDiffProd h4 c0
        (((o.D/(d0:ℝ):ℝ):ℂ)*(jv o.j a0:ℂ)*(jv o.j b0:ℂ)*q2k o.b o.A0 o.L o.Y (q21 s.w.1 h3.1/(d0:ℤ)) (a0:ℤ) (b0:ℤ))*
        (((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^m:ℝ):ℂ)*
        (∏ j∈qa.filter (fun j:Fin (2*o.R)=>2*o.R-m<=j.1),q2b o W j)*
        ((∏ i:Fin o.k,if (List.ofFn fun l:Fin (mt i).1.1=>((mt i).2 l).1.1).Nodup/\∀ l,((mt i).2 l).1.1 ∉ (h4 i).1 then
           let q:=(jw h5 s).active i (v5 o.J_aux);let denom:=q00 o.P i q.1*(1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1
           (q09 o.P i (decide (i∈Sset)) (decide (i∈Istar)) (s.inactive i) (mt i) q (h0 i) (q04 q.1 s.w.1).1 (q04 (h0 i).1 h3.1).1/denom)*q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1)
             (pickQ W i) (pickP W i) m (by omega) (seenOf m h6 i) (qa.image (mt i).2)
          else 0:ℝ):ℂ)
      else 0:=fun Sset mt=>by
  by_cases hnz:∀ i,q09 o.P i (decide (i∈Sset)) (decide (i∈Istar)) (s.inactive i) (mt i)
      ((jw h5 s).active i (v5 o.J_aux)) (h0 i)
      (q04 ((jw h5 s).active i (v5 o.J_aux)).1 s.w.1).1 (q04 (h0 i).1 h3.1).1≠0
  {
by_cases hv:q0p (mkV h5 h3 h0 mt)
. rw[v8 hv,vi mt hv];have hok:=(uf Sset mt hnz).mp hv
  have ct:∀ i,(q0e o (mkV h5 h3 h0 mt) hv i).1⊆seenOf m h6 i:=fun i z hz=>by{
rw[hq mt hv] at hz;rw[hw i]
rcases wz.mp hz with rfl | hz'
. split_ifs with hp;exact hp;exact vo _ _
. have:=j2 i (yy hz');split_ifs;exact this;exact qv this}
  rw[ih (by omega) h6 (mkV h5 h3 h0 mt) hv
    (u3 mt ▸ qa9 o hm wv Istar (mkV h5 h3 h0 mt))
    v3 (ho Sset mt hnz).2 ct (ho Sset mt hnz).1,hq mt hv,qd]
  refine q6 rfl fun W _=>?_;let Pcond:=o.D<=(Mod8bDynCfg.swapSharedD c0 h4:ℝ)/\(Mod8bDynCfg.swapSharedD c0 h4:ℝ)<2*o.D/\((Mod8bDynCfg.swapSharedD c0 h4:ℕ):ℤ) ∣ q21 s.w.1 h3.1/\q0m o G Q s.w.1/\q0m o G Q h3.1/\q08 o lam (q0q c0) (q1d (G.a3 Q.2.2) s.w.1)/\q08 o lam (q0q h4) (q1d (G.a3 Q.2.2) h3.1)
  by_cases cs:q4c o G Q lam m (by omega) h3 h4 W
  {
by_cases hP:Pcond
. rw[v8 hP,v8 cs,v8 ⟨cs,hP⟩]
  have hpr:∀ i:Fin o.k,(if (List.ofFn fun l:Fin (mt i).1.1=>((mt i).2 l).1.1).Nodup/\∀ l,((mt i).2 l).1.1 ∉ (h4 i).1 then
     let q:=(jw h5 s).active i (v5 o.J_aux);let denom:=q00 o.P i q.1*(1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1
     (q09 o.P i (decide (i∈Sset)) (decide (i∈Istar)) (s.inactive i) (mt i) q (h0 i) (q04 q.1 s.w.1).1 (q04 (h0 i).1 h3.1).1/denom)*q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1)
       (pickQ W i) (pickP W i) m (by omega) (seenOf m h6 i) (qa.image (mt i).2)
    else (0:ℝ))=
    (let q:=(jw h5 s).active i (v5 o.J_aux)
     let denom:=q00 o.P i q.1*(1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1
     q09 o.P i (decide (i∈Sset)) (decide (i∈Istar)) (s.inactive i) (mt i)
      q (h0 i) (q04 q.1 s.w.1).1 (q04 (h0 i).1 h3.1).1/denom)*
     q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1)
      (pickQ W i) (pickP W i) m (by omega) (seenOf m h6 i) (qa.image (mt i).2):=
   fun i=>v8 (hok i)
  simp_rw[hpr];rw[zi,dz];ring
. have e1:¬ (q4c o G Q lam m (by omega) h3 h4 W/\Pcond):=fun h=>hP h.2
  rw[qu hP,qu e1];simp}
  {
have e1:¬ (q4c o G Q lam m (by omega) h3 h4 W/\Pcond):=fun h=>cs h.1
rw[qu cs,qu e1];simp}
. rw[qu hv];symm;refine qx fun W _=>?_;split_ifs
  . have uv:∃ i:Fin o.k,¬ ((List.ofFn fun l:Fin (mt i).1.1=>((mt i).2 l).1.1).Nodup/\∀ l,((mt i).2 l).1.1 ∉ (h4 i).1):=Classical.not_forall.mp fun hall=>hv ((uf Sset mt hnz).mpr hall);obtain ⟨i,hi⟩:=uv;rw[ca (qe i) (qu hi),fm,zk]
  . rfl}
  {
push Not at hnz;obtain ⟨i,hi0⟩:=hnz
have hL0:(if q0p (mkV h5 h3 h0 mt) then q05 o G Q lam (jw h5 s) (mkV h5 h3 h0 mt)*((∏ i:Fin o.k,
       let q:=(jw h5 s).active i (v5 o.J_aux);let denom:=q00 o.P i q.1*(1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1
       q09 o.P i (decide (i∈Sset)) (decide (i∈Istar)) (s.inactive i) (mt i)
        q (h0 i) (q04 q.1 s.w.1).1 (q04 (h0 i).1 h3.1).1/denom:ℝ):ℂ)*
      q24 o G Q lam M0 m (by omega) h6 (mkV h5 h3 h0 mt) else (0:ℂ))=0:=by
  split_ifs
  . rw[ca (qe i) (by dsimp only;rw[hi0,zero_div]),fm,zk,zn]
  . rfl
rw[hL0];symm;refine qx fun W _=>?_;split_ifs
. rw[ca (qe i) (by
    split_ifs
    . dsimp only;rw[hi0,zero_div,zn]
    . rfl),fm,zk]
. rfl}
simp_rw[vs];rw[q6 rfl fun Sset _=>qo,qo]
have bb:∀ W:q1i o,(∑ Sset:Finset (Fin o.k),∑ mt:(i:Fin o.k)->q0s o.P M0 i,((∏ i:Fin o.k,if (List.ofFn fun l:Fin (mt i).1.1=>((mt i).2 l).1.1).Nodup/\∀ l,((mt i).2 l).1.1 ∉ (h4 i).1 then
          let q:=(jw h5 s).active i (v5 o.J_aux);let denom:=q00 o.P i q.1*(1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1
          (q09 o.P i (decide (i∈Sset)) (decide (i∈Istar)) (s.inactive i) (mt i) q (h0 i) (q04 q.1 s.w.1).1 (q04 (h0 i).1 h3.1).1/denom)*q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1)
            (pickQ W i) (pickP W i) m (by omega) (seenOf m h6 i) (qa.image (mt i).2)
        else 0:ℝ):ℂ))=
    ((∏ i:Fin o.k,
      let q:=(jw h5 s).active i (v5 o.J_aux);let u2:q22 o.P i:=⟨q,q04 q.1 s.w.1⟩;let j1:q22 o.P i:=⟨h0 i,q04 (h0 i).1 h3.1⟩;let B:=qa.image (s.inactive i).2
      if (h0 i).1∈seenOf (m+1) p i then if j1∈B then (1/o.P.V i)*(q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1)
           (pickQ W i) (pickP W i) m (by omega) (seenOf (m+1) p i) (B.erase j1)+
           q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1)
           (pickQ W i) (pickP W i) m (by omega) (seenOf (m+1) p i) (insert u2 (B.erase j1)))
        else 0
      else q00 o.P i (h0 i).1*(q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1)
          (pickQ W i) (pickP W i) m (by omega) (insert (h0 i).1 (seenOf (m+1) p i)) B+
          q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1)
          (pickQ W i) (pickP W i) m (by omega) (insert (h0 i).1 (seenOf (m+1) p i)) (insert u2 B)):ℝ):ℂ):=fun W=>by
  simp_rw[<-ml];congr 1
  let eB:Finset (Fin o.k) ≃ (Fin o.k->Bool):=
    { toFun:=fun S i=>decide (i∈S),invFun:=fun b=>qa.filter fun i=>b i=true,
      left_inv:=fun S=>by ext i;simp,right_inv:=fun b=>funext fun i=>by simp }
  rw[<-sl eB.symm];have he:∀ b:Fin o.k->Bool,∀ i,decide (i∈eB.symm b)=b i:=fun b i=>by simp[eB]
  simp_rw[he]
  let g (i:Fin o.k) (bi:Bool) (ti:q0s o.P M0 i):ℝ:=if (List.ofFn fun l:Fin ti.1.1=>(ti.2 l).1.1).Nodup/\∀ l,(ti.2 l).1.1 ∉ (h4 i).1 then
      let q:=(jw h5 s).active i (v5 o.J_aux);let denom:=q00 o.P i q.1*(1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1
      (q09 o.P i bi (decide (i∈Istar)) (s.inactive i) ti q (h0 i) (q04 q.1 s.w.1).1 (q04 (h0 i).1 h3.1).1/denom)*q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1)
          (pickQ W i) (pickP W i) m (by omega) (seenOf m h6 i) (qa.image ti.2)
    else 0
  have w2:(∑ b:Fin o.k->Bool,∑ mt:(i:Fin o.k)->q0s o.P M0 i,∏ i:Fin o.k,g i (b i) (mt i))=∏ i:Fin o.k,∑ bi:Bool,∑ ti:q0s o.P M0 i,g i bi ti:=by{
symm
calc
  (∏ i:Fin o.k,∑ bi:Bool,∑ ti:q0s o.P M0 i,g i bi ti)
      = ∑ b:Fin o.k->Bool,∏ i:Fin o.k,∑ ti:q0s o.P M0 i,g i (b i) ti:=by rw[dl]
  _ = ∑ b:Fin o.k->Bool,∑ mt:(i:Fin o.k)->q0s o.P M0 i,∏ i:Fin o.k,g i (b i) (mt i):=
       q6 rfl fun b _=>by rw[dl]}
  change (∑ b:Fin o.k->Bool,∑ mt:(i:Fin o.k)->q0s o.P M0 i,∏ i:Fin o.k,g i (b i) (mt i))=_;rw[w2];refine vx rfl fun i _=>?_;rw[Fintype.sum_bool];dsimp only[g];have ab:=(List.nodup_append.mp (hs.1 i)).2.1;have up:=(List.nodup_append.mp (hs.1 i)).2.2;have kd:∀ l:Fin (s.inactive i).1.1,((s.inactive i).2 l).1≠(jw h5 s).active i (v5 o.J_aux):=fun l he'=>up _ (nt.mpr ⟨(h5 i) (v5 o.J_aux),rfl⟩) _ (nt.mpr ⟨l,qt Subtype.val he'⟩) rfl
  have vc:∀ l:Fin (s.inactive i).1.1,((s.inactive i).2 l).1≠h0 i->((s.inactive i).2 l).1.1 ∉ (h4 i).1:=fun l hd hm=>by{
rcases wz.mp hm with he' | hm';· exact hd (y3 he')
. obtain ⟨h,_,hh⟩:=vl.mp (yy hm');exact up _ (nt.mpr ⟨h,hh⟩) _ (nt.mpr ⟨l,rfl⟩) rfl}
  have k2:((jw h5 s).active i (v5 o.J_aux)).1 ∉ (h4 i).1:=fun hm=>by{
rcases wz.mp hm with he' | hm'
. exact h7 i (he' ▸ hf i)
. exact (gq.mp hm').1 rfl}
  have hF:=qfg o.P i false (decide (i∈Istar)) (s.inactive i)
    ((jw h5 s).active i (v5 o.J_aux)) (h0 i)
    (q04 ((jw h5 s).active i (v5 o.J_aux)).1 s.w.1) (q04 (h0 i).1 h3.1) (h4 i).1
    (fun B=>q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (pickQ W i) (pickP W i) m (by omega) (seenOf m h6 i) B)
    ab kd vc k2 (vo _ _) (v1 i)
  have hT:=qfg o.P i true (decide (i∈Istar)) (s.inactive i)
    ((jw h5 s).active i (v5 o.J_aux)) (h0 i)
    (q04 ((jw h5 s).active i (v5 o.J_aux)).1 s.w.1) (q04 (h0 i).1 h3.1) (h4 i).1
    (fun B=>q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (pickQ W i) (pickP W i) m (by omega) (seenOf m h6 i) B)
    ab kd vc k2 (vo _ _) (v1 i)
  rw[hF,hT,hw i]
  by_cases ji:(h0 i).1∈seenOf (m+1) p i
  . have wt:i∈Istar:=q4.mpr ⟨qe _,ji⟩;rw[decide_eq_true wt,v8 ji];dsimp only;split_ifs <;> ring
  . have hnp:∀ l:Fin (s.inactive i).1.1,((s.inactive i).2 l).1≠h0 i:=fun l he'=>ji (qt Subtype.val he' ▸ h8 i l);have hl:i ∉ Istar:=fun h=>ji (q4.mp h).2;rw[decide_eq_false hl,qu ji];dsimp only;rw[v8 hnp,v8 hnp,qu ji];ring
trans ∑ W:q1i o,
    if q4c o G Q lam m (by omega) h3 h4 W/\
        o.D<=(Mod8bDynCfg.swapSharedD c0 h4:ℝ)/\(Mod8bDynCfg.swapSharedD c0 h4:ℝ)<2*o.D/\
        ((Mod8bDynCfg.swapSharedD c0 h4:ℕ):ℤ) ∣ q21 s.w.1 h3.1/\
        q0m o G Q s.w.1/\q0m o G Q h3.1/\
        q08 o lam (q0q c0) (q1d (G.a3 Q.2.2) s.w.1)/\
        q08 o lam (q0q h4) (q1d (G.a3 Q.2.2) h3.1) then
      let d0:=Mod8bDynCfg.swapSharedD c0 h4;let b0:=Mod8bDynCfg.swapDiffProd c0 h4;let a0:=Mod8bDynCfg.swapDiffProd h4 c0
      (((o.D/(d0:ℝ):ℝ):ℂ)*(jv o.j a0:ℂ)*(jv o.j b0:ℂ)*q2k o.b o.A0 o.L o.Y (q21 s.w.1 h3.1/(d0:ℤ)) (a0:ℤ) (b0:ℤ))*
      (((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^m:ℝ):ℂ)*
      (∏ j∈qa.filter (fun j:Fin (2*o.R)=>2*o.R-m<=j.1),q2b o W j)*
      ((∏ i:Fin o.k,
        let q:=(jw h5 s).active i (v5 o.J_aux);let u2:q22 o.P i:=⟨q,q04 q.1 s.w.1⟩;let j1:q22 o.P i:=⟨h0 i,q04 (h0 i).1 h3.1⟩;let B:=qa.image (s.inactive i).2
        if (h0 i).1∈seenOf (m+1) p i then
          if j1∈B then (1/o.P.V i)*(q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (pickQ W i) (pickP W i) m (by omega) (seenOf (m+1) p i) (B.erase j1)+
           q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (pickQ W i) (pickP W i) m (by omega) (seenOf (m+1) p i) (insert u2 (B.erase j1))) else 0
        else q00 o.P i (h0 i).1*(q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (pickQ W i) (pickP W i) m (by omega) (insert (h0 i).1 (seenOf (m+1) p i)) B+
          q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (pickQ W i) (pickP W i) m (by omega) (insert (h0 i).1 (seenOf (m+1) p i)) (insert u2 B)):ℝ):ℂ)
    else 0
. refine q6 rfl fun W _=>?_
  split_ifs with hC
  . simp_rw[<-qd];rw[bb W]
  . simp
exact qk4 o G Q lam M0 m hm p s hs h5 h3 h0 h4 (fun _=>rfl) ht hu h0h}
 . rw[qx fun _ _=>qx fun _ _=>qx fun _ _=>qu fun h=>h7 h.2];symm;refine qx fun W _=>qu fun h=>h7 fun i hmem=>?_;have h03:=(vw W i j0 (h.1.2.2.2.2 j0 zo).1).2;have h1:(h0 i).1∈(W.2 j0.succ i).1 \ (W.2 j0.castSucc i).1:=(by rw[h03,zl,h.2.2.2 i]);have h07:W.2 j0.castSucc=c0:=h.1.2.2.1;exact (zg.mp h1).2 (by rw[h07];exact hmem)
private lemma qpu (o:Mod8bDynCfg) (G:Mod8bGrid) (Q:G.Cell)
  (lam:Fin o.k->ℝ) (M0:ℕ) :
  ∀ (m:ℕ) (hm:m<=2*o.R) (p:Fin (q0y o)->ℕ) (s:js o M0) (hs:q0p s),q79 o m p->(∀ x y:Fin (q0y o),x.1< q03 o m->y.1< q03 o m->p x=p y->x=y)->(∀ i:Fin o.k,∀ l:Fin (s.inactive i).1.1,((s.inactive i).2 l).1.1∈q3d o m p i)->(∀ i:Fin o.k,(q0e o s hs i).1⊆q3d o m p i)->(∑ i:Fin o.k,(s.inactive i).1.1)+m*o.k<=M0->q24 o G Q lam M0 m hm p s=∑ W:q1i o,if q4c o G Q lam m hm s.w (q0e o s hs) W then (((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^m:ℝ):ℂ)*(∏ j∈qa.filter (fun j:Fin (2*o.R)=>2*o.R-m<=j.1),q2b o W j)*((∏ i:Fin o.k,q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (q41 o W i) (q3n o W i) m hm (q3d o m p i) (qa.image (s.inactive i).2):ℝ):ℂ)
        else 0:=by
 let μ:=jz (J:=o.J_aux) (M0:=M0) o.P (ju o);let h1:=q41 o;let h3:=q3n o;let h7:=q3d o;have ho:=qh1 o;intro m;induction m with
 | zero=>
  intro _ p s hs _ hd _ _ _;have hu:q03 o 0=q0y o:=by unfold q03 q0y;simp
  have he:Function.Injective p:=fun x y h=>hd x y (by rw[hu];exact x.2) (by rw[hu];exact y.2) h
  simp only[q24,v8 he,Nat.sub_zero,pow_zero,gl,zf,q0n];let W0:q1i o:=(fun _=>s.w,fun _=>q0e o s hs)
  have k0:(qa.filter fun j:Fin (2*o.R)=>2*o.R<=j.1)=∅:=
    bs.mpr fun j hj=>by have:=(q4.mp hj).2;omega
  rw[yo W0 (fun W _ hne=>qu fun hc=>hne <| yk (funext fun r=>if hr:r.1<2*o.R then (hc.1 r hr).1 else by
      have hy:r=⟨2*o.R,Nat.lt_succ_self _⟩:=y7 (by have ug:=r.2;dsimp only;omega)
      rw[hy];exact hc.2.1)
    (funext fun r=>if hr:r.1<2*o.R then (hc.1 r hr).2 else by
      have hy:r=⟨2*o.R,Nat.lt_succ_self _⟩:=y7 (by have ug:=r.2;dsimp only;omega)
      rw[hy];exact hc.2.2.1))
    (fun h=>cy (qe _) h),k0,na,zf]
  by_cases hw:s.w=q13 o
  {
rw[v8 ⟨fun _ _=>⟨rfl,rfl⟩,rfl,rfl,hw,fun j hj=>by omega⟩];unfold q1m
by_cases h9:∀ i:Fin o.k,(s.inactive i).1.1=0
. rw[v8 ⟨hw,h9,hs⟩]
  have u2:∀ i:Fin o.k,qa.image (s.inactive i).2=∅:=fun i=>
    jo.mpr (ox.mpr ⟨fun x=>by have:=x.2;have:=h9 i;omega⟩)
  simp[u2]
. rw[qu (fun h=>h9 h.2.1)];push Not at h9;obtain ⟨i,hi⟩:=h9
  have hne:qa.image (s.inactive i).2≠∅:=m5.mp
    ⟨(s.inactive i).2 ⟨0,z6 hi⟩,ch _ (qe _)⟩
  rw[ca (qe i) (qu hne),fm]}
  . rw[qu (fun h=>hw h.2.2.2.1)];unfold q1m;rw[qu (fun h=>hw h.1)]
 | succ m ih=>
    intro hm p s hs jb hd hp hl hg;let j0:Fin (2*o.R):=⟨2*o.R-(m+1),by omega⟩
    let c0:=q0e o s hs;rw[qby o G Q lam M0 hm p s]
    have hf:∀ (πL:q19 o) (Sset Iset:Finset (Fin o.k)) (v:js o M0),q1s o.P (ju o) (q05 o G Q lam) Sset Iset (jw πL s) v*(μ v:ℂ)=if q0p v/\∀ (i:Fin o.k) (h:Fin o.J_aux),(jw πL s).active i h.castSucc=v.active i h.castSucc then q05 o G Q lam (jw πL s) v*((∏ i:Fin o.k,
            let q:=(jw πL s).active i (v5 o.J_aux);let p':=v.active i (v5 o.J_aux);let h2:=q00 o.P i q.1*(1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1
            q09 o.P i (decide (i∈Sset)) (decide (i∈Iset)) (s.inactive i) (v.inactive i)
             q p' (q04 q.1 s.w.1).1 (q04 p'.1 v.w.1).1/h2:ℝ):ℂ)
        else 0:=fun πL Sset Iset v=>by
      have j1:=(q6f πL s).mpr hs;unfold q1s;dsimp only;split_ifs with hc1 hc2 hc2
      {
rw[w8,<-dz];congr 1
have ha:jz (J:=o.J_aux) (M0:=M0) o.P (ju o) (jw πL s)=(∏ i:Fin o.k,∏ h:Fin o.J_aux,q00 o.P i ((jw πL s).active i h.castSucc).1)*(∏ i:Fin o.k,q00 o.P i ((jw πL s).active i (v5 o.J_aux)).1*(1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1):=by
  unfold jz;rw[<-zi];exact vx rfl fun i _=>by rw[kx];dsimp only[jw];ring_nf;rfl
have u1:jz (J:=o.J_aux) (M0:=M0) o.P (ju o) v≠0:=(q7n _ _ _).ne';have up:(∏ i:Fin o.k,∏ h:Fin o.J_aux,q00 o.P i ((jw πL s).active i h.castSucc).1)≠0:=(vp fun _ _=>vp fun _ _=>q1e _ _ _).ne';have ht:∀ a b c:ℝ,c≠0->a/(b*c)*c=a/b:=fun a b c hc=>by field_simp [hc]
dsimp only[μ];rw[ht _ _ _ u1,ha,mul_div_mul_left _ _ up,py];rfl}
      . exact cy ⟨hc1.2.1,hc1.2.2⟩ hc2
      . exact cy ⟨j1,hc2.1,hc2.2⟩ hc1
      . rw[zn]
    have h5:∀ πL:q19 o,(∑ Sset,∑ Iset,∑ v,q1s o.P (ju o) (q05 o G Q lam) Sset Iset (jw πL s) v*(μ v:ℂ)*
          q24 o G Q lam M0 m (by omega) (q0c o p j0 Iset v) v)=
        ∑ W:q1i o,if q4c o G Q lam (m+1) hm s.w c0 W/\(∀ i:Fin o.k,((jw πL s).active i (v5 o.J_aux)).1=(h1 W i j0).1) then (((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^m:ℝ):ℂ)*(∏ j∈qa.filter (fun j:Fin (2*o.R)=>2*o.R-(m+1)<=j.1),q2b o W j)*((∏ i:Fin o.k,q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (h1 W i) (h3 W i) (m+1) hm (h7 (m+1) p i) (qa.image (s.inactive i).2):ℝ):ℂ)
          else 0:=fun πL=>by
      have hz:∀ Sset Iset,(∑ v,q1s o.P (ju o) (q05 o G Q lam) Sset Iset (jw πL s) v*(μ v:ℂ)*
          q24 o G Q lam M0 m (by omega) (q0c o p j0 Iset v) v)=
          ∑ wNext:q0l o,∑ pNext:(i:Fin o.k)->q01 o.P i,∑ mt:(i:Fin o.k)->q0s o.P M0 i,
           let v:=q9n o s πL wNext pNext mt
           if q0p v/\∀ i:Fin o.k,(pNext i).1 ∉ (c0 i).1 then q05 o G Q lam (jw πL s) v*((∏ i:Fin o.k,
              let q:=(jw πL s).active i (v5 o.J_aux);let h2:=q00 o.P i q.1*(1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1
              q09 o.P i (decide (i∈Sset)) (decide (i∈Iset)) (s.inactive i) (mt i)
               q (pNext i) (q04 q.1 s.w.1).1 (q04 (pNext i).1 wNext.1).1/h2:ℝ):ℂ)*
             q24 o G Q lam M0 m (by omega) (q0c o p j0 Iset v) v
           else 0:=fun Sset Iset=>by
        simp_rw[hf,ite_mul,zn]
        refine (qiv o s hs πL _ fun v _ _ ⟨i,hqe⟩=>by
          have k1:q05 o G Q lam (jw πL s) v=0:=by unfold q05 q4s;dsimp only;exact qu fun hc=>hc.2.2.2.2.1 i hqe
          rw[k1,zn,zn]).trans ?_
        refine q6 rfl fun wNext _=>q6 rfl fun pNext _=>q6 rfl fun mt _=>?_;dsimp only[c0];have uf:∀ x:Fin o.k,(q04 ((q9n o s πL wNext pNext mt).active x (v5 o.J_aux)).1 wNext.1).1=(q04 (pNext x).1 wNext.1).1:=fun x=>qt (fun z:q01 o.P x=>(q04 z.1 wNext.1).1) (q9o o s πL wNext pNext mt x);simp only[qpw,qo9,uf,q9o]
      simp_rw[hz]
      let G_sum (Sset Iset:Finset (Fin o.k)) (wNext:q0l o) (pNext:(i:Fin o.k)->q01 o.P i)
          (mt:(i:Fin o.k)->q0s o.P M0 i):ℂ:=
        let v:=q9n o s πL wNext pNext mt
        if q0p v/\∀ i:Fin o.k,(pNext i).1 ∉ (c0 i).1 then q05 o G Q lam (jw πL s) v*((∏ i:Fin o.k,
            let q:=(jw πL s).active i (v5 o.J_aux);let h2:=q00 o.P i q.1*(1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1
            q09 o.P i (decide (i∈Sset)) (decide (i∈Iset)) (s.inactive i) (mt i)
             q (pNext i) (q04 q.1 s.w.1).1 (q04 (pNext i).1 wNext.1).1/h2:ℝ):ℂ)*
           q24 o G Q lam M0 m (by omega) (q0c o p j0 Iset v) v
        else 0
      have ja:(∑ Sset:Finset (Fin o.k),∑ Iset:Finset (Fin o.k),∑ wNext:q0l o,∑ pNext:(i:Fin o.k)->q01 o.P i,∑ mt:(i:Fin o.k)->q0s o.P M0 i,G_sum Sset Iset wNext pNext mt)=∑ wNext:q0l o,∑ pNext:(i:Fin o.k)->q01 o.P i,∑ Sset:Finset (Fin o.k),∑ Iset:Finset (Fin o.k),∑ mt:(i:Fin o.k)->q0s o.P M0 i,G_sum Sset Iset wNext pNext mt:=by{
trans ∑ Sset:Finset (Fin o.k),∑ wNext,∑ pNext,∑ Iset:Finset (Fin o.k),∑ mt,G_sum Sset Iset wNext pNext mt
. refine q6 rfl fun Sset _=>?_;rw[qo];exact q6 rfl fun _ _=>qo
. rw[qo];exact q6 rfl fun _ _=>qo}
      change (∑ Sset:Finset (Fin o.k),∑ Iset:Finset (Fin o.k),∑ wNext:q0l o,∑ pNext:(i:Fin o.k)->q01 o.P i,∑ mt:(i:Fin o.k)->q0s o.P M0 i,G_sum Sset Iset wNext pNext mt)=_;rw[ja];dsimp only[G_sum]
      have hv:∀ (wNext:q0l o) (pNext:(i:Fin o.k)->q01 o.P i),(∑ Sset:Finset (Fin o.k),∑ Iset:Finset (Fin o.k),∑ mt:(i:Fin o.k)->q0s o.P M0 i,
           let v:=q9n o s πL wNext pNext mt
           if q0p v/\∀ i:Fin o.k,(pNext i).1 ∉ (c0 i).1 then q05 o G Q lam (jw πL s) v*((∏ i:Fin o.k,
              let q:=(jw πL s).active i (v5 o.J_aux);let h2:=q00 o.P i q.1*(1/(((s.inactive i).1.1).factorial:ℝ))*∏ l:Fin (s.inactive i).1.1,q00 o.P i ((s.inactive i).2 l).1.1
              q09 o.P i (decide (i∈Sset)) (decide (i∈Iset)) (s.inactive i) (mt i)
               q (pNext i) (q04 q.1 s.w.1).1 (q04 (pNext i).1 wNext.1).1/h2:ℝ):ℂ)*
             q24 o G Q lam M0 m (by omega) (q0c o p j0 Iset v) v
           else 0)=
          ∑ W:q1i o,if q4c o G Q lam (m+1) hm s.w c0 W/\W.1 j0.succ=wNext/\(∀ i:Fin o.k,((jw πL s).active i (v5 o.J_aux)).1=(h1 W i j0).1)/\(∀ i:Fin o.k,(pNext i).1=(h3 W i j0).1) then (((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^m:ℝ):ℂ)*(∏ j∈qa.filter (fun j:Fin (2*o.R)=>2*o.R-(m+1)<=j.1),q2b o W j)*((∏ i:Fin o.k,q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (h1 W i) (h3 W i) (m+1) hm (h7 (m+1) p i) (qa.image (s.inactive i).2):ℝ):ℂ)
           else 0:=fun wNext pNext=>
        qna o G Q lam M0 m hm p s hs jb hd hp hl hg ih πL wNext pNext
      simp_rw[hv];rw[q6 rfl fun _ _=>qo,qo];refine q6 rfl fun W _=>?_
      by_cases hW:q4c o G Q lam (m+1) hm s.w c0 W/\∀ i:Fin o.k,((jw πL s).active i (v5 o.J_aux)).1=(h1 W i j0).1
      . rw[v8 hW,yo (W.1 j0.succ) (fun _ _ hne=>qx fun _ _=>qu fun h=>hne h.2.1.symm) (fun h=>cy (qe _) h)];rw[yo (fun i=>h3 W i j0) (fun _ _ hne=>qu fun h=>hne (funext fun i=>y3 (h.2.2.2 i))) (fun h=>cy (qe _) h),v8 ⟨hW.1,rfl,hW.2,fun _=>rfl⟩]
      . rw[qu hW];exact qx fun _ _=>qx fun _ _=>qu fun h=>hW ⟨h.1,h.2.2.1⟩
    trans ((1/(((o.J_aux+1).factorial:ℝ)^o.k):ℝ):ℂ)*∑ πL:q19 o,∑ W:q1i o,if q4c o G Q lam (m+1) hm s.w c0 W/\(∀ i:Fin o.k,((jw πL s).active i (v5 o.J_aux)).1=(h1 W i j0).1) then (((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^m:ℝ):ℂ)*(∏ j∈qa.filter (fun j:Fin (2*o.R)=>2*o.R-(m+1)<=j.1),q2b o W j)*((∏ i:Fin o.k,q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (h1 W i) (h3 W i) (m+1) hm (h7 (m+1) p i) (qa.image (s.inactive i).2):ℝ):ℂ)
          else 0
    . exact qt _ (q6 rfl fun πL _=>h5 πL)
    rw[qo,qd];refine q6 rfl fun W _=>?_
    by_cases hW:q4c o G Q lam (m+1) hm s.w c0 W
    {
rw[v8 hW]
have j2:∀ i:Fin o.k,(h1 W i j0).1∈(c0 i).1:=fun i=>by
  have kd:(h1 W i j0).1∈(W.2 j0.castSucc i).1 \ (W.2 j0.succ i).1:=(by rw[(ho W i j0 (hW.2.2.2.2 j0 zo).1).1];exact g9 _);exact hW.2.2.1 ▸ (zg.mp kd).1
have h6:∀ i:Fin o.k,∃ h0:Fin (o.J_aux+1),(s.active i h0).1=(h1 W i j0).1:=fun i=>by
  obtain ⟨h0,_,k2⟩:=vl.mp (j2 i);exact ⟨h0,k2⟩
let h0:Fin o.k->Fin (o.J_aux+1):=fun i=>y8 (h6 i)
have hb:∀ πL:q19 o,(∀ i,((jw πL s).active i (v5 o.J_aux)).1=(h1 W i j0).1)<->∀ i,πL i (v5 o.J_aux)=h0 i:=fun πL=>⟨fun h i=>(List.nodup_ofFn.mp (List.nodup_append.mp (hs.1 i)).1) ((h i).trans (wp (h6 i)).symm),
   fun h i=>by dsimp[jw];rw[h i];exact wp (h6 i)⟩
have hn:((qa.filter fun πL:q19 o=>∀ i,πL i (v5 o.J_aux)=h0 i).card:ℝ)=((o.J_aux.factorial:ℝ)^o.k):=by
  have u3:(qa.filter fun πL:q19 o=>∀ i,πL i (v5 o.J_aux)=h0 i)=Fintype.piFinset fun i=>qa.filter fun piP:ws (Fin (o.J_aux+1))=>piP (v5 o.J_aux)=h0 i:=(by ext πL;simp[bc]);rw[u3,pe];simp_rw[qit];simp
have ji:∀ πL,(q4c o G Q lam (m+1) hm s.w c0 W/\∀ i,((jw πL s).active i (v5 o.J_aux)).1=(h1 W i j0).1)<->∀ i,πL i (v5 o.J_aux)=h0 i:=fun πL=>⟨fun h=>(hb πL).mp h.2,fun h=>⟨hW,(hb πL).mpr h⟩⟩;simp_rw[ji,<-wb,qz,w4,<-yt,hn]
have h8:(1/(((o.J_aux+1).factorial:ℝ)^o.k))*((o.J_aux.factorial:ℝ)^o.k)=1/(((o.J_aux+1:ℕ):ℝ)^o.k):=by
  rw[show ((o.J_aux+1).factorial:ℝ)=((o.J_aux+1:ℕ):ℝ)*(o.J_aux.factorial:ℝ) from by exact_mod_cast Nat.factorial_succ o.J_aux,b6]
  field_simp [(by positivity:(((o.J_aux+1:ℕ):ℝ)^o.k)≠0),(by positivity:((o.J_aux.factorial:ℝ)^o.k)≠0)]
rw[<-w8,<-w8,<-w8,<-dz,h8,<-dz,<-pow_succ']}
    . rw[qu hW,qx (fun _ _=>qu fun h=>hW h.1),zk]
private lemma qpc (o:Mod8bDynCfg) (G:Mod8bGrid) (lam:Fin o.k->ℝ)
   {M0:ℕ} (d1:2*o.R*o.k<=M0) (Q:G.Cell) :
   (∑ s0:js o M0,(jz (J:=o.J_aux) (M0:=M0) o.P (ju o) s0:ℂ)*starRingEnd ℂ (q1m o.P (ju o) (q13 o) s0)*q24 o G Q lam M0 (2*o.R) zo (q90 o M0 s0) s0)=∑ W:q1i o,if q3q o W/\q3u o G lam Q W then (q4m o:ℂ)*q2m o W*((if q4i o W then ∏ p∈q4j o W,(1:ℝ)/((p:ℝ)+1) else 0:ℝ):ℂ)
     else 0:=by
 let μ:=jz (J:=o.J_aux) (M0:=M0) o.P (ju o);have vu:0<2*o.R:=by unfold Mod8bDynCfg.R;have:=ru o.R_pow;omega
 let h4:=q90 o M0;let h7:=q41 o;let h6:=q3n o;let uv:=q3d o;have hf:=qh1 o;have wt:=qpu o G Q lam M0
 have j2:∀ s0:js o M0,(μ s0:ℂ)*starRingEnd ℂ (q1m o.P (ju o) (q13 o) s0)*q24 o G Q lam M0 (2*o.R) zo (h4 s0) s0=if hs:s0.w=q13 o/\(∀ i,(s0.inactive i).1.1=0)/\q0p s0 then ∑ W:q1i o,if q3q o W/\q3u o G lam Q W/\W.2 0=q0e o s0 hs.2.2 then (((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^(2*o.R):ℝ):ℂ)*q2m o W*((∏ i:Fin o.k,(∏ p∈(W.2 0 i).1,q00 o.P i p)*q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (h7 W i) (h6 W i) (2*o.R) zo (W.2 0 i).1 ∅:ℝ):ℂ)
         else 0
     else 0:=fun s0=>by
   by_cases hs:s0.w=q13 o/\(∀ i,(s0.inactive i).1.1=0)/\q0p s0
   {
rw[dc hs];have d3:q1m o.P (ju o) (q13 o) s0=1:=v8 hs
have ho:∀ i,q3d o (2*o.R) (h4 s0) i=(q0e o s0 hs.2.2 i).1:=fun i=>by{
ext z;simp only[q3d,q0e,q03,Nat.sub_self,zn,dk,vl,q4,qe,bg];refine ⟨fun ⟨x,⟨hx,_,hgx⟩,hpx⟩=>?_,fun ⟨h,hh⟩=>?_⟩
. dsimp[h4,q90] at hpx;rw[dc hx] at hpx;have h5:(⟨x.1/(o.J_aux+1),(cq (yn _)).mpr hx⟩:Fin o.k)=i:=(by have:=qt Fin.val hgx;unfold q0r at this;rw[dc hx] at this;exact y7 this);exact ⟨⟨x.1 % (o.J_aux+1),Nat.mod_lt _ (yn _)⟩,by rwa[h5] at hpx⟩
. let x:=q0u o i h
  have hb:x.1< o.k*(o.J_aux+1):=by dsimp[x,q0u];have:=i.2;have:=h.2;nlinarith
  have h5:(⟨x.1/(o.J_aux+1),(cq (yn _)).mpr hb⟩:Fin o.k)=i:=
    y7 (by dsimp[x,q0u];rw[wy i.1 (o.J_aux+1),pa (yn _),no h.2,dk])
  have hg:(⟨x.1 % (o.J_aux+1),Nat.mod_lt _ (yn _)⟩:Fin (o.J_aux+1))=h:=
    y7 (by dsimp[x,q0u];rw[wy i.1 (o.J_aux+1),ln,cn h.2])
  refine ⟨x,⟨hb,?_,?_⟩,?_⟩
  . dsimp[h4,q90];rw[dc hb,h5,hg];exact q6a o i (s0.active i h)
  . unfold q0r;rw[dc hb];exact h5
  . dsimp[h4,q90];rw[dc hb,h5,hg];exact hh}
have vc:q79 o (2*o.R) (h4 s0):=⟨fun x hx=>by
  have hb:x.1< o.k*(o.J_aux+1):=(by unfold q03 at hx;simpa using hx);dsimp[h4,q90];rw[dc hb];unfold q0r;rw[dc hb]
  exact Or.inl ⟨q6a o _ _,(s0.active _ _).2⟩,
  fun i h1 h2 hne heq=>by
    have w1:∀ h:Fin (o.J_aux+1),h4 s0 (q0u o i h)=(s0.active i h).1:=fun h=>by{
have hb:(q0u o i h).1< o.k*(o.J_aux+1):=(by dsimp[q0u];have:=i.2;have:=h.2;nlinarith);dsimp[h4,q90];rw[dc hb]
have h5:(⟨(q0u o i h).1/(o.J_aux+1),(cq (yn _)).mpr hb⟩:Fin o.k)=i:=
  y7 (by dsimp[q0u];rw[wy i.1 (o.J_aux+1),pa (yn _),no h.2,dk])
have hg:(⟨(q0u o i h).1 % (o.J_aux+1),Nat.mod_lt _ (yn _)⟩:Fin (o.J_aux+1))=h:=
  y7 (by dsimp[q0u];rw[wy i.1 (o.J_aux+1),ln,cn h.2])
rw[h5,hg]}
    rw[w1 h1,w1 h2] at heq;exact hne ((List.nodup_ofFn.mp (List.nodup_append.mp (hs.2.2.1 i)).1) heq)⟩
have ug:∀ x y:Fin (q0y o),x.1< q03 o (2*o.R)->y.1< q03 o (2*o.R)->h4 s0 x=h4 s0 y->x=y:=fun x y hx hy heq=>by
  have bb:x.1< o.k*(o.J_aux+1):=(by unfold q03 at hx;simpa using hx);have bi:y.1< o.k*(o.J_aux+1):=(by unfold q03 at hy;simpa using hy);dsimp[h4,q90] at heq;rw[dc bb,dc bi] at heq;have hi:x.1/(o.J_aux+1)=y.1/(o.J_aux+1):=(by by_contra hne;exact wr.mp (o.P.disjoint_pools _ _ (fun h=>hne (qt Fin.val h).symm)) (s0.active _ _).2 (heq ▸ (s0.active _ _).2));have u3:(⟨x.1/(o.J_aux+1),(cq (yn _)).mpr bb⟩:Fin o.k)=⟨y.1/(o.J_aux+1),(cq (yn _)).mpr bi⟩:=y7 hi;rw[u3] at heq;have hm:=qt Fin.val ((List.nodup_ofFn.mp (List.nodup_append.mp (hs.2.2.1 _)).1) heq);dsimp only at hm;apply y7;rw[<-dp x.1 (o.J_aux+1),<-dp y.1 (o.J_aux+1),hi,hm]
have hv:(∑ i:Fin o.k,(s0.inactive i).1.1)+(2*o.R)*o.k<=M0:=by simp_rw[hs.2.1,cp,m7];exact d1
have c1:μ s0=∏ i:Fin o.k,∏ p∈(q0e o s0 hs.2.2 i).1,q00 o.P i p:=by{
unfold μ jz;refine vx rfl fun i _=>?_;have cv:=hs.2.1 i
have f6:(∏ l:Fin (s0.inactive i).1.1,q00 o.P i ((s0.inactive i).2 l).1.1)=1:=
  mq fun l _=>by have:=l.2;omega
rw[f6,cv,Nat.factorial_zero,b8,div_one,wh,wh];exact (aj (fun a _ b _ h=>(List.nodup_ofFn.mp (List.nodup_append.mp (hs.2.2.1 i)).1) h)).symm}
have uf:∀ i,qa.image (s0.inactive i).2=∅:=fun i=>
  jo.mpr (ox.mpr ⟨fun l=>by have:=l.2;have:=hs.2.1 i;omega⟩)
rw[d3,map_one,wh,wt (2*o.R) zo (h4 s0) s0 hs.2.2 vc ug
  (fun i l=>by have:=l.2;have:=hs.2.1 i;omega) (fun i=>by rw[ho i]) hv,qd]
refine q6 rfl fun W _=>?_
have hn:q4c o G Q lam (2*o.R) zo s0.w (q0e o s0 hs.2.2) W<->q3q o W/\q3u o G lam Q W/\W.2 0=q0e o s0 hs.2.2:=by{
unfold q4c q3q q3u qdb;simp only[Nat.sub_self,zero_le,forall_true_left,hs.1];constructor
. rintro ⟨_,hw0,hc0,hwl,hst⟩;refine ⟨⟨hw0,hwl,fun j=>⟨(hst j).1,(hst j).2.1,(hst j).2.2.1,(hst j).2.2.2.1⟩⟩,fun r=>?_,hc0⟩
  by_cases hr:r.1<2*o.R
  . exact ⟨(hst ⟨r.1,hr⟩).2.2.2.2.1,(hst ⟨r.1,hr⟩).2.2.2.2.2.2.1⟩
  {
have ab:r=(⟨2*o.R-1,by omega⟩:Fin (2*o.R)).succ:=y7 (by dsimp[mf];omega)
rw[ab];exact ⟨(hst ⟨2*o.R-1,by omega⟩).2.2.2.2.2.1,(hst ⟨2*o.R-1,by omega⟩).2.2.2.2.2.2.2⟩}
. rintro ⟨⟨hw0,hwl,hst⟩,hcell,hc0⟩
  exact ⟨fun _ hr=>by omega,hw0,hc0,hwl,fun j=>
    ⟨(hst j).1,(hst j).2.1,(hst j).2.2.1,(hst j).2.2.2,(hcell j.castSucc).1,(hcell j.succ).1,(hcell j.castSucc).2,(hcell j.succ).2⟩⟩}
rw[hn];split_ifs with hW
. simp only[Nat.sub_self,zero_le,Finset.filter_true];simp_rw[ho,uf,<-hW.2.2];rw[c1,<-hW.2.2,<-w8,wy ((∏ i:Fin o.k,∏ p∈(W.2 0 i).1,q00 o.P i p:ℝ):ℂ),w8,<-dz,<-zi];rfl
. rw[zk]}
   . rw[ll hs];unfold q1m;rw[qu hs,map_zero,zk,zn]
 rw[q6 rfl fun s0 _=>j2 s0]
 have hu:∀ c0:o.PhysPrimeTuple,((qa.filter fun s0:js o M0=>∃ hs:s0.w=q13 o/\(∀ i,(s0.inactive i).1.1=0)/\q0p s0,q0e o s0 hs.2.2=c0).card:ℝ)=(((o.J_aux+1).factorial:ℝ)^o.k):=by{
intro c0
let v:(i:Fin o.k)->Fin (o.J_aux+1)->q01 o.P i:=fun i h=>
  let ct:=(c0 i).1.orderEmbOfFin (qh.mp (c0 i).2).2
  ⟨ct h,(qh.mp (c0 i).2).1 (Finset.orderEmbOfFin_mem _ _ h)⟩
let h8:(i:Fin o.k)->q0s o.P M0 i:=fun _=>⟨⟨0,o4 M0⟩,Fin.elim0⟩;let mkS (piP:q19 o):js o M0:=⟨q13 o,fun i h=>v i (piP i h),h8⟩
have hq:(qa.filter fun s0:js o M0=>∃ hs:s0.w=q13 o/\(∀ i,(s0.inactive i).1.1=0)/\q0p s0,q0e o s0 hs.2.2=c0).card=Fintype.card (q19 o):=by{
symm;refine cz (fun piP _=>mkS piP) ?_ ?_ ?_
. intro piP _
  have b4:q0p (mkS piP):=by{
refine ⟨fun i=>?_,by simp[mkS,h8]⟩
unfold qgg;simp only[mkS,h8,List.ofFn_zero,List.append_nil];refine List.nodup_ofFn.mpr fun a b hab=>(piP i).injective ?_;exact ((c0 i).1.orderEmbOfFin (qh.mp (c0 i).2).2).injective (by simpa[v] using hab)}
  refine q4.mpr ⟨qe _,⟨rfl,fun _=>rfl,b4⟩,funext fun i=>y3 ?_⟩;ext z;simp only[q0e,mkS,v,vl,qe,bg];refine ⟨fun ⟨h,hh⟩=>hh ▸ Finset.orderEmbOfFin_mem _ _ (piP i h),fun hz=>?_⟩;have ji:z∈Set.range ((c0 i).1.orderEmbOfFin (qh.mp (c0 i).2).2):=(by rw[Finset.range_orderEmbOfFin];exact hz);obtain ⟨h,hh⟩:=ji;exact ⟨(piP i).symm h,by simpa using hh⟩
. intro pi1 _ pi2 _ heq;funext i;apply Equiv.ext;intro h;have h1:=qt (fun s:js o M0=>(s.active i h).1) heq;dsimp only[mkS,v] at h1;exact ((c0 i).1.orderEmbOfFin (qh.mp (c0 i).2).2).injective h1
. intro s0 g2;obtain ⟨hs,w0⟩:=(q4.mp g2).2
  have u2:∀ i (h:Fin (o.J_aux+1)),∃ h':Fin (o.J_aux+1),(v i h').1=(s0.active i h).1:=fun i h=>by
    have hm:(s0.active i h).1∈(c0 i).1:=(by rw[<-w0];dsimp[q0e];exact ch _ (qe h));have ji:(s0.active i h).1∈Set.range ((c0 i).1.orderEmbOfFin (qh.mp (c0 i).2).2):=(by rw[Finset.range_orderEmbOfFin];exact hm);obtain ⟨h',dq⟩:=ji;exact ⟨h',dq⟩
  let f:(i:Fin o.k)->Fin (o.J_aux+1)->Fin (o.J_aux+1):=fun i h=>y8 (u2 i h)
  have v3:∀ i,Function.Injective (f i):=fun i a b hab=>(List.nodup_ofFn.mp (List.nodup_append.mp (hs.2.2.1 i)).1)
      ((wp (u2 i a)).symm.trans ((qt (fun x=>(v i x).1) hab).trans (wp (u2 i b))))
  let piP:q19 o:=fun i=>Equiv.ofBijective (f i) (Finite.injective_iff_bijective.mp (v3 i));refine ⟨piP,qe _,?_⟩
  rcases s0 with ⟨sw,sa,si⟩;dsimp only at hs w0
  have hsi:si=h8:=funext fun i=>by{
rcases hsi':si i with ⟨len,g⟩
have e1:len.1=0:=(by have:=hs.2.1 i;rwa[hsi'] at this);have e2:len=⟨0,o4 M0⟩:=y7 e1;subst e2;exact Sigma.ext rfl (heq_of_eq (funext fun x=>Fin.elim0 x))}
  have hsa:(fun i h=>v i (piP i h))=sa:=funext fun i=>funext fun h=>y3 (wp (u2 i h));rw[hs.1,hsi,<-hsa]}
rw[hq];exact qbi o}
 refine Eq.trans (b:=∑ W:q1i o,∑ s0:js o M0,if hs:s0.w=q13 o/\(∀ i,(s0.inactive i).1.1=0)/\q0p s0 then if q3q o W/\q3u o G lam Q W/\W.2 0=q0e o s0 hs.2.2 then (((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^(2*o.R):ℝ):ℂ)*q2m o W*((∏ i:Fin o.k,(∏ p∈(W.2 0 i).1,q00 o.P i p)*q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (h7 W i) (h6 W i) (2*o.R) zo (W.2 0 i).1 ∅:ℝ):ℂ) else (0:ℂ) else (0:ℂ)) ?_ ?_
 . rw[qo];refine q6 rfl fun s0 _=>?_
   by_cases hs:s0.w=q13 o/\(∀ i,(s0.inactive i).1.1=0)/\q0p s0 <;> simp[hs]
 {
refine q6 rfl fun W _=>?_
by_cases hW:q3q o W/\q3u o G lam Q W
. rw[v8 hW]
  have k2:(∑ s0:js o M0,if hs:s0.w=q13 o/\(∀ i,(s0.inactive i).1.1=0)/\q0p s0 then if q3q o W/\q3u o G lam Q W/\W.2 0=q0e o s0 hs.2.2 then (((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^(2*o.R):ℝ):ℂ)*q2m o W*((∏ i:Fin o.k,(∏ p∈(W.2 0 i).1,q00 o.P i p)*q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (h7 W i) (h6 W i) (2*o.R) zo (W.2 0 i).1 ∅:ℝ):ℂ) else 0 else 0)=((((o.J_aux+1).factorial:ℝ)^o.k:ℝ):ℂ)*((((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^(2*o.R):ℝ):ℂ)*q2m o W*((∏ i:Fin o.k,(∏ p∈(W.2 0 i).1,q00 o.P i p)*q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (h7 W i) (h6 W i) (2*o.R) zo (W.2 0 i).1 ∅:ℝ):ℂ)):=by{
have b0:∀ s0:js o M0,(if hs:s0.w=q13 o/\(∀ i,(s0.inactive i).1.1=0)/\q0p s0 then if q3q o W/\q3u o G lam Q W/\W.2 0=q0e o s0 hs.2.2 then (((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^(2*o.R):ℝ):ℂ)*q2m o W*((∏ i:Fin o.k,(∏ p∈(W.2 0 i).1,q00 o.P i p)*q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (h7 W i) (h6 W i) (2*o.R) zo (W.2 0 i).1 ∅:ℝ):ℂ) else 0 else 0)=if (∃ hs:s0.w=q13 o/\(∀ i,(s0.inactive i).1.1=0)/\q0p s0,q0e o s0 hs.2.2=W.2 0) then (((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^(2*o.R):ℝ):ℂ)*q2m o W*((∏ i:Fin o.k,(∏ p∈(W.2 0 i).1,q00 o.P i p)*q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (h7 W i) (h6 W i) (2*o.R) zo (W.2 0 i).1 ∅:ℝ):ℂ) else 0:=fun s0=>by{
by_cases hs:s0.w=q13 o/\(∀ i,(s0.inactive i).1.1=0)/\q0p s0
. rw[dc hs];by_cases hc:q0e o s0 hs.2.2=W.2 0
  . rw[v8 ⟨hW.1,hW.2,hc.symm⟩,v8 ⟨hs,hc⟩]
  . rw[qu (fun h=>hc h.2.2.symm),qu (fun ⟨_,h⟩=>hc h)]
. rw[ll hs,qu (fun ⟨h,_⟩=>hs h)]}
simp_rw[b0,<-wb,qz,w4,<-yt,hu (W.2 0)]}
  rw[k2]
  have he:∀ (t:Fin (2*o.R+1)) (i:Fin o.k),∀ p∈o.P.pool i,q7u p (W.1 t).1:=fun t i p hp=>by
    have w2:Int.gcd (W.1 t).1.1 (W.1 t).1.2=1:=(q4.mp (W.1 t).2).2;have a0:=o.P.prime_mem i p hp;have : NeZero p:=⟨a0.ne_zero⟩;unfold q7u;by_contra h0;push Not at h0;have h1:(p:ℤ) ∣ (W.1 t).1.1:=(ze _ p).mp h0.1;have h2:(p:ℤ) ∣ (W.1 t).1.2:=(ze _ p).mp h0.2;have h3:p ∣ Int.gcd (W.1 t).1.1 (W.1 t).1.2:=bo (yz.mp (f7.mpr h1)) (yz.mp (f7.mpr h2));rw[w2] at h3;exact a0.not_dvd_one h3
  have k1:∀ (i:Fin o.k) (t:Fin (2*o.R)),∀ p∈(W.2 t.castSucc i).1∩(W.2 t.succ i).1,q04 p (W.1 t.castSucc).1=q04 p (W.1 t.succ).1:=fun i t p hp=>by{
have hd:p∈o.P.pool i:=(qh.mp (W.2 t.castSucc i).2).1 (m8.mp hp).1
have hw:p ∣ Mod8bDynCfg.swapSharedD (W.2 t.castSucc) (W.2 t.succ):=by{
unfold Mod8bDynCfg.swapSharedD
exact (vr id hp).trans
  (vr (fun r:Fin o.k=>∏ x∈(W.2 t.castSucc r).1∩(W.2 t.succ r).1,x) (qe i))}
have vi:(p:ℤ) ∣ q21 (W.1 t.castSucc).1 (W.1 t.succ).1:=(yz.mpr hw).trans (hW.1.2.2 t).2.2.2;exact (q9e (o.P.prime_mem i p hd) (he t.castSucc i p hd) (he t.succ i p hd)).mpr vi}
  have va:∀ i:Fin o.k,(∏ p∈(W.2 0 i).1,q00 o.P i p)*q0n o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (h7 W i) (h6 W i) (2*o.R) zo (W.2 0 i).1 ∅=if (∀ p∈(o.P.pool i).filter (fun p=>∃ t,p∈(W.2 t i).1),∃ ℓ:Fin (p+1),∀ t,p∈(W.2 t i).1->q47 p (W.1 t).1 ℓ) then ∏ p∈(o.P.pool i).filter (fun p=>1<=q2r (2*o.R) (fun r=>(W.2 r i).1) p),q00 o.P i p*(o.P.V i)^(-(q2r (2*o.R) (fun r=>(W.2 r i).1) p-1:ℤ)) else 0:=fun i=>qn9 o.P i (fun r=>(W.1 r).1) (fun r=>(W.2 r i).1) (h7 W i) (h6 W i)
      (fun t=>(qh.mp (W.2 t i).2).1) (fun t=>(hf W i t (hW.1.2.2 t).1).1)
      (fun t=>(hf W i t (hW.1.2.2 t).1).2) (fun t=>he t i) (k1 i)
  simp_rw[va]
  have h9:(∀ i:Fin o.k,∀ p∈(o.P.pool i).filter (fun p=>∃ t,p∈(W.2 t i).1),∃ ℓ:Fin (p+1),∀ t,p∈(W.2 t i).1->q47 p (W.1 t).1 ℓ)<->q4i o W:=by{
unfold q4i q4j;constructor
. intro vw p hp;obtain ⟨t0,_,f5⟩:=w6.mp hp;obtain ⟨i0,_,v1⟩:=w6.mp f5;have k0:p∈o.P.pool i0:=(qh.mp (W.2 t0 i0).2).1 v1;obtain ⟨ℓ,kd⟩:=vw i0 p (q4.mpr ⟨k0,t0,v1⟩);refine ⟨ℓ,fun t ⟨i,hpi⟩=>?_⟩;have h5:i=i0:=(by by_contra hne;exact wr.mp (o.P.disjoint_pools i i0 hne) ((qh.mp (W.2 t i).2).1 hpi) k0);exact kd t (h5 ▸ hpi)
. intro f4 i p hp;obtain ⟨_,t0,ht0⟩:=q4.mp hp;obtain ⟨ℓ,kd⟩:=f4 p (w6.mpr ⟨t0,qe _,w6.mpr ⟨i,qe _,ht0⟩⟩);exact ⟨ℓ,fun t ht=>kd t ⟨i,ht⟩⟩}
  by_cases hl:q4i o W
  {
rw[v8 hl];have j1:(∏ i:Fin o.k,if (∀ p∈(o.P.pool i).filter (fun p=>∃ t,p∈(W.2 t i).1),∃ ℓ:Fin (p+1),∀ t,p∈(W.2 t i).1->q47 p (W.1 t).1 ℓ) then ∏ p∈(o.P.pool i).filter (fun p=>1<=q2r (2*o.R) (fun r=>(W.2 r i).1) p),q00 o.P i p*(o.P.V i)^(-(q2r (2*o.R) (fun r=>(W.2 r i).1) p-1:ℤ)) else 0)=∏ i:Fin o.k,∏ p∈(o.P.pool i).filter (fun p=>1<=q2r (2*o.R) (fun r=>(W.2 r i).1) p),q00 o.P i p*(o.P.V i)^(-(q2r (2*o.R) (fun r=>(W.2 r i).1) p-1:ℤ)):=vx rfl fun i _=>v8 (h9.mpr hl i);rw[j1]
have jt:=qjn (J:=o.J_aux) (R:=o.R) o.P (fun i r=>(W.2 r i).1)
  (fun i r=>(qh.mp (W.2 r i).2).1)
  (fun i=>(qh.mp (W.2 0 i).2).2) (fun i t=>((hW.1.2.2 t).1 i).2)
have jb:((qa:Finset (Fin o.k)):Set (Fin o.k)).PairwiseDisjoint (fun i=>(o.P.pool i).filter (fun p=>1<=q2r (2*o.R) (fun r=>(W.2 r i).1) p)):=fun i1 _ i2 _ hne=>(o.P.disjoint_pools i1 i2 hne).mono (zp _ _) (zp _ _)
have u1:(qa:Finset (Fin o.k)).biUnion (fun i=>(o.P.pool i).filter (fun p=>1<=q2r (2*o.R) (fun r=>(W.2 r i).1) p))=q4j o W:=by{
ext p;simp only[q4j,w6,qe,bg,q4];refine ⟨fun ⟨i,_,hge⟩=>?_,fun ⟨t,i,ht⟩=>⟨i,(qh.mp (W.2 t i).2).1 ht,?_⟩⟩
. unfold q2r at hge;dsimp only at hge;by_cases ja:p∈(W.2 0 i).1
  . exact ⟨0,i,ja⟩
  {
rw[qu ja,m7] at hge
have hne:∃ j:Fin (2*o.R),p ∉ (W.2 j.castSucc i).1/\p∈(W.2 j.succ i).1:=by
 by_contra ha;push Not at ha;have : (∑ j:Fin (2*o.R),if p ∉ (W.2 j.castSucc i).1/\p∈(W.2 j.succ i).1 then (1:ℕ) else 0)=0:=qx fun j _=>qu (fun h=>ha j h.1 h.2);omega
obtain ⟨j,_,hj⟩:=hne;exact ⟨j.succ,i,hj⟩}
. unfold q2r;dsimp only;by_cases ja:p∈(W.2 0 i).1;· rw[v8 ja];omega
  {
let S:=qa.filter fun r:Fin (2*o.R+1)=>p∈(W.2 r i).1
have hS:S.Nonempty:=⟨t,q4.mpr ⟨qe _,ht⟩⟩;let r0:=S.min' hS;have a4:0< r0.1:=z6 fun hz=>ja ((show r0=0 from y7 hz) ▸ (q4.mp (Finset.min'_mem S hS)).2);let j0:Fin (2*o.R):=⟨r0.1-1,by omega⟩
have dt:p ∉ (W.2 j0.castSucc i).1/\p∈(W.2 j0.succ i).1:=
 ⟨fun hm=>n9.mpr (show j0.castSucc.1< r0.1 by dsimp[j0];omega) (Finset.min'_le S _ (q4.mpr ⟨qe _,hm⟩)),
  by rw[show j0.succ=r0 from y7 (by dsimp[j0,mf];omega)];exact (q4.mp (Finset.min'_mem S hS)).2⟩
have h1:1<=∑ j:Fin (2*o.R),if p ∉ (W.2 j.castSucc i).1/\p∈(W.2 j.succ i).1 then (1:ℕ) else 0:=
 c9 (by rw[v8 dt]) (gn (f:=fun j:Fin (2*o.R)=>
   if p ∉ (W.2 j.castSucc i).1/\p∈(W.2 j.succ i).1 then (1:ℕ) else 0) (fun _ _=>Nat.zero_le _) (qe j0))
omega}}
have up:(∏ i:Fin o.k,∏ p∈(o.P.pool i).filter (fun p=>1<=q2r (2*o.R) (fun r=>(W.2 r i).1) p),(1:ℝ)/((p:ℝ)+1))=∏ p∈q4j o W,(1:ℝ)/((p:ℝ)+1):=(by rw[<-ew jb,u1]);rw[up] at jt
have hsc:(((o.J_aux+1).factorial:ℝ)^o.k*(∏ i:Fin o.k,o.P.V i)^(-((o.J_aux+1:ℕ):ℤ)))*(∏ i:Fin o.k,o.P.V i)^(-((2*o.R:ℕ):ℤ))*((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^(2*o.R))=q4m o:=by
  unfold q4m Mod8bDynCfg.κ_J;rw[z8 o.V_tot_pos.le,qq];unfold Mod8bDynCfg.V_tot;rw[zpow_neg,zpow_natCast,zpow_neg,zpow_natCast,b6];simp only[de,inv_pow];ring
calc ((((o.J_aux+1).factorial:ℝ)^o.k:ℝ):ℂ)*((((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^(2*o.R):ℝ):ℂ)*q2m o W*((∏ i:Fin o.k,∏ p∈(o.P.pool i).filter (fun p=>1<=q2r (2*o.R) (fun r=>(W.2 r i).1) p),q00 o.P i p*(o.P.V i)^(-(q2r (2*o.R) (fun r=>(W.2 r i).1) p-1:ℤ)):ℝ):ℂ))
    = q2m o W*((((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^(2*o.R))*((((o.J_aux+1).factorial:ℝ)^o.k)*∏ i:Fin o.k,∏ p∈(o.P.pool i).filter (fun p=>1<=q2r (2*o.R) (fun r=>(W.2 r i).1) p),
           q00 o.P i p*(o.P.V i)^(-(q2r (2*o.R) (fun r=>(W.2 r i).1) p-1:ℤ))):ℝ):ℂ):=by push_cast;ring
  _ = q2m o W*((((1/(((o.J_aux+1:ℕ):ℝ)^o.k))^(2*o.R))*(((((o.J_aux+1).factorial:ℝ)^o.k*(∏ i:Fin o.k,o.P.V i)^(-((o.J_aux+1:ℕ):ℤ)))*(∏ i:Fin o.k,o.P.V i)^(-((2*o.R:ℕ):ℤ)))*
          (∏ p∈q4j o W,(1:ℝ)/((p:ℝ)+1))):ℝ):ℂ):=by rw[jt]
  _ = (q4m o:ℂ)*q2m o W*((∏ p∈q4j o W,(1:ℝ)/((p:ℝ)+1):ℝ):ℂ):=by rw[<-hsc];push_cast;ring}
  . rw[qu hl];have wv:∃ i:Fin o.k,¬ (∀ p∈(o.P.pool i).filter (fun p=>∃ t,p∈(W.2 t i).1),∃ ℓ:Fin (p+1),∀ t,p∈(W.2 t i).1->q47 p (W.1 t).1 ℓ):=Classical.not_forall.mp (mt h9.mp hl);obtain ⟨i,hi⟩:=wv;rw[ca (qe i) (qu hi)];simp
. rw[qu hW];exact qx fun s0 _=>by{
by_cases hs:s0.w=q13 o/\(∀ i,(s0.inactive i).1.1=0)/\q0p s0
. rw[dc hs,qu (fun h2=>hW ⟨h2.1,h2.2.1⟩)]
. rw[ll hs]}}
private lemma qk5 (i:Mod8bDynCfg) (G:Mod8bGrid) (lam:Fin i.k->ℝ)
   {M0:ℕ} (o:2*i.R*i.k<=M0) :
   (∑ σ:ws (Fin (q0y i)),((Equiv.Perm.sign σ:ℤ):ℂ)*q6h i G lam M0 σ)=∑ W:q1i i,if q3q i W then (q4m i:ℂ)*q2m i W*(∑ Q:G.Cell,if q3u i G lam Q W then ((G.vol*q0d i.h*(6/v4^2)*(if q4i i W then ∏ p∈q4j i W,(1:ℝ)/((p:ℝ)+1) else 0):ℝ):ℂ) else 0)
    else 0:=by
 rw[qpj i G lam M0];simp_rw[qpc i G lam o,qd];rw[qo];refine q6 rfl fun W _=>?_
 by_cases l:q3q i W
 {
rw[v8 l];refine q6 rfl fun Q _=>?_
by_cases hc:q3u i G lam Q W
. rw[v8 ⟨l,hc⟩,v8 hc];push_cast;ring
. rw[qu (fun h=>hc h.2),qu hc,zk,zk]}
 . rw[qu l];exact qx fun Q _=>by rw[qu (fun h=>l h.1),zk]
private lemma q7x {N:ℕ} (a o c l:ℝ) (h2:0< o) (h7:0<=l) :((qa.filter fun i:Fin N=>|a+o*(i.1:ℝ)-c|<=l).card:ℝ)<=2*l/o+1:=by{
let F:=qa.filter fun i:Fin N=>|a+o*(i.1:ℝ)-c|<=l
by_cases v:F.Nonempty
. let i0:=F.min' v;let i1:=F.max' v;have h0:=d5.mp (q4.mp (Finset.min'_mem F v)).2;have h1:=d5.mp (q4.mp (Finset.max'_mem F v)).2;have h8:i0.1<=i1.1:=Finset.min'_le F i1 (Finset.max'_mem F v)
  have h4:F.image Fin.val⊆q9 i0.1 i1.1:=fun n hn=>by
   obtain ⟨i,hi,rfl⟩:=vl.mp hn;exact qk.mpr ⟨Finset.min'_le F i hi,Finset.le_max' F i hi⟩
  have z:F.card<=i1.1-i0.1+1:=by
   have hc:=(sn F Fin.val_injective).symm.trans_le (wk h4);rw[m3] at hc;omega
  have h6:((i1.1-i0.1:ℕ):ℝ)<=2*l/o:=(by rw[di h8,wd h2];nlinarith);have ha:(F.card:ℝ)<=((i1.1-i0.1:ℕ):ℝ)+1:=(by exact_mod_cast z);linarith
. change (F.card:ℝ)<=_;rw[yu.mp v,cr,k7];positivity}
private lemma qob (G:Mod8bGrid) (i:Mod8bDynCfg) (lam:Fin i.k->ℝ)
   (v1:(i.h:ℝ)< i.A_box*i.B_box)
   (jt:(q1c i:ℝ)/(G.N3:ℝ)<=1/64)
   (w:q0l i) (ct:i.PhysPrimeTuple)
   (I_sub BndI3:Finset (Fin G.N3))
   (hy:I_sub=qa.filter fun i3=>(1/32:ℝ)<=jy (G.a3 i3) w.1/\jy (G.a3 i3) w.1<=32)
   (h9:∀ i3:Fin G.N3,∀ r:ℝ,G.a3 i3<=r->r<=G.b3 i3->
    |jy r w.1-jy (G.a3 i3) w.1|<=(q1c i:ℝ)/(G.N3:ℝ))
   (hn:∀ i3∈I_sub,∀ r:ℝ,G.a3 i3<=r->r<=G.b3 i3->(1/64:ℝ)<=jy r w.1/\jy r w.1<=33)
   (hb:∀ i3∈I_sub,i3 ∉ BndI3->∀ r:ℝ,G.a3 i3<=r->r<=G.b3 i3->(q08 i lam (q0q ct) (q1d r w.1)<->q08 i lam (q0q ct) (q1d (G.a3 i3) w.1)))
   (j1:|(w.1.2:ℝ)|<=(q1c i:ℝ))
   {v:i.PhysBaseV} (hv:v∈i.physGoodV) :
   let Wbd:ℕ:=q1c i;let ε1:ℝ:=33*(15/(G.N1:ℝ))+16*(Wbd:ℝ)/(G.N3:ℝ);let ε2:ℝ:=33/(G.N2:ℝ)+2*(Wbd:ℝ)/(G.N3:ℝ)+15*(Wbd:ℝ)/(G.N1:ℝ);let B1:Finset G.Cell:=qa.filter fun Q=>Q.2.2∈I_sub/\(|G.a1 Q.1*jy (G.a3 Q.2.2) w.1-1|<=ε1\/|G.a1 Q.1*jy (G.a3 Q.2.2) w.1-16|<=ε1)
   let B2:Finset G.Cell:=qa.filter fun Q=>Q.2.2∈I_sub/\(|G.a2 Q.2.1*jy (G.a3 Q.2.2) w.1+(i.h:ℝ)/(i.A_box*i.B_box*G.a1 Q.1)*(w.1.2:ℝ)-1|<=ε2\/
      |G.a2 Q.2.1*jy (G.a3 Q.2.2) w.1+(i.h:ℝ)/(i.A_box*i.B_box*G.a1 Q.1)*(w.1.2:ℝ)-2|<=ε2)
   let B3:Finset G.Cell:=qa.filter fun Q=>Q.2.2∈BndI3
   G.cellOf i v ∉ B1∪B2∪B3->
    let u:=v.vec.1.natAbs;let y:=v.vec.2.natAbs;let wv:=q1o i.h u y w.1
    (i.A_box<=(wv.1:ℝ)/\(wv.1:ℝ)<=16*i.A_box/\i.B_box<=(wv.2:ℝ)/\(wv.2:ℝ)<=2*i.B_box/\q08 i lam (q0q ct) (q1d ((q0f i.h u y:ℝ)/(u:ℝ)) w.1))<->
    (q0m i G (G.cellOf i v) w.1/\q08 i lam (q0q ct) (q1d (G.a3 (G.cellOf i v).2.2) w.1)):=by
 intro Wbd ε1 ε2 B1 B2 B3 hnot;set Q:=G.cellOf i v;set u:=v.vec.1.natAbs;set y:=v.vec.2.natAbs;have hl:=G.inCell_cellOf i v;have h4:=G.cell_bounds Q;have z:=i.A_box_pos;have h3:=i.B_box_pos;have hj:(0:ℝ)<=(G.N1:ℝ):=qf _;have hz:(0:ℝ)<=(G.N2:ℝ):=qf _;have ug:(0:ℝ)<=(Wbd:ℝ):=qf _;have he:0< u:=by have:=v.vec_pos.1;omega
 have h7:(0:ℝ)<(u:ℝ):=wc.mpr he;have hp:u.Coprime y:=(q4.mp hv).2.1;let o:ℝ:=(u:ℝ)/i.A_box;let ha:ℝ:=(y:ℝ)/i.B_box;let l:ℝ:=(q0f i.h u y:ℝ)/(u:ℝ)
 have h5:G.a1 Q.1<=o/\o<=G.b1 Q.1:=by{
have h1:=qk.mp hl.1;have a0:i.A_box*G.a1 Q.1<=(u:ℝ):=(Nat.le_ceil _).trans (by exact_mod_cast h1.1)
have wt:(u:ℝ)<=i.A_box*G.b1 Q.1:=
 (by exact_mod_cast h1.2:(u:ℝ)<=(⌊i.A_box*G.b1 Q.1⌋₊:ℝ)).trans
   (zu (qs z.le (by linarith [h4.1,h4.2.1])))
exact ⟨(wd z).mpr (by linarith),(vy z).mpr (by linarith)⟩}
 have ji:G.a2 Q.2.1<=ha/\ha<=G.b2 Q.2.1:=by{
have h2:=qk.mp hl.2.1;have a0:i.B_box*G.a2 Q.2.1<=(y:ℝ):=(Nat.le_ceil _).trans (by exact_mod_cast h2.1)
have wt:(y:ℝ)<=i.B_box*G.b2 Q.2.1:=
 (by exact_mod_cast h2.2:(y:ℝ)<=(⌊i.B_box*G.b2 Q.2.1⌋₊:ℝ)).trans
   (zu (qs h3.le (by linarith [h4.2.2.2.2.1,h4.2.2.2.2.2.1])))
exact ⟨(wd h3).mpr (by linarith),(vy h3).mpr (by linarith)⟩}
 have h8:G.a3 Q.2.2<=l/\l<=G.b3 Q.2.2:=⟨(wd h7).mpr hl.2.2.1,(vy h7).mpr hl.2.2.2⟩;have vs:((q1o i.h u y w.1).1:ℝ)=i.A_box*(o*jy l w.1):=by unfold q1o jy;dsimp[o,l];push_cast;field_simp [z.ne',h7.ne']
 have vt:((q1o i.h u y w.1).2:ℝ)=i.B_box*(ha*jy l w.1+(i.h:ℝ)/(i.A_box*i.B_box*o)*(w.1.2:ℝ)):=by{
have hdet:(u:ℝ)*(q3v i.h u y:ℝ)=(i.h:ℝ)+(y:ℝ)*(q0f i.h u y:ℝ):=(by exact_mod_cast q6m (h:=i.h) he hp);unfold q1o jy;dsimp[o,ha,l];push_cast
have hD:(q3v i.h u y:ℝ)=((i.h:ℝ)+(y:ℝ)*(q0f i.h u y:ℝ))/(u:ℝ):=
 eq_div_of_mul_eq h7.ne' (by linarith)
rw[hD];field_simp [z.ne',h3.ne',h7.ne'];ring}
 have ho:(i.A_box<=((q1o i.h u y w.1).1:ℝ)/\((q1o i.h u y w.1).1:ℝ)<=16*i.A_box)<->((1:ℝ)<=o*jy l w.1/\o*jy l w.1<=16):=by rw[vs,wy (16:ℝ) i.A_box,le_mul_iff_one_le_right z,mul_le_mul_iff_right₀ z]
 have k0:(i.B_box<=((q1o i.h u y w.1).2:ℝ)/\((q1o i.h u y w.1).2:ℝ)<=2*i.B_box)<->((1:ℝ)<=ha*jy l w.1+(i.h:ℝ)/(i.A_box*i.B_box*o)*(w.1.2:ℝ)/\ha*jy l w.1+(i.h:ℝ)/(i.A_box*i.B_box*o)*(w.1.2:ℝ)<=2):=by rw[vt,wy (2:ℝ) i.B_box,le_mul_iff_one_le_right h3,mul_le_mul_iff_right₀ h3]
 by_cases hm:Q.2.2∈I_sub
 {
have v3:Q ∉ B1:=fun h=>hnot (b7 _ (b7 _ h))
have va:Q ∉ B2:=fun h=>hnot (b7 _ (g3 _ h));have vc:Q.2.2 ∉ BndI3:=fun h=>hnot (g3 _ (q4.mpr ⟨qe _,h⟩));have hf:=hn Q.2.2 hm l h8.1 h8.2;have hq:=h9 Q.2.2 l h8.1 h8.2;have h6:0<=jy l w.1:=(by linarith [hf.1])
have up:|o*jy l w.1-G.a1 Q.1*jy (G.a3 Q.2.2) w.1|<=ε1:=by{
have u2:o*jy l w.1-G.a1 Q.1*jy (G.a3 Q.2.2) w.1=
   (o-G.a1 Q.1)*jy l w.1+G.a1 Q.1*(jy l w.1-jy (G.a3 Q.2.2) w.1):=by ring
rw[u2];refine (lf _ _).trans (zb ?_ ?_)
. rw[gk,vz (pn.mpr h5.1),vz h6];exact (ql (show o-G.a1 Q.1<=15/(G.N1:ℝ) by linarith [h5.2,h4.2.2.2.1]) hf.2 h6 (yx (by norm_num) hj)).trans_eq (by ring)
. rw[gk,vz (by linarith [h4.1])]
  exact (ql (show G.a1 Q.1<=16 by linarith [h4.2.1,h4.2.2.1]) hq (z9 _) (by norm_num)).trans_eq (by ring)}
have uv:|(ha*jy l w.1+(i.h:ℝ)/(i.A_box*i.B_box*o)*(w.1.2:ℝ)) - (G.a2 Q.2.1*jy (G.a3 Q.2.2) w.1+(i.h:ℝ)/(i.A_box*i.B_box*G.a1 Q.1)*(w.1.2:ℝ))|<=ε2:=by{
have u2:(ha*jy l w.1+(i.h:ℝ)/(i.A_box*i.B_box*o)*(w.1.2:ℝ)) - (G.a2 Q.2.1*jy (G.a3 Q.2.2) w.1+(i.h:ℝ)/(i.A_box*i.B_box*G.a1 Q.1)*(w.1.2:ℝ))=(ha-G.a2 Q.2.1)*jy l w.1+G.a2 Q.2.1*(jy l w.1-jy (G.a3 Q.2.2) w.1)+((i.h:ℝ)/(i.A_box*i.B_box))*((G.a1 Q.1-o)/(o*G.a1 Q.1))*(w.1.2:ℝ):=by
  have a4:(0:ℝ)< G.a1 Q.1:=(by linarith [h4.1]);have vi:(0:ℝ)< o:=(by linarith [h4.1,h5.1]);field_simp [z.ne',h3.ne',a4.ne',vi.ne'];ring
rw[u2];refine (lf _ _).trans (zb ((lf _ _).trans (zb ?_ ?_)) ?_)
. rw[gk,vz (pn.mpr ji.1),vz h6];exact (ql (show ha-G.a2 Q.2.1<=1/(G.N2:ℝ) by linarith [ji.2,h4.2.2.2.2.2.2.2.1]) hf.2 h6 (yx wm hz)).trans_eq (by ring)
. rw[gk,vz (by linarith [h4.2.2.2.2.1])]
  exact (ql (show G.a2 Q.2.1<=2 by linarith [h4.2.2.2.2.2.1,h4.2.2.2.2.2.2.1]) hq (z9 _) (by norm_num)).trans_eq (by ring)
. have w2:(i.h:ℝ)/(i.A_box*i.B_box)<=1:=(gm (b9 z h3)).mpr v1.le
  have k1:0<=(i.h:ℝ)/(i.A_box*i.B_box):=yx (qf _) (b9 z h3).le;have ab:(1:ℝ)<=o*G.a1 Q.1:=(by nlinarith [h4.1,h5.1])
  have w0:|(G.a1 Q.1-o)/(o*G.a1 Q.1)|<=15/(G.N1:ℝ):=by{
rw[fu,abs_sub_comm,vz (pn.mpr h5.1),vz (by linarith:(0:ℝ)<=o*G.a1 Q.1)]
exact (div_le_self (pn.mpr h5.1) ab).trans (by linarith [h5.2,h4.2.2.2.1])}
  rw[gk,gk,vz k1];exact (ql (ql w2 w0 (z9 _) wm) j1 (z9 _) (qs wm (yx (by norm_num) hj))).trans_eq (by ring)}
have hg:ε1 < |G.a1 Q.1*jy (G.a3 Q.2.2) w.1-1|/\ε1 < |G.a1 Q.1*jy (G.a3 Q.2.2) w.1-16|:=(by have h:=mt (fun h0=>q4.mpr ⟨qe _,hm,h0⟩) v3;push Not at h;exact h);have hi:ε2 < |G.a2 Q.2.1*jy (G.a3 Q.2.2) w.1+(i.h:ℝ)/(i.A_box*i.B_box*G.a1 Q.1)*(w.1.2:ℝ)-1|/\ε2 < |G.a2 Q.2.1*jy (G.a3 Q.2.2) w.1+(i.h:ℝ)/(i.A_box*i.B_box*G.a1 Q.1)*(w.1.2:ℝ)-2|:=(by have h:=mt (fun h0=>q4.mpr ⟨qe _,hm,h0⟩) va;push Not at h;exact h)
have k2:((1:ℝ)<=o*jy l w.1/\o*jy l w.1<=16)<->((1:ℝ)<=G.a1 Q.1*jy (G.a3 Q.2.2) w.1/\G.a1 Q.1*jy (G.a3 Q.2.2) w.1<=16):=by
 have hd:=d5.mp up;have js:=lt_abs.mp hg.1;have u3:=lt_abs.mp hg.2;constructor <;> rintro ⟨h1,h2⟩ <;> exact ⟨by rcases js with h | h <;> linarith,by rcases u3 with h | h <;> linarith⟩
have kd:((1:ℝ)<=ha*jy l w.1+(i.h:ℝ)/(i.A_box*i.B_box*o)*(w.1.2:ℝ)/\ha*jy l w.1+(i.h:ℝ)/(i.A_box*i.B_box*o)*(w.1.2:ℝ)<=2)<->((1:ℝ)<=G.a2 Q.2.1*jy (G.a3 Q.2.2) w.1+(i.h:ℝ)/(i.A_box*i.B_box*G.a1 Q.1)*(w.1.2:ℝ)/\G.a2 Q.2.1*jy (G.a3 Q.2.2) w.1+(i.h:ℝ)/(i.A_box*i.B_box*G.a1 Q.1)*(w.1.2:ℝ)<=2):=by
 have hd:=d5.mp uv;have js:=lt_abs.mp hi.1;have vw:=lt_abs.mp hi.2;constructor <;> rintro ⟨h1,h2⟩ <;> exact ⟨by rcases js with h | h <;> linarith,by rcases vw with h | h <;> linarith⟩
have u1:=hb Q.2.2 hm vc l h8.1 h8.2;dsimp only;have hL:(i.A_box<=((q1o i.h u y w.1).1:ℝ)/\((q1o i.h u y w.1).1:ℝ)<=16*i.A_box/\i.B_box<=((q1o i.h u y w.1).2:ℝ)/\((q1o i.h u y w.1).2:ℝ)<=2*i.B_box/\q08 i lam (q0q ct) (q1d l w.1))<->((i.A_box<=((q1o i.h u y w.1).1:ℝ)/\((q1o i.h u y w.1).1:ℝ)<=16*i.A_box)/\(i.B_box<=((q1o i.h u y w.1).2:ℝ)/\((q1o i.h u y w.1).2:ℝ)<=2*i.B_box)/\q08 i lam (q0q ct) (q1d l w.1)):=⟨fun ⟨a,b,c,d,e⟩=>⟨⟨a,b⟩,⟨c,d⟩,e⟩,fun ⟨⟨a,b⟩,⟨c,d⟩,e⟩=>⟨a,b,c,d,e⟩⟩
have hR:(q0m i G Q w.1/\q08 i lam (q0q ct) (q1d (G.a3 Q.2.2) w.1))<->(((1:ℝ)<=G.a1 Q.1*jy (G.a3 Q.2.2) w.1/\G.a1 Q.1*jy (G.a3 Q.2.2) w.1<=16)/\((1:ℝ)<=G.a2 Q.2.1*jy (G.a3 Q.2.2) w.1+(i.h:ℝ)/(i.A_box*i.B_box*G.a1 Q.1)*(w.1.2:ℝ)/\G.a2 Q.2.1*jy (G.a3 Q.2.2) w.1+(i.h:ℝ)/(i.A_box*i.B_box*G.a1 Q.1)*(w.1.2:ℝ)<=2)/\q08 i lam (q0q ct) (q1d (G.a3 Q.2.2) w.1)):=by
 unfold q0m;exact ⟨fun ⟨⟨a,b,c,d⟩,e⟩=>⟨⟨a,b⟩,⟨c,d⟩,e⟩,fun ⟨⟨a,b⟩,⟨c,d⟩,e⟩=>⟨⟨a,b,c,d⟩,e⟩⟩
rw[hL,hR,ho,k0,k2,kd,u1]}
 {
have jb:jy (G.a3 Q.2.2) w.1<1/32\/32< jy (G.a3 Q.2.2) w.1:=by
 rw[hy] at hm;have h:=mt (fun h0=>q4.mpr ⟨qe _,h0⟩) hm;push Not at h
 by_cases h1:jy (G.a3 Q.2.2) w.1<1/32;exact Or.inl h1;exact Or.inr (h (le_of_not_gt h1))
have hd:=d5.mp ((h9 Q.2.2 l h8.1 h8.2).trans jt);have j0:(1:ℝ)<=o:=(by linarith [h5.1,h4.1]);have hw:o<=16:=(by linarith [h5.2,h4.2.2.1])
have hr:¬ (i.A_box<=((q1o i.h u y w.1).1:ℝ)/\((q1o i.h u y w.1).1:ℝ)<=16*i.A_box):=by{
rw[ho];rintro ⟨h1,h2⟩
rcases jb with hlt | hgt
. have ht:jy l w.1<1/16:=by linarith
  have b4:o*jy l w.1<1:=by{
calc o*jy l w.1< o*(1/16):=mul_lt_mul_of_pos_left ht (by linarith)
 _ <=16*(1/16):=q7 hw (by norm_num)
 _ = 1:=by norm_num}
  linarith
. have ht:16< jy l w.1:=by linarith
  have w1:16< o*jy l w.1:=by{
calc (16:ℝ)=1*16:=by norm_num
 _ < 1*jy l w.1:=mul_lt_mul_of_pos_left ht zero_lt_one
 _ <=o*jy l w.1:=q7 j0 (by linarith)}
  linarith}
have hu:¬ q0m i G Q w.1:=fun h=>by
 have ht:=q31 h;rcases jb with hlt | hgt <;> linarith
exact ⟨fun h=>cy ⟨h.1,h.2.1⟩ hr,fun h=>cy h.1 hu⟩}
set_option maxHeartbeats 600000 in
private lemma qmm (G:Mod8bGrid) (cfg:Mod8bDynCfg) (lam:Fin cfg.k->ℝ) {pMax:ℕ}
   (hhAB:(cfg.h:ℝ)< cfg.A_box*cfg.B_box)
   (hP_le:∀ i:Fin cfg.k,∀ p∈cfg.P.pool i,p<=pMax)
   (hW_N3:(q1c cfg:ℝ)/(G.N3:ℝ)<=1/64)
   (w:q0l cfg) (ct:cfg.PhysPrimeTuple) :
   let Wbd:ℕ:=q1c cfg;let Pcard:ℕ:=∏ i:Fin cfg.k,(cfg.P.pool i).card;let dMax:ℕ:=pMax^(cfg.k*cfg.J_aux);let Lmax:ℕ:=⌊cfg.Y^(1/5:ℝ)⌋₊;let BndG:ℕ:=4*((cfg.J_aux+1)^cfg.k*Lmax*(⌈((Lmax*dMax:ℕ):ℝ)*4096⌉₊+2)+2^cfg.k*((cfg.J_aux+1)^cfg.k*Pcard)^2*Pcard*(⌈((dMax*pMax^cfg.k:ℕ):ℝ)*4096⌉₊+2))
   ∃ Bnd:Finset G.Cell,(Bnd.card:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ)<=11000*(Wbd:ℝ)*(1/(G.N1:ℝ)+1/(G.N2:ℝ)+1/(G.N3:ℝ))+(BndG:ℝ)/(G.N3:ℝ)/\∀ v∈cfg.physGoodV,G.cellOf cfg v ∉ Bnd->
       let u:=v.vec.1.natAbs;let y:=v.vec.2.natAbs;let wv:=q1o cfg.h u y w.1
       (cfg.A_box<=(wv.1:ℝ)/\(wv.1:ℝ)<=16*cfg.A_box/\cfg.B_box<=(wv.2:ℝ)/\(wv.2:ℝ)<=2*cfg.B_box/\q08 cfg lam (q0q ct) (q1d ((q0f cfg.h u y:ℝ)/(u:ℝ)) w.1))<->
       (q0m cfg G (G.cellOf cfg v) w.1/\q08 cfg lam (q0q ct) (q1d (G.a3 (G.cellOf cfg v).2.2) w.1)):=by
 intro Wbd Pcard dMax Lmax BndG;have hN1:(0:ℝ)<(G.N1:ℝ):=wc.mpr G.hN1;have hN2:(0:ℝ)<(G.N2:ℝ):=wc.mpr G.hN2;have hN3:(0:ℝ)<(G.N3:ℝ):=wc.mpr G.hN3;have hNprod:(0:ℝ)<((G.N1*G.N2*G.N3:ℕ):ℝ):=by push_cast;positivity
 have hWbd1:(1:ℝ)<=(Wbd:ℝ):=by dsimp[Wbd,q1c];exact_mod_cast (by omega:1<=_+32)
 have hw_prim:Int.gcd w.1.1 w.1.2=1:=(q4.mp w.2).2
 have hw2_le:|(w.1.2:ℝ)|<=(Wbd:ℝ):=by
   have h2:=qk.mp (v9.mp (q4.mp w.2).1).2;exact d5.mpr ⟨by exact_mod_cast h2.1,by exact_mod_cast h2.2⟩
 let I_sub:Finset (Fin G.N3):=qa.filter fun i3=>(1/32:ℝ)<=jy (G.a3 i3) w.1/\jy (G.a3 i3) w.1<=32
 have htau_drift:∀ i3:Fin G.N3,∀ r:ℝ,G.a3 i3<=r->r<=G.b3 i3->
     |jy r w.1-jy (G.a3 i3) w.1|<=(Wbd:ℝ)/(G.N3:ℝ):=fun i3 r hr1 hr2=>by
   have hb:=G.cell_bounds (⟨0,G.hN1⟩,⟨0,G.hN2⟩,i3);have hsub:jy r w.1-jy (G.a3 i3) w.1=(r-G.a3 i3)*(w.1.2:ℝ):=(by unfold jy;ring);rw[hsub,gk,vz (pn.mpr hr1)];have hdr:r-G.a3 i3<=1/(G.N3:ℝ):=(by linarith [hb.2.2.2.2.2.2.2.2.2.2.2]);exact (ql hdr hw2_le (z9 _) (by positivity)).trans_eq (by ring)
 have htau_sub:∀ i3∈I_sub,∀ r:ℝ,G.a3 i3<=r->r<=G.b3 i3->(1/64:ℝ)<=jy r w.1/\jy r w.1<=33:=fun i3 hi3 r hr1 hr2=>by
   have hI:=(q4.mp hi3).2;have hd:=(htau_drift i3 r hr1 hr2).trans hW_N3;have ha:=d5.mp hd;exact ⟨by linarith,by linarith⟩
 have hD_pos:∀ d∈q0q ct,0< d/\d<=dMax:=fun d hd=>by{
obtain ⟨b,hb,rfl⟩:=vl.mp hd;have hbi:∀ i,b i∈(ct i).1:=fun i=>bc.mp hb i
have hfac:cfg.cProd ct=(∏ i:Fin cfg.k,b i)*(∏ i:Fin cfg.k,∏ p∈(ct i).1.erase (b i),p):=by
  unfold Mod8bDynCfg.cProd;rw[<-zi];exact vx rfl fun i _=>(dw (ct i).1 id (hbi i)).symm
have hbp:0< ∏ i:Fin cfg.k,b i:=vp fun i _=>(cfg.P.prime_mem i _ ((qh.mp (ct i).2).1 (hbi i))).pos;rw[hfac,fd _ hbp];refine ⟨vp fun i _=>vp fun p hp=>(cfg.P.prime_mem i p ((qh.mp (ct i).2).1 (yy hp))).pos,?_⟩
calc (∏ i:Fin cfg.k,∏ p∈(ct i).1.erase (b i),p)
    <= ∏ i:Fin cfg.k,∏ _p∈(ct i).1.erase (b i),pMax:=co fun i _=>co fun p hp=>hP_le i p ((qh.mp (ct i).2).1 (yy hp))
  _ = ∏ _i:Fin cfg.k,pMax^cfg.J_aux:=vx rfl fun i _=>by{
rw[zr,uc (hbi i),(qh.mp (ct i).2).2,rm]}
  _ = dMax:=by rw[zr,wj,wn,<-pow_mul,wy]}
 have hD_card:(q0q ct).card<=(cfg.J_aux+1)^cfg.k:=by
   unfold q0q;refine dh.trans ?_;rw[pe];simp_rw[fun i=>(qh.mp (ct i).2).2,zr,wj,wn];exact zo
 have hBndI3_ex:∃ BndI3:Finset (Fin G.N3),BndI3⊆I_sub/\BndI3.card<=BndG/\∀ i3∈I_sub,i3 ∉ BndI3->∀ r:ℝ,G.a3 i3<=r->r<=G.b3 i3->(q08 cfg lam (q0q ct) (q1d r w.1)<->q08 cfg lam (q0q ct) (q1d (G.a3 i3) w.1)):=by{
by_cases hne:I_sub.Nonempty
. let i0:=I_sub.min' hne;let g0:=q1d (G.a3 i0) w.1;have hi0:i0∈I_sub:=Finset.min'_mem I_sub hne;have hdet:=q53 hw_prim
  have hmono:∀ i∈I_sub,∀ j∈I_sub,∀ r1 r2:ℝ,G.a3 i<=r1->r1<=G.b3 i->G.a3 j<=r2->r2<=G.b3 j->r1< r2->q1d r1 w.1< q1d r2 w.1:=fun i hi j hj r1 r2 h1a h1b h2a h2b hlt=>by{
have ht1:=(htau_sub i hi r1 h1a h1b).1;have ht2:=(htau_sub j hj r2 h2a h2b).1
have hsub:q1d r2 w.1-q1d r1 w.1=(r2-r1)/(jy r1 w.1*jy r2 w.1):=
  qoa hdet (by linarith) (by linarith)
have hpos:0<(r2-r1)/(jy r1 w.1*jy r2 w.1):=nb (by linarith) (by positivity)
linarith}
  have hbd:∀ i∈I_sub,∀ r:ℝ,G.a3 i<=r->r<=G.b3 i->g0<=q1d r w.1/\q1d r w.1<=g0+4096:=fun i hi r hr1 hr2=>by{
have ht0:=(htau_sub i0 hi0 (G.a3 i0) zo (G.cell_bounds (⟨0,G.hN1⟩,⟨0,G.hN2⟩,i0)).2.2.2.2.2.2.2.2.2.1).1;have ht1:=(htau_sub i hi r hr1 hr2).1
have hsub:q1d r w.1-g0=(r-G.a3 i0)/(jy (G.a3 i0) w.1*jy r w.1):=
  qoa hdet (by linarith) (by linarith)
have ha_le:G.a3 i0<=G.a3 i:=qm (by exact_mod_cast Finset.min'_le I_sub i hi) hN3.le
have hb1:=G.cell_bounds (⟨0,G.hN1⟩,⟨0,G.hN2⟩,i);have hb0:=G.cell_bounds (⟨0,G.hN1⟩,⟨0,G.hN2⟩,i0);have hdr0:0<=r-G.a3 i0:=(by linarith);have hdr1:r-G.a3 i0<=1:=(by linarith [hb1.2.2.2.2.2.2.2.2.2.2.1,hb0.2.2.2.2.2.2.2.2.1]);have hden:(1/4096:ℝ)<=jy (G.a3 i0) w.1*jy r w.1:=(by nlinarith);have hq0:0<=(r-G.a3 i0)/(jy (G.a3 i0) w.1*jy r w.1):=yx hdr0 (by linarith)
have hq1:(r-G.a3 i0)/(jy (G.a3 i0) w.1*jy r w.1)<=4096:=by
  rw[vy (by linarith)];nlinarith
exact ⟨by linarith,by linarith⟩}
  obtain ⟨BndI3,hsub3,hcard3,hconst3⟩:=
    q9z G cfg lam (q0q ct) hD_pos hP_le I_sub (fun r=>q1d r w.1) (by norm_num:(0:ℝ)<=4096) hmono hbd
  refine ⟨BndI3,hsub3,hcard3.trans ?_,fun i3 hi3 hni3 r hr1 hr2=>by
    have hc:=hconst3 i3 hi3 hni3 r hr1 hr2
    rwa[q4o,q4o] at hc⟩
  have h1:(q0q ct).card*Lmax*(⌈((Lmax*dMax:ℕ):ℝ)*4096⌉₊+2)<=(cfg.J_aux+1)^cfg.k*Lmax*(⌈((Lmax*dMax:ℕ):ℝ)*4096⌉₊+2):=yw _ (yw _ hD_card);have h2:2^cfg.k*((q0q ct).card*Pcard)^2*Pcard*(⌈((dMax*pMax^cfg.k:ℕ):ℝ)*4096⌉₊+2)<=2^cfg.k*((cfg.J_aux+1)^cfg.k*Pcard)^2*Pcard*(⌈((dMax*pMax^cfg.k:ℕ):ℝ)*4096⌉₊+2):=yw _ (yw _ (ye _ (p5 (yw _ hD_card) 2)));exact ye 4 (ss h1 h2)
. exact ⟨∅,Finset.empty_subset _,Nat.zero_le _,fun i3 hi3=>cy ⟨i3,hi3⟩ hne⟩}
 obtain ⟨BndI3,_,hBndI3_card,hBndI3_const⟩:=hBndI3_ex;let ε1:ℝ:=33*(15/(G.N1:ℝ))+16*(Wbd:ℝ)/(G.N3:ℝ);let ε2:ℝ:=33/(G.N2:ℝ)+2*(Wbd:ℝ)/(G.N3:ℝ)+15*(Wbd:ℝ)/(G.N1:ℝ);let B1:Finset G.Cell:=qa.filter fun Q=>Q.2.2∈I_sub/\(|G.a1 Q.1*jy (G.a3 Q.2.2) w.1-1|<=ε1\/|G.a1 Q.1*jy (G.a3 Q.2.2) w.1-16|<=ε1)
 let B2:Finset G.Cell:=qa.filter fun Q=>Q.2.2∈I_sub/\(|G.a2 Q.2.1*jy (G.a3 Q.2.2) w.1+(cfg.h:ℝ)/(cfg.A_box*cfg.B_box*G.a1 Q.1)*(w.1.2:ℝ)-1|<=ε2\/
     |G.a2 Q.2.1*jy (G.a3 Q.2.2) w.1+(cfg.h:ℝ)/(cfg.A_box*cfg.B_box*G.a1 Q.1)*(w.1.2:ℝ)-2|<=ε2)
 let B3:Finset G.Cell:=qa.filter fun Q=>Q.2.2∈BndI3;refine ⟨B1∪B2∪B3,?_,?_⟩
 {
have hB1:(B1.card:ℝ)<=(G.N2:ℝ)*(G.N3:ℝ)*(2*(2*ε1/(15/(32*(G.N1:ℝ)))+1)):=by{
have hcnt:(B1.card:ℝ)=∑ i2:Fin G.N2,∑ i3:Fin G.N3,((qa.filter fun i1:Fin G.N1=>i3∈I_sub/\(|G.a1 i1*jy (G.a3 i3) w.1-1|<=ε1\/|G.a1 i1*jy (G.a3 i3) w.1-16|<=ε1)).card:ℝ):=by
  have hsum:=cd (fun Q:G.Cell=>Q.2.2∈I_sub/\(|G.a1 Q.1*jy (G.a3 Q.2.2) w.1-1|<=ε1\/|G.a1 Q.1*jy (G.a3 Q.2.2) w.1-16|<=ε1)) qa;change ((qa.filter _).card:ℝ)=_;rw[hsum,f9,yq];simp_rw[yq,cd,f9];rw[qo];refine q6 rfl fun i2 _=>?_;rw[qo]
rw[hcnt]
have hinner:∀ (i2:Fin G.N2) (i3:Fin G.N3),((qa.filter fun i1:Fin G.N1=>i3∈I_sub/\(|G.a1 i1*jy (G.a3 i3) w.1-1|<=ε1\/|G.a1 i1*jy (G.a3 i3) w.1-16|<=ε1)).card:ℝ)<=2*(2*ε1/(15/(32*(G.N1:ℝ)))+1):=fun _ i3=>by{
by_cases hi3:i3∈I_sub
. have htau:(1/32:ℝ)<=jy (G.a3 i3) w.1:=(q4.mp hi3).2.1
  have hst:(15:ℝ)/(32*(G.N1:ℝ))<=15/(G.N1:ℝ)*jy (G.a3 i3) w.1:=by
    have : (15:ℝ)/(32*(G.N1:ℝ))=15/(G.N1:ℝ)*(1/32):=(by ring);rw[this];exact q5 htau (by positivity)
  have hstep_pos:0<15/(G.N1:ℝ)*jy (G.a3 i3) w.1:=by positivity
  have hsub:(qa.filter fun i1:Fin G.N1=>i3∈I_sub/\(|G.a1 i1*jy (G.a3 i3) w.1-1|<=ε1\/|G.a1 i1*jy (G.a3 i3) w.1-16|<=ε1)) ⊆
      (qa.filter fun i1:Fin G.N1=>|jy (G.a3 i3) w.1+(15/(G.N1:ℝ)*jy (G.a3 i3) w.1)*(i1.1:ℝ)-1|<=ε1) ∪
      (qa.filter fun i1:Fin G.N1=>|jy (G.a3 i3) w.1+(15/(G.N1:ℝ)*jy (G.a3 i3) w.1)*(i1.1:ℝ)-16|<=ε1):=by
    intro i1 hi1;have h:=(q4.mp hi1).2.2;have heq:G.a1 i1*jy (G.a3 i3) w.1=jy (G.a3 i3) w.1+(15/(G.N1:ℝ)*jy (G.a3 i3) w.1)*(i1.1:ℝ):=(by unfold Mod8bGrid.a1;ring);rw[heq] at h;rcases h with h | h
    . exact b7 _ (q4.mpr ⟨qe _,h⟩)
    . exact g3 _ (q4.mpr ⟨qe _,h⟩)
  have hle1:((qa.filter fun i1:Fin G.N1=>i3∈I_sub/\(|G.a1 i1*jy (G.a3 i3) w.1-1|<=ε1\/|G.a1 i1*jy (G.a3 i3) w.1-16|<=ε1)).card:ℝ)<=((qa.filter fun i1:Fin G.N1=>|jy (G.a3 i3) w.1+(15/(G.N1:ℝ)*jy (G.a3 i3) w.1)*(i1.1:ℝ)-1|<=ε1).card:ℝ)+((qa.filter fun i1:Fin G.N1=>|jy (G.a3 i3) w.1+(15/(G.N1:ℝ)*jy (G.a3 i3) w.1)*(i1.1:ℝ)-16|<=ε1).card:ℝ):=(by exact_mod_cast (wk hsub).trans (br _ _));have hb1:=q7x (N:=G.N1) (jy (G.a3 i3) w.1) (15/(G.N1:ℝ)*jy (G.a3 i3) w.1) 1 ε1 hstep_pos (by positivity)
  have hb2:=q7x (N:=G.N1) (jy (G.a3 i3) w.1) (15/(G.N1:ℝ)*jy (G.a3 i3) w.1) 16 ε1 hstep_pos (by positivity)
  have hdiv:2*ε1/(15/(G.N1:ℝ)*jy (G.a3 i3) w.1)<=2*ε1/(15/(32*(G.N1:ℝ))):=
    yd (by positivity) (by positivity) hst
  linarith
. have he:(qa.filter fun i1:Fin G.N1=>i3∈I_sub/\(|G.a1 i1*jy (G.a3 i3) w.1-1|<=ε1\/|G.a1 i1*jy (G.a3 i3) w.1-16|<=ε1))=∅:=bs.mpr fun _ h=>hi3 (q4.mp h).2.1;rw[he,cr,k7];positivity}
calc _ <=∑ _i2:Fin G.N2,∑ _i3:Fin G.N3,(2*(2*ε1/(15/(32*(G.N1:ℝ)))+1)):=qc fun i2 _=>qc fun i3 _=>hinner i2 i3
  _ = _:=by simp[w8]}
have hB2:(B2.card:ℝ)<=(G.N1:ℝ)*(G.N3:ℝ)*(2*(2*ε2/(1/(32*(G.N2:ℝ)))+1)):=by{
have hcnt:(B2.card:ℝ)=∑ i1:Fin G.N1,∑ i3:Fin G.N3,((qa.filter fun i2:Fin G.N2=>i3∈I_sub/\(|G.a2 i2*jy (G.a3 i3) w.1+(cfg.h:ℝ)/(cfg.A_box*cfg.B_box*G.a1 i1)*(w.1.2:ℝ)-1|<=ε2\/
        |G.a2 i2*jy (G.a3 i3) w.1+(cfg.h:ℝ)/(cfg.A_box*cfg.B_box*G.a1 i1)*(w.1.2:ℝ)-2|<=ε2)).card:ℝ):=by
  have hsum:=cd (fun Q:G.Cell=>Q.2.2∈I_sub/\(|G.a2 Q.2.1*jy (G.a3 Q.2.2) w.1+(cfg.h:ℝ)/(cfg.A_box*cfg.B_box*G.a1 Q.1)*(w.1.2:ℝ)-1|<=ε2\/
      |G.a2 Q.2.1*jy (G.a3 Q.2.2) w.1+(cfg.h:ℝ)/(cfg.A_box*cfg.B_box*G.a1 Q.1)*(w.1.2:ℝ)-2|<=ε2)) qa
  change ((qa.filter _).card:ℝ)=_;rw[hsum,f9,yq];simp_rw[yq,cd,f9];refine q6 rfl fun i1 _=>qo
rw[hcnt]
have hinner:∀ (i1:Fin G.N1) (i3:Fin G.N3),((qa.filter fun i2:Fin G.N2=>i3∈I_sub/\(|G.a2 i2*jy (G.a3 i3) w.1+(cfg.h:ℝ)/(cfg.A_box*cfg.B_box*G.a1 i1)*(w.1.2:ℝ)-1|<=ε2\/
      |G.a2 i2*jy (G.a3 i3) w.1+(cfg.h:ℝ)/(cfg.A_box*cfg.B_box*G.a1 i1)*(w.1.2:ℝ)-2|<=ε2)).card:ℝ)<=
    2*(2*ε2/(1/(32*(G.N2:ℝ)))+1):=fun i1 i3=>by
  by_cases hi3:i3∈I_sub
  {
have htau:(1/32:ℝ)<=jy (G.a3 i3) w.1:=(q4.mp hi3).2.1
have hst:(1:ℝ)/(32*(G.N2:ℝ))<=1/(G.N2:ℝ)*jy (G.a3 i3) w.1:=by
  have : (1:ℝ)/(32*(G.N2:ℝ))=1/(G.N2:ℝ)*(1/32):=(by ring);rw[this];exact q5 htau (by positivity)
have hstep_pos:0<1/(G.N2:ℝ)*jy (G.a3 i3) w.1:=(by positivity);let a0:ℝ:=jy (G.a3 i3) w.1+(cfg.h:ℝ)/(cfg.A_box*cfg.B_box*G.a1 i1)*(w.1.2:ℝ)
have hsub:(qa.filter fun i2:Fin G.N2=>i3∈I_sub/\(|G.a2 i2*jy (G.a3 i3) w.1+(cfg.h:ℝ)/(cfg.A_box*cfg.B_box*G.a1 i1)*(w.1.2:ℝ)-1|<=ε2\/
      |G.a2 i2*jy (G.a3 i3) w.1+(cfg.h:ℝ)/(cfg.A_box*cfg.B_box*G.a1 i1)*(w.1.2:ℝ)-2|<=ε2)) ⊆
    (qa.filter fun i2:Fin G.N2=>|a0+(1/(G.N2:ℝ)*jy (G.a3 i3) w.1)*(i2.1:ℝ)-1|<=ε2) ∪
    (qa.filter fun i2:Fin G.N2=>|a0+(1/(G.N2:ℝ)*jy (G.a3 i3) w.1)*(i2.1:ℝ)-2|<=ε2):=by
  intro i2 hi2;have h:=(q4.mp hi2).2.2
  have heq:G.a2 i2*jy (G.a3 i3) w.1+(cfg.h:ℝ)/(cfg.A_box*cfg.B_box*G.a1 i1)*(w.1.2:ℝ)=
      a0+(1/(G.N2:ℝ)*jy (G.a3 i3) w.1)*(i2.1:ℝ):=by unfold Mod8bGrid.a2;dsimp[a0];ring
  rw[heq] at h;rcases h with h | h
  . exact b7 _ (q4.mpr ⟨qe _,h⟩)
  . exact g3 _ (q4.mpr ⟨qe _,h⟩)
have hle1:((qa.filter fun i2:Fin G.N2=>i3∈I_sub/\(|G.a2 i2*jy (G.a3 i3) w.1+(cfg.h:ℝ)/(cfg.A_box*cfg.B_box*G.a1 i1)*(w.1.2:ℝ)-1|<=ε2\/
      |G.a2 i2*jy (G.a3 i3) w.1+(cfg.h:ℝ)/(cfg.A_box*cfg.B_box*G.a1 i1)*(w.1.2:ℝ)-2|<=ε2)).card:ℝ)<=
    ((qa.filter fun i2:Fin G.N2=>|a0+(1/(G.N2:ℝ)*jy (G.a3 i3) w.1)*(i2.1:ℝ)-1|<=ε2).card:ℝ)+
    ((qa.filter fun i2:Fin G.N2=>|a0+(1/(G.N2:ℝ)*jy (G.a3 i3) w.1)*(i2.1:ℝ)-2|<=ε2).card:ℝ):=by
  exact_mod_cast (wk hsub).trans (br _ _)
have hb1:=q7x (N:=G.N2) a0 (1/(G.N2:ℝ)*jy (G.a3 i3) w.1) 1 ε2 hstep_pos (by positivity)
have hb2:=q7x (N:=G.N2) a0 (1/(G.N2:ℝ)*jy (G.a3 i3) w.1) 2 ε2 hstep_pos (by positivity)
have hdiv:2*ε2/(1/(G.N2:ℝ)*jy (G.a3 i3) w.1)<=2*ε2/(1/(32*(G.N2:ℝ))):=
  yd (by positivity) (by positivity) hst
linarith}
  {
have he:(qa.filter fun i2:Fin G.N2=>i3∈I_sub/\(|G.a2 i2*jy (G.a3 i3) w.1+(cfg.h:ℝ)/(cfg.A_box*cfg.B_box*G.a1 i1)*(w.1.2:ℝ)-1|<=ε2\/
      |G.a2 i2*jy (G.a3 i3) w.1+(cfg.h:ℝ)/(cfg.A_box*cfg.B_box*G.a1 i1)*(w.1.2:ℝ)-2|<=ε2))=∅:=
  bs.mpr fun _ h=>hi3 (q4.mp h).2.1
rw[he,cr,k7];positivity}
calc _ <=∑ _i1:Fin G.N1,∑ _i3:Fin G.N3,(2*(2*ε2/(1/(32*(G.N2:ℝ)))+1)):=qc fun i1 _=>qc fun i3 _=>hinner i1 i3
  _ = _:=by simp[w8]}
have hB3:(B3.card:ℝ)<=(G.N1:ℝ)*(G.N2:ℝ)*(BndG:ℝ):=by
  have heq:B3=(qa:Finset (Fin G.N1)) ×ˢ ((qa:Finset (Fin G.N2)) ×ˢ BndI3):=(by ext Q;simp[B3]);rw[heq,fo,fo,wj,wj,wn,wn];push_cast;rw[w8];exact q5 (q5 (by exact_mod_cast hBndI3_card) hN2.le) hN1.le
have hunion:((B1∪B2∪B3).card:ℝ)<=(B1.card:ℝ)+(B2.card:ℝ)+(B3.card:ℝ):=by exact_mod_cast (br (B1∪B2) B3).trans (c8 (br B1 B2) _)
have h1f:(G.N2:ℝ)*(G.N3:ℝ)*(2*(2*ε1/(15/(32*(G.N1:ℝ)))+1))/((G.N1*G.N2*G.N3:ℕ):ℝ)<=4226*(Wbd:ℝ)*(1/(G.N1:ℝ))+140*(Wbd:ℝ)*(1/(G.N3:ℝ)):=by{
have heq:(G.N2:ℝ)*(G.N3:ℝ)*(2*(2*ε1/(15/(32*(G.N1:ℝ)))+1))/((G.N1*G.N2*G.N3:ℕ):ℝ)=4226*(1/(G.N1:ℝ))+(2048/15:ℝ)*(Wbd:ℝ)*(1/(G.N3:ℝ)):=(by dsimp[ε1];push_cast;field_simp [hN1.ne',hN2.ne',hN3.ne'];ring);rw[heq]
have ha:4226*(1/(G.N1:ℝ))<=4226*(Wbd:ℝ)*(1/(G.N1:ℝ)):=by
  have:=q5 hWbd1 (by positivity:(0:ℝ)<=4226*(1/(G.N1:ℝ)));linarith
have hb:(2048/15:ℝ)*(Wbd:ℝ)*(1/(G.N3:ℝ))<=140*(Wbd:ℝ)*(1/(G.N3:ℝ)):=by
  nlinarith [show (0:ℝ)<=(Wbd:ℝ)*(1/(G.N3:ℝ)) by positivity]
linarith}
have h2f:(G.N1:ℝ)*(G.N3:ℝ)*(2*(2*ε2/(1/(32*(G.N2:ℝ)))+1))/((G.N1*G.N2*G.N3:ℕ):ℝ)<=1920*(Wbd:ℝ)*(1/(G.N1:ℝ))+4226*(Wbd:ℝ)*(1/(G.N2:ℝ))+256*(Wbd:ℝ)*(1/(G.N3:ℝ)):=by{
have heq:(G.N1:ℝ)*(G.N3:ℝ)*(2*(2*ε2/(1/(32*(G.N2:ℝ)))+1))/((G.N1*G.N2*G.N3:ℕ):ℝ)=1920*(Wbd:ℝ)*(1/(G.N1:ℝ))+4226*(1/(G.N2:ℝ))+256*(Wbd:ℝ)*(1/(G.N3:ℝ)):=(by dsimp[ε2];push_cast;field_simp [hN1.ne',hN2.ne',hN3.ne'];ring);rw[heq]
have ha:4226*(1/(G.N2:ℝ))<=4226*(Wbd:ℝ)*(1/(G.N2:ℝ)):=by
  have:=q5 hWbd1 (by positivity:(0:ℝ)<=4226*(1/(G.N2:ℝ)));linarith
linarith}
have h3f:(G.N1:ℝ)*(G.N2:ℝ)*(BndG:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ)=(BndG:ℝ)/(G.N3:ℝ):=(by push_cast;field_simp [hN1.ne',hN2.ne',hN3.ne']);have htot:=qm (hunion.trans (zb (zb hB1 hB2) hB3)) hNprod.le;rw[add_div,add_div,h3f] at htot;have h01:(0:ℝ)<=(Wbd:ℝ)*(1/(G.N1:ℝ)):=(by positivity);have h02:(0:ℝ)<=(Wbd:ℝ)*(1/(G.N2:ℝ)):=(by positivity);have h03:(0:ℝ)<=(Wbd:ℝ)*(1/(G.N3:ℝ)):=(by positivity);linarith}
 . exact fun v hv hnot=>qob G cfg lam hhAB hW_N3 w ct I_sub BndI3 rfl htau_drift htau_sub hBndI3_const hw2_le hv hnot
lemma qjj {δ0:ℝ} (u3:0< δ0) (vw:δ0<=1) :∃ C:ℝ,0< C/\∀ (G:Mod8bGrid) (cfg:Mod8bDynCfg) (x_ag:ℝ) (lam:Fin cfg.k->ℝ) {M0 pMax:ℕ},
    let c:=δ0/100;let h1:=x_ag^(-(c/5));let h3:=x_ag^(-(c/10))
    16<=x_ag->(cfg.h:ℝ)<=2*x_ag->
    2<=cfg.A_box->2<=cfg.B_box->x_ag^δ0<=cfg.A_box->x_ag^δ0<=cfg.B_box->
    (cfg.h:ℝ)< cfg.A_box*cfg.B_box->
    15/(G.N1:ℝ)<=h1->1/(G.N2:ℝ)<=h1->1/(G.N3:ℝ)<=h3->
    2*cfg.R*cfg.k<=M0->1<=cfg.L^cfg.A0->1<=cfg.Y->
    (∀ i:Fin cfg.k,∀ p∈cfg.P.pool i,p<=pMax)->
    (q1c cfg:ℝ)/(G.N3:ℝ)<=1/64->
    let Wbd:ℕ:=q1c cfg;let Pcard:ℕ:=∏ i:Fin cfg.k,(cfg.P.pool i).card;let dMax:ℕ:=pMax^(cfg.k*cfg.J_aux);let Lmax:ℕ:=⌊cfg.Y^(1/5:ℝ)⌋₊;let BndG:ℕ:=4*((cfg.J_aux+1)^cfg.k*Lmax*(⌈((Lmax*dMax:ℕ):ℝ)*4096⌉₊+2)+2^cfg.k*((cfg.J_aux+1)^cfg.k*Pcard)^2*Pcard*(⌈((dMax*pMax^cfg.k:ℕ):ℝ)*4096⌉₊+2));let Smax:ℝ:=(pMax:ℝ)^((2*cfg.R+1)*cfg.k*(cfg.J_aux+1));let Wtot:ℝ:=((((2*Wbd+1:ℕ):ℝ)^2*(Pcard:ℝ)^(cfg.J_aux+1))^(2*cfg.R+1))*(cfg.κ_J*(1/cfg.V_tot)^(2*cfg.R))*((1+8*(cfg.L^cfg.A0)^3)^(2*cfg.R))
    |qbg cfg lam/(cfg.D*cfg.Y*(cfg.M:ℝ)*(cfg.N:ℝ)) - (∑ σ:ws (Fin (q0y cfg)),((Equiv.Perm.sign σ:ℤ):ℂ)*q6h cfg G lam M0 σ).re|<=Wtot*(30*((2*cfg.R+1:ℝ)*(11000*(Wbd:ℝ)*(1/(G.N1:ℝ)+1/(G.N2:ℝ)+1/(G.N3:ℝ))+(BndG:ℝ)/(G.N3:ℝ)))+8*C*((G.N1*G.N2*G.N3:ℕ):ℝ)*Smax^3*(Smax^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10)))):=by
 obtain ⟨C,j1,e1⟩:=Mod8bGrid.mod8b_grid_count_approx u3 vw;refine ⟨C,j1,?_⟩
 intro G cfg x_ag lam M0 pMax c h1 h3 hx_ag hh2x hA2 hB2 hxA hxB hhAB hN1 hN2 hN3 hM0 hLA1 hY1 hP_le hW_N3
  Wbd Pcard dMax Lmax BndG Smax Wtot
 have w0:cfg.D*cfg.Y*(cfg.M:ℝ)*(cfg.N:ℝ)=cfg.A_box*cfg.B_box:=by unfold Mod8bDynCfg.A_box Mod8bDynCfg.B_box;ring
 have f6:0< cfg.A_box*cfg.B_box:=b9 cfg.A_box_pos cfg.B_box_pos;have h4:(0:ℝ)<((G.N1*G.N2*G.N3:ℕ):ℝ):=by exact_mod_cast yf (yf G.hN1 G.hN2) G.hN3
 have ja:(1:ℝ)<=(pMax:ℝ):=by{
have hk0:(⟨0,cfg.hk⟩:Fin cfg.k)∈qa:=qe _
have vs:(cfg.P.pool ⟨0,cfg.hk⟩).Nonempty:=by
  by_contra he;rw[yu] at he;have:=cfg.P.V_pos ⟨0,cfg.hk⟩;rw[cfg.hV_eq,he,fc] at this;linarith
obtain ⟨p,o⟩:=vs;exact_mod_cast c9 (cfg.P.prime_mem _ p o).one_le (hP_le _ p o)}
 have hr:(0:ℝ)<=x_ag:=by linarith
 have hu:(0:ℝ)<=x_ag^(-c):=vg hr _;have h9:(0:ℝ)<=x_ag^(-(c/10)):=vg hr _;have hj:(0:ℝ)<=h1:=vg hr _;have hl:(0:ℝ)<=h3:=vg hr _;have h7:(0:ℝ)<=Smax:=gj (qf _) _;let Err:ℝ:=30*((2*cfg.R+1:ℝ)*(11000*(Wbd:ℝ)*(1/(G.N1:ℝ)+1/(G.N2:ℝ)+1/(G.N3:ℝ))+(BndG:ℝ)/(G.N3:ℝ)))+8*C*((G.N1*G.N2*G.N3:ℕ):ℝ)*Smax^3*(Smax^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10)))
 have hb:0<=11000*(Wbd:ℝ)*(1/(G.N1:ℝ)+1/(G.N2:ℝ)+1/(G.N3:ℝ))+(BndG:ℝ)/(G.N3:ℝ):=by
  exact fk (qs (qs (by norm_num) (qf _))
    (fk (fk (one_div_nonneg.mpr (qf _)) (one_div_nonneg.mpr (qf _))) (one_div_nonneg.mpr (qf _)))) (yx (qf _) (qf _))
 have k1:0<=Smax^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10)):=by
  exact fk (qs (gj h7 2) hu)
    (qs (qs (gj hj 2) hl) h9)
 have hy:0<=Err:=by
  exact fk (qs (by norm_num) (qs (by linarith [qf (α:=ℝ) cfg.R]) hb))
    (qs (qs (qs (qs (by norm_num) j1.le) h4.le) (gj h7 3)) k1)
 have e2:∀ W:q1i cfg,q3q cfg W->
    |(((cfg.physGoodV.filter fun v=>
          (∀ t:Fin (2*cfg.R+1),((cfg.cProd (W.2 t):ℕ):ℤ) ∣ (q1o cfg.h v.vec.1.natAbs v.vec.2.natAbs (W.1 t).1).1)/\
          q5p cfg lam W v).card:ℝ)/(cfg.A_box*cfg.B_box)) -
      (∑ Q:G.Cell,if q3u cfg G lam Q W then G.vol*q0d cfg.h*(6/v4^2)*(if q4i cfg W then ∏ p∈q4j cfg W,(1:ℝ)/((p:ℝ)+1) else 0) else 0)|<=Err:=by
  intro W _;let Ps:=q4j cfg W
  have l:∀ p∈Ps,vm p:=fun p o=>by
    obtain ⟨t,_,ht⟩:=w6.mp o;obtain ⟨i,_,hi⟩:=w6.mp ht;exact cfg.P.prime_mem i p ((qh.mp (W.2 t i).2).1 hi)
  have hf:∀ p∈Ps,p.Coprime cfg.h:=fun p o=>by
    obtain ⟨t,_,ht⟩:=w6.mp o;obtain ⟨i,_,hi⟩:=w6.mp ht;exact cfg.hPoolCopH i p ((qh.mp (W.2 t i).2).1 hi)
  let S:ℕ:=∏ p∈Ps,p;have hS1:1<=S:=fh (vp fun p o=>(l p o).pos);have g2:S≠0:=by omega
  have:NeZero S:=⟨g2⟩
  have c3:Squarefree S:=fun d ⟨k,hk⟩=>by{
by_contra hnu;have ab:d≠1:=fun h=>hnu (h ▸ isUnit_one);have h0d:d≠0:=fun h0=>by rw[h0,zn,zn] at hk;omega
let q:=d.minFac;have vt:vm q:=Nat.minFac_prime ab;obtain ⟨m,hm⟩:=Nat.minFac_dvd d;change d=q*m at hm
have bb:q∈Ps:=by
  have hd1:q ∣ ∏ p∈Ps,p:=⟨m*(q*m)*k,by dsimp[S] at hk;rw[hk,hm];ring⟩
  obtain ⟨p,o,vu⟩:=q7t vt Ps id hd1;exact ((l p o).eq_one_or_self_of_dvd q vu).resolve_left vt.ne_one ▸ o
have h04:S=q*∏ p∈Ps.erase q,p:=(dw Ps id bb).symm
have hn:q ∣ ∏ p∈Ps.erase q,p:=⟨m*m*k,by
  have h09:q*(∏ p∈Ps.erase q,p)=q*(q*(m*m*k)):=by rw[<-h04,hk,hm];ring
  exact yc vt.pos h09⟩
obtain ⟨p,o,vu⟩:=q7t vt (Ps.erase q) id hn;exact (gq.mp o).1 (((l p (yy o)).eq_one_or_self_of_dvd q vu).resolve_left vt.ne_one).symm}
  have hSh:S.Coprime cfg.h:=pg fun p o=>hf p o
  have k2:Ps.card<=(2*cfg.R+1)*cfg.k*(cfg.J_aux+1):=by{
refine k6.trans ?_
calc ∑ t:Fin (2*cfg.R+1),((qa:Finset (Fin cfg.k)).biUnion fun i=>(W.2 t i).1).card
    <= ∑ _t:Fin (2*cfg.R+1),∑ _i:Fin cfg.k,(cfg.J_aux+1):=qc fun t _=>k6.trans (qc fun i _=>(qh.mp (W.2 t i).2).2.le)
  _ = (2*cfg.R+1)*cfg.k*(cfg.J_aux+1):=by simp[w8]}
  have uv:(S:ℝ)<=Smax:=by{
have uf:S<=pMax^Ps.card:=by{
calc S=∏ p∈Ps,p:=rfl
  _ <=∏ _p∈Ps,pMax:=co fun p o=>by{
obtain ⟨t,_,ht⟩:=w6.mp o;obtain ⟨i,_,hi⟩:=w6.mp ht;exact hP_le i p ((qh.mp (W.2 t i).2).1 hi)}
  _ = pMax^Ps.card:=by rw[zr]}
exact (by exact_mod_cast uf:(S:ℝ)<=(pMax:ℝ)^Ps.card).trans (gg ja k2)}
  let Wset (p:ℕ):Finset (ℤ × ℤ):=(qa.filter fun t:Fin (2*cfg.R+1)=>∃ i:Fin cfg.k,p∈(W.2 t i).1).image fun t=>(W.1 t).1
  have dq:∀ p∈Ps,(Wset p).Nonempty:=fun p o=>by
    obtain ⟨t,_,ht⟩:=w6.mp o;obtain ⟨i,_,hi⟩:=w6.mp ht;exact ⟨(W.1 t).1,ch _ (q4.mpr ⟨qe _,i,hi⟩)⟩
  have v1:∀ p∈Ps,∀ w∈Wset p,q7u p w:=fun p o w hw=>by{
obtain ⟨t,_,rfl⟩:=vl.mp hw;have hpr:=l p o;have:NeZero p:=⟨hpr.ne_zero⟩;have h05:Int.gcd (W.1 t).1.1 (W.1 t).1.2=1:=(q4.mp (W.1 t).2).2;unfold q7u;by_contra h0;push Not at h0
have h3:p ∣ Int.gcd (W.1 t).1.1 (W.1 t).1.2:=bo
  (yz.mp (f7.mpr ((ze _ p).mp h0.1)))
  (yz.mp (f7.mpr ((ze _ p).mp h0.2)))
rw[h05] at h3;exact hpr.not_dvd_one h3}
  let h6:Finset (MatResidue S cfg.h):=qa.filter fun G0=>∀ p (o:p∈Ps),∀ w∈Wset p,(q1t (vr _ o) G0).u0*(w.1:ZMod p)+(q1t (vr _ o) G0).c0*(w.2:ZMod p)=0
  have z:((h6.card:ℝ)/(q1j S:ℝ))=if q4i cfg W then ∏ p∈Ps,(1:ℝ)/((p:ℝ)+1) else 0:=by{
have heq:=qeq Ps l hf Wset dq v1;change ((h6.card:ℝ)/(q1j S:ℝ))=_ at heq;rw[heq]
have cs:∀ p∈Ps,(∃ ℓ:Fin (p+1),∀ w∈Wset p,q47 p w ℓ)<->(∃ ℓ:Fin (p+1),∀ t:Fin (2*cfg.R+1),(∃ i:Fin cfg.k,p∈(W.2 t i).1)->q47 p (W.1 t).1 ℓ):=fun p _=>⟨fun ⟨ℓ,hℓ⟩=>⟨ℓ,fun t ht=>hℓ _ (ch _ (q4.mpr ⟨qe _,ht⟩))⟩,
   fun ⟨ℓ,hℓ⟩=>⟨ℓ,fun w hw=>by obtain ⟨t,ht,rfl⟩:=vl.mp hw;exact hℓ t (q4.mp ht).2⟩⟩
by_cases h8:q4i cfg W
. rw[v8 h8];exact vx rfl fun p o=>v8 ((cs p o).mpr (h8 p o))
. rw[qu h8];unfold q4i at h8;push Not at h8;obtain ⟨p,o,hnp⟩:=h8;exact ca o (qu (fun h=>by obtain ⟨ℓ,hℓ⟩:=(cs p o).mp h;obtain ⟨t,ht,hnt⟩:=hnp ℓ;exact hnt (hℓ t ht)))}
  have h2:((h6.card:ℝ)/(q1j S:ℝ))<=1:=by{
rw[z];split_ifs
. exact (q78 Ps _ (fun _=>(1:ℝ)) (fun _ _=>by positivity)
    (fun p _=>by rw[gm (by positivity)];linarith [qf (α:=ℝ) p])).trans_eq mb
. exact wm}
  have c1:(q1j S:ℝ)<=(S:ℝ)^3:=by{
rw[qmr c3 (by omega)]
have hpf:S.primeFactors=Ps:=by{
ext p;simp only[gu,ne_eq,g2,not_false_eq_true,and_true]
exact ⟨fun ⟨o,hd⟩=>by obtain ⟨q,hq,vu⟩:=q7t o Ps id hd;exact ((l q hq).eq_one_or_self_of_dvd p vu).resolve_left o.ne_one ▸ hq,
  fun o=>⟨l p o,vr id o⟩⟩}
rw[hpf];have hS3:(S:ℝ)^3=∏ p∈Ps,(p:ℝ)^3:=(by simp[S,p8]);rw[hS3]
have kd:(∏ p∈Ps,(1-((p:ℝ)^2)⁻¹))<=1:=(q78 Ps _ (fun _=>(1:ℝ)) (fun p o=>by
      have b4:(2:ℝ)<=(p:ℝ):=(by exact_mod_cast (l p o).two_le);have h0n:((p:ℝ)^2)⁻¹<=1:=inv_le_one_of_one_le₀ (by nlinarith)
      linarith)
    (fun p _=>by have h0:(0:ℝ)<=((p:ℝ)^2)⁻¹:=fl.mpr (z4 _);linarith)).trans_eq mb
exact (q5 kd (zt fun _ _=>by positivity)).trans_eq (wh _)}
  have j2:(h6.card:ℝ)<=Smax^3:=
    ((gm (wc.mpr (qc6 S))).mp h2).trans (c1.trans (qp (by positivity) uv 3))
  have u1:(cfg.physGoodV.filter fun v=>(∀ t:Fin (2*cfg.R+1),((cfg.cProd (W.2 t):ℕ):ℤ) ∣ (q1o cfg.h v.vec.1.natAbs v.vec.2.natAbs (W.1 t).1).1)/\q5p cfg lam W v)=(cfg.physGoodV.filter fun v=>(∃ G0∈h6,q2p S cfg.h G0 v.vec.1.natAbs v.vec.2.natAbs)/\q5p cfg lam W v):=by{
ext v;simp only[q4];refine and_congr_right fun hvg=>and_congr_left fun _=>?_;set u:=v.vec.1.natAbs;set y:=v.vec.2.natAbs;have c2:0< u:=(by have:=v.vec_pos.1;omega);have v3:u.Coprime y:=(q4.mp hvg).2.1;constructor
. intro h03;have vc:=q6m (h:=cfg.h) c2 v3
  let G0:MatResidue S cfg.h:=⟨(u:ZMod S),(q0f cfg.h u y:ZMod S),(y:ZMod S),(q3v cfg.h u y:ZMod S),by
    have hz:=qt (Nat.cast:ℕ->ZMod S) vc;push_cast at hz;linear_combination hz⟩
  have hg:q2p S cfg.h G0 u y:=⟨rfl,rfl,rfl,rfl⟩;refine ⟨G0,q4.mpr ⟨qe _,fun p o w hw=>?_⟩,hg⟩;rw[<-qas (vr _ o) hg w];obtain ⟨t,ht,rfl⟩:=vl.mp hw;obtain ⟨i,hi⟩:=(q4.mp ht).2;have hpd:p ∣ cfg.cProd (W.2 t):=(vr id hi).trans (vr (fun j=>∏ q∈(W.2 t j).1,q) (qe i));exact (yz.mpr hpd).trans (h03 t)
. rintro ⟨G0,hG0,hg⟩ t;have g1:=(q4.mp hG0).2;unfold Mod8bDynCfg.cProd;rw[d4];refine Fintype.prod_dvd_of_coprime (fun i1 i2 vs=>?_) (fun i=>?_)
  {
dsimp only[Function.onFun];rw[km,Int.natAbs_natCast,Int.natAbs_natCast]
exact pg fun p1 hp1=>n7 fun p2 b4=>by{
have uf:=(qh.mp (W.2 t i1).2).1 hp1;have f5:=(qh.mp (W.2 t i2).2).1 b4
exact (cfg.P.prime_mem i1 p1 uf).coprime_iff_not_dvd.mpr fun hd=>wr.mp (cfg.P.disjoint_pools i1 i2 vs) uf
   ((((cfg.P.prime_mem i2 p2 f5).eq_one_or_self_of_dvd p1 hd).resolve_left (cfg.P.prime_mem i1 p1 uf).ne_one) ▸ f5)}}
  {
rw[d4];refine Finset.prod_dvd_of_coprime (fun p1 hp1 p2 b4 vs=>?_) (fun p o=>?_)
. dsimp only[Function.onFun];rw[km,Int.natAbs_natCast,Int.natAbs_natCast];have cv:=cfg.P.prime_mem i p1 ((qh.mp (W.2 t i).2).1 hp1);have h0b:=cfg.P.prime_mem i p2 ((qh.mp (W.2 t i).2).1 b4);exact cv.coprime_iff_not_dvd.mpr fun hd=>vs ((h0b.eq_one_or_self_of_dvd p1 hd).resolve_left cv.ne_one)
. have ct:p∈Ps:=w6.mpr ⟨t,qe _,w6.mpr ⟨i,qe _,o⟩⟩;rw[qas (vr _ ct) hg];exact g1 p ct _ (ch _ (q4.mpr ⟨qe _,i,o⟩))}}
  have h5:∀ t:Fin (2*cfg.R+1),∃ Bnd:Finset G.Cell,(Bnd.card:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ)<=11000*(Wbd:ℝ)*(1/(G.N1:ℝ)+1/(G.N2:ℝ)+1/(G.N3:ℝ))+(BndG:ℝ)/(G.N3:ℝ)/\∀ v∈cfg.physGoodV,G.cellOf cfg v ∉ Bnd->
        let u:=v.vec.1.natAbs;let y:=v.vec.2.natAbs;let wv:=q1o cfg.h u y (W.1 t).1
        (cfg.A_box<=(wv.1:ℝ)/\(wv.1:ℝ)<=16*cfg.A_box/\cfg.B_box<=(wv.2:ℝ)/\(wv.2:ℝ)<=2*cfg.B_box/\q08 cfg lam (q0q (W.2 t)) (q1d ((q0f cfg.h u y:ℝ)/(u:ℝ)) (W.1 t).1))<->
        (q0m cfg G (G.cellOf cfg v) (W.1 t).1/\q08 cfg lam (q0q (W.2 t)) (q1d (G.a3 (G.cellOf cfg v).2.2) (W.1 t).1)):=
    fun t=>qmm G cfg lam hhAB hP_le hW_N3 (W.1 t) (W.2 t)
  let BndCells:Finset G.Cell:=(qa:Finset (Fin (2*cfg.R+1))).biUnion fun t=>y8 (h5 t)
  have j0:(BndCells.card:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ)<=(2*cfg.R+1:ℝ)*(11000*(Wbd:ℝ)*(1/(G.N1:ℝ)+1/(G.N2:ℝ)+1/(G.N3:ℝ))+(BndG:ℝ)/(G.N3:ℝ)):=by{
have hc:(BndCells.card:ℝ)<=∑ t:Fin (2*cfg.R+1),((y8 (h5 t)).card:ℝ):=by dsimp only[BndCells];exact_mod_cast k6
calc (BndCells.card:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ)
    <= (∑ t:Fin (2*cfg.R+1),((y8 (h5 t)).card:ℝ))/((G.N1*G.N2*G.N3:ℕ):ℝ):=qm hc h4.le
  _ = ∑ t:Fin (2*cfg.R+1),((y8 (h5 t)).card:ℝ)/((G.N1*G.N2*G.N3:ℕ):ℝ):=ls _ _ _
  _ <=∑ _t:Fin (2*cfg.R+1),(11000*(Wbd:ℝ)*(1/(G.N1:ℝ)+1/(G.N2:ℝ)+1/(G.N3:ℝ))+(BndG:ℝ)/(G.N3:ℝ)):=qc fun t _=>(wp (h5 t)).1
  _ = _:=by simp only[qz,wj,wn,w4];push_cast;ring}
  have a4:∀ v∈cfg.physGoodV,G.cellOf cfg v ∉ BndCells->(q5p cfg lam W v<->q3u cfg G lam (G.cellOf cfg v) W):=fun v hv hnb=>forall_congr' fun t=>(wp (h5 t)).2 v hv fun hm=>hnb (w6.mpr ⟨t,qe _,hm⟩)
  have hgr:=e1 G cfg x_ag S h6 (q5p cfg lam W) (fun Q=>q3u cfg G lam Q W) BndCells
    hx_ag hh2x hS1 c3 hSh hA2 hB2 hxA hxB hhAB hN1 hN2 hN3 a4
  rw[u1];rw[z] at hgr;refine hgr.trans (zb ?_ ?_)
  {
have w2:(if q4i cfg W then ∏ p∈Ps,(1:ℝ)/((p:ℝ)+1) else 0)<=1:=z ▸ h2;have d1:0<=(if q4i cfg W then ∏ p∈Ps,(1:ℝ)/((p:ℝ)+1) else 0):=z ▸ yx (qf _) (qf _);rw[w8]
exact q5
  ((ql j0 w2 d1 (qs (by linarith [qf (α:=ℝ) cfg.R]) hb)).trans_eq (wh _))
  (by norm_num)}
  {
have h08:(S:ℝ)^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10))/(q1j S:ℝ)<=Smax^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10)):=by
  exact zb (q7 (qp (qf _) uv 2) hu)
    (div_le_self (qs (qs (gj hj 2) hl) h9) (by exact_mod_cast qc6 S))
have vi:0<=(S:ℝ)^2*x_ag^(-c)+h1^2*h3*x_ag^(-(c/10))/(q1j S:ℝ):=by
  exact fk (qs (gj (qf _) 2) hu)
    (yx (qs (qs (gj hj 2) hl) h9) (qf _))
have js:0<=8*C*((G.N1*G.N2*G.N3:ℕ):ℝ):=
  qs (qs (by norm_num) j1.le) h4.le
exact ql (q5 j2 js) h08 vi (qs js (gj h7 3))}
 have u2:∀ W:q1i cfg,q3q cfg W->‖q2m cfg W‖<=(1+8*(cfg.L^cfg.A0)^3)^(2*cfg.R):=fun W hW=>by{
unfold q2m;rw[norm_prod]
calc ∏ t:Fin (2*cfg.R),‖q2b cfg W t‖
    <= ∏ _t:Fin (2*cfg.R),(1+8*(cfg.L^cfg.A0)^3):=q78 qa _ _ (fun _ _=>v7 _) fun t _=>by{
unfold q2b;let d:=Mod8bDynCfg.swapSharedD (W.2 t.castSucc) (W.2 t.succ);let b:=Mod8bDynCfg.swapDiffProd (W.2 t.castSucc) (W.2 t.succ);let a:=Mod8bDynCfg.swapDiffProd (W.2 t.succ) (W.2 t.castSucc)
by_cases wt:jv cfg.j a≠0/\jv cfg.j b≠0
. have haS:=q0v wt.1;have hbS:=q0v wt.2;have va:cfg.D<=(d:ℝ):=(hW.2.2 t).2.1;have jt:(0:ℝ)<(d:ℝ):=y6 cfg.D_pos va;have w1:cfg.D/(d:ℝ)<=1:=(gm jt).mpr va
  have d2:‖q2k cfg.b cfg.A0 cfg.L cfg.Y (q21 (W.1 t.castSucc).1 (W.1 t.succ).1/(d:ℤ)) (a:ℤ) (b:ℤ)‖<=1+8*(cfg.L^cfg.A0)^3:=by{
have c4:=q33 cfg.b (h:=1) zo cfg.Y_pos (A0:=cfg.A0) (L:=cfg.L)
 (t:=q21 (W.1 t.castSucc).1 (W.1 t.succ).1/(d:ℤ)) (a:=(a:ℤ)) (b':=(b:ℤ))
 (by exact_mod_cast haS.2.1.le) (by exact_mod_cast haS.2.2.le)
 (by exact_mod_cast hbS.2.1.le) (by exact_mod_cast hbS.2.2.le)
rw[q7p cfg.b (h:=1) zo cfg.Y_pos,q5j cfg.b (h:=1) zo cfg.Y_pos] at c4;have h0c:q2k cfg.b cfg.A0 cfg.L cfg.Y (q21 (W.1 t.castSucc).1 (W.1 t.succ).1/(d:ℤ)) (a:ℤ) (b:ℤ)=(if q21 (W.1 t.castSucc).1 (W.1 t.succ).1/(d:ℤ)=(a:ℤ)-(b:ℤ) then (1:ℂ) else 0) - q6s cfg.b cfg.A0 cfg.L cfg.Y (q21 (W.1 t.castSucc).1 (W.1 t.succ).1/(d:ℤ)) (a:ℤ) (b:ℤ):=(by simpa using r4 c4.symm);rw[h0c];refine (nf _ _).trans (zb (by split_ifs <;> simp) ?_)
refine (q7s cfg.b hLA1 cfg.Y_pos _ _ _).trans ?_
split_ifs
. exact (div_le_self (by positivity) hY1).trans_eq (by ring)
. positivity}
  rw[vn,vn,vn,ve,ve,ve,vb,vb,vb,vz (yx cfg.D_pos.le jt.le),vz (q1g _ _),vz (q1g _ _)];have f4:cfg.D/(d:ℝ)*jv cfg.j a*jv cfg.j b<=1:=ff (ff w1 (q1g _ _) (q2s _ _)) (q1g _ _) (q2s _ _);exact (ql f4 d2 (v7 _) wm).trans_eq (zf _)
. push Not at wt
  have up:0<=1+8*(cfg.L^cfg.A0)^3:=by
    exact fk wm (qs (by norm_num) (gj (by linarith) 3))
  by_cases ha0:jv cfg.j a=0
  . dsimp only;rw[show Mod8bDynCfg.swapDiffProd (W.2 t.succ) (W.2 t.castSucc)=a from rfl,ha0,fm,zk,zn,zn,gr];exact up
  . dsimp only;rw[show Mod8bDynCfg.swapDiffProd (W.2 t.castSucc) (W.2 t.succ)=b from rfl,wt ha0,fm,zk,zn,gr];exact up}
  _ = (1+8*(cfg.L^cfg.A0)^3)^(2*cfg.R):=by simp[zr]}
 have jb:q4m cfg<=cfg.κ_J*(1/cfg.V_tot)^(2*cfg.R):=by{
have hV_pos:=cfg.V_tot_pos;unfold q4m;refine q5 (qp (by positivity) ?_ _) cfg.κ_J_pos.le
have h1:(1:ℝ)/(((cfg.J_aux+1:ℕ):ℝ)^cfg.k)<=1:=
  (gm (by positivity)).mpr (gi (by exact_mod_cast (by omega:1<=cfg.J_aux+1)))
exact (q7 h1 (by positivity)).trans_eq (zf _)}
 have a0:(Fintype.card (q1i cfg):ℝ)<=(((2*Wbd+1:ℕ):ℝ)^2*(Pcard:ℝ)^(cfg.J_aux+1))^(2*cfg.R+1):=by{
have hZ:(ju cfg).card<=(2*Wbd+1)^2:=by
  unfold ju;refine (ef _ _).trans ?_;rw[fo,xw];have : (Wbd:ℤ)+1 - -(Wbd:ℤ)=((2*Wbd+1:ℕ):ℤ):=by omega
  rw[this,Int.toNat_natCast,sq]
have hP:Fintype.card cfg.PhysPrimeTuple<=Pcard^(cfg.J_aux+1):=by
  rw[eb];dsimp[Pcard];rw[<-p8];refine co fun i _=>?_;rw[lu,ni];exact Nat.choose_le_pow _ _
rw[l3,x8,x8,wn,lu];push_cast;rw[<-b6];exact qp (by positivity) (ql (by exact_mod_cast hZ) (by exact_mod_cast hP) (by positivity) (by positivity)) _}
 have dt:((qbg cfg lam/(cfg.D*cfg.Y*(cfg.M:ℝ)*(cfg.N:ℝ)):ℝ):ℂ) - (∑ σ:ws (Fin (q0y cfg)),((Equiv.Perm.sign σ:ℤ):ℂ)*q6h cfg G lam M0 σ)=∑ W:q1i cfg,if q3q cfg W then (q4m cfg:ℂ)*q2m cfg W*((((((cfg.physGoodV.filter fun v=>(∀ t:Fin (2*cfg.R+1),((cfg.cProd (W.2 t):ℕ):ℤ) ∣ (q1o cfg.h v.vec.1.natAbs v.vec.2.natAbs (W.1 t).1).1)/\q5p cfg lam W v).card:ℝ)/(cfg.A_box*cfg.B_box)) - (∑ Q:G.Cell,if q3u cfg G lam Q W then G.vol*q0d cfg.h*(6/v4^2)*(if q4i cfg W then ∏ p∈q4j cfg W,(1:ℝ)/((p:ℝ)+1) else 0) else 0):ℝ):ℂ))
    else 0:=by
  rw[w0,xz,qn8 cfg lam hA2 hB2,qk5 cfg G lam hM0,ls,<-ym];refine q6 rfl fun W _=>?_
  by_cases hW:q3q cfg W
  {
rw[v8 hW,v8 hW,v8 hW]
have ug:(∑ Q:G.Cell,if q3u cfg G lam Q W then ((G.vol*q0d cfg.h*(6/v4^2)*(if q4i cfg W then ∏ p∈q4j cfg W,(1:ℝ)/((p:ℝ)+1) else 0):ℝ):ℂ) else 0)=(((∑ Q:G.Cell,if q3u cfg G lam Q W then G.vol*q0d cfg.h*(6/v4^2)*(if q4i cfg W then ∏ p∈q4j cfg W,(1:ℝ)/((p:ℝ)+1) else 0) else 0):ℝ):ℂ):=by
  rw[ml];exact q6 rfl fun Q _=>by split_ifs <;> simp
rw[ug];push_cast;ring}
  . rw[qu hW,qu hW,qu hW,zero_div,sub_zero]
 have bi:|qbg cfg lam/(cfg.D*cfg.Y*(cfg.M:ℝ)*(cfg.N:ℝ)) - (∑ σ:ws (Fin (q0y cfg)),((Equiv.Perm.sign σ:ℤ):ℂ)*q6h cfg G lam M0 σ).re|<=‖((qbg cfg lam/(cfg.D*cfg.Y*(cfg.M:ℝ)*(cfg.N:ℝ)):ℝ):ℂ) - (∑ σ:ws (Fin (q0y cfg)),((Equiv.Perm.sign σ:ℤ):ℂ)*q6h cfg G lam M0 σ)‖:=by
  have heq:qbg cfg lam/(cfg.D*cfg.Y*(cfg.M:ℝ)*(cfg.N:ℝ)) - (∑ σ:ws (Fin (q0y cfg)),((Equiv.Perm.sign σ:ℤ):ℂ)*q6h cfg G lam M0 σ).re=(((qbg cfg lam/(cfg.D*cfg.Y*(cfg.M:ℝ)*(cfg.N:ℝ)):ℝ):ℂ) - (∑ σ:ws (Fin (q0y cfg)),((Equiv.Perm.sign σ:ℤ):ℂ)*q6h cfg G lam M0 σ)).re:=by rw[Complex.sub_re,fv]
  rw[heq];exact ns _
 have k0:0<=cfg.κ_J*(1/cfg.V_tot)^(2*cfg.R):=qs cfg.κ_J_pos.le (gj (one_div_nonneg.mpr cfg.V_tot_pos.le) _)
 have d3:0<=(1+8*(cfg.L^cfg.A0)^3)^(2*cfg.R):=
  gj (fk wm (qs (by norm_num) (gj (by linarith) 3))) _
 have ha:0<=(cfg.κ_J*(1/cfg.V_tot)^(2*cfg.R))*((1+8*(cfg.L^cfg.A0)^3)^(2*cfg.R)):=qs k0 d3
 have ho:0<=q4m cfg:=by
  unfold q4m;exact qs cfg.κ_J_pos.le (gj (qs (one_div_nonneg.mpr (gj (qf _) _)) (one_div_nonneg.mpr cfg.V_tot_pos.le)) _)
 refine bi.trans ?_;rw[dt]
 calc ‖∑ W:q1i cfg,_‖
    <= ∑ W:q1i cfg,if q3q cfg W then (cfg.κ_J*(1/cfg.V_tot)^(2*cfg.R))*((1+8*(cfg.L^cfg.A0)^3)^(2*cfg.R))*Err else 0:=(zh _ _).trans (qc fun W _=>by
        by_cases hW:q3q cfg W
        {
rw[v8 hW,v8 hW,vn,vn,ve,ve,vb,vb,vz ho]
exact ql (ql jb (u2 W hW) (v7 _) k0)
  (e2 W hW) (z9 _) ha}
        . rw[qu hW,qu hW,gr])
  _ <=∑ _W:q1i cfg,(cfg.κ_J*(1/cfg.V_tot)^(2*cfg.R))*((1+8*(cfg.L^cfg.A0)^3)^(2*cfg.R))*Err:=
      qc fun _ _=>by split_ifs;exact zo;exact qs ha hy
  _ = (Fintype.card (q1i cfg):ℝ)*((cfg.κ_J*(1/cfg.V_tot)^(2*cfg.R))*((1+8*(cfg.L^cfg.A0)^3)^(2*cfg.R))*Err):=by simp[qz]
  _ <=Wtot*Err:=by{
dsimp[Wtot];exact (q7 a0 (qs ha hy)).trans_eq (by ring)}
end Mod8b2MinorFinal
end GoldbachMod8b
