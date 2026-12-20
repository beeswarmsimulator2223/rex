-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageModel
-- Decompile time: 2.45 ms

local HttpService = game:GetService("HttpService")
require(script.Parent.Types)

local PlainTextContentModel = require(script.Parent.ContentKinds.PlainText.PlainTextContentModel)
local PresetContentModel = require(script.Parent.ContentKinds.Preset.PresetContentModel)
local EmojiContentModel = require(script.Parent.ContentKinds.Emoji.EmojiContentModel)
local v1 = {}

local function idFrom(a1) -- Line: 27; upvalues: HttpService (val); types: a1: table?
    return a1 and a1.id or HttpService:GenerateGUID(false)
end

function v1.fromPlainText(a1, a2)
    -- Line: 31
    -- upvalues: HttpService (val), PlainTextContentModel (val)
    -- types: a1: string, a2: table?
    local sentAtUnixMilliseconds = a2 and a2.sentAtUnixMilliseconds
        or DateTime.now().UnixTimestampMillis
    local v1 = {}
    local id = a2 and a2.id or HttpService:GenerateGUID(false)
    v1.id = id
    v1.sentAtUnixMilliseconds = sentAtUnixMilliseconds
    v1.author = if not a2 then nil else a2.author
    v1.contents = {PlainTextContentModel.fromText(a1)}

    return v1
end

function v1.fromPreset(a1, a2, a3)
    -- Line: 43
    -- upvalues: HttpService (val), PresetContentModel (val)
    -- types: a1: string, a2: string
    local sentAtUnixMilliseconds = a3 and a3.sentAtUnixMilliseconds
        or DateTime.now().UnixTimestampMillis
    local presetVersion = if not a3 then nil else a3.presetVersion
    local v1 = {}
    local id = a3 and a3.id or HttpService:GenerateGUID(false)
    v1.id = id
    v1.sentAtUnixMilliseconds = sentAtUnixMilliseconds
    v1.author = if not a3 then nil else a3.author
    v1.contents = {PresetContentModel.fromPreset(a1, a2, presetVersion)}

    return v1
end

function v1.fromEmoji(a1, a2, a3)
    -- Line: 56
    -- upvalues: HttpService (val), EmojiContentModel (val)
    -- types: a1: string, a2: string?
    local sentAtUnixMilliseconds = a3 and a3.sentAtUnixMilliseconds
        or DateTime.now().UnixTimestampMillis
    local v1 = {}
    local id = a3 and a3.id or HttpService:GenerateGUID(false)
    v1.id = id
    v1.sentAtUnixMilliseconds = sentAtUnixMilliseconds
    v1.author = if not a3 then nil else a3.author
    v1.contents = {(EmojiContentModel.fromEmoji(a1, a2, if not a3 then nil else a3.name))}

    return v1
end

local function previewText(a1)
    -- Line: 68
    -- upvalues: PlainTextContentModel (val), PresetContentModel (val), EmojiContentModel (val)
    local v1 = a1.contents[1]

    if v1 == nil then
        return ""
    end

    local v2 = PlainTextContentModel.getDetail(v1)

    if v2 ~= nil then
        return v2.fallbackText
    end

    local v3 = PresetContentModel.getDetail(v1)

    if v3 ~= nil then
        return v3.fallbackText
    end

    local v4 = EmojiContentModel.getDetail(v1)

    if v4 ~= nil then
        return EmojiContentModel.getDisplayText(v4)
    end

    return ""
end

function v1.replyReference(a1, a2) -- Line: 90; upvalues: previewText (val); types: a2: string?
    return {
        id = a1.id,
        preview = {author = a1.author, fallbackText = previewText(a1)},
        label = a2,
    }
end

return v1