-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Thunks.reinviteToSquad
-- Decompile time: 2.13 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local NetworkingSquads = require(SquadsCore.Http.NetworkingSquads)
local SquadPromptType = require(SquadsCore.Enums.SquadPromptType)
local Logger = require(Parent.Loggers).Logger
local Promise = require(Parent.Promise)
local u24 = Logger.new(Logger, "SquadsCore")

return function(a1, a2)
    -- Line: 12
    -- upvalues: NetworkingSquads (val), u24 (val), SquadPromptType (val), Promise (val)
    -- types: a1: string, a2: function
    return function(a1_2)
        -- Line: 13
        -- upvalues: NetworkingSquads (upval), a1 (val), u24 (upval), a2 (val), SquadPromptType (upval), Promise (upval)
        return (a1_2:dispatch(
            (NetworkingSquads.ReinviteToSquad.API({squadId = a1}))
        )):catch(function(a1)
            -- Line: 14
            -- upvalues: u24 (upval), a2 (upval), a1_2 (val), SquadPromptType (upval), Promise (upval)
            u24:warning("Error reinviting parent channel participants to squad: {}", if not a1.StatusCode then -1 else a1.StatusCode)

            a2(
                a1_2,
                {hideCancelButton = true, promptType = SquadPromptType.Error}
            )

            return Promise.reject(a1)
        end)
    end
end