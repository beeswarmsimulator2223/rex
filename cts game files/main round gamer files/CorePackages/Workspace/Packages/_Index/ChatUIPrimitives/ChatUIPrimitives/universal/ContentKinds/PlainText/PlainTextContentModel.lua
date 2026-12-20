-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.PlainText.PlainTextContentModel
-- Decompile time: 1.27 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local FFlagExpChatMessageListTranslationAndRephrase = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListTranslationAndRephrase)

require(script.Parent.Parent.Parent.Types)
require(script.Parent.PlainTextTypes)

local u21 = {}

function u21.detailFromText(a1, a2)
    -- Line: 27
    -- upvalues: FFlagExpChatMessageListTranslationAndRephrase (val)
    -- types: a1: string, a2: table?
    local v1 = if not FFlagExpChatMessageListTranslationAndRephrase then nil else a2
    local v2 = {fallbackText = a1}
    v2.displayText = {text = a1, locale = if v1 == nil then nil else v1.locale}
    v2.translatedText = if v1 == nil then nil else v1.translatedText
    v2.originalText = if v1 == nil then nil else v1.originalText
    v2.wasRewritten = if v1 == nil then false else not (v1.wasRewritten ~= true)

    return v2
end

function u21.fromText(a1, a2) -- Line: 42; upvalues: u21 (val); types: a1: string, a2: table?
    return {plainText = u21.detailFromText(a1, a2)}
end

function u21.draftFromText(a1) -- Line: 50; types: a1: string
    return {plainText = {text = a1}}
end

function u21.getDetail(a1) -- Line: 58
    return a1.plainText
end

function u21.getDraft(a1) -- Line: 62
    return a1.plainText
end

function u21.fromDraft(a1) -- Line: 68; upvalues: u21 (val)
    local v1 = u21.getDraft(a1)

    if v1 == nil then
        return nil
    end

    return u21.fromText(v1.text)
end

return u21