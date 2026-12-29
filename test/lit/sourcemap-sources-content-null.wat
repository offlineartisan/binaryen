;; RUN: wasm-opt %s -o %t.wasm
;; RUN: wasm-opt %t.wasm -ism %s.map -osm %t.out.map -o %t2.wasm
;; RUN: echo >> %t.out.map
;; RUN: cat %t.out.map | filecheck %s

;; CHECK: "sourcesContent":[null,"#include <stdio.h>\nint main() { return 0; }","",null]
(module)
