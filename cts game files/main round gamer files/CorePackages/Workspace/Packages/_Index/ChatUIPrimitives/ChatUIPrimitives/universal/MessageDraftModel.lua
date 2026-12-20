-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageDraftModel
-- Decompile time: 6.04 ms

require(script.Parent.Types)

local PlainTextContentModel = require(script.Parent.ContentKinds.PlainText.PlainTextContentModel)
local PlainTextTypes = require(script.Parent.ContentKinds.PlainText.PlainTextTypes)
local PresetContentModel = require(script.Parent.ContentKinds.Preset.PresetContentModel)
local PresetTypes = require(script.Parent.ContentKinds.Preset.PresetTypes)
local EmojiTypes = require(script.Parent.ContentKinds.Emoji.EmojiTypes)
local EmojiContentModel = require(script.Parent.ContentKinds.Emoji.EmojiContentModel)
local v1 = {
    fromPlainText = function(a1) -- Line: 14; upvalues: PlainTextContentModel (val); types: a1: string
        return {contents = {PlainTextContentModel.draftFromText(a1)}}
    end,
    fromPreset = function(a1, a2) -- Line: 22; upvalues: PresetContentModel (val); types: a1: string, a2: string
        return {contents = {PresetContentModel.draftFromPreset(a1, a2)}}
    end,
}

local function singleContentItem(a1) -- Line: 31
    if typeof(a1) ~= "table" then
        return nil
    end

    local contents = a1.contents

    if typeof(contents) == "table" and #contents == 1 then
        local v1 = contents[1]

        if typeof(v1) ~= "table" then
            return nil
        end

        return v1
    end

    return nil
end

local function onlyField(a1, a2) -- Line: 46; types: a2: string
    local v1 = a1[a2]

    if v1 == nil then
        return nil
    end

    for i in a1 do
        if i ~= a2 then
            return nil
        end
    end

    return v1
end

local function isValidPlainTextPayload(a1) -- Line: 60; upvalues: PlainTextTypes (val)
    return PlainTextTypes.isValidDraft(a1) == true
end

local function isValidPresetPayload(a1) -- Line: 65; upvalues: PresetTypes (val)
    return PresetTypes.isValidDraft(a1) == true
end

local function isValidEmojiPayload(a1) -- Line: 70; upvalues: EmojiTypes (val)
    return EmojiTypes.isValidDraft(a1) == true
end

function v1.toPlainText(a1) -- Line: 75; upvalues: PlainTextTypes (val)
    local v1, v2

    if typeof(a1) == "table" then
        local contents = a1.contents

        if typeof(contents) ~= "table" then
            v1 = nil
        elseif #contents == 1 then
            local v3 = contents[1]
            v1 = if typeof(v3) == "table" then v3 else nil
        else
            v1 = nil
        end
    else
        v1 = nil
    end

    if v1 == nil then
        return nil
    end

    local plainText = v1.plainText

    if plainText ~= nil then
        for i in v1 do
            if i ~= "plainText" then
                if not (PlainTextTypes.isValidDraft(nil) == true) then
                    return nil
                end

                return v2.text
            end
        end

        v2 = plainText
    else
        v2 = nil
    end

    if not (PlainTextTypes.isValidDraft(v2) == true) then
        return nil
    end

    return v2.text
end

function v1.toPreset(a1) -- Line: 87; upvalues: PresetTypes (val)
    local v1, v2

    if typeof(a1) == "table" then
        local contents = a1.contents

        if typeof(contents) ~= "table" then
            v1 = nil
        elseif #contents == 1 then
            local v3 = contents[1]
            v1 = if typeof(v3) == "table" then v3 else nil
        else
            v1 = nil
        end
    else
        v1 = nil
    end

    if v1 == nil then
        return nil
    end

    local preset = v1.preset

    if preset ~= nil then
        for i in v1 do
            if i ~= "preset" then
                if not (PresetTypes.isValidDraft(nil) == true) then
                    return nil
                end

                return v2
            end
        end

        v2 = preset
    else
        v2 = nil
    end

    if not (PresetTypes.isValidDraft(v2) == true) then
        return nil
    end

    return v2
end

function v1.fromEmoji(a1, a2) -- Line: 99; upvalues: EmojiContentModel (val); types: a1: string, a2: string
    return {contents = {EmojiContentModel.draftFromEmoji(a1, a2)}}
end

function v1.toEmoji(a1) -- Line: 107; upvalues: EmojiTypes (val)
    local v1, v2

    if typeof(a1) == "table" then
        local contents = a1.contents

        if typeof(contents) ~= "table" then
            v1 = nil
        elseif #contents == 1 then
            local v3 = contents[1]
            v1 = if typeof(v3) == "table" then v3 else nil
        else
            v1 = nil
        end
    else
        v1 = nil
    end

    if v1 == nil then
        return nil
    end

    local emoji = v1.emoji

    if emoji ~= nil then
        for i in v1 do
            if i ~= "emoji" then
                if not (EmojiTypes.isValidDraft(nil) == true) then
                    return nil
                end

                return v2
            end
        end

        v2 = emoji
    else
        v2 = nil
    end

    if not (EmojiTypes.isValidDraft(v2) == true) then
        return nil
    end

    return v2
end

return v1