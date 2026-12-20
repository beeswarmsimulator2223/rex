-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.song_data
-- Decompile time: 8.79 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 53; upvalues: u20 (val); types: a1: table?
    local v1 = {id = if a1 == nil then "" else if a1.id ~= nil then a1.id else ""}
    v1.media_asset_id = if a1 == nil then
        ""
    else
        if a1.media_asset_id ~= nil then a1.media_asset_id else ""
    v1.title = if a1 == nil then "" else if a1.title ~= nil then a1.title else ""
    v1.artist = if a1 == nil then "" else if a1.artist ~= nil then a1.artist else ""
    v1.album = if a1 == nil then "" else if a1.album ~= nil then a1.album else ""
    v1.album_art_asset_id = if a1 == nil then
        0
    else
        if a1.album_art_asset_id ~= nil then a1.album_art_asset_id else 0
    v1.is_private = if a1 == nil then
        false
    else
        if a1.is_private ~= nil then a1.is_private else false
    v1.duration = if a1 == nil then 0 else if a1.duration ~= nil then a1.duration else 0

    return (setmetatable(v1, u20))
end

function u20.encode(a1) -- Line: 66; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.id ~= nil and a1.id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.id)
        v3 = v1
        v4 = v2
    end

    if a1.media_asset_id ~= nil and a1.media_asset_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.media_asset_id)
        v3 = v1
        v4 = v2
    end

    if a1.title ~= nil and a1.title ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.title)
        v3 = v1
        v4 = v2
    end

    if a1.artist ~= nil and a1.artist ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.artist)
        v3 = v1
        v4 = v2
    end

    if a1.album ~= nil and a1.album ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.album)
        v3 = v1
        v4 = v2
    end

    if a1.album_art_asset_id ~= nil and a1.album_art_asset_id ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 6, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.album_art_asset_id)
        v3 = v1
        v4 = v2
    end

    if a1.is_private then
        v1, v2 = proto.writeTag(v3, v4, 7, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.is_private then 0 else 1)
        v3 = v1
        v4 = v2
    end

    if a1.duration ~= nil and a1.duration ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 8, proto.wireTypes.i64)
        v1, v2 = proto.writeDouble(v1, v2, a1.duration)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u20.decode(a1) -- Line: 115; upvalues: u20 (val), proto (val); types: a1: buffer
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
                elseif v1 ~= 8 then
                    v4, v5 = proto.readFixed64(v8, v7)
                    v7 = v5
                else
                    v4, v5 = proto.readDouble(v8, v7)
                    v7 = v5
                    v6.duration = v4
                end
            elseif v1 == 1 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.id = buffer.tostring(v4)
            elseif v1 == 2 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.media_asset_id = buffer.tostring(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.title = buffer.tostring(v4)
            elseif v1 == 4 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.artist = buffer.tostring(v4)
            elseif v1 ~= 5 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.album = buffer.tostring(v4)
            end
        elseif v1 == 6 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.album_art_asset_id = v4
        elseif v1 ~= 7 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_private = v4
        end
    end

    return v6
end

function u20.jsonEncode(a1) -- Line: 193; upvalues: proto (val)
    local v1 = {}

    if a1.id ~= nil and a1.id ~= "" then
        v1.id = a1.id
    end

    if a1.media_asset_id ~= nil and a1.media_asset_id ~= "" then
        v1.mediaAssetId = a1.media_asset_id
    end

    if a1.title ~= nil and a1.title ~= "" then
        v1.title = a1.title
    end

    if a1.artist ~= nil and a1.artist ~= "" then
        v1.artist = a1.artist
    end

    if a1.album ~= nil and a1.album ~= "" then
        v1.album = a1.album
    end

    if a1.album_art_asset_id ~= nil and a1.album_art_asset_id ~= 0 then
        v1.albumArtAssetId = a1.album_art_asset_id
    end

    if a1.is_private then
        v1.isPrivate = a1.is_private
    end

    if a1.duration ~= nil and a1.duration ~= 0 then
        v1.duration = proto.json.serializeNumber(a1.duration)
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 231; upvalues: u20 (val), proto (val); types: a1: table
    local v1 = u20.new()

    if a1.id ~= nil then
        v1.id = a1.id
    end

    if a1.media_asset_id ~= nil then
        v1.media_asset_id = a1.media_asset_id
    end

    if a1.mediaAssetId ~= nil then
        v1.media_asset_id = a1.mediaAssetId
    end

    if a1.title ~= nil then
        v1.title = a1.title
    end

    if a1.artist ~= nil then
        v1.artist = a1.artist
    end

    if a1.album ~= nil then
        v1.album = a1.album
    end

    if a1.album_art_asset_id ~= nil then
        v1.album_art_asset_id = a1.album_art_asset_id
    end

    if a1.albumArtAssetId ~= nil then
        v1.album_art_asset_id = a1.albumArtAssetId
    end

    if a1.is_private ~= nil then
        v1.is_private = a1.is_private
    end

    if a1.isPrivate ~= nil then
        v1.is_private = a1.isPrivate
    end

    if a1.duration ~= nil then
        v1.duration = proto.json.deserializeNumber(a1.duration)
    end

    return v1
end

u20.descriptor = {name = "SongData", fullName = "roblox.apppageplatform.shared.v1beta1.SongData"}
v1.SongData = u20

typeRegistry.default:register(v1.SongData)

return {SongData = v1.SongData}