-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.Components.SurveyCard
-- Decompile time: 2.60 ms

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Button = Foundation.Button
local ButtonSize = Foundation.Enums.ButtonSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local IconButton = Foundation.IconButton
local IconName = Foundation.Enums.IconName
local Text = Foundation.Text
local View = Foundation.View

require(OnPlatformSurveys.Components.surveyPhaseSlots)

return React.memo(function(a1)
    -- Line: 24
    -- upvalues: React (val), View (val), Text (val), IconButton (val), IconName (val), ButtonVariant (val)
    -- upvalues: ButtonSize (val), Button (val), FillBehavior (val)
    -- types: a1: table
    local slots = a1.slots
    local primaryAction = slots.primaryAction
    local createElement = React.createElement
    local v1 = {}
    local createElement_2 = React.createElement
    local v2 = {}
    local v3 = if not slots.headerTitle then
        React.createElement(
            View,
            {tag = "fill auto-y", LayoutOrder = 1}
        )
    else
        React.createElement(
            Text,
            {
                tag = "fill auto-y text-heading-small text-wrap text-align-x-left content-emphasis",
                LayoutOrder = 1,
                Text = slots.headerTitle,
            }
        )
    v2.Leading = v3
    v2.DismissButton = React.createElement(
        IconButton,
        {
            isCircular = true,
            LayoutOrder = 2,
            icon = IconName.X,
            variant = ButtonVariant.Utility,
            size = ButtonSize.Small,
            onActivated = a1.onDismiss,
        }
    )
    v1.Header = createElement_2(
        View,
        {tag = "row align-y-center gap-small size-full-0 auto-y", LayoutOrder = 1},
        v2
    )
    v1.Body = React.createElement(
        View,
        {tag = "size-full-0 auto-y", LayoutOrder = 2},
        slots.body
    )
    local v4 = primaryAction
        and React.createElement(
            View,
            {tag = "row size-full-0 auto-y", LayoutOrder = 3},
            {
                PrimaryButton = React.createElement(
                    Button,
                    {
                        text = primaryAction.text,
                        variant = primaryAction.variant,
                        fillBehavior = FillBehavior.Fill,
                        isLoading = primaryAction.isLoading,
                        isDisabled = primaryAction.isDisabled,
                        onActivated = primaryAction.onActivated,
                    }
                ),
            }
        )
        or nil
    v1.Actions = v4

    return createElement(
        View,
        {
            tag = "col gap-medium size-full-0 auto-y padding-large stroke-standard stroke-default radius-medium bg-surface-100",
        },
        v1
    )
end)