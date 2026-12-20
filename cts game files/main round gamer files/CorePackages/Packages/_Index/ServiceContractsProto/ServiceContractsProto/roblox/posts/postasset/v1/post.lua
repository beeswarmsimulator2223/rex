-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.posts.postasset.v1.post
-- Decompile time: 82.62 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local duration = require(script.Parent.Parent.Parent.Parent.Parent.google.protobuf.duration)
local u31 = {}
u31.__index = u31

function u31.new(a1) -- Line: 547; upvalues: u31 (val); types: a1: table?
    local v1 = {
        metadata = if a1 == nil then nil else if a1.metadata ~= nil then a1.metadata else nil,
    }
    v1.tracks = if a1 == nil then {} else if a1.tracks ~= nil then a1.tracks else {}

    return (setmetatable(v1, u31))
end

function u31:encode() -- Line: 554; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.metadata ~= nil then
        v1 = self.metadata:encode()
        local v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
        v2 = v4
        v3 = v5
    end

    if self.tracks ~= nil and #self.tracks > 0 then
        local v6, v7, v8

        for i, j in self.tracks do
            v7 = j:encode()
            v8, v6 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v8, v6 = proto.writeBuffer(v8, v6, v7, buffer.len(v7))
            v2 = v8
            v3 = v6
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u31.decode(a1) -- Line: 577; upvalues: u31 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u31.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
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
            v6.metadata = u19.PostMetadata.decode(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.tracks, (u19.Track.decode(v4)))
        end
    end

    return v6
end

function u31:jsonEncode() -- Line: 625
    local v1 = {}

    if self.metadata ~= nil then
        v1.metadata = self.metadata:jsonEncode()
    end

    if self.tracks ~= nil then
        local v2 = #self.tracks

        if v2 > 0 then
            v2 = {}

            for i, j in self.tracks do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.tracks = v2
        end
    end

    return v1
end

function u31.jsonDecode(a1) -- Line: 643; upvalues: u31 (val), u19 (val); types: a1: table
    local v1 = u31.new()

    if a1.metadata ~= nil then
        v1.metadata = u19.PostMetadata.jsonDecode(a1.metadata)
    end

    if a1.tracks ~= nil then
        local v2 = {}

        for i, j in a1.tracks do
            table.insert(v2, (u19.Track.jsonDecode(j)))
        end

        v1.tracks = v2
    end

    return v1
end

u31.descriptor = {name = "Post", fullName = "roblox.posts.postasset.v1.Post"}
u19.Post = u31

typeRegistry.default:register(u19.Post)

local u43 = {}
u43.__index = u43

function u43.new(a1) -- Line: 676; upvalues: u19 (val), u43 (val); types: a1: table?
    local v1 = {}
    local origin = if a1 == nil then
        assert(u19.PostOrigin.fromNumber(0), "Enum has no 0 default")
    else
        if a1.origin ~= nil then
            a1.origin
        else
            assert(u19.PostOrigin.fromNumber(0), "Enum has no 0 default")
    v1.origin = origin
    v1.caption = if a1 == nil then "" else if a1.caption ~= nil then a1.caption else ""
    v1.total_duration = if a1 == nil then
        nil
    else
        if a1.total_duration ~= nil then a1.total_duration else nil
    v1.content_language = if a1 == nil then
        ""
    else
        if a1.content_language ~= nil then a1.content_language else ""

    return (setmetatable(v1, u43))
end

function u43:encode() -- Line: 687; upvalues: u19 (val), proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.origin ~= nil then
        if self.origin == nil then
            if self.origin ~= u19.PostOrigin.fromNumber(0) then
                v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
                v1, v2 = proto.writeVarInt(v1, v2, u19.PostOrigin.toNumber(self.origin))
                v3 = v1
                v4 = v2
            end
        elseif self.origin ~= 0 or self.origin ~= u19.PostOrigin.fromNumber(0) then
            v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.PostOrigin.toNumber(self.origin))
            v3 = v1
            v4 = v2
        end
    end

    if self.caption ~= nil and self.caption ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.caption)
        v3 = v1
        v4 = v2
    end

    if self.total_duration ~= nil then
        local v5
        v1 = self.total_duration:encode()
        v2, v5 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    if self.content_language ~= nil and self.content_language ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.content_language)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u43.decode(a1) -- Line: 720; upvalues: u43 (val), proto (val), u19 (val), duration (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u43.new()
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
                v6.caption = buffer.tostring(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.total_duration = duration.Duration.decode(v4)
            elseif v1 ~= 4 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.content_language = buffer.tostring(v4)
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.origin = u19.PostOrigin.fromNumber(v3) or v3
        end
    end

    return v6
end

function u43:jsonEncode() -- Line: 778; upvalues: u19 (val)
    local v1 = {}

    if self.origin ~= nil then
        local origin_2

        if self.origin == nil then
            if self.origin ~= u19.PostOrigin.fromNumber(0) then
                origin_2 = if typeof(self.origin) ~= "number" then
                    u19.PostOrigin.toNumber(self.origin)
                else
                    self.origin
                v1.origin = origin_2
            end
        elseif self.origin ~= 0 or self.origin ~= u19.PostOrigin.fromNumber(0) then
            origin_2 = if typeof(self.origin) ~= "number" then
                u19.PostOrigin.toNumber(self.origin)
            else
                self.origin
            v1.origin = origin_2
        end
    end

    if self.caption ~= nil and self.caption ~= "" then
        v1.caption = self.caption
    end

    if self.total_duration ~= nil then
        v1.totalDuration = self.total_duration:jsonEncode()
    end

    if self.content_language ~= nil and self.content_language ~= "" then
        v1.contentLanguage = self.content_language
    end

    return v1
end

function u43.jsonDecode(a1) -- Line: 805; upvalues: u43 (val), u19 (val), duration (val); types: a1: table
    local v1 = u43.new()

    if a1.origin ~= nil then
        local origin_2 = if typeof(a1.origin) ~= "number" then
            u19.PostOrigin.fromName(a1.origin) or a1.origin
        else
            u19.PostOrigin.fromNumber(a1.origin) or a1.origin
        v1.origin = origin_2
    end

    if a1.caption ~= nil then
        v1.caption = a1.caption
    end

    if a1.total_duration ~= nil then
        v1.total_duration = duration.Duration.jsonDecode(a1.total_duration)
    end

    if a1.totalDuration ~= nil then
        v1.total_duration = duration.Duration.jsonDecode(a1.totalDuration)
    end

    if a1.content_language ~= nil then
        v1.content_language = a1.content_language
    end

    if a1.contentLanguage ~= nil then
        v1.content_language = a1.contentLanguage
    end

    return v1
end

u43.descriptor = {name = "PostMetadata", fullName = "roblox.posts.postasset.v1.PostMetadata"}
u19.PostMetadata = u43

typeRegistry.default:register(u19.PostMetadata)

local u55 = {}
u55.__index = u55

function u55.new(a1) -- Line: 851; upvalues: u19 (val), u55 (val); types: a1: table?
    local v1 = {}
    local type = if a1 == nil then
        assert(u19.TrackType.fromNumber(0), "Enum has no 0 default")
    else
        if a1.type ~= nil then
            a1.type
        else
            assert(u19.TrackType.fromNumber(0), "Enum has no 0 default")
    v1.type = type
    v1.slots = if a1 == nil then {} else if a1.slots ~= nil then a1.slots else {}

    return (setmetatable(v1, u55))
end

function u55:encode() -- Line: 860; upvalues: u19 (val), proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.type ~= nil then
        local v4

        if self.type == nil then
            if self.type ~= u19.TrackType.fromNumber(0) then
                v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
                v1, v4 = proto.writeVarInt(v1, v4, u19.TrackType.toNumber(self.type))
                v2 = v1
                v3 = v4
            end
        elseif self.type ~= 0 or self.type ~= u19.TrackType.fromNumber(0) then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, u19.TrackType.toNumber(self.type))
            v2 = v1
            v3 = v4
        end
    end

    if self.slots ~= nil and #self.slots > 0 then
        local v5, v6, v7

        for i, j in self.slots do
            v6 = j:encode()
            v7, v5 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v7, v5 = proto.writeBuffer(v7, v5, v6, buffer.len(v6))
            v2 = v7
            v3 = v5
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u55.decode(a1) -- Line: 884; upvalues: u55 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u55.new()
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
            elseif v1 ~= 2 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.slots, (u19.Slot.decode(v4)))
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.type = u19.TrackType.fromNumber(v3) or v3
        end
    end

    return v6
end

function u55:jsonEncode() -- Line: 932; upvalues: u19 (val)
    local v1 = {}

    if self.type ~= nil then
        local type_2

        if self.type == nil then
            if self.type ~= u19.TrackType.fromNumber(0) then
                type_2 = if typeof(self.type) ~= "number" then
                    u19.TrackType.toNumber(self.type)
                else
                    self.type
                v1.type = type_2
            end
        elseif self.type ~= 0 or self.type ~= u19.TrackType.fromNumber(0) then
            type_2 = if typeof(self.type) ~= "number" then
                u19.TrackType.toNumber(self.type)
            else
                self.type
            v1.type = type_2
        end
    end

    if self.slots ~= nil then
        local v2 = #self.slots

        if v2 > 0 then
            v2 = {}

            for i, j in self.slots do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.slots = v2
        end
    end

    return v1
end

function u55.jsonDecode(a1) -- Line: 954; upvalues: u55 (val), u19 (val); types: a1: table
    local v1 = u55.new()

    if a1.type ~= nil then
        local type_2 = if typeof(a1.type) ~= "number" then
            u19.TrackType.fromName(a1.type) or a1.type
        else
            u19.TrackType.fromNumber(a1.type) or a1.type
        v1.type = type_2
    end

    if a1.slots ~= nil then
        local v2 = {}

        for i, j in a1.slots do
            table.insert(v2, (u19.Slot.jsonDecode(j)))
        end

        v1.slots = v2
    end

    return v1
end

u55.descriptor = {name = "Track", fullName = "roblox.posts.postasset.v1.Track"}
u19.Track = u55

typeRegistry.default:register(u19.Track)

local u67 = {}
u67.__index = u67

function u67.new(a1) -- Line: 989; upvalues: u67 (val); types: a1: table?
    local v1 = {
        slot_id = if a1 == nil then "" else if a1.slot_id ~= nil then a1.slot_id else "",
    }
    v1.time_range = if a1 == nil then nil else if a1.time_range ~= nil then a1.time_range else nil
    v1.content = if a1 == nil then nil else if a1.content ~= nil then a1.content else nil

    return (setmetatable(v1, u67))
end

function u67:encode() -- Line: 997; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.slot_id ~= nil and self.slot_id ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.slot_id)
        v4 = v1
        v5 = v2
    end

    if self.time_range ~= nil then
        v1 = self.time_range:encode()
        v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.content ~= nil then
        if self.content.type == "visual" then
            v1 = self.content.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 10, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        elseif self.content.type == "audio" then
            v1 = self.content.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 11, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        elseif self.content.type == "experience_annotation" then
            v1 = self.content.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 12, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        elseif self.content.type == "avatar_annotation" then
            v1 = self.content.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 13, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        end
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u67.decode(a1) -- Line: 1037; upvalues: u67 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u67.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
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
            v6.slot_id = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.time_range = u19.TimeRange.decode(v4)
        elseif v1 == 10 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.content = {type = "visual", value = u19.VisualSlot.decode(v4)}
        elseif v1 == 11 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.content = {type = "audio", value = u19.AudioSlot.decode(v4)}
        elseif v1 == 12 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.content = {
                type = "experience_annotation",
                value = u19.ExperienceAnnotationSlot.decode(v4),
            }
        elseif v1 ~= 13 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.content = {type = "avatar_annotation", value = u19.AvatarAnnotationSlot.decode(v4)}
        end
    end

    return v6
end

function u67:jsonEncode() -- Line: 1106
    local v1 = {}

    if self.slot_id ~= nil and self.slot_id ~= "" then
        v1.slotId = self.slot_id
    end

    if self.time_range ~= nil then
        v1.timeRange = self.time_range:jsonEncode()
    end

    if self.content ~= nil then
        if self.content.type == "visual" then
            v1.visual = self.content.value:jsonEncode()
            return v1
        end

        if self.content.type == "audio" then
            v1.audio = self.content.value:jsonEncode()
            return v1
        end

        if self.content.type == "experience_annotation" then
            v1.experienceAnnotation = self.content.value:jsonEncode()
            return v1
        end

        if self.content.type == "avatar_annotation" then
            v1.avatarAnnotation = self.content.value:jsonEncode()
        end
    end

    return v1
end

function u67.jsonDecode(a1) -- Line: 1132; upvalues: u67 (val), u19 (val); types: a1: table
    local v1 = u67.new()

    if a1.slot_id ~= nil then
        v1.slot_id = a1.slot_id
    end

    if a1.slotId ~= nil then
        v1.slot_id = a1.slotId
    end

    if a1.time_range ~= nil then
        v1.time_range = u19.TimeRange.jsonDecode(a1.time_range)
    end

    if a1.timeRange ~= nil then
        v1.time_range = u19.TimeRange.jsonDecode(a1.timeRange)
    end

    if a1.visual ~= nil then
        v1.content = {type = "visual", value = u19.VisualSlot.jsonDecode(a1.visual)}
    end

    if a1.audio ~= nil then
        v1.content = {type = "audio", value = u19.AudioSlot.jsonDecode(a1.audio)}
    end

    if a1.experience_annotation ~= nil then
        v1.content = {
            type = "experience_annotation",
            value = u19.ExperienceAnnotationSlot.jsonDecode(a1.experience_annotation),
        }
    end

    if a1.experienceAnnotation ~= nil then
        v1.content = {
            type = "experience_annotation",
            value = u19.ExperienceAnnotationSlot.jsonDecode(a1.experienceAnnotation),
        }
    end

    if a1.avatar_annotation ~= nil then
        v1.content = {
            type = "avatar_annotation",
            value = u19.AvatarAnnotationSlot.jsonDecode(a1.avatar_annotation),
        }
    end

    if a1.avatarAnnotation ~= nil then
        v1.content = {
            type = "avatar_annotation",
            value = u19.AvatarAnnotationSlot.jsonDecode(a1.avatarAnnotation),
        }
    end

    return v1
end

u67.descriptor = {name = "Slot", fullName = "roblox.posts.postasset.v1.Slot"}
u19.Slot = u67

typeRegistry.default:register(u19.Slot)

local u79 = {}
u79.__index = u79

function u79.new(a1) -- Line: 1202; upvalues: u79 (val); types: a1: table?
    local v1 = {
        z_index = if a1 == nil then 0 else if a1.z_index ~= nil then a1.z_index else 0,
    }
    v1.transform = if a1 == nil then nil else if a1.transform ~= nil then a1.transform else nil
    v1.content = if a1 == nil then nil else if a1.content ~= nil then a1.content else nil

    return (setmetatable(v1, u79))
end

function u79:encode() -- Line: 1210; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.z_index ~= nil and self.z_index ~= 0 then
        v1, v2 = proto.writeTag(v4, v5, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.z_index)
        v4 = v1
        v5 = v2
    end

    if self.transform ~= nil then
        v1 = self.transform:encode()
        v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.content ~= nil then
        if self.content.type == "video" then
            v1 = self.content.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 10, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        elseif self.content.type == "image" then
            v1 = self.content.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 11, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        elseif self.content.type == "text_label" then
            v1 = self.content.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 12, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        elseif self.content.type == "scene" then
            v1 = self.content.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 13, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        end
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u79.decode(a1) -- Line: 1250; upvalues: u79 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u79.new()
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
                v6.transform = u19.Transform.decode(v4)
            elseif v1 == 10 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.content = {type = "video", value = u19.VideoSlot.decode(v4)}
            elseif v1 == 11 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.content = {type = "image", value = u19.ImageSlot.decode(v4)}
            elseif v1 == 12 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.content = {type = "text_label", value = u19.TextLabelSlot.decode(v4)}
            elseif v1 ~= 13 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.content = {type = "scene", value = u19.SceneSlot.decode(v4)}
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.z_index = v4
        end
    end

    return v6
end

function u79:jsonEncode() -- Line: 1318
    local v1 = {}

    if self.z_index ~= nil and self.z_index ~= 0 then
        v1.zIndex = self.z_index
    end

    if self.transform ~= nil then
        v1.transform = self.transform:jsonEncode()
    end

    if self.content ~= nil then
        if self.content.type == "video" then
            v1.video = self.content.value:jsonEncode()
            return v1
        end

        if self.content.type == "image" then
            v1.image = self.content.value:jsonEncode()
            return v1
        end

        if self.content.type == "text_label" then
            v1.textLabel = self.content.value:jsonEncode()
            return v1
        end

        if self.content.type == "scene" then
            v1.scene = self.content.value:jsonEncode()
        end
    end

    return v1
end

function u79.jsonDecode(a1) -- Line: 1344; upvalues: u79 (val), u19 (val); types: a1: table
    local v1 = u79.new()

    if a1.z_index ~= nil then
        v1.z_index = a1.z_index
    end

    if a1.zIndex ~= nil then
        v1.z_index = a1.zIndex
    end

    if a1.transform ~= nil then
        v1.transform = u19.Transform.jsonDecode(a1.transform)
    end

    if a1.video ~= nil then
        v1.content = {type = "video", value = u19.VideoSlot.jsonDecode(a1.video)}
    end

    if a1.image ~= nil then
        v1.content = {type = "image", value = u19.ImageSlot.jsonDecode(a1.image)}
    end

    if a1.text_label ~= nil then
        v1.content = {type = "text_label", value = u19.TextLabelSlot.jsonDecode(a1.text_label)}
    end

    if a1.textLabel ~= nil then
        v1.content = {type = "text_label", value = u19.TextLabelSlot.jsonDecode(a1.textLabel)}
    end

    if a1.scene ~= nil then
        v1.content = {type = "scene", value = u19.SceneSlot.jsonDecode(a1.scene)}
    end

    return v1
end

u79.descriptor = {name = "VisualSlot", fullName = "roblox.posts.postasset.v1.VisualSlot"}
u19.VisualSlot = u79

typeRegistry.default:register(u19.VisualSlot)

local u91 = {}
u91.__index = u91

function u91.new(a1) -- Line: 1396; upvalues: u91 (val); types: a1: table?
    local v1 = {
        asset_id = if a1 == nil then 0 else if a1.asset_id ~= nil then a1.asset_id else 0,
    }
    v1.trim = if a1 == nil then nil else if a1.trim ~= nil then a1.trim else nil

    return (setmetatable(v1, u91))
end

function u91:encode() -- Line: 1403; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.asset_id ~= nil and self.asset_id ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.asset_id)
        v3 = v1
        v4 = v2
    end

    if self.trim ~= nil then
        local v5
        v1 = self.trim:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u91.decode(a1) -- Line: 1423; upvalues: u91 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u91.new()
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
            elseif v1 ~= 2 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.trim = u19.TimeRange.decode(v4)
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.asset_id = v4
        end
    end

    return v6
end

function u91:jsonEncode() -- Line: 1471
    local v1 = {}

    if self.asset_id ~= nil and self.asset_id ~= 0 then
        v1.assetId = self.asset_id
    end

    if self.trim ~= nil then
        v1.trim = self.trim:jsonEncode()
    end

    return v1
end

function u91.jsonDecode(a1) -- Line: 1485; upvalues: u91 (val), u19 (val); types: a1: table
    local v1 = u91.new()

    if a1.asset_id ~= nil then
        v1.asset_id = a1.asset_id
    end

    if a1.assetId ~= nil then
        v1.asset_id = a1.assetId
    end

    if a1.trim ~= nil then
        v1.trim = u19.TimeRange.jsonDecode(a1.trim)
    end

    return v1
end

u91.descriptor = {name = "VideoSlot", fullName = "roblox.posts.postasset.v1.VideoSlot"}
u19.VideoSlot = u91

typeRegistry.default:register(u19.VideoSlot)

local u103 = {}
u103.__index = u103

function u103.new(a1) -- Line: 1517; upvalues: u103 (val); types: a1: table?
    return (setmetatable(
        {
            asset_id = if a1 == nil then 0 else if a1.asset_id ~= nil then a1.asset_id else 0,
        },
        u103
    ))
end

function u103:encode() -- Line: 1523; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.asset_id ~= nil and self.asset_id ~= 0 then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
        v1, v4 = proto.writeVarInt(v1, v4, self.asset_id)
        v2 = v1
        v3 = v4
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u103.decode(a1) -- Line: 1537; upvalues: u103 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u103.new()
    local v6 = 0
    local v7 = a1

    while v6 < buffer.len(v7) do
        v2, v3, v4 = proto.readTag(v7, v6)
        v1 = v3
        v6 = v4

        if v1 ~= proto.wireTypes.varint then
            if v1 == proto.wireTypes.lengthDelimited then
                v3, v4 = proto.readVarInt(v7, v6)
                v6 = v4 + v3
            elseif v1 == proto.wireTypes.i32 then
                v3, v4 = proto.readFixed32(v7, v6)
                v6 = v4
            elseif v1 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v1)
            else
                v3, v4 = proto.readFixed64(v7, v6)
                v6 = v4
            end
        elseif v2 ~= 1 then
            v3, v4 = proto.readVarInt(v7, v6)
            v6 = v4
        else
            v3, v4 = proto.readVarIntI64(v7, v6)
            v6 = v4
            v5.asset_id = v3
        end
    end

    return v5
end

function u103:jsonEncode() -- Line: 1580
    local v1 = {}

    if self.asset_id ~= nil and self.asset_id ~= 0 then
        v1.assetId = self.asset_id
    end

    return v1
end

function u103.jsonDecode(a1) -- Line: 1590; upvalues: u103 (val); types: a1: table
    local v1 = u103.new()

    if a1.asset_id ~= nil then
        v1.asset_id = a1.asset_id
    end

    if a1.assetId ~= nil then
        v1.asset_id = a1.assetId
    end

    return v1
end

u103.descriptor = {name = "ImageSlot", fullName = "roblox.posts.postasset.v1.ImageSlot"}
u19.ImageSlot = u103

typeRegistry.default:register(u19.ImageSlot)

local u115 = {}
u115.__index = u115

function u115.new(a1) -- Line: 1618; upvalues: u19 (val), u115 (val); types: a1: table?
    local v1 = {text = if a1 == nil then "" else if a1.text ~= nil then a1.text else ""}
    v1.font = if a1 == nil then nil else if a1.font ~= nil then a1.font else nil
    local text_x_alignment = if a1 == nil then
        assert(u19.TextXAlignment.fromNumber(0), "Enum has no 0 default")
    else
        if a1.text_x_alignment ~= nil then
            a1.text_x_alignment
        else
            assert(u19.TextXAlignment.fromNumber(0), "Enum has no 0 default")
    v1.text_x_alignment = text_x_alignment
    v1.font_color = if a1 == nil then nil else if a1.font_color ~= nil then a1.font_color else nil
    v1.font_size = if a1 == nil then 0 else if a1.font_size ~= nil then a1.font_size else 0

    return (setmetatable(v1, u115))
end

function u115:encode() -- Line: 1630; upvalues: proto (val), u19 (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.text ~= nil and self.text ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.text)
        v4 = v1
        v5 = v2
    end

    if self.font ~= nil then
        v1 = self.font:encode()
        v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.text_x_alignment ~= nil then
        if self.text_x_alignment == nil then
            if self.text_x_alignment ~= u19.TextXAlignment.fromNumber(0) then
                v1, v2 = proto.writeTag(v4, v5, 3, proto.wireTypes.varint)
                v1, v2 = proto.writeVarInt(v1, v2, u19.TextXAlignment.toNumber(self.text_x_alignment))
                v4 = v1
                v5 = v2
            end
        elseif self.text_x_alignment ~= 0
            or self.text_x_alignment ~= u19.TextXAlignment.fromNumber(0) then
            v1, v2 = proto.writeTag(v4, v5, 3, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.TextXAlignment.toNumber(self.text_x_alignment))
            v4 = v1
            v5 = v2
        end
    end

    if self.font_color ~= nil then
        v1 = self.font_color:encode()
        v2, v3 = proto.writeTag(v4, v5, 4, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.font_size ~= nil and self.font_size ~= 0 then
        v1, v2 = proto.writeTag(v4, v5, 5, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, self.font_size)
        v4 = v1
        v5 = v2
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u115.decode(a1) -- Line: 1673; upvalues: u115 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u115.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 ~= proto.wireTypes.varint then
            if v2 ~= proto.wireTypes.lengthDelimited then
                if v2 ~= proto.wireTypes.i32 then
                    if v2 ~= proto.wireTypes.i64 then
                        error("Unsupported wire type: " .. v2)
                    else
                        v4, v5 = proto.readFixed64(v8, v7)
                        v7 = v5
                    end
                elseif v1 ~= 5 then
                    v4, v5 = proto.readFixed32(v8, v7)
                    v7 = v5
                else
                    v4, v5 = proto.readFloat(v8, v7)
                    v7 = v5
                    v6.font_size = v4
                end
            elseif v1 == 1 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.text = buffer.tostring(v4)
            elseif v1 == 2 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.font = u19.FontInfo.decode(v4)
            elseif v1 ~= 4 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.font_color = u19.Color3.decode(v4)
            end
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.text_x_alignment = u19.TextXAlignment.fromNumber(v3) or v3
        end
    end

    return v6
end

function u115:jsonEncode() -- Line: 1736; upvalues: u19 (val), proto (val)
    local v1 = {}

    if self.text ~= nil and self.text ~= "" then
        v1.text = self.text
    end

    if self.font ~= nil then
        v1.font = self.font:jsonEncode()
    end

    if self.text_x_alignment ~= nil then
        local text_x_alignment_2

        if self.text_x_alignment == nil then
            if self.text_x_alignment ~= u19.TextXAlignment.fromNumber(0) then
                text_x_alignment_2 = if typeof(self.text_x_alignment) ~= "number" then
                    u19.TextXAlignment.toNumber(self.text_x_alignment)
                else
                    self.text_x_alignment
                v1.textXAlignment = text_x_alignment_2
            end
        elseif self.text_x_alignment ~= 0
            or self.text_x_alignment ~= u19.TextXAlignment.fromNumber(0) then
            text_x_alignment_2 = if typeof(self.text_x_alignment) ~= "number" then
                u19.TextXAlignment.toNumber(self.text_x_alignment)
            else
                self.text_x_alignment
            v1.textXAlignment = text_x_alignment_2
        end
    end

    if self.font_color ~= nil then
        v1.fontColor = self.font_color:jsonEncode()
    end

    if self.font_size ~= nil and self.font_size ~= 0 then
        v1.fontSize = proto.json.serializeNumber(self.font_size)
    end

    return v1
end

function u115.jsonDecode(a1) -- Line: 1770; upvalues: u115 (val), u19 (val), proto (val); types: a1: table
    local v1 = u115.new()

    if a1.text ~= nil then
        v1.text = a1.text
    end

    if a1.font ~= nil then
        v1.font = u19.FontInfo.jsonDecode(a1.font)
    end

    if a1.text_x_alignment ~= nil then
        local text_x_alignment_2 = if typeof(a1.text_x_alignment) ~= "number" then
            u19.TextXAlignment.fromName(a1.text_x_alignment) or a1.text_x_alignment
        else
            u19.TextXAlignment.fromNumber(a1.text_x_alignment) or a1.text_x_alignment
        v1.text_x_alignment = text_x_alignment_2
    end

    if a1.textXAlignment ~= nil then
        local textXAlignment_2 = if typeof(a1.textXAlignment) ~= "number" then
            u19.TextXAlignment.fromName(a1.textXAlignment) or a1.textXAlignment
        else
            u19.TextXAlignment.fromNumber(a1.textXAlignment) or a1.textXAlignment
        v1.text_x_alignment = textXAlignment_2
    end

    if a1.font_color ~= nil then
        v1.font_color = u19.Color3.jsonDecode(a1.font_color)
    end

    if a1.fontColor ~= nil then
        v1.font_color = u19.Color3.jsonDecode(a1.fontColor)
    end

    if a1.font_size ~= nil then
        v1.font_size = proto.json.deserializeNumber(a1.font_size)
    end

    if a1.fontSize ~= nil then
        v1.font_size = proto.json.deserializeNumber(a1.fontSize)
    end

    return v1
end

u115.descriptor = {name = "TextLabelSlot", fullName = "roblox.posts.postasset.v1.TextLabelSlot"}
u19.TextLabelSlot = u115

typeRegistry.default:register(u19.TextLabelSlot)

local u127 = {}
u127.__index = u127

function u127.new(a1) -- Line: 1826; upvalues: u127 (val); types: a1: table?
    local v1 = {
        asset_id = if a1 == nil then 0 else if a1.asset_id ~= nil then a1.asset_id else 0,
    }
    local rbxm_data = if a1 == nil then
        buffer.create(0)
    else
        if a1.rbxm_data ~= nil then a1.rbxm_data else buffer.create(0)
    v1.rbxm_data = rbxm_data

    return (setmetatable(v1, u127))
end

function u127:encode() -- Line: 1833; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.asset_id ~= nil and self.asset_id ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.asset_id)
        v3 = v1
        v4 = v2
    end

    if self.rbxm_data ~= nil then
        v1 = buffer.len(self.rbxm_data)

        if v1 > 0 then
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeBuffer(v1, v2, self.rbxm_data, buffer.len(self.rbxm_data))
            v3 = v1
            v4 = v2
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u127.decode(a1) -- Line: 1852; upvalues: u127 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u127.new()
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
            elseif v1 ~= 2 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.rbxm_data = v4
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.asset_id = v4
        end
    end

    return v6
end

function u127:jsonEncode() -- Line: 1900; upvalues: proto (val)
    local v1 = {}

    if self.asset_id ~= nil and self.asset_id ~= 0 then
        v1.assetId = self.asset_id
    end

    if self.rbxm_data ~= nil and 0 < (buffer.len(self.rbxm_data)) then
        v1.rbxmData = proto.json.serializeBuffer(self.rbxm_data)
    end

    return v1
end

function u127.jsonDecode(a1) -- Line: 1914; upvalues: u127 (val), proto (val); types: a1: table
    local v1 = u127.new()

    if a1.asset_id ~= nil then
        v1.asset_id = a1.asset_id
    end

    if a1.assetId ~= nil then
        v1.asset_id = a1.assetId
    end

    if a1.rbxm_data ~= nil then
        v1.rbxm_data = proto.json.deserializeBuffer(a1.rbxm_data)
    end

    if a1.rbxmData ~= nil then
        v1.rbxm_data = proto.json.deserializeBuffer(a1.rbxmData)
    end

    return v1
end

u127.descriptor = {name = "SceneSlot", fullName = "roblox.posts.postasset.v1.SceneSlot"}
u19.SceneSlot = u127

typeRegistry.default:register(u19.SceneSlot)

local u139 = {}
u139.__index = u139

function u139.new(a1) -- Line: 1950; upvalues: u19 (val), u139 (val); types: a1: table?
    local v1 = {
        asset_id = if a1 == nil then 0 else if a1.asset_id ~= nil then a1.asset_id else 0,
    }
    v1.trim = if a1 == nil then nil else if a1.trim ~= nil then a1.trim else nil
    local audio_type = if a1 == nil then
        assert(u19.AudioType.fromNumber(0), "Enum has no 0 default")
    else
        if a1.audio_type ~= nil then
            a1.audio_type
        else
            assert(u19.AudioType.fromNumber(0), "Enum has no 0 default")
    v1.audio_type = audio_type
    v1.source_trim = if a1 == nil then
        nil
    else
        if a1.source_trim ~= nil then a1.source_trim else nil
    v1.context = if a1 == nil then nil else if a1.context ~= nil then a1.context else nil

    return (setmetatable(v1, u139))
end

function u139:encode() -- Line: 1962; upvalues: proto (val), u19 (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.asset_id ~= nil and self.asset_id ~= 0 then
        v1, v2 = proto.writeTag(v4, v5, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.asset_id)
        v4 = v1
        v5 = v2
    end

    if self.trim ~= nil then
        v1 = self.trim:encode()
        v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.audio_type ~= nil then
        if self.audio_type == nil then
            if self.audio_type ~= u19.AudioType.fromNumber(0) then
                v1, v2 = proto.writeTag(v4, v5, 3, proto.wireTypes.varint)
                v1, v2 = proto.writeVarInt(v1, v2, u19.AudioType.toNumber(self.audio_type))
                v4 = v1
                v5 = v2
            end
        elseif self.audio_type ~= 0 or self.audio_type ~= u19.AudioType.fromNumber(0) then
            v1, v2 = proto.writeTag(v4, v5, 3, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.AudioType.toNumber(self.audio_type))
            v4 = v1
            v5 = v2
        end
    end

    if self.source_trim ~= nil then
        v1 = self.source_trim:encode()
        v2, v3 = proto.writeTag(v4, v5, 4, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.context ~= nil and self.context.type == "tts" then
        v1 = self.context.value:encode()
        v2, v3 = proto.writeTag(v4, v5, 10, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u139.decode(a1) -- Line: 2004; upvalues: u139 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u139.new()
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
                v6.trim = u19.TimeRange.decode(v4)
            elseif v1 == 4 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.source_trim = u19.TimeRange.decode(v4)
            elseif v1 ~= 10 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.context = {type = "tts", value = u19.TtsAudioContext.decode(v4)}
            end
        elseif v1 == 1 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.asset_id = v4
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.audio_type = u19.AudioType.fromNumber(v3) or v3
        end
    end

    return v6
end

function u139:jsonEncode() -- Line: 2067; upvalues: u19 (val)
    local v1 = {}

    if self.asset_id ~= nil and self.asset_id ~= 0 then
        v1.assetId = self.asset_id
    end

    if self.trim ~= nil then
        v1.trim = self.trim:jsonEncode()
    end

    if self.audio_type ~= nil then
        local audio_type_2

        if self.audio_type == nil then
            if self.audio_type ~= u19.AudioType.fromNumber(0) then
                audio_type_2 = if typeof(self.audio_type) ~= "number" then
                    u19.AudioType.toNumber(self.audio_type)
                else
                    self.audio_type
                v1.audioType = audio_type_2
            end
        elseif self.audio_type ~= 0 or self.audio_type ~= u19.AudioType.fromNumber(0) then
            audio_type_2 = if typeof(self.audio_type) ~= "number" then
                u19.AudioType.toNumber(self.audio_type)
            else
                self.audio_type
            v1.audioType = audio_type_2
        end
    end

    if self.source_trim ~= nil then
        v1.sourceTrim = self.source_trim:jsonEncode()
    end

    if self.context ~= nil and self.context.type == "tts" then
        v1.tts = self.context.value:jsonEncode()
    end

    return v1
end

function u139.jsonDecode(a1) -- Line: 2100; upvalues: u139 (val), u19 (val); types: a1: table
    local v1 = u139.new()

    if a1.asset_id ~= nil then
        v1.asset_id = a1.asset_id
    end

    if a1.assetId ~= nil then
        v1.asset_id = a1.assetId
    end

    if a1.trim ~= nil then
        v1.trim = u19.TimeRange.jsonDecode(a1.trim)
    end

    if a1.audio_type ~= nil then
        local audio_type_2 = if typeof(a1.audio_type) ~= "number" then
            u19.AudioType.fromName(a1.audio_type) or a1.audio_type
        else
            u19.AudioType.fromNumber(a1.audio_type) or a1.audio_type
        v1.audio_type = audio_type_2
    end

    if a1.audioType ~= nil then
        local audioType_2 = if typeof(a1.audioType) ~= "number" then
            u19.AudioType.fromName(a1.audioType) or a1.audioType
        else
            u19.AudioType.fromNumber(a1.audioType) or a1.audioType
        v1.audio_type = audioType_2
    end

    if a1.source_trim ~= nil then
        v1.source_trim = u19.TimeRange.jsonDecode(a1.source_trim)
    end

    if a1.sourceTrim ~= nil then
        v1.source_trim = u19.TimeRange.jsonDecode(a1.sourceTrim)
    end

    if a1.tts ~= nil then
        v1.context = {type = "tts", value = u19.TtsAudioContext.jsonDecode(a1.tts)}
    end

    return v1
end

u139.descriptor = {name = "AudioSlot", fullName = "roblox.posts.postasset.v1.AudioSlot"}
u19.AudioSlot = u139

typeRegistry.default:register(u19.AudioSlot)

local u151 = {}
u151.__index = u151

function u151.new(a1) -- Line: 2156; upvalues: u151 (val); types: a1: table?
    local v1 = {text = if a1 == nil then "" else if a1.text ~= nil then a1.text else ""}
    v1.voice_id = if a1 == nil then 0 else if a1.voice_id ~= nil then a1.voice_id else 0
    v1.pitch = if a1 == nil then 0 else if a1.pitch ~= nil then a1.pitch else 0
    v1.speed = if a1 == nil then 0 else if a1.speed ~= nil then a1.speed else 0

    return (setmetatable(v1, u151))
end

function u151:encode() -- Line: 2165; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.text ~= nil and self.text ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.text)
        v3 = v1
        v4 = v2
    end

    if self.voice_id ~= nil and self.voice_id ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.voice_id)
        v3 = v1
        v4 = v2
    end

    if self.pitch ~= nil and self.pitch ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.i64)
        v1, v2 = proto.writeDouble(v1, v2, self.pitch)
        v3 = v1
        v4 = v2
    end

    if self.speed ~= nil and self.speed ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.i64)
        v1, v2 = proto.writeDouble(v1, v2, self.speed)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u151.decode(a1) -- Line: 2194; upvalues: u151 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u151.new()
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
                elseif v1 == 3 then
                    v4, v5 = proto.readDouble(v8, v7)
                    v7 = v5
                    v6.pitch = v4
                elseif v1 ~= 4 then
                    v4, v5 = proto.readFixed64(v8, v7)
                    v7 = v5
                else
                    v4, v5 = proto.readDouble(v8, v7)
                    v7 = v5
                    v6.speed = v4
                end
            elseif v1 ~= 1 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.text = buffer.tostring(v4)
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.voice_id = v4
        end
    end

    return v6
end

function u151:jsonEncode() -- Line: 2252; upvalues: proto (val)
    local v1 = {}

    if self.text ~= nil and self.text ~= "" then
        v1.text = self.text
    end

    if self.voice_id ~= nil and self.voice_id ~= 0 then
        v1.voiceId = self.voice_id
    end

    if self.pitch ~= nil and self.pitch ~= 0 then
        v1.pitch = proto.json.serializeNumber(self.pitch)
    end

    if self.speed ~= nil and self.speed ~= 0 then
        v1.speed = proto.json.serializeNumber(self.speed)
    end

    return v1
end

function u151.jsonDecode(a1) -- Line: 2274; upvalues: u151 (val), proto (val); types: a1: table
    local v1 = u151.new()

    if a1.text ~= nil then
        v1.text = a1.text
    end

    if a1.voice_id ~= nil then
        v1.voice_id = a1.voice_id
    end

    if a1.voiceId ~= nil then
        v1.voice_id = a1.voiceId
    end

    if a1.pitch ~= nil then
        v1.pitch = proto.json.deserializeNumber(a1.pitch)
    end

    if a1.speed ~= nil then
        v1.speed = proto.json.deserializeNumber(a1.speed)
    end

    return v1
end

u151.descriptor = {name = "TtsAudioContext", fullName = "roblox.posts.postasset.v1.TtsAudioContext"}
u19.TtsAudioContext = u151

typeRegistry.default:register(u19.TtsAudioContext)

local u163 = {}
u163.__index = u163

function u163.new(a1) -- Line: 2314; upvalues: u163 (val); types: a1: table?
    local v1 = {
        universe_id = if a1 == nil then 0 else if a1.universe_id ~= nil then a1.universe_id else 0,
    }
    v1.place_id = if a1 == nil then 0 else if a1.place_id ~= nil then a1.place_id else 0

    return (setmetatable(v1, u163))
end

function u163:encode() -- Line: 2321; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.universe_id ~= nil and self.universe_id ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.universe_id)
        v3 = v1
        v4 = v2
    end

    if self.place_id ~= nil and self.place_id ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.place_id)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u163.decode(a1) -- Line: 2340; upvalues: u163 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u163.new()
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
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.universe_id = v4
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.place_id = v4
        end
    end

    return v6
end

function u163:jsonEncode() -- Line: 2388
    local v1 = {}

    if self.universe_id ~= nil and self.universe_id ~= 0 then
        v1.universeId = self.universe_id
    end

    if self.place_id ~= nil and self.place_id ~= 0 then
        v1.placeId = self.place_id
    end

    return v1
end

function u163.jsonDecode(a1) -- Line: 2402; upvalues: u163 (val); types: a1: table
    local v1 = u163.new()

    if a1.universe_id ~= nil then
        v1.universe_id = a1.universe_id
    end

    if a1.universeId ~= nil then
        v1.universe_id = a1.universeId
    end

    if a1.place_id ~= nil then
        v1.place_id = a1.place_id
    end

    if a1.placeId ~= nil then
        v1.place_id = a1.placeId
    end

    return v1
end

u163.descriptor = {name = "ExperienceAnnotationSlot", fullName = "roblox.posts.postasset.v1.ExperienceAnnotationSlot"}
u19.ExperienceAnnotationSlot = u163

typeRegistry.default:register(u19.ExperienceAnnotationSlot)

local u175 = {}
u175.__index = u175

function u175.new(a1) -- Line: 2438; upvalues: u175 (val); types: a1: table?
    return (setmetatable(
        {
            outfit_id = if a1 == nil then 0 else if a1.outfit_id ~= nil then a1.outfit_id else 0,
        },
        u175
    ))
end

function u175:encode() -- Line: 2444; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.outfit_id ~= nil and self.outfit_id ~= 0 then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
        v1, v4 = proto.writeVarInt(v1, v4, self.outfit_id)
        v2 = v1
        v3 = v4
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u175.decode(a1) -- Line: 2458; upvalues: u175 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u175.new()
    local v6 = 0
    local v7 = a1

    while v6 < buffer.len(v7) do
        v2, v3, v4 = proto.readTag(v7, v6)
        v1 = v3
        v6 = v4

        if v1 ~= proto.wireTypes.varint then
            if v1 == proto.wireTypes.lengthDelimited then
                v3, v4 = proto.readVarInt(v7, v6)
                v6 = v4 + v3
            elseif v1 == proto.wireTypes.i32 then
                v3, v4 = proto.readFixed32(v7, v6)
                v6 = v4
            elseif v1 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v1)
            else
                v3, v4 = proto.readFixed64(v7, v6)
                v6 = v4
            end
        elseif v2 ~= 1 then
            v3, v4 = proto.readVarInt(v7, v6)
            v6 = v4
        else
            v3, v4 = proto.readVarIntI64(v7, v6)
            v6 = v4
            v5.outfit_id = v3
        end
    end

    return v5
end

function u175:jsonEncode() -- Line: 2501
    local v1 = {}

    if self.outfit_id ~= nil and self.outfit_id ~= 0 then
        v1.outfitId = self.outfit_id
    end

    return v1
end

function u175.jsonDecode(a1) -- Line: 2511; upvalues: u175 (val); types: a1: table
    local v1 = u175.new()

    if a1.outfit_id ~= nil then
        v1.outfit_id = a1.outfit_id
    end

    if a1.outfitId ~= nil then
        v1.outfit_id = a1.outfitId
    end

    return v1
end

u175.descriptor = {name = "AvatarAnnotationSlot", fullName = "roblox.posts.postasset.v1.AvatarAnnotationSlot"}
u19.AvatarAnnotationSlot = u175

typeRegistry.default:register(u19.AvatarAnnotationSlot)

local u187 = {}
u187.__index = u187

function u187.new(a1) -- Line: 2539; upvalues: u187 (val); types: a1: table?
    local v1 = {
        offset_duration = if a1 == nil then nil else if a1.offset_duration ~= nil then a1.offset_duration else nil,
    }
    v1.duration = if a1 == nil then nil else if a1.duration ~= nil then a1.duration else nil

    return (setmetatable(v1, u187))
end

function u187:encode() -- Line: 2546; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.offset_duration ~= nil then
        v1 = self.offset_duration:encode()
        v2, v3 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.duration ~= nil then
        v1 = self.duration:encode()
        v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u187.decode(a1) -- Line: 2567; upvalues: u187 (val), proto (val), duration (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u187.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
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
            v6.offset_duration = duration.Duration.decode(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.duration = duration.Duration.decode(v4)
        end
    end

    return v6
end

function u187:jsonEncode() -- Line: 2615
    local v1 = {}

    if self.offset_duration ~= nil then
        v1.offsetDuration = self.offset_duration:jsonEncode()
    end

    if self.duration ~= nil then
        v1.duration = self.duration:jsonEncode()
    end

    return v1
end

function u187.jsonDecode(a1) -- Line: 2629; upvalues: u187 (val), duration (val); types: a1: table
    local v1 = u187.new()

    if a1.offset_duration ~= nil then
        v1.offset_duration = duration.Duration.jsonDecode(a1.offset_duration)
    end

    if a1.offsetDuration ~= nil then
        v1.offset_duration = duration.Duration.jsonDecode(a1.offsetDuration)
    end

    if a1.duration ~= nil then
        v1.duration = duration.Duration.jsonDecode(a1.duration)
    end

    return v1
end

u187.descriptor = {name = "TimeRange", fullName = "roblox.posts.postasset.v1.TimeRange"}
u19.TimeRange = u187

typeRegistry.default:register(u19.TimeRange)

local u199 = {}
u199.__index = u199

function u199.new(a1) -- Line: 2661; upvalues: u199 (val); types: a1: table?
    local v1 = {
        position = if a1 == nil then nil else if a1.position ~= nil then a1.position else nil,
    }
    v1.rotation = if a1 == nil then 0 else if a1.rotation ~= nil then a1.rotation else 0
    v1.scale = if a1 == nil then 0 else if a1.scale ~= nil then a1.scale else 0

    return (setmetatable(v1, u199))
end

function u199:encode() -- Line: 2669; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.position ~= nil then
        local v5
        v1 = self.position:encode()
        v2, v5 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    if self.rotation ~= nil and self.rotation ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, self.rotation)
        v3 = v1
        v4 = v2
    end

    if self.scale ~= nil and self.scale ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, self.scale)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u199.decode(a1) -- Line: 2694; upvalues: u199 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u199.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 ~= proto.wireTypes.i32 then
                if v2 ~= proto.wireTypes.i64 then
                    error("Unsupported wire type: " .. v2)
                else
                    v4, v5 = proto.readFixed64(v8, v7)
                    v7 = v5
                end
            elseif v1 == 2 then
                v4, v5 = proto.readFloat(v8, v7)
                v7 = v5
                v6.rotation = v4
            elseif v1 ~= 3 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            else
                v4, v5 = proto.readFloat(v8, v7)
                v7 = v5
                v6.scale = v4
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.position = u19.Vec2.decode(v4)
        end
    end

    return v6
end

function u199:jsonEncode() -- Line: 2747; upvalues: proto (val)
    local v1 = {}

    if self.position ~= nil then
        v1.position = self.position:jsonEncode()
    end

    if self.rotation ~= nil and self.rotation ~= 0 then
        v1.rotation = proto.json.serializeNumber(self.rotation)
    end

    if self.scale ~= nil and self.scale ~= 0 then
        v1.scale = proto.json.serializeNumber(self.scale)
    end

    return v1
end

function u199.jsonDecode(a1) -- Line: 2765; upvalues: u199 (val), u19 (val), proto (val); types: a1: table
    local v1 = u199.new()

    if a1.position ~= nil then
        v1.position = u19.Vec2.jsonDecode(a1.position)
    end

    if a1.rotation ~= nil then
        v1.rotation = proto.json.deserializeNumber(a1.rotation)
    end

    if a1.scale ~= nil then
        v1.scale = proto.json.deserializeNumber(a1.scale)
    end

    return v1
end

u199.descriptor = {name = "Transform", fullName = "roblox.posts.postasset.v1.Transform"}
u19.Transform = u199

typeRegistry.default:register(u19.Transform)

local u211 = {}
u211.__index = u211

function u211.new(a1) -- Line: 2797; upvalues: u211 (val); types: a1: table?
    local v1 = {x = if a1 == nil then 0 else if a1.x ~= nil then a1.x else 0}
    v1.y = if a1 == nil then 0 else if a1.y ~= nil then a1.y else 0

    return (setmetatable(v1, u211))
end

function u211:encode() -- Line: 2804; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.x ~= nil and self.x ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, self.x)
        v3 = v1
        v4 = v2
    end

    if self.y ~= nil and self.y ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, self.y)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u211.decode(a1) -- Line: 2823; upvalues: u211 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u211.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 == proto.wireTypes.lengthDelimited then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        elseif v2 ~= proto.wireTypes.i32 then
            if v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readFloat(v8, v7)
            v7 = v5
            v6.x = v4
        elseif v1 ~= 2 then
            v4, v5 = proto.readFixed32(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readFloat(v8, v7)
            v7 = v5
            v6.y = v4
        end
    end

    return v6
end

function u211:jsonEncode() -- Line: 2871; upvalues: proto (val)
    local v1 = {}

    if self.x ~= nil and self.x ~= 0 then
        v1.x = proto.json.serializeNumber(self.x)
    end

    if self.y ~= nil and self.y ~= 0 then
        v1.y = proto.json.serializeNumber(self.y)
    end

    return v1
end

function u211.jsonDecode(a1) -- Line: 2885; upvalues: u211 (val), proto (val); types: a1: table
    local v1 = u211.new()

    if a1.x ~= nil then
        v1.x = proto.json.deserializeNumber(a1.x)
    end

    if a1.y ~= nil then
        v1.y = proto.json.deserializeNumber(a1.y)
    end

    return v1
end

u211.descriptor = {name = "Vec2", fullName = "roblox.posts.postasset.v1.Vec2"}
u19.Vec2 = u211

typeRegistry.default:register(u19.Vec2)

local u223 = {}
u223.__index = u223

function u223.new(a1) -- Line: 2913; upvalues: u223 (val); types: a1: table?
    local v1 = {r = if a1 == nil then 0 else if a1.r ~= nil then a1.r else 0}
    v1.g = if a1 == nil then 0 else if a1.g ~= nil then a1.g else 0
    v1.b = if a1 == nil then 0 else if a1.b ~= nil then a1.b else 0

    return (setmetatable(v1, u223))
end

function u223:encode() -- Line: 2921; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.r ~= nil and self.r ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, self.r)
        v3 = v1
        v4 = v2
    end

    if self.g ~= nil and self.g ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, self.g)
        v3 = v1
        v4 = v2
    end

    if self.b ~= nil and self.b ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, self.b)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u223.decode(a1) -- Line: 2945; upvalues: u223 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u223.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 == proto.wireTypes.lengthDelimited then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        elseif v2 ~= proto.wireTypes.i32 then
            if v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readFloat(v8, v7)
            v7 = v5
            v6.r = v4
        elseif v1 == 2 then
            v4, v5 = proto.readFloat(v8, v7)
            v7 = v5
            v6.g = v4
        elseif v1 ~= 3 then
            v4, v5 = proto.readFixed32(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readFloat(v8, v7)
            v7 = v5
            v6.b = v4
        end
    end

    return v6
end

function u223:jsonEncode() -- Line: 2998; upvalues: proto (val)
    local v1 = {}

    if self.r ~= nil and self.r ~= 0 then
        v1.r = proto.json.serializeNumber(self.r)
    end

    if self.g ~= nil and self.g ~= 0 then
        v1.g = proto.json.serializeNumber(self.g)
    end

    if self.b ~= nil and self.b ~= 0 then
        v1.b = proto.json.serializeNumber(self.b)
    end

    return v1
end

function u223.jsonDecode(a1) -- Line: 3016; upvalues: u223 (val), proto (val); types: a1: table
    local v1 = u223.new()

    if a1.r ~= nil then
        v1.r = proto.json.deserializeNumber(a1.r)
    end

    if a1.g ~= nil then
        v1.g = proto.json.deserializeNumber(a1.g)
    end

    if a1.b ~= nil then
        v1.b = proto.json.deserializeNumber(a1.b)
    end

    return v1
end

u223.descriptor = {name = "Color3", fullName = "roblox.posts.postasset.v1.Color3"}
u19.Color3 = u223

typeRegistry.default:register(u19.Color3)

local u235 = {}
u235.__index = u235

function u235.new(a1) -- Line: 3048; upvalues: u235 (val); types: a1: table?
    return (setmetatable(
        {
            font_source = if a1 == nil then nil else if a1.font_source ~= nil then a1.font_source else nil,
        },
        u235
    ))
end

function u235:encode() -- Line: 3054; upvalues: proto (val), u19 (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.font_source ~= nil then
        local v4

        if self.font_source.type == "enumerated_font" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, u19.EnumeratedFont.toNumber(self.font_source.value))
            v2 = v1
            v3 = v4
        elseif self.font_source.type == "family_asset_id" then
            v1, v4 = proto.writeTag(v2, v3, 2, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, self.font_source.value)
            v2 = v1
            v3 = v4
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u235.decode(a1) -- Line: 3074; upvalues: u235 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u235.new()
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
            v3 = v4
            v7 = v5
            v6.font_source = {
                type = "enumerated_font",
                value = u19.EnumeratedFont.fromNumber(v3) or v3,
            }
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.font_source = {type = "family_asset_id", value = v4}
        end
    end

    return v6
end

function u235:jsonEncode() -- Line: 3125; upvalues: u19 (val)
    local v1 = {}

    if self.font_source ~= nil then
        if self.font_source.type == "enumerated_font" then
            local value_2 = if typeof(self.font_source.value) ~= "number" then
                u19.EnumeratedFont.toNumber(self.font_source.value)
            else
                self.font_source.value
            v1.enumeratedFont = value_2

            return v1
        end

        if self.font_source.type == "family_asset_id" then
            v1.familyAssetId = self.font_source.value
        end
    end

    return v1
end

function u235.jsonDecode(a1) -- Line: 3141; upvalues: u235 (val), u19 (val); types: a1: table
    local v1
    local v2 = u235.new()

    if a1.enumerated_font ~= nil then
        v1 = {type = "enumerated_font"}
        local enumerated_font_2 = if typeof(a1.enumerated_font) ~= "number" then
            u19.EnumeratedFont.fromName(a1.enumerated_font) or a1.enumerated_font
        else
            u19.EnumeratedFont.fromNumber(a1.enumerated_font) or a1.enumerated_font
        v1.value = enumerated_font_2
        v2.font_source = v1
    end

    if a1.enumeratedFont ~= nil then
        v1 = {type = "enumerated_font"}
        local enumeratedFont_2 = if typeof(a1.enumeratedFont) ~= "number" then
            u19.EnumeratedFont.fromName(a1.enumeratedFont) or a1.enumeratedFont
        else
            u19.EnumeratedFont.fromNumber(a1.enumeratedFont) or a1.enumeratedFont
        v1.value = enumeratedFont_2
        v2.font_source = v1
    end

    if a1.family_asset_id ~= nil then
        v2.font_source = {type = "family_asset_id", value = a1.family_asset_id}
    end

    if a1.familyAssetId ~= nil then
        v2.font_source = {type = "family_asset_id", value = a1.familyAssetId}
    end

    return v2
end

u235.descriptor = {name = "FontInfo", fullName = "roblox.posts.postasset.v1.FontInfo"}
u19.FontInfo = u235

typeRegistry.default:register(u19.FontInfo)

u19.PostOrigin = {
    fromNumber = function(a1) -- Line: 3184; types: a1: number
        if a1 == 0 then
            return "POST_ORIGIN_INVALID"
        end

        if a1 == 1 then
            return "POST_ORIGIN_CAPTURE_VIDEO"
        end

        if a1 == 2 then
            return "POST_ORIGIN_CAPTURE_SCREENSHOT"
        end

        if a1 == 3 then
            return "POST_ORIGIN_INFLUENCER_UPLOAD"
        end

        if a1 == 4 then
            return "POST_ORIGIN_AVATAR"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 3200
        if a1 == "POST_ORIGIN_INVALID" then
            return 0
        end

        if a1 == "POST_ORIGIN_CAPTURE_VIDEO" then
            return 1
        end

        if a1 == "POST_ORIGIN_CAPTURE_SCREENSHOT" then
            return 2
        end

        if a1 == "POST_ORIGIN_INFLUENCER_UPLOAD" then
            return 3
        end

        if a1 == "POST_ORIGIN_AVATAR" then
            return 4
        end

        return a1
    end,
    fromName = function(a1) -- Line: 3216; types: a1: string
        if a1 == "POST_ORIGIN_INVALID" then
            return "POST_ORIGIN_INVALID"
        end

        if a1 == "POST_ORIGIN_CAPTURE_VIDEO" then
            return "POST_ORIGIN_CAPTURE_VIDEO"
        end

        if a1 == "POST_ORIGIN_CAPTURE_SCREENSHOT" then
            return "POST_ORIGIN_CAPTURE_SCREENSHOT"
        end

        if a1 == "POST_ORIGIN_INFLUENCER_UPLOAD" then
            return "POST_ORIGIN_INFLUENCER_UPLOAD"
        end

        if a1 == "POST_ORIGIN_AVATAR" then
            return "POST_ORIGIN_AVATAR"
        end

        return nil
    end,
}
u19.TrackType = {
    fromNumber = function(a1) -- Line: 3234; types: a1: number
        if a1 == 0 then
            return "TRACK_TYPE_INVALID"
        end

        if a1 == 1 then
            return "TRACK_TYPE_VISUAL"
        end

        if a1 == 2 then
            return "TRACK_TYPE_AUDIO"
        end

        if a1 == 3 then
            return "TRACK_TYPE_ANNOTATION"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 3248
        if a1 == "TRACK_TYPE_INVALID" then
            return 0
        end

        if a1 == "TRACK_TYPE_VISUAL" then
            return 1
        end

        if a1 == "TRACK_TYPE_AUDIO" then
            return 2
        end

        if a1 == "TRACK_TYPE_ANNOTATION" then
            return 3
        end

        return a1
    end,
    fromName = function(a1) -- Line: 3262; types: a1: string
        if a1 == "TRACK_TYPE_INVALID" then
            return "TRACK_TYPE_INVALID"
        end

        if a1 == "TRACK_TYPE_VISUAL" then
            return "TRACK_TYPE_VISUAL"
        end

        if a1 == "TRACK_TYPE_AUDIO" then
            return "TRACK_TYPE_AUDIO"
        end

        if a1 == "TRACK_TYPE_ANNOTATION" then
            return "TRACK_TYPE_ANNOTATION"
        end

        return nil
    end,
}
u19.AudioType = {
    fromNumber = function(a1) -- Line: 3278; types: a1: number
        if a1 == 0 then
            return "AUDIO_TYPE_INVALID"
        end

        if a1 == 1 then
            return "AUDIO_TYPE_MUSIC"
        end

        if a1 == 2 then
            return "AUDIO_TYPE_TTS"
        end

        if a1 == 3 then
            return "AUDIO_TYPE_VOICE_OVER"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 3292
        if a1 == "AUDIO_TYPE_INVALID" then
            return 0
        end

        if a1 == "AUDIO_TYPE_MUSIC" then
            return 1
        end

        if a1 == "AUDIO_TYPE_TTS" then
            return 2
        end

        if a1 == "AUDIO_TYPE_VOICE_OVER" then
            return 3
        end

        return a1
    end,
    fromName = function(a1) -- Line: 3306; types: a1: string
        if a1 == "AUDIO_TYPE_INVALID" then
            return "AUDIO_TYPE_INVALID"
        end

        if a1 == "AUDIO_TYPE_MUSIC" then
            return "AUDIO_TYPE_MUSIC"
        end

        if a1 == "AUDIO_TYPE_TTS" then
            return "AUDIO_TYPE_TTS"
        end

        if a1 == "AUDIO_TYPE_VOICE_OVER" then
            return "AUDIO_TYPE_VOICE_OVER"
        end

        return nil
    end,
}
u19.EnumeratedFont = {
    fromNumber = function(a1) -- Line: 3322; types: a1: number
        if a1 == 0 then
            return "ENUMERATED_FONT_INVALID"
        end

        if a1 == 1 then
            return "ENUMERATED_FONT_GOTHAM_BOLD"
        end

        if a1 == 2 then
            return "ENUMERATED_FONT_GOTHAM_BLACK"
        end

        if a1 == 3 then
            return "ENUMERATED_FONT_SOURCE_SANS"
        end

        if a1 == 4 then
            return "ENUMERATED_FONT_SOURCE_SANS_BOLD"
        end

        if a1 == 5 then
            return "ENUMERATED_FONT_FREDOKA_ONE"
        end

        if a1 == 6 then
            return "ENUMERATED_FONT_BANGERS"
        end

        if a1 == 7 then
            return "ENUMERATED_FONT_BUILDER_SANS_MEDIUM"
        end

        if a1 == 8 then
            return "ENUMERATED_FONT_LUCKIEST_GUY"
        end

        if a1 == 9 then
            return "ENUMERATED_FONT_PERMANENT_MARKER"
        end

        if a1 == 10 then
            return "ENUMERATED_FONT_CREEPSTER"
        end

        if a1 == 11 then
            return "ENUMERATED_FONT_ARCADE"
        end

        if a1 == 12 then
            return "ENUMERATED_FONT_SCI_FI"
        end

        if a1 == 13 then
            return "ENUMERATED_FONT_INDIE_FLOWER"
        end

        if a1 == 14 then
            return "ENUMERATED_FONT_GRENZE_GOTISCH"
        end

        if a1 == 15 then
            return "ENUMERATED_FONT_SPECIAL_ELITE"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 3360
        if a1 == "ENUMERATED_FONT_INVALID" then
            return 0
        end

        if a1 == "ENUMERATED_FONT_GOTHAM_BOLD" then
            return 1
        end

        if a1 == "ENUMERATED_FONT_GOTHAM_BLACK" then
            return 2
        end

        if a1 == "ENUMERATED_FONT_SOURCE_SANS" then
            return 3
        end

        if a1 == "ENUMERATED_FONT_SOURCE_SANS_BOLD" then
            return 4
        end

        if a1 == "ENUMERATED_FONT_FREDOKA_ONE" then
            return 5
        end

        if a1 == "ENUMERATED_FONT_BANGERS" then
            return 6
        end

        if a1 == "ENUMERATED_FONT_BUILDER_SANS_MEDIUM" then
            return 7
        end

        if a1 == "ENUMERATED_FONT_LUCKIEST_GUY" then
            return 8
        end

        if a1 == "ENUMERATED_FONT_PERMANENT_MARKER" then
            return 9
        end

        if a1 == "ENUMERATED_FONT_CREEPSTER" then
            return 10
        end

        if a1 == "ENUMERATED_FONT_ARCADE" then
            return 11
        end

        if a1 == "ENUMERATED_FONT_SCI_FI" then
            return 12
        end

        if a1 == "ENUMERATED_FONT_INDIE_FLOWER" then
            return 13
        end

        if a1 == "ENUMERATED_FONT_GRENZE_GOTISCH" then
            return 14
        end

        if a1 == "ENUMERATED_FONT_SPECIAL_ELITE" then
            return 15
        end

        return a1
    end,
    fromName = function(a1) -- Line: 3398; types: a1: string
        if a1 == "ENUMERATED_FONT_INVALID" then
            return "ENUMERATED_FONT_INVALID"
        end

        if a1 == "ENUMERATED_FONT_GOTHAM_BOLD" then
            return "ENUMERATED_FONT_GOTHAM_BOLD"
        end

        if a1 == "ENUMERATED_FONT_GOTHAM_BLACK" then
            return "ENUMERATED_FONT_GOTHAM_BLACK"
        end

        if a1 == "ENUMERATED_FONT_SOURCE_SANS" then
            return "ENUMERATED_FONT_SOURCE_SANS"
        end

        if a1 == "ENUMERATED_FONT_SOURCE_SANS_BOLD" then
            return "ENUMERATED_FONT_SOURCE_SANS_BOLD"
        end

        if a1 == "ENUMERATED_FONT_FREDOKA_ONE" then
            return "ENUMERATED_FONT_FREDOKA_ONE"
        end

        if a1 == "ENUMERATED_FONT_BANGERS" then
            return "ENUMERATED_FONT_BANGERS"
        end

        if a1 == "ENUMERATED_FONT_BUILDER_SANS_MEDIUM" then
            return "ENUMERATED_FONT_BUILDER_SANS_MEDIUM"
        end

        if a1 == "ENUMERATED_FONT_LUCKIEST_GUY" then
            return "ENUMERATED_FONT_LUCKIEST_GUY"
        end

        if a1 == "ENUMERATED_FONT_PERMANENT_MARKER" then
            return "ENUMERATED_FONT_PERMANENT_MARKER"
        end

        if a1 == "ENUMERATED_FONT_CREEPSTER" then
            return "ENUMERATED_FONT_CREEPSTER"
        end

        if a1 == "ENUMERATED_FONT_ARCADE" then
            return "ENUMERATED_FONT_ARCADE"
        end

        if a1 == "ENUMERATED_FONT_SCI_FI" then
            return "ENUMERATED_FONT_SCI_FI"
        end

        if a1 == "ENUMERATED_FONT_INDIE_FLOWER" then
            return "ENUMERATED_FONT_INDIE_FLOWER"
        end

        if a1 == "ENUMERATED_FONT_GRENZE_GOTISCH" then
            return "ENUMERATED_FONT_GRENZE_GOTISCH"
        end

        if a1 == "ENUMERATED_FONT_SPECIAL_ELITE" then
            return "ENUMERATED_FONT_SPECIAL_ELITE"
        end

        return nil
    end,
}
u19.TextXAlignment = {
    fromNumber = function(a1) -- Line: 3438; types: a1: number
        if a1 == 0 then
            return "TEXT_X_ALIGNMENT_INVALID"
        end

        if a1 == 1 then
            return "TEXT_X_ALIGNMENT_LEFT"
        end

        if a1 == 2 then
            return "TEXT_X_ALIGNMENT_CENTER"
        end

        if a1 == 3 then
            return "TEXT_X_ALIGNMENT_RIGHT"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 3452
        if a1 == "TEXT_X_ALIGNMENT_INVALID" then
            return 0
        end

        if a1 == "TEXT_X_ALIGNMENT_LEFT" then
            return 1
        end

        if a1 == "TEXT_X_ALIGNMENT_CENTER" then
            return 2
        end

        if a1 == "TEXT_X_ALIGNMENT_RIGHT" then
            return 3
        end

        return a1
    end,
    fromName = function(a1) -- Line: 3466; types: a1: string
        if a1 == "TEXT_X_ALIGNMENT_INVALID" then
            return "TEXT_X_ALIGNMENT_INVALID"
        end

        if a1 == "TEXT_X_ALIGNMENT_LEFT" then
            return "TEXT_X_ALIGNMENT_LEFT"
        end

        if a1 == "TEXT_X_ALIGNMENT_CENTER" then
            return "TEXT_X_ALIGNMENT_CENTER"
        end

        if a1 == "TEXT_X_ALIGNMENT_RIGHT" then
            return "TEXT_X_ALIGNMENT_RIGHT"
        end

        return nil
    end,
}

return {
    Post = u19.Post,
    PostMetadata = u19.PostMetadata,
    Track = u19.Track,
    Slot = u19.Slot,
    VisualSlot = u19.VisualSlot,
    VideoSlot = u19.VideoSlot,
    ImageSlot = u19.ImageSlot,
    TextLabelSlot = u19.TextLabelSlot,
    SceneSlot = u19.SceneSlot,
    AudioSlot = u19.AudioSlot,
    TtsAudioContext = u19.TtsAudioContext,
    ExperienceAnnotationSlot = u19.ExperienceAnnotationSlot,
    AvatarAnnotationSlot = u19.AvatarAnnotationSlot,
    TimeRange = u19.TimeRange,
    Transform = u19.Transform,
    Vec2 = u19.Vec2,
    Color3 = u19.Color3,
    FontInfo = u19.FontInfo,
    PostOrigin = u19.PostOrigin,
    TrackType = u19.TrackType,
    AudioType = u19.AudioType,
    EnumeratedFont = u19.EnumeratedFont,
    TextXAlignment = u19.TextXAlignment,
}