-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerFeedback.PlayerFeedback.Utils.PostGamePlayerFeedback
-- Decompile time: 1.34 ms

local PlayerFeedback = script:FindFirstAncestor("PlayerFeedback")
local HttpService = game:GetService("HttpService")
local Parent = PlayerFeedback.Parent
local GetFStringEdpPlayerFeedbackServiceRoute = require(Parent.SharedFlags).GetFStringEdpPlayerFeedbackServiceRoute
local Url = require(Parent.Http).Url

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 16
    -- upvalues: Url (val), GetFStringEdpPlayerFeedbackServiceRoute (val), HttpService (val)
    -- types: a2: string, a3: string, a4: string, a5: table, a6: string
    assert(type(a2) == "string", "PostGamePlayerFeedback request expects channelId to be a string")
    assert(type(a3) == "string", "PostGamePlayerFeedback request expects assetId to be a string")
    assert(type(a4) == "string", "PostGamePlayerFeedback request expects a valid category type")

    return a1(
        string.format("%s%s/v1/channels/%s/assets/%s/reviews", Url.APIS_URL, GetFStringEdpPlayerFeedbackServiceRoute(), a2, a3),
        "POST",
        {
            postBody = HttpService:JSONEncode({category_type = a4, category_option_ids = a5, comment = a6}),
        }
    )
end