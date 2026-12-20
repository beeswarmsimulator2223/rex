-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserTile.UserTile.Components.AvatarPile
-- Decompile time: 7.45 ms

local Parent = script:FindFirstAncestor("UserTile").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local UserLib = require(Parent.UserLib)
local Image = Foundation.Image
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local useCumulativeBackground = Foundation.Hooks.useCumulativeBackground
local UserPresence = Foundation.Enums.UserPresence
local getStandardSizeAvatarHeadShotRbxthumb = UserLib.Utils.getStandardSizeAvatarHeadShotRbxthumb

return function(a1)
    -- Line: 24
    -- upvalues: useTokens (val), getStandardSizeAvatarHeadShotRbxthumb (val), useCumulativeBackground (val)
    -- upvalues: React (val), View (val), Image (val), UserPresence (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = getStandardSizeAvatarHeadShotRbxthumb(a1.primaryUserId)
    local v3 = getStandardSizeAvatarHeadShotRbxthumb(a1.secondUserId)
    local Shift_400 = if not a1.hover then
        v1.Color.Shift.Shift_300
    else
        v1.Color.Shift.Shift_400
    local v4 = useCumulativeBackground(a1.altSurfaceBackground or v1.Color.Surface.Surface_0, Shift_400)
    local createElement = React.createElement
    local v5 = {
        tag = "aspect-1-1 position-center-center anchor-center-center size-full-full",
        ZIndex = a1.ZIndex,
        LayoutOrder = a1.layoutOrder,
    }
    local v6 = {
        AvatarImage1 = React.createElement(
            Image,
            {
                LayoutOrder = 1,
                ZIndex = 2,
                backgroundStyle = v4,
                tag = {["aspect-1-1 radius-circle row position-bottom-left anchor-bottom-left"] = true},
                Size = UDim2.fromScale(0.7, 0.7),
                Image = v2,
            }
        ),
    }
    v6.AvatarImage2 = React.createElement(
        Image,
        {
            LayoutOrder = 2,
            ZIndex = 1,
            backgroundStyle = v4,
            tag = {["aspect-1-1 radius-circle row position-top-right anchor-top-right"] = true},
            Size = UDim2.fromScale(0.7, 0.7),
            Image = v3,
        }
    )
    v6.Icon = if a1.userPresenceType == UserPresence.Active then
        React.createElement(
            Image,
            {
                tag = "bg-surface-100 radius-circle auto-xy position-absolute",
                Image = "component_assets/circle_16",
                Size = UDim2.new(0.125, 4, 0.125, 4),
                Position = UDim2.new(0.8536, v1.Stroke.Thicker, 0.8536, v1.Stroke.Thicker),
                AnchorPoint = Vector2.new(0.5, 0.5),
                stroke = {
                    Thickness = v1.Stroke.Thicker,
                    Color = v1.Color.Surface.Surface_100.Color3,
                },
                imageStyle = v1.Color.System.Success,
            }
        )
    else
        if a1.userPresenceType ~= UserPresence.InExperience then
            nil
        else
            React.createElement(
                Image,
                {
                    tag = "bg-surface-100 radius-circle auto-xy position-absolute",
                    Image = "component_assets/circle_16",
                    Size = UDim2.new(0.125, 4, 0.125, 4),
                    Position = UDim2.new(0.8536, v1.Stroke.Thicker, 0.8536, v1.Stroke.Thicker),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    stroke = {
                        Thickness = v1.Stroke.Thicker,
                        Color = v1.Color.Surface.Surface_100.Color3,
                    },
                    imageStyle = v1.Color.System.Success,
                }
            )

    return createElement(View, v5, v6)
end