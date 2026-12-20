-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ApolloLocalState.ApolloLocalState.typePolicies.Names
-- Decompile time: 0.65 ms

local Parent = (script:FindFirstAncestor("ApolloLocalState")).Parent
local FFlagUserProfilePlatformProfile = (require(Parent.SharedFlags)).FFlagUserProfilePlatformProfile
local makeDefaultReadPolicy = require(script.Parent.utils.makeDefaultReadPolicy)

return {
    fields = {
        alias = {read = makeDefaultReadPolicy("")},
        contactName = {read = makeDefaultReadPolicy("")},
        platformName = {read = if not FFlagUserProfilePlatformProfile then makeDefaultReadPolicy("") else nil},
    },
}