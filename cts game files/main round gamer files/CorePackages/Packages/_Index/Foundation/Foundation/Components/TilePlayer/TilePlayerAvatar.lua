-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.TilePlayer.TilePlayerAvatar
-- Decompile time: 5.57 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Avatar = require(Foundation.Components.Avatar)
local AvatarSize = require(Foundation.Enums.AvatarSize)

require(Foundation.Enums.ControlState)
require(Foundation.Components.Types)

local UserPresence = require(Foundation.Enums.UserPresence)
local View = require(Foundation.Components.View)
local getStateLayerStyle = require(Foundation.Components.Interactable.getStateLayerStyle)
local useTokens = require(Foundation.Providers.Style.useTokens)

return React.memo(function(a1)
    -- Line: 31
    -- upvalues: useTokens (val), React (val), UserPresence (val), View (val), Avatar (val), AvatarSize (val)
    -- upvalues: getStateLayerStyle (val)
    -- types: a1: table
    local v1
    local u2 = useTokens()
    local Size_2400 = u2.Size.Size_2400
    local u8, u9 = React.useBinding(0)
    local u13, u14 = React.useBinding(1)
    local v2 = React.useMemo(
        function() -- Line: 38; upvalues: React (upval), u8 (val), u13 (val)
            return React.joinBindings({u8, u13}):map(function(a1) -- Line: 39; types: a1: table
                return a1[1] / a1[2]
            end)
        end,
        {}
    )
    local v3 = React.useCallback(
        function(a1) -- Line: 43; upvalues: u9 (val); types: a1: userdata
            u9(a1.AbsoluteSize.X)
        end,
        {}
    )
    local v4 = React.useCallback(
        function(a1) -- Line: 46; upvalues: u14 (val); types: a1: userdata
            if 0 < a1.AbsoluteSize.X then
                u14(a1.AbsoluteSize.X / 100)
            end
        end,
        {}
    )
    local u42 = Size_2400
        + (if a1.userPresence ~= UserPresence.InExperience then
            0
        else
            u2.Stroke.Thicker + u2.Stroke.Standard)
            * 2
    local createElement = React.createElement
    local v5 = {Size = UDim2.fromScale(1, 1), onAbsoluteSizeChanged = v3}
    local v6 = {
        Reference = React.createElement(
            View,
            {Size = UDim2.fromOffset(100, 0), onAbsoluteSizeChanged = v4}
        ),
    }
    local createElement_3 = React.createElement
    local v7 = {Size = UDim2.fromOffset(u42, u42), padding = UDim.new(0, v1)}
    local v8 = {
        Scale = React.createElement(
            "UIScale",
            {
                Scale = v2:map(function(a1) -- Line: 71; upvalues: u42 (val); types: a1: number
                    return a1 / u42
                end),
            }
        ),
    }
    local createElement_5 = React.createElement
    local v9 = {
        userId = a1.userId,
        userPresence = a1.userPresence,
        includeProfileFrame = a1.includeProfileFrame,
        size = AvatarSize.Pictogram,
    }
    local backgroundStyle = a1.backgroundStyle or u2.Color.Shift.Shift_200
    v9.backgroundStyle = backgroundStyle
    v9.testId = ("%*--avatar"):format(a1.testId)
    v8.Avatar = createElement_5(Avatar, v9)
    v6.AvatarContainer = createElement_3(View, v7, v8)
    v6.StateLayer = if not a1.controlState then
        nil
    else
        React.createElement(
            View,
            {
                tag = "size-full-full radius-circle",
                ZIndex = 2,
                backgroundStyle = a1.controlState:map(function(a1) -- Line: 88; upvalues: getStateLayerStyle (upval), u2 (val)
                    return getStateLayerStyle(u2, nil, a1)
                end),
                testId = ("%*--state-layer"):format(a1.testId),
            }
        )

    return createElement(View, v5, v6)
end)