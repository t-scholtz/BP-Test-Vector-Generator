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
  call void @llvm.dbg.declare(metadata i32* %a, metadata !46, metadata !DIExpression()), !dbg !47
  %0 = bitcast i32* %a to i8*, !dbg !48
  call void @klee_make_symbolic(i8* %0, i64 4, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str, i64 0, i64 0)), !dbg !49
  %1 = load i32, i32* %a, align 4, !dbg !50
  ret i32 %1, !dbg !51
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local void @klee_make_symbolic(i8*, i64, i8*) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @putchar_uart(i32 %value) #0 !dbg !52 {
entry:
  %value.addr = alloca i32, align 4
  store i32 %value, i32* %value.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %value.addr, metadata !55, metadata !DIExpression()), !dbg !56
  %0 = load i32, i32* %value.addr, align 4, !dbg !57
  call void (i8*, ...) @klee_print_expr(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @.str.1, i64 0, i64 0), i32 %0), !dbg !58
  ret void, !dbg !59
}

declare dso_local void @klee_print_expr(i8*, ...) #2

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !60 {
entry:
  %call = call i32 @benchmark_main(), !dbg !61
  ret i32 0, !dbg !62
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @sha256_init(%struct._SHA256Context* %sc) #0 !dbg !63 {
entry:
  %sc.addr = alloca %struct._SHA256Context*, align 8
  store %struct._SHA256Context* %sc, %struct._SHA256Context** %sc.addr, align 8
  call void @llvm.dbg.declare(metadata %struct._SHA256Context** %sc.addr, metadata !86, metadata !DIExpression()), !dbg !87
  %0 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !88
  %totalLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %0, i32 0, i32 0, !dbg !89
  store i64 0, i64* %totalLength, align 8, !dbg !90
  %1 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !91
  %hash = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %1, i32 0, i32 1, !dbg !92
  %arrayidx = getelementptr inbounds [8 x i32], [8 x i32]* %hash, i64 0, i64 0, !dbg !91
  store i32 1779033703, i32* %arrayidx, align 8, !dbg !93
  %2 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !94
  %hash1 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %2, i32 0, i32 1, !dbg !95
  %arrayidx2 = getelementptr inbounds [8 x i32], [8 x i32]* %hash1, i64 0, i64 1, !dbg !94
  store i32 -1150833019, i32* %arrayidx2, align 4, !dbg !96
  %3 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !97
  %hash3 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %3, i32 0, i32 1, !dbg !98
  %arrayidx4 = getelementptr inbounds [8 x i32], [8 x i32]* %hash3, i64 0, i64 2, !dbg !97
  store i32 1013904242, i32* %arrayidx4, align 8, !dbg !99
  %4 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !100
  %hash5 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %4, i32 0, i32 1, !dbg !101
  %arrayidx6 = getelementptr inbounds [8 x i32], [8 x i32]* %hash5, i64 0, i64 3, !dbg !100
  store i32 -1521486534, i32* %arrayidx6, align 4, !dbg !102
  %5 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !103
  %hash7 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %5, i32 0, i32 1, !dbg !104
  %arrayidx8 = getelementptr inbounds [8 x i32], [8 x i32]* %hash7, i64 0, i64 4, !dbg !103
  store i32 1359893119, i32* %arrayidx8, align 8, !dbg !105
  %6 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !106
  %hash9 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %6, i32 0, i32 1, !dbg !107
  %arrayidx10 = getelementptr inbounds [8 x i32], [8 x i32]* %hash9, i64 0, i64 5, !dbg !106
  store i32 -1694144372, i32* %arrayidx10, align 4, !dbg !108
  %7 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !109
  %hash11 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %7, i32 0, i32 1, !dbg !110
  %arrayidx12 = getelementptr inbounds [8 x i32], [8 x i32]* %hash11, i64 0, i64 6, !dbg !109
  store i32 528734635, i32* %arrayidx12, align 8, !dbg !111
  %8 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !112
  %hash13 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %8, i32 0, i32 1, !dbg !113
  %arrayidx14 = getelementptr inbounds [8 x i32], [8 x i32]* %hash13, i64 0, i64 7, !dbg !112
  store i32 1541459225, i32* %arrayidx14, align 4, !dbg !114
  %9 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !115
  %bufferLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %9, i32 0, i32 2, !dbg !116
  store i32 0, i32* %bufferLength, align 8, !dbg !117
  ret void, !dbg !118
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @sha256_update(%struct._SHA256Context* %sc, i8* %vdata, i32 %len) #0 !dbg !119 {
entry:
  %sc.addr = alloca %struct._SHA256Context*, align 8
  %vdata.addr = alloca i8*, align 8
  %len.addr = alloca i32, align 4
  %data = alloca i8*, align 8
  %bufferBytesLeft = alloca i32, align 4
  %bytesToCopy = alloca i32, align 4
  %needBurn = alloca i32, align 4
  store %struct._SHA256Context* %sc, %struct._SHA256Context** %sc.addr, align 8
  call void @llvm.dbg.declare(metadata %struct._SHA256Context** %sc.addr, metadata !124, metadata !DIExpression()), !dbg !125
  store i8* %vdata, i8** %vdata.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %vdata.addr, metadata !126, metadata !DIExpression()), !dbg !127
  store i32 %len, i32* %len.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %len.addr, metadata !128, metadata !DIExpression()), !dbg !129
  call void @llvm.dbg.declare(metadata i8** %data, metadata !130, metadata !DIExpression()), !dbg !131
  %0 = load i8*, i8** %vdata.addr, align 8, !dbg !132
  store i8* %0, i8** %data, align 8, !dbg !131
  call void @llvm.dbg.declare(metadata i32* %bufferBytesLeft, metadata !133, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.declare(metadata i32* %bytesToCopy, metadata !135, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.declare(metadata i32* %needBurn, metadata !137, metadata !DIExpression()), !dbg !138
  store i32 0, i32* %needBurn, align 4, !dbg !138
  br label %while.cond, !dbg !139

while.cond:                                       ; preds = %if.end16, %entry
  %1 = load i32, i32* %len.addr, align 4, !dbg !140
  %tobool = icmp ne i32 %1, 0, !dbg !139
  br i1 %tobool, label %while.body, label %while.end, !dbg !139

while.body:                                       ; preds = %while.cond
  %2 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !141
  %bufferLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %2, i32 0, i32 2, !dbg !143
  %3 = load i32, i32* %bufferLength, align 8, !dbg !143
  %conv = zext i32 %3 to i64, !dbg !141
  %sub = sub nsw i64 64, %conv, !dbg !144
  %conv1 = trunc i64 %sub to i32, !dbg !145
  store i32 %conv1, i32* %bufferBytesLeft, align 4, !dbg !146
  %4 = load i32, i32* %bufferBytesLeft, align 4, !dbg !147
  store i32 %4, i32* %bytesToCopy, align 4, !dbg !148
  %5 = load i32, i32* %bytesToCopy, align 4, !dbg !149
  %6 = load i32, i32* %len.addr, align 4, !dbg !151
  %cmp = icmp ugt i32 %5, %6, !dbg !152
  br i1 %cmp, label %if.then, label %if.end, !dbg !153

if.then:                                          ; preds = %while.body
  %7 = load i32, i32* %len.addr, align 4, !dbg !154
  store i32 %7, i32* %bytesToCopy, align 4, !dbg !155
  br label %if.end, !dbg !156

if.end:                                           ; preds = %if.then, %while.body
  %8 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !157
  %buffer = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %8, i32 0, i32 3, !dbg !158
  %bytes = bitcast %union.anon* %buffer to [64 x i8]*, !dbg !159
  %9 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !160
  %bufferLength3 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %9, i32 0, i32 2, !dbg !161
  %10 = load i32, i32* %bufferLength3, align 8, !dbg !161
  %idxprom = zext i32 %10 to i64, !dbg !157
  %arrayidx = getelementptr inbounds [64 x i8], [64 x i8]* %bytes, i64 0, i64 %idxprom, !dbg !157
  %11 = load i8*, i8** %data, align 8, !dbg !162
  %12 = load i32, i32* %bytesToCopy, align 4, !dbg !163
  %conv4 = zext i32 %12 to i64, !dbg !163
  %13 = call i8* @memcpy(i8* %arrayidx, i8* %11, i64 %conv4), !dbg !164
  %14 = load i32, i32* %bytesToCopy, align 4, !dbg !165
  %conv5 = zext i32 %14 to i64, !dbg !165
  %mul = mul nsw i64 %conv5, 8, !dbg !166
  %15 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !167
  %totalLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %15, i32 0, i32 0, !dbg !168
  %16 = load i64, i64* %totalLength, align 8, !dbg !169
  %add = add i64 %16, %mul, !dbg !169
  store i64 %add, i64* %totalLength, align 8, !dbg !169
  %17 = load i32, i32* %bytesToCopy, align 4, !dbg !170
  %18 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !171
  %bufferLength6 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %18, i32 0, i32 2, !dbg !172
  %19 = load i32, i32* %bufferLength6, align 8, !dbg !173
  %add7 = add i32 %19, %17, !dbg !173
  store i32 %add7, i32* %bufferLength6, align 8, !dbg !173
  %20 = load i32, i32* %bytesToCopy, align 4, !dbg !174
  %21 = load i8*, i8** %data, align 8, !dbg !175
  %idx.ext = zext i32 %20 to i64, !dbg !175
  %add.ptr = getelementptr inbounds i8, i8* %21, i64 %idx.ext, !dbg !175
  store i8* %add.ptr, i8** %data, align 8, !dbg !175
  %22 = load i32, i32* %bytesToCopy, align 4, !dbg !176
  %23 = load i32, i32* %len.addr, align 4, !dbg !177
  %sub8 = sub i32 %23, %22, !dbg !177
  store i32 %sub8, i32* %len.addr, align 4, !dbg !177
  %24 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !178
  %bufferLength9 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %24, i32 0, i32 2, !dbg !180
  %25 = load i32, i32* %bufferLength9, align 8, !dbg !180
  %conv10 = zext i32 %25 to i64, !dbg !178
  %cmp11 = icmp eq i64 %conv10, 64, !dbg !181
  br i1 %cmp11, label %if.then13, label %if.end16, !dbg !182

if.then13:                                        ; preds = %if.end
  %26 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !183
  %27 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !185
  %buffer14 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %27, i32 0, i32 3, !dbg !186
  %words = bitcast %union.anon* %buffer14 to [16 x i32]*, !dbg !187
  %arraydecay = getelementptr inbounds [16 x i32], [16 x i32]* %words, i64 0, i64 0, !dbg !185
  call void @SHA256Guts(%struct._SHA256Context* %26, i32* %arraydecay), !dbg !188
  store i32 1, i32* %needBurn, align 4, !dbg !189
  %28 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !190
  %bufferLength15 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %28, i32 0, i32 2, !dbg !191
  store i32 0, i32* %bufferLength15, align 8, !dbg !192
  br label %if.end16, !dbg !193

if.end16:                                         ; preds = %if.then13, %if.end
  br label %while.cond, !dbg !139, !llvm.loop !194

while.end:                                        ; preds = %while.cond
  %29 = load i32, i32* %needBurn, align 4, !dbg !197
  %tobool17 = icmp ne i32 %29, 0, !dbg !197
  br i1 %tobool17, label %if.then18, label %if.end19, !dbg !199

if.then18:                                        ; preds = %while.end
  call void @burnStack(i32 348), !dbg !200
  br label %if.end19, !dbg !200

if.end19:                                         ; preds = %if.then18, %while.end
  ret void, !dbg !201
}

; Function Attrs: argmemonly nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i64, i1 immarg) #3

; Function Attrs: noinline nounwind uwtable
define internal void @SHA256Guts(%struct._SHA256Context* %sc, i32* %cbuf) #0 !dbg !202 {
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
  call void @llvm.dbg.declare(metadata %struct._SHA256Context** %sc.addr, metadata !206, metadata !DIExpression()), !dbg !207
  store i32* %cbuf, i32** %cbuf.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %cbuf.addr, metadata !208, metadata !DIExpression()), !dbg !209
  call void @llvm.dbg.declare(metadata [64 x i32]* %buf, metadata !210, metadata !DIExpression()), !dbg !212
  call void @llvm.dbg.declare(metadata i32** %W, metadata !213, metadata !DIExpression()), !dbg !215
  call void @llvm.dbg.declare(metadata i32** %W2, metadata !216, metadata !DIExpression()), !dbg !217
  call void @llvm.dbg.declare(metadata i32** %W7, metadata !218, metadata !DIExpression()), !dbg !219
  call void @llvm.dbg.declare(metadata i32** %W15, metadata !220, metadata !DIExpression()), !dbg !221
  call void @llvm.dbg.declare(metadata i32** %W16, metadata !222, metadata !DIExpression()), !dbg !223
  call void @llvm.dbg.declare(metadata i32* %a, metadata !224, metadata !DIExpression()), !dbg !225
  call void @llvm.dbg.declare(metadata i32* %b, metadata !226, metadata !DIExpression()), !dbg !227
  call void @llvm.dbg.declare(metadata i32* %c, metadata !228, metadata !DIExpression()), !dbg !229
  call void @llvm.dbg.declare(metadata i32* %d, metadata !230, metadata !DIExpression()), !dbg !231
  call void @llvm.dbg.declare(metadata i32* %e, metadata !232, metadata !DIExpression()), !dbg !233
  call void @llvm.dbg.declare(metadata i32* %f, metadata !234, metadata !DIExpression()), !dbg !235
  call void @llvm.dbg.declare(metadata i32* %g, metadata !236, metadata !DIExpression()), !dbg !237
  call void @llvm.dbg.declare(metadata i32* %h, metadata !238, metadata !DIExpression()), !dbg !239
  call void @llvm.dbg.declare(metadata i32* %t1, metadata !240, metadata !DIExpression()), !dbg !241
  call void @llvm.dbg.declare(metadata i32* %t2, metadata !242, metadata !DIExpression()), !dbg !243
  call void @llvm.dbg.declare(metadata i32** %Kp, metadata !244, metadata !DIExpression()), !dbg !245
  call void @llvm.dbg.declare(metadata i32* %i, metadata !246, metadata !DIExpression()), !dbg !247
  %arraydecay = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 0, !dbg !248
  store i32* %arraydecay, i32** %W, align 8, !dbg !249
  store i32 15, i32* %i, align 4, !dbg !250
  br label %for.cond, !dbg !252

for.cond:                                         ; preds = %for.body, %entry
  %0 = load i32, i32* %i, align 4, !dbg !253
  %cmp = icmp sge i32 %0, 0, !dbg !255
  br i1 %cmp, label %for.body, label %for.end, !dbg !256

for.body:                                         ; preds = %for.cond
  %1 = load i32*, i32** %cbuf.addr, align 8, !dbg !257
  %2 = load i32, i32* %1, align 4, !dbg !257
  %shr = lshr i32 %2, 8, !dbg !257
  %3 = load i32*, i32** %cbuf.addr, align 8, !dbg !257
  %4 = load i32, i32* %3, align 4, !dbg !257
  %shl = shl i32 %4, 24, !dbg !257
  %or = or i32 %shr, %shl, !dbg !257
  %conv = zext i32 %or to i64, !dbg !257
  %and = and i64 %conv, 4278255360, !dbg !257
  %5 = load i32*, i32** %cbuf.addr, align 8, !dbg !257
  %6 = load i32, i32* %5, align 4, !dbg !257
  %shl1 = shl i32 %6, 8, !dbg !257
  %7 = load i32*, i32** %cbuf.addr, align 8, !dbg !257
  %8 = load i32, i32* %7, align 4, !dbg !257
  %shr2 = lshr i32 %8, 24, !dbg !257
  %or3 = or i32 %shl1, %shr2, !dbg !257
  %conv4 = zext i32 %or3 to i64, !dbg !257
  %and5 = and i64 %conv4, 16711935, !dbg !257
  %or6 = or i64 %and, %and5, !dbg !257
  %conv7 = trunc i64 %or6 to i32, !dbg !257
  %9 = load i32*, i32** %W, align 8, !dbg !259
  %incdec.ptr = getelementptr inbounds i32, i32* %9, i32 1, !dbg !259
  store i32* %incdec.ptr, i32** %W, align 8, !dbg !259
  store i32 %conv7, i32* %9, align 4, !dbg !260
  %10 = load i32*, i32** %cbuf.addr, align 8, !dbg !261
  %incdec.ptr8 = getelementptr inbounds i32, i32* %10, i32 1, !dbg !261
  store i32* %incdec.ptr8, i32** %cbuf.addr, align 8, !dbg !261
  %11 = load i32, i32* %i, align 4, !dbg !262
  %dec = add nsw i32 %11, -1, !dbg !262
  store i32 %dec, i32* %i, align 4, !dbg !262
  br label %for.cond, !dbg !263, !llvm.loop !264

for.end:                                          ; preds = %for.cond
  %arrayidx = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 0, !dbg !266
  store i32* %arrayidx, i32** %W16, align 8, !dbg !267
  %arrayidx9 = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 1, !dbg !268
  store i32* %arrayidx9, i32** %W15, align 8, !dbg !269
  %arrayidx10 = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 9, !dbg !270
  store i32* %arrayidx10, i32** %W7, align 8, !dbg !271
  %arrayidx11 = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 14, !dbg !272
  store i32* %arrayidx11, i32** %W2, align 8, !dbg !273
  store i32 47, i32* %i, align 4, !dbg !274
  br label %for.cond12, !dbg !276

for.cond12:                                       ; preds = %for.body15, %for.end
  %12 = load i32, i32* %i, align 4, !dbg !277
  %cmp13 = icmp sge i32 %12, 0, !dbg !279
  br i1 %cmp13, label %for.body15, label %for.end42, !dbg !280

for.body15:                                       ; preds = %for.cond12
  %13 = load i32*, i32** %W2, align 8, !dbg !281
  %14 = load i32, i32* %13, align 4, !dbg !281
  %shr16 = lshr i32 %14, 17, !dbg !281
  %15 = load i32*, i32** %W2, align 8, !dbg !281
  %16 = load i32, i32* %15, align 4, !dbg !281
  %shl17 = shl i32 %16, 15, !dbg !281
  %or18 = or i32 %shr16, %shl17, !dbg !281
  %17 = load i32*, i32** %W2, align 8, !dbg !281
  %18 = load i32, i32* %17, align 4, !dbg !281
  %shr19 = lshr i32 %18, 19, !dbg !281
  %19 = load i32*, i32** %W2, align 8, !dbg !281
  %20 = load i32, i32* %19, align 4, !dbg !281
  %shl20 = shl i32 %20, 13, !dbg !281
  %or21 = or i32 %shr19, %shl20, !dbg !281
  %xor = xor i32 %or18, %or21, !dbg !281
  %21 = load i32*, i32** %W2, align 8, !dbg !281
  %22 = load i32, i32* %21, align 4, !dbg !281
  %shr22 = lshr i32 %22, 10, !dbg !281
  %xor23 = xor i32 %xor, %shr22, !dbg !281
  %23 = load i32*, i32** %W7, align 8, !dbg !283
  %incdec.ptr24 = getelementptr inbounds i32, i32* %23, i32 1, !dbg !283
  store i32* %incdec.ptr24, i32** %W7, align 8, !dbg !283
  %24 = load i32, i32* %23, align 4, !dbg !284
  %add = add i32 %xor23, %24, !dbg !285
  %25 = load i32*, i32** %W15, align 8, !dbg !286
  %26 = load i32, i32* %25, align 4, !dbg !286
  %shr25 = lshr i32 %26, 7, !dbg !286
  %27 = load i32*, i32** %W15, align 8, !dbg !286
  %28 = load i32, i32* %27, align 4, !dbg !286
  %shl26 = shl i32 %28, 25, !dbg !286
  %or27 = or i32 %shr25, %shl26, !dbg !286
  %29 = load i32*, i32** %W15, align 8, !dbg !286
  %30 = load i32, i32* %29, align 4, !dbg !286
  %shr28 = lshr i32 %30, 18, !dbg !286
  %31 = load i32*, i32** %W15, align 8, !dbg !286
  %32 = load i32, i32* %31, align 4, !dbg !286
  %shl29 = shl i32 %32, 14, !dbg !286
  %or30 = or i32 %shr28, %shl29, !dbg !286
  %xor31 = xor i32 %or27, %or30, !dbg !286
  %33 = load i32*, i32** %W15, align 8, !dbg !286
  %34 = load i32, i32* %33, align 4, !dbg !286
  %shr32 = lshr i32 %34, 3, !dbg !286
  %xor33 = xor i32 %xor31, %shr32, !dbg !286
  %add34 = add i32 %add, %xor33, !dbg !287
  %35 = load i32*, i32** %W16, align 8, !dbg !288
  %incdec.ptr35 = getelementptr inbounds i32, i32* %35, i32 1, !dbg !288
  store i32* %incdec.ptr35, i32** %W16, align 8, !dbg !288
  %36 = load i32, i32* %35, align 4, !dbg !289
  %add36 = add i32 %add34, %36, !dbg !290
  %37 = load i32*, i32** %W, align 8, !dbg !291
  %incdec.ptr37 = getelementptr inbounds i32, i32* %37, i32 1, !dbg !291
  store i32* %incdec.ptr37, i32** %W, align 8, !dbg !291
  store i32 %add36, i32* %37, align 4, !dbg !292
  %38 = load i32*, i32** %W2, align 8, !dbg !293
  %incdec.ptr38 = getelementptr inbounds i32, i32* %38, i32 1, !dbg !293
  store i32* %incdec.ptr38, i32** %W2, align 8, !dbg !293
  %39 = load i32*, i32** %W15, align 8, !dbg !294
  %incdec.ptr39 = getelementptr inbounds i32, i32* %39, i32 1, !dbg !294
  store i32* %incdec.ptr39, i32** %W15, align 8, !dbg !294
  %40 = load i32, i32* %i, align 4, !dbg !295
  %dec41 = add nsw i32 %40, -1, !dbg !295
  store i32 %dec41, i32* %i, align 4, !dbg !295
  br label %for.cond12, !dbg !296, !llvm.loop !297

for.end42:                                        ; preds = %for.cond12
  %41 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !299
  %hash = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %41, i32 0, i32 1, !dbg !300
  %arrayidx43 = getelementptr inbounds [8 x i32], [8 x i32]* %hash, i64 0, i64 0, !dbg !299
  %42 = load i32, i32* %arrayidx43, align 8, !dbg !299
  store i32 %42, i32* %a, align 4, !dbg !301
  %43 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !302
  %hash44 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %43, i32 0, i32 1, !dbg !303
  %arrayidx45 = getelementptr inbounds [8 x i32], [8 x i32]* %hash44, i64 0, i64 1, !dbg !302
  %44 = load i32, i32* %arrayidx45, align 4, !dbg !302
  store i32 %44, i32* %b, align 4, !dbg !304
  %45 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !305
  %hash46 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %45, i32 0, i32 1, !dbg !306
  %arrayidx47 = getelementptr inbounds [8 x i32], [8 x i32]* %hash46, i64 0, i64 2, !dbg !305
  %46 = load i32, i32* %arrayidx47, align 8, !dbg !305
  store i32 %46, i32* %c, align 4, !dbg !307
  %47 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !308
  %hash48 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %47, i32 0, i32 1, !dbg !309
  %arrayidx49 = getelementptr inbounds [8 x i32], [8 x i32]* %hash48, i64 0, i64 3, !dbg !308
  %48 = load i32, i32* %arrayidx49, align 4, !dbg !308
  store i32 %48, i32* %d, align 4, !dbg !310
  %49 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !311
  %hash50 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %49, i32 0, i32 1, !dbg !312
  %arrayidx51 = getelementptr inbounds [8 x i32], [8 x i32]* %hash50, i64 0, i64 4, !dbg !311
  %50 = load i32, i32* %arrayidx51, align 8, !dbg !311
  store i32 %50, i32* %e, align 4, !dbg !313
  %51 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !314
  %hash52 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %51, i32 0, i32 1, !dbg !315
  %arrayidx53 = getelementptr inbounds [8 x i32], [8 x i32]* %hash52, i64 0, i64 5, !dbg !314
  %52 = load i32, i32* %arrayidx53, align 4, !dbg !314
  store i32 %52, i32* %f, align 4, !dbg !316
  %53 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !317
  %hash54 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %53, i32 0, i32 1, !dbg !318
  %arrayidx55 = getelementptr inbounds [8 x i32], [8 x i32]* %hash54, i64 0, i64 6, !dbg !317
  %54 = load i32, i32* %arrayidx55, align 8, !dbg !317
  store i32 %54, i32* %g, align 4, !dbg !319
  %55 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !320
  %hash56 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %55, i32 0, i32 1, !dbg !321
  %arrayidx57 = getelementptr inbounds [8 x i32], [8 x i32]* %hash56, i64 0, i64 7, !dbg !320
  %56 = load i32, i32* %arrayidx57, align 4, !dbg !320
  store i32 %56, i32* %h, align 4, !dbg !322
  store i32* getelementptr inbounds ([64 x i32], [64 x i32]* @K, i64 0, i64 0), i32** %Kp, align 8, !dbg !323
  %arraydecay58 = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 0, !dbg !324
  store i32* %arraydecay58, i32** %W, align 8, !dbg !325
  store i32 15, i32* %i, align 4, !dbg !326
  br label %for.cond59, !dbg !328

for.cond59:                                       ; preds = %for.body62, %for.end42
  %57 = load i32, i32* %i, align 4, !dbg !329
  %cmp60 = icmp sge i32 %57, 0, !dbg !331
  br i1 %cmp60, label %for.body62, label %for.end217, !dbg !332

for.body62:                                       ; preds = %for.cond59
  %58 = load i32, i32* %h, align 4, !dbg !333
  %59 = load i32, i32* %e, align 4, !dbg !333
  %shr63 = lshr i32 %59, 6, !dbg !333
  %60 = load i32, i32* %e, align 4, !dbg !333
  %shl64 = shl i32 %60, 26, !dbg !333
  %or65 = or i32 %shr63, %shl64, !dbg !333
  %61 = load i32, i32* %e, align 4, !dbg !333
  %shr66 = lshr i32 %61, 11, !dbg !333
  %62 = load i32, i32* %e, align 4, !dbg !333
  %shl67 = shl i32 %62, 21, !dbg !333
  %or68 = or i32 %shr66, %shl67, !dbg !333
  %xor69 = xor i32 %or65, %or68, !dbg !333
  %63 = load i32, i32* %e, align 4, !dbg !333
  %shr70 = lshr i32 %63, 25, !dbg !333
  %64 = load i32, i32* %e, align 4, !dbg !333
  %shl71 = shl i32 %64, 7, !dbg !333
  %or72 = or i32 %shr70, %shl71, !dbg !333
  %xor73 = xor i32 %xor69, %or72, !dbg !333
  %add74 = add i32 %58, %xor73, !dbg !333
  %65 = load i32, i32* %g, align 4, !dbg !333
  %66 = load i32, i32* %e, align 4, !dbg !333
  %67 = load i32, i32* %f, align 4, !dbg !333
  %68 = load i32, i32* %g, align 4, !dbg !333
  %xor75 = xor i32 %67, %68, !dbg !333
  %and76 = and i32 %66, %xor75, !dbg !333
  %xor77 = xor i32 %65, %and76, !dbg !333
  %add78 = add i32 %add74, %xor77, !dbg !333
  %69 = load i32*, i32** %Kp, align 8, !dbg !333
  %incdec.ptr79 = getelementptr inbounds i32, i32* %69, i32 1, !dbg !333
  store i32* %incdec.ptr79, i32** %Kp, align 8, !dbg !333
  %70 = load i32, i32* %69, align 4, !dbg !333
  %add80 = add i32 %add78, %70, !dbg !333
  %71 = load i32*, i32** %W, align 8, !dbg !333
  %incdec.ptr81 = getelementptr inbounds i32, i32* %71, i32 1, !dbg !333
  store i32* %incdec.ptr81, i32** %W, align 8, !dbg !333
  %72 = load i32, i32* %71, align 4, !dbg !333
  %add82 = add i32 %add80, %72, !dbg !333
  store i32 %add82, i32* %t1, align 4, !dbg !333
  %73 = load i32, i32* %a, align 4, !dbg !333
  %shr83 = lshr i32 %73, 2, !dbg !333
  %74 = load i32, i32* %a, align 4, !dbg !333
  %shl84 = shl i32 %74, 30, !dbg !333
  %or85 = or i32 %shr83, %shl84, !dbg !333
  %75 = load i32, i32* %a, align 4, !dbg !333
  %shr86 = lshr i32 %75, 13, !dbg !333
  %76 = load i32, i32* %a, align 4, !dbg !333
  %shl87 = shl i32 %76, 19, !dbg !333
  %or88 = or i32 %shr86, %shl87, !dbg !333
  %xor89 = xor i32 %or85, %or88, !dbg !333
  %77 = load i32, i32* %a, align 4, !dbg !333
  %shr90 = lshr i32 %77, 22, !dbg !333
  %78 = load i32, i32* %a, align 4, !dbg !333
  %shl91 = shl i32 %78, 10, !dbg !333
  %or92 = or i32 %shr90, %shl91, !dbg !333
  %xor93 = xor i32 %xor89, %or92, !dbg !333
  %79 = load i32, i32* %a, align 4, !dbg !333
  %80 = load i32, i32* %b, align 4, !dbg !333
  %81 = load i32, i32* %c, align 4, !dbg !333
  %or94 = or i32 %80, %81, !dbg !333
  %and95 = and i32 %79, %or94, !dbg !333
  %82 = load i32, i32* %b, align 4, !dbg !333
  %83 = load i32, i32* %c, align 4, !dbg !333
  %and96 = and i32 %82, %83, !dbg !333
  %or97 = or i32 %and95, %and96, !dbg !333
  %add98 = add i32 %xor93, %or97, !dbg !333
  store i32 %add98, i32* %t2, align 4, !dbg !333
  %84 = load i32, i32* %g, align 4, !dbg !333
  store i32 %84, i32* %h, align 4, !dbg !333
  %85 = load i32, i32* %f, align 4, !dbg !333
  store i32 %85, i32* %g, align 4, !dbg !333
  %86 = load i32, i32* %e, align 4, !dbg !333
  store i32 %86, i32* %f, align 4, !dbg !333
  %87 = load i32, i32* %d, align 4, !dbg !333
  %88 = load i32, i32* %t1, align 4, !dbg !333
  %add99 = add i32 %87, %88, !dbg !333
  store i32 %add99, i32* %e, align 4, !dbg !333
  %89 = load i32, i32* %c, align 4, !dbg !333
  store i32 %89, i32* %d, align 4, !dbg !333
  %90 = load i32, i32* %b, align 4, !dbg !333
  store i32 %90, i32* %c, align 4, !dbg !333
  %91 = load i32, i32* %a, align 4, !dbg !333
  store i32 %91, i32* %b, align 4, !dbg !333
  %92 = load i32, i32* %t1, align 4, !dbg !333
  %93 = load i32, i32* %t2, align 4, !dbg !333
  %add100 = add i32 %92, %93, !dbg !333
  store i32 %add100, i32* %a, align 4, !dbg !333
  %94 = load i32, i32* %h, align 4, !dbg !336
  %95 = load i32, i32* %e, align 4, !dbg !336
  %shr101 = lshr i32 %95, 6, !dbg !336
  %96 = load i32, i32* %e, align 4, !dbg !336
  %shl102 = shl i32 %96, 26, !dbg !336
  %or103 = or i32 %shr101, %shl102, !dbg !336
  %97 = load i32, i32* %e, align 4, !dbg !336
  %shr104 = lshr i32 %97, 11, !dbg !336
  %98 = load i32, i32* %e, align 4, !dbg !336
  %shl105 = shl i32 %98, 21, !dbg !336
  %or106 = or i32 %shr104, %shl105, !dbg !336
  %xor107 = xor i32 %or103, %or106, !dbg !336
  %99 = load i32, i32* %e, align 4, !dbg !336
  %shr108 = lshr i32 %99, 25, !dbg !336
  %100 = load i32, i32* %e, align 4, !dbg !336
  %shl109 = shl i32 %100, 7, !dbg !336
  %or110 = or i32 %shr108, %shl109, !dbg !336
  %xor111 = xor i32 %xor107, %or110, !dbg !336
  %add112 = add i32 %94, %xor111, !dbg !336
  %101 = load i32, i32* %g, align 4, !dbg !336
  %102 = load i32, i32* %e, align 4, !dbg !336
  %103 = load i32, i32* %f, align 4, !dbg !336
  %104 = load i32, i32* %g, align 4, !dbg !336
  %xor113 = xor i32 %103, %104, !dbg !336
  %and114 = and i32 %102, %xor113, !dbg !336
  %xor115 = xor i32 %101, %and114, !dbg !336
  %add116 = add i32 %add112, %xor115, !dbg !336
  %105 = load i32*, i32** %Kp, align 8, !dbg !336
  %incdec.ptr117 = getelementptr inbounds i32, i32* %105, i32 1, !dbg !336
  store i32* %incdec.ptr117, i32** %Kp, align 8, !dbg !336
  %106 = load i32, i32* %105, align 4, !dbg !336
  %add118 = add i32 %add116, %106, !dbg !336
  %107 = load i32*, i32** %W, align 8, !dbg !336
  %incdec.ptr119 = getelementptr inbounds i32, i32* %107, i32 1, !dbg !336
  store i32* %incdec.ptr119, i32** %W, align 8, !dbg !336
  %108 = load i32, i32* %107, align 4, !dbg !336
  %add120 = add i32 %add118, %108, !dbg !336
  store i32 %add120, i32* %t1, align 4, !dbg !336
  %109 = load i32, i32* %a, align 4, !dbg !336
  %shr121 = lshr i32 %109, 2, !dbg !336
  %110 = load i32, i32* %a, align 4, !dbg !336
  %shl122 = shl i32 %110, 30, !dbg !336
  %or123 = or i32 %shr121, %shl122, !dbg !336
  %111 = load i32, i32* %a, align 4, !dbg !336
  %shr124 = lshr i32 %111, 13, !dbg !336
  %112 = load i32, i32* %a, align 4, !dbg !336
  %shl125 = shl i32 %112, 19, !dbg !336
  %or126 = or i32 %shr124, %shl125, !dbg !336
  %xor127 = xor i32 %or123, %or126, !dbg !336
  %113 = load i32, i32* %a, align 4, !dbg !336
  %shr128 = lshr i32 %113, 22, !dbg !336
  %114 = load i32, i32* %a, align 4, !dbg !336
  %shl129 = shl i32 %114, 10, !dbg !336
  %or130 = or i32 %shr128, %shl129, !dbg !336
  %xor131 = xor i32 %xor127, %or130, !dbg !336
  %115 = load i32, i32* %a, align 4, !dbg !336
  %116 = load i32, i32* %b, align 4, !dbg !336
  %117 = load i32, i32* %c, align 4, !dbg !336
  %or132 = or i32 %116, %117, !dbg !336
  %and133 = and i32 %115, %or132, !dbg !336
  %118 = load i32, i32* %b, align 4, !dbg !336
  %119 = load i32, i32* %c, align 4, !dbg !336
  %and134 = and i32 %118, %119, !dbg !336
  %or135 = or i32 %and133, %and134, !dbg !336
  %add136 = add i32 %xor131, %or135, !dbg !336
  store i32 %add136, i32* %t2, align 4, !dbg !336
  %120 = load i32, i32* %g, align 4, !dbg !336
  store i32 %120, i32* %h, align 4, !dbg !336
  %121 = load i32, i32* %f, align 4, !dbg !336
  store i32 %121, i32* %g, align 4, !dbg !336
  %122 = load i32, i32* %e, align 4, !dbg !336
  store i32 %122, i32* %f, align 4, !dbg !336
  %123 = load i32, i32* %d, align 4, !dbg !336
  %124 = load i32, i32* %t1, align 4, !dbg !336
  %add137 = add i32 %123, %124, !dbg !336
  store i32 %add137, i32* %e, align 4, !dbg !336
  %125 = load i32, i32* %c, align 4, !dbg !336
  store i32 %125, i32* %d, align 4, !dbg !336
  %126 = load i32, i32* %b, align 4, !dbg !336
  store i32 %126, i32* %c, align 4, !dbg !336
  %127 = load i32, i32* %a, align 4, !dbg !336
  store i32 %127, i32* %b, align 4, !dbg !336
  %128 = load i32, i32* %t1, align 4, !dbg !336
  %129 = load i32, i32* %t2, align 4, !dbg !336
  %add138 = add i32 %128, %129, !dbg !336
  store i32 %add138, i32* %a, align 4, !dbg !336
  %130 = load i32, i32* %h, align 4, !dbg !338
  %131 = load i32, i32* %e, align 4, !dbg !338
  %shr139 = lshr i32 %131, 6, !dbg !338
  %132 = load i32, i32* %e, align 4, !dbg !338
  %shl140 = shl i32 %132, 26, !dbg !338
  %or141 = or i32 %shr139, %shl140, !dbg !338
  %133 = load i32, i32* %e, align 4, !dbg !338
  %shr142 = lshr i32 %133, 11, !dbg !338
  %134 = load i32, i32* %e, align 4, !dbg !338
  %shl143 = shl i32 %134, 21, !dbg !338
  %or144 = or i32 %shr142, %shl143, !dbg !338
  %xor145 = xor i32 %or141, %or144, !dbg !338
  %135 = load i32, i32* %e, align 4, !dbg !338
  %shr146 = lshr i32 %135, 25, !dbg !338
  %136 = load i32, i32* %e, align 4, !dbg !338
  %shl147 = shl i32 %136, 7, !dbg !338
  %or148 = or i32 %shr146, %shl147, !dbg !338
  %xor149 = xor i32 %xor145, %or148, !dbg !338
  %add150 = add i32 %130, %xor149, !dbg !338
  %137 = load i32, i32* %g, align 4, !dbg !338
  %138 = load i32, i32* %e, align 4, !dbg !338
  %139 = load i32, i32* %f, align 4, !dbg !338
  %140 = load i32, i32* %g, align 4, !dbg !338
  %xor151 = xor i32 %139, %140, !dbg !338
  %and152 = and i32 %138, %xor151, !dbg !338
  %xor153 = xor i32 %137, %and152, !dbg !338
  %add154 = add i32 %add150, %xor153, !dbg !338
  %141 = load i32*, i32** %Kp, align 8, !dbg !338
  %incdec.ptr155 = getelementptr inbounds i32, i32* %141, i32 1, !dbg !338
  store i32* %incdec.ptr155, i32** %Kp, align 8, !dbg !338
  %142 = load i32, i32* %141, align 4, !dbg !338
  %add156 = add i32 %add154, %142, !dbg !338
  %143 = load i32*, i32** %W, align 8, !dbg !338
  %incdec.ptr157 = getelementptr inbounds i32, i32* %143, i32 1, !dbg !338
  store i32* %incdec.ptr157, i32** %W, align 8, !dbg !338
  %144 = load i32, i32* %143, align 4, !dbg !338
  %add158 = add i32 %add156, %144, !dbg !338
  store i32 %add158, i32* %t1, align 4, !dbg !338
  %145 = load i32, i32* %a, align 4, !dbg !338
  %shr159 = lshr i32 %145, 2, !dbg !338
  %146 = load i32, i32* %a, align 4, !dbg !338
  %shl160 = shl i32 %146, 30, !dbg !338
  %or161 = or i32 %shr159, %shl160, !dbg !338
  %147 = load i32, i32* %a, align 4, !dbg !338
  %shr162 = lshr i32 %147, 13, !dbg !338
  %148 = load i32, i32* %a, align 4, !dbg !338
  %shl163 = shl i32 %148, 19, !dbg !338
  %or164 = or i32 %shr162, %shl163, !dbg !338
  %xor165 = xor i32 %or161, %or164, !dbg !338
  %149 = load i32, i32* %a, align 4, !dbg !338
  %shr166 = lshr i32 %149, 22, !dbg !338
  %150 = load i32, i32* %a, align 4, !dbg !338
  %shl167 = shl i32 %150, 10, !dbg !338
  %or168 = or i32 %shr166, %shl167, !dbg !338
  %xor169 = xor i32 %xor165, %or168, !dbg !338
  %151 = load i32, i32* %a, align 4, !dbg !338
  %152 = load i32, i32* %b, align 4, !dbg !338
  %153 = load i32, i32* %c, align 4, !dbg !338
  %or170 = or i32 %152, %153, !dbg !338
  %and171 = and i32 %151, %or170, !dbg !338
  %154 = load i32, i32* %b, align 4, !dbg !338
  %155 = load i32, i32* %c, align 4, !dbg !338
  %and172 = and i32 %154, %155, !dbg !338
  %or173 = or i32 %and171, %and172, !dbg !338
  %add174 = add i32 %xor169, %or173, !dbg !338
  store i32 %add174, i32* %t2, align 4, !dbg !338
  %156 = load i32, i32* %g, align 4, !dbg !338
  store i32 %156, i32* %h, align 4, !dbg !338
  %157 = load i32, i32* %f, align 4, !dbg !338
  store i32 %157, i32* %g, align 4, !dbg !338
  %158 = load i32, i32* %e, align 4, !dbg !338
  store i32 %158, i32* %f, align 4, !dbg !338
  %159 = load i32, i32* %d, align 4, !dbg !338
  %160 = load i32, i32* %t1, align 4, !dbg !338
  %add175 = add i32 %159, %160, !dbg !338
  store i32 %add175, i32* %e, align 4, !dbg !338
  %161 = load i32, i32* %c, align 4, !dbg !338
  store i32 %161, i32* %d, align 4, !dbg !338
  %162 = load i32, i32* %b, align 4, !dbg !338
  store i32 %162, i32* %c, align 4, !dbg !338
  %163 = load i32, i32* %a, align 4, !dbg !338
  store i32 %163, i32* %b, align 4, !dbg !338
  %164 = load i32, i32* %t1, align 4, !dbg !338
  %165 = load i32, i32* %t2, align 4, !dbg !338
  %add176 = add i32 %164, %165, !dbg !338
  store i32 %add176, i32* %a, align 4, !dbg !338
  %166 = load i32, i32* %h, align 4, !dbg !340
  %167 = load i32, i32* %e, align 4, !dbg !340
  %shr177 = lshr i32 %167, 6, !dbg !340
  %168 = load i32, i32* %e, align 4, !dbg !340
  %shl178 = shl i32 %168, 26, !dbg !340
  %or179 = or i32 %shr177, %shl178, !dbg !340
  %169 = load i32, i32* %e, align 4, !dbg !340
  %shr180 = lshr i32 %169, 11, !dbg !340
  %170 = load i32, i32* %e, align 4, !dbg !340
  %shl181 = shl i32 %170, 21, !dbg !340
  %or182 = or i32 %shr180, %shl181, !dbg !340
  %xor183 = xor i32 %or179, %or182, !dbg !340
  %171 = load i32, i32* %e, align 4, !dbg !340
  %shr184 = lshr i32 %171, 25, !dbg !340
  %172 = load i32, i32* %e, align 4, !dbg !340
  %shl185 = shl i32 %172, 7, !dbg !340
  %or186 = or i32 %shr184, %shl185, !dbg !340
  %xor187 = xor i32 %xor183, %or186, !dbg !340
  %add188 = add i32 %166, %xor187, !dbg !340
  %173 = load i32, i32* %g, align 4, !dbg !340
  %174 = load i32, i32* %e, align 4, !dbg !340
  %175 = load i32, i32* %f, align 4, !dbg !340
  %176 = load i32, i32* %g, align 4, !dbg !340
  %xor189 = xor i32 %175, %176, !dbg !340
  %and190 = and i32 %174, %xor189, !dbg !340
  %xor191 = xor i32 %173, %and190, !dbg !340
  %add192 = add i32 %add188, %xor191, !dbg !340
  %177 = load i32*, i32** %Kp, align 8, !dbg !340
  %incdec.ptr193 = getelementptr inbounds i32, i32* %177, i32 1, !dbg !340
  store i32* %incdec.ptr193, i32** %Kp, align 8, !dbg !340
  %178 = load i32, i32* %177, align 4, !dbg !340
  %add194 = add i32 %add192, %178, !dbg !340
  %179 = load i32*, i32** %W, align 8, !dbg !340
  %incdec.ptr195 = getelementptr inbounds i32, i32* %179, i32 1, !dbg !340
  store i32* %incdec.ptr195, i32** %W, align 8, !dbg !340
  %180 = load i32, i32* %179, align 4, !dbg !340
  %add196 = add i32 %add194, %180, !dbg !340
  store i32 %add196, i32* %t1, align 4, !dbg !340
  %181 = load i32, i32* %a, align 4, !dbg !340
  %shr197 = lshr i32 %181, 2, !dbg !340
  %182 = load i32, i32* %a, align 4, !dbg !340
  %shl198 = shl i32 %182, 30, !dbg !340
  %or199 = or i32 %shr197, %shl198, !dbg !340
  %183 = load i32, i32* %a, align 4, !dbg !340
  %shr200 = lshr i32 %183, 13, !dbg !340
  %184 = load i32, i32* %a, align 4, !dbg !340
  %shl201 = shl i32 %184, 19, !dbg !340
  %or202 = or i32 %shr200, %shl201, !dbg !340
  %xor203 = xor i32 %or199, %or202, !dbg !340
  %185 = load i32, i32* %a, align 4, !dbg !340
  %shr204 = lshr i32 %185, 22, !dbg !340
  %186 = load i32, i32* %a, align 4, !dbg !340
  %shl205 = shl i32 %186, 10, !dbg !340
  %or206 = or i32 %shr204, %shl205, !dbg !340
  %xor207 = xor i32 %xor203, %or206, !dbg !340
  %187 = load i32, i32* %a, align 4, !dbg !340
  %188 = load i32, i32* %b, align 4, !dbg !340
  %189 = load i32, i32* %c, align 4, !dbg !340
  %or208 = or i32 %188, %189, !dbg !340
  %and209 = and i32 %187, %or208, !dbg !340
  %190 = load i32, i32* %b, align 4, !dbg !340
  %191 = load i32, i32* %c, align 4, !dbg !340
  %and210 = and i32 %190, %191, !dbg !340
  %or211 = or i32 %and209, %and210, !dbg !340
  %add212 = add i32 %xor207, %or211, !dbg !340
  store i32 %add212, i32* %t2, align 4, !dbg !340
  %192 = load i32, i32* %g, align 4, !dbg !340
  store i32 %192, i32* %h, align 4, !dbg !340
  %193 = load i32, i32* %f, align 4, !dbg !340
  store i32 %193, i32* %g, align 4, !dbg !340
  %194 = load i32, i32* %e, align 4, !dbg !340
  store i32 %194, i32* %f, align 4, !dbg !340
  %195 = load i32, i32* %d, align 4, !dbg !340
  %196 = load i32, i32* %t1, align 4, !dbg !340
  %add213 = add i32 %195, %196, !dbg !340
  store i32 %add213, i32* %e, align 4, !dbg !340
  %197 = load i32, i32* %c, align 4, !dbg !340
  store i32 %197, i32* %d, align 4, !dbg !340
  %198 = load i32, i32* %b, align 4, !dbg !340
  store i32 %198, i32* %c, align 4, !dbg !340
  %199 = load i32, i32* %a, align 4, !dbg !340
  store i32 %199, i32* %b, align 4, !dbg !340
  %200 = load i32, i32* %t1, align 4, !dbg !340
  %201 = load i32, i32* %t2, align 4, !dbg !340
  %add214 = add i32 %200, %201, !dbg !340
  store i32 %add214, i32* %a, align 4, !dbg !340
  %202 = load i32, i32* %i, align 4, !dbg !342
  %dec216 = add nsw i32 %202, -1, !dbg !342
  store i32 %dec216, i32* %i, align 4, !dbg !342
  br label %for.cond59, !dbg !343, !llvm.loop !344

for.end217:                                       ; preds = %for.cond59
  %203 = load i32, i32* %a, align 4, !dbg !346
  %204 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !347
  %hash218 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %204, i32 0, i32 1, !dbg !348
  %arrayidx219 = getelementptr inbounds [8 x i32], [8 x i32]* %hash218, i64 0, i64 0, !dbg !347
  %205 = load i32, i32* %arrayidx219, align 8, !dbg !349
  %add220 = add i32 %205, %203, !dbg !349
  store i32 %add220, i32* %arrayidx219, align 8, !dbg !349
  %206 = load i32, i32* %b, align 4, !dbg !350
  %207 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !351
  %hash221 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %207, i32 0, i32 1, !dbg !352
  %arrayidx222 = getelementptr inbounds [8 x i32], [8 x i32]* %hash221, i64 0, i64 1, !dbg !351
  %208 = load i32, i32* %arrayidx222, align 4, !dbg !353
  %add223 = add i32 %208, %206, !dbg !353
  store i32 %add223, i32* %arrayidx222, align 4, !dbg !353
  %209 = load i32, i32* %c, align 4, !dbg !354
  %210 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !355
  %hash224 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %210, i32 0, i32 1, !dbg !356
  %arrayidx225 = getelementptr inbounds [8 x i32], [8 x i32]* %hash224, i64 0, i64 2, !dbg !355
  %211 = load i32, i32* %arrayidx225, align 8, !dbg !357
  %add226 = add i32 %211, %209, !dbg !357
  store i32 %add226, i32* %arrayidx225, align 8, !dbg !357
  %212 = load i32, i32* %d, align 4, !dbg !358
  %213 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !359
  %hash227 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %213, i32 0, i32 1, !dbg !360
  %arrayidx228 = getelementptr inbounds [8 x i32], [8 x i32]* %hash227, i64 0, i64 3, !dbg !359
  %214 = load i32, i32* %arrayidx228, align 4, !dbg !361
  %add229 = add i32 %214, %212, !dbg !361
  store i32 %add229, i32* %arrayidx228, align 4, !dbg !361
  %215 = load i32, i32* %e, align 4, !dbg !362
  %216 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !363
  %hash230 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %216, i32 0, i32 1, !dbg !364
  %arrayidx231 = getelementptr inbounds [8 x i32], [8 x i32]* %hash230, i64 0, i64 4, !dbg !363
  %217 = load i32, i32* %arrayidx231, align 8, !dbg !365
  %add232 = add i32 %217, %215, !dbg !365
  store i32 %add232, i32* %arrayidx231, align 8, !dbg !365
  %218 = load i32, i32* %f, align 4, !dbg !366
  %219 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !367
  %hash233 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %219, i32 0, i32 1, !dbg !368
  %arrayidx234 = getelementptr inbounds [8 x i32], [8 x i32]* %hash233, i64 0, i64 5, !dbg !367
  %220 = load i32, i32* %arrayidx234, align 4, !dbg !369
  %add235 = add i32 %220, %218, !dbg !369
  store i32 %add235, i32* %arrayidx234, align 4, !dbg !369
  %221 = load i32, i32* %g, align 4, !dbg !370
  %222 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !371
  %hash236 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %222, i32 0, i32 1, !dbg !372
  %arrayidx237 = getelementptr inbounds [8 x i32], [8 x i32]* %hash236, i64 0, i64 6, !dbg !371
  %223 = load i32, i32* %arrayidx237, align 8, !dbg !373
  %add238 = add i32 %223, %221, !dbg !373
  store i32 %add238, i32* %arrayidx237, align 8, !dbg !373
  %224 = load i32, i32* %h, align 4, !dbg !374
  %225 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !375
  %hash239 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %225, i32 0, i32 1, !dbg !376
  %arrayidx240 = getelementptr inbounds [8 x i32], [8 x i32]* %hash239, i64 0, i64 7, !dbg !375
  %226 = load i32, i32* %arrayidx240, align 4, !dbg !377
  %add241 = add i32 %226, %224, !dbg !377
  store i32 %add241, i32* %arrayidx240, align 4, !dbg !377
  ret void, !dbg !378
}

; Function Attrs: noinline nounwind uwtable
define internal void @burnStack(i32 %size) #0 !dbg !379 {
entry:
  %size.addr = alloca i32, align 4
  %buf = alloca [128 x i8], align 16
  store i32 %size, i32* %size.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %size.addr, metadata !380, metadata !DIExpression()), !dbg !381
  call void @llvm.dbg.declare(metadata [128 x i8]* %buf, metadata !382, metadata !DIExpression()), !dbg !387
  %arraydecay = getelementptr inbounds [128 x i8], [128 x i8]* %buf, i64 0, i64 0, !dbg !388
  %0 = call i8* @memset(i8* %arraydecay, i32 0, i64 128), !dbg !388
  %1 = load i32, i32* %size.addr, align 4, !dbg !389
  %conv = sext i32 %1 to i64, !dbg !389
  %sub = sub i64 %conv, 128, !dbg !389
  %conv1 = trunc i64 %sub to i32, !dbg !389
  store i32 %conv1, i32* %size.addr, align 4, !dbg !389
  %2 = load i32, i32* %size.addr, align 4, !dbg !390
  %cmp = icmp sgt i32 %2, 0, !dbg !392
  br i1 %cmp, label %if.then, label %if.end, !dbg !393

if.then:                                          ; preds = %entry
  %3 = load i32, i32* %size.addr, align 4, !dbg !394
  call void @burnStack(i32 %3), !dbg !395
  br label %if.end, !dbg !395

if.end:                                           ; preds = %if.then, %entry
  ret void, !dbg !396
}

; Function Attrs: argmemonly nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #4

; Function Attrs: noinline nounwind uwtable
define dso_local void @sha256_final(%struct._SHA256Context* %sc, i8* %hash) #0 !dbg !397 {
entry:
  %sc.addr = alloca %struct._SHA256Context*, align 8
  %hash.addr = alloca i8*, align 8
  %bytesToPad = alloca i32, align 4
  %lengthPad = alloca i64, align 8
  %i = alloca i32, align 4
  store %struct._SHA256Context* %sc, %struct._SHA256Context** %sc.addr, align 8
  call void @llvm.dbg.declare(metadata %struct._SHA256Context** %sc.addr, metadata !401, metadata !DIExpression()), !dbg !402
  store i8* %hash, i8** %hash.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %hash.addr, metadata !403, metadata !DIExpression()), !dbg !404
  call void @llvm.dbg.declare(metadata i32* %bytesToPad, metadata !405, metadata !DIExpression()), !dbg !406
  call void @llvm.dbg.declare(metadata i64* %lengthPad, metadata !407, metadata !DIExpression()), !dbg !408
  call void @llvm.dbg.declare(metadata i32* %i, metadata !409, metadata !DIExpression()), !dbg !410
  %0 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !411
  %bufferLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %0, i32 0, i32 2, !dbg !412
  %1 = load i32, i32* %bufferLength, align 8, !dbg !412
  %conv = zext i32 %1 to i64, !dbg !411
  %sub = sub nsw i64 120, %conv, !dbg !413
  %conv1 = trunc i64 %sub to i32, !dbg !414
  store i32 %conv1, i32* %bytesToPad, align 4, !dbg !415
  %2 = load i32, i32* %bytesToPad, align 4, !dbg !416
  %conv2 = zext i32 %2 to i64, !dbg !416
  %cmp = icmp sgt i64 %conv2, 64, !dbg !418
  br i1 %cmp, label %if.then, label %if.end, !dbg !419

if.then:                                          ; preds = %entry
  %3 = load i32, i32* %bytesToPad, align 4, !dbg !420
  %conv4 = zext i32 %3 to i64, !dbg !420
  %sub5 = sub nsw i64 %conv4, 64, !dbg !420
  %conv6 = trunc i64 %sub5 to i32, !dbg !420
  store i32 %conv6, i32* %bytesToPad, align 4, !dbg !420
  br label %if.end, !dbg !421

if.end:                                           ; preds = %if.then, %entry
  %4 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !422
  %totalLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %4, i32 0, i32 0, !dbg !422
  %5 = load i64, i64* %totalLength, align 8, !dbg !422
  %call = call i64 @_byteswap64(i64 %5), !dbg !422
  store i64 %call, i64* %lengthPad, align 8, !dbg !423
  %6 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !424
  %7 = load i32, i32* %bytesToPad, align 4, !dbg !425
  call void @sha256_update(%struct._SHA256Context* %6, i8* getelementptr inbounds ([64 x i8], [64 x i8]* bitcast (<{ i8, [63 x i8] }>* @padding to [64 x i8]*), i64 0, i64 0), i32 %7), !dbg !426
  %8 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !427
  %9 = bitcast i64* %lengthPad to i8*, !dbg !428
  call void @sha256_update(%struct._SHA256Context* %8, i8* %9, i32 8), !dbg !429
  %10 = load i8*, i8** %hash.addr, align 8, !dbg !430
  %tobool = icmp ne i8* %10, null, !dbg !430
  br i1 %tobool, label %if.then7, label %if.end30, !dbg !432

if.then7:                                         ; preds = %if.end
  store i32 0, i32* %i, align 4, !dbg !433
  br label %for.cond, !dbg !436

for.cond:                                         ; preds = %for.body, %if.then7
  %11 = load i32, i32* %i, align 4, !dbg !437
  %cmp8 = icmp slt i32 %11, 8, !dbg !439
  br i1 %cmp8, label %for.body, label %if.end30, !dbg !440

for.body:                                         ; preds = %for.cond
  %12 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !441
  %hash10 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %12, i32 0, i32 1, !dbg !443
  %13 = load i32, i32* %i, align 4, !dbg !444
  %idxprom = sext i32 %13 to i64, !dbg !441
  %arrayidx = getelementptr inbounds [8 x i32], [8 x i32]* %hash10, i64 0, i64 %idxprom, !dbg !441
  %14 = load i32, i32* %arrayidx, align 4, !dbg !441
  %shr = lshr i32 %14, 24, !dbg !445
  %conv11 = trunc i32 %shr to i8, !dbg !446
  %15 = load i8*, i8** %hash.addr, align 8, !dbg !447
  %arrayidx12 = getelementptr inbounds i8, i8* %15, i64 0, !dbg !447
  store i8 %conv11, i8* %arrayidx12, align 1, !dbg !448
  %16 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !449
  %hash13 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %16, i32 0, i32 1, !dbg !450
  %17 = load i32, i32* %i, align 4, !dbg !451
  %idxprom14 = sext i32 %17 to i64, !dbg !449
  %arrayidx15 = getelementptr inbounds [8 x i32], [8 x i32]* %hash13, i64 0, i64 %idxprom14, !dbg !449
  %18 = load i32, i32* %arrayidx15, align 4, !dbg !449
  %shr16 = lshr i32 %18, 16, !dbg !452
  %conv17 = trunc i32 %shr16 to i8, !dbg !453
  %19 = load i8*, i8** %hash.addr, align 8, !dbg !454
  %arrayidx18 = getelementptr inbounds i8, i8* %19, i64 1, !dbg !454
  store i8 %conv17, i8* %arrayidx18, align 1, !dbg !455
  %20 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !456
  %hash19 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %20, i32 0, i32 1, !dbg !457
  %21 = load i32, i32* %i, align 4, !dbg !458
  %idxprom20 = sext i32 %21 to i64, !dbg !456
  %arrayidx21 = getelementptr inbounds [8 x i32], [8 x i32]* %hash19, i64 0, i64 %idxprom20, !dbg !456
  %22 = load i32, i32* %arrayidx21, align 4, !dbg !456
  %shr22 = lshr i32 %22, 8, !dbg !459
  %conv23 = trunc i32 %shr22 to i8, !dbg !460
  %23 = load i8*, i8** %hash.addr, align 8, !dbg !461
  %arrayidx24 = getelementptr inbounds i8, i8* %23, i64 2, !dbg !461
  store i8 %conv23, i8* %arrayidx24, align 1, !dbg !462
  %24 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !463
  %hash25 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %24, i32 0, i32 1, !dbg !464
  %25 = load i32, i32* %i, align 4, !dbg !465
  %idxprom26 = sext i32 %25 to i64, !dbg !463
  %arrayidx27 = getelementptr inbounds [8 x i32], [8 x i32]* %hash25, i64 0, i64 %idxprom26, !dbg !463
  %26 = load i32, i32* %arrayidx27, align 4, !dbg !463
  %conv28 = trunc i32 %26 to i8, !dbg !466
  %27 = load i8*, i8** %hash.addr, align 8, !dbg !467
  %arrayidx29 = getelementptr inbounds i8, i8* %27, i64 3, !dbg !467
  store i8 %conv28, i8* %arrayidx29, align 1, !dbg !468
  %28 = load i8*, i8** %hash.addr, align 8, !dbg !469
  %add.ptr = getelementptr inbounds i8, i8* %28, i64 4, !dbg !469
  store i8* %add.ptr, i8** %hash.addr, align 8, !dbg !469
  %29 = load i32, i32* %i, align 4, !dbg !470
  %inc = add nsw i32 %29, 1, !dbg !470
  store i32 %inc, i32* %i, align 4, !dbg !470
  br label %for.cond, !dbg !471, !llvm.loop !472

if.end30:                                         ; preds = %for.cond, %if.end
  ret void, !dbg !474
}

; Function Attrs: noinline nounwind uwtable
define internal i64 @_byteswap64(i64 %x) #0 !dbg !475 {
entry:
  %x.addr = alloca i64, align 8
  %a = alloca i32, align 4
  %b = alloca i32, align 4
  store i64 %x, i64* %x.addr, align 8
  call void @llvm.dbg.declare(metadata i64* %x.addr, metadata !478, metadata !DIExpression()), !dbg !479
  call void @llvm.dbg.declare(metadata i32* %a, metadata !480, metadata !DIExpression()), !dbg !481
  %0 = load i64, i64* %x.addr, align 8, !dbg !482
  %shr = lshr i64 %0, 32, !dbg !483
  %conv = trunc i64 %shr to i32, !dbg !482
  store i32 %conv, i32* %a, align 4, !dbg !481
  call void @llvm.dbg.declare(metadata i32* %b, metadata !484, metadata !DIExpression()), !dbg !485
  %1 = load i64, i64* %x.addr, align 8, !dbg !486
  %conv1 = trunc i64 %1 to i32, !dbg !487
  store i32 %conv1, i32* %b, align 4, !dbg !485
  %2 = load i32, i32* %b, align 4, !dbg !488
  %shr2 = lshr i32 %2, 8, !dbg !488
  %3 = load i32, i32* %b, align 4, !dbg !488
  %shl = shl i32 %3, 24, !dbg !488
  %or = or i32 %shr2, %shl, !dbg !488
  %conv3 = zext i32 %or to i64, !dbg !488
  %and = and i64 %conv3, 4278255360, !dbg !488
  %4 = load i32, i32* %b, align 4, !dbg !488
  %shl4 = shl i32 %4, 8, !dbg !488
  %5 = load i32, i32* %b, align 4, !dbg !488
  %shr5 = lshr i32 %5, 24, !dbg !488
  %or6 = or i32 %shl4, %shr5, !dbg !488
  %conv7 = zext i32 %or6 to i64, !dbg !488
  %and8 = and i64 %conv7, 16711935, !dbg !488
  %or9 = or i64 %and, %and8, !dbg !488
  %shl10 = shl i64 %or9, 32, !dbg !489
  %6 = load i32, i32* %a, align 4, !dbg !490
  %shr11 = lshr i32 %6, 8, !dbg !490
  %7 = load i32, i32* %a, align 4, !dbg !490
  %shl12 = shl i32 %7, 24, !dbg !490
  %or13 = or i32 %shr11, %shl12, !dbg !490
  %conv14 = zext i32 %or13 to i64, !dbg !490
  %and15 = and i64 %conv14, 4278255360, !dbg !490
  %8 = load i32, i32* %a, align 4, !dbg !490
  %shl16 = shl i32 %8, 8, !dbg !490
  %9 = load i32, i32* %a, align 4, !dbg !490
  %shr17 = lshr i32 %9, 24, !dbg !490
  %or18 = or i32 %shl16, %shr17, !dbg !490
  %conv19 = zext i32 %or18 to i64, !dbg !490
  %and20 = and i64 %conv19, 16711935, !dbg !490
  %or21 = or i64 %and15, %and20, !dbg !490
  %or22 = or i64 %shl10, %or21, !dbg !491
  ret i64 %or22, !dbg !492
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @print_hash(i8* %hash) #0 !dbg !493 {
entry:
  %hash.addr = alloca i8*, align 8
  %i = alloca i32, align 4
  store i8* %hash, i8** %hash.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %hash.addr, metadata !496, metadata !DIExpression()), !dbg !497
  call void @llvm.dbg.declare(metadata i32* %i, metadata !498, metadata !DIExpression()), !dbg !500
  store i32 0, i32* %i, align 4, !dbg !500
  br label %for.cond, !dbg !501

for.cond:                                         ; preds = %for.body, %entry
  %0 = load i32, i32* %i, align 4, !dbg !502
  %cmp = icmp slt i32 %0, 32, !dbg !504
  br i1 %cmp, label %for.body, label %for.end, !dbg !505

for.body:                                         ; preds = %for.cond
  %1 = load i8*, i8** %hash.addr, align 8, !dbg !506
  %2 = load i32, i32* %i, align 4, !dbg !508
  %idxprom = sext i32 %2 to i64, !dbg !506
  %arrayidx = getelementptr inbounds i8, i8* %1, i64 %idxprom, !dbg !506
  %3 = load i8, i8* %arrayidx, align 1, !dbg !506
  %conv = zext i8 %3 to i32, !dbg !506
  call void @putchar_uart(i32 %conv), !dbg !509
  %4 = load i32, i32* %i, align 4, !dbg !510
  %inc = add nsw i32 %4, 1, !dbg !510
  store i32 %inc, i32* %i, align 4, !dbg !510
  br label %for.cond, !dbg !511, !llvm.loop !512

for.end:                                          ; preds = %for.cond
  ret void, !dbg !514
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @benchmark_main() #0 !dbg !515 {
entry:
  %ctx = alloca %struct._SHA256Context, align 8
  %hash = alloca [32 x i8], align 16
  %data = alloca [256 x i8], align 16
  %i = alloca i32, align 4
  %c = alloca i32, align 4
  call void @llvm.dbg.declare(metadata %struct._SHA256Context* %ctx, metadata !516, metadata !DIExpression()), !dbg !529
  call void @llvm.dbg.declare(metadata [32 x i8]* %hash, metadata !530, metadata !DIExpression()), !dbg !534
  call void @llvm.dbg.declare(metadata [256 x i8]* %data, metadata !535, metadata !DIExpression()), !dbg !539
  call void @llvm.dbg.declare(metadata i32* %i, metadata !540, metadata !DIExpression()), !dbg !542
  store i32 0, i32* %i, align 4, !dbg !542
  br label %for.cond, !dbg !543

for.cond:                                         ; preds = %for.body, %entry
  %0 = load i32, i32* %i, align 4, !dbg !544
  %cmp = icmp slt i32 %0, 256, !dbg !546
  br i1 %cmp, label %for.body, label %for.end, !dbg !547

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %c, metadata !548, metadata !DIExpression()), !dbg !550
  %call = call i32 (...) bitcast (i32 ()* @getchar_uart to i32 (...)*)(), !dbg !551
  store i32 %call, i32* %c, align 4, !dbg !550
  %1 = load i32, i32* %c, align 4, !dbg !552
  %conv = trunc i32 %1 to i8, !dbg !553
  %2 = load i32, i32* %i, align 4, !dbg !554
  %idxprom = sext i32 %2 to i64, !dbg !555
  %arrayidx = getelementptr inbounds [256 x i8], [256 x i8]* %data, i64 0, i64 %idxprom, !dbg !555
  store i8 %conv, i8* %arrayidx, align 1, !dbg !556
  %3 = load i32, i32* %i, align 4, !dbg !557
  %inc = add nsw i32 %3, 1, !dbg !557
  store i32 %inc, i32* %i, align 4, !dbg !557
  br label %for.cond, !dbg !558, !llvm.loop !559

for.end:                                          ; preds = %for.cond
  call void @sha256_init(%struct._SHA256Context* %ctx), !dbg !561
  %arraydecay = getelementptr inbounds [32 x i8], [32 x i8]* %hash, i64 0, i64 0, !dbg !562
  call void @print_hash(i8* %arraydecay), !dbg !563
  %arraydecay1 = getelementptr inbounds [256 x i8], [256 x i8]* %data, i64 0, i64 0, !dbg !564
  call void @sha256_update(%struct._SHA256Context* %ctx, i8* %arraydecay1, i32 256), !dbg !565
  %arraydecay2 = getelementptr inbounds [32 x i8], [32 x i8]* %hash, i64 0, i64 0, !dbg !566
  call void @print_hash(i8* %arraydecay2), !dbg !567
  %arraydecay3 = getelementptr inbounds [32 x i8], [32 x i8]* %hash, i64 0, i64 0, !dbg !568
  call void @sha256_final(%struct._SHA256Context* %ctx, i8* %arraydecay3), !dbg !569
  %arraydecay4 = getelementptr inbounds [32 x i8], [32 x i8]* %hash, i64 0, i64 0, !dbg !570
  call void @print_hash(i8* %arraydecay4), !dbg !571
  ret i32 0, !dbg !572
}

; Function Attrs: noinline nounwind uwtable
define dso_local i8* @memcpy(i8* %destaddr, i8* %srcaddr, i64 %len) #0 !dbg !573 {
entry:
  %destaddr.addr = alloca i8*, align 8
  %srcaddr.addr = alloca i8*, align 8
  %len.addr = alloca i64, align 8
  %dest = alloca i8*, align 8
  %src = alloca i8*, align 8
  store i8* %destaddr, i8** %destaddr.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %destaddr.addr, metadata !580, metadata !DIExpression()), !dbg !581
  store i8* %srcaddr, i8** %srcaddr.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %srcaddr.addr, metadata !582, metadata !DIExpression()), !dbg !583
  store i64 %len, i64* %len.addr, align 8
  call void @llvm.dbg.declare(metadata i64* %len.addr, metadata !584, metadata !DIExpression()), !dbg !585
  call void @llvm.dbg.declare(metadata i8** %dest, metadata !586, metadata !DIExpression()), !dbg !588
  %0 = load i8*, i8** %destaddr.addr, align 8, !dbg !589
  store i8* %0, i8** %dest, align 8, !dbg !588
  call void @llvm.dbg.declare(metadata i8** %src, metadata !590, metadata !DIExpression()), !dbg !593
  %1 = load i8*, i8** %srcaddr.addr, align 8, !dbg !594
  store i8* %1, i8** %src, align 8, !dbg !593
  br label %while.cond, !dbg !595

while.cond:                                       ; preds = %while.body, %entry
  %2 = load i64, i64* %len.addr, align 8, !dbg !596
  %dec = add i64 %2, -1, !dbg !596
  store i64 %dec, i64* %len.addr, align 8, !dbg !596
  %cmp = icmp ugt i64 %2, 0, !dbg !597
  br i1 %cmp, label %while.body, label %while.end, !dbg !595

while.body:                                       ; preds = %while.cond
  %3 = load i8*, i8** %src, align 8, !dbg !598
  %incdec.ptr = getelementptr inbounds i8, i8* %3, i32 1, !dbg !598
  store i8* %incdec.ptr, i8** %src, align 8, !dbg !598
  %4 = load i8, i8* %3, align 1, !dbg !599
  %5 = load i8*, i8** %dest, align 8, !dbg !600
  %incdec.ptr1 = getelementptr inbounds i8, i8* %5, i32 1, !dbg !600
  store i8* %incdec.ptr1, i8** %dest, align 8, !dbg !600
  store i8 %4, i8* %5, align 1, !dbg !601
  br label %while.cond, !dbg !595, !llvm.loop !602

while.end:                                        ; preds = %while.cond
  %6 = load i8*, i8** %destaddr.addr, align 8, !dbg !603
  ret i8* %6, !dbg !604
}

; Function Attrs: noinline nounwind uwtable
define dso_local i8* @memset(i8* %dst, i32 %s, i64 %count) #0 !dbg !605 {
entry:
  %dst.addr = alloca i8*, align 8
  %s.addr = alloca i32, align 4
  %count.addr = alloca i64, align 8
  %a = alloca i8*, align 8
  store i8* %dst, i8** %dst.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %dst.addr, metadata !609, metadata !DIExpression()), !dbg !610
  store i32 %s, i32* %s.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %s.addr, metadata !611, metadata !DIExpression()), !dbg !612
  store i64 %count, i64* %count.addr, align 8
  call void @llvm.dbg.declare(metadata i64* %count.addr, metadata !613, metadata !DIExpression()), !dbg !614
  call void @llvm.dbg.declare(metadata i8** %a, metadata !615, metadata !DIExpression()), !dbg !616
  %0 = load i8*, i8** %dst.addr, align 8, !dbg !617
  store i8* %0, i8** %a, align 8, !dbg !616
  br label %while.cond, !dbg !618

while.cond:                                       ; preds = %while.body, %entry
  %1 = load i64, i64* %count.addr, align 8, !dbg !619
  %dec = add i64 %1, -1, !dbg !619
  store i64 %dec, i64* %count.addr, align 8, !dbg !619
  %cmp = icmp ugt i64 %1, 0, !dbg !620
  br i1 %cmp, label %while.body, label %while.end, !dbg !618

while.body:                                       ; preds = %while.cond
  %2 = load i32, i32* %s.addr, align 4, !dbg !621
  %conv = trunc i32 %2 to i8, !dbg !621
  %3 = load i8*, i8** %a, align 8, !dbg !622
  %incdec.ptr = getelementptr inbounds i8, i8* %3, i32 1, !dbg !622
  store i8* %incdec.ptr, i8** %a, align 8, !dbg !622
  store i8 %conv, i8* %3, align 1, !dbg !623
  br label %while.cond, !dbg !618, !llvm.loop !624

while.end:                                        ; preds = %while.cond
  %4 = load i8*, i8** %dst.addr, align 8, !dbg !625
  ret i8* %4, !dbg !626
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
!45 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!46 = !DILocalVariable(name: "a", scope: !42, file: !28, line: 6, type: !45)
!47 = !DILocation(line: 6, column: 9, scope: !42)
!48 = !DILocation(line: 7, column: 24, scope: !42)
!49 = !DILocation(line: 7, column: 5, scope: !42)
!50 = !DILocation(line: 8, column: 12, scope: !42)
!51 = !DILocation(line: 8, column: 5, scope: !42)
!52 = distinct !DISubprogram(name: "putchar_uart", scope: !28, file: !28, line: 11, type: !53, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !27, retainedNodes: !4)
!53 = !DISubroutineType(types: !54)
!54 = !{null, !45}
!55 = !DILocalVariable(name: "value", arg: 1, scope: !52, file: !28, line: 11, type: !45)
!56 = !DILocation(line: 11, column: 23, scope: !52)
!57 = !DILocation(line: 12, column: 38, scope: !52)
!58 = !DILocation(line: 12, column: 5, scope: !52)
!59 = !DILocation(line: 13, column: 1, scope: !52)
!60 = distinct !DISubprogram(name: "main", scope: !28, file: !28, line: 15, type: !43, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !27, retainedNodes: !4)
!61 = !DILocation(line: 17, column: 5, scope: !60)
!62 = !DILocation(line: 19, column: 1, scope: !60)
!63 = distinct !DISubprogram(name: "sha256_init", scope: !3, file: !3, line: 167, type: !64, scopeLine: 168, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!64 = !DISubroutineType(types: !65)
!65 = !{null, !66}
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "SHA256_CTX", file: !68, line: 54, baseType: !69)
!68 = !DIFile(filename: "code/sha256.h", directory: "/home/klee/project")
!69 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_SHA256Context", file: !68, line: 39, size: 896, elements: !70)
!70 = !{!71, !72, !76, !77}
!71 = !DIDerivedType(tag: DW_TAG_member, name: "totalLength", scope: !69, file: !68, line: 41, baseType: !16, size: 64)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "hash", scope: !69, file: !68, line: 42, baseType: !73, size: 256, offset: 64)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 256, elements: !74)
!74 = !{!75}
!75 = !DISubrange(count: 8)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "bufferLength", scope: !69, file: !68, line: 43, baseType: !13, size: 32, offset: 320)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "buffer", scope: !69, file: !68, line: 48, baseType: !78, size: 512, offset: 352)
!78 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !69, file: !68, line: 44, size: 512, elements: !79)
!79 = !{!80, !84}
!80 = !DIDerivedType(tag: DW_TAG_member, name: "words", scope: !78, file: !68, line: 46, baseType: !81, size: 512)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 512, elements: !82)
!82 = !{!83}
!83 = !DISubrange(count: 16)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "bytes", scope: !78, file: !68, line: 47, baseType: !85, size: 512)
!85 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 512, elements: !23)
!86 = !DILocalVariable(name: "sc", arg: 1, scope: !63, file: !3, line: 167, type: !66)
!87 = !DILocation(line: 167, column: 30, scope: !63)
!88 = !DILocation(line: 173, column: 5, scope: !63)
!89 = !DILocation(line: 173, column: 9, scope: !63)
!90 = !DILocation(line: 173, column: 21, scope: !63)
!91 = !DILocation(line: 174, column: 5, scope: !63)
!92 = !DILocation(line: 174, column: 9, scope: !63)
!93 = !DILocation(line: 174, column: 17, scope: !63)
!94 = !DILocation(line: 175, column: 5, scope: !63)
!95 = !DILocation(line: 175, column: 9, scope: !63)
!96 = !DILocation(line: 175, column: 17, scope: !63)
!97 = !DILocation(line: 176, column: 5, scope: !63)
!98 = !DILocation(line: 176, column: 9, scope: !63)
!99 = !DILocation(line: 176, column: 17, scope: !63)
!100 = !DILocation(line: 177, column: 5, scope: !63)
!101 = !DILocation(line: 177, column: 9, scope: !63)
!102 = !DILocation(line: 177, column: 17, scope: !63)
!103 = !DILocation(line: 178, column: 5, scope: !63)
!104 = !DILocation(line: 178, column: 9, scope: !63)
!105 = !DILocation(line: 178, column: 17, scope: !63)
!106 = !DILocation(line: 179, column: 5, scope: !63)
!107 = !DILocation(line: 179, column: 9, scope: !63)
!108 = !DILocation(line: 179, column: 17, scope: !63)
!109 = !DILocation(line: 180, column: 5, scope: !63)
!110 = !DILocation(line: 180, column: 9, scope: !63)
!111 = !DILocation(line: 180, column: 17, scope: !63)
!112 = !DILocation(line: 181, column: 5, scope: !63)
!113 = !DILocation(line: 181, column: 9, scope: !63)
!114 = !DILocation(line: 181, column: 17, scope: !63)
!115 = !DILocation(line: 182, column: 5, scope: !63)
!116 = !DILocation(line: 182, column: 9, scope: !63)
!117 = !DILocation(line: 182, column: 22, scope: !63)
!118 = !DILocation(line: 183, column: 1, scope: !63)
!119 = distinct !DISubprogram(name: "sha256_update", scope: !3, file: !3, line: 406, type: !120, scopeLine: 407, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!120 = !DISubroutineType(types: !121)
!121 = !{null, !66, !122, !13}
!122 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !123, size: 64)
!123 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!124 = !DILocalVariable(name: "sc", arg: 1, scope: !119, file: !3, line: 406, type: !66)
!125 = !DILocation(line: 406, column: 32, scope: !119)
!126 = !DILocalVariable(name: "vdata", arg: 2, scope: !119, file: !3, line: 406, type: !122)
!127 = !DILocation(line: 406, column: 48, scope: !119)
!128 = !DILocalVariable(name: "len", arg: 3, scope: !119, file: !3, line: 406, type: !13)
!129 = !DILocation(line: 406, column: 64, scope: !119)
!130 = !DILocalVariable(name: "data", scope: !119, file: !3, line: 408, type: !6)
!131 = !DILocation(line: 408, column: 20, scope: !119)
!132 = !DILocation(line: 408, column: 45, scope: !119)
!133 = !DILocalVariable(name: "bufferBytesLeft", scope: !119, file: !3, line: 409, type: !13)
!134 = !DILocation(line: 409, column: 14, scope: !119)
!135 = !DILocalVariable(name: "bytesToCopy", scope: !119, file: !3, line: 410, type: !13)
!136 = !DILocation(line: 410, column: 14, scope: !119)
!137 = !DILocalVariable(name: "needBurn", scope: !119, file: !3, line: 411, type: !45)
!138 = !DILocation(line: 411, column: 9, scope: !119)
!139 = !DILocation(line: 457, column: 5, scope: !119)
!140 = !DILocation(line: 457, column: 12, scope: !119)
!141 = !DILocation(line: 459, column: 33, scope: !142)
!142 = distinct !DILexicalBlock(scope: !119, file: !3, line: 458, column: 5)
!143 = !DILocation(line: 459, column: 37, scope: !142)
!144 = !DILocation(line: 459, column: 31, scope: !142)
!145 = !DILocation(line: 459, column: 27, scope: !142)
!146 = !DILocation(line: 459, column: 25, scope: !142)
!147 = !DILocation(line: 461, column: 23, scope: !142)
!148 = !DILocation(line: 461, column: 21, scope: !142)
!149 = !DILocation(line: 462, column: 13, scope: !150)
!150 = distinct !DILexicalBlock(scope: !142, file: !3, line: 462, column: 13)
!151 = !DILocation(line: 462, column: 27, scope: !150)
!152 = !DILocation(line: 462, column: 25, scope: !150)
!153 = !DILocation(line: 462, column: 13, scope: !142)
!154 = !DILocation(line: 463, column: 27, scope: !150)
!155 = !DILocation(line: 463, column: 25, scope: !150)
!156 = !DILocation(line: 463, column: 13, scope: !150)
!157 = !DILocation(line: 465, column: 17, scope: !142)
!158 = !DILocation(line: 465, column: 21, scope: !142)
!159 = !DILocation(line: 465, column: 28, scope: !142)
!160 = !DILocation(line: 465, column: 34, scope: !142)
!161 = !DILocation(line: 465, column: 38, scope: !142)
!162 = !DILocation(line: 465, column: 53, scope: !142)
!163 = !DILocation(line: 465, column: 59, scope: !142)
!164 = !DILocation(line: 465, column: 9, scope: !142)
!165 = !DILocation(line: 467, column: 28, scope: !142)
!166 = !DILocation(line: 467, column: 40, scope: !142)
!167 = !DILocation(line: 467, column: 9, scope: !142)
!168 = !DILocation(line: 467, column: 13, scope: !142)
!169 = !DILocation(line: 467, column: 25, scope: !142)
!170 = !DILocation(line: 469, column: 29, scope: !142)
!171 = !DILocation(line: 469, column: 9, scope: !142)
!172 = !DILocation(line: 469, column: 13, scope: !142)
!173 = !DILocation(line: 469, column: 26, scope: !142)
!174 = !DILocation(line: 470, column: 17, scope: !142)
!175 = !DILocation(line: 470, column: 14, scope: !142)
!176 = !DILocation(line: 471, column: 16, scope: !142)
!177 = !DILocation(line: 471, column: 13, scope: !142)
!178 = !DILocation(line: 473, column: 13, scope: !179)
!179 = distinct !DILexicalBlock(scope: !142, file: !3, line: 473, column: 13)
!180 = !DILocation(line: 473, column: 17, scope: !179)
!181 = !DILocation(line: 473, column: 30, scope: !179)
!182 = !DILocation(line: 473, column: 13, scope: !142)
!183 = !DILocation(line: 475, column: 24, scope: !184)
!184 = distinct !DILexicalBlock(scope: !179, file: !3, line: 474, column: 9)
!185 = !DILocation(line: 475, column: 28, scope: !184)
!186 = !DILocation(line: 475, column: 32, scope: !184)
!187 = !DILocation(line: 475, column: 39, scope: !184)
!188 = !DILocation(line: 475, column: 13, scope: !184)
!189 = !DILocation(line: 476, column: 22, scope: !184)
!190 = !DILocation(line: 477, column: 13, scope: !184)
!191 = !DILocation(line: 477, column: 17, scope: !184)
!192 = !DILocation(line: 477, column: 30, scope: !184)
!193 = !DILocation(line: 478, column: 9, scope: !184)
!194 = distinct !{!194, !139, !195, !196}
!195 = !DILocation(line: 479, column: 5, scope: !119)
!196 = !{!"llvm.loop.mustprogress"}
!197 = !DILocation(line: 482, column: 9, scope: !198)
!198 = distinct !DILexicalBlock(scope: !119, file: !3, line: 482, column: 9)
!199 = !DILocation(line: 482, column: 9, scope: !119)
!200 = !DILocation(line: 483, column: 9, scope: !198)
!201 = !DILocation(line: 484, column: 1, scope: !119)
!202 = distinct !DISubprogram(name: "SHA256Guts", scope: !3, file: !3, line: 197, type: !203, scopeLine: 198, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!203 = !DISubroutineType(types: !204)
!204 = !{null, !66, !205}
!205 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!206 = !DILocalVariable(name: "sc", arg: 1, scope: !202, file: !3, line: 197, type: !66)
!207 = !DILocation(line: 197, column: 24, scope: !202)
!208 = !DILocalVariable(name: "cbuf", arg: 2, scope: !202, file: !3, line: 197, type: !205)
!209 = !DILocation(line: 197, column: 44, scope: !202)
!210 = !DILocalVariable(name: "buf", scope: !202, file: !3, line: 199, type: !211)
!211 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 2048, elements: !23)
!212 = !DILocation(line: 199, column: 14, scope: !202)
!213 = !DILocalVariable(name: "W", scope: !202, file: !3, line: 200, type: !214)
!214 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!215 = !DILocation(line: 200, column: 15, scope: !202)
!216 = !DILocalVariable(name: "W2", scope: !202, file: !3, line: 200, type: !214)
!217 = !DILocation(line: 200, column: 19, scope: !202)
!218 = !DILocalVariable(name: "W7", scope: !202, file: !3, line: 200, type: !214)
!219 = !DILocation(line: 200, column: 24, scope: !202)
!220 = !DILocalVariable(name: "W15", scope: !202, file: !3, line: 200, type: !214)
!221 = !DILocation(line: 200, column: 29, scope: !202)
!222 = !DILocalVariable(name: "W16", scope: !202, file: !3, line: 200, type: !214)
!223 = !DILocation(line: 200, column: 35, scope: !202)
!224 = !DILocalVariable(name: "a", scope: !202, file: !3, line: 201, type: !13)
!225 = !DILocation(line: 201, column: 14, scope: !202)
!226 = !DILocalVariable(name: "b", scope: !202, file: !3, line: 201, type: !13)
!227 = !DILocation(line: 201, column: 17, scope: !202)
!228 = !DILocalVariable(name: "c", scope: !202, file: !3, line: 201, type: !13)
!229 = !DILocation(line: 201, column: 20, scope: !202)
!230 = !DILocalVariable(name: "d", scope: !202, file: !3, line: 201, type: !13)
!231 = !DILocation(line: 201, column: 23, scope: !202)
!232 = !DILocalVariable(name: "e", scope: !202, file: !3, line: 201, type: !13)
!233 = !DILocation(line: 201, column: 26, scope: !202)
!234 = !DILocalVariable(name: "f", scope: !202, file: !3, line: 201, type: !13)
!235 = !DILocation(line: 201, column: 29, scope: !202)
!236 = !DILocalVariable(name: "g", scope: !202, file: !3, line: 201, type: !13)
!237 = !DILocation(line: 201, column: 32, scope: !202)
!238 = !DILocalVariable(name: "h", scope: !202, file: !3, line: 201, type: !13)
!239 = !DILocation(line: 201, column: 35, scope: !202)
!240 = !DILocalVariable(name: "t1", scope: !202, file: !3, line: 202, type: !13)
!241 = !DILocation(line: 202, column: 14, scope: !202)
!242 = !DILocalVariable(name: "t2", scope: !202, file: !3, line: 202, type: !13)
!243 = !DILocation(line: 202, column: 18, scope: !202)
!244 = !DILocalVariable(name: "Kp", scope: !202, file: !3, line: 203, type: !205)
!245 = !DILocation(line: 203, column: 21, scope: !202)
!246 = !DILocalVariable(name: "i", scope: !202, file: !3, line: 204, type: !45)
!247 = !DILocation(line: 204, column: 9, scope: !202)
!248 = !DILocation(line: 206, column: 9, scope: !202)
!249 = !DILocation(line: 206, column: 7, scope: !202)
!250 = !DILocation(line: 208, column: 12, scope: !251)
!251 = distinct !DILexicalBlock(scope: !202, file: !3, line: 208, column: 5)
!252 = !DILocation(line: 208, column: 10, scope: !251)
!253 = !DILocation(line: 208, column: 18, scope: !254)
!254 = distinct !DILexicalBlock(scope: !251, file: !3, line: 208, column: 5)
!255 = !DILocation(line: 208, column: 20, scope: !254)
!256 = !DILocation(line: 208, column: 5, scope: !251)
!257 = !DILocation(line: 210, column: 18, scope: !258)
!258 = distinct !DILexicalBlock(scope: !254, file: !3, line: 209, column: 5)
!259 = !DILocation(line: 210, column: 12, scope: !258)
!260 = !DILocation(line: 210, column: 16, scope: !258)
!261 = !DILocation(line: 211, column: 13, scope: !258)
!262 = !DILocation(line: 208, column: 27, scope: !254)
!263 = !DILocation(line: 208, column: 5, scope: !254)
!264 = distinct !{!264, !256, !265, !196}
!265 = !DILocation(line: 212, column: 5, scope: !251)
!266 = !DILocation(line: 214, column: 12, scope: !202)
!267 = !DILocation(line: 214, column: 9, scope: !202)
!268 = !DILocation(line: 215, column: 12, scope: !202)
!269 = !DILocation(line: 215, column: 9, scope: !202)
!270 = !DILocation(line: 216, column: 11, scope: !202)
!271 = !DILocation(line: 216, column: 8, scope: !202)
!272 = !DILocation(line: 217, column: 11, scope: !202)
!273 = !DILocation(line: 217, column: 8, scope: !202)
!274 = !DILocation(line: 219, column: 12, scope: !275)
!275 = distinct !DILexicalBlock(scope: !202, file: !3, line: 219, column: 5)
!276 = !DILocation(line: 219, column: 10, scope: !275)
!277 = !DILocation(line: 219, column: 18, scope: !278)
!278 = distinct !DILexicalBlock(scope: !275, file: !3, line: 219, column: 5)
!279 = !DILocation(line: 219, column: 20, scope: !278)
!280 = !DILocation(line: 219, column: 5, scope: !275)
!281 = !DILocation(line: 221, column: 18, scope: !282)
!282 = distinct !DILexicalBlock(scope: !278, file: !3, line: 220, column: 5)
!283 = !DILocation(line: 221, column: 36, scope: !282)
!284 = !DILocation(line: 221, column: 32, scope: !282)
!285 = !DILocation(line: 221, column: 30, scope: !282)
!286 = !DILocation(line: 221, column: 42, scope: !282)
!287 = !DILocation(line: 221, column: 40, scope: !282)
!288 = !DILocation(line: 221, column: 62, scope: !282)
!289 = !DILocation(line: 221, column: 57, scope: !282)
!290 = !DILocation(line: 221, column: 55, scope: !282)
!291 = !DILocation(line: 221, column: 12, scope: !282)
!292 = !DILocation(line: 221, column: 16, scope: !282)
!293 = !DILocation(line: 222, column: 11, scope: !282)
!294 = !DILocation(line: 223, column: 12, scope: !282)
!295 = !DILocation(line: 219, column: 27, scope: !278)
!296 = !DILocation(line: 219, column: 5, scope: !278)
!297 = distinct !{!297, !280, !298, !196}
!298 = !DILocation(line: 224, column: 5, scope: !275)
!299 = !DILocation(line: 226, column: 9, scope: !202)
!300 = !DILocation(line: 226, column: 13, scope: !202)
!301 = !DILocation(line: 226, column: 7, scope: !202)
!302 = !DILocation(line: 227, column: 9, scope: !202)
!303 = !DILocation(line: 227, column: 13, scope: !202)
!304 = !DILocation(line: 227, column: 7, scope: !202)
!305 = !DILocation(line: 228, column: 9, scope: !202)
!306 = !DILocation(line: 228, column: 13, scope: !202)
!307 = !DILocation(line: 228, column: 7, scope: !202)
!308 = !DILocation(line: 229, column: 9, scope: !202)
!309 = !DILocation(line: 229, column: 13, scope: !202)
!310 = !DILocation(line: 229, column: 7, scope: !202)
!311 = !DILocation(line: 230, column: 9, scope: !202)
!312 = !DILocation(line: 230, column: 13, scope: !202)
!313 = !DILocation(line: 230, column: 7, scope: !202)
!314 = !DILocation(line: 231, column: 9, scope: !202)
!315 = !DILocation(line: 231, column: 13, scope: !202)
!316 = !DILocation(line: 231, column: 7, scope: !202)
!317 = !DILocation(line: 232, column: 9, scope: !202)
!318 = !DILocation(line: 232, column: 13, scope: !202)
!319 = !DILocation(line: 232, column: 7, scope: !202)
!320 = !DILocation(line: 233, column: 9, scope: !202)
!321 = !DILocation(line: 233, column: 13, scope: !202)
!322 = !DILocation(line: 233, column: 7, scope: !202)
!323 = !DILocation(line: 235, column: 8, scope: !202)
!324 = !DILocation(line: 236, column: 9, scope: !202)
!325 = !DILocation(line: 236, column: 7, scope: !202)
!326 = !DILocation(line: 252, column: 12, scope: !327)
!327 = distinct !DILexicalBlock(scope: !202, file: !3, line: 252, column: 5)
!328 = !DILocation(line: 252, column: 10, scope: !327)
!329 = !DILocation(line: 252, column: 18, scope: !330)
!330 = distinct !DILexicalBlock(scope: !327, file: !3, line: 252, column: 5)
!331 = !DILocation(line: 252, column: 20, scope: !330)
!332 = !DILocation(line: 252, column: 5, scope: !327)
!333 = !DILocation(line: 254, column: 9, scope: !334)
!334 = distinct !DILexicalBlock(scope: !335, file: !3, line: 254, column: 9)
!335 = distinct !DILexicalBlock(scope: !330, file: !3, line: 253, column: 5)
!336 = !DILocation(line: 255, column: 9, scope: !337)
!337 = distinct !DILexicalBlock(scope: !335, file: !3, line: 255, column: 9)
!338 = !DILocation(line: 256, column: 9, scope: !339)
!339 = distinct !DILexicalBlock(scope: !335, file: !3, line: 256, column: 9)
!340 = !DILocation(line: 257, column: 9, scope: !341)
!341 = distinct !DILexicalBlock(scope: !335, file: !3, line: 257, column: 9)
!342 = !DILocation(line: 252, column: 27, scope: !330)
!343 = !DILocation(line: 252, column: 5, scope: !330)
!344 = distinct !{!344, !332, !345, !196}
!345 = !DILocation(line: 258, column: 5, scope: !327)
!346 = !DILocation(line: 396, column: 20, scope: !202)
!347 = !DILocation(line: 396, column: 5, scope: !202)
!348 = !DILocation(line: 396, column: 9, scope: !202)
!349 = !DILocation(line: 396, column: 17, scope: !202)
!350 = !DILocation(line: 397, column: 20, scope: !202)
!351 = !DILocation(line: 397, column: 5, scope: !202)
!352 = !DILocation(line: 397, column: 9, scope: !202)
!353 = !DILocation(line: 397, column: 17, scope: !202)
!354 = !DILocation(line: 398, column: 20, scope: !202)
!355 = !DILocation(line: 398, column: 5, scope: !202)
!356 = !DILocation(line: 398, column: 9, scope: !202)
!357 = !DILocation(line: 398, column: 17, scope: !202)
!358 = !DILocation(line: 399, column: 20, scope: !202)
!359 = !DILocation(line: 399, column: 5, scope: !202)
!360 = !DILocation(line: 399, column: 9, scope: !202)
!361 = !DILocation(line: 399, column: 17, scope: !202)
!362 = !DILocation(line: 400, column: 20, scope: !202)
!363 = !DILocation(line: 400, column: 5, scope: !202)
!364 = !DILocation(line: 400, column: 9, scope: !202)
!365 = !DILocation(line: 400, column: 17, scope: !202)
!366 = !DILocation(line: 401, column: 20, scope: !202)
!367 = !DILocation(line: 401, column: 5, scope: !202)
!368 = !DILocation(line: 401, column: 9, scope: !202)
!369 = !DILocation(line: 401, column: 17, scope: !202)
!370 = !DILocation(line: 402, column: 20, scope: !202)
!371 = !DILocation(line: 402, column: 5, scope: !202)
!372 = !DILocation(line: 402, column: 9, scope: !202)
!373 = !DILocation(line: 402, column: 17, scope: !202)
!374 = !DILocation(line: 403, column: 20, scope: !202)
!375 = !DILocation(line: 403, column: 5, scope: !202)
!376 = !DILocation(line: 403, column: 9, scope: !202)
!377 = !DILocation(line: 403, column: 17, scope: !202)
!378 = !DILocation(line: 404, column: 1, scope: !202)
!379 = distinct !DISubprogram(name: "burnStack", scope: !3, file: !3, line: 186, type: !53, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!380 = !DILocalVariable(name: "size", arg: 1, scope: !379, file: !3, line: 186, type: !45)
!381 = !DILocation(line: 186, column: 15, scope: !379)
!382 = !DILocalVariable(name: "buf", scope: !379, file: !3, line: 188, type: !383)
!383 = !DICompositeType(tag: DW_TAG_array_type, baseType: !384, size: 1024, elements: !385)
!384 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!385 = !{!386}
!386 = !DISubrange(count: 128)
!387 = !DILocation(line: 188, column: 10, scope: !379)
!388 = !DILocation(line: 190, column: 5, scope: !379)
!389 = !DILocation(line: 191, column: 10, scope: !379)
!390 = !DILocation(line: 192, column: 9, scope: !391)
!391 = distinct !DILexicalBlock(scope: !379, file: !3, line: 192, column: 9)
!392 = !DILocation(line: 192, column: 14, scope: !391)
!393 = !DILocation(line: 192, column: 9, scope: !379)
!394 = !DILocation(line: 193, column: 19, scope: !391)
!395 = !DILocation(line: 193, column: 9, scope: !391)
!396 = !DILocation(line: 194, column: 1, scope: !379)
!397 = distinct !DISubprogram(name: "sha256_final", scope: !3, file: !3, line: 486, type: !398, scopeLine: 487, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!398 = !DISubroutineType(types: !399)
!399 = !{null, !66, !400}
!400 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!401 = !DILocalVariable(name: "sc", arg: 1, scope: !397, file: !3, line: 486, type: !66)
!402 = !DILocation(line: 486, column: 31, scope: !397)
!403 = !DILocalVariable(name: "hash", arg: 2, scope: !397, file: !3, line: 486, type: !400)
!404 = !DILocation(line: 486, column: 43, scope: !397)
!405 = !DILocalVariable(name: "bytesToPad", scope: !397, file: !3, line: 488, type: !13)
!406 = !DILocation(line: 488, column: 14, scope: !397)
!407 = !DILocalVariable(name: "lengthPad", scope: !397, file: !3, line: 489, type: !16)
!408 = !DILocation(line: 489, column: 14, scope: !397)
!409 = !DILocalVariable(name: "i", scope: !397, file: !3, line: 490, type: !45)
!410 = !DILocation(line: 490, column: 9, scope: !397)
!411 = !DILocation(line: 492, column: 25, scope: !397)
!412 = !DILocation(line: 492, column: 29, scope: !397)
!413 = !DILocation(line: 492, column: 23, scope: !397)
!414 = !DILocation(line: 492, column: 18, scope: !397)
!415 = !DILocation(line: 492, column: 16, scope: !397)
!416 = !DILocation(line: 493, column: 9, scope: !417)
!417 = distinct !DILexicalBlock(scope: !397, file: !3, line: 493, column: 9)
!418 = !DILocation(line: 493, column: 20, scope: !417)
!419 = !DILocation(line: 493, column: 9, scope: !397)
!420 = !DILocation(line: 494, column: 20, scope: !417)
!421 = !DILocation(line: 494, column: 9, scope: !417)
!422 = !DILocation(line: 496, column: 17, scope: !397)
!423 = !DILocation(line: 496, column: 15, scope: !397)
!424 = !DILocation(line: 498, column: 19, scope: !397)
!425 = !DILocation(line: 498, column: 32, scope: !397)
!426 = !DILocation(line: 498, column: 5, scope: !397)
!427 = !DILocation(line: 499, column: 19, scope: !397)
!428 = !DILocation(line: 499, column: 23, scope: !397)
!429 = !DILocation(line: 499, column: 5, scope: !397)
!430 = !DILocation(line: 501, column: 9, scope: !431)
!431 = distinct !DILexicalBlock(scope: !397, file: !3, line: 501, column: 9)
!432 = !DILocation(line: 501, column: 9, scope: !397)
!433 = !DILocation(line: 503, column: 16, scope: !434)
!434 = distinct !DILexicalBlock(scope: !435, file: !3, line: 503, column: 9)
!435 = distinct !DILexicalBlock(scope: !431, file: !3, line: 502, column: 5)
!436 = !DILocation(line: 503, column: 14, scope: !434)
!437 = !DILocation(line: 503, column: 21, scope: !438)
!438 = distinct !DILexicalBlock(scope: !434, file: !3, line: 503, column: 9)
!439 = !DILocation(line: 503, column: 23, scope: !438)
!440 = !DILocation(line: 503, column: 9, scope: !434)
!441 = !DILocation(line: 508, column: 33, scope: !442)
!442 = distinct !DILexicalBlock(scope: !438, file: !3, line: 504, column: 9)
!443 = !DILocation(line: 508, column: 37, scope: !442)
!444 = !DILocation(line: 508, column: 42, scope: !442)
!445 = !DILocation(line: 508, column: 45, scope: !442)
!446 = !DILocation(line: 508, column: 23, scope: !442)
!447 = !DILocation(line: 508, column: 13, scope: !442)
!448 = !DILocation(line: 508, column: 21, scope: !442)
!449 = !DILocation(line: 509, column: 33, scope: !442)
!450 = !DILocation(line: 509, column: 37, scope: !442)
!451 = !DILocation(line: 509, column: 42, scope: !442)
!452 = !DILocation(line: 509, column: 45, scope: !442)
!453 = !DILocation(line: 509, column: 23, scope: !442)
!454 = !DILocation(line: 509, column: 13, scope: !442)
!455 = !DILocation(line: 509, column: 21, scope: !442)
!456 = !DILocation(line: 510, column: 33, scope: !442)
!457 = !DILocation(line: 510, column: 37, scope: !442)
!458 = !DILocation(line: 510, column: 42, scope: !442)
!459 = !DILocation(line: 510, column: 45, scope: !442)
!460 = !DILocation(line: 510, column: 23, scope: !442)
!461 = !DILocation(line: 510, column: 13, scope: !442)
!462 = !DILocation(line: 510, column: 21, scope: !442)
!463 = !DILocation(line: 511, column: 32, scope: !442)
!464 = !DILocation(line: 511, column: 36, scope: !442)
!465 = !DILocation(line: 511, column: 41, scope: !442)
!466 = !DILocation(line: 511, column: 23, scope: !442)
!467 = !DILocation(line: 511, column: 13, scope: !442)
!468 = !DILocation(line: 511, column: 21, scope: !442)
!469 = !DILocation(line: 513, column: 18, scope: !442)
!470 = !DILocation(line: 503, column: 45, scope: !438)
!471 = !DILocation(line: 503, column: 9, scope: !438)
!472 = distinct !{!472, !440, !473, !196}
!473 = !DILocation(line: 514, column: 9, scope: !434)
!474 = !DILocation(line: 516, column: 1, scope: !397)
!475 = distinct !DISubprogram(name: "_byteswap64", scope: !3, file: !3, line: 102, type: !476, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!476 = !DISubroutineType(types: !477)
!477 = !{!16, !16}
!478 = !DILocalVariable(name: "x", arg: 1, scope: !475, file: !3, line: 102, type: !16)
!479 = !DILocation(line: 102, column: 45, scope: !475)
!480 = !DILocalVariable(name: "a", scope: !475, file: !3, line: 104, type: !13)
!481 = !DILocation(line: 104, column: 14, scope: !475)
!482 = !DILocation(line: 104, column: 18, scope: !475)
!483 = !DILocation(line: 104, column: 20, scope: !475)
!484 = !DILocalVariable(name: "b", scope: !475, file: !3, line: 105, type: !13)
!485 = !DILocation(line: 105, column: 14, scope: !475)
!486 = !DILocation(line: 105, column: 28, scope: !475)
!487 = !DILocation(line: 105, column: 18, scope: !475)
!488 = !DILocation(line: 106, column: 23, scope: !475)
!489 = !DILocation(line: 106, column: 35, scope: !475)
!490 = !DILocation(line: 106, column: 54, scope: !475)
!491 = !DILocation(line: 106, column: 42, scope: !475)
!492 = !DILocation(line: 106, column: 5, scope: !475)
!493 = distinct !DISubprogram(name: "print_hash", scope: !30, file: !30, line: 10, type: !494, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !29, retainedNodes: !4)
!494 = !DISubroutineType(types: !495)
!495 = !{null, !400}
!496 = !DILocalVariable(name: "hash", arg: 1, scope: !493, file: !30, line: 10, type: !400)
!497 = !DILocation(line: 10, column: 26, scope: !493)
!498 = !DILocalVariable(name: "i", scope: !499, file: !30, line: 11, type: !45)
!499 = distinct !DILexicalBlock(scope: !493, file: !30, line: 11, column: 5)
!500 = !DILocation(line: 11, column: 14, scope: !499)
!501 = !DILocation(line: 11, column: 10, scope: !499)
!502 = !DILocation(line: 11, column: 21, scope: !503)
!503 = distinct !DILexicalBlock(scope: !499, file: !30, line: 11, column: 5)
!504 = !DILocation(line: 11, column: 23, scope: !503)
!505 = !DILocation(line: 11, column: 5, scope: !499)
!506 = !DILocation(line: 12, column: 22, scope: !507)
!507 = distinct !DILexicalBlock(scope: !503, file: !30, line: 11, column: 44)
!508 = !DILocation(line: 12, column: 27, scope: !507)
!509 = !DILocation(line: 12, column: 9, scope: !507)
!510 = !DILocation(line: 11, column: 40, scope: !503)
!511 = !DILocation(line: 11, column: 5, scope: !503)
!512 = distinct !{!512, !505, !513, !196}
!513 = !DILocation(line: 13, column: 5, scope: !499)
!514 = !DILocation(line: 14, column: 1, scope: !493)
!515 = distinct !DISubprogram(name: "benchmark_main", scope: !30, file: !30, line: 17, type: !43, scopeLine: 17, spFlags: DISPFlagDefinition, unit: !29, retainedNodes: !4)
!516 = !DILocalVariable(name: "ctx", scope: !515, file: !30, line: 19, type: !517)
!517 = !DIDerivedType(tag: DW_TAG_typedef, name: "SHA256_CTX", file: !518, line: 54, baseType: !519)
!518 = !DIFile(filename: "./code/sha256.h", directory: "/home/klee/project")
!519 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_SHA256Context", file: !518, line: 39, size: 896, elements: !520)
!520 = !{!521, !522, !523, !524}
!521 = !DIDerivedType(tag: DW_TAG_member, name: "totalLength", scope: !519, file: !518, line: 41, baseType: !16, size: 64)
!522 = !DIDerivedType(tag: DW_TAG_member, name: "hash", scope: !519, file: !518, line: 42, baseType: !73, size: 256, offset: 64)
!523 = !DIDerivedType(tag: DW_TAG_member, name: "bufferLength", scope: !519, file: !518, line: 43, baseType: !13, size: 32, offset: 320)
!524 = !DIDerivedType(tag: DW_TAG_member, name: "buffer", scope: !519, file: !518, line: 48, baseType: !525, size: 512, offset: 352)
!525 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !519, file: !518, line: 44, size: 512, elements: !526)
!526 = !{!527, !528}
!527 = !DIDerivedType(tag: DW_TAG_member, name: "words", scope: !525, file: !518, line: 46, baseType: !81, size: 512)
!528 = !DIDerivedType(tag: DW_TAG_member, name: "bytes", scope: !525, file: !518, line: 47, baseType: !85, size: 512)
!529 = !DILocation(line: 19, column: 16, scope: !515)
!530 = !DILocalVariable(name: "hash", scope: !515, file: !30, line: 20, type: !531)
!531 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 256, elements: !532)
!532 = !{!533}
!533 = !DISubrange(count: 32)
!534 = !DILocation(line: 20, column: 13, scope: !515)
!535 = !DILocalVariable(name: "data", scope: !515, file: !30, line: 21, type: !536)
!536 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 2048, elements: !537)
!537 = !{!538}
!538 = !DISubrange(count: 256)
!539 = !DILocation(line: 21, column: 19, scope: !515)
!540 = !DILocalVariable(name: "i", scope: !541, file: !30, line: 23, type: !45)
!541 = distinct !DILexicalBlock(scope: !515, file: !30, line: 23, column: 5)
!542 = !DILocation(line: 23, column: 14, scope: !541)
!543 = !DILocation(line: 23, column: 10, scope: !541)
!544 = !DILocation(line: 23, column: 21, scope: !545)
!545 = distinct !DILexicalBlock(scope: !541, file: !30, line: 23, column: 5)
!546 = !DILocation(line: 23, column: 23, scope: !545)
!547 = !DILocation(line: 23, column: 5, scope: !541)
!548 = !DILocalVariable(name: "c", scope: !549, file: !30, line: 24, type: !45)
!549 = distinct !DILexicalBlock(scope: !545, file: !30, line: 23, column: 35)
!550 = !DILocation(line: 24, column: 13, scope: !549)
!551 = !DILocation(line: 24, column: 17, scope: !549)
!552 = !DILocation(line: 25, column: 34, scope: !549)
!553 = !DILocation(line: 25, column: 19, scope: !549)
!554 = !DILocation(line: 25, column: 14, scope: !549)
!555 = !DILocation(line: 25, column: 9, scope: !549)
!556 = !DILocation(line: 25, column: 17, scope: !549)
!557 = !DILocation(line: 23, column: 30, scope: !545)
!558 = !DILocation(line: 23, column: 5, scope: !545)
!559 = distinct !{!559, !547, !560, !196}
!560 = !DILocation(line: 26, column: 5, scope: !541)
!561 = !DILocation(line: 28, column: 5, scope: !515)
!562 = !DILocation(line: 29, column: 17, scope: !515)
!563 = !DILocation(line: 29, column: 6, scope: !515)
!564 = !DILocation(line: 30, column: 25, scope: !515)
!565 = !DILocation(line: 30, column: 5, scope: !515)
!566 = !DILocation(line: 31, column: 17, scope: !515)
!567 = !DILocation(line: 31, column: 6, scope: !515)
!568 = !DILocation(line: 32, column: 24, scope: !515)
!569 = !DILocation(line: 32, column: 5, scope: !515)
!570 = !DILocation(line: 34, column: 16, scope: !515)
!571 = !DILocation(line: 34, column: 5, scope: !515)
!572 = !DILocation(line: 36, column: 5, scope: !515)
!573 = distinct !DISubprogram(name: "memcpy", scope: !574, file: !574, line: 12, type: !575, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !32, retainedNodes: !4)
!574 = !DIFile(filename: "klee_src/runtime/Freestanding/memcpy.c", directory: "/tmp")
!575 = !DISubroutineType(types: !576)
!576 = !{!577, !577, !122, !578}
!577 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!578 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !579, line: 46, baseType: !18)
!579 = !DIFile(filename: "llvm-130-install_O_D_A/lib/clang/13.0.1/include/stddef.h", directory: "/tmp")
!580 = !DILocalVariable(name: "destaddr", arg: 1, scope: !573, file: !574, line: 12, type: !577)
!581 = !DILocation(line: 12, column: 20, scope: !573)
!582 = !DILocalVariable(name: "srcaddr", arg: 2, scope: !573, file: !574, line: 12, type: !122)
!583 = !DILocation(line: 12, column: 42, scope: !573)
!584 = !DILocalVariable(name: "len", arg: 3, scope: !573, file: !574, line: 12, type: !578)
!585 = !DILocation(line: 12, column: 58, scope: !573)
!586 = !DILocalVariable(name: "dest", scope: !573, file: !574, line: 13, type: !587)
!587 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !384, size: 64)
!588 = !DILocation(line: 13, column: 9, scope: !573)
!589 = !DILocation(line: 13, column: 16, scope: !573)
!590 = !DILocalVariable(name: "src", scope: !573, file: !574, line: 14, type: !591)
!591 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !592, size: 64)
!592 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !384)
!593 = !DILocation(line: 14, column: 15, scope: !573)
!594 = !DILocation(line: 14, column: 21, scope: !573)
!595 = !DILocation(line: 16, column: 3, scope: !573)
!596 = !DILocation(line: 16, column: 13, scope: !573)
!597 = !DILocation(line: 16, column: 16, scope: !573)
!598 = !DILocation(line: 17, column: 19, scope: !573)
!599 = !DILocation(line: 17, column: 15, scope: !573)
!600 = !DILocation(line: 17, column: 10, scope: !573)
!601 = !DILocation(line: 17, column: 13, scope: !573)
!602 = distinct !{!602, !595, !598, !196}
!603 = !DILocation(line: 18, column: 10, scope: !573)
!604 = !DILocation(line: 18, column: 3, scope: !573)
!605 = distinct !DISubprogram(name: "memset", scope: !606, file: !606, line: 12, type: !607, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !34, retainedNodes: !4)
!606 = !DIFile(filename: "klee_src/runtime/Freestanding/memset.c", directory: "/tmp")
!607 = !DISubroutineType(types: !608)
!608 = !{!577, !577, !45, !578}
!609 = !DILocalVariable(name: "dst", arg: 1, scope: !605, file: !606, line: 12, type: !577)
!610 = !DILocation(line: 12, column: 20, scope: !605)
!611 = !DILocalVariable(name: "s", arg: 2, scope: !605, file: !606, line: 12, type: !45)
!612 = !DILocation(line: 12, column: 29, scope: !605)
!613 = !DILocalVariable(name: "count", arg: 3, scope: !605, file: !606, line: 12, type: !578)
!614 = !DILocation(line: 12, column: 39, scope: !605)
!615 = !DILocalVariable(name: "a", scope: !605, file: !606, line: 13, type: !587)
!616 = !DILocation(line: 13, column: 9, scope: !605)
!617 = !DILocation(line: 13, column: 13, scope: !605)
!618 = !DILocation(line: 14, column: 3, scope: !605)
!619 = !DILocation(line: 14, column: 15, scope: !605)
!620 = !DILocation(line: 14, column: 18, scope: !605)
!621 = !DILocation(line: 15, column: 12, scope: !605)
!622 = !DILocation(line: 15, column: 7, scope: !605)
!623 = !DILocation(line: 15, column: 10, scope: !605)
!624 = distinct !{!624, !618, !621, !196}
!625 = !DILocation(line: 16, column: 10, scope: !605)
!626 = !DILocation(line: 16, column: 3, scope: !605)
