-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SubagentStatus.AgentsList
-- Decompile time: 9.26 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local LoadingIndicator = require(script.Parent.LoadingIndicator)
local Icon = Foundation.Icon
local ScrollView = Foundation.ScrollView
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useScaledValue = Foundation.Hooks.useScaledValue
local useTokens = Foundation.Hooks.useTokens
local SubagentTaskCategory = CreatorAgentChat.SubagentTaskCategory
local u46 = {
    SubagentTaskCategory.Gameplay,
    SubagentTaskCategory.Art,
    SubagentTaskCategory.Audio,
    SubagentTaskCategory.Marketing,
}
local u51 = {
    Art = IconName.TwoMakeupBrushes,
    Audio = IconName.FiveVerticalLinesWave,
    Gameplay = IconName.Controller,
    Marketing = IconName.Wallet,
}

local function getDisplayGroups(a1) -- Line: 50; upvalues: u46 (val); types: a1: table
    local v1
    local v2 = {}

    for i, j in a1 do
        v2[j.name] = j
    end

    local v3 = {}
    local v4 = nil
    local v5 = nil

    for k, n in u46, v4, v5 do
        v1 = v2[n]

        if not v1 then
            v1 = {isComplete = false, isLoading = false, name = n}
            v1.tasks = {}
        end

        table.insert(v3, v1)

        v2[n] = nil
    end

    for m, i5 in a1 do
        if v2[i5.name] ~= nil then
            table.insert(v3, i5)

            v2[i5.name] = nil
        end
    end

    return v3
end

local function AgentTaskList(a1)
    -- Line: 86
    -- upvalues: React (val), ScrollView (val), ScrollBarVisibility (val), View (val), StateLayerAffordance (val)
    -- types: a1: table
    local v1, u5 = React.useBinding(0)
    return React.createElement(
        ScrollView,
        {
            tag = "shrink",
            LayoutOrder = a1.LayoutOrder,
            Size = v1:map(function(a1) -- Line: 88
                return UDim2.new(1, 0, 0, a1)
            end),
            onAbsoluteCanvasSizeChanged = React.useCallback(
                function(a1) -- Line: 91; upvalues: u5 (val); types: a1: userdata
                    u5(a1.AbsoluteCanvasSize.Y)
                end,
                {u5}
            ),
            scroll = {
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.new(1, 0, 0, 0),
                scrollBarVisibility = ScrollBarVisibility.None,
                ScrollingDirection = Enum.ScrollingDirection.Y,
            },
            testId = a1.testId,
        },
        {
            Content = React.createElement(
                View,
                {
                    tag = "col size-full-0 auto-y",
                    onActivated = a1.onActivated,
                    layout = {
                        FillDirection = Enum.FillDirection.Vertical,
                        Padding = UDim.new(0, a1.taskGap),
                    },
                    stateLayer = {affordance = StateLayerAffordance.None},
                    testId = ("%*-content"):format(a1.testId),
                },
                a1.children
            ),
        }
    )
end

local function AgentCard(a1)
    -- Line: 132
    -- upvalues: useLocalization (val), LocalizationStrings (val), u51 (val), React (val), View (val), Text (val)
    -- upvalues: LoadingIndicator (val), Icon (val), IconSize (val), AgentTaskList (val)
    -- types: a1: table
    local v1
    local group = a1.group
    local v2 = useLocalization({
        building = LocalizationStrings.SUBAGENT_STATUS_BUILDING,
        completedTasks = {LocalizationStrings.SUBAGENT_STATUS_COMPLETED_TASKS, COUNT = #group.tasks},
        notStarted = LocalizationStrings.SUBAGENT_STATUS_NOT_STARTED,
    })
    local notStarted = if #group.tasks ~= 0 then
        if not group.isComplete then v2.building else v2.completedTasks
    else
        v2.notStarted
    local v3 = u51[group.name]
    local useCallback = React.useCallback
    local v4 = {a1.onAgentActivated, group}
    local v5 = useCallback(
        function() -- Line: 151; upvalues: a1 (val), group (val)
            a1.onAgentActivated(group)
        end,
        v4
    )
    local v6 = {}

    for i, j in group.tasks do
        v1 = ("Task%*"):format(i)
        v6[v1] = (React.createElement(
            View,
            {
                tag = "row align-y-center gap-small size-full-0 auto-y",
                LayoutOrder = i,
                testId = ("%*-card-%*-task-%*"):format(a1.testId, a1.index, i),
            },
            {
                Label = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "fill auto-y text-body-small text-align-x-left text-truncate-end content-emphasis",
                        Text = j.text,
                    }
                ),
                Status = React.createElement(
                    LoadingIndicator,
                    {
                        layoutOrder = 2,
                        status = j.status,
                        testId = ("%*-card-%*-task-%*"):format(a1.testId, a1.index, i),
                    }
                ),
            }
        ))
    end

    return React.createElement(
        View,
        {
            tag = "col gap-large size-full-0 auto-y padding-large stroke-standard stroke-emphasis radius-large",
            LayoutOrder = a1.index,
            onActivated = if not (#group.tasks > 0) then nil else v5,
            sizeConstraint = {MaxSize = Vector2.new((1 / 0), a1.maxHeight)},
            testId = ("%*-card-%*-container"):format(a1.testId, a1.index),
        },
        {
            Header = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "row align-y-center gap-small size-full-0 auto-y",
                    testId = ("%*-card-%*"):format(a1.testId, a1.index),
                },
                {
                    Icon = if v3 == nil then
                        nil
                    else
                        React.createElement(
                            Icon,
                            {
                                LayoutOrder = 1,
                                tag = "auto-xy content-emphasis",
                                name = v3,
                                size = IconSize.Small,
                                testId = ("%*-card-%*-category-icon"):format(a1.testId, a1.index),
                            }
                        ),
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "fill auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                            Text = group.name,
                        }
                    ),
                    Status = React.createElement(
                        Text,
                        {
                            LayoutOrder = 3,
                            tag = "auto-xy padding-left-large text-body-small text-align-x-right content-emphasis",
                            Text = notStarted,
                        }
                    ),
                }
            ),
            Tasks = if not (#group.tasks > 0) then
                nil
            else
                React.createElement(
                    AgentTaskList,
                    {
                        LayoutOrder = 2,
                        onActivated = v5,
                        taskGap = a1.taskGap,
                        testId = ("%*-card-%*-tasks"):format(a1.testId, a1.index),
                    },
                    v6
                ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 220
    -- upvalues: useTokens (val), useScaledValue (val), getDisplayGroups (val), React (val), AgentCard (val), View (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = useScaledValue(156)
    local v4 = a1.testId or "build-agent-list"
    local v5 = {}

    for i, j in getDisplayGroups(a1.groups) do
        v1 = ("Card%*"):format(i)
        v5[v1] = (React.createElement(
            AgentCard,
            {
                group = j,
                index = i,
                maxHeight = v3,
                onAgentActivated = a1.onAgentActivated,
                taskGap = v2.Gap.Small,
                testId = v4,
            }
        ))
    end

    return React.createElement(
        View,
        {
            tag = "col gap-medium size-full-0 auto-y padding-y-medium",
            LayoutOrder = a1.LayoutOrder,
            testId = v4,
        },
        v5
    )
end)