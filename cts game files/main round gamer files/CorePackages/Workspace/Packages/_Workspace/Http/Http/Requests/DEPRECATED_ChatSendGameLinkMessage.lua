-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.Requests.DEPRECATED_ChatSendGameLinkMessage
-- Decompile time: 1.76 ms

local HttpService = game:GetService("HttpService")
local Http = script:FindFirstAncestor("Http")
local Url = require(Http.Url)

require(Http.RequestTypes)

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 8
    -- upvalues: HttpService (val), Url (val)
    -- types: a5: boolean?, a6: number?, a7: number?
    assert(a1, "requestImpl is required")
    assert(a2, "conversationId is required")
    assert(a3, "universeId is required")

    return a1(
        string.format("%s/send-game-link-message", Url.CHAT_URL),
        "POST",
        {
            postBody = HttpService:JSONEncode({
                conversationId = a2,
                universeId = a3,
                decorators = a4,
                isExperienceInvite = a5,
                userId = a6,
                placeId = a7,
            }),
        }
    )
end