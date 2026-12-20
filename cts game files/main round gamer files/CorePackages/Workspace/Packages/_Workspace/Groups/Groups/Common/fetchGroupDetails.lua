-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Common.fetchGroupDetails
-- Decompile time: 2.22 ms

local Parent = script:FindFirstAncestor("Groups").Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local FFlagAddCommunityDeactivatedToJoinPrompt = (require(Parent.SharedFlags)).FFlagAddCommunityDeactivatedToJoinPrompt

return function(a1, a2)
    -- Line: 10
    -- upvalues: UrlBuilder (val), FFlagAddCommunityDeactivatedToJoinPrompt (val), HttpService (val)
    -- types: a2: number
    local v1 = UrlBuilder.fromString("apis:profile-platform-api/v1/profiles/get")
    local v2 = {{component = "CommunityProfileHeader"}, {component = "Actions"}, {component = "CommunityLocked"}}

    if FFlagAddCommunityDeactivatedToJoinPrompt then
        table.insert(
            v2,
            {component = "CommunityDeactivated"}
        )
    end

    local v3 = HttpService:JSONEncode({profileType = "Community", profileId = a2, components = v2})

    return (a1(
        v1(),
        "POST",
        {postBody = v3}
    )):andThen(function(a1) -- Line: 34
        return a1.responseBody
    end)
end