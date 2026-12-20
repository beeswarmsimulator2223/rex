-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Profile.Requests.GetUserProfileCTA
-- Decompile time: 1.59 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Profile = DataHydration.Profile
local Parent = DataHydration.Parent
local Url = (require(Parent.Http)).Url
local UrlBuilder_3 = (require(Parent.UrlBuilder)).UrlBuilder
local myHttpRequest = require(Profile.Networking.myHttpRequest)
local FFlagJoinabilityCTARefactor = require(Parent.SharedFlags).FFlagJoinabilityCTARefactor
local FFlagUserListActionsV2 = require(Parent.SharedFlags).FFlagUserListActionsV2
local u31 = UrlBuilder_3.new({path = "profile-platform-api/v1/profiles/batch/get", base = Url.APIS_URL})()
local u32 = {{component = "Actions", excludeContextualActions = true}}

return function(a1, a2)
    -- Line: 42
    -- upvalues: FFlagJoinabilityCTARefactor (val), u32 (val), FFlagUserListActionsV2 (val), myHttpRequest (val)
    -- upvalues: u31 (val)
    -- types: a1: table, a2: table?
    local v1

    if not FFlagJoinabilityCTARefactor then
        v1 = {
            profileType = "User",
            excludeContextualActions = true,
            profileIds = a1,
            components = {{component = "Actions"}},
        }

        if FFlagUserListActionsV2 and a2 then
            v1.components = a2
        end
    else
        v1 = {profileType = "User", profileIds = a1, components = a2 or u32}
    end

    return (myHttpRequest(
        u31,
        "POST",
        {postBody = v1}
    )):catch(function(a1) -- Line: 66
        error(a1)
    end)
end