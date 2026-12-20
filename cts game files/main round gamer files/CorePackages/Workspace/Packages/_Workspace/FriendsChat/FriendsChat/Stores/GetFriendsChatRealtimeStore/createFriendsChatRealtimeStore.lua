-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Stores.GetFriendsChatRealtimeStore.createFriendsChatRealtimeStore
-- Decompile time: 1.85 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 19; upvalues: createSignal (val)
    local v1, u3 = createSignal(false)
    local v2, u7 = createSignal(nil)
    local v3, u11 = createSignal({})

    return {
        getHasEnteredFriendsTab = v1,
        getActiveConversationId = v2,
        getLocalUnreadConversationIds = v3,
        markFriendsTabEntered = function() -- Line: 31; upvalues: u3 (val)
            u3(true)
        end,
        setActiveConversationId = function(a1) -- Line: 35; upvalues: u7 (val); types: a1: string?
            u7(a1)
        end,
        addLocalUnread = function(a1) -- Line: 39; upvalues: u11 (val); types: a1: string
            u11(function(a1_2) -- Line: 40; upvalues: a1 (val)
                if a1_2[a1] then
                    return a1_2
                end

                local v1 = table.clone(a1_2)
                v1[a1] = true

                return v1
            end)
        end,
        clearLocalUnread = function() -- Line: 50; upvalues: u11 (val)
            u11(function(a1) -- Line: 51
                if next(a1) == nil then
                    return a1
                end

                return {}
            end)
        end,
    }
end