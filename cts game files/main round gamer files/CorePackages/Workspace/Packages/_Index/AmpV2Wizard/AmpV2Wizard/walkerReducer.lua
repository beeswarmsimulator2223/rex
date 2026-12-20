-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.walkerReducer
-- Decompile time: 7.90 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
require(AmpV2Wizard.Types)

local FFlagAmpV2WizardRateLimitedOutcome = require(AmpV2Wizard.FFlagAmpV2WizardRateLimitedOutcome)
local FFlagAmpV2WizardTerminalOutcome = require(AmpV2Wizard.FFlagAmpV2WizardTerminalOutcome)
local v1 = {}

local function appendStep(a1, a2) -- Line: 29; types: a1: table
    local v1 = table.clone(a1)
    table.insert(v1, a2)

    return v1
end

local function errorExit(a1, a2, a3) -- Line: 37; types: a2: table, a3: string?
    return {
        isLoading = false,
        presentingError = false,
        exited = true,
        flowId = a1.flowId,
        analyticsSessionId = a1.analyticsSessionId,
        chosenFlow = a1.chosenFlow,
        nodes = a1.nodes,
        currentNodeId = a1.currentNodeId,
        history = a2,
        flowInputs = a1.flowInputs,
        flowState = a1.flowState,
        analyticsStrings = a1.analyticsStrings,
        exitResult = {reason = "Error", flowId = a1.flowId, outcome = a3},
    }
end

local function mergeAnalytics(a1, a2) -- Line: 63
    if a2 == nil then
        return a1
    end

    if a1 == nil then
        return a2
    end

    local v1 = table.clone(a1)

    for i, j in a2 do
        v1[i] = j
    end

    return v1
end

local function enterFragment(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 80
    -- upvalues: FFlagAmpV2WizardRateLimitedOutcome (val), FFlagAmpV2WizardTerminalOutcome (val)
    -- types: a2: table, a3: string, a4: string, a5: string
    local v1, v2
    local v3 = false

    if a1.entry ~= nil then
        v3 = a1.entry ~= ""
    end

    local v4 = v3 and a1.nodes[a1.entry] ~= nil
    local v5 = not v3 and a1.outcome == "Error"

    if FFlagAmpV2WizardRateLimitedOutcome and not v3 and a1.outcome == "RateLimited" then
        v5 = true
    end

    local v6 = nil

    if not v3 then
        v1 = a2[#a2]
        local outcome = if not FFlagAmpV2WizardTerminalOutcome then
            nil
        else
            if v1 == nil then a1.outcome else v1.outcome
        v6 = if not v5 then
            {reason = "Completed", flowId = a3, outcome = outcome}
        else
            {reason = "Error", flowId = a3, outcome = a1.outcome}
    elseif not v4 then
        v6 = {reason = "Error", flowId = a3}
    end

    v1 = {isLoading = false}
    v1.flowId = a3
    v1.analyticsSessionId = a4
    v1.chosenFlow = a5
    v1.nodes = a1.nodes
    v1.currentNodeId = if not v4 then nil else a1.entry
    v1.history = a2
    v1.flowInputs = a1.flowInputs or a6
    v1.flowState = a1.state or a7
    local analytics = a1.analytics

    if analytics == nil then
        v2 = a8
    elseif a8 ~= nil then
        local v7 = table.clone(a8)

        for i, j in analytics do
            v7[i] = j
        end

        v2 = v7
    else
        v2 = analytics
    end

    v1.analyticsStrings = v2
    v1.presentingError = v5
    v1.exited = not v4 and not v5
    v1.exitResult = v6

    return v1
end

function v1.init(a1) -- Line: 130; upvalues: enterFragment (val)
    return (enterFragment(
        a1,
        {},
        a1.flowId,
        a1.analyticsSessionId or "",
        a1.chosenFlow,
        nil,
        nil,
        nil
    ))
end

local function reduceReport(a1, a2) -- Line: 143; upvalues: errorExit (val); types: a2: table
    assert(a2.type == "ReportOutcome", "reduceReport called with wrong action")

    local currentNodeId = a1.currentNodeId

    if currentNodeId == nil then
        return a1
    end

    local v1 = a1.nodes[currentNodeId]
    local v2 = if not v1 then nil else v1.transitions[a2.outcome]
    local v3 = {
        flow = a1.chosenFlow,
        node = currentNodeId,
        outcome = a2.outcome,
        data = a2.data,
    }
    local v4 = table.clone(a1.history)

    table.insert(v4, v3)

    if v2 == nil then
        return (errorExit(a1, v4, a2.outcome))
    end

    if v2.kind ~= "Goto" then
        if v2.kind == "Continue" then
            return {
                isLoading = true,
                presentingError = false,
                exited = false,
                flowId = a1.flowId,
                analyticsSessionId = a1.analyticsSessionId,
                chosenFlow = a1.chosenFlow,
                nodes = a1.nodes,
                currentNodeId = a1.currentNodeId,
                history = v4,
                flowInputs = a1.flowInputs,
                flowState = a1.flowState,
                analyticsStrings = a1.analyticsStrings,
            }
        end

        return {
            isLoading = false,
            presentingError = false,
            exited = true,
            flowId = a1.flowId,
            analyticsSessionId = a1.analyticsSessionId,
            chosenFlow = a1.chosenFlow,
            nodes = a1.nodes,
            currentNodeId = a1.currentNodeId,
            history = v4,
            flowInputs = a1.flowInputs,
            flowState = a1.flowState,
            analyticsStrings = a1.analyticsStrings,
            exitResult = {reason = "Completed", flowId = a1.flowId, outcome = a2.outcome},
        }
    end

    local node = v2.node

    if node ~= nil and a1.nodes[node] ~= nil then
        return {
            isLoading = false,
            presentingError = false,
            exited = false,
            flowId = a1.flowId,
            analyticsSessionId = a1.analyticsSessionId,
            chosenFlow = a1.chosenFlow,
            nodes = a1.nodes,
            currentNodeId = node,
            history = v4,
            flowInputs = a1.flowInputs,
            flowState = a1.flowState,
            analyticsStrings = a1.analyticsStrings,
        }
    end

    return (errorExit(a1, v4, a2.outcome))
end

local function reduceFragmentLoaded(a1, a2) -- Line: 233; upvalues: enterFragment (val)
    local flowId = if a2.flowId == "" then a1.flowId else a2.flowId
    local analyticsSessionId = a2.analyticsSessionId

    return (enterFragment(a2, a1.history, flowId, if analyticsSessionId == nil then a1.analyticsSessionId else if analyticsSessionId == "" then a1.analyticsSessionId else analyticsSessionId, if a2.chosenFlow == "" then a1.chosenFlow else a2.chosenFlow, a1.flowInputs, a1.flowState, a1.analyticsStrings))
end

function v1.reduce(a1, a2) -- Line: 255; upvalues: reduceReport (val), reduceFragmentLoaded (val); types: a2: table
    local v1

    if a2.type ~= "DismissPresentation" then
        if a2.type == "ReportOutcome" then
            return (reduceReport(a1, a2))
        end

        if a2.type == "FragmentLoaded" then
            return (reduceFragmentLoaded(a1, a2.response))
        end

        if a2.type == "ContinueFailed" then
            return {
                isLoading = false,
                presentingError = false,
                exited = true,
                flowId = a1.flowId,
                analyticsSessionId = a1.analyticsSessionId,
                chosenFlow = a1.chosenFlow,
                nodes = a1.nodes,
                currentNodeId = a1.currentNodeId,
                history = a1.history,
                flowInputs = a1.flowInputs,
                flowState = a1.flowState,
                analyticsStrings = a1.analyticsStrings,
                exitResult = {reason = "Error", flowId = a1.flowId},
            }
        end

        if a2.type == "AcknowledgeError" then
            if not a1.presentingError then
                return a1
            end

            v1 = table.clone(a1)
            v1.presentingError = false
            v1.exited = true

            return v1
        end

        return a1
    end

    v1 = table.clone(a1)
    v1.isLoading = false
    v1.presentingError = false
    v1.exited = false
    v1.exitResult = nil

    if a1.currentNodeId ~= nil then
        local history = a1.history
        local v2 = {outcome = "Cancel", flow = a1.chosenFlow, node = a1.currentNodeId}
        local v3 = table.clone(history)

        table.insert(v3, v2)

        v1.history = v3
    end

    if a2.nodeId ~= nil and a2.node ~= nil then
        v1.nodes = table.clone(a1.nodes)
        v1.nodes[a2.nodeId] = a2.node
        v1.currentNodeId = a2.nodeId

        return v1
    end

    v1.exited = true
    v1.exitResult = {reason = "Cancelled", outcome = "Cancel", flowId = a1.flowId}

    return v1
end

return v1