-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Bubble.useMessageBubbleViewModel
-- Decompile time: 3.15 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(script.Parent.Parent.Parent.Types)
require(script.Parent.Parent.groupMessages)

local isObservingAuthor = require(script.Parent.Parent.isObservingAuthor)
local ObservingUserContext = require(script.Parent.Parent.ObservingUserContext)
local useMessageRowContents = require(script.Parent.Parent.useMessageRowContents)
local getBubbleCornerRadii = require(script.Parent.getBubbleCornerRadii)
local Sizing = require(script.Parent.Parent.Parent.Sizing)

require(script.Parent.Types)

local function renderKeyOf(a1) -- Line: 40
    local author = a1.message.author
    return (("%*|%*|%*|%*"):format(a1.groupPosition.isFirst, a1.groupPosition.isLast, if author == nil then "" else author.userId, if a1.message.deliveryState == nil then "" else a1.message.deliveryState))
end

return function(a1)
    -- Line: 47
    -- upvalues: ObservingUserContext (val), Sizing (val), useMessageRowContents (val), React (val), Signals (val)
    -- upvalues: SignalsReact (val), isObservingAuthor (val), getBubbleCornerRadii (val)
    local u3 = ObservingUserContext.useObservingUserId()
    local cornerRadius = Sizing.useSizing().bubble.cornerRadius
    local v1 = useMessageRowContents(a1)
    local v2 = {a1}
    local v3 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 51; upvalues: Signals (upval), a1 (val)
                return Signals.createComputed(function(a1_2) -- Line: 52; upvalues: a1 (upval)
                    local v1 = a1(a1_2)
                    local author = v1.message.author

                    return (("%*|%*|%*|%*"):format(v1.groupPosition.isFirst, v1.groupPosition.isLast, if author == nil then "" else author.userId, if v1.message.deliveryState == nil then "" else v1.message.deliveryState))
                end)
            end,
            v2
        ))
    )
    local u24 = v1.replyLabel ~= nil
    local v4 = {a1, v3, u3, cornerRadius, u24}
    local v5 = React.useMemo(
        function()
            -- Line: 59
            -- upvalues: a1 (val), isObservingAuthor (upval), u3 (val), u24 (val), getBubbleCornerRadii (upval)
            -- upvalues: cornerRadius (val)
            local v1
            local v2 = a1(false)
            local v3 = isObservingAuthor(v2.message.author, u3)
            local v4 = v2.message.author ~= nil
            local v5 = {
                alignment = if not v3 then "left" else "right",
                groupPosition = v2.groupPosition,
                isObservingUser = v3,
            }
            local isFirst = v2.groupPosition.isFirst and v4 and not v3 and not u24
            v5.showUsername = isFirst
            v5.showAvatar = not v3 and v2.groupPosition.isLast and v4
            v5.cornerRadii = getBubbleCornerRadii(v2.groupPosition, v1, cornerRadius)
            v5.deliveryState = v2.message.deliveryState

            return v5
        end,
        v4
    )

    return {
        alignment = v5.alignment,
        groupPosition = v5.groupPosition,
        isObservingUser = v5.isObservingUser,
        showUsername = v5.showUsername,
        showAvatar = v5.showAvatar,
        cornerRadii = v5.cornerRadii,
        getMessageId = v1.getMessageId,
        getIdentity = v1.getIdentity,
        contents = v1.contents,
        deliveryState = v5.deliveryState,
        replyText = v1.replyText,
        replyLabel = v1.replyLabel,
    }
end