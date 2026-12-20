-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.SelectChatMembers.SelectChatMembers
-- Decompile time: 5.09 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local useTextSizeOffset = UIBlox.Core.Style.useTextSizeOffset
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useDebouncedUserSearch = require(script.Parent.Utils.useDebouncedUserSearch)
local UserCellWithCheckbox = require(script.Parent.UserCellWithCheckbox)
local PaginatedChatMembers = require(script.Parent.PaginatedChatMembers)
local SelectedMembersBar = require(script.Parent.SelectedMembersBar)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local DomLocators = require(AppChat.Utils.DomLocators)

local function renderUserEntry(a1, a2, a3, a4, a5)
    -- Line: 31
    -- upvalues: React (val), Foundation (val), UserCellWithCheckbox (val)
    -- types: a1: string, a2: boolean, a3: table
    local v1 = if not a2 then a1 else "search_" .. a1
    local createElement = React.createElement
    local View = Foundation.View
    local v2 = {
        cellContent = React.createElement(
            UserCellWithCheckbox,
            {style = a4, userId = a1}
        ),
    }
    local v3 = a3.isDebugEnabled
        and React.createElement(
            Foundation.Text,
            {tag = "auto-xy position-bottom-right anchor-bottom-right", Text = a1}
        )
        or nil
    v2.debugId = v3

    return createElement(
        View,
        {tag = "size-full-0 auto-y", key = v1},
        v2
    )
end

return React.memo(function(a1)
    -- Line: 57
    -- upvalues: useLocalization (val), useStyle (val), useTextSizeOffset (val), useDebouncedUserSearch (val)
    -- upvalues: React (val), renderUserEntry (val), Foundation (val), SelectedMembersBar (val)
    -- upvalues: FFlagDebugAppChatEnableDomLocators (val), DomLocators (val), PaginatedChatMembers (val)
    -- types: a1: table
    local v1 = useLocalization({suggested = "Feature.Friends.Label.Suggested"})
    local u5 = useStyle()
    local u7 = useTextSizeOffset()
    local v2, u11, v3 = useDebouncedUserSearch(a1.conversation)
    local u16 = React.useRef(nil)
    local v4 = {u11}
    local v5 = React.useCallback(
        function() -- Line: 65; upvalues: u11 (val), u16 (val)
            u11("")

            if u16 and u16.current then
                u16.current.focus()
            end
        end,
        v4
    )
    local u24 = v3 ~= ""
    local useCallback_2 = React.useCallback
    local v6 = {a1.isDebugEnabled, u24, u5, u7}
    v4 = useCallback_2(
        function(a1_2)
            -- Line: 75
            -- upvalues: renderUserEntry (upval), u24 (val), a1 (val), u5 (val), u7 (val)
            -- types: a1_2: table
            return renderUserEntry(
                a1_2.item,
                u24,
                {isDebugEnabled = a1.isDebugEnabled},
                u5,
                u7
            )
        end,
        v6
    )
    local shouldShowSelectChatMembersBar = a1.shouldShowSelectChatMembersBar
    local createElement = React.createElement
    local View = Foundation.View
    local v7 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v8 = {}
    local v9 = shouldShowSelectChatMembersBar
        and React.createElement(
            SelectedMembersBar,
            {LayoutOrder = 1}
        )
        or nil
    v8.selectedMembersBar = v9
    v8.searchBar = React.createElement(
        Foundation.TextInput,
        {
            tag = "size-full-0 auto-y",
            LayoutOrder = 2,
            label = "",
            leadingIcon = "icons/actions/friend_sort/search_people",
            text = v3,
            width = UDim.new(1, 0),
            placeholder = a1.searchFriendsText,
            onChanged = u11,
            iconTrailing = if not u24 then
                nil
            else
                {name = Foundation.Enums.IconName.CircleX, onActivated = v5},
            textBoxRef = u16,
            testId = if not FFlagDebugAppChatEnableDomLocators then
                nil
            else
                DomLocators.selectChatMembersSearchInput(v3),
        }
    )
    v7.TopSection = createElement_2(
        View_2,
        {tag = "col size-full-0 auto-y gap-small padding-x-medium", LayoutOrder = 1},
        v8
    )
    v7.friendsList = React.createElement(
        Foundation.View,
        {LayoutOrder = 3, tag = "size-full-0 fill"},
        {
            paginatedFriendsList = React.createElement(
                PaginatedChatMembers,
                {
                    userIds = if not u24 then a1.friendIds else v2,
                    renderItem = v4,
                    fetchMoreFriends = if not u24 then a1.fetchMoreFriends else nil,
                    headerText = if not u24 then v1.suggested else nil,
                }
            ),
        }
    )

    return createElement(
        View,
        {tag = "size-full col gap-small bg-surface-0"},
        v7
    )
end)