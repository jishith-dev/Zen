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

declare void @zen_retain(ptr) local_unnamed_addr

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare i32 @strcmp(ptr captures(none), ptr captures(none)) local_unnamed_addr #0

declare void @zen_release(ptr) local_unnamed_addr

declare void @_zen_string_free(ptr) local_unnamed_addr

declare ptr @_str_concat(ptr, ptr) local_unnamed_addr

declare ptr @_zen_char_to_string(i8) local_unnamed_addr

declare void @_zen_str_check(ptr, i32) local_unnamed_addr

declare ptr @_str_dup(ptr) local_unnamed_addr

declare i32 @strlen(ptr) local_unnamed_addr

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
  br i1 %t10, label %end54, label %if55

if55:                                             ; preds = %entry
  %t13 = fcmp ult double %t8, 5.000000e-01
  br i1 %t13, label %common.ret, label %if57

common.ret:                                       ; preds = %end54, %if55, %if59, %if57
  %common.ret.op = phi i32 [ %t15, %if57 ], [ %t20, %if59 ], [ %t2, %if55 ], [ %t2, %end54 ]
  ret i32 %common.ret.op

if57:                                             ; preds = %if55
  %t15 = add i32 %t2, 1
  br label %common.ret

end54:                                            ; preds = %entry
  %t18 = fcmp ugt double %t8, -5.000000e-01
  br i1 %t18, label %common.ret, label %if59

if59:                                             ; preds = %end54
  %t20 = add i32 %t2, -1
  br label %common.ret
}

; Function Attrs: nofree norecurse nosync nounwind memory(none)
define double @_zen_std_toFixed(double %t0, i32 %t1) local_unnamed_addr #2 {
entry:
  %t3 = icmp slt i32 %t1, 0
  br i1 %t3, label %common.ret, label %end60

common.ret:                                       ; preds = %entry, %_zen_std_round.exit
  %common.ret.op = phi double [ %t18, %_zen_std_round.exit ], [ %t0, %entry ]
  ret double %common.ret.op

end60:                                            ; preds = %entry
  %t3.i = icmp eq i32 %t1, 0
  br i1 %t3.i, label %_zen_std_pow.exit, label %whileBody29.lr.ph.i

whileBody29.lr.ph.i:                              ; preds = %end60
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

_zen_std_pow.exit:                                ; preds = %whileCond28.i, %whileBody29.i, %end60
  %common.ret.op.i = phi double [ 1.000000e+00, %end60 ], [ %t31.i, %whileCond28.i ], [ %t34.i, %whileBody29.i ]
  %t11 = fmul double %t0, %common.ret.op.i
  %t2.i = fptosi double %t11 to i32
  %t7.i = sitofp i32 %t2.i to double
  %t8.i = fsub double %t11, %t7.i
  %t10.i = fcmp ult double %t11, 0.000000e+00
  br i1 %t10.i, label %end54.i, label %if55.i

if55.i:                                           ; preds = %_zen_std_pow.exit
  %t13.i = fcmp ult double %t8.i, 5.000000e-01
  br i1 %t13.i, label %_zen_std_round.exit, label %if57.i

if57.i:                                           ; preds = %if55.i
  %t15.i = add i32 %t2.i, 1
  br label %_zen_std_round.exit

end54.i:                                          ; preds = %_zen_std_pow.exit
  %t18.i3 = fcmp ugt double %t8.i, -5.000000e-01
  br i1 %t18.i3, label %_zen_std_round.exit, label %if59.i

if59.i:                                           ; preds = %end54.i
  %t20.i = add i32 %t2.i, -1
  br label %_zen_std_round.exit

_zen_std_round.exit:                              ; preds = %if55.i, %if57.i, %end54.i, %if59.i
  %common.ret.op.i2 = phi i32 [ %t15.i, %if57.i ], [ %t20.i, %if59.i ], [ %t2.i, %if55.i ], [ %t2.i, %end54.i ]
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
  br i1 %t7.not7, label %whileEnd68, label %whileBody67.preheader

whileBody67.preheader:                            ; preds = %entry
  %common.ret.op.i6 = tail call range(i32 0, -2147483647) i32 @llvm.abs.i32(i32 %t1, i1 false)
  br label %whileBody67

whileBody67:                                      ; preds = %whileBody67.preheader, %whileBody67
  %b.addr.09 = phi i32 [ %t12, %whileBody67 ], [ %common.ret.op.i6, %whileBody67.preheader ]
  %a.addr.08 = phi i32 [ %b.addr.09, %whileBody67 ], [ %common.ret.op.i, %whileBody67.preheader ]
  %t12 = srem i32 %a.addr.08, %b.addr.09
  %t7.not = icmp eq i32 %t12, 0
  br i1 %t7.not, label %whileEnd68, label %whileBody67

whileEnd68:                                       ; preds = %whileBody67, %entry
  %a.addr.0.lcssa = phi i32 [ %common.ret.op.i, %entry ], [ %b.addr.09, %whileBody67 ]
  ret i32 %a.addr.0.lcssa
}

; Function Attrs: nofree norecurse nosync nounwind memory(none)
define range(i32 0, -2147483647) i32 @_zen_std_lcm(i32 %t0, i32 %t1) local_unnamed_addr #2 {
entry:
  %t4 = icmp eq i32 %t0, 0
  %t6 = icmp eq i32 %t1, 0
  %t2 = select i1 %t4, i1 true, i1 %t6
  br i1 %t2, label %common.ret, label %whileBody67.preheader.i

common.ret:                                       ; preds = %entry, %_zen_std_gcd.exit
  %common.ret.op = phi i32 [ %common.ret.op.i, %_zen_std_gcd.exit ], [ 0, %entry ]
  ret i32 %common.ret.op

whileBody67.preheader.i:                          ; preds = %entry
  %common.ret.op.i.i = tail call range(i32 0, -2147483647) i32 @llvm.abs.i32(i32 %t0, i1 false)
  %common.ret.op.i6.i = tail call range(i32 0, -2147483647) i32 @llvm.abs.i32(i32 %t1, i1 false)
  br label %whileBody67.i

whileBody67.i:                                    ; preds = %whileBody67.i, %whileBody67.preheader.i
  %b.addr.09.i = phi i32 [ %t12.i, %whileBody67.i ], [ %common.ret.op.i6.i, %whileBody67.preheader.i ]
  %a.addr.08.i = phi i32 [ %b.addr.09.i, %whileBody67.i ], [ %common.ret.op.i.i, %whileBody67.preheader.i ]
  %t12.i = srem i32 %a.addr.08.i, %b.addr.09.i
  %t7.not.i = icmp eq i32 %t12.i, 0
  br i1 %t7.not.i, label %_zen_std_gcd.exit, label %whileBody67.i

_zen_std_gcd.exit:                                ; preds = %whileBody67.i
  %t11 = sdiv i32 %t0, %b.addr.09.i
  %t13 = mul i32 %t11, %t1
  %common.ret.op.i = tail call range(i32 0, -2147483647) i32 @llvm.abs.i32(i32 %t13, i1 false)
  br label %common.ret
}

; Function Attrs: nofree norecurse nosync nounwind memory(none)
define double @_zen_std_factorial(i32 %t0) local_unnamed_addr #2 {
entry:
  %t2 = icmp slt i32 %t0, 0
  br i1 %t2, label %common.ret, label %end74

common.ret:                                       ; preds = %whileBody79, %end74, %entry
  %common.ret.op = phi double [ -1.000000e+00, %entry ], [ 1.000000e+00, %end74 ], [ %t13, %whileBody79 ]
  ret double %common.ret.op

end74:                                            ; preds = %entry
  %t9.not5 = icmp eq i32 %t0, 0
  br i1 %t9.not5, label %common.ret, label %whileBody79

whileBody79:                                      ; preds = %end74, %whileBody79
  %t5.07 = phi double [ %t13, %whileBody79 ], [ 1.000000e+00, %end74 ]
  %t6.06 = phi i32 [ %t16, %whileBody79 ], [ 1, %end74 ]
  %t12 = sitofp i32 %t6.06 to double
  %t13 = fmul double %t5.07, %t12
  %t16 = add i32 %t6.06, 1
  %t9.not = icmp sgt i32 %t16, %t0
  br i1 %t9.not, label %common.ret, label %whileBody79
}

; Function Attrs: nofree norecurse nosync nounwind memory(none)
define noundef i1 @_zen_std_isPrime(i32 %t0) local_unnamed_addr #2 {
entry:
  %t2 = icmp slt i32 %t0, 2
  br i1 %t2, label %common.ret, label %end81

common.ret:                                       ; preds = %_zen_std_sqrt.exit, %whileBody88, %end83, %end81, %entry
  %common.ret.op = phi i1 [ false, %entry ], [ true, %end81 ], [ false, %end83 ], [ %t12, %whileBody88 ], [ %t12, %_zen_std_sqrt.exit ]
  ret i1 %common.ret.op

end81:                                            ; preds = %entry
  %t4 = icmp eq i32 %t0, 2
  br i1 %t4, label %common.ret, label %end83

end83:                                            ; preds = %end81
  %0 = and i32 %t0, 1
  %t3.i = icmp eq i32 %0, 0
  br i1 %t3.i, label %common.ret, label %whileCond87.preheader

whileCond87.preheader:                            ; preds = %end83
  %t10 = uitofp nneg i32 %t0 to double
  br label %whileCond87

whileCond87:                                      ; preds = %whileBody88, %whileCond87.preheader
  %t7.0 = phi i32 [ %t19, %whileBody88 ], [ 3, %whileCond87.preheader ]
  br label %loopBody40.i

loopBody40.i:                                     ; preds = %whileCond87, %loopBody40.i
  %t7.03.i = phi double [ %t10, %whileCond87 ], [ %t18.i, %loopBody40.i ]
  %t10.02.i = phi i32 [ 0, %whileCond87 ], [ %t27.i, %loopBody40.i ]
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
  br i1 %t12, label %common.ret, label %whileBody88

whileBody88:                                      ; preds = %_zen_std_sqrt.exit
  %t16 = srem i32 %t0, %t7.0
  %t17 = icmp eq i32 %t16, 0
  %t19 = add i32 %t7.0, 2
  br i1 %t17, label %common.ret, label %whileCond87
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
  br i1 %t5, label %common.ret, label %end92

common.ret:                                       ; preds = %entry, %end92
  %common.ret.op = phi double [ %t12, %end92 ], [ 0.000000e+00, %entry ]
  ret double %common.ret.op

end92:                                            ; preds = %entry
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
  %t2 = tail call i32 @strlen(ptr %t0)
  %t6 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t7.03 = add i32 %t2, -1
  %t114 = icmp sgt i32 %t7.03, -1
  br i1 %t114, label %whileBody98, label %whileEnd99

whileBody98:                                      ; preds = %entry, %whileBody98
  %t7.06 = phi i32 [ %t7.0, %whileBody98 ], [ %t7.03, %entry ]
  %t4.05 = phi ptr [ %t19, %whileBody98 ], [ %t6, %entry ]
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
  br i1 %t11.not, label %whileEnd99, label %whileBody98

whileEnd99:                                       ; preds = %whileBody98, %entry
  %t4.0.lcssa = phi ptr [ %t6, %entry ], [ %t19, %whileBody98 ]
  ret ptr %t4.0.lcssa
}

define i32 @_zen_std_indexOf(ptr %t0, ptr %t1) local_unnamed_addr {
entry:
  %t3 = tail call i32 @strlen(ptr %t0)
  %t6 = tail call i32 @strlen(ptr %t1)
  %t9 = icmp eq i32 %t6, 0
  br i1 %t9, label %common.ret, label %whileCond102.preheader

whileCond102.preheader:                           ; preds = %entry
  %t14 = sub i32 %t3, %t6
  %t15.not12 = icmp slt i32 %t14, 0
  br i1 %t15.not12, label %common.ret, label %whileCond105.preheader.lr.ph

whileCond105.preheader.lr.ph:                     ; preds = %whileCond102.preheader
  %t209 = icmp sgt i32 %t6, 0
  br label %whileCond105.preheader

common.ret:                                       ; preds = %whileCond105.preheader, %end110, %whileEnd107, %whileCond102.preheader, %entry
  %common.ret.op = phi i32 [ 0, %entry ], [ -1, %whileCond102.preheader ], [ -1, %end110 ], [ %t10.013, %whileEnd107 ], [ 0, %whileCond105.preheader ]
  ret i32 %common.ret.op

whileCond105.preheader:                           ; preds = %whileCond105.preheader.lr.ph, %end110
  %t10.013 = phi i32 [ 0, %whileCond105.preheader.lr.ph ], [ %t44, %end110 ]
  br i1 %t209, label %whileBody106, label %common.ret

whileBody106:                                     ; preds = %whileCond105.preheader, %whileBody106
  %t16.011 = phi i1 [ %spec.select, %whileBody106 ], [ true, %whileCond105.preheader ]
  %t17.010 = phi i32 [ %t39, %whileBody106 ], [ 0, %whileCond105.preheader ]
  %t24 = add i32 %t17.010, %t10.013
  tail call void @_zen_str_check(ptr %t0, i32 %t24)
  %0 = sext i32 %t24 to i64
  %t25 = getelementptr i8, ptr %t0, i64 %0
  %t26 = load i8, ptr %t25, align 1
  %t27 = tail call ptr @_zen_char_to_string(i8 %t26)
  tail call void @_zen_str_check(ptr %t1, i32 %t17.010)
  %1 = zext nneg i32 %t17.010 to i64
  %t31 = getelementptr i8, ptr %t1, i64 %1
  %t32 = load i8, ptr %t31, align 1
  %t33 = tail call ptr @_zen_char_to_string(i8 %t32)
  %t35 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t27, ptr noundef nonnull dereferenceable(1) %t33)
  tail call void @_zen_string_free(ptr nonnull %t27)
  tail call void @_zen_string_free(ptr nonnull %t33)
  %t36.not = icmp eq i32 %t35, 0
  %spec.select = select i1 %t36.not, i1 %t16.011, i1 false
  %t39 = add nuw nsw i32 %t17.010, 1
  %t20 = icmp slt i32 %t39, %t6
  br i1 %t20, label %whileBody106, label %whileEnd107

whileEnd107:                                      ; preds = %whileBody106
  br i1 %spec.select, label %common.ret, label %end110

end110:                                           ; preds = %whileEnd107
  %t44 = add i32 %t10.013, 1
  %t15.not = icmp sgt i32 %t44, %t14
  br i1 %t15.not, label %common.ret, label %whileCond105.preheader
}

define i32 @_zen_std_lastIndexOf(ptr %t0, ptr %t1) local_unnamed_addr {
entry:
  %t3 = tail call i32 @strlen(ptr %t0)
  %t6 = tail call i32 @strlen(ptr %t1)
  %t9 = icmp eq i32 %t6, 0
  br i1 %t9, label %common.ret, label %end112

common.ret:                                       ; preds = %whileCond117.preheader, %end122, %whileEnd119, %end112, %entry
  %common.ret.op = phi i32 [ %t3, %entry ], [ -1, %end112 ], [ -1, %end122 ], [ %t11.014, %whileEnd119 ], [ %t14, %whileCond117.preheader ]
  ret i32 %common.ret.op

end112:                                           ; preds = %entry
  %t14 = sub i32 %t3, %t6
  %t1613 = icmp sgt i32 %t14, -1
  br i1 %t1613, label %whileCond117.preheader.lr.ph, label %common.ret

whileCond117.preheader.lr.ph:                     ; preds = %end112
  %t2110 = icmp sgt i32 %t6, 0
  br label %whileCond117.preheader

whileCond117.preheader:                           ; preds = %whileCond117.preheader.lr.ph, %end122
  %t11.014 = phi i32 [ %t14, %whileCond117.preheader.lr.ph ], [ %t45, %end122 ]
  br i1 %t2110, label %whileBody118, label %common.ret

whileBody118:                                     ; preds = %whileCond117.preheader, %whileBody118
  %t17.012 = phi i1 [ %spec.select, %whileBody118 ], [ true, %whileCond117.preheader ]
  %t18.011 = phi i32 [ %t40, %whileBody118 ], [ 0, %whileCond117.preheader ]
  %t25 = add nuw i32 %t18.011, %t11.014
  tail call void @_zen_str_check(ptr %t0, i32 %t25)
  %0 = sext i32 %t25 to i64
  %t26 = getelementptr i8, ptr %t0, i64 %0
  %t27 = load i8, ptr %t26, align 1
  %t28 = tail call ptr @_zen_char_to_string(i8 %t27)
  tail call void @_zen_str_check(ptr %t1, i32 %t18.011)
  %1 = zext nneg i32 %t18.011 to i64
  %t32 = getelementptr i8, ptr %t1, i64 %1
  %t33 = load i8, ptr %t32, align 1
  %t34 = tail call ptr @_zen_char_to_string(i8 %t33)
  %t36 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t28, ptr noundef nonnull dereferenceable(1) %t34)
  tail call void @_zen_string_free(ptr nonnull %t28)
  tail call void @_zen_string_free(ptr nonnull %t34)
  %t37.not = icmp eq i32 %t36, 0
  %spec.select = select i1 %t37.not, i1 %t17.012, i1 false
  %t40 = add nuw nsw i32 %t18.011, 1
  %t21 = icmp slt i32 %t40, %t6
  br i1 %t21, label %whileBody118, label %whileEnd119

whileEnd119:                                      ; preds = %whileBody118
  br i1 %spec.select, label %common.ret, label %end122

end122:                                           ; preds = %whileEnd119
  %t45 = add nsw i32 %t11.014, -1
  %t16 = icmp sgt i32 %t11.014, 0
  br i1 %t16, label %whileCond117.preheader, label %common.ret
}

define ptr @_zen_std_slice(ptr %t0, i32 %t1, i32 %t2) local_unnamed_addr {
entry:
  %t4 = tail call i32 @strlen(ptr %t0)
  %spec.store.select = tail call i32 @llvm.smax.i32(i32 %t1, i32 0)
  %spec.select = tail call i32 @llvm.smin.i32(i32 %t2, i32 %t4)
  %t16 = icmp sle i32 %spec.store.select, %spec.select
  %t18 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t268 = icmp samesign ult i32 %spec.store.select, %spec.select
  %or.cond = select i1 %t16, i1 %t268, i1 false
  br i1 %or.cond, label %whileBody131, label %common.ret

common.ret:                                       ; preds = %whileBody131, %entry
  %common.ret.op = phi ptr [ %t18, %entry ], [ %t34, %whileBody131 ]
  ret ptr %common.ret.op

whileBody131:                                     ; preds = %entry, %whileBody131
  %t19.010 = phi ptr [ %t34, %whileBody131 ], [ %t18, %entry ]
  %t22.09 = phi i32 [ %t38, %whileBody131 ], [ %spec.store.select, %entry ]
  tail call void @_zen_str_check(ptr %t0, i32 %t22.09)
  %0 = zext nneg i32 %t22.09 to i64
  %t30 = getelementptr i8, ptr %t0, i64 %0
  %t31 = load i8, ptr %t30, align 1
  %t32 = tail call ptr @_zen_char_to_string(i8 %t31)
  %t34 = tail call ptr @_str_concat(ptr %t19.010, ptr %t32)
  tail call void @_zen_string_free(ptr %t32)
  tail call void @zen_release(ptr %t19.010)
  %t38 = add nuw nsw i32 %t22.09, 1
  %t26 = icmp slt i32 %t38, %spec.select
  br i1 %t26, label %whileBody131, label %common.ret
}

define ptr @_zen_std_charAt(ptr %t0, i32 %t1) local_unnamed_addr {
entry:
  %t3 = tail call i32 @strlen(ptr %t0)
  %t7 = icmp slt i32 %t1, 0
  %t10 = icmp sge i32 %t1, %t3
  %t5 = select i1 %t7, i1 true, i1 %t10
  br i1 %t5, label %if137, label %end133

common.ret:                                       ; preds = %end133, %if137
  %common.ret.op = phi ptr [ %t12, %if137 ], [ %t17, %end133 ]
  ret ptr %common.ret.op

if137:                                            ; preds = %entry
  %t12 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %common.ret

end133:                                           ; preds = %entry
  tail call void @_zen_str_check(ptr %t0, i32 %t1)
  %0 = zext nneg i32 %t1 to i64
  %t15 = getelementptr i8, ptr %t0, i64 %0
  %t16 = load i8, ptr %t15, align 1
  %t17 = tail call ptr @_zen_char_to_string(i8 %t16)
  br label %common.ret
}

define ptr @_zen_std_replace(ptr %t0, ptr %t1, ptr %t2) local_unnamed_addr {
entry:
  %t4 = tail call i32 @strlen(ptr %t0)
  %t7 = tail call i32 @strlen(ptr %t1)
  %t10 = icmp eq i32 %t7, 0
  br i1 %t10, label %common.ret.sink.split, label %whileCond140.preheader

whileCond140.preheader:                           ; preds = %entry
  %t16 = sub i32 %t4, %t7
  %t17.not21 = icmp slt i32 %t16, 0
  br i1 %t17.not21, label %common.ret.sink.split, label %whileCond143.preheader.lr.ph

whileCond143.preheader.lr.ph:                     ; preds = %whileCond140.preheader
  %t2218 = icmp sgt i32 %t7, 0
  br label %whileCond143.preheader

common.ret.sink.split:                            ; preds = %end148, %whileCond140.preheader, %entry
  tail call void @zen_retain(ptr %t0)
  br label %common.ret

common.ret:                                       ; preds = %whileBody154, %common.ret.sink.split, %whileEnd152
  %common.ret.op = phi ptr [ %t66, %whileEnd152 ], [ %t0, %common.ret.sink.split ], [ %t86, %whileBody154 ]
  ret ptr %common.ret.op

whileCond143.preheader:                           ; preds = %whileCond143.preheader.lr.ph, %end148
  %t12.022 = phi i32 [ 0, %whileCond143.preheader.lr.ph ], [ %t94, %end148 ]
  br i1 %t2218, label %whileBody144, label %if149.thread

if149.thread:                                     ; preds = %whileCond143.preheader
  %t4633 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %whileEnd152

whileBody144:                                     ; preds = %whileCond143.preheader, %whileBody144
  %t18.020 = phi i1 [ %spec.select, %whileBody144 ], [ true, %whileCond143.preheader ]
  %t19.019 = phi i32 [ %t41, %whileBody144 ], [ 0, %whileCond143.preheader ]
  %t26 = add i32 %t19.019, %t12.022
  tail call void @_zen_str_check(ptr %t0, i32 %t26)
  %0 = sext i32 %t26 to i64
  %t27 = getelementptr i8, ptr %t0, i64 %0
  %t28 = load i8, ptr %t27, align 1
  %t29 = tail call ptr @_zen_char_to_string(i8 %t28)
  tail call void @_zen_str_check(ptr %t1, i32 %t19.019)
  %1 = zext nneg i32 %t19.019 to i64
  %t33 = getelementptr i8, ptr %t1, i64 %1
  %t34 = load i8, ptr %t33, align 1
  %t35 = tail call ptr @_zen_char_to_string(i8 %t34)
  %t37 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t29, ptr noundef nonnull dereferenceable(1) %t35)
  tail call void @_zen_string_free(ptr nonnull %t29)
  tail call void @_zen_string_free(ptr nonnull %t35)
  %t38.not = icmp eq i32 %t37, 0
  %spec.select = select i1 %t38.not, i1 %t18.020, i1 false
  %t41 = add nuw nsw i32 %t19.019, 1
  %t22 = icmp slt i32 %t41, %t7
  br i1 %t22, label %whileBody144, label %whileEnd145

whileEnd145:                                      ; preds = %whileBody144
  br i1 %spec.select, label %if149, label %end148

if149:                                            ; preds = %whileEnd145
  %t46 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t5023 = icmp sgt i32 %t12.022, 0
  br i1 %t5023, label %whileBody151, label %whileEnd152

whileBody151:                                     ; preds = %if149, %whileBody151
  %t44.025 = phi ptr [ %t58, %whileBody151 ], [ %t46, %if149 ]
  %t47.024 = phi i32 [ %t62, %whileBody151 ], [ 0, %if149 ]
  tail call void @_zen_str_check(ptr nonnull %t0, i32 %t47.024)
  %2 = zext nneg i32 %t47.024 to i64
  %t54 = getelementptr i8, ptr %t0, i64 %2
  %t55 = load i8, ptr %t54, align 1
  %t56 = tail call ptr @_zen_char_to_string(i8 %t55)
  %t58 = tail call ptr @_str_concat(ptr %t44.025, ptr %t56)
  tail call void @_zen_string_free(ptr %t56)
  tail call void @zen_release(ptr %t44.025)
  %t62 = add nuw nsw i32 %t47.024, 1
  %t50 = icmp slt i32 %t62, %t12.022
  br i1 %t50, label %whileBody151, label %whileEnd152

whileEnd152:                                      ; preds = %whileBody151, %if149.thread, %if149
  %t12.022.lcssa35 = phi i32 [ %t12.022, %if149 ], [ 0, %if149.thread ], [ %t12.022, %whileBody151 ]
  %t44.0.lcssa = phi ptr [ %t46, %if149 ], [ %t4633, %if149.thread ], [ %t58, %whileBody151 ]
  %t66 = tail call ptr @_str_concat(ptr %t44.0.lcssa, ptr %t2)
  tail call void @zen_release(ptr %t44.0.lcssa)
  %t70 = tail call i32 @strlen(ptr %t2)
  %t74 = add i32 %t12.022.lcssa35, %t7
  %t7827 = icmp slt i32 %t74, %t4
  br i1 %t7827, label %whileBody154, label %common.ret

whileBody154:                                     ; preds = %whileEnd152, %whileBody154
  %t44.129 = phi ptr [ %t86, %whileBody154 ], [ %t66, %whileEnd152 ]
  %t47.128 = phi i32 [ %t90, %whileBody154 ], [ %t74, %whileEnd152 ]
  tail call void @_zen_str_check(ptr %t0, i32 %t47.128)
  %3 = sext i32 %t47.128 to i64
  %t82 = getelementptr i8, ptr %t0, i64 %3
  %t83 = load i8, ptr %t82, align 1
  %t84 = tail call ptr @_zen_char_to_string(i8 %t83)
  %t86 = tail call ptr @_str_concat(ptr %t44.129, ptr %t84)
  tail call void @_zen_string_free(ptr %t84)
  tail call void @zen_release(ptr %t44.129)
  %t90 = add nsw i32 %t47.128, 1
  %t78 = icmp slt i32 %t90, %t4
  br i1 %t78, label %whileBody154, label %common.ret

end148:                                           ; preds = %whileEnd145
  %t94 = add i32 %t12.022, 1
  %t17.not = icmp sgt i32 %t94, %t16
  br i1 %t17.not, label %common.ret.sink.split, label %whileCond143.preheader
}

define ptr @_zen_std_replaceAll(ptr %t0, ptr %t1, ptr %t2) local_unnamed_addr {
entry:
  %t4 = tail call i32 @strlen(ptr %t0)
  %t7 = tail call i32 @strlen(ptr %t1)
  %t10 = icmp eq i32 %t7, 0
  br i1 %t10, label %if157, label %end156

common.ret:                                       ; preds = %end169, %end156, %if157
  %common.ret.op = phi ptr [ %t0, %if157 ], [ %t14, %end156 ], [ %t12.1, %end169 ]
  ret ptr %common.ret.op

if157:                                            ; preds = %entry
  tail call void @zen_retain(ptr %t0)
  br label %common.ret

end156:                                           ; preds = %entry
  %t14 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t1816 = icmp sgt i32 %t4, 0
  br i1 %t1816, label %whileBody159.lr.ph, label %common.ret

whileBody159.lr.ph:                               ; preds = %end156
  %t24 = sub i32 %t4, %t7
  %t2813 = icmp sgt i32 %t7, 0
  br label %whileBody159

whileBody159:                                     ; preds = %whileBody159.lr.ph, %end169
  %t12.018 = phi ptr [ %t14, %whileBody159.lr.ph ], [ %t12.1, %end169 ]
  %t15.017 = phi i32 [ 0, %whileBody159.lr.ph ], [ %t15.1, %end169 ]
  %t25.not = icmp sgt i32 %t15.017, %t24
  br i1 %t25.not, label %else171, label %whileCond164.preheader

whileCond164.preheader:                           ; preds = %whileBody159
  br i1 %t2813, label %whileBody165, label %if170

whileBody165:                                     ; preds = %whileCond164.preheader, %whileBody165
  %t19.015 = phi i1 [ %spec.select, %whileBody165 ], [ true, %whileCond164.preheader ]
  %t20.014 = phi i32 [ %t47, %whileBody165 ], [ 0, %whileCond164.preheader ]
  %t32 = add i32 %t20.014, %t15.017
  tail call void @_zen_str_check(ptr %t0, i32 %t32)
  %0 = sext i32 %t32 to i64
  %t33 = getelementptr i8, ptr %t0, i64 %0
  %t34 = load i8, ptr %t33, align 1
  %t35 = tail call ptr @_zen_char_to_string(i8 %t34)
  tail call void @_zen_str_check(ptr %t1, i32 %t20.014)
  %1 = zext nneg i32 %t20.014 to i64
  %t39 = getelementptr i8, ptr %t1, i64 %1
  %t40 = load i8, ptr %t39, align 1
  %t41 = tail call ptr @_zen_char_to_string(i8 %t40)
  %t43 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t35, ptr noundef nonnull dereferenceable(1) %t41)
  tail call void @_zen_string_free(ptr nonnull %t35)
  tail call void @_zen_string_free(ptr nonnull %t41)
  %t44.not = icmp eq i32 %t43, 0
  %spec.select = select i1 %t44.not, i1 %t19.015, i1 false
  %t47 = add nuw nsw i32 %t20.014, 1
  %t28 = icmp slt i32 %t47, %t7
  br i1 %t28, label %whileBody165, label %end161

end161:                                           ; preds = %whileBody165
  br i1 %spec.select, label %if170, label %else171

if170:                                            ; preds = %whileCond164.preheader, %end161
  %t53 = tail call ptr @_str_concat(ptr %t12.018, ptr %t2)
  br label %end169

else171:                                          ; preds = %whileBody159, %end161
  tail call void @_zen_str_check(ptr %t0, i32 %t15.017)
  %2 = sext i32 %t15.017 to i64
  %t63 = getelementptr i8, ptr %t0, i64 %2
  %t64 = load i8, ptr %t63, align 1
  %t65 = tail call ptr @_zen_char_to_string(i8 %t64)
  %t67 = tail call ptr @_str_concat(ptr %t12.018, ptr %t65)
  tail call void @_zen_string_free(ptr %t65)
  br label %end169

end169:                                           ; preds = %else171, %if170
  %t7.pn = phi i32 [ %t7, %if170 ], [ 1, %else171 ]
  %t12.1 = phi ptr [ %t53, %if170 ], [ %t67, %else171 ]
  tail call void @zen_release(ptr %t12.018)
  %t15.1 = add i32 %t7.pn, %t15.017
  %t18 = icmp slt i32 %t15.1, %t4
  br i1 %t18, label %whileBody159, label %common.ret
}

define noundef i1 @_zen_std_contains(ptr %t0, ptr %t1) local_unnamed_addr {
entry:
  %t3 = tail call i32 @strlen(ptr %t0)
  %t6 = tail call i32 @strlen(ptr %t1)
  %t9 = icmp eq i32 %t6, 0
  br i1 %t9, label %common.ret, label %whileCond174.preheader

whileCond174.preheader:                           ; preds = %entry
  %t14 = sub i32 %t3, %t6
  %t15.not11 = icmp slt i32 %t14, 0
  br i1 %t15.not11, label %common.ret, label %whileCond177.preheader.lr.ph

whileCond177.preheader.lr.ph:                     ; preds = %whileCond174.preheader
  %t208 = icmp sgt i32 %t6, 0
  br label %whileCond177.preheader

common.ret:                                       ; preds = %whileCond177.preheader, %whileEnd179, %whileCond174, %whileCond174.preheader, %entry
  %common.ret.op = phi i1 [ true, %entry ], [ false, %whileCond174.preheader ], [ true, %whileCond177.preheader ], [ true, %whileEnd179 ], [ false, %whileCond174 ]
  ret i1 %common.ret.op

whileCond174:                                     ; preds = %whileEnd179
  %t43 = add i32 %t10.012, 1
  %t15.not = icmp sgt i32 %t43, %t14
  br i1 %t15.not, label %common.ret, label %whileCond177.preheader

whileCond177.preheader:                           ; preds = %whileCond177.preheader.lr.ph, %whileCond174
  %t10.012 = phi i32 [ 0, %whileCond177.preheader.lr.ph ], [ %t43, %whileCond174 ]
  br i1 %t208, label %whileBody178, label %common.ret

whileBody178:                                     ; preds = %whileCond177.preheader, %whileBody178
  %t16.010 = phi i1 [ %spec.select, %whileBody178 ], [ true, %whileCond177.preheader ]
  %t17.09 = phi i32 [ %t39, %whileBody178 ], [ 0, %whileCond177.preheader ]
  %t24 = add i32 %t17.09, %t10.012
  tail call void @_zen_str_check(ptr %t0, i32 %t24)
  %0 = sext i32 %t24 to i64
  %t25 = getelementptr i8, ptr %t0, i64 %0
  %t26 = load i8, ptr %t25, align 1
  %t27 = tail call ptr @_zen_char_to_string(i8 %t26)
  tail call void @_zen_str_check(ptr %t1, i32 %t17.09)
  %1 = zext nneg i32 %t17.09 to i64
  %t31 = getelementptr i8, ptr %t1, i64 %1
  %t32 = load i8, ptr %t31, align 1
  %t33 = tail call ptr @_zen_char_to_string(i8 %t32)
  %t35 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t27, ptr noundef nonnull dereferenceable(1) %t33)
  tail call void @_zen_string_free(ptr nonnull %t27)
  tail call void @_zen_string_free(ptr nonnull %t33)
  %t36.not = icmp eq i32 %t35, 0
  %spec.select = select i1 %t36.not, i1 %t16.010, i1 false
  %t39 = add nuw nsw i32 %t17.09, 1
  %t20 = icmp slt i32 %t39, %t6
  br i1 %t20, label %whileBody178, label %whileEnd179

whileEnd179:                                      ; preds = %whileBody178
  br i1 %spec.select, label %common.ret, label %whileCond174
}

define ptr @_zen_std_upperCase(ptr %t0) local_unnamed_addr {
entry:
  %t2 = tail call i32 @strlen(ptr %t0)
  %t6 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t105 = icmp sgt i32 %t2, 0
  br i1 %t105, label %whileBody185, label %whileEnd186

whileBody185:                                     ; preds = %entry, %end187
  %t4.07 = phi ptr [ %t4.1, %end187 ], [ %t6, %entry ]
  %t7.06 = phi i32 [ %t48, %end187 ], [ 0, %entry ]
  tail call void @_zen_str_check(ptr %t0, i32 %t7.06)
  %0 = zext nneg i32 %t7.06 to i64
  %t14 = getelementptr i8, ptr %t0, i64 %0
  %t15 = load i8, ptr %t14, align 1
  %t16 = tail call ptr @_zen_char_to_string(i8 %t15)
  %t19 = tail call i32 @_string_to_int_ascii(ptr %t16)
  %t24 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_1)
  %t25 = tail call i32 @_string_to_int_ascii(ptr %t24)
  tail call void @_zen_string_free(ptr %t24)
  %t29 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_2)
  %t30 = tail call i32 @_string_to_int_ascii(ptr %t29)
  tail call void @_zen_string_free(ptr %t29)
  %t26 = icmp sge i32 %t19, %t25
  %t31 = icmp sle i32 %t19, %t30
  %t21 = select i1 %t26, i1 %t31, i1 false
  br i1 %t21, label %if191, label %else192

if191:                                            ; preds = %whileBody185
  %t33 = add i32 %t19, -32
  %t34 = tail call ptr @_int_to_string_ascii(i32 %t33)
  %t38 = tail call ptr @_str_concat(ptr %t4.07, ptr %t34)
  tail call void @zen_release(ptr %t4.07)
  br label %end187

else192:                                          ; preds = %whileBody185
  %t44 = tail call ptr @_str_concat(ptr %t4.07, ptr %t16)
  br label %end187

end187:                                           ; preds = %else192, %if191
  %t4.07.sink = phi ptr [ %t4.07, %else192 ], [ %t34, %if191 ]
  %t4.1 = phi ptr [ %t44, %else192 ], [ %t38, %if191 ]
  tail call void @zen_release(ptr %t4.07.sink)
  %t48 = add nuw nsw i32 %t7.06, 1
  tail call void @zen_release(ptr %t16)
  %t10 = icmp slt i32 %t48, %t2
  br i1 %t10, label %whileBody185, label %whileEnd186

whileEnd186:                                      ; preds = %end187, %entry
  %t4.0.lcssa = phi ptr [ %t6, %entry ], [ %t4.1, %end187 ]
  ret ptr %t4.0.lcssa
}

define ptr @_zen_std_lowerCase(ptr %t0) local_unnamed_addr {
entry:
  %t2 = tail call i32 @strlen(ptr %t0)
  %t6 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t105 = icmp sgt i32 %t2, 0
  br i1 %t105, label %whileBody194, label %whileEnd195

whileBody194:                                     ; preds = %entry, %end196
  %t4.07 = phi ptr [ %t4.1, %end196 ], [ %t6, %entry ]
  %t7.06 = phi i32 [ %t48, %end196 ], [ 0, %entry ]
  tail call void @_zen_str_check(ptr %t0, i32 %t7.06)
  %0 = zext nneg i32 %t7.06 to i64
  %t14 = getelementptr i8, ptr %t0, i64 %0
  %t15 = load i8, ptr %t14, align 1
  %t16 = tail call ptr @_zen_char_to_string(i8 %t15)
  %t19 = tail call i32 @_string_to_int_ascii(ptr %t16)
  %t24 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_3)
  %t25 = tail call i32 @_string_to_int_ascii(ptr %t24)
  tail call void @_zen_string_free(ptr %t24)
  %t29 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_4)
  %t30 = tail call i32 @_string_to_int_ascii(ptr %t29)
  tail call void @_zen_string_free(ptr %t29)
  %t26 = icmp sge i32 %t19, %t25
  %t31 = icmp sle i32 %t19, %t30
  %t21 = select i1 %t26, i1 %t31, i1 false
  br i1 %t21, label %if200, label %else201

if200:                                            ; preds = %whileBody194
  %t33 = add i32 %t19, 32
  %t34 = tail call ptr @_int_to_string_ascii(i32 %t33)
  %t38 = tail call ptr @_str_concat(ptr %t4.07, ptr %t34)
  tail call void @zen_release(ptr %t4.07)
  br label %end196

else201:                                          ; preds = %whileBody194
  %t44 = tail call ptr @_str_concat(ptr %t4.07, ptr %t16)
  br label %end196

end196:                                           ; preds = %else201, %if200
  %t4.07.sink = phi ptr [ %t4.07, %else201 ], [ %t34, %if200 ]
  %t4.1 = phi ptr [ %t44, %else201 ], [ %t38, %if200 ]
  tail call void @zen_release(ptr %t4.07.sink)
  %t48 = add nuw nsw i32 %t7.06, 1
  tail call void @zen_release(ptr %t16)
  %t10 = icmp slt i32 %t48, %t2
  br i1 %t10, label %whileBody194, label %whileEnd195

whileEnd195:                                      ; preds = %end196, %entry
  %t4.0.lcssa = phi ptr [ %t6, %entry ], [ %t4.1, %end196 ]
  ret ptr %t4.0.lcssa
}

define noundef i1 @_zen_std_startsWith(ptr %t0, ptr %t1) local_unnamed_addr {
entry:
  %t3 = tail call i32 @strlen(ptr %t0)
  %t6 = tail call i32 @strlen(ptr %t1)
  %t10 = icmp sgt i32 %t6, %t3
  br i1 %t10, label %common.ret, label %whileCond204.preheader

whileCond204.preheader:                           ; preds = %entry
  %t145 = icmp sgt i32 %t6, 0
  br i1 %t145, label %whileBody205, label %common.ret

common.ret:                                       ; preds = %whileBody205, %whileCond204.preheader, %entry
  %common.ret.op = phi i1 [ false, %entry ], [ true, %whileCond204.preheader ], [ %t28.not, %whileBody205 ]
  ret i1 %common.ret.op

whileBody205:                                     ; preds = %whileCond204.preheader, %whileBody205
  %t11.06 = phi i32 [ %t30, %whileBody205 ], [ 0, %whileCond204.preheader ]
  tail call void @_zen_str_check(ptr %t0, i32 %t11.06)
  %0 = zext nneg i32 %t11.06 to i64
  %t17 = getelementptr i8, ptr %t0, i64 %0
  %t18 = load i8, ptr %t17, align 1
  %t19 = tail call ptr @_zen_char_to_string(i8 %t18)
  tail call void @_zen_str_check(ptr %t1, i32 %t11.06)
  %t23 = getelementptr i8, ptr %t1, i64 %0
  %t24 = load i8, ptr %t23, align 1
  %t25 = tail call ptr @_zen_char_to_string(i8 %t24)
  %t27 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t19, ptr noundef nonnull dereferenceable(1) %t25)
  tail call void @_zen_string_free(ptr nonnull %t19)
  tail call void @_zen_string_free(ptr nonnull %t25)
  %t28.not = icmp eq i32 %t27, 0
  %t30 = add nuw nsw i32 %t11.06, 1
  %t14 = icmp slt i32 %t30, %t6
  %or.cond = select i1 %t28.not, i1 %t14, i1 false
  br i1 %or.cond, label %whileBody205, label %common.ret
}

define noundef i1 @_zen_std_endsWith(ptr %t0, ptr %t1) local_unnamed_addr {
entry:
  %t3 = tail call i32 @strlen(ptr %t0)
  %t6 = tail call i32 @strlen(ptr %t1)
  %t10 = icmp sgt i32 %t6, %t3
  br i1 %t10, label %common.ret, label %whileCond211.preheader

whileCond211.preheader:                           ; preds = %entry
  %t18 = sub i32 %t3, %t6
  %t147 = icmp sgt i32 %t6, 0
  br i1 %t147, label %whileBody212, label %common.ret

common.ret:                                       ; preds = %whileBody212, %whileCond211.preheader, %entry
  %common.ret.op = phi i1 [ false, %entry ], [ true, %whileCond211.preheader ], [ %t32.not, %whileBody212 ]
  ret i1 %common.ret.op

whileBody212:                                     ; preds = %whileCond211.preheader, %whileBody212
  %t11.08 = phi i32 [ %t34, %whileBody212 ], [ 0, %whileCond211.preheader ]
  %t20 = add i32 %t11.08, %t18
  tail call void @_zen_str_check(ptr %t0, i32 %t20)
  %0 = sext i32 %t20 to i64
  %t21 = getelementptr i8, ptr %t0, i64 %0
  %t22 = load i8, ptr %t21, align 1
  %t23 = tail call ptr @_zen_char_to_string(i8 %t22)
  tail call void @_zen_str_check(ptr %t1, i32 %t11.08)
  %1 = zext nneg i32 %t11.08 to i64
  %t27 = getelementptr i8, ptr %t1, i64 %1
  %t28 = load i8, ptr %t27, align 1
  %t29 = tail call ptr @_zen_char_to_string(i8 %t28)
  %t31 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t23, ptr noundef nonnull dereferenceable(1) %t29)
  tail call void @_zen_string_free(ptr nonnull %t23)
  tail call void @_zen_string_free(ptr nonnull %t29)
  %t32.not = icmp eq i32 %t31, 0
  %t34 = add nuw nsw i32 %t11.08, 1
  %t14 = icmp slt i32 %t34, %t6
  %or.cond = select i1 %t32.not, i1 %t14, i1 false
  br i1 %or.cond, label %whileBody212, label %common.ret
}

define ptr @_zen_std_trim(ptr %t0) local_unnamed_addr {
entry:
  %t2 = tail call i32 @strlen(ptr %t0)
  %t1015 = icmp sgt i32 %t2, 0
  br i1 %t1015, label %whileBody217, label %whileEnd218

whileBody217:                                     ; preds = %entry, %if226
  %t4.016 = phi i32 [ %t36, %if226 ], [ 0, %entry ]
  tail call void @_zen_str_check(ptr %t0, i32 %t4.016)
  %0 = zext nneg i32 %t4.016 to i64
  %t14 = getelementptr i8, ptr %t0, i64 %0
  %t15 = load i8, ptr %t14, align 1
  %t16 = tail call ptr @_zen_char_to_string(i8 %t15)
  %t22 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_5)
  %t23 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t16, ptr noundef nonnull dereferenceable(1) %t22)
  tail call void @_zen_string_free(ptr nonnull %t22)
  %t24 = icmp eq i32 %t23, 0
  br i1 %t24, label %if226, label %rhs223

rhs223:                                           ; preds = %whileBody217
  %t27 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_6)
  %t28 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t16, ptr noundef nonnull dereferenceable(1) %t27)
  tail call void @_zen_string_free(ptr nonnull %t27)
  %t29 = icmp eq i32 %t28, 0
  br i1 %t29, label %if226, label %rhs220

rhs220:                                           ; preds = %rhs223
  %t32 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_7)
  %t33 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t16, ptr noundef nonnull dereferenceable(1) %t32)
  tail call void @_zen_string_free(ptr nonnull %t32)
  %t34 = icmp eq i32 %t33, 0
  br i1 %t34, label %if226, label %else227

if226:                                            ; preds = %whileBody217, %rhs223, %rhs220
  %t36 = add nuw nsw i32 %t4.016, 1
  tail call void @zen_release(ptr nonnull %t16)
  %t10 = icmp slt i32 %t36, %t2
  br i1 %t10, label %whileBody217, label %whileEnd218

else227:                                          ; preds = %rhs220
  tail call void @zen_release(ptr nonnull %t16)
  br label %whileEnd218

whileEnd218:                                      ; preds = %if226, %entry, %else227
  %t4.014 = phi i32 [ %t4.016, %else227 ], [ 0, %entry ], [ %t2, %if226 ]
  %t5.017 = add i32 %t2, -1
  %t42.not18 = icmp slt i32 %t5.017, %t4.014
  br i1 %t42.not18, label %whileEnd230, label %whileBody229

whileBody229:                                     ; preds = %whileEnd218, %if238
  %t5.019 = phi i32 [ %t5.0, %if238 ], [ %t5.017, %whileEnd218 ]
  tail call void @_zen_str_check(ptr %t0, i32 %t5.019)
  %1 = sext i32 %t5.019 to i64
  %t46 = getelementptr i8, ptr %t0, i64 %1
  %t47 = load i8, ptr %t46, align 1
  %t48 = tail call ptr @_zen_char_to_string(i8 %t47)
  %t54 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_5)
  %t55 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t48, ptr noundef nonnull dereferenceable(1) %t54)
  tail call void @_zen_string_free(ptr nonnull %t54)
  %t56 = icmp eq i32 %t55, 0
  br i1 %t56, label %if238, label %rhs235

rhs235:                                           ; preds = %whileBody229
  %t59 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_6)
  %t60 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t48, ptr noundef nonnull dereferenceable(1) %t59)
  tail call void @_zen_string_free(ptr nonnull %t59)
  %t61 = icmp eq i32 %t60, 0
  br i1 %t61, label %if238, label %rhs232

rhs232:                                           ; preds = %rhs235
  %t64 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_7)
  %t65 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t48, ptr noundef nonnull dereferenceable(1) %t64)
  tail call void @_zen_string_free(ptr nonnull %t64)
  %t66 = icmp eq i32 %t65, 0
  br i1 %t66, label %if238, label %else239

if238:                                            ; preds = %whileBody229, %rhs235, %rhs232
  tail call void @zen_release(ptr nonnull %t48)
  %t5.0 = add i32 %t5.019, -1
  %t42.not = icmp slt i32 %t5.0, %t4.014
  br i1 %t42.not, label %whileEnd230, label %whileBody229

else239:                                          ; preds = %rhs232
  tail call void @zen_release(ptr nonnull %t48)
  br label %whileEnd230

whileEnd230:                                      ; preds = %if238, %whileEnd218, %else239
  %t5.012 = phi i32 [ %t5.019, %else239 ], [ %t5.017, %whileEnd218 ], [ %t5.0, %if238 ]
  %t74 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t79.not21 = icmp sgt i32 %t4.014, %t5.012
  br i1 %t79.not21, label %whileEnd242, label %whileBody241

whileBody241:                                     ; preds = %whileEnd230, %whileBody241
  %t75.023 = phi i32 [ %t91, %whileBody241 ], [ %t4.014, %whileEnd230 ]
  %t72.022 = phi ptr [ %t87, %whileBody241 ], [ %t74, %whileEnd230 ]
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
  br i1 %t79.not, label %whileEnd242, label %whileBody241

whileEnd242:                                      ; preds = %whileBody241, %whileEnd230
  %t72.0.lcssa = phi ptr [ %t74, %whileEnd230 ], [ %t87, %whileBody241 ]
  ret ptr %t72.0.lcssa
}

define ptr @_zen_std_splitAt(ptr %t0, ptr %t1, i32 %t2) local_unnamed_addr {
entry:
  %t4 = tail call i32 @strlen(ptr %t0)
  %t7 = tail call i32 @strlen(ptr %t1)
  %t10 = icmp eq i32 %t7, 0
  %t12 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br i1 %t10, label %common.ret, label %end243

common.ret:                                       ; preds = %if257, %entry, %whileEnd247, %end261
  %common.ret.op = phi ptr [ %t86, %end261 ], [ %t15.0.lcssa, %whileEnd247 ], [ %t12, %entry ], [ %t15.022, %if257 ]
  ret ptr %common.ret.op

end243:                                           ; preds = %entry
  %t2021 = icmp sgt i32 %t4, 0
  br i1 %t2021, label %whileBody246.lr.ph, label %whileEnd247

whileBody246.lr.ph:                               ; preds = %end243
  %t26 = sub i32 %t4, %t7
  %t3018 = icmp sgt i32 %t7, 0
  br label %whileBody246

whileBody246:                                     ; preds = %whileBody246.lr.ph, %end256
  %t13.024 = phi i32 [ 0, %whileBody246.lr.ph ], [ %t13.1, %end256 ]
  %t14.023 = phi i32 [ 0, %whileBody246.lr.ph ], [ %t14.1, %end256 ]
  %t15.022 = phi ptr [ %t12, %whileBody246.lr.ph ], [ %t15.1, %end256 ]
  %t27.not = icmp sgt i32 %t13.024, %t26
  br i1 %t27.not, label %else258, label %whileCond251.preheader

whileCond251.preheader:                           ; preds = %whileBody246
  br i1 %t3018, label %whileBody252, label %if257

whileBody252:                                     ; preds = %whileCond251.preheader, %whileBody252
  %t22.020 = phi i32 [ %t49, %whileBody252 ], [ 0, %whileCond251.preheader ]
  %t21.019 = phi i1 [ %spec.select, %whileBody252 ], [ true, %whileCond251.preheader ]
  %t34 = add i32 %t22.020, %t13.024
  tail call void @_zen_str_check(ptr %t0, i32 %t34)
  %0 = sext i32 %t34 to i64
  %t35 = getelementptr i8, ptr %t0, i64 %0
  %t36 = load i8, ptr %t35, align 1
  %t37 = tail call ptr @_zen_char_to_string(i8 %t36)
  tail call void @_zen_str_check(ptr %t1, i32 %t22.020)
  %1 = zext nneg i32 %t22.020 to i64
  %t41 = getelementptr i8, ptr %t1, i64 %1
  %t42 = load i8, ptr %t41, align 1
  %t43 = tail call ptr @_zen_char_to_string(i8 %t42)
  %t45 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t37, ptr noundef nonnull dereferenceable(1) %t43)
  tail call void @_zen_string_free(ptr nonnull %t37)
  tail call void @_zen_string_free(ptr nonnull %t43)
  %t46.not = icmp eq i32 %t45, 0
  %spec.select = select i1 %t46.not, i1 %t21.019, i1 false
  %t49 = add nuw nsw i32 %t22.020, 1
  %t30 = icmp slt i32 %t49, %t7
  br i1 %t30, label %whileBody252, label %end248

end248:                                           ; preds = %whileBody252
  br i1 %spec.select, label %if257, label %else258

if257:                                            ; preds = %whileCond251.preheader, %end248
  %t55 = icmp eq i32 %t14.023, %t2
  br i1 %t55, label %common.ret, label %end259

end259:                                           ; preds = %if257
  %t58 = add i32 %t14.023, 1
  %t61 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %end256

else258:                                          ; preds = %whileBody246, %end248
  tail call void @_zen_str_check(ptr %t0, i32 %t13.024)
  %2 = sext i32 %t13.024 to i64
  %t71 = getelementptr i8, ptr %t0, i64 %2
  %t72 = load i8, ptr %t71, align 1
  %t73 = tail call ptr @_zen_char_to_string(i8 %t72)
  %t75 = tail call ptr @_str_concat(ptr %t15.022, ptr %t73)
  tail call void @_zen_string_free(ptr %t73)
  br label %end256

end256:                                           ; preds = %else258, %end259
  %t15.1 = phi ptr [ %t61, %end259 ], [ %t75, %else258 ]
  %t14.1 = phi i32 [ %t58, %end259 ], [ %t14.023, %else258 ]
  %t7.pn = phi i32 [ %t7, %end259 ], [ 1, %else258 ]
  tail call void @zen_release(ptr %t15.022)
  %t13.1 = add i32 %t7.pn, %t13.024
  %t20 = icmp slt i32 %t13.1, %t4
  br i1 %t20, label %whileBody246, label %whileEnd247

whileEnd247:                                      ; preds = %end256, %end243
  %t15.0.lcssa = phi ptr [ %t12, %end243 ], [ %t15.1, %end256 ]
  %t14.0.lcssa = phi i32 [ 0, %end243 ], [ %t14.1, %end256 ]
  %t83 = icmp eq i32 %t14.0.lcssa, %t2
  br i1 %t83, label %common.ret, label %end261

end261:                                           ; preds = %whileEnd247
  %t86 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  tail call void @zen_release(ptr %t15.0.lcssa)
  br label %common.ret
}

define ptr @_zen_std_repeat(ptr %t0, i32 %t1) local_unnamed_addr {
entry:
  %t3 = icmp slt i32 %t1, 1
  br i1 %t3, label %common.ret.sink.split, label %end263

common.ret.sink.split:                            ; preds = %end263, %entry
  %t10 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %common.ret

common.ret:                                       ; preds = %whileBody268, %common.ret.sink.split
  %common.ret.op = phi ptr [ %t10, %common.ret.sink.split ], [ %t18, %whileBody268 ]
  ret ptr %common.ret.op

end263:                                           ; preds = %entry
  %t7 = tail call i32 @strlen(ptr %t0)
  %t8 = icmp eq i32 %t7, 0
  br i1 %t8, label %common.ret.sink.split, label %whileBody268.preheader

whileBody268.preheader:                           ; preds = %end263
  %t13 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %whileBody268

whileBody268:                                     ; preds = %whileBody268.preheader, %whileBody268
  %count.addr.05 = phi i32 [ %t22, %whileBody268 ], [ %t1, %whileBody268.preheader ]
  %t11.04 = phi ptr [ %t18, %whileBody268 ], [ %t13, %whileBody268.preheader ]
  %t18 = tail call ptr @_str_concat(ptr %t11.04, ptr %t0)
  tail call void @zen_release(ptr %t11.04)
  %t22 = add nsw i32 %count.addr.05, -1
  %t15 = icmp samesign ugt i32 %count.addr.05, 1
  br i1 %t15, label %whileBody268, label %common.ret
}

define i32 @_zen_std_count(ptr %t0, ptr %t1) local_unnamed_addr {
entry:
  %t3 = tail call i32 @strlen(ptr %t0)
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %common.ret, label %end270

common.ret:                                       ; preds = %_zen_std_charAt.exit, %whileCond274.preheader, %end270, %entry
  %common.ret.op = phi i32 [ 0, %entry ], [ 0, %end270 ], [ 0, %whileCond274.preheader ], [ %spec.select, %_zen_std_charAt.exit ]
  ret i32 %common.ret.op

end270:                                           ; preds = %entry
  %t6 = tail call i32 @strlen(ptr %t1)
  %t7 = icmp eq i32 %t6, 0
  br i1 %t7, label %common.ret, label %whileCond274.preheader

whileCond274.preheader:                           ; preds = %end270
  %t124 = tail call i32 @strlen(ptr %t0)
  %t135 = icmp sgt i32 %t124, 0
  br i1 %t135, label %whileBody275, label %common.ret

whileBody275:                                     ; preds = %whileCond274.preheader, %_zen_std_charAt.exit
  %t8.07 = phi i32 [ %spec.select, %_zen_std_charAt.exit ], [ 0, %whileCond274.preheader ]
  %t9.06 = phi i32 [ %t23, %_zen_std_charAt.exit ], [ 0, %whileCond274.preheader ]
  %t3.i = tail call i32 @strlen(ptr %t0)
  %t10.i.not = icmp slt i32 %t9.06, %t3.i
  br i1 %t10.i.not, label %end133.i, label %if137.i

if137.i:                                          ; preds = %whileBody275
  %t12.i = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit

end133.i:                                         ; preds = %whileBody275
  tail call void @_zen_str_check(ptr %t0, i32 %t9.06)
  %0 = zext nneg i32 %t9.06 to i64
  %t15.i = getelementptr i8, ptr %t0, i64 %0
  %t16.i = load i8, ptr %t15.i, align 1
  %t17.i = tail call ptr @_zen_char_to_string(i8 %t16.i)
  br label %_zen_std_charAt.exit

_zen_std_charAt.exit:                             ; preds = %if137.i, %end133.i
  %common.ret.op.i = phi ptr [ %t12.i, %if137.i ], [ %t17.i, %end133.i ]
  %t18 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i, ptr noundef nonnull dereferenceable(1) %t1)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i)
  %t19 = icmp eq i32 %t18, 0
  %t21 = zext i1 %t19 to i32
  %spec.select = add i32 %t8.07, %t21
  %t23 = add nuw nsw i32 %t9.06, 1
  %t12 = tail call i32 @strlen(ptr %t0)
  %t13 = icmp slt i32 %t23, %t12
  br i1 %t13, label %whileBody275, label %common.ret
}

define ptr @_zen_std_padStart(ptr %t0, i32 %t1, ptr %t2) local_unnamed_addr {
entry:
  %t5 = tail call i32 @strlen(ptr %t0)
  %t6.not = icmp sgt i32 %t1, %t5
  br i1 %t6.not, label %end279, label %if280

common.ret:                                       ; preds = %whileEnd285, %if282, %if280
  %common.ret.op = phi ptr [ %t0, %if280 ], [ %t0, %if282 ], [ %t31, %whileEnd285 ]
  ret ptr %common.ret.op

if280:                                            ; preds = %entry
  tail call void @zen_retain(ptr %t0)
  br label %common.ret

end279:                                           ; preds = %entry
  %t9 = tail call i32 @strlen(ptr %t2)
  %t10 = icmp eq i32 %t9, 0
  br i1 %t10, label %if282, label %end281

if282:                                            ; preds = %end279
  tail call void @zen_retain(ptr %t0)
  br label %common.ret

end281:                                           ; preds = %end279
  %t15 = tail call i32 @strlen(ptr %t0)
  %t16 = sub i32 %t1, %t15
  %t19 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t213 = icmp sgt i32 %t16, 0
  br i1 %t213, label %whileBody284, label %whileEnd285

whileBody284:                                     ; preds = %end281, %whileBody284
  %t12.05 = phi i32 [ %t28, %whileBody284 ], [ %t16, %end281 ]
  %t17.04 = phi ptr [ %t24, %whileBody284 ], [ %t19, %end281 ]
  %t24 = tail call ptr @_str_concat(ptr %t17.04, ptr %t2)
  tail call void @zen_release(ptr %t17.04)
  %t28 = add nsw i32 %t12.05, -1
  %t21 = icmp samesign ugt i32 %t12.05, 1
  br i1 %t21, label %whileBody284, label %whileEnd285

whileEnd285:                                      ; preds = %whileBody284, %end281
  %t17.0.lcssa = phi ptr [ %t19, %end281 ], [ %t24, %whileBody284 ]
  %t31 = tail call ptr @_str_concat(ptr %t17.0.lcssa, ptr %t0)
  tail call void @zen_release(ptr %t17.0.lcssa)
  br label %common.ret
}

define ptr @_zen_std_padEnd(ptr %t0, i32 %t1, ptr %t2) local_unnamed_addr {
entry:
  %t5 = tail call i32 @strlen(ptr %t0)
  %t6.not = icmp sgt i32 %t1, %t5
  br i1 %t6.not, label %end286, label %common.ret.sink.split

common.ret.sink.split:                            ; preds = %end286, %entry
  tail call void @zen_retain(ptr %t0)
  br label %common.ret

common.ret:                                       ; preds = %whileBody291, %common.ret.sink.split, %end288
  %common.ret.op = phi ptr [ %t0, %end288 ], [ %t0, %common.ret.sink.split ], [ %t23, %whileBody291 ]
  ret ptr %common.ret.op

end286:                                           ; preds = %entry
  %t9 = tail call i32 @strlen(ptr %t2)
  %t10 = icmp eq i32 %t9, 0
  br i1 %t10, label %common.ret.sink.split, label %end288

end288:                                           ; preds = %end286
  %t15 = tail call i32 @strlen(ptr %t0)
  %t16 = sub i32 %t1, %t15
  tail call void @zen_retain(ptr %t0)
  %t203 = icmp sgt i32 %t16, 0
  br i1 %t203, label %whileBody291, label %common.ret

whileBody291:                                     ; preds = %end288, %whileBody291
  %t12.05 = phi i32 [ %t27, %whileBody291 ], [ %t16, %end288 ]
  %t17.04 = phi ptr [ %t23, %whileBody291 ], [ %t0, %end288 ]
  %t23 = tail call ptr @_str_concat(ptr %t17.04, ptr %t2)
  tail call void @zen_release(ptr %t17.04)
  %t27 = add nsw i32 %t12.05, -1
  %t20 = icmp samesign ugt i32 %t12.05, 1
  br i1 %t20, label %whileBody291, label %common.ret
}

define ptr @_zen_std_padCenter(ptr %t0, i32 %t1, ptr %t2) local_unnamed_addr {
entry:
  %t5 = tail call i32 @strlen(ptr %t0)
  %t6.not = icmp sgt i32 %t1, %t5
  br i1 %t6.not, label %end293, label %if294

common.ret:                                       ; preds = %whileEnd302, %if296, %if294
  %common.ret.op = phi ptr [ %t0, %if294 ], [ %t0, %if296 ], [ %t52, %whileEnd302 ]
  ret ptr %common.ret.op

if294:                                            ; preds = %entry
  tail call void @zen_retain(ptr %t0)
  br label %common.ret

end293:                                           ; preds = %entry
  %t9 = tail call i32 @strlen(ptr %t2)
  %t10 = icmp eq i32 %t9, 0
  br i1 %t10, label %if296, label %end295

if296:                                            ; preds = %end293
  tail call void @zen_retain(ptr %t0)
  br label %common.ret

end295:                                           ; preds = %end293
  %t15 = tail call i32 @strlen(ptr %t0)
  %t16 = sub i32 %t1, %t15
  %t19 = sdiv i32 %t16, 2
  %t23 = sub i32 %t16, %t19
  %t26 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t29 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t316 = icmp sgt i32 %t16, 1
  br i1 %t316, label %whileBody298, label %whileCond300.preheader

whileCond300.preheader:                           ; preds = %whileBody298, %end295
  %t24.0.lcssa = phi ptr [ %t26, %end295 ], [ %t34, %whileBody298 ]
  %t409 = icmp sgt i32 %t23, 0
  br i1 %t409, label %whileBody301, label %whileEnd302

whileBody298:                                     ; preds = %end295, %whileBody298
  %t17.08 = phi i32 [ %t38, %whileBody298 ], [ %t19, %end295 ]
  %t24.07 = phi ptr [ %t34, %whileBody298 ], [ %t26, %end295 ]
  %t34 = tail call ptr @_str_concat(ptr %t24.07, ptr %t2)
  tail call void @zen_release(ptr %t24.07)
  %t38 = add nsw i32 %t17.08, -1
  %t31 = icmp sgt i32 %t17.08, 1
  br i1 %t31, label %whileBody298, label %whileCond300.preheader

whileBody301:                                     ; preds = %whileCond300.preheader, %whileBody301
  %t20.011 = phi i32 [ %t47, %whileBody301 ], [ %t23, %whileCond300.preheader ]
  %t27.010 = phi ptr [ %t43, %whileBody301 ], [ %t29, %whileCond300.preheader ]
  %t43 = tail call ptr @_str_concat(ptr %t27.010, ptr %t2)
  tail call void @zen_release(ptr %t27.010)
  %t47 = add nsw i32 %t20.011, -1
  %t40 = icmp samesign ugt i32 %t20.011, 1
  br i1 %t40, label %whileBody301, label %whileEnd302

whileEnd302:                                      ; preds = %whileBody301, %whileCond300.preheader
  %t27.0.lcssa = phi ptr [ %t29, %whileCond300.preheader ], [ %t43, %whileBody301 ]
  %t50 = tail call ptr @_str_concat(ptr %t24.0.lcssa, ptr %t0)
  %t52 = tail call ptr @_str_concat(ptr %t50, ptr %t27.0.lcssa)
  tail call void @_zen_string_free(ptr %t50)
  tail call void @zen_release(ptr %t27.0.lcssa)
  tail call void @zen_release(ptr %t24.0.lcssa)
  br label %common.ret
}

define ptr @_zen_std_capitalize(ptr %t0) local_unnamed_addr {
entry:
  %t2 = tail call i32 @strlen(ptr %t0)
  %t3 = icmp eq i32 %t2, 0
  br i1 %t3, label %if304, label %end303

common.ret:                                       ; preds = %whileEnd313, %if304
  %common.ret.op = phi ptr [ %t5, %if304 ], [ %t15.1.lcssa, %whileEnd313 ]
  ret ptr %common.ret.op

if304:                                            ; preds = %entry
  %t5 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %common.ret

end303:                                           ; preds = %entry
  tail call void @_zen_str_check(ptr %t0, i32 0)
  %t9 = load i8, ptr %t0, align 1
  %t10 = tail call ptr @_zen_char_to_string(i8 %t9)
  %t13 = tail call i32 @_string_to_int_ascii(ptr %t10)
  %t17 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t21 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_1)
  %t22 = tail call i32 @_string_to_int_ascii(ptr %t21)
  tail call void @_zen_string_free(ptr %t21)
  %t26 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_2)
  %t27 = tail call i32 @_string_to_int_ascii(ptr %t26)
  tail call void @_zen_string_free(ptr %t26)
  %t23 = icmp sge i32 %t13, %t22
  %t28 = icmp sle i32 %t13, %t27
  %t18 = select i1 %t23, i1 %t28, i1 false
  br i1 %t18, label %if309, label %else310

if309:                                            ; preds = %end303
  %t31 = add i32 %t13, -32
  %t32 = tail call ptr @_int_to_string_ascii(i32 %t31)
  %t33 = tail call ptr @_str_concat(ptr %t17, ptr %t32)
  tail call void @_zen_string_free(ptr %t32)
  br label %end305

else310:                                          ; preds = %end303
  %t38 = tail call ptr @_str_concat(ptr %t17, ptr %t10)
  br label %end305

end305:                                           ; preds = %else310, %if309
  %t15.0 = phi ptr [ %t33, %if309 ], [ %t38, %else310 ]
  tail call void @zen_release(ptr %t17)
  %t43 = tail call i32 @strlen(ptr nonnull %t0)
  %t475 = icmp sgt i32 %t43, 1
  br i1 %t475, label %whileBody312, label %whileEnd313

whileBody312:                                     ; preds = %end305, %whileBody312
  %t15.17 = phi ptr [ %t55, %whileBody312 ], [ %t15.0, %end305 ]
  %t41.06 = phi i32 [ %t59, %whileBody312 ], [ 1, %end305 ]
  tail call void @_zen_str_check(ptr nonnull %t0, i32 %t41.06)
  %0 = zext nneg i32 %t41.06 to i64
  %t51 = getelementptr i8, ptr %t0, i64 %0
  %t52 = load i8, ptr %t51, align 1
  %t53 = tail call ptr @_zen_char_to_string(i8 %t52)
  %t55 = tail call ptr @_str_concat(ptr %t15.17, ptr %t53)
  tail call void @_zen_string_free(ptr %t53)
  tail call void @zen_release(ptr %t15.17)
  %t59 = add nuw nsw i32 %t41.06, 1
  %t47 = icmp slt i32 %t59, %t43
  br i1 %t47, label %whileBody312, label %whileEnd313

whileEnd313:                                      ; preds = %whileBody312, %end305
  %t15.1.lcssa = phi ptr [ %t15.0, %end305 ], [ %t55, %whileBody312 ]
  tail call void @zen_release(ptr %t10)
  br label %common.ret
}

define ptr @_zen_std_extName(ptr %t0) local_unnamed_addr {
entry:
  %t2 = tail call i32 @strlen(ptr %t0)
  br label %whileCond314

whileCond314:                                     ; preds = %whileBody315, %entry
  %t4.0.in = phi i32 [ %t2, %entry ], [ %t4.0, %whileBody315 ]
  %t4.0 = add i32 %t4.0.in, -1
  %t8 = icmp sgt i32 %t4.0, -1
  br i1 %t8, label %whileBody315, label %whileEnd316

whileBody315:                                     ; preds = %whileCond314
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
  br i1 %t18, label %if318, label %whileCond314

if318:                                            ; preds = %whileBody315
  %t24 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t278 = icmp slt i32 %t4.0.in, %t2
  br i1 %t278, label %whileBody320, label %common.ret

whileBody320:                                     ; preds = %if318, %whileBody320
  %t22.010 = phi ptr [ %t35, %whileBody320 ], [ %t24, %if318 ]
  %t19.09 = phi i32 [ %t39, %whileBody320 ], [ %t4.0.in, %if318 ]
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
  br i1 %t27, label %whileBody320, label %common.ret

common.ret:                                       ; preds = %whileBody320, %if318, %whileEnd316
  %common.ret.op = phi ptr [ %t46, %whileEnd316 ], [ %t24, %if318 ], [ %t35, %whileBody320 ]
  ret ptr %common.ret.op

whileEnd316:                                      ; preds = %whileCond314
  %t46 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %common.ret
}

; Function Attrs: nofree norecurse nosync nounwind memory(none)
define double @_zen_std_sin(double %t0) local_unnamed_addr #2 {
entry:
  %t2 = load double, ptr @PI, align 8
  %t31 = fcmp ogt double %t0, %t2
  br i1 %t31, label %whileBody323.lr.ph, label %whileCond325.preheader

whileBody323.lr.ph:                               ; preds = %entry
  %t5 = load double, ptr @TAU, align 8
  br label %whileBody323

whileCond325.preheader:                           ; preds = %whileBody323, %entry
  %x.addr.0.lcssa = phi double [ %t0, %entry ], [ %t6, %whileBody323 ]
  %t10 = fsub double 0.000000e+00, %t2
  %t114 = fcmp olt double %x.addr.0.lcssa, %t10
  br i1 %t114, label %whileBody326.lr.ph, label %whileEnd327

whileBody326.lr.ph:                               ; preds = %whileCond325.preheader
  %t13 = load double, ptr @TAU, align 8
  br label %whileBody326

whileBody323:                                     ; preds = %whileBody323.lr.ph, %whileBody323
  %x.addr.02 = phi double [ %t0, %whileBody323.lr.ph ], [ %t6, %whileBody323 ]
  %t6 = fsub double %x.addr.02, %t5
  %t3 = fcmp ogt double %t6, %t2
  br i1 %t3, label %whileBody323, label %whileCond325.preheader

whileBody326:                                     ; preds = %whileBody326.lr.ph, %whileBody326
  %x.addr.15 = phi double [ %x.addr.0.lcssa, %whileBody326.lr.ph ], [ %t14, %whileBody326 ]
  %t14 = fadd double %x.addr.15, %t13
  %t11 = fcmp olt double %t14, %t10
  br i1 %t11, label %whileBody326, label %whileEnd327

whileEnd327:                                      ; preds = %whileBody326, %whileCond325.preheader
  %x.addr.1.lcssa = phi double [ %x.addr.0.lcssa, %whileCond325.preheader ], [ %t14, %whileBody326 ]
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
  br i1 %t31, label %whileBody329.lr.ph, label %whileCond331.preheader

whileBody329.lr.ph:                               ; preds = %entry
  %t5 = load double, ptr @TAU, align 8
  br label %whileBody329

whileCond331.preheader:                           ; preds = %whileBody329, %entry
  %x.addr.0.lcssa = phi double [ %t0, %entry ], [ %t6, %whileBody329 ]
  %t10 = fsub double 0.000000e+00, %t2
  %t114 = fcmp olt double %x.addr.0.lcssa, %t10
  br i1 %t114, label %whileBody332.lr.ph, label %whileEnd333

whileBody332.lr.ph:                               ; preds = %whileCond331.preheader
  %t13 = load double, ptr @TAU, align 8
  br label %whileBody332

whileBody329:                                     ; preds = %whileBody329.lr.ph, %whileBody329
  %x.addr.02 = phi double [ %t0, %whileBody329.lr.ph ], [ %t6, %whileBody329 ]
  %t6 = fsub double %x.addr.02, %t5
  %t3 = fcmp ogt double %t6, %t2
  br i1 %t3, label %whileBody329, label %whileCond331.preheader

whileBody332:                                     ; preds = %whileBody332.lr.ph, %whileBody332
  %x.addr.15 = phi double [ %x.addr.0.lcssa, %whileBody332.lr.ph ], [ %t14, %whileBody332 ]
  %t14 = fadd double %x.addr.15, %t13
  %t11 = fcmp olt double %t14, %t10
  br i1 %t11, label %whileBody332, label %whileEnd333

whileEnd333:                                      ; preds = %whileBody332, %whileCond331.preheader
  %x.addr.1.lcssa = phi double [ %x.addr.0.lcssa, %whileCond331.preheader ], [ %t14, %whileBody332 ]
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
  br i1 %t31.i, label %whileBody323.lr.ph.i, label %whileCond325.preheader.i

whileBody323.lr.ph.i:                             ; preds = %entry
  %t5.i = load double, ptr @TAU, align 8
  br label %whileBody323.i

whileCond325.preheader.i:                         ; preds = %whileBody323.i, %entry
  %x.addr.0.lcssa.i = phi double [ %t0, %entry ], [ %t6.i, %whileBody323.i ]
  %t10.i = fsub double 0.000000e+00, %t2.i
  %t114.i = fcmp olt double %x.addr.0.lcssa.i, %t10.i
  br i1 %t114.i, label %whileBody326.lr.ph.i, label %_zen_std_sin.exit

whileBody326.lr.ph.i:                             ; preds = %whileCond325.preheader.i
  %t13.i = load double, ptr @TAU, align 8
  br label %whileBody326.i

whileBody323.i:                                   ; preds = %whileBody323.i, %whileBody323.lr.ph.i
  %x.addr.02.i = phi double [ %t0, %whileBody323.lr.ph.i ], [ %t6.i, %whileBody323.i ]
  %t6.i = fsub double %x.addr.02.i, %t5.i
  %t3.i = fcmp ogt double %t6.i, %t2.i
  br i1 %t3.i, label %whileBody323.i, label %whileCond325.preheader.i

whileBody326.i:                                   ; preds = %whileBody326.i, %whileBody326.lr.ph.i
  %x.addr.15.i = phi double [ %x.addr.0.lcssa.i, %whileBody326.lr.ph.i ], [ %t14.i, %whileBody326.i ]
  %t14.i = fadd double %t13.i, %x.addr.15.i
  %t11.i = fcmp olt double %t14.i, %t10.i
  br i1 %t11.i, label %whileBody326.i, label %_zen_std_sin.exit

_zen_std_sin.exit:                                ; preds = %whileBody326.i, %whileCond325.preheader.i
  %x.addr.1.lcssa.i = phi double [ %x.addr.0.lcssa.i, %whileCond325.preheader.i ], [ %t14.i, %whileBody326.i ]
  br i1 %t31.i, label %whileBody329.lr.ph.i, label %whileCond331.preheader.i

whileBody329.lr.ph.i:                             ; preds = %_zen_std_sin.exit
  %t5.i12 = load double, ptr @TAU, align 8
  br label %whileBody329.i

whileCond331.preheader.i:                         ; preds = %whileBody329.i, %_zen_std_sin.exit
  %x.addr.0.lcssa.i3 = phi double [ %t0, %_zen_std_sin.exit ], [ %t6.i14, %whileBody329.i ]
  %t114.i5 = fcmp olt double %x.addr.0.lcssa.i3, %t10.i
  br i1 %t114.i5, label %whileBody332.lr.ph.i, label %_zen_std_cos.exit

whileBody332.lr.ph.i:                             ; preds = %whileCond331.preheader.i
  %t13.i8 = load double, ptr @TAU, align 8
  br label %whileBody332.i

whileBody329.i:                                   ; preds = %whileBody329.i, %whileBody329.lr.ph.i
  %x.addr.02.i13 = phi double [ %t0, %whileBody329.lr.ph.i ], [ %t6.i14, %whileBody329.i ]
  %t6.i14 = fsub double %x.addr.02.i13, %t5.i12
  %t3.i15 = fcmp ogt double %t6.i14, %t2.i
  br i1 %t3.i15, label %whileBody329.i, label %whileCond331.preheader.i

whileBody332.i:                                   ; preds = %whileBody332.i, %whileBody332.lr.ph.i
  %x.addr.15.i9 = phi double [ %x.addr.0.lcssa.i3, %whileBody332.lr.ph.i ], [ %t14.i10, %whileBody332.i ]
  %t14.i10 = fadd double %t13.i8, %x.addr.15.i9
  %t11.i11 = fcmp olt double %t14.i10, %t10.i
  br i1 %t11.i11, label %whileBody332.i, label %_zen_std_cos.exit

_zen_std_cos.exit:                                ; preds = %whileBody332.i, %whileCond331.preheader.i
  %x.addr.1.lcssa.i6 = phi double [ %x.addr.0.lcssa.i3, %whileCond331.preheader.i ], [ %t14.i10, %whileBody332.i ]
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
  %t5.i = load i32, ptr @I32_MAX, align 4
  %t2.i = mul i64 %t0.i, 1103515245
  %t4.i = add i64 %t2.i, 12345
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
  %t5 = load i32, ptr @I32_MAX, align 4
  %t2 = mul i64 %t0, 1103515245
  %t4 = add i64 %t2, 12345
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
  %t4 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_9)
  %t5 = tail call i1 @_zen_std_contains(ptr %t1, ptr %t4)
  tail call void @_zen_string_free(ptr %t4)
  br i1 %t5, label %if343, label %whileCond352.preheader

whileCond352.preheader:                           ; preds = %entry
  %t49360 = tail call i32 @strlen(ptr %t1)
  %t50361 = icmp sgt i32 %t49360, 0
  br i1 %t50361, label %whileBody353, label %whileEnd354

if343:                                            ; preds = %entry
  %t8 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t12380 = tail call i32 @strlen(ptr %t1)
  %t13381 = icmp sgt i32 %t12380, 0
  br i1 %t13381, label %whileBody345, label %whileEnd346

whileBody345:                                     ; preds = %if343, %end347
  %t6.0383 = phi ptr [ %t6.1, %end347 ], [ %t8, %if343 ]
  %t9.0382 = phi i32 [ %t38, %end347 ], [ 0, %if343 ]
  %t3.i = tail call i32 @strlen(ptr %t1)
  %t10.i.not = icmp slt i32 %t9.0382, %t3.i
  br i1 %t10.i.not, label %end133.i, label %if137.i

if137.i:                                          ; preds = %whileBody345
  %t12.i = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit

end133.i:                                         ; preds = %whileBody345
  tail call void @_zen_str_check(ptr %t1, i32 %t9.0382)
  %0 = zext nneg i32 %t9.0382 to i64
  %t15.i = getelementptr i8, ptr %t1, i64 %0
  %t16.i = load i8, ptr %t15.i, align 1
  %t17.i = tail call ptr @_zen_char_to_string(i8 %t16.i)
  br label %_zen_std_charAt.exit

_zen_std_charAt.exit:                             ; preds = %if137.i, %end133.i
  %common.ret.op.i = phi ptr [ %t12.i, %if137.i ], [ %t17.i, %end133.i ]
  %t20 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_9)
  %t21 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i, ptr noundef nonnull dereferenceable(1) %t20)
  tail call void @_zen_string_free(ptr nonnull %t20)
  %t22 = icmp eq i32 %t21, 0
  br i1 %t22, label %if348, label %else349

if348:                                            ; preds = %_zen_std_charAt.exit
  %t25 = tail call i1 @_zen_std_match(ptr %t0, ptr %t6.0383)
  br i1 %t25, label %if351, label %end350

common.ret:                                       ; preds = %whileEnd354, %if504, %if502, %if500, %if480, %if471, %whileEnd449, %if446, %if432, %end427, %if428, %if418, %if399, %if394, %if390, %if388, %if384, %if382, %if378, %if373, %whileEnd365, %if367, %if362, %if358, %if351, %whileEnd346
  %common.ret.op = phi i1 [ %t43, %whileEnd346 ], [ true, %if351 ], [ false, %if358 ], [ true, %if362 ], [ true, %if367 ], [ false, %whileEnd365 ], [ false, %if373 ], [ false, %if378 ], [ false, %if382 ], [ false, %if384 ], [ false, %if388 ], [ false, %if390 ], [ false, %if394 ], [ false, %if399 ], [ false, %if418 ], [ false, %if428 ], [ %t366, %end427 ], [ false, %if432 ], [ false, %if446 ], [ %t478, %whileEnd449 ], [ %t490, %if471 ], [ false, %if480 ], [ false, %if500 ], [ false, %if502 ], [ false, %if504 ], [ %t625, %whileEnd354 ]
  ret i1 %common.ret.op

if351:                                            ; preds = %if348
  tail call void @zen_release(ptr nonnull %common.ret.op.i)
  tail call void @zen_release(ptr %t6.0383)
  br label %common.ret

end350:                                           ; preds = %if348
  %t29 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %end347

else349:                                          ; preds = %_zen_std_charAt.exit
  %t34 = tail call ptr @_str_concat(ptr %t6.0383, ptr nonnull %common.ret.op.i)
  br label %end347

end347:                                           ; preds = %else349, %end350
  %t6.1 = phi ptr [ %t29, %end350 ], [ %t34, %else349 ]
  tail call void @zen_release(ptr %t6.0383)
  %t38 = add nuw nsw i32 %t9.0382, 1
  tail call void @zen_release(ptr nonnull %common.ret.op.i)
  %t12 = tail call i32 @strlen(ptr %t1)
  %t13 = icmp slt i32 %t38, %t12
  br i1 %t13, label %whileBody345, label %whileEnd346

whileEnd346:                                      ; preds = %end347, %if343
  %t6.0.lcssa = phi ptr [ %t8, %if343 ], [ %t6.1, %end347 ]
  %t43 = tail call i1 @_zen_std_match(ptr %t0, ptr %t6.0.lcssa)
  tail call void @zen_release(ptr %t6.0.lcssa)
  br label %common.ret

whileBody353:                                     ; preds = %whileCond352.preheader, %whileCond352.backedge
  %t45.0365 = phi i32 [ %t45.0.be, %whileCond352.backedge ], [ 0, %whileCond352.preheader ]
  %t46.0362 = phi i32 [ %t46.0.be, %whileCond352.backedge ], [ 0, %whileCond352.preheader ]
  %t3.i69 = tail call i32 @strlen(ptr %t1)
  %t7.i70 = icmp slt i32 %t46.0362, 0
  %t10.i71 = icmp sge i32 %t46.0362, %t3.i69
  %t5.i72 = select i1 %t7.i70, i1 true, i1 %t10.i71
  br i1 %t5.i72, label %if137.i78, label %end133.i73

if137.i78:                                        ; preds = %whileBody353
  %t12.i79 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit80

end133.i73:                                       ; preds = %whileBody353
  tail call void @_zen_str_check(ptr %t1, i32 %t46.0362)
  %1 = zext nneg i32 %t46.0362 to i64
  %t15.i74 = getelementptr i8, ptr %t1, i64 %1
  %t16.i75 = load i8, ptr %t15.i74, align 1
  %t17.i76 = tail call ptr @_zen_char_to_string(i8 %t16.i75)
  br label %_zen_std_charAt.exit80

_zen_std_charAt.exit80:                           ; preds = %if137.i78, %end133.i73
  %common.ret.op.i77 = phi ptr [ %t12.i79, %if137.i78 ], [ %t17.i76, %end133.i73 ]
  %t57 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_10)
  %t58 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i77, ptr noundef nonnull dereferenceable(1) %t57)
  tail call void @_zen_string_free(ptr nonnull %t57)
  %t59 = icmp eq i32 %t58, 0
  br i1 %t59, label %if356, label %end355

if356:                                            ; preds = %_zen_std_charAt.exit80
  %t62 = tail call i32 @strlen(ptr %t0)
  %t63.not = icmp slt i32 %t45.0365, %t62
  br i1 %t63.not, label %end357, label %if358

if358:                                            ; preds = %if356
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end357:                                           ; preds = %if356
  %t69 = add nsw i32 %t46.0362, 1
  br label %whileCond352.backedge

whileCond352.backedge:                            ; preds = %end357, %end374, %end383, %end389, %end395, %end499, %end503
  %t46.0.be = phi i32 [ %t69, %end357 ], [ %t157, %end374 ], [ %t189, %end383 ], [ %t221, %end389 ], [ %t259, %end395 ], [ %t598, %end499 ], [ %t619, %end503 ]
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  %t45.0.be = add i32 %t45.0365, 1
  %t49 = tail call i32 @strlen(ptr %t1)
  %t50 = icmp slt i32 %t46.0.be, %t49
  br i1 %t50, label %whileBody353, label %whileEnd354

end355:                                           ; preds = %_zen_std_charAt.exit80
  %t74 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_11)
  %t75 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i77, ptr noundef nonnull dereferenceable(1) %t74)
  tail call void @_zen_string_free(ptr nonnull %t74)
  %t76 = icmp eq i32 %t75, 0
  br i1 %t76, label %if360, label %end359

if360:                                            ; preds = %end355
  %t80 = tail call i32 @strlen(ptr %t1)
  %t78 = add nsw i32 %t46.0362, 1
  %t81.not = icmp slt i32 %t78, %t80
  br i1 %t81.not, label %whileCond363.preheader, label %if362

whileCond363.preheader:                           ; preds = %if360
  %t87377 = tail call i32 @strlen(ptr %t0)
  %t88.not378 = icmp sgt i32 %t45.0365, %t87377
  br i1 %t88.not378, label %whileEnd365, label %whileBody364

if362:                                            ; preds = %if360
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

whileBody364:                                     ; preds = %whileCond363.preheader, %end366
  %t83.0379 = phi i32 [ %t109, %end366 ], [ %t45.0365, %whileCond363.preheader ]
  %t92 = tail call i32 @strlen(ptr %t0)
  %t93 = tail call ptr @_zen_std_slice(ptr %t0, i32 %t83.0379, i32 %t92)
  %t99 = tail call i32 @strlen(ptr %t1)
  %t100 = tail call ptr @_zen_std_slice(ptr %t1, i32 %t78, i32 %t99)
  %t104 = tail call i1 @_zen_std_match(ptr %t93, ptr %t100)
  br i1 %t104, label %if367, label %end366

if367:                                            ; preds = %whileBody364
  tail call void @zen_release(ptr %t100)
  tail call void @zen_release(ptr %t93)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end366:                                           ; preds = %whileBody364
  %t109 = add i32 %t83.0379, 1
  tail call void @zen_release(ptr %t100)
  tail call void @zen_release(ptr %t93)
  %t87 = tail call i32 @strlen(ptr %t0)
  %t88.not = icmp sgt i32 %t109, %t87
  br i1 %t88.not, label %whileEnd365, label %whileBody364

whileEnd365:                                      ; preds = %end366, %whileCond363.preheader
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end359:                                           ; preds = %end355
  %t116 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_12)
  %t117 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i77, ptr noundef nonnull dereferenceable(1) %t116)
  tail call void @_zen_string_free(ptr nonnull %t116)
  %t118 = icmp eq i32 %t117, 0
  br i1 %t118, label %if369, label %end368

if369:                                            ; preds = %end359
  %t121 = add nsw i32 %t46.0362, 1
  %t3.i81 = tail call i32 @strlen(ptr %t1)
  %t7.i82 = icmp slt i32 %t46.0362, -1
  %t10.i83 = icmp sge i32 %t121, %t3.i81
  %t5.i84 = select i1 %t7.i82, i1 true, i1 %t10.i83
  br i1 %t5.i84, label %if137.i90, label %end133.i85

if137.i90:                                        ; preds = %if369
  %t12.i91 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit92

end133.i85:                                       ; preds = %if369
  tail call void @_zen_str_check(ptr %t1, i32 %t121)
  %2 = zext nneg i32 %t121 to i64
  %t15.i86 = getelementptr i8, ptr %t1, i64 %2
  %t16.i87 = load i8, ptr %t15.i86, align 1
  %t17.i88 = tail call ptr @_zen_char_to_string(i8 %t16.i87)
  br label %_zen_std_charAt.exit92

_zen_std_charAt.exit92:                           ; preds = %if137.i90, %end133.i85
  %common.ret.op.i89 = phi ptr [ %t12.i91, %if137.i90 ], [ %t17.i88, %end133.i85 ]
  %t126 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_13)
  %t127 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i89, ptr noundef nonnull dereferenceable(1) %t126)
  tail call void @_zen_string_free(ptr nonnull %t126)
  %t128 = icmp eq i32 %t127, 0
  br i1 %t128, label %if371, label %end370

if371:                                            ; preds = %_zen_std_charAt.exit92
  %t131 = tail call i32 @strlen(ptr %t0)
  %t132.not = icmp slt i32 %t45.0365, %t131
  br i1 %t132.not, label %end372, label %if373

if373:                                            ; preds = %if371
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end372:                                           ; preds = %if371
  %t3.i93 = tail call i32 @strlen(ptr %t0)
  %t7.i94 = icmp slt i32 %t45.0365, 0
  %t10.i95 = icmp sge i32 %t45.0365, %t3.i93
  %t5.i96 = select i1 %t7.i94, i1 true, i1 %t10.i95
  br i1 %t5.i96, label %if137.i102, label %end133.i97

if137.i102:                                       ; preds = %end372
  %t12.i103 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit104

end133.i97:                                       ; preds = %end372
  tail call void @_zen_str_check(ptr %t0, i32 %t45.0365)
  %3 = zext nneg i32 %t45.0365 to i64
  %t15.i98 = getelementptr i8, ptr %t0, i64 %3
  %t16.i99 = load i8, ptr %t15.i98, align 1
  %t17.i100 = tail call ptr @_zen_char_to_string(i8 %t16.i99)
  br label %_zen_std_charAt.exit104

_zen_std_charAt.exit104:                          ; preds = %if137.i102, %end133.i97
  %common.ret.op.i101 = phi ptr [ %t12.i103, %if137.i102 ], [ %t17.i100, %end133.i97 ]
  %t142 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_14)
  %t143 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i101, ptr noundef nonnull dereferenceable(1) %t142)
  tail call void @_zen_string_free(ptr nonnull %t142)
  %t144 = icmp slt i32 %t143, 0
  br i1 %t144, label %if378, label %rhs375

rhs375:                                           ; preds = %_zen_std_charAt.exit104
  %t147 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_15)
  %t148 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i101, ptr noundef nonnull dereferenceable(1) %t147)
  tail call void @_zen_string_free(ptr nonnull %t147)
  %t149 = icmp sgt i32 %t148, 0
  br i1 %t149, label %if378, label %end374

if378:                                            ; preds = %_zen_std_charAt.exit104, %rhs375
  tail call void @zen_release(ptr nonnull %common.ret.op.i101)
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end374:                                           ; preds = %rhs375
  %t157 = add i32 %t46.0362, 2
  tail call void @zen_release(ptr nonnull %common.ret.op.i101)
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  br label %whileCond352.backedge

end370:                                           ; preds = %_zen_std_charAt.exit92
  %t164 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_1)
  %t165 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i89, ptr noundef nonnull dereferenceable(1) %t164)
  tail call void @_zen_string_free(ptr nonnull %t164)
  %t166 = icmp eq i32 %t165, 0
  br i1 %t166, label %if380, label %end379

if380:                                            ; preds = %end370
  %t169 = tail call i32 @strlen(ptr %t0)
  %t170.not = icmp slt i32 %t45.0365, %t169
  br i1 %t170.not, label %end381, label %if382

if382:                                            ; preds = %if380
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end381:                                           ; preds = %if380
  %t3.i105 = tail call i32 @strlen(ptr %t0)
  %t7.i106 = icmp slt i32 %t45.0365, 0
  %t10.i107 = icmp sge i32 %t45.0365, %t3.i105
  %t5.i108 = select i1 %t7.i106, i1 true, i1 %t10.i107
  br i1 %t5.i108, label %if137.i114, label %end133.i109

if137.i114:                                       ; preds = %end381
  %t12.i115 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit116

end133.i109:                                      ; preds = %end381
  tail call void @_zen_str_check(ptr %t0, i32 %t45.0365)
  %4 = zext nneg i32 %t45.0365 to i64
  %t15.i110 = getelementptr i8, ptr %t0, i64 %4
  %t16.i111 = load i8, ptr %t15.i110, align 1
  %t17.i112 = tail call ptr @_zen_char_to_string(i8 %t16.i111)
  br label %_zen_std_charAt.exit116

_zen_std_charAt.exit116:                          ; preds = %if137.i114, %end133.i109
  %common.ret.op.i113 = phi ptr [ %t12.i115, %if137.i114 ], [ %t17.i112, %end133.i109 ]
  %t178 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_16)
  %t180 = tail call i1 @_zen_std_contains(ptr %t178, ptr %common.ret.op.i113)
  tail call void @_zen_string_free(ptr %t178)
  br i1 %t180, label %end383, label %if384

if384:                                            ; preds = %_zen_std_charAt.exit116
  tail call void @zen_release(ptr %common.ret.op.i113)
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end383:                                           ; preds = %_zen_std_charAt.exit116
  %t189 = add i32 %t46.0362, 2
  tail call void @zen_release(ptr %common.ret.op.i113)
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  br label %whileCond352.backedge

end379:                                           ; preds = %end370
  %t196 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_17)
  %t197 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i89, ptr noundef nonnull dereferenceable(1) %t196)
  tail call void @_zen_string_free(ptr nonnull %t196)
  %t198 = icmp eq i32 %t197, 0
  br i1 %t198, label %if386, label %end385

if386:                                            ; preds = %end379
  %t201 = tail call i32 @strlen(ptr %t0)
  %t202.not = icmp slt i32 %t45.0365, %t201
  br i1 %t202.not, label %end387, label %if388

if388:                                            ; preds = %if386
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end387:                                           ; preds = %if386
  %t3.i117 = tail call i32 @strlen(ptr %t0)
  %t7.i118 = icmp slt i32 %t45.0365, 0
  %t10.i119 = icmp sge i32 %t45.0365, %t3.i117
  %t5.i120 = select i1 %t7.i118, i1 true, i1 %t10.i119
  br i1 %t5.i120, label %if137.i126, label %end133.i121

if137.i126:                                       ; preds = %end387
  %t12.i127 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit128

end133.i121:                                      ; preds = %end387
  tail call void @_zen_str_check(ptr %t0, i32 %t45.0365)
  %5 = zext nneg i32 %t45.0365 to i64
  %t15.i122 = getelementptr i8, ptr %t0, i64 %5
  %t16.i123 = load i8, ptr %t15.i122, align 1
  %t17.i124 = tail call ptr @_zen_char_to_string(i8 %t16.i123)
  br label %_zen_std_charAt.exit128

_zen_std_charAt.exit128:                          ; preds = %if137.i126, %end133.i121
  %common.ret.op.i125 = phi ptr [ %t12.i127, %if137.i126 ], [ %t17.i124, %end133.i121 ]
  %t210 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_18)
  %t212 = tail call i1 @_zen_std_contains(ptr %t210, ptr %common.ret.op.i125)
  tail call void @_zen_string_free(ptr %t210)
  br i1 %t212, label %end389, label %if390

if390:                                            ; preds = %_zen_std_charAt.exit128
  tail call void @zen_release(ptr %common.ret.op.i125)
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end389:                                           ; preds = %_zen_std_charAt.exit128
  %t221 = add i32 %t46.0362, 2
  tail call void @zen_release(ptr %common.ret.op.i125)
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  br label %whileCond352.backedge

end385:                                           ; preds = %end379
  %t228 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_19)
  %t229 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i89, ptr noundef nonnull dereferenceable(1) %t228)
  tail call void @_zen_string_free(ptr nonnull %t228)
  %t230 = icmp eq i32 %t229, 0
  br i1 %t230, label %if392, label %end391

if392:                                            ; preds = %end385
  %t233 = tail call i32 @strlen(ptr %t0)
  %t234.not = icmp slt i32 %t45.0365, %t233
  br i1 %t234.not, label %end393, label %if394

if394:                                            ; preds = %if392
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end393:                                           ; preds = %if392
  %t3.i129 = tail call i32 @strlen(ptr %t0)
  %t7.i130 = icmp slt i32 %t45.0365, 0
  %t10.i131 = icmp sge i32 %t45.0365, %t3.i129
  %t5.i132 = select i1 %t7.i130, i1 true, i1 %t10.i131
  br i1 %t5.i132, label %if137.i138, label %end133.i133

if137.i138:                                       ; preds = %end393
  %t12.i139 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit140

end133.i133:                                      ; preds = %end393
  tail call void @_zen_str_check(ptr %t0, i32 %t45.0365)
  %6 = zext nneg i32 %t45.0365 to i64
  %t15.i134 = getelementptr i8, ptr %t0, i64 %6
  %t16.i135 = load i8, ptr %t15.i134, align 1
  %t17.i136 = tail call ptr @_zen_char_to_string(i8 %t16.i135)
  br label %_zen_std_charAt.exit140

_zen_std_charAt.exit140:                          ; preds = %if137.i138, %end133.i133
  %common.ret.op.i137 = phi ptr [ %t12.i139, %if137.i138 ], [ %t17.i136, %end133.i133 ]
  %t244 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_5)
  %t245 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i137, ptr noundef nonnull dereferenceable(1) %t244)
  tail call void @_zen_string_free(ptr nonnull %t244)
  %t246.not = icmp eq i32 %t245, 0
  br i1 %t246.not, label %end395, label %rhs396

rhs396:                                           ; preds = %_zen_std_charAt.exit140
  %t249 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_7)
  %t250 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i137, ptr noundef nonnull dereferenceable(1) %t249)
  tail call void @_zen_string_free(ptr nonnull %t249)
  %t251.not = icmp eq i32 %t250, 0
  br i1 %t251.not, label %end395, label %if399

if399:                                            ; preds = %rhs396
  tail call void @zen_release(ptr nonnull %common.ret.op.i137)
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end395:                                           ; preds = %_zen_std_charAt.exit140, %rhs396
  %t259 = add i32 %t46.0362, 2
  tail call void @zen_release(ptr nonnull %common.ret.op.i137)
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  br label %whileCond352.backedge

end391:                                           ; preds = %end385
  tail call void @zen_release(ptr nonnull %common.ret.op.i89)
  br label %end368

end368:                                           ; preds = %end391, %end359
  %t267 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_20)
  %t268 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i77, ptr noundef nonnull dereferenceable(1) %t267)
  tail call void @_zen_string_free(ptr nonnull %t267)
  %t269 = icmp eq i32 %t268, 0
  br i1 %t269, label %if401, label %end400

if401:                                            ; preds = %end368
  %t272 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t277342 = tail call i32 @strlen(ptr %t1)
  %t278343 = icmp slt i32 %t46.0362, %t277342
  br i1 %t278343, label %whileBody403, label %whileEnd404

whileBody403:                                     ; preds = %if401, %end405
  %t270.0345 = phi ptr [ %t297, %end405 ], [ %t272, %if401 ]
  %t273.0344 = phi i32 [ %t301, %end405 ], [ %t46.0362, %if401 ]
  %t3.i141 = tail call i32 @strlen(ptr %t1)
  %t7.i142 = icmp slt i32 %t273.0344, 0
  %t10.i143 = icmp sge i32 %t273.0344, %t3.i141
  %t5.i144 = select i1 %t7.i142, i1 true, i1 %t10.i143
  br i1 %t5.i144, label %if137.i150, label %end133.i145

if137.i150:                                       ; preds = %whileBody403
  %t12.i151 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit152

end133.i145:                                      ; preds = %whileBody403
  tail call void @_zen_str_check(ptr %t1, i32 %t273.0344)
  %7 = zext nneg i32 %t273.0344 to i64
  %t15.i146 = getelementptr i8, ptr %t1, i64 %7
  %t16.i147 = load i8, ptr %t15.i146, align 1
  %t17.i148 = tail call ptr @_zen_char_to_string(i8 %t16.i147)
  br label %_zen_std_charAt.exit152

_zen_std_charAt.exit152:                          ; preds = %if137.i150, %end133.i145
  %common.ret.op.i149 = phi ptr [ %t12.i151, %if137.i150 ], [ %t17.i148, %end133.i145 ]
  %t286 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_5)
  %t287 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i149, ptr noundef nonnull dereferenceable(1) %t286)
  tail call void @_zen_string_free(ptr nonnull %t286)
  %t288 = icmp eq i32 %t287, 0
  br i1 %t288, label %if409, label %rhs406

rhs406:                                           ; preds = %_zen_std_charAt.exit152
  %t291 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_9)
  %t292 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i149, ptr noundef nonnull dereferenceable(1) %t291)
  tail call void @_zen_string_free(ptr nonnull %t291)
  %t293 = icmp eq i32 %t292, 0
  br i1 %t293, label %if409, label %end405

if409:                                            ; preds = %_zen_std_charAt.exit152, %rhs406
  tail call void @zen_release(ptr nonnull %common.ret.op.i149)
  br label %whileEnd404

end405:                                           ; preds = %rhs406
  %t297 = tail call ptr @_str_concat(ptr %t270.0345, ptr nonnull %common.ret.op.i149)
  tail call void @zen_release(ptr %t270.0345)
  %t301 = add nsw i32 %t273.0344, 1
  tail call void @zen_release(ptr nonnull %common.ret.op.i149)
  %t277 = tail call i32 @strlen(ptr %t1)
  %t278 = icmp slt i32 %t301, %t277
  br i1 %t278, label %whileBody403, label %whileEnd404

whileEnd404:                                      ; preds = %end405, %if401, %if409
  %t270.0266 = phi ptr [ %t270.0345, %if409 ], [ %t272, %if401 ], [ %t297, %end405 ]
  %t306 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_21)
  %t307 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t270.0266, ptr noundef nonnull dereferenceable(1) %t306)
  tail call void @_zen_string_free(ptr nonnull %t306)
  %t308 = icmp eq i32 %t307, 0
  br i1 %t308, label %if411, label %end410

if411:                                            ; preds = %whileEnd404
  %t314 = tail call i32 @strlen(ptr %t0)
  %t315 = icmp slt i32 %t45.0365, %t314
  br i1 %t315, label %rhs413, label %end412

rhs413:                                           ; preds = %if411
  %t318 = tail call ptr @_zen_std_charAt(ptr %t0, i32 %t45.0365)
  %t320 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_22)
  %t321 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t318, ptr noundef nonnull dereferenceable(1) %t320)
  tail call void @_zen_string_free(ptr nonnull %t318)
  tail call void @_zen_string_free(ptr nonnull %t320)
  %t322 = icmp eq i32 %t321, 0
  %t324 = zext i1 %t322 to i32
  %spec.select = add nsw i32 %t45.0365, %t324
  br label %end412

end412:                                           ; preds = %rhs413, %if411
  %t45.1 = phi i32 [ %t45.0365, %if411 ], [ %spec.select, %rhs413 ]
  %t328 = tail call i32 @strlen(ptr %t0)
  %t329.not = icmp slt i32 %t45.1, %t328
  br i1 %t329.not, label %whileCond419.preheader, label %if418

whileCond419.preheader:                           ; preds = %end412
  %t336373 = tail call i32 @strlen(ptr %t0)
  %t337374 = icmp slt i32 %t45.1, %t336373
  br i1 %t337374, label %whileBody420, label %if428

if418:                                            ; preds = %end412
  tail call void @zen_release(ptr nonnull %t270.0266)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

whileBody420:                                     ; preds = %whileCond419.preheader, %end422
  %t45.2375 = phi i32 [ %t355, %end422 ], [ %t45.1, %whileCond419.preheader ]
  %t3.i153 = tail call i32 @strlen(ptr %t0)
  %t7.i154 = icmp slt i32 %t45.2375, 0
  %t10.i155 = icmp sge i32 %t45.2375, %t3.i153
  %t5.i156 = select i1 %t7.i154, i1 true, i1 %t10.i155
  br i1 %t5.i156, label %if137.i162, label %end133.i157

if137.i162:                                       ; preds = %whileBody420
  %t12.i163 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit164

end133.i157:                                      ; preds = %whileBody420
  tail call void @_zen_str_check(ptr %t0, i32 %t45.2375)
  %8 = zext nneg i32 %t45.2375 to i64
  %t15.i158 = getelementptr i8, ptr %t0, i64 %8
  %t16.i159 = load i8, ptr %t15.i158, align 1
  %t17.i160 = tail call ptr @_zen_char_to_string(i8 %t16.i159)
  br label %_zen_std_charAt.exit164

_zen_std_charAt.exit164:                          ; preds = %if137.i162, %end133.i157
  %common.ret.op.i161 = phi ptr [ %t12.i163, %if137.i162 ], [ %t17.i160, %end133.i157 ]
  %t345 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_14)
  %t346 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i161, ptr noundef nonnull dereferenceable(1) %t345)
  tail call void @_zen_string_free(ptr nonnull %t345)
  %t347 = icmp slt i32 %t346, 0
  br i1 %t347, label %if426, label %rhs423

rhs423:                                           ; preds = %_zen_std_charAt.exit164
  %t350 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_15)
  %t351 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i161, ptr noundef nonnull dereferenceable(1) %t350)
  tail call void @_zen_string_free(ptr nonnull %t350)
  %t352 = icmp sgt i32 %t351, 0
  br i1 %t352, label %if426, label %end422

if426:                                            ; preds = %_zen_std_charAt.exit164, %rhs423
  tail call void @zen_release(ptr nonnull %common.ret.op.i161)
  br label %whileEnd421

end422:                                           ; preds = %rhs423
  %t355 = add nsw i32 %t45.2375, 1
  tail call void @zen_release(ptr nonnull %common.ret.op.i161)
  %t336 = tail call i32 @strlen(ptr %t0)
  %t337 = icmp slt i32 %t355, %t336
  br i1 %t337, label %whileBody420, label %whileEnd421

whileEnd421:                                      ; preds = %end422, %if426
  %t45.2262 = phi i32 [ %t45.2375, %if426 ], [ %t355, %end422 ]
  %t360.not = icmp sgt i32 %t45.2262, %t45.1
  br i1 %t360.not, label %end427, label %if428

if428:                                            ; preds = %whileCond419.preheader, %whileEnd421
  tail call void @zen_release(ptr nonnull %t270.0266)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end427:                                           ; preds = %whileEnd421
  %t365 = tail call i32 @strlen(ptr %t0)
  %t366 = icmp eq i32 %t45.2262, %t365
  tail call void @zen_release(ptr nonnull %t270.0266)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end410:                                           ; preds = %whileEnd404
  %t371 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_23)
  %t372 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t270.0266, ptr noundef nonnull dereferenceable(1) %t371)
  tail call void @_zen_string_free(ptr nonnull %t371)
  %t373 = icmp eq i32 %t372, 0
  br i1 %t373, label %if430, label %end429

if430:                                            ; preds = %end410
  %t376 = tail call i32 @strlen(ptr %t0)
  %t377.not = icmp slt i32 %t45.0365, %t376
  br i1 %t377.not, label %end431, label %if432

if432:                                            ; preds = %if430
  tail call void @zen_release(ptr nonnull %t270.0266)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end431:                                           ; preds = %if430
  %t382 = tail call ptr @_zen_std_charAt(ptr %t0, i32 %t45.0365)
  %t389 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_1)
  %t390 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t382, ptr noundef nonnull dereferenceable(1) %t389)
  tail call void @_zen_string_free(ptr nonnull %t389)
  %t391 = icmp sgt i32 %t390, -1
  br i1 %t391, label %rhs440, label %rhs437

rhs440:                                           ; preds = %end431
  %t394 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_2)
  %t395 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t382, ptr noundef nonnull dereferenceable(1) %t394)
  tail call void @_zen_string_free(ptr nonnull %t394)
  %t396 = icmp slt i32 %t395, 1
  br i1 %t396, label %end433, label %rhs437

rhs437:                                           ; preds = %end431, %rhs440
  %t400 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_3)
  %t401 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t382, ptr noundef nonnull dereferenceable(1) %t400)
  tail call void @_zen_string_free(ptr nonnull %t400)
  %t402 = icmp sgt i32 %t401, -1
  br i1 %t402, label %rhs443, label %rhs434

rhs443:                                           ; preds = %rhs437
  %t405 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_4)
  %t406 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t382, ptr noundef nonnull dereferenceable(1) %t405)
  tail call void @_zen_string_free(ptr nonnull %t405)
  %t407 = icmp slt i32 %t406, 1
  br i1 %t407, label %end433, label %rhs434

rhs434:                                           ; preds = %rhs437, %rhs443
  %t410 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_24)
  %t411 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t382, ptr noundef nonnull dereferenceable(1) %t410)
  tail call void @_zen_string_free(ptr nonnull %t410)
  %t412.not = icmp eq i32 %t411, 0
  br i1 %t412.not, label %end433, label %if446

if446:                                            ; preds = %rhs434
  tail call void @zen_release(ptr nonnull %t382)
  tail call void @zen_release(ptr nonnull %t270.0266)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end433:                                           ; preds = %rhs440, %rhs443, %rhs434
  %t45.3367 = add nsw i32 %t45.0365, 1
  %t422368 = tail call i32 @strlen(ptr %t0)
  %t423369 = icmp slt i32 %t45.3367, %t422368
  br i1 %t423369, label %whileBody448, label %whileEnd449

whileBody448:                                     ; preds = %end433, %end450
  %t45.3371 = phi i32 [ %t45.3, %end450 ], [ %t45.3367, %end433 ]
  %t45.3.in370 = phi i32 [ %t45.3371, %end450 ], [ %t45.0365, %end433 ]
  %t3.i165 = tail call i32 @strlen(ptr %t0)
  %t7.i166 = icmp slt i32 %t45.3.in370, -1
  %t10.i167 = icmp sge i32 %t45.3371, %t3.i165
  %t5.i168 = select i1 %t7.i166, i1 true, i1 %t10.i167
  br i1 %t5.i168, label %if137.i174, label %end133.i169

if137.i174:                                       ; preds = %whileBody448
  %t12.i175 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit176

end133.i169:                                      ; preds = %whileBody448
  tail call void @_zen_str_check(ptr %t0, i32 %t45.3371)
  %9 = zext nneg i32 %t45.3371 to i64
  %t15.i170 = getelementptr i8, ptr %t0, i64 %9
  %t16.i171 = load i8, ptr %t15.i170, align 1
  %t17.i172 = tail call ptr @_zen_char_to_string(i8 %t16.i171)
  br label %_zen_std_charAt.exit176

_zen_std_charAt.exit176:                          ; preds = %if137.i174, %end133.i169
  %common.ret.op.i173 = phi ptr [ %t12.i175, %if137.i174 ], [ %t17.i172, %end133.i169 ]
  %t434 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_1)
  %t435 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i173, ptr noundef nonnull dereferenceable(1) %t434)
  tail call void @_zen_string_free(ptr nonnull %t434)
  %t436 = icmp sgt i32 %t435, -1
  br i1 %t436, label %rhs460, label %rhs457

rhs460:                                           ; preds = %_zen_std_charAt.exit176
  %t439 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_2)
  %t440 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i173, ptr noundef nonnull dereferenceable(1) %t439)
  tail call void @_zen_string_free(ptr nonnull %t439)
  %t441 = icmp slt i32 %t440, 1
  br i1 %t441, label %end450, label %rhs457

rhs457:                                           ; preds = %_zen_std_charAt.exit176, %rhs460
  %t445 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_3)
  %t446 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i173, ptr noundef nonnull dereferenceable(1) %t445)
  tail call void @_zen_string_free(ptr nonnull %t445)
  %t447 = icmp sgt i32 %t446, -1
  br i1 %t447, label %rhs463, label %rhs454

rhs463:                                           ; preds = %rhs457
  %t450 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_4)
  %t451 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i173, ptr noundef nonnull dereferenceable(1) %t450)
  tail call void @_zen_string_free(ptr nonnull %t450)
  %t452 = icmp slt i32 %t451, 1
  br i1 %t452, label %end450, label %rhs454

rhs454:                                           ; preds = %rhs457, %rhs463
  %t456 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_14)
  %t457 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i173, ptr noundef nonnull dereferenceable(1) %t456)
  tail call void @_zen_string_free(ptr nonnull %t456)
  %t458 = icmp sgt i32 %t457, -1
  br i1 %t458, label %rhs466, label %rhs451

rhs466:                                           ; preds = %rhs454
  %t461 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_15)
  %t462 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i173, ptr noundef nonnull dereferenceable(1) %t461)
  tail call void @_zen_string_free(ptr nonnull %t461)
  %t463 = icmp slt i32 %t462, 1
  br i1 %t463, label %end450, label %rhs451

rhs451:                                           ; preds = %rhs454, %rhs466
  %t466 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_24)
  %t467 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i173, ptr noundef nonnull dereferenceable(1) %t466)
  tail call void @_zen_string_free(ptr nonnull %t466)
  %t468.not = icmp eq i32 %t467, 0
  br i1 %t468.not, label %end450, label %if469

if469:                                            ; preds = %rhs451
  tail call void @zen_release(ptr nonnull %common.ret.op.i173)
  br label %whileEnd449

end450:                                           ; preds = %rhs460, %rhs463, %rhs466, %rhs451
  tail call void @zen_release(ptr nonnull %common.ret.op.i173)
  %t45.3 = add nsw i32 %t45.3371, 1
  %t422 = tail call i32 @strlen(ptr %t0)
  %t423 = icmp slt i32 %t45.3, %t422
  br i1 %t423, label %whileBody448, label %whileEnd449

whileEnd449:                                      ; preds = %end450, %end433, %if469
  %t45.3264 = phi i32 [ %t45.3371, %if469 ], [ %t45.3367, %end433 ], [ %t45.3, %end450 ]
  %t477 = tail call i32 @strlen(ptr %t0)
  %t478 = icmp eq i32 %t45.3264, %t477
  tail call void @zen_release(ptr nonnull %t382)
  tail call void @zen_release(ptr nonnull %t270.0266)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end429:                                           ; preds = %end410
  %t484 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_25)
  %t485 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t270.0266, ptr noundef nonnull dereferenceable(1) %t484)
  tail call void @_zen_string_free(ptr nonnull %t484)
  %t486 = icmp eq i32 %t485, 0
  br i1 %t486, label %if471, label %end470

if471:                                            ; preds = %end429
  %t489 = tail call i32 @strlen(ptr %t0)
  %t490 = icmp slt i32 %t45.0365, %t489
  tail call void @zen_release(ptr nonnull %t270.0266)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end470:                                           ; preds = %end429
  tail call void @zen_release(ptr nonnull %t270.0266)
  br label %end400

end400:                                           ; preds = %end470, %end368
  %t496 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_26)
  %t497 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i77, ptr noundef nonnull dereferenceable(1) %t496)
  tail call void @_zen_string_free(ptr nonnull %t496)
  %t498 = icmp eq i32 %t497, 0
  br i1 %t498, label %if473, label %end472

if473:                                            ; preds = %end400
  %t501 = add i32 %t46.0362, 1
  %t504346 = tail call i32 @strlen(ptr %t1)
  %t505347 = icmp slt i32 %t501, %t504346
  br i1 %t505347, label %whileBody475, label %whileEnd476

whileBody475:                                     ; preds = %if473, %end477
  %t499.0348 = phi i32 [ %t514, %end477 ], [ %t501, %if473 ]
  %t3.i177 = tail call i32 @strlen(ptr %t1)
  %t7.i178 = icmp slt i32 %t499.0348, 0
  %t10.i179 = icmp sge i32 %t499.0348, %t3.i177
  %t5.i180 = select i1 %t7.i178, i1 true, i1 %t10.i179
  br i1 %t5.i180, label %if137.i186, label %end133.i181

if137.i186:                                       ; preds = %whileBody475
  %t12.i187 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit188

end133.i181:                                      ; preds = %whileBody475
  tail call void @_zen_str_check(ptr %t1, i32 %t499.0348)
  %10 = zext nneg i32 %t499.0348 to i64
  %t15.i182 = getelementptr i8, ptr %t1, i64 %10
  %t16.i183 = load i8, ptr %t15.i182, align 1
  %t17.i184 = tail call ptr @_zen_char_to_string(i8 %t16.i183)
  br label %_zen_std_charAt.exit188

_zen_std_charAt.exit188:                          ; preds = %if137.i186, %end133.i181
  %common.ret.op.i185 = phi ptr [ %t12.i187, %if137.i186 ], [ %t17.i184, %end133.i181 ]
  %t510 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_27)
  %t511 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i185, ptr noundef nonnull dereferenceable(1) %t510)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i185)
  tail call void @_zen_string_free(ptr nonnull %t510)
  %t512 = icmp eq i32 %t511, 0
  br i1 %t512, label %whileEnd476, label %end477

end477:                                           ; preds = %_zen_std_charAt.exit188
  %t514 = add nsw i32 %t499.0348, 1
  %t504 = tail call i32 @strlen(ptr %t1)
  %t505 = icmp slt i32 %t514, %t504
  br i1 %t505, label %whileBody475, label %whileEnd476

whileEnd476:                                      ; preds = %end477, %_zen_std_charAt.exit188, %if473
  %t499.0.lcssa = phi i32 [ %t501, %if473 ], [ %t499.0348, %_zen_std_charAt.exit188 ], [ %t514, %end477 ]
  %t520 = tail call ptr @_zen_std_slice(ptr %t1, i32 %t501, i32 %t499.0.lcssa)
  %t524 = tail call i32 @strlen(ptr %t0)
  %t525.not = icmp slt i32 %t45.0365, %t524
  br i1 %t525.not, label %end479, label %if480

if480:                                            ; preds = %whileEnd476
  tail call void @zen_release(ptr %t520)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end479:                                           ; preds = %whileEnd476
  %t3.i189 = tail call i32 @strlen(ptr %t0)
  %t7.i190 = icmp slt i32 %t45.0365, 0
  %t10.i191 = icmp sge i32 %t45.0365, %t3.i189
  %t5.i192 = select i1 %t7.i190, i1 true, i1 %t10.i191
  br i1 %t5.i192, label %if137.i198, label %end133.i193

if137.i198:                                       ; preds = %end479
  %t12.i199 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit200

end133.i193:                                      ; preds = %end479
  tail call void @_zen_str_check(ptr %t0, i32 %t45.0365)
  %11 = zext nneg i32 %t45.0365 to i64
  %t15.i194 = getelementptr i8, ptr %t0, i64 %11
  %t16.i195 = load i8, ptr %t15.i194, align 1
  %t17.i196 = tail call ptr @_zen_char_to_string(i8 %t16.i195)
  br label %_zen_std_charAt.exit200

_zen_std_charAt.exit200:                          ; preds = %if137.i198, %end133.i193
  %common.ret.op.i197 = phi ptr [ %t12.i199, %if137.i198 ], [ %t17.i196, %end133.i193 ]
  %t535 = tail call i32 @strlen(ptr %t520)
  %t536 = icmp eq i32 %t535, 3
  br i1 %t536, label %rhs482, label %else486

rhs482:                                           ; preds = %_zen_std_charAt.exit200
  %t3.i201 = tail call i32 @strlen(ptr %t520)
  %t10.i202 = icmp slt i32 %t3.i201, 2
  br i1 %t10.i202, label %if137.i209, label %end133.i204

if137.i209:                                       ; preds = %rhs482
  %t12.i210 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit211

end133.i204:                                      ; preds = %rhs482
  tail call void @_zen_str_check(ptr %t520, i32 1)
  %t15.i205 = getelementptr i8, ptr %t520, i64 1
  %t16.i206 = load i8, ptr %t15.i205, align 1
  %t17.i207 = tail call ptr @_zen_char_to_string(i8 %t16.i206)
  br label %_zen_std_charAt.exit211

_zen_std_charAt.exit211:                          ; preds = %if137.i209, %end133.i204
  %common.ret.op.i208 = phi ptr [ %t12.i210, %if137.i209 ], [ %t17.i207, %end133.i204 ]
  %t540 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_22)
  %t541 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i208, ptr noundef nonnull dereferenceable(1) %t540)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i208)
  tail call void @_zen_string_free(ptr nonnull %t540)
  %t542 = icmp eq i32 %t541, 0
  br i1 %t542, label %if485, label %else486

if485:                                            ; preds = %_zen_std_charAt.exit211
  %t3.i212 = tail call i32 @strlen(ptr %t520)
  %t10.i213 = icmp slt i32 %t3.i212, 1
  br i1 %t10.i213, label %if137.i220, label %end133.i215

if137.i220:                                       ; preds = %if485
  %t12.i221 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit222

end133.i215:                                      ; preds = %if485
  tail call void @_zen_str_check(ptr %t520, i32 0)
  %t16.i217 = load i8, ptr %t520, align 1
  %t17.i218 = tail call ptr @_zen_char_to_string(i8 %t16.i217)
  br label %_zen_std_charAt.exit222

_zen_std_charAt.exit222:                          ; preds = %if137.i220, %end133.i215
  %common.ret.op.i219 = phi ptr [ %t12.i221, %if137.i220 ], [ %t17.i218, %end133.i215 ]
  %t3.i223 = tail call i32 @strlen(ptr %t520)
  %t10.i224 = icmp slt i32 %t3.i223, 3
  br i1 %t10.i224, label %if137.i231, label %end133.i226

if137.i231:                                       ; preds = %_zen_std_charAt.exit222
  %t12.i232 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit233

end133.i226:                                      ; preds = %_zen_std_charAt.exit222
  tail call void @_zen_str_check(ptr %t520, i32 2)
  %t15.i227 = getelementptr i8, ptr %t520, i64 2
  %t16.i228 = load i8, ptr %t15.i227, align 1
  %t17.i229 = tail call ptr @_zen_char_to_string(i8 %t16.i228)
  br label %_zen_std_charAt.exit233

_zen_std_charAt.exit233:                          ; preds = %if137.i231, %end133.i226
  %common.ret.op.i230 = phi ptr [ %t12.i232, %if137.i231 ], [ %t17.i229, %end133.i226 ]
  %t552 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i197, ptr noundef nonnull dereferenceable(1) %common.ret.op.i219)
  %t553 = icmp sgt i32 %t552, -1
  br i1 %t553, label %rhs488, label %if500.critedge68

rhs488:                                           ; preds = %_zen_std_charAt.exit233
  %t556 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i197, ptr noundef nonnull dereferenceable(1) %common.ret.op.i230)
  %t557 = icmp sgt i32 %t556, 0
  tail call void @zen_release(ptr nonnull %common.ret.op.i230)
  tail call void @zen_release(ptr nonnull %common.ret.op.i219)
  br i1 %t557, label %if500, label %end499

else486:                                          ; preds = %_zen_std_charAt.exit200, %_zen_std_charAt.exit211
  %t564351 = tail call i32 @strlen(ptr %t520)
  %t565352 = icmp sgt i32 %t564351, 0
  br i1 %t565352, label %whileBody493, label %if500

whileBody493:                                     ; preds = %else486, %whileCond492.backedge
  %t561.0353 = phi i32 [ %t561.0.be, %whileCond492.backedge ], [ 0, %else486 ]
  %t3.i234 = tail call i32 @strlen(ptr %t520)
  %t10.i236.not = icmp slt i32 %t561.0353, %t3.i234
  br i1 %t10.i236.not, label %end133.i238, label %if137.i243

if137.i243:                                       ; preds = %whileBody493
  %t12.i244 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit245

end133.i238:                                      ; preds = %whileBody493
  tail call void @_zen_str_check(ptr %t520, i32 %t561.0353)
  %12 = zext nneg i32 %t561.0353 to i64
  %t15.i239 = getelementptr i8, ptr %t520, i64 %12
  %t16.i240 = load i8, ptr %t15.i239, align 1
  %t17.i241 = tail call ptr @_zen_char_to_string(i8 %t16.i240)
  br label %_zen_std_charAt.exit245

_zen_std_charAt.exit245:                          ; preds = %if137.i243, %end133.i238
  %common.ret.op.i242 = phi ptr [ %t12.i244, %if137.i243 ], [ %t17.i241, %end133.i238 ]
  %t572 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_28)
  %t573 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i242, ptr noundef nonnull dereferenceable(1) %t572)
  tail call void @_zen_string_free(ptr nonnull %t572)
  %t574 = icmp eq i32 %t573, 0
  br i1 %t574, label %whileCond492.backedge, label %end495

whileCond492.backedge:                            ; preds = %_zen_std_charAt.exit245, %end495
  tail call void @zen_release(ptr nonnull %common.ret.op.i242)
  %t561.0.be = add nuw nsw i32 %t561.0353, 1
  %t564 = tail call i32 @strlen(ptr %t520)
  %t565 = icmp slt i32 %t561.0.be, %t564
  br i1 %t565, label %whileBody493, label %if500

end495:                                           ; preds = %_zen_std_charAt.exit245
  %t581 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i242, ptr noundef nonnull dereferenceable(1) %common.ret.op.i197)
  %t582 = icmp eq i32 %t581, 0
  br i1 %t582, label %if498, label %whileCond492.backedge

if498:                                            ; preds = %end495
  tail call void @zen_release(ptr nonnull %common.ret.op.i242)
  br label %end499

if500.critedge68:                                 ; preds = %_zen_std_charAt.exit233
  tail call void @zen_release(ptr %common.ret.op.i230)
  tail call void @zen_release(ptr nonnull %common.ret.op.i219)
  br label %if500

if500:                                            ; preds = %rhs488, %else486, %whileCond492.backedge, %if500.critedge68
  tail call void @zen_release(ptr %common.ret.op.i197)
  tail call void @zen_release(ptr %t520)
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end499:                                           ; preds = %if498, %rhs488
  %t598 = add i32 %t499.0.lcssa, 1
  tail call void @zen_release(ptr nonnull %common.ret.op.i197)
  tail call void @zen_release(ptr %t520)
  br label %whileCond352.backedge

end472:                                           ; preds = %end400
  %t605 = tail call i32 @strlen(ptr %t0)
  %t606.not = icmp slt i32 %t45.0365, %t605
  br i1 %t606.not, label %end501, label %if502

if502:                                            ; preds = %end472
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end501:                                           ; preds = %end472
  %t3.i246 = tail call i32 @strlen(ptr %t0)
  %t7.i247 = icmp slt i32 %t45.0365, 0
  %t10.i248 = icmp sge i32 %t45.0365, %t3.i246
  %t5.i249 = select i1 %t7.i247, i1 true, i1 %t10.i248
  br i1 %t5.i249, label %if137.i255, label %end133.i250

if137.i255:                                       ; preds = %end501
  %t12.i256 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit257

end133.i250:                                      ; preds = %end501
  tail call void @_zen_str_check(ptr %t0, i32 %t45.0365)
  %13 = zext nneg i32 %t45.0365 to i64
  %t15.i251 = getelementptr i8, ptr %t0, i64 %13
  %t16.i252 = load i8, ptr %t15.i251, align 1
  %t17.i253 = tail call ptr @_zen_char_to_string(i8 %t16.i252)
  br label %_zen_std_charAt.exit257

_zen_std_charAt.exit257:                          ; preds = %if137.i255, %end133.i250
  %common.ret.op.i254 = phi ptr [ %t12.i256, %if137.i255 ], [ %t17.i253, %end133.i250 ]
  %t612 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i254, ptr noundef nonnull dereferenceable(1) %common.ret.op.i77)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i254)
  %t613.not = icmp eq i32 %t612, 0
  br i1 %t613.not, label %end503, label %if504

if504:                                            ; preds = %_zen_std_charAt.exit257
  tail call void @zen_release(ptr nonnull %common.ret.op.i77)
  br label %common.ret

end503:                                           ; preds = %_zen_std_charAt.exit257
  %t619 = add i32 %t46.0362, 1
  br label %whileCond352.backedge

whileEnd354:                                      ; preds = %whileCond352.backedge, %whileCond352.preheader
  %t45.0.lcssa = phi i32 [ 0, %whileCond352.preheader ], [ %t45.0.be, %whileCond352.backedge ]
  %t624 = tail call i32 @strlen(ptr %t0)
  %t625 = icmp eq i32 %t45.0.lcssa, %t624
  br label %common.ret
}

define i32 @_zen_std__json_skipWS(ptr %t0, i32 %t1) local_unnamed_addr {
entry:
  br label %whileCond505

whileCond505:                                     ; preds = %whileBody506, %entry
  %i.addr.0 = phi i32 [ %t1, %entry ], [ %t12, %whileBody506 ]
  %t5 = tail call i32 @strlen(ptr %t0)
  %t3.i = tail call i32 @strlen(ptr %t0)
  %t7.i = icmp slt i32 %i.addr.0, 0
  %t10.i = icmp sge i32 %i.addr.0, %t3.i
  %t5.i = select i1 %t7.i, i1 true, i1 %t10.i
  br i1 %t5.i, label %if137.i, label %end133.i

if137.i:                                          ; preds = %whileCond505
  %t12.i = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit

end133.i:                                         ; preds = %whileCond505
  tail call void @_zen_str_check(ptr %t0, i32 %i.addr.0)
  %0 = zext nneg i32 %i.addr.0 to i64
  %t15.i = getelementptr i8, ptr %t0, i64 %0
  %t16.i = load i8, ptr %t15.i, align 1
  %t17.i = tail call ptr @_zen_char_to_string(i8 %t16.i)
  br label %_zen_std_charAt.exit

_zen_std_charAt.exit:                             ; preds = %if137.i, %end133.i
  %common.ret.op.i = phi ptr [ %t12.i, %if137.i ], [ %t17.i, %end133.i ]
  %t6 = icmp slt i32 %i.addr.0, %t5
  br i1 %t6, label %rhs508, label %whileEnd507

rhs508:                                           ; preds = %_zen_std_charAt.exit
  %t10 = tail call i1 @_zen_std_isWhitespace(ptr %common.ret.op.i)
  tail call void @_zen_string_free(ptr %common.ret.op.i)
  br i1 %t10, label %whileBody506, label %whileEnd507

whileBody506:                                     ; preds = %rhs508
  %t12 = add nsw i32 %i.addr.0, 1
  br label %whileCond505

whileEnd507:                                      ; preds = %_zen_std_charAt.exit, %rhs508
  ret i32 %i.addr.0
}

define i1 @_zen_std_isWhitespace(ptr readonly captures(none) %t0) local_unnamed_addr {
entry:
  %t6 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_5)
  %t7 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t0, ptr noundef nonnull dereferenceable(1) %t6)
  tail call void @_zen_string_free(ptr nonnull %t6)
  %t8 = icmp eq i32 %t7, 0
  br i1 %t8, label %end513, label %rhs517

rhs517:                                           ; preds = %entry
  %t11 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_6)
  %t12 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t0, ptr noundef nonnull dereferenceable(1) %t11)
  tail call void @_zen_string_free(ptr nonnull %t11)
  %t13 = icmp eq i32 %t12, 0
  br i1 %t13, label %end513, label %rhs514

rhs514:                                           ; preds = %rhs517
  %t16 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_7)
  %t17 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t0, ptr noundef nonnull dereferenceable(1) %t16)
  tail call void @_zen_string_free(ptr nonnull %t16)
  %t18 = icmp eq i32 %t17, 0
  br i1 %t18, label %end513, label %rhs511

rhs511:                                           ; preds = %rhs514
  %t21 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_29)
  %t22 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t0, ptr noundef nonnull dereferenceable(1) %t21)
  tail call void @_zen_string_free(ptr nonnull %t21)
  %t23 = icmp eq i32 %t22, 0
  br label %end513

end513:                                           ; preds = %rhs514, %rhs517, %entry, %rhs511
  %t1 = phi i1 [ %t23, %rhs511 ], [ true, %entry ], [ true, %rhs517 ], [ true, %rhs514 ]
  ret i1 %t1
}

define ptr @_zen_std__json_extractValue(ptr %t0, i32 %t1) local_unnamed_addr {
entry:
  %t4 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 %t1)
  %t3.i = tail call i32 @strlen(ptr %t0)
  %t7.i = icmp slt i32 %t4, 0
  %t10.i = icmp sge i32 %t4, %t3.i
  %t5.i = select i1 %t7.i, i1 true, i1 %t10.i
  br i1 %t5.i, label %if137.i, label %end133.i

if137.i:                                          ; preds = %entry
  %t12.i = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit

end133.i:                                         ; preds = %entry
  tail call void @_zen_str_check(ptr %t0, i32 %t4)
  %0 = zext nneg i32 %t4 to i64
  %t15.i = getelementptr i8, ptr %t0, i64 %0
  %t16.i = load i8, ptr %t15.i, align 1
  %t17.i = tail call ptr @_zen_char_to_string(i8 %t16.i)
  br label %_zen_std_charAt.exit

_zen_std_charAt.exit:                             ; preds = %if137.i, %end133.i
  %common.ret.op.i = phi ptr [ %t12.i, %if137.i ], [ %t17.i, %end133.i ]
  %t9 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_30)
  %t10 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i, ptr noundef nonnull dereferenceable(1) %t9)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i)
  tail call void @_zen_string_free(ptr nonnull %t9)
  %t11 = icmp eq i32 %t10, 0
  br i1 %t11, label %if521, label %end520

if521:                                            ; preds = %_zen_std_charAt.exit
  %t14 = add i32 %t4, 1
  %t17171 = tail call i32 @strlen(ptr %t0)
  %t18172 = icmp slt i32 %t14, %t17171
  br i1 %t18172, label %whileBody523, label %whileEnd524

whileBody523:                                     ; preds = %if521, %end525
  %t12.0173 = phi i32 [ %t27, %end525 ], [ %t14, %if521 ]
  %t3.i33 = tail call i32 @strlen(ptr %t0)
  %t7.i34 = icmp slt i32 %t12.0173, 0
  %t10.i35 = icmp sge i32 %t12.0173, %t3.i33
  %t5.i36 = select i1 %t7.i34, i1 true, i1 %t10.i35
  br i1 %t5.i36, label %if137.i42, label %end133.i37

if137.i42:                                        ; preds = %whileBody523
  %t12.i43 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit44

end133.i37:                                       ; preds = %whileBody523
  tail call void @_zen_str_check(ptr %t0, i32 %t12.0173)
  %1 = zext nneg i32 %t12.0173 to i64
  %t15.i38 = getelementptr i8, ptr %t0, i64 %1
  %t16.i39 = load i8, ptr %t15.i38, align 1
  %t17.i40 = tail call ptr @_zen_char_to_string(i8 %t16.i39)
  br label %_zen_std_charAt.exit44

_zen_std_charAt.exit44:                           ; preds = %if137.i42, %end133.i37
  %common.ret.op.i41 = phi ptr [ %t12.i43, %if137.i42 ], [ %t17.i40, %end133.i37 ]
  %t23 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_30)
  %t24 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i41, ptr noundef nonnull dereferenceable(1) %t23)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i41)
  tail call void @_zen_string_free(ptr nonnull %t23)
  %t25 = icmp eq i32 %t24, 0
  br i1 %t25, label %whileEnd524, label %end525

end525:                                           ; preds = %_zen_std_charAt.exit44
  %t27 = add nsw i32 %t12.0173, 1
  %t17 = tail call i32 @strlen(ptr %t0)
  %t18 = icmp slt i32 %t27, %t17
  br i1 %t18, label %whileBody523, label %whileEnd524

common.ret:                                       ; preds = %whileEnd551, %whileEnd542, %whileEnd531, %whileEnd524
  %common.ret.op = phi ptr [ %t33, %whileEnd524 ], [ %t77, %whileEnd531 ], [ %t121, %whileEnd542 ], [ %t157, %whileEnd551 ]
  ret ptr %common.ret.op

whileEnd524:                                      ; preds = %end525, %_zen_std_charAt.exit44, %if521
  %t12.0.lcssa = phi i32 [ %t14, %if521 ], [ %t12.0173, %_zen_std_charAt.exit44 ], [ %t27, %end525 ]
  %t33 = tail call ptr @_zen_std_slice(ptr %t0, i32 %t14, i32 %t12.0.lcssa)
  br label %common.ret

end520:                                           ; preds = %_zen_std_charAt.exit
  %t3.i45 = tail call i32 @strlen(ptr %t0)
  %t10.i47 = icmp sge i32 %t4, %t3.i45
  %t5.i48 = select i1 %t7.i, i1 true, i1 %t10.i47
  br i1 %t5.i48, label %if137.i54, label %end133.i49

if137.i54:                                        ; preds = %end520
  %t12.i55 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit56

end133.i49:                                       ; preds = %end520
  tail call void @_zen_str_check(ptr %t0, i32 %t4)
  %2 = zext nneg i32 %t4 to i64
  %t15.i50 = getelementptr i8, ptr %t0, i64 %2
  %t16.i51 = load i8, ptr %t15.i50, align 1
  %t17.i52 = tail call ptr @_zen_char_to_string(i8 %t16.i51)
  br label %_zen_std_charAt.exit56

_zen_std_charAt.exit56:                           ; preds = %if137.i54, %end133.i49
  %common.ret.op.i53 = phi ptr [ %t12.i55, %if137.i54 ], [ %t17.i52, %end133.i49 ]
  %t38 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_31)
  %t39 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i53, ptr noundef nonnull dereferenceable(1) %t38)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i53)
  tail call void @_zen_string_free(ptr nonnull %t38)
  %t40 = icmp eq i32 %t39, 0
  %t46165 = tail call i32 @strlen(ptr %t0)
  br i1 %t40, label %whileCond529.preheader, label %end527

whileCond529.preheader:                           ; preds = %_zen_std_charAt.exit56
  %t47166 = icmp slt i32 %t4, %t46165
  br i1 %t47166, label %whileBody530, label %whileEnd531

whileBody530:                                     ; preds = %whileCond529.preheader, %end536
  %t43.0168 = phi i32 [ %t43.2, %end536 ], [ 0, %whileCond529.preheader ]
  %t41.0167 = phi i32 [ %t71, %end536 ], [ %t4, %whileCond529.preheader ]
  %t3.i57 = tail call i32 @strlen(ptr %t0)
  %t7.i58 = icmp slt i32 %t41.0167, 0
  %t10.i59 = icmp sge i32 %t41.0167, %t3.i57
  %t5.i60 = select i1 %t7.i58, i1 true, i1 %t10.i59
  br i1 %t5.i60, label %if137.i66, label %end133.i61

if137.i66:                                        ; preds = %whileBody530
  %t12.i67 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit68

end133.i61:                                       ; preds = %whileBody530
  tail call void @_zen_str_check(ptr %t0, i32 %t41.0167)
  %3 = zext nneg i32 %t41.0167 to i64
  %t15.i62 = getelementptr i8, ptr %t0, i64 %3
  %t16.i63 = load i8, ptr %t15.i62, align 1
  %t17.i64 = tail call ptr @_zen_char_to_string(i8 %t16.i63)
  br label %_zen_std_charAt.exit68

_zen_std_charAt.exit68:                           ; preds = %if137.i66, %end133.i61
  %common.ret.op.i65 = phi ptr [ %t12.i67, %if137.i66 ], [ %t17.i64, %end133.i61 ]
  %t52 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_31)
  %t53 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i65, ptr noundef nonnull dereferenceable(1) %t52)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i65)
  tail call void @_zen_string_free(ptr nonnull %t52)
  %t54 = icmp eq i32 %t53, 0
  %t56 = zext i1 %t54 to i32
  %spec.select = add i32 %t43.0168, %t56
  %t3.i69 = tail call i32 @strlen(ptr %t0)
  %t10.i71 = icmp sge i32 %t41.0167, %t3.i69
  %t5.i72 = select i1 %t7.i58, i1 true, i1 %t10.i71
  br i1 %t5.i72, label %if137.i78, label %end133.i73

if137.i78:                                        ; preds = %_zen_std_charAt.exit68
  %t12.i79 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit80

end133.i73:                                       ; preds = %_zen_std_charAt.exit68
  tail call void @_zen_str_check(ptr %t0, i32 %t41.0167)
  %4 = zext nneg i32 %t41.0167 to i64
  %t15.i74 = getelementptr i8, ptr %t0, i64 %4
  %t16.i75 = load i8, ptr %t15.i74, align 1
  %t17.i76 = tail call ptr @_zen_char_to_string(i8 %t16.i75)
  br label %_zen_std_charAt.exit80

_zen_std_charAt.exit80:                           ; preds = %if137.i78, %end133.i73
  %common.ret.op.i77 = phi ptr [ %t12.i79, %if137.i78 ], [ %t17.i76, %end133.i73 ]
  %t62 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_32)
  %t63 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i77, ptr noundef nonnull dereferenceable(1) %t62)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i77)
  tail call void @_zen_string_free(ptr nonnull %t62)
  %t64 = icmp eq i32 %t63, 0
  %t66 = sext i1 %t64 to i32
  %t43.2 = add i32 %spec.select, %t66
  %t69 = icmp eq i32 %t43.2, 0
  br i1 %t69, label %whileEnd531, label %end536

end536:                                           ; preds = %_zen_std_charAt.exit80
  %t71 = add nsw i32 %t41.0167, 1
  %t46 = tail call i32 @strlen(ptr %t0)
  %t47 = icmp slt i32 %t71, %t46
  br i1 %t47, label %whileBody530, label %whileEnd531

whileEnd531:                                      ; preds = %end536, %_zen_std_charAt.exit80, %whileCond529.preheader
  %t41.0.lcssa = phi i32 [ %t4, %whileCond529.preheader ], [ %t41.0167, %_zen_std_charAt.exit80 ], [ %t71, %end536 ]
  %t76 = add i32 %t41.0.lcssa, 1
  %t77 = tail call ptr @_zen_std_slice(ptr %t0, i32 %t4, i32 %t76)
  br label %common.ret

end527:                                           ; preds = %_zen_std_charAt.exit56
  %t10.i83 = icmp sge i32 %t4, %t46165
  %t5.i84 = select i1 %t7.i, i1 true, i1 %t10.i83
  br i1 %t5.i84, label %if137.i90, label %end133.i85

if137.i90:                                        ; preds = %end527
  %t12.i91 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit92

end133.i85:                                       ; preds = %end527
  tail call void @_zen_str_check(ptr %t0, i32 %t4)
  %5 = zext nneg i32 %t4 to i64
  %t15.i86 = getelementptr i8, ptr %t0, i64 %5
  %t16.i87 = load i8, ptr %t15.i86, align 1
  %t17.i88 = tail call ptr @_zen_char_to_string(i8 %t16.i87)
  br label %_zen_std_charAt.exit92

_zen_std_charAt.exit92:                           ; preds = %if137.i90, %end133.i85
  %common.ret.op.i89 = phi ptr [ %t12.i91, %if137.i90 ], [ %t17.i88, %end133.i85 ]
  %t82 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_26)
  %t83 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i89, ptr noundef nonnull dereferenceable(1) %t82)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i89)
  tail call void @_zen_string_free(ptr nonnull %t82)
  %t84 = icmp eq i32 %t83, 0
  %t90159 = tail call i32 @strlen(ptr %t0)
  %t91160 = icmp slt i32 %t4, %t90159
  br i1 %t84, label %whileCond540.preheader, label %whileCond549.preheader

whileCond549.preheader:                           ; preds = %_zen_std_charAt.exit92
  br i1 %t91160, label %whileBody550, label %whileEnd551

whileCond540.preheader:                           ; preds = %_zen_std_charAt.exit92
  br i1 %t91160, label %whileBody541, label %whileEnd542

whileBody541:                                     ; preds = %whileCond540.preheader, %end547
  %t87.0162 = phi i32 [ %t87.2, %end547 ], [ 0, %whileCond540.preheader ]
  %t85.0161 = phi i32 [ %t115, %end547 ], [ %t4, %whileCond540.preheader ]
  %t3.i93 = tail call i32 @strlen(ptr %t0)
  %t7.i94 = icmp slt i32 %t85.0161, 0
  %t10.i95 = icmp sge i32 %t85.0161, %t3.i93
  %t5.i96 = select i1 %t7.i94, i1 true, i1 %t10.i95
  br i1 %t5.i96, label %if137.i102, label %end133.i97

if137.i102:                                       ; preds = %whileBody541
  %t12.i103 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit104

end133.i97:                                       ; preds = %whileBody541
  tail call void @_zen_str_check(ptr %t0, i32 %t85.0161)
  %6 = zext nneg i32 %t85.0161 to i64
  %t15.i98 = getelementptr i8, ptr %t0, i64 %6
  %t16.i99 = load i8, ptr %t15.i98, align 1
  %t17.i100 = tail call ptr @_zen_char_to_string(i8 %t16.i99)
  br label %_zen_std_charAt.exit104

_zen_std_charAt.exit104:                          ; preds = %if137.i102, %end133.i97
  %common.ret.op.i101 = phi ptr [ %t12.i103, %if137.i102 ], [ %t17.i100, %end133.i97 ]
  %t96 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_26)
  %t97 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i101, ptr noundef nonnull dereferenceable(1) %t96)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i101)
  tail call void @_zen_string_free(ptr nonnull %t96)
  %t98 = icmp eq i32 %t97, 0
  %t100 = zext i1 %t98 to i32
  %spec.select32 = add i32 %t87.0162, %t100
  %t3.i105 = tail call i32 @strlen(ptr %t0)
  %t10.i107 = icmp sge i32 %t85.0161, %t3.i105
  %t5.i108 = select i1 %t7.i94, i1 true, i1 %t10.i107
  br i1 %t5.i108, label %if137.i114, label %end133.i109

if137.i114:                                       ; preds = %_zen_std_charAt.exit104
  %t12.i115 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit116

end133.i109:                                      ; preds = %_zen_std_charAt.exit104
  tail call void @_zen_str_check(ptr %t0, i32 %t85.0161)
  %7 = zext nneg i32 %t85.0161 to i64
  %t15.i110 = getelementptr i8, ptr %t0, i64 %7
  %t16.i111 = load i8, ptr %t15.i110, align 1
  %t17.i112 = tail call ptr @_zen_char_to_string(i8 %t16.i111)
  br label %_zen_std_charAt.exit116

_zen_std_charAt.exit116:                          ; preds = %if137.i114, %end133.i109
  %common.ret.op.i113 = phi ptr [ %t12.i115, %if137.i114 ], [ %t17.i112, %end133.i109 ]
  %t106 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_27)
  %t107 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i113, ptr noundef nonnull dereferenceable(1) %t106)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i113)
  tail call void @_zen_string_free(ptr nonnull %t106)
  %t108 = icmp eq i32 %t107, 0
  %t110 = sext i1 %t108 to i32
  %t87.2 = add i32 %spec.select32, %t110
  %t113 = icmp eq i32 %t87.2, 0
  br i1 %t113, label %whileEnd542, label %end547

end547:                                           ; preds = %_zen_std_charAt.exit116
  %t115 = add nsw i32 %t85.0161, 1
  %t90 = tail call i32 @strlen(ptr %t0)
  %t91 = icmp slt i32 %t115, %t90
  br i1 %t91, label %whileBody541, label %whileEnd542

whileEnd542:                                      ; preds = %end547, %_zen_std_charAt.exit116, %whileCond540.preheader
  %t85.0.lcssa = phi i32 [ %t4, %whileCond540.preheader ], [ %t85.0161, %_zen_std_charAt.exit116 ], [ %t115, %end547 ]
  %t120 = add i32 %t85.0.lcssa, 1
  %t121 = tail call ptr @_zen_std_slice(ptr %t0, i32 %t4, i32 %t120)
  br label %common.ret

whileBody550:                                     ; preds = %whileCond549.preheader, %end552
  %t122.0155 = phi i32 [ %t152, %end552 ], [ %t4, %whileCond549.preheader ]
  %t3.i117 = tail call i32 @strlen(ptr %t0)
  %t7.i118 = icmp slt i32 %t122.0155, 0
  %t10.i119 = icmp sge i32 %t122.0155, %t3.i117
  %t5.i120 = select i1 %t7.i118, i1 true, i1 %t10.i119
  br i1 %t5.i120, label %if137.i126, label %end133.i121

if137.i126:                                       ; preds = %whileBody550
  %t12.i127 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit128

end133.i121:                                      ; preds = %whileBody550
  tail call void @_zen_str_check(ptr %t0, i32 %t122.0155)
  %8 = zext nneg i32 %t122.0155 to i64
  %t15.i122 = getelementptr i8, ptr %t0, i64 %8
  %t16.i123 = load i8, ptr %t15.i122, align 1
  %t17.i124 = tail call ptr @_zen_char_to_string(i8 %t16.i123)
  br label %_zen_std_charAt.exit128

_zen_std_charAt.exit128:                          ; preds = %if137.i126, %end133.i121
  %common.ret.op.i125 = phi ptr [ %t12.i127, %if137.i126 ], [ %t17.i124, %end133.i121 ]
  %t134 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_28)
  %t135 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i125, ptr noundef nonnull dereferenceable(1) %t134)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i125)
  tail call void @_zen_string_free(ptr nonnull %t134)
  %t136 = icmp eq i32 %t135, 0
  br i1 %t136, label %whileEnd551, label %rhs556

rhs556:                                           ; preds = %_zen_std_charAt.exit128
  %t3.i129 = tail call i32 @strlen(ptr %t0)
  %t10.i131 = icmp sge i32 %t122.0155, %t3.i129
  %t5.i132 = select i1 %t7.i118, i1 true, i1 %t10.i131
  br i1 %t5.i132, label %if137.i138, label %end133.i133

if137.i138:                                       ; preds = %rhs556
  %t12.i139 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit140

end133.i133:                                      ; preds = %rhs556
  tail call void @_zen_str_check(ptr %t0, i32 %t122.0155)
  %9 = zext nneg i32 %t122.0155 to i64
  %t15.i134 = getelementptr i8, ptr %t0, i64 %9
  %t16.i135 = load i8, ptr %t15.i134, align 1
  %t17.i136 = tail call ptr @_zen_char_to_string(i8 %t16.i135)
  br label %_zen_std_charAt.exit140

_zen_std_charAt.exit140:                          ; preds = %if137.i138, %end133.i133
  %common.ret.op.i137 = phi ptr [ %t12.i139, %if137.i138 ], [ %t17.i136, %end133.i133 ]
  %t141 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_32)
  %t142 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i137, ptr noundef nonnull dereferenceable(1) %t141)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i137)
  tail call void @_zen_string_free(ptr nonnull %t141)
  %t143 = icmp eq i32 %t142, 0
  br i1 %t143, label %whileEnd551, label %rhs553

rhs553:                                           ; preds = %_zen_std_charAt.exit140
  %t3.i141 = tail call i32 @strlen(ptr %t0)
  %t10.i143 = icmp sge i32 %t122.0155, %t3.i141
  %t5.i144 = select i1 %t7.i118, i1 true, i1 %t10.i143
  br i1 %t5.i144, label %if137.i150, label %end133.i145

if137.i150:                                       ; preds = %rhs553
  %t12.i151 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit152

end133.i145:                                      ; preds = %rhs553
  tail call void @_zen_str_check(ptr %t0, i32 %t122.0155)
  %10 = zext nneg i32 %t122.0155 to i64
  %t15.i146 = getelementptr i8, ptr %t0, i64 %10
  %t16.i147 = load i8, ptr %t15.i146, align 1
  %t17.i148 = tail call ptr @_zen_char_to_string(i8 %t16.i147)
  br label %_zen_std_charAt.exit152

_zen_std_charAt.exit152:                          ; preds = %if137.i150, %end133.i145
  %common.ret.op.i149 = phi ptr [ %t12.i151, %if137.i150 ], [ %t17.i148, %end133.i145 ]
  %t148 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_27)
  %t149 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i149, ptr noundef nonnull dereferenceable(1) %t148)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i149)
  tail call void @_zen_string_free(ptr nonnull %t148)
  %t150 = icmp eq i32 %t149, 0
  br i1 %t150, label %whileEnd551, label %end552

end552:                                           ; preds = %_zen_std_charAt.exit152
  %t152 = add nsw i32 %t122.0155, 1
  %t126 = tail call i32 @strlen(ptr %t0)
  %t127 = icmp slt i32 %t152, %t126
  br i1 %t127, label %whileBody550, label %whileEnd551

whileEnd551:                                      ; preds = %end552, %_zen_std_charAt.exit152, %_zen_std_charAt.exit140, %_zen_std_charAt.exit128, %whileCond549.preheader
  %t122.0.lcssa = phi i32 [ %t4, %whileCond549.preheader ], [ %t122.0155, %_zen_std_charAt.exit128 ], [ %t122.0155, %_zen_std_charAt.exit140 ], [ %t122.0155, %_zen_std_charAt.exit152 ], [ %t152, %end552 ]
  %t157 = tail call ptr @_zen_std_slice(ptr %t0, i32 %t4, i32 %t122.0.lcssa)
  br label %common.ret
}

define i32 @_zen_std__json_skipElement(ptr %t0, i32 %t1) local_unnamed_addr {
entry:
  %t4 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 %t1)
  %t3.i = tail call i32 @strlen(ptr %t0)
  %t7.i = icmp slt i32 %t4, 0
  %t10.i = icmp sge i32 %t4, %t3.i
  %t5.i = select i1 %t7.i, i1 true, i1 %t10.i
  br i1 %t5.i, label %if137.i, label %end133.i

if137.i:                                          ; preds = %entry
  %t12.i = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit

end133.i:                                         ; preds = %entry
  tail call void @_zen_str_check(ptr %t0, i32 %t4)
  %0 = zext nneg i32 %t4 to i64
  %t15.i = getelementptr i8, ptr %t0, i64 %0
  %t16.i = load i8, ptr %t15.i, align 1
  %t17.i = tail call ptr @_zen_char_to_string(i8 %t16.i)
  br label %_zen_std_charAt.exit

_zen_std_charAt.exit:                             ; preds = %if137.i, %end133.i
  %common.ret.op.i = phi ptr [ %t12.i, %if137.i ], [ %t17.i, %end133.i ]
  %t9 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_30)
  %t10 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i, ptr noundef nonnull dereferenceable(1) %t9)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i)
  tail call void @_zen_string_free(ptr nonnull %t9)
  %t11 = icmp eq i32 %t10, 0
  br i1 %t11, label %whileCond562, label %end560

whileCond562:                                     ; preds = %_zen_std_charAt.exit, %_zen_std_charAt.exit41
  %i.addr.0.in = phi i32 [ %i.addr.0, %_zen_std_charAt.exit41 ], [ %t4, %_zen_std_charAt.exit ]
  %i.addr.0 = add i32 %i.addr.0.in, 1
  %t17 = tail call i32 @strlen(ptr %t0)
  %t18 = icmp slt i32 %i.addr.0, %t17
  br i1 %t18, label %whileBody563, label %whileEnd564

whileBody563:                                     ; preds = %whileCond562
  %t3.i30 = tail call i32 @strlen(ptr %t0)
  %t7.i31 = icmp slt i32 %i.addr.0, 0
  %t10.i32 = icmp sge i32 %i.addr.0, %t3.i30
  %t5.i33 = select i1 %t7.i31, i1 true, i1 %t10.i32
  br i1 %t5.i33, label %if137.i39, label %end133.i34

if137.i39:                                        ; preds = %whileBody563
  %t12.i40 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit41

end133.i34:                                       ; preds = %whileBody563
  tail call void @_zen_str_check(ptr %t0, i32 %i.addr.0)
  %1 = zext nneg i32 %i.addr.0 to i64
  %t15.i35 = getelementptr i8, ptr %t0, i64 %1
  %t16.i36 = load i8, ptr %t15.i35, align 1
  %t17.i37 = tail call ptr @_zen_char_to_string(i8 %t16.i36)
  br label %_zen_std_charAt.exit41

_zen_std_charAt.exit41:                           ; preds = %if137.i39, %end133.i34
  %common.ret.op.i38 = phi ptr [ %t12.i40, %if137.i39 ], [ %t17.i37, %end133.i34 ]
  %t23 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_30)
  %t24 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i38, ptr noundef nonnull dereferenceable(1) %t23)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i38)
  tail call void @_zen_string_free(ptr nonnull %t23)
  %t25 = icmp eq i32 %t24, 0
  br i1 %t25, label %whileEnd564, label %whileCond562

common.ret:                                       ; preds = %_zen_std_charAt.exit125, %_zen_std_charAt.exit137, %_zen_std_charAt.exit149, %end592, %whileCond589.preheader, %whileEnd582, %whileEnd571, %whileEnd564
  %common.ret.op = phi i32 [ %t30, %whileEnd564 ], [ %t69, %whileEnd571 ], [ %t108, %whileEnd582 ], [ %t4, %whileCond589.preheader ], [ %i.addr.3152, %_zen_std_charAt.exit125 ], [ %i.addr.3152, %_zen_std_charAt.exit137 ], [ %i.addr.3152, %_zen_std_charAt.exit149 ], [ %t137, %end592 ]
  ret i32 %common.ret.op

whileEnd564:                                      ; preds = %_zen_std_charAt.exit41, %whileCond562
  %t30 = add i32 %i.addr.0.in, 2
  br label %common.ret

end560:                                           ; preds = %_zen_std_charAt.exit
  %t3.i42 = tail call i32 @strlen(ptr %t0)
  %t10.i44 = icmp sge i32 %t4, %t3.i42
  %t5.i45 = select i1 %t7.i, i1 true, i1 %t10.i44
  br i1 %t5.i45, label %if137.i51, label %end133.i46

if137.i51:                                        ; preds = %end560
  %t12.i52 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit53

end133.i46:                                       ; preds = %end560
  tail call void @_zen_str_check(ptr %t0, i32 %t4)
  %2 = zext nneg i32 %t4 to i64
  %t15.i47 = getelementptr i8, ptr %t0, i64 %2
  %t16.i48 = load i8, ptr %t15.i47, align 1
  %t17.i49 = tail call ptr @_zen_char_to_string(i8 %t16.i48)
  br label %_zen_std_charAt.exit53

_zen_std_charAt.exit53:                           ; preds = %if137.i51, %end133.i46
  %common.ret.op.i50 = phi ptr [ %t12.i52, %if137.i51 ], [ %t17.i49, %end133.i46 ]
  %t35 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_31)
  %t36 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i50, ptr noundef nonnull dereferenceable(1) %t35)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i50)
  tail call void @_zen_string_free(ptr nonnull %t35)
  %t37 = icmp eq i32 %t36, 0
  %t41162 = tail call i32 @strlen(ptr %t0)
  br i1 %t37, label %whileCond569.preheader, label %end567

whileCond569.preheader:                           ; preds = %_zen_std_charAt.exit53
  %t42163 = icmp slt i32 %t4, %t41162
  br i1 %t42163, label %whileBody570, label %whileEnd571

whileBody570:                                     ; preds = %whileCond569.preheader, %end576
  %i.addr.1165 = phi i32 [ %t66, %end576 ], [ %t4, %whileCond569.preheader ]
  %t38.0164 = phi i32 [ %t38.2, %end576 ], [ 0, %whileCond569.preheader ]
  %t3.i54 = tail call i32 @strlen(ptr %t0)
  %t7.i55 = icmp slt i32 %i.addr.1165, 0
  %t10.i56 = icmp sge i32 %i.addr.1165, %t3.i54
  %t5.i57 = select i1 %t7.i55, i1 true, i1 %t10.i56
  br i1 %t5.i57, label %if137.i63, label %end133.i58

if137.i63:                                        ; preds = %whileBody570
  %t12.i64 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit65

end133.i58:                                       ; preds = %whileBody570
  tail call void @_zen_str_check(ptr %t0, i32 %i.addr.1165)
  %3 = zext nneg i32 %i.addr.1165 to i64
  %t15.i59 = getelementptr i8, ptr %t0, i64 %3
  %t16.i60 = load i8, ptr %t15.i59, align 1
  %t17.i61 = tail call ptr @_zen_char_to_string(i8 %t16.i60)
  br label %_zen_std_charAt.exit65

_zen_std_charAt.exit65:                           ; preds = %if137.i63, %end133.i58
  %common.ret.op.i62 = phi ptr [ %t12.i64, %if137.i63 ], [ %t17.i61, %end133.i58 ]
  %t47 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_31)
  %t48 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i62, ptr noundef nonnull dereferenceable(1) %t47)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i62)
  tail call void @_zen_string_free(ptr nonnull %t47)
  %t49 = icmp eq i32 %t48, 0
  %t51 = zext i1 %t49 to i32
  %spec.select = add i32 %t38.0164, %t51
  %t3.i66 = tail call i32 @strlen(ptr %t0)
  %t10.i68 = icmp sge i32 %i.addr.1165, %t3.i66
  %t5.i69 = select i1 %t7.i55, i1 true, i1 %t10.i68
  br i1 %t5.i69, label %if137.i75, label %end133.i70

if137.i75:                                        ; preds = %_zen_std_charAt.exit65
  %t12.i76 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit77

end133.i70:                                       ; preds = %_zen_std_charAt.exit65
  tail call void @_zen_str_check(ptr %t0, i32 %i.addr.1165)
  %4 = zext nneg i32 %i.addr.1165 to i64
  %t15.i71 = getelementptr i8, ptr %t0, i64 %4
  %t16.i72 = load i8, ptr %t15.i71, align 1
  %t17.i73 = tail call ptr @_zen_char_to_string(i8 %t16.i72)
  br label %_zen_std_charAt.exit77

_zen_std_charAt.exit77:                           ; preds = %if137.i75, %end133.i70
  %common.ret.op.i74 = phi ptr [ %t12.i76, %if137.i75 ], [ %t17.i73, %end133.i70 ]
  %t57 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_32)
  %t58 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i74, ptr noundef nonnull dereferenceable(1) %t57)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i74)
  tail call void @_zen_string_free(ptr nonnull %t57)
  %t59 = icmp eq i32 %t58, 0
  %t61 = sext i1 %t59 to i32
  %t38.2 = add i32 %spec.select, %t61
  %t64 = icmp eq i32 %t38.2, 0
  br i1 %t64, label %whileEnd571, label %end576

end576:                                           ; preds = %_zen_std_charAt.exit77
  %t66 = add nsw i32 %i.addr.1165, 1
  %t41 = tail call i32 @strlen(ptr %t0)
  %t42 = icmp slt i32 %t66, %t41
  br i1 %t42, label %whileBody570, label %whileEnd571

whileEnd571:                                      ; preds = %end576, %_zen_std_charAt.exit77, %whileCond569.preheader
  %i.addr.1.lcssa = phi i32 [ %t4, %whileCond569.preheader ], [ %i.addr.1165, %_zen_std_charAt.exit77 ], [ %t66, %end576 ]
  %t69 = add i32 %i.addr.1.lcssa, 1
  br label %common.ret

end567:                                           ; preds = %_zen_std_charAt.exit53
  %t10.i80 = icmp sge i32 %t4, %t41162
  %t5.i81 = select i1 %t7.i, i1 true, i1 %t10.i80
  br i1 %t5.i81, label %if137.i87, label %end133.i82

if137.i87:                                        ; preds = %end567
  %t12.i88 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit89

end133.i82:                                       ; preds = %end567
  tail call void @_zen_str_check(ptr %t0, i32 %t4)
  %5 = zext nneg i32 %t4 to i64
  %t15.i83 = getelementptr i8, ptr %t0, i64 %5
  %t16.i84 = load i8, ptr %t15.i83, align 1
  %t17.i85 = tail call ptr @_zen_char_to_string(i8 %t16.i84)
  br label %_zen_std_charAt.exit89

_zen_std_charAt.exit89:                           ; preds = %if137.i87, %end133.i82
  %common.ret.op.i86 = phi ptr [ %t12.i88, %if137.i87 ], [ %t17.i85, %end133.i82 ]
  %t74 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_26)
  %t75 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i86, ptr noundef nonnull dereferenceable(1) %t74)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i86)
  tail call void @_zen_string_free(ptr nonnull %t74)
  %t76 = icmp eq i32 %t75, 0
  %t80156 = tail call i32 @strlen(ptr %t0)
  %t81157 = icmp slt i32 %t4, %t80156
  br i1 %t76, label %whileCond580.preheader, label %whileCond589.preheader

whileCond589.preheader:                           ; preds = %_zen_std_charAt.exit89
  br i1 %t81157, label %whileBody590, label %common.ret

whileCond580.preheader:                           ; preds = %_zen_std_charAt.exit89
  br i1 %t81157, label %whileBody581, label %whileEnd582

whileBody581:                                     ; preds = %whileCond580.preheader, %end587
  %i.addr.2159 = phi i32 [ %t105, %end587 ], [ %t4, %whileCond580.preheader ]
  %t77.0158 = phi i32 [ %t77.2, %end587 ], [ 0, %whileCond580.preheader ]
  %t3.i90 = tail call i32 @strlen(ptr %t0)
  %t7.i91 = icmp slt i32 %i.addr.2159, 0
  %t10.i92 = icmp sge i32 %i.addr.2159, %t3.i90
  %t5.i93 = select i1 %t7.i91, i1 true, i1 %t10.i92
  br i1 %t5.i93, label %if137.i99, label %end133.i94

if137.i99:                                        ; preds = %whileBody581
  %t12.i100 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit101

end133.i94:                                       ; preds = %whileBody581
  tail call void @_zen_str_check(ptr %t0, i32 %i.addr.2159)
  %6 = zext nneg i32 %i.addr.2159 to i64
  %t15.i95 = getelementptr i8, ptr %t0, i64 %6
  %t16.i96 = load i8, ptr %t15.i95, align 1
  %t17.i97 = tail call ptr @_zen_char_to_string(i8 %t16.i96)
  br label %_zen_std_charAt.exit101

_zen_std_charAt.exit101:                          ; preds = %if137.i99, %end133.i94
  %common.ret.op.i98 = phi ptr [ %t12.i100, %if137.i99 ], [ %t17.i97, %end133.i94 ]
  %t86 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_26)
  %t87 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i98, ptr noundef nonnull dereferenceable(1) %t86)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i98)
  tail call void @_zen_string_free(ptr nonnull %t86)
  %t88 = icmp eq i32 %t87, 0
  %t90 = zext i1 %t88 to i32
  %spec.select29 = add i32 %t77.0158, %t90
  %t3.i102 = tail call i32 @strlen(ptr %t0)
  %t10.i104 = icmp sge i32 %i.addr.2159, %t3.i102
  %t5.i105 = select i1 %t7.i91, i1 true, i1 %t10.i104
  br i1 %t5.i105, label %if137.i111, label %end133.i106

if137.i111:                                       ; preds = %_zen_std_charAt.exit101
  %t12.i112 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit113

end133.i106:                                      ; preds = %_zen_std_charAt.exit101
  tail call void @_zen_str_check(ptr %t0, i32 %i.addr.2159)
  %7 = zext nneg i32 %i.addr.2159 to i64
  %t15.i107 = getelementptr i8, ptr %t0, i64 %7
  %t16.i108 = load i8, ptr %t15.i107, align 1
  %t17.i109 = tail call ptr @_zen_char_to_string(i8 %t16.i108)
  br label %_zen_std_charAt.exit113

_zen_std_charAt.exit113:                          ; preds = %if137.i111, %end133.i106
  %common.ret.op.i110 = phi ptr [ %t12.i112, %if137.i111 ], [ %t17.i109, %end133.i106 ]
  %t96 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_27)
  %t97 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i110, ptr noundef nonnull dereferenceable(1) %t96)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i110)
  tail call void @_zen_string_free(ptr nonnull %t96)
  %t98 = icmp eq i32 %t97, 0
  %t100 = sext i1 %t98 to i32
  %t77.2 = add i32 %spec.select29, %t100
  %t103 = icmp eq i32 %t77.2, 0
  br i1 %t103, label %whileEnd582, label %end587

end587:                                           ; preds = %_zen_std_charAt.exit113
  %t105 = add nsw i32 %i.addr.2159, 1
  %t80 = tail call i32 @strlen(ptr %t0)
  %t81 = icmp slt i32 %t105, %t80
  br i1 %t81, label %whileBody581, label %whileEnd582

whileEnd582:                                      ; preds = %end587, %_zen_std_charAt.exit113, %whileCond580.preheader
  %i.addr.2.lcssa = phi i32 [ %t4, %whileCond580.preheader ], [ %i.addr.2159, %_zen_std_charAt.exit113 ], [ %t105, %end587 ]
  %t108 = add i32 %i.addr.2.lcssa, 1
  br label %common.ret

whileBody590:                                     ; preds = %whileCond589.preheader, %end592
  %i.addr.3152 = phi i32 [ %t137, %end592 ], [ %t4, %whileCond589.preheader ]
  %t3.i114 = tail call i32 @strlen(ptr %t0)
  %t7.i115 = icmp slt i32 %i.addr.3152, 0
  %t10.i116 = icmp sge i32 %i.addr.3152, %t3.i114
  %t5.i117 = select i1 %t7.i115, i1 true, i1 %t10.i116
  br i1 %t5.i117, label %if137.i123, label %end133.i118

if137.i123:                                       ; preds = %whileBody590
  %t12.i124 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit125

end133.i118:                                      ; preds = %whileBody590
  tail call void @_zen_str_check(ptr %t0, i32 %i.addr.3152)
  %8 = zext nneg i32 %i.addr.3152 to i64
  %t15.i119 = getelementptr i8, ptr %t0, i64 %8
  %t16.i120 = load i8, ptr %t15.i119, align 1
  %t17.i121 = tail call ptr @_zen_char_to_string(i8 %t16.i120)
  br label %_zen_std_charAt.exit125

_zen_std_charAt.exit125:                          ; preds = %if137.i123, %end133.i118
  %common.ret.op.i122 = phi ptr [ %t12.i124, %if137.i123 ], [ %t17.i121, %end133.i118 ]
  %t119 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_28)
  %t120 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i122, ptr noundef nonnull dereferenceable(1) %t119)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i122)
  tail call void @_zen_string_free(ptr nonnull %t119)
  %t121 = icmp eq i32 %t120, 0
  br i1 %t121, label %common.ret, label %rhs596

rhs596:                                           ; preds = %_zen_std_charAt.exit125
  %t3.i126 = tail call i32 @strlen(ptr %t0)
  %t10.i128 = icmp sge i32 %i.addr.3152, %t3.i126
  %t5.i129 = select i1 %t7.i115, i1 true, i1 %t10.i128
  br i1 %t5.i129, label %if137.i135, label %end133.i130

if137.i135:                                       ; preds = %rhs596
  %t12.i136 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit137

end133.i130:                                      ; preds = %rhs596
  tail call void @_zen_str_check(ptr %t0, i32 %i.addr.3152)
  %9 = zext nneg i32 %i.addr.3152 to i64
  %t15.i131 = getelementptr i8, ptr %t0, i64 %9
  %t16.i132 = load i8, ptr %t15.i131, align 1
  %t17.i133 = tail call ptr @_zen_char_to_string(i8 %t16.i132)
  br label %_zen_std_charAt.exit137

_zen_std_charAt.exit137:                          ; preds = %if137.i135, %end133.i130
  %common.ret.op.i134 = phi ptr [ %t12.i136, %if137.i135 ], [ %t17.i133, %end133.i130 ]
  %t126 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_27)
  %t127 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i134, ptr noundef nonnull dereferenceable(1) %t126)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i134)
  tail call void @_zen_string_free(ptr nonnull %t126)
  %t128 = icmp eq i32 %t127, 0
  br i1 %t128, label %common.ret, label %rhs593

rhs593:                                           ; preds = %_zen_std_charAt.exit137
  %t3.i138 = tail call i32 @strlen(ptr %t0)
  %t10.i140 = icmp sge i32 %i.addr.3152, %t3.i138
  %t5.i141 = select i1 %t7.i115, i1 true, i1 %t10.i140
  br i1 %t5.i141, label %if137.i147, label %end133.i142

if137.i147:                                       ; preds = %rhs593
  %t12.i148 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit149

end133.i142:                                      ; preds = %rhs593
  tail call void @_zen_str_check(ptr %t0, i32 %i.addr.3152)
  %10 = zext nneg i32 %i.addr.3152 to i64
  %t15.i143 = getelementptr i8, ptr %t0, i64 %10
  %t16.i144 = load i8, ptr %t15.i143, align 1
  %t17.i145 = tail call ptr @_zen_char_to_string(i8 %t16.i144)
  br label %_zen_std_charAt.exit149

_zen_std_charAt.exit149:                          ; preds = %if137.i147, %end133.i142
  %common.ret.op.i146 = phi ptr [ %t12.i148, %if137.i147 ], [ %t17.i145, %end133.i142 ]
  %t133 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_32)
  %t134 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i146, ptr noundef nonnull dereferenceable(1) %t133)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i146)
  tail call void @_zen_string_free(ptr nonnull %t133)
  %t135 = icmp eq i32 %t134, 0
  br i1 %t135, label %common.ret, label %end592

end592:                                           ; preds = %_zen_std_charAt.exit149
  %t137 = add nsw i32 %i.addr.3152, 1
  %t111 = tail call i32 @strlen(ptr %t0)
  %t112 = icmp slt i32 %t137, %t111
  br i1 %t112, label %whileBody590, label %common.ret
}

define ptr @_zen_std__json_getArrayIndex(ptr %t0, i32 %t1) local_unnamed_addr {
entry:
  %t3 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 0)
  %t3.i = tail call i32 @strlen(ptr %t0)
  %t7.i = icmp slt i32 %t3, 0
  %t10.i = icmp sge i32 %t3, %t3.i
  %t5.i = select i1 %t7.i, i1 true, i1 %t10.i
  br i1 %t5.i, label %if137.i, label %end133.i

if137.i:                                          ; preds = %entry
  %t12.i = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit

end133.i:                                         ; preds = %entry
  tail call void @_zen_str_check(ptr %t0, i32 %t3)
  %0 = zext nneg i32 %t3 to i64
  %t15.i = getelementptr i8, ptr %t0, i64 %0
  %t16.i = load i8, ptr %t15.i, align 1
  %t17.i = tail call ptr @_zen_char_to_string(i8 %t16.i)
  br label %_zen_std_charAt.exit

_zen_std_charAt.exit:                             ; preds = %if137.i, %end133.i
  %common.ret.op.i = phi ptr [ %t12.i, %if137.i ], [ %t17.i, %end133.i ]
  %t9 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_26)
  %t10 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i, ptr noundef nonnull dereferenceable(1) %t9)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i)
  tail call void @_zen_string_free(ptr nonnull %t9)
  %t11.not = icmp eq i32 %t10, 0
  br i1 %t11.not, label %end600, label %if601

common.ret:                                       ; preds = %whileEnd604, %if612, %if601
  %common.ret.op = phi ptr [ %t13, %if601 ], [ %t54, %if612 ], [ %t62, %whileEnd604 ]
  ret ptr %common.ret.op

if601:                                            ; preds = %_zen_std_charAt.exit
  %t13 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_33)
  br label %common.ret

end600:                                           ; preds = %_zen_std_charAt.exit
  %t15 = add i32 %t3, 1
  %t2036 = tail call i32 @strlen(ptr %t0)
  %t2137 = icmp slt i32 %t15, %t2036
  br i1 %t2137, label %whileBody603, label %whileEnd604

whileBody603:                                     ; preds = %end600, %end611
  %t4.039 = phi i32 [ %t57, %end611 ], [ %t15, %end600 ]
  %t17.038 = phi i32 [ %t59, %end611 ], [ 0, %end600 ]
  %t24 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 %t4.039)
  %t3.i12 = tail call i32 @strlen(ptr %t0)
  %t7.i13 = icmp slt i32 %t24, 0
  %t10.i14 = icmp sge i32 %t24, %t3.i12
  %t5.i15 = select i1 %t7.i13, i1 true, i1 %t10.i14
  br i1 %t5.i15, label %if137.i21, label %end133.i16

if137.i21:                                        ; preds = %whileBody603
  %t12.i22 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit23

end133.i16:                                       ; preds = %whileBody603
  tail call void @_zen_str_check(ptr %t0, i32 %t24)
  %1 = zext nneg i32 %t24 to i64
  %t15.i17 = getelementptr i8, ptr %t0, i64 %1
  %t16.i18 = load i8, ptr %t15.i17, align 1
  %t17.i19 = tail call ptr @_zen_char_to_string(i8 %t16.i18)
  br label %_zen_std_charAt.exit23

_zen_std_charAt.exit23:                           ; preds = %if137.i21, %end133.i16
  %common.ret.op.i20 = phi ptr [ %t12.i22, %if137.i21 ], [ %t17.i19, %end133.i16 ]
  %t29 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_28)
  %t30 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i20, ptr noundef nonnull dereferenceable(1) %t29)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i20)
  tail call void @_zen_string_free(ptr nonnull %t29)
  %t31 = icmp eq i32 %t30, 0
  br i1 %t31, label %if606, label %end605

if606:                                            ; preds = %_zen_std_charAt.exit23
  %t33 = add i32 %t24, 1
  %t37 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 %t33)
  br label %end605

end605:                                           ; preds = %if606, %_zen_std_charAt.exit23
  %t4.1 = phi i32 [ %t37, %if606 ], [ %t24, %_zen_std_charAt.exit23 ]
  %t3.i24 = tail call i32 @strlen(ptr %t0)
  %t7.i25 = icmp slt i32 %t4.1, 0
  %t10.i26 = icmp sge i32 %t4.1, %t3.i24
  %t5.i27 = select i1 %t7.i25, i1 true, i1 %t10.i26
  br i1 %t5.i27, label %if137.i33, label %end133.i28

if137.i33:                                        ; preds = %end605
  %t12.i34 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit35

end133.i28:                                       ; preds = %end605
  tail call void @_zen_str_check(ptr %t0, i32 %t4.1)
  %2 = zext nneg i32 %t4.1 to i64
  %t15.i29 = getelementptr i8, ptr %t0, i64 %2
  %t16.i30 = load i8, ptr %t15.i29, align 1
  %t17.i31 = tail call ptr @_zen_char_to_string(i8 %t16.i30)
  br label %_zen_std_charAt.exit35

_zen_std_charAt.exit35:                           ; preds = %if137.i33, %end133.i28
  %common.ret.op.i32 = phi ptr [ %t12.i34, %if137.i33 ], [ %t17.i31, %end133.i28 ]
  %t42 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_27)
  %t43 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i32, ptr noundef nonnull dereferenceable(1) %t42)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i32)
  tail call void @_zen_string_free(ptr nonnull %t42)
  %t44 = icmp eq i32 %t43, 0
  br i1 %t44, label %whileEnd604, label %end607

end607:                                           ; preds = %_zen_std_charAt.exit35
  %t47 = tail call i32 @strlen(ptr %t0)
  %t48.not = icmp slt i32 %t4.1, %t47
  br i1 %t48.not, label %end609, label %whileEnd604

end609:                                           ; preds = %end607
  %t51 = icmp eq i32 %t17.038, %t1
  br i1 %t51, label %if612, label %end611

if612:                                            ; preds = %end609
  %t54 = tail call ptr @_zen_std__json_extractValue(ptr %t0, i32 %t4.1)
  br label %common.ret

end611:                                           ; preds = %end609
  %t57 = tail call i32 @_zen_std__json_skipElement(ptr %t0, i32 %t4.1)
  %t59 = add i32 %t17.038, 1
  %t20 = tail call i32 @strlen(ptr %t0)
  %t21 = icmp slt i32 %t57, %t20
  br i1 %t21, label %whileBody603, label %whileEnd604

whileEnd604:                                      ; preds = %end611, %_zen_std_charAt.exit35, %end607, %end600
  %t62 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_33)
  br label %common.ret
}

define ptr @_zen_std__json_getKey(ptr %t0, ptr readonly captures(none) %t1) local_unnamed_addr {
entry:
  %t3 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 0)
  %t3.i = tail call i32 @strlen(ptr %t0)
  %t7.i = icmp slt i32 %t3, 0
  %t10.i = icmp sge i32 %t3, %t3.i
  %t5.i = select i1 %t7.i, i1 true, i1 %t10.i
  br i1 %t5.i, label %if137.i, label %end133.i

if137.i:                                          ; preds = %entry
  %t12.i = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit

end133.i:                                         ; preds = %entry
  tail call void @_zen_str_check(ptr %t0, i32 %t3)
  %0 = zext nneg i32 %t3 to i64
  %t15.i = getelementptr i8, ptr %t0, i64 %0
  %t16.i = load i8, ptr %t15.i, align 1
  %t17.i = tail call ptr @_zen_char_to_string(i8 %t16.i)
  br label %_zen_std_charAt.exit

_zen_std_charAt.exit:                             ; preds = %if137.i, %end133.i
  %common.ret.op.i = phi ptr [ %t12.i, %if137.i ], [ %t17.i, %end133.i ]
  %t9 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_31)
  %t10 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i, ptr noundef nonnull dereferenceable(1) %t9)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i)
  tail call void @_zen_string_free(ptr nonnull %t9)
  %t11.not = icmp eq i32 %t10, 0
  br i1 %t11.not, label %end613, label %if614

common.ret:                                       ; preds = %whileEnd617, %if633, %if614
  %common.ret.op = phi ptr [ %t13, %if614 ], [ %t102, %if633 ], [ %t109, %whileEnd617 ]
  ret ptr %common.ret.op

if614:                                            ; preds = %_zen_std_charAt.exit
  %t13 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_33)
  br label %common.ret

end613:                                           ; preds = %_zen_std_charAt.exit
  %t15 = add i32 %t3, 1
  %t1986 = tail call i32 @strlen(ptr %t0)
  %t2087 = icmp slt i32 %t15, %t1986
  br i1 %t2087, label %whileBody616, label %whileEnd617

whileBody616:                                     ; preds = %end613, %end632
  %t4.088 = phi i32 [ %t106, %end632 ], [ %t15, %end613 ]
  %t23 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 %t4.088)
  %t3.i21 = tail call i32 @strlen(ptr %t0)
  %t7.i22 = icmp slt i32 %t23, 0
  %t10.i23 = icmp sge i32 %t23, %t3.i21
  %t5.i24 = select i1 %t7.i22, i1 true, i1 %t10.i23
  br i1 %t5.i24, label %if137.i30, label %end133.i25

if137.i30:                                        ; preds = %whileBody616
  %t12.i31 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit32

end133.i25:                                       ; preds = %whileBody616
  tail call void @_zen_str_check(ptr %t0, i32 %t23)
  %1 = zext nneg i32 %t23 to i64
  %t15.i26 = getelementptr i8, ptr %t0, i64 %1
  %t16.i27 = load i8, ptr %t15.i26, align 1
  %t17.i28 = tail call ptr @_zen_char_to_string(i8 %t16.i27)
  br label %_zen_std_charAt.exit32

_zen_std_charAt.exit32:                           ; preds = %if137.i30, %end133.i25
  %common.ret.op.i29 = phi ptr [ %t12.i31, %if137.i30 ], [ %t17.i28, %end133.i25 ]
  %t28 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_32)
  %t29 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i29, ptr noundef nonnull dereferenceable(1) %t28)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i29)
  tail call void @_zen_string_free(ptr nonnull %t28)
  %t30 = icmp eq i32 %t29, 0
  br i1 %t30, label %whileEnd617, label %end618

end618:                                           ; preds = %_zen_std_charAt.exit32
  %t3.i33 = tail call i32 @strlen(ptr %t0)
  %t10.i35 = icmp sge i32 %t23, %t3.i33
  %t5.i36 = select i1 %t7.i22, i1 true, i1 %t10.i35
  br i1 %t5.i36, label %if137.i42, label %end133.i37

if137.i42:                                        ; preds = %end618
  %t12.i43 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit44

end133.i37:                                       ; preds = %end618
  tail call void @_zen_str_check(ptr %t0, i32 %t23)
  %2 = zext nneg i32 %t23 to i64
  %t15.i38 = getelementptr i8, ptr %t0, i64 %2
  %t16.i39 = load i8, ptr %t15.i38, align 1
  %t17.i40 = tail call ptr @_zen_char_to_string(i8 %t16.i39)
  br label %_zen_std_charAt.exit44

_zen_std_charAt.exit44:                           ; preds = %if137.i42, %end133.i37
  %common.ret.op.i41 = phi ptr [ %t12.i43, %if137.i42 ], [ %t17.i40, %end133.i37 ]
  %t35 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_28)
  %t36 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i41, ptr noundef nonnull dereferenceable(1) %t35)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i41)
  tail call void @_zen_string_free(ptr nonnull %t35)
  %t37 = icmp eq i32 %t36, 0
  br i1 %t37, label %if621, label %end620

if621:                                            ; preds = %_zen_std_charAt.exit44
  %t39 = add i32 %t23, 1
  %t43 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 %t39)
  br label %end620

end620:                                           ; preds = %if621, %_zen_std_charAt.exit44
  %t4.1 = phi i32 [ %t43, %if621 ], [ %t23, %_zen_std_charAt.exit44 ]
  %t3.i45 = tail call i32 @strlen(ptr %t0)
  %t7.i46 = icmp slt i32 %t4.1, 0
  %t10.i47 = icmp sge i32 %t4.1, %t3.i45
  %t5.i48 = select i1 %t7.i46, i1 true, i1 %t10.i47
  br i1 %t5.i48, label %if137.i54, label %end133.i49

if137.i54:                                        ; preds = %end620
  %t12.i55 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit56

end133.i49:                                       ; preds = %end620
  tail call void @_zen_str_check(ptr %t0, i32 %t4.1)
  %3 = zext nneg i32 %t4.1 to i64
  %t15.i50 = getelementptr i8, ptr %t0, i64 %3
  %t16.i51 = load i8, ptr %t15.i50, align 1
  %t17.i52 = tail call ptr @_zen_char_to_string(i8 %t16.i51)
  br label %_zen_std_charAt.exit56

_zen_std_charAt.exit56:                           ; preds = %if137.i54, %end133.i49
  %common.ret.op.i53 = phi ptr [ %t12.i55, %if137.i54 ], [ %t17.i52, %end133.i49 ]
  %t48 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_30)
  %t49 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i53, ptr noundef nonnull dereferenceable(1) %t48)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i53)
  tail call void @_zen_string_free(ptr nonnull %t48)
  %t50.not = icmp eq i32 %t49, 0
  br i1 %t50.not, label %end622, label %whileEnd617

end622:                                           ; preds = %_zen_std_charAt.exit56
  %t53 = add i32 %t4.1, 1
  %t5982 = tail call i32 @strlen(ptr %t0)
  %t6083 = icmp slt i32 %t53, %t5982
  br i1 %t6083, label %rhs627, label %whileEnd626

rhs627:                                           ; preds = %end622, %whileBody625
  %t54.084 = phi i32 [ %t69, %whileBody625 ], [ %t53, %end622 ]
  %t3.i57 = tail call i32 @strlen(ptr %t0)
  %t7.i58 = icmp slt i32 %t54.084, 0
  %t10.i59 = icmp sge i32 %t54.084, %t3.i57
  %t5.i60 = select i1 %t7.i58, i1 true, i1 %t10.i59
  br i1 %t5.i60, label %if137.i66, label %end133.i61

if137.i66:                                        ; preds = %rhs627
  %t12.i67 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit68

end133.i61:                                       ; preds = %rhs627
  tail call void @_zen_str_check(ptr %t0, i32 %t54.084)
  %4 = zext nneg i32 %t54.084 to i64
  %t15.i62 = getelementptr i8, ptr %t0, i64 %4
  %t16.i63 = load i8, ptr %t15.i62, align 1
  %t17.i64 = tail call ptr @_zen_char_to_string(i8 %t16.i63)
  br label %_zen_std_charAt.exit68

_zen_std_charAt.exit68:                           ; preds = %if137.i66, %end133.i61
  %common.ret.op.i65 = phi ptr [ %t12.i67, %if137.i66 ], [ %t17.i64, %end133.i61 ]
  %t65 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_30)
  %t66 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i65, ptr noundef nonnull dereferenceable(1) %t65)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i65)
  tail call void @_zen_string_free(ptr nonnull %t65)
  %t67.not = icmp eq i32 %t66, 0
  br i1 %t67.not, label %whileEnd626, label %whileBody625

whileBody625:                                     ; preds = %_zen_std_charAt.exit68
  %t69 = add nsw i32 %t54.084, 1
  %t59 = tail call i32 @strlen(ptr %t0)
  %t60 = icmp slt i32 %t69, %t59
  br i1 %t60, label %rhs627, label %whileEnd626

whileEnd626:                                      ; preds = %_zen_std_charAt.exit68, %whileBody625, %end622
  %t54.0.lcssa = phi i32 [ %t53, %end622 ], [ %t69, %whileBody625 ], [ %t54.084, %_zen_std_charAt.exit68 ]
  %t74 = tail call ptr @_zen_std_slice(ptr %t0, i32 %t53, i32 %t54.0.lcssa)
  %t77 = add i32 %t54.0.lcssa, 1
  %t81 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 %t77)
  %t3.i69 = tail call i32 @strlen(ptr %t0)
  %t7.i70 = icmp slt i32 %t81, 0
  %t10.i71 = icmp sge i32 %t81, %t3.i69
  %t5.i72 = select i1 %t7.i70, i1 true, i1 %t10.i71
  br i1 %t5.i72, label %if137.i78, label %end133.i73

if137.i78:                                        ; preds = %whileEnd626
  %t12.i79 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit80

end133.i73:                                       ; preds = %whileEnd626
  tail call void @_zen_str_check(ptr %t0, i32 %t81)
  %5 = zext nneg i32 %t81 to i64
  %t15.i74 = getelementptr i8, ptr %t0, i64 %5
  %t16.i75 = load i8, ptr %t15.i74, align 1
  %t17.i76 = tail call ptr @_zen_char_to_string(i8 %t16.i75)
  br label %_zen_std_charAt.exit80

_zen_std_charAt.exit80:                           ; preds = %if137.i78, %end133.i73
  %common.ret.op.i77 = phi ptr [ %t12.i79, %if137.i78 ], [ %t17.i76, %end133.i73 ]
  %t86 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_20)
  %t87 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i77, ptr noundef nonnull dereferenceable(1) %t86)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i77)
  tail call void @_zen_string_free(ptr nonnull %t86)
  %t88.not = icmp eq i32 %t87, 0
  br i1 %t88.not, label %end630, label %if631

if631:                                            ; preds = %_zen_std_charAt.exit80
  tail call void @zen_release(ptr %t74)
  br label %whileEnd617

end630:                                           ; preds = %_zen_std_charAt.exit80
  %t91 = add i32 %t81, 1
  %t95 = tail call i32 @_zen_std__json_skipWS(ptr %t0, i32 %t91)
  %t98 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t74, ptr noundef nonnull dereferenceable(1) %t1)
  %t99 = icmp eq i32 %t98, 0
  br i1 %t99, label %if633, label %end632

if633:                                            ; preds = %end630
  %t102 = tail call ptr @_zen_std__json_extractValue(ptr %t0, i32 %t95)
  tail call void @zen_release(ptr nonnull %t74)
  br label %common.ret

end632:                                           ; preds = %end630
  %t106 = tail call i32 @_zen_std__json_skipElement(ptr %t0, i32 %t95)
  tail call void @zen_release(ptr nonnull %t74)
  %t19 = tail call i32 @strlen(ptr %t0)
  %t20 = icmp slt i32 %t106, %t19
  br i1 %t20, label %whileBody616, label %whileEnd617

whileEnd617:                                      ; preds = %end632, %_zen_std_charAt.exit32, %_zen_std_charAt.exit56, %end613, %if631
  %t109 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_33)
  br label %common.ret
}

define i32 @_zen_std__json_parseInt(ptr %t0) local_unnamed_addr {
entry:
  %t54 = tail call i32 @strlen(ptr %t0)
  %t65 = icmp sgt i32 %t54, 0
  br i1 %t65, label %whileBody635, label %whileEnd636

whileBody635:                                     ; preds = %entry, %_zen_std_charAt.exit
  %t1.07 = phi i32 [ %t16, %_zen_std_charAt.exit ], [ 0, %entry ]
  %t2.06 = phi i32 [ %t19, %_zen_std_charAt.exit ], [ 0, %entry ]
  %t3.i = tail call i32 @strlen(ptr %t0)
  %t10.i.not = icmp slt i32 %t2.06, %t3.i
  br i1 %t10.i.not, label %end133.i, label %if137.i

if137.i:                                          ; preds = %whileBody635
  %t12.i = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit

end133.i:                                         ; preds = %whileBody635
  tail call void @_zen_str_check(ptr %t0, i32 %t2.06)
  %0 = zext nneg i32 %t2.06 to i64
  %t15.i = getelementptr i8, ptr %t0, i64 %0
  %t16.i = load i8, ptr %t15.i, align 1
  %t17.i = tail call ptr @_zen_char_to_string(i8 %t16.i)
  br label %_zen_std_charAt.exit

_zen_std_charAt.exit:                             ; preds = %if137.i, %end133.i
  %common.ret.op.i = phi ptr [ %t12.i, %if137.i ], [ %t17.i, %end133.i ]
  %t11 = tail call i32 @_string_to_int_ascii(ptr %common.ret.op.i)
  tail call void @_zen_string_free(ptr %common.ret.op.i)
  %t14 = mul i32 %t1.07, 10
  %t12 = add i32 %t14, -48
  %t16 = add i32 %t12, %t11
  %t19 = add nuw nsw i32 %t2.06, 1
  %t5 = tail call i32 @strlen(ptr %t0)
  %t6 = icmp slt i32 %t19, %t5
  br i1 %t6, label %whileBody635, label %whileEnd636

whileEnd636:                                      ; preds = %_zen_std_charAt.exit, %entry
  %t1.0.lcssa = phi i32 [ 0, %entry ], [ %t16, %_zen_std_charAt.exit ]
  ret i32 %t1.0.lcssa
}

define ptr @_zen_std_json(ptr %t0, ptr %t1) local_unnamed_addr {
entry:
  tail call void @zen_retain(ptr %t0)
  br label %whileCond637

whileCond637:                                     ; preds = %whileEnd653, %entry
  %t4.0 = phi i32 [ 0, %entry ], [ %t121, %whileEnd653 ]
  %t2.0 = phi ptr [ %t0, %entry ], [ %t2.2.lcssa, %whileEnd653 ]
  %t7 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_8)
  %t9 = tail call ptr @_zen_std_splitAt(ptr %t1, ptr %t7, i32 %t4.0)
  tail call void @_zen_string_free(ptr %t7)
  %t13 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t14 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t9, ptr noundef nonnull dereferenceable(1) %t13)
  tail call void @_zen_string_free(ptr nonnull %t13)
  %t15 = icmp eq i32 %t14, 0
  br i1 %t15, label %common.ret, label %whileCond642.preheader

whileCond642.preheader:                           ; preds = %whileCond637
  %t2044 = tail call i32 @strlen(ptr nonnull %t9)
  %t2145 = icmp sgt i32 %t2044, 0
  br i1 %t2145, label %whileBody643, label %whileEnd644

whileBody643:                                     ; preds = %whileCond642.preheader, %end645
  %t17.046 = phi i32 [ %t30, %end645 ], [ 0, %whileCond642.preheader ]
  %t3.i = tail call i32 @strlen(ptr nonnull %t9)
  %t10.i.not = icmp slt i32 %t17.046, %t3.i
  br i1 %t10.i.not, label %end133.i, label %if137.i

if137.i:                                          ; preds = %whileBody643
  %t12.i = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit

end133.i:                                         ; preds = %whileBody643
  tail call void @_zen_str_check(ptr nonnull %t9, i32 %t17.046)
  %0 = zext nneg i32 %t17.046 to i64
  %t15.i = getelementptr i8, ptr %t9, i64 %0
  %t16.i = load i8, ptr %t15.i, align 1
  %t17.i = tail call ptr @_zen_char_to_string(i8 %t16.i)
  br label %_zen_std_charAt.exit

_zen_std_charAt.exit:                             ; preds = %if137.i, %end133.i
  %common.ret.op.i = phi ptr [ %t12.i, %if137.i ], [ %t17.i, %end133.i ]
  %t26 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_26)
  %t27 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i, ptr noundef nonnull dereferenceable(1) %t26)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i)
  tail call void @_zen_string_free(ptr nonnull %t26)
  %t28 = icmp eq i32 %t27, 0
  br i1 %t28, label %whileEnd644, label %end645

end645:                                           ; preds = %_zen_std_charAt.exit
  %t30 = add nuw nsw i32 %t17.046, 1
  %t20 = tail call i32 @strlen(ptr nonnull %t9)
  %t21 = icmp slt i32 %t30, %t20
  br i1 %t21, label %whileBody643, label %whileEnd644

whileEnd644:                                      ; preds = %end645, %_zen_std_charAt.exit, %whileCond642.preheader
  %t17.0.lcssa = phi i32 [ 0, %whileCond642.preheader ], [ %t17.046, %_zen_std_charAt.exit ], [ %t30, %end645 ]
  %t34 = tail call ptr @_zen_std_slice(ptr nonnull %t9, i32 0, i32 %t17.0.lcssa)
  %t39 = tail call i32 @strlen(ptr nonnull %t9)
  %t40 = tail call ptr @_zen_std_slice(ptr nonnull %t9, i32 %t17.0.lcssa, i32 %t39)
  %t44 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t45 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t34, ptr noundef nonnull dereferenceable(1) %t44)
  tail call void @_zen_string_free(ptr nonnull %t44)
  %t46.not = icmp eq i32 %t45, 0
  br i1 %t46.not, label %end647, label %if648

if648:                                            ; preds = %whileEnd644
  %t49 = tail call ptr @_zen_std__json_getKey(ptr %t2.0, ptr nonnull %t34)
  tail call void @zen_release(ptr %t2.0)
  %t53 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_33)
  %t54 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t49, ptr noundef nonnull dereferenceable(1) %t53)
  tail call void @_zen_string_free(ptr nonnull %t53)
  %t55 = icmp eq i32 %t54, 0
  br i1 %t55, label %if650, label %end647

common.ret.sink.split:                            ; preds = %if650, %if662
  %t9.lcssa.sink.ph = phi ptr [ %t49, %if650 ], [ %t102, %if662 ]
  %common.ret.op.ph = phi ptr [ %t57, %if650 ], [ %t110, %if662 ]
  tail call void @zen_release(ptr %t40)
  tail call void @zen_release(ptr nonnull %t34)
  tail call void @zen_release(ptr nonnull %t9)
  br label %common.ret

common.ret:                                       ; preds = %whileCond637, %common.ret.sink.split
  %t9.lcssa.sink = phi ptr [ %t9.lcssa.sink.ph, %common.ret.sink.split ], [ %t9, %whileCond637 ]
  %common.ret.op = phi ptr [ %common.ret.op.ph, %common.ret.sink.split ], [ %t2.0, %whileCond637 ]
  tail call void @zen_release(ptr nonnull %t9.lcssa.sink)
  ret ptr %common.ret.op

if650:                                            ; preds = %if648
  %t57 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_33)
  br label %common.ret.sink.split

end647:                                           ; preds = %if648, %whileEnd644
  %t2.1 = phi ptr [ %t49, %if648 ], [ %t2.0, %whileEnd644 ]
  %t6553 = tail call i32 @strlen(ptr %t40)
  %t6654 = icmp sgt i32 %t6553, 0
  br i1 %t6654, label %whileBody652, label %whileEnd653

whileBody652:                                     ; preds = %end647, %end661
  %t2.256 = phi ptr [ %t102, %end661 ], [ %t2.1, %end647 ]
  %t62.055 = phi i32 [ %t117, %end661 ], [ 0, %end647 ]
  %t3.i13 = tail call i32 @strlen(ptr %t40)
  %t7.i14 = icmp slt i32 %t62.055, 0
  %t10.i15 = icmp sge i32 %t62.055, %t3.i13
  %t5.i16 = select i1 %t7.i14, i1 true, i1 %t10.i15
  br i1 %t5.i16, label %if137.i22, label %end133.i17

if137.i22:                                        ; preds = %whileBody652
  %t12.i23 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit24

end133.i17:                                       ; preds = %whileBody652
  tail call void @_zen_str_check(ptr %t40, i32 %t62.055)
  %1 = zext nneg i32 %t62.055 to i64
  %t15.i18 = getelementptr i8, ptr %t40, i64 %1
  %t16.i19 = load i8, ptr %t15.i18, align 1
  %t17.i20 = tail call ptr @_zen_char_to_string(i8 %t16.i19)
  br label %_zen_std_charAt.exit24

_zen_std_charAt.exit24:                           ; preds = %if137.i22, %end133.i17
  %common.ret.op.i21 = phi ptr [ %t12.i23, %if137.i22 ], [ %t17.i20, %end133.i17 ]
  %t71 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_26)
  %t72 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i21, ptr noundef nonnull dereferenceable(1) %t71)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i21)
  tail call void @_zen_string_free(ptr nonnull %t71)
  %t73.not = icmp eq i32 %t72, 0
  br i1 %t73.not, label %end654, label %whileEnd653

end654:                                           ; preds = %_zen_std_charAt.exit24
  %t76 = add nsw i32 %t62.055, 1
  %t7948 = tail call i32 @strlen(ptr %t40)
  %t8049 = icmp slt i32 %t76, %t7948
  br i1 %t8049, label %whileBody657, label %whileEnd658

whileBody657:                                     ; preds = %end654, %end659
  %t74.050 = phi i32 [ %t89, %end659 ], [ %t76, %end654 ]
  %t3.i25 = tail call i32 @strlen(ptr %t40)
  %t7.i26 = icmp slt i32 %t74.050, 0
  %t10.i27 = icmp sge i32 %t74.050, %t3.i25
  %t5.i28 = select i1 %t7.i26, i1 true, i1 %t10.i27
  br i1 %t5.i28, label %if137.i34, label %end133.i29

if137.i34:                                        ; preds = %whileBody657
  %t12.i35 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %_zen_std_charAt.exit36

end133.i29:                                       ; preds = %whileBody657
  tail call void @_zen_str_check(ptr %t40, i32 %t74.050)
  %2 = zext nneg i32 %t74.050 to i64
  %t15.i30 = getelementptr i8, ptr %t40, i64 %2
  %t16.i31 = load i8, ptr %t15.i30, align 1
  %t17.i32 = tail call ptr @_zen_char_to_string(i8 %t16.i31)
  br label %_zen_std_charAt.exit36

_zen_std_charAt.exit36:                           ; preds = %if137.i34, %end133.i29
  %common.ret.op.i33 = phi ptr [ %t12.i35, %if137.i34 ], [ %t17.i32, %end133.i29 ]
  %t85 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_27)
  %t86 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %common.ret.op.i33, ptr noundef nonnull dereferenceable(1) %t85)
  tail call void @_zen_string_free(ptr nonnull %common.ret.op.i33)
  tail call void @_zen_string_free(ptr nonnull %t85)
  %t87 = icmp eq i32 %t86, 0
  br i1 %t87, label %whileEnd658, label %end659

end659:                                           ; preds = %_zen_std_charAt.exit36
  %t89 = add nsw i32 %t74.050, 1
  %t79 = tail call i32 @strlen(ptr %t40)
  %t80 = icmp slt i32 %t89, %t79
  br i1 %t80, label %whileBody657, label %whileEnd658

whileEnd658:                                      ; preds = %end659, %_zen_std_charAt.exit36, %end654
  %t74.0.lcssa = phi i32 [ %t76, %end654 ], [ %t74.050, %_zen_std_charAt.exit36 ], [ %t89, %end659 ]
  %t95 = tail call ptr @_zen_std_slice(ptr %t40, i32 %t76, i32 %t74.0.lcssa)
  %t98 = tail call i32 @_zen_std__json_parseInt(ptr %t95)
  %t102 = tail call ptr @_zen_std__json_getArrayIndex(ptr %t2.256, i32 %t98)
  tail call void @zen_release(ptr %t2.256)
  %t106 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_33)
  %t107 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t102, ptr noundef nonnull dereferenceable(1) %t106)
  tail call void @_zen_string_free(ptr nonnull %t106)
  %t108 = icmp eq i32 %t107, 0
  br i1 %t108, label %if662, label %end661

if662:                                            ; preds = %whileEnd658
  %t110 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_33)
  tail call void @zen_release(ptr %t95)
  br label %common.ret.sink.split

end661:                                           ; preds = %whileEnd658
  %t117 = add i32 %t74.0.lcssa, 1
  tail call void @zen_release(ptr %t95)
  %t65 = tail call i32 @strlen(ptr %t40)
  %t66 = icmp slt i32 %t117, %t65
  br i1 %t66, label %whileBody652, label %whileEnd653

whileEnd653:                                      ; preds = %end661, %_zen_std_charAt.exit24, %end647
  %t2.2.lcssa = phi ptr [ %t2.1, %end647 ], [ %t2.256, %_zen_std_charAt.exit24 ], [ %t102, %end661 ]
  %t121 = add i32 %t4.0, 1
  tail call void @zen_release(ptr %t40)
  tail call void @zen_release(ptr nonnull %t34)
  tail call void @zen_release(ptr nonnull %t9)
  br label %whileCond637
}

define ptr @_zen_std_split(ptr %t0, ptr %t1) local_unnamed_addr {
entry:
  %t54 = alloca ptr, align 8
  %t78 = alloca ptr, align 8
  %t3 = tail call ptr @_zen_list_new(i64 8)
  tail call void @_zen_list_set_meta(ptr %t3, i32 1, i32 4)
  %t5 = tail call i32 @strlen(ptr %t0)
  %t8 = tail call i32 @strlen(ptr %t1)
  %t11 = icmp eq i32 %t8, 0
  br i1 %t11, label %common.ret, label %end663

common.ret:                                       ; preds = %entry, %whileEnd667
  ret ptr %t3

end663:                                           ; preds = %entry
  %t15 = tail call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  %t1916 = icmp sgt i32 %t5, 0
  br i1 %t1916, label %whileBody666.lr.ph, label %whileEnd667

whileBody666.lr.ph:                               ; preds = %end663
  %t25 = sub i32 %t5, %t8
  %t2913 = icmp sgt i32 %t8, 0
  br label %whileBody666

whileBody666:                                     ; preds = %whileBody666.lr.ph, %end676
  %t13.018 = phi ptr [ %t15, %whileBody666.lr.ph ], [ %t13.1, %end676 ]
  %t16.017 = phi i32 [ 0, %whileBody666.lr.ph ], [ %t16.1, %end676 ]
  %t26.not = icmp sgt i32 %t16.017, %t25
  br i1 %t26.not, label %else678, label %whileCond671.preheader

whileCond671.preheader:                           ; preds = %whileBody666
  br i1 %t2913, label %whileBody672, label %if677

whileBody672:                                     ; preds = %whileCond671.preheader, %whileBody672
  %t21.015 = phi i32 [ %t48, %whileBody672 ], [ 0, %whileCond671.preheader ]
  %t20.014 = phi i1 [ %spec.select, %whileBody672 ], [ true, %whileCond671.preheader ]
  %t33 = add i32 %t21.015, %t16.017
  call void @_zen_str_check(ptr %t0, i32 %t33)
  %0 = sext i32 %t33 to i64
  %t34 = getelementptr i8, ptr %t0, i64 %0
  %t35 = load i8, ptr %t34, align 1
  %t36 = call ptr @_zen_char_to_string(i8 %t35)
  call void @_zen_str_check(ptr %t1, i32 %t21.015)
  %1 = zext nneg i32 %t21.015 to i64
  %t40 = getelementptr i8, ptr %t1, i64 %1
  %t41 = load i8, ptr %t40, align 1
  %t42 = call ptr @_zen_char_to_string(i8 %t41)
  %t44 = call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %t36, ptr noundef nonnull dereferenceable(1) %t42)
  call void @_zen_string_free(ptr nonnull %t36)
  call void @_zen_string_free(ptr nonnull %t42)
  %t45.not = icmp eq i32 %t44, 0
  %spec.select = select i1 %t45.not, i1 %t20.014, i1 false
  %t48 = add nuw nsw i32 %t21.015, 1
  %t29 = icmp slt i32 %t48, %t8
  br i1 %t29, label %whileBody672, label %end668

end668:                                           ; preds = %whileBody672
  br i1 %spec.select, label %if677, label %else678

if677:                                            ; preds = %whileCond671.preheader, %end668
  store ptr %t13.018, ptr %t54, align 8
  call void @_zen_list_push(ptr %t3, ptr nonnull %t54)
  %t56 = call ptr @_str_dup(ptr nonnull @.str_stdlib_stdlib_0)
  br label %end676

else678:                                          ; preds = %whileBody666, %end668
  call void @_zen_str_check(ptr %t0, i32 %t16.017)
  %2 = sext i32 %t16.017 to i64
  %t66 = getelementptr i8, ptr %t0, i64 %2
  %t67 = load i8, ptr %t66, align 1
  %t68 = call ptr @_zen_char_to_string(i8 %t67)
  %t70 = call ptr @_str_concat(ptr %t13.018, ptr %t68)
  call void @_zen_string_free(ptr %t68)
  br label %end676

end676:                                           ; preds = %else678, %if677
  %t8.pn = phi i32 [ %t8, %if677 ], [ 1, %else678 ]
  %t13.1 = phi ptr [ %t56, %if677 ], [ %t70, %else678 ]
  call void @zen_release(ptr %t13.018)
  %t16.1 = add i32 %t8.pn, %t16.017
  %t19 = icmp slt i32 %t16.1, %t5
  br i1 %t19, label %whileBody666, label %whileEnd667

whileEnd667:                                      ; preds = %end676, %end663
  %t13.0.lcssa = phi ptr [ %t15, %end663 ], [ %t13.1, %end676 ]
  store ptr %t13.0.lcssa, ptr %t78, align 8
  call void @_zen_list_push(ptr %t3, ptr nonnull %t78)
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
