-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.marketplace_catalog_item_common
-- Decompile time: 18.42 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 177; upvalues: u20 (val); types: a1: table?
    local v1 = {
        taxonomy_id = if a1 == nil then nil else if a1.taxonomy_id ~= nil then a1.taxonomy_id else nil,
    }
    v1.taxonomy_name = if a1 == nil then
        ""
    else
        if a1.taxonomy_name ~= nil then a1.taxonomy_name else ""

    return (setmetatable(v1, u20))
end

function u20.encode(a1) -- Line: 186; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.taxonomy_id ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.taxonomy_id)
        v3 = v1
        v4 = v2
    end

    if a1.taxonomy_name ~= nil and a1.taxonomy_name ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.taxonomy_name)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u20.decode(a1) -- Line: 205; upvalues: u20 (val), proto (val); types: a1: buffer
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
            v6.taxonomy_id = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.taxonomy_name = buffer.tostring(v4)
        end
    end

    return v6
end

function u20.jsonEncode(a1) -- Line: 253
    local v1 = {}

    if a1.taxonomy_id ~= nil then
        v1.taxonomyId = a1.taxonomy_id
    end

    if a1.taxonomy_name ~= nil and a1.taxonomy_name ~= "" then
        v1.taxonomyName = a1.taxonomy_name
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 267; upvalues: u20 (val); types: a1: table
    local v1 = u20.new()

    if a1.taxonomy_id ~= nil then
        v1.taxonomy_id = a1.taxonomy_id
    end

    if a1.taxonomyId ~= nil then
        v1.taxonomy_id = a1.taxonomyId
    end

    if a1.taxonomy_name ~= nil then
        v1.taxonomy_name = a1.taxonomy_name
    end

    if a1.taxonomyName ~= nil then
        v1.taxonomy_name = a1.taxonomyName
    end

    return v1
end

u20.descriptor = {
    name = "MarketplaceCatalogTaxonomyNode",
    fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceCatalogTaxonomyNode",
}
v1.MarketplaceCatalogTaxonomyNode = u20

typeRegistry.default:register(v1.MarketplaceCatalogTaxonomyNode)

local u32 = {}
u32.__index = u32

function u32.new(a1) -- Line: 303; upvalues: u32 (val); types: a1: table?
    local v1 = {days = if a1 == nil then 0 else if a1.days ~= nil then a1.days else 0}
    v1.price = if a1 == nil then 0 else if a1.price ~= nil then a1.price else 0
    v1.selected = if a1 == nil then nil else if a1.selected ~= nil then a1.selected else nil

    return (setmetatable(v1, u32))
end

function u32.encode(a1) -- Line: 313; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.days ~= nil and a1.days ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.days)
        v3 = v1
        v4 = v2
    end

    if a1.price ~= nil and a1.price ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.price)
        v3 = v1
        v4 = v2
    end

    if a1.selected ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.selected then 0 else 1)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u32.decode(a1) -- Line: 337; upvalues: u32 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u32.new()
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
            v7 = v5
            v6.days = v4
        elseif v1 == 2 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.price = v4
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.selected = v4
        end
    end

    return v6
end

function u32.jsonEncode(a1) -- Line: 390
    local v1 = {}

    if a1.days ~= nil and a1.days ~= 0 then
        v1.days = a1.days
    end

    if a1.price ~= nil and a1.price ~= 0 then
        v1.price = a1.price
    end

    if a1.selected ~= nil then
        v1.selected = a1.selected
    end

    return v1
end

function u32.jsonDecode(a1) -- Line: 408; upvalues: u32 (val); types: a1: table
    local v1 = u32.new()

    if a1.days ~= nil then
        v1.days = a1.days
    end

    if a1.price ~= nil then
        v1.price = a1.price
    end

    if a1.selected ~= nil then
        v1.selected = a1.selected
    end

    return v1
end

u32.descriptor = {
    name = "MarketplaceCatalogTimedOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceCatalogTimedOption",
}
v1.MarketplaceCatalogTimedOption = u32

typeRegistry.default:register(v1.MarketplaceCatalogTimedOption)

local u44 = {}
u44.__index = u44

function u44.new(a1) -- Line: 440; upvalues: u44 (val); types: a1: table?
    local v1 = {name = if a1 == nil then "" else if a1.name ~= nil then a1.name else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u44))
end

function u44.encode(a1) -- Line: 449; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.name ~= nil and a1.name ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.name)
        v3 = v1
        v4 = v2
    end

    if a1.value ~= nil and a1.value ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.value)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u44.decode(a1) -- Line: 468; upvalues: u44 (val), proto (val); types: a1: buffer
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
            v6.name = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = buffer.tostring(v4)
        end
    end

    return v6
end

function u44.jsonEncode(a1) -- Line: 516
    local v1 = {}

    if a1.name ~= nil and a1.name ~= "" then
        v1.name = a1.name
    end

    if a1.value ~= nil and a1.value ~= "" then
        v1.value = a1.value
    end

    return v1
end

function u44.jsonDecode(a1) -- Line: 530; upvalues: u44 (val); types: a1: table
    local v1 = u44.new()

    if a1.name ~= nil then
        v1.name = a1.name
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u44.descriptor = {
    name = "MarketplaceCatalogVariantAttribute",
    fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceCatalogVariantAttribute",
}
v1.MarketplaceCatalogVariantAttribute = u44

typeRegistry.default:register(v1.MarketplaceCatalogVariantAttribute)

local u56 = {}
u56.__index = u56

function u56.new(a1) -- Line: 560; upvalues: u56 (val); types: a1: table?
    local v1 = {id = if a1 == nil then "" else if a1.id ~= nil then a1.id else ""}
    v1.asset_type = if a1 == nil then nil else if a1.asset_type ~= nil then a1.asset_type else nil
    v1.type = if a1 == nil then "" else if a1.type ~= nil then a1.type else ""

    return (setmetatable(v1, u56))
end

function u56.encode(a1) -- Line: 570; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.id ~= nil and a1.id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.id)
        v3 = v1
        v4 = v2
    end

    if a1.asset_type ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.asset_type)
        v3 = v1
        v4 = v2
    end

    if a1.type ~= nil and a1.type ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.type)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u56.decode(a1) -- Line: 594; upvalues: u56 (val), proto (val); types: a1: buffer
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
            v6.asset_type = buffer.tostring(v4)
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.type = buffer.tostring(v4)
        end
    end

    return v6
end

function u56.jsonEncode(a1) -- Line: 647
    local v1 = {}

    if a1.id ~= nil and a1.id ~= "" then
        v1.id = a1.id
    end

    if a1.asset_type ~= nil then
        v1.assetType = a1.asset_type
    end

    if a1.type ~= nil and a1.type ~= "" then
        v1.type = a1.type
    end

    return v1
end

function u56.jsonDecode(a1) -- Line: 665; upvalues: u56 (val); types: a1: table
    local v1 = u56.new()

    if a1.id ~= nil then
        v1.id = a1.id
    end

    if a1.asset_type ~= nil then
        v1.asset_type = a1.asset_type
    end

    if a1.assetType ~= nil then
        v1.asset_type = a1.assetType
    end

    if a1.type ~= nil then
        v1.type = a1.type
    end

    return v1
end

u56.descriptor = {
    name = "MarketplaceCatalogBundledItem",
    fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceCatalogBundledItem",
}
v1.MarketplaceCatalogBundledItem = u56

typeRegistry.default:register(v1.MarketplaceCatalogBundledItem)

local u68 = {}
u68.__index = u68

function u68.new(a1) -- Line: 701; upvalues: u68 (val); types: a1: table?
    local v1 = {id = if a1 == nil then nil else if a1.id ~= nil then a1.id else nil}
    v1.license_type = if a1 == nil then
        ""
    else
        if a1.license_type ~= nil then a1.license_type else ""
    v1.badge_asset_id = if a1 == nil then
        nil
    else
        if a1.badge_asset_id ~= nil then a1.badge_asset_id else nil
    v1.name = if a1 == nil then nil else if a1.name ~= nil then a1.name else nil
    v1.license_display_name = if a1 == nil then
        nil
    else
        if a1.license_display_name ~= nil then a1.license_display_name else nil

    return (setmetatable(v1, u68))
end

function u68.encode(a1) -- Line: 715; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.id ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.id)
        v3 = v1
        v4 = v2
    end

    if a1.license_type ~= nil and a1.license_type ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.license_type)
        v3 = v1
        v4 = v2
    end

    if a1.badge_asset_id ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.badge_asset_id)
        v3 = v1
        v4 = v2
    end

    if a1.name ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.name)
        v3 = v1
        v4 = v2
    end

    if a1.license_display_name ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.license_display_name)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u68.decode(a1) -- Line: 749; upvalues: u68 (val), proto (val); types: a1: buffer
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
            v6.license_type = buffer.tostring(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.badge_asset_id = buffer.tostring(v4)
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.name = buffer.tostring(v4)
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.license_display_name = buffer.tostring(v4)
        end
    end

    return v6
end

function u68.jsonEncode(a1) -- Line: 812
    local v1 = {}

    if a1.id ~= nil then
        v1.id = a1.id
    end

    if a1.license_type ~= nil and a1.license_type ~= "" then
        v1.licenseType = a1.license_type
    end

    if a1.badge_asset_id ~= nil then
        v1.badgeAssetId = a1.badge_asset_id
    end

    if a1.name ~= nil then
        v1.name = a1.name
    end

    if a1.license_display_name ~= nil then
        v1.licenseDisplayName = a1.license_display_name
    end

    return v1
end

function u68.jsonDecode(a1) -- Line: 838; upvalues: u68 (val); types: a1: table
    local v1 = u68.new()

    if a1.id ~= nil then
        v1.id = a1.id
    end

    if a1.license_type ~= nil then
        v1.license_type = a1.license_type
    end

    if a1.licenseType ~= nil then
        v1.license_type = a1.licenseType
    end

    if a1.badge_asset_id ~= nil then
        v1.badge_asset_id = a1.badge_asset_id
    end

    if a1.badgeAssetId ~= nil then
        v1.badge_asset_id = a1.badgeAssetId
    end

    if a1.name ~= nil then
        v1.name = a1.name
    end

    if a1.license_display_name ~= nil then
        v1.license_display_name = a1.license_display_name
    end

    if a1.licenseDisplayName ~= nil then
        v1.license_display_name = a1.licenseDisplayName
    end

    return v1
end

u68.descriptor = {
    name = "MarketplaceCatalogItemLicensing",
    fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceCatalogItemLicensing",
}
v1.MarketplaceCatalogItemLicensing = u68

typeRegistry.default:register(v1.MarketplaceCatalogItemLicensing)

return {
    MarketplaceCatalogTaxonomyNode = v1.MarketplaceCatalogTaxonomyNode,
    MarketplaceCatalogTimedOption = v1.MarketplaceCatalogTimedOption,
    MarketplaceCatalogVariantAttribute = v1.MarketplaceCatalogVariantAttribute,
    MarketplaceCatalogBundledItem = v1.MarketplaceCatalogBundledItem,
    MarketplaceCatalogItemLicensing = v1.MarketplaceCatalogItemLicensing,
}