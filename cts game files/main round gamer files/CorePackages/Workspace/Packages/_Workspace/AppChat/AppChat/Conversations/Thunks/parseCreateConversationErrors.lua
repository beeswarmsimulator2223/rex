-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.parseCreateConversationErrors
-- Decompile time: 1.59 ms

local HttpService = game:GetService("HttpService")
return function(a1) -- Line: 3; upvalues: HttpService (val)
    if a1.StatusCode == 403 then
        local success, err = pcall(function() -- Line: 5; upvalues: HttpService (upval), a1 (val)
            return HttpService:JSONDecode(a1.Body)
        end)

        if success and err and err.reason_code == "participant_chat_disabled" then
            return "participant_chat_disabled"
        end
    end

    return "unknown"
end