-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.friend_recommendation_data
-- Decompile time: 8.29 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 60; upvalues: u19 (val), u20 (val); types: a1: table?
    local v1 = {}
    local recommendation_type = if a1 == nil then
        assert(u19.FriendRecommendationData_RecommendationType.fromNumber(0), "Enum has no 0 default")
    else
        if a1.recommendation_type ~= nil then
            a1.recommendation_type
        else
            assert(u19.FriendRecommendationData_RecommendationType.fromNumber(0), "Enum has no 0 default")
    v1.recommendation_type = recommendation_type
    v1.context_type = if a1 == nil then
        nil
    else
        if a1.context_type ~= nil then a1.context_type else nil
    v1.mutual_friends_count = if a1 == nil then
        nil
    else
        if a1.mutual_friends_count ~= nil then a1.mutual_friends_count else nil
    v1.contact_name = if a1 == nil then
        nil
    else
        if a1.contact_name ~= nil then a1.contact_name else nil
    v1.avatar_thumbnail_url = if a1 == nil then
        nil
    else
        if a1.avatar_thumbnail_url ~= nil then a1.avatar_thumbnail_url else nil
    v1.headshot_thumbnail_url = if a1 == nil then
        nil
    else
        if a1.headshot_thumbnail_url ~= nil then a1.headshot_thumbnail_url else nil

    return (setmetatable(v1, u20))
end

function u20.encode(a1) -- Line: 79; upvalues: u19 (val), proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.recommendation_type ~= nil then
        if a1.recommendation_type == nil then
            if a1.recommendation_type
                ~= u19.FriendRecommendationData_RecommendationType.fromNumber(0) then
                v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
                v1, v2 = proto.writeVarInt(v1, v2, u19.FriendRecommendationData_RecommendationType.toNumber(a1.recommendation_type))
                v3 = v1
                v4 = v2
            end
        elseif a1.recommendation_type ~= 0
            or a1.recommendation_type
                ~= u19.FriendRecommendationData_RecommendationType.fromNumber(0) then
            v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.FriendRecommendationData_RecommendationType.toNumber(a1.recommendation_type))
            v3 = v1
            v4 = v2
        end
    end

    if a1.context_type ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.context_type)
        v3 = v1
        v4 = v2
    end

    if a1.mutual_friends_count ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.mutual_friends_count)
        v3 = v1
        v4 = v2
    end

    if a1.contact_name ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.contact_name)
        v3 = v1
        v4 = v2
    end

    if a1.avatar_thumbnail_url ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.avatar_thumbnail_url)
        v3 = v1
        v4 = v2
    end

    if a1.headshot_thumbnail_url ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 6, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.headshot_thumbnail_url)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u20.decode(a1) -- Line: 128; upvalues: u20 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u20.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 ~= proto.wireTypes.varint then
            if v2 ~= proto.wireTypes.lengthDelimited then
                if v2 == proto.wireTypes.i32 then
                    v4, v5 = proto.readFixed32(v8, v7)
                    v7 = v5
                elseif v2 ~= proto.wireTypes.i64 then
                    error("Unsupported wire type: " .. v2)
                else
                    v4, v5 = proto.readFixed64(v8, v7)
                    v7 = v5
                end
            elseif v1 == 2 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.context_type = buffer.tostring(v4)
            elseif v1 == 4 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.contact_name = buffer.tostring(v4)
            elseif v1 == 5 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.avatar_thumbnail_url = buffer.tostring(v4)
            elseif v1 ~= 6 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.headshot_thumbnail_url = buffer.tostring(v4)
            end
        elseif v1 == 1 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.recommendation_type = u19.FriendRecommendationData_RecommendationType.fromNumber(v3)
                or v3
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.mutual_friends_count = v4
        end
    end

    return v6
end

function u20.jsonEncode(a1) -- Line: 198; upvalues: u19 (val)
    local v1 = {}

    if a1.recommendation_type ~= nil then
        local recommendation_type_2

        if a1.recommendation_type == nil then
            if a1.recommendation_type
                ~= u19.FriendRecommendationData_RecommendationType.fromNumber(0) then
                recommendation_type_2 = if typeof(a1.recommendation_type) ~= "number" then
                    u19.FriendRecommendationData_RecommendationType.toNumber(a1.recommendation_type)
                else
                    a1.recommendation_type
                v1.recommendationType = recommendation_type_2
            end
        elseif a1.recommendation_type ~= 0
            or a1.recommendation_type
                ~= u19.FriendRecommendationData_RecommendationType.fromNumber(0) then
            recommendation_type_2 = if typeof(a1.recommendation_type) ~= "number" then
                u19.FriendRecommendationData_RecommendationType.toNumber(a1.recommendation_type)
            else
                a1.recommendation_type
            v1.recommendationType = recommendation_type_2
        end
    end

    if a1.context_type ~= nil then
        v1.contextType = a1.context_type
    end

    if a1.mutual_friends_count ~= nil then
        v1.mutualFriendsCount = a1.mutual_friends_count
    end

    if a1.contact_name ~= nil then
        v1.contactName = a1.contact_name
    end

    if a1.avatar_thumbnail_url ~= nil then
        v1.avatarThumbnailUrl = a1.avatar_thumbnail_url
    end

    if a1.headshot_thumbnail_url ~= nil then
        v1.headshotThumbnailUrl = a1.headshot_thumbnail_url
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 236; upvalues: u20 (val), u19 (val); types: a1: table
    local v1 = u20.new()

    if a1.recommendation_type ~= nil then
        local recommendation_type_2 = if typeof(a1.recommendation_type) ~= "number" then
            u19.FriendRecommendationData_RecommendationType.fromName(a1.recommendation_type)
                or a1.recommendation_type
        else
            u19.FriendRecommendationData_RecommendationType.fromNumber(a1.recommendation_type)
                or a1.recommendation_type
        v1.recommendation_type = recommendation_type_2
    end

    if a1.recommendationType ~= nil then
        local recommendationType_2 = if typeof(a1.recommendationType) ~= "number" then
            u19.FriendRecommendationData_RecommendationType.fromName(a1.recommendationType)
                or a1.recommendationType
        else
            u19.FriendRecommendationData_RecommendationType.fromNumber(a1.recommendationType)
                or a1.recommendationType
        v1.recommendation_type = recommendationType_2
    end

    if a1.context_type ~= nil then
        v1.context_type = a1.context_type
    end

    if a1.contextType ~= nil then
        v1.context_type = a1.contextType
    end

    if a1.mutual_friends_count ~= nil then
        v1.mutual_friends_count = a1.mutual_friends_count
    end

    if a1.mutualFriendsCount ~= nil then
        v1.mutual_friends_count = a1.mutualFriendsCount
    end

    if a1.contact_name ~= nil then
        v1.contact_name = a1.contact_name
    end

    if a1.contactName ~= nil then
        v1.contact_name = a1.contactName
    end

    if a1.avatar_thumbnail_url ~= nil then
        v1.avatar_thumbnail_url = a1.avatar_thumbnail_url
    end

    if a1.avatarThumbnailUrl ~= nil then
        v1.avatar_thumbnail_url = a1.avatarThumbnailUrl
    end

    if a1.headshot_thumbnail_url ~= nil then
        v1.headshot_thumbnail_url = a1.headshot_thumbnail_url
    end

    if a1.headshotThumbnailUrl ~= nil then
        v1.headshot_thumbnail_url = a1.headshotThumbnailUrl
    end

    return v1
end

u20.descriptor = {
    name = "FriendRecommendationData",
    fullName = "roblox.apppageplatform.shared.v1beta1.FriendRecommendationData",
}
u19.FriendRecommendationData = u20

typeRegistry.default:register(u19.FriendRecommendationData)

u19.FriendRecommendationData_RecommendationType = {
    fromNumber = function(a1) -- Line: 317; types: a1: number
        if a1 == 0 then
            return "RECOMMENDATION_TYPE_INVALID"
        end

        if a1 == 1 then
            return "RECOMMENDATION_TYPE_USER"
        end

        if a1 == 2 then
            return "RECOMMENDATION_TYPE_CONTACT"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 329
        if a1 == "RECOMMENDATION_TYPE_INVALID" then
            return 0
        end

        if a1 == "RECOMMENDATION_TYPE_USER" then
            return 1
        end

        if a1 == "RECOMMENDATION_TYPE_CONTACT" then
            return 2
        end

        return a1
    end,
    fromName = function(a1) -- Line: 341; types: a1: string
        if a1 == "RECOMMENDATION_TYPE_INVALID" then
            return "RECOMMENDATION_TYPE_INVALID"
        end

        if a1 == "RECOMMENDATION_TYPE_USER" then
            return "RECOMMENDATION_TYPE_USER"
        end

        if a1 == "RECOMMENDATION_TYPE_CONTACT" then
            return "RECOMMENDATION_TYPE_CONTACT"
        end

        return nil
    end,
}

return {
    FriendRecommendationData = u19.FriendRecommendationData,
    FriendRecommendationData_RecommendationType = u19.FriendRecommendationData_RecommendationType,
}