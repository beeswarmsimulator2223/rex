-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Network.Requests.DEPRECATED_ChatStartOneToOneConversation
-- Decompile time: 0.88 ms

local HttpService = game:GetService("HttpService")
local Parent_3 = script.Parent.Parent.Parent
local Url = require(Parent_3.Network.Url)

return function(a1, a2, a3) -- Line: 7; upvalues: HttpService (val), Url (val)
    return a1(
        string.format("%s/start-one-to-one-conversation", Url.CHAT_URL),
        "POST",
        {postBody = HttpService:JSONEncode({participantuserId = a2})}
    )
end