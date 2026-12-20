-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.marketplace_item_user_favorite_data
-- Decompile time: 4.80 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 45; upvalues: u20 (val); types: a1: table?
    return (setmetatable(
        {
            is_favorited = if a1 == nil then false else if a1.is_favorited ~= nil then a1.is_favorited else false,
        },
        u20
    ))
end

function u20.encode(a1) -- Line: 53; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if a1.is_favorited then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
        v1, v4 = proto.writeVarInt(v1, v4, if not a1.is_favorited then 0 else 1)
        v2 = v1
        v3 = v4
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u20.decode(a1) -- Line: 67; upvalues: u20 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u20.new()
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
            v3, v4 = proto.readVarInt(v7, v6)
            v6 = v4
            v3 = v3 ~= 0
            v5.is_favorited = v3
        end
    end

    return v5
end

function u20.jsonEncode(a1) -- Line: 110
    local v1 = {}

    if a1.is_favorited then
        v1.isFavorited = a1.is_favorited
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 120; upvalues: u20 (val); types: a1: table
    local v1 = u20.new()

    if a1.is_favorited ~= nil then
        v1.is_favorited = a1.is_favorited
    end

    if a1.isFavorited ~= nil then
        v1.is_favorited = a1.isFavorited
    end

    return v1
end

u20.descriptor = {
    name = "MarketplaceItemUserFavoriteData",
    fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceItemUserFavoriteData",
}
v1.MarketplaceItemUserFavoriteData = u20

typeRegistry.default:register(v1.MarketplaceItemUserFavoriteData)

return {MarketplaceItemUserFavoriteData = v1.MarketplaceItemUserFavoriteData}