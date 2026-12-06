import GoldbachChowlaUpstream.MoebiusShiftedPrimesLargeShift.Part07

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


noncomputable section
namespace GoldbachMod8a
open scoped Real FourierTransform
open Complex MeasureTheory Filter Topology
open GoldbachQuasiRh GoldbachTypeI GoldbachVaughan
def q3o:ContDiffBump (0:ℝ):=
 ⟨4,5,by norm_num,by norm_num⟩
def q5e (x:ℝ):ℝ:=(q3o x+q3o (-x))/2
lemma qpl (x:ℝ):q5e (-x)=q5e x:=by dsimp[q5e];rw[neg_neg,xm]
lemma qoz (x:ℝ):0<=q5e x:=by dsimp[q5e];linarith [q3o.nonneg (x:=x),q3o.nonneg (x:=-x)]
lemma qoy (x:ℝ):q5e x<=1:=by dsimp[q5e];linarith [q3o.le_one (x:=x),q3o.le_one (x:=-x)]
lemma qbo {x:ℝ} (hx:|x|<=4):q5e x=1:=by{
have i:q3o x=1:=
 q3o.one_of_mem_closedBall (by simpa[q3o,eh,Real.dist_eq] using hx)
have l:q3o (-x)=1:=
 q3o.one_of_mem_closedBall (by simpa[q3o,eh,Real.dist_eq,mi] using hx)
dsimp[q5e];rw[i,l];norm_num}
lemma q8j {x:ℝ} (hx:5<=|x|):q5e x=0:=by{
have i:q3o x=0:=
 q3o.zero_of_le_dist (by simpa[q3o,Real.dist_eq] using hx)
have l:q3o (-x)=0:=
 q3o.zero_of_le_dist (by simpa[q3o,Real.dist_eq,mi] using hx)
dsimp[q5e];rw[i,l];norm_num}
lemma qod (n:ℕ∞):ContDiff ℝ n q5e:=((q3o.contDiff (n:=n)).add ((q3o.contDiff (n:=n)).comp contDiff_neg)).div_const 2
lemma q8n:Continuous q5e:=(q3o.continuous.add (q3o.continuous.comp continuous_neg)).div_const 2
lemma qj5 (x:ℝ):eC x=q2h x:=rfl
lemma q8o (f:ℝ->ℂ) (ξ:ℝ) :𝓕 f ξ=∫ v:ℝ,eC (-v*ξ)*f v:=by
 rw[Real.fourier_eq'];refine zq (qn fun v=>?_);dsimp only;rw[kq,RCLike.inner_apply,conj_trivial];unfold eC;congr 2;push_cast;ring
lemma q69 (f:ℝ->ℂ) (x:ℝ) :𝓕⁻ f x=∫ ξ:ℝ,eC (ξ*x)*f ξ:=by
 rw[Real.fourierInv_eq_fourier_neg,q8o];refine zq (qn fun ξ=>?_);exact qt (·*f ξ) (qt eC (by ring))
def q39 (x:ℝ):ℂ:=(q5e x:ℂ)
lemma qo0 (n:ℕ∞):ContDiff ℝ n q39:=Complex.ofRealCLM.contDiff.comp (qod n)
lemma q6x:HasCompactSupport q39:=by
 refine HasCompactSupport.of_support_subset_isCompact (isCompact_Icc (a:=(-5:ℝ)) (b:=5)) ?_;intro x hx;rw[xh] at hx;dsimp[q39] at hx;rw[Complex.ofReal_eq_zero] at hx
 have i:|x| < 5:=by
  by_contra hge;exact hx (q8j (rd.mp hge))
 exact ⟨by linarith [(abs_lt.mp i).1],by linarith [(abs_lt.mp i).2]⟩
lemma qcl {f:ℝ->ℂ} {a b:ℝ}
  (o:∀ x,x ∉ wg a b->f x=0) (k:ℕ) :
  HasCompactSupport (iteratedDeriv k f):=by
 refine HasCompactSupport.of_support_subset_isCompact (isCompact_Icc (a:=a) (b:=b)) ?_;intro x hx;rw[xh] at hx;by_contra hnot;have l:IsOpen (wg a b)ᶜ:=isClosed_Icc.isOpen_compl;have v:f =ᶠ[𝓝 x] 0:=Filter.eventually_of_mem (l.mem_nhds hnot) fun y hy=>o y hy;have i:iteratedDeriv k f x=iteratedDeriv k (0:ℝ->ℂ) x:=Filter.EventuallyEq.iteratedDeriv_eq k v;rw[iteratedDeriv_const_zero] at i;exact hx i
lemma q3k {f:ℝ->ℂ} {n:ℕ} {a b:ℝ}
  (o:ContDiff ℝ n f) (l:∀ x,x ∉ wg a b->f x=0) (k:ℕ) (hk:k<=n) :
  wl (iteratedDeriv k f) volume:=by
 have i:Continuous (iteratedDeriv k f):=
  o.continuous_iteratedDeriv k (by exact_mod_cast hk)
 exact i.integrable_of_hasCompactSupport (qcl l k)
private lemma q6g {f:ℝ->ℂ} {n:ℕ}
  (hf:ContDiff ℝ (⊤:ℕ∞) f)
  (z:∀ k:ℕ,wl (iteratedDeriv k f) volume) (ξ:ℝ) :
  (1+|ξ|^n)*‖𝓕 f ξ‖<=(∫ v,‖f v‖)+((2*v4)^n)⁻¹*∫ v,‖iteratedDeriv n f v‖:=by
 have h0:‖𝓕 f ξ‖<=∫ v,‖f v‖:=uj f ξ
 have o:=congrFun (Real.fourier_iteratedDeriv (N:=(⊤:ℕ∞)) hf
  (fun k _=>z k) (n:=n) (by simp)) ξ
 have hn:‖𝓕 (iteratedDeriv n f) ξ‖<=∫ v,‖iteratedDeriv n f v‖:=uj (iteratedDeriv n f) ξ;rw[o,norm_smul,sc] at hn;have hc:‖(2:ℂ)*v4*I*(ξ:ℂ)‖=2*v4*|ξ|:=by simp[ve,vb,wi xj]
 rw[hc,b6] at hn;have i:0<(2*v4)^n:=n8 (by positivity) n
 have l:|ξ|^n*‖𝓕 f ξ‖<=((2*v4)^n)⁻¹*∫ v,‖iteratedDeriv n f v‖:=by
  rw[<-l8,wd i];linarith
 rw[lk,zf];exact zb h0 l
lemma q7a (n:ℕ) :∃ C:ℝ,0<=C/\∀ ξ:ℝ,‖𝓕 q39 ξ‖<=C*(1+|ξ|)^(-(n:ℝ)):=by{
have l:∀ x,x ∉ wg (-5:ℝ) 5->q39 x=0:=fun x hx=>by{
have h3:5<=|x|:=by{
rw[l7,not_and_or,n9,n9] at hx
rcases hx with h1 | h2
. rw[abs_of_neg (by linarith)];linarith
. rw[wi (by linarith)];linarith}
simp[q39,q8j h3]}
have hf:ContDiff ℝ (⊤:ℕ∞) q39:=qo0 (⊤:ℕ∞)
have o:∀ k:ℕ,wl (iteratedDeriv k q39) volume:=fun k=>q3k
   (hf.of_le (WithTop.coe_le_coe.mpr le_top)) l k zo
let M:ℝ:=(∫ v,‖q39 v‖)+((2*v4)^n)⁻¹*∫ v,‖iteratedDeriv n q39 v‖
have h0:0<=M:=by
 dsimp[M]
 exact fk (p9 fun _=>v7 _)
   (qs (by positivity) (p9 fun _=>v7 _))
refine ⟨(2:ℝ)^n*M,by positivity,fun ξ=>?_⟩
have h1:=q6g (n:=n) hf o ξ
have i:(1+|ξ|)^n<=(2:ℝ)^n*(1+|ξ|^n):=by{
by_cases h4:|ξ|<=1
. calc
   (1+|ξ|)^n<=(1+1)^n:=qp (by positivity) (by linarith) n
   _ = (2:ℝ)^n*1:=by ring
   _ <=(2:ℝ)^n*(1+|ξ|^n):=
    q5 (by linarith [gj (z9 ξ) n]) (by positivity)
. push Not at h4
  calc
   (1+|ξ|)^n<=(|ξ|+|ξ|)^n:=qp (by positivity) (by linarith) n
   _ = (2:ℝ)^n*|ξ|^n:=by rw[<-two_mul,b6]
   _ <=(2:ℝ)^n*(1+|ξ|^n):=
    q5 (by linarith) (by positivity)}
have z:0<(1+|ξ|)^n:=by positivity
rw[z8 (by positivity),qq,<-z7,wd z]
calc
 ‖𝓕 q39 ξ‖*(1+|ξ|)^n
    <= ‖𝓕 q39 ξ‖*((2:ℝ)^n*(1+|ξ|^n)):=q5 i (v7 _)
 _ = (2:ℝ)^n*((1+|ξ|^n)*‖𝓕 q39 ξ‖):=by ring
 _ <=(2:ℝ)^n*M:=q5 h1 (by positivity)}
private lemma q3y {l:Type*} [DecidableEq l]
  (s:Finset l) (f:l->ℝ->ℂ) (o:∀ i∈s,Continuous (f i)) :
  Continuous (fun t:ℝ=>∑ i∈s,f i t):=by
 induction s using z5 with
 | empty=>simpa using continuous_const
 | insert a s ha ih=>
  simp_rw[yv ha];exact (o a (vo a s)).add (ih fun i hi=>o i (qv hi))
private lemma qb8 (a:ℝ) (f:ℝ->ℝ) :(∫ x in Set.Iio (-a),f x)=∫ x in be a,f (-x):=by
 have l:MeasurableEmbedding (fun x:ℝ=>-x):=(Homeomorph.neg ℝ).measurableEmbedding;have i:(fun x:ℝ=>-x) ⁻¹' Set.Iio (-a)=be a:=by ext t;simp[k5]
 conv_lhs=>rw[<-Measure.map_neg_eq_self (volume:Measure ℝ)]
 rw[l.setIntegral_map,i]
private lemma qln (c a:ℝ) (f:ℝ->ℝ) :(∫ x in be a,f (c+x))=∫ u in be (c+a),f u:=by
 rw[<-MeasureTheory.integral_indicator b5,← MeasureTheory.integral_indicator b5,← ek (Set.indicator (be (c+a)) f) c];refine zq (qn fun x=>?_)
 by_cases hx:x∈be a
 . have i:c+x∈be (c+a):=(by simp only[k5] at hx ⊢;linarith);dsimp only;rw[Set.indicator_of_mem hx,Set.indicator_of_mem i]
 . have i:c+x ∉ be (c+a):=(by simp only[k5] at hx ⊢;linarith);dsimp only;rw[Set.indicator_of_notMem hx,Set.indicator_of_notMem i]
lemma q2g {n:ℕ} (o:2<=n) :wl (fun ξ:ℝ=>(1+|ξ|)^(-(n:ℝ))) volume:=by{
have l:wl (fun ξ:ℝ=>(1+‖ξ‖)^(-(n:ℝ))) volume:=by
 have i:(1:ℝ)<(n:ℝ):=by exact_mod_cast (by omega:1< n)
 simpa[z8 (by positivity:(0:ℝ)<=1+‖(_ : ℝ)‖)] using
  (integrable_one_add_norm (E:=ℝ) (r:=(n:ℝ)) (by simpa using i))
simpa only [vb] using l}
lemma q8v :(∫ ξ:ℝ,(1+|ξ|)^(-(2:ℝ)))<=2:=by{
have o:wl (fun ξ:ℝ=>(1+|ξ|)^(-(2:ℝ))) volume:=by simpa using q2g (n:=2) zo
have heq:(∫ ξ:ℝ,(1+|ξ|)^(-(2:ℝ)))=2*∫ ξ in be (0:ℝ),(1+ξ)^(-(2:ℝ)):=by{
have l:(∫ ξ:ℝ,(1+|ξ|)^(-(2:ℝ)))=(∫ ξ in Set.Iic (0:ℝ),(1+|ξ|)^(-(2:ℝ)))+(∫ ξ in be (0:ℝ),(1+|ξ|)^(-(2:ℝ))):=by
 have hu:Set.Iic (0:ℝ)∪be (0:ℝ)=Set.univ:=Set.Iic_union_Ioi;rw[<-setIntegral_univ,<-hu,setIntegral_union (Set.Iic_disjoint_Ioi zo) b5 o.integrableOn o.integrableOn]
have v:(∫ ξ in Set.Iic (0:ℝ),(1+|ξ|)^(-(2:ℝ)))=∫ ξ in be (0:ℝ),(1+ξ)^(-(2:ℝ)):=by
 have h1:(∫ ξ in Set.Iic (0:ℝ),(1+|ξ|)^(-(2:ℝ)))=∫ ξ in Set.Iio (0:ℝ),(1+|ξ|)^(-(2:ℝ)):=setIntegral_congr_set Iio_ae_eq_Iic.symm;rw[h1,show (0:ℝ)=-(0:ℝ) by ring,qb8]
 refine gp b5 fun x hx=>?_;rw[mi,wi hx]
have z:(∫ ξ in be (0:ℝ),(1+|ξ|)^(-(2:ℝ)))=∫ ξ in be (0:ℝ),(1+ξ)^(-(2:ℝ)):=
 gp b5 fun x hx=>by rw[wi hx]
rw[l,v,z];ring}
have h0:(∫ ξ in be (0:ℝ),(1+ξ)^(-(2:ℝ)))=1:=by
 have i:(∫ ξ in be (0:ℝ),(1+ξ)^(-(2:ℝ)))=∫ u in be (1:ℝ),u^(-(2:ℝ)):=by simpa using qln (1:ℝ) (0:ℝ) (fun u:ℝ=>u^(-(2:ℝ)))
 rw[i,integral_Ioi_rpow_of_lt (by norm_num : -(2:ℝ) < -1) zero_lt_one]
 norm_num
rw[heq,h0];norm_num}
lemma qc5 (x:ℝ) :(q5e x:ℂ)=∫ ξ:ℝ,𝓕 q39 ξ*eC (ξ*x):=by{
have i:wl q39 volume:=(g7.comp q8n).integrable_of_hasCompactSupport
  q6x
obtain ⟨C2,v,h0⟩:=q7a 2
have l:wl (𝓕 q39) volume:=by{
have z:Continuous (𝓕 q39):=VectorFourier.fourierIntegral_continuous
 fi continuous_inner i
refine ((q2g (n:=2) zo).const_mul C2).mono'
 z.aestronglyMeasurable (qn fun ξ=>?_)
simpa[vb,vz (qs v (vg (by positivity) _))]
 using h0 ξ}
have o:Continuous q39:=g7.comp q8n;have h1:=congrFun (o.fourierInv_fourier_eq i l) x;have h2:(q5e x:ℂ)=q39 x:=rfl;rw[h2,<-h1,q69];refine zq (qn fun ξ=>by ring)}
def q5f (h:ℕ) (A0 L Y:ℝ) (t a b:ℤ):ℂ:=(q5e ((t:ℝ)/((h:ℝ)*Y)):ℂ)*∫ θ in q8w h A0 L Y,eC (θ*((t:ℝ)+(h:ℝ)*((b:ℝ)-(a:ℝ))))
def q4z (h:ℕ) (A0 L Y:ℝ) (t a b:ℤ):ℂ:=(q5e ((t:ℝ)/((h:ℝ)*Y)):ℂ)*∫ θ in qb5 h A0 L Y,eC (θ*((t:ℝ)+(h:ℝ)*((b:ℝ)-(a:ℝ))))
lemma q89 {h:ℕ} (hh:1<=h) {A0 L Y:ℝ} (hY:0< Y)
   {t a b:ℤ} (h9:Y<=(a:ℝ)) (h8:(a:ℝ)<=4*Y)
   (hb:Y<=(b:ℝ)) (ha:(b:ℝ)<=4*Y) :
   (if t=(h:ℤ)*(a-b) then (1:ℂ) else 0)=q5f h A0 L Y t a b+q4z h A0 L Y t a b:=by
 dsimp[q5f,q4z];rw[<-sb];have h1:q8w h A0 L Y⊆go (0:ℝ) 1:=fun _ h=>h.1;have h0:q8w h A0 L Y∪qb5 h A0 L Y=go (0:ℝ) 1:=jl h1;have h3:Disjoint (q8w h A0 L Y) (qb5 h A0 L Y):=disjoint_sdiff_self_right;have o:MeasurableSet (qb5 h A0 L Y):=measurableSet_Ico.diff (qa3 h A0 L Y)
 have h2:Continuous (fun θ:ℝ=>eC (θ*((t:ℝ)+(h:ℝ)*((b:ℝ)-(a:ℝ))))):=by
   dsimp[eC];exact bu.comp (continuous_const.mul (g7.comp (continuous_id.mul continuous_const)))
 have i:IntegrableOn (fun θ:ℝ=>eC (θ*((t:ℝ)+(h:ℝ)*((b:ℝ)-(a:ℝ)))))
    (go (0:ℝ) 1):=
   (h2.continuousOn.integrableOn_compact isCompact_Icc).mono_set Set.Ico_subset_Icc_self
 rw[<-MeasureTheory.setIntegral_union h3 o (i.mono_set h1) (i.mono_set u6),h0]
 have z:(fun θ:ℝ=>eC (θ*((t:ℝ)+(h:ℝ)*((b:ℝ)-(a:ℝ)))))=fun θ:ℝ=>eC (θ*((t+(h:ℤ)*(b-a):ℤ):ℝ)):=by
   funext θ;push_cast;rfl
 rw[z,q7m]
 have l:t+(h:ℤ)*(b-a)=0<->t=(h:ℤ)*(a-b):=by
   have h7:(h:ℤ)*(b-a)=-((h:ℤ)*(a-b)):=(by ring);constructor <;> intro hE <;> linarith
 by_cases v:t=(h:ℤ)*(a-b)
 {
rw[v8 v,v8 (l.mpr v),wh]
have h4:(0:ℝ)<(h:ℝ):=by exact_mod_cast hh
have h5:|(t:ℝ)/((h:ℝ)*Y)|<=4:=by
 have h6:(t:ℝ)=(h:ℝ)*((a:ℝ)-(b:ℝ)):=by exact_mod_cast v
 rw[h6,show (h:ℝ)*((a:ℝ)-(b:ℝ))/((h:ℝ)*Y)=((a:ℝ)-(b:ℝ))/Y by
  field_simp [h4.ne',hY.ne']]
 rw[fu,wi hY,vy hY,d5];constructor <;> linarith
rw[qbo h5,gl]}
 . rw[qu v,qu (mt l.mp v),zk]
def q71 (x h k:ℕ) (J:Finset ℕ) (M N:ℕ) (α β:ℕ->ℂ) (j:ℤ) (A0:ℝ):ℂ:=((((q27 x h k J)^(-2:ℝ):ℝ)):ℂ)*∑ a∈jx x h k J,∑ b∈jx x h k J,∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q5f h A0 (q3 ((M*N:ℕ):ℝ)) ((2:ℝ)^j)
 ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)
def q5c (x h k:ℕ) (J:Finset ℕ) (M N:ℕ) (α β:ℕ->ℂ) (j:ℤ) (A0:ℝ):ℂ:=(q68 x h k J M N α β j:ℂ)-q71 x h k J M N α β j A0
lemma qe7 (x h k:ℕ) (J:Finset ℕ) (M N:ℕ) (α β:ℕ->ℂ)
  (j:ℤ) (A0:ℝ) :
  (q68 x h k J M N α β j:ℂ)=q71 x h k J M N α β j A0+q5c x h k J M N α β j A0:=by
 dsimp[q5c];ring
private lemma qdl {A0 L Y:ℝ}
  (j0:1<=L^A0) (hY:8*(L^A0)^3< Y) (K:ℤ) :
  (∫ φ in q4r A0 L Y,eC (φ*(K:ℝ)))=(Y:ℂ)⁻¹*∑ q∈q9 1 ⌊L^A0⌋₊,∑ j∈(qi q).filter (fun j=>j.Coprime q),∫ ω in wg (-2*L^A0) (2*L^A0),eC (((j:ℝ)/(q:ℝ)+ω/Y)*(K:ℝ)):=by
 have o:0< L^A0:=by linarith
 have hY_pos:0< Y:=by nlinarith [n8 o 3]
 let Q:ℕ:=⌊L^A0⌋₊;let δ:ℝ:=2*L^A0/Y;have c1:0< δ:=by dsimp[δ];positivity
 have w2:4*δ<(L^A0)⁻¹^2:=by{
dsimp[δ]
rw[inv_pow,<-de,show 4*(2*L^A0/Y)=8*L^A0/Y by ring,
  div_lt_div_iff₀ hY_pos (n8 o 2),zf]
calc
  8*L^A0*(L^A0)^2=8*(L^A0)^3:=by ring
  _ < Y:=hY}
 have u3:δ<1/4:=by{
have h1:(L^A0)⁻¹^2<=1:=by
  have : (L^A0)⁻¹<=1:=inv_le_one_of_one_le₀ j0;nlinarith [fl.mpr o.le]
linarith}
 let arc (q j:ℕ):Set ℝ:=go (0:ℝ) 1∩wg ((j:ℝ)/(q:ℝ) - δ) ((j:ℝ)/(q:ℝ)+δ);let i:Finset (ℕ × ℕ):=(q9 1 Q).biUnion fun q=>((qi q).filter (fun j=>j.Coprime q)).image fun j=>(q,j);let l:Finset (ℕ × ℕ):=insert (1,1) i;have h9:(1,1) ∉ i:=by simp[i]
 have u1:q4r A0 L Y=⋃ p∈l,arc p.1 p.2:=by{
ext φ;simp only[q4r,nq,uy,arc,pz,l7,d5,l,i,wz,w6,qk,vl,q4,vv];constructor
. rintro ⟨hIco,q,hq1,hqL,j,hjq,hcop,hlo,hhi⟩;have hn:q<=Q:=Nat.le_floor hqL
  by_cases h7:j=q
  . have k0:q=1:=(by rw[h7] at hcop;simpa[Nat.coprime_self] using hcop);have vs:j=1:=h7.trans k0;rw[k0,vs] at hlo hhi;exact ⟨(1,1),Or.inl rfl,hIco,by linarith,by linarith⟩
  . have ht:j< q:=ki hjq h7;exact ⟨(q,j),Or.inr ⟨q,⟨hq1,hn⟩,j,⟨ht,hcop⟩,rfl⟩,hIco,by linarith,by linarith⟩
. rintro ⟨⟨q,j⟩,hp,hIco,hlo,hhi⟩
  rcases hp with h11 | ⟨q',⟨hq1,hn⟩,j',⟨ht,hcop⟩,hpeq⟩
  {
rcases Prod.mk.inj h11 with ⟨rfl,rfl⟩
exact ⟨hIco,1,zo,by simpa using j0,1,zo,ei 1,
  by linarith,by linarith⟩}
  {
have he:q'=q:=(Prod.mk.inj hpeq).1;have h7:j'=j:=(Prod.mk.inj hpeq).2;subst he;subst h7
have hqL:(q':ℝ)<=L^A0:=
  (show (q':ℝ)<=(Q:ℝ) by exact_mod_cast hn).trans (zu o.le)
exact ⟨hIco,q',hq1,hqL,j',ht.le,hcop,by linarith,by linarith⟩}}
 have uv:pv (l:Set (ℕ × ℕ)) (fun p=>arc p.1 p.2):=by{
intro p1 vw p2 w0 vt;dsimp[Function.onFun];rw[mh];intro φ h1 h2
have jt:∀ p∈l,1<=p.1/\(p.1:ℝ)<=L^A0/\qy p.2 p.1/\(p=(1,1)\/p.2< p.1):=by{
intro p hp
rcases wz.mp hp with rfl | hp'
. exact ⟨zo,j0,ei 1,Or.inl rfl⟩
. obtain ⟨q,hq,hmem⟩:=w6.mp hp';obtain ⟨j,hj,rfl⟩:=vl.mp hmem;have hn:=qk.mp hq;have b0:=q4.mp hj
  exact ⟨hn.1,(show (q:ℝ)<=(Q:ℝ) by exact_mod_cast hn.2).trans (zu o.le),
    b0.2,Or.inr (vv.mp b0.1)⟩}
obtain ⟨hq1,bb,va,_⟩:=jt p1 vw;obtain ⟨hq2,bi,vc,_⟩:=jt p2 w0
have k1:(p1.2:ℝ)/(p1.1:ℝ)≠(p2.2:ℝ)/(p2.1:ℝ):=by{
intro heq
have hv:p1.2*p2.1=p2.2*p1.1:=by
  have z:(0:ℝ)<(p1.1:ℝ):=(by exact_mod_cast hq1);have v:(0:ℝ)<(p2.1:ℝ):=(by exact_mod_cast hq2);have : (p1.2:ℝ)*(p2.1:ℝ)=(p2.2:ℝ)*(p1.1:ℝ):=(by field_simp [z.ne',v.ne'] at heq;linarith);exact_mod_cast this
have h1:p1.1 ∣ p2.1:=va.symm.dvd_of_dvd_mul_left ⟨p2.2,by rw[wy p1.1,<-hv]⟩
have h2:p2.1 ∣ p1.1:=vc.symm.dvd_of_dvd_mul_left ⟨p1.2,by rw[wy p2.1,hv]⟩
have he:p1.1=p2.1:=Nat.dvd_antisymm h1 h2
have h7:p1.2=p2.2:=by
  rw[he] at hv;exact oo (by omega:0< p2.1) hv
exact vt (yk he h7)}
have js:((p1.2:ℤ)*(p2.1:ℤ)-(p2.2:ℤ)*(p1.1:ℤ))≠0:=by
  intro hz;apply k1;have z:(0:ℝ)<(p1.1:ℝ):=(by exact_mod_cast hq1);have v:(0:ℝ)<(p2.1:ℝ):=(by exact_mod_cast hq2);have hR:(p1.2:ℝ)*(p2.1:ℝ)-(p2.2:ℝ)*(p1.1:ℝ)=0:=(by exact_mod_cast hz);field_simp [z.ne',v.ne'];linarith
have e1:(L^A0)⁻¹^2<=|(p1.2:ℝ)/(p1.1:ℝ)-(p2.2:ℝ)/(p2.1:ℝ)|:=by{
have z:(0:ℝ)<(p1.1:ℝ):=(by exact_mod_cast hq1);have v:(0:ℝ)<(p2.1:ℝ):=(by exact_mod_cast hq2);have vi:(p1.2:ℝ)/(p1.1:ℝ)-(p2.2:ℝ)/(p2.1:ℝ)=(((p1.2:ℤ)*(p2.1:ℤ)-(p2.2:ℤ)*(p1.1:ℤ):ℤ):ℝ)/((p1.1:ℝ)*(p2.1:ℝ)):=(by push_cast;field_simp [z.ne',v.ne']);rw[vi,fu,wi (b9 z v)]
have ab:(1:ℝ)<=|(((p1.2:ℤ)*(p2.1:ℤ)-(p2.2:ℤ)*(p1.1:ℤ):ℤ):ℝ)|:=by
  have : (1:ℤ)<=|(p1.2:ℤ)*(p2.1:ℤ)-(p2.2:ℤ)*(p1.1:ℤ)|:=om js;exact_mod_cast this
have w1:(p1.1:ℝ)*(p2.1:ℝ)<=(L^A0)^2:=(by rw[sq];exact ql bb bi v.le o.le);rw[inv_pow,<-de];exact div_le_div₀ (z9 _) ab (b9 z v) w1}
have ct:|φ - (p1.2:ℝ)/(p1.1:ℝ)|<=δ:=d5.mpr ⟨by linarith [h1.2.1],by linarith [h1.2.2]⟩
have cv:|φ - (p2.2:ℝ)/(p2.1:ℝ)|<=δ:=d5.mpr ⟨by linarith [h2.2.1],by linarith [h2.2.2]⟩
have e2:|(p1.2:ℝ)/(p1.1:ℝ)-(p2.2:ℝ)/(p2.1:ℝ)|<=2*δ:=by{
have hf:(p1.2:ℝ)/(p1.1:ℝ)-(p2.2:ℝ)/(p2.1:ℝ)=
    (φ - (p2.2:ℝ)/(p2.1:ℝ))-(φ - (p1.2:ℝ)/(p1.1:ℝ)):=by ring
rw[hf]
calc
  |(φ - (p2.2:ℝ)/(p2.1:ℝ))-(φ - (p1.2:ℝ)/(p1.1:ℝ))|
     <= |φ - (p2.2:ℝ)/(p2.1:ℝ)|+|φ - (p1.2:ℝ)/(p1.1:ℝ)|:=abs_sub _ _
  _ <=δ+δ:=zb cv ct
  _ = 2*δ:=by ring}
linarith}
 have ho:Continuous (fun φ:ℝ=>eC (φ*(K:ℝ))):=by
  unfold eC;exact bu.comp (continuous_const.mul (g7.comp (continuous_id.mul continuous_const)))
 have wt:∀ p∈l,IntegrableOn (fun φ:ℝ=>eC (φ*(K:ℝ))) (arc p.1 p.2):=fun p _=>(ho.continuousOn.integrableOn_compact isCompact_Icc).mono_set
    (fun φ hφ=>⟨hφ.1.1,hφ.1.2.le⟩)
 have v1:∀ p∈l,MeasurableSet (arc p.1 p.2):=fun _ _=>measurableSet_Ico.inter measurableSet_Icc;rw[u1,MeasureTheory.integral_biUnion_finset l v1 uv wt,yv h9]
 have hl:∀ c:ℝ,(∫ φ in wg (c - δ) (c+δ),eC (φ*(K:ℝ)))=(Y:ℂ)⁻¹*∫ ω in wg (-2*L^A0) (2*L^A0),eC ((c+ω/Y)*(K:ℝ)):=by{
intro c
have dt:(fun ω:ℝ=>c+ω/Y) '' wg (-2*L^A0) (2*L^A0)=wg (c - δ) (c+δ):=by{
ext φ;simp only[Set.mem_image,l7];constructor
. rintro ⟨ω,⟨hlo,hhi⟩,rfl⟩
  have h1 : -δ<=ω/Y:=by{
dsimp[δ];rw[show -(2*L^A0/Y)=(-2*L^A0)/Y by ring]
exact qm hlo hY_pos.le}
  have h2:ω/Y<=δ:=qm hhi hY_pos.le;exact ⟨by linarith,by linarith⟩
. rintro ⟨hlo,hhi⟩
  refine ⟨(φ - c)*Y,⟨?_,?_⟩,by field_simp [hY_pos.ne'];ring⟩
  {
have : (-2*L^A0)/Y<=φ - c:=by
 dsimp[δ] at hlo;rw[show (-2*L^A0)/Y=-(2*L^A0/Y) by ring];linarith
have:=(vy hY_pos).mp this;linarith}
  . have : φ - c<=2*L^A0/Y:=(by dsimp[δ] at hhi;linarith);have:=(wd hY_pos).mp this;linarith}
rw[<-MeasureTheory.integral_indicator measurableSet_Icc,← MeasureTheory.integral_indicator measurableSet_Icc];have hf:=Measure.integral_comp_mul_left (fun u:ℝ=>(wg (c - δ) (c+δ)).indicator (fun φ:ℝ=>eC (φ*(K:ℝ))) (c+u)) (Y⁻¹);rw[ek] at hf;rw[inv_inv,wi hY_pos] at hf
have ji:(∫ x:ℝ,(wg (c - δ) (c+δ)).indicator (fun φ:ℝ=>eC (φ*(K:ℝ))) (c+Y⁻¹*x))=∫ x:ℝ,(wg (-2*L^A0) (2*L^A0)).indicator
      (fun ω:ℝ=>eC ((c+ω/Y)*(K:ℝ))) x:=by
  refine zq (qn fun ω=>?_);have up:(-2*L^A0)/Y=-(2*L^A0/Y):=(by ring)
  have ug:c+Y⁻¹*ω∈wg (c - δ) (c+δ)<->ω∈wg (-2*L^A0) (2*L^A0):=by{
simp only[l7,δ];constructor
. rintro ⟨h1,h2⟩;have ha:(-2*L^A0)/Y<=ω/Y:=(by rw[l8 ω Y];linarith only [h1,up]);have hb:ω/Y<=(2*L^A0)/Y:=(by rw[l8 ω Y];linarith only [h2]);exact ⟨(div_le_div_iff_of_pos_right hY_pos).mp ha,(div_le_div_iff_of_pos_right hY_pos).mp hb⟩
. rintro ⟨h1,h2⟩;have ha:(-2*L^A0)/Y<=Y⁻¹*ω:=(by rw[<-l8];exact qm h1 hY_pos.le);have hb:Y⁻¹*ω<=(2*L^A0)/Y:=(by rw[<-l8];exact qm h2 hY_pos.le);exact ⟨by linarith only [ha,up],by linarith only [hb]⟩}
  dsimp only
  by_cases hmem:ω∈wg (-2*L^A0) (2*L^A0)
  . rw[Set.indicator_of_mem (ug.mpr hmem),Set.indicator_of_mem hmem,l8]
  . rw[Set.indicator_of_notMem (mt ug.mp hmem),Set.indicator_of_notMem hmem]
have wv:(Y:ℂ)≠0:=by exact_mod_cast hY_pos.ne'
rw[Complex.real_smul] at hf
calc
  (∫ x:ℝ,(wg (c - δ) (c+δ)).indicator (fun φ:ℝ=>eC (φ*(K:ℝ))) x)
      = (Y:ℂ)⁻¹*((Y:ℂ)*∫ x:ℝ,(wg (c - δ) (c+δ)).indicator (fun φ:ℝ=>eC (φ*(K:ℝ))) x):=by rw[inv_mul_cancel_left₀ wv]
  _ = (Y:ℂ)⁻¹*∫ x:ℝ,(wg (c - δ) (c+δ)).indicator (fun φ:ℝ=>eC (φ*(K:ℝ))) (c+Y⁻¹*x):=by rw[<-hf]
  _ = (Y:ℂ)⁻¹*∫ x:ℝ,(wg (-2*L^A0) (2*L^A0)).indicator
       (fun ω:ℝ=>eC ((c+ω/Y)*(K:ℝ))) x:=by rw[ji]}
 have hi:(1,0)∈i:=by
  simp only[i,w6,qk,vl,q4,vv];exact ⟨1,⟨zo,ar.mpr j0⟩,0,⟨zero_lt_one,(Nat.coprime_zero_left 1).mpr rfl⟩,rfl⟩
 have hm :(∫ φ in arc 1 1,eC (φ*(K:ℝ)))+∑ p∈i,∫ φ in arc p.1 p.2,eC (φ*(K:ℝ))=((∫ φ in arc 1 1,eC (φ*(K:ℝ)))+∫ φ in arc 1 0,eC (φ*(K:ℝ)))+∑ p∈i.erase (1,0),∫ φ in arc p.1 p.2,eC (φ*(K:ℝ)):=by rw[<-mm i _ hi];ring
 have kd :(∫ φ in arc 1 1,eC (φ*(K:ℝ)))+(∫ φ in arc 1 0,eC (φ*(K:ℝ)))=(Y:ℂ)⁻¹*∫ ω in wg (-2*L^A0) (2*L^A0),eC (((0:ℝ)/(1:ℝ)+ω/Y)*(K:ℝ)):=by{
have a4:arc 1 1=go (1 - δ) 1:=by{
ext φ;simp only[arc,pz,xk,l7,b8,div_one];constructor
. rintro ⟨⟨h1,h2⟩,⟨h3,_⟩⟩;exact ⟨h3,h2⟩
. rintro ⟨h1,h2⟩;exact ⟨⟨by linarith,h2⟩,⟨h1,by linarith⟩⟩}
have a0:arc 1 0=wg 0 δ:=by{
ext φ;simp only[arc,pz,xk,l7,k7,b8,zero_div];constructor
. rintro ⟨⟨h1,_⟩,⟨_,h4⟩⟩;exact ⟨h1,by linarith⟩
. rintro ⟨h1,h2⟩;exact ⟨⟨h1,by linarith⟩,⟨by linarith,by linarith⟩⟩}
have hy:(∫ φ in go (1 - δ) 1,eC (φ*(K:ℝ)))=∫ φ in go (-δ) 0,eC (φ*(K:ℝ)):=by{
have b4:∀ φ:ℝ,eC ((φ+1)*(K:ℝ))=eC (φ*(K:ℝ)):=fun φ=>by
  rw[lk,zf,qj1,qpy K,wh]
rw[<-MeasureTheory.integral_indicator measurableSet_Ico,← MeasureTheory.integral_indicator measurableSet_Ico,← me (Set.indicator (go (1 - δ) 1) (fun φ=>eC (φ*(K:ℝ)))) 1];refine zq (qn fun φ=>?_)
by_cases hφ:φ∈go (-δ) 0
. have k2:φ+1∈go (1 - δ) 1:=(by simp only[xk] at hφ ⊢;constructor <;> linarith);dsimp only;rw[Set.indicator_of_mem k2,Set.indicator_of_mem hφ,b4]
. have k2:φ+1 ∉ go (1 - δ) 1:=by simp only[xk] at hφ ⊢;intro ⟨ha,hb⟩;exact hφ ⟨by linarith,by linarith⟩
  dsimp only;rw[Set.indicator_of_notMem k2,Set.indicator_of_notMem hφ]}
rw[a4,a0,hy]
have v3:(∫ φ in go (-δ) 0,eC (φ*(K:ℝ)))+(∫ φ in wg 0 δ,eC (φ*(K:ℝ)))=∫ φ in wg (-δ) δ,eC (φ*(K:ℝ)):=by{
have hu:go (-δ) 0∪wg 0 δ=wg (-δ) δ:=by{
ext φ;simp only[th,xk,l7];constructor
. rintro (⟨h1,h2⟩ | ⟨h1,h2⟩) <;> exact ⟨by linarith,by linarith⟩
. rintro ⟨h1,h2⟩;by_cases h0:φ<0
  . exact Or.inl ⟨h1,h0⟩
  . exact Or.inr ⟨rd.mp h0,h2⟩}
have hd:Disjoint (go (-δ) 0) (wg 0 δ):=(by rw[mh];intro φ h1 h2;linarith [h1.2,h2.1]);rw[<-hu,setIntegral_union hd measurableSet_Icc ((ho.continuousOn.integrableOn_compact isCompact_Icc).mono_set Set.Ico_subset_Icc_self) (ho.continuousOn.integrableOn_compact isCompact_Icc)]}
rw[v3];simpa using hl 0}
 have hr:∀ p∈i.erase (1,0),(∫ φ in arc p.1 p.2,eC (φ*(K:ℝ)))=(Y:ℂ)⁻¹*∫ ω in wg (-2*L^A0) (2*L^A0),eC (((p.2:ℝ)/(p.1:ℝ)+ω/Y)*(K:ℝ)):=by{
intro p hp;have vu:p≠(1,0):=(gq.mp hp).1;have u2:p∈i:=(gq.mp hp).2;obtain ⟨q,hq,hmem⟩:=w6.mp u2;obtain ⟨j,hj,rfl⟩:=vl.mp hmem;have hq1:1<=q:=(qk.mp hq).1;have hn:q<=Q:=(qk.mp hq).2;have ht:j< q:=vv.mp (q4.mp hj).1;have hcop:j.Coprime q:=(q4.mp hj).2
have hq2:2<=q:=by
  by_contra hlt;have he:q=1:=(by omega);subst he;have h7:j=0:=(by omega);subst h7;exact vu rfl
have d1:1<=j:=by
  by_contra hj0;have h7:j=0:=(by omega);subst h7;have : q=1:=(by simpa using hcop);omega
have hqL:(q:ℝ)<=L^A0:=
  (show (q:ℝ)<=(Q:ℝ) by exact_mod_cast hn).trans (zu o.le)
have hg:(0:ℝ)<(q:ℝ):=by exact_mod_cast hq1
have uf:δ<(q:ℝ)⁻¹:=by
  have h1:(L^A0)⁻¹^2<=(L^A0)⁻¹:=(by rw[sq];exact cg (fl.mpr o.le) (inv_le_one_of_one_le₀ j0));have h2:(L^A0)⁻¹<=(q:ℝ)⁻¹:=inv_anti₀ hg hqL;linarith
have jb:arc q j=wg ((j:ℝ)/(q:ℝ) - δ) ((j:ℝ)/(q:ℝ)+δ):=by{
ext φ;simp only[arc,pz,xk,l7,and_iff_right_iff_imp];rintro ⟨hlo,hhi⟩
have dq:(q:ℝ)⁻¹<=(j:ℝ)/(q:ℝ):=by
  rw[inv_eq_one_div];exact qm (by exact_mod_cast d1) hg.le
have d3:(j:ℝ)/(q:ℝ)<=1-(q:ℝ)⁻¹:=by
  have : ((j:ℝ)+1)/(q:ℝ)<=1:=(gm hg).mpr (by exact_mod_cast (by omega:j+1<=q))
  rw[add_div,<-inv_eq_one_div] at this;linarith
exact ⟨by linarith,by linarith⟩}
rw[jb];exact hl ((j:ℝ)/(q:ℝ))}
 have ja :((Y:ℂ)⁻¹*∫ ω in wg (-2*L^A0) (2*L^A0),eC (((0:ℝ)/(1:ℝ)+ω/Y)*(K:ℝ)))+∑ p∈i.erase (1,0),(Y:ℂ)⁻¹*∫ ω in wg (-2*L^A0) (2*L^A0),eC (((p.2:ℝ)/(p.1:ℝ)+ω/Y)*(K:ℝ))=(Y:ℂ)⁻¹*∑ q∈q9 1 Q,∑ j∈(qi q).filter (fun j=>j.Coprime q),∫ ω in wg (-2*L^A0) (2*L^A0),eC (((j:ℝ)/(q:ℝ)+ω/Y)*(K:ℝ)):=by{
have hw:=mm i
  (fun p:ℕ × ℕ=>(Y:ℂ)⁻¹*∫ ω in wg (-2*L^A0) (2*L^A0),eC (((p.2:ℝ)/(p.1:ℝ)+ω/Y)*(K:ℝ))) hi
simp only[k7,b8] at hw;rw[hw,<-qd];congr 1;dsimp[i];rw[k3]
. refine q6 rfl fun q _=>?_;rw[ba];intro j1 _ j2 _ heq;exact (Prod.mk.inj heq).2
. intro q1 _ q2 _ vt;dsimp[Function.onFun];rw[wr];intro p vw w0;obtain ⟨j1,_,rfl⟩:=vl.mp vw;obtain ⟨j2,_,heq⟩:=vl.mp w0;exact vt (Prod.mk.inj heq).1.symm}
 rw[hm,kd,q6 rfl hr,ja]
private lemma q1x {l:Type*} [DecidableEq l] {o:Measure ℝ}
  (s:Finset l) (f:l->ℝ->ℂ) (v:∀ i∈s,wl (f i) o) :
  wl (fun t:ℝ=>∑ i∈s,f i t) o:=by
 induction s using z5 with
 | empty=>simp
 | insert a s ha ih=>
  simp_rw[yv ha];exact (v a (vo a s)).add (ih fun i hi=>v i (qv hi))
private lemma q3w {z:Type*} [DecidableEq z] {ν:Measure ℝ}
  (s:Finset z) (f:z->ℝ->ℂ) (l:∀ i∈s,wl (f i) ν) :
  (∫ t:ℝ,∑ i∈s,f i t ∂ν)=∑ i∈s,∫ t:ℝ,f i t ∂ν:=by
 induction s using z5 with
 | empty=>simp
 | insert a s ha ih=>
  have o:=l a (vo a s);have v:=q1x s f fun i hi=>l i (qv hi);simp_rw[yv ha];rw[f8 o v,ih fun i hi=>l i (qv hi)]
lemma qcr {x h k M N:ℕ} (hh:1<=h)
  {J:Finset ℕ} {j:ℤ} {A0 v0:ℝ} {β:ℕ->ℂ}
  (hb:1<=(q3 ((M*N:ℕ):ℝ))^A0)
  (hY:8*((q3 ((M*N:ℕ):ℝ))^A0)^3<(2:ℝ)^j)
  (h6:0< q27 x h k J) :
  let Y:ℝ:=(2:ℝ)^j;let L:ℝ:=q3 ((M*N:ℕ):ℝ);let α_pure:ℕ->ℂ:=fun m=>(if m.Coprime h then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 (q1n x) m*(m:ℂ)^((v0:ℂ)*I);let K_sep:ℝ->ℕ->ℕ->ℕ->ℕ->ℕ->ℕ->ℂ:=fun ω a b m n r s=>(q5e ((((b*m*n:ℤ)-(a*r*s:ℤ):ℤ):ℝ)/((h:ℝ)*Y)):ℂ)*q2h (-ω*(((b*m*n:ℤ)-(a*r*s:ℤ):ℤ):ℝ)/((h:ℝ)*Y))
  q71 x h k J M N α_pure β j A0=(Y:ℂ)⁻¹*∑ q∈q9 1 ⌊L^A0⌋₊,∑ j_arc∈(qi q).filter (fun j_arc=>j_arc.Coprime q),∫ ω in wg (-2*L^A0) (2*L^A0),q72 (jx x h k J) M N q h (q1n x)
       (q27 x h k J) Y v0 ω (j_arc:ℤ) (fun a=>(jv j a:ℂ)) β K_sep:=by
 intro Y L α_pure K_sep;have hh_pos:(0:ℝ)<(h:ℝ):=by exact_mod_cast hh
 have hY_pos:0< Y:=by dsimp[Y];positivity
 have h5:((((q27 x h k J)^(-2:ℝ):ℝ)):ℂ)=(((q27 x h k J^2:ℝ)):ℂ)⁻¹:=by
  rw[show (-2:ℝ)=-((2:ℕ):ℝ) by norm_num,z8 h6.le,qq,
    i5]
 have h2:∀ a b m n r s:ℕ,q5f h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)=(Y:ℂ)⁻¹*∑ q∈q9 1 ⌊L^A0⌋₊,∑ j_arc∈(qi q).filter (fun j_arc=>j_arc.Coprime q),∫ ω in wg (-2*L^A0) (2*L^A0),q51 q h (-(j_arc:ℤ)) (b*m*n) (a*r*s)*q2h ((-(j_arc:ℤ):ℝ)*(b:ℝ)/(q:ℝ))*q2h ((j_arc:ℝ)*(a:ℝ)/(q:ℝ))*q2h (-ω*(b:ℝ)/Y)*q2h (ω*(a:ℝ)/Y)*K_sep ω a b m n r s:=by{
intro a b m n r s;set t:ℤ:=(b*m*n:ℤ)-(a*r*s:ℤ);unfold q5f;rw[show q8w h A0 L Y={θ∈go (0:ℝ) 1 | Int.fract (-(h:ℝ)*θ)∈q4r A0 L Y} from rfl,qb7 hh (q4r A0 L Y) (q9j A0 L Y) (q62 A0 L Y)]
by_cases v:(h:ℤ) ∣ t
. rw[v8 v];set K:ℤ:=-(t/(h:ℤ))-(b:ℤ)+(a:ℤ)
  have h9:(fun φ:ℝ=>eC (φ*(-((t/(h:ℤ):ℤ):ℝ)-(((b:ℤ):ℝ))+(((a:ℤ):ℝ)))))=fun φ:ℝ=>eC (φ*(K:ℝ)):=by
   funext φ;dsimp[K];push_cast;rfl
  rw[h9,qdl hb hY K];rw[n3,qd];congr 1;refine q6 rfl fun q hq=>?_;rw[qd];refine q6 rfl fun j_arc _=>?_;rw[<-wf];refine gp measurableSet_Icc fun ω _=>?_;have he:1<=q:=(qk.mp hq).1;have h4:(0:ℝ)<(q:ℝ):=(by exact_mod_cast he)
  have h0:((t/(h:ℤ):ℤ):ℝ)=(t:ℝ)/(h:ℝ):=by{
obtain ⟨u,hu⟩:=v;rw[hu,d7 u (by omega:(h:ℤ)≠0)]
push_cast;field_simp [hh_pos.ne']}
  have h3:q51 q h (-(j_arc:ℤ)) (b*m*n) (a*r*s)=q2h ((-(j_arc:ℤ):ℝ)*(t:ℝ)/((q:ℝ)*(h:ℝ))):=by
   unfold q51;have h1:((b*m*n:ℕ):ℤ)-((a*r*s:ℕ):ℤ)=t:=(by dsimp[t]);rw[h1,v8 v];push_cast;rfl
  rw[h3,qj5];dsimp[K_sep,K]
  rw[show (q5e ((t:ℝ)/((h:ℝ)*Y)):ℂ)*q2h ((((j_arc:ℝ)/(q:ℝ)+ω/Y)*((-(t/(h:ℤ))-(b:ℤ)+(a:ℤ):ℤ):ℝ)))=(q5e ((t:ℝ)/((h:ℝ)*Y)):ℂ)*(q2h ((-(j_arc:ℤ):ℝ)*(t:ℝ)/((q:ℝ)*(h:ℝ)))*q2h ((-(j_arc:ℤ):ℝ)*(b:ℝ)/(q:ℝ))*q2h ((j_arc:ℝ)*(a:ℝ)/(q:ℝ))*q2h (-ω*(b:ℝ)/Y)*q2h (ω*(a:ℝ)/Y)*q2h (-ω*(t:ℝ)/((h:ℝ)*Y))) by
   congr 1;simp only[<-qpo];congr 1;push_cast;rw[h0];field_simp [hh_pos.ne',h4.ne',hY_pos.ne']
   ring]
  ring
. rw[qu v,zk];symm;rw[ly];right;refine qx fun q _=>qx fun j_arc _=>?_
  have h7:∀ ω:ℝ,q51 q h (-(j_arc:ℤ)) (b*m*n) (a*r*s)*q2h ((-(j_arc:ℤ):ℝ)*(b:ℝ)/(q:ℝ))*q2h ((j_arc:ℝ)*(a:ℝ)/(q:ℝ))*q2h (-ω*(b:ℝ)/Y)*q2h (ω*(a:ℝ)/Y)*K_sep ω a b m n r s=0:=fun ω=>by
   unfold q51;have h1:((b*m*n:ℕ):ℤ)-((a*r*s:ℕ):ℤ)=t:=(by dsimp[t]);rw[h1,qu v];simp
  simp_rw[h7];simp}
 have o:∀ q j_arc a b m n r s,Continuous (fun ω:ℝ=>q51 q h (-(j_arc:ℤ)) (b*m*n) (a*r*s)*q2h ((-(j_arc:ℤ):ℝ)*(b:ℝ)/(q:ℝ))*q2h ((j_arc:ℝ)*(a:ℝ)/(q:ℝ))*q2h (-ω*(b:ℝ)/Y)*q2h (ω*(a:ℝ)/Y)*K_sep ω a b m n r s):=fun q j_arc a b m n r s=>by
  dsimp[K_sep,q2h];fun_prop
 have z:∀ q j_arc a b m n r s,IntegrableOn (fun ω:ℝ=>q51 q h (-(j_arc:ℤ)) (b*m*n) (a*r*s)*q2h ((-(j_arc:ℤ):ℝ)*(b:ℝ)/(q:ℝ))*q2h ((j_arc:ℝ)*(a:ℝ)/(q:ℝ))*q2h (-ω*(b:ℝ)/Y)*q2h (ω*(a:ℝ)/Y)*K_sep ω a b m n r s) (wg (-2*L^A0) (2*L^A0)):=fun q j_arc a b m n r s=>(o q j_arc a b m n r s).continuousOn.integrableOn_compact isCompact_Icc;unfold q71 q72;change ((((q27 x h k J)^(-2:ℝ):ℝ)):ℂ)*∑ a∈jx x h k J,∑ b∈jx x h k J,∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α_pure m*starRingEnd ℂ (α_pure r)*β n*starRingEnd ℂ (β s)*q5f h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)=_;simp_rw[h2]
 have h8 :((((q27 x h k J)^(-2:ℝ):ℝ)):ℂ)*∑ a∈jx x h k J,∑ b∈jx x h k J,∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α_pure m*starRingEnd ℂ (α_pure r)*β n*starRingEnd ℂ (β s)*((Y:ℂ)⁻¹*∑ q∈q9 1 ⌊L^A0⌋₊,∑ j_arc∈(qi q).filter (fun j_arc=>j_arc.Coprime q),∫ ω in wg (-2*L^A0) (2*L^A0),q51 q h (-(j_arc:ℤ)) (b*m*n) (a*r*s)*q2h ((-(j_arc:ℤ):ℝ)*(b:ℝ)/(q:ℝ))*q2h ((j_arc:ℝ)*(a:ℝ)/(q:ℝ))*q2h (-ω*(b:ℝ)/Y)*q2h (ω*(a:ℝ)/Y)*K_sep ω a b m n r s)=(Y:ℂ)⁻¹*∑ q∈q9 1 ⌊L^A0⌋₊,∑ j_arc∈(qi q).filter (fun j_arc=>j_arc.Coprime q),∫ ω in wg (-2*L^A0) (2*L^A0),((q27 x h k J^2:ℝ):ℂ)⁻¹*∑ a∈jx x h k J,∑ b∈jx x h k J,(jv j a:ℂ)*(jv j b:ℂ)*∑ m∈q8 M (2*M),∑ r∈q8 M (2*M),∑ n∈q8 N (2*N),∑ s∈q8 N (2*N),(α_pure m*star (α_pure r)*β n*star (β s))*(q51 q h (-(j_arc:ℤ)) (b*m*n) (a*r*s)*q2h ((-(j_arc:ℤ):ℝ)*(b:ℝ)/(q:ℝ))*q2h ((j_arc:ℝ)*(a:ℝ)/(q:ℝ))*q2h (-ω*(b:ℝ)/Y)*q2h (ω*(a:ℝ)/Y)*K_sep ω a b m n r s):=by{
rw[h5];let cV:ℂ:=((q27 x h k J^2:ℝ):ℂ)⁻¹;let Iset:=wg (-2*L^A0) (2*L^A0);let C6 (a b m r n s:ℕ):ℂ:=cV*((jv j a:ℂ)*(jv j b:ℂ)*(α_pure m*star (α_pure r)*β n*star (β s)));let F8 (q j_arc a b m r n s:ℕ) (ω:ℝ):ℂ:=q51 q h (-(j_arc:ℤ)) (b*m*n) (a*r*s)*q2h ((-(j_arc:ℤ):ℝ)*(b:ℝ)/(q:ℝ))*q2h ((j_arc:ℝ)*(a:ℝ)/(q:ℝ))*q2h (-ω*(b:ℝ)/Y)*q2h (ω*(a:ℝ)/Y)*K_sep ω a b m n r s
have l :(Y:ℂ)⁻¹*∑ q∈q9 1 ⌊L^A0⌋₊,∑ j_arc∈(qi q).filter (fun j_arc=>j_arc.Coprime q),∫ ω in Iset,cV*∑ a∈jx x h k J,∑ b∈jx x h k J,(jv j a:ℂ)*(jv j b:ℂ)*∑ m∈q8 M (2*M),∑ r∈q8 M (2*M),∑ n∈q8 N (2*N),∑ s∈q8 N (2*N),(α_pure m*star (α_pure r)*β n*star (β s))*F8 q j_arc a b m r n s ω=(Y:ℂ)⁻¹*∑ q∈q9 1 ⌊L^A0⌋₊,∑ j_arc∈(qi q).filter (fun j_arc=>j_arc.Coprime q),∑ a∈jx x h k J,∑ b∈jx x h k J,∑ m∈q8 M (2*M),∑ r∈q8 M (2*M),∑ n∈q8 N (2*N),∑ s∈q8 N (2*N),C6 a b m r n s*∫ ω in Iset,F8 q j_arc a b m r n s ω:=by{
congr 1;refine q6 rfl fun q _=>q6 rfl fun j_arc _=>?_
have ha:(fun ω:ℝ=>cV*∑ a∈jx x h k J,∑ b∈jx x h k J,(jv j a:ℂ)*(jv j b:ℂ)*∑ m∈q8 M (2*M),∑ r∈q8 M (2*M),∑ n∈q8 N (2*N),∑ s∈q8 N (2*N),(α_pure m*star (α_pure r)*β n*star (β s))*F8 q j_arc a b m r n s ω)=fun ω:ℝ=>∑ a∈jx x h k J,∑ b∈jx x h k J,∑ m∈q8 M (2*M),∑ r∈q8 M (2*M),∑ n∈q8 N (2*N),∑ s∈q8 N (2*N),C6 a b m r n s*F8 q j_arc a b m r n s ω:=by
 funext ω
 simp only[qd,C6];refine q6 rfl fun a _=>q6 rfl fun b _=>q6 rfl fun m _=>q6 rfl fun r _=>q6 rfl fun n _=>
  q6 rfl fun s _=>by ring
rw[ha];have i:∀ a b m r n s,IntegrableOn (fun ω=>C6 a b m r n s*F8 q j_arc a b m r n s ω) Iset:=fun a b m r n s=>(z q j_arc a b m n r s).const_mul _;rw[q3w _ _ fun a _=>q1x _ _ fun b _=>q1x _ _ fun m _=>q1x _ _ fun r _=>q1x _ _ fun n _=>q1x _ _ fun s _=>i a b m r n s];refine q6 rfl fun a _=>?_;rw[q3w _ _ fun b _=>q1x _ _ fun m _=>q1x _ _ fun r _=>q1x _ _ fun n _=>q1x _ _ fun s _=>i a b m r n s];refine q6 rfl fun b _=>?_;rw[q3w _ _ fun m _=>q1x _ _ fun r _=>q1x _ _ fun n _=>q1x _ _ fun s _=>i a b m r n s];refine q6 rfl fun m _=>?_;rw[q3w _ _ fun r _=>q1x _ _ fun n _=>q1x _ _ fun s _=>i a b m r n s];refine q6 rfl fun r _=>?_;rw[q3w _ _ fun n _=>q1x _ _ fun s _=>i a b m r n s];refine q6 rfl fun n _=>?_;rw[q3w _ _ fun s _=>i a b m r n s];refine q6 rfl fun s _=>wf _ _}
rw[l]
have hf:∀ (f:ℕ->ℕ->ℕ->ℕ->ℕ->ℕ->ℕ->ℕ->ℂ),(∑ a∈jx x h k J,∑ b∈jx x h k J,∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),∑ q∈q9 1 ⌊L^A0⌋₊,∑ j_arc∈(qi q).filter (fun j_arc=>j_arc.Coprime q),f q j_arc a b m r n s)=∑ q∈q9 1 ⌊L^A0⌋₊,∑ j_arc∈(qi q).filter (fun j_arc=>j_arc.Coprime q),∑ a∈jx x h k J,∑ b∈jx x h k J,∑ m∈q8 M (2*M),∑ r∈q8 M (2*M),∑ n∈q8 N (2*N),∑ s∈q8 N (2*N),f q j_arc a b m r n s:=by
  intro f;have hd:∀ a b m,(∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),∑ q∈q9 1 ⌊L^A0⌋₊,∑ j_arc∈(qi q).filter (fun j_arc=>j_arc.Coprime q),f q j_arc a b m r n s)=∑ r∈q8 M (2*M),∑ n∈q8 N (2*N),∑ s∈q8 N (2*N),∑ q∈q9 1 ⌊L^A0⌋₊,∑ j_arc∈(qi q).filter (fun j_arc=>j_arc.Coprime q),f q j_arc a b m r n s:=fun _ _ _=>qo;simp_rw[hd];simp_rw[qo (s:=q8 N (2*N)) (t:=q9 1 ⌊L^A0⌋₊)];simp_rw[qo (s:=q8 M (2*M)) (t:=q9 1 ⌊L^A0⌋₊)];simp_rw[qo (s:=jx x h k J) (t:=q9 1 ⌊L^A0⌋₊)];refine q6 rfl fun q _=>?_;simp_rw[qo (s:=q8 N (2*N)) (t:=(qi q).filter (fun j_arc=>j_arc.Coprime q))];simp_rw[qo (s:=q8 M (2*M)) (t:=(qi q).filter (fun j_arc=>j_arc.Coprime q))];simp_rw[qo (s:=jx x h k J) (t:=(qi q).filter (fun j_arc=>j_arc.Coprime q))]
rw[qd];simp_rw[qd];rw[<-hf (fun q j_arc a b m r n s=>(Y:ℂ)⁻¹*(C6 a b m r n s*∫ ω in Iset,F8 q j_arc a b m r n s ω))];refine q6 rfl fun a _=>q6 rfl fun b _=>q6 rfl fun m _=>q6 rfl fun n _=>q6 rfl fun r _=>q6 rfl fun s _=>?_;refine q6 rfl fun q _=>q6 rfl fun j_arc _=>?_;dsimp[C6,F8];ring}
 rw[h8];refine qt ((Y:ℂ)⁻¹*·) (q6 rfl fun q _=>q6 rfl fun j_arc _=>gp measurableSet_Icc fun ω _=>?_);refine qt _ (q6 rfl fun a _=>q6 rfl fun b _=>qt _ (q6 rfl fun m _=>q6 rfl fun r _=>q6 rfl fun n _=>q6 rfl fun s _=>?_));simp only[α_pure,zd]
def q1b (ω u:ℝ):ℂ:=((qb u*qa1 (u/q3 2):ℝ):ℂ)*q2h (-ω*qb u)
lemma q81 (v:ℝ) {u:ℝ} (o:u<=0) :q1b v u=0:=by
 have i:0< q3 2:=fb (by norm_num)
 have l:u/q3 2<=0:=div_nonpos_of_nonpos_of_nonneg o i.le;simp[q1b,q96 l]
lemma q6z (o:ℝ) {u:ℝ} (v:2*q3 2<=u) :q1b o u=0:=by
 have i:0< q3 2:=fb (by norm_num)
 have l:2<=u/q3 2:=(wd i).mpr (by linarith)
 simp[q1b,q9f l]
lemma q9u (i:ℝ):Continuous (q1b i):=by
 unfold q1b qa1 q2h;fun_prop
lemma q6n (i:ℝ):wl (q1b i) volume:=by
 refine (q9u i).integrable_of_hasCompactSupport ?_;refine HasCompactSupport.of_support_subset_isCompact (isCompact_Icc (a:=(0:ℝ)) (b:=2*q3 2)) ?_;intro u l;rw[xh] at l;refine ⟨?_,?_⟩
 . by_contra hlt;exact l (q81 i (le_of_not_ge hlt))
 . by_contra hgt;exact l (q6z i (le_of_not_ge hgt))
lemma qcs (i ξ:ℝ) :‖𝓕 (q1b i) ξ‖<=8*q3 2:=by{
have v:0< q3 2:=fb (by norm_num)
calc
 ‖𝓕 (q1b i) ξ‖<=∫ u:ℝ,‖q1b i u‖:=uj _ ξ
 _ = ∫ u in wg (0:ℝ) (2*q3 2),‖q1b i u‖:=by{
rw[<-MeasureTheory.integral_indicator measurableSet_Icc];refine zq (qn fun u=>?_)
by_cases l:u∈wg (0:ℝ) (2*q3 2)
. rw[Set.indicator_of_mem l]
. rw[Set.indicator_of_notMem l];rw[l7,not_and_or,n9,n9] at l
  rcases l with h1 | h2
  . simp[q81 i h1.le]
  . simp[q6z i h2.le]}
 _ <=∫ _u in wg (0:ℝ) (2*q3 2),(4:ℝ):=by{
refine bm (q6n i).norm.integrableOn
  (continuousOn_const.integrableOn_compact isCompact_Icc) measurableSet_Icc fun u l=>?_
unfold q1b;rw[vn,qhx,wh,ve,vb,vz (qs (z1 u).le (qi6 _))]
have o:qb u<=4:=by{
calc
 qb u<=qb (2*q3 2):=w9.mpr l.2
 _ = 4:=by
  rw[show (2:ℝ)*q3 2=q3 ((2:ℝ)^(2:ℕ)) by rw[bf];norm_num,
   cl (by norm_num)];norm_num}
calc
  qb u*qa1 (u/q3 2)<=4*1:=
   ql o (qmt _) (qi6 _) (by norm_num)
  _ = 4:=wh 4}
 _ = 8*q3 2:=by
  rw[setIntegral_const,kq,Real.volume_real_Icc_of_le (by linarith)];ring}
lemma qct (o:ℝ) {ξ:ℝ} (w1:ξ≠0) :‖𝓕 (q1b o) ξ‖<=6000*(1+|o|)^2/ξ^2:=by{
have l:0< q3 2:=fb (by norm_num)
have va:(1/2:ℝ)< q3 2:=by linarith [Real.log_two_gt_d9]
have hg:q3 2<1:=ij.trans (by norm_num)
let c:ℂ:=-2*v4*I*(ξ:ℂ)
have b4:c≠0:=by
 dsimp[c]
 exact gw (gw (gw (by norm_num) (cc.mpr tg))
   Complex.I_ne_zero) (cc.mpr w1)
have hz:‖c‖=2*v4*|ξ|:=by
 dsimp[c];simp[ve]
let E (u:ℝ):ℂ:=eC (-u*ξ)
have he:∀ u:ℝ,HasDerivAt E (c*E u) u:=fun u=>by
 have heq:E=fun x:ℝ=>wo (c*(x:ℂ)):=by
   funext x;dsimp[E,eC,c];congr 1;push_cast;ring
 rw[heq];have z:=((Complex.ofRealCLM.hasDerivAt (x:=u)).const_mul c).cexp;simpa[wy c] using z
let a1 (u:ℝ):ℂ:=((u/q3 2:ℝ):ℂ);let a2 (u:ℝ):ℂ:=((2-u/q3 2:ℝ):ℂ);let W (u:ℝ):ℂ:=((qb u:ℝ):ℂ)*q2h (-o*qb u);let κ:ℂ:=1-2*v4*I*(o:ℂ)
have h8:∀ u:ℝ,HasDerivAt W (W u*(1+(-2*v4*I*(o:ℂ))*(qb u:ℂ))) u:=fun u=>by{
have u1:W=fun x:ℝ=>wo ((x:ℂ)+(-2*v4*I*(o:ℂ))*wo (x:ℂ)):=by
  funext x;dsimp[W,q2h];rw[kb,pk];congr 2;push_cast;ring
rw[u1]
have vi:HasDerivAt (fun x:ℝ=>(x:ℂ)+(-2*v4*I*(o:ℂ))*wo (x:ℂ))
   (1+(-2*v4*I*(o:ℂ))*wo (u:ℂ)) u:=by
  have z:HasDerivAt (fun x:ℝ=>(x:ℂ)) 1 u:=Complex.ofRealCLM.hasDerivAt;have h2:HasDerivAt (fun x:ℝ=>wo (x:ℂ)) (wo (u:ℂ)) u:=(by simpa using (Complex.ofRealCLM.hasDerivAt (x:=u)).cexp);exact z.fun_add (h2.const_mul _)
simpa[pk] using vi.cexp}
let f1 (u:ℝ):ℂ:=a1 u*W u;let f2 (u:ℝ):ℂ:=a2 u*W u;let i:ℂ:=-2*v4*I*(o:ℂ);let f1' (u:ℝ):ℂ:=((q3 2)⁻¹:ℂ)*W u+a1 u*(W u*(1+i*(qb u:ℂ)));let f2' (u:ℝ):ℂ:=-((q3 2)⁻¹:ℂ)*W u+a2 u*(W u*(1+i*(qb u:ℂ)));let f1'' (u:ℝ):ℂ:=2*((q3 2)⁻¹:ℂ)*(W u*(1+i*(qb u:ℂ)))+a1 u*(W u*((1+i*(qb u:ℂ))^2+i*(qb u:ℂ)));let f2'' (u:ℝ):ℂ:=-2*((q3 2)⁻¹:ℂ)*(W u*(1+i*(qb u:ℂ)))+a2 u*(W u*((1+i*(qb u:ℂ))^2+i*(qb u:ℂ)))
have hw:∀ u:ℝ,HasDerivAt a1 ((q3 2)⁻¹:ℂ) u:=fun u=>by
 have : a1=fun x:ℝ=>((q3 2)⁻¹:ℂ)*(x:ℂ):=by
   funext x;dsimp[a1];push_cast;ring
 rw[this];simpa using (Complex.ofRealCLM.hasDerivAt (x:=u)).const_mul ((q3 2)⁻¹:ℂ)
have hy:∀ u:ℝ,HasDerivAt a2 (-((q3 2)⁻¹:ℂ)) u:=fun u=>by{
have : a2=fun x:ℝ=>(2:ℂ)+(-((q3 2)⁻¹:ℂ))*(x:ℂ):=by
  funext x;dsimp[a2];push_cast;ring
rw[this]
simpa using (hasDerivAt_const u (2:ℂ)).fun_add
  ((Complex.ofRealCLM.hasDerivAt (x:=u)).const_mul (-((q3 2)⁻¹:ℂ)))}
have jb:∀ u:ℝ,HasDerivAt (fun x:ℝ=>(qb x:ℂ)) (qb u:ℂ) u:=fun u=>by
 have : (fun x:ℝ=>(qb x:ℂ))=fun x:ℝ=>wo (x:ℂ):=by
   funext x;exact pk x
 rw[this];simpa[pk] using (Complex.ofRealCLM.hasDerivAt (x:=u)).cexp
have hv:∀ u:ℝ,HasDerivAt (fun x:ℝ=>W x*(1+i*(qb x:ℂ)))
   (W u*((1+i*(qb u:ℂ))^2+i*(qb u:ℂ))) u:=fun u=>by
 have z:=h8 u;have h2:HasDerivAt (fun x:ℝ=>1+i*(qb x:ℂ)) (i*(qb u:ℂ)) u:=by simpa using (hasDerivAt_const u (1:ℂ)).fun_add ((jb u).const_mul i)
 convert z.fun_mul h2 using 1;ring
have ji:∀ u:ℝ,HasDerivAt f1 (f1' u) u:=fun u=>(hw u).mul (h8 u);have jt:∀ u:ℝ,HasDerivAt f2 (f2' u) u:=fun u=>(hy u).mul (h8 u)
have js:∀ u:ℝ,HasDerivAt f1' (f1'' u) u:=fun u=>by
 have z:=(h8 u).const_mul ((q3 2)⁻¹:ℂ);have h2:=(hw u).mul (hv u)
 convert z.add h2 using 1;dsimp[f1''];ring
have k0:∀ u:ℝ,HasDerivAt f2' (f2'' u) u:=fun u=>by
 have z:=(h8 u).const_mul (-((q3 2)⁻¹:ℂ));have h2:=(hy u).mul (hv u)
 convert z.add h2 using 1;dsimp[f2''];ring
have ja:𝓕 (q1b o) ξ=(∫ u in (0:ℝ)..Real.log 2,f1 u*E u)+(∫ u in q3 2..(2*q3 2),f2 u*E u):=by{
rw[q8o]
have vc:(∫ u:ℝ,E u*q1b o u)=∫ u in Set.Ioc (0:ℝ) (2*q3 2),q1b o u*E u:=by{
have z:(∫ u:ℝ,E u*q1b o u)=∫ u in wg (0:ℝ) (2*q3 2),q1b o u*E u:=by{
rw[<-MeasureTheory.integral_indicator measurableSet_Icc];refine zq (qn fun u=>?_)
by_cases v:u∈wg (0:ℝ) (2*q3 2)
. rw[Set.indicator_of_mem v,wy]
. rw[Set.indicator_of_notMem v];rw[l7,not_and_or,n9,n9] at v
  rcases v with z | h2
  . simp[q81 o z.le]
  . simp[q6z o h2.le]}
rw[z];exact setIntegral_congr_set Ioc_ae_eq_Icc.symm}
change (∫ u:ℝ,E u*q1b o u)=_;rw[vc,<-intervalIntegral.integral_of_le (by linarith)]
have hf:IntervalIntegrable (fun u=>q1b o u*E u) volume 0 (2*q3 2):=by{
have hc:Continuous (fun u=>q1b o u*E u):=
 (q9u o).mul (by unfold E eC;fun_prop)
exact hc.intervalIntegrable _ _}
rw[<-kw
  (hf.mono_set (Set.uIcc_subset_uIcc_left (by rw[Set.uIcc_of_le (by linarith)];exact ⟨l.le,by linarith⟩)))
  (hf.mono_set (Set.uIcc_subset_uIcc_right (by rw[Set.uIcc_of_le (by linarith)];exact ⟨l.le,by linarith⟩)))]
congr 1
. refine bd fun u v=>?_;rw[Set.uIcc_of_le l.le] at v
  have ht:qa1 (u/q3 2)=u/q3 2:=by{
unfold qa1;have h0:0<=u/q3 2:=yx v.1 l.le;have z:u/q3 2<=1:=(gm l).mpr v.2
rw[abs_of_nonpos (by linarith),show 1 - -(u/q3 2-1)=u/q3 2 by ring,
  kl h0]}
  dsimp[q1b,f1,a1,W];rw[ht];push_cast;ring
. refine bd fun u v=>?_
  rw[Set.uIcc_of_le (by linarith)] at v
  have ht:qa1 (u/q3 2)=2-u/q3 2:=by{
unfold qa1;have z:1<=u/q3 2:=(lg l).mpr v.1;have h2:u/q3 2<=2:=(vy l).mpr (by linarith [v.2])
rw[vz (by linarith),show 1-(u/q3 2-1)=2-u/q3 2 by ring,
  kl (by linarith)]}
  dsimp[q1b,f2,a2,W];rw[ht];push_cast;ring}
have hr:∀ (a b:ℝ) (f f' f'':ℝ->ℂ),(∀ u,HasDerivAt f (f' u) u)->(∀ u,HasDerivAt f' (f'' u) u)->Continuous f'->Continuous f''->c^2*(∫ u in a..b,f u*E u)=c*(f b*E b-f a*E a)-(f' b*E b-f' a*E a)+∫ u in a..b,f'' u*E u:=by{
intro a b f f' f'' z h2 ab b0;have k2:Continuous E:=by unfold E eC;fun_prop
have j0:=ai
  (fun u _=>z u) (fun u _=>he u)
  (ab.intervalIntegrable a b) ((k2.const_mul c).intervalIntegrable a b)
have j1:=ai
  (fun u _=>h2 u) (fun u _=>he u)
  (b0.intervalIntegrable a b) ((k2.const_mul c).intervalIntegrable a b)
have bi:(∫ u in a..b,f u*(c*E u))=c*∫ u in a..b,f u*E u:=by
  rw[<-rf];refine bd fun u _=>by ring
have c1:(∫ u in a..b,f' u*(c*E u))=c*∫ u in a..b,f' u*E u:=by
  rw[<-rf];refine bd fun u _=>by ring
rw[bi] at j0;rw[c1] at j1;have vw:c^2*(∫ u in a..b,f u*E u)=c*(c*∫ u in a..b,f u*E u):=by ring
rw[vw,j0,u7,j1];ring}
have u2:Continuous f1':=by dsimp[f1',a1,W,q2h];fun_prop
have u3:Continuous f1'':=by dsimp[f1'',a1,W,q2h];fun_prop
have uf:Continuous f2':=by dsimp[f2',a2,W,q2h];fun_prop
have ug:Continuous f2'':=by dsimp[f2'',a2,W,q2h];fun_prop
have z:=hr 0 (q3 2) f1 f1' f1'' ji js u2 u3;have h2:=hr (q3 2) (2*q3 2) f2 f2' f2'' jt k0 uf ug
have hm :(f1 (q3 2)*E (q3 2)-f1 0*E 0)+(f2 (2*q3 2)*E (2*q3 2)-f2 (q3 2)*E (q3 2))=0:=by{
have up:f1 0=0:=by simp[f1,a1]
have uv:f2 (2*q3 2)=0:=by
  dsimp[f2,a2];rw[mul_div_cancel_right₀ (2:ℝ) l.ne'];simp
have vu:f1 (q3 2)=f2 (q3 2):=by
  dsimp[f1,f2,a1,a2];rw[div_self l.ne'];norm_num
rw[up,uv,vu];ring}
have kd:c^2*𝓕 (q1b o) ξ=-(f1' (q3 2)*E (q3 2)-f1' 0*E 0) - (f2' (2*q3 2)*E (2*q3 2)-f2' (q3 2)*E (q3 2))+(∫ u in (0:ℝ)..Real.log 2,f1'' u*E u)+(∫ u in q3 2..(2*q3 2),f2'' u*E u):=by
 rw[ja,sb,z,h2];have v1:c*(f1 (q3 2)*E (q3 2)-f1 0*E 0)+c*(f2 (2*q3 2)*E (2*q3 2)-f2 (q3 2)*E (q3 2))=0:=by rw[<-sb,hm,zk]
 linear_combination v1
have wt:‖i‖<=7*|o|:=by
 dsimp[i];rw[vn,vn,vn,af,t4,ve,ok,wh,ve,vb,vb,wi xj];have dt:v4<3.5:=by linarith [Real.pi_lt_d2]
 nlinarith [z9 o]
have hi:∀ u∈wg (0:ℝ) (2*q3 2),‖W u‖<=4:=fun u v=>by{
dsimp[W];rw[vn,qhx,wh,ve,vb,wi (z1 u)]
calc
  qb u<=qb (2*q3 2):=w9.mpr v.2
  _ = 4:=by{
rw[show (2:ℝ)*q3 2=q3 ((2:ℝ)^(2:ℕ)) by rw[bf];norm_num,
  cl (by norm_num)];norm_num}}
have h7:∀ u∈wg (0:ℝ) (2*q3 2),‖1+i*(qb u:ℂ)‖<=28*(1+|o|):=fun u v=>by{
have vt:qb u<=4:=by{
calc
 qb u<=qb (2*q3 2):=w9.mpr v.2
 _ = 4:=by{
rw[show (2:ℝ)*q3 2=q3 ((2:ℝ)^(2:ℕ)) by rw[bf];norm_num,
 cl (by norm_num)];norm_num}}
calc
  ‖1+i*(qb u:ℂ)‖<=‖(1:ℂ)‖+‖i‖*‖(qb u:ℂ)‖:=(k9 _ _).trans (zb zo (vn _ _).le)
  _ <=1+(7*|o|)*4:=by
   rw[xo,ve,vb,wi (z1 u)];nlinarith [z9 o,z1 u]
  _ <=28*(1+|o|):=by linarith [z9 o]}
have h9:‖((q3 2)⁻¹:ℂ)‖<=2:=by
 rw[<-i5,ve,vb,wi (jn.mpr l)];rw[l9 l (by norm_num)];linarith
have hn:∀ u,‖E u‖=1:=fun u=>qc4 _;have v3:(1:ℝ)<=1+|o|:=by linarith [z9 o]
have k1:1+|o|<=(1+|o|)^2:=by nlinarith
have h6:∀ (a_val:ℂ) (sgn:ℂ) (u:ℝ),‖a_val‖<=2->‖sgn‖=1->u∈wg (0:ℝ) (2*q3 2)->‖(sgn*((q3 2)⁻¹:ℂ)*W u+a_val*(W u*(1+i*(qb u:ℂ))))*E u‖<=240*(1+|o|)^2:=by{
intro a_val sgn u ha j2 v;rw[vn,hn,wh]
have hA:‖sgn*((q3 2)⁻¹:ℂ)*W u‖<=8:=by
  rw[vn,vn,j2,zf];exact (ql h9 (hi u v) (v7 _) (by norm_num)).trans_eq (by norm_num)
have hB:‖a_val*(W u*(1+i*(qb u:ℂ)))‖<=224*(1+|o|):=by{
rw[vn,vn];have z:=ql (hi u v) (h7 u v) (v7 _) (by norm_num)
have h2:=ql ha z (by positivity) (by norm_num)
linarith}
calc
  ‖sgn*((q3 2)⁻¹:ℂ)*W u+a_val*(W u*(1+i*(qb u:ℂ)))‖
     <= ‖sgn*((q3 2)⁻¹:ℂ)*W u‖+‖a_val*(W u*(1+i*(qb u:ℂ)))‖:=k9 _ _
  _ <=8+224*(1+|o|):=zb hA hB
  _ <=240*(1+|o|)^2:=by nlinarith}
have ho:∀ (a_val:ℂ) (sgn:ℂ) (u:ℝ),‖a_val‖<=2->‖sgn‖=1->u∈wg (0:ℝ) (2*q3 2)->‖(sgn*2*((q3 2)⁻¹:ℂ)*(W u*(1+i*(qb u:ℂ)))+a_val*(W u*((1+i*(qb u:ℂ))^2+i*(qb u:ℂ))))*E u‖<=7000*(1+|o|)^2:=by{
intro a_val sgn u ha j2 v;rw[vn,hn,wh]
have vt:qb u<=4:=by{
calc
 qb u<=qb (2*q3 2):=w9.mpr v.2
 _ = 4:=by{
rw[show (2:ℝ)*q3 2=q3 ((2:ℝ)^(2:ℕ)) by rw[bf];norm_num,
 cl (by norm_num)];norm_num}}
have hA:‖sgn*2*((q3 2)⁻¹:ℂ)*(W u*(1+i*(qb u:ℂ)))‖<=448*(1+|o|):=by{
rw[vn,vn,vn,vn,j2,zf,t4];have z:=ql (hi u v) (h7 u v) (v7 _) (by norm_num)
have h2:=ql (q5 h9 (by norm_num:(0:ℝ)<=2)) z (by positivity) (by norm_num)
linarith}
have c2:‖(1+i*(qb u:ℂ))^2+i*(qb u:ℂ)‖<=812*(1+|o|)^2:=by{
have z:‖(1+i*(qb u:ℂ))^2‖<=784*(1+|o|)^2:=by
 rw[sc];have:=qp (v7 _) (h7 u v) 2;linarith
have h2:‖i*(qb u:ℂ)‖<=28*(1+|o|):=by
 rw[vn,ve,vb,wi (z1 u)];nlinarith [z9 o,z1 u]
have:=(k9 _ _).trans (zb z h2);nlinarith}
have hB:‖a_val*(W u*((1+i*(qb u:ℂ))^2+i*(qb u:ℂ)))‖<=6496*(1+|o|)^2:=by{
rw[vn,vn];have z:=ql (hi u v) c2 (v7 _) (by norm_num)
have h2:=ql ha z (by positivity) (by norm_num)
linarith}
calc
  ‖_‖<=448*(1+|o|)+6496*(1+|o|)^2:=(k9 _ _).trans (zb hA hB)
  _ <=7000*(1+|o|)^2:=by nlinarith}
have hj:∀ u∈wg (0:ℝ) (q3 2),‖a1 u‖<=2:=fun u v=>by
 dsimp[a1];rw[ve,vb,vz (yx v.1 l.le)];exact ((gm l).mpr v.2).trans (by norm_num)
have hl:∀ u∈wg (q3 2) (2*q3 2),‖a2 u‖<=2:=fun u v=>by
 dsimp[a2];rw[ve,vb];have z:1<=u/q3 2:=(lg l).mpr v.1;have h2:u/q3 2<=2:=(vy l).mpr (by linarith [v.2])
 rw[vz (by linarith)];linarith
have ct:‖f1' (q3 2)*E (q3 2)‖<=240*(1+|o|)^2:=by
 simpa[f1'] using h6 (a1 (q3 2)) 1 (q3 2) (hj _ ⟨l.le,zo⟩)
   (by simp) ⟨l.le,by linarith⟩
have cv:‖f1' 0*E 0‖<=240*(1+|o|)^2:=by
 simpa[f1'] using h6 (a1 0) 1 0 (hj _ ⟨zo,l.le⟩) (by simp) ⟨zo,by linarith⟩
have d1:‖f2' (2*q3 2)*E (2*q3 2)‖<=240*(1+|o|)^2:=by
 simpa[f2',neg_mul,zf] using h6 (a2 (2*q3 2)) (-1) (2*q3 2)
   (hl _ ⟨by linarith,zo⟩) (by simp) ⟨by linarith,zo⟩
have d2:‖f2' (q3 2)*E (q3 2)‖<=240*(1+|o|)^2:=by
 simpa[f2',neg_mul,zf] using h6 (a2 (q3 2)) (-1) (q3 2)
   (hl _ ⟨zo,by linarith⟩) (by simp) ⟨l.le,by linarith⟩
have d3:‖∫ u in (0:ℝ)..Real.log 2,f1'' u*E u‖<=7000*(1+|o|)^2:=by
 have hb:=my (a:=(0:ℝ)) (b:=q3 2)
   (C:=7000*(1+|o|)^2) (f:=fun u=>f1'' u*E u) fun u v=>by
    rw[Set.uIoc_of_le l.le] at v;simpa[f1''] using ho (a1 u) 1 u (hj u ⟨v.1.le,v.2⟩) (by simp) ⟨v.1.le,by linarith [v.2]⟩
 rw[sub_zero,wi l] at hb;exact hb.trans (cg (by positivity) hg.le)
have dq:‖∫ u in q3 2..(2*q3 2),f2'' u*E u‖<=7000*(1+|o|)^2:=by{
have hb:=my (a:=q3 2) (b:=2*q3 2)
  (C:=7000*(1+|o|)^2) (f:=fun u=>f2'' u*E u) fun u v=>by{
rw[Set.uIoc_of_le (by linarith)] at v
have heq:f2'' u*E u=((-1:ℂ)*2*((q3 2)⁻¹:ℂ)*(W u*(1+i*(qb u:ℂ)))+a2 u*(W u*((1+i*(qb u:ℂ))^2+i*(qb u:ℂ))))*E u:=(by dsimp[f2''];ring);rw[heq];exact ho (a2 u) (-1) u (hl u ⟨v.1.le,v.2⟩) (by simp) ⟨by linarith [v.1],v.2⟩}
rw[show 2*q3 2-q3 2=q3 2 by ring,wi l] at hb
exact hb.trans (cg (by positivity) hg.le)}
have hp:‖c^2*𝓕 (q1b o) ξ‖<=15000*(1+|o|)^2:=by{
rw[kd]
have z:=k9
  (-(f1' (q3 2)*E (q3 2)-f1' 0*E 0) - (f2' (2*q3 2)*E (2*q3 2)-f2' (q3 2)*E (q3 2))+(∫ u in (0:ℝ)..Real.log 2,f1'' u*E u))
  (∫ u in q3 2..(2*q3 2),f2'' u*E u)
have h2:=k9
  (-(f1' (q3 2)*E (q3 2)-f1' 0*E 0) - (f2' (2*q3 2)*E (2*q3 2)-f2' (q3 2)*E (q3 2)))
  (∫ u in (0:ℝ)..Real.log 2,f1'' u*E u)
have h3:=nf
  (-(f1' (q3 2)*E (q3 2)-f1' 0*E 0))
  (f2' (2*q3 2)*E (2*q3 2)-f2' (q3 2)*E (q3 2))
rw[af] at h3;have h4:=nf (f1' (q3 2)*E (q3 2)) (f1' 0*E 0);have h5:=nf (f2' (2*q3 2)*E (2*q3 2)) (f2' (q3 2)*E (q3 2));linarith}
rw[vn,sc,hz] at hp;have w2:(3:ℝ)< v4:=Real.pi_gt_three;have hq:(36:ℝ)<=(2*v4)^2:=by nlinarith
rw[wd (tm w1)]
have bb:36*ξ^2*‖𝓕 (q1b o) ξ‖<=(2*v4*|ξ|)^2*‖𝓕 (q1b o) ξ‖:=by
 have w0:(2*v4*|ξ|)^2=(2*v4)^2*ξ^2:=by rw[b6,sq_abs]
 rw[w0];exact q7 (q7 hq (z4 ξ)) (v7 _)
linarith}
def q46 (ω ξ:ℝ):ℂ:=((2*v4:ℝ):ℂ)⁻¹*𝓕 (q1b ω) (ξ/(2*v4))
lemma q64 (z:ℝ) :wl (fun ξ:ℝ=>‖q46 z ξ‖) volume/\(∫ ξ:ℝ,‖q46 z ξ‖)<=12020*(1+|z|):=by{
have h5:0<2*v4:=by positivity
let R:ℝ:=1+|z|
have l:0< R:=by dsimp[R];positivity
have hr:Continuous (fun ξ:ℝ=>‖q46 z ξ‖):=by
 have hf:Continuous (𝓕 (q1b z)):=VectorFourier.fourierIntegral_continuous
   fi continuous_inner (q6n z)
 exact ((hf.comp (continuous_id.div_const (2*v4))).const_mul _).norm
let dom (v:ℝ):ℝ:=if |v|<=R then 8*q3 2 else 6000*R^2/v^2
have i:wl dom volume:=by{
have h1:wl ((wg (-R) R).indicator (fun _ : ℝ=>8*q3 2)) volume:=(continuousOn_const.integrableOn_compact isCompact_Icc).integrable_indicator measurableSet_Icc
have h2:wl (((wg (-R) R)ᶜ).indicator (fun v:ℝ=>6000*R^2/v^2)) volume:=by{
have o:IntegrableOn (fun v:ℝ=>v^(-(2:ℝ))) (be R) volume:=
 integrableOn_Ioi_rpow_of_lt (by norm_num) l
have h7:IntegrableOn (fun v:ℝ=>(-v)^(-(2:ℝ))) (Set.Iio (-R)) volume:=by
 rw[<-Measure.map_neg_eq_self (volume:Measure ℝ)];have hm:MeasurableEmbedding (fun x:ℝ=>-x):=(Homeomorph.neg ℝ).measurableEmbedding;rw[hm.integrableOn_map_iff];have hn:(fun x:ℝ=>-x) ⁻¹' Set.Iio (-R)=be R:=(by ext t;simp[k5]);rw[hn];simpa only [Function.comp_def,neg_neg] using o
have he:IntegrableOn (fun v:ℝ=>6000*R^2/v^2) (Set.Iio (-R)∪be R) volume:=by{
refine IntegrableOn.union ?_ ?_
. refine IntegrableOn.congr_fun (h7.const_mul (6000*R^2)) (fun v hv=>?_) measurableSet_Iio
  have hl:0 < -v:=by linarith [lh.mp hv]
  rw[z8 hl.le,show (2:ℝ)=((2:ℕ):ℝ) by norm_num,qq,
   neg_sq,z7]
. refine IntegrableOn.congr_fun (o.const_mul (6000*R^2)) (fun v hv=>?_) b5;have h9:0< v:=l.trans (k5.mp hv)
  rw[z8 h9.le,show (2:ℝ)=((2:ℕ):ℝ) by norm_num,qq,
   z7]}
have hb:(wg (-R) R)ᶜ=Set.Iio (-R)∪be R:=(by ext v;simp only[an,l7,th,lh,k5,not_and_or,n9]);rw[hb];exact he.integrable_indicator (measurableSet_Iio.union b5)}
refine (h1.add h2).congr (qn fun v=>?_);dsimp[dom]
by_cases hv:|v|<=R
. have hm:v∈wg (-R) R:=d5.mp hv;simp[hv,hm]
. have hm:v ∉ wg (-R) R:=fun h=>hv (d5.mpr h);simp[hv,hm]}
have ho:∀ v:ℝ,‖𝓕 (q1b z) v‖<=dom v:=fun v=>by{
dsimp[dom]
split_ifs with hv
. exact qcs z v
. have j0:v≠0:=fun h=>by subst h;simp at hv;linarith
  exact qct z j0}
have h6:wl (fun v:ℝ=>‖𝓕 (q1b z) v‖) volume:=by
 have hf:Continuous (fun v:ℝ=>‖𝓕 (q1b z) v‖):=(VectorFourier.fourierIntegral_continuous fi continuous_inner (q6n z)).norm
 exact i.mono' hf.aestronglyMeasurable (qn fun v=>by
   rw[lj (v7 _)];exact ho v)
have h3:(∫ v:ℝ,‖𝓕 (q1b z) v‖)<=12020*R:=by{
have h1:(∫ v:ℝ,‖𝓕 (q1b z) v‖)<=∫ v:ℝ,dom v:=integral_mono h6 i ho
have hq:(∫ v:ℝ,dom v)=(∫ v in wg (-R) R,(8*q3 2:ℝ))+(∫ v in Set.Iio (-R),6000*R^2/v^2)+(∫ v in be R,6000*R^2/v^2):=by{
have hu:wg (-R) R∪(Set.Iio (-R)∪be R)=Set.univ:=by{
ext v;simp only[th,l7,lh,k5,jk,iff_true]
by_cases h1:v < -R
. exact Or.inr (Or.inl h1)
. by_cases h2:R< v
  . exact Or.inr (Or.inr h2)
  . exact Or.inl ⟨rd.mp h1,rd.mp h2⟩}
have ht:Disjoint (wg (-R) R) (Set.Iio (-R)∪be R):=by
 rw[mh];intro v h1 h2
 rcases h2 with h2 | h2
 . linarith [h1.1,lh.mp h2]
 . linarith [h1.2,k5.mp h2]
have hw:Disjoint (Set.Iio (-R)) (be R):=(by rw[mh];intro v h1 h2;linarith [lh.mp h1,k5.mp h2]);rw[<-setIntegral_univ,<-hu,setIntegral_union ht (measurableSet_Iio.union b5) i.integrableOn i.integrableOn,setIntegral_union hw b5 i.integrableOn i.integrableOn,<-p6];congr 1;congr 1
. refine gp measurableSet_Icc fun v hv=>?_;dsimp[dom];rw[v8 (d5.mpr hv)]
. refine gp measurableSet_Iio fun v hv=>?_;dsimp[dom];rw[qu (by rw[abs_of_neg (by linarith [lh.mp hv])];linarith [lh.mp hv])]
. refine gp b5 fun v hv=>?_;dsimp[dom];rw[qu (by rw[wi (l.trans (k5.mp hv))];linarith [k5.mp hv])]}
have j1:(∫ _v in wg (-R) R,(8*q3 2:ℝ))<=16*R:=by{
rw[setIntegral_const,kq,Real.volume_real_Icc_of_le (by linarith)]
have hz:q3 2<1:=ij.trans (by norm_num)
nlinarith}
have h4:(∫ v in be R,6000*R^2/v^2)=6000*R:=by{
have hp:(∫ v in be R,6000*R^2/v^2)=(6000*R^2)*∫ v in be R,v^(-(2:ℝ)):=by
 rw[<-wf];refine gp b5 fun v hv=>?_;have h9:0< v:=l.trans hv;rw[z8 h9.le,show (2:ℝ)=((2:ℕ):ℝ) by norm_num,qq,z7]
rw[hp,integral_Ioi_rpow_of_lt (by norm_num : -(2:ℝ) < -1) l]
rw[show (-(2:ℝ)+1)=-1 by norm_num,ke]
field_simp [l.ne']}
have hi:(∫ v in Set.Iio (-R),6000*R^2/v^2)=6000*R:=by
  rw[qb8];simpa only [neg_sq] using h4
linarith}
have hg:wl (fun ξ:ℝ=>(2*v4)⁻¹*‖𝓕 (q1b z) ((2*v4)⁻¹*ξ)‖) volume:=(h6.comp_mul_left' (inv_ne_zero h5.ne')).const_mul (2*v4)⁻¹
have h0:(fun ξ:ℝ=>‖q46 z ξ‖)=fun ξ:ℝ=>(2*v4)⁻¹*‖𝓕 (q1b z) ((2*v4)⁻¹*ξ)‖:=by
 funext ξ;unfold q46
 rw[vn,norm_inv,ve,vb,wi h5,l8]
refine ⟨h0 ▸ hg,?_⟩;have hd:=Measure.integral_comp_mul_left (fun v:ℝ=>‖𝓕 (q1b z) v‖) (2*v4)⁻¹;rw[inv_inv,wi h5,kq] at hd;rw[h0,wf,hd,inv_mul_cancel_left₀ h5.ne'];exact h3}
lemma qlm (z:ℝ) {Y:ℝ} (hY:0< Y) (j:ℤ) (hd:Y=(2:ℝ)^j)
  {a:ℕ} (ha:1<=a) :
  (((a:ℝ)/Y*jv j a:ℝ):ℂ)*q2h (-z*(a:ℝ)/Y)=∫ ξ:ℝ,q46 z ξ*(Y:ℂ)^(-(ξ:ℂ)*I)*(a:ℂ)^((ξ:ℂ)*I):=by
 have i:(0:ℝ)<(a:ℝ):=by exact_mod_cast ha
 have l:0<2*v4:=by positivity
 have o:wl (q1b z) volume:=q6n z
 have h0:wl (𝓕 (q1b z)) volume:=by{
have h1:=(q64 z).1
have hf:Continuous (𝓕 (q1b z)):=VectorFourier.fourierIntegral_continuous
 fi continuous_inner o
have he:wl (fun v:ℝ=>‖𝓕 (q1b z) v‖) volume:=by
 have h2:=h1.comp_mul_left' l.ne';have h3:=h2.const_mul (2*v4);refine h3.congr (qn fun v=>?_);dsimp[q46];rw[vn,norm_inv,ve,vb,wi l,mul_div_cancel_left₀ v l.ne',mul_inv_cancel_left₀ l.ne']
exact he.mono' hf.aestronglyMeasurable (qn fun _=>zo)}
 let u:ℝ:=q3 ((a:ℝ)/Y);have h6:qb u=(a:ℝ)/Y:=cl (nb i hY)
 have h9:q1b z u=(((a:ℝ)/Y*jv j a:ℝ):ℂ)*q2h (-z*(a:ℝ)/Y):=by{
unfold q1b jv;rw[qu (by omega:a≠0),h6]
have h5:u/q3 2=q3 (a:ℝ)/q3 2-(j:ℝ):=by
 dsimp[u]
 rw[l5 i.ne' hY.ne',hd,<-iv,
  xd (by norm_num:(0:ℝ)<2),sub_div,
  mul_div_cancel_right₀ (j:ℝ) (fb (by norm_num)).ne']
rw[h5,fe]}
 rw[<-h9,<-congrFun ((q9u z).fourierInv_fourier_eq o h0) u,q69]
 have h7:=Measure.integral_comp_mul_left
  (fun v:ℝ=>eC (v*u)*𝓕 (q1b z) v) (2*v4)⁻¹
 rw[inv_inv,wi l,Complex.real_smul] at h7;have h4:((2*v4:ℝ):ℂ)≠0:=by exact_mod_cast l.ne'
 have hb:(∫ ξ:ℝ,eC (ξ*u)*𝓕 (q1b z) ξ)=((2*v4:ℝ):ℂ)⁻¹*∫ ξ:ℝ,eC ((2*v4)⁻¹*ξ*u)*𝓕 (q1b z) ((2*v4)⁻¹*ξ):=by rw[h7,inv_mul_cancel_left₀ h4]
 rw[hb,<-wf];refine zq (qn fun ξ=>?_);dsimp[q46,eC]
 have h8:(Y:ℂ)^(-(ξ:ℂ)*I)*(a:ℂ)^((ξ:ℂ)*I)=wo (2*v4*I*(((2*v4)⁻¹*ξ*u:ℝ):ℂ)):=by{
rw[<-yt a,
 zs (by exact_mod_cast hY.ne'),
 zs (by exact_mod_cast i.ne'),
 ← kb,<-kg hY.le,<-kg i.le]
congr 1;dsimp[u];rw[l5 i.ne' hY.ne'];push_cast;field_simp [h4];ring}
 rw[w8 _ ((Y:ℂ)^_),h8,l8];ring
lemma q9y {x h k:ℕ} (hx:16<=x) (_hk:1<=k)
  {J:Finset ℕ} (_k1:J.card=3*k) (v:0< q27 x h k J)
  {j:ℤ} {Y:ℝ} (hY:0< Y) (u2:Y=(2:ℝ)^j)
  {Q:ℕ} (l:DirichletCharacter ℂ Q) (z t:ℝ)
  {j0:ℕ} {i:List ℕ}
  (he:(q0i J k).sort (·<=·)=j0 :: i)
  (k2:(1/8:ℝ)<=∑ p∈q02 x h j0,(1/(p:ℝ)))
  {dyadP:Finset ℕ}
  (hj:∀ p∈q02 x h j0,∃ P∈dyadP,P<=p/\p<2*P)
  (hl:∀ P1∈dyadP,∀ P2∈dyadP,P1≠P2->Disjoint ((q02 x h j0).filter (fun p=>P1<=p/\p<2*P1)) ((q02 x h j0).filter (fun p=>P2<=p/\p<2*P2))) :
  let S_P:ℕ->Finset ℕ:=fun P=>(q02 x h j0).filter (fun p=>P<=p/\p<2*P);let v_P:ℕ->ℕ->ℂ:=fun _ _=>(1:ℂ)
  ‖q34 (jx x h k J) (q27 x h k J) Y z (fun a=>(jv j a:ℂ)) Q l t‖<=∫ ξ:ℝ,‖(8:ℂ)*q46 z ξ‖*‖∑ P∈dyadP,q2l (S_P P) (v_P P) Q l (t+ξ)‖:=by
 intro S_P v_P;have o:((q0i J k).sort (·<=·)).Nodup:=Finset.sort_nodup _ _;rw[he,List.nodup_cons] at o;have h6:jx x h k J=((q02 x h j0) ×ˢ (q15 x h i)).image (fun p=>p.1*p.2):=by unfold jx;rw[he];rfl
 have ho:ko (fun p:ℕ × ℕ=>p.1*p.2)
    (((q02 x h j0) ×ˢ (q15 x h i):Finset (ℕ × ℕ)):Set (ℕ × ℕ)):=
  q9t (by omega) o.1 o.2
 have hf:q34 (jx x h k J) (q27 x h k J) Y z (fun a=>(jv j a:ℂ)) Q l t=((q27 x h k J:ℂ)⁻¹)*∫ ξ:ℝ,q46 z ξ*(Y:ℂ)^(-(ξ:ℂ)*I)*(∑ a∈jx x h k J,(a:ℂ)⁻¹*l (a:ZMod Q)*(a:ℂ)^(((t+ξ:ℝ):ℂ)*I)):=by{
unfold q34;have hv:(q27 x h k J:ℂ)≠0:=by exact_mod_cast v.ne'
have hw:(Y:ℂ)≠0:=by exact_mod_cast hY.ne'
have ja:∀ a∈jx x h k J,((Y*q27 x h k J:ℝ):ℂ)⁻¹*((jv j a:ℂ)*q2h (-z*(a:ℝ)/Y)*l (a:ZMod Q)*(a:ℂ)^((t:ℂ)*I))=(q27 x h k J:ℂ)⁻¹*∫ ξ:ℝ,q46 z ξ*(Y:ℂ)^(-(ξ:ℂ)*I)*((a:ℂ)⁻¹*l (a:ZMod Q)*(a:ℂ)^(((t+ξ:ℝ):ℂ)*I)):=by{
intro a ha;have h9:1<=a:=(q1v (by omega) (Finset.sort_nodup _ _) a ha).1
have h0:(0:ℝ)<(a:ℝ):=(by exact_mod_cast h9);have hd:(a:ℂ)≠0:=(by exact_mod_cast h0.ne');have jt:=qlm z hY j u2 h9
have j2:∀ ξ:ℝ,(a:ℂ)^((ξ:ℂ)*I)*(a:ℂ)^((t:ℂ)*I)=(a:ℂ)^(((t+ξ:ℝ):ℂ)*I):=fun ξ=>by
 rw[<-nl _ _ hd];congr 1;push_cast;ring
have js:((Y*q27 x h k J:ℝ):ℂ)⁻¹*((jv j a:ℂ)*q2h (-z*(a:ℝ)/Y)*l (a:ZMod Q)*(a:ℂ)^((t:ℂ)*I))=(q27 x h k J:ℂ)⁻¹*((((a:ℝ)/Y*jv j a:ℝ):ℂ)*q2h (-z*(a:ℝ)/Y))*((a:ℂ)⁻¹*l (a:ZMod Q)*(a:ℂ)^((t:ℂ)*I)):=(by push_cast;field_simp [hv,hw,hd]);rw[js,jt,w8,<-ck];refine qt ((q27 x h k J:ℂ)⁻¹*·) ?_;refine zq (qn fun ξ=>?_);dsimp only;rw[<-j2 ξ];ring}
rw[qd,q6 rfl ja,<-qd];refine qt ((q27 x h k J:ℂ)⁻¹*·) ?_;rw[<-q3w]
. refine zq (qn fun ξ=>by dsimp only;rw[qd])
. intro a ha
  have h9:1<=a:=(q1v (by omega) (Finset.sort_nodup _ _) a ha).1
  have h0:(0:ℝ)<(a:ℝ):=by exact_mod_cast h9
  have j1:Continuous (fun ξ:ℝ=>q46 z ξ*(Y:ℂ)^(-(ξ:ℂ)*I)*((a:ℂ)⁻¹*l (a:ZMod Q)*(a:ℂ)^(((t+ξ:ℝ):ℂ)*I))):=by{
have hg:Continuous (q46 z):=by
  unfold q46;exact ((VectorFourier.fourierIntegral_continuous fi continuous_inner (q6n z)).comp (continuous_id.div_const (2*v4))).const_mul _
have hy:Continuous (fun ξ:ℝ=>(Y:ℂ)^(-(ξ:ℂ)*I)):=by{
have : (fun ξ:ℝ=>(Y:ℂ)^(-(ξ:ℂ)*I))=fun (ξ:ℝ)=>wo (Complex.log (Y:ℂ)*(-(ξ:ℂ)*I)):=by
 funext ξ;exact zs (by exact_mod_cast hY.ne') _
rw[this];fun_prop}
have hz:Continuous (fun ξ:ℝ=>(a:ℂ)^(((t+ξ:ℝ):ℂ)*I)):=by{
have : (fun ξ:ℝ=>(a:ℂ)^(((t+ξ:ℝ):ℂ)*I))=fun (ξ:ℝ)=>wo (Complex.log (a:ℂ)*(((t+ξ:ℝ):ℂ)*I)):=by
 funext ξ;exact zs (by exact_mod_cast h0.ne') _
rw[this];fun_prop}
exact (hg.mul hy).mul ((continuous_const.mul continuous_const).mul hz)}
  refine (q64 z).1.mono' j1.aestronglyMeasurable
   (qn fun ξ=>?_)
  rw[vn,vn,vn,vn,c7 hY,
   yg (by omega:0< a)]
  simp only[neg_mul,mul_I_re,neg_re,ofReal_im,neg_zero,cj,wh,norm_inv,bh];have hi:(a:ℝ)⁻¹<=1:=inv_le_one_of_one_le₀ (by exact_mod_cast h9)
  have k0:‖l (a:ZMod Q)‖<=1:=l.norm_le_one _;have h1:(a:ℝ)⁻¹*‖l (a:ZMod Q)‖<=1:=(ql hi k0 (v7 _) wm).trans_eq (wh 1);exact cg (v7 _) h1}
 have ht:∀ ξ:ℝ,(∑ a∈jx x h k J,(a:ℂ)⁻¹*l (a:ZMod Q)*(a:ℂ)^(((t+ξ:ℝ):ℂ)*I))=(∑ P∈dyadP,q2l (S_P P) (v_P P) Q l (t+ξ))*(∑ b∈q15 x h i,(b:ℂ)⁻¹*l (b:ZMod Q)*(b:ℂ)^(((t+ξ:ℝ):ℂ)*I)):=by{
intro ξ;rw[h6,ba (fun x hx1 y hy1 h=>ho (zx.mpr hx1) (zx.mpr hy1) h),y4]
have h3 :(∑ p∈q02 x h j0,∑ b∈q15 x h i,((p*b:ℕ):ℂ)⁻¹*l ((p*b:ℕ):ZMod Q)*((p*b:ℕ):ℂ)^(((t+ξ:ℝ):ℂ)*I))=(∑ p∈q02 x h j0,(p:ℂ)⁻¹*l (p:ZMod Q)*(p:ℂ)^(((t+ξ:ℝ):ℂ)*I))*(∑ b∈q15 x h i,(b:ℂ)⁻¹*l (b:ZMod Q)*(b:ℂ)^(((t+ξ:ℝ):ℂ)*I)):=by
  rw[vj];refine q6 rfl fun p _=>?_;rw[qd];refine q6 rfl fun b _=>?_;rw[zj,mul_inv,zj,dd,<-yt,<-yt,n5 (qf p) (qf b),yt,yt];ring
rw[h3];congr 1
have ji:q02 x h j0=dyadP.biUnion S_P:=by{
ext p;simp only[S_P,w6,q4];constructor
. intro hp;obtain ⟨P,hP,h1,h2⟩:=hj p hp;exact ⟨P,hP,hp,h1,h2⟩
. rintro ⟨_,_,hp,_⟩;exact hp}
conv_lhs=>rw[ji]
rw[k3 (fun P1 h1 P2 h2 hne=>hl P1 h1 P2 h2 hne)];refine q6 rfl fun P _=>?_;unfold q2l v_P
refine q6 rfl fun p _=>by
  simp only[zf,z7];ring}
 have h8:q27 x h k J=(∑ p∈q02 x h j0,(1/(p:ℝ)))*(∑ b∈q15 x h i,(1/(b:ℝ))):=by
  have h1:=q99 (by omega:1<=x) (h:=h) (k:=k) J
  rw[<-h1,h6,ba (fun x hx1 y hy1 h=>ho (zx.mpr hx1) (zx.mpr hy1) h),y4,vj];refine q6 rfl fun p _=>?_;rw[qd];refine q6 rfl fun b _=>by simp only[de,zj,mul_inv]
 have h4:∀ ξ:ℝ,‖∑ b∈q15 x h i,(b:ℂ)⁻¹*l (b:ZMod Q)*(b:ℂ)^(((t+ξ:ℝ):ℂ)*I)‖<=8*q27 x h k J:=fun ξ=>by{
calc
  ‖∑ b∈q15 x h i,(b:ℂ)⁻¹*l (b:ZMod Q)*(b:ℂ)^(((t+ξ:ℝ):ℂ)*I)‖
   <= ∑ b∈q15 x h i,(1/(b:ℝ)):=by{
refine (zh _ _).trans (qc fun b hb=>?_);have up:1<=b:=(q1v (by omega) o.2 b hb).1
rw[vn,vn,norm_inv,bh,
 yg (by omega:0< b)]
simp only[mul_I_re,ofReal_im,neg_zero,cj,wh,de];exact cg (fl.mpr (qf b)) (l.norm_le_one _)}
  _ <=8*q27 x h k J:=by{
have v1:0<=∑ b∈q15 x h i,(1/(b:ℝ)):=
 qw fun _ _=>by positivity
rw[h8];nlinarith}}
 rw[hf,vn,norm_inv,ve,vb,wi v]
 calc
  (q27 x h k J)⁻¹*‖∫ ξ:ℝ,q46 z ξ*(Y:ℂ)^(-(ξ:ℂ)*I)*(∑ a∈jx x h k J,(a:ℂ)⁻¹*l (a:ZMod Q)*(a:ℂ)^(((t+ξ:ℝ):ℂ)*I))‖
    <= (q27 x h k J)⁻¹*∫ ξ:ℝ,‖q46 z ξ*(Y:ℂ)^(-(ξ:ℂ)*I)*(∑ a∈jx x h k J,(a:ℂ)⁻¹*l (a:ZMod Q)*(a:ℂ)^(((t+ξ:ℝ):ℂ)*I))‖:=q5 (gx _) (fl.mpr v.le)
  _ <=(q27 x h k J)⁻¹*∫ ξ:ℝ,(8*q27 x h k J)*(‖q46 z ξ‖*‖∑ P∈dyadP,q2l (S_P P) (v_P P) Q l (t+ξ)‖):=by{
refine q5 (rt (qn fun _=>v7 _) ?_ (qn fun ξ=>?_)) (fl.mpr v.le)
. have h7:Continuous (fun ξ:ℝ=>‖∑ P∈dyadP,q2l (S_P P) (v_P P) Q l (t+ξ)‖):=by
   have hn:Continuous (fun ξ:ℝ=>∑ P∈dyadP,q2l (S_P P) (v_P P) Q l (t+ξ)):=by{
refine q3y dyadP _ fun P _=>?_;unfold q2l;refine q3y (S_P P) _ fun p hp=>?_;have hm:(0:ℝ)<(p:ℝ):=(by exact_mod_cast (q1z (q4.mp hp).1).pos)
have uf:(fun ξ:ℝ=>(p:ℂ)^(((t+ξ:ℝ):ℂ)*I))=fun (ξ:ℝ)=>wo (Complex.log (p:ℂ)*(((t+ξ:ℝ):ℂ)*I)):=by
 funext ξ;exact zs (by exact_mod_cast hm.ne') _
refine Continuous.div_const (Continuous.mul continuous_const ?_) _;rw[uf];fun_prop}
   exact hn.norm
  have hu:∀ ξ:ℝ,‖∑ P∈dyadP,q2l (S_P P) (v_P P) Q l (t+ξ)‖<=(dyadP.card:ℝ)*2:=fun ξ=>by{
calc
 ‖∑ P∈dyadP,q2l (S_P P) (v_P P) Q l (t+ξ)‖
   <= ∑ P∈dyadP,(2:ℝ):=by{
refine (zh _ _).trans (qc fun P _=>?_)
by_cases u1:P=0
. subst u1
  have jb:S_P 0=∅:=by
   ext p;simp only[S_P,q4,Finset.notMem_empty,iff_false];intro h;omega
  simp[q2l,jb]
. exact (q85 (by omega:1<=P)
   (fun p hp=>(q4.mp hp).2)
   (fun p _=>by simp[v_P]) l (t+ξ)).trans (by norm_num)}
 _ = (dyadP.card:ℝ)*2:=by simp[qz]}
  exact (((q64 z).1.const_mul ((dyadP.card:ℝ)*2)).mono' ((q64 z).1.aestronglyMeasurable.mul h7.aestronglyMeasurable) (qn fun ξ=>by
    rw[Pi.mul_apply,lj (qs (v7 _) (v7 _))];have:=q5 (hu ξ) (v7 (q46 z ξ))
    linarith)).const_mul (8*q27 x h k J)
. dsimp only;rw[ht ξ,vn,vn,vn,c7 hY];simp only[neg_mul,mul_I_re,neg_re,ofReal_im,neg_zero,cj,wh]
  have:=q5 (h4 ξ)
   (qs (v7 (q46 z ξ)) (v7 (∑ P∈dyadP,q2l (S_P P) (v_P P) Q l (t+ξ))))
  linarith}
  _ = ∫ ξ:ℝ,‖(8:ℂ)*q46 z ξ‖*‖∑ P∈dyadP,q2l (S_P P) (v_P P) Q l (t+ξ)‖:=by{
rw[wf,<-w8,
  show (q27 x h k J)⁻¹*(8*q27 x h k J)=8 by field_simp [v.ne'],
  ← wf]
refine zq (qn fun ξ=>?_);dsimp only;rw[vn,t4];ring}
lemma qa5 {x h k:ℕ} (hx:1<=x) {J:Finset ℕ}
  (i:0< q27 x h k J) {j:ℤ} {Y:ℝ} (hY:0< Y) (h4:Y=(2:ℝ)^j)
  {Q:ℕ} (χ:DirichletCharacter ℂ Q) (ω t:ℝ) :
  ‖q34 (jx x h k J) (q27 x h k J) Y ω (fun a=>(jv j a:ℂ)) Q χ t‖<=4:=by
 unfold q34;rw[vn,norm_inv,ve,vb,wi (b9 hY i)]
 have l :‖∑ b∈jx x h k J,(jv j b:ℂ)*q2h (-ω*(b:ℝ)/Y)*χ (b:ZMod Q)*(b:ℂ)^((t:ℂ)*I)‖<=4*Y*q27 x h k J:=by{
calc
 ‖∑ b∈jx x h k J,_‖
   <= ∑ b∈jx x h k J,‖(jv j b:ℂ)*q2h (-ω*(b:ℝ)/Y)*χ (b:ZMod Q)*(b:ℂ)^((t:ℂ)*I)‖:=zh _ _
 _ <=∑ b∈jx x h k J,4*Y*(1/(b:ℝ)):=by{
refine qc fun b hb=>?_;have h5:1<=b:=(q1v hx (Finset.sort_nodup _ _) b hb).1;have o:(0:ℝ)<(b:ℝ):=(by exact_mod_cast h5)
rw[vn,vn,vn,qhx,wh,
 yg (by omega:0< b)]
simp only[mul_I_re,ofReal_im,neg_zero,cj,wh,ve,vb,vz (q1g j b)]
by_cases h0:jv j b=0
. rw[h0,zn];positivity
. have z:=q0v h0;have v:(b:ℝ)<=4*Y:=h4 ▸ z.2.2.le;have h1:jv j b*‖χ (b:ZMod Q)‖<=1:=(ql (q2s j b) (χ.norm_le_one _) (v7 _) wm).trans_eq (wh 1);have h2:(1:ℝ)<=4*Y*(1/(b:ℝ)):=(by rw[pw,lg o];exact v);exact h1.trans h2}
 _ = 4*Y*∑ b∈jx x h k J,(1/(b:ℝ)):=(qd _ _ _).symm
 _ = 4*Y*q27 x h k J:=by rw[q99 hx J]}
 calc
  (Y*q27 x h k J)⁻¹*‖∑ b∈jx x h k J,_‖
    <= (Y*q27 x h k J)⁻¹*(4*Y*q27 x h k J):=q5 l (fl.mpr (b9 hY i).le)
  _ = 4:=by field_simp [hY.ne',i.ne']
lemma q74 {x h k M N:ℕ} (hx:1<=x) (hh:1<=h)
  (_hM:1<=M) (_hN:1<=N) (J:Finset ℕ) (α β:ℕ->ℂ) (j:ℤ) (A0:ℝ) :
  let Y:ℝ:=(2:ℝ)^j;let L:ℝ:=q3 ((M*N:ℕ):ℝ);let Qtop:ℕ:=⌊((4*M*N+h:ℕ):ℝ)/Y⌋₊+1;let cV:ℂ:=((((q27 x h k J)^(-2:ℝ):ℝ)):ℂ)
  let copSum:ℂ:=cV*∑ a∈jx x h k J,∑ b∈jx x h k J,if qy a b then ∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q4z h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)
      else 0
  let sharedEnergy:ℂ:=cV*∑ a∈jx x h k J,∑ b∈jx x h k J,if ¬ qy a b then (jv j a:ℂ)*(jv j b:ℂ)*∑ q∈q9 1 Qtop,∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),if m*n+h=a*q/\r*s+h=b*q then α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s) else 0
      else 0
  let sharedMaj:ℂ:=cV*∑ a∈jx x h k J,∑ b∈jx x h k J,if ¬ qy a b then ∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q5f h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ)
      else 0
  q5c x h k J M N α β j A0=copSum+sharedEnergy-sharedMaj:=by
 intro Y L Qtop cV copSum sharedEnergy sharedMaj;have h5:0< Y:=by dsimp[Y];positivity
 have o:(q68 x h k J M N α β j:ℂ)=cV*∑ a∈jx x h k J,∑ b∈jx x h k J,∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*∑ q∈q9 1 Qtop,if m*n+h=a*q/\r*s+h=b*q then (1:ℂ) else 0:=by{
unfold q68 q8c;push_cast;refine qt (cV*·) ?_
have hd:∀ q∈q9 1 Qtop,(‖∑ a∈jx x h k J,∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),if m*n+h=a*q then (jv j a:ℂ)*α m*β n else 0‖:ℂ)^2=∑ a∈jx x h k J,∑ b∈jx x h k J,∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*if m*n+h=a*q/\r*s+h=b*q then (1:ℂ) else 0:=by{
intro q _;rw[<-Complex.mul_conj',map_sum];simp_rw[map_sum,vj,qd];refine q6 rfl fun a _=>?_;simp_rw[qo (s:=q8 N (2*N)) (t:=jx x h k J)];simp_rw[qo (s:=q8 M (2*M)) (t:=jx x h k J)];refine q6 rfl fun b _=>q6 rfl fun m _=>q6 rfl fun n _=>q6 rfl fun r _=>q6 rfl fun s _=>?_
by_cases h1:m*n+h=a*q <;> by_cases h2:r*s+h=b*q <;>
  simp[h1,h2,Complex.conj_ofReal] ; ring}
have h4:⌊(4*(M:ℝ)*(N:ℝ)+(h:ℝ))/(2:ℝ)^j⌋₊+1=Qtop:=by dsimp[Qtop,Y];push_cast;rfl
rw[h4,q6 rfl hd];simp_rw[qo (s:=q9 1 Qtop) (t:=jx x h k J)];refine q6 rfl fun a _=>q6 rfl fun b _=>?_;simp_rw[qo (s:=q9 1 Qtop) (t:=q8 M (2*M))];refine q6 rfl fun m _=>?_;simp_rw[qo (s:=q9 1 Qtop) (t:=q8 N (2*N))];refine q6 rfl fun n _=>?_;simp_rw[qo (s:=q9 1 Qtop) (t:=q8 M (2*M))];refine q6 rfl fun r _=>?_;simp_rw[qo (s:=q9 1 Qtop) (t:=q8 N (2*N))];refine q6 rfl fun s _=>?_;rw[<-qd]}
 have hf:∀ a∈jx x h k J,∀ b∈jx x h k J,qy a b->jv j a≠0->jv j b≠0->∀ m∈q8 M (2*M),∀ n∈q8 N (2*N),∀ r∈q8 M (2*M),∀ s∈q8 N (2*N),(∑ q∈q9 1 Qtop,if m*n+h=a*q/\r*s+h=b*q then (1:ℂ) else 0)=if (b*m*n:ℤ)-(a*r*s:ℤ)=(h:ℤ)*((a:ℤ)-(b:ℤ)) then 1 else 0:=by{
intro a ha b hb hcop ha0 hb0 m hm n hn r _ s _;have hi:1<=a:=(q1v hx (Finset.sort_nodup _ _) a ha).1;have hv:1<=b:=(q1v hx (Finset.sort_nodup _ _) b hb).1;have i:=q0v ha0;have he:=qek hi hv hcop (m:=m) (n:=n) (r:=r) (s:=s) (h:=h)
by_cases hdet:(b*m*n:ℤ)-(a*r*s:ℤ)=(h:ℤ)*((a:ℤ)-(b:ℤ))
. rw[v8 hdet];obtain ⟨q0,h9,ja⟩:=he.mpr hdet
  have h6:1<=q0:=by{
by_contra h0;have : q0=0:=by omega
rw[this,zk] at h9;omega}
  have h8:q0<=Qtop:=by{
have hy:m<=2*M:=(qr.mp hm).2;have j1:n<=2*N:=(qr.mp hn).2;have hz:m*n+h<=4*M*N+h:=(by nlinarith)
have jb:(q0:ℝ)<=((4*M*N+h:ℕ):ℝ)/Y:=by
  rw[wd h5];have h1:Y*(q0:ℝ)<=(a:ℝ)*(q0:ℝ):=q7 i.2.1.le (qf q0);have h2:(a:ℝ)*(q0:ℝ)=((m*n+h:ℕ):ℝ):=(by exact_mod_cast h9.symm);have h3:((m*n+h:ℕ):ℝ)<=((4*M*N+h:ℕ):ℝ):=(by exact_mod_cast hz);linarith
have k0:q0<=⌊((4*M*N+h:ℕ):ℝ)/Y⌋₊:=Nat.le_floor jb;dsimp[Qtop];omega}
  rw[yo q0]
  . exact v8 ⟨h9,ja⟩
  . intro q _ j2;rw[qu];rintro ⟨h1,_⟩;exact j2 (yc hi (h1.symm.trans h9))
  . intro hj;exact cy (qk.mpr ⟨h6,h8⟩) hj
. rw[qu hdet];refine qx fun q _=>?_;rw[qu];intro hq;exact hdet (he.mp ⟨q,hq⟩)}
 unfold q5c q71;rw[o]
 have l:∀ (F:ℕ->ℕ->ℂ),(∑ a∈jx x h k J,∑ b∈jx x h k J,F a b)=(∑ a∈jx x h k J,∑ b∈jx x h k J,if qy a b then F a b else 0)+(∑ a∈jx x h k J,∑ b∈jx x h k J,if ¬ qy a b then F a b else 0):=by
  intro F;simp_rw[<-zc];refine q6 rfl fun a _=>q6 rfl fun b _=>?_
  by_cases hc:qy a b <;> simp[hc]
 let FM (a b:ℕ):ℂ:=∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*q5f h A0 L Y ((b*m*n:ℤ)-(a*r*s:ℤ)) (a:ℤ) (b:ℤ);let FE (a b:ℕ):ℂ:=∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*∑ q∈q9 1 Qtop,if m*n+h=a*q/\r*s+h=b*q then (1:ℂ) else 0
 have v :cV*((∑ a∈jx x h k J,∑ b∈jx x h k J,if qy a b then FE a b else 0) - (∑ a∈jx x h k J,∑ b∈jx x h k J,if qy a b then FM a b else 0))=
    copSum:=by
  refine qt (cV*·) ?_;simp_rw[<-ym];refine q6 rfl fun a ha=>q6 rfl fun b hb=>?_
  by_cases hcop:qy a b
  {
rw[v8 hcop,v8 hcop,v8 hcop];dsimp only[FE,FM];simp_rw[<-ym];refine q6 rfl fun m hm=>q6 rfl fun n hn=>q6 rfl fun r hr=>q6 rfl fun s hs=>?_
by_cases ha0:jv j a=0
. simp[ha0]
. by_cases hb0:jv j b=0
  . simp[hb0]
  {
have i:=q0v ha0;have z:=q0v hb0;rw[hf a ha b hb hcop ha0 hb0 m hm n hn r hr s hs,<-u7];refine qt _ ?_
have js:=q89 hh h5 (A0:=A0) (L:=L)
 (t:=(b*m*n:ℤ)-(a*r*s:ℤ)) (a:=(a:ℤ)) (b:=(b:ℤ))
 (by exact_mod_cast i.2.1.le) (by exact_mod_cast i.2.2.le)
 (by exact_mod_cast z.2.1.le) (by exact_mod_cast z.2.2.le)
exact (r4 js.symm).symm}}
  . simp[hcop]
 have hl :cV*(∑ a∈jx x h k J,∑ b∈jx x h k J,if ¬ qy a b then FE a b else 0)=
    sharedEnergy:=by
  dsimp only[sharedEnergy];refine qt (cV*·) (q6 rfl fun a _=>q6 rfl fun b _=>?_)
  by_cases hcop:¬ qy a b
  {
rw[v8 hcop,v8 hcop];dsimp only[FE]
have hg :(∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),(jv j a:ℂ)*(jv j b:ℂ)*α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s)*∑ q∈q9 1 Qtop,if m*n+h=a*q/\r*s+h=b*q then (1:ℂ) else 0)=(jv j a:ℂ)*(jv j b:ℂ)*∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),∑ r∈q8 M (2*M),∑ s∈q8 N (2*N),∑ q∈q9 1 Qtop,if m*n+h=a*q/\r*s+h=b*q then α m*starRingEnd ℂ (α r)*β n*starRingEnd ℂ (β s) else 0:=by{
simp_rw[qd]
refine q6 rfl fun m _=>q6 rfl fun n _=>q6 rfl fun r _=>q6 rfl fun s _=>
  q6 rfl fun q _=>by split_ifs <;> ring}
rw[hg];refine qt ((jv j a:ℂ)*(jv j b:ℂ)*·) ?_;simp_rw[qo (s:=q8 N (2*N)) (t:=q9 1 Qtop)];simp_rw[qo (s:=q8 M (2*M)) (t:=q9 1 Qtop)];simp_rw[qo (s:=q8 N (2*N)) (t:=q9 1 Qtop)];simp_rw[qo (s:=q8 M (2*M)) (t:=q9 1 Qtop)]}
  . simp[hcop]
 have ho :cV*(∑ a∈jx x h k J,∑ b∈jx x h k J,if ¬ qy a b then FM a b else 0)=
    sharedMaj:=rfl
 change cV*(∑ a∈jx x h k J,∑ b∈jx x h k J,FE a b) - cV*(∑ a∈jx x h k J,∑ b∈jx x h k J,FM a b)=_;rw[l FE,l FM];have ji:∀ (c A1 A2 B1 B2:ℂ),c*(A1+A2)-c*(B1+B2)=c*(A1-B1)+c*A2-c*B2:=by intro c A1 A2 B1 B2;ring
 rw[ji,v,hl,ho]
def q3p:ContDiffBump (3/2:ℝ):=
 ⟨3/2,5/2,by norm_num,by norm_num⟩
lemma qda {y:ℝ} (i:0<=y) (l:y<=3):q3p y=1:=by
 apply q3p.one_of_mem_closedBall;dsimp[q3p];rw[eh,Real.dist_eq,d5];constructor <;> linarith
lemma qbe {y:ℝ} (i:y ∉ wg (-1:ℝ) 4):q3p y=0:=by
 apply q3p.zero_of_le_dist;dsimp[q3p];rw[Real.dist_eq];rw[l7,not_and_or,n9,n9] at i
 rcases i with h1 | h2
 . rw[abs_of_neg (by linarith)];linarith
 . rw[wi (by linarith)];linarith
def q1u (α y:ℝ):ℂ:=(q3p y:ℂ)*eC (α*qb y)
lemma q5n (α:ℝ) {y:ℝ} (i:y ∉ wg (-1:ℝ) 4) :q1u α y=0:=by simp[q1u,qbe i]
lemma qaq (α:ℝ) (n:ℕ∞):ContDiff ℝ n (q1u α):=by{
have i:ContDiff ℝ n (fun y:ℝ=>(q3p y:ℂ)):=Complex.ofRealCLM.contDiff.comp (q3p.contDiff (n:=n))
have l:ContDiff ℝ n (fun y:ℝ=>eC (α*qb y)):=by
 have heq:(fun y:ℝ=>eC (α*qb y))=fun y:ℝ=>wo (((2*v4*α:ℝ):ℂ)*I*wo (y:ℂ)):=by
  funext y;unfold eC;rw[<-pk];push_cast;congr 1;ring
 rw[heq];exact Complex.contDiff_exp.comp (contDiff_const.mul (Complex.contDiff_exp.comp Complex.ofRealCLM.contDiff))
exact i.mul l}
private lemma qg4 (k:ℕ) :∃ a:ℕ->ℕ,∀ (α y:ℝ),iteratedDeriv k (fun z:ℝ=>eC (α*qb z)) y=(∑ r∈qi (k+1),(a r:ℂ)*(((2*v4*α:ℝ):ℂ)*I*(qb y:ℂ))^r)*eC (α*qb y):=by{
induction k with
| zero=>
 refine ⟨fun _=>1,fun α y=>?_⟩;simp[iteratedDeriv_zero]
| succ k ih=>
 obtain ⟨a,ha⟩:=ih;let a':ℕ->ℕ:=fun r=>(if r<=k then r*a r else 0)+(if r=0 then 0 else a (r-1));refine ⟨a',fun α y=>?_⟩;have h8:iteratedDeriv k (fun z:ℝ=>eC (α*qb z))=fun z:ℝ=>(∑ r∈qi (k+1),(a r:ℂ)*(((2*v4*α:ℝ):ℂ)*I*(qb z:ℂ))^r)*eC (α*qb z):=funext fun z=>ha α z;rw[iteratedDeriv_succ,h8];let i:ℂ:=((2*v4*α:ℝ):ℂ)*I
 have l:∀ z:ℝ,HasDerivAt (fun x:ℝ=>(qb x:ℂ)) (qb z:ℂ) z:=fun z=>by{
have : (fun x:ℝ=>(qb x:ℂ))=fun x:ℝ=>wo (x:ℂ):=by
 funext x;exact pk x
rw[this];simpa[pk] using (Complex.ofRealCLM.hasDerivAt (x:=z)).cexp}
 have h6:HasDerivAt (fun z:ℝ=>eC (α*qb z)) ((i*(qb y:ℂ))*eC (α*qb y)) y:=by{
have heq:(fun z:ℝ=>eC (α*qb z))=fun z:ℝ=>wo (i*(qb z:ℂ)):=by
 funext z;unfold eC;dsimp[i];push_cast;congr 1;ring
rw[heq,congrFun heq y];have h1:=((l y).const_mul i).cexp;rw[wy (i*(qb y:ℂ)) (wo (i*(qb y:ℂ)))];exact h1}
 have v:HasDerivAt
   (fun z:ℝ=>∑ r∈qi (k+1),(a r:ℂ)*(i*(qb z:ℂ))^r)
   (∑ r∈qi (k+1),(a r:ℂ)*(r:ℂ)*(i*(qb y:ℂ))^r) y:=by
  have h4:∀ r∈qi (k+1),HasDerivAt (fun z:ℝ=>(a r:ℂ)*(i*(qb z:ℂ))^r)
     ((a r:ℂ)*(r:ℂ)*(i*(qb y:ℂ))^r) y:=fun r _=>by
   have h1:=((l y).const_mul i).pow r;have h2:=h1.const_mul (a r:ℂ)
   cases r with
   | zero=>simp at h2 ⊢;exact h2
   | succ r=>
    convert h2 using 1
    simp only[pow_succ,rm];ring
  simpa using HasDerivAt.fun_sum h4
 have h3:=v.mul h6;have o:(fun z:ℝ=>(∑ r∈qi (k+1),(a r:ℂ)*(i*(qb z:ℂ))^r)*eC (α*qb z))=(fun z:ℝ=>∑ r∈qi (k+1),(a r:ℂ)*(i*(qb z:ℂ))^r)*(fun z:ℝ=>eC (α*qb z)):=rfl;rw[o,h3.deriv]
 have h7 :(∑ r∈qi (k+1),(a r:ℂ)*(r:ℂ)*(i*(qb y:ℂ))^r)*eC (α*qb y)+(∑ r∈qi (k+1),(a r:ℂ)*(i*(qb y:ℂ))^r)*(i*(qb y:ℂ)*eC (α*qb y))=(∑ r∈qi (k+2),(a' r:ℂ)*(i*(qb y:ℂ))^r)*eC (α*qb y):=by{
set u:ℂ:=i*(qb y:ℂ)
have h1:(∑ r∈qi (k+1),(a r:ℂ)*u^r)*(u*eC (α*qb y))=(∑ r∈qi (k+1),(a r:ℂ)*u^(r+1))*eC (α*qb y):=by
 rw[<-w8,vj];congr 1;refine q6 rfl fun r _=>by rw[pow_succ];ring
rw[h1,<-lk];congr 1
have h0:(∑ r∈qi (k+1),(a r:ℂ)*u^(r+1))=∑ r∈qi (k+2),(if r=0 then (0:ℂ) else (a (r-1):ℂ))*u^r:=by
 conv_rhs=>rw[jd]
 simp
have h9:(∑ r∈qi (k+1),(a r:ℂ)*(r:ℂ)*u^r)=∑ r∈qi (k+2),(if r<=k then (r:ℂ)*(a r:ℂ) else 0)*u^r:=by
 conv_rhs=>rw[nh,qu (by omega:¬ (k+1<=k)),zn,dk]
 refine q6 rfl fun r hr=>?_;rw[v8 (by have:=vv.mp hr;omega)];ring
rw[h9,h0,<-zc];refine q6 rfl fun r _=>?_;dsimp[a'];rw[li]
split_ifs <;> simp ; ring}
 exact h7}
private lemma qdz {f g:ℝ->ℂ}
  (hf:ContDiff ℝ (⊤:ℕ∞) f) (hg:ContDiff ℝ (⊤:ℕ∞) g) (n:ℕ) :
  ∀ x:ℝ,iteratedDeriv n (fun y=>f y*g y) x=∑ k∈qi (n+1),(n.choose k:ℂ)*iteratedDeriv k f x*iteratedDeriv (n-k) g x:=by
 induction n with
 | zero=>
  intro x;simp[iteratedDeriv_zero]
 | succ n ih=>
  intro x
  have z:iteratedDeriv n (fun y=>f y*g y)=fun y=>∑ k∈qi (n+1),(n.choose k:ℂ)*iteratedDeriv k f y*iteratedDeriv (n-k) g y:=
    funext ih
  rw[iteratedDeriv_succ,z]
  have h3:∀ k:ℕ,HasDerivAt (iteratedDeriv k f) (iteratedDeriv (k+1) f x) x:=fun k=>by
    have hd:DifferentiableAt ℝ (iteratedDeriv k f) x:=(hf.differentiable_iteratedDeriv k (WithTop.coe_lt_coe.mpr (ENat.natCast_lt_top k))).differentiableAt;simpa only [<-iteratedDeriv_succ] using hd.hasDerivAt
  have h4:∀ k:ℕ,HasDerivAt (iteratedDeriv k g) (iteratedDeriv (k+1) g x) x:=fun k=>by
    have hd:DifferentiableAt ℝ (iteratedDeriv k g) x:=(hg.differentiable_iteratedDeriv k (WithTop.coe_lt_coe.mpr (ENat.natCast_lt_top k))).differentiableAt;simpa only [<-iteratedDeriv_succ] using hd.hasDerivAt
  have i:HasDerivAt
     (fun y=>∑ k∈qi (n+1),(n.choose k:ℂ)*iteratedDeriv k f y*iteratedDeriv (n-k) g y)
     (∑ k∈qi (n+1),((n.choose k:ℂ)*iteratedDeriv (k+1) f x*iteratedDeriv (n-k) g x+(n.choose k:ℂ)*iteratedDeriv k f x*iteratedDeriv (n-k+1) g x)) x:=by
    have v:∀ k∈qi (n+1),HasDerivAt (fun y=>(n.choose k:ℂ)*iteratedDeriv k f y*iteratedDeriv (n-k) g y)
      ((n.choose k:ℂ)*iteratedDeriv (k+1) f x*iteratedDeriv (n-k) g x+(n.choose k:ℂ)*iteratedDeriv k f x*iteratedDeriv (n-k+1) g x) x:=fun k _=>by
     have h1:=((h3 k).const_mul (n.choose k:ℂ)).mul (h4 (n-k))
     convert h1 using 1
    simpa using HasDerivAt.fun_sum v
  rw[i.deriv,zc]
  have hA:(∑ k∈qi (n+1),(n.choose k:ℂ)*iteratedDeriv (k+1) f x*iteratedDeriv (n-k) g x)=∑ k∈qi (n+2),(if k=0 then (0:ℂ) else (n.choose (k-1):ℂ))*iteratedDeriv k f x*iteratedDeriv (n+1-k) g x:=by{
conv_rhs=>rw[jd,v8 rfl,zn,zn,dk]
refine q6 rfl fun k _=>?_;rw[qu (xb k),rm,jr]}
  have hB:(∑ k∈qi (n+1),(n.choose k:ℂ)*iteratedDeriv k f x*iteratedDeriv (n-k+1) g x)=∑ k∈qi (n+2),(if k<=n then (n.choose k:ℂ) else 0)*iteratedDeriv k f x*iteratedDeriv (n+1-k) g x:=by{
conv_rhs=>rw[nh,qu (by omega:¬ (n+1<=n)),zn,zn,dk]
refine q6 rfl fun k hk=>?_;have o:k<=n:=(by have:=vv.mp hk;omega);rw[v8 o,show n+1-k=n-k+1 by omega]}
  rw[hA,hB,<-zc];refine q6 rfl fun k hk=>?_;have h5:k<=n+1:=by have:=vv.mp hk;omega
  by_cases l:k=0
  . subst l;simp
  {
by_cases o:k<=n
. rw[qu l,v8 o];obtain ⟨m,rfl⟩:=o7 l;rw[Nat.succ_sub_one,show (n+1).choose m.succ=n.choose m+n.choose m.succ from Nat.choose_succ_succ n m,li];ring
. have h0:k=n+1:=(by omega);subst h0;simp}
def q3g (α τ:ℝ):ℂ:=((2*v4:ℝ):ℂ)⁻¹*𝓕 (q1u α) (τ/(2*v4))
lemma qg3 (k:ℕ) :∃ C:ℝ,0<=C/\∀ α τ:ℝ,‖q3g α τ‖<=C*(1+|α|)^k*(1+|τ|)^(-(k:ℝ)):=by{
have o:ContDiff ℝ (⊤:ℕ∞) (fun y:ℝ=>(q3p y:ℂ)):=Complex.ofRealCLM.contDiff.comp (q3p.contDiff (n:=(⊤:ℕ∞)))
have h0:∀ r:ℕ,∃ B:ℝ,0<=B/\∀ y∈wg (-1:ℝ) 4,‖iteratedDeriv r (fun z:ℝ=>(q3p z:ℂ)) y‖<=B:=fun r=>by
 have hc:ContinuousOn (iteratedDeriv r (fun z:ℝ=>(q3p z:ℂ))) (wg (-1:ℝ) 4):=
  (o.continuous_iteratedDeriv r (by simp)).continuousOn
 obtain ⟨B,hB⟩:=isCompact_Icc.exists_bound_of_continuousOn hc;exact ⟨max B 0,vf _ _,fun y hy=>(hB y hy).trans (vk _ _)⟩
choose Br hBr_nn hBr_le using h0
have v:∀ m:ℕ,∃ E:ℝ,0<=E/\∀ (α:ℝ),∀ y∈wg (-1:ℝ) 4,‖iteratedDeriv m (fun z:ℝ=>eC (α*qb z)) y‖<=E*(1+|α|)^m:=fun m=>by{
obtain ⟨a,ha⟩:=qg4 m;let Em:ℝ:=∑ r∈qi (m+1),(a r:ℝ)*(400:ℝ)^r;refine ⟨Em,qw fun _ _=>by positivity,fun α y hy=>?_⟩
rw[ha α y,vn,qc4,wh]
have j2:qb y<=55:=by
 have j0:qb 4<=55:=by
   have h1:qb 1<2.72:=(by linarith [bn]);have h2:qb 4=(qb 1)^4:=(by rw[<-gd];norm_num);rw[h2];have h3:(qb 1)^4<=(2.72:ℝ)^4:=qp (z1 1).le h1.le 4;linarith [show (2.72:ℝ)^4<=55 by norm_num]
 exact (w9.mpr hy.2).trans j0
have hu:‖((2*v4*α:ℝ):ℂ)*I*(qb y:ℂ)‖<=400*(1+|α|):=by
 rw[vn,vn,ok,wh,ve,ve,vb,vb,wi (z1 y),gk,gk,
   wi (by norm_num:(0:ℝ)<2),wi xj]
 have k1:v4<3.2:=(by linarith [Real.pi_lt_d2]);have hw:2*v4*qb y<=400:=(by nlinarith [z1 y]);have ho:2*v4*|α| * qb y=(2*v4*qb y)*|α|:=(by ring);rw[ho];nlinarith [z9 α]
calc
 ‖∑ r∈qi (m+1),(a r:ℂ)*(((2*v4*α:ℝ):ℂ)*I*(qb y:ℂ))^r‖
    <= ∑ r∈qi (m+1),(a r:ℝ)*(400*(1+|α|))^r:=by{
refine (zh _ _).trans (qc fun r _=>?_);rw[vn,bh,sc];exact q5 (qp (v7 _) hu r) (qf _)}
 _ <=∑ r∈qi (m+1),((a r:ℝ)*(400:ℝ)^r)*(1+|α|)^m:=by{
refine qc fun r hr=>?_;have jb:r<=m:=(by have:=vv.mp hr;omega);rw[b6,<-w8]
exact q5
 (gg (by linarith [z9 α]) jb) (by positivity)}
 _ = Em*(1+|α|)^m:=(vj _ _ _).symm}
choose Em hEm_nn hEm_le using v
let C_deriv:ℝ:=∑ r∈qi (k+1),(k.choose r:ℝ)*Br r*Em (k-r);have ht:0<=C_deriv:=qw fun r _=>qs (qs (qf _) (hBr_nn r)) (hEm_nn _);let C_tot:ℝ:=(2*v4)⁻¹*(4*v4)^k*(5+((2*v4)^k)⁻¹*(5*C_deriv));refine ⟨C_tot,by positivity,fun α τ=>?_⟩
have h9:ContDiff ℝ (⊤:ℕ∞) (q1u α):=qaq α (⊤:ℕ∞)
have h8:ContDiff ℝ (⊤:ℕ∞) (fun y:ℝ=>eC (α*qb y)):=by
 have heq:(fun y:ℝ=>eC (α*qb y))=fun y:ℝ=>wo (((2*v4*α:ℝ):ℂ)*I*wo (y:ℂ)):=by
  funext y;unfold eC;rw[<-pk];push_cast;congr 1;ring
 rw[heq];exact Complex.contDiff_exp.comp (contDiff_const.mul (Complex.contDiff_exp.comp Complex.ofRealCLM.contDiff))
have i:∀ m:ℕ,wl (iteratedDeriv m (q1u α)) volume:=fun m=>q3k (h9.of_le (WithTop.coe_le_coe.mpr le_top))
  (fun y hy=>q5n α hy) m zo
have hb:(∫ y:ℝ,‖q1u α y‖)<=5:=by{
have heq:(∫ y:ℝ,‖q1u α y‖)=∫ y in wg (-1:ℝ) 4,‖q1u α y‖:=by
 rw[<-MeasureTheory.integral_indicator measurableSet_Icc];refine zq (qn fun y=>?_)
 by_cases hy:y∈wg (-1:ℝ) 4
 . rw[Set.indicator_of_mem hy]
 . rw[Set.indicator_of_notMem hy];dsimp only;rw[q5n α hy,gr]
rw[heq]
calc
 (∫ y in wg (-1:ℝ) 4,‖q1u α y‖)
    <= ∫ _y in wg (-1:ℝ) 4,(1:ℝ):=by{
refine bm (i 0 |>.norm.integrableOn)
 (continuousOn_const.integrableOn_compact isCompact_Icc) measurableSet_Icc fun y _=>?_
unfold q1u;rw[vn,qc4,wh,ve,vb,vz q3p.nonneg];exact q3p.le_one}
 _ = 5:=by rw[setIntegral_const,kq,Real.volume_real_Icc_of_le (by norm_num)];norm_num}
have hd:(∫ y:ℝ,‖iteratedDeriv k (q1u α) y‖)<=5*C_deriv*(1+|α|)^k:=by{
have h5:∀ y,y ∉ wg (-1:ℝ) 4->iteratedDeriv k (q1u α) y=0:=fun y hy=>by
 have hf:IsOpen (wg (-1:ℝ) 4)ᶜ:=isClosed_Icc.isOpen_compl;have j1:q1u α =ᶠ[𝓝 y] 0:=Filter.eventually_of_mem (hf.mem_nhds hy) fun z hz=>q5n α hz;rw[Filter.EventuallyEq.iteratedDeriv_eq k j1,iteratedDeriv_const_zero]
have heq:(∫ y:ℝ,‖iteratedDeriv k (q1u α) y‖)=∫ y in wg (-1:ℝ) 4,‖iteratedDeriv k (q1u α) y‖:=by
 rw[<-MeasureTheory.integral_indicator measurableSet_Icc];refine zq (qn fun y=>?_)
 by_cases hy:y∈wg (-1:ℝ) 4
 . rw[Set.indicator_of_mem hy]
 . rw[Set.indicator_of_notMem hy];dsimp only;rw[h5 y hy,gr]
rw[heq]
calc
 (∫ y in wg (-1:ℝ) 4,‖iteratedDeriv k (q1u α) y‖)
    <= ∫ _y in wg (-1:ℝ) 4,(C_deriv*(1+|α|)^k):=by{
refine bm (i k).norm.integrableOn
 (continuousOn_const.integrableOn_compact isCompact_Icc) measurableSet_Icc fun y hy=>?_
have hm:=qdz o h8 k y;change ‖iteratedDeriv k (fun z=>(q3p z:ℂ)*eC (α*qb z)) y‖<=_;rw[hm]
calc
 ‖∑ r∈qi (k+1),(k.choose r:ℂ)*iteratedDeriv r (fun z:ℝ=>(q3p z:ℂ)) y*iteratedDeriv (k-r) (fun z:ℝ=>eC (α*qb z)) y‖
  <= ∑ r∈qi (k+1),((k.choose r:ℝ)*Br r*Em (k-r))*(1+|α|)^k:=by{
refine (zh _ _).trans (qc fun r hr=>?_);have k2:r<=k:=(by have:=vv.mp hr;omega);rw[vn,vn,bh];have h1:=ql (hBr_le r y hy) (hEm_le (k-r) α y hy) (v7 _) (hBr_nn r);have h2:=q5 h1 (qf (k.choose r))
have h3:(1+|α|)^(k-r)<=(1+|α|)^k:=
 gg (by linarith [z9 α]) (Nat.sub_le k r)
have h4:(k.choose r:ℝ)*(Br r*(Em (k-r)*(1+|α|)^(k-r)))<=((k.choose r:ℝ)*Br r*Em (k-r))*(1+|α|)^k:=by
 rw[show (k.choose r:ℝ)*(Br r*(Em (k-r)*(1+|α|)^(k-r)))=
   ((k.choose r:ℝ)*Br r*Em (k-r))*(1+|α|)^(k-r) by ring]
 exact q5 h3
  (qs (qs (qf _) (hBr_nn r)) (hEm_nn _))
rw[w8];exact h2.trans h4}
 _ = C_deriv*(1+|α|)^k:=(vj _ _ _).symm}
 _ = 5*C_deriv*(1+|α|)^k:=by{
rw[setIntegral_const,kq,Real.volume_real_Icc_of_le (by norm_num)];ring}}
set ξ:ℝ:=τ/(2*v4);have hj:=q6g (n:=k) h9 i ξ;have hv:(1:ℝ)<=(1+|α|)^k:=gi (by linarith [z9 α])
have hi:(∫ y:ℝ,‖q1u α y‖)+((2*v4)^k)⁻¹*(∫ y:ℝ,‖iteratedDeriv k (q1u α) y‖)<=(5+((2*v4)^k)⁻¹*(5*C_deriv))*(1+|α|)^k:=by
 have h1:(∫ y:ℝ,‖q1u α y‖)<=5*(1+|α|)^k:=hb.trans (by linarith)
 have h2:((2*v4)^k)⁻¹*(∫ y:ℝ,‖iteratedDeriv k (q1u α) y‖)<=((2*v4)^k)⁻¹*(5*C_deriv)*(1+|α|)^k:=by
  rw[w8];exact q5 hd (by positivity)
 linarith
have h6:(1+|τ|)^k<=(4*v4)^k*(1+|ξ|^k):=by{
have hg:(1:ℝ)<=2*v4:=by linarith [Real.pi_gt_three]
have l:(0:ℝ)<2*v4:=by positivity
have h7:|τ| = (2*v4)*|ξ|:=by dsimp[ξ];rw[fu,wi l,mul_div_cancel₀ _ l.ne']
have hl:1+|τ|<=(2*v4)*(1+|ξ|):=by rw[h7];nlinarith
have he:(1+|ξ|)^k<=(2:ℝ)^k*(1+|ξ|^k):=by{
by_cases ja:|ξ|<=1
. calc
   (1+|ξ|)^k<=(1+1)^k:=qp (by positivity) (by linarith) k
   _ = (2:ℝ)^k*1:=by ring
   _ <=(2:ℝ)^k*(1+|ξ|^k):=
     q5 (by linarith [gj (z9 ξ) k]) (by positivity)
. push Not at ja
  calc
   (1+|ξ|)^k<=(|ξ|+|ξ|)^k:=qp (by positivity) (by linarith) k
   _ = (2:ℝ)^k*|ξ|^k:=by rw[<-two_mul,b6]
   _ <=(2:ℝ)^k*(1+|ξ|^k):=q5 (by linarith) (by positivity)}
calc
 (1+|τ|)^k<=((2*v4)*(1+|ξ|))^k:=qp (by positivity) hl k
 _ = (2*v4)^k*(1+|ξ|)^k:=b6 _ _ k
 _ <=(2*v4)^k*((2:ℝ)^k*(1+|ξ|^k)):=q5 he (by positivity)
 _ = (4*v4)^k*(1+|ξ|^k):=by rw[<-w8,<-b6];congr 2;ring}
have hn:0<(1+|τ|)^k:=by positivity
unfold q3g
rw[vn,norm_inv,ve,vb,wi (by positivity:0<2*v4),
 z8 (by positivity),qq,<-z7,
 wd hn]
calc
 (2*v4)⁻¹*‖𝓕 (q1u α) ξ‖*(1+|τ|)^k
    <= (2*v4)⁻¹*‖𝓕 (q1u α) ξ‖*((4*v4)^k*(1+|ξ|^k)):=
     q5 h6 (by positivity)
 _ = (2*v4)⁻¹*(4*v4)^k*((1+|ξ|^k)*‖𝓕 (q1u α) ξ‖):=by ring
 _ <=(2*v4)⁻¹*(4*v4)^k*((5+((2*v4)^k)⁻¹*(5*C_deriv))*(1+|α|)^k):=
     q5 (hj.trans hi) (by positivity)
 _ = C_tot*(1+|α|)^k:=by dsimp[C_tot];ring}
lemma qgj (α:ℝ) {U:ℝ} (hU1:1<=U) (he:U<=16) :eC (α*U)=∫ τ:ℝ,q3g α τ*(U:ℂ)^((τ:ℂ)*I):=by{
have i:0< U:=by linarith
have o:0<2*v4:=by positivity
have z:wl (q1u α) volume:=q3k
  ((qaq α (⊤:ℕ∞)).of_le (WithTop.coe_le_coe.mpr le_top))
  (fun y hy=>q5n α hy) 0 zo
obtain ⟨C2,hg,h9⟩:=qg3 2
have l:Continuous (𝓕 (q1u α)):=VectorFourier.fourierIntegral_continuous
 fi continuous_inner z
have h0:wl (𝓕 (q1u α)) volume:=by{
have hj:wl (fun v:ℝ=>‖q3g α (2*v4*v)‖) volume:=by{
have hf:wl (fun v:ℝ=>(C2*(1+|α|)^2)*(1+|2*v4*v|)^(-(2:ℝ))) volume:=((q2g (n:=2) zo).comp_mul_left' o.ne').const_mul _
have hc:Continuous (fun v:ℝ=>‖q3g α (2*v4*v)‖):=by
 unfold q3g;exact (((l.comp ((continuous_const.mul continuous_id).div_const (2*v4))).const_mul _)).norm
exact hf.mono' hc.aestronglyMeasurable (qn fun v=>by
 rw[lj (v7 _)];exact h9 α (2*v4*v))}
have ha:wl (fun v:ℝ=>‖𝓕 (q1u α) v‖) volume:=by
 refine (hj.const_mul (2*v4)).congr (qn fun v=>?_);dsimp only[q3g];rw[vn,norm_inv,ve,vb,wi o,mul_div_cancel_left₀ v o.ne',mul_inv_cancel_left₀ o.ne']
exact ha.mono' l.aestronglyMeasurable (qn fun _=>zo)}
let y:ℝ:=q3 U;have hl:0<=y:=w7 hU1
have hm:y<=3:=by{
have h6:q3 16<=3:=by
 have hi:(16:ℝ)<=qb 3:=by
  have h1:(2.7:ℝ)<=qb 1:=(by linarith [Real.exp_one_gt_d9]);have h2:qb 3=(qb 1)^3:=(by rw[<-gd];norm_num);rw[h2];have h3:(2.7:ℝ)^3<=(qb 1)^3:=qp (by norm_num) h1 3
  linarith [show (16:ℝ)<=(2.7:ℝ)^3 by norm_num]
 rw[<-cm 3];exact we (by norm_num) hi
exact (we i he).trans h6}
have hb:q1u α y=eC (α*U):=by
 unfold q1u;rw[qda hl hm,cl i,gl,zf]
have h5:Continuous (q1u α):=(qaq α (⊤:ℕ∞)).continuous;rw[<-hb,<-congrFun (h5.fourierInv_fourier_eq z h0) y,q69]
have h7:=Measure.integral_comp_mul_left
 (fun v:ℝ=>eC (v*y)*𝓕 (q1u α) v) (2*v4)⁻¹
rw[inv_inv,wi o,Complex.real_smul] at h7;have h4:((2*v4:ℝ):ℂ)≠0:=by exact_mod_cast o.ne'
have hd:(∫ ξ:ℝ,eC (ξ*y)*𝓕 (q1u α) ξ)=((2*v4:ℝ):ℂ)⁻¹*∫ τ:ℝ,eC ((2*v4)⁻¹*τ*y)*𝓕 (q1u α) ((2*v4)⁻¹*τ):=by rw[h7,inv_mul_cancel_left₀ h4]
rw[hd,<-wf];refine zq (qn fun τ=>?_);dsimp[q3g,eC]
have h8:(U:ℂ)^((τ:ℂ)*I)=wo (2*v4*I*(((2*v4)⁻¹*τ*y:ℝ):ℂ)):=by
 rw[zs (by exact_mod_cast i.ne'),<-kg i.le]
 congr 1;dsimp[y];push_cast;field_simp [h4]
rw[h8,l8];ring}
def q45 (r_xh ω t u:ℝ):ℂ:=∫ lam:ℝ,𝓕 q39 (lam+ω)*q3g (lam*r_xh) t*q3g (-(lam*r_xh)) (u-t)
private lemma qcq (k:ℕ) (K_h:ℝ) (hp:0<=K_h) :∃ C:ℝ,0<=C/\∀ (r_xh:ℝ),|r_xh|<=K_h->∀ (lam ω τ:ℝ),‖q3g (lam*r_xh) τ‖<=C*(1+|lam+ω|)^k*(1+|τ| / (1+|ω|))^(-(k:ℝ)):=by{
obtain ⟨C0,hC0_nn,h7⟩:=qg3 0;obtain ⟨Ck,h4,h8⟩:=qg3 k;let C1:ℝ:=max (C0*(2:ℝ)^k) (Ck*(2*(1+K_h))^k);refine ⟨C1,c9 (by positivity) (vk _ _),fun r_xh hr lam ω τ=>?_⟩
let B:ℝ:=1+|ω|
have hg:1<=B:=by dsimp[B];linarith [z9 ω]
have i:0< B:=by linarith
have hb:1<=1+|lam+ω|:=by linarith [z9 (lam+ω)]
have l:(1:ℝ)<=(1+|lam+ω|)^k:=gi hb
by_cases h6:|τ|<=B
. have v:1+|τ| / B<=2:=by
   have : |τ| / B<=1:=(gm i).mpr h6;linarith
  have ha:(2:ℝ)^(-(k:ℝ))<=(1+|τ| / B)^(-(k:ℝ)):=
   cw (by positivity) v (by simp)
  have h0:=h7 (lam*r_xh) τ;simp only[pow_zero,wh,k7,neg_zero,cj] at h0
  have hj:(1:ℝ)=(2:ℝ)^k*(2:ℝ)^(-(k:ℝ)):=by
   rw[z8 (by norm_num),qq,nd (by positivity)]
  calc
   ‖q3g (lam*r_xh) τ‖<=C0:=h0
   _ = C0*(2:ℝ)^k*(2:ℝ)^(-(k:ℝ)):=by rw[w8,<-hj,wh]
   _ <=(C0*(2:ℝ)^k)*(1+|lam+ω|)^k*(1+|τ| / B)^(-(k:ℝ)):=by{
have h1:(C0*(2:ℝ)^k)*(2:ℝ)^(-(k:ℝ))<=(C0*(2:ℝ)^k)*(1+|τ| / B)^(-(k:ℝ)):=
 q5 ha (by positivity)
have h2:(C0*(2:ℝ)^k)*(1+|τ| / B)^(-(k:ℝ))<=(C0*(2:ℝ)^k)*(1+|lam+ω|)^k*(1+|τ| / B)^(-(k:ℝ)):=by
 conv_rhs=>rw[w8]
 refine q5 ?_ (qs hC0_nn (gj (by norm_num:(0:ℝ)<=2) k))
 exact kk (vg (by positivity) _) l
exact h1.trans h2}
   _ <=C1*(1+|lam+ω|)^k*(1+|τ| / B)^(-(k:ℝ)):=by{
refine q7 (q7 (vk _ _) (by positivity))
 (vg (by positivity) _)}
. push Not at h6
  have h5:1+|lam*r_xh|<=(1+K_h)*(1+|lam+ω|)*B:=by{
have hf:|lam|<=|lam+ω|+|ω|:=by
 have:=lf (lam+ω) (-ω);simpa[add_neg_cancel_right,mi] using this
have hl:|lam*r_xh|<=K_h*(|lam+ω|+|ω|):=by
 rw[gk];exact (ql hf hr (z9 _) (by positivity)).trans_eq (wy _ _)
have he:(1+K_h)*(1+|lam+ω|)*(1+|ω|)=1+|lam+ω|+|ω|+|lam+ω| * |ω|+
  K_h*(1+|lam+ω|+|ω|+|lam+ω| * |ω|):=by ring
dsimp[B];rw[he];nlinarith [z9 (lam+ω),z9 ω,qs (z9 (lam+ω)) (z9 ω)]}
  have h3:B/(1+|τ|)<=2*(1+|τ| / B)⁻¹:=by{
have hd:1+|τ| / B=(B+|τ|)/B:=(by field_simp [i.ne']);rw[hd,inv_div,vy (by positivity)]
have h1:2*(B/(B+|τ|))*(1+|τ|)=B*(2*(1+|τ|)/(B+|τ|)):=(by ring);rw[h1]
have hn:1<=2*(1+|τ|)/(B+|τ|):=by
 rw[lg (by linarith)];linarith
nlinarith}
  have h9:=h8 (lam*r_xh) τ
  have z:(1+|lam*r_xh|)^k<=((1+K_h)*(1+|lam+ω|))^k*B^k:=by
   rw[<-b6];exact qp (by positivity) h5 k
  have o:B^k*(1+|τ|)^(-(k:ℝ))<=(2:ℝ)^k*(1+|τ| / B)^(-(k:ℝ)):=by{
rw[z8 (by positivity),qq,z8 (by positivity),qq,
 ← z7,<-ev,<-inv_pow,<-b6]
exact qp (by positivity) h3 k}
  calc
   ‖q3g (lam*r_xh) τ‖
     <= Ck*(1+|lam*r_xh|)^k*(1+|τ|)^(-(k:ℝ)):=h9
   _ <=Ck*(((1+K_h)*(1+|lam+ω|))^k*B^k)*(1+|τ|)^(-(k:ℝ)):=
      q7 (q5 z h4) (vg (by positivity) _)
   _ = Ck*((1+K_h)*(1+|lam+ω|))^k*(B^k*(1+|τ|)^(-(k:ℝ))):=by ring
   _ <=Ck*((1+K_h)*(1+|lam+ω|))^k*((2:ℝ)^k*(1+|τ| / B)^(-(k:ℝ))):=
      q5 o (by positivity)
   _ = (Ck*(2*(1+K_h))^k)*(1+|lam+ω|)^k*(1+|τ| / B)^(-(k:ℝ)):=by rw[b6,b6];ring
   _ <=C1*(1+|lam+ω|)^k*(1+|τ| / B)^(-(k:ℝ)):=
      q7 (q7 (vf _ _) (by positivity))
       (vg (by positivity) _)}
private lemma q9d (K_h:ℝ) (h0:0<=K_h) (j:ℕ) :∃ C:ℝ,0<=C/\∀ (r_xh:ℝ),|r_xh|<=K_h->∀ (ω lam t u:ℝ),‖𝓕 q39 (lam+ω)*q3g (lam*r_xh) t*q3g (-(lam*r_xh)) (u-t)‖<=C*(1+|lam+ω|)^(-(2:ℝ))*(1+|t| / (1+|ω|))^(-(j:ℝ))*(1+|u| / (1+|ω|))^(-(j:ℝ)):=by{
obtain ⟨Cψ,z,h9⟩:=q7a (3*j+2);obtain ⟨C1,h5,h7⟩:=qcq (2*j) K_h h0;obtain ⟨C2,h6,h8⟩:=qcq j K_h h0;refine ⟨Cψ*C1*C2,by positivity,fun r_xh hr ω lam t u=>?_⟩
let B:ℝ:=1+|ω|
have i:0< B:=by dsimp[B];positivity
have h1:=h9 (lam+ω);have h2:=h7 r_xh hr lam ω t;have h3:=h8 (-r_xh) (by simpa[mi] using hr) lam ω (u-t)
rw[mul_neg] at h3
have h4:1+|u| / B<=(1+|t| / B)*(1+|u-t| / B):=by
 have hu:|u|<=|t|+|u-t|:=by have:=lf t (u-t);simpa[add_sub_cancel] using this
 have hb:|u| / B<=|t| / B+|u-t| / B:=by rw[<-add_div];exact qm hu i.le
 nlinarith [yx (z9 t) i.le,yx (z9 (u-t)) i.le]
have o:(1+|t| / B)^(-((2*j:ℕ):ℝ))*(1+|u-t| / B)^(-(j:ℝ))<=(1+|t| / B)^(-(j:ℝ))*(1+|u| / B)^(-(j:ℝ)):=by{
have v:(1+|t| / B)^(-((2*j:ℕ):ℝ))=(1+|t| / B)^(-(j:ℝ))*(1+|t| / B)^(-(j:ℝ)):=by
 rw[<-vh (by positivity)];congr 1;push_cast;ring
rw[v,w8];refine q5 ?_ (vg (by positivity) _)
rw[<-Real.mul_rpow (by positivity) (by positivity)]
exact cw (by positivity) h4 (by simp)}
have l:(1+|lam+ω|)^(-((3*j+2:ℕ):ℝ))*(1+|lam+ω|)^(2*j)*(1+|lam+ω|)^j=(1+|lam+ω|)^(-(2:ℝ)):=by
 rw[<-qq _ (2*j),<-qq _ j,
  ← vh (by positivity),<-vh (by positivity)]
 congr 1;push_cast;ring
rw[vn,vn]
calc
 ‖𝓕 q39 (lam+ω)‖*‖q3g (lam*r_xh) t‖*‖q3g (-(lam*r_xh)) (u-t)‖
   <= (Cψ*(1+|lam+ω|)^(-((3*j+2:ℕ):ℝ)))*(C1*(1+|lam+ω|)^(2*j)*(1+|t| / B)^(-((2*j:ℕ):ℝ)))*(C2*(1+|lam+ω|)^j*(1+|u-t| / B)^(-(j:ℝ))):=
    ql (ql h1 h2 (v7 _) (by positivity)) h3 (v7 _) (by positivity)
 _ = (Cψ*C1*C2)*((1+|lam+ω|)^(-((3*j+2:ℕ):ℝ))*(1+|lam+ω|)^(2*j)*(1+|lam+ω|)^j)*
    ((1+|t| / B)^(-((2*j:ℕ):ℝ))*(1+|u-t| / B)^(-(j:ℝ))):=by ring
 _ = (Cψ*C1*C2)*(1+|lam+ω|)^(-(2:ℝ))*
    ((1+|t| / B)^(-((2*j:ℕ):ℝ))*(1+|u-t| / B)^(-(j:ℝ))):=by rw[l]
 _ <=(Cψ*C1*C2)*(1+|lam+ω|)^(-(2:ℝ))*((1+|t| / B)^(-(j:ℝ))*(1+|u| / B)^(-(j:ℝ))):=
    q5 o (by positivity)
 _ = (Cψ*C1*C2)*(1+|lam+ω|)^(-(2:ℝ))*
    (1+|t| / B)^(-(j:ℝ))*(1+|u| / B)^(-(j:ℝ)):=by ring}
lemma qd1 (K_h:ℝ) (h1:0<=K_h) (j:ℕ) :∃ C_F:ℝ,0<=C_F/\∀ (r_xh:ℝ),|r_xh|<=K_h->∀ (ω t u:ℝ),‖q45 r_xh ω t u‖<=C_F*(1+|t| / (1+|ω|))^(-(j:ℝ))*(1+|u| / (1+|ω|))^(-(j:ℝ)):=by{
obtain ⟨C,h0,h2⟩:=q9d K_h h1 j;refine ⟨2*C,by positivity,fun r_xh hr ω t u=>?_⟩
unfold q45;have l:wl (fun lam:ℝ=>(1+|lam+ω|)^(-(2:ℝ))) volume:=(q2g (n:=2) zo).comp_add_right ω
have o:(∫ lam:ℝ,(1+|lam+ω|)^(-(2:ℝ)))<=2:=by
 rw[me (fun v:ℝ=>(1+|v|)^(-(2:ℝ))) ω];exact q8v
set i:ℝ:=C*(1+|t| / (1+|ω|))^(-(j:ℝ))*(1+|u| / (1+|ω|))^(-(j:ℝ));have z:0<=i:=by dsimp[i];positivity
calc
 ‖∫ lam:ℝ,𝓕 q39 (lam+ω)*q3g (lam*r_xh) t*q3g (-(lam*r_xh)) (u-t)‖
  <= ∫ lam:ℝ,‖𝓕 q39 (lam+ω)*q3g (lam*r_xh) t*q3g (-(lam*r_xh)) (u-t)‖:=gx _
 _ <=∫ lam:ℝ,i*(1+|lam+ω|)^(-(2:ℝ)):=by{
refine rt (qn fun _=>v7 _)
 (l.const_mul i) (qn fun lam=>?_)
have:=h2 r_xh hr ω lam t u;dsimp[i];linarith}
 _ = i*∫ lam:ℝ,(1+|lam+ω|)^(-(2:ℝ)):=wf _ _
 _ <=i*2:=q5 o z
 _ = (2*C)*(1+|t| / (1+|ω|))^(-(j:ℝ))*(1+|u| / (1+|ω|))^(-(j:ℝ)):=by dsimp[i];ring}
private lemma q5h {α:Type*} [TopologicalSpace α] [FirstCountableTopology α]
  {f g:α->ℝ} (hf:Continuous f) (hg:Continuous g) :
  Continuous (fun x:α=>q3g (f x) (g x)):=by
 have heq:(fun x:α=>q3g (f x) (g x))=fun x=>((2*v4:ℝ):ℂ)⁻¹*∫ y:ℝ,eC (-y*(g x/(2*v4)))*q1u (f x) y:=by
  funext x;unfold q3g;rw[q8o]
 rw[heq];refine continuous_const.mul ?_;let F:α->ℝ->ℂ:=fun x y=>eC (-y*(g x/(2*v4)))*q1u (f x) y
 have o:∀ x:α,AEStronglyMeasurable (F x) volume:=fun x=>by{
have hc:Continuous (F x):=by
 unfold F q1u eC;refine Continuous.mul ?_ ((g7.comp q3p.continuous).mul ?_)
 . exact bu.comp (continuous_const.mul (g7.comp (continuous_id.neg.mul continuous_const)))
 . exact bu.comp (continuous_const.mul (g7.comp (continuous_const.mul Real.continuous_exp)))
exact hc.aestronglyMeasurable}
 let bound:ℝ->ℝ:=(wg (-1:ℝ) 4).indicator (fun _=>(1:ℝ));have i:wl bound volume:=(continuousOn_const.integrableOn_compact isCompact_Icc).integrable_indicator measurableSet_Icc
 have v:∀ x:α,∀ᵐ y ∂volume,‖F x y‖<=bound y:=fun x=>qn fun y=>by{
dsimp[F,bound]
by_cases z:y∈wg (-1:ℝ) 4
. rw[Set.indicator_of_mem z,vn,qc4,zf];unfold q1u;rw[vn,qc4,wh,ve,vb,vz q3p.nonneg];exact q3p.le_one
. rw[Set.indicator_of_notMem z,q5n (f x) z,zk,gr]}
 have l:∀ᵐ y ∂volume,Continuous (fun x:α=>F x y):=qn fun y=>by{
unfold F q1u eC;refine Continuous.mul ?_ (continuous_const.mul ?_)
. exact bu.comp (continuous_const.mul (g7.comp (continuous_const.mul (hg.div_const _))))
. exact bu.comp (continuous_const.mul (g7.comp (hf.mul continuous_const)))}
 exact continuous_of_dominated o v i l
lemma qbv (i ω:ℝ) :Continuous (Function.uncurry (fun u t:ℝ=>q45 i ω t u)):=by{
have v:wl q39 volume:=(g7.comp q8n).integrable_of_hasCompactSupport q6x
have o:Continuous (𝓕 q39):=VectorFourier.fourierIntegral_continuous
 fi continuous_inner v
obtain ⟨C,h3,h4⟩:=q9d |i| (z9 i) 0;let F:ℝ × ℝ->ℝ->ℂ:=fun p lam=>𝓕 q39 (lam+ω)*q3g (lam*i) p.2*q3g (-(lam*i)) (p.1-p.2)
have h0:∀ p:ℝ × ℝ,AEStronglyMeasurable (F p) volume:=fun p=>by{
have hc:Continuous (F p):=by
 refine Continuous.mul (Continuous.mul ?_ ?_) ?_
 . exact o.comp (continuous_id.add continuous_const)
 . exact q5h (continuous_id.mul continuous_const) continuous_const
 . exact q5h (continuous_id.mul continuous_const).neg continuous_const
exact hc.aestronglyMeasurable}
let bound:ℝ->ℝ:=fun lam=>C*(1+|lam+ω|)^(-(2:ℝ));have l:wl bound volume:=((q2g (n:=2) zo).comp_add_right ω).const_mul C
have h1:∀ p:ℝ × ℝ,∀ᵐ lam ∂volume,‖F p lam‖<=bound lam:=fun p=>qn fun lam=>by
 have:=h4 i zo ω lam p.2 p.1;simp only[k7,neg_zero,cj,wh] at this;exact this
have z:∀ᵐ lam ∂volume,Continuous (fun p:ℝ × ℝ=>F p lam):=qn fun lam=>by
 refine Continuous.mul (Continuous.mul continuous_const ?_) ?_
 . exact q5h continuous_const continuous_snd
 . exact q5h continuous_const (continuous_fst.sub continuous_snd)
change Continuous (fun p:ℝ × ℝ=>∫ lam:ℝ,F p lam);exact continuous_of_dominated h0 h1 l z}
lemma qkp (i ω:ℝ) {Y:ℝ} (hY:0< Y) {X:ℕ} (hX:1<=X)
  (a b m r n s:ℕ) :
  (∀ u:ℝ,wl (fun t:ℝ=>q45 i ω t u*(((Y*(X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*((b*m*n:ℕ):ℂ)^((t:ℂ)*I)*((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I)) volume)/\
  wl (fun u:ℝ=>∫ t:ℝ,q45 i ω t u*(((Y*(X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*((b*m*n:ℕ):ℂ)^((t:ℂ)*I)*((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I)) volume:=by
 obtain ⟨C2,ho,hd⟩:=qd1 |i| (z9 i) 2
 let B:ℝ:=1+|ω|
 have h8:0< B:=by dsimp[B];positivity
 have hf:(0:ℝ)<(X:ℝ):=by exact_mod_cast hX
 have h4:0< Y*(X:ℝ):=b9 hY hf
 have l:∀ (N:ℕ) (τ:ℝ),‖(N:ℂ)^((τ:ℂ)*I)‖<=1:=fun N τ=>by{
by_cases hb:N=0
. subst hb;by_cases h9:τ=0
  . subst h9;simp
  . rw[k7,Complex.zero_cpow (gw (cc.mpr h9) Complex.I_ne_zero),gr];exact wm
. rw[yg (z6 hb)];simp only[mul_I_re,ofReal_im,neg_zero,cj];exact zo}
 have h0:∀ u:ℝ,‖(((Y*(X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))‖=1:=fun u=>by
  rw[c7 h4];simp only[neg_mul,mul_I_re,neg_re,ofReal_im,neg_zero,cj]
 have o:∀ (N:ℕ),Measurable (fun τ:ℝ=>(N:ℂ)^((τ:ℂ)*I)):=fun N=>by{
by_cases hb:N=0
. subst hb
  have heq:(fun τ:ℝ=>((0:ℕ):ℂ)^((τ:ℂ)*I))=fun τ:ℝ=>if τ=0 then (1:ℂ) else 0:=by{
funext τ;by_cases h9:τ=0
. subst h9;simp
. simp[h9,Complex.zero_cpow (gw (cc.mpr h9) Complex.I_ne_zero)]}
  rw[heq];exact Measurable.ite (measurableSet_singleton 0) measurable_const measurable_const
. have hc:Continuous (fun τ:ℝ=>(N:ℂ)^((τ:ℂ)*I)):=by
   have : (fun τ:ℝ=>(N:ℂ)^((τ:ℂ)*I))=fun (τ:ℝ)=>wo (Complex.log (N:ℂ)*((τ:ℂ)*I)):=by
    funext τ;exact zs (by exact_mod_cast hb) _
   rw[this];fun_prop
  exact hc.measurable}
 have h7:wl (fun v:ℝ=>(1+|v|)^(-(2:ℝ))) volume:=by simpa using q2g (n:=2) zo
 have z:wl (fun v:ℝ=>(1+|v| / B)^(-(2:ℝ))) volume:=by
  have h1:=h7.comp_mul_left' (inv_ne_zero h8.ne');refine h1.congr (qn fun v=>?_);dsimp only;rw[gk,abs_inv,wi h8,inv_mul_eq_div]
 have h3:=qbv i ω
 have h1:∀ u:ℝ,wl (fun t:ℝ=>q45 i ω t u*(((Y*(X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*((b*m*n:ℕ):ℂ)^((t:ℂ)*I)*((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I)) volume:=fun u=>by{
have hm:AEStronglyMeasurable (fun t:ℝ=>q45 i ω t u*(((Y*(X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*((b*m*n:ℕ):ℂ)^((t:ℂ)*I)*((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I)) volume:=by
  have hi:Measurable (fun t:ℝ=>q45 i ω t u):=(h3.comp (continuous_const.prodMk continuous_id)).measurable;have hj:Measurable (fun t:ℝ=>((b*m*n:ℕ):ℂ)^((t:ℂ)*I)):=o (b*m*n);have hl:Measurable (fun t:ℝ=>((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I)):=(o (a*r*s)).comp (measurable_const.sub measurable_id);exact (((hi.mul measurable_const).mul hj).mul hl).aestronglyMeasurable
refine (z.const_mul (C2*(1+|u| / B)^(-(2:ℝ)))).mono' hm
  (qn fun t=>?_)
rw[vn,vn,vn,h0 u,wh];have hr:=hd i zo ω t u
have hg:‖q45 i ω t u‖*‖((b*m*n:ℕ):ℂ)^((t:ℂ)*I)‖*‖((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I)‖<=‖q45 i ω t u‖:=by
  have ha:=cg (v7 (q45 i ω t u)) (l (b*m*n) t);exact (cg (by positivity) (l (a*r*s) (u-t))).trans ha
calc
  _ <=‖q45 i ω t u‖:=hg
  _ <=C2*(1+|t| / B)^(-(2:ℝ))*(1+|u| / B)^(-(2:ℝ)):=hr
  _ = C2*(1+|u| / B)^(-(2:ℝ))*(1+|t| / B)^(-(2:ℝ)):=by ring}
 refine ⟨h1,?_⟩
 have he:AEStronglyMeasurable (Function.uncurry fun u t:ℝ=>q45 i ω t u*(((Y*(X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*((b*m*n:ℕ):ℂ)^((t:ℂ)*I)*((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I)) (volume.prod volume):=by{
have hi:Measurable (Function.uncurry fun u t:ℝ=>q45 i ω t u):=h3.measurable
have hn:Measurable (fun p:ℝ × ℝ=>(((Y*(X:ℝ):ℝ):ℂ)^(-(p.1:ℂ)*I))):=by{
have hc:Continuous (fun u:ℝ=>(((Y*(X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))):=by
 have : (fun u:ℝ=>(((Y*(X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I)))=fun (u:ℝ)=>wo (Complex.log ((Y*(X:ℝ):ℝ):ℂ)*(-(u:ℂ)*I)):=by
  funext u;exact zs (by exact_mod_cast h4.ne') _
 rw[this];fun_prop
exact (hc.comp continuous_fst).measurable}
have hj:Measurable (fun p:ℝ × ℝ=>((b*m*n:ℕ):ℂ)^((p.2:ℂ)*I)):=(o (b*m*n)).comp measurable_snd;have hl:Measurable (fun p:ℝ × ℝ=>((a*r*s:ℕ):ℂ)^(((p.1-p.2:ℝ):ℂ)*I)):=(o (a*r*s)).comp (measurable_fst.sub measurable_snd);exact (((hi.mul hn).mul hj).mul hl).aestronglyMeasurable}
 have h6:wl (Function.uncurry fun u t:ℝ=>q45 i ω t u*(((Y*(X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*((b*m*n:ℕ):ℂ)^((t:ℂ)*I)*((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I)) (volume.prod volume):=by{
have h5:wl (fun p:ℝ × ℝ=>(C2*(1+|p.1| / B)^(-(2:ℝ)))*(1+|p.2| / B)^(-(2:ℝ))) (volume.prod volume):=(z.const_mul C2).mul_prod z;refine h5.mono' he (qn fun ⟨u,t⟩=>?_);dsimp[Function.uncurry];rw[vn,vn,vn,h0 u,wh]
have hg:‖q45 i ω t u‖*‖((b*m*n:ℕ):ℂ)^((t:ℂ)*I)‖*‖((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I)‖<=‖q45 i ω t u‖:=by
  have ha:=cg (v7 (q45 i ω t u)) (l (b*m*n) t);exact (cg (by positivity) (l (a*r*s) (u-t))).trans ha
calc
  _ <=‖q45 i ω t u‖:=hg
  _ <=C2*(1+|t| / B)^(-(2:ℝ))*(1+|u| / B)^(-(2:ℝ)):=hd i zo ω t u
  _ = C2*(1+|u| / B)^(-(2:ℝ))*(1+|t| / B)^(-(2:ℝ)):=by ring}
 exact h6.integral_prod_left
private lemma qai {c:ℝ} (hc:0< c) :Continuous (fun t:ℝ=>(c:ℂ)^((t:ℂ)*I)):=by
 have : (fun t:ℝ=>(c:ℂ)^((t:ℂ)*I))=fun (t:ℝ)=>wo (Complex.log (c:ℂ)*((t:ℂ)*I)):=by
  funext t;exact zs (by exact_mod_cast hc.ne') _
 rw[this];exact bu.comp (continuous_const.mul (Complex.continuous_ofReal.mul continuous_const))
private lemma qkq (i ω:ℝ) {U V:ℝ}
  (hn:1<=U) (hm:U<=16) (hp:1<=V) (ho:V<=16) :
  (q5e (i*(U-V)):ℂ)*q2h (-ω*(i*(U-V)))=∫ u:ℝ,∫ t:ℝ,q45 i ω t u*((U:ℂ)^((t:ℂ)*I)*(V:ℂ)^(((u-t:ℝ):ℂ)*I)):=by
 have h9:0< U:=by linarith
 have hV_pos:0< V:=by linarith
 have hr :(q5e (i*(U-V)):ℂ)*q2h (-ω*(i*(U-V)))=∫ lam:ℝ,𝓕 q39 (lam+ω)*eC (lam*i*U)*eC (-(lam*i)*V):=by
  rw[qc5,<-ck,← me _ ω];refine zq (qn fun lam=>?_);dsimp only;rw[<-qj5,w8,<-qj1,w8,<-qj1];exact qt (𝓕 q39 (lam+ω)*·) (qt eC (by ring))
 let G (lam t u:ℝ):ℂ:=𝓕 q39 (lam+ω)*q3g (lam*i) t*q3g (-(lam*i)) (u-t)*((U:ℂ)^((t:ℂ)*I)*(V:ℂ)^(((u-t:ℝ):ℂ)*I))
 let B:ℝ:=1+|ω|
 have h8:0< B:=by dsimp[B];positivity
 obtain ⟨C2,hu,ht⟩:=q9d |i| (z9 i) 2;have z:wl (fun v:ℝ=>(1+|v|)^(-(2:ℝ))) volume:=by simpa using q2g (n:=2) zo
 have l:wl (fun v:ℝ=>(1+|v| / B)^(-(2:ℝ))) volume:=by
  have h1:=z.comp_mul_left' (inv_ne_zero h8.ne');refine h1.congr (qn fun v=>?_);dsimp only;rw[gk,abs_inv,wi h8,inv_mul_eq_div]
 have h2:wl (fun lam:ℝ=>(1+|lam+ω|)^(-(2:ℝ))) volume:=z.comp_add_right ω
 have h5:∀ lam t u:ℝ,‖G lam t u‖<=C2*(1+|lam+ω|)^(-(2:ℝ))*(1+|t| / B)^(-(2:ℝ))*(1+|u| / B)^(-(2:ℝ)):=by
  intro lam t u;dsimp[G];rw[vn,vn ((U:ℂ)^((t:ℂ)*I)),c7 h9,c7 hV_pos];simp only[mul_I_re,ofReal_im,neg_zero,cj,wh];exact ht i zo ω lam t u
 have h6:Continuous (𝓕 q39):=VectorFourier.fourierIntegral_continuous
  fi continuous_inner
  ((g7.comp q8n).integrable_of_hasCompactSupport q6x)
 have he:Continuous (fun t:ℝ=>(U:ℂ)^((t:ℂ)*I)):=qai h9;have hf:Continuous (fun s:ℝ=>(V:ℂ)^((s:ℂ)*I)):=qai hV_pos
 have o:∀ {α:Type} [TopologicalSpace α] [FirstCountableTopology α]
   {f1 f2 f3:α->ℝ},Continuous f1->Continuous f2->Continuous f3->
   Continuous (fun x:α=>G (f1 x) (f2 x) (f3 x)):=fun hf1 hf2 hf3=>by
  refine Continuous.mul (Continuous.mul (Continuous.mul ?_ ?_) ?_) (Continuous.mul ?_ ?_)
  . exact h6.comp (hf1.add continuous_const)
  . exact q5h (hf1.mul continuous_const) hf2
  . exact q5h (hf1.mul continuous_const).neg (hf3.sub hf2)
  . exact he.comp hf2
  . exact hf.comp (hf3.sub hf2)
 have h0:∀ u:ℝ,wl (Function.uncurry fun t lam:ℝ=>G lam t u) (volume.prod volume):=fun u=>by{
have hg:wl (fun p:ℝ × ℝ=>(C2*(1+|u| / B)^(-(2:ℝ))*(1+|p.1| / B)^(-(2:ℝ)))*(1+|p.2+ω|)^(-(2:ℝ)))
  (volume.prod volume):=(l.const_mul _).mul_prod h2
have hc:Continuous (Function.uncurry fun t lam:ℝ=>G lam t u):=o (α:=ℝ × ℝ) (f1:=fun p=>p.2) (f2:=fun p=>p.1) (f3:=fun _=>u)
  continuous_snd continuous_fst continuous_const
refine hg.mono' hc.aestronglyMeasurable (qn fun ⟨t,lam⟩=>?_);dsimp[Function.uncurry];exact (h5 lam t u).trans_eq (by ring)}
 have h4:wl (Function.uncurry fun u lam:ℝ=>∫ t:ℝ,G lam t u) (volume.prod volume):=by{
have h7:wl (fun p:(ℝ × ℝ) × ℝ=>G p.1.2 p.2 p.1.1) ((volume.prod volume).prod volume):=by
 have hd:wl (fun p:(ℝ × ℝ) × ℝ=>((C2*(1+|p.1.1| / B)^(-(2:ℝ)))*(1+|p.1.2+ω|)^(-(2:ℝ)))*(1+|p.2| / B)^(-(2:ℝ))) ((volume.prod volume).prod volume):=((l.const_mul C2).mul_prod h2).mul_prod l
 have hc:Continuous (fun p:(ℝ × ℝ) × ℝ=>G p.1.2 p.2 p.1.1):=o (α:=(ℝ × ℝ) × ℝ) (f1:=fun p=>p.1.2) (f2:=fun p=>p.2) (f3:=fun p=>p.1.1)
   (continuous_snd.comp continuous_fst) continuous_snd (continuous_fst.comp continuous_fst)
 refine hd.mono' hc.aestronglyMeasurable (qn fun ⟨⟨u,lam⟩,t⟩=>?_);exact (h5 lam t u).trans_eq (by ring)
exact h7.integral_prod_left}
 have ha:∀ lam:ℝ,wl (Function.uncurry fun u t:ℝ=>G lam t u) (volume.prod volume):=fun lam=>by{
have hg:wl (fun p:ℝ × ℝ=>(C2*(1+|lam+ω|)^(-(2:ℝ))*(1+|p.1| / B)^(-(2:ℝ)))*(1+|p.2| / B)^(-(2:ℝ)))
  (volume.prod volume):=(l.const_mul _).mul_prod l
have hc:Continuous (Function.uncurry fun u t:ℝ=>G lam t u):=o (α:=ℝ × ℝ) (f1:=fun _=>lam) (f2:=fun p=>p.2) (f3:=fun p=>p.1)
  continuous_const continuous_snd continuous_fst
refine hg.mono' hc.aestronglyMeasurable (qn fun ⟨u,t⟩=>?_);dsimp[Function.uncurry];exact (h5 lam t u).trans_eq (by ring)}
 have hb :(∫ u:ℝ,∫ t:ℝ,q45 i ω t u*((U:ℂ)^((t:ℂ)*I)*(V:ℂ)^(((u-t:ℝ):ℂ)*I)))=∫ lam:ℝ,∫ t:ℝ,∫ u:ℝ,G lam t u:=by{
have hj :(∫ u:ℝ,∫ t:ℝ,q45 i ω t u*((U:ℂ)^((t:ℂ)*I)*(V:ℂ)^(((u-t:ℝ):ℂ)*I)))=∫ u:ℝ,∫ t:ℝ,∫ lam:ℝ,G lam t u:=zq (qn fun u=>
  zq (qn fun t=>by dsimp only;rw[q45,<-ck]))
rw[hj];have hl:(∫ u:ℝ,∫ t:ℝ,∫ lam:ℝ,G lam t u)=∫ u:ℝ,∫ lam:ℝ,∫ t:ℝ,G lam t u:=zq (qn fun u=>integral_integral_swap (h0 u));rw[hl,integral_integral_swap h4];refine zq (qn fun lam=>integral_integral_swap (ha lam))}
 rw[hr,hb];refine zq (qn fun lam=>?_);dsimp only;rw[qgj (lam*i) hn hm,qgj (-(lam*i)) hp ho]
 have hi:∀ t:ℝ,(∫ u:ℝ,G lam t u)=𝓕 q39 (lam+ω)*(q3g (lam*i) t*(U:ℂ)^((t:ℂ)*I))*∫ s:ℝ,q3g (-(lam*i)) s*(V:ℂ)^((s:ℂ)*I):=fun t=>by{
have hq:(fun u:ℝ=>G lam t u)=fun u=>(𝓕 q39 (lam+ω)*(q3g (lam*i) t*(U:ℂ)^((t:ℂ)*I)))*(q3g (-(lam*i)) (u-t)*(V:ℂ)^(((u-t:ℝ):ℂ)*I)):=by
 funext u;dsimp[G];ring
rw[hq,wf,MeasureTheory.integral_sub_right_eq_self (fun s:ℝ=>q3g (-(lam*i)) s*(V:ℂ)^((s:ℂ)*I)) t]}
 simp_rw[hi,ck,wf]
lemma qfa {M N h:ℕ} {Y:ℝ} (hM:1<=M) (hN:1<=N) (hh:1<=h)
  (hY:0< Y) (ω:ℝ) {a b m r n s:ℕ}
  (hf:Y<=(a:ℝ)) (he:(a:ℝ)<=4*Y)
  (hi:Y<=(b:ℝ)) (hg:(b:ℝ)<=4*Y)
  (hm:m∈q8 M (2*M)) (hr:r∈q8 M (2*M))
  (hn:n∈q8 N (2*N)) (hs:s∈q8 N (2*N)) :
  let X:ℕ:=M*N;let r_xh:ℝ:=(X:ℝ)/(h:ℝ)
  (q5e ((((b*m*n:ℤ)-(a*r*s:ℤ):ℤ):ℝ)/((h:ℝ)*Y)):ℂ)*q2h (-ω*(((b*m*n:ℤ)-(a*r*s:ℤ):ℤ):ℝ)/((h:ℝ)*Y))=∫ u:ℝ,∫ t:ℝ,q45 r_xh ω t u*(((Y*(X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*((b*m*n:ℕ):ℂ)^((t:ℂ)*I)*((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I):=by
 intro X r_xh;have h0:(0:ℝ)<(X:ℝ):=by exact_mod_cast yf hM hN
 have hh_pos:(0:ℝ)<(h:ℝ):=by exact_mod_cast hh
 have i:0< Y*(X:ℝ):=b9 hY h0;set U:ℝ:=((b*m*n:ℕ):ℝ)/(Y*(X:ℝ));set V:ℝ:=((a*r*s:ℕ):ℝ)/(Y*(X:ℝ))
 have h9:1<=U:=by{
dsimp[U];rw[lg i];have hj:(M:ℝ)<=(m:ℝ):=by exact_mod_cast (qr.mp hm).1.le
have ho:(N:ℝ)<=(n:ℝ):=by exact_mod_cast (qr.mp hn).1.le
have h1:Y*(X:ℝ)=Y*((M:ℝ)*(N:ℝ)):=by dsimp[X];push_cast;ring
have h2:((b*m*n:ℕ):ℝ)=(b:ℝ)*((m:ℝ)*(n:ℝ)):=by push_cast;ring
rw[h1,h2];exact ql hi (ql hj ho (qf _) (by positivity)) (by positivity) (by linarith)}
 have h8:U<=16:=by{
dsimp[U];rw[vy i];have hl:(m:ℝ)<=2*(M:ℝ):=by exact_mod_cast (qr.mp hm).2
have hp:(n:ℝ)<=2*(N:ℝ):=by exact_mod_cast (qr.mp hn).2
have h1:16*(Y*(X:ℝ))=(4*Y)*((2*(M:ℝ))*(2*(N:ℝ))):=by dsimp[X];push_cast;ring
have h2:((b*m*n:ℕ):ℝ)=(b:ℝ)*((m:ℝ)*(n:ℝ)):=by push_cast;ring
rw[h1,h2];exact ql hg (ql hl hp (qf _) (by positivity)) (by positivity) (by positivity)}
 have hb:1<=V:=by{
dsimp[V];rw[lg i];have hq:(M:ℝ)<=(r:ℝ):=by exact_mod_cast (qr.mp hr).1.le
have hu:(N:ℝ)<=(s:ℝ):=by exact_mod_cast (qr.mp hs).1.le
have h1:Y*(X:ℝ)=Y*((M:ℝ)*(N:ℝ)):=by dsimp[X];push_cast;ring
have h2:((a*r*s:ℕ):ℝ)=(a:ℝ)*((r:ℝ)*(s:ℝ)):=by push_cast;ring
rw[h1,h2];exact ql hf (ql hq hu (qf _) (by positivity)) (by positivity) (by linarith)}
 have ha:V<=16:=by{
dsimp[V];rw[vy i];have ht:(r:ℝ)<=2*(M:ℝ):=by exact_mod_cast (qr.mp hr).2
have hv:(s:ℝ)<=2*(N:ℝ):=by exact_mod_cast (qr.mp hs).2
have h1:16*(Y*(X:ℝ))=(4*Y)*((2*(M:ℝ))*(2*(N:ℝ))):=by dsimp[X];push_cast;ring
have h2:((a*r*s:ℕ):ℝ)=(a:ℝ)*((r:ℝ)*(s:ℝ)):=by push_cast;ring
rw[h1,h2];exact ql he (ql ht hv (qf _) (by positivity)) (by positivity) (by positivity)}
 have v:0< U:=by linarith
 have hV_pos:0< V:=by linarith
 have h5:((((b*m*n:ℤ)-(a*r*s:ℤ):ℤ):ℝ)/((h:ℝ)*Y))=r_xh*(U-V):=by dsimp[r_xh,U,V];push_cast;field_simp [hh_pos.ne',hY.ne',h0.ne']
 have z:∀ u t:ℝ,(((Y*(X:ℝ):ℝ):ℂ)^(-(u:ℂ)*I))*((b*m*n:ℕ):ℂ)^((t:ℂ)*I)*((a*r*s:ℕ):ℂ)^(((u-t:ℝ):ℂ)*I)=(U:ℂ)^((t:ℂ)*I)*(V:ℂ)^(((u-t:ℝ):ℂ)*I):=fun u t=>by{
have o:(0:ℝ)<((b*m*n:ℕ):ℝ):=by
 have : (0:ℝ)< U*(Y*(X:ℝ)):=b9 v i;dsimp[U] at this;rwa[div_mul_cancel₀ _ i.ne'] at this
have l:(0:ℝ)<((a*r*s:ℕ):ℝ):=by
 have : (0:ℝ)< V*(Y*(X:ℝ)):=b9 hV_pos i;dsimp[V] at this;rwa[div_mul_cancel₀ _ i.ne'] at this
have h4:((b*m*n:ℕ):ℂ)=(((b*m*n:ℕ):ℝ):ℂ):=by simp
have h3:((a*r*s:ℕ):ℂ)=(((a*r*s:ℕ):ℝ):ℂ):=by simp
rw[h4,h3,
 zs (by exact_mod_cast i.ne'),
 zs (by exact_mod_cast o.ne'),
 zs (by exact_mod_cast l.ne'),
 zs (by exact_mod_cast v.ne'),
 zs (by exact_mod_cast hV_pos.ne'),
 ← kb,<-kb,<-kb,
 ← kg i.le,<-kg o.le,
 ← kg l.le,<-kg v.le,<-kg hV_pos.le]
congr 1;dsimp[U,V];rw[l5 o.ne' i.ne',l5 l.ne' i.ne'];push_cast;ring}
 rw[show -ω*(((b*m*n:ℤ)-(a*r*s:ℤ):ℤ):ℝ)/((h:ℝ)*Y)=
  -ω*((((b*m*n:ℤ)-(a*r*s:ℤ):ℤ):ℝ)/((h:ℝ)*Y)) by ring,
  h5,qkq r_xh ω h9 h8 hb ha]
 refine zq (qn fun u=>zq (qn fun t=>?_));dsimp only;rw[w8 (q45 r_xh ω t u),w8 (q45 r_xh ω t u),z u t]
private lemma qkr {Θ A0 C_0 K_h δ0 β K_pre:ℝ}
  (h1mΘ:0<1 - Θ) (_hn:0<=A0) (hC0:0<=C_0) (hi:0< K_h)
  (hj:0< δ0) (hq:β<1/2) :
  ∀ᶠ X:ℕ in atTop,(16<=X/\max (4*K_pre) (max 4 (2*(K_h+1)))<=q3 (X:ℝ))/\((q3 (X:ℝ))^A0<=(X:ℝ)/\2+2*(3*(q3 (X:ℝ))^(A0+2))+(X:ℝ)^C_0<=(X:ℝ)^(C_0+1))/\(2*qb (2*(q3 (X:ℝ))^β)<=(X:ℝ)/K_h/\(4:ℝ)<=(X:ℝ)^(δ0*(1 - Θ)/16)):=by
 have l:∀ᶠ X:ℕ in atTop,16<=X/\max (4*K_pre) (max 4 (2*(K_h+1)))<=q3 (X:ℝ):=(Filter.eventually_ge_atTop 16).and
   ((cx.comp tendsto_natCast_atTop_atTop).eventually_ge_atTop _)
 have v:∀ᶠ X:ℕ in atTop,(q3 (X:ℝ))^A0<=(X:ℝ)/\2+2*(3*(q3 (X:ℝ))^(A0+2))+(X:ℝ)^C_0<=(X:ℝ)^(C_0+1):=by{
let nA:ℕ:=⌈A0+2⌉₊;have h5:=q4x (by norm_num : -(1:ℝ)<0) nA
have h1:∀ᶠ X:ℕ in atTop,(X:ℝ)^(-(1:ℝ))*(q3 (X:ℝ))^nA<=1/16:=by
 have hb:=h5.eventually (nn (0:ℝ) (by norm_num:(0:ℝ)<1/16))
 filter_upwards [hb] with X hX
 rw[Real.dist_eq,sub_zero] at hX;exact (sz _).trans hX.le
filter_upwards [h1,Filter.eventually_ge_atTop 16] with X hX hX16
have i:(0:ℝ)<(X:ℝ):=by exact_mod_cast (by omega:0< X)
have h8:1<=q3 (X:ℝ):=by
 have hp:qb 1<3:=(by linarith [bn]);rw[<-cm 1];exact (lq (z1 1) (by linarith [show (16:ℝ)<=(X:ℝ) by exact_mod_cast hX16])).le
have h0:(q3 (X:ℝ))^nA<=(X:ℝ)/16:=by
 rw[ke] at hX;have:=q5 hX i.le;rw[<-w8,nd i.ne',zf] at this;linarith
have hf:(q3 (X:ℝ))^A0<=(q3 (X:ℝ))^nA:=by
 rw[<-qq];exact qg h8 ((by linarith:A0<=A0+2).trans (Nat.le_ceil _))
have o:(q3 (X:ℝ))^(A0+2)<=(q3 (X:ℝ))^nA:=by
 rw[<-qq];exact qg h8 (Nat.le_ceil _)
refine ⟨by linarith,?_⟩
have h9:(1:ℝ)<=(X:ℝ)^C_0:=y9 (by exact_mod_cast (by omega:1<=X)) hC0
have ha:(X:ℝ)^(C_0+1)=(X:ℝ)^C_0*(X:ℝ):=by rw[vh i,za]
rw[ha];have h4:(16:ℝ)<=(X:ℝ):=by exact_mod_cast hX16
nlinarith only [h0,o,h9,h4]}
 have z:∀ᶠ X:ℕ in atTop,2*qb (2*(q3 (X:ℝ))^β)<=(X:ℝ)/K_h/\(4:ℝ)<=(X:ℝ)^(δ0*(1 - Θ)/16):=by{
have h1:=q4n (C:=2) (β:=β) (c:=1/2) (by linarith) (by norm_num)
have h6:Tendsto (fun X:ℕ=>(X:ℝ)^(1/2:ℝ)) atTop atTop:=
 (tendsto_rpow_atTop (by norm_num:(0:ℝ)<1/2)).comp tendsto_natCast_atTop_atTop
have h2:∀ᶠ X:ℕ in atTop,2*K_h<=(X:ℝ)^(1/2:ℝ):=h6.eventually_ge_atTop _
have h7:Tendsto (fun X:ℕ=>(X:ℝ)^(δ0*(1 - Θ)/16)) atTop atTop:=
 (tendsto_rpow_atTop (by positivity:0< δ0*(1 - Θ)/16)).comp tendsto_natCast_atTop_atTop
have h3:∀ᶠ X:ℕ in atTop,(4:ℝ)<=(X:ℝ)^(δ0*(1 - Θ)/16):=h7.eventually_ge_atTop _
filter_upwards [h1,h2,h3,Filter.eventually_ge_atTop 16] with X hX1 hX2 hX3 hX16
have i:(0:ℝ)<(X:ℝ):=by exact_mod_cast (by omega:0< X)
refine ⟨?_,hX3⟩;rw[wd hi];have hd:(X:ℝ)^(1/2:ℝ)*(X:ℝ)^(1/2:ℝ)=(X:ℝ):=by rw[<-vh i];norm_num
calc
 2*qb (2*(q3 (X:ℝ))^β)*K_h
  = (2*K_h)*qb (2*(q3 (X:ℝ))^β):=by ring
 _ <=(X:ℝ)^(1/2:ℝ)*(X:ℝ)^(1/2:ℝ):=
   ql hX2 hX1 (z1 _).le (by positivity)
 _ = (X:ℝ):=hd}
 exact l.and (v.and z)
private lemma qmc {Θ C_0 δ0 ζ eps C_M A2:ℝ}
  (h1mΘ:0<1 - Θ) (jt:0< δ0) (ug:ζ<1/2)
  (u1:0< C_M) (h5:0< A2)
  (h7:(4+C_0)*eps<=δ0*(1 - Θ)/64)
  (h8:δ0*eps<=δ0*(1 - Θ)/64) :
  ∀ᶠ X:ℕ in atTop,2*C_M*((X:ℝ)^(4+C_0))^eps*(max 1 ⌊(X:ℝ)^(δ0*(1 - Θ)/16)⌋₊:ℝ)*(2:ℝ)^(q0a Θ+eps)*((X:ℝ)^δ0)^(q0a Θ+eps-1)+192*qb 6*(qb ((q3 (X:ℝ))^ζ))^6*(max 1 ⌊(X:ℝ)^(δ0*(1 - Θ)/16)⌋₊:ℝ)^(-(1/(q3 (X:ℝ))^ζ))<=(q3 (X:ℝ))^(-A2):=by
 let hj:ℕ:=⌈A2⌉₊;have ht:=q4x (by positivity |> fun h=>rg.mpr h : -(δ0*(1 - Θ)/4)<0) hj
 let C1_mob:ℝ:=2*C_M*(2:ℝ)^(q0a Θ+eps)
 have hz:∀ᶠ X:ℕ in atTop,C1_mob*((X:ℝ)^(-(δ0*(1 - Θ)/4))*(q3 (X:ℝ))^hj)<=1/2:=by{
have v:=((tendsto_const_nhds (x:=C1_mob)).mul ht);rw[zk] at v;have hb:=v.eventually (nn (0:ℝ) (by norm_num:(0:ℝ)<1/2))
filter_upwards [hb] with X hX
rw[Real.dist_eq,sub_zero] at hX;exact (sz _).trans hX.le}
 have hl:0<1 - ζ:=by linarith
 have ha:0<(1 - ζ) - ζ:=by linarith
 let i:ℝ:=δ0*(1 - Θ)/32;have z:0< i:=by dsimp[i];positivity
 have h4:Tendsto (fun X:ℕ=>i*(q3 (X:ℝ))^(1 - ζ) - 6*(q3 (X:ℝ))^ζ - A2*q3 (q3 (X:ℝ))) atTop atTop:=by{
have hp:∀ᶠ X:ℕ in atTop,6*(q3 (X:ℝ))^ζ<=(i/4)*(q3 (X:ℝ))^(1 - ζ):=by{
have v:Tendsto (fun X:ℕ=>(q3 (X:ℝ))^((1 - ζ) - ζ)) atTop atTop:=(tendsto_rpow_atTop ha).comp (cx.comp tendsto_natCast_atTop_atTop)
filter_upwards [v.eventually_ge_atTop (24/i),(cx.comp tendsto_natCast_atTop_atTop).eventually_ge_atTop 2] with X hX hL2
dsimp only[Function.comp_apply] at hX hL2;have o:0< q3 (X:ℝ):=(by linarith);have hf:(q3 (X:ℝ))^(1 - ζ)=(q3 (X:ℝ))^ζ*(q3 (X:ℝ))^((1 - ζ) - ζ):=(by rw[<-vh o];congr 1;ring);rw[hf]
have h1:6<=(i/4)*(q3 (X:ℝ))^((1 - ζ) - ζ):=by
 have:=q5 hX (by positivity:(0:ℝ)<=i/4)
 have heq:(i/4)*(24/i)=6:=(by field_simp [z.ne'];ring);linarith
have:=q7 h1 (vg o.le ζ);linarith}
have hq:∀ᶠ X:ℕ in atTop,A2*q3 (q3 (X:ℝ))<=(i/4)*(q3 (X:ℝ))^(1 - ζ):=by{
have v:Tendsto (fun X:ℕ=>(q3 (X:ℝ))^((1 - ζ)/2)) atTop atTop:=
 (tendsto_rpow_atTop (by linarith)).comp (cx.comp tendsto_natCast_atTop_atTop)
filter_upwards [v.eventually_ge_atTop (4*A2/(i*((1 - ζ)/2))),(cx.comp tendsto_natCast_atTop_atTop).eventually_ge_atTop 2] with X hX hL2
dsimp only[Function.comp_apply] at hX hL2;have o:0< q3 (X:ℝ):=(by linarith)
have hu:q3 (q3 (X:ℝ))<=(q3 (X:ℝ))^((1 - ζ)/2)/((1 - ζ)/2):=
 lx o.le (by linarith)
have hw:(q3 (X:ℝ))^(1 - ζ)=(q3 (X:ℝ))^((1 - ζ)/2)*(q3 (X:ℝ))^((1 - ζ)/2):=by rw[<-vh o];congr 1;ring
have h1:A2/((1 - ζ)/2)<=(i/4)*(q3 (X:ℝ))^((1 - ζ)/2):=by
 have:=q5 hX (by positivity:(0:ℝ)<=i/4)
 have heq:(i/4)*(4*A2/(i*((1 - ζ)/2)))=A2/((1 - ζ)/2):=by
  field_simp [z.ne',(show (1 - ζ)/2≠0 by linarith)]
 linarith
have h2:A2*q3 (q3 (X:ℝ))<=(A2/((1 - ζ)/2))*(q3 (X:ℝ))^((1 - ζ)/2):=by
 have:=q5 hu h5.le
 linarith [show A2*((q3 (X:ℝ))^((1 - ζ)/2)/((1 - ζ)/2))=
  (A2/((1 - ζ)/2))*(q3 (X:ℝ))^((1 - ζ)/2) by ring]
have h3:=q7 h1 (vg o.le ((1 - ζ)/2));rw[hw];linarith}
have hv:Tendsto (fun X:ℕ=>(i/2)*(q3 (X:ℝ))^(1 - ζ)) atTop atTop:=
 sm (by positivity)
  ((tendsto_rpow_atTop hl).comp (cx.comp tendsto_natCast_atTop_atTop))
refine Filter.tendsto_atTop_mono' atTop ?_ hv
filter_upwards [hp,hq] with X h1 h2;linarith}
 have j0:∀ᶠ X:ℕ in atTop,q3 (384*qb 6)<=i*(q3 (X:ℝ))^(1 - ζ) - 6*(q3 (X:ℝ))^ζ - A2*q3 (q3 (X:ℝ)):=h4.eventually_ge_atTop _
 have j1:∀ᶠ X:ℕ in atTop,(4:ℝ)<=(X:ℝ)^(δ0*(1 - Θ)/16):=
  ((tendsto_rpow_atTop (by positivity:0< δ0*(1 - Θ)/16)).comp tendsto_natCast_atTop_atTop).eventually_ge_atTop 4
 filter_upwards [hz,j0,j1,Filter.eventually_ge_atTop 16] with X h1X h2X hT4 hX16
 have l:(0:ℝ)<(X:ℝ):=by exact_mod_cast (by omega:0< X)
 have he:(1:ℝ)<=(X:ℝ):=by exact_mod_cast (by omega:1<=X)
 have k0:1<=q3 (X:ℝ):=by
  have u3:qb 1<3:=by linarith [bn]
  rw[<-cm 1];exact (lq (z1 1) (by linarith [show (16:ℝ)<=(X:ℝ) by exact_mod_cast hX16])).le
 have o:0< q3 (X:ℝ):=by linarith
 have hn:(max 1 ⌊(X:ℝ)^(δ0*(1 - Θ)/16)⌋₊:ℝ)<=(X:ℝ)^(δ0*(1 - Θ)/16):=by{
have k2:(⌊(X:ℝ)^(δ0*(1 - Θ)/16)⌋₊:ℝ)<=(X:ℝ)^(δ0*(1 - Θ)/16):=
 zu (by positivity)
have h1:(1:ℝ)<=(X:ℝ)^(δ0*(1 - Θ)/16):=by linarith [hT4]
exact ty h1 k2}
 have hm:(X:ℝ)^i<=(max 1 ⌊(X:ℝ)^(δ0*(1 - Θ)/16)⌋₊:ℝ):=by{
have uf:=gb ((X:ℝ)^(δ0*(1 - Θ)/16));have hr:(X:ℝ)^(δ0*(1 - Θ)/16)/2<=(⌊(X:ℝ)^(δ0*(1 - Θ)/16)⌋₊:ℝ):=by linarith [hT4]
have hw:(X:ℝ)^i<=(X:ℝ)^(δ0*(1 - Θ)/16)/2:=by
 set u:ℝ:=(X:ℝ)^i;have h0:0< u:=wx l i;have h9:(X:ℝ)^(δ0*(1 - Θ)/16)=u*u:=(by dsimp[u];rw[<-vh l];congr 1;dsimp[i];ring);have jb:(4:ℝ)<=u*u:=h9 ▸ hT4;have ja:(2:ℝ)<=u:=(by nlinarith only [h0,jb]);rw[h9];nlinarith only [h0,ja]
exact hw.trans (hr.trans (by exact vf _ _))}
 have hg:2*C_M*((X:ℝ)^(4+C_0))^eps*(max 1 ⌊(X:ℝ)^(δ0*(1 - Θ)/16)⌋₊:ℝ)*(2:ℝ)^(q0a Θ+eps)*((X:ℝ)^δ0)^(q0a Θ+eps-1)<=(1/2)*(q3 (X:ℝ))^(-A2):=by{
have ho:((X:ℝ)^(4+C_0))^eps*(X:ℝ)^(δ0*(1 - Θ)/16)*((X:ℝ)^δ0)^(q0a Θ+eps-1)<=(X:ℝ)^(-(δ0*(1 - Θ)/4)):=by
 rw[<-z3 l.le,<-z3 l.le,<-vh l,<-vh l];apply qg he;dsimp only[q0a]
 have js:(4+C_0)*eps+δ0*(1 - Θ)/16+δ0*((1+Θ)/2+eps-1)=
   (4+C_0)*eps+δ0*eps-(7/16)*(δ0*(1 - Θ)):=by ring
 have ji:0< δ0*(1 - Θ):=b9 jt h1mΘ;rw[js];linarith only [h7,h8,ji]
have h6:(q3 (X:ℝ))^A2<=(q3 (X:ℝ))^hj:=by
 rw[<-qq];exact qg k0 (Nat.le_ceil A2)
have hd:C1_mob*(X:ℝ)^(-(δ0*(1 - Θ)/4))<=(1/2)*(q3 (X:ℝ))^(-A2):=by{
rw[z8 o.le,show (1/2:ℝ)*((q3 (X:ℝ))^A2)⁻¹=
 (1/2)/(q3 (X:ℝ))^A2 by ring,wd (wx o A2)]
calc
 C1_mob*(X:ℝ)^(-(δ0*(1 - Θ)/4))*(q3 (X:ℝ))^A2
   <= C1_mob*((X:ℝ)^(-(δ0*(1 - Θ)/4))*(q3 (X:ℝ))^hj):=by
    rw[w8];exact q5 (q5 h6 (by positivity)) (by dsimp[C1_mob];positivity)
 _ <=1/2:=h1X}
calc
 _ = C1_mob*(((X:ℝ)^(4+C_0))^eps*(max 1 ⌊(X:ℝ)^(δ0*(1 - Θ)/16)⌋₊:ℝ)*
    ((X:ℝ)^δ0)^(q0a Θ+eps-1)):=by dsimp[C1_mob];ring
 _ <=C1_mob*(((X:ℝ)^(4+C_0))^eps*(X:ℝ)^(δ0*(1 - Θ)/16)*((X:ℝ)^δ0)^(q0a Θ+eps-1)):=q5 (q7
     (q5 hn (by positivity)) (by positivity)) (by dsimp[C1_mob];positivity)
 _ <=C1_mob*(X:ℝ)^(-(δ0*(1 - Θ)/4)):=
    q5 ho (by dsimp[C1_mob];positivity)
 _ <=(1/2)*(q3 (X:ℝ))^(-A2):=hd}
 have hi:192*qb 6*(qb ((q3 (X:ℝ))^ζ))^6*(max 1 ⌊(X:ℝ)^(δ0*(1 - Θ)/16)⌋₊:ℝ)^(-(1/(q3 (X:ℝ))^ζ))<=(1/2)*(q3 (X:ℝ))^(-A2):=by{
have k1:(max 1 ⌊(X:ℝ)^(δ0*(1 - Θ)/16)⌋₊:ℝ)^(-(1/(q3 (X:ℝ))^ζ))<=qb (-(i*(q3 (X:ℝ))^(1 - ζ))):=by{
calc
 _ <=((X:ℝ)^i)^(-(1/(q3 (X:ℝ))^ζ)):=cw (wx l i) hm
     (neg_nonpos.mpr (by positivity))
 _ = (X:ℝ)^(-(i/(q3 (X:ℝ))^ζ)):=by rw[<-z3 l.le];congr 1;ring
 _ = qb (-(i*(q3 (X:ℝ))^(1 - ζ))):=by{
rw[gv l];congr 1;have j2:q3 (X:ℝ)/(q3 (X:ℝ))^ζ=(q3 (X:ℝ))^(1 - ζ):=(by rw[m9 o,za])
rw[show q3 (X:ℝ)*-(i/(q3 (X:ℝ))^ζ)=
 -(i*(q3 (X:ℝ)/(q3 (X:ℝ))^ζ)) by ring,j2]}}
calc
 _ <=192*qb 6*qb (6*(q3 (X:ℝ))^ζ)*qb (-(i*(q3 (X:ℝ))^(1 - ζ))):=by
    rw[<-gd];push_cast;exact q5 k1 (by positivity)
 _ = (1/2)*qb (q3 (384*qb 6)+6*(q3 (X:ℝ))^ζ - i*(q3 (X:ℝ))^(1 - ζ)):=by{
rw[show q3 (384*qb 6)+6*(q3 (X:ℝ))^ζ - i*(q3 (X:ℝ))^(1 - ζ)=
 q3 (384*qb 6)+6*(q3 (X:ℝ))^ζ+-(i*(q3 (X:ℝ))^(1 - ζ)) by ring,
 bx,bx,cl (by positivity)];ring}
 _ <=(1/2)*qb (-A2*q3 (q3 (X:ℝ))):=
    q5 (w9.mpr (by linarith only [h2X])) (by norm_num)
 _ = (1/2)*(q3 (X:ℝ))^(-A2):=by rw[gv o,wy (q3 (q3 (X:ℝ))) (-A2)]}
 linarith only [hg,hi]
private lemma qn2 {Θ δ0 α β eps C_HM A1:ℝ}
  (h1mΘ:0<1 - Θ) (ha:0< δ0) (h9:0< α) (hm:α<=β) (hq:β<1/2)
  (hn:0< C_HM) (h5:0< A1)
  (hd:3*eps<=3*δ0*(1 - Θ)/64) :
  ∀ᶠ X:ℕ in atTop,
   let L:=q3 (X:ℝ)
   4*C_HM*(2:ℝ)^(q0a Θ+eps)*qb (2*L^β+(4*L/L^α+1)*(q3 (2*(4*L/L^α+1))+2*A1*q3 L))*(X:ℝ)^(3*eps)<=(X:ℝ)^(δ0*(1 - Θ)/4):=by
 let i:ℝ:=δ0*(1 - Θ)/4-3*eps
 have he:0< i:=by
  have : 0< δ0*(1 - Θ):=b9 ha h1mΘ;dsimp only[i];linarith
 let c0:ℝ:=|q3 (4*C_HM*(2:ℝ)^(q0a Θ+eps))|
 have l:Tendsto (fun X:ℕ=>q3 (X:ℝ)) atTop atTop:=cx.comp tendsto_natCast_atTop_atTop;have hg:Tendsto (fun L:ℝ=>c0/L) atTop (𝓝 0):=tendsto_const_nhds.div_atTop Filter.tendsto_id
 have hi:Tendsto (fun L:ℝ=>2*L^β/L) atTop (𝓝 0):=by{
have h:(fun L:ℝ=>2*L^β/L) =ᶠ[atTop] fun L=>2*L^(-(1 - β)):=(Filter.eventually_gt_atTop (0:ℝ)).mono fun L hL=>by
  dsimp only;rw[neg_sub,m9 hL,za];ring
simpa using ((tendsto_rpow_neg_atTop (by linarith:0<1 - β)).const_mul 2).congr' h.symm}
 have hj:Tendsto (fun L:ℝ=>(5*q3 10)*L^(1 - α)/L) atTop (𝓝 0):=by{
have h:(fun L:ℝ=>(5*q3 10)*L^(1 - α)/L) =ᶠ[atTop] fun L=>(5*q3 10)*L^(-α):=(Filter.eventually_gt_atTop (0:ℝ)).mono fun L hL=>by
  dsimp only;rw[m9 hL,za,z8 hL.le];field_simp [hL.ne']
simpa using ((tendsto_rpow_neg_atTop h9).const_mul (5*q3 10)).congr' h.symm}
 have hl:Tendsto (fun L:ℝ=>(5*(1+2*A1))*(L^(1 - α)*q3 L)/L) atTop (𝓝 0):=by{
have h:(fun L:ℝ=>(5*(1+2*A1))*(L^(1 - α)*q3 L)/L) =ᶠ[atTop]
  fun L=>(5*(1+2*A1))*(q3 L/L^α):=
 (Filter.eventually_gt_atTop (0:ℝ)).mono fun L hL=>by
  dsimp only;rw[m9 hL,za];field_simp [hL.ne',(wx hL α).ne']
simpa using ((isLittleO_log_rpow_atTop h9).tendsto_div_nhds_zero.const_mul (5*(1+2*A1))).congr' h.symm}
 filter_upwards [l.eventually (hg.eventually (gt_mem_nhds (by positivity:0< i/4))),
  l.eventually (hi.eventually (gt_mem_nhds (by positivity:0< i/4))),
  l.eventually (hj.eventually (gt_mem_nhds (by positivity:0< i/4))),
  l.eventually (hl.eventually (gt_mem_nhds (by positivity:0< i/4))),
  l.eventually_ge_atTop (2:ℝ),Filter.eventually_ge_atTop 16] with X h1 h2 h3 h4 hL2 hX16
 dsimp only;set L:=q3 (X:ℝ);have o:0< L:=by linarith
 have v:(0:ℝ)<(X:ℝ):=by exact_mod_cast (by omega:0< X)
 have h8:L/L^α=L^(1 - α):=by rw[m9 o,za]
 have ho:1<=L^(1 - α):=y9 (by linarith) (by linarith)
 have hp:L^(1 - α)<=L:=by
  simpa[za] using qg (by linarith:(1:ℝ)<=L) (by linarith:1 - α<=1)
 have h6:q3 (2*(4*L^(1 - α)+1))<=q3 10+q3 L:=
  (we (by positivity) (by linarith:2*(4*L^(1 - α)+1)<=10*L)).trans_eq
   (dv (by norm_num) o.ne')
 have h7:q3 (4*C_HM*(2:ℝ)^(q0a Θ+eps))+2*L^β+(4*L^(1 - α)+1)*(q3 (2*(4*L^(1 - α)+1))+2*A1*q3 L)<=c0+2*L^β+(5*q3 10)*L^(1 - α)+(5*(1+2*A1))*(L^(1 - α)*q3 L):=by{
have hb:q3 (4*C_HM*(2:ℝ)^(q0a Θ+eps))<=c0:=sz _
have hf:=ql (by linarith:4*L^(1 - α)+1<=5*L^(1 - α))
 (by linarith:q3 (2*(4*L^(1 - α)+1))+2*A1*q3 L<=q3 10+(1+2*A1)*q3 L)
 (fk (w7 (by linarith)) (qs (by positivity) (w7 (by linarith)))) (by positivity)
linarith}
 have z:(c0+2*L^β+(5*q3 10)*L^(1 - α)+(5*(1+2*A1))*(L^(1 - α)*q3 L))/L< i:=by{
rw[show (c0+2*L^β+(5*q3 10)*L^(1 - α)+(5*(1+2*A1))*(L^(1 - α)*q3 L))/L=
 c0/L+2*L^β/L+(5*q3 10)*L^(1 - α)/L+(5*(1+2*A1))*(L^(1 - α)*q3 L)/L by ring]
linarith}
 have h0:q3 (4*C_HM*(2:ℝ)^(q0a Θ+eps))+2*L^β+(4*L^(1 - α)+1)*(q3 (2*(4*L^(1 - α)+1))+2*A1*q3 L)+3*eps*L<=(δ0*(1 - Θ)/4)*L:=by have:=(ma o).mp z;dsimp only[i] at this;linarith
 rw[show 4*C_HM*(2:ℝ)^(q0a Θ+eps)*qb (2*L^β+(4*L/L^α+1)*(q3 (2*(4*L/L^α+1))+2*A1*q3 L))*(X:ℝ)^(3*eps)=qb (q3 (4*C_HM*(2:ℝ)^(q0a Θ+eps))+2*L^β+(4*L^(1 - α)+1)*(q3 (2*(4*L^(1 - α)+1))+2*A1*q3 L)+3*eps*L) by
    rw[fe (4:ℝ) L (L^α),h8];simp only[bx,cl (by positivity:0<4*C_HM*(2:ℝ)^(q0a Θ+eps))]
    rw[gv v,wy L (3*eps)];ring,
  gv v,wy L (δ0*(1 - Θ)/4)]
 exact w9.mpr h0
private lemma qik {X h j_dec:ℕ} {L A0 C_beta K_h C_eta C_P C_B CFj A:ℝ}
  (kd:16<=X) (k0:1<=h) (hL_eq:q3 (X:ℝ)=L) (h7:4<=L)
  (hv:0<=A0) (_j2:0<=C_beta) (jb:0< K_h) (_ja:0<=C_eta) (_u2:0<=C_P)
  (_u1:0<=C_B) (k2:0<=CFj) (hf:2<=j_dec)
  (he:L^A0<=(X:ℝ)) (ho:(h:ℝ)<=(X:ℝ)^(2:ℕ))
  (hg:(11*A0+2*C_beta+8)+max A 0+3<=(j_dec:ℝ)-1)
  (hw:4*(4*CFj*(6/((j_dec:ℝ)-1))^2*((C_eta*3*C_P)^2*(4*(4*K_h+1)*64+K_h*32*2)+2*(C_B^2*(4*(4*K_h+1)*64)))+1)<=L) :
  let A_pos:ℝ:=max A 0;let P_exp:ℝ:=11*A0+2*C_beta+8;let B1:ℝ:=3*L^(A0+2);let Δ:ℝ:=L^(-((P_exp+A_pos+3)/2));let M_sup:ℝ:=L^(-((P_exp+A_pos+4)/2))
  4*(L^A0)^7*CFj*(6*L^A0/((j_dec:ℝ)-1))^2*((C_eta*(3*L^A0)*(C_P*L))^2*(Δ^2*(4*(L^C_beta)^2*(4*K_h+1)*(1+q3 ((4*X:ℕ):ℝ))^3)+K_h*(2*q3 ((⌊L^A0⌋₊*h:ℕ):ℝ)+2)*M_sup^2*(L^C_beta)^2*(1+1))+2*(C_B^2*(4*(L^C_beta)^2*(4*K_h+1)*(1+q3 ((4*X:ℕ):ℝ))^3))*(1+B1/(3*L^A0))^(1-(j_dec:ℝ)))<=L^(-A):=by
 intro A_pos P_exp B1 Δ M_sup;let K_pre:ℝ:=4*CFj*(6/((j_dec:ℝ)-1))^2*((C_eta*3*C_P)^2*(4*(4*K_h+1)*64+K_h*32*2)+2*(C_B^2*(4*(4*K_h+1)*64)))+1;have i:0< L:=by linarith only [h7]
 have l:(1:ℝ)<=L:=by linarith only [h7]
 have h4:(0:ℝ)<(X:ℝ):=by exact_mod_cast (by omega:0< X)
 have v:(1+q3 ((4*X:ℕ):ℝ))^3<=64*L^(3:ℕ):=by{
have hp:q3 4<=L:=by rw[<-hL_eq];exact we (by norm_num) (by exact_mod_cast (by omega:4<=X))
have h5:q3 ((4*X:ℕ):ℝ)=q3 4+L:=by
 rw[zj,l4,dv (by norm_num) h4.ne',hL_eq]
calc
 (1+q3 ((4*X:ℕ):ℝ))^3<=(4*L)^3:=
  qp (by rw[h5];linarith [w7 (show (1:ℝ)<=4 by norm_num)])
   (by rw[h5];linarith only [hp,h7]) 3
 _ = 64*L^(3:ℕ):=by ring}
 have hd:2*q3 ((⌊L^A0⌋₊*h:ℕ):ℝ)+2<=32*L:=by{
have h1:((⌊L^A0⌋₊*h:ℕ):ℝ)<=(X:ℝ)^(3:ℕ):=by
 rw[zj];exact (ql ((zu (by positivity)).trans he) ho (qf _) h4.le).trans_eq (by ring)
have h2:q3 ((⌊L^A0⌋₊*h:ℕ):ℝ)<=3*L:=by
 have hz:0< ⌊L^A0⌋₊*h:=yf (ar.mpr (y9 l hv)) k0;have hy:=we (by exact_mod_cast hz) h1
 rw[bf,hL_eq] at hy;norm_num at hy;rwa[zj]
linarith only [h2,h7]}
 have z:(1+B1/(3*L^A0))^(1-(j_dec:ℝ))<=L^(-(P_exp+A_pos+3)):=by{
have hl:B1/(3*L^A0)=L^(2:ℝ):=by dsimp only[B1];rw[vh i];field_simp [(wx i A0).ne']
have hn:L<=1+B1/(3*L^A0):=by
 rw[hl,show L^(2:ℝ)=L^(2:ℕ) by exact_mod_cast qq L 2];nlinarith only [h7]
have k1:(2:ℝ)<=(j_dec:ℝ):=by exact_mod_cast hf
exact (cw i hn (by linarith only [k1])).trans
 (qg l (by dsimp only[P_exp,A_pos];linarith only [hg]))}
 have hΔ2:Δ^2=L^(-(P_exp+A_pos+3)):=by dsimp only[Δ];rw[<-qq,<-z3 i.le];congr 1;push_cast;ring
 have ji:M_sup^2=L^(-(P_exp+A_pos+4)):=by dsimp only[M_sup];rw[<-qq,<-z3 i.le];congr 1;push_cast;ring
 have hm:L*M_sup^2=L^(-(P_exp+A_pos+3)):=by rw[ji,wy,<-Real.rpow_add_one i.ne'];congr 1;ring
 have h6:1<=L^A0:=y9 l hv
 have o:(L^A0)^11*(L^C_beta)^2*L^(5:ℕ)<=L^P_exp:=by
  rw[<-qq (L^A0) 11,<-z3 i.le,← qq (L^C_beta) 2,<-z3 i.le,← qq L 5,<-vh i,<-vh i];exact qg l (by dsimp only[P_exp];push_cast;linarith)
 have h3:(L^A0)^9*(L^C_beta)^2*L^(3:ℕ)<=L^P_exp:=
  (ql (q7 (gg h6 (by norm_num)) (z4 _))
   (gg l (by norm_num)) (by positivity) (by positivity)).trans o
 have h8 :Δ^2*(4*(L^C_beta)^2*(4*K_h+1)*(1+q3 ((4*X:ℕ):ℝ))^3)+K_h*(2*q3 ((⌊L^A0⌋₊*h:ℕ):ℝ)+2)*M_sup^2*(L^C_beta)^2*(1+1)<=(4*(4*K_h+1)*64+K_h*32*2)*((L^C_beta)^2*L^(3:ℕ))*L^(-(P_exp+A_pos+3)):=by{
have ha:Δ^2*(4*(L^C_beta)^2*(4*K_h+1)*(1+q3 ((4*X:ℕ):ℝ))^3)<=(4*(4*K_h+1)*64)*((L^C_beta)^2*L^(3:ℕ))*L^(-(P_exp+A_pos+3)):=by
 rw[hΔ2];have h1:=q5 v (by positivity:0<=4*(L^C_beta)^2*(4*K_h+1))
 have h2:=q5 h1 (vg i.le (-(P_exp+A_pos+3)));linarith only [h2]
have hb:K_h*(2*q3 ((⌊L^A0⌋₊*h:ℕ):ℝ)+2)*M_sup^2*(L^C_beta)^2*(1+1)<=(K_h*32*2)*((L^C_beta)^2*L^(3:ℕ))*L^(-(P_exp+A_pos+3)):=by{
have hr:(1:ℝ)<=L^(3:ℕ):=gi l
calc
 _ <=K_h*(32*L)*M_sup^2*(L^C_beta)^2*2:=by{
have h1:=q5 hd jb.le;have h2:=q7 h1 (by positivity:0<=M_sup^2*(L^C_beta)^2*2)
linarith only [h2]}
 _ = (K_h*32*2)*((L^C_beta)^2*1)*(L*M_sup^2):=by ring
 _ <=(K_h*32*2)*((L^C_beta)^2*L^(3:ℕ))*L^(-(P_exp+A_pos+3)):=by{
rw[hm]
exact q7 (q5
 (q5 hr (z4 _)) (by positivity)) (by positivity)}}
linarith only [ha,hb]}
 have h9 :2*(C_B^2*(4*(L^C_beta)^2*(4*K_h+1)*(1+q3 ((4*X:ℕ):ℝ))^3))*(1+B1/(3*L^A0))^(1-(j_dec:ℝ))<=(2*(C_B^2*(4*(4*K_h+1)*64)))*((L^C_beta)^2*L^(3:ℕ))*L^(-(P_exp+A_pos+3)):=by{
have ha:=q5 v (by positivity:0<=2*(C_B^2*(4*(L^C_beta)^2*(4*K_h+1))))
have hb:=ql ha z (by positivity) (by positivity)
linarith only [hb]}
 have hi :4*(L^A0)^7*CFj*(6*L^A0/((j_dec:ℝ)-1))^2*((C_eta*(3*L^A0)*(C_P*L))^2*(Δ^2*(4*(L^C_beta)^2*(4*K_h+1)*(1+q3 ((4*X:ℕ):ℝ))^3)+K_h*(2*q3 ((⌊L^A0⌋₊*h:ℕ):ℝ)+2)*M_sup^2*(L^C_beta)^2*(1+1)))<=(4*CFj*(6/((j_dec:ℝ)-1))^2*((C_eta*3*C_P)^2*(4*(4*K_h+1)*64+K_h*32*2)))*L^P_exp*L^(-(P_exp+A_pos+3)):=by{
calc
 _ <=4*(L^A0)^7*CFj*(6*L^A0/((j_dec:ℝ)-1))^2*((C_eta*(3*L^A0)*(C_P*L))^2*((4*(4*K_h+1)*64+K_h*32*2)*((L^C_beta)^2*L^(3:ℕ))*L^(-(P_exp+A_pos+3)))):=
   q5 (q5 h8 (z4 _)) (by positivity)
 _ = (4*CFj*(6/((j_dec:ℝ)-1))^2*((C_eta*3*C_P)^2*(4*(4*K_h+1)*64+K_h*32*2)))*
   ((L^A0)^11*(L^C_beta)^2*L^(5:ℕ))*L^(-(P_exp+A_pos+3)):=by ring
 _ <=_:=q7 (q5 o (by positivity)) (by positivity)}
 have hj :4*(L^A0)^7*CFj*(6*L^A0/((j_dec:ℝ)-1))^2*(2*(C_B^2*(4*(L^C_beta)^2*(4*K_h+1)*(1+q3 ((4*X:ℕ):ℝ))^3))*(1+B1/(3*L^A0))^(1-(j_dec:ℝ)))<=(4*CFj*(6/((j_dec:ℝ)-1))^2*(2*(C_B^2*(4*(4*K_h+1)*64))))*L^P_exp*L^(-(P_exp+A_pos+3)):=by{
calc
 _ <=4*(L^A0)^7*CFj*(6*L^A0/((j_dec:ℝ)-1))^2*((2*(C_B^2*(4*(4*K_h+1)*64)))*((L^C_beta)^2*L^(3:ℕ))*
     L^(-(P_exp+A_pos+3))):=q5 h9 (by positivity)
 _ = (4*CFj*(6/((j_dec:ℝ)-1))^2*(2*(C_B^2*(4*(4*K_h+1)*64))))*
   ((L^A0)^9*(L^C_beta)^2*L^(3:ℕ))*L^(-(P_exp+A_pos+3)):=by ring
 _ <=_:=q7 (q5 h3 (by positivity)) (by positivity)}
 have j1 :4*(L^A0)^7*CFj*(6*L^A0/((j_dec:ℝ)-1))^2*((C_eta*(3*L^A0)*(C_P*L))^2*(Δ^2*(4*(L^C_beta)^2*(4*K_h+1)*(1+q3 ((4*X:ℕ):ℝ))^3)+K_h*(2*q3 ((⌊L^A0⌋₊*h:ℕ):ℝ)+2)*M_sup^2*(L^C_beta)^2*(1+1))+2*(C_B^2*(4*(L^C_beta)^2*(4*K_h+1)*(1+q3 ((4*X:ℕ):ℝ))^3))*(1+B1/(3*L^A0))^(1-(j_dec:ℝ)))<=K_pre*L^P_exp*L^(-(P_exp+A_pos+3)):=by
  have ht:0<=1*L^P_exp*L^(-(P_exp+A_pos+3)):=by positivity
  rw[sb];have j0:=zb hi hj;dsimp only[K_pre];linarith only [j0,ht]
 have h0:0< K_pre:=by dsimp only[K_pre];positivity
 calc
  _ <=K_pre*L^P_exp*L^(-(P_exp+A_pos+3)):=j1
  _ = K_pre*L^(-(A_pos+3)):=by{
rw[w8,<-vh i,show P_exp+-(P_exp+A_pos+3)=-(A_pos+3) by ring]}
  _ = (K_pre/L)*L^(-(A_pos+2)):=by{
rw[div_mul_eq_mul_div,fe,<-Real.rpow_sub_one i.ne',
 show -(A_pos+2)-1=-(A_pos+3) by ring]}
  _ <=1*L^(-A):=ql ((gm i).mpr (by dsimp only[K_pre];linarith only [hw,h0]))
    (qg l (by dsimp only[A_pos];linarith only [vk A 0]))
    (by positivity) wm
  _ = L^(-A):=zf _
private lemma qfb {Θ:ℝ} (hΘlo:1/2<=Θ) (hΘhi:Θ<1)
  (b4:q7f Θ)
  {A0 C_beta C_0 K_h C_eta C_P C_B δ0 α β ζ:ℝ} {C_F:ℕ->ℝ}
  (vu:0<=A0) (h8:0<=C_beta) (hC0:0<=C_0) (c1:0< K_h)
  (bi:0<=C_eta) (hCP:0<=C_P) (hCB:0<=C_B) (hCF:∀ j,0<=C_F j)
  (h7:0< δ0) (hα:0< α) (ct:α<=β) (f5:β<1/2)
  (_h0f:0< ζ) (hζ:ζ<1/2) (A:ℝ) :
  ∃ X0:ℕ,16<=X0/\∀ D:MajorArcInput,X0<=D.X->D.A0=A0->D.C_beta=C_beta->D.C_0=C_0->D.K_h=K_h->D.C_eta=C_eta->D.C_P=C_P->D.C_B=C_B->D.C_F=C_F->(D.X:ℝ)^δ0<=(D.M:ℝ)->(D.X:ℝ)^δ0<=(D.N:ℝ)->(D.h:ℝ)<=(D.X:ℝ)^(2:ℕ)->(D.Z:ℝ)<=qb (D.L^ζ)->(∀ P∈D.dyadP,qb (D.L^α)<=(P:ℝ)/\(P:ℝ)<=qb (2*D.L^β))->‖q8l D‖<=(D.X:ℝ)*D.Y*D.L^(-A):=by
 have h1mΘ:0<1 - Θ:=by linarith
 let i:ℝ:=min (δ0*(1 - Θ)/(64*(C_0+5))) ((1 - Θ)/64);have hv:0< i:=lt_min (by positivity) (by positivity)
 have up:(4+C_0)*i<=δ0*(1 - Θ)/64:=by{
have h1:i<=δ0*(1 - Θ)/(64*(C_0+5)):=la _ _
have h2:(4+C_0)*i<=(4+C_0)*(δ0*(1 - Θ)/(64*(C_0+5))):=
 q5 h1 (by linarith)
have h3:(4+C_0)/(C_0+5)<=1:=by rw[gm (by linarith)];linarith
calc
 (4+C_0)*i<=((4+C_0)/(C_0+5))*(δ0*(1 - Θ)/64):=by{
convert h2 using 1
rw[div_mul_div_comm,wy (C_0+5) 64];ring}
 _ <=1*(δ0*(1 - Θ)/64):=q7 h3 (by positivity)
 _ = δ0*(1 - Θ)/64:=zf _}
 have v1:δ0*i<=δ0*(1 - Θ)/64:=by{
have h1:i<=(1 - Θ)/64:=fx _ _
calc
 δ0*i<=δ0*((1 - Θ)/64):=q5 h1 h7.le
 _ = δ0*(1 - Θ)/64:=by ring}
 have wt:3*i<=3*δ0*(1 - Θ)/64:=by{
have h1:i<=δ0*(1 - Θ)/(64*(C_0+5)):=la _ _;have h2:1/(C_0+5)<=1:=by rw[gm (by linarith)];linarith
calc
 3*i<=3*(δ0*(1 - Θ)/(64*(C_0+5))):=q5 h1 (by norm_num)
 _ = (1/(C_0+5))*(3*δ0*(1 - Θ)/64):=by rw[div_mul_div_comm,zf,wy (C_0+5) 64];ring
 _ <=1*(3*δ0*(1 - Θ)/64):=q7 h2 (by positivity)
 _ = 3*δ0*(1 - Θ)/64:=zf _}
 obtain ⟨C_HM,d3,kd⟩:=qhj hΘlo hΘhi b4 hv;obtain ⟨C_M,hCM,j0⟩:=qfp hΘlo hΘhi b4 hv;let A_pos:ℝ:=max A 0;let P_exp:ℝ:=11*A0+2*C_beta+8;let h0:ℕ:=Nat.ceil (P_exp+A_pos+3)+2;have hw:2<=h0:=by omega
 have a0:P_exp+A_pos+3<=(h0:ℝ)-1:=by
  have h1:=Nat.le_ceil (P_exp+A_pos+3);have h2:(h0:ℝ)=(Nat.ceil (P_exp+A_pos+3):ℝ)+2:=by dsimp only[h0];push_cast;ring
  linarith only [h1,h2]
 let A1:ℝ:=(P_exp+A_pos+3)/2;let A2:ℝ:=(P_exp+A_pos+4)/2;have jt:0< A1:=by dsimp only[A1,P_exp,A_pos];linarith only [vu,h8,vf A 0]
 have k0:0< A2:=by dsimp only[A2,P_exp,A_pos];linarith only [vu,h8,vf A 0]
 let K_pre:ℝ:=4*C_F h0*(6/((h0:ℝ)-1))^2*((C_eta*3*C_P)^2*(4*(4*K_h+1)*64+K_h*32*2)+2*(C_B^2*(4*(4*K_h+1)*64)))+1
 have k2:=qkr (Θ:=Θ) (A0:=A0) (C_0:=C_0) (K_h:=K_h)
  (δ0:=δ0) (β:=β) (K_pre:=K_pre) h1mΘ vu hC0 c1 h7 f5
 have k1:=qmc h1mΘ h7 hζ (y6 zero_lt_one hCM) k0 up v1;have w0:=qn2 h1mΘ h7 hα ct f5 (y6 zero_lt_one d3) jt wt;obtain ⟨X0,hX0⟩:=Filter.eventually_atTop.mp (k2.and (k1.and w0));refine ⟨max 16 X0,vk _ _,?_⟩;intro D hIX hIA0 hICbeta hIC0 hIKh hICeta hICP hICB hICF hM_ge hN_ge hh_le hZ_le hP_range;obtain ⟨⟨⟨dt,h9⟩,⟨hLA0_X,hB1_X⟩,⟨hP_Kh,_⟩⟩,hMob_ev,hHM_ev⟩:=hX0 D.X (c9 (vf 16 X0) hIX);have hL_eq:q3 (D.X:ℝ)=D.L:=D.hL_eq.symm;rw[hL_eq] at h9 hLA0_X hB1_X hP_Kh hMob_ev hHM_ev;have c2:4<=D.L:=(vk 4 _).trans ((vf _ _).trans h9);have dq:4*K_pre<=D.L:=(vk _ _).trans h9;have l:0< D.L:=by linarith only [c2]
 have w1:(1:ℝ)<=D.L:=by linarith only [c2]
 have z:(0:ℝ)<(D.X:ℝ):=by exact_mod_cast (by omega:0< D.X)
 let B1:ℝ:=3*D.L^(A0+2);let Δ:ℝ:=D.L^(-A1);let M_sup:ℝ:=D.L^(-A2);let T:ℕ:=max 1 ⌊(D.X:ℝ)^(δ0*(1 - Θ)/16)⌋₊;have vw:0<=B1:=by dsimp only[B1];positivity
 have hΔ_pos:0< Δ:=wx l _;have j1:0<=M_sup:=(wx l _).le
 have hz:∀ q∈q9 1 ⌊D.L^D.A0⌋₊,∀ (χ:DirichletCharacter ℂ (q*D.h)) (s_v t:ℝ),(s_v=D.v0\/s_v=-D.v0)->|t|<=2*B1->‖q2w D.M D.h D.Z s_v (q*D.h) χ t‖<=M_sup:=by{
intro q hq χ s_v t hsv ht;have ji:1<=q:=(qk.mp hq).1
have:NeZero q:=⟨by omega⟩
have:NeZero D.h:=⟨by have:=D.hh_pos;omega⟩
have:NeZero (q*D.h):=⟨gw (NeZero.ne q) (NeZero.ne D.h)⟩
have uf:T<=D.M:=
 ty D.hM_pos (Nat.floor_le_of_le ((qg (by exact_mod_cast (by omega:1<=D.X))
   (by nlinarith only [h7,hΘlo,hΘhi])).trans hM_ge))
have js:q2w D.M D.h D.Z s_v (q*D.h) χ t=(D.M:ℂ)⁻¹*∑ m∈q8 D.M (2*D.M),χ (m:ZMod (q*D.h))*(if m.Coprime 1 then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 D.Z m*(m:ℂ)^(((t+s_v:ℝ):ℂ)*I):=by
 unfold q2w;refine qt ((D.M:ℂ)⁻¹*·) (q6 rfl fun m _=>?_)
 by_cases e2:m.Coprime D.h
 . simp[e2]
 . have f4:¬ IsUnit (m:ZMod (q*D.h)):=fun hu=>e2 (db.mp ((ya m (q*D.h)).mp hu)).2;rw[r7 χ f4];simp
rw[js];have bb:=j0 (q*D.h) 1 D.M D.Z T D.hM_pos D.hZ_ge (vk 1 _) uf χ (t+s_v);simp only[b8,wh] at bb;have h5:q<=⌊D.L^A0⌋₊:=by rw[<-hIA0];exact (qk.mp hq).2
have hn:(q:ℝ)<=(D.X:ℝ):=((kn.mpr h5).trans (zu (vg l.le A0))).trans hLA0_X
have b0:|s_v|<=(D.X:ℝ)^C_0:=by
 rcases hsv with rfl | rfl <;> simpa[hIC0,mi] using D.hv0_le
have vt:2+|t+s_v|<=(D.X:ℝ)^(C_0+1):=by have e1:=lf t s_v;dsimp only[B1] at ht;linarith only [e1,ht,b0,hB1_X]
have h4:((q*D.h:ℕ):ℝ)*(2+|t+s_v|)<=(D.X:ℝ)^(4+C_0):=by{
rw[zj]
calc
  (q:ℝ)*(D.h:ℝ)*(2+|t+s_v|)
    <= ((D.X:ℝ)*(D.X:ℝ)^(2:ℕ))*(D.X:ℝ)^(C_0+1):=
     ql (ql hn hh_le (qf _) z.le) vt (by positivity) (by positivity)
  _ = (D.X:ℝ)^(4+C_0):=by{
rw[show (D.X:ℝ)*(D.X:ℝ)^(2:ℕ)=(D.X:ℝ)^(3:ℝ) by norm_cast;ring,
 ← vh z];congr 1;ring}}
have u1:((2*D.M:ℕ):ℝ)^(q0a Θ+i)/(D.M:ℝ)<=(2:ℝ)^(q0a Θ+i)*((D.X:ℝ)^δ0)^(q0a Θ+i-1):=by{
have hM_pos:(0:ℝ)<(D.M:ℝ):=by exact_mod_cast D.hM_pos
rw[show ((2*D.M:ℕ):ℝ)=2*(D.M:ℝ) by push_cast;ring,
  Real.mul_rpow (by norm_num) hM_pos.le,fe,
  show (D.M:ℝ)^(q0a Θ+i)/(D.M:ℝ)=(D.M:ℝ)^(q0a Θ+i-1) by
   rw[m9 hM_pos,za]]
refine q5 (cw (by positivity) hM_ge ?_) (by positivity)
have uv:i<=(1 - Θ)/64:=fx _ _;dsimp only[q0a];linarith only [uv,h1mΘ]}
have hm:0< q3 (D.Z:ℝ):=fb (by exact_mod_cast (by have:=D.hZ_ge;omega:1< D.Z))
have jb:q3 (D.Z:ℝ)<=D.L^ζ:=
 (we (by exact_mod_cast (by have:=D.hZ_ge;omega:0< D.Z)) hZ_le).trans_eq (cm _)
have ha:(T:ℝ)^(-(1/q3 (D.Z:ℝ)))<=(T:ℝ)^(-(1/D.L^ζ)):=
 qg (by exact_mod_cast (vk 1 _ : 1<=T))
   (by linarith only [gh hm jb])
have h1:2*C_M*(((q*D.h:ℕ):ℝ)*(2+|t+s_v|))^i*(T:ℝ)*((2*D.M:ℕ):ℝ)^(q0a Θ+i)/(D.M:ℝ)<=2*C_M*((D.X:ℝ)^(4+C_0))^i*(T:ℝ)*(2:ℝ)^(q0a Θ+i)*((D.X:ℝ)^δ0)^(q0a Θ+i-1):=by{
rw[show 2*C_M*(((q*D.h:ℕ):ℝ)*(2+|t+s_v|))^i*(T:ℝ)*((2*D.M:ℕ):ℝ)^(q0a Θ+i)/(D.M:ℝ)=2*C_M*(((q*D.h:ℕ):ℝ)*(2+|t+s_v|))^i*(T:ℝ)*
    (((2*D.M:ℕ):ℝ)^(q0a Θ+i)/(D.M:ℝ)) by ring]
calc
  _ <=2*C_M*((D.X:ℝ)^(4+C_0))^i*(T:ℝ)*((2:ℝ)^(q0a Θ+i)*((D.X:ℝ)^δ0)^(q0a Θ+i-1)):=ql (q7 (q5
     (z2 (by positivity) h4 hv.le) (by positivity)) (by positivity))
     u1 (by positivity) (by positivity)
  _ = _:=by ring}
have h2:192*qb 6*(D.Z:ℝ)^6*(T:ℝ)^(-(1/q3 (D.Z:ℝ)))<=192*qb 6*(qb (D.L^ζ))^6*(T:ℝ)^(-(1/D.L^ζ)):=
 ql (q5 (qp (qf _) hZ_le 6) (by positivity))
   ha (by positivity) (by positivity)
have u3:(T:ℝ)=max 1 (⌊(D.X:ℝ)^(δ0*(1 - Θ)/16)⌋₊:ℝ):=by dsimp[T];push_cast;rfl
exact bb.trans ((zb h1 h2).trans (by rw[u3];exact hMob_ev))}
 have hj:∀ q∈q9 1 ⌊D.L^D.A0⌋₊,∀ P∈D.dyadP,∀ (ψ:DirichletCharacter ℂ q) (t ξ:ℝ),
     |t|<=2*B1->∀ (β':ℕ->ℂ),(∀ n∈q8 D.N (2*D.N),‖β' n‖<=D.L^D.C_beta)->
      let Xbad:=qa.filter fun χ:DirichletCharacter ℂ (q*D.h)=>Δ<‖q2l (D.S_P P) (D.v_P P) (q*D.h)
        (χ*qj (v6 q D.h) ψ) (t+ξ)‖
      (∑ χ∈Xbad,‖q30 D.N β' (q*D.h) χ t‖^2)<=(D.L^D.C_beta)^2*(1+1):=by
  intro q hq P hP ψ t ξ _ β' hβ';dsimp only;have ji:1<=q:=(qk.mp hq).1
  have:NeZero q:=⟨by omega⟩
  have:NeZero D.h:=⟨by have:=D.hh_pos;omega⟩
  have:NeZero (q*D.h):=⟨gw (NeZero.ne q) (NeZero.ne D.h)⟩
  let Xbad:=qa.filter fun χ:DirichletCharacter ℂ (q*D.h)=>Δ<‖q2l (D.S_P P) (D.v_P P) (q*D.h)
     (χ*qj (v6 q D.h) ψ) (t+ξ)‖
  let Xbad0:=qa.filter fun χ:DirichletCharacter ℂ (q*D.h)=>Δ<‖q2l (D.S_P P) (D.v_P P) (q*D.h) χ (t+ξ)‖
  have ja:Xbad.card=Xbad0.card:=by{
refine cz (fun χ _=>χ*qj (v6 q D.h) ψ) ?_ ?_ ?_
. intro χ cv;simpa[Xbad,Xbad0] using cv
. intro a _ b _ hab;exact mul_right_cancel hab
. intro χ cv
  refine ⟨χ*(qj (v6 q D.h) ψ)⁻¹,?_,by rw[w8,uz,wh]⟩
  simpa[Xbad,Xbad0,w8] using cv}
  have c3:=(hP_range P hP).1;have u2:=(hP_range P hP).2;have hP2:2<=P:=(D.h_S_P P hP).1
  have hi:((2*P:ℕ):ℝ)<=((q*D.h:ℕ):ℝ):=by
   have h1:((2*P:ℕ):ℝ)<=2*qb (2*D.L^β):=(by push_cast;linarith only [u2]);have h2:(D.X:ℝ)/K_h<=(D.h:ℝ):=(by rw[vy c1,<-hIKh];have hr:=D.h_ratio;linarith only [hr]);have h3:(D.h:ℝ)<=((q*D.h:ℕ):ℝ):=(by exact_mod_cast m4 D.h ji);linarith only [h1,hP_Kh,h2,h3]
  have v:0< q3 ((2*P:ℕ):ℝ):=fb (by exact_mod_cast (by omega:1<2*P))
  have hl:D.L^α<=q3 ((2*P:ℕ):ℝ):=(cm (D.L^α)).symm.trans_le (we (z1 _) (by
     have c4:(0:ℝ)<=(P:ℝ):=qf P;push_cast;linarith only [c3,c4]))
  let o:ℕ:=⌊q3 ((q*D.h:ℕ):ℝ)/q3 ((2*P:ℕ):ℝ)⌋₊
  have d1:1<=o:=ar.mpr ((lg v).mpr
   (we (by exact_mod_cast (by omega:0<2*P)) hi))
  have hf:(1:ℝ)<=((q*D.h:ℕ):ℝ):=by exact_mod_cast yf ji D.hh_pos
  have cs:(2*P)^o<=q*D.h:=by{
have he:=(wd v).mp (zu (yx (w7 hf) v.le));have hb:=w9.mpr he
rw[wy (o:ℝ),<-gv (by exact_mod_cast (by omega:0<2*P)),qq,
  cl (by exact_mod_cast yf ji D.hh_pos)] at hb
exact_mod_cast hb}
  have a4:((q*D.h:ℕ):ℝ)<=((2*P:ℕ):ℝ)^(o+1):=by{
have he:=(ma v).mp (gb (q3 ((q*D.h:ℕ):ℝ)/q3 ((2*P:ℕ):ℝ)));have hb:=w9.mpr he.le
rw[cl (by exact_mod_cast yf ji D.hh_pos),
  show ((o:ℝ)+1)*q3 ((2*P:ℕ):ℝ)=q3 ((2*P:ℕ):ℝ)*((o+1:ℕ):ℝ) by push_cast;ring,
  ← gv (by exact_mod_cast (by omega:0<2*P)),qq] at hb
exact hb}
  have h6:((q*D.h:ℕ):ℝ)<=(D.X:ℝ)^(3:ℕ):=by{
have h5:q<=⌊D.L^A0⌋₊:=(by rw[<-hIA0];exact (qk.mp hq).2);have hn:(q:ℝ)<=(D.X:ℝ):=((kn.mpr h5).trans (zu (vg l.le A0))).trans hLA0_X
rw[zj];calc
  (q:ℝ)*(D.h:ℝ)<=(D.X:ℝ)*(D.X:ℝ)^(2:ℕ):=ql hn hh_le (qf _) z.le
  _ = (D.X:ℝ)^(3:ℕ):=by ring}
  have hg:(o:ℝ)<=4*D.L/D.L^α+1:=by{
have hfl:=zu (yx (w7 hf) v.le)
have va:q3 ((q*D.h:ℕ):ℝ)<=3*D.L:=by
  have h1:=we (by exact_mod_cast yf ji D.hh_pos) h6
  rw[bf,hL_eq] at h1;norm_num at h1;rwa[zj]
have ug:=div_le_div₀ (by positivity) va (wx l α) hl
have g2:3*D.L/D.L^α<=4*D.L/D.L^α:=qm (by linarith only [l]) (by positivity)
linarith only [hfl,ug,g2]}
  have hbc:=qmx (Q:=q*D.h) hP2 d1 cs
   (fun p hp=>⟨((D.h_S_P P hP).2 p hp).1,((D.h_S_P P hP).2 p hp).2.1,((D.h_S_P P hP).2 p hp).2.2.1,((D.h_S_P P hP).2 p hp).2.2.2 q hq⟩)
   (D.h_v_P P hP) (t+ξ) hΔ_pos
  have j2:(Xbad.card:ℝ)<=2*qb (2*D.L^β+(4*D.L/D.L^α+1)*(q3 (2*(4*D.L/D.L^α+1))+2*A1*q3 D.L)):=by{
rw[ja];have w2:(0:ℝ)<(P:ℝ):=by exact_mod_cast (by omega:0< P)
have ab:(Xbad0.card:ℝ)<=(2*(P:ℝ))*((2*(o:ℝ))*D.L^(2*A1))^o:=by{
have hΔ2:Δ^(2*o)=(D.L^(2*A1))⁻¹^o:=by
 dsimp only[Δ];rw[pow_mul,<-qq (D.L^(-A1)) 2,<-z3 l.le,
  show -A1*(2:ℕ)=-(2*A1) by push_cast;ring,z8 l.le]
calc
 (Xbad0.card:ℝ)<=((q*D.h).totient:ℝ)*(o.factorial:ℝ)/(Δ^(2*o)*(P:ℝ)^o):=hbc
 _ <=((2*P:ℕ):ℝ)^(o+1)*(o:ℝ)^o/(Δ^(2*o)*(P:ℝ)^o):=qm (ql ((kn.mpr (Nat.totient_le (q*D.h))).trans a4)
    (by exact_mod_cast Nat.factorial_le_pow o) (by positivity) (by positivity)) (by positivity)
 _ = (2*(P:ℝ))*((2*(o:ℝ))*D.L^(2*A1))^o:=by{
rw[show ((2*P:ℕ):ℝ)=2*(P:ℝ) by push_cast;ring,hΔ2,pow_succ,b6,b6,inv_pow]
field_simp [w2.ne',(wx l (2*A1)).ne'];ring}}
have h4:(2*(o:ℝ))*D.L^(2*A1)<=qb (q3 (2*(4*D.L/D.L^α+1))+2*A1*q3 D.L):=by
  rw[bx,cl (by positivity),wy (2*A1) (q3 D.L),<-gv l]
  exact q7 (by linarith only [hg]) (by positivity)
have vc:((2*(o:ℝ))*D.L^(2*A1))^o<=qb ((4*D.L/D.L^α+1)*(q3 (2*(4*D.L/D.L^α+1))+2*A1*q3 D.L)):=by{
have v3:0<=q3 (2*(4*D.L/D.L^α+1))+2*A1*q3 D.L:=by
 have hnn:(0:ℝ)<=4*D.L/D.L^α:=yx (by linarith only [l]) (vg l.le α)
 exact fk (w7 (by linarith only [hnn]))
  (qs (by positivity) (w7 w1))
calc
 _ <=(qb (q3 (2*(4*D.L/D.L^α+1))+2*A1*q3 D.L))^o:=
    qp (by positivity) h4 o
 _ = qb ((o:ℝ)*(q3 (2*(4*D.L/D.L^α+1))+2*A1*q3 D.L)):=(gd _ _).symm
 _ <=_:=w9.mpr (q7 hg v3)}
calc
  (Xbad0.card:ℝ)<=2*(P:ℝ)*((2*(o:ℝ))*D.L^(2*A1))^o:=ab
  _ <=2*qb (2*D.L^β)*qb ((4*D.L/D.L^α+1)*(q3 (2*(4*D.L/D.L^α+1))+2*A1*q3 D.L)):=
    ql (q5 u2 (by norm_num)) vc (by positivity) (by positivity)
  _ = _:=by rw[bx];ring}
  have hHM:=kd (q*D.h) D.N D.hN_pos Xbad β' (D.L^D.C_beta) (vg l.le _) hβ' t;refine hHM.trans (q5 (zb zo ?_) (z4 _));have hN_pos:(0:ℝ)<(D.N:ℝ):=by exact_mod_cast D.hN_pos
  have f6:((2*D.N:ℕ):ℝ)^(q0a Θ+i)/(D.N:ℝ)<=(2:ℝ)^(q0a Θ+i)*(D.X:ℝ)^(-(δ0*(1 - Θ)/4)):=by{
rw[show ((2*D.N:ℕ):ℝ)=2*(D.N:ℝ) by push_cast;ring,
  Real.mul_rpow (by norm_num) hN_pos.le,fe,
  show (D.N:ℝ)^(q0a Θ+i)/(D.N:ℝ)=(D.N:ℝ)^(q0a Θ+i-1) by
   rw[m9 hN_pos,za]]
refine q5 ?_ (by positivity)
have hd:q0a Θ+i-1<= -((1 - Θ)/4):=by have wv:i<=(1 - Θ)/64:=fx _ _;dsimp only[q0a];linarith only [wv,h1mΘ]
calc
  (D.N:ℝ)^(q0a Θ+i-1)<=((D.X:ℝ)^δ0)^(q0a Θ+i-1):=
   cw (by positivity) hN_ge (by linarith only [hd,h1mΘ])
  _ = (D.X:ℝ)^(δ0*(q0a Θ+i-1)):=(z3 z.le _ _).symm
  _ <=(D.X:ℝ)^(-(δ0*(1 - Θ)/4)):=
   qg (by exact_mod_cast (by omega:1<=D.X)) (by nlinarith only [h7,hd])}
  have vi:((q*D.h:ℕ):ℝ)^i<=(D.X:ℝ)^(3*i):=by{
calc
  ((q*D.h:ℕ):ℝ)^i<=((D.X:ℝ)^(3:ℕ))^i:=z2 (by positivity) h6 hv.le
  _ = (D.X:ℝ)^(3*i):=by rw[<-qq,<-z3 z.le];push_cast;ring}
  rw[show 2*C_HM*(Xbad.card:ℝ)*((q*D.h:ℕ):ℝ)^i*((2*D.N:ℕ):ℝ)^(q0a Θ+i)/(D.N:ℝ)=
   2*C_HM*(Xbad.card:ℝ)*((q*D.h:ℕ):ℝ)^i*(((2*D.N:ℕ):ℝ)^(q0a Θ+i)/(D.N:ℝ)) by ring]
  calc
   _ <=(4*C_HM*(2:ℝ)^(q0a Θ+i)*qb (2*D.L^β+(4*D.L/D.L^α+1)*(q3 (2*(4*D.L/D.L^α+1))+2*A1*q3 D.L))*(D.X:ℝ)^(3*i))*(D.X:ℝ)^(-(δ0*(1 - Θ)/4)):=by{
have he:=ql (ql (q5 j2 (by positivity:(0:ℝ)<=2*C_HM)) vi (by positivity) (by positivity))
 f6 (by positivity) (by positivity)
exact he.trans_eq (by ring)}
   _ <=(D.X:ℝ)^(δ0*(1 - Θ)/4)*(D.X:ℝ)^(-(δ0*(1 - Θ)/4)):=
      q7 hHM_ev (by positivity)
   _ = 1:=by rw[<-vh z,add_neg_cancel,cj]
 have hy:=qhn D hw vw hΔ_pos j1 wm hz hj;rw[hIA0,hICbeta,hIKh,hICeta,hICP,hICB,hICF] at hy;exact hy.trans (q5 (qik dt D.hh_pos hL_eq c2 vu h8 c1 bi hCP hCB (hCF h0) hw hLA0_X hh_le a0 dq) (qs z.le D.hY_pos.le))
private lemma qn3 {X0_maj x0_rec Ch:ℕ} {A0:ℝ} (_hl:0<=A0) :∀ᶠ x:ℕ in atTop,(max (max 16 (4*X0_maj)) (max x0_rec (16*Ch))<=x/\max 8 (2*q3 4)<=q3 (x:ℝ))/\((q3 (x:ℝ))^(3/10:ℝ)<=(q3 (x:ℝ)/2)^(1/3:ℝ)/\q3 9<=(q3 (x:ℝ))^(3/10:ℝ))/\(max 16 (32*((2*q3 (x:ℝ))^A0)^3+32)< qb ((q3 (x:ℝ))^(1/10:ℝ)))/\((2*q3 (x:ℝ))^(1/12:ℝ)+q3 4<=(q3 (x:ℝ))^(1/10:ℝ)/\(q3 (x:ℝ))^(1/5:ℝ)<=2*(q3 (x:ℝ)/2)^(1/4:ℝ)/\(q3 (x:ℝ))^(1/5:ℝ)/q3 2+2<=2*(q3 (x:ℝ)/2)):=by{
have o:Tendsto (fun x:ℕ=>q3 (x:ℝ)) atTop atTop:=cx.comp tendsto_natCast_atTop_atTop;have h3:∀ᶠ x:ℕ in atTop,max (max 16 (4*X0_maj)) (max x0_rec (16*Ch))<=x/\max 8 (2*q3 4)<=q3 (x:ℝ):=(Filter.eventually_ge_atTop _).and (o.eventually_ge_atTop _)
have h4:∀ᶠ x:ℕ in atTop,(q3 (x:ℝ))^(3/10:ℝ)<=(q3 (x:ℝ)/2)^(1/3:ℝ)/\q3 9<=(q3 (x:ℝ))^(3/10:ℝ):=by{
have z:Tendsto (fun L:ℝ=>L^(1/30:ℝ)) atTop atTop:=tendsto_rpow_atTop (by norm_num)
have h0:Tendsto (fun L:ℝ=>L^(3/10:ℝ)) atTop atTop:=tendsto_rpow_atTop (by norm_num)
filter_upwards [o.eventually (z.eventually_ge_atTop ((2:ℝ)^(1/3:ℝ))),o.eventually (h0.eventually_ge_atTop (q3 9)),o.eventually_ge_atTop 2] with x hx1 hx2 hL2
have l:0< q3 (x:ℝ):=by linarith
refine ⟨?_,hx2⟩;rw[Real.div_rpow l.le (by norm_num),wd (by positivity)]
calc
  (q3 (x:ℝ))^(3/10:ℝ)*(2:ℝ)^(1/3:ℝ)
    <= (q3 (x:ℝ))^(3/10:ℝ)*(q3 (x:ℝ))^(1/30:ℝ):=
     q5 hx1 (by positivity)
  _ = (q3 (x:ℝ))^(1/3:ℝ):=by rw[<-vh l];congr 1;norm_num}
have h5:∀ᶠ x:ℕ in atTop,max 16 (32*((2*q3 (x:ℝ))^A0)^3+32)< qb ((q3 (x:ℝ))^(1/10:ℝ)):=by{
let v:ℕ:=⌈3*A0⌉₊+1
have h9:Tendsto (fun L:ℝ=>(L^(1/10:ℝ))^(10*v+1)/(wa (10*v+1):ℝ)/L^v) atTop atTop:=by{
have hb:(fun L:ℝ=>(L^(1/10:ℝ))^(10*v+1)/(wa (10*v+1):ℝ)/L^v) =ᶠ[atTop] fun L:ℝ=>(wa (10*v+1):ℝ)⁻¹*L^(1/10:ℝ):=(Filter.eventually_gt_atTop (0:ℝ)).mono fun L hL=>by
  dsimp only;rw[<-qq (L^(1/10:ℝ)),<-z3 hL.le,← qq L v,div_div,wy (wa _ : ℝ),<-div_div,← m9 hL,z7,wy];congr 2;push_cast;ring
exact (sm (by positivity) (tendsto_rpow_atTop (by norm_num:(0:ℝ)<1/10))).congr' hb.symm}
filter_upwards [o.eventually (h9.eventually_ge_atTop (32*(2:ℝ)^(3*A0)+64)),o.eventually_ge_atTop 2] with x hx hL2
have l:0< q3 (x:ℝ):=by linarith
have h7:1<=q3 (x:ℝ):=by linarith
have h8:((q3 (x:ℝ))^(1/10:ℝ))^(10*v+1)/(wa (10*v+1):ℝ)<=qb ((q3 (x:ℝ))^(1/10:ℝ)):=by
  have h1:=kv (vg l.le (1/10:ℝ)) (10*v+2);exact (gn (fun i _=>by positivity) (vv.mpr (by omega))).trans h1
have hi:((2*q3 (x:ℝ))^A0)^3<=(2:ℝ)^(3*A0)*(q3 (x:ℝ))^v:=by{
rw[Real.mul_rpow (by norm_num) l.le,b6,<-qq ((2:ℝ)^A0) 3,
 ← z3 (by norm_num),<-qq ((q3 (x:ℝ))^A0) 3,
 ← z3 l.le,show A0*(3:ℕ)=3*A0 by push_cast;ring,<-qq]
refine q5 (qg h7 ?_) (by positivity)
have:=Nat.le_ceil (3*A0);dsimp[v];push_cast;linarith}
have hm:=(wd (n8 l v)).mp hx;have hg:1<=(q3 (x:ℝ))^v:=gi h7
have hj:max 16 (32*((2*q3 (x:ℝ))^A0)^3+32) < (32*(2:ℝ)^(3*A0)+64)*(q3 (x:ℝ))^v:=by
  rw[max_lt_iff];constructor <;> nlinarith [show (0:ℝ)<(2:ℝ)^(3*A0) by positivity]
linarith}
have h6:∀ᶠ x:ℕ in atTop,(2*q3 (x:ℝ))^(1/12:ℝ)+q3 4<=(q3 (x:ℝ))^(1/10:ℝ)/\(q3 (x:ℝ))^(1/5:ℝ)<=2*(q3 (x:ℝ)/2)^(1/4:ℝ)/\(q3 (x:ℝ))^(1/5:ℝ)/q3 2+2<=2*(q3 (x:ℝ)/2):=by{
have z:Tendsto (fun L:ℝ=>L^(1/60:ℝ)) atTop atTop:=tendsto_rpow_atTop (by norm_num)
have h0:Tendsto (fun L:ℝ=>L^(1/20:ℝ)) atTop atTop:=tendsto_rpow_atTop (by norm_num)
have hf:Tendsto (fun L:ℝ=>L^(4/5:ℝ)) atTop atTop:=tendsto_rpow_atTop (by norm_num)
filter_upwards [o.eventually (z.eventually_ge_atTop (2*(2:ℝ)^(1/12:ℝ))),o.eventually (h0.eventually_ge_atTop (max (2*q3 4) ((2:ℝ)^(1/4:ℝ)))),o.eventually (hf.eventually_ge_atTop (2/q3 2+4)),o.eventually_ge_atTop 4] with x hx1 hx2 hx3 hL4
have l:0< q3 (x:ℝ):=by linarith
have he:0< q3 2:=fb (by norm_num)
refine ⟨?_,?_,?_⟩
. have hA:(2*q3 (x:ℝ))^(1/12:ℝ)<=(1/2)*(q3 (x:ℝ))^(1/10:ℝ):=by
   rw[Real.mul_rpow (by norm_num) l.le,
    show (q3 (x:ℝ))^(1/10:ℝ)=(q3 (x:ℝ))^(1/12:ℝ)*(q3 (x:ℝ))^(1/60:ℝ) by
     rw[<-vh l];congr 1;norm_num]
   have:=q5 hx1 (vg l.le (1/12:ℝ));linarith
  have hB:q3 4<=(1/2)*(q3 (x:ℝ))^(1/10:ℝ):=by{
have h1:(q3 (x:ℝ))^(1/20:ℝ)<=(q3 (x:ℝ))^(1/10:ℝ):=
 qg (by linarith) (by norm_num)
have h2:2*q3 4<=(q3 (x:ℝ))^(1/20:ℝ):=(vk _ _).trans hx2;linarith}
  linarith
. rw[Real.div_rpow l.le (by norm_num),<-fe,wd (by positivity)]
  calc
   (q3 (x:ℝ))^(1/5:ℝ)*(2:ℝ)^(1/4:ℝ)
     <= (q3 (x:ℝ))^(1/5:ℝ)*(q3 (x:ℝ))^(1/20:ℝ):=
      q5 ((vf _ _).trans hx2) (by positivity)
   _ = (q3 (x:ℝ))^(1/4:ℝ):=by rw[<-vh l];congr 1;norm_num
   _ <=2*(q3 (x:ℝ))^(1/4:ℝ):=by linarith [wx l (1/4:ℝ)]
. have h1:(q3 (x:ℝ))^(1/5:ℝ)/q3 2<=(1/2)*q3 (x:ℝ):=by
   have ha:=q5 (show 2/q3 2<=(q3 (x:ℝ))^(4/5:ℝ) by linarith)
    (vg l.le (1/5:ℝ))
   rw[<-vh l,show (1/5:ℝ)+4/5=1 by norm_num,za] at ha
   linarith [show (q3 (x:ℝ))^(1/5:ℝ)*(2/q3 2)=2*((q3 (x:ℝ))^(1/5:ℝ)/q3 2) by ring]
  linarith}
exact h3.and (h4.and (h5.and h6))}
private lemma q8x {p:ℕ} (l:0< p) (t:ℝ) :Continuous (fun ξ:ℝ=>(p:ℂ)^(((t+ξ:ℝ):ℂ)*I)):=by
 have i:(0:ℝ)<(p:ℝ):=by exact_mod_cast l
 have : (fun ξ:ℝ=>(p:ℂ)^(((t+ξ:ℝ):ℂ)*I))=fun (ξ:ℝ)=>wo (Complex.log (p:ℂ)*(((t+ξ:ℝ):ℂ)*I)):=by
  funext ξ;exact zs (by exact_mod_cast i.ne') _
 rw[this];exact bu.comp (continuous_const.mul ((g7.comp (continuous_const.add continuous_id)).mul continuous_const))
lemma qfx {Θ:ℝ} (hΘlo:1/2<=Θ) (hΘhi:Θ<1)
   (bi:q7f Θ) (Ch k:ℕ) (_hCh:1<=Ch) (hk:1<=k)
   {A0 C_beta C_0:ℝ} (vu:0<=A0) (k0:0<=C_beta) (hC0:0<=C_0) (A:ℝ) :
   ∃ x0:ℕ,16<=x0/\∀ x h M N:ℕ,∀ J:Finset ℕ,∀ β:ℕ->ℂ,∀ j:ℤ,∀ v0:ℝ,x0<=x->1<=h->x<=2*h->h<=Ch*x->1<=M->1<=N->x<=4*(M*N)->M*N<=2*x->((M*N:ℕ):ℝ)^(q0z Θ/2)<=(M:ℝ)->((M*N:ℕ):ℝ)^(q0z Θ/2)<=(N:ℝ)->J∈(qi (q6j x)).powersetCard (3*k)->
     |v0|<=((M*N:ℕ):ℝ)^C_0->
     (∀ n∈q8 N (2*N),‖β n‖<=(q3 ((M*N:ℕ):ℝ))^C_beta)->
     (∀ n∈q8 N (2*N),β n≠0->n.Coprime h/\∀ p∈n.primeFactors,q1n x< p)->
     let α_pure:ℕ->ℂ:=fun m=>(if m.Coprime h then (1:ℂ) else 0)*((wq m:ℤ):ℂ)*q25 (q1n x) m*(m:ℂ)^((v0:ℂ)*I)
     ‖q71 x h k J M N α_pure β j A0‖<=((M*N:ℕ):ℝ)*(2:ℝ)^j*(q3 ((M*N:ℕ):ℝ))^(-A):=by
 let C_F:ℕ->ℝ:=fun n=>y8 (qd1 4 (by norm_num) n)
 have hCF_nn:∀ n,0<=C_F n:=fun n=>(wp (qd1 4 (by norm_num) n)).1
 have a4:∀ n r_xh,|r_xh|<=4->∀ ω t u,‖q45 r_xh ω t u‖<=C_F n*(1+|t| / (1+|ω|))^(-(n:ℝ))*(1+|u| / (1+|ω|))^(-(n:ℝ)):=
   fun n=>(wp (qd1 4 (by norm_num) n)).2
 have h0a:0< q0z Θ/2:=half_pos (qb4 hΘhi)
 obtain ⟨X0_maj,jb,vc⟩:=qfb hΘlo hΘhi bi
   (A0:=A0) (C_beta:=C_beta) (C_0:=C_0) (K_h:=4) (C_eta:=192320) (C_P:=2) (C_B:=4)
   (C_F:=C_F) (δ0:=q0z Θ/2) (α:=1/12) (β:=1/4) (ζ:=1/3)
   vu k0 hC0 (by norm_num) (by norm_num) (by norm_num) (by norm_num) hCF_nn
   h0a (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) A
 obtain ⟨x0_rec,f5,h03⟩:=q56 hΘlo hΘhi bi;obtain ⟨x0,hx0⟩:=Filter.eventually_atTop.mp (qn3 (X0_maj:=X0_maj) (x0_rec:=x0_rec) (Ch:=Ch) vu);refine ⟨max 16 x0,vk _ _,?_⟩;intro x h M N J β j v0 hxx0 hh1 hx2h hhCh hM1 hN1 hx4MN hMN2x hMge hNge hJmem hv0 hβbd hβcop α_pure;obtain ⟨⟨ht,hw⟩,⟨hZ_exp_le,hZ_ge_log9⟩,hExp_big,⟨hP_lo_ev,hP_hi_ev,hP_card_ev⟩⟩:=hx0 x (c9 (vf 16 x0) hxx0);set X:ℕ:=M*N;set Y:ℝ:=(2:ℝ)^j;set L:ℝ:=q3 (X:ℝ);have hY_pos:0< Y:=by dsimp[Y];positivity
 have hj:X0_maj<=X:=by
   have : 4*X0_maj<=x:=(vf 16 _).trans ((vk _ _).trans ht);omega
 have h0s:16<=X:=c9 jb hj;have v1:16<=x:=c9 (vk 16 x0) hxx0;have u2:(0:ℝ)<(X:ℝ):=by exact_mod_cast (by omega:0< X)
 have v3:(0:ℝ)<(x:ℝ):=by exact_mod_cast (by omega:0< x)
 have hy:8<=q3 (x:ℝ):=(vk 8 _).trans hw;have g1:2*q3 4<=q3 (x:ℝ):=(vf 8 _).trans hw
 have h6:q3 (x:ℝ)/2<=L:=by{
have z:(x:ℝ)/4<=(X:ℝ):=by
  rw[vy (by norm_num)];linarith [show (x:ℝ)<=4*(X:ℝ) by exact_mod_cast hx4MN]
have h2:=we (by positivity) z
rw[l5 v3.ne' (by norm_num)] at h2;dsimp[L];linarith}
 have h8:L<=2*q3 (x:ℝ):=by{
have z:(X:ℝ)<=2*(x:ℝ):=(by exact_mod_cast hMN2x);have h2:=we u2 z;rw[dv (by norm_num) v3.ne'] at h2
have h0j:q3 2< q3 4:=lq (by norm_num) (by norm_num)
dsimp[L];linarith}
 have h0b:4<=L:=by linarith
 have kd:0< L:=by linarith
 have o:1<=L^A0:=y9 (by linarith) vu
 by_cases j2:∃ a∈jx x h k J,jv j a≠0
 swap
 {
push Not at j2
have f6:q71 x h k J M N α_pure β j A0=0:=by
  unfold q71;rw[ly];right;refine qx fun a ha=>qx fun b _=>qx fun m _=>qx fun n _=>qx fun r _=>qx fun s _=>?_;rw[j2 a ha];simp
rw[f6,gr];positivity}
 have cs:J⊆qi (q6j x):=(qh.mp hJmem).1;have h7:J.card=3*k:=(qh.mp hJmem).2;have hv:q0i J k⊆qi (q6j x):=(q5m h7).trans cs;have va:(q0i J k).card=k:=qb3 h7;have hi:((q0i J k).sort (·<=·)).length=k:=by rw[Finset.length_sort,va]
 rcases hsort_cases:(q0i J k).sort (·<=·) with _ | ⟨j0,rest⟩
 . rw[hsort_cases] at hi;simp at hi;omega
 have hd:j0∈q0i J k:=by rw[<-lm (·<=·),hsort_cases];exact ld
 have uv:j0< q6j x:=vv.mp (hv hd)
 have vs:h<=x^2:=by{
have c2:16*Ch<=x:=(vf _ _).trans ((vf _ _).trans ht)
calc h<=Ch*x:=hhCh
  _ <=x*x:=yw x (by omega)
  _ = x^2:=(sq x).symm}
 have ja:∀ j'∈q0i J k,(1/8:ℝ)<=∑ p∈q02 x h j',(1/(p:ℝ)):=fun j' hj'=>(h03 x h ((vk _ _).trans ((vf _ _).trans ht)) hh1 vs j' (vv.mp (hv hj'))).1
 have h5:0< q27 x h k J:=by{
have z:=q99 (by omega:1<=x) (h:=h) (k:=k) J
rw[<-z];unfold jx;rw[qco (by omega:1<=x) (Finset.sort_nodup _ _)]
refine List.prod_pos fun r hr=>?_;rw[e8] at hr;obtain ⟨j',hj',rfl⟩:=hr;exact y6 (by norm_num) (ja j' ((lm (·<=·)).mp hj'))}
 have hz:L^A0<=(2*q3 (x:ℝ))^A0:=z2 kd.le h8 vu
 have vw:32*(L^A0)^3+32< qb ((q3 (x:ℝ))^(1/10:ℝ)):=by{
have z:(L^A0)^3<=((2*q3 (x:ℝ))^A0)^3:=qp (by positivity) hz 3
have h2:32*((2*q3 (x:ℝ))^A0)^3+32< qb ((q3 (x:ℝ))^(1/10:ℝ)):=sv (vf _ _) hExp_big;linarith}
 have k2:16< qb ((q3 (x:ℝ))^(1/10:ℝ)):=sv (vk _ _) hExp_big
 have v:∀ j' p,p∈q02 x h j'->qb ((q3 (x:ℝ))^(1/10:ℝ))<(p:ℝ):=by{
intro j' p hp;have e2:⌊qb (q12 x j')⌋₊< p:=(qr.mp (q4.mp hp).1).1;have dt:=gb (qb (q12 x j'));have dq:(⌊qb (q12 x j')⌋₊:ℝ)+1<=(p:ℝ):=(by exact_mod_cast e2)
have a0:(q3 (x:ℝ))^(1/10:ℝ)<=q12 x j':=by
  unfold q12;exact kk (by positivity) (gi (by norm_num:(1:ℝ)<=2))
exact (w9.mpr a0).trans_lt (y6 dt dq)}
 have d2:8*(L^A0)^3< Y:=by{
obtain ⟨a,ha,js⟩:=j2;have w1:=q0v js;have c4:jx x h k J=((q02 x h j0) ×ˢ (q15 x h rest)).image (fun p=>p.1*p.2):=(by unfold jx;rw[hsort_cases];rfl);rw[c4,vl] at ha;obtain ⟨⟨p0,b0⟩,hpb,rfl⟩:=ha;rw[v9] at hpb;have u1:=Finset.sort_nodup (q0i J k) (·<=·);rw[hsort_cases,List.nodup_cons] at u1;have hb1:1<=b0:=(q1v (by omega) u1.2 b0 hpb.2).1
have h07:(p0:ℝ)<=((p0*b0:ℕ):ℝ):=(by exact_mod_cast e4 p0 hb1);have b4:=v j0 p0 hpb.1;linarith [w1.2.2]}
 let P_lo:ℕ:=⌊qb (q12 x j0)⌋₊;let P_hi:ℕ:=⌊qb (2*q12 x j0)⌋₊
 have j1:16<=P_lo:=Nat.le_floor (by
   have a0:(q3 (x:ℝ))^(1/10:ℝ)<=q12 x j0:=by{
unfold q12
exact kk (vg (by linarith only [hy]) _)
  (gi (by norm_num:(1:ℝ)<=2))}
   exact c9 k2.le (w9.mpr a0))
 have cv:16<=P_hi:=c9 j1 (ep (w9.mpr (by
   linarith [qoe (by omega:1<=x) j0])))
 let dyadP:Finset ℕ:=(q9 (fg 2 P_lo) (fg 2 P_hi)).image (fun r=>2^r);let S_P:ℕ->Finset ℕ:=fun P=>(q02 x h j0).filter (fun p=>P<=p/\p<2*P);let v_P:ℕ->ℕ->ℂ:=fun _ _=>(1:ℂ)
 have u3:∀ p∈q02 x h j0,∃ P∈dyadP,P<=p/\p<2*P:=by
   intro p hp;have wt:=qr.mp (q4.mp hp).1;have e1:p≠0:=(q1z hp).ne_zero;refine ⟨2^fg 2 p,vl.mpr ⟨fg 2 p,qk.mpr ⟨Nat.log_mono_right wt.1.le,Nat.log_mono_right wt.2⟩,rfl⟩,r8 2 e1,?_⟩;simpa[pow_succ'] using ps (by norm_num:1<2) p
 have uf:∀ P1∈dyadP,∀ P2∈dyadP,P1≠P2->Disjoint (S_P P1) (S_P P2):=by{
intro P1 z P2 h2 js;obtain ⟨r1,_,rfl⟩:=vl.mp z;obtain ⟨r2,_,rfl⟩:=vl.mp h2;rw[wr];intro p e1 hp2;have h1':=(q4.mp e1).2;have h2':=(q4.mp hp2).2
rcases lt_or_gt_of_ne (show r1≠r2 from fun h=>js (qt (2^·) h)) with dt | hgt
. have : 2*2^r1<=2^r2:=by rw[<-pow_succ'];exact gc (by norm_num) dt
  omega
. have : 2*2^r2<=2^r1:=by rw[<-pow_succ'];exact gc (by norm_num) hgt
  omega}
 have hg:∀ P∈dyadP,qb (L^(1/12:ℝ))<=(P:ℝ)/\(P:ℝ)<=qb (2*L^(1/4:ℝ)):=by{
intro P hP;obtain ⟨r,hr,rfl⟩:=vl.mp hP;rw[qk] at hr;constructor
. have z:P_lo<2*2^r:=by
    calc P_lo<2^(fg 2 P_lo+1):=ps (by norm_num:1<2) P_lo
     _ <=2^(r+1):=gc (by norm_num) (by omega)
     _ = 2*2^r:=by rw[pow_succ']
  have a0:(q3 (x:ℝ))^(1/10:ℝ)<=q12 x j0:=by{
unfold q12
exact kk (vg (by linarith only [hy]) _)
 (gi (by norm_num:(1:ℝ)<=2))}
  have w2:qb ((q3 (x:ℝ))^(1/10:ℝ))<=qb (q12 x j0):=w9.mpr a0;have w0:qb ((q3 (x:ℝ))^(1/10:ℝ))/2<=(P_lo:ℝ):=(by have:=gb (qb (q12 x j0));dsimp[P_lo];linarith only [this,w2,k2])
  have h02:L^(1/12:ℝ)<=(q3 (x:ℝ))^(1/10:ℝ)-q3 4:=by
    have:=z2 kd.le h8 (by norm_num:(0:ℝ)<=1/12);linarith only [this,hP_lo_ev]
  have c3:(P_lo:ℝ)<2*((2^r:ℕ):ℝ):=by exact_mod_cast z
  calc
    qb (L^(1/12:ℝ))<=qb ((q3 (x:ℝ))^(1/10:ℝ)-q3 4):=w9.mpr h02
    _ = qb ((q3 (x:ℝ))^(1/10:ℝ))/4:=by{
rw[Real.exp_sub,cl (by norm_num)]}
    _ <=((2^r:ℕ):ℝ):=by linarith only [w0,c3]
. have z:2^r<=P_hi:=
    (gc (by norm_num) hr.2).trans (r8 2 (by omega:P_hi≠0))
  have h2:(P_hi:ℝ)<=qb (2*q12 x j0):=zu (z1 _).le;have h3:2*q12 x j0<=(q3 (x:ℝ))^(1/5:ℝ):=q57 v1 uv
  have h4:(q3 (x:ℝ))^(1/5:ℝ)<=2*L^(1/4:ℝ):=
    hP_hi_ev.trans (q5 (z2 (by linarith) h6 (by norm_num)) (by norm_num))
  exact ((by exact_mod_cast z:((2^r:ℕ):ℝ)<=(P_hi:ℝ)).trans h2).trans (w9.mpr (h3.trans h4))}
 have hl:(dyadP.card:ℝ)<=2*L:=by{
have d3:dyadP.card<=fg 2 P_hi+1:=by
  calc dyadP.card<=(q9 (fg 2 P_lo) (fg 2 P_hi)).card:=dh
    _ <=fg 2 P_hi+1:=by rw[m3];omega
have h09:((2^fg 2 P_hi:ℕ):ℝ)<=qb ((q3 (x:ℝ))^(1/5:ℝ)):=by{
have z:((2^fg 2 P_hi:ℕ):ℝ)<=(P_hi:ℝ):=by
  exact_mod_cast r8 2 (by omega:P_hi≠0)
exact z.trans ((zu (z1 _).le).trans (w9.mpr (q57 v1 uv)))}
have c1:=we (by positivity) h09
rw[kj,l4,bf,cm] at c1
have g2:(fg 2 P_hi:ℝ)<=(q3 (x:ℝ))^(1/5:ℝ)/q3 2:=
  (wd (fb (by norm_num))).mpr c1
have h0c:(dyadP.card:ℝ)<=(fg 2 P_hi:ℝ)+1:=(by exact_mod_cast d3);linarith}
 have k1:∀ j' p,p∈q02 x h j'->∀ q∈q9 1 ⌊L^A0⌋₊,p.Coprime (q*h):=by{
intro j' p hp q hq;have hq1:1<=q:=(qk.mp hq).1
have h0m:(q:ℝ)<=L^A0:=
  (show (q:ℝ)<=(⌊L^A0⌋₊:ℝ) by exact_mod_cast (qk.mp hq).2).trans (zu (by positivity))
have wv:q< p:=by{
have z:L^A0<=(L^A0)^3:=by{
calc L^A0=L^A0*1*1:=by ring
 _ <=L^A0*L^A0*L^A0:=
      ql (q5 o (by positivity)) o wm (by positivity)
 _ = (L^A0)^3:=by ring}
have b4:=v j' p hp;exact_mod_cast (show (q:ℝ)<(p:ℝ) by linarith)}
have vt:p.Coprime q:=((q1z hp).coprime_iff_not_dvd).mpr fun hdvd=>Nat.not_lt.mpr (g6 hq1 hdvd) wv;exact vt.mul_right (q5k hp)}
 have i:∀ (Q:ℕ) (χ:DirichletCharacter ℂ Q) (ω t:ℝ),q34 ((jx x h k J).filter (fun a=>jv j a≠0))
       (q27 x h k J) Y ω (fun a=>(jv j a:ℂ)) Q χ t=
     q34 (jx x h k J)
       (q27 x h k J) Y ω (fun a=>(jv j a:ℂ)) Q χ t:=by
   intro Q χ ω t;unfold q34;congr 1;exact j7 fun a _ js=>fun h0=>js (by simp[h0])
 let l:ℝ->ℝ->ℂ:=fun ω ξ=>(((8*‖q46 ω ξ‖+8*‖q46 (-ω) ξ‖:ℝ)):ℂ);let K_sep:ℝ->ℕ->ℕ->ℕ->ℕ->ℕ->ℕ->ℂ:=fun ω a b m n r s=>(q5e ((((b*m*n:ℤ)-(a*r*s:ℤ):ℤ):ℝ)/((h:ℝ)*Y)):ℂ)*q2h (-ω*(((b*m*n:ℤ)-(a*r*s:ℤ):ℤ):ℝ)/((h:ℝ)*Y))
 let D:MajorArcInput:={
   X:=X,M:=M,N:=N,h:=h,Z:=q1n x,Y:=Y,L:=L,
   A0:=A0,C_beta:=C_beta,C_0:=C_0,K_h:=4,C_eta:=192320,C_P:=2,C_B:=4,C_F:=C_F,
   V:=q27 x h k J,v0:=v0,
   A_set:=(jx x h k J).filter (fun a=>jv j a≠0),
   η:=fun a=>(jv j a:ℂ),β:=β,
   dyadP:=dyadP,S_P:=S_P,v_P:=v_P,
   g_hat:=l,F_hat:=q45 ((X:ℝ)/(h:ℝ)),K_sep:=K_sep,
   hMN:=rfl,hM_pos:=hM1,hN_pos:=hN1,hh_pos:=hh1,
   hZ_ge:=by
     have h9:(9:ℝ)<=qb ((q3 (x:ℝ))^(3/10:ℝ)):=by{
rw[<-cl (by norm_num:(0:ℝ)<9)];exact w9.mpr hZ_ge_log9}
     exact Nat.le_floor (by linarith),
   hX_ge:=by omega,hY_pos:=hY_pos,hV_pos:=h5,hL_eq:=rfl,hL_ge:=by linarith,
   hA0_nn:=vu,hCbeta_nn:=k0,hC0_nn:=hC0,hKh_pos:=by norm_num,
   hCeta_nn:=by norm_num,hCP_nn:=by norm_num,hCB_nn:=by norm_num,hCF_nn:=hCF_nn,
   hv0_le:=hv0,
   h_ratio:=by
     have z:(X:ℝ)<=2*(x:ℝ):=(by exact_mod_cast hMN2x);have h2:(x:ℝ)<=2*(h:ℝ):=(by exact_mod_cast hx2h)
     linarith,
   hQmax_le_Z:=by{
refine ep ?_
have z:L^A0<=qb ((q3 (x:ℝ))^(1/10:ℝ)):=by{
have hc:L^A0<=(L^A0)^3:=by
 calc L^A0=L^A0*1*1:=by ring
  _ <=L^A0*L^A0*L^A0:=
       ql (q5 o (by positivity)) o wm (by positivity)
  _ = (L^A0)^3:=by ring
linarith}
exact z.trans (w9.mpr (qg (by linarith) (by norm_num)))}
   h_A_cop:=fun a ha q hq=>by{
have ha':=(q4.mp ha).1;have hsp:=q1v (by omega:1<=x) (Finset.sort_nodup (q0i J k) (·<=·)) a ha'
refine ce fun p hp hpa hpqh=>?_;obtain ⟨j',_,h08⟩:=hsp.2.2.2.2 p hp hpa;have h06:=k1 j' p h08 q hq;exact hp.not_dvd_one (h06 ▸ bo (dvd_refl p) hpqh)}
   h_β_bound:=hβbd,h_β_cop:=hβcop,h_dyadP_card:=hl,
   h_S_P:=fun P hP=>by{
obtain ⟨r,hr,rfl⟩:=vl.mp hP;have hr1:1<=r:=c9 (Nat.le_log_of_pow_le (by norm_num) (by omega:2^1<=P_lo)) (qk.mp hr).1
refine ⟨by calc 2=2^1:=rfl
   _ <=2^r:=gc (by norm_num) hr1,fun p hp=>?_⟩
have bb:=q4.mp hp;exact ⟨q1z bb.1,bb.2.1,bb.2.2,fun q hq=>k1 j0 p bb.1 q hq⟩}
   h_v_P:=fun _ _ _ _=>by simp[v_P]
   h_B_sup:=fun q _ ω _ χ t=>by{
rw[i,i]
exact ⟨qa5 (by omega) h5 hY_pos rfl χ ω t,
  qa5 (by omega) h5 hY_pos rfl χ (-ω) t⟩}
   h_g_hat_int:=fun ω _=>by{
have z:=q64 ω;have h2:=q64 (-ω)
have jt:(fun ξ:ℝ=>‖l ω ξ‖)=fun ξ=>8*‖q46 ω ξ‖+8*‖q46 (-ω) ξ‖:=by
  funext ξ;dsimp[l];rw[ve,vb,vz (by positivity)]
rw[jt];refine ⟨(z.1.const_mul 8).add (h2.1.const_mul 8),?_⟩;rw[f8 (z.1.const_mul 8) (h2.1.const_mul 8),wf,wf];rw[mi] at h2;linarith only [z.2,h2.2]}
   h_B_mellin:=fun q _ ω _ χ t=>by{
rw[i,i];have ab:Continuous (fun ξ:ℝ=>‖∑ P∈dyadP,q2l (S_P P) (v_P P) (q*h) χ (t+ξ)‖):=(q3y dyadP _ fun P _=>q3y (S_P P) _ fun p hp=>Continuous.div_const (Continuous.mul continuous_const (q8x (q1z (q4.mp hp).1).pos t)) _).norm
have ct:∀ ξ:ℝ,‖∑ P∈dyadP,q2l (S_P P) (v_P P) (q*h) χ (t+ξ)‖<=(dyadP.card:ℝ)*2:=fun ξ=>by{
calc
 ‖∑ P∈dyadP,q2l (S_P P) (v_P P) (q*h) χ (t+ξ)‖
      <= ∑ P∈dyadP,(2:ℝ):=by{
refine (zh _ _).trans (qc fun P hP=>?_);obtain ⟨r,_,rfl⟩:=vl.mp hP
exact (q85 (ro) (fun p hp=>(q4.mp hp).2)
 (fun _ _=>by simp[v_P]) χ (t+ξ)).trans (by norm_num)}
 _ = (dyadP.card:ℝ)*2:=by simp[qz]}
have up:wl (fun ξ:ℝ=>‖l ω ξ‖*‖∑ P∈dyadP,q2l (S_P P) (v_P P) (q*h) χ (t+ξ)‖) volume:=by{
have ug:wl (fun ξ:ℝ=>‖l ω ξ‖) volume:=by
 have z:=q64 ω;have h2:=q64 (-ω)
 have jt:(fun ξ:ℝ=>‖l ω ξ‖)=fun ξ=>8*‖q46 ω ξ‖+8*‖q46 (-ω) ξ‖:=by
  funext ξ;dsimp[l];rw[ve,vb,vz (by positivity)]
 rw[jt];exact (z.1.const_mul 8).add (h2.1.const_mul 8)
exact (ug.const_mul ((dyadP.card:ℝ)*2)).mono'
 (ug.aestronglyMeasurable.mul ab.aestronglyMeasurable) (qn fun ξ=>by
  rw[lj (qs (v7 _) (v7 _))]
  linarith only [q5 (ct ξ) (v7 (l ω ξ))])}
have h04:=q9y v1 hk h7 h5 hY_pos rfl χ ω t hsort_cases
  (ja j0 hd) u3 uf
have h05:=q9y v1 hk h7 h5 hY_pos rfl χ (-ω) t hsort_cases
  (ja j0 hd) u3 uf
constructor
. refine h04.trans (rt (qn fun _=>by positivity) up
   (qn fun ξ=>q7 ?_ (v7 _)))
  dsimp[l];rw[vn,t4,ve,vb,vz (by positivity)]
  linarith only [v7 (q46 (-ω) ξ)]
. refine h05.trans (rt (qn fun _=>by positivity) up
   (qn fun ξ=>q7 ?_ (v7 _)))
  dsimp[l];rw[vn,t4,ve,vb,vz (by positivity)]
  linarith only [v7 (q46 ω ξ)]}
   h_B_mellin_meas:=fun q _ _ _ χ t=>(q3y dyadP _ fun P _=>q3y (S_P P) _ fun p hp=>Continuous.div_const (Continuous.mul continuous_const (q8x (q1z (q4.mp hp).1).pos t)) _).norm.aestronglyMeasurable
   h_K_sep:=fun ω _ a ha b hb m hm r hr n hn s hs=>qfa hM1 hN1 hh1 hY_pos ω
       (q0v (q4.mp ha).2).2.1.le (q0v (q4.mp ha).2).2.2.le
       (q0v (q4.mp hb).2).2.1.le (q0v (q4.mp hb).2).2.2.le
       hm hr hn hs
   h_F_decay:=fun n _ ω _ t u=>by{
have f4:|(X:ℝ)/(h:ℝ)|<=4:=by
  rw[vz (by positivity),vy (by exact_mod_cast hh1)]
  have z:(X:ℝ)<=2*(x:ℝ):=(by exact_mod_cast hMN2x);have h2:(x:ℝ)<=2*(h:ℝ):=(by exact_mod_cast hx2h);linarith
exact a4 n ((X:ℝ)/(h:ℝ)) f4 ω t u}
   h_F_meas:=fun ω _=>⟨fun u=>((qbv ((X:ℝ)/(h:ℝ)) ω).comp (continuous_const.prodMk continuous_id)).aestronglyMeasurable,(qbv ((X:ℝ)/(h:ℝ)) ω).aestronglyMeasurable⟩
   h_pullback_int:=fun _ _ ω _ a b m r n s=>
     qkp ((X:ℝ)/(h:ℝ)) ω hY_pos (by omega:1<=X) a b m r n s
 }
 have d1:q71 x h k J M N α_pure β j A0=q8l D:=by{
rw[qcr hh1 o d2 h5];unfold q8l;refine qt ((Y:ℂ)⁻¹*·) (q6 rfl fun q _=>q6 rfl fun j_arc _=>gp measurableSet_Icc fun ω _=>?_);unfold q72;dsimp[D];congr 1;have hu:∀ (f:ℕ->ℂ),(∀ a∈jx x h k J,jv j a=0->f a=0)->∑ a∈(jx x h k J).filter (fun a=>jv j a≠0),f a=∑ a∈jx x h k J,f a:=fun f hf=>j7 fun a ha js h0=>js (hf a ha h0);rw[hu _ fun a _ h0=>qx fun _ _=>by simp[h0]]
refine q6 rfl fun a _=>?_;exact (hu _ fun b _ h0=>by simp[h0]).symm}
 rw[d1]
 have vi:(D.h:ℝ)<=(D.X:ℝ)^(2:ℕ):=by{
have c2:16*Ch<=x:=(vf _ _).trans ((vf _ _).trans ht);have h01:(4*Ch:ℝ)<=(X:ℝ):=by exact_mod_cast (show 4*Ch<=X by omega)
have z:(h:ℝ)<=(4*Ch:ℝ)*(X:ℝ):=by
  have h1a:(h:ℝ)<=(Ch:ℝ)*(x:ℝ):=(by exact_mod_cast hhCh);have h1b:(x:ℝ)<=4*(X:ℝ):=(by exact_mod_cast hx4MN);nlinarith only [h1a,h1b,qf (α:=ℝ) Ch]
dsimp[D]
have h2:(4*Ch:ℝ)*(X:ℝ)<=(X:ℝ)^(2:ℕ):=by
  rw[sq];exact q7 h01 u2.le
exact z.trans h2}
 have ji:(D.Z:ℝ)<=qb (D.L^(1/3:ℝ)):=by{
dsimp[D];have z:(q1n x:ℝ)<=qb ((q3 (x:ℝ))^(3/10:ℝ)):=zu (z1 _).le
have h2:(q3 (x:ℝ))^(3/10:ℝ)<=L^(1/3:ℝ):=
  hZ_exp_le.trans (z2 (by linarith) h6 (by norm_num))
exact z.trans (w9.mpr h2)}
 exact vc D hj rfl rfl rfl rfl rfl rfl rfl rfl hMge hNge vi ji hg
lemma qks :∃ C_rm:ℝ,0< C_rm/\∀ {M N:ℕ} (_hM:1<=M) (_hN:1<=N) {σ:ℝ} (_hσ0:0<=σ) (_hσ1:σ<=1)
    {α0 β:ℕ->ℂ} {W:ℕ->ℕ->ℂ} {Cα Cβ T Bbox:ℝ}
    (_hCα:0<=Cα) (_hCβ:0<=Cβ) (_hT:1<=T) (_hBbox:0<=Bbox)
    (_hαNorm:∀ m∈q8 M (2*M),‖α0 m‖<=Cα)
    (_hβNorm:∀ n∈q8 N (2*N),‖β n‖<=Cβ)
    (_hWNorm:∀ m∈q8 M (2*M),∀ n∈q8 N (2*N),‖W m n‖<=1)
    (_hBox:∀ ξ∈wg (-T) T,‖∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),(α0 m*(m:ℂ)^((ξ:ℂ)*I))*β n*W m n‖<=Bbox),
   ‖∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),(α0 m*(m:ℂ)^(-(σ:ℂ)))*β n*W m n‖<=C_rm*Bbox+C_rm*(M:ℝ)*(N:ℝ)*Cα*Cβ/T:=by
 let hl:ℝ->ℂ:=fun y=>(q3p y:ℂ);have hf:ContDiff ℝ (⊤:ℕ∞) hl:=Complex.ofRealCLM.contDiff.comp (q3p.contDiff (n:=(⊤:ℕ∞)))
 have jb:∃ Bρ:ℝ,0<=Bρ/\∀ k ≤ 2,∀ y∈wg (-1:ℝ) 4,‖iteratedDeriv k hl y‖<=Bρ:=by{
have hb:∀ k:ℕ,∃ B:ℝ,∀ y∈wg (-1:ℝ) 4,‖iteratedDeriv k hl y‖<=B:=fun k=>isCompact_Icc.exists_bound_of_continuousOn
  ((hf.continuous_iteratedDeriv k (by simp)).continuousOn)
obtain ⟨B0,h0⟩:=hb 0;obtain ⟨B1,h1⟩:=hb 1;obtain ⟨B2,h2⟩:=hb 2;refine ⟨max 0 (max B0 (max B1 B2)),vk _ _,fun k hk y hy=>?_⟩
interval_cases k
. exact (h0 y hy).trans ((vk _ _).trans (vf _ _))
. exact (h1 y hy).trans ((vk _ _).trans ((vf _ _).trans (vf _ _)))
. exact (h2 y hy).trans ((vf _ _).trans ((vf _ _).trans (vf _ _)))}
 obtain ⟨Bρ,vw,jb⟩:=jb;let K:ℝ:=4*(5*4*(Bρ+1)*qb 1*2);have hw:0< K:=by dsimp[K];positivity
 refine ⟨max (2*K) (8*v4*K),by positivity,?_⟩
 intro M N hM hN σ hσ0 hσ1 α0 β W Cα Cβ T Bbox hCα hCβ hT hBbox hαNorm hβNorm hWNorm hBox;have hM_pos:(0:ℝ)<(M:ℝ):=by exact_mod_cast hM
 have o:0<2*v4:=by positivity
 let f (y:ℝ):ℂ:=hl y*wo (-(σ:ℂ)*(y:ℂ))
 have he:∀ y ∉ wg (-1:ℝ) 4,f y=0:=fun y hy=>by
  simp[f,hl,qbe hy]
 have hp:ContDiff ℝ (⊤:ℕ∞) (fun x:ℝ=>wo (-(σ:ℂ)*(x:ℂ))):=by
  have : (fun x:ℝ=>wo (-(σ:ℂ)*(x:ℂ)))=wo ∘ (fun x:ℝ=>-(σ:ℂ)*Complex.ofRealCLM x):=rfl;rw[this];exact Complex.contDiff_exp.comp (contDiff_const.mul Complex.ofRealCLM.contDiff)
 have hi:ContDiff ℝ (⊤:ℕ∞) f:=hf.mul hp
 have hv:∀ j:ℕ,∀ y:ℝ,iteratedDeriv j (fun x:ℝ=>wo (-(σ:ℂ)*(x:ℂ))) y=(-(σ:ℂ))^j*wo (-(σ:ℂ)*(y:ℂ)):=by{
intro j;induction j with
| zero=>intro y;simp
| succ j ih=>
 intro y;rw[iteratedDeriv_succ,show iteratedDeriv j (fun x:ℝ=>wo (-(σ:ℂ)*(x:ℂ)))=fun (x:ℝ)=>(-(σ:ℂ))^j*wo (-(σ:ℂ)*(x:ℂ)) from funext ih]
 have hd:HasDerivAt (fun x:ℝ=>(-(σ:ℂ))^j*wo (-(σ:ℂ)*(x:ℂ)))
   ((-(σ:ℂ))^j*(wo (-(σ:ℂ)*(y:ℂ))*(-(σ:ℂ)))) y:=by
  have h1:HasDerivAt (fun x:ℝ=>-(σ:ℂ)*(x:ℂ)) (-(σ:ℂ)) y:=(by simpa using (Complex.ofRealCLM.hasDerivAt (x:=y)).const_mul (-(σ:ℂ)));exact h1.cexp.const_mul _
 rw[hd.deriv,pow_succ];ring}
 have hq:∀ k:ℕ,wl (iteratedDeriv k f) volume:=fun k=>q3k (hi.of_le (WithTop.coe_le_coe.mpr le_top)) he k zo
 have h9:∀ v:ℝ,‖𝓕 f v‖<=K/(1+|v|)^2:=by{
intro v;have h0:=q6g (n:=2) hi hq v
have k2:∀ k ≤ 2,∀ y∈wg (-1:ℝ) 4,‖iteratedDeriv k f y‖<=4*(Bρ+1)*qb 1:=by{
intro k hk y hy;rw[show f=fun x=>hl x*wo (-(σ:ℂ)*(x:ℂ)) from rfl,qdz hf hp k y]
have k0:‖wo (-(σ:ℂ)*(y:ℂ))‖<=qb 1:=by
 rw[Complex.norm_exp,show (-(σ:ℂ)*(y:ℂ)).re=-σ*y by simp]
 exact w9.mpr (by nlinarith [hy.1,hy.2])
calc
 ‖∑ j∈qi (k+1),(da k j:ℂ)*iteratedDeriv j hl y*iteratedDeriv (k-j) (fun x:ℝ=>wo (-(σ:ℂ)*(x:ℂ))) y‖
  <= ∑ j∈qi (k+1),(da k j:ℝ)*((Bρ+1)*qb 1):=by{
refine (zh _ _).trans (qc fun j hj=>?_);rw[hv (k-j) y,vn,vn,vn,bh,sc,af,ve,vb,vz hσ0];have a0:j<=2:=(by have:=vv.mp hj;omega);have h1:‖iteratedDeriv j hl y‖<=Bρ+1:=(jb j a0 y hy).trans (by linarith)
have h2:σ^(k-j)<=1:=pow_le_one₀ hσ0 hσ1;have h3:σ^(k-j)*‖wo (-(σ:ℂ)*(y:ℂ))‖<=qb 1:=(dx (v7 _) h2).trans k0;have h4:=ql h1 h3 (by positivity) (by linarith)
have h5:=q5 h4 (qf (da k j));linarith}
 _ = ((2:ℝ)^k)*((Bρ+1)*qb 1):=by rw[<-vj,<-f9,Nat.sum_range_choose,kj,l4]
 _ <=4*(Bρ+1)*qb 1:=by{
have d3:(2:ℝ)^k<=4:=by
 calc (2:ℝ)^k<=(2:ℝ)^2:=gg (by norm_num) hk
  _ = 4:=by norm_num
nlinarith [z1 1]}}
have j1:∀ k ≤ 2,(∫ y:ℝ,‖iteratedDeriv k f y‖)<=5*(4*(Bρ+1)*qb 1):=fun k hk=>by{
have vt:∀ y ∉ wg (-1:ℝ) 4,‖iteratedDeriv k f y‖=0:=fun y hy=>by
 have : iteratedDeriv k f y=0:=by
  by_contra hne;have vc:IsOpen (wg (-1:ℝ) 4)ᶜ:=isClosed_Icc.isOpen_compl;have c4:f =ᶠ[𝓝 y] 0:=Filter.eventually_of_mem (vc.mem_nhds hy) fun z hz=>he z hz;have hz:=Filter.EventuallyEq.iteratedDeriv_eq k c4;rw[iteratedDeriv_const_zero] at hz;exact hne hz
 rw[this,gr]
rw[<-MeasureTheory.setIntegral_eq_integral_of_forall_compl_eq_zero vt]
calc
 (∫ y in wg (-1:ℝ) 4,‖iteratedDeriv k f y‖)
   <= ∫ _y in wg (-1:ℝ) 4,(4*(Bρ+1)*qb 1):=bm (hq k).norm.integrableOn
     (continuousOn_const.integrableOn_compact isCompact_Icc) measurableSet_Icc (k2 k hk)
 _ = 5*(4*(Bρ+1)*qb 1):=by
    rw[setIntegral_const,kq,Real.volume_real_Icc_of_le (by norm_num)];ring}
have ug:(∫ y:ℝ,‖f y‖)+((2*v4)^2)⁻¹*(∫ y:ℝ,‖iteratedDeriv 2 f y‖)<=5*4*(Bρ+1)*qb 1*2:=by
 have b4:=j1 0 (by norm_num);simp only[iteratedDeriv_zero] at b4
 have bb:=j1 2 zo;have v1:((2*v4)^2)⁻¹<=1:=inv_le_one_of_one_le₀ (by nlinarith [Real.pi_gt_three])
 have dq:((2*v4)^2)⁻¹*(∫ y:ℝ,‖iteratedDeriv 2 f y‖)<=5*(4*(Bρ+1)*qb 1):=(dx (p9 fun _=>v7 _) v1).trans bb;linarith
have cv:(1+|v|)^2<=4*(1+|v|^2):=by nlinarith [z4 (1 - |v|)]
rw[wd (by positivity)]
calc
 ‖𝓕 f v‖*(1+|v|)^2<=4*((1+|v|^2)*‖𝓕 f v‖):=by have:=q5 cv (v7 (𝓕 f v));linarith
 _ <=4*(5*4*(Bρ+1)*qb 1*2):=q5 (h0.trans ug) (by norm_num)
 _ = K:=rfl}
 let g (ξ:ℝ):ℂ:=((2*v4:ℝ):ℂ)⁻¹*𝓕 f (ξ/(2*v4))
 have j0:wl f volume:=(hi.continuous).integrable_of_hasCompactSupport
   (HasCompactSupport.of_support_subset_isCompact isCompact_Icc fun y hy=>by
    by_contra hnot;exact xh.mp hy (he y hnot))
 have ha:Continuous (𝓕 f):=VectorFourier.fourierIntegral_continuous
  fi continuous_inner j0
 have h6:wl (𝓕 f) volume:=by{
have hu:wl (fun v:ℝ=>(1+|v|)^(-(2:ℝ))) volume:=by simpa using q2g (n:=2) zo
refine (hu.const_mul K).mono' ha.aestronglyMeasurable
 (qn fun v=>?_)
have h:=h9 v
rwa[z8 (by positivity),show (2:ℝ)=((2:ℕ):ℝ) by norm_num,qq,
 ← z7]}
 have l:wl (fun ξ:ℝ=>‖g ξ‖) volume:=by
  have h1:=(h6.norm.comp_mul_left' (inv_ne_zero o.ne')).const_mul (2*v4)⁻¹;refine h1.congr (qn fun ξ=>?_);dsimp[g];rw[vn,norm_inv,ve,vb,wi o,l8]
 have u1:∀ m∈q8 M (2*M),(m:ℂ)^(-(σ:ℂ))=(M:ℂ)^(-(σ:ℂ))*∫ ξ:ℝ,g ξ*(M:ℂ)^(-(ξ:ℂ)*I)*(m:ℂ)^((ξ:ℂ)*I):=by{
intro m hm;have v3:1<=m:=c9 hM (qr.mp hm).1.le;have i:(0:ℝ)<(m:ℝ):=by exact_mod_cast v3
have d1:0<=q3 ((m:ℝ)/(M:ℝ)):=
 w7 ((lg hM_pos).mpr (by exact_mod_cast (qr.mp hm).1.le))
have d2:q3 ((m:ℝ)/(M:ℝ))<=3:=by
 have a4:(m:ℝ)/(M:ℝ)<=2:=(vy hM_pos).mpr (by exact_mod_cast (qr.mp hm).2)
 exact (we (nb i hM_pos) a4).trans (by linarith [ij])
set u:ℝ:=q3 ((m:ℝ)/(M:ℝ));have cs:f u=wo (-(σ:ℂ)*(u:ℂ)):=by dsimp[f,hl];rw[qda d1 d2];simp
have va:(m:ℂ)^(-(σ:ℂ))=(M:ℂ)^(-(σ:ℂ))*wo (-(σ:ℂ)*(u:ℂ)):=by{
rw[<-yt m,<-yt M,
 zs (by exact_mod_cast i.ne'),
 zs (by exact_mod_cast hM_pos.ne'),<-kb,
 ← kg i.le,<-kg hM_pos.le]
congr 1;dsimp[u];rw[l5 i.ne' hM_pos.ne'];push_cast;ring}
rw[va,<-cs,<-congrFun (hi.continuous.fourierInv_fourier_eq j0 h6) u,q69];congr 1;have ht:=Measure.integral_comp_mul_left (fun v:ℝ=>eC (v*u)*𝓕 f v) (2*v4)⁻¹;rw[inv_inv,wi o,Complex.real_smul] at ht;have ja:((2*v4:ℝ):ℂ)≠0:=by exact_mod_cast o.ne'
have vs:(∫ ξ:ℝ,eC (ξ*u)*𝓕 f ξ)=((2*v4:ℝ):ℂ)⁻¹*∫ ξ:ℝ,eC ((2*v4)⁻¹*ξ*u)*𝓕 f ((2*v4)⁻¹*ξ):=by rw[ht,inv_mul_cancel_left₀ ja]
rw[vs,<-wf];refine zq (qn fun ξ=>?_);dsimp[g,eC]
have c3:(M:ℂ)^(-(ξ:ℂ)*I)*(m:ℂ)^((ξ:ℂ)*I)=wo (2*v4*I*(((2*v4)⁻¹*ξ*u:ℝ):ℂ)):=by{
rw[<-yt m,<-yt M,
 zs (by exact_mod_cast hM_pos.ne'),
 zs (by exact_mod_cast i.ne'),<-kb,
 ← kg hM_pos.le,<-kg i.le]
congr 1;dsimp[u];rw[l5 i.ne' hM_pos.ne'];push_cast;field_simp [ja];ring}
rw[w8 _ ((M:ℂ)^_),c3,l8];ring}
 let S (ξ:ℝ):ℂ:=∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),(α0 m*(m:ℂ)^((ξ:ℂ)*I))*β n*W m n
 have js:Continuous S:=by{
refine q3y _ _ fun m hm=>q3y _ _ fun n _=>?_;have i:(0:ℝ)<(m:ℝ):=by exact_mod_cast (c9 hM (qr.mp hm).1.le)
have : (fun ξ:ℝ=>(m:ℂ)^((ξ:ℂ)*I))=fun (ξ:ℝ)=>wo (Complex.log (m:ℂ)*((ξ:ℂ)*I)):=by
 funext ξ;exact zs (by exact_mod_cast i.ne') _
refine ((continuous_const.mul ?_).mul continuous_const).mul continuous_const;rw[this];fun_prop}
 have ho:∀ ξ:ℝ,‖S ξ‖<=(M:ℝ)*(N:ℝ)*Cα*Cβ:=fun ξ=>by{
calc
 ‖S ξ‖<=∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),Cα*Cβ:=by{
refine (zh _ _).trans (qc fun m hm=>(zh _ _).trans (qc fun n hn=>?_));have v3:0< m:=y6 (by omega) (qr.mp hm).1.le
rw[vn,vn,vn,yg v3];simp only[mul_I_re,ofReal_im,neg_zero,cj,wh]
exact (cg (by positivity) (hWNorm m hm n hn)).trans
 (ql (hαNorm m hm) (hβNorm n hn) (v7 _) hCα)}
 _ = (M:ℝ)*(N:ℝ)*Cα*Cβ:=by
  simp only[qz,t8,show 2*M-M=M by omega,show 2*N-N=N by omega,
   w4];ring}
 have jt:(∑ m∈q8 M (2*M),∑ n∈q8 N (2*N),(α0 m*(m:ℂ)^(-(σ:ℂ)))*β n*W m n)=(M:ℂ)^(-(σ:ℂ))*∫ ξ:ℝ,g ξ*(M:ℂ)^(-(ξ:ℂ)*I)*S ξ:=by{
have vi:∀ m∈q8 M (2*M),∀ n∈q8 N (2*N),(α0 m*(m:ℂ)^(-(σ:ℂ)))*β n*W m n=(M:ℂ)^(-(σ:ℂ))*∫ ξ:ℝ,g ξ*(M:ℂ)^(-(ξ:ℂ)*I)*((α0 m*(m:ℂ)^((ξ:ℂ)*I))*β n*W m n):=fun m hm n _=>by
 rw[u1 m hm,show (α0 m*((M:ℂ)^(-(σ:ℂ))*∫ ξ:ℝ,g ξ*(M:ℂ)^(-(ξ:ℂ)*I)*(m:ℂ)^((ξ:ℂ)*I)))*β n*W m n=(M:ℂ)^(-(σ:ℂ))*((∫ ξ:ℝ,g ξ*(M:ℂ)^(-(ξ:ℂ)*I)*(m:ℂ)^((ξ:ℂ)*I))*
   (α0 m*β n*W m n)) by ring,<-ck]
 refine qt ((M:ℂ)^(-(σ:ℂ))*·) (zq (qn fun ξ=>by ring))
have hr:∀ m∈q8 M (2*M),∀ n∈q8 N (2*N),wl (fun ξ:ℝ=>g ξ*(M:ℂ)^(-(ξ:ℂ)*I)*((α0 m*(m:ℂ)^((ξ:ℂ)*I))*β n*W m n)) volume:=fun m hm n hn=>by{
have i:(0:ℝ)<(m:ℝ):=by exact_mod_cast (c9 hM (qr.mp hm).1.le)
have hc:Continuous (fun ξ:ℝ=>g ξ*(M:ℂ)^(-(ξ:ℂ)*I)*((α0 m*(m:ℂ)^((ξ:ℂ)*I))*β n*W m n)):=by{
have wv:Continuous g:=(ha.comp (continuous_id.div_const _)).const_mul _
have c1:Continuous (fun ξ:ℝ=>(M:ℂ)^(-(ξ:ℂ)*I)):=by
 have : (fun ξ:ℝ=>(M:ℂ)^(-(ξ:ℂ)*I))=fun (ξ:ℝ)=>wo (Complex.log (M:ℂ)*(-(ξ:ℂ)*I)):=by
  funext ξ;exact zs (by exact_mod_cast hM_pos.ne') _
 rw[this];fun_prop
have ct:Continuous (fun ξ:ℝ=>(m:ℂ)^((ξ:ℂ)*I)):=by
 have : (fun ξ:ℝ=>(m:ℂ)^((ξ:ℂ)*I))=fun (ξ:ℝ)=>wo (Complex.log (m:ℂ)*((ξ:ℂ)*I)):=by
  funext ξ;exact zs (by exact_mod_cast i.ne') _
 rw[this];fun_prop
exact (wv.mul c1).mul (((continuous_const.mul ct).mul continuous_const).mul continuous_const)}
refine (l.const_mul (Cα*Cβ)).mono' hc.aestronglyMeasurable (qn fun ξ=>?_);rw[vn,vn (g ξ),vn _ (W m n),vn _ (β n),vn (α0 m),yg hM,yg (c9 hM (qr.mp hm).1.le)];simp only[neg_mul,mul_I_re,neg_re,ofReal_im,neg_zero,cj,wh]
have h1:‖α0 m‖*‖β n‖*‖W m n‖<=Cα*Cβ:=
 (cg (by positivity) (hWNorm m hm n hn)).trans (ql (hαNorm m hm) (hβNorm n hn) (v7 _) hCα)
linarith only [q5 h1 (v7 (g ξ))]}
rw[q6 rfl fun m hm=>q6 rfl fun n hn=>vi m hm n hn,q6 rfl fun m hm=>(qd _ _ _).symm,<-qd];refine qt ((M:ℂ)^(-(σ:ℂ))*·) ?_;rw[q6 rfl fun m hm=>(q3w _ _ fun n hn=>hr m hm n hn).symm,← q3w _ _ fun m hm=>q1x _ _ fun n hn=>hr m hm n hn];refine zq (qn fun ξ=>?_);dsimp[S];simp_rw[qd]}
 have w2:‖(M:ℂ)^(-(σ:ℂ))‖<=1:=by
  rw[yg hM];simp only[neg_re,fv];exact gf (by exact_mod_cast hM) (by linarith)
 have uv:(∫ ξ:ℝ,‖g ξ‖)<=2*K:=by{
have h1:(∫ ξ:ℝ,‖g ξ‖)=∫ v:ℝ,‖𝓕 f v‖:=by
 have ht:=Measure.integral_comp_mul_left (fun v:ℝ=>‖𝓕 f v‖) (2*v4)⁻¹;rw[inv_inv,wi o,kq] at ht
 have b0:(fun ξ:ℝ=>‖g ξ‖)=fun ξ=>(2*v4)⁻¹*‖𝓕 f ((2*v4)⁻¹*ξ)‖:=by
  funext ξ;dsimp[g];rw[vn,norm_inv,ve,vb,wi o,l8]
 rw[b0,wf,ht,inv_mul_cancel_left₀ o.ne']
rw[h1];have hu:wl (fun v:ℝ=>(1+|v|)^(-(2:ℝ))) volume:=by simpa using q2g (n:=2) zo
calc
 (∫ v:ℝ,‖𝓕 f v‖)<=∫ v:ℝ,K*(1+|v|)^(-(2:ℝ)):=by
  refine integral_mono h6.norm (hu.const_mul K) fun v=>?_;have h:=h9 v;rwa[z8 (by positivity),show (2:ℝ)=((2:ℕ):ℝ) by norm_num,qq,<-z7]
 _ = K*∫ v:ℝ,(1+|v|)^(-(2:ℝ)):=wf _ _
 _ <=K*2:=q5 q8v hw.le
 _ = 2*K:=by ring}
 have k1:(∫ ξ in (wg (-T) T)ᶜ,‖g ξ‖)<=8*v4*K/T:=by{
have kd:(wg (-T) T)ᶜ=Set.Iio (-T)∪be T:=by ext ξ;simp only[an,l7,th,lh,k5,not_and_or,n9]
have up:Disjoint (Set.Iio (-T)) (be T):=by rw[mh];intro ξ h1 h2;linarith [lh.mp h1,k5.mp h2]
rw[kd,setIntegral_union up b5 l.integrableOn l.integrableOn]
have ab:∀ ξ:ℝ,ξ≠0->‖g ξ‖<=(2*v4*K)*(|ξ|^(-(2:ℝ))):=fun ξ hξ0=>by{
dsimp[g];rw[vn,norm_inv,ve,vb,wi o];have h1:=h9 (ξ/(2*v4))
have wt:(|ξ| / (2*v4))^2<=(1+|ξ/(2*v4)|)^2:=by
 rw[fu,wi o];exact qp (by positivity) (by linarith) 2
have h2:K/(1+|ξ/(2*v4)|)^2<=K/(|ξ| / (2*v4))^2:=yd hw.le (xe (nb (abs_pos.mpr hξ0) o)) wt
have h3:(2*v4)⁻¹*(K/(|ξ| / (2*v4))^2)=(2*v4*K)*(|ξ|^(-(2:ℝ))):=by
 rw[z8 (z9 ξ),show (2:ℝ)=((2:ℕ):ℝ) by norm_num,qq]
 field_simp [o.ne',(abs_pos.mpr hξ0).ne']
exact (q5 (h1.trans h2) (by positivity)).trans_eq h3}
have hg:IntegrableOn (fun ξ:ℝ=>ξ^(-(2:ℝ))) (be T) volume:=
 integrableOn_Ioi_rpow_of_lt (by norm_num) (by linarith)
have w1:(∫ ξ in be T,‖g ξ‖)<=2*v4*K/T:=by{
calc
 (∫ ξ in be T,‖g ξ‖)<=∫ ξ in be T,(2*v4*K)*ξ^(-(2:ℝ)):=by
  refine bm l.integrableOn (hg.const_mul _) b5 fun ξ hξ=>?_;have uf:0< ξ:=y6 (by linarith) (k5.mp hξ).le
  simpa[wi uf] using ab ξ uf.ne'
 _ = (2*v4*K)*∫ ξ in be T,ξ^(-(2:ℝ)):=wf _ _
 _ = 2*v4*K/T:=by{
rw[integral_Ioi_rpow_of_lt (by norm_num) (by linarith:0< T),
 show -(2:ℝ)+1=-1 by norm_num,ke]
field_simp [(show T≠0 by linarith)]}}
have w0:(∫ ξ in Set.Iio (-T),‖g ξ‖)<=2*v4*K/T:=by{
have j2:IntegrableOn (fun ξ:ℝ=>(-ξ)^(-(2:ℝ))) (Set.Iio (-T)) volume:=by
 rw[<-Measure.map_neg_eq_self (volume:Measure ℝ)];have hm:MeasurableEmbedding (fun x:ℝ=>-x):=(Homeomorph.neg ℝ).measurableEmbedding;rw[hm.integrableOn_map_iff,show (fun x:ℝ=>-x) ⁻¹' Set.Iio (-T)=be T by ext t;simp]
 simpa only [Function.comp_def,neg_neg] using hg
calc
 (∫ ξ in Set.Iio (-T),‖g ξ‖)<=∫ ξ in Set.Iio (-T),(2*v4*K)*(-ξ)^(-(2:ℝ)):=by
  refine bm l.integrableOn (j2.const_mul _) measurableSet_Iio fun ξ hξ=>?_;have u3:ξ<0:=y6 (lh.mp hξ) (by linarith)
  simpa[abs_of_neg u3] using ab ξ u3.ne
 _ = (2*v4*K)*∫ ξ in Set.Iio (-T),(-ξ)^(-(2:ℝ)):=wf _ _
 _ = (2*v4*K)*∫ ξ in be T,ξ^(-(2:ℝ)):=by congr 1;rw[qb8];simp only[neg_neg]
 _ = 2*v4*K/T:=by{
rw[integral_Ioi_rpow_of_lt (by norm_num) (by linarith:0< T),
 show -(2:ℝ)+1=-1 by norm_num,ke]
field_simp [(show T≠0 by linarith)]}}
have u2:0<=v4*K/T:=by positivity
have h4:2*v4*K/T+2*v4*K/T=4*(v4*K/T):=by ring
have h8:8*v4*K/T=8*(v4*K/T):=by ring
linarith only [w1,w0,u2,h4,h8]}
 have h7:wl (fun ξ:ℝ=>‖g ξ‖*‖S ξ‖) volume:=(l.const_mul ((M:ℝ)*(N:ℝ)*Cα*Cβ)).mono'
   (l.aestronglyMeasurable.mul js.norm.aestronglyMeasurable)
   (qn fun ξ=>by
    rw[lj (qs (v7 _) (v7 _))]
    linarith only [q5 (ho ξ) (v7 (g ξ))])
 rw[jt,vn]
 calc
  ‖(M:ℂ)^(-(σ:ℂ))‖*‖∫ ξ:ℝ,g ξ*(M:ℂ)^(-(ξ:ℂ)*I)*S ξ‖
    <= 1*∫ ξ:ℝ,‖g ξ*(M:ℂ)^(-(ξ:ℂ)*I)*S ξ‖:=ql w2 (gx _) (v7 _) wm
  _ = ∫ ξ:ℝ,‖g ξ‖*‖S ξ‖:=by{
rw[zf];refine zq (qn fun ξ=>?_);dsimp only;rw[vn,vn,yg hM];simp only[neg_mul,mul_I_re,neg_re,ofReal_im,neg_zero,cj,wh]}
  _ = (∫ ξ in wg (-T) T,‖g ξ‖*‖S ξ‖)+(∫ ξ in (wg (-T) T)ᶜ,‖g ξ‖*‖S ξ‖):=by rw[<-MeasureTheory.setIntegral_union disjoint_compl_right measurableSet_Icc.compl h7.integrableOn h7.integrableOn,Set.union_compl_self,setIntegral_univ]
  _ <=(∫ ξ in wg (-T) T,‖g ξ‖*Bbox)+(∫ ξ in (wg (-T) T)ᶜ,‖g ξ‖*((M:ℝ)*(N:ℝ)*Cα*Cβ)):=by{
refine zb
 (bm h7.integrableOn (l.mul_const Bbox).integrableOn measurableSet_Icc fun ξ hξ=>q5 (hBox ξ hξ) (v7 _))
 (bm h7.integrableOn (l.mul_const _).integrableOn measurableSet_Icc.compl fun ξ _=>q5 (ho ξ) (v7 _))}
  _ = (∫ ξ in wg (-T) T,‖g ξ‖)*Bbox+(∫ ξ in (wg (-T) T)ᶜ,‖g ξ‖)*((M:ℝ)*(N:ℝ)*Cα*Cβ):=by rw[ck,ck]
  _ <=(2*K)*Bbox+(8*v4*K/T)*((M:ℝ)*(N:ℝ)*Cα*Cβ):=by{
have ji:(∫ ξ in wg (-T) T,‖g ξ‖)<=2*K:=(setIntegral_le_integral l (qn fun _=>v7 _)).trans uv
exact zb (q7 ji hBbox)
 (q7 k1 (by positivity))}
  _ <=max (2*K) (8*v4*K)*Bbox+max (2*K) (8*v4*K)*(M:ℝ)*(N:ℝ)*Cα*Cβ/T:=by{
have h1:=q7 (vk (2*K) (8*v4*K)) hBbox
have h2:(8*v4*K/T)*((M:ℝ)*(N:ℝ)*Cα*Cβ)=
  (8*v4*K)*((M:ℝ)*(N:ℝ)*Cα*Cβ/T):=by ring
have h3:max (2*K) (8*v4*K)*(M:ℝ)*(N:ℝ)*Cα*Cβ/T=
  max (2*K) (8*v4*K)*((M:ℝ)*(N:ℝ)*Cα*Cβ/T):=by ring
rw[h2,h3];exact zb h1 (q7 (vf (2*K) (8*v4*K)) (by positivity))}
end GoldbachMod8a
