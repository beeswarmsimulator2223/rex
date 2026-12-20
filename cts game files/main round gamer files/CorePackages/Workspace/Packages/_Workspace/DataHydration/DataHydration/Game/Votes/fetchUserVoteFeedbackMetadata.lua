-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Votes.fetchUserVoteFeedbackMetadata
-- Decompile time: 1.02 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpRequest = require(Parent.HttpRequest)

require(Parent.Http)

local UserVoteFeedbackMetdataUrlBuilder = require(script.Parent.UserVoteFeedbackMetdataUrlBuilder)

return function(a1)
    -- Line: 13
    -- upvalues: UserVoteFeedbackMetdataUrlBuilder (val), HttpRequest (val)
    -- types: a1: string
    return HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 17; upvalues: HttpRequest (upval); types: a1: string, a2: string
            return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
        end,
    })(UserVoteFeedbackMetdataUrlBuilder.buildUserVoteFeedbackMetadataUrl(a1), "GET")
end