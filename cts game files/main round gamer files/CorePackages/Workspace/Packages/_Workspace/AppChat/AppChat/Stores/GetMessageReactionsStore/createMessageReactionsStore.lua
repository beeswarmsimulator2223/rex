-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetMessageReactionsStore.createMessageReactionsStore
-- Decompile time: 2.23 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
require(Parent.AppChatNetworking)

local DataHydration = require(Parent.DataHydration)
require(Parent.Signals)

local u15 = {}

return function() -- Line: 35; upvalues: DataHydration (val), u15 (val)
    local u2 = DataHydration.createDataCache()
    local u3 = {}

    return {
        getMessageReactions = function(a1, a2) -- Line: 41; upvalues: u2 (val); types: a1: string
            return u2.getItem(a1).data(a2)
        end,
        hasMessageReactions = function(a1) -- Line: 45; upvalues: u3 (val), u2 (val); types: a1: string
            local v1 = false

            if u3[a1] ~= nil then
                v1 = u2.getItem(a1).data(false) ~= nil
            end

            return v1
        end,
        ingestMessageReactions = function(a1) -- Line: 52; upvalues: u2 (val), u15 (upval), u3 (val); types: a1: table
            local id_2, reactions, v1, v2
            local v3 = {}
            local v4 = nil
            local v5 = nil

            for i, j in a1, v4, v5 do
                v1 = u2.getItem(j.id).data(false)
                id_2 = j.id
                v2 = {}
                reactions = j.reactions or u15
                v2.reactions = reactions
                v2.pending = if not v1 then nil else v1.pending
                v3[id_2] = v2
                u3[j.id] = true
            end

            u2.replaceItems(v3)
        end,
        setPendingReaction = function(a1, a2) -- Line: 66; upvalues: u2 (val), u15 (upval), u3 (val); types: a1: string, a2: table?
            local v1 = u2.getItem(a1).data(false)

            if v1 == nil and a2 == nil then
                return
            end

            u2.replaceItem(
                a1,
                {reactions = if not v1 then u15 else v1.reactions, pending = a2}
            )

            u3[a1] = true
        end,
        setConfirmedReactions = function(a1, a2) -- Line: 79; upvalues: u2 (val); types: a1: string, a2: table
            local v1 = u2.getItem(a1).data(false)

            if v1 == nil then
                return
            end

            u2.replaceItem(
                a1,
                {reactions = a2, pending = v1.pending}
            )
        end,
        evictMessageReactions = function(a1) -- Line: 90; upvalues: u3 (val), u2 (val); types: a1: table
            local v1
            local v2 = nil
            local v3 = nil

            for i, j in a1, v2, v3 do
                v1 = false

                if u3[j] ~= nil then
                    v1 = u2.getItem(j).data(false) ~= nil
                end

                if v1 then
                    u2.replaceItem(j, nil)
                end
            end
        end,
        clear = u2.clear,
        dispose = u2.dispose,
    }
end