-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.PlainText
-- Decompile time: 2.88 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local ChatBubbleContainer = require(script.Parent.ChatBubbleContainer)
local Roact = dependencies.Roact
local withStyle = dependencies.UIBlox.Style.withStyle
local FitTextLabel = dependencies.RoactFitComponents.FitTextLabel
local v1 = Roact.PureComponent:extend("PlainText")
local v2 = {
    text = "",
    maxWidth = 0,
    innerPadding = 0,
    isIncoming = false,
    hasTail = false,
    LayoutOrder = 0,
    isPending = false,
}

v2[Roact.Change.AbsoluteSize] = function() -- Line: 17
end

v1.defaultProps = v2

function v1.render(a1)
    -- Line: 20
    -- upvalues: withStyle (val), Roact (val), ChatBubbleContainer (val), FitTextLabel (val)
    return withStyle(function(a1_2)
        -- Line: 21
        -- upvalues: a1 (val), Roact (upval), ChatBubbleContainer (upval), FitTextLabel (upval)
        local maxWidth = a1.props.maxWidth
        local innerPadding = a1.props.innerPadding
        local v1 = math.max(0, maxWidth - innerPadding)
        local Body = a1_2.Font.Body
        local v2 = a1_2.Font.BaseSize * Body.RelativeSize
        local createElement = Roact.createElement
        local v3 = ChatBubbleContainer
        local v4 = {
            isIncoming = a1.props.isIncoming,
            hasTail = a1.props.hasTail,
            isPending = a1.props.isPending,
            padding = innerPadding,
            LayoutOrder = a1.props.LayoutOrder,
        }
        v4[Roact.Change.AbsoluteSize] = a1.props[Roact.Change.AbsoluteSize]
        local v5 = {}
        local createElement_2 = Roact.createElement
        local v6 = {
            BackgroundTransparency = 1,
            Text = a1.props.text,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = a1_2.Theme.TextEmphasis.Color,
            width = FitTextLabel.Width.FitToText,
            maximumWidth = v1,
        }
        local font = a1.props.font or Body.Font
        v6.Font = font
        v6.TextSize = a1.props.textSize or v2
        v6.TextTransparency = a1.props.isPending and a1_2.Theme.TextMuted.Transparency
            or 0
        v6.TextYAlignment = Enum.TextYAlignment.Top
        v5.textContent = createElement_2(FitTextLabel, v6)

        return createElement(v3, v4, v5)
    end)
end

return v1