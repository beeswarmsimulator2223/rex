-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadExternalContractProvider.makeSquadContract
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("SquadsCore")).Parent
local DefaultSquadContract = require(script.Parent.DefaultSquadContract)

require(script.Parent.SquadContractType)

local Cryo = require(Parent.Cryo)

return function(a1) -- Line: 31; upvalues: Cryo (val), DefaultSquadContract (val); types: a1: table
    return Cryo.Dictionary.union(DefaultSquadContract, a1)
end