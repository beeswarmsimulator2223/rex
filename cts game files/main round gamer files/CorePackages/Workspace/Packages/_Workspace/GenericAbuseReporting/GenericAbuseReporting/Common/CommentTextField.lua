-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Common.CommentTextField
-- Decompile time: 4.54 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = (require(Parent.Foundation)).Utility.normalizeFontFace
local useCursor = UIBlox.App.SelectionCursor.useCursor
local useStyle = UIBlox.Core.Style.useStyle

return function(a1)
    -- Line: 25
    -- upvalues: React (val), useCursor (val), useStyle (val), normalizeFontFace (val)
    -- types: a1: table
    local u4, u5 = React.useState("")
    local v1 = useCursor()
    local v2 = useStyle()
    local BaseSize = v2.Font.BaseSize
    local Theme = v2.Theme
    local v3 = React.useCallback(function(a1_2)
        -- Line: 32
        -- upvalues: u5 (val), a1 (val), u4 (val)
        -- types: a1_2: userdata
        local Text = a1_2.Text

        if not a1_2.TextFits then
            a1_2.Text = u4
            return
        end

        u5(Text)
        a1.onUpdate(Text)
    end)
    local createElement = React.createElement
    local v4 = {Size = UDim2.new(1, 0, 0, 60)}
    local backgroundTransparency = if a1.backgroundTransparency == nil then
        v2.Theme.BackgroundDefault.Transparency
    else
        a1.backgroundTransparency
    v4.BackgroundTransparency = backgroundTransparency
    local backgroundColor3 = a1.backgroundColor3 or v2.Theme.BackgroundDefault.Color
    v4.BackgroundColor3 = backgroundColor3
    v4.LayoutOrder = a1.layoutOrder
    v4.AutomaticSize = Enum.AutomaticSize.Y
    local v5 = {
        UIPadding = React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10),
                PaddingTop = UDim.new(0, 10),
                PaddingBottom = UDim.new(0, 10),
            }
        ),
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, 8)}
        ),
    }
    local createElement_4 = React.createElement
    local v6 = {
        Size = UDim2.new(1, 0, 0, 40),
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = UDim2.new(0, 0, 0, 0),
        AnchorPoint = Vector2.new(0, 0),
    }
    local backgroundColor3_2 = a1.backgroundColor3 or Theme.BackgroundDefault.Color
    v6.BackgroundColor3 = backgroundColor3_2
    v6.PlaceholderText = a1.placeholderText
    v6.FontFace = normalizeFontFace(v2.Tokens.Typography.BodyLarge.Font)
    v6.SelectionImageObject = v1
    v6.Text = a1.text
    v6.TextSize = BaseSize
    v6.TextColor3 = Theme.TextDefault.Color
    v6.TextTransparency = Theme.TextDefault.Transparency
    local textXAlignment = a1.textXAlignment or Enum.TextXAlignment.Left
    v6.TextXAlignment = textXAlignment
    local textYAlignment = a1.textYAlignment or Enum.TextYAlignment.Top
    v6.TextYAlignment = textYAlignment
    v6.BackgroundTransparency = 1
    v6.BorderSizePixel = 0
    v6.LayoutOrder = 1
    v6.RichText = false
    v6.MultiLine = true
    v6.TextWrapped = true
    v6.TextTruncate = Enum.TextTruncate.SplitWord
    v6.ClearTextOnFocus = false
    v6.OverlayNativeInput = true
    v6.ClipsDescendants = true
    v6.Interactable = a1.interactable
    v6[React.Change.Text] = v3
    v5.CommentField = createElement_4("TextBox", v6)

    return createElement("Frame", v4, v5)
end