-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ApolloLocalState.ApolloLocalState.queries.userProfilesAllNamesByUserIds
-- Decompile time: 0.65 ms

local Parent = (script:FindFirstAncestor("ApolloLocalState")).Parent
local gql = require(Parent.ApolloClient).gql
local v1 = gql(require(script.Parent.schema.UserProfilesAllNamesByUserIdsNew))
local v2 = gql(require(script.Parent.schema.UserProfilesAllNamesByUserIds))

if game:GetEngineFeature("PlatformFriendsService") and game:GetEngineFeature("PlatformFriendsProfile") then
    return v1
end

return v2