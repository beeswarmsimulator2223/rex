-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.collectible_item_data
-- Decompile time: 25.13 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 138; upvalues: u20 (val); types: a1: table?
    local v1 = {id = if a1 == nil then nil else if a1.id ~= nil then a1.id else nil}
    v1.name = if a1 == nil then nil else if a1.name ~= nil then a1.name else nil
    v1.type = if a1 == nil then nil else if a1.type ~= nil then a1.type else nil
    v1.target_id = if a1 == nil then nil else if a1.target_id ~= nil then a1.target_id else nil
    v1.has_verified_badge = if a1 == nil then
        nil
    else
        if a1.has_verified_badge ~= nil then a1.has_verified_badge else nil

    return (setmetatable(v1, u20))
end

function u20:encode() -- Line: 148; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.id ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.id)
        v3 = v1
        v4 = v2
    end

    if self.name ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.name)
        v3 = v1
        v4 = v2
    end

    if self.type ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.type)
        v3 = v1
        v4 = v2
    end

    if self.target_id ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.target_id)
        v3 = v1
        v4 = v2
    end

    if self.has_verified_badge ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.has_verified_badge then 0 else 1)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u20.decode(a1) -- Line: 182; upvalues: u20 (val), proto (val); types: a1: buffer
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
                v6.id = buffer.tostring(v4)
            elseif v1 == 2 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.name = buffer.tostring(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.type = buffer.tostring(v4)
            elseif v1 ~= 4 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.target_id = buffer.tostring(v4)
            end
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.has_verified_badge = v4
        end
    end

    return v6
end

function u20:jsonEncode() -- Line: 245
    local v1 = {}

    if self.id ~= nil then
        v1.id = self.id
    end

    if self.name ~= nil then
        v1.name = self.name
    end

    if self.type ~= nil then
        v1.type = self.type
    end

    if self.target_id ~= nil then
        v1.targetId = self.target_id
    end

    if self.has_verified_badge ~= nil then
        v1.hasVerifiedBadge = self.has_verified_badge
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 271; upvalues: u20 (val); types: a1: table
    local v1 = u20.new()

    if a1.id ~= nil then
        v1.id = a1.id
    end

    if a1.name ~= nil then
        v1.name = a1.name
    end

    if a1.type ~= nil then
        v1.type = a1.type
    end

    if a1.target_id ~= nil then
        v1.target_id = a1.target_id
    end

    if a1.targetId ~= nil then
        v1.target_id = a1.targetId
    end

    if a1.has_verified_badge ~= nil then
        v1.has_verified_badge = a1.has_verified_badge
    end

    if a1.hasVerifiedBadge ~= nil then
        v1.has_verified_badge = a1.hasVerifiedBadge
    end

    return v1
end

u20.descriptor = {
    name = "CollectibleItemCreator",
    fullName = "roblox.apppageplatform.shared.v1beta1.CollectibleItemCreator",
}
u19.CollectibleItemCreator = u20

typeRegistry.default:register(u19.CollectibleItemCreator)

local u32 = {}
u32.__index = u32

function u32.new(a1) -- Line: 319; upvalues: u32 (val); types: a1: table?
    local v1 = {id = if a1 == nil then "" else if a1.id ~= nil then a1.id else ""}
    v1.name = if a1 == nil then nil else if a1.name ~= nil then a1.name else nil
    v1.detail_page_link = if a1 == nil then
        nil
    else
        if a1.detail_page_link ~= nil then a1.detail_page_link else nil

    return (setmetatable(v1, u32))
end

function u32:encode() -- Line: 329; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.id ~= nil and self.id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.id)
        v3 = v1
        v4 = v2
    end

    if self.name ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.name)
        v3 = v1
        v4 = v2
    end

    if self.detail_page_link ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.detail_page_link)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u32.decode(a1) -- Line: 353; upvalues: u32 (val), proto (val); types: a1: buffer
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
            v6.name = buffer.tostring(v4)
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.detail_page_link = buffer.tostring(v4)
        end
    end

    return v6
end

function u32:jsonEncode() -- Line: 406
    local v1 = {}

    if self.id ~= nil and self.id ~= "" then
        v1.id = self.id
    end

    if self.name ~= nil then
        v1.name = self.name
    end

    if self.detail_page_link ~= nil then
        v1.detailPageLink = self.detail_page_link
    end

    return v1
end

function u32.jsonDecode(a1) -- Line: 424; upvalues: u32 (val); types: a1: table
    local v1 = u32.new()

    if a1.id ~= nil then
        v1.id = a1.id
    end

    if a1.name ~= nil then
        v1.name = a1.name
    end

    if a1.detail_page_link ~= nil then
        v1.detail_page_link = a1.detail_page_link
    end

    if a1.detailPageLink ~= nil then
        v1.detail_page_link = a1.detailPageLink
    end

    return v1
end

u32.descriptor = {
    name = "CollectibleItemExperience",
    fullName = "roblox.apppageplatform.shared.v1beta1.CollectibleItemExperience",
}
u19.CollectibleItemExperience = u32

typeRegistry.default:register(u19.CollectibleItemExperience)

local u44 = {}
u44.__index = u44

function u44.new(a1) -- Line: 460; upvalues: u44 (val); types: a1: table?
    local v1 = {id = if a1 == nil then "" else if a1.id ~= nil then a1.id else ""}
    v1.collectible_product_id = if a1 == nil then
        nil
    else
        if a1.collectible_product_id ~= nil then a1.collectible_product_id else nil
    v1.name = if a1 == nil then nil else if a1.name ~= nil then a1.name else nil
    v1.description = if a1 == nil then
        nil
    else
        if a1.description ~= nil then a1.description else nil
    v1.creator = if a1 == nil then nil else if a1.creator ~= nil then a1.creator else nil
    v1.price = if a1 == nil then nil else if a1.price ~= nil then a1.price else nil
    v1.lowest_price = if a1 == nil then
        nil
    else
        if a1.lowest_price ~= nil then a1.lowest_price else nil
    v1.units_available_for_consumption = if a1 == nil then
        nil
    else
        if a1.units_available_for_consumption ~= nil then a1.units_available_for_consumption else nil
    v1.offsale_deadline = if a1 == nil then
        nil
    else
        if a1.offsale_deadline ~= nil then a1.offsale_deadline else nil
    v1.asset_stock = if a1 == nil then
        nil
    else
        if a1.asset_stock ~= nil then a1.asset_stock else nil
    v1.has_resellers = if a1 == nil then
        nil
    else
        if a1.has_resellers ~= nil then a1.has_resellers else nil
    v1.universe_ids = if a1 == nil then
        {}
    else
        if a1.universe_ids ~= nil then a1.universe_ids else {}
    v1.sale_location_type = if a1 == nil then
        nil
    else
        if a1.sale_location_type ~= nil then a1.sale_location_type else nil
    v1.quantity_limit_per_user = if a1 == nil then
        nil
    else
        if a1.quantity_limit_per_user ~= nil then a1.quantity_limit_per_user else nil
    v1.resale_restriction = if a1 == nil then
        nil
    else
        if a1.resale_restriction ~= nil then a1.resale_restriction else nil
    v1.lowest_available_resale_product_id = if a1 == nil then
        nil
    else
        if a1.lowest_available_resale_product_id ~= nil then
            a1.lowest_available_resale_product_id
        else
            nil
    v1.lowest_available_resale_item_instance_id = if a1 == nil then
        nil
    else
        if a1.lowest_available_resale_item_instance_id ~= nil then
            a1.lowest_available_resale_item_instance_id
        else
            nil
    v1.experiences = if a1 == nil then
        {}
    else
        if a1.experiences ~= nil then a1.experiences else {}

    return (setmetatable(v1, u44))
end

function u44:encode() -- Line: 495; upvalues: proto (val)
    local v1, v2, v3, v4
    local v5 = buffer.create(0)
    local v6 = 0

    if self.id ~= nil and self.id ~= "" then
        v1, v2 = proto.writeTag(v5, v6, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.id)
        v5 = v1
        v6 = v2
    end

    if self.collectible_product_id ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.collectible_product_id)
        v5 = v1
        v6 = v2
    end

    if self.name ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.name)
        v5 = v1
        v6 = v2
    end

    if self.description ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.description)
        v5 = v1
        v6 = v2
    end

    if self.creator ~= nil then
        local v7
        v1 = self.creator:encode()
        v2, v7 = proto.writeTag(v5, v6, 5, proto.wireTypes.lengthDelimited)
        v2, v7 = proto.writeBuffer(v2, v7, v1, buffer.len(v1))
        v5 = v2
        v6 = v7
    end

    if self.price ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 6, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.price)
        v5 = v1
        v6 = v2
    end

    if self.lowest_price ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 7, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.lowest_price)
        v5 = v1
        v6 = v2
    end

    if self.units_available_for_consumption ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 8, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.units_available_for_consumption)
        v5 = v1
        v6 = v2
    end

    if self.offsale_deadline ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 9, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.offsale_deadline)
        v5 = v1
        v6 = v2
    end

    if self.asset_stock ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 10, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.asset_stock)
        v5 = v1
        v6 = v2
    end

    if self.has_resellers ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 11, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.has_resellers then 0 else 1)
        v5 = v1
        v6 = v2
    end

    if self.universe_ids ~= nil and #self.universe_ids > 0 then
        for i, j in self.universe_ids do
            v3, v4 = proto.writeTag(v5, v6, 12, proto.wireTypes.lengthDelimited)
            v3, v4 = proto.writeString(v3, v4, j)
            v5 = v3
            v6 = v4
        end
    end

    if self.sale_location_type ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 13, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.sale_location_type)
        v5 = v1
        v6 = v2
    end

    if self.quantity_limit_per_user ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 14, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.quantity_limit_per_user)
        v5 = v1
        v6 = v2
    end

    if self.resale_restriction ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 15, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.resale_restriction)
        v5 = v1
        v6 = v2
    end

    if self.lowest_available_resale_product_id ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 16, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.lowest_available_resale_product_id)
        v5 = v1
        v6 = v2
    end

    if self.lowest_available_resale_item_instance_id ~= nil then
        v1, v2 = proto.writeTag(v5, v6, 17, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.lowest_available_resale_item_instance_id)
        v5 = v1
        v6 = v2
    end

    if self.experiences ~= nil and #self.experiences > 0 then
        local v8

        for k, n in self.experiences do
            v3 = n:encode()
            v4, v8 = proto.writeTag(v5, v6, 18, proto.wireTypes.lengthDelimited)
            v4, v8 = proto.writeBuffer(v4, v8, v3, buffer.len(v3))
            v5 = v4
            v6 = v8
        end
    end

    v1 = buffer.create(v6)
    buffer.copy(v1, 0, v5, 0, v6)

    return v1
end

function u44.decode(a1) -- Line: 600; upvalues: u44 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u44.new()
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
                v6.collectible_product_id = buffer.tostring(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.name = buffer.tostring(v4)
            elseif v1 == 4 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.description = buffer.tostring(v4)
            elseif v1 == 5 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.creator = u19.CollectibleItemCreator.decode(v4)
            elseif v1 == 9 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.offsale_deadline = buffer.tostring(v4)
            elseif v1 == 12 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.universe_ids, (buffer.tostring(v4)))
            elseif v1 == 13 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.sale_location_type = buffer.tostring(v4)
            elseif v1 == 16 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.lowest_available_resale_product_id = buffer.tostring(v4)
            elseif v1 == 17 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.lowest_available_resale_item_instance_id = buffer.tostring(v4)
            elseif v1 ~= 18 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.experiences, (u19.CollectibleItemExperience.decode(v4)))
            end
        elseif v1 == 6 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.price = v4
        elseif v1 == 7 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.lowest_price = v4
        elseif v1 == 8 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.units_available_for_consumption = v4
        elseif v1 == 10 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.asset_stock = v4
        elseif v1 == 11 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.has_resellers = v4
        elseif v1 == 14 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.quantity_limit_per_user = v4
        elseif v1 ~= 15 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.resale_restriction = v4
        end
    end

    return v6
end

function u44:jsonEncode() -- Line: 728
    local v1
    local v2 = {}

    if self.id ~= nil and self.id ~= "" then
        v2.id = self.id
    end

    if self.collectible_product_id ~= nil then
        v2.collectibleProductId = self.collectible_product_id
    end

    if self.name ~= nil then
        v2.name = self.name
    end

    if self.description ~= nil then
        v2.description = self.description
    end

    if self.creator ~= nil then
        v2.creator = self.creator:jsonEncode()
    end

    if self.price ~= nil then
        v2.price = self.price
    end

    if self.lowest_price ~= nil then
        v2.lowestPrice = self.lowest_price
    end

    if self.units_available_for_consumption ~= nil then
        v2.unitsAvailableForConsumption = self.units_available_for_consumption
    end

    if self.offsale_deadline ~= nil then
        v2.offsaleDeadline = self.offsale_deadline
    end

    if self.asset_stock ~= nil then
        v2.assetStock = self.asset_stock
    end

    if self.has_resellers ~= nil then
        v2.hasResellers = self.has_resellers
    end

    if self.universe_ids ~= nil then
        v1 = #self.universe_ids

        if v1 > 0 then
            v1 = {}

            for i, j in self.universe_ids do
                table.insert(v1, j)
            end

            v2.universeIds = v1
        end
    end

    if self.sale_location_type ~= nil then
        v2.saleLocationType = self.sale_location_type
    end

    if self.quantity_limit_per_user ~= nil then
        v2.quantityLimitPerUser = self.quantity_limit_per_user
    end

    if self.resale_restriction ~= nil then
        v2.resaleRestriction = self.resale_restriction
    end

    if self.lowest_available_resale_product_id ~= nil then
        v2.lowestAvailableResaleProductId = self.lowest_available_resale_product_id
    end

    if self.lowest_available_resale_item_instance_id ~= nil then
        v2.lowestAvailableResaleItemInstanceId = self.lowest_available_resale_item_instance_id
    end

    if self.experiences ~= nil then
        v1 = #self.experiences

        if v1 > 0 then
            v1 = {}

            for k, n in self.experiences do
                table.insert(v1, (n:jsonEncode()))
            end

            v2.experiences = v1
        end
    end

    return v2
end

function u44.jsonDecode(a1) -- Line: 814; upvalues: u44 (val), u19 (val); types: a1: table
    local v1
    local v2 = u44.new()

    if a1.id ~= nil then
        v2.id = a1.id
    end

    if a1.collectible_product_id ~= nil then
        v2.collectible_product_id = a1.collectible_product_id
    end

    if a1.collectibleProductId ~= nil then
        v2.collectible_product_id = a1.collectibleProductId
    end

    if a1.name ~= nil then
        v2.name = a1.name
    end

    if a1.description ~= nil then
        v2.description = a1.description
    end

    if a1.creator ~= nil then
        v2.creator = u19.CollectibleItemCreator.jsonDecode(a1.creator)
    end

    if a1.price ~= nil then
        v2.price = a1.price
    end

    if a1.lowest_price ~= nil then
        v2.lowest_price = a1.lowest_price
    end

    if a1.lowestPrice ~= nil then
        v2.lowest_price = a1.lowestPrice
    end

    if a1.units_available_for_consumption ~= nil then
        v2.units_available_for_consumption = a1.units_available_for_consumption
    end

    if a1.unitsAvailableForConsumption ~= nil then
        v2.units_available_for_consumption = a1.unitsAvailableForConsumption
    end

    if a1.offsale_deadline ~= nil then
        v2.offsale_deadline = a1.offsale_deadline
    end

    if a1.offsaleDeadline ~= nil then
        v2.offsale_deadline = a1.offsaleDeadline
    end

    if a1.asset_stock ~= nil then
        v2.asset_stock = a1.asset_stock
    end

    if a1.assetStock ~= nil then
        v2.asset_stock = a1.assetStock
    end

    if a1.has_resellers ~= nil then
        v2.has_resellers = a1.has_resellers
    end

    if a1.hasResellers ~= nil then
        v2.has_resellers = a1.hasResellers
    end

    if a1.universe_ids ~= nil then
        v1 = {}

        for i, j in a1.universe_ids do
            table.insert(v1, j)
        end

        v2.universe_ids = v1
    end

    if a1.universeIds ~= nil then
        v1 = {}

        for k, n in a1.universeIds do
            table.insert(v1, n)
        end

        v2.universe_ids = v1
    end

    if a1.sale_location_type ~= nil then
        v2.sale_location_type = a1.sale_location_type
    end

    if a1.saleLocationType ~= nil then
        v2.sale_location_type = a1.saleLocationType
    end

    if a1.quantity_limit_per_user ~= nil then
        v2.quantity_limit_per_user = a1.quantity_limit_per_user
    end

    if a1.quantityLimitPerUser ~= nil then
        v2.quantity_limit_per_user = a1.quantityLimitPerUser
    end

    if a1.resale_restriction ~= nil then
        v2.resale_restriction = a1.resale_restriction
    end

    if a1.resaleRestriction ~= nil then
        v2.resale_restriction = a1.resaleRestriction
    end

    if a1.lowest_available_resale_product_id ~= nil then
        v2.lowest_available_resale_product_id = a1.lowest_available_resale_product_id
    end

    if a1.lowestAvailableResaleProductId ~= nil then
        v2.lowest_available_resale_product_id = a1.lowestAvailableResaleProductId
    end

    if a1.lowest_available_resale_item_instance_id ~= nil then
        v2.lowest_available_resale_item_instance_id = a1.lowest_available_resale_item_instance_id
    end

    if a1.lowestAvailableResaleItemInstanceId ~= nil then
        v2.lowest_available_resale_item_instance_id = a1.lowestAvailableResaleItemInstanceId
    end

    if a1.experiences ~= nil then
        v1 = {}

        for m, i5 in a1.experiences do
            table.insert(v1, (u19.CollectibleItemExperience.jsonDecode(i5)))
        end

        v2.experiences = v1
    end

    return v2
end

u44.descriptor = {name = "CollectibleItemData", fullName = "roblox.apppageplatform.shared.v1beta1.CollectibleItemData"}
u19.CollectibleItemData = u44

typeRegistry.default:register(u19.CollectibleItemData)

return {
    CollectibleItemCreator = u19.CollectibleItemCreator,
    CollectibleItemExperience = u19.CollectibleItemExperience,
    CollectibleItemData = u19.CollectibleItemData,
}