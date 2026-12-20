-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Components.BubbleChatList
-- Decompile time: 3.76 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local ChatBubble = require(script.Parent.ChatBubble)
local Types = require(script.Parent.Parent.Types)

;(game:GetService("CoreGui")):WaitForChild("RobloxGui")

local v1 = Roact.Component:extend("BubbleChatList")
v1.validateProps = t.strictInterface({
    userId = t.string,
    isVisible = t.optional(t.boolean),
    theme = t.optional(t.string),
    onLastBubbleFadeOut = t.optional(t.callback),
    chatSettings = Types.IChatSettings,
    renderFirstInsert = t.optional(t.callback),
    insertSize = t.optional(t.Vector2),
    messageIds = t.array(t.string),
})
v1.defaultProps = {theme = "Light"}

function v1.getDerivedStateFromProps(a1, a2) -- Line: 32; upvalues: Cryo (val)
    local v1 = {}

    if a2.bubbles then
        for i, v in ipairs(a2.bubbles) do
            if not Cryo.List.find(a1.messageIds, v.messageId) then
                table.insert(
                    v1,
                    {fadingOut = true, messageId = v.messageId}
                )
            end
        end
    end

    for i2, i3 in ipairs(a1.messageIds) do
        table.insert(
            v1,
            {fadingOut = false, messageId = i3}
        )
    end

    return {bubbles = v1}
end

function v1.init(a1, a2) -- Line: 60; upvalues: Cryo (val)
    if not a2.messageIds then
        if a2.onLastBubbleFadeOut then
            a2.onLastBubbleFadeOut()
        end
    elseif #a2.messageIds == 0 and a2.onLastBubbleFadeOut then
        a2.onLastBubbleFadeOut()
    end

    function a1.onBubbleFadeOut(a1_2) -- Line: 67; upvalues: Cryo (upval), a1 (val)
        local v1 = Cryo.List.filter(
            a1.state.bubbles,
            function(a1) -- Line: 68; upvalues: a1_2 (val)
                return a1.messageId ~= a1_2
            end
        )

        if #v1 == 0 and a1.props.onLastBubbleFadeOut then
            a1.props.onLastBubbleFadeOut()
            return
        end

        a1:setState({bubbles = v1})
    end
end

function v1.render(a1) -- Line: 83; upvalues: Roact (val), ChatBubble (val)
    local insertSize, renderFirstInsert, v1, v2
    local v3 = {}
    local chatSettings = a1.props.chatSettings
    v3.Layout = Roact.createElement(
        "UIListLayout",
        {
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
            Padding = UDim.new(0, chatSettings.BubblesSpacing),
        }
    )
    local TailVisible = chatSettings.TailVisible
        and a1.props.showCarat
            and Roact.createElement(
                "UIPadding",
                {PaddingBottom = UDim.new(0, 8)}
            )
    v3.CaretPadding = TailVisible
    local v4 = a1

    for i, v in ipairs(a1.state.bubbles) do
        renderFirstInsert = i == #v4.state.bubbles and v4.props.renderFirstInsert
            or nil
        insertSize = v4.props.insertSize
        v1 = "Bubble" .. v.messageId
        v3[v1] = (Roact.createElement(
            ChatBubble,
            {
                messageId = v.messageId,
                isMostRecent = v2,
                theme = v4.props.theme,
                fadingOut = v.fadingOut,
                onFadeOut = v4.onBubbleFadeOut,
                chatSettings = chatSettings,
                renderInsert = renderFirstInsert,
                insertSize = insertSize,
                showCarat = v4.props.showCarat,
            }
        ))
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Visible = v4.props.isVisible,
            Size = UDim2.fromScale(1, 1),
        },
        v3
    )
end

return RoactRodux.connect(function(a1, a2) -- Line: 127
    local v1 = {}
    local v2 = a1.userMessages[a2.userId] or {}
    v1.messageIds = v2

    return v1
end)(v1)