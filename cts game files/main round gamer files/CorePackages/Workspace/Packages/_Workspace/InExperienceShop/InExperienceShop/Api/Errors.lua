-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.Errors
-- Decompile time: 2.63 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local Promise = require(Parent.Promise)

return {
    networkError = function(a1, a2) -- Line: 22; types: a1: string
        return {kind = "Network", message = a1, cause = a2}
    end,
    parseError = function(a1, a2) -- Line: 31; types: a1: string
        return {kind = "Parse", message = a1, cause = a2}
    end,
    schemaError = function(a1, a2) -- Line: 39; types: a1: string
        return {kind = "Schema", message = a1, cause = a2}
    end,
    engineError = function(a1, a2) -- Line: 43; types: a1: string
        return {kind = "Engine", message = a1, cause = a2}
    end,
    badRequestError = function(a1, a2) -- Line: 50; types: a1: string
        return {kind = "BadRequest", message = a1, cause = a2}
    end,
    rejectNetwork = function(a1, a2) -- Line: 57; upvalues: Promise (val); types: a1: string
        return Promise.reject({kind = "Network", message = a1, cause = a2})
    end,
    rejectParse = function(a1, a2) -- Line: 61; upvalues: Promise (val); types: a1: string
        return Promise.reject({kind = "Parse", message = a1, cause = a2})
    end,
    rejectSchema = function(a1, a2) -- Line: 65; upvalues: Promise (val); types: a1: string
        return Promise.reject({kind = "Schema", message = a1, cause = a2})
    end,
    rejectEngine = function(a1, a2) -- Line: 69; upvalues: Promise (val); types: a1: string
        return Promise.reject({kind = "Engine", message = a1, cause = a2})
    end,
    rejectBadRequest = function(a1, a2) -- Line: 73; upvalues: Promise (val); types: a1: string
        return Promise.reject({kind = "BadRequest", message = a1, cause = a2})
    end,
}