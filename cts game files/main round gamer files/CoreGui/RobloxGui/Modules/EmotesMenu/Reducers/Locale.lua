-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Reducers.Locale
-- Decompile time: 1.09 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Parent = script.Parent.Parent
local Actions = Parent.Actions
local SetLocale = require(Actions.SetLocale)
local Constants = require(Parent.Constants)
local createReducer = Rodux.createReducer
local FallbackLocale = Constants.FallbackLocale
local v1 = {}

v1[SetLocale.name] = function(a1, a2) -- Line: 14
    return a2.locale
end

return createReducer(FallbackLocale, v1)