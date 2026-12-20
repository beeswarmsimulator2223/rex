-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Common.encodeSquadMembers
-- Decompile time: 1.57 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local Cryo = require(Parent.Cryo)
local encodeUserIds = require(SquadsCore.Common.encodeUserIds)

return function(a1) -- Line: 8; upvalues: Cryo (val), encodeUserIds (val)
    return encodeUserIds(
        (Cryo.List.map(
            a1 or {},
            function(a1) -- Line: 9
                return a1.userId
            end
        ))
    )
end