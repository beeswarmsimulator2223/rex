-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useConversationList
-- Decompile time: 3.32 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local GetConversationListStore = require(AppChat.Stores.GetConversationListStore)
local u19 = {oldestConversationIsFetched = false, isFetchingConversations = false}

return function(a1)
    -- Line: 21
    -- upvalues: GetConversationListStore (val), React (val), Signals (val), u19 (val), SignalsReact (val)
    -- types: a1: boolean?
    local u3 = GetConversationListStore(false)
    local u5 = a1 ~= false
    local v1 = {u3, u5}
    local v2 = React.useMemo(
        function() -- Line: 25; upvalues: Signals (upval), u5 (val), u3 (val)
            return Signals.createComputed(function(a1) -- Line: 26; upvalues: u5 (upval), u3 (upval)
                if not u5 then
                    return {}
                end

                return u3.getConversations(a1)
            end)
        end,
        v1
    )
    local v3 = {u3, u5}
    local v4 = React.useMemo(
        function() -- Line: 35; upvalues: Signals (upval), u5 (val), u19 (upval), u3 (val)
            return Signals.createComputed(function(a1) -- Line: 36; upvalues: u5 (upval), u19 (upval), u3 (upval)
                if not u5 then
                    return u19
                end

                return u3.getListStatus(a1)
            end)
        end,
        v3
    )

    return {
        items = SignalsReact.useSignalState(v2),
        listStatus = SignalsReact.useSignalState(v4),
    }
end