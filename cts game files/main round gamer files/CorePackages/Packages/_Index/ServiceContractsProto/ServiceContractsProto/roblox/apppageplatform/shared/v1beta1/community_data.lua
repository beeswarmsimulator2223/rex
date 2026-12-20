-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.community_data
-- Decompile time: 6.63 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 47; upvalues: u20 (val); types: a1: table?
    local v1 = {id = if a1 == nil then "" else if a1.id ~= nil then a1.id else ""}
    v1.name = if a1 == nil then "" else if a1.name ~= nil then a1.name else ""
    v1.member_count = if a1 == nil then
        0
    else
        if a1.member_count ~= nil then a1.member_count else 0
    v1.description = if a1 == nil then
        ""
    else
        if a1.description ~= nil then a1.description else ""
    v1.is_verified = if a1 == nil then
        false
    else
        if a1.is_verified ~= nil then a1.is_verified else false

    return (setmetatable(v1, u20))
end

function u20.encode(a1) -- Line: 57; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.id ~= nil and a1.id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.id)
        v3 = v1
        v4 = v2
    end

    if a1.name ~= nil and a1.name ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.name)
        v3 = v1
        v4 = v2
    end

    if a1.member_count ~= nil and a1.member_count ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.member_count)
        v3 = v1
        v4 = v2
    end

    if a1.description ~= nil and a1.description ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.description)
        v3 = v1
        v4 = v2
    end

    if a1.is_verified then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.is_verified then 0 else 1)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u20.decode(a1) -- Line: 91; upvalues: u20 (val), proto (val); types: a1: buffer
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
            elseif v1 == 1 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.id = buffer.tostring(v4)
            elseif v1 == 2 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.name = buffer.tostring(v4)
            elseif v1 ~= 4 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.description = buffer.tostring(v4)
            end
        elseif v1 == 3 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.member_count = v4
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_verified = v4
        end
    end

    return v6
end

function u20.jsonEncode(a1) -- Line: 154
    local v1 = {}

    if a1.id ~= nil and a1.id ~= "" then
        v1.id = a1.id
    end

    if a1.name ~= nil and a1.name ~= "" then
        v1.name = a1.name
    end

    if a1.member_count ~= nil and a1.member_count ~= 0 then
        v1.memberCount = a1.member_count
    end

    if a1.description ~= nil and a1.description ~= "" then
        v1.description = a1.description
    end

    if a1.is_verified then
        v1.isVerified = a1.is_verified
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 180; upvalues: u20 (val); types: a1: table
    local v1 = u20.new()

    if a1.id ~= nil then
        v1.id = a1.id
    end

    if a1.name ~= nil then
        v1.name = a1.name
    end

    if a1.member_count ~= nil then
        v1.member_count = a1.member_count
    end

    if a1.memberCount ~= nil then
        v1.member_count = a1.memberCount
    end

    if a1.description ~= nil then
        v1.description = a1.description
    end

    if a1.is_verified ~= nil then
        v1.is_verified = a1.is_verified
    end

    if a1.isVerified ~= nil then
        v1.is_verified = a1.isVerified
    end

    return v1
end

u20.descriptor = {name = "CommunityData", fullName = "roblox.apppageplatform.shared.v1beta1.CommunityData"}
v1.CommunityData = u20

typeRegistry.default:register(v1.CommunityData)

return {CommunityData = v1.CommunityData}