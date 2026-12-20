-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Stores.createContentReactionsStore
-- Decompile time: 12.53 ms

local Parent = (script:FindFirstAncestor("SduiSharedContent")).Parent
local DataHydration = require(Parent.DataHydration)

require(script.Parent.ContentReactionsStoreTypes)

local function areReactionsEqual(a1, a2) -- Line: 11
    local v1 = false

    if a1.emoteId == a2.emoteId then
        v1 = false

        if a1.reactionType == a2.reactionType then
            v1 = false

            if a1.reactionCount == a2.reactionCount then
                v1 = a1.hasUserAppliedReaction == a2.hasUserAppliedReaction
            end
        end
    end

    return v1
end

local function areReactionListsEqual(a1, a2) -- Line: 18; types: a1: table, a2: table
    local v1, v2

    if #a1 ~= #a2 then
        return false
    end

    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v2 = a2[i]
        v1 = false

        if j.emoteId == v2.emoteId then
            v1 = false

            if j.reactionType == v2.reactionType then
                v1 = false

                if j.reactionCount == v2.reactionCount then
                    v1 = j.hasUserAppliedReaction == v2.hasUserAppliedReaction
                end
            end
        end

        if not v1 then
            return false
        end
    end

    return true
end

local function isSettledOnServer(a1, a2) -- Line: 30; types: a1: table
    for i, j in a1 do
        if j.emoteId == a2.emoteId then
            return j.hasUserAppliedReaction == a2.hasUserAppliedReaction
        end
    end

    return not a2.hasUserAppliedReaction
end

local function reconcile(a1, a2) -- Line: 39; upvalues: areReactionListsEqual (val); types: a2: table
    local v1

    if a1 == nil then
        return {serverReactions = a2, emotes = {}}
    end

    if areReactionListsEqual(a1.serverReactions, a2) then
        return a1
    end

    local v2 = {}

    for i, j in a1.emotes do
        if j.isPending then
            v1 = {isPending = true, reaction = j.reaction, addedAt = j.addedAt}
            v2[i] = v1
        end
    end

    return {serverReactions = a2, emotes = v2}
end

local function resolve(a1) -- Line: 67
    local v1
    local v2 = {}
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in a1.serverReactions, v4, v5 do
        v3[j.emoteId] = true
        v1 = v6.emotes[j.emoteId]

        table.insert(v2, if not v1 then j else v1.reaction)
    end

    local v7 = {}

    for k, n in v6.emotes do
        if not v3[k] and n.reaction.hasUserAppliedReaction then
            table.insert(v7, n)
        end
    end

    table.sort(
        v7,
        function(a1, a2) -- Line: 82
            return a1.addedAt < a2.addedAt
        end
    )

    for m, i5 in v7 do
        table.insert(v2, i5.reaction)
    end

    return v2
end

local function getNextAddedAt(a1) -- Line: 91; types: a1: table
    local v1 = 1

    for i, j in a1 do
        v1 = math.max(v1, j.addedAt + 1)
    end

    return v1
end

local function applyReaction(a1, a2, a3) -- Line: 99
    local addedAt_2
    local emoteId = a3.emoteId
    local v1 = a1.emotes[emoteId]
    local v2 = table.clone(a1.emotes)
    local v3 = {isPending = true, reaction = a3, restore = a2}

    if not v1 then
        addedAt_2 = 1

        for i, j in a1.emotes do
            addedAt_2 = math.max(addedAt_2, j.addedAt + 1)
        end
    else
        addedAt_2 = v1.addedAt
    end

    v3.addedAt = addedAt_2
    v2[emoteId] = v3

    return {serverReactions = a1.serverReactions, emotes = v2}
end

local function settleReaction(a1, a2, a3) -- Line: 115; types: a2: string, a3: boolean
    local v1 = a1.emotes[a2]

    if v1 ~= nil and v1.isPending then
        local v2
        local reaction = if not a3 then v1.restore else v1.reaction

        if a3 and v1.restore == nil then
            local serverReactions = a1.serverReactions
            local reaction_2 = v1.reaction

            for i, j in serverReactions do
                if j.emoteId == reaction_2.emoteId then
                    if j.hasUserAppliedReaction == reaction_2.hasUserAppliedReaction then
                        reaction = nil
                    end

                    v2 = table.clone(a1.emotes)

                    if not reaction then
                        v2[a2] = nil
                    else
                        v2[a2] = {isPending = false, reaction = reaction, addedAt = v1.addedAt}
                    end

                    return {serverReactions = a1.serverReactions, emotes = v2}
                end
            end

            if not reaction_2.hasUserAppliedReaction then
                reaction = nil
            end
        end

        v2 = table.clone(a1.emotes)

        if not reaction then
            v2[a2] = nil
        else
            v2[a2] = {isPending = false, reaction = reaction, addedAt = v1.addedAt}
        end

        return {serverReactions = a1.serverReactions, emotes = v2}
    end

    return a1
end

return function()
    -- Line: 142
    -- upvalues: DataHydration (val), resolve (val), reconcile (val), settleReaction (val), applyReaction (val)
    local u2 = DataHydration.createDataCache()

    local function getStoredReactions(a1) -- Line: 149; upvalues: u2 (val); types: a1: string
        return u2.getItem(a1).data(false)
    end

    local function settle(a1, a2, a3)
        -- Line: 177
        -- upvalues: u2 (val), settleReaction (upval)
        -- types: a1: string, a2: string, a3: boolean
        local v1 = u2.getItem(a1).data(false)

        if v1 then
            u2.replaceItem(a1, (settleReaction(v1, a2, a3)))
        end
    end

    return {
        getContentReactions = function(a1) -- Line: 145; upvalues: u2 (val); types: a1: string
            return (u2.getItem(a1))
        end,
        getReactions = function(a1, a2)
            -- Line: 153
            -- upvalues: u2 (val), resolve (upval), reconcile (upval)
            -- types: a1: string, a2: table
            local v1 = u2.getItem(a1).data(false)

            if v1 == nil then
                return a2
            end

            return (resolve((reconcile(v1, a2))))
        end,
        isReactionPending = function(a1, a2) -- Line: 161; upvalues: u2 (val); types: a1: string, a2: string
            local v1 = u2.getItem(a1).data(false)
            local v2 = if not v1 then nil else v1.emotes[a2]
            local isPending = false

            if v2 ~= nil then
                isPending = v2.isPending
            end

            return isPending
        end,
        reconcileReactions = function(a1, a2) -- Line: 167; upvalues: u2 (val), reconcile (upval); types: a1: string, a2: table
            local v1 = u2.getItem(a1).data(false)

            if v1 then
                local v2 = reconcile(v1, a2)

                if v2 ~= v1 then
                    u2.replaceItem(a1, v2)
                end
            end
        end,
        updateReaction = function(a1, a2, a3, a4, a5)
            -- Line: 184
            -- upvalues: u2 (val), applyReaction (upval), reconcile (upval), settleReaction (upval)
            -- types: a1: string, a2: table
            local emoteId = a4.emoteId
            u2.replaceItem(a1, (applyReaction(reconcile(u2.getItem(a1).data(false), a2), a3, a4)))

            a5:andThen(
                function() -- Line: 197; upvalues: a1 (val), emoteId (val), u2 (upval), settleReaction (upval)
                    local v1 = u2.getItem(a1).data(false)

                    if v1 then
                        u2.replaceItem(a1, (settleReaction(v1, emoteId, true)))
                    end
                end,
                function() -- Line: 199; upvalues: a1 (val), emoteId (val), u2 (upval), settleReaction (upval)
                    local v1 = u2.getItem(a1).data(false)

                    if v1 then
                        u2.replaceItem(a1, (settleReaction(v1, emoteId, false)))
                    end
                end
            )
        end,
        clear = u2.clear,
        dispose = u2.dispose,
    }
end