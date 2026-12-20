-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Message.BubbleEnvelopes.buildMessageEnvelopes
-- Decompile time: 12.57 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local MessageEnvelopeModel = require(Parent.ChatUIPrimitives.MessageEnvelopeModel)
local MessageDraftModel = require(Parent.ChatUIPrimitives.MessageDraftModel)
local PlainTextContentModel = require(Parent.ChatUIPrimitives.PlainTextContentModel)
local SystemContentModel = require(Parent.ChatUIPrimitives.SystemContentModel)
local NameInfo = require(script.Parent.Parent.MessageDisplayStore.NameInfo)
local classifyMessage = require(script.Parent.Parent.MessageDisplayStore.classifyMessage)
local rowCopy = require(script.Parent.Parent.MessageDisplayStore.rowCopy)

require(script.Parent.Parent.Parent.Utils.useLocalize)

local function nameOf(a1, a2) -- Line: 46; types: a1: table, a2: number
    local v1 = a1[a2]

    if v1 and v1.name then
        return v1.name
    end

    return ""
end

local function authorOf(a1, a2) -- Line: 51; types: a1: table, a2: number
    local v1 = {userId = tostring(a2)}
    local v2 = a1[a2]
    v1.displayName = if not v2 then "" else if not v2.name then "" else v2.name

    return v1
end

local function systemEnvelope(a1, a2, a3, a4)
    -- Line: 58
    -- upvalues: MessageEnvelopeModel (val), SystemContentModel (val)
    -- types: a1: string, a2: number, a3: string, a4: string
    return MessageEnvelopeModel.incoming({
        id = a1,
        sentAtUnixMilliseconds = a2,
        contents = {SystemContentModel.fromSystem(a3, a4)},
    })
end

local function repliesToOf(a1, a2) -- Line: 68; upvalues: rowCopy (val); types: a2: table
    local replies_to = a1.replies_to
    local replyQuote = a2.replyQuote

    if type(replies_to) == "table" and replies_to.sender_user_id ~= nil and replyQuote ~= nil then
        local v1 = rowCopy.replyLabelText({
            senderUserId = a1.sender_user_id,
            repliedToUserId = replies_to.sender_user_id,
            localUserId = a2.localUserId,
            isGroup = a2.isGroup == true,
            namesByUserId = a2.namesByUserId,
            localize = a2.localize,
        })
        return {{id = replies_to.id or "", preview = {fallbackText = replyQuote}, label = v1}}
    end

    return nil
end

return function(a1, a2)
    -- Line: 86
    -- upvalues: classifyMessage (val), MessageEnvelopeModel (val), MessageDraftModel (val), rowCopy (val)
    -- upvalues: repliesToOf (val), PlainTextContentModel (val), NameInfo (val), systemEnvelope (val)
    -- types: a2: table
    local body, hiddenNoticeText, senderUserId, stableKey, v1, v2, v3
    local v4 = {}
    local sentAtUnixMilliseconds = a2.sentAtUnixMilliseconds
    local namesByUserId = a2.namesByUserId
    local v5, v6 = a1, a2

    for i, j in classifyMessage(a1) do
        if j.kind == "userText" then
            senderUserId = j.senderUserId
            v1 = {userId = tostring(senderUserId)}
            v3 = namesByUserId[senderUserId]
            v1.displayName = if not v3 then "" else if not v3.name then "" else v3.name

            if v5.status ~= "Pending" or j.senderUserId ~= v6.localUserId then
                body = if not j.moderated then j.body else rowCopy.maskedBody(j)
                v2 = repliesToOf(v5, v6)
                v3 = {
                    id = v5.id,
                    sentAtUnixMilliseconds = sentAtUnixMilliseconds,
                    author = v1,
                    contents = {PlainTextContentModel.fromText(body)},
                    repliesTo = v2,
                }
                stableKey = v5.stableKey

                if type(stableKey) ~= "string" or stableKey == v5.id then
                    table.insert(v4, (MessageEnvelopeModel.incoming(v3)))
                else
                    table.insert(v4, (MessageEnvelopeModel.acknowledged(MessageEnvelopeModel.sending(stableKey, MessageDraftModel.fromPlainText(j.body), v1, sentAtUnixMilliseconds), v3, sentAtUnixMilliseconds)))
                end
            else
                table.insert(v4, (MessageEnvelopeModel.sending(v5.id, MessageDraftModel.fromPlainText(j.body), v1, sentAtUnixMilliseconds)))
            end
        elseif j.kind ~= "hiddenUser" then
            if j.kind == "systemMessage" then
                table.insert(v4, (systemEnvelope(v5.id, sentAtUnixMilliseconds, j.body, (rowCopy.systemIcon(j.variant)))))
            elseif j.kind == "moderationNotice" then
                table.insert(v4, (systemEnvelope(v5.id .. ":moderation", sentAtUnixMilliseconds, rowCopy.moderatedNoticeText(v6.localize), rowCopy.MODERATED_ICON)))
            end
        elseif not NameInfo.isNameLoading(namesByUserId[j.senderUserId]) then
            hiddenNoticeText = rowCopy.hiddenNoticeText
            v3 = namesByUserId[j.senderUserId]

            table.insert(v4, (systemEnvelope(v5.id, sentAtUnixMilliseconds, hiddenNoticeText(if not v3 then "" else if not v3.name then "" else v3.name, v6.localize), rowCopy.HIDDEN_ICON)))
        end
    end

    return v4
end