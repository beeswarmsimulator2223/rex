-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.reducer.displayOptions
-- Decompile time: 1.43 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = (require(CorePackages.Packages.InGameMenuDependencies)).Rodux
local Parent = script.Parent.Parent
local Constants = require(Parent.Resources.Constants)
local SetInspectMenuEnabled = require(Parent.Actions.SetInspectMenuEnabled)
local SetInputType = require(Parent.Actions.SetInputType)
local InputType = Constants.InputType
local createReducer = Rodux.createReducer
local v1 = {inspectMenuEnabled = true, inputType = InputType.MouseAndKeyboard}
local v2 = {}

v2[SetInspectMenuEnabled.name] = function(a1, a2) -- Line: 20
    return {inspectMenuEnabled = a2.enabled, inputType = a1.inputType}
end

v2[SetInputType.name] = function(a1, a2) -- Line: 27
    return {inspectMenuEnabled = a1.inspectMenuEnabled, inputType = a2.inputType}
end

return createReducer(v1, v2)