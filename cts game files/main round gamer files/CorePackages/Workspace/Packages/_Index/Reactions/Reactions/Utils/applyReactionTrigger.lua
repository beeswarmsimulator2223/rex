-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Reactions.Reactions.Utils.applyReactionTrigger
-- Decompile time: 5.33 ms

local Reactions = script:FindFirstAncestor("Reactions")
local ReactionTrigger = require(Reactions.Enums.ReactionTrigger)
local ThumbsUp = (require(Reactions.Enums.ReactionType)).ThumbsUp
local u19 = game:DefineFastFlag("ReactionTriggerDefaultReaction", false)

local function getSoleReaction(a1) -- Line: 50; types: a1: table
    for i, j in a1 do
        if j then
            return i
        end
    end

    return nil
end

return function(a1, a2, a3, a4)
    -- Line: 59
    -- upvalues: u19 (val), ThumbsUp (val), ReactionTrigger (val)
    -- types: a1: table, a4: table?
    local decrement, u91, v1, v2, v3, v4, v5, v6
    local v7 = false

    if a4 ~= nil then
        v7 = a4.allowMultiple == true
    end

    local defaultReaction = if not u19 then
        ThumbsUp
    else
        if a4 == nil then
            ThumbsUp
        else
            if a4.defaultReaction == nil then ThumbsUp else a4.defaultReaction

    if not v7 then
        v5 = a1.selectedReactions
        v6 = nil

        for i, j in v5, v6 do
            if j then
                v3 = i
                v4 = if a2 == ReactionTrigger.PickerSelect then
                    a3 or defaultReaction
                else
                    a2 == ReactionTrigger.ButtonTap and a3 or v3 or defaultReaction

                if a1.selectedReactions[v4] == true and a2 == ReactionTrigger.DoubleTap then
                    return {state = a1, celebratedReaction = v4}
                end

                v6 = if not v7 then {} else table.clone(a1.selectedReactions)
                u91 = table.clone(a1.reactionCounts)

                function decrement(a1) -- Line: 91; upvalues: u91 (val)
                    local v1 = (u91[a1] or 0) - 1

                    if v1 > 0 then
                        u91[a1] = v1
                        return
                    end

                    u91[a1] = nil
                end

                if v5 then
                    v6[v4] = nil
                    v2 = (u91[v4] or 0) - 1

                    if not (v2 > 0) then
                        u91[v4] = nil
                    else
                        u91[v4] = v2
                    end

                    return {state = {selectedReactions = v6, reactionCounts = u91}, removed = v4}
                end

                if v3 ~= nil then
                    v1 = (u91[v3] or 0) - 1

                    if not (v1 > 0) then
                        u91[v3] = nil
                    else
                        u91[v3] = v1
                    end
                end

                v6[v4] = true
                u91[v4] = (u91[v4] or 0) + 1

                return {
                    state = {selectedReactions = v6, reactionCounts = u91},
                    added = v4,
                    removed = v3,
                    celebratedReaction = v4,
                }
            end
        end
    end

    v4 = if a2 == ReactionTrigger.PickerSelect then
        a3 or defaultReaction
    else
        a2 == ReactionTrigger.ButtonTap and a3 or defaultReaction

    if a1.selectedReactions[v4] == true and a2 == ReactionTrigger.DoubleTap then
        return {state = a1, celebratedReaction = v4}
    end

    v6 = if not v7 then {} else table.clone(a1.selectedReactions)
    u91 = table.clone(a1.reactionCounts)

    function decrement(a1) -- Line: 91; upvalues: u91 (val)
        local v1 = (u91[a1] or 0) - 1

        if v1 > 0 then
            u91[a1] = v1
            return
        end

        u91[a1] = nil
    end

    if v5 then
        v6[v4] = nil
        v2 = (u91[v4] or 0) - 1

        if not (v2 > 0) then
            u91[v4] = nil
        else
            u91[v4] = v2
        end

        return {state = {selectedReactions = v6, reactionCounts = u91}, removed = v4}
    end

    if v3 ~= nil then
        v1 = (u91[v3] or 0) - 1

        if not (v1 > 0) then
            u91[v3] = nil
        else
            u91[v3] = v1
        end
    end

    v6[v4] = true
    u91[v4] = (u91[v4] or 0) + 1

    return {
        state = {selectedReactions = v6, reactionCounts = u91},
        added = v4,
        removed = v3,
        celebratedReaction = v4,
    }
end