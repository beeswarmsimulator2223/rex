-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetMessageReactionsViewModelStore.createMessageReactionsViewModelStore
-- Decompile time: 18.53 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(Parent.AppChatNetworking)

local Dash = require(Parent.Dash)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore

require(Parent.Reactions)

local Signals = require(Parent.Signals)
local GetEmojiSetsStore = require(AppChat.Stores.GetEmojiSetsStore)
local applyPendingReaction = require(script.Parent.applyPendingReaction)

require(script.Parent.Parent.GetMessageReactionsStore.createMessageReactionsStore)

local u38 = {}
local u39 = {}

local function areReactorsEqual(a1, a2) -- Line: 32; upvalues: u39 (val), Dash (val)
    local reactors_2 = if not a1.reactions_page then u39 else a1.reactions_page.reactors
    local reactors = if not a2.reactions_page then u39 else a2.reactions_page.reactors
    local v1 = false

    if #reactors_2 == #reactors then
        v1 = Dash.all(
            reactors_2,
            function(a1, a2) -- Line: 36; upvalues: reactors (val); types: a2: number
                local v1 = reactors[a2]
                local v2 = false

                if a1.user_id == v1.user_id then
                    v2 = a1.reacted_at == v1.reacted_at
                end

                return v2
            end
        )
    end

    return v1
end

local function areReactionListsEqual(a1, a2)
    -- Line: 42
    -- upvalues: Dash (val), areReactorsEqual (val)
    -- types: a1: table, a2: table
    local v1 = false

    if #a1 == #a2 then
        v1 = Dash.all(
            a1,
            function(a1, a2_2) -- Line: 44; upvalues: a2 (val), areReactorsEqual (upval); types: a2_2: number
                local v1 = a2[a2_2]
                local v2 = false

                if a1.emote_id == v1.emote_id then
                    v2 = false

                    if a1.count == v1.count then
                        v2 = false

                        if a1.has_user_reacted == v1.has_user_reacted then
                            v2 = areReactorsEqual(a1, v1)
                        end
                    end
                end

                return v2
            end
        )
    end

    return v1
end

return function(a1)
    -- Line: 53
    -- upvalues: Signals (val), u38 (val), LocalUserIdStore (val), applyPendingReaction (val)
    -- upvalues: areReactionListsEqual (val), GetEmojiSetsStore (val), Dash (val)
    local u1 = {}
    local u2 = {}
    local u3 = {}

    return {
        getDisplayReactions = function(a1_2)
            -- Line: 61
            -- upvalues: u1 (val), Signals (upval), a1 (val), u38 (upval), LocalUserIdStore (upval)
            -- upvalues: applyPendingReaction (upval), areReactionListsEqual (upval)
            -- types: a1_2: string
            local v1 = u1[a1_2]

            if v1 ~= nil then
                return v1
            end

            local v2 = Signals.createComputed(
                function(a1_3)
                    -- Line: 67
                    -- upvalues: a1 (upval), a1_2 (val), u38 (upval), LocalUserIdStore (upval)
                    -- upvalues: applyPendingReaction (upval)
                    local v1 = a1.getMessageReactions(a1_2, a1_3)

                    if v1 == nil then
                        return u38
                    end

                    return applyPendingReaction(v1, (tonumber((LocalUserIdStore.getCurrentUserId(a1_3)))))
                end,
                areReactionListsEqual
            )
            u1[a1_2] = v2

            return v2
        end,
        getReactionCounts = function(a1_2)
            -- Line: 81
            -- upvalues: u2 (val), u1 (val), Signals (upval), a1 (val), u38 (upval), LocalUserIdStore (upval)
            -- upvalues: applyPendingReaction (upval), areReactionListsEqual (upval), GetEmojiSetsStore (upval)
            -- upvalues: Dash (upval)
            -- types: a1_2: string
            local u12
            local v1 = u2[a1_2]

            if v1 ~= nil then
                return v1
            end

            local v2 = u1[a1_2]

            if v2 == nil then
                local v3 = Signals.createComputed(
                    function(a1_3)
                        -- Line: 67
                        -- upvalues: a1 (upval), a1_2 (val), u38 (upval), LocalUserIdStore (upval)
                        -- upvalues: applyPendingReaction (upval)
                        local v1 = a1.getMessageReactions(a1_2, a1_3)

                        if v1 == nil then
                            return u38
                        end

                        return applyPendingReaction(v1, (tonumber((LocalUserIdStore.getCurrentUserId(a1_3)))))
                    end,
                    areReactionListsEqual
                )
                u1[a1_2] = v3
                u12 = v3
            else
                u12 = v2
            end

            v2 = Signals.createComputed(
                function(a1) -- Line: 88; upvalues: GetEmojiSetsStore (upval), u12 (val)
                    local v1
                    local v2 = GetEmojiSetsStore(a1)
                    local v3 = {}
                    local v4 = false

                    for i, j in u12(a1) do
                        v1 = v2.getReactionType(j.emote_id, a1)

                        if v1 ~= nil and 0 < j.count then
                            v3[v1] = (v3[v1] or 0) + j.count
                            v4 = true
                        end
                    end

                    if v4 then
                        return v3
                    end

                    return nil
                end,
                Dash.shallowEqual
            )
            u2[a1_2] = v2

            return v2
        end,
        getHasReactions = function(a1_2)
            -- Line: 107
            -- upvalues: u3 (val), u2 (val), u1 (val), Signals (upval), a1 (val), u38 (upval), LocalUserIdStore (upval)
            -- upvalues: applyPendingReaction (upval), areReactionListsEqual (upval), GetEmojiSetsStore (upval)
            -- upvalues: Dash (upval)
            -- types: a1_2: string
            local u25
            local v1 = u3[a1_2]

            if v1 ~= nil then
                return v1
            end

            local v2 = u2[a1_2]

            if v2 == nil then
                local u15
                local v3 = u1[a1_2]

                if v3 == nil then
                    local v4 = Signals.createComputed(
                        function(a1_3)
                            -- Line: 67
                            -- upvalues: a1 (upval), a1_2 (val), u38 (upval), LocalUserIdStore (upval)
                            -- upvalues: applyPendingReaction (upval)
                            local v1 = a1.getMessageReactions(a1_2, a1_3)

                            if v1 == nil then
                                return u38
                            end

                            return applyPendingReaction(v1, (tonumber((LocalUserIdStore.getCurrentUserId(a1_3)))))
                        end,
                        areReactionListsEqual
                    )
                    u1[a1_2] = v4
                    u15 = v4
                else
                    u15 = v3
                end

                v3 = Signals.createComputed(
                    function(a1) -- Line: 88; upvalues: GetEmojiSetsStore (upval), u15 (val)
                        local v1
                        local v2 = GetEmojiSetsStore(a1)
                        local v3 = {}
                        local v4 = false

                        for i, j in u15(a1) do
                            v1 = v2.getReactionType(j.emote_id, a1)

                            if v1 ~= nil and 0 < j.count then
                                v3[v1] = (v3[v1] or 0) + j.count
                                v4 = true
                            end
                        end

                        if v4 then
                            return v3
                        end

                        return nil
                    end,
                    Dash.shallowEqual
                )
                u2[a1_2] = v3
                u25 = v3
            else
                u25 = v2
            end

            v2 = Signals.createComputed(function(a1) -- Line: 114; upvalues: u25 (val)
                return u25(a1) ~= nil
            end)
            u3[a1_2] = v2

            return v2
        end,
        evictMessages = function(a1) -- Line: 122; upvalues: u1 (val), u2 (val), u3 (val); types: a1: table
            for i, j in a1 do
                u1[j] = nil
                u2[j] = nil
                u3[j] = nil
            end
        end,
    }
end