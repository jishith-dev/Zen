@INF = external local_unnamed_addr constant double
@I32_MAX = external local_unnamed_addr constant i32
@SEED = external local_unnamed_addr global i64
@TAU = external local_unnamed_addr constant double
@PI = external local_unnamed_addr constant double
@.str_stdlib_stdlib_0 = private unnamed_addr constant [1 x i8] zeroinitializer
@.str_stdlib_stdlib_1 = private unnamed_addr constant [2 x i8] c"a\00"
@.str_stdlib_stdlib_2 = private unnamed_addr constant [2 x i8] c"z\00"
@.str_stdlib_stdlib_3 = private unnamed_addr constant [2 x i8] c"A\00"
@.str_stdlib_stdlib_4 = private unnamed_addr constant [2 x i8] c"Z\00"
@.str_stdlib_stdlib_5 = private unnamed_addr constant [2 x i8] c" \00"
@.str_stdlib_stdlib_6 = private unnamed_addr constant [2 x i8] c"\0A\00"
@.str_stdlib_stdlib_7 = private unnamed_addr constant [2 x i8] c"\09\00"
@.str_stdlib_stdlib_8 = private unnamed_addr constant [2 x i8] c".\00"
@.str_stdlib_stdlib_9 = private unnamed_addr constant [2 x i8] c"|\00"
@.str_stdlib_stdlib_10 = private unnamed_addr constant [2 x i8] c"?\00"
@.str_stdlib_stdlib_11 = private unnamed_addr constant [2 x i8] c"*\00"
@.str_stdlib_stdlib_12 = private unnamed_addr constant [2 x i8] c"#\00"
@.str_stdlib_stdlib_13 = private unnamed_addr constant [2 x i8] c"d\00"
@.str_stdlib_stdlib_14 = private unnamed_addr constant [2 x i8] c"0\00"
@.str_stdlib_stdlib_15 = private unnamed_addr constant [2 x i8] c"9\00"
@.str_stdlib_stdlib_16 = private unnamed_addr constant [53 x i8] c"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ\00"
@.str_stdlib_stdlib_17 = private unnamed_addr constant [2 x i8] c"x\00"
@.str_stdlib_stdlib_18 = private unnamed_addr constant [63 x i8] c"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789\00"
@.str_stdlib_stdlib_19 = private unnamed_addr constant [2 x i8] c"s\00"
@.str_stdlib_stdlib_20 = private unnamed_addr constant [2 x i8] c":\00"
@.str_stdlib_stdlib_21 = private unnamed_addr constant [5 x i8] c":int\00"
@.str_stdlib_stdlib_22 = private unnamed_addr constant [2 x i8] c"-\00"
@.str_stdlib_stdlib_23 = private unnamed_addr constant [4 x i8] c":id\00"
@.str_stdlib_stdlib_24 = private unnamed_addr constant [2 x i8] c"_\00"
@.str_stdlib_stdlib_25 = private unnamed_addr constant [8 x i8] c":string\00"
@.str_stdlib_stdlib_26 = private unnamed_addr constant [2 x i8] c"[\00"
@.str_stdlib_stdlib_27 = private unnamed_addr constant [2 x i8] c"]\00"
@.str_stdlib_stdlib_28 = private unnamed_addr constant [2 x i8] c",\00"
@.str_stdlib_stdlib_29 = private unnamed_addr constant [2 x i8] c"\0D\00"
@.str_stdlib_stdlib_30 = private unnamed_addr constant [2 x i8] c"\22\00"
@.str_stdlib_stdlib_31 = private unnamed_addr constant [2 x i8] c"{\00"
@.str_stdlib_stdlib_32 = private unnamed_addr constant [2 x i8] c"}\00"
@.str_stdlib_stdlib_33 = private unnamed_addr constant [5 x i8] c"null\00"

declare void @_zen_list_set_meta(ptr, i32, i32) local_unnamed_addr

declare void @_zen_list_push(ptr, ptr) local_unnamed_addr

declare ptr @_zen_list_new(i64) local_unnamed_addr

declare ptr @_int_to_string_ascii(i32) local_unnamed_addr

declare i32 @_string_to_int_ascii(ptr) local_unnamed_addr

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @strcmp(ptr captures(none), ptr captures(none)) local_unnamed_addr #0

declare void @zen_release(ptr) local_unnamed_addr

declare void @_zen_string_free(ptr) local_unnamed_addr

declare ptr @_str_concat(ptr, ptr) local_unnamed_addr

declare ptr @_zen_char_to_string(i8) local_unnamed_addr

declare void @_zen_str_check(ptr, i32) local_unnamed_addr

declare ptr @_str_dup(ptr) local_unnamed_addr

declare i32 @strlen(ptr) local_unnamed_addr

declare void @zen_retain(ptr) local_unnamed_addr

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define i1 @_zen_std_isEven(i32 %t0) local_unnamed_addr #1 {
entry:
  %0 = and i32 %t0, 1
  %t3 = icmp eq i32 %0, 0
  ret i1 %t3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define i1 @_zen_std_isOdd(i32 %t0) local_unnamed_addr #1 {
entry:
  %0 = and i32 %t0, 1
  %t3 = icmp ne i32 %0, 0
  ret i1 %t3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define i1 @_zen_std_isPositive(i32 %t0) local_unnamed_addr #1 {
entry:
  %t2 = icmp sgt i32 %t0, 0
  ret i1 %t2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define i1 @_zen_std_isNegative(i32 %t0) local_unnamed_addr #1 {
entry:
  %t2 = icmp slt i32 %t0, 0
  ret i1 %t2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define i1 @_zen_std_isNaN(double %t0) local_unnamed_addr #1 {
entry:
  %t3 = fcmp uno double %t0, 0.000000e+00
  ret i1 %t3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define range(i32 0, -2147483647) i32 @_zen_std_abs(i32 %t0) local_unnamed_addr #1 {
entry:
  %common.ret.op = tail call i32 @llvm.abs.i32(i32 %t0, i1 false)
  ret i32 %common.ret.op
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define i32 @_zen_std_max(i32 %t0, i32 %t1) local_unnamed_addr #1 {
entry:
  %common.ret.op = tail call i32 @llvm.smax.i32(i32 %t0, i32 %t1)
  ret i32 %common.ret.op
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define i32 @_zen_std_min(i32 %t0, i32 %t1) local_unnamed_addr #1 {
entry:
  %common.ret.op = tail call i32 @llvm.smin.i32(i32 %t0, i32 %t1)
  ret i32 %common.ret.op
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define i32 @_zen_std_clamp(i32 %t0, i32 %t1, i32 %t2) local_unnamed_addr #1 {
entry:
  %t5 = icmp slt i32 %t0, %t1
  %t2.t0 = tail call i32 @llvm.smin.i32(i32 %t0, i32 %t2)
  %common.ret.op = select i1 %t5, i32 %t1, i32 %t2.t0
  ret i32 %common.ret.op
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define range(i32 -1, 2) i32 @_zen_std_sign(i32 %t0) local_unnamed_addr #1 {
entry:
  %t0.lobit = ashr i32 %t0, 31
  %t2.inv = icmp slt i32 %t0, 1
  %common.ret.op = select i1 %t2.inv, i32 %t0.lobit, i32 1
  ret i32 %common.ret.op
}

; Function Attrs: nofree norecurse nosync nounwind memory(none)
define double @_zen_std_pow(i32 %t0, i32 %t1) local_unnamed_addr #2 {
entry:
  %t3 = icmp eq i32 %t1, 0
  br i1 %t3, label %common.ret, label %end14

common.ret:                                       ; preds = %whileBody29, %whileEnd30, %end14, %if17, %if23, %entry, %if34
  %common.ret.op = phi double [ %t42, %if34 ], [ 1.000000e+00, %entry ], [ %., %if23 ], [ %spec.select, %if17 ], [ 1.000000e+00, %end14 ], [ %t23.0.lcssa, %whileEnd30 ], [ %t34, %whileBody29 ]
  ret double %common.ret.op

end14:                                            ; preds = %entry
  switch i32 %t0, label %end22 [
    i32 0, label %if17
    i32 1, label %common.ret
    i32 -1, label %if23
  ]

if17:                                             ; preds = %end14
  %t7 = icmp sgt i32 %t1, 0
  %t8 = load double, ptr @INF, align 8
  %spec.select = select i1 %t7, double 0.000000e+00, double %t8
  br label %common.ret

if23:                                             ; preds = %end14
  %0 = and i32 %t1, 1
  %t15 = icmp eq i32 %0, 0
  %. = select i1 %t15, double 1.000000e+00, double -1.000000e+00
  br label %common.ret

end22:                                            ; preds = %end14
  %t18 = icmp slt i32 %t1, 0
  %spec.select10 = tail call i32 @llvm.abs.i32(i32 %t1, i1 false)
  %t2712 = icmp sgt i32 %spec.select10, 0
  br i1 %t2712, label %whileBody29.lr.ph, label %whileEnd30

whileBody29.lr.ph:                                ; preds = %end22
  %t30 = sitofp i32 %t0 to double
  %t34 = load double, ptr @INF, align 8
  br label %whileBody29

whileCond28:                                      ; preds = %whileBody29
  %t38 = add nuw nsw i32 %t24.014, 1
  %t27 = icmp slt i32 %t38, %spec.select10
  br i1 %t27, label %whileBody29, label %whileEnd30

whileBody29:                                      ; preds = %whileBody29.lr.ph, %whileCond28
  %t24.014 = phi i32 [ 0, %whileBody29.lr.ph ], [ %t38, %whileCond28 ]
  %t23.013 = phi double [ 1.000000e+00, %whileBody29.lr.ph ], [ %t31, %whileCond28 ]
  %t31 = fmul double %t23.013, %t30
  %t35 = fcmp oeq double %t31, %t34
  br i1 %t35, label %common.ret, label %whileCond28

whileEnd30:                                       ; preds = %whileCond28, %end22
  %t23.0.lcssa = phi double [ 1.000000e+00, %end22 ], [ %t31, %whileCond28 ]
  br i1 %t18, label %if34, label %common.ret

if34:                                             ; preds = %whileEnd30
  %t42 = fdiv double 1.000000e+00, %t23.0.lcssa
  br label %common.ret
}

; Function Attrs: nofree norecurse nosync nounwind memory(none)
define double @_zen_std_sqrt(double %t0) local_unnamed_addr #2 {
entry:
  %t2 = fcmp olt double %t0, 0.000000e+00
  br i1 %t2, label %common.ret, label %end35

common.ret:                                       ; preds = %loopBody40, %end35, %entry
  %common.ret.op = phi double [ -1.000000e+00, %entry ], [ 0.000000e+00, %end35 ], [ %t18, %loopBody40 ]
  ret double %common.ret.op

end35:                                            ; preds = %entry
  %t5 = fcmp oeq double %t0, 0.000000e+00
  br i1 %t5, label %common.ret, label %loopBody40

loopBody40:                                       ; preds = %end35, %loopBody40
  %t7.03 = phi double [ %t18, %loopBody40 ], [ %t0, %end35 ]
  %t10.02 = phi i32 [ %t27, %loopBody40 ], [ 0, %end35 ]
  %t16 = fdiv double %t0, %t7.03
  %t17 = fadd double %t7.03, %t16
  %t18 = fmul double %t17, 5.000000e-01
  %t22 = fcmp une double %t18, %t7.03
  %t27 = add nuw nsw i32 %t10.02, 1
  %t12 = icmp samesign ult i32 %t10.02, 49
  %or.cond = select i1 %t22, i1 %t12, i1 false
  br i1 %or.cond, label %loopBody40, label %common.ret
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define i32 @_zen_std_square(i32 %t0) local_unnamed_addr #1 {
entry:
  %t3 = mul i32 %t0, %t0
  ret i32 %t3
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define i32 @_zen_std_cube(i32 %t0) local_unnamed_addr #1 {
entry:
  %t3 = mul i32 %t0, %t0
  %t5 = mul i32 %t3, %t0
  ret i32 %t5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define i32 @_zen_std_floor(double %t0) local_unnamed_addr #1 {
entry:
  %t2 = fptosi double %t0 to i32
  %t6 = fcmp olt double %t0, 0.000000e+00
  %t11 = sitofp i32 %t2 to double
  %t10 = fcmp une double %t0, %t11
  %t4 = select i1 %t6, i1 %t10, i1 false
  %t13 = sext i1 %t4 to i32
  %common.ret.op = add i32 %t13, %t2
  ret i32 %common.ret.op
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define i32 @_zen_std_ceil(double %t0) local_unnamed_addr #1 {
entry:
  %t2 = fptosi double %t0 to i32
  %t7 = sitofp i32 %t2 to double
  %t6 = fcmp une double %t0, %t7
  %t10 = fcmp ogt double %t0, 0.000000e+00
  %or.cond = and i1 %t10, %t6
  %t13 = zext i1 %or.cond to i32
  %spec.select = add i32 %t13, %t2
  ret i32 %spec.select
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define i32 @_zen_std_round(double %t0) local_unnamed_addr #1 {
entry:
  %t2 = fptosi double %t0 to i32
  %t7 = sitofp i32 %t2 to double
  %t8 = fsub double %t0, %t7
  %t10 = fcmp ult double %t0, 0.000000e+00
  br i1 %t10, label %end55, label %if56

if56:                                             ; preds = %entry
  %t13 = fcmp ult double %t8, 5.000000e-01
  br i1 %t13, label %common.ret, label %if58

common.ret:                                       ; preds = %end55, %if56, %if60, %if58
  %common.ret.op = phi i32 [ %t15, %if58 ], [ %t20, %if60 ], [ %t2, %if56 ], [ %t2, %end55 ]
  ret i32 %common.ret.op

if58:                                             ; preds = %if56
  %t15 = add i32 %t2, 1
  br label %common.ret

end55:                                            ; preds = %entry
  %t18 = fcmp ugt double %t8, -5.000000e-01
  br i1 %t18, label %common.ret, label %if60

if60:                                             ; preds = %end55
  %t20 = add i32 %t2, -1
  br label %common.ret
}

; Function Attrs: nofree norecurse nosync nounwind memory(none)
define double @_zen_std_toFixed(double %t0, i32 %t1) local_unnamed_addr #2 {
entry:
  %t3 = icmp slt i32 %t1, 0
  br i1 %t3, label %common.ret, label %end61

common.ret:                                       ; preds = %entry, %_zen_std_round.exit
  %common.ret.op = phi double [ %t18, %_zen_std_round.exit ], [ %t0, %entry ]
  ret double %common.ret.op

end61:                                            ; preds = %entry
  %t3.i = icmp eq i32 %t1, 0
  br i1 %t3.i, label %_zen_std_pow.exit, label %whileBody29.lr.ph.i

whileBody29.lr.ph.i:                              ; preds = %end61
  %t34.i = load double, ptr @INF, align 8
  br label %whileBody29.i

whileCond28.i:                                    ; preds = %whileBody29.i
  %t38.i = add nuw nsw i32 %t24.014.i, 1
  %t27.i = icmp slt i32 %t38.i, %t1
  br i1 %t27.i, label %whileBody29.i, label %_zen_std_pow.exit

whileBody29.i:                                    ; preds = %whileCond28.i, %whileBody29.lr.ph.i
  %t24.014.i = phi i32 [ 0, %whileBody29.lr.ph.i ], [ %t38.i, %whileCond28.i ]
  %t23.013.i = phi double [ 1.000000e+00, %whileBody29.lr.ph.i ], [ %t31.i, %whileCond28.i ]
  %t31.i = fmul double %t23.013.i, 1.000000e+01
  %t35.i = fcmp oeq double %t31.i, %t34.i
  br i1 %t35.i, label %_zen_std_pow.exit, label %whileCond28.i

_zen_std_pow.exit:                                ; preds = %whileCond28.i, %whileBody29.i, %end61
  %common.ret.op.i = phi double [ 1.000000e+00, %end61 ], [ %t31.i, %whileCond28.i ], [ %t34.i, %whileBody29.i ]
  %t11 = fmul double %t0, %common.ret.op.i
  %t2.i = fptosi double %t11 to i32
  %t7.i = sitofp i32 %t2.i to double
  %t8.i = fsub double %t11, %t7.i
  %t10.i = fcmp ult double %t11, 0.000000e+00
  br i1 %t10.i, label %end55.i, label %if56.i

if56.i:                                           ; preds = %_zen_std_pow.exit
  %t13.i = fcmp ult double %t8.i, 5.000000e-01
  br i1 %t13.i, label %_zen_std_round.exit, label %if58.i

if58.i:                                           ; preds = %if56.i
  %t15.i = add i32 %t2.i, 1
  br label %_zen_std_round.exit

end55.i:                                          ; preds = %_zen_std_pow.exit
  %t18.i3 = fcmp ugt double %t8.i, -5.000000e-01
  br i1 %t18.i3, label %_zen_std_round.exit, label %if60.i

if60.i:                                           ; preds = %end55.i
  %t20.i = add i32 %t2.i, -1
  br label %_zen_std_round.exit

_zen_std_round.exit:                              ; preds = %if56.i, %if58.i, %end55.i, %if60.i
  %common.ret.op.i2 = phi i32 [ %t15.i, %if58.i ], [ %t20.i, %if60.i ], [ %t2.i, %if56.i ], [ %t2.i, %end55.i ]
  %t17 = sitofp i32 %common.ret.op.i2 to double
  %t18 = fdiv double %t17, %common.ret.op.i
  br label %common.ret
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define i32 @_zen_std_mod(i32 %t0, i32 %t1) local_unnamed_addr #1 {
entry:
  %spec.select = tail call i32 @llvm.abs.i32(i32 %t1, i1 false)
  %t10 = srem i32 %t0, %spec.select
  %t12 = icmp slt i32 %t10, 0
  %t15 = select i1 %t12, i32 %spec.select, i32 0
  %common.ret.op = add i32 %t15, %t10
  ret i32 %common.ret.op
}

; Function Attrs: nofree norecurse nosync nounwind memory(none)
define i32 @_zen_std_gcd(i32 %t0, i32 %t1) local_unnamed_addr #2 {
entry:
  %common.ret.op.i = tail call range(i32 0, -2147483647) i32 @llvm.abs.i32(i32 %t0, i1 false)
  %t7.not7 = icmp eq i32 %t1, 0
  br i1 %t7.not7, label %whileEnd69, label %whileBody68.preheader

whileBody68.preheader:                            ; preds = %entry
  %common.ret.op.i6 = tail call range(i32 0, -2147483647) i32 @llvm.abs.i32(i32 %t1, i1 false)
  br label %whileBody68

whileBody68:                                      ; preds = %whileBody68.preheader, %whileBody68
  %b.addr.09 = phi i32 [ %t12, %whileBody68 ], [ %common.ret.op.i6, %whileBody68.preheader ]
  %a.addr.08 = phi i32 [ %b.addr.09, %whileBody68 ], [ %common.ret.op.i, %whileBody68.preheader ]
  %t12 = srem i32 %a.addr.08, %b.addr.09
  %t7.not = icmp eq i32 %t12, 0
  br i1 %t7.not, label %whileEnd69, label %whileBody68

whileEnd69:                                       ; preds = %whileBody68, %entry
  %a.addr.0.lcssa = phi i32 [ %common.ret.op.i, %entry ], [ %b.addr.09, %whileBody68 ]
  ret i32 %a.addr.0.lcssa
}

; Function Attrs: nofree norecurse nosync nounwind memory(none)
define range(i32 0, -2147483647) i32 @_zen_std_lcm(i32 %t0, i32 %t1) local_unnamed_addr #2 {
entry:
  %t4 = icmp eq i32 %t0, 0
  %t6 = icmp eq i32 %t1, 0
  %t2 = select i1 %t4, i1 true, i1 %t6
  br i1 %t2, label %common.ret, label %whileBody68.preheader.i

common.ret:                                       ; preds = %entry, %_zen_std_gcd.exit
  %common.ret.op = phi i32 [ %common.ret.op.i, %_zen_std_gcd.exit ], [ 0, %entry ]
  ret i32 %common.ret.op

whileBody68.preheader.i:                          ; preds = %entry
  %common.ret.op.i.i = tail call range(i32 0, -2147483647) i32 @llvm.abs.i32(i32 %t0, i1 false)
  %common.ret.op.i6.i = tail call range(i32 0, -2147483647) i32 @llvm.abs.i32(i32 %t1, i1 false)
  br label %whileBody68.i

whileBody68.i:                                    ; preds = %whileBody68.i, %whileBody68.preheader.i
  %b.addr.09.i = phi i32 [ %t12.i, %whileBody68.i ], [ %common.ret.op.i6.i, %whileBody68.preheader.i ]
  %a.addr.08.i = phi i32 [ %b.addr.09.i, %whileBody68.i ], [ %common.ret.op.i.i, %whileBody68.preheader.i ]
  %t12.i = srem i32 %a.addr.08.i, %b.addr.09.i
  %t7.not.i = icmp eq i32 %t12.i, 0
  br i1 %t7.not.i, label %_zen_std_gcd.exit, label %whileBody68.i

_zen_std_gcd.exit:                                ; preds = %whileBody68.i
  %t11 = sdiv i32 %t0, %b.addr.09.i
  %t13 = mul i32 %t11, %t1
  %common.ret.op.i = tail call range(i32 0, -2147483647) i32 @llvm.abs.i32(i32 %t13, i1 false)
  br label %common.ret
}

; Function Attrs: nofree norecurse nosync nounwind memory(none)
define double @_zen_std_factorial(i32 %t0) local_unnamed_addr #2 {
entry:
  %t2 = icmp slt i32 %t0, 0
  br i1 %t2, label %common.ret, label %end76

common.ret:                                       ; preds = %whileBody81, %end76, %entry
  %common.ret.op = phi double [ -1.000000e+00, %entry ], [ 1.000000e+00, %end76 ], [ %t13, %whileBody81 ]
  ret double %common.ret.op

end76:                                            ; preds = %entry
  %t9.not5 = icmp eq i32 %t0, 0
  br i1 %t9.not5, label %common.ret, label %whileBody81

whileBody81:                                      ; preds = %end76, %whileBody81
  %t5.07 = phi double [ %t13, %whileBody81 ], [ 1.000000e+00, %end76 ]
  %t6.06 = phi i32 [ %t16, %whileBody81 ], [ 1, %end76 ]
  %t12 = sitofp i32 %t6.06 to double
  %t13 = fmul double %t5.07, %t12
  %t16 = add i32 %t6.06, 1
  %t9.not = icmp sgt i32 %t16, %t0
  br i1 %t9.not, label %common.ret, label %whileBody81
}

; Function Attrs: nofree norecurse nosync nounwind memory(none)
define noundef i1 @_zen_std_isPrime(i32 %t0) local_unnamed_addr #2 {
entry:
  %t2 = icmp slt i32 %t0, 2
  br i1 %t2, label %common.ret, label %end83

common.ret:                                       ; preds = %_zen_std_sqrt.exit, %whileBody90, %end85, %end83, %entry
  %common.ret.op = phi i1 [ false, %entry ], [ true, %end83 ], [ false, %end85 ], [ %t12, %whileBody90 ], [ %t12, %_zen_std_sqrt.exit ]
  ret i1 %common.ret.op

end83:                                            ; preds = %entry
  %t4 = icmp eq i32 %t0, 2
  br i1 %t4, label %common.ret, label %end85

end85:                                            ; preds = %end83
  %0 = and i32 %t0, 1
  %t3.i = icmp eq i32 %0, 0
  br i1 %t3.i, label %common.ret, label %whileCond89.preheader

whileCond89.preheader:                            ; preds = %end85
  %t10 = uitofp nneg i32 %t0 to double
  br label %whileCond89

whileCond89:                                      ; preds = %whileBody90, %whileCond89.preheader
  %t7.0 = phi i32 [ %t19, %whileBody90 ], [ 3, %whileCond89.preheader ]
  br label %loopBody40.i

loopBody40.i:                                     ; preds = %whileCond89, %loopBody40.i
  %t7.03.i = phi double [ %t10, %whileCond89 ], [ %t18.i, %loopBody40.i ]
  %t10.02.i = phi i32 [ 0, %whileCond89 ], [ %t27.i, %loopBody40.i ]
  %t16.i = fdiv double %t10, %t7.03.i
  %t17.i = fadd double %t7.03.i, %t16.i
  %t18.i = fmul double %t17.i, 5.000000e-01
  %t22.i = fcmp une double %t18.i, %t7.03.i
  %t27.i = add nuw nsw i32 %t10.02.i, 1
  %t12.i = icmp samesign ult i32 %t10.02.i, 49
  %or.cond.i = select i1 %t22.i, i1 %t12.i, i1 false
  br i1 %or.cond.i, label %loopBody40.i, label %_zen_std_sqrt.exit

_zen_std_sqrt.exit:                               ; preds = %loopBody40.i
  %t13 = sitofp i32 %t7.0 to double
  %t12 = fcmp ult double %t18.i, %t13
  br i1 %t12, label %common.ret, label %whileBody90

whileBody90:                                      ; preds = %_zen_std_sqrt.exit
  %t16 = srem i32 %t0, %t7.0
  %t17 = icmp eq i32 %t16, 0
  %t19 = add i32 %t7.0, 2
  br i1 %t17, label %common.ret, label %whileCond89
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define double @_zen_std_lerp(double %t0, double %t1, double %t2) local_unnamed_addr #1 {
entry:
  %t6 = fsub double %t1, %t0
  %t8 = fmul double %t6, %t2
  %t9 = fadd double %t0, %t8
  ret double %t9
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define double @_zen_std_normalize(double %t0, double %t1, double %t2) local_unnamed_addr #1 {
entry:
  %t5 = fcmp oeq double %t1, %t2
  br i1 %t5, label %common.ret, label %end94

common.ret:                                       ; preds = %entry, %end94
  %common.ret.op = phi double [ %t12, %end94 ], [ 0.000000e+00, %entry ]
  ret double %common.ret.op

end94:                                            ; preds = %entry
  %t8 = fsub double %t0, %t1
  %t11 = fsub double %t2, %t1
  %t12 = fdiv double %t8, %t11
  br label %common.ret
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define i1 @_zen_std_between(i32 %t0, i32 %t1, i32 %t2) local_unnamed_addr #1 {
entry:
  %t6 = icmp sge i32 %t0, %t1
  %t9 = icmp sle i32 %t0, %t2
  %t3 = select i1 %t6, i1 %t9, i1 false
  ret i1 %t3
}

define ptr @_zen_std_reverse(ptr %t0) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  %t2 = tail call i32 @strlen(ptr %t0)
  %t6 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t7.03 = add i32 %t2, -1
  %t114 = icmp sgt i32 %t7.03, -1
  br i1 %t114, label %whileBody101, label %whileEnd102

whileBody101:                                     ; preds = %entry, %whileBody101
  %t7.06 = phi i32 [ %t7.0, %whileBody101 ], [ %t7.03, %entry ]
  %t4.05 = phi ptr [ %t19, %whileBody101 ], [ %t6, %entry ]
  tail call void @_zen_str_check(ptr %t0, i32 %t7.06)
  %0 = zext nneg i32 %t7.06 to i64
  %t15 = getelementptr i8, ptr %t0, i64 %0
  %t16 = load i8, ptr %t15, align 1
  %t17 = tail call ptr @_zen_char_to_string(i8 %t16)
  %t19 = tail call ptr @_str_concat(ptr %t4.05, ptr %t17)
  tail call void @_zen_string_free(ptr %t17)
  tail call void @zen_release(ptr %t4.05)
  %t7.0 = add nsw i32 %t7.06, -1
  %t11.not = icmp eq i32 %t7.06, 0
  br i1 %t11.not, label %whileEnd102, label %whileBody101

whileEnd102:                                      ; preds = %whileBody101, %entry
  %t4.0.lcssa = phi ptr [ %t6, %entry ], [ %t19, %whileBody101 ]
  tail call void @zen_release(ptr %t0)
  ret ptr %t4.0.lcssa
}

define i32 @_zen_std_indexOf(ptr %t0, ptr %t1) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  tail call void @zen_retain(ptr %t1)
  %t3 = tail call i32 @strlen(ptr %t0)
  %t6 = tail call i32 @strlen(ptr %t1)
  %t9 = icmp eq i32 %t6, 0
  br i1 %t9, label %common.ret, label %whileCond105.preheader

whileCond105.preheader:                           ; preds = %entry
  %t16 = sub i32 %t3, %t6
  %t17.not13 = icmp slt i32 %t16, 0
  br i1 %t17.not13, label %common.ret, label %whileCond108.preheader.lr.ph

whileCond108.preheader.lr.ph:                     ; preds = %whileCond105.preheader
  %t2210 = icmp sgt i32 %t6, 0
  br label %whileCond108.preheader

common.ret:                                       ; preds = %end113, %whileEnd110, %whileCond108.preheader, %whileCond105.preheader, %entry
  %common.ret.op = phi i32 [ 0, %entry ], [ -1, %whileCond105.preheader ], [ 0, %whileCond108.preheader ], [ %t12.014, %whileEnd110 ], [ -1, %end113 ]
  tail call void @zen_release(ptr %t1)
  tail call void @zen_release(ptr %t0)
  ret i32 %common.ret.op

whileCond108.preheader:                           ; preds = %whileCond108.preheader.lr.ph, %end113
  %t12.014 = phi i32 [ 0, %whileCond108.preheader.lr.ph ], [ %t48, %end113 ]
  br i1 %t2210, label %whileBody109, label %common.ret

whileBody109:                                     ; preds = %whileCond108.preheader, %whileBody109
  %t18.012 = phi i1 [ %spec.select, %whileBody109 ], [ true, %whileCond108.preheader ]
  %t19.011 = phi i32 [ %t41, %whileBody109 ], [ 0, %whileCond108.preheader ]
  %t26 = add i32 %t19.011, %t12.014
  tail call void @_zen_str_check(ptr %t0, i32 %t26)
  %0 = sext i32 %t26 to i64
  %t27 = getelementptr i8, ptr %t0, i64 %0
  %t28 = load i8, ptr %t27, align 1
  %t29 = tail call ptr @_zen_char_to_string(i8 %t28)
  tail call void @_zen_str_check(ptr %t1, i32 %t19.011)
  %1 = zext nneg i32 %t19.011 to i64
  %t33 = getelementptr i8, ptr %t1, i64 %1
  %t34 = load i8, ptr %t33, align 1
  %t35 = tail call ptr @_zen_char_to_string(i8 %t34)
  %t37 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t29, ptr noundef nonnull dereferenceable(1) %t35)
  tail call void @_zen_string_free(ptr nonnull %t29)
  tail call void @_zen_string_free(ptr nonnull %t35)
  %t38.not = icmp eq i32 %t37, 0
  %spec.select = select i1 %t38.not, i1 %t18.012, i1 false
  %t41 = add nuw nsw i32 %t19.011, 1
  %t22 = icmp slt i32 %t41, %t6
  br i1 %t22, label %whileBody109, label %whileEnd110

whileEnd110:                                      ; preds = %whileBody109
  br i1 %spec.select, label %common.ret, label %end113

end113:                                           ; preds = %whileEnd110
  %t48 = add i32 %t12.014, 1
  %t17.not = icmp sgt i32 %t48, %t16
  br i1 %t17.not, label %common.ret, label %whileCond108.preheader
}

define i32 @_zen_std_lastIndexOf(ptr %t0, ptr %t1) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  tail call void @zen_retain(ptr %t1)
  %t3 = tail call i32 @strlen(ptr %t0)
  %t6 = tail call i32 @strlen(ptr %t1)
  %t9 = icmp eq i32 %t6, 0
  br i1 %t9, label %common.ret, label %end115

common.ret:                                       ; preds = %end125, %whileEnd122, %whileCond120.preheader, %end115, %entry
  %common.ret.op = phi i32 [ %t3, %entry ], [ -1, %end115 ], [ %t16, %whileCond120.preheader ], [ %t13.015, %whileEnd122 ], [ -1, %end125 ]
  tail call void @zen_release(ptr %t1)
  tail call void @zen_release(ptr %t0)
  ret i32 %common.ret.op

end115:                                           ; preds = %entry
  %t16 = sub i32 %t3, %t6
  %t1814 = icmp sgt i32 %t16, -1
  br i1 %t1814, label %whileCond120.preheader.lr.ph, label %common.ret

whileCond120.preheader.lr.ph:                     ; preds = %end115
  %t2311 = icmp sgt i32 %t6, 0
  br label %whileCond120.preheader

whileCond120.preheader:                           ; preds = %whileCond120.preheader.lr.ph, %end125
  %t13.015 = phi i32 [ %t16, %whileCond120.preheader.lr.ph ], [ %t49, %end125 ]
  br i1 %t2311, label %whileBody121, label %common.ret

whileBody121:                                     ; preds = %whileCond120.preheader, %whileBody121
  %t19.013 = phi i1 [ %spec.select, %whileBody121 ], [ true, %whileCond120.preheader ]
  %t20.012 = phi i32 [ %t42, %whileBody121 ], [ 0, %whileCond120.preheader ]
  %t27 = add nuw i32 %t20.012, %t13.015
  tail call void @_zen_str_check(ptr %t0, i32 %t27)
  %0 = sext i32 %t27 to i64
  %t28 = getelementptr i8, ptr %t0, i64 %0
  %t29 = load i8, ptr %t28, align 1
  %t30 = tail call ptr @_zen_char_to_string(i8 %t29)
  tail call void @_zen_str_check(ptr %t1, i32 %t20.012)
  %1 = zext nneg i32 %t20.012 to i64
  %t34 = getelementptr i8, ptr %t1, i64 %1
  %t35 = load i8, ptr %t34, align 1
  %t36 = tail call ptr @_zen_char_to_string(i8 %t35)
  %t38 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t30, ptr noundef nonnull dereferenceable(1) %t36)
  tail call void @_zen_string_free(ptr nonnull %t30)
  tail call void @_zen_string_free(ptr nonnull %t36)
  %t39.not = icmp eq i32 %t38, 0
  %spec.select = select i1 %t39.not, i1 %t19.013, i1 false
  %t42 = add nuw nsw i32 %t20.012, 1
  %t23 = icmp slt i32 %t42, %t6
  br i1 %t23, label %whileBody121, label %whileEnd122

whileEnd122:                                      ; preds = %whileBody121
  br i1 %spec.select, label %common.ret, label %end125

end125:                                           ; preds = %whileEnd122
  %t49 = add nsw i32 %t13.015, -1
  %t18 = icmp sgt i32 %t13.015, 0
  br i1 %t18, label %whileCond120.preheader, label %common.ret
}

define ptr @_zen_std_slice(ptr %t0, i32 %t1, i32 %t2) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  %t4 = tail call i32 @strlen(ptr %t0)
  %spec.store.select = tail call i32 @llvm.smax.i32(i32 %t1, i32 0)
  %spec.select = tail call i32 @llvm.smin.i32(i32 %t2, i32 %t4)
  %t16 = icmp sle i32 %spec.store.select, %spec.select
  %t18 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t278 = icmp samesign ult i32 %spec.store.select, %spec.select
  %or.cond = select i1 %t16, i1 %t278, i1 false
  br i1 %or.cond, label %whileBody134, label %common.ret

common.ret:                                       ; preds = %whileBody134, %entry
  %common.ret.op = phi ptr [ %t18, %entry ], [ %t35, %whileBody134 ]
  tail call void @zen_release(ptr %t0)
  ret ptr %common.ret.op

whileBody134:                                     ; preds = %entry, %whileBody134
  %t20.010 = phi ptr [ %t35, %whileBody134 ], [ %t18, %entry ]
  %t23.09 = phi i32 [ %t39, %whileBody134 ], [ %spec.store.select, %entry ]
  tail call void @_zen_str_check(ptr %t0, i32 %t23.09)
  %0 = zext nneg i32 %t23.09 to i64
  %t31 = getelementptr i8, ptr %t0, i64 %0
  %t32 = load i8, ptr %t31, align 1
  %t33 = tail call ptr @_zen_char_to_string(i8 %t32)
  %t35 = tail call ptr @_str_concat(ptr %t20.010, ptr %t33)
  tail call void @_zen_string_free(ptr %t33)
  tail call void @zen_release(ptr %t20.010)
  %t39 = add nuw nsw i32 %t23.09, 1
  %t27 = icmp slt i32 %t39, %spec.select
  br i1 %t27, label %whileBody134, label %common.ret
}

define ptr @_zen_std_charAt(ptr %t0, i32 %t1) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  %t3 = tail call i32 @strlen(ptr %t0)
  %t7 = icmp slt i32 %t1, 0
  %t10 = icmp sge i32 %t1, %t3
  %t5 = select i1 %t7, i1 true, i1 %t10
  br i1 %t5, label %if141, label %end136

common.ret:                                       ; preds = %end136, %if141
  %common.ret.op = phi ptr [ %t12, %if141 ], [ %t18, %end136 ]
  tail call void @zen_release(ptr %t0)
  ret ptr %common.ret.op

if141:                                            ; preds = %entry
  %t12 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %common.ret

end136:                                           ; preds = %entry
  tail call void @_zen_str_check(ptr %t0, i32 %t1)
  %0 = zext nneg i32 %t1 to i64
  %t16 = getelementptr i8, ptr %t0, i64 %0
  %t17 = load i8, ptr %t16, align 1
  %t18 = tail call ptr @_zen_char_to_string(i8 %t17)
  br label %common.ret
}

define ptr @_zen_std_replace(ptr %t0, ptr %t1, ptr %t2) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  tail call void @zen_retain(ptr %t1)
  tail call void @zen_retain(ptr %t2)
  %t4 = tail call i32 @strlen(ptr %t0)
  %t7 = tail call i32 @strlen(ptr %t1)
  %t10 = icmp eq i32 %t7, 0
  br i1 %t10, label %common.ret, label %whileCond144.preheader

whileCond144.preheader:                           ; preds = %entry
  %t18 = sub i32 %t4, %t7
  %t19.not21 = icmp slt i32 %t18, 0
  br i1 %t19.not21, label %common.ret, label %whileCond147.preheader.lr.ph

whileCond147.preheader.lr.ph:                     ; preds = %whileCond144.preheader
  %t2418 = icmp sgt i32 %t7, 0
  br label %whileCond147.preheader

common.ret:                                       ; preds = %end152, %whileCond144.preheader, %entry, %whileEnd159
  %t2.sink = phi ptr [ %t1, %whileEnd159 ], [ %t2, %entry ], [ %t2, %whileCond144.preheader ], [ %t2, %end152 ]
  %t1.sink = phi ptr [ %t0, %whileEnd159 ], [ %t1, %entry ], [ %t1, %whileCond144.preheader ], [ %t1, %end152 ]
  %common.ret.op = phi ptr [ %t46.1.lcssa, %whileEnd159 ], [ %t0, %entry ], [ %t0, %whileCond144.preheader ], [ %t0, %end152 ]
  tail call void @zen_release(ptr %t2.sink)
  tail call void @zen_release(ptr %t1.sink)
  ret ptr %common.ret.op

whileCond147.preheader:                           ; preds = %whileCond147.preheader.lr.ph, %end152
  %t14.022 = phi i32 [ 0, %whileCond147.preheader.lr.ph ], [ %t99, %end152 ]
  br i1 %t2418, label %whileBody148, label %if153.thread

if153.thread:                                     ; preds = %whileCond147.preheader
  %t4833 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %whileEnd156

whileBody148:                                     ; preds = %whileCond147.preheader, %whileBody148
  %t20.020 = phi i1 [ %spec.select, %whileBody148 ], [ true, %whileCond147.preheader ]
  %t21.019 = phi i32 [ %t43, %whileBody148 ], [ 0, %whileCond147.preheader ]
  %t28 = add i32 %t21.019, %t14.022
  tail call void @_zen_str_check(ptr %t0, i32 %t28)
  %0 = sext i32 %t28 to i64
  %t29 = getelementptr i8, ptr %t0, i64 %0
  %t30 = load i8, ptr %t29, align 1
  %t31 = tail call ptr @_zen_char_to_string(i8 %t30)
  tail call void @_zen_str_check(ptr %t1, i32 %t21.019)
  %1 = zext nneg i32 %t21.019 to i64
  %t35 = getelementptr i8, ptr %t1, i64 %1
  %t36 = load i8, ptr %t35, align 1
  %t37 = tail call ptr @_zen_char_to_string(i8 %t36)
  %t39 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t31, ptr noundef nonnull dereferenceable(1) %t37)
  tail call void @_zen_string_free(ptr nonnull %t31)
  tail call void @_zen_string_free(ptr nonnull %t37)
  %t40.not = icmp eq i32 %t39, 0
  %spec.select = select i1 %t40.not, i1 %t20.020, i1 false
  %t43 = add nuw nsw i32 %t21.019, 1
  %t24 = icmp slt i32 %t43, %t7
  br i1 %t24, label %whileBody148, label %whileEnd149

whileEnd149:                                      ; preds = %whileBody148
  br i1 %spec.select, label %if153, label %end152

if153:                                            ; preds = %whileEnd149
  %t48 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t5223 = icmp sgt i32 %t14.022, 0
  br i1 %t5223, label %whileBody155, label %whileEnd156

whileBody155:                                     ; preds = %if153, %whileBody155
  %t46.025 = phi ptr [ %t60, %whileBody155 ], [ %t48, %if153 ]
  %t49.024 = phi i32 [ %t64, %whileBody155 ], [ 0, %if153 ]
  tail call void @_zen_str_check(ptr nonnull %t0, i32 %t49.024)
  %2 = zext nneg i32 %t49.024 to i64
  %t56 = getelementptr i8, ptr %t0, i64 %2
  %t57 = load i8, ptr %t56, align 1
  %t58 = tail call ptr @_zen_char_to_string(i8 %t57)
  %t60 = tail call ptr @_str_concat(ptr %t46.025, ptr %t58)
  tail call void @_zen_string_free(ptr %t58)
  tail call void @zen_release(ptr %t46.025)
  %t64 = add nuw nsw i32 %t49.024, 1
  %t52 = icmp slt i32 %t64, %t14.022
  br i1 %t52, label %whileBody155, label %whileEnd156

whileEnd156:                                      ; preds = %whileBody155, %if153.thread, %if153
  %t14.022.lcssa35 = phi i32 [ %t14.022, %if153 ], [ 0, %if153.thread ], [ %t14.022, %whileBody155 ]
  %t46.0.lcssa = phi ptr [ %t48, %if153 ], [ %t4833, %if153.thread ], [ %t60, %whileBody155 ]
  %t68 = tail call ptr @_str_concat(ptr %t46.0.lcssa, ptr %t2)
  tail call void @zen_release(ptr %t46.0.lcssa)
  %t72 = tail call i32 @strlen(ptr %t2)
  %t76 = add i32 %t14.022.lcssa35, %t7
  %t8027 = icmp slt i32 %t76, %t4
  br i1 %t8027, label %whileBody158, label %whileEnd159

whileBody158:                                     ; preds = %whileEnd156, %whileBody158
  %t46.129 = phi ptr [ %t88, %whileBody158 ], [ %t68, %whileEnd156 ]
  %t49.128 = phi i32 [ %t92, %whileBody158 ], [ %t76, %whileEnd156 ]
  tail call void @_zen_str_check(ptr %t0, i32 %t49.128)
  %3 = sext i32 %t49.128 to i64
  %t84 = getelementptr i8, ptr %t0, i64 %3
  %t85 = load i8, ptr %t84, align 1
  %t86 = tail call ptr @_zen_char_to_string(i8 %t85)
  %t88 = tail call ptr @_str_concat(ptr %t46.129, ptr %t86)
  tail call void @_zen_string_free(ptr %t86)
  tail call void @zen_release(ptr %t46.129)
  %t92 = add nsw i32 %t49.128, 1
  %t80 = icmp slt i32 %t92, %t4
  br i1 %t80, label %whileBody158, label %whileEnd159

whileEnd159:                                      ; preds = %whileBody158, %whileEnd156
  %t46.1.lcssa = phi ptr [ %t68, %whileEnd156 ], [ %t88, %whileBody158 ]
  tail call void @zen_release(ptr %t2)
  br label %common.ret

end152:                                           ; preds = %whileEnd149
  %t99 = add i32 %t14.022, 1
  %t19.not = icmp sgt i32 %t99, %t18
  br i1 %t19.not, label %common.ret, label %whileCond147.preheader
}

define ptr @_zen_std_replaceAll(ptr %t0, ptr %t1, ptr %t2) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  tail call void @zen_retain(ptr %t1)
  tail call void @zen_retain(ptr %t2)
  %t4 = tail call i32 @strlen(ptr %t0)
  %t7 = tail call i32 @strlen(ptr %t1)
  %t10 = icmp eq i32 %t7, 0
  br i1 %t10, label %common.ret, label %end160

common.ret:                                       ; preds = %entry, %whileEnd164
  %t1.sink = phi ptr [ %t1, %whileEnd164 ], [ %t2, %entry ]
  %t0.sink = phi ptr [ %t0, %whileEnd164 ], [ %t1, %entry ]
  %common.ret.op = phi ptr [ %t14.0.lcssa, %whileEnd164 ], [ %t0, %entry ]
  tail call void @zen_release(ptr %t1.sink)
  tail call void @zen_release(ptr %t0.sink)
  ret ptr %common.ret.op

end160:                                           ; preds = %entry
  %t16 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t2016 = icmp sgt i32 %t4, 0
  br i1 %t2016, label %whileBody163.lr.ph, label %whileEnd164

whileBody163.lr.ph:                               ; preds = %end160
  %t26 = sub i32 %t4, %t7
  %t3013 = icmp sgt i32 %t7, 0
  br label %whileBody163

whileBody163:                                     ; preds = %whileBody163.lr.ph, %end173
  %t14.018 = phi ptr [ %t16, %whileBody163.lr.ph ], [ %t14.1, %end173 ]
  %t17.017 = phi i32 [ 0, %whileBody163.lr.ph ], [ %t17.1, %end173 ]
  %t27.not = icmp sgt i32 %t17.017, %t26
  br i1 %t27.not, label %else175, label %whileCond168.preheader

whileCond168.preheader:                           ; preds = %whileBody163
  br i1 %t3013, label %whileBody169, label %if174

whileBody169:                                     ; preds = %whileCond168.preheader, %whileBody169
  %t21.015 = phi i1 [ %spec.select, %whileBody169 ], [ true, %whileCond168.preheader ]
  %t22.014 = phi i32 [ %t49, %whileBody169 ], [ 0, %whileCond168.preheader ]
  %t34 = add i32 %t22.014, %t17.017
  tail call void @_zen_str_check(ptr %t0, i32 %t34)
  %0 = sext i32 %t34 to i64
  %t35 = getelementptr i8, ptr %t0, i64 %0
  %t36 = load i8, ptr %t35, align 1
  %t37 = tail call ptr @_zen_char_to_string(i8 %t36)
  tail call void @_zen_str_check(ptr %t1, i32 %t22.014)
  %1 = zext nneg i32 %t22.014 to i64
  %t41 = getelementptr i8, ptr %t1, i64 %1
  %t42 = load i8, ptr %t41, align 1
  %t43 = tail call ptr @_zen_char_to_string(i8 %t42)
  %t45 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t37, ptr noundef nonnull dereferenceable(1) %t43)
  tail call void @_zen_string_free(ptr nonnull %t37)
  tail call void @_zen_string_free(ptr nonnull %t43)
  %t46.not = icmp eq i32 %t45, 0
  %spec.select = select i1 %t46.not, i1 %t21.015, i1 false
  %t49 = add nuw nsw i32 %t22.014, 1
  %t30 = icmp slt i32 %t49, %t7
  br i1 %t30, label %whileBody169, label %end165

end165:                                           ; preds = %whileBody169
  br i1 %spec.select, label %if174, label %else175

if174:                                            ; preds = %whileCond168.preheader, %end165
  %t55 = tail call ptr @_str_concat(ptr %t14.018, ptr %t2)
  br label %end173

else175:                                          ; preds = %whileBody163, %end165
  tail call void @_zen_str_check(ptr %t0, i32 %t17.017)
  %2 = sext i32 %t17.017 to i64
  %t65 = getelementptr i8, ptr %t0, i64 %2
  %t66 = load i8, ptr %t65, align 1
  %t67 = tail call ptr @_zen_char_to_string(i8 %t66)
  %t69 = tail call ptr @_str_concat(ptr %t14.018, ptr %t67)
  tail call void @_zen_string_free(ptr %t67)
  br label %end173

end173:                                           ; preds = %else175, %if174
  %t7.pn = phi i32 [ %t7, %if174 ], [ 1, %else175 ]
  %t14.1 = phi ptr [ %t55, %if174 ], [ %t69, %else175 ]
  tail call void @zen_release(ptr %t14.018)
  %t17.1 = add i32 %t7.pn, %t17.017
  %t20 = icmp slt i32 %t17.1, %t4
  br i1 %t20, label %whileBody163, label %whileEnd164

whileEnd164:                                      ; preds = %end173, %end160
  %t14.0.lcssa = phi ptr [ %t16, %end160 ], [ %t14.1, %end173 ]
  tail call void @zen_release(ptr %t2)
  br label %common.ret
}

define noundef i1 @_zen_std_contains(ptr %t0, ptr %t1) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  tail call void @zen_retain(ptr %t1)
  %t3 = tail call i32 @strlen(ptr %t0)
  %t6 = tail call i32 @strlen(ptr %t1)
  %t9 = icmp eq i32 %t6, 0
  br i1 %t9, label %common.ret, label %whileCond178.preheader

whileCond178.preheader:                           ; preds = %entry
  %t16 = sub i32 %t3, %t6
  %t17.not11 = icmp slt i32 %t16, 0
  br i1 %t17.not11, label %common.ret, label %whileCond181.preheader.lr.ph

whileCond181.preheader.lr.ph:                     ; preds = %whileCond178.preheader
  %t228 = icmp sgt i32 %t6, 0
  br label %whileCond181.preheader

common.ret:                                       ; preds = %whileCond178, %whileEnd183, %whileCond181.preheader, %whileCond178.preheader, %entry
  %common.ret.op = phi i1 [ true, %entry ], [ false, %whileCond178.preheader ], [ true, %whileCond181.preheader ], [ true, %whileEnd183 ], [ false, %whileCond178 ]
  tail call void @zen_release(ptr %t1)
  tail call void @zen_release(ptr %t0)
  ret i1 %common.ret.op

whileCond178:                                     ; preds = %whileEnd183
  %t47 = add i32 %t12.012, 1
  %t17.not = icmp sgt i32 %t47, %t16
  br i1 %t17.not, label %common.ret, label %whileCond181.preheader

whileCond181.preheader:                           ; preds = %whileCond181.preheader.lr.ph, %whileCond178
  %t12.012 = phi i32 [ 0, %whileCond181.preheader.lr.ph ], [ %t47, %whileCond178 ]
  br i1 %t228, label %whileBody182, label %common.ret

whileBody182:                                     ; preds = %whileCond181.preheader, %whileBody182
  %t18.010 = phi i1 [ %spec.select, %whileBody182 ], [ true, %whileCond181.preheader ]
  %t19.09 = phi i32 [ %t41, %whileBody182 ], [ 0, %whileCond181.preheader ]
  %t26 = add i32 %t19.09, %t12.012
  tail call void @_zen_str_check(ptr %t0, i32 %t26)
  %0 = sext i32 %t26 to i64
  %t27 = getelementptr i8, ptr %t0, i64 %0
  %t28 = load i8, ptr %t27, align 1
  %t29 = tail call ptr @_zen_char_to_string(i8 %t28)
  tail call void @_zen_str_check(ptr %t1, i32 %t19.09)
  %1 = zext nneg i32 %t19.09 to i64
  %t33 = getelementptr i8, ptr %t1, i64 %1
  %t34 = load i8, ptr %t33, align 1
  %t35 = tail call ptr @_zen_char_to_string(i8 %t34)
  %t37 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t29, ptr noundef nonnull dereferenceable(1) %t35)
  tail call void @_zen_string_free(ptr nonnull %t29)
  tail call void @_zen_string_free(ptr nonnull %t35)
  %t38.not = icmp eq i32 %t37, 0
  %spec.select = select i1 %t38.not, i1 %t18.010, i1 false
  %t41 = add nuw nsw i32 %t19.09, 1
  %t22 = icmp slt i32 %t41, %t6
  br i1 %t22, label %whileBody182, label %whileEnd183

whileEnd183:                                      ; preds = %whileBody182
  br i1 %spec.select, label %common.ret, label %whileCond178
}

define ptr @_zen_std_upperCase(ptr %t0) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  %t2 = tail call i32 @strlen(ptr %t0)
  %t6 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t105 = icmp sgt i32 %t2, 0
  br i1 %t105, label %whileBody189, label %whileEnd190

whileBody189:                                     ; preds = %entry, %end191
  %t4.07 = phi ptr [ %t4.1, %end191 ], [ %t6, %entry ]
  %t7.06 = phi i32 [ %t48, %end191 ], [ 0, %entry ]
  tail call void @_zen_str_check(ptr %t0, i32 %t7.06)
  %0 = zext nneg i32 %t7.06 to i64
  %t14 = getelementptr i8, ptr %t0, i64 %0
  %t15 = load i8, ptr %t14, align 1
  %t16 = tail call ptr @_zen_char_to_string(i8 %t15)
  %t19 = tail call i32 @_string_to_int_ascii(ptr %t16)
  %t24 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_1)
  %t25 = tail call i32 @_string_to_int_ascii(ptr %t24)
  tail call void @_zen_string_free(ptr %t24)
  %t26.not = icmp slt i32 %t19, %t25
  br i1 %t26.not, label %else197, label %rhs192

rhs192:                                           ; preds = %whileBody189
  %t29 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_2)
  %t30 = tail call i32 @_string_to_int_ascii(ptr %t29)
  tail call void @_zen_string_free(ptr %t29)
  %t31.not = icmp sgt i32 %t19, %t30
  br i1 %t31.not, label %else197, label %if196

if196:                                            ; preds = %rhs192
  %t33 = add i32 %t19, -32
  %t34 = tail call ptr @_int_to_string_ascii(i32 %t33)
  %t38 = tail call ptr @_str_concat(ptr %t4.07, ptr %t34)
  tail call void @zen_release(ptr %t4.07)
  br label %end191

else197:                                          ; preds = %whileBody189, %rhs192
  %t44 = tail call ptr @_str_concat(ptr %t4.07, ptr %t16)
  br label %end191

end191:                                           ; preds = %else197, %if196
  %t4.07.sink = phi ptr [ %t4.07, %else197 ], [ %t34, %if196 ]
  %t4.1 = phi ptr [ %t44, %else197 ], [ %t38, %if196 ]
  tail call void @zen_release(ptr %t4.07.sink)
  %t48 = add nuw nsw i32 %t7.06, 1
  tail call void @zen_release(ptr %t16)
  %t10 = icmp slt i32 %t48, %t2
  br i1 %t10, label %whileBody189, label %whileEnd190

whileEnd190:                                      ; preds = %end191, %entry
  %t4.0.lcssa = phi ptr [ %t6, %entry ], [ %t4.1, %end191 ]
  tail call void @zen_release(ptr %t0)
  ret ptr %t4.0.lcssa
}

define ptr @_zen_std_lowerCase(ptr %t0) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  %t2 = tail call i32 @strlen(ptr %t0)
  %t6 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t105 = icmp sgt i32 %t2, 0
  br i1 %t105, label %whileBody199, label %whileEnd200

whileBody199:                                     ; preds = %entry, %end201
  %t4.07 = phi ptr [ %t4.1, %end201 ], [ %t6, %entry ]
  %t7.06 = phi i32 [ %t48, %end201 ], [ 0, %entry ]
  tail call void @_zen_str_check(ptr %t0, i32 %t7.06)
  %0 = zext nneg i32 %t7.06 to i64
  %t14 = getelementptr i8, ptr %t0, i64 %0
  %t15 = load i8, ptr %t14, align 1
  %t16 = tail call ptr @_zen_char_to_string(i8 %t15)
  %t19 = tail call i32 @_string_to_int_ascii(ptr %t16)
  %t24 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_3)
  %t25 = tail call i32 @_string_to_int_ascii(ptr %t24)
  tail call void @_zen_string_free(ptr %t24)
  %t26.not = icmp slt i32 %t19, %t25
  br i1 %t26.not, label %else207, label %rhs202

rhs202:                                           ; preds = %whileBody199
  %t29 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_4)
  %t30 = tail call i32 @_string_to_int_ascii(ptr %t29)
  tail call void @_zen_string_free(ptr %t29)
  %t31.not = icmp sgt i32 %t19, %t30
  br i1 %t31.not, label %else207, label %if206

if206:                                            ; preds = %rhs202
  %t33 = add i32 %t19, 32
  %t34 = tail call ptr @_int_to_string_ascii(i32 %t33)
  %t38 = tail call ptr @_str_concat(ptr %t4.07, ptr %t34)
  tail call void @zen_release(ptr %t4.07)
  br label %end201

else207:                                          ; preds = %whileBody199, %rhs202
  %t44 = tail call ptr @_str_concat(ptr %t4.07, ptr %t16)
  br label %end201

end201:                                           ; preds = %else207, %if206
  %t4.07.sink = phi ptr [ %t4.07, %else207 ], [ %t34, %if206 ]
  %t4.1 = phi ptr [ %t44, %else207 ], [ %t38, %if206 ]
  tail call void @zen_release(ptr %t4.07.sink)
  %t48 = add nuw nsw i32 %t7.06, 1
  tail call void @zen_release(ptr %t16)
  %t10 = icmp slt i32 %t48, %t2
  br i1 %t10, label %whileBody199, label %whileEnd200

whileEnd200:                                      ; preds = %end201, %entry
  %t4.0.lcssa = phi ptr [ %t6, %entry ], [ %t4.1, %end201 ]
  tail call void @zen_release(ptr %t0)
  ret ptr %t4.0.lcssa
}

define noundef i1 @_zen_std_startsWith(ptr %t0, ptr %t1) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  tail call void @zen_retain(ptr %t1)
  %t3 = tail call i32 @strlen(ptr %t0)
  %t6 = tail call i32 @strlen(ptr %t1)
  %t10 = icmp sgt i32 %t6, %t3
  br i1 %t10, label %common.ret, label %whileCond210.preheader

whileCond210.preheader:                           ; preds = %entry
  %t165 = icmp sgt i32 %t6, 0
  br i1 %t165, label %whileBody211, label %common.ret

common.ret:                                       ; preds = %whileBody211, %whileCond210.preheader, %entry
  %common.ret.op = phi i1 [ false, %entry ], [ true, %whileCond210.preheader ], [ %t30.not, %whileBody211 ]
  tail call void @zen_release(ptr %t1)
  tail call void @zen_release(ptr %t0)
  ret i1 %common.ret.op

whileBody211:                                     ; preds = %whileCond210.preheader, %whileBody211
  %t13.06 = phi i32 [ %t34, %whileBody211 ], [ 0, %whileCond210.preheader ]
  tail call void @_zen_str_check(ptr %t0, i32 %t13.06)
  %0 = zext nneg i32 %t13.06 to i64
  %t19 = getelementptr i8, ptr %t0, i64 %0
  %t20 = load i8, ptr %t19, align 1
  %t21 = tail call ptr @_zen_char_to_string(i8 %t20)
  tail call void @_zen_str_check(ptr %t1, i32 %t13.06)
  %t25 = getelementptr i8, ptr %t1, i64 %0
  %t26 = load i8, ptr %t25, align 1
  %t27 = tail call ptr @_zen_char_to_string(i8 %t26)
  %t29 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t21, ptr noundef nonnull dereferenceable(1) %t27)
  tail call void @_zen_string_free(ptr nonnull %t21)
  tail call void @_zen_string_free(ptr nonnull %t27)
  %t30.not = icmp eq i32 %t29, 0
  %t34 = add nuw nsw i32 %t13.06, 1
  %t16 = icmp slt i32 %t34, %t6
  %or.cond = select i1 %t30.not, i1 %t16, i1 false
  br i1 %or.cond, label %whileBody211, label %common.ret
}

define noundef i1 @_zen_std_endsWith(ptr %t0, ptr %t1) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  tail call void @zen_retain(ptr %t1)
  %t3 = tail call i32 @strlen(ptr %t0)
  %t6 = tail call i32 @strlen(ptr %t1)
  %t10 = icmp sgt i32 %t6, %t3
  br i1 %t10, label %common.ret, label %whileCond217.preheader

whileCond217.preheader:                           ; preds = %entry
  %t167 = icmp sgt i32 %t6, 0
  br i1 %t167, label %whileBody218.lr.ph, label %common.ret

whileBody218.lr.ph:                               ; preds = %whileCond217.preheader
  %t20 = sub i32 %t3, %t6
  br label %whileBody218

common.ret:                                       ; preds = %whileBody218, %whileCond217.preheader, %entry
  %common.ret.op = phi i1 [ false, %entry ], [ true, %whileCond217.preheader ], [ %t34.not, %whileBody218 ]
  tail call void @zen_release(ptr %t1)
  tail call void @zen_release(ptr %t0)
  ret i1 %common.ret.op

whileBody218:                                     ; preds = %whileBody218, %whileBody218.lr.ph
  %t13.08 = phi i32 [ 0, %whileBody218.lr.ph ], [ %t38, %whileBody218 ]
  %t22 = add i32 %t13.08, %t20
  tail call void @_zen_str_check(ptr %t0, i32 %t22)
  %0 = sext i32 %t22 to i64
  %t23 = getelementptr i8, ptr %t0, i64 %0
  %t24 = load i8, ptr %t23, align 1
  %t25 = tail call ptr @_zen_char_to_string(i8 %t24)
  tail call void @_zen_str_check(ptr %t1, i32 %t13.08)
  %1 = zext nneg i32 %t13.08 to i64
  %t29 = getelementptr i8, ptr %t1, i64 %1
  %t30 = load i8, ptr %t29, align 1
  %t31 = tail call ptr @_zen_char_to_string(i8 %t30)
  %t33 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t25, ptr noundef nonnull dereferenceable(1) %t31)
  tail call void @_zen_string_free(ptr nonnull %t25)
  tail call void @_zen_string_free(ptr nonnull %t31)
  %t34.not = icmp eq i32 %t33, 0
  %t38 = add nuw nsw i32 %t13.08, 1
  %t16 = icmp slt i32 %t38, %t6
  %or.cond = select i1 %t34.not, i1 %t16, i1 false
  br i1 %or.cond, label %whileBody218, label %common.ret
}

define ptr @_zen_std_trim(ptr %t0) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  %t2 = tail call i32 @strlen(ptr %t0)
  %t1015 = icmp sgt i32 %t2, 0
  br i1 %t1015, label %whileBody223, label %whileEnd224

whileBody223:                                     ; preds = %entry, %if234
  %t4.016 = phi i32 [ %t36, %if234 ], [ 0, %entry ]
  tail call void @_zen_str_check(ptr %t0, i32 %t4.016)
  %0 = zext nneg i32 %t4.016 to i64
  %t14 = getelementptr i8, ptr %t0, i64 %0
  %t15 = load i8, ptr %t14, align 1
  %t16 = tail call ptr @_zen_char_to_string(i8 %t15)
  %t22 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_5)
  %t23 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t16, ptr noundef nonnull dereferenceable(1) %t22)
  tail call void @_zen_string_free(ptr nonnull %t22)
  %t24 = icmp eq i32 %t23, 0
  br i1 %t24, label %if234, label %rhs229

rhs229:                                           ; preds = %whileBody223
  %t27 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_6)
  %t28 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t16, ptr noundef nonnull dereferenceable(1) %t27)
  tail call void @_zen_string_free(ptr nonnull %t27)
  %t29 = icmp eq i32 %t28, 0
  br i1 %t29, label %if234, label %rhs226

rhs226:                                           ; preds = %rhs229
  %t32 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_7)
  %t33 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t16, ptr noundef nonnull dereferenceable(1) %t32)
  tail call void @_zen_string_free(ptr nonnull %t32)
  %t34 = icmp eq i32 %t33, 0
  br i1 %t34, label %if234, label %else235

if234:                                            ; preds = %whileBody223, %rhs229, %rhs226
  %t36 = add nuw nsw i32 %t4.016, 1
  tail call void @zen_release(ptr nonnull %t16)
  %t10 = icmp slt i32 %t36, %t2
  br i1 %t10, label %whileBody223, label %whileEnd224

else235:                                          ; preds = %rhs226
  tail call void @zen_release(ptr nonnull %t16)
  br label %whileEnd224

whileEnd224:                                      ; preds = %if234, %entry, %else235
  %t4.014 = phi i32 [ %t4.016, %else235 ], [ 0, %entry ], [ %t2, %if234 ]
  %t5.017 = add i32 %t2, -1
  %t42.not18 = icmp slt i32 %t5.017, %t4.014
  br i1 %t42.not18, label %whileEnd238, label %whileBody237

whileBody237:                                     ; preds = %whileEnd224, %if248
  %t5.019 = phi i32 [ %t5.0, %if248 ], [ %t5.017, %whileEnd224 ]
  tail call void @_zen_str_check(ptr %t0, i32 %t5.019)
  %1 = sext i32 %t5.019 to i64
  %t46 = getelementptr i8, ptr %t0, i64 %1
  %t47 = load i8, ptr %t46, align 1
  %t48 = tail call ptr @_zen_char_to_string(i8 %t47)
  %t54 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_5)
  %t55 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t48, ptr noundef nonnull dereferenceable(1) %t54)
  tail call void @_zen_string_free(ptr nonnull %t54)
  %t56 = icmp eq i32 %t55, 0
  br i1 %t56, label %if248, label %rhs243

rhs243:                                           ; preds = %whileBody237
  %t59 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_6)
  %t60 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t48, ptr noundef nonnull dereferenceable(1) %t59)
  tail call void @_zen_string_free(ptr nonnull %t59)
  %t61 = icmp eq i32 %t60, 0
  br i1 %t61, label %if248, label %rhs240

rhs240:                                           ; preds = %rhs243
  %t64 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_7)
  %t65 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t48, ptr noundef nonnull dereferenceable(1) %t64)
  tail call void @_zen_string_free(ptr nonnull %t64)
  %t66 = icmp eq i32 %t65, 0
  br i1 %t66, label %if248, label %else249

if248:                                            ; preds = %whileBody237, %rhs243, %rhs240
  tail call void @zen_release(ptr nonnull %t48)
  %t5.0 = add i32 %t5.019, -1
  %t42.not = icmp slt i32 %t5.0, %t4.014
  br i1 %t42.not, label %whileEnd238, label %whileBody237

else249:                                          ; preds = %rhs240
  tail call void @zen_release(ptr nonnull %t48)
  br label %whileEnd238

whileEnd238:                                      ; preds = %if248, %whileEnd224, %else249
  %t5.012 = phi i32 [ %t5.019, %else249 ], [ %t5.017, %whileEnd224 ], [ %t5.0, %if248 ]
  %t74 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t79.not21 = icmp sgt i32 %t4.014, %t5.012
  br i1 %t79.not21, label %whileEnd252, label %whileBody251

whileBody251:                                     ; preds = %whileEnd238, %whileBody251
  %t75.023 = phi i32 [ %t91, %whileBody251 ], [ %t4.014, %whileEnd238 ]
  %t72.022 = phi ptr [ %t87, %whileBody251 ], [ %t74, %whileEnd238 ]
  tail call void @_zen_str_check(ptr %t0, i32 %t75.023)
  %2 = sext i32 %t75.023 to i64
  %t83 = getelementptr i8, ptr %t0, i64 %2
  %t84 = load i8, ptr %t83, align 1
  %t85 = tail call ptr @_zen_char_to_string(i8 %t84)
  %t87 = tail call ptr @_str_concat(ptr %t72.022, ptr %t85)
  tail call void @_zen_string_free(ptr %t85)
  tail call void @zen_release(ptr %t72.022)
  %t91 = add i32 %t75.023, 1
  %t79.not = icmp sgt i32 %t91, %t5.012
  br i1 %t79.not, label %whileEnd252, label %whileBody251

whileEnd252:                                      ; preds = %whileBody251, %whileEnd238
  %t72.0.lcssa = phi ptr [ %t74, %whileEnd238 ], [ %t87, %whileBody251 ]
  tail call void @zen_release(ptr %t0)
  ret ptr %t72.0.lcssa
}

define ptr @_zen_std_splitAt(ptr %t0, ptr %t1, i32 %t2) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  tail call void @zen_retain(ptr %t1)
  %t4 = tail call i32 @strlen(ptr %t0)
  %t7 = tail call i32 @strlen(ptr %t1)
  %t10 = icmp eq i32 %t7, 0
  %t12 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br i1 %t10, label %common.ret, label %end253

common.ret:                                       ; preds = %if267, %whileEnd257, %entry, %end271
  %common.ret.op = phi ptr [ %t92, %end271 ], [ %t12, %entry ], [ %t17.0.lcssa, %whileEnd257 ], [ %t17.022, %if267 ]
  tail call void @zen_release(ptr %t1)
  tail call void @zen_release(ptr %t0)
  ret ptr %common.ret.op

end253:                                           ; preds = %entry
  %t2221 = icmp sgt i32 %t4, 0
  br i1 %t2221, label %whileBody256.lr.ph, label %whileEnd257

whileBody256.lr.ph:                               ; preds = %end253
  %t28 = sub i32 %t4, %t7
  %t3218 = icmp sgt i32 %t7, 0
  br label %whileBody256

whileBody256:                                     ; preds = %whileBody256.lr.ph, %end266
  %t15.024 = phi i32 [ 0, %whileBody256.lr.ph ], [ %t15.1, %end266 ]
  %t16.023 = phi i32 [ 0, %whileBody256.lr.ph ], [ %t16.1, %end266 ]
  %t17.022 = phi ptr [ %t12, %whileBody256.lr.ph ], [ %t17.1, %end266 ]
  %t29.not = icmp sgt i32 %t15.024, %t28
  br i1 %t29.not, label %else268, label %whileCond261.preheader

whileCond261.preheader:                           ; preds = %whileBody256
  br i1 %t3218, label %whileBody262, label %if267

whileBody262:                                     ; preds = %whileCond261.preheader, %whileBody262
  %t24.020 = phi i32 [ %t51, %whileBody262 ], [ 0, %whileCond261.preheader ]
  %t23.019 = phi i1 [ %spec.select, %whileBody262 ], [ true, %whileCond261.preheader ]
  %t36 = add i32 %t24.020, %t15.024
  tail call void @_zen_str_check(ptr %t0, i32 %t36)
  %0 = sext i32 %t36 to i64
  %t37 = getelementptr i8, ptr %t0, i64 %0
  %t38 = load i8, ptr %t37, align 1
  %t39 = tail call ptr @_zen_char_to_string(i8 %t38)
  tail call void @_zen_str_check(ptr %t1, i32 %t24.020)
  %1 = zext nneg i32 %t24.020 to i64
  %t43 = getelementptr i8, ptr %t1, i64 %1
  %t44 = load i8, ptr %t43, align 1
  %t45 = tail call ptr @_zen_char_to_string(i8 %t44)
  %t47 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t39, ptr noundef nonnull dereferenceable(1) %t45)
  tail call void @_zen_string_free(ptr nonnull %t39)
  tail call void @_zen_string_free(ptr nonnull %t45)
  %t48.not = icmp eq i32 %t47, 0
  %spec.select = select i1 %t48.not, i1 %t23.019, i1 false
  %t51 = add nuw nsw i32 %t24.020, 1
  %t32 = icmp slt i32 %t51, %t7
  br i1 %t32, label %whileBody262, label %end258

end258:                                           ; preds = %whileBody262
  br i1 %spec.select, label %if267, label %else268

if267:                                            ; preds = %whileCond261.preheader, %end258
  %t57 = icmp eq i32 %t16.023, %t2
  br i1 %t57, label %common.ret, label %end269

end269:                                           ; preds = %if267
  %t62 = add i32 %t16.023, 1
  %t65 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %end266

else268:                                          ; preds = %whileBody256, %end258
  tail call void @_zen_str_check(ptr %t0, i32 %t15.024)
  %2 = sext i32 %t15.024 to i64
  %t75 = getelementptr i8, ptr %t0, i64 %2
  %t76 = load i8, ptr %t75, align 1
  %t77 = tail call ptr @_zen_char_to_string(i8 %t76)
  %t79 = tail call ptr @_str_concat(ptr %t17.022, ptr %t77)
  tail call void @_zen_string_free(ptr %t77)
  br label %end266

end266:                                           ; preds = %else268, %end269
  %t17.1 = phi ptr [ %t65, %end269 ], [ %t79, %else268 ]
  %t16.1 = phi i32 [ %t62, %end269 ], [ %t16.023, %else268 ]
  %t7.pn = phi i32 [ %t7, %end269 ], [ 1, %else268 ]
  tail call void @zen_release(ptr %t17.022)
  %t15.1 = add i32 %t7.pn, %t15.024
  %t22 = icmp slt i32 %t15.1, %t4
  br i1 %t22, label %whileBody256, label %whileEnd257

whileEnd257:                                      ; preds = %end266, %end253
  %t17.0.lcssa = phi ptr [ %t12, %end253 ], [ %t17.1, %end266 ]
  %t16.0.lcssa = phi i32 [ 0, %end253 ], [ %t16.1, %end266 ]
  %t87 = icmp eq i32 %t16.0.lcssa, %t2
  br i1 %t87, label %common.ret, label %end271

end271:                                           ; preds = %whileEnd257
  %t92 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  tail call void @zen_release(ptr %t17.0.lcssa)
  br label %common.ret
}

define ptr @_zen_std_repeat(ptr %t0, i32 %t1) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  %t3 = icmp slt i32 %t1, 1
  br i1 %t3, label %if274, label %end273

common.ret:                                       ; preds = %whileBody278, %end273, %if274
  %common.ret.op = phi ptr [ %t5, %if274 ], [ %t11, %end273 ], [ %t20, %whileBody278 ]
  tail call void @zen_release(ptr %t0)
  ret ptr %common.ret.op

if274:                                            ; preds = %entry
  %t5 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %common.ret

end273:                                           ; preds = %entry
  %t8 = tail call i32 @strlen(ptr %t0)
  %t9 = icmp eq i32 %t8, 0
  %t11 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br i1 %t9, label %common.ret, label %whileBody278

whileBody278:                                     ; preds = %end273, %whileBody278
  %count.addr.05 = phi i32 [ %t24, %whileBody278 ], [ %t1, %end273 ]
  %t13.04 = phi ptr [ %t20, %whileBody278 ], [ %t11, %end273 ]
  %t20 = tail call ptr @_str_concat(ptr %t13.04, ptr %t0)
  tail call void @zen_release(ptr %t13.04)
  %t24 = add nsw i32 %count.addr.05, -1
  %t17 = icmp samesign ugt i32 %count.addr.05, 1
  br i1 %t17, label %whileBody278, label %common.ret
}

define i32 @_zen_std_count(ptr %t0, ptr %t1) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  tail call void @zen_retain(ptr %t1)
  %t3 = tail call i32 @strlen(ptr %t0)
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %common.ret, label %end280

common.ret:                                       ; preds = %_zen_std_charAt.exit, %whileCond284.preheader, %end280, %entry
  %common.ret.op = phi i32 [ 0, %entry ], [ 0, %end280 ], [ 0, %whileCond284.preheader ], [ %spec.select, %_zen_std_charAt.exit ]
  tail call void @zen_release(ptr %t1)
  tail call void @zen_release(ptr %t0)
  ret i32 %common.ret.op

end280:                                           ; preds = %entry
  %t8 = tail call i32 @strlen(ptr %t1)
  %t9 = icmp eq i32 %t8, 0
  br i1 %t9, label %common.ret, label %whileCond284.preheader

whileCond284.preheader:                           ; preds = %end280
  %t164 = tail call i32 @strlen(ptr %t0)
  %t175 = icmp sgt i32 %t164, 0
  br i1 %t175, label %whileBody285, label %common.ret

whileBody285:                                     ; preds = %whileCond284.preheader, %_zen_std_charAt.exit
  %t12.07 = phi i32 [ %spec.select, %_zen_std_charAt.exit ], [ 0, %whileCond284.preheader ]
  %t13.06 = phi i32 [ %t27, %_zen_std_charAt.exit ], [ 0, %whileCond284.preheader ]
  tail call void @zen_retain(ptr %t0)
  %t3.i = tail call i32 @strlen(ptr %t0)
  %t10.i.not = icmp slt i32 %t13.06, %t3.i
  br i1 %t10.i.not, label %end136.i, label %if141.i

if141.i:                                          ; preds = %whileBody285
  %t12.i = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit

end136.i:                                         ; preds = %whileBody285
  tail call void @_zen_str_check(ptr %t0, i32 %t13.06)
  %0 = zext nneg i32 %t13.06 to i64
  %t16.i = getelementptr i8, ptr %t0, i64 %0
  %t17.i = load i8, ptr %t16.i, align 1
  %t18.i = tail call ptr @_zen_char_to_string(i8 %t17.i)
  br label %_zen_std_charAt.exit

_zen_std_charAt.exit:                             ; preds = %if141.i, %end136.i
  %common.ret.op.i = phi ptr [ %t12.i, %if141.i ], [ %t18.i, %end136.i ]
  tail call void @zen_release(ptr %t0)
  %t22 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i, ptr noundef nonnull dereferenceable(1) %t1)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i)
  %t23 = icmp eq i32 %t22, 0
  %t25 = zext i1 %t23 to i32
  %spec.select = add i32 %t12.07, %t25
  %t27 = add nuw nsw i32 %t13.06, 1
  %t16 = tail call i32 @strlen(ptr %t0)
  %t17 = icmp slt i32 %t27, %t16
  br i1 %t17, label %whileBody285, label %common.ret
}

define ptr @_zen_std_padStart(ptr %t0, i32 %t1, ptr %t2) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  tail call void @zen_retain(ptr %t2)
  %t5 = tail call i32 @strlen(ptr %t0)
  %t6.not = icmp sgt i32 %t1, %t5
  br i1 %t6.not, label %end289, label %common.ret

common.ret:                                       ; preds = %end289, %entry, %whileEnd295
  %t0.sink = phi ptr [ %t0, %whileEnd295 ], [ %t2, %entry ], [ %t2, %end289 ]
  %common.ret.op = phi ptr [ %t33, %whileEnd295 ], [ %t0, %entry ], [ %t0, %end289 ]
  tail call void @zen_release(ptr %t0.sink)
  ret ptr %common.ret.op

end289:                                           ; preds = %entry
  %t10 = tail call i32 @strlen(ptr %t2)
  %t11 = icmp eq i32 %t10, 0
  br i1 %t11, label %common.ret, label %end291

end291:                                           ; preds = %end289
  %t17 = tail call i32 @strlen(ptr %t0)
  %t18 = sub i32 %t1, %t17
  %t21 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t233 = icmp sgt i32 %t18, 0
  br i1 %t233, label %whileBody294, label %whileEnd295

whileBody294:                                     ; preds = %end291, %whileBody294
  %t14.05 = phi i32 [ %t30, %whileBody294 ], [ %t18, %end291 ]
  %t19.04 = phi ptr [ %t26, %whileBody294 ], [ %t21, %end291 ]
  %t26 = tail call ptr @_str_concat(ptr %t19.04, ptr %t2)
  tail call void @zen_release(ptr %t19.04)
  %t30 = add nsw i32 %t14.05, -1
  %t23 = icmp samesign ugt i32 %t14.05, 1
  br i1 %t23, label %whileBody294, label %whileEnd295

whileEnd295:                                      ; preds = %whileBody294, %end291
  %t19.0.lcssa = phi ptr [ %t21, %end291 ], [ %t26, %whileBody294 ]
  %t33 = tail call ptr @_str_concat(ptr %t19.0.lcssa, ptr %t0)
  tail call void @zen_release(ptr %t19.0.lcssa)
  tail call void @zen_release(ptr %t2)
  br label %common.ret
}

define ptr @_zen_std_padEnd(ptr %t0, i32 %t1, ptr %t2) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  tail call void @zen_retain(ptr %t2)
  %t5 = tail call i32 @strlen(ptr %t0)
  %t6.not = icmp sgt i32 %t1, %t5
  br i1 %t6.not, label %end296, label %common.ret

common.ret:                                       ; preds = %end296, %entry, %whileEnd302
  %t0.sink = phi ptr [ %t0, %whileEnd302 ], [ %t2, %entry ], [ %t2, %end296 ]
  %common.ret.op = phi ptr [ %t19.0.lcssa, %whileEnd302 ], [ %t0, %entry ], [ %t0, %end296 ]
  tail call void @zen_release(ptr %t0.sink)
  ret ptr %common.ret.op

end296:                                           ; preds = %entry
  %t10 = tail call i32 @strlen(ptr %t2)
  %t11 = icmp eq i32 %t10, 0
  br i1 %t11, label %common.ret, label %end298

end298:                                           ; preds = %end296
  %t17 = tail call i32 @strlen(ptr %t0)
  %t18 = sub i32 %t1, %t17
  tail call void @zen_retain(ptr %t0)
  %t223 = icmp sgt i32 %t18, 0
  br i1 %t223, label %whileBody301, label %whileEnd302

whileBody301:                                     ; preds = %end298, %whileBody301
  %t14.05 = phi i32 [ %t29, %whileBody301 ], [ %t18, %end298 ]
  %t19.04 = phi ptr [ %t25, %whileBody301 ], [ %t0, %end298 ]
  %t25 = tail call ptr @_str_concat(ptr %t19.04, ptr %t2)
  tail call void @zen_release(ptr %t19.04)
  %t29 = add nsw i32 %t14.05, -1
  %t22 = icmp samesign ugt i32 %t14.05, 1
  br i1 %t22, label %whileBody301, label %whileEnd302

whileEnd302:                                      ; preds = %whileBody301, %end298
  %t19.0.lcssa = phi ptr [ %t0, %end298 ], [ %t25, %whileBody301 ]
  tail call void @zen_release(ptr %t2)
  br label %common.ret
}

define ptr @_zen_std_padCenter(ptr %t0, i32 %t1, ptr %t2) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  tail call void @zen_retain(ptr %t2)
  %t5 = tail call i32 @strlen(ptr %t0)
  %t6.not = icmp sgt i32 %t1, %t5
  br i1 %t6.not, label %end303, label %common.ret

common.ret:                                       ; preds = %end303, %entry, %whileEnd312
  %t0.sink = phi ptr [ %t0, %whileEnd312 ], [ %t2, %entry ], [ %t2, %end303 ]
  %common.ret.op = phi ptr [ %t54, %whileEnd312 ], [ %t0, %entry ], [ %t0, %end303 ]
  tail call void @zen_release(ptr %t0.sink)
  ret ptr %common.ret.op

end303:                                           ; preds = %entry
  %t10 = tail call i32 @strlen(ptr %t2)
  %t11 = icmp eq i32 %t10, 0
  br i1 %t11, label %common.ret, label %end305

end305:                                           ; preds = %end303
  %t17 = tail call i32 @strlen(ptr %t0)
  %t18 = sub i32 %t1, %t17
  %t21 = sdiv i32 %t18, 2
  %t25 = sub i32 %t18, %t21
  %t28 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t31 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t336 = icmp sgt i32 %t18, 1
  br i1 %t336, label %whileBody308, label %whileCond310.preheader

whileCond310.preheader:                           ; preds = %whileBody308, %end305
  %t26.0.lcssa = phi ptr [ %t28, %end305 ], [ %t36, %whileBody308 ]
  %t429 = icmp sgt i32 %t25, 0
  br i1 %t429, label %whileBody311, label %whileEnd312

whileBody308:                                     ; preds = %end305, %whileBody308
  %t19.08 = phi i32 [ %t40, %whileBody308 ], [ %t21, %end305 ]
  %t26.07 = phi ptr [ %t36, %whileBody308 ], [ %t28, %end305 ]
  %t36 = tail call ptr @_str_concat(ptr %t26.07, ptr %t2)
  tail call void @zen_release(ptr %t26.07)
  %t40 = add nsw i32 %t19.08, -1
  %t33 = icmp sgt i32 %t19.08, 1
  br i1 %t33, label %whileBody308, label %whileCond310.preheader

whileBody311:                                     ; preds = %whileCond310.preheader, %whileBody311
  %t22.011 = phi i32 [ %t49, %whileBody311 ], [ %t25, %whileCond310.preheader ]
  %t29.010 = phi ptr [ %t45, %whileBody311 ], [ %t31, %whileCond310.preheader ]
  %t45 = tail call ptr @_str_concat(ptr %t29.010, ptr %t2)
  tail call void @zen_release(ptr %t29.010)
  %t49 = add nsw i32 %t22.011, -1
  %t42 = icmp samesign ugt i32 %t22.011, 1
  br i1 %t42, label %whileBody311, label %whileEnd312

whileEnd312:                                      ; preds = %whileBody311, %whileCond310.preheader
  %t29.0.lcssa = phi ptr [ %t31, %whileCond310.preheader ], [ %t45, %whileBody311 ]
  %t52 = tail call ptr @_str_concat(ptr %t26.0.lcssa, ptr %t0)
  %t54 = tail call ptr @_str_concat(ptr %t52, ptr %t29.0.lcssa)
  tail call void @_zen_string_free(ptr %t52)
  tail call void @zen_release(ptr %t29.0.lcssa)
  tail call void @zen_release(ptr %t26.0.lcssa)
  tail call void @zen_release(ptr %t2)
  br label %common.ret
}

define ptr @_zen_std_capitalize(ptr %t0) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  %t2 = tail call i32 @strlen(ptr %t0)
  %t3 = icmp eq i32 %t2, 0
  br i1 %t3, label %if314, label %end313

common.ret:                                       ; preds = %whileEnd324, %if314
  %common.ret.op = phi ptr [ %t5, %if314 ], [ %t16.1.lcssa, %whileEnd324 ]
  tail call void @zen_release(ptr %t0)
  ret ptr %common.ret.op

if314:                                            ; preds = %entry
  %t5 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %common.ret

end313:                                           ; preds = %entry
  tail call void @_zen_str_check(ptr %t0, i32 0)
  %t10 = load i8, ptr %t0, align 1
  %t11 = tail call ptr @_zen_char_to_string(i8 %t10)
  %t14 = tail call i32 @_string_to_int_ascii(ptr %t11)
  %t18 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t22 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_1)
  %t23 = tail call i32 @_string_to_int_ascii(ptr %t22)
  tail call void @_zen_string_free(ptr %t22)
  %t24.not = icmp slt i32 %t14, %t23
  br i1 %t24.not, label %else321, label %rhs316

rhs316:                                           ; preds = %end313
  %t27 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_2)
  %t28 = tail call i32 @_string_to_int_ascii(ptr %t27)
  tail call void @_zen_string_free(ptr %t27)
  %t29.not = icmp sgt i32 %t14, %t28
  br i1 %t29.not, label %else321, label %if320

if320:                                            ; preds = %rhs316
  %t32 = add i32 %t14, -32
  %t33 = tail call ptr @_int_to_string_ascii(i32 %t32)
  %t34 = tail call ptr @_str_concat(ptr %t18, ptr %t33)
  tail call void @_zen_string_free(ptr %t33)
  br label %end315

else321:                                          ; preds = %end313, %rhs316
  %t39 = tail call ptr @_str_concat(ptr %t18, ptr %t11)
  br label %end315

end315:                                           ; preds = %else321, %if320
  %t16.0 = phi ptr [ %t34, %if320 ], [ %t39, %else321 ]
  tail call void @zen_release(ptr %t18)
  %t44 = tail call i32 @strlen(ptr nonnull %t0)
  %t485 = icmp sgt i32 %t44, 1
  br i1 %t485, label %whileBody323, label %whileEnd324

whileBody323:                                     ; preds = %end315, %whileBody323
  %t16.17 = phi ptr [ %t56, %whileBody323 ], [ %t16.0, %end315 ]
  %t42.06 = phi i32 [ %t60, %whileBody323 ], [ 1, %end315 ]
  tail call void @_zen_str_check(ptr nonnull %t0, i32 %t42.06)
  %0 = zext nneg i32 %t42.06 to i64
  %t52 = getelementptr i8, ptr %t0, i64 %0
  %t53 = load i8, ptr %t52, align 1
  %t54 = tail call ptr @_zen_char_to_string(i8 %t53)
  %t56 = tail call ptr @_str_concat(ptr %t16.17, ptr %t54)
  tail call void @_zen_string_free(ptr %t54)
  tail call void @zen_release(ptr %t16.17)
  %t60 = add nuw nsw i32 %t42.06, 1
  %t48 = icmp slt i32 %t60, %t44
  br i1 %t48, label %whileBody323, label %whileEnd324

whileEnd324:                                      ; preds = %whileBody323, %end315
  %t16.1.lcssa = phi ptr [ %t16.0, %end315 ], [ %t56, %whileBody323 ]
  tail call void @zen_release(ptr %t11)
  br label %common.ret
}

define ptr @_zen_std_extName(ptr %t0) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  %t2 = tail call i32 @strlen(ptr %t0)
  br label %whileCond325

whileCond325:                                     ; preds = %whileBody326, %entry
  %t4.0.in = phi i32 [ %t2, %entry ], [ %t4.0, %whileBody326 ]
  %t4.0 = add i32 %t4.0.in, -1
  %t8 = icmp sgt i32 %t4.0, -1
  br i1 %t8, label %whileBody326, label %whileEnd327

whileBody326:                                     ; preds = %whileCond325
  tail call void @_zen_str_check(ptr %t0, i32 %t4.0)
  %0 = zext nneg i32 %t4.0 to i64
  %t11 = getelementptr i8, ptr %t0, i64 %0
  %t12 = load i8, ptr %t11, align 1
  %t13 = tail call ptr @_zen_char_to_string(i8 %t12)
  %t16 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_8)
  %t17 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t13, ptr noundef nonnull dereferenceable(1) %t16)
  tail call void @_zen_string_free(ptr nonnull %t13)
  tail call void @_zen_string_free(ptr nonnull %t16)
  %t18 = icmp eq i32 %t17, 0
  br i1 %t18, label %if329, label %whileCond325

if329:                                            ; preds = %whileBody326
  %t24 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t278 = icmp slt i32 %t4.0.in, %t2
  br i1 %t278, label %whileBody331, label %common.ret

whileBody331:                                     ; preds = %if329, %whileBody331
  %t22.010 = phi ptr [ %t35, %whileBody331 ], [ %t24, %if329 ]
  %t19.09 = phi i32 [ %t39, %whileBody331 ], [ %t4.0.in, %if329 ]
  tail call void @_zen_str_check(ptr nonnull %t0, i32 %t19.09)
  %1 = sext i32 %t19.09 to i64
  %t31 = getelementptr i8, ptr %t0, i64 %1
  %t32 = load i8, ptr %t31, align 1
  %t33 = tail call ptr @_zen_char_to_string(i8 %t32)
  %t35 = tail call ptr @_str_concat(ptr %t22.010, ptr %t33)
  tail call void @_zen_string_free(ptr %t33)
  tail call void @zen_release(ptr %t22.010)
  %t39 = add nsw i32 %t19.09, 1
  %t27 = icmp slt i32 %t39, %t2
  br i1 %t27, label %whileBody331, label %common.ret

common.ret:                                       ; preds = %whileBody331, %if329, %whileEnd327
  %common.ret.op = phi ptr [ %t47, %whileEnd327 ], [ %t24, %if329 ], [ %t35, %whileBody331 ]
  tail call void @zen_release(ptr %t0)
  ret ptr %common.ret.op

whileEnd327:                                      ; preds = %whileCond325
  %t47 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %common.ret
}

; Function Attrs: nofree norecurse nosync nounwind memory(none)
define double @_zen_std_sin(double %t0) local_unnamed_addr #2 {
entry:
  %t2 = load double, ptr @PI, align 8
  %t31 = fcmp ogt double %t0, %t2
  br i1 %t31, label %whileBody334.lr.ph, label %whileCond336.preheader

whileBody334.lr.ph:                               ; preds = %entry
  %t5 = load double, ptr @TAU, align 8
  br label %whileBody334

whileCond336.preheader:                           ; preds = %whileBody334, %entry
  %x.addr.0.lcssa = phi double [ %t0, %entry ], [ %t6, %whileBody334 ]
  %t10 = fsub double 0.000000e+00, %t2
  %t114 = fcmp olt double %x.addr.0.lcssa, %t10
  br i1 %t114, label %whileBody337.lr.ph, label %whileEnd338

whileBody337.lr.ph:                               ; preds = %whileCond336.preheader
  %t13 = load double, ptr @TAU, align 8
  br label %whileBody337

whileBody334:                                     ; preds = %whileBody334.lr.ph, %whileBody334
  %x.addr.02 = phi double [ %t0, %whileBody334.lr.ph ], [ %t6, %whileBody334 ]
  %t6 = fsub double %x.addr.02, %t5
  %t3 = fcmp ogt double %t6, %t2
  br i1 %t3, label %whileBody334, label %whileCond336.preheader

whileBody337:                                     ; preds = %whileBody337.lr.ph, %whileBody337
  %x.addr.15 = phi double [ %x.addr.0.lcssa, %whileBody337.lr.ph ], [ %t14, %whileBody337 ]
  %t14 = fadd double %x.addr.15, %t13
  %t11 = fcmp olt double %t14, %t10
  br i1 %t11, label %whileBody337, label %whileEnd338

whileEnd338:                                      ; preds = %whileBody337, %whileCond336.preheader
  %x.addr.1.lcssa = phi double [ %x.addr.0.lcssa, %whileCond336.preheader ], [ %t14, %whileBody337 ]
  %t19 = fmul double %x.addr.1.lcssa, %x.addr.1.lcssa
  %t21 = fmul double %x.addr.1.lcssa, %t19
  %t22 = fdiv double %t21, 6.000000e+00
  %t23 = fsub double %x.addr.1.lcssa, %t22
  ret double %t23
}

; Function Attrs: nofree norecurse nosync nounwind memory(none)
define double @_zen_std_cos(double %t0) local_unnamed_addr #2 {
entry:
  %t2 = load double, ptr @PI, align 8
  %t31 = fcmp ogt double %t0, %t2
  br i1 %t31, label %whileBody340.lr.ph, label %whileCond342.preheader

whileBody340.lr.ph:                               ; preds = %entry
  %t5 = load double, ptr @TAU, align 8
  br label %whileBody340

whileCond342.preheader:                           ; preds = %whileBody340, %entry
  %x.addr.0.lcssa = phi double [ %t0, %entry ], [ %t6, %whileBody340 ]
  %t10 = fsub double 0.000000e+00, %t2
  %t114 = fcmp olt double %x.addr.0.lcssa, %t10
  br i1 %t114, label %whileBody343.lr.ph, label %whileEnd344

whileBody343.lr.ph:                               ; preds = %whileCond342.preheader
  %t13 = load double, ptr @TAU, align 8
  br label %whileBody343

whileBody340:                                     ; preds = %whileBody340.lr.ph, %whileBody340
  %x.addr.02 = phi double [ %t0, %whileBody340.lr.ph ], [ %t6, %whileBody340 ]
  %t6 = fsub double %x.addr.02, %t5
  %t3 = fcmp ogt double %t6, %t2
  br i1 %t3, label %whileBody340, label %whileCond342.preheader

whileBody343:                                     ; preds = %whileBody343.lr.ph, %whileBody343
  %x.addr.15 = phi double [ %x.addr.0.lcssa, %whileBody343.lr.ph ], [ %t14, %whileBody343 ]
  %t14 = fadd double %x.addr.15, %t13
  %t11 = fcmp olt double %t14, %t10
  br i1 %t11, label %whileBody343, label %whileEnd344

whileEnd344:                                      ; preds = %whileBody343, %whileCond342.preheader
  %x.addr.1.lcssa = phi double [ %x.addr.0.lcssa, %whileCond342.preheader ], [ %t14, %whileBody343 ]
  %t18 = fmul double %x.addr.1.lcssa, %x.addr.1.lcssa
  %t19 = fmul double %t18, 5.000000e-01
  %t20 = fsub double 1.000000e+00, %t19
  ret double %t20
}

; Function Attrs: nofree norecurse nosync nounwind memory(none)
define double @_zen_std_tan(double %t0) local_unnamed_addr #2 {
entry:
  %t2.i = load double, ptr @PI, align 8
  %t31.i = fcmp ogt double %t0, %t2.i
  br i1 %t31.i, label %whileBody334.lr.ph.i, label %whileCond336.preheader.i

whileBody334.lr.ph.i:                             ; preds = %entry
  %t5.i = load double, ptr @TAU, align 8
  br label %whileBody334.i

whileCond336.preheader.i:                         ; preds = %whileBody334.i, %entry
  %x.addr.0.lcssa.i = phi double [ %t0, %entry ], [ %t6.i, %whileBody334.i ]
  %t10.i = fsub double 0.000000e+00, %t2.i
  %t114.i = fcmp olt double %x.addr.0.lcssa.i, %t10.i
  br i1 %t114.i, label %whileBody337.lr.ph.i, label %_zen_std_sin.exit

whileBody337.lr.ph.i:                             ; preds = %whileCond336.preheader.i
  %t13.i = load double, ptr @TAU, align 8
  br label %whileBody337.i

whileBody334.i:                                   ; preds = %whileBody334.i, %whileBody334.lr.ph.i
  %x.addr.02.i = phi double [ %t0, %whileBody334.lr.ph.i ], [ %t6.i, %whileBody334.i ]
  %t6.i = fsub double %x.addr.02.i, %t5.i
  %t3.i = fcmp ogt double %t6.i, %t2.i
  br i1 %t3.i, label %whileBody334.i, label %whileCond336.preheader.i

whileBody337.i:                                   ; preds = %whileBody337.i, %whileBody337.lr.ph.i
  %x.addr.15.i = phi double [ %x.addr.0.lcssa.i, %whileBody337.lr.ph.i ], [ %t14.i, %whileBody337.i ]
  %t14.i = fadd double %t13.i, %x.addr.15.i
  %t11.i = fcmp olt double %t14.i, %t10.i
  br i1 %t11.i, label %whileBody337.i, label %_zen_std_sin.exit

_zen_std_sin.exit:                                ; preds = %whileBody337.i, %whileCond336.preheader.i
  %x.addr.1.lcssa.i = phi double [ %x.addr.0.lcssa.i, %whileCond336.preheader.i ], [ %t14.i, %whileBody337.i ]
  br i1 %t31.i, label %whileBody340.lr.ph.i, label %whileCond342.preheader.i

whileBody340.lr.ph.i:                             ; preds = %_zen_std_sin.exit
  %t5.i12 = load double, ptr @TAU, align 8
  br label %whileBody340.i

whileCond342.preheader.i:                         ; preds = %whileBody340.i, %_zen_std_sin.exit
  %x.addr.0.lcssa.i3 = phi double [ %t0, %_zen_std_sin.exit ], [ %t6.i14, %whileBody340.i ]
  %t114.i5 = fcmp olt double %x.addr.0.lcssa.i3, %t10.i
  br i1 %t114.i5, label %whileBody343.lr.ph.i, label %_zen_std_cos.exit

whileBody343.lr.ph.i:                             ; preds = %whileCond342.preheader.i
  %t13.i8 = load double, ptr @TAU, align 8
  br label %whileBody343.i

whileBody340.i:                                   ; preds = %whileBody340.i, %whileBody340.lr.ph.i
  %x.addr.02.i13 = phi double [ %t0, %whileBody340.lr.ph.i ], [ %t6.i14, %whileBody340.i ]
  %t6.i14 = fsub double %x.addr.02.i13, %t5.i12
  %t3.i15 = fcmp ogt double %t6.i14, %t2.i
  br i1 %t3.i15, label %whileBody340.i, label %whileCond342.preheader.i

whileBody343.i:                                   ; preds = %whileBody343.i, %whileBody343.lr.ph.i
  %x.addr.15.i9 = phi double [ %x.addr.0.lcssa.i3, %whileBody343.lr.ph.i ], [ %t14.i10, %whileBody343.i ]
  %t14.i10 = fadd double %t13.i8, %x.addr.15.i9
  %t11.i11 = fcmp olt double %t14.i10, %t10.i
  br i1 %t11.i11, label %whileBody343.i, label %_zen_std_cos.exit

_zen_std_cos.exit:                                ; preds = %whileBody343.i, %whileCond342.preheader.i
  %x.addr.1.lcssa.i6 = phi double [ %x.addr.0.lcssa.i3, %whileCond342.preheader.i ], [ %t14.i10, %whileBody343.i ]
  %t19.i = fmul double %x.addr.1.lcssa.i, %x.addr.1.lcssa.i
  %t21.i = fmul double %x.addr.1.lcssa.i, %t19.i
  %t22.i = fdiv double %t21.i, 6.000000e+00
  %t23.i = fsub double %x.addr.1.lcssa.i, %t22.i
  %t18.i = fmul double %x.addr.1.lcssa.i6, %x.addr.1.lcssa.i6
  %t19.i7 = fmul double %t18.i, 5.000000e-01
  %t20.i = fsub double 1.000000e+00, %t19.i7
  %t9 = fdiv double %t23.i, %t20.i
  ret double %t9
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define double @_zen_std_log(double %t0) local_unnamed_addr #1 {
entry:
  %t7 = fadd double %t0, -1.000000e+00
  %t10 = fdiv double %t0, %t0
  %t11 = fadd double %t7, %t10
  %t7.1 = fadd double %t11, -1.000000e+00
  %t10.1 = fdiv double %t0, %t11
  %t11.1 = fadd double %t7.1, %t10.1
  %t7.2 = fadd double %t11.1, -1.000000e+00
  %t10.2 = fdiv double %t0, %t11.1
  %t11.2 = fadd double %t7.2, %t10.2
  %t7.3 = fadd double %t11.2, -1.000000e+00
  %t10.3 = fdiv double %t0, %t11.2
  %t11.3 = fadd double %t7.3, %t10.3
  %t7.4 = fadd double %t11.3, -1.000000e+00
  %t10.4 = fdiv double %t0, %t11.3
  %t11.4 = fadd double %t7.4, %t10.4
  %t7.5 = fadd double %t11.4, -1.000000e+00
  %t10.5 = fdiv double %t0, %t11.4
  %t11.5 = fadd double %t7.5, %t10.5
  %t7.6 = fadd double %t11.5, -1.000000e+00
  %t10.6 = fdiv double %t0, %t11.5
  %t11.6 = fadd double %t7.6, %t10.6
  %t7.7 = fadd double %t11.6, -1.000000e+00
  %t10.7 = fdiv double %t0, %t11.6
  %t11.7 = fadd double %t7.7, %t10.7
  %t7.8 = fadd double %t11.7, -1.000000e+00
  %t10.8 = fdiv double %t0, %t11.7
  %t11.8 = fadd double %t7.8, %t10.8
  %t7.9 = fadd double %t11.8, -1.000000e+00
  %t10.9 = fdiv double %t0, %t11.8
  %t11.9 = fadd double %t7.9, %t10.9
  ret double %t11.9
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define double @_zen_std_exp(double %t0) local_unnamed_addr #1 {
entry:
  %t15 = fadd double %t0, 1.000000e+00
  %t8.1 = fmul double %t0, %t0
  %t11.1 = fmul double %t8.1, 5.000000e-01
  %t15.1 = fadd double %t15, %t11.1
  %t8.2 = fmul double %t0, %t11.1
  %t11.2 = fdiv double %t8.2, 3.000000e+00
  %t15.2 = fadd double %t15.1, %t11.2
  %t8.3 = fmul double %t0, %t11.2
  %t11.3 = fmul double %t8.3, 2.500000e-01
  %t15.3 = fadd double %t15.2, %t11.3
  %t8.4 = fmul double %t0, %t11.3
  %t11.4 = fdiv double %t8.4, 5.000000e+00
  %t15.4 = fadd double %t15.3, %t11.4
  %t8.5 = fmul double %t0, %t11.4
  %t11.5 = fdiv double %t8.5, 6.000000e+00
  %t15.5 = fadd double %t15.4, %t11.5
  %t8.6 = fmul double %t0, %t11.5
  %t11.6 = fdiv double %t8.6, 7.000000e+00
  %t15.6 = fadd double %t15.5, %t11.6
  %t8.7 = fmul double %t0, %t11.6
  %t11.7 = fmul double %t8.7, 1.250000e-01
  %t15.7 = fadd double %t15.6, %t11.7
  %t8.8 = fmul double %t0, %t11.7
  %t11.8 = fdiv double %t8.8, 9.000000e+00
  %t15.8 = fadd double %t15.7, %t11.8
  ret double %t15.8
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none)
define i32 @_zen_std_randomInt(i32 %t0, i32 %t1) local_unnamed_addr #3 {
entry:
  %t0.i = load i64, ptr @SEED, align 4
  %t2.i = mul i64 %t0.i, 1103515245
  %t4.i = add i64 %t2.i, 12345
  %t5.i = load i32, ptr @I32_MAX, align 4
  %t6.i = sext i32 %t5.i to i64
  %t7.i = srem i64 %t4.i, %t6.i
  %t10.i = icmp slt i64 %t7.i, 0
  %t15.i = select i1 %t10.i, i64 %t6.i, i64 0
  %spec.select.i = add nsw i64 %t15.i, %t7.i
  store i64 %spec.select.i, ptr @SEED, align 4
  %t18.i = sitofp i64 %spec.select.i to double
  %t19.i = fdiv double %t18.i, 0x41DFFFFFFFC00000
  %reass.sub = sub i32 %t1, %t0
  %t9 = add i32 %reass.sub, 1
  %t10 = sitofp i32 %t9 to double
  %t11 = fmul double %t19.i, %t10
  %t12 = fptosi double %t11 to i32
  %t13 = add i32 %t0, %t12
  ret i32 %t13
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none)
define double @_zen_std_random() local_unnamed_addr #3 {
entry:
  %t0 = load i64, ptr @SEED, align 4
  %t2 = mul i64 %t0, 1103515245
  %t4 = add i64 %t2, 12345
  %t5 = load i32, ptr @I32_MAX, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = srem i64 %t4, %t6
  %t10 = icmp slt i64 %t7, 0
  %t15 = select i1 %t10, i64 %t6, i64 0
  %spec.select = add nsw i64 %t7, %t15
  store i64 %spec.select, ptr @SEED, align 4
  %t18 = sitofp i64 %spec.select to double
  %t19 = fdiv double %t18, 0x41DFFFFFFFC00000
  ret double %t19
}

define i1 @_zen_std_match(ptr %t0, ptr %t1) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  tail call void @zen_retain(ptr %t1)
  %t4 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_9)
  %t5 = tail call i1 @_zen_std_contains(ptr %t1, ptr %t4)
  tail call void @_zen_string_free(ptr %t4)
  br i1 %t5, label %if354, label %whileCond363.preheader

whileCond363.preheader:                           ; preds = %entry
  %t53360 = tail call i32 @strlen(ptr %t1)
  %t54361 = icmp sgt i32 %t53360, 0
  br i1 %t54361, label %whileBody364, label %whileEnd365

if354:                                            ; preds = %entry
  %t8 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t12380 = tail call i32 @strlen(ptr %t1)
  %t13381 = icmp sgt i32 %t12380, 0
  br i1 %t13381, label %whileBody356, label %whileEnd357

whileBody356:                                     ; preds = %if354, %end358
  %t6.0383 = phi ptr [ %t6.1, %end358 ], [ %t8, %if354 ]
  %t9.0382 = phi i32 [ %t40, %end358 ], [ 0, %if354 ]
  tail call void @zen_retain(ptr %t1)
  %t3.i = tail call i32 @strlen(ptr %t1)
  %t10.i.not = icmp slt i32 %t9.0382, %t3.i
  br i1 %t10.i.not, label %end136.i, label %if141.i

if141.i:                                          ; preds = %whileBody356
  %t12.i = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit

end136.i:                                         ; preds = %whileBody356
  tail call void @_zen_str_check(ptr %t1, i32 %t9.0382)
  %0 = zext nneg i32 %t9.0382 to i64
  %t16.i = getelementptr i8, ptr %t1, i64 %0
  %t17.i = load i8, ptr %t16.i, align 1
  %t18.i = tail call ptr @_zen_char_to_string(i8 %t17.i)
  br label %_zen_std_charAt.exit

_zen_std_charAt.exit:                             ; preds = %if141.i, %end136.i
  %common.ret.op.i = phi ptr [ %t12.i, %if141.i ], [ %t18.i, %end136.i ]
  tail call void @zen_release(ptr %t1)
  %t20 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_9)
  %t21 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i, ptr noundef nonnull dereferenceable(1) %t20)
  tail call void @_zen_string_free(ptr nonnull %t20)
  %t22 = icmp eq i32 %t21, 0
  br i1 %t22, label %if359, label %else360

if359:                                            ; preds = %_zen_std_charAt.exit
  %t25 = tail call i1 @_zen_std_match(ptr %t0, ptr %t6.0383)
  br i1 %t25, label %if362, label %end361

common.ret258:                                    ; preds = %if362, %if369, %if373, %if378, %whileEnd376, %if384, %if390, %if394, %if396, %if400, %if402, %if406, %if412, %if433, %if444, %end443, %if448, %if466, %whileEnd469, %if497, %if506, %if528, %if530, %if532, %whileEnd365, %whileEnd357
  %common.ret258.op = phi i1 [ %t45, %whileEnd357 ], [ true, %if362 ], [ false, %if369 ], [ true, %if373 ], [ true, %if378 ], [ false, %whileEnd376 ], [ false, %if384 ], [ false, %if390 ], [ false, %if394 ], [ false, %if396 ], [ false, %if400 ], [ false, %if402 ], [ false, %if406 ], [ false, %if412 ], [ false, %if433 ], [ false, %if444 ], [ %t398, %end443 ], [ false, %if448 ], [ false, %if466 ], [ %t516, %whileEnd469 ], [ %t530, %if497 ], [ false, %if506 ], [ false, %if528 ], [ false, %if530 ], [ false, %if532 ], [ %t675, %whileEnd365 ]
  tail call void @zen_release(ptr %t1)
  tail call void @zen_release(ptr %t0)
  ret i1 %common.ret258.op

if362:                                            ; preds = %if359
  tail call void @zen_release(ptr nonnull %common.ret.op.i)
  tail call void @zen_release(ptr %t6.0383)
  br label %common.ret258

end361:                                           ; preds = %if359
  %t31 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %end358

else360:                                          ; preds = %_zen_std_charAt.exit
  %t36 = tail call ptr @_str_concat(ptr %t6.0383, ptr nonnull %common.ret.op.i)
  br label %end358

end358:                                           ; preds = %else360, %end361
  %t6.1 = phi ptr [ %t31, %end361 ], [ %t36, %else360 ]
  tail call void @zen_release(ptr %t6.0383)
  %t40 = add nuw nsw i32 %t9.0382, 1
  tail call void @zen_release(ptr nonnull %common.ret.op.i)
  %t12 = tail call i32 @strlen(ptr %t1)
  %t13 = icmp slt i32 %t40, %t12
  br i1 %t13, label %whileBody356, label %whileEnd357

whileEnd357:                                      ; preds = %end358, %if354
  %t6.0.lcssa = phi ptr [ %t8, %if354 ], [ %t6.1, %end358 ]
  %t45 = tail call i1 @_zen_std_match(ptr %t0, ptr %t6.0.lcssa)
  tail call void @zen_release(ptr %t6.0.lcssa)
  br label %common.ret258

whileBody364:                                     ; preds = %whileCond363.preheader, %whileCond363.backedge
  %t49.0365 = phi i32 [ %t49.0.be, %whileCond363.backedge ], [ 0, %whileCond363.preheader ]
  %t50.0362 = phi i32 [ %t50.0.be, %whileCond363.backedge ], [ 0, %whileCond363.preheader ]
  tail call void @zen_retain(ptr %t1)
  %t3.i69 = tail call i32 @strlen(ptr %t1)
  %t7.i70 = icmp slt i32 %t50.0362, 0
  %t10.i71 = icmp sge i32 %t50.0362, %t3.i69
  %t5.i72 = select i1 %t7.i70, i1 true, i1 %t10.i71
  br i1 %t5.i72, label %if141.i78, label %end136.i73

if141.i78:                                        ; preds = %whileBody364
  %t12.i79 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit80

end136.i73:                                       ; preds = %whileBody364
  tail call void @_zen_str_check(ptr %t1, i32 %t50.0362)
  %1 = zext nneg i32 %t50.0362 to i64
  %t16.i74 = getelementptr i8, ptr %t1, i64 %1
  %t17.i75 = load i8, ptr %t16.i74, align 1
  %t18.i76 = tail call ptr @_zen_char_to_string(i8 %t17.i75)
  br label %_zen_std_charAt.exit80

_zen_std_charAt.exit80:                           ; preds = %if141.i78, %end136.i73
  %common.ret.op.i77 = phi ptr [ %t12.i79, %if141.i78 ], [ %t18.i76, %end136.i73 ]
  tail call void @zen_release(ptr %t1)
  %t61 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_10)
  %t62 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i77, ptr noundef nonnull dereferenceable(1) %t61)
  tail call void @_zen_string_free(ptr nonnull %t61)
  %t63 = icmp eq i32 %t62, 0
  br i1 %t63, label %if367, label %end366

if367:                                            ; preds = %_zen_std_charAt.exit80
  %t66 = tail call i32 @strlen(ptr %t0)
  %t67.not = icmp slt i32 %t49.0365, %t66
  br i1 %t67.not, label %end368, label %if369

if369:                                            ; preds = %if367
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end368:                                           ; preds = %if367
  %t75 = add nsw i32 %t50.0362, 1
  br label %whileCond363.backedge

whileCond363.backedge:                            ; preds = %end368, %end385, %end395, %end401, %end407, %end527, %end531
  %t50.0.be = phi i32 [ %t75, %end368 ], [ %t173, %end385 ], [ %t209, %end395 ], [ %t245, %end401 ], [ %t287, %end407 ], [ %t644, %end527 ], [ %t669, %end531 ]
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  %t49.0.be = add i32 %t49.0365, 1
  %t53 = tail call i32 @strlen(ptr %t1)
  %t54 = icmp slt i32 %t50.0.be, %t53
  br i1 %t54, label %whileBody364, label %whileEnd365

end366:                                           ; preds = %_zen_std_charAt.exit80
  %t80 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_11)
  %t81 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i77, ptr noundef nonnull dereferenceable(1) %t80)
  tail call void @_zen_string_free(ptr nonnull %t80)
  %t82 = icmp eq i32 %t81, 0
  br i1 %t82, label %if371, label %end370

if371:                                            ; preds = %end366
  %t84 = add nsw i32 %t50.0362, 1
  %t86 = tail call i32 @strlen(ptr %t1)
  %t87.not = icmp slt i32 %t84, %t86
  br i1 %t87.not, label %whileCond374.preheader, label %if373

whileCond374.preheader:                           ; preds = %if371
  %t95377 = tail call i32 @strlen(ptr %t0)
  %t96.not378 = icmp sgt i32 %t49.0365, %t95377
  br i1 %t96.not378, label %whileEnd376, label %whileBody375

if373:                                            ; preds = %if371
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

whileBody375:                                     ; preds = %whileCond374.preheader, %end377
  %t91.0379 = phi i32 [ %t119, %end377 ], [ %t49.0365, %whileCond374.preheader ]
  %t100 = tail call i32 @strlen(ptr %t0)
  %t101 = tail call ptr @_zen_std_slice(ptr %t0, i32 %t91.0379, i32 %t100)
  %t107 = tail call i32 @strlen(ptr %t1)
  %t108 = tail call ptr @_zen_std_slice(ptr %t1, i32 %t84, i32 %t107)
  %t112 = tail call i1 @_zen_std_match(ptr %t101, ptr %t108)
  br i1 %t112, label %if378, label %end377

if378:                                            ; preds = %whileBody375
  tail call void @zen_release(ptr %t108)
  tail call void @zen_release(ptr %t101)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end377:                                           ; preds = %whileBody375
  %t119 = add i32 %t91.0379, 1
  tail call void @zen_release(ptr %t108)
  tail call void @zen_release(ptr %t101)
  %t95 = tail call i32 @strlen(ptr %t0)
  %t96.not = icmp sgt i32 %t119, %t95
  br i1 %t96.not, label %whileEnd376, label %whileBody375

whileEnd376:                                      ; preds = %end377, %whileCond374.preheader
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end370:                                           ; preds = %end366
  %t128 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_12)
  %t129 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i77, ptr noundef nonnull dereferenceable(1) %t128)
  tail call void @_zen_string_free(ptr nonnull %t128)
  %t130 = icmp eq i32 %t129, 0
  br i1 %t130, label %if380, label %end379

if380:                                            ; preds = %end370
  %t133 = add nsw i32 %t50.0362, 1
  tail call void @zen_retain(ptr %t1)
  %t3.i81 = tail call i32 @strlen(ptr %t1)
  %t7.i82 = icmp slt i32 %t50.0362, -1
  %t10.i83 = icmp sge i32 %t133, %t3.i81
  %t5.i84 = select i1 %t7.i82, i1 true, i1 %t10.i83
  br i1 %t5.i84, label %if141.i90, label %end136.i85

if141.i90:                                        ; preds = %if380
  %t12.i91 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit92

end136.i85:                                       ; preds = %if380
  tail call void @_zen_str_check(ptr %t1, i32 %t133)
  %2 = zext nneg i32 %t133 to i64
  %t16.i86 = getelementptr i8, ptr %t1, i64 %2
  %t17.i87 = load i8, ptr %t16.i86, align 1
  %t18.i88 = tail call ptr @_zen_char_to_string(i8 %t17.i87)
  br label %_zen_std_charAt.exit92

_zen_std_charAt.exit92:                           ; preds = %if141.i90, %end136.i85
  %common.ret.op.i89 = phi ptr [ %t12.i91, %if141.i90 ], [ %t18.i88, %end136.i85 ]
  tail call void @zen_release(ptr %t1)
  %t138 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_13)
  %t139 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i89, ptr noundef nonnull dereferenceable(1) %t138)
  tail call void @_zen_string_free(ptr nonnull %t138)
  %t140 = icmp eq i32 %t139, 0
  br i1 %t140, label %if382, label %end381

if382:                                            ; preds = %_zen_std_charAt.exit92
  %t143 = tail call i32 @strlen(ptr %t0)
  %t144.not = icmp slt i32 %t49.0365, %t143
  br i1 %t144.not, label %end383, label %if384

if384:                                            ; preds = %if382
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end383:                                           ; preds = %if382
  tail call void @zen_retain(ptr %t0)
  %t3.i93 = tail call i32 @strlen(ptr %t0)
  %t7.i94 = icmp slt i32 %t49.0365, 0
  %t10.i95 = icmp sge i32 %t49.0365, %t3.i93
  %t5.i96 = select i1 %t7.i94, i1 true, i1 %t10.i95
  br i1 %t5.i96, label %if141.i102, label %end136.i97

if141.i102:                                       ; preds = %end383
  %t12.i103 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit104

end136.i97:                                       ; preds = %end383
  tail call void @_zen_str_check(ptr %t0, i32 %t49.0365)
  %3 = zext nneg i32 %t49.0365 to i64
  %t16.i98 = getelementptr i8, ptr %t0, i64 %3
  %t17.i99 = load i8, ptr %t16.i98, align 1
  %t18.i100 = tail call ptr @_zen_char_to_string(i8 %t17.i99)
  br label %_zen_std_charAt.exit104

_zen_std_charAt.exit104:                          ; preds = %if141.i102, %end136.i97
  %common.ret.op.i101 = phi ptr [ %t12.i103, %if141.i102 ], [ %t18.i100, %end136.i97 ]
  tail call void @zen_release(ptr %t0)
  %t156 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_14)
  %t157 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i101, ptr noundef nonnull dereferenceable(1) %t156)
  tail call void @_zen_string_free(ptr nonnull %t156)
  %t158 = icmp slt i32 %t157, 0
  br i1 %t158, label %if390, label %rhs386

rhs386:                                           ; preds = %_zen_std_charAt.exit104
  %t161 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_15)
  %t162 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i101, ptr noundef nonnull dereferenceable(1) %t161)
  tail call void @_zen_string_free(ptr nonnull %t161)
  %t163 = icmp sgt i32 %t162, 0
  br i1 %t163, label %if390, label %end385

if390:                                            ; preds = %_zen_std_charAt.exit104, %rhs386
  tail call void @zen_release(ptr nonnull %common.ret.op.i101)
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end385:                                           ; preds = %rhs386
  %t173 = add i32 %t50.0362, 2
  tail call void @zen_release(ptr nonnull %common.ret.op.i101)
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  br label %whileCond363.backedge

end381:                                           ; preds = %_zen_std_charAt.exit92
  %t180 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_1)
  %t181 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i89, ptr noundef nonnull dereferenceable(1) %t180)
  tail call void @_zen_string_free(ptr nonnull %t180)
  %t182 = icmp eq i32 %t181, 0
  br i1 %t182, label %if392, label %end391

if392:                                            ; preds = %end381
  %t185 = tail call i32 @strlen(ptr %t0)
  %t186.not = icmp slt i32 %t49.0365, %t185
  br i1 %t186.not, label %end393, label %if394

if394:                                            ; preds = %if392
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end393:                                           ; preds = %if392
  tail call void @zen_retain(ptr %t0)
  %t3.i105 = tail call i32 @strlen(ptr %t0)
  %t7.i106 = icmp slt i32 %t49.0365, 0
  %t10.i107 = icmp sge i32 %t49.0365, %t3.i105
  %t5.i108 = select i1 %t7.i106, i1 true, i1 %t10.i107
  br i1 %t5.i108, label %if141.i114, label %end136.i109

if141.i114:                                       ; preds = %end393
  %t12.i115 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit116

end136.i109:                                      ; preds = %end393
  tail call void @_zen_str_check(ptr %t0, i32 %t49.0365)
  %4 = zext nneg i32 %t49.0365 to i64
  %t16.i110 = getelementptr i8, ptr %t0, i64 %4
  %t17.i111 = load i8, ptr %t16.i110, align 1
  %t18.i112 = tail call ptr @_zen_char_to_string(i8 %t17.i111)
  br label %_zen_std_charAt.exit116

_zen_std_charAt.exit116:                          ; preds = %if141.i114, %end136.i109
  %common.ret.op.i113 = phi ptr [ %t12.i115, %if141.i114 ], [ %t18.i112, %end136.i109 ]
  tail call void @zen_release(ptr %t0)
  %t196 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_16)
  %t198 = tail call i1 @_zen_std_contains(ptr %t196, ptr %common.ret.op.i113)
  tail call void @_zen_string_free(ptr %t196)
  br i1 %t198, label %end395, label %if396

if396:                                            ; preds = %_zen_std_charAt.exit116
  tail call void @zen_release(ptr %common.ret.op.i113)
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end395:                                           ; preds = %_zen_std_charAt.exit116
  %t209 = add i32 %t50.0362, 2
  tail call void @zen_release(ptr %common.ret.op.i113)
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  br label %whileCond363.backedge

end391:                                           ; preds = %end381
  %t216 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_17)
  %t217 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i89, ptr noundef nonnull dereferenceable(1) %t216)
  tail call void @_zen_string_free(ptr nonnull %t216)
  %t218 = icmp eq i32 %t217, 0
  br i1 %t218, label %if398, label %end397

if398:                                            ; preds = %end391
  %t221 = tail call i32 @strlen(ptr %t0)
  %t222.not = icmp slt i32 %t49.0365, %t221
  br i1 %t222.not, label %end399, label %if400

if400:                                            ; preds = %if398
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end399:                                           ; preds = %if398
  tail call void @zen_retain(ptr %t0)
  %t3.i117 = tail call i32 @strlen(ptr %t0)
  %t7.i118 = icmp slt i32 %t49.0365, 0
  %t10.i119 = icmp sge i32 %t49.0365, %t3.i117
  %t5.i120 = select i1 %t7.i118, i1 true, i1 %t10.i119
  br i1 %t5.i120, label %if141.i126, label %end136.i121

if141.i126:                                       ; preds = %end399
  %t12.i127 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit128

end136.i121:                                      ; preds = %end399
  tail call void @_zen_str_check(ptr %t0, i32 %t49.0365)
  %5 = zext nneg i32 %t49.0365 to i64
  %t16.i122 = getelementptr i8, ptr %t0, i64 %5
  %t17.i123 = load i8, ptr %t16.i122, align 1
  %t18.i124 = tail call ptr @_zen_char_to_string(i8 %t17.i123)
  br label %_zen_std_charAt.exit128

_zen_std_charAt.exit128:                          ; preds = %if141.i126, %end136.i121
  %common.ret.op.i125 = phi ptr [ %t12.i127, %if141.i126 ], [ %t18.i124, %end136.i121 ]
  tail call void @zen_release(ptr %t0)
  %t232 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_18)
  %t234 = tail call i1 @_zen_std_contains(ptr %t232, ptr %common.ret.op.i125)
  tail call void @_zen_string_free(ptr %t232)
  br i1 %t234, label %end401, label %if402

if402:                                            ; preds = %_zen_std_charAt.exit128
  tail call void @zen_release(ptr %common.ret.op.i125)
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end401:                                           ; preds = %_zen_std_charAt.exit128
  %t245 = add i32 %t50.0362, 2
  tail call void @zen_release(ptr %common.ret.op.i125)
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  br label %whileCond363.backedge

end397:                                           ; preds = %end391
  %t252 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_19)
  %t253 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i89, ptr noundef nonnull dereferenceable(1) %t252)
  tail call void @_zen_string_free(ptr nonnull %t252)
  %t254 = icmp eq i32 %t253, 0
  br i1 %t254, label %if404, label %end403

if404:                                            ; preds = %end397
  %t257 = tail call i32 @strlen(ptr %t0)
  %t258.not = icmp slt i32 %t49.0365, %t257
  br i1 %t258.not, label %end405, label %if406

if406:                                            ; preds = %if404
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end405:                                           ; preds = %if404
  tail call void @zen_retain(ptr %t0)
  %t3.i129 = tail call i32 @strlen(ptr %t0)
  %t7.i130 = icmp slt i32 %t49.0365, 0
  %t10.i131 = icmp sge i32 %t49.0365, %t3.i129
  %t5.i132 = select i1 %t7.i130, i1 true, i1 %t10.i131
  br i1 %t5.i132, label %if141.i138, label %end136.i133

if141.i138:                                       ; preds = %end405
  %t12.i139 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit140

end136.i133:                                      ; preds = %end405
  tail call void @_zen_str_check(ptr %t0, i32 %t49.0365)
  %6 = zext nneg i32 %t49.0365 to i64
  %t16.i134 = getelementptr i8, ptr %t0, i64 %6
  %t17.i135 = load i8, ptr %t16.i134, align 1
  %t18.i136 = tail call ptr @_zen_char_to_string(i8 %t17.i135)
  br label %_zen_std_charAt.exit140

_zen_std_charAt.exit140:                          ; preds = %if141.i138, %end136.i133
  %common.ret.op.i137 = phi ptr [ %t12.i139, %if141.i138 ], [ %t18.i136, %end136.i133 ]
  tail call void @zen_release(ptr %t0)
  %t270 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_5)
  %t271 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i137, ptr noundef nonnull dereferenceable(1) %t270)
  tail call void @_zen_string_free(ptr nonnull %t270)
  %t272.not = icmp eq i32 %t271, 0
  br i1 %t272.not, label %end407, label %rhs408

rhs408:                                           ; preds = %_zen_std_charAt.exit140
  %t275 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_7)
  %t276 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i137, ptr noundef nonnull dereferenceable(1) %t275)
  tail call void @_zen_string_free(ptr nonnull %t275)
  %t277.not = icmp eq i32 %t276, 0
  br i1 %t277.not, label %end407, label %if412

if412:                                            ; preds = %rhs408
  tail call void @zen_release(ptr nonnull %common.ret.op.i137)
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end407:                                           ; preds = %_zen_std_charAt.exit140, %rhs408
  %t287 = add i32 %t50.0362, 2
  tail call void @zen_release(ptr nonnull %common.ret.op.i137)
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  br label %whileCond363.backedge

end403:                                           ; preds = %end397
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  br label %end379

end379:                                           ; preds = %end403, %end370
  %t295 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_20)
  %t296 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i77, ptr noundef nonnull dereferenceable(1) %t295)
  tail call void @_zen_string_free(ptr nonnull %t295)
  %t297 = icmp eq i32 %t296, 0
  br i1 %t297, label %if414, label %end413

if414:                                            ; preds = %end379
  %t300 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t305342 = tail call i32 @strlen(ptr %t1)
  %t306343 = icmp slt i32 %t50.0362, %t305342
  br i1 %t306343, label %whileBody416, label %whileEnd417

whileBody416:                                     ; preds = %if414, %end418
  %t298.0345 = phi ptr [ %t325, %end418 ], [ %t300, %if414 ]
  %t301.0344 = phi i32 [ %t329, %end418 ], [ %t50.0362, %if414 ]
  tail call void @zen_retain(ptr %t1)
  %t3.i141 = tail call i32 @strlen(ptr %t1)
  %t7.i142 = icmp slt i32 %t301.0344, 0
  %t10.i143 = icmp sge i32 %t301.0344, %t3.i141
  %t5.i144 = select i1 %t7.i142, i1 true, i1 %t10.i143
  br i1 %t5.i144, label %if141.i150, label %end136.i145

if141.i150:                                       ; preds = %whileBody416
  %t12.i151 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit152

end136.i145:                                      ; preds = %whileBody416
  tail call void @_zen_str_check(ptr %t1, i32 %t301.0344)
  %7 = zext nneg i32 %t301.0344 to i64
  %t16.i146 = getelementptr i8, ptr %t1, i64 %7
  %t17.i147 = load i8, ptr %t16.i146, align 1
  %t18.i148 = tail call ptr @_zen_char_to_string(i8 %t17.i147)
  br label %_zen_std_charAt.exit152

_zen_std_charAt.exit152:                          ; preds = %if141.i150, %end136.i145
  %common.ret.op.i149 = phi ptr [ %t12.i151, %if141.i150 ], [ %t18.i148, %end136.i145 ]
  tail call void @zen_release(ptr %t1)
  %t314 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_5)
  %t315 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i149, ptr noundef nonnull dereferenceable(1) %t314)
  tail call void @_zen_string_free(ptr nonnull %t314)
  %t316 = icmp eq i32 %t315, 0
  br i1 %t316, label %if423, label %rhs419

rhs419:                                           ; preds = %_zen_std_charAt.exit152
  %t319 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_9)
  %t320 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i149, ptr noundef nonnull dereferenceable(1) %t319)
  tail call void @_zen_string_free(ptr nonnull %t319)
  %t321 = icmp eq i32 %t320, 0
  br i1 %t321, label %if423, label %end418

if423:                                            ; preds = %_zen_std_charAt.exit152, %rhs419
  tail call void @zen_release(ptr nonnull %common.ret.op.i149)
  br label %whileEnd417

end418:                                           ; preds = %rhs419
  %t325 = tail call ptr @_str_concat(ptr %t298.0345, ptr nonnull %common.ret.op.i149)
  tail call void @zen_release(ptr %t298.0345)
  %t329 = add nsw i32 %t301.0344, 1
  tail call void @zen_release(ptr nonnull %common.ret.op.i149)
  %t305 = tail call i32 @strlen(ptr %t1)
  %t306 = icmp slt i32 %t329, %t305
  br i1 %t306, label %whileBody416, label %whileEnd417

whileEnd417:                                      ; preds = %end418, %if414, %if423
  %t298.0266 = phi ptr [ %t298.0345, %if423 ], [ %t300, %if414 ], [ %t325, %end418 ]
  %t334 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_21)
  %t335 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t298.0266, ptr noundef nonnull dereferenceable(1) %t334)
  tail call void @_zen_string_free(ptr nonnull %t334)
  %t336 = icmp eq i32 %t335, 0
  br i1 %t336, label %if425, label %end424

if425:                                            ; preds = %whileEnd417
  %t342 = tail call i32 @strlen(ptr %t0)
  %t343 = icmp slt i32 %t49.0365, %t342
  br i1 %t343, label %rhs427, label %end426

rhs427:                                           ; preds = %if425
  %t346 = tail call ptr @_zen_std_charAt(ptr %t0, i32 %t49.0365)
  %t348 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_22)
  %t349 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t346, ptr noundef nonnull dereferenceable(1) %t348)
  tail call void @_zen_string_free(ptr nonnull %t346)
  tail call void @_zen_string_free(ptr nonnull %t348)
  %t350 = icmp eq i32 %t349, 0
  %t352 = zext i1 %t350 to i32
  %spec.select = add nsw i32 %t49.0365, %t352
  br label %end426

end426:                                           ; preds = %rhs427, %if425
  %t49.1 = phi i32 [ %t49.0365, %if425 ], [ %spec.select, %rhs427 ]
  %t356 = tail call i32 @strlen(ptr %t0)
  %t357.not = icmp slt i32 %t49.1, %t356
  br i1 %t357.not, label %whileCond434.preheader, label %if433

whileCond434.preheader:                           ; preds = %end426
  %t366373 = tail call i32 @strlen(ptr %t0)
  %t367374 = icmp slt i32 %t49.1, %t366373
  br i1 %t367374, label %whileBody435, label %if444

if433:                                            ; preds = %end426
  tail call void @zen_release(ptr nonnull %t298.0266)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

whileBody435:                                     ; preds = %whileCond434.preheader, %end437
  %t49.2375 = phi i32 [ %t385, %end437 ], [ %t49.1, %whileCond434.preheader ]
  tail call void @zen_retain(ptr %t0)
  %t3.i153 = tail call i32 @strlen(ptr %t0)
  %t7.i154 = icmp slt i32 %t49.2375, 0
  %t10.i155 = icmp sge i32 %t49.2375, %t3.i153
  %t5.i156 = select i1 %t7.i154, i1 true, i1 %t10.i155
  br i1 %t5.i156, label %if141.i162, label %end136.i157

if141.i162:                                       ; preds = %whileBody435
  %t12.i163 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit164

end136.i157:                                      ; preds = %whileBody435
  tail call void @_zen_str_check(ptr %t0, i32 %t49.2375)
  %8 = zext nneg i32 %t49.2375 to i64
  %t16.i158 = getelementptr i8, ptr %t0, i64 %8
  %t17.i159 = load i8, ptr %t16.i158, align 1
  %t18.i160 = tail call ptr @_zen_char_to_string(i8 %t17.i159)
  br label %_zen_std_charAt.exit164

_zen_std_charAt.exit164:                          ; preds = %if141.i162, %end136.i157
  %common.ret.op.i161 = phi ptr [ %t12.i163, %if141.i162 ], [ %t18.i160, %end136.i157 ]
  tail call void @zen_release(ptr %t0)
  %t375 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_14)
  %t376 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i161, ptr noundef nonnull dereferenceable(1) %t375)
  tail call void @_zen_string_free(ptr nonnull %t375)
  %t377 = icmp slt i32 %t376, 0
  br i1 %t377, label %if442, label %rhs438

rhs438:                                           ; preds = %_zen_std_charAt.exit164
  %t380 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_15)
  %t381 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i161, ptr noundef nonnull dereferenceable(1) %t380)
  tail call void @_zen_string_free(ptr nonnull %t380)
  %t382 = icmp sgt i32 %t381, 0
  br i1 %t382, label %if442, label %end437

if442:                                            ; preds = %_zen_std_charAt.exit164, %rhs438
  tail call void @zen_release(ptr nonnull %common.ret.op.i161)
  br label %whileEnd436

end437:                                           ; preds = %rhs438
  %t385 = add nsw i32 %t49.2375, 1
  tail call void @zen_release(ptr nonnull %common.ret.op.i161)
  %t366 = tail call i32 @strlen(ptr %t0)
  %t367 = icmp slt i32 %t385, %t366
  br i1 %t367, label %whileBody435, label %whileEnd436

whileEnd436:                                      ; preds = %end437, %if442
  %t49.2262 = phi i32 [ %t49.2375, %if442 ], [ %t385, %end437 ]
  %t390.not = icmp sgt i32 %t49.2262, %t49.1
  br i1 %t390.not, label %end443, label %if444

if444:                                            ; preds = %whileCond434.preheader, %whileEnd436
  tail call void @zen_release(ptr nonnull %t298.0266)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end443:                                           ; preds = %whileEnd436
  %t397 = tail call i32 @strlen(ptr %t0)
  %t398 = icmp eq i32 %t49.2262, %t397
  tail call void @zen_release(ptr nonnull %t298.0266)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end424:                                           ; preds = %whileEnd417
  %t405 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_23)
  %t406 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t298.0266, ptr noundef nonnull dereferenceable(1) %t405)
  tail call void @_zen_string_free(ptr nonnull %t405)
  %t407 = icmp eq i32 %t406, 0
  br i1 %t407, label %if446, label %end445

if446:                                            ; preds = %end424
  %t410 = tail call i32 @strlen(ptr %t0)
  %t411.not = icmp slt i32 %t49.0365, %t410
  br i1 %t411.not, label %end447, label %if448

if448:                                            ; preds = %if446
  tail call void @zen_release(ptr nonnull %t298.0266)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end447:                                           ; preds = %if446
  %t418 = tail call ptr @_zen_std_charAt(ptr %t0, i32 %t49.0365)
  %t425 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_1)
  %t426 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t418, ptr noundef nonnull dereferenceable(1) %t425)
  tail call void @_zen_string_free(ptr nonnull %t425)
  %t427 = icmp sgt i32 %t426, -1
  br i1 %t427, label %rhs456, label %rhs453

rhs456:                                           ; preds = %end447
  %t430 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_2)
  %t431 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t418, ptr noundef nonnull dereferenceable(1) %t430)
  tail call void @_zen_string_free(ptr nonnull %t430)
  %t432 = icmp slt i32 %t431, 1
  br i1 %t432, label %end449, label %rhs453

rhs453:                                           ; preds = %end447, %rhs456
  %t436 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_3)
  %t437 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t418, ptr noundef nonnull dereferenceable(1) %t436)
  tail call void @_zen_string_free(ptr nonnull %t436)
  %t438 = icmp sgt i32 %t437, -1
  br i1 %t438, label %rhs460, label %rhs450

rhs460:                                           ; preds = %rhs453
  %t441 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_4)
  %t442 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t418, ptr noundef nonnull dereferenceable(1) %t441)
  tail call void @_zen_string_free(ptr nonnull %t441)
  %t443 = icmp slt i32 %t442, 1
  br i1 %t443, label %end449, label %rhs450

rhs450:                                           ; preds = %rhs453, %rhs460
  %t446 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_24)
  %t447 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t418, ptr noundef nonnull dereferenceable(1) %t446)
  tail call void @_zen_string_free(ptr nonnull %t446)
  %t448.not = icmp eq i32 %t447, 0
  br i1 %t448.not, label %end449, label %if466

if466:                                            ; preds = %rhs450
  tail call void @zen_release(ptr nonnull %t418)
  tail call void @zen_release(ptr nonnull %t298.0266)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end449:                                           ; preds = %rhs456, %rhs460, %rhs450
  %t49.3367 = add nsw i32 %t49.0365, 1
  %t460368 = tail call i32 @strlen(ptr %t0)
  %t461369 = icmp slt i32 %t49.3367, %t460368
  br i1 %t461369, label %whileBody468, label %whileEnd469

whileBody468:                                     ; preds = %end449, %end470
  %t49.3371 = phi i32 [ %t49.3, %end470 ], [ %t49.3367, %end449 ]
  %t49.3.in370 = phi i32 [ %t49.3371, %end470 ], [ %t49.0365, %end449 ]
  tail call void @zen_retain(ptr %t0)
  %t3.i165 = tail call i32 @strlen(ptr %t0)
  %t7.i166 = icmp slt i32 %t49.3.in370, -1
  %t10.i167 = icmp sge i32 %t49.3371, %t3.i165
  %t5.i168 = select i1 %t7.i166, i1 true, i1 %t10.i167
  br i1 %t5.i168, label %if141.i174, label %end136.i169

if141.i174:                                       ; preds = %whileBody468
  %t12.i175 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit176

end136.i169:                                      ; preds = %whileBody468
  tail call void @_zen_str_check(ptr %t0, i32 %t49.3371)
  %9 = zext nneg i32 %t49.3371 to i64
  %t16.i170 = getelementptr i8, ptr %t0, i64 %9
  %t17.i171 = load i8, ptr %t16.i170, align 1
  %t18.i172 = tail call ptr @_zen_char_to_string(i8 %t17.i171)
  br label %_zen_std_charAt.exit176

_zen_std_charAt.exit176:                          ; preds = %if141.i174, %end136.i169
  %common.ret.op.i173 = phi ptr [ %t12.i175, %if141.i174 ], [ %t18.i172, %end136.i169 ]
  tail call void @zen_release(ptr %t0)
  %t472 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_1)
  %t473 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i173, ptr noundef nonnull dereferenceable(1) %t472)
  tail call void @_zen_string_free(ptr nonnull %t472)
  %t474 = icmp sgt i32 %t473, -1
  br i1 %t474, label %rhs480, label %rhs477

rhs480:                                           ; preds = %_zen_std_charAt.exit176
  %t477 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_2)
  %t478 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i173, ptr noundef nonnull dereferenceable(1) %t477)
  tail call void @_zen_string_free(ptr nonnull %t477)
  %t479 = icmp slt i32 %t478, 1
  br i1 %t479, label %end470, label %rhs477

rhs477:                                           ; preds = %_zen_std_charAt.exit176, %rhs480
  %t483 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_3)
  %t484 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i173, ptr noundef nonnull dereferenceable(1) %t483)
  tail call void @_zen_string_free(ptr nonnull %t483)
  %t485 = icmp sgt i32 %t484, -1
  br i1 %t485, label %rhs484, label %rhs474

rhs484:                                           ; preds = %rhs477
  %t488 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_4)
  %t489 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i173, ptr noundef nonnull dereferenceable(1) %t488)
  tail call void @_zen_string_free(ptr nonnull %t488)
  %t490 = icmp slt i32 %t489, 1
  br i1 %t490, label %end470, label %rhs474

rhs474:                                           ; preds = %rhs477, %rhs484
  %t494 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_14)
  %t495 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i173, ptr noundef nonnull dereferenceable(1) %t494)
  tail call void @_zen_string_free(ptr nonnull %t494)
  %t496 = icmp sgt i32 %t495, -1
  br i1 %t496, label %rhs489, label %rhs471

rhs489:                                           ; preds = %rhs474
  %t499 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_15)
  %t500 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i173, ptr noundef nonnull dereferenceable(1) %t499)
  tail call void @_zen_string_free(ptr nonnull %t499)
  %t501 = icmp slt i32 %t500, 1
  br i1 %t501, label %end470, label %rhs471

rhs471:                                           ; preds = %rhs474, %rhs489
  %t504 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_24)
  %t505 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i173, ptr noundef nonnull dereferenceable(1) %t504)
  tail call void @_zen_string_free(ptr nonnull %t504)
  %t506.not = icmp eq i32 %t505, 0
  br i1 %t506.not, label %end470, label %if495

if495:                                            ; preds = %rhs471
  tail call void @zen_release(ptr nonnull %common.ret.op.i173)
  br label %whileEnd469

end470:                                           ; preds = %rhs480, %rhs484, %rhs489, %rhs471
  tail call void @zen_release(ptr nonnull %common.ret.op.i173)
  %t49.3 = add nsw i32 %t49.3371, 1
  %t460 = tail call i32 @strlen(ptr %t0)
  %t461 = icmp slt i32 %t49.3, %t460
  br i1 %t461, label %whileBody468, label %whileEnd469

whileEnd469:                                      ; preds = %end470, %end449, %if495
  %t49.3264 = phi i32 [ %t49.3371, %if495 ], [ %t49.3367, %end449 ], [ %t49.3, %end470 ]
  %t515 = tail call i32 @strlen(ptr %t0)
  %t516 = icmp eq i32 %t49.3264, %t515
  tail call void @zen_release(ptr nonnull %t418)
  tail call void @zen_release(ptr nonnull %t298.0266)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end445:                                           ; preds = %end424
  %t524 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_25)
  %t525 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t298.0266, ptr noundef nonnull dereferenceable(1) %t524)
  tail call void @_zen_string_free(ptr nonnull %t524)
  %t526 = icmp eq i32 %t525, 0
  br i1 %t526, label %if497, label %end496

if497:                                            ; preds = %end445
  %t529 = tail call i32 @strlen(ptr %t0)
  %t530 = icmp slt i32 %t49.0365, %t529
  tail call void @zen_release(ptr nonnull %t298.0266)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end496:                                           ; preds = %end445
  tail call void @zen_release(ptr nonnull %t298.0266)
  br label %end413

end413:                                           ; preds = %end496, %end379
  %t538 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_26)
  %t539 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i77, ptr noundef nonnull dereferenceable(1) %t538)
  tail call void @_zen_string_free(ptr nonnull %t538)
  %t540 = icmp eq i32 %t539, 0
  br i1 %t540, label %if499, label %end498

if499:                                            ; preds = %end413
  %t543 = add i32 %t50.0362, 1
  %t546346 = tail call i32 @strlen(ptr %t1)
  %t547347 = icmp slt i32 %t543, %t546346
  br i1 %t547347, label %whileBody501, label %whileEnd502

whileBody501:                                     ; preds = %if499, %end503
  %t541.0348 = phi i32 [ %t556, %end503 ], [ %t543, %if499 ]
  tail call void @zen_retain(ptr %t1)
  %t3.i177 = tail call i32 @strlen(ptr %t1)
  %t7.i178 = icmp slt i32 %t541.0348, 0
  %t10.i179 = icmp sge i32 %t541.0348, %t3.i177
  %t5.i180 = select i1 %t7.i178, i1 true, i1 %t10.i179
  br i1 %t5.i180, label %if141.i186, label %end136.i181

if141.i186:                                       ; preds = %whileBody501
  %t12.i187 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit188

end136.i181:                                      ; preds = %whileBody501
  tail call void @_zen_str_check(ptr %t1, i32 %t541.0348)
  %10 = zext nneg i32 %t541.0348 to i64
  %t16.i182 = getelementptr i8, ptr %t1, i64 %10
  %t17.i183 = load i8, ptr %t16.i182, align 1
  %t18.i184 = tail call ptr @_zen_char_to_string(i8 %t17.i183)
  br label %_zen_std_charAt.exit188

_zen_std_charAt.exit188:                          ; preds = %if141.i186, %end136.i181
  %common.ret.op.i185 = phi ptr [ %t12.i187, %if141.i186 ], [ %t18.i184, %end136.i181 ]
  tail call void @zen_release(ptr %t1)
  %t552 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_27)
  %t553 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i185, ptr noundef nonnull dereferenceable(1) %t552)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i185)
  tail call void @_zen_string_free(ptr nonnull %t552)
  %t554 = icmp eq i32 %t553, 0
  br i1 %t554, label %whileEnd502, label %end503

end503:                                           ; preds = %_zen_std_charAt.exit188
  %t556 = add nsw i32 %t541.0348, 1
  %t546 = tail call i32 @strlen(ptr %t1)
  %t547 = icmp slt i32 %t556, %t546
  br i1 %t547, label %whileBody501, label %whileEnd502

whileEnd502:                                      ; preds = %end503, %_zen_std_charAt.exit188, %if499
  %t541.0.lcssa = phi i32 [ %t543, %if499 ], [ %t541.0348, %_zen_std_charAt.exit188 ], [ %t556, %end503 ]
  %t562 = tail call ptr @_zen_std_slice(ptr %t1, i32 %t543, i32 %t541.0.lcssa)
  %t566 = tail call i32 @strlen(ptr %t0)
  %t567.not = icmp slt i32 %t49.0365, %t566
  br i1 %t567.not, label %end505, label %if506

if506:                                            ; preds = %whileEnd502
  tail call void @zen_release(ptr %t562)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end505:                                           ; preds = %whileEnd502
  tail call void @zen_retain(ptr %t0)
  %t3.i189 = tail call i32 @strlen(ptr %t0)
  %t7.i190 = icmp slt i32 %t49.0365, 0
  %t10.i191 = icmp sge i32 %t49.0365, %t3.i189
  %t5.i192 = select i1 %t7.i190, i1 true, i1 %t10.i191
  br i1 %t5.i192, label %if141.i198, label %end136.i193

if141.i198:                                       ; preds = %end505
  %t12.i199 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit200

end136.i193:                                      ; preds = %end505
  tail call void @_zen_str_check(ptr %t0, i32 %t49.0365)
  %11 = zext nneg i32 %t49.0365 to i64
  %t16.i194 = getelementptr i8, ptr %t0, i64 %11
  %t17.i195 = load i8, ptr %t16.i194, align 1
  %t18.i196 = tail call ptr @_zen_char_to_string(i8 %t17.i195)
  br label %_zen_std_charAt.exit200

_zen_std_charAt.exit200:                          ; preds = %if141.i198, %end136.i193
  %common.ret.op.i197 = phi ptr [ %t12.i199, %if141.i198 ], [ %t18.i196, %end136.i193 ]
  tail call void @zen_release(ptr %t0)
  %t579 = tail call i32 @strlen(ptr %t562)
  %t580 = icmp eq i32 %t579, 3
  br i1 %t580, label %rhs508, label %else513

rhs508:                                           ; preds = %_zen_std_charAt.exit200
  tail call void @zen_retain(ptr %t562)
  %t3.i201 = tail call i32 @strlen(ptr %t562)
  %t10.i202 = icmp slt i32 %t3.i201, 2
  br i1 %t10.i202, label %if141.i209, label %end136.i204

if141.i209:                                       ; preds = %rhs508
  %t12.i210 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit211

end136.i204:                                      ; preds = %rhs508
  tail call void @_zen_str_check(ptr %t562, i32 1)
  %t16.i205 = getelementptr i8, ptr %t562, i64 1
  %t17.i206 = load i8, ptr %t16.i205, align 1
  %t18.i207 = tail call ptr @_zen_char_to_string(i8 %t17.i206)
  br label %_zen_std_charAt.exit211

_zen_std_charAt.exit211:                          ; preds = %if141.i209, %end136.i204
  %common.ret.op.i208 = phi ptr [ %t12.i210, %if141.i209 ], [ %t18.i207, %end136.i204 ]
  tail call void @zen_release(ptr %t562)
  %t584 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_22)
  %t585 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i208, ptr noundef nonnull dereferenceable(1) %t584)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i208)
  tail call void @_zen_string_free(ptr nonnull %t584)
  %t586 = icmp eq i32 %t585, 0
  br i1 %t586, label %if512, label %else513

if512:                                            ; preds = %_zen_std_charAt.exit211
  tail call void @zen_retain(ptr %t562)
  %t3.i212 = tail call i32 @strlen(ptr %t562)
  %t10.i213 = icmp slt i32 %t3.i212, 1
  br i1 %t10.i213, label %if141.i220, label %end136.i215

if141.i220:                                       ; preds = %if512
  %t12.i221 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit222

end136.i215:                                      ; preds = %if512
  tail call void @_zen_str_check(ptr %t562, i32 0)
  %t17.i217 = load i8, ptr %t562, align 1
  %t18.i218 = tail call ptr @_zen_char_to_string(i8 %t17.i217)
  br label %_zen_std_charAt.exit222

_zen_std_charAt.exit222:                          ; preds = %if141.i220, %end136.i215
  %common.ret.op.i219 = phi ptr [ %t12.i221, %if141.i220 ], [ %t18.i218, %end136.i215 ]
  tail call void @zen_release(ptr %t562)
  tail call void @zen_retain(ptr %t562)
  %t3.i223 = tail call i32 @strlen(ptr %t562)
  %t10.i224 = icmp slt i32 %t3.i223, 3
  br i1 %t10.i224, label %if141.i231, label %end136.i226

if141.i231:                                       ; preds = %_zen_std_charAt.exit222
  %t12.i232 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit233

end136.i226:                                      ; preds = %_zen_std_charAt.exit222
  tail call void @_zen_str_check(ptr %t562, i32 2)
  %t16.i227 = getelementptr i8, ptr %t562, i64 2
  %t17.i228 = load i8, ptr %t16.i227, align 1
  %t18.i229 = tail call ptr @_zen_char_to_string(i8 %t17.i228)
  br label %_zen_std_charAt.exit233

_zen_std_charAt.exit233:                          ; preds = %if141.i231, %end136.i226
  %common.ret.op.i230 = phi ptr [ %t12.i232, %if141.i231 ], [ %t18.i229, %end136.i226 ]
  tail call void @zen_release(ptr %t562)
  %t596 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i197, ptr noundef nonnull dereferenceable(1) %common.ret.op.i219)
  %t597 = icmp sgt i32 %t596, -1
  br i1 %t597, label %rhs515, label %if528.critedge68

rhs515:                                           ; preds = %_zen_std_charAt.exit233
  %t600 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i197, ptr noundef nonnull dereferenceable(1) %common.ret.op.i230)
  %t601 = icmp sgt i32 %t600, 0
  tail call void @zen_release(ptr nonnull %common.ret.op.i230)
  tail call void @zen_release(ptr nonnull %common.ret.op.i219)
  br i1 %t601, label %if528, label %end527

else513:                                          ; preds = %_zen_std_charAt.exit200, %_zen_std_charAt.exit211
  %t608351 = tail call i32 @strlen(ptr %t562)
  %t609352 = icmp sgt i32 %t608351, 0
  br i1 %t609352, label %whileBody521, label %if528

whileBody521:                                     ; preds = %else513, %whileCond520.backedge
  %t605.0353 = phi i32 [ %t605.0.be, %whileCond520.backedge ], [ 0, %else513 ]
  tail call void @zen_retain(ptr %t562)
  %t3.i234 = tail call i32 @strlen(ptr %t562)
  %t10.i236.not = icmp slt i32 %t605.0353, %t3.i234
  br i1 %t10.i236.not, label %end136.i238, label %if141.i243

if141.i243:                                       ; preds = %whileBody521
  %t12.i244 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit245

end136.i238:                                      ; preds = %whileBody521
  tail call void @_zen_str_check(ptr %t562, i32 %t605.0353)
  %12 = zext nneg i32 %t605.0353 to i64
  %t16.i239 = getelementptr i8, ptr %t562, i64 %12
  %t17.i240 = load i8, ptr %t16.i239, align 1
  %t18.i241 = tail call ptr @_zen_char_to_string(i8 %t17.i240)
  br label %_zen_std_charAt.exit245

_zen_std_charAt.exit245:                          ; preds = %if141.i243, %end136.i238
  %common.ret.op.i242 = phi ptr [ %t12.i244, %if141.i243 ], [ %t18.i241, %end136.i238 ]
  tail call void @zen_release(ptr %t562)
  %t616 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_28)
  %t617 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i242, ptr noundef nonnull dereferenceable(1) %t616)
  tail call void @_zen_string_free(ptr nonnull %t616)
  %t618 = icmp eq i32 %t617, 0
  br i1 %t618, label %whileCond520.backedge, label %end523

whileCond520.backedge:                            ; preds = %_zen_std_charAt.exit245, %end523
  tail call void @zen_release(ptr nonnull %common.ret.op.i242)
  %t605.0.be = add nuw nsw i32 %t605.0353, 1
  %t608 = tail call i32 @strlen(ptr %t562)
  %t609 = icmp slt i32 %t605.0.be, %t608
  br i1 %t609, label %whileBody521, label %if528

end523:                                           ; preds = %_zen_std_charAt.exit245
  %t625 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i242, ptr noundef nonnull dereferenceable(1) %common.ret.op.i197)
  %t626 = icmp eq i32 %t625, 0
  br i1 %t626, label %if526, label %whileCond520.backedge

if526:                                            ; preds = %end523
  tail call void @zen_release(ptr nonnull %common.ret.op.i242)
  br label %end527

if528.critedge68:                                 ; preds = %_zen_std_charAt.exit233
  tail call void @zen_release(ptr %common.ret.op.i230)
  tail call void @zen_release(ptr nonnull %common.ret.op.i219)
  br label %if528

if528:                                            ; preds = %rhs515, %else513, %whileCond520.backedge, %if528.critedge68
  tail call void @zen_release(ptr %common.ret.op.i197)
  tail call void @zen_release(ptr %t562)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end527:                                           ; preds = %if526, %rhs515
  %t644 = add i32 %t541.0.lcssa, 1
  tail call void @zen_release(ptr nonnull %common.ret.op.i197)
  tail call void @zen_release(ptr %t562)
  br label %whileCond363.backedge

end498:                                           ; preds = %end413
  %t651 = tail call i32 @strlen(ptr %t0)
  %t652.not = icmp slt i32 %t49.0365, %t651
  br i1 %t652.not, label %end529, label %if530

if530:                                            ; preds = %end498
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end529:                                           ; preds = %end498
  tail call void @zen_retain(ptr %t0)
  %t3.i246 = tail call i32 @strlen(ptr %t0)
  %t7.i247 = icmp slt i32 %t49.0365, 0
  %t10.i248 = icmp sge i32 %t49.0365, %t3.i246
  %t5.i249 = select i1 %t7.i247, i1 true, i1 %t10.i248
  br i1 %t5.i249, label %if141.i255, label %end136.i250

if141.i255:                                       ; preds = %end529
  %t12.i256 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit257

end136.i250:                                      ; preds = %end529
  tail call void @_zen_str_check(ptr %t0, i32 %t49.0365)
  %13 = zext nneg i32 %t49.0365 to i64
  %t16.i251 = getelementptr i8, ptr %t0, i64 %13
  %t17.i252 = load i8, ptr %t16.i251, align 1
  %t18.i253 = tail call ptr @_zen_char_to_string(i8 %t17.i252)
  br label %_zen_std_charAt.exit257

_zen_std_charAt.exit257:                          ; preds = %if141.i255, %end136.i250
  %common.ret.op.i254 = phi ptr [ %t12.i256, %if141.i255 ], [ %t18.i253, %end136.i250 ]
  tail call void @zen_release(ptr %t0)
  %t660 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i254, ptr noundef nonnull dereferenceable(1) %common.ret.op.i77)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i254)
  %t661.not = icmp eq i32 %t660, 0
  br i1 %t661.not, label %end531, label %if532

if532:                                            ; preds = %_zen_std_charAt.exit257
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret258

end531:                                           ; preds = %_zen_std_charAt.exit257
  %t669 = add i32 %t50.0362, 1
  br label %whileCond363.backedge

whileEnd365:                                      ; preds = %whileCond363.backedge, %whileCond363.preheader
  %t49.0.lcssa = phi i32 [ 0, %whileCond363.preheader ], [ %t49.0.be, %whileCond363.backedge ]
  %t674 = tail call i32 @strlen(ptr %t0)
  %t675 = icmp eq i32 %t49.0.lcssa, %t674
  br label %common.ret258
}

define i32 @_zen_std__json_skipWS(ptr %t0, i32 %t1) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  %t54 = tail call i32 @strlen(ptr %t0)
  %t65 = icmp slt i32 %t1, %t54
  br i1 %t65, label %rhs536, label %whileEnd535

rhs536:                                           ; preds = %entry, %whileBody534
  %i.addr.06 = phi i32 [ %t12, %whileBody534 ], [ %t1, %entry ]
  tail call void @zen_retain(ptr %t0)
  %t3.i = tail call i32 @strlen(ptr %t0)
  %t7.i = icmp slt i32 %i.addr.06, 0
  %t10.i = icmp sge i32 %i.addr.06, %t3.i
  %t5.i = select i1 %t7.i, i1 true, i1 %t10.i
  br i1 %t5.i, label %if141.i, label %end136.i

if141.i:                                          ; preds = %rhs536
  %t12.i = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit

end136.i:                                         ; preds = %rhs536
  tail call void @_zen_str_check(ptr %t0, i32 %i.addr.06)
  %0 = zext nneg i32 %i.addr.06 to i64
  %t16.i = getelementptr i8, ptr %t0, i64 %0
  %t17.i = load i8, ptr %t16.i, align 1
  %t18.i = tail call ptr @_zen_char_to_string(i8 %t17.i)
  br label %_zen_std_charAt.exit

_zen_std_charAt.exit:                             ; preds = %if141.i, %end136.i
  %common.ret.op.i = phi ptr [ %t12.i, %if141.i ], [ %t18.i, %end136.i ]
  tail call void @zen_release(ptr %t0)
  %t10 = tail call i1 @_zen_std_isWhitespace(ptr %common.ret.op.i)
  tail call void @_zen_string_free(ptr %common.ret.op.i)
  br i1 %t10, label %whileBody534, label %whileEnd535

whileBody534:                                     ; preds = %_zen_std_charAt.exit
  %t12 = add nsw i32 %i.addr.06, 1
  %t5 = tail call i32 @strlen(ptr %t0)
  %t6 = icmp slt i32 %t12, %t5
  br i1 %t6, label %rhs536, label %whileEnd535

whileEnd535:                                      ; preds = %_zen_std_charAt.exit, %whileBody534, %entry
  %i.addr.0.lcssa = phi i32 [ %t1, %entry ], [ %t12, %whileBody534 ], [ %i.addr.06, %_zen_std_charAt.exit ]
  tail call void @zen_release(ptr %t0)
  ret i32 %i.addr.0.lcssa
}

define i1 @_zen_std_isWhitespace(ptr %t0) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  %t6 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_5)
  %t7 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t0, ptr noundef nonnull dereferenceable(1) %t6)
  tail call void @_zen_string_free(ptr nonnull %t6)
  %t8 = icmp eq i32 %t7, 0
  br i1 %t8, label %end542, label %rhs546

rhs546:                                           ; preds = %entry
  %t11 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_6)
  %t12 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t0, ptr noundef nonnull dereferenceable(1) %t11)
  tail call void @_zen_string_free(ptr nonnull %t11)
  %t13 = icmp eq i32 %t12, 0
  br i1 %t13, label %end542, label %rhs543

rhs543:                                           ; preds = %rhs546
  %t16 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_7)
  %t17 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t0, ptr noundef nonnull dereferenceable(1) %t16)
  tail call void @_zen_string_free(ptr nonnull %t16)
  %t18 = icmp eq i32 %t17, 0
  br i1 %t18, label %end542, label %rhs540

rhs540:                                           ; preds = %rhs543
  %t21 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_29)
  %t22 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t0, ptr noundef nonnull dereferenceable(1) %t21)
  tail call void @_zen_string_free(ptr nonnull %t21)
  %t23 = icmp eq i32 %t22, 0
  br label %end542

end542:                                           ; preds = %rhs543, %rhs546, %entry, %rhs540
  %t1 = phi i1 [ %t23, %rhs540 ], [ true, %entry ], [ true, %rhs546 ], [ true, %rhs543 ]
  tail call void @zen_release(ptr nonnull %t0)
  ret i1 %t1
}

define ptr @_zen_std__json_extractValue(ptr %t0, i32 %t1) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  %t4 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 %t1)
  tail call void @zen_retain(ptr %t0)
  %t3.i = tail call i32 @strlen(ptr %t0)
  %t7.i = icmp slt i32 %t4, 0
  %t10.i = icmp sge i32 %t4, %t3.i
  %t5.i = select i1 %t7.i, i1 true, i1 %t10.i
  br i1 %t5.i, label %if141.i, label %end136.i

if141.i:                                          ; preds = %entry
  %t12.i = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit

end136.i:                                         ; preds = %entry
  tail call void @_zen_str_check(ptr %t0, i32 %t4)
  %0 = zext nneg i32 %t4 to i64
  %t16.i = getelementptr i8, ptr %t0, i64 %0
  %t17.i = load i8, ptr %t16.i, align 1
  %t18.i = tail call ptr @_zen_char_to_string(i8 %t17.i)
  br label %_zen_std_charAt.exit

_zen_std_charAt.exit:                             ; preds = %if141.i, %end136.i
  %common.ret.op.i = phi ptr [ %t12.i, %if141.i ], [ %t18.i, %end136.i ]
  tail call void @zen_release(ptr %t0)
  %t9 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_30)
  %t10 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i, ptr noundef nonnull dereferenceable(1) %t9)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i)
  tail call void @_zen_string_free(ptr nonnull %t9)
  %t11 = icmp eq i32 %t10, 0
  br i1 %t11, label %if553, label %end552

if553:                                            ; preds = %_zen_std_charAt.exit
  %t14 = add i32 %t4, 1
  %t17171 = tail call i32 @strlen(ptr %t0)
  %t18172 = icmp slt i32 %t14, %t17171
  br i1 %t18172, label %whileBody555, label %whileEnd556

whileBody555:                                     ; preds = %if553, %end557
  %t12.0173 = phi i32 [ %t27, %end557 ], [ %t14, %if553 ]
  tail call void @zen_retain(ptr %t0)
  %t3.i33 = tail call i32 @strlen(ptr %t0)
  %t7.i34 = icmp slt i32 %t12.0173, 0
  %t10.i35 = icmp sge i32 %t12.0173, %t3.i33
  %t5.i36 = select i1 %t7.i34, i1 true, i1 %t10.i35
  br i1 %t5.i36, label %if141.i42, label %end136.i37

if141.i42:                                        ; preds = %whileBody555
  %t12.i43 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit44

end136.i37:                                       ; preds = %whileBody555
  tail call void @_zen_str_check(ptr %t0, i32 %t12.0173)
  %1 = zext nneg i32 %t12.0173 to i64
  %t16.i38 = getelementptr i8, ptr %t0, i64 %1
  %t17.i39 = load i8, ptr %t16.i38, align 1
  %t18.i40 = tail call ptr @_zen_char_to_string(i8 %t17.i39)
  br label %_zen_std_charAt.exit44

_zen_std_charAt.exit44:                           ; preds = %if141.i42, %end136.i37
  %common.ret.op.i41 = phi ptr [ %t12.i43, %if141.i42 ], [ %t18.i40, %end136.i37 ]
  tail call void @zen_release(ptr %t0)
  %t23 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_30)
  %t24 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i41, ptr noundef nonnull dereferenceable(1) %t23)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i41)
  tail call void @_zen_string_free(ptr nonnull %t23)
  %t25 = icmp eq i32 %t24, 0
  br i1 %t25, label %whileEnd556, label %end557

end557:                                           ; preds = %_zen_std_charAt.exit44
  %t27 = add nsw i32 %t12.0173, 1
  %t17 = tail call i32 @strlen(ptr %t0)
  %t18 = icmp slt i32 %t27, %t17
  br i1 %t18, label %whileBody555, label %whileEnd556

common.ret:                                       ; preds = %whileEnd583, %whileEnd574, %whileEnd563, %whileEnd556
  %common.ret.op = phi ptr [ %t33, %whileEnd556 ], [ %t78, %whileEnd563 ], [ %t123, %whileEnd574 ], [ %t160, %whileEnd583 ]
  tail call void @zen_release(ptr %t0)
  ret ptr %common.ret.op

whileEnd556:                                      ; preds = %end557, %_zen_std_charAt.exit44, %if553
  %t12.0.lcssa = phi i32 [ %t14, %if553 ], [ %t12.0173, %_zen_std_charAt.exit44 ], [ %t27, %end557 ]
  %t33 = tail call ptr @_zen_std_slice(ptr %t0, i32 %t14, i32 %t12.0.lcssa)
  br label %common.ret

end552:                                           ; preds = %_zen_std_charAt.exit
  tail call void @zen_retain(ptr %t0)
  %t3.i45 = tail call i32 @strlen(ptr %t0)
  %t10.i47 = icmp sge i32 %t4, %t3.i45
  %t5.i48 = select i1 %t7.i, i1 true, i1 %t10.i47
  br i1 %t5.i48, label %if141.i54, label %end136.i49

if141.i54:                                        ; preds = %end552
  %t12.i55 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit56

end136.i49:                                       ; preds = %end552
  tail call void @_zen_str_check(ptr %t0, i32 %t4)
  %2 = zext nneg i32 %t4 to i64
  %t16.i50 = getelementptr i8, ptr %t0, i64 %2
  %t17.i51 = load i8, ptr %t16.i50, align 1
  %t18.i52 = tail call ptr @_zen_char_to_string(i8 %t17.i51)
  br label %_zen_std_charAt.exit56

_zen_std_charAt.exit56:                           ; preds = %if141.i54, %end136.i49
  %common.ret.op.i53 = phi ptr [ %t12.i55, %if141.i54 ], [ %t18.i52, %end136.i49 ]
  tail call void @zen_release(ptr %t0)
  %t39 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_31)
  %t40 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i53, ptr noundef nonnull dereferenceable(1) %t39)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i53)
  tail call void @_zen_string_free(ptr nonnull %t39)
  %t41 = icmp eq i32 %t40, 0
  br i1 %t41, label %whileCond561.preheader, label %end559

whileCond561.preheader:                           ; preds = %_zen_std_charAt.exit56
  %t47165 = tail call i32 @strlen(ptr %t0)
  %t48166 = icmp slt i32 %t4, %t47165
  br i1 %t48166, label %whileBody562, label %whileEnd563

whileBody562:                                     ; preds = %whileCond561.preheader, %end568
  %t44.0168 = phi i32 [ %t44.2, %end568 ], [ 0, %whileCond561.preheader ]
  %t42.0167 = phi i32 [ %t72, %end568 ], [ %t4, %whileCond561.preheader ]
  tail call void @zen_retain(ptr %t0)
  %t3.i57 = tail call i32 @strlen(ptr %t0)
  %t7.i58 = icmp slt i32 %t42.0167, 0
  %t10.i59 = icmp sge i32 %t42.0167, %t3.i57
  %t5.i60 = select i1 %t7.i58, i1 true, i1 %t10.i59
  br i1 %t5.i60, label %if141.i66, label %end136.i61

if141.i66:                                        ; preds = %whileBody562
  %t12.i67 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit68

end136.i61:                                       ; preds = %whileBody562
  tail call void @_zen_str_check(ptr %t0, i32 %t42.0167)
  %3 = zext nneg i32 %t42.0167 to i64
  %t16.i62 = getelementptr i8, ptr %t0, i64 %3
  %t17.i63 = load i8, ptr %t16.i62, align 1
  %t18.i64 = tail call ptr @_zen_char_to_string(i8 %t17.i63)
  br label %_zen_std_charAt.exit68

_zen_std_charAt.exit68:                           ; preds = %if141.i66, %end136.i61
  %common.ret.op.i65 = phi ptr [ %t12.i67, %if141.i66 ], [ %t18.i64, %end136.i61 ]
  tail call void @zen_release(ptr %t0)
  %t53 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_31)
  %t54 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i65, ptr noundef nonnull dereferenceable(1) %t53)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i65)
  tail call void @_zen_string_free(ptr nonnull %t53)
  %t55 = icmp eq i32 %t54, 0
  %t57 = zext i1 %t55 to i32
  %spec.select = add i32 %t44.0168, %t57
  tail call void @zen_retain(ptr %t0)
  %t3.i69 = tail call i32 @strlen(ptr %t0)
  %t10.i71 = icmp sge i32 %t42.0167, %t3.i69
  %t5.i72 = select i1 %t7.i58, i1 true, i1 %t10.i71
  br i1 %t5.i72, label %if141.i78, label %end136.i73

if141.i78:                                        ; preds = %_zen_std_charAt.exit68
  %t12.i79 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit80

end136.i73:                                       ; preds = %_zen_std_charAt.exit68
  tail call void @_zen_str_check(ptr %t0, i32 %t42.0167)
  %4 = zext nneg i32 %t42.0167 to i64
  %t16.i74 = getelementptr i8, ptr %t0, i64 %4
  %t17.i75 = load i8, ptr %t16.i74, align 1
  %t18.i76 = tail call ptr @_zen_char_to_string(i8 %t17.i75)
  br label %_zen_std_charAt.exit80

_zen_std_charAt.exit80:                           ; preds = %if141.i78, %end136.i73
  %common.ret.op.i77 = phi ptr [ %t12.i79, %if141.i78 ], [ %t18.i76, %end136.i73 ]
  tail call void @zen_release(ptr %t0)
  %t63 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_32)
  %t64 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i77, ptr noundef nonnull dereferenceable(1) %t63)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i77)
  tail call void @_zen_string_free(ptr nonnull %t63)
  %t65 = icmp eq i32 %t64, 0
  %t67 = sext i1 %t65 to i32
  %t44.2 = add i32 %spec.select, %t67
  %t70 = icmp eq i32 %t44.2, 0
  br i1 %t70, label %whileEnd563, label %end568

end568:                                           ; preds = %_zen_std_charAt.exit80
  %t72 = add nsw i32 %t42.0167, 1
  %t47 = tail call i32 @strlen(ptr %t0)
  %t48 = icmp slt i32 %t72, %t47
  br i1 %t48, label %whileBody562, label %whileEnd563

whileEnd563:                                      ; preds = %end568, %_zen_std_charAt.exit80, %whileCond561.preheader
  %t42.0.lcssa = phi i32 [ %t4, %whileCond561.preheader ], [ %t42.0167, %_zen_std_charAt.exit80 ], [ %t72, %end568 ]
  %t77 = add i32 %t42.0.lcssa, 1
  %t78 = tail call ptr @_zen_std_slice(ptr %t0, i32 %t4, i32 %t77)
  br label %common.ret

end559:                                           ; preds = %_zen_std_charAt.exit56
  tail call void @zen_retain(ptr %t0)
  %t3.i81 = tail call i32 @strlen(ptr %t0)
  %t10.i83 = icmp sge i32 %t4, %t3.i81
  %t5.i84 = select i1 %t7.i, i1 true, i1 %t10.i83
  br i1 %t5.i84, label %if141.i90, label %end136.i85

if141.i90:                                        ; preds = %end559
  %t12.i91 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit92

end136.i85:                                       ; preds = %end559
  tail call void @_zen_str_check(ptr %t0, i32 %t4)
  %5 = zext nneg i32 %t4 to i64
  %t16.i86 = getelementptr i8, ptr %t0, i64 %5
  %t17.i87 = load i8, ptr %t16.i86, align 1
  %t18.i88 = tail call ptr @_zen_char_to_string(i8 %t17.i87)
  br label %_zen_std_charAt.exit92

_zen_std_charAt.exit92:                           ; preds = %if141.i90, %end136.i85
  %common.ret.op.i89 = phi ptr [ %t12.i91, %if141.i90 ], [ %t18.i88, %end136.i85 ]
  tail call void @zen_release(ptr %t0)
  %t84 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_26)
  %t85 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i89, ptr noundef nonnull dereferenceable(1) %t84)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i89)
  tail call void @_zen_string_free(ptr nonnull %t84)
  %t86 = icmp eq i32 %t85, 0
  %t92159 = tail call i32 @strlen(ptr %t0)
  %t93160 = icmp slt i32 %t4, %t92159
  br i1 %t86, label %whileCond572.preheader, label %whileCond581.preheader

whileCond581.preheader:                           ; preds = %_zen_std_charAt.exit92
  br i1 %t93160, label %whileBody582, label %whileEnd583

whileCond572.preheader:                           ; preds = %_zen_std_charAt.exit92
  br i1 %t93160, label %whileBody573, label %whileEnd574

whileBody573:                                     ; preds = %whileCond572.preheader, %end579
  %t89.0162 = phi i32 [ %t89.2, %end579 ], [ 0, %whileCond572.preheader ]
  %t87.0161 = phi i32 [ %t117, %end579 ], [ %t4, %whileCond572.preheader ]
  tail call void @zen_retain(ptr %t0)
  %t3.i93 = tail call i32 @strlen(ptr %t0)
  %t7.i94 = icmp slt i32 %t87.0161, 0
  %t10.i95 = icmp sge i32 %t87.0161, %t3.i93
  %t5.i96 = select i1 %t7.i94, i1 true, i1 %t10.i95
  br i1 %t5.i96, label %if141.i102, label %end136.i97

if141.i102:                                       ; preds = %whileBody573
  %t12.i103 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit104

end136.i97:                                       ; preds = %whileBody573
  tail call void @_zen_str_check(ptr %t0, i32 %t87.0161)
  %6 = zext nneg i32 %t87.0161 to i64
  %t16.i98 = getelementptr i8, ptr %t0, i64 %6
  %t17.i99 = load i8, ptr %t16.i98, align 1
  %t18.i100 = tail call ptr @_zen_char_to_string(i8 %t17.i99)
  br label %_zen_std_charAt.exit104

_zen_std_charAt.exit104:                          ; preds = %if141.i102, %end136.i97
  %common.ret.op.i101 = phi ptr [ %t12.i103, %if141.i102 ], [ %t18.i100, %end136.i97 ]
  tail call void @zen_release(ptr %t0)
  %t98 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_26)
  %t99 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i101, ptr noundef nonnull dereferenceable(1) %t98)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i101)
  tail call void @_zen_string_free(ptr nonnull %t98)
  %t100 = icmp eq i32 %t99, 0
  %t102 = zext i1 %t100 to i32
  %spec.select32 = add i32 %t89.0162, %t102
  tail call void @zen_retain(ptr %t0)
  %t3.i105 = tail call i32 @strlen(ptr %t0)
  %t10.i107 = icmp sge i32 %t87.0161, %t3.i105
  %t5.i108 = select i1 %t7.i94, i1 true, i1 %t10.i107
  br i1 %t5.i108, label %if141.i114, label %end136.i109

if141.i114:                                       ; preds = %_zen_std_charAt.exit104
  %t12.i115 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit116

end136.i109:                                      ; preds = %_zen_std_charAt.exit104
  tail call void @_zen_str_check(ptr %t0, i32 %t87.0161)
  %7 = zext nneg i32 %t87.0161 to i64
  %t16.i110 = getelementptr i8, ptr %t0, i64 %7
  %t17.i111 = load i8, ptr %t16.i110, align 1
  %t18.i112 = tail call ptr @_zen_char_to_string(i8 %t17.i111)
  br label %_zen_std_charAt.exit116

_zen_std_charAt.exit116:                          ; preds = %if141.i114, %end136.i109
  %common.ret.op.i113 = phi ptr [ %t12.i115, %if141.i114 ], [ %t18.i112, %end136.i109 ]
  tail call void @zen_release(ptr %t0)
  %t108 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_27)
  %t109 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i113, ptr noundef nonnull dereferenceable(1) %t108)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i113)
  tail call void @_zen_string_free(ptr nonnull %t108)
  %t110 = icmp eq i32 %t109, 0
  %t112 = sext i1 %t110 to i32
  %t89.2 = add i32 %spec.select32, %t112
  %t115 = icmp eq i32 %t89.2, 0
  br i1 %t115, label %whileEnd574, label %end579

end579:                                           ; preds = %_zen_std_charAt.exit116
  %t117 = add nsw i32 %t87.0161, 1
  %t92 = tail call i32 @strlen(ptr %t0)
  %t93 = icmp slt i32 %t117, %t92
  br i1 %t93, label %whileBody573, label %whileEnd574

whileEnd574:                                      ; preds = %end579, %_zen_std_charAt.exit116, %whileCond572.preheader
  %t87.0.lcssa = phi i32 [ %t4, %whileCond572.preheader ], [ %t87.0161, %_zen_std_charAt.exit116 ], [ %t117, %end579 ]
  %t122 = add i32 %t87.0.lcssa, 1
  %t123 = tail call ptr @_zen_std_slice(ptr %t0, i32 %t4, i32 %t122)
  br label %common.ret

whileBody582:                                     ; preds = %whileCond581.preheader, %end584
  %t125.0155 = phi i32 [ %t155, %end584 ], [ %t4, %whileCond581.preheader ]
  tail call void @zen_retain(ptr %t0)
  %t3.i117 = tail call i32 @strlen(ptr %t0)
  %t7.i118 = icmp slt i32 %t125.0155, 0
  %t10.i119 = icmp sge i32 %t125.0155, %t3.i117
  %t5.i120 = select i1 %t7.i118, i1 true, i1 %t10.i119
  br i1 %t5.i120, label %if141.i126, label %end136.i121

if141.i126:                                       ; preds = %whileBody582
  %t12.i127 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit128

end136.i121:                                      ; preds = %whileBody582
  tail call void @_zen_str_check(ptr %t0, i32 %t125.0155)
  %8 = zext nneg i32 %t125.0155 to i64
  %t16.i122 = getelementptr i8, ptr %t0, i64 %8
  %t17.i123 = load i8, ptr %t16.i122, align 1
  %t18.i124 = tail call ptr @_zen_char_to_string(i8 %t17.i123)
  br label %_zen_std_charAt.exit128

_zen_std_charAt.exit128:                          ; preds = %if141.i126, %end136.i121
  %common.ret.op.i125 = phi ptr [ %t12.i127, %if141.i126 ], [ %t18.i124, %end136.i121 ]
  tail call void @zen_release(ptr %t0)
  %t137 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_28)
  %t138 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i125, ptr noundef nonnull dereferenceable(1) %t137)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i125)
  tail call void @_zen_string_free(ptr nonnull %t137)
  %t139 = icmp eq i32 %t138, 0
  br i1 %t139, label %whileEnd583, label %rhs588

rhs588:                                           ; preds = %_zen_std_charAt.exit128
  tail call void @zen_retain(ptr %t0)
  %t3.i129 = tail call i32 @strlen(ptr %t0)
  %t10.i131 = icmp sge i32 %t125.0155, %t3.i129
  %t5.i132 = select i1 %t7.i118, i1 true, i1 %t10.i131
  br i1 %t5.i132, label %if141.i138, label %end136.i133

if141.i138:                                       ; preds = %rhs588
  %t12.i139 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit140

end136.i133:                                      ; preds = %rhs588
  tail call void @_zen_str_check(ptr %t0, i32 %t125.0155)
  %9 = zext nneg i32 %t125.0155 to i64
  %t16.i134 = getelementptr i8, ptr %t0, i64 %9
  %t17.i135 = load i8, ptr %t16.i134, align 1
  %t18.i136 = tail call ptr @_zen_char_to_string(i8 %t17.i135)
  br label %_zen_std_charAt.exit140

_zen_std_charAt.exit140:                          ; preds = %if141.i138, %end136.i133
  %common.ret.op.i137 = phi ptr [ %t12.i139, %if141.i138 ], [ %t18.i136, %end136.i133 ]
  tail call void @zen_release(ptr %t0)
  %t144 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_32)
  %t145 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i137, ptr noundef nonnull dereferenceable(1) %t144)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i137)
  tail call void @_zen_string_free(ptr nonnull %t144)
  %t146 = icmp eq i32 %t145, 0
  br i1 %t146, label %whileEnd583, label %rhs585

rhs585:                                           ; preds = %_zen_std_charAt.exit140
  tail call void @zen_retain(ptr %t0)
  %t3.i141 = tail call i32 @strlen(ptr %t0)
  %t10.i143 = icmp sge i32 %t125.0155, %t3.i141
  %t5.i144 = select i1 %t7.i118, i1 true, i1 %t10.i143
  br i1 %t5.i144, label %if141.i150, label %end136.i145

if141.i150:                                       ; preds = %rhs585
  %t12.i151 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit152

end136.i145:                                      ; preds = %rhs585
  tail call void @_zen_str_check(ptr %t0, i32 %t125.0155)
  %10 = zext nneg i32 %t125.0155 to i64
  %t16.i146 = getelementptr i8, ptr %t0, i64 %10
  %t17.i147 = load i8, ptr %t16.i146, align 1
  %t18.i148 = tail call ptr @_zen_char_to_string(i8 %t17.i147)
  br label %_zen_std_charAt.exit152

_zen_std_charAt.exit152:                          ; preds = %if141.i150, %end136.i145
  %common.ret.op.i149 = phi ptr [ %t12.i151, %if141.i150 ], [ %t18.i148, %end136.i145 ]
  tail call void @zen_release(ptr %t0)
  %t151 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_27)
  %t152 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i149, ptr noundef nonnull dereferenceable(1) %t151)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i149)
  tail call void @_zen_string_free(ptr nonnull %t151)
  %t153 = icmp eq i32 %t152, 0
  br i1 %t153, label %whileEnd583, label %end584

end584:                                           ; preds = %_zen_std_charAt.exit152
  %t155 = add nsw i32 %t125.0155, 1
  %t129 = tail call i32 @strlen(ptr %t0)
  %t130 = icmp slt i32 %t155, %t129
  br i1 %t130, label %whileBody582, label %whileEnd583

whileEnd583:                                      ; preds = %end584, %_zen_std_charAt.exit152, %_zen_std_charAt.exit140, %_zen_std_charAt.exit128, %whileCond581.preheader
  %t125.0.lcssa = phi i32 [ %t4, %whileCond581.preheader ], [ %t125.0155, %_zen_std_charAt.exit128 ], [ %t125.0155, %_zen_std_charAt.exit140 ], [ %t125.0155, %_zen_std_charAt.exit152 ], [ %t155, %end584 ]
  %t160 = tail call ptr @_zen_std_slice(ptr %t0, i32 %t4, i32 %t125.0.lcssa)
  br label %common.ret
}

define i32 @_zen_std__json_skipElement(ptr %t0, i32 %t1) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  %t4 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 %t1)
  tail call void @zen_retain(ptr %t0)
  %t3.i = tail call i32 @strlen(ptr %t0)
  %t7.i = icmp slt i32 %t4, 0
  %t10.i = icmp sge i32 %t4, %t3.i
  %t5.i = select i1 %t7.i, i1 true, i1 %t10.i
  br i1 %t5.i, label %if141.i, label %end136.i

if141.i:                                          ; preds = %entry
  %t12.i = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit

end136.i:                                         ; preds = %entry
  tail call void @_zen_str_check(ptr %t0, i32 %t4)
  %0 = zext nneg i32 %t4 to i64
  %t16.i = getelementptr i8, ptr %t0, i64 %0
  %t17.i = load i8, ptr %t16.i, align 1
  %t18.i = tail call ptr @_zen_char_to_string(i8 %t17.i)
  br label %_zen_std_charAt.exit

_zen_std_charAt.exit:                             ; preds = %if141.i, %end136.i
  %common.ret.op.i = phi ptr [ %t12.i, %if141.i ], [ %t18.i, %end136.i ]
  tail call void @zen_release(ptr %t0)
  %t9 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_30)
  %t10 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i, ptr noundef nonnull dereferenceable(1) %t9)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i)
  tail call void @_zen_string_free(ptr nonnull %t9)
  %t11 = icmp eq i32 %t10, 0
  br i1 %t11, label %whileCond596, label %end594

whileCond596:                                     ; preds = %_zen_std_charAt.exit, %_zen_std_charAt.exit41
  %i.addr.0.in = phi i32 [ %i.addr.0, %_zen_std_charAt.exit41 ], [ %t4, %_zen_std_charAt.exit ]
  %i.addr.0 = add i32 %i.addr.0.in, 1
  %t17 = tail call i32 @strlen(ptr %t0)
  %t18 = icmp slt i32 %i.addr.0, %t17
  br i1 %t18, label %whileBody597, label %whileEnd598

whileBody597:                                     ; preds = %whileCond596
  tail call void @zen_retain(ptr %t0)
  %t3.i30 = tail call i32 @strlen(ptr %t0)
  %t7.i31 = icmp slt i32 %i.addr.0, 0
  %t10.i32 = icmp sge i32 %i.addr.0, %t3.i30
  %t5.i33 = select i1 %t7.i31, i1 true, i1 %t10.i32
  br i1 %t5.i33, label %if141.i39, label %end136.i34

if141.i39:                                        ; preds = %whileBody597
  %t12.i40 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit41

end136.i34:                                       ; preds = %whileBody597
  tail call void @_zen_str_check(ptr %t0, i32 %i.addr.0)
  %1 = zext nneg i32 %i.addr.0 to i64
  %t16.i35 = getelementptr i8, ptr %t0, i64 %1
  %t17.i36 = load i8, ptr %t16.i35, align 1
  %t18.i37 = tail call ptr @_zen_char_to_string(i8 %t17.i36)
  br label %_zen_std_charAt.exit41

_zen_std_charAt.exit41:                           ; preds = %if141.i39, %end136.i34
  %common.ret.op.i38 = phi ptr [ %t12.i40, %if141.i39 ], [ %t18.i37, %end136.i34 ]
  tail call void @zen_release(ptr %t0)
  %t23 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_30)
  %t24 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i38, ptr noundef nonnull dereferenceable(1) %t23)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i38)
  tail call void @_zen_string_free(ptr nonnull %t23)
  %t25 = icmp eq i32 %t24, 0
  br i1 %t25, label %whileEnd598, label %whileCond596

common.ret:                                       ; preds = %_zen_std_charAt.exit125, %_zen_std_charAt.exit137, %_zen_std_charAt.exit149, %end626, %whileCond623.preheader, %whileEnd616, %whileEnd605, %whileEnd598
  %common.ret.op = phi i32 [ %t30, %whileEnd598 ], [ %t70, %whileEnd605 ], [ %t110, %whileEnd616 ], [ %t4, %whileCond623.preheader ], [ %i.addr.3152, %_zen_std_charAt.exit125 ], [ %i.addr.3152, %_zen_std_charAt.exit137 ], [ %i.addr.3152, %_zen_std_charAt.exit149 ], [ %t140, %end626 ]
  tail call void @zen_release(ptr %t0)
  ret i32 %common.ret.op

whileEnd598:                                      ; preds = %_zen_std_charAt.exit41, %whileCond596
  %t30 = add i32 %i.addr.0.in, 2
  br label %common.ret

end594:                                           ; preds = %_zen_std_charAt.exit
  tail call void @zen_retain(ptr %t0)
  %t3.i42 = tail call i32 @strlen(ptr %t0)
  %t10.i44 = icmp sge i32 %t4, %t3.i42
  %t5.i45 = select i1 %t7.i, i1 true, i1 %t10.i44
  br i1 %t5.i45, label %if141.i51, label %end136.i46

if141.i51:                                        ; preds = %end594
  %t12.i52 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit53

end136.i46:                                       ; preds = %end594
  tail call void @_zen_str_check(ptr %t0, i32 %t4)
  %2 = zext nneg i32 %t4 to i64
  %t16.i47 = getelementptr i8, ptr %t0, i64 %2
  %t17.i48 = load i8, ptr %t16.i47, align 1
  %t18.i49 = tail call ptr @_zen_char_to_string(i8 %t17.i48)
  br label %_zen_std_charAt.exit53

_zen_std_charAt.exit53:                           ; preds = %if141.i51, %end136.i46
  %common.ret.op.i50 = phi ptr [ %t12.i52, %if141.i51 ], [ %t18.i49, %end136.i46 ]
  tail call void @zen_release(ptr %t0)
  %t36 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_31)
  %t37 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i50, ptr noundef nonnull dereferenceable(1) %t36)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i50)
  tail call void @_zen_string_free(ptr nonnull %t36)
  %t38 = icmp eq i32 %t37, 0
  br i1 %t38, label %whileCond603.preheader, label %end601

whileCond603.preheader:                           ; preds = %_zen_std_charAt.exit53
  %t42162 = tail call i32 @strlen(ptr %t0)
  %t43163 = icmp slt i32 %t4, %t42162
  br i1 %t43163, label %whileBody604, label %whileEnd605

whileBody604:                                     ; preds = %whileCond603.preheader, %end610
  %i.addr.1165 = phi i32 [ %t67, %end610 ], [ %t4, %whileCond603.preheader ]
  %t39.0164 = phi i32 [ %t39.2, %end610 ], [ 0, %whileCond603.preheader ]
  tail call void @zen_retain(ptr %t0)
  %t3.i54 = tail call i32 @strlen(ptr %t0)
  %t7.i55 = icmp slt i32 %i.addr.1165, 0
  %t10.i56 = icmp sge i32 %i.addr.1165, %t3.i54
  %t5.i57 = select i1 %t7.i55, i1 true, i1 %t10.i56
  br i1 %t5.i57, label %if141.i63, label %end136.i58

if141.i63:                                        ; preds = %whileBody604
  %t12.i64 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit65

end136.i58:                                       ; preds = %whileBody604
  tail call void @_zen_str_check(ptr %t0, i32 %i.addr.1165)
  %3 = zext nneg i32 %i.addr.1165 to i64
  %t16.i59 = getelementptr i8, ptr %t0, i64 %3
  %t17.i60 = load i8, ptr %t16.i59, align 1
  %t18.i61 = tail call ptr @_zen_char_to_string(i8 %t17.i60)
  br label %_zen_std_charAt.exit65

_zen_std_charAt.exit65:                           ; preds = %if141.i63, %end136.i58
  %common.ret.op.i62 = phi ptr [ %t12.i64, %if141.i63 ], [ %t18.i61, %end136.i58 ]
  tail call void @zen_release(ptr %t0)
  %t48 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_31)
  %t49 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i62, ptr noundef nonnull dereferenceable(1) %t48)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i62)
  tail call void @_zen_string_free(ptr nonnull %t48)
  %t50 = icmp eq i32 %t49, 0
  %t52 = zext i1 %t50 to i32
  %spec.select = add i32 %t39.0164, %t52
  tail call void @zen_retain(ptr %t0)
  %t3.i66 = tail call i32 @strlen(ptr %t0)
  %t10.i68 = icmp sge i32 %i.addr.1165, %t3.i66
  %t5.i69 = select i1 %t7.i55, i1 true, i1 %t10.i68
  br i1 %t5.i69, label %if141.i75, label %end136.i70

if141.i75:                                        ; preds = %_zen_std_charAt.exit65
  %t12.i76 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit77

end136.i70:                                       ; preds = %_zen_std_charAt.exit65
  tail call void @_zen_str_check(ptr %t0, i32 %i.addr.1165)
  %4 = zext nneg i32 %i.addr.1165 to i64
  %t16.i71 = getelementptr i8, ptr %t0, i64 %4
  %t17.i72 = load i8, ptr %t16.i71, align 1
  %t18.i73 = tail call ptr @_zen_char_to_string(i8 %t17.i72)
  br label %_zen_std_charAt.exit77

_zen_std_charAt.exit77:                           ; preds = %if141.i75, %end136.i70
  %common.ret.op.i74 = phi ptr [ %t12.i76, %if141.i75 ], [ %t18.i73, %end136.i70 ]
  tail call void @zen_release(ptr %t0)
  %t58 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_32)
  %t59 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i74, ptr noundef nonnull dereferenceable(1) %t58)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i74)
  tail call void @_zen_string_free(ptr nonnull %t58)
  %t60 = icmp eq i32 %t59, 0
  %t62 = sext i1 %t60 to i32
  %t39.2 = add i32 %spec.select, %t62
  %t65 = icmp eq i32 %t39.2, 0
  br i1 %t65, label %whileEnd605, label %end610

end610:                                           ; preds = %_zen_std_charAt.exit77
  %t67 = add nsw i32 %i.addr.1165, 1
  %t42 = tail call i32 @strlen(ptr %t0)
  %t43 = icmp slt i32 %t67, %t42
  br i1 %t43, label %whileBody604, label %whileEnd605

whileEnd605:                                      ; preds = %end610, %_zen_std_charAt.exit77, %whileCond603.preheader
  %i.addr.1.lcssa = phi i32 [ %t4, %whileCond603.preheader ], [ %i.addr.1165, %_zen_std_charAt.exit77 ], [ %t67, %end610 ]
  %t70 = add i32 %i.addr.1.lcssa, 1
  br label %common.ret

end601:                                           ; preds = %_zen_std_charAt.exit53
  tail call void @zen_retain(ptr %t0)
  %t3.i78 = tail call i32 @strlen(ptr %t0)
  %t10.i80 = icmp sge i32 %t4, %t3.i78
  %t5.i81 = select i1 %t7.i, i1 true, i1 %t10.i80
  br i1 %t5.i81, label %if141.i87, label %end136.i82

if141.i87:                                        ; preds = %end601
  %t12.i88 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit89

end136.i82:                                       ; preds = %end601
  tail call void @_zen_str_check(ptr %t0, i32 %t4)
  %5 = zext nneg i32 %t4 to i64
  %t16.i83 = getelementptr i8, ptr %t0, i64 %5
  %t17.i84 = load i8, ptr %t16.i83, align 1
  %t18.i85 = tail call ptr @_zen_char_to_string(i8 %t17.i84)
  br label %_zen_std_charAt.exit89

_zen_std_charAt.exit89:                           ; preds = %if141.i87, %end136.i82
  %common.ret.op.i86 = phi ptr [ %t12.i88, %if141.i87 ], [ %t18.i85, %end136.i82 ]
  tail call void @zen_release(ptr %t0)
  %t76 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_26)
  %t77 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i86, ptr noundef nonnull dereferenceable(1) %t76)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i86)
  tail call void @_zen_string_free(ptr nonnull %t76)
  %t78 = icmp eq i32 %t77, 0
  %t82156 = tail call i32 @strlen(ptr %t0)
  %t83157 = icmp slt i32 %t4, %t82156
  br i1 %t78, label %whileCond614.preheader, label %whileCond623.preheader

whileCond623.preheader:                           ; preds = %_zen_std_charAt.exit89
  br i1 %t83157, label %whileBody624, label %common.ret

whileCond614.preheader:                           ; preds = %_zen_std_charAt.exit89
  br i1 %t83157, label %whileBody615, label %whileEnd616

whileBody615:                                     ; preds = %whileCond614.preheader, %end621
  %i.addr.2159 = phi i32 [ %t107, %end621 ], [ %t4, %whileCond614.preheader ]
  %t79.0158 = phi i32 [ %t79.2, %end621 ], [ 0, %whileCond614.preheader ]
  tail call void @zen_retain(ptr %t0)
  %t3.i90 = tail call i32 @strlen(ptr %t0)
  %t7.i91 = icmp slt i32 %i.addr.2159, 0
  %t10.i92 = icmp sge i32 %i.addr.2159, %t3.i90
  %t5.i93 = select i1 %t7.i91, i1 true, i1 %t10.i92
  br i1 %t5.i93, label %if141.i99, label %end136.i94

if141.i99:                                        ; preds = %whileBody615
  %t12.i100 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit101

end136.i94:                                       ; preds = %whileBody615
  tail call void @_zen_str_check(ptr %t0, i32 %i.addr.2159)
  %6 = zext nneg i32 %i.addr.2159 to i64
  %t16.i95 = getelementptr i8, ptr %t0, i64 %6
  %t17.i96 = load i8, ptr %t16.i95, align 1
  %t18.i97 = tail call ptr @_zen_char_to_string(i8 %t17.i96)
  br label %_zen_std_charAt.exit101

_zen_std_charAt.exit101:                          ; preds = %if141.i99, %end136.i94
  %common.ret.op.i98 = phi ptr [ %t12.i100, %if141.i99 ], [ %t18.i97, %end136.i94 ]
  tail call void @zen_release(ptr %t0)
  %t88 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_26)
  %t89 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i98, ptr noundef nonnull dereferenceable(1) %t88)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i98)
  tail call void @_zen_string_free(ptr nonnull %t88)
  %t90 = icmp eq i32 %t89, 0
  %t92 = zext i1 %t90 to i32
  %spec.select29 = add i32 %t79.0158, %t92
  tail call void @zen_retain(ptr %t0)
  %t3.i102 = tail call i32 @strlen(ptr %t0)
  %t10.i104 = icmp sge i32 %i.addr.2159, %t3.i102
  %t5.i105 = select i1 %t7.i91, i1 true, i1 %t10.i104
  br i1 %t5.i105, label %if141.i111, label %end136.i106

if141.i111:                                       ; preds = %_zen_std_charAt.exit101
  %t12.i112 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit113

end136.i106:                                      ; preds = %_zen_std_charAt.exit101
  tail call void @_zen_str_check(ptr %t0, i32 %i.addr.2159)
  %7 = zext nneg i32 %i.addr.2159 to i64
  %t16.i107 = getelementptr i8, ptr %t0, i64 %7
  %t17.i108 = load i8, ptr %t16.i107, align 1
  %t18.i109 = tail call ptr @_zen_char_to_string(i8 %t17.i108)
  br label %_zen_std_charAt.exit113

_zen_std_charAt.exit113:                          ; preds = %if141.i111, %end136.i106
  %common.ret.op.i110 = phi ptr [ %t12.i112, %if141.i111 ], [ %t18.i109, %end136.i106 ]
  tail call void @zen_release(ptr %t0)
  %t98 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_27)
  %t99 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i110, ptr noundef nonnull dereferenceable(1) %t98)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i110)
  tail call void @_zen_string_free(ptr nonnull %t98)
  %t100 = icmp eq i32 %t99, 0
  %t102 = sext i1 %t100 to i32
  %t79.2 = add i32 %spec.select29, %t102
  %t105 = icmp eq i32 %t79.2, 0
  br i1 %t105, label %whileEnd616, label %end621

end621:                                           ; preds = %_zen_std_charAt.exit113
  %t107 = add nsw i32 %i.addr.2159, 1
  %t82 = tail call i32 @strlen(ptr %t0)
  %t83 = icmp slt i32 %t107, %t82
  br i1 %t83, label %whileBody615, label %whileEnd616

whileEnd616:                                      ; preds = %end621, %_zen_std_charAt.exit113, %whileCond614.preheader
  %i.addr.2.lcssa = phi i32 [ %t4, %whileCond614.preheader ], [ %i.addr.2159, %_zen_std_charAt.exit113 ], [ %t107, %end621 ]
  %t110 = add i32 %i.addr.2.lcssa, 1
  br label %common.ret

whileBody624:                                     ; preds = %whileCond623.preheader, %end626
  %i.addr.3152 = phi i32 [ %t140, %end626 ], [ %t4, %whileCond623.preheader ]
  tail call void @zen_retain(ptr %t0)
  %t3.i114 = tail call i32 @strlen(ptr %t0)
  %t7.i115 = icmp slt i32 %i.addr.3152, 0
  %t10.i116 = icmp sge i32 %i.addr.3152, %t3.i114
  %t5.i117 = select i1 %t7.i115, i1 true, i1 %t10.i116
  br i1 %t5.i117, label %if141.i123, label %end136.i118

if141.i123:                                       ; preds = %whileBody624
  %t12.i124 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit125

end136.i118:                                      ; preds = %whileBody624
  tail call void @_zen_str_check(ptr %t0, i32 %i.addr.3152)
  %8 = zext nneg i32 %i.addr.3152 to i64
  %t16.i119 = getelementptr i8, ptr %t0, i64 %8
  %t17.i120 = load i8, ptr %t16.i119, align 1
  %t18.i121 = tail call ptr @_zen_char_to_string(i8 %t17.i120)
  br label %_zen_std_charAt.exit125

_zen_std_charAt.exit125:                          ; preds = %if141.i123, %end136.i118
  %common.ret.op.i122 = phi ptr [ %t12.i124, %if141.i123 ], [ %t18.i121, %end136.i118 ]
  tail call void @zen_release(ptr %t0)
  %t122 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_28)
  %t123 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i122, ptr noundef nonnull dereferenceable(1) %t122)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i122)
  tail call void @_zen_string_free(ptr nonnull %t122)
  %t124 = icmp eq i32 %t123, 0
  br i1 %t124, label %common.ret, label %rhs630

rhs630:                                           ; preds = %_zen_std_charAt.exit125
  tail call void @zen_retain(ptr %t0)
  %t3.i126 = tail call i32 @strlen(ptr %t0)
  %t10.i128 = icmp sge i32 %i.addr.3152, %t3.i126
  %t5.i129 = select i1 %t7.i115, i1 true, i1 %t10.i128
  br i1 %t5.i129, label %if141.i135, label %end136.i130

if141.i135:                                       ; preds = %rhs630
  %t12.i136 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit137

end136.i130:                                      ; preds = %rhs630
  tail call void @_zen_str_check(ptr %t0, i32 %i.addr.3152)
  %9 = zext nneg i32 %i.addr.3152 to i64
  %t16.i131 = getelementptr i8, ptr %t0, i64 %9
  %t17.i132 = load i8, ptr %t16.i131, align 1
  %t18.i133 = tail call ptr @_zen_char_to_string(i8 %t17.i132)
  br label %_zen_std_charAt.exit137

_zen_std_charAt.exit137:                          ; preds = %if141.i135, %end136.i130
  %common.ret.op.i134 = phi ptr [ %t12.i136, %if141.i135 ], [ %t18.i133, %end136.i130 ]
  tail call void @zen_release(ptr %t0)
  %t129 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_27)
  %t130 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i134, ptr noundef nonnull dereferenceable(1) %t129)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i134)
  tail call void @_zen_string_free(ptr nonnull %t129)
  %t131 = icmp eq i32 %t130, 0
  br i1 %t131, label %common.ret, label %rhs627

rhs627:                                           ; preds = %_zen_std_charAt.exit137
  tail call void @zen_retain(ptr %t0)
  %t3.i138 = tail call i32 @strlen(ptr %t0)
  %t10.i140 = icmp sge i32 %i.addr.3152, %t3.i138
  %t5.i141 = select i1 %t7.i115, i1 true, i1 %t10.i140
  br i1 %t5.i141, label %if141.i147, label %end136.i142

if141.i147:                                       ; preds = %rhs627
  %t12.i148 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit149

end136.i142:                                      ; preds = %rhs627
  tail call void @_zen_str_check(ptr %t0, i32 %i.addr.3152)
  %10 = zext nneg i32 %i.addr.3152 to i64
  %t16.i143 = getelementptr i8, ptr %t0, i64 %10
  %t17.i144 = load i8, ptr %t16.i143, align 1
  %t18.i145 = tail call ptr @_zen_char_to_string(i8 %t17.i144)
  br label %_zen_std_charAt.exit149

_zen_std_charAt.exit149:                          ; preds = %if141.i147, %end136.i142
  %common.ret.op.i146 = phi ptr [ %t12.i148, %if141.i147 ], [ %t18.i145, %end136.i142 ]
  tail call void @zen_release(ptr %t0)
  %t136 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_32)
  %t137 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i146, ptr noundef nonnull dereferenceable(1) %t136)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i146)
  tail call void @_zen_string_free(ptr nonnull %t136)
  %t138 = icmp eq i32 %t137, 0
  br i1 %t138, label %common.ret, label %end626

end626:                                           ; preds = %_zen_std_charAt.exit149
  %t140 = add nsw i32 %i.addr.3152, 1
  %t114 = tail call i32 @strlen(ptr %t0)
  %t115 = icmp slt i32 %t140, %t114
  br i1 %t115, label %whileBody624, label %common.ret
}

define ptr @_zen_std__json_getArrayIndex(ptr %t0, i32 %t1) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  %t3 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 0)
  tail call void @zen_retain(ptr %t0)
  %t3.i = tail call i32 @strlen(ptr %t0)
  %t7.i = icmp slt i32 %t3, 0
  %t10.i = icmp sge i32 %t3, %t3.i
  %t5.i = select i1 %t7.i, i1 true, i1 %t10.i
  br i1 %t5.i, label %if141.i, label %end136.i

if141.i:                                          ; preds = %entry
  %t12.i = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit

end136.i:                                         ; preds = %entry
  tail call void @_zen_str_check(ptr %t0, i32 %t3)
  %0 = zext nneg i32 %t3 to i64
  %t16.i = getelementptr i8, ptr %t0, i64 %0
  %t17.i = load i8, ptr %t16.i, align 1
  %t18.i = tail call ptr @_zen_char_to_string(i8 %t17.i)
  br label %_zen_std_charAt.exit

_zen_std_charAt.exit:                             ; preds = %if141.i, %end136.i
  %common.ret.op.i = phi ptr [ %t12.i, %if141.i ], [ %t18.i, %end136.i ]
  tail call void @zen_release(ptr %t0)
  %t9 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_26)
  %t10 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i, ptr noundef nonnull dereferenceable(1) %t9)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i)
  tail call void @_zen_string_free(ptr nonnull %t9)
  %t11.not = icmp eq i32 %t10, 0
  br i1 %t11.not, label %end636, label %if637

common.ret:                                       ; preds = %whileEnd640, %if648, %if637
  %common.ret.op = phi ptr [ %t13, %if637 ], [ %t55, %if648 ], [ %t64, %whileEnd640 ]
  tail call void @zen_release(ptr %t0)
  ret ptr %common.ret.op

if637:                                            ; preds = %_zen_std_charAt.exit
  %t13 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_33)
  br label %common.ret

end636:                                           ; preds = %_zen_std_charAt.exit
  %t16 = add i32 %t3, 1
  %t2136 = tail call i32 @strlen(ptr %t0)
  %t2237 = icmp slt i32 %t16, %t2136
  br i1 %t2237, label %whileBody639, label %whileEnd640

whileBody639:                                     ; preds = %end636, %end647
  %t4.039 = phi i32 [ %t59, %end647 ], [ %t16, %end636 ]
  %t18.038 = phi i32 [ %t61, %end647 ], [ 0, %end636 ]
  %t25 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 %t4.039)
  tail call void @zen_retain(ptr %t0)
  %t3.i12 = tail call i32 @strlen(ptr %t0)
  %t7.i13 = icmp slt i32 %t25, 0
  %t10.i14 = icmp sge i32 %t25, %t3.i12
  %t5.i15 = select i1 %t7.i13, i1 true, i1 %t10.i14
  br i1 %t5.i15, label %if141.i21, label %end136.i16

if141.i21:                                        ; preds = %whileBody639
  %t12.i22 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit23

end136.i16:                                       ; preds = %whileBody639
  tail call void @_zen_str_check(ptr %t0, i32 %t25)
  %1 = zext nneg i32 %t25 to i64
  %t16.i17 = getelementptr i8, ptr %t0, i64 %1
  %t17.i18 = load i8, ptr %t16.i17, align 1
  %t18.i19 = tail call ptr @_zen_char_to_string(i8 %t17.i18)
  br label %_zen_std_charAt.exit23

_zen_std_charAt.exit23:                           ; preds = %if141.i21, %end136.i16
  %common.ret.op.i20 = phi ptr [ %t12.i22, %if141.i21 ], [ %t18.i19, %end136.i16 ]
  tail call void @zen_release(ptr %t0)
  %t30 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_28)
  %t31 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i20, ptr noundef nonnull dereferenceable(1) %t30)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i20)
  tail call void @_zen_string_free(ptr nonnull %t30)
  %t32 = icmp eq i32 %t31, 0
  br i1 %t32, label %if642, label %end641

if642:                                            ; preds = %_zen_std_charAt.exit23
  %t34 = add i32 %t25, 1
  %t38 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 %t34)
  br label %end641

end641:                                           ; preds = %if642, %_zen_std_charAt.exit23
  %t4.1 = phi i32 [ %t38, %if642 ], [ %t25, %_zen_std_charAt.exit23 ]
  tail call void @zen_retain(ptr %t0)
  %t3.i24 = tail call i32 @strlen(ptr %t0)
  %t7.i25 = icmp slt i32 %t4.1, 0
  %t10.i26 = icmp sge i32 %t4.1, %t3.i24
  %t5.i27 = select i1 %t7.i25, i1 true, i1 %t10.i26
  br i1 %t5.i27, label %if141.i33, label %end136.i28

if141.i33:                                        ; preds = %end641
  %t12.i34 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit35

end136.i28:                                       ; preds = %end641
  tail call void @_zen_str_check(ptr %t0, i32 %t4.1)
  %2 = zext nneg i32 %t4.1 to i64
  %t16.i29 = getelementptr i8, ptr %t0, i64 %2
  %t17.i30 = load i8, ptr %t16.i29, align 1
  %t18.i31 = tail call ptr @_zen_char_to_string(i8 %t17.i30)
  br label %_zen_std_charAt.exit35

_zen_std_charAt.exit35:                           ; preds = %if141.i33, %end136.i28
  %common.ret.op.i32 = phi ptr [ %t12.i34, %if141.i33 ], [ %t18.i31, %end136.i28 ]
  tail call void @zen_release(ptr %t0)
  %t43 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_27)
  %t44 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i32, ptr noundef nonnull dereferenceable(1) %t43)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i32)
  tail call void @_zen_string_free(ptr nonnull %t43)
  %t45 = icmp eq i32 %t44, 0
  br i1 %t45, label %whileEnd640, label %end643

end643:                                           ; preds = %_zen_std_charAt.exit35
  %t48 = tail call i32 @strlen(ptr %t0)
  %t49.not = icmp slt i32 %t4.1, %t48
  br i1 %t49.not, label %end645, label %whileEnd640

end645:                                           ; preds = %end643
  %t52 = icmp eq i32 %t18.038, %t1
  br i1 %t52, label %if648, label %end647

if648:                                            ; preds = %end645
  %t55 = tail call ptr @_zen_std__json_extractValue(ptr %t0, i32 %t4.1)
  br label %common.ret

end647:                                           ; preds = %end645
  %t59 = tail call i32 @_zen_std__json_skipElement(ptr %t0, i32 %t4.1)
  %t61 = add i32 %t18.038, 1
  %t21 = tail call i32 @strlen(ptr %t0)
  %t22 = icmp slt i32 %t59, %t21
  br i1 %t22, label %whileBody639, label %whileEnd640

whileEnd640:                                      ; preds = %end647, %_zen_std_charAt.exit35, %end643, %end636
  %t64 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_33)
  br label %common.ret
}

define ptr @_zen_std__json_getKey(ptr %t0, ptr %t1) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  tail call void @zen_retain(ptr %t1)
  %t3 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 0)
  tail call void @zen_retain(ptr %t0)
  %t3.i = tail call i32 @strlen(ptr %t0)
  %t7.i = icmp slt i32 %t3, 0
  %t10.i = icmp sge i32 %t3, %t3.i
  %t5.i = select i1 %t7.i, i1 true, i1 %t10.i
  br i1 %t5.i, label %if141.i, label %end136.i

if141.i:                                          ; preds = %entry
  %t12.i = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit

end136.i:                                         ; preds = %entry
  tail call void @_zen_str_check(ptr %t0, i32 %t3)
  %0 = zext nneg i32 %t3 to i64
  %t16.i = getelementptr i8, ptr %t0, i64 %0
  %t17.i = load i8, ptr %t16.i, align 1
  %t18.i = tail call ptr @_zen_char_to_string(i8 %t17.i)
  br label %_zen_std_charAt.exit

_zen_std_charAt.exit:                             ; preds = %if141.i, %end136.i
  %common.ret.op.i = phi ptr [ %t12.i, %if141.i ], [ %t18.i, %end136.i ]
  tail call void @zen_release(ptr %t0)
  %t9 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_31)
  %t10 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i, ptr noundef nonnull dereferenceable(1) %t9)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i)
  tail call void @_zen_string_free(ptr nonnull %t9)
  %t11.not = icmp eq i32 %t10, 0
  br i1 %t11.not, label %end649, label %if650

common.ret:                                       ; preds = %whileEnd653, %if670, %if650
  %common.ret.op = phi ptr [ %t13, %if650 ], [ %t104, %if670 ], [ %t113, %whileEnd653 ]
  tail call void @zen_release(ptr %t1)
  tail call void @zen_release(ptr %t0)
  ret ptr %common.ret.op

if650:                                            ; preds = %_zen_std_charAt.exit
  %t13 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_33)
  br label %common.ret

end649:                                           ; preds = %_zen_std_charAt.exit
  %t17 = add i32 %t3, 1
  %t2186 = tail call i32 @strlen(ptr %t0)
  %t2287 = icmp slt i32 %t17, %t2186
  br i1 %t2287, label %whileBody652, label %whileEnd653

whileBody652:                                     ; preds = %end649, %end669
  %t4.088 = phi i32 [ %t110, %end669 ], [ %t17, %end649 ]
  %t25 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 %t4.088)
  tail call void @zen_retain(ptr %t0)
  %t3.i21 = tail call i32 @strlen(ptr %t0)
  %t7.i22 = icmp slt i32 %t25, 0
  %t10.i23 = icmp sge i32 %t25, %t3.i21
  %t5.i24 = select i1 %t7.i22, i1 true, i1 %t10.i23
  br i1 %t5.i24, label %if141.i30, label %end136.i25

if141.i30:                                        ; preds = %whileBody652
  %t12.i31 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit32

end136.i25:                                       ; preds = %whileBody652
  tail call void @_zen_str_check(ptr %t0, i32 %t25)
  %1 = zext nneg i32 %t25 to i64
  %t16.i26 = getelementptr i8, ptr %t0, i64 %1
  %t17.i27 = load i8, ptr %t16.i26, align 1
  %t18.i28 = tail call ptr @_zen_char_to_string(i8 %t17.i27)
  br label %_zen_std_charAt.exit32

_zen_std_charAt.exit32:                           ; preds = %if141.i30, %end136.i25
  %common.ret.op.i29 = phi ptr [ %t12.i31, %if141.i30 ], [ %t18.i28, %end136.i25 ]
  tail call void @zen_release(ptr %t0)
  %t30 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_32)
  %t31 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i29, ptr noundef nonnull dereferenceable(1) %t30)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i29)
  tail call void @_zen_string_free(ptr nonnull %t30)
  %t32 = icmp eq i32 %t31, 0
  br i1 %t32, label %whileEnd653, label %end654

end654:                                           ; preds = %_zen_std_charAt.exit32
  tail call void @zen_retain(ptr %t0)
  %t3.i33 = tail call i32 @strlen(ptr %t0)
  %t10.i35 = icmp sge i32 %t25, %t3.i33
  %t5.i36 = select i1 %t7.i22, i1 true, i1 %t10.i35
  br i1 %t5.i36, label %if141.i42, label %end136.i37

if141.i42:                                        ; preds = %end654
  %t12.i43 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit44

end136.i37:                                       ; preds = %end654
  tail call void @_zen_str_check(ptr %t0, i32 %t25)
  %2 = zext nneg i32 %t25 to i64
  %t16.i38 = getelementptr i8, ptr %t0, i64 %2
  %t17.i39 = load i8, ptr %t16.i38, align 1
  %t18.i40 = tail call ptr @_zen_char_to_string(i8 %t17.i39)
  br label %_zen_std_charAt.exit44

_zen_std_charAt.exit44:                           ; preds = %if141.i42, %end136.i37
  %common.ret.op.i41 = phi ptr [ %t12.i43, %if141.i42 ], [ %t18.i40, %end136.i37 ]
  tail call void @zen_release(ptr %t0)
  %t37 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_28)
  %t38 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i41, ptr noundef nonnull dereferenceable(1) %t37)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i41)
  tail call void @_zen_string_free(ptr nonnull %t37)
  %t39 = icmp eq i32 %t38, 0
  br i1 %t39, label %if657, label %end656

if657:                                            ; preds = %_zen_std_charAt.exit44
  %t41 = add i32 %t25, 1
  %t45 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 %t41)
  br label %end656

end656:                                           ; preds = %if657, %_zen_std_charAt.exit44
  %t4.1 = phi i32 [ %t45, %if657 ], [ %t25, %_zen_std_charAt.exit44 ]
  tail call void @zen_retain(ptr %t0)
  %t3.i45 = tail call i32 @strlen(ptr %t0)
  %t7.i46 = icmp slt i32 %t4.1, 0
  %t10.i47 = icmp sge i32 %t4.1, %t3.i45
  %t5.i48 = select i1 %t7.i46, i1 true, i1 %t10.i47
  br i1 %t5.i48, label %if141.i54, label %end136.i49

if141.i54:                                        ; preds = %end656
  %t12.i55 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit56

end136.i49:                                       ; preds = %end656
  tail call void @_zen_str_check(ptr %t0, i32 %t4.1)
  %3 = zext nneg i32 %t4.1 to i64
  %t16.i50 = getelementptr i8, ptr %t0, i64 %3
  %t17.i51 = load i8, ptr %t16.i50, align 1
  %t18.i52 = tail call ptr @_zen_char_to_string(i8 %t17.i51)
  br label %_zen_std_charAt.exit56

_zen_std_charAt.exit56:                           ; preds = %if141.i54, %end136.i49
  %common.ret.op.i53 = phi ptr [ %t12.i55, %if141.i54 ], [ %t18.i52, %end136.i49 ]
  tail call void @zen_release(ptr %t0)
  %t50 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_30)
  %t51 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i53, ptr noundef nonnull dereferenceable(1) %t50)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i53)
  tail call void @_zen_string_free(ptr nonnull %t50)
  %t52.not = icmp eq i32 %t51, 0
  br i1 %t52.not, label %end658, label %whileEnd653

end658:                                           ; preds = %_zen_std_charAt.exit56
  %t55 = add i32 %t4.1, 1
  %t6182 = tail call i32 @strlen(ptr %t0)
  %t6283 = icmp slt i32 %t55, %t6182
  br i1 %t6283, label %rhs663, label %whileEnd662

rhs663:                                           ; preds = %end658, %whileBody661
  %t56.084 = phi i32 [ %t71, %whileBody661 ], [ %t55, %end658 ]
  tail call void @zen_retain(ptr %t0)
  %t3.i57 = tail call i32 @strlen(ptr %t0)
  %t7.i58 = icmp slt i32 %t56.084, 0
  %t10.i59 = icmp sge i32 %t56.084, %t3.i57
  %t5.i60 = select i1 %t7.i58, i1 true, i1 %t10.i59
  br i1 %t5.i60, label %if141.i66, label %end136.i61

if141.i66:                                        ; preds = %rhs663
  %t12.i67 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit68

end136.i61:                                       ; preds = %rhs663
  tail call void @_zen_str_check(ptr %t0, i32 %t56.084)
  %4 = zext nneg i32 %t56.084 to i64
  %t16.i62 = getelementptr i8, ptr %t0, i64 %4
  %t17.i63 = load i8, ptr %t16.i62, align 1
  %t18.i64 = tail call ptr @_zen_char_to_string(i8 %t17.i63)
  br label %_zen_std_charAt.exit68

_zen_std_charAt.exit68:                           ; preds = %if141.i66, %end136.i61
  %common.ret.op.i65 = phi ptr [ %t12.i67, %if141.i66 ], [ %t18.i64, %end136.i61 ]
  tail call void @zen_release(ptr %t0)
  %t67 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_30)
  %t68 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i65, ptr noundef nonnull dereferenceable(1) %t67)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i65)
  tail call void @_zen_string_free(ptr nonnull %t67)
  %t69.not = icmp eq i32 %t68, 0
  br i1 %t69.not, label %whileEnd662, label %whileBody661

whileBody661:                                     ; preds = %_zen_std_charAt.exit68
  %t71 = add nsw i32 %t56.084, 1
  %t61 = tail call i32 @strlen(ptr %t0)
  %t62 = icmp slt i32 %t71, %t61
  br i1 %t62, label %rhs663, label %whileEnd662

whileEnd662:                                      ; preds = %_zen_std_charAt.exit68, %whileBody661, %end658
  %t56.0.lcssa = phi i32 [ %t55, %end658 ], [ %t71, %whileBody661 ], [ %t56.084, %_zen_std_charAt.exit68 ]
  %t76 = tail call ptr @_zen_std_slice(ptr %t0, i32 %t55, i32 %t56.0.lcssa)
  %t79 = add i32 %t56.0.lcssa, 1
  %t83 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 %t79)
  tail call void @zen_retain(ptr %t0)
  %t3.i69 = tail call i32 @strlen(ptr %t0)
  %t7.i70 = icmp slt i32 %t83, 0
  %t10.i71 = icmp sge i32 %t83, %t3.i69
  %t5.i72 = select i1 %t7.i70, i1 true, i1 %t10.i71
  br i1 %t5.i72, label %if141.i78, label %end136.i73

if141.i78:                                        ; preds = %whileEnd662
  %t12.i79 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit80

end136.i73:                                       ; preds = %whileEnd662
  tail call void @_zen_str_check(ptr %t0, i32 %t83)
  %5 = zext nneg i32 %t83 to i64
  %t16.i74 = getelementptr i8, ptr %t0, i64 %5
  %t17.i75 = load i8, ptr %t16.i74, align 1
  %t18.i76 = tail call ptr @_zen_char_to_string(i8 %t17.i75)
  br label %_zen_std_charAt.exit80

_zen_std_charAt.exit80:                           ; preds = %if141.i78, %end136.i73
  %common.ret.op.i77 = phi ptr [ %t12.i79, %if141.i78 ], [ %t18.i76, %end136.i73 ]
  tail call void @zen_release(ptr %t0)
  %t88 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_20)
  %t89 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i77, ptr noundef nonnull dereferenceable(1) %t88)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i77)
  tail call void @_zen_string_free(ptr nonnull %t88)
  %t90.not = icmp eq i32 %t89, 0
  br i1 %t90.not, label %end667, label %if668

if668:                                            ; preds = %_zen_std_charAt.exit80
  tail call void @zen_release(ptr %t76)
  br label %whileEnd653

end667:                                           ; preds = %_zen_std_charAt.exit80
  %t93 = add i32 %t83, 1
  %t97 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 %t93)
  %t100 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t76, ptr noundef nonnull dereferenceable(1) %t1)
  %t101 = icmp eq i32 %t100, 0
  br i1 %t101, label %if670, label %end669

if670:                                            ; preds = %end667
  %t104 = tail call ptr @_zen_std__json_extractValue(ptr %t0, i32 %t97)
  tail call void @zen_release(ptr nonnull %t76)
  br label %common.ret

end669:                                           ; preds = %end667
  %t110 = tail call i32 @_zen_std__json_skipElement(ptr %t0, i32 %t97)
  tail call void @zen_release(ptr nonnull %t76)
  %t21 = tail call i32 @strlen(ptr %t0)
  %t22 = icmp slt i32 %t110, %t21
  br i1 %t22, label %whileBody652, label %whileEnd653

whileEnd653:                                      ; preds = %end669, %_zen_std_charAt.exit32, %_zen_std_charAt.exit56, %end649, %if668
  %t113 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_33)
  br label %common.ret
}

define i32 @_zen_std__json_parseInt(ptr %t0) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  %t54 = tail call i32 @strlen(ptr %t0)
  %t65 = icmp sgt i32 %t54, 0
  br i1 %t65, label %whileBody672, label %whileEnd673

whileBody672:                                     ; preds = %entry, %_zen_std_charAt.exit
  %t1.07 = phi i32 [ %t16, %_zen_std_charAt.exit ], [ 0, %entry ]
  %t2.06 = phi i32 [ %t19, %_zen_std_charAt.exit ], [ 0, %entry ]
  tail call void @zen_retain(ptr %t0)
  %t3.i = tail call i32 @strlen(ptr %t0)
  %t10.i.not = icmp slt i32 %t2.06, %t3.i
  br i1 %t10.i.not, label %end136.i, label %if141.i

if141.i:                                          ; preds = %whileBody672
  %t12.i = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit

end136.i:                                         ; preds = %whileBody672
  tail call void @_zen_str_check(ptr %t0, i32 %t2.06)
  %0 = zext nneg i32 %t2.06 to i64
  %t16.i = getelementptr i8, ptr %t0, i64 %0
  %t17.i = load i8, ptr %t16.i, align 1
  %t18.i = tail call ptr @_zen_char_to_string(i8 %t17.i)
  br label %_zen_std_charAt.exit

_zen_std_charAt.exit:                             ; preds = %if141.i, %end136.i
  %common.ret.op.i = phi ptr [ %t12.i, %if141.i ], [ %t18.i, %end136.i ]
  tail call void @zen_release(ptr %t0)
  %t11 = tail call i32 @_string_to_int_ascii(ptr %common.ret.op.i)
  tail call void @_zen_string_free(ptr %common.ret.op.i)
  %t14 = mul i32 %t1.07, 10
  %t12 = add i32 %t14, -48
  %t16 = add i32 %t12, %t11
  %t19 = add nuw nsw i32 %t2.06, 1
  %t5 = tail call i32 @strlen(ptr %t0)
  %t6 = icmp slt i32 %t19, %t5
  br i1 %t6, label %whileBody672, label %whileEnd673

whileEnd673:                                      ; preds = %_zen_std_charAt.exit, %entry
  %t1.0.lcssa = phi i32 [ 0, %entry ], [ %t16, %_zen_std_charAt.exit ]
  tail call void @zen_release(ptr %t0)
  ret i32 %t1.0.lcssa
}

define ptr @_zen_std_json(ptr %t0, ptr %t1) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  tail call void @zen_retain(ptr %t1)
  tail call void @zen_retain(ptr %t0)
  br label %whileCond674

whileCond674:                                     ; preds = %whileEnd690, %entry
  %t4.0 = phi i32 [ 0, %entry ], [ %t125, %whileEnd690 ]
  %t2.0 = phi ptr [ %t0, %entry ], [ %t2.2.lcssa, %whileEnd690 ]
  %t7 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_8)
  %t9 = tail call ptr @_zen_std_splitAt(ptr %t1, ptr %t7, i32 %t4.0)
  tail call void @_zen_string_free(ptr %t7)
  %t13 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t14 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t9, ptr noundef nonnull dereferenceable(1) %t13)
  tail call void @_zen_string_free(ptr nonnull %t13)
  %t15 = icmp eq i32 %t14, 0
  br i1 %t15, label %common.ret, label %whileCond679.preheader

whileCond679.preheader:                           ; preds = %whileCond674
  %t2044 = tail call i32 @strlen(ptr nonnull %t9)
  %t2145 = icmp sgt i32 %t2044, 0
  br i1 %t2145, label %whileBody680, label %whileEnd681

whileBody680:                                     ; preds = %whileCond679.preheader, %end682
  %t17.046 = phi i32 [ %t30, %end682 ], [ 0, %whileCond679.preheader ]
  tail call void @zen_retain(ptr nonnull %t9)
  %t3.i = tail call i32 @strlen(ptr nonnull %t9)
  %t10.i.not = icmp slt i32 %t17.046, %t3.i
  br i1 %t10.i.not, label %end136.i, label %if141.i

if141.i:                                          ; preds = %whileBody680
  %t12.i = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit

end136.i:                                         ; preds = %whileBody680
  tail call void @_zen_str_check(ptr nonnull %t9, i32 %t17.046)
  %0 = zext nneg i32 %t17.046 to i64
  %t16.i = getelementptr i8, ptr %t9, i64 %0
  %t17.i = load i8, ptr %t16.i, align 1
  %t18.i = tail call ptr @_zen_char_to_string(i8 %t17.i)
  br label %_zen_std_charAt.exit

_zen_std_charAt.exit:                             ; preds = %if141.i, %end136.i
  %common.ret.op.i = phi ptr [ %t12.i, %if141.i ], [ %t18.i, %end136.i ]
  tail call void @zen_release(ptr nonnull %t9)
  %t26 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_26)
  %t27 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i, ptr noundef nonnull dereferenceable(1) %t26)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i)
  tail call void @_zen_string_free(ptr nonnull %t26)
  %t28 = icmp eq i32 %t27, 0
  br i1 %t28, label %whileEnd681, label %end682

end682:                                           ; preds = %_zen_std_charAt.exit
  %t30 = add nuw nsw i32 %t17.046, 1
  %t20 = tail call i32 @strlen(ptr nonnull %t9)
  %t21 = icmp slt i32 %t30, %t20
  br i1 %t21, label %whileBody680, label %whileEnd681

whileEnd681:                                      ; preds = %end682, %_zen_std_charAt.exit, %whileCond679.preheader
  %t17.0.lcssa = phi i32 [ 0, %whileCond679.preheader ], [ %t17.046, %_zen_std_charAt.exit ], [ %t30, %end682 ]
  %t34 = tail call ptr @_zen_std_slice(ptr nonnull %t9, i32 0, i32 %t17.0.lcssa)
  %t39 = tail call i32 @strlen(ptr nonnull %t9)
  %t40 = tail call ptr @_zen_std_slice(ptr nonnull %t9, i32 %t17.0.lcssa, i32 %t39)
  %t44 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t45 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t34, ptr noundef nonnull dereferenceable(1) %t44)
  tail call void @_zen_string_free(ptr nonnull %t44)
  %t46.not = icmp eq i32 %t45, 0
  br i1 %t46.not, label %end684, label %if685

if685:                                            ; preds = %whileEnd681
  %t49 = tail call ptr @_zen_std__json_getKey(ptr %t2.0, ptr nonnull %t34)
  tail call void @zen_release(ptr %t2.0)
  %t53 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_33)
  %t54 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t49, ptr noundef nonnull dereferenceable(1) %t53)
  tail call void @_zen_string_free(ptr nonnull %t53)
  %t55 = icmp eq i32 %t54, 0
  br i1 %t55, label %if687, label %end684

common.ret.sink.split:                            ; preds = %if687, %if699
  %t9.lcssa.sink.ph = phi ptr [ %t49, %if687 ], [ %t104, %if699 ]
  %common.ret.op.ph = phi ptr [ %t57, %if687 ], [ %t112, %if699 ]
  tail call void @zen_release(ptr %t40)
  tail call void @zen_release(ptr nonnull %t34)
  tail call void @zen_release(ptr nonnull %t9)
  br label %common.ret

common.ret:                                       ; preds = %whileCond674, %common.ret.sink.split
  %t9.lcssa.sink = phi ptr [ %t9.lcssa.sink.ph, %common.ret.sink.split ], [ %t9, %whileCond674 ]
  %common.ret.op = phi ptr [ %common.ret.op.ph, %common.ret.sink.split ], [ %t2.0, %whileCond674 ]
  tail call void @zen_release(ptr nonnull %t9.lcssa.sink)
  tail call void @zen_release(ptr %t1)
  tail call void @zen_release(ptr %t0)
  ret ptr %common.ret.op

if687:                                            ; preds = %if685
  %t57 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_33)
  br label %common.ret.sink.split

end684:                                           ; preds = %if685, %whileEnd681
  %t2.1 = phi ptr [ %t49, %if685 ], [ %t2.0, %whileEnd681 ]
  %t6753 = tail call i32 @strlen(ptr %t40)
  %t6854 = icmp sgt i32 %t6753, 0
  br i1 %t6854, label %whileBody689, label %whileEnd690

whileBody689:                                     ; preds = %end684, %end698
  %t2.256 = phi ptr [ %t104, %end698 ], [ %t2.1, %end684 ]
  %t64.055 = phi i32 [ %t121, %end698 ], [ 0, %end684 ]
  tail call void @zen_retain(ptr %t40)
  %t3.i13 = tail call i32 @strlen(ptr %t40)
  %t7.i14 = icmp slt i32 %t64.055, 0
  %t10.i15 = icmp sge i32 %t64.055, %t3.i13
  %t5.i16 = select i1 %t7.i14, i1 true, i1 %t10.i15
  br i1 %t5.i16, label %if141.i22, label %end136.i17

if141.i22:                                        ; preds = %whileBody689
  %t12.i23 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit24

end136.i17:                                       ; preds = %whileBody689
  tail call void @_zen_str_check(ptr %t40, i32 %t64.055)
  %1 = zext nneg i32 %t64.055 to i64
  %t16.i18 = getelementptr i8, ptr %t40, i64 %1
  %t17.i19 = load i8, ptr %t16.i18, align 1
  %t18.i20 = tail call ptr @_zen_char_to_string(i8 %t17.i19)
  br label %_zen_std_charAt.exit24

_zen_std_charAt.exit24:                           ; preds = %if141.i22, %end136.i17
  %common.ret.op.i21 = phi ptr [ %t12.i23, %if141.i22 ], [ %t18.i20, %end136.i17 ]
  tail call void @zen_release(ptr %t40)
  %t73 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_26)
  %t74 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i21, ptr noundef nonnull dereferenceable(1) %t73)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i21)
  tail call void @_zen_string_free(ptr nonnull %t73)
  %t75.not = icmp eq i32 %t74, 0
  br i1 %t75.not, label %end691, label %whileEnd690

end691:                                           ; preds = %_zen_std_charAt.exit24
  %t78 = add nsw i32 %t64.055, 1
  %t8148 = tail call i32 @strlen(ptr %t40)
  %t8249 = icmp slt i32 %t78, %t8148
  br i1 %t8249, label %whileBody694, label %whileEnd695

whileBody694:                                     ; preds = %end691, %end696
  %t76.050 = phi i32 [ %t91, %end696 ], [ %t78, %end691 ]
  tail call void @zen_retain(ptr %t40)
  %t3.i25 = tail call i32 @strlen(ptr %t40)
  %t7.i26 = icmp slt i32 %t76.050, 0
  %t10.i27 = icmp sge i32 %t76.050, %t3.i25
  %t5.i28 = select i1 %t7.i26, i1 true, i1 %t10.i27
  br i1 %t5.i28, label %if141.i34, label %end136.i29

if141.i34:                                        ; preds = %whileBody694
  %t12.i35 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit36

end136.i29:                                       ; preds = %whileBody694
  tail call void @_zen_str_check(ptr %t40, i32 %t76.050)
  %2 = zext nneg i32 %t76.050 to i64
  %t16.i30 = getelementptr i8, ptr %t40, i64 %2
  %t17.i31 = load i8, ptr %t16.i30, align 1
  %t18.i32 = tail call ptr @_zen_char_to_string(i8 %t17.i31)
  br label %_zen_std_charAt.exit36

_zen_std_charAt.exit36:                           ; preds = %if141.i34, %end136.i29
  %common.ret.op.i33 = phi ptr [ %t12.i35, %if141.i34 ], [ %t18.i32, %end136.i29 ]
  tail call void @zen_release(ptr %t40)
  %t87 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_27)
  %t88 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i33, ptr noundef nonnull dereferenceable(1) %t87)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i33)
  tail call void @_zen_string_free(ptr nonnull %t87)
  %t89 = icmp eq i32 %t88, 0
  br i1 %t89, label %whileEnd695, label %end696

end696:                                           ; preds = %_zen_std_charAt.exit36
  %t91 = add nsw i32 %t76.050, 1
  %t81 = tail call i32 @strlen(ptr %t40)
  %t82 = icmp slt i32 %t91, %t81
  br i1 %t82, label %whileBody694, label %whileEnd695

whileEnd695:                                      ; preds = %end696, %_zen_std_charAt.exit36, %end691
  %t76.0.lcssa = phi i32 [ %t78, %end691 ], [ %t76.050, %_zen_std_charAt.exit36 ], [ %t91, %end696 ]
  %t97 = tail call ptr @_zen_std_slice(ptr %t40, i32 %t78, i32 %t76.0.lcssa)
  %t100 = tail call i32 @_zen_std__json_parseInt(ptr %t97)
  %t104 = tail call ptr @_zen_std__json_getArrayIndex(ptr %t2.256, i32 %t100)
  tail call void @zen_release(ptr %t2.256)
  %t108 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_33)
  %t109 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t104, ptr noundef nonnull dereferenceable(1) %t108)
  tail call void @_zen_string_free(ptr nonnull %t108)
  %t110 = icmp eq i32 %t109, 0
  br i1 %t110, label %if699, label %end698

if699:                                            ; preds = %whileEnd695
  %t112 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_33)
  tail call void @zen_release(ptr %t97)
  br label %common.ret.sink.split

end698:                                           ; preds = %whileEnd695
  %t121 = add i32 %t76.0.lcssa, 1
  tail call void @zen_release(ptr %t97)
  %t67 = tail call i32 @strlen(ptr %t40)
  %t68 = icmp slt i32 %t121, %t67
  br i1 %t68, label %whileBody689, label %whileEnd690

whileEnd690:                                      ; preds = %end698, %_zen_std_charAt.exit24, %end684
  %t2.2.lcssa = phi ptr [ %t2.1, %end684 ], [ %t2.256, %_zen_std_charAt.exit24 ], [ %t104, %end698 ]
  %t125 = add i32 %t4.0, 1
  tail call void @zen_release(ptr %t40)
  tail call void @zen_release(ptr nonnull %t34)
  tail call void @zen_release(ptr nonnull %t9)
  br label %whileCond674
}

define ptr @_zen_std_split(ptr %t0, ptr %t1) local_unnamed_addr {
entry:
  %t56 = alloca ptr, align 8
  %t80 = alloca ptr, align 8
  tail call void @zen_retain(ptr %t0)
  tail call void @zen_retain(ptr %t1)
  %t3 = tail call ptr @_zen_list_new(i64 8)
  tail call void @_zen_list_set_meta(ptr %t3, i32 1, i32 4)
  %t5 = tail call i32 @strlen(ptr %t0)
  %t8 = tail call i32 @strlen(ptr %t1)
  %t11 = icmp eq i32 %t8, 0
  br i1 %t11, label %if701, label %end700

common.ret:                                       ; preds = %whileEnd704, %if701
  ret ptr %t3

if701:                                            ; preds = %entry
  tail call void @zen_release(ptr %t1)
  tail call void @zen_release(ptr %t0)
  br label %common.ret

end700:                                           ; preds = %entry
  %t17 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t2116 = icmp sgt i32 %t5, 0
  br i1 %t2116, label %whileBody703.lr.ph, label %whileEnd704

whileBody703.lr.ph:                               ; preds = %end700
  %t27 = sub i32 %t5, %t8
  %t3113 = icmp sgt i32 %t8, 0
  br label %whileBody703

whileBody703:                                     ; preds = %whileBody703.lr.ph, %end713
  %t15.018 = phi ptr [ %t17, %whileBody703.lr.ph ], [ %t15.1, %end713 ]
  %t18.017 = phi i32 [ 0, %whileBody703.lr.ph ], [ %t18.1, %end713 ]
  %t28.not = icmp sgt i32 %t18.017, %t27
  br i1 %t28.not, label %else715, label %whileCond708.preheader

whileCond708.preheader:                           ; preds = %whileBody703
  br i1 %t3113, label %whileBody709, label %if714

whileBody709:                                     ; preds = %whileCond708.preheader, %whileBody709
  %t23.015 = phi i32 [ %t50, %whileBody709 ], [ 0, %whileCond708.preheader ]
  %t22.014 = phi i1 [ %spec.select, %whileBody709 ], [ true, %whileCond708.preheader ]
  %t35 = add i32 %t23.015, %t18.017
  call void @_zen_str_check(ptr %t0, i32 %t35)
  %0 = sext i32 %t35 to i64
  %t36 = getelementptr i8, ptr %t0, i64 %0
  %t37 = load i8, ptr %t36, align 1
  %t38 = call ptr @_zen_char_to_string(i8 %t37)
  call void @_zen_str_check(ptr %t1, i32 %t23.015)
  %1 = zext nneg i32 %t23.015 to i64
  %t42 = getelementptr i8, ptr %t1, i64 %1
  %t43 = load i8, ptr %t42, align 1
  %t44 = call ptr @_zen_char_to_string(i8 %t43)
  %t46 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t38, ptr noundef nonnull dereferenceable(1) %t44)
  call void @_zen_string_free(ptr nonnull %t38)
  call void @_zen_string_free(ptr nonnull %t44)
  %t47.not = icmp eq i32 %t46, 0
  %spec.select = select i1 %t47.not, i1 %t22.014, i1 false
  %t50 = add nuw nsw i32 %t23.015, 1
  %t31 = icmp slt i32 %t50, %t8
  br i1 %t31, label %whileBody709, label %end705

end705:                                           ; preds = %whileBody709
  br i1 %spec.select, label %if714, label %else715

if714:                                            ; preds = %whileCond708.preheader, %end705
  call void @zen_retain(ptr %t15.018)
  store ptr %t15.018, ptr %t56, align 8
  call void @_zen_list_push(ptr %t3, ptr nonnull %t56)
  %t58 = call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %end713

else715:                                          ; preds = %whileBody703, %end705
  call void @_zen_str_check(ptr %t0, i32 %t18.017)
  %2 = sext i32 %t18.017 to i64
  %t68 = getelementptr i8, ptr %t0, i64 %2
  %t69 = load i8, ptr %t68, align 1
  %t70 = call ptr @_zen_char_to_string(i8 %t69)
  %t72 = call ptr @_str_concat(ptr %t15.018, ptr %t70)
  call void @_zen_string_free(ptr %t70)
  br label %end713

end713:                                           ; preds = %else715, %if714
  %t8.pn = phi i32 [ %t8, %if714 ], [ 1, %else715 ]
  %t15.1 = phi ptr [ %t58, %if714 ], [ %t72, %else715 ]
  call void @zen_release(ptr %t15.018)
  %t18.1 = add i32 %t8.pn, %t18.017
  %t21 = icmp slt i32 %t18.1, %t5
  br i1 %t21, label %whileBody703, label %whileEnd704

whileEnd704:                                      ; preds = %end713, %end700
  %t15.0.lcssa = phi ptr [ %t17, %end700 ], [ %t15.1, %end713 ]
  call void @zen_retain(ptr %t15.0.lcssa)
  store ptr %t15.0.lcssa, ptr %t80, align 8
  call void @_zen_list_push(ptr %t3, ptr nonnull %t80)
  call void @zen_release(ptr %t15.0.lcssa)
  call void @zen_release(ptr %t1)
  call void @zen_release(ptr %t0)
  br label %common.ret
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.abs.i32(i32, i1 immarg) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #4

attributes #0 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) }
attributes #2 = { nofree norecurse nosync nounwind memory(none) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
