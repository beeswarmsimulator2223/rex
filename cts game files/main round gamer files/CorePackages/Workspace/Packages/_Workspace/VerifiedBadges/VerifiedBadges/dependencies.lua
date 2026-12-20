-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VerifiedBadges.VerifiedBadges.dependencies
-- Decompile time: 6.83 ms

local Parent = script:FindFirstAncestor("VerifiedBadges").Parent
local UsersNetworking = require(Parent.UsersNetworking)
local RoduxNetworking = require(Parent.RoduxNetworking)
local HttpRequest = require(Parent.HttpRequest)
local v1 = RoduxNetworking.config({
    keyPath = "VerifiedBadges.NetworkStatus",
    networkImpl = HttpRequest.config({maxRetryCount = 0, requestFunction = HttpRequest.requestFunctions.RequestInternal}),
})

return {
    RoduxNetworking = v1,
    FriendsNetworking = (require(Parent.FriendsNetworking)).config({roduxNetworking = v1}),
    UsersNetworking = UsersNetworking.config({roduxNetworking = v1}),
}