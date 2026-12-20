-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.isLinksAllowed
-- Decompile time: 4.22 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local UserInputService = game:GetService("UserInputService")
local UpsellFlow = require(Parent_2.Enums.UpsellFlow)
local getUpsellFlow = require(Parent_2.NativeUpsell.getUpsellFlow)
local getAppFeaturePolicies = (require(Parent.UniversalAppPolicy)).getAppFeaturePolicies

return function()
    -- Line: 11
    -- upvalues: UserInputService (val), getUpsellFlow (val), getAppFeaturePolicies (val), UpsellFlow (val)
    local v1 = getUpsellFlow((UserInputService:GetPlatform()))

    if getAppFeaturePolicies().getShouldUseDMCCALegalDisclosureInApp() then
        return true
    end

    return v1 == UpsellFlow.Web
end