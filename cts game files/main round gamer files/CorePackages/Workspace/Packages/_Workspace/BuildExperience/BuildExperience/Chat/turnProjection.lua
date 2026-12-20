-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.turnProjection
-- Decompile time: 72.22 ms

local v1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)

require(script.Parent.chatTypes)

local turnDisplay = require(script.Parent.turnDisplay)
local FFlagBuildExperienceManageDevProduct = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildAgentAdCampaignCard = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local FFlagBuildExperienceToolDisplaySummary = require(BuildExperience.Flags.FFlagBuildExperienceToolDisplaySummary)
local getToolDisplaySummary = require(script.Parent.toolDisplaySummary).getToolDisplaySummary
local FFlagBuildExperienceStepList = require(BuildExperience.Flags.FFlagBuildExperienceStepList)
local stepSentences = if not FFlagBuildExperienceStepList then
    nil
else
    require(script.Parent.stepSentences)
local localToolSteps = if not FFlagBuildExperienceStepList then
    nil
else
    require(script.Parent.localToolSteps)
local devProductCall = if not FFlagBuildExperienceStepList then
    nil
else
    require(script.Parent.devProductCall)
local FFlagBuildExperienceThoughtStatus = CreatorAgentChat.FFlagBuildExperienceThoughtStatus
local getThoughtHeading = require(script.Parent.thoughtHeading).getThoughtHeading
local splitThought = require(script.Parent.thoughtHeading).splitThought
local PublishToolUtils = CreatorAgentChat.PublishToolUtils
local adCampaignEligibilityTool = if not FFlagBuildAgentAdCampaignCard then
    nil
else
    require(BuildExperience.Chat.adCampaignEligibilityTool)
local StudioAskUserTool = CreatorAgentChat.StudioAskUserTool
local StudioProposePlanTool = CreatorAgentChat.StudioProposePlanTool
local ASSISTANT_STOPPED_TEXT = turnDisplay.ASSISTANT_STOPPED_TEXT
local countToolCalls = turnDisplay.countToolCalls
local getAskUserActivityLabel = turnDisplay.getAskUserActivityLabel
local getLocalToolWaitSeconds = turnDisplay.getLocalToolWaitSeconds
local getSummaryToolActivity = turnDisplay.getSummaryToolActivity
local u105 = {
    submittedToolCallIds = {},
    askUserByToolCallId = {},
    planByToolCallId = {},
    devProductByToolCallId = {},
}

local function contentBlocksToText(a1) -- Line: 71; types: a1: table
    local v1 = {}

    for i, j in a1 do
        if j.type == "text" and typeof(j.text) == "string" then
            table.insert(v1, j.text)
        end
    end

    return table.concat(v1)
end

local function getAssistantMessageTexts(a1) -- Line: 81; upvalues: contentBlocksToText (val)
    local v1, v2
    local v3 = {}

    for i, j in a1.assistantMessageOrder do
        v1 = a1.assistantMessages[j]

        if v1 ~= nil then
            v2 = contentBlocksToText(v1)

            if v2 ~= "" then
                table.insert(v3, v2)
            end
        end
    end

    return v3
end

local function makeTurnKey(a1, a2) -- Line: 100; types: a2: table
    if a2.turnKey ~= nil then
        return a2.turnKey
    end

    local sessionId = a2.sessionId or (if a1 == nil then "pending-session" else a1.sessionId)
    local sequenceId = if a2.turnFeedbackIds == nil then
        nil
    else
        if typeof(a2.turnFeedbackIds) == "function" then
            nil
        else
            a2.turnFeedbackIds.sequenceId

    if sequenceId ~= nil then
        return (("%*:%*"):format(sessionId, sequenceId))
    end

    return sessionId
end

local function makeSegmentKey(a1, ...) -- Line: 112; types: a1: string
    local v1 = {a1}

    for i, j in {...} do
        table.insert(v1, (tostring(j)))
    end

    return table.concat(v1, ":")
end

local function getSortedActivitySlotIndexes(a1) -- Line: 120
    local v1 = {}

    for i in a1.activitySlots do
        table.insert(v1, i)
    end

    table.sort(v1)

    return v1
end

local function makeTurnActivityItem(a1, a2)
    -- Line: 129
    -- upvalues: FFlagBuildExperienceThoughtStatus (val), FFlagBuildExperienceToolDisplaySummary (val)
    -- upvalues: getToolDisplaySummary (val)
    if FFlagBuildExperienceThoughtStatus and a2.kind == "thought" then
        return {kind = "thought", text = a2.text}
    end

    if a2.kind ~= "tool_call" then
        return nil
    end

    local v1 = a1.toolCalls[a2.toolCallId]
    local v2 = {kind = "tool_call", toolCallId = a2.toolCallId}
    v2.title = if not v1 then nil else v1.title
    v2.status = if not v1 then nil else v1.status
    v2.displaySummary = if not FFlagBuildExperienceToolDisplaySummary then
        nil
    else
        if not v1 then nil else getToolDisplaySummary(v1.title, v1.rawInput)

    return v2
end

local function makeAgentMessageSegment(a1, a2, a3, a4)
    -- Line: 147
    -- types: a1: string, a2: string, a3: boolean?, a4: number?
    if a2 == "" then
        return nil
    end

    return {
        kind = "agent_message",
        key = a1,
        text = a2,
        isError = a3,
        errorCode = a4,
    }
end

local function hasHeadedThought(a1) -- Line: 166; upvalues: splitThought (val); types: a1: table
    for i, j in a1 do
        if j.kind == "thought" and splitThought(j.text).title ~= nil then
            return true
        end
    end

    return false
end

local function makeCompletedActivitySummary(a1, a2, a3, a4)
    -- Line: 175
    -- upvalues: FFlagBuildExperienceThoughtStatus (val), countToolCalls (val), FFlagBuildExperienceStepList (val)
    -- upvalues: hasHeadedThought (val), getSummaryToolActivity (val)
    -- types: a1: table, a2: string, a3: boolean, a4: table?
    if #a1 == 0 then
        return nil
    end

    if FFlagBuildExperienceThoughtStatus and countToolCalls(a1) == 0 then
        if FFlagBuildExperienceStepList and hasHeadedThought(a1) then
            return {
                kind = "activity_summary",
                summaryKind = "completed",
                key = a2,
                summaryToolActivity = getSummaryToolActivity(a1, "completed"),
                activityItems = a1,
                actionCount = countToolCalls(a1),
                isLoading = FFlagBuildExperienceStepList and a3,
                localToolSteps = a4,
            }
        end

        return nil
    end

    return {
        kind = "activity_summary",
        summaryKind = "completed",
        key = a2,
        summaryToolActivity = getSummaryToolActivity(a1, "completed"),
        activityItems = a1,
        actionCount = countToolCalls(a1),
        isLoading = FFlagBuildExperienceStepList and a3,
        localToolSteps = a4,
    }
end

local function getLatestThoughtHeading(a1) -- Line: 208; upvalues: getThoughtHeading (val); types: a1: table
    local v1

    for i = #a1, 1, -1 do
        v1 = a1[i]

        if v1.kind == "thought" then
            return getThoughtHeading(v1.text)
        end
    end

    return nil
end

local function getRunningThoughtHeading(a1, a2)
    -- Line: 220
    -- upvalues: stepSentences (val), splitThought (val)
    -- types: a1: table, a2: table?
    local title, v1
    local v2, v3 = a1, a2

    for i = #a1, 1, -1 do
        v1 = v2[i]

        if v1.kind == "tool_call" then
            if v3 ~= nil and v3[v1.toolCallId] ~= nil then
                return nil
            end

            if not stepSentences.isActiveCall(v1) then
                return nil
            end
        elseif v1.kind == "thought" then
            title = splitThought(v1.text).title

            if title ~= nil then
                return title
            end
        end
    end

    return nil
end

local function getItemsNamingTheHeader(a1, a2) -- Line: 245; types: a1: table, a2: table?
    local v1

    if a2 == nil then
        return a1
    end

    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = if j.kind ~= "tool_call" then nil else a2[j.toolCallId]

        if v1 == nil or v1.isWaiting then
            table.insert(v2, j)
        end
    end

    return v2
end

local function makeActiveActivitySummary(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 262
    -- upvalues: FFlagBuildExperienceStepList (val), getItemsNamingTheHeader (val), getSummaryToolActivity (val)
    -- upvalues: FFlagBuildExperienceToolDisplaySummary (val), FFlagBuildExperienceThoughtStatus (val)
    -- upvalues: LocalizationStrings (val)
    -- types: a1: table, a2: boolean, a3: string, a4: string?, a5: boolean?, a6: string?, a7: table?, a8: boolean?
    local v1

    if #a1 == 0 and not a2 then
        return nil
    end

    local v2 = FFlagBuildExperienceStepList and #getItemsNamingTheHeader(a1, a7) > 0
    local v3 = if not v2 then a4 else if a5 == true then a4 else nil
    local v4 = nil

    if v3 == nil then
        v4 = getSummaryToolActivity(if not FFlagBuildExperienceStepList then a1 else getItemsNamingTheHeader(a1, a7), "active")
    end

    local CHAT_ASSISTANT_LOADING = v3
    local v5 = FFlagBuildExperienceToolDisplaySummary

    if v5 then
        v5 = false

        if v4 ~= nil then
            v5 = false

            if v4.kind == "tool_call" then
                v5 = v4.displaySummary ~= nil
            end
        end
    end

    if FFlagBuildExperienceThoughtStatus and CHAT_ASSISTANT_LOADING == nil and a6 ~= nil and not v5 then
        CHAT_ASSISTANT_LOADING = a6
        v4 = nil
    end

    if CHAT_ASSISTANT_LOADING == nil and v4 == nil then
        CHAT_ASSISTANT_LOADING = LocalizationStrings.CHAT_ASSISTANT_LOADING
    end

    local v6 = {
        kind = "activity_summary",
        summaryKind = "active",
        key = a3,
        label = CHAT_ASSISTANT_LOADING,
        summaryToolActivity = v4,
        activityItems = a1,
        isLoading = a2,
        isWaitingForLocalTool = a5,
        localToolSteps = a7,
    }

    if not FFlagBuildExperienceStepList then
        v1 = nil
    else
        v1 = true

        if v3 == nil then
            v1 = false

            if a8 == true then
                v1 = not v2
            end
        end
    end

    v6.hasLabelOverride = v1
    v6.ignoresEarlierSteps = if not FFlagBuildExperienceStepList then nil else a8

    return v6
end

local function countActionsInSegments(a1) -- Line: 325; upvalues: countToolCalls (val); types: a1: table
    local actionCount
    local v1 = 0
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        if j.kind == "activity_summary" then
            actionCount = j.actionCount or countToolCalls(j.activityItems)
            v1 = v1 + actionCount
        end
    end

    return v1
end

local function getAnsweredPromptsByToolCallId(a1) -- Line: 335; upvalues: StudioAskUserTool (val)
    local toolCallId
    local v1 = {}

    for i, j in StudioAskUserTool.getAnsweredPromptsFromTurnState(a1) do
        if j.toolCallId ~= nil then
            toolCallId = j.toolCallId

            if v1[toolCallId] == nil then
                v1[toolCallId] = {}
            end

            table.insert(v1[toolCallId], j)
        end
    end

    return v1
end

local function getCompletedPlansByToolCallId(a1) -- Line: 349; upvalues: StudioProposePlanTool (val)
    local v1 = {}

    for i, j in StudioProposePlanTool.getCompletedPlansFromTurnState(a1) do
        if j.toolCallId ~= nil then
            v1[j.toolCallId] = j
        end
    end

    return v1
end

local function makeClientToolSegment(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 359
    -- upvalues: makeSegmentKey (val)
    -- types: a1: string, a2: string, a3: number, a4: number, a5: boolean
    return {
        kind = "client_tool",
        key = makeSegmentKey(a1, "client-tool", a2, a4),
        toolCallId = a2,
        callOrder = a3,
        isActive = a5,
        answerStackPrompt = a6,
        planProposal = a7,
        devProductProposal = a8,
    }
end

local function makeAnswersSegment(a1, a2, a3)
    -- Line: 381
    -- upvalues: makeSegmentKey (val)
    -- types: a1: string, a2: string, a3: table
    local v1 = a3[1].callOrder or 0
    return {
        kind = "client_tool",
        isActive = false,
        key = makeSegmentKey(a1, "client-tool", a2, 1),
        toolCallId = a2,
        callOrder = v1,
        answeredPrompts = a3,
    }
end

local function projectAskUserSegments(a1, a2, a3, a4, a5)
    -- Line: 391
    -- upvalues: makeSegmentKey (val), StudioAskUserTool (val)
    -- types: a2: string, a3: string, a4: table
    local v1 = a1.toolCalls[a3]

    if v1 == nil then
        return {}
    end

    local v2 = {}
    local v3 = a4[a3]

    if v3 ~= nil and #v3 > 0 then
        return {
            {
                kind = "client_tool",
                isActive = false,
                key = makeSegmentKey(a2, "client-tool", a3, 1),
                toolCallId = a3,
                callOrder = v3[1].callOrder or 0,
                answeredPrompts = v3,
            },
        }
    end

    local v4 = StudioAskUserTool.extractQuestionsFromToolCall(v1)
    local v5 = a5.askUserByToolCallId[a3]

    if v4 ~= nil and v5 ~= nil then
        local callOrder, callOrder_2, v6, v7, v8
        local v9 = v4
        local v10 = nil
        local v11 = nil
        local v12, v13, v14 = a5, a3, a2

        for i, j in v9, v10, v11 do
            v6 = v5.selections[i]
            v7 = false

            if i == v5.currentIndex then
                v7 = not v12.submittedToolCallIds[v13]
            end

            if v7 then
                callOrder = v5.callOrder
                v8 = {
                    question = j,
                    selectedOptionId = if v6 == nil then nil else v6.selectedOptionId,
                    customResponseText = if v6 == nil then nil else v6.customResponseText,
                    toolCallId = v13,
                    callOrder = v5.callOrder,
                    isLastQuestion = #v4 <= i,
                }

                table.insert(
                    v2,
                    {
                        kind = "client_tool",
                        isActive = true,
                        key = makeSegmentKey(v14, "client-tool", v13, i),
                        toolCallId = v13,
                        callOrder = callOrder,
                        answerStackPrompt = v8,
                    }
                )
                break
            end

            if v6 == nil then
                break
            end

            callOrder_2 = v5.callOrder
            v8 = {
                question = j,
                selectedOptionId = v6.selectedOptionId,
                customResponseText = v6.customResponseText,
                toolCallId = v13,
                callOrder = v5.callOrder,
                isLastQuestion = #v4 <= i,
            }

            table.insert(
                v2,
                {
                    kind = "client_tool",
                    isActive = false,
                    key = makeSegmentKey(v14, "client-tool", v13, i),
                    toolCallId = v13,
                    callOrder = callOrder_2,
                    answerStackPrompt = v8,
                }
            )
        end

        if v12.submittedToolCallIds[v13] and not v5.isSubmitting and #v2 > 0 then
            v9 = {}

            for k, n in v2 do
                table.insert(v9, n.answerStackPrompt)
            end

            return {
                {
                    kind = "client_tool",
                    isActive = false,
                    key = makeSegmentKey(v14, "client-tool", v13, 1),
                    toolCallId = v13,
                    callOrder = v9[1].callOrder or 0,
                    answeredPrompts = v9,
                },
            }
        end

        return v2
    end

    return v2
end

local function projectPlanSegments(a1, a2, a3, a4, a5)
    -- Line: 460
    -- upvalues: makeSegmentKey (val), StudioProposePlanTool (val)
    -- types: a2: string, a3: string, a4: table
    local v1 = a1.toolCalls[a3]

    if v1 == nil then
        return {}
    end

    local v2 = a4[a3]

    if v2 ~= nil then
        return {
            {
                kind = "client_tool",
                isActive = false,
                key = makeSegmentKey(a2, "client-tool", a3, 1),
                toolCallId = a3,
                callOrder = v2.callOrder or 0,
                planProposal = v2,
            },
        }
    end

    local v3 = a5.planByToolCallId[a3]
    local v4 = StudioProposePlanTool.extractPlanFromToolCall(v1)

    if v4 ~= nil and v3 ~= nil then
        local v5 = {
            title = v4.title,
            isDefaultTitle = v4.isDefaultTitle,
            textContent = v4.textContent,
            summary = v4.summary,
            toolCallId = a3,
            callOrder = v3.callOrder,
            isAccepted = v3.isAccepted,
            feedbackText = v3.feedbackText,
        }
        local v6 = false

        if v3.isAccepted ~= true then
            v6 = false

            if v3.feedbackText == nil then
                v6 = not a5.submittedToolCallIds[a3]
            end
        end

        return {
            {
                kind = "client_tool",
                key = makeSegmentKey(a2, "client-tool", a3, 1),
                toolCallId = a3,
                callOrder = v3.callOrder,
                isActive = v6,
                planProposal = v5,
            },
        }
    end

    return {}
end

local function projectDevProductSegments(a1, a2, a3, a4)
    -- Line: 503
    -- upvalues: makeSegmentKey (val)
    -- types: a2: string, a3: string
    if a1.toolCalls[a3] == nil then
        return {}
    end

    local v1 = a4.devProductByToolCallId[a3]

    if v1 == nil then
        return {}
    end

    local v2 = false

    if v1.isApproved ~= true then
        v2 = false

        if v1.isRejected ~= true then
            v2 = not a4.submittedToolCallIds[a3]
        end
    end

    return {
        {
            kind = "client_tool",
            key = makeSegmentKey(a2, "client-tool", a3, 1),
            toolCallId = a3,
            callOrder = v1.callOrder,
            isActive = v2,
            devProductProposal = v1,
        },
    }
end

local function projectLocalToolSegments(a1, a2, a3, a4, a5, a6)
    -- Line: 527
    -- upvalues: projectAskUserSegments (val), projectPlanSegments (val), FFlagBuildExperienceManageDevProduct (val)
    -- upvalues: projectDevProductSegments (val)
    -- types: a2: string, a3: string, a4: table, a5: table
    local v1 = projectAskUserSegments(a1, a2, a3, a4, a6)

    if #v1 > 0 then
        return v1
    end

    local v2 = projectPlanSegments(a1, a2, a3, a5, a6)

    if #v2 > 0 then
        return v2
    end

    if FFlagBuildExperienceManageDevProduct then
        return (projectDevProductSegments(a1, a2, a3, a6))
    end

    return {}
end

local function getActiveAskUserActivityLabel(a1, a2, a3)
    -- Line: 550
    -- upvalues: LocalizationStrings (val), StudioAskUserTool (val), getAskUserActivityLabel (val)
    -- types: a2: string
    local v1 = a3.askUserByToolCallId[a2]
    local v2 = a1.toolCalls[a2]

    if v1 ~= nil and v2 ~= nil then
        if a3.submittedToolCallIds[a2] then
            return LocalizationStrings.CHAT_ASSISTANT_LOADING
        end

        local v3 = StudioAskUserTool.extractQuestionsFromToolCall(v2)

        if v3 == nil then
            return nil
        end

        local v4 = v3[v1.currentIndex]

        return getAskUserActivityLabel(#v3, if v4 == nil then nil else #v4.options)
    end

    return nil
end

local function isDevProductCall(a1)
    -- Line: 575
    -- upvalues: FFlagBuildExperienceStepList (val), FFlagBuildExperienceManageDevProduct (val), localToolSteps (val)
    return FFlagBuildExperienceStepList
        and FFlagBuildExperienceManageDevProduct and localToolSteps.getDevProductToolName(a1) ~= nil
end

local function getDevProductStep(a1, a2, a3, a4)
    -- Line: 582
    -- upvalues: devProductCall (val), localToolSteps (val)
    -- types: a3: boolean, a4: boolean
    local v1 = devProductCall.getFields(a1)

    if v1 == nil and a2 == nil and a1.status == "completed" then
        return {isWaiting = false, isFailed = true}
    end

    return localToolSteps.fromDevProduct(v1, a2, a3, a4)
end

local function projectWorkSegments(a1, a2, a3, a4)
    -- Line: 597
    -- upvalues: FFlagBuildExperienceStepList (val), getAnsweredPromptsByToolCallId (val)
    -- upvalues: getCompletedPlansByToolCallId (val), makeSegmentKey (val), makeActiveActivitySummary (val)
    -- upvalues: getRunningThoughtHeading (val), FFlagBuildExperienceThoughtStatus (val), getLatestThoughtHeading (val)
    -- upvalues: makeCompletedActivitySummary (val), getItemsNamingTheHeader (val), contentBlocksToText (val)
    -- upvalues: makeTurnActivityItem (val), projectLocalToolSegments (val), FFlagBuildExperienceManageDevProduct (val)
    -- upvalues: localToolSteps (val), getDevProductStep (val), stepSentences (val), getActiveAskUserActivityLabel (val)
    -- types: a2: string, a4: boolean
    local pendingAgentMessageSequenceIndex, text, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    local u454 = {}
    local u607 = {}
    local u6 = nil
    local u7 = false
    local u619 = if not FFlagBuildExperienceStepList then nil else {}
    local u630 = if not FFlagBuildExperienceStepList then nil else {}
    local u14 = nil
    local v15 = getAnsweredPromptsByToolCallId(a1)
    local v16 = getCompletedPlansByToolCallId(a1)
    local u682 = nil

    local function flushActivity(a1, a2_2)
        -- Line: 620
        -- upvalues: FFlagBuildExperienceStepList (upval), u682 (ref), makeSegmentKey (upval), a2 (val), u454 (val)
        -- upvalues: u619 (ref), a4 (val), makeActiveActivitySummary (upval), u607 (ref), u6 (ref), u7 (ref)
        -- upvalues: getRunningThoughtHeading (upval), FFlagBuildExperienceThoughtStatus (upval)
        -- upvalues: getLatestThoughtHeading (upval), u14 (ref), makeCompletedActivitySummary (upval), u630 (ref)
        -- upvalues: getItemsNamingTheHeader (upval)
        -- types: a1: boolean, a2_2: number?
        local v1, v2
        local v3 = makeSegmentKey
        local v4 = v1 or a2_2 or #u454 + 1
        v3 = v3(a2, if (if not FFlagBuildExperienceStepList then nil else u682) ~= nil then "activity" else if a1 then "activity-trailing" else "activity", v4)
        local v5 = if not FFlagBuildExperienceStepList then
            nil
        else
            if u619 == nil then nil else if next(u619) == nil then nil else u619

        if not a4 or not a1 then
            v2 = makeCompletedActivitySummary(u607, v3, FFlagBuildExperienceStepList and a4, v5)
        else
            v4 = makeActiveActivitySummary
            local v6 = if not FFlagBuildExperienceStepList then
                if not FFlagBuildExperienceThoughtStatus then nil else getLatestThoughtHeading(u607)
            else
                getRunningThoughtHeading(u607, v5)
            v2 = v4(u607, true, v3, u6, u7, v6, v5, u14)
        end

        if v2 ~= nil then
            table.insert(u454, v2)
        end

        if FFlagBuildExperienceStepList and u630 ~= nil then
            for i, j in u630 do
                table.insert(u454, j)
            end

            u630 = {}
            u619 = {}
        end

        if FFlagBuildExperienceStepList and v2 ~= nil and #getItemsNamingTheHeader(u607, v5) > 0 then
            u14 = nil
        end

        u607 = {}
        u682 = nil
        u6 = nil
        u7 = false
    end

    local u42 = contentBlocksToText(a1.pendingAgentMessageContent)
    local u707 = false

    local function emitPendingAgentMessage()
        -- Line: 682
        -- upvalues: u707 (ref), u42 (val), flushActivity (val), a1 (val), makeSegmentKey (upval), a2 (val), u454 (val)
        u707 = true

        if u42 == "" then
            return
        end

        flushActivity(false, a1.pendingAgentMessageSequenceIndex)

        local v1 = if a1.pendingAgentMessageSequenceIndex == nil then
            makeSegmentKey(a2, "pending-agent-message")
        else
            makeSegmentKey(a2, "agent-message", a1.pendingAgentMessageSequenceIndex)
        local v2 = if u42 ~= "" then {kind = "agent_message", key = v1, text = u42} else nil

        if v2 ~= nil then
            table.insert(u454, v2)
        end
    end

    local v17 = {}

    for i in a1.activitySlots do
        table.insert(v17, i)
    end

    table.sort(v17)

    local v18 = nil
    local v19 = nil

    for j, k in v17, v18, v19 do
        pendingAgentMessageSequenceIndex = a1.pendingAgentMessageSequenceIndex

        if FFlagBuildExperienceThoughtStatus
            and not u707
            and pendingAgentMessageSequenceIndex ~= nil
            and pendingAgentMessageSequenceIndex < k then
            emitPendingAgentMessage()
        end

        v2 = a1.activitySlots[k]

        if v2.kind == "agent_message" then
            flushActivity(false, k)

            v4 = makeSegmentKey(a2, "agent-message", k)
            text = v2.text
            v3 = if text ~= "" then {kind = "agent_message", key = v4, text = text} else nil

            if v3 ~= nil then
                table.insert(u454, v3)
            end
        elseif not FFlagBuildExperienceThoughtStatus then
            if v2.kind == "tool_call" then
                v3 = projectLocalToolSegments(a1, a2, v2.toolCallId, v15, v16, v1)
                v4 = if not FFlagBuildExperienceStepList then nil else a1.toolCalls[v2.toolCallId]
                v5 = FFlagBuildExperienceStepList
                    and FFlagBuildExperienceManageDevProduct
                        and localToolSteps.getDevProductToolName(v4) ~= nil
                v6 = FFlagBuildExperienceStepList

                if v6 then
                    v6 = false

                    if #v3 == 0 then
                        v6 = v5 or localToolSteps.getPromptToolName(v4) ~= nil
                    end
                end

                v7 = if not FFlagBuildExperienceStepList then
                    nil
                else
                    if v6 then
                        makeTurnActivityItem(a1, v2)
                    else
                        if not (#v3 > 0) then nil else makeTurnActivityItem(a1, v2)

                if v7 ~= nil then
                    v8 = if not v5 then
                        localToolSteps.getPromptToolName(v4)
                    else
                        localToolSteps.getDevProductToolName(v4)

                    if v8 ~= nil and v7.kind == "tool_call" then
                        v7.title = v8
                    end

                    table.insert(u607, v7)

                    u682 = u682 or k
                    v9 = u619

                    if v5 then
                        v12 = v3[1]
                        v14 = v1.submittedToolCallIds[v2.toolCallId] == true
                        v10 = getDevProductStep(v4, v12, a4 and stepSentences.isActiveCall(v7), v14)
                    else
                        v10 = if not (#v3 > 0) then
                            {isWaiting = stepSentences.isActiveCall(v7)}
                        else
                            localToolSteps.fromSegments(v3)
                    end

                    v9[v2.toolCallId] = v10

                    if v10.isFailed == true and v7.kind == "tool_call" then
                        v7.status = "failed"
                    end

                    v11 = {}
                    v12 = nil
                    v13 = nil

                    for i5, i6 in v3, v12, v13 do
                        if i6.isActive then
                            u7 = true
                        end

                        if localToolSteps.keepsCard(i6) then
                            table.insert(if not v10.isWaiting then v11 else u630, i6)
                        end
                    end

                    if a4 then
                        u6 = (getActiveAskUserActivityLabel(a1, v2.toolCallId, v1))
                        u14 = true
                    end

                    if #v11 > 0 then
                        flushActivity(false, k)

                        for i7, i8 in v11 do
                            table.insert(u454, i8)
                        end
                    end
                elseif not (#v3 > 0) then
                    v8 = makeTurnActivityItem(a1, v2)

                    if v8 ~= nil then
                        table.insert(u607, v8)

                        u682 = u682 or k
                    end
                else
                    flushActivity(false, k)

                    v8 = v3

                    for n, m in v8 do
                        table.insert(u454, m)

                        if m.isActive then
                            u7 = true
                        end
                    end

                    if a4 then
                        v8 = makeTurnActivityItem(a1, v2)

                        if v8 ~= nil then
                            table.insert(u607, v8)
                        end

                        u6 = (getActiveAskUserActivityLabel(a1, v2.toolCallId, v1))

                        if FFlagBuildExperienceStepList then
                            u14 = true
                        end
                    end
                end
            end
        elseif v2.kind == "thought" then
            v3 = makeTurnActivityItem(a1, v2)

            if v3 ~= nil then
                table.insert(u607, v3)

                u682 = u682 or k
            end
        elseif v2.kind == "tool_call" then
            v3 = projectLocalToolSegments(a1, a2, v2.toolCallId, v15, v16, v1)
            v4 = if not FFlagBuildExperienceStepList then nil else a1.toolCalls[v2.toolCallId]
            v5 = FFlagBuildExperienceStepList
                and FFlagBuildExperienceManageDevProduct
                    and localToolSteps.getDevProductToolName(v4) ~= nil
            v6 = FFlagBuildExperienceStepList

            if v6 then
                v6 = false

                if #v3 == 0 then
                    v6 = v5 or localToolSteps.getPromptToolName(v4) ~= nil
                end
            end

            v7 = if not FFlagBuildExperienceStepList then
                nil
            else
                if v6 then
                    makeTurnActivityItem(a1, v2)
                else
                    if not (#v3 > 0) then nil else makeTurnActivityItem(a1, v2)

            if v7 ~= nil then
                v8 = if not v5 then
                    localToolSteps.getPromptToolName(v4)
                else
                    localToolSteps.getDevProductToolName(v4)

                if v8 ~= nil and v7.kind == "tool_call" then
                    v7.title = v8
                end

                table.insert(u607, v7)

                u682 = u682 or k
                v9 = u619

                if v5 then
                    v12 = v3[1]
                    v14 = v1.submittedToolCallIds[v2.toolCallId] == true
                    v10 = getDevProductStep(v4, v12, a4 and stepSentences.isActiveCall(v7), v14)
                else
                    v10 = if not (#v3 > 0) then
                        {isWaiting = stepSentences.isActiveCall(v7)}
                    else
                        localToolSteps.fromSegments(v3)
                end

                v9[v2.toolCallId] = v10

                if v10.isFailed == true and v7.kind == "tool_call" then
                    v7.status = "failed"
                end

                v11 = {}
                v12 = nil
                v13 = nil

                for i11, i12 in v3, v12, v13 do
                    if i12.isActive then
                        u7 = true
                    end

                    if localToolSteps.keepsCard(i12) then
                        table.insert(if not v10.isWaiting then v11 else u630, i12)
                    end
                end

                if a4 then
                    u6 = (getActiveAskUserActivityLabel(a1, v2.toolCallId, v1))
                    u14 = true
                end

                if #v11 > 0 then
                    flushActivity(false, k)

                    for i13, i14 in v11 do
                        table.insert(u454, i14)
                    end
                end
            elseif not (#v3 > 0) then
                v8 = makeTurnActivityItem(a1, v2)

                if v8 ~= nil then
                    table.insert(u607, v8)

                    u682 = u682 or k
                end
            else
                flushActivity(false, k)

                v8 = v3

                for i9, i10 in v8 do
                    table.insert(u454, i10)

                    if i10.isActive then
                        u7 = true
                    end
                end

                if a4 then
                    v8 = makeTurnActivityItem(a1, v2)

                    if v8 ~= nil then
                        table.insert(u607, v8)
                    end

                    u6 = (getActiveAskUserActivityLabel(a1, v2.toolCallId, v1))

                    if FFlagBuildExperienceStepList then
                        u14 = true
                    end
                end
            end
        end
    end

    if not FFlagBuildExperienceThoughtStatus or not u707 then
        emitPendingAgentMessage()
    end

    flushActivity(true, nil)

    return u454
end

local function makeTurnWorkSegment(a1, a2, a3, a4, a5, a6)
    -- Line: 833
    -- upvalues: countActionsInSegments (val), LocalizationStrings (val), makeSegmentKey (val)
    -- types: a1: string, a2: table, a3: table?, a4: number?, a5: number?, a6: number?
    if #a2 == 0 then
        return nil
    end

    local v1 = countActionsInSegments(a2)
    local CHAT_TURN_ACTIVITY = nil
    local v2 = nil

    if a3 ~= nil and a4 ~= nil and a5 ~= nil then
        local v3 = a3[a4]
        local v4 = a3[a5]
        local emittedTime = if v3 == nil then nil else v3.emittedTime
        local emittedTime_2 = if v4 == nil then nil else v4.emittedTime
        local v5 = if emittedTime == nil then
            nil
        else
            if emittedTime == "" then nil else DateTime.fromIsoDate(emittedTime)
        local v6 = if emittedTime_2 == nil then
            nil
        else
            if emittedTime_2 == "" then nil else DateTime.fromIsoDate(emittedTime_2)

        if v5 ~= nil and v6 ~= nil then
            local v7 = (v6.UnixTimestampMillis - v5.UnixTimestampMillis) / 1000
            v2 = if a6 == nil then v7 else math.max(0, v7 - a6)
        end
    end

    if v2 == nil and v1 == 0 then
        CHAT_TURN_ACTIVITY = LocalizationStrings.CHAT_TURN_ACTIVITY
    end

    return {
        kind = "turn_work",
        key = makeSegmentKey(a1, "work"),
        label = CHAT_TURN_ACTIVITY,
        segments = a2,
        actionCount = v1,
        workedDurationSeconds = v2,
    }
end

local function addTerminalAssistantMessageSegments(a1, a2, a3)
    -- Line: 876
    -- upvalues: getAssistantMessageTexts (val), makeSegmentKey (val)
    -- types: a1: table, a3: string
    local v1, v2

    for i, j in getAssistantMessageTexts(a2) do
        v2 = makeSegmentKey(a3, "terminal-agent-message", i)
        v1 = if j ~= "" then {kind = "agent_message", key = v2, text = j} else nil

        if v1 ~= nil then
            table.insert(v3, v1)
        end
    end
end

local function addAgentAdCampaignCardSegments(a1, a2, a3)
    -- Line: 886
    -- upvalues: adCampaignEligibilityTool (val), makeSegmentKey (val)
    -- types: a1: table, a3: string
    local v1, v2, v3, v4, v5
    local v6 = {}
    local v7 = {}
    local v8 = nil

    for i in a2.activitySlots, nil, v8 do
        table.insert(v7, i)
    end

    table.sort(v7)

    local v9 = nil
    local v10 = nil
    local v11, v12, v13 = a2, a3, a1

    for j, k in v7, v9, v10 do
        v8 = v11.activitySlots[k]

        if v8.kind == "tool_call" then
            v1 = v11.toolCalls[v8.toolCallId]

            if adCampaignEligibilityTool.isCompletedEligibilityToolCall(v1)
                and not v6[v1.toolCallId] then
                v6[v1.toolCallId] = true
                v2 = adCampaignEligibilityTool.decodeCompletedEligibility(v1)
                v3 = adCampaignEligibilityTool.getCardOffers(v2)
                v4 = {
                    kind = "agent_ad_campaign_card",
                    key = makeSegmentKey(v12, "ad-campaign", v1.toolCallId),
                    toolCallId = v1.toolCallId,
                    availableCreditsSnapshot = if v2 == nil then 0 else v2.freeCreditsRemaining,
                    offers = v3,
                }
                v5 = true

                if v2 ~= nil then
                    v5 = v3 ~= nil
                end

                v4.shouldCheckCampaignStatus = v5
                table.insert(v13, v4)
            end
        end
    end
end

local function projectTurnSegments(a1, a2, a3)
    -- Line: 917
    -- upvalues: projectWorkSegments (val), getLocalToolWaitSeconds (val), makeTurnWorkSegment (val)
    -- upvalues: addTerminalAssistantMessageSegments (val), FFlagBuildAgentAdCampaignCard (val)
    -- upvalues: addAgentAdCampaignCardSegments (val), LocalizationStrings (val), makeSegmentKey (val)
    -- upvalues: ASSISTANT_STOPPED_TEXT (val), PublishToolUtils (val)
    -- types: a2: table
    local turnKey

    if a2.turnKey == nil then
        local sessionId = a2.sessionId or (if a1 == nil then "pending-session" else a1.sessionId)
        local sequenceId = if a2.turnFeedbackIds == nil then
            nil
        else
            if typeof(a2.turnFeedbackIds) == "function" then
                nil
            else
                a2.turnFeedbackIds.sequenceId
        turnKey = if sequenceId == nil then sessionId else ("%*:%*"):format(sessionId, sequenceId)
    else
        turnKey = a2.turnKey
    end

    local v1 = {}
    local v2 = makeTurnWorkSegment(turnKey, projectWorkSegments(a1, turnKey, a3, not a1.isDone), a1.eventMetaBySequenceId, a2.startSequenceId, a2.endSequenceId, (getLocalToolWaitSeconds(a1)))

    if v2 ~= nil then
        table.insert(v1, v2)
    end

    addTerminalAssistantMessageSegments(v1, a1, turnKey)

    if FFlagBuildAgentAdCampaignCard then
        addAgentAdCampaignCardSegments(v1, a1, turnKey)
    end

    if a1.status == "failed" or a1.stopReason == "error" then
        local CHAT_ASSISTANT_RESPONSE_FAILED = LocalizationStrings.CHAT_ASSISTANT_RESPONSE_FAILED
        local errorCode = a1.errorCode
        local v3 = makeSegmentKey(turnKey, "failure")
        local v4 = if CHAT_ASSISTANT_RESPONSE_FAILED ~= "" then
            {
                kind = "agent_message",
                isError = true,
                key = v3,
                text = CHAT_ASSISTANT_RESPONSE_FAILED,
                errorCode = errorCode,
            }
        else
            nil

        if v4 ~= nil then
            table.insert(v1, v4)
        end
    elseif a1.status == "cancelled" or a1.stopReason == "cancelled" then
        local v5 = makeSegmentKey(turnKey, "cancelled")
        local v6 = if ASSISTANT_STOPPED_TEXT ~= "" then
            {kind = "agent_message", key = v5, text = ASSISTANT_STOPPED_TEXT}
        else
            nil

        if v6 ~= nil then
            table.insert(v1, v6)
        end
    end

    if a1.isDone
        and PublishToolUtils.includesPublishPlaceTool(a1)
        and a2.showPlaytestCta == true then
        table.insert(
            v1,
            {kind = "playtest_cta", key = makeSegmentKey(turnKey, "playtest-cta")}
        )
    end

    return v1
end

return {
    getFinalAssistantMessageText = function(a1) -- Line: 95; upvalues: getAssistantMessageTexts (val)
        local v1 = getAssistantMessageTexts(a1)
        return v1[#v1]
    end,
    projectActiveTurnSegments = function(a1, a2) -- Line: 994; upvalues: projectTurnSegments (val), u105 (val); types: a2: table?
        return (projectTurnSegments(
            a1,
            a2 or {},
            if not a2 then u105 else if not a2.optimisticLocalTools then u105 else a2.optimisticLocalTools
        ))
    end,
    projectLoadingTurnSegments = function(a1)
        -- Line: 972
        -- upvalues: makeActiveActivitySummary (val), makeSegmentKey (val), countActionsInSegments (val)
        -- upvalues: LocalizationStrings (val)
        -- types: a1: table?
        local turnKey, v1, v2

        if a1 == nil then
            turnKey = "loading"
        elseif a1.turnKey == nil then
            v1 = a1.sessionId or "pending-session"
            local sequenceId = if a1.turnFeedbackIds == nil then
                nil
            else
                if typeof(a1.turnFeedbackIds) == "function" then
                    nil
                else
                    a1.turnFeedbackIds.sequenceId
            turnKey = if sequenceId == nil then v1 else ("%*:%*"):format(v1, sequenceId)
        else
            turnKey = a1.turnKey
        end

        v1 = makeActiveActivitySummary(
            {},
            true,
            makeSegmentKey(turnKey, "activity-trailing"),
            nil
        )
        local v3 = {}

        if v1 ~= nil then
            table.insert(v3, v1)
        end

        if #v3 ~= 0 then
            local v4 = countActionsInSegments(v3)
            local CHAT_TURN_ACTIVITY = nil
            local v5 = nil

            if v5 == nil and v4 == 0 then
                CHAT_TURN_ACTIVITY = LocalizationStrings.CHAT_TURN_ACTIVITY
            end

            v2 = {
                kind = "turn_work",
                key = makeSegmentKey(turnKey, "work"),
                label = CHAT_TURN_ACTIVITY,
                segments = v3,
                actionCount = v4,
                workedDurationSeconds = v5,
            }
        else
            v2 = nil
        end

        if v2 ~= nil then
            return {v2}
        end

        return {}
    end,
    projectSetupErrorSegments = function(a1, a2) -- Line: 983; upvalues: makeSegmentKey (val); types: a1: string, a2: table?
        local turnKey

        if a2 == nil then
            turnKey = "setup-error"
        elseif a2.turnKey == nil then
            local v1 = a2.sessionId or "pending-session"
            local sequenceId = if a2.turnFeedbackIds == nil then
                nil
            else
                if typeof(a2.turnFeedbackIds) == "function" then
                    nil
                else
                    a2.turnFeedbackIds.sequenceId
            turnKey = if sequenceId == nil then v1 else ("%*:%*"):format(v1, sequenceId)
        else
            turnKey = a2.turnKey
        end

        return {{kind = "agent_message", key = makeSegmentKey(turnKey, "setup-error"), text = a1}}
    end,
}