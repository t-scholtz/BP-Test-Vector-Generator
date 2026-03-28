build:
	clang -I /home/klee/klee_build/include -emit-llvm -c -g -O0 -Xclang -disable-O0-optnone main.c -o bin/main.bc
	clang -I /home/klee/klee_build/include -emit-llvm -c -g -O0 -Xclang -disable-O0-optnone source.c -o bin/source.bc
	clang -I /home/klee/klee_build/include -emit-llvm -c -g -O0 -Xclang -disable-O0-optnone code/sha256.c -o bin/sha256.bc
	llvm-link bin/*.bc -o run.bc
	klee run.bc

clean:
	rm -rf klee*