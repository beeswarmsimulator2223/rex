-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.installReducer.SquadPromptReducer
-- Decompile time: 1.81 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local SetSquadPrompt = require(SquadsCore.Actions.SetSquadPrompt)
local CloseSquadPrompt = require(SquadsCore.Actions.CloseSquadPrompt)
local Cryo = require(Parent.Cryo)
local createReducer = (require(Parent.Rodux)).createReducer
local v1 = {}

v1[SetSquadPrompt.name] = function(a1, a2) -- Line: 13; upvalues: Cryo (val)
    local join = Cryo.Dictionary.join
    local v1 = {}
    local arguments = a2.arguments or {}
    v1.arguments = arguments

    return join(a1, v1)
end

v1[CloseSquadPrompt.name] = function(a1, a2) -- Line: 18
    return {arguments = {}}
end

return createReducer(
    {arguments = {}},
    v1
)