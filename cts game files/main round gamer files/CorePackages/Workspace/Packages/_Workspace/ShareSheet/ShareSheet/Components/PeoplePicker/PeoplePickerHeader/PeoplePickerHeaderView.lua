-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.PeoplePicker.PeoplePickerHeader.PeoplePickerHeaderView
-- Decompile time: 3.72 ms

local Parent = script:FindFirstAncestor("ShareSheet").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local IconButton = Foundation.IconButton
local SearchInput = Foundation.SearchInput
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local SearchInputShape = Foundation.Enums.SearchInputShape

return function(a1)
    -- Line: 25
    -- upvalues: React (val), View (val), IconButton (val), IconName (val), InputSize (val), ButtonVariant (val)
    -- upvalues: SearchInput (val), SearchInputShape (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-xsmall size-full-0 auto-y padding-y-small padding-right-small",
            testId = "PeoplePickerHeaderView",
        },
        {
            Back = React.createElement(
                View,
                {tag = "auto-xy", LayoutOrder = 1},
                {
                    Button = React.createElement(
                        IconButton,
                        {
                            testId = "PeoplePickerHeaderView--back",
                            icon = IconName.ChevronLargeLeft,
                            onActivated = a1.goBack,
                            size = InputSize.Medium,
                            variant = ButtonVariant.Utility,
                        }
                    ),
                }
            ),
            Field = React.createElement(
                View,
                {tag = "fill auto-y", LayoutOrder = 2},
                {
                    Input = React.createElement(
                        SearchInput,
                        {
                            onChanged = a1.onQueryChanged,
                            placeholder = a1.searchPlaceholder,
                            shape = SearchInputShape.Pill,
                            size = InputSize.Medium,
                            text = a1.query,
                            width = UDim.new(1, 0),
                        }
                    ),
                }
            ),
        }
    )
end