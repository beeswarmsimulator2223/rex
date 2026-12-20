-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.game_subscription_data
-- Decompile time: 9.92 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 58; upvalues: u20 (val); types: a1: table?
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
    v1.price_display = if a1 == nil then
        ""
    else
        if a1.price_display ~= nil then a1.price_display else ""
    v1.period_type = if a1 == nil then
        ""
    else
        if a1.period_type ~= nil then a1.period_type else ""
    v1.is_subscribed = if a1 == nil then
        false
    else
        if a1.is_subscribed ~= nil then a1.is_subscribed else false
    v1.price_in_robux = if a1 == nil then
        0
    else
        if a1.price_in_robux ~= nil then a1.price_in_robux else 0
    v1.price_tier = if a1 == nil then 0 else if a1.price_tier ~= nil then a1.price_tier else 0

    return (setmetatable(v1, u20))
end

function u20.encode(a1) -- Line: 72; upvalues: proto (val)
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

    if a1.price_display ~= nil and a1.price_display ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.price_display)
        v3 = v1
        v4 = v2
    end

    if a1.period_type ~= nil and a1.period_type ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 6, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.period_type)
        v3 = v1
        v4 = v2
    end

    if a1.is_subscribed then
        v1, v2 = proto.writeTag(v3, v4, 7, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.is_subscribed then 0 else 1)
        v3 = v1
        v4 = v2
    end

    if a1.price_in_robux ~= nil and a1.price_in_robux ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 8, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.price_in_robux)
        v3 = v1
        v4 = v2
    end

    if a1.price_tier ~= nil and a1.price_tier ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 9, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.price_tier)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u20.decode(a1) -- Line: 126; upvalues: u20 (val), proto (val); types: a1: buffer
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
            elseif v1 == 5 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.price_display = buffer.tostring(v4)
            elseif v1 ~= 6 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.period_type = buffer.tostring(v4)
            end
        elseif v1 == 4 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.image_asset_id = v4
        elseif v1 == 7 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_subscribed = v4
        elseif v1 == 8 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.price_in_robux = v4
        elseif v1 ~= 9 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.price_tier = v4
        end
    end

    return v6
end

function u20.jsonEncode(a1) -- Line: 209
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

    if a1.price_display ~= nil and a1.price_display ~= "" then
        v1.priceDisplay = a1.price_display
    end

    if a1.period_type ~= nil and a1.period_type ~= "" then
        v1.periodType = a1.period_type
    end

    if a1.is_subscribed then
        v1.isSubscribed = a1.is_subscribed
    end

    if a1.price_in_robux ~= nil and a1.price_in_robux ~= 0 then
        v1.priceInRobux = a1.price_in_robux
    end

    if a1.price_tier ~= nil and a1.price_tier ~= 0 then
        v1.priceTier = a1.price_tier
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 251; upvalues: u20 (val); types: a1: table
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

    if a1.price_display ~= nil then
        v1.price_display = a1.price_display
    end

    if a1.priceDisplay ~= nil then
        v1.price_display = a1.priceDisplay
    end

    if a1.period_type ~= nil then
        v1.period_type = a1.period_type
    end

    if a1.periodType ~= nil then
        v1.period_type = a1.periodType
    end

    if a1.is_subscribed ~= nil then
        v1.is_subscribed = a1.is_subscribed
    end

    if a1.isSubscribed ~= nil then
        v1.is_subscribed = a1.isSubscribed
    end

    if a1.price_in_robux ~= nil then
        v1.price_in_robux = a1.price_in_robux
    end

    if a1.priceInRobux ~= nil then
        v1.price_in_robux = a1.priceInRobux
    end

    if a1.price_tier ~= nil then
        v1.price_tier = a1.price_tier
    end

    if a1.priceTier ~= nil then
        v1.price_tier = a1.priceTier
    end

    return v1
end

u20.descriptor = {name = "GameSubscriptionData", fullName = "roblox.apppageplatform.shared.v1beta1.GameSubscriptionData"}
v1.GameSubscriptionData = u20

typeRegistry.default:register(v1.GameSubscriptionData)

return {GameSubscriptionData = v1.GameSubscriptionData}