-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.View
-- Decompile time: 0.67 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Parent = script.Parent.Parent
local SetView = require(Parent.Actions.SetView)
local Constants = require(Parent.Constants)
local createReducer = Rodux.createReducer
local Wide = Constants.View.Wide
local v1 = {}

v1[SetView.name] = function(a1, a2) -- Line: 8
    return a2.view
end

return createReducer(Wide, v1)