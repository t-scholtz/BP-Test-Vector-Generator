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
@__const.benchmark_main.key = private unnamed_addr constant [4 x i32] [i32 123, i32 456, i32 789, i32 1011], align 16

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @getchar_uart() #0 !dbg !41 {
entry:
  %a = alloca i32, align 4
  call void @llvm.dbg.declare(metadata i32* %a, metadata !48, metadata !DIExpression()), !dbg !49
  %0 = bitcast i32* %a to i8*, !dbg !50
  call void @klee_make_symbolic(i8* %0, i64 4, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str, i64 0, i64 0)), !dbg !51
  %1 = load i32, i32* %a, align 4, !dbg !52
  ret i32 %1, !dbg !53
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local void @klee_make_symbolic(i8*, i64, i8*) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @putchar_uart(i32 %value) #0 !dbg !54 {
entry:
  %value.addr = alloca i32, align 4
  store i32 %value, i32* %value.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %value.addr, metadata !57, metadata !DIExpression()), !dbg !58
  %0 = load i32, i32* %value.addr, align 4, !dbg !59
  call void (i8*, ...) @klee_print_expr(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @.str.1, i64 0, i64 0), i32 %0), !dbg !60
  ret void, !dbg !61
}

declare dso_local void @klee_print_expr(i8*, ...) #2

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !62 {
entry:
  %call = call i32 bitcast (void ()* @benchmark_main to i32 ()*)(), !dbg !65
  ret i32 0, !dbg !66
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @sha256_init(%struct._SHA256Context* %sc) #0 !dbg !67 {
entry:
  %sc.addr = alloca %struct._SHA256Context*, align 8
  store %struct._SHA256Context* %sc, %struct._SHA256Context** %sc.addr, align 8
  call void @llvm.dbg.declare(metadata %struct._SHA256Context** %sc.addr, metadata !90, metadata !DIExpression()), !dbg !91
  %0 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !92
  %totalLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %0, i32 0, i32 0, !dbg !93
  store i64 0, i64* %totalLength, align 8, !dbg !94
  %1 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !95
  %hash = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %1, i32 0, i32 1, !dbg !96
  %arrayidx = getelementptr inbounds [8 x i32], [8 x i32]* %hash, i64 0, i64 0, !dbg !95
  store i32 1779033703, i32* %arrayidx, align 8, !dbg !97
  %2 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !98
  %hash1 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %2, i32 0, i32 1, !dbg !99
  %arrayidx2 = getelementptr inbounds [8 x i32], [8 x i32]* %hash1, i64 0, i64 1, !dbg !98
  store i32 -1150833019, i32* %arrayidx2, align 4, !dbg !100
  %3 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !101
  %hash3 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %3, i32 0, i32 1, !dbg !102
  %arrayidx4 = getelementptr inbounds [8 x i32], [8 x i32]* %hash3, i64 0, i64 2, !dbg !101
  store i32 1013904242, i32* %arrayidx4, align 8, !dbg !103
  %4 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !104
  %hash5 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %4, i32 0, i32 1, !dbg !105
  %arrayidx6 = getelementptr inbounds [8 x i32], [8 x i32]* %hash5, i64 0, i64 3, !dbg !104
  store i32 -1521486534, i32* %arrayidx6, align 4, !dbg !106
  %5 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !107
  %hash7 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %5, i32 0, i32 1, !dbg !108
  %arrayidx8 = getelementptr inbounds [8 x i32], [8 x i32]* %hash7, i64 0, i64 4, !dbg !107
  store i32 1359893119, i32* %arrayidx8, align 8, !dbg !109
  %6 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !110
  %hash9 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %6, i32 0, i32 1, !dbg !111
  %arrayidx10 = getelementptr inbounds [8 x i32], [8 x i32]* %hash9, i64 0, i64 5, !dbg !110
  store i32 -1694144372, i32* %arrayidx10, align 4, !dbg !112
  %7 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !113
  %hash11 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %7, i32 0, i32 1, !dbg !114
  %arrayidx12 = getelementptr inbounds [8 x i32], [8 x i32]* %hash11, i64 0, i64 6, !dbg !113
  store i32 528734635, i32* %arrayidx12, align 8, !dbg !115
  %8 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !116
  %hash13 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %8, i32 0, i32 1, !dbg !117
  %arrayidx14 = getelementptr inbounds [8 x i32], [8 x i32]* %hash13, i64 0, i64 7, !dbg !116
  store i32 1541459225, i32* %arrayidx14, align 4, !dbg !118
  %9 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !119
  %bufferLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %9, i32 0, i32 2, !dbg !120
  store i32 0, i32* %bufferLength, align 8, !dbg !121
  ret void, !dbg !122
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @sha256_update(%struct._SHA256Context* %sc, i8* %vdata, i32 %len) #0 !dbg !123 {
entry:
  %sc.addr = alloca %struct._SHA256Context*, align 8
  %vdata.addr = alloca i8*, align 8
  %len.addr = alloca i32, align 4
  %data = alloca i8*, align 8
  %bufferBytesLeft = alloca i32, align 4
  %bytesToCopy = alloca i32, align 4
  %needBurn = alloca i32, align 4
  store %struct._SHA256Context* %sc, %struct._SHA256Context** %sc.addr, align 8
  call void @llvm.dbg.declare(metadata %struct._SHA256Context** %sc.addr, metadata !128, metadata !DIExpression()), !dbg !129
  store i8* %vdata, i8** %vdata.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %vdata.addr, metadata !130, metadata !DIExpression()), !dbg !131
  store i32 %len, i32* %len.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %len.addr, metadata !132, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.declare(metadata i8** %data, metadata !134, metadata !DIExpression()), !dbg !135
  %0 = load i8*, i8** %vdata.addr, align 8, !dbg !136
  store i8* %0, i8** %data, align 8, !dbg !135
  call void @llvm.dbg.declare(metadata i32* %bufferBytesLeft, metadata !137, metadata !DIExpression()), !dbg !138
  call void @llvm.dbg.declare(metadata i32* %bytesToCopy, metadata !139, metadata !DIExpression()), !dbg !140
  call void @llvm.dbg.declare(metadata i32* %needBurn, metadata !141, metadata !DIExpression()), !dbg !142
  store i32 0, i32* %needBurn, align 4, !dbg !142
  br label %while.cond, !dbg !143

while.cond:                                       ; preds = %if.end16, %entry
  %1 = load i32, i32* %len.addr, align 4, !dbg !144
  %tobool = icmp ne i32 %1, 0, !dbg !143
  br i1 %tobool, label %while.body, label %while.end, !dbg !143

while.body:                                       ; preds = %while.cond
  %2 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !145
  %bufferLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %2, i32 0, i32 2, !dbg !147
  %3 = load i32, i32* %bufferLength, align 8, !dbg !147
  %conv = zext i32 %3 to i64, !dbg !145
  %sub = sub nsw i64 64, %conv, !dbg !148
  %conv1 = trunc i64 %sub to i32, !dbg !149
  store i32 %conv1, i32* %bufferBytesLeft, align 4, !dbg !150
  %4 = load i32, i32* %bufferBytesLeft, align 4, !dbg !151
  store i32 %4, i32* %bytesToCopy, align 4, !dbg !152
  %5 = load i32, i32* %bytesToCopy, align 4, !dbg !153
  %6 = load i32, i32* %len.addr, align 4, !dbg !155
  %cmp = icmp ugt i32 %5, %6, !dbg !156
  br i1 %cmp, label %if.then, label %if.end, !dbg !157

if.then:                                          ; preds = %while.body
  %7 = load i32, i32* %len.addr, align 4, !dbg !158
  store i32 %7, i32* %bytesToCopy, align 4, !dbg !159
  br label %if.end, !dbg !160

if.end:                                           ; preds = %if.then, %while.body
  %8 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !161
  %buffer = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %8, i32 0, i32 3, !dbg !162
  %bytes = bitcast %union.anon* %buffer to [64 x i8]*, !dbg !163
  %9 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !164
  %bufferLength3 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %9, i32 0, i32 2, !dbg !165
  %10 = load i32, i32* %bufferLength3, align 8, !dbg !165
  %idxprom = zext i32 %10 to i64, !dbg !161
  %arrayidx = getelementptr inbounds [64 x i8], [64 x i8]* %bytes, i64 0, i64 %idxprom, !dbg !161
  %11 = load i8*, i8** %data, align 8, !dbg !166
  %12 = load i32, i32* %bytesToCopy, align 4, !dbg !167
  %conv4 = zext i32 %12 to i64, !dbg !167
  %13 = call i8* @memcpy(i8* %arrayidx, i8* %11, i64 %conv4), !dbg !168
  %14 = load i32, i32* %bytesToCopy, align 4, !dbg !169
  %conv5 = zext i32 %14 to i64, !dbg !169
  %mul = mul nsw i64 %conv5, 8, !dbg !170
  %15 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !171
  %totalLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %15, i32 0, i32 0, !dbg !172
  %16 = load i64, i64* %totalLength, align 8, !dbg !173
  %add = add i64 %16, %mul, !dbg !173
  store i64 %add, i64* %totalLength, align 8, !dbg !173
  %17 = load i32, i32* %bytesToCopy, align 4, !dbg !174
  %18 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !175
  %bufferLength6 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %18, i32 0, i32 2, !dbg !176
  %19 = load i32, i32* %bufferLength6, align 8, !dbg !177
  %add7 = add i32 %19, %17, !dbg !177
  store i32 %add7, i32* %bufferLength6, align 8, !dbg !177
  %20 = load i32, i32* %bytesToCopy, align 4, !dbg !178
  %21 = load i8*, i8** %data, align 8, !dbg !179
  %idx.ext = zext i32 %20 to i64, !dbg !179
  %add.ptr = getelementptr inbounds i8, i8* %21, i64 %idx.ext, !dbg !179
  store i8* %add.ptr, i8** %data, align 8, !dbg !179
  %22 = load i32, i32* %bytesToCopy, align 4, !dbg !180
  %23 = load i32, i32* %len.addr, align 4, !dbg !181
  %sub8 = sub i32 %23, %22, !dbg !181
  store i32 %sub8, i32* %len.addr, align 4, !dbg !181
  %24 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !182
  %bufferLength9 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %24, i32 0, i32 2, !dbg !184
  %25 = load i32, i32* %bufferLength9, align 8, !dbg !184
  %conv10 = zext i32 %25 to i64, !dbg !182
  %cmp11 = icmp eq i64 %conv10, 64, !dbg !185
  br i1 %cmp11, label %if.then13, label %if.end16, !dbg !186

if.then13:                                        ; preds = %if.end
  %26 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !187
  %27 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !189
  %buffer14 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %27, i32 0, i32 3, !dbg !190
  %words = bitcast %union.anon* %buffer14 to [16 x i32]*, !dbg !191
  %arraydecay = getelementptr inbounds [16 x i32], [16 x i32]* %words, i64 0, i64 0, !dbg !189
  call void @SHA256Guts(%struct._SHA256Context* %26, i32* %arraydecay), !dbg !192
  store i32 1, i32* %needBurn, align 4, !dbg !193
  %28 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !194
  %bufferLength15 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %28, i32 0, i32 2, !dbg !195
  store i32 0, i32* %bufferLength15, align 8, !dbg !196
  br label %if.end16, !dbg !197

if.end16:                                         ; preds = %if.then13, %if.end
  br label %while.cond, !dbg !143, !llvm.loop !198

while.end:                                        ; preds = %while.cond
  %29 = load i32, i32* %needBurn, align 4, !dbg !201
  %tobool17 = icmp ne i32 %29, 0, !dbg !201
  br i1 %tobool17, label %if.then18, label %if.end19, !dbg !203

if.then18:                                        ; preds = %while.end
  call void @burnStack(i32 348), !dbg !204
  br label %if.end19, !dbg !204

if.end19:                                         ; preds = %if.then18, %while.end
  ret void, !dbg !205
}

; Function Attrs: argmemonly nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i64, i1 immarg) #3

; Function Attrs: noinline nounwind uwtable
define internal void @SHA256Guts(%struct._SHA256Context* %sc, i32* %cbuf) #0 !dbg !206 {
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
  call void @llvm.dbg.declare(metadata %struct._SHA256Context** %sc.addr, metadata !210, metadata !DIExpression()), !dbg !211
  store i32* %cbuf, i32** %cbuf.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %cbuf.addr, metadata !212, metadata !DIExpression()), !dbg !213
  call void @llvm.dbg.declare(metadata [64 x i32]* %buf, metadata !214, metadata !DIExpression()), !dbg !216
  call void @llvm.dbg.declare(metadata i32** %W, metadata !217, metadata !DIExpression()), !dbg !219
  call void @llvm.dbg.declare(metadata i32** %W2, metadata !220, metadata !DIExpression()), !dbg !221
  call void @llvm.dbg.declare(metadata i32** %W7, metadata !222, metadata !DIExpression()), !dbg !223
  call void @llvm.dbg.declare(metadata i32** %W15, metadata !224, metadata !DIExpression()), !dbg !225
  call void @llvm.dbg.declare(metadata i32** %W16, metadata !226, metadata !DIExpression()), !dbg !227
  call void @llvm.dbg.declare(metadata i32* %a, metadata !228, metadata !DIExpression()), !dbg !229
  call void @llvm.dbg.declare(metadata i32* %b, metadata !230, metadata !DIExpression()), !dbg !231
  call void @llvm.dbg.declare(metadata i32* %c, metadata !232, metadata !DIExpression()), !dbg !233
  call void @llvm.dbg.declare(metadata i32* %d, metadata !234, metadata !DIExpression()), !dbg !235
  call void @llvm.dbg.declare(metadata i32* %e, metadata !236, metadata !DIExpression()), !dbg !237
  call void @llvm.dbg.declare(metadata i32* %f, metadata !238, metadata !DIExpression()), !dbg !239
  call void @llvm.dbg.declare(metadata i32* %g, metadata !240, metadata !DIExpression()), !dbg !241
  call void @llvm.dbg.declare(metadata i32* %h, metadata !242, metadata !DIExpression()), !dbg !243
  call void @llvm.dbg.declare(metadata i32* %t1, metadata !244, metadata !DIExpression()), !dbg !245
  call void @llvm.dbg.declare(metadata i32* %t2, metadata !246, metadata !DIExpression()), !dbg !247
  call void @llvm.dbg.declare(metadata i32** %Kp, metadata !248, metadata !DIExpression()), !dbg !249
  call void @llvm.dbg.declare(metadata i32* %i, metadata !250, metadata !DIExpression()), !dbg !251
  %arraydecay = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 0, !dbg !252
  store i32* %arraydecay, i32** %W, align 8, !dbg !253
  store i32 15, i32* %i, align 4, !dbg !254
  br label %for.cond, !dbg !256

for.cond:                                         ; preds = %for.body, %entry
  %0 = load i32, i32* %i, align 4, !dbg !257
  %cmp = icmp sge i32 %0, 0, !dbg !259
  br i1 %cmp, label %for.body, label %for.end, !dbg !260

for.body:                                         ; preds = %for.cond
  %1 = load i32*, i32** %cbuf.addr, align 8, !dbg !261
  %2 = load i32, i32* %1, align 4, !dbg !261
  %shr = lshr i32 %2, 8, !dbg !261
  %3 = load i32*, i32** %cbuf.addr, align 8, !dbg !261
  %4 = load i32, i32* %3, align 4, !dbg !261
  %shl = shl i32 %4, 24, !dbg !261
  %or = or i32 %shr, %shl, !dbg !261
  %conv = zext i32 %or to i64, !dbg !261
  %and = and i64 %conv, 4278255360, !dbg !261
  %5 = load i32*, i32** %cbuf.addr, align 8, !dbg !261
  %6 = load i32, i32* %5, align 4, !dbg !261
  %shl1 = shl i32 %6, 8, !dbg !261
  %7 = load i32*, i32** %cbuf.addr, align 8, !dbg !261
  %8 = load i32, i32* %7, align 4, !dbg !261
  %shr2 = lshr i32 %8, 24, !dbg !261
  %or3 = or i32 %shl1, %shr2, !dbg !261
  %conv4 = zext i32 %or3 to i64, !dbg !261
  %and5 = and i64 %conv4, 16711935, !dbg !261
  %or6 = or i64 %and, %and5, !dbg !261
  %conv7 = trunc i64 %or6 to i32, !dbg !261
  %9 = load i32*, i32** %W, align 8, !dbg !263
  %incdec.ptr = getelementptr inbounds i32, i32* %9, i32 1, !dbg !263
  store i32* %incdec.ptr, i32** %W, align 8, !dbg !263
  store i32 %conv7, i32* %9, align 4, !dbg !264
  %10 = load i32*, i32** %cbuf.addr, align 8, !dbg !265
  %incdec.ptr8 = getelementptr inbounds i32, i32* %10, i32 1, !dbg !265
  store i32* %incdec.ptr8, i32** %cbuf.addr, align 8, !dbg !265
  %11 = load i32, i32* %i, align 4, !dbg !266
  %dec = add nsw i32 %11, -1, !dbg !266
  store i32 %dec, i32* %i, align 4, !dbg !266
  br label %for.cond, !dbg !267, !llvm.loop !268

for.end:                                          ; preds = %for.cond
  %arrayidx = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 0, !dbg !270
  store i32* %arrayidx, i32** %W16, align 8, !dbg !271
  %arrayidx9 = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 1, !dbg !272
  store i32* %arrayidx9, i32** %W15, align 8, !dbg !273
  %arrayidx10 = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 9, !dbg !274
  store i32* %arrayidx10, i32** %W7, align 8, !dbg !275
  %arrayidx11 = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 14, !dbg !276
  store i32* %arrayidx11, i32** %W2, align 8, !dbg !277
  store i32 47, i32* %i, align 4, !dbg !278
  br label %for.cond12, !dbg !280

for.cond12:                                       ; preds = %for.body15, %for.end
  %12 = load i32, i32* %i, align 4, !dbg !281
  %cmp13 = icmp sge i32 %12, 0, !dbg !283
  br i1 %cmp13, label %for.body15, label %for.end42, !dbg !284

for.body15:                                       ; preds = %for.cond12
  %13 = load i32*, i32** %W2, align 8, !dbg !285
  %14 = load i32, i32* %13, align 4, !dbg !285
  %shr16 = lshr i32 %14, 17, !dbg !285
  %15 = load i32*, i32** %W2, align 8, !dbg !285
  %16 = load i32, i32* %15, align 4, !dbg !285
  %shl17 = shl i32 %16, 15, !dbg !285
  %or18 = or i32 %shr16, %shl17, !dbg !285
  %17 = load i32*, i32** %W2, align 8, !dbg !285
  %18 = load i32, i32* %17, align 4, !dbg !285
  %shr19 = lshr i32 %18, 19, !dbg !285
  %19 = load i32*, i32** %W2, align 8, !dbg !285
  %20 = load i32, i32* %19, align 4, !dbg !285
  %shl20 = shl i32 %20, 13, !dbg !285
  %or21 = or i32 %shr19, %shl20, !dbg !285
  %xor = xor i32 %or18, %or21, !dbg !285
  %21 = load i32*, i32** %W2, align 8, !dbg !285
  %22 = load i32, i32* %21, align 4, !dbg !285
  %shr22 = lshr i32 %22, 10, !dbg !285
  %xor23 = xor i32 %xor, %shr22, !dbg !285
  %23 = load i32*, i32** %W7, align 8, !dbg !287
  %incdec.ptr24 = getelementptr inbounds i32, i32* %23, i32 1, !dbg !287
  store i32* %incdec.ptr24, i32** %W7, align 8, !dbg !287
  %24 = load i32, i32* %23, align 4, !dbg !288
  %add = add i32 %xor23, %24, !dbg !289
  %25 = load i32*, i32** %W15, align 8, !dbg !290
  %26 = load i32, i32* %25, align 4, !dbg !290
  %shr25 = lshr i32 %26, 7, !dbg !290
  %27 = load i32*, i32** %W15, align 8, !dbg !290
  %28 = load i32, i32* %27, align 4, !dbg !290
  %shl26 = shl i32 %28, 25, !dbg !290
  %or27 = or i32 %shr25, %shl26, !dbg !290
  %29 = load i32*, i32** %W15, align 8, !dbg !290
  %30 = load i32, i32* %29, align 4, !dbg !290
  %shr28 = lshr i32 %30, 18, !dbg !290
  %31 = load i32*, i32** %W15, align 8, !dbg !290
  %32 = load i32, i32* %31, align 4, !dbg !290
  %shl29 = shl i32 %32, 14, !dbg !290
  %or30 = or i32 %shr28, %shl29, !dbg !290
  %xor31 = xor i32 %or27, %or30, !dbg !290
  %33 = load i32*, i32** %W15, align 8, !dbg !290
  %34 = load i32, i32* %33, align 4, !dbg !290
  %shr32 = lshr i32 %34, 3, !dbg !290
  %xor33 = xor i32 %xor31, %shr32, !dbg !290
  %add34 = add i32 %add, %xor33, !dbg !291
  %35 = load i32*, i32** %W16, align 8, !dbg !292
  %incdec.ptr35 = getelementptr inbounds i32, i32* %35, i32 1, !dbg !292
  store i32* %incdec.ptr35, i32** %W16, align 8, !dbg !292
  %36 = load i32, i32* %35, align 4, !dbg !293
  %add36 = add i32 %add34, %36, !dbg !294
  %37 = load i32*, i32** %W, align 8, !dbg !295
  %incdec.ptr37 = getelementptr inbounds i32, i32* %37, i32 1, !dbg !295
  store i32* %incdec.ptr37, i32** %W, align 8, !dbg !295
  store i32 %add36, i32* %37, align 4, !dbg !296
  %38 = load i32*, i32** %W2, align 8, !dbg !297
  %incdec.ptr38 = getelementptr inbounds i32, i32* %38, i32 1, !dbg !297
  store i32* %incdec.ptr38, i32** %W2, align 8, !dbg !297
  %39 = load i32*, i32** %W15, align 8, !dbg !298
  %incdec.ptr39 = getelementptr inbounds i32, i32* %39, i32 1, !dbg !298
  store i32* %incdec.ptr39, i32** %W15, align 8, !dbg !298
  %40 = load i32, i32* %i, align 4, !dbg !299
  %dec41 = add nsw i32 %40, -1, !dbg !299
  store i32 %dec41, i32* %i, align 4, !dbg !299
  br label %for.cond12, !dbg !300, !llvm.loop !301

for.end42:                                        ; preds = %for.cond12
  %41 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !303
  %hash = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %41, i32 0, i32 1, !dbg !304
  %arrayidx43 = getelementptr inbounds [8 x i32], [8 x i32]* %hash, i64 0, i64 0, !dbg !303
  %42 = load i32, i32* %arrayidx43, align 8, !dbg !303
  store i32 %42, i32* %a, align 4, !dbg !305
  %43 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !306
  %hash44 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %43, i32 0, i32 1, !dbg !307
  %arrayidx45 = getelementptr inbounds [8 x i32], [8 x i32]* %hash44, i64 0, i64 1, !dbg !306
  %44 = load i32, i32* %arrayidx45, align 4, !dbg !306
  store i32 %44, i32* %b, align 4, !dbg !308
  %45 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !309
  %hash46 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %45, i32 0, i32 1, !dbg !310
  %arrayidx47 = getelementptr inbounds [8 x i32], [8 x i32]* %hash46, i64 0, i64 2, !dbg !309
  %46 = load i32, i32* %arrayidx47, align 8, !dbg !309
  store i32 %46, i32* %c, align 4, !dbg !311
  %47 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !312
  %hash48 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %47, i32 0, i32 1, !dbg !313
  %arrayidx49 = getelementptr inbounds [8 x i32], [8 x i32]* %hash48, i64 0, i64 3, !dbg !312
  %48 = load i32, i32* %arrayidx49, align 4, !dbg !312
  store i32 %48, i32* %d, align 4, !dbg !314
  %49 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !315
  %hash50 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %49, i32 0, i32 1, !dbg !316
  %arrayidx51 = getelementptr inbounds [8 x i32], [8 x i32]* %hash50, i64 0, i64 4, !dbg !315
  %50 = load i32, i32* %arrayidx51, align 8, !dbg !315
  store i32 %50, i32* %e, align 4, !dbg !317
  %51 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !318
  %hash52 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %51, i32 0, i32 1, !dbg !319
  %arrayidx53 = getelementptr inbounds [8 x i32], [8 x i32]* %hash52, i64 0, i64 5, !dbg !318
  %52 = load i32, i32* %arrayidx53, align 4, !dbg !318
  store i32 %52, i32* %f, align 4, !dbg !320
  %53 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !321
  %hash54 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %53, i32 0, i32 1, !dbg !322
  %arrayidx55 = getelementptr inbounds [8 x i32], [8 x i32]* %hash54, i64 0, i64 6, !dbg !321
  %54 = load i32, i32* %arrayidx55, align 8, !dbg !321
  store i32 %54, i32* %g, align 4, !dbg !323
  %55 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !324
  %hash56 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %55, i32 0, i32 1, !dbg !325
  %arrayidx57 = getelementptr inbounds [8 x i32], [8 x i32]* %hash56, i64 0, i64 7, !dbg !324
  %56 = load i32, i32* %arrayidx57, align 4, !dbg !324
  store i32 %56, i32* %h, align 4, !dbg !326
  store i32* getelementptr inbounds ([64 x i32], [64 x i32]* @K, i64 0, i64 0), i32** %Kp, align 8, !dbg !327
  %arraydecay58 = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 0, !dbg !328
  store i32* %arraydecay58, i32** %W, align 8, !dbg !329
  store i32 15, i32* %i, align 4, !dbg !330
  br label %for.cond59, !dbg !332

for.cond59:                                       ; preds = %for.body62, %for.end42
  %57 = load i32, i32* %i, align 4, !dbg !333
  %cmp60 = icmp sge i32 %57, 0, !dbg !335
  br i1 %cmp60, label %for.body62, label %for.end217, !dbg !336

for.body62:                                       ; preds = %for.cond59
  %58 = load i32, i32* %h, align 4, !dbg !337
  %59 = load i32, i32* %e, align 4, !dbg !337
  %shr63 = lshr i32 %59, 6, !dbg !337
  %60 = load i32, i32* %e, align 4, !dbg !337
  %shl64 = shl i32 %60, 26, !dbg !337
  %or65 = or i32 %shr63, %shl64, !dbg !337
  %61 = load i32, i32* %e, align 4, !dbg !337
  %shr66 = lshr i32 %61, 11, !dbg !337
  %62 = load i32, i32* %e, align 4, !dbg !337
  %shl67 = shl i32 %62, 21, !dbg !337
  %or68 = or i32 %shr66, %shl67, !dbg !337
  %xor69 = xor i32 %or65, %or68, !dbg !337
  %63 = load i32, i32* %e, align 4, !dbg !337
  %shr70 = lshr i32 %63, 25, !dbg !337
  %64 = load i32, i32* %e, align 4, !dbg !337
  %shl71 = shl i32 %64, 7, !dbg !337
  %or72 = or i32 %shr70, %shl71, !dbg !337
  %xor73 = xor i32 %xor69, %or72, !dbg !337
  %add74 = add i32 %58, %xor73, !dbg !337
  %65 = load i32, i32* %g, align 4, !dbg !337
  %66 = load i32, i32* %e, align 4, !dbg !337
  %67 = load i32, i32* %f, align 4, !dbg !337
  %68 = load i32, i32* %g, align 4, !dbg !337
  %xor75 = xor i32 %67, %68, !dbg !337
  %and76 = and i32 %66, %xor75, !dbg !337
  %xor77 = xor i32 %65, %and76, !dbg !337
  %add78 = add i32 %add74, %xor77, !dbg !337
  %69 = load i32*, i32** %Kp, align 8, !dbg !337
  %incdec.ptr79 = getelementptr inbounds i32, i32* %69, i32 1, !dbg !337
  store i32* %incdec.ptr79, i32** %Kp, align 8, !dbg !337
  %70 = load i32, i32* %69, align 4, !dbg !337
  %add80 = add i32 %add78, %70, !dbg !337
  %71 = load i32*, i32** %W, align 8, !dbg !337
  %incdec.ptr81 = getelementptr inbounds i32, i32* %71, i32 1, !dbg !337
  store i32* %incdec.ptr81, i32** %W, align 8, !dbg !337
  %72 = load i32, i32* %71, align 4, !dbg !337
  %add82 = add i32 %add80, %72, !dbg !337
  store i32 %add82, i32* %t1, align 4, !dbg !337
  %73 = load i32, i32* %a, align 4, !dbg !337
  %shr83 = lshr i32 %73, 2, !dbg !337
  %74 = load i32, i32* %a, align 4, !dbg !337
  %shl84 = shl i32 %74, 30, !dbg !337
  %or85 = or i32 %shr83, %shl84, !dbg !337
  %75 = load i32, i32* %a, align 4, !dbg !337
  %shr86 = lshr i32 %75, 13, !dbg !337
  %76 = load i32, i32* %a, align 4, !dbg !337
  %shl87 = shl i32 %76, 19, !dbg !337
  %or88 = or i32 %shr86, %shl87, !dbg !337
  %xor89 = xor i32 %or85, %or88, !dbg !337
  %77 = load i32, i32* %a, align 4, !dbg !337
  %shr90 = lshr i32 %77, 22, !dbg !337
  %78 = load i32, i32* %a, align 4, !dbg !337
  %shl91 = shl i32 %78, 10, !dbg !337
  %or92 = or i32 %shr90, %shl91, !dbg !337
  %xor93 = xor i32 %xor89, %or92, !dbg !337
  %79 = load i32, i32* %a, align 4, !dbg !337
  %80 = load i32, i32* %b, align 4, !dbg !337
  %81 = load i32, i32* %c, align 4, !dbg !337
  %or94 = or i32 %80, %81, !dbg !337
  %and95 = and i32 %79, %or94, !dbg !337
  %82 = load i32, i32* %b, align 4, !dbg !337
  %83 = load i32, i32* %c, align 4, !dbg !337
  %and96 = and i32 %82, %83, !dbg !337
  %or97 = or i32 %and95, %and96, !dbg !337
  %add98 = add i32 %xor93, %or97, !dbg !337
  store i32 %add98, i32* %t2, align 4, !dbg !337
  %84 = load i32, i32* %g, align 4, !dbg !337
  store i32 %84, i32* %h, align 4, !dbg !337
  %85 = load i32, i32* %f, align 4, !dbg !337
  store i32 %85, i32* %g, align 4, !dbg !337
  %86 = load i32, i32* %e, align 4, !dbg !337
  store i32 %86, i32* %f, align 4, !dbg !337
  %87 = load i32, i32* %d, align 4, !dbg !337
  %88 = load i32, i32* %t1, align 4, !dbg !337
  %add99 = add i32 %87, %88, !dbg !337
  store i32 %add99, i32* %e, align 4, !dbg !337
  %89 = load i32, i32* %c, align 4, !dbg !337
  store i32 %89, i32* %d, align 4, !dbg !337
  %90 = load i32, i32* %b, align 4, !dbg !337
  store i32 %90, i32* %c, align 4, !dbg !337
  %91 = load i32, i32* %a, align 4, !dbg !337
  store i32 %91, i32* %b, align 4, !dbg !337
  %92 = load i32, i32* %t1, align 4, !dbg !337
  %93 = load i32, i32* %t2, align 4, !dbg !337
  %add100 = add i32 %92, %93, !dbg !337
  store i32 %add100, i32* %a, align 4, !dbg !337
  %94 = load i32, i32* %h, align 4, !dbg !340
  %95 = load i32, i32* %e, align 4, !dbg !340
  %shr101 = lshr i32 %95, 6, !dbg !340
  %96 = load i32, i32* %e, align 4, !dbg !340
  %shl102 = shl i32 %96, 26, !dbg !340
  %or103 = or i32 %shr101, %shl102, !dbg !340
  %97 = load i32, i32* %e, align 4, !dbg !340
  %shr104 = lshr i32 %97, 11, !dbg !340
  %98 = load i32, i32* %e, align 4, !dbg !340
  %shl105 = shl i32 %98, 21, !dbg !340
  %or106 = or i32 %shr104, %shl105, !dbg !340
  %xor107 = xor i32 %or103, %or106, !dbg !340
  %99 = load i32, i32* %e, align 4, !dbg !340
  %shr108 = lshr i32 %99, 25, !dbg !340
  %100 = load i32, i32* %e, align 4, !dbg !340
  %shl109 = shl i32 %100, 7, !dbg !340
  %or110 = or i32 %shr108, %shl109, !dbg !340
  %xor111 = xor i32 %xor107, %or110, !dbg !340
  %add112 = add i32 %94, %xor111, !dbg !340
  %101 = load i32, i32* %g, align 4, !dbg !340
  %102 = load i32, i32* %e, align 4, !dbg !340
  %103 = load i32, i32* %f, align 4, !dbg !340
  %104 = load i32, i32* %g, align 4, !dbg !340
  %xor113 = xor i32 %103, %104, !dbg !340
  %and114 = and i32 %102, %xor113, !dbg !340
  %xor115 = xor i32 %101, %and114, !dbg !340
  %add116 = add i32 %add112, %xor115, !dbg !340
  %105 = load i32*, i32** %Kp, align 8, !dbg !340
  %incdec.ptr117 = getelementptr inbounds i32, i32* %105, i32 1, !dbg !340
  store i32* %incdec.ptr117, i32** %Kp, align 8, !dbg !340
  %106 = load i32, i32* %105, align 4, !dbg !340
  %add118 = add i32 %add116, %106, !dbg !340
  %107 = load i32*, i32** %W, align 8, !dbg !340
  %incdec.ptr119 = getelementptr inbounds i32, i32* %107, i32 1, !dbg !340
  store i32* %incdec.ptr119, i32** %W, align 8, !dbg !340
  %108 = load i32, i32* %107, align 4, !dbg !340
  %add120 = add i32 %add118, %108, !dbg !340
  store i32 %add120, i32* %t1, align 4, !dbg !340
  %109 = load i32, i32* %a, align 4, !dbg !340
  %shr121 = lshr i32 %109, 2, !dbg !340
  %110 = load i32, i32* %a, align 4, !dbg !340
  %shl122 = shl i32 %110, 30, !dbg !340
  %or123 = or i32 %shr121, %shl122, !dbg !340
  %111 = load i32, i32* %a, align 4, !dbg !340
  %shr124 = lshr i32 %111, 13, !dbg !340
  %112 = load i32, i32* %a, align 4, !dbg !340
  %shl125 = shl i32 %112, 19, !dbg !340
  %or126 = or i32 %shr124, %shl125, !dbg !340
  %xor127 = xor i32 %or123, %or126, !dbg !340
  %113 = load i32, i32* %a, align 4, !dbg !340
  %shr128 = lshr i32 %113, 22, !dbg !340
  %114 = load i32, i32* %a, align 4, !dbg !340
  %shl129 = shl i32 %114, 10, !dbg !340
  %or130 = or i32 %shr128, %shl129, !dbg !340
  %xor131 = xor i32 %xor127, %or130, !dbg !340
  %115 = load i32, i32* %a, align 4, !dbg !340
  %116 = load i32, i32* %b, align 4, !dbg !340
  %117 = load i32, i32* %c, align 4, !dbg !340
  %or132 = or i32 %116, %117, !dbg !340
  %and133 = and i32 %115, %or132, !dbg !340
  %118 = load i32, i32* %b, align 4, !dbg !340
  %119 = load i32, i32* %c, align 4, !dbg !340
  %and134 = and i32 %118, %119, !dbg !340
  %or135 = or i32 %and133, %and134, !dbg !340
  %add136 = add i32 %xor131, %or135, !dbg !340
  store i32 %add136, i32* %t2, align 4, !dbg !340
  %120 = load i32, i32* %g, align 4, !dbg !340
  store i32 %120, i32* %h, align 4, !dbg !340
  %121 = load i32, i32* %f, align 4, !dbg !340
  store i32 %121, i32* %g, align 4, !dbg !340
  %122 = load i32, i32* %e, align 4, !dbg !340
  store i32 %122, i32* %f, align 4, !dbg !340
  %123 = load i32, i32* %d, align 4, !dbg !340
  %124 = load i32, i32* %t1, align 4, !dbg !340
  %add137 = add i32 %123, %124, !dbg !340
  store i32 %add137, i32* %e, align 4, !dbg !340
  %125 = load i32, i32* %c, align 4, !dbg !340
  store i32 %125, i32* %d, align 4, !dbg !340
  %126 = load i32, i32* %b, align 4, !dbg !340
  store i32 %126, i32* %c, align 4, !dbg !340
  %127 = load i32, i32* %a, align 4, !dbg !340
  store i32 %127, i32* %b, align 4, !dbg !340
  %128 = load i32, i32* %t1, align 4, !dbg !340
  %129 = load i32, i32* %t2, align 4, !dbg !340
  %add138 = add i32 %128, %129, !dbg !340
  store i32 %add138, i32* %a, align 4, !dbg !340
  %130 = load i32, i32* %h, align 4, !dbg !342
  %131 = load i32, i32* %e, align 4, !dbg !342
  %shr139 = lshr i32 %131, 6, !dbg !342
  %132 = load i32, i32* %e, align 4, !dbg !342
  %shl140 = shl i32 %132, 26, !dbg !342
  %or141 = or i32 %shr139, %shl140, !dbg !342
  %133 = load i32, i32* %e, align 4, !dbg !342
  %shr142 = lshr i32 %133, 11, !dbg !342
  %134 = load i32, i32* %e, align 4, !dbg !342
  %shl143 = shl i32 %134, 21, !dbg !342
  %or144 = or i32 %shr142, %shl143, !dbg !342
  %xor145 = xor i32 %or141, %or144, !dbg !342
  %135 = load i32, i32* %e, align 4, !dbg !342
  %shr146 = lshr i32 %135, 25, !dbg !342
  %136 = load i32, i32* %e, align 4, !dbg !342
  %shl147 = shl i32 %136, 7, !dbg !342
  %or148 = or i32 %shr146, %shl147, !dbg !342
  %xor149 = xor i32 %xor145, %or148, !dbg !342
  %add150 = add i32 %130, %xor149, !dbg !342
  %137 = load i32, i32* %g, align 4, !dbg !342
  %138 = load i32, i32* %e, align 4, !dbg !342
  %139 = load i32, i32* %f, align 4, !dbg !342
  %140 = load i32, i32* %g, align 4, !dbg !342
  %xor151 = xor i32 %139, %140, !dbg !342
  %and152 = and i32 %138, %xor151, !dbg !342
  %xor153 = xor i32 %137, %and152, !dbg !342
  %add154 = add i32 %add150, %xor153, !dbg !342
  %141 = load i32*, i32** %Kp, align 8, !dbg !342
  %incdec.ptr155 = getelementptr inbounds i32, i32* %141, i32 1, !dbg !342
  store i32* %incdec.ptr155, i32** %Kp, align 8, !dbg !342
  %142 = load i32, i32* %141, align 4, !dbg !342
  %add156 = add i32 %add154, %142, !dbg !342
  %143 = load i32*, i32** %W, align 8, !dbg !342
  %incdec.ptr157 = getelementptr inbounds i32, i32* %143, i32 1, !dbg !342
  store i32* %incdec.ptr157, i32** %W, align 8, !dbg !342
  %144 = load i32, i32* %143, align 4, !dbg !342
  %add158 = add i32 %add156, %144, !dbg !342
  store i32 %add158, i32* %t1, align 4, !dbg !342
  %145 = load i32, i32* %a, align 4, !dbg !342
  %shr159 = lshr i32 %145, 2, !dbg !342
  %146 = load i32, i32* %a, align 4, !dbg !342
  %shl160 = shl i32 %146, 30, !dbg !342
  %or161 = or i32 %shr159, %shl160, !dbg !342
  %147 = load i32, i32* %a, align 4, !dbg !342
  %shr162 = lshr i32 %147, 13, !dbg !342
  %148 = load i32, i32* %a, align 4, !dbg !342
  %shl163 = shl i32 %148, 19, !dbg !342
  %or164 = or i32 %shr162, %shl163, !dbg !342
  %xor165 = xor i32 %or161, %or164, !dbg !342
  %149 = load i32, i32* %a, align 4, !dbg !342
  %shr166 = lshr i32 %149, 22, !dbg !342
  %150 = load i32, i32* %a, align 4, !dbg !342
  %shl167 = shl i32 %150, 10, !dbg !342
  %or168 = or i32 %shr166, %shl167, !dbg !342
  %xor169 = xor i32 %xor165, %or168, !dbg !342
  %151 = load i32, i32* %a, align 4, !dbg !342
  %152 = load i32, i32* %b, align 4, !dbg !342
  %153 = load i32, i32* %c, align 4, !dbg !342
  %or170 = or i32 %152, %153, !dbg !342
  %and171 = and i32 %151, %or170, !dbg !342
  %154 = load i32, i32* %b, align 4, !dbg !342
  %155 = load i32, i32* %c, align 4, !dbg !342
  %and172 = and i32 %154, %155, !dbg !342
  %or173 = or i32 %and171, %and172, !dbg !342
  %add174 = add i32 %xor169, %or173, !dbg !342
  store i32 %add174, i32* %t2, align 4, !dbg !342
  %156 = load i32, i32* %g, align 4, !dbg !342
  store i32 %156, i32* %h, align 4, !dbg !342
  %157 = load i32, i32* %f, align 4, !dbg !342
  store i32 %157, i32* %g, align 4, !dbg !342
  %158 = load i32, i32* %e, align 4, !dbg !342
  store i32 %158, i32* %f, align 4, !dbg !342
  %159 = load i32, i32* %d, align 4, !dbg !342
  %160 = load i32, i32* %t1, align 4, !dbg !342
  %add175 = add i32 %159, %160, !dbg !342
  store i32 %add175, i32* %e, align 4, !dbg !342
  %161 = load i32, i32* %c, align 4, !dbg !342
  store i32 %161, i32* %d, align 4, !dbg !342
  %162 = load i32, i32* %b, align 4, !dbg !342
  store i32 %162, i32* %c, align 4, !dbg !342
  %163 = load i32, i32* %a, align 4, !dbg !342
  store i32 %163, i32* %b, align 4, !dbg !342
  %164 = load i32, i32* %t1, align 4, !dbg !342
  %165 = load i32, i32* %t2, align 4, !dbg !342
  %add176 = add i32 %164, %165, !dbg !342
  store i32 %add176, i32* %a, align 4, !dbg !342
  %166 = load i32, i32* %h, align 4, !dbg !344
  %167 = load i32, i32* %e, align 4, !dbg !344
  %shr177 = lshr i32 %167, 6, !dbg !344
  %168 = load i32, i32* %e, align 4, !dbg !344
  %shl178 = shl i32 %168, 26, !dbg !344
  %or179 = or i32 %shr177, %shl178, !dbg !344
  %169 = load i32, i32* %e, align 4, !dbg !344
  %shr180 = lshr i32 %169, 11, !dbg !344
  %170 = load i32, i32* %e, align 4, !dbg !344
  %shl181 = shl i32 %170, 21, !dbg !344
  %or182 = or i32 %shr180, %shl181, !dbg !344
  %xor183 = xor i32 %or179, %or182, !dbg !344
  %171 = load i32, i32* %e, align 4, !dbg !344
  %shr184 = lshr i32 %171, 25, !dbg !344
  %172 = load i32, i32* %e, align 4, !dbg !344
  %shl185 = shl i32 %172, 7, !dbg !344
  %or186 = or i32 %shr184, %shl185, !dbg !344
  %xor187 = xor i32 %xor183, %or186, !dbg !344
  %add188 = add i32 %166, %xor187, !dbg !344
  %173 = load i32, i32* %g, align 4, !dbg !344
  %174 = load i32, i32* %e, align 4, !dbg !344
  %175 = load i32, i32* %f, align 4, !dbg !344
  %176 = load i32, i32* %g, align 4, !dbg !344
  %xor189 = xor i32 %175, %176, !dbg !344
  %and190 = and i32 %174, %xor189, !dbg !344
  %xor191 = xor i32 %173, %and190, !dbg !344
  %add192 = add i32 %add188, %xor191, !dbg !344
  %177 = load i32*, i32** %Kp, align 8, !dbg !344
  %incdec.ptr193 = getelementptr inbounds i32, i32* %177, i32 1, !dbg !344
  store i32* %incdec.ptr193, i32** %Kp, align 8, !dbg !344
  %178 = load i32, i32* %177, align 4, !dbg !344
  %add194 = add i32 %add192, %178, !dbg !344
  %179 = load i32*, i32** %W, align 8, !dbg !344
  %incdec.ptr195 = getelementptr inbounds i32, i32* %179, i32 1, !dbg !344
  store i32* %incdec.ptr195, i32** %W, align 8, !dbg !344
  %180 = load i32, i32* %179, align 4, !dbg !344
  %add196 = add i32 %add194, %180, !dbg !344
  store i32 %add196, i32* %t1, align 4, !dbg !344
  %181 = load i32, i32* %a, align 4, !dbg !344
  %shr197 = lshr i32 %181, 2, !dbg !344
  %182 = load i32, i32* %a, align 4, !dbg !344
  %shl198 = shl i32 %182, 30, !dbg !344
  %or199 = or i32 %shr197, %shl198, !dbg !344
  %183 = load i32, i32* %a, align 4, !dbg !344
  %shr200 = lshr i32 %183, 13, !dbg !344
  %184 = load i32, i32* %a, align 4, !dbg !344
  %shl201 = shl i32 %184, 19, !dbg !344
  %or202 = or i32 %shr200, %shl201, !dbg !344
  %xor203 = xor i32 %or199, %or202, !dbg !344
  %185 = load i32, i32* %a, align 4, !dbg !344
  %shr204 = lshr i32 %185, 22, !dbg !344
  %186 = load i32, i32* %a, align 4, !dbg !344
  %shl205 = shl i32 %186, 10, !dbg !344
  %or206 = or i32 %shr204, %shl205, !dbg !344
  %xor207 = xor i32 %xor203, %or206, !dbg !344
  %187 = load i32, i32* %a, align 4, !dbg !344
  %188 = load i32, i32* %b, align 4, !dbg !344
  %189 = load i32, i32* %c, align 4, !dbg !344
  %or208 = or i32 %188, %189, !dbg !344
  %and209 = and i32 %187, %or208, !dbg !344
  %190 = load i32, i32* %b, align 4, !dbg !344
  %191 = load i32, i32* %c, align 4, !dbg !344
  %and210 = and i32 %190, %191, !dbg !344
  %or211 = or i32 %and209, %and210, !dbg !344
  %add212 = add i32 %xor207, %or211, !dbg !344
  store i32 %add212, i32* %t2, align 4, !dbg !344
  %192 = load i32, i32* %g, align 4, !dbg !344
  store i32 %192, i32* %h, align 4, !dbg !344
  %193 = load i32, i32* %f, align 4, !dbg !344
  store i32 %193, i32* %g, align 4, !dbg !344
  %194 = load i32, i32* %e, align 4, !dbg !344
  store i32 %194, i32* %f, align 4, !dbg !344
  %195 = load i32, i32* %d, align 4, !dbg !344
  %196 = load i32, i32* %t1, align 4, !dbg !344
  %add213 = add i32 %195, %196, !dbg !344
  store i32 %add213, i32* %e, align 4, !dbg !344
  %197 = load i32, i32* %c, align 4, !dbg !344
  store i32 %197, i32* %d, align 4, !dbg !344
  %198 = load i32, i32* %b, align 4, !dbg !344
  store i32 %198, i32* %c, align 4, !dbg !344
  %199 = load i32, i32* %a, align 4, !dbg !344
  store i32 %199, i32* %b, align 4, !dbg !344
  %200 = load i32, i32* %t1, align 4, !dbg !344
  %201 = load i32, i32* %t2, align 4, !dbg !344
  %add214 = add i32 %200, %201, !dbg !344
  store i32 %add214, i32* %a, align 4, !dbg !344
  %202 = load i32, i32* %i, align 4, !dbg !346
  %dec216 = add nsw i32 %202, -1, !dbg !346
  store i32 %dec216, i32* %i, align 4, !dbg !346
  br label %for.cond59, !dbg !347, !llvm.loop !348

for.end217:                                       ; preds = %for.cond59
  %203 = load i32, i32* %a, align 4, !dbg !350
  %204 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !351
  %hash218 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %204, i32 0, i32 1, !dbg !352
  %arrayidx219 = getelementptr inbounds [8 x i32], [8 x i32]* %hash218, i64 0, i64 0, !dbg !351
  %205 = load i32, i32* %arrayidx219, align 8, !dbg !353
  %add220 = add i32 %205, %203, !dbg !353
  store i32 %add220, i32* %arrayidx219, align 8, !dbg !353
  %206 = load i32, i32* %b, align 4, !dbg !354
  %207 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !355
  %hash221 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %207, i32 0, i32 1, !dbg !356
  %arrayidx222 = getelementptr inbounds [8 x i32], [8 x i32]* %hash221, i64 0, i64 1, !dbg !355
  %208 = load i32, i32* %arrayidx222, align 4, !dbg !357
  %add223 = add i32 %208, %206, !dbg !357
  store i32 %add223, i32* %arrayidx222, align 4, !dbg !357
  %209 = load i32, i32* %c, align 4, !dbg !358
  %210 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !359
  %hash224 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %210, i32 0, i32 1, !dbg !360
  %arrayidx225 = getelementptr inbounds [8 x i32], [8 x i32]* %hash224, i64 0, i64 2, !dbg !359
  %211 = load i32, i32* %arrayidx225, align 8, !dbg !361
  %add226 = add i32 %211, %209, !dbg !361
  store i32 %add226, i32* %arrayidx225, align 8, !dbg !361
  %212 = load i32, i32* %d, align 4, !dbg !362
  %213 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !363
  %hash227 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %213, i32 0, i32 1, !dbg !364
  %arrayidx228 = getelementptr inbounds [8 x i32], [8 x i32]* %hash227, i64 0, i64 3, !dbg !363
  %214 = load i32, i32* %arrayidx228, align 4, !dbg !365
  %add229 = add i32 %214, %212, !dbg !365
  store i32 %add229, i32* %arrayidx228, align 4, !dbg !365
  %215 = load i32, i32* %e, align 4, !dbg !366
  %216 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !367
  %hash230 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %216, i32 0, i32 1, !dbg !368
  %arrayidx231 = getelementptr inbounds [8 x i32], [8 x i32]* %hash230, i64 0, i64 4, !dbg !367
  %217 = load i32, i32* %arrayidx231, align 8, !dbg !369
  %add232 = add i32 %217, %215, !dbg !369
  store i32 %add232, i32* %arrayidx231, align 8, !dbg !369
  %218 = load i32, i32* %f, align 4, !dbg !370
  %219 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !371
  %hash233 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %219, i32 0, i32 1, !dbg !372
  %arrayidx234 = getelementptr inbounds [8 x i32], [8 x i32]* %hash233, i64 0, i64 5, !dbg !371
  %220 = load i32, i32* %arrayidx234, align 4, !dbg !373
  %add235 = add i32 %220, %218, !dbg !373
  store i32 %add235, i32* %arrayidx234, align 4, !dbg !373
  %221 = load i32, i32* %g, align 4, !dbg !374
  %222 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !375
  %hash236 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %222, i32 0, i32 1, !dbg !376
  %arrayidx237 = getelementptr inbounds [8 x i32], [8 x i32]* %hash236, i64 0, i64 6, !dbg !375
  %223 = load i32, i32* %arrayidx237, align 8, !dbg !377
  %add238 = add i32 %223, %221, !dbg !377
  store i32 %add238, i32* %arrayidx237, align 8, !dbg !377
  %224 = load i32, i32* %h, align 4, !dbg !378
  %225 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !379
  %hash239 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %225, i32 0, i32 1, !dbg !380
  %arrayidx240 = getelementptr inbounds [8 x i32], [8 x i32]* %hash239, i64 0, i64 7, !dbg !379
  %226 = load i32, i32* %arrayidx240, align 4, !dbg !381
  %add241 = add i32 %226, %224, !dbg !381
  store i32 %add241, i32* %arrayidx240, align 4, !dbg !381
  ret void, !dbg !382
}

; Function Attrs: noinline nounwind uwtable
define internal void @burnStack(i32 %size) #0 !dbg !383 {
entry:
  %size.addr = alloca i32, align 4
  %buf = alloca [128 x i8], align 16
  store i32 %size, i32* %size.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %size.addr, metadata !386, metadata !DIExpression()), !dbg !387
  call void @llvm.dbg.declare(metadata [128 x i8]* %buf, metadata !388, metadata !DIExpression()), !dbg !393
  %arraydecay = getelementptr inbounds [128 x i8], [128 x i8]* %buf, i64 0, i64 0, !dbg !394
  %0 = call i8* @memset(i8* %arraydecay, i32 0, i64 128), !dbg !394
  %1 = load i32, i32* %size.addr, align 4, !dbg !395
  %conv = sext i32 %1 to i64, !dbg !395
  %sub = sub i64 %conv, 128, !dbg !395
  %conv1 = trunc i64 %sub to i32, !dbg !395
  store i32 %conv1, i32* %size.addr, align 4, !dbg !395
  %2 = load i32, i32* %size.addr, align 4, !dbg !396
  %cmp = icmp sgt i32 %2, 0, !dbg !398
  br i1 %cmp, label %if.then, label %if.end, !dbg !399

if.then:                                          ; preds = %entry
  %3 = load i32, i32* %size.addr, align 4, !dbg !400
  call void @burnStack(i32 %3), !dbg !401
  br label %if.end, !dbg !401

if.end:                                           ; preds = %if.then, %entry
  ret void, !dbg !402
}

; Function Attrs: argmemonly nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #4

; Function Attrs: noinline nounwind uwtable
define dso_local void @sha256_final(%struct._SHA256Context* %sc, i8* %hash) #0 !dbg !403 {
entry:
  %sc.addr = alloca %struct._SHA256Context*, align 8
  %hash.addr = alloca i8*, align 8
  %bytesToPad = alloca i32, align 4
  %lengthPad = alloca i64, align 8
  %i = alloca i32, align 4
  store %struct._SHA256Context* %sc, %struct._SHA256Context** %sc.addr, align 8
  call void @llvm.dbg.declare(metadata %struct._SHA256Context** %sc.addr, metadata !407, metadata !DIExpression()), !dbg !408
  store i8* %hash, i8** %hash.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %hash.addr, metadata !409, metadata !DIExpression()), !dbg !410
  call void @llvm.dbg.declare(metadata i32* %bytesToPad, metadata !411, metadata !DIExpression()), !dbg !412
  call void @llvm.dbg.declare(metadata i64* %lengthPad, metadata !413, metadata !DIExpression()), !dbg !414
  call void @llvm.dbg.declare(metadata i32* %i, metadata !415, metadata !DIExpression()), !dbg !416
  %0 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !417
  %bufferLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %0, i32 0, i32 2, !dbg !418
  %1 = load i32, i32* %bufferLength, align 8, !dbg !418
  %conv = zext i32 %1 to i64, !dbg !417
  %sub = sub nsw i64 120, %conv, !dbg !419
  %conv1 = trunc i64 %sub to i32, !dbg !420
  store i32 %conv1, i32* %bytesToPad, align 4, !dbg !421
  %2 = load i32, i32* %bytesToPad, align 4, !dbg !422
  %conv2 = zext i32 %2 to i64, !dbg !422
  %cmp = icmp sgt i64 %conv2, 64, !dbg !424
  br i1 %cmp, label %if.then, label %if.end, !dbg !425

if.then:                                          ; preds = %entry
  %3 = load i32, i32* %bytesToPad, align 4, !dbg !426
  %conv4 = zext i32 %3 to i64, !dbg !426
  %sub5 = sub nsw i64 %conv4, 64, !dbg !426
  %conv6 = trunc i64 %sub5 to i32, !dbg !426
  store i32 %conv6, i32* %bytesToPad, align 4, !dbg !426
  br label %if.end, !dbg !427

if.end:                                           ; preds = %if.then, %entry
  %4 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !428
  %totalLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %4, i32 0, i32 0, !dbg !428
  %5 = load i64, i64* %totalLength, align 8, !dbg !428
  %call = call i64 @_byteswap64(i64 %5), !dbg !428
  store i64 %call, i64* %lengthPad, align 8, !dbg !429
  %6 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !430
  %7 = load i32, i32* %bytesToPad, align 4, !dbg !431
  call void @sha256_update(%struct._SHA256Context* %6, i8* getelementptr inbounds ([64 x i8], [64 x i8]* bitcast (<{ i8, [63 x i8] }>* @padding to [64 x i8]*), i64 0, i64 0), i32 %7), !dbg !432
  %8 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !433
  %9 = bitcast i64* %lengthPad to i8*, !dbg !434
  call void @sha256_update(%struct._SHA256Context* %8, i8* %9, i32 8), !dbg !435
  %10 = load i8*, i8** %hash.addr, align 8, !dbg !436
  %tobool = icmp ne i8* %10, null, !dbg !436
  br i1 %tobool, label %if.then7, label %if.end30, !dbg !438

if.then7:                                         ; preds = %if.end
  store i32 0, i32* %i, align 4, !dbg !439
  br label %for.cond, !dbg !442

for.cond:                                         ; preds = %for.body, %if.then7
  %11 = load i32, i32* %i, align 4, !dbg !443
  %cmp8 = icmp slt i32 %11, 8, !dbg !445
  br i1 %cmp8, label %for.body, label %if.end30, !dbg !446

for.body:                                         ; preds = %for.cond
  %12 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !447
  %hash10 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %12, i32 0, i32 1, !dbg !449
  %13 = load i32, i32* %i, align 4, !dbg !450
  %idxprom = sext i32 %13 to i64, !dbg !447
  %arrayidx = getelementptr inbounds [8 x i32], [8 x i32]* %hash10, i64 0, i64 %idxprom, !dbg !447
  %14 = load i32, i32* %arrayidx, align 4, !dbg !447
  %shr = lshr i32 %14, 24, !dbg !451
  %conv11 = trunc i32 %shr to i8, !dbg !452
  %15 = load i8*, i8** %hash.addr, align 8, !dbg !453
  %arrayidx12 = getelementptr inbounds i8, i8* %15, i64 0, !dbg !453
  store i8 %conv11, i8* %arrayidx12, align 1, !dbg !454
  %16 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !455
  %hash13 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %16, i32 0, i32 1, !dbg !456
  %17 = load i32, i32* %i, align 4, !dbg !457
  %idxprom14 = sext i32 %17 to i64, !dbg !455
  %arrayidx15 = getelementptr inbounds [8 x i32], [8 x i32]* %hash13, i64 0, i64 %idxprom14, !dbg !455
  %18 = load i32, i32* %arrayidx15, align 4, !dbg !455
  %shr16 = lshr i32 %18, 16, !dbg !458
  %conv17 = trunc i32 %shr16 to i8, !dbg !459
  %19 = load i8*, i8** %hash.addr, align 8, !dbg !460
  %arrayidx18 = getelementptr inbounds i8, i8* %19, i64 1, !dbg !460
  store i8 %conv17, i8* %arrayidx18, align 1, !dbg !461
  %20 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !462
  %hash19 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %20, i32 0, i32 1, !dbg !463
  %21 = load i32, i32* %i, align 4, !dbg !464
  %idxprom20 = sext i32 %21 to i64, !dbg !462
  %arrayidx21 = getelementptr inbounds [8 x i32], [8 x i32]* %hash19, i64 0, i64 %idxprom20, !dbg !462
  %22 = load i32, i32* %arrayidx21, align 4, !dbg !462
  %shr22 = lshr i32 %22, 8, !dbg !465
  %conv23 = trunc i32 %shr22 to i8, !dbg !466
  %23 = load i8*, i8** %hash.addr, align 8, !dbg !467
  %arrayidx24 = getelementptr inbounds i8, i8* %23, i64 2, !dbg !467
  store i8 %conv23, i8* %arrayidx24, align 1, !dbg !468
  %24 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !469
  %hash25 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %24, i32 0, i32 1, !dbg !470
  %25 = load i32, i32* %i, align 4, !dbg !471
  %idxprom26 = sext i32 %25 to i64, !dbg !469
  %arrayidx27 = getelementptr inbounds [8 x i32], [8 x i32]* %hash25, i64 0, i64 %idxprom26, !dbg !469
  %26 = load i32, i32* %arrayidx27, align 4, !dbg !469
  %conv28 = trunc i32 %26 to i8, !dbg !472
  %27 = load i8*, i8** %hash.addr, align 8, !dbg !473
  %arrayidx29 = getelementptr inbounds i8, i8* %27, i64 3, !dbg !473
  store i8 %conv28, i8* %arrayidx29, align 1, !dbg !474
  %28 = load i8*, i8** %hash.addr, align 8, !dbg !475
  %add.ptr = getelementptr inbounds i8, i8* %28, i64 4, !dbg !475
  store i8* %add.ptr, i8** %hash.addr, align 8, !dbg !475
  %29 = load i32, i32* %i, align 4, !dbg !476
  %inc = add nsw i32 %29, 1, !dbg !476
  store i32 %inc, i32* %i, align 4, !dbg !476
  br label %for.cond, !dbg !477, !llvm.loop !478

if.end30:                                         ; preds = %for.cond, %if.end
  ret void, !dbg !480
}

; Function Attrs: noinline nounwind uwtable
define internal i64 @_byteswap64(i64 %x) #0 !dbg !481 {
entry:
  %x.addr = alloca i64, align 8
  %a = alloca i32, align 4
  %b = alloca i32, align 4
  store i64 %x, i64* %x.addr, align 8
  call void @llvm.dbg.declare(metadata i64* %x.addr, metadata !484, metadata !DIExpression()), !dbg !485
  call void @llvm.dbg.declare(metadata i32* %a, metadata !486, metadata !DIExpression()), !dbg !487
  %0 = load i64, i64* %x.addr, align 8, !dbg !488
  %shr = lshr i64 %0, 32, !dbg !489
  %conv = trunc i64 %shr to i32, !dbg !488
  store i32 %conv, i32* %a, align 4, !dbg !487
  call void @llvm.dbg.declare(metadata i32* %b, metadata !490, metadata !DIExpression()), !dbg !491
  %1 = load i64, i64* %x.addr, align 8, !dbg !492
  %conv1 = trunc i64 %1 to i32, !dbg !493
  store i32 %conv1, i32* %b, align 4, !dbg !491
  %2 = load i32, i32* %b, align 4, !dbg !494
  %shr2 = lshr i32 %2, 8, !dbg !494
  %3 = load i32, i32* %b, align 4, !dbg !494
  %shl = shl i32 %3, 24, !dbg !494
  %or = or i32 %shr2, %shl, !dbg !494
  %conv3 = zext i32 %or to i64, !dbg !494
  %and = and i64 %conv3, 4278255360, !dbg !494
  %4 = load i32, i32* %b, align 4, !dbg !494
  %shl4 = shl i32 %4, 8, !dbg !494
  %5 = load i32, i32* %b, align 4, !dbg !494
  %shr5 = lshr i32 %5, 24, !dbg !494
  %or6 = or i32 %shl4, %shr5, !dbg !494
  %conv7 = zext i32 %or6 to i64, !dbg !494
  %and8 = and i64 %conv7, 16711935, !dbg !494
  %or9 = or i64 %and, %and8, !dbg !494
  %shl10 = shl i64 %or9, 32, !dbg !495
  %6 = load i32, i32* %a, align 4, !dbg !496
  %shr11 = lshr i32 %6, 8, !dbg !496
  %7 = load i32, i32* %a, align 4, !dbg !496
  %shl12 = shl i32 %7, 24, !dbg !496
  %or13 = or i32 %shr11, %shl12, !dbg !496
  %conv14 = zext i32 %or13 to i64, !dbg !496
  %and15 = and i64 %conv14, 4278255360, !dbg !496
  %8 = load i32, i32* %a, align 4, !dbg !496
  %shl16 = shl i32 %8, 8, !dbg !496
  %9 = load i32, i32* %a, align 4, !dbg !496
  %shr17 = lshr i32 %9, 24, !dbg !496
  %or18 = or i32 %shl16, %shr17, !dbg !496
  %conv19 = zext i32 %or18 to i64, !dbg !496
  %and20 = and i64 %conv19, 16711935, !dbg !496
  %or21 = or i64 %and15, %and20, !dbg !496
  %or22 = or i64 %shl10, %or21, !dbg !497
  ret i64 %or22, !dbg !498
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @code(i32* %v, i32* %k) #0 !dbg !499 {
entry:
  %v.addr = alloca i32*, align 8
  %k.addr = alloca i32*, align 8
  %v0 = alloca i32, align 4
  %v1 = alloca i32, align 4
  %sum = alloca i32, align 4
  %delta = alloca i32, align 4
  %i = alloca i32, align 4
  store i32* %v, i32** %v.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %v.addr, metadata !502, metadata !DIExpression()), !dbg !503
  store i32* %k, i32** %k.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %k.addr, metadata !504, metadata !DIExpression()), !dbg !505
  call void @llvm.dbg.declare(metadata i32* %v0, metadata !506, metadata !DIExpression()), !dbg !507
  %0 = load i32*, i32** %v.addr, align 8, !dbg !508
  %arrayidx = getelementptr inbounds i32, i32* %0, i64 0, !dbg !508
  %1 = load i32, i32* %arrayidx, align 4, !dbg !508
  store i32 %1, i32* %v0, align 4, !dbg !507
  call void @llvm.dbg.declare(metadata i32* %v1, metadata !509, metadata !DIExpression()), !dbg !510
  %2 = load i32*, i32** %v.addr, align 8, !dbg !511
  %arrayidx1 = getelementptr inbounds i32, i32* %2, i64 1, !dbg !511
  %3 = load i32, i32* %arrayidx1, align 4, !dbg !511
  store i32 %3, i32* %v1, align 4, !dbg !510
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !512, metadata !DIExpression()), !dbg !513
  store i32 0, i32* %sum, align 4, !dbg !513
  call void @llvm.dbg.declare(metadata i32* %delta, metadata !514, metadata !DIExpression()), !dbg !515
  store i32 -1640531527, i32* %delta, align 4, !dbg !515
  call void @llvm.dbg.declare(metadata i32* %i, metadata !516, metadata !DIExpression()), !dbg !518
  store i32 0, i32* %i, align 4, !dbg !518
  br label %for.cond, !dbg !519

for.cond:                                         ; preds = %for.body, %entry
  %4 = load i32, i32* %i, align 4, !dbg !520
  %cmp = icmp slt i32 %4, 32, !dbg !522
  br i1 %cmp, label %for.body, label %for.end, !dbg !523

for.body:                                         ; preds = %for.cond
  %5 = load i32, i32* %delta, align 4, !dbg !524
  %6 = load i32, i32* %sum, align 4, !dbg !526
  %add = add i32 %6, %5, !dbg !526
  store i32 %add, i32* %sum, align 4, !dbg !526
  %7 = load i32, i32* %v1, align 4, !dbg !527
  %shl = shl i32 %7, 4, !dbg !528
  %8 = load i32*, i32** %k.addr, align 8, !dbg !529
  %arrayidx2 = getelementptr inbounds i32, i32* %8, i64 0, !dbg !529
  %9 = load i32, i32* %arrayidx2, align 4, !dbg !529
  %add3 = add i32 %shl, %9, !dbg !530
  %10 = load i32, i32* %v1, align 4, !dbg !531
  %11 = load i32, i32* %sum, align 4, !dbg !532
  %add4 = add i32 %10, %11, !dbg !533
  %xor = xor i32 %add3, %add4, !dbg !534
  %12 = load i32, i32* %v1, align 4, !dbg !535
  %shr = lshr i32 %12, 5, !dbg !536
  %13 = load i32*, i32** %k.addr, align 8, !dbg !537
  %arrayidx5 = getelementptr inbounds i32, i32* %13, i64 1, !dbg !537
  %14 = load i32, i32* %arrayidx5, align 4, !dbg !537
  %add6 = add i32 %shr, %14, !dbg !538
  %xor7 = xor i32 %xor, %add6, !dbg !539
  %15 = load i32, i32* %v0, align 4, !dbg !540
  %add8 = add i32 %15, %xor7, !dbg !540
  store i32 %add8, i32* %v0, align 4, !dbg !540
  %16 = load i32, i32* %v0, align 4, !dbg !541
  %shl9 = shl i32 %16, 4, !dbg !542
  %17 = load i32*, i32** %k.addr, align 8, !dbg !543
  %arrayidx10 = getelementptr inbounds i32, i32* %17, i64 2, !dbg !543
  %18 = load i32, i32* %arrayidx10, align 4, !dbg !543
  %add11 = add i32 %shl9, %18, !dbg !544
  %19 = load i32, i32* %v0, align 4, !dbg !545
  %20 = load i32, i32* %sum, align 4, !dbg !546
  %add12 = add i32 %19, %20, !dbg !547
  %xor13 = xor i32 %add11, %add12, !dbg !548
  %21 = load i32, i32* %v0, align 4, !dbg !549
  %shr14 = lshr i32 %21, 5, !dbg !550
  %22 = load i32*, i32** %k.addr, align 8, !dbg !551
  %arrayidx15 = getelementptr inbounds i32, i32* %22, i64 3, !dbg !551
  %23 = load i32, i32* %arrayidx15, align 4, !dbg !551
  %add16 = add i32 %shr14, %23, !dbg !552
  %xor17 = xor i32 %xor13, %add16, !dbg !553
  %24 = load i32, i32* %v1, align 4, !dbg !554
  %add18 = add i32 %24, %xor17, !dbg !554
  store i32 %add18, i32* %v1, align 4, !dbg !554
  %25 = load i32, i32* %i, align 4, !dbg !555
  %inc = add nsw i32 %25, 1, !dbg !555
  store i32 %inc, i32* %i, align 4, !dbg !555
  br label %for.cond, !dbg !556, !llvm.loop !557

for.end:                                          ; preds = %for.cond
  %26 = load i32, i32* %v0, align 4, !dbg !559
  %27 = load i32*, i32** %v.addr, align 8, !dbg !560
  %arrayidx19 = getelementptr inbounds i32, i32* %27, i64 0, !dbg !560
  store i32 %26, i32* %arrayidx19, align 4, !dbg !561
  %28 = load i32, i32* %v1, align 4, !dbg !562
  %29 = load i32*, i32** %v.addr, align 8, !dbg !563
  %arrayidx20 = getelementptr inbounds i32, i32* %29, i64 1, !dbg !563
  store i32 %28, i32* %arrayidx20, align 4, !dbg !564
  ret void, !dbg !565
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @decode(i32* %v, i32* %k) #0 !dbg !566 {
entry:
  %v.addr = alloca i32*, align 8
  %k.addr = alloca i32*, align 8
  %v0 = alloca i32, align 4
  %v1 = alloca i32, align 4
  %sum = alloca i32, align 4
  %delta = alloca i32, align 4
  %i = alloca i32, align 4
  store i32* %v, i32** %v.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %v.addr, metadata !567, metadata !DIExpression()), !dbg !568
  store i32* %k, i32** %k.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %k.addr, metadata !569, metadata !DIExpression()), !dbg !570
  call void @llvm.dbg.declare(metadata i32* %v0, metadata !571, metadata !DIExpression()), !dbg !572
  %0 = load i32*, i32** %v.addr, align 8, !dbg !573
  %arrayidx = getelementptr inbounds i32, i32* %0, i64 0, !dbg !573
  %1 = load i32, i32* %arrayidx, align 4, !dbg !573
  store i32 %1, i32* %v0, align 4, !dbg !572
  call void @llvm.dbg.declare(metadata i32* %v1, metadata !574, metadata !DIExpression()), !dbg !575
  %2 = load i32*, i32** %v.addr, align 8, !dbg !576
  %arrayidx1 = getelementptr inbounds i32, i32* %2, i64 1, !dbg !576
  %3 = load i32, i32* %arrayidx1, align 4, !dbg !576
  store i32 %3, i32* %v1, align 4, !dbg !575
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !577, metadata !DIExpression()), !dbg !578
  store i32 -957401312, i32* %sum, align 4, !dbg !578
  call void @llvm.dbg.declare(metadata i32* %delta, metadata !579, metadata !DIExpression()), !dbg !580
  store i32 -1640531527, i32* %delta, align 4, !dbg !580
  call void @llvm.dbg.declare(metadata i32* %i, metadata !581, metadata !DIExpression()), !dbg !583
  store i32 0, i32* %i, align 4, !dbg !583
  br label %for.cond, !dbg !584

for.cond:                                         ; preds = %for.body, %entry
  %4 = load i32, i32* %i, align 4, !dbg !585
  %cmp = icmp slt i32 %4, 32, !dbg !587
  br i1 %cmp, label %for.body, label %for.end, !dbg !588

for.body:                                         ; preds = %for.cond
  %5 = load i32, i32* %v0, align 4, !dbg !589
  %shl = shl i32 %5, 4, !dbg !591
  %6 = load i32*, i32** %k.addr, align 8, !dbg !592
  %arrayidx2 = getelementptr inbounds i32, i32* %6, i64 2, !dbg !592
  %7 = load i32, i32* %arrayidx2, align 4, !dbg !592
  %add = add i32 %shl, %7, !dbg !593
  %8 = load i32, i32* %v0, align 4, !dbg !594
  %9 = load i32, i32* %sum, align 4, !dbg !595
  %add3 = add i32 %8, %9, !dbg !596
  %xor = xor i32 %add, %add3, !dbg !597
  %10 = load i32, i32* %v0, align 4, !dbg !598
  %shr = lshr i32 %10, 5, !dbg !599
  %11 = load i32*, i32** %k.addr, align 8, !dbg !600
  %arrayidx4 = getelementptr inbounds i32, i32* %11, i64 3, !dbg !600
  %12 = load i32, i32* %arrayidx4, align 4, !dbg !600
  %add5 = add i32 %shr, %12, !dbg !601
  %xor6 = xor i32 %xor, %add5, !dbg !602
  %13 = load i32, i32* %v1, align 4, !dbg !603
  %sub = sub i32 %13, %xor6, !dbg !603
  store i32 %sub, i32* %v1, align 4, !dbg !603
  %14 = load i32, i32* %v1, align 4, !dbg !604
  %shl7 = shl i32 %14, 4, !dbg !605
  %15 = load i32*, i32** %k.addr, align 8, !dbg !606
  %arrayidx8 = getelementptr inbounds i32, i32* %15, i64 0, !dbg !606
  %16 = load i32, i32* %arrayidx8, align 4, !dbg !606
  %add9 = add i32 %shl7, %16, !dbg !607
  %17 = load i32, i32* %v1, align 4, !dbg !608
  %18 = load i32, i32* %sum, align 4, !dbg !609
  %add10 = add i32 %17, %18, !dbg !610
  %xor11 = xor i32 %add9, %add10, !dbg !611
  %19 = load i32, i32* %v1, align 4, !dbg !612
  %shr12 = lshr i32 %19, 5, !dbg !613
  %20 = load i32*, i32** %k.addr, align 8, !dbg !614
  %arrayidx13 = getelementptr inbounds i32, i32* %20, i64 1, !dbg !614
  %21 = load i32, i32* %arrayidx13, align 4, !dbg !614
  %add14 = add i32 %shr12, %21, !dbg !615
  %xor15 = xor i32 %xor11, %add14, !dbg !616
  %22 = load i32, i32* %v0, align 4, !dbg !617
  %sub16 = sub i32 %22, %xor15, !dbg !617
  store i32 %sub16, i32* %v0, align 4, !dbg !617
  %23 = load i32, i32* %delta, align 4, !dbg !618
  %24 = load i32, i32* %sum, align 4, !dbg !619
  %sub17 = sub i32 %24, %23, !dbg !619
  store i32 %sub17, i32* %sum, align 4, !dbg !619
  %25 = load i32, i32* %i, align 4, !dbg !620
  %inc = add nsw i32 %25, 1, !dbg !620
  store i32 %inc, i32* %i, align 4, !dbg !620
  br label %for.cond, !dbg !621, !llvm.loop !622

for.end:                                          ; preds = %for.cond
  %26 = load i32, i32* %v0, align 4, !dbg !624
  %27 = load i32*, i32** %v.addr, align 8, !dbg !625
  %arrayidx18 = getelementptr inbounds i32, i32* %27, i64 0, !dbg !625
  store i32 %26, i32* %arrayidx18, align 4, !dbg !626
  %28 = load i32, i32* %v1, align 4, !dbg !627
  %29 = load i32*, i32** %v.addr, align 8, !dbg !628
  %arrayidx19 = getelementptr inbounds i32, i32* %29, i64 1, !dbg !628
  store i32 %28, i32* %arrayidx19, align 4, !dbg !629
  ret void, !dbg !630
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @benchmark_main() #0 !dbg !631 {
entry:
  %key = alloca [4 x i32], align 16
  %num_blocks = alloca i32, align 4
  %i = alloca i32, align 4
  %block = alloca [2 x i32], align 4
  call void @llvm.dbg.declare(metadata [4 x i32]* %key, metadata !634, metadata !DIExpression()), !dbg !638
  %0 = bitcast [4 x i32]* %key to i8*, !dbg !638
  %1 = call i8* @memcpy(i8* %0, i8* bitcast ([4 x i32]* @__const.benchmark_main.key to i8*), i64 16), !dbg !638
  call void @llvm.dbg.declare(metadata i32* %num_blocks, metadata !639, metadata !DIExpression()), !dbg !640
  store i32 2, i32* %num_blocks, align 4, !dbg !640
  call void @llvm.dbg.declare(metadata i32* %i, metadata !641, metadata !DIExpression()), !dbg !643
  store i32 0, i32* %i, align 4, !dbg !643
  br label %for.cond, !dbg !644

for.cond:                                         ; preds = %for.body, %entry
  %2 = load i32, i32* %i, align 4, !dbg !645
  %3 = load i32, i32* %num_blocks, align 4, !dbg !647
  %cmp = icmp slt i32 %2, %3, !dbg !648
  br i1 %cmp, label %for.body, label %for.end, !dbg !649

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata [2 x i32]* %block, metadata !650, metadata !DIExpression()), !dbg !655
  %call = call i32 (...) bitcast (i32 ()* @getchar_uart to i32 (...)*)(), !dbg !656
  %arrayidx = getelementptr inbounds [2 x i32], [2 x i32]* %block, i64 0, i64 0, !dbg !657
  store i32 %call, i32* %arrayidx, align 4, !dbg !658
  %call1 = call i32 (...) bitcast (i32 ()* @getchar_uart to i32 (...)*)(), !dbg !659
  %arrayidx2 = getelementptr inbounds [2 x i32], [2 x i32]* %block, i64 0, i64 1, !dbg !660
  store i32 %call1, i32* %arrayidx2, align 4, !dbg !661
  %arraydecay = getelementptr inbounds [2 x i32], [2 x i32]* %block, i64 0, i64 0, !dbg !662
  %arraydecay3 = getelementptr inbounds [4 x i32], [4 x i32]* %key, i64 0, i64 0, !dbg !663
  call void @code(i32* %arraydecay, i32* %arraydecay3), !dbg !664
  %arrayidx4 = getelementptr inbounds [2 x i32], [2 x i32]* %block, i64 0, i64 0, !dbg !665
  %4 = load i32, i32* %arrayidx4, align 4, !dbg !665
  call void @putchar_uart(i32 %4), !dbg !666
  %arrayidx5 = getelementptr inbounds [2 x i32], [2 x i32]* %block, i64 0, i64 1, !dbg !667
  %5 = load i32, i32* %arrayidx5, align 4, !dbg !667
  call void @putchar_uart(i32 %5), !dbg !668
  %arraydecay6 = getelementptr inbounds [2 x i32], [2 x i32]* %block, i64 0, i64 0, !dbg !669
  %arraydecay7 = getelementptr inbounds [4 x i32], [4 x i32]* %key, i64 0, i64 0, !dbg !670
  call void @decode(i32* %arraydecay6, i32* %arraydecay7), !dbg !671
  %arrayidx8 = getelementptr inbounds [2 x i32], [2 x i32]* %block, i64 0, i64 0, !dbg !672
  %6 = load i32, i32* %arrayidx8, align 4, !dbg !672
  call void @putchar_uart(i32 %6), !dbg !673
  %arrayidx9 = getelementptr inbounds [2 x i32], [2 x i32]* %block, i64 0, i64 1, !dbg !674
  %7 = load i32, i32* %arrayidx9, align 4, !dbg !674
  call void @putchar_uart(i32 %7), !dbg !675
  %8 = load i32, i32* %i, align 4, !dbg !676
  %inc = add nsw i32 %8, 1, !dbg !676
  store i32 %inc, i32* %i, align 4, !dbg !676
  br label %for.cond, !dbg !677, !llvm.loop !678

for.end:                                          ; preds = %for.cond
  ret void, !dbg !680
}

; Function Attrs: noinline nounwind uwtable
define dso_local i8* @memcpy(i8* %destaddr, i8* %srcaddr, i64 %len) #0 !dbg !681 {
entry:
  %destaddr.addr = alloca i8*, align 8
  %srcaddr.addr = alloca i8*, align 8
  %len.addr = alloca i64, align 8
  %dest = alloca i8*, align 8
  %src = alloca i8*, align 8
  store i8* %destaddr, i8** %destaddr.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %destaddr.addr, metadata !688, metadata !DIExpression()), !dbg !689
  store i8* %srcaddr, i8** %srcaddr.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %srcaddr.addr, metadata !690, metadata !DIExpression()), !dbg !691
  store i64 %len, i64* %len.addr, align 8
  call void @llvm.dbg.declare(metadata i64* %len.addr, metadata !692, metadata !DIExpression()), !dbg !693
  call void @llvm.dbg.declare(metadata i8** %dest, metadata !694, metadata !DIExpression()), !dbg !696
  %0 = load i8*, i8** %destaddr.addr, align 8, !dbg !697
  store i8* %0, i8** %dest, align 8, !dbg !696
  call void @llvm.dbg.declare(metadata i8** %src, metadata !698, metadata !DIExpression()), !dbg !701
  %1 = load i8*, i8** %srcaddr.addr, align 8, !dbg !702
  store i8* %1, i8** %src, align 8, !dbg !701
  br label %while.cond, !dbg !703

while.cond:                                       ; preds = %while.body, %entry
  %2 = load i64, i64* %len.addr, align 8, !dbg !704
  %dec = add i64 %2, -1, !dbg !704
  store i64 %dec, i64* %len.addr, align 8, !dbg !704
  %cmp = icmp ugt i64 %2, 0, !dbg !705
  br i1 %cmp, label %while.body, label %while.end, !dbg !703

while.body:                                       ; preds = %while.cond
  %3 = load i8*, i8** %src, align 8, !dbg !706
  %incdec.ptr = getelementptr inbounds i8, i8* %3, i32 1, !dbg !706
  store i8* %incdec.ptr, i8** %src, align 8, !dbg !706
  %4 = load i8, i8* %3, align 1, !dbg !707
  %5 = load i8*, i8** %dest, align 8, !dbg !708
  %incdec.ptr1 = getelementptr inbounds i8, i8* %5, i32 1, !dbg !708
  store i8* %incdec.ptr1, i8** %dest, align 8, !dbg !708
  store i8 %4, i8* %5, align 1, !dbg !709
  br label %while.cond, !dbg !703, !llvm.loop !710

while.end:                                        ; preds = %while.cond
  %6 = load i8*, i8** %destaddr.addr, align 8, !dbg !711
  ret i8* %6, !dbg !712
}

; Function Attrs: noinline nounwind uwtable
define dso_local i8* @memset(i8* %dst, i32 %s, i64 %count) #0 !dbg !713 {
entry:
  %dst.addr = alloca i8*, align 8
  %s.addr = alloca i32, align 4
  %count.addr = alloca i64, align 8
  %a = alloca i8*, align 8
  store i8* %dst, i8** %dst.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %dst.addr, metadata !717, metadata !DIExpression()), !dbg !718
  store i32 %s, i32* %s.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %s.addr, metadata !719, metadata !DIExpression()), !dbg !720
  store i64 %count, i64* %count.addr, align 8
  call void @llvm.dbg.declare(metadata i64* %count.addr, metadata !721, metadata !DIExpression()), !dbg !722
  call void @llvm.dbg.declare(metadata i8** %a, metadata !723, metadata !DIExpression()), !dbg !724
  %0 = load i8*, i8** %dst.addr, align 8, !dbg !725
  store i8* %0, i8** %a, align 8, !dbg !724
  br label %while.cond, !dbg !726

while.cond:                                       ; preds = %while.body, %entry
  %1 = load i64, i64* %count.addr, align 8, !dbg !727
  %dec = add i64 %1, -1, !dbg !727
  store i64 %dec, i64* %count.addr, align 8, !dbg !727
  %cmp = icmp ugt i64 %1, 0, !dbg !728
  br i1 %cmp, label %while.body, label %while.end, !dbg !726

while.body:                                       ; preds = %while.cond
  %2 = load i32, i32* %s.addr, align 4, !dbg !729
  %conv = trunc i32 %2 to i8, !dbg !729
  %3 = load i8*, i8** %a, align 8, !dbg !730
  %incdec.ptr = getelementptr inbounds i8, i8* %3, i32 1, !dbg !730
  store i8* %incdec.ptr, i8** %a, align 8, !dbg !730
  store i8 %conv, i8* %3, align 1, !dbg !731
  br label %while.cond, !dbg !726, !llvm.loop !732

while.end:                                        ; preds = %while.cond
  %4 = load i8*, i8** %dst.addr, align 8, !dbg !733
  ret i8* %4, !dbg !734
}

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { argmemonly nofree nounwind willreturn }
attributes #4 = { argmemonly nofree nounwind willreturn writeonly }

!llvm.dbg.cu = !{!27, !2, !29, !31, !33}
!llvm.ident = !{!35, !35, !35, !35, !35}
!llvm.module.flags = !{!36, !37, !38, !39, !40}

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
!29 = distinct !DICompileUnit(language: DW_LANG_C99, file: !30, producer: "clang version 13.0.1 (https://github.com/llvm/llvm-project.git 75e33f71c2dae584b13a7d1186ae0a038ba98838)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, splitDebugInlining: false, nameTableKind: None)
!30 = !DIFile(filename: "source.c", directory: "/home/klee/project")
!31 = distinct !DICompileUnit(language: DW_LANG_C99, file: !32, producer: "clang version 13.0.1 (https://github.com/llvm/llvm-project.git 75e33f71c2dae584b13a7d1186ae0a038ba98838)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, splitDebugInlining: false, nameTableKind: None)
!32 = !DIFile(filename: "/tmp/klee_src/runtime/Freestanding/memcpy.c", directory: "/tmp/klee_build130stp_z3/runtime/Freestanding")
!33 = distinct !DICompileUnit(language: DW_LANG_C99, file: !34, producer: "clang version 13.0.1 (https://github.com/llvm/llvm-project.git 75e33f71c2dae584b13a7d1186ae0a038ba98838)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, splitDebugInlining: false, nameTableKind: None)
!34 = !DIFile(filename: "/tmp/klee_src/runtime/Freestanding/memset.c", directory: "/tmp/klee_build130stp_z3/runtime/Freestanding")
!35 = !{!"clang version 13.0.1 (https://github.com/llvm/llvm-project.git 75e33f71c2dae584b13a7d1186ae0a038ba98838)"}
!36 = !{i32 7, !"Dwarf Version", i32 4}
!37 = !{i32 2, !"Debug Info Version", i32 3}
!38 = !{i32 1, !"wchar_size", i32 4}
!39 = !{i32 7, !"uwtable", i32 1}
!40 = !{i32 7, !"frame-pointer", i32 2}
!41 = distinct !DISubprogram(name: "getchar_uart", scope: !28, file: !28, line: 5, type: !42, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !27, retainedNodes: !4)
!42 = !DISubroutineType(types: !43)
!43 = !{!44}
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !45, line: 26, baseType: !46)
!45 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-intn.h", directory: "")
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "__int32_t", file: !11, line: 41, baseType: !47)
!47 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!48 = !DILocalVariable(name: "a", scope: !41, file: !28, line: 6, type: !44)
!49 = !DILocation(line: 6, column: 13, scope: !41)
!50 = !DILocation(line: 7, column: 24, scope: !41)
!51 = !DILocation(line: 7, column: 5, scope: !41)
!52 = !DILocation(line: 8, column: 12, scope: !41)
!53 = !DILocation(line: 8, column: 5, scope: !41)
!54 = distinct !DISubprogram(name: "putchar_uart", scope: !28, file: !28, line: 11, type: !55, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !27, retainedNodes: !4)
!55 = !DISubroutineType(types: !56)
!56 = !{null, !44}
!57 = !DILocalVariable(name: "value", arg: 1, scope: !54, file: !28, line: 11, type: !44)
!58 = !DILocation(line: 11, column: 27, scope: !54)
!59 = !DILocation(line: 12, column: 38, scope: !54)
!60 = !DILocation(line: 12, column: 5, scope: !54)
!61 = !DILocation(line: 13, column: 1, scope: !54)
!62 = distinct !DISubprogram(name: "main", scope: !28, file: !28, line: 15, type: !63, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !27, retainedNodes: !4)
!63 = !DISubroutineType(types: !64)
!64 = !{!47}
!65 = !DILocation(line: 17, column: 5, scope: !62)
!66 = !DILocation(line: 19, column: 1, scope: !62)
!67 = distinct !DISubprogram(name: "sha256_init", scope: !3, file: !3, line: 167, type: !68, scopeLine: 168, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!68 = !DISubroutineType(types: !69)
!69 = !{null, !70}
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 64)
!71 = !DIDerivedType(tag: DW_TAG_typedef, name: "SHA256_CTX", file: !72, line: 54, baseType: !73)
!72 = !DIFile(filename: "code/sha256.h", directory: "/home/klee/project")
!73 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_SHA256Context", file: !72, line: 39, size: 896, elements: !74)
!74 = !{!75, !76, !80, !81}
!75 = !DIDerivedType(tag: DW_TAG_member, name: "totalLength", scope: !73, file: !72, line: 41, baseType: !16, size: 64)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "hash", scope: !73, file: !72, line: 42, baseType: !77, size: 256, offset: 64)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 256, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 8)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "bufferLength", scope: !73, file: !72, line: 43, baseType: !13, size: 32, offset: 320)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "buffer", scope: !73, file: !72, line: 48, baseType: !82, size: 512, offset: 352)
!82 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !73, file: !72, line: 44, size: 512, elements: !83)
!83 = !{!84, !88}
!84 = !DIDerivedType(tag: DW_TAG_member, name: "words", scope: !82, file: !72, line: 46, baseType: !85, size: 512)
!85 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 512, elements: !86)
!86 = !{!87}
!87 = !DISubrange(count: 16)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "bytes", scope: !82, file: !72, line: 47, baseType: !89, size: 512)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 512, elements: !23)
!90 = !DILocalVariable(name: "sc", arg: 1, scope: !67, file: !3, line: 167, type: !70)
!91 = !DILocation(line: 167, column: 30, scope: !67)
!92 = !DILocation(line: 173, column: 5, scope: !67)
!93 = !DILocation(line: 173, column: 9, scope: !67)
!94 = !DILocation(line: 173, column: 21, scope: !67)
!95 = !DILocation(line: 174, column: 5, scope: !67)
!96 = !DILocation(line: 174, column: 9, scope: !67)
!97 = !DILocation(line: 174, column: 17, scope: !67)
!98 = !DILocation(line: 175, column: 5, scope: !67)
!99 = !DILocation(line: 175, column: 9, scope: !67)
!100 = !DILocation(line: 175, column: 17, scope: !67)
!101 = !DILocation(line: 176, column: 5, scope: !67)
!102 = !DILocation(line: 176, column: 9, scope: !67)
!103 = !DILocation(line: 176, column: 17, scope: !67)
!104 = !DILocation(line: 177, column: 5, scope: !67)
!105 = !DILocation(line: 177, column: 9, scope: !67)
!106 = !DILocation(line: 177, column: 17, scope: !67)
!107 = !DILocation(line: 178, column: 5, scope: !67)
!108 = !DILocation(line: 178, column: 9, scope: !67)
!109 = !DILocation(line: 178, column: 17, scope: !67)
!110 = !DILocation(line: 179, column: 5, scope: !67)
!111 = !DILocation(line: 179, column: 9, scope: !67)
!112 = !DILocation(line: 179, column: 17, scope: !67)
!113 = !DILocation(line: 180, column: 5, scope: !67)
!114 = !DILocation(line: 180, column: 9, scope: !67)
!115 = !DILocation(line: 180, column: 17, scope: !67)
!116 = !DILocation(line: 181, column: 5, scope: !67)
!117 = !DILocation(line: 181, column: 9, scope: !67)
!118 = !DILocation(line: 181, column: 17, scope: !67)
!119 = !DILocation(line: 182, column: 5, scope: !67)
!120 = !DILocation(line: 182, column: 9, scope: !67)
!121 = !DILocation(line: 182, column: 22, scope: !67)
!122 = !DILocation(line: 183, column: 1, scope: !67)
!123 = distinct !DISubprogram(name: "sha256_update", scope: !3, file: !3, line: 406, type: !124, scopeLine: 407, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!124 = !DISubroutineType(types: !125)
!125 = !{null, !70, !126, !13}
!126 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !127, size: 64)
!127 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!128 = !DILocalVariable(name: "sc", arg: 1, scope: !123, file: !3, line: 406, type: !70)
!129 = !DILocation(line: 406, column: 32, scope: !123)
!130 = !DILocalVariable(name: "vdata", arg: 2, scope: !123, file: !3, line: 406, type: !126)
!131 = !DILocation(line: 406, column: 48, scope: !123)
!132 = !DILocalVariable(name: "len", arg: 3, scope: !123, file: !3, line: 406, type: !13)
!133 = !DILocation(line: 406, column: 64, scope: !123)
!134 = !DILocalVariable(name: "data", scope: !123, file: !3, line: 408, type: !6)
!135 = !DILocation(line: 408, column: 20, scope: !123)
!136 = !DILocation(line: 408, column: 45, scope: !123)
!137 = !DILocalVariable(name: "bufferBytesLeft", scope: !123, file: !3, line: 409, type: !13)
!138 = !DILocation(line: 409, column: 14, scope: !123)
!139 = !DILocalVariable(name: "bytesToCopy", scope: !123, file: !3, line: 410, type: !13)
!140 = !DILocation(line: 410, column: 14, scope: !123)
!141 = !DILocalVariable(name: "needBurn", scope: !123, file: !3, line: 411, type: !47)
!142 = !DILocation(line: 411, column: 9, scope: !123)
!143 = !DILocation(line: 457, column: 5, scope: !123)
!144 = !DILocation(line: 457, column: 12, scope: !123)
!145 = !DILocation(line: 459, column: 33, scope: !146)
!146 = distinct !DILexicalBlock(scope: !123, file: !3, line: 458, column: 5)
!147 = !DILocation(line: 459, column: 37, scope: !146)
!148 = !DILocation(line: 459, column: 31, scope: !146)
!149 = !DILocation(line: 459, column: 27, scope: !146)
!150 = !DILocation(line: 459, column: 25, scope: !146)
!151 = !DILocation(line: 461, column: 23, scope: !146)
!152 = !DILocation(line: 461, column: 21, scope: !146)
!153 = !DILocation(line: 462, column: 13, scope: !154)
!154 = distinct !DILexicalBlock(scope: !146, file: !3, line: 462, column: 13)
!155 = !DILocation(line: 462, column: 27, scope: !154)
!156 = !DILocation(line: 462, column: 25, scope: !154)
!157 = !DILocation(line: 462, column: 13, scope: !146)
!158 = !DILocation(line: 463, column: 27, scope: !154)
!159 = !DILocation(line: 463, column: 25, scope: !154)
!160 = !DILocation(line: 463, column: 13, scope: !154)
!161 = !DILocation(line: 465, column: 17, scope: !146)
!162 = !DILocation(line: 465, column: 21, scope: !146)
!163 = !DILocation(line: 465, column: 28, scope: !146)
!164 = !DILocation(line: 465, column: 34, scope: !146)
!165 = !DILocation(line: 465, column: 38, scope: !146)
!166 = !DILocation(line: 465, column: 53, scope: !146)
!167 = !DILocation(line: 465, column: 59, scope: !146)
!168 = !DILocation(line: 465, column: 9, scope: !146)
!169 = !DILocation(line: 467, column: 28, scope: !146)
!170 = !DILocation(line: 467, column: 40, scope: !146)
!171 = !DILocation(line: 467, column: 9, scope: !146)
!172 = !DILocation(line: 467, column: 13, scope: !146)
!173 = !DILocation(line: 467, column: 25, scope: !146)
!174 = !DILocation(line: 469, column: 29, scope: !146)
!175 = !DILocation(line: 469, column: 9, scope: !146)
!176 = !DILocation(line: 469, column: 13, scope: !146)
!177 = !DILocation(line: 469, column: 26, scope: !146)
!178 = !DILocation(line: 470, column: 17, scope: !146)
!179 = !DILocation(line: 470, column: 14, scope: !146)
!180 = !DILocation(line: 471, column: 16, scope: !146)
!181 = !DILocation(line: 471, column: 13, scope: !146)
!182 = !DILocation(line: 473, column: 13, scope: !183)
!183 = distinct !DILexicalBlock(scope: !146, file: !3, line: 473, column: 13)
!184 = !DILocation(line: 473, column: 17, scope: !183)
!185 = !DILocation(line: 473, column: 30, scope: !183)
!186 = !DILocation(line: 473, column: 13, scope: !146)
!187 = !DILocation(line: 475, column: 24, scope: !188)
!188 = distinct !DILexicalBlock(scope: !183, file: !3, line: 474, column: 9)
!189 = !DILocation(line: 475, column: 28, scope: !188)
!190 = !DILocation(line: 475, column: 32, scope: !188)
!191 = !DILocation(line: 475, column: 39, scope: !188)
!192 = !DILocation(line: 475, column: 13, scope: !188)
!193 = !DILocation(line: 476, column: 22, scope: !188)
!194 = !DILocation(line: 477, column: 13, scope: !188)
!195 = !DILocation(line: 477, column: 17, scope: !188)
!196 = !DILocation(line: 477, column: 30, scope: !188)
!197 = !DILocation(line: 478, column: 9, scope: !188)
!198 = distinct !{!198, !143, !199, !200}
!199 = !DILocation(line: 479, column: 5, scope: !123)
!200 = !{!"llvm.loop.mustprogress"}
!201 = !DILocation(line: 482, column: 9, scope: !202)
!202 = distinct !DILexicalBlock(scope: !123, file: !3, line: 482, column: 9)
!203 = !DILocation(line: 482, column: 9, scope: !123)
!204 = !DILocation(line: 483, column: 9, scope: !202)
!205 = !DILocation(line: 484, column: 1, scope: !123)
!206 = distinct !DISubprogram(name: "SHA256Guts", scope: !3, file: !3, line: 197, type: !207, scopeLine: 198, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!207 = !DISubroutineType(types: !208)
!208 = !{null, !70, !209}
!209 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!210 = !DILocalVariable(name: "sc", arg: 1, scope: !206, file: !3, line: 197, type: !70)
!211 = !DILocation(line: 197, column: 24, scope: !206)
!212 = !DILocalVariable(name: "cbuf", arg: 2, scope: !206, file: !3, line: 197, type: !209)
!213 = !DILocation(line: 197, column: 44, scope: !206)
!214 = !DILocalVariable(name: "buf", scope: !206, file: !3, line: 199, type: !215)
!215 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 2048, elements: !23)
!216 = !DILocation(line: 199, column: 14, scope: !206)
!217 = !DILocalVariable(name: "W", scope: !206, file: !3, line: 200, type: !218)
!218 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!219 = !DILocation(line: 200, column: 15, scope: !206)
!220 = !DILocalVariable(name: "W2", scope: !206, file: !3, line: 200, type: !218)
!221 = !DILocation(line: 200, column: 19, scope: !206)
!222 = !DILocalVariable(name: "W7", scope: !206, file: !3, line: 200, type: !218)
!223 = !DILocation(line: 200, column: 24, scope: !206)
!224 = !DILocalVariable(name: "W15", scope: !206, file: !3, line: 200, type: !218)
!225 = !DILocation(line: 200, column: 29, scope: !206)
!226 = !DILocalVariable(name: "W16", scope: !206, file: !3, line: 200, type: !218)
!227 = !DILocation(line: 200, column: 35, scope: !206)
!228 = !DILocalVariable(name: "a", scope: !206, file: !3, line: 201, type: !13)
!229 = !DILocation(line: 201, column: 14, scope: !206)
!230 = !DILocalVariable(name: "b", scope: !206, file: !3, line: 201, type: !13)
!231 = !DILocation(line: 201, column: 17, scope: !206)
!232 = !DILocalVariable(name: "c", scope: !206, file: !3, line: 201, type: !13)
!233 = !DILocation(line: 201, column: 20, scope: !206)
!234 = !DILocalVariable(name: "d", scope: !206, file: !3, line: 201, type: !13)
!235 = !DILocation(line: 201, column: 23, scope: !206)
!236 = !DILocalVariable(name: "e", scope: !206, file: !3, line: 201, type: !13)
!237 = !DILocation(line: 201, column: 26, scope: !206)
!238 = !DILocalVariable(name: "f", scope: !206, file: !3, line: 201, type: !13)
!239 = !DILocation(line: 201, column: 29, scope: !206)
!240 = !DILocalVariable(name: "g", scope: !206, file: !3, line: 201, type: !13)
!241 = !DILocation(line: 201, column: 32, scope: !206)
!242 = !DILocalVariable(name: "h", scope: !206, file: !3, line: 201, type: !13)
!243 = !DILocation(line: 201, column: 35, scope: !206)
!244 = !DILocalVariable(name: "t1", scope: !206, file: !3, line: 202, type: !13)
!245 = !DILocation(line: 202, column: 14, scope: !206)
!246 = !DILocalVariable(name: "t2", scope: !206, file: !3, line: 202, type: !13)
!247 = !DILocation(line: 202, column: 18, scope: !206)
!248 = !DILocalVariable(name: "Kp", scope: !206, file: !3, line: 203, type: !209)
!249 = !DILocation(line: 203, column: 21, scope: !206)
!250 = !DILocalVariable(name: "i", scope: !206, file: !3, line: 204, type: !47)
!251 = !DILocation(line: 204, column: 9, scope: !206)
!252 = !DILocation(line: 206, column: 9, scope: !206)
!253 = !DILocation(line: 206, column: 7, scope: !206)
!254 = !DILocation(line: 208, column: 12, scope: !255)
!255 = distinct !DILexicalBlock(scope: !206, file: !3, line: 208, column: 5)
!256 = !DILocation(line: 208, column: 10, scope: !255)
!257 = !DILocation(line: 208, column: 18, scope: !258)
!258 = distinct !DILexicalBlock(scope: !255, file: !3, line: 208, column: 5)
!259 = !DILocation(line: 208, column: 20, scope: !258)
!260 = !DILocation(line: 208, column: 5, scope: !255)
!261 = !DILocation(line: 210, column: 18, scope: !262)
!262 = distinct !DILexicalBlock(scope: !258, file: !3, line: 209, column: 5)
!263 = !DILocation(line: 210, column: 12, scope: !262)
!264 = !DILocation(line: 210, column: 16, scope: !262)
!265 = !DILocation(line: 211, column: 13, scope: !262)
!266 = !DILocation(line: 208, column: 27, scope: !258)
!267 = !DILocation(line: 208, column: 5, scope: !258)
!268 = distinct !{!268, !260, !269, !200}
!269 = !DILocation(line: 212, column: 5, scope: !255)
!270 = !DILocation(line: 214, column: 12, scope: !206)
!271 = !DILocation(line: 214, column: 9, scope: !206)
!272 = !DILocation(line: 215, column: 12, scope: !206)
!273 = !DILocation(line: 215, column: 9, scope: !206)
!274 = !DILocation(line: 216, column: 11, scope: !206)
!275 = !DILocation(line: 216, column: 8, scope: !206)
!276 = !DILocation(line: 217, column: 11, scope: !206)
!277 = !DILocation(line: 217, column: 8, scope: !206)
!278 = !DILocation(line: 219, column: 12, scope: !279)
!279 = distinct !DILexicalBlock(scope: !206, file: !3, line: 219, column: 5)
!280 = !DILocation(line: 219, column: 10, scope: !279)
!281 = !DILocation(line: 219, column: 18, scope: !282)
!282 = distinct !DILexicalBlock(scope: !279, file: !3, line: 219, column: 5)
!283 = !DILocation(line: 219, column: 20, scope: !282)
!284 = !DILocation(line: 219, column: 5, scope: !279)
!285 = !DILocation(line: 221, column: 18, scope: !286)
!286 = distinct !DILexicalBlock(scope: !282, file: !3, line: 220, column: 5)
!287 = !DILocation(line: 221, column: 36, scope: !286)
!288 = !DILocation(line: 221, column: 32, scope: !286)
!289 = !DILocation(line: 221, column: 30, scope: !286)
!290 = !DILocation(line: 221, column: 42, scope: !286)
!291 = !DILocation(line: 221, column: 40, scope: !286)
!292 = !DILocation(line: 221, column: 62, scope: !286)
!293 = !DILocation(line: 221, column: 57, scope: !286)
!294 = !DILocation(line: 221, column: 55, scope: !286)
!295 = !DILocation(line: 221, column: 12, scope: !286)
!296 = !DILocation(line: 221, column: 16, scope: !286)
!297 = !DILocation(line: 222, column: 11, scope: !286)
!298 = !DILocation(line: 223, column: 12, scope: !286)
!299 = !DILocation(line: 219, column: 27, scope: !282)
!300 = !DILocation(line: 219, column: 5, scope: !282)
!301 = distinct !{!301, !284, !302, !200}
!302 = !DILocation(line: 224, column: 5, scope: !279)
!303 = !DILocation(line: 226, column: 9, scope: !206)
!304 = !DILocation(line: 226, column: 13, scope: !206)
!305 = !DILocation(line: 226, column: 7, scope: !206)
!306 = !DILocation(line: 227, column: 9, scope: !206)
!307 = !DILocation(line: 227, column: 13, scope: !206)
!308 = !DILocation(line: 227, column: 7, scope: !206)
!309 = !DILocation(line: 228, column: 9, scope: !206)
!310 = !DILocation(line: 228, column: 13, scope: !206)
!311 = !DILocation(line: 228, column: 7, scope: !206)
!312 = !DILocation(line: 229, column: 9, scope: !206)
!313 = !DILocation(line: 229, column: 13, scope: !206)
!314 = !DILocation(line: 229, column: 7, scope: !206)
!315 = !DILocation(line: 230, column: 9, scope: !206)
!316 = !DILocation(line: 230, column: 13, scope: !206)
!317 = !DILocation(line: 230, column: 7, scope: !206)
!318 = !DILocation(line: 231, column: 9, scope: !206)
!319 = !DILocation(line: 231, column: 13, scope: !206)
!320 = !DILocation(line: 231, column: 7, scope: !206)
!321 = !DILocation(line: 232, column: 9, scope: !206)
!322 = !DILocation(line: 232, column: 13, scope: !206)
!323 = !DILocation(line: 232, column: 7, scope: !206)
!324 = !DILocation(line: 233, column: 9, scope: !206)
!325 = !DILocation(line: 233, column: 13, scope: !206)
!326 = !DILocation(line: 233, column: 7, scope: !206)
!327 = !DILocation(line: 235, column: 8, scope: !206)
!328 = !DILocation(line: 236, column: 9, scope: !206)
!329 = !DILocation(line: 236, column: 7, scope: !206)
!330 = !DILocation(line: 252, column: 12, scope: !331)
!331 = distinct !DILexicalBlock(scope: !206, file: !3, line: 252, column: 5)
!332 = !DILocation(line: 252, column: 10, scope: !331)
!333 = !DILocation(line: 252, column: 18, scope: !334)
!334 = distinct !DILexicalBlock(scope: !331, file: !3, line: 252, column: 5)
!335 = !DILocation(line: 252, column: 20, scope: !334)
!336 = !DILocation(line: 252, column: 5, scope: !331)
!337 = !DILocation(line: 254, column: 9, scope: !338)
!338 = distinct !DILexicalBlock(scope: !339, file: !3, line: 254, column: 9)
!339 = distinct !DILexicalBlock(scope: !334, file: !3, line: 253, column: 5)
!340 = !DILocation(line: 255, column: 9, scope: !341)
!341 = distinct !DILexicalBlock(scope: !339, file: !3, line: 255, column: 9)
!342 = !DILocation(line: 256, column: 9, scope: !343)
!343 = distinct !DILexicalBlock(scope: !339, file: !3, line: 256, column: 9)
!344 = !DILocation(line: 257, column: 9, scope: !345)
!345 = distinct !DILexicalBlock(scope: !339, file: !3, line: 257, column: 9)
!346 = !DILocation(line: 252, column: 27, scope: !334)
!347 = !DILocation(line: 252, column: 5, scope: !334)
!348 = distinct !{!348, !336, !349, !200}
!349 = !DILocation(line: 258, column: 5, scope: !331)
!350 = !DILocation(line: 396, column: 20, scope: !206)
!351 = !DILocation(line: 396, column: 5, scope: !206)
!352 = !DILocation(line: 396, column: 9, scope: !206)
!353 = !DILocation(line: 396, column: 17, scope: !206)
!354 = !DILocation(line: 397, column: 20, scope: !206)
!355 = !DILocation(line: 397, column: 5, scope: !206)
!356 = !DILocation(line: 397, column: 9, scope: !206)
!357 = !DILocation(line: 397, column: 17, scope: !206)
!358 = !DILocation(line: 398, column: 20, scope: !206)
!359 = !DILocation(line: 398, column: 5, scope: !206)
!360 = !DILocation(line: 398, column: 9, scope: !206)
!361 = !DILocation(line: 398, column: 17, scope: !206)
!362 = !DILocation(line: 399, column: 20, scope: !206)
!363 = !DILocation(line: 399, column: 5, scope: !206)
!364 = !DILocation(line: 399, column: 9, scope: !206)
!365 = !DILocation(line: 399, column: 17, scope: !206)
!366 = !DILocation(line: 400, column: 20, scope: !206)
!367 = !DILocation(line: 400, column: 5, scope: !206)
!368 = !DILocation(line: 400, column: 9, scope: !206)
!369 = !DILocation(line: 400, column: 17, scope: !206)
!370 = !DILocation(line: 401, column: 20, scope: !206)
!371 = !DILocation(line: 401, column: 5, scope: !206)
!372 = !DILocation(line: 401, column: 9, scope: !206)
!373 = !DILocation(line: 401, column: 17, scope: !206)
!374 = !DILocation(line: 402, column: 20, scope: !206)
!375 = !DILocation(line: 402, column: 5, scope: !206)
!376 = !DILocation(line: 402, column: 9, scope: !206)
!377 = !DILocation(line: 402, column: 17, scope: !206)
!378 = !DILocation(line: 403, column: 20, scope: !206)
!379 = !DILocation(line: 403, column: 5, scope: !206)
!380 = !DILocation(line: 403, column: 9, scope: !206)
!381 = !DILocation(line: 403, column: 17, scope: !206)
!382 = !DILocation(line: 404, column: 1, scope: !206)
!383 = distinct !DISubprogram(name: "burnStack", scope: !3, file: !3, line: 186, type: !384, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!384 = !DISubroutineType(types: !385)
!385 = !{null, !47}
!386 = !DILocalVariable(name: "size", arg: 1, scope: !383, file: !3, line: 186, type: !47)
!387 = !DILocation(line: 186, column: 15, scope: !383)
!388 = !DILocalVariable(name: "buf", scope: !383, file: !3, line: 188, type: !389)
!389 = !DICompositeType(tag: DW_TAG_array_type, baseType: !390, size: 1024, elements: !391)
!390 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!391 = !{!392}
!392 = !DISubrange(count: 128)
!393 = !DILocation(line: 188, column: 10, scope: !383)
!394 = !DILocation(line: 190, column: 5, scope: !383)
!395 = !DILocation(line: 191, column: 10, scope: !383)
!396 = !DILocation(line: 192, column: 9, scope: !397)
!397 = distinct !DILexicalBlock(scope: !383, file: !3, line: 192, column: 9)
!398 = !DILocation(line: 192, column: 14, scope: !397)
!399 = !DILocation(line: 192, column: 9, scope: !383)
!400 = !DILocation(line: 193, column: 19, scope: !397)
!401 = !DILocation(line: 193, column: 9, scope: !397)
!402 = !DILocation(line: 194, column: 1, scope: !383)
!403 = distinct !DISubprogram(name: "sha256_final", scope: !3, file: !3, line: 486, type: !404, scopeLine: 487, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!404 = !DISubroutineType(types: !405)
!405 = !{null, !70, !406}
!406 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!407 = !DILocalVariable(name: "sc", arg: 1, scope: !403, file: !3, line: 486, type: !70)
!408 = !DILocation(line: 486, column: 31, scope: !403)
!409 = !DILocalVariable(name: "hash", arg: 2, scope: !403, file: !3, line: 486, type: !406)
!410 = !DILocation(line: 486, column: 43, scope: !403)
!411 = !DILocalVariable(name: "bytesToPad", scope: !403, file: !3, line: 488, type: !13)
!412 = !DILocation(line: 488, column: 14, scope: !403)
!413 = !DILocalVariable(name: "lengthPad", scope: !403, file: !3, line: 489, type: !16)
!414 = !DILocation(line: 489, column: 14, scope: !403)
!415 = !DILocalVariable(name: "i", scope: !403, file: !3, line: 490, type: !47)
!416 = !DILocation(line: 490, column: 9, scope: !403)
!417 = !DILocation(line: 492, column: 25, scope: !403)
!418 = !DILocation(line: 492, column: 29, scope: !403)
!419 = !DILocation(line: 492, column: 23, scope: !403)
!420 = !DILocation(line: 492, column: 18, scope: !403)
!421 = !DILocation(line: 492, column: 16, scope: !403)
!422 = !DILocation(line: 493, column: 9, scope: !423)
!423 = distinct !DILexicalBlock(scope: !403, file: !3, line: 493, column: 9)
!424 = !DILocation(line: 493, column: 20, scope: !423)
!425 = !DILocation(line: 493, column: 9, scope: !403)
!426 = !DILocation(line: 494, column: 20, scope: !423)
!427 = !DILocation(line: 494, column: 9, scope: !423)
!428 = !DILocation(line: 496, column: 17, scope: !403)
!429 = !DILocation(line: 496, column: 15, scope: !403)
!430 = !DILocation(line: 498, column: 19, scope: !403)
!431 = !DILocation(line: 498, column: 32, scope: !403)
!432 = !DILocation(line: 498, column: 5, scope: !403)
!433 = !DILocation(line: 499, column: 19, scope: !403)
!434 = !DILocation(line: 499, column: 23, scope: !403)
!435 = !DILocation(line: 499, column: 5, scope: !403)
!436 = !DILocation(line: 501, column: 9, scope: !437)
!437 = distinct !DILexicalBlock(scope: !403, file: !3, line: 501, column: 9)
!438 = !DILocation(line: 501, column: 9, scope: !403)
!439 = !DILocation(line: 503, column: 16, scope: !440)
!440 = distinct !DILexicalBlock(scope: !441, file: !3, line: 503, column: 9)
!441 = distinct !DILexicalBlock(scope: !437, file: !3, line: 502, column: 5)
!442 = !DILocation(line: 503, column: 14, scope: !440)
!443 = !DILocation(line: 503, column: 21, scope: !444)
!444 = distinct !DILexicalBlock(scope: !440, file: !3, line: 503, column: 9)
!445 = !DILocation(line: 503, column: 23, scope: !444)
!446 = !DILocation(line: 503, column: 9, scope: !440)
!447 = !DILocation(line: 508, column: 33, scope: !448)
!448 = distinct !DILexicalBlock(scope: !444, file: !3, line: 504, column: 9)
!449 = !DILocation(line: 508, column: 37, scope: !448)
!450 = !DILocation(line: 508, column: 42, scope: !448)
!451 = !DILocation(line: 508, column: 45, scope: !448)
!452 = !DILocation(line: 508, column: 23, scope: !448)
!453 = !DILocation(line: 508, column: 13, scope: !448)
!454 = !DILocation(line: 508, column: 21, scope: !448)
!455 = !DILocation(line: 509, column: 33, scope: !448)
!456 = !DILocation(line: 509, column: 37, scope: !448)
!457 = !DILocation(line: 509, column: 42, scope: !448)
!458 = !DILocation(line: 509, column: 45, scope: !448)
!459 = !DILocation(line: 509, column: 23, scope: !448)
!460 = !DILocation(line: 509, column: 13, scope: !448)
!461 = !DILocation(line: 509, column: 21, scope: !448)
!462 = !DILocation(line: 510, column: 33, scope: !448)
!463 = !DILocation(line: 510, column: 37, scope: !448)
!464 = !DILocation(line: 510, column: 42, scope: !448)
!465 = !DILocation(line: 510, column: 45, scope: !448)
!466 = !DILocation(line: 510, column: 23, scope: !448)
!467 = !DILocation(line: 510, column: 13, scope: !448)
!468 = !DILocation(line: 510, column: 21, scope: !448)
!469 = !DILocation(line: 511, column: 32, scope: !448)
!470 = !DILocation(line: 511, column: 36, scope: !448)
!471 = !DILocation(line: 511, column: 41, scope: !448)
!472 = !DILocation(line: 511, column: 23, scope: !448)
!473 = !DILocation(line: 511, column: 13, scope: !448)
!474 = !DILocation(line: 511, column: 21, scope: !448)
!475 = !DILocation(line: 513, column: 18, scope: !448)
!476 = !DILocation(line: 503, column: 45, scope: !444)
!477 = !DILocation(line: 503, column: 9, scope: !444)
!478 = distinct !{!478, !446, !479, !200}
!479 = !DILocation(line: 514, column: 9, scope: !440)
!480 = !DILocation(line: 516, column: 1, scope: !403)
!481 = distinct !DISubprogram(name: "_byteswap64", scope: !3, file: !3, line: 102, type: !482, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!482 = !DISubroutineType(types: !483)
!483 = !{!16, !16}
!484 = !DILocalVariable(name: "x", arg: 1, scope: !481, file: !3, line: 102, type: !16)
!485 = !DILocation(line: 102, column: 45, scope: !481)
!486 = !DILocalVariable(name: "a", scope: !481, file: !3, line: 104, type: !13)
!487 = !DILocation(line: 104, column: 14, scope: !481)
!488 = !DILocation(line: 104, column: 18, scope: !481)
!489 = !DILocation(line: 104, column: 20, scope: !481)
!490 = !DILocalVariable(name: "b", scope: !481, file: !3, line: 105, type: !13)
!491 = !DILocation(line: 105, column: 14, scope: !481)
!492 = !DILocation(line: 105, column: 28, scope: !481)
!493 = !DILocation(line: 105, column: 18, scope: !481)
!494 = !DILocation(line: 106, column: 23, scope: !481)
!495 = !DILocation(line: 106, column: 35, scope: !481)
!496 = !DILocation(line: 106, column: 54, scope: !481)
!497 = !DILocation(line: 106, column: 42, scope: !481)
!498 = !DILocation(line: 106, column: 5, scope: !481)
!499 = distinct !DISubprogram(name: "code", scope: !30, file: !30, line: 10, type: !500, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !29, retainedNodes: !4)
!500 = !DISubroutineType(types: !501)
!501 = !{null, !218, !218}
!502 = !DILocalVariable(name: "v", arg: 1, scope: !499, file: !30, line: 10, type: !218)
!503 = !DILocation(line: 10, column: 21, scope: !499)
!504 = !DILocalVariable(name: "k", arg: 2, scope: !499, file: !30, line: 10, type: !218)
!505 = !DILocation(line: 10, column: 34, scope: !499)
!506 = !DILocalVariable(name: "v0", scope: !499, file: !30, line: 11, type: !13)
!507 = !DILocation(line: 11, column: 14, scope: !499)
!508 = !DILocation(line: 11, column: 19, scope: !499)
!509 = !DILocalVariable(name: "v1", scope: !499, file: !30, line: 11, type: !13)
!510 = !DILocation(line: 11, column: 25, scope: !499)
!511 = !DILocation(line: 11, column: 30, scope: !499)
!512 = !DILocalVariable(name: "sum", scope: !499, file: !30, line: 12, type: !13)
!513 = !DILocation(line: 12, column: 14, scope: !499)
!514 = !DILocalVariable(name: "delta", scope: !499, file: !30, line: 12, type: !13)
!515 = !DILocation(line: 12, column: 23, scope: !499)
!516 = !DILocalVariable(name: "i", scope: !517, file: !30, line: 13, type: !47)
!517 = distinct !DILexicalBlock(scope: !499, file: !30, line: 13, column: 5)
!518 = !DILocation(line: 13, column: 14, scope: !517)
!519 = !DILocation(line: 13, column: 10, scope: !517)
!520 = !DILocation(line: 13, column: 21, scope: !521)
!521 = distinct !DILexicalBlock(scope: !517, file: !30, line: 13, column: 5)
!522 = !DILocation(line: 13, column: 23, scope: !521)
!523 = !DILocation(line: 13, column: 5, scope: !517)
!524 = !DILocation(line: 14, column: 16, scope: !525)
!525 = distinct !DILexicalBlock(scope: !521, file: !30, line: 13, column: 34)
!526 = !DILocation(line: 14, column: 13, scope: !525)
!527 = !DILocation(line: 15, column: 17, scope: !525)
!528 = !DILocation(line: 15, column: 20, scope: !525)
!529 = !DILocation(line: 15, column: 28, scope: !525)
!530 = !DILocation(line: 15, column: 26, scope: !525)
!531 = !DILocation(line: 15, column: 37, scope: !525)
!532 = !DILocation(line: 15, column: 42, scope: !525)
!533 = !DILocation(line: 15, column: 40, scope: !525)
!534 = !DILocation(line: 15, column: 34, scope: !525)
!535 = !DILocation(line: 15, column: 51, scope: !525)
!536 = !DILocation(line: 15, column: 54, scope: !525)
!537 = !DILocation(line: 15, column: 62, scope: !525)
!538 = !DILocation(line: 15, column: 60, scope: !525)
!539 = !DILocation(line: 15, column: 47, scope: !525)
!540 = !DILocation(line: 15, column: 12, scope: !525)
!541 = !DILocation(line: 16, column: 17, scope: !525)
!542 = !DILocation(line: 16, column: 20, scope: !525)
!543 = !DILocation(line: 16, column: 28, scope: !525)
!544 = !DILocation(line: 16, column: 26, scope: !525)
!545 = !DILocation(line: 16, column: 37, scope: !525)
!546 = !DILocation(line: 16, column: 42, scope: !525)
!547 = !DILocation(line: 16, column: 40, scope: !525)
!548 = !DILocation(line: 16, column: 34, scope: !525)
!549 = !DILocation(line: 16, column: 51, scope: !525)
!550 = !DILocation(line: 16, column: 54, scope: !525)
!551 = !DILocation(line: 16, column: 62, scope: !525)
!552 = !DILocation(line: 16, column: 60, scope: !525)
!553 = !DILocation(line: 16, column: 47, scope: !525)
!554 = !DILocation(line: 16, column: 12, scope: !525)
!555 = !DILocation(line: 13, column: 30, scope: !521)
!556 = !DILocation(line: 13, column: 5, scope: !521)
!557 = distinct !{!557, !523, !558, !200}
!558 = !DILocation(line: 17, column: 5, scope: !517)
!559 = !DILocation(line: 18, column: 12, scope: !499)
!560 = !DILocation(line: 18, column: 5, scope: !499)
!561 = !DILocation(line: 18, column: 10, scope: !499)
!562 = !DILocation(line: 19, column: 12, scope: !499)
!563 = !DILocation(line: 19, column: 5, scope: !499)
!564 = !DILocation(line: 19, column: 10, scope: !499)
!565 = !DILocation(line: 20, column: 1, scope: !499)
!566 = distinct !DISubprogram(name: "decode", scope: !30, file: !30, line: 22, type: !500, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !29, retainedNodes: !4)
!567 = !DILocalVariable(name: "v", arg: 1, scope: !566, file: !30, line: 22, type: !218)
!568 = !DILocation(line: 22, column: 23, scope: !566)
!569 = !DILocalVariable(name: "k", arg: 2, scope: !566, file: !30, line: 22, type: !218)
!570 = !DILocation(line: 22, column: 36, scope: !566)
!571 = !DILocalVariable(name: "v0", scope: !566, file: !30, line: 23, type: !13)
!572 = !DILocation(line: 23, column: 14, scope: !566)
!573 = !DILocation(line: 23, column: 19, scope: !566)
!574 = !DILocalVariable(name: "v1", scope: !566, file: !30, line: 23, type: !13)
!575 = !DILocation(line: 23, column: 25, scope: !566)
!576 = !DILocation(line: 23, column: 30, scope: !566)
!577 = !DILocalVariable(name: "sum", scope: !566, file: !30, line: 24, type: !13)
!578 = !DILocation(line: 24, column: 14, scope: !566)
!579 = !DILocalVariable(name: "delta", scope: !566, file: !30, line: 24, type: !13)
!580 = !DILocation(line: 24, column: 37, scope: !566)
!581 = !DILocalVariable(name: "i", scope: !582, file: !30, line: 25, type: !47)
!582 = distinct !DILexicalBlock(scope: !566, file: !30, line: 25, column: 5)
!583 = !DILocation(line: 25, column: 14, scope: !582)
!584 = !DILocation(line: 25, column: 10, scope: !582)
!585 = !DILocation(line: 25, column: 21, scope: !586)
!586 = distinct !DILexicalBlock(scope: !582, file: !30, line: 25, column: 5)
!587 = !DILocation(line: 25, column: 23, scope: !586)
!588 = !DILocation(line: 25, column: 5, scope: !582)
!589 = !DILocation(line: 26, column: 17, scope: !590)
!590 = distinct !DILexicalBlock(scope: !586, file: !30, line: 25, column: 34)
!591 = !DILocation(line: 26, column: 20, scope: !590)
!592 = !DILocation(line: 26, column: 28, scope: !590)
!593 = !DILocation(line: 26, column: 26, scope: !590)
!594 = !DILocation(line: 26, column: 37, scope: !590)
!595 = !DILocation(line: 26, column: 42, scope: !590)
!596 = !DILocation(line: 26, column: 40, scope: !590)
!597 = !DILocation(line: 26, column: 34, scope: !590)
!598 = !DILocation(line: 26, column: 51, scope: !590)
!599 = !DILocation(line: 26, column: 54, scope: !590)
!600 = !DILocation(line: 26, column: 62, scope: !590)
!601 = !DILocation(line: 26, column: 60, scope: !590)
!602 = !DILocation(line: 26, column: 47, scope: !590)
!603 = !DILocation(line: 26, column: 12, scope: !590)
!604 = !DILocation(line: 27, column: 17, scope: !590)
!605 = !DILocation(line: 27, column: 20, scope: !590)
!606 = !DILocation(line: 27, column: 28, scope: !590)
!607 = !DILocation(line: 27, column: 26, scope: !590)
!608 = !DILocation(line: 27, column: 37, scope: !590)
!609 = !DILocation(line: 27, column: 42, scope: !590)
!610 = !DILocation(line: 27, column: 40, scope: !590)
!611 = !DILocation(line: 27, column: 34, scope: !590)
!612 = !DILocation(line: 27, column: 51, scope: !590)
!613 = !DILocation(line: 27, column: 54, scope: !590)
!614 = !DILocation(line: 27, column: 62, scope: !590)
!615 = !DILocation(line: 27, column: 60, scope: !590)
!616 = !DILocation(line: 27, column: 47, scope: !590)
!617 = !DILocation(line: 27, column: 12, scope: !590)
!618 = !DILocation(line: 28, column: 16, scope: !590)
!619 = !DILocation(line: 28, column: 13, scope: !590)
!620 = !DILocation(line: 25, column: 30, scope: !586)
!621 = !DILocation(line: 25, column: 5, scope: !586)
!622 = distinct !{!622, !588, !623, !200}
!623 = !DILocation(line: 29, column: 5, scope: !582)
!624 = !DILocation(line: 30, column: 12, scope: !566)
!625 = !DILocation(line: 30, column: 5, scope: !566)
!626 = !DILocation(line: 30, column: 10, scope: !566)
!627 = !DILocation(line: 31, column: 12, scope: !566)
!628 = !DILocation(line: 31, column: 5, scope: !566)
!629 = !DILocation(line: 31, column: 10, scope: !566)
!630 = !DILocation(line: 32, column: 1, scope: !566)
!631 = distinct !DISubprogram(name: "benchmark_main", scope: !30, file: !30, line: 35, type: !632, scopeLine: 35, spFlags: DISPFlagDefinition, unit: !29, retainedNodes: !4)
!632 = !DISubroutineType(types: !633)
!633 = !{null}
!634 = !DILocalVariable(name: "key", scope: !631, file: !30, line: 36, type: !635)
!635 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 128, elements: !636)
!636 = !{!637}
!637 = !DISubrange(count: 4)
!638 = !DILocation(line: 36, column: 14, scope: !631)
!639 = !DILocalVariable(name: "num_blocks", scope: !631, file: !30, line: 37, type: !47)
!640 = !DILocation(line: 37, column: 9, scope: !631)
!641 = !DILocalVariable(name: "i", scope: !642, file: !30, line: 39, type: !47)
!642 = distinct !DILexicalBlock(scope: !631, file: !30, line: 39, column: 5)
!643 = !DILocation(line: 39, column: 14, scope: !642)
!644 = !DILocation(line: 39, column: 10, scope: !642)
!645 = !DILocation(line: 39, column: 21, scope: !646)
!646 = distinct !DILexicalBlock(scope: !642, file: !30, line: 39, column: 5)
!647 = !DILocation(line: 39, column: 25, scope: !646)
!648 = !DILocation(line: 39, column: 23, scope: !646)
!649 = !DILocation(line: 39, column: 5, scope: !642)
!650 = !DILocalVariable(name: "block", scope: !651, file: !30, line: 40, type: !652)
!651 = distinct !DILexicalBlock(scope: !646, file: !30, line: 39, column: 42)
!652 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 64, elements: !653)
!653 = !{!654}
!654 = !DISubrange(count: 2)
!655 = !DILocation(line: 40, column: 18, scope: !651)
!656 = !DILocation(line: 43, column: 20, scope: !651)
!657 = !DILocation(line: 43, column: 9, scope: !651)
!658 = !DILocation(line: 43, column: 18, scope: !651)
!659 = !DILocation(line: 44, column: 20, scope: !651)
!660 = !DILocation(line: 44, column: 9, scope: !651)
!661 = !DILocation(line: 44, column: 18, scope: !651)
!662 = !DILocation(line: 46, column: 14, scope: !651)
!663 = !DILocation(line: 46, column: 21, scope: !651)
!664 = !DILocation(line: 46, column: 9, scope: !651)
!665 = !DILocation(line: 48, column: 22, scope: !651)
!666 = !DILocation(line: 48, column: 9, scope: !651)
!667 = !DILocation(line: 49, column: 22, scope: !651)
!668 = !DILocation(line: 49, column: 9, scope: !651)
!669 = !DILocation(line: 51, column: 16, scope: !651)
!670 = !DILocation(line: 51, column: 23, scope: !651)
!671 = !DILocation(line: 51, column: 9, scope: !651)
!672 = !DILocation(line: 53, column: 22, scope: !651)
!673 = !DILocation(line: 53, column: 9, scope: !651)
!674 = !DILocation(line: 54, column: 22, scope: !651)
!675 = !DILocation(line: 54, column: 9, scope: !651)
!676 = !DILocation(line: 39, column: 38, scope: !646)
!677 = !DILocation(line: 39, column: 5, scope: !646)
!678 = distinct !{!678, !649, !679, !200}
!679 = !DILocation(line: 55, column: 5, scope: !642)
!680 = !DILocation(line: 56, column: 5, scope: !631)
!681 = distinct !DISubprogram(name: "memcpy", scope: !682, file: !682, line: 12, type: !683, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !31, retainedNodes: !4)
!682 = !DIFile(filename: "klee_src/runtime/Freestanding/memcpy.c", directory: "/tmp")
!683 = !DISubroutineType(types: !684)
!684 = !{!685, !685, !126, !686}
!685 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!686 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !687, line: 46, baseType: !18)
!687 = !DIFile(filename: "llvm-130-install_O_D_A/lib/clang/13.0.1/include/stddef.h", directory: "/tmp")
!688 = !DILocalVariable(name: "destaddr", arg: 1, scope: !681, file: !682, line: 12, type: !685)
!689 = !DILocation(line: 12, column: 20, scope: !681)
!690 = !DILocalVariable(name: "srcaddr", arg: 2, scope: !681, file: !682, line: 12, type: !126)
!691 = !DILocation(line: 12, column: 42, scope: !681)
!692 = !DILocalVariable(name: "len", arg: 3, scope: !681, file: !682, line: 12, type: !686)
!693 = !DILocation(line: 12, column: 58, scope: !681)
!694 = !DILocalVariable(name: "dest", scope: !681, file: !682, line: 13, type: !695)
!695 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !390, size: 64)
!696 = !DILocation(line: 13, column: 9, scope: !681)
!697 = !DILocation(line: 13, column: 16, scope: !681)
!698 = !DILocalVariable(name: "src", scope: !681, file: !682, line: 14, type: !699)
!699 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !700, size: 64)
!700 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !390)
!701 = !DILocation(line: 14, column: 15, scope: !681)
!702 = !DILocation(line: 14, column: 21, scope: !681)
!703 = !DILocation(line: 16, column: 3, scope: !681)
!704 = !DILocation(line: 16, column: 13, scope: !681)
!705 = !DILocation(line: 16, column: 16, scope: !681)
!706 = !DILocation(line: 17, column: 19, scope: !681)
!707 = !DILocation(line: 17, column: 15, scope: !681)
!708 = !DILocation(line: 17, column: 10, scope: !681)
!709 = !DILocation(line: 17, column: 13, scope: !681)
!710 = distinct !{!710, !703, !706, !200}
!711 = !DILocation(line: 18, column: 10, scope: !681)
!712 = !DILocation(line: 18, column: 3, scope: !681)
!713 = distinct !DISubprogram(name: "memset", scope: !714, file: !714, line: 12, type: !715, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !33, retainedNodes: !4)
!714 = !DIFile(filename: "klee_src/runtime/Freestanding/memset.c", directory: "/tmp")
!715 = !DISubroutineType(types: !716)
!716 = !{!685, !685, !47, !686}
!717 = !DILocalVariable(name: "dst", arg: 1, scope: !713, file: !714, line: 12, type: !685)
!718 = !DILocation(line: 12, column: 20, scope: !713)
!719 = !DILocalVariable(name: "s", arg: 2, scope: !713, file: !714, line: 12, type: !47)
!720 = !DILocation(line: 12, column: 29, scope: !713)
!721 = !DILocalVariable(name: "count", arg: 3, scope: !713, file: !714, line: 12, type: !686)
!722 = !DILocation(line: 12, column: 39, scope: !713)
!723 = !DILocalVariable(name: "a", scope: !713, file: !714, line: 13, type: !695)
!724 = !DILocation(line: 13, column: 9, scope: !713)
!725 = !DILocation(line: 13, column: 13, scope: !713)
!726 = !DILocation(line: 14, column: 3, scope: !713)
!727 = !DILocation(line: 14, column: 15, scope: !713)
!728 = !DILocation(line: 14, column: 18, scope: !713)
!729 = !DILocation(line: 15, column: 12, scope: !713)
!730 = !DILocation(line: 15, column: 7, scope: !713)
!731 = !DILocation(line: 15, column: 10, scope: !713)
!732 = distinct !{!732, !726, !729, !200}
!733 = !DILocation(line: 16, column: 10, scope: !713)
!734 = !DILocation(line: 16, column: 3, scope: !713)
