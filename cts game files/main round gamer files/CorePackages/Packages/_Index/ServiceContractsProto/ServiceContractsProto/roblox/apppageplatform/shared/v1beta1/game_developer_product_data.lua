-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.game_developer_product_data
-- Decompile time: 8.25 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 60; upvalues: u20 (val); types: a1: table?
    local v1 = {id = if a1 == nil then "" else if a1.id ~= nil then a1.id else ""}
    v1.name = if a1 == nil then "" else if a1.name ~= nil then a1.name else ""
    v1.description = if a1 == nil then
        ""
    else
        if a1.description ~= nil then a1.description else ""
    v1.image_asset_id = if a1 == nil then
        0
    else
        if a1.image_asset_id ~= nil then a1.image_asset_id else 0
    v1.price_in_robux = if a1 == nil then
        0
    else
        if a1.price_in_robux ~= nil then a1.price_in_robux else 0
    v1.pending_receipt_count = if a1 == nil then
        0
    else
        if a1.pending_receipt_count ~= nil then a1.pending_receipt_count else 0
    v1.status_tooltip = if a1 == nil then
        ""
    else
        if a1.status_tooltip ~= nil then a1.status_tooltip else ""
    v1.base_price_in_robux = if a1 == nil then
        0
    else
        if a1.base_price_in_robux ~= nil then a1.base_price_in_robux else 0
    v1.is_discounted = if a1 == nil then
        false
    else
        if a1.is_discounted ~= nil then a1.is_discounted else false
    v1.is_purchasable = if a1 == nil then
        nil
    else
        if a1.is_purchasable ~= nil then a1.is_purchasable else nil

    return (setmetatable(v1, u20))
end

function u20.encode(a1) -- Line: 79; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.id ~= nil and a1.id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.id)
        v3 = v1
        v4 = v2
    end

    if a1.name ~= nil and a1.name ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.name)
        v3 = v1
        v4 = v2
    end

    if a1.description ~= nil and a1.description ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.description)
        v3 = v1
        v4 = v2
    end

    if a1.image_asset_id ~= nil and a1.image_asset_id ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.image_asset_id)
        v3 = v1
        v4 = v2
    end

    if a1.price_in_robux ~= nil and a1.price_in_robux ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.price_in_robux)
        v3 = v1
        v4 = v2
    end

    if a1.pending_receipt_count ~= nil and a1.pending_receipt_count ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 6, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.pending_receipt_count)
        v3 = v1
        v4 = v2
    end

    if a1.status_tooltip ~= nil and a1.status_tooltip ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 7, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.status_tooltip)
        v3 = v1
        v4 = v2
    end

    if a1.base_price_in_robux ~= nil and a1.base_price_in_robux ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 8, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.base_price_in_robux)
        v3 = v1
        v4 = v2
    end

    if a1.is_discounted then
        v1, v2 = proto.writeTag(v3, v4, 9, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.is_discounted then 0 else 1)
        v3 = v1
        v4 = v2
    end

    if a1.is_purchasable ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 10, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.is_purchasable then 0 else 1)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u20.decode(a1) -- Line: 138; upvalues: u20 (val), proto (val); types: a1: buffer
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
                v6.description = buffer.tostring(v4)
            elseif v1 ~= 7 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.status_tooltip = buffer.tostring(v4)
            end
        elseif v1 == 4 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.image_asset_id = v4
        elseif v1 == 5 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.price_in_robux = v4
        elseif v1 == 6 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.pending_receipt_count = v4
        elseif v1 == 8 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.base_price_in_robux = v4
        elseif v1 == 9 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_discounted = v4
        elseif v1 ~= 10 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_purchasable = v4
        end
    end

    return v6
end

function u20.jsonEncode(a1) -- Line: 226
    local v1 = {}

    if a1.id ~= nil and a1.id ~= "" then
        v1.id = a1.id
    end

    if a1.name ~= nil and a1.name ~= "" then
        v1.name = a1.name
    end

    if a1.description ~= nil and a1.description ~= "" then
        v1.description = a1.description
    end

    if a1.image_asset_id ~= nil and a1.image_asset_id ~= 0 then
        v1.imageAssetId = a1.image_asset_id
    end

    if a1.price_in_robux ~= nil and a1.price_in_robux ~= 0 then
        v1.priceInRobux = a1.price_in_robux
    end

    if a1.pending_receipt_count ~= nil and a1.pending_receipt_count ~= 0 then
        v1.pendingReceiptCount = a1.pending_receipt_count
    end

    if a1.status_tooltip ~= nil and a1.status_tooltip ~= "" then
        v1.statusTooltip = a1.status_tooltip
    end

    if a1.base_price_in_robux ~= nil and a1.base_price_in_robux ~= 0 then
        v1.basePriceInRobux = a1.base_price_in_robux
    end

    if a1.is_discounted then
        v1.isDiscounted = a1.is_discounted
    end

    if a1.is_purchasable ~= nil then
        v1.isPurchasable = a1.is_purchasable
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 272; upvalues: u20 (val); types: a1: table
    local v1 = u20.new()

    if a1.id ~= nil then
        v1.id = a1.id
    end

    if a1.name ~= nil then
        v1.name = a1.name
    end

    if a1.description ~= nil then
        v1.description = a1.description
    end

    if a1.image_asset_id ~= nil then
        v1.image_asset_id = a1.image_asset_id
    end

    if a1.imageAssetId ~= nil then
        v1.image_asset_id = a1.imageAssetId
    end

    if a1.price_in_robux ~= nil then
        v1.price_in_robux = a1.price_in_robux
    end

    if a1.priceInRobux ~= nil then
        v1.price_in_robux = a1.priceInRobux
    end

    if a1.pending_receipt_count ~= nil then
        v1.pending_receipt_count = a1.pending_receipt_count
    end

    if a1.pendingReceiptCount ~= nil then
        v1.pending_receipt_count = a1.pendingReceiptCount
    end

    if a1.status_tooltip ~= nil then
        v1.status_tooltip = a1.status_tooltip
    end

    if a1.statusTooltip ~= nil then
        v1.status_tooltip = a1.statusTooltip
    end

    if a1.base_price_in_robux ~= nil then
        v1.base_price_in_robux = a1.base_price_in_robux
    end

    if a1.basePriceInRobux ~= nil then
        v1.base_price_in_robux = a1.basePriceInRobux
    end

    if a1.is_discounted ~= nil then
        v1.is_discounted = a1.is_discounted
    end

    if a1.isDiscounted ~= nil then
        v1.is_discounted = a1.isDiscounted
    end

    if a1.is_purchasable ~= nil then
        v1.is_purchasable = a1.is_purchasable
    end

    if a1.isPurchasable ~= nil then
        v1.is_purchasable = a1.isPurchasable
    end

    return v1
end

u20.descriptor = {
    name = "GameDeveloperProductData",
    fullName = "roblox.apppageplatform.shared.v1beta1.GameDeveloperProductData",
}
v1.GameDeveloperProductData = u20

typeRegistry.default:register(v1.GameDeveloperProductData)

return {GameDeveloperProductData = v1.GameDeveloperProductData}