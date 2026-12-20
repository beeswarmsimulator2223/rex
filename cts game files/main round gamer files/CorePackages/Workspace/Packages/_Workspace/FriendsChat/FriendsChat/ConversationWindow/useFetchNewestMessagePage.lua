-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.useFetchNewestMessagePage
-- Decompile time: 3.96 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local React = require(Parent.React)
local ExpChatShared = require(Parent.ExpChatShared)
local fetchMessagePage = require(Parent.AppChat.fetchMessagePage)
local fetchOlderMessages = require(Parent.AppChat.fetchOlderMessages)
local GetConversationMessageListStore = require(Parent.AppChat.GetConversationMessageListStore)
local FFlagFriendsChatPaginateOlderMessages = require(FriendsChat.Flags.FFlagFriendsChatPaginateOlderMessages)
local u33 = ExpChatShared.Logger:new(script.Name)

local function hasStartedPagination(a1)
    -- Line: 24
    -- upvalues: GetConversationMessageListStore (val)
    -- types: a1: string
    local v1 = GetConversationMessageListStore(false).getMetadata(a1, false)
    local isLoading = false

    if v1 ~= nil then
        isLoading = v1.isLoading

        if not isLoading then
            isLoading = true

            if v1.nextPageCursor == nil then
                isLoading = v1.fetchedOldest
            end
        end
    end

    return isLoading
end

return function(a1, a2, a3)
    -- Line: 32
    -- upvalues: React (val), FFlagFriendsChatPaginateOlderMessages (val), GetConversationMessageListStore (val)
    -- upvalues: fetchOlderMessages (val), fetchMessagePage (val), u33 (val)
    -- types: a1: string, a2: boolean, a3: boolean
    local v1, u7 = React.useState(nil)
    local v2 = {a1, a2, a3}

    React.useEffect(
        function()
            -- Line: 39
            -- upvalues: a2 (val), FFlagFriendsChatPaginateOlderMessages (upval), a1 (val)
            -- upvalues: GetConversationMessageListStore (upval), fetchOlderMessages (upval), fetchMessagePage (upval)
            -- upvalues: u33 (upval), a3 (val), u7 (val)
            local v1

            if not a2 then
                return
            end

            local u1 = false

            if not FFlagFriendsChatPaginateOlderMessages then
                v1 = fetchMessagePage(a1, nil)
            else
                local v2 = a1
                local v3 = GetConversationMessageListStore(false).getMetadata(v2, false)
                local isLoading = false

                if v3 ~= nil then
                    isLoading = v3.isLoading

                    if not isLoading then
                        isLoading = true

                        if v3.nextPageCursor == nil then
                            isLoading = v3.fetchedOldest
                        end
                    end
                end

                v1 = if isLoading then fetchMessagePage(a1, nil) else fetchOlderMessages(a1)
            end

            ;(v1:catch(function(a1_2) -- Line: 48; upvalues: u1 (ref), u33 (upval), a1 (upval)
                if not u1 then
                    u33:warning((("Failed to fetch conversation messages for %*: %*"):format(a1, (tostring(a1_2)))))
                end
            end)):finally(function() -- Line: 53; upvalues: u1 (ref), a3 (upval), u7 (upval), a1 (upval)
                if not u1 and a3 then
                    u7(a1)
                end
            end)

            return function() -- Line: 58; upvalues: u1 (ref)
                u1 = true
            end
        end,
        v2
    )

    return not a2 or not a3 or v1 == a1
end