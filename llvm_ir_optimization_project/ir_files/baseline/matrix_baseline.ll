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
  br label %4

4:                                                ; preds = %3, %7
  %5 = phi i64 [ 0, %3 ], [ %8, %7 ]
  br label %10

6:                                                ; preds = %7
  ret void

7:                                                ; preds = %13
  %8 = add nuw nsw i64 %5, 1
  %9 = icmp eq i64 %8, 512
  br i1 %9, label %6, label %4, !llvm.loop !5

10:                                               ; preds = %4, %13
  %11 = phi i64 [ 0, %4 ], [ %14, %13 ]
  %12 = getelementptr inbounds [512 x i32], ptr %2, i64 %5, i64 %11
  store i32 0, ptr %12, align 4, !tbaa !8
  br label %16

13:                                               ; preds = %16
  %14 = add nuw nsw i64 %11, 1
  %15 = icmp eq i64 %14, 512
  br i1 %15, label %7, label %10, !llvm.loop !12

16:                                               ; preds = %10, %16
  %17 = phi i64 [ 0, %10 ], [ %25, %16 ]
  %18 = phi i32 [ 0, %10 ], [ %24, %16 ]
  %19 = getelementptr inbounds [512 x i32], ptr %0, i64 %5, i64 %17
  %20 = load i32, ptr %19, align 4, !tbaa !8
  %21 = getelementptr inbounds [512 x i32], ptr %1, i64 %17, i64 %11
  %22 = load i32, ptr %21, align 4, !tbaa !8
  %23 = mul nsw i32 %22, %20
  %24 = add nsw i32 %18, %23
  store i32 %24, ptr %12, align 4, !tbaa !8
  %25 = add nuw nsw i64 %17, 1
  %26 = icmp eq i64 %25, 512
  br i1 %26, label %13, label %16, !llvm.loop !13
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
  br i1 %7, label %4, label %2, !llvm.loop !14

8:                                                ; preds = %2, %8
  %9 = phi i64 [ 0, %2 ], [ %13, %8 ]
  %10 = tail call i32 @rand() #7
  %11 = srem i32 %10, 100
  %12 = getelementptr inbounds [512 x i32], ptr %0, i64 %3, i64 %9
  store i32 %11, ptr %12, align 4, !tbaa !8
  %13 = add nuw nsw i64 %9, 1
  %14 = icmp eq i64 %13, 512
  br i1 %14, label %5, label %8, !llvm.loop !15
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
  br i1 %13, label %9, label %7, !llvm.loop !16

14:                                               ; preds = %7, %14
  %15 = phi i64 [ 0, %7 ], [ %19, %14 ]
  %16 = getelementptr inbounds [512 x i32], ptr %0, i64 %8, i64 %15
  %17 = load i32, ptr %16, align 4, !tbaa !8
  %18 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %17)
  %19 = add nuw nsw i64 %15, 1
  %20 = icmp eq i64 %19, %6
  br i1 %20, label %10, label %14, !llvm.loop !17
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #5

; Function Attrs: nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #2 {
  %1 = alloca [512 x [512 x i32]], align 16
  %2 = alloca [512 x [512 x i32]], align 16
  %3 = alloca [512 x [512 x i32]], align 16
  call void @llvm.lifetime.start.p0(i64 1048576, ptr nonnull %1) #7
  call void @llvm.lifetime.start.p0(i64 1048576, ptr nonnull %2) #7
  call void @llvm.lifetime.start.p0(i64 1048576, ptr nonnull %3) #7
  %4 = tail call i64 @time(ptr noundef null) #7
  %5 = trunc i64 %4 to i32
  tail call void @srand(i32 noundef %5) #7
  %6 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  br label %7

7:                                                ; preds = %9, %0
  %8 = phi i64 [ 0, %0 ], [ %10, %9 ]
  br label %12

9:                                                ; preds = %12
  %10 = add nuw nsw i64 %8, 1
  %11 = icmp eq i64 %10, 512
  br i1 %11, label %19, label %7, !llvm.loop !14

12:                                               ; preds = %12, %7
  %13 = phi i64 [ 0, %7 ], [ %17, %12 ]
  %14 = tail call i32 @rand() #7
  %15 = srem i32 %14, 100
  %16 = getelementptr inbounds [512 x i32], ptr %1, i64 %8, i64 %13
  store i32 %15, ptr %16, align 4, !tbaa !8
  %17 = add nuw nsw i64 %13, 1
  %18 = icmp eq i64 %17, 512
  br i1 %18, label %9, label %12, !llvm.loop !15

19:                                               ; preds = %9, %21
  %20 = phi i64 [ %22, %21 ], [ 0, %9 ]
  br label %24

21:                                               ; preds = %24
  %22 = add nuw nsw i64 %20, 1
  %23 = icmp eq i64 %22, 512
  br i1 %23, label %31, label %19, !llvm.loop !14

24:                                               ; preds = %24, %19
  %25 = phi i64 [ 0, %19 ], [ %29, %24 ]
  %26 = tail call i32 @rand() #7
  %27 = srem i32 %26, 100
  %28 = getelementptr inbounds [512 x i32], ptr %2, i64 %20, i64 %25
  store i32 %27, ptr %28, align 4, !tbaa !8
  %29 = add nuw nsw i64 %25, 1
  %30 = icmp eq i64 %29, 512
  br i1 %30, label %21, label %24, !llvm.loop !15

31:                                               ; preds = %21
  %32 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.7)
  %33 = tail call i64 @clock() #7
  br label %34

34:                                               ; preds = %36, %31
  %35 = phi i64 [ 0, %31 ], [ %37, %36 ]
  br label %39

36:                                               ; preds = %42
  %37 = add nuw nsw i64 %35, 1
  %38 = icmp eq i64 %37, 512
  br i1 %38, label %56, label %34, !llvm.loop !5

39:                                               ; preds = %42, %34
  %40 = phi i64 [ 0, %34 ], [ %43, %42 ]
  %41 = getelementptr inbounds [512 x i32], ptr %3, i64 %35, i64 %40
  store i32 0, ptr %41, align 4, !tbaa !8
  br label %45

42:                                               ; preds = %45
  store i32 %53, ptr %41, align 4, !tbaa !8
  %43 = add nuw nsw i64 %40, 1
  %44 = icmp eq i64 %43, 512
  br i1 %44, label %36, label %39, !llvm.loop !12

45:                                               ; preds = %45, %39
  %46 = phi i64 [ 0, %39 ], [ %54, %45 ]
  %47 = phi i32 [ 0, %39 ], [ %53, %45 ]
  %48 = getelementptr inbounds [512 x i32], ptr %1, i64 %35, i64 %46
  %49 = load i32, ptr %48, align 4, !tbaa !8
  %50 = getelementptr inbounds [512 x i32], ptr %2, i64 %46, i64 %40
  %51 = load i32, ptr %50, align 4, !tbaa !8
  %52 = mul nsw i32 %51, %49
  %53 = add nsw i32 %52, %47
  %54 = add nuw nsw i64 %46, 1
  %55 = icmp eq i64 %54, 512
  br i1 %55, label %42, label %45, !llvm.loop !13

56:                                               ; preds = %36
  %57 = tail call i64 @clock() #7
  %58 = sub nsw i64 %57, %33
  %59 = sitofp i64 %58 to double
  %60 = fdiv double %59, 1.000000e+06
  %61 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.8)
  %62 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5, double noundef %60)
  %63 = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.9)
  br label %64

64:                                               ; preds = %66, %56
  %65 = phi i64 [ 0, %56 ], [ %68, %66 ]
  br label %70

66:                                               ; preds = %70
  %67 = tail call i32 @putchar(i32 10)
  %68 = add nuw nsw i64 %65, 1
  %69 = icmp eq i64 %68, 5
  br i1 %69, label %77, label %64, !llvm.loop !16

70:                                               ; preds = %70, %64
  %71 = phi i64 [ 0, %64 ], [ %75, %70 ]
  %72 = getelementptr inbounds [512 x i32], ptr %3, i64 %65, i64 %71
  %73 = load i32, ptr %72, align 4, !tbaa !8
  %74 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef %73)
  %75 = add nuw nsw i64 %71, 1
  %76 = icmp eq i64 %75, 5
  br i1 %76, label %66, label %70, !llvm.loop !17

77:                                               ; preds = %66
  call void @llvm.lifetime.end.p0(i64 1048576, ptr nonnull %3) #7
  call void @llvm.lifetime.end.p0(i64 1048576, ptr nonnull %2) #7
  call void @llvm.lifetime.end.p0(i64 1048576, ptr nonnull %1) #7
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

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nofree nounwind }
attributes #7 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{!"Ubuntu clang version 18.1.8 (++20240731025043+3b5b5c1ec4a3-1~exp1~20240731145144.92)"}
!5 = distinct !{!5, !6, !7}
!6 = !{!"llvm.loop.mustprogress"}
!7 = !{!"llvm.loop.unroll.disable"}
!8 = !{!9, !9, i64 0}
!9 = !{!"int", !10, i64 0}
!10 = !{!"omnipotent char", !11, i64 0}
!11 = !{!"Simple C/C++ TBAA"}
!12 = distinct !{!12, !6, !7}
!13 = distinct !{!13, !6, !7}
!14 = distinct !{!14, !6, !7}
!15 = distinct !{!15, !6, !7}
!16 = distinct !{!16, !6, !7}
!17 = distinct !{!17, !6, !7}
