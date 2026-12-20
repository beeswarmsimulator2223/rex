-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileShareLinks.ProfileShareLinks.Networking.configuredRoduxNetworking
-- Decompile time: 1.43 ms

local ProfileShareLinks = script:FindFirstAncestor("ProfileShareLinks")
local Parent = ProfileShareLinks.Parent
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local httpRequest = LuaSocialLibrariesDeps.httpRequest
local RoduxNetworking = LuaSocialLibrariesDeps.RoduxNetworking
local RODUX_KEY = (require(ProfileShareLinks.Common.Constants)).RODUX_KEY
local u27 = require(Parent.Lumberyak).Logger.new(nil, "ProfileShareLinks"):new("ProfileShareLinks Networking")

return (RoduxNetworking.config({
    keyPath = RODUX_KEY .. ".NetworkStatus",
    networkImpl = httpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 14; upvalues: u27 (val), httpRequest (val)
            u27:info("Fetching: {}", (string.format("[ requestMethod = %q, url = %q ]", a2, a1)))
            return httpRequest.requestFunctions.RequestInternal(a1, a2, a3)
        end,
        postRequestFunction = function(a1, a2) -- Line: 18; upvalues: u27 (val)
            u27:debug("Returned: {}", (string.format("[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]", a2.requestMethod, a2.url, a1.StatusCode, a1.Body)))
        end,
        maxRetryCount = game:DefineFastInt("ProfileShareLinksHttpRetryCount", 3),
    }),
}))