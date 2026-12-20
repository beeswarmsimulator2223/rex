-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.IsSubjectToChinaPolicies
-- Decompile time: 0.92 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Parent_2 = script.Parent.Parent
local SetIsSubjectToChinaPolicies = require(Parent_2.Actions.SetIsSubjectToChinaPolicies)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetIsSubjectToChinaPolicies.name] = function(a1, a2) -- Line: 11
    return a2.isSubjectToChinaPolicies
end

return (createReducer(true, v1))