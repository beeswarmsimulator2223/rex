-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.EconomicRestriction.getEconomicRestrictionLocalizedLabel
-- Decompile time: 0.84 ms

local IAPExperience = script:FindFirstAncestor("IAPExperience")
local EconomicRestrictionsViolationType = require(IAPExperience.Enums.EconomicRestrictionsViolationType)
local logger = require(IAPExperience.Utility.logger)

return function(a1, a2)
    -- Line: 9
    -- upvalues: EconomicRestrictionsViolationType (val), logger (val)
    -- types: a1: table
    if a2 == EconomicRestrictionsViolationType.Chargeback then
        return a1.chargebackViolationLabel
    end

    if a2 == EconomicRestrictionsViolationType.AbuseOfAffiliateSystem then
        return a1.fraudAbuseOfAffiliateSystemViolationLabel
    end

    if a2 == EconomicRestrictionsViolationType.AttemptedUnauthorizedPaymentMethodUse then
        return a1.fraudAttemptedUnauthorizedPaymentMethodUseViolationLabel
    end

    if a2 == EconomicRestrictionsViolationType.PaymentAuthorizationAttempt then
        return a1.fraudPaymentAbuseViolationLabel
    end

    if a2 == EconomicRestrictionsViolationType.RepeatedRefundRequests then
        return a1.fraudRepeatedRefundRequestsViolationLabel
    end

    if a2 == EconomicRestrictionsViolationType.SuspiciousAccountPatterns then
        return a1.fraudSuspiciousAccountPatternsViolationLabel
    end

    if a2 == EconomicRestrictionsViolationType.SuspiciousRefundRequests then
        return a1.fraudSuspiciousRefundRequestsViolationLabel
    end

    if a2 == EconomicRestrictionsViolationType.UnauthorizedPurchase then
        return a1.fraudUnauthorizedPurchaseViolationLabel
    end

    if a2 == EconomicRestrictionsViolationType.UseOfUnauthorizedOffPlatformTransactions then
        return a1.fraudUseOfUnauthorizedOffPlatformTransactionsViolationLabel
    end

    if a2 == EconomicRestrictionsViolationType.VirtualEconomyAbuse then
        return a1.fraudVirtualEconomyAbuseViolationLabel
    end

    logger.error({message = "Invalid violation type", violationType = a2})

    return ""
end