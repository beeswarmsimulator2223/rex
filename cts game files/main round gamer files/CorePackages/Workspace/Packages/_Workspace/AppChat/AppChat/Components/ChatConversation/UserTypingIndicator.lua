-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.UserTypingIndicator
-- Decompile time: 6.52 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Roact = require(Parent.Roact)
local withStyle = require(Parent.UIBlox).Style.withStyle
local Otter = require(Parent.Otter)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local MessageCharacterLimit = require(script.Parent.MessageCharacterLimit)
local v1 = Roact.PureComponent:extend("UserTypingIndicator")
local u41 = {dampingRatio = 1.5, frequency = 1.6}
v1.defaultProps = {
    LayoutOrder = 1,
    ZIndex = 1,
    oneUserTyping = "PLACEHOLDER {DISPLAY_NAME} is typing...",
    twoUsersTyping = "PLACEHOLDER {DISPLAY_NAME_1} and {DISPLAY_NAME_2} are typing...",
    severalUsersTyping = "PLACEHOLDER Several users are typing...",
    height = 40,
    AnchorPoint = Vector2.new(0, 0),
    Position = UDim2.new(0, 0, 0, 0),
    usersTyping = {},
    maxCharacterLength = MessageCharacterLimit,
}

function v1.init(a1) -- Line: 35; upvalues: Roact (val), Otter (val), u41 (val)
    function a1.getDisplayText() -- Line: 36; upvalues: a1 (val)
        if a1.props.usersTyping then
            if #a1.props.usersTyping == 1 then
                return a1.props.oneUserTyping
            end

            if #a1.props.usersTyping == 2 then
                return a1.props.twoUsersTyping
            end

            if #a1.props.usersTyping > 2 then
                return a1.props.severalUsersTyping
            end
        end

        return ""
    end

    local v1, v2 = Roact.createBinding(1)
    a1.motor = Otter.createSingleMotor(1)

    a1.motor:start()
    a1.motor:onStep(v2)

    a1.animationProgress = v1

    function a1.updateAnimationGoal() -- Line: 57; upvalues: a1 (val), Otter (upval), u41 (upval)
        local v1 = if not (#a1.props.usersTyping > 0) then 1 else 0
        local v2 = u41

        a1.motor:setGoal((Otter.spring(v1, v2)))
    end

    a1.updateAnimationGoal()
end

function v1.didUpdate(a1, a2, a3) -- Line: 65
    if #a2.usersTyping ~= #a1.props.usersTyping then
        a1.updateAnimationGoal()
    end
end

function v1.render(a1)
    -- Line: 71
    -- upvalues: withStyle (val), Roact (val), ImageSetLabel (val), Images (val), normalizeFontFace (val)
    return withStyle(function(a1_2)
        -- Line: 72
        -- upvalues: Roact (upval), a1 (val), ImageSetLabel (upval), Images (upval), normalizeFontFace (upval)
        local Font = a1_2.Font
        return Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                AnchorPoint = a1.props.AnchorPoint,
                LayoutOrder = a1.props.LayoutOrder,
                Position = a1.props.Position,
                Size = UDim2.new(1, 0, 0, a1.props.height),
                ZIndex = a1.props.ZIndex,
            },
            {
                Layout = Roact.createElement(
                    "UIListLayout",
                    {
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    }
                ),
                Padding = Roact.createElement(
                    "UIPadding",
                    {PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4)}
                ),
                ImageContainer = Roact.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(0.9, 0, 1, 0),
                        BackgroundColor3 = a1_2.Theme.NavigationBar.Color,
                        BorderColor3 = a1_2.Theme.Divider.Color,
                        ScaleType = Enum.ScaleType.Slice,
                        SliceCenter = Rect.new(8, 8, 9, 9),
                        Image = Images["component_assets/circle_17"],
                        ImageColor3 = a1_2.Theme.BackgroundUIDefault.Color,
                        ImageTransparency = a1.animationProgress:map(function(a1) -- Line: 106
                            return a1
                        end),
                        Position = a1.animationProgress:map(function(a1) -- Line: 109
                            return UDim2.new(0, 0, a1, 0)
                        end),
                    },
                    {
                        Layout = Roact.createElement(
                            "UIListLayout",
                            {
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                FillDirection = Enum.FillDirection.Horizontal,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                            }
                        ),
                        Padding = Roact.createElement(
                            "UIPadding",
                            {
                                PaddingLeft = UDim.new(0, 12),
                                PaddingTop = UDim.new(0, 4),
                                PaddingBottom = UDim.new(0, 4),
                                PaddingRight = UDim.new(0, 12),
                            }
                        ),
                        TextLabel = Roact.createElement(
                            "TextLabel",
                            {
                                BackgroundTransparency = 1,
                                Text = a1.getDisplayText(),
                                TextSize = Font.BaseSize * Font.Footer.RelativeSize,
                                FontFace = normalizeFontFace(a1_2.Tokens.Typography.CaptionSmall.Font),
                                TextColor3 = a1_2.Theme.TextMuted.Color,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                TextYAlignment = Enum.TextYAlignment.Center,
                                TextTransparency = a1.animationProgress:map(function(a1) -- Line: 135
                                    return a1
                                end),
                            }
                        ),
                    }
                ),
            }
        )
    end)
end

function v1.willUnmount(a1) -- Line: 144
    if a1.motor then
        a1.motor:destroy()
    end
end

return v1