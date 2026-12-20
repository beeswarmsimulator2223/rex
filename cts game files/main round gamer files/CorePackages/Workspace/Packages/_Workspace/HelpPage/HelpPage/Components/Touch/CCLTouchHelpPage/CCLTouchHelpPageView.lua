-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Components.Touch.CCLTouchHelpPage.CCLTouchHelpPageView
-- Decompile time: 2.20 ms

local HelpPage = script:FindFirstAncestor("HelpPage")
local Parent = HelpPage.Parent
local React = require(Parent.React)

require(HelpPage.Components.Common.ActionText)

local DiagramLayoutView = require(HelpPage.Components.Common.DiagramLayoutView)
local TouchControlList = require(HelpPage.Components.Touch.TouchControlList)
local TouchDeviceMock = require(HelpPage.Components.Touch.TouchDeviceMock)
local TouchHelpPage = require(HelpPage.Components.Touch.TouchHelpPage)

return function(a1)
    -- Line: 22
    -- upvalues: React (val), TouchHelpPage (val), DiagramLayoutView (val), TouchControlList (val)
    -- upvalues: TouchDeviceMock (val)
    -- types: a1: table
    if not a1.abilitiesAvailable then
        return React.createElement(TouchHelpPage)
    end

    local v1 = if a1.layout.columnWidth ~= 0.5 then "label-small" else "title-large"

    return React.createElement(
        DiagramLayoutView,
        {
            testId = "Touch",
            diagramTestId = "TouchDiagram",
            layout = a1.layout,
            onSizeChanged = a1.onSizeChanged,
            onLeftSizeChanged = a1.onLeftSizeChanged,
            onRightSizeChanged = a1.onRightSizeChanged,
            left = React.createElement(
                TouchControlList,
                {
                    layoutOrderReversed = false,
                    showIconBackground = false,
                    controls = a1.leftControls,
                    textVariant = v1,
                }
            ),
            right = React.createElement(
                TouchControlList,
                {layoutOrderReversed = true, controls = a1.rightControls, textVariant = v1}
            ),
            renderDiagram = function(a1_2)
                -- Line: 46
                -- upvalues: React (upval), TouchDeviceMock (upval), a1 (val)
                -- types: a1_2: userdata
                return React.createElement(
                    TouchDeviceMock,
                    {
                        centerControl = a1.centerControl,
                        slots = a1.slots,
                        layout = a1.mockLayout,
                        scale = a1_2.X / a1.mockLayout.size.X,
                    }
                )
            end,
        }
    )
end