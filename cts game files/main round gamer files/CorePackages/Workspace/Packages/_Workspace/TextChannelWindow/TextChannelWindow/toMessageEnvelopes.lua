-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.toMessageEnvelopes
-- Decompile time: 12.33 ms

local Parent = script.Parent.Parent
local MessageDraftModel = require(Parent.ChatUIPrimitives.MessageDraftModel)
local MessageEnvelopeModel = require(Parent.ChatUIPrimitives.MessageEnvelopeModel)
local PlainTextContentModel = require(Parent.ChatUIPrimitives.PlainTextContentModel)
local PresetContentModel = require(Parent.ChatUIPrimitives.PresetContentModel)
local SystemContentModel = require(Parent.ChatUIPrimitives.SystemContentModel)

require(Parent.ChatUIPrimitives)

local FFlagExpChatTextChannelWindowPlayerRoles = require(Parent.SharedFlags).FFlagExpChatTextChannelWindowPlayerRoles
require(script.Parent.Message)

local stripRichText = require(script.Parent.stripRichText)
local unescapeRichText = require(script.Parent.unescapeRichText)

local function authorOf(a1) -- Line: 33; upvalues: stripRichText (val), FFlagExpChatTextChannelWindowPlayerRoles (val)
    local v1

    if a1.senderUserId == nil then
        return nil
    end

    local prefixText = a1.prefixText

    if (if prefixText ~= nil then
        string.gsub(string.gsub(stripRichText(prefixText), "^%s+", ""), "[%s:]+$", "")
    else
        "")
        == "" then
        return nil
    end

    return {
        userId = a1.senderUserId,
        displayName = v1,
        roles = if not FFlagExpChatTextChannelWindowPlayerRoles then nil else a1.roles,
    }
end

local function isPreset(a1) -- Line: 48
    local v1 = false

    if a1.presetId ~= nil then
        v1 = a1.presetId ~= ""
    end

    return v1
end

local function plainTextContentOf(a1) -- Line: 52; upvalues: PlainTextContentModel (val), unescapeRichText (val)
    local v1 = PlainTextContentModel.fromText(unescapeRichText(a1.content))
    local plainText = v1.plainText
    local translation = a1.translation

    if translation ~= nil then
        plainText.translatedText = {text = unescapeRichText(translation)}
    end

    if a1.wasRewritten then
        plainText.wasRewritten = true
        local originalText = a1.originalText

        if originalText ~= nil then
            plainText.originalText = {text = unescapeRichText(originalText)}
        end
    end

    return v1
end

local function draftOf(a1) -- Line: 69; upvalues: MessageDraftModel (val), unescapeRichText (val)
    local v1 = false

    if a1.presetId ~= nil then
        v1 = a1.presetId ~= ""
    end

    if v1 then
        return MessageDraftModel.fromPreset(a1.presetId, unescapeRichText(a1.content))
    end

    return MessageDraftModel.fromPlainText(unescapeRichText(a1.content))
end

local function toEnvelope(a1, a2)
    -- Line: 76
    -- upvalues: SystemContentModel (val), MessageEnvelopeModel (val), stripRichText (val)
    -- upvalues: FFlagExpChatTextChannelWindowPlayerRoles (val), MessageDraftModel (val), unescapeRichText (val)
    -- upvalues: PresetContentModel (val), plainTextContentOf (val)
    -- types: a2: number
    local v1, v2, v3

    if a1.messageType ~= "user" then
        return MessageEnvelopeModel.incoming({
            id = a1.messageId,
            sentAtUnixMilliseconds = a2,
            contents = {
                if a1.textChatMessageInstance == nil then
                    SystemContentModel.fromSystem(a1.content, a1.iconName)
                else
                    SystemContentModel.fromRichText(a1.content, a1.iconName),
            },
        })
    end

    if a1.senderUserId ~= nil then
        local prefixText = a1.prefixText
        v2 = if prefixText ~= nil then
            string.gsub(string.gsub(stripRichText(prefixText), "^%s+", ""), "[%s:]+$", "")
        else
            ""

        if v2 ~= "" then
            v1 = {userId = a1.senderUserId, displayName = v2}
            v1.roles = if not FFlagExpChatTextChannelWindowPlayerRoles then nil else a1.roles
        else
            v1 = nil
        end
    else
        v1 = nil
    end

    if a1.status ~= nil then
        local sending = MessageEnvelopeModel.sending
        local messageId = a1.messageId
        v3 = false

        if a1.presetId ~= nil then
            v3 = a1.presetId ~= ""
        end

        v2 = sending(messageId, if not v3 then MessageDraftModel.fromPlainText(unescapeRichText(a1.content)) else MessageDraftModel.fromPreset(a1.presetId, unescapeRichText(a1.content)), v1, a2)

        if a1.status == "failed" then
            return MessageEnvelopeModel.failed(v2, a2)
        end

        return v2
    end

    local incoming_2 = MessageEnvelopeModel.incoming
    local v4 = {id = a1.messageId, sentAtUnixMilliseconds = a2, author = v1}
    local v5 = {}
    local v6 = false

    if a1.presetId ~= nil then
        v6 = a1.presetId ~= ""
    end

    v3 = if not v6 then
        plainTextContentOf(a1)
    else
        PresetContentModel.fromPreset(a1.presetId, unescapeRichText(a1.content))
    v5[1] = v3
    v4.contents = v5

    return incoming_2(v4)
end

local function sentAtOf(a1) -- Line: 113
    if a1.direction == "incoming" then
        return a1.payload.message.sentAtUnixMilliseconds
    end

    return a1.delivery.attemptedAtUnixMilliseconds
end

local function createProjector() -- Line: 120; upvalues: toEnvelope (val)
    local u0 = {}
    setmetatable(
        u0,
        {__mode = "k"}
    )

    return function(a1) -- Line: 124; upvalues: u0 (val), toEnvelope (upval)
        local sentAtUnixMilliseconds, v1, v2
        local v3 = table.create(#a1)
        local v4 = (-1 / 0)
        local v5 = nil
        local v6 = nil

        for i, j in a1, v5, v6 do
            v1 = math.max(j.timestamp.UnixTimestampMillis, v4 + 1)
            v4 = v1
            v2 = u0[j]

            if v2 == nil then
                v2 = toEnvelope(j, v1)
                u0[j] = v2
            else
                sentAtUnixMilliseconds = if v2.direction ~= "incoming" then
                    v2.delivery.attemptedAtUnixMilliseconds
                else
                    v2.payload.message.sentAtUnixMilliseconds

                if sentAtUnixMilliseconds ~= v1 then
                    v2 = toEnvelope(j, v1)
                    u0[j] = v2
                end
            end

            v3[i] = v2
        end

        return v3
    end
end

return {
    createProjector = createProjector,
    toMessageEnvelopes = function(a1) -- Line: 145; upvalues: createProjector (val); types: a1: table
        return createProjector()(a1)
    end,
    displayNameFromPrefix = function(a1) -- Line: 24; upvalues: stripRichText (val); types: a1: string?
        if a1 == nil then
            return ""
        end

        return (string.gsub(string.gsub(stripRichText(a1), "^%s+", ""), "[%s:]+$", ""))
    end,
}