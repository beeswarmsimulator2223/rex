-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MyCreationsFilter.MyCreationsFilterView
-- Decompile time: 8.44 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local CreatorGroupRow = require(script.Parent.CreatorGroupRow)
local Button = Foundation.Button
local IconButton = Foundation.IconButton
local List = Foundation.List
local RadioGroup = Foundation.RadioGroup
local SearchInput = Foundation.SearchInput
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 61
    -- upvalues: React (val), RadioGroup (val), InputSize (val), CreatorGroupRow (val), View (val), Text (val)
    -- upvalues: IconButton (val), IconName (val), ButtonVariant (val), Sheet (val), SearchInput (val), List (val)
    -- upvalues: Button (val), FillBehavior (val)
    -- types: a1: table
    local v1
    local v2 = a1.testId or "MyCreationsFilterView"
    local v3 = {}

    for i, j in a1.gamesOptions do
        v3[j.value] = (React.createElement(
            RadioGroup.Item,
            {
                LayoutOrder = i,
                value = j.value,
                label = j.label,
                size = InputSize.Medium,
            }
        ))
    end

    local v4 = {}

    for k, n in a1.groups do
        v1 = ("Group%*"):format(n.id)
        v4[v1] = (React.createElement(
            CreatorGroupRow,
            {
                LayoutOrder = k,
                name = n.name,
                icon = n.icon,
                isSelected = n.isSelected,
                onActivated = n.onActivated,
                testId = ("%*.Group.%*"):format(v2, n.id),
            }
        ))
    end

    return React.createElement(
        React.Fragment,
        nil,
        {
            Header = React.createElement(
                View,
                {
                    LayoutOrder = a1.LayoutOrder,
                    tag = {["composition-layout-detail"] = true, ["size-full-0 auto-y"] = true},
                    testId = ("%*.Layout"):format(v2),
                },
                {
                    Header = React.createElement(
                        View,
                        {
                            tag = {
                                ["composition-content-body"] = true,
                                ["row align-y-center gap-small size-full-0 auto-y padding-y-small"] = true,
                            },
                            testId = v2,
                        },
                        {
                            Label = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 1,
                                    tag = "fill auto-y text-heading-small text-align-x-left text-truncate-end content-emphasis",
                                    Text = a1.label,
                                    testId = ("%*.Label"):format(v2),
                                }
                            ),
                            FilterButton = React.createElement(
                                IconButton,
                                {
                                    LayoutOrder = 2,
                                    icon = IconName.ThreeBarsHorizontalNarrowing,
                                    onActivated = a1.onOpenSheet,
                                    size = InputSize.Small,
                                    testId = ("%*.FilterButton"):format(v2),
                                    variant = ButtonVariant.Utility,
                                }
                            ),
                        }
                    ),
                }
            ),
            Sheet = React.createElement(
                Sheet.Root,
                {
                    isOpen = a1.isSheetOpen,
                    onClose = a1.onSheetClosed,
                    ref = a1.focusRootRef,
                    testId = ("%*.Sheet"):format(v2),
                },
                {
                    Header = React.createElement(
                        Sheet.Header,
                        nil,
                        {
                            Title = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 1,
                                    tag = "shrink auto-xy text-heading-small text-wrap text-align-x-left content-emphasis",
                                    Text = a1.titleText,
                                }
                            ),
                        }
                    ),
                    Content = React.createElement(
                        Sheet.Content,
                        nil,
                        {
                            Body = React.createElement(
                                View,
                                {tag = "col gap-xlarge size-full-0 auto-y"},
                                {
                                    Games = React.createElement(
                                        RadioGroup.Root,
                                        {
                                            LayoutOrder = 1,
                                            tag = "size-full-0 auto-y",
                                            legend = a1.gamesLegend,
                                            onValueChanged = a1.onGamesChanged,
                                            testId = ("%*.Games"):format(v2),
                                            value = a1.selectedGames,
                                        },
                                        v3
                                    ),
                                    Groups = if not a1.isGroupsVisible then
                                        nil
                                    else
                                        React.createElement(
                                            View,
                                            {
                                                LayoutOrder = 2,
                                                tag = "col gap-large size-full-0 auto-y",
                                                testId = ("%*.Groups"):format(v2),
                                            },
                                            {
                                                Legend = React.createElement(
                                                    Text,
                                                    {LayoutOrder = 1, tag = "auto-xy text-title-medium text-wrap text-align-x-left content-emphasis", Text = a1.groupsLegend}
                                                ),
                                                Search = React.createElement(
                                                    SearchInput,
                                                    {
                                                        LayoutOrder = 2,
                                                        text = a1.groupSearchText,
                                                        placeholder = a1.groupSearchPlaceholder,
                                                        onChanged = a1.onGroupSearchTextChanged,
                                                        size = InputSize.Medium,
                                                        width = UDim.new(1, 0),
                                                        testId = ("%*.GroupSearch"):format(v2),
                                                    }
                                                ),
                                                List = React.createElement(
                                                    List.Root,
                                                    {
                                                        LayoutOrder = 3,
                                                        hasDivider = true,
                                                        isContained = true,
                                                        size = InputSize.Medium,
                                                        testId = ("%*.GroupList"):format(v2),
                                                    },
                                                    v4
                                                ),
                                            }
                                        ),
                                }
                            ),
                        }
                    ),
                    Actions = React.createElement(
                        Sheet.Actions,
                        nil,
                        {
                            Apply = React.createElement(
                                Button,
                                {
                                    LayoutOrder = 1,
                                    text = a1.applyText,
                                    size = InputSize.Medium,
                                    variant = ButtonVariant.Emphasis,
                                    fillBehavior = FillBehavior.Fill,
                                    width = UDim.new(1, 0),
                                    onActivated = a1.onApply,
                                    testId = ("%*.Apply"):format(v2),
                                }
                            ),
                            Reset = React.createElement(
                                Button,
                                {
                                    LayoutOrder = 2,
                                    text = a1.resetText,
                                    size = InputSize.Medium,
                                    variant = ButtonVariant.Standard,
                                    fillBehavior = FillBehavior.Fill,
                                    width = UDim.new(1, 0),
                                    onActivated = a1.onReset,
                                    testId = ("%*.Reset"):format(v2),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end