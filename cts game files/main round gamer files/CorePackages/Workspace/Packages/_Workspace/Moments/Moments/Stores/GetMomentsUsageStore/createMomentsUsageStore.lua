-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetMomentsUsageStore.createMomentsUsageStore
-- Decompile time: 12.01 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local HttpClient = require(Parent.HttpClient)
local MomentsCommon = require(Parent.MomentsCommon)
local createMomentsUsageHeartbeat = require(Parent.MomentsCommon.createMomentsUsageHeartbeat)
local Signals = require(Parent.Signals)

require(Parent.DataHydration.MomentsStoreTypes)

local FIntMomentsUsageHeartbeatIntervalSec = require(Moments.Flags.FIntMomentsUsageHeartbeatIntervalSec)
local FIntMomentsUsageResumePollSec = require(Moments.Flags.FIntMomentsUsageResumePollSec)
local Analytics = MomentsCommon.Analytics

local function defaultPostHeartbeat() -- Line: 67; upvalues: Parent (val), HttpClient (val)
    return HttpClient.asPromise(require(Parent.DataHydration.MomentsPostMomentsUsageHeartbeat)())
end

local function defaultGetUsage() -- Line: 72; upvalues: Parent (val), HttpClient (val)
    return HttpClient.asPromise(require(Parent.DataHydration.MomentsGetMomentsUsage)())
end

local function defaultGetHasDailyLimit(a1) -- Line: 77; upvalues: MomentsCommon (val)
    return MomentsCommon.Stores.GetMomentsCapabilities(false).getHasDailyLimit(a1)
end

local function defaultGetIsInExperience(a1) -- Line: 81; upvalues: Moments (val)
    return require(Moments.Stores.GetMomentsPreferencesStore)(false).getIsTeleporting(a1)
end

local function defaultLifecycleObserver() -- Line: 85
    local success, err = pcall(function() -- Line: 86
        return game:GetService("AppLifecycleObserverService")
    end)

    if success then
        return err
    end

    return nil
end

return function(a1)
    -- Line: 92
    -- upvalues: defaultPostHeartbeat (val), defaultGetUsage (val), defaultGetHasDailyLimit (val)
    -- upvalues: defaultGetIsInExperience (val), Signals (val), createMomentsUsageHeartbeat (val)
    -- upvalues: FIntMomentsUsageHeartbeatIntervalSec (val), Analytics (val), FIntMomentsUsageResumePollSec (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local postHeartbeat = v1.postHeartbeat

    if not postHeartbeat then
        postHeartbeat = defaultPostHeartbeat
    end

    local getUsage = v1.getUsage

    if not getUsage then
        getUsage = defaultGetUsage
    end

    local getHasDailyLimit = v1.getHasDailyLimit

    if not getHasDailyLimit then
        getHasDailyLimit = defaultGetHasDailyLimit
    end

    local getIsInExperience = v1.getIsInExperience

    if not getIsInExperience then
        getIsInExperience = defaultGetIsInExperience
    end

    local u18, u19 = Signals.createSignal(false)
    local v2, u24 = Signals.createSignal(0)
    local u25 = false
    local u26 = true
    local u27 = false
    local u28 = false
    local u29 = false
    local u30 = nil
    local u31 = nil

    local function reconcile() -- Line: 111; upvalues: u18 (val), u30 (ref), u25 (ref), u28 (ref), u31 (ref)
        local v1 = u18(false)
        local v2 = v1 or not u25

        u30.setSuspended(v2)

        local v3 = v1 and u30.getIsWatching()

        if v3 ~= u28 then
            u28 = v3

            if v3 then
                u31.start("time_limit_poll")
                return
            end

            u31.stop()
        end
    end

    local function applyUsage(a1) -- Line: 131; upvalues: u29 (ref), u24 (val), u19 (val), reconcile (val), u18 (val)
        if u29 then
            return
        end

        if 0 <= a1.limitSeconds and a1.remainingSeconds <= 0 then
            u24(a1.limitSeconds)
            u19(true)
            reconcile()

            return
        end

        if u18(false) then
            u19(false)
            reconcile()
        end
    end

    local function ignoreFailure() -- Line: 144
    end

    local function checkUsage() -- Line: 150; upvalues: getUsage (val), applyUsage (val), ignoreFailure (val)
        (getUsage():andThen(applyUsage)):catch(ignoreFailure)
    end

    u30 = createMomentsUsageHeartbeat(
        FIntMomentsUsageHeartbeatIntervalSec,
        function() -- Line: 146; upvalues: postHeartbeat (val), applyUsage (val), ignoreFailure (val)
            (postHeartbeat():andThen(applyUsage)):catch(ignoreFailure)
        end,
        function(a1)
            -- Line: 157
            -- upvalues: u18 (val), getUsage (val), applyUsage (val), ignoreFailure (val)
            -- types: a1: boolean
            if a1 and u18(false) then
                (getUsage():andThen(applyUsage)):catch(ignoreFailure)
            end
        end,
        v1.scheduler,
        v1.clock
    )
    u31 = Analytics.createMomentsSessionHeartbeat(
        FIntMomentsUsageResumePollSec,
        function(a1)
            -- Line: 165
            -- upvalues: getUsage (val), applyUsage (val), ignoreFailure (val)
            -- types: a1: string
            (getUsage():andThen(applyUsage)):catch(ignoreFailure)
        end,
        v1.scheduler
    )

    local function applyForeground() -- Line: 169; upvalues: u30 (ref), u26 (ref), u27 (ref), reconcile (val)
        local v1 = u26 and not u27
        u30.setForegrounded(v1)
        reconcile()
    end

    local u67 = Signals.createEffect(function(a1)
        -- Line: 174
        -- upvalues: u25 (ref), getHasDailyLimit (val), reconcile (val)
        u25 = getHasDailyLimit(a1)
        reconcile()
    end)
    local u72 = Signals.createEffect(function(a1)
        -- Line: 178
        -- upvalues: u27 (ref), getIsInExperience (val), u30 (ref), u26 (ref), reconcile (val)
        u27 = getIsInExperience(a1)
        local v1 = u26 and not u27

        u30.setForegrounded(v1)
        reconcile()
    end)
    local u75 = 0
    local lifecycleObserver = v1.lifecycleObserver

    if not lifecycleObserver then
        local success, err = pcall(function() -- Line: 86
            return game:GetService("AppLifecycleObserverService")
        end)
        lifecycleObserver = if not success then nil else err
    end

    local u84 = {}

    if lifecycleObserver ~= nil then
        table.insert(
            u84,
            (lifecycleObserver.OnHide:Connect(function()
                -- Line: 213
                -- upvalues: u26 (ref), u30 (ref), u27 (ref), reconcile (val)
                u26 = false
                local v1 = u26 and not u27

                u30.setForegrounded(v1)
                reconcile()
            end))
        )

        table.insert(
            u84,
            (lifecycleObserver.OnUnhide:Connect(function()
                -- Line: 219
                -- upvalues: u26 (ref), u30 (ref), u27 (ref), reconcile (val)
                u26 = true
                local v1 = u26 and not u27

                u30.setForegrounded(v1)
                reconcile()
            end))
        )
    end

    return {
        getIsLimitReached = u18,
        getLimitSeconds = v2,
        markLimitReached = function(a1) -- Line: 125; upvalues: u24 (val), u19 (val), reconcile (val); types: a1: number
            u24(a1)
            u19(true)
            reconcile()
        end,
        checkForMoreTime = function() -- Line: 225; upvalues: u18 (val), getUsage (val), applyUsage (val), ignoreFailure (val)
            if u18(false) then
                (getUsage():andThen(applyUsage)):catch(ignoreFailure)
            end
        end,
        setTabFocused = function(a1) -- Line: 183; upvalues: u30 (ref), reconcile (val); types: a1: boolean
            u30.setTabFocused(a1)
            reconcile()
        end,
        setForegrounded = function(a1) -- Line: 188; upvalues: u26 (ref), u30 (ref), u27 (ref), reconcile (val); types: a1: boolean
            u30.setForegrounded(a1 and not u27)
            reconcile()
        end,
        retainWatching = function() -- Line: 194; upvalues: u75 (ref), u30 (ref), reconcile (val)
            u75 = u75 + 1
            u30.setTabFocused(true)
            reconcile()

            local u8 = false

            return function() -- Line: 198; upvalues: u8 (ref), u75 (upval), u30 (upval), reconcile (upval)
                if u8 then
                    return
                end

                u8 = true
                u75 = u75 - 1
                local v1 = u75 > 0

                u30.setTabFocused(v1)
                reconcile()
            end
        end,
        dispose = function() -- Line: 231; upvalues: u29 (ref), u67 (val), u72 (val), u30 (ref), u31 (ref), u84 (val)
            u29 = true
            u67()
            u72()
            u30.stop()
            u31.stop()

            for i, j in u84 do
                j:Disconnect()
            end
        end,
    }
end