-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Http.RoduxNetworking
-- Decompile time: 3.28 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local FFlagLuaAppDefaultHttpRetry = (require(Parent.SharedFlags)).FFlagLuaAppDefaultHttpRetry
local HttpRequest = require(Parent.HttpRequest)
local RoduxNetworking = require(Parent.RoduxNetworking)
local Logger = require(Parent.Loggers).Logger
local u23 = Logger.new(Logger, "AppChat")

return RoduxNetworking.config({
    keyPath = "ChatAppReducer.networkStatus",
    killRequestWithFilteredIds = true,
    networkImpl = HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 14; upvalues: u23 (val), HttpRequest (val)
            u23:info("Fetching: {}", (string.format("[ requestMethod = %q, url = %q ]", a2, a1)))
            return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
        end,
        postRequestFunction = function(a1, a2) -- Line: 18; upvalues: u23 (val)
            u23:debug("Returned: {}", (string.format("[ requestMethod = %q, url = %q, statusCode = %s ]", a2.requestMethod, a2.url, a1.StatusCode)))
        end,
        maxRetryCount = if not FFlagLuaAppDefaultHttpRetry then
            nil
        else
            game:DefineFastInt("AppChatRoduxNetworkingHttpRetryCount", 4),
    }),
})