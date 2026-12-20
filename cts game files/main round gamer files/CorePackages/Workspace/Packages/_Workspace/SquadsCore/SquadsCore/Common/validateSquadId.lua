-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Common.validateSquadId
-- Decompile time: 0.77 ms

local Parent = (script:FindFirstAncestor("SquadsCore")).Parent
local u11 = require(Parent.RegExp)("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$")

return function(a1) -- Line: 9; upvalues: u11 (val); types: a1: string
    if a1 and a1 ~= "" and u11:exec(a1) then
        return true
    end

    return false
end