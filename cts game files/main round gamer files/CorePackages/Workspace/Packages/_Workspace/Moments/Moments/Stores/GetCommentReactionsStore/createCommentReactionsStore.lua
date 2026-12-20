-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetCommentReactionsStore.createCommentReactionsStore
-- Decompile time: 31.73 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Signals = require(Parent.Signals)

require(Parent.MomentsTypes)

local function selectedEmoteId(a1) -- Line: 90
    if a1 ~= nil and a1.userReaction ~= nil then
        return a1.userReaction.emoteId
    end

    return nil
end

local function selectionsAgree(a1, a2) -- Line: 94; types: a2: string?
    return (if a1 == nil then
        nil
    else
        if a1.userReaction == nil then nil else a1.userReaction.emoteId)
        == a2
end

local function restrictionFromState(a1, a2, a3) -- Line: 98; types: a1: table, a2: string, a3: string
    local v1 = a1.commentRestrictionsByCommentId[a3]
    local globalRestriction = a1.globalRestriction

    if not globalRestriction then
        globalRestriction = a1.feedRestrictionsByFeedItemId[a2]

        if not globalRestriction then
            if v1 ~= nil and v1.feedItemId == a2 then
                return v1.errorCode
            end

            globalRestriction = nil
        end
    end

    return globalRestriction
end

local function transitionDeltas(a1, a2) -- Line: 107; types: a1: string?, a2: string?
    local v1 = {}

    if a1 ~= nil and a1 ~= a2 then
        v1[a1] = -1
    end

    if a2 ~= nil and a2 ~= a1 then
        v1[a2] = (v1[a2] or 0) + 1
    end

    return v1
end

local function combineDeltas(a1, a2) -- Line: 118; types: a1: table, a2: table
    local v1
    local v2 = table.clone(a1)

    for i, j in a2 do
        v1 = (v2[i] or 0) + j

        if v1 ~= 0 then
            v2[i] = v1
        else
            v2[i] = nil
        end
    end

    return v2
end

local function projectReactions(a1, a2) -- Line: 131; types: a2: table
    local v1
    local v2 = table.create(#a1.counts)
    local v3 = {}

    for i, j in a1.counts do
        v1 = a2.countDeltas[j.emoteId]
        table.insert(
            v2,
            {emoteId = j.emoteId, count = math.max(0, j.count + (v1 or 0))}
        )

        v3[j.emoteId] = true
    end

    for k, n in a2.countDeltas do
        if not v3[k] and n > 0 then
            table.insert(
                v2,
                {emoteId = k, count = n}
            )
        end
    end

    return {
        counts = v2,
        userReaction = if a2.desiredEmoteId == nil then nil else {emoteId = a2.desiredEmoteId},
    }
end

return function() -- Line: 157; upvalues: Signals (val), projectReactions (val), combineDeltas (val)
    local u6, u7 = Signals.createSignal({
        cooldownUntilMs = 0,
        intentsByCommentId = {},
        feedRestrictionsByFeedItemId = {},
        commentRestrictionsByCommentId = {},
    })
    local u11, u12 = Signals.createSignal(0)
    local u13 = false

    local function updateState(a1) -- Line: 168; upvalues: u13 (ref), u7 (val), u6 (val); types: a1: function
        if not u13 then
            u7(a1(u6(false)))
        end
    end

    local function updateIntentStatus(a1, a2, a3)
        -- Line: 255
        -- upvalues: u6 (val), u13 (ref), u7 (val)
        -- types: a1: string, a2: number, a3: string
        local u7_2 = u6(false).intentsByCommentId[a1]

        if not u13 and u7_2 ~= nil and u7_2.generation == a2 then
            local function v1(a1_2) -- Line: 260; upvalues: u7_2 (val), a3 (val), a1 (val)
                local v1 = table.clone(a1_2.intentsByCommentId)
                local v2 = table.clone(u7_2)
                v2.status = a3

                if a3 == "LocallyConfirmed" then
                    v2.rollbackState = nil
                end

                v1[a1] = v2

                return {
                    intentsByCommentId = v1,
                    globalRestriction = a1_2.globalRestriction,
                    feedRestrictionsByFeedItemId = a1_2.feedRestrictionsByFeedItemId,
                    commentRestrictionsByCommentId = a1_2.commentRestrictionsByCommentId,
                    cooldownUntilMs = a1_2.cooldownUntilMs,
                }
            end

            if not u13 then
                u7((v1(u6(false))))
            end

            return true
        end

        return false
    end

    local function clear() -- Line: 530; upvalues: u13 (ref), u12 (val), u11 (val), u7 (val)
        if u13 then
            return
        end

        u12(u11(false) + 1)

        u7({
            cooldownUntilMs = 0,
            intentsByCommentId = {},
            feedRestrictionsByFeedItemId = {},
            commentRestrictionsByCommentId = {},
        })
    end

    return {
        getGeneration = u11,
        getCooldownUntilMs = function(a1) -- Line: 178; upvalues: u6 (val)
            return u6(a1 or false).cooldownUntilMs
        end,
        getIntent = function(a1, a2) -- Line: 174; upvalues: u6 (val); types: a1: string
            return u6(a2 or false).intentsByCommentId[a1]
        end,
        getRestriction = function(a1, a2, a3) -- Line: 182; upvalues: u6 (val); types: a1: string, a2: string
            local v1 = u6(a3 or false)
            local v2 = v1.commentRestrictionsByCommentId[a2]
            local globalRestriction = v1.globalRestriction

            if not globalRestriction then
                globalRestriction = v1.feedRestrictionsByFeedItemId[a1]

                if not globalRestriction then
                    if v2 ~= nil and v2.feedItemId == a1 then
                        return v2.errorCode
                    end

                    globalRestriction = nil
                end
            end

            return globalRestriction
        end,
        getProjection = function(a1, a2, a3, a4)
            -- Line: 186
            -- upvalues: u6 (val), projectReactions (upval)
            -- types: a1: string, a2: string
            local v1 = u6(a4 or false)
            local v2 = v1.intentsByCommentId[a2]
            local v3 = {
                reactions = if a3 == nil then a3 else if v2 == nil then a3 else projectReactions(a3, v2),
            }
            v3.status = if v2 == nil then nil else v2.status
            local v4 = v1.commentRestrictionsByCommentId[a2]
            local globalRestriction = v1.globalRestriction
                or v1.feedRestrictionsByFeedItemId[a1]
                    or (if v4 == nil then
                        nil
                    else
                        if v4.feedItemId ~= a1 then nil else v4.errorCode)
            v3.restriction = globalRestriction
            v3.generation = if v2 == nil then nil else v2.generation

            return v3
        end,
        beginIntent = function(a1, a2, a3, a4)
            -- Line: 204
            -- upvalues: u13 (ref), u11 (val), u12 (val), combineDeltas (upval), u7 (val), u6 (val)
            -- types: a1: string, a2: string, a4: string?
            if u13 then
                return u11(false)
            end

            local u11_2 = u11(false) + 1
            u12(u11_2)

            local function v1(a1_2)
                -- Line: 215
                -- upvalues: a2 (val), a3 (val), a1 (val), a4 (val), combineDeltas (upval), u11_2 (val)
                local v1 = table.clone(a1_2.intentsByCommentId)
                local v2 = v1[a2]
                local emoteId = if a3 == nil then
                    nil
                else
                    if a3.userReaction == nil then nil else a3.userReaction.emoteId
                local countDeltas = {}
                local v3 = nil

                if v2 ~= nil then
                    emoteId = v2.desiredEmoteId
                    countDeltas = v2.countDeltas

                    if v2.rollbackState ~= nil then
                        v3 = {
                            desiredEmoteId = v2.rollbackState.desiredEmoteId,
                            countDeltas = table.clone(v2.rollbackState.countDeltas),
                        }
                    elseif v2.status == "LocallyConfirmed" then
                        v3 = {
                            desiredEmoteId = v2.desiredEmoteId,
                            countDeltas = table.clone(v2.countDeltas),
                        }
                    end
                end

                local v4 = {status = "Pending", feedItemId = a1, desiredEmoteId = a4}
                local v5 = combineDeltas
                local v6 = a4
                local v7 = {}

                if emoteId ~= nil and emoteId ~= v6 then
                    v7[emoteId] = -1
                end

                if v6 ~= nil and v6 ~= emoteId then
                    v7[v6] = (v7[v6] or 0) + 1
                end

                v4.countDeltas = v5(countDeltas, v7)
                v4.generation = u11_2
                v4.rollbackState = v3
                v1[a2] = v4

                return {
                    intentsByCommentId = v1,
                    globalRestriction = a1_2.globalRestriction,
                    feedRestrictionsByFeedItemId = a1_2.feedRestrictionsByFeedItemId,
                    commentRestrictionsByCommentId = a1_2.commentRestrictionsByCommentId,
                    cooldownUntilMs = a1_2.cooldownUntilMs,
                }
            end

            if not u13 then
                u7((v1(u6(false))))
            end

            return u11_2
        end,
        markPending = function(a1, a2) -- Line: 559; upvalues: u6 (val), u13 (ref), u7 (val); types: a1: string, a2: number
            local u6_2 = u6(false).intentsByCommentId[a1]

            if not u13 and u6_2 ~= nil and u6_2.generation == a2 then
                local u9 = "Pending"

                local function v1(a1_2) -- Line: 260; upvalues: u6_2 (val), u9 (val), a1 (val)
                    local v1 = table.clone(a1_2.intentsByCommentId)
                    local v2 = table.clone(u6_2)
                    v2.status = u9

                    if u9 == "LocallyConfirmed" then
                        v2.rollbackState = nil
                    end

                    v1[a1] = v2

                    return {
                        intentsByCommentId = v1,
                        globalRestriction = a1_2.globalRestriction,
                        feedRestrictionsByFeedItemId = a1_2.feedRestrictionsByFeedItemId,
                        commentRestrictionsByCommentId = a1_2.commentRestrictionsByCommentId,
                        cooldownUntilMs = a1_2.cooldownUntilMs,
                    }
                end

                if not u13 then
                    u7((v1(u6(false))))
                end

                return true
            end

            return false
        end,
        markUncertain = function(a1, a2) -- Line: 562; upvalues: u6 (val), u13 (ref), u7 (val); types: a1: string, a2: number
            local u6_2 = u6(false).intentsByCommentId[a1]

            if not u13 and u6_2 ~= nil and u6_2.generation == a2 then
                local u9 = "Uncertain"

                local function v1(a1_2) -- Line: 260; upvalues: u6_2 (val), u9 (val), a1 (val)
                    local v1 = table.clone(a1_2.intentsByCommentId)
                    local v2 = table.clone(u6_2)
                    v2.status = u9

                    if u9 == "LocallyConfirmed" then
                        v2.rollbackState = nil
                    end

                    v1[a1] = v2

                    return {
                        intentsByCommentId = v1,
                        globalRestriction = a1_2.globalRestriction,
                        feedRestrictionsByFeedItemId = a1_2.feedRestrictionsByFeedItemId,
                        commentRestrictionsByCommentId = a1_2.commentRestrictionsByCommentId,
                        cooldownUntilMs = a1_2.cooldownUntilMs,
                    }
                end

                if not u13 then
                    u7((v1(u6(false))))
                end

                return true
            end

            return false
        end,
        markLocallyConfirmed = function(a1, a2) -- Line: 565; upvalues: u6 (val), u13 (ref), u7 (val); types: a1: string, a2: number
            local u6_2 = u6(false).intentsByCommentId[a1]

            if not u13 and u6_2 ~= nil and u6_2.generation == a2 then
                local u9 = "LocallyConfirmed"

                local function v1(a1_2) -- Line: 260; upvalues: u6_2 (val), u9 (val), a1 (val)
                    local v1 = table.clone(a1_2.intentsByCommentId)
                    local v2 = table.clone(u6_2)
                    v2.status = u9

                    if u9 == "LocallyConfirmed" then
                        v2.rollbackState = nil
                    end

                    v1[a1] = v2

                    return {
                        intentsByCommentId = v1,
                        globalRestriction = a1_2.globalRestriction,
                        feedRestrictionsByFeedItemId = a1_2.feedRestrictionsByFeedItemId,
                        commentRestrictionsByCommentId = a1_2.commentRestrictionsByCommentId,
                        cooldownUntilMs = a1_2.cooldownUntilMs,
                    }
                end

                if not u13 then
                    u7((v1(u6(false))))
                end

                return true
            end

            return false
        end,
        confirmAndRebase = function(a1, a2, a3) -- Line: 279; upvalues: u6 (val), u13 (ref), u7 (val); types: a1: string, a2: number
            local u7_2 = u6(false).intentsByCommentId[a1]

            if not u13 and u7_2 ~= nil and u7_2.generation == a2 then
                local function v1(a1_2) -- Line: 288; upvalues: u7_2 (val), a3 (val), a1 (val)
                    local v1 = table.clone(a1_2.intentsByCommentId)
                    local v2 = table.clone(u7_2)
                    local emoteId = if a3 == nil then
                        nil
                    else
                        if a3.userReaction == nil then nil else a3.userReaction.emoteId
                    local desiredEmoteId = u7_2.desiredEmoteId
                    local v3 = {}

                    if emoteId ~= nil and emoteId ~= desiredEmoteId then
                        v3[emoteId] = -1
                    end

                    if desiredEmoteId ~= nil and desiredEmoteId ~= emoteId then
                        v3[desiredEmoteId] = (v3[desiredEmoteId] or 0) + 1
                    end

                    v2.countDeltas = v3
                    v2.rollbackState = nil
                    v2.status = "LocallyConfirmed"
                    v1[a1] = v2

                    return {
                        intentsByCommentId = v1,
                        globalRestriction = a1_2.globalRestriction,
                        feedRestrictionsByFeedItemId = a1_2.feedRestrictionsByFeedItemId,
                        commentRestrictionsByCommentId = a1_2.commentRestrictionsByCommentId,
                        cooldownUntilMs = a1_2.cooldownUntilMs,
                    }
                end

                if not u13 then
                    u7((v1(u6(false))))
                end

                return true
            end

            return false
        end,
        rollback = function(a1, a2, a3)
            -- Line: 307
            -- upvalues: u6 (val), u13 (ref), u7 (val)
            -- types: a1: string, a2: number, a3: string?
            local u7_2 = u6(false).intentsByCommentId[a1]

            if not u13 and u7_2 ~= nil and u7_2.generation == a2 then
                local function v1(a1_2) -- Line: 312; upvalues: u7_2 (val), a1 (val), a3 (val)
                    local v1 = table.clone(a1_2.intentsByCommentId)

                    if u7_2.rollbackState == nil then
                        v1[a1] = nil
                    else
                        v1[a1] = {
                            status = "LocallyConfirmed",
                            feedItemId = u7_2.feedItemId,
                            desiredEmoteId = u7_2.rollbackState.desiredEmoteId,
                            countDeltas = table.clone(u7_2.rollbackState.countDeltas),
                            generation = u7_2.generation,
                        }
                    end

                    local v2 = table.clone(a1_2.commentRestrictionsByCommentId)

                    if a3 == nil then
                        v2[a1] = nil
                    else
                        v2[a1] = {
                            feedItemId = u7_2.feedItemId,
                            errorCode = a3,
                            generation = u7_2.generation,
                        }
                    end

                    return {
                        intentsByCommentId = v1,
                        globalRestriction = a1_2.globalRestriction,
                        feedRestrictionsByFeedItemId = a1_2.feedRestrictionsByFeedItemId,
                        commentRestrictionsByCommentId = v2,
                        cooldownUntilMs = a1_2.cooldownUntilMs,
                    }
                end

                if not u13 then
                    u7((v1(u6(false))))
                end

                return true
            end

            return false
        end,
        expireIntent = function(a1, a2) -- Line: 347; upvalues: u6 (val), u13 (ref), u7 (val); types: a1: string, a2: number
            local v1 = u6(false).intentsByCommentId[a1]

            if not u13 and v1 ~= nil and v1.generation == a2 then
                local function v2(a1_2) -- Line: 352; upvalues: a1 (val)
                    local v1 = table.clone(a1_2.intentsByCommentId)
                    v1[a1] = nil

                    return {
                        intentsByCommentId = v1,
                        globalRestriction = a1_2.globalRestriction,
                        feedRestrictionsByFeedItemId = a1_2.feedRestrictionsByFeedItemId,
                        commentRestrictionsByCommentId = a1_2.commentRestrictionsByCommentId,
                        cooldownUntilMs = a1_2.cooldownUntilMs,
                    }
                end

                if not u13 then
                    local v3 = u6(false)
                    local v4 = table.clone(v3.intentsByCommentId)
                    v4[a1] = nil

                    u7({
                        intentsByCommentId = v4,
                        globalRestriction = v3.globalRestriction,
                        feedRestrictionsByFeedItemId = v3.feedRestrictionsByFeedItemId,
                        commentRestrictionsByCommentId = v3.commentRestrictionsByCommentId,
                        cooldownUntilMs = v3.cooldownUntilMs,
                    })
                end

                return true
            end

            return false
        end,
        reconcile = function(a1, a2, a3, a4)
            -- Line: 366
            -- upvalues: u13 (ref), u7 (val), u6 (val)
            -- types: a1: string, a2: string, a4: number
            if a3 == nil then
                return false
            end

            local u5 = false

            local function v1(a1_2) -- Line: 376; upvalues: a2 (val), a1 (val), a4 (val), a3 (val), u5 (ref)
                local v1 = table.clone(a1_2.commentRestrictionsByCommentId)
                local v2 = v1[a2]

                if v2 ~= nil and v2.feedItemId == a1 and v2.generation <= a4 then
                    v1[a2] = nil
                end

                local v3 = a1_2.intentsByCommentId[a2]
                local v4 = table.clone(a1_2.intentsByCommentId)

                if v3 ~= nil then
                    local desiredEmoteId = v3.desiredEmoteId
                    local v5 = (if a3 == nil then
                        nil
                    else
                        if a3.userReaction == nil then nil else a3.userReaction.emoteId)
                        == desiredEmoteId

                    if v5 then
                        v4[a2] = nil
                        u5 = true
                    elseif v3.generation <= a4 then
                        v5 = table.clone(v3)
                        local emoteId_2 = if a3 == nil then
                            nil
                        else
                            if a3.userReaction == nil then nil else a3.userReaction.emoteId
                        local desiredEmoteId_2 = v3.desiredEmoteId
                        local v6 = {}

                        if emoteId_2 ~= nil and emoteId_2 ~= desiredEmoteId_2 then
                            v6[emoteId_2] = -1
                        end

                        if desiredEmoteId_2 ~= nil and desiredEmoteId_2 ~= emoteId_2 then
                            v6[desiredEmoteId_2] = (v6[desiredEmoteId_2] or 0) + 1
                        end

                        v5.countDeltas = v6

                        if v3.rollbackState ~= nil then
                            v6 = {desiredEmoteId = v3.rollbackState.desiredEmoteId}
                            local emoteId_3 = if a3 == nil then
                                nil
                            else
                                if a3.userReaction == nil then nil else a3.userReaction.emoteId
                            local desiredEmoteId_3 = v3.rollbackState.desiredEmoteId
                            local v7 = {}

                            if emoteId_3 ~= nil and emoteId_3 ~= desiredEmoteId_3 then
                                v7[emoteId_3] = -1
                            end

                            if desiredEmoteId_3 ~= nil and desiredEmoteId_3 ~= emoteId_3 then
                                v7[desiredEmoteId_3] = (v7[desiredEmoteId_3] or 0) + 1
                            end

                            v6.countDeltas = v7
                            v5.rollbackState = v6
                        end

                        v4[a2] = v5
                    end
                end

                return {
                    intentsByCommentId = v4,
                    globalRestriction = a1_2.globalRestriction,
                    feedRestrictionsByFeedItemId = a1_2.feedRestrictionsByFeedItemId,
                    commentRestrictionsByCommentId = v1,
                    cooldownUntilMs = a1_2.cooldownUntilMs,
                }
            end

            if not u13 then
                u7((v1(u6(false))))
            end

            return u5
        end,
        setGlobalRestriction = function(a1) -- Line: 419; upvalues: u13 (ref), u7 (val), u6 (val); types: a1: string?
            local function v1(a1_2) -- Line: 420; upvalues: a1 (val)
                return {
                    intentsByCommentId = a1_2.intentsByCommentId,
                    globalRestriction = a1,
                    feedRestrictionsByFeedItemId = a1_2.feedRestrictionsByFeedItemId,
                    commentRestrictionsByCommentId = a1_2.commentRestrictionsByCommentId,
                    cooldownUntilMs = a1_2.cooldownUntilMs,
                }
            end

            if not u13 then
                local v2 = u6(false)
                u7({
                    intentsByCommentId = v2.intentsByCommentId,
                    globalRestriction = a1,
                    feedRestrictionsByFeedItemId = v2.feedRestrictionsByFeedItemId,
                    commentRestrictionsByCommentId = v2.commentRestrictionsByCommentId,
                    cooldownUntilMs = v2.cooldownUntilMs,
                })
            end
        end,
        setFeedRestriction = function(a1, a2) -- Line: 431; upvalues: u13 (ref), u7 (val), u6 (val); types: a1: string, a2: string?
            local function v1(a1_2) -- Line: 432; upvalues: a2 (val), a1 (val)
                local v1 = table.clone(a1_2.feedRestrictionsByFeedItemId)

                if a2 == nil then
                    v1[a1] = nil
                else
                    v1[a1] = a2
                end

                return {
                    intentsByCommentId = a1_2.intentsByCommentId,
                    globalRestriction = a1_2.globalRestriction,
                    feedRestrictionsByFeedItemId = v1,
                    commentRestrictionsByCommentId = a1_2.commentRestrictionsByCommentId,
                    cooldownUntilMs = a1_2.cooldownUntilMs,
                }
            end

            if not u13 then
                u7((v1(u6(false))))
            end
        end,
        setCommentRestriction = function(a1, a2, a3, a4)
            -- Line: 449
            -- upvalues: u13 (ref), u7 (val), u6 (val)
            -- types: a1: string, a2: string, a3: string?, a4: number
            local function v1(a1_2) -- Line: 455; upvalues: a3 (val), a2 (val), a1 (val), a4 (val)
                local v1 = table.clone(a1_2.commentRestrictionsByCommentId)

                if a3 == nil then
                    v1[a2] = nil
                else
                    v1[a2] = {feedItemId = a1, errorCode = a3, generation = a4}
                end

                return {
                    intentsByCommentId = a1_2.intentsByCommentId,
                    globalRestriction = a1_2.globalRestriction,
                    feedRestrictionsByFeedItemId = a1_2.feedRestrictionsByFeedItemId,
                    commentRestrictionsByCommentId = v1,
                    cooldownUntilMs = a1_2.cooldownUntilMs,
                }
            end

            if not u13 then
                u7((v1(u6(false))))
            end
        end,
        setCooldownUntilMs = function(a1) -- Line: 476; upvalues: u13 (ref), u7 (val), u6 (val); types: a1: number
            local function v1(a1_2) -- Line: 477; upvalues: a1 (val)
                return {
                    intentsByCommentId = a1_2.intentsByCommentId,
                    globalRestriction = a1_2.globalRestriction,
                    feedRestrictionsByFeedItemId = a1_2.feedRestrictionsByFeedItemId,
                    commentRestrictionsByCommentId = a1_2.commentRestrictionsByCommentId,
                    cooldownUntilMs = math.max(0, a1),
                }
            end

            if not u13 then
                local v2 = u6(false)
                u7({
                    intentsByCommentId = v2.intentsByCommentId,
                    globalRestriction = v2.globalRestriction,
                    feedRestrictionsByFeedItemId = v2.feedRestrictionsByFeedItemId,
                    commentRestrictionsByCommentId = v2.commentRestrictionsByCommentId,
                    cooldownUntilMs = math.max(0, a1),
                })
            end
        end,
        clearComment = function(a1) -- Line: 488; upvalues: u13 (ref), u7 (val), u6 (val); types: a1: string
            local function v1(a1_2) -- Line: 489; upvalues: a1 (val)
                local v1 = table.clone(a1_2.intentsByCommentId)
                v1[a1] = nil
                local v2 = table.clone(a1_2.commentRestrictionsByCommentId)
                v2[a1] = nil

                return {
                    intentsByCommentId = v1,
                    globalRestriction = a1_2.globalRestriction,
                    feedRestrictionsByFeedItemId = a1_2.feedRestrictionsByFeedItemId,
                    commentRestrictionsByCommentId = v2,
                    cooldownUntilMs = a1_2.cooldownUntilMs,
                }
            end

            if not u13 then
                u7((v1(u6(false))))
            end
        end,
        clearFeed = function(a1) -- Line: 504; upvalues: u13 (ref), u7 (val), u6 (val); types: a1: string
            local function v1(a1_2) -- Line: 505; upvalues: a1 (val)
                local v1 = table.clone(a1_2.intentsByCommentId)

                for i, j in v1 do
                    if j.feedItemId == a1 then
                        v1[i] = nil
                    end
                end

                local v2 = table.clone(a1_2.feedRestrictionsByFeedItemId)
                v2[a1] = nil
                local v3 = table.clone(a1_2.commentRestrictionsByCommentId)

                for k, n in v3 do
                    if n.feedItemId == a1 then
                        v3[k] = nil
                    end
                end

                return {
                    intentsByCommentId = v1,
                    globalRestriction = a1_2.globalRestriction,
                    feedRestrictionsByFeedItemId = v2,
                    commentRestrictionsByCommentId = v3,
                    cooldownUntilMs = a1_2.cooldownUntilMs,
                }
            end

            if not u13 then
                u7((v1(u6(false))))
            end
        end,
        clear = clear,
        dispose = function() -- Line: 544; upvalues: u13 (ref), clear (val)
            if u13 then
                return
            end

            clear()

            u13 = true
        end,
    }
end