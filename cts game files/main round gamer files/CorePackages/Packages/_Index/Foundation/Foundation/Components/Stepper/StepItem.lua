-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Stepper.StepItem
-- Decompile time: 4.63 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local FillBehavior = require(Foundation.Enums.FillBehavior)
local Icon = require(Foundation.Components.Icon)

require(Foundation.Enums.InputSize)

local StepperStepState = require(Foundation.Enums.StepperStepState)
local Text = require(Foundation.Components.Text)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local useStepperVariants = require(script.Parent.useStepperVariants)
local Icon_2 = BuilderIcons.Icon
local IconVariant = BuilderIcons.IconVariant

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 41
        -- upvalues: useTokens (val), FillBehavior (val), useStepperVariants (val), React (val), View (val)
        -- upvalues: StepperStepState (val), Icon (val), Icon_2 (val), IconVariant (val), Text (val)
        local v1 = useTokens()
        local v2 = useStepperVariants(v1, a1.size, a1.stepState, a1.fillBehavior == FillBehavior.Fill)
        local createElement = React.createElement
        local v3 = {
            tag = v2.container.tag,
            testId = a1.testId,
            LayoutOrder = a1.LayoutOrder,
        }
        local v4 = {
            Measure = React.createElement(
                View,
                {LayoutOrder = 1, tag = "size-full", ref = a2}
            ),
        }
        local createElement_3 = React.createElement
        local v5 = {
            LayoutOrder = 2,
            tag = v2.content.tag,
            padding = v2.content.padding,
            testId = ("%*--content"):format(a1.testId),
        }
        local v6 = {}
        local createElement_4 = React.createElement
        local v7 = {
            LayoutOrder = 1,
            tag = v2.indicatorOuter.tag,
            testId = ("%*--indicator-outer"):format(a1.testId),
        }
        local v8 = {}
        local createElement_5 = React.createElement
        local v9 = {tag = v2.indicatorInner.tag, testId = ("%*--indicator"):format(a1.testId)}
        local v10 = {}
        local v11 = if a1.stepState ~= StepperStepState.Complete then
            React.createElement(
                Text,
                {
                    Text = tostring(a1.index),
                    tag = v2.index.tag,
                    testId = ("%*--index"):format(a1.testId),
                }
            )
        else
            React.createElement(
                Icon,
                {
                    name = Icon_2.Check,
                    style = v1.Inverse.Content.Emphasis,
                    size = v2.icon.size,
                    variant = IconVariant.Filled,
                    testId = ("%*--check"):format(a1.testId),
                }
            )
        v10.StepIndex = v11
        v8.Indicator = createElement_5(View, v9, v10)
        v6.IndicatorOuter = createElement_4(View, v7, v8)
        v6.TextColumn = React.createElement(
            View,
            {
                LayoutOrder = 2,
                tag = v2.textColumn.tag,
                padding = v2.textColumn.padding,
                testId = ("%*--text-column"):format(a1.testId),
            },
            {
                Label = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        Text = a1.step.label,
                        tag = v2.label.tag,
                        testId = ("%*--label"):format(a1.testId),
                    }
                ),
                Description = if not a1.step.description then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            Text = a1.step.description,
                            tag = v2.description.tag,
                            testId = ("%*--description"):format(a1.testId),
                        }
                    ),
            }
        )
        v4.Content = createElement_3(View, v5, v6)

        return createElement(View, v3, v4)
    end)
)