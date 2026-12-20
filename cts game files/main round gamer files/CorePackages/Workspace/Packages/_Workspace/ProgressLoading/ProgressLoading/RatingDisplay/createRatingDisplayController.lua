-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.RatingDisplay.createRatingDisplayController
-- Decompile time: 36.55 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local Signals = require(Parent.Signals)

require(Parent.DataHydration.DataHydrationTypes)

local ExperienceGuidelines = require(Parent.DataHydration.ExperienceGuidelines)
local FFlagDataHydrationAccountResetGeneration = require(Parent.DataHydration.FFlagDataHydrationAccountResetGeneration)
local FIntGameJoinRatingDisplayDurationMs = require(ProgressLoading.Flags.FIntGameJoinRatingDisplayDurationMs)
local FIntGameJoinRatingResolveWaitMs = require(ProgressLoading.Flags.FIntGameJoinRatingResolveWaitMs)
local FFlagIarcRejoinSkipMatureHold = require(ProgressLoading.Flags.FFlagIarcRejoinSkipMatureHold)
local FFlagIarcRejoinCheckRatingChange = require(ProgressLoading.Flags.FFlagIarcRejoinCheckRatingChange)

require(script.Parent.RatingDisplayControllerTypes)

local function isShowable(a1) -- Line: 47
    local v1 = false

    if a1.sourceType == "RATING_SOURCE_TYPE_RA" then
        v1 = false

        if type(a1.rating) == "string" then
            v1 = a1.rating ~= ""
        end
    end

    return v1
end

local function requiresHold(a1) -- Line: 53
    return a1.tier == "RATING_TIER_MATURE"
end

local function getDefaultUserId() -- Line: 58
    local LocalPlayer = game:GetService("Players").LocalPlayer

    if LocalPlayer then
        return LocalPlayer.UserId
    end

    local success, err = pcall(function() -- Line: 63
        return (game:GetService("AppStorageService")):GetItem("UserId")
    end)

    if success then
        return tonumber(err) or 0
    end

    return 0
end

return function(a1, a2)
    -- Line: 69
    -- upvalues: ExperienceGuidelines (val), getDefaultUserId (val), FIntGameJoinRatingDisplayDurationMs (val)
    -- upvalues: FIntGameJoinRatingResolveWaitMs (val), Signals (val), FFlagIarcRejoinSkipMatureHold (val)
    -- upvalues: ProgressLoading (val), FFlagIarcRejoinCheckRatingChange (val)
    -- upvalues: FFlagDataHydrationAccountResetGeneration (val)
    -- types: a1: table, a2: table?
    local getAccountResetGeneration, getAndFetchRatingDisplay

    if not a2 or not a2.getAndFetchRatingDisplay then
        local v1 = ExperienceGuidelines.getExperienceGuidelinesStore()
        getAndFetchRatingDisplay = v1.getAndFetchRatingDisplay
        getAccountResetGeneration = v1.getRatingDisplayAccountResetGeneration
    else
        getAndFetchRatingDisplay = a2.getAndFetchRatingDisplay
        getAccountResetGeneration = a2.getAccountResetGeneration
    end

    local getUserId = if not a2 then
        getDefaultUserId
    else
        if not a2.getUserId then getDefaultUserId else a2.getUserId
    local getNowSec = if not a2 then
        function() -- Line: 85
            return os.time()
        end
    else
        if not a2.getNowSec then
            function() -- Line: 85
                return os.time()
            end
        else
            a2.getNowSec
    local u22 = FIntGameJoinRatingDisplayDurationMs
    local u23 = FIntGameJoinRatingResolveWaitMs
    local u37, u38 = Signals.createSignal(if not a1.showedMaturityRating then "Resolving" else "Suppressed")
    local u42, u43 = Signals.createSignal(nil)
    local u47, u48 = Signals.createSignal(false)
    local u52, u53 = Signals.createSignal(false)
    local u57 = Signals.createComputed(function(a1) -- Line: 99; upvalues: u42 (val)
        local v1 = u42(a1)

        if v1 then
            return v1.displayRating
        end

        return nil
    end)
    local u61 = Signals.createComputed(function(a1)
        -- Line: 103
        -- upvalues: FFlagIarcRejoinSkipMatureHold (upval), u42 (val), u57 (val)
        local v1, v2

        if FFlagIarcRejoinSkipMatureHold then
            v1 = u42(a1)
            v2 = false

            if v1 ~= nil then
                v2 = v1.displayRating.tier == "RATING_TIER_MATURE" and not v1.skipHold
            end

            return v2
        end

        v1 = u57(a1)
        v2 = false

        if v1 ~= nil then
            v2 = v1.tier == "RATING_TIER_MATURE"
        end

        return v2
    end)
    local v2 = Signals.createComputed(function(a1) -- Line: 111; upvalues: u37 (val), u47 (val), u52 (val), u61 (val)
        local v1 = u37(a1)

        if v1 == "Resolving" then
            return u47(a1) or u52(a1)
        end

        if v1 ~= "WaitingForPresentation" and v1 ~= "Displaying" then
            return true
        end

        return not u61(a1) or u52(a1)
    end)
    local u66 = false
    local u67 = false
    local u68 = false
    local u69 = nil
    local u70 = nil
    local u71 = nil
    local u72 = nil

    local function cancel(a1) -- Line: 129; types: a1: thread?
        if a1 then
            task.cancel(a1)
        end

        return nil
    end

    local function fingerprintRating(a1) -- Line: 138
        local success, err = pcall(function() -- Line: 139; upvalues: a1 (val)
            return require(script.Parent.RejoinHistory).fingerprint(a1)
        end)

        if success then
            return err
        end

        return nil
    end

    local function recordRejoin(a1, a2)
        -- Line: 145
        -- upvalues: getUserId (val), getNowSec (val), ProgressLoading (upval)
        -- types: a1: number, a2: string
        local success, err = pcall(function()
            -- Line: 146
            -- upvalues: getUserId (upval), a1 (val), a2 (val), getNowSec (upval)
            return require(script.Parent.RejoinHistory).record(getUserId(), a1, a2, getNowSec())
        end)

        if not success or not err then
            require(ProgressLoading.LoadingScreenTelemetry).countRatingRejoinRecordFailed()
        end
    end

    local function evaluateRejoin(a1, a2)
        -- Line: 155
        -- upvalues: getUserId (val), getNowSec (val), FFlagIarcRejoinCheckRatingChange (upval)
        -- types: a1: number, a2: string
        local success, err = pcall(function()
            -- Line: 156
            -- upvalues: getUserId (upval), a1 (val), a2 (val), getNowSec (upval)
            -- upvalues: FFlagIarcRejoinCheckRatingChange (upval)
            return require(script.Parent.RejoinHistory).evaluate(getUserId(), a1, a2, getNowSec(), not FFlagIarcRejoinCheckRatingChange)
        end)

        if success then
            return err
        end

        return {skip = false, reason = "StorageError"}
    end

    local function reportPresented()
        -- Line: 168
        -- upvalues: u66 (ref), u37 (val), u70 (ref), u38 (val), u71 (ref), u22 (val)
        -- upvalues: FFlagIarcRejoinSkipMatureHold (upval), u42 (val), getUserId (val), getNowSec (val)
        -- upvalues: ProgressLoading (upval)
        if not u66 and u37(false) == "WaitingForPresentation" then
            u70 = os.clock()
            u38("Displaying")

            u71 = task.delay(
                u22 / 1000,
                function()
                    -- Line: 174
                    -- upvalues: u71 (upval), FFlagIarcRejoinSkipMatureHold (upval), u42 (upval), getUserId (upval)
                    -- upvalues: getNowSec (upval), ProgressLoading (upval), u38 (upval)
                    u71 = nil

                    if FFlagIarcRejoinSkipMatureHold then
                        local v1 = u42(false)

                        if v1 and v1.rejoinFingerprint then
                            local universeId = v1.universeId
                            local rejoinFingerprint = v1.rejoinFingerprint
                            local success, err = pcall(function()
                                -- Line: 146
                                -- upvalues: getUserId (upval), universeId (val), rejoinFingerprint (val)
                                -- upvalues: getNowSec (upval)
                                return require(script.Parent.RejoinHistory).record(getUserId(), universeId, rejoinFingerprint, getNowSec())
                            end)

                            if not success or not err then
                                require(ProgressLoading.LoadingScreenTelemetry).countRatingRejoinRecordFailed()
                            end
                        end
                    end

                    u38("Complete")
                end
            )
        end
    end

    local u125 = nil

    if not a1.showedMaturityRating then
        if not a1.showedMaturityRating then
            u125 = Signals.createEffect(function(a1_2)
                -- Line: 213
                -- upvalues: a1 (val), u69 (ref), u71 (ref), u70 (ref), u43 (val), u38 (val), u68 (ref), u53 (val)
                -- upvalues: FFlagDataHydrationAccountResetGeneration (upval), getAccountResetGeneration (ref)
                -- upvalues: getAndFetchRatingDisplay (ref), u48 (val), u67 (ref), FFlagIarcRejoinSkipMatureHold (upval)
                -- upvalues: evaluateRejoin (val), ProgressLoading (upval)
                local v1, v2
                local v3 = a1.getUniverseId(a1_2)

                if v3 <= 0 then
                    return
                end

                if u69 ~= nil then
                    if u69 == v3 then
                        return
                    end

                    u69 = nil
                    v1 = u71

                    if v1 then
                        task.cancel(v1)
                    end

                    u71 = nil
                    u70 = nil

                    u43(nil)
                    u38("Resolving")

                    if u68 then
                        u53(true)
                    end
                end

                if FFlagDataHydrationAccountResetGeneration and getAccountResetGeneration then
                    getAccountResetGeneration(a1_2)
                end

                local v4 = getAndFetchRatingDisplay(v3)
                v1 = v4.status(a1_2)

                u48(v1 == "Failed")

                if v2 and u67 then
                    u53(true)
                end

                if v1 ~= "Ready" then
                    return
                end

                u69 = v3
                local v5 = v4.data(a1_2)
                local displayRating = if not v5 then nil else v5.displayRating

                if displayRating then
                    local v6 = false

                    if displayRating.sourceType == "RATING_SOURCE_TYPE_RA" then
                        v6 = false

                        if type(displayRating.rating) == "string" then
                            v6 = displayRating.rating ~= ""
                        end
                    end

                    if v6 then
                        v6 = {universeId = v3, displayRating = displayRating}

                        if FFlagIarcRejoinSkipMatureHold then
                            local v7 = displayRating.tier == "RATING_TIER_MATURE"

                            if v7 then
                                local success, err = pcall(function() -- Line: 139; upvalues: displayRating (val)
                                    return require(script.Parent.RejoinHistory).fingerprint(displayRating)
                                end)
                                v7 = if not success then nil else err
                                local v8 = if not v7 then nil else evaluateRejoin(v3, v7)

                                if v8 then
                                    require(ProgressLoading.LoadingScreenTelemetry).countRatingRejoinEvaluated(v8)

                                    v6.skipHold = v8.skip
                                end

                                v6.rejoinFingerprint = v7
                            end
                        end

                        u43(v6)
                        u38("WaitingForPresentation")

                        return
                    end
                end

                u38("Suppressed")
            end)
        end
    elseif FFlagIarcRejoinSkipMatureHold then
        local u89 = nil
        u125 = Signals.createEffect(function(a1_2)
            -- Line: 190
            -- upvalues: a1 (val), u89 (ref), FFlagDataHydrationAccountResetGeneration (upval)
            -- upvalues: getAccountResetGeneration (ref), getAndFetchRatingDisplay (ref), getUserId (val)
            -- upvalues: getNowSec (val), ProgressLoading (upval)
            local u4 = a1.getUniverseId(a1_2)

            if not (u4 <= 0) and u4 ~= u89 then
                if FFlagDataHydrationAccountResetGeneration and getAccountResetGeneration then
                    getAccountResetGeneration(a1_2)
                end

                local v1 = getAndFetchRatingDisplay(u4)

                if v1.status(a1_2) ~= "Ready" then
                    return
                end

                u89 = u4
                local v2 = v1.data(a1_2)
                local displayRating = if not v2 then nil else v2.displayRating

                if displayRating then
                    local v3 = false

                    if displayRating.sourceType == "RATING_SOURCE_TYPE_RA" then
                        v3 = false

                        if type(displayRating.rating) == "string" then
                            v3 = displayRating.rating ~= ""
                        end
                    end

                    if v3 and displayRating.tier == "RATING_TIER_MATURE" then
                        local success, err = pcall(function() -- Line: 139; upvalues: displayRating (val)
                            return require(script.Parent.RejoinHistory).fingerprint(displayRating)
                        end)
                        local u47 = if not success then nil else err

                        if u47 then
                            local success_2, err_2 = pcall(function()
                                -- Line: 146
                                -- upvalues: getUserId (upval), u4 (val), u47 (val), getNowSec (upval)
                                return require(script.Parent.RejoinHistory).record(getUserId(), u4, u47, getNowSec())
                            end)

                            if not success_2 or not err_2 then
                                require(ProgressLoading.LoadingScreenTelemetry).countRatingRejoinRecordFailed()
                            end
                        end
                    end
                end
            end
        end)
    elseif not a1.showedMaturityRating then
        u125 = Signals.createEffect(function(a1_2)
            -- Line: 213
            -- upvalues: a1 (val), u69 (ref), u71 (ref), u70 (ref), u43 (val), u38 (val), u68 (ref), u53 (val)
            -- upvalues: FFlagDataHydrationAccountResetGeneration (upval), getAccountResetGeneration (ref)
            -- upvalues: getAndFetchRatingDisplay (ref), u48 (val), u67 (ref), FFlagIarcRejoinSkipMatureHold (upval)
            -- upvalues: evaluateRejoin (val), ProgressLoading (upval)
            local v1, v2
            local v3 = a1.getUniverseId(a1_2)

            if v3 <= 0 then
                return
            end

            if u69 ~= nil then
                if u69 == v3 then
                    return
                end

                u69 = nil
                v1 = u71

                if v1 then
                    task.cancel(v1)
                end

                u71 = nil
                u70 = nil

                u43(nil)
                u38("Resolving")

                if u68 then
                    u53(true)
                end
            end

            if FFlagDataHydrationAccountResetGeneration and getAccountResetGeneration then
                getAccountResetGeneration(a1_2)
            end

            local v4 = getAndFetchRatingDisplay(v3)
            v1 = v4.status(a1_2)

            u48(v1 == "Failed")

            if v2 and u67 then
                u53(true)
            end

            if v1 ~= "Ready" then
                return
            end

            u69 = v3
            local v5 = v4.data(a1_2)
            local displayRating = if not v5 then nil else v5.displayRating

            if displayRating then
                local v6 = false

                if displayRating.sourceType == "RATING_SOURCE_TYPE_RA" then
                    v6 = false

                    if type(displayRating.rating) == "string" then
                        v6 = displayRating.rating ~= ""
                    end
                end

                if v6 then
                    v6 = {universeId = v3, displayRating = displayRating}

                    if FFlagIarcRejoinSkipMatureHold then
                        local v7 = displayRating.tier == "RATING_TIER_MATURE"

                        if v7 then
                            local success, err = pcall(function() -- Line: 139; upvalues: displayRating (val)
                                return require(script.Parent.RejoinHistory).fingerprint(displayRating)
                            end)
                            v7 = if not success then nil else err
                            local v8 = if not v7 then nil else evaluateRejoin(v3, v7)

                            if v8 then
                                require(ProgressLoading.LoadingScreenTelemetry).countRatingRejoinEvaluated(v8)

                                v6.skipHold = v8.skip
                            end

                            v6.rejoinFingerprint = v7
                        end
                    end

                    u43(v6)
                    u38("WaitingForPresentation")

                    return
                end
            end

            u38("Suppressed")
        end)
    end

    local function stop(a1) -- Line: 268; upvalues: u66 (ref), u125 (ref), u71 (ref), u72 (ref), u38 (val)
        u66 = true

        if u125 then
            u125()

            u125 = nil
        end

        local v1 = u71

        if v1 then
            task.cancel(v1)
        end

        u71 = nil
        v1 = u72

        if v1 then
            task.cancel(v1)
        end

        u72 = nil

        if a1 then
            u38(a1)
        end
    end

    return {
        getPhase = u37,
        getDisplayRating = u57,
        getRequiresHold = u61,
        getCanDismiss = v2,
        getRemainingMs = function() -- Line: 286; upvalues: u37 (val), u22 (val), u70 (ref)
            local v1 = u37(false)

            if v1 == "WaitingForPresentation" then
                return u22
            end

            if v1 == "Displaying" and u70 then
                return (math.max(0, u22 - ((os.clock()) - u70) * 1000))
            end

            return 0
        end,
        setLoadingReady = function()
            -- Line: 295
            -- upvalues: u66 (ref), u67 (ref), u47 (val), u53 (val), u72 (ref), u23 (val), u68 (ref), u37 (val)
            if not u66 and not u67 then
                u67 = true

                if u47(false) then
                    u53(true)
                    return
                end

                u72 = task.delay(
                    u23 / 1000,
                    function() -- Line: 304; upvalues: u72 (upval), u68 (upval), u37 (upval), u53 (upval)
                        u72 = nil
                        u68 = true

                        if u37(false) == "Resolving" then
                            u53(true)
                        end
                    end
                )
            end
        end,
        reportPresented = reportPresented,
        abort = function() -- Line: 313; upvalues: u37 (val), u66 (ref), u125 (ref), u71 (ref), u72 (ref), u38 (val)
            local v1 = u37(false)
            local v2 = if v1 == "Complete" then nil else if v1 ~= "Suppressed" then "Aborted" else nil
            u66 = true

            if u125 then
                u125()

                u125 = nil
            end

            local v3 = u71

            if v3 then
                task.cancel(v3)
            end

            u71 = nil
            v3 = u72

            if v3 then
                task.cancel(v3)
            end

            u72 = nil

            if v2 then
                u38(v2)
            end
        end,
        destroy = function() -- Line: 317; upvalues: u66 (ref), u125 (ref), u71 (ref), u72 (ref)
            u66 = true

            if u125 then
                u125()

                u125 = nil
            end

            local v1 = u71

            if v1 then
                task.cancel(v1)
            end

            u71 = nil
            v1 = u72

            if v1 then
                task.cancel(v1)
            end

            u72 = nil
        end,
    }
end