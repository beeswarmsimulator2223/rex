-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Thunks.setRegroupPromptShown
-- Decompile time: 2.56 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local NetworkingSquads = require(SquadsCore.Http.NetworkingSquads)
local RoduxSquads = require(SquadsCore.RoduxSquads)
local Logger = require(SquadsCore.Logger)
local Parent = SquadsCore.Parent
local FFlagEnableSquadRegroupExperimentation = require(Parent.SharedFlags).FFlagEnableSquadRegroupExperimentation

return function(a1)
    -- Line: 10
    -- upvalues: FFlagEnableSquadRegroupExperimentation (val), NetworkingSquads (val), RoduxSquads (val), Logger (val)
    -- types: a1: string
    return function(a1_2)
        -- Line: 11
        -- upvalues: FFlagEnableSquadRegroupExperimentation (upval), NetworkingSquads (upval), a1 (val)
        -- upvalues: RoduxSquads (upval), Logger (upval)
        if not FFlagEnableSquadRegroupExperimentation then
            return
        end

        ;((a1_2:dispatch(
            (NetworkingSquads.SetRegroupPromptShown.API({groupUpId = a1}))
        )):andThen(function(a1) -- Line: 18; upvalues: a1_2 (val), RoduxSquads (upval)
            if a1.success then
                a1_2:dispatch(
                    (RoduxSquads.Actions.SelfPermissionUpdated({canSeeRegroupPromptToast = false}))
                )
            end
        end)):catch(function(a1) -- Line: 25; upvalues: Logger (upval)
            Logger:error("Error occured with NetworkingSquads.SetRegroupPromptShown: {}", (tostring(a1)))
        end)
    end
end