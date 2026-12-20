-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Inline.useMessageInlineViewModel
-- Decompile time: 2.77 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(script.Parent.Parent.Parent.Types)
require(script.Parent.Parent.groupMessages)

local useMessageRowContents = require(script.Parent.Parent.useMessageRowContents)

local function hasIdentity(a1) -- Line: 24
    local isFirst = false

    if a1.message.author ~= nil then
        isFirst = a1.groupPosition.isFirst
    end

    return isFirst
end

local function renderKeyOf(a1) -- Line: 31
    local deliveryState = if a1.message.deliveryState == nil then
        ""
    else
        a1.message.deliveryState
    local isFirst = false

    if a1.message.author ~= nil then
        isFirst = a1.groupPosition.isFirst
    end

    return (("%*|%*"):format(isFirst, deliveryState))
end

return function(a1) -- Line: 36; upvalues: useMessageRowContents (val), React (val), Signals (val), SignalsReact (val)
    local v1 = useMessageRowContents(a1)
    local v2 = {a1}
    local v3 = {
        a1,
        (SignalsReact.useSignalState(
            (React.useMemo(
                function() -- Line: 38; upvalues: Signals (upval), a1 (val)
                    return Signals.createComputed(function(a1_2) -- Line: 39; upvalues: a1 (upval)
                        local v1 = a1(a1_2)
                        local deliveryState = if v1.message.deliveryState == nil then
                            ""
                        else
                            v1.message.deliveryState
                        local isFirst = false

                        if v1.message.author ~= nil then
                            isFirst = v1.groupPosition.isFirst
                        end

                        return (("%*|%*"):format(isFirst, deliveryState))
                    end)
                end,
                v2
            ))
        )),
    }
    v2 = React.useMemo(
        function() -- Line: 45; upvalues: a1 (val)
            local v1 = a1(false)
            local v2 = {}
            local isFirst = false

            if v1.message.author ~= nil then
                isFirst = v1.groupPosition.isFirst
            end

            v2.hasIdentity = isFirst
            v2.deliveryState = v1.message.deliveryState

            return v2
        end,
        v3
    )

    return {
        hasIdentity = v2.hasIdentity,
        getMessageId = v1.getMessageId,
        getIdentity = v1.getIdentity,
        contents = v1.contents,
        deliveryState = v2.deliveryState,
        replyText = v1.replyText,
    }
end