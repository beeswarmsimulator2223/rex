-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.myRoduxNetworking
-- Decompile time: 5.35 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local httpRequest = LuaSocialLibrariesDeps.httpRequest
local RODUX_KEY = require(ProfilePlatform.Common.Constants).RODUX_KEY
local u28 = ((require(Parent.Lumberyak)).Logger.new(nil, RODUX_KEY)):new(RODUX_KEY .. " Networking")
local v1 = game:DefineFastInt("ProfilePlatformHttpRetryCount", 3)
local ChallengeRequestWrapper = require(Parent.GenericChallenges).Middleware.ChallengeRequestWrapper
local v2 = game:DefineFastFlag("EnableProfilePlatformChallengeInterceptor", false)
local FFlagProfilePlatformUseRoduxNetworkingRefactor = require(ProfilePlatform.Flags.FFlagProfilePlatformUseRoduxNetworkingRefactor)
local myRoduxNetworkingImpl = require(ProfilePlatform.Networking.myRoduxNetworkingImpl)
local v3 = httpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 22; upvalues: u28 (val), httpRequest (val)
        u28:info("Fetching: {}", (string.format("[ requestMethod = %q, url = %q ]", a2, a1)))
        return httpRequest.requestFunctions.RequestInternal(a1, a2, a3)
    end,
    postRequestFunction = function(a1, a2) -- Line: 26; upvalues: u28 (val)
        u28:debug("Returned: {}", (string.format("[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]", a2.requestMethod, a2.url, a1.StatusCode, a1.Body)))
    end,
    maxRetryCount = v1,
})
local v4 = if not FFlagProfilePlatformUseRoduxNetworkingRefactor then v3 else myRoduxNetworkingImpl
local config_2 = LuaSocialLibrariesDeps.RoduxNetworking.config
local v5 = {keyPath = RODUX_KEY .. ".NetworkStatus"}
v5.networkImpl = v2 and ChallengeRequestWrapper(v4) or v4

return (config_2(v5))