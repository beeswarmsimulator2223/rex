-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Network.Requests.DEPRECATED_ChatSendMessage
-- Decompile time: 0.90 ms

local HttpService = game:GetService("HttpService")
local Parent_3 = script.Parent.Parent.Parent
local Url = require(Parent_3.Network.Url)

return function(a1, a2, a3, a4) -- Line: 7; upvalues: HttpService (val), Url (val)
    return a1(
        string.format("%s/send-message", Url.CHAT_URL),
        "POST",
        {
            postBody = HttpService:JSONEncode({conversationId = a2, message = a3, decorators = a4}),
        }
    )
end