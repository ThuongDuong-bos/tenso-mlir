module {
  llvm.func @free(!llvm.ptr)
  llvm.mlir.global internal constant @nl("\0A\00") {addr_space = 0 : i32}
  llvm.mlir.global internal constant @frmt_spec("%f \00") {addr_space = 0 : i32}
  llvm.func @printf(!llvm.ptr, ...) -> i32
  llvm.func @malloc(i64) -> !llvm.ptr
  llvm.func @main() {
    %0 = llvm.mlir.constant(0.000000e+00 : f64) : f64
    %1 = llvm.mlir.constant(9.000000e+00 : f64) : f64
    %2 = llvm.mlir.constant(8.000000e+00 : f64) : f64
    %3 = llvm.mlir.constant(7.000000e+00 : f64) : f64
    %4 = llvm.mlir.constant(6.000000e+00 : f64) : f64
    %5 = llvm.mlir.constant(5.000000e+00 : f64) : f64
    %6 = llvm.mlir.constant(4.000000e+00 : f64) : f64
    %7 = llvm.mlir.constant(3.000000e+00 : f64) : f64
    %8 = llvm.mlir.constant(2.000000e+00 : f64) : f64
    %9 = llvm.mlir.constant(1.000000e+00 : f64) : f64
    %10 = llvm.mlir.constant(1 : index) : i64
    %11 = llvm.mlir.zero : !llvm.ptr
    %12 = llvm.getelementptr %11[%10] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %13 = llvm.ptrtoint %12 : !llvm.ptr to i64
    %14 = llvm.call @malloc(%13) : (i64) -> !llvm.ptr
    %15 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64)>
    %16 = llvm.insertvalue %14, %15[0] : !llvm.struct<(ptr, ptr, i64)> 
    %17 = llvm.insertvalue %14, %16[1] : !llvm.struct<(ptr, ptr, i64)> 
    %18 = llvm.mlir.constant(0 : index) : i64
    %19 = llvm.insertvalue %18, %17[2] : !llvm.struct<(ptr, ptr, i64)> 
    %20 = llvm.mlir.constant(3 : index) : i64
    %21 = llvm.mlir.constant(3 : index) : i64
    %22 = llvm.mlir.constant(1 : index) : i64
    %23 = llvm.mlir.constant(9 : index) : i64
    %24 = llvm.mlir.zero : !llvm.ptr
    %25 = llvm.getelementptr %24[%23] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %26 = llvm.ptrtoint %25 : !llvm.ptr to i64
    %27 = llvm.call @malloc(%26) : (i64) -> !llvm.ptr
    %28 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %29 = llvm.insertvalue %27, %28[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %30 = llvm.insertvalue %27, %29[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %31 = llvm.mlir.constant(0 : index) : i64
    %32 = llvm.insertvalue %31, %30[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %33 = llvm.insertvalue %20, %32[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %34 = llvm.insertvalue %21, %33[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %35 = llvm.insertvalue %21, %34[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %36 = llvm.insertvalue %22, %35[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %37 = llvm.mlir.constant(3 : index) : i64
    %38 = llvm.mlir.constant(3 : index) : i64
    %39 = llvm.mlir.constant(1 : index) : i64
    %40 = llvm.mlir.constant(9 : index) : i64
    %41 = llvm.mlir.zero : !llvm.ptr
    %42 = llvm.getelementptr %41[%40] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %43 = llvm.ptrtoint %42 : !llvm.ptr to i64
    %44 = llvm.call @malloc(%43) : (i64) -> !llvm.ptr
    %45 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %46 = llvm.insertvalue %44, %45[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %47 = llvm.insertvalue %44, %46[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %48 = llvm.mlir.constant(0 : index) : i64
    %49 = llvm.insertvalue %48, %47[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %50 = llvm.insertvalue %37, %49[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %51 = llvm.insertvalue %38, %50[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %52 = llvm.insertvalue %38, %51[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %53 = llvm.insertvalue %39, %52[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %54 = llvm.mlir.constant(3 : index) : i64
    %55 = llvm.mlir.constant(3 : index) : i64
    %56 = llvm.mlir.constant(1 : index) : i64
    %57 = llvm.mlir.constant(9 : index) : i64
    %58 = llvm.mlir.zero : !llvm.ptr
    %59 = llvm.getelementptr %58[%57] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %60 = llvm.ptrtoint %59 : !llvm.ptr to i64
    %61 = llvm.call @malloc(%60) : (i64) -> !llvm.ptr
    %62 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %63 = llvm.insertvalue %61, %62[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %64 = llvm.insertvalue %61, %63[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %65 = llvm.mlir.constant(0 : index) : i64
    %66 = llvm.insertvalue %65, %64[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %67 = llvm.insertvalue %54, %66[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %68 = llvm.insertvalue %55, %67[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %69 = llvm.insertvalue %55, %68[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %70 = llvm.insertvalue %56, %69[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %71 = llvm.mlir.constant(3 : index) : i64
    %72 = llvm.mlir.constant(3 : index) : i64
    %73 = llvm.mlir.constant(1 : index) : i64
    %74 = llvm.mlir.constant(9 : index) : i64
    %75 = llvm.mlir.zero : !llvm.ptr
    %76 = llvm.getelementptr %75[%74] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %77 = llvm.ptrtoint %76 : !llvm.ptr to i64
    %78 = llvm.call @malloc(%77) : (i64) -> !llvm.ptr
    %79 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %80 = llvm.insertvalue %78, %79[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %81 = llvm.insertvalue %78, %80[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %82 = llvm.mlir.constant(0 : index) : i64
    %83 = llvm.insertvalue %82, %81[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %84 = llvm.insertvalue %71, %83[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %85 = llvm.insertvalue %72, %84[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %86 = llvm.insertvalue %72, %85[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %87 = llvm.insertvalue %73, %86[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %88 = llvm.mlir.constant(0 : index) : i64
    %89 = llvm.mlir.constant(0 : index) : i64
    %90 = llvm.extractvalue %87[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %91 = llvm.mlir.constant(3 : index) : i64
    %92 = llvm.mul %88, %91 overflow<nsw, nuw> : i64
    %93 = llvm.add %92, %89 overflow<nsw, nuw> : i64
    %94 = llvm.getelementptr inbounds|nuw %90[%93] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %9, %94 : f64, !llvm.ptr
    %95 = llvm.mlir.constant(0 : index) : i64
    %96 = llvm.mlir.constant(1 : index) : i64
    %97 = llvm.extractvalue %87[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %98 = llvm.mlir.constant(3 : index) : i64
    %99 = llvm.mul %95, %98 overflow<nsw, nuw> : i64
    %100 = llvm.add %99, %96 overflow<nsw, nuw> : i64
    %101 = llvm.getelementptr inbounds|nuw %97[%100] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %8, %101 : f64, !llvm.ptr
    %102 = llvm.mlir.constant(0 : index) : i64
    %103 = llvm.mlir.constant(2 : index) : i64
    %104 = llvm.extractvalue %87[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %105 = llvm.mlir.constant(3 : index) : i64
    %106 = llvm.mul %102, %105 overflow<nsw, nuw> : i64
    %107 = llvm.add %106, %103 overflow<nsw, nuw> : i64
    %108 = llvm.getelementptr inbounds|nuw %104[%107] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %7, %108 : f64, !llvm.ptr
    %109 = llvm.mlir.constant(1 : index) : i64
    %110 = llvm.mlir.constant(0 : index) : i64
    %111 = llvm.extractvalue %87[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %112 = llvm.mlir.constant(3 : index) : i64
    %113 = llvm.mul %109, %112 overflow<nsw, nuw> : i64
    %114 = llvm.add %113, %110 overflow<nsw, nuw> : i64
    %115 = llvm.getelementptr inbounds|nuw %111[%114] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %6, %115 : f64, !llvm.ptr
    %116 = llvm.mlir.constant(1 : index) : i64
    %117 = llvm.mlir.constant(1 : index) : i64
    %118 = llvm.extractvalue %87[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %119 = llvm.mlir.constant(3 : index) : i64
    %120 = llvm.mul %116, %119 overflow<nsw, nuw> : i64
    %121 = llvm.add %120, %117 overflow<nsw, nuw> : i64
    %122 = llvm.getelementptr inbounds|nuw %118[%121] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %5, %122 : f64, !llvm.ptr
    %123 = llvm.mlir.constant(1 : index) : i64
    %124 = llvm.mlir.constant(2 : index) : i64
    %125 = llvm.extractvalue %87[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %126 = llvm.mlir.constant(3 : index) : i64
    %127 = llvm.mul %123, %126 overflow<nsw, nuw> : i64
    %128 = llvm.add %127, %124 overflow<nsw, nuw> : i64
    %129 = llvm.getelementptr inbounds|nuw %125[%128] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %4, %129 : f64, !llvm.ptr
    %130 = llvm.mlir.constant(2 : index) : i64
    %131 = llvm.mlir.constant(0 : index) : i64
    %132 = llvm.extractvalue %87[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %133 = llvm.mlir.constant(3 : index) : i64
    %134 = llvm.mul %130, %133 overflow<nsw, nuw> : i64
    %135 = llvm.add %134, %131 overflow<nsw, nuw> : i64
    %136 = llvm.getelementptr inbounds|nuw %132[%135] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %3, %136 : f64, !llvm.ptr
    %137 = llvm.mlir.constant(2 : index) : i64
    %138 = llvm.mlir.constant(1 : index) : i64
    %139 = llvm.extractvalue %87[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %140 = llvm.mlir.constant(3 : index) : i64
    %141 = llvm.mul %137, %140 overflow<nsw, nuw> : i64
    %142 = llvm.add %141, %138 overflow<nsw, nuw> : i64
    %143 = llvm.getelementptr inbounds|nuw %139[%142] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %2, %143 : f64, !llvm.ptr
    %144 = llvm.mlir.constant(2 : index) : i64
    %145 = llvm.mlir.constant(2 : index) : i64
    %146 = llvm.extractvalue %87[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %147 = llvm.mlir.constant(3 : index) : i64
    %148 = llvm.mul %144, %147 overflow<nsw, nuw> : i64
    %149 = llvm.add %148, %145 overflow<nsw, nuw> : i64
    %150 = llvm.getelementptr inbounds|nuw %146[%149] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %1, %150 : f64, !llvm.ptr
    %151 = llvm.mlir.constant(0 : index) : i64
    %152 = llvm.mlir.constant(0 : index) : i64
    %153 = llvm.extractvalue %70[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %154 = llvm.mlir.constant(3 : index) : i64
    %155 = llvm.mul %151, %154 overflow<nsw, nuw> : i64
    %156 = llvm.add %155, %152 overflow<nsw, nuw> : i64
    %157 = llvm.getelementptr inbounds|nuw %153[%156] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %9, %157 : f64, !llvm.ptr
    %158 = llvm.mlir.constant(0 : index) : i64
    %159 = llvm.mlir.constant(1 : index) : i64
    %160 = llvm.extractvalue %70[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %161 = llvm.mlir.constant(3 : index) : i64
    %162 = llvm.mul %158, %161 overflow<nsw, nuw> : i64
    %163 = llvm.add %162, %159 overflow<nsw, nuw> : i64
    %164 = llvm.getelementptr inbounds|nuw %160[%163] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %9, %164 : f64, !llvm.ptr
    %165 = llvm.mlir.constant(0 : index) : i64
    %166 = llvm.mlir.constant(2 : index) : i64
    %167 = llvm.extractvalue %70[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %168 = llvm.mlir.constant(3 : index) : i64
    %169 = llvm.mul %165, %168 overflow<nsw, nuw> : i64
    %170 = llvm.add %169, %166 overflow<nsw, nuw> : i64
    %171 = llvm.getelementptr inbounds|nuw %167[%170] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %9, %171 : f64, !llvm.ptr
    %172 = llvm.mlir.constant(1 : index) : i64
    %173 = llvm.mlir.constant(0 : index) : i64
    %174 = llvm.extractvalue %70[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %175 = llvm.mlir.constant(3 : index) : i64
    %176 = llvm.mul %172, %175 overflow<nsw, nuw> : i64
    %177 = llvm.add %176, %173 overflow<nsw, nuw> : i64
    %178 = llvm.getelementptr inbounds|nuw %174[%177] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %9, %178 : f64, !llvm.ptr
    %179 = llvm.mlir.constant(1 : index) : i64
    %180 = llvm.mlir.constant(1 : index) : i64
    %181 = llvm.extractvalue %70[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %182 = llvm.mlir.constant(3 : index) : i64
    %183 = llvm.mul %179, %182 overflow<nsw, nuw> : i64
    %184 = llvm.add %183, %180 overflow<nsw, nuw> : i64
    %185 = llvm.getelementptr inbounds|nuw %181[%184] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %9, %185 : f64, !llvm.ptr
    %186 = llvm.mlir.constant(1 : index) : i64
    %187 = llvm.mlir.constant(2 : index) : i64
    %188 = llvm.extractvalue %70[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %189 = llvm.mlir.constant(3 : index) : i64
    %190 = llvm.mul %186, %189 overflow<nsw, nuw> : i64
    %191 = llvm.add %190, %187 overflow<nsw, nuw> : i64
    %192 = llvm.getelementptr inbounds|nuw %188[%191] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %9, %192 : f64, !llvm.ptr
    %193 = llvm.mlir.constant(2 : index) : i64
    %194 = llvm.mlir.constant(0 : index) : i64
    %195 = llvm.extractvalue %70[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %196 = llvm.mlir.constant(3 : index) : i64
    %197 = llvm.mul %193, %196 overflow<nsw, nuw> : i64
    %198 = llvm.add %197, %194 overflow<nsw, nuw> : i64
    %199 = llvm.getelementptr inbounds|nuw %195[%198] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %9, %199 : f64, !llvm.ptr
    %200 = llvm.mlir.constant(2 : index) : i64
    %201 = llvm.mlir.constant(1 : index) : i64
    %202 = llvm.extractvalue %70[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %203 = llvm.mlir.constant(3 : index) : i64
    %204 = llvm.mul %200, %203 overflow<nsw, nuw> : i64
    %205 = llvm.add %204, %201 overflow<nsw, nuw> : i64
    %206 = llvm.getelementptr inbounds|nuw %202[%205] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %9, %206 : f64, !llvm.ptr
    %207 = llvm.mlir.constant(2 : index) : i64
    %208 = llvm.mlir.constant(2 : index) : i64
    %209 = llvm.extractvalue %70[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %210 = llvm.mlir.constant(3 : index) : i64
    %211 = llvm.mul %207, %210 overflow<nsw, nuw> : i64
    %212 = llvm.add %211, %208 overflow<nsw, nuw> : i64
    %213 = llvm.getelementptr inbounds|nuw %209[%212] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %9, %213 : f64, !llvm.ptr
    %214 = llvm.mlir.constant(0 : index) : i64
    %215 = llvm.mlir.constant(3 : index) : i64
    %216 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb1(%214 : i64)
  ^bb1(%217: i64):  // 2 preds: ^bb0, ^bb5
    %218 = llvm.icmp "slt" %217, %215 : i64
    llvm.cond_br %218, ^bb2, ^bb6
  ^bb2:  // pred: ^bb1
    %219 = llvm.mlir.constant(0 : index) : i64
    %220 = llvm.mlir.constant(3 : index) : i64
    %221 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb3(%219 : i64)
  ^bb3(%222: i64):  // 2 preds: ^bb2, ^bb4
    %223 = llvm.icmp "slt" %222, %220 : i64
    llvm.cond_br %223, ^bb4, ^bb5
  ^bb4:  // pred: ^bb3
    %224 = llvm.extractvalue %87[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %225 = llvm.mlir.constant(3 : index) : i64
    %226 = llvm.mul %217, %225 overflow<nsw, nuw> : i64
    %227 = llvm.add %226, %222 overflow<nsw, nuw> : i64
    %228 = llvm.getelementptr inbounds|nuw %224[%227] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %229 = llvm.load %228 : !llvm.ptr -> f64
    %230 = llvm.extractvalue %70[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %231 = llvm.mlir.constant(3 : index) : i64
    %232 = llvm.mul %217, %231 overflow<nsw, nuw> : i64
    %233 = llvm.add %232, %222 overflow<nsw, nuw> : i64
    %234 = llvm.getelementptr inbounds|nuw %230[%233] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %235 = llvm.load %234 : !llvm.ptr -> f64
    %236 = llvm.fadd %229, %235 : f64
    %237 = llvm.extractvalue %53[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %238 = llvm.mlir.constant(3 : index) : i64
    %239 = llvm.mul %217, %238 overflow<nsw, nuw> : i64
    %240 = llvm.add %239, %222 overflow<nsw, nuw> : i64
    %241 = llvm.getelementptr inbounds|nuw %237[%240] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %236, %241 : f64, !llvm.ptr
    %242 = llvm.add %222, %221 : i64
    llvm.br ^bb3(%242 : i64)
  ^bb5:  // pred: ^bb3
    %243 = llvm.add %217, %216 : i64
    llvm.br ^bb1(%243 : i64)
  ^bb6:  // pred: ^bb1
    %244 = llvm.mlir.addressof @frmt_spec : !llvm.ptr
    %245 = llvm.mlir.constant(0 : index) : i64
    %246 = llvm.getelementptr %244[%245, %245] : (!llvm.ptr, i64, i64) -> !llvm.ptr, !llvm.array<4 x i8>
    %247 = llvm.mlir.addressof @nl : !llvm.ptr
    %248 = llvm.mlir.constant(0 : index) : i64
    %249 = llvm.getelementptr %247[%248, %248] : (!llvm.ptr, i64, i64) -> !llvm.ptr, !llvm.array<2 x i8>
    %250 = llvm.mlir.constant(0 : index) : i64
    %251 = llvm.mlir.constant(3 : index) : i64
    %252 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb7(%250 : i64)
  ^bb7(%253: i64):  // 2 preds: ^bb6, ^bb11
    %254 = llvm.icmp "slt" %253, %251 : i64
    llvm.cond_br %254, ^bb8, ^bb12
  ^bb8:  // pred: ^bb7
    %255 = llvm.mlir.constant(0 : index) : i64
    %256 = llvm.mlir.constant(3 : index) : i64
    %257 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb9(%255 : i64)
  ^bb9(%258: i64):  // 2 preds: ^bb8, ^bb10
    %259 = llvm.icmp "slt" %258, %256 : i64
    llvm.cond_br %259, ^bb10, ^bb11
  ^bb10:  // pred: ^bb9
    %260 = llvm.extractvalue %53[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %261 = llvm.mlir.constant(3 : index) : i64
    %262 = llvm.mul %253, %261 overflow<nsw, nuw> : i64
    %263 = llvm.add %262, %258 overflow<nsw, nuw> : i64
    %264 = llvm.getelementptr inbounds|nuw %260[%263] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %265 = llvm.load %264 : !llvm.ptr -> f64
    %266 = llvm.call @printf(%246, %265) vararg(!llvm.func<i32 (ptr, ...)>) : (!llvm.ptr, f64) -> i32
    %267 = llvm.add %258, %257 : i64
    llvm.br ^bb9(%267 : i64)
  ^bb11:  // pred: ^bb9
    %268 = llvm.call @printf(%249) vararg(!llvm.func<i32 (ptr, ...)>) : (!llvm.ptr) -> i32
    %269 = llvm.add %253, %252 : i64
    llvm.br ^bb7(%269 : i64)
  ^bb12:  // pred: ^bb7
    %270 = llvm.mlir.constant(0 : index) : i64
    %271 = llvm.mlir.constant(3 : index) : i64
    %272 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb13(%270 : i64)
  ^bb13(%273: i64):  // 2 preds: ^bb12, ^bb20
    %274 = llvm.icmp "slt" %273, %271 : i64
    llvm.cond_br %274, ^bb14, ^bb21
  ^bb14:  // pred: ^bb13
    %275 = llvm.mlir.constant(0 : index) : i64
    %276 = llvm.mlir.constant(3 : index) : i64
    %277 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb15(%275 : i64)
  ^bb15(%278: i64):  // 2 preds: ^bb14, ^bb19
    %279 = llvm.icmp "slt" %278, %276 : i64
    llvm.cond_br %279, ^bb16, ^bb20
  ^bb16:  // pred: ^bb15
    %280 = llvm.mlir.constant(1 : index) : i64
    %281 = llvm.mlir.zero : !llvm.ptr
    %282 = llvm.getelementptr %281[%280] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %283 = llvm.ptrtoint %282 : !llvm.ptr to i64
    %284 = llvm.call @malloc(%283) : (i64) -> !llvm.ptr
    %285 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64)>
    %286 = llvm.insertvalue %284, %285[0] : !llvm.struct<(ptr, ptr, i64)> 
    %287 = llvm.insertvalue %284, %286[1] : !llvm.struct<(ptr, ptr, i64)> 
    %288 = llvm.mlir.constant(0 : index) : i64
    %289 = llvm.insertvalue %288, %287[2] : !llvm.struct<(ptr, ptr, i64)> 
    %290 = llvm.extractvalue %289[0] : !llvm.struct<(ptr, ptr, i64)> 
    llvm.call @free(%290) : (!llvm.ptr) -> ()
    %291 = llvm.extractvalue %289[1] : !llvm.struct<(ptr, ptr, i64)> 
    llvm.store %0, %291 : f64, !llvm.ptr
    %292 = llvm.mlir.constant(0 : index) : i64
    %293 = llvm.mlir.constant(3 : index) : i64
    %294 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb17(%292 : i64)
  ^bb17(%295: i64):  // 2 preds: ^bb16, ^bb18
    %296 = llvm.icmp "slt" %295, %293 : i64
    llvm.cond_br %296, ^bb18, ^bb19
  ^bb18:  // pred: ^bb17
    %297 = llvm.extractvalue %87[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %298 = llvm.mlir.constant(3 : index) : i64
    %299 = llvm.mul %273, %298 overflow<nsw, nuw> : i64
    %300 = llvm.add %299, %295 overflow<nsw, nuw> : i64
    %301 = llvm.getelementptr inbounds|nuw %297[%300] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %302 = llvm.load %301 : !llvm.ptr -> f64
    %303 = llvm.extractvalue %70[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %304 = llvm.mlir.constant(3 : index) : i64
    %305 = llvm.mul %295, %304 overflow<nsw, nuw> : i64
    %306 = llvm.add %305, %278 overflow<nsw, nuw> : i64
    %307 = llvm.getelementptr inbounds|nuw %303[%306] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %308 = llvm.load %307 : !llvm.ptr -> f64
    %309 = llvm.fmul %302, %308 : f64
    %310 = llvm.extractvalue %289[1] : !llvm.struct<(ptr, ptr, i64)> 
    %311 = llvm.load %310 : !llvm.ptr -> f64
    %312 = llvm.fadd %311, %309 : f64
    %313 = llvm.extractvalue %289[1] : !llvm.struct<(ptr, ptr, i64)> 
    llvm.store %312, %313 : f64, !llvm.ptr
    %314 = llvm.add %295, %294 : i64
    llvm.br ^bb17(%314 : i64)
  ^bb19:  // pred: ^bb17
    %315 = llvm.extractvalue %289[1] : !llvm.struct<(ptr, ptr, i64)> 
    %316 = llvm.load %315 : !llvm.ptr -> f64
    %317 = llvm.extractvalue %36[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %318 = llvm.mlir.constant(3 : index) : i64
    %319 = llvm.mul %273, %318 overflow<nsw, nuw> : i64
    %320 = llvm.add %319, %278 overflow<nsw, nuw> : i64
    %321 = llvm.getelementptr inbounds|nuw %317[%320] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %316, %321 : f64, !llvm.ptr
    %322 = llvm.add %278, %277 : i64
    llvm.br ^bb15(%322 : i64)
  ^bb20:  // pred: ^bb15
    %323 = llvm.add %273, %272 : i64
    llvm.br ^bb13(%323 : i64)
  ^bb21:  // pred: ^bb13
    %324 = llvm.mlir.addressof @frmt_spec : !llvm.ptr
    %325 = llvm.mlir.constant(0 : index) : i64
    %326 = llvm.getelementptr %324[%325, %325] : (!llvm.ptr, i64, i64) -> !llvm.ptr, !llvm.array<4 x i8>
    %327 = llvm.mlir.addressof @nl : !llvm.ptr
    %328 = llvm.mlir.constant(0 : index) : i64
    %329 = llvm.getelementptr %327[%328, %328] : (!llvm.ptr, i64, i64) -> !llvm.ptr, !llvm.array<2 x i8>
    %330 = llvm.mlir.constant(0 : index) : i64
    %331 = llvm.mlir.constant(3 : index) : i64
    %332 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb22(%330 : i64)
  ^bb22(%333: i64):  // 2 preds: ^bb21, ^bb26
    %334 = llvm.icmp "slt" %333, %331 : i64
    llvm.cond_br %334, ^bb23, ^bb27
  ^bb23:  // pred: ^bb22
    %335 = llvm.mlir.constant(0 : index) : i64
    %336 = llvm.mlir.constant(3 : index) : i64
    %337 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb24(%335 : i64)
  ^bb24(%338: i64):  // 2 preds: ^bb23, ^bb25
    %339 = llvm.icmp "slt" %338, %336 : i64
    llvm.cond_br %339, ^bb25, ^bb26
  ^bb25:  // pred: ^bb24
    %340 = llvm.extractvalue %36[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %341 = llvm.mlir.constant(3 : index) : i64
    %342 = llvm.mul %333, %341 overflow<nsw, nuw> : i64
    %343 = llvm.add %342, %338 overflow<nsw, nuw> : i64
    %344 = llvm.getelementptr inbounds|nuw %340[%343] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %345 = llvm.load %344 : !llvm.ptr -> f64
    %346 = llvm.call @printf(%326, %345) vararg(!llvm.func<i32 (ptr, ...)>) : (!llvm.ptr, f64) -> i32
    %347 = llvm.add %338, %337 : i64
    llvm.br ^bb24(%347 : i64)
  ^bb26:  // pred: ^bb24
    %348 = llvm.call @printf(%329) vararg(!llvm.func<i32 (ptr, ...)>) : (!llvm.ptr) -> i32
    %349 = llvm.add %333, %332 : i64
    llvm.br ^bb22(%349 : i64)
  ^bb27:  // pred: ^bb22
    %350 = llvm.extractvalue %19[1] : !llvm.struct<(ptr, ptr, i64)> 
    llvm.store %0, %350 : f64, !llvm.ptr
    %351 = llvm.mlir.constant(0 : index) : i64
    %352 = llvm.mlir.constant(3 : index) : i64
    %353 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb28(%351 : i64)
  ^bb28(%354: i64):  // 2 preds: ^bb27, ^bb32
    %355 = llvm.icmp "slt" %354, %352 : i64
    llvm.cond_br %355, ^bb29, ^bb33
  ^bb29:  // pred: ^bb28
    %356 = llvm.mlir.constant(0 : index) : i64
    %357 = llvm.mlir.constant(3 : index) : i64
    %358 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb30(%356 : i64)
  ^bb30(%359: i64):  // 2 preds: ^bb29, ^bb31
    %360 = llvm.icmp "slt" %359, %357 : i64
    llvm.cond_br %360, ^bb31, ^bb32
  ^bb31:  // pred: ^bb30
    %361 = llvm.extractvalue %87[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %362 = llvm.mlir.constant(3 : index) : i64
    %363 = llvm.mul %354, %362 overflow<nsw, nuw> : i64
    %364 = llvm.add %363, %359 overflow<nsw, nuw> : i64
    %365 = llvm.getelementptr inbounds|nuw %361[%364] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %366 = llvm.load %365 : !llvm.ptr -> f64
    %367 = llvm.extractvalue %70[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %368 = llvm.mlir.constant(3 : index) : i64
    %369 = llvm.mul %354, %368 overflow<nsw, nuw> : i64
    %370 = llvm.add %369, %359 overflow<nsw, nuw> : i64
    %371 = llvm.getelementptr inbounds|nuw %367[%370] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %372 = llvm.load %371 : !llvm.ptr -> f64
    %373 = llvm.fmul %366, %372 : f64
    %374 = llvm.extractvalue %19[1] : !llvm.struct<(ptr, ptr, i64)> 
    %375 = llvm.load %374 : !llvm.ptr -> f64
    %376 = llvm.fadd %375, %373 : f64
    %377 = llvm.extractvalue %19[1] : !llvm.struct<(ptr, ptr, i64)> 
    llvm.store %376, %377 : f64, !llvm.ptr
    %378 = llvm.add %359, %358 : i64
    llvm.br ^bb30(%378 : i64)
  ^bb32:  // pred: ^bb30
    %379 = llvm.add %354, %353 : i64
    llvm.br ^bb28(%379 : i64)
  ^bb33:  // pred: ^bb28
    %380 = llvm.mlir.addressof @frmt_spec : !llvm.ptr
    %381 = llvm.mlir.constant(0 : index) : i64
    %382 = llvm.getelementptr %380[%381, %381] : (!llvm.ptr, i64, i64) -> !llvm.ptr, !llvm.array<4 x i8>
    %383 = llvm.mlir.addressof @nl : !llvm.ptr
    %384 = llvm.mlir.constant(0 : index) : i64
    %385 = llvm.getelementptr %383[%384, %384] : (!llvm.ptr, i64, i64) -> !llvm.ptr, !llvm.array<2 x i8>
    %386 = llvm.extractvalue %19[1] : !llvm.struct<(ptr, ptr, i64)> 
    %387 = llvm.load %386 : !llvm.ptr -> f64
    %388 = llvm.call @printf(%382, %387) vararg(!llvm.func<i32 (ptr, ...)>) : (!llvm.ptr, f64) -> i32
    %389 = llvm.extractvalue %87[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    llvm.call @free(%389) : (!llvm.ptr) -> ()
    %390 = llvm.extractvalue %70[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    llvm.call @free(%390) : (!llvm.ptr) -> ()
    %391 = llvm.extractvalue %53[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    llvm.call @free(%391) : (!llvm.ptr) -> ()
    %392 = llvm.extractvalue %36[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    llvm.call @free(%392) : (!llvm.ptr) -> ()
    %393 = llvm.extractvalue %19[0] : !llvm.struct<(ptr, ptr, i64)> 
    llvm.call @free(%393) : (!llvm.ptr) -> ()
    llvm.return
  }
}

