-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MessageUtilities.UserFeedback
-- Decompile time: 5.72 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(script.Parent.FeedbackAction)

local IconButton = Foundation.IconButton
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconVariant = Foundation.Enums.IconVariant
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 34
    -- upvalues: IconVariant (val), React (val), IconButton (val), InputSize (val), ButtonVariant (val), View (val)
    -- types: a1: table
    local iconName, testId, testId_2
    local v1 = a1.testId or "user-feedback"
    local onActivated = a1.onActivated
    local selectedAction = a1.selectedAction
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1.icons, v3, v4 do
        iconName = if not (selectedAction == j.action) then
            j.iconName
        else
            {name = j.iconName, variant = IconVariant.Filled}
        testId = j.testId or ("%*-%*"):format(v1, j.iconName)
        testId_2 = j.testId or ("%*-%*"):format(j.iconName, i)
        v2[testId_2] = (React.createElement(
            IconButton,
            {
                LayoutOrder = i,
                icon = iconName,
                isDisabled = j.isDisabled,
                onActivated = function() -- Line: 52; upvalues: selectedAction (val), j (val), onActivated (val)
                    if selectedAction == j.action and j.allowRepeatedActivation ~= true then
                        return
                    end

                    onActivated(j)
                end,
                size = InputSize.Small,
                variant = ButtonVariant.Utility,
                testId = testId,
            }
        ))
    end

    return React.createElement(
        View,
        {
            tag = "row align-y-center size-full-0 auto-y padding-top-small",
            LayoutOrder = a1.layoutOrder,
            testId = v1,
        },
        {
            Actions = React.createElement(
                View,
                {LayoutOrder = 1, tag = "row wrap align-x-right align-y-center gap-small auto-xy"},
                v2
            ),
        }
    )
end