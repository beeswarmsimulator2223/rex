-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.catalog_sort_data
-- Decompile time: 28.70 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local background_layer = require(script.Parent.background_layer)
local u25 = {}
u25.__index = u25

function u25.new(a1) -- Line: 179; upvalues: u25 (val); types: a1: table?
    local v1 = {id = if a1 == nil then "" else if a1.id ~= nil then a1.id else ""}
    v1.type = if a1 == nil then "" else if a1.type ~= nil then a1.type else ""
    v1.encrypted_ad_tracking_data = if a1 == nil then
        nil
    else
        if a1.encrypted_ad_tracking_data ~= nil then a1.encrypted_ad_tracking_data else nil

    return (setmetatable(v1, u25))
end

function u25:encode() -- Line: 189; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.id ~= nil and self.id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.id)
        v3 = v1
        v4 = v2
    end

    if self.type ~= nil and self.type ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.type)
        v3 = v1
        v4 = v2
    end

    if self.encrypted_ad_tracking_data ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.encrypted_ad_tracking_data)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u25.decode(a1) -- Line: 213; upvalues: u25 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u25.new()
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
            v6.id = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.type = buffer.tostring(v4)
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.encrypted_ad_tracking_data = buffer.tostring(v4)
        end
    end

    return v6
end

function u25:jsonEncode() -- Line: 266
    local v1 = {}

    if self.id ~= nil and self.id ~= "" then
        v1.id = self.id
    end

    if self.type ~= nil and self.type ~= "" then
        v1.type = self.type
    end

    if self.encrypted_ad_tracking_data ~= nil then
        v1.encryptedAdTrackingData = self.encrypted_ad_tracking_data
    end

    return v1
end

function u25.jsonDecode(a1) -- Line: 284; upvalues: u25 (val); types: a1: table
    local v1 = u25.new()

    if a1.id ~= nil then
        v1.id = a1.id
    end

    if a1.type ~= nil then
        v1.type = a1.type
    end

    if a1.encrypted_ad_tracking_data ~= nil then
        v1.encrypted_ad_tracking_data = a1.encrypted_ad_tracking_data
    end

    if a1.encryptedAdTrackingData ~= nil then
        v1.encrypted_ad_tracking_data = a1.encryptedAdTrackingData
    end

    return v1
end

u25.descriptor = {
    name = "CatalogSortContentData",
    fullName = "roblox.apppageplatform.shared.v1beta1.CatalogSortContentData",
}
u19.CatalogSortContentData = u25

typeRegistry.default:register(u19.CatalogSortContentData)

local u37 = {}
u37.__index = u37

function u37.new(a1) -- Line: 320; upvalues: u37 (val); types: a1: table?
    return (setmetatable(
        {
            content_type = if a1 == nil then "" else if a1.content_type ~= nil then a1.content_type else "",
        },
        u37
    ))
end

function u37:encode() -- Line: 328; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.content_type ~= nil and self.content_type ~= "" then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v1, v4 = proto.writeString(v1, v4, self.content_type)
        v2 = v1
        v3 = v4
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u37.decode(a1) -- Line: 342; upvalues: u37 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u37.new()
    local v6 = 0
    local v7 = a1

    while v6 < buffer.len(v7) do
        v2, v3, v4 = proto.readTag(v7, v6)
        v1 = v3
        v6 = v4

        if v1 == proto.wireTypes.varint then
            v3, v4 = proto.readVarInt(v7, v6)
            v6 = v4
        elseif v1 ~= proto.wireTypes.lengthDelimited then
            if v1 == proto.wireTypes.i32 then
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
            v6 = v4 + v3
        else
            v3, v4 = proto.readBuffer(v7, v6)
            v6 = v4
            v5.content_type = buffer.tostring(v3)
        end
    end

    return v5
end

function u37:jsonEncode() -- Line: 385
    local v1 = {}

    if self.content_type ~= nil and self.content_type ~= "" then
        v1.contentType = self.content_type
    end

    return v1
end

function u37.jsonDecode(a1) -- Line: 395; upvalues: u37 (val); types: a1: table
    local v1 = u37.new()

    if a1.content_type ~= nil then
        v1.content_type = a1.content_type
    end

    if a1.contentType ~= nil then
        v1.content_type = a1.contentType
    end

    return v1
end

u37.descriptor = {
    name = "CatalogSortCardItemFooter",
    fullName = "roblox.apppageplatform.shared.v1beta1.CatalogSortCardItemFooter",
}
u19.CatalogSortCardItemFooter = u37

typeRegistry.default:register(u19.CatalogSortCardItemFooter)

local u49 = {}
u49.__index = u49

function u49.new(a1) -- Line: 423; upvalues: u49 (val); types: a1: table?
    local v1 = {
        thumbnail_aspect_ratio = if a1 == nil then
            ""
        else
            if a1.thumbnail_aspect_ratio ~= nil then a1.thumbnail_aspect_ratio else "",
    }
    v1.background_layers = if a1 == nil then
        {}
    else
        if a1.background_layers ~= nil then a1.background_layers else {}

    return (setmetatable(v1, u49))
end

function u49:encode() -- Line: 432; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.thumbnail_aspect_ratio ~= nil and self.thumbnail_aspect_ratio ~= "" then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v1, v4 = proto.writeString(v1, v4, self.thumbnail_aspect_ratio)
        v2 = v1
        v3 = v4
    end

    if self.background_layers ~= nil and #self.background_layers > 0 then
        local v5, v6, v7

        for i, j in self.background_layers do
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

function u49.decode(a1) -- Line: 454; upvalues: u49 (val), proto (val), background_layer (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u49.new()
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
            v6.thumbnail_aspect_ratio = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.background_layers, (background_layer.BackgroundLayer.decode(v4)))
        end
    end

    return v6
end

function u49:jsonEncode() -- Line: 505
    local v1 = {}

    if self.thumbnail_aspect_ratio ~= nil and self.thumbnail_aspect_ratio ~= "" then
        v1.thumbnailAspectRatio = self.thumbnail_aspect_ratio
    end

    if self.background_layers ~= nil then
        local v2 = #self.background_layers

        if v2 > 0 then
            v2 = {}

            for i, j in self.background_layers do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.backgroundLayers = v2
        end
    end

    return v1
end

function u49.jsonDecode(a1) -- Line: 523; upvalues: u49 (val), background_layer (val); types: a1: table
    local v1
    local v2 = u49.new()

    if a1.thumbnail_aspect_ratio ~= nil then
        v2.thumbnail_aspect_ratio = a1.thumbnail_aspect_ratio
    end

    if a1.thumbnailAspectRatio ~= nil then
        v2.thumbnail_aspect_ratio = a1.thumbnailAspectRatio
    end

    if a1.background_layers ~= nil then
        v1 = {}

        for i, j in a1.background_layers do
            table.insert(v1, (background_layer.BackgroundLayer.jsonDecode(j)))
        end

        v2.background_layers = v1
    end

    if a1.backgroundLayers ~= nil then
        v1 = {}

        for k, n in a1.backgroundLayers do
            table.insert(v1, (background_layer.BackgroundLayer.jsonDecode(n)))
        end

        v2.background_layers = v1
    end

    return v2
end

u49.descriptor = {name = "CatalogSortCardStyle", fullName = "roblox.apppageplatform.shared.v1beta1.CatalogSortCardStyle"}
u19.CatalogSortCardStyle = u49

typeRegistry.default:register(u19.CatalogSortCardStyle)

local u61 = {}
u61.__index = u61

function u61.new(a1) -- Line: 575; upvalues: u61 (val); types: a1: table?
    local v1 = {id = if a1 == nil then "" else if a1.id ~= nil then a1.id else ""}
    v1.type = if a1 == nil then "" else if a1.type ~= nil then a1.type else ""
    v1.hydration_priority = if a1 == nil then
        0
    else
        if a1.hydration_priority ~= nil then a1.hydration_priority else 0
    v1.hydration_count = if a1 == nil then
        0
    else
        if a1.hydration_count ~= nil then a1.hydration_count else 0
    v1.content = if a1 == nil then {} else if a1.content ~= nil then a1.content else {}
    v1.preview_columns = if a1 == nil then
        0
    else
        if a1.preview_columns ~= nil then a1.preview_columns else 0
    v1.title = if a1 == nil then "" else if a1.title ~= nil then a1.title else ""
    v1.description = if a1 == nil then
        ""
    else
        if a1.description ~= nil then a1.description else ""
    v1.card_style = if a1 == nil then nil else if a1.card_style ~= nil then a1.card_style else nil
    v1.card_footers = if a1 == nil then
        {}
    else
        if a1.card_footers ~= nil then a1.card_footers else {}
    v1.tag_id = if a1 == nil then "" else if a1.tag_id ~= nil then a1.tag_id else ""
    v1.preview_columns_by_screen_size = if a1 == nil then
        {}
    else
        if a1.preview_columns_by_screen_size ~= nil then a1.preview_columns_by_screen_size else {}

    return (setmetatable(v1, u61))
end

function u61:encode() -- Line: 594; upvalues: proto (val)
    local v1, v2, v3, v4, v5
    local v6 = buffer.create(0)
    local v7 = 0

    if self.id ~= nil and self.id ~= "" then
        v2, v3 = proto.writeTag(v6, v7, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeString(v2, v3, self.id)
        v6 = v2
        v7 = v3
    end

    if self.type ~= nil and self.type ~= "" then
        v2, v3 = proto.writeTag(v6, v7, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeString(v2, v3, self.type)
        v6 = v2
        v7 = v3
    end

    if self.hydration_priority ~= nil and self.hydration_priority ~= 0 then
        v2, v3 = proto.writeTag(v6, v7, 3, proto.wireTypes.varint)
        v2, v3 = proto.writeVarInt(v2, v3, self.hydration_priority)
        v6 = v2
        v7 = v3
    end

    if self.hydration_count ~= nil and self.hydration_count ~= 0 then
        v2, v3 = proto.writeTag(v6, v7, 4, proto.wireTypes.varint)
        v2, v3 = proto.writeVarInt(v2, v3, self.hydration_count)
        v6 = v2
        v7 = v3
    end

    if self.content ~= nil and #self.content > 0 then
        for i, j in self.content do
            v4 = j:encode()
            v5, v1 = proto.writeTag(v6, v7, 5, proto.wireTypes.lengthDelimited)
            v5, v1 = proto.writeBuffer(v5, v1, v4, buffer.len(v4))
            v6 = v5
            v7 = v1
        end
    end

    if self.preview_columns ~= nil and self.preview_columns ~= 0 then
        v2, v3 = proto.writeTag(v6, v7, 6, proto.wireTypes.varint)
        v2, v3 = proto.writeVarInt(v2, v3, self.preview_columns)
        v6 = v2
        v7 = v3
    end

    if self.title ~= nil and self.title ~= "" then
        v2, v3 = proto.writeTag(v6, v7, 7, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeString(v2, v3, self.title)
        v6 = v2
        v7 = v3
    end

    if self.description ~= nil and self.description ~= "" then
        v2, v3 = proto.writeTag(v6, v7, 8, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeString(v2, v3, self.description)
        v6 = v2
        v7 = v3
    end

    if self.card_style ~= nil then
        local v8
        v2 = self.card_style:encode()
        v3, v8 = proto.writeTag(v6, v7, 9, proto.wireTypes.lengthDelimited)
        v3, v8 = proto.writeBuffer(v3, v8, v2, buffer.len(v2))
        v6 = v3
        v7 = v8
    end

    if self.card_footers ~= nil and #self.card_footers > 0 then
        for k, n in self.card_footers do
            v4 = n:encode()
            v5, v1 = proto.writeTag(v6, v7, 10, proto.wireTypes.lengthDelimited)
            v5, v1 = proto.writeBuffer(v5, v1, v4, buffer.len(v4))
            v6 = v5
            v7 = v1
        end
    end

    if self.tag_id ~= nil and self.tag_id ~= "" then
        v2, v3 = proto.writeTag(v6, v7, 11, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeString(v2, v3, self.tag_id)
        v6 = v2
        v7 = v3
    end

    if self.preview_columns_by_screen_size ~= nil
        and next(self.preview_columns_by_screen_size) ~= nil then
        local v9

        for m, i5 in self.preview_columns_by_screen_size do
            v1, v9 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v9 = proto.writeString(v1, v9, m)
            v1, v9 = proto.writeTag(v1, v9, 2, proto.wireTypes.varint)
            v1, v9 = proto.writeVarInt(v1, v9, i5)
            v4 = v1
            v5 = v9
            v1, v9 = proto.writeTag(v6, v7, 12, proto.wireTypes.lengthDelimited)
            v1, v9 = proto.writeBuffer(v1, v9, v4, v5)
            v6 = v1
            v7 = v9
        end
    end

    v2 = buffer.create(v7)
    buffer.copy(v2, 0, v6, 0, v7)

    return v2
end

function u61.decode(a1) -- Line: 678; upvalues: u61 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u61.new()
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
                v6.type = buffer.tostring(v4)
            elseif v1 == 5 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.content, (u19.CatalogSortContentData.decode(v4)))
            elseif v1 == 7 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.title = buffer.tostring(v4)
            elseif v1 == 8 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.description = buffer.tostring(v4)
            elseif v1 == 9 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.card_style = u19.CatalogSortCardStyle.decode(v4)
            elseif v1 == 10 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.card_footers, (u19.CatalogSortCardItemFooter.decode(v4)))
            elseif v1 == 11 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.tag_id = buffer.tostring(v4)
            elseif v1 ~= 12 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v4 = u19.CatalogSortData_PreviewColumnsByScreenSizeEntry.decode(v4)
                v6.preview_columns_by_screen_size[v4.key or ""] = v4.value or 0
            end
        elseif v1 == 3 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.hydration_priority = v4
        elseif v1 == 4 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.hydration_count = v4
        elseif v1 ~= 6 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.preview_columns = v4
        end
    end

    return v6
end

function u61:jsonEncode() -- Line: 783
    local v1
    local v2 = {}

    if self.id ~= nil and self.id ~= "" then
        v2.id = self.id
    end

    if self.type ~= nil and self.type ~= "" then
        v2.type = self.type
    end

    if self.hydration_priority ~= nil and self.hydration_priority ~= 0 then
        v2.hydrationPriority = self.hydration_priority
    end

    if self.hydration_count ~= nil and self.hydration_count ~= 0 then
        v2.hydrationCount = self.hydration_count
    end

    if self.content ~= nil then
        v1 = #self.content

        if v1 > 0 then
            v1 = {}

            for i, j in self.content do
                table.insert(v1, (j:jsonEncode()))
            end

            v2.content = v1
        end
    end

    if self.preview_columns ~= nil and self.preview_columns ~= 0 then
        v2.previewColumns = self.preview_columns
    end

    if self.title ~= nil and self.title ~= "" then
        v2.title = self.title
    end

    if self.description ~= nil and self.description ~= "" then
        v2.description = self.description
    end

    if self.card_style ~= nil then
        v2.cardStyle = self.card_style:jsonEncode()
    end

    if self.card_footers ~= nil then
        v1 = #self.card_footers

        if v1 > 0 then
            v1 = {}

            for k, n in self.card_footers do
                table.insert(v1, (n:jsonEncode()))
            end

            v2.cardFooters = v1
        end
    end

    if self.tag_id ~= nil and self.tag_id ~= "" then
        v2.tagId = self.tag_id
    end

    if self.preview_columns_by_screen_size ~= nil
        and next(self.preview_columns_by_screen_size) ~= nil then
        v1 = {}

        for m, i5 in self.preview_columns_by_screen_size do
            v1[m] = i5
        end

        v2.previewColumnsByScreenSize = v1
    end

    return v2
end

function u61.jsonDecode(a1) -- Line: 849; upvalues: u61 (val), u19 (val); types: a1: table
    local v1
    local v2 = u61.new()

    if a1.id ~= nil then
        v2.id = a1.id
    end

    if a1.type ~= nil then
        v2.type = a1.type
    end

    if a1.hydration_priority ~= nil then
        v2.hydration_priority = a1.hydration_priority
    end

    if a1.hydrationPriority ~= nil then
        v2.hydration_priority = a1.hydrationPriority
    end

    if a1.hydration_count ~= nil then
        v2.hydration_count = a1.hydration_count
    end

    if a1.hydrationCount ~= nil then
        v2.hydration_count = a1.hydrationCount
    end

    if a1.content ~= nil then
        v1 = {}

        for i, j in a1.content do
            table.insert(v1, (u19.CatalogSortContentData.jsonDecode(j)))
        end

        v2.content = v1
    end

    if a1.preview_columns ~= nil then
        v2.preview_columns = a1.preview_columns
    end

    if a1.previewColumns ~= nil then
        v2.preview_columns = a1.previewColumns
    end

    if a1.title ~= nil then
        v2.title = a1.title
    end

    if a1.description ~= nil then
        v2.description = a1.description
    end

    if a1.card_style ~= nil then
        v2.card_style = u19.CatalogSortCardStyle.jsonDecode(a1.card_style)
    end

    if a1.cardStyle ~= nil then
        v2.card_style = u19.CatalogSortCardStyle.jsonDecode(a1.cardStyle)
    end

    if a1.card_footers ~= nil then
        v1 = {}

        for k, n in a1.card_footers do
            table.insert(v1, (u19.CatalogSortCardItemFooter.jsonDecode(n)))
        end

        v2.card_footers = v1
    end

    if a1.cardFooters ~= nil then
        v1 = {}

        for m, i5 in a1.cardFooters do
            table.insert(v1, (u19.CatalogSortCardItemFooter.jsonDecode(i5)))
        end

        v2.card_footers = v1
    end

    if a1.tag_id ~= nil then
        v2.tag_id = a1.tag_id
    end

    if a1.tagId ~= nil then
        v2.tag_id = a1.tagId
    end

    if a1.preview_columns_by_screen_size ~= nil then
        v1 = {}

        for i6, i7 in a1.preview_columns_by_screen_size do
            v1[i6] = i7
        end

        v2.preview_columns_by_screen_size = v1
    end

    if a1.previewColumnsByScreenSize ~= nil then
        v1 = {}

        for i8, i9 in a1.previewColumnsByScreenSize do
            v1[i8] = i9
        end

        v2.preview_columns_by_screen_size = v1
    end

    return v2
end

u61.descriptor = {name = "CatalogSortData", fullName = "roblox.apppageplatform.shared.v1beta1.CatalogSortData"}
u19.CatalogSortData = u61

typeRegistry.default:register(u19.CatalogSortData)

local u73 = {}
u73.__index = u73

function u73.new(a1) -- Line: 970; upvalues: u73 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then 0 else if a1.value ~= nil then a1.value else 0

    return (setmetatable(v1, u73))
end

function u73:encode() -- Line: 979; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil and self.value ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.value)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u73.decode(a1) -- Line: 1000; upvalues: u73 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u73.new()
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
            elseif v1 ~= 1 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.key = buffer.tostring(v4)
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.value = v4
        end
    end

    return v6
end

function u73:jsonEncode() -- Line: 1050
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= 0 then
        v1.value = self.value
    end

    return v1
end

function u73.jsonDecode(a1) -- Line: 1066; upvalues: u73 (val); types: a1: table
    local v1 = u73.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u73.descriptor = {
    name = "CatalogSortData_PreviewColumnsByScreenSizeEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.PreviewColumnsByScreenSizeEntry",
}
u19.CatalogSortData_PreviewColumnsByScreenSizeEntry = u73

typeRegistry.default:register(u19.CatalogSortData_PreviewColumnsByScreenSizeEntry)

return {
    CatalogSortContentData = u19.CatalogSortContentData,
    CatalogSortCardItemFooter = u19.CatalogSortCardItemFooter,
    CatalogSortCardStyle = u19.CatalogSortCardStyle,
    CatalogSortData = u19.CatalogSortData,
}