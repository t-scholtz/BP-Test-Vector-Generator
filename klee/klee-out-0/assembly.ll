; ModuleID = 'run.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct._SHA256Context = type { i64, [8 x i32], i32, %union.anon }
%union.anon = type { [16 x i32] }

@.str = private unnamed_addr constant [2 x i8] c"a\00", align 1
@.str.1 = private unnamed_addr constant [14 x i8] c"Ouput value: \00", align 1
@K = internal constant [64 x i32] [i32 1116352408, i32 1899447441, i32 -1245643825, i32 -373957723, i32 961987163, i32 1508970993, i32 -1841331548, i32 -1424204075, i32 -670586216, i32 310598401, i32 607225278, i32 1426881987, i32 1925078388, i32 -2132889090, i32 -1680079193, i32 -1046744716, i32 -459576895, i32 -272742522, i32 264347078, i32 604807628, i32 770255983, i32 1249150122, i32 1555081692, i32 1996064986, i32 -1740746414, i32 -1473132947, i32 -1341970488, i32 -1084653625, i32 -958395405, i32 -710438585, i32 113926993, i32 338241895, i32 666307205, i32 773529912, i32 1294757372, i32 1396182291, i32 1695183700, i32 1986661051, i32 -2117940946, i32 -1838011259, i32 -1564481375, i32 -1474664885, i32 -1035236496, i32 -949202525, i32 -778901479, i32 -694614492, i32 -200395387, i32 275423344, i32 430227734, i32 506948616, i32 659060556, i32 883997877, i32 958139571, i32 1322822218, i32 1537002063, i32 1747873779, i32 1955562222, i32 2024104815, i32 -2067236844, i32 -1933114872, i32 -1866530822, i32 -1538233109, i32 -1090935817, i32 -965641998], align 16, !dbg !0
@padding = internal constant <{ i8, [63 x i8] }> <{ i8 -128, [63 x i8] zeroinitializer }>, align 16, !dbg !20

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @getchar_uart() #0 !dbg !42 {
entry:
  %a = alloca i32, align 4
  call void @llvm.dbg.declare(metadata i32* %a, metadata !49, metadata !DIExpression()), !dbg !50
  %0 = bitcast i32* %a to i8*, !dbg !51
  call void @klee_make_symbolic(i8* %0, i64 4, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str, i64 0, i64 0)), !dbg !52
  %1 = load i32, i32* %a, align 4, !dbg !53
  ret i32 %1, !dbg !54
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local void @klee_make_symbolic(i8*, i64, i8*) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @putchar_uart(i32 %value) #0 !dbg !55 {
entry:
  %value.addr = alloca i32, align 4
  store i32 %value, i32* %value.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %value.addr, metadata !58, metadata !DIExpression()), !dbg !59
  %0 = load i32, i32* %value.addr, align 4, !dbg !60
  call void (i8*, ...) @klee_print_expr(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @.str.1, i64 0, i64 0), i32 %0), !dbg !61
  ret void, !dbg !62
}

declare dso_local void @klee_print_expr(i8*, ...) #2

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !63 {
entry:
  %call = call i32 @benchmark_main(), !dbg !66
  ret i32 0, !dbg !67
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @sha256_init(%struct._SHA256Context* %sc) #0 !dbg !68 {
entry:
  %sc.addr = alloca %struct._SHA256Context*, align 8
  store %struct._SHA256Context* %sc, %struct._SHA256Context** %sc.addr, align 8
  call void @llvm.dbg.declare(metadata %struct._SHA256Context** %sc.addr, metadata !91, metadata !DIExpression()), !dbg !92
  %0 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !93
  %totalLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %0, i32 0, i32 0, !dbg !94
  store i64 0, i64* %totalLength, align 8, !dbg !95
  %1 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !96
  %hash = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %1, i32 0, i32 1, !dbg !97
  %arrayidx = getelementptr inbounds [8 x i32], [8 x i32]* %hash, i64 0, i64 0, !dbg !96
  store i32 1779033703, i32* %arrayidx, align 8, !dbg !98
  %2 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !99
  %hash1 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %2, i32 0, i32 1, !dbg !100
  %arrayidx2 = getelementptr inbounds [8 x i32], [8 x i32]* %hash1, i64 0, i64 1, !dbg !99
  store i32 -1150833019, i32* %arrayidx2, align 4, !dbg !101
  %3 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !102
  %hash3 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %3, i32 0, i32 1, !dbg !103
  %arrayidx4 = getelementptr inbounds [8 x i32], [8 x i32]* %hash3, i64 0, i64 2, !dbg !102
  store i32 1013904242, i32* %arrayidx4, align 8, !dbg !104
  %4 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !105
  %hash5 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %4, i32 0, i32 1, !dbg !106
  %arrayidx6 = getelementptr inbounds [8 x i32], [8 x i32]* %hash5, i64 0, i64 3, !dbg !105
  store i32 -1521486534, i32* %arrayidx6, align 4, !dbg !107
  %5 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !108
  %hash7 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %5, i32 0, i32 1, !dbg !109
  %arrayidx8 = getelementptr inbounds [8 x i32], [8 x i32]* %hash7, i64 0, i64 4, !dbg !108
  store i32 1359893119, i32* %arrayidx8, align 8, !dbg !110
  %6 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !111
  %hash9 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %6, i32 0, i32 1, !dbg !112
  %arrayidx10 = getelementptr inbounds [8 x i32], [8 x i32]* %hash9, i64 0, i64 5, !dbg !111
  store i32 -1694144372, i32* %arrayidx10, align 4, !dbg !113
  %7 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !114
  %hash11 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %7, i32 0, i32 1, !dbg !115
  %arrayidx12 = getelementptr inbounds [8 x i32], [8 x i32]* %hash11, i64 0, i64 6, !dbg !114
  store i32 528734635, i32* %arrayidx12, align 8, !dbg !116
  %8 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !117
  %hash13 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %8, i32 0, i32 1, !dbg !118
  %arrayidx14 = getelementptr inbounds [8 x i32], [8 x i32]* %hash13, i64 0, i64 7, !dbg !117
  store i32 1541459225, i32* %arrayidx14, align 4, !dbg !119
  %9 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !120
  %bufferLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %9, i32 0, i32 2, !dbg !121
  store i32 0, i32* %bufferLength, align 8, !dbg !122
  ret void, !dbg !123
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @sha256_update(%struct._SHA256Context* %sc, i8* %vdata, i32 %len) #0 !dbg !124 {
entry:
  %sc.addr = alloca %struct._SHA256Context*, align 8
  %vdata.addr = alloca i8*, align 8
  %len.addr = alloca i32, align 4
  %data = alloca i8*, align 8
  %bufferBytesLeft = alloca i32, align 4
  %bytesToCopy = alloca i32, align 4
  %needBurn = alloca i32, align 4
  store %struct._SHA256Context* %sc, %struct._SHA256Context** %sc.addr, align 8
  call void @llvm.dbg.declare(metadata %struct._SHA256Context** %sc.addr, metadata !129, metadata !DIExpression()), !dbg !130
  store i8* %vdata, i8** %vdata.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %vdata.addr, metadata !131, metadata !DIExpression()), !dbg !132
  store i32 %len, i32* %len.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %len.addr, metadata !133, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.declare(metadata i8** %data, metadata !135, metadata !DIExpression()), !dbg !136
  %0 = load i8*, i8** %vdata.addr, align 8, !dbg !137
  store i8* %0, i8** %data, align 8, !dbg !136
  call void @llvm.dbg.declare(metadata i32* %bufferBytesLeft, metadata !138, metadata !DIExpression()), !dbg !139
  call void @llvm.dbg.declare(metadata i32* %bytesToCopy, metadata !140, metadata !DIExpression()), !dbg !141
  call void @llvm.dbg.declare(metadata i32* %needBurn, metadata !142, metadata !DIExpression()), !dbg !143
  store i32 0, i32* %needBurn, align 4, !dbg !143
  br label %while.cond, !dbg !144

while.cond:                                       ; preds = %if.end16, %entry
  %1 = load i32, i32* %len.addr, align 4, !dbg !145
  %tobool = icmp ne i32 %1, 0, !dbg !144
  br i1 %tobool, label %while.body, label %while.end, !dbg !144

while.body:                                       ; preds = %while.cond
  %2 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !146
  %bufferLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %2, i32 0, i32 2, !dbg !148
  %3 = load i32, i32* %bufferLength, align 8, !dbg !148
  %conv = zext i32 %3 to i64, !dbg !146
  %sub = sub nsw i64 64, %conv, !dbg !149
  %conv1 = trunc i64 %sub to i32, !dbg !150
  store i32 %conv1, i32* %bufferBytesLeft, align 4, !dbg !151
  %4 = load i32, i32* %bufferBytesLeft, align 4, !dbg !152
  store i32 %4, i32* %bytesToCopy, align 4, !dbg !153
  %5 = load i32, i32* %bytesToCopy, align 4, !dbg !154
  %6 = load i32, i32* %len.addr, align 4, !dbg !156
  %cmp = icmp ugt i32 %5, %6, !dbg !157
  br i1 %cmp, label %if.then, label %if.end, !dbg !158

if.then:                                          ; preds = %while.body
  %7 = load i32, i32* %len.addr, align 4, !dbg !159
  store i32 %7, i32* %bytesToCopy, align 4, !dbg !160
  br label %if.end, !dbg !161

if.end:                                           ; preds = %if.then, %while.body
  %8 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !162
  %buffer = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %8, i32 0, i32 3, !dbg !163
  %bytes = bitcast %union.anon* %buffer to [64 x i8]*, !dbg !164
  %9 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !165
  %bufferLength3 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %9, i32 0, i32 2, !dbg !166
  %10 = load i32, i32* %bufferLength3, align 8, !dbg !166
  %idxprom = zext i32 %10 to i64, !dbg !162
  %arrayidx = getelementptr inbounds [64 x i8], [64 x i8]* %bytes, i64 0, i64 %idxprom, !dbg !162
  %11 = load i8*, i8** %data, align 8, !dbg !167
  %12 = load i32, i32* %bytesToCopy, align 4, !dbg !168
  %conv4 = zext i32 %12 to i64, !dbg !168
  %13 = call i8* @memcpy(i8* %arrayidx, i8* %11, i64 %conv4), !dbg !169
  %14 = load i32, i32* %bytesToCopy, align 4, !dbg !170
  %conv5 = zext i32 %14 to i64, !dbg !170
  %mul = mul nsw i64 %conv5, 8, !dbg !171
  %15 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !172
  %totalLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %15, i32 0, i32 0, !dbg !173
  %16 = load i64, i64* %totalLength, align 8, !dbg !174
  %add = add i64 %16, %mul, !dbg !174
  store i64 %add, i64* %totalLength, align 8, !dbg !174
  %17 = load i32, i32* %bytesToCopy, align 4, !dbg !175
  %18 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !176
  %bufferLength6 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %18, i32 0, i32 2, !dbg !177
  %19 = load i32, i32* %bufferLength6, align 8, !dbg !178
  %add7 = add i32 %19, %17, !dbg !178
  store i32 %add7, i32* %bufferLength6, align 8, !dbg !178
  %20 = load i32, i32* %bytesToCopy, align 4, !dbg !179
  %21 = load i8*, i8** %data, align 8, !dbg !180
  %idx.ext = zext i32 %20 to i64, !dbg !180
  %add.ptr = getelementptr inbounds i8, i8* %21, i64 %idx.ext, !dbg !180
  store i8* %add.ptr, i8** %data, align 8, !dbg !180
  %22 = load i32, i32* %bytesToCopy, align 4, !dbg !181
  %23 = load i32, i32* %len.addr, align 4, !dbg !182
  %sub8 = sub i32 %23, %22, !dbg !182
  store i32 %sub8, i32* %len.addr, align 4, !dbg !182
  %24 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !183
  %bufferLength9 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %24, i32 0, i32 2, !dbg !185
  %25 = load i32, i32* %bufferLength9, align 8, !dbg !185
  %conv10 = zext i32 %25 to i64, !dbg !183
  %cmp11 = icmp eq i64 %conv10, 64, !dbg !186
  br i1 %cmp11, label %if.then13, label %if.end16, !dbg !187

if.then13:                                        ; preds = %if.end
  %26 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !188
  %27 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !190
  %buffer14 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %27, i32 0, i32 3, !dbg !191
  %words = bitcast %union.anon* %buffer14 to [16 x i32]*, !dbg !192
  %arraydecay = getelementptr inbounds [16 x i32], [16 x i32]* %words, i64 0, i64 0, !dbg !190
  call void @SHA256Guts(%struct._SHA256Context* %26, i32* %arraydecay), !dbg !193
  store i32 1, i32* %needBurn, align 4, !dbg !194
  %28 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !195
  %bufferLength15 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %28, i32 0, i32 2, !dbg !196
  store i32 0, i32* %bufferLength15, align 8, !dbg !197
  br label %if.end16, !dbg !198

if.end16:                                         ; preds = %if.then13, %if.end
  br label %while.cond, !dbg !144, !llvm.loop !199

while.end:                                        ; preds = %while.cond
  %29 = load i32, i32* %needBurn, align 4, !dbg !202
  %tobool17 = icmp ne i32 %29, 0, !dbg !202
  br i1 %tobool17, label %if.then18, label %if.end19, !dbg !204

if.then18:                                        ; preds = %while.end
  call void @burnStack(i32 348), !dbg !205
  br label %if.end19, !dbg !205

if.end19:                                         ; preds = %if.then18, %while.end
  ret void, !dbg !206
}

; Function Attrs: argmemonly nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i64, i1 immarg) #3

; Function Attrs: noinline nounwind uwtable
define internal void @SHA256Guts(%struct._SHA256Context* %sc, i32* %cbuf) #0 !dbg !207 {
entry:
  %sc.addr = alloca %struct._SHA256Context*, align 8
  %cbuf.addr = alloca i32*, align 8
  %buf = alloca [64 x i32], align 16
  %W = alloca i32*, align 8
  %W2 = alloca i32*, align 8
  %W7 = alloca i32*, align 8
  %W15 = alloca i32*, align 8
  %W16 = alloca i32*, align 8
  %a = alloca i32, align 4
  %b = alloca i32, align 4
  %c = alloca i32, align 4
  %d = alloca i32, align 4
  %e = alloca i32, align 4
  %f = alloca i32, align 4
  %g = alloca i32, align 4
  %h = alloca i32, align 4
  %t1 = alloca i32, align 4
  %t2 = alloca i32, align 4
  %Kp = alloca i32*, align 8
  %i = alloca i32, align 4
  store %struct._SHA256Context* %sc, %struct._SHA256Context** %sc.addr, align 8
  call void @llvm.dbg.declare(metadata %struct._SHA256Context** %sc.addr, metadata !211, metadata !DIExpression()), !dbg !212
  store i32* %cbuf, i32** %cbuf.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %cbuf.addr, metadata !213, metadata !DIExpression()), !dbg !214
  call void @llvm.dbg.declare(metadata [64 x i32]* %buf, metadata !215, metadata !DIExpression()), !dbg !217
  call void @llvm.dbg.declare(metadata i32** %W, metadata !218, metadata !DIExpression()), !dbg !220
  call void @llvm.dbg.declare(metadata i32** %W2, metadata !221, metadata !DIExpression()), !dbg !222
  call void @llvm.dbg.declare(metadata i32** %W7, metadata !223, metadata !DIExpression()), !dbg !224
  call void @llvm.dbg.declare(metadata i32** %W15, metadata !225, metadata !DIExpression()), !dbg !226
  call void @llvm.dbg.declare(metadata i32** %W16, metadata !227, metadata !DIExpression()), !dbg !228
  call void @llvm.dbg.declare(metadata i32* %a, metadata !229, metadata !DIExpression()), !dbg !230
  call void @llvm.dbg.declare(metadata i32* %b, metadata !231, metadata !DIExpression()), !dbg !232
  call void @llvm.dbg.declare(metadata i32* %c, metadata !233, metadata !DIExpression()), !dbg !234
  call void @llvm.dbg.declare(metadata i32* %d, metadata !235, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.declare(metadata i32* %e, metadata !237, metadata !DIExpression()), !dbg !238
  call void @llvm.dbg.declare(metadata i32* %f, metadata !239, metadata !DIExpression()), !dbg !240
  call void @llvm.dbg.declare(metadata i32* %g, metadata !241, metadata !DIExpression()), !dbg !242
  call void @llvm.dbg.declare(metadata i32* %h, metadata !243, metadata !DIExpression()), !dbg !244
  call void @llvm.dbg.declare(metadata i32* %t1, metadata !245, metadata !DIExpression()), !dbg !246
  call void @llvm.dbg.declare(metadata i32* %t2, metadata !247, metadata !DIExpression()), !dbg !248
  call void @llvm.dbg.declare(metadata i32** %Kp, metadata !249, metadata !DIExpression()), !dbg !250
  call void @llvm.dbg.declare(metadata i32* %i, metadata !251, metadata !DIExpression()), !dbg !252
  %arraydecay = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 0, !dbg !253
  store i32* %arraydecay, i32** %W, align 8, !dbg !254
  store i32 15, i32* %i, align 4, !dbg !255
  br label %for.cond, !dbg !257

for.cond:                                         ; preds = %for.body, %entry
  %0 = load i32, i32* %i, align 4, !dbg !258
  %cmp = icmp sge i32 %0, 0, !dbg !260
  br i1 %cmp, label %for.body, label %for.end, !dbg !261

for.body:                                         ; preds = %for.cond
  %1 = load i32*, i32** %cbuf.addr, align 8, !dbg !262
  %2 = load i32, i32* %1, align 4, !dbg !262
  %shr = lshr i32 %2, 8, !dbg !262
  %3 = load i32*, i32** %cbuf.addr, align 8, !dbg !262
  %4 = load i32, i32* %3, align 4, !dbg !262
  %shl = shl i32 %4, 24, !dbg !262
  %or = or i32 %shr, %shl, !dbg !262
  %conv = zext i32 %or to i64, !dbg !262
  %and = and i64 %conv, 4278255360, !dbg !262
  %5 = load i32*, i32** %cbuf.addr, align 8, !dbg !262
  %6 = load i32, i32* %5, align 4, !dbg !262
  %shl1 = shl i32 %6, 8, !dbg !262
  %7 = load i32*, i32** %cbuf.addr, align 8, !dbg !262
  %8 = load i32, i32* %7, align 4, !dbg !262
  %shr2 = lshr i32 %8, 24, !dbg !262
  %or3 = or i32 %shl1, %shr2, !dbg !262
  %conv4 = zext i32 %or3 to i64, !dbg !262
  %and5 = and i64 %conv4, 16711935, !dbg !262
  %or6 = or i64 %and, %and5, !dbg !262
  %conv7 = trunc i64 %or6 to i32, !dbg !262
  %9 = load i32*, i32** %W, align 8, !dbg !264
  %incdec.ptr = getelementptr inbounds i32, i32* %9, i32 1, !dbg !264
  store i32* %incdec.ptr, i32** %W, align 8, !dbg !264
  store i32 %conv7, i32* %9, align 4, !dbg !265
  %10 = load i32*, i32** %cbuf.addr, align 8, !dbg !266
  %incdec.ptr8 = getelementptr inbounds i32, i32* %10, i32 1, !dbg !266
  store i32* %incdec.ptr8, i32** %cbuf.addr, align 8, !dbg !266
  %11 = load i32, i32* %i, align 4, !dbg !267
  %dec = add nsw i32 %11, -1, !dbg !267
  store i32 %dec, i32* %i, align 4, !dbg !267
  br label %for.cond, !dbg !268, !llvm.loop !269

for.end:                                          ; preds = %for.cond
  %arrayidx = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 0, !dbg !271
  store i32* %arrayidx, i32** %W16, align 8, !dbg !272
  %arrayidx9 = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 1, !dbg !273
  store i32* %arrayidx9, i32** %W15, align 8, !dbg !274
  %arrayidx10 = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 9, !dbg !275
  store i32* %arrayidx10, i32** %W7, align 8, !dbg !276
  %arrayidx11 = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 14, !dbg !277
  store i32* %arrayidx11, i32** %W2, align 8, !dbg !278
  store i32 47, i32* %i, align 4, !dbg !279
  br label %for.cond12, !dbg !281

for.cond12:                                       ; preds = %for.body15, %for.end
  %12 = load i32, i32* %i, align 4, !dbg !282
  %cmp13 = icmp sge i32 %12, 0, !dbg !284
  br i1 %cmp13, label %for.body15, label %for.end42, !dbg !285

for.body15:                                       ; preds = %for.cond12
  %13 = load i32*, i32** %W2, align 8, !dbg !286
  %14 = load i32, i32* %13, align 4, !dbg !286
  %shr16 = lshr i32 %14, 17, !dbg !286
  %15 = load i32*, i32** %W2, align 8, !dbg !286
  %16 = load i32, i32* %15, align 4, !dbg !286
  %shl17 = shl i32 %16, 15, !dbg !286
  %or18 = or i32 %shr16, %shl17, !dbg !286
  %17 = load i32*, i32** %W2, align 8, !dbg !286
  %18 = load i32, i32* %17, align 4, !dbg !286
  %shr19 = lshr i32 %18, 19, !dbg !286
  %19 = load i32*, i32** %W2, align 8, !dbg !286
  %20 = load i32, i32* %19, align 4, !dbg !286
  %shl20 = shl i32 %20, 13, !dbg !286
  %or21 = or i32 %shr19, %shl20, !dbg !286
  %xor = xor i32 %or18, %or21, !dbg !286
  %21 = load i32*, i32** %W2, align 8, !dbg !286
  %22 = load i32, i32* %21, align 4, !dbg !286
  %shr22 = lshr i32 %22, 10, !dbg !286
  %xor23 = xor i32 %xor, %shr22, !dbg !286
  %23 = load i32*, i32** %W7, align 8, !dbg !288
  %incdec.ptr24 = getelementptr inbounds i32, i32* %23, i32 1, !dbg !288
  store i32* %incdec.ptr24, i32** %W7, align 8, !dbg !288
  %24 = load i32, i32* %23, align 4, !dbg !289
  %add = add i32 %xor23, %24, !dbg !290
  %25 = load i32*, i32** %W15, align 8, !dbg !291
  %26 = load i32, i32* %25, align 4, !dbg !291
  %shr25 = lshr i32 %26, 7, !dbg !291
  %27 = load i32*, i32** %W15, align 8, !dbg !291
  %28 = load i32, i32* %27, align 4, !dbg !291
  %shl26 = shl i32 %28, 25, !dbg !291
  %or27 = or i32 %shr25, %shl26, !dbg !291
  %29 = load i32*, i32** %W15, align 8, !dbg !291
  %30 = load i32, i32* %29, align 4, !dbg !291
  %shr28 = lshr i32 %30, 18, !dbg !291
  %31 = load i32*, i32** %W15, align 8, !dbg !291
  %32 = load i32, i32* %31, align 4, !dbg !291
  %shl29 = shl i32 %32, 14, !dbg !291
  %or30 = or i32 %shr28, %shl29, !dbg !291
  %xor31 = xor i32 %or27, %or30, !dbg !291
  %33 = load i32*, i32** %W15, align 8, !dbg !291
  %34 = load i32, i32* %33, align 4, !dbg !291
  %shr32 = lshr i32 %34, 3, !dbg !291
  %xor33 = xor i32 %xor31, %shr32, !dbg !291
  %add34 = add i32 %add, %xor33, !dbg !292
  %35 = load i32*, i32** %W16, align 8, !dbg !293
  %incdec.ptr35 = getelementptr inbounds i32, i32* %35, i32 1, !dbg !293
  store i32* %incdec.ptr35, i32** %W16, align 8, !dbg !293
  %36 = load i32, i32* %35, align 4, !dbg !294
  %add36 = add i32 %add34, %36, !dbg !295
  %37 = load i32*, i32** %W, align 8, !dbg !296
  %incdec.ptr37 = getelementptr inbounds i32, i32* %37, i32 1, !dbg !296
  store i32* %incdec.ptr37, i32** %W, align 8, !dbg !296
  store i32 %add36, i32* %37, align 4, !dbg !297
  %38 = load i32*, i32** %W2, align 8, !dbg !298
  %incdec.ptr38 = getelementptr inbounds i32, i32* %38, i32 1, !dbg !298
  store i32* %incdec.ptr38, i32** %W2, align 8, !dbg !298
  %39 = load i32*, i32** %W15, align 8, !dbg !299
  %incdec.ptr39 = getelementptr inbounds i32, i32* %39, i32 1, !dbg !299
  store i32* %incdec.ptr39, i32** %W15, align 8, !dbg !299
  %40 = load i32, i32* %i, align 4, !dbg !300
  %dec41 = add nsw i32 %40, -1, !dbg !300
  store i32 %dec41, i32* %i, align 4, !dbg !300
  br label %for.cond12, !dbg !301, !llvm.loop !302

for.end42:                                        ; preds = %for.cond12
  %41 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !304
  %hash = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %41, i32 0, i32 1, !dbg !305
  %arrayidx43 = getelementptr inbounds [8 x i32], [8 x i32]* %hash, i64 0, i64 0, !dbg !304
  %42 = load i32, i32* %arrayidx43, align 8, !dbg !304
  store i32 %42, i32* %a, align 4, !dbg !306
  %43 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !307
  %hash44 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %43, i32 0, i32 1, !dbg !308
  %arrayidx45 = getelementptr inbounds [8 x i32], [8 x i32]* %hash44, i64 0, i64 1, !dbg !307
  %44 = load i32, i32* %arrayidx45, align 4, !dbg !307
  store i32 %44, i32* %b, align 4, !dbg !309
  %45 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !310
  %hash46 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %45, i32 0, i32 1, !dbg !311
  %arrayidx47 = getelementptr inbounds [8 x i32], [8 x i32]* %hash46, i64 0, i64 2, !dbg !310
  %46 = load i32, i32* %arrayidx47, align 8, !dbg !310
  store i32 %46, i32* %c, align 4, !dbg !312
  %47 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !313
  %hash48 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %47, i32 0, i32 1, !dbg !314
  %arrayidx49 = getelementptr inbounds [8 x i32], [8 x i32]* %hash48, i64 0, i64 3, !dbg !313
  %48 = load i32, i32* %arrayidx49, align 4, !dbg !313
  store i32 %48, i32* %d, align 4, !dbg !315
  %49 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !316
  %hash50 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %49, i32 0, i32 1, !dbg !317
  %arrayidx51 = getelementptr inbounds [8 x i32], [8 x i32]* %hash50, i64 0, i64 4, !dbg !316
  %50 = load i32, i32* %arrayidx51, align 8, !dbg !316
  store i32 %50, i32* %e, align 4, !dbg !318
  %51 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !319
  %hash52 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %51, i32 0, i32 1, !dbg !320
  %arrayidx53 = getelementptr inbounds [8 x i32], [8 x i32]* %hash52, i64 0, i64 5, !dbg !319
  %52 = load i32, i32* %arrayidx53, align 4, !dbg !319
  store i32 %52, i32* %f, align 4, !dbg !321
  %53 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !322
  %hash54 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %53, i32 0, i32 1, !dbg !323
  %arrayidx55 = getelementptr inbounds [8 x i32], [8 x i32]* %hash54, i64 0, i64 6, !dbg !322
  %54 = load i32, i32* %arrayidx55, align 8, !dbg !322
  store i32 %54, i32* %g, align 4, !dbg !324
  %55 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !325
  %hash56 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %55, i32 0, i32 1, !dbg !326
  %arrayidx57 = getelementptr inbounds [8 x i32], [8 x i32]* %hash56, i64 0, i64 7, !dbg !325
  %56 = load i32, i32* %arrayidx57, align 4, !dbg !325
  store i32 %56, i32* %h, align 4, !dbg !327
  store i32* getelementptr inbounds ([64 x i32], [64 x i32]* @K, i64 0, i64 0), i32** %Kp, align 8, !dbg !328
  %arraydecay58 = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 0, !dbg !329
  store i32* %arraydecay58, i32** %W, align 8, !dbg !330
  store i32 15, i32* %i, align 4, !dbg !331
  br label %for.cond59, !dbg !333

for.cond59:                                       ; preds = %for.body62, %for.end42
  %57 = load i32, i32* %i, align 4, !dbg !334
  %cmp60 = icmp sge i32 %57, 0, !dbg !336
  br i1 %cmp60, label %for.body62, label %for.end217, !dbg !337

for.body62:                                       ; preds = %for.cond59
  %58 = load i32, i32* %h, align 4, !dbg !338
  %59 = load i32, i32* %e, align 4, !dbg !338
  %shr63 = lshr i32 %59, 6, !dbg !338
  %60 = load i32, i32* %e, align 4, !dbg !338
  %shl64 = shl i32 %60, 26, !dbg !338
  %or65 = or i32 %shr63, %shl64, !dbg !338
  %61 = load i32, i32* %e, align 4, !dbg !338
  %shr66 = lshr i32 %61, 11, !dbg !338
  %62 = load i32, i32* %e, align 4, !dbg !338
  %shl67 = shl i32 %62, 21, !dbg !338
  %or68 = or i32 %shr66, %shl67, !dbg !338
  %xor69 = xor i32 %or65, %or68, !dbg !338
  %63 = load i32, i32* %e, align 4, !dbg !338
  %shr70 = lshr i32 %63, 25, !dbg !338
  %64 = load i32, i32* %e, align 4, !dbg !338
  %shl71 = shl i32 %64, 7, !dbg !338
  %or72 = or i32 %shr70, %shl71, !dbg !338
  %xor73 = xor i32 %xor69, %or72, !dbg !338
  %add74 = add i32 %58, %xor73, !dbg !338
  %65 = load i32, i32* %g, align 4, !dbg !338
  %66 = load i32, i32* %e, align 4, !dbg !338
  %67 = load i32, i32* %f, align 4, !dbg !338
  %68 = load i32, i32* %g, align 4, !dbg !338
  %xor75 = xor i32 %67, %68, !dbg !338
  %and76 = and i32 %66, %xor75, !dbg !338
  %xor77 = xor i32 %65, %and76, !dbg !338
  %add78 = add i32 %add74, %xor77, !dbg !338
  %69 = load i32*, i32** %Kp, align 8, !dbg !338
  %incdec.ptr79 = getelementptr inbounds i32, i32* %69, i32 1, !dbg !338
  store i32* %incdec.ptr79, i32** %Kp, align 8, !dbg !338
  %70 = load i32, i32* %69, align 4, !dbg !338
  %add80 = add i32 %add78, %70, !dbg !338
  %71 = load i32*, i32** %W, align 8, !dbg !338
  %incdec.ptr81 = getelementptr inbounds i32, i32* %71, i32 1, !dbg !338
  store i32* %incdec.ptr81, i32** %W, align 8, !dbg !338
  %72 = load i32, i32* %71, align 4, !dbg !338
  %add82 = add i32 %add80, %72, !dbg !338
  store i32 %add82, i32* %t1, align 4, !dbg !338
  %73 = load i32, i32* %a, align 4, !dbg !338
  %shr83 = lshr i32 %73, 2, !dbg !338
  %74 = load i32, i32* %a, align 4, !dbg !338
  %shl84 = shl i32 %74, 30, !dbg !338
  %or85 = or i32 %shr83, %shl84, !dbg !338
  %75 = load i32, i32* %a, align 4, !dbg !338
  %shr86 = lshr i32 %75, 13, !dbg !338
  %76 = load i32, i32* %a, align 4, !dbg !338
  %shl87 = shl i32 %76, 19, !dbg !338
  %or88 = or i32 %shr86, %shl87, !dbg !338
  %xor89 = xor i32 %or85, %or88, !dbg !338
  %77 = load i32, i32* %a, align 4, !dbg !338
  %shr90 = lshr i32 %77, 22, !dbg !338
  %78 = load i32, i32* %a, align 4, !dbg !338
  %shl91 = shl i32 %78, 10, !dbg !338
  %or92 = or i32 %shr90, %shl91, !dbg !338
  %xor93 = xor i32 %xor89, %or92, !dbg !338
  %79 = load i32, i32* %a, align 4, !dbg !338
  %80 = load i32, i32* %b, align 4, !dbg !338
  %81 = load i32, i32* %c, align 4, !dbg !338
  %or94 = or i32 %80, %81, !dbg !338
  %and95 = and i32 %79, %or94, !dbg !338
  %82 = load i32, i32* %b, align 4, !dbg !338
  %83 = load i32, i32* %c, align 4, !dbg !338
  %and96 = and i32 %82, %83, !dbg !338
  %or97 = or i32 %and95, %and96, !dbg !338
  %add98 = add i32 %xor93, %or97, !dbg !338
  store i32 %add98, i32* %t2, align 4, !dbg !338
  %84 = load i32, i32* %g, align 4, !dbg !338
  store i32 %84, i32* %h, align 4, !dbg !338
  %85 = load i32, i32* %f, align 4, !dbg !338
  store i32 %85, i32* %g, align 4, !dbg !338
  %86 = load i32, i32* %e, align 4, !dbg !338
  store i32 %86, i32* %f, align 4, !dbg !338
  %87 = load i32, i32* %d, align 4, !dbg !338
  %88 = load i32, i32* %t1, align 4, !dbg !338
  %add99 = add i32 %87, %88, !dbg !338
  store i32 %add99, i32* %e, align 4, !dbg !338
  %89 = load i32, i32* %c, align 4, !dbg !338
  store i32 %89, i32* %d, align 4, !dbg !338
  %90 = load i32, i32* %b, align 4, !dbg !338
  store i32 %90, i32* %c, align 4, !dbg !338
  %91 = load i32, i32* %a, align 4, !dbg !338
  store i32 %91, i32* %b, align 4, !dbg !338
  %92 = load i32, i32* %t1, align 4, !dbg !338
  %93 = load i32, i32* %t2, align 4, !dbg !338
  %add100 = add i32 %92, %93, !dbg !338
  store i32 %add100, i32* %a, align 4, !dbg !338
  %94 = load i32, i32* %h, align 4, !dbg !341
  %95 = load i32, i32* %e, align 4, !dbg !341
  %shr101 = lshr i32 %95, 6, !dbg !341
  %96 = load i32, i32* %e, align 4, !dbg !341
  %shl102 = shl i32 %96, 26, !dbg !341
  %or103 = or i32 %shr101, %shl102, !dbg !341
  %97 = load i32, i32* %e, align 4, !dbg !341
  %shr104 = lshr i32 %97, 11, !dbg !341
  %98 = load i32, i32* %e, align 4, !dbg !341
  %shl105 = shl i32 %98, 21, !dbg !341
  %or106 = or i32 %shr104, %shl105, !dbg !341
  %xor107 = xor i32 %or103, %or106, !dbg !341
  %99 = load i32, i32* %e, align 4, !dbg !341
  %shr108 = lshr i32 %99, 25, !dbg !341
  %100 = load i32, i32* %e, align 4, !dbg !341
  %shl109 = shl i32 %100, 7, !dbg !341
  %or110 = or i32 %shr108, %shl109, !dbg !341
  %xor111 = xor i32 %xor107, %or110, !dbg !341
  %add112 = add i32 %94, %xor111, !dbg !341
  %101 = load i32, i32* %g, align 4, !dbg !341
  %102 = load i32, i32* %e, align 4, !dbg !341
  %103 = load i32, i32* %f, align 4, !dbg !341
  %104 = load i32, i32* %g, align 4, !dbg !341
  %xor113 = xor i32 %103, %104, !dbg !341
  %and114 = and i32 %102, %xor113, !dbg !341
  %xor115 = xor i32 %101, %and114, !dbg !341
  %add116 = add i32 %add112, %xor115, !dbg !341
  %105 = load i32*, i32** %Kp, align 8, !dbg !341
  %incdec.ptr117 = getelementptr inbounds i32, i32* %105, i32 1, !dbg !341
  store i32* %incdec.ptr117, i32** %Kp, align 8, !dbg !341
  %106 = load i32, i32* %105, align 4, !dbg !341
  %add118 = add i32 %add116, %106, !dbg !341
  %107 = load i32*, i32** %W, align 8, !dbg !341
  %incdec.ptr119 = getelementptr inbounds i32, i32* %107, i32 1, !dbg !341
  store i32* %incdec.ptr119, i32** %W, align 8, !dbg !341
  %108 = load i32, i32* %107, align 4, !dbg !341
  %add120 = add i32 %add118, %108, !dbg !341
  store i32 %add120, i32* %t1, align 4, !dbg !341
  %109 = load i32, i32* %a, align 4, !dbg !341
  %shr121 = lshr i32 %109, 2, !dbg !341
  %110 = load i32, i32* %a, align 4, !dbg !341
  %shl122 = shl i32 %110, 30, !dbg !341
  %or123 = or i32 %shr121, %shl122, !dbg !341
  %111 = load i32, i32* %a, align 4, !dbg !341
  %shr124 = lshr i32 %111, 13, !dbg !341
  %112 = load i32, i32* %a, align 4, !dbg !341
  %shl125 = shl i32 %112, 19, !dbg !341
  %or126 = or i32 %shr124, %shl125, !dbg !341
  %xor127 = xor i32 %or123, %or126, !dbg !341
  %113 = load i32, i32* %a, align 4, !dbg !341
  %shr128 = lshr i32 %113, 22, !dbg !341
  %114 = load i32, i32* %a, align 4, !dbg !341
  %shl129 = shl i32 %114, 10, !dbg !341
  %or130 = or i32 %shr128, %shl129, !dbg !341
  %xor131 = xor i32 %xor127, %or130, !dbg !341
  %115 = load i32, i32* %a, align 4, !dbg !341
  %116 = load i32, i32* %b, align 4, !dbg !341
  %117 = load i32, i32* %c, align 4, !dbg !341
  %or132 = or i32 %116, %117, !dbg !341
  %and133 = and i32 %115, %or132, !dbg !341
  %118 = load i32, i32* %b, align 4, !dbg !341
  %119 = load i32, i32* %c, align 4, !dbg !341
  %and134 = and i32 %118, %119, !dbg !341
  %or135 = or i32 %and133, %and134, !dbg !341
  %add136 = add i32 %xor131, %or135, !dbg !341
  store i32 %add136, i32* %t2, align 4, !dbg !341
  %120 = load i32, i32* %g, align 4, !dbg !341
  store i32 %120, i32* %h, align 4, !dbg !341
  %121 = load i32, i32* %f, align 4, !dbg !341
  store i32 %121, i32* %g, align 4, !dbg !341
  %122 = load i32, i32* %e, align 4, !dbg !341
  store i32 %122, i32* %f, align 4, !dbg !341
  %123 = load i32, i32* %d, align 4, !dbg !341
  %124 = load i32, i32* %t1, align 4, !dbg !341
  %add137 = add i32 %123, %124, !dbg !341
  store i32 %add137, i32* %e, align 4, !dbg !341
  %125 = load i32, i32* %c, align 4, !dbg !341
  store i32 %125, i32* %d, align 4, !dbg !341
  %126 = load i32, i32* %b, align 4, !dbg !341
  store i32 %126, i32* %c, align 4, !dbg !341
  %127 = load i32, i32* %a, align 4, !dbg !341
  store i32 %127, i32* %b, align 4, !dbg !341
  %128 = load i32, i32* %t1, align 4, !dbg !341
  %129 = load i32, i32* %t2, align 4, !dbg !341
  %add138 = add i32 %128, %129, !dbg !341
  store i32 %add138, i32* %a, align 4, !dbg !341
  %130 = load i32, i32* %h, align 4, !dbg !343
  %131 = load i32, i32* %e, align 4, !dbg !343
  %shr139 = lshr i32 %131, 6, !dbg !343
  %132 = load i32, i32* %e, align 4, !dbg !343
  %shl140 = shl i32 %132, 26, !dbg !343
  %or141 = or i32 %shr139, %shl140, !dbg !343
  %133 = load i32, i32* %e, align 4, !dbg !343
  %shr142 = lshr i32 %133, 11, !dbg !343
  %134 = load i32, i32* %e, align 4, !dbg !343
  %shl143 = shl i32 %134, 21, !dbg !343
  %or144 = or i32 %shr142, %shl143, !dbg !343
  %xor145 = xor i32 %or141, %or144, !dbg !343
  %135 = load i32, i32* %e, align 4, !dbg !343
  %shr146 = lshr i32 %135, 25, !dbg !343
  %136 = load i32, i32* %e, align 4, !dbg !343
  %shl147 = shl i32 %136, 7, !dbg !343
  %or148 = or i32 %shr146, %shl147, !dbg !343
  %xor149 = xor i32 %xor145, %or148, !dbg !343
  %add150 = add i32 %130, %xor149, !dbg !343
  %137 = load i32, i32* %g, align 4, !dbg !343
  %138 = load i32, i32* %e, align 4, !dbg !343
  %139 = load i32, i32* %f, align 4, !dbg !343
  %140 = load i32, i32* %g, align 4, !dbg !343
  %xor151 = xor i32 %139, %140, !dbg !343
  %and152 = and i32 %138, %xor151, !dbg !343
  %xor153 = xor i32 %137, %and152, !dbg !343
  %add154 = add i32 %add150, %xor153, !dbg !343
  %141 = load i32*, i32** %Kp, align 8, !dbg !343
  %incdec.ptr155 = getelementptr inbounds i32, i32* %141, i32 1, !dbg !343
  store i32* %incdec.ptr155, i32** %Kp, align 8, !dbg !343
  %142 = load i32, i32* %141, align 4, !dbg !343
  %add156 = add i32 %add154, %142, !dbg !343
  %143 = load i32*, i32** %W, align 8, !dbg !343
  %incdec.ptr157 = getelementptr inbounds i32, i32* %143, i32 1, !dbg !343
  store i32* %incdec.ptr157, i32** %W, align 8, !dbg !343
  %144 = load i32, i32* %143, align 4, !dbg !343
  %add158 = add i32 %add156, %144, !dbg !343
  store i32 %add158, i32* %t1, align 4, !dbg !343
  %145 = load i32, i32* %a, align 4, !dbg !343
  %shr159 = lshr i32 %145, 2, !dbg !343
  %146 = load i32, i32* %a, align 4, !dbg !343
  %shl160 = shl i32 %146, 30, !dbg !343
  %or161 = or i32 %shr159, %shl160, !dbg !343
  %147 = load i32, i32* %a, align 4, !dbg !343
  %shr162 = lshr i32 %147, 13, !dbg !343
  %148 = load i32, i32* %a, align 4, !dbg !343
  %shl163 = shl i32 %148, 19, !dbg !343
  %or164 = or i32 %shr162, %shl163, !dbg !343
  %xor165 = xor i32 %or161, %or164, !dbg !343
  %149 = load i32, i32* %a, align 4, !dbg !343
  %shr166 = lshr i32 %149, 22, !dbg !343
  %150 = load i32, i32* %a, align 4, !dbg !343
  %shl167 = shl i32 %150, 10, !dbg !343
  %or168 = or i32 %shr166, %shl167, !dbg !343
  %xor169 = xor i32 %xor165, %or168, !dbg !343
  %151 = load i32, i32* %a, align 4, !dbg !343
  %152 = load i32, i32* %b, align 4, !dbg !343
  %153 = load i32, i32* %c, align 4, !dbg !343
  %or170 = or i32 %152, %153, !dbg !343
  %and171 = and i32 %151, %or170, !dbg !343
  %154 = load i32, i32* %b, align 4, !dbg !343
  %155 = load i32, i32* %c, align 4, !dbg !343
  %and172 = and i32 %154, %155, !dbg !343
  %or173 = or i32 %and171, %and172, !dbg !343
  %add174 = add i32 %xor169, %or173, !dbg !343
  store i32 %add174, i32* %t2, align 4, !dbg !343
  %156 = load i32, i32* %g, align 4, !dbg !343
  store i32 %156, i32* %h, align 4, !dbg !343
  %157 = load i32, i32* %f, align 4, !dbg !343
  store i32 %157, i32* %g, align 4, !dbg !343
  %158 = load i32, i32* %e, align 4, !dbg !343
  store i32 %158, i32* %f, align 4, !dbg !343
  %159 = load i32, i32* %d, align 4, !dbg !343
  %160 = load i32, i32* %t1, align 4, !dbg !343
  %add175 = add i32 %159, %160, !dbg !343
  store i32 %add175, i32* %e, align 4, !dbg !343
  %161 = load i32, i32* %c, align 4, !dbg !343
  store i32 %161, i32* %d, align 4, !dbg !343
  %162 = load i32, i32* %b, align 4, !dbg !343
  store i32 %162, i32* %c, align 4, !dbg !343
  %163 = load i32, i32* %a, align 4, !dbg !343
  store i32 %163, i32* %b, align 4, !dbg !343
  %164 = load i32, i32* %t1, align 4, !dbg !343
  %165 = load i32, i32* %t2, align 4, !dbg !343
  %add176 = add i32 %164, %165, !dbg !343
  store i32 %add176, i32* %a, align 4, !dbg !343
  %166 = load i32, i32* %h, align 4, !dbg !345
  %167 = load i32, i32* %e, align 4, !dbg !345
  %shr177 = lshr i32 %167, 6, !dbg !345
  %168 = load i32, i32* %e, align 4, !dbg !345
  %shl178 = shl i32 %168, 26, !dbg !345
  %or179 = or i32 %shr177, %shl178, !dbg !345
  %169 = load i32, i32* %e, align 4, !dbg !345
  %shr180 = lshr i32 %169, 11, !dbg !345
  %170 = load i32, i32* %e, align 4, !dbg !345
  %shl181 = shl i32 %170, 21, !dbg !345
  %or182 = or i32 %shr180, %shl181, !dbg !345
  %xor183 = xor i32 %or179, %or182, !dbg !345
  %171 = load i32, i32* %e, align 4, !dbg !345
  %shr184 = lshr i32 %171, 25, !dbg !345
  %172 = load i32, i32* %e, align 4, !dbg !345
  %shl185 = shl i32 %172, 7, !dbg !345
  %or186 = or i32 %shr184, %shl185, !dbg !345
  %xor187 = xor i32 %xor183, %or186, !dbg !345
  %add188 = add i32 %166, %xor187, !dbg !345
  %173 = load i32, i32* %g, align 4, !dbg !345
  %174 = load i32, i32* %e, align 4, !dbg !345
  %175 = load i32, i32* %f, align 4, !dbg !345
  %176 = load i32, i32* %g, align 4, !dbg !345
  %xor189 = xor i32 %175, %176, !dbg !345
  %and190 = and i32 %174, %xor189, !dbg !345
  %xor191 = xor i32 %173, %and190, !dbg !345
  %add192 = add i32 %add188, %xor191, !dbg !345
  %177 = load i32*, i32** %Kp, align 8, !dbg !345
  %incdec.ptr193 = getelementptr inbounds i32, i32* %177, i32 1, !dbg !345
  store i32* %incdec.ptr193, i32** %Kp, align 8, !dbg !345
  %178 = load i32, i32* %177, align 4, !dbg !345
  %add194 = add i32 %add192, %178, !dbg !345
  %179 = load i32*, i32** %W, align 8, !dbg !345
  %incdec.ptr195 = getelementptr inbounds i32, i32* %179, i32 1, !dbg !345
  store i32* %incdec.ptr195, i32** %W, align 8, !dbg !345
  %180 = load i32, i32* %179, align 4, !dbg !345
  %add196 = add i32 %add194, %180, !dbg !345
  store i32 %add196, i32* %t1, align 4, !dbg !345
  %181 = load i32, i32* %a, align 4, !dbg !345
  %shr197 = lshr i32 %181, 2, !dbg !345
  %182 = load i32, i32* %a, align 4, !dbg !345
  %shl198 = shl i32 %182, 30, !dbg !345
  %or199 = or i32 %shr197, %shl198, !dbg !345
  %183 = load i32, i32* %a, align 4, !dbg !345
  %shr200 = lshr i32 %183, 13, !dbg !345
  %184 = load i32, i32* %a, align 4, !dbg !345
  %shl201 = shl i32 %184, 19, !dbg !345
  %or202 = or i32 %shr200, %shl201, !dbg !345
  %xor203 = xor i32 %or199, %or202, !dbg !345
  %185 = load i32, i32* %a, align 4, !dbg !345
  %shr204 = lshr i32 %185, 22, !dbg !345
  %186 = load i32, i32* %a, align 4, !dbg !345
  %shl205 = shl i32 %186, 10, !dbg !345
  %or206 = or i32 %shr204, %shl205, !dbg !345
  %xor207 = xor i32 %xor203, %or206, !dbg !345
  %187 = load i32, i32* %a, align 4, !dbg !345
  %188 = load i32, i32* %b, align 4, !dbg !345
  %189 = load i32, i32* %c, align 4, !dbg !345
  %or208 = or i32 %188, %189, !dbg !345
  %and209 = and i32 %187, %or208, !dbg !345
  %190 = load i32, i32* %b, align 4, !dbg !345
  %191 = load i32, i32* %c, align 4, !dbg !345
  %and210 = and i32 %190, %191, !dbg !345
  %or211 = or i32 %and209, %and210, !dbg !345
  %add212 = add i32 %xor207, %or211, !dbg !345
  store i32 %add212, i32* %t2, align 4, !dbg !345
  %192 = load i32, i32* %g, align 4, !dbg !345
  store i32 %192, i32* %h, align 4, !dbg !345
  %193 = load i32, i32* %f, align 4, !dbg !345
  store i32 %193, i32* %g, align 4, !dbg !345
  %194 = load i32, i32* %e, align 4, !dbg !345
  store i32 %194, i32* %f, align 4, !dbg !345
  %195 = load i32, i32* %d, align 4, !dbg !345
  %196 = load i32, i32* %t1, align 4, !dbg !345
  %add213 = add i32 %195, %196, !dbg !345
  store i32 %add213, i32* %e, align 4, !dbg !345
  %197 = load i32, i32* %c, align 4, !dbg !345
  store i32 %197, i32* %d, align 4, !dbg !345
  %198 = load i32, i32* %b, align 4, !dbg !345
  store i32 %198, i32* %c, align 4, !dbg !345
  %199 = load i32, i32* %a, align 4, !dbg !345
  store i32 %199, i32* %b, align 4, !dbg !345
  %200 = load i32, i32* %t1, align 4, !dbg !345
  %201 = load i32, i32* %t2, align 4, !dbg !345
  %add214 = add i32 %200, %201, !dbg !345
  store i32 %add214, i32* %a, align 4, !dbg !345
  %202 = load i32, i32* %i, align 4, !dbg !347
  %dec216 = add nsw i32 %202, -1, !dbg !347
  store i32 %dec216, i32* %i, align 4, !dbg !347
  br label %for.cond59, !dbg !348, !llvm.loop !349

for.end217:                                       ; preds = %for.cond59
  %203 = load i32, i32* %a, align 4, !dbg !351
  %204 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !352
  %hash218 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %204, i32 0, i32 1, !dbg !353
  %arrayidx219 = getelementptr inbounds [8 x i32], [8 x i32]* %hash218, i64 0, i64 0, !dbg !352
  %205 = load i32, i32* %arrayidx219, align 8, !dbg !354
  %add220 = add i32 %205, %203, !dbg !354
  store i32 %add220, i32* %arrayidx219, align 8, !dbg !354
  %206 = load i32, i32* %b, align 4, !dbg !355
  %207 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !356
  %hash221 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %207, i32 0, i32 1, !dbg !357
  %arrayidx222 = getelementptr inbounds [8 x i32], [8 x i32]* %hash221, i64 0, i64 1, !dbg !356
  %208 = load i32, i32* %arrayidx222, align 4, !dbg !358
  %add223 = add i32 %208, %206, !dbg !358
  store i32 %add223, i32* %arrayidx222, align 4, !dbg !358
  %209 = load i32, i32* %c, align 4, !dbg !359
  %210 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !360
  %hash224 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %210, i32 0, i32 1, !dbg !361
  %arrayidx225 = getelementptr inbounds [8 x i32], [8 x i32]* %hash224, i64 0, i64 2, !dbg !360
  %211 = load i32, i32* %arrayidx225, align 8, !dbg !362
  %add226 = add i32 %211, %209, !dbg !362
  store i32 %add226, i32* %arrayidx225, align 8, !dbg !362
  %212 = load i32, i32* %d, align 4, !dbg !363
  %213 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !364
  %hash227 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %213, i32 0, i32 1, !dbg !365
  %arrayidx228 = getelementptr inbounds [8 x i32], [8 x i32]* %hash227, i64 0, i64 3, !dbg !364
  %214 = load i32, i32* %arrayidx228, align 4, !dbg !366
  %add229 = add i32 %214, %212, !dbg !366
  store i32 %add229, i32* %arrayidx228, align 4, !dbg !366
  %215 = load i32, i32* %e, align 4, !dbg !367
  %216 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !368
  %hash230 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %216, i32 0, i32 1, !dbg !369
  %arrayidx231 = getelementptr inbounds [8 x i32], [8 x i32]* %hash230, i64 0, i64 4, !dbg !368
  %217 = load i32, i32* %arrayidx231, align 8, !dbg !370
  %add232 = add i32 %217, %215, !dbg !370
  store i32 %add232, i32* %arrayidx231, align 8, !dbg !370
  %218 = load i32, i32* %f, align 4, !dbg !371
  %219 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !372
  %hash233 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %219, i32 0, i32 1, !dbg !373
  %arrayidx234 = getelementptr inbounds [8 x i32], [8 x i32]* %hash233, i64 0, i64 5, !dbg !372
  %220 = load i32, i32* %arrayidx234, align 4, !dbg !374
  %add235 = add i32 %220, %218, !dbg !374
  store i32 %add235, i32* %arrayidx234, align 4, !dbg !374
  %221 = load i32, i32* %g, align 4, !dbg !375
  %222 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !376
  %hash236 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %222, i32 0, i32 1, !dbg !377
  %arrayidx237 = getelementptr inbounds [8 x i32], [8 x i32]* %hash236, i64 0, i64 6, !dbg !376
  %223 = load i32, i32* %arrayidx237, align 8, !dbg !378
  %add238 = add i32 %223, %221, !dbg !378
  store i32 %add238, i32* %arrayidx237, align 8, !dbg !378
  %224 = load i32, i32* %h, align 4, !dbg !379
  %225 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !380
  %hash239 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %225, i32 0, i32 1, !dbg !381
  %arrayidx240 = getelementptr inbounds [8 x i32], [8 x i32]* %hash239, i64 0, i64 7, !dbg !380
  %226 = load i32, i32* %arrayidx240, align 4, !dbg !382
  %add241 = add i32 %226, %224, !dbg !382
  store i32 %add241, i32* %arrayidx240, align 4, !dbg !382
  ret void, !dbg !383
}

; Function Attrs: noinline nounwind uwtable
define internal void @burnStack(i32 %size) #0 !dbg !384 {
entry:
  %size.addr = alloca i32, align 4
  %buf = alloca [128 x i8], align 16
  store i32 %size, i32* %size.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %size.addr, metadata !387, metadata !DIExpression()), !dbg !388
  call void @llvm.dbg.declare(metadata [128 x i8]* %buf, metadata !389, metadata !DIExpression()), !dbg !394
  %arraydecay = getelementptr inbounds [128 x i8], [128 x i8]* %buf, i64 0, i64 0, !dbg !395
  %0 = call i8* @memset(i8* %arraydecay, i32 0, i64 128), !dbg !395
  %1 = load i32, i32* %size.addr, align 4, !dbg !396
  %conv = sext i32 %1 to i64, !dbg !396
  %sub = sub i64 %conv, 128, !dbg !396
  %conv1 = trunc i64 %sub to i32, !dbg !396
  store i32 %conv1, i32* %size.addr, align 4, !dbg !396
  %2 = load i32, i32* %size.addr, align 4, !dbg !397
  %cmp = icmp sgt i32 %2, 0, !dbg !399
  br i1 %cmp, label %if.then, label %if.end, !dbg !400

if.then:                                          ; preds = %entry
  %3 = load i32, i32* %size.addr, align 4, !dbg !401
  call void @burnStack(i32 %3), !dbg !402
  br label %if.end, !dbg !402

if.end:                                           ; preds = %if.then, %entry
  ret void, !dbg !403
}

; Function Attrs: argmemonly nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #4

; Function Attrs: noinline nounwind uwtable
define dso_local void @sha256_final(%struct._SHA256Context* %sc, i8* %hash) #0 !dbg !404 {
entry:
  %sc.addr = alloca %struct._SHA256Context*, align 8
  %hash.addr = alloca i8*, align 8
  %bytesToPad = alloca i32, align 4
  %lengthPad = alloca i64, align 8
  %i = alloca i32, align 4
  store %struct._SHA256Context* %sc, %struct._SHA256Context** %sc.addr, align 8
  call void @llvm.dbg.declare(metadata %struct._SHA256Context** %sc.addr, metadata !408, metadata !DIExpression()), !dbg !409
  store i8* %hash, i8** %hash.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %hash.addr, metadata !410, metadata !DIExpression()), !dbg !411
  call void @llvm.dbg.declare(metadata i32* %bytesToPad, metadata !412, metadata !DIExpression()), !dbg !413
  call void @llvm.dbg.declare(metadata i64* %lengthPad, metadata !414, metadata !DIExpression()), !dbg !415
  call void @llvm.dbg.declare(metadata i32* %i, metadata !416, metadata !DIExpression()), !dbg !417
  %0 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !418
  %bufferLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %0, i32 0, i32 2, !dbg !419
  %1 = load i32, i32* %bufferLength, align 8, !dbg !419
  %conv = zext i32 %1 to i64, !dbg !418
  %sub = sub nsw i64 120, %conv, !dbg !420
  %conv1 = trunc i64 %sub to i32, !dbg !421
  store i32 %conv1, i32* %bytesToPad, align 4, !dbg !422
  %2 = load i32, i32* %bytesToPad, align 4, !dbg !423
  %conv2 = zext i32 %2 to i64, !dbg !423
  %cmp = icmp sgt i64 %conv2, 64, !dbg !425
  br i1 %cmp, label %if.then, label %if.end, !dbg !426

if.then:                                          ; preds = %entry
  %3 = load i32, i32* %bytesToPad, align 4, !dbg !427
  %conv4 = zext i32 %3 to i64, !dbg !427
  %sub5 = sub nsw i64 %conv4, 64, !dbg !427
  %conv6 = trunc i64 %sub5 to i32, !dbg !427
  store i32 %conv6, i32* %bytesToPad, align 4, !dbg !427
  br label %if.end, !dbg !428

if.end:                                           ; preds = %if.then, %entry
  %4 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !429
  %totalLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %4, i32 0, i32 0, !dbg !429
  %5 = load i64, i64* %totalLength, align 8, !dbg !429
  %call = call i64 @_byteswap64(i64 %5), !dbg !429
  store i64 %call, i64* %lengthPad, align 8, !dbg !430
  %6 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !431
  %7 = load i32, i32* %bytesToPad, align 4, !dbg !432
  call void @sha256_update(%struct._SHA256Context* %6, i8* getelementptr inbounds ([64 x i8], [64 x i8]* bitcast (<{ i8, [63 x i8] }>* @padding to [64 x i8]*), i64 0, i64 0), i32 %7), !dbg !433
  %8 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !434
  %9 = bitcast i64* %lengthPad to i8*, !dbg !435
  call void @sha256_update(%struct._SHA256Context* %8, i8* %9, i32 8), !dbg !436
  %10 = load i8*, i8** %hash.addr, align 8, !dbg !437
  %tobool = icmp ne i8* %10, null, !dbg !437
  br i1 %tobool, label %if.then7, label %if.end30, !dbg !439

if.then7:                                         ; preds = %if.end
  store i32 0, i32* %i, align 4, !dbg !440
  br label %for.cond, !dbg !443

for.cond:                                         ; preds = %for.body, %if.then7
  %11 = load i32, i32* %i, align 4, !dbg !444
  %cmp8 = icmp slt i32 %11, 8, !dbg !446
  br i1 %cmp8, label %for.body, label %if.end30, !dbg !447

for.body:                                         ; preds = %for.cond
  %12 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !448
  %hash10 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %12, i32 0, i32 1, !dbg !450
  %13 = load i32, i32* %i, align 4, !dbg !451
  %idxprom = sext i32 %13 to i64, !dbg !448
  %arrayidx = getelementptr inbounds [8 x i32], [8 x i32]* %hash10, i64 0, i64 %idxprom, !dbg !448
  %14 = load i32, i32* %arrayidx, align 4, !dbg !448
  %shr = lshr i32 %14, 24, !dbg !452
  %conv11 = trunc i32 %shr to i8, !dbg !453
  %15 = load i8*, i8** %hash.addr, align 8, !dbg !454
  %arrayidx12 = getelementptr inbounds i8, i8* %15, i64 0, !dbg !454
  store i8 %conv11, i8* %arrayidx12, align 1, !dbg !455
  %16 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !456
  %hash13 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %16, i32 0, i32 1, !dbg !457
  %17 = load i32, i32* %i, align 4, !dbg !458
  %idxprom14 = sext i32 %17 to i64, !dbg !456
  %arrayidx15 = getelementptr inbounds [8 x i32], [8 x i32]* %hash13, i64 0, i64 %idxprom14, !dbg !456
  %18 = load i32, i32* %arrayidx15, align 4, !dbg !456
  %shr16 = lshr i32 %18, 16, !dbg !459
  %conv17 = trunc i32 %shr16 to i8, !dbg !460
  %19 = load i8*, i8** %hash.addr, align 8, !dbg !461
  %arrayidx18 = getelementptr inbounds i8, i8* %19, i64 1, !dbg !461
  store i8 %conv17, i8* %arrayidx18, align 1, !dbg !462
  %20 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !463
  %hash19 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %20, i32 0, i32 1, !dbg !464
  %21 = load i32, i32* %i, align 4, !dbg !465
  %idxprom20 = sext i32 %21 to i64, !dbg !463
  %arrayidx21 = getelementptr inbounds [8 x i32], [8 x i32]* %hash19, i64 0, i64 %idxprom20, !dbg !463
  %22 = load i32, i32* %arrayidx21, align 4, !dbg !463
  %shr22 = lshr i32 %22, 8, !dbg !466
  %conv23 = trunc i32 %shr22 to i8, !dbg !467
  %23 = load i8*, i8** %hash.addr, align 8, !dbg !468
  %arrayidx24 = getelementptr inbounds i8, i8* %23, i64 2, !dbg !468
  store i8 %conv23, i8* %arrayidx24, align 1, !dbg !469
  %24 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !470
  %hash25 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %24, i32 0, i32 1, !dbg !471
  %25 = load i32, i32* %i, align 4, !dbg !472
  %idxprom26 = sext i32 %25 to i64, !dbg !470
  %arrayidx27 = getelementptr inbounds [8 x i32], [8 x i32]* %hash25, i64 0, i64 %idxprom26, !dbg !470
  %26 = load i32, i32* %arrayidx27, align 4, !dbg !470
  %conv28 = trunc i32 %26 to i8, !dbg !473
  %27 = load i8*, i8** %hash.addr, align 8, !dbg !474
  %arrayidx29 = getelementptr inbounds i8, i8* %27, i64 3, !dbg !474
  store i8 %conv28, i8* %arrayidx29, align 1, !dbg !475
  %28 = load i8*, i8** %hash.addr, align 8, !dbg !476
  %add.ptr = getelementptr inbounds i8, i8* %28, i64 4, !dbg !476
  store i8* %add.ptr, i8** %hash.addr, align 8, !dbg !476
  %29 = load i32, i32* %i, align 4, !dbg !477
  %inc = add nsw i32 %29, 1, !dbg !477
  store i32 %inc, i32* %i, align 4, !dbg !477
  br label %for.cond, !dbg !478, !llvm.loop !479

if.end30:                                         ; preds = %for.cond, %if.end
  ret void, !dbg !481
}

; Function Attrs: noinline nounwind uwtable
define internal i64 @_byteswap64(i64 %x) #0 !dbg !482 {
entry:
  %x.addr = alloca i64, align 8
  %a = alloca i32, align 4
  %b = alloca i32, align 4
  store i64 %x, i64* %x.addr, align 8
  call void @llvm.dbg.declare(metadata i64* %x.addr, metadata !485, metadata !DIExpression()), !dbg !486
  call void @llvm.dbg.declare(metadata i32* %a, metadata !487, metadata !DIExpression()), !dbg !488
  %0 = load i64, i64* %x.addr, align 8, !dbg !489
  %shr = lshr i64 %0, 32, !dbg !490
  %conv = trunc i64 %shr to i32, !dbg !489
  store i32 %conv, i32* %a, align 4, !dbg !488
  call void @llvm.dbg.declare(metadata i32* %b, metadata !491, metadata !DIExpression()), !dbg !492
  %1 = load i64, i64* %x.addr, align 8, !dbg !493
  %conv1 = trunc i64 %1 to i32, !dbg !494
  store i32 %conv1, i32* %b, align 4, !dbg !492
  %2 = load i32, i32* %b, align 4, !dbg !495
  %shr2 = lshr i32 %2, 8, !dbg !495
  %3 = load i32, i32* %b, align 4, !dbg !495
  %shl = shl i32 %3, 24, !dbg !495
  %or = or i32 %shr2, %shl, !dbg !495
  %conv3 = zext i32 %or to i64, !dbg !495
  %and = and i64 %conv3, 4278255360, !dbg !495
  %4 = load i32, i32* %b, align 4, !dbg !495
  %shl4 = shl i32 %4, 8, !dbg !495
  %5 = load i32, i32* %b, align 4, !dbg !495
  %shr5 = lshr i32 %5, 24, !dbg !495
  %or6 = or i32 %shl4, %shr5, !dbg !495
  %conv7 = zext i32 %or6 to i64, !dbg !495
  %and8 = and i64 %conv7, 16711935, !dbg !495
  %or9 = or i64 %and, %and8, !dbg !495
  %shl10 = shl i64 %or9, 32, !dbg !496
  %6 = load i32, i32* %a, align 4, !dbg !497
  %shr11 = lshr i32 %6, 8, !dbg !497
  %7 = load i32, i32* %a, align 4, !dbg !497
  %shl12 = shl i32 %7, 24, !dbg !497
  %or13 = or i32 %shr11, %shl12, !dbg !497
  %conv14 = zext i32 %or13 to i64, !dbg !497
  %and15 = and i64 %conv14, 4278255360, !dbg !497
  %8 = load i32, i32* %a, align 4, !dbg !497
  %shl16 = shl i32 %8, 8, !dbg !497
  %9 = load i32, i32* %a, align 4, !dbg !497
  %shr17 = lshr i32 %9, 24, !dbg !497
  %or18 = or i32 %shl16, %shr17, !dbg !497
  %conv19 = zext i32 %or18 to i64, !dbg !497
  %and20 = and i64 %conv19, 16711935, !dbg !497
  %or21 = or i64 %and15, %and20, !dbg !497
  %or22 = or i64 %shl10, %or21, !dbg !498
  ret i64 %or22, !dbg !499
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @print_hash(i8* %hash) #0 !dbg !500 {
entry:
  %hash.addr = alloca i8*, align 8
  %i = alloca i32, align 4
  store i8* %hash, i8** %hash.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %hash.addr, metadata !503, metadata !DIExpression()), !dbg !504
  call void @llvm.dbg.declare(metadata i32* %i, metadata !505, metadata !DIExpression()), !dbg !507
  store i32 0, i32* %i, align 4, !dbg !507
  br label %for.cond, !dbg !508

for.cond:                                         ; preds = %for.body, %entry
  %0 = load i32, i32* %i, align 4, !dbg !509
  %cmp = icmp slt i32 %0, 32, !dbg !511
  br i1 %cmp, label %for.body, label %for.end, !dbg !512

for.body:                                         ; preds = %for.cond
  %1 = load i8*, i8** %hash.addr, align 8, !dbg !513
  %2 = load i32, i32* %i, align 4, !dbg !515
  %idxprom = sext i32 %2 to i64, !dbg !513
  %arrayidx = getelementptr inbounds i8, i8* %1, i64 %idxprom, !dbg !513
  %3 = load i8, i8* %arrayidx, align 1, !dbg !513
  %conv = zext i8 %3 to i32, !dbg !513
  call void @putchar_uart(i32 %conv), !dbg !516
  %4 = load i32, i32* %i, align 4, !dbg !517
  %inc = add nsw i32 %4, 1, !dbg !517
  store i32 %inc, i32* %i, align 4, !dbg !517
  br label %for.cond, !dbg !518, !llvm.loop !519

for.end:                                          ; preds = %for.cond
  ret void, !dbg !521
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @benchmark_main() #0 !dbg !522 {
entry:
  %ctx = alloca %struct._SHA256Context, align 8
  %hash = alloca [32 x i8], align 16
  %data = alloca [256 x i8], align 16
  %i = alloca i32, align 4
  %c = alloca i32, align 4
  call void @llvm.dbg.declare(metadata %struct._SHA256Context* %ctx, metadata !523, metadata !DIExpression()), !dbg !536
  call void @llvm.dbg.declare(metadata [32 x i8]* %hash, metadata !537, metadata !DIExpression()), !dbg !541
  call void @llvm.dbg.declare(metadata [256 x i8]* %data, metadata !542, metadata !DIExpression()), !dbg !546
  call void @llvm.dbg.declare(metadata i32* %i, metadata !547, metadata !DIExpression()), !dbg !549
  store i32 0, i32* %i, align 4, !dbg !549
  br label %for.cond, !dbg !550

for.cond:                                         ; preds = %for.body, %entry
  %0 = load i32, i32* %i, align 4, !dbg !551
  %cmp = icmp slt i32 %0, 256, !dbg !553
  br i1 %cmp, label %for.body, label %for.end, !dbg !554

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %c, metadata !555, metadata !DIExpression()), !dbg !557
  %call = call i32 (...) bitcast (i32 ()* @getchar_uart to i32 (...)*)(), !dbg !558
  store i32 %call, i32* %c, align 4, !dbg !557
  %1 = load i32, i32* %c, align 4, !dbg !559
  %conv = trunc i32 %1 to i8, !dbg !560
  %2 = load i32, i32* %i, align 4, !dbg !561
  %idxprom = sext i32 %2 to i64, !dbg !562
  %arrayidx = getelementptr inbounds [256 x i8], [256 x i8]* %data, i64 0, i64 %idxprom, !dbg !562
  store i8 %conv, i8* %arrayidx, align 1, !dbg !563
  %3 = load i32, i32* %i, align 4, !dbg !564
  %inc = add nsw i32 %3, 1, !dbg !564
  store i32 %inc, i32* %i, align 4, !dbg !564
  br label %for.cond, !dbg !565, !llvm.loop !566

for.end:                                          ; preds = %for.cond
  call void @sha256_init(%struct._SHA256Context* %ctx), !dbg !568
  %arraydecay = getelementptr inbounds [32 x i8], [32 x i8]* %hash, i64 0, i64 0, !dbg !569
  call void @print_hash(i8* %arraydecay), !dbg !570
  %arraydecay1 = getelementptr inbounds [256 x i8], [256 x i8]* %data, i64 0, i64 0, !dbg !571
  call void @sha256_update(%struct._SHA256Context* %ctx, i8* %arraydecay1, i32 256), !dbg !572
  %arraydecay2 = getelementptr inbounds [32 x i8], [32 x i8]* %hash, i64 0, i64 0, !dbg !573
  call void @print_hash(i8* %arraydecay2), !dbg !574
  %arraydecay3 = getelementptr inbounds [32 x i8], [32 x i8]* %hash, i64 0, i64 0, !dbg !575
  call void @sha256_final(%struct._SHA256Context* %ctx, i8* %arraydecay3), !dbg !576
  %arraydecay4 = getelementptr inbounds [32 x i8], [32 x i8]* %hash, i64 0, i64 0, !dbg !577
  call void @print_hash(i8* %arraydecay4), !dbg !578
  ret i32 0, !dbg !579
}

; Function Attrs: noinline nounwind uwtable
define dso_local i8* @memcpy(i8* %destaddr, i8* %srcaddr, i64 %len) #0 !dbg !580 {
entry:
  %destaddr.addr = alloca i8*, align 8
  %srcaddr.addr = alloca i8*, align 8
  %len.addr = alloca i64, align 8
  %dest = alloca i8*, align 8
  %src = alloca i8*, align 8
  store i8* %destaddr, i8** %destaddr.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %destaddr.addr, metadata !587, metadata !DIExpression()), !dbg !588
  store i8* %srcaddr, i8** %srcaddr.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %srcaddr.addr, metadata !589, metadata !DIExpression()), !dbg !590
  store i64 %len, i64* %len.addr, align 8
  call void @llvm.dbg.declare(metadata i64* %len.addr, metadata !591, metadata !DIExpression()), !dbg !592
  call void @llvm.dbg.declare(metadata i8** %dest, metadata !593, metadata !DIExpression()), !dbg !595
  %0 = load i8*, i8** %destaddr.addr, align 8, !dbg !596
  store i8* %0, i8** %dest, align 8, !dbg !595
  call void @llvm.dbg.declare(metadata i8** %src, metadata !597, metadata !DIExpression()), !dbg !600
  %1 = load i8*, i8** %srcaddr.addr, align 8, !dbg !601
  store i8* %1, i8** %src, align 8, !dbg !600
  br label %while.cond, !dbg !602

while.cond:                                       ; preds = %while.body, %entry
  %2 = load i64, i64* %len.addr, align 8, !dbg !603
  %dec = add i64 %2, -1, !dbg !603
  store i64 %dec, i64* %len.addr, align 8, !dbg !603
  %cmp = icmp ugt i64 %2, 0, !dbg !604
  br i1 %cmp, label %while.body, label %while.end, !dbg !602

while.body:                                       ; preds = %while.cond
  %3 = load i8*, i8** %src, align 8, !dbg !605
  %incdec.ptr = getelementptr inbounds i8, i8* %3, i32 1, !dbg !605
  store i8* %incdec.ptr, i8** %src, align 8, !dbg !605
  %4 = load i8, i8* %3, align 1, !dbg !606
  %5 = load i8*, i8** %dest, align 8, !dbg !607
  %incdec.ptr1 = getelementptr inbounds i8, i8* %5, i32 1, !dbg !607
  store i8* %incdec.ptr1, i8** %dest, align 8, !dbg !607
  store i8 %4, i8* %5, align 1, !dbg !608
  br label %while.cond, !dbg !602, !llvm.loop !609

while.end:                                        ; preds = %while.cond
  %6 = load i8*, i8** %destaddr.addr, align 8, !dbg !610
  ret i8* %6, !dbg !611
}

; Function Attrs: noinline nounwind uwtable
define dso_local i8* @memset(i8* %dst, i32 %s, i64 %count) #0 !dbg !612 {
entry:
  %dst.addr = alloca i8*, align 8
  %s.addr = alloca i32, align 4
  %count.addr = alloca i64, align 8
  %a = alloca i8*, align 8
  store i8* %dst, i8** %dst.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %dst.addr, metadata !616, metadata !DIExpression()), !dbg !617
  store i32 %s, i32* %s.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %s.addr, metadata !618, metadata !DIExpression()), !dbg !619
  store i64 %count, i64* %count.addr, align 8
  call void @llvm.dbg.declare(metadata i64* %count.addr, metadata !620, metadata !DIExpression()), !dbg !621
  call void @llvm.dbg.declare(metadata i8** %a, metadata !622, metadata !DIExpression()), !dbg !623
  %0 = load i8*, i8** %dst.addr, align 8, !dbg !624
  store i8* %0, i8** %a, align 8, !dbg !623
  br label %while.cond, !dbg !625

while.cond:                                       ; preds = %while.body, %entry
  %1 = load i64, i64* %count.addr, align 8, !dbg !626
  %dec = add i64 %1, -1, !dbg !626
  store i64 %dec, i64* %count.addr, align 8, !dbg !626
  %cmp = icmp ugt i64 %1, 0, !dbg !627
  br i1 %cmp, label %while.body, label %while.end, !dbg !625

while.body:                                       ; preds = %while.cond
  %2 = load i32, i32* %s.addr, align 4, !dbg !628
  %conv = trunc i32 %2 to i8, !dbg !628
  %3 = load i8*, i8** %a, align 8, !dbg !629
  %incdec.ptr = getelementptr inbounds i8, i8* %3, i32 1, !dbg !629
  store i8* %incdec.ptr, i8** %a, align 8, !dbg !629
  store i8 %conv, i8* %3, align 1, !dbg !630
  br label %while.cond, !dbg !625, !llvm.loop !631

while.end:                                        ; preds = %while.cond
  %4 = load i8*, i8** %dst.addr, align 8, !dbg !632
  ret i8* %4, !dbg !633
}

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { argmemonly nofree nounwind willreturn }
attributes #4 = { argmemonly nofree nounwind willreturn writeonly }

!llvm.dbg.cu = !{!27, !2, !29, !32, !34}
!llvm.ident = !{!36, !36, !36, !36, !36}
!llvm.module.flags = !{!37, !38, !39, !40, !41}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "K", scope: !2, file: !3, line: 70, type: !25, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 13.0.1 (https://github.com/llvm/llvm-project.git 75e33f71c2dae584b13a7d1186ae0a038ba98838)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "code/sha256.c", directory: "/home/klee/project")
!4 = !{}
!5 = !{!6, !8, !13, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !8)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint8_t", file: !9, line: 24, baseType: !10)
!9 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-uintn.h", directory: "")
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint8_t", file: !11, line: 38, baseType: !12)
!11 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "")
!12 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !9, line: 26, baseType: !14)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !11, line: 42, baseType: !15)
!15 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !9, line: 27, baseType: !17)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint64_t", file: !11, line: 45, baseType: !18)
!18 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!19 = !{!0, !20}
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression())
!21 = distinct !DIGlobalVariable(name: "padding", scope: !2, file: !3, line: 157, type: !22, isLocal: true, isDefinition: true)
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 512, elements: !23)
!23 = !{!24}
!24 = !DISubrange(count: 64)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 2048, elements: !23)
!26 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !13)
!27 = distinct !DICompileUnit(language: DW_LANG_C99, file: !28, producer: "clang version 13.0.1 (https://github.com/llvm/llvm-project.git 75e33f71c2dae584b13a7d1186ae0a038ba98838)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, splitDebugInlining: false, nameTableKind: None)
!28 = !DIFile(filename: "main.c", directory: "/home/klee/project")
!29 = distinct !DICompileUnit(language: DW_LANG_C99, file: !30, producer: "clang version 13.0.1 (https://github.com/llvm/llvm-project.git 75e33f71c2dae584b13a7d1186ae0a038ba98838)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !31, splitDebugInlining: false, nameTableKind: None)
!30 = !DIFile(filename: "source.c", directory: "/home/klee/project")
!31 = !{!12}
!32 = distinct !DICompileUnit(language: DW_LANG_C99, file: !33, producer: "clang version 13.0.1 (https://github.com/llvm/llvm-project.git 75e33f71c2dae584b13a7d1186ae0a038ba98838)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, splitDebugInlining: false, nameTableKind: None)
!33 = !DIFile(filename: "/tmp/klee_src/runtime/Freestanding/memcpy.c", directory: "/tmp/klee_build130stp_z3/runtime/Freestanding")
!34 = distinct !DICompileUnit(language: DW_LANG_C99, file: !35, producer: "clang version 13.0.1 (https://github.com/llvm/llvm-project.git 75e33f71c2dae584b13a7d1186ae0a038ba98838)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, splitDebugInlining: false, nameTableKind: None)
!35 = !DIFile(filename: "/tmp/klee_src/runtime/Freestanding/memset.c", directory: "/tmp/klee_build130stp_z3/runtime/Freestanding")
!36 = !{!"clang version 13.0.1 (https://github.com/llvm/llvm-project.git 75e33f71c2dae584b13a7d1186ae0a038ba98838)"}
!37 = !{i32 7, !"Dwarf Version", i32 4}
!38 = !{i32 2, !"Debug Info Version", i32 3}
!39 = !{i32 1, !"wchar_size", i32 4}
!40 = !{i32 7, !"uwtable", i32 1}
!41 = !{i32 7, !"frame-pointer", i32 2}
!42 = distinct !DISubprogram(name: "getchar_uart", scope: !28, file: !28, line: 5, type: !43, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !27, retainedNodes: !4)
!43 = !DISubroutineType(types: !44)
!44 = !{!45}
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !46, line: 26, baseType: !47)
!46 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-intn.h", directory: "")
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "__int32_t", file: !11, line: 41, baseType: !48)
!48 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!49 = !DILocalVariable(name: "a", scope: !42, file: !28, line: 6, type: !45)
!50 = !DILocation(line: 6, column: 13, scope: !42)
!51 = !DILocation(line: 7, column: 24, scope: !42)
!52 = !DILocation(line: 7, column: 5, scope: !42)
!53 = !DILocation(line: 8, column: 12, scope: !42)
!54 = !DILocation(line: 8, column: 5, scope: !42)
!55 = distinct !DISubprogram(name: "putchar_uart", scope: !28, file: !28, line: 11, type: !56, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !27, retainedNodes: !4)
!56 = !DISubroutineType(types: !57)
!57 = !{null, !45}
!58 = !DILocalVariable(name: "value", arg: 1, scope: !55, file: !28, line: 11, type: !45)
!59 = !DILocation(line: 11, column: 27, scope: !55)
!60 = !DILocation(line: 12, column: 38, scope: !55)
!61 = !DILocation(line: 12, column: 5, scope: !55)
!62 = !DILocation(line: 13, column: 1, scope: !55)
!63 = distinct !DISubprogram(name: "main", scope: !28, file: !28, line: 15, type: !64, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !27, retainedNodes: !4)
!64 = !DISubroutineType(types: !65)
!65 = !{!48}
!66 = !DILocation(line: 17, column: 5, scope: !63)
!67 = !DILocation(line: 19, column: 1, scope: !63)
!68 = distinct !DISubprogram(name: "sha256_init", scope: !3, file: !3, line: 167, type: !69, scopeLine: 168, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!69 = !DISubroutineType(types: !70)
!70 = !{null, !71}
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 64)
!72 = !DIDerivedType(tag: DW_TAG_typedef, name: "SHA256_CTX", file: !73, line: 54, baseType: !74)
!73 = !DIFile(filename: "code/sha256.h", directory: "/home/klee/project")
!74 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_SHA256Context", file: !73, line: 39, size: 896, elements: !75)
!75 = !{!76, !77, !81, !82}
!76 = !DIDerivedType(tag: DW_TAG_member, name: "totalLength", scope: !74, file: !73, line: 41, baseType: !16, size: 64)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "hash", scope: !74, file: !73, line: 42, baseType: !78, size: 256, offset: 64)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 256, elements: !79)
!79 = !{!80}
!80 = !DISubrange(count: 8)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "bufferLength", scope: !74, file: !73, line: 43, baseType: !13, size: 32, offset: 320)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "buffer", scope: !74, file: !73, line: 48, baseType: !83, size: 512, offset: 352)
!83 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !74, file: !73, line: 44, size: 512, elements: !84)
!84 = !{!85, !89}
!85 = !DIDerivedType(tag: DW_TAG_member, name: "words", scope: !83, file: !73, line: 46, baseType: !86, size: 512)
!86 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 512, elements: !87)
!87 = !{!88}
!88 = !DISubrange(count: 16)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "bytes", scope: !83, file: !73, line: 47, baseType: !90, size: 512)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 512, elements: !23)
!91 = !DILocalVariable(name: "sc", arg: 1, scope: !68, file: !3, line: 167, type: !71)
!92 = !DILocation(line: 167, column: 30, scope: !68)
!93 = !DILocation(line: 173, column: 5, scope: !68)
!94 = !DILocation(line: 173, column: 9, scope: !68)
!95 = !DILocation(line: 173, column: 21, scope: !68)
!96 = !DILocation(line: 174, column: 5, scope: !68)
!97 = !DILocation(line: 174, column: 9, scope: !68)
!98 = !DILocation(line: 174, column: 17, scope: !68)
!99 = !DILocation(line: 175, column: 5, scope: !68)
!100 = !DILocation(line: 175, column: 9, scope: !68)
!101 = !DILocation(line: 175, column: 17, scope: !68)
!102 = !DILocation(line: 176, column: 5, scope: !68)
!103 = !DILocation(line: 176, column: 9, scope: !68)
!104 = !DILocation(line: 176, column: 17, scope: !68)
!105 = !DILocation(line: 177, column: 5, scope: !68)
!106 = !DILocation(line: 177, column: 9, scope: !68)
!107 = !DILocation(line: 177, column: 17, scope: !68)
!108 = !DILocation(line: 178, column: 5, scope: !68)
!109 = !DILocation(line: 178, column: 9, scope: !68)
!110 = !DILocation(line: 178, column: 17, scope: !68)
!111 = !DILocation(line: 179, column: 5, scope: !68)
!112 = !DILocation(line: 179, column: 9, scope: !68)
!113 = !DILocation(line: 179, column: 17, scope: !68)
!114 = !DILocation(line: 180, column: 5, scope: !68)
!115 = !DILocation(line: 180, column: 9, scope: !68)
!116 = !DILocation(line: 180, column: 17, scope: !68)
!117 = !DILocation(line: 181, column: 5, scope: !68)
!118 = !DILocation(line: 181, column: 9, scope: !68)
!119 = !DILocation(line: 181, column: 17, scope: !68)
!120 = !DILocation(line: 182, column: 5, scope: !68)
!121 = !DILocation(line: 182, column: 9, scope: !68)
!122 = !DILocation(line: 182, column: 22, scope: !68)
!123 = !DILocation(line: 183, column: 1, scope: !68)
!124 = distinct !DISubprogram(name: "sha256_update", scope: !3, file: !3, line: 406, type: !125, scopeLine: 407, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!125 = !DISubroutineType(types: !126)
!126 = !{null, !71, !127, !13}
!127 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !128, size: 64)
!128 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!129 = !DILocalVariable(name: "sc", arg: 1, scope: !124, file: !3, line: 406, type: !71)
!130 = !DILocation(line: 406, column: 32, scope: !124)
!131 = !DILocalVariable(name: "vdata", arg: 2, scope: !124, file: !3, line: 406, type: !127)
!132 = !DILocation(line: 406, column: 48, scope: !124)
!133 = !DILocalVariable(name: "len", arg: 3, scope: !124, file: !3, line: 406, type: !13)
!134 = !DILocation(line: 406, column: 64, scope: !124)
!135 = !DILocalVariable(name: "data", scope: !124, file: !3, line: 408, type: !6)
!136 = !DILocation(line: 408, column: 20, scope: !124)
!137 = !DILocation(line: 408, column: 45, scope: !124)
!138 = !DILocalVariable(name: "bufferBytesLeft", scope: !124, file: !3, line: 409, type: !13)
!139 = !DILocation(line: 409, column: 14, scope: !124)
!140 = !DILocalVariable(name: "bytesToCopy", scope: !124, file: !3, line: 410, type: !13)
!141 = !DILocation(line: 410, column: 14, scope: !124)
!142 = !DILocalVariable(name: "needBurn", scope: !124, file: !3, line: 411, type: !48)
!143 = !DILocation(line: 411, column: 9, scope: !124)
!144 = !DILocation(line: 457, column: 5, scope: !124)
!145 = !DILocation(line: 457, column: 12, scope: !124)
!146 = !DILocation(line: 459, column: 33, scope: !147)
!147 = distinct !DILexicalBlock(scope: !124, file: !3, line: 458, column: 5)
!148 = !DILocation(line: 459, column: 37, scope: !147)
!149 = !DILocation(line: 459, column: 31, scope: !147)
!150 = !DILocation(line: 459, column: 27, scope: !147)
!151 = !DILocation(line: 459, column: 25, scope: !147)
!152 = !DILocation(line: 461, column: 23, scope: !147)
!153 = !DILocation(line: 461, column: 21, scope: !147)
!154 = !DILocation(line: 462, column: 13, scope: !155)
!155 = distinct !DILexicalBlock(scope: !147, file: !3, line: 462, column: 13)
!156 = !DILocation(line: 462, column: 27, scope: !155)
!157 = !DILocation(line: 462, column: 25, scope: !155)
!158 = !DILocation(line: 462, column: 13, scope: !147)
!159 = !DILocation(line: 463, column: 27, scope: !155)
!160 = !DILocation(line: 463, column: 25, scope: !155)
!161 = !DILocation(line: 463, column: 13, scope: !155)
!162 = !DILocation(line: 465, column: 17, scope: !147)
!163 = !DILocation(line: 465, column: 21, scope: !147)
!164 = !DILocation(line: 465, column: 28, scope: !147)
!165 = !DILocation(line: 465, column: 34, scope: !147)
!166 = !DILocation(line: 465, column: 38, scope: !147)
!167 = !DILocation(line: 465, column: 53, scope: !147)
!168 = !DILocation(line: 465, column: 59, scope: !147)
!169 = !DILocation(line: 465, column: 9, scope: !147)
!170 = !DILocation(line: 467, column: 28, scope: !147)
!171 = !DILocation(line: 467, column: 40, scope: !147)
!172 = !DILocation(line: 467, column: 9, scope: !147)
!173 = !DILocation(line: 467, column: 13, scope: !147)
!174 = !DILocation(line: 467, column: 25, scope: !147)
!175 = !DILocation(line: 469, column: 29, scope: !147)
!176 = !DILocation(line: 469, column: 9, scope: !147)
!177 = !DILocation(line: 469, column: 13, scope: !147)
!178 = !DILocation(line: 469, column: 26, scope: !147)
!179 = !DILocation(line: 470, column: 17, scope: !147)
!180 = !DILocation(line: 470, column: 14, scope: !147)
!181 = !DILocation(line: 471, column: 16, scope: !147)
!182 = !DILocation(line: 471, column: 13, scope: !147)
!183 = !DILocation(line: 473, column: 13, scope: !184)
!184 = distinct !DILexicalBlock(scope: !147, file: !3, line: 473, column: 13)
!185 = !DILocation(line: 473, column: 17, scope: !184)
!186 = !DILocation(line: 473, column: 30, scope: !184)
!187 = !DILocation(line: 473, column: 13, scope: !147)
!188 = !DILocation(line: 475, column: 24, scope: !189)
!189 = distinct !DILexicalBlock(scope: !184, file: !3, line: 474, column: 9)
!190 = !DILocation(line: 475, column: 28, scope: !189)
!191 = !DILocation(line: 475, column: 32, scope: !189)
!192 = !DILocation(line: 475, column: 39, scope: !189)
!193 = !DILocation(line: 475, column: 13, scope: !189)
!194 = !DILocation(line: 476, column: 22, scope: !189)
!195 = !DILocation(line: 477, column: 13, scope: !189)
!196 = !DILocation(line: 477, column: 17, scope: !189)
!197 = !DILocation(line: 477, column: 30, scope: !189)
!198 = !DILocation(line: 478, column: 9, scope: !189)
!199 = distinct !{!199, !144, !200, !201}
!200 = !DILocation(line: 479, column: 5, scope: !124)
!201 = !{!"llvm.loop.mustprogress"}
!202 = !DILocation(line: 482, column: 9, scope: !203)
!203 = distinct !DILexicalBlock(scope: !124, file: !3, line: 482, column: 9)
!204 = !DILocation(line: 482, column: 9, scope: !124)
!205 = !DILocation(line: 483, column: 9, scope: !203)
!206 = !DILocation(line: 484, column: 1, scope: !124)
!207 = distinct !DISubprogram(name: "SHA256Guts", scope: !3, file: !3, line: 197, type: !208, scopeLine: 198, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!208 = !DISubroutineType(types: !209)
!209 = !{null, !71, !210}
!210 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!211 = !DILocalVariable(name: "sc", arg: 1, scope: !207, file: !3, line: 197, type: !71)
!212 = !DILocation(line: 197, column: 24, scope: !207)
!213 = !DILocalVariable(name: "cbuf", arg: 2, scope: !207, file: !3, line: 197, type: !210)
!214 = !DILocation(line: 197, column: 44, scope: !207)
!215 = !DILocalVariable(name: "buf", scope: !207, file: !3, line: 199, type: !216)
!216 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 2048, elements: !23)
!217 = !DILocation(line: 199, column: 14, scope: !207)
!218 = !DILocalVariable(name: "W", scope: !207, file: !3, line: 200, type: !219)
!219 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!220 = !DILocation(line: 200, column: 15, scope: !207)
!221 = !DILocalVariable(name: "W2", scope: !207, file: !3, line: 200, type: !219)
!222 = !DILocation(line: 200, column: 19, scope: !207)
!223 = !DILocalVariable(name: "W7", scope: !207, file: !3, line: 200, type: !219)
!224 = !DILocation(line: 200, column: 24, scope: !207)
!225 = !DILocalVariable(name: "W15", scope: !207, file: !3, line: 200, type: !219)
!226 = !DILocation(line: 200, column: 29, scope: !207)
!227 = !DILocalVariable(name: "W16", scope: !207, file: !3, line: 200, type: !219)
!228 = !DILocation(line: 200, column: 35, scope: !207)
!229 = !DILocalVariable(name: "a", scope: !207, file: !3, line: 201, type: !13)
!230 = !DILocation(line: 201, column: 14, scope: !207)
!231 = !DILocalVariable(name: "b", scope: !207, file: !3, line: 201, type: !13)
!232 = !DILocation(line: 201, column: 17, scope: !207)
!233 = !DILocalVariable(name: "c", scope: !207, file: !3, line: 201, type: !13)
!234 = !DILocation(line: 201, column: 20, scope: !207)
!235 = !DILocalVariable(name: "d", scope: !207, file: !3, line: 201, type: !13)
!236 = !DILocation(line: 201, column: 23, scope: !207)
!237 = !DILocalVariable(name: "e", scope: !207, file: !3, line: 201, type: !13)
!238 = !DILocation(line: 201, column: 26, scope: !207)
!239 = !DILocalVariable(name: "f", scope: !207, file: !3, line: 201, type: !13)
!240 = !DILocation(line: 201, column: 29, scope: !207)
!241 = !DILocalVariable(name: "g", scope: !207, file: !3, line: 201, type: !13)
!242 = !DILocation(line: 201, column: 32, scope: !207)
!243 = !DILocalVariable(name: "h", scope: !207, file: !3, line: 201, type: !13)
!244 = !DILocation(line: 201, column: 35, scope: !207)
!245 = !DILocalVariable(name: "t1", scope: !207, file: !3, line: 202, type: !13)
!246 = !DILocation(line: 202, column: 14, scope: !207)
!247 = !DILocalVariable(name: "t2", scope: !207, file: !3, line: 202, type: !13)
!248 = !DILocation(line: 202, column: 18, scope: !207)
!249 = !DILocalVariable(name: "Kp", scope: !207, file: !3, line: 203, type: !210)
!250 = !DILocation(line: 203, column: 21, scope: !207)
!251 = !DILocalVariable(name: "i", scope: !207, file: !3, line: 204, type: !48)
!252 = !DILocation(line: 204, column: 9, scope: !207)
!253 = !DILocation(line: 206, column: 9, scope: !207)
!254 = !DILocation(line: 206, column: 7, scope: !207)
!255 = !DILocation(line: 208, column: 12, scope: !256)
!256 = distinct !DILexicalBlock(scope: !207, file: !3, line: 208, column: 5)
!257 = !DILocation(line: 208, column: 10, scope: !256)
!258 = !DILocation(line: 208, column: 18, scope: !259)
!259 = distinct !DILexicalBlock(scope: !256, file: !3, line: 208, column: 5)
!260 = !DILocation(line: 208, column: 20, scope: !259)
!261 = !DILocation(line: 208, column: 5, scope: !256)
!262 = !DILocation(line: 210, column: 18, scope: !263)
!263 = distinct !DILexicalBlock(scope: !259, file: !3, line: 209, column: 5)
!264 = !DILocation(line: 210, column: 12, scope: !263)
!265 = !DILocation(line: 210, column: 16, scope: !263)
!266 = !DILocation(line: 211, column: 13, scope: !263)
!267 = !DILocation(line: 208, column: 27, scope: !259)
!268 = !DILocation(line: 208, column: 5, scope: !259)
!269 = distinct !{!269, !261, !270, !201}
!270 = !DILocation(line: 212, column: 5, scope: !256)
!271 = !DILocation(line: 214, column: 12, scope: !207)
!272 = !DILocation(line: 214, column: 9, scope: !207)
!273 = !DILocation(line: 215, column: 12, scope: !207)
!274 = !DILocation(line: 215, column: 9, scope: !207)
!275 = !DILocation(line: 216, column: 11, scope: !207)
!276 = !DILocation(line: 216, column: 8, scope: !207)
!277 = !DILocation(line: 217, column: 11, scope: !207)
!278 = !DILocation(line: 217, column: 8, scope: !207)
!279 = !DILocation(line: 219, column: 12, scope: !280)
!280 = distinct !DILexicalBlock(scope: !207, file: !3, line: 219, column: 5)
!281 = !DILocation(line: 219, column: 10, scope: !280)
!282 = !DILocation(line: 219, column: 18, scope: !283)
!283 = distinct !DILexicalBlock(scope: !280, file: !3, line: 219, column: 5)
!284 = !DILocation(line: 219, column: 20, scope: !283)
!285 = !DILocation(line: 219, column: 5, scope: !280)
!286 = !DILocation(line: 221, column: 18, scope: !287)
!287 = distinct !DILexicalBlock(scope: !283, file: !3, line: 220, column: 5)
!288 = !DILocation(line: 221, column: 36, scope: !287)
!289 = !DILocation(line: 221, column: 32, scope: !287)
!290 = !DILocation(line: 221, column: 30, scope: !287)
!291 = !DILocation(line: 221, column: 42, scope: !287)
!292 = !DILocation(line: 221, column: 40, scope: !287)
!293 = !DILocation(line: 221, column: 62, scope: !287)
!294 = !DILocation(line: 221, column: 57, scope: !287)
!295 = !DILocation(line: 221, column: 55, scope: !287)
!296 = !DILocation(line: 221, column: 12, scope: !287)
!297 = !DILocation(line: 221, column: 16, scope: !287)
!298 = !DILocation(line: 222, column: 11, scope: !287)
!299 = !DILocation(line: 223, column: 12, scope: !287)
!300 = !DILocation(line: 219, column: 27, scope: !283)
!301 = !DILocation(line: 219, column: 5, scope: !283)
!302 = distinct !{!302, !285, !303, !201}
!303 = !DILocation(line: 224, column: 5, scope: !280)
!304 = !DILocation(line: 226, column: 9, scope: !207)
!305 = !DILocation(line: 226, column: 13, scope: !207)
!306 = !DILocation(line: 226, column: 7, scope: !207)
!307 = !DILocation(line: 227, column: 9, scope: !207)
!308 = !DILocation(line: 227, column: 13, scope: !207)
!309 = !DILocation(line: 227, column: 7, scope: !207)
!310 = !DILocation(line: 228, column: 9, scope: !207)
!311 = !DILocation(line: 228, column: 13, scope: !207)
!312 = !DILocation(line: 228, column: 7, scope: !207)
!313 = !DILocation(line: 229, column: 9, scope: !207)
!314 = !DILocation(line: 229, column: 13, scope: !207)
!315 = !DILocation(line: 229, column: 7, scope: !207)
!316 = !DILocation(line: 230, column: 9, scope: !207)
!317 = !DILocation(line: 230, column: 13, scope: !207)
!318 = !DILocation(line: 230, column: 7, scope: !207)
!319 = !DILocation(line: 231, column: 9, scope: !207)
!320 = !DILocation(line: 231, column: 13, scope: !207)
!321 = !DILocation(line: 231, column: 7, scope: !207)
!322 = !DILocation(line: 232, column: 9, scope: !207)
!323 = !DILocation(line: 232, column: 13, scope: !207)
!324 = !DILocation(line: 232, column: 7, scope: !207)
!325 = !DILocation(line: 233, column: 9, scope: !207)
!326 = !DILocation(line: 233, column: 13, scope: !207)
!327 = !DILocation(line: 233, column: 7, scope: !207)
!328 = !DILocation(line: 235, column: 8, scope: !207)
!329 = !DILocation(line: 236, column: 9, scope: !207)
!330 = !DILocation(line: 236, column: 7, scope: !207)
!331 = !DILocation(line: 252, column: 12, scope: !332)
!332 = distinct !DILexicalBlock(scope: !207, file: !3, line: 252, column: 5)
!333 = !DILocation(line: 252, column: 10, scope: !332)
!334 = !DILocation(line: 252, column: 18, scope: !335)
!335 = distinct !DILexicalBlock(scope: !332, file: !3, line: 252, column: 5)
!336 = !DILocation(line: 252, column: 20, scope: !335)
!337 = !DILocation(line: 252, column: 5, scope: !332)
!338 = !DILocation(line: 254, column: 9, scope: !339)
!339 = distinct !DILexicalBlock(scope: !340, file: !3, line: 254, column: 9)
!340 = distinct !DILexicalBlock(scope: !335, file: !3, line: 253, column: 5)
!341 = !DILocation(line: 255, column: 9, scope: !342)
!342 = distinct !DILexicalBlock(scope: !340, file: !3, line: 255, column: 9)
!343 = !DILocation(line: 256, column: 9, scope: !344)
!344 = distinct !DILexicalBlock(scope: !340, file: !3, line: 256, column: 9)
!345 = !DILocation(line: 257, column: 9, scope: !346)
!346 = distinct !DILexicalBlock(scope: !340, file: !3, line: 257, column: 9)
!347 = !DILocation(line: 252, column: 27, scope: !335)
!348 = !DILocation(line: 252, column: 5, scope: !335)
!349 = distinct !{!349, !337, !350, !201}
!350 = !DILocation(line: 258, column: 5, scope: !332)
!351 = !DILocation(line: 396, column: 20, scope: !207)
!352 = !DILocation(line: 396, column: 5, scope: !207)
!353 = !DILocation(line: 396, column: 9, scope: !207)
!354 = !DILocation(line: 396, column: 17, scope: !207)
!355 = !DILocation(line: 397, column: 20, scope: !207)
!356 = !DILocation(line: 397, column: 5, scope: !207)
!357 = !DILocation(line: 397, column: 9, scope: !207)
!358 = !DILocation(line: 397, column: 17, scope: !207)
!359 = !DILocation(line: 398, column: 20, scope: !207)
!360 = !DILocation(line: 398, column: 5, scope: !207)
!361 = !DILocation(line: 398, column: 9, scope: !207)
!362 = !DILocation(line: 398, column: 17, scope: !207)
!363 = !DILocation(line: 399, column: 20, scope: !207)
!364 = !DILocation(line: 399, column: 5, scope: !207)
!365 = !DILocation(line: 399, column: 9, scope: !207)
!366 = !DILocation(line: 399, column: 17, scope: !207)
!367 = !DILocation(line: 400, column: 20, scope: !207)
!368 = !DILocation(line: 400, column: 5, scope: !207)
!369 = !DILocation(line: 400, column: 9, scope: !207)
!370 = !DILocation(line: 400, column: 17, scope: !207)
!371 = !DILocation(line: 401, column: 20, scope: !207)
!372 = !DILocation(line: 401, column: 5, scope: !207)
!373 = !DILocation(line: 401, column: 9, scope: !207)
!374 = !DILocation(line: 401, column: 17, scope: !207)
!375 = !DILocation(line: 402, column: 20, scope: !207)
!376 = !DILocation(line: 402, column: 5, scope: !207)
!377 = !DILocation(line: 402, column: 9, scope: !207)
!378 = !DILocation(line: 402, column: 17, scope: !207)
!379 = !DILocation(line: 403, column: 20, scope: !207)
!380 = !DILocation(line: 403, column: 5, scope: !207)
!381 = !DILocation(line: 403, column: 9, scope: !207)
!382 = !DILocation(line: 403, column: 17, scope: !207)
!383 = !DILocation(line: 404, column: 1, scope: !207)
!384 = distinct !DISubprogram(name: "burnStack", scope: !3, file: !3, line: 186, type: !385, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!385 = !DISubroutineType(types: !386)
!386 = !{null, !48}
!387 = !DILocalVariable(name: "size", arg: 1, scope: !384, file: !3, line: 186, type: !48)
!388 = !DILocation(line: 186, column: 15, scope: !384)
!389 = !DILocalVariable(name: "buf", scope: !384, file: !3, line: 188, type: !390)
!390 = !DICompositeType(tag: DW_TAG_array_type, baseType: !391, size: 1024, elements: !392)
!391 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!392 = !{!393}
!393 = !DISubrange(count: 128)
!394 = !DILocation(line: 188, column: 10, scope: !384)
!395 = !DILocation(line: 190, column: 5, scope: !384)
!396 = !DILocation(line: 191, column: 10, scope: !384)
!397 = !DILocation(line: 192, column: 9, scope: !398)
!398 = distinct !DILexicalBlock(scope: !384, file: !3, line: 192, column: 9)
!399 = !DILocation(line: 192, column: 14, scope: !398)
!400 = !DILocation(line: 192, column: 9, scope: !384)
!401 = !DILocation(line: 193, column: 19, scope: !398)
!402 = !DILocation(line: 193, column: 9, scope: !398)
!403 = !DILocation(line: 194, column: 1, scope: !384)
!404 = distinct !DISubprogram(name: "sha256_final", scope: !3, file: !3, line: 486, type: !405, scopeLine: 487, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!405 = !DISubroutineType(types: !406)
!406 = !{null, !71, !407}
!407 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!408 = !DILocalVariable(name: "sc", arg: 1, scope: !404, file: !3, line: 486, type: !71)
!409 = !DILocation(line: 486, column: 31, scope: !404)
!410 = !DILocalVariable(name: "hash", arg: 2, scope: !404, file: !3, line: 486, type: !407)
!411 = !DILocation(line: 486, column: 43, scope: !404)
!412 = !DILocalVariable(name: "bytesToPad", scope: !404, file: !3, line: 488, type: !13)
!413 = !DILocation(line: 488, column: 14, scope: !404)
!414 = !DILocalVariable(name: "lengthPad", scope: !404, file: !3, line: 489, type: !16)
!415 = !DILocation(line: 489, column: 14, scope: !404)
!416 = !DILocalVariable(name: "i", scope: !404, file: !3, line: 490, type: !48)
!417 = !DILocation(line: 490, column: 9, scope: !404)
!418 = !DILocation(line: 492, column: 25, scope: !404)
!419 = !DILocation(line: 492, column: 29, scope: !404)
!420 = !DILocation(line: 492, column: 23, scope: !404)
!421 = !DILocation(line: 492, column: 18, scope: !404)
!422 = !DILocation(line: 492, column: 16, scope: !404)
!423 = !DILocation(line: 493, column: 9, scope: !424)
!424 = distinct !DILexicalBlock(scope: !404, file: !3, line: 493, column: 9)
!425 = !DILocation(line: 493, column: 20, scope: !424)
!426 = !DILocation(line: 493, column: 9, scope: !404)
!427 = !DILocation(line: 494, column: 20, scope: !424)
!428 = !DILocation(line: 494, column: 9, scope: !424)
!429 = !DILocation(line: 496, column: 17, scope: !404)
!430 = !DILocation(line: 496, column: 15, scope: !404)
!431 = !DILocation(line: 498, column: 19, scope: !404)
!432 = !DILocation(line: 498, column: 32, scope: !404)
!433 = !DILocation(line: 498, column: 5, scope: !404)
!434 = !DILocation(line: 499, column: 19, scope: !404)
!435 = !DILocation(line: 499, column: 23, scope: !404)
!436 = !DILocation(line: 499, column: 5, scope: !404)
!437 = !DILocation(line: 501, column: 9, scope: !438)
!438 = distinct !DILexicalBlock(scope: !404, file: !3, line: 501, column: 9)
!439 = !DILocation(line: 501, column: 9, scope: !404)
!440 = !DILocation(line: 503, column: 16, scope: !441)
!441 = distinct !DILexicalBlock(scope: !442, file: !3, line: 503, column: 9)
!442 = distinct !DILexicalBlock(scope: !438, file: !3, line: 502, column: 5)
!443 = !DILocation(line: 503, column: 14, scope: !441)
!444 = !DILocation(line: 503, column: 21, scope: !445)
!445 = distinct !DILexicalBlock(scope: !441, file: !3, line: 503, column: 9)
!446 = !DILocation(line: 503, column: 23, scope: !445)
!447 = !DILocation(line: 503, column: 9, scope: !441)
!448 = !DILocation(line: 508, column: 33, scope: !449)
!449 = distinct !DILexicalBlock(scope: !445, file: !3, line: 504, column: 9)
!450 = !DILocation(line: 508, column: 37, scope: !449)
!451 = !DILocation(line: 508, column: 42, scope: !449)
!452 = !DILocation(line: 508, column: 45, scope: !449)
!453 = !DILocation(line: 508, column: 23, scope: !449)
!454 = !DILocation(line: 508, column: 13, scope: !449)
!455 = !DILocation(line: 508, column: 21, scope: !449)
!456 = !DILocation(line: 509, column: 33, scope: !449)
!457 = !DILocation(line: 509, column: 37, scope: !449)
!458 = !DILocation(line: 509, column: 42, scope: !449)
!459 = !DILocation(line: 509, column: 45, scope: !449)
!460 = !DILocation(line: 509, column: 23, scope: !449)
!461 = !DILocation(line: 509, column: 13, scope: !449)
!462 = !DILocation(line: 509, column: 21, scope: !449)
!463 = !DILocation(line: 510, column: 33, scope: !449)
!464 = !DILocation(line: 510, column: 37, scope: !449)
!465 = !DILocation(line: 510, column: 42, scope: !449)
!466 = !DILocation(line: 510, column: 45, scope: !449)
!467 = !DILocation(line: 510, column: 23, scope: !449)
!468 = !DILocation(line: 510, column: 13, scope: !449)
!469 = !DILocation(line: 510, column: 21, scope: !449)
!470 = !DILocation(line: 511, column: 32, scope: !449)
!471 = !DILocation(line: 511, column: 36, scope: !449)
!472 = !DILocation(line: 511, column: 41, scope: !449)
!473 = !DILocation(line: 511, column: 23, scope: !449)
!474 = !DILocation(line: 511, column: 13, scope: !449)
!475 = !DILocation(line: 511, column: 21, scope: !449)
!476 = !DILocation(line: 513, column: 18, scope: !449)
!477 = !DILocation(line: 503, column: 45, scope: !445)
!478 = !DILocation(line: 503, column: 9, scope: !445)
!479 = distinct !{!479, !447, !480, !201}
!480 = !DILocation(line: 514, column: 9, scope: !441)
!481 = !DILocation(line: 516, column: 1, scope: !404)
!482 = distinct !DISubprogram(name: "_byteswap64", scope: !3, file: !3, line: 102, type: !483, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!483 = !DISubroutineType(types: !484)
!484 = !{!16, !16}
!485 = !DILocalVariable(name: "x", arg: 1, scope: !482, file: !3, line: 102, type: !16)
!486 = !DILocation(line: 102, column: 45, scope: !482)
!487 = !DILocalVariable(name: "a", scope: !482, file: !3, line: 104, type: !13)
!488 = !DILocation(line: 104, column: 14, scope: !482)
!489 = !DILocation(line: 104, column: 18, scope: !482)
!490 = !DILocation(line: 104, column: 20, scope: !482)
!491 = !DILocalVariable(name: "b", scope: !482, file: !3, line: 105, type: !13)
!492 = !DILocation(line: 105, column: 14, scope: !482)
!493 = !DILocation(line: 105, column: 28, scope: !482)
!494 = !DILocation(line: 105, column: 18, scope: !482)
!495 = !DILocation(line: 106, column: 23, scope: !482)
!496 = !DILocation(line: 106, column: 35, scope: !482)
!497 = !DILocation(line: 106, column: 54, scope: !482)
!498 = !DILocation(line: 106, column: 42, scope: !482)
!499 = !DILocation(line: 106, column: 5, scope: !482)
!500 = distinct !DISubprogram(name: "print_hash", scope: !30, file: !30, line: 11, type: !501, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !29, retainedNodes: !4)
!501 = !DISubroutineType(types: !502)
!502 = !{null, !407}
!503 = !DILocalVariable(name: "hash", arg: 1, scope: !500, file: !30, line: 11, type: !407)
!504 = !DILocation(line: 11, column: 26, scope: !500)
!505 = !DILocalVariable(name: "i", scope: !506, file: !30, line: 12, type: !48)
!506 = distinct !DILexicalBlock(scope: !500, file: !30, line: 12, column: 5)
!507 = !DILocation(line: 12, column: 14, scope: !506)
!508 = !DILocation(line: 12, column: 10, scope: !506)
!509 = !DILocation(line: 12, column: 21, scope: !510)
!510 = distinct !DILexicalBlock(scope: !506, file: !30, line: 12, column: 5)
!511 = !DILocation(line: 12, column: 23, scope: !510)
!512 = !DILocation(line: 12, column: 5, scope: !506)
!513 = !DILocation(line: 13, column: 22, scope: !514)
!514 = distinct !DILexicalBlock(scope: !510, file: !30, line: 12, column: 44)
!515 = !DILocation(line: 13, column: 27, scope: !514)
!516 = !DILocation(line: 13, column: 9, scope: !514)
!517 = !DILocation(line: 12, column: 40, scope: !510)
!518 = !DILocation(line: 12, column: 5, scope: !510)
!519 = distinct !{!519, !512, !520, !201}
!520 = !DILocation(line: 14, column: 5, scope: !506)
!521 = !DILocation(line: 15, column: 1, scope: !500)
!522 = distinct !DISubprogram(name: "benchmark_main", scope: !30, file: !30, line: 18, type: !43, scopeLine: 18, spFlags: DISPFlagDefinition, unit: !29, retainedNodes: !4)
!523 = !DILocalVariable(name: "ctx", scope: !522, file: !30, line: 20, type: !524)
!524 = !DIDerivedType(tag: DW_TAG_typedef, name: "SHA256_CTX", file: !525, line: 54, baseType: !526)
!525 = !DIFile(filename: "./sha256.h", directory: "/home/klee/project")
!526 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_SHA256Context", file: !525, line: 39, size: 896, elements: !527)
!527 = !{!528, !529, !530, !531}
!528 = !DIDerivedType(tag: DW_TAG_member, name: "totalLength", scope: !526, file: !525, line: 41, baseType: !16, size: 64)
!529 = !DIDerivedType(tag: DW_TAG_member, name: "hash", scope: !526, file: !525, line: 42, baseType: !78, size: 256, offset: 64)
!530 = !DIDerivedType(tag: DW_TAG_member, name: "bufferLength", scope: !526, file: !525, line: 43, baseType: !13, size: 32, offset: 320)
!531 = !DIDerivedType(tag: DW_TAG_member, name: "buffer", scope: !526, file: !525, line: 48, baseType: !532, size: 512, offset: 352)
!532 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !526, file: !525, line: 44, size: 512, elements: !533)
!533 = !{!534, !535}
!534 = !DIDerivedType(tag: DW_TAG_member, name: "words", scope: !532, file: !525, line: 46, baseType: !86, size: 512)
!535 = !DIDerivedType(tag: DW_TAG_member, name: "bytes", scope: !532, file: !525, line: 47, baseType: !90, size: 512)
!536 = !DILocation(line: 20, column: 16, scope: !522)
!537 = !DILocalVariable(name: "hash", scope: !522, file: !30, line: 21, type: !538)
!538 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 256, elements: !539)
!539 = !{!540}
!540 = !DISubrange(count: 32)
!541 = !DILocation(line: 21, column: 13, scope: !522)
!542 = !DILocalVariable(name: "data", scope: !522, file: !30, line: 22, type: !543)
!543 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 2048, elements: !544)
!544 = !{!545}
!545 = !DISubrange(count: 256)
!546 = !DILocation(line: 22, column: 19, scope: !522)
!547 = !DILocalVariable(name: "i", scope: !548, file: !30, line: 24, type: !48)
!548 = distinct !DILexicalBlock(scope: !522, file: !30, line: 24, column: 5)
!549 = !DILocation(line: 24, column: 14, scope: !548)
!550 = !DILocation(line: 24, column: 10, scope: !548)
!551 = !DILocation(line: 24, column: 21, scope: !552)
!552 = distinct !DILexicalBlock(scope: !548, file: !30, line: 24, column: 5)
!553 = !DILocation(line: 24, column: 23, scope: !552)
!554 = !DILocation(line: 24, column: 5, scope: !548)
!555 = !DILocalVariable(name: "c", scope: !556, file: !30, line: 25, type: !48)
!556 = distinct !DILexicalBlock(scope: !552, file: !30, line: 24, column: 35)
!557 = !DILocation(line: 25, column: 13, scope: !556)
!558 = !DILocation(line: 25, column: 17, scope: !556)
!559 = !DILocation(line: 26, column: 34, scope: !556)
!560 = !DILocation(line: 26, column: 19, scope: !556)
!561 = !DILocation(line: 26, column: 14, scope: !556)
!562 = !DILocation(line: 26, column: 9, scope: !556)
!563 = !DILocation(line: 26, column: 17, scope: !556)
!564 = !DILocation(line: 24, column: 30, scope: !552)
!565 = !DILocation(line: 24, column: 5, scope: !552)
!566 = distinct !{!566, !554, !567, !201}
!567 = !DILocation(line: 27, column: 5, scope: !548)
!568 = !DILocation(line: 29, column: 5, scope: !522)
!569 = !DILocation(line: 30, column: 17, scope: !522)
!570 = !DILocation(line: 30, column: 6, scope: !522)
!571 = !DILocation(line: 31, column: 25, scope: !522)
!572 = !DILocation(line: 31, column: 5, scope: !522)
!573 = !DILocation(line: 32, column: 17, scope: !522)
!574 = !DILocation(line: 32, column: 6, scope: !522)
!575 = !DILocation(line: 33, column: 24, scope: !522)
!576 = !DILocation(line: 33, column: 5, scope: !522)
!577 = !DILocation(line: 35, column: 16, scope: !522)
!578 = !DILocation(line: 35, column: 5, scope: !522)
!579 = !DILocation(line: 37, column: 5, scope: !522)
!580 = distinct !DISubprogram(name: "memcpy", scope: !581, file: !581, line: 12, type: !582, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !32, retainedNodes: !4)
!581 = !DIFile(filename: "klee_src/runtime/Freestanding/memcpy.c", directory: "/tmp")
!582 = !DISubroutineType(types: !583)
!583 = !{!584, !584, !127, !585}
!584 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!585 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !586, line: 46, baseType: !18)
!586 = !DIFile(filename: "llvm-130-install_O_D_A/lib/clang/13.0.1/include/stddef.h", directory: "/tmp")
!587 = !DILocalVariable(name: "destaddr", arg: 1, scope: !580, file: !581, line: 12, type: !584)
!588 = !DILocation(line: 12, column: 20, scope: !580)
!589 = !DILocalVariable(name: "srcaddr", arg: 2, scope: !580, file: !581, line: 12, type: !127)
!590 = !DILocation(line: 12, column: 42, scope: !580)
!591 = !DILocalVariable(name: "len", arg: 3, scope: !580, file: !581, line: 12, type: !585)
!592 = !DILocation(line: 12, column: 58, scope: !580)
!593 = !DILocalVariable(name: "dest", scope: !580, file: !581, line: 13, type: !594)
!594 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !391, size: 64)
!595 = !DILocation(line: 13, column: 9, scope: !580)
!596 = !DILocation(line: 13, column: 16, scope: !580)
!597 = !DILocalVariable(name: "src", scope: !580, file: !581, line: 14, type: !598)
!598 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !599, size: 64)
!599 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !391)
!600 = !DILocation(line: 14, column: 15, scope: !580)
!601 = !DILocation(line: 14, column: 21, scope: !580)
!602 = !DILocation(line: 16, column: 3, scope: !580)
!603 = !DILocation(line: 16, column: 13, scope: !580)
!604 = !DILocation(line: 16, column: 16, scope: !580)
!605 = !DILocation(line: 17, column: 19, scope: !580)
!606 = !DILocation(line: 17, column: 15, scope: !580)
!607 = !DILocation(line: 17, column: 10, scope: !580)
!608 = !DILocation(line: 17, column: 13, scope: !580)
!609 = distinct !{!609, !602, !605, !201}
!610 = !DILocation(line: 18, column: 10, scope: !580)
!611 = !DILocation(line: 18, column: 3, scope: !580)
!612 = distinct !DISubprogram(name: "memset", scope: !613, file: !613, line: 12, type: !614, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !34, retainedNodes: !4)
!613 = !DIFile(filename: "klee_src/runtime/Freestanding/memset.c", directory: "/tmp")
!614 = !DISubroutineType(types: !615)
!615 = !{!584, !584, !48, !585}
!616 = !DILocalVariable(name: "dst", arg: 1, scope: !612, file: !613, line: 12, type: !584)
!617 = !DILocation(line: 12, column: 20, scope: !612)
!618 = !DILocalVariable(name: "s", arg: 2, scope: !612, file: !613, line: 12, type: !48)
!619 = !DILocation(line: 12, column: 29, scope: !612)
!620 = !DILocalVariable(name: "count", arg: 3, scope: !612, file: !613, line: 12, type: !585)
!621 = !DILocation(line: 12, column: 39, scope: !612)
!622 = !DILocalVariable(name: "a", scope: !612, file: !613, line: 13, type: !594)
!623 = !DILocation(line: 13, column: 9, scope: !612)
!624 = !DILocation(line: 13, column: 13, scope: !612)
!625 = !DILocation(line: 14, column: 3, scope: !612)
!626 = !DILocation(line: 14, column: 15, scope: !612)
!627 = !DILocation(line: 14, column: 18, scope: !612)
!628 = !DILocation(line: 15, column: 12, scope: !612)
!629 = !DILocation(line: 15, column: 7, scope: !612)
!630 = !DILocation(line: 15, column: 10, scope: !612)
!631 = distinct !{!631, !625, !628, !201}
!632 = !DILocation(line: 16, column: 10, scope: !612)
!633 = !DILocation(line: 16, column: 3, scope: !612)
