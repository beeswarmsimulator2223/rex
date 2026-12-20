-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Components.ItemsList.ListEntry
-- Decompile time: 3.68 ms

local CorePackages = game:GetService("CorePackages")
local Modules = game:GetService("CoreGui").RobloxGui.Modules
local Cryo = require(CorePackages.Packages.Cryo)
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local GetTextSize = require(CorePackages.Workspace.Packages.Style).GetTextSize
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local FFlagFontFaceAX = require(CorePackages.Workspace.Packages.SharedFlags).FFlagFontFaceAX
local RoactFitComponents = require(CorePackages.Packages.AvatarExperienceDeps).RoactFitComponents
local FitTextLabel = RoactFitComponents.FitTextLabel
local withStyle = UIBlox.Style.withStyle
local u58 = Roact.PureComponent:extend("ListEntry")
u58.validateProps = t.strictInterface({
    text = t.string,
    hasBullet = t.boolean,
    layoutOrder = t.integer,
    positionChangedCallback = t.optional(t.callback),
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    forwardRef = t.optional(t.table),
})

function u58.render(a1)
    -- Line: 37
    -- upvalues: withStyle (val), GetTextSize (val), Roact (val), RoactFitComponents (val), normalizeFontFace (val)
    -- upvalues: FitTextLabel (val), FFlagFontFaceAX (val)
    return withStyle(function(a1_2)
        -- Line: 38
        -- upvalues: GetTextSize (upval), a1 (val), Roact (upval), RoactFitComponents (upval), normalizeFontFace (upval)
        -- upvalues: FitTextLabel (upval), FFlagFontFaceAX (upval)
        local Font = a1_2.Font
        local Theme = a1_2.Theme
        local Font_2 = Font.CaptionBody.Font
        local v1 = Font.BaseSize * Font.CaptionBody.RelativeSize
        local X = GetTextSize("• ", v1, a1_2.Tokens.Typography.BodySmall.Font, Vector2.new(10000, 10000)).X
        local forwardRef = a1.props.forwardRef
        local createElement = Roact.createElement
        local FitFrameVertical = RoactFitComponents.FitFrameVertical
        local v2 = {
            width = UDim.new(1, 0),
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            BackgroundTransparency = 1,
            LayoutOrder = a1.props.layoutOrder,
        }
        v2[Roact.Change.AbsolutePosition] = a1.props.positionChangedCallback
        v2.NextSelectionLeft = a1.props.NextSelectionLeft
        v2.NextSelectionRight = a1.props.NextSelectionRight
        v2.NextSelectionUp = a1.props.NextSelectionUp
        v2.NextSelectionDown = a1.props.NextSelectionDown
        v2[Roact.Ref] = forwardRef
        local v3 = {}
        local hasBullet = a1.props.hasBullet
            and Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Text = "• ",
                    LayoutOrder = 1,
                    Size = UDim2.fromOffset(X, v1),
                    FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodySmall.Font),
                    TextSize = v1,
                    TextColor3 = Theme.TextDefault.Color,
                    TextTransparency = Theme.TextDefault.Transparency,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            )
        v3.Bullet = hasBullet
        local createElement_3 = Roact.createElement
        local v4 = {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            width = UDim.new(1, a1.props.hasBullet and -X or 0),
            Text = a1.props.text,
        }
        v4.Font = if not FFlagFontFaceAX then
            Font_2
        else
            normalizeFontFace(a1_2.Tokens.Typography.BodySmall.Font)
        v4.TextSize = v1
        v4.TextColor3 = Theme.TextDefault.Color
        v4.TextTransparency = Theme.TextDefault.Transparency
        v4.TextXAlignment = Enum.TextXAlignment.Left
        v3.Text = createElement_3(FitTextLabel, v4)

        return createElement(FitFrameVertical, v2, v3)
    end)
end

return Roact.forwardRef(function(a1, a2) -- Line: 95; upvalues: Roact (val), u58 (val), Cryo (val)
    return Roact.createElement(
        u58,
        Cryo.Dictionary.join(
            a1,
            {forwardRef = a2}
        )
    )
end)