-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SubagentStatus.LoadingIndicator
-- Decompile time: 2.45 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Icon = Foundation.Icon
local Progress = Foundation.Progress
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local ProgressShape = Foundation.Enums.ProgressShape
local ProgressSize = Foundation.Enums.ProgressSize
local SubagentTaskStatus = CreatorAgentChat.SubagentTaskStatus

return React.memo(function(a1)
    -- Line: 29
    -- upvalues: React (val), SubagentTaskStatus (val), View (val), Progress (val), ProgressShape (val)
    -- upvalues: ProgressSize (val), Icon (val), IconName (val), IconSize (val)
    -- types: a1: table
    local v1 = React.useBinding(0)
    local v2 = a1.testId or "subagent-status-loading-indicator"
    local layoutOrder = a1.layoutOrder

    if a1.status == SubagentTaskStatus.InProgress then
        return React.createElement(
            View,
            {tag = "auto-xy clip", LayoutOrder = layoutOrder, GroupTransparency = v1},
            {
                Progress = React.createElement(
                    Progress,
                    {
                        shape = ProgressShape.Circle,
                        size = ProgressSize.Small,
                        testId = ("%*-loading"):format(v2),
                    }
                ),
            }
        )
    end

    if a1.status == SubagentTaskStatus.Done then
        return React.createElement(
            Icon,
            {
                tag = "auto-xy content-system-success",
                LayoutOrder = layoutOrder,
                name = IconName.CircleCheck,
                size = IconSize.Small,
                testId = ("%*-check-icon"):format(v2),
            }
        )
    end

    if a1.status == SubagentTaskStatus.Deleted then
        return React.createElement(
            Icon,
            {
                tag = "auto-xy content-emphasis",
                LayoutOrder = layoutOrder,
                name = IconName.CircleSlash,
                size = IconSize.Small,
                testId = ("%*-deleted-icon"):format(v2),
            }
        )
    end

    if a1.status == SubagentTaskStatus.Error then
        return React.createElement(
            Icon,
            {
                tag = "auto-xy content-system-alert",
                LayoutOrder = layoutOrder,
                name = IconName.TriangleExclamation,
                size = IconSize.Small,
                testId = ("%*-error-icon"):format(v2),
            }
        )
    end

    return nil
end)