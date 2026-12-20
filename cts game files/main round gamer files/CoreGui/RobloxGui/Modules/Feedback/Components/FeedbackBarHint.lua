-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Components.FeedbackBarHint
-- Decompile time: 2.00 ms

local CorePackages = game:GetService("CorePackages")
local UIBlox = require(CorePackages.Packages.UIBlox)
local t = require(CorePackages.Packages.t)
local Roact = require(CorePackages.Packages.Roact)
local withStyle = UIBlox.Core.Style.withStyle
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local u28 = game:DefineFastFlag("FeedbackBarHintSizeAdjustment", false)
local v1 = Roact.PureComponent:extend("FeedbackBarHint")
v1.validateProps = t.strictInterface({
    layoutOrder = t.optional(t.integer),
    text = t.string,
    maxWidth = t.optional(t.number),
    hintTextSize = t.optional(t.number),
})

function v1.render(a1) -- Line: 32; upvalues: withStyle (val), Roact (val), StyledTextLabel (val), u28 (val)
    return withStyle(function(a1_2)
        -- Line: 33
        -- upvalues: Roact (upval), a1 (val), StyledTextLabel (upval), u28 (upval)
        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local createElement = Roact.createElement
        local v1 = {
            BackgroundTransparency = 1,
            LayoutOrder = a1.props.layoutOrder,
            AutomaticSize = Enum.AutomaticSize.X,
        }
        local v2 = {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 8),
                }
            ),
        }
        local createElement_3 = Roact.createElement
        local v3 = {
            layoutOrder = 2,
            textSize = a1.props.hintTextSize,
            maxSize = if not a1.props.maxWidth then
                nil
            else
                if not u28 then
                    Vector2.new(a1.props.maxWidth)
                else
                    Vector2.new(1000, a1.props.maxWidth),
            fontStyle = Font.Header2,
            colorStyle = Theme.TextEmphasis,
            automaticSize = if a1.props.maxWidth then nil else Enum.AutomaticSize.X,
            fluidSizing = not not a1.props.maxWidth,
            text = a1.props.text,
            textTruncate = if not a1.props.maxWidth then nil else Enum.TextTruncate.AtEnd,
            textXAlignment = Enum.TextXAlignment.Left,
            textYAlignment = Enum.TextYAlignment.Center,
        }
        v2.FeedbackBarHintText = createElement_3(StyledTextLabel, v3)

        return createElement("Frame", v1, v2)
    end)
end

return v1