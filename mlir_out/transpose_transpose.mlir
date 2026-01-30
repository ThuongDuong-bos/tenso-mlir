module {
  func.func @test(%arg0: tensor<2x2xf64>) -> tensor<2x2xf64> {
    %0 = "tenso.transpose"(%arg0) : (tensor<2x2xf64>) -> tensor<2x2xf64>
    %1 = "tenso.transpose"(%0) : (tensor<2x2xf64>) -> tensor<2x2xf64>
    func.return %1 : tensor<2x2xf64>
  }
}
