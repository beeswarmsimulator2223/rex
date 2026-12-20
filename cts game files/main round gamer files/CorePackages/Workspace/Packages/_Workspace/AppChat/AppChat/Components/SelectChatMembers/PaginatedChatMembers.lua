-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.SelectChatMembers.PaginatedChatMembers
-- Decompile time: 2.50 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FlatList = (require(Parent.VirtualizedList)).FlatList
local u21 = game:DefineFastInt("AppChatPerfChatMembersPaginationWindowSize", 2)
local u27 = game:DefineFastInt("AppChatPerfChatMembersPaginationInitialRender", 8)
local u33 = game:DefineFastInt("AppChatPerfChatMembersPaginationOnEndReachedUnits", 1)

local function u34(a1, a2) -- Line: 22
    return (tostring(a1 or a2))
end

local u35 = {ScrollBarThickness = 0, Name = "PaginatedChatMembers", BackgroundTransparency = 1}
local u36 = {BackgroundTransparency = 1}

return React.memo(function(a1)
    -- Line: 35
    -- upvalues: React (val), u21 (val), u27 (val), u33 (val), Foundation (val), FlatList (val), u35 (val), u36 (val)
    -- upvalues: u34 (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    React.useEffect(
        function() -- Line: 38; upvalues: u4 (val)
            if u4.current then
                local v1 = u4.current:getNativeScrollRef()

                if v1 and v1._nativeRef and v1._nativeRef.current then
                    v1._nativeRef.current.Selectable = false
                end
            end
        end,
        {}
    )

    return React.createElement(
        Foundation.View,
        {tag = "size-full col gap-small"},
        {
            Header = if not a1.headerText then
                nil
            else
                React.createElement(
                    Foundation.Text,
                    {
                        tag = "size-full-0 auto-y text-align-x-left text-align-y-bottom text-title-large padding-x-medium",
                        LayoutOrder = 1,
                        Text = a1.headerText,
                    }
                ),
            ListContainer = React.createElement(
                Foundation.View,
                {LayoutOrder = 2, tag = "size-full-0 fill"},
                {
                    List = React.createElement(
                        FlatList,
                        {
                            style = u35,
                            contentContainerStyle = u36,
                            renderItem = a1.renderItem,
                            data = a1.userIds,
                            windowSize = u21,
                            initialNumToRender = u27,
                            onEndReachedThreshold = u33,
                            onEndReached = React.useCallback(
                                function() -- Line: 51; upvalues: a1 (val)
                                    if a1.fetchMoreFriends then
                                        a1.fetchMoreFriends()
                                    end
                                end,
                                {a1.fetchMoreFriends}
                            ),
                            keyExtractor = u34,
                            ref = u4,
                        }
                    ),
                }
            ),
        }
    )
end)