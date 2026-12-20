-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SubagentStatus.TodoList
-- Decompile time: 6.20 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local LoadingIndicator = require(script.Parent.LoadingIndicator)
local List = Foundation.List
local View = Foundation.View
local InputSize = Foundation.Enums.InputSize
local SubagentTaskStatus = CreatorAgentChat.SubagentTaskStatus

local function createTrailingIndicator(a1, a2)
    -- Line: 34
    -- upvalues: SubagentTaskStatus (val), React (val), View (val), LoadingIndicator (val)
    -- types: a1: table, a2: string
    if a1.status ~= nil and a1.status ~= SubagentTaskStatus.Pending then
        return React.createElement(
            View,
            {tag = "auto-xy"},
            {
                Indicator = React.createElement(
                    LoadingIndicator,
                    {status = a1.status, testId = ("%*-loading-indicator"):format(a2)}
                ),
            }
        )
    end

    return nil
end

return React.memo(function(a1)
    -- Line: 49
    -- upvalues: React (val), List (val), createTrailingIndicator (val), InputSize (val)
    -- types: a1: table
    local testId, v1
    local v2 = a1.testId or "subagent-status-list"
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1.items, v4, v5 do
        testId = j.testId or ("%*-item-%*"):format(v2, i)
        v1 = ("Item%*"):format(i)
        v3[v1] = (React.createElement(
            List.Item,
            {
                LayoutOrder = i,
                description = j.description,
                testId = testId,
                title = j.title,
                trailing = createTrailingIndicator(j, testId),
            }
        ))
    end

    return React.createElement(
        List.Root,
        {
            hasDivider = false,
            LayoutOrder = a1.layoutOrder,
            isContained = {isContained = false, hasMargin = false},
            size = InputSize.Medium,
            testId = v2,
        },
        v3
    )
end)