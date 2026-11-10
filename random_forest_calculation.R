library(vcfR) # version 1.15.0
library(caret) # version 7.0-1
library(randomForest) # version 4.7-1.2

set.seed(12345)

#------------------------------------------------------------------
# Read VCF
#------------------------------------------------------------------

vcf <- read.vcfR("/path/to/vcf_with_TE.vcf.gz")

gt  <- extract.gt(vcf)
fix <- getFIX(vcf)

# Focal TE used as response variable
te_row <- which(fix[, "ID"] == "TE")

# All remaining markers used as predictors
snp_rows <- setdiff(seq_len(nrow(gt)), te_row)

#------------------------------------------------------------------
# Convert genotypes to dosage
#------------------------------------------------------------------

gt[gt == "0/0"] <- 0
gt[gt == "0/1"] <- 1
gt[gt == "1/1"] <- 2

storage.mode(gt) <- "numeric"

#------------------------------------------------------------------
# Response and predictor matrices
#------------------------------------------------------------------

y <- gt[te_row, ]              # TE genotype
X <- t(gt[snp_rows, ])         # samples x SNPs

# Remove markers with >20% missing data
na_percent <- 100 * colMeans(is.na(X))
keep <- na_percent <= 20
X <- X[, keep, drop = FALSE]

# Stratified 10-fold CV
folds <- createFolds(y, k = 10)

#------------------------------------------------------------------
# Cross-validation
#------------------------------------------------------------------

obs_all  <- c()
pred_all <- c()
acc      <- numeric(length(folds))

for (i in seq_along(folds)) {

  test  <- folds[[i]]
  train <- setdiff(seq_len(nrow(X)), test)

  X_train <- X[train, , drop = FALSE]
  X_test  <- X[test,  , drop = FALSE]

  # Impute missing values using training-set mode only
  for (j in seq_len(ncol(X_train))) {

    mode_geno <- as.numeric(
      names(which.max(table(X_train[, j], useNA = "no")))
    )

    X_train[is.na(X_train[, j]), j] <- mode_geno
    X_test[is.na(X_test[, j]),  j] <- mode_geno
  }

  rf <- randomForest(
    x = X_train,
    y = as.factor(y[train]),
    ntree = 500
  )

  pred <- predict(rf, X_test)

  pred_num <- as.numeric(as.character(pred))

  acc[i] <- mean(pred_num == y[test])

  obs_all  <- c(obs_all, y[test])
  pred_all <- c(pred_all, pred_num)
}

#------------------------------------------------------------------
# Performance metrics
#------------------------------------------------------------------

mean(acc)

quantile(
  acc,
  probs = c(0.025, 0.975)
)

overall_accuracy <- mean(obs_all == pred_all)
overall_accuracy

binom.test(
  sum(obs_all == pred_all),
  length(obs_all)
)

cor(obs_all, pred_all)^2

# Check class balance across folds
sapply(folds, function(i) table(y[i]))
