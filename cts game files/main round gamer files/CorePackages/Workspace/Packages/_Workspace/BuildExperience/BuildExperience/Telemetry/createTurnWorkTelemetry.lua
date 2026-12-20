-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.createTurnWorkTelemetry
-- Decompile time: 20.67 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local createAppVisibilityTracker = require(BuildExperience.Telemetry.createAppVisibilityTracker)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local summarizeSteps = require(BuildExperience.Telemetry.summarizeSteps)

local function getAppLifecycleObserverService() -- Line: 53
    local success, err = pcall(function() -- Line: 54
        return game:GetService("AppLifecycleObserverService")
    end)

    if success then
        return err
    end

    return nil
end

local u18 = nil

local function getIsNeverHidden() -- Line: 64
    return false
end

local function getWallClockSeconds() -- Line: 70
    return DateTime.now().UnixTimestampMillis / 1000
end

return function(a1, a2)
    -- Line: 79
    -- upvalues: getWallClockSeconds (val), u18 (ref), createAppVisibilityTracker (val), getIsNeverHidden (val)
    -- upvalues: summarizeSteps (val), sendBuildExperienceEvent (val)
    -- types: a1: function, a2: table?
    local appLifecycleObserverService, isAppHidden
    local v1 = a2 or {}
    local now = v1.now

    if not now then
        now = getWallClockSeconds
    end

    if v1.appLifecycleObserverService == nil then
        local success, err = pcall(function() -- Line: 54
            return game:GetService("AppLifecycleObserverService")
        end)
        appLifecycleObserverService = if not success then nil else err
    else
        appLifecycleObserverService = v1.appLifecycleObserverService
    end

    if v1.isAppHidden ~= nil then
        isAppHidden = v1.isAppHidden
    elseif v1.appLifecycleObserverService ~= nil then
        isAppHidden = getIsNeverHidden
    else
        if u18 == nil and appLifecycleObserverService ~= nil then
            u18 = createAppVisibilityTracker(appLifecycleObserverService)
        end

        isAppHidden = u18 or getIsNeverHidden
    end

    local u31 = nil
    local u32 = false
    local u33 = false
    local u34 = 0
    local u35 = 0
    local u36 = 0
    local u37 = {}
    local u41 = summarizeSteps.combineStats({})
    local u42 = {}
    local u43 = 0
    local u44 = false
    local u45 = 0
    local u46 = nil
    local u47 = 0
    local u48 = 0
    local u49 = {}

    local function getHiddenSeconds() -- Line: 122; upvalues: u46 (ref), u45 (ref), now (val)
        local v1 = u46
        local v2 = u45

        return v2 + (if v1 == nil then 0 else math.max(0, (now()) - v1))
    end

    local function watchVisibility()
        -- Line: 127
        -- upvalues: u48 (ref), isAppHidden (ref), u46 (ref), now (val), appLifecycleObserverService (val), u49 (val)
        -- upvalues: u31 (ref), u32 (ref), u34 (ref), u45 (ref)
        u48 = u48 + 1

        if u48 > 1 then
            return
        end

        if isAppHidden() then
            u46 = now()
        end

        if appLifecycleObserverService ~= nil then
            table.insert(
                u49,
                (appLifecycleObserverService.OnHide:Connect(function()
                    -- Line: 138
                    -- upvalues: u46 (upval), now (upval), u31 (upval), u32 (upval), u34 (upval)
                    if u46 == nil then
                        u46 = now()

                        if u31 ~= nil and not u32 then
                            u34 = u34 + 1
                        end
                    end
                end))
            )

            table.insert(
                u49,
                (appLifecycleObserverService.OnUnhide:Connect(function()
                    -- Line: 149
                    -- upvalues: u46 (upval), u45 (upval), now (upval)
                    local v1 = u46

                    if v1 ~= nil then
                        u45 = u45 + math.max(0, (now()) - v1)
                        u46 = nil
                    end
                end))
            )
        end
    end

    local function stopWatchingVisibility() -- Line: 160; upvalues: u48 (ref), u49 (val), u45 (ref), u46 (ref)
        u48 = u48 - 1

        if u48 > 0 then
            return
        end

        for i, j in u49 do
            j:Disconnect()
        end

        table.clear(u49)

        u45 = 0
        u46 = nil
    end

    local function getCurrentStats() -- Line: 174; upvalues: u37 (val), summarizeSteps (upval)
        local v1 = {}

        for i, j in u37 do
            table.insert(v1, j)
        end

        return summarizeSteps.combineStats(v1)
    end

    local function getStats() -- Line: 183; upvalues: u37 (val), u41 (ref), getCurrentStats (val)
        if next(u37) == nil then
            return u41
        end

        return getCurrentStats()
    end

    local function isRunning() -- Line: 191; upvalues: u31 (ref), u33 (ref)
        local v1 = false

        if u31 ~= nil then
            v1 = not u33
        end

        return v1
    end

    local function openSpan(a1, a2)
        -- Line: 282
        -- upvalues: u42 (val), watchVisibility (val), now (val), u46 (ref), u45 (ref)
        -- types: a1: string, a2: table
        if u42[a1] ~= nil then
            return
        end

        watchVisibility()

        local v1 = {openedAt = now()}
        local v2 = u46
        local v3 = u45
        v1.hiddenSecondsAtOpen = v3 + (if v2 == nil then 0 else math.max(0, (now()) - v2))
        v1.identity = a2
        u42[a1] = v1
    end

    local function closeSpan(a1_2)
        -- Line: 290
        -- upvalues: u42 (val), now (val), u46 (ref), u45 (ref), u48 (ref), u49 (val), u31 (ref), u33 (ref)
        -- upvalues: sendBuildExperienceEvent (upval), a1 (val)
        -- types: a1_2: string
        local v1 = u42[a1_2]

        if v1 == nil then
            return
        end

        local v2 = now() - v1.openedAt
        local v3 = u46
        local v4 = u45
        local v5 = v2
            - (v4 + (if v3 == nil then 0 else math.max(0, (now()) - v3))
                - v1.hiddenSecondsAtOpen)
        u42[a1_2] = nil
        u48 = u48 - 1

        if not (u48 > 0) then
            for i, j in u49 do
                j:Disconnect()
            end

            table.clear(u49)

            u45 = 0
            u46 = nil
        end

        v2 = table.clone(v1.identity)
        v2.openMs = tostring((math.round((math.clamp(v5, 0, 1800)) * 1000)))
        local v6 = false

        if u31 ~= nil then
            v6 = not u33
        end

        v2.whileRunning = tostring(v6)
        sendBuildExperienceEvent("TURN_WORK_OPEN_TIME", a1(), v2)
    end

    return {
        start = function()
            -- Line: 199
            -- upvalues: u31 (ref), u32 (ref), now (val), watchVisibility (val), u47 (ref), u46 (ref), u45 (ref)
            -- upvalues: u34 (ref)
            if u31 == nil and not u32 then
                u31 = now()
                watchVisibility()

                local v1 = u46
                local v2 = u45
                u47 = v2 + (if v1 == nil then 0 else math.max(0, (now()) - v1))

                if u46 ~= nil then
                    u34 = u34 + 1
                end
            end
        end,
        finish = function(a1_2)
            -- Line: 212
            -- upvalues: u31 (ref), u32 (ref), u46 (ref), u45 (ref), now (val), u47 (ref), u33 (ref), u48 (ref)
            -- upvalues: u49 (val), u37 (val), u41 (ref), summarizeSteps (upval), sendBuildExperienceEvent (upval)
            -- upvalues: a1 (val), u34 (ref), u44 (ref), u35 (ref), u36 (ref)
            -- types: a1_2: string
            local v1 = u31

            if v1 ~= nil and not u32 then
                local v2
                local v3 = u46
                local v4 = if v3 == nil then 0 else math.max(0, (now()) - v3)
                local v5 = math.max(0, u45 + v4 - u47)
                u32 = true
                u33 = a1_2 ~= "left"
                u48 = u48 - 1

                if not (u48 > 0) then
                    for i, j in u49 do
                        j:Disconnect()
                    end

                    table.clear(u49)

                    u45 = 0
                    u46 = nil
                end

                local v6 = math.max(0, (math.round(((now()) - v1) * 1000)))
                local v7 = math.min(v6, (math.round(v5 * 1000)))

                if next(u37) ~= nil then
                    v3 = {}

                    for k, n in u37 do
                        table.insert(v3, n)
                    end

                    v2 = summarizeSteps.combineStats(v3)
                else
                    v2 = u41
                end

                sendBuildExperienceEvent(
                    "TURN_WORK_FINISHED",
                    a1(),
                    {
                        completed = tostring(a1_2 == "completed"),
                        outcome = tostring(a1_2),
                        turnMs = tostring(v6),
                        foregroundMs = tostring(v6 - v7),
                        backgroundMs = tostring(v7),
                        backgroundCount = tostring(u34),
                        stepCount = tostring(v2.count),
                        titleHeading = tostring(v2.titleSources.heading or 0),
                        titleSummary = tostring(v2.titleSources.summary or 0),
                        titleFallback = tostring(v2.titleSources.fallback or 0),
                        titleFailed = tostring(v2.titleSources.failed or 0),
                        titleAskedUser = tostring(v2.titleSources.askedUser or 0),
                        fallbackTools = summarizeSteps.joinFallbackTools(v2.fallbackTools),
                        headerExpanded = tostring(u44),
                        headerToggleCount = tostring(u35),
                        stepToggleCount = tostring(u36),
                    }
                )
            end
        end,
        setSegmentSteps = function(a1, a2) -- Line: 247; upvalues: u37 (val), u41 (ref), summarizeSteps (upval); types: a1: string
            if a2 == nil then
                u37[a1] = nil
                return
            end

            u37[a1] = a2
            local v1 = {}

            for i, j in u37 do
                table.insert(v1, j)
            end

            u41 = summarizeSteps.combineStats(v1)
        end,
        setHeaderExpanded = function(a1) -- Line: 256; upvalues: u44 (ref); types: a1: boolean
            u44 = a1
        end,
        recordHeaderToggle = function(a1_2)
            -- Line: 260
            -- upvalues: u35 (ref), sendBuildExperienceEvent (upval), a1 (val), u31 (ref), u33 (ref), u37 (val)
            -- upvalues: summarizeSteps (upval)
            -- types: a1_2: boolean
            u35 = u35 + 1
            local v1 = sendBuildExperienceEvent
            local v2 = a1()
            local v3 = {target = "header", expanded = tostring(a1_2)}
            local v4 = false

            if u31 ~= nil then
                v4 = not u33
            end

            v3.whileRunning = tostring(v4)
            local v5 = {}

            for i, j in u37 do
                table.insert(v5, j)
            end

            v3.stepCount = tostring((summarizeSteps.combineStats(v5)).count)
            v1("TURN_WORK_TOGGLE", v2, v3)
        end,
        recordStepToggle = function(a1_2, a2)
            -- Line: 270
            -- upvalues: u36 (ref), sendBuildExperienceEvent (upval), a1 (val), u31 (ref), u33 (ref), u37 (val)
            -- upvalues: summarizeSteps (upval)
            -- types: a1_2: number, a2: boolean
            u36 = u36 + 1
            local v1 = sendBuildExperienceEvent
            local v2 = a1()
            local v3 = {target = "step", stepIndex = tostring(a1_2), expanded = tostring(a2)}
            local v4 = false

            if u31 ~= nil then
                v4 = not u33
            end

            v3.whileRunning = tostring(v4)
            local v5 = {}

            for i, j in u37 do
                table.insert(v5, j)
            end

            v3.stepCount = tostring((summarizeSteps.combineStats(v5)).count)
            v1("TURN_WORK_TOGGLE", v2, v3)
        end,
        markTurnDone = function() -- Line: 195; upvalues: u33 (ref)
            u33 = true
        end,
        openHeaderSpan = function() -- Line: 305; upvalues: u42 (val), watchVisibility (val), now (val), u46 (ref), u45 (ref)
            if u42.header ~= nil then
                return
            end

            watchVisibility()

            local v1 = {openedAt = now()}
            local v2 = u46
            local v3 = u45
            v1.hiddenSecondsAtOpen = v3 + (if v2 == nil then 0 else math.max(0, (now()) - v2))
            v1.identity = {target = "header"}
            u42.header = v1
        end,
        closeHeaderSpan = function() -- Line: 309; upvalues: closeSpan (val)
            closeSpan("header")
        end,
        openStepSpan = function(a1)
            -- Line: 313
            -- upvalues: u43 (ref), u42 (val), watchVisibility (val), now (val), u46 (ref), u45 (ref)
            -- types: a1: number
            u43 = u43 + 1
            local v1 = ("step%*"):format(u43)
            local v2 = {target = "step", stepIndex = tostring(a1)}

            if u42[v1] == nil then
                watchVisibility()

                local v3 = {openedAt = now()}
                local v4 = u46
                local v5 = u45
                v3.hiddenSecondsAtOpen = v5 + (if v4 == nil then 0 else math.max(0, (now()) - v4))
                v3.identity = v2
                u42[v1] = v3
            end

            return u43
        end,
        closeStepSpan = function(a1) -- Line: 319; upvalues: closeSpan (val); types: a1: number
            closeSpan((("step%*"):format(a1)))
        end,
    }
end