-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Discussion.useMessageDiscussionViewModel
-- Decompile time: 2.26 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(script.Parent.Parent.Parent.Types)
require(script.Parent.Parent.groupMessages)

local useMessageRowContents = require(script.Parent.Parent.useMessageRowContents)

local function renderKeyOf(a1) -- Line: 24
    local author = a1.message.author
    return (("%*|%*"):format(a1.groupPosition.isFirst, if author == nil then "" else author.userId))
end

return function(a1) -- Line: 30; upvalues: useMessageRowContents (val), React (val), Signals (val), SignalsReact (val)
    local v1 = useMessageRowContents(a1)
    local v2 = {a1}
    local v3 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 32; upvalues: Signals (upval), a1 (val)
                return Signals.createComputed(function(a1_2) -- Line: 33; upvalues: a1 (upval)
                    local v1 = a1(a1_2)
                    local author = v1.message.author

                    return (("%*|%*"):format(v1.groupPosition.isFirst, if author == nil then "" else author.userId))
                end)
            end,
            v2
        ))
    )
    local v4 = {a1}
    v2 = React.useMemo(
        function() -- Line: 39; upvalues: Signals (upval), a1 (val)
            return Signals.createComputed(function(a1_2) -- Line: 40; upvalues: a1 (upval)
                return a1(a1_2).message.sentAtUnixMilliseconds
            end)
        end,
        v4
    )
    local v5 = {a1, v3}

    return {
        showIdentity = (React.useMemo(
            function() -- Line: 45; upvalues: a1 (val)
                local v1 = a1(false)
                local v2 = {}
                local isFirst = v1.groupPosition.isFirst and v1.message.author ~= nil
                v2.showIdentity = isFirst

                return v2
            end,
            v5
        )).showIdentity,
        getMessageId = v1.getMessageId,
        getIdentity = v1.getIdentity,
        getSentAtUnixMilliseconds = v2,
        contents = v1.contents,
    }
end