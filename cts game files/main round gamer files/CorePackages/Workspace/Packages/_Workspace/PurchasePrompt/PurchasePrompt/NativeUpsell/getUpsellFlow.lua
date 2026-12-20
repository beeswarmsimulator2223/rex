-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.NativeUpsell.getUpsellFlow
-- Decompile time: 7.15 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local UpsellFlow = require(PurchasePrompt.Enums.UpsellFlow)
local getAppFeaturePolicies = (require(Parent.UniversalAppPolicy)).getAppFeaturePolicies
local GetFFlagEnablePalisadesPaymentsPlatform = require(PurchasePrompt.Flags.GetFFlagEnablePalisadesPaymentsPlatform)
local FFlagEnablePioneerPaymentsPlatform = require(PurchasePrompt.Flags.FFlagEnablePioneerPaymentsPlatform)
local getIsPioneerBuild = require(PurchasePrompt.Utils.getIsPioneerBuild)

return function(a1)
    -- Line: 12
    -- upvalues: getAppFeaturePolicies (val), UpsellFlow (val), FFlagEnablePioneerPaymentsPlatform (val)
    -- upvalues: getIsPioneerBuild (val), GetFFlagEnablePalisadesPaymentsPlatform (val)
    if getAppFeaturePolicies().getRobuxUpsellFlowMobile() then
        return UpsellFlow.Mobile
    end

    if a1 ~= Enum.Platform.Windows
        and a1 ~= Enum.Platform.OSX
        and a1 ~= Enum.Platform.Linux then
        if a1 ~= Enum.Platform.IOS
            and a1 ~= Enum.Platform.Android
            and a1 ~= Enum.Platform.UWP then
            if a1 == Enum.Platform.XBoxOne then
                return UpsellFlow.Xbox
            end

            if not GetFFlagEnablePalisadesPaymentsPlatform() then
                return UpsellFlow.None
            end

            if a1 ~= Enum.Platform.PS4 and a1 ~= Enum.Platform.PS5 then
                return UpsellFlow.None
            end

            return UpsellFlow.Mobile
        end

        return UpsellFlow.Mobile
    end

    if FFlagEnablePioneerPaymentsPlatform and getIsPioneerBuild() then
        return UpsellFlow.Mobile
    end

    return UpsellFlow.Web
end