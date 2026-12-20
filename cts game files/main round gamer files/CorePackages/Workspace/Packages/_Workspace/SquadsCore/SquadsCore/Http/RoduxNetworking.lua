-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Http.RoduxNetworking
-- Decompile time: 3.06 ms

local Parent = script:FindFirstAncestor("SquadsCore").Parent
local HttpRequest = require(Parent.HttpRequest)
local RoduxNetworking = require(Parent.RoduxNetworking)
local Logger = require(Parent.Loggers).Logger
local u19 = Logger.new(Logger, "SquadsCore")

return RoduxNetworking.config({
    keyPath = "Squad.NetworkStatus",
    networkImpl = HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 15; upvalues: u19 (val), HttpRequest (val)
            u19:info("Fetching: {}", (string.format("[ requestMethod = %q, url = %q ]", a2, a1)))
            return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
        end,
        postRequestFunction = function(a1, a2) -- Line: 19; upvalues: u19 (val)
            u19:debug("Returned: {}", (string.format("[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]", a2.requestMethod, a2.url, a1.StatusCode, a1.Body)))
        end,
        maxRetryCount = game:DefineFastInt("SquadHttpRetryCount", 3),
    }),
})