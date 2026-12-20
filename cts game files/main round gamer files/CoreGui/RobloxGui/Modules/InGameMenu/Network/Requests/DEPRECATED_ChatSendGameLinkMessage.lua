-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Network.Requests.DEPRECATED_ChatSendGameLinkMessage
-- Decompile time: 1.21 ms

local HttpService = game:GetService("HttpService")
local Parent_3 = script.Parent.Parent.Parent
local Url = require(Parent_3.Network.Url)

return function(a1, a2, a3, a4) -- Line: 7; upvalues: HttpService (val), Url (val)
    assert(a1, "requestImpl is required")
    assert(a2, "conversationId is required")
    assert(a3, "universeId is required")

    return a1(
        string.format("%s/send-game-link-message", Url.CHAT_URL),
        "POST",
        {
            postBody = HttpService:JSONEncode({conversationId = a2, universeId = a3, decorators = a4}),
        }
    )
end