-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.myRoduxNetworkingImpl
-- Decompile time: 3.82 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local httpRequest = require(Parent.LuaSocialLibrariesDeps).httpRequest
local RODUX_KEY = require(ProfilePlatform.Common.Constants).RODUX_KEY
local u28 = ((require(Parent.Lumberyak)).Logger.new(nil, RODUX_KEY)):new(RODUX_KEY .. " Networking")

return (httpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 13; upvalues: u28 (val), httpRequest (val)
        u28:info("Fetching: {}", (string.format("[ requestMethod = %q, url = %q ]", a2, a1)))
        return httpRequest.requestFunctions.RequestInternal(a1, a2, a3)
    end,
    postRequestFunction = function(a1, a2) -- Line: 17; upvalues: u28 (val)
        u28:debug("Returned: {}", (string.format("[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]", a2.requestMethod, a2.url, a1.StatusCode, a1.Body)))
    end,
    maxRetryCount = game:DefineFastInt("ProfilePlatformHttpRetryCount", 3),
}))