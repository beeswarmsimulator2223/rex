-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.DisclaimerLinkButtons
-- Decompile time: 3.93 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useDesignTokens = require(Parent.Style).useDesignTokens
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useStyle = UIBlox.Core.Style.useStyle
local useSelectionCursor = UIBlox.App.SelectionImage.useSelectionCursor
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel

local function u34(a1, a2, a3) -- Line: 40
    if a1 == Enum.FillDirection.Horizontal then
        return {CellSize = UDim2.new(0.5, -a3, 0, a2)}
    end

    return {CellSize = UDim2.new(1, 0, 0, a2)}
end

local function u35(a1)
    -- Line: 52
    -- upvalues: useStyle (val), useDesignTokens (val), useSelectionCursor (val), CursorKind (val), React (val)
    -- upvalues: StyledTextLabel (val), ImageSetLabel (val), Images (val)
    -- types: a1: table
    local v1 = useStyle()
    local v2 = useDesignTokens()
    local v3 = useSelectionCursor(CursorKind.RoundedRect)
    local v4 = v2.Size.Size_1400 or 80
    local v5 = v2.Size.Size_700 or 42
    local createElement = React.createElement
    local v6 = {
        AutoButtonColor = false,
        Size = UDim2.new(1, 0, 0, v4),
        BackgroundTransparency = 1,
        LayoutOrder = a1.layoutOrder,
    }
    v6[React.Event.Activated] = a1.activated
    v6.SelectionImageObject = v3

    return createElement(
        "ImageButton",
        v6,
        {
            padding = React.createElement(
                "UIPadding",
                {PaddingLeft = UDim.new(0, 36), PaddingRight = UDim.new(0, 36)}
            ),
            ButtonText = React.createElement(
                StyledTextLabel,
                {
                    layoutOrder = 1,
                    text = a1.text,
                    automaticSize = Enum.AutomaticSize.X,
                    size = UDim2.new(1, 0, 0, v4),
                    textXAlignment = Enum.TextXAlignment.Left,
                    fontStyle = v1.Font.Header1,
                    colorStyle = v1.Theme.TextDefault,
                }
            ),
            LinkIconImage = React.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    ImageTransparency = 0,
                    Size = UDim2.new(0, v5, 0, v5),
                    Position = UDim2.new(1, 0, 0.5, 0),
                    AnchorPoint = Vector2.new(1, 0.5),
                    ScaleType = Enum.ScaleType.Fit,
                    Image = Images["icons/navigation/externallink_medium"],
                    ImageColor3 = v1.Theme.UIEmphasis.Color,
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 95
    -- upvalues: useDesignTokens (val), u34 (val), React (val), u35 (val)
    -- types: a1: table
    local v1 = useDesignTokens()
    local v2 = v1.Size.Size_1400 or 80
    local v3 = v1.Size.Size_300 or 18
    local fillDirection = a1.fillDirection or Enum.FillDirection.Vertical

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Selectable = false,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.fromScale(1, 0),
            LayoutOrder = a1.layoutOrder,
        },
        {
            gridlayout = React.createElement(
                "UIGridLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = fillDirection,
                    CellPadding = UDim2.new(0, v3, 0, v3),
                    CellSize = (u34(fillDirection, v2, v3)).CellSize,
                }
            ),
            ButtonTos = React.createElement(
                u35,
                {layoutOrder = 1, text = a1.textTos, activated = a1.activatedTos}
            ),
            ButtonPrivacy = React.createElement(
                u35,
                {layoutOrder = 2, text = a1.textPrivacy, activated = a1.activatedPrivacy}
            ),
        }
    )
end