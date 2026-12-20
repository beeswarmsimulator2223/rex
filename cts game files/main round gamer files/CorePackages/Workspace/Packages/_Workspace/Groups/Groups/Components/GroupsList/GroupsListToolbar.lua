-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupsList.GroupsListToolbar
-- Decompile time: 2.71 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local View = Foundation.View
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local TextKeys = require(Groups.Common.TextKeys)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local useGroupsAnalytics = require(Groups.Hooks.useGroupsAnalytics)
local EventNames = require(Groups.Analytics.EventNames)
local SearchBarWrapper = require(script.Parent.SearchBarWrapper)
local FFlagLuaAppAddTestIdsForArrow = (require(Parent.SharedFlags)).FFlagLuaAppAddTestIdsForArrow

return function(a1)
    -- Line: 27
    -- upvalues: useGroupsWrapperContext (val), useGroupsAnalytics (val), useLocalization (val), TextKeys (val)
    -- upvalues: React (val), EventNames (val), View (val), SearchBarWrapper (val), Button (val)
    -- upvalues: FFlagLuaAppAddTestIdsForArrow (val), ButtonVariant (val), InputSize (val)
    -- types: a1: table
    local u2 = useGroupsWrapperContext()
    local u4 = useGroupsAnalytics()
    local v1 = useLocalization({
        searchPlaceholder = TextKeys.LabelSearchMyGroups,
        createGroup = TextKeys.ActionCreateGroup,
    })

    return React.createElement(
        View,
        {tag = "col size-full-0 auto-y align-x-left gap-medium", LayoutOrder = a1.layoutOrder},
        {
            Search = React.createElement(
                SearchBarWrapper,
                {
                    LayoutOrder = 1,
                    placeholderText = a1.searchPlaceholder or v1.searchPlaceholder,
                    onTextChanged = a1.onSearchTextChanged,
                }
            ),
            CreateGroupButton = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "col",
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                },
                {
                    Button = React.createElement(
                        Button,
                        {
                            testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--communities-list-button-create",
                            text = v1.createGroup,
                            variant = ButtonVariant.Standard,
                            size = InputSize.Medium,
                            width = UDim.new(1, 0),
                            isDisabled = a1.canCreateGroup == false,
                            onActivated = React.useCallback(
                                function() -- Line: 37; upvalues: u4 (val), EventNames (upval), u2 (val)
                                    u4.fireAnalyticsEvent(EventNames.GroupsListCreateGroupClicked)
                                    u2.navigateTo.createGroup()
                                end,
                                {u2.navigateTo.createGroup, u4}
                            ),
                        }
                    ),
                }
            ),
        }
    )
end