-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialProof.SocialProof.Networking.myRoduxNetworking
-- Decompile time: 1.61 ms

local SocialProof = script:FindFirstAncestor("SocialProof")
local Parent = SocialProof.Parent
local HttpRequest = require(Parent.HttpRequest)
local RoduxNetworking = require(Parent.RoduxNetworking)
local RODUX_KEY = require(SocialProof.Common.Constants).RODUX_KEY
local u30 = ((require(Parent.Lumberyak)).Logger.new(nil, RODUX_KEY)):new(RODUX_KEY .. " Networking")

return (RoduxNetworking.config({
    keyPath = RODUX_KEY .. ".NetworkStatus",
    networkImpl = HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 14; upvalues: u30 (val), HttpRequest (val)
            u30:info("Fetching: {}", (string.format("[ requestMethod = %q, url = %q ]", a2, a1)))
            return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
        end,
        postRequestFunction = function(a1, a2) -- Line: 18; upvalues: u30 (val)
            u30:debug("Returned: {}", (string.format("[ requestMethod = %q, url = %q, statusCode = %s ]", a2.requestMethod, a2.url, a1.StatusCode)))
        end,
    }),
}))