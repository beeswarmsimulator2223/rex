-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.logger
-- Decompile time: 1.61 ms

local Parent_3 = script.Parent.Parent.Parent
local Logger = require(Parent_3.Loggers).Logger
local HttpService = game:GetService("HttpService")

local function attachPackageName(a1) -- Line: 9; types: a1: table
    if not a1 then
        a1 = {}
    end

    a1.packageName = "IAPExperience"

    return a1
end

return {
    debug = function(a1) -- Line: 17; upvalues: Logger (val), HttpService (val); types: a1: table
        local v1 = a1 or {}
        v1.packageName = "IAPExperience"

        Logger:debug((HttpService:JSONEncode(v1)))
    end,
    info = function(a1) -- Line: 20; upvalues: Logger (val), HttpService (val); types: a1: table
        local v1 = a1 or {}
        v1.packageName = "IAPExperience"

        Logger:info((HttpService:JSONEncode(v1)))
    end,
    warn = function(a1) -- Line: 23; upvalues: Logger (val), HttpService (val); types: a1: table
        local v1 = a1 or {}
        v1.packageName = "IAPExperience"

        Logger:warn((HttpService:JSONEncode(v1)))
    end,
    error = function(a1) -- Line: 26; upvalues: Logger (val), HttpService (val); types: a1: table
        local v1 = a1 or {}
        v1.packageName = "IAPExperience"

        Logger:error((HttpService:JSONEncode(v1)))
    end,
}