-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Http.getProfileTrustedFriendActions
-- Decompile time: 1.92 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Http = require(Parent.Http)
local RoduxNetworking = require(script.Parent.RoduxNetworking)
local u17 = Http.Url.APIS_URL .. "profile-platform-api/v1/profiles/get"

return function(a1, a2) -- Line: 10; upvalues: RoduxNetworking (val), u17 (val); types: a1: string
    return ((a2 or RoduxNetworking.getNetworkImpl())(
        u17,
        "POST",
        {
            postBody = {
                profileType = "User",
                includeComponentOrdering = false,
                profileId = a1,
                components = {{component = "Actions"}},
            },
        }
    )):andThen(function(a1) -- Line: 24
        return a1
            and a1.responseBody
                and a1.responseBody.components
                    and a1.responseBody.components.Actions
                        and a1.responseBody.components.Actions.contextual
            or {}
    end)
end