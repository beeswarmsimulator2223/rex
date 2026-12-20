-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.useOptimisticReactions
-- Decompile time: 3.65 ms

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local Promise = require(Parent.Promise)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

require(SduiSharedContent.Stores.ContentReactionsStoreTypes)

local createContentReactionsStore = require(SduiSharedContent.Stores.createContentReactionsStore)
local getContentReactionsStore = require(SduiSharedContent.Stores.getContentReactionsStore)
local u27 = {}

return function(a1, a2, a3)
    -- Line: 18
    -- upvalues: u27 (val), React (val), createContentReactionsStore (val), getContentReactionsStore (val)
    -- upvalues: SignalsReact (val), Promise (val)
    -- types: a1: string?, a2: table?, a3: function?
    local u4 = a2

    if not u4 then
        u4 = u27
    end

    local u6 = a1 or ""
    local u8 = u6 == ""
    local v1 = {u8}
    local u15 = React.useMemo(
        function() -- Line: 26; upvalues: u8 (val), createContentReactionsStore (upval)
            if u8 then
                return (createContentReactionsStore())
            end

            return nil
        end,
        v1
    )
    local u19 = u15

    if not u19 then
        u19 = getContentReactionsStore(false)
    end

    local v2 = {u15}
    React.useEffect(
        function() -- Line: 31; upvalues: u15 (val)
            if u15 then
                return u15.dispose
            end

            return nil
        end,
        v2
    )

    local v3 = {
        u19,
        u6,
        SignalsReact.useSignalState(u19.getContentReactions(u6).data),
        u4,
    }
    local v4 = React.useMemo(
        function() -- Line: 37; upvalues: u19 (val), u6 (val), u4 (val)
            return u19.getReactions(u6, u4)
        end,
        v3
    )
    local v5 = {u19, u6, u4}

    React.useEffect(
        function() -- Line: 41; upvalues: u19 (val), u6 (val), u4 (val)
            u19.reconcileReactions(u6, u4)
        end,
        v5
    )

    v5 = {u19, u6, u4, a3}

    return v4,
        (React.useCallback(
            function(a1) -- Line: 45; upvalues: a3 (val), u19 (val), u6 (val), Promise (upval), u4 (val)
                local emoteId = a1.emoteId

                if emoteId ~= "" and a3 ~= nil then
                    if u19.isReactionPending(u6, emoteId) then
                        return
                    end

                    local v1 = not a1.hasUserAppliedReaction
                    local v2 = a3(
                        nil,
                        nil,
                        {emoteId = emoteId, shouldAdd = v1}
                    )

                    if not Promise.is(v2) then
                        return
                    end

                    u19.updateReaction(
                        u6,
                        u4,
                        a1,
                        {
                            emoteId = emoteId,
                            reactionType = a1.reactionType,
                            hasUserAppliedReaction = v1,
                            reactionCount = math.max(0, (a1.reactionCount or 0) + (if not v1 then -1 else 1)),
                        },
                        v2
                    )
                end
            end,
            v5
        ))
end