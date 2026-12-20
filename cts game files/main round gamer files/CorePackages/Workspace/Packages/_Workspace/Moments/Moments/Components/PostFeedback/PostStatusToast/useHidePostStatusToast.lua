-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostStatusToast.useHidePostStatusToast
-- Decompile time: 6.63 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local MomentsGetMomentsUserStore = require(Parent.DataHydration.MomentsGetMomentsUserStore)
local getLocalUserId = require(Moments.Utils.getLocalUserId)
local GetPostStatusCardStore = require(Moments.Stores.GetPostStatusCardStore)
local useMomentsTabIsVisible = require(Moments.Hooks.useMomentsTabIsVisible)
local sendrPostStatusToast = require(script.Parent.sendrPostStatusToast)
local u42 = if not SharedFlags.FFlagMomentsPostFeedback then
    nil
else
    require(Parent.Loggers).Logger:new("Moments.Upload")

local function shouldHidePostStatusToast()
    -- Line: 37
    -- upvalues: GetPostStatusCardStore (val), getLocalUserId (val), MomentsGetMomentsUserStore (val)
    local id
    local u2 = GetPostStatusCardStore(false)
    local u47 = false
    local u67 = false
    local u5 = {}

    local function noteLiveCardPost(a1)
        -- Line: 43
        -- upvalues: u47 (ref), u2 (val), u67 (ref), u5 (val)
        -- types: a1: string
        u47 = true

        if u2.hadToastHidden(a1) then
            return
        end

        if u2.hadToastProbablySpent(a1) then
            u67 = true
            return
        end

        u5[a1] = true
    end

    for i, j in u2.getCards(false) do
        if j.cardType == "Live" then
            id = j.id
            u47 = true

            if not u2.hadToastHidden(id) then
                if not u2.hadToastProbablySpent(id) then
                    u5[id] = true
                else
                    u67 = true
                end
            end
        end
    end

    local v1 = getLocalUserId()
    local v2 = if v1 == nil then
        nil
    else
        MomentsGetMomentsUserStore(false).getPendingUserMoments(false)[v1]
    local v3 = {}

    if v2 ~= nil then
        local momentId

        for k, n in v2 do
            momentId = n.moment.momentId

            if u2.hasHadLiveCard(momentId) then
                u47 = true

                if not u2.hadToastHidden(momentId) then
                    if not u2.hadToastProbablySpent(momentId) then
                        u5[momentId] = true
                    else
                        u67 = true
                    end
                end
            elseif n.status ~= "Moderated"
                and not u2.hadToastHidden(momentId)
                and not u2.isUploading(momentId) then
                if not u2.hadToastProbablySpent(momentId) then
                    if n.publishedMoment == nil and u2.isAwaitingLiveCard(momentId) then
                        table.insert(v3, momentId)
                        continue
                    end

                    return false, nil, false
                else
                    u67 = true
                end
            end
        end
    end

    local v4 = nil
    local v5 = 0

    for m in u5 do
        v4 = m
        v5 = v5 + 1
    end

    if not (#v3 > 0) then
        if not u47 then
            return false, nil, false
        end

        if v5 == 1 then
            return true, v4, true
        end

        return true, nil, false
    end

    if v5 > 0 then
        return false, nil, false
    end

    if #v3 ~= 1 then
        return true, v3[#v3], true
    end

    local v6 = u67

    return true, v3[1], v6
end

return function()
    -- Line: 111
    -- upvalues: useMomentsTabIsVisible (val), React (val), sendrPostStatusToast (val), u42 (val)
    -- upvalues: shouldHidePostStatusToast (val), GetPostStatusCardStore (val)
    local u1 = useMomentsTabIsVisible()
    local v1 = {u1}

    React.useEffect(
        function()
            -- Line: 113
            -- upvalues: u1 (val), sendrPostStatusToast (upval), u42 (upval), shouldHidePostStatusToast (upval)
            -- upvalues: GetPostStatusCardStore (upval)
            if not u1 then
                return nil
            end

            return sendrPostStatusToast.listen(function(a1)
                -- Line: 117
                -- upvalues: sendrPostStatusToast (upval), u42 (upval), shouldHidePostStatusToast (upval)
                -- upvalues: GetPostStatusCardStore (upval)
                if sendrPostStatusToast.isFailure(a1) then
                    if u42 ~= nil then
                        u42:debug("event=post_status_toast decision=shown reason=failure")
                    end

                    return
                end

                local v1, v2, v3 = shouldHidePostStatusToast()

                if u42 ~= nil then
                    u42:debug("event=post_status_toast decision={} creditedMomentId={} guess={}", if not v1 then "shown" else "hidden", v2 or "nil", (tostring(v3)))
                end

                if v1 then
                    sendrPostStatusToast.dismiss(a1)

                    if v2 ~= nil then
                        if v3 then
                            GetPostStatusCardStore(false).markToastProbablySpentFor(v2)
                            return
                        end

                        GetPostStatusCardStore(false).markToastHiddenFor(v2)
                    end
                end
            end)
        end,
        v1
    )
end