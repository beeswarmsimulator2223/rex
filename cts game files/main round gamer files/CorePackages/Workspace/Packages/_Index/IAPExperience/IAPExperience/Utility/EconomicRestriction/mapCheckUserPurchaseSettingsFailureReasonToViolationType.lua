-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.EconomicRestriction.mapCheckUserPurchaseSettingsFailureReasonToViolationType
-- Decompile time: 0.74 ms

local IAPExperience = script:FindFirstAncestor("IAPExperience")
local CheckUserPurchaseSettingsFailureReason = require(IAPExperience.Enums.CheckUserPurchaseSettingsFailureReason)
local EconomicRestrictionsViolationType = require(IAPExperience.Enums.EconomicRestrictionsViolationType)

return function(a1)
    -- Line: 7
    -- upvalues: CheckUserPurchaseSettingsFailureReason (val), EconomicRestrictionsViolationType (val)
    if a1 == CheckUserPurchaseSettingsFailureReason.Chargeback then
        return EconomicRestrictionsViolationType.Chargeback
    end

    if a1 == CheckUserPurchaseSettingsFailureReason.AbuseOfAffiliateSystem then
        return EconomicRestrictionsViolationType.AbuseOfAffiliateSystem
    end

    if a1 == CheckUserPurchaseSettingsFailureReason.AttemptedUnauthorizedPaymentMethodUse then
        return EconomicRestrictionsViolationType.AttemptedUnauthorizedPaymentMethodUse
    end

    if a1 == CheckUserPurchaseSettingsFailureReason.PaymentAuthorizationAttempt then
        return EconomicRestrictionsViolationType.PaymentAuthorizationAttempt
    end

    if a1 == CheckUserPurchaseSettingsFailureReason.RepeatedRefundRequests then
        return EconomicRestrictionsViolationType.RepeatedRefundRequests
    end

    if a1 == CheckUserPurchaseSettingsFailureReason.SuspiciousAccountPatterns then
        return EconomicRestrictionsViolationType.SuspiciousAccountPatterns
    end

    if a1 == CheckUserPurchaseSettingsFailureReason.SuspiciousRefundRequests then
        return EconomicRestrictionsViolationType.SuspiciousRefundRequests
    end

    if a1 == CheckUserPurchaseSettingsFailureReason.UnauthorizedPurchase then
        return EconomicRestrictionsViolationType.UnauthorizedPurchase
    end

    if a1 == CheckUserPurchaseSettingsFailureReason.UseOfUnauthorizedOffPlatformTransactions then
        return EconomicRestrictionsViolationType.UseOfUnauthorizedOffPlatformTransactions
    end

    if a1 == CheckUserPurchaseSettingsFailureReason.VirtualEconomyAbuse then
        return EconomicRestrictionsViolationType.VirtualEconomyAbuse
    end

    return EconomicRestrictionsViolationType.None
end