-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.reducer.gameInfo
-- Decompile time: 1.70 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Cryo = InGameMenuDependencies.Cryo
local Rodux = InGameMenuDependencies.Rodux
local Parent_2 = script.Parent.Parent
local SetGameNameAndDescription = require(Parent_2.Actions.SetGameNameAndDescription)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetGameNameAndDescription.name] = function(a1, a2) -- Line: 15; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {name = a2.gameName, description = a2.gameDescription}
    )
end

return createReducer(
    {name = "Game", description = ""},
    v1
)