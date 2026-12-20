-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.useAbuseSheetFlow
-- Decompile time: 32.19 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Dash = require(Parent.Dash)

require(Parent.LuauPolyfill)

local Promise = require(Parent.Promise)
local React = require(Parent.React)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local useRoactService = require(Parent.RobloxAppHooks).useRoactService

require(GenericAbuseReporting.BeduiV2.Analytics.AbuseReportAnalyticsContext)
require(script.Parent.AbuseSheetFlowTypes)

local AbuseVector = require(GenericAbuseReporting.Enums.AbuseVector)
local analyticsService = require(GenericAbuseReporting.BeduiV2.Analytics.analyticsService)
local ContentNode = require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.ContentNode)
local getInitialState = require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.reducer).getInitialState
local reducer_2 = require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.reducer)
local resolveArConfig = require(GenericAbuseReporting.BeduiV2.Utils.Resolver.configResolvers).resolveArConfig
local resolveStartNode = require(GenericAbuseReporting.BeduiV2.Utils.Resolver.resolveStartNode).resolveStartNode
local sendReport = require(GenericAbuseReporting.BeduiV2.Api.sendReport)
local useOpenLink = require(GenericAbuseReporting.BeduiV2.Hooks.useOpenLink)
local getNewRunId = reducer_2.getNewRunId
local reducer = reducer_2.reducer
local selectStore = reducer_2.selectStore
local sendAnalyticsEvent = analyticsService.sendAnalyticsEvent
local TelemetryEventType = analyticsService.TelemetryEventType
local LinkOpenedSource = analyticsService.LinkOpenedSource
local SubmitSource = analyticsService.SubmitSource
local formatErrorDetailForAnalytics = analyticsService.formatErrorDetailForAnalytics
local FFlagAbuseReportSubmissionTargetV4 = require(Parent.SharedFlags).FFlagAbuseReportSubmissionTargetV4
local FFlagAbuseReportImproveErrorEvents = require(GenericAbuseReporting.Flags.FFlagAbuseReportImproveErrorEvents)

local function getSubmissionTargetTelemetry(a1) -- Line: 60
    if type(a1) ~= "table" then
        return {}
    end

    if a1.type == "default" then
        return {target_type = "default"}
    end

    if a1.type == "clientAction" then
        return {
            target_type = "clientAction",
            client_action_name = if type(a1.name) ~= "string" then nil else a1.name,
        }
    end

    return {}
end

local function useAbuseSheetAnalytics(a1, a2, a3, a4)
    -- Line: 76
    -- upvalues: React (val), Dash (val), sendAnalyticsEvent (val)
    -- types: a3: string?, a4: string?
    return (React.useCallback(
        function(a1_2)
            -- Line: 85
            -- upvalues: a1 (val), Dash (upval), a2 (val), a3 (val), a4 (val), sendAnalyticsEvent (upval)
            local UnixTimestampMillis = (DateTime.now()).UnixTimestampMillis
            local v1 = {
                run_id = a1.runId,
                user_id = a1.userId,
                abuse_vector = a2,
                target_id = a3,
                total_duration = if not a1.openTime then 0 else UnixTimestampMillis - a1.openTime,
                path = Dash.map(
                    a1.stack,
                    function(a1) -- Line: 88
                        return a1.nodeId
                    end
                ),
                config_name = a4,
            }

            sendAnalyticsEvent(v1, a1_2)
        end,
        {a1.stack, a1.openTime, a1.runId, a2, a3, a4}
    ))
end

return function(a1, a2)
    -- Line: 148
    -- upvalues: React (val), resolveStartNode (val), reducer (val), getInitialState (val), getNewRunId (val)
    -- upvalues: useOpenLink (val), useRoactService (val), RoactNetworking (val), useAbuseSheetAnalytics (val)
    -- upvalues: selectStore (val), resolveArConfig (val), TelemetryEventType (val), Dash (val)
    -- upvalues: FFlagAbuseReportImproveErrorEvents (val), LinkOpenedSource (val)
    -- upvalues: FFlagAbuseReportSubmissionTargetV4 (val), getSubmissionTargetTelemetry (val), sendReport (val)
    -- upvalues: Promise (val), AbuseVector (val), SubmitSource (val), formatErrorDetailForAnalytics (val)
    -- upvalues: ContentNode (val)
    -- types: a2: table
    local v1 = {a1}
    local u7 = React.useMemo(
        function() -- Line: 170; upvalues: a1 (val), resolveStartNode (upval)
            if a1 then
                return (resolveStartNode(a1))
            end

            return "root"
        end,
        v1
    )
    local u13, u14 = React.useReducer(
        reducer,
        nil,
        function() -- Line: 173; upvalues: getInitialState (upval), getNewRunId (upval), u7 (val)
            return getInitialState(getNewRunId(), DateTime.now().UnixTimestampMillis, u7)
        end
    )
    local u16 = useOpenLink()
    local u19 = useRoactService(RoactNetworking)
    local u31 = useAbuseSheetAnalytics(u13, a2.abuseVector, a2.analyticsTargetId, if not a1 then nil else a1.name)
    local v2 = {u13}
    local u38 = React.useMemo(
        function() -- Line: 187; upvalues: selectStore (upval), u13 (val)
            return selectStore(u13)
        end,
        v2
    )
    local v3 = {a1, u38}
    local u46 = React.useMemo(
        function() -- Line: 192; upvalues: a1 (val), resolveArConfig (upval), u38 (val)
            if not a1 then
                return nil
            end

            local v1 = resolveArConfig
            local v2 = {attribute = a1.attributes}
            local resources = a1.resources or {}
            v2.resources = resources
            v2.store = u38

            return v1(a1, v2)
        end,
        v3
    )
    local u50 = React.useRef(true)
    local u54 = React.useRef(false)
    local u58 = a2.attemptTrigger == "onFirstAction"
    local none = React.useRef("none")
    local u67 = React.useRef(u31)
    u67.current = u31
    local u72 = React.useRef(u13.submissionState)
    u72.current = u13.submissionState

    local function setPendingInlineAlert(a1) -- Line: 223; upvalues: a2 (val)
        if a2.inlineAlertController then
            a2.inlineAlertController.setInlineAlert(a1)
        end
    end

    React.useEffect(
        function() -- Line: 231; upvalues: none (val), u67 (val), u72 (val), TelemetryEventType (upval)
            return function()
                -- Line: 232
                -- upvalues: none (upval), u67 (upval), u72 (upval), TelemetryEventType (upval)
                if none.current ~= "started" then
                    return
                end

                none.current = "completed"
                u67.current(
                    if u72.current ~= "completed" then
                        {sub_event_type = TelemetryEventType.ReportAbandoned}
                    else
                        {sub_event_type = TelemetryEventType.ReportCompleted}
                )
            end
        end,
        {}
    )

    local useEffect_2 = React.useEffect
    local v4 = {a2.open}

    useEffect_2(
        function()
            -- Line: 250
            -- upvalues: a2 (val), u50 (val), getNewRunId (upval), u14 (val), u7 (val), u54 (val), u58 (val), u31 (val)
            -- upvalues: TelemetryEventType (upval), none (val)
            if a2.open and not u50.current then
                u14({
                    type = "reset",
                    payload = {
                        runId = getNewRunId(),
                        initialEnterTime = (DateTime.now()).UnixTimestampMillis,
                        startNodeId = u7,
                    },
                })

                if a2.inlineAlertController then
                    a2.inlineAlertController.setInlineAlert(nil)
                end

                u54.current = false
            end

            u50.current = false

            if a2.open and not u58 then
                u31({sub_event_type = TelemetryEventType.ReportStarted})

                none.current = "started"
            end
        end,
        v4
    )

    v4 = {a1, u7}
    React.useLayoutEffect(
        function() -- Line: 288; upvalues: a1 (val), u13 (val), u7 (val), u14 (val)
            if not a1 then
                return
            end

            if #u13.stack > 1 then
                return
            end

            local v1 = u13.stack[1]

            if v1 and v1.nodeId == u7 then
                return
            end

            local UnixTimestampMillis = (DateTime.now()).UnixTimestampMillis
            u14({
                type = "reset",
                payload = {
                    runId = u13.runId,
                    initialEnterTime = u13.openTime or UnixTimestampMillis,
                    startNodeId = u7,
                },
            })
        end,
        v4
    )

    local u105 = Dash.last(u13.stack)
    local nodes = u46

    if nodes then
        nodes = u46.nodes

        if nodes then
            nodes = u105

            if nodes then
                nodes = u46.nodes[u105.nodeId]
            end
        end
    end

    local useEffect_3 = React.useEffect
    local v5 = {a2.open, a1, u46, u105, nodes, u31}

    useEffect_3(
        function()
            -- Line: 313
            -- upvalues: a2 (val), u54 (val), a1 (val), u105 (val), u31 (val), TelemetryEventType (upval), u46 (val)
            -- upvalues: nodes (val), FFlagAbuseReportImproveErrorEvents (upval)
            if a2.open and not u54.current then
                if not a1 then
                    return
                end

                if not u105 then
                    u31({
                        sub_event_type = TelemetryEventType.Error,
                        error_detail = {error_message = "No current page found in abuse sheet flow."},
                    })

                    u54.current = true

                    return
                end

                if not u105.nodeId then
                    u31({
                        sub_event_type = TelemetryEventType.Error,
                        error_detail = {error_message = "Current page has no nodeId in abuse sheet flow."},
                    })

                    u54.current = true

                    return
                end

                if u46 and u46.nodes then
                    if not nodes then
                        u31({
                            sub_event_type = TelemetryEventType.Error,
                            error_detail = if not FFlagAbuseReportImproveErrorEvents then
                                {
                                    error_message = ("No config found for current nodeId: %*"):format(u105.nodeId),
                                }
                            else
                                {
                                    error_message = "No config found for current nodeId",
                                    error_metadata = {node_id = u105.nodeId},
                                },
                        })

                        u54.current = true
                    end

                    return
                end

                u31({
                    sub_event_type = TelemetryEventType.Error,
                    error_detail = {error_message = "Abuse sheet flow config or nodes is nil."},
                })

                u54.current = true
            end
        end,
        v5
    )

    local function onExternalSubmit(a1)
        -- Line: 366
        -- upvalues: u67 (val), TelemetryEventType (upval), u14 (val), u72 (val)
        u67.current({sub_event_type = TelemetryEventType.Submit, submit_detail = {submit_source = a1}})
        u14({type = "completedSubmission"})

        u72.current = "completed"
        u67.current({
            sub_event_type = TelemetryEventType.SubmitSuccess,
            submit_detail = {submit_source = a1},
        })
    end

    local function notifyFinish()
        -- Line: 379
        -- upvalues: a2 (val), u72 (val), none (val), u67 (val), TelemetryEventType (upval)
        if a2.onFinish then
            a2.onFinish({didSubmit = u72.current == "completed"})
        end

        if none.current == "started" then
            none.current = "completed"
            u67.current(
                if u72.current ~= "completed" then
                    {sub_event_type = TelemetryEventType.ReportAbandoned}
                else
                    {sub_event_type = TelemetryEventType.ReportCompleted}
            )
        end
    end

    local function handleClose() -- Line: 394; upvalues: notifyFinish (val), a2 (val)
        notifyFinish()
        a2.onClose()
    end

    local function reset(a1) -- Line: 403; upvalues: getNewRunId (upval), u14 (val), u7 (val), a2 (val), none (val)
        u14({
            type = "reset",
            payload = {
                runId = getNewRunId(),
                initialEnterTime = (DateTime.now()).UnixTimestampMillis,
                startNodeId = u7,
            },
        })

        if a2.inlineAlertController then
            a2.inlineAlertController.setInlineAlert(a1)
        end

        none.current = "none"
    end

    local useEffect_4 = React.useEffect
    local v6 = {u13.navigationState}

    useEffect_4(
        function()
            -- Line: 429
            -- upvalues: u46 (val), nodes (val), u13 (val), Dash (upval), a2 (val), u14 (val), u67 (val)
            -- upvalues: TelemetryEventType (upval), LinkOpenedSource (upval), u16 (val), notifyFinish (val)
            -- upvalues: reset (val), FFlagAbuseReportSubmissionTargetV4 (upval), getSubmissionTargetTelemetry (upval)
            -- upvalues: sendReport (upval), u19 (val), Promise (upval), AbuseVector (upval), u31 (val)
            -- upvalues: SubmitSource (upval), u72 (val), FFlagAbuseReportImproveErrorEvents (upval)
            -- upvalues: formatErrorDetailForAnalytics (upval)
            if u46 and nodes then
                if u13.navigationState ~= "gotoNext" and u13.navigationState ~= "gotoFailure" then
                    return
                end

                local v1 = Dash.last(u13.stack)

                if v1 and v1.nodeId then
                    local v2 = u46.nodes[v1.nodeId]

                    if not v2 then
                        warn((("Navigation triggered but no config found for nodeId: %*"):format(v1.nodeId)))
                        return
                    end

                    local function handleNextSimple(a1)
                        -- Line: 451
                        -- upvalues: a2 (upval), u14 (upval), u67 (upval), TelemetryEventType (upval)
                        -- upvalues: LinkOpenedSource (upval), u16 (upval), notifyFinish (upval), reset (upval)
                        if not a1 then
                            warn("handleNextSimple called with nil next value")
                            a2.onClose()

                            return
                        end

                        local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
                        local inlineAlert = if type(a1) ~= "table" then nil else a1.inlineAlert

                        if type(a1) == "string" then
                            u14({
                                type = "gotoNode",
                                payload = {nodeId = a1, enterTime = UnixTimestampMillis},
                            })

                            if not a2.inlineAlertController then
                                return
                            end

                            a2.inlineAlertController.setInlineAlert(nil)

                            return
                        end

                        if type(a1) == "table" and a1.type == "goto" then
                            if a1.replace then
                                u14({
                                    type = "replaceAndGotoNode",
                                    payload = {nodeId = a1.nodeId, enterTime = UnixTimestampMillis},
                                })

                                if not a2.inlineAlertController then
                                    return
                                end

                                a2.inlineAlertController.setInlineAlert(inlineAlert)

                                return
                            end

                            u14({
                                type = "gotoNode",
                                payload = {nodeId = a1.nodeId, enterTime = UnixTimestampMillis},
                            })

                            if not a2.inlineAlertController then
                                return
                            end

                            a2.inlineAlertController.setInlineAlert(nil)

                            return
                        end

                        if type(a1) == "table" and a1.type == "link" then
                            u67.current({
                                sub_event_type = TelemetryEventType.LinkOpened,
                                link_detail = {href = a1.href, source = LinkOpenedSource.NextAction},
                            })

                            u16("", a1.href)
                            notifyFinish()
                            a2.onClose()

                            return
                        end

                        if type(a1) == "table" and a1.type == "close" then
                            notifyFinish()
                            a2.onClose()

                            return
                        end

                        if type(a1) == "table" and a1.type == "reset" then
                            notifyFinish()
                            reset(inlineAlert)

                            return
                        end

                        warn((("Unknown next type: %*, value: %*"):format(typeof(a1), a1)))
                        notifyFinish()
                        a2.onClose()
                    end

                    local submission = u46.submission
                    local target = submission

                    if target then
                        target = submission.target
                    end

                    local u33 = if not FFlagAbuseReportSubmissionTargetV4 then
                        {}
                    else
                        getSubmissionTargetTelemetry(target)
                    local u34 = nil

                    local function onSubmitForm()
                        -- Line: 518
                        -- upvalues: FFlagAbuseReportSubmissionTargetV4 (upval), target (val), sendReport (upval)
                        -- upvalues: u19 (upval), submission (val), a2 (upval), u34 (ref), Promise (upval)
                        -- upvalues: AbuseVector (upval)
                        if not FFlagAbuseReportSubmissionTargetV4 then
                            if a2.onCustomSubmit then
                                if a2.abuseVector ~= AbuseVector.MomentsFeed then
                                    return (a2.onCustomSubmit(submission))
                                else
                                    local v1 = a2.onCustomSubmit(submission)

                                    if v1 ~= nil then
                                        return v1
                                    end
                                end
                            end

                            return sendReport(u19, submission.endpoint, submission.data)
                        end

                        if type(target) == "table" and target.type == "default" then
                            return sendReport(u19, "abuse-reporting/v1/abuse-report", submission.data)
                        end

                        if type(target) == "table" and target.type == "clientAction" then
                            local name = target.name
                            local clientActionHandlers = a2.clientActionHandlers
                                and a2.clientActionHandlers[name]

                            if clientActionHandlers then
                                return (clientActionHandlers(submission))
                            end

                            u34 = "missing-client-action-handler"

                            return Promise.reject((("Missing client action handler: %*"):format(name)))
                        end

                        u34 = "unsupported-submission-target"

                        return Promise.reject("Unsupported submission target")
                    end

                    local nextOnFailure = if u13.navigationState ~= "gotoFailure" then
                        nodes.next
                    else
                        v2.nextOnFailure

                    if not nextOnFailure then
                        warn("Navigation target is nil, closing")
                        a2.onClose()
                    elseif type(nextOnFailure) ~= "table" or nextOnFailure.type ~= "submitForm" then
                        handleNextSimple(nextOnFailure)
                    else
                        local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
                        u31({
                            sub_event_type = TelemetryEventType.Submit,
                            submit_detail = {
                                submit_source = SubmitSource.Flow,
                                target_type = u33.target_type,
                                client_action_name = u33.client_action_name,
                            },
                        })

                        u14({type = "startedSubmission"})

                        local v3 = if not FFlagAbuseReportSubmissionTargetV4 then
                            onSubmitForm()
                        else
                            Promise.try(function() -- Line: 574; upvalues: onSubmitForm (val)
                                return (onSubmitForm())
                            end)
                        ;(v3:andThen(function(a1)
                            -- Line: 580
                            -- upvalues: u14 (upval), u31 (upval), TelemetryEventType (upval), UnixTimestampMillis (val)
                            -- upvalues: SubmitSource (upval), u33 (val), u72 (upval), handleNextSimple (val)
                            -- upvalues: nextOnFailure (val)
                            u14({type = "completedSubmission"})

                            local v1 = u31
                            local v2 = {sub_event_type = TelemetryEventType.SubmitSuccess}
                            local v3 = {}
                            local responseBody = a1.responseBody and a1.responseBody.reportId
                            v3.report_id = responseBody
                            v3.submit_api_duration = DateTime.now().UnixTimestampMillis
                                - UnixTimestampMillis
                            v3.submit_source = SubmitSource.Flow
                            v3.target_type = u33.target_type
                            v3.client_action_name = u33.client_action_name
                            v2.submit_detail = v3

                            v1(v2)

                            u72.current = "completed"
                            handleNextSimple(nextOnFailure.onSuccess)
                        end)):catch(function(a1)
                            -- Line: 597
                            -- upvalues: u14 (upval), u31 (upval), TelemetryEventType (upval), UnixTimestampMillis (val)
                            -- upvalues: SubmitSource (upval), u33 (val), u34 (ref)
                            -- upvalues: FFlagAbuseReportImproveErrorEvents (upval)
                            -- upvalues: formatErrorDetailForAnalytics (upval), Dash (upval), u72 (upval)
                            -- upvalues: nextOnFailure (val), handleNextSimple (val)
                            u14({type = "submissionFailed"})

                            u31({
                                sub_event_type = TelemetryEventType.SubmitFail,
                                submit_detail = {
                                    submit_api_duration = DateTime.now().UnixTimestampMillis - UnixTimestampMillis,
                                    submit_source = SubmitSource.Flow,
                                    target_type = u33.target_type,
                                    client_action_name = u33.client_action_name,
                                    target_failure_reason = u34,
                                },
                            })

                            u31({
                                sub_event_type = TelemetryEventType.Error,
                                error_detail = if not FFlagAbuseReportImproveErrorEvents then
                                    {
                                        error_message = "submitReport: " .. Dash.pretty(
                                            a1,
                                            {depth = 10}
                                        ),
                                    }
                                else
                                    formatErrorDetailForAnalytics("submitReport failed", a1),
                            })

                            u72.current = "failed"

                            if nextOnFailure.onFailure then
                                handleNextSimple(nextOnFailure.onFailure)
                            end
                        end)
                    end

                    return
                end

                warn("Navigation triggered but current page or nodeId is invalid")
            end
        end,
        v6
    )

    local u161 = false

    if #u13.stack > 1 then
        u161 = not (u13.submissionState == "completed")
    end

    local function goBack()
        -- Line: 628
        -- upvalues: u46 (val), nodes (val), u105 (val), u161 (val), u14 (val), a2 (val), u31 (val)
        -- upvalues: TelemetryEventType (upval)
        if u46 and nodes and u105 then
            local UnixTimestampMillis = DateTime.now().UnixTimestampMillis

            if u161 then
                u14({type = "goBack"})

                if a2.inlineAlertController then
                    a2.inlineAlertController.setInlineAlert(nil)
                end

                u31({
                    sub_event_type = TelemetryEventType.NodeDone,
                    node_done_detail = {
                        node_exit_reason = "back",
                        node_id = u105.nodeId,
                        node_type = nodes.type,
                        node_duration = UnixTimestampMillis - u105.enterTime,
                    },
                })
            end
        end
    end

    v6 = nodes and nodes.next ~= nil
    local v7 = nodes and nodes.nextOnFailure ~= nil
    local v8 = React.useCallback(
        function() -- Line: 704; upvalues: a2 (val)
            if a2.inlineAlertController then
                a2.inlineAlertController.setInlineAlert(nil)
            end
        end,
        {}
    )
    local v9 = {u31}
    local v10 = React.useMemo(
        function() -- Line: 708; upvalues: u31 (val)
            return {sendEvent = u31}
        end,
        v9
    )

    if u46 and nodes and u105 then
        return {
            config = u46,
            canGoBack = u161,
            goBack = goBack,
            reset = reset,
            isSubmitting = u13.submissionState == "submitting",
            display = u46.display,
            onClose = handleClose,
            currentPageElement = React.createElement(
                ContentNode,
                {
                    key = u105.nodeId,
                    node = nodes,
                    onNext = if not v6 then
                        nil
                    else
                        function(a1)
                            -- Line: 650
                            -- upvalues: u46 (val), nodes (val), u105 (val), none (val), u67 (val)
                            -- upvalues: TelemetryEventType (upval), u14 (val), u31 (val)
                            -- types: a1: table?
                            if u46 and nodes and u105 then
                                if none.current == "none" then
                                    none.current = "started"
                                    u67.current({sub_event_type = TelemetryEventType.ReportStarted})
                                end

                                local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
                                u14({
                                    type = "updateDataAndNavigateNext",
                                    payload = {
                                        store = if not a1 then
                                            {}
                                        else
                                            if not a1.store then {} else a1.store,
                                        expectedFromNodeId = u105.nodeId,
                                    },
                                })

                                u31({
                                    sub_event_type = TelemetryEventType.NodeDone,
                                    node_done_detail = {
                                        node_exit_reason = "next",
                                        node_id = u105.nodeId,
                                        node_type = nodes.type,
                                        node_duration = UnixTimestampMillis - u105.enterTime,
                                    },
                                })
                            end
                        end,
                    onFailure = if not v7 then
                        nil
                    else
                        function()
                            -- Line: 681
                            -- upvalues: u46 (val), nodes (val), u105 (val), u14 (val), u31 (val)
                            -- upvalues: TelemetryEventType (upval)
                            if u46 and nodes and u105 then
                                local UnixTimestampMillis = (DateTime.now()).UnixTimestampMillis
                                u14({
                                    type = "navigateFailure",
                                    payload = {expectedFromNodeId = u105.nodeId},
                                })

                                u31({
                                    sub_event_type = TelemetryEventType.NodeDone,
                                    node_done_detail = {
                                        node_exit_reason = "failure",
                                        node_id = u105.nodeId,
                                        node_type = nodes.type,
                                        node_duration = UnixTimestampMillis - u105.enterTime,
                                    },
                                })
                            end
                        end,
                    goBack = goBack,
                    onExternalSubmit = onExternalSubmit,
                    store = u38,
                    isSubmitting = u13.submissionState == "submitting",
                }
            ),
            currentNodeId = u105.nodeId,
            currentNodeType = nodes.type,
            navigationDirection = u13.lastNavigationDirection,
            analytics = v10,
            pendingInlineAlert = if not a2.inlineAlertController then
                nil
            else
                a2.inlineAlertController.pendingInlineAlert,
            dismissInlineAlert = v8,
        }
    end

    return nil
end