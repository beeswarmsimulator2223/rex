-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SubagentStatus.TodoBottomSheet
-- Decompile time: 1.98 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local TodoList = require(script.Parent.TodoList)
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View

return React.memo(function(a1)
    -- Line: 25
    -- upvalues: React (val), Sheet (val), View (val), Text (val), TodoList (val)
    -- types: a1: table
    local v1 = a1.testId or "subagent-status-bottom-sheet"
    return React.createElement(
        Sheet.Root,
        {
            defaultSnapPointIndex = 1,
            isOpen = a1.isOpen,
            onClose = a1.onClose,
            snapPoints = {0.5, 1},
            testId = v1,
        },
        {
            Header = React.createElement(
                Sheet.Header,
                {hasCloseAffordance = true},
                {
                    TitleWrapper = React.createElement(
                        View,
                        {LayoutOrder = 1, tag = "size-full-0 auto-y padding-y-small"},
                        {
                            Title = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 1,
                                    tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-left content-emphasis",
                                    Text = a1.title,
                                    testId = ("%*-title"):format(v1),
                                }
                            ),
                        }
                    ),
                }
            ),
            Content = React.createElement(
                Sheet.Content,
                nil,
                {
                    List = React.createElement(
                        TodoList,
                        {LayoutOrder = 1, items = a1.items, testId = ("%*-list"):format(v1)}
                    ),
                }
            ),
        }
    )
end)