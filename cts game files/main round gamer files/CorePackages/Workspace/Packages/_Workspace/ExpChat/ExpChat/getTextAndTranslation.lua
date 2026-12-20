-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.getTextAndTranslation
-- Decompile time: 1.58 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local isWhiteSpaceOnly = require(ExpChat.isWhiteSpaceOnly)
local getFFlagExpChatProtectedChatInternalAPIs = require(Parent.SharedFlags).getFFlagExpChatProtectedChatInternalAPIs

return function(a1) -- Line: 7; upvalues: getFFlagExpChatProtectedChatInternalAPIs (val), isWhiteSpaceOnly (val)
    local RewrittenText = ""
    local TranslationInternal = ""
    local TextInternal = if not a1 then
        nil
    else
        if not getFFlagExpChatProtectedChatInternalAPIs() then a1.Text else a1.TextInternal

    if TextInternal and not isWhiteSpaceOnly(TextInternal) then
        RewrittenText = TextInternal
        TranslationInternal = if not getFFlagExpChatProtectedChatInternalAPIs() then
            a1.Translation
        else
            a1.TranslationInternal
    end

    if (if not a1 then false else a1.WasRewritten)
        and a1.RewrittenText
        and not isWhiteSpaceOnly(a1.RewrittenText) then
        RewrittenText = a1.RewrittenText
        TranslationInternal = a1.RewrittenTranslation
    end

    return RewrittenText, TranslationInternal
end