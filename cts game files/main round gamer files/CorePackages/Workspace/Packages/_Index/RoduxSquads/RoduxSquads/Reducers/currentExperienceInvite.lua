-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Reducers.currentExperienceInvite
-- Decompile time: 2.92 ms

local RoduxSquads = script:FindFirstAncestor("RoduxSquads")
local Logger = require(RoduxSquads.Logger)
local Parent = RoduxSquads.Parent
local Cryo = require(Parent.Cryo)
local Rodux = require(Parent.Rodux)
local CurrentExperienceInviteUpdated = require(RoduxSquads.Actions).CurrentExperienceInviteUpdated
local CurrentExperienceInviteDismissed = require(RoduxSquads.Actions).CurrentExperienceInviteDismissed
local CurrentExperienceInviteReceived = require(RoduxSquads.Actions).CurrentExperienceInviteReceived
local ExperienceInviteModel = require(RoduxSquads.Models).ExperienceInviteModel

require(script.Parent.Parent.RoduxSquadsTypes)

return function(a1)
    -- Line: 17
    -- upvalues: Cryo (val), Rodux (val), Logger (val), ExperienceInviteModel (val)
    -- upvalues: CurrentExperienceInviteUpdated (val), CurrentExperienceInviteReceived (val)
    -- upvalues: CurrentExperienceInviteDismissed (val)
    local NetworkingSquads = a1.NetworkingSquads

    local function u2(a1, a2) -- Line: 20; upvalues: Cryo (upval)
        if a1 and a1.notification.experienceInviteId == a2.experienceInviteId then
            if a1.model ~= nil and not (a1.model.versionId < a2.versionId) then
                return a1
            end

            return Cryo.Dictionary.join(
                a1,
                {model = a2}
            )
        end

        return a1
    end

    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[NetworkingSquads.CreateExperienceInvite.Succeeded.name] = function(a1, a2)
        -- Line: 35
        -- upvalues: Logger (upval)
        Logger:debug("Create experience invite success. ExperienceInviteId: {}", a2.responseBody.experienceInviteId)
        return a1
    end

    v1[NetworkingSquads.GetExperienceInvite.Succeeded.name] = function(a1, a2)
        -- Line: 48
        -- upvalues: u2 (val), ExperienceInviteModel (upval)
        local responseBody = a2.responseBody
        assert(responseBody, "Experience invite must exist.")

        return u2(a1, ExperienceInviteModel.format(responseBody))
    end

    v1[NetworkingSquads.VoteForExperienceInvite.Succeeded.name] = function(a1, a2)
        -- Line: 58
        -- upvalues: Logger (upval), u2 (val), ExperienceInviteModel (upval)
        local responseBody = a2.responseBody
        Logger:debug("Vote experience invite success. ExperienceInviteId: {}", responseBody.experienceInviteId)

        return u2(a1, ExperienceInviteModel.format(responseBody))
    end

    v1[CurrentExperienceInviteUpdated.name] = function(a1, a2)
        -- Line: 67
        -- upvalues: u2 (val), ExperienceInviteModel (upval)
        local experienceInvite = a2.payload.experienceInvite
        assert(experienceInvite, "Experience invite must exist.")

        return u2(a1, ExperienceInviteModel.format(experienceInvite))
    end

    v1[CurrentExperienceInviteReceived.name] = function(a1, a2) -- Line: 76
        local experienceInviteId = a2.payload.experienceInviteId

        if a1 ~= nil and a1.notification.experienceInviteId == experienceInviteId then
            return a1
        end

        return {
            notification = {
                experienceInviteId = experienceInviteId,
                membershipEntityId = a2.payload.membershipEntityId,
                notificationId = a2.payload.notificationId,
                isInviter = a2.payload.isInviter,
            },
        }
    end

    v1[CurrentExperienceInviteDismissed.name] = function(a1, a2) -- Line: 100
        if a1 and a1.notification.notificationId == a2.payload.notificationId then
            return nil
        end

        return a1
    end

    return createReducer(nil, v1)
end