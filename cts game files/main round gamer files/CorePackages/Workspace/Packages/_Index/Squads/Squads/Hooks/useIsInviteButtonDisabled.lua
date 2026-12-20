-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Hooks.useIsInviteButtonDisabled
-- Decompile time: 1.58 ms

local Squads = script:FindFirstAncestor("Squads")
local dependencies = require(Squads.dependencies)
local Cryo = dependencies.Cryo
local React = dependencies.React

return function(a1, a2, a3) -- Line: 15; upvalues: React (val), Cryo (val); types: a1: number
    return React.useMemo(
        function() -- Line: 16; upvalues: a3 (val), a1 (val), Cryo (upval), a2 (val)
            if a3 == nil then
                return a1 == 0
            end

            local v1 = Cryo.List.toSet(a3)

            if a1 < #a3 then
                return false
            end

            for i, j in a2 do
                if not v1[tostring(i)] then
                    return false
                end
            end

            return true
        end,
        {a1, a2, a3}
    )
end