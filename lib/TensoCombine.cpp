#include "mlir/IR/MLIRContext.h"
#include "mlir/IR/PatternMatch.h"
#include "mlir/IR/Value.h"

#include "tenso/Dialect.h"

using namespace mlir;

namespace tenso {
namespace {

/// Fold: tenso.transpose(tenso.transpose(x)) -> x
struct SimplifyRedundantTranspose : public OpRewritePattern<TransposeOp> {
  using OpRewritePattern::OpRewritePattern;

  LogicalResult matchAndRewrite(TransposeOp op,
                                PatternRewriter &rewriter) const override {
    // operand of the current transpose
    Value in = op.getInput(); // requires ODS operand name: $input
    auto prev = in.getDefiningOp<TransposeOp>();
    if (!prev)
      return failure();

    // Replace the outer transpose with the original input of the inner transpose
    rewriter.replaceOp(op, prev.getInput());
    return success();
  }
};

} // namespace

// Hook into MLIR's canonicalizer
void TransposeOp::getCanonicalizationPatterns(RewritePatternSet &results,
                                              MLIRContext *context) {
  results.add<SimplifyRedundantTranspose>(context);
}

} // namespace tenso
