-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Reducers.common
-- Decompile time: 1.07 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Rodux = require(CorePackages.Packages.Rodux)
local Parent_2 = script.Parent.Parent
local ShowToast = require(Parent_2.Actions.ShowToast)
local createReducer = Rodux.createReducer
local v1 = {}

v1[ShowToast.name] = function(a1, a2) -- Line: 14; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {toastTitle = a2.toastTitle, toastSubtitle = a2.toastSubtitle}
    )
end

return createReducer(
    {},
    v1
)