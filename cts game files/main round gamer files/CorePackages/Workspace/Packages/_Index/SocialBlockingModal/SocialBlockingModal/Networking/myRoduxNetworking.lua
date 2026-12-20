-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialBlockingModal.SocialBlockingModal.Networking.myRoduxNetworking
-- Decompile time: 0.89 ms

local SocialBlockingModal = script:FindFirstAncestor("SocialBlockingModal")
local Parent = SocialBlockingModal.Parent
local RoduxNetworking = require(Parent.RoduxNetworking)
local ChallengeRequestWrapper = (require(Parent.GenericChallenges)).Middleware.ChallengeRequestWrapper
local HttpRequest = require(Parent.HttpRequest)

return (RoduxNetworking.config({
    keyPath = ("%*.NetworkStatus"):format((require(SocialBlockingModal.Rodux.RODUX_KEY))),
    networkImpl = ChallengeRequestWrapper(
        (HttpRequest.config({
            requestFunction = function(a1, a2, a3) -- Line: 13; upvalues: HttpRequest (val)
                return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
            end,
            maxRetryCount = game:DefineFastInt("AddFriendsHttpRetryCount", 3),
        }))
    ),
}))