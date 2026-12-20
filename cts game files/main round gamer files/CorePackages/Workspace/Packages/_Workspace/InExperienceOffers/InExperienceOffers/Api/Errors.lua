-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.Api.Errors
-- Decompile time: 2.54 ms

local Parent = (script:FindFirstAncestor("InExperienceOffers")).Parent
local Promise = require(Parent.Promise)

return {
    networkError = function(a1, a2) -- Line: 21; types: a1: string
        return {kind = "Network", message = a1, cause = a2}
    end,
    parseError = function(a1, a2) -- Line: 30; types: a1: string
        return {kind = "Parse", message = a1, cause = a2}
    end,
    schemaError = function(a1, a2) -- Line: 38; types: a1: string
        return {kind = "Schema", message = a1, cause = a2}
    end,
    engineError = function(a1, a2) -- Line: 42; types: a1: string
        return {kind = "Engine", message = a1, cause = a2}
    end,
    rejectNetwork = function(a1, a2) -- Line: 49; upvalues: Promise (val); types: a1: string
        return Promise.reject({kind = "Network", message = a1, cause = a2})
    end,
    rejectParse = function(a1, a2) -- Line: 53; upvalues: Promise (val); types: a1: string
        return Promise.reject({kind = "Parse", message = a1, cause = a2})
    end,
    rejectSchema = function(a1, a2) -- Line: 57; upvalues: Promise (val); types: a1: string
        return Promise.reject({kind = "Schema", message = a1, cause = a2})
    end,
    rejectEngine = function(a1, a2) -- Line: 61; upvalues: Promise (val); types: a1: string
        return Promise.reject({kind = "Engine", message = a1, cause = a2})
    end,
}