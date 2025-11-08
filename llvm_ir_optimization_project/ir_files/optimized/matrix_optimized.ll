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
  br label %4

4:                                                ; preds = %3, %13
  %5 = phi i64 [ 32, %3 ], [ %16, %13 ]
  %6 = phi i64 [ 0, %3 ], [ %14, %13 ]
  %7 = trunc i64 %6 to i32
  br label %9

8:                                                ; preds = %13
  ret void

9:                                                ; preds = %4, %21
  %10 = phi i64 [ 32, %4 ], [ %24, %21 ]
  %11 = phi i64 [ 0, %4 ], [ %22, %21 ]
  %12 = trunc i64 %11 to i32
  br label %17

13:                                               ; preds = %21
  %14 = add nuw nsw i64 %6, 32
  %15 = icmp ult i32 %7, 480
  %16 = add nuw nsw i64 %5, 32
  br i1 %15, label %4, label %8, !llvm.loop !9

17:                                               ; preds = %9, %27
  %18 = phi i64 [ 32, %9 ], [ %30, %27 ]
  %19 = phi i64 [ 0, %9 ], [ %28, %27 ]
  %20 = trunc i64 %19 to i32
  br label %25

21:                                               ; preds = %27
  %22 = add nuw nsw i64 %11, 32
  %23 = icmp ult i32 %12, 480
  %24 = add nuw nsw i64 %10, 32
  br i1 %23, label %9, label %13, !llvm.loop !12

25:                                               ; preds = %17, %31
  %26 = phi i64 [ %6, %17 ], [ %32, %31 ]
  br label %34

27:                                               ; preds = %31
  %28 = add nuw nsw i64 %19, 32
  %29 = icmp ult i32 %20, 480
  %30 = add nuw nsw i64 %18, 32
  br i1 %29, label %17, label %21, !llvm.loop !13

31:                                               ; preds = %38
  %32 = add nuw nsw i64 %26, 1
  %33 = icmp eq i64 %32, %5
  br i1 %33, label %27, label %25, !llvm.loop !14

34:                                               ; preds = %25, %38
  %35 = phi i64 [ %19, %25 ], [ %39, %38 ]
  %36 = getelementptr inbounds [512 x i32], ptr %0, i64 %26, i64 %35
  %37 = load i32, ptr %36, align 4, !tbaa !5
  br label %41

38:                                               ; preds = %41
  %39 = add nuw nsw i64 %35, 1
  %40 = icmp eq i64 %39, %18
  br i1 %40, label %31, label %34, !llvm.loop !15

41:                                               ; preds = %34, %41
  %42 = phi i64 [ %11, %34 ], [ %49, %41 ]
  %43 = getelementptr inbounds [512 x i32], ptr %1, i64 %35, i64 %42
  %44 = load i32, ptr %43, align 4, !tbaa !5
  %45 = mul nsw i32 %44, %37
  %46 = getelementptr inbounds [512 x i32], ptr %2, i64 %26, i64 %42
  %47 = load i32, ptr %46, align 4, !tbaa !5
  %48 = add nsw i32 %47, %45
  store i32 %48, ptr %46, align 4, !tbaa !5
  %49 = add nuw nsw i64 %42, 1
  %50 = icmp eq i64 %49, %10
  br i1 %50, label %38, label %41, !llvm.loop !16
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @matrix_multiply_reordered(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, ptr nocapture noundef %2) local_unnamed_addr #0 {
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(1048576) %2, i8 0, i64 1048576, i1 false), !tbaa !5
  br label %4

4:                                                ; preds = %3, %7
  %5 = phi i64 [ 0, %3 ], [ %8, %7 ]
  br label %10

6:                                                ; preds = %7
  ret void

7:                                                ; preds = %14
  %8 = add nuw nsw i64 %5, 1
  %9 = icmp eq i64 %8, 512
  br i1 %9, label %6, label %4, !llvm.loop !17

10:                                               ; preds = %4, %14
  %11 = phi i64 [ 0, %4 ], [ %15, %14 ]
  %12 = getelementptr inbounds [512 x i32], ptr %0, i64 %5, i64 %11
  %13 = load i32, ptr %12, align 4, !tbaa !5
  br label %17

14:                                               ; preds = %17
  %15 = add nuw nsw i64 %11, 1
  %16 = icmp eq i64 %15, 512
  br i1 %16, label %7, label %10, !llvm.loop !18

17:                                               ; preds = %10, %17
  %18 = phi i64 [ 0, %10 ], [ %25, %17 ]
  %19 = getelementptr inbounds [512 x i32], ptr %1, i64 %11, i64 %18
  %20 = load i32, ptr %19, align 4, !tbaa !5
  %21 = mul nsw i32 %20, %13
  %22 = getelementptr inbounds [512 x i32], ptr %2, i64 %5, i64 %18
  %23 = load i32, ptr %22, align 4, !tbaa !5
  %24 = add nsw i32 %23, %21
  store i32 %24, ptr %22, align 4, !tbaa !5
  %25 = add nuw nsw i64 %18, 1
  %26 = icmp eq i64 %25, 512
  br i1 %26, label %14, label %17, !llvm.loop !19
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
  br i1 %7, label %4, label %2, !llvm.loop !20

8:                                                ; preds = %2, %8
  %9 = phi i64 [ 0, %2 ], [ %13, %8 ]
  %10 = tail call i32 @rand() #8
  %11 = srem i32 %10, 100
  %12 = getelementptr inbounds [512 x i32], ptr %0, i64 %3, i64 %9
  store i32 %11, ptr %12, align 4, !tbaa !5
  %13 = add nuw nsw i64 %9, 1
  %14 = icmp eq i64 %13, 512
  br i1 %14, label %5, label %8, !llvm.loop !21
}

; Function Attrs: nounwind
declare i32 @rand() local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define dso_local void @print_matrix_subset(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #4 {
  %3 = icmp sgt i32 %1, 0
  br i1 %3, label %4, label %9

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64
  %6 = zext nneg i32 %1 to i64
  br label %7

7:                                                ; preds = %4, %10
  %8 = phi i64 [ 0, %4 ], [ %12, %10 ]
  br label %14

9:                                                ; preds = %10, %2
  ret void

10:                                               ; preds = %14
  %11 = tail call i32 @putchar(i32 10)
  %12 = add nuw nsw i64 %8, 1
  %13 = icmp eq i64 %12, %5
  br i1 %13, label %9, label %7, !llvm.loop !22

14:                                               ; preds = %7, %14
  %15 = phi i64 [ 0, %7 ], [ %19, %14 ]
  %16 = getelementptr inbounds [512 x i32], ptr %0, i64 %8, i64 %15
  %17 = load i32, ptr %16, align 4, !tbaa !5
  %18 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %17)
  %19 = add nuw nsw i64 %15, 1
  %20 = icmp eq i64 %19, %6
  br i1 %20, label %10, label %14, !llvm.loop !23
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
  br i1 %11, label %19, label %7, !llvm.loop !20

12:                                               ; preds = %12, %7
  %13 = phi i64 [ 0, %7 ], [ %17, %12 ]
  %14 = tail call i32 @rand() #8
  %15 = srem i32 %14, 100
  %16 = getelementptr inbounds [512 x i32], ptr %1, i64 %8, i64 %13
  store i32 %15, ptr %16, align 4, !tbaa !5
  %17 = add nuw nsw i64 %13, 1
  %18 = icmp eq i64 %17, 512
  br i1 %18, label %9, label %12, !llvm.loop !21

19:                                               ; preds = %9, %21
  %20 = phi i64 [ %22, %21 ], [ 0, %9 ]
  br label %24

21:                                               ; preds = %24
  %22 = add nuw nsw i64 %20, 1
  %23 = icmp eq i64 %22, 512
  br i1 %23, label %31, label %19, !llvm.loop !20

24:                                               ; preds = %24, %19
  %25 = phi i64 [ 0, %19 ], [ %29, %24 ]
  %26 = tail call i32 @rand() #8
  %27 = srem i32 %26, 100
  %28 = getelementptr inbounds [512 x i32], ptr %2, i64 %20, i64 %25
  store i32 %27, ptr %28, align 4, !tbaa !5
  %29 = add nuw nsw i64 %25, 1
  %30 = icmp eq i64 %29, 512
  br i1 %30, label %21, label %24, !llvm.loop !21

31:                                               ; preds = %21
  %32 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  %33 = tail call i64 @clock() #8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(1048576) %3, i8 0, i64 1048576, i1 false), !tbaa !5
  br label %34

34:                                               ; preds = %40, %31
  %35 = phi i64 [ 32, %31 ], [ %43, %40 ]
  %36 = phi i64 [ 0, %31 ], [ %41, %40 ]
  br label %37

37:                                               ; preds = %47, %34
  %38 = phi i64 [ 32, %34 ], [ %50, %47 ]
  %39 = phi i64 [ 0, %34 ], [ %48, %47 ]
  br label %44

40:                                               ; preds = %47
  %41 = add nuw nsw i64 %36, 32
  %42 = icmp ult i64 %36, 480
  %43 = add nuw nsw i64 %35, 32
  br i1 %42, label %34, label %77, !llvm.loop !9

44:                                               ; preds = %53, %37
  %45 = phi i64 [ 32, %37 ], [ %56, %53 ]
  %46 = phi i64 [ 0, %37 ], [ %54, %53 ]
  br label %51

47:                                               ; preds = %53
  %48 = add nuw nsw i64 %39, 32
  %49 = icmp ult i64 %39, 480
  %50 = add nuw nsw i64 %38, 32
  br i1 %49, label %37, label %40, !llvm.loop !12

51:                                               ; preds = %57, %44
  %52 = phi i64 [ %36, %44 ], [ %58, %57 ]
  br label %60

53:                                               ; preds = %57
  %54 = add nuw nsw i64 %46, 32
  %55 = icmp ult i64 %46, 480
  %56 = add nuw nsw i64 %45, 32
  br i1 %55, label %44, label %47, !llvm.loop !13

57:                                               ; preds = %64
  %58 = add nuw nsw i64 %52, 1
  %59 = icmp eq i64 %58, %35
  br i1 %59, label %53, label %51, !llvm.loop !14

60:                                               ; preds = %64, %51
  %61 = phi i64 [ %46, %51 ], [ %65, %64 ]
  %62 = getelementptr inbounds [512 x i32], ptr %1, i64 %52, i64 %61
  %63 = load i32, ptr %62, align 4, !tbaa !5
  br label %67

64:                                               ; preds = %67
  %65 = add nuw nsw i64 %61, 1
  %66 = icmp eq i64 %65, %45
  br i1 %66, label %57, label %60, !llvm.loop !15

67:                                               ; preds = %67, %60
  %68 = phi i64 [ %39, %60 ], [ %75, %67 ]
  %69 = getelementptr inbounds [512 x i32], ptr %2, i64 %61, i64 %68
  %70 = load i32, ptr %69, align 4, !tbaa !5
  %71 = mul nsw i32 %70, %63
  %72 = getelementptr inbounds [512 x i32], ptr %3, i64 %52, i64 %68
  %73 = load i32, ptr %72, align 4, !tbaa !5
  %74 = add nsw i32 %73, %71
  store i32 %74, ptr %72, align 4, !tbaa !5
  %75 = add nuw nsw i64 %68, 1
  %76 = icmp eq i64 %75, %38
  br i1 %76, label %64, label %67, !llvm.loop !16

77:                                               ; preds = %40
  %78 = tail call i64 @clock() #8
  %79 = sub nsw i64 %78, %33
  %80 = sitofp i64 %79 to double
  %81 = fdiv double %80, 1.000000e+06
  %82 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  %83 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, double noundef %81)
  %84 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6, i32 noundef 32, i32 noundef 32)
  %85 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.10)
  br label %86

86:                                               ; preds = %88, %77
  %87 = phi i64 [ 0, %77 ], [ %90, %88 ]
  br label %92

88:                                               ; preds = %92
  %89 = tail call i32 @putchar(i32 10)
  %90 = add nuw nsw i64 %87, 1
  %91 = icmp eq i64 %90, 5
  br i1 %91, label %99, label %86, !llvm.loop !22

92:                                               ; preds = %92, %86
  %93 = phi i64 [ 0, %86 ], [ %97, %92 ]
  %94 = getelementptr inbounds [512 x i32], ptr %3, i64 %87, i64 %93
  %95 = load i32, ptr %94, align 4, !tbaa !5
  %96 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %95)
  %97 = add nuw nsw i64 %93, 1
  %98 = icmp eq i64 %97, 5
  br i1 %98, label %88, label %92, !llvm.loop !23

99:                                               ; preds = %88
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
!9 = distinct !{!9, !10, !11}
!10 = !{!"llvm.loop.mustprogress"}
!11 = !{!"llvm.loop.unroll.disable"}
!12 = distinct !{!12, !10, !11}
!13 = distinct !{!13, !10, !11}
!14 = distinct !{!14, !10, !11}
!15 = distinct !{!15, !10, !11}
!16 = distinct !{!16, !10, !11}
!17 = distinct !{!17, !10, !11}
!18 = distinct !{!18, !10, !11}
!19 = distinct !{!19, !10, !11}
!20 = distinct !{!20, !10, !11}
!21 = distinct !{!21, !10, !11}
!22 = distinct !{!22, !10, !11}
!23 = distinct !{!23, !10, !11}
