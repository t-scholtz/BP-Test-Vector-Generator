; ModuleID = 'run.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@.str = private unnamed_addr constant [2 x i8] c"a\00", align 1
@.str.1 = private unnamed_addr constant [14 x i8] c"Ouput value: \00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @getchar_uart() #0 !dbg !11 {
entry:
  %a = alloca i32, align 4
  call void @llvm.dbg.declare(metadata i32* %a, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = bitcast i32* %a to i8*, !dbg !17
  call void @klee_make_symbolic(i8* %0, i64 4, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str, i64 0, i64 0)), !dbg !18
  %1 = load i32, i32* %a, align 4, !dbg !19
  ret i32 %1, !dbg !20
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local void @klee_make_symbolic(i8*, i64, i8*) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @putchar_uart(i32 %value) #0 !dbg !21 {
entry:
  %value.addr = alloca i32, align 4
  store i32 %value, i32* %value.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %value.addr, metadata !24, metadata !DIExpression()), !dbg !25
  %0 = load i32, i32* %value.addr, align 4, !dbg !26
  call void (i8*, ...) @klee_print_expr(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @.str.1, i64 0, i64 0), i32 %0), !dbg !27
  ret void, !dbg !28
}

declare dso_local void @klee_print_expr(i8*, ...) #2

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !29 {
entry:
  %call = call i32 bitcast (void ()* @benchmark_main to i32 ()*)(), !dbg !30
  ret i32 0, !dbg !31
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @benchmark_main() #0 !dbg !32 {
entry:
  %input = alloca i32, align 4
  call void @llvm.dbg.declare(metadata i32* %input, metadata !35, metadata !DIExpression()), !dbg !36
  %call = call i32 (...) bitcast (i32 ()* @getchar_uart to i32 (...)*)(), !dbg !37
  store i32 %call, i32* %input, align 4, !dbg !38
  %0 = load i32, i32* %input, align 4, !dbg !39
  %cmp = icmp sge i32 %0, 100, !dbg !41
  br i1 %cmp, label %if.then, label %if.else, !dbg !42

if.then:                                          ; preds = %entry
  call void @putchar_uart(i32 1), !dbg !43
  br label %if.end, !dbg !45

if.else:                                          ; preds = %entry
  call void @putchar_uart(i32 0), !dbg !46
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  ret void, !dbg !48
}

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0, !3}
!llvm.ident = !{!5, !5}
!llvm.module.flags = !{!6, !7, !8, !9, !10}

!0 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, producer: "clang version 13.0.1 (https://github.com/llvm/llvm-project.git 75e33f71c2dae584b13a7d1186ae0a038ba98838)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "main.c", directory: "/home/klee/project")
!2 = !{}
!3 = distinct !DICompileUnit(language: DW_LANG_C99, file: !4, producer: "clang version 13.0.1 (https://github.com/llvm/llvm-project.git 75e33f71c2dae584b13a7d1186ae0a038ba98838)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !2, splitDebugInlining: false, nameTableKind: None)
!4 = !DIFile(filename: "source.c", directory: "/home/klee/project")
!5 = !{!"clang version 13.0.1 (https://github.com/llvm/llvm-project.git 75e33f71c2dae584b13a7d1186ae0a038ba98838)"}
!6 = !{i32 7, !"Dwarf Version", i32 4}
!7 = !{i32 2, !"Debug Info Version", i32 3}
!8 = !{i32 1, !"wchar_size", i32 4}
!9 = !{i32 7, !"uwtable", i32 1}
!10 = !{i32 7, !"frame-pointer", i32 2}
!11 = distinct !DISubprogram(name: "getchar_uart", scope: !1, file: !1, line: 5, type: !12, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!12 = !DISubroutineType(types: !13)
!13 = !{!14}
!14 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!15 = !DILocalVariable(name: "a", scope: !11, file: !1, line: 6, type: !14)
!16 = !DILocation(line: 6, column: 9, scope: !11)
!17 = !DILocation(line: 7, column: 24, scope: !11)
!18 = !DILocation(line: 7, column: 5, scope: !11)
!19 = !DILocation(line: 8, column: 12, scope: !11)
!20 = !DILocation(line: 8, column: 5, scope: !11)
!21 = distinct !DISubprogram(name: "putchar_uart", scope: !1, file: !1, line: 11, type: !22, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!22 = !DISubroutineType(types: !23)
!23 = !{null, !14}
!24 = !DILocalVariable(name: "value", arg: 1, scope: !21, file: !1, line: 11, type: !14)
!25 = !DILocation(line: 11, column: 23, scope: !21)
!26 = !DILocation(line: 12, column: 38, scope: !21)
!27 = !DILocation(line: 12, column: 5, scope: !21)
!28 = !DILocation(line: 13, column: 1, scope: !21)
!29 = distinct !DISubprogram(name: "main", scope: !1, file: !1, line: 15, type: !12, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !2)
!30 = !DILocation(line: 17, column: 5, scope: !29)
!31 = !DILocation(line: 19, column: 1, scope: !29)
!32 = distinct !DISubprogram(name: "benchmark_main", scope: !4, file: !4, line: 8, type: !33, scopeLine: 8, spFlags: DISPFlagDefinition, unit: !3, retainedNodes: !2)
!33 = !DISubroutineType(types: !34)
!34 = !{null}
!35 = !DILocalVariable(name: "input", scope: !32, file: !4, line: 9, type: !14)
!36 = !DILocation(line: 9, column: 9, scope: !32)
!37 = !DILocation(line: 10, column: 13, scope: !32)
!38 = !DILocation(line: 10, column: 11, scope: !32)
!39 = !DILocation(line: 11, column: 9, scope: !40)
!40 = distinct !DILexicalBlock(scope: !32, file: !4, line: 11, column: 9)
!41 = !DILocation(line: 11, column: 15, scope: !40)
!42 = !DILocation(line: 11, column: 9, scope: !32)
!43 = !DILocation(line: 12, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !40, file: !4, line: 11, column: 29)
!45 = !DILocation(line: 13, column: 5, scope: !44)
!46 = !DILocation(line: 14, column: 9, scope: !47)
!47 = distinct !DILexicalBlock(scope: !40, file: !4, line: 13, column: 12)
!48 = !DILocation(line: 17, column: 5, scope: !32)
