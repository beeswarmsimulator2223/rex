-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.UserPicker.UserPickerList
-- Decompile time: 4.21 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UserPickerRow = require(script.Parent.UserPickerRow)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local List = Foundation.List
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local InputSize = Foundation.Enums.InputSize
local Radius = Foundation.Enums.Radius

local function trim(a1) -- Line: 41; types: a1: string
    return (string.gsub(a1, "^%s*(.-)%s*$", "%1"))
end

local function renderSkeletonRow(a1, a2)
    -- Line: 47
    -- upvalues: React (val), View (val), Skeleton (val), Radius (val)
    -- types: a1: number, a2: string
    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-medium size-full-0 auto-y padding-y-small",
            LayoutOrder = a1,
            testId = a2,
        },
        {
            Avatar = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 1,
                    Size = UDim2.fromOffset(36, 36),
                    radius = Radius.Circle,
                }
            ),
            Lines = React.createElement(
                View,
                {LayoutOrder = 2, tag = "col fill gap-small auto-y"},
                {
                    Title = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 1,
                            Size = UDim2.new(0.5, 0, 0, 12),
                            radius = Radius.Small,
                        }
                    ),
                    Description = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 2,
                            Size = UDim2.new(0.3, 0, 0, 10),
                            radius = Radius.Small,
                        }
                    ),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 76
    -- upvalues: useLocalization (val), LocalizationStrings (val), renderSkeletonRow (val), React (val), View (val)
    -- upvalues: Text (val), UserPickerRow (val), List (val), InputSize (val)
    -- types: a1: table
    local v1, v2
    local noResults = useLocalization({noResults = LocalizationStrings.USER_PICKER_NO_RESULTS}).noResults
    local v3 = a1.testId or "user-picker-list"
    local userIds = a1.userIds

    if #userIds == 0 and a1.isLoading then
        local v4
        v2 = {}

        for i = 1, 6 do
            v4 = ("skeleton-%*"):format(i)
            v2[v4] = (renderSkeletonRow(i, (("%*-skeleton-%*"):format(v3, i))))
        end

        return React.createElement(
            View,
            {
                tag = "col gap-small size-full-0 auto-y",
                LayoutOrder = a1.layoutOrder,
                testId = ("%*-loading"):format(v3),
            },
            v2
        )
    end

    if #userIds == 0 and not a1.isLoading then
        local emptyText = if string.gsub(a1.searchText, "^%s*(.-)%s*$", "%1") == "" then
            a1.emptyText
        else
            noResults

        if emptyText ~= nil then
            return React.createElement(
                View,
                {
                    tag = "col align-x-center size-full-0 auto-y padding-y-xlarge",
                    LayoutOrder = a1.layoutOrder,
                    testId = ("%*-empty"):format(v3),
                },
                {
                    Text = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-body-large text-align-x-center content-muted",
                            Text = emptyText,
                        }
                    ),
                }
            )
        end
    end

    v2 = {}

    for j, k in userIds do
        v1 = ("row-%*"):format(k)
        v2[v1] = (React.createElement(
            UserPickerRow,
            {
                userId = k,
                isSelected = a1.isSelected(k),
                isDisabled = not a1.canSelect(k),
                onToggle = function() -- Line: 121; upvalues: a1 (val), k (val)
                    a1.toggleSelected(k)
                end,
                layoutOrder = j,
                testId = ("%*-user-%*"):format(v3, k),
            }
        ))
    end

    return React.createElement(
        List.Root,
        {
            hasDivider = false,
            isContained = false,
            LayoutOrder = a1.layoutOrder,
            size = InputSize.Medium,
            testId = ("%*-results"):format(v3),
        },
        v2
    )
end