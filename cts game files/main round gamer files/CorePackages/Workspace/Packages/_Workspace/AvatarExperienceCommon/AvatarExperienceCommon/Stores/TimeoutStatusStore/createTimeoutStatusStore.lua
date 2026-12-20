-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Stores.TimeoutStatusStore.createTimeoutStatusStore
-- Decompile time: 39.55 ms

local HttpService = game:GetService("HttpService")
local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local Signals = require(Parent.Signals)
local Promise = require(Parent.Promise)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local createHttpStore = (require(Parent.InternalHttpStore)).createHttpStore
local mutedError = require(Parent.Loggers).mutedError
local Url = (require(Parent.Http)).Url
local getTimeoutEndTime = require(AvatarExperienceCommon.Utils.getTimeoutEndTime)
local FFlagAXTimeoutAcknowledgementGating = (require(Parent.AvatarExperienceFlags)).FFlagAXTimeoutAcknowledgementGating

local function isAcknowledged(a1) -- Line: 101; types: a1: string?
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1 ~= "" then
            v1 = string.sub(a1, 1, 5) ~= "0001-"
        end
    end

    return v1
end

local function getRequiresAcknowledgement(a1) -- Line: 105; types: a1: table?
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1.acknowledgeable == true then
            local acknowledgedTime = a1.acknowledgedTime
            local v2 = false

            if acknowledgedTime ~= nil then
                v2 = false

                if acknowledgedTime ~= "" then
                    v2 = string.sub(acknowledgedTime, 1, 5) ~= "0001-"
                end
            end

            v1 = not v2
        end
    end

    return v1
end

local function getEndDateTime(a1) -- Line: 111; upvalues: getTimeoutEndTime (val); types: a1: table
    local u16 = getTimeoutEndTime(if not a1.details then nil else a1.details.endDate, if not a1.timeoutAction then nil else a1.timeoutAction.endTime)

    if not u16 then
        return nil
    end

    local success, err = pcall(function() -- Line: 120; upvalues: u16 (val)
        return DateTime.fromIsoDate(u16)
    end)

    if success then
        return err
    end

    return nil
end

return function()
    -- Line: 127
    -- upvalues: createSignal (val), createHttpStore (val), Signals (val), FFlagAXTimeoutAcknowledgementGating (val)
    -- upvalues: Url (val), HttpService (val), mutedError (val), Promise (val), createComputed (val)
    -- upvalues: getEndDateTime (val)
    local u2, u3 = createSignal({isTimedOut = false})
    local u4 = false
    local u5 = false
    local u7 = createHttpStore()
    local u8 = nil
    local u9 = nil
    local u11 = {}
    local u12 = 0

    local function extractTimeoutAction(a1, a2) -- Line: 147; types: a1: table, a2: string
        local v1, v2

        if not a1.features then
            return nil
        end

        for i, j in a1.features do
            if j.featureName == a2 and j.v2Recourses then
                v1 = #j.v2Recourses

                if v1 > 0 then
                    v1 = j.v2Recourses[1]

                    if v1 and #v1 > 0 then
                        v2 = v1[1]

                        if v2.timeoutActions and #v2.timeoutActions > 0 then
                            return v2.timeoutActions[1]
                        end
                    end
                end
            end
        end

        return nil
    end

    local u14 = nil
    local u15 = nil
    local v1 = Signals.createEffect(function(a1)
        -- Line: 172
        -- upvalues: u2 (val), FFlagAXTimeoutAcknowledgementGating (upval), u15 (ref), u14 (ref)
        local u3 = u2(a1)
        local endDate = if not u3.details then
            if not u3.timeoutAction then
                nil
            else
                if not u3.timeoutAction.endTime then nil else u3.timeoutAction.endTime
        else
            if not u3.details.endDate then
                if not u3.timeoutAction then
                    nil
                else
                    if not u3.timeoutAction.endTime then nil else u3.timeoutAction.endTime
            else
                u3.details.endDate

        if endDate and endDate ~= "" then
            local success, err = pcall(function() -- Line: 186; upvalues: endDate (val)
                return DateTime.fromIsoDate(endDate)
            end)

            if success and err then
                local v1 = DateTime.now()
                local v2 = err.UnixTimestamp - v1.UnixTimestamp

                if FFlagAXTimeoutAcknowledgementGating and u3.requiresAcknowledgement then
                    local v3 = err.UnixTimestampMillis - v1.UnixTimestampMillis

                    if v3 <= 0 then
                        return
                    end

                    local u38 = task.delay(
                        v3 / 1000 + 1,
                        function() -- Line: 207; upvalues: u15 (upval), u3 (val)
                            u15(u3.featureName)
                        end
                    )

                    return function() -- Line: 212; upvalues: u38 (val)
                        task.cancel(u38)
                    end
                end

                if v2 <= 0 then
                    u14()
                    return
                end

                local u47 = task.delay(
                    v2,
                    function() -- Line: 224; upvalues: u14 (upval)
                        u14()
                    end
                )

                return function() -- Line: 229; upvalues: u47 (val)
                    if u47 then
                        task.cancel(u47)
                    end
                end
            end
        end
    end)

    local function fetchTimeoutDetails(a1, a2)
        -- Line: 237
        -- upvalues: u5 (ref), Url (upval), u7 (val), u9 (ref), Signals (upval), HttpService (upval), u2 (val), u3 (val)
        -- upvalues: FFlagAXTimeoutAcknowledgementGating (upval), mutedError (upval)
        -- types: a1: string, a2: function
        if u5 then
            a2()
            return
        end

        u5 = true
        local v1 = string.format("%sv1/not-approved?abuseVector=%s", Url.USER_MODERATION_URL, a1)
        local u18 = u7.fetch(
            "TimeoutDetails_" .. a1,
            {Method = "GET", Url = v1}
        )

        if u9 then
            u9()
        end

        local function complete() -- Line: 257; upvalues: u5 (upval), a2 (val)
            u5 = false
            a2()
        end

        u9 = Signals.createEffect(function(a1)
            -- Line: 262
            -- upvalues: u18 (val), HttpService (upval), u2 (upval), u3 (upval)
            -- upvalues: FFlagAXTimeoutAcknowledgementGating (upval), u5 (upval), a2 (val), mutedError (upval)
            local v1
            local v2 = u18(a1)

            if v2.status ~= "Success" then
                if v2.status == "Failed" then
                    mutedError("Failed to fetch timeout details")

                    local v3 = u2(a1)
                    u3({
                        error = "Failed to fetch timeout details",
                        isTimedOut = v3.isTimedOut,
                        featureName = v3.featureName,
                        access = v3.access,
                        timeoutAction = v3.timeoutAction,
                        requiresAcknowledgement = if not FFlagAXTimeoutAcknowledgementGating then nil else v3.requiresAcknowledgement,
                    })

                    u5 = false
                    a2()
                end

                return
            end

            local Body = v2.response.Body
            local success, err = pcall(function() -- Line: 266; upvalues: HttpService (upval), Body (val)
                return HttpService:JSONDecode(Body)
            end)

            if success and err then
                v1 = u2(a1)
                u3({
                    isTimedOut = v1.isTimedOut,
                    featureName = v1.featureName,
                    access = v1.access,
                    timeoutAction = v1.timeoutAction,
                    details = err,
                    requiresAcknowledgement = if not FFlagAXTimeoutAcknowledgementGating then nil else v1.requiresAcknowledgement,
                })

                u5 = false
                a2()

                return
            end

            mutedError("Failed to decode timeout details JSON response")

            v1 = u2(a1)
            u3({
                error = "Failed to decode timeout details",
                isTimedOut = v1.isTimedOut,
                featureName = v1.featureName,
                access = v1.access,
                timeoutAction = v1.timeoutAction,
                requiresAcknowledgement = if not FFlagAXTimeoutAcknowledgementGating then nil else v1.requiresAcknowledgement,
            })

            u5 = false
            a2()
        end)
    end

    local function resolvePendingFetches() -- Line: 321; upvalues: u2 (val), u11 (ref)
        local v1 = u2(false)

        for i, j in u11 do
            j(v1)
        end

        u11 = {}
    end

    local function doFetchStatus(a1, a2, a3, a4)
        -- Line: 329
        -- upvalues: u4 (ref), FFlagAXTimeoutAcknowledgementGating (upval), Url (upval), u12 (ref), u9 (ref), u5 (ref)
        -- upvalues: u7 (val), u8 (ref), resolvePendingFetches (val), u2 (val), u3 (val), Signals (upval)
        -- upvalues: HttpService (upval), extractTimeoutAction (val), fetchTimeoutDetails (val), mutedError (upval)
        -- types: a1: string?, a2: string?, a3: boolean?, a4: function?
        local complete, keepStatusWithError, settle, u48, u8_2, v1, v2

        if not u4 then
            u4 = true
            u8_2 = a1 or "AvatarChange"
            v1 = string.format(
                "%saccess-management/v1/feature-access?%s",
                Url.APIS_URL,
                Url:makeQueryString({featureNames = u8_2, nameSpace = a2 or "avatar_marketplace/AvatarMarketPlace"})
            )
            v2 = "TimeoutStatus_" .. u8_2

            if FFlagAXTimeoutAcknowledgementGating and a3 then
                u12 = u12 + 1
                v2 = v2 .. "_" .. tostring(u12)

                if u9 then
                    u9()

                    u9 = nil
                end

                u5 = false
            end

            u48 = u7.fetch(
                v2,
                {Method = "GET", Url = v1}
            )

            if u8 then
                u8()
            end

            function complete() -- Line: 378; upvalues: resolvePendingFetches (upval)
                resolvePendingFetches()
            end

            function settle(a1) -- Line: 382; upvalues: a4 (val); types: a1: boolean
                if a4 then
                    a4(a1)
                end
            end

            function keepStatusWithError(a1)
                -- Line: 389
                -- upvalues: u2 (upval), u3 (upval), u8_2 (val)
                -- types: a1: string
                local v1 = u2(false)
                local v2 = u3
                local v3 = {isTimedOut = v1.isTimedOut}
                local featureName = v1.featureName or u8_2
                v3.featureName = featureName
                v3.access = v1.access
                v3.timeoutAction = v1.timeoutAction
                v3.details = v1.details
                v3.error = a1
                v3.requiresAcknowledgement = v1.requiresAcknowledgement

                v2(v3)
            end

            u8 = Signals.createEffect(function(a1)
                -- Line: 402
                -- upvalues: u48 (val), HttpService (upval), extractTimeoutAction (upval), u8_2 (val), u3 (upval)
                -- upvalues: FFlagAXTimeoutAcknowledgementGating (upval), u4 (upval), a4 (val)
                -- upvalues: fetchTimeoutDetails (upval), complete (val), resolvePendingFetches (upval)
                -- upvalues: mutedError (upval), keepStatusWithError (val)
                local v1 = u48(a1)

                if v1.status ~= "Success" then
                    if v1.status == "Failed" then
                        mutedError("Failed to fetch timeout status")

                        if FFlagAXTimeoutAcknowledgementGating then
                            keepStatusWithError("Failed to fetch timeout status")

                            u4 = false
                            resolvePendingFetches()

                            if a4 then
                                a4(false)
                            end

                            return
                        end

                        u3({
                            isTimedOut = false,
                            error = "Failed to fetch timeout status",
                            featureName = u8_2,
                        })

                        u4 = false
                        resolvePendingFetches()
                    end

                    return
                end

                local Body = v1.response.Body
                local success, err = pcall(function() -- Line: 406; upvalues: HttpService (upval), Body (val)
                    return HttpService:JSONDecode(Body)
                end)

                if success and err then
                    local v2
                    local v3 = extractTimeoutAction(err, u8_2)
                    local v4 = v3 ~= nil
                    local access = nil

                    if err.features then
                        for i, j in err.features do
                            if j.featureName == u8_2 then
                                access = j.access
                                break
                            end
                        end
                    end

                    local v5 = u3
                    local v6 = {isTimedOut = v4, featureName = u8_2, access = access, timeoutAction = v3}

                    if not FFlagAXTimeoutAcknowledgementGating then
                        v2 = nil
                    else
                        v2 = false

                        if v3 ~= nil then
                            v2 = false

                            if v3.acknowledgeable == true then
                                local acknowledgedTime = v3.acknowledgedTime
                                local v7 = false

                                if acknowledgedTime ~= nil then
                                    v7 = false

                                    if acknowledgedTime ~= "" then
                                        v7 = string.sub(acknowledgedTime, 1, 5) ~= "0001-"
                                    end
                                end

                                v2 = not v7
                            end
                        end
                    end

                    v6.requiresAcknowledgement = v2
                    v5(v6)

                    u4 = false

                    if FFlagAXTimeoutAcknowledgementGating and a4 then
                        a4(true)
                    end

                    if v4 and v3 then
                        v5 = v3.featureVector or "avatar_change"
                        fetchTimeoutDetails(v5, complete)

                        return
                    end

                    resolvePendingFetches()

                    return
                end

                mutedError("Failed to decode timeout status JSON response")

                if not FFlagAXTimeoutAcknowledgementGating then
                    u3({
                        isTimedOut = false,
                        error = "Failed to decode timeout status",
                        featureName = u8_2,
                    })

                    u4 = false
                    resolvePendingFetches()

                    return
                end

                keepStatusWithError("Failed to decode timeout status")

                u4 = false
                resolvePendingFetches()

                if a4 then
                    a4(false)
                end
            end)

            return
        end

        if FFlagAXTimeoutAcknowledgementGating and a3 then
            u4 = true
            u8_2 = a1 or "AvatarChange"
            v1 = string.format(
                "%saccess-management/v1/feature-access?%s",
                Url.APIS_URL,
                Url:makeQueryString({featureNames = u8_2, nameSpace = a2 or "avatar_marketplace/AvatarMarketPlace"})
            )
            v2 = "TimeoutStatus_" .. u8_2

            if FFlagAXTimeoutAcknowledgementGating and a3 then
                u12 = u12 + 1
                v2 = v2 .. "_" .. tostring(u12)

                if u9 then
                    u9()

                    u9 = nil
                end

                u5 = false
            end

            u48 = u7.fetch(
                v2,
                {Method = "GET", Url = v1}
            )

            if u8 then
                u8()
            end

            function complete() -- Line: 378; upvalues: resolvePendingFetches (upval)
                resolvePendingFetches()
            end

            function settle(a1) -- Line: 382; upvalues: a4 (val); types: a1: boolean
                if a4 then
                    a4(a1)
                end
            end

            function keepStatusWithError(a1)
                -- Line: 389
                -- upvalues: u2 (upval), u3 (upval), u8_2 (val)
                -- types: a1: string
                local v1 = u2(false)
                local v2 = u3
                local v3 = {isTimedOut = v1.isTimedOut}
                local featureName = v1.featureName or u8_2
                v3.featureName = featureName
                v3.access = v1.access
                v3.timeoutAction = v1.timeoutAction
                v3.details = v1.details
                v3.error = a1
                v3.requiresAcknowledgement = v1.requiresAcknowledgement

                v2(v3)
            end

            u8 = Signals.createEffect(function(a1)
                -- Line: 402
                -- upvalues: u48 (val), HttpService (upval), extractTimeoutAction (upval), u8_2 (val), u3 (upval)
                -- upvalues: FFlagAXTimeoutAcknowledgementGating (upval), u4 (upval), a4 (val)
                -- upvalues: fetchTimeoutDetails (upval), complete (val), resolvePendingFetches (upval)
                -- upvalues: mutedError (upval), keepStatusWithError (val)
                local v1 = u48(a1)

                if v1.status ~= "Success" then
                    if v1.status == "Failed" then
                        mutedError("Failed to fetch timeout status")

                        if FFlagAXTimeoutAcknowledgementGating then
                            keepStatusWithError("Failed to fetch timeout status")

                            u4 = false
                            resolvePendingFetches()

                            if a4 then
                                a4(false)
                            end

                            return
                        end

                        u3({
                            isTimedOut = false,
                            error = "Failed to fetch timeout status",
                            featureName = u8_2,
                        })

                        u4 = false
                        resolvePendingFetches()
                    end

                    return
                end

                local Body = v1.response.Body
                local success, err = pcall(function() -- Line: 406; upvalues: HttpService (upval), Body (val)
                    return HttpService:JSONDecode(Body)
                end)

                if success and err then
                    local v2
                    local v3 = extractTimeoutAction(err, u8_2)
                    local v4 = v3 ~= nil
                    local access = nil

                    if err.features then
                        for i, j in err.features do
                            if j.featureName == u8_2 then
                                access = j.access
                                break
                            end
                        end
                    end

                    local v5 = u3
                    local v6 = {isTimedOut = v4, featureName = u8_2, access = access, timeoutAction = v3}

                    if not FFlagAXTimeoutAcknowledgementGating then
                        v2 = nil
                    else
                        v2 = false

                        if v3 ~= nil then
                            v2 = false

                            if v3.acknowledgeable == true then
                                local acknowledgedTime = v3.acknowledgedTime
                                local v7 = false

                                if acknowledgedTime ~= nil then
                                    v7 = false

                                    if acknowledgedTime ~= "" then
                                        v7 = string.sub(acknowledgedTime, 1, 5) ~= "0001-"
                                    end
                                end

                                v2 = not v7
                            end
                        end
                    end

                    v6.requiresAcknowledgement = v2
                    v5(v6)

                    u4 = false

                    if FFlagAXTimeoutAcknowledgementGating and a4 then
                        a4(true)
                    end

                    if v4 and v3 then
                        v5 = v3.featureVector or "avatar_change"
                        fetchTimeoutDetails(v5, complete)

                        return
                    end

                    resolvePendingFetches()

                    return
                end

                mutedError("Failed to decode timeout status JSON response")

                if not FFlagAXTimeoutAcknowledgementGating then
                    u3({
                        isTimedOut = false,
                        error = "Failed to decode timeout status",
                        featureName = u8_2,
                    })

                    u4 = false
                    resolvePendingFetches()

                    return
                end

                keepStatusWithError("Failed to decode timeout status")

                u4 = false
                resolvePendingFetches()

                if a4 then
                    a4(false)
                end
            end)
        end
    end

    function u15(a1, a2) -- Line: 502; upvalues: doFetchStatus (val); types: a1: string?, a2: string?
        local attempt
        local u2 = 3

        function attempt() -- Line: 504; upvalues: doFetchStatus (upval), a1 (val), a2 (val), u2 (ref), attempt (val)
            doFetchStatus(
                a1,
                a2,
                true,
                function(a1) -- Line: 505; upvalues: u2 (upval), attempt (upval)
                    if not a1 and u2 > 0 then
                        u2 = u2 - 1
                        task.defer(attempt)
                    end
                end
            )
        end

        doFetchStatus(
            a1,
            a2,
            true,
            function(a1) -- Line: 505; upvalues: u2 (ref), attempt (val)
                if not a1 and u2 > 0 then
                    u2 = u2 - 1
                    task.defer(attempt)
                end
            end
        )
    end

    local v2 = createComputed(function(a1) -- Line: 517; upvalues: u2 (val)
        return u2(a1).isTimedOut
    end)
    local v3 = createComputed(function(a1) -- Line: 521; upvalues: u2 (val)
        return u2(a1).details
    end)

    function u14()
        -- Line: 532
        -- upvalues: u9 (ref), u8 (ref), u5 (ref), u4 (ref), u3 (val), resolvePendingFetches (val)
        if u9 then
            u9()

            u9 = nil
        end

        if u8 then
            u8()

            u8 = nil
        end

        u5 = false
        u4 = false

        u3({isTimedOut = false})
        resolvePendingFetches()
    end

    return {
        getStatus = u2,
        getIsTimedOut = v2,
        getTimeoutDetails = v3,
        fetchStatus = function(a1, a2) -- Line: 491; upvalues: doFetchStatus (val); types: a1: string?, a2: string?
            doFetchStatus(a1, a2)
        end,
        fetchStatusAsync = function(a1, a2)
            -- Line: 495
            -- upvalues: Promise (upval), u11 (ref), doFetchStatus (val)
            -- types: a1: string?, a2: string?
            return Promise.new(function(a1_2)
                -- Line: 496
                -- upvalues: u11 (upval), doFetchStatus (upval), a1 (val), a2 (val)
                table.insert(u11, a1_2)
                doFetchStatus(a1, a2)
            end)
        end,
        refreshStatus = u15,
        setStatus = function(a1) -- Line: 526; upvalues: u3 (val); types: a1: table
            u3(a1)
        end,
        clearStatus = u14,
        clearStatusIfServed = function() -- Line: 555; upvalues: u2 (val), getEndDateTime (upval), u14 (ref)
            local v1 = u2(false)
            local v2 = getEndDateTime(v1)

            if v1.isTimedOut and v2 then
                local UnixTimestampMillis = v2.UnixTimestampMillis

                if not (DateTime.now().UnixTimestampMillis < UnixTimestampMillis) then
                    u14()
                    return true
                end
            end

            return false
        end,
        effectDispose = v1,
    }
end