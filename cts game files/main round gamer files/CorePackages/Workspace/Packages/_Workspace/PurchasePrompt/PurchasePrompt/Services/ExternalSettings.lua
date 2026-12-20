-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Services.ExternalSettings
-- Decompile time: 4.18 ms

local Parent = script.Parent.Parent
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local isTenFootInterface = require(Parent.Parent.AppCommonLib).isTenFootInterface
local GetFFlagDisableRobuxUpsell = require(Parent.Flags.GetFFlagDisableRobuxUpsell)

return {
    new = function()
        -- Line: 10
        -- upvalues: UserInputService (val), RunService (val), isTenFootInterface (val)
        -- upvalues: GetFFlagDisableRobuxUpsell (val)
        local v1 = {}
        local v2 = {
            __tostring = function() -- Line: 14
                return "Service(ExternalSettings)"
            end,
        }

        setmetatable(v1, v2)

        function v1.getPlatform() -- Line: 19; upvalues: UserInputService (upval)
            return UserInputService:GetPlatform()
        end

        function v1.isStudio() -- Line: 23; upvalues: RunService (upval)
            return RunService:IsStudio()
        end

        function v1.isThirdPartyPurchaseAllowed() -- Line: 27
            local u0 = true
            pcall(function() -- Line: 30; upvalues: u0 (ref)
                u0 = game:GetService("PermissionsService"):GetIsThirdPartyPurchaseAllowed()
            end)

            return u0
        end

        function v1.getLuaUseThirdPartyPermissions() -- Line: 36
            return true
        end

        function v1.getFlagBypassThirdPartySettingForRobloxPurchase() -- Line: 40
            return true
        end

        function v1.getFlagRestrictSales2() -- Line: 45
            return settings():GetFFlag("RestrictSales2")
        end

        function v1.getFlagOrder66() -- Line: 49
            return settings():GetFFlag("Order66")
        end

        function v1.isTenFootInterface() -- Line: 53; upvalues: isTenFootInterface (upval)
            return isTenFootInterface()
        end

        function v1.getFFlagDisableRobuxUpsell() -- Line: 57; upvalues: GetFFlagDisableRobuxUpsell (upval)
            return GetFFlagDisableRobuxUpsell()
        end

        return v1
    end,
}