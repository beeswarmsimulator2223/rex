-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Reducers.Layout
-- Decompile time: 0.98 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Parent = script.Parent.Parent
local Actions = Parent.Actions
local SetLayout = require(Actions.SetLayout)
local Constants = require(Parent.Constants)
local createReducer = Rodux.createReducer
local Large = Constants.Layout.Large
local v1 = {}

v1[SetLayout.name] = function(a1, a2) -- Line: 14
    return a2.layout
end

return createReducer(Large, v1)