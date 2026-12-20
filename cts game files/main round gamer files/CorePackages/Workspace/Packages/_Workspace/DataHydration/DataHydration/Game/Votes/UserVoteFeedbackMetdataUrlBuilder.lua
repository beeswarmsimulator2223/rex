-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Votes.UserVoteFeedbackMetdataUrlBuilder
-- Decompile time: 1.26 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Url = require(Parent.Http).Url
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local GetFStringEdpPlayerFeedbackServiceRoute = require(Parent.SharedFlags).GetFStringEdpPlayerFeedbackServiceRoute

return {
    USER_VOTE_FEEDBACK_METADATA_URL = UrlBuilder.new({path = "{serviceRoute}/v1/channels/{channel}/assets", base = Url.APIS_URL})({
        channel = "experience-discovery-page",
        serviceRoute = GetFStringEdpPlayerFeedbackServiceRoute(),
    }),
    buildUserVoteFeedbackMetadataUrl = function(a1)
        -- Line: 22
        -- upvalues: UrlBuilder (val), Url (val), GetFStringEdpPlayerFeedbackServiceRoute (val)
        -- types: a1: string
        return UrlBuilder.new({path = "{serviceRoute}/v1/channels/{channel}/assets/{rootPlaceId}", base = Url.APIS_URL})({
            channel = "experience-discovery-page",
            serviceRoute = GetFStringEdpPlayerFeedbackServiceRoute(),
            rootPlaceId = a1,
        })
    end,
}