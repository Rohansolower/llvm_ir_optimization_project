; ModuleID = '/home/project-2025/7/llvm_ir_optimization_project/src/c_code/matrix_baseline.c'
source_filename = "/home/project-2025/7/llvm_ir_optimization_project/src/c_code/matrix_baseline.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@.str = private unnamed_addr constant [5 x i8] c"%6d \00", align 1
@.str.5 = private unnamed_addr constant [26 x i8] c"Time taken: %.3f seconds\0A\00", align 1
@str = private unnamed_addr constant [25 x i8] c"Initializing matrices...\00", align 1
@str.7 = private unnamed_addr constant [45 x i8] c"Performing baseline matrix multiplication...\00", align 1
@str.8 = private unnamed_addr constant [42 x i8] c"Baseline matrix multiplication completed!\00", align 1
@str.9 = private unnamed_addr constant [40 x i8] c"\0AFirst 5x5 elements of result matrix C:\00", align 1

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @matrix_multiply_baseline(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, ptr nocapture noundef writeonly %2) local_unnamed_addr #0 {
  %4 = getelementptr i8, ptr %1, i64 1048576
  br label %5

5:                                                ; preds = %3, %21
  %6 = phi i64 [ 0, %3 ], [ %22, %21 ]
  %7 = shl nuw nsw i64 %6, 11
  %8 = getelementptr i8, ptr %2, i64 %7
  %9 = add nuw i64 %7, 2048
  %10 = getelementptr i8, ptr %2, i64 %9
  %11 = getelementptr i8, ptr %0, i64 %7
  %12 = getelementptr i8, ptr %0, i64 %9
  %13 = icmp ult ptr %8, %12
  %14 = icmp ult ptr %11, %10
  %15 = and i1 %13, %14
  %16 = icmp ult ptr %8, %4
  %17 = icmp ugt ptr %10, %1
  %18 = and i1 %16, %17
  %19 = or i1 %15, %18
  br label %24

20:                                               ; preds = %21
  ret void

21:                                               ; preds = %75
  %22 = add nuw nsw i64 %6, 1
  %23 = icmp eq i64 %22, 512
  br i1 %23, label %20, label %5, !llvm.loop !5

24:                                               ; preds = %5, %75
  %25 = phi i64 [ 0, %5 ], [ %76, %75 ]
  %26 = getelementptr inbounds [512 x i32], ptr %2, i64 %6, i64 %25
  store i32 0, ptr %26, align 4, !tbaa !7
  br i1 %19, label %78, label %27

27:                                               ; preds = %24, %27
  %28 = phi i64 [ %70, %27 ], [ 0, %24 ]
  %29 = phi <4 x i32> [ %68, %27 ], [ zeroinitializer, %24 ]
  %30 = phi <4 x i32> [ %69, %27 ], [ zeroinitializer, %24 ]
  %31 = or disjoint i64 %28, 1
  %32 = or disjoint i64 %28, 2
  %33 = or disjoint i64 %28, 3
  %34 = or disjoint i64 %28, 4
  %35 = or disjoint i64 %28, 5
  %36 = or disjoint i64 %28, 6
  %37 = or disjoint i64 %28, 7
  %38 = getelementptr inbounds [512 x i32], ptr %0, i64 %6, i64 %28
  %39 = getelementptr inbounds i32, ptr %38, i64 4
  %40 = load <4 x i32>, ptr %38, align 4, !tbaa !7, !alias.scope !11
  %41 = load <4 x i32>, ptr %39, align 4, !tbaa !7, !alias.scope !11
  %42 = getelementptr inbounds [512 x i32], ptr %1, i64 %28, i64 %25
  %43 = getelementptr inbounds [512 x i32], ptr %1, i64 %31, i64 %25
  %44 = getelementptr inbounds [512 x i32], ptr %1, i64 %32, i64 %25
  %45 = getelementptr inbounds [512 x i32], ptr %1, i64 %33, i64 %25
  %46 = getelementptr inbounds [512 x i32], ptr %1, i64 %34, i64 %25
  %47 = getelementptr inbounds [512 x i32], ptr %1, i64 %35, i64 %25
  %48 = getelementptr inbounds [512 x i32], ptr %1, i64 %36, i64 %25
  %49 = getelementptr inbounds [512 x i32], ptr %1, i64 %37, i64 %25
  %50 = load i32, ptr %42, align 4, !tbaa !7, !alias.scope !14
  %51 = load i32, ptr %43, align 4, !tbaa !7, !alias.scope !14
  %52 = load i32, ptr %44, align 4, !tbaa !7, !alias.scope !14
  %53 = load i32, ptr %45, align 4, !tbaa !7, !alias.scope !14
  %54 = insertelement <4 x i32> poison, i32 %50, i64 0
  %55 = insertelement <4 x i32> %54, i32 %51, i64 1
  %56 = insertelement <4 x i32> %55, i32 %52, i64 2
  %57 = insertelement <4 x i32> %56, i32 %53, i64 3
  %58 = load i32, ptr %46, align 4, !tbaa !7, !alias.scope !14
  %59 = load i32, ptr %47, align 4, !tbaa !7, !alias.scope !14
  %60 = load i32, ptr %48, align 4, !tbaa !7, !alias.scope !14
  %61 = load i32, ptr %49, align 4, !tbaa !7, !alias.scope !14
  %62 = insertelement <4 x i32> poison, i32 %58, i64 0
  %63 = insertelement <4 x i32> %62, i32 %59, i64 1
  %64 = insertelement <4 x i32> %63, i32 %60, i64 2
  %65 = insertelement <4 x i32> %64, i32 %61, i64 3
  %66 = mul nsw <4 x i32> %57, %40
  %67 = mul nsw <4 x i32> %65, %41
  %68 = add <4 x i32> %29, %66
  %69 = add <4 x i32> %30, %67
  %70 = add nuw i64 %28, 8
  %71 = icmp eq i64 %70, 512
  br i1 %71, label %72, label %27, !llvm.loop !16

72:                                               ; preds = %27
  %73 = add <4 x i32> %69, %68
  %74 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %73)
  store i32 %74, ptr %26, align 4, !tbaa !7
  br label %75

75:                                               ; preds = %78, %72
  %76 = add nuw nsw i64 %25, 1
  %77 = icmp eq i64 %76, 512
  br i1 %77, label %21, label %24, !llvm.loop !19

78:                                               ; preds = %24, %78
  %79 = phi i64 [ %94, %78 ], [ 0, %24 ]
  %80 = phi i32 [ %93, %78 ], [ 0, %24 ]
  %81 = getelementptr inbounds [512 x i32], ptr %0, i64 %6, i64 %79
  %82 = load i32, ptr %81, align 4, !tbaa !7
  %83 = getelementptr inbounds [512 x i32], ptr %1, i64 %79, i64 %25
  %84 = load i32, ptr %83, align 4, !tbaa !7
  %85 = mul nsw i32 %84, %82
  %86 = add nsw i32 %80, %85
  store i32 %86, ptr %26, align 4, !tbaa !7
  %87 = or disjoint i64 %79, 1
  %88 = getelementptr inbounds [512 x i32], ptr %0, i64 %6, i64 %87
  %89 = load i32, ptr %88, align 4, !tbaa !7
  %90 = getelementptr inbounds [512 x i32], ptr %1, i64 %87, i64 %25
  %91 = load i32, ptr %90, align 4, !tbaa !7
  %92 = mul nsw i32 %91, %89
  %93 = add nsw i32 %86, %92
  store i32 %93, ptr %26, align 4, !tbaa !7
  %94 = add nuw nsw i64 %79, 2
  %95 = icmp eq i64 %94, 512
  br i1 %95, label %75, label %78, !llvm.loop !20
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: nounwind uwtable
define dso_local void @initialize_matrix(ptr nocapture noundef writeonly %0) local_unnamed_addr #2 {
  br label %2

2:                                                ; preds = %1, %5
  %3 = phi i64 [ 0, %1 ], [ %6, %5 ]
  br label %8

4:                                                ; preds = %5
  ret void

5:                                                ; preds = %8
  %6 = add nuw nsw i64 %3, 1
  %7 = icmp eq i64 %6, 512
  br i1 %7, label %4, label %2, !llvm.loop !21

8:                                                ; preds = %2, %8
  %9 = phi i64 [ 0, %2 ], [ %13, %8 ]
  %10 = tail call i32 @rand() #8
  %11 = srem i32 %10, 100
  %12 = getelementptr inbounds [512 x i32], ptr %0, i64 %3, i64 %9
  store i32 %11, ptr %12, align 4, !tbaa !7
  %13 = add nuw nsw i64 %9, 1
  %14 = icmp eq i64 %13, 512
  br i1 %14, label %5, label %8, !llvm.loop !22
}

; Function Attrs: nounwind
declare i32 @rand() local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define dso_local void @print_matrix_subset(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #4 {
  %3 = icmp sgt i32 %1, 0
  br i1 %3, label %4, label %8

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64
  br label %6

6:                                                ; preds = %9, %4
  %7 = phi i64 [ 0, %4 ], [ %11, %9 ]
  br label %13

8:                                                ; preds = %9, %2
  ret void

9:                                                ; preds = %13
  %10 = tail call i32 @putchar(i32 10)
  %11 = add nuw nsw i64 %7, 1
  %12 = icmp eq i64 %11, %5
  br i1 %12, label %8, label %6, !llvm.loop !23

13:                                               ; preds = %6, %13
  %14 = phi i64 [ 0, %6 ], [ %18, %13 ]
  %15 = getelementptr inbounds [512 x i32], ptr %0, i64 %7, i64 %14
  %16 = load i32, ptr %15, align 4, !tbaa !7
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %16)
  %18 = add nuw nsw i64 %14, 1
  %19 = icmp eq i64 %18, %5
  br i1 %19, label %9, label %13, !llvm.loop !24
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #5

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #2 {
  %1 = alloca [512 x [512 x i32]], align 16
  %2 = alloca [512 x [512 x i32]], align 16
  %3 = alloca [512 x [512 x i32]], align 16
  call void @llvm.lifetime.start.p0(i64 1048576, ptr nonnull %1) #8
  call void @llvm.lifetime.start.p0(i64 1048576, ptr nonnull %2) #8
  call void @llvm.lifetime.start.p0(i64 1048576, ptr nonnull %3) #8
  %4 = tail call i64 @time(ptr noundef null) #8
  %5 = trunc i64 %4 to i32
  tail call void @srand(i32 noundef %5) #8
  %6 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  br label %7

7:                                                ; preds = %9, %0
  %8 = phi i64 [ 0, %0 ], [ %10, %9 ]
  br label %12

9:                                                ; preds = %12
  %10 = add nuw nsw i64 %8, 1
  %11 = icmp eq i64 %10, 512
  br i1 %11, label %19, label %7, !llvm.loop !21

12:                                               ; preds = %12, %7
  %13 = phi i64 [ 0, %7 ], [ %17, %12 ]
  %14 = tail call i32 @rand() #8
  %15 = srem i32 %14, 100
  %16 = getelementptr inbounds [512 x i32], ptr %1, i64 %8, i64 %13
  store i32 %15, ptr %16, align 4, !tbaa !7
  %17 = add nuw nsw i64 %13, 1
  %18 = icmp eq i64 %17, 512
  br i1 %18, label %9, label %12, !llvm.loop !22

19:                                               ; preds = %9, %21
  %20 = phi i64 [ %22, %21 ], [ 0, %9 ]
  br label %24

21:                                               ; preds = %24
  %22 = add nuw nsw i64 %20, 1
  %23 = icmp eq i64 %22, 512
  br i1 %23, label %31, label %19, !llvm.loop !21

24:                                               ; preds = %24, %19
  %25 = phi i64 [ 0, %19 ], [ %29, %24 ]
  %26 = tail call i32 @rand() #8
  %27 = srem i32 %26, 100
  %28 = getelementptr inbounds [512 x i32], ptr %2, i64 %20, i64 %25
  store i32 %27, ptr %28, align 4, !tbaa !7
  %29 = add nuw nsw i64 %25, 1
  %30 = icmp eq i64 %29, 512
  br i1 %30, label %21, label %24, !llvm.loop !22

31:                                               ; preds = %21
  %32 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  %33 = tail call i64 @clock() #8
  br label %34

34:                                               ; preds = %36, %31
  %35 = phi i64 [ 0, %31 ], [ %37, %36 ]
  br label %39

36:                                               ; preds = %87
  %37 = add nuw nsw i64 %35, 1
  %38 = icmp eq i64 %37, 512
  br i1 %38, label %92, label %34, !llvm.loop !5

39:                                               ; preds = %87, %34
  %40 = phi i64 [ 0, %34 ], [ %90, %87 ]
  %41 = getelementptr inbounds [512 x i32], ptr %3, i64 %35, i64 %40
  br label %42

42:                                               ; preds = %42, %39
  %43 = phi i64 [ 0, %39 ], [ %85, %42 ]
  %44 = phi <4 x i32> [ zeroinitializer, %39 ], [ %83, %42 ]
  %45 = phi <4 x i32> [ zeroinitializer, %39 ], [ %84, %42 ]
  %46 = or disjoint i64 %43, 1
  %47 = or disjoint i64 %43, 2
  %48 = or disjoint i64 %43, 3
  %49 = or disjoint i64 %43, 4
  %50 = or disjoint i64 %43, 5
  %51 = or disjoint i64 %43, 6
  %52 = or disjoint i64 %43, 7
  %53 = getelementptr inbounds [512 x i32], ptr %1, i64 %35, i64 %43
  %54 = getelementptr inbounds i32, ptr %53, i64 4
  %55 = load <4 x i32>, ptr %53, align 16, !tbaa !7
  %56 = load <4 x i32>, ptr %54, align 16, !tbaa !7
  %57 = getelementptr inbounds [512 x i32], ptr %2, i64 %43, i64 %40
  %58 = getelementptr inbounds [512 x i32], ptr %2, i64 %46, i64 %40
  %59 = getelementptr inbounds [512 x i32], ptr %2, i64 %47, i64 %40
  %60 = getelementptr inbounds [512 x i32], ptr %2, i64 %48, i64 %40
  %61 = getelementptr inbounds [512 x i32], ptr %2, i64 %49, i64 %40
  %62 = getelementptr inbounds [512 x i32], ptr %2, i64 %50, i64 %40
  %63 = getelementptr inbounds [512 x i32], ptr %2, i64 %51, i64 %40
  %64 = getelementptr inbounds [512 x i32], ptr %2, i64 %52, i64 %40
  %65 = load i32, ptr %57, align 4, !tbaa !7
  %66 = load i32, ptr %58, align 4, !tbaa !7
  %67 = load i32, ptr %59, align 4, !tbaa !7
  %68 = load i32, ptr %60, align 4, !tbaa !7
  %69 = insertelement <4 x i32> poison, i32 %65, i64 0
  %70 = insertelement <4 x i32> %69, i32 %66, i64 1
  %71 = insertelement <4 x i32> %70, i32 %67, i64 2
  %72 = insertelement <4 x i32> %71, i32 %68, i64 3
  %73 = load i32, ptr %61, align 4, !tbaa !7
  %74 = load i32, ptr %62, align 4, !tbaa !7
  %75 = load i32, ptr %63, align 4, !tbaa !7
  %76 = load i32, ptr %64, align 4, !tbaa !7
  %77 = insertelement <4 x i32> poison, i32 %73, i64 0
  %78 = insertelement <4 x i32> %77, i32 %74, i64 1
  %79 = insertelement <4 x i32> %78, i32 %75, i64 2
  %80 = insertelement <4 x i32> %79, i32 %76, i64 3
  %81 = mul nsw <4 x i32> %72, %55
  %82 = mul nsw <4 x i32> %80, %56
  %83 = add <4 x i32> %81, %44
  %84 = add <4 x i32> %82, %45
  %85 = add nuw i64 %43, 8
  %86 = icmp eq i64 %85, 512
  br i1 %86, label %87, label %42, !llvm.loop !25

87:                                               ; preds = %42
  %88 = add <4 x i32> %84, %83
  %89 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %88)
  store i32 %89, ptr %41, align 4, !tbaa !7
  %90 = add nuw nsw i64 %40, 1
  %91 = icmp eq i64 %90, 512
  br i1 %91, label %36, label %39, !llvm.loop !19

92:                                               ; preds = %36
  %93 = tail call i64 @clock() #8
  %94 = sub nsw i64 %93, %33
  %95 = sitofp i64 %94 to double
  %96 = fdiv double %95, 1.000000e+06
  %97 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  %98 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, double noundef %96)
  %99 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  %100 = load i32, ptr %3, align 16, !tbaa !7
  %101 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %100)
  %102 = getelementptr inbounds [512 x i32], ptr %3, i64 0, i64 1
  %103 = load i32, ptr %102, align 4, !tbaa !7
  %104 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %103)
  %105 = getelementptr inbounds [512 x i32], ptr %3, i64 0, i64 2
  %106 = load i32, ptr %105, align 8, !tbaa !7
  %107 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %106)
  %108 = getelementptr inbounds [512 x i32], ptr %3, i64 0, i64 3
  %109 = load i32, ptr %108, align 4, !tbaa !7
  %110 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %109)
  %111 = getelementptr inbounds [512 x i32], ptr %3, i64 0, i64 4
  %112 = load i32, ptr %111, align 16, !tbaa !7
  %113 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %112)
  %114 = tail call i32 @putchar(i32 10)
  %115 = getelementptr inbounds [512 x i32], ptr %3, i64 1, i64 0
  %116 = load i32, ptr %115, align 16, !tbaa !7
  %117 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %116)
  %118 = getelementptr inbounds [512 x i32], ptr %3, i64 1, i64 1
  %119 = load i32, ptr %118, align 4, !tbaa !7
  %120 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %119)
  %121 = getelementptr inbounds [512 x i32], ptr %3, i64 1, i64 2
  %122 = load i32, ptr %121, align 8, !tbaa !7
  %123 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %122)
  %124 = getelementptr inbounds [512 x i32], ptr %3, i64 1, i64 3
  %125 = load i32, ptr %124, align 4, !tbaa !7
  %126 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %125)
  %127 = getelementptr inbounds [512 x i32], ptr %3, i64 1, i64 4
  %128 = load i32, ptr %127, align 16, !tbaa !7
  %129 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %128)
  %130 = tail call i32 @putchar(i32 10)
  %131 = getelementptr inbounds [512 x i32], ptr %3, i64 2, i64 0
  %132 = load i32, ptr %131, align 16, !tbaa !7
  %133 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %132)
  %134 = getelementptr inbounds [512 x i32], ptr %3, i64 2, i64 1
  %135 = load i32, ptr %134, align 4, !tbaa !7
  %136 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %135)
  %137 = getelementptr inbounds [512 x i32], ptr %3, i64 2, i64 2
  %138 = load i32, ptr %137, align 8, !tbaa !7
  %139 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %138)
  %140 = getelementptr inbounds [512 x i32], ptr %3, i64 2, i64 3
  %141 = load i32, ptr %140, align 4, !tbaa !7
  %142 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %141)
  %143 = getelementptr inbounds [512 x i32], ptr %3, i64 2, i64 4
  %144 = load i32, ptr %143, align 16, !tbaa !7
  %145 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %144)
  %146 = tail call i32 @putchar(i32 10)
  %147 = getelementptr inbounds [512 x i32], ptr %3, i64 3, i64 0
  %148 = load i32, ptr %147, align 16, !tbaa !7
  %149 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %148)
  %150 = getelementptr inbounds [512 x i32], ptr %3, i64 3, i64 1
  %151 = load i32, ptr %150, align 4, !tbaa !7
  %152 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %151)
  %153 = getelementptr inbounds [512 x i32], ptr %3, i64 3, i64 2
  %154 = load i32, ptr %153, align 8, !tbaa !7
  %155 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %154)
  %156 = getelementptr inbounds [512 x i32], ptr %3, i64 3, i64 3
  %157 = load i32, ptr %156, align 4, !tbaa !7
  %158 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %157)
  %159 = getelementptr inbounds [512 x i32], ptr %3, i64 3, i64 4
  %160 = load i32, ptr %159, align 16, !tbaa !7
  %161 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %160)
  %162 = tail call i32 @putchar(i32 10)
  %163 = getelementptr inbounds [512 x i32], ptr %3, i64 4, i64 0
  %164 = load i32, ptr %163, align 16, !tbaa !7
  %165 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %164)
  %166 = getelementptr inbounds [512 x i32], ptr %3, i64 4, i64 1
  %167 = load i32, ptr %166, align 4, !tbaa !7
  %168 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %167)
  %169 = getelementptr inbounds [512 x i32], ptr %3, i64 4, i64 2
  %170 = load i32, ptr %169, align 8, !tbaa !7
  %171 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %170)
  %172 = getelementptr inbounds [512 x i32], ptr %3, i64 4, i64 3
  %173 = load i32, ptr %172, align 4, !tbaa !7
  %174 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %173)
  %175 = getelementptr inbounds [512 x i32], ptr %3, i64 4, i64 4
  %176 = load i32, ptr %175, align 16, !tbaa !7
  %177 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %176)
  %178 = tail call i32 @putchar(i32 10)
  call void @llvm.lifetime.end.p0(i64 1048576, ptr nonnull %3) #8
  call void @llvm.lifetime.end.p0(i64 1048576, ptr nonnull %2) #8
  call void @llvm.lifetime.end.p0(i64 1048576, ptr nonnull %1) #8
  ret i32 0
}

; Function Attrs: nounwind
declare void @srand(i32 noundef) local_unnamed_addr #3

; Function Attrs: nounwind
declare i64 @time(ptr noundef) local_unnamed_addr #3

; Function Attrs: nounwind
declare i64 @clock() local_unnamed_addr #3

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #6

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr nocapture noundef readonly) local_unnamed_addr #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v4i32(<4 x i32>) #7

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nofree nounwind }
attributes #7 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{!"Ubuntu clang version 18.1.8 (++20240731025043+3b5b5c1ec4a3-1~exp1~20240731145144.92)"}
!5 = distinct !{!5, !6}
!6 = !{!"llvm.loop.mustprogress"}
!7 = !{!8, !8, i64 0}
!8 = !{!"int", !9, i64 0}
!9 = !{!"omnipotent char", !10, i64 0}
!10 = !{!"Simple C/C++ TBAA"}
!11 = !{!12}
!12 = distinct !{!12, !13}
!13 = distinct !{!13, !"LVerDomain"}
!14 = !{!15}
!15 = distinct !{!15, !13}
!16 = distinct !{!16, !6, !17, !18}
!17 = !{!"llvm.loop.isvectorized", i32 1}
!18 = !{!"llvm.loop.unroll.runtime.disable"}
!19 = distinct !{!19, !6}
!20 = distinct !{!20, !6, !17}
!21 = distinct !{!21, !6}
!22 = distinct !{!22, !6}
!23 = distinct !{!23, !6}
!24 = distinct !{!24, !6}
!25 = distinct !{!25, !6, !17, !18}
