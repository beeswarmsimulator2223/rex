-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LegacyFriendsRodux.LegacyFriendsRodux.Reducers.Friends
-- Decompile time: 3.08 ms

local LegacyFriendsRodux = script:FindFirstAncestor("LegacyFriendsRodux")
local Parent = LegacyFriendsRodux.Parent
local Immutable = require(Parent.AppCommonLib).Immutable
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local FetchUserFriendsStarted = require(LegacyFriendsRodux.Actions).FetchUserFriendsStarted
local FetchUserFriendsFailed = require(LegacyFriendsRodux.Actions).FetchUserFriendsFailed
local FetchUserFriendsCompleted = (require(LegacyFriendsRodux.Actions)).FetchUserFriendsCompleted

local function setFieldPerUser(a1, a2, a3, a4) -- Line: 11; upvalues: Immutable (val)
    local v1 = a1[a2] or {}
    local JoinDictionaries = Immutable.JoinDictionaries
    local v2 = {}
    v2[a2] = (Immutable.JoinDictionaries(
        v1,
        {[a3] = a4}
    ))

    return JoinDictionaries(a1, v2)
end

local function setRetrievalStatus(a1, a2, a3) -- Line: 20; upvalues: setFieldPerUser (val)
    return setFieldPerUser(a1, "retrievalStatus", a2, a3)
end

local function setRetrievalFailureResponse(a1, a2, a3) -- Line: 24; upvalues: setFieldPerUser (val)
    return setFieldPerUser(a1, "retrievalFailureResponse", a2, a3)
end

return function(a1, a2)
    -- Line: 28
    -- upvalues: FetchUserFriendsStarted (val), RetrievalStatus (val), setFieldPerUser (val)
    -- upvalues: FetchUserFriendsFailed (val), FetchUserFriendsCompleted (val)
    local v1 = a1 or {retrievalStatus = {}, retrievalFailureResponse = {}}

    if a2.type == FetchUserFriendsStarted.name then
        return (setFieldPerUser(v1, "retrievalStatus", a2.userId, RetrievalStatus.Fetching))
    end

    if a2.type == FetchUserFriendsFailed.name then
        return (setFieldPerUser(setFieldPerUser(v1, "retrievalStatus", a2.userId, RetrievalStatus.Failed), "retrievalFailureResponse", a2.userId, a2.response))
    end

    if a2.type == FetchUserFriendsCompleted.name then
        v1 = setFieldPerUser(v1, "retrievalStatus", a2.userId, RetrievalStatus.Done)
    end

    return v1
end