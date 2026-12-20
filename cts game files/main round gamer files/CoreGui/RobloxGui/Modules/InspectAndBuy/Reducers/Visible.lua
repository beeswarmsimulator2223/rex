-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.Visible
-- Decompile time: 0.59 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Parent = script.Parent.Parent
local ShowMenu = require(Parent.Actions.ShowMenu)
local HideMenu = require(Parent.Actions.HideMenu)
local createReducer = Rodux.createReducer
local v1 = {}

v1[ShowMenu.name] = function(a1, a2) -- Line: 8
    return true
end

v1[HideMenu.name] = function(a1, a2) -- Line: 11
    return false
end

return createReducer(true, v1)