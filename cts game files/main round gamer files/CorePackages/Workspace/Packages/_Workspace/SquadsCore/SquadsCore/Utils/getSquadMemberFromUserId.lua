-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Utils.getSquadMemberFromUserId
-- Decompile time: 3.95 ms

local Parent = script:FindFirstAncestor("SquadsCore").Parent
local Cryo = require(Parent.Cryo)

require(Parent.RoduxSquads)

return function(a1, a2) -- Line: 18; upvalues: Cryo (val); types: a2: string
    if a1 and a1.members then
        local v1 = Cryo.List.findWhere(
            a1.members,
            function(a1) -- Line: 20; upvalues: a2 (val)
                return a1.userId == a2
            end
        )

        if v1 then
            return a1.members[v1]
        end
    end

    return nil
end