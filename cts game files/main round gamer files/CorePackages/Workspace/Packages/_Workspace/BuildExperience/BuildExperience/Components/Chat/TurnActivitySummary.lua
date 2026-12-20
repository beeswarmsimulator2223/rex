-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.TurnActivitySummary
-- Decompile time: 18.43 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local ChatScrollAnchorContext = require(BuildExperience.Chat.ChatScrollAnchorContext)

require(BuildExperience.Chat.chatTypes)

local chatConstants = require(BuildExperience.Chat.chatConstants)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local activityLabelHelpers = require(script.Parent.activityLabelHelpers)
local FFlagBuildExperienceChatAccordionScrollAnchor = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)
local FFlagBuildExperiencePromptStallMessage = require(BuildExperience.Flags.FFlagBuildExperiencePromptStallMessage)
local localizeActivityLabel = activityLabelHelpers.localizeActivityLabel
local useReactiveValue = activityLabelHelpers.useReactiveValue
local useStallState = activityLabelHelpers.useStallState
local Icon = Foundation.Icon
local ScrollView = Foundation.ScrollView
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local u62 = {}

local function createThinkingGradient(a1, a2)
    -- Line: 51
    -- upvalues: React (val), chatConstants (val)
    -- types: a2: boolean
    return React.createElement(
        "UIGradient",
        {
            Enabled = a2,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.55),
                NumberSequenceKeypoint.new(0.5, 0),
                (NumberSequenceKeypoint.new(1, 0.55)),
            }),
            Offset = a1:map(function(a1) -- Line: 59; upvalues: chatConstants (upval); types: a1: number
                return Vector2.new(a1 * chatConstants.THINKING_GRADIENT_ANIMATION_SPEED % chatConstants.THINKING_GRADIENT_OFFSET - chatConstants.THINKING_GRADIENT_OFFSET / 2, 0)
            end),
        }
    )
end

local function createActivityText(a1, a2)
    -- Line: 69
    -- upvalues: React (val), Text (val)
    -- types: a1: string, a2: number
    return React.createElement(
        Text,
        {
            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted",
            LayoutOrder = a2,
            Text = a1,
        }
    )
end

local function createActivitySummaryActionText(a1, a2, a3, a4)
    -- Line: 77
    -- upvalues: React (val), Text (val), createThinkingGradient (val)
    -- types: a2: number, a4: boolean
    return React.createElement(
        Text,
        {
            tag = "size-full-0 auto-y text-body-medium text-no-wrap text-align-x-left text-truncate-end content-muted",
            LayoutOrder = a2,
            Text = a1,
            Size = UDim2.new(1, 0, 0, 0),
        },
        {ThinkingGradient = createThinkingGradient(a3, a4)}
    )
end

local function getActivitySummaryActionText(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 93
    -- upvalues: FFlagBuildExperiencePromptStallMessage (val), chatConstants (val), LocalizationStrings (val)
    -- types: a1: string, a2: boolean, a3: string, a4: string, a6: table, a9: string?
    if not a2 then
        return a1
    end

    return a5:map(function(a1)
        -- Line: 108
        -- upvalues: a6 (val), a3 (val), FFlagBuildExperiencePromptStallMessage (upval), a8 (val), a9 (val)
        -- upvalues: chatConstants (upval), a7 (val), LocalizationStrings (upval), a4 (val)
        -- types: a1: number
        local v1

        if not a6.isThinking then
            return a3
        end

        if a6.startedAt == nil then
            a6.startedAt = a1
        end

        local v2 = math.max(0, a1 - a6.startedAt)

        if FFlagBuildExperiencePromptStallMessage and a8 ~= nil and a9 ~= nil then
            local v3 = a8.lastProgressAt or a1
            a8.lastProgressAt = v3
            v1 = a1 - v3

            if chatConstants.PROMPT_STALL_SECONDS <= v1 then
                return a9
            end
        end

        local ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS = chatConstants.ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS
        v1 = a3

        if chatConstants.ASSISTANT_THINKING_DURATION_SUFFIX_DELAY_SECONDS <= v2 then
            v1 = a7:Format(
                LocalizationStrings.CHAT_THINKING_SECONDS,
                {SECONDS = math.max(0, (math.floor(v2)))}
            )
        end

        if math.floor(v2 / ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS) % 2 == 0 then
            return v1
        end

        return a4
    end)
end

return function(a1)
    -- Line: 136
    -- upvalues: useLocalization (val), LocalizationStrings (val), FFlagBuildExperiencePromptStallMessage (val)
    -- upvalues: React (val), LocalizationRoactContext (val), useReactiveValue (val), u62 (val)
    -- upvalues: localizeActivityLabel (val), createActivityText (val)
    -- upvalues: FFlagBuildExperienceChatAccordionScrollAnchor (val), ChatScrollAnchorContext (val), Foundation (val)
    -- upvalues: chatConstants (val), useStallState (val), View (val), createActivitySummaryActionText (val), Text (val)
    -- upvalues: StateLayerAffordance (val), Icon (val), IconName (val), IconSize (val), ScrollView (val)
    -- types: a1: table
    local v1, v2, v3
    local segment = a1.segment
    local actionCount = segment.actionCount
    local v4 = {
        assigningTasks = LocalizationStrings.CHAT_ASSIGNING_TASKS,
        assistantLoading = LocalizationStrings.CHAT_ASSISTANT_LOADING,
        assistantStillWorking = LocalizationStrings.CHAT_ASSISTANT_STILL_WORKING,
    }
    v4.assistantTakingLonger = if not FFlagBuildExperiencePromptStallMessage then
        nil
    else
        LocalizationStrings.CHAT_ASSISTANT_TAKING_LONGER
    v4.questionComposerAnswer = LocalizationStrings.CHAT_QUESTION_COMPOSER_ANSWER
    v4.questionMultiple = LocalizationStrings.CHAT_QUESTION_MULTIPLE
    v4.questionSingle = LocalizationStrings.CHAT_QUESTION_SINGLE
    v4.taskCount = if actionCount == nil or not (actionCount > 1) then
        nil
    else
        {LocalizationStrings.CHAT_TASKS_COMPLETED, NUM_COMPLETED_TASKS = actionCount}
    v4.tool = LocalizationStrings.CHAT_TOOL
    local u37 = useLocalization(v4)
    local u41 = React.useContext(LocalizationRoactContext)
    local v5 = useReactiveValue(segment.label or "")
    local v6 = useReactiveValue(segment.activityItems or u62)
    local assistantLoading = u37.assistantLoading
    local assistantStillWorking = u37.assistantStillWorking
    local u62_2 = {}
    u62_2[LocalizationStrings.CHAT_ASSIGNING_TASKS] = u37.assigningTasks
    u62_2[LocalizationStrings.CHAT_ASSISTANT_LOADING] = assistantLoading
    u62_2[LocalizationStrings.CHAT_QUESTION_COMPOSER_ANSWER] = u37.questionComposerAnswer
    u62_2[LocalizationStrings.CHAT_QUESTION_MULTIPLE] = u37.questionMultiple
    u62_2[LocalizationStrings.CHAT_QUESTION_SINGLE] = u37.questionSingle
    local taskCount = if actionCount == nil then
        localizeActivityLabel(v5, segment.summaryToolActivity, u62_2, u37.tool, u41)
    else
        if not (actionCount > 1) then
            localizeActivityLabel(v5, segment.summaryToolActivity, u62_2, u37.tool, u41)
        else
            if segment.summaryToolActivity ~= nil then
                localizeActivityLabel(v5, segment.summaryToolActivity, u62_2, u37.tool, u41)
            else
                u37.taskCount
    local v7 = useReactiveValue(segment.isLoading or false)
    local v8, u112 = React.useState(false)
    local v9, u117 = React.useBinding(0)
    local u121 = React.useRef(nil)
    local u129 = nil
    local u134 = nil

    if FFlagBuildExperienceChatAccordionScrollAnchor then
        u129 = React.useRef(nil)
        u134 = React.useContext(ChatScrollAnchorContext)
    end

    local v10 = React.useRef({isThinking = false})
    local v11 = Foundation.Hooks.useTokens()
    local v12 = v5 == chatConstants.ASSISTANT_LOADING_TEXT
    local current = v10.current

    if current.isThinking ~= v12 then
        current.isThinking = v12
        current.startedAt = nil
    end

    local u170 = if not FFlagBuildExperiencePromptStallMessage then
        nil
    else
        useStallState(segment, v5, #v6)
    local v13 = {u134}
    local v14 = React.useCallback(
        function()
            -- Line: 225
            -- upvalues: FFlagBuildExperienceChatAccordionScrollAnchor (upval), u134 (ref), u129 (ref), u112 (val)
            if FFlagBuildExperienceChatAccordionScrollAnchor and u134 ~= nil and u129 ~= nil then
                u134(u129.current)
            end

            u112(function(a1) -- Line: 229; types: a1: boolean
                return not a1
            end)
        end,
        v13
    )
    local u197 = React.useCallback(
        function(a1) -- Line: 234; upvalues: u121 (val); types: a1: userdata?
            if a1 == nil then
                return
            end

            task.defer(function() -- Line: 239; upvalues: u121 (upval), a1 (val)
                if u121.current ~= a1 then
                    return
                end

                a1.CanvasPosition = Vector2.new(0, (math.max(0, a1.AbsoluteCanvasSize.Y - a1.AbsoluteWindowSize.Y)))
            end)
        end,
        {}
    )
    local v15 = {u197}
    v13 = React.useCallback(
        function(a1) -- Line: 250; upvalues: u121 (val), u197 (val); types: a1: userdata?
            u121.current = a1

            if a1 then
                u197(a1)
            end
        end,
        v15
    )
    local v16 = {u117, u197}
    local v17 = React.useCallback(
        function(a1) -- Line: 257; upvalues: u117 (val), u197 (val); types: a1: userdata
            u117(a1.AbsoluteCanvasSize.Y)
            u197(a1)
        end,
        v16
    )
    local v18 = {u197}
    v15 = React.useCallback(
        function(a1) -- Line: 262; upvalues: u197 (val); types: a1: userdata
            u197(a1)
        end,
        v18
    )
    local v19 = {u197, v6}

    React.useEffect(
        function() -- Line: 266; upvalues: u197 (val), u121 (val)
            u197(u121.current)
            return function() -- Line: 268
            end
        end,
        v19
    )

    v16 = {}
    v18 = 0
    local v20 = nil

    for i, j in v6, nil, v20 do
        v1 = (function(a1, a2)
            -- Line: 185
            -- upvalues: localizeActivityLabel (upval), LocalizationStrings (upval), u62_2 (val), u37 (val), u41 (val)
            -- upvalues: createActivityText (upval)
            -- types: a2: number
            if a1.kind ~= "tool_call" then
                return nil
            end

            return createActivityText(localizeActivityLabel(LocalizationStrings.CHAT_TOOL, a1, u62_2, u37.tool, u41), a2)
        end)(j, i)

        if v1 ~= nil then
            v16[("Tool%*"):format(i)] = v1
            v18 = v18 + 1
        end
    end

    v19 = next(v16) ~= nil
    local v21 = v18 > 1

    if not v7 then
        v20 = React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "fill text-body-medium text-wrap text-align-x-left content-muted",
                Text = taskCount,
            }
        )
    else
        local createElement = React.createElement
        v1 = {}
        local clockBinding = a1.clockBinding
        local assistantTakingLonger = if not FFlagBuildExperiencePromptStallMessage then
            nil
        else
            if segment.isWaitingForLocalTool == true then nil else u37.assistantTakingLonger
        local clockBinding_2 = a1.clockBinding
        v2 = segment.isWaitingForLocalTool ~= true
        v1.CurrentAction = createActivitySummaryActionText(
            if v12 then
                clockBinding:map(function(a1)
                    -- Line: 108
                    -- upvalues: current (val), assistantLoading (val), FFlagBuildExperiencePromptStallMessage (upval)
                    -- upvalues: u170 (val), assistantTakingLonger (val), chatConstants (upval), u41 (val)
                    -- upvalues: LocalizationStrings (upval), assistantStillWorking (val)
                    -- types: a1: number
                    local v1

                    if not current.isThinking then
                        return assistantLoading
                    end

                    if current.startedAt == nil then
                        current.startedAt = a1
                    end

                    local v2 = math.max(0, a1 - current.startedAt)

                    if FFlagBuildExperiencePromptStallMessage
                        and u170 ~= nil
                        and assistantTakingLonger ~= nil then
                        local v3 = u170.lastProgressAt or a1
                        u170.lastProgressAt = v3
                        v1 = a1 - v3

                        if chatConstants.PROMPT_STALL_SECONDS <= v1 then
                            return assistantTakingLonger
                        end
                    end

                    local ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS = chatConstants.ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS
                    v1 = assistantLoading

                    if chatConstants.ASSISTANT_THINKING_DURATION_SUFFIX_DELAY_SECONDS <= v2 then
                        v1 = u41:Format(
                            LocalizationStrings.CHAT_THINKING_SECONDS,
                            {SECONDS = math.max(0, (math.floor(v2)))}
                        )
                    end

                    if math.floor(v2 / ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS) % 2 == 0 then
                        return v1
                    end

                    return assistantStillWorking
                end)
            else
                taskCount,
            1,
            clockBinding_2,
            v2
        )
        v20 = createElement(
            View,
            {LayoutOrder = 2, tag = "col fill gap-xxsmall auto-y"},
            v1
        )
    end

    local createElement_3 = React.createElement
    v1 = {tag = "col gap-xsmall size-full-0 auto-y", testId = "TurnActivitySummary"}
    v1.LayoutOrder = a1.LayoutOrder
    local v22 = {}
    local createElement_4 = React.createElement
    local v23 = {
        LayoutOrder = 1,
        tag = "row align-y-center gap-xsmall size-full-0 auto-y padding-y-xxsmall",
        testId = "TurnActivitySummary.Summary",
        ref = u129,
    }
    v23.onActivated = if not v21 then nil else v14
    v23.stateLayer = {affordance = StateLayerAffordance.None}
    v2 = {}

    if not v21 then
        v3 = nil
    else
        local createElement_5 = React.createElement
        local v24 = {LayoutOrder = 1, testId = "TurnActivitySummary.Chevron"}
        local ChevronLargeDown = if not v8 then
            IconName.ChevronLargeRight
        else
            IconName.ChevronLargeDown
        v24.name = ChevronLargeDown
        v24.size = IconSize.XSmall
        v24.style = v11.Color.Content.Muted
        v3 = createElement_5(Icon, v24)
    end

    v2.Chevron = v3
    v2.Label = v20
    v22.ActivitySummary = createElement_4(View, v23, v2)
    v22.ActivityHistory = if not v8 or not v19 or not v21 then
        nil
    else
        React.createElement(
            ScrollView,
            {
                LayoutOrder = 2,
                tag = "size-full-0 clip",
                testId = "TurnActivitySummary.ActivityHistory",
                Size = v9:map(function(a1) -- Line: 342; types: a1: number
                    return UDim2.new(1, 0, 0, (math.clamp(a1, 24, 220)))
                end),
                scrollingFrameRef = v13,
                onAbsoluteCanvasSizeChanged = v17,
                onAbsoluteWindowSizeChanged = v15,
                scroll = {
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    CanvasSize = UDim2.new(1, 0, 0, 0),
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                },
            },
            {
                ActivityColumn = React.createElement(
                    View,
                    {tag = "col gap-xsmall size-full-0 auto-y padding-left-large"},
                    v16
                ),
            }
        )

    return (createElement_3(View, v1, v22))
end