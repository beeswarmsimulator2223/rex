-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.universe_user_follow_limit_data
-- Decompile time: 4.23 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 47; upvalues: u20 (val); types: a1: table?
    local v1 = {
        following_count_by_type = if a1 == nil then
            0
        else
            if a1.following_count_by_type ~= nil then a1.following_count_by_type else 0,
    }
    v1.following_limit_by_type = if a1 == nil then
        0
    else
        if a1.following_limit_by_type ~= nil then a1.following_limit_by_type else 0

    return (setmetatable(v1, u20))
end

function u20.encode(a1) -- Line: 60; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.following_count_by_type ~= nil and a1.following_count_by_type ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.following_count_by_type)
        v3 = v1
        v4 = v2
    end

    if a1.following_limit_by_type ~= nil and a1.following_limit_by_type ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.following_limit_by_type)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u20.decode(a1) -- Line: 79; upvalues: u20 (val), proto (val); types: a1: buffer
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
            if v2 == proto.wireTypes.lengthDelimited then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            elseif v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.following_count_by_type = v4
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.following_limit_by_type = v4
        end
    end

    return v6
end

function u20.jsonEncode(a1) -- Line: 127
    local v1 = {}

    if a1.following_count_by_type ~= nil and a1.following_count_by_type ~= 0 then
        v1.followingCountByType = a1.following_count_by_type
    end

    if a1.following_limit_by_type ~= nil and a1.following_limit_by_type ~= 0 then
        v1.followingLimitByType = a1.following_limit_by_type
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 141; upvalues: u20 (val); types: a1: table
    local v1 = u20.new()

    if a1.following_count_by_type ~= nil then
        v1.following_count_by_type = a1.following_count_by_type
    end

    if a1.followingCountByType ~= nil then
        v1.following_count_by_type = a1.followingCountByType
    end

    if a1.following_limit_by_type ~= nil then
        v1.following_limit_by_type = a1.following_limit_by_type
    end

    if a1.followingLimitByType ~= nil then
        v1.following_limit_by_type = a1.followingLimitByType
    end

    return v1
end

u20.descriptor = {
    name = "UniverseUserFollowLimitData",
    fullName = "roblox.apppageplatform.shared.v1beta1.UniverseUserFollowLimitData",
}
v1.UniverseUserFollowLimitData = u20

typeRegistry.default:register(v1.UniverseUserFollowLimitData)

return {UniverseUserFollowLimitData = v1.UniverseUserFollowLimitData}