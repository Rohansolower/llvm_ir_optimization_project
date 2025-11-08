; ModuleID = '/home/project-2025/7/llvm_ir_optimization_project/src/c_code/benchmark_matrix.c'
source_filename = "/home/project-2025/7/llvm_ir_optimization_project/src/c_code/benchmark_matrix.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@.str = private unnamed_addr constant [43 x i8] c"Benchmark completed. Verification sum: %f\0A\00", align 1
@.str.1 = private unnamed_addr constant [36 x i8] c"Matrix size: %dx%d, Iterations: %d\0A\00", align 1

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define dso_local void @matrix_multiply_large(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, ptr nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #0 {
  %5 = icmp sgt i32 %3, 0
  br i1 %5, label %6, label %18

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64
  %8 = and i64 %7, 1
  %9 = icmp eq i32 %3, 1
  %10 = and i64 %7, 2147483646
  %11 = icmp eq i64 %8, 0
  br label %12

12:                                               ; preds = %19, %6
  %13 = phi i64 [ 0, %6 ], [ %20, %19 ]
  %14 = getelementptr inbounds ptr, ptr %2, i64 %13
  %15 = load ptr, ptr %14, align 8, !tbaa !5
  %16 = getelementptr inbounds ptr, ptr %0, i64 %13
  %17 = load ptr, ptr %16, align 8, !tbaa !5
  br label %22

18:                                               ; preds = %19, %4
  ret void

19:                                               ; preds = %36
  %20 = add nuw nsw i64 %13, 1
  %21 = icmp eq i64 %20, %7
  br i1 %21, label %18, label %12, !llvm.loop !9

22:                                               ; preds = %12, %36
  %23 = phi i64 [ 0, %12 ], [ %37, %36 ]
  %24 = getelementptr inbounds double, ptr %15, i64 %23
  store double 0.000000e+00, ptr %24, align 8, !tbaa !11
  br i1 %9, label %25, label %39

25:                                               ; preds = %39, %22
  %26 = phi i64 [ 0, %22 ], [ %58, %39 ]
  %27 = phi double [ 0.000000e+00, %22 ], [ %57, %39 ]
  br i1 %11, label %36, label %28

28:                                               ; preds = %25
  %29 = getelementptr inbounds double, ptr %17, i64 %26
  %30 = load double, ptr %29, align 8, !tbaa !11
  %31 = getelementptr inbounds ptr, ptr %1, i64 %26
  %32 = load ptr, ptr %31, align 8, !tbaa !5
  %33 = getelementptr inbounds double, ptr %32, i64 %23
  %34 = load double, ptr %33, align 8, !tbaa !11
  %35 = tail call double @llvm.fmuladd.f64(double %30, double %34, double %27)
  store double %35, ptr %24, align 8, !tbaa !11
  br label %36

36:                                               ; preds = %25, %28
  %37 = add nuw nsw i64 %23, 1
  %38 = icmp eq i64 %37, %7
  br i1 %38, label %19, label %22, !llvm.loop !13

39:                                               ; preds = %22, %39
  %40 = phi i64 [ %58, %39 ], [ 0, %22 ]
  %41 = phi double [ %57, %39 ], [ 0.000000e+00, %22 ]
  %42 = phi i64 [ %59, %39 ], [ 0, %22 ]
  %43 = getelementptr inbounds double, ptr %17, i64 %40
  %44 = load double, ptr %43, align 8, !tbaa !11
  %45 = getelementptr inbounds ptr, ptr %1, i64 %40
  %46 = load ptr, ptr %45, align 8, !tbaa !5
  %47 = getelementptr inbounds double, ptr %46, i64 %23
  %48 = load double, ptr %47, align 8, !tbaa !11
  %49 = tail call double @llvm.fmuladd.f64(double %44, double %48, double %41)
  store double %49, ptr %24, align 8, !tbaa !11
  %50 = or disjoint i64 %40, 1
  %51 = getelementptr inbounds double, ptr %17, i64 %50
  %52 = load double, ptr %51, align 8, !tbaa !11
  %53 = getelementptr inbounds ptr, ptr %1, i64 %50
  %54 = load ptr, ptr %53, align 8, !tbaa !5
  %55 = getelementptr inbounds double, ptr %54, i64 %23
  %56 = load double, ptr %55, align 8, !tbaa !11
  %57 = tail call double @llvm.fmuladd.f64(double %52, double %56, double %49)
  store double %57, ptr %24, align 8, !tbaa !11
  %58 = add nuw nsw i64 %40, 2
  %59 = add i64 %42, 2
  %60 = icmp eq i64 %59, %10
  br i1 %60, label %25, label %39, !llvm.loop !14
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #1

; Function Attrs: nounwind uwtable
define dso_local void @initialize_matrix(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #2 {
  %3 = icmp sgt i32 %1, 0
  br i1 %3, label %4, label %9

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64
  br label %6

6:                                                ; preds = %10, %4
  %7 = phi i64 [ 0, %4 ], [ %11, %10 ]
  %8 = getelementptr inbounds ptr, ptr %0, i64 %7
  br label %13

9:                                                ; preds = %10, %2
  ret void

10:                                               ; preds = %13
  %11 = add nuw nsw i64 %7, 1
  %12 = icmp eq i64 %11, %5
  br i1 %12, label %9, label %6, !llvm.loop !15

13:                                               ; preds = %6, %13
  %14 = phi i64 [ 0, %6 ], [ %21, %13 ]
  %15 = tail call i32 @rand() #8
  %16 = sitofp i32 %15 to double
  %17 = fdiv double %16, 0x41DFFFFFFFC00000
  %18 = fmul double %17, 1.000000e+02
  %19 = load ptr, ptr %8, align 8, !tbaa !5
  %20 = getelementptr inbounds double, ptr %19, i64 %14
  store double %18, ptr %20, align 8, !tbaa !11
  %21 = add nuw nsw i64 %14, 1
  %22 = icmp eq i64 %21, %5
  br i1 %22, label %10, label %13, !llvm.loop !16
}

; Function Attrs: nounwind
declare i32 @rand() local_unnamed_addr #3

; Function Attrs: nofree nounwind memory(write, argmem: none, inaccessiblemem: readwrite) uwtable
define dso_local noalias noundef ptr @allocate_matrix(i32 noundef %0) local_unnamed_addr #4 {
  %2 = sext i32 %0 to i64
  %3 = shl nsw i64 %2, 3
  %4 = tail call noalias ptr @malloc(i64 noundef %3) #9
  %5 = icmp sgt i32 %0, 0
  br i1 %5, label %6, label %8

6:                                                ; preds = %1
  %7 = zext nneg i32 %0 to i64
  br label %9

8:                                                ; preds = %9, %1
  ret ptr %4

9:                                                ; preds = %6, %9
  %10 = phi i64 [ 0, %6 ], [ %13, %9 ]
  %11 = tail call noalias ptr @malloc(i64 noundef %3) #9
  %12 = getelementptr inbounds ptr, ptr %4, i64 %10
  store ptr %11, ptr %12, align 8, !tbaa !5
  %13 = add nuw nsw i64 %10, 1
  %14 = icmp eq i64 %13, %7
  br i1 %14, label %8, label %9, !llvm.loop !17
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #5

; Function Attrs: nounwind uwtable
define dso_local void @free_matrix(ptr nocapture noundef %0, i32 noundef %1) local_unnamed_addr #2 {
  %3 = icmp sgt i32 %1, 0
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64
  br label %7

6:                                                ; preds = %7, %2
  tail call void @free(ptr noundef %0) #8
  ret void

7:                                                ; preds = %4, %7
  %8 = phi i64 [ 0, %4 ], [ %11, %7 ]
  %9 = getelementptr inbounds ptr, ptr %0, i64 %8
  %10 = load ptr, ptr %9, align 8, !tbaa !5
  tail call void @free(ptr noundef %10) #8
  %11 = add nuw nsw i64 %8, 1
  %12 = icmp eq i64 %11, %5
  br i1 %12, label %6, label %7, !llvm.loop !18
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr nocapture noundef) local_unnamed_addr #6

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #2 {
  %1 = tail call noalias dereferenceable_or_null(2400) ptr @malloc(i64 noundef 2400) #9
  br label %2

2:                                                ; preds = %2, %0
  %3 = phi i64 [ 0, %0 ], [ %6, %2 ]
  %4 = tail call noalias dereferenceable_or_null(2400) ptr @malloc(i64 noundef 2400) #9
  %5 = getelementptr inbounds ptr, ptr %1, i64 %3
  store ptr %4, ptr %5, align 8, !tbaa !5
  %6 = add nuw nsw i64 %3, 1
  %7 = icmp eq i64 %6, 300
  br i1 %7, label %8, label %2, !llvm.loop !17

8:                                                ; preds = %2
  %9 = tail call noalias dereferenceable_or_null(2400) ptr @malloc(i64 noundef 2400) #9
  br label %10

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %14, %10 ]
  %12 = tail call noalias dereferenceable_or_null(2400) ptr @malloc(i64 noundef 2400) #9
  %13 = getelementptr inbounds ptr, ptr %9, i64 %11
  store ptr %12, ptr %13, align 8, !tbaa !5
  %14 = add nuw nsw i64 %11, 1
  %15 = icmp eq i64 %14, 300
  br i1 %15, label %16, label %10, !llvm.loop !17

16:                                               ; preds = %10
  %17 = tail call noalias dereferenceable_or_null(2400) ptr @malloc(i64 noundef 2400) #9
  br label %18

18:                                               ; preds = %18, %16
  %19 = phi i64 [ 0, %16 ], [ %22, %18 ]
  %20 = tail call noalias dereferenceable_or_null(2400) ptr @malloc(i64 noundef 2400) #9
  %21 = getelementptr inbounds ptr, ptr %17, i64 %19
  store ptr %20, ptr %21, align 8, !tbaa !5
  %22 = add nuw nsw i64 %19, 1
  %23 = icmp eq i64 %22, 300
  br i1 %23, label %24, label %18, !llvm.loop !17

24:                                               ; preds = %18
  tail call void @srand(i32 noundef 42) #8
  br label %25

25:                                               ; preds = %28, %24
  %26 = phi i64 [ 0, %24 ], [ %29, %28 ]
  %27 = getelementptr inbounds ptr, ptr %1, i64 %26
  br label %31

28:                                               ; preds = %31
  %29 = add nuw nsw i64 %26, 1
  %30 = icmp eq i64 %29, 300
  br i1 %30, label %41, label %25, !llvm.loop !15

31:                                               ; preds = %31, %25
  %32 = phi i64 [ 0, %25 ], [ %39, %31 ]
  %33 = tail call i32 @rand() #8
  %34 = sitofp i32 %33 to double
  %35 = fdiv double %34, 0x41DFFFFFFFC00000
  %36 = fmul double %35, 1.000000e+02
  %37 = load ptr, ptr %27, align 8, !tbaa !5
  %38 = getelementptr inbounds double, ptr %37, i64 %32
  store double %36, ptr %38, align 8, !tbaa !11
  %39 = add nuw nsw i64 %32, 1
  %40 = icmp eq i64 %39, 300
  br i1 %40, label %28, label %31, !llvm.loop !16

41:                                               ; preds = %28, %44
  %42 = phi i64 [ %45, %44 ], [ 0, %28 ]
  %43 = getelementptr inbounds ptr, ptr %9, i64 %42
  br label %52

44:                                               ; preds = %52
  %45 = add nuw nsw i64 %42, 1
  %46 = icmp eq i64 %45, 300
  br i1 %46, label %47, label %41, !llvm.loop !15

47:                                               ; preds = %44
  %48 = load ptr, ptr %17, align 8, !tbaa !5
  %49 = getelementptr inbounds ptr, ptr %17, i64 299
  %50 = load ptr, ptr %49, align 8, !tbaa !5
  %51 = getelementptr inbounds double, ptr %50, i64 299
  br label %83

52:                                               ; preds = %52, %41
  %53 = phi i64 [ 0, %41 ], [ %60, %52 ]
  %54 = tail call i32 @rand() #8
  %55 = sitofp i32 %54 to double
  %56 = fdiv double %55, 0x41DFFFFFFFC00000
  %57 = fmul double %56, 1.000000e+02
  %58 = load ptr, ptr %43, align 8, !tbaa !5
  %59 = getelementptr inbounds double, ptr %58, i64 %53
  store double %57, ptr %59, align 8, !tbaa !11
  %60 = add nuw nsw i64 %53, 1
  %61 = icmp eq i64 %60, 300
  br i1 %61, label %44, label %52, !llvm.loop !16

62:                                               ; preds = %62, %317
  %63 = phi i64 [ 0, %317 ], [ %66, %62 ]
  %64 = getelementptr inbounds ptr, ptr %1, i64 %63
  %65 = load ptr, ptr %64, align 8, !tbaa !5
  tail call void @free(ptr noundef %65) #8
  %66 = add nuw nsw i64 %63, 1
  %67 = icmp eq i64 %66, 300
  br i1 %67, label %68, label %62, !llvm.loop !18

68:                                               ; preds = %62
  tail call void @free(ptr noundef nonnull %1) #8
  br label %69

69:                                               ; preds = %69, %68
  %70 = phi i64 [ 0, %68 ], [ %73, %69 ]
  %71 = getelementptr inbounds ptr, ptr %9, i64 %70
  %72 = load ptr, ptr %71, align 8, !tbaa !5
  tail call void @free(ptr noundef %72) #8
  %73 = add nuw nsw i64 %70, 1
  %74 = icmp eq i64 %73, 300
  br i1 %74, label %75, label %69, !llvm.loop !18

75:                                               ; preds = %69
  tail call void @free(ptr noundef nonnull %9) #8
  br label %76

76:                                               ; preds = %76, %75
  %77 = phi i64 [ 0, %75 ], [ %80, %76 ]
  %78 = getelementptr inbounds ptr, ptr %17, i64 %77
  %79 = load ptr, ptr %78, align 8, !tbaa !5
  tail call void @free(ptr noundef %79) #8
  %80 = add nuw nsw i64 %77, 1
  %81 = icmp eq i64 %80, 300
  br i1 %81, label %82, label %76, !llvm.loop !18

82:                                               ; preds = %76
  tail call void @free(ptr noundef nonnull %17) #8
  ret i32 0

83:                                               ; preds = %47, %89
  %84 = phi i64 [ %90, %89 ], [ 0, %47 ]
  %85 = getelementptr inbounds ptr, ptr %17, i64 %84
  %86 = load ptr, ptr %85, align 8, !tbaa !5
  %87 = getelementptr inbounds ptr, ptr %1, i64 %84
  %88 = load ptr, ptr %87, align 8, !tbaa !5
  br label %92

89:                                               ; preds = %95
  %90 = add nuw nsw i64 %84, 1
  %91 = icmp eq i64 %90, 300
  br i1 %91, label %126, label %83, !llvm.loop !9

92:                                               ; preds = %95, %83
  %93 = phi i64 [ 0, %83 ], [ %96, %95 ]
  %94 = getelementptr inbounds double, ptr %86, i64 %93
  store double 0.000000e+00, ptr %94, align 8, !tbaa !11
  br label %98

95:                                               ; preds = %98
  %96 = add nuw nsw i64 %93, 1
  %97 = icmp eq i64 %96, 300
  br i1 %97, label %89, label %92, !llvm.loop !13

98:                                               ; preds = %98, %92
  %99 = phi i64 [ 0, %92 ], [ %124, %98 ]
  %100 = phi double [ 0.000000e+00, %92 ], [ %123, %98 ]
  %101 = getelementptr inbounds double, ptr %88, i64 %99
  %102 = load double, ptr %101, align 8, !tbaa !11
  %103 = getelementptr inbounds ptr, ptr %9, i64 %99
  %104 = load ptr, ptr %103, align 8, !tbaa !5
  %105 = getelementptr inbounds double, ptr %104, i64 %93
  %106 = load double, ptr %105, align 8, !tbaa !11
  %107 = tail call double @llvm.fmuladd.f64(double %102, double %106, double %100)
  store double %107, ptr %94, align 8, !tbaa !11
  %108 = add nuw nsw i64 %99, 1
  %109 = getelementptr inbounds double, ptr %88, i64 %108
  %110 = load double, ptr %109, align 8, !tbaa !11
  %111 = getelementptr inbounds ptr, ptr %9, i64 %108
  %112 = load ptr, ptr %111, align 8, !tbaa !5
  %113 = getelementptr inbounds double, ptr %112, i64 %93
  %114 = load double, ptr %113, align 8, !tbaa !11
  %115 = tail call double @llvm.fmuladd.f64(double %110, double %114, double %107)
  store double %115, ptr %94, align 8, !tbaa !11
  %116 = add nuw nsw i64 %99, 2
  %117 = getelementptr inbounds double, ptr %88, i64 %116
  %118 = load double, ptr %117, align 8, !tbaa !11
  %119 = getelementptr inbounds ptr, ptr %9, i64 %116
  %120 = load ptr, ptr %119, align 8, !tbaa !5
  %121 = getelementptr inbounds double, ptr %120, i64 %93
  %122 = load double, ptr %121, align 8, !tbaa !11
  %123 = tail call double @llvm.fmuladd.f64(double %118, double %122, double %115)
  store double %123, ptr %94, align 8, !tbaa !11
  %124 = add nuw nsw i64 %99, 3
  %125 = icmp eq i64 %124, 300
  br i1 %125, label %95, label %98, !llvm.loop !14

126:                                              ; preds = %89
  %127 = load double, ptr %48, align 8, !tbaa !11
  %128 = load double, ptr %51, align 8, !tbaa !11
  %129 = fadd double %127, %128
  br label %130

130:                                              ; preds = %170, %126
  %131 = phi i64 [ %171, %170 ], [ 0, %126 ]
  %132 = getelementptr inbounds ptr, ptr %17, i64 %131
  %133 = load ptr, ptr %132, align 8, !tbaa !5
  %134 = getelementptr inbounds ptr, ptr %1, i64 %131
  %135 = load ptr, ptr %134, align 8, !tbaa !5
  br label %136

136:                                              ; preds = %167, %130
  %137 = phi i64 [ 0, %130 ], [ %168, %167 ]
  %138 = getelementptr inbounds double, ptr %133, i64 %137
  store double 0.000000e+00, ptr %138, align 8, !tbaa !11
  br label %139

139:                                              ; preds = %139, %136
  %140 = phi i64 [ 0, %136 ], [ %165, %139 ]
  %141 = phi double [ 0.000000e+00, %136 ], [ %164, %139 ]
  %142 = getelementptr inbounds double, ptr %135, i64 %140
  %143 = load double, ptr %142, align 8, !tbaa !11
  %144 = getelementptr inbounds ptr, ptr %9, i64 %140
  %145 = load ptr, ptr %144, align 8, !tbaa !5
  %146 = getelementptr inbounds double, ptr %145, i64 %137
  %147 = load double, ptr %146, align 8, !tbaa !11
  %148 = tail call double @llvm.fmuladd.f64(double %143, double %147, double %141)
  store double %148, ptr %138, align 8, !tbaa !11
  %149 = add nuw nsw i64 %140, 1
  %150 = getelementptr inbounds double, ptr %135, i64 %149
  %151 = load double, ptr %150, align 8, !tbaa !11
  %152 = getelementptr inbounds ptr, ptr %9, i64 %149
  %153 = load ptr, ptr %152, align 8, !tbaa !5
  %154 = getelementptr inbounds double, ptr %153, i64 %137
  %155 = load double, ptr %154, align 8, !tbaa !11
  %156 = tail call double @llvm.fmuladd.f64(double %151, double %155, double %148)
  store double %156, ptr %138, align 8, !tbaa !11
  %157 = add nuw nsw i64 %140, 2
  %158 = getelementptr inbounds double, ptr %135, i64 %157
  %159 = load double, ptr %158, align 8, !tbaa !11
  %160 = getelementptr inbounds ptr, ptr %9, i64 %157
  %161 = load ptr, ptr %160, align 8, !tbaa !5
  %162 = getelementptr inbounds double, ptr %161, i64 %137
  %163 = load double, ptr %162, align 8, !tbaa !11
  %164 = tail call double @llvm.fmuladd.f64(double %159, double %163, double %156)
  store double %164, ptr %138, align 8, !tbaa !11
  %165 = add nuw nsw i64 %140, 3
  %166 = icmp eq i64 %165, 300
  br i1 %166, label %167, label %139, !llvm.loop !14

167:                                              ; preds = %139
  %168 = add nuw nsw i64 %137, 1
  %169 = icmp eq i64 %168, 300
  br i1 %169, label %170, label %136, !llvm.loop !13

170:                                              ; preds = %167
  %171 = add nuw nsw i64 %131, 1
  %172 = icmp eq i64 %171, 300
  br i1 %172, label %173, label %130, !llvm.loop !9

173:                                              ; preds = %170
  %174 = fadd double %129, 0.000000e+00
  %175 = load double, ptr %48, align 8, !tbaa !11
  %176 = load double, ptr %51, align 8, !tbaa !11
  %177 = fadd double %175, %176
  br label %178

178:                                              ; preds = %218, %173
  %179 = phi i64 [ %219, %218 ], [ 0, %173 ]
  %180 = getelementptr inbounds ptr, ptr %17, i64 %179
  %181 = load ptr, ptr %180, align 8, !tbaa !5
  %182 = getelementptr inbounds ptr, ptr %1, i64 %179
  %183 = load ptr, ptr %182, align 8, !tbaa !5
  br label %184

184:                                              ; preds = %215, %178
  %185 = phi i64 [ 0, %178 ], [ %216, %215 ]
  %186 = getelementptr inbounds double, ptr %181, i64 %185
  store double 0.000000e+00, ptr %186, align 8, !tbaa !11
  br label %187

187:                                              ; preds = %187, %184
  %188 = phi i64 [ 0, %184 ], [ %213, %187 ]
  %189 = phi double [ 0.000000e+00, %184 ], [ %212, %187 ]
  %190 = getelementptr inbounds double, ptr %183, i64 %188
  %191 = load double, ptr %190, align 8, !tbaa !11
  %192 = getelementptr inbounds ptr, ptr %9, i64 %188
  %193 = load ptr, ptr %192, align 8, !tbaa !5
  %194 = getelementptr inbounds double, ptr %193, i64 %185
  %195 = load double, ptr %194, align 8, !tbaa !11
  %196 = tail call double @llvm.fmuladd.f64(double %191, double %195, double %189)
  store double %196, ptr %186, align 8, !tbaa !11
  %197 = add nuw nsw i64 %188, 1
  %198 = getelementptr inbounds double, ptr %183, i64 %197
  %199 = load double, ptr %198, align 8, !tbaa !11
  %200 = getelementptr inbounds ptr, ptr %9, i64 %197
  %201 = load ptr, ptr %200, align 8, !tbaa !5
  %202 = getelementptr inbounds double, ptr %201, i64 %185
  %203 = load double, ptr %202, align 8, !tbaa !11
  %204 = tail call double @llvm.fmuladd.f64(double %199, double %203, double %196)
  store double %204, ptr %186, align 8, !tbaa !11
  %205 = add nuw nsw i64 %188, 2
  %206 = getelementptr inbounds double, ptr %183, i64 %205
  %207 = load double, ptr %206, align 8, !tbaa !11
  %208 = getelementptr inbounds ptr, ptr %9, i64 %205
  %209 = load ptr, ptr %208, align 8, !tbaa !5
  %210 = getelementptr inbounds double, ptr %209, i64 %185
  %211 = load double, ptr %210, align 8, !tbaa !11
  %212 = tail call double @llvm.fmuladd.f64(double %207, double %211, double %204)
  store double %212, ptr %186, align 8, !tbaa !11
  %213 = add nuw nsw i64 %188, 3
  %214 = icmp eq i64 %213, 300
  br i1 %214, label %215, label %187, !llvm.loop !14

215:                                              ; preds = %187
  %216 = add nuw nsw i64 %185, 1
  %217 = icmp eq i64 %216, 300
  br i1 %217, label %218, label %184, !llvm.loop !13

218:                                              ; preds = %215
  %219 = add nuw nsw i64 %179, 1
  %220 = icmp eq i64 %219, 300
  br i1 %220, label %221, label %178, !llvm.loop !9

221:                                              ; preds = %218
  %222 = fadd double %174, %177
  %223 = load double, ptr %48, align 8, !tbaa !11
  %224 = load double, ptr %51, align 8, !tbaa !11
  %225 = fadd double %223, %224
  br label %226

226:                                              ; preds = %266, %221
  %227 = phi i64 [ %267, %266 ], [ 0, %221 ]
  %228 = getelementptr inbounds ptr, ptr %17, i64 %227
  %229 = load ptr, ptr %228, align 8, !tbaa !5
  %230 = getelementptr inbounds ptr, ptr %1, i64 %227
  %231 = load ptr, ptr %230, align 8, !tbaa !5
  br label %232

232:                                              ; preds = %263, %226
  %233 = phi i64 [ 0, %226 ], [ %264, %263 ]
  %234 = getelementptr inbounds double, ptr %229, i64 %233
  store double 0.000000e+00, ptr %234, align 8, !tbaa !11
  br label %235

235:                                              ; preds = %235, %232
  %236 = phi i64 [ 0, %232 ], [ %261, %235 ]
  %237 = phi double [ 0.000000e+00, %232 ], [ %260, %235 ]
  %238 = getelementptr inbounds double, ptr %231, i64 %236
  %239 = load double, ptr %238, align 8, !tbaa !11
  %240 = getelementptr inbounds ptr, ptr %9, i64 %236
  %241 = load ptr, ptr %240, align 8, !tbaa !5
  %242 = getelementptr inbounds double, ptr %241, i64 %233
  %243 = load double, ptr %242, align 8, !tbaa !11
  %244 = tail call double @llvm.fmuladd.f64(double %239, double %243, double %237)
  store double %244, ptr %234, align 8, !tbaa !11
  %245 = add nuw nsw i64 %236, 1
  %246 = getelementptr inbounds double, ptr %231, i64 %245
  %247 = load double, ptr %246, align 8, !tbaa !11
  %248 = getelementptr inbounds ptr, ptr %9, i64 %245
  %249 = load ptr, ptr %248, align 8, !tbaa !5
  %250 = getelementptr inbounds double, ptr %249, i64 %233
  %251 = load double, ptr %250, align 8, !tbaa !11
  %252 = tail call double @llvm.fmuladd.f64(double %247, double %251, double %244)
  store double %252, ptr %234, align 8, !tbaa !11
  %253 = add nuw nsw i64 %236, 2
  %254 = getelementptr inbounds double, ptr %231, i64 %253
  %255 = load double, ptr %254, align 8, !tbaa !11
  %256 = getelementptr inbounds ptr, ptr %9, i64 %253
  %257 = load ptr, ptr %256, align 8, !tbaa !5
  %258 = getelementptr inbounds double, ptr %257, i64 %233
  %259 = load double, ptr %258, align 8, !tbaa !11
  %260 = tail call double @llvm.fmuladd.f64(double %255, double %259, double %252)
  store double %260, ptr %234, align 8, !tbaa !11
  %261 = add nuw nsw i64 %236, 3
  %262 = icmp eq i64 %261, 300
  br i1 %262, label %263, label %235, !llvm.loop !14

263:                                              ; preds = %235
  %264 = add nuw nsw i64 %233, 1
  %265 = icmp eq i64 %264, 300
  br i1 %265, label %266, label %232, !llvm.loop !13

266:                                              ; preds = %263
  %267 = add nuw nsw i64 %227, 1
  %268 = icmp eq i64 %267, 300
  br i1 %268, label %269, label %226, !llvm.loop !9

269:                                              ; preds = %266
  %270 = fadd double %222, %225
  %271 = load double, ptr %48, align 8, !tbaa !11
  %272 = load double, ptr %51, align 8, !tbaa !11
  %273 = fadd double %271, %272
  br label %274

274:                                              ; preds = %314, %269
  %275 = phi i64 [ %315, %314 ], [ 0, %269 ]
  %276 = getelementptr inbounds ptr, ptr %17, i64 %275
  %277 = load ptr, ptr %276, align 8, !tbaa !5
  %278 = getelementptr inbounds ptr, ptr %1, i64 %275
  %279 = load ptr, ptr %278, align 8, !tbaa !5
  br label %280

280:                                              ; preds = %311, %274
  %281 = phi i64 [ 0, %274 ], [ %312, %311 ]
  %282 = getelementptr inbounds double, ptr %277, i64 %281
  store double 0.000000e+00, ptr %282, align 8, !tbaa !11
  br label %283

283:                                              ; preds = %283, %280
  %284 = phi i64 [ 0, %280 ], [ %309, %283 ]
  %285 = phi double [ 0.000000e+00, %280 ], [ %308, %283 ]
  %286 = getelementptr inbounds double, ptr %279, i64 %284
  %287 = load double, ptr %286, align 8, !tbaa !11
  %288 = getelementptr inbounds ptr, ptr %9, i64 %284
  %289 = load ptr, ptr %288, align 8, !tbaa !5
  %290 = getelementptr inbounds double, ptr %289, i64 %281
  %291 = load double, ptr %290, align 8, !tbaa !11
  %292 = tail call double @llvm.fmuladd.f64(double %287, double %291, double %285)
  store double %292, ptr %282, align 8, !tbaa !11
  %293 = add nuw nsw i64 %284, 1
  %294 = getelementptr inbounds double, ptr %279, i64 %293
  %295 = load double, ptr %294, align 8, !tbaa !11
  %296 = getelementptr inbounds ptr, ptr %9, i64 %293
  %297 = load ptr, ptr %296, align 8, !tbaa !5
  %298 = getelementptr inbounds double, ptr %297, i64 %281
  %299 = load double, ptr %298, align 8, !tbaa !11
  %300 = tail call double @llvm.fmuladd.f64(double %295, double %299, double %292)
  store double %300, ptr %282, align 8, !tbaa !11
  %301 = add nuw nsw i64 %284, 2
  %302 = getelementptr inbounds double, ptr %279, i64 %301
  %303 = load double, ptr %302, align 8, !tbaa !11
  %304 = getelementptr inbounds ptr, ptr %9, i64 %301
  %305 = load ptr, ptr %304, align 8, !tbaa !5
  %306 = getelementptr inbounds double, ptr %305, i64 %281
  %307 = load double, ptr %306, align 8, !tbaa !11
  %308 = tail call double @llvm.fmuladd.f64(double %303, double %307, double %300)
  store double %308, ptr %282, align 8, !tbaa !11
  %309 = add nuw nsw i64 %284, 3
  %310 = icmp eq i64 %309, 300
  br i1 %310, label %311, label %283, !llvm.loop !14

311:                                              ; preds = %283
  %312 = add nuw nsw i64 %281, 1
  %313 = icmp eq i64 %312, 300
  br i1 %313, label %314, label %280, !llvm.loop !13

314:                                              ; preds = %311
  %315 = add nuw nsw i64 %275, 1
  %316 = icmp eq i64 %315, 300
  br i1 %316, label %317, label %274, !llvm.loop !9

317:                                              ; preds = %314
  %318 = fadd double %270, %273
  %319 = load double, ptr %48, align 8, !tbaa !11
  %320 = load double, ptr %51, align 8, !tbaa !11
  %321 = fadd double %319, %320
  %322 = fadd double %318, %321
  %323 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, double noundef %322)
  %324 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1, i32 noundef 300, i32 noundef 300, i32 noundef 5)
  br label %62
}

; Function Attrs: nounwind
declare void @srand(i32 noundef) local_unnamed_addr #3

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #7

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nofree nounwind memory(write, argmem: none, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nounwind }
attributes #9 = { nounwind allocsize(0) }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{!"Ubuntu clang version 18.1.8 (++20240731025043+3b5b5c1ec4a3-1~exp1~20240731145144.92)"}
!5 = !{!6, !6, i64 0}
!6 = !{!"any pointer", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C/C++ TBAA"}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.mustprogress"}
!11 = !{!12, !12, i64 0}
!12 = !{!"double", !7, i64 0}
!13 = distinct !{!13, !10}
!14 = distinct !{!14, !10}
!15 = distinct !{!15, !10}
!16 = distinct !{!16, !10}
!17 = distinct !{!17, !10}
!18 = distinct !{!18, !10}
