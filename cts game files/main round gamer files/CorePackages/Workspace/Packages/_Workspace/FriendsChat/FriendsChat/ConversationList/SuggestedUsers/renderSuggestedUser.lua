-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.SuggestedUsers.renderSuggestedUser
-- Decompile time: 3.10 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)

require(Parent.AppChat.ConversationListTrailingItems)

local FriendRequestRowContainer = require(script.Parent.FriendRequestRow.FriendRequestRowContainer)
local InServerUserRowContainer = require(script.Parent.InServerUserRow.InServerUserRowContainer)
local SuggestedUserRowPlaceholder = require(script.Parent.SuggestedUserRowPlaceholder)

local function ImpressionRowObserver(a1) -- Line: 19; upvalues: React (val); types: a1: table
    local u4 = React.useRef(a1.onRowMounted)
    u4.current = a1.onRowMounted

    React.useEffect(
        function() -- Line: 23; upvalues: u4 (val)
            u4.current()
        end,
        {}
    )

    return a1.children
end

local function wrapWithImpressionObserver(a1, a2)
    -- Line: 30
    -- upvalues: React (val), ImpressionRowObserver (val)
    -- types: a2: function?
    if a2 == nil then
        return a1
    end

    return React.createElement(
        ImpressionRowObserver,
        {onRowMounted = a2},
        a1
    )
end

return function(a1, a2, a3)
    -- Line: 39
    -- upvalues: React (val), SuggestedUserRowPlaceholder (val), wrapWithImpressionObserver (val)
    -- upvalues: FriendRequestRowContainer (val), InServerUserRowContainer (val)
    -- types: a2: function?, a3: function?
    if a1.kind == "suggestedUserPlaceholder" then
        return React.createElement(SuggestedUserRowPlaceholder)
    end

    if a1.source ~= "friendRequest" then
        return wrapWithImpressionObserver(
            React.createElement(
                InServerUserRowContainer,
                {userId = a1.userId, onConversationActivated = a2}
            ),
            a3
        )
    end

    if a1.request == nil then
        return nil
    end

    return wrapWithImpressionObserver(
        React.createElement(
            FriendRequestRowContainer,
            {request = a1.request, onConversationActivated = a2}
        ),
        a3
    )
end