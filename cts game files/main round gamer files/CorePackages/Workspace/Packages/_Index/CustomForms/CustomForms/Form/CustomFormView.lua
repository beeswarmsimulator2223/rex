-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CustomForms.CustomForms.Form.CustomFormView
-- Decompile time: 7.89 ms

local Parent = script:FindFirstAncestor("CustomForms").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local CustomFormResultBar = require(script.Parent.CustomFormResultBar)

require(script.Parent.CustomFormSelection)

local function text(a1, a2, a3, a4)
    -- Line: 62
    -- upvalues: React (val), Foundation (val)
    -- types: a1: string?, a2: number, a3: string, a4: boolean?
    if a1 and a1 ~= "" then
        return (React.createElement(
            Foundation.Text,
            {
                Text = a1,
                LayoutOrder = a2,
                testId = a3,
                tag = {
                    ["size-full-0 auto-y text-body-medium text-align-x-left"] = true,
                    ["content-alert"] = a4 == true,
                    ["content-default"] = a4 ~= true,
                },
            }
        ))
    end

    return nil
end

local function renderOption(a1, a2, a3, a4)
    -- Line: 77
    -- upvalues: React (val), CustomFormResultBar (val), Foundation (val)
    -- types: a1: table, a2: table, a3: table, a4: number
    if a3.result then
        return React.createElement(
            CustomFormResultBar,
            {
                label = a3.label,
                percentage = a3.result.percentage,
                isSelected = a3.isChosen,
                viewerUserId = a1.viewerUserId,
                layoutOrder = a4,
                testId = ("%*--result"):format(a3.testId),
            }
        )
    end

    local v1 = a2.rowWidth ~= nil
    local createElement_2 = React.createElement
    local View = Foundation.View
    local v2 = {
        LayoutOrder = a4,
        Size = if not a2.rowWidth then nil else UDim2.fromOffset(a2.rowWidth, 0),
        onActivated = if not a1.isEditable then nil else a3.onActivated,
        tag = {
            ["row align-y-center auto-y padding-x-medium padding-y-medium"] = true,
            ["size-full-0"] = not v1,
            ["stroke-standard radius-medium"] = true,
            ["stroke-emphasis"] = a3.isChosen,
            ["stroke-default"] = not a3.isChosen,
        },
        testId = a3.testId,
    }
    local v3 = {}
    local v4 = if a2.fieldType ~= "Radio" then
        React.createElement(
            Foundation.Checkbox,
            {
                Selectable = false,
                LayoutOrder = 1,
                label = a3.label,
                isChecked = a3.isChosen,
                isDisabled = not a1.isEditable,
                onActivated = a3.onActivated,
                testId = ("%*--input"):format(a3.testId),
            }
        )
    else
        React.createElement(
            Foundation.RadioGroup.Item,
            {
                LayoutOrder = 1,
                value = a3.optionId,
                label = a3.label,
                isDisabled = not a1.isEditable,
            }
        )
    v3.Input = v4

    return createElement_2(View, v2, v3)
end

local function renderField(a1, a2, a3)
    -- Line: 121
    -- upvalues: renderOption (val), text (val), React (val), Foundation (val)
    -- types: a1: table, a2: table, a3: number
    local v1, v2
    local v3 = {}

    for i, j in a2.options do
        v3[j.optionId] = (renderOption(a1, a2, j, i))
    end

    local v4 = {}

    for k, n in a2.errors do
        v1 = ("Server%*"):format(k)
        v2 = ("%*--error-%*"):format(a2.testId, k)
        v4[v1] = (text(n, k, v2, true))
    end

    v4.Required = text(a2.requiredMessage, 0, ("%*--required"):format(a2.testId), true)
    local createElement = React.createElement
    local View = Foundation.View
    local v5 = {tag = "col gap-small size-full-0 auto-y", LayoutOrder = a3, testId = a2.testId}
    local v6 = {Label = text(a2.label, 1, (("%*--label"):format(a2.testId)))}
    local v7 = if a2.fieldType ~= "Radio" or a2.showResults then
        React.createElement(
            Foundation.View,
            {LayoutOrder = 2, tag = "col gap-small size-full-0 auto-y"},
            v3
        )
    else
        React.createElement(
            Foundation.RadioGroup.Root,
            {
                Selectable = false,
                LayoutOrder = 2,
                value = a2.selectedRadio,
                onValueChanged = a2.onRadioChanged,
                testId = ("%*--radio"):format(a2.testId),
            },
            v3
        )
    v6.Options = v7
    v6.Errors = if not next(v4) then
        nil
    else
        React.createElement(
            Foundation.View,
            {LayoutOrder = 3, tag = "col gap-xsmall size-full-0 auto-y"},
            v4
        )

    return createElement(View, v5, v6)
end

return function(a1)
    -- Line: 160
    -- upvalues: renderField (val), React (val), Foundation (val), text (val)
    -- types: a1: table
    local v1, v2, v3
    local testId = a1.testId
    local v4 = {}
    local v5 = nil
    local v6 = nil
    local v7 = a1

    for i, j in a1.sections, v5, v6 do
        v2 = {}

        for k, n in j.fields do
            v2[n.fieldId] = (renderField(v7, n, k))
        end

        v4[j.id] = (React.createElement(
            Foundation.View,
            {tag = "col gap-large size-full-0 auto-y", LayoutOrder = i, testId = j.testId},
            {
                Header = text(j.header, 1, (("%*--header"):format(j.testId))),
                Fields = React.createElement(
                    Foundation.View,
                    {LayoutOrder = 2, tag = "col gap-large size-full-0 auto-y"},
                    v2
                ),
            }
        ))
    end

    local v8 = {}

    for m, i5 in v7.formErrors do
        v3 = tostring(m)
        v1 = ("%*--error-%*"):format(testId, m)
        v8[v3] = (text(i5, m, v1, true))
    end

    v8.Invalid = text(v7.failureMessage, 0, ("%*--error"):format(testId), true)
    local createElement = React.createElement
    local View = Foundation.View
    local v9 = {
        tag = "col gap-large size-full-0 auto-y padding-large stroke-standard stroke-default radius-medium bg-surface-100",
        LayoutOrder = v7.layoutOrder,
        testId = testId,
    }
    local v10 = {
        Title = if not v7.title or v7.title == "" then
            nil
        else
            React.createElement(
                Foundation.Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                    Text = v7.title,
                    testId = ("%*--title"):format(testId),
                }
            ),
        Description = text(v7.description, 2, (("%*--description"):format(testId))),
        Sections = React.createElement(
            Foundation.View,
            {
                LayoutOrder = 3,
                tag = "col gap-large size-full-0 auto-y",
                testId = ("%*--sections"):format(testId),
                onAbsoluteSizeChanged = v7.onSectionsSizeChanged,
            },
            v4
        ),
    }
    v10.Summary = if not v7.summary then
        nil
    else
        React.createElement(
            Foundation.Text,
            {
                LayoutOrder = 4,
                tag = "size-full-0 auto-y text-label-small text-align-x-right content-default",
                Text = v7.summary,
                testId = ("%*--summary"):format(testId),
            }
        )
    v10.DisabledMessage = text(v7.disabledMessage, 4, (("%*--disabled"):format(testId)))
    v10.Errors = if not next(v8) then
        nil
    else
        React.createElement(
            Foundation.View,
            {LayoutOrder = 5, tag = "col gap-small size-full-0 auto-y"},
            v8
        )
    v10.Submit = if not v7.submitLabel or v7.submitLabel == "" then
        nil
    else
        React.createElement(
            Foundation.Button,
            {
                LayoutOrder = 6,
                ref = v7.submitRef,
                text = v7.submitLabel,
                isDisabled = not v7.isEditable,
                isLoading = v7.isSubmitting,
                onActivated = v7.onSubmit,
                variant = Foundation.Enums.ButtonVariant.Emphasis,
                testId = ("%*--submit"):format(testId),
            }
        )

    return createElement(View, v9, v10)
end