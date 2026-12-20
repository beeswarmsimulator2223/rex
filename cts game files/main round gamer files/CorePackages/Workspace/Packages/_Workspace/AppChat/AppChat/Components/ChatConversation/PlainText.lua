-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.PlainText
-- Decompile time: 13.37 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ChatBubbleContainer = require(script.Parent.Bubble.ChatBubbleContainer)
local React = require(Parent.React)
local GetTextSize = require(Parent.Style).GetTextSize
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local Cryo = require(Parent.Cryo)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local FFlagAppChatEnableAutotranslation = require(AppChat.Flags.FFlagAppChatEnableAutotranslation)
local Foundation = require(Parent.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local View = Foundation.View
local Text = Foundation.Text
local Divider = Foundation.Divider
local DividerVariant = Foundation.Enums.DividerVariant
local u47 = {
    text = "",
    maxWidth = 0,
    innerPadding = 0,
    isIncoming = false,
    hasTail = false,
    LayoutOrder = 0,
    isPending = false,
    isUnfiltered = false,
    isRepliedTo = false,
    isPressed = false,
    isLastMessageInMessageGroup = false,
}

u47[React.Change.AbsoluteSize] = function() -- Line: 53
end

function PlainText(a1)
    -- Line: 60
    -- upvalues: Cryo (val), u47 (val), useTokens (val), useStyle (val), GetTextSize (val)
    -- upvalues: FFlagAppChatEnableAutotranslation (val), React (val), normalizeFontFace (val)
    -- upvalues: ChatBubbleContainer (val), View (val), Text (val), Divider (val), DividerVariant (val)
    -- types: a1: table
    local v1, v2, v3, v4
    local v5 = Cryo.Dictionary.join(u47, a1)
    local v6 = useTokens()
    local v7 = useStyle()
    local maxWidth = v5.maxWidth
    local innerPadding = v5.innerPadding
    local u16 = math.max(0, maxWidth - innerPadding)
    local Body = v7.Font.Body
    local textSize = v5.textSize

    if not textSize then
        textSize = v7.Font.BaseSize * Body.RelativeSize
    end

    local text = v5.text
    local font = v5.font or Body.Font
    local isRepliedTo = v5.isRepliedTo
    local v8 = GetTextSize(
        text,
        textSize,
        font,
        Vector2.new(u16, if not isRepliedTo then (1 / 0) else textSize * 3),
        {addTemporaryPadding = false}
    )
    local Color = if not v5.isRepliedTo then
        if v5.isIncoming then
            v6.Color.Content.Emphasis.Color3
        else
            Color3.new(1, 1, 1)
    else
        v7.Theme.TextDefault.Color

    if not FFlagAppChatEnableAutotranslation then
        v1 = nil
    else
        local useMemo = React.useMemo
        v3 = {isRepliedTo, v5.textSize}
        v1 = useMemo(
            function() -- Line: 92; upvalues: isRepliedTo (val), textSize (val)
                return {
                    MinSize = Vector2.new(0, 0),
                    MaxSize = Vector2.new((1 / 0), if not isRepliedTo then (1 / 0) else textSize * 3),
                }
            end,
            v3
        )
    end

    if not FFlagAppChatEnableAutotranslation then
        v2 = nil
    else
        local v9 = {u16, maxWidth}
        v2 = React.useMemo(
            function() -- Line: 100; upvalues: u16 (val), maxWidth (val)
                return {
                    MinSize = Vector2.new(0, 0),
                    MaxSize = Vector2.new(u16 or maxWidth, (1 / 0)),
                }
            end,
            v9
        )
    end

    if FFlagAppChatEnableAutotranslation and v5.translatedText then
        v3 = {TextColor3 = Color, FontFace = normalizeFontFace(font), TextSize = textSize}
        v3.TextTransparency = v5.isPending and v7.Theme.TextMuted.Transparency or 0
        v3.sizeConstraint = v1
        local createElement = React.createElement
        v4 = {
            isIncoming = v5.isIncoming,
            hasTail = v5.hasTail,
            isPending = v5.isPending,
            padding = {
                top = UDim.new(0, innerPadding),
                bottom = UDim.new(0, innerPadding),
                left = UDim.new(0, innerPadding + 2),
                right = UDim.new(0, innerPadding + 2),
            },
            LayoutOrder = v5.LayoutOrder,
            isRepliedTo = v5.isRepliedTo,
            isPressed = v5.isPressed,
        }
        v4[React.Change.AbsoluteSize] = v5[React.Change.AbsoluteSize]
        v4.isLastMessageInMessageGroup = v5.isLastMessageInMessageGroup
        v4.bubbleRef = v5.bubbleRef

        return createElement(
            ChatBubbleContainer,
            v4,
            {
                Wrapper = React.createElement(
                    View,
                    {tag = "auto-xy col gap-xsmall", sizeConstraint = v2},
                    {
                        textContent = React.createElement(
                            Text,
                            Cryo.Dictionary.union(
                                v3,
                                {
                                    LayoutOrder = 1,
                                    Text = text,
                                    tag = {
                                        ["text-align-x-left text-align-y-top auto-xy text-wrap content-muted text-body-small"] = true,
                                        ["text-truncate-end"] = isRepliedTo,
                                        ["text-truncate-none"] = not isRepliedTo,
                                    },
                                }
                            )
                        ),
                        Divider = React.createElement(
                            View,
                            {tag = "size-0 self-stretch auto-y", LayoutOrder = 2},
                            React.createElement(
                                Divider,
                                {variant = DividerVariant.Default}
                            )
                        ),
                        translatedTextContent = React.createElement(
                            Text,
                            Cryo.Dictionary.union(
                                v3,
                                {
                                    LayoutOrder = 3,
                                    Text = v5.translatedText,
                                    tag = {
                                        ["text-align-x-left text-align-y-top auto-xy text-wrap"] = true,
                                        ["text-truncate-none"] = not isRepliedTo,
                                        ["text-truncate-end"] = isRepliedTo,
                                    },
                                }
                            )
                        ),
                    }
                ),
            }
        )
    end

    local createElement_7 = React.createElement
    local v10 = {isIncoming = v5.isIncoming, hasTail = v5.hasTail, isPending = v5.isPending}
    v10.padding = {
        top = UDim.new(0, innerPadding),
        bottom = UDim.new(0, innerPadding),
        left = UDim.new(0, innerPadding + 2),
        right = UDim.new(0, innerPadding + 2),
    }
    v10.LayoutOrder = v5.LayoutOrder
    v10.isRepliedTo = v5.isRepliedTo
    v10.isPressed = v5.isPressed
    v10[React.Change.AbsoluteSize] = v5[React.Change.AbsoluteSize]
    v10.isLastMessageInMessageGroup = v5.isLastMessageInMessageGroup
    v10.bubbleRef = v5.bubbleRef
    v4 = {}
    local createElement_8 = React.createElement
    local v11 = {
        BackgroundTransparency = 1,
        TextWrapped = true,
        Text = text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = Color,
        AutomaticSize = Enum.AutomaticSize.XY,
        FontFace = normalizeFontFace(font),
        TextSize = textSize,
    }
    v11.Size = UDim2.fromOffset(math.ceil(v8.X), (math.ceil(v8.Y)))
    v11.TextTransparency = v5.isPending and v7.Theme.TextMuted.Transparency or 0
    v11.TextYAlignment = Enum.TextYAlignment.Top
    v11.TextTruncate = if not isRepliedTo then nil else Enum.TextTruncate.AtEnd
    v4.textContent = createElement_8(
        "TextLabel",
        v11,
        {
            SizeConstraint = React.createElement(
                "UISizeConstraint",
                {
                    MaxSize = Vector2.new(u16 or maxWidth, if not isRepliedTo then (1 / 0) else textSize * 3),
                }
            ),
        }
    )

    return createElement_7(ChatBubbleContainer, v10, v4)
end

return PlainText