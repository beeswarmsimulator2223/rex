-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PrivateInvitesPicker.PrivateInvitesPickerView
-- Decompile time: 5.14 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local UserPickerList = require(BuildExperience.Components.UserPicker.UserPickerList)
local PrivateInviteAddErrorDialog = require(script.Parent.PrivateInviteAddErrorDialog)
local PrivateInviteAddRejectedDialog = require(script.Parent.PrivateInviteAddRejectedDialog)
local Sheet = Foundation.Sheet
local Button = Foundation.Button
local IconButton = Foundation.IconButton
local SearchInput = Foundation.SearchInput
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 61
    -- upvalues: React (val), View (val), Button (val), ButtonVariant (val), InputSize (val), Sheet (val)
    -- upvalues: IconButton (val), IconName (val), SearchInput (val), UserPickerList (val)
    -- upvalues: PrivateInviteAddErrorDialog (val), PrivateInviteAddRejectedDialog (val)
    -- types: a1: table
    local v1 = a1.testId or "private-invites-picker"
    return React.createElement(
        React.Fragment,
        nil,
        {
            Sheet = React.createElement(
                Sheet.Root,
                {
                    defaultSnapPointIndex = 1,
                    isOpen = a1.isOpen,
                    snapPoints = {1},
                    onClose = a1.onClose,
                    testId = v1,
                },
                {
                    Header = React.createElement(
                        Sheet.Header,
                        {hasCloseAffordance = false},
                        {
                            Back = React.createElement(
                                IconButton,
                                {
                                    LayoutOrder = 1,
                                    isCircular = true,
                                    icon = IconName.ChevronLargeLeft,
                                    onActivated = a1.onRequestClose,
                                    size = InputSize.Medium,
                                    testId = ("%*-back"):format(v1),
                                    variant = ButtonVariant.Utility,
                                }
                            ),
                            Search = React.createElement(
                                View,
                                {LayoutOrder = 2, tag = "fill auto-y"},
                                {
                                    Input = React.createElement(
                                        SearchInput,
                                        {
                                            text = a1.searchText,
                                            onChanged = a1.setSearchText,
                                            placeholder = a1.searchPlaceholder,
                                            width = UDim.new(1, 0),
                                            testId = ("%*-search"):format(v1),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                    Content = React.createElement(
                        Sheet.Content,
                        {scrollingFrameRef = a1.scrollingFrameRef},
                        {
                            List = React.createElement(
                                UserPickerList,
                                {
                                    userIds = a1.userIds,
                                    isLoading = a1.isLoading,
                                    searchText = a1.searchText,
                                    emptyText = a1.emptyText,
                                    isSelected = a1.isSelected,
                                    canSelect = a1.canSelect,
                                    toggleSelected = a1.toggleSelected,
                                    testId = v1,
                                }
                            ),
                        }
                    ),
                    Actions = React.createElement(
                        Sheet.Actions,
                        nil,
                        {
                            Footer = React.createElement(
                                View,
                                {
                                    tag = "col gap-small size-full-0 auto-y",
                                    testId = ("%*-submit"):format(v1),
                                },
                                {
                                    Send = React.createElement(
                                        Button,
                                        {
                                            LayoutOrder = 1,
                                            text = a1.sendButtonText,
                                            onActivated = a1.submit,
                                            isLoading = a1.isSubmitting,
                                            isDisabled = not a1.hasSelection,
                                            variant = ButtonVariant.Emphasis,
                                            size = InputSize.Medium,
                                            width = UDim.new(1, 0),
                                            testId = ("%*-send"):format(v1),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
            AddErrorDialog = if not a1.hasAddError then
                nil
            else
                React.createElement(
                    PrivateInviteAddErrorDialog,
                    {onDismiss = a1.onDismissAddError}
                ),
            AddRejectedDialog = if not (#a1.rejectedInviteUserIds > 0) then
                nil
            else
                React.createElement(
                    PrivateInviteAddRejectedDialog,
                    {
                        rejectedUserIds = a1.rejectedInviteUserIds,
                        onDismiss = a1.onDismissRejectedInvite,
                    }
                ),
        }
    )
end