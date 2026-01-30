module {
  func.func @main() {
    %alloc = memref.alloc() : memref<f64>
    %alloc_0 = memref.alloc() : memref<3x3xf64>
    %alloc_1 = memref.alloc() : memref<3x3xf64>
    %alloc_2 = memref.alloc() : memref<3x3xf64>
    %alloc_3 = memref.alloc() : memref<3x3xf64>
    %alloc_4 = memref.alloc() : memref<3x3xf64>
    %alloc_5 = memref.alloc() : memref<3x3xf64>
    %alloc_6 = memref.alloc() : memref<2x3xf64>
    %alloc_7 = memref.alloc() : memref<3x3xf64>
    %alloc_8 = memref.alloc() : memref<3x3xf64>
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    %c2 = arith.constant 2 : index
    %cst = arith.constant 1.000000e+00 : f64
    affine.store %cst, %alloc_8[%c0, %c0] : memref<3x3xf64>
    %cst_9 = arith.constant 2.000000e+00 : f64
    affine.store %cst_9, %alloc_8[%c0, %c1] : memref<3x3xf64>
    %cst_10 = arith.constant 3.000000e+00 : f64
    affine.store %cst_10, %alloc_8[%c0, %c2] : memref<3x3xf64>
    %cst_11 = arith.constant 4.000000e+00 : f64
    affine.store %cst_11, %alloc_8[%c1, %c0] : memref<3x3xf64>
    %cst_12 = arith.constant 5.000000e+00 : f64
    affine.store %cst_12, %alloc_8[%c1, %c1] : memref<3x3xf64>
    %cst_13 = arith.constant 6.000000e+00 : f64
    affine.store %cst_13, %alloc_8[%c1, %c2] : memref<3x3xf64>
    %cst_14 = arith.constant 7.000000e+00 : f64
    affine.store %cst_14, %alloc_8[%c2, %c0] : memref<3x3xf64>
    %cst_15 = arith.constant 8.000000e+00 : f64
    affine.store %cst_15, %alloc_8[%c2, %c1] : memref<3x3xf64>
    %cst_16 = arith.constant 9.000000e+00 : f64
    affine.store %cst_16, %alloc_8[%c2, %c2] : memref<3x3xf64>
    %c0_17 = arith.constant 0 : index
    %c1_18 = arith.constant 1 : index
    %c2_19 = arith.constant 2 : index
    %cst_20 = arith.constant 1.000000e+00 : f64
    affine.store %cst_20, %alloc_7[%c0_17, %c0_17] : memref<3x3xf64>
    %cst_21 = arith.constant 1.000000e+00 : f64
    affine.store %cst_21, %alloc_7[%c0_17, %c1_18] : memref<3x3xf64>
    %cst_22 = arith.constant 1.000000e+00 : f64
    affine.store %cst_22, %alloc_7[%c0_17, %c2_19] : memref<3x3xf64>
    %cst_23 = arith.constant 1.000000e+00 : f64
    affine.store %cst_23, %alloc_7[%c1_18, %c0_17] : memref<3x3xf64>
    %cst_24 = arith.constant 1.000000e+00 : f64
    affine.store %cst_24, %alloc_7[%c1_18, %c1_18] : memref<3x3xf64>
    %cst_25 = arith.constant 1.000000e+00 : f64
    affine.store %cst_25, %alloc_7[%c1_18, %c2_19] : memref<3x3xf64>
    %cst_26 = arith.constant 1.000000e+00 : f64
    affine.store %cst_26, %alloc_7[%c2_19, %c0_17] : memref<3x3xf64>
    %cst_27 = arith.constant 1.000000e+00 : f64
    affine.store %cst_27, %alloc_7[%c2_19, %c1_18] : memref<3x3xf64>
    %cst_28 = arith.constant 1.000000e+00 : f64
    affine.store %cst_28, %alloc_7[%c2_19, %c2_19] : memref<3x3xf64>
    %c0_29 = arith.constant 0 : index
    %c1_30 = arith.constant 1 : index
    %c2_31 = arith.constant 2 : index
    %cst_32 = arith.constant 0.000000e+00 : f64
    affine.store %cst_32, %alloc_6[%c0_29, %c0_29] : memref<2x3xf64>
    %cst_33 = arith.constant 0.000000e+00 : f64
    affine.store %cst_33, %alloc_6[%c0_29, %c1_30] : memref<2x3xf64>
    %cst_34 = arith.constant 0.000000e+00 : f64
    affine.store %cst_34, %alloc_6[%c0_29, %c2_31] : memref<2x3xf64>
    %cst_35 = arith.constant 0.000000e+00 : f64
    affine.store %cst_35, %alloc_6[%c1_30, %c0_29] : memref<2x3xf64>
    %cst_36 = arith.constant 0.000000e+00 : f64
    affine.store %cst_36, %alloc_6[%c1_30, %c1_30] : memref<2x3xf64>
    %cst_37 = arith.constant 0.000000e+00 : f64
    affine.store %cst_37, %alloc_6[%c1_30, %c2_31] : memref<2x3xf64>
    affine.for %arg0 = 0 to 3 {
      affine.for %arg1 = 0 to 3 {
        %0 = affine.load %alloc_8[%arg0, %arg1] : memref<3x3xf64>
        %1 = affine.load %alloc_7[%arg0, %arg1] : memref<3x3xf64>
        %2 = arith.addf %0, %1 : f64
        affine.store %2, %alloc_5[%arg0, %arg1] : memref<3x3xf64>
      }
    }
    %c0_38 = arith.constant 0 : index
    %c1_39 = arith.constant 1 : index
    %c2_40 = arith.constant 2 : index
    %cst_41 = arith.constant 0.000000e+00 : f64
    affine.for %arg0 = 0 to 3 {
      affine.for %arg1 = 0 to 3 {
        %alloc_47 = memref.alloc() : memref<f64>
        memref.dealloc %alloc_47 : memref<f64>
        affine.store %cst_41, %alloc_47[] : memref<f64>
        affine.for %arg2 = 0 to 3 {
          %1 = affine.load %alloc_8[%arg0, %arg2] : memref<3x3xf64>
          %2 = affine.load %alloc_7[%arg2, %arg1] : memref<3x3xf64>
          %3 = arith.mulf %1, %2 : f64
          %4 = affine.load %alloc_47[] : memref<f64>
          %5 = arith.addf %4, %3 : f64
          affine.store %5, %alloc_47[] : memref<f64>
        }
        %0 = affine.load %alloc_47[] : memref<f64>
        affine.store %0, %alloc_4[%arg0, %arg1] : memref<3x3xf64>
      }
    }
    affine.for %arg0 = 0 to 3 {
      affine.for %arg1 = 0 to 3 {
        %0 = affine.load %alloc_8[%arg0, %arg1] : memref<3x3xf64>
        %1 = affine.load %alloc_7[%arg0, %arg1] : memref<3x3xf64>
        %2 = arith.addf %0, %1 : f64
        affine.store %2, %alloc_3[%arg0, %arg1] : memref<3x3xf64>
      }
    }
    "tenso.print"(%alloc_3) : (memref<3x3xf64>) -> ()
    affine.for %arg0 = 0 to 3 {
      affine.for %arg1 = 0 to 3 {
        %0 = affine.load %alloc_7[%arg1, %arg0] : memref<3x3xf64>
        affine.store %0, %alloc_2[%arg0, %arg1] : memref<3x3xf64>
      }
    }
    affine.for %arg0 = 0 to 3 {
      affine.for %arg1 = 0 to 3 {
        %0 = affine.load %alloc_2[%arg1, %arg0] : memref<3x3xf64>
        affine.store %0, %alloc_1[%arg0, %arg1] : memref<3x3xf64>
      }
    }
    %c0_42 = arith.constant 0 : index
    %c1_43 = arith.constant 1 : index
    %c2_44 = arith.constant 2 : index
    %cst_45 = arith.constant 0.000000e+00 : f64
    affine.for %arg0 = 0 to 3 {
      affine.for %arg1 = 0 to 3 {
        %alloc_47 = memref.alloc() : memref<f64>
        memref.dealloc %alloc_47 : memref<f64>
        affine.store %cst_45, %alloc_47[] : memref<f64>
        affine.for %arg2 = 0 to 3 {
          %1 = affine.load %alloc_8[%arg0, %arg2] : memref<3x3xf64>
          %2 = affine.load %alloc_1[%arg2, %arg1] : memref<3x3xf64>
          %3 = arith.mulf %1, %2 : f64
          %4 = affine.load %alloc_47[] : memref<f64>
          %5 = arith.addf %4, %3 : f64
          affine.store %5, %alloc_47[] : memref<f64>
        }
        %0 = affine.load %alloc_47[] : memref<f64>
        affine.store %0, %alloc_0[%arg0, %arg1] : memref<3x3xf64>
      }
    }
    "tenso.print"(%alloc_0) : (memref<3x3xf64>) -> ()
    %cst_46 = arith.constant 0.000000e+00 : f64
    affine.store %cst_46, %alloc[] : memref<f64>
    affine.for %arg0 = 0 to 3 {
      affine.for %arg1 = 0 to 3 {
        %0 = affine.load %alloc_8[%arg0, %arg1] : memref<3x3xf64>
        %1 = affine.load %alloc_7[%arg0, %arg1] : memref<3x3xf64>
        %2 = arith.mulf %0, %1 : f64
        %3 = affine.load %alloc[] : memref<f64>
        %4 = arith.addf %3, %2 : f64
        affine.store %4, %alloc[] : memref<f64>
      }
    }
    "tenso.print"(%alloc) : (memref<f64>) -> ()
    memref.dealloc %alloc_8 : memref<3x3xf64>
    memref.dealloc %alloc_7 : memref<3x3xf64>
    memref.dealloc %alloc_6 : memref<2x3xf64>
    memref.dealloc %alloc_5 : memref<3x3xf64>
    memref.dealloc %alloc_4 : memref<3x3xf64>
    memref.dealloc %alloc_3 : memref<3x3xf64>
    memref.dealloc %alloc_2 : memref<3x3xf64>
    memref.dealloc %alloc_1 : memref<3x3xf64>
    memref.dealloc %alloc_0 : memref<3x3xf64>
    memref.dealloc %alloc : memref<f64>
    return
  }
}

