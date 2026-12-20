-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Utils.RobloxSubscriptionLogger
-- Decompile time: 1.95 ms

local Parent = (script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")).Parent
local Logger = require(Parent.Loggers).Logger
local HttpService = game:GetService("HttpService")

return {
    debug = function(a1) -- Line: 8; upvalues: Logger (val), HttpService (val); types: a1: table
        Logger:debug((HttpService:JSONEncode(a1)))
    end,
    info = function(a1) -- Line: 11; upvalues: Logger (val), HttpService (val); types: a1: table
        Logger:info((HttpService:JSONEncode(a1)))
    end,
    warn = function(a1) -- Line: 14; upvalues: Logger (val), HttpService (val); types: a1: table
        Logger:warn((HttpService:JSONEncode(a1)))
    end,
    error = function(a1) -- Line: 17; upvalues: Logger (val), HttpService (val); types: a1: table
        Logger:error((HttpService:JSONEncode(a1)))
    end,
}