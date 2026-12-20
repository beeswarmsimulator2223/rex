-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Identity.IdentityInline
-- Decompile time: 4.72 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local createNextOrder = require(Parent.ReactUtils).createNextOrder
local FFlagExpChatTextChannelWindowPlayerRoles = require(Parent.SharedFlags).FFlagExpChatTextChannelWindowPlayerRoles
local FFlagExpChatMessageListInlineMetrics = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListInlineMetrics)

require(script.Parent.Parent.Types)

local useIdentityNameStyle = require(script.Parent.useIdentityNameStyle)
local TextBadge = require(script.Parent.TextBadge)
local u46 = {}
local u48 = if not FFlagExpChatMessageListInlineMetrics then
    "size-400-400 stroke-standard stroke-default radius-circle"
else
    "size-500-500 stroke-standard stroke-default radius-circle"

return function(a1)
    -- Line: 32
    -- upvalues: createNextOrder (val), SignalsReact (val), useIdentityNameStyle (val), u46 (val)
    -- upvalues: FFlagExpChatTextChannelWindowPlayerRoles (val), React (val), Signals (val), TextBadge (val)
    -- upvalues: Foundation (val), FFlagExpChatMessageListInlineMetrics (val), u48 (val)
    -- types: a1: table
    local v1 = createNextOrder()
    local v2 = SignalsReact.useSignalBinding(a1.getIdentity)
    local v3 = useIdentityNameStyle(v2)
    local v4 = u46

    if FFlagExpChatTextChannelWindowPlayerRoles then
        local useMemo = React.useMemo
        local v5 = {a1.getIdentity}
        v4 = SignalsReact.useSignalState(
            (useMemo(
                function() -- Line: 39; upvalues: Signals (upval), a1 (val), u46 (upval)
                    return Signals.createComputed(function(a1_2) -- Line: 40; upvalues: a1 (upval), u46 (upval)
                        local v1 = a1.getIdentity(a1_2)

                        if v1 and v1.roles then
                            return v1.roles
                        end

                        return u46
                    end)
                end,
                v5
            ))
        )
    end

    local u28 = FFlagExpChatTextChannelWindowPlayerRoles

    if u28 then
        u28 = #v4 > 0
    end

    local v6 = nil

    if u28 then
        local v7
        v6 = {}

        for i, j in v4 do
            v7 = "role" .. i
            v6[v7] = (React.createElement(
                TextBadge,
                {text = j.displayText, color = j.color, LayoutOrder = i}
            ))
        end
    end

    local createElement_2 = React.createElement
    local View = Foundation.View
    local v8 = {tag = "row align-x-left align-y-center gap-xsmall auto-xy", LayoutOrder = a1.LayoutOrder}
    local v9 = {
        avatar = if not FFlagExpChatMessageListInlineMetrics or a1.showAvatar ~= false then
            React.createElement(
                Foundation.Image,
                {
                    tag = u48,
                    testId = if not FFlagExpChatMessageListInlineMetrics then nil else "identity-inline-avatar",
                    Image = v2:map(function(a1) -- Line: 72
                        if a1 and a1.avatarContent then
                            return a1.avatarContent
                        end

                        return ""
                    end),
                    LayoutOrder = v1(),
                }
            )
        else
            nil,
        displayName = React.createElement(
            Foundation.Text,
            {
                tag = "auto-xy",
                Text = v2:map(function(a1) -- Line: 82; upvalues: u28 (val)
                    if not a1 then
                        return ""
                    end

                    if u28 then
                        return a1.displayName
                    end

                    return (("%*:"):format(a1.displayName))
                end),
                textStyle = v3,
                LayoutOrder = v1(),
            }
        ),
    }
    v9.roles = if not u28 then
        nil
    else
        React.createElement(
            Foundation.View,
            {tag = "row align-y-center gap-xxsmall auto-xy", LayoutOrder = v1()},
            {
                badges = React.createElement(
                    Foundation.View,
                    {tag = "row align-y-center gap-xsmall auto-xy", LayoutOrder = 1},
                    v6
                ),
                colon = React.createElement(
                    Foundation.Text,
                    {tag = "auto-xy", Text = ":", LayoutOrder = 2, textStyle = v3}
                ),
            }
        )

    return createElement_2(View, v8, v9)
end