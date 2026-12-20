-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.paymentPlatformToUpsellPlatform
-- Decompile time: 1.26 ms

local Parent_2 = script.Parent.Parent
local PaymentPlatform = require(Parent_2.Enums.PaymentPlatform)

return function(a1) -- Line: 6; upvalues: PaymentPlatform (val)
    if a1 == PaymentPlatform.Web then
        return "Web"
    end

    if a1 == PaymentPlatform.Apple then
        return "AppleAppStore"
    end

    if a1 == PaymentPlatform.Google then
        return "GooglePlayStore"
    end

    if a1 == PaymentPlatform.Amazon then
        return "AmazonStore"
    end

    if a1 == PaymentPlatform.UWP then
        return "WindowsStore"
    end

    if a1 == PaymentPlatform.Xbox then
        return "XboxStore"
    end

    if a1 == PaymentPlatform.Maquettes then
        return "MaquettesStore"
    end

    if a1 == PaymentPlatform.Palisades then
        return "PalisadesStore"
    end

    if a1 == PaymentPlatform.Microsoft then
        return "MicrosoftStore"
    end

    if a1 == PaymentPlatform.MilkyWay then
        return "MilkyWayStore"
    end

    if a1 == PaymentPlatform.Pioneer then
        return "PioneerStore"
    end

    return "None"
end