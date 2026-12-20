-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerFeedback.PlayerFeedback.Utils.GameGetPlayerFeedbackMetadata
-- Decompile time: 0.54 ms

local Parent = script:FindFirstAncestor("PlayerFeedback").Parent
local GetFStringEdpPlayerFeedbackServiceRoute = require(Parent.SharedFlags).GetFStringEdpPlayerFeedbackServiceRoute
local Url = require(Parent.Http).Url

return function(a1, a2, a3)
    -- Line: 10
    -- upvalues: Url (val), GetFStringEdpPlayerFeedbackServiceRoute (val)
    -- types: a2: string, a3: string
    assert(type(a2) == "string", "GamesGetPlayerFeedbackMetadata request expects channelId to be a string")
    assert(type(a3) == "string", "GamesGetPlayerFeedbackMetadata request expects assetId to be a string")

    return a1(string.format("%s%s/v1/channels/%s/assets/%s", Url.APIS_URL, GetFStringEdpPlayerFeedbackServiceRoute(), a2, a3), "GET")
end