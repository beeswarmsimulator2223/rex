-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserTile.UserTile.Components.Avatar
-- Decompile time: 7.78 ms

local UserTile = script:FindFirstAncestor("UserTile")
local Parent = UserTile.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local UserLib = require(Parent.UserLib)
local useTokens = Foundation.Hooks.useTokens
local UserPresence = Foundation.Enums.UserPresence
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local Icon = Foundation.Icon
local Image = Foundation.Image
local View = Foundation.View
local getStandardSizeAvatarHeadShotRbxthumb = UserLib.Utils.getStandardSizeAvatarHeadShotRbxthumb
local FFlagUserTileShowShimmerWhenLoading = require(UserTile.Flags.FFlagUserTileShowShimmerWhenLoading)

return function(a1)
    -- Line: 32
    -- upvalues: FFlagUserTileShowShimmerWhenLoading (val), getStandardSizeAvatarHeadShotRbxthumb (val), useTokens (val)
    -- upvalues: React (val), View (val), Image (val), Icon (val), IconVariant (val), IconSize (val), UserPresence (val)
    -- types: a1: table
    local v1 = a1.includeProfileFrame ~= false
    local avatarThumbnailUrl = if not FFlagUserTileShowShimmerWhenLoading then
        getStandardSizeAvatarHeadShotRbxthumb(a1.userId, v1)
    else
        if not a1.avatarThumbnailUrl then
            getStandardSizeAvatarHeadShotRbxthumb(a1.userId, v1)
        else
            a1.avatarThumbnailUrl
    local v2 = useTokens()
    local Shift_400 = if not a1.hover then
        v2.Color.Shift.Shift_300
    else
        v2.Color.Shift.Shift_400
    local createElement = React.createElement
    local v3 = {
        tag = "aspect-1-1 position-center-center anchor-center-center size-full-full",
        ZIndex = a1.ZIndex,
        LayoutOrder = a1.layoutOrder,
    }
    local v4 = {
        Backplate = if not a1.backplateStyle then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "position-center-center anchor-center-center radius-circle",
                    ZIndex = 0,
                    backgroundStyle = a1.backplateStyle,
                    Size = UDim2.new(1, 14, 1, 14),
                }
            ),
    }
    v4.AvatarThumbnail = React.createElement(
        View,
        {tag = "size-full position-center-center anchor-center-center"},
        {
            AvatarImage = React.createElement(
                Image,
                {
                    LayoutOrder = 1,
                    tag = "size-full aspect-1-1 radius-circle align-x-center align-y-center row position-center-center anchor-center-center",
                    ZIndex = 3,
                    backgroundStyle = Shift_400,
                    Image = avatarThumbnailUrl,
                }
            ),
            GradientOverlay = if not a1.overlayIcon then
                nil
            else
                React.createElement(
                    View,
                    {
                        tag = "position-center-center anchor-center-center size-full aspect-1-1 radius-circle",
                        ZIndex = 4,
                        backgroundStyle = v2.Color.Surface.Surface_0,
                    },
                    {
                        Gradient = React.createElement(
                            "UIGradient",
                            {
                                Rotation = 90,
                                Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 1),
                                    NumberSequenceKeypoint.new(0.6027, 1),
                                    NumberSequenceKeypoint.new(0.7682, 0.53),
                                    (NumberSequenceKeypoint.new(1, 0)),
                                }),
                            }
                        ),
                        OverlayIconContainer = React.createElement(
                            View,
                            {
                                tag = "position-bottom-center anchor-bottom-center auto-xy padding-bottom-medium",
                                ZIndex = 5,
                            },
                            {
                                OverlayIcon = React.createElement(
                                    Icon,
                                    {
                                        ZIndex = 5,
                                        name = a1.overlayIcon,
                                        variant = IconVariant.Filled,
                                        size = IconSize.Medium,
                                        style = v2.Color.Content.Emphasis,
                                    }
                                ),
                            }
                        ),
                    }
                ),
        }
    )
    v4.Icon = if a1.userPresenceType == UserPresence.Active then
        React.createElement(
            Image,
            {
                tag = "bg-surface-100 radius-circle auto-xy position-absolute",
                Image = "component_assets/circle_16",
                ZIndex = 5,
                Size = UDim2.new(0.125, 4, 0.125, 4),
                Position = UDim2.new(0.8536, v2.Stroke.Thicker, 0.8536, v2.Stroke.Thicker),
                AnchorPoint = Vector2.new(0.5, 0.5),
                stroke = {
                    Thickness = v2.Stroke.Thicker,
                    Color = v2.Color.Surface.Surface_100.Color3,
                },
                imageStyle = v2.Color.System.Success,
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
                    ZIndex = 5,
                    Size = UDim2.new(0.125, 4, 0.125, 4),
                    Position = UDim2.new(0.8536, v2.Stroke.Thicker, 0.8536, v2.Stroke.Thicker),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    stroke = {
                        Thickness = v2.Stroke.Thicker,
                        Color = v2.Color.Surface.Surface_100.Color3,
                    },
                    imageStyle = v2.Color.System.Success,
                }
            )

    return createElement(View, v3, v4)
end