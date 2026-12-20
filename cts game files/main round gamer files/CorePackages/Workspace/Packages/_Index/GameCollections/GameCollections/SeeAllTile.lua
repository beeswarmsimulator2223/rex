-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.SeeAllTile
-- Decompile time: 3.02 ms

local Parent = script:FindFirstAncestor("GameCollections").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local Images = UIBlox.App.ImageSet.Images
local useCursor = UIBlox.App.SelectionCursor.useCursor
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useDesignTokens = (require(Parent.Style)).useDesignTokens
local useTokens = Foundation.Hooks.useTokens
local FFlagSduiComponentsUseFoundationTokens = (require(Parent.SharedFlags)).FFlagSduiComponentsUseFoundationTokens
local u41 = Images["icons/navigation/pushRight"]

function SeeAllTile(a1)
    -- Line: 31
    -- upvalues: FFlagSduiComponentsUseFoundationTokens (val), useTokens (val), useDesignTokens (val)
    -- upvalues: useLocalization (val), useCursor (val), u41 (val), React (val), ImageSetLabel (val)
    -- upvalues: normalizeFontFace (val)
    -- types: a1: table
    local v1
    local size = a1.size
    local layoutOrder = a1.layoutOrder
    local v2 = useLocalization({seeAll = "Feature.Home.ActionSeeAll"})
    local v3 = UDim.new(0, (if not FFlagSduiComponentsUseFoundationTokens then useDesignTokens() else useTokens()).Size.Size_200)
    local v4 = useCursor(v3)
    local TitleLarge = v1.Typography.TitleLarge
    local Color3 = v1.Color.Content.Emphasis.Color3
    local Color3_2 = v1.Color.Content.Emphasis.Color3
    local Transparency = v1.Color.Content.Emphasis.Transparency
    local title = a1.title or v2.seeAll
    local icon = a1.icon or u41
    local Size_900 = v1.Size.Size_900
    local createElement = React.createElement
    local v5 = {
        AutoButtonColor = false,
        Text = "",
        Size = size,
        LayoutOrder = layoutOrder,
        BackgroundTransparency = v1.Color.Surface.Surface_300.Transparency,
        BackgroundColor3 = v1.Color.Surface.Surface_300.Color3,
    }
    v5[React.Event.Activated] = a1.onActivated
    v5.SelectionImageObject = v4

    return createElement(
        "TextButton",
        v5,
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = v3}
            ),
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, v1.Size.Size_100),
                }
            ),
            Icon = React.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromOffset(Size_900, Size_900),
                    Image = icon,
                    ImageColor3 = Color3_2,
                    ImageTransparency = Transparency,
                }
            ),
            Title = React.createElement(
                "TextLabel",
                {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    Text = title,
                    Size = UDim2.new(1, 0, 0, TitleLarge.FontSize),
                    TextXAlignment = Enum.TextXAlignment.Center,
                    FontFace = normalizeFontFace(TitleLarge.Font),
                    TextSize = TitleLarge.FontSize,
                    TextColor3 = Color3,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            ),
        }
    )
end

return SeeAllTile