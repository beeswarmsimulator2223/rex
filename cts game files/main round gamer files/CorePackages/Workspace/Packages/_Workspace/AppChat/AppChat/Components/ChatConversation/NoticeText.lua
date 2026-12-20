-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.NoticeText
-- Decompile time: 4.62 ms

local TextService = game:GetService("TextService")
local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Roact = require(Parent.Roact)
local v1 = Roact.PureComponent:extend("NoticeText")
local v2 = {
    AnchorPoint = Vector2.new(0, 0),
    Font = Enum.Font.Gotham,
    HorizontalAlignment = Enum.HorizontalAlignment.Left,
    LayoutOrder = 1,
    Position = UDim2.new(0, 0, 0, 0),
    Text = "PLACEHOLDER Not everyone in this chat can see your message.",
    TextColor3 = nil,
    TextSize = 17,
    TextTransparency = nil,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
}

v2[Roact.Change.AbsoluteSize] = function() -- Line: 22
end

v2.margin = {top = 0, left = 0, right = 0, bottom = 0}
v2.maxWidth = 0
v2.width = UDim.new(1, 0)
v1.defaultProps = v2

function v1.render(a1) -- Line: 34; upvalues: TextService (val), Roact (val)
    local v1 = math.max(0, a1.props.maxWidth - (a1.props.margin.left + a1.props.margin.right))
    local TextSize_2 = TextService:GetTextSize(a1.props.Text, a1.props.TextSize, a1.props.Font, (Vector2.new(v1, (1 / 0))))
    local createElement = Roact.createElement
    local v2 = {
        AnchorPoint = a1.props.AnchorPoint,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = a1.props.LayoutOrder,
        Position = a1.props.Position,
    }
    v2[Roact.Change.AbsoluteSize] = a1.props[Roact.Change.AbsoluteSize]
    v2.AutomaticSize = Enum.AutomaticSize.Y
    v2.Size = UDim2.new(a1.props.width, UDim.new(0, 0))

    return createElement(
        "Frame",
        v2,
        {
            Layout = Roact.createElement(
                "UIListLayout",
                {HorizontalAlignment = a1.props.HorizontalAlignment}
            ),
            Padding = Roact.createElement(
                "UIPadding",
                {
                    PaddingBottom = UDim.new(0, a1.props.margin.bottom),
                    PaddingRight = UDim.new(0, a1.props.margin.right),
                    PaddingLeft = UDim.new(0, a1.props.margin.left),
                    PaddingTop = UDim.new(0, a1.props.margin.top),
                }
            ),
            NoticeText = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Font = a1.props.Font,
                    Text = a1.props.Text,
                    TextColor3 = a1.props.TextColor3,
                    TextSize = a1.props.TextSize,
                    TextTransparency = a1.props.TextTransparency,
                    TextWrapped = a1.props.TextWrapped,
                    TextXAlignment = a1.props.TextXAlignment,
                    TextYAlignment = a1.props.TextYAlignment,
                    Size = UDim2.fromOffset(math.ceil(TextSize_2.X), (math.ceil(TextSize_2.Y))),
                },
                {
                    SizeConstraint = Roact.createElement(
                        "UISizeConstraint",
                        {MaxSize = Vector2.new(v1, (1 / 0))}
                    ),
                }
            ),
        }
    )
end

return v1