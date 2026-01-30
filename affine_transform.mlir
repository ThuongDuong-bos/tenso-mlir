module {
  func.func @main() {
    %cst = arith.constant 0.000000e+00 : f64
    %cst_0 = arith.constant 9.000000e+00 : f64
    %cst_1 = arith.constant 8.000000e+00 : f64
    %cst_2 = arith.constant 7.000000e+00 : f64
    %cst_3 = arith.constant 6.000000e+00 : f64
    %cst_4 = arith.constant 5.000000e+00 : f64
    %cst_5 = arith.constant 4.000000e+00 : f64
    %cst_6 = arith.constant 3.000000e+00 : f64
    %cst_7 = arith.constant 2.000000e+00 : f64
    %cst_8 = arith.constant 1.000000e+00 : f64
    %alloc = memref.alloc() : memref<f64>
    %alloc_9 = memref.alloc() : memref<3x3xf64>
    %alloc_10 = memref.alloc() : memref<3x3xf64>
    %alloc_11 = memref.alloc() : memref<3x3xf64>
    %alloc_12 = memref.alloc() : memref<3x3xf64>
    %alloc_13 = memref.alloc() : memref<3x3xf64>
    %alloc_14 = memref.alloc() : memref<2x3xf64>
    %alloc_15 = memref.alloc() : memref<3x3xf64>
    %alloc_16 = memref.alloc() : memref<3x3xf64>
    affine.store %cst_8, %alloc_16[0, 0] : memref<3x3xf64>
    affine.store %cst_7, %alloc_16[0, 1] : memref<3x3xf64>
    affine.store %cst_6, %alloc_16[0, 2] : memref<3x3xf64>
    affine.store %cst_5, %alloc_16[1, 0] : memref<3x3xf64>
    affine.store %cst_4, %alloc_16[1, 1] : memref<3x3xf64>
    affine.store %cst_3, %alloc_16[1, 2] : memref<3x3xf64>
    affine.store %cst_2, %alloc_16[2, 0] : memref<3x3xf64>
    affine.store %cst_1, %alloc_16[2, 1] : memref<3x3xf64>
    affine.store %cst_0, %alloc_16[2, 2] : memref<3x3xf64>
    affine.store %cst_8, %alloc_15[0, 0] : memref<3x3xf64>
    affine.store %cst_8, %alloc_15[0, 1] : memref<3x3xf64>
    affine.store %cst_8, %alloc_15[0, 2] : memref<3x3xf64>
    affine.store %cst_8, %alloc_15[1, 0] : memref<3x3xf64>
    affine.store %cst_8, %alloc_15[1, 1] : memref<3x3xf64>
    affine.store %cst_8, %alloc_15[1, 2] : memref<3x3xf64>
    affine.store %cst_8, %alloc_15[2, 0] : memref<3x3xf64>
    affine.store %cst_8, %alloc_15[2, 1] : memref<3x3xf64>
    affine.store %cst_8, %alloc_15[2, 2] : memref<3x3xf64>
    affine.store %cst, %alloc_14[0, 0] : memref<2x3xf64>
    affine.store %cst, %alloc_14[0, 1] : memref<2x3xf64>
    affine.store %cst, %alloc_14[0, 2] : memref<2x3xf64>
    affine.store %cst, %alloc_14[1, 0] : memref<2x3xf64>
    affine.store %cst, %alloc_14[1, 1] : memref<2x3xf64>
    affine.store %cst, %alloc_14[1, 2] : memref<2x3xf64>
    affine.for %arg0 = 0 to 3 {
      affine.for %arg1 = 0 to 3 {
        %alloc_17 = memref.alloc() : memref<f64>
        memref.dealloc %alloc_17 : memref<f64>
        affine.store %cst, %alloc_17[] : memref<f64>
        affine.for %arg2 = 0 to 3 {
          %1 = affine.load %alloc_16[%arg2, %arg1] : memref<3x3xf64>
          %2 = affine.load %alloc_15[%arg2, %arg1] : memref<3x3xf64>
          %3 = arith.addf %1, %2 : f64
          affine.store %3, %alloc_13[%arg2, %arg1] : memref<3x3xf64>
          affine.store %3, %alloc_11[%arg2, %arg1] : memref<3x3xf64>
          %4 = affine.load %alloc_16[%arg0, %arg2] : memref<3x3xf64>
          %5 = arith.mulf %4, %2 : f64
          %6 = affine.load %alloc_17[] : memref<f64>
          %7 = arith.addf %6, %5 : f64
          affine.store %7, %alloc_17[] : memref<f64>
          affine.store %2, %alloc_10[%arg1, %arg2] : memref<3x3xf64>
        }
        %0 = affine.load %alloc_17[] : memref<f64>
        affine.store %0, %alloc_12[%arg0, %arg1] : memref<3x3xf64>
      }
    }
    "tenso.print"(%alloc_11) : (memref<3x3xf64>) -> ()
    affine.for %arg0 = 0 to 3 {
      affine.for %arg1 = 0 to 3 {
        %alloc_17 = memref.alloc() : memref<f64>
        memref.dealloc %alloc_17 : memref<f64>
        affine.store %cst, %alloc_17[] : memref<f64>
        affine.for %arg2 = 0 to 3 {
          %1 = affine.load %alloc_10[%arg1, %arg2] : memref<3x3xf64>
          %2 = affine.load %alloc_16[%arg0, %arg2] : memref<3x3xf64>
          %3 = arith.mulf %2, %1 : f64
          %4 = affine.load %alloc_17[] : memref<f64>
          %5 = arith.addf %4, %3 : f64
          affine.store %5, %alloc_17[] : memref<f64>
        }
        %0 = affine.load %alloc_17[] : memref<f64>
        affine.store %0, %alloc_9[%arg0, %arg1] : memref<3x3xf64>
      }
    }
    "tenso.print"(%alloc_9) : (memref<3x3xf64>) -> ()
    affine.store %cst, %alloc[] : memref<f64>
    affine.for %arg0 = 0 to 3 {
      affine.for %arg1 = 0 to 3 {
        %0 = affine.load %alloc_16[%arg0, %arg1] : memref<3x3xf64>
        %1 = affine.load %alloc_15[%arg0, %arg1] : memref<3x3xf64>
        %2 = arith.mulf %0, %1 : f64
        %3 = affine.load %alloc[] : memref<f64>
        %4 = arith.addf %3, %2 : f64
        affine.store %4, %alloc[] : memref<f64>
      }
    }
    "tenso.print"(%alloc) : (memref<f64>) -> ()
    memref.dealloc %alloc_16 : memref<3x3xf64>
    memref.dealloc %alloc_15 : memref<3x3xf64>
    memref.dealloc %alloc_14 : memref<2x3xf64>
    memref.dealloc %alloc_13 : memref<3x3xf64>
    memref.dealloc %alloc_12 : memref<3x3xf64>
    memref.dealloc %alloc_11 : memref<3x3xf64>
    memref.dealloc %alloc_10 : memref<3x3xf64>
    memref.dealloc %alloc_9 : memref<3x3xf64>
    memref.dealloc %alloc : memref<f64>
    return
  }
}

