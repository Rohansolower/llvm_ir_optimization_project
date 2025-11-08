; ModuleID = '/home/project-2025/7/llvm_ir_optimization_project/src/c_code/matrix_optimized.c'
source_filename = "/home/project-2025/7/llvm_ir_optimization_project/src/c_code/matrix_optimized.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@.str = private unnamed_addr constant [5 x i8] c"%6d \00", align 1
@.str.5 = private unnamed_addr constant [26 x i8] c"Time taken: %.3f seconds\0A\00", align 1
@.str.6 = private unnamed_addr constant [19 x i8] c"Block size: %dx%d\0A\00", align 1
@str = private unnamed_addr constant [25 x i8] c"Initializing matrices...\00", align 1
@str.8 = private unnamed_addr constant [56 x i8] c"Performing optimized matrix multiplication (blocked)...\00", align 1
@str.9 = private unnamed_addr constant [43 x i8] c"Optimized matrix multiplication completed!\00", align 1
@str.10 = private unnamed_addr constant [40 x i8] c"\0AFirst 5x5 elements of result matrix C:\00", align 1

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @matrix_multiply_optimized(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, ptr nocapture noundef %2) local_unnamed_addr #0 {
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(1048576) %2, i8 0, i64 1048576, i1 false), !tbaa !5
  %4 = getelementptr i8, ptr %1, i64 63616
  br label %5

5:                                                ; preds = %3, %32
  %6 = phi i64 [ 0, %3 ], [ %36, %32 ]
  %7 = phi i64 [ 32, %3 ], [ %35, %32 ]
  %8 = phi i64 [ 0, %3 ], [ %33, %32 ]
  %9 = shl nuw nsw i64 %6, 16
  %10 = or disjoint i64 %9, 128
  %11 = trunc i64 %8 to i32
  %12 = getelementptr i8, ptr %2, i64 %9
  %13 = getelementptr i8, ptr %2, i64 %10
  br label %15

14:                                               ; preds = %32
  ret void

15:                                               ; preds = %5, %45
  %16 = phi i64 [ 0, %5 ], [ %49, %45 ]
  %17 = phi i64 [ 32, %5 ], [ %48, %45 ]
  %18 = phi i64 [ 0, %5 ], [ %46, %45 ]
  %19 = shl nuw nsw i64 %16, 7
  %20 = trunc i64 %18 to i32
  %21 = getelementptr i8, ptr %1, i64 %19
  %22 = getelementptr i8, ptr %4, i64 %19
  %23 = getelementptr i8, ptr %12, i64 %19
  %24 = getelementptr i8, ptr %13, i64 %19
  %25 = or disjoint i64 %18, 4
  %26 = or disjoint i64 %18, 8
  %27 = or disjoint i64 %18, 12
  %28 = or disjoint i64 %18, 16
  %29 = or disjoint i64 %18, 20
  %30 = or disjoint i64 %18, 24
  %31 = or disjoint i64 %18, 28
  br label %37

32:                                               ; preds = %45
  %33 = add nuw nsw i64 %8, 32
  %34 = icmp ult i32 %11, 480
  %35 = add nuw nsw i64 %7, 32
  %36 = add i64 %6, 1
  br i1 %34, label %5, label %14, !llvm.loop !9

37:                                               ; preds = %67, %15
  %38 = phi i64 [ %71, %67 ], [ 0, %15 ]
  %39 = phi i64 [ %70, %67 ], [ 32, %15 ]
  %40 = phi i64 [ %68, %67 ], [ 0, %15 ]
  %41 = shl nuw nsw i64 %38, 16
  %42 = getelementptr i8, ptr %21, i64 %41
  %43 = getelementptr i8, ptr %22, i64 %41
  %44 = trunc i64 %40 to i32
  br label %50

45:                                               ; preds = %67
  %46 = add nuw nsw i64 %18, 32
  %47 = icmp ult i32 %20, 480
  %48 = add nuw nsw i64 %17, 32
  %49 = add i64 %16, 1
  br i1 %47, label %15, label %32, !llvm.loop !11

50:                                               ; preds = %72, %37
  %51 = phi i64 [ %75, %72 ], [ 0, %37 ]
  %52 = phi i64 [ %73, %72 ], [ %8, %37 ]
  %53 = shl nuw nsw i64 %51, 11
  %54 = getelementptr i8, ptr %23, i64 %53
  %55 = getelementptr i8, ptr %24, i64 %53
  %56 = icmp ult ptr %54, %43
  %57 = icmp ult ptr %42, %55
  %58 = and i1 %56, %57
  %59 = getelementptr inbounds [512 x i32], ptr %2, i64 %52, i64 %18
  %60 = getelementptr inbounds [512 x i32], ptr %2, i64 %52, i64 %25
  %61 = getelementptr inbounds [512 x i32], ptr %2, i64 %52, i64 %26
  %62 = getelementptr inbounds [512 x i32], ptr %2, i64 %52, i64 %27
  %63 = getelementptr inbounds [512 x i32], ptr %2, i64 %52, i64 %28
  %64 = getelementptr inbounds [512 x i32], ptr %2, i64 %52, i64 %29
  %65 = getelementptr inbounds [512 x i32], ptr %2, i64 %52, i64 %30
  %66 = getelementptr inbounds [512 x i32], ptr %2, i64 %52, i64 %31
  br label %76

67:                                               ; preds = %72
  %68 = add nuw nsw i64 %40, 32
  %69 = icmp ult i32 %44, 480
  %70 = add nuw nsw i64 %39, 32
  %71 = add i64 %38, 1
  br i1 %69, label %37, label %45, !llvm.loop !12

72:                                               ; preds = %123
  %73 = add nuw nsw i64 %52, 1
  %74 = icmp eq i64 %73, %7
  %75 = add i64 %51, 1
  br i1 %74, label %67, label %50, !llvm.loop !13

76:                                               ; preds = %123, %50
  %77 = phi i64 [ %40, %50 ], [ %124, %123 ]
  %78 = getelementptr inbounds [512 x i32], ptr %0, i64 %52, i64 %77
  %79 = load i32, ptr %78, align 4, !tbaa !5
  br i1 %58, label %126, label %80

80:                                               ; preds = %76
  %81 = insertelement <4 x i32> poison, i32 %79, i64 0
  %82 = shufflevector <4 x i32> %81, <4 x i32> poison, <4 x i32> zeroinitializer
  %83 = getelementptr inbounds [512 x i32], ptr %1, i64 %77, i64 %18
  %84 = load <4 x i32>, ptr %83, align 4, !tbaa !5, !alias.scope !14
  %85 = mul nsw <4 x i32> %84, %82
  %86 = load <4 x i32>, ptr %59, align 4, !tbaa !5, !alias.scope !17, !noalias !14
  %87 = add nsw <4 x i32> %86, %85
  store <4 x i32> %87, ptr %59, align 4, !tbaa !5, !alias.scope !17, !noalias !14
  %88 = getelementptr inbounds [512 x i32], ptr %1, i64 %77, i64 %25
  %89 = load <4 x i32>, ptr %88, align 4, !tbaa !5, !alias.scope !14
  %90 = mul nsw <4 x i32> %89, %82
  %91 = load <4 x i32>, ptr %60, align 4, !tbaa !5, !alias.scope !17, !noalias !14
  %92 = add nsw <4 x i32> %91, %90
  store <4 x i32> %92, ptr %60, align 4, !tbaa !5, !alias.scope !17, !noalias !14
  %93 = getelementptr inbounds [512 x i32], ptr %1, i64 %77, i64 %26
  %94 = load <4 x i32>, ptr %93, align 4, !tbaa !5, !alias.scope !14
  %95 = mul nsw <4 x i32> %94, %82
  %96 = load <4 x i32>, ptr %61, align 4, !tbaa !5, !alias.scope !17, !noalias !14
  %97 = add nsw <4 x i32> %96, %95
  store <4 x i32> %97, ptr %61, align 4, !tbaa !5, !alias.scope !17, !noalias !14
  %98 = getelementptr inbounds [512 x i32], ptr %1, i64 %77, i64 %27
  %99 = load <4 x i32>, ptr %98, align 4, !tbaa !5, !alias.scope !14
  %100 = mul nsw <4 x i32> %99, %82
  %101 = load <4 x i32>, ptr %62, align 4, !tbaa !5, !alias.scope !17, !noalias !14
  %102 = add nsw <4 x i32> %101, %100
  store <4 x i32> %102, ptr %62, align 4, !tbaa !5, !alias.scope !17, !noalias !14
  %103 = getelementptr inbounds [512 x i32], ptr %1, i64 %77, i64 %28
  %104 = load <4 x i32>, ptr %103, align 4, !tbaa !5, !alias.scope !14
  %105 = mul nsw <4 x i32> %104, %82
  %106 = load <4 x i32>, ptr %63, align 4, !tbaa !5, !alias.scope !17, !noalias !14
  %107 = add nsw <4 x i32> %106, %105
  store <4 x i32> %107, ptr %63, align 4, !tbaa !5, !alias.scope !17, !noalias !14
  %108 = getelementptr inbounds [512 x i32], ptr %1, i64 %77, i64 %29
  %109 = load <4 x i32>, ptr %108, align 4, !tbaa !5, !alias.scope !14
  %110 = mul nsw <4 x i32> %109, %82
  %111 = load <4 x i32>, ptr %64, align 4, !tbaa !5, !alias.scope !17, !noalias !14
  %112 = add nsw <4 x i32> %111, %110
  store <4 x i32> %112, ptr %64, align 4, !tbaa !5, !alias.scope !17, !noalias !14
  %113 = getelementptr inbounds [512 x i32], ptr %1, i64 %77, i64 %30
  %114 = load <4 x i32>, ptr %113, align 4, !tbaa !5, !alias.scope !14
  %115 = mul nsw <4 x i32> %114, %82
  %116 = load <4 x i32>, ptr %65, align 4, !tbaa !5, !alias.scope !17, !noalias !14
  %117 = add nsw <4 x i32> %116, %115
  store <4 x i32> %117, ptr %65, align 4, !tbaa !5, !alias.scope !17, !noalias !14
  %118 = getelementptr inbounds [512 x i32], ptr %1, i64 %77, i64 %31
  %119 = load <4 x i32>, ptr %118, align 4, !tbaa !5, !alias.scope !14
  %120 = mul nsw <4 x i32> %119, %82
  %121 = load <4 x i32>, ptr %66, align 4, !tbaa !5, !alias.scope !17, !noalias !14
  %122 = add nsw <4 x i32> %121, %120
  store <4 x i32> %122, ptr %66, align 4, !tbaa !5, !alias.scope !17, !noalias !14
  br label %123

123:                                              ; preds = %126, %80
  %124 = add nuw nsw i64 %77, 1
  %125 = icmp eq i64 %124, %39
  br i1 %125, label %72, label %76, !llvm.loop !19

126:                                              ; preds = %76, %126
  %127 = phi i64 [ %141, %126 ], [ %18, %76 ]
  %128 = getelementptr inbounds [512 x i32], ptr %1, i64 %77, i64 %127
  %129 = load i32, ptr %128, align 4, !tbaa !5
  %130 = mul nsw i32 %129, %79
  %131 = getelementptr inbounds [512 x i32], ptr %2, i64 %52, i64 %127
  %132 = load i32, ptr %131, align 4, !tbaa !5
  %133 = add nsw i32 %132, %130
  store i32 %133, ptr %131, align 4, !tbaa !5
  %134 = or disjoint i64 %127, 1
  %135 = getelementptr inbounds [512 x i32], ptr %1, i64 %77, i64 %134
  %136 = load i32, ptr %135, align 4, !tbaa !5
  %137 = mul nsw i32 %136, %79
  %138 = getelementptr inbounds [512 x i32], ptr %2, i64 %52, i64 %134
  %139 = load i32, ptr %138, align 4, !tbaa !5
  %140 = add nsw i32 %139, %137
  store i32 %140, ptr %138, align 4, !tbaa !5
  %141 = add nuw nsw i64 %127, 2
  %142 = icmp eq i64 %141, %17
  br i1 %142, label %123, label %126, !llvm.loop !20
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @matrix_multiply_reordered(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, ptr nocapture noundef %2) local_unnamed_addr #0 {
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(1048576) %2, i8 0, i64 1048576, i1 false), !tbaa !5
  %4 = getelementptr i8, ptr %1, i64 1048576
  %5 = getelementptr i8, ptr %2, i64 2048
  br label %6

6:                                                ; preds = %3, %15
  %7 = phi i64 [ 0, %3 ], [ %16, %15 ]
  %8 = shl nuw nsw i64 %7, 11
  %9 = getelementptr i8, ptr %2, i64 %8
  %10 = getelementptr i8, ptr %5, i64 %8
  %11 = icmp ult ptr %9, %4
  %12 = icmp ugt ptr %10, %1
  %13 = and i1 %11, %12
  br label %18

14:                                               ; preds = %15
  ret void

15:                                               ; preds = %41
  %16 = add nuw nsw i64 %7, 1
  %17 = icmp eq i64 %16, 512
  br i1 %17, label %14, label %6, !llvm.loop !22

18:                                               ; preds = %6, %41
  %19 = phi i64 [ 0, %6 ], [ %42, %41 ]
  %20 = getelementptr inbounds [512 x i32], ptr %0, i64 %7, i64 %19
  %21 = load i32, ptr %20, align 4, !tbaa !5
  br i1 %13, label %44, label %22

22:                                               ; preds = %18
  %23 = insertelement <4 x i32> poison, i32 %21, i64 0
  %24 = shufflevector <4 x i32> %23, <4 x i32> poison, <4 x i32> zeroinitializer
  br label %25

25:                                               ; preds = %25, %22
  %26 = phi i64 [ 0, %22 ], [ %39, %25 ]
  %27 = getelementptr inbounds [512 x i32], ptr %1, i64 %19, i64 %26
  %28 = getelementptr inbounds i32, ptr %27, i64 4
  %29 = load <4 x i32>, ptr %27, align 4, !tbaa !5, !alias.scope !23
  %30 = load <4 x i32>, ptr %28, align 4, !tbaa !5, !alias.scope !23
  %31 = mul nsw <4 x i32> %29, %24
  %32 = mul nsw <4 x i32> %30, %24
  %33 = getelementptr inbounds [512 x i32], ptr %2, i64 %7, i64 %26
  %34 = getelementptr inbounds i32, ptr %33, i64 4
  %35 = load <4 x i32>, ptr %33, align 4, !tbaa !5, !alias.scope !26, !noalias !23
  %36 = load <4 x i32>, ptr %34, align 4, !tbaa !5, !alias.scope !26, !noalias !23
  %37 = add nsw <4 x i32> %35, %31
  %38 = add nsw <4 x i32> %36, %32
  store <4 x i32> %37, ptr %33, align 4, !tbaa !5, !alias.scope !26, !noalias !23
  store <4 x i32> %38, ptr %34, align 4, !tbaa !5, !alias.scope !26, !noalias !23
  %39 = add nuw i64 %26, 8
  %40 = icmp eq i64 %39, 512
  br i1 %40, label %41, label %25, !llvm.loop !28

41:                                               ; preds = %25, %44
  %42 = add nuw nsw i64 %19, 1
  %43 = icmp eq i64 %42, 512
  br i1 %43, label %15, label %18, !llvm.loop !30

44:                                               ; preds = %18, %44
  %45 = phi i64 [ %59, %44 ], [ 0, %18 ]
  %46 = getelementptr inbounds [512 x i32], ptr %1, i64 %19, i64 %45
  %47 = load i32, ptr %46, align 4, !tbaa !5
  %48 = mul nsw i32 %47, %21
  %49 = getelementptr inbounds [512 x i32], ptr %2, i64 %7, i64 %45
  %50 = load i32, ptr %49, align 4, !tbaa !5
  %51 = add nsw i32 %50, %48
  store i32 %51, ptr %49, align 4, !tbaa !5
  %52 = or disjoint i64 %45, 1
  %53 = getelementptr inbounds [512 x i32], ptr %1, i64 %19, i64 %52
  %54 = load i32, ptr %53, align 4, !tbaa !5
  %55 = mul nsw i32 %54, %21
  %56 = getelementptr inbounds [512 x i32], ptr %2, i64 %7, i64 %52
  %57 = load i32, ptr %56, align 4, !tbaa !5
  %58 = add nsw i32 %57, %55
  store i32 %58, ptr %56, align 4, !tbaa !5
  %59 = add nuw nsw i64 %45, 2
  %60 = icmp eq i64 %59, 512
  br i1 %60, label %41, label %44, !llvm.loop !31
}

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
  br i1 %7, label %4, label %2, !llvm.loop !32

8:                                                ; preds = %2, %8
  %9 = phi i64 [ 0, %2 ], [ %13, %8 ]
  %10 = tail call i32 @rand() #8
  %11 = srem i32 %10, 100
  %12 = getelementptr inbounds [512 x i32], ptr %0, i64 %3, i64 %9
  store i32 %11, ptr %12, align 4, !tbaa !5
  %13 = add nuw nsw i64 %9, 1
  %14 = icmp eq i64 %13, 512
  br i1 %14, label %5, label %8, !llvm.loop !33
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
  br i1 %12, label %8, label %6, !llvm.loop !34

13:                                               ; preds = %6, %13
  %14 = phi i64 [ 0, %6 ], [ %18, %13 ]
  %15 = getelementptr inbounds [512 x i32], ptr %0, i64 %7, i64 %14
  %16 = load i32, ptr %15, align 4, !tbaa !5
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %16)
  %18 = add nuw nsw i64 %14, 1
  %19 = icmp eq i64 %18, %5
  br i1 %19, label %9, label %13, !llvm.loop !35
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
  br i1 %11, label %19, label %7, !llvm.loop !32

12:                                               ; preds = %12, %7
  %13 = phi i64 [ 0, %7 ], [ %17, %12 ]
  %14 = tail call i32 @rand() #8
  %15 = srem i32 %14, 100
  %16 = getelementptr inbounds [512 x i32], ptr %1, i64 %8, i64 %13
  store i32 %15, ptr %16, align 4, !tbaa !5
  %17 = add nuw nsw i64 %13, 1
  %18 = icmp eq i64 %17, 512
  br i1 %18, label %9, label %12, !llvm.loop !33

19:                                               ; preds = %9, %21
  %20 = phi i64 [ %22, %21 ], [ 0, %9 ]
  br label %24

21:                                               ; preds = %24
  %22 = add nuw nsw i64 %20, 1
  %23 = icmp eq i64 %22, 512
  br i1 %23, label %31, label %19, !llvm.loop !32

24:                                               ; preds = %24, %19
  %25 = phi i64 [ 0, %19 ], [ %29, %24 ]
  %26 = tail call i32 @rand() #8
  %27 = srem i32 %26, 100
  %28 = getelementptr inbounds [512 x i32], ptr %2, i64 %20, i64 %25
  store i32 %27, ptr %28, align 4, !tbaa !5
  %29 = add nuw nsw i64 %25, 1
  %30 = icmp eq i64 %29, 512
  br i1 %30, label %21, label %24, !llvm.loop !33

31:                                               ; preds = %21
  %32 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  %33 = tail call i64 @clock() #8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(1048576) %3, i8 0, i64 1048576, i1 false), !tbaa !5
  br label %34

34:                                               ; preds = %46, %31
  %35 = phi i64 [ 32, %31 ], [ %49, %46 ]
  %36 = phi i64 [ 0, %31 ], [ %47, %46 ]
  br label %37

37:                                               ; preds = %53, %34
  %38 = phi i64 [ 0, %34 ], [ %54, %53 ]
  %39 = or disjoint i64 %38, 4
  %40 = or disjoint i64 %38, 8
  %41 = or disjoint i64 %38, 12
  %42 = or disjoint i64 %38, 16
  %43 = or disjoint i64 %38, 20
  %44 = or disjoint i64 %38, 24
  %45 = or disjoint i64 %38, 28
  br label %50

46:                                               ; preds = %53
  %47 = add nuw nsw i64 %36, 32
  %48 = icmp ult i64 %36, 480
  %49 = add nuw nsw i64 %35, 32
  br i1 %48, label %34, label %129, !llvm.loop !9

50:                                               ; preds = %74, %37
  %51 = phi i64 [ 32, %37 ], [ %77, %74 ]
  %52 = phi i64 [ 0, %37 ], [ %75, %74 ]
  br label %56

53:                                               ; preds = %74
  %54 = add nuw nsw i64 %38, 32
  %55 = icmp ult i64 %38, 480
  br i1 %55, label %37, label %46, !llvm.loop !11

56:                                               ; preds = %78, %50
  %57 = phi i64 [ %36, %50 ], [ %79, %78 ]
  %58 = getelementptr inbounds [512 x i32], ptr %3, i64 %57, i64 %38
  %59 = getelementptr inbounds [512 x i32], ptr %3, i64 %57, i64 %39
  %60 = getelementptr inbounds [512 x i32], ptr %3, i64 %57, i64 %40
  %61 = getelementptr inbounds [512 x i32], ptr %3, i64 %57, i64 %41
  %62 = getelementptr inbounds [512 x i32], ptr %3, i64 %57, i64 %42
  %63 = getelementptr inbounds [512 x i32], ptr %3, i64 %57, i64 %43
  %64 = getelementptr inbounds [512 x i32], ptr %3, i64 %57, i64 %44
  %65 = getelementptr inbounds [512 x i32], ptr %3, i64 %57, i64 %45
  %66 = load <4 x i32>, ptr %58, align 16, !tbaa !5
  %67 = load <4 x i32>, ptr %59, align 16, !tbaa !5
  %68 = load <4 x i32>, ptr %60, align 16, !tbaa !5
  %69 = load <4 x i32>, ptr %61, align 16, !tbaa !5
  %70 = load <4 x i32>, ptr %62, align 16, !tbaa !5
  %71 = load <4 x i32>, ptr %63, align 16, !tbaa !5
  %72 = load <4 x i32>, ptr %64, align 16, !tbaa !5
  %73 = load <4 x i32>, ptr %65, align 16, !tbaa !5
  br label %81

74:                                               ; preds = %78
  %75 = add nuw nsw i64 %52, 32
  %76 = icmp ult i64 %52, 480
  %77 = add nuw nsw i64 %51, 32
  br i1 %76, label %50, label %53, !llvm.loop !12

78:                                               ; preds = %81
  store <4 x i32> %98, ptr %58, align 16, !tbaa !5
  store <4 x i32> %102, ptr %59, align 16, !tbaa !5
  store <4 x i32> %106, ptr %60, align 16, !tbaa !5
  store <4 x i32> %110, ptr %61, align 16, !tbaa !5
  store <4 x i32> %114, ptr %62, align 16, !tbaa !5
  store <4 x i32> %118, ptr %63, align 16, !tbaa !5
  store <4 x i32> %122, ptr %64, align 16, !tbaa !5
  store <4 x i32> %126, ptr %65, align 16, !tbaa !5
  %79 = add nuw nsw i64 %57, 1
  %80 = icmp eq i64 %79, %35
  br i1 %80, label %74, label %56, !llvm.loop !13

81:                                               ; preds = %56, %81
  %82 = phi <4 x i32> [ %73, %56 ], [ %126, %81 ]
  %83 = phi <4 x i32> [ %72, %56 ], [ %122, %81 ]
  %84 = phi <4 x i32> [ %71, %56 ], [ %118, %81 ]
  %85 = phi <4 x i32> [ %70, %56 ], [ %114, %81 ]
  %86 = phi <4 x i32> [ %69, %56 ], [ %110, %81 ]
  %87 = phi <4 x i32> [ %68, %56 ], [ %106, %81 ]
  %88 = phi <4 x i32> [ %67, %56 ], [ %102, %81 ]
  %89 = phi <4 x i32> [ %66, %56 ], [ %98, %81 ]
  %90 = phi i64 [ %52, %56 ], [ %127, %81 ]
  %91 = getelementptr inbounds [512 x i32], ptr %1, i64 %57, i64 %90
  %92 = load i32, ptr %91, align 4, !tbaa !5
  %93 = insertelement <4 x i32> poison, i32 %92, i64 0
  %94 = shufflevector <4 x i32> %93, <4 x i32> poison, <4 x i32> zeroinitializer
  %95 = getelementptr inbounds [512 x i32], ptr %2, i64 %90, i64 %38
  %96 = load <4 x i32>, ptr %95, align 16, !tbaa !5
  %97 = mul nsw <4 x i32> %96, %94
  %98 = add nsw <4 x i32> %89, %97
  %99 = getelementptr inbounds [512 x i32], ptr %2, i64 %90, i64 %39
  %100 = load <4 x i32>, ptr %99, align 16, !tbaa !5
  %101 = mul nsw <4 x i32> %100, %94
  %102 = add nsw <4 x i32> %88, %101
  %103 = getelementptr inbounds [512 x i32], ptr %2, i64 %90, i64 %40
  %104 = load <4 x i32>, ptr %103, align 16, !tbaa !5
  %105 = mul nsw <4 x i32> %104, %94
  %106 = add nsw <4 x i32> %87, %105
  %107 = getelementptr inbounds [512 x i32], ptr %2, i64 %90, i64 %41
  %108 = load <4 x i32>, ptr %107, align 16, !tbaa !5
  %109 = mul nsw <4 x i32> %108, %94
  %110 = add nsw <4 x i32> %86, %109
  %111 = getelementptr inbounds [512 x i32], ptr %2, i64 %90, i64 %42
  %112 = load <4 x i32>, ptr %111, align 16, !tbaa !5
  %113 = mul nsw <4 x i32> %112, %94
  %114 = add nsw <4 x i32> %85, %113
  %115 = getelementptr inbounds [512 x i32], ptr %2, i64 %90, i64 %43
  %116 = load <4 x i32>, ptr %115, align 16, !tbaa !5
  %117 = mul nsw <4 x i32> %116, %94
  %118 = add nsw <4 x i32> %84, %117
  %119 = getelementptr inbounds [512 x i32], ptr %2, i64 %90, i64 %44
  %120 = load <4 x i32>, ptr %119, align 16, !tbaa !5
  %121 = mul nsw <4 x i32> %120, %94
  %122 = add nsw <4 x i32> %83, %121
  %123 = getelementptr inbounds [512 x i32], ptr %2, i64 %90, i64 %45
  %124 = load <4 x i32>, ptr %123, align 16, !tbaa !5
  %125 = mul nsw <4 x i32> %124, %94
  %126 = add nsw <4 x i32> %82, %125
  %127 = add nuw nsw i64 %90, 1
  %128 = icmp eq i64 %127, %51
  br i1 %128, label %78, label %81, !llvm.loop !19

129:                                              ; preds = %46
  %130 = tail call i64 @clock() #8
  %131 = sub nsw i64 %130, %33
  %132 = sitofp i64 %131 to double
  %133 = fdiv double %132, 1.000000e+06
  %134 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  %135 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, double noundef %133)
  %136 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6, i32 noundef 32, i32 noundef 32)
  %137 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  %138 = load i32, ptr %3, align 16, !tbaa !5
  %139 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %138)
  %140 = getelementptr inbounds [512 x i32], ptr %3, i64 0, i64 1
  %141 = load i32, ptr %140, align 4, !tbaa !5
  %142 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %141)
  %143 = getelementptr inbounds [512 x i32], ptr %3, i64 0, i64 2
  %144 = load i32, ptr %143, align 8, !tbaa !5
  %145 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %144)
  %146 = getelementptr inbounds [512 x i32], ptr %3, i64 0, i64 3
  %147 = load i32, ptr %146, align 4, !tbaa !5
  %148 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %147)
  %149 = getelementptr inbounds [512 x i32], ptr %3, i64 0, i64 4
  %150 = load i32, ptr %149, align 16, !tbaa !5
  %151 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %150)
  %152 = tail call i32 @putchar(i32 10)
  %153 = getelementptr inbounds [512 x i32], ptr %3, i64 1, i64 0
  %154 = load i32, ptr %153, align 16, !tbaa !5
  %155 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %154)
  %156 = getelementptr inbounds [512 x i32], ptr %3, i64 1, i64 1
  %157 = load i32, ptr %156, align 4, !tbaa !5
  %158 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %157)
  %159 = getelementptr inbounds [512 x i32], ptr %3, i64 1, i64 2
  %160 = load i32, ptr %159, align 8, !tbaa !5
  %161 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %160)
  %162 = getelementptr inbounds [512 x i32], ptr %3, i64 1, i64 3
  %163 = load i32, ptr %162, align 4, !tbaa !5
  %164 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %163)
  %165 = getelementptr inbounds [512 x i32], ptr %3, i64 1, i64 4
  %166 = load i32, ptr %165, align 16, !tbaa !5
  %167 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %166)
  %168 = tail call i32 @putchar(i32 10)
  %169 = getelementptr inbounds [512 x i32], ptr %3, i64 2, i64 0
  %170 = load i32, ptr %169, align 16, !tbaa !5
  %171 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %170)
  %172 = getelementptr inbounds [512 x i32], ptr %3, i64 2, i64 1
  %173 = load i32, ptr %172, align 4, !tbaa !5
  %174 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %173)
  %175 = getelementptr inbounds [512 x i32], ptr %3, i64 2, i64 2
  %176 = load i32, ptr %175, align 8, !tbaa !5
  %177 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %176)
  %178 = getelementptr inbounds [512 x i32], ptr %3, i64 2, i64 3
  %179 = load i32, ptr %178, align 4, !tbaa !5
  %180 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %179)
  %181 = getelementptr inbounds [512 x i32], ptr %3, i64 2, i64 4
  %182 = load i32, ptr %181, align 16, !tbaa !5
  %183 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %182)
  %184 = tail call i32 @putchar(i32 10)
  %185 = getelementptr inbounds [512 x i32], ptr %3, i64 3, i64 0
  %186 = load i32, ptr %185, align 16, !tbaa !5
  %187 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %186)
  %188 = getelementptr inbounds [512 x i32], ptr %3, i64 3, i64 1
  %189 = load i32, ptr %188, align 4, !tbaa !5
  %190 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %189)
  %191 = getelementptr inbounds [512 x i32], ptr %3, i64 3, i64 2
  %192 = load i32, ptr %191, align 8, !tbaa !5
  %193 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %192)
  %194 = getelementptr inbounds [512 x i32], ptr %3, i64 3, i64 3
  %195 = load i32, ptr %194, align 4, !tbaa !5
  %196 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %195)
  %197 = getelementptr inbounds [512 x i32], ptr %3, i64 3, i64 4
  %198 = load i32, ptr %197, align 16, !tbaa !5
  %199 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %198)
  %200 = tail call i32 @putchar(i32 10)
  %201 = getelementptr inbounds [512 x i32], ptr %3, i64 4, i64 0
  %202 = load i32, ptr %201, align 16, !tbaa !5
  %203 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %202)
  %204 = getelementptr inbounds [512 x i32], ptr %3, i64 4, i64 1
  %205 = load i32, ptr %204, align 4, !tbaa !5
  %206 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %205)
  %207 = getelementptr inbounds [512 x i32], ptr %3, i64 4, i64 2
  %208 = load i32, ptr %207, align 8, !tbaa !5
  %209 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %208)
  %210 = getelementptr inbounds [512 x i32], ptr %3, i64 4, i64 3
  %211 = load i32, ptr %210, align 4, !tbaa !5
  %212 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %211)
  %213 = getelementptr inbounds [512 x i32], ptr %3, i64 4, i64 4
  %214 = load i32, ptr %213, align 16, !tbaa !5
  %215 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %214)
  %216 = tail call i32 @putchar(i32 10)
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

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #7

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nofree nounwind }
attributes #7 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #8 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{!"Ubuntu clang version 18.1.8 (++20240731025043+3b5b5c1ec4a3-1~exp1~20240731145144.92)"}
!5 = !{!6, !6, i64 0}
!6 = !{!"int", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C/C++ TBAA"}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.mustprogress"}
!11 = distinct !{!11, !10}
!12 = distinct !{!12, !10}
!13 = distinct !{!13, !10}
!14 = !{!15}
!15 = distinct !{!15, !16}
!16 = distinct !{!16, !"LVerDomain"}
!17 = !{!18}
!18 = distinct !{!18, !16}
!19 = distinct !{!19, !10}
!20 = distinct !{!20, !10, !21}
!21 = !{!"llvm.loop.isvectorized", i32 1}
!22 = distinct !{!22, !10}
!23 = !{!24}
!24 = distinct !{!24, !25}
!25 = distinct !{!25, !"LVerDomain"}
!26 = !{!27}
!27 = distinct !{!27, !25}
!28 = distinct !{!28, !10, !21, !29}
!29 = !{!"llvm.loop.unroll.runtime.disable"}
!30 = distinct !{!30, !10}
!31 = distinct !{!31, !10, !21}
!32 = distinct !{!32, !10}
!33 = distinct !{!33, !10}
!34 = distinct !{!34, !10}
!35 = distinct !{!35, !10}
