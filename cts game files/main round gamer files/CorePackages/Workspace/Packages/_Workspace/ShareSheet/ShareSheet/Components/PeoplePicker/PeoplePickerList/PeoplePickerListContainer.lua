-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.PeoplePicker.PeoplePickerList.PeoplePickerListContainer
-- Decompile time: 5.01 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local PeoplePickerEmptyState = require(script.Parent.PeoplePickerEmptyState)
local PeoplePickerVirtualizedList = require(script.Parent.PeoplePickerVirtualizedList)
local usePeoplePickerListViewModel = require(script.Parent.usePeoplePickerListViewModel)

require(ShareSheet.Components.PeoplePicker.usePeoplePickerPagination)

local View = Foundation.View

return function(a1)
    -- Line: 22
    -- upvalues: usePeoplePickerListViewModel (val), React (val), View (val), PeoplePickerVirtualizedList (val)
    -- upvalues: PeoplePickerEmptyState (val)
    local v1 = usePeoplePickerListViewModel(a1)
    return React.createElement(
        View,
        {
            testId = "share-sheet-people-picker-list",
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.fromScale(1, 1),
        },
        {
            List = React.createElement(
                PeoplePickerVirtualizedList,
                {
                    scrollResetQuery = a1.scrollResetQuery,
                    items = v1.items,
                    onConversationActivated = a1.onConversationActivated,
                    paginationProps = a1.paginationProps,
                    skeletonCount = v1.skeletonCount,
                }
            ),
            EmptyState = if not v1.shouldShowEmptyState then
                nil
            else
                React.createElement(
                    PeoplePickerEmptyState,
                    {testId = "share-sheet-people-picker-empty-state"}
                ),
        }
    )
end