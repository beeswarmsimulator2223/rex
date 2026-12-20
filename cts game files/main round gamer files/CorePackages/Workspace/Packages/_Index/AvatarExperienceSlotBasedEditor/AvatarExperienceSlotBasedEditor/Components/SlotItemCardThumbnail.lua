-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Components.SlotItemCardThumbnail
-- Decompile time: 4.18 ms

local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local ItemCardThumbnail = require(Parent.AvatarExperienceUIKit).ItemCardComponents.ItemCardThumbnail
local FFlagAXMigrateBuilderIcons = (require(Parent.AvatarExperienceFlags)).FFlagAXMigrateBuilderIcons

return function(a1)
    -- Line: 37
    -- upvalues: useTokens (val), FFlagAXMigrateBuilderIcons (val), Foundation (val), React (val)
    -- upvalues: ItemCardThumbnail (val), Icon (val), IconSize (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = useTokens()
    local name = if not a1.icon then
        Foundation.Enums.IconName.PlusLarge
    else
        if not FFlagAXMigrateBuilderIcons then a1.icon else a1.icon.name
    local variant = if not FFlagAXMigrateBuilderIcons then
        nil
    else
        if not a1.icon then
            Foundation.Enums.IconVariant.Regular
        else
            a1.icon.variant

    if a1.url then
        local createElement = React.createElement
        local v5 = {BackgroundTransparency = 1, ZIndex = 3, Size = UDim2.fromScale(1, 1)}
        v2 = {
            Thumbnail = React.createElement(
                ItemCardThumbnail,
                {url = a1.url}
            ),
        }
        local enableThumbnailOverlay = a1.enableThumbnailOverlay
            and React.createElement(
                "Frame",
                {
                    ZIndex = 2,
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = v4.Color.Surface.Surface_200.Color3,
                    BackgroundTransparency = v4.Color.Common.Shadow.Transparency,
                },
                {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, v4.Radius.Medium)}
                    ),
                }
            )
        v2.Overlay = enableThumbnailOverlay

        return createElement("Frame", v5, v2)
    end

    local createElement_5 = React.createElement
    local Fragment = React.Fragment
    v2 = {}

    if not a1.icon or a1.ignoredUrl then
        v3 = nil
    else
        local createElement_6 = React.createElement
        v1 = {ZIndex = 2}
        local Size = a1.iconFrameStyles and a1.iconFrameStyles.Size
            or UDim2.fromOffset(30, 30)
        v1.Size = Size
        local v6 = if not FFlagAXMigrateBuilderIcons then
            UDim2.new(0.5, 3, 0.5, 3)
        else
            UDim2.new(0.5, 4, 0.5, 4)
        v1.Position = v6
        v1.BackgroundColor3 = v4.Color.Surface.Surface_200.Color3
        v1.BackgroundTransparency = v4.Color.Surface.Surface_200.Transparency
        v6 = {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            ),
        }
        local createElement_8 = React.createElement
        local v7 = {
            name = if not FFlagAXMigrateBuilderIcons then
                "icons/common/plus_heavy_small"
            else
                Foundation.Enums.IconName.PlusLarge,
        }
        local iconSize = a1.iconFrameStyles and a1.iconFrameStyles.iconSize
            or IconSize.Small
        v7.size = iconSize
        v7.AnchorPoint = Vector2.new(0.5, 0.5)
        v7.Position = UDim2.fromScale(0.5, 0.5)
        v6.AddIcon = createElement_8(Icon, v7)
        v3 = createElement_6("Frame", v1, v6)
    end

    v2.AddIconFrame = v3
    local createElement_9 = React.createElement
    v1 = {name = name, variant = variant}
    local Size_800 = if not FFlagAXMigrateBuilderIcons then IconSize.Large else v4.Size.Size_800
    v1.size = Size_800
    v1.AnchorPoint = Vector2.new(0.5, 0.5)
    v1.Position = UDim2.fromScale(0.5, 0.5)
    v1.style = v4.Color.Shift.Shift_400
    v2.SlotIcon = createElement_9(Icon, v1)

    return createElement_5(Fragment, nil, v2)
end