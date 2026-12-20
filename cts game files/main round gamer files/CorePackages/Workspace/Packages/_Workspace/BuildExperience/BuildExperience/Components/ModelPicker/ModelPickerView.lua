-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.ModelPicker.ModelPickerView
-- Decompile time: 15.56 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local FFlagBuildExperienceAdvancedPreviewSpecs = require(Parent.SharedFlags).FFlagBuildExperienceAdvancedPreviewSpecs
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperienceModelPickerChipShrink = require(BuildExperience.Flags.FFlagBuildExperienceModelPickerChipShrink)
local AgentSpecDebugSheet = if not FFlagBuildExperienceModelPicker then
    nil
else
    require(BuildExperience.Components.AgentSpecDebug.AgentSpecDebugSheet)

require(script.Parent.ModelPickerTypes)

local Chip = Foundation.Chip
local IconButton = Foundation.IconButton
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View

local function Option(a1)
    -- Line: 54
    -- upvalues: React (val), View (val), Foundation (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            LayoutOrder = a1.LayoutOrder,
            onActivated = a1.onActivated,
            isDisabled = a1.isDisabled,
            selection = {Selectable = not a1.isDisabled},
            cursor = Foundation.Enums.CursorType.RoundedRectNoInset,
            GroupTransparency = if not a1.isDisabled then 0 else 0.5,
            tag = {
                ["col gap-xxsmall size-full-0 auto-y padding-medium stroke-standard radius-medium"] = true,
                ["stroke-system-contrast"] = a1.isSelected,
                ["stroke-emphasis"] = not a1.isSelected,
            },
            testId = a1.testId,
        },
        {
            Label = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                    Text = a1.label,
                }
            ),
            Description = if not a1.description then
                nil
            else
                React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                        Text = a1.description,
                    }
                ),
        }
    )
end

return function(a1)
    -- Line: 92
    -- upvalues: Foundation (val), React (val), Option (val), View (val), Text (val), IconButton (val)
    -- upvalues: FFlagBuildExperienceModelPickerChipShrink (val), Chip (val), AgentSpecDebugSheet (val)
    -- upvalues: FFlagBuildExperienceAdvancedPreviewSpecs (val), Sheet (val)
    -- types: a1: table
    local v1
    local v2 = Foundation.Hooks.useTokens()
    local v3 = nil
    local internalTesting = a1.internalTesting
    local isSelected = false

    if internalTesting ~= nil then
        isSelected = internalTesting.isSelected
    end

    local previewHash = if not internalTesting then nil else internalTesting.previewHash
    local v4 = false

    if previewHash ~= nil then
        v4 = previewHash ~= ""
    end

    if a1.isOpen then
        local createElement_12, description, id, isDisabled_2, v5, v6
        local v7 = {}
        local v8 = nil
        v1 = nil

        for i, j in a1.data.options, v8, v1 do
            id = j.id
            createElement_12 = React.createElement
            v6 = {LayoutOrder = i, label = j.label}
            description = if not j.isAvailable then a1.unavailableText else j.description
            v6.description = description
            isDisabled_2 = a1.isDisabled or not j.isAvailable
            v6.isDisabled = isDisabled_2
            v6.isSelected = not isSelected and a1.selectedId == j.id

            function v6.onActivated() -- Line: 108; upvalues: a1 (val), j (val)
                a1.onSelect(j.id)
            end

            v6.testId = ("ModelPicker.Option.%*"):format(j.id)
            v7[id] = (createElement_12(Option, v6))
        end

        local createElement = React.createElement
        local v9 = {Options = React.createElement(React.Fragment, nil, v7)}
        v9.Unavailable = if #a1.data.options ~= 0 then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left",
                    Text = a1.unavailableText,
                }
            )
        v9.InternalTesting = if not internalTesting then
            nil
        else
            React.createElement(
                Option,
                {
                    testId = "ModelPicker.InternalTesting",
                    LayoutOrder = #a1.data.options + 2,
                    label = internalTesting.label,
                    description = internalTesting.description,
                    isDisabled = a1.isDisabled,
                    isSelected = isSelected,
                    onActivated = internalTesting.onSelect,
                }
            )

        if not internalTesting or not isSelected then
            v5 = nil
        else
            local createElement_4 = React.createElement
            local v10 = {
                tag = "col gap-small size-full-0 auto-y",
                LayoutOrder = #a1.data.options + 3,
            }
            local v11 = {
                Label = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        testId = "ModelPicker.InternalSpec--label",
                        Text = internalTesting.specLabel,
                        fontStyle = v2.Typography.TitleMedium,
                        selection = {Selectable = false},
                        stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                        tag = {
                            ["size-full-0 auto-y text-wrap text-align-x-left"] = true,
                            ["content-emphasis"] = not a1.isDisabled,
                            ["content-muted"] = a1.isDisabled,
                        },
                    }
                ),
            }
            local createElement_6 = React.createElement
            local v12 = {}
            local createElement_7 = React.createElement
            local v13 = {
                ZIndex = 1,
                tag = "size-full radius-medium",
                testId = "ModelPicker.InternalSpec",
                onActivated = internalTesting.onOpenSpec,
                isDisabled = a1.isDisabled,
            }
            v13.selection = {Selectable = not a1.isDisabled}
            v13.cursor = Foundation.Enums.CursorType.RoundedRectNoInset
            v13.GroupTransparency = if not a1.isDisabled then 0 else 0.5
            v13.padding = {
                left = UDim.new(0, v2.Padding.Small),
                right = UDim.new(0, v2.Padding.Small + v2.Size.Size_800),
            }
            local v14 = {}
            local createElement_8 = React.createElement
            local v15 = {
                testId = "ModelPicker.InternalSpec--value",
                Text = if previewHash == nil then
                    internalTesting.placeholder
                else
                    if previewHash == "" then internalTesting.placeholder else previewHash,
            }
            v15.tag = {
                ["size-full text-body-medium text-align-x-left text-truncate-end"] = true,
                ["content-emphasis"] = v4,
                ["content-muted"] = not v4,
            }
            v14.Value = createElement_8(Text, v15)
            v12.Open = createElement_7(View, v13, v14)
            local createElement_9 = React.createElement
            v13 = {
                ZIndex = 2,
                testId = "ModelPicker.InternalSpec--clear",
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -v2.Padding.Small, 0.5, 0),
                icon = Foundation.Enums.IconName.X,
                size = Foundation.Enums.InputSize.Small,
                variant = Foundation.Enums.ButtonVariant.Utility,
            }
            local isDisabled = a1.isDisabled or not v4
            v13.isDisabled = isDisabled
            v13.onActivated = internalTesting.onClearSpec
            v12.Clear = createElement_9(IconButton, v13)
            v11.Button = createElement_6(
                View,
                {
                    LayoutOrder = 2,
                    tag = "size-full-1000 stroke-standard stroke-emphasis radius-medium clip",
                    testId = "ModelPicker.InternalSpec--container",
                },
                v12
            )
            v11.Hint = React.createElement(
                Text,
                {
                    LayoutOrder = 3,
                    tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default",
                    Text = internalTesting.hint,
                }
            )
            v5 = createElement_4(View, v10, v11)
        end

        v9.InternalSpec = v5
        v3 = createElement(
            View,
            {
                tag = "col items-stretch gap-medium size-full-0 auto-y padding-y-xsmall",
                testId = "ModelPicker.Options",
            },
            v9
        )

        if #a1.data.options == 0 and internalTesting == nil then
            v3 = React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left",
                    Text = a1.unavailableText,
                }
            )
        end
    end

    local createElement_13 = React.createElement
    local Fragment = React.Fragment
    v1 = {}
    v1.Chip = React.createElement(
        View,
        {
            LayoutOrder = a1.LayoutOrder,
            sizeConstraint = if not FFlagBuildExperienceModelPickerChipShrink then
                nil
            else
                {MaxSize = Vector2.new(180, (1 / 0))},
            tag = {
                ["auto-xy stroke-standard stroke-default radius-circle"] = true,
                shrink = FFlagBuildExperienceModelPickerChipShrink,
            },
        },
        {
            Control = React.createElement(
                Chip,
                {
                    testId = "ModelPicker.Chip",
                    text = a1.label,
                    trailing = Foundation.Enums.IconName.ChevronLargeDown,
                    size = Foundation.Enums.ChipSize.Medium,
                    variant = Foundation.Enums.ChipVariant.Utility,
                    isDisabled = a1.isDisabled,
                    onActivated = a1.onOpen,
                }
            ),
        }
    )
    v1.AgentSpecSheet = if not a1.isSpecOpen or not internalTesting then
        nil
    else
        React.createElement(
            AgentSpecDebugSheet,
            {
                testId = "ModelPicker.AgentSpecSheet",
                specVersion = internalTesting.previewHash,
                specName = if not FFlagBuildExperienceAdvancedPreviewSpecs then
                    nil
                else
                    internalTesting.previewSpecName or "build-on-mobile",
                onSave = internalTesting.onSaveSpec,
                onClose = a1.onCloseSpec,
                focusRootRef = a1.focusRootRef,
                hasCloseAffordance = a1.hasCloseAffordance,
            }
        )
    v1.Sheet = if not a1.isOpen then
        nil
    else
        React.createElement(
            Sheet.Root,
            {
                isOpen = true,
                preferCenterSheet = true,
                testId = "ModelPicker.Sheet",
                onClose = a1.onClose,
                ref = a1.focusRootRef,
            },
            {
                Header = React.createElement(
                    Sheet.Header,
                    {hasCloseAffordance = if not a1.hasCloseAffordance then false else nil},
                    {
                        Title = React.createElement(
                            Text,
                            {
                                tag = "shrink auto-xy text-heading-small text-wrap text-align-x-left content-emphasis",
                                Text = a1.title,
                            }
                        ),
                    }
                ),
                Content = React.createElement(
                    Sheet.Content,
                    nil,
                    {Body = v3}
                ),
            }
        )

    return createElement_13(Fragment, nil, v1)
end