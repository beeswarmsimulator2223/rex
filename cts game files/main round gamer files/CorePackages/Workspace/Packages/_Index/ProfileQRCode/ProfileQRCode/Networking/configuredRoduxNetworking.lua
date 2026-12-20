-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Networking.configuredRoduxNetworking
-- Decompile time: 1.44 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local httpRequest = LuaSocialLibrariesDeps.httpRequest
local RODUX_KEY = (require(ProfileQRCode.Common.Constants)).RODUX_KEY
local u26 = require(Parent.Lumberyak).Logger.new(nil, "ProfileQRCode"):new("ProfileQRCode Networking")

return (LuaSocialLibrariesDeps.RoduxNetworking.config({
    keyPath = RODUX_KEY .. ".NetworkStatus",
    networkImpl = httpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 13; upvalues: u26 (val), httpRequest (val)
            u26:info("Fetching: {}", (string.format("[ requestMethod = %q, url = %q ]", a2, a1)))
            return httpRequest.requestFunctions.RequestInternal(a1, a2, a3)
        end,
        postRequestFunction = function(a1, a2) -- Line: 17; upvalues: u26 (val)
            u26:debug("Returned: {}", (string.format("[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]", a2.requestMethod, a2.url, a1.StatusCode, a1.Body)))
        end,
        maxRetryCount = game:DefineFastInt("ProfileQRCodeHttpRetryCount", 3),
    }),
}))