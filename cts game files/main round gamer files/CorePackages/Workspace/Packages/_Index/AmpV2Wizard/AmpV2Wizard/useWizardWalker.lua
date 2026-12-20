-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.useWizardWalker
-- Decompile time: 16.95 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)

require(AmpV2Wizard.Types)

local walkerReducer = require(AmpV2Wizard.walkerReducer)
local WizardEventNames = require(AmpV2Wizard.WizardEventNames)
local FFlagAmpV2WizardAnalytics = require(AmpV2Wizard.FFlagAmpV2WizardAnalytics)
local FFlagAmpV2WizardAuthorizationModal = require(AmpV2Wizard.FFlagAmpV2WizardAuthorizationModal)
local VpcEntryAnalytics = require(AmpV2Wizard.VpcEntryAnalytics)
local EventNames = WizardEventNames.EventNames

local function buildEventContext(a1, a2, a3) -- Line: 71; types: a2: string, a3: string?
    local currentNodeId = a1.currentNodeId
    local v1 = if currentNodeId == nil then nil else a1.nodes[currentNodeId]

    return {
        flowId = a1.flowId,
        chosenFlow = a1.chosenFlow,
        rootFlow = a3,
        surface = a2,
        node = currentNodeId,
        nodeType = if v1 == nil then nil else v1.type,
        analyticsSessionId = if a1.analyticsSessionId == "" then nil else a1.analyticsSessionId,
    }
end

local function mergeParams(a1, a2) -- Line: 86
    local v1 = table.clone(a1)

    if a2 ~= nil then
        for i, j in a2 do
            v1[i] = j
        end
    end

    return v1
end

local function noopSend(a1, a2) -- Line: 96; types: a1: string
end

return function(a1)
    -- Line: 98
    -- upvalues: noopSend (val), FFlagAmpV2WizardAnalytics (val), AmpV2Wizard (val), React (val), walkerReducer (val)
    -- upvalues: FFlagAmpV2WizardAuthorizationModal (val), buildEventContext (val), EventNames (val)
    -- upvalues: VpcEntryAnalytics (val)
    -- types: a1: table
    local v1
    local api = a1.api
    local target = a1.target
    local rootFlow = a1.rootFlow
    local surface = a1.surface
    local onExit = a1.onExit
    local onEvent = a1.onEvent
    local u16 = noopSend

    if FFlagAmpV2WizardAnalytics then
        u16 = a1.sendEvent or require(AmpV2Wizard.WizardAnalytics).default
    end

    local u26, u27 = React.useReducer(walkerReducer.reduce, a1.initialFragment, walkerReducer.init)
    local u31 = React.useRef(u26)
    u31.current = u26
    local u35 = React.useRef(false)
    local v2 = if not u26.currentNodeId then nil else u26.nodes[u26.currentNodeId]
    local u54 = nil
    local v3 = nil

    if FFlagAmpV2WizardAuthorizationModal then
        local u49 = React.useRef(nil)
        u54 = React.useRef(0)

        if v2 ~= nil then
            if v2.type ~= "VerificationMethodSelection" then
                if v2.behavior == nil or v2.behavior.presentsOverPrevious ~= true then
                    u49.current = nil
                end
            elseif u26.currentNodeId ~= nil then
                v1 = {nodeId = u26.currentNodeId, node = v2, flow = u26.chosenFlow}
                u49.current = v1
            elseif v2.behavior == nil or v2.behavior.presentsOverPrevious ~= true then
                u49.current = nil
            end
        end

        v3 = React.useCallback(
            function()
                -- Line: 142
                -- upvalues: u31 (val), u49 (ref), u54 (ref), u35 (val), walkerReducer (upval), u27 (val)
                local current = u31.current
                local v1 = if not current.currentNodeId then
                    nil
                else
                    current.nodes[current.currentNodeId]

                if not current.exited and v1 ~= nil and v1.type == "SessionPolling" then
                    local current_2 = u49.current

                    if current_2 ~= nil and current_2.flow ~= current.chosenFlow then
                        current_2 = nil
                    end

                    local v2 = u54
                    v2.current = v2.current + 1
                    u35.current = false
                    v2 = {
                        type = "DismissPresentation",
                        nodeId = if not current_2 then nil else current_2.nodeId,
                        node = if not current_2 then nil else current_2.node,
                    }
                    u31.current = walkerReducer.reduce(current, v2)

                    u27(v2)
                end
            end,
            {}
        )
    end

    v1 = buildEventContext(u26, surface, rootFlow)
    local v4 = {u16, surface, rootFlow}
    local u128 = React.useCallback(
        function(a1, a2)
            -- Line: 169
            -- upvalues: u16 (ref), buildEventContext (upval), u31 (val), surface (val), rootFlow (val)
            -- types: a1: string
            local v1 = u16
            local v2 = table.clone((buildEventContext(u31.current, surface, rootFlow)))

            if a2 ~= nil then
                for i, j in a2 do
                    v2[i] = j
                end
            end

            v1(a1, v2)
        end,
        v4
    )
    local u142 = React.useRef(a1.initialFragment.resumeSourcePage ~= nil)

    React.useEffect(
        function()
            -- Line: 177
            -- upvalues: u142 (val), u31 (val), u128 (val), EventNames (upval), VpcEntryAnalytics (upval), surface (val)
            -- upvalues: rootFlow (val), a1 (val)
            if not u142.current and u31.current.currentNodeId ~= nil then
                u142.current = true
                u128(EventNames.FlowStart)

                local current = u31.current
                VpcEntryAnalytics.sendWizardLaunch(current.analyticsStrings, current.analyticsSessionId, surface, rootFlow, current.chosenFlow, a1.initialFragment.entry)
            end
        end,
        {}
    )

    local useEffect_2 = React.useEffect
    local v5 = {u26.currentNodeId, u26.chosenFlow}

    useEffect_2(
        function() -- Line: 197; upvalues: u26 (val), u128 (val), EventNames (upval)
            if u26.currentNodeId == nil then
                return
            end

            u128(EventNames.NodeShown)
        end,
        v5
    )

    local exited = u26.exited
    local exitResult = u26.exitResult
    local u166 = React.useRef(false)
    local v6 = {exited, exitResult, onExit, u128}

    React.useEffect(
        function()
            -- Line: 208
            -- upvalues: exited (val), u166 (val), exitResult (val), u142 (val), u128 (val), EventNames (upval)
            -- upvalues: onExit (val)
            if exited and not u166.current then
                u166.current = true

                if exitResult == nil then
                    return
                end

                if u142.current then
                    u128(
                        EventNames.FlowExit,
                        {reason = exitResult.reason, outcome = exitResult.outcome}
                    )
                end

                if onExit then
                    onExit(exitResult)
                end
            end
        end,
        v6
    )

    v6 = {api, target, rootFlow, surface, onEvent, u16, u54}
    local v7 = React.useCallback(
        function(a1, a2)
            -- Line: 229
            -- upvalues: u31 (val), u35 (val), FFlagAmpV2WizardAuthorizationModal (upval), buildEventContext (upval)
            -- upvalues: surface (val), rootFlow (val), u16 (ref), EventNames (upval), onEvent (val), u27 (val)
            -- upvalues: u54 (ref), api (val), target (val)
            -- types: a1: string, a2: table?
            local current_2 = u31.current
            local currentNodeId = current_2.currentNodeId

            if currentNodeId ~= nil
                and not current_2.exited
                and not current_2.isLoading
                and not u35.current then
                local NodeOutcome, current, u24, v1, v2, v3, v4
                local v5 = current_2.nodes[currentNodeId]

                if FFlagAmpV2WizardAuthorizationModal and a1 == "Poll" then
                    if v5 ~= nil and v5.type == "SessionPolling" then
                        v2 = if not v5 then nil else v5.transitions[a1]
                        u24 = buildEventContext(current_2, surface, rootFlow)
                        v3 = u16
                        NodeOutcome = EventNames.NodeOutcome
                        v1 = {outcome = a1, transitionKind = if not v2 then nil else v2.kind}
                        v4 = table.clone(u24)

                        if v1 ~= nil then
                            for i, j in v1 do
                                v4[i] = j
                            end
                        end

                        v3(NodeOutcome, v4)

                        if onEvent then
                            onEvent({
                                flowId = current_2.flowId,
                                node = currentNodeId,
                                outcome = a1,
                                transitionKind = if not v2 then nil else v2.kind,
                            })
                        end

                        u27({type = "ReportOutcome", outcome = a1, data = a2})

                        if v2 ~= nil and v2.kind == "Continue" then
                            u35.current = true
                            v3 = table.clone(current_2.history)

                            table.insert(
                                v3,
                                {
                                    flow = current_2.chosenFlow,
                                    node = currentNodeId,
                                    outcome = a1,
                                    data = a2,
                                }
                            )

                            current = if not u54 then nil else u54.current
                            ;((api.continue({
                                flowId = current_2.flowId,
                                state = current_2.flowState,
                                target = target,
                                rootFlow = rootFlow,
                                flowInputs = current_2.flowInputs,
                                history = v3,
                                payload = a2,
                            })):andThen(function(a1)
                                -- Line: 290
                                -- upvalues: u54 (upval), current (val), u35 (upval), u27 (upval)
                                if u54 and u54.current ~= current then
                                    return
                                end

                                u35.current = false
                                u27({type = "FragmentLoaded", response = a1})
                            end)):catch(function(a1)
                                -- Line: 297
                                -- upvalues: u54 (upval), current (val), u35 (upval), u16 (upval), EventNames (upval)
                                -- upvalues: u24 (val), u27 (upval)
                                if u54 and u54.current ~= current then
                                    return
                                end

                                u35.current = false
                                local v1 = u16
                                local ContinueFailed = EventNames.ContinueFailed
                                local v2 = {errorMessage = tostring(a1)}
                                local v3 = table.clone(u24)

                                if v2 ~= nil then
                                    for i, j in v2 do
                                        v3[i] = j
                                    end
                                end

                                v1(ContinueFailed, v3)
                                u27({type = "ContinueFailed", message = tostring(a1)})
                            end)
                        end

                        return
                    end

                    return
                end

                v2 = if not v5 then nil else v5.transitions[a1]
                u24 = buildEventContext(current_2, surface, rootFlow)
                v3 = u16
                NodeOutcome = EventNames.NodeOutcome
                v1 = {outcome = a1, transitionKind = if not v2 then nil else v2.kind}
                v4 = table.clone(u24)

                if v1 ~= nil then
                    for k, n in v1 do
                        v4[k] = n
                    end
                end

                v3(NodeOutcome, v4)

                if onEvent then
                    onEvent({
                        flowId = current_2.flowId,
                        node = currentNodeId,
                        outcome = a1,
                        transitionKind = if not v2 then nil else v2.kind,
                    })
                end

                u27({type = "ReportOutcome", outcome = a1, data = a2})

                if v2 ~= nil and v2.kind == "Continue" then
                    u35.current = true
                    v3 = table.clone(current_2.history)

                    table.insert(
                        v3,
                        {
                            flow = current_2.chosenFlow,
                            node = currentNodeId,
                            outcome = a1,
                            data = a2,
                        }
                    )

                    current = if not u54 then nil else u54.current
                    ;((api.continue({
                        flowId = current_2.flowId,
                        state = current_2.flowState,
                        target = target,
                        rootFlow = rootFlow,
                        flowInputs = current_2.flowInputs,
                        history = v3,
                        payload = a2,
                    })):andThen(function(a1)
                        -- Line: 290
                        -- upvalues: u54 (upval), current (val), u35 (upval), u27 (upval)
                        if u54 and u54.current ~= current then
                            return
                        end

                        u35.current = false
                        u27({type = "FragmentLoaded", response = a1})
                    end)):catch(function(a1)
                        -- Line: 297
                        -- upvalues: u54 (upval), current (val), u35 (upval), u16 (upval), EventNames (upval), u24 (val)
                        -- upvalues: u27 (upval)
                        if u54 and u54.current ~= current then
                            return
                        end

                        u35.current = false
                        local v1 = u16
                        local ContinueFailed = EventNames.ContinueFailed
                        local v2 = {errorMessage = tostring(a1)}
                        local v3 = table.clone(u24)

                        if v2 ~= nil then
                            for i, j in v2 do
                                v3[i] = j
                            end
                        end

                        v1(ContinueFailed, v3)
                        u27({type = "ContinueFailed", message = tostring(a1)})
                    end)
                end
            end
        end,
        v6
    )

    return {
        dismissPresentation = v3,
        currentNode = v2,
        currentNodeId = u26.currentNodeId,
        isLoading = u26.isLoading,
        exited = exited,
        presentingError = u26.presentingError,
        acknowledgeError = React.useCallback(
            function() -- Line: 308; upvalues: u27 (val)
                u27({type = "AcknowledgeError"})
            end,
            {}
        ),
        analyticsStrings = u26.analyticsStrings,
        analyticsSessionId = u26.analyticsSessionId,
        report = v7,
        eventContext = v1,
        logEvent = u128,
    }
end