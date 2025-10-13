build:
	clang -I /home/klee/klee_build/include -emit-llvm -c -g -O0 -Xclang -disable-O0-optnone main.c -o bin/main.bc
	clang -I /home/klee/klee_build/include -emit-llvm -c -g -O0 -Xclang -disable-O0-optnone source.c -o bin/source.bc
	llvm-link bin/main.bc bin/source.bc -o run.bc
	klee run.bc

clean:
	rm -rf klee*