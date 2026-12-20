-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.useStepRows
-- Decompile time: 12.31 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext

require(BuildExperience.Chat.chatTypes)

local localToolSteps = require(BuildExperience.Chat.localToolSteps)
local stepSentences = require(BuildExperience.Chat.stepSentences)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local activityLabelHelpers = require(script.Parent.activityLabelHelpers)
local devProductSummary = require(BuildExperience.Components.AgentCard.devProductSummary)
local stepListToolLabels = require(script.Parent.stepListToolLabels)
local localizeActivityLabel = activityLabelHelpers.localizeActivityLabel
local useReactiveValue = activityLabelHelpers.useReactiveValue
local u50 = {}
local u51 = {}

local function localizeFailedActivityLabel(a1, a2, a3, a4)
    -- Line: 30
    -- upvalues: stepListToolLabels (val), LocalizationStrings (val)
    -- types: a1: string?, a2: string?, a3: string
    local v1 = if a2 == nil then nil else if a2 == "" then nil else a2

    if v1 == nil then
        local v2 = stepListToolLabels.getRunningKey(a1)

        if v2 ~= nil then
            local success, err = pcall(a4.Format, a4, v2)

            if success then
                v1 = err
            end
        end
    end

    local CHAT_TOOL_FAILED_WITH_TITLE = LocalizationStrings.CHAT_TOOL_FAILED_WITH_TITLE

    return a4:Format(
        CHAT_TOOL_FAILED_WITH_TITLE,
        {
            TITLE = v1 or (if typeof(a1) ~= "string" then a3 else if a1 == "" then a3 else a1),
        }
    )
end

local function localizeStepLabel(a1, a2, a3, a4, a5)
    -- Line: 52
    -- upvalues: localizeFailedActivityLabel (val), localizeActivityLabel (val), stepListToolLabels (val)
    -- types: a1: string, a3: table, a4: string
    if a3[a1] == nil and a2 ~= nil and a2.kind == "tool_call" and a2.status == "failed" then
        return localizeFailedActivityLabel(a2.title, a2.displaySummary, a4, a5)
    end

    return localizeActivityLabel(a1, a2, a3, a4, a5, stepListToolLabels.getRunningKey)
end

local u54 = {
    tool = LocalizationStrings.CHAT_TOOL,
    defaultName = LocalizationStrings.AGENT_DEV_PRODUCT_DEFAULT_NAME,
    unavailablePrice = LocalizationStrings.AGENT_DEV_PRODUCT_PRICE_UNAVAILABLE,
}

local function buildStepRows(a1, a2, a3, a4, a5, a6)
    -- Line: 95
    -- upvalues: stepSentences (val), localizeStepLabel (val), LocalizationStrings (val), u51 (val)
    -- upvalues: localToolSteps (val), devProductSummary (val)
    -- types: a1: table, a2: boolean, a3: boolean, a4: table?, a5: table
    return stepSentences.buildStepRows(
        a1,
        function(a1)
            -- Line: 105
            -- upvalues: localizeStepLabel (upval), LocalizationStrings (upval), u51 (upval), a5 (val), a6 (val)
            return localizeStepLabel(LocalizationStrings.CHAT_TOOL, a1, u51, a5.tool, a6)
        end,
        a2,
        a3,
        a4,
        function(a1) -- Line: 117; upvalues: localToolSteps (upval), devProductSummary (upval), a6 (val), a5 (val)
            if a1.plan ~= nil then
                return localToolSteps.getPlanBody(a1.plan)
            end

            if a1.devProduct ~= nil then
                return {
                    text = devProductSummary.cardText(a1.devProduct, a6, a5.defaultName, a5.unavailablePrice),
                }
            end

            return nil
        end
    )
end

return {
    getHeaderStep = function(a1, a2, a3, a4) -- Line: 204; types: a2: boolean
        if a2 and a1.isWaitingForLocalTool ~= true and a1.hasLabelOverride ~= true then
            local v1 = if a1.ignoresEarlierSteps ~= true then a4 else nil
            local v2 = if a3 == nil then
                if v1 == nil then a3 or v1 else not v1.isRunning and a3 or v1
            else
                if not a3.isRunning then
                    if v1 == nil then a3 or v1 else not v1.isRunning and a3 or v1
                else
                    a3

            if v2 ~= nil and v2.isFailed == true then
                return nil
            end

            return v2
        end

        return nil
    end,
    getHeaderStretch = function(a1, a2) -- Line: 236; types: a1: table, a2: table
        local v1
        local v2 = nil
        local v3 = 0
        local v4 = 0
        local v5 = nil
        local v6 = nil
        local v7 = nil
        local v8 = nil

        for i, j in a1, v7, v8 do
            if j.kind == "agent_message" then
                v3 = v3 + 1
            elseif j.kind == "activity_summary" then
                v2 = j
                v4 = v3
                v5 = v6
                v1 = a2[j.key]

                if v1 ~= nil then
                    if v1.isRunning or v6 == nil or not v6.isRunning then
                        v6 = v1
                    end
                end
            end
        end

        return {headerSegment = v2, agentMessagesBeforeHeader = v4, otherStep = v5}
    end,
    buildStepRows = buildStepRows,
    STEP_ROW_STRINGS = u54,
    getNamedStep = function(a1, a2) -- Line: 179; types: a1: string, a2: table
        local v1 = a2[#a2]

        for i = #a2, 1, -1 do
            if a2[i].isRunning == true then
                v1 = a2[i]
                break
            end
        end

        if v1 == nil then
            return nil
        end

        return {
            segmentKey = a1,
            key = v1.key,
            title = v1.title,
            isRunning = v1.isRunning == true,
            isFailed = v1.isFailed == true,
        }
    end,
    localizeStepLabel = localizeStepLabel,
    useStepRows = function(a1)
        -- Line: 137
        -- upvalues: useLocalization (val), u54 (val), React (val), LocalizationRoactContext (val)
        -- upvalues: useReactiveValue (val), u50 (val), localToolSteps (val), buildStepRows (val)
        local v1 = useLocalization(u54)
        local u7 = React.useContext(LocalizationRoactContext)
        local u13 = useReactiveValue(a1.activityItems or u50)
        local u18 = useReactiveValue(a1.isLoading or false)
        local v2 = React.useRef(a1.localToolSteps)

        if not localToolSteps.areStepsEqual(v2.current, a1.localToolSteps) then
            v2.current = a1.localToolSteps
        end

        local current = v2.current
        local u34 = a1.summaryKind == "completed"
        local tool = v1.tool
        local defaultName = v1.defaultName
        local unavailablePrice = v1.unavailablePrice

        return React.useMemo(
            function()
                -- Line: 157
                -- upvalues: buildStepRows (upval), u13 (val), u18 (val), u34 (val), current (val), tool (val)
                -- upvalues: defaultName (val), unavailablePrice (val), u7 (val)
                return buildStepRows(
                    u13,
                    u18,
                    u34,
                    current,
                    {tool = tool, defaultName = defaultName, unavailablePrice = unavailablePrice},
                    u7
                )
            end,
            {u13, u18, u34, current, tool, defaultName, unavailablePrice, u7}
        )
    end,
}