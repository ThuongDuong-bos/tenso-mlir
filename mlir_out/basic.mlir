%a = "tenso.constant"()
  {value = dense<[[1.0, 2.0], [3.0, 4.0]]> : tensor<2x2xf64>}
  : () -> tensor<2x2xf64>

%b = "tenso.constant"()
  {value = dense<[[5.0, 6.0], [7.0, 8.0]]> : tensor<2x2xf64>}
  : () -> tensor<2x2xf64>

%c = "tenso.mul"(%a, %b)
  : (tensor<2x2xf64>, tensor<2x2xf64>) -> tensor<2x2xf64>

%d = "tenso.dot"(%a, %b)
  : (tensor<2x2xf64>, tensor<2x2xf64>) -> tensor<2x2xf64>

"tenso.print"(%c) : (tensor<2x2xf64>) -> ()
"tenso.print"(%d) : (tensor<2x2xf64>) -> ()
