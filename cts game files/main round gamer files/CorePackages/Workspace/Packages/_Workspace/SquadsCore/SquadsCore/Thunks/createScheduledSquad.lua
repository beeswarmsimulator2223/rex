-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Thunks.createScheduledSquad
-- Decompile time: 3.85 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local createScheduledSquad = require(SquadsCore.NetworkRequests.createScheduledSquad)
local SquadPromptType = require(SquadsCore.Enums.SquadPromptType)

require(SquadsCore.Types)

return function(a1, a2, a3)
    -- Line: 9
    -- upvalues: SquadPromptType (val), createScheduledSquad (val)
    -- types: a1: table, a2: function, a3: function?
    return function(a1_2)
        -- Line: 18
        -- upvalues: a2 (val), SquadPromptType (upval), createScheduledSquad (upval), a1 (val), a3 (val)
        createScheduledSquad(
            a1,
            a3,
            function(a1) -- Line: 19; upvalues: a2 (upval), a1_2 (val), SquadPromptType (upval); types: a1: number
                local v1 = a2
                local v2 = {}
                local ScheduledSquadConflict = if a1 ~= 409 then
                    SquadPromptType.Error
                else
                    SquadPromptType.ScheduledSquadConflict
                v2.promptType = ScheduledSquadConflict

                v1(a1_2, v2)
            end
        )
    end
end