-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.QrCodeAction
-- Decompile time: 3.35 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local IconName = require(Parent.Foundation).Enums.IconName
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes
local v1 = {}

v1[Enums.ProfileActions.QrCode] = function(a1)
    -- Line: 14
    -- upvalues: IconName (val), ProfileTypes (val), EventNames (val)
    local v1 = {icon = IconName.SquaresGridQr}
    local v2 = {}

    v2[ProfileTypes.User] = function() -- Line: 18; upvalues: a1 (val), EventNames (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.CTAButtonShareProfileQRCode,
            {buttonSurface = a1.buttonSurface}
        )

        a1.navigateTo.qRCodePage()
    end

    v1.onActivated = v2

    return v1
end

return v1