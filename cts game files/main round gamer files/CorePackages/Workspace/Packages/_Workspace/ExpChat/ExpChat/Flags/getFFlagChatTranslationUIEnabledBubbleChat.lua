-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.getFFlagChatTranslationUIEnabledBubbleChat
-- Decompile time: 0.66 ms

local TextChatService = game:GetService("TextChatService")
return function() -- Line: 3; upvalues: TextChatService (val)
    if TextChatService.ChatVersion == Enum.ChatVersion.LegacyChatService then
        return false
    end

    return true
end