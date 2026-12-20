-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useUserMoments
-- Decompile time: 16.30 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local u6 = nil

pcall(function() -- Line: 5; upvalues: u6 (ref)
    u6 = game:GetService("AppLifecycleObserverService")
end)

local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local SignalsReact = require(Parent.SignalsReact)
local SharedFlags = require(Parent.SharedFlags)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local MomentsGetMomentsUserStore = require(Parent.DataHydration.MomentsGetMomentsUserStore)

require(Parent.DataHydration.MomentsStoreTypes)

local GetDeletedMomentsStore = require(Parent.Moments.GetDeletedMomentsStore)
local FFlagMomentsRemoveDeletedFromProfile = SharedFlags.FFlagMomentsRemoveDeletedFromProfile
local FFlagMomentsRefreshOwnMomentsAfterPublish = SharedFlags.FFlagMomentsRefreshOwnMomentsAfterPublish
local FFlagMomentsOptimisticProfilePending = SharedFlags.FFlagMomentsOptimisticProfilePending
local FFlagMomentsRefreshProfileOnPostStatus = SharedFlags.FFlagMomentsRefreshProfileOnPostStatus

return function(a1, a2)
    -- Line: 40
    -- upvalues: React (val), FFlagMomentsRefreshProfileOnPostStatus (val), FFlagMomentsOptimisticProfilePending (val)
    -- upvalues: useLocalUserId (val), FFlagMomentsRefreshOwnMomentsAfterPublish (val), SignalsReact (val)
    -- upvalues: MomentsGetMomentsUserStore (val), u6 (ref), Cryo (val), FFlagMomentsRemoveDeletedFromProfile (val)
    -- upvalues: GetDeletedMomentsStore (val)
    -- types: a1: string?, a2: table?
    local u5, u6_2 = React.useState({})
    local u10, u11 = React.useState(nil)
    local u15, u16 = React.useState(false)
    local v1, u21 = React.useState(false)
    local u25, u26 = React.useState(false)
    local u30 = React.useRef(nil)
    local v2 = if FFlagMomentsRefreshProfileOnPostStatus then
        useLocalUserId()
    else
        if not FFlagMomentsOptimisticProfilePending then nil else useLocalUserId()
    local u44 = false

    if v2 ~= nil then
        u44 = tostring(v2) == a1
    end

    local v3 = if FFlagMomentsRefreshOwnMomentsAfterPublish then
        SignalsReact.useSignalState(MomentsGetMomentsUserStore(false).getUserMomentsVersion)
    else
        if FFlagMomentsRefreshProfileOnPostStatus then
            SignalsReact.useSignalState(MomentsGetMomentsUserStore(false).getUserMomentsVersion)
        else
            if not FFlagMomentsOptimisticProfilePending then
                0
            else
                SignalsReact.useSignalState(MomentsGetMomentsUserStore(false).getUserMomentsVersion)
    local u64 = if not FFlagMomentsOptimisticProfilePending then
        {}
    else
        SignalsReact.useSignalState(MomentsGetMomentsUserStore(false).getPendingUserMoments)
    local v4 = {a1, v3, u44}

    React.useEffect(
        function()
            -- Line: 63
            -- upvalues: a1 (val), MomentsGetMomentsUserStore (upval), FFlagMomentsRefreshProfileOnPostStatus (upval)
            -- upvalues: FFlagMomentsOptimisticProfilePending (upval), u30 (val), u44 (val), u21 (val), u6_2 (val)
            -- upvalues: u11 (val), u16 (val)
            local v1

            if (if a1 == nil then nil else tonumber(a1)) == nil then
                return
            end

            local v2 = MomentsGetMomentsUserStore(false)

            if FFlagMomentsRefreshProfileOnPostStatus then
                if u30.current ~= a1 then
                    u30.current = a1

                    if u44 then
                        v2.evictUserMoments(v1)
                    end
                end
            elseif FFlagMomentsOptimisticProfilePending and u30.current ~= a1 then
                u30.current = a1

                if u44 then
                    v2.evictUserMoments(v1)
                end
            end

            local u22 = false
            ;((v2.getUserMoments(v1)):andThen(function(a1)
                -- Line: 83
                -- upvalues: u22 (ref), u21 (upval), u6_2 (upval), u11 (upval), u16 (upval)
                if not u22 then
                    u21(false)
                    u6_2(a1.moments)
                    u11(a1.nextCursor)
                    u16(a1.nextCursor ~= nil)
                end
            end)):catch(function() -- Line: 91; upvalues: u22 (ref), u21 (upval)
                if not u22 then
                    u21(true)
                end
            end)

            return function() -- Line: 96; upvalues: u22 (ref)
                u22 = true
            end
        end,
        v4
    )

    if FFlagMomentsRefreshProfileOnPostStatus or FFlagMomentsOptimisticProfilePending then
        v4 = {a1, a2, u44}
        React.useEffect(
            function()
                -- Line: 102
                -- upvalues: u44 (val), a2 (val), u6 (upval), a1 (val), MomentsGetMomentsUserStore (upval)
                if not u44 then
                    return
                end

                local v1 = a2 or u6

                if v1 == nil then
                    return
                end

                local u8 = v1.OnUnhide:Connect(function()
                    -- Line: 110
                    -- upvalues: a1 (upval), MomentsGetMomentsUserStore (upval)
                    local v1 = if a1 == nil then nil else tonumber(a1)

                    if v1 ~= nil then
                        MomentsGetMomentsUserStore(false).invalidateUser(v1)
                    end
                end)

                return function() -- Line: 116; upvalues: u8 (val)
                    u8:Disconnect()
                end
            end,
            v4
        )
    end

    v4 = {a1, u10, u15, u25}
    local v5 = React.useCallback(
        function()
            -- Line: 122
            -- upvalues: a1 (val), u10 (val), u15 (val), u25 (val), u26 (val), MomentsGetMomentsUserStore (upval)
            -- upvalues: u6_2 (val), Cryo (upval), u16 (val), u11 (val)
            local v1 = if a1 == nil then nil else tonumber(a1)

            if v1 ~= nil and u10 ~= nil and u15 and not u25 then
                u26(true)

                ;(((MomentsGetMomentsUserStore(false).getUserMoments(v1, u10)):andThen(function(a1)
                    -- Line: 130
                    -- upvalues: u6_2 (upval), Cryo (upval), u16 (upval), u10 (upval), u11 (upval)
                    u6_2(function(a1_2) -- Line: 131; upvalues: Cryo (upval), a1 (val)
                        return Cryo.List.join(a1_2, a1.moments)
                    end)

                    local v1 = u16
                    local v2 = false

                    if a1.nextCursor ~= nil then
                        v2 = a1.nextCursor ~= u10
                    end

                    v1(v2)
                    u11(a1.nextCursor)
                end)):catch(function() -- Line: 138
                end)):finally(function() -- Line: 139; upvalues: u26 (upval)
                    u26(false)
                end)
            end
        end,
        v4
    )
    local v6 = u5
    local u199 = nil

    if FFlagMomentsRemoveDeletedFromProfile or FFlagMomentsOptimisticProfilePending then
        u199 = SignalsReact.useSignalState(GetDeletedMomentsStore(false).getDeletedIds)
        local u200 = u199
        local v7 = {u5, u200}
        v6 = React.useMemo(
            function() -- Line: 156; upvalues: u200 (val), u5 (val)
                if #u200 == 0 then
                    return u5
                end

                local v1 = {}

                for i, j in u5 do
                    if not table.find(u200, j.momentId) then
                        table.insert(v1, j)
                    end
                end

                return v1
            end,
            v7
        )
    end

    if FFlagMomentsOptimisticProfilePending then
        local u216 = if a1 == nil then nil else tonumber(a1)
        local v8, u221 = React.useState({})
        local v9 = {u216, u5, u64, u199}
        local u241 = React.useMemo(
            function() -- Line: 172; upvalues: u216 (val), u64 (val), u5 (val), u199 (ref)
                local feedItemId, feedItemId_2, publishedMoment
                local v1 = not (u216 == nil) and u64[u216] or {}
                local v2 = {}
                local v3 = {}

                for i, j in u5 do
                    v3[j.momentId] = true
                    feedItemId_2 = j.recommendationMetadata.feedItemId

                    if feedItemId_2 ~= nil and feedItemId_2 ~= "" then
                        v3[feedItemId_2] = true
                    end
                end

                local v4 = nil
                local v5 = nil

                for k, n in v1, v4, v5 do
                    publishedMoment = n.publishedMoment

                    if publishedMoment ~= nil then
                        feedItemId = publishedMoment.recommendationMetadata.feedItemId

                        if v3[publishedMoment.momentId] then
                            v2[n.moment.momentId] = true
                        elseif feedItemId == nil then
                            if u199 ~= nil and table.find(u199, publishedMoment.momentId) ~= nil then
                                v2[n.moment.momentId] = true
                            end
                        elseif v3[feedItemId]
                            or u199 ~= nil and table.find(u199, publishedMoment.momentId) ~= nil then
                            v2[n.moment.momentId] = true
                        end
                    end
                end

                return v2
            end,
            v9
        )
        local v10 = {u241}

        React.useEffect(
            function() -- Line: 201; upvalues: u221 (val), u241 (val)
                u221(function(a1) -- Line: 204; upvalues: u241 (upval)
                    local v1 = table.clone(a1)
                    local v2 = false

                    for i in u241 do
                        if not v1[i] then
                            v1[i] = true
                            v2 = true
                        end
                    end

                    if v2 then
                        return v1
                    end

                    return a1
                end)
            end,
            v10
        )

        local v11 = if u216 == nil then nil else u64[u216]

        if v11 ~= nil and #v11 > 0 then
            local moment
            v9 = {}

            for i, j in v11 do
                moment = j.moment

                if not u241[moment.momentId] and not v8[moment.momentId] then
                    table.insert(v9, moment)
                end
            end

            if #v9 > 0 then
                v6 = Cryo.List.join(v9, v6)
            end
        end
    end

    return {
        moments = v6,
        hasMore = u15,
        hasFailed = v1,
        isLoadingMore = u25,
        loadMore = v5,
    }
end