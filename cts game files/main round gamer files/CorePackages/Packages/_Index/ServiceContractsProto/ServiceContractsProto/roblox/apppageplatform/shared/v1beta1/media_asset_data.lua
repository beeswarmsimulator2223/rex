-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.media_asset_data
-- Decompile time: 5.61 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 47; upvalues: u20 (val); types: a1: table?
    local v1 = {
        image_id = if a1 == nil then "" else if a1.image_id ~= nil then a1.image_id else "",
    }
    v1.asset_type_id = if a1 == nil then
        0
    else
        if a1.asset_type_id ~= nil then a1.asset_type_id else 0
    v1.video_hash = if a1 == nil then "" else if a1.video_hash ~= nil then a1.video_hash else ""
    v1.video_id = if a1 == nil then "" else if a1.video_id ~= nil then a1.video_id else ""
    v1.video_title = if a1 == nil then
        ""
    else
        if a1.video_title ~= nil then a1.video_title else ""

    return (setmetatable(v1, u20))
end

function u20.encode(a1) -- Line: 57; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.image_id ~= nil and a1.image_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.image_id)
        v3 = v1
        v4 = v2
    end

    if a1.asset_type_id ~= nil and a1.asset_type_id ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.asset_type_id)
        v3 = v1
        v4 = v2
    end

    if a1.video_hash ~= nil and a1.video_hash ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.video_hash)
        v3 = v1
        v4 = v2
    end

    if a1.video_id ~= nil and a1.video_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.video_id)
        v3 = v1
        v4 = v2
    end

    if a1.video_title ~= nil and a1.video_title ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.video_title)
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
                v6.image_id = buffer.tostring(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.video_hash = buffer.tostring(v4)
            elseif v1 == 4 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.video_id = buffer.tostring(v4)
            elseif v1 ~= 5 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.video_title = buffer.tostring(v4)
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.asset_type_id = v4
        end
    end

    return v6
end

function u20.jsonEncode(a1) -- Line: 154
    local v1 = {}

    if a1.image_id ~= nil and a1.image_id ~= "" then
        v1.imageId = a1.image_id
    end

    if a1.asset_type_id ~= nil and a1.asset_type_id ~= 0 then
        v1.assetTypeId = a1.asset_type_id
    end

    if a1.video_hash ~= nil and a1.video_hash ~= "" then
        v1.videoHash = a1.video_hash
    end

    if a1.video_id ~= nil and a1.video_id ~= "" then
        v1.videoId = a1.video_id
    end

    if a1.video_title ~= nil and a1.video_title ~= "" then
        v1.videoTitle = a1.video_title
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 180; upvalues: u20 (val); types: a1: table
    local v1 = u20.new()

    if a1.image_id ~= nil then
        v1.image_id = a1.image_id
    end

    if a1.imageId ~= nil then
        v1.image_id = a1.imageId
    end

    if a1.asset_type_id ~= nil then
        v1.asset_type_id = a1.asset_type_id
    end

    if a1.assetTypeId ~= nil then
        v1.asset_type_id = a1.assetTypeId
    end

    if a1.video_hash ~= nil then
        v1.video_hash = a1.video_hash
    end

    if a1.videoHash ~= nil then
        v1.video_hash = a1.videoHash
    end

    if a1.video_id ~= nil then
        v1.video_id = a1.video_id
    end

    if a1.videoId ~= nil then
        v1.video_id = a1.videoId
    end

    if a1.video_title ~= nil then
        v1.video_title = a1.video_title
    end

    if a1.videoTitle ~= nil then
        v1.video_title = a1.videoTitle
    end

    return v1
end

u20.descriptor = {name = "MediaAssetData", fullName = "roblox.apppageplatform.shared.v1beta1.MediaAssetData"}
v1.MediaAssetData = u20

typeRegistry.default:register(v1.MediaAssetData)

return {MediaAssetData = v1.MediaAssetData}