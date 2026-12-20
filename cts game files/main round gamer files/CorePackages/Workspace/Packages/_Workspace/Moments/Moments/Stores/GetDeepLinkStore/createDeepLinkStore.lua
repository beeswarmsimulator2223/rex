-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetDeepLinkStore.createDeepLinkStore
-- Decompile time: 3.32 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Signals = require(Parent.Signals)
local FFlagMomentsStatsDeepLink = (require(Parent.SharedFlags)).FFlagMomentsStatsDeepLink
local createSignal = Signals.createSignal

return function() -- Line: 45; upvalues: createSignal (val), FFlagMomentsStatsDeepLink (val)
    local v1, u3 = createSignal(nil)
    local v2, u7 = createSignal(nil)
    local u10, u11 = createSignal(nil)

    local function u19(a1) -- Line: 54
        return nil
    end

    local function u20(a1) -- Line: 57
    end

    if FFlagMomentsStatsDeepLink then
        local v3, u18 = createSignal(nil)
        u19 = v3

        function u20(a1) -- Line: 61; upvalues: u18 (val); types: a1: string?
            u18(a1)
        end
    end

    return {
        getDeepLinkedMomentId = v1,
        getDeepLinkedMomentTargetIdType = v2,
        getPendingCommentsTarget = u10,
        setDeepLinkedMomentId = function(a1) -- Line: 87; upvalues: u3 (val), u7 (val), u11 (val); types: a1: string?
            u3(a1)
            u7(if a1 == nil then nil else nil)

            if a1 ~= nil then
                u11(nil)
            end
        end,
        setDeepLinkedMoment = function(a1, a2, a3)
            -- Line: 74
            -- upvalues: u3 (val), u7 (val), u11 (val)
            -- types: a1: string?, a2: string?, a3: table?
            u3(a1)
            u7(if a1 == nil then nil else a2)

            if a1 ~= nil then
                u11(
                    if a3 == nil then nil else {deepLinkId = a1, commentId = a3.commentId}
                )
            end
        end,
        resolvePendingCommentsTarget = function(a1, a2) -- Line: 91; upvalues: u10 (val), u11 (val); types: a1: string, a2: string?
            local v1 = u10(false)

            if v1 ~= nil and v1.deepLinkId == a1 then
                u11(
                    if a2 == nil or a2 == "" then
                        nil
                    else
                        {deepLinkId = a1, feedItemId = a2, commentId = v1.commentId}
                )
            end
        end,
        takeCommentsTarget = function(a1) -- Line: 103; upvalues: u10 (val), u11 (val); types: a1: string
            local v1 = u10(false)

            if v1 ~= nil and v1.feedItemId ~= nil and v1.feedItemId == a1 then
                u11(nil)
                return {commentId = v1.commentId}
            end

            return nil
        end,
        getPendingStatsFeedItemId = u19,
        setPendingStatsFeedItemId = u20,
        takeStatsTarget = function(a1) -- Line: 66; upvalues: u19 (ref), u20 (ref); types: a1: string
            if u19(false) ~= a1 then
                return false
            end

            u20(nil)

            return true
        end,
    }
end