-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Eligibility.getMarketingConsentOptInMethod
-- Decompile time: 3.43 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local AmpUpsell = require(Parent.AmpUpsell)
local AmpApiProvider = AmpUpsell.AmpApiProvider
local AccessResponseEnum = AmpUpsell.AmpEnums.AccessResponseEnum
local MarketingConsentOptInMethod = require(AccountUpgrade.MarketingConsentOptInMethod)
local FStringAccountUpgradeAmpNameSpace = require(AccountUpgrade.Flags.FStringAccountUpgradeAmpNameSpace)
local FStringAccountUpgradeMarketingConsentAmpFeatureName = require(AccountUpgrade.Flags.FStringAccountUpgradeMarketingConsentAmpFeatureName)
local FStringAccountUpgradeMarketingConsentGateAmpFeatureName = require(AccountUpgrade.Flags.FStringAccountUpgradeMarketingConsentGateAmpFeatureName)
local FStringDebugAccountUpgradeMarketingConsentOverride = require(AccountUpgrade.Flags.FStringDebugAccountUpgradeMarketingConsentOverride)

return function()
    -- Line: 25
    -- upvalues: FStringDebugAccountUpgradeMarketingConsentOverride (val), MarketingConsentOptInMethod (val)
    -- upvalues: FStringAccountUpgradeMarketingConsentGateAmpFeatureName (val)
    -- upvalues: FStringAccountUpgradeMarketingConsentAmpFeatureName (val), AmpApiProvider (val)
    -- upvalues: FStringAccountUpgradeAmpNameSpace (val), AccessResponseEnum (val)
    if FStringDebugAccountUpgradeMarketingConsentOverride == "AutoOptIn" then
        return MarketingConsentOptInMethod.AutoOptIn
    end

    if FStringDebugAccountUpgradeMarketingConsentOverride == "Checkbox" then
        return MarketingConsentOptInMethod.Checkbox
    end

    local u6 = FStringAccountUpgradeMarketingConsentGateAmpFeatureName
    local u7 = FStringAccountUpgradeMarketingConsentAmpFeatureName

    if u6 ~= "" and u7 ~= "" then
        local success, err = pcall(function()
            -- Line: 38
            -- upvalues: AmpApiProvider (upval), u6 (val), u7 (val), FStringAccountUpgradeAmpNameSpace (upval)
            return AmpApiProvider.getFeatureAccess(
                {u6, u7},
                FStringAccountUpgradeAmpNameSpace
            )
        end)

        if success and type(err) == "table" and type(err.featureAccessList) == "table" then
            local v1 = {}

            for i, j in err.featureAccessList do
                if type(j) == "table" and type(j.feature) == "string" then
                    v1[j.feature] = j.access
                end
            end

            if v1[u6] ~= AccessResponseEnum.Granted then
                return MarketingConsentOptInMethod.None
            end

            local v2 = v1[u7]

            if v2 == AccessResponseEnum.Granted then
                return MarketingConsentOptInMethod.AutoOptIn
            end

            if v2 == AccessResponseEnum.Denied then
                return MarketingConsentOptInMethod.Checkbox
            end

            return MarketingConsentOptInMethod.None
        end

        return MarketingConsentOptInMethod.None
    end

    return MarketingConsentOptInMethod.None
end