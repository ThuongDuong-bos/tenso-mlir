module {
  func.func @main() {
    %0 = "tenso.constant"() {value = dense<[[1.000000e+00, 2.000000e+00, 3.000000e+00], [4.000000e+00, 5.000000e+00, 6.000000e+00], [7.000000e+00, 8.000000e+00, 9.000000e+00]]> : tensor<3x3xf64>} : () -> tensor<3x3xf64>
    %1 = "tenso.constant"() {value = dense<1.000000e+00> : tensor<3x3xf64>} : () -> tensor<3x3xf64>
    %2 = "tenso.constant"() {value = dense<0.000000e+00> : tensor<2x3xf64>} : () -> tensor<2x3xf64>
    %3 = "tenso.add"(%0, %1) : (tensor<3x3xf64>, tensor<3x3xf64>) -> tensor<?x?xf64>
    %4 = "tenso.mul"(%0, %1) : (tensor<3x3xf64>, tensor<3x3xf64>) -> tensor<?x?xf64>
    %5 = "tenso.add"(%0, %1) : (tensor<3x3xf64>, tensor<3x3xf64>) -> tensor<?x?xf64>
    "tenso.print"(%5) : (tensor<?x?xf64>) -> ()
    %6 = "tenso.transpose"(%1) : (tensor<3x3xf64>) -> tensor<?x?xf64>
    %7 = "tenso.transpose"(%6) : (tensor<?x?xf64>) -> tensor<?x?xf64>
    %8 = "tenso.mul"(%0, %7) : (tensor<3x3xf64>, tensor<?x?xf64>) -> tensor<?x?xf64>
    "tenso.print"(%8) : (tensor<?x?xf64>) -> ()
    %9 = "tenso.dot"(%0, %1) : (tensor<3x3xf64>, tensor<3x3xf64>) -> tensor<?x?xf64>
    "tenso.print"(%9) : (tensor<?x?xf64>) -> ()
    %10 = "tenso.add"(%0, %1) : (tensor<3x3xf64>, tensor<3x3xf64>) -> tensor<?x?xf64>
    return
  }
}

