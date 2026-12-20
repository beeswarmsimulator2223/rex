-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getPaymentFromPlatform
-- Decompile time: 5.00 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PaymentPlatform = require(PurchasePrompt.Enums.PaymentPlatform)
local GetFFlagEnablePalisadesPaymentsPlatform = require(PurchasePrompt.Flags.GetFFlagEnablePalisadesPaymentsPlatform)
local FFlagEnablePioneerPaymentsPlatform = require(PurchasePrompt.Flags.FFlagEnablePioneerPaymentsPlatform)
local getIsPioneerBuild = require(PurchasePrompt.Utils.getIsPioneerBuild)
local FFlagEnableMicrosoftStorePaymentsPlatform = require(Parent.SharedFlags).FFlagEnableMicrosoftStorePaymentsPlatform
local FFlagEnableMilkyWayPaymentsPlatformV2 = require(Parent.SharedFlags).FFlagEnableMilkyWayPaymentsPlatformV2
local getAppFeaturePolicies = (require(Parent.UniversalAppPolicy)).getAppFeaturePolicies

return function(a1, a2, a3, a4)
    -- Line: 19
    -- upvalues: PaymentPlatform (val), FFlagEnablePioneerPaymentsPlatform (val), getIsPioneerBuild (val)
    -- upvalues: FFlagEnableMicrosoftStorePaymentsPlatform (val), getAppFeaturePolicies (val)
    -- upvalues: FFlagEnableMilkyWayPaymentsPlatformV2 (val), GetFFlagEnablePalisadesPaymentsPlatform (val)
    if a1 == Enum.Platform.XBoxOne then
        return PaymentPlatform.Xbox
    end

    if a1 == Enum.Platform.IOS then
        if a2 then
            return PaymentPlatform.Midas
        end

        return PaymentPlatform.Apple
    end

    if a1 ~= Enum.Platform.Windows
        and a1 ~= Enum.Platform.OSX
        and a1 ~= Enum.Platform.Linux then
        if a1 ~= Enum.Platform.Android then
            if a1 == Enum.Platform.UWP then
                return PaymentPlatform.UWP
            end

            if GetFFlagEnablePalisadesPaymentsPlatform() then
                if a1 ~= Enum.Platform.PS4 and a1 ~= Enum.Platform.PS5 then
                    return PaymentPlatform.None
                end

                return PaymentPlatform.Palisades
            end

            return PaymentPlatform.None
        end

        if a2 then
            return PaymentPlatform.Midas
        end

        if a3 then
            return PaymentPlatform.Amazon
        end

        if a4 then
            return PaymentPlatform.Maquettes
        end

        if FFlagEnableMilkyWayPaymentsPlatformV2
            and getAppFeaturePolicies().getUsePaymentPlatformMilkyWayStore() then
            return PaymentPlatform.MilkyWay
        end

        return PaymentPlatform.Google
    end

    if FFlagEnablePioneerPaymentsPlatform and getIsPioneerBuild() then
        return PaymentPlatform.Pioneer
    end

    if FFlagEnableMicrosoftStorePaymentsPlatform
        and getAppFeaturePolicies().getUsePaymentPlatformMicrosoftStore() then
        return PaymentPlatform.Microsoft
    end

    return PaymentPlatform.Web
end