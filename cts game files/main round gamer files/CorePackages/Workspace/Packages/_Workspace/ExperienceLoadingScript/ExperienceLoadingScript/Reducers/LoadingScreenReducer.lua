-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceLoadingScript.ExperienceLoadingScript.Reducers.LoadingScreenReducer
-- Decompile time: 2.98 ms

local ExperienceLoadingScript = script:FindFirstAncestor("ExperienceLoadingScript")
local Parent = ExperienceLoadingScript.Parent
local Rodux = require(Parent.Rodux)
local SetIsSubjectToChinaPolicies = require(ExperienceLoadingScript.Actions.SetIsSubjectToChinaPolicies)
local SetGameProductInfo = require(ExperienceLoadingScript.Actions.SetGameProductInfo)
local SetUniverseId = require(ExperienceLoadingScript.Actions.SetUniverseId)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetGameProductInfo.name] = function(a1, a2) -- Line: 10
    return a2.productInfo
end

local v2 = createReducer(nil, v1)
local createReducer_2 = Rodux.createReducer
local v3 = {}

v3[SetUniverseId.name] = function(a1, a2) -- Line: 16
    return {universeId = a2.universeId, placeId = a2.placeId}
end

local v4 = createReducer_2(nil, v3)
local createReducer_3 = Rodux.createReducer
local v5 = {}

v5[SetIsSubjectToChinaPolicies.name] = function(a1, a2) -- Line: 25
    return a2.isSubjectToChinaPolicies
end

return Rodux.combineReducers({isSubjectToChinaPolicies = createReducer_3(nil, v5), productInfo = v2, gameIds = v4})