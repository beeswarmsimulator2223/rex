-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Networking.myRoduxNetworking
-- Decompile time: 1.78 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local RODUX_KEY = (require(UserSearch.Common.Constants)).RODUX_KEY
local RoduxNetworking = LuaSocialLibrariesDeps.RoduxNetworking
local myHttpRequest = require(script.Parent.myHttpRequest)

return (RoduxNetworking.config({
    keyPath = RODUX_KEY .. ".NetworkStatus",
    networkImpl = if not (game:DefineFastFlag("EnableUserSearchChallengeInterceptor", false)) then
        myHttpRequest
    else
        (require(Parent.GenericChallenges)).Middleware.ChallengeRequestWrapper(myHttpRequest),
}))