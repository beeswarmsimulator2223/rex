-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserRelationshipModals.UserRelationshipModals.Networking.myRoduxNetworking
-- Decompile time: 3.38 ms

local UserRelationshipModals = script:FindFirstAncestor("UserRelationshipModals")
local Parent = UserRelationshipModals.Parent
local RoduxNetworking = require(Parent.RoduxNetworking)
local HttpRequest = require(Parent.HttpRequest)

return (RoduxNetworking.config({
    keyPath = ("%*.NetworkStatus"):format((require(UserRelationshipModals.Rodux.RODUX_KEY))),
    networkImpl = HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 12; upvalues: HttpRequest (val)
            return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
        end,
        maxRetryCount = game:DefineFastInt("AddFriendsHttpRetryCount", 3),
    }),
}))