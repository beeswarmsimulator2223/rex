-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.UserProfilesFetchWrapper
-- Decompile time: 0.72 ms

local Parent = script:FindFirstAncestor("UserProfiles").Parent
require(Parent.ApolloClient)
require(Parent.React)

local useUserProfilesFetch = require(script.Parent.Hooks).useUserProfilesFetch

return function(a1) -- Line: 15; upvalues: useUserProfilesFetch (val); types: a1: table
    return a1.renderComponent(
        (useUserProfilesFetch({userIds = a1.userIds, query = a1.query}))
    )
end