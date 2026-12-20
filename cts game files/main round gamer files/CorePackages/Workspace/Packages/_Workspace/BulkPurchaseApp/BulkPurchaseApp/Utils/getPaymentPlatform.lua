-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Utils.getPaymentPlatform
-- Decompile time: 1.14 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local UserInputService = game:GetService("UserInputService")
local VRService = game:GetService("VRService")
local PaymentPlatformEnum = require(BulkPurchaseApp.Enums.PaymentPlatformEnum)

return function() -- Line: 9; upvalues: UserInputService (val), PaymentPlatformEnum (val), VRService (val)
    local Platform = UserInputService:GetPlatform()

    if Platform ~= Enum.Platform.Windows
        and Platform ~= Enum.Platform.OSX
        and Platform ~= Enum.Platform.Linux then
        if Platform ~= Enum.Platform.IOS
            and Platform ~= Enum.Platform.Android
            and Platform ~= Enum.Platform.UWP then
            if Platform ~= Enum.Platform.XBoxOne
                and Platform ~= Enum.Platform.XBox360
                and Platform ~= Enum.Platform.PS3
                and Platform ~= Enum.Platform.PS4
                and Platform ~= Enum.Platform.PS5 then
                if VRService:IsVRAppBuild() then
                    return PaymentPlatformEnum.VR
                end

                return PaymentPlatformEnum.Unknown
            end

            return PaymentPlatformEnum.Console
        end

        return PaymentPlatformEnum.Mobile
    end

    return PaymentPlatformEnum.Desktop
end