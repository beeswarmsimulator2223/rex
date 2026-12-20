-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ReactionsUserList.ReactionsUserList.Components.ReactionsUserListSheet
-- Decompile time: 3.51 ms

local ReactionsUserList_2 = script:FindFirstAncestor("ReactionsUserList")
local Parent = ReactionsUserList_2.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local ReactionsUserList = require(ReactionsUserList_2.Components.ReactionsUserList)
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior
local u32 = {}
u32[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u32[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 36
    -- upvalues: React (val), FocusNavigationEventNameEnum (val), InputHandlers (val), useFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u32 (val), useDefaultFocusBehavior (val), Sheet (val)
    -- upvalues: Text (val), View (val), ReactionsUserList (val)
    local u4 = React.useRef(nil)
    local v1, v2 = useDefaultFocusBehavior(
        (useFocusRoot({
            isAutoFocusRoot = true,
            shouldRestoreFocus = false,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            eventMap = u32,
            eventHandlers = React.useMemo(
                function()
                    -- Line: 39
                    -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u4 (val)
                    local v1 = {}
                    v1[FocusNavigationEventNameEnum.NavigateBack] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 42; upvalues: u4 (upval)
                            if u4.current then
                                u4.current.close()
                            end

                            a1:cancel()
                        end),
                    }

                    return v1
                end,
                {}
            ),
        }))
    )

    return React.createElement(
        Sheet.Root,
        {
            preferCenterSheet = true,
            isOpen = a1.isOpen,
            onClose = a1.onClose,
            sheetRef = u4,
            ref = v2,
        },
        {
            Header = React.createElement(
                Sheet.Header,
                {hasCloseAffordance = true},
                {
                    Title = React.createElement(
                        Text,
                        {tag = "auto-xy text-heading-small content-emphasis", Text = a1.title}
                    ),
                }
            ),
            Content = React.createElement(
                Sheet.Content,
                nil,
                {
                    DefaultFocus = React.createElement(
                        View,
                        {tag = "size-full-0 auto-y", ref = v1},
                        {
                            UserList = React.createElement(
                                ReactionsUserList,
                                {
                                    userReactions = a1.userReactions,
                                    localUserId = a1.localUserId,
                                    tapToRemoveText = a1.tapToRemoveText,
                                    onRemoveReaction = a1.onRemoveReaction,
                                    onUserSelected = a1.onUserSelected,
                                    isScrollEnabled = a1.isScrollEnabled,
                                    layoutOrder = a1.layoutOrder,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end