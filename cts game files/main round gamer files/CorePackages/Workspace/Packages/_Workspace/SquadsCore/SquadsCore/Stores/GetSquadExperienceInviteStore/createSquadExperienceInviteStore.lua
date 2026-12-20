-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Stores.GetSquadExperienceInviteStore.createSquadExperienceInviteStore
-- Decompile time: 3.63 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local Cryo = require(Parent.Cryo)

require(Parent.RoduxSquads)

local Signals = require(Parent.Signals)
local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal
local ExperienceInviteModel = (require(SquadsCore.RoduxSquads)).Models.ExperienceInviteModel

local function getAndUpdateState(a1, a2) -- Line: 34; upvalues: Cryo (val)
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

return function()
    -- Line: 47
    -- upvalues: createSessionScopedSignal (val), Signals (val), ExperienceInviteModel (val), getAndUpdateState (val)
    local v1, u3 = createSessionScopedSignal(false)
    local u6, u7 = createSessionScopedSignal(nil)
    local v2 = Signals.createComputed(function(a1) -- Line: 53; upvalues: u6 (val)
        return u6(a1) ~= nil
    end)

    local function v3(a1) -- Line: 61; upvalues: ExperienceInviteModel (upval), u7 (val), getAndUpdateState (upval)
        assert(a1, "Experience invite must exist.")

        local u8 = ExperienceInviteModel.format(a1)
        u7(function(a1) -- Line: 64; upvalues: getAndUpdateState (upval), u8 (val)
            return getAndUpdateState(a1, u8)
        end)
    end

    return {
        getIsExperienceInvitePending = v1,
        getCurrentExperienceInvite = u6,
        getHasCurrentExperienceInvite = v2,
        currentExperienceInviteStatusUpdated = function(a1) -- Line: 57; upvalues: u3 (val); types: a1: boolean
            u3(a1)
        end,
        currentExperienceInviteReceived = function(a1, a2, a3, a4)
            -- Line: 69
            -- upvalues: u7 (val)
            -- types: a1: string, a2: string, a3: string, a4: boolean
            u7(function(a1_2) -- Line: 76; upvalues: a1 (val), a2 (val), a3 (val), a4 (val)
                if a1_2 ~= nil and a1_2.notification.experienceInviteId == a1 then
                    return a1_2
                end

                return {
                    notification = {
                        experienceInviteId = a1,
                        membershipEntityId = a2,
                        notificationId = a3,
                        isInviter = a4,
                    },
                }
            end)
        end,
        currentExperienceInviteUpdated = v3,
        currentExperienceInviteDismissed = function(a1) -- Line: 91; upvalues: u7 (val); types: a1: string
            u7(function(a1_2) -- Line: 92; upvalues: a1 (val)
                if a1_2 and a1_2.notification.notificationId == a1 then
                    return nil
                end

                return a1_2
            end)
        end,
        getExperienceInviteSucceeded = v3,
        voteForExperienceInviteSucceeded = v3,
        reset = function() -- Line: 100; upvalues: u3 (val), u7 (val)
            u3(false)
            u7(nil)
        end,
    }
end