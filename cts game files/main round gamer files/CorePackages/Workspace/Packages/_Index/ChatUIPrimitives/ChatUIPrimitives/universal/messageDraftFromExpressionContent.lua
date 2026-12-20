-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.messageDraftFromExpressionContent
-- Decompile time: 1.28 ms

require(script:FindFirstAncestor("ChatUIPrimitives").UniversalMessage.Types)

local MessageDraftModel = require(script.Parent.MessageDraftModel)
require(script.Parent.Types)

local function fallbackPlainText(a1) -- Line: 11
    if a1.altText ~= nil then
        if a1.altText == "" then
            return nil
        end

        return a1.altText
    end

    if a1.kind == "plain-text" and a1.text ~= "" then
        return a1.text
    end

    return nil
end

return function(a1) -- Line: 26; upvalues: MessageDraftModel (val)
    local altText

    if a1.kind == "preset" then
        local presetId = a1.presetId
        local text = a1.text

        if presetId ~= "" and text ~= nil and text ~= "" then
            return MessageDraftModel.fromPreset(presetId, text)
        end

        return nil
    end

    if a1.kind == "emoji" then
        local unicode = a1.unicode

        if a1.emojiId ~= "" and unicode ~= nil and unicode ~= "" then
            return MessageDraftModel.fromEmoji(a1.emojiId, unicode)
        end
    end

    if (if a1.altText == nil then
        if a1.kind ~= "plain-text" then nil else if a1.text == "" then nil else a1.text
    else
        if a1.altText ~= "" then a1.altText else nil)
        == nil then
        return nil
    end

    return MessageDraftModel.fromPlainText(altText)
end