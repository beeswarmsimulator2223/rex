-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.useTurnWorkHeaderViewModel
-- Decompile time: 6.18 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local chatConstants = require(BuildExperience.Chat.chatConstants)

require(BuildExperience.Chat.chatTypes)

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperiencePromptStallMessage = require(BuildExperience.Flags.FFlagBuildExperiencePromptStallMessage)
local activityLabelHelpers = require(script.Parent.activityLabelHelpers)
local useActivitySummaryLabel = (require(script.Parent.useActivitySummaryLabel)).useActivitySummaryLabel
local useStallState = activityLabelHelpers.useStallState

local function formatTitleForDuration(a1, a2, a3)
    -- Line: 41
    -- upvalues: LocalizationStrings (val)
    -- types: a2: string, a3: number
    if a3 < 60 then
        return a1:Format(
            LocalizationStrings.CHAT_STEP_FOR_SECONDS,
            {TITLE = a2, SECONDS = tostring(a3)}
        )
    end

    return a1:Format(
        LocalizationStrings.CHAT_STEP_FOR_MINUTES_SECONDS,
        {
            TITLE = a2,
            MINUTES = tostring((math.floor(a3 / 60))),
            REM_SECONDS = tostring(a3 % 60),
        }
    )
end

return function(a1)
    -- Line: 61
    -- upvalues: useActivitySummaryLabel (val), FFlagBuildExperiencePromptStallMessage (val), useStallState (val)
    -- upvalues: React (val), chatConstants (val), formatTitleForDuration (val)
    -- types: a1: table
    local segment = a1.segment
    local v1 = useActivitySummaryLabel(segment, a1.otherStep)
    local localizationContext = v1.localizationContext
    local label = v1.label
    local doneText = a1.doneText
    local u11 = segment.isWaitingForLocalTool == true
    local u21 = if not FFlagBuildExperiencePromptStallMessage then
        nil
    else
        useStallState(segment, v1.labelSource, #v1.activityItems)
    local clockBinding = a1.clockBinding
    local u28 = React.useRef(nil)
    local v2 = React.useRef({})
    local stepId = if v1.stepId == nil then
        ("%*:%*"):format(a1.agentMessageCount, v1.labelSource)
    else
        v1.stepId

    if v1.stepId == nil then
        table.clear(v2.current)
    end

    if u28.current == nil or u28.current.id ~= stepId then
        local v3 = (if v1.stepId == nil then nil else v2.current[stepId])
            or clockBinding:getValue()

        if v1.stepId ~= nil then
            v2.current[stepId] = v3
        end

        u28.current = {id = stepId, startedAt = v3}
    end

    local u96 = false

    if v1.labelSource == chatConstants.ASSISTANT_LOADING_TEXT then
        u96 = not v1.isStepRunning
    end

    local takingLongerText = v1.takingLongerText
    local stillWorkingText = v1.stillWorkingText
    local u104 = u96

    if u104 then
        u104 = v1.stepId == nil
    end

    local useMemo = React.useMemo
    local v4 = {
        a1.isDone,
        doneText,
        label,
        u96,
        u104,
        u11,
        takingLongerText,
        stillWorkingText,
        u21,
        localizationContext,
        clockBinding,
    }

    return {
        text = useMemo(
            function()
                -- Line: 103
                -- upvalues: a1 (val), doneText (val), clockBinding (val)
                -- upvalues: FFlagBuildExperiencePromptStallMessage (upval), u96 (val), u11 (val), u21 (val)
                -- upvalues: takingLongerText (val), chatConstants (upval), u28 (val), label (val), u104 (val)
                -- upvalues: stillWorkingText (val), formatTitleForDuration (upval), localizationContext (val)
                if a1.isDone then
                    return doneText
                end

                return clockBinding:map(function(a1)
                    -- Line: 107
                    -- upvalues: FFlagBuildExperiencePromptStallMessage (upval), u96 (upval), u11 (upval), u21 (upval)
                    -- upvalues: takingLongerText (upval), chatConstants (upval), u28 (upval), label (upval)
                    -- upvalues: u104 (upval), stillWorkingText (upval), formatTitleForDuration (upval)
                    -- upvalues: localizationContext (upval)
                    -- types: a1: number
                    local v1

                    if FFlagBuildExperiencePromptStallMessage
                        and u96
                        and not u11
                        and u21 ~= nil
                        and takingLongerText ~= nil then
                        local v2 = u21.lastProgressAt or a1
                        u21.lastProgressAt = v2
                        v1 = a1 - v2

                        if chatConstants.PROMPT_STALL_SECONDS <= v1 then
                            return takingLongerText
                        end
                    end

                    local current = u28.current

                    if u11 then
                        return label
                    end

                    v1 = math.max(0, (math.floor(a1 - current.startedAt)))

                    if u104
                        and math.floor(v1 / chatConstants.ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS) % 2
                            == 1 then
                        return stillWorkingText
                    end

                    return formatTitleForDuration(localizationContext, label, v1)
                end)
            end,
            v4
        ),
    }
end