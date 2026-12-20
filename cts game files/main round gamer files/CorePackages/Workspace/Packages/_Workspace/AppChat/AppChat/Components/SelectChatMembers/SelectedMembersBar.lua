-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.SelectChatMembers.SelectedMembersBar
-- Decompile time: 3.16 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local FriendCountLabel = require(script.Parent.FriendCountLabel)
local MemberEntry = require(script.Parent.MemberEntry)
local GetSelectedUsersStore = require(AppChat.Stores.GetSelectedUsersStore)

return React.memo(function(a1)
    -- Line: 20
    -- upvalues: useStyle (val), React (val), GetSelectedUsersStore (val), useSignalState (val), MemberEntry (val)
    -- upvalues: Foundation (val), FriendCountLabel (val)
    -- types: a1: table
    local u2 = useStyle()
    local u6 = React.useRef(nil)
    local u13 = useSignalState((GetSelectedUsersStore(false)).getMaxSize())
    local v1 = {u13}
    local v2 = React.useMemo(
        function() -- Line: 27; upvalues: u13 (val), React (upval), MemberEntry (upval), u2 (val)
            local v1
            local v2 = {}

            for i = 1, u13 do
                v1 = ("user-%*"):format(i)
                v2[v1] = (React.createElement(
                    MemberEntry,
                    {index = i, style = u2}
                ))
            end

            return v2
        end,
        v1
    )
    local v3 = {u6}

    React.useEffect(
        function() -- Line: 39; upvalues: u6 (val)
            if u6.current then
                u6.current.ScrollBarThickness = 0
                u6.current.Selectable = false
            end
        end,
        v3
    )

    return React.createElement(
        Foundation.View,
        {
            tag = "row size-full-0 auto-y flex-y-fill padding-x-small gap-medium",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            FriendCountContainer = React.createElement(
                Foundation.View,
                {tag = "auto-xy padding-y-small", LayoutOrder = 1},
                {FriendCount = React.createElement(FriendCountLabel)}
            ),
            UserScrollBar = React.createElement(
                Foundation.ScrollView,
                {
                    tag = "fill auto-y",
                    LayoutOrder = 2,
                    scroll = {
                        scrollBarVisibility = Foundation.Enums.ScrollBarVisibility.None,
                        ScrollingDirection = Enum.ScrollingDirection.X,
                        AutomaticCanvasSize = Enum.AutomaticSize.XY,
                    },
                    scrollingFrameRef = u6,
                },
                React.createElement(
                    Foundation.View,
                    {tag = "row size-full padding-x-xsmall gap-medium align-y-center"},
                    v2
                )
            ),
        }
    )
end)