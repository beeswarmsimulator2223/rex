-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.Requests.DEPRECATED_ChatStartOneToOneConversation
-- Decompile time: 0.67 ms

local HttpService = game:GetService("HttpService")
local Url = require(script.Parent.Parent.Url)

return function(a1, a2, a3) -- Line: 6; upvalues: HttpService (val), Url (val)
    return a1(
        string.format("%s/start-one-to-one-conversation", Url.CHAT_URL),
        "POST",
        {postBody = HttpService:JSONEncode({participantuserId = a2})}
    )
end