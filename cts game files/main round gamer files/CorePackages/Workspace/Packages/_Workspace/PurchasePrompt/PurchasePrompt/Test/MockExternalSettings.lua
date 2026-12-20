-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Test.MockExternalSettings
-- Decompile time: 2.71 ms

local Parent = script.Parent.Parent
local Parent_2 = (script:FindFirstAncestor("PurchasePrompt")).Parent
local Cryo = require(Parent_2.PurchasePromptDeps).Cryo
local u13 = {RestrictSales2 = false, Order66 = false}

return {
    new = function(a1, a2, a3, a4) -- Line: 23; upvalues: Cryo (val), u13 (val)
        local v1 = {}
        local u15 = Cryo.Dictionary.join(
            u13,
            a3 or {}
        )

        local function getMockFlag(a1, a2) -- Line: 34
            if a1 ~= nil then
                return a1
            end

            return a2
        end

        function v1.getPlatform() -- Line: 41; upvalues: a4 (val)
            return a4 or Enum.Platform.Windows
        end

        function v1.isStudio() -- Line: 45; upvalues: a1 (val)
            return a1 or false
        end

        function v1.isThirdPartyPurchaseAllowed() -- Line: 49; upvalues: u15 (ref)
            return u15.PermissionsServiceIsThirdPartyPurchaseAllowed
        end

        function v1.getLuaUseThirdPartyPermissions() -- Line: 53; upvalues: u15 (ref)
            local LuaUseThirdPartyPermissions = u15.LuaUseThirdPartyPermissions

            if LuaUseThirdPartyPermissions ~= nil then
                return LuaUseThirdPartyPermissions
            end

            return true
        end

        function v1.getFlagBypassThirdPartySettingForRobloxPurchase() -- Line: 57; upvalues: u15 (ref)
            return u15.BypassThirdPartySettingForRobloxPurchase
        end

        function v1.getFlagRestrictSales2() -- Line: 62; upvalues: u15 (ref)
            return u15.RestrictSales2
        end

        function v1.getFlagOrder66() -- Line: 66; upvalues: u15 (ref)
            return u15.Order66
        end

        function v1.isTenFootInterface() -- Line: 70; upvalues: a2 (val)
            return a2
        end

        function v1.getFFlagDisableRobuxUpsell() -- Line: 74; upvalues: u15 (ref)
            return u15.DisableRobuxUpsell
        end

        return v1
    end,
}