-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.useConversationListPagination
-- Decompile time: 4.01 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local ExpChatShared = require(Parent.ExpChatShared)
local fetchConversationListPageToSignals = (require(script.Parent.ExpChatConversationListAdapter)).fetchConversationListPageToSignals
local u23 = ExpChatShared.Logger:new(script.Name)

return function(a1, a2)
    -- Line: 22
    -- upvalues: React (val), fetchConversationListPageToSignals (val), u23 (val)
    -- types: a1: boolean, a2: table
    local useCallback = React.useCallback
    local v1 = {a1, a2.isFetchingConversations}
    local v2 = useCallback(
        function() -- Line: 24; upvalues: a1 (val), a2 (val), fetchConversationListPageToSignals (upval), u23 (upval)
            if a1 and a2.isFetchingConversations ~= true then
                (fetchConversationListPageToSignals()):catch(function(a1) -- Line: 29; upvalues: u23 (upval)
                    u23:warning((("Failed to retry FriendsChat conversation list fetch: %*"):format((tostring(a1)))))
                end)
            end
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v3 = {a1, a2.isFetchingConversations, a2.isExhausted, a2.nextCursor}
    local v4 = useCallback_2(
        function() -- Line: 40; upvalues: a1 (val), a2 (val), fetchConversationListPageToSignals (upval), u23 (upval)
            if not a1 then
                return
            end

            if a2.isFetchingConversations ~= true and a2.isExhausted ~= true then
                local nextCursor = a2.nextCursor

                if nextCursor ~= nil and nextCursor ~= "" then
                    (fetchConversationListPageToSignals({cursor = nextCursor})):catch(function(a1)
                        -- Line: 54
                        -- upvalues: u23 (upval)
                        u23:warning((("Failed to fetch next FriendsChat conversation list page: %*"):format((tostring(a1)))))
                    end)
                end
            end
        end,
        v3
    )
    local useEffect = React.useEffect
    local v5 = {a1, a2.error, a2.hasFetchedInitialPage, a2.isFetchingConversations}

    useEffect(
        function() -- Line: 67; upvalues: a1 (val), a2 (val), fetchConversationListPageToSignals (upval), u23 (upval)
            if not a1 or a2.isFetchingConversations == true then
                return nil
            end

            if a2.hasFetchedInitialPage ~= true and a2.error == nil then
                (fetchConversationListPageToSignals()):catch(function(a1) -- Line: 78; upvalues: u23 (upval)
                    u23:warning((("Failed to fetch initial FriendsChat conversation list page: %*"):format((tostring(a1)))))
                end)
                return nil
            end

            return nil
        end,
        v5
    )

    return {loadNext = v4, retryInitialFetch = v2}
end