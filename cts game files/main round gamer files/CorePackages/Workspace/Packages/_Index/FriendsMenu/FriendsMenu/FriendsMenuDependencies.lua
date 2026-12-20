-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu.FriendsMenuDependencies
-- Decompile time: 0.90 ms

local Parent = script.Parent.Parent
local FFlagLuaAppDefaultHttpRetry = (require(Parent.SharedFlags)).FFlagLuaAppDefaultHttpRetry
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local HttpRequest = require(Parent.HttpRequest)

return {
    networkImpl = HttpRequest.config({
        requestFunction = HttpRequest.requestFunctions.HttpRbxApi,
        maxRetryCount = if not FFlagLuaAppDefaultHttpRetry then nil else game:DefineFastInt("FriendsMenuHttpRetryCount", 4),
    }),
    sortFriendsByCorrectedPresenceAndRank = (LuaSocialLibrariesDeps.SocialLibraries.config({})).User.sortFriendsByCorrectedPresenceAndRank,
}