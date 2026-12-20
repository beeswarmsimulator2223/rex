-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Thunks.leaveSquad
-- Decompile time: 4.34 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local Logger = require(SquadsCore.Logger)
local SquadLocationEnum = require(SquadsCore.Enums.SquadLocationEnum)

require(SquadsCore.Enums.SquadPromptType)

local SquadRccEventManager = require(SquadsCore.ServiceManager.SquadRccEventManager)
local Promise = require(Parent.Promise)
local CurrentSquadUpdated = require(SquadsCore.RoduxSquads).Actions.CurrentSquadUpdated
local NetworkingSquads = require(SquadsCore.Http.NetworkingSquads)
local GetExperienceInviteRetryAfterStore = require(SquadsCore.Stores.GetExperienceInviteRetryAfterStore)

return function(a1, a2, a3, a4, a5)
    -- Line: 16
    -- upvalues: Promise (val), SquadLocationEnum (val), SquadRccEventManager (val)
    -- upvalues: GetExperienceInviteRetryAfterStore (val), CurrentSquadUpdated (val), NetworkingSquads (val)
    -- upvalues: Logger (val)
    -- types: a2: function, a3: function?, a4: string, a5: boolean
    return function(a1_2)
        -- Line: 23
        -- upvalues: Promise (upval), a3 (val), a4 (val), SquadLocationEnum (upval), SquadRccEventManager (upval)
        -- upvalues: a5 (val), GetExperienceInviteRetryAfterStore (upval), CurrentSquadUpdated (upval)
        -- upvalues: NetworkingSquads (upval), Logger (upval), a1 (val), a2 (val)
        local v1 = a1_2:getState()
        local Squad = v1.Squad

        if Squad then
            Squad = v1.Squad.Squad

            if Squad then
                Squad = v1.Squad.Squad.currentSquad

                if Squad then
                    Squad = v1.Squad.Squad.currentSquad.squadId
                end
            end
        end

        if not Squad then
            return Promise.resolve()
        end

        local function v2()
            -- Line: 35
            -- upvalues: a3 (upval), a4 (upval), SquadLocationEnum (upval), SquadRccEventManager (upval), a5 (upval)
            -- upvalues: GetExperienceInviteRetryAfterStore (upval), Squad (val), a1_2 (val)
            -- upvalues: CurrentSquadUpdated (upval), NetworkingSquads (upval), Logger (upval)
            if a3 then
                a3()
            end

            if a4 == SquadLocationEnum.InExperience then
                SquadRccEventManager:setLeaveSquadPendingAndFireEvent(true, a5)
            end

            GetExperienceInviteRetryAfterStore(false).unblock(Squad)
            a1_2:dispatch((CurrentSquadUpdated(nil)))

            ;((a1_2:dispatch(
                (NetworkingSquads.LeaveSquad.API({squadId = Squad}))
            )):andThen(function()
                -- Line: 51
                -- upvalues: a4 (upval), SquadLocationEnum (upval), SquadRccEventManager (upval), a5 (upval)
                if a4 == SquadLocationEnum.InExperience then
                    SquadRccEventManager:setLeaveSquadPendingAndFireEvent(false, a5)
                end
            end)):catch(function(a1) -- Line: 56; upvalues: Logger (upval)
                Logger:error("Error occured with NetworkingSquads.LeaveSquad: {}", (tostring(a1)))
            end)
        end

        if a1 then
            return a2(
                a1_2,
                {onConfirm = v2, promptType = a1}
            )
        end

        v2()

        return Promise.resolve()
    end
end