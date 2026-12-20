-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.Networking
-- Decompile time: 1.10 ms

local Parent = script.Parent.Parent
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local ContentSharingNetworking = require(Parent.ContentSharingNetworking)
local httpRequest = LuaSocialLibrariesDeps.httpRequest
local RoduxNetworking = LuaSocialLibrariesDeps.RoduxNetworking
local v1 = httpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 11; upvalues: httpRequest (val)
        return httpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
    end,
    postRequestFunction = function(a1, a2) -- Line: 15
    end,
    maxRetryCount = game:DefineFastInt("CapturesCommonMaxHttpRequestRetries", 2),
    maxWaitTime = game:DefineFastInt("CapturesCommonMaxHttpRequestWaitTime", 8),
})

return {
    CapturesCommonNetworkImpl = v1,
    CapturesCommonNetworking = ContentSharingNetworking.config({roduxNetworking = RoduxNetworking.config({keyPath = "NetworkStatus", networkImpl = v1})}),
}