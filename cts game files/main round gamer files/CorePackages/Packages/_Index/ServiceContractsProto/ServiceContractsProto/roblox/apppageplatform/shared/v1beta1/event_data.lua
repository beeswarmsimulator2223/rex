-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.event_data
-- Decompile time: 7.80 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}

require(script.Parent.custom_options)

local u25 = {}
u25.__index = u25

function u25.new(a1) -- Line: 59; upvalues: u25 (val); types: a1: table?
    local v1 = {id = if a1 == nil then "" else if a1.id ~= nil then a1.id else ""}
    v1.title = if a1 == nil then "" else if a1.title ~= nil then a1.title else ""
    v1.subtitle = if a1 == nil then "" else if a1.subtitle ~= nil then a1.subtitle else ""
    v1.event_start = if a1 == nil then
        ""
    else
        if a1.event_start ~= nil then a1.event_start else ""
    v1.event_end = if a1 == nil then "" else if a1.event_end ~= nil then a1.event_end else ""
    v1.user_rsvp = if a1 == nil then
        false
    else
        if a1.user_rsvp ~= nil then a1.user_rsvp else false
    v1.media_asset_id = if a1 == nil then
        0
    else
        if a1.media_asset_id ~= nil then a1.media_asset_id else 0
    v1.description = if a1 == nil then
        ""
    else
        if a1.description ~= nil then a1.description else ""
    v1.rsvp_count = if a1 == nil then 0 else if a1.rsvp_count ~= nil then a1.rsvp_count else 0
    v1.place_id = if a1 == nil then "" else if a1.place_id ~= nil then a1.place_id else ""

    return (setmetatable(v1, u25))
end

function u25.encode(a1) -- Line: 74; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.id ~= nil and a1.id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.id)
        v3 = v1
        v4 = v2
    end

    if a1.title ~= nil and a1.title ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.title)
        v3 = v1
        v4 = v2
    end

    if a1.subtitle ~= nil and a1.subtitle ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.subtitle)
        v3 = v1
        v4 = v2
    end

    if a1.event_start ~= nil and a1.event_start ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.event_start)
        v3 = v1
        v4 = v2
    end

    if a1.event_end ~= nil and a1.event_end ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.event_end)
        v3 = v1
        v4 = v2
    end

    if a1.user_rsvp then
        v1, v2 = proto.writeTag(v3, v4, 6, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.user_rsvp then 0 else 1)
        v3 = v1
        v4 = v2
    end

    if a1.media_asset_id ~= nil and a1.media_asset_id ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 7, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.media_asset_id)
        v3 = v1
        v4 = v2
    end

    if a1.description ~= nil and a1.description ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 8, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.description)
        v3 = v1
        v4 = v2
    end

    if a1.rsvp_count ~= nil and a1.rsvp_count ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 9, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.rsvp_count)
        v3 = v1
        v4 = v2
    end

    if a1.place_id ~= nil and a1.place_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 10, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.place_id)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u25.decode(a1) -- Line: 133; upvalues: u25 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u25.new()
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
                v6.title = buffer.tostring(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.subtitle = buffer.tostring(v4)
            elseif v1 == 4 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.event_start = buffer.tostring(v4)
            elseif v1 == 5 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.event_end = buffer.tostring(v4)
            elseif v1 == 8 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.description = buffer.tostring(v4)
            elseif v1 ~= 10 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.place_id = buffer.tostring(v4)
            end
        elseif v1 == 6 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.user_rsvp = v4
        elseif v1 == 7 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.media_asset_id = v4
        elseif v1 ~= 9 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.rsvp_count = v4
        end
    end

    return v6
end

function u25.jsonEncode(a1) -- Line: 221
    local v1 = {}

    if a1.id ~= nil and a1.id ~= "" then
        v1.id = a1.id
    end

    if a1.title ~= nil and a1.title ~= "" then
        v1.title = a1.title
    end

    if a1.subtitle ~= nil and a1.subtitle ~= "" then
        v1.subtitle = a1.subtitle
    end

    if a1.event_start ~= nil and a1.event_start ~= "" then
        v1.eventStart = a1.event_start
    end

    if a1.event_end ~= nil and a1.event_end ~= "" then
        v1.eventEnd = a1.event_end
    end

    if a1.user_rsvp then
        v1.userRsvp = a1.user_rsvp
    end

    if a1.media_asset_id ~= nil and a1.media_asset_id ~= 0 then
        v1.mediaAssetId = a1.media_asset_id
    end

    if a1.description ~= nil and a1.description ~= "" then
        v1.description = a1.description
    end

    if a1.rsvp_count ~= nil and a1.rsvp_count ~= 0 then
        v1.rsvpCount = a1.rsvp_count
    end

    if a1.place_id ~= nil and a1.place_id ~= "" then
        v1.placeId = a1.place_id
    end

    return v1
end

function u25.jsonDecode(a1) -- Line: 267; upvalues: u25 (val); types: a1: table
    local v1 = u25.new()

    if a1.id ~= nil then
        v1.id = a1.id
    end

    if a1.title ~= nil then
        v1.title = a1.title
    end

    if a1.subtitle ~= nil then
        v1.subtitle = a1.subtitle
    end

    if a1.event_start ~= nil then
        v1.event_start = a1.event_start
    end

    if a1.eventStart ~= nil then
        v1.event_start = a1.eventStart
    end

    if a1.event_end ~= nil then
        v1.event_end = a1.event_end
    end

    if a1.eventEnd ~= nil then
        v1.event_end = a1.eventEnd
    end

    if a1.user_rsvp ~= nil then
        v1.user_rsvp = a1.user_rsvp
    end

    if a1.userRsvp ~= nil then
        v1.user_rsvp = a1.userRsvp
    end

    if a1.media_asset_id ~= nil then
        v1.media_asset_id = a1.media_asset_id
    end

    if a1.mediaAssetId ~= nil then
        v1.media_asset_id = a1.mediaAssetId
    end

    if a1.description ~= nil then
        v1.description = a1.description
    end

    if a1.rsvp_count ~= nil then
        v1.rsvp_count = a1.rsvp_count
    end

    if a1.rsvpCount ~= nil then
        v1.rsvp_count = a1.rsvpCount
    end

    if a1.place_id ~= nil then
        v1.place_id = a1.place_id
    end

    if a1.placeId ~= nil then
        v1.place_id = a1.placeId
    end

    return v1
end

u25.descriptor = {name = "EventData", fullName = "roblox.apppageplatform.shared.v1beta1.EventData"}
v1.EventData = u25

typeRegistry.default:register(v1.EventData)

return {EventData = v1.EventData}