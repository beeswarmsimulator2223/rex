-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Navigator.ProfileQRCodePageWrapper.ProfileQRCodePageWrapper
-- Decompile time: 2.15 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local Roact = dependencies.Roact
local React = dependencies.React
local llama = dependencies.llama
local ProfileQRCode = dependencies.ProfileQRCode
local Contexts = dependencies.SocialLuaAnalytics.Analytics.Enums.Contexts
local FriendsLandingContext = require(FriendsLanding.FriendsLandingContext)
local FFlagProfileQRCodeGamepadBackFix = ProfileQRCode.FFlagProfileQRCodeGamepadBackFix

return function(a1)
    -- Line: 13
    -- upvalues: FriendsLandingContext (val), FFlagProfileQRCodeGamepadBackFix (val), React (val), Roact (val)
    -- upvalues: ProfileQRCode (val), llama (val), Contexts (val)
    local v1
    local v2 = FriendsLandingContext.useContext()

    if not FFlagProfileQRCodeGamepadBackFix then
        v1 = nil
    else
        local useCallback = React.useCallback
        local v3 = {a1.navigation}
        v1 = useCallback(
            function() -- Line: 18; upvalues: a1 (val)
                a1.navigation.goBack()
            end,
            v3
        )
    end

    return Roact.createElement(
        ProfileQRCode.ProfileQRCodeEntryPoint,
        llama.Dictionary.join(
            a1,
            {
                onClose = if not FFlagProfileQRCodeGamepadBackFix then
                    function() -- Line: 28; upvalues: a1 (val)
                        a1.navigation.goBack()
                    end
                else
                    v1,
                source = Contexts.AddFriends,
                robloxEventReceiver = v2.robloxEventReceiver,
            }
        )
    )
end