-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.Locale
-- Decompile time: 0.56 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Parent_2 = script.Parent.Parent
local SetLocale = require(Parent_2.Actions.SetLocale)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetLocale.name] = function(a1, a2) -- Line: 9
    return a2.locale
end

return createReducer("en-us", v1)