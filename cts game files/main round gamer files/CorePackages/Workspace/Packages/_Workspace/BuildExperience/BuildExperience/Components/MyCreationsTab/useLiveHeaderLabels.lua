-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MyCreationsTab.useLiveHeaderLabels
-- Decompile time: 30.35 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Localization = require(Parent.Localization)

require(Parent.DataHydration.CreatorAgentChat)
require(BuildExperience.Chat.chatTypes)

local turnProjection = require(BuildExperience.Chat.turnProjection)
local isWaitingOnUserInput = require(BuildExperience.Chat.isWaitingOnUserInput)
local parseSessionStream = require(BuildExperience.Chat.parseSessionStream)
local activityLabelHelpers = require(BuildExperience.Components.Chat.activityLabelHelpers)
local useActivitySummaryLabel = require(BuildExperience.Components.Chat.useActivitySummaryLabel)
local useStepRows = require(BuildExperience.Components.Chat.useStepRows)
local useLocalization = Localization.Hooks.useLocalization
local LocalizationRoactContext = Localization.LocalizationRoactContext
local useSignalState = SignalsReact.useSignalState

local function haveSameLabels(a1, a2) -- Line: 54; types: a1: table, a2: table
    for i, j in a1 do
        if a2[i] ~= j then
            return false
        end
    end

    for k in a2 do
        if a1[k] == nil then
            return false
        end
    end

    return true
end

local function read(a1) -- Line: 69
    if typeof(a1) == "function" then
        return a1(false)
    end

    return a1
end

local function getCallsWorkWentOn(a1) -- Line: 79
    local v1
    local v2 = {}
    local activityItems = a1.activityItems
    local v3 = #activityItems - 1

    for i = 1, v3 do
        v1 = activityItems[i]

        if v1.kind == "tool_call" then
            v2[v1.toolCallId] = true
        end
    end

    return v2
end

local function isPromptForUser(a1, a2, a3) -- Line: 93; upvalues: isWaitingOnUserInput (val); types: a2: string
    local v1 = table.clone(a1)
    v1.toolCalls = {[a2] = a3}

    return isWaitingOnUserInput(
        v1,
        {}
    )
end

local function withAnsweredPromptsCompleted(a1, a2) -- Line: 101; upvalues: isPromptForUser (val); types: a2: table
    local v1, v2, v3
    local v4 = nil
    local v5 = nil
    local v6 = nil
    local v7 = a1

    for i in a2, v5, v6 do
        v2 = v7.toolCalls[i]

        if v2 ~= nil then
            if v2.status == nil or v2.status == "in_progress" then
                if isPromptForUser(v7, i, v2) then
                    v3 = v4 or table.clone(v7.toolCalls)
                    v1 = table.clone(v2)
                    v1.status = "completed"
                    v3[i] = v1
                    v4 = v3
                end
            elseif v2.status == "pending" and isPromptForUser(v7, i, v2) then
                v3 = v4 or table.clone(v7.toolCalls)
                v1 = table.clone(v2)
                v1.status = "completed"
                v3[i] = v1
                v4 = v3
            end
        end
    end

    if v4 == nil then
        return v7
    end

    local v8 = table.clone(v7)
    v8.toolCalls = v4

    return v8
end

local function getHeaderLabel(a1, a2, a3, a4, a5)
    -- Line: 127
    -- upvalues: getCallsWorkWentOn (val), withAnsweredPromptsCompleted (val), isWaitingOnUserInput (val)
    -- upvalues: turnProjection (val), useStepRows (val), useActivitySummaryLabel (val)
    -- types: a2: string
    local activityItems, buildStepRows, v1, v2, v3, v4
    local v5 = getCallsWorkWentOn(a1)
    local v6 = withAnsweredPromptsCompleted(a1, v5)

    if isWaitingOnUserInput(v6, v5) then
        return nil
    end

    local v7 = nil

    for i, j in turnProjection.projectActiveTurnSegments(
        v6,
        {sessionId = a2}
    ) do
        if j.kind == "turn_work" then
            v7 = j
        end
    end

    if v7 == nil then
        return nil
    end

    local segments = v7.segments
    local v8 = if typeof(segments) ~= "function" then segments else segments(false)
    local v9 = {}
    local v10 = {}
    local v11 = nil
    local v12 = nil
    local v13, v14, v15 = a3, a5, a4

    for k, n in v8, v11, v12 do
        if n.kind == "activity_summary" then
            buildStepRows = useStepRows.buildStepRows
            activityItems = n.activityItems
            v4 = n.isLoading or false
            v3 = if typeof(v4) ~= "function" then v4 else v4(false)
            v4 = n.summaryKind == "completed"
            v1 = buildStepRows(if typeof(activityItems) ~= "function" then activityItems else activityItems(false), v3, v4, n.localToolSteps, v15, v14)
            v9[n.key] = v1
            v2 = useStepRows.getNamedStep(n.key, v1)

            if v2 ~= nil then
                v10[n.key] = v2
            end
        end
    end

    local v16 = useStepRows.getHeaderStretch(v8, v10)
    local headerSegment = v16.headerSegment

    if headerSegment == nil then
        return nil
    end

    local getActivitySummaryLabel = useActivitySummaryLabel.getActivitySummaryLabel
    v1 = headerSegment.label or ""
    local v17 = if typeof(v1) ~= "function" then v1 else v1(false)
    v2 = headerSegment.isLoading or false

    return (getActivitySummaryLabel(headerSegment, v17, if typeof(v2) ~= "function" then v2 else v2(false), v9[headerSegment.key], v16.otherStep, v13, v14))
end

local function getLastUpdateAt(a1, a2) -- Line: 186; types: a2: table?
    local eventMetaBySequenceId = a1.eventMetaBySequenceId

    if eventMetaBySequenceId ~= nil and a2 ~= nil then
        local v1
        local v2 = nil
        local v3 = nil
        local v4 = nil

        for i, j in a2, v3, v4 do
            v1 = eventMetaBySequenceId[j]

            if v1 ~= nil and v1.emittedTime ~= nil then
                if v2 == nil or v2 < j then
                    v2 = j
                end
            end
        end

        if v2 ~= nil then
            return eventMetaBySequenceId[v2].emittedTime
        end

        return nil
    end

    return nil
end

local function getStringsKey(a1) -- Line: 202; upvalues: Localization (val)
    local v1
    local v2 = {}

    for i, j in a1 do
        if typeof(i) == "string" and typeof(j) == "string" then
            table.insert(v2, i)
        end
    end

    table.sort(v2)

    local v3 = {}

    for k, n in v2 do
        v1 = a1[n]
        table.insert(v3, (("%*=%*"):format(n, v1)))
    end

    table.insert(v3, (("locale=%*"):format(a1[Localization.RobloxLocaleIdKey])))

    return table.concat(v3, "\n")
end

local function isNewerThanList(a1, a2, a3) -- Line: 225; types: a1: string?, a3: string?
    if a3 == nil then
        return a2 == nil
    end

    if a1 == nil then
        return false
    end

    local v1 = DateTime.fromIsoDate(a1)
    local v2 = DateTime.fromIsoDate(a3)

    if v1 ~= nil and v2 ~= nil then
        return v2.UnixTimestampMillis < v1.UnixTimestampMillis
    end

    return false
end

return function(a1, a2, a3)
    -- Line: 245
    -- upvalues: useLocalization (val), useActivitySummaryLabel (val), useStepRows (val), React (val)
    -- upvalues: LocalizationRoactContext (val), getStringsKey (val), Signals (val), activityLabelHelpers (val)
    -- upvalues: parseSessionStream (val), getHeaderLabel (val), getLastUpdateAt (val), useSignalState (val)
    -- types: a2: table, a3: boolean
    local u6 = useLocalization(useActivitySummaryLabel.LABEL_STRINGS)
    local u10 = useLocalization(useStepRows.STEP_ROW_STRINGS)
    local u14 = React.useContext(LocalizationRoactContext)
    local v1 = getStringsKey(u6)
    local v2 = getStringsKey(u10)
    local u24 = React.useRef({})
    local u29 = React.useMemo(
        function() -- Line: 260; upvalues: Signals (upval)
            local v1, v2 = Signals.createSignal(0)
            return {get = v1, set = v2}
        end,
        {}
    )
    local u33 = React.useRef(nil)

    React.useEffect(
        function() -- Line: 265; upvalues: u33 (val)
            return function() -- Line: 266; upvalues: u33 (upval)
                if u33.current ~= nil then
                    task.cancel(u33.current)

                    u33.current = nil
                end
            end
        end,
        {}
    )

    local v3 = {v1, v2, u14}
    local u46 = React.useMemo(
        function() -- Line: 275
            return {current = {}}
        end,
        v3
    )

    return useSignalState(
        (React.useCallback(
            function(a1_2)
                -- Line: 280
                -- upvalues: activityLabelHelpers (upval), u29 (val), a3 (val), u24 (val), a2 (val), a1 (val), u46 (val)
                -- upvalues: parseSessionStream (upval), getHeaderLabel (upval), u6 (val), u10 (val), u14 (val)
                -- upvalues: getLastUpdateAt (upval), u33 (val)
                local activeTurnState, lastUpdateAt, sessionStatus, sessionStatusUpdatedAt, v1, v2, v3, v4, v5, v6,
                    v7, v8, v9

                if typeof(a1_2) == "function" then
                    a1_2(activityLabelHelpers.constantSource)
                end

                u29.get(a1_2 or false)

                if not a3 then
                    return u24.current
                end

                local v10 = {}
                local v11 = {}
                local v12 = false
                local v13 = nil
                local v14 = nil
                local v15 = a1_2

                for i, j in a2, v13, v14 do
                    v9 = a1.findChatSession(j.sessionId, v15)

                    if v9 ~= nil then
                        v1 = v9.getMergedHistory(v15)
                        v2 = u46.current[j.sessionId]
                        v3 = not v9.hasLoadedHistory() or v9.getNextHistoryPageToken() ~= nil
                        v4 = true

                        if v2 ~= nil then
                            v4 = true

                            if v2.history == v1 then
                                v4 = v2.startedMidTurn ~= v3
                            end
                        end

                        if not v4 or v2 == nil then
                            if v4 then
                                v5 = parseSessionStream(
                                    v1,
                                    {sessionId = j.sessionId, startsMidTurn = v3}
                                )
                                activeTurnState = v5.activeTurnState
                                v2 = {
                                    history = v1,
                                    startedMidTurn = v3,
                                    parsedAt = os.clock(),
                                    label = if activeTurnState == nil then
                                        nil
                                    else
                                        getHeaderLabel(activeTurnState, j.sessionId, u6, u10, u14),
                                    lastUpdateAt = if activeTurnState == nil then
                                        nil
                                    else
                                        getLastUpdateAt(activeTurnState, v5.activeTurnSequenceIds),
                                }
                            end
                        elseif v2.startedMidTurn == v3 then
                            v5 = os.clock() - v2.parsedAt

                            if v5 < 1 then
                                v12 = true
                            elseif v4 then
                                v5 = parseSessionStream(
                                    v1,
                                    {sessionId = j.sessionId, startsMidTurn = v3}
                                )
                                activeTurnState = v5.activeTurnState
                                v2 = {
                                    history = v1,
                                    startedMidTurn = v3,
                                    parsedAt = os.clock(),
                                    label = if activeTurnState == nil then
                                        nil
                                    else
                                        getHeaderLabel(activeTurnState, j.sessionId, u6, u10, u14),
                                    lastUpdateAt = if activeTurnState == nil then
                                        nil
                                    else
                                        getLastUpdateAt(activeTurnState, v5.activeTurnSequenceIds),
                                }
                            end
                        elseif v4 then
                            v5 = parseSessionStream(
                                v1,
                                {sessionId = j.sessionId, startsMidTurn = v3}
                            )
                            activeTurnState = v5.activeTurnState
                            v2 = {
                                history = v1,
                                startedMidTurn = v3,
                                parsedAt = os.clock(),
                                label = if activeTurnState == nil then
                                    nil
                                else
                                    getHeaderLabel(activeTurnState, j.sessionId, u6, u10, u14),
                                lastUpdateAt = if activeTurnState == nil then
                                    nil
                                else
                                    getLastUpdateAt(activeTurnState, v5.activeTurnSequenceIds),
                            }
                        end

                        v5 = v2
                        v11[j.sessionId] = v5

                        if v5.label ~= nil then
                            if j.sessionStatus == "working" then
                                v10[j.sessionId] = v5.label
                            else
                                lastUpdateAt = v5.lastUpdateAt
                                sessionStatus = j.sessionStatus
                                sessionStatusUpdatedAt = j.sessionStatusUpdatedAt

                                if sessionStatusUpdatedAt == nil then
                                    v6 = sessionStatus == nil
                                elseif lastUpdateAt ~= nil then
                                    v7 = DateTime.fromIsoDate(lastUpdateAt)
                                    v8 = DateTime.fromIsoDate(sessionStatusUpdatedAt)
                                    v6 = if v7 == nil then
                                        false
                                    else
                                        if v8 ~= nil then
                                            v8.UnixTimestampMillis < v7.UnixTimestampMillis
                                        else
                                            false
                                else
                                    v6 = false
                                end

                                if v6 then
                                    v10[j.sessionId] = v5.label
                                end
                            end
                        end
                    end
                end

                u46.current = v11

                if v12 and u33.current == nil then
                    u33.current = task.delay(
                        1,
                        function() -- Line: 348; upvalues: u33 (upval), u29 (upval)
                            u33.current = nil
                            u29.set(u29.get(false) + 1)
                        end
                    )
                end

                local current = u24.current

                for k, n in v10 do
                    if current[k] ~= n then
                        if false then
                            return u24.current
                        end

                        u24.current = v10

                        return v10
                    end
                end

                for m in current do
                    if v10[m] == nil then
                        if false then
                            return u24.current
                        end

                        u24.current = v10

                        return v10
                    end
                end

                if true then
                    return u24.current
                end

                u24.current = v10

                return v10
            end,
            {a1, a2, a3, u29, u46, v1, v2, u14}
        ))
    )
end