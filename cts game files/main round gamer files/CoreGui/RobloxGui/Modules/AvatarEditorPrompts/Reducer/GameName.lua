-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Reducer.GameName
-- Decompile time: 0.97 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Rodux = require(CorePackages.Packages.Rodux)

CoreGui:WaitForChild("RobloxGui")

local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Actions = script.Parent.Parent.Actions
local GameNameFetched = require(Actions.GameNameFetched)
local v1 = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.GameNamePlaceHolder")
local createReducer = Rodux.createReducer
local v2 = {}

v2[GameNameFetched.name] = function(a1, a2) -- Line: 16
    return a2.gameName
end

return createReducer(v1, v2)