-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Eligibility.getPioneerAccountUpgradeAvailability
-- Decompile time: 4.97 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local AmpUpsell = require(Parent.AmpUpsell)
local AmpApiProvider = AmpUpsell.AmpApiProvider
local AccessResponseEnum = AmpUpsell.AmpEnums.AccessResponseEnum
local FFlagAccountUpgradeInExpGate = require(AccountUpgrade.Flags.FFlagAccountUpgradeInExpGate)
local FStringAccountUpgradeAmpFeatureName = require(AccountUpgrade.Flags.FStringAccountUpgradeAmpFeatureName)
local FStringAccountUpgradeAmpNameSpace = require(AccountUpgrade.Flags.FStringAccountUpgradeAmpNameSpace)

local function malformedAvailability(a1) -- Line: 28
    return {
        granted = false,
        access = if type(a1) ~= "table" then
            "Malformed"
        else
            if type(a1.access) ~= "string" then "Malformed" else a1.access,
    }
end

return function()
    -- Line: 37
    -- upvalues: FFlagAccountUpgradeInExpGate (val), FStringAccountUpgradeAmpFeatureName (val)
    -- upvalues: FStringAccountUpgradeAmpNameSpace (val), AmpApiProvider (val), AccessResponseEnum (val)
    if not FFlagAccountUpgradeInExpGate then
        return {granted = false, access = "Disabled"}
    end

    local u2 = FStringAccountUpgradeAmpFeatureName
    local u3 = FStringAccountUpgradeAmpNameSpace

    if u2 ~= "" and u3 ~= "" then
        local success, err = pcall(function() -- Line: 49; upvalues: AmpApiProvider (upval), u2 (val), u3 (val)
            return AmpApiProvider.getFeatureAccess(
                {u2},
                u3
            )
        end)

        if not success then
            return {granted = false, access = AccessResponseEnum.Error}
        end

        if type(err) ~= "table" then
            return {
                granted = false,
                access = if type(err) ~= "table" then
                    "Malformed"
                else
                    if type(err.access) ~= "string" then "Malformed" else err.access,
            }
        end

        local featureAccessList = err.featureAccessList

        if type(featureAccessList) == "table" then
            if type(featureAccessList[1]) == "table" then
                local access_3 = featureAccessList[1].access

                if type(access_3) == "string" then
                    return {granted = access_3 == AccessResponseEnum.Granted, access = access_3}
                end

                return {
                    granted = false,
                    access = if type(err) ~= "table" then
                        "Malformed"
                    else
                        if type(err.access) ~= "string" then "Malformed" else err.access,
                }
            end
        end

        return {
            granted = false,
            access = if type(err) ~= "table" then
                "Malformed"
            else
                if type(err.access) ~= "string" then "Malformed" else err.access,
        }
    end

    return {granted = false, access = "Misconfigured"}
end