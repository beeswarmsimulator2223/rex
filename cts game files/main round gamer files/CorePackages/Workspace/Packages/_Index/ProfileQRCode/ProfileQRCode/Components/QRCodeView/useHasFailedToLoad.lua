-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Components.QRCodeView.useHasFailedToLoad
-- Decompile time: 0.75 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local EventNames = require(ProfileQRCode.Analytics.EventNames)
local useEffectOnce = require(Parent.RoactUtils).Hooks.useEffectOnce

require(ProfileQRCode.Analytics.useAnalytics)

return function(a1, a2) -- Line: 9; upvalues: useEffectOnce (val), EventNames (val); types: a2: boolean
    useEffectOnce(
        function() -- Line: 10; upvalues: a1 (val), EventNames (upval)
            a1.fireEvent(EventNames.QRPageLoadFailed)
        end,
        a2
    )
end