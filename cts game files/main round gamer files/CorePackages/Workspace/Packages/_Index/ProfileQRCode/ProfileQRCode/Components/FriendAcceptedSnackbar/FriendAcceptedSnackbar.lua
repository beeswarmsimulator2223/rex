-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Components.FriendAcceptedSnackbar.FriendAcceptedSnackbar
-- Decompile time: 1.79 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local React = require(Parent.React)
local Localization = require(Parent.Localization)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED
local useTokens = Foundation.Hooks.useTokens
local TextKeys = require(ProfileQRCode.Common.TextKeys)
local useLocalization = Localization.Hooks.useLocalization
local useLocalUserInfo = require(ProfileQRCode.Utils.useLocalUserInfo)

return function(a1)
    -- Line: 24
    -- upvalues: useLocalUserInfo (val), useTokens (val), useLocalization (val), TextKeys (val), React (val), View (val)
    -- upvalues: Snackbar_DEPRECATED (val)
    -- types: a1: table
    local v1 = useLocalUserInfo(a1.acceptedFriendUserId)
    local v2 = useTokens()
    local v3 = useLocalization({
        nowTrusted = {
            TextKeys.NowTrusted,
            username = if not v1 then nil else v1.displayName or v1.username,
        },
        friendAdded = TextKeys.QRFriendAdded,
    })
    local useEffect = React.useEffect
    local v4 = {a1.onDismissed, a1.acceptedFriendUserId}

    useEffect(
        function() -- Line: 36; upvalues: a1 (val)
            local u3 = task.delay(
                5,
                function() -- Line: 37; upvalues: a1 (upval)
                    if a1.onDismissed then
                        a1.onDismissed()
                    end
                end
            )
            return function() -- Line: 42; upvalues: u3 (val)
                task.cancel(u3)
            end
        end,
        v4
    )

    local createElement = React.createElement
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {}
    local nowTrusted = if not a1.newFriendIsTrusted then v3.friendAdded else v3.nowTrusted
    v6.title = nowTrusted
    v6.Position = UDim2.new(0.5, 0, 1, -v2.Size.Size_500)
    v6.AnchorPoint = Vector2.new(0.5, 1)
    v5.Message = createElement_2(Snackbar_DEPRECATED, v6)

    return createElement(
        View,
        {tag = "size-full", ZIndex = 101},
        v5
    )
end