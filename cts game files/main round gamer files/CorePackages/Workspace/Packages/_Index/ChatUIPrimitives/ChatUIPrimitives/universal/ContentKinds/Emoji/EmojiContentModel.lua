-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.Emoji.EmojiContentModel
-- Decompile time: 0.88 ms

require(script.Parent.Parent.Parent.Types)
require(script.Parent.EmojiTypes)

local u12 = {}

function u12.detailFromEmoji(a1, a2, a3) -- Line: 12; types: a1: string, a2: string?, a3: string?
    return {
        fallbackText = if a2 == nil then nil else if a2 == "" then nil else a2,
        emojiId = a1,
        unicode = a2,
        name = a3,
    }
end

function u12.fromEmoji(a1, a2, a3) -- Line: 22; upvalues: u12 (val); types: a1: string, a2: string?, a3: string?
    return {emoji = u12.detailFromEmoji(a1, a2, a3)}
end

function u12.draftFromEmoji(a1, a2) -- Line: 29; types: a1: string, a2: string
    return {emoji = {emojiId = a1, unicode = a2}}
end

function u12.getDisplayText(a1) -- Line: 39
    if a1.unicode ~= nil and a1.unicode ~= "" then
        return a1.unicode
    end

    if a1.fallbackText ~= nil and a1.fallbackText ~= "" then
        return a1.fallbackText
    end

    return a1.name or ""
end

function u12.getDetail(a1) -- Line: 51
    return a1.emoji
end

function u12.getDraft(a1) -- Line: 55
    return a1.emoji
end

function u12.fromDraft(a1) -- Line: 60; upvalues: u12 (val)
    local v1 = u12.getDraft(a1)

    if v1 == nil then
        return nil
    end

    return u12.fromEmoji(v1.emojiId, v1.unicode, nil)
end

return u12