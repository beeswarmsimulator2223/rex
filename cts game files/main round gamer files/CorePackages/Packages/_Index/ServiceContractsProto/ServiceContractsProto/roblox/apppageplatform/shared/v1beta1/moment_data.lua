-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.moment_data
-- Decompile time: 37.03 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 258; upvalues: u20 (val); types: a1: table?
    local v1 = {
        moment_id = if a1 == nil then nil else if a1.moment_id ~= nil then a1.moment_id else nil,
    }
    v1.asset_id = if a1 == nil then nil else if a1.asset_id ~= nil then a1.asset_id else nil
    v1.creator_id = if a1 == nil then nil else if a1.creator_id ~= nil then a1.creator_id else nil
    v1.status = if a1 == nil then nil else if a1.status ~= nil then a1.status else nil
    v1.metadata = if a1 == nil then nil else if a1.metadata ~= nil then a1.metadata else nil

    return (setmetatable(v1, u20))
end

function u20:encode() -- Line: 268; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.moment_id ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.moment_id)
        v3 = v1
        v4 = v2
    end

    if self.asset_id ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.asset_id)
        v3 = v1
        v4 = v2
    end

    if self.creator_id ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.creator_id)
        v3 = v1
        v4 = v2
    end

    if self.status ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.status)
        v3 = v1
        v4 = v2
    end

    if self.metadata ~= nil then
        local v5
        v1 = self.metadata:encode()
        v2, v5 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u20.decode(a1) -- Line: 303; upvalues: u20 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u20.new()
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
            v6.moment_id = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.asset_id = buffer.tostring(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.creator_id = buffer.tostring(v4)
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.status = buffer.tostring(v4)
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.metadata = u19.MomentData_MomentMetadata.decode(v4)
        end
    end

    return v6
end

function u20:jsonEncode() -- Line: 366
    local v1 = {}

    if self.moment_id ~= nil then
        v1.momentId = self.moment_id
    end

    if self.asset_id ~= nil then
        v1.assetId = self.asset_id
    end

    if self.creator_id ~= nil then
        v1.creatorId = self.creator_id
    end

    if self.status ~= nil then
        v1.status = self.status
    end

    if self.metadata ~= nil then
        v1.metadata = self.metadata:jsonEncode()
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 392; upvalues: u20 (val), u19 (val); types: a1: table
    local v1 = u20.new()

    if a1.moment_id ~= nil then
        v1.moment_id = a1.moment_id
    end

    if a1.momentId ~= nil then
        v1.moment_id = a1.momentId
    end

    if a1.asset_id ~= nil then
        v1.asset_id = a1.asset_id
    end

    if a1.assetId ~= nil then
        v1.asset_id = a1.assetId
    end

    if a1.creator_id ~= nil then
        v1.creator_id = a1.creator_id
    end

    if a1.creatorId ~= nil then
        v1.creator_id = a1.creatorId
    end

    if a1.status ~= nil then
        v1.status = a1.status
    end

    if a1.metadata ~= nil then
        v1.metadata = u19.MomentData_MomentMetadata.jsonDecode(a1.metadata)
    end

    return v1
end

u20.descriptor = {name = "MomentData", fullName = "roblox.apppageplatform.shared.v1beta1.MomentData"}
u19.MomentData = u20

typeRegistry.default:register(u19.MomentData)

local u32 = {}
u32.__index = u32

function u32.new(a1) -- Line: 444; upvalues: u32 (val); types: a1: table?
    local v1 = {
        asset_total_duration_seconds = if a1 == nil then
            nil
        else
            if a1.asset_total_duration_seconds ~= nil then a1.asset_total_duration_seconds else nil,
    }
    v1.capture_type = if a1 == nil then
        nil
    else
        if a1.capture_type ~= nil then a1.capture_type else nil
    v1.description = if a1 == nil then
        nil
    else
        if a1.description ~= nil then a1.description else nil
    v1.capture_universe_id = if a1 == nil then
        nil
    else
        if a1.capture_universe_id ~= nil then a1.capture_universe_id else nil
    v1.capture_place_id = if a1 == nil then
        nil
    else
        if a1.capture_place_id ~= nil then a1.capture_place_id else nil
    v1.edits = if a1 == nil then nil else if a1.edits ~= nil then a1.edits else nil

    return (setmetatable(v1, u32))
end

function u32:encode() -- Line: 461; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.asset_total_duration_seconds ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, self.asset_total_duration_seconds)
        v3 = v1
        v4 = v2
    end

    if self.capture_type ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.capture_type)
        v3 = v1
        v4 = v2
    end

    if self.description ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.description)
        v3 = v1
        v4 = v2
    end

    if self.capture_universe_id ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.capture_universe_id)
        v3 = v1
        v4 = v2
    end

    if self.capture_place_id ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.capture_place_id)
        v3 = v1
        v4 = v2
    end

    if self.edits ~= nil then
        local v5
        v1 = self.edits:encode()
        v2, v5 = proto.writeTag(v3, v4, 6, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u32.decode(a1) -- Line: 501; upvalues: u32 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u32.new()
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
            elseif v1 ~= 1 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            else
                v4, v5 = proto.readFloat(v8, v7)
                v7 = v5
                v6.asset_total_duration_seconds = v4
            end
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.capture_type = buffer.tostring(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.description = buffer.tostring(v4)
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.capture_universe_id = buffer.tostring(v4)
        elseif v1 == 5 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.capture_place_id = buffer.tostring(v4)
        elseif v1 ~= 6 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.edits = u19.MomentData_MomentMetadata_MomentEdits.decode(v4)
        end
    end

    return v6
end

function u32:jsonEncode() -- Line: 569; upvalues: proto (val)
    local v1 = {}

    if self.asset_total_duration_seconds ~= nil then
        v1.assetTotalDurationSeconds = proto.json.serializeNumber(self.asset_total_duration_seconds)
    end

    if self.capture_type ~= nil then
        v1.captureType = self.capture_type
    end

    if self.description ~= nil then
        v1.description = self.description
    end

    if self.capture_universe_id ~= nil then
        v1.captureUniverseId = self.capture_universe_id
    end

    if self.capture_place_id ~= nil then
        v1.capturePlaceId = self.capture_place_id
    end

    if self.edits ~= nil then
        v1.edits = self.edits:jsonEncode()
    end

    return v1
end

function u32.jsonDecode(a1) -- Line: 599; upvalues: u32 (val), proto (val), u19 (val); types: a1: table
    local v1 = u32.new()

    if a1.asset_total_duration_seconds ~= nil then
        v1.asset_total_duration_seconds = proto.json.deserializeNumber(a1.asset_total_duration_seconds)
    end

    if a1.assetTotalDurationSeconds ~= nil then
        v1.asset_total_duration_seconds = proto.json.deserializeNumber(a1.assetTotalDurationSeconds)
    end

    if a1.capture_type ~= nil then
        v1.capture_type = a1.capture_type
    end

    if a1.captureType ~= nil then
        v1.capture_type = a1.captureType
    end

    if a1.description ~= nil then
        v1.description = a1.description
    end

    if a1.capture_universe_id ~= nil then
        v1.capture_universe_id = a1.capture_universe_id
    end

    if a1.captureUniverseId ~= nil then
        v1.capture_universe_id = a1.captureUniverseId
    end

    if a1.capture_place_id ~= nil then
        v1.capture_place_id = a1.capture_place_id
    end

    if a1.capturePlaceId ~= nil then
        v1.capture_place_id = a1.capturePlaceId
    end

    if a1.edits ~= nil then
        v1.edits = u19.MomentData_MomentMetadata_MomentEdits.jsonDecode(a1.edits)
    end

    return v1
end

u32.descriptor = {name = "MomentData_MomentMetadata", fullName = "roblox.apppageplatform.shared.v1beta1.MomentMetadata"}
u19.MomentData_MomentMetadata = u32

typeRegistry.default:register(u19.MomentData_MomentMetadata)

local u44 = {}
u44.__index = u44

function u44.new(a1) -- Line: 659; upvalues: u44 (val); types: a1: table?
    local v1 = {music = if a1 == nil then nil else if a1.music ~= nil then a1.music else nil}
    v1.trim = if a1 == nil then nil else if a1.trim ~= nil then a1.trim else nil
    v1.text_overlays = if a1 == nil then
        {}
    else
        if a1.text_overlays ~= nil then a1.text_overlays else {}

    return (setmetatable(v1, u44))
end

function u44:encode() -- Line: 669; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.music ~= nil then
        v1 = self.music:encode()
        v2, v3 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.trim ~= nil then
        v1 = self.trim:encode()
        v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.text_overlays ~= nil and #self.text_overlays > 0 then
        local v6, v7, v8

        for i, j in self.text_overlays do
            v7 = j:encode()
            v8, v6 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
            v8, v6 = proto.writeBuffer(v8, v6, v7, buffer.len(v7))
            v4 = v8
            v5 = v6
        end
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u44.decode(a1) -- Line: 698; upvalues: u44 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u44.new()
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
            v6.music = u19.MomentData_MomentMetadata_MomentEdits_MusicEdit.decode(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.trim = u19.MomentData_MomentMetadata_MomentEdits_TrimEdit.decode(v4)
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.text_overlays, (u19.MomentData_MomentMetadata_MomentEdits_TextOverlay.decode(v4)))
        end
    end

    return v6
end

function u44:jsonEncode() -- Line: 754
    local v1 = {}

    if self.music ~= nil then
        v1.music = self.music:jsonEncode()
    end

    if self.trim ~= nil then
        v1.trim = self.trim:jsonEncode()
    end

    if self.text_overlays ~= nil then
        local v2 = #self.text_overlays

        if v2 > 0 then
            v2 = {}

            for i, j in self.text_overlays do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.textOverlays = v2
        end
    end

    return v1
end

function u44.jsonDecode(a1) -- Line: 776; upvalues: u44 (val), u19 (val); types: a1: table
    local v1
    local v2 = u44.new()

    if a1.music ~= nil then
        v2.music = u19.MomentData_MomentMetadata_MomentEdits_MusicEdit.jsonDecode(a1.music)
    end

    if a1.trim ~= nil then
        v2.trim = u19.MomentData_MomentMetadata_MomentEdits_TrimEdit.jsonDecode(a1.trim)
    end

    if a1.text_overlays ~= nil then
        v1 = {}

        for i, j in a1.text_overlays do
            table.insert(v1, (u19.MomentData_MomentMetadata_MomentEdits_TextOverlay.jsonDecode(j)))
        end

        v2.text_overlays = v1
    end

    if a1.textOverlays ~= nil then
        v1 = {}

        for k, n in a1.textOverlays do
            table.insert(v1, (u19.MomentData_MomentMetadata_MomentEdits_TextOverlay.jsonDecode(n)))
        end

        v2.text_overlays = v1
    end

    return v2
end

u44.descriptor = {
    name = "MomentData_MomentMetadata_MomentEdits",
    fullName = "roblox.apppageplatform.shared.v1beta1.MomentEdits",
}
u19.MomentData_MomentMetadata_MomentEdits = u44

typeRegistry.default:register(u19.MomentData_MomentMetadata_MomentEdits)

local u56 = {}
u56.__index = u56

function u56.new(a1) -- Line: 824; upvalues: u56 (val); types: a1: table?
    local v1 = {
        asset_id = if a1 == nil then nil else if a1.asset_id ~= nil then a1.asset_id else nil,
    }
    v1.start_time_seconds = if a1 == nil then
        nil
    else
        if a1.start_time_seconds ~= nil then a1.start_time_seconds else nil

    return (setmetatable(v1, u56))
end

function u56:encode() -- Line: 833; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.asset_id ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.asset_id)
        v3 = v1
        v4 = v2
    end

    if self.start_time_seconds ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, self.start_time_seconds)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u56.decode(a1) -- Line: 854; upvalues: u56 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u56.new()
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
            elseif v1 ~= 2 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            else
                v4, v5 = proto.readFloat(v8, v7)
                v7 = v5
                v6.start_time_seconds = v4
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.asset_id = buffer.tostring(v4)
        end
    end

    return v6
end

function u56:jsonEncode() -- Line: 904; upvalues: proto (val)
    local v1 = {}

    if self.asset_id ~= nil then
        v1.assetId = self.asset_id
    end

    if self.start_time_seconds ~= nil then
        v1.startTimeSeconds = proto.json.serializeNumber(self.start_time_seconds)
    end

    return v1
end

function u56.jsonDecode(a1) -- Line: 920; upvalues: u56 (val), proto (val); types: a1: table
    local v1 = u56.new()

    if a1.asset_id ~= nil then
        v1.asset_id = a1.asset_id
    end

    if a1.assetId ~= nil then
        v1.asset_id = a1.assetId
    end

    if a1.start_time_seconds ~= nil then
        v1.start_time_seconds = proto.json.deserializeNumber(a1.start_time_seconds)
    end

    if a1.startTimeSeconds ~= nil then
        v1.start_time_seconds = proto.json.deserializeNumber(a1.startTimeSeconds)
    end

    return v1
end

u56.descriptor = {
    name = "MomentData_MomentMetadata_MomentEdits_MusicEdit",
    fullName = "roblox.apppageplatform.shared.v1beta1.MusicEdit",
}
u19.MomentData_MomentMetadata_MomentEdits_MusicEdit = u56

typeRegistry.default:register(u19.MomentData_MomentMetadata_MomentEdits_MusicEdit)

local u68 = {}
u68.__index = u68

function u68.new(a1) -- Line: 959; upvalues: u68 (val); types: a1: table?
    local v1 = {
        start_time_seconds = if a1 == nil then
            nil
        else
            if a1.start_time_seconds ~= nil then a1.start_time_seconds else nil,
    }
    v1.end_time_seconds = if a1 == nil then
        nil
    else
        if a1.end_time_seconds ~= nil then a1.end_time_seconds else nil

    return (setmetatable(v1, u68))
end

function u68:encode() -- Line: 968; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.start_time_seconds ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, self.start_time_seconds)
        v3 = v1
        v4 = v2
    end

    if self.end_time_seconds ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, self.end_time_seconds)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u68.decode(a1) -- Line: 989; upvalues: u68 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u68.new()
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
            v6.start_time_seconds = v4
        elseif v1 ~= 2 then
            v4, v5 = proto.readFixed32(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readFloat(v8, v7)
            v7 = v5
            v6.end_time_seconds = v4
        end
    end

    return v6
end

function u68:jsonEncode() -- Line: 1039; upvalues: proto (val)
    local v1 = {}

    if self.start_time_seconds ~= nil then
        v1.startTimeSeconds = proto.json.serializeNumber(self.start_time_seconds)
    end

    if self.end_time_seconds ~= nil then
        v1.endTimeSeconds = proto.json.serializeNumber(self.end_time_seconds)
    end

    return v1
end

function u68.jsonDecode(a1) -- Line: 1055; upvalues: u68 (val), proto (val); types: a1: table
    local v1 = u68.new()

    if a1.start_time_seconds ~= nil then
        v1.start_time_seconds = proto.json.deserializeNumber(a1.start_time_seconds)
    end

    if a1.startTimeSeconds ~= nil then
        v1.start_time_seconds = proto.json.deserializeNumber(a1.startTimeSeconds)
    end

    if a1.end_time_seconds ~= nil then
        v1.end_time_seconds = proto.json.deserializeNumber(a1.end_time_seconds)
    end

    if a1.endTimeSeconds ~= nil then
        v1.end_time_seconds = proto.json.deserializeNumber(a1.endTimeSeconds)
    end

    return v1
end

u68.descriptor = {
    name = "MomentData_MomentMetadata_MomentEdits_TrimEdit",
    fullName = "roblox.apppageplatform.shared.v1beta1.TrimEdit",
}
u19.MomentData_MomentMetadata_MomentEdits_TrimEdit = u68

typeRegistry.default:register(u19.MomentData_MomentMetadata_MomentEdits_TrimEdit)

local u80 = {}
u80.__index = u80

function u80.new(a1) -- Line: 1094; upvalues: u80 (val); types: a1: table?
    local v1 = {
        position = if a1 == nil then {} else if a1.position ~= nil then a1.position else {},
    }
    v1.rotation = if a1 == nil then nil else if a1.rotation ~= nil then a1.rotation else nil
    v1.scale = if a1 == nil then nil else if a1.scale ~= nil then a1.scale else nil
    v1.text = if a1 == nil then nil else if a1.text ~= nil then a1.text else nil
    v1.style = if a1 == nil then nil else if a1.style ~= nil then a1.style else nil
    v1.z_index = if a1 == nil then nil else if a1.z_index ~= nil then a1.z_index else nil

    return (setmetatable(v1, u80))
end

function u80:encode() -- Line: 1110; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.position ~= nil then
        v1 = #self.position

        if v1 > 0 then
            local v6, v7, v8
            v1 = buffer.create(0)
            v2 = 0

            for i, j in self.position do
                v6, v7 = proto.writeFloat(v1, v2, j)
                v1 = v6
                v2 = v7
            end

            v3, v8 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
            v3, v8 = proto.writeBuffer(v3, v8, v1, v2)
            v4 = v3
            v5 = v8
        end
    end

    if self.rotation ~= nil then
        v1, v2 = proto.writeTag(v4, v5, 2, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, self.rotation)
        v4 = v1
        v5 = v2
    end

    if self.scale ~= nil then
        v1, v2 = proto.writeTag(v4, v5, 3, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, self.scale)
        v4 = v1
        v5 = v2
    end

    if self.text ~= nil then
        v1, v2 = proto.writeTag(v4, v5, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.text)
        v4 = v1
        v5 = v2
    end

    if self.style ~= nil then
        v1 = self.style:encode()
        v2, v3 = proto.writeTag(v4, v5, 5, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.z_index ~= nil then
        v1, v2 = proto.writeTag(v4, v5, 6, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.z_index)
        v4 = v1
        v5 = v2
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u80.decode(a1) -- Line: 1159; upvalues: u80 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = u80.new()
    local v9 = 0
    local v10 = a1

    while v9 < buffer.len(v10) do
        v3, v4, v5 = proto.readTag(v10, v9)
        v1 = v3
        v2 = v4
        v9 = v5

        if v2 ~= proto.wireTypes.varint then
            if v2 ~= proto.wireTypes.lengthDelimited then
                if v2 ~= proto.wireTypes.i32 then
                    if v2 ~= proto.wireTypes.i64 then
                        error("Unsupported wire type: " .. v2)
                    else
                        v4, v5 = proto.readFixed64(v10, v9)
                        v9 = v5
                    end
                elseif v1 == 1 then
                    v4, v5 = proto.readFloat(v10, v9)
                    v9 = v5

                    table.insert(v8.position, v4)
                elseif v1 == 2 then
                    v4, v5 = proto.readFloat(v10, v9)
                    v9 = v5
                    v8.rotation = v4
                elseif v1 ~= 3 then
                    v4, v5 = proto.readFixed32(v10, v9)
                    v9 = v5
                else
                    v4, v5 = proto.readFloat(v10, v9)
                    v9 = v5
                    v8.scale = v4
                end
            elseif v1 == 1 then
                v4, v5 = proto.readVarInt(v10, v9)
                v9 = v5
                v4 = v9 + v4

                while v9 < v4 do
                    v6, v7 = proto.readFloat(v10, v9)
                    v9 = v7

                    table.insert(v8.position, v6)
                end
            elseif v1 == 4 then
                v4, v5 = proto.readBuffer(v10, v9)
                v9 = v5
                v8.text = buffer.tostring(v4)
            elseif v1 ~= 5 then
                v4, v5 = proto.readVarInt(v10, v9)
                v9 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v10, v9)
                v9 = v5
                v8.style = u19.MomentData_MomentMetadata_MomentEdits_TextOverlay_Style.decode(v4)
            end
        elseif v1 ~= 6 then
            v4, v5 = proto.readVarInt(v10, v9)
            v9 = v5
        else
            v4, v5 = proto.readVarIntI32(v10, v9)
            v9 = v5
            v8.z_index = v4
        end
    end

    return v8
end

function u80:jsonEncode() -- Line: 1242; upvalues: proto (val)
    local v1 = {}

    if self.position ~= nil then
        local v2 = #self.position

        if v2 > 0 then
            v2 = {}

            for i, j in self.position do
                table.insert(v2, (proto.json.serializeNumber(j)))
            end

            v1.position = v2
        end
    end

    if self.rotation ~= nil then
        v1.rotation = proto.json.serializeNumber(self.rotation)
    end

    if self.scale ~= nil then
        v1.scale = proto.json.serializeNumber(self.scale)
    end

    if self.text ~= nil then
        v1.text = self.text
    end

    if self.style ~= nil then
        v1.style = self.style:jsonEncode()
    end

    if self.z_index ~= nil then
        v1.zIndex = self.z_index
    end

    return v1
end

function u80.jsonDecode(a1) -- Line: 1278; upvalues: u80 (val), proto (val), u19 (val); types: a1: table
    local v1 = u80.new()

    if a1.position ~= nil then
        local v2 = {}

        for i, j in a1.position do
            table.insert(v2, (proto.json.deserializeNumber(j)))
        end

        v1.position = v2
    end

    if a1.rotation ~= nil then
        v1.rotation = proto.json.deserializeNumber(a1.rotation)
    end

    if a1.scale ~= nil then
        v1.scale = proto.json.deserializeNumber(a1.scale)
    end

    if a1.text ~= nil then
        v1.text = a1.text
    end

    if a1.style ~= nil then
        v1.style = u19.MomentData_MomentMetadata_MomentEdits_TextOverlay_Style.jsonDecode(a1.style)
    end

    if a1.z_index ~= nil then
        v1.z_index = a1.z_index
    end

    if a1.zIndex ~= nil then
        v1.z_index = a1.zIndex
    end

    return v1
end

u80.descriptor = {
    name = "MomentData_MomentMetadata_MomentEdits_TextOverlay",
    fullName = "roblox.apppageplatform.shared.v1beta1.TextOverlay",
}
u19.MomentData_MomentMetadata_MomentEdits_TextOverlay = u80

typeRegistry.default:register(u19.MomentData_MomentMetadata_MomentEdits_TextOverlay)

local u92 = {}
u92.__index = u92

function u92.new(a1) -- Line: 1335; upvalues: u92 (val); types: a1: table?
    local v1 = {font = if a1 == nil then nil else if a1.font ~= nil then a1.font else nil}
    v1.font_color = if a1 == nil then {} else if a1.font_color ~= nil then a1.font_color else {}
    v1.font_size = if a1 == nil then nil else if a1.font_size ~= nil then a1.font_size else nil
    v1.text_x_alignment = if a1 == nil then
        nil
    else
        if a1.text_x_alignment ~= nil then a1.text_x_alignment else nil

    return (setmetatable(v1, u92))
end

function u92:encode() -- Line: 1349; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.font ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.font)
        v3 = v1
        v4 = v2
    end

    if self.font_color ~= nil then
        v1 = #self.font_color

        if v1 > 0 then
            local v5, v6
            v1 = buffer.create(0)
            v2 = 0

            for i, j in self.font_color do
                v5, v6 = proto.writeFloat(v1, v2, j)
                v1 = v5
                v2 = v6
            end

            local v7, v8 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
            v7, v8 = proto.writeBuffer(v7, v8, v1, v2)
            v3 = v7
            v4 = v8
        end
    end

    if self.font_size ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, self.font_size)
        v3 = v1
        v4 = v2
    end

    if self.text_x_alignment ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.text_x_alignment)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u92.decode(a1) -- Line: 1387; upvalues: u92 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = u92.new()
    local v9 = 0
    local v10 = a1

    while v9 < buffer.len(v10) do
        v3, v4, v5 = proto.readTag(v10, v9)
        v1 = v3
        v2 = v4
        v9 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v10, v9)
            v9 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 ~= proto.wireTypes.i32 then
                if v2 ~= proto.wireTypes.i64 then
                    error("Unsupported wire type: " .. v2)
                else
                    v4, v5 = proto.readFixed64(v10, v9)
                    v9 = v5
                end
            elseif v1 == 2 then
                v4, v5 = proto.readFloat(v10, v9)
                v9 = v5

                table.insert(v8.font_color, v4)
            elseif v1 ~= 3 then
                v4, v5 = proto.readFixed32(v10, v9)
                v9 = v5
            else
                v4, v5 = proto.readFloat(v10, v9)
                v9 = v5
                v8.font_size = v4
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v10, v9)
            v9 = v5
            v8.font = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readVarInt(v10, v9)
            v9 = v5
            v4 = v9 + v4

            while v9 < v4 do
                v6, v7 = proto.readFloat(v10, v9)
                v9 = v7

                table.insert(v8.font_color, v6)
            end
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v10, v9)
            v9 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v10, v9)
            v9 = v5
            v8.text_x_alignment = buffer.tostring(v4)
        end
    end

    return v8
end

function u92:jsonEncode() -- Line: 1460; upvalues: proto (val)
    local v1 = {}

    if self.font ~= nil then
        v1.font = self.font
    end

    if self.font_color ~= nil then
        local v2 = #self.font_color

        if v2 > 0 then
            v2 = {}

            for i, j in self.font_color do
                table.insert(v2, (proto.json.serializeNumber(j)))
            end

            v1.fontColor = v2
        end
    end

    if self.font_size ~= nil then
        v1.fontSize = proto.json.serializeNumber(self.font_size)
    end

    if self.text_x_alignment ~= nil then
        v1.textXAlignment = self.text_x_alignment
    end

    return v1
end

function u92.jsonDecode(a1) -- Line: 1488; upvalues: u92 (val), proto (val); types: a1: table
    local v1
    local v2 = u92.new()

    if a1.font ~= nil then
        v2.font = a1.font
    end

    if a1.font_color ~= nil then
        v1 = {}

        for i, j in a1.font_color do
            table.insert(v1, (proto.json.deserializeNumber(j)))
        end

        v2.font_color = v1
    end

    if a1.fontColor ~= nil then
        v1 = {}

        for k, n in a1.fontColor do
            table.insert(v1, (proto.json.deserializeNumber(n)))
        end

        v2.font_color = v1
    end

    if a1.font_size ~= nil then
        v2.font_size = proto.json.deserializeNumber(a1.font_size)
    end

    if a1.fontSize ~= nil then
        v2.font_size = proto.json.deserializeNumber(a1.fontSize)
    end

    if a1.text_x_alignment ~= nil then
        v2.text_x_alignment = a1.text_x_alignment
    end

    if a1.textXAlignment ~= nil then
        v2.text_x_alignment = a1.textXAlignment
    end

    return v2
end

u92.descriptor = {
    name = "MomentData_MomentMetadata_MomentEdits_TextOverlay_Style",
    fullName = "roblox.apppageplatform.shared.v1beta1.Style",
}
u19.MomentData_MomentMetadata_MomentEdits_TextOverlay_Style = u92

typeRegistry.default:register(u19.MomentData_MomentMetadata_MomentEdits_TextOverlay_Style)

return {
    MomentData = u19.MomentData,
    MomentData_MomentMetadata = u19.MomentData_MomentMetadata,
    MomentData_MomentMetadata_MomentEdits = u19.MomentData_MomentMetadata_MomentEdits,
    MomentData_MomentMetadata_MomentEdits_MusicEdit = u19.MomentData_MomentMetadata_MomentEdits_MusicEdit,
    MomentData_MomentMetadata_MomentEdits_TrimEdit = u19.MomentData_MomentMetadata_MomentEdits_TrimEdit,
    MomentData_MomentMetadata_MomentEdits_TextOverlay = u19.MomentData_MomentMetadata_MomentEdits_TextOverlay,
    MomentData_MomentMetadata_MomentEdits_TextOverlay_Style = u19.MomentData_MomentMetadata_MomentEdits_TextOverlay_Style,
}