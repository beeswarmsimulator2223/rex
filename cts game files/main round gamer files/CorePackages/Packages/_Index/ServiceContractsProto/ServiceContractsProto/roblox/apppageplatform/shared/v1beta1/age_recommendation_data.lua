-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.age_recommendation_data
-- Decompile time: 11.85 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}

require(script.Parent.custom_options)

local u25 = {}
u25.__index = u25

function u25.new(a1) -- Line: 86; upvalues: u25 (val); types: a1: table?
    local v1 = {name = if a1 == nil then "" else if a1.name ~= nil then a1.name else ""}
    v1.display_name = if a1 == nil then
        ""
    else
        if a1.display_name ~= nil then a1.display_name else ""
    v1.contains = if a1 == nil then false else if a1.contains ~= nil then a1.contains else false

    return (setmetatable(v1, u25))
end

function u25:encode() -- Line: 96; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.name ~= nil and self.name ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.name)
        v3 = v1
        v4 = v2
    end

    if self.display_name ~= nil and self.display_name ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.display_name)
        v3 = v1
        v4 = v2
    end

    if self.contains then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.contains then 0 else 1)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u25.decode(a1) -- Line: 120; upvalues: u25 (val), proto (val); types: a1: buffer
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
                v6.name = buffer.tostring(v4)
            elseif v1 ~= 2 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.display_name = buffer.tostring(v4)
            end
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.contains = v4
        end
    end

    return v6
end

function u25:jsonEncode() -- Line: 173
    local v1 = {}

    if self.name ~= nil and self.name ~= "" then
        v1.name = self.name
    end

    if self.display_name ~= nil and self.display_name ~= "" then
        v1.displayName = self.display_name
    end

    if self.contains then
        v1.contains = self.contains
    end

    return v1
end

function u25.jsonDecode(a1) -- Line: 191; upvalues: u25 (val); types: a1: table
    local v1 = u25.new()

    if a1.name ~= nil then
        v1.name = a1.name
    end

    if a1.display_name ~= nil then
        v1.display_name = a1.display_name
    end

    if a1.displayName ~= nil then
        v1.display_name = a1.displayName
    end

    if a1.contains ~= nil then
        v1.contains = a1.contains
    end

    return v1
end

u25.descriptor = {
    name = "AgeRecommendationDescriptor",
    fullName = "roblox.apppageplatform.shared.v1beta1.AgeRecommendationDescriptor",
}
u19.AgeRecommendationDescriptor = u25

typeRegistry.default:register(u19.AgeRecommendationDescriptor)

local u37 = {}
u37.__index = u37

function u37.new(a1) -- Line: 227; upvalues: u37 (val); types: a1: table?
    local v1 = {
        display_name = if a1 == nil then "" else if a1.display_name ~= nil then a1.display_name else "",
    }
    v1.display_name_with_header_short = if a1 == nil then
        ""
    else
        if a1.display_name_with_header_short ~= nil then a1.display_name_with_header_short else ""
    v1.igrs_rating = if a1 == nil then
        ""
    else
        if a1.igrs_rating ~= nil then a1.igrs_rating else ""
    v1.igrs_rating_display_message = if a1 == nil then
        ""
    else
        if a1.igrs_rating_display_message ~= nil then a1.igrs_rating_display_message else ""
    v1.descriptors = if a1 == nil then
        {}
    else
        if a1.descriptors ~= nil then a1.descriptors else {}
    v1.minimum_age_display = if a1 == nil then
        nil
    else
        if a1.minimum_age_display ~= nil then a1.minimum_age_display else nil

    return (setmetatable(v1, u37))
end

function u37:encode() -- Line: 244; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.display_name ~= nil and self.display_name ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.display_name)
        v3 = v1
        v4 = v2
    end

    if self.display_name_with_header_short ~= nil and self.display_name_with_header_short ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.display_name_with_header_short)
        v3 = v1
        v4 = v2
    end

    if self.igrs_rating ~= nil and self.igrs_rating ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.igrs_rating)
        v3 = v1
        v4 = v2
    end

    if self.igrs_rating_display_message ~= nil and self.igrs_rating_display_message ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.igrs_rating_display_message)
        v3 = v1
        v4 = v2
    end

    if self.descriptors ~= nil and #self.descriptors > 0 then
        local v5, v6, v7

        for i, j in self.descriptors do
            v6 = j:encode()
            v7, v5 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
            v7, v5 = proto.writeBuffer(v7, v5, v6, buffer.len(v6))
            v3 = v7
            v4 = v5
        end
    end

    if self.minimum_age_display ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 6, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.minimum_age_display)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u37.decode(a1) -- Line: 286; upvalues: u37 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u37.new()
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
            v6.display_name = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.display_name_with_header_short = buffer.tostring(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.igrs_rating = buffer.tostring(v4)
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.igrs_rating_display_message = buffer.tostring(v4)
        elseif v1 == 5 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.descriptors, (u19.AgeRecommendationDescriptor.decode(v4)))
        elseif v1 ~= 6 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.minimum_age_display = buffer.tostring(v4)
        end
    end

    return v6
end

function u37:jsonEncode() -- Line: 354
    local v1 = {}

    if self.display_name ~= nil and self.display_name ~= "" then
        v1.displayName = self.display_name
    end

    if self.display_name_with_header_short ~= nil and self.display_name_with_header_short ~= "" then
        v1.displayNameWithHeaderShort = self.display_name_with_header_short
    end

    if self.igrs_rating ~= nil and self.igrs_rating ~= "" then
        v1.igrsRating = self.igrs_rating
    end

    if self.igrs_rating_display_message ~= nil and self.igrs_rating_display_message ~= "" then
        v1.igrsRatingDisplayMessage = self.igrs_rating_display_message
    end

    if self.descriptors ~= nil then
        local v2 = #self.descriptors

        if v2 > 0 then
            v2 = {}

            for i, j in self.descriptors do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.descriptors = v2
        end
    end

    if self.minimum_age_display ~= nil then
        v1.minimumAgeDisplay = self.minimum_age_display
    end

    return v1
end

function u37.jsonDecode(a1) -- Line: 388; upvalues: u37 (val), u19 (val); types: a1: table
    local v1 = u37.new()

    if a1.display_name ~= nil then
        v1.display_name = a1.display_name
    end

    if a1.displayName ~= nil then
        v1.display_name = a1.displayName
    end

    if a1.display_name_with_header_short ~= nil then
        v1.display_name_with_header_short = a1.display_name_with_header_short
    end

    if a1.displayNameWithHeaderShort ~= nil then
        v1.display_name_with_header_short = a1.displayNameWithHeaderShort
    end

    if a1.igrs_rating ~= nil then
        v1.igrs_rating = a1.igrs_rating
    end

    if a1.igrsRating ~= nil then
        v1.igrs_rating = a1.igrsRating
    end

    if a1.igrs_rating_display_message ~= nil then
        v1.igrs_rating_display_message = a1.igrs_rating_display_message
    end

    if a1.igrsRatingDisplayMessage ~= nil then
        v1.igrs_rating_display_message = a1.igrsRatingDisplayMessage
    end

    if a1.descriptors ~= nil then
        local v2 = {}

        for i, j in a1.descriptors do
            table.insert(v2, (u19.AgeRecommendationDescriptor.jsonDecode(j)))
        end

        v1.descriptors = v2
    end

    if a1.minimum_age_display ~= nil then
        v1.minimum_age_display = a1.minimum_age_display
    end

    if a1.minimumAgeDisplay ~= nil then
        v1.minimum_age_display = a1.minimumAgeDisplay
    end

    return v1
end

u37.descriptor = {
    name = "AgeRecommendationData",
    fullName = "roblox.apppageplatform.shared.v1beta1.AgeRecommendationData",
}
u19.AgeRecommendationData = u37

typeRegistry.default:register(u19.AgeRecommendationData)

return {
    AgeRecommendationDescriptor = u19.AgeRecommendationDescriptor,
    AgeRecommendationData = u19.AgeRecommendationData,
}