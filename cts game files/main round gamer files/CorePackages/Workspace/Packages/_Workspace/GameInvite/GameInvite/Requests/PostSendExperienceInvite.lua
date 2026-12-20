-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Requests.PostSendExperienceInvite
-- Decompile time: 12.52 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("GameInvite")).Parent
local Url = require(Parent.Http).Url

game:DefineFastFlag("LuaAppExperienceJoinIdempotencyKey", false)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 9
    -- upvalues: HttpService (val), Url (val)
    -- types: a2: string, a3: string, a4: string, a5: string?, a6: string?
    return a1(
        string.format("%snotifications/v1/send-experience-invite", Url.APIS_URL),
        "POST",
        {
            postBody = HttpService:JSONEncode({
                recipientUserId = a2,
                inviteMessageId = a5,
                placeId = a3,
                launchData = a6,
                trigger = a4,
                idempotencyKey = if not game:GetFastFlag("LuaAppExperienceJoinIdempotencyKey") then
                    nil
                else
                    HttpService:GenerateGUID(false),
            }),
        }
    )
end