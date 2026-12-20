-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Components.SuggestedItem
-- Decompile time: 5.16 ms

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useDesignTokens = require(Parent.Style).useDesignTokens
local FlexLayout = require(AvatarExperienceSearch.Components.FlexLayout)
local SuggestedItemTypeEnum = require(AvatarExperienceSearch.Enums.SuggestedItemTypeEnum)
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local useSelectionCursor = UIBlox.App.SelectionImage.useSelectionCursor
local CursorKind = UIBlox.App.SelectionImage.CursorKind

local function mapTokens(a1) -- Line: 20
    return {
        barBackgroundColor = a1.Color.Surface.Surface_0.Color3,
        barBackgroundTransparency = a1.Color.Surface.Surface_0.Transparency,
        barHeight = a1.Size.Size_1400,
        iconAndTextInputMargin = a1.Size.Size_400,
        iconOffsetX = a1.Size.Size_100,
        iconContainerSize = a1.Size.Size_800,
        textColorGroup = a1.Color.Content.Emphasis,
        textFontGroup = a1.Typography.BodyLarge,
        textIconColor = a1.Color.Content.Emphasis.Color3,
        textIconTransparency = a1.Color.Content.Emphasis.Transparency,
        textSize = a1.Typography.BodyLarge.FontSize,
        trailingIconSize = a1.Size.Size_400,
        autocompleteIconSize = a1.Size.Size_600,
        recentIconSize = a1.Size.Size_800,
    }
end

local function getIconMap(a1) -- Line: 39; upvalues: Images (val)
    return {
        recent = {icon = Images["icons/menu/recent"], size = a1.recentIconSize},
        autocomplete = {icon = Images["icons/common/search"], size = a1.autocompleteIconSize},
    }
end

local function getDisplayProps(a1, a2) -- Line: 52; upvalues: getIconMap (val), SuggestedItemTypeEnum (val)
    local v1 = getIconMap(a2)
    local icon_2 = nil
    local size = nil

    if a1 == SuggestedItemTypeEnum.Recent then
        return v1.recent.icon, v1.recent.size, true
    end

    if a1 == SuggestedItemTypeEnum.Autocomplete then
        icon_2 = v1.autocomplete.icon
        size = v1.autocomplete.size
    end

    return icon_2, size, false
end

return React.forwardRef(function(a1, a2)
    -- Line: 82
    -- upvalues: useDesignTokens (val), mapTokens (val), getIconMap (val), SuggestedItemTypeEnum (val)
    -- upvalues: useSelectionCursor (val), CursorKind (val), React (val), FlexLayout (val), ImageSetLabel (val)
    -- upvalues: StyledTextLabel (val), ImageSetButton (val), Images (val)
    local v1
    local v2 = useDesignTokens(mapTokens)
    local height = a1.height or v2.barHeight
    local text = a1.text
    local type = a1.type
    local v3 = getIconMap(v2)
    local icon = nil
    local size = nil
    local v4 = false

    if type == SuggestedItemTypeEnum.Recent then
        icon = v3.recent.icon
        size = v3.recent.size
        v4 = true
    elseif type == SuggestedItemTypeEnum.Autocomplete then
        icon = v3.autocomplete.icon
        size = v3.autocomplete.size
    end

    local v5 = size
    v3 = useSelectionCursor(CursorKind.RoundedRect)
    local v6 = useSelectionCursor(CursorKind.RoundedRectNoInset)
    local FontSize = v2.textFontGroup.FontSize
    local createElement = React.createElement
    local v7 = {
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, height),
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = v2.barBackgroundColor,
        BackgroundTransparency = v2.barBackgroundTransparency,
        LayoutOrder = a1.layoutOrder,
        margin = v2.iconOffsetX,
    }
    local createElement_2 = React.createElement
    local v8 = {
        Size = UDim2.new(1, 0, 0, 0),
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        BorderSizePixel = 0,
        AutoButtonColor = false,
    }

    v8[React.Event.Activated] = function() -- Line: 95; upvalues: a1 (val)
        a1.onActivate()
    end

    v8[React.Tag] = "data-testid=AvatarExperienceSearch_SuggestedItem_ImageButton"
    v8.SelectionImageObject = v6
    v8.ref = a2
    v7.flexSlot = createElement_2(
        "ImageButton",
        v8,
        {
            ButtonChildren = React.createElement(
                FlexLayout,
                {
                    reverse = true,
                    margin = v2.iconOffsetX,
                    rigidSlot = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            AnchorPoint = Vector2.new(0, 0.5),
                            Size = UDim2.fromOffset(v2.iconContainerSize, v2.iconContainerSize),
                            Position = UDim2.new(0, 0, 0.5, 0),
                        },
                        {
                            SuggestedItemLeadingIcon = React.createElement(
                                ImageSetLabel,
                                {
                                    BackgroundTransparency = 1,
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    Image = icon,
                                    ImageColor3 = v2.textIconColor,
                                    ImageTransparency = v2.textIconTransparency,
                                    Position = UDim2.new(0.5, 0, 0.5, 0),
                                    Size = UDim2.fromOffset(v5, v5),
                                }
                            ),
                        }
                    ),
                    flexSlot = React.createElement(
                        "Frame",
                        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, height)},
                        {
                            UIListLayout = React.createElement(
                                "UIListLayout",
                                {VerticalAlignment = Enum.VerticalAlignment.Center}
                            ),
                            TextLabel = React.createElement(
                                StyledTextLabel,
                                {
                                    textWrapped = false,
                                    fontStyle = v2.textFontGroup,
                                    colorStyle = v2.textColorGroup,
                                    text = text or "",
                                    textTruncate = Enum.TextTruncate.AtEnd,
                                    textXAlignment = Enum.TextXAlignment.Left,
                                    textYAlignment = Enum.TextYAlignment.Top,
                                    automaticSize = Enum.AutomaticSize.X,
                                    size = UDim2.new(1, 0, 0, FontSize),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )

    if not v4 then
        v1 = nil
    else
        local createElement_9 = React.createElement
        v8 = {
            AnchorPoint = Vector2.new(0, 0.5),
            Image = Images["icons/navigation/close_small"],
            ImageColor3 = v2.textIconColor,
            ImageTransparency = v2.textIconTransparency,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 0, 0.5, 0),
            Size = UDim2.fromOffset(v2.trailingIconSize, v2.trailingIconSize),
        }

        v8[React.Event.Activated] = function() -- Line: 99; upvalues: a1 (val)
            if a1.onTrailingButtonActivate then
                a1.onTrailingButtonActivate()
            end
        end

        v8[React.Tag] = "data-testid=AvatarExperienceSearch_SuggestedItem_TrailingButton"
        v8.SelectionImageObject = v3
        v1 = createElement_9(ImageSetButton, v8)
    end

    v7.rigidSlot = v1

    return createElement(FlexLayout, v7)
end)