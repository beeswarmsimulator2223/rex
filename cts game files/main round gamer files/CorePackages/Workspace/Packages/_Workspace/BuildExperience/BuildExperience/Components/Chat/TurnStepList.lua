-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.TurnStepList
-- Decompile time: 2.23 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local StepActivityRow = require(script.Parent.StepActivityRow)

require(script.Parent.useTurnStepListViewModel)

local View = Foundation.View

return function(a1) -- Line: 19; upvalues: React (val), StepActivityRow (val), View (val); types: a1: table
    if #a1.rows == 0 then
        return nil
    end

    local v1 = {}

    for i, j in a1.rows do
        v1[j.key] = (React.createElement(
            StepActivityRow,
            {
                LayoutOrder = i,
                index = j.index,
                title = j.title,
                body = j.body,
                markdown = j.markdown,
                answers = j.answers,
                isRunning = j.isRunning,
                isFailed = j.isFailed,
                isLast = j.isLast,
                isExpanded = j.isExpanded,
                onToggle = j.onToggle,
            }
        ))
    end

    return React.createElement(
        View,
        {
            tag = "col gap-xsmall size-full-0 auto-y padding-left-large",
            testId = "TurnStepList",
            LayoutOrder = a1.LayoutOrder,
        },
        v1
    )
end