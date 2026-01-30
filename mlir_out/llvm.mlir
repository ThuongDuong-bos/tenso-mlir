module {
  llvm.mlir.global internal constant @nl("\0A\00") {addr_space = 0 : i32}
  llvm.mlir.global internal constant @frmt_spec("%f \00") {addr_space = 0 : i32}
  llvm.func @printf(!llvm.ptr, ...) -> i32
  llvm.func @free(!llvm.ptr)
  llvm.func @malloc(i64) -> !llvm.ptr
  llvm.func @main() {
    %0 = llvm.mlir.constant(1 : index) : i64
    %1 = llvm.mlir.zero : !llvm.ptr
    %2 = llvm.getelementptr %1[%0] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %3 = llvm.ptrtoint %2 : !llvm.ptr to i64
    %4 = llvm.call @malloc(%3) : (i64) -> !llvm.ptr
    %5 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64)>
    %6 = llvm.insertvalue %4, %5[0] : !llvm.struct<(ptr, ptr, i64)> 
    %7 = llvm.insertvalue %4, %6[1] : !llvm.struct<(ptr, ptr, i64)> 
    %8 = llvm.mlir.constant(0 : index) : i64
    %9 = llvm.insertvalue %8, %7[2] : !llvm.struct<(ptr, ptr, i64)> 
    %10 = llvm.mlir.constant(3 : index) : i64
    %11 = llvm.mlir.constant(3 : index) : i64
    %12 = llvm.mlir.constant(1 : index) : i64
    %13 = llvm.mlir.constant(9 : index) : i64
    %14 = llvm.mlir.zero : !llvm.ptr
    %15 = llvm.getelementptr %14[%13] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %16 = llvm.ptrtoint %15 : !llvm.ptr to i64
    %17 = llvm.call @malloc(%16) : (i64) -> !llvm.ptr
    %18 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %19 = llvm.insertvalue %17, %18[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %20 = llvm.insertvalue %17, %19[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %21 = llvm.mlir.constant(0 : index) : i64
    %22 = llvm.insertvalue %21, %20[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %23 = llvm.insertvalue %10, %22[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %24 = llvm.insertvalue %11, %23[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %25 = llvm.insertvalue %11, %24[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %26 = llvm.insertvalue %12, %25[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %27 = llvm.mlir.constant(3 : index) : i64
    %28 = llvm.mlir.constant(3 : index) : i64
    %29 = llvm.mlir.constant(1 : index) : i64
    %30 = llvm.mlir.constant(9 : index) : i64
    %31 = llvm.mlir.zero : !llvm.ptr
    %32 = llvm.getelementptr %31[%30] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %33 = llvm.ptrtoint %32 : !llvm.ptr to i64
    %34 = llvm.call @malloc(%33) : (i64) -> !llvm.ptr
    %35 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %36 = llvm.insertvalue %34, %35[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %37 = llvm.insertvalue %34, %36[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %38 = llvm.mlir.constant(0 : index) : i64
    %39 = llvm.insertvalue %38, %37[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %40 = llvm.insertvalue %27, %39[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %41 = llvm.insertvalue %28, %40[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %42 = llvm.insertvalue %28, %41[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %43 = llvm.insertvalue %29, %42[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %44 = llvm.mlir.constant(3 : index) : i64
    %45 = llvm.mlir.constant(3 : index) : i64
    %46 = llvm.mlir.constant(1 : index) : i64
    %47 = llvm.mlir.constant(9 : index) : i64
    %48 = llvm.mlir.zero : !llvm.ptr
    %49 = llvm.getelementptr %48[%47] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %50 = llvm.ptrtoint %49 : !llvm.ptr to i64
    %51 = llvm.call @malloc(%50) : (i64) -> !llvm.ptr
    %52 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %53 = llvm.insertvalue %51, %52[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %54 = llvm.insertvalue %51, %53[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %55 = llvm.mlir.constant(0 : index) : i64
    %56 = llvm.insertvalue %55, %54[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %57 = llvm.insertvalue %44, %56[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %58 = llvm.insertvalue %45, %57[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %59 = llvm.insertvalue %45, %58[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %60 = llvm.insertvalue %46, %59[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %61 = llvm.mlir.constant(3 : index) : i64
    %62 = llvm.mlir.constant(3 : index) : i64
    %63 = llvm.mlir.constant(1 : index) : i64
    %64 = llvm.mlir.constant(9 : index) : i64
    %65 = llvm.mlir.zero : !llvm.ptr
    %66 = llvm.getelementptr %65[%64] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %67 = llvm.ptrtoint %66 : !llvm.ptr to i64
    %68 = llvm.call @malloc(%67) : (i64) -> !llvm.ptr
    %69 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %70 = llvm.insertvalue %68, %69[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %71 = llvm.insertvalue %68, %70[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %72 = llvm.mlir.constant(0 : index) : i64
    %73 = llvm.insertvalue %72, %71[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %74 = llvm.insertvalue %61, %73[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %75 = llvm.insertvalue %62, %74[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %76 = llvm.insertvalue %62, %75[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %77 = llvm.insertvalue %63, %76[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %78 = llvm.mlir.constant(3 : index) : i64
    %79 = llvm.mlir.constant(3 : index) : i64
    %80 = llvm.mlir.constant(1 : index) : i64
    %81 = llvm.mlir.constant(9 : index) : i64
    %82 = llvm.mlir.zero : !llvm.ptr
    %83 = llvm.getelementptr %82[%81] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %84 = llvm.ptrtoint %83 : !llvm.ptr to i64
    %85 = llvm.call @malloc(%84) : (i64) -> !llvm.ptr
    %86 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %87 = llvm.insertvalue %85, %86[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %88 = llvm.insertvalue %85, %87[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %89 = llvm.mlir.constant(0 : index) : i64
    %90 = llvm.insertvalue %89, %88[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %91 = llvm.insertvalue %78, %90[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %92 = llvm.insertvalue %79, %91[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %93 = llvm.insertvalue %79, %92[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %94 = llvm.insertvalue %80, %93[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %95 = llvm.mlir.constant(3 : index) : i64
    %96 = llvm.mlir.constant(3 : index) : i64
    %97 = llvm.mlir.constant(1 : index) : i64
    %98 = llvm.mlir.constant(9 : index) : i64
    %99 = llvm.mlir.zero : !llvm.ptr
    %100 = llvm.getelementptr %99[%98] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %101 = llvm.ptrtoint %100 : !llvm.ptr to i64
    %102 = llvm.call @malloc(%101) : (i64) -> !llvm.ptr
    %103 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %104 = llvm.insertvalue %102, %103[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %105 = llvm.insertvalue %102, %104[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %106 = llvm.mlir.constant(0 : index) : i64
    %107 = llvm.insertvalue %106, %105[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %108 = llvm.insertvalue %95, %107[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %109 = llvm.insertvalue %96, %108[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %110 = llvm.insertvalue %96, %109[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %111 = llvm.insertvalue %97, %110[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %112 = llvm.mlir.constant(2 : index) : i64
    %113 = llvm.mlir.constant(3 : index) : i64
    %114 = llvm.mlir.constant(1 : index) : i64
    %115 = llvm.mlir.constant(6 : index) : i64
    %116 = llvm.mlir.zero : !llvm.ptr
    %117 = llvm.getelementptr %116[%115] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %118 = llvm.ptrtoint %117 : !llvm.ptr to i64
    %119 = llvm.call @malloc(%118) : (i64) -> !llvm.ptr
    %120 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %121 = llvm.insertvalue %119, %120[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %122 = llvm.insertvalue %119, %121[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %123 = llvm.mlir.constant(0 : index) : i64
    %124 = llvm.insertvalue %123, %122[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %125 = llvm.insertvalue %112, %124[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %126 = llvm.insertvalue %113, %125[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %127 = llvm.insertvalue %113, %126[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %128 = llvm.insertvalue %114, %127[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %129 = llvm.mlir.constant(3 : index) : i64
    %130 = llvm.mlir.constant(3 : index) : i64
    %131 = llvm.mlir.constant(1 : index) : i64
    %132 = llvm.mlir.constant(9 : index) : i64
    %133 = llvm.mlir.zero : !llvm.ptr
    %134 = llvm.getelementptr %133[%132] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %135 = llvm.ptrtoint %134 : !llvm.ptr to i64
    %136 = llvm.call @malloc(%135) : (i64) -> !llvm.ptr
    %137 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %138 = llvm.insertvalue %136, %137[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %139 = llvm.insertvalue %136, %138[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %140 = llvm.mlir.constant(0 : index) : i64
    %141 = llvm.insertvalue %140, %139[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %142 = llvm.insertvalue %129, %141[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %143 = llvm.insertvalue %130, %142[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %144 = llvm.insertvalue %130, %143[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %145 = llvm.insertvalue %131, %144[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %146 = llvm.mlir.constant(3 : index) : i64
    %147 = llvm.mlir.constant(3 : index) : i64
    %148 = llvm.mlir.constant(1 : index) : i64
    %149 = llvm.mlir.constant(9 : index) : i64
    %150 = llvm.mlir.zero : !llvm.ptr
    %151 = llvm.getelementptr %150[%149] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %152 = llvm.ptrtoint %151 : !llvm.ptr to i64
    %153 = llvm.call @malloc(%152) : (i64) -> !llvm.ptr
    %154 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %155 = llvm.insertvalue %153, %154[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %156 = llvm.insertvalue %153, %155[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %157 = llvm.mlir.constant(0 : index) : i64
    %158 = llvm.insertvalue %157, %156[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %159 = llvm.insertvalue %146, %158[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %160 = llvm.insertvalue %147, %159[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %161 = llvm.insertvalue %147, %160[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %162 = llvm.insertvalue %148, %161[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %163 = llvm.mlir.constant(0 : index) : i64
    %164 = llvm.mlir.constant(1 : index) : i64
    %165 = llvm.mlir.constant(2 : index) : i64
    %166 = llvm.mlir.constant(1.000000e+00 : f64) : f64
    %167 = llvm.extractvalue %162[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %168 = llvm.mlir.constant(3 : index) : i64
    %169 = llvm.mul %163, %168 overflow<nsw, nuw> : i64
    %170 = llvm.add %169, %163 overflow<nsw, nuw> : i64
    %171 = llvm.getelementptr inbounds|nuw %167[%170] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %166, %171 : f64, !llvm.ptr
    %172 = llvm.mlir.constant(2.000000e+00 : f64) : f64
    %173 = llvm.extractvalue %162[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %174 = llvm.mlir.constant(3 : index) : i64
    %175 = llvm.mul %163, %174 overflow<nsw, nuw> : i64
    %176 = llvm.add %175, %164 overflow<nsw, nuw> : i64
    %177 = llvm.getelementptr inbounds|nuw %173[%176] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %172, %177 : f64, !llvm.ptr
    %178 = llvm.mlir.constant(3.000000e+00 : f64) : f64
    %179 = llvm.extractvalue %162[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %180 = llvm.mlir.constant(3 : index) : i64
    %181 = llvm.mul %163, %180 overflow<nsw, nuw> : i64
    %182 = llvm.add %181, %165 overflow<nsw, nuw> : i64
    %183 = llvm.getelementptr inbounds|nuw %179[%182] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %178, %183 : f64, !llvm.ptr
    %184 = llvm.mlir.constant(4.000000e+00 : f64) : f64
    %185 = llvm.extractvalue %162[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %186 = llvm.mlir.constant(3 : index) : i64
    %187 = llvm.mul %164, %186 overflow<nsw, nuw> : i64
    %188 = llvm.add %187, %163 overflow<nsw, nuw> : i64
    %189 = llvm.getelementptr inbounds|nuw %185[%188] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %184, %189 : f64, !llvm.ptr
    %190 = llvm.mlir.constant(5.000000e+00 : f64) : f64
    %191 = llvm.extractvalue %162[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %192 = llvm.mlir.constant(3 : index) : i64
    %193 = llvm.mul %164, %192 overflow<nsw, nuw> : i64
    %194 = llvm.add %193, %164 overflow<nsw, nuw> : i64
    %195 = llvm.getelementptr inbounds|nuw %191[%194] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %190, %195 : f64, !llvm.ptr
    %196 = llvm.mlir.constant(6.000000e+00 : f64) : f64
    %197 = llvm.extractvalue %162[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %198 = llvm.mlir.constant(3 : index) : i64
    %199 = llvm.mul %164, %198 overflow<nsw, nuw> : i64
    %200 = llvm.add %199, %165 overflow<nsw, nuw> : i64
    %201 = llvm.getelementptr inbounds|nuw %197[%200] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %196, %201 : f64, !llvm.ptr
    %202 = llvm.mlir.constant(7.000000e+00 : f64) : f64
    %203 = llvm.extractvalue %162[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %204 = llvm.mlir.constant(3 : index) : i64
    %205 = llvm.mul %165, %204 overflow<nsw, nuw> : i64
    %206 = llvm.add %205, %163 overflow<nsw, nuw> : i64
    %207 = llvm.getelementptr inbounds|nuw %203[%206] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %202, %207 : f64, !llvm.ptr
    %208 = llvm.mlir.constant(8.000000e+00 : f64) : f64
    %209 = llvm.extractvalue %162[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %210 = llvm.mlir.constant(3 : index) : i64
    %211 = llvm.mul %165, %210 overflow<nsw, nuw> : i64
    %212 = llvm.add %211, %164 overflow<nsw, nuw> : i64
    %213 = llvm.getelementptr inbounds|nuw %209[%212] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %208, %213 : f64, !llvm.ptr
    %214 = llvm.mlir.constant(9.000000e+00 : f64) : f64
    %215 = llvm.extractvalue %162[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %216 = llvm.mlir.constant(3 : index) : i64
    %217 = llvm.mul %165, %216 overflow<nsw, nuw> : i64
    %218 = llvm.add %217, %165 overflow<nsw, nuw> : i64
    %219 = llvm.getelementptr inbounds|nuw %215[%218] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %214, %219 : f64, !llvm.ptr
    %220 = llvm.mlir.constant(0 : index) : i64
    %221 = llvm.mlir.constant(1 : index) : i64
    %222 = llvm.mlir.constant(2 : index) : i64
    %223 = llvm.mlir.constant(1.000000e+00 : f64) : f64
    %224 = llvm.extractvalue %145[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %225 = llvm.mlir.constant(3 : index) : i64
    %226 = llvm.mul %220, %225 overflow<nsw, nuw> : i64
    %227 = llvm.add %226, %220 overflow<nsw, nuw> : i64
    %228 = llvm.getelementptr inbounds|nuw %224[%227] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %223, %228 : f64, !llvm.ptr
    %229 = llvm.mlir.constant(1.000000e+00 : f64) : f64
    %230 = llvm.extractvalue %145[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %231 = llvm.mlir.constant(3 : index) : i64
    %232 = llvm.mul %220, %231 overflow<nsw, nuw> : i64
    %233 = llvm.add %232, %221 overflow<nsw, nuw> : i64
    %234 = llvm.getelementptr inbounds|nuw %230[%233] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %229, %234 : f64, !llvm.ptr
    %235 = llvm.mlir.constant(1.000000e+00 : f64) : f64
    %236 = llvm.extractvalue %145[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %237 = llvm.mlir.constant(3 : index) : i64
    %238 = llvm.mul %220, %237 overflow<nsw, nuw> : i64
    %239 = llvm.add %238, %222 overflow<nsw, nuw> : i64
    %240 = llvm.getelementptr inbounds|nuw %236[%239] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %235, %240 : f64, !llvm.ptr
    %241 = llvm.mlir.constant(1.000000e+00 : f64) : f64
    %242 = llvm.extractvalue %145[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %243 = llvm.mlir.constant(3 : index) : i64
    %244 = llvm.mul %221, %243 overflow<nsw, nuw> : i64
    %245 = llvm.add %244, %220 overflow<nsw, nuw> : i64
    %246 = llvm.getelementptr inbounds|nuw %242[%245] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %241, %246 : f64, !llvm.ptr
    %247 = llvm.mlir.constant(1.000000e+00 : f64) : f64
    %248 = llvm.extractvalue %145[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %249 = llvm.mlir.constant(3 : index) : i64
    %250 = llvm.mul %221, %249 overflow<nsw, nuw> : i64
    %251 = llvm.add %250, %221 overflow<nsw, nuw> : i64
    %252 = llvm.getelementptr inbounds|nuw %248[%251] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %247, %252 : f64, !llvm.ptr
    %253 = llvm.mlir.constant(1.000000e+00 : f64) : f64
    %254 = llvm.extractvalue %145[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %255 = llvm.mlir.constant(3 : index) : i64
    %256 = llvm.mul %221, %255 overflow<nsw, nuw> : i64
    %257 = llvm.add %256, %222 overflow<nsw, nuw> : i64
    %258 = llvm.getelementptr inbounds|nuw %254[%257] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %253, %258 : f64, !llvm.ptr
    %259 = llvm.mlir.constant(1.000000e+00 : f64) : f64
    %260 = llvm.extractvalue %145[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %261 = llvm.mlir.constant(3 : index) : i64
    %262 = llvm.mul %222, %261 overflow<nsw, nuw> : i64
    %263 = llvm.add %262, %220 overflow<nsw, nuw> : i64
    %264 = llvm.getelementptr inbounds|nuw %260[%263] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %259, %264 : f64, !llvm.ptr
    %265 = llvm.mlir.constant(1.000000e+00 : f64) : f64
    %266 = llvm.extractvalue %145[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %267 = llvm.mlir.constant(3 : index) : i64
    %268 = llvm.mul %222, %267 overflow<nsw, nuw> : i64
    %269 = llvm.add %268, %221 overflow<nsw, nuw> : i64
    %270 = llvm.getelementptr inbounds|nuw %266[%269] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %265, %270 : f64, !llvm.ptr
    %271 = llvm.mlir.constant(1.000000e+00 : f64) : f64
    %272 = llvm.extractvalue %145[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %273 = llvm.mlir.constant(3 : index) : i64
    %274 = llvm.mul %222, %273 overflow<nsw, nuw> : i64
    %275 = llvm.add %274, %222 overflow<nsw, nuw> : i64
    %276 = llvm.getelementptr inbounds|nuw %272[%275] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %271, %276 : f64, !llvm.ptr
    %277 = llvm.mlir.constant(0 : index) : i64
    %278 = llvm.mlir.constant(1 : index) : i64
    %279 = llvm.mlir.constant(2 : index) : i64
    %280 = llvm.mlir.constant(0.000000e+00 : f64) : f64
    %281 = llvm.extractvalue %128[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %282 = llvm.mlir.constant(3 : index) : i64
    %283 = llvm.mul %277, %282 overflow<nsw, nuw> : i64
    %284 = llvm.add %283, %277 overflow<nsw, nuw> : i64
    %285 = llvm.getelementptr inbounds|nuw %281[%284] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %280, %285 : f64, !llvm.ptr
    %286 = llvm.mlir.constant(0.000000e+00 : f64) : f64
    %287 = llvm.extractvalue %128[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %288 = llvm.mlir.constant(3 : index) : i64
    %289 = llvm.mul %277, %288 overflow<nsw, nuw> : i64
    %290 = llvm.add %289, %278 overflow<nsw, nuw> : i64
    %291 = llvm.getelementptr inbounds|nuw %287[%290] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %286, %291 : f64, !llvm.ptr
    %292 = llvm.mlir.constant(0.000000e+00 : f64) : f64
    %293 = llvm.extractvalue %128[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %294 = llvm.mlir.constant(3 : index) : i64
    %295 = llvm.mul %277, %294 overflow<nsw, nuw> : i64
    %296 = llvm.add %295, %279 overflow<nsw, nuw> : i64
    %297 = llvm.getelementptr inbounds|nuw %293[%296] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %292, %297 : f64, !llvm.ptr
    %298 = llvm.mlir.constant(0.000000e+00 : f64) : f64
    %299 = llvm.extractvalue %128[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %300 = llvm.mlir.constant(3 : index) : i64
    %301 = llvm.mul %278, %300 overflow<nsw, nuw> : i64
    %302 = llvm.add %301, %277 overflow<nsw, nuw> : i64
    %303 = llvm.getelementptr inbounds|nuw %299[%302] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %298, %303 : f64, !llvm.ptr
    %304 = llvm.mlir.constant(0.000000e+00 : f64) : f64
    %305 = llvm.extractvalue %128[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %306 = llvm.mlir.constant(3 : index) : i64
    %307 = llvm.mul %278, %306 overflow<nsw, nuw> : i64
    %308 = llvm.add %307, %278 overflow<nsw, nuw> : i64
    %309 = llvm.getelementptr inbounds|nuw %305[%308] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %304, %309 : f64, !llvm.ptr
    %310 = llvm.mlir.constant(0.000000e+00 : f64) : f64
    %311 = llvm.extractvalue %128[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %312 = llvm.mlir.constant(3 : index) : i64
    %313 = llvm.mul %278, %312 overflow<nsw, nuw> : i64
    %314 = llvm.add %313, %279 overflow<nsw, nuw> : i64
    %315 = llvm.getelementptr inbounds|nuw %311[%314] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %310, %315 : f64, !llvm.ptr
    %316 = llvm.mlir.constant(0 : index) : i64
    %317 = llvm.mlir.constant(3 : index) : i64
    %318 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb1(%316 : i64)
  ^bb1(%319: i64):  // 2 preds: ^bb0, ^bb5
    %320 = llvm.icmp "slt" %319, %317 : i64
    llvm.cond_br %320, ^bb2, ^bb6
  ^bb2:  // pred: ^bb1
    %321 = llvm.mlir.constant(0 : index) : i64
    %322 = llvm.mlir.constant(3 : index) : i64
    %323 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb3(%321 : i64)
  ^bb3(%324: i64):  // 2 preds: ^bb2, ^bb4
    %325 = llvm.icmp "slt" %324, %322 : i64
    llvm.cond_br %325, ^bb4, ^bb5
  ^bb4:  // pred: ^bb3
    %326 = llvm.extractvalue %162[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %327 = llvm.mlir.constant(3 : index) : i64
    %328 = llvm.mul %319, %327 overflow<nsw, nuw> : i64
    %329 = llvm.add %328, %324 overflow<nsw, nuw> : i64
    %330 = llvm.getelementptr inbounds|nuw %326[%329] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %331 = llvm.load %330 : !llvm.ptr -> f64
    %332 = llvm.extractvalue %145[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %333 = llvm.mlir.constant(3 : index) : i64
    %334 = llvm.mul %319, %333 overflow<nsw, nuw> : i64
    %335 = llvm.add %334, %324 overflow<nsw, nuw> : i64
    %336 = llvm.getelementptr inbounds|nuw %332[%335] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %337 = llvm.load %336 : !llvm.ptr -> f64
    %338 = llvm.fadd %331, %337 : f64
    %339 = llvm.extractvalue %111[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %340 = llvm.mlir.constant(3 : index) : i64
    %341 = llvm.mul %319, %340 overflow<nsw, nuw> : i64
    %342 = llvm.add %341, %324 overflow<nsw, nuw> : i64
    %343 = llvm.getelementptr inbounds|nuw %339[%342] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %338, %343 : f64, !llvm.ptr
    %344 = llvm.add %324, %323 : i64
    llvm.br ^bb3(%344 : i64)
  ^bb5:  // pred: ^bb3
    %345 = llvm.add %319, %318 : i64
    llvm.br ^bb1(%345 : i64)
  ^bb6:  // pred: ^bb1
    %346 = llvm.mlir.constant(0 : index) : i64
    %347 = llvm.mlir.constant(1 : index) : i64
    %348 = llvm.mlir.constant(2 : index) : i64
    %349 = llvm.mlir.constant(0.000000e+00 : f64) : f64
    %350 = llvm.mlir.constant(0 : index) : i64
    %351 = llvm.mlir.constant(3 : index) : i64
    %352 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb7(%350 : i64)
  ^bb7(%353: i64):  // 2 preds: ^bb6, ^bb14
    %354 = llvm.icmp "slt" %353, %351 : i64
    llvm.cond_br %354, ^bb8, ^bb15
  ^bb8:  // pred: ^bb7
    %355 = llvm.mlir.constant(0 : index) : i64
    %356 = llvm.mlir.constant(3 : index) : i64
    %357 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb9(%355 : i64)
  ^bb9(%358: i64):  // 2 preds: ^bb8, ^bb13
    %359 = llvm.icmp "slt" %358, %356 : i64
    llvm.cond_br %359, ^bb10, ^bb14
  ^bb10:  // pred: ^bb9
    %360 = llvm.mlir.constant(1 : index) : i64
    %361 = llvm.mlir.zero : !llvm.ptr
    %362 = llvm.getelementptr %361[%360] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %363 = llvm.ptrtoint %362 : !llvm.ptr to i64
    %364 = llvm.call @malloc(%363) : (i64) -> !llvm.ptr
    %365 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64)>
    %366 = llvm.insertvalue %364, %365[0] : !llvm.struct<(ptr, ptr, i64)> 
    %367 = llvm.insertvalue %364, %366[1] : !llvm.struct<(ptr, ptr, i64)> 
    %368 = llvm.mlir.constant(0 : index) : i64
    %369 = llvm.insertvalue %368, %367[2] : !llvm.struct<(ptr, ptr, i64)> 
    %370 = llvm.extractvalue %369[0] : !llvm.struct<(ptr, ptr, i64)> 
    llvm.call @free(%370) : (!llvm.ptr) -> ()
    %371 = llvm.extractvalue %369[1] : !llvm.struct<(ptr, ptr, i64)> 
    llvm.store %349, %371 : f64, !llvm.ptr
    %372 = llvm.mlir.constant(0 : index) : i64
    %373 = llvm.mlir.constant(3 : index) : i64
    %374 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb11(%372 : i64)
  ^bb11(%375: i64):  // 2 preds: ^bb10, ^bb12
    %376 = llvm.icmp "slt" %375, %373 : i64
    llvm.cond_br %376, ^bb12, ^bb13
  ^bb12:  // pred: ^bb11
    %377 = llvm.extractvalue %162[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %378 = llvm.mlir.constant(3 : index) : i64
    %379 = llvm.mul %353, %378 overflow<nsw, nuw> : i64
    %380 = llvm.add %379, %375 overflow<nsw, nuw> : i64
    %381 = llvm.getelementptr inbounds|nuw %377[%380] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %382 = llvm.load %381 : !llvm.ptr -> f64
    %383 = llvm.extractvalue %145[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %384 = llvm.mlir.constant(3 : index) : i64
    %385 = llvm.mul %375, %384 overflow<nsw, nuw> : i64
    %386 = llvm.add %385, %358 overflow<nsw, nuw> : i64
    %387 = llvm.getelementptr inbounds|nuw %383[%386] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %388 = llvm.load %387 : !llvm.ptr -> f64
    %389 = llvm.fmul %382, %388 : f64
    %390 = llvm.extractvalue %369[1] : !llvm.struct<(ptr, ptr, i64)> 
    %391 = llvm.load %390 : !llvm.ptr -> f64
    %392 = llvm.fadd %391, %389 : f64
    %393 = llvm.extractvalue %369[1] : !llvm.struct<(ptr, ptr, i64)> 
    llvm.store %392, %393 : f64, !llvm.ptr
    %394 = llvm.add %375, %374 : i64
    llvm.br ^bb11(%394 : i64)
  ^bb13:  // pred: ^bb11
    %395 = llvm.extractvalue %369[1] : !llvm.struct<(ptr, ptr, i64)> 
    %396 = llvm.load %395 : !llvm.ptr -> f64
    %397 = llvm.extractvalue %94[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %398 = llvm.mlir.constant(3 : index) : i64
    %399 = llvm.mul %353, %398 overflow<nsw, nuw> : i64
    %400 = llvm.add %399, %358 overflow<nsw, nuw> : i64
    %401 = llvm.getelementptr inbounds|nuw %397[%400] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %396, %401 : f64, !llvm.ptr
    %402 = llvm.add %358, %357 : i64
    llvm.br ^bb9(%402 : i64)
  ^bb14:  // pred: ^bb9
    %403 = llvm.add %353, %352 : i64
    llvm.br ^bb7(%403 : i64)
  ^bb15:  // pred: ^bb7
    %404 = llvm.mlir.constant(0 : index) : i64
    %405 = llvm.mlir.constant(3 : index) : i64
    %406 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb16(%404 : i64)
  ^bb16(%407: i64):  // 2 preds: ^bb15, ^bb20
    %408 = llvm.icmp "slt" %407, %405 : i64
    llvm.cond_br %408, ^bb17, ^bb21
  ^bb17:  // pred: ^bb16
    %409 = llvm.mlir.constant(0 : index) : i64
    %410 = llvm.mlir.constant(3 : index) : i64
    %411 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb18(%409 : i64)
  ^bb18(%412: i64):  // 2 preds: ^bb17, ^bb19
    %413 = llvm.icmp "slt" %412, %410 : i64
    llvm.cond_br %413, ^bb19, ^bb20
  ^bb19:  // pred: ^bb18
    %414 = llvm.extractvalue %162[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %415 = llvm.mlir.constant(3 : index) : i64
    %416 = llvm.mul %407, %415 overflow<nsw, nuw> : i64
    %417 = llvm.add %416, %412 overflow<nsw, nuw> : i64
    %418 = llvm.getelementptr inbounds|nuw %414[%417] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %419 = llvm.load %418 : !llvm.ptr -> f64
    %420 = llvm.extractvalue %145[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %421 = llvm.mlir.constant(3 : index) : i64
    %422 = llvm.mul %407, %421 overflow<nsw, nuw> : i64
    %423 = llvm.add %422, %412 overflow<nsw, nuw> : i64
    %424 = llvm.getelementptr inbounds|nuw %420[%423] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %425 = llvm.load %424 : !llvm.ptr -> f64
    %426 = llvm.fadd %419, %425 : f64
    %427 = llvm.extractvalue %77[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %428 = llvm.mlir.constant(3 : index) : i64
    %429 = llvm.mul %407, %428 overflow<nsw, nuw> : i64
    %430 = llvm.add %429, %412 overflow<nsw, nuw> : i64
    %431 = llvm.getelementptr inbounds|nuw %427[%430] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %426, %431 : f64, !llvm.ptr
    %432 = llvm.add %412, %411 : i64
    llvm.br ^bb18(%432 : i64)
  ^bb20:  // pred: ^bb18
    %433 = llvm.add %407, %406 : i64
    llvm.br ^bb16(%433 : i64)
  ^bb21:  // pred: ^bb16
    %434 = llvm.mlir.addressof @frmt_spec : !llvm.ptr
    %435 = llvm.mlir.constant(0 : index) : i64
    %436 = llvm.getelementptr %434[%435, %435] : (!llvm.ptr, i64, i64) -> !llvm.ptr, !llvm.array<4 x i8>
    %437 = llvm.mlir.addressof @nl : !llvm.ptr
    %438 = llvm.mlir.constant(0 : index) : i64
    %439 = llvm.getelementptr %437[%438, %438] : (!llvm.ptr, i64, i64) -> !llvm.ptr, !llvm.array<2 x i8>
    %440 = llvm.mlir.constant(0 : index) : i64
    %441 = llvm.mlir.constant(3 : index) : i64
    %442 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb22(%440 : i64)
  ^bb22(%443: i64):  // 2 preds: ^bb21, ^bb26
    %444 = llvm.icmp "slt" %443, %441 : i64
    llvm.cond_br %444, ^bb23, ^bb27
  ^bb23:  // pred: ^bb22
    %445 = llvm.mlir.constant(0 : index) : i64
    %446 = llvm.mlir.constant(3 : index) : i64
    %447 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb24(%445 : i64)
  ^bb24(%448: i64):  // 2 preds: ^bb23, ^bb25
    %449 = llvm.icmp "slt" %448, %446 : i64
    llvm.cond_br %449, ^bb25, ^bb26
  ^bb25:  // pred: ^bb24
    %450 = llvm.extractvalue %77[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %451 = llvm.mlir.constant(3 : index) : i64
    %452 = llvm.mul %443, %451 overflow<nsw, nuw> : i64
    %453 = llvm.add %452, %448 overflow<nsw, nuw> : i64
    %454 = llvm.getelementptr inbounds|nuw %450[%453] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %455 = llvm.load %454 : !llvm.ptr -> f64
    %456 = llvm.call @printf(%436, %455) vararg(!llvm.func<i32 (ptr, ...)>) : (!llvm.ptr, f64) -> i32
    %457 = llvm.add %448, %447 : i64
    llvm.br ^bb24(%457 : i64)
  ^bb26:  // pred: ^bb24
    %458 = llvm.call @printf(%439) vararg(!llvm.func<i32 (ptr, ...)>) : (!llvm.ptr) -> i32
    %459 = llvm.add %443, %442 : i64
    llvm.br ^bb22(%459 : i64)
  ^bb27:  // pred: ^bb22
    %460 = llvm.mlir.constant(0 : index) : i64
    %461 = llvm.mlir.constant(3 : index) : i64
    %462 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb28(%460 : i64)
  ^bb28(%463: i64):  // 2 preds: ^bb27, ^bb32
    %464 = llvm.icmp "slt" %463, %461 : i64
    llvm.cond_br %464, ^bb29, ^bb33
  ^bb29:  // pred: ^bb28
    %465 = llvm.mlir.constant(0 : index) : i64
    %466 = llvm.mlir.constant(3 : index) : i64
    %467 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb30(%465 : i64)
  ^bb30(%468: i64):  // 2 preds: ^bb29, ^bb31
    %469 = llvm.icmp "slt" %468, %466 : i64
    llvm.cond_br %469, ^bb31, ^bb32
  ^bb31:  // pred: ^bb30
    %470 = llvm.extractvalue %145[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %471 = llvm.mlir.constant(3 : index) : i64
    %472 = llvm.mul %468, %471 overflow<nsw, nuw> : i64
    %473 = llvm.add %472, %463 overflow<nsw, nuw> : i64
    %474 = llvm.getelementptr inbounds|nuw %470[%473] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %475 = llvm.load %474 : !llvm.ptr -> f64
    %476 = llvm.extractvalue %60[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %477 = llvm.mlir.constant(3 : index) : i64
    %478 = llvm.mul %463, %477 overflow<nsw, nuw> : i64
    %479 = llvm.add %478, %468 overflow<nsw, nuw> : i64
    %480 = llvm.getelementptr inbounds|nuw %476[%479] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %475, %480 : f64, !llvm.ptr
    %481 = llvm.add %468, %467 : i64
    llvm.br ^bb30(%481 : i64)
  ^bb32:  // pred: ^bb30
    %482 = llvm.add %463, %462 : i64
    llvm.br ^bb28(%482 : i64)
  ^bb33:  // pred: ^bb28
    %483 = llvm.mlir.constant(0 : index) : i64
    %484 = llvm.mlir.constant(3 : index) : i64
    %485 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb34(%483 : i64)
  ^bb34(%486: i64):  // 2 preds: ^bb33, ^bb38
    %487 = llvm.icmp "slt" %486, %484 : i64
    llvm.cond_br %487, ^bb35, ^bb39
  ^bb35:  // pred: ^bb34
    %488 = llvm.mlir.constant(0 : index) : i64
    %489 = llvm.mlir.constant(3 : index) : i64
    %490 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb36(%488 : i64)
  ^bb36(%491: i64):  // 2 preds: ^bb35, ^bb37
    %492 = llvm.icmp "slt" %491, %489 : i64
    llvm.cond_br %492, ^bb37, ^bb38
  ^bb37:  // pred: ^bb36
    %493 = llvm.extractvalue %60[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %494 = llvm.mlir.constant(3 : index) : i64
    %495 = llvm.mul %491, %494 overflow<nsw, nuw> : i64
    %496 = llvm.add %495, %486 overflow<nsw, nuw> : i64
    %497 = llvm.getelementptr inbounds|nuw %493[%496] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %498 = llvm.load %497 : !llvm.ptr -> f64
    %499 = llvm.extractvalue %43[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %500 = llvm.mlir.constant(3 : index) : i64
    %501 = llvm.mul %486, %500 overflow<nsw, nuw> : i64
    %502 = llvm.add %501, %491 overflow<nsw, nuw> : i64
    %503 = llvm.getelementptr inbounds|nuw %499[%502] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %498, %503 : f64, !llvm.ptr
    %504 = llvm.add %491, %490 : i64
    llvm.br ^bb36(%504 : i64)
  ^bb38:  // pred: ^bb36
    %505 = llvm.add %486, %485 : i64
    llvm.br ^bb34(%505 : i64)
  ^bb39:  // pred: ^bb34
    %506 = llvm.mlir.constant(0 : index) : i64
    %507 = llvm.mlir.constant(1 : index) : i64
    %508 = llvm.mlir.constant(2 : index) : i64
    %509 = llvm.mlir.constant(0.000000e+00 : f64) : f64
    %510 = llvm.mlir.constant(0 : index) : i64
    %511 = llvm.mlir.constant(3 : index) : i64
    %512 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb40(%510 : i64)
  ^bb40(%513: i64):  // 2 preds: ^bb39, ^bb47
    %514 = llvm.icmp "slt" %513, %511 : i64
    llvm.cond_br %514, ^bb41, ^bb48
  ^bb41:  // pred: ^bb40
    %515 = llvm.mlir.constant(0 : index) : i64
    %516 = llvm.mlir.constant(3 : index) : i64
    %517 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb42(%515 : i64)
  ^bb42(%518: i64):  // 2 preds: ^bb41, ^bb46
    %519 = llvm.icmp "slt" %518, %516 : i64
    llvm.cond_br %519, ^bb43, ^bb47
  ^bb43:  // pred: ^bb42
    %520 = llvm.mlir.constant(1 : index) : i64
    %521 = llvm.mlir.zero : !llvm.ptr
    %522 = llvm.getelementptr %521[%520] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %523 = llvm.ptrtoint %522 : !llvm.ptr to i64
    %524 = llvm.call @malloc(%523) : (i64) -> !llvm.ptr
    %525 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64)>
    %526 = llvm.insertvalue %524, %525[0] : !llvm.struct<(ptr, ptr, i64)> 
    %527 = llvm.insertvalue %524, %526[1] : !llvm.struct<(ptr, ptr, i64)> 
    %528 = llvm.mlir.constant(0 : index) : i64
    %529 = llvm.insertvalue %528, %527[2] : !llvm.struct<(ptr, ptr, i64)> 
    %530 = llvm.extractvalue %529[0] : !llvm.struct<(ptr, ptr, i64)> 
    llvm.call @free(%530) : (!llvm.ptr) -> ()
    %531 = llvm.extractvalue %529[1] : !llvm.struct<(ptr, ptr, i64)> 
    llvm.store %509, %531 : f64, !llvm.ptr
    %532 = llvm.mlir.constant(0 : index) : i64
    %533 = llvm.mlir.constant(3 : index) : i64
    %534 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb44(%532 : i64)
  ^bb44(%535: i64):  // 2 preds: ^bb43, ^bb45
    %536 = llvm.icmp "slt" %535, %533 : i64
    llvm.cond_br %536, ^bb45, ^bb46
  ^bb45:  // pred: ^bb44
    %537 = llvm.extractvalue %162[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %538 = llvm.mlir.constant(3 : index) : i64
    %539 = llvm.mul %513, %538 overflow<nsw, nuw> : i64
    %540 = llvm.add %539, %535 overflow<nsw, nuw> : i64
    %541 = llvm.getelementptr inbounds|nuw %537[%540] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %542 = llvm.load %541 : !llvm.ptr -> f64
    %543 = llvm.extractvalue %43[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %544 = llvm.mlir.constant(3 : index) : i64
    %545 = llvm.mul %535, %544 overflow<nsw, nuw> : i64
    %546 = llvm.add %545, %518 overflow<nsw, nuw> : i64
    %547 = llvm.getelementptr inbounds|nuw %543[%546] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %548 = llvm.load %547 : !llvm.ptr -> f64
    %549 = llvm.fmul %542, %548 : f64
    %550 = llvm.extractvalue %529[1] : !llvm.struct<(ptr, ptr, i64)> 
    %551 = llvm.load %550 : !llvm.ptr -> f64
    %552 = llvm.fadd %551, %549 : f64
    %553 = llvm.extractvalue %529[1] : !llvm.struct<(ptr, ptr, i64)> 
    llvm.store %552, %553 : f64, !llvm.ptr
    %554 = llvm.add %535, %534 : i64
    llvm.br ^bb44(%554 : i64)
  ^bb46:  // pred: ^bb44
    %555 = llvm.extractvalue %529[1] : !llvm.struct<(ptr, ptr, i64)> 
    %556 = llvm.load %555 : !llvm.ptr -> f64
    %557 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %558 = llvm.mlir.constant(3 : index) : i64
    %559 = llvm.mul %513, %558 overflow<nsw, nuw> : i64
    %560 = llvm.add %559, %518 overflow<nsw, nuw> : i64
    %561 = llvm.getelementptr inbounds|nuw %557[%560] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    llvm.store %556, %561 : f64, !llvm.ptr
    %562 = llvm.add %518, %517 : i64
    llvm.br ^bb42(%562 : i64)
  ^bb47:  // pred: ^bb42
    %563 = llvm.add %513, %512 : i64
    llvm.br ^bb40(%563 : i64)
  ^bb48:  // pred: ^bb40
    %564 = llvm.mlir.addressof @frmt_spec : !llvm.ptr
    %565 = llvm.mlir.constant(0 : index) : i64
    %566 = llvm.getelementptr %564[%565, %565] : (!llvm.ptr, i64, i64) -> !llvm.ptr, !llvm.array<4 x i8>
    %567 = llvm.mlir.addressof @nl : !llvm.ptr
    %568 = llvm.mlir.constant(0 : index) : i64
    %569 = llvm.getelementptr %567[%568, %568] : (!llvm.ptr, i64, i64) -> !llvm.ptr, !llvm.array<2 x i8>
    %570 = llvm.mlir.constant(0 : index) : i64
    %571 = llvm.mlir.constant(3 : index) : i64
    %572 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb49(%570 : i64)
  ^bb49(%573: i64):  // 2 preds: ^bb48, ^bb53
    %574 = llvm.icmp "slt" %573, %571 : i64
    llvm.cond_br %574, ^bb50, ^bb54
  ^bb50:  // pred: ^bb49
    %575 = llvm.mlir.constant(0 : index) : i64
    %576 = llvm.mlir.constant(3 : index) : i64
    %577 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb51(%575 : i64)
  ^bb51(%578: i64):  // 2 preds: ^bb50, ^bb52
    %579 = llvm.icmp "slt" %578, %576 : i64
    llvm.cond_br %579, ^bb52, ^bb53
  ^bb52:  // pred: ^bb51
    %580 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %581 = llvm.mlir.constant(3 : index) : i64
    %582 = llvm.mul %573, %581 overflow<nsw, nuw> : i64
    %583 = llvm.add %582, %578 overflow<nsw, nuw> : i64
    %584 = llvm.getelementptr inbounds|nuw %580[%583] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %585 = llvm.load %584 : !llvm.ptr -> f64
    %586 = llvm.call @printf(%566, %585) vararg(!llvm.func<i32 (ptr, ...)>) : (!llvm.ptr, f64) -> i32
    %587 = llvm.add %578, %577 : i64
    llvm.br ^bb51(%587 : i64)
  ^bb53:  // pred: ^bb51
    %588 = llvm.call @printf(%569) vararg(!llvm.func<i32 (ptr, ...)>) : (!llvm.ptr) -> i32
    %589 = llvm.add %573, %572 : i64
    llvm.br ^bb49(%589 : i64)
  ^bb54:  // pred: ^bb49
    %590 = llvm.mlir.constant(0.000000e+00 : f64) : f64
    %591 = llvm.extractvalue %9[1] : !llvm.struct<(ptr, ptr, i64)> 
    llvm.store %590, %591 : f64, !llvm.ptr
    %592 = llvm.mlir.constant(0 : index) : i64
    %593 = llvm.mlir.constant(3 : index) : i64
    %594 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb55(%592 : i64)
  ^bb55(%595: i64):  // 2 preds: ^bb54, ^bb59
    %596 = llvm.icmp "slt" %595, %593 : i64
    llvm.cond_br %596, ^bb56, ^bb60
  ^bb56:  // pred: ^bb55
    %597 = llvm.mlir.constant(0 : index) : i64
    %598 = llvm.mlir.constant(3 : index) : i64
    %599 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb57(%597 : i64)
  ^bb57(%600: i64):  // 2 preds: ^bb56, ^bb58
    %601 = llvm.icmp "slt" %600, %598 : i64
    llvm.cond_br %601, ^bb58, ^bb59
  ^bb58:  // pred: ^bb57
    %602 = llvm.extractvalue %162[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %603 = llvm.mlir.constant(3 : index) : i64
    %604 = llvm.mul %595, %603 overflow<nsw, nuw> : i64
    %605 = llvm.add %604, %600 overflow<nsw, nuw> : i64
    %606 = llvm.getelementptr inbounds|nuw %602[%605] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %607 = llvm.load %606 : !llvm.ptr -> f64
    %608 = llvm.extractvalue %145[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %609 = llvm.mlir.constant(3 : index) : i64
    %610 = llvm.mul %595, %609 overflow<nsw, nuw> : i64
    %611 = llvm.add %610, %600 overflow<nsw, nuw> : i64
    %612 = llvm.getelementptr inbounds|nuw %608[%611] : (!llvm.ptr, i64) -> !llvm.ptr, f64
    %613 = llvm.load %612 : !llvm.ptr -> f64
    %614 = llvm.fmul %607, %613 : f64
    %615 = llvm.extractvalue %9[1] : !llvm.struct<(ptr, ptr, i64)> 
    %616 = llvm.load %615 : !llvm.ptr -> f64
    %617 = llvm.fadd %616, %614 : f64
    %618 = llvm.extractvalue %9[1] : !llvm.struct<(ptr, ptr, i64)> 
    llvm.store %617, %618 : f64, !llvm.ptr
    %619 = llvm.add %600, %599 : i64
    llvm.br ^bb57(%619 : i64)
  ^bb59:  // pred: ^bb57
    %620 = llvm.add %595, %594 : i64
    llvm.br ^bb55(%620 : i64)
  ^bb60:  // pred: ^bb55
    %621 = llvm.mlir.addressof @frmt_spec : !llvm.ptr
    %622 = llvm.mlir.constant(0 : index) : i64
    %623 = llvm.getelementptr %621[%622, %622] : (!llvm.ptr, i64, i64) -> !llvm.ptr, !llvm.array<4 x i8>
    %624 = llvm.mlir.addressof @nl : !llvm.ptr
    %625 = llvm.mlir.constant(0 : index) : i64
    %626 = llvm.getelementptr %624[%625, %625] : (!llvm.ptr, i64, i64) -> !llvm.ptr, !llvm.array<2 x i8>
    %627 = llvm.extractvalue %9[1] : !llvm.struct<(ptr, ptr, i64)> 
    %628 = llvm.load %627 : !llvm.ptr -> f64
    %629 = llvm.call @printf(%623, %628) vararg(!llvm.func<i32 (ptr, ...)>) : (!llvm.ptr, f64) -> i32
    %630 = llvm.extractvalue %162[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    llvm.call @free(%630) : (!llvm.ptr) -> ()
    %631 = llvm.extractvalue %145[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    llvm.call @free(%631) : (!llvm.ptr) -> ()
    %632 = llvm.extractvalue %128[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    llvm.call @free(%632) : (!llvm.ptr) -> ()
    %633 = llvm.extractvalue %111[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    llvm.call @free(%633) : (!llvm.ptr) -> ()
    %634 = llvm.extractvalue %94[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    llvm.call @free(%634) : (!llvm.ptr) -> ()
    %635 = llvm.extractvalue %77[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    llvm.call @free(%635) : (!llvm.ptr) -> ()
    %636 = llvm.extractvalue %60[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    llvm.call @free(%636) : (!llvm.ptr) -> ()
    %637 = llvm.extractvalue %43[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    llvm.call @free(%637) : (!llvm.ptr) -> ()
    %638 = llvm.extractvalue %26[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    llvm.call @free(%638) : (!llvm.ptr) -> ()
    %639 = llvm.extractvalue %9[0] : !llvm.struct<(ptr, ptr, i64)> 
    llvm.call @free(%639) : (!llvm.ptr) -> ()
    llvm.return
  }
}

