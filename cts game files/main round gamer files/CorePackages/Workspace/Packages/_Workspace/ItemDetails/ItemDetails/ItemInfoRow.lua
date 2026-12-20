-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ItemDetails.ItemDetails.ItemInfoRow
-- Decompile time: 11.50 ms

local Parent = script:FindFirstAncestor("ItemDetails").Parent
local React = require(Parent.React)
local Focusable = (require(Parent.RoactGamepad)).Focusable
local VerifiedBadges = require(Parent.VerifiedBadges)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local Skeleton = Foundation.Skeleton
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle
local useSelectionCursor = UIBlox.App.SelectionImage.useSelectionCursor
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local u41 = Images["icons/navigation/pushRight_small"] or "LuaApp/icons/GameDetails/navigation/pushRight_small"
local u45 = Vector2.new(14, 14)
local u51 = UDim2.new(0.3, 0, 0.8, 0)

return (React.forwardRef(function(a1, a2)
    -- Line: 48
    -- upvalues: useStyle (val), useSelectionCursor (val), CursorKind (val), u45 (val), Focusable (val), React (val)
    -- upvalues: normalizeFontFace (val), VerifiedBadges (val), Skeleton (val), u51 (val), ImageSetLabel (val)
    -- upvalues: u41 (val)
    -- types: a1: table
    local v1, v2
    local LayoutOrder = a1.LayoutOrder
    local infoName = a1.infoName
    local infoData = a1.infoData
    local onActivate = a1.onActivate
    local hasVerifiedBadge = a1.hasVerifiedBadge
    local isLoading = a1.isLoading
    local v3 = useStyle()
    local Theme = v3.Theme
    local Font = v3.Font
    local v4 = useSelectionCursor(CursorKind.RoundedRect)
    local Color = Theme.TextEmphasis.Color
    local v5 = Font.BaseSize * Font.Body.RelativeSize
    local v6 = -11 - u45.X
    local ImageButton = if not (a2 ~= nil) then "ImageButton" else Focusable.ImageButton
    local createElement = React.createElement
    local v7 = {BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = LayoutOrder}
    v7.Size = UDim2.new(1, 0, 0, if not a1.hideDivider then 53 else 52)
    v7[React.Event.Activated] = onActivate
    v7.NextSelectionUp = a1.NextSelectionUp
    v7.NextSelectionDown = a1.NextSelectionDown
    v7.NextSelectionLeft = a1.NextSelectionLeft
    v7.NextSelectionRight = a1.NextSelectionRight
    v7.ref = a2
    v7.SelectionImageObject = v1 and v4 or nil
    v7.Selectable = a1.Selectable
    local v8 = {}
    local createElement_2 = React.createElement
    local v9 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, if not a1.hideDivider then -1 else 0),
    }
    local v10 = {}
    local createElement_3 = React.createElement
    local v11 = {
        BackgroundTransparency = 1,
        FontFace = normalizeFontFace(v3.Tokens.Typography.BodyLarge.Font),
        Size = UDim2.new(0.5, 0, 1, 0),
        Text = infoName,
        TextColor3 = Theme.TextDefault.Color,
        TextSize = v5,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
    }
    v10.InfoNameTextLabel = createElement_3("TextLabel", v11)
    local v12 = not isLoading and hasVerifiedBadge

    if v12 then
        local createElement_4 = React.createElement
        local EmojiWrapper = VerifiedBadges.EmojiWrapper
        v11 = {emoji = VerifiedBadges.emoji.verified}
        local Font_2 = if not onActivate then Font.Body.Font else Font.Header2.Font
        v11.font = Font_2
        v11.anchorPoint = Vector2.new(1, 0)
        v11.position = UDim2.new(1, if not onActivate then 0 else v6, 0, 0)
        v11.size = UDim2.new(0.5, 0, 1, 0)
        v11.automaticSize = Enum.AutomaticSize.None
        v11.horizontalAlignment = Enum.HorizontalAlignment.Right
        v11.verticalAlignment = Enum.VerticalAlignment.Center
        v2 = {}
        local createElement_5 = React.createElement
        local v13 = {
            BackgroundTransparency = 1,
            FontFace = normalizeFontFace(if not onActivate then v3.Tokens.Typography.BodyLarge.Font else v3.Tokens.Typography.TitleLarge.Font),
            Size = UDim2.new(0, 0, 1, 0),
            Text = infoData,
        }
        local Color_2 = if not onActivate then
            Theme.TextDefault.Color
        else
            Theme.TextEmphasis.Color
        v13.TextColor3 = Color_2
        v13.TextSize = v5
        v13.TextTruncate = Enum.TextTruncate.AtEnd
        v13.TextScaled = a1.TextScaled
        v13.AutomaticSize = Enum.AutomaticSize.X
        v13.TextXAlignment = Enum.TextXAlignment.Left
        v2.InfoDataTextLabel = createElement_5("TextLabel", v13)
        v12 = createElement_4(EmojiWrapper, v11, v2)
    end

    v10.InfoDataWithEmoji = v12
    v12 = not isLoading and not hasVerifiedBadge

    if v12 then
        local createElement_6 = React.createElement
        v11 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, if not onActivate then 0 else v6, 0, 0),
            FontFace = normalizeFontFace(if not onActivate then v3.Tokens.Typography.BodyLarge.Font else v3.Tokens.Typography.TitleLarge.Font),
            Size = UDim2.new(0.5, 0, 1, 0),
            Text = infoData,
        }
        local Color_3 = if not onActivate then
            Theme.TextDefault.Color
        else
            Theme.TextEmphasis.Color
        v11.TextColor3 = Color_3
        v11.TextSize = v5
        v11.TextTruncate = Enum.TextTruncate.AtEnd
        v11.TextScaled = a1.TextScaled
        v11.TextXAlignment = Enum.TextXAlignment.Right
        v11.TextYAlignment = Enum.TextYAlignment.Center
        v2 = {}
        local TextScaled = a1.TextScaled
            and React.createElement(
                "UITextSizeConstraint",
                {MaxTextSize = v5}
            )
        v2.TextSizeConstraint = TextScaled
        v12 = createElement_6("TextLabel", v11, v2)
    end

    v10.InfoDataTextLabel = v12
    v10.LoadingShimmer = isLoading
        and React.createElement(
            Skeleton,
            {
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0),
                Size = u51,
            }
        )
    v10.LinkIcon = onActivate
        and React.createElement(
            ImageSetLabel,
            {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0),
                Size = UDim2.fromOffset(u45.X, u45.Y),
                Image = u41,
                ImageColor3 = Color,
            }
        )
    v8.Container = createElement_2("Frame", v9, v10)
    v8.Divider = not a1.hideDivider
        and React.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                BackgroundColor3 = Theme.Divider.Color,
                BackgroundTransparency = Theme.Divider.Transparency,
                Size = UDim2.new(1, 0, 0, 1),
                Position = UDim2.new(0, 0, 1, -1),
            }
        )

    return createElement(ImageButton, v7, v8)
end))