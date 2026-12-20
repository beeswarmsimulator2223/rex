-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getPaymentFromPlatformLegacy
-- Decompile time: 3.25 ms

local Parent = script.Parent.Parent
local PaymentPlatform = require(Parent.Enums.PaymentPlatform)
local FFlagEnablePioneerPaymentsPlatform = require(Parent.Flags.FFlagEnablePioneerPaymentsPlatform)
local getIsPioneerBuild = require(Parent.Utils.getIsPioneerBuild)

return function(a1, a2, a3)
    -- Line: 7
    -- upvalues: PaymentPlatform (val), FFlagEnablePioneerPaymentsPlatform (val), getIsPioneerBuild (val)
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

            return PaymentPlatform.None
        end

        if a2 then
            return PaymentPlatform.Midas
        end

        if a3 then
            return PaymentPlatform.Amazon
        end

        return PaymentPlatform.Google
    end

    if FFlagEnablePioneerPaymentsPlatform and getIsPioneerBuild() then
        return PaymentPlatform.Pioneer
    end

    return PaymentPlatform.Web
end