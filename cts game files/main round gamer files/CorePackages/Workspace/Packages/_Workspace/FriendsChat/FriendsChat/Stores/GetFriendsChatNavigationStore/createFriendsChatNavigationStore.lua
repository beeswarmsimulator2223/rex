-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Stores.GetFriendsChatNavigationStore.createFriendsChatNavigationStore
-- Decompile time: 2.28 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local GetConversationStore = require(Parent.AppChat.GetConversationStore)

return function() -- Line: 38; upvalues: createSignal (val), Signals (val), GetConversationStore (val)
    local u2, u3 = createSignal(nil)
    local v1, u7 = createSignal(nil)
    local v2, u11 = createSignal(nil)
    local v3, v4 = createSignal(false)
    local u19 = Signals.createComputed(function(a1) -- Line: 47; upvalues: u2 (val), GetConversationStore (upval)
        local v1 = u2(a1)

        if v1 == nil then
            return nil
        end

        if GetConversationStore(a1).getConversation(v1, a1) ~= nil then
            return v1
        end

        return nil
    end)
    local u20 = nil
    local v5 = Signals.createEffect(function(a1) -- Line: 56; upvalues: u2 (val), u19 (val), u20 (ref), u3 (val)
        local v1 = u2(a1)
        local v2 = u19(a1)

        if v2 ~= nil then
            u20 = v2
            return
        end

        if v1 ~= nil and v1 == u20 then
            u20 = nil
            u3(nil)

            return
        end

        u20 = nil
    end)

    return {
        getSelectedConversationId = u2,
        getEffectiveConversationId = u19,
        setSelectedConversationId = u3,
        getFocusInputBarRequestTime = v1,
        requestFocusInputBar = function(a1) -- Line: 74; upvalues: u7 (val); types: a1: number?
            u7(a1 or os.clock())
        end,
        clearFocusInputBarRequest = function() -- Line: 77; upvalues: u7 (val)
            u7(nil)
        end,
        getConversationListFocusRequestTime = v2,
        requestFocusConversationList = function(a1) -- Line: 81; upvalues: u11 (val); types: a1: number?
            u11(a1 or os.clock())
        end,
        clearConversationListFocusRequest = function() -- Line: 84; upvalues: u11 (val)
            u11(nil)
        end,
        getIsInputBarFocused = v3,
        setInputBarFocused = v4,
        cleanup = v5,
    }
end