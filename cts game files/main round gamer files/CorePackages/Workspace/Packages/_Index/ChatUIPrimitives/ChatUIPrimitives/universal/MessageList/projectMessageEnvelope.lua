-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.projectMessageEnvelope
-- Decompile time: 1.38 ms

require(script.Parent.Parent.Types)

local PlainTextContentModel = require(script.Parent.Parent.ContentKinds.PlainText.PlainTextContentModel)
local PresetContentModel = require(script.Parent.Parent.ContentKinds.Preset.PresetContentModel)
local EmojiContentModel = require(script.Parent.Parent.ContentKinds.Emoji.EmojiContentModel)

local function contentFromDraft(a1)
    -- Line: 22
    -- upvalues: PlainTextContentModel (val), PresetContentModel (val), EmojiContentModel (val)
    local v1 = PlainTextContentModel.fromDraft(a1)

    if v1 ~= nil then
        return v1
    end

    local v2 = PresetContentModel.fromDraft(a1)

    if v2 ~= nil then
        return v2
    end

    local v3 = EmojiContentModel.fromDraft(a1)

    if v3 ~= nil then
        return v3
    end

    return nil
end

return function(a1)
    -- Line: 38
    -- upvalues: PlainTextContentModel (val), PresetContentModel (val), EmojiContentModel (val)
    local v1, v2, v3, v4
    local payload = a1.payload

    if payload.kind == "message" then
        local message = payload.message
        return {
            id = a1.stableId,
            sourceMessageId = message.id,
            sentAtUnixMilliseconds = message.sentAtUnixMilliseconds,
            author = message.author,
            contents = message.contents,
            repliesTo = message.repliesTo,
        }
    end

    local payload_2 = a1.payload
    local v5 = {}
    local v6 = nil
    local v7 = nil
    local v8 = a1

    for i, j in payload_2.draft.contents, v6, v7 do
        v1 = PlainTextContentModel.fromDraft(j)

        if v1 == nil then
            v2 = PresetContentModel.fromDraft(j)

            if v2 == nil then
                v3 = EmojiContentModel.fromDraft(j)
                v4 = if v3 == nil then nil else v3
            else
                v4 = v2
            end
        else
            v4 = v1
        end

        if v4 ~= nil then
            table.insert(v5, v4)
        end
    end

    return {
        id = v8.stableId,
        sentAtUnixMilliseconds = v8.delivery.attemptedAtUnixMilliseconds,
        author = payload_2.author,
        contents = v5,
        deliveryState = v8.delivery.state,
    }
end