-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Bubble.BubbleAvatar
-- Decompile time: 1.11 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
require(script.Parent.Parent.Parent.Types)

local Sizing = require(script.Parent.Parent.Parent.Sizing)

return function(a1)
    -- Line: 21
    -- upvalues: SignalsReact (val), Sizing (val), Foundation (val), React (val)
    -- types: a1: table
    local v1 = SignalsReact.useSignalBinding(a1.getIdentity)
    local tag = Sizing.useSizing().avatar.tag
    local v2 = Foundation.Hooks.useDefaultTags(tag, "stroke-standard stroke-default radius-circle")

    if not a1.visible then
        return React.createElement(
            Foundation.View,
            {tag = tag, LayoutOrder = a1.LayoutOrder, testId = a1.testId}
        )
    end

    return React.createElement(
        Foundation.Image,
        {
            tag = v2,
            Image = v1:map(function(a1) -- Line: 36
                if a1 and a1.avatarContent then
                    return a1.avatarContent
                end

                return ""
            end),
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId,
        }
    )
end