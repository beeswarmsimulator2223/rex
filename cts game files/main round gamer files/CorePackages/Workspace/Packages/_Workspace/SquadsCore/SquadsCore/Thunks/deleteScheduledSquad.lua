-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Thunks.deleteScheduledSquad
-- Decompile time: 1.11 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local SquadPromptType = require(SquadsCore.Enums.SquadPromptType)
local deleteScheduledSquad = require(SquadsCore.NetworkRequests.deleteScheduledSquad)

return function(a1, a2, a3)
    -- Line: 6
    -- upvalues: SquadPromptType (val), deleteScheduledSquad (val)
    -- types: a1: number, a2: function, a3: function?
    return function(a1_2)
        -- Line: 11
        -- upvalues: a2 (val), SquadPromptType (upval), deleteScheduledSquad (upval), a1 (val), a3 (val)
        local function u1() -- Line: 12; upvalues: a2 (upval), a1_2 (val), SquadPromptType (upval)
            a2(
                a1_2,
                {promptType = SquadPromptType.Error}
            )
        end

        return a2(
            a1_2,
            {
                onConfirm = function() -- Line: 19; upvalues: deleteScheduledSquad (upval), a1 (upval), a3 (upval), u1 (val)
                    deleteScheduledSquad(
                        {scheduledGroupUpId = a1},
                        a3,
                        u1
                    )
                end,
                promptType = SquadPromptType.ConfirmDeleteScheduledSquad,
            }
        )
    end
end