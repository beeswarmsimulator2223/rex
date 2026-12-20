-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.utils.ReducerDependencies
-- Decompile time: 3.00 ms

local Parent = script.Parent.Parent.Parent
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local Lumberyak = require(Parent.Lumberyak)
local ShareLinksNetworking = require(Parent.ShareLinksNetworking)
local ShareLinksRodux = require(Parent.ShareLinksRodux)
local RoduxNetworking = LuaSocialLibrariesDeps.RoduxNetworking
local httpRequest = LuaSocialLibrariesDeps.httpRequest
local v1 = Lumberyak.Logger.new(nil, "ShareGame")
local v2 = game:DefineFastInt("ShareGameHttpRetryCount", 3)
local u32 = v1:new("ShareGame Networking")
local v3 = RoduxNetworking.config({
    keyPath = "NetworkStatus",
    networkImpl = httpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 17; upvalues: u32 (val), httpRequest (val)
            u32:info("Fetching: {}", (string.format("[ requestMethod = %q, url = %q ]", a2, a1)))
            return httpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
        end,
        postRequestFunction = function(a1, a2) -- Line: 21; upvalues: u32 (val)
            u32:debug("Returned: {}", (string.format("[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]", a2.requestMethod, a2.url, a1.StatusCode, a1.Body)))
        end,
        maxRetryCount = v2,
    }),
})

return {
    ShareLinksRodux = ShareLinksRodux.config({keyPath = "ShareGame.ShareLinks"}),
    RoduxNetworking = v3,
    ShareLinksNetworking = ShareLinksNetworking.config({roduxNetworking = v3}),
}