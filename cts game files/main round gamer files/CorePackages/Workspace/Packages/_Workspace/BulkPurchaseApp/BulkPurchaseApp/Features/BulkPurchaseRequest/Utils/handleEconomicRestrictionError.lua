-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseRequest.Utils.handleEconomicRestrictionError
-- Decompile time: 1.38 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local IAPExperience = require(Parent.IAPExperience)
local parseErrorReasonToEconomicRestriction = IAPExperience.Utility.parseErrorReasonToEconomicRestriction
local EconomicRestrictionsCounter = IAPExperience.Counters.EconomicRestrictionsCounter
local UniversalEconomicRestrictionsCounter = EconomicRestrictionsCounter.UniversalEconomicRestrictionsCounter
local EconomicRestrictionsSurface = EconomicRestrictionsCounter.EconomicRestrictionsSurface
local default = require(Parent.LoggingProtocol).default
local BulkPurchaseFailed = require(BulkPurchaseApp.Store.Actions.BulkPurchaseFailed)
local ErrorCodeEnum = require(BulkPurchaseApp.Enums.ErrorCodeEnum)

return function(a1, a2)
    -- Line: 14
    -- upvalues: parseErrorReasonToEconomicRestriction (val), default (val), UniversalEconomicRestrictionsCounter (val)
    -- upvalues: EconomicRestrictionsSurface (val), BulkPurchaseFailed (val), ErrorCodeEnum (val)
    -- types: a2: function
    local v1 = parseErrorReasonToEconomicRestriction(a1)
    default:logRobloxTelemetryCounter(
        UniversalEconomicRestrictionsCounter,
        1,
        {
            surface = EconomicRestrictionsSurface.BulkPurchase,
            failureReason = if not v1.violationType then "null" else tostring(v1.violationType),
        }
    )

    a2(
        BulkPurchaseFailed(
            ErrorCodeEnum.EconomicRestriction,
            {
                failureReason = v1.violationType,
                expirationTimeInMinutes = v1.timeoutMinutes,
            }
        )
    )
end