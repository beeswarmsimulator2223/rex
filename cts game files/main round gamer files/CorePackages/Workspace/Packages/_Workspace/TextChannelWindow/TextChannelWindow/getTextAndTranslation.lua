-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.getTextAndTranslation
-- Decompile time: 1.63 ms

local Parent_2 = script.Parent.Parent
local getFFlagExpChatProtectedChatInternalAPIs = require(Parent_2.SharedFlags).getFFlagExpChatProtectedChatInternalAPIs
local isWhitespaceOnly = require(script.Parent.isWhitespaceOnly)

return function(a1)
    -- Line: 5
    -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (val), isWhitespaceOnly (val)
    -- types: a1: userdata
    local TextInternal = if not getFFlagExpChatProtectedChatInternalAPIs() then
        a1.Text
    else
        a1.TextInternal
    local TranslationInternal = if not getFFlagExpChatProtectedChatInternalAPIs() then
        a1.Translation
    else
        a1.TranslationInternal

    if not TextInternal or isWhitespaceOnly(TextInternal) then
        TextInternal = ""
    end

    if a1.WasRewritten and a1.RewrittenText and not isWhitespaceOnly(a1.RewrittenText) then
        local RewrittenTranslation = a1.RewrittenTranslation
        local RewrittenText = a1.RewrittenText

        if RewrittenTranslation and RewrittenTranslation ~= "" then
            return RewrittenText, RewrittenTranslation
        end

        return RewrittenText, nil
    end

    local v1 = TextInternal

    if TranslationInternal and TranslationInternal ~= "" then
        return v1, TranslationInternal
    end

    return v1, nil
end