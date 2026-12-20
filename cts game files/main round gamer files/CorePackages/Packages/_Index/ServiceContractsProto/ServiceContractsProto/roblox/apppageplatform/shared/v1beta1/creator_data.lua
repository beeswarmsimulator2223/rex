-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.creator_data
-- Decompile time: 5.49 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 45; upvalues: u20 (val); types: a1: table?
    local v1 = {
        creator_type = if a1 == nil then "" else if a1.creator_type ~= nil then a1.creator_type else "",
    }
    v1.creator_id = if a1 == nil then 0 else if a1.creator_id ~= nil then a1.creator_id else 0
    v1.creator_name = if a1 == nil then
        ""
    else
        if a1.creator_name ~= nil then a1.creator_name else ""
    v1.is_verified = if a1 == nil then
        false
    else
        if a1.is_verified ~= nil then a1.is_verified else false

    return (setmetatable(v1, u20))
end

function u20.encode(a1) -- Line: 54; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.creator_type ~= nil and a1.creator_type ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.creator_type)
        v3 = v1
        v4 = v2
    end

    if a1.creator_id ~= nil and a1.creator_id ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.creator_id)
        v3 = v1
        v4 = v2
    end

    if a1.creator_name ~= nil and a1.creator_name ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.creator_name)
        v3 = v1
        v4 = v2
    end

    if a1.is_verified then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.is_verified then 0 else 1)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u20.decode(a1) -- Line: 83; upvalues: u20 (val), proto (val); types: a1: buffer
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
                v6.creator_type = buffer.tostring(v4)
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.creator_name = buffer.tostring(v4)
            end
        elseif v1 == 2 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.creator_id = v4
        elseif v1 ~= 4 then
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

function u20.jsonEncode(a1) -- Line: 141
    local v1 = {}

    if a1.creator_type ~= nil and a1.creator_type ~= "" then
        v1.creatorType = a1.creator_type
    end

    if a1.creator_id ~= nil and a1.creator_id ~= 0 then
        v1.creatorId = a1.creator_id
    end

    if a1.creator_name ~= nil and a1.creator_name ~= "" then
        v1.creatorName = a1.creator_name
    end

    if a1.is_verified then
        v1.isVerified = a1.is_verified
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 163; upvalues: u20 (val); types: a1: table
    local v1 = u20.new()

    if a1.creator_type ~= nil then
        v1.creator_type = a1.creator_type
    end

    if a1.creatorType ~= nil then
        v1.creator_type = a1.creatorType
    end

    if a1.creator_id ~= nil then
        v1.creator_id = a1.creator_id
    end

    if a1.creatorId ~= nil then
        v1.creator_id = a1.creatorId
    end

    if a1.creator_name ~= nil then
        v1.creator_name = a1.creator_name
    end

    if a1.creatorName ~= nil then
        v1.creator_name = a1.creatorName
    end

    if a1.is_verified ~= nil then
        v1.is_verified = a1.is_verified
    end

    if a1.isVerified ~= nil then
        v1.is_verified = a1.isVerified
    end

    return v1
end

u20.descriptor = {name = "CreatorData", fullName = "roblox.apppageplatform.shared.v1beta1.CreatorData"}
v1.CreatorData = u20

typeRegistry.default:register(v1.CreatorData)

return {CreatorData = v1.CreatorData}