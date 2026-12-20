-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Reducer.GameInfo
-- Decompile time: 1.36 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Actions = script.Parent.Parent.Actions
local SetGameName = require(Actions.SetGameName)
local Parent_4 = script.Parent.Parent

if require(Parent_4.Flags.FFlagTopBarDeprecateGameInfoRodux) then
    return nil
end

local createReducer = Rodux.createReducer
local v1 = {name = RobloxTranslator:FormatByKey("CoreScripts.TopBar.GameNamePlaceHolder")}
local v2 = {}

v2[SetGameName.name] = function(a1, a2) -- Line: 22
    return {name = a2.gameName}
end

return createReducer(v1, v2)