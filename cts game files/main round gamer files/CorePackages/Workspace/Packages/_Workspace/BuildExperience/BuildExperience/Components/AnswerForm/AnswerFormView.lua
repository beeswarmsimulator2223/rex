-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.AnswerForm.AnswerFormView
-- Decompile time: 12.49 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Composer = (require(Parent.AppBlox)).Composer
local List = Foundation.List
local View = Foundation.View
local Text = Foundation.Text
local Divider = Foundation.Divider
local IconButton = Foundation.IconButton

return function(a1)
    -- Line: 46
    -- upvalues: Foundation (val), React (val), List (val), View (val), Divider (val), IconButton (val), Composer (val)
    -- upvalues: Text (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = Foundation.Hooks.useTokens()
    local v5 = a1.isReadOnly == true
    local v6 = a1.isSubmitting or v5
    local v7 = {}
    local v8 = nil
    local v9 = nil
    local v10 = a1

    for i, j in a1.options, v8, v9 do
        v1 = if v10.isMultiSelect then
            React.createElement(
                Foundation.Checkbox,
                {
                    label = "",
                    Selectable = false,
                    isChecked = j.isSelected,
                    isDisabled = v6,
                    onActivated = j.onActivated,
                }
            )
        else
            if not j.isSelected then
                nil
            else
                React.createElement(
                    Foundation.Icon,
                    {
                        name = Foundation.Enums.IconName.Check,
                        style = v4.Color.Content.Emphasis,
                        testId = ("AnswerForm.OptionSelected.%*"):format(j.id),
                    }
                )
        v2 = React.createElement(
            List.Item,
            {
                title = j.title,
                description = j.description,
                LayoutOrder = i,
                testId = ("AnswerForm.Option.%*"):format(j.id),
                trailing = v1,
            }
        )
        v7[j.id] = (React.createElement(
            View,
            {
                tag = "col size-full-0 auto-y radius-medium",
                LayoutOrder = i,
                onActivated = j.onActivated,
                isDisabled = v6,
                selection = {Selectable = not v6},
            },
            {
                Item = React.createElement(
                    View,
                    {LayoutOrder = 1, tag = "size-full-0 auto-y padding-x-large"},
                    v2
                ),
                Divider = React.createElement(
                    Divider,
                    {LayoutOrder = 2, testId = ("AnswerForm.OptionDivider.%*"):format(j.id)}
                ),
            }
        ))
    end

    local v11 = React.createElement(
        IconButton,
        {
            LayoutOrder = 2,
            testId = "AnswerForm.Close",
            icon = Foundation.Enums.IconName.X,
            size = Foundation.Enums.InputSize.Small,
            variant = Foundation.Enums.ButtonVariant.Utility,
            isDisabled = v5,
            onActivated = v10.onStop,
        }
    )
    local createElement_2 = React.createElement
    local v12 = {
        LayoutOrder = 1,
        label = "",
        placeholder = "",
        maxLines = 5,
        testId = "AnswerForm.CustomInput",
    }
    local customTextBinding = v10.customTextBinding or v10.customText
    v12.text = customTextBinding
    v12.onChanged = v10.onCustomChanged
    v12.isDisabled = v6
    v12.width = UDim.new(1, 0)
    v12.size = Foundation.Enums.InputSize.Medium
    v12.variant = Foundation.Enums.InputVariant.Utility
    v8 = createElement_2(Composer, v12)
    v9 = if not v10.isCustom then
        React.createElement(
            View,
            {
                tag = "size-full-0 auto-y padding-large",
                testId = "AnswerForm.Custom",
                LayoutOrder = #v10.options + 1,
                onActivated = v10.onCustomActivated,
                isDisabled = v6,
            },
            {
                Label = React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-wrap text-align-x-left text-body-medium content-default",
                        Text = v10.customLabel,
                    }
                ),
            }
        )
    else
        React.createElement(
            View,
            {
                tag = "size-full-0 auto-y",
                testId = "AnswerForm.CustomRow",
                LayoutOrder = #v10.options + 1,
                padding = {
                    top = UDim.new(0, v4.Size.Size_150),
                    bottom = UDim.new(0, v4.Size.Size_150),
                },
            },
            {Input = v8}
        )
    v7.Custom = v9
    local createElement_6 = React.createElement
    v1 = {
        tag = "col size-full-0 auto-y stroke-standard stroke-default radius-large bg-surface-0",
        testId = "AnswerForm",
    }
    v1.LayoutOrder = v10.LayoutOrder
    v2 = {}
    v2.Header = React.createElement(
        View,
        {
            LayoutOrder = 1,
            testId = "AnswerForm.Header",
            tag = "row align-y-center gap-small size-full-0 auto-y padding-x-large padding-y-small",
        },
        {
            Title = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "fill auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                    Text = v10.title,
                }
            ),
            Close = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    testId = "AnswerForm.CloseSlot",
                    Size = UDim2.fromOffset(v4.Size.Size_600, v4.Size.Size_800),
                },
                {
                    Button = React.createElement(
                        View,
                        {
                            tag = "position-center-center anchor-center-center",
                            Size = UDim2.fromOffset(v4.Size.Size_800, v4.Size.Size_800),
                        },
                        {Button = v11}
                    ),
                }
            ),
        }
    )
    v2.HeaderDivider = React.createElement(
        Divider,
        {LayoutOrder = 2}
    )
    v2.Body = React.createElement(
        View,
        {LayoutOrder = 3, tag = "col size-full-0 auto-y", testId = "AnswerForm.Body"},
        {
            Options = React.createElement(
                List.Root,
                {
                    LayoutOrder = 1,
                    hasDivider = false,
                    isContained = {isContained = false, hasMargin = false},
                },
                v7
            ),
        }
    )
    v2.Error = if v10.errorText == nil then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 4,
                tag = "size-full-0 auto-y padding-x-large text-body-small text-wrap text-align-x-left content-alert",
                testId = "AnswerForm.Error",
                Text = v10.errorText,
            }
        )
    v2.FooterDivider = React.createElement(
        Divider,
        {LayoutOrder = 5}
    )
    local createElement_14 = React.createElement
    local v13 = {}
    local createElement_15 = React.createElement
    local v14 = {
        tag = "position-center-center anchor-center-center auto-xy text-body-medium content-default",
        Text = v10.progressText,
    }
    v13.Progress = createElement_15(Text, v14)
    v13.Back = if not v10.showBack then
        nil
    else
        React.createElement(
            IconButton,
            {
                isCircular = true,
                testId = "AnswerForm.Back",
                icon = Foundation.Enums.IconName.ArrowLargeLeft,
                size = Foundation.Enums.InputSize.Small,
                variant = Foundation.Enums.ButtonVariant.Utility,
                Position = UDim2.new(0, v10.footerInset, 0.5, 0),
                AnchorPoint = Vector2.new(0, 0.5),
                isDisabled = v10.isBackDisabled,
                onActivated = v10.onBack,
            }
        )

    if not v10.showForward then
        v3 = nil
    else
        local createElement_17 = React.createElement
        v14 = {
            isCircular = true,
            testId = "AnswerForm.Forward",
            icon = {
                name = Foundation.Enums.IconName.ArrowMediumRight,
                variant = Foundation.Enums.IconVariant.Filled,
            },
            size = Foundation.Enums.InputSize.Small,
        }
        local Standard = if not v10.isForwardDisabled then
            Foundation.Enums.ButtonVariant.Emphasis
        else
            Foundation.Enums.ButtonVariant.Standard
        v14.variant = Standard
        v14.Position = UDim2.new(1, -v10.footerInset, 0.5, 0)
        v14.AnchorPoint = Vector2.new(1, 0.5)
        v14.isDisabled = v10.isForwardDisabled
        v14.onActivated = v10.onForward
        v3 = createElement_17(IconButton, v14)
    end

    v13.Forward = v3
    v2.Footer = createElement_14(
        View,
        {LayoutOrder = 6, testId = "AnswerForm.Actions", tag = "size-full-1600"},
        v13
    )

    return createElement_6(View, v1, v2)
end