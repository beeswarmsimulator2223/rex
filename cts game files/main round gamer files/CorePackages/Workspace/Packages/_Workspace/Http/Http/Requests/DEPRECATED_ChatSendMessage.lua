-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.Requests.DEPRECATED_ChatSendMessage
-- Decompile time: 1.20 ms

local HttpService = game:GetService("HttpService")
local Http = script:FindFirstAncestor("Http")
local Url = require(Http.Url)

require(Http.RequestTypes)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 8
    -- upvalues: HttpService (val), Url (val)
    -- types: a5: boolean?, a6: number?
    return a1(
        string.format("%s/send-message", Url.CHAT_URL),
        "POST",
        {
            postBody = HttpService:JSONEncode({
                conversationId = a2,
                message = a3,
                decorators = a4,
                isExperienceInvite = a5,
                userId = a6,
            }),
        }
    )
end