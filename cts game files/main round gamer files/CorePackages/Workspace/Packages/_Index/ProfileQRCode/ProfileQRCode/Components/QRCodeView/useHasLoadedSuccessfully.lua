-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Components.QRCodeView.useHasLoadedSuccessfully
-- Decompile time: 0.87 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local EventNames = require(ProfileQRCode.Analytics.EventNames)
local useEffectOnce = require(Parent.RoactUtils).Hooks.useEffectOnce
local useShareLinkId = require(ProfileQRCode.Rodux.useShareLinkId)

require(ProfileQRCode.Analytics.useAnalytics)

return function(a1, a2)
    -- Line: 9
    -- upvalues: useShareLinkId (val), EventNames (val), useEffectOnce (val)
    -- types: a2: boolean
    local u3 = useShareLinkId()
    useEffectOnce(
        function() -- Line: 11; upvalues: a1 (val), EventNames (upval), u3 (val)
            a1.fireEvent(
                EventNames.QRPageLoad,
                {shareLinkId = u3}
            )
        end,
        a2
    )
end