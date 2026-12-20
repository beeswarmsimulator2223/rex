-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.marketplace_bundle_data
-- Decompile time: 28.09 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}

require(script.Parent.custom_options)

local marketplace_catalog_item_common = require(script.Parent.marketplace_catalog_item_common)
local u30 = {}
u30.__index = u30

function u30.new(a1) -- Line: 118; upvalues: u30 (val); types: a1: table?
    local v1 = {id = if a1 == nil then "" else if a1.id ~= nil then a1.id else ""}
    v1.name = if a1 == nil then "" else if a1.name ~= nil then a1.name else ""
    v1.creator_name = if a1 == nil then
        ""
    else
        if a1.creator_name ~= nil then a1.creator_name else ""
    v1.creator_has_verified_badge = if a1 == nil then
        false
    else
        if a1.creator_has_verified_badge ~= nil then a1.creator_has_verified_badge else false
    v1.bundle_type = if a1 == nil then
        ""
    else
        if a1.bundle_type ~= nil then a1.bundle_type else ""
    v1.price = if a1 == nil then 0 else if a1.price ~= nil then a1.price else 0
    v1.description = if a1 == nil then
        nil
    else
        if a1.description ~= nil then a1.description else nil
    v1.creator_id = if a1 == nil then nil else if a1.creator_id ~= nil then a1.creator_id else nil
    v1.creator_type = if a1 == nil then
        nil
    else
        if a1.creator_type ~= nil then a1.creator_type else nil
    v1.creating_universe_id = if a1 == nil then
        nil
    else
        if a1.creating_universe_id ~= nil then a1.creating_universe_id else nil
    v1.taxonomy = if a1 == nil then {} else if a1.taxonomy ~= nil then a1.taxonomy else {}
    v1.render_properties = if a1 == nil then
        {}
    else
        if a1.render_properties ~= nil then a1.render_properties else {}
    v1.item_restrictions = if a1 == nil then
        {}
    else
        if a1.item_restrictions ~= nil then a1.item_restrictions else {}
    v1.is_high_definition = if a1 == nil then
        nil
    else
        if a1.is_high_definition ~= nil then a1.is_high_definition else nil
    v1.is_pbr = if a1 == nil then nil else if a1.is_pbr ~= nil then a1.is_pbr else nil
    v1.has_resellers = if a1 == nil then
        nil
    else
        if a1.has_resellers ~= nil then a1.has_resellers else nil
    v1.lowest_price = if a1 == nil then
        nil
    else
        if a1.lowest_price ~= nil then a1.lowest_price else nil
    v1.lowest_resale_price = if a1 == nil then
        nil
    else
        if a1.lowest_resale_price ~= nil then a1.lowest_resale_price else nil
    v1.total_quantity = if a1 == nil then
        nil
    else
        if a1.total_quantity ~= nil then a1.total_quantity else nil
    v1.units_available_for_consumption = if a1 == nil then
        nil
    else
        if a1.units_available_for_consumption ~= nil then a1.units_available_for_consumption else nil
    v1.favorite_count = if a1 == nil then
        nil
    else
        if a1.favorite_count ~= nil then a1.favorite_count else nil
    v1.timed_options = if a1 == nil then
        {}
    else
        if a1.timed_options ~= nil then a1.timed_options else {}
    v1.collectible_item_id = if a1 == nil then
        nil
    else
        if a1.collectible_item_id ~= nil then a1.collectible_item_id else nil
    v1.is_off_sale = if a1 == nil then
        nil
    else
        if a1.is_off_sale ~= nil then a1.is_off_sale else nil
    v1.sale_location_type = if a1 == nil then
        nil
    else
        if a1.sale_location_type ~= nil then a1.sale_location_type else nil
    v1.item_status = if a1 == nil then
        {}
    else
        if a1.item_status ~= nil then a1.item_status else {}
    v1.price_status = if a1 == nil then
        nil
    else
        if a1.price_status ~= nil then a1.price_status else nil
    v1.product_id = if a1 == nil then nil else if a1.product_id ~= nil then a1.product_id else nil
    v1.owned = if a1 == nil then nil else if a1.owned ~= nil then a1.owned else nil
    v1.is_purchasable = if a1 == nil then
        nil
    else
        if a1.is_purchasable ~= nil then a1.is_purchasable else nil
    v1.variant_attributes = if a1 == nil then
        {}
    else
        if a1.variant_attributes ~= nil then a1.variant_attributes else {}
    v1.genres = if a1 == nil then {} else if a1.genres ~= nil then a1.genres else {}
    v1.bundled_items = if a1 == nil then
        {}
    else
        if a1.bundled_items ~= nil then a1.bundled_items else {}
    v1.is_recolorable = if a1 == nil then
        nil
    else
        if a1.is_recolorable ~= nil then a1.is_recolorable else nil
    v1.licensing = if a1 == nil then nil else if a1.licensing ~= nil then a1.licensing else nil
    v1.original_price = if a1 == nil then
        nil
    else
        if a1.original_price ~= nil then a1.original_price else nil

    return (setmetatable(v1, u30))
end

function u30:encode() -- Line: 169; upvalues: proto (val)
    local v1, v2, v3, v4, v5
    local v6 = buffer.create(0)
    local v7 = 0

    if self.id ~= nil and self.id ~= "" then
        v2, v3 = proto.writeTag(v6, v7, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeString(v2, v3, self.id)
        v6 = v2
        v7 = v3
    end

    if self.name ~= nil and self.name ~= "" then
        v2, v3 = proto.writeTag(v6, v7, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeString(v2, v3, self.name)
        v6 = v2
        v7 = v3
    end

    if self.creator_name ~= nil and self.creator_name ~= "" then
        v2, v3 = proto.writeTag(v6, v7, 3, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeString(v2, v3, self.creator_name)
        v6 = v2
        v7 = v3
    end

    if self.creator_has_verified_badge then
        v2, v3 = proto.writeTag(v6, v7, 4, proto.wireTypes.varint)
        v2, v3 = proto.writeVarInt(v2, v3, if not self.creator_has_verified_badge then 0 else 1)
        v6 = v2
        v7 = v3
    end

    if self.bundle_type ~= nil and self.bundle_type ~= "" then
        v2, v3 = proto.writeTag(v6, v7, 5, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeString(v2, v3, self.bundle_type)
        v6 = v2
        v7 = v3
    end

    if self.price ~= nil and self.price ~= 0 then
        v2, v3 = proto.writeTag(v6, v7, 6, proto.wireTypes.varint)
        v2, v3 = proto.writeVarInt(v2, v3, self.price)
        v6 = v2
        v7 = v3
    end

    if self.description ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 7, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeString(v2, v3, self.description)
        v6 = v2
        v7 = v3
    end

    if self.creator_id ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 8, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeString(v2, v3, self.creator_id)
        v6 = v2
        v7 = v3
    end

    if self.creator_type ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 9, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeString(v2, v3, self.creator_type)
        v6 = v2
        v7 = v3
    end

    if self.creating_universe_id ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 10, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeString(v2, v3, self.creating_universe_id)
        v6 = v2
        v7 = v3
    end

    if self.taxonomy ~= nil and #self.taxonomy > 0 then
        for i, j in self.taxonomy do
            v4 = j:encode()
            v5, v1 = proto.writeTag(v6, v7, 11, proto.wireTypes.lengthDelimited)
            v5, v1 = proto.writeBuffer(v5, v1, v4, buffer.len(v4))
            v6 = v5
            v7 = v1
        end
    end

    if self.render_properties ~= nil and #self.render_properties > 0 then
        for k, n in self.render_properties do
            v4, v5 = proto.writeTag(v6, v7, 12, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeString(v4, v5, n)
            v6 = v4
            v7 = v5
        end
    end

    if self.item_restrictions ~= nil and #self.item_restrictions > 0 then
        for m, i5 in self.item_restrictions do
            v4, v5 = proto.writeTag(v6, v7, 13, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeString(v4, v5, i5)
            v6 = v4
            v7 = v5
        end
    end

    if self.is_high_definition ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 14, proto.wireTypes.varint)
        v2, v3 = proto.writeVarInt(v2, v3, if not self.is_high_definition then 0 else 1)
        v6 = v2
        v7 = v3
    end

    if self.is_pbr ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 15, proto.wireTypes.varint)
        v2, v3 = proto.writeVarInt(v2, v3, if not self.is_pbr then 0 else 1)
        v6 = v2
        v7 = v3
    end

    if self.has_resellers ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 16, proto.wireTypes.varint)
        v2, v3 = proto.writeVarInt(v2, v3, if not self.has_resellers then 0 else 1)
        v6 = v2
        v7 = v3
    end

    if self.lowest_price ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 17, proto.wireTypes.varint)
        v2, v3 = proto.writeVarInt(v2, v3, self.lowest_price)
        v6 = v2
        v7 = v3
    end

    if self.lowest_resale_price ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 18, proto.wireTypes.varint)
        v2, v3 = proto.writeVarInt(v2, v3, self.lowest_resale_price)
        v6 = v2
        v7 = v3
    end

    if self.total_quantity ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 19, proto.wireTypes.varint)
        v2, v3 = proto.writeVarInt(v2, v3, self.total_quantity)
        v6 = v2
        v7 = v3
    end

    if self.units_available_for_consumption ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 20, proto.wireTypes.varint)
        v2, v3 = proto.writeVarInt(v2, v3, self.units_available_for_consumption)
        v6 = v2
        v7 = v3
    end

    if self.favorite_count ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 21, proto.wireTypes.varint)
        v2, v3 = proto.writeVarInt(v2, v3, self.favorite_count)
        v6 = v2
        v7 = v3
    end

    if self.timed_options ~= nil and #self.timed_options > 0 then
        for i6, i7 in self.timed_options do
            v4 = i7:encode()
            v5, v1 = proto.writeTag(v6, v7, 22, proto.wireTypes.lengthDelimited)
            v5, v1 = proto.writeBuffer(v5, v1, v4, buffer.len(v4))
            v6 = v5
            v7 = v1
        end
    end

    if self.collectible_item_id ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 23, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeString(v2, v3, self.collectible_item_id)
        v6 = v2
        v7 = v3
    end

    if self.is_off_sale ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 24, proto.wireTypes.varint)
        v2, v3 = proto.writeVarInt(v2, v3, if not self.is_off_sale then 0 else 1)
        v6 = v2
        v7 = v3
    end

    if self.sale_location_type ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 25, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeString(v2, v3, self.sale_location_type)
        v6 = v2
        v7 = v3
    end

    if self.item_status ~= nil and #self.item_status > 0 then
        for i8, i9 in self.item_status do
            v4, v5 = proto.writeTag(v6, v7, 26, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeString(v4, v5, i9)
            v6 = v4
            v7 = v5
        end
    end

    if self.price_status ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 27, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeString(v2, v3, self.price_status)
        v6 = v2
        v7 = v3
    end

    if self.product_id ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 28, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeString(v2, v3, self.product_id)
        v6 = v2
        v7 = v3
    end

    if self.owned ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 29, proto.wireTypes.varint)
        v2, v3 = proto.writeVarInt(v2, v3, if not self.owned then 0 else 1)
        v6 = v2
        v7 = v3
    end

    if self.is_purchasable ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 30, proto.wireTypes.varint)
        v2, v3 = proto.writeVarInt(v2, v3, if not self.is_purchasable then 0 else 1)
        v6 = v2
        v7 = v3
    end

    if self.variant_attributes ~= nil and #self.variant_attributes > 0 then
        for i10, i11 in self.variant_attributes do
            v4 = i11:encode()
            v5, v1 = proto.writeTag(v6, v7, 31, proto.wireTypes.lengthDelimited)
            v5, v1 = proto.writeBuffer(v5, v1, v4, buffer.len(v4))
            v6 = v5
            v7 = v1
        end
    end

    if self.genres ~= nil and #self.genres > 0 then
        for i12, i13 in self.genres do
            v4, v5 = proto.writeTag(v6, v7, 32, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeString(v4, v5, i13)
            v6 = v4
            v7 = v5
        end
    end

    if self.bundled_items ~= nil and #self.bundled_items > 0 then
        for i14, i15 in self.bundled_items do
            v4 = i15:encode()
            v5, v1 = proto.writeTag(v6, v7, 33, proto.wireTypes.lengthDelimited)
            v5, v1 = proto.writeBuffer(v5, v1, v4, buffer.len(v4))
            v6 = v5
            v7 = v1
        end
    end

    if self.is_recolorable ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 34, proto.wireTypes.varint)
        v2, v3 = proto.writeVarInt(v2, v3, if not self.is_recolorable then 0 else 1)
        v6 = v2
        v7 = v3
    end

    if self.licensing ~= nil then
        local v8
        v2 = self.licensing:encode()
        v3, v8 = proto.writeTag(v6, v7, 35, proto.wireTypes.lengthDelimited)
        v3, v8 = proto.writeBuffer(v3, v8, v2, buffer.len(v2))
        v6 = v3
        v7 = v8
    end

    if self.original_price ~= nil then
        v2, v3 = proto.writeTag(v6, v7, 36, proto.wireTypes.varint)
        v2, v3 = proto.writeVarInt(v2, v3, self.original_price)
        v6 = v2
        v7 = v3
    end

    v2 = buffer.create(v7)
    buffer.copy(v2, 0, v6, 0, v7)

    return v2
end

function u30.decode(a1)
    -- Line: 379
    -- upvalues: u30 (val), proto (val), marketplace_catalog_item_common (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u30.new()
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
                v6.creator_name = buffer.tostring(v4)
            elseif v1 == 5 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.bundle_type = buffer.tostring(v4)
            elseif v1 == 7 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.description = buffer.tostring(v4)
            elseif v1 == 8 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.creator_id = buffer.tostring(v4)
            elseif v1 == 9 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.creator_type = buffer.tostring(v4)
            elseif v1 == 10 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.creating_universe_id = buffer.tostring(v4)
            elseif v1 == 11 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.taxonomy, (marketplace_catalog_item_common.MarketplaceCatalogTaxonomyNode.decode(v4)))
            elseif v1 == 12 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.render_properties, (buffer.tostring(v4)))
            elseif v1 == 13 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.item_restrictions, (buffer.tostring(v4)))
            elseif v1 == 22 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.timed_options, (marketplace_catalog_item_common.MarketplaceCatalogTimedOption.decode(v4)))
            elseif v1 == 23 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.collectible_item_id = buffer.tostring(v4)
            elseif v1 == 25 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.sale_location_type = buffer.tostring(v4)
            elseif v1 == 26 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.item_status, (buffer.tostring(v4)))
            elseif v1 == 27 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.price_status = buffer.tostring(v4)
            elseif v1 == 28 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.product_id = buffer.tostring(v4)
            elseif v1 == 31 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.variant_attributes, (marketplace_catalog_item_common.MarketplaceCatalogVariantAttribute.decode(v4)))
            elseif v1 == 32 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.genres, (buffer.tostring(v4)))
            elseif v1 == 33 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.bundled_items, (marketplace_catalog_item_common.MarketplaceCatalogBundledItem.decode(v4)))
            elseif v1 ~= 35 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.licensing = marketplace_catalog_item_common.MarketplaceCatalogItemLicensing.decode(v4)
            end
        elseif v1 == 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.creator_has_verified_badge = v4
        elseif v1 == 6 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.price = v4
        elseif v1 == 14 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_high_definition = v4
        elseif v1 == 15 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_pbr = v4
        elseif v1 == 16 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.has_resellers = v4
        elseif v1 == 17 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.lowest_price = v4
        elseif v1 == 18 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.lowest_resale_price = v4
        elseif v1 == 19 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.total_quantity = v4
        elseif v1 == 20 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.units_available_for_consumption = v4
        elseif v1 == 21 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.favorite_count = v4
        elseif v1 == 24 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_off_sale = v4
        elseif v1 == 29 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.owned = v4
        elseif v1 == 30 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_purchasable = v4
        elseif v1 == 34 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_recolorable = v4
        elseif v1 ~= 36 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.original_price = v4
        end
    end

    return v6
end

function u30:jsonEncode() -- Line: 620
    local v1
    local v2 = {}

    if self.id ~= nil and self.id ~= "" then
        v2.id = self.id
    end

    if self.name ~= nil and self.name ~= "" then
        v2.name = self.name
    end

    if self.creator_name ~= nil and self.creator_name ~= "" then
        v2.creatorName = self.creator_name
    end

    if self.creator_has_verified_badge then
        v2.creatorHasVerifiedBadge = self.creator_has_verified_badge
    end

    if self.bundle_type ~= nil and self.bundle_type ~= "" then
        v2.bundleType = self.bundle_type
    end

    if self.price ~= nil and self.price ~= 0 then
        v2.price = self.price
    end

    if self.description ~= nil then
        v2.description = self.description
    end

    if self.creator_id ~= nil then
        v2.creatorId = self.creator_id
    end

    if self.creator_type ~= nil then
        v2.creatorType = self.creator_type
    end

    if self.creating_universe_id ~= nil then
        v2.creatingUniverseId = self.creating_universe_id
    end

    if self.taxonomy ~= nil then
        v1 = #self.taxonomy

        if v1 > 0 then
            v1 = {}

            for i, j in self.taxonomy do
                table.insert(v1, (j:jsonEncode()))
            end

            v2.taxonomy = v1
        end
    end

    if self.render_properties ~= nil then
        v1 = #self.render_properties

        if v1 > 0 then
            v1 = {}

            for k, n in self.render_properties do
                table.insert(v1, n)
            end

            v2.renderProperties = v1
        end
    end

    if self.item_restrictions ~= nil then
        v1 = #self.item_restrictions

        if v1 > 0 then
            v1 = {}

            for m, i5 in self.item_restrictions do
                table.insert(v1, i5)
            end

            v2.itemRestrictions = v1
        end
    end

    if self.is_high_definition ~= nil then
        v2.isHighDefinition = self.is_high_definition
    end

    if self.is_pbr ~= nil then
        v2.isPbr = self.is_pbr
    end

    if self.has_resellers ~= nil then
        v2.hasResellers = self.has_resellers
    end

    if self.lowest_price ~= nil then
        v2.lowestPrice = self.lowest_price
    end

    if self.lowest_resale_price ~= nil then
        v2.lowestResalePrice = self.lowest_resale_price
    end

    if self.total_quantity ~= nil then
        v2.totalQuantity = self.total_quantity
    end

    if self.units_available_for_consumption ~= nil then
        v2.unitsAvailableForConsumption = self.units_available_for_consumption
    end

    if self.favorite_count ~= nil then
        v2.favoriteCount = self.favorite_count
    end

    if self.timed_options ~= nil then
        v1 = #self.timed_options

        if v1 > 0 then
            v1 = {}

            for i6, i7 in self.timed_options do
                table.insert(v1, (i7:jsonEncode()))
            end

            v2.timedOptions = v1
        end
    end

    if self.collectible_item_id ~= nil then
        v2.collectibleItemId = self.collectible_item_id
    end

    if self.is_off_sale ~= nil then
        v2.isOffSale = self.is_off_sale
    end

    if self.sale_location_type ~= nil then
        v2.saleLocationType = self.sale_location_type
    end

    if self.item_status ~= nil then
        v1 = #self.item_status

        if v1 > 0 then
            v1 = {}

            for i8, i9 in self.item_status do
                table.insert(v1, i9)
            end

            v2.itemStatus = v1
        end
    end

    if self.price_status ~= nil then
        v2.priceStatus = self.price_status
    end

    if self.product_id ~= nil then
        v2.productId = self.product_id
    end

    if self.owned ~= nil then
        v2.owned = self.owned
    end

    if self.is_purchasable ~= nil then
        v2.isPurchasable = self.is_purchasable
    end

    if self.variant_attributes ~= nil then
        v1 = #self.variant_attributes

        if v1 > 0 then
            v1 = {}

            for i10, i11 in self.variant_attributes do
                table.insert(v1, (i11:jsonEncode()))
            end

            v2.variantAttributes = v1
        end
    end

    if self.genres ~= nil then
        v1 = #self.genres

        if v1 > 0 then
            v1 = {}

            for i12, i13 in self.genres do
                table.insert(v1, i13)
            end

            v2.genres = v1
        end
    end

    if self.bundled_items ~= nil then
        v1 = #self.bundled_items

        if v1 > 0 then
            v1 = {}

            for i14, i15 in self.bundled_items do
                table.insert(v1, (i15:jsonEncode()))
            end

            v2.bundledItems = v1
        end
    end

    if self.is_recolorable ~= nil then
        v2.isRecolorable = self.is_recolorable
    end

    if self.licensing ~= nil then
        v2.licensing = self.licensing:jsonEncode()
    end

    if self.original_price ~= nil then
        v2.originalPrice = self.original_price
    end

    return v2
end

function u30.jsonDecode(a1)
    -- Line: 802
    -- upvalues: u30 (val), marketplace_catalog_item_common (val)
    -- types: a1: table
    local v1
    local v2 = u30.new()

    if a1.id ~= nil then
        v2.id = a1.id
    end

    if a1.name ~= nil then
        v2.name = a1.name
    end

    if a1.creator_name ~= nil then
        v2.creator_name = a1.creator_name
    end

    if a1.creatorName ~= nil then
        v2.creator_name = a1.creatorName
    end

    if a1.creator_has_verified_badge ~= nil then
        v2.creator_has_verified_badge = a1.creator_has_verified_badge
    end

    if a1.creatorHasVerifiedBadge ~= nil then
        v2.creator_has_verified_badge = a1.creatorHasVerifiedBadge
    end

    if a1.bundle_type ~= nil then
        v2.bundle_type = a1.bundle_type
    end

    if a1.bundleType ~= nil then
        v2.bundle_type = a1.bundleType
    end

    if a1.price ~= nil then
        v2.price = a1.price
    end

    if a1.description ~= nil then
        v2.description = a1.description
    end

    if a1.creator_id ~= nil then
        v2.creator_id = a1.creator_id
    end

    if a1.creatorId ~= nil then
        v2.creator_id = a1.creatorId
    end

    if a1.creator_type ~= nil then
        v2.creator_type = a1.creator_type
    end

    if a1.creatorType ~= nil then
        v2.creator_type = a1.creatorType
    end

    if a1.creating_universe_id ~= nil then
        v2.creating_universe_id = a1.creating_universe_id
    end

    if a1.creatingUniverseId ~= nil then
        v2.creating_universe_id = a1.creatingUniverseId
    end

    if a1.taxonomy ~= nil then
        v1 = {}

        for i, j in a1.taxonomy do
            table.insert(v1, (marketplace_catalog_item_common.MarketplaceCatalogTaxonomyNode.jsonDecode(j)))
        end

        v2.taxonomy = v1
    end

    if a1.render_properties ~= nil then
        v1 = {}

        for k, n in a1.render_properties do
            table.insert(v1, n)
        end

        v2.render_properties = v1
    end

    if a1.renderProperties ~= nil then
        v1 = {}

        for m, i5 in a1.renderProperties do
            table.insert(v1, i5)
        end

        v2.render_properties = v1
    end

    if a1.item_restrictions ~= nil then
        v1 = {}

        for i6, i7 in a1.item_restrictions do
            table.insert(v1, i7)
        end

        v2.item_restrictions = v1
    end

    if a1.itemRestrictions ~= nil then
        v1 = {}

        for i8, i9 in a1.itemRestrictions do
            table.insert(v1, i9)
        end

        v2.item_restrictions = v1
    end

    if a1.is_high_definition ~= nil then
        v2.is_high_definition = a1.is_high_definition
    end

    if a1.isHighDefinition ~= nil then
        v2.is_high_definition = a1.isHighDefinition
    end

    if a1.is_pbr ~= nil then
        v2.is_pbr = a1.is_pbr
    end

    if a1.isPbr ~= nil then
        v2.is_pbr = a1.isPbr
    end

    if a1.has_resellers ~= nil then
        v2.has_resellers = a1.has_resellers
    end

    if a1.hasResellers ~= nil then
        v2.has_resellers = a1.hasResellers
    end

    if a1.lowest_price ~= nil then
        v2.lowest_price = a1.lowest_price
    end

    if a1.lowestPrice ~= nil then
        v2.lowest_price = a1.lowestPrice
    end

    if a1.lowest_resale_price ~= nil then
        v2.lowest_resale_price = a1.lowest_resale_price
    end

    if a1.lowestResalePrice ~= nil then
        v2.lowest_resale_price = a1.lowestResalePrice
    end

    if a1.total_quantity ~= nil then
        v2.total_quantity = a1.total_quantity
    end

    if a1.totalQuantity ~= nil then
        v2.total_quantity = a1.totalQuantity
    end

    if a1.units_available_for_consumption ~= nil then
        v2.units_available_for_consumption = a1.units_available_for_consumption
    end

    if a1.unitsAvailableForConsumption ~= nil then
        v2.units_available_for_consumption = a1.unitsAvailableForConsumption
    end

    if a1.favorite_count ~= nil then
        v2.favorite_count = a1.favorite_count
    end

    if a1.favoriteCount ~= nil then
        v2.favorite_count = a1.favoriteCount
    end

    if a1.timed_options ~= nil then
        v1 = {}

        for i10, i11 in a1.timed_options do
            table.insert(v1, (marketplace_catalog_item_common.MarketplaceCatalogTimedOption.jsonDecode(i11)))
        end

        v2.timed_options = v1
    end

    if a1.timedOptions ~= nil then
        v1 = {}

        for i12, i13 in a1.timedOptions do
            table.insert(v1, (marketplace_catalog_item_common.MarketplaceCatalogTimedOption.jsonDecode(i13)))
        end

        v2.timed_options = v1
    end

    if a1.collectible_item_id ~= nil then
        v2.collectible_item_id = a1.collectible_item_id
    end

    if a1.collectibleItemId ~= nil then
        v2.collectible_item_id = a1.collectibleItemId
    end

    if a1.is_off_sale ~= nil then
        v2.is_off_sale = a1.is_off_sale
    end

    if a1.isOffSale ~= nil then
        v2.is_off_sale = a1.isOffSale
    end

    if a1.sale_location_type ~= nil then
        v2.sale_location_type = a1.sale_location_type
    end

    if a1.saleLocationType ~= nil then
        v2.sale_location_type = a1.saleLocationType
    end

    if a1.item_status ~= nil then
        v1 = {}

        for i14, i15 in a1.item_status do
            table.insert(v1, i15)
        end

        v2.item_status = v1
    end

    if a1.itemStatus ~= nil then
        v1 = {}

        for i16, i17 in a1.itemStatus do
            table.insert(v1, i17)
        end

        v2.item_status = v1
    end

    if a1.price_status ~= nil then
        v2.price_status = a1.price_status
    end

    if a1.priceStatus ~= nil then
        v2.price_status = a1.priceStatus
    end

    if a1.product_id ~= nil then
        v2.product_id = a1.product_id
    end

    if a1.productId ~= nil then
        v2.product_id = a1.productId
    end

    if a1.owned ~= nil then
        v2.owned = a1.owned
    end

    if a1.is_purchasable ~= nil then
        v2.is_purchasable = a1.is_purchasable
    end

    if a1.isPurchasable ~= nil then
        v2.is_purchasable = a1.isPurchasable
    end

    if a1.variant_attributes ~= nil then
        v1 = {}

        for i18, i19 in a1.variant_attributes do
            table.insert(v1, (marketplace_catalog_item_common.MarketplaceCatalogVariantAttribute.jsonDecode(i19)))
        end

        v2.variant_attributes = v1
    end

    if a1.variantAttributes ~= nil then
        v1 = {}

        for i20, i21 in a1.variantAttributes do
            table.insert(v1, (marketplace_catalog_item_common.MarketplaceCatalogVariantAttribute.jsonDecode(i21)))
        end

        v2.variant_attributes = v1
    end

    if a1.genres ~= nil then
        v1 = {}

        for i22, i23 in a1.genres do
            table.insert(v1, i23)
        end

        v2.genres = v1
    end

    if a1.bundled_items ~= nil then
        v1 = {}

        for i24, i25 in a1.bundled_items do
            table.insert(v1, (marketplace_catalog_item_common.MarketplaceCatalogBundledItem.jsonDecode(i25)))
        end

        v2.bundled_items = v1
    end

    if a1.bundledItems ~= nil then
        v1 = {}

        for i26, i27 in a1.bundledItems do
            table.insert(v1, (marketplace_catalog_item_common.MarketplaceCatalogBundledItem.jsonDecode(i27)))
        end

        v2.bundled_items = v1
    end

    if a1.is_recolorable ~= nil then
        v2.is_recolorable = a1.is_recolorable
    end

    if a1.isRecolorable ~= nil then
        v2.is_recolorable = a1.isRecolorable
    end

    if a1.licensing ~= nil then
        v2.licensing = marketplace_catalog_item_common.MarketplaceCatalogItemLicensing.jsonDecode(a1.licensing)
    end

    if a1.original_price ~= nil then
        v2.original_price = a1.original_price
    end

    if a1.originalPrice ~= nil then
        v2.original_price = a1.originalPrice
    end

    return v2
end

u30.descriptor = {
    name = "MarketplaceBundleData",
    fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceBundleData",
}
v1.MarketplaceBundleData = u30

typeRegistry.default:register(v1.MarketplaceBundleData)

return {MarketplaceBundleData = v1.MarketplaceBundleData}