-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatTurnBlock
-- Decompile time: 75.71 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local Markdown = require(Parent.Markdown)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = Localization.Hooks.useLocalization
local LocalizationRoactContext = Localization.LocalizationRoactContext
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local ChatPermissionsContext = require(BuildExperience.Chat.ChatPermissionsContext)
local ChatScrollAnchorContext = require(BuildExperience.Chat.ChatScrollAnchorContext)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local ChatCardEmphasisPositionProvider = require(script.Parent.ChatCardEmphasis.ChatCardEmphasisPositionProvider)

require(BuildExperience.Chat.chatTypes)

local AnswersCardContainer = require(script.Parent.AnswersCardContainer)
local FFlagBuildExperienceStepList = require(BuildExperience.Flags.FFlagBuildExperienceStepList)
local FFlagBuildExperienceTurnWorkTelemetry_2 = require(BuildExperience.Flags.FFlagBuildExperienceTurnWorkTelemetry)
local u62 = FFlagBuildExperienceStepList and FFlagBuildExperienceTurnWorkTelemetry_2
local TurnStepListContainer = if not FFlagBuildExperienceStepList then
    nil
else
    require(script.Parent.TurnStepListContainer)
local FFlagBuildExperienceTurnWorkAnimation_2 = require(BuildExperience.Flags.FFlagBuildExperienceTurnWorkAnimation)
local u75 = FFlagBuildExperienceStepList and FFlagBuildExperienceTurnWorkAnimation_2
local HeightReveal = if not u75 then nil else require(script.Parent.HeightReveal)
local TurnWorkHeaderContainer = if not FFlagBuildExperienceStepList then
    nil
else
    require(script.Parent.TurnWorkHeaderContainer)
local TurnNamedStep = if not FFlagBuildExperienceStepList then
    nil
else
    require(script.Parent.TurnNamedStep)
local useStepRows = if not FFlagBuildExperienceStepList then
    nil
else
    require(script.Parent.useStepRows)
local TurnStepCounter = if not u62 then nil else require(script.Parent.TurnStepCounter)
local useTurnWorkTelemetry = if not u62 then nil else require(script.Parent.useTurnWorkTelemetry)
local TurnWorkTelemetryContext = require(BuildExperience.Chat.TurnWorkTelemetryContext)
local stepSentences = require(BuildExperience.Chat.stepSentences)
local turnProjection = require(BuildExperience.Chat.turnProjection)
local FFlagBuildExperienceChatAccordionScrollAnchor = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)
local FFlagBuildExperienceManageDevProduct = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildAgentAdCampaignCard = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local FFlagBuildAgentAdCampaignRefreshEligibility = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignRefreshEligibility)
local FFlagBuildExperiencePlaytestCardPublishCta = require(BuildExperience.Flags.FFlagBuildExperiencePlaytestCardPublishCta)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local reportTurnActivityGap = require(BuildExperience.Telemetry.reportTurnActivityGap)
local getMarkdownRendererProps = require(BuildExperience.utils.getMarkdownRendererProps)
local FFlagBuildExperienceMarkdownCommonMarkProfile = require(BuildExperience.Flags.FFlagBuildExperienceMarkdownCommonMarkProfile)
local AgentPlanCard = require(BuildExperience.Components.AgentCard.AgentPlanCard)
local AgentDevProductCard = if not FFlagBuildExperienceManageDevProduct then
    nil
else
    require(BuildExperience.Components.AgentCard.AgentDevProductCard)
local AgentTurnFeedback = require(script.Parent.AgentTurnFeedback)
local ChatUserMessage = require(script.Parent.ChatUserMessage)
local PlaytestCompletedCard = require(script.Parent.PlaytestCompletedCard)
local useIsPlaceVersionLive = if not FFlagBuildExperiencePlaytestCardPublishCta then
    nil
else
    require(script.Parent.useIsPlaceVersionLive)
local AdUpsellCard = if not FFlagBuildAgentAdCampaignCard then
    nil
else
    require(BuildExperience.Components.Ads.AdUpsellCard)
local AdCampaignIsActiveCard = if not FFlagBuildAgentAdCampaignCard then
    nil
else
    require(BuildExperience.Components.Ads.AdCampaignIsActiveCard)
local useAgentAdCampaignTurnCards = if not FFlagBuildAgentAdCampaignCard then
    nil
else
    require(script.Parent.useAgentAdCampaignTurnCards)
local TurnActivitySummary = require(script.Parent.TurnActivitySummary)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local MarkdownViewer = Markdown.Components.MarkdownViewer
local u279 = {}
local u280 = {}
local u281 = {
    onAnswerSelectedByToolCallId = {},
    onAnswerConfirmedByToolCallId = {},
    onAnswerBackByToolCallId = {},
    onPlanAcceptedByToolCallId = {},
    onDevProductApprovedByToolCallId = {},
    onDevProductRejectedByToolCallId = {},
}

local function constantSource() -- Line: 131
    return 0
end

local function useReactiveValue(a1) -- Line: 135; upvalues: React (val), constantSource (val), SignalsReact (val)
    return (SignalsReact.useSignalState(
        (React.useCallback(
            function(a1_2) -- Line: 136; upvalues: a1 (val), constantSource (upval)
                if typeof(a1) == "function" then
                    return (a1(a1_2))
                end

                if typeof(a1_2) == "function" then
                    a1_2(constantSource)
                end

                return a1
            end,
            {a1}
        ))
    ))
end

local function useIsChatReadOnly()
    -- Line: 149
    -- upvalues: FFlagBuildCheckGamePermissions (val), React (val), ChatPermissionsContext (val)
    if not FFlagBuildCheckGamePermissions then
        return false
    end

    local v1 = React.useContext(ChatPermissionsContext)
    local v2 = false

    if v1 ~= nil then
        v2 = not v1.canEditOnBuild
    end

    return v2
end

local function PlanProposalSection(a1)
    -- Line: 157
    -- upvalues: FFlagBuildCheckGamePermissions (val), React (val), ChatPermissionsContext (val)
    -- upvalues: FFlagBuildExperienceStepList (val), ChatUserMessage (val), AgentPlanCard (val), View (val)
    -- types: a1: table
    local v1

    if not FFlagBuildCheckGamePermissions then
        v1 = false
    else
        local v2 = React.useContext(ChatPermissionsContext)
        v1 = false

        if v2 ~= nil then
            v1 = not v2.canEditOnBuild
        end
    end

    local planProposal = a1.planProposal
    local v3 = false

    if planProposal.isAccepted ~= true then
        v3 = planProposal.feedbackText == nil
    end

    if FFlagBuildExperienceStepList and not v3 then
        if planProposal.feedbackText == nil then
            return nil
        end

        return React.createElement(
            ChatUserMessage,
            {
                LayoutOrder = a1.LayoutOrder,
                message = {kind = "user_message", text = planProposal.feedbackText},
            }
        )
    end

    local createElement_2 = React.createElement
    local v4 = {
        layoutOrder = 1,
        testId = "ChatTurnBlock.PlanProposal",
        title = planProposal.title,
        textContent = planProposal.textContent,
        summary = planProposal.summary,
    }
    local onPlanAccepted = a1.onPlanAccepted
        or function() -- Line: 180
        end
    v4.onBuild = onPlanAccepted
    v4.isBuildDisabled = not v3 or v1
    local v5 = createElement_2(AgentPlanCard, v4)

    if planProposal.feedbackText == nil then
        return React.createElement(
            View,
            {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = a1.LayoutOrder},
            {Plan = v5}
        )
    end

    return React.createElement(
        View,
        {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = a1.LayoutOrder},
        {
            Plan = v5,
            Feedback = React.createElement(
                ChatUserMessage,
                {
                    LayoutOrder = 2,
                    message = {kind = "user_message", text = planProposal.feedbackText},
                }
            ),
        }
    )
end

local function AgentMessageSegment(a1)
    -- Line: 209
    -- upvalues: useReactiveValue (val), useLocalization (val), LocalizationStrings (val), React (val)
    -- upvalues: LocalizationRoactContext (val), Foundation (val), getMarkdownRendererProps (val), View (val)
    -- upvalues: Icon (val), IconName (val), IconVariant (val), IconSize (val), Text (val), MarkdownViewer (val)
    -- upvalues: FFlagBuildExperienceMarkdownCommonMarkProfile (val)
    -- types: a1: table
    local v1 = useReactiveValue(a1.segment.text)
    local v2 = useLocalization({
        assistantResponseFailed = LocalizationStrings.CHAT_ASSISTANT_RESPONSE_FAILED,
        assistantStopped = LocalizationStrings.CHAT_ASSISTANT_STOPPED,
    })
    local v3 = React.useContext(LocalizationRoactContext)
    local assistantResponseFailed = if v1 ~= LocalizationStrings.CHAT_ASSISTANT_RESPONSE_FAILED then
        if v1 ~= LocalizationStrings.CHAT_ASSISTANT_STOPPED then v1 else v2.assistantStopped
    else
        v2.assistantResponseFailed

    if a1.segment.errorCode ~= nil then
        assistantResponseFailed = v3:Format(
            LocalizationStrings.CHAT_ERROR_CODE_TEXT,
            {ERROR_CODE = a1.segment.errorCode, ERROR_TEXT = assistantResponseFailed}
        )
    end

    local u41 = Foundation.Hooks.useTokens()
    local useMemo = React.useMemo
    local v4 = {u41, a1.markdownTextStyle}
    local v5 = useMemo(
        function() -- Line: 228; upvalues: getMarkdownRendererProps (upval), u41 (val), a1 (val)
            return getMarkdownRendererProps(u41, a1.markdownTextStyle)
        end,
        v4
    )

    if assistantResponseFailed == "" then
        return nil
    end

    if a1.segment.isError then
        return React.createElement(
            View,
            {
                tag = "row align-y-center gap-xsmall size-full-0 auto-y",
                testId = "ChatTurnBlock.ErrorMessage",
                LayoutOrder = a1.LayoutOrder,
            },
            {
                Icon = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 1,
                        testId = "ChatTurnBlock.ErrorMessage.Icon",
                        name = IconName.CircleX,
                        variant = IconVariant.Filled,
                        size = IconSize.Small,
                        style = u41.Color.System.Alert,
                    }
                ),
                Text = React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        tag = "fill text-body-medium text-wrap text-align-x-left content-emphasis",
                        Text = assistantResponseFailed,
                    }
                ),
            }
        )
    end

    return React.createElement(
        MarkdownViewer,
        {
            Markdown = assistantResponseFailed,
            WrapperProps = {
                tag = "size-full-0 auto-y text-body-medium content-emphasis",
                LayoutOrder = a1.LayoutOrder,
            },
            MarkdownRendererProps = v5,
            ParserProfile = if not FFlagBuildExperienceMarkdownCommonMarkProfile then nil else "CommonMark",
        }
    )
end

local function PlaytestCardSection(a1)
    -- Line: 282
    -- upvalues: useIsPlaceVersionLive (val), React (val), PlaytestCompletedCard (val)
    -- types: a1: table
    return React.createElement(
        PlaytestCompletedCard,
        {
            LayoutOrder = a1.LayoutOrder,
            onPlaytest = a1.onPlaytest,
            onPublish = a1.onPublish,
            isPublishDisabled = (useIsPlaceVersionLive(if a1.onPublish == nil then nil else a1.placeId, a1.publishedVersionNumber))
                or a1.isPublishDisabled == true,
            isPlaytestDisabled = a1.isPlaytestDisabled,
            isLoading = a1.isLoading,
        }
    )
end

local function DevProductProposalSection(a1)
    -- Line: 302
    -- upvalues: FFlagBuildCheckGamePermissions (val), React (val), ChatPermissionsContext (val), View (val)
    -- upvalues: AgentDevProductCard (val)
    -- types: a1: table
    local v1

    if not FFlagBuildCheckGamePermissions then
        v1 = false
    else
        local v2 = React.useContext(ChatPermissionsContext)
        v1 = false

        if v2 ~= nil then
            v1 = not v2.canEditOnBuild
        end
    end

    local devProductProposal = a1.devProductProposal
    local v3 = false

    if devProductProposal.isApproved ~= true then
        v3 = devProductProposal.isRejected ~= true
    end

    local createElement = React.createElement
    local v4 = {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = a1.LayoutOrder}
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {
        layoutOrder = 1,
        testId = "ChatTurnBlock.DevProductProposal",
        action = devProductProposal.action,
        name = devProductProposal.name,
        description = devProductProposal.description,
        priceInRobux = devProductProposal.priceInRobux,
        productId = devProductProposal.productId,
        imageAssetId = devProductProposal.imageAssetId,
        productType = devProductProposal.productType,
        itemKind = devProductProposal.itemKind,
        itemId = devProductProposal.itemId,
        cancelRenewals = devProductProposal.cancelRenewals,
    }
    local onApprove = a1.onApprove
        or function() -- Line: 322
        end
    v6.onApprove = onApprove
    local onReject = a1.onReject
        or function() -- Line: 323
        end
    v6.onReject = onReject
    v6.isActionDisabled = not v3
    v6.isReadOnly = v1
    v6.isPending = devProductProposal.isPending
    v6.hasError = devProductProposal.hasError
    v6.errorCause = devProductProposal.errorCause
    v6.canRetry = devProductProposal.canRetry
    v5.DevProduct = createElement_2(AgentDevProductCard, v6)

    return createElement(View, v4, v5)
end

local function renderClientToolSegment(a1, a2, a3)
    -- Line: 335
    -- upvalues: React (val), AnswersCardContainer (val), PlanProposalSection (val)
    -- upvalues: FFlagBuildExperienceManageDevProduct (val), DevProductProposalSection (val)
    -- types: a2: number
    if a1.answeredPrompts ~= nil then
        return React.createElement(
            AnswersCardContainer,
            {LayoutOrder = a2, prompts = a1.answeredPrompts}
        )
    end

    if a1.answerStackPrompt ~= nil then
        return nil
    end

    if a1.planProposal ~= nil then
        return React.createElement(
            PlanProposalSection,
            {
                LayoutOrder = a2,
                planProposal = a1.planProposal,
                onPlanAccepted = if not a1.isActive then nil else a3.onPlanAcceptedByToolCallId[a1.toolCallId],
            }
        )
    end

    if FFlagBuildExperienceManageDevProduct and a1.devProductProposal ~= nil then
        return React.createElement(
            DevProductProposalSection,
            {
                LayoutOrder = a2,
                devProductProposal = a1.devProductProposal,
                onApprove = if not a1.isActive then
                    nil
                else
                    a3.onDevProductApprovedByToolCallId[a1.toolCallId],
                onReject = if not a1.isActive then
                    nil
                else
                    a3.onDevProductRejectedByToolCallId[a1.toolCallId],
            }
        )
    end

    return nil
end

local function renderWorkSegment(a1, a2, a3, a4, a5, a6)
    -- Line: 384
    -- upvalues: React (val), AgentMessageSegment (val), FFlagBuildExperienceStepList (val), TurnStepListContainer (val)
    -- upvalues: TurnActivitySummary (val), renderClientToolSegment (val)
    -- types: a2: number, a6: table?
    if a1.kind == "agent_message" then
        return React.createElement(
            AgentMessageSegment,
            {LayoutOrder = a2, segment = a1, markdownTextStyle = a3}
        )
    end

    if a1.kind ~= "activity_summary" then
        if a1.kind == "client_tool" then
            return renderClientToolSegment(a1, a2, a5)
        end

        return nil
    end

    if not FFlagBuildExperienceStepList then
        return React.createElement(
            TurnActivitySummary,
            {LayoutOrder = a2, segment = a1, clockBinding = a4}
        )
    end

    local createElement_2 = React.createElement
    local v1 = {
        LayoutOrder = a2,
        segment = a1,
        startIndex = if a6 == nil then nil else a6.startIndex,
    }
    local isLastList = true

    if a6 ~= nil then
        isLastList = a6.isLastList
    end

    v1.isLastList = isLastList
    v1.onRowCount = if a6 == nil then nil else a6.onRowCount
    v1.openRows = if a6 == nil then nil else a6.openRows
    v1.autoOpenRowId = if a6 == nil then nil else a6.autoOpenRowId
    v1.loadingRowId = if a6 == nil then nil else a6.loadingRowId
    v1.onToggleRow = if a6 == nil then nil else a6.onToggleRow
    v1.onNewestSummary = if a6 == nil then nil else a6.onNewestSummary

    return createElement_2(TurnStepListContainer, v1)
end

local function renderStepCounters(a1) -- Line: 454; upvalues: React (val), TurnStepCounter (val); types: a1: table
    local v1 = {}

    for i, j in a1 do
        if j.kind == "activity_summary" then
            v1[j.key] = (React.createElement(
                TurnStepCounter,
                {segment = j}
            ))
        end
    end

    return React.createElement(React.Fragment, nil, v1)
end

local function renderNamedSteps(a1, a2)
    -- Line: 466
    -- upvalues: React (val), TurnNamedStep (val)
    -- types: a1: table, a2: function
    local v1 = {}

    for i, j in a1 do
        if j.kind == "activity_summary" then
            v1[j.key] = (React.createElement(
                TurnNamedStep,
                {segment = j, onNamedStep = a2}
            ))
        end
    end

    return React.createElement(React.Fragment, nil, v1)
end

local function useStepListState(a1, a2)
    -- Line: 480
    -- upvalues: React (val), useStepRows (val), useReactiveValue (val), u280 (val), stepSentences (val)
    -- types: a1: table, a2: boolean
    local v1, v2
    local v3, u6 = React.useState(nil)
    local isOpen = if v3 == nil then nil else if v3.wasDone ~= a2 then nil else v3.isOpen
    local v4 = {a2}
    local v5 = React.useCallback(
        function(a1) -- Line: 484; upvalues: u6 (val), a2 (val); types: a1: boolean
            u6({isOpen = a1, wasDone = a2})
        end,
        v4
    )
    local v6, u296 = React.useState(false)
    local v7, u29 = React.useState({})
    local v8, u34 = React.useState({})
    local v9, u39 = React.useState({})
    local v10, u44 = React.useState({})
    local v11 = React.useCallback(
        function(a1, a2) -- Line: 492; upvalues: u39 (val); types: a1: string, a2: boolean
            u39(function(a1_2) -- Line: 493; upvalues: a1 (val), a2 (val); types: a1_2: table
                local v1 = table.clone(a1_2)
                v1[a1] = a2

                return v1
            end)
        end,
        {}
    )
    local v12 = React.useCallback(
        function(a1, a2) -- Line: 499; upvalues: u44 (val); types: a1: string, a2: string?
            u44(function(a1_2) -- Line: 500; upvalues: a1 (val), a2 (val); types: a1_2: table
                if a1_2[a1] == a2 then
                    return a1_2
                end

                local v1 = table.clone(a1_2)

                if a2 ~= nil then
                    v1[a1] = a2
                    return v1
                end

                v1[a1] = nil

                return v1
            end)
        end,
        {}
    )
    local v13 = React.useCallback(
        function(a1, a2) -- Line: 513; upvalues: u29 (val); types: a1: string, a2: number
            u29(function(a1_2) -- Line: 514; upvalues: a1 (val), a2 (val); types: a1_2: table
                if a1_2[a1] == a2 then
                    return a1_2
                end

                local v1 = table.clone(a1_2)
                v1[a1] = a2

                return v1
            end)
        end,
        {}
    )
    local v14 = React.useCallback(
        function(a1, a2) -- Line: 524; upvalues: u34 (val); types: a1: string
            u34(function(a1_2) -- Line: 525; upvalues: a1 (val), a2 (val); types: a1_2: table
                local v1 = a1_2[a1]

                if v1 == a2 then
                    return a1_2
                end

                if v1 ~= nil
                    and a2 ~= nil
                    and v1.key == a2.key
                    and v1.title == a2.title
                    and v1.isRunning == a2.isRunning
                    and v1.isFailed == a2.isFailed then
                    return a1_2
                end

                local v2 = table.clone(a1_2)

                if a2 ~= nil then
                    v2[a1] = a2
                    return v2
                end

                v2[a1] = nil

                return v2
            end)
        end,
        {}
    )
    local v15 = useStepRows.getHeaderStretch(a1, v8)
    local headerSegment = v15.headerSegment
    local agentMessagesBeforeHeader = v15.agentMessagesBeforeHeader
    local otherStep = v15.otherStep
    local v16 = false
    local v17 = {}
    local key_3 = nil
    local v18 = nil
    local v19 = 0
    local v20 = nil
    local v21 = nil

    for i, j in a1, v20, v21 do
        if j.kind == "activity_summary" then
            v16 = v16 or j.summaryKind == "completed"
            v17[j.key] = v19
            v1 = v10[j.key]

            if v1 ~= nil then
                v18 = ("%*:%*"):format(j.key, v1)
            end

            v2 = v7[j.key] or 0

            if v2 > 0 then
                v19 = v19 + v2
                key_3 = j.key
            end
        end
    end

    local v22 = useReactiveValue(if headerSegment == nil then u280 else headerSegment.activityItems)
    local u103 = v16

    if not u103 then
        u103 = stepSentences.hasSteps(v22)
    end

    local v23 = {u103}
    React.useLayoutEffect(
        function() -- Line: 581; upvalues: u103 (val), u296 (val)
            if u103 then
                u296(true)
            end

            return nil
        end,
        v23
    )

    v21 = useReactiveValue(not (headerSegment == nil) and headerSegment.isLoading or false)
    local v24 = nil

    if headerSegment ~= nil and not a2 then
        v23 = useStepRows.getHeaderStep(headerSegment, v21, v8[headerSegment.key], otherStep)

        if v23 ~= nil then
            v24 = ("%*:%*"):format(v23.segmentKey, v23.key)
        end
    end

    if a2 then
        v18 = nil
    end

    v23 = not a2 and v6

    if isOpen ~= nil then
        v23 = isOpen
    end

    return {
        headerSegment = headerSegment,
        agentMessagesBeforeHeader = agentMessagesBeforeHeader,
        otherStep = otherStep,
        onNamedStep = v14,
        userChoice = isOpen,
        setUserChoice = v5,
        isExpanded = v23,
        onRowCount = v13,
        startIndexByKey = v17,
        lastListKey = key_3,
        openRows = v9,
        autoOpenRowId = v18,
        loadingRowId = v24,
        onToggleRow = v11,
        onNewestSummary = v12,
    }
end

local function buildWorkChildren(a1, a2, a3, a4)
    -- Line: 629
    -- upvalues: renderWorkSegment (val), React (val), ChatCardEmphasisPositionProvider (val)
    -- types: a1: table, a2: boolean, a3: table?, a4: table
    local clockBinding, localToolActions, markdownTextStyle, v1, v2
    local v3 = {}
    local v4 = 1
    local v5 = nil
    local v6 = nil
    local v7, v8, v9 = a2, a4, a3

    for i, j in a1, v5, v6 do
        if not v7 or j.kind == "client_tool" and j.isActive then
            markdownTextStyle = v8.markdownTextStyle
            clockBinding = v8.clockBinding
            localToolActions = v8.localToolActions

            if v9 == nil then
                v2 = nil
            else
                v2 = {startIndex = v9.startIndexByKey[j.key] or 0}
                v2.isLastList = j.key == v9.lastListKey
                v2.onRowCount = v9.onRowCount
                v2.openRows = v9.openRows
                v2.autoOpenRowId = v9.autoOpenRowId
                v2.loadingRowId = v9.loadingRowId
                v2.onToggleRow = v9.onToggleRow
                v2.onNewestSummary = v9.onNewestSummary
            end

            v1 = renderWorkSegment(j, v4, markdownTextStyle, clockBinding, localToolActions, v2)

            if v1 ~= nil then
                v1 = React.createElement(
                    ChatCardEmphasisPositionProvider,
                    {childOrder = v4},
                    v1
                )
                v3[j.key] = v1
                v4 = v4 + 1
            end
        end
    end

    return v3
end

local function renderWorkColumn(a1, a2)
    -- Line: 674
    -- upvalues: React (val), View (val)
    -- types: a1: table, a2: boolean
    return {
        Work = React.createElement(
            View,
            {
                testId = "ChatTurnBlock.TurnWork.Content",
                tag = {["col gap-xlarge size-full-0 auto-y"] = true, ["padding-top-small"] = a2},
            },
            a1
        ),
    }
end

local function TurnWorkSegment(a1)
    -- Line: 689
    -- upvalues: useReactiveValue (val), useLocalization (val), LocalizationStrings (val), React (val)
    -- upvalues: FFlagBuildExperienceChatAccordionScrollAnchor (val), ChatScrollAnchorContext (val), Foundation (val)
    -- upvalues: FFlagBuildExperienceStepList (val), useStepListState (val), u62 (val), TurnWorkTelemetryContext (val)
    -- upvalues: u75 (val), buildWorkChildren (val), View (val), StateLayerAffordance (val), Icon (val), IconName (val)
    -- upvalues: IconSize (val), Text (val), TurnWorkHeaderContainer (val), HeightReveal (val), renderWorkColumn (val)
    -- upvalues: renderNamedSteps (val), renderStepCounters (val)
    -- types: a1: table
    local CHAT_ONE_TASK_COMPLETED, v1, v2, v3
    local v4 = useReactiveValue(a1.segment.label or "")
    local workedDurationSeconds = a1.segment.workedDurationSeconds
    local v5 = if workedDurationSeconds == nil then
        nil
    else
        math.max(0, (math.floor(workedDurationSeconds + 0.5)))
    local v6 = a1.segment.actionCount or 0
    local v7 = {}

    if v5 == nil then
        if v5 ~= nil then
            CHAT_ONE_TASK_COMPLETED = {LocalizationStrings.CHAT_WORKED_MINUTES_SECONDS}
            CHAT_ONE_TASK_COMPLETED.MINUTES = math.floor(v5 / 60)
            CHAT_ONE_TASK_COMPLETED.REM_SECONDS = v5 % 60
        else
            CHAT_ONE_TASK_COMPLETED = if v6 == 1 then
                LocalizationStrings.CHAT_ONE_TASK_COMPLETED
            else
                if not (v6 > 1) then
                    nil
                else
                    {LocalizationStrings.CHAT_TASKS_COMPLETED, NUM_COMPLETED_TASKS = v6}
        end
    elseif v5 < 60 then
        CHAT_ONE_TASK_COMPLETED = {LocalizationStrings.CHAT_WORKED_SECONDS, SECONDS = v5}
    elseif v5 ~= nil then
        CHAT_ONE_TASK_COMPLETED = {LocalizationStrings.CHAT_WORKED_MINUTES_SECONDS}
        CHAT_ONE_TASK_COMPLETED.MINUTES = math.floor(v5 / 60)
        CHAT_ONE_TASK_COMPLETED.REM_SECONDS = v5 % 60
    else
        CHAT_ONE_TASK_COMPLETED = if v6 == 1 then
            LocalizationStrings.CHAT_ONE_TASK_COMPLETED
        else
            if not (v6 > 1) then
                nil
            else
                {LocalizationStrings.CHAT_TASKS_COMPLETED, NUM_COMPLETED_TASKS = v6}
    end

    v7.summary = CHAT_ONE_TASK_COMPLETED
    v7.turnActivity = LocalizationStrings.CHAT_TURN_ACTIVITY
    local v8 = useLocalization(v7)
    local turnActivity = if v5 ~= nil then
        v8.summary
    else
        if not (v6 > 0) then
            if v4 ~= LocalizationStrings.CHAT_TURN_ACTIVITY then v4 else v8.turnActivity
        else
            v8.summary
    v7 = useReactiveValue(a1.segment.segments)
    local v9, u75_2 = React.useState(false)
    local u83 = nil
    local u88 = nil

    if FFlagBuildExperienceChatAccordionScrollAnchor then
        u83 = React.useRef(nil)
        u88 = React.useContext(ChatScrollAnchorContext)
    end

    local v10 = Foundation.Hooks.useTokens()
    local v11 = if not FFlagBuildExperienceStepList then nil else useStepListState(v7, a1.isDone)
    local headerSegment = if v11 == nil then nil else v11.headerSegment
    local isDone = false

    if v11 ~= nil then
        isDone = false

        if headerSegment ~= nil then
            isDone = not v11.isExpanded and (a1.isDone or v11.userChoice ~= nil)
        end
    end

    local u117 = not isDone
    local isDone_2 = a1.isDone and not FFlagBuildExperienceStepList
    local v12 = not a1.isDone or v9 or FFlagBuildExperienceStepList
    local u137 = if not u62 then nil else React.useContext(TurnWorkTelemetryContext)
    local setUserChoice = if v11 == nil then nil else v11.setUserChoice
    local v13 = {
        u88,
        setUserChoice,
        if not FFlagBuildExperienceStepList then nil else u117,
        if not u62 then nil else u137,
    }
    local v14 = React.useCallback(
        function()
            -- Line: 750
            -- upvalues: FFlagBuildExperienceChatAccordionScrollAnchor (upval), u88 (ref), u83 (ref)
            -- upvalues: setUserChoice (val), u137 (val), u117 (val), u75_2 (val)
            if FFlagBuildExperienceChatAccordionScrollAnchor and u88 ~= nil and u83 ~= nil then
                u88(u83.current)
            end

            if setUserChoice == nil then
                u75_2(function(a1) -- Line: 764; types: a1: boolean
                    return not a1
                end)
                return
            end

            if u137 ~= nil then
                u137.recordHeaderToggle(not u117)
            end

            setUserChoice(not u117)
        end,
        v13
    )

    if u62 then
        local useEffect = React.useEffect
        v1 = {}
        local v15 = headerSegment ~= nil
        v1[1] = u137
        v1[2] = v15
        v1[3] = u117
        v1[4] = a1.isDone

        useEffect(
            function() -- Line: 779; upvalues: u137 (val), a1 (val), headerSegment (val), u117 (val)
                if u137 ~= nil and not a1.isDone then
                    local setHeaderExpanded = u137.setHeaderExpanded
                    local v1 = false

                    if headerSegment ~= nil then
                        v1 = u117
                    end

                    setHeaderExpanded(v1)
                end

                return nil
            end,
            v1
        )

        local u237 = false

        if headerSegment ~= nil then
            u237 = u117
        end

        v2 = {u137, u237}
        React.useEffect(
            function() -- Line: 793; upvalues: u137 (val), u237 (val)
                if u137 ~= nil and u237 then
                    u137.openHeaderSpan()
                    return function() -- Line: 798; upvalues: u137 (upval)
                        u137.closeHeaderSpan()
                    end
                end

                return nil
            end,
            v2
        )
    end

    local v16 = {}

    if not u75 and v12 then
        v16 = buildWorkChildren(v7, isDone, v11, a1)
    end

    v13 = if not u75 then nil else buildWorkChildren(v7, false, v11, a1)
    v1 = if not u75 then nil else buildWorkChildren(v7, true, v11, a1)
    v2 = if not u75 then false else next(v1) ~= nil
    local createElement = React.createElement
    local v17 = {testId = "ChatTurnBlock.TurnWork", LayoutOrder = a1.LayoutOrder}
    local v18 = {["col size-full-0 auto-y"] = true}
    local v19 = FFlagBuildExperienceStepList and not u75
    v18["gap-small"] = v19
    v18["gap-medium"] = not FFlagBuildExperienceStepList
    v17.tag = v18
    v18 = {}

    if not isDone_2 then
        v19 = nil
    else
        local createElement_2 = React.createElement
        v3 = {
            LayoutOrder = 1,
            tag = "row align-y-center gap-xsmall size-full-0 auto-y padding-y-xxsmall",
            testId = "ChatTurnBlock.TurnWork.Summary",
            ref = u83,
            onActivated = v14,
            stateLayer = {affordance = StateLayerAffordance.None},
        }
        local v20 = {}
        local createElement_3 = React.createElement
        local v21 = {LayoutOrder = 1}
        local ChevronLargeDown = if not v9 then
            IconName.ChevronLargeRight
        else
            IconName.ChevronLargeDown
        v21.name = ChevronLargeDown
        v21.size = IconSize.XSmall
        v21.style = v10.Color.Content.Muted
        v20.Chevron = createElement_3(Icon, v21)
        v20.Label = React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "fill text-body-medium text-wrap text-align-x-left content-muted",
                Text = turnActivity,
            }
        )
        v19 = createElement_2(View, v3, v20)
    end

    v18.Summary = v19
    v18.Header = if headerSegment == nil then
        nil
    else
        React.createElement(
            TurnWorkHeaderContainer,
            {
                LayoutOrder = 1,
                segment = headerSegment,
                isDone = a1.isDone,
                doneText = turnActivity,
                agentMessageCount = if v11 == nil then 0 else v11.agentMessagesBeforeHeader,
                otherStep = if v11 == nil then nil else v11.otherStep,
                isExpanded = u117,
                onActivated = v14,
                summaryRef = u83,
                clockBinding = a1.clockBinding,
            }
        )
    v18.AnimatedWork = if not u75 then
        nil
    else
        React.createElement(
            HeightReveal,
            {
                testId = "ChatTurnBlock.TurnWork.Reveal",
                LayoutOrder = if headerSegment == nil then 1 else 2,
                isOpen = not isDone,
                isHeldOpen = v2,
            },
            (renderWorkColumn(if not isDone then v13 else if not v2 then v13 else v1, headerSegment ~= nil))
        )

    if u75 or not v12 then
        v19 = nil
    else
        local createElement_7

        if not isDone then
            createElement_7 = React.createElement
            v3 = {
                testId = "ChatTurnBlock.TurnWork.Content",
                LayoutOrder = if isDone_2 then 2 else if headerSegment == nil then 1 else 2,
            }
            v3.tag = {
                ["col gap-xlarge size-full-0 auto-y padding-left-large"] = isDone_2,
                ["col gap-xlarge size-full-0 auto-y"] = not isDone_2,
            }
            v19 = createElement_7(View, v3, v16)
        elseif next(v16) == nil then
            v19 = nil
        else
            createElement_7 = React.createElement
            v3 = {
                testId = "ChatTurnBlock.TurnWork.Content",
                LayoutOrder = if isDone_2 then 2 else if headerSegment == nil then 1 else 2,
            }
            v3.tag = {
                ["col gap-xlarge size-full-0 auto-y padding-left-large"] = isDone_2,
                ["col gap-xlarge size-full-0 auto-y"] = not isDone_2,
            }
            v19 = createElement_7(View, v3, v16)
        end
    end

    v18.Work = v19
    v18.NamedSteps = if not FFlagBuildExperienceStepList then
        nil
    else
        if v11 == nil then
            nil
        else
            if a1.isDone then nil else renderNamedSteps(v7, v11.onNamedStep)
    v18.StepCounters = if u137 == nil then nil else renderStepCounters(v7)

    return (createElement(View, v17, v18))
end

return React.memo(function(a1)
    -- Line: 902
    -- upvalues: React (val), turnProjection (val), reportTurnActivityGap (val), useReactiveValue (val), u279 (val)
    -- upvalues: FFlagBuildAgentAdCampaignCard (val), useAgentAdCampaignTurnCards (val), u281 (val), Foundation (val)
    -- upvalues: FFlagBuildCheckGamePermissions (val), ChatPermissionsContext (val), sendBuildExperienceEvent (val)
    -- upvalues: u62 (val), useTurnWorkTelemetry (val), renderWorkSegment (val), TurnWorkSegment (val)
    -- upvalues: FFlagBuildExperiencePlaytestCardPublishCta (val), PlaytestCardSection (val)
    -- upvalues: PlaytestCompletedCard (val), FFlagBuildAgentAdCampaignRefreshEligibility (val)
    -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (val), AdCampaignIsActiveCard (val), AdUpsellCard (val)
    -- upvalues: ChatCardEmphasisPositionProvider (val), View (val), AgentTurnFeedback (val)
    -- upvalues: TurnWorkTelemetryContext (val)
    -- types: a1: table
    local createElement_9, state, u762, v1, v2, v3, v4, v5, v6
    local turn = a1.turn
    local turnState = turn.turnState
    local turnKey = turn.turnKey
    local startSequenceId = turn.startSequenceId
    local endSequenceId = turn.endSequenceId
    local optimisticLocalTools = turn.optimisticLocalTools
    local setupErrorText = turn.setupErrorText
    local universeId = turn.universeId
    local sessionId = turn.sessionId
    local isDone = turn.isDone
    local isLatestPublishTurn = turn.isLatestPublishTurn
    local v7 = {
        turnState,
        turnKey,
        startSequenceId,
        endSequenceId,
        optimisticLocalTools,
        setupErrorText,
        universeId,
        sessionId,
        isLatestPublishTurn,
    }
    local u25 = React.useMemo(
        function()
            -- Line: 917
            -- upvalues: turnState (val), turnProjection (upval), turnKey (val), universeId (val), sessionId (val)
            -- upvalues: startSequenceId (val), endSequenceId (val), optimisticLocalTools (val)
            -- upvalues: isLatestPublishTurn (val), setupErrorText (val)
            if turnState ~= nil then
                return turnProjection.projectActiveTurnSegments(
                    turnState,
                    {
                        turnKey = turnKey,
                        universeId = universeId,
                        sessionId = sessionId,
                        startSequenceId = startSequenceId,
                        endSequenceId = endSequenceId,
                        optimisticLocalTools = optimisticLocalTools,
                        showPlaytestCta = isLatestPublishTurn,
                    }
                )
            end

            if setupErrorText ~= nil then
                return turnProjection.projectSetupErrorSegments(
                    setupErrorText,
                    {turnKey = turnKey}
                )
            end

            return turnProjection.projectLoadingTurnSegments({turnKey = turnKey})
        end,
        v7
    )
    local u29 = React.useRef(nil)
    local v8 = {isDone, u25, universeId}

    React.useEffect(
        function() -- Line: 948; upvalues: isDone (val), u29 (val), reportTurnActivityGap (upval), universeId (val)
            if isDone then
                u29.current = nil
                return
            end

            local v1 = os.clock()
            local v2 = u29.current == nil
            local v3 = if u29.current == nil then 0 else (v1 - u29.current) * 1000

            reportTurnActivityGap.log(v3, v2, universeId)

            u29.current = v1
        end,
        v8
    )

    local u578 = useReactiveValue(turn.turnFeedbackIds or u279)
    local v9 = if not FFlagBuildAgentAdCampaignCard then
        {}
    else
        useAgentAdCampaignTurnCards({
            segments = u25,
            sessionId = sessionId,
            universeId = universeId,
            isPageVisible = a1.isPageVisible,
            scrollingFrameRef = a1.scrollingFrameRef,
            getCardState = a1.getAgentAdCampaignCardState,
            isCreateDisabled = a1.isAgentAdCampaignCreateDisabled,
            onOfferSelected = a1.onAgentAdCampaignOfferSelected,
        })
    local localToolActions = a1.localToolActions or u281
    local Emphasis = Foundation.Hooks.useTokens().Color.Content.Emphasis
    local v10 = if turnState == nil then nil else turnProjection.getFinalAssistantMessageText(turnState)
    local v11 = if not FFlagBuildCheckGamePermissions then
        nil
    else
        React.useContext(ChatPermissionsContext)
    local v12 = false

    if v11 ~= nil then
        v12 = not v11.canEdit
    end

    local v13 = false

    if v11 ~= nil then
        v13 = not v11.canPublish
    end

    local onPlaytest = a1.onPlaytest
    local v14 = {onPlaytest, u578}
    local v15 = React.useCallback(
        function() -- Line: 988; upvalues: sendBuildExperienceEvent (upval), u578 (val), onPlaytest (val)
            sendBuildExperienceEvent(
                "PLAYTEST_CLICK",
                {
                    universeId = u578.universeId,
                    placeId = u578.placeId,
                    conversationId = u578.sessionId,
                    messageId = u578.sequenceId,
                },
                {context = "chat_widget"}
            )

            if onPlaytest ~= nil then
                onPlaytest()
            end
        end,
        v14
    )
    local u112 = React.useRef(false)
    local v16 = {u25, onPlaytest, u578}

    React.useEffect(
        function()
            -- Line: 1001
            -- upvalues: u112 (val), onPlaytest (val), u25 (val), sendBuildExperienceEvent (upval), u578 (val)
            if not u112.current and onPlaytest ~= nil then
                local v1 = false

                for i, j in u25 do
                    if j.kind == "playtest_cta" then
                        v1 = true
                        break
                    end
                end

                if not v1 then
                    return
                end

                u112.current = true
                sendBuildExperienceEvent(
                    "PLAYTEST_IMPRESSION",
                    {
                        universeId = u578.universeId,
                        placeId = u578.placeId,
                        conversationId = u578.sessionId,
                        messageId = u578.sequenceId,
                    }
                )
            end
        end,
        v16
    )

    v14 = nil

    if u62 and turnState ~= nil then
        if turnState.status == "failed" or turnState.stopReason == "error" then
            v14 = "failed"
        elseif turnState.status == "cancelled" or turnState.stopReason == "cancelled" then
            v14 = "stopped"
        end
    end

    if not u62 then
        u762 = nil
    else
        v1 = false

        if turnState ~= nil then
            v1 = not isDone
        end

        u762 = useTurnWorkTelemetry(
            isDone,
            v1,
            {
                universeId = u578.universeId,
                placeId = u578.placeId,
                conversationId = u578.sessionId,
                messageId = u578.sequenceId,
                turnId = u578.turnId,
            },
            v14
        )
    end

    if u62 then
        local u202 = false

        for i, j in u25 do
            if j.kind == "turn_work" then
                u202 = true
            end
        end

        v2 = {u762, u202}
        React.useLayoutEffect(
            function() -- Line: 1053; upvalues: u762 (val), u202 (ref)
                if u762 ~= nil and not u202 then
                    u762.setHeaderExpanded(false)
                end

                return nil
            end,
            v2
        )
    end

    v16 = {}
    v1 = 1
    v2 = nil
    local v17 = nil

    for k, n in u25, v2, v17 do
        v3 = nil

        if n.kind == "agent_message"
            or n.kind == "activity_summary"
            or n.kind == "client_tool" then
            v3 = renderWorkSegment(n, v1, Emphasis, a1.clockBinding, localToolActions)
        elseif n.kind == "turn_work" then
            v3 = React.createElement(
                TurnWorkSegment,
                {
                    LayoutOrder = v1,
                    segment = n,
                    isDone = isDone,
                    markdownTextStyle = Emphasis,
                    clockBinding = a1.clockBinding,
                    localToolActions = localToolActions,
                }
            )
        elseif n.kind ~= "playtest_cta" or onPlaytest == nil then
            if n.kind == "agent_ad_campaign_card" and FFlagBuildAgentAdCampaignCard then
                v4 = v9[n.toolCallId]
                state = v4.state
                v5 = state

                if FFlagBuildAgentAdCampaignRefreshEligibility and v5 ~= nil and v5.campaignId == nil then
                    v5 = nil
                end

                if v5 ~= nil then
                    if not FFlagBuildExperienceAdsAndRobuxTelemetry then
                        u334 = nil
                    else
                        local u334 = {context = "agent_card"}
                        u334.isInExperience = if game.GameId ~= 0 then "true" else "false"
                        u334.toolCallId = n.toolCallId
                        u334.state = v5.variant or "active"
                    end

                    v3 = React.createElement(
                        AdCampaignIsActiveCard,
                        {
                            LayoutOrder = v1,
                            variant = v5.variant,
                            campaignStartDate = v5.campaignStartDate,
                            campaignEndDate = v5.campaignEndDate,
                            isDisabled = a1.onAgentAdCampaignActive == nil,
                            onActivated = function()
                                -- Line: 1122
                                -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (upval), u334 (val)
                                -- upvalues: sendBuildExperienceEvent (upval), universeId (val), sessionId (val)
                                -- upvalues: a1 (val)
                                if FFlagBuildExperienceAdsAndRobuxTelemetry and u334 ~= nil then
                                    sendBuildExperienceEvent(
                                        "AD_CAMPAIGN_VIEW_CLICK",
                                        {universeId = universeId, conversationId = sessionId},
                                        u334
                                    )
                                end

                                if a1.onAgentAdCampaignActive ~= nil then
                                    a1.onAgentAdCampaignActive()
                                end
                            end,
                        }
                    )
                elseif n.offers ~= nil and not v4.isPending then
                    createElement_9 = React.createElement
                    v6 = {LayoutOrder = v1, freePromotionsRemaining = n.availableCreditsSnapshot}
                    v6.isCreatePending = if not FFlagBuildAgentAdCampaignRefreshEligibility then
                        nil
                    else
                        if state == nil then nil else state.eligibilityStatus == "loading"
                    v6.eligibilityError = if not FFlagBuildAgentAdCampaignRefreshEligibility then
                        nil
                    else
                        if state == nil then
                            nil
                        else
                            if state.eligibilityStatus == "loading" then
                                nil
                            else
                                state.eligibilityStatus
                    v6.fundingType = v4.fundingType
                    v6.containerRef = v4.cardRef
                    v6.isCreateDisabled = v4.isCreateDisabled
                    v6.onCreate = v4.onCreate
                    v3 = createElement_9(AdUpsellCard, v6)
                end
            end
        else
            v3 = if not FFlagBuildExperiencePlaytestCardPublishCta then
                React.createElement(
                    PlaytestCompletedCard,
                    {
                        LayoutOrder = v1,
                        onPlaytest = v15,
                        isLoading = a1.isPlaytestLoading,
                        isPlaytestDisabled = v12,
                    }
                )
            else
                React.createElement(
                    PlaytestCardSection,
                    {
                        LayoutOrder = v1,
                        onPlaytest = v15,
                        onPublish = a1.onPublish,
                        isLoading = a1.isPlaytestLoading,
                        isPlaytestDisabled = v12,
                        isPublishDisabled = v13,
                        placeId = u578.placeId,
                        publishedVersionNumber = u578.publishedVersionNumber,
                    }
                )
        end

        if v3 ~= nil then
            v3 = React.createElement(
                ChatCardEmphasisPositionProvider,
                {messageOrder = a1.LayoutOrder or 0, segmentOrder = v1},
                v3
            )
            v16[n.key] = v3
            v1 = v1 + 1
        end
    end

    local v18 = React.createElement(
        View,
        {tag = "row gap-small size-full-0 auto-y", LayoutOrder = a1.LayoutOrder},
        {
            Message = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "col gap-xsmall size-full-0 auto-y",
                    testId = "ChatTurnBlock.Message",
                },
                {
                    Content = React.createElement(
                        View,
                        {
                            LayoutOrder = 1,
                            tag = "col gap-xlarge size-full-0 auto-y",
                            testId = "ChatTurnBlock.Message.Content",
                        },
                        v16
                    ),
                    Feedback = if not isDone then
                        nil
                    else
                        React.createElement(
                            AgentTurnFeedback,
                            {
                                LayoutOrder = 2,
                                testId = "ChatTurnBlock.UserFeedback",
                                messageText = v10,
                                turnFeedbackIds = u578,
                            }
                        ),
                }
            ),
        }
    )

    if u762 ~= nil and turnState ~= nil then
        return React.createElement(
            TurnWorkTelemetryContext.Provider,
            {value = u762},
            v18
        )
    end

    return v18
end)