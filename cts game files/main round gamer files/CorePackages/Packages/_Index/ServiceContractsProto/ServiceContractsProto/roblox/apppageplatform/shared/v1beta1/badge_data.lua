-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.badge_data
-- Decompile time: 9.97 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local timestamp = require(script.Parent.Parent.Parent.Parent.Parent.google.protobuf.timestamp)

require(script.Parent.custom_options)

local u36 = {}
u36.__index = u36

function u36.new(a1) -- Line: 64; upvalues: u36 (val); types: a1: table?
    local v1 = {id = if a1 == nil then 0 else if a1.id ~= nil then a1.id else 0}
    v1.display_name = if a1 == nil then
        ""
    else
        if a1.display_name ~= nil then a1.display_name else ""
    v1.display_icon_image_id = if a1 == nil then
        0
    else
        if a1.display_icon_image_id ~= nil then a1.display_icon_image_id else 0
    v1.display_description = if a1 == nil then
        ""
    else
        if a1.display_description ~= nil then a1.display_description else ""
    v1.total_awarded_count = if a1 == nil then
        0
    else
        if a1.total_awarded_count ~= nil then a1.total_awarded_count else 0
    v1.past_day_awarded_count = if a1 == nil then
        0
    else
        if a1.past_day_awarded_count ~= nil then a1.past_day_awarded_count else 0
    v1.rarity = if a1 == nil then "" else if a1.rarity ~= nil then a1.rarity else ""
    v1.badge_type_label = if a1 == nil then
        ""
    else
        if a1.badge_type_label ~= nil then a1.badge_type_label else ""
    v1.created_time = if a1 == nil then
        nil
    else
        if a1.created_time ~= nil then a1.created_time else nil
    v1.updated_time = if a1 == nil then
        nil
    else
        if a1.updated_time ~= nil then a1.updated_time else nil
    v1.is_earned_by_user = if a1 == nil then
        false
    else
        if a1.is_earned_by_user ~= nil then a1.is_earned_by_user else false
    v1.awarded_time = if a1 == nil then
        nil
    else
        if a1.awarded_time ~= nil then a1.awarded_time else nil

    return (setmetatable(v1, u36))
end

function u36:encode() -- Line: 89; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.id ~= nil and self.id ~= 0 then
        v1, v2 = proto.writeTag(v4, v5, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.id)
        v4 = v1
        v5 = v2
    end

    if self.display_name ~= nil and self.display_name ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.display_name)
        v4 = v1
        v5 = v2
    end

    if self.display_icon_image_id ~= nil and self.display_icon_image_id ~= 0 then
        v1, v2 = proto.writeTag(v4, v5, 3, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.display_icon_image_id)
        v4 = v1
        v5 = v2
    end

    if self.display_description ~= nil and self.display_description ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.display_description)
        v4 = v1
        v5 = v2
    end

    if self.total_awarded_count ~= nil and self.total_awarded_count ~= 0 then
        v1, v2 = proto.writeTag(v4, v5, 5, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.total_awarded_count)
        v4 = v1
        v5 = v2
    end

    if self.past_day_awarded_count ~= nil and self.past_day_awarded_count ~= 0 then
        v1, v2 = proto.writeTag(v4, v5, 6, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.past_day_awarded_count)
        v4 = v1
        v5 = v2
    end

    if self.rarity ~= nil and self.rarity ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 7, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.rarity)
        v4 = v1
        v5 = v2
    end

    if self.badge_type_label ~= nil and self.badge_type_label ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 8, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.badge_type_label)
        v4 = v1
        v5 = v2
    end

    if self.created_time ~= nil then
        v1 = self.created_time:encode()
        v2, v3 = proto.writeTag(v4, v5, 9, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.updated_time ~= nil then
        v1 = self.updated_time:encode()
        v2, v3 = proto.writeTag(v4, v5, 10, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.is_earned_by_user then
        v1, v2 = proto.writeTag(v4, v5, 11, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.is_earned_by_user then 0 else 1)
        v4 = v1
        v5 = v2
    end

    if self.awarded_time ~= nil then
        v1 = self.awarded_time:encode()
        v2, v3 = proto.writeTag(v4, v5, 12, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u36.decode(a1) -- Line: 161; upvalues: u36 (val), proto (val), timestamp (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u36.new()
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
                v6.display_name = buffer.tostring(v4)
            elseif v1 == 4 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.display_description = buffer.tostring(v4)
            elseif v1 == 7 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.rarity = buffer.tostring(v4)
            elseif v1 == 8 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.badge_type_label = buffer.tostring(v4)
            elseif v1 == 9 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.created_time = timestamp.Timestamp.decode(v4)
            elseif v1 == 10 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.updated_time = timestamp.Timestamp.decode(v4)
            elseif v1 ~= 12 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.awarded_time = timestamp.Timestamp.decode(v4)
            end
        elseif v1 == 1 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.id = v4
        elseif v1 == 3 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.display_icon_image_id = v4
        elseif v1 == 5 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.total_awarded_count = v4
        elseif v1 == 6 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.past_day_awarded_count = v4
        elseif v1 ~= 11 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_earned_by_user = v4
        end
    end

    return v6
end

function u36:jsonEncode() -- Line: 259
    local v1 = {}

    if self.id ~= nil and self.id ~= 0 then
        v1.id = self.id
    end

    if self.display_name ~= nil and self.display_name ~= "" then
        v1.displayName = self.display_name
    end

    if self.display_icon_image_id ~= nil and self.display_icon_image_id ~= 0 then
        v1.displayIconImageId = self.display_icon_image_id
    end

    if self.display_description ~= nil and self.display_description ~= "" then
        v1.displayDescription = self.display_description
    end

    if self.total_awarded_count ~= nil and self.total_awarded_count ~= 0 then
        v1.totalAwardedCount = self.total_awarded_count
    end

    if self.past_day_awarded_count ~= nil and self.past_day_awarded_count ~= 0 then
        v1.pastDayAwardedCount = self.past_day_awarded_count
    end

    if self.rarity ~= nil and self.rarity ~= "" then
        v1.rarity = self.rarity
    end

    if self.badge_type_label ~= nil and self.badge_type_label ~= "" then
        v1.badgeTypeLabel = self.badge_type_label
    end

    if self.created_time ~= nil then
        v1.createdTime = self.created_time:jsonEncode()
    end

    if self.updated_time ~= nil then
        v1.updatedTime = self.updated_time:jsonEncode()
    end

    if self.is_earned_by_user then
        v1.isEarnedByUser = self.is_earned_by_user
    end

    if self.awarded_time ~= nil then
        v1.awardedTime = self.awarded_time:jsonEncode()
    end

    return v1
end

function u36.jsonDecode(a1) -- Line: 313; upvalues: u36 (val), timestamp (val); types: a1: table
    local v1 = u36.new()

    if a1.id ~= nil then
        v1.id = a1.id
    end

    if a1.display_name ~= nil then
        v1.display_name = a1.display_name
    end

    if a1.displayName ~= nil then
        v1.display_name = a1.displayName
    end

    if a1.display_icon_image_id ~= nil then
        v1.display_icon_image_id = a1.display_icon_image_id
    end

    if a1.displayIconImageId ~= nil then
        v1.display_icon_image_id = a1.displayIconImageId
    end

    if a1.display_description ~= nil then
        v1.display_description = a1.display_description
    end

    if a1.displayDescription ~= nil then
        v1.display_description = a1.displayDescription
    end

    if a1.total_awarded_count ~= nil then
        v1.total_awarded_count = a1.total_awarded_count
    end

    if a1.totalAwardedCount ~= nil then
        v1.total_awarded_count = a1.totalAwardedCount
    end

    if a1.past_day_awarded_count ~= nil then
        v1.past_day_awarded_count = a1.past_day_awarded_count
    end

    if a1.pastDayAwardedCount ~= nil then
        v1.past_day_awarded_count = a1.pastDayAwardedCount
    end

    if a1.rarity ~= nil then
        v1.rarity = a1.rarity
    end

    if a1.badge_type_label ~= nil then
        v1.badge_type_label = a1.badge_type_label
    end

    if a1.badgeTypeLabel ~= nil then
        v1.badge_type_label = a1.badgeTypeLabel
    end

    if a1.created_time ~= nil then
        v1.created_time = timestamp.Timestamp.jsonDecode(a1.created_time)
    end

    if a1.createdTime ~= nil then
        v1.created_time = timestamp.Timestamp.jsonDecode(a1.createdTime)
    end

    if a1.updated_time ~= nil then
        v1.updated_time = timestamp.Timestamp.jsonDecode(a1.updated_time)
    end

    if a1.updatedTime ~= nil then
        v1.updated_time = timestamp.Timestamp.jsonDecode(a1.updatedTime)
    end

    if a1.is_earned_by_user ~= nil then
        v1.is_earned_by_user = a1.is_earned_by_user
    end

    if a1.isEarnedByUser ~= nil then
        v1.is_earned_by_user = a1.isEarnedByUser
    end

    if a1.awarded_time ~= nil then
        v1.awarded_time = timestamp.Timestamp.jsonDecode(a1.awarded_time)
    end

    if a1.awardedTime ~= nil then
        v1.awarded_time = timestamp.Timestamp.jsonDecode(a1.awardedTime)
    end

    return v1
end

u36.descriptor = {name = "BadgeData", fullName = "roblox.apppageplatform.shared.v1beta1.BadgeData"}
v1.BadgeData = u36

typeRegistry.default:register(v1.BadgeData)

return {BadgeData = v1.BadgeData}