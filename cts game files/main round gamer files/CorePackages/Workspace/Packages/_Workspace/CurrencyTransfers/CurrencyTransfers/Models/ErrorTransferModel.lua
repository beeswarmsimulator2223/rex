-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Models.ErrorTransferModel
-- Decompile time: 2.52 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local t = require(Parent.t)
local FailureReason = require(CurrencyTransfers.Enums.FailureReason)
local GetFFlagEnableLimitHit2SVUpsell = require(CurrencyTransfers.Flags.GetFFlagEnableLimitHit2SVUpsell)
local u17 = {}

function u17.new(a1) -- Line: 20; upvalues: u17 (val)
    assert((u17.isValid(a1)))

    u17.__index = u17
    setmetatable(a1, u17)

    return a1
end

function u17.mock(a1) -- Line: 32; upvalues: u17 (val)
    local v1 = a1 or {}
    return (u17.new({
        failureReason = v1.failureReason,
        errorMessage = v1.errorMessage or "",
        ampRecourseActions = v1.ampRecourseActions,
        ampFeatureCheck = v1.ampFeatureCheck,
    }))
end

function u17.format(a1) -- Line: 45; upvalues: GetFFlagEnableLimitHit2SVUpsell (val), FailureReason (val), u17 (val)
    local FailureReason_2 = a1.FailureReason or a1.failureReason
    local ErrorMessage = a1.ErrorMessage or a1.errorMessage or ""
    local AmpRecourseActions = a1.AmpRecourseActions or a1.ampRecourseActions
    local AmpFeatureCheck = a1.AmpFeatureCheck or a1.ampFeatureCheck
    local IsEligibleForElevatedLimitUpsell = nil

    if GetFFlagEnableLimitHit2SVUpsell() then
        if a1.IsEligibleForElevatedLimitUpsell ~= nil then
            IsEligibleForElevatedLimitUpsell = a1.IsEligibleForElevatedLimitUpsell
        elseif a1.isEligibleForElevatedLimitUpsell ~= nil then
            IsEligibleForElevatedLimitUpsell = a1.isEligibleForElevatedLimitUpsell
        end
    end

    return (u17.new({
        failureReason = FailureReason.fromValue(FailureReason_2),
        errorMessage = ErrorMessage,
        ampRecourseActions = AmpRecourseActions,
        ampFeatureCheck = AmpFeatureCheck,
        isEligibleForElevatedLimitUpsell = IsEligibleForElevatedLimitUpsell,
    }))
end

u17.isValid = t.strictInterface({
    failureReason = t.optional(t.string),
    errorMessage = t.string,
    ampRecourseActions = t.optional(t.array(t.string)),
    ampFeatureCheck = t.optional(t.string),
    isEligibleForElevatedLimitUpsell = t.optional(t.boolean),
})

return u17