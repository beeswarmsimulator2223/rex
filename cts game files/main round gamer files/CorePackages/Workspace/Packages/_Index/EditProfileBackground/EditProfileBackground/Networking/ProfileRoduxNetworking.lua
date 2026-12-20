-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Networking.ProfileRoduxNetworking
-- Decompile time: 1.24 ms

local Parent = script:FindFirstAncestor("EditProfileBackground").Parent
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local RoduxNetworking = LuaSocialLibrariesDeps.RoduxNetworking
local httpRequest = LuaSocialLibrariesDeps.httpRequest
local u22 = require(Parent.Lumberyak).Logger.new(nil, "EditProfileBackground"):new("EditProfileBackground Networking")

return (RoduxNetworking.config({
    keyPath = "EditProfileBackground.networkStatus",
    networkImpl = httpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 13; upvalues: u22 (val), httpRequest (val)
            u22:info("Fetching: {}", (string.format("[ requestMethod = %q, url = %q ]", a2, a1)))
            return httpRequest.requestFunctions.RequestInternal(a1, a2, a3)
        end,
        postRequestFunction = function(a1, a2) -- Line: 17; upvalues: u22 (val)
            u22:debug("Returned: {}", (string.format("[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]", a2.requestMethod, a2.url, a1.StatusCode, a1.Body)))
        end,
        maxRetryCount = game:DefineFastInt("EditProfileBackgroundHttpRetryCount", 3),
    }),
}))