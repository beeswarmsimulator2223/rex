-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.useMessageRowContents
-- Decompile time: 5.48 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local FFlagExpChatIdentityDisplayColor = require(ChatUIPrimitives.Flags.FFlagExpChatIdentityDisplayColor)
local FFlagExpChatMessageListTranslationAndRephrase = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListTranslationAndRephrase)
local FFlagExpChatTextChannelWindowPlayerRoles = require(Parent.SharedFlags).FFlagExpChatTextChannelWindowPlayerRoles

require(script.Parent.Parent.Types)

local getReplyPreview = require(script.Parent.Reply.getReplyPreview)
require(script.Parent.groupMessages)

local unpackContent = require(script.Parent.Parent.ContentKinds.unpackContent)

local function contentKindsKey(a1) -- Line: 36; upvalues: unpackContent (val)
    local v1
    local v2 = {}

    for i, j in a1.message.contents do
        v1 = unpackContent(j)

        if v1 ~= nil then
            table.insert(v2, v1)
        end
    end

    return table.concat(v2, ",")
end

return function(a1)
    -- Line: 47
    -- upvalues: FFlagExpChatMessageListTranslationAndRephrase (val), React (val), Signals (val)
    -- upvalues: FFlagExpChatIdentityDisplayColor (val), FFlagExpChatTextChannelWindowPlayerRoles (val)
    -- upvalues: contentKindsKey (val), SignalsReact (val), unpackContent (val), getReplyPreview (val)
    local v1
    local v2 = nil

    if FFlagExpChatMessageListTranslationAndRephrase then
        v1 = {a1}
        v2 = React.useMemo(
            function() -- Line: 50; upvalues: Signals (upval), a1 (val)
                return Signals.createComputed(function(a1_2) -- Line: 51; upvalues: a1 (upval)
                    return a1(a1_2).message.id
                end)
            end,
            v1
        )
    end

    v1 = {a1}
    local v3 = React.useMemo(
        function()
            -- Line: 57
            -- upvalues: a1 (val), FFlagExpChatIdentityDisplayColor (upval)
            -- upvalues: FFlagExpChatTextChannelWindowPlayerRoles (upval)
            return function(a1_2)
                -- Line: 58
                -- upvalues: a1 (upval), FFlagExpChatIdentityDisplayColor (upval)
                -- upvalues: FFlagExpChatTextChannelWindowPlayerRoles (upval)
                local author = a1(a1_2).message.author

                if author == nil then
                    return nil
                end

                return {
                    isRobloxVerified = false,
                    userId = author.userId,
                    displayName = author.displayName,
                    displayColor = if not FFlagExpChatIdentityDisplayColor then nil else author.displayColor,
                    roles = if not FFlagExpChatTextChannelWindowPlayerRoles then nil else author.roles,
                    avatarContent = ("rbxthumb://type=AvatarHeadShot&id=%*&w=150&h=150"):format(author.userId),
                }
            end
        end,
        v1
    )
    local v4 = {a1}
    v1 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 74; upvalues: Signals (upval), contentKindsKey (upval), a1 (val)
                return Signals.createComputed(function(a1_2)
                    -- Line: 75
                    -- upvalues: contentKindsKey (upval), a1 (upval)
                    return contentKindsKey(a1(a1_2))
                end)
            end,
            v4
        ))
    )
    local v5 = {a1, v1}
    v4 = React.useMemo(
        function() -- Line: 81; upvalues: a1 (val), unpackContent (upval)
            local v1 = {}

            for i, j in (a1(false)).message.contents do
                local u18 = unpackContent(j)

                if u18 ~= nil then
                    table.insert(
                        v1,
                        {
                            kind = u18,
                            getContent = function(a1_2)
                                -- Line: 93
                                -- upvalues: a1 (upval), i (val), unpackContent (upval), u18 (val), j (val)
                                local v1 = a1(a1_2).message.contents[i]

                                if (unpackContent(v1)) == u18 then
                                    return v1
                                end

                                return j
                            end,
                        }
                    )
                end
            end

            return v1
        end,
        v5
    )
    local v6 = {a1}
    local v7 = React.useMemo(
        function() -- Line: 107; upvalues: Signals (upval), getReplyPreview (upval), a1 (val)
            return Signals.createComputed(function(a1_2) -- Line: 108; upvalues: getReplyPreview (upval), a1 (upval)
                return getReplyPreview.getReplyText(a1(a1_2).message)
            end)
        end,
        v6
    )
    local v8 = {a1}
    v5 = React.useMemo(
        function() -- Line: 112; upvalues: Signals (upval), getReplyPreview (upval), a1 (val)
            return Signals.createComputed(function(a1_2) -- Line: 113; upvalues: getReplyPreview (upval), a1 (upval)
                return getReplyPreview.getReplyLabel(a1(a1_2).message)
            end)
        end,
        v8
    )

    return {
        getMessageId = v2,
        getIdentity = v3,
        contents = v4,
        kindsKey = v1,
        replyText = SignalsReact.useSignalState(v7),
        replyLabel = SignalsReact.useSignalState(v5),
    }
end