-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MediaSelectionPage.FilmstripSlot
-- Decompile time: 11.93 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local Image = Foundation.Image
local View = Foundation.View
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local Badge = Foundation.Badge
local Menu = Foundation.Menu
local BadgeVariant = Foundation.Enums.BadgeVariant
local BadgeShape = Foundation.Enums.BadgeShape
local BadgeSize = Foundation.Enums.BadgeSize
local IconPosition = Foundation.Enums.IconPosition
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local useTokens = Foundation.Hooks.useTokens

require(script.Parent.types)

return function(a1)
    -- Line: 48
    -- upvalues: useLocalization (val), LocalizationStrings (val), useTokens (val), React (val), Menu (val)
    -- upvalues: PopoverSide (val), PopoverAlign (val), View (val), Icon (val), IconName (val), IconSize (val)
    -- upvalues: InputSize (val), Image (val), IconButton (val), Badge (val), IconPosition (val), BadgeVariant (val)
    -- upvalues: BadgeShape (val), BadgeSize (val)
    -- types: a1: table
    local v1, v2, v3, v4
    local video = useLocalization({video = LocalizationStrings.MEDIA_SELECTION_VIDEO}).video
    local v5 = useTokens()
    local Color3 = if not a1.isSelected then
        v5.Color.Stroke.Default.Color3
    else
        v5.Color.Content.Emphasis.Color3
    local Transparency = if not a1.isSelected then
        v5.Color.Stroke.Default.Transparency
    else
        0
    local Thick = if not a1.isSelected then v5.Stroke.Standard else v5.Stroke.Thick

    if not a1.isFilled then
        local createElement = React.createElement
        v4 = {tag = "size-full", isOpen = a1.isMenuOpen or false}
        local menuItems = a1.menuItems or {{items = {}}}
        v4.items = menuItems
        v4.side = PopoverSide.Top
        v4.align = PopoverAlign.Center
        v4.onPressedOutside = a1.onMenuClose
        v4.onActivated = a1.onMenuActivated
        v4.LayoutOrder = a1.LayoutOrder
        local createElement_2 = React.createElement
        v1 = {
            tag = {
                ["radius-large"] = true,
                ["bg-surface-200"] = true,
                ["size-full-2700"] = true,
                ["aspect-1-1"] = a1.aspectRatio == "square",
                ["aspect-16-9"] = a1.aspectRatio == "wide",
            },
        }
        v2 = {
            Stroke = React.createElement(
                "UIStroke",
                {
                    Color = Color3,
                    Transparency = Transparency,
                    Thickness = Thick,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                }
            ),
        }
        local createElement_4 = React.createElement
        v3 = {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 1}
        local Activated = React.Event.Activated
        local onEmptySlotPressed = a1.onEmptySlotPressed
            or function() -- Line: 93
            end
        v3[Activated] = onEmptySlotPressed
        v2.TouchArea = createElement_4("TextButton", v3)
        v2.PlusIcon = React.createElement(
            View,
            {tag = "align-x-center align-y-center", Size = UDim2.fromScale(1, 1)},
            {
                IconElement = React.createElement(
                    Icon,
                    {
                        tag = "auto-xy content-default",
                        name = IconName.PlusSmall,
                        size = IconSize.Medium,
                    }
                ),
            }
        )

        return createElement(Menu, v4, createElement_2(View, v1, v2))
    end

    local createElement_7 = React.createElement
    v4 = {isOpen = a1.isMenuOpen or false}
    local menuItems_2 = a1.menuItems or {{items = {}}}
    v4.items = menuItems_2
    v4.side = PopoverSide.Top
    v4.align = PopoverAlign.Center
    v4.onPressedOutside = a1.onMenuClose
    v4.onActivated = a1.onMenuActivated
    v4.size = InputSize.Medium
    v4.LayoutOrder = a1.LayoutOrder
    local createElement_8 = React.createElement
    v1 = {
        tag = {
            ["radius-large"] = true,
            ["size-full-2700"] = true,
            ["aspect-1-1"] = a1.aspectRatio == "square",
            ["aspect-16-9"] = a1.aspectRatio == "wide",
        },
        LayoutOrder = a1.LayoutOrder,
    }
    v2 = {
        Stroke = React.createElement(
            "UIStroke",
            {
                Color = Color3,
                Transparency = Transparency,
                Thickness = Thick,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }
        ),
    }
    local createElement_10 = React.createElement
    v3 = {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 2}
    v3[React.Event.Activated] = a1.onSelect
    v2.TouchArea = createElement_10("TextButton", v3)
    v2.ImageClip = if a1.isLoading then
        React.createElement(
            View,
            {tag = "size-full radius-large bg-surface-200"}
        )
    else
        if not a1.assetSource then
            if not a1.assetSource then
                nil
            else
                React.createElement(
                    View,
                    {tag = "size-full radius-large clip"},
                    {
                        Thumbnail = React.createElement(
                            Image,
                            {
                                tag = "size-full radius-large",
                                Image = a1.assetSource,
                                ScaleType = Enum.ScaleType.Crop,
                            }
                        ),
                    }
                )
        else
            if a1.mediaType == "video" then
                React.createElement(
                    "VideoFrame",
                    {
                        Looped = false,
                        Playing = false,
                        Volume = 0,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.fromScale(1, 1),
                        Video = a1.assetSource,
                    },
                    {
                        UICorner = React.createElement(
                            "UICorner",
                            {CornerRadius = UDim.new(0, 12)}
                        ),
                    }
                )
            else
                if not a1.assetSource then
                    nil
                else
                    React.createElement(
                        View,
                        {tag = "size-full radius-large clip"},
                        {
                            Thumbnail = React.createElement(
                                Image,
                                {
                                    tag = "size-full radius-large",
                                    Image = a1.assetSource,
                                    ScaleType = Enum.ScaleType.Crop,
                                }
                            ),
                        }
                    )
    v2.EditButton = if not a1.isSelected or not a1.onEditPressed then
        nil
    else
        React.createElement(
            View,
            {
                tag = "auto-xy radius-circle bg-over-media-0 padding-xxsmall",
                ZIndex = 3,
                Position = UDim2.new(1, -v5.Gap.Small, 0, v5.Gap.Small),
                AnchorPoint = Vector2.new(1, 0),
            },
            {
                Button = React.createElement(
                    IconButton,
                    {
                        icon = IconName.Pencil,
                        size = InputSize.XSmall,
                        onActivated = a1.onEditPressed,
                    }
                ),
            }
        )
    v2.VideoBadge = if a1.mediaType ~= "video" then
        nil
    else
        React.createElement(
            Badge,
            {
                ZIndex = 3,
                Position = UDim2.fromOffset(v5.Gap.Small, v5.Gap.Small),
                icon = {name = IconName.PlaySmall, position = IconPosition.Left},
                text = video,
                variant = BadgeVariant.OverMedia,
                shape = BadgeShape.Pill,
                size = BadgeSize.Small,
            }
        )

    return createElement_7(Menu, v4, createElement_8(View, v1, v2))
end