-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Communication
-- Decompile time: 8.23 ms

local CrossExperience = script:FindFirstAncestor("CrossExperience")
local ExperienceService = game:GetService("ExperienceService")
local HttpService = game:GetService("HttpService")
local logEvent = require(CrossExperience.Analytics.CrossExperienceAnalytics).logEvent
local Constants = require(CrossExperience.Constants)
local getMemStorageKey = require(CrossExperience.Utils.getMemStorageKey)
local EventNames = require(CrossExperience.Analytics.EventNames)
local Logger = require(CrossExperience.Logger)

require(CrossExperience.Types)

local FFlagFixCrossExperienceVoiceExecutePrint = (require(CrossExperience.dependencies)).SharedFlags.FFlagFixCrossExperienceVoiceExecutePrint

local function u42() -- Line: 21
end

local function u43(a1, a2, a3, a4)
    -- Line: 23
    -- upvalues: ExperienceService (val), FFlagFixCrossExperienceVoiceExecutePrint (val), Logger (val)
    -- types: a1: string, a3: function, a4: function
    local success, err = pcall(function()
        -- Line: 24
        -- upvalues: ExperienceService (upval), a1 (val), a2 (val), a3 (val)
        -- upvalues: FFlagFixCrossExperienceVoiceExecutePrint (upval), Logger (upval), a4 (val)
        ExperienceService:ExecuteCrossExperienceCall(
            a1,
            a2,
            function(a1) -- Line: 25; upvalues: a3 (upval)
                if a3 then
                    a3(a1)
                end
            end,
            function(a1)
                -- Line: 29
                -- upvalues: FFlagFixCrossExperienceVoiceExecutePrint (upval), Logger (upval), a4 (upval)
                -- types: a1: string
                if not FFlagFixCrossExperienceVoiceExecutePrint then
                    print("[CrossExperience] Error executing call", a1)
                else
                    Logger:warning("Error executing call: {}", a1)
                end

                if a4 then
                    a4(a1)
                end
            end
        )
    end)

    if not success then
        if not FFlagFixCrossExperienceVoiceExecutePrint then
            print("[CrossExperience] Error executing call pcall", a1, err)
        else
            Logger:warning("Error executing call pcall: {} {}", a1, err)
        end

        if a4 then
            a4("[CrossExperience] Error executing call pcall")
        end
    end
end

local function u44(a1, a2, a3, a4)
    -- Line: 54
    -- upvalues: getMemStorageKey (val), Constants (val), logEvent (val), EventNames (val), u43 (val)
    -- types: a3: function, a4: function
    logEvent(
        EventNames.NotifyObserver,
        {
            eventName = a1.NOTIFY,
            clientTimeStamp = os.time(),
            cevJoinAttemptId = getMemStorageKey(Constants.CEV_JOIN_ATTEMPT_ID_KEY),
        }
    )

    u43(a1.NOTIFY, a2, a3, a4)
end

local function u46(a1, a2, a3, a4, a5)
    -- Line: 74
    -- upvalues: HttpService (val), logEvent (val), EventNames (val), getMemStorageKey (val), Constants (val), u43 (val)
    -- types: a3: function, a4: function, a5: function
    local v1 = HttpService:GenerateGUID(false)
    logEvent(
        EventNames.AddObserver,
        {
            eventName = a2.ADD_OBSERVER,
            clientTimeStamp = os.time(),
            cevJoinAttemptId = getMemStorageKey(Constants.CEV_JOIN_ATTEMPT_ID_KEY),
        }
    )

    u43(
        a2.ADD_OBSERVER,
        {observerId = v1, experienceType = a1},
        a3,
        a5
    )

    return v1
end

local function u48(a1, a2, a3, a4, a5)
    -- Line: 99
    -- upvalues: logEvent (val), EventNames (val), getMemStorageKey (val), Constants (val), u43 (val)
    -- types: a3: string, a4: function, a5: function
    logEvent(
        EventNames.RemoveObserver,
        {
            eventName = a2.REMOVE_OBSERVER,
            clientTimeStamp = os.time(),
            cevJoinAttemptId = getMemStorageKey(Constants.CEV_JOIN_ATTEMPT_ID_KEY),
        }
    )

    u43(
        a2.REMOVE_OBSERVER,
        {observerId = a3, experienceType = a1},
        a4,
        a5
    )
end

return {
    execute = u43,
    notify = function(a1, a2) -- Line: 70; upvalues: u44 (val), u42 (val)
        u44(a1, a2, u42, u42)
    end,
    notifyWithCallbacks = u44,
    addObserver = function(a1, a2, a3) -- Line: 95; upvalues: u46 (val), u42 (val); types: a3: function
        return (u46(a1, a2, a3, u42, u42))
    end,
    addObserverWithCallbacks = u46,
    removeObserver = function(a1, a2, a3) -- Line: 117; upvalues: u48 (val), u42 (val); types: a3: string
        return u48(a1, a2, a3, u42, u42)
    end,
    removeObserverWithCallbacks = u48,
}