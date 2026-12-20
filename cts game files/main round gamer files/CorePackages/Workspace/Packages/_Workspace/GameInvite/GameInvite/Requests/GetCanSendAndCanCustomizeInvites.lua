-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Requests.GetCanSendAndCanCustomizeInvites
-- Decompile time: 0.83 ms

local Parent = (script:FindFirstAncestor("GameInvite")).Parent
local Url = require(Parent.Http).Url

return function(a1, a2, a3) -- Line: 6; upvalues: Url (val)
    return a1(
        string.format(
            "%snotifications/v1/can-prompt-experience-invite?%s",
            Url.APIS_URL,
            (Url:makeQueryString({RecipientUserId = a3, Trigger = a2, PlaceId = game.PlaceId}))
        ),
        "GET"
    )
end