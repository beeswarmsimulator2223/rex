-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.createChallengeNetwork
-- Decompile time: 0.99 ms

local Parent = (script:FindFirstAncestor("GenericChallenges")).Parent
local HttpClient = require(Parent.HttpClient)
local ChallengeNetworkWrapper = require(script.Parent.ChallengeNetworkWrapper)

require(script.Parent.InterceptChallenge)

return function(a1, a2) -- Line: 12; upvalues: HttpClient (val), ChallengeNetworkWrapper (val)
    return ChallengeNetworkWrapper(a2 or HttpClient.withRetry(HttpClient.createRequestInternalNetwork()), a1)
end