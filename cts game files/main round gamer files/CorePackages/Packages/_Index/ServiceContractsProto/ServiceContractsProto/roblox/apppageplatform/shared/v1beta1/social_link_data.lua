-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.social_link_data
-- Decompile time: 3.62 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 47; upvalues: u20 (val); types: a1: table?
    local v1 = {id = if a1 == nil then 0 else if a1.id ~= nil then a1.id else 0}
    v1.title = if a1 == nil then "" else if a1.title ~= nil then a1.title else ""
    v1.url = if a1 == nil then "" else if a1.url ~= nil then a1.url else ""
    v1.type = if a1 == nil then "" else if a1.type ~= nil then a1.type else ""
    v1.community_id = if a1 == nil then
        0
    else
        if a1.community_id ~= nil then a1.community_id else 0

    return (setmetatable(v1, u20))
end

function u20.encode(a1) -- Line: 57; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.id ~= nil and a1.id ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.id)
        v3 = v1
        v4 = v2
    end

    if a1.title ~= nil and a1.title ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.title)
        v3 = v1
        v4 = v2
    end

    if a1.url ~= nil and a1.url ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.url)
        v3 = v1
        v4 = v2
    end

    if a1.type ~= nil and a1.type ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.type)
        v3 = v1
        v4 = v2
    end

    if a1.community_id ~= nil and a1.community_id ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.community_id)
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
            elseif v1 == 2 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.title = buffer.tostring(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.url = buffer.tostring(v4)
            elseif v1 ~= 4 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.type = buffer.tostring(v4)
            end
        elseif v1 == 1 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.id = v4
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.community_id = v4
        end
    end

    return v6
end

function u20.jsonEncode(a1) -- Line: 154
    local v1 = {}

    if a1.id ~= nil and a1.id ~= 0 then
        v1.id = a1.id
    end

    if a1.title ~= nil and a1.title ~= "" then
        v1.title = a1.title
    end

    if a1.url ~= nil and a1.url ~= "" then
        v1.url = a1.url
    end

    if a1.type ~= nil and a1.type ~= "" then
        v1.type = a1.type
    end

    if a1.community_id ~= nil and a1.community_id ~= 0 then
        v1.communityId = a1.community_id
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 180; upvalues: u20 (val); types: a1: table
    local v1 = u20.new()

    if a1.id ~= nil then
        v1.id = a1.id
    end

    if a1.title ~= nil then
        v1.title = a1.title
    end

    if a1.url ~= nil then
        v1.url = a1.url
    end

    if a1.type ~= nil then
        v1.type = a1.type
    end

    if a1.community_id ~= nil then
        v1.community_id = a1.community_id
    end

    if a1.communityId ~= nil then
        v1.community_id = a1.communityId
    end

    return v1
end

u20.descriptor = {name = "SocialLinkData", fullName = "roblox.apppageplatform.shared.v1beta1.SocialLinkData"}
v1.SocialLinkData = u20

typeRegistry.default:register(v1.SocialLinkData)

return {SocialLinkData = v1.SocialLinkData}