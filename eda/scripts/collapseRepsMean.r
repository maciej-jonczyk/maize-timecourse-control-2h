# This script is based on "collapseReplicates" function from DESeq2 package.
# Original function compute sum of counts by specified grouping variable
# This script calculate mean count by group and round it (counts must be integers).
#
# DODAĆ ZAOKRĄGLANIE!


collapseRepsMean <- function (object, groupby, run, renameCols = TRUE) 
{
    if (!is.factor(groupby)) 
        groupby <- factor(groupby)
    stopifnot(assayNames(object)[1] == "counts")
    if (length(assayNames(object)) > 1) {
        warning("\n\n  Warning! collapseRepsMean only compute column mean of the 'counts' assay.\n  Other assays are dropped from output, and must be manually combined,\n  as it is not unambiguous how to combine non-count assays.\n")
        assays(object) <- assays(object)[1]
    }
    groupby <- droplevels(groupby)
    stopifnot(length(groupby) == ncol(object))
    sp <- split(seq(along = groupby), groupby)
    countdata <- sapply(sp, function(i) round(MatrixGenerics::rowMeans(assay(object)[, 
        i, drop = FALSE]), 0))
    mode(countdata) <- "integer"
    colsToKeep <- sapply(sp, `[`, 1)
    collapsed <- object[, colsToKeep]
    dimnames(countdata) <- dimnames(collapsed)
    assay(collapsed) <- countdata
    if (!missing(run)) {
        stopifnot(length(groupby) == length(run))
        colData(collapsed)$runsCollapsed <- sapply(sp, function(i) paste(run[i], 
            collapse = ","))
    }
    if (renameCols) {
        colnames(collapsed) <- levels(groupby)
    }
    stopifnot(round(mean(as.numeric(assay(object))), 0) == round(mean(as.numeric(assay(collapsed))), 0))
    collapsed
}
