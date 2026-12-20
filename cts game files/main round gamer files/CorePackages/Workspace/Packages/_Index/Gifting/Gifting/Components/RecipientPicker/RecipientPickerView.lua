-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Components.RecipientPicker.RecipientPickerView
-- Decompile time: 3.87 ms

local Parent = script:FindFirstAncestor("Gifting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local GiftSheetLayoutView = require(script.Parent.Parent.GiftSheetLayout.GiftSheetLayoutView)
local GiftStateView = require(script.Parent.Parent.GiftState.GiftStateView)
local RecipientRowView = require(script.Parent.RecipientRowView)
local InputSize = Foundation.Enums.InputSize
local SearchInputShape = Foundation.Enums.SearchInputShape
local u35 = {0.93}

return React.memo(function(a1)
    -- Line: 43
    -- upvalues: React (val), RecipientRowView (val), Foundation (val), InputSize (val), SearchInputShape (val)
    -- upvalues: GiftStateView (val), GiftSheetLayoutView (val), u35 (val)
    -- types: a1: table
    return React.createElement(
        GiftSheetLayoutView,
        {
            centerSheetHeight = 1,
            isOpen = a1.isOpen,
            titleText = a1.titleText,
            content = React.createElement(
                Foundation.View,
                {tag = "col gap-medium size-full-0 auto-y"},
                {
                    Search = if not a1.isSearchVisible then
                        nil
                    else
                        React.createElement(
                            Foundation.SearchInput,
                            {
                                testId = "recipient-picker-search",
                                LayoutOrder = 1,
                                text = a1.searchText,
                                placeholder = a1.searchPlaceholder,
                                onChanged = a1.onSearchChanged,
                                size = InputSize.Medium,
                                shape = SearchInputShape.Pill,
                                width = UDim.new(1, 0),
                            }
                        ),
                    SectionTitle = if a1.state then
                        nil
                    else
                        React.createElement(
                            Foundation.Text,
                            {
                                tag = "size-full-0 auto-y text-title-medium text-align-x-left content-emphasis",
                                testId = "recipient-picker-section-title",
                                LayoutOrder = 2,
                                Text = a1.sectionTitle,
                            }
                        ),
                    Body = React.createElement(
                        Foundation.View,
                        {tag = "col size-full-0 auto-y", LayoutOrder = 3},
                        {
                            State = if not a1.state then
                                nil
                            else
                                React.createElement(GiftStateView, a1.state),
                            RecipientList = if a1.state then
                                nil
                            else
                                React.createElement(
                                    Foundation.View,
                                    {tag = "col size-full-0 auto-y", LayoutOrder = 1},
                                    (React.useMemo(
                                        function()
                                            -- Line: 44
                                            -- upvalues: a1 (val), React (upval), RecipientRowView (upval)
                                            local v1
                                            local v2 = {}

                                            for i, j in a1.rows do
                                                v1 = ("Recipient_%*"):format(j.userId)
                                                v2[v1] = (React.createElement(
                                                    RecipientRowView,
                                                    {
                                                        userId = j.userId,
                                                        displayName = j.displayName,
                                                        username = j.username,
                                                        isAvailable = j.isAvailable,
                                                        unavailableLabel = a1.unavailableLabel,
                                                        avatarBackgroundStyle = a1.avatarBackgroundStyle,
                                                        onActivated = function() -- Line: 54; upvalues: a1 (upval), j (val)
                                                            a1.onRecipientSelected(j.userId)
                                                        end,
                                                        LayoutOrder = i,
                                                    }
                                                ))
                                            end

                                            return v2
                                        end,
                                        {
                                            a1.rows,
                                            a1.avatarBackgroundStyle,
                                            a1.onRecipientSelected,
                                            a1.unavailableLabel,
                                        }
                                    ))
                                ),
                        }
                    ),
                }
            ),
            snapPoints = u35,
            onClose = a1.onClose,
        }
    )
end)