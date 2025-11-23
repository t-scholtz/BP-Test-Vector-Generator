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
define dso_local i32 @getchar_uart() #0 !dbg !41 {
entry:
  %a = alloca i32, align 4
  call void @llvm.dbg.declare(metadata i32* %a, metadata !45, metadata !DIExpression()), !dbg !46
  %0 = bitcast i32* %a to i8*, !dbg !47
  call void @klee_make_symbolic(i8* %0, i64 4, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @.str, i64 0, i64 0)), !dbg !48
  %1 = load i32, i32* %a, align 4, !dbg !49
  ret i32 %1, !dbg !50
}

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local void @klee_make_symbolic(i8*, i64, i8*) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @putchar_uart(i32 %value) #0 !dbg !51 {
entry:
  %value.addr = alloca i32, align 4
  store i32 %value, i32* %value.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %value.addr, metadata !54, metadata !DIExpression()), !dbg !55
  %0 = load i32, i32* %value.addr, align 4, !dbg !56
  call void (i8*, ...) @klee_print_expr(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @.str.1, i64 0, i64 0), i32 %0), !dbg !57
  ret void, !dbg !58
}

declare dso_local void @klee_print_expr(i8*, ...) #2

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !59 {
entry:
  %call = call i32 bitcast (void ()* @benchmark_main to i32 ()*)(), !dbg !60
  ret i32 0, !dbg !61
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @sha256_init(%struct._SHA256Context* %sc) #0 !dbg !62 {
entry:
  %sc.addr = alloca %struct._SHA256Context*, align 8
  store %struct._SHA256Context* %sc, %struct._SHA256Context** %sc.addr, align 8
  call void @llvm.dbg.declare(metadata %struct._SHA256Context** %sc.addr, metadata !85, metadata !DIExpression()), !dbg !86
  %0 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !87
  %totalLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %0, i32 0, i32 0, !dbg !88
  store i64 0, i64* %totalLength, align 8, !dbg !89
  %1 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !90
  %hash = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %1, i32 0, i32 1, !dbg !91
  %arrayidx = getelementptr inbounds [8 x i32], [8 x i32]* %hash, i64 0, i64 0, !dbg !90
  store i32 1779033703, i32* %arrayidx, align 8, !dbg !92
  %2 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !93
  %hash1 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %2, i32 0, i32 1, !dbg !94
  %arrayidx2 = getelementptr inbounds [8 x i32], [8 x i32]* %hash1, i64 0, i64 1, !dbg !93
  store i32 -1150833019, i32* %arrayidx2, align 4, !dbg !95
  %3 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !96
  %hash3 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %3, i32 0, i32 1, !dbg !97
  %arrayidx4 = getelementptr inbounds [8 x i32], [8 x i32]* %hash3, i64 0, i64 2, !dbg !96
  store i32 1013904242, i32* %arrayidx4, align 8, !dbg !98
  %4 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !99
  %hash5 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %4, i32 0, i32 1, !dbg !100
  %arrayidx6 = getelementptr inbounds [8 x i32], [8 x i32]* %hash5, i64 0, i64 3, !dbg !99
  store i32 -1521486534, i32* %arrayidx6, align 4, !dbg !101
  %5 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !102
  %hash7 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %5, i32 0, i32 1, !dbg !103
  %arrayidx8 = getelementptr inbounds [8 x i32], [8 x i32]* %hash7, i64 0, i64 4, !dbg !102
  store i32 1359893119, i32* %arrayidx8, align 8, !dbg !104
  %6 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !105
  %hash9 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %6, i32 0, i32 1, !dbg !106
  %arrayidx10 = getelementptr inbounds [8 x i32], [8 x i32]* %hash9, i64 0, i64 5, !dbg !105
  store i32 -1694144372, i32* %arrayidx10, align 4, !dbg !107
  %7 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !108
  %hash11 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %7, i32 0, i32 1, !dbg !109
  %arrayidx12 = getelementptr inbounds [8 x i32], [8 x i32]* %hash11, i64 0, i64 6, !dbg !108
  store i32 528734635, i32* %arrayidx12, align 8, !dbg !110
  %8 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !111
  %hash13 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %8, i32 0, i32 1, !dbg !112
  %arrayidx14 = getelementptr inbounds [8 x i32], [8 x i32]* %hash13, i64 0, i64 7, !dbg !111
  store i32 1541459225, i32* %arrayidx14, align 4, !dbg !113
  %9 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !114
  %bufferLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %9, i32 0, i32 2, !dbg !115
  store i32 0, i32* %bufferLength, align 8, !dbg !116
  ret void, !dbg !117
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @sha256_update(%struct._SHA256Context* %sc, i8* %vdata, i32 %len) #0 !dbg !118 {
entry:
  %sc.addr = alloca %struct._SHA256Context*, align 8
  %vdata.addr = alloca i8*, align 8
  %len.addr = alloca i32, align 4
  %data = alloca i8*, align 8
  %bufferBytesLeft = alloca i32, align 4
  %bytesToCopy = alloca i32, align 4
  %needBurn = alloca i32, align 4
  store %struct._SHA256Context* %sc, %struct._SHA256Context** %sc.addr, align 8
  call void @llvm.dbg.declare(metadata %struct._SHA256Context** %sc.addr, metadata !123, metadata !DIExpression()), !dbg !124
  store i8* %vdata, i8** %vdata.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %vdata.addr, metadata !125, metadata !DIExpression()), !dbg !126
  store i32 %len, i32* %len.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %len.addr, metadata !127, metadata !DIExpression()), !dbg !128
  call void @llvm.dbg.declare(metadata i8** %data, metadata !129, metadata !DIExpression()), !dbg !130
  %0 = load i8*, i8** %vdata.addr, align 8, !dbg !131
  store i8* %0, i8** %data, align 8, !dbg !130
  call void @llvm.dbg.declare(metadata i32* %bufferBytesLeft, metadata !132, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.declare(metadata i32* %bytesToCopy, metadata !134, metadata !DIExpression()), !dbg !135
  call void @llvm.dbg.declare(metadata i32* %needBurn, metadata !136, metadata !DIExpression()), !dbg !137
  store i32 0, i32* %needBurn, align 4, !dbg !137
  br label %while.cond, !dbg !138

while.cond:                                       ; preds = %if.end16, %entry
  %1 = load i32, i32* %len.addr, align 4, !dbg !139
  %tobool = icmp ne i32 %1, 0, !dbg !138
  br i1 %tobool, label %while.body, label %while.end, !dbg !138

while.body:                                       ; preds = %while.cond
  %2 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !140
  %bufferLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %2, i32 0, i32 2, !dbg !142
  %3 = load i32, i32* %bufferLength, align 8, !dbg !142
  %conv = zext i32 %3 to i64, !dbg !140
  %sub = sub nsw i64 64, %conv, !dbg !143
  %conv1 = trunc i64 %sub to i32, !dbg !144
  store i32 %conv1, i32* %bufferBytesLeft, align 4, !dbg !145
  %4 = load i32, i32* %bufferBytesLeft, align 4, !dbg !146
  store i32 %4, i32* %bytesToCopy, align 4, !dbg !147
  %5 = load i32, i32* %bytesToCopy, align 4, !dbg !148
  %6 = load i32, i32* %len.addr, align 4, !dbg !150
  %cmp = icmp ugt i32 %5, %6, !dbg !151
  br i1 %cmp, label %if.then, label %if.end, !dbg !152

if.then:                                          ; preds = %while.body
  %7 = load i32, i32* %len.addr, align 4, !dbg !153
  store i32 %7, i32* %bytesToCopy, align 4, !dbg !154
  br label %if.end, !dbg !155

if.end:                                           ; preds = %if.then, %while.body
  %8 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !156
  %buffer = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %8, i32 0, i32 3, !dbg !157
  %bytes = bitcast %union.anon* %buffer to [64 x i8]*, !dbg !158
  %9 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !159
  %bufferLength3 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %9, i32 0, i32 2, !dbg !160
  %10 = load i32, i32* %bufferLength3, align 8, !dbg !160
  %idxprom = zext i32 %10 to i64, !dbg !156
  %arrayidx = getelementptr inbounds [64 x i8], [64 x i8]* %bytes, i64 0, i64 %idxprom, !dbg !156
  %11 = load i8*, i8** %data, align 8, !dbg !161
  %12 = load i32, i32* %bytesToCopy, align 4, !dbg !162
  %conv4 = zext i32 %12 to i64, !dbg !162
  %13 = call i8* @memcpy(i8* %arrayidx, i8* %11, i64 %conv4), !dbg !163
  %14 = load i32, i32* %bytesToCopy, align 4, !dbg !164
  %conv5 = zext i32 %14 to i64, !dbg !164
  %mul = mul nsw i64 %conv5, 8, !dbg !165
  %15 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !166
  %totalLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %15, i32 0, i32 0, !dbg !167
  %16 = load i64, i64* %totalLength, align 8, !dbg !168
  %add = add i64 %16, %mul, !dbg !168
  store i64 %add, i64* %totalLength, align 8, !dbg !168
  %17 = load i32, i32* %bytesToCopy, align 4, !dbg !169
  %18 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !170
  %bufferLength6 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %18, i32 0, i32 2, !dbg !171
  %19 = load i32, i32* %bufferLength6, align 8, !dbg !172
  %add7 = add i32 %19, %17, !dbg !172
  store i32 %add7, i32* %bufferLength6, align 8, !dbg !172
  %20 = load i32, i32* %bytesToCopy, align 4, !dbg !173
  %21 = load i8*, i8** %data, align 8, !dbg !174
  %idx.ext = zext i32 %20 to i64, !dbg !174
  %add.ptr = getelementptr inbounds i8, i8* %21, i64 %idx.ext, !dbg !174
  store i8* %add.ptr, i8** %data, align 8, !dbg !174
  %22 = load i32, i32* %bytesToCopy, align 4, !dbg !175
  %23 = load i32, i32* %len.addr, align 4, !dbg !176
  %sub8 = sub i32 %23, %22, !dbg !176
  store i32 %sub8, i32* %len.addr, align 4, !dbg !176
  %24 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !177
  %bufferLength9 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %24, i32 0, i32 2, !dbg !179
  %25 = load i32, i32* %bufferLength9, align 8, !dbg !179
  %conv10 = zext i32 %25 to i64, !dbg !177
  %cmp11 = icmp eq i64 %conv10, 64, !dbg !180
  br i1 %cmp11, label %if.then13, label %if.end16, !dbg !181

if.then13:                                        ; preds = %if.end
  %26 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !182
  %27 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !184
  %buffer14 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %27, i32 0, i32 3, !dbg !185
  %words = bitcast %union.anon* %buffer14 to [16 x i32]*, !dbg !186
  %arraydecay = getelementptr inbounds [16 x i32], [16 x i32]* %words, i64 0, i64 0, !dbg !184
  call void @SHA256Guts(%struct._SHA256Context* %26, i32* %arraydecay), !dbg !187
  store i32 1, i32* %needBurn, align 4, !dbg !188
  %28 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !189
  %bufferLength15 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %28, i32 0, i32 2, !dbg !190
  store i32 0, i32* %bufferLength15, align 8, !dbg !191
  br label %if.end16, !dbg !192

if.end16:                                         ; preds = %if.then13, %if.end
  br label %while.cond, !dbg !138, !llvm.loop !193

while.end:                                        ; preds = %while.cond
  %29 = load i32, i32* %needBurn, align 4, !dbg !196
  %tobool17 = icmp ne i32 %29, 0, !dbg !196
  br i1 %tobool17, label %if.then18, label %if.end19, !dbg !198

if.then18:                                        ; preds = %while.end
  call void @burnStack(i32 348), !dbg !199
  br label %if.end19, !dbg !199

if.end19:                                         ; preds = %if.then18, %while.end
  ret void, !dbg !200
}

; Function Attrs: argmemonly nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i64, i1 immarg) #3

; Function Attrs: noinline nounwind uwtable
define internal void @SHA256Guts(%struct._SHA256Context* %sc, i32* %cbuf) #0 !dbg !201 {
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
  call void @llvm.dbg.declare(metadata %struct._SHA256Context** %sc.addr, metadata !205, metadata !DIExpression()), !dbg !206
  store i32* %cbuf, i32** %cbuf.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %cbuf.addr, metadata !207, metadata !DIExpression()), !dbg !208
  call void @llvm.dbg.declare(metadata [64 x i32]* %buf, metadata !209, metadata !DIExpression()), !dbg !211
  call void @llvm.dbg.declare(metadata i32** %W, metadata !212, metadata !DIExpression()), !dbg !214
  call void @llvm.dbg.declare(metadata i32** %W2, metadata !215, metadata !DIExpression()), !dbg !216
  call void @llvm.dbg.declare(metadata i32** %W7, metadata !217, metadata !DIExpression()), !dbg !218
  call void @llvm.dbg.declare(metadata i32** %W15, metadata !219, metadata !DIExpression()), !dbg !220
  call void @llvm.dbg.declare(metadata i32** %W16, metadata !221, metadata !DIExpression()), !dbg !222
  call void @llvm.dbg.declare(metadata i32* %a, metadata !223, metadata !DIExpression()), !dbg !224
  call void @llvm.dbg.declare(metadata i32* %b, metadata !225, metadata !DIExpression()), !dbg !226
  call void @llvm.dbg.declare(metadata i32* %c, metadata !227, metadata !DIExpression()), !dbg !228
  call void @llvm.dbg.declare(metadata i32* %d, metadata !229, metadata !DIExpression()), !dbg !230
  call void @llvm.dbg.declare(metadata i32* %e, metadata !231, metadata !DIExpression()), !dbg !232
  call void @llvm.dbg.declare(metadata i32* %f, metadata !233, metadata !DIExpression()), !dbg !234
  call void @llvm.dbg.declare(metadata i32* %g, metadata !235, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.declare(metadata i32* %h, metadata !237, metadata !DIExpression()), !dbg !238
  call void @llvm.dbg.declare(metadata i32* %t1, metadata !239, metadata !DIExpression()), !dbg !240
  call void @llvm.dbg.declare(metadata i32* %t2, metadata !241, metadata !DIExpression()), !dbg !242
  call void @llvm.dbg.declare(metadata i32** %Kp, metadata !243, metadata !DIExpression()), !dbg !244
  call void @llvm.dbg.declare(metadata i32* %i, metadata !245, metadata !DIExpression()), !dbg !246
  %arraydecay = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 0, !dbg !247
  store i32* %arraydecay, i32** %W, align 8, !dbg !248
  store i32 15, i32* %i, align 4, !dbg !249
  br label %for.cond, !dbg !251

for.cond:                                         ; preds = %for.body, %entry
  %0 = load i32, i32* %i, align 4, !dbg !252
  %cmp = icmp sge i32 %0, 0, !dbg !254
  br i1 %cmp, label %for.body, label %for.end, !dbg !255

for.body:                                         ; preds = %for.cond
  %1 = load i32*, i32** %cbuf.addr, align 8, !dbg !256
  %2 = load i32, i32* %1, align 4, !dbg !256
  %shr = lshr i32 %2, 8, !dbg !256
  %3 = load i32*, i32** %cbuf.addr, align 8, !dbg !256
  %4 = load i32, i32* %3, align 4, !dbg !256
  %shl = shl i32 %4, 24, !dbg !256
  %or = or i32 %shr, %shl, !dbg !256
  %conv = zext i32 %or to i64, !dbg !256
  %and = and i64 %conv, 4278255360, !dbg !256
  %5 = load i32*, i32** %cbuf.addr, align 8, !dbg !256
  %6 = load i32, i32* %5, align 4, !dbg !256
  %shl1 = shl i32 %6, 8, !dbg !256
  %7 = load i32*, i32** %cbuf.addr, align 8, !dbg !256
  %8 = load i32, i32* %7, align 4, !dbg !256
  %shr2 = lshr i32 %8, 24, !dbg !256
  %or3 = or i32 %shl1, %shr2, !dbg !256
  %conv4 = zext i32 %or3 to i64, !dbg !256
  %and5 = and i64 %conv4, 16711935, !dbg !256
  %or6 = or i64 %and, %and5, !dbg !256
  %conv7 = trunc i64 %or6 to i32, !dbg !256
  %9 = load i32*, i32** %W, align 8, !dbg !258
  %incdec.ptr = getelementptr inbounds i32, i32* %9, i32 1, !dbg !258
  store i32* %incdec.ptr, i32** %W, align 8, !dbg !258
  store i32 %conv7, i32* %9, align 4, !dbg !259
  %10 = load i32*, i32** %cbuf.addr, align 8, !dbg !260
  %incdec.ptr8 = getelementptr inbounds i32, i32* %10, i32 1, !dbg !260
  store i32* %incdec.ptr8, i32** %cbuf.addr, align 8, !dbg !260
  %11 = load i32, i32* %i, align 4, !dbg !261
  %dec = add nsw i32 %11, -1, !dbg !261
  store i32 %dec, i32* %i, align 4, !dbg !261
  br label %for.cond, !dbg !262, !llvm.loop !263

for.end:                                          ; preds = %for.cond
  %arrayidx = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 0, !dbg !265
  store i32* %arrayidx, i32** %W16, align 8, !dbg !266
  %arrayidx9 = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 1, !dbg !267
  store i32* %arrayidx9, i32** %W15, align 8, !dbg !268
  %arrayidx10 = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 9, !dbg !269
  store i32* %arrayidx10, i32** %W7, align 8, !dbg !270
  %arrayidx11 = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 14, !dbg !271
  store i32* %arrayidx11, i32** %W2, align 8, !dbg !272
  store i32 47, i32* %i, align 4, !dbg !273
  br label %for.cond12, !dbg !275

for.cond12:                                       ; preds = %for.body15, %for.end
  %12 = load i32, i32* %i, align 4, !dbg !276
  %cmp13 = icmp sge i32 %12, 0, !dbg !278
  br i1 %cmp13, label %for.body15, label %for.end42, !dbg !279

for.body15:                                       ; preds = %for.cond12
  %13 = load i32*, i32** %W2, align 8, !dbg !280
  %14 = load i32, i32* %13, align 4, !dbg !280
  %shr16 = lshr i32 %14, 17, !dbg !280
  %15 = load i32*, i32** %W2, align 8, !dbg !280
  %16 = load i32, i32* %15, align 4, !dbg !280
  %shl17 = shl i32 %16, 15, !dbg !280
  %or18 = or i32 %shr16, %shl17, !dbg !280
  %17 = load i32*, i32** %W2, align 8, !dbg !280
  %18 = load i32, i32* %17, align 4, !dbg !280
  %shr19 = lshr i32 %18, 19, !dbg !280
  %19 = load i32*, i32** %W2, align 8, !dbg !280
  %20 = load i32, i32* %19, align 4, !dbg !280
  %shl20 = shl i32 %20, 13, !dbg !280
  %or21 = or i32 %shr19, %shl20, !dbg !280
  %xor = xor i32 %or18, %or21, !dbg !280
  %21 = load i32*, i32** %W2, align 8, !dbg !280
  %22 = load i32, i32* %21, align 4, !dbg !280
  %shr22 = lshr i32 %22, 10, !dbg !280
  %xor23 = xor i32 %xor, %shr22, !dbg !280
  %23 = load i32*, i32** %W7, align 8, !dbg !282
  %incdec.ptr24 = getelementptr inbounds i32, i32* %23, i32 1, !dbg !282
  store i32* %incdec.ptr24, i32** %W7, align 8, !dbg !282
  %24 = load i32, i32* %23, align 4, !dbg !283
  %add = add i32 %xor23, %24, !dbg !284
  %25 = load i32*, i32** %W15, align 8, !dbg !285
  %26 = load i32, i32* %25, align 4, !dbg !285
  %shr25 = lshr i32 %26, 7, !dbg !285
  %27 = load i32*, i32** %W15, align 8, !dbg !285
  %28 = load i32, i32* %27, align 4, !dbg !285
  %shl26 = shl i32 %28, 25, !dbg !285
  %or27 = or i32 %shr25, %shl26, !dbg !285
  %29 = load i32*, i32** %W15, align 8, !dbg !285
  %30 = load i32, i32* %29, align 4, !dbg !285
  %shr28 = lshr i32 %30, 18, !dbg !285
  %31 = load i32*, i32** %W15, align 8, !dbg !285
  %32 = load i32, i32* %31, align 4, !dbg !285
  %shl29 = shl i32 %32, 14, !dbg !285
  %or30 = or i32 %shr28, %shl29, !dbg !285
  %xor31 = xor i32 %or27, %or30, !dbg !285
  %33 = load i32*, i32** %W15, align 8, !dbg !285
  %34 = load i32, i32* %33, align 4, !dbg !285
  %shr32 = lshr i32 %34, 3, !dbg !285
  %xor33 = xor i32 %xor31, %shr32, !dbg !285
  %add34 = add i32 %add, %xor33, !dbg !286
  %35 = load i32*, i32** %W16, align 8, !dbg !287
  %incdec.ptr35 = getelementptr inbounds i32, i32* %35, i32 1, !dbg !287
  store i32* %incdec.ptr35, i32** %W16, align 8, !dbg !287
  %36 = load i32, i32* %35, align 4, !dbg !288
  %add36 = add i32 %add34, %36, !dbg !289
  %37 = load i32*, i32** %W, align 8, !dbg !290
  %incdec.ptr37 = getelementptr inbounds i32, i32* %37, i32 1, !dbg !290
  store i32* %incdec.ptr37, i32** %W, align 8, !dbg !290
  store i32 %add36, i32* %37, align 4, !dbg !291
  %38 = load i32*, i32** %W2, align 8, !dbg !292
  %incdec.ptr38 = getelementptr inbounds i32, i32* %38, i32 1, !dbg !292
  store i32* %incdec.ptr38, i32** %W2, align 8, !dbg !292
  %39 = load i32*, i32** %W15, align 8, !dbg !293
  %incdec.ptr39 = getelementptr inbounds i32, i32* %39, i32 1, !dbg !293
  store i32* %incdec.ptr39, i32** %W15, align 8, !dbg !293
  %40 = load i32, i32* %i, align 4, !dbg !294
  %dec41 = add nsw i32 %40, -1, !dbg !294
  store i32 %dec41, i32* %i, align 4, !dbg !294
  br label %for.cond12, !dbg !295, !llvm.loop !296

for.end42:                                        ; preds = %for.cond12
  %41 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !298
  %hash = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %41, i32 0, i32 1, !dbg !299
  %arrayidx43 = getelementptr inbounds [8 x i32], [8 x i32]* %hash, i64 0, i64 0, !dbg !298
  %42 = load i32, i32* %arrayidx43, align 8, !dbg !298
  store i32 %42, i32* %a, align 4, !dbg !300
  %43 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !301
  %hash44 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %43, i32 0, i32 1, !dbg !302
  %arrayidx45 = getelementptr inbounds [8 x i32], [8 x i32]* %hash44, i64 0, i64 1, !dbg !301
  %44 = load i32, i32* %arrayidx45, align 4, !dbg !301
  store i32 %44, i32* %b, align 4, !dbg !303
  %45 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !304
  %hash46 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %45, i32 0, i32 1, !dbg !305
  %arrayidx47 = getelementptr inbounds [8 x i32], [8 x i32]* %hash46, i64 0, i64 2, !dbg !304
  %46 = load i32, i32* %arrayidx47, align 8, !dbg !304
  store i32 %46, i32* %c, align 4, !dbg !306
  %47 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !307
  %hash48 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %47, i32 0, i32 1, !dbg !308
  %arrayidx49 = getelementptr inbounds [8 x i32], [8 x i32]* %hash48, i64 0, i64 3, !dbg !307
  %48 = load i32, i32* %arrayidx49, align 4, !dbg !307
  store i32 %48, i32* %d, align 4, !dbg !309
  %49 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !310
  %hash50 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %49, i32 0, i32 1, !dbg !311
  %arrayidx51 = getelementptr inbounds [8 x i32], [8 x i32]* %hash50, i64 0, i64 4, !dbg !310
  %50 = load i32, i32* %arrayidx51, align 8, !dbg !310
  store i32 %50, i32* %e, align 4, !dbg !312
  %51 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !313
  %hash52 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %51, i32 0, i32 1, !dbg !314
  %arrayidx53 = getelementptr inbounds [8 x i32], [8 x i32]* %hash52, i64 0, i64 5, !dbg !313
  %52 = load i32, i32* %arrayidx53, align 4, !dbg !313
  store i32 %52, i32* %f, align 4, !dbg !315
  %53 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !316
  %hash54 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %53, i32 0, i32 1, !dbg !317
  %arrayidx55 = getelementptr inbounds [8 x i32], [8 x i32]* %hash54, i64 0, i64 6, !dbg !316
  %54 = load i32, i32* %arrayidx55, align 8, !dbg !316
  store i32 %54, i32* %g, align 4, !dbg !318
  %55 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !319
  %hash56 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %55, i32 0, i32 1, !dbg !320
  %arrayidx57 = getelementptr inbounds [8 x i32], [8 x i32]* %hash56, i64 0, i64 7, !dbg !319
  %56 = load i32, i32* %arrayidx57, align 4, !dbg !319
  store i32 %56, i32* %h, align 4, !dbg !321
  store i32* getelementptr inbounds ([64 x i32], [64 x i32]* @K, i64 0, i64 0), i32** %Kp, align 8, !dbg !322
  %arraydecay58 = getelementptr inbounds [64 x i32], [64 x i32]* %buf, i64 0, i64 0, !dbg !323
  store i32* %arraydecay58, i32** %W, align 8, !dbg !324
  store i32 15, i32* %i, align 4, !dbg !325
  br label %for.cond59, !dbg !327

for.cond59:                                       ; preds = %for.body62, %for.end42
  %57 = load i32, i32* %i, align 4, !dbg !328
  %cmp60 = icmp sge i32 %57, 0, !dbg !330
  br i1 %cmp60, label %for.body62, label %for.end217, !dbg !331

for.body62:                                       ; preds = %for.cond59
  %58 = load i32, i32* %h, align 4, !dbg !332
  %59 = load i32, i32* %e, align 4, !dbg !332
  %shr63 = lshr i32 %59, 6, !dbg !332
  %60 = load i32, i32* %e, align 4, !dbg !332
  %shl64 = shl i32 %60, 26, !dbg !332
  %or65 = or i32 %shr63, %shl64, !dbg !332
  %61 = load i32, i32* %e, align 4, !dbg !332
  %shr66 = lshr i32 %61, 11, !dbg !332
  %62 = load i32, i32* %e, align 4, !dbg !332
  %shl67 = shl i32 %62, 21, !dbg !332
  %or68 = or i32 %shr66, %shl67, !dbg !332
  %xor69 = xor i32 %or65, %or68, !dbg !332
  %63 = load i32, i32* %e, align 4, !dbg !332
  %shr70 = lshr i32 %63, 25, !dbg !332
  %64 = load i32, i32* %e, align 4, !dbg !332
  %shl71 = shl i32 %64, 7, !dbg !332
  %or72 = or i32 %shr70, %shl71, !dbg !332
  %xor73 = xor i32 %xor69, %or72, !dbg !332
  %add74 = add i32 %58, %xor73, !dbg !332
  %65 = load i32, i32* %g, align 4, !dbg !332
  %66 = load i32, i32* %e, align 4, !dbg !332
  %67 = load i32, i32* %f, align 4, !dbg !332
  %68 = load i32, i32* %g, align 4, !dbg !332
  %xor75 = xor i32 %67, %68, !dbg !332
  %and76 = and i32 %66, %xor75, !dbg !332
  %xor77 = xor i32 %65, %and76, !dbg !332
  %add78 = add i32 %add74, %xor77, !dbg !332
  %69 = load i32*, i32** %Kp, align 8, !dbg !332
  %incdec.ptr79 = getelementptr inbounds i32, i32* %69, i32 1, !dbg !332
  store i32* %incdec.ptr79, i32** %Kp, align 8, !dbg !332
  %70 = load i32, i32* %69, align 4, !dbg !332
  %add80 = add i32 %add78, %70, !dbg !332
  %71 = load i32*, i32** %W, align 8, !dbg !332
  %incdec.ptr81 = getelementptr inbounds i32, i32* %71, i32 1, !dbg !332
  store i32* %incdec.ptr81, i32** %W, align 8, !dbg !332
  %72 = load i32, i32* %71, align 4, !dbg !332
  %add82 = add i32 %add80, %72, !dbg !332
  store i32 %add82, i32* %t1, align 4, !dbg !332
  %73 = load i32, i32* %a, align 4, !dbg !332
  %shr83 = lshr i32 %73, 2, !dbg !332
  %74 = load i32, i32* %a, align 4, !dbg !332
  %shl84 = shl i32 %74, 30, !dbg !332
  %or85 = or i32 %shr83, %shl84, !dbg !332
  %75 = load i32, i32* %a, align 4, !dbg !332
  %shr86 = lshr i32 %75, 13, !dbg !332
  %76 = load i32, i32* %a, align 4, !dbg !332
  %shl87 = shl i32 %76, 19, !dbg !332
  %or88 = or i32 %shr86, %shl87, !dbg !332
  %xor89 = xor i32 %or85, %or88, !dbg !332
  %77 = load i32, i32* %a, align 4, !dbg !332
  %shr90 = lshr i32 %77, 22, !dbg !332
  %78 = load i32, i32* %a, align 4, !dbg !332
  %shl91 = shl i32 %78, 10, !dbg !332
  %or92 = or i32 %shr90, %shl91, !dbg !332
  %xor93 = xor i32 %xor89, %or92, !dbg !332
  %79 = load i32, i32* %a, align 4, !dbg !332
  %80 = load i32, i32* %b, align 4, !dbg !332
  %81 = load i32, i32* %c, align 4, !dbg !332
  %or94 = or i32 %80, %81, !dbg !332
  %and95 = and i32 %79, %or94, !dbg !332
  %82 = load i32, i32* %b, align 4, !dbg !332
  %83 = load i32, i32* %c, align 4, !dbg !332
  %and96 = and i32 %82, %83, !dbg !332
  %or97 = or i32 %and95, %and96, !dbg !332
  %add98 = add i32 %xor93, %or97, !dbg !332
  store i32 %add98, i32* %t2, align 4, !dbg !332
  %84 = load i32, i32* %g, align 4, !dbg !332
  store i32 %84, i32* %h, align 4, !dbg !332
  %85 = load i32, i32* %f, align 4, !dbg !332
  store i32 %85, i32* %g, align 4, !dbg !332
  %86 = load i32, i32* %e, align 4, !dbg !332
  store i32 %86, i32* %f, align 4, !dbg !332
  %87 = load i32, i32* %d, align 4, !dbg !332
  %88 = load i32, i32* %t1, align 4, !dbg !332
  %add99 = add i32 %87, %88, !dbg !332
  store i32 %add99, i32* %e, align 4, !dbg !332
  %89 = load i32, i32* %c, align 4, !dbg !332
  store i32 %89, i32* %d, align 4, !dbg !332
  %90 = load i32, i32* %b, align 4, !dbg !332
  store i32 %90, i32* %c, align 4, !dbg !332
  %91 = load i32, i32* %a, align 4, !dbg !332
  store i32 %91, i32* %b, align 4, !dbg !332
  %92 = load i32, i32* %t1, align 4, !dbg !332
  %93 = load i32, i32* %t2, align 4, !dbg !332
  %add100 = add i32 %92, %93, !dbg !332
  store i32 %add100, i32* %a, align 4, !dbg !332
  %94 = load i32, i32* %h, align 4, !dbg !335
  %95 = load i32, i32* %e, align 4, !dbg !335
  %shr101 = lshr i32 %95, 6, !dbg !335
  %96 = load i32, i32* %e, align 4, !dbg !335
  %shl102 = shl i32 %96, 26, !dbg !335
  %or103 = or i32 %shr101, %shl102, !dbg !335
  %97 = load i32, i32* %e, align 4, !dbg !335
  %shr104 = lshr i32 %97, 11, !dbg !335
  %98 = load i32, i32* %e, align 4, !dbg !335
  %shl105 = shl i32 %98, 21, !dbg !335
  %or106 = or i32 %shr104, %shl105, !dbg !335
  %xor107 = xor i32 %or103, %or106, !dbg !335
  %99 = load i32, i32* %e, align 4, !dbg !335
  %shr108 = lshr i32 %99, 25, !dbg !335
  %100 = load i32, i32* %e, align 4, !dbg !335
  %shl109 = shl i32 %100, 7, !dbg !335
  %or110 = or i32 %shr108, %shl109, !dbg !335
  %xor111 = xor i32 %xor107, %or110, !dbg !335
  %add112 = add i32 %94, %xor111, !dbg !335
  %101 = load i32, i32* %g, align 4, !dbg !335
  %102 = load i32, i32* %e, align 4, !dbg !335
  %103 = load i32, i32* %f, align 4, !dbg !335
  %104 = load i32, i32* %g, align 4, !dbg !335
  %xor113 = xor i32 %103, %104, !dbg !335
  %and114 = and i32 %102, %xor113, !dbg !335
  %xor115 = xor i32 %101, %and114, !dbg !335
  %add116 = add i32 %add112, %xor115, !dbg !335
  %105 = load i32*, i32** %Kp, align 8, !dbg !335
  %incdec.ptr117 = getelementptr inbounds i32, i32* %105, i32 1, !dbg !335
  store i32* %incdec.ptr117, i32** %Kp, align 8, !dbg !335
  %106 = load i32, i32* %105, align 4, !dbg !335
  %add118 = add i32 %add116, %106, !dbg !335
  %107 = load i32*, i32** %W, align 8, !dbg !335
  %incdec.ptr119 = getelementptr inbounds i32, i32* %107, i32 1, !dbg !335
  store i32* %incdec.ptr119, i32** %W, align 8, !dbg !335
  %108 = load i32, i32* %107, align 4, !dbg !335
  %add120 = add i32 %add118, %108, !dbg !335
  store i32 %add120, i32* %t1, align 4, !dbg !335
  %109 = load i32, i32* %a, align 4, !dbg !335
  %shr121 = lshr i32 %109, 2, !dbg !335
  %110 = load i32, i32* %a, align 4, !dbg !335
  %shl122 = shl i32 %110, 30, !dbg !335
  %or123 = or i32 %shr121, %shl122, !dbg !335
  %111 = load i32, i32* %a, align 4, !dbg !335
  %shr124 = lshr i32 %111, 13, !dbg !335
  %112 = load i32, i32* %a, align 4, !dbg !335
  %shl125 = shl i32 %112, 19, !dbg !335
  %or126 = or i32 %shr124, %shl125, !dbg !335
  %xor127 = xor i32 %or123, %or126, !dbg !335
  %113 = load i32, i32* %a, align 4, !dbg !335
  %shr128 = lshr i32 %113, 22, !dbg !335
  %114 = load i32, i32* %a, align 4, !dbg !335
  %shl129 = shl i32 %114, 10, !dbg !335
  %or130 = or i32 %shr128, %shl129, !dbg !335
  %xor131 = xor i32 %xor127, %or130, !dbg !335
  %115 = load i32, i32* %a, align 4, !dbg !335
  %116 = load i32, i32* %b, align 4, !dbg !335
  %117 = load i32, i32* %c, align 4, !dbg !335
  %or132 = or i32 %116, %117, !dbg !335
  %and133 = and i32 %115, %or132, !dbg !335
  %118 = load i32, i32* %b, align 4, !dbg !335
  %119 = load i32, i32* %c, align 4, !dbg !335
  %and134 = and i32 %118, %119, !dbg !335
  %or135 = or i32 %and133, %and134, !dbg !335
  %add136 = add i32 %xor131, %or135, !dbg !335
  store i32 %add136, i32* %t2, align 4, !dbg !335
  %120 = load i32, i32* %g, align 4, !dbg !335
  store i32 %120, i32* %h, align 4, !dbg !335
  %121 = load i32, i32* %f, align 4, !dbg !335
  store i32 %121, i32* %g, align 4, !dbg !335
  %122 = load i32, i32* %e, align 4, !dbg !335
  store i32 %122, i32* %f, align 4, !dbg !335
  %123 = load i32, i32* %d, align 4, !dbg !335
  %124 = load i32, i32* %t1, align 4, !dbg !335
  %add137 = add i32 %123, %124, !dbg !335
  store i32 %add137, i32* %e, align 4, !dbg !335
  %125 = load i32, i32* %c, align 4, !dbg !335
  store i32 %125, i32* %d, align 4, !dbg !335
  %126 = load i32, i32* %b, align 4, !dbg !335
  store i32 %126, i32* %c, align 4, !dbg !335
  %127 = load i32, i32* %a, align 4, !dbg !335
  store i32 %127, i32* %b, align 4, !dbg !335
  %128 = load i32, i32* %t1, align 4, !dbg !335
  %129 = load i32, i32* %t2, align 4, !dbg !335
  %add138 = add i32 %128, %129, !dbg !335
  store i32 %add138, i32* %a, align 4, !dbg !335
  %130 = load i32, i32* %h, align 4, !dbg !337
  %131 = load i32, i32* %e, align 4, !dbg !337
  %shr139 = lshr i32 %131, 6, !dbg !337
  %132 = load i32, i32* %e, align 4, !dbg !337
  %shl140 = shl i32 %132, 26, !dbg !337
  %or141 = or i32 %shr139, %shl140, !dbg !337
  %133 = load i32, i32* %e, align 4, !dbg !337
  %shr142 = lshr i32 %133, 11, !dbg !337
  %134 = load i32, i32* %e, align 4, !dbg !337
  %shl143 = shl i32 %134, 21, !dbg !337
  %or144 = or i32 %shr142, %shl143, !dbg !337
  %xor145 = xor i32 %or141, %or144, !dbg !337
  %135 = load i32, i32* %e, align 4, !dbg !337
  %shr146 = lshr i32 %135, 25, !dbg !337
  %136 = load i32, i32* %e, align 4, !dbg !337
  %shl147 = shl i32 %136, 7, !dbg !337
  %or148 = or i32 %shr146, %shl147, !dbg !337
  %xor149 = xor i32 %xor145, %or148, !dbg !337
  %add150 = add i32 %130, %xor149, !dbg !337
  %137 = load i32, i32* %g, align 4, !dbg !337
  %138 = load i32, i32* %e, align 4, !dbg !337
  %139 = load i32, i32* %f, align 4, !dbg !337
  %140 = load i32, i32* %g, align 4, !dbg !337
  %xor151 = xor i32 %139, %140, !dbg !337
  %and152 = and i32 %138, %xor151, !dbg !337
  %xor153 = xor i32 %137, %and152, !dbg !337
  %add154 = add i32 %add150, %xor153, !dbg !337
  %141 = load i32*, i32** %Kp, align 8, !dbg !337
  %incdec.ptr155 = getelementptr inbounds i32, i32* %141, i32 1, !dbg !337
  store i32* %incdec.ptr155, i32** %Kp, align 8, !dbg !337
  %142 = load i32, i32* %141, align 4, !dbg !337
  %add156 = add i32 %add154, %142, !dbg !337
  %143 = load i32*, i32** %W, align 8, !dbg !337
  %incdec.ptr157 = getelementptr inbounds i32, i32* %143, i32 1, !dbg !337
  store i32* %incdec.ptr157, i32** %W, align 8, !dbg !337
  %144 = load i32, i32* %143, align 4, !dbg !337
  %add158 = add i32 %add156, %144, !dbg !337
  store i32 %add158, i32* %t1, align 4, !dbg !337
  %145 = load i32, i32* %a, align 4, !dbg !337
  %shr159 = lshr i32 %145, 2, !dbg !337
  %146 = load i32, i32* %a, align 4, !dbg !337
  %shl160 = shl i32 %146, 30, !dbg !337
  %or161 = or i32 %shr159, %shl160, !dbg !337
  %147 = load i32, i32* %a, align 4, !dbg !337
  %shr162 = lshr i32 %147, 13, !dbg !337
  %148 = load i32, i32* %a, align 4, !dbg !337
  %shl163 = shl i32 %148, 19, !dbg !337
  %or164 = or i32 %shr162, %shl163, !dbg !337
  %xor165 = xor i32 %or161, %or164, !dbg !337
  %149 = load i32, i32* %a, align 4, !dbg !337
  %shr166 = lshr i32 %149, 22, !dbg !337
  %150 = load i32, i32* %a, align 4, !dbg !337
  %shl167 = shl i32 %150, 10, !dbg !337
  %or168 = or i32 %shr166, %shl167, !dbg !337
  %xor169 = xor i32 %xor165, %or168, !dbg !337
  %151 = load i32, i32* %a, align 4, !dbg !337
  %152 = load i32, i32* %b, align 4, !dbg !337
  %153 = load i32, i32* %c, align 4, !dbg !337
  %or170 = or i32 %152, %153, !dbg !337
  %and171 = and i32 %151, %or170, !dbg !337
  %154 = load i32, i32* %b, align 4, !dbg !337
  %155 = load i32, i32* %c, align 4, !dbg !337
  %and172 = and i32 %154, %155, !dbg !337
  %or173 = or i32 %and171, %and172, !dbg !337
  %add174 = add i32 %xor169, %or173, !dbg !337
  store i32 %add174, i32* %t2, align 4, !dbg !337
  %156 = load i32, i32* %g, align 4, !dbg !337
  store i32 %156, i32* %h, align 4, !dbg !337
  %157 = load i32, i32* %f, align 4, !dbg !337
  store i32 %157, i32* %g, align 4, !dbg !337
  %158 = load i32, i32* %e, align 4, !dbg !337
  store i32 %158, i32* %f, align 4, !dbg !337
  %159 = load i32, i32* %d, align 4, !dbg !337
  %160 = load i32, i32* %t1, align 4, !dbg !337
  %add175 = add i32 %159, %160, !dbg !337
  store i32 %add175, i32* %e, align 4, !dbg !337
  %161 = load i32, i32* %c, align 4, !dbg !337
  store i32 %161, i32* %d, align 4, !dbg !337
  %162 = load i32, i32* %b, align 4, !dbg !337
  store i32 %162, i32* %c, align 4, !dbg !337
  %163 = load i32, i32* %a, align 4, !dbg !337
  store i32 %163, i32* %b, align 4, !dbg !337
  %164 = load i32, i32* %t1, align 4, !dbg !337
  %165 = load i32, i32* %t2, align 4, !dbg !337
  %add176 = add i32 %164, %165, !dbg !337
  store i32 %add176, i32* %a, align 4, !dbg !337
  %166 = load i32, i32* %h, align 4, !dbg !339
  %167 = load i32, i32* %e, align 4, !dbg !339
  %shr177 = lshr i32 %167, 6, !dbg !339
  %168 = load i32, i32* %e, align 4, !dbg !339
  %shl178 = shl i32 %168, 26, !dbg !339
  %or179 = or i32 %shr177, %shl178, !dbg !339
  %169 = load i32, i32* %e, align 4, !dbg !339
  %shr180 = lshr i32 %169, 11, !dbg !339
  %170 = load i32, i32* %e, align 4, !dbg !339
  %shl181 = shl i32 %170, 21, !dbg !339
  %or182 = or i32 %shr180, %shl181, !dbg !339
  %xor183 = xor i32 %or179, %or182, !dbg !339
  %171 = load i32, i32* %e, align 4, !dbg !339
  %shr184 = lshr i32 %171, 25, !dbg !339
  %172 = load i32, i32* %e, align 4, !dbg !339
  %shl185 = shl i32 %172, 7, !dbg !339
  %or186 = or i32 %shr184, %shl185, !dbg !339
  %xor187 = xor i32 %xor183, %or186, !dbg !339
  %add188 = add i32 %166, %xor187, !dbg !339
  %173 = load i32, i32* %g, align 4, !dbg !339
  %174 = load i32, i32* %e, align 4, !dbg !339
  %175 = load i32, i32* %f, align 4, !dbg !339
  %176 = load i32, i32* %g, align 4, !dbg !339
  %xor189 = xor i32 %175, %176, !dbg !339
  %and190 = and i32 %174, %xor189, !dbg !339
  %xor191 = xor i32 %173, %and190, !dbg !339
  %add192 = add i32 %add188, %xor191, !dbg !339
  %177 = load i32*, i32** %Kp, align 8, !dbg !339
  %incdec.ptr193 = getelementptr inbounds i32, i32* %177, i32 1, !dbg !339
  store i32* %incdec.ptr193, i32** %Kp, align 8, !dbg !339
  %178 = load i32, i32* %177, align 4, !dbg !339
  %add194 = add i32 %add192, %178, !dbg !339
  %179 = load i32*, i32** %W, align 8, !dbg !339
  %incdec.ptr195 = getelementptr inbounds i32, i32* %179, i32 1, !dbg !339
  store i32* %incdec.ptr195, i32** %W, align 8, !dbg !339
  %180 = load i32, i32* %179, align 4, !dbg !339
  %add196 = add i32 %add194, %180, !dbg !339
  store i32 %add196, i32* %t1, align 4, !dbg !339
  %181 = load i32, i32* %a, align 4, !dbg !339
  %shr197 = lshr i32 %181, 2, !dbg !339
  %182 = load i32, i32* %a, align 4, !dbg !339
  %shl198 = shl i32 %182, 30, !dbg !339
  %or199 = or i32 %shr197, %shl198, !dbg !339
  %183 = load i32, i32* %a, align 4, !dbg !339
  %shr200 = lshr i32 %183, 13, !dbg !339
  %184 = load i32, i32* %a, align 4, !dbg !339
  %shl201 = shl i32 %184, 19, !dbg !339
  %or202 = or i32 %shr200, %shl201, !dbg !339
  %xor203 = xor i32 %or199, %or202, !dbg !339
  %185 = load i32, i32* %a, align 4, !dbg !339
  %shr204 = lshr i32 %185, 22, !dbg !339
  %186 = load i32, i32* %a, align 4, !dbg !339
  %shl205 = shl i32 %186, 10, !dbg !339
  %or206 = or i32 %shr204, %shl205, !dbg !339
  %xor207 = xor i32 %xor203, %or206, !dbg !339
  %187 = load i32, i32* %a, align 4, !dbg !339
  %188 = load i32, i32* %b, align 4, !dbg !339
  %189 = load i32, i32* %c, align 4, !dbg !339
  %or208 = or i32 %188, %189, !dbg !339
  %and209 = and i32 %187, %or208, !dbg !339
  %190 = load i32, i32* %b, align 4, !dbg !339
  %191 = load i32, i32* %c, align 4, !dbg !339
  %and210 = and i32 %190, %191, !dbg !339
  %or211 = or i32 %and209, %and210, !dbg !339
  %add212 = add i32 %xor207, %or211, !dbg !339
  store i32 %add212, i32* %t2, align 4, !dbg !339
  %192 = load i32, i32* %g, align 4, !dbg !339
  store i32 %192, i32* %h, align 4, !dbg !339
  %193 = load i32, i32* %f, align 4, !dbg !339
  store i32 %193, i32* %g, align 4, !dbg !339
  %194 = load i32, i32* %e, align 4, !dbg !339
  store i32 %194, i32* %f, align 4, !dbg !339
  %195 = load i32, i32* %d, align 4, !dbg !339
  %196 = load i32, i32* %t1, align 4, !dbg !339
  %add213 = add i32 %195, %196, !dbg !339
  store i32 %add213, i32* %e, align 4, !dbg !339
  %197 = load i32, i32* %c, align 4, !dbg !339
  store i32 %197, i32* %d, align 4, !dbg !339
  %198 = load i32, i32* %b, align 4, !dbg !339
  store i32 %198, i32* %c, align 4, !dbg !339
  %199 = load i32, i32* %a, align 4, !dbg !339
  store i32 %199, i32* %b, align 4, !dbg !339
  %200 = load i32, i32* %t1, align 4, !dbg !339
  %201 = load i32, i32* %t2, align 4, !dbg !339
  %add214 = add i32 %200, %201, !dbg !339
  store i32 %add214, i32* %a, align 4, !dbg !339
  %202 = load i32, i32* %i, align 4, !dbg !341
  %dec216 = add nsw i32 %202, -1, !dbg !341
  store i32 %dec216, i32* %i, align 4, !dbg !341
  br label %for.cond59, !dbg !342, !llvm.loop !343

for.end217:                                       ; preds = %for.cond59
  %203 = load i32, i32* %a, align 4, !dbg !345
  %204 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !346
  %hash218 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %204, i32 0, i32 1, !dbg !347
  %arrayidx219 = getelementptr inbounds [8 x i32], [8 x i32]* %hash218, i64 0, i64 0, !dbg !346
  %205 = load i32, i32* %arrayidx219, align 8, !dbg !348
  %add220 = add i32 %205, %203, !dbg !348
  store i32 %add220, i32* %arrayidx219, align 8, !dbg !348
  %206 = load i32, i32* %b, align 4, !dbg !349
  %207 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !350
  %hash221 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %207, i32 0, i32 1, !dbg !351
  %arrayidx222 = getelementptr inbounds [8 x i32], [8 x i32]* %hash221, i64 0, i64 1, !dbg !350
  %208 = load i32, i32* %arrayidx222, align 4, !dbg !352
  %add223 = add i32 %208, %206, !dbg !352
  store i32 %add223, i32* %arrayidx222, align 4, !dbg !352
  %209 = load i32, i32* %c, align 4, !dbg !353
  %210 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !354
  %hash224 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %210, i32 0, i32 1, !dbg !355
  %arrayidx225 = getelementptr inbounds [8 x i32], [8 x i32]* %hash224, i64 0, i64 2, !dbg !354
  %211 = load i32, i32* %arrayidx225, align 8, !dbg !356
  %add226 = add i32 %211, %209, !dbg !356
  store i32 %add226, i32* %arrayidx225, align 8, !dbg !356
  %212 = load i32, i32* %d, align 4, !dbg !357
  %213 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !358
  %hash227 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %213, i32 0, i32 1, !dbg !359
  %arrayidx228 = getelementptr inbounds [8 x i32], [8 x i32]* %hash227, i64 0, i64 3, !dbg !358
  %214 = load i32, i32* %arrayidx228, align 4, !dbg !360
  %add229 = add i32 %214, %212, !dbg !360
  store i32 %add229, i32* %arrayidx228, align 4, !dbg !360
  %215 = load i32, i32* %e, align 4, !dbg !361
  %216 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !362
  %hash230 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %216, i32 0, i32 1, !dbg !363
  %arrayidx231 = getelementptr inbounds [8 x i32], [8 x i32]* %hash230, i64 0, i64 4, !dbg !362
  %217 = load i32, i32* %arrayidx231, align 8, !dbg !364
  %add232 = add i32 %217, %215, !dbg !364
  store i32 %add232, i32* %arrayidx231, align 8, !dbg !364
  %218 = load i32, i32* %f, align 4, !dbg !365
  %219 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !366
  %hash233 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %219, i32 0, i32 1, !dbg !367
  %arrayidx234 = getelementptr inbounds [8 x i32], [8 x i32]* %hash233, i64 0, i64 5, !dbg !366
  %220 = load i32, i32* %arrayidx234, align 4, !dbg !368
  %add235 = add i32 %220, %218, !dbg !368
  store i32 %add235, i32* %arrayidx234, align 4, !dbg !368
  %221 = load i32, i32* %g, align 4, !dbg !369
  %222 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !370
  %hash236 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %222, i32 0, i32 1, !dbg !371
  %arrayidx237 = getelementptr inbounds [8 x i32], [8 x i32]* %hash236, i64 0, i64 6, !dbg !370
  %223 = load i32, i32* %arrayidx237, align 8, !dbg !372
  %add238 = add i32 %223, %221, !dbg !372
  store i32 %add238, i32* %arrayidx237, align 8, !dbg !372
  %224 = load i32, i32* %h, align 4, !dbg !373
  %225 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !374
  %hash239 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %225, i32 0, i32 1, !dbg !375
  %arrayidx240 = getelementptr inbounds [8 x i32], [8 x i32]* %hash239, i64 0, i64 7, !dbg !374
  %226 = load i32, i32* %arrayidx240, align 4, !dbg !376
  %add241 = add i32 %226, %224, !dbg !376
  store i32 %add241, i32* %arrayidx240, align 4, !dbg !376
  ret void, !dbg !377
}

; Function Attrs: noinline nounwind uwtable
define internal void @burnStack(i32 %size) #0 !dbg !378 {
entry:
  %size.addr = alloca i32, align 4
  %buf = alloca [128 x i8], align 16
  store i32 %size, i32* %size.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %size.addr, metadata !379, metadata !DIExpression()), !dbg !380
  call void @llvm.dbg.declare(metadata [128 x i8]* %buf, metadata !381, metadata !DIExpression()), !dbg !386
  %arraydecay = getelementptr inbounds [128 x i8], [128 x i8]* %buf, i64 0, i64 0, !dbg !387
  %0 = call i8* @memset(i8* %arraydecay, i32 0, i64 128), !dbg !387
  %1 = load i32, i32* %size.addr, align 4, !dbg !388
  %conv = sext i32 %1 to i64, !dbg !388
  %sub = sub i64 %conv, 128, !dbg !388
  %conv1 = trunc i64 %sub to i32, !dbg !388
  store i32 %conv1, i32* %size.addr, align 4, !dbg !388
  %2 = load i32, i32* %size.addr, align 4, !dbg !389
  %cmp = icmp sgt i32 %2, 0, !dbg !391
  br i1 %cmp, label %if.then, label %if.end, !dbg !392

if.then:                                          ; preds = %entry
  %3 = load i32, i32* %size.addr, align 4, !dbg !393
  call void @burnStack(i32 %3), !dbg !394
  br label %if.end, !dbg !394

if.end:                                           ; preds = %if.then, %entry
  ret void, !dbg !395
}

; Function Attrs: argmemonly nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #4

; Function Attrs: noinline nounwind uwtable
define dso_local void @sha256_final(%struct._SHA256Context* %sc, i8* %hash) #0 !dbg !396 {
entry:
  %sc.addr = alloca %struct._SHA256Context*, align 8
  %hash.addr = alloca i8*, align 8
  %bytesToPad = alloca i32, align 4
  %lengthPad = alloca i64, align 8
  %i = alloca i32, align 4
  store %struct._SHA256Context* %sc, %struct._SHA256Context** %sc.addr, align 8
  call void @llvm.dbg.declare(metadata %struct._SHA256Context** %sc.addr, metadata !400, metadata !DIExpression()), !dbg !401
  store i8* %hash, i8** %hash.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %hash.addr, metadata !402, metadata !DIExpression()), !dbg !403
  call void @llvm.dbg.declare(metadata i32* %bytesToPad, metadata !404, metadata !DIExpression()), !dbg !405
  call void @llvm.dbg.declare(metadata i64* %lengthPad, metadata !406, metadata !DIExpression()), !dbg !407
  call void @llvm.dbg.declare(metadata i32* %i, metadata !408, metadata !DIExpression()), !dbg !409
  %0 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !410
  %bufferLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %0, i32 0, i32 2, !dbg !411
  %1 = load i32, i32* %bufferLength, align 8, !dbg !411
  %conv = zext i32 %1 to i64, !dbg !410
  %sub = sub nsw i64 120, %conv, !dbg !412
  %conv1 = trunc i64 %sub to i32, !dbg !413
  store i32 %conv1, i32* %bytesToPad, align 4, !dbg !414
  %2 = load i32, i32* %bytesToPad, align 4, !dbg !415
  %conv2 = zext i32 %2 to i64, !dbg !415
  %cmp = icmp sgt i64 %conv2, 64, !dbg !417
  br i1 %cmp, label %if.then, label %if.end, !dbg !418

if.then:                                          ; preds = %entry
  %3 = load i32, i32* %bytesToPad, align 4, !dbg !419
  %conv4 = zext i32 %3 to i64, !dbg !419
  %sub5 = sub nsw i64 %conv4, 64, !dbg !419
  %conv6 = trunc i64 %sub5 to i32, !dbg !419
  store i32 %conv6, i32* %bytesToPad, align 4, !dbg !419
  br label %if.end, !dbg !420

if.end:                                           ; preds = %if.then, %entry
  %4 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !421
  %totalLength = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %4, i32 0, i32 0, !dbg !421
  %5 = load i64, i64* %totalLength, align 8, !dbg !421
  %call = call i64 @_byteswap64(i64 %5), !dbg !421
  store i64 %call, i64* %lengthPad, align 8, !dbg !422
  %6 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !423
  %7 = load i32, i32* %bytesToPad, align 4, !dbg !424
  call void @sha256_update(%struct._SHA256Context* %6, i8* getelementptr inbounds ([64 x i8], [64 x i8]* bitcast (<{ i8, [63 x i8] }>* @padding to [64 x i8]*), i64 0, i64 0), i32 %7), !dbg !425
  %8 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !426
  %9 = bitcast i64* %lengthPad to i8*, !dbg !427
  call void @sha256_update(%struct._SHA256Context* %8, i8* %9, i32 8), !dbg !428
  %10 = load i8*, i8** %hash.addr, align 8, !dbg !429
  %tobool = icmp ne i8* %10, null, !dbg !429
  br i1 %tobool, label %if.then7, label %if.end30, !dbg !431

if.then7:                                         ; preds = %if.end
  store i32 0, i32* %i, align 4, !dbg !432
  br label %for.cond, !dbg !435

for.cond:                                         ; preds = %for.body, %if.then7
  %11 = load i32, i32* %i, align 4, !dbg !436
  %cmp8 = icmp slt i32 %11, 8, !dbg !438
  br i1 %cmp8, label %for.body, label %if.end30, !dbg !439

for.body:                                         ; preds = %for.cond
  %12 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !440
  %hash10 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %12, i32 0, i32 1, !dbg !442
  %13 = load i32, i32* %i, align 4, !dbg !443
  %idxprom = sext i32 %13 to i64, !dbg !440
  %arrayidx = getelementptr inbounds [8 x i32], [8 x i32]* %hash10, i64 0, i64 %idxprom, !dbg !440
  %14 = load i32, i32* %arrayidx, align 4, !dbg !440
  %shr = lshr i32 %14, 24, !dbg !444
  %conv11 = trunc i32 %shr to i8, !dbg !445
  %15 = load i8*, i8** %hash.addr, align 8, !dbg !446
  %arrayidx12 = getelementptr inbounds i8, i8* %15, i64 0, !dbg !446
  store i8 %conv11, i8* %arrayidx12, align 1, !dbg !447
  %16 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !448
  %hash13 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %16, i32 0, i32 1, !dbg !449
  %17 = load i32, i32* %i, align 4, !dbg !450
  %idxprom14 = sext i32 %17 to i64, !dbg !448
  %arrayidx15 = getelementptr inbounds [8 x i32], [8 x i32]* %hash13, i64 0, i64 %idxprom14, !dbg !448
  %18 = load i32, i32* %arrayidx15, align 4, !dbg !448
  %shr16 = lshr i32 %18, 16, !dbg !451
  %conv17 = trunc i32 %shr16 to i8, !dbg !452
  %19 = load i8*, i8** %hash.addr, align 8, !dbg !453
  %arrayidx18 = getelementptr inbounds i8, i8* %19, i64 1, !dbg !453
  store i8 %conv17, i8* %arrayidx18, align 1, !dbg !454
  %20 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !455
  %hash19 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %20, i32 0, i32 1, !dbg !456
  %21 = load i32, i32* %i, align 4, !dbg !457
  %idxprom20 = sext i32 %21 to i64, !dbg !455
  %arrayidx21 = getelementptr inbounds [8 x i32], [8 x i32]* %hash19, i64 0, i64 %idxprom20, !dbg !455
  %22 = load i32, i32* %arrayidx21, align 4, !dbg !455
  %shr22 = lshr i32 %22, 8, !dbg !458
  %conv23 = trunc i32 %shr22 to i8, !dbg !459
  %23 = load i8*, i8** %hash.addr, align 8, !dbg !460
  %arrayidx24 = getelementptr inbounds i8, i8* %23, i64 2, !dbg !460
  store i8 %conv23, i8* %arrayidx24, align 1, !dbg !461
  %24 = load %struct._SHA256Context*, %struct._SHA256Context** %sc.addr, align 8, !dbg !462
  %hash25 = getelementptr inbounds %struct._SHA256Context, %struct._SHA256Context* %24, i32 0, i32 1, !dbg !463
  %25 = load i32, i32* %i, align 4, !dbg !464
  %idxprom26 = sext i32 %25 to i64, !dbg !462
  %arrayidx27 = getelementptr inbounds [8 x i32], [8 x i32]* %hash25, i64 0, i64 %idxprom26, !dbg !462
  %26 = load i32, i32* %arrayidx27, align 4, !dbg !462
  %conv28 = trunc i32 %26 to i8, !dbg !465
  %27 = load i8*, i8** %hash.addr, align 8, !dbg !466
  %arrayidx29 = getelementptr inbounds i8, i8* %27, i64 3, !dbg !466
  store i8 %conv28, i8* %arrayidx29, align 1, !dbg !467
  %28 = load i8*, i8** %hash.addr, align 8, !dbg !468
  %add.ptr = getelementptr inbounds i8, i8* %28, i64 4, !dbg !468
  store i8* %add.ptr, i8** %hash.addr, align 8, !dbg !468
  %29 = load i32, i32* %i, align 4, !dbg !469
  %inc = add nsw i32 %29, 1, !dbg !469
  store i32 %inc, i32* %i, align 4, !dbg !469
  br label %for.cond, !dbg !470, !llvm.loop !471

if.end30:                                         ; preds = %for.cond, %if.end
  ret void, !dbg !473
}

; Function Attrs: noinline nounwind uwtable
define internal i64 @_byteswap64(i64 %x) #0 !dbg !474 {
entry:
  %x.addr = alloca i64, align 8
  %a = alloca i32, align 4
  %b = alloca i32, align 4
  store i64 %x, i64* %x.addr, align 8
  call void @llvm.dbg.declare(metadata i64* %x.addr, metadata !477, metadata !DIExpression()), !dbg !478
  call void @llvm.dbg.declare(metadata i32* %a, metadata !479, metadata !DIExpression()), !dbg !480
  %0 = load i64, i64* %x.addr, align 8, !dbg !481
  %shr = lshr i64 %0, 32, !dbg !482
  %conv = trunc i64 %shr to i32, !dbg !481
  store i32 %conv, i32* %a, align 4, !dbg !480
  call void @llvm.dbg.declare(metadata i32* %b, metadata !483, metadata !DIExpression()), !dbg !484
  %1 = load i64, i64* %x.addr, align 8, !dbg !485
  %conv1 = trunc i64 %1 to i32, !dbg !486
  store i32 %conv1, i32* %b, align 4, !dbg !484
  %2 = load i32, i32* %b, align 4, !dbg !487
  %shr2 = lshr i32 %2, 8, !dbg !487
  %3 = load i32, i32* %b, align 4, !dbg !487
  %shl = shl i32 %3, 24, !dbg !487
  %or = or i32 %shr2, %shl, !dbg !487
  %conv3 = zext i32 %or to i64, !dbg !487
  %and = and i64 %conv3, 4278255360, !dbg !487
  %4 = load i32, i32* %b, align 4, !dbg !487
  %shl4 = shl i32 %4, 8, !dbg !487
  %5 = load i32, i32* %b, align 4, !dbg !487
  %shr5 = lshr i32 %5, 24, !dbg !487
  %or6 = or i32 %shl4, %shr5, !dbg !487
  %conv7 = zext i32 %or6 to i64, !dbg !487
  %and8 = and i64 %conv7, 16711935, !dbg !487
  %or9 = or i64 %and, %and8, !dbg !487
  %shl10 = shl i64 %or9, 32, !dbg !488
  %6 = load i32, i32* %a, align 4, !dbg !489
  %shr11 = lshr i32 %6, 8, !dbg !489
  %7 = load i32, i32* %a, align 4, !dbg !489
  %shl12 = shl i32 %7, 24, !dbg !489
  %or13 = or i32 %shr11, %shl12, !dbg !489
  %conv14 = zext i32 %or13 to i64, !dbg !489
  %and15 = and i64 %conv14, 4278255360, !dbg !489
  %8 = load i32, i32* %a, align 4, !dbg !489
  %shl16 = shl i32 %8, 8, !dbg !489
  %9 = load i32, i32* %a, align 4, !dbg !489
  %shr17 = lshr i32 %9, 24, !dbg !489
  %or18 = or i32 %shl16, %shr17, !dbg !489
  %conv19 = zext i32 %or18 to i64, !dbg !489
  %and20 = and i64 %conv19, 16711935, !dbg !489
  %or21 = or i64 %and15, %and20, !dbg !489
  %or22 = or i64 %shl10, %or21, !dbg !490
  ret i64 %or22, !dbg !491
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @benchmark_main() #0 !dbg !492 {
entry:
  %input = alloca i32, align 4
  call void @llvm.dbg.declare(metadata i32* %input, metadata !495, metadata !DIExpression()), !dbg !496
  %call = call i32 (...) bitcast (i32 ()* @getchar_uart to i32 (...)*)(), !dbg !497
  store i32 %call, i32* %input, align 4, !dbg !498
  %0 = load i32, i32* %input, align 4, !dbg !499
  %cmp = icmp sge i32 %0, 100, !dbg !501
  br i1 %cmp, label %if.then, label %if.else, !dbg !502

if.then:                                          ; preds = %entry
  call void @putchar_uart(i32 100), !dbg !503
  br label %if.end40, !dbg !505

if.else:                                          ; preds = %entry
  %1 = load i32, i32* %input, align 4, !dbg !506
  %cmp1 = icmp sge i32 %1, 100, !dbg !508
  br i1 %cmp1, label %if.then2, label %if.else3, !dbg !509

if.then2:                                         ; preds = %if.else
  call void @putchar_uart(i32 100), !dbg !510
  br label %if.end40, !dbg !512

if.else3:                                         ; preds = %if.else
  %2 = load i32, i32* %input, align 4, !dbg !513
  %cmp4 = icmp sge i32 %2, 90, !dbg !515
  br i1 %cmp4, label %if.then5, label %if.else6, !dbg !516

if.then5:                                         ; preds = %if.else3
  call void @putchar_uart(i32 90), !dbg !517
  br label %if.end40, !dbg !519

if.else6:                                         ; preds = %if.else3
  %3 = load i32, i32* %input, align 4, !dbg !520
  %cmp7 = icmp sge i32 %3, 80, !dbg !522
  br i1 %cmp7, label %if.then8, label %if.else9, !dbg !523

if.then8:                                         ; preds = %if.else6
  call void @putchar_uart(i32 80), !dbg !524
  br label %if.end40, !dbg !526

if.else9:                                         ; preds = %if.else6
  %4 = load i32, i32* %input, align 4, !dbg !527
  %cmp10 = icmp sge i32 %4, 70, !dbg !529
  br i1 %cmp10, label %if.then11, label %if.else12, !dbg !530

if.then11:                                        ; preds = %if.else9
  call void @putchar_uart(i32 70), !dbg !531
  br label %if.end40, !dbg !533

if.else12:                                        ; preds = %if.else9
  %5 = load i32, i32* %input, align 4, !dbg !534
  %cmp13 = icmp sge i32 %5, 60, !dbg !536
  br i1 %cmp13, label %if.then14, label %if.else15, !dbg !537

if.then14:                                        ; preds = %if.else12
  call void @putchar_uart(i32 60), !dbg !538
  br label %if.end40, !dbg !540

if.else15:                                        ; preds = %if.else12
  %6 = load i32, i32* %input, align 4, !dbg !541
  %cmp16 = icmp sge i32 %6, 50, !dbg !543
  br i1 %cmp16, label %if.then17, label %if.else18, !dbg !544

if.then17:                                        ; preds = %if.else15
  call void @putchar_uart(i32 50), !dbg !545
  br label %if.end40, !dbg !547

if.else18:                                        ; preds = %if.else15
  %7 = load i32, i32* %input, align 4, !dbg !548
  %cmp19 = icmp sge i32 %7, 40, !dbg !550
  br i1 %cmp19, label %if.then20, label %if.else21, !dbg !551

if.then20:                                        ; preds = %if.else18
  call void @putchar_uart(i32 40), !dbg !552
  br label %if.end40, !dbg !554

if.else21:                                        ; preds = %if.else18
  %8 = load i32, i32* %input, align 4, !dbg !555
  %cmp22 = icmp sge i32 %8, 30, !dbg !557
  br i1 %cmp22, label %if.then23, label %if.else24, !dbg !558

if.then23:                                        ; preds = %if.else21
  call void @putchar_uart(i32 30), !dbg !559
  br label %if.end40, !dbg !561

if.else24:                                        ; preds = %if.else21
  %9 = load i32, i32* %input, align 4, !dbg !562
  %cmp25 = icmp sge i32 %9, 20, !dbg !564
  br i1 %cmp25, label %if.then26, label %if.else27, !dbg !565

if.then26:                                        ; preds = %if.else24
  call void @putchar_uart(i32 20), !dbg !566
  br label %if.end40, !dbg !568

if.else27:                                        ; preds = %if.else24
  %10 = load i32, i32* %input, align 4, !dbg !569
  %cmp28 = icmp sge i32 %10, 10, !dbg !571
  br i1 %cmp28, label %if.then29, label %if.else30, !dbg !572

if.then29:                                        ; preds = %if.else27
  call void @putchar_uart(i32 10), !dbg !573
  br label %if.end40, !dbg !575

if.else30:                                        ; preds = %if.else27
  call void @putchar_uart(i32 0), !dbg !576
  br label %if.end40

if.end40:                                         ; preds = %if.then2, %if.then8, %if.then14, %if.then20, %if.then26, %if.else30, %if.then29, %if.then23, %if.then17, %if.then11, %if.then5, %if.then
  ret void, !dbg !578
}

; Function Attrs: noinline nounwind uwtable
define dso_local i8* @memcpy(i8* %destaddr, i8* %srcaddr, i64 %len) #0 !dbg !579 {
entry:
  %destaddr.addr = alloca i8*, align 8
  %srcaddr.addr = alloca i8*, align 8
  %len.addr = alloca i64, align 8
  %dest = alloca i8*, align 8
  %src = alloca i8*, align 8
  store i8* %destaddr, i8** %destaddr.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %destaddr.addr, metadata !586, metadata !DIExpression()), !dbg !587
  store i8* %srcaddr, i8** %srcaddr.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %srcaddr.addr, metadata !588, metadata !DIExpression()), !dbg !589
  store i64 %len, i64* %len.addr, align 8
  call void @llvm.dbg.declare(metadata i64* %len.addr, metadata !590, metadata !DIExpression()), !dbg !591
  call void @llvm.dbg.declare(metadata i8** %dest, metadata !592, metadata !DIExpression()), !dbg !594
  %0 = load i8*, i8** %destaddr.addr, align 8, !dbg !595
  store i8* %0, i8** %dest, align 8, !dbg !594
  call void @llvm.dbg.declare(metadata i8** %src, metadata !596, metadata !DIExpression()), !dbg !599
  %1 = load i8*, i8** %srcaddr.addr, align 8, !dbg !600
  store i8* %1, i8** %src, align 8, !dbg !599
  br label %while.cond, !dbg !601

while.cond:                                       ; preds = %while.body, %entry
  %2 = load i64, i64* %len.addr, align 8, !dbg !602
  %dec = add i64 %2, -1, !dbg !602
  store i64 %dec, i64* %len.addr, align 8, !dbg !602
  %cmp = icmp ugt i64 %2, 0, !dbg !603
  br i1 %cmp, label %while.body, label %while.end, !dbg !601

while.body:                                       ; preds = %while.cond
  %3 = load i8*, i8** %src, align 8, !dbg !604
  %incdec.ptr = getelementptr inbounds i8, i8* %3, i32 1, !dbg !604
  store i8* %incdec.ptr, i8** %src, align 8, !dbg !604
  %4 = load i8, i8* %3, align 1, !dbg !605
  %5 = load i8*, i8** %dest, align 8, !dbg !606
  %incdec.ptr1 = getelementptr inbounds i8, i8* %5, i32 1, !dbg !606
  store i8* %incdec.ptr1, i8** %dest, align 8, !dbg !606
  store i8 %4, i8* %5, align 1, !dbg !607
  br label %while.cond, !dbg !601, !llvm.loop !608

while.end:                                        ; preds = %while.cond
  %6 = load i8*, i8** %destaddr.addr, align 8, !dbg !609
  ret i8* %6, !dbg !610
}

; Function Attrs: noinline nounwind uwtable
define dso_local i8* @memset(i8* %dst, i32 %s, i64 %count) #0 !dbg !611 {
entry:
  %dst.addr = alloca i8*, align 8
  %s.addr = alloca i32, align 4
  %count.addr = alloca i64, align 8
  %a = alloca i8*, align 8
  store i8* %dst, i8** %dst.addr, align 8
  call void @llvm.dbg.declare(metadata i8** %dst.addr, metadata !615, metadata !DIExpression()), !dbg !616
  store i32 %s, i32* %s.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %s.addr, metadata !617, metadata !DIExpression()), !dbg !618
  store i64 %count, i64* %count.addr, align 8
  call void @llvm.dbg.declare(metadata i64* %count.addr, metadata !619, metadata !DIExpression()), !dbg !620
  call void @llvm.dbg.declare(metadata i8** %a, metadata !621, metadata !DIExpression()), !dbg !622
  %0 = load i8*, i8** %dst.addr, align 8, !dbg !623
  store i8* %0, i8** %a, align 8, !dbg !622
  br label %while.cond, !dbg !624

while.cond:                                       ; preds = %while.body, %entry
  %1 = load i64, i64* %count.addr, align 8, !dbg !625
  %dec = add i64 %1, -1, !dbg !625
  store i64 %dec, i64* %count.addr, align 8, !dbg !625
  %cmp = icmp ugt i64 %1, 0, !dbg !626
  br i1 %cmp, label %while.body, label %while.end, !dbg !624

while.body:                                       ; preds = %while.cond
  %2 = load i32, i32* %s.addr, align 4, !dbg !627
  %conv = trunc i32 %2 to i8, !dbg !627
  %3 = load i8*, i8** %a, align 8, !dbg !628
  %incdec.ptr = getelementptr inbounds i8, i8* %3, i32 1, !dbg !628
  store i8* %incdec.ptr, i8** %a, align 8, !dbg !628
  store i8 %conv, i8* %3, align 1, !dbg !629
  br label %while.cond, !dbg !624, !llvm.loop !630

while.end:                                        ; preds = %while.cond
  %4 = load i8*, i8** %dst.addr, align 8, !dbg !631
  ret i8* %4, !dbg !632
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
!44 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!45 = !DILocalVariable(name: "a", scope: !41, file: !28, line: 6, type: !44)
!46 = !DILocation(line: 6, column: 9, scope: !41)
!47 = !DILocation(line: 7, column: 24, scope: !41)
!48 = !DILocation(line: 7, column: 5, scope: !41)
!49 = !DILocation(line: 8, column: 12, scope: !41)
!50 = !DILocation(line: 8, column: 5, scope: !41)
!51 = distinct !DISubprogram(name: "putchar_uart", scope: !28, file: !28, line: 11, type: !52, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !27, retainedNodes: !4)
!52 = !DISubroutineType(types: !53)
!53 = !{null, !44}
!54 = !DILocalVariable(name: "value", arg: 1, scope: !51, file: !28, line: 11, type: !44)
!55 = !DILocation(line: 11, column: 23, scope: !51)
!56 = !DILocation(line: 12, column: 38, scope: !51)
!57 = !DILocation(line: 12, column: 5, scope: !51)
!58 = !DILocation(line: 13, column: 1, scope: !51)
!59 = distinct !DISubprogram(name: "main", scope: !28, file: !28, line: 15, type: !42, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !27, retainedNodes: !4)
!60 = !DILocation(line: 17, column: 5, scope: !59)
!61 = !DILocation(line: 19, column: 1, scope: !59)
!62 = distinct !DISubprogram(name: "sha256_init", scope: !3, file: !3, line: 167, type: !63, scopeLine: 168, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!63 = !DISubroutineType(types: !64)
!64 = !{null, !65}
!65 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !66, size: 64)
!66 = !DIDerivedType(tag: DW_TAG_typedef, name: "SHA256_CTX", file: !67, line: 54, baseType: !68)
!67 = !DIFile(filename: "code/sha256.h", directory: "/home/klee/project")
!68 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_SHA256Context", file: !67, line: 39, size: 896, elements: !69)
!69 = !{!70, !71, !75, !76}
!70 = !DIDerivedType(tag: DW_TAG_member, name: "totalLength", scope: !68, file: !67, line: 41, baseType: !16, size: 64)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "hash", scope: !68, file: !67, line: 42, baseType: !72, size: 256, offset: 64)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 256, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 8)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "bufferLength", scope: !68, file: !67, line: 43, baseType: !13, size: 32, offset: 320)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "buffer", scope: !68, file: !67, line: 48, baseType: !77, size: 512, offset: 352)
!77 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !68, file: !67, line: 44, size: 512, elements: !78)
!78 = !{!79, !83}
!79 = !DIDerivedType(tag: DW_TAG_member, name: "words", scope: !77, file: !67, line: 46, baseType: !80, size: 512)
!80 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 512, elements: !81)
!81 = !{!82}
!82 = !DISubrange(count: 16)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "bytes", scope: !77, file: !67, line: 47, baseType: !84, size: 512)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 512, elements: !23)
!85 = !DILocalVariable(name: "sc", arg: 1, scope: !62, file: !3, line: 167, type: !65)
!86 = !DILocation(line: 167, column: 30, scope: !62)
!87 = !DILocation(line: 173, column: 5, scope: !62)
!88 = !DILocation(line: 173, column: 9, scope: !62)
!89 = !DILocation(line: 173, column: 21, scope: !62)
!90 = !DILocation(line: 174, column: 5, scope: !62)
!91 = !DILocation(line: 174, column: 9, scope: !62)
!92 = !DILocation(line: 174, column: 17, scope: !62)
!93 = !DILocation(line: 175, column: 5, scope: !62)
!94 = !DILocation(line: 175, column: 9, scope: !62)
!95 = !DILocation(line: 175, column: 17, scope: !62)
!96 = !DILocation(line: 176, column: 5, scope: !62)
!97 = !DILocation(line: 176, column: 9, scope: !62)
!98 = !DILocation(line: 176, column: 17, scope: !62)
!99 = !DILocation(line: 177, column: 5, scope: !62)
!100 = !DILocation(line: 177, column: 9, scope: !62)
!101 = !DILocation(line: 177, column: 17, scope: !62)
!102 = !DILocation(line: 178, column: 5, scope: !62)
!103 = !DILocation(line: 178, column: 9, scope: !62)
!104 = !DILocation(line: 178, column: 17, scope: !62)
!105 = !DILocation(line: 179, column: 5, scope: !62)
!106 = !DILocation(line: 179, column: 9, scope: !62)
!107 = !DILocation(line: 179, column: 17, scope: !62)
!108 = !DILocation(line: 180, column: 5, scope: !62)
!109 = !DILocation(line: 180, column: 9, scope: !62)
!110 = !DILocation(line: 180, column: 17, scope: !62)
!111 = !DILocation(line: 181, column: 5, scope: !62)
!112 = !DILocation(line: 181, column: 9, scope: !62)
!113 = !DILocation(line: 181, column: 17, scope: !62)
!114 = !DILocation(line: 182, column: 5, scope: !62)
!115 = !DILocation(line: 182, column: 9, scope: !62)
!116 = !DILocation(line: 182, column: 22, scope: !62)
!117 = !DILocation(line: 183, column: 1, scope: !62)
!118 = distinct !DISubprogram(name: "sha256_update", scope: !3, file: !3, line: 406, type: !119, scopeLine: 407, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!119 = !DISubroutineType(types: !120)
!120 = !{null, !65, !121, !13}
!121 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !122, size: 64)
!122 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!123 = !DILocalVariable(name: "sc", arg: 1, scope: !118, file: !3, line: 406, type: !65)
!124 = !DILocation(line: 406, column: 32, scope: !118)
!125 = !DILocalVariable(name: "vdata", arg: 2, scope: !118, file: !3, line: 406, type: !121)
!126 = !DILocation(line: 406, column: 48, scope: !118)
!127 = !DILocalVariable(name: "len", arg: 3, scope: !118, file: !3, line: 406, type: !13)
!128 = !DILocation(line: 406, column: 64, scope: !118)
!129 = !DILocalVariable(name: "data", scope: !118, file: !3, line: 408, type: !6)
!130 = !DILocation(line: 408, column: 20, scope: !118)
!131 = !DILocation(line: 408, column: 45, scope: !118)
!132 = !DILocalVariable(name: "bufferBytesLeft", scope: !118, file: !3, line: 409, type: !13)
!133 = !DILocation(line: 409, column: 14, scope: !118)
!134 = !DILocalVariable(name: "bytesToCopy", scope: !118, file: !3, line: 410, type: !13)
!135 = !DILocation(line: 410, column: 14, scope: !118)
!136 = !DILocalVariable(name: "needBurn", scope: !118, file: !3, line: 411, type: !44)
!137 = !DILocation(line: 411, column: 9, scope: !118)
!138 = !DILocation(line: 457, column: 5, scope: !118)
!139 = !DILocation(line: 457, column: 12, scope: !118)
!140 = !DILocation(line: 459, column: 33, scope: !141)
!141 = distinct !DILexicalBlock(scope: !118, file: !3, line: 458, column: 5)
!142 = !DILocation(line: 459, column: 37, scope: !141)
!143 = !DILocation(line: 459, column: 31, scope: !141)
!144 = !DILocation(line: 459, column: 27, scope: !141)
!145 = !DILocation(line: 459, column: 25, scope: !141)
!146 = !DILocation(line: 461, column: 23, scope: !141)
!147 = !DILocation(line: 461, column: 21, scope: !141)
!148 = !DILocation(line: 462, column: 13, scope: !149)
!149 = distinct !DILexicalBlock(scope: !141, file: !3, line: 462, column: 13)
!150 = !DILocation(line: 462, column: 27, scope: !149)
!151 = !DILocation(line: 462, column: 25, scope: !149)
!152 = !DILocation(line: 462, column: 13, scope: !141)
!153 = !DILocation(line: 463, column: 27, scope: !149)
!154 = !DILocation(line: 463, column: 25, scope: !149)
!155 = !DILocation(line: 463, column: 13, scope: !149)
!156 = !DILocation(line: 465, column: 17, scope: !141)
!157 = !DILocation(line: 465, column: 21, scope: !141)
!158 = !DILocation(line: 465, column: 28, scope: !141)
!159 = !DILocation(line: 465, column: 34, scope: !141)
!160 = !DILocation(line: 465, column: 38, scope: !141)
!161 = !DILocation(line: 465, column: 53, scope: !141)
!162 = !DILocation(line: 465, column: 59, scope: !141)
!163 = !DILocation(line: 465, column: 9, scope: !141)
!164 = !DILocation(line: 467, column: 28, scope: !141)
!165 = !DILocation(line: 467, column: 40, scope: !141)
!166 = !DILocation(line: 467, column: 9, scope: !141)
!167 = !DILocation(line: 467, column: 13, scope: !141)
!168 = !DILocation(line: 467, column: 25, scope: !141)
!169 = !DILocation(line: 469, column: 29, scope: !141)
!170 = !DILocation(line: 469, column: 9, scope: !141)
!171 = !DILocation(line: 469, column: 13, scope: !141)
!172 = !DILocation(line: 469, column: 26, scope: !141)
!173 = !DILocation(line: 470, column: 17, scope: !141)
!174 = !DILocation(line: 470, column: 14, scope: !141)
!175 = !DILocation(line: 471, column: 16, scope: !141)
!176 = !DILocation(line: 471, column: 13, scope: !141)
!177 = !DILocation(line: 473, column: 13, scope: !178)
!178 = distinct !DILexicalBlock(scope: !141, file: !3, line: 473, column: 13)
!179 = !DILocation(line: 473, column: 17, scope: !178)
!180 = !DILocation(line: 473, column: 30, scope: !178)
!181 = !DILocation(line: 473, column: 13, scope: !141)
!182 = !DILocation(line: 475, column: 24, scope: !183)
!183 = distinct !DILexicalBlock(scope: !178, file: !3, line: 474, column: 9)
!184 = !DILocation(line: 475, column: 28, scope: !183)
!185 = !DILocation(line: 475, column: 32, scope: !183)
!186 = !DILocation(line: 475, column: 39, scope: !183)
!187 = !DILocation(line: 475, column: 13, scope: !183)
!188 = !DILocation(line: 476, column: 22, scope: !183)
!189 = !DILocation(line: 477, column: 13, scope: !183)
!190 = !DILocation(line: 477, column: 17, scope: !183)
!191 = !DILocation(line: 477, column: 30, scope: !183)
!192 = !DILocation(line: 478, column: 9, scope: !183)
!193 = distinct !{!193, !138, !194, !195}
!194 = !DILocation(line: 479, column: 5, scope: !118)
!195 = !{!"llvm.loop.mustprogress"}
!196 = !DILocation(line: 482, column: 9, scope: !197)
!197 = distinct !DILexicalBlock(scope: !118, file: !3, line: 482, column: 9)
!198 = !DILocation(line: 482, column: 9, scope: !118)
!199 = !DILocation(line: 483, column: 9, scope: !197)
!200 = !DILocation(line: 484, column: 1, scope: !118)
!201 = distinct !DISubprogram(name: "SHA256Guts", scope: !3, file: !3, line: 197, type: !202, scopeLine: 198, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!202 = !DISubroutineType(types: !203)
!203 = !{null, !65, !204}
!204 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!205 = !DILocalVariable(name: "sc", arg: 1, scope: !201, file: !3, line: 197, type: !65)
!206 = !DILocation(line: 197, column: 24, scope: !201)
!207 = !DILocalVariable(name: "cbuf", arg: 2, scope: !201, file: !3, line: 197, type: !204)
!208 = !DILocation(line: 197, column: 44, scope: !201)
!209 = !DILocalVariable(name: "buf", scope: !201, file: !3, line: 199, type: !210)
!210 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 2048, elements: !23)
!211 = !DILocation(line: 199, column: 14, scope: !201)
!212 = !DILocalVariable(name: "W", scope: !201, file: !3, line: 200, type: !213)
!213 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!214 = !DILocation(line: 200, column: 15, scope: !201)
!215 = !DILocalVariable(name: "W2", scope: !201, file: !3, line: 200, type: !213)
!216 = !DILocation(line: 200, column: 19, scope: !201)
!217 = !DILocalVariable(name: "W7", scope: !201, file: !3, line: 200, type: !213)
!218 = !DILocation(line: 200, column: 24, scope: !201)
!219 = !DILocalVariable(name: "W15", scope: !201, file: !3, line: 200, type: !213)
!220 = !DILocation(line: 200, column: 29, scope: !201)
!221 = !DILocalVariable(name: "W16", scope: !201, file: !3, line: 200, type: !213)
!222 = !DILocation(line: 200, column: 35, scope: !201)
!223 = !DILocalVariable(name: "a", scope: !201, file: !3, line: 201, type: !13)
!224 = !DILocation(line: 201, column: 14, scope: !201)
!225 = !DILocalVariable(name: "b", scope: !201, file: !3, line: 201, type: !13)
!226 = !DILocation(line: 201, column: 17, scope: !201)
!227 = !DILocalVariable(name: "c", scope: !201, file: !3, line: 201, type: !13)
!228 = !DILocation(line: 201, column: 20, scope: !201)
!229 = !DILocalVariable(name: "d", scope: !201, file: !3, line: 201, type: !13)
!230 = !DILocation(line: 201, column: 23, scope: !201)
!231 = !DILocalVariable(name: "e", scope: !201, file: !3, line: 201, type: !13)
!232 = !DILocation(line: 201, column: 26, scope: !201)
!233 = !DILocalVariable(name: "f", scope: !201, file: !3, line: 201, type: !13)
!234 = !DILocation(line: 201, column: 29, scope: !201)
!235 = !DILocalVariable(name: "g", scope: !201, file: !3, line: 201, type: !13)
!236 = !DILocation(line: 201, column: 32, scope: !201)
!237 = !DILocalVariable(name: "h", scope: !201, file: !3, line: 201, type: !13)
!238 = !DILocation(line: 201, column: 35, scope: !201)
!239 = !DILocalVariable(name: "t1", scope: !201, file: !3, line: 202, type: !13)
!240 = !DILocation(line: 202, column: 14, scope: !201)
!241 = !DILocalVariable(name: "t2", scope: !201, file: !3, line: 202, type: !13)
!242 = !DILocation(line: 202, column: 18, scope: !201)
!243 = !DILocalVariable(name: "Kp", scope: !201, file: !3, line: 203, type: !204)
!244 = !DILocation(line: 203, column: 21, scope: !201)
!245 = !DILocalVariable(name: "i", scope: !201, file: !3, line: 204, type: !44)
!246 = !DILocation(line: 204, column: 9, scope: !201)
!247 = !DILocation(line: 206, column: 9, scope: !201)
!248 = !DILocation(line: 206, column: 7, scope: !201)
!249 = !DILocation(line: 208, column: 12, scope: !250)
!250 = distinct !DILexicalBlock(scope: !201, file: !3, line: 208, column: 5)
!251 = !DILocation(line: 208, column: 10, scope: !250)
!252 = !DILocation(line: 208, column: 18, scope: !253)
!253 = distinct !DILexicalBlock(scope: !250, file: !3, line: 208, column: 5)
!254 = !DILocation(line: 208, column: 20, scope: !253)
!255 = !DILocation(line: 208, column: 5, scope: !250)
!256 = !DILocation(line: 210, column: 18, scope: !257)
!257 = distinct !DILexicalBlock(scope: !253, file: !3, line: 209, column: 5)
!258 = !DILocation(line: 210, column: 12, scope: !257)
!259 = !DILocation(line: 210, column: 16, scope: !257)
!260 = !DILocation(line: 211, column: 13, scope: !257)
!261 = !DILocation(line: 208, column: 27, scope: !253)
!262 = !DILocation(line: 208, column: 5, scope: !253)
!263 = distinct !{!263, !255, !264, !195}
!264 = !DILocation(line: 212, column: 5, scope: !250)
!265 = !DILocation(line: 214, column: 12, scope: !201)
!266 = !DILocation(line: 214, column: 9, scope: !201)
!267 = !DILocation(line: 215, column: 12, scope: !201)
!268 = !DILocation(line: 215, column: 9, scope: !201)
!269 = !DILocation(line: 216, column: 11, scope: !201)
!270 = !DILocation(line: 216, column: 8, scope: !201)
!271 = !DILocation(line: 217, column: 11, scope: !201)
!272 = !DILocation(line: 217, column: 8, scope: !201)
!273 = !DILocation(line: 219, column: 12, scope: !274)
!274 = distinct !DILexicalBlock(scope: !201, file: !3, line: 219, column: 5)
!275 = !DILocation(line: 219, column: 10, scope: !274)
!276 = !DILocation(line: 219, column: 18, scope: !277)
!277 = distinct !DILexicalBlock(scope: !274, file: !3, line: 219, column: 5)
!278 = !DILocation(line: 219, column: 20, scope: !277)
!279 = !DILocation(line: 219, column: 5, scope: !274)
!280 = !DILocation(line: 221, column: 18, scope: !281)
!281 = distinct !DILexicalBlock(scope: !277, file: !3, line: 220, column: 5)
!282 = !DILocation(line: 221, column: 36, scope: !281)
!283 = !DILocation(line: 221, column: 32, scope: !281)
!284 = !DILocation(line: 221, column: 30, scope: !281)
!285 = !DILocation(line: 221, column: 42, scope: !281)
!286 = !DILocation(line: 221, column: 40, scope: !281)
!287 = !DILocation(line: 221, column: 62, scope: !281)
!288 = !DILocation(line: 221, column: 57, scope: !281)
!289 = !DILocation(line: 221, column: 55, scope: !281)
!290 = !DILocation(line: 221, column: 12, scope: !281)
!291 = !DILocation(line: 221, column: 16, scope: !281)
!292 = !DILocation(line: 222, column: 11, scope: !281)
!293 = !DILocation(line: 223, column: 12, scope: !281)
!294 = !DILocation(line: 219, column: 27, scope: !277)
!295 = !DILocation(line: 219, column: 5, scope: !277)
!296 = distinct !{!296, !279, !297, !195}
!297 = !DILocation(line: 224, column: 5, scope: !274)
!298 = !DILocation(line: 226, column: 9, scope: !201)
!299 = !DILocation(line: 226, column: 13, scope: !201)
!300 = !DILocation(line: 226, column: 7, scope: !201)
!301 = !DILocation(line: 227, column: 9, scope: !201)
!302 = !DILocation(line: 227, column: 13, scope: !201)
!303 = !DILocation(line: 227, column: 7, scope: !201)
!304 = !DILocation(line: 228, column: 9, scope: !201)
!305 = !DILocation(line: 228, column: 13, scope: !201)
!306 = !DILocation(line: 228, column: 7, scope: !201)
!307 = !DILocation(line: 229, column: 9, scope: !201)
!308 = !DILocation(line: 229, column: 13, scope: !201)
!309 = !DILocation(line: 229, column: 7, scope: !201)
!310 = !DILocation(line: 230, column: 9, scope: !201)
!311 = !DILocation(line: 230, column: 13, scope: !201)
!312 = !DILocation(line: 230, column: 7, scope: !201)
!313 = !DILocation(line: 231, column: 9, scope: !201)
!314 = !DILocation(line: 231, column: 13, scope: !201)
!315 = !DILocation(line: 231, column: 7, scope: !201)
!316 = !DILocation(line: 232, column: 9, scope: !201)
!317 = !DILocation(line: 232, column: 13, scope: !201)
!318 = !DILocation(line: 232, column: 7, scope: !201)
!319 = !DILocation(line: 233, column: 9, scope: !201)
!320 = !DILocation(line: 233, column: 13, scope: !201)
!321 = !DILocation(line: 233, column: 7, scope: !201)
!322 = !DILocation(line: 235, column: 8, scope: !201)
!323 = !DILocation(line: 236, column: 9, scope: !201)
!324 = !DILocation(line: 236, column: 7, scope: !201)
!325 = !DILocation(line: 252, column: 12, scope: !326)
!326 = distinct !DILexicalBlock(scope: !201, file: !3, line: 252, column: 5)
!327 = !DILocation(line: 252, column: 10, scope: !326)
!328 = !DILocation(line: 252, column: 18, scope: !329)
!329 = distinct !DILexicalBlock(scope: !326, file: !3, line: 252, column: 5)
!330 = !DILocation(line: 252, column: 20, scope: !329)
!331 = !DILocation(line: 252, column: 5, scope: !326)
!332 = !DILocation(line: 254, column: 9, scope: !333)
!333 = distinct !DILexicalBlock(scope: !334, file: !3, line: 254, column: 9)
!334 = distinct !DILexicalBlock(scope: !329, file: !3, line: 253, column: 5)
!335 = !DILocation(line: 255, column: 9, scope: !336)
!336 = distinct !DILexicalBlock(scope: !334, file: !3, line: 255, column: 9)
!337 = !DILocation(line: 256, column: 9, scope: !338)
!338 = distinct !DILexicalBlock(scope: !334, file: !3, line: 256, column: 9)
!339 = !DILocation(line: 257, column: 9, scope: !340)
!340 = distinct !DILexicalBlock(scope: !334, file: !3, line: 257, column: 9)
!341 = !DILocation(line: 252, column: 27, scope: !329)
!342 = !DILocation(line: 252, column: 5, scope: !329)
!343 = distinct !{!343, !331, !344, !195}
!344 = !DILocation(line: 258, column: 5, scope: !326)
!345 = !DILocation(line: 396, column: 20, scope: !201)
!346 = !DILocation(line: 396, column: 5, scope: !201)
!347 = !DILocation(line: 396, column: 9, scope: !201)
!348 = !DILocation(line: 396, column: 17, scope: !201)
!349 = !DILocation(line: 397, column: 20, scope: !201)
!350 = !DILocation(line: 397, column: 5, scope: !201)
!351 = !DILocation(line: 397, column: 9, scope: !201)
!352 = !DILocation(line: 397, column: 17, scope: !201)
!353 = !DILocation(line: 398, column: 20, scope: !201)
!354 = !DILocation(line: 398, column: 5, scope: !201)
!355 = !DILocation(line: 398, column: 9, scope: !201)
!356 = !DILocation(line: 398, column: 17, scope: !201)
!357 = !DILocation(line: 399, column: 20, scope: !201)
!358 = !DILocation(line: 399, column: 5, scope: !201)
!359 = !DILocation(line: 399, column: 9, scope: !201)
!360 = !DILocation(line: 399, column: 17, scope: !201)
!361 = !DILocation(line: 400, column: 20, scope: !201)
!362 = !DILocation(line: 400, column: 5, scope: !201)
!363 = !DILocation(line: 400, column: 9, scope: !201)
!364 = !DILocation(line: 400, column: 17, scope: !201)
!365 = !DILocation(line: 401, column: 20, scope: !201)
!366 = !DILocation(line: 401, column: 5, scope: !201)
!367 = !DILocation(line: 401, column: 9, scope: !201)
!368 = !DILocation(line: 401, column: 17, scope: !201)
!369 = !DILocation(line: 402, column: 20, scope: !201)
!370 = !DILocation(line: 402, column: 5, scope: !201)
!371 = !DILocation(line: 402, column: 9, scope: !201)
!372 = !DILocation(line: 402, column: 17, scope: !201)
!373 = !DILocation(line: 403, column: 20, scope: !201)
!374 = !DILocation(line: 403, column: 5, scope: !201)
!375 = !DILocation(line: 403, column: 9, scope: !201)
!376 = !DILocation(line: 403, column: 17, scope: !201)
!377 = !DILocation(line: 404, column: 1, scope: !201)
!378 = distinct !DISubprogram(name: "burnStack", scope: !3, file: !3, line: 186, type: !52, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!379 = !DILocalVariable(name: "size", arg: 1, scope: !378, file: !3, line: 186, type: !44)
!380 = !DILocation(line: 186, column: 15, scope: !378)
!381 = !DILocalVariable(name: "buf", scope: !378, file: !3, line: 188, type: !382)
!382 = !DICompositeType(tag: DW_TAG_array_type, baseType: !383, size: 1024, elements: !384)
!383 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!384 = !{!385}
!385 = !DISubrange(count: 128)
!386 = !DILocation(line: 188, column: 10, scope: !378)
!387 = !DILocation(line: 190, column: 5, scope: !378)
!388 = !DILocation(line: 191, column: 10, scope: !378)
!389 = !DILocation(line: 192, column: 9, scope: !390)
!390 = distinct !DILexicalBlock(scope: !378, file: !3, line: 192, column: 9)
!391 = !DILocation(line: 192, column: 14, scope: !390)
!392 = !DILocation(line: 192, column: 9, scope: !378)
!393 = !DILocation(line: 193, column: 19, scope: !390)
!394 = !DILocation(line: 193, column: 9, scope: !390)
!395 = !DILocation(line: 194, column: 1, scope: !378)
!396 = distinct !DISubprogram(name: "sha256_final", scope: !3, file: !3, line: 486, type: !397, scopeLine: 487, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!397 = !DISubroutineType(types: !398)
!398 = !{null, !65, !399}
!399 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!400 = !DILocalVariable(name: "sc", arg: 1, scope: !396, file: !3, line: 486, type: !65)
!401 = !DILocation(line: 486, column: 31, scope: !396)
!402 = !DILocalVariable(name: "hash", arg: 2, scope: !396, file: !3, line: 486, type: !399)
!403 = !DILocation(line: 486, column: 43, scope: !396)
!404 = !DILocalVariable(name: "bytesToPad", scope: !396, file: !3, line: 488, type: !13)
!405 = !DILocation(line: 488, column: 14, scope: !396)
!406 = !DILocalVariable(name: "lengthPad", scope: !396, file: !3, line: 489, type: !16)
!407 = !DILocation(line: 489, column: 14, scope: !396)
!408 = !DILocalVariable(name: "i", scope: !396, file: !3, line: 490, type: !44)
!409 = !DILocation(line: 490, column: 9, scope: !396)
!410 = !DILocation(line: 492, column: 25, scope: !396)
!411 = !DILocation(line: 492, column: 29, scope: !396)
!412 = !DILocation(line: 492, column: 23, scope: !396)
!413 = !DILocation(line: 492, column: 18, scope: !396)
!414 = !DILocation(line: 492, column: 16, scope: !396)
!415 = !DILocation(line: 493, column: 9, scope: !416)
!416 = distinct !DILexicalBlock(scope: !396, file: !3, line: 493, column: 9)
!417 = !DILocation(line: 493, column: 20, scope: !416)
!418 = !DILocation(line: 493, column: 9, scope: !396)
!419 = !DILocation(line: 494, column: 20, scope: !416)
!420 = !DILocation(line: 494, column: 9, scope: !416)
!421 = !DILocation(line: 496, column: 17, scope: !396)
!422 = !DILocation(line: 496, column: 15, scope: !396)
!423 = !DILocation(line: 498, column: 19, scope: !396)
!424 = !DILocation(line: 498, column: 32, scope: !396)
!425 = !DILocation(line: 498, column: 5, scope: !396)
!426 = !DILocation(line: 499, column: 19, scope: !396)
!427 = !DILocation(line: 499, column: 23, scope: !396)
!428 = !DILocation(line: 499, column: 5, scope: !396)
!429 = !DILocation(line: 501, column: 9, scope: !430)
!430 = distinct !DILexicalBlock(scope: !396, file: !3, line: 501, column: 9)
!431 = !DILocation(line: 501, column: 9, scope: !396)
!432 = !DILocation(line: 503, column: 16, scope: !433)
!433 = distinct !DILexicalBlock(scope: !434, file: !3, line: 503, column: 9)
!434 = distinct !DILexicalBlock(scope: !430, file: !3, line: 502, column: 5)
!435 = !DILocation(line: 503, column: 14, scope: !433)
!436 = !DILocation(line: 503, column: 21, scope: !437)
!437 = distinct !DILexicalBlock(scope: !433, file: !3, line: 503, column: 9)
!438 = !DILocation(line: 503, column: 23, scope: !437)
!439 = !DILocation(line: 503, column: 9, scope: !433)
!440 = !DILocation(line: 508, column: 33, scope: !441)
!441 = distinct !DILexicalBlock(scope: !437, file: !3, line: 504, column: 9)
!442 = !DILocation(line: 508, column: 37, scope: !441)
!443 = !DILocation(line: 508, column: 42, scope: !441)
!444 = !DILocation(line: 508, column: 45, scope: !441)
!445 = !DILocation(line: 508, column: 23, scope: !441)
!446 = !DILocation(line: 508, column: 13, scope: !441)
!447 = !DILocation(line: 508, column: 21, scope: !441)
!448 = !DILocation(line: 509, column: 33, scope: !441)
!449 = !DILocation(line: 509, column: 37, scope: !441)
!450 = !DILocation(line: 509, column: 42, scope: !441)
!451 = !DILocation(line: 509, column: 45, scope: !441)
!452 = !DILocation(line: 509, column: 23, scope: !441)
!453 = !DILocation(line: 509, column: 13, scope: !441)
!454 = !DILocation(line: 509, column: 21, scope: !441)
!455 = !DILocation(line: 510, column: 33, scope: !441)
!456 = !DILocation(line: 510, column: 37, scope: !441)
!457 = !DILocation(line: 510, column: 42, scope: !441)
!458 = !DILocation(line: 510, column: 45, scope: !441)
!459 = !DILocation(line: 510, column: 23, scope: !441)
!460 = !DILocation(line: 510, column: 13, scope: !441)
!461 = !DILocation(line: 510, column: 21, scope: !441)
!462 = !DILocation(line: 511, column: 32, scope: !441)
!463 = !DILocation(line: 511, column: 36, scope: !441)
!464 = !DILocation(line: 511, column: 41, scope: !441)
!465 = !DILocation(line: 511, column: 23, scope: !441)
!466 = !DILocation(line: 511, column: 13, scope: !441)
!467 = !DILocation(line: 511, column: 21, scope: !441)
!468 = !DILocation(line: 513, column: 18, scope: !441)
!469 = !DILocation(line: 503, column: 45, scope: !437)
!470 = !DILocation(line: 503, column: 9, scope: !437)
!471 = distinct !{!471, !439, !472, !195}
!472 = !DILocation(line: 514, column: 9, scope: !433)
!473 = !DILocation(line: 516, column: 1, scope: !396)
!474 = distinct !DISubprogram(name: "_byteswap64", scope: !3, file: !3, line: 102, type: !475, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!475 = !DISubroutineType(types: !476)
!476 = !{!16, !16}
!477 = !DILocalVariable(name: "x", arg: 1, scope: !474, file: !3, line: 102, type: !16)
!478 = !DILocation(line: 102, column: 45, scope: !474)
!479 = !DILocalVariable(name: "a", scope: !474, file: !3, line: 104, type: !13)
!480 = !DILocation(line: 104, column: 14, scope: !474)
!481 = !DILocation(line: 104, column: 18, scope: !474)
!482 = !DILocation(line: 104, column: 20, scope: !474)
!483 = !DILocalVariable(name: "b", scope: !474, file: !3, line: 105, type: !13)
!484 = !DILocation(line: 105, column: 14, scope: !474)
!485 = !DILocation(line: 105, column: 28, scope: !474)
!486 = !DILocation(line: 105, column: 18, scope: !474)
!487 = !DILocation(line: 106, column: 23, scope: !474)
!488 = !DILocation(line: 106, column: 35, scope: !474)
!489 = !DILocation(line: 106, column: 54, scope: !474)
!490 = !DILocation(line: 106, column: 42, scope: !474)
!491 = !DILocation(line: 106, column: 5, scope: !474)
!492 = distinct !DISubprogram(name: "benchmark_main", scope: !30, file: !30, line: 7, type: !493, scopeLine: 7, spFlags: DISPFlagDefinition, unit: !29, retainedNodes: !4)
!493 = !DISubroutineType(types: !494)
!494 = !{null}
!495 = !DILocalVariable(name: "input", scope: !492, file: !30, line: 8, type: !44)
!496 = !DILocation(line: 8, column: 9, scope: !492)
!497 = !DILocation(line: 9, column: 13, scope: !492)
!498 = !DILocation(line: 9, column: 11, scope: !492)
!499 = !DILocation(line: 10, column: 9, scope: !500)
!500 = distinct !DILexicalBlock(scope: !492, file: !30, line: 10, column: 9)
!501 = !DILocation(line: 10, column: 15, scope: !500)
!502 = !DILocation(line: 10, column: 9, scope: !492)
!503 = !DILocation(line: 11, column: 9, scope: !504)
!504 = distinct !DILexicalBlock(scope: !500, file: !30, line: 10, column: 23)
!505 = !DILocation(line: 12, column: 5, scope: !504)
!506 = !DILocation(line: 12, column: 16, scope: !507)
!507 = distinct !DILexicalBlock(scope: !500, file: !30, line: 12, column: 16)
!508 = !DILocation(line: 12, column: 22, scope: !507)
!509 = !DILocation(line: 12, column: 16, scope: !500)
!510 = !DILocation(line: 13, column: 9, scope: !511)
!511 = distinct !DILexicalBlock(scope: !507, file: !30, line: 12, column: 30)
!512 = !DILocation(line: 14, column: 5, scope: !511)
!513 = !DILocation(line: 14, column: 16, scope: !514)
!514 = distinct !DILexicalBlock(scope: !507, file: !30, line: 14, column: 16)
!515 = !DILocation(line: 14, column: 22, scope: !514)
!516 = !DILocation(line: 14, column: 16, scope: !507)
!517 = !DILocation(line: 15, column: 9, scope: !518)
!518 = distinct !DILexicalBlock(scope: !514, file: !30, line: 14, column: 29)
!519 = !DILocation(line: 16, column: 5, scope: !518)
!520 = !DILocation(line: 16, column: 16, scope: !521)
!521 = distinct !DILexicalBlock(scope: !514, file: !30, line: 16, column: 16)
!522 = !DILocation(line: 16, column: 22, scope: !521)
!523 = !DILocation(line: 16, column: 16, scope: !514)
!524 = !DILocation(line: 17, column: 9, scope: !525)
!525 = distinct !DILexicalBlock(scope: !521, file: !30, line: 16, column: 29)
!526 = !DILocation(line: 18, column: 5, scope: !525)
!527 = !DILocation(line: 18, column: 16, scope: !528)
!528 = distinct !DILexicalBlock(scope: !521, file: !30, line: 18, column: 16)
!529 = !DILocation(line: 18, column: 22, scope: !528)
!530 = !DILocation(line: 18, column: 16, scope: !521)
!531 = !DILocation(line: 19, column: 9, scope: !532)
!532 = distinct !DILexicalBlock(scope: !528, file: !30, line: 18, column: 29)
!533 = !DILocation(line: 20, column: 5, scope: !532)
!534 = !DILocation(line: 20, column: 16, scope: !535)
!535 = distinct !DILexicalBlock(scope: !528, file: !30, line: 20, column: 16)
!536 = !DILocation(line: 20, column: 22, scope: !535)
!537 = !DILocation(line: 20, column: 16, scope: !528)
!538 = !DILocation(line: 21, column: 9, scope: !539)
!539 = distinct !DILexicalBlock(scope: !535, file: !30, line: 20, column: 29)
!540 = !DILocation(line: 22, column: 5, scope: !539)
!541 = !DILocation(line: 22, column: 16, scope: !542)
!542 = distinct !DILexicalBlock(scope: !535, file: !30, line: 22, column: 16)
!543 = !DILocation(line: 22, column: 22, scope: !542)
!544 = !DILocation(line: 22, column: 16, scope: !535)
!545 = !DILocation(line: 23, column: 9, scope: !546)
!546 = distinct !DILexicalBlock(scope: !542, file: !30, line: 22, column: 29)
!547 = !DILocation(line: 24, column: 5, scope: !546)
!548 = !DILocation(line: 24, column: 16, scope: !549)
!549 = distinct !DILexicalBlock(scope: !542, file: !30, line: 24, column: 16)
!550 = !DILocation(line: 24, column: 22, scope: !549)
!551 = !DILocation(line: 24, column: 16, scope: !542)
!552 = !DILocation(line: 25, column: 9, scope: !553)
!553 = distinct !DILexicalBlock(scope: !549, file: !30, line: 24, column: 29)
!554 = !DILocation(line: 26, column: 5, scope: !553)
!555 = !DILocation(line: 26, column: 16, scope: !556)
!556 = distinct !DILexicalBlock(scope: !549, file: !30, line: 26, column: 16)
!557 = !DILocation(line: 26, column: 22, scope: !556)
!558 = !DILocation(line: 26, column: 16, scope: !549)
!559 = !DILocation(line: 27, column: 9, scope: !560)
!560 = distinct !DILexicalBlock(scope: !556, file: !30, line: 26, column: 29)
!561 = !DILocation(line: 28, column: 5, scope: !560)
!562 = !DILocation(line: 28, column: 16, scope: !563)
!563 = distinct !DILexicalBlock(scope: !556, file: !30, line: 28, column: 16)
!564 = !DILocation(line: 28, column: 22, scope: !563)
!565 = !DILocation(line: 28, column: 16, scope: !556)
!566 = !DILocation(line: 29, column: 9, scope: !567)
!567 = distinct !DILexicalBlock(scope: !563, file: !30, line: 28, column: 29)
!568 = !DILocation(line: 30, column: 5, scope: !567)
!569 = !DILocation(line: 30, column: 16, scope: !570)
!570 = distinct !DILexicalBlock(scope: !563, file: !30, line: 30, column: 16)
!571 = !DILocation(line: 30, column: 22, scope: !570)
!572 = !DILocation(line: 30, column: 16, scope: !563)
!573 = !DILocation(line: 31, column: 9, scope: !574)
!574 = distinct !DILexicalBlock(scope: !570, file: !30, line: 30, column: 29)
!575 = !DILocation(line: 32, column: 5, scope: !574)
!576 = !DILocation(line: 33, column: 9, scope: !577)
!577 = distinct !DILexicalBlock(scope: !570, file: !30, line: 32, column: 12)
!578 = !DILocation(line: 35, column: 5, scope: !492)
!579 = distinct !DISubprogram(name: "memcpy", scope: !580, file: !580, line: 12, type: !581, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !31, retainedNodes: !4)
!580 = !DIFile(filename: "klee_src/runtime/Freestanding/memcpy.c", directory: "/tmp")
!581 = !DISubroutineType(types: !582)
!582 = !{!583, !583, !121, !584}
!583 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!584 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !585, line: 46, baseType: !18)
!585 = !DIFile(filename: "llvm-130-install_O_D_A/lib/clang/13.0.1/include/stddef.h", directory: "/tmp")
!586 = !DILocalVariable(name: "destaddr", arg: 1, scope: !579, file: !580, line: 12, type: !583)
!587 = !DILocation(line: 12, column: 20, scope: !579)
!588 = !DILocalVariable(name: "srcaddr", arg: 2, scope: !579, file: !580, line: 12, type: !121)
!589 = !DILocation(line: 12, column: 42, scope: !579)
!590 = !DILocalVariable(name: "len", arg: 3, scope: !579, file: !580, line: 12, type: !584)
!591 = !DILocation(line: 12, column: 58, scope: !579)
!592 = !DILocalVariable(name: "dest", scope: !579, file: !580, line: 13, type: !593)
!593 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !383, size: 64)
!594 = !DILocation(line: 13, column: 9, scope: !579)
!595 = !DILocation(line: 13, column: 16, scope: !579)
!596 = !DILocalVariable(name: "src", scope: !579, file: !580, line: 14, type: !597)
!597 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !598, size: 64)
!598 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !383)
!599 = !DILocation(line: 14, column: 15, scope: !579)
!600 = !DILocation(line: 14, column: 21, scope: !579)
!601 = !DILocation(line: 16, column: 3, scope: !579)
!602 = !DILocation(line: 16, column: 13, scope: !579)
!603 = !DILocation(line: 16, column: 16, scope: !579)
!604 = !DILocation(line: 17, column: 19, scope: !579)
!605 = !DILocation(line: 17, column: 15, scope: !579)
!606 = !DILocation(line: 17, column: 10, scope: !579)
!607 = !DILocation(line: 17, column: 13, scope: !579)
!608 = distinct !{!608, !601, !604, !195}
!609 = !DILocation(line: 18, column: 10, scope: !579)
!610 = !DILocation(line: 18, column: 3, scope: !579)
!611 = distinct !DISubprogram(name: "memset", scope: !612, file: !612, line: 12, type: !613, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !33, retainedNodes: !4)
!612 = !DIFile(filename: "klee_src/runtime/Freestanding/memset.c", directory: "/tmp")
!613 = !DISubroutineType(types: !614)
!614 = !{!583, !583, !44, !584}
!615 = !DILocalVariable(name: "dst", arg: 1, scope: !611, file: !612, line: 12, type: !583)
!616 = !DILocation(line: 12, column: 20, scope: !611)
!617 = !DILocalVariable(name: "s", arg: 2, scope: !611, file: !612, line: 12, type: !44)
!618 = !DILocation(line: 12, column: 29, scope: !611)
!619 = !DILocalVariable(name: "count", arg: 3, scope: !611, file: !612, line: 12, type: !584)
!620 = !DILocation(line: 12, column: 39, scope: !611)
!621 = !DILocalVariable(name: "a", scope: !611, file: !612, line: 13, type: !593)
!622 = !DILocation(line: 13, column: 9, scope: !611)
!623 = !DILocation(line: 13, column: 13, scope: !611)
!624 = !DILocation(line: 14, column: 3, scope: !611)
!625 = !DILocation(line: 14, column: 15, scope: !611)
!626 = !DILocation(line: 14, column: 18, scope: !611)
!627 = !DILocation(line: 15, column: 12, scope: !611)
!628 = !DILocation(line: 15, column: 7, scope: !611)
!629 = !DILocation(line: 15, column: 10, scope: !611)
!630 = distinct !{!630, !624, !627, !195}
!631 = !DILocation(line: 16, column: 10, scope: !611)
!632 = !DILocation(line: 16, column: 3, scope: !611)
