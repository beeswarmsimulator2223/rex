-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.InterceptChallenge
-- Decompile time: 1.13 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local RenderChallenge = require(script.Parent.RenderChallenge)

require(script.Parent.InitializeHybridCallback)

local Parent = GenericChallenges.Parent
local Promise = require(Parent.Promise)

require(Parent.LuauPolyfill)

return function(a1) -- Line: 21; upvalues: Promise (val), RenderChallenge (val); types: a1: table
    return Promise.new(function(a1_2, a2) -- Line: 22; upvalues: RenderChallenge (upval), a1 (val)
        RenderChallenge({
            title = a1.title,
            rawResponseHeaders = a1.rawResponseHeaders,
            retryRequestCallback = a1.retryRequestCallback,
            challengeErrorCallback = a1.challengeErrorCallback,
            resolve = a1_2,
            reject = a2,
        })
    end)
end