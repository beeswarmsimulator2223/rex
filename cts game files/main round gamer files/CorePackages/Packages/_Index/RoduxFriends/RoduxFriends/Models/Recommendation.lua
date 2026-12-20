-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends.Models.Recommendation
-- Decompile time: 3.73 ms

local RoduxFriends = script:FindFirstAncestor("RoduxFriends")
local Parent = RoduxFriends.Parent
local mockId = require(script.Parent.mockId)

require(script.Parent.Parent.roduxFriendsTypes)

local llama = require(Parent.llama)
local RecommendationContextType = require(RoduxFriends.Enums.RecommendationContextType)
local u24 = {}

function u24.new(a1) -- Line: 10; upvalues: u24 (val)
    assert((u24.isValid(a1)))

    u24.__index = u24
    local v1 = {
        id = a1.id,
        entityId = a1.entityId,
        rank = a1.rank,
        contextType = a1.contextType,
        mutualFriendsList = a1.mutualFriendsList,
        mutualFriendsCount = a1.mutualFriendsCount,
        thumbnailEntities = a1.thumbnailEntities,
        entityDisplayName = a1.entityDisplayName,
    }

    setmetatable(v1, u24)

    return v1
end

function u24.mock(a1)
    -- Line: 31
    -- upvalues: mockId (val), RecommendationContextType (val), llama (val), u24 (val)
    -- types: a1: table?
    local v1 = llama.Dictionary.join(
        {id = mockId(), contextType = RecommendationContextType.MutualFriends},
        a1
    )
    local new = u24.new
    local v2 = {id = v1.id, mutualFriendsList = v1.mutualFriendsList}
    local rank = v1.rank or tonumber(v1.id)
    v2.rank = rank
    v2.contextType = v1.contextType
    v2.mutualFriendsCount = if not v1.mutualFriendsCount then
        v1.mutualFriendsList and #v1.mutualFriendsList or 0
    else
        v1.mutualFriendsCount

    return (new(v2))
end

function u24.isValid(a1) -- Line: 48; upvalues: RecommendationContextType (val)
    if not a1 then
        return false, "Expected recommendation information to be given"
    end

    if not a1.id then
        return false, "Expected user's id to be given"
    end

    if not a1.rank then
        return false, "Expected user's rank to be given"
    end

    if a1.contextType and RecommendationContextType.isEnumValue(a1.contextType) then
        if a1.mutualFriendsList and type(a1.mutualFriendsList) ~= "table" then
            return false, "mutualFriendList must be a table of strings"
        end

        if a1.mutualFriendsCount and type(a1.mutualFriendsCount) ~= "number" then
            return false, "mutualFriendsCount must be a number"
        end

        if a1.contextType == RecommendationContextType.Contacts and not a1.entityId then
            return false, "entity Id must be given for Contacts recommendation type"
        end

        return true, "Valid Recommendation"
    end

    return false, "Expected contextType to be given"
end

function u24.isEqual(a1, a2) -- Line: 74; upvalues: llama (val)
    local v1 = false

    if a1.id == a2.id then
        v1 = llama.List.equals(a1.mutualFriendsList, a2.mutualFriendsList)

        if v1 then
            v1 = false

            if a1.rank == a2.rank then
                v1 = false

                if a1.contextType == a2.contextType then
                    v1 = a1.mutualFriendsCount == a2.mutualFriendsCount
                end
            end
        end
    end

    return v1
end

function u24.format(a1) -- Line: 85; upvalues: RecommendationContextType (val), u24 (val), llama (val)
    local None = a1.contextType and RecommendationContextType.fromRawValue(a1.contextType)
        or RecommendationContextType.None
    return u24.new(
        llama.Dictionary.join(
            a1,
            {
                id = a1.id,
                entityId = if a1.contactId == "" then nil else a1.contactId,
                contextType = None,
                mutualFriendsCount = if not a1.mutualFriendsCount then
                    if not a1.mutualFriendsList then 0 else #a1.mutualFriendsList
                else
                    a1.mutualFriendsCount,
                contactId = contactId,
                thumbnailEntities = a1.thumbnailEntities,
                entityDisplayName = if None ~= RecommendationContextType.Contacts then nil else a1.displayName,
            }
        )
    )
end

return u24