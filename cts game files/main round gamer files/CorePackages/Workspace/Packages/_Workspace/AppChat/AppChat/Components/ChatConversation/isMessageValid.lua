-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.isMessageValid
-- Decompile time: 1.46 ms

local AppChat = script:FindFirstAncestor("AppChat")
local isOverLength = require(AppChat.Utils.isOverLength)
local FFlagAppChatUseGraphemeMessageLength = require(AppChat.Flags.FFlagAppChatUseGraphemeMessageLength)

return function(a1, a2) -- Line: 9; upvalues: FFlagAppChatUseGraphemeMessageLength (val), isOverLength (val)
    if FFlagAppChatUseGraphemeMessageLength then
        if isOverLength(a1, a2, 300) or a1:match("^%s*$") then
            return false
        end

        return true
    end

    if a2 < #a1 or a1:match("^%s*$") then
        return false
    end

    return true
end