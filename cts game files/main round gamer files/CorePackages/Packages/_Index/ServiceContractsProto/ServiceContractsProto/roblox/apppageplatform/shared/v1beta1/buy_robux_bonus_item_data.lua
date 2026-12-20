-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.buy_robux_bonus_item_data
-- Decompile time: 14.76 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 120; upvalues: u20 (val); types: a1: table?
    local v1 = {
        bonus_id = if a1 == nil then "" else if a1.bonus_id ~= nil then a1.bonus_id else "",
    }
    v1.product_identifier = if a1 == nil then
        ""
    else
        if a1.product_identifier ~= nil then a1.product_identifier else ""
    v1.details = if a1 == nil then nil else if a1.details ~= nil then a1.details else nil

    return (setmetatable(v1, u20))
end

function u20:encode() -- Line: 128; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.bonus_id ~= nil and self.bonus_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.bonus_id)
        v3 = v1
        v4 = v2
    end

    if self.product_identifier ~= nil and self.product_identifier ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.product_identifier)
        v3 = v1
        v4 = v2
    end

    if self.details ~= nil then
        local v5

        if self.details.type == "game_pass" then
            v1 = self.details.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        elseif self.details.type == "collectible_item" then
            v1 = self.details.value:encode()
            v2, v5 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
            v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
            v3 = v2
            v4 = v5
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u20.decode(a1) -- Line: 159; upvalues: u20 (val), proto (val), u19 (val); types: a1: buffer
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
            v6.bonus_id = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.product_identifier = buffer.tostring(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.details = {type = "game_pass", value = u19.BuyRobuxGamePassBonusData.decode(v4)}
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.details = {
                type = "collectible_item",
                value = u19.BuyRobuxCollectibleItemBonusData.decode(v4),
            }
        end
    end

    return v6
end

function u20:jsonEncode() -- Line: 218
    local v1 = {}

    if self.bonus_id ~= nil and self.bonus_id ~= "" then
        v1.bonusId = self.bonus_id
    end

    if self.product_identifier ~= nil and self.product_identifier ~= "" then
        v1.productIdentifier = self.product_identifier
    end

    if self.details ~= nil then
        if self.details.type == "game_pass" then
            v1.gamePass = self.details.value:jsonEncode()
            return v1
        end

        if self.details.type == "collectible_item" then
            v1.collectibleItem = self.details.value:jsonEncode()
        end
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 240; upvalues: u20 (val), u19 (val); types: a1: table
    local v1 = u20.new()

    if a1.bonus_id ~= nil then
        v1.bonus_id = a1.bonus_id
    end

    if a1.bonusId ~= nil then
        v1.bonus_id = a1.bonusId
    end

    if a1.product_identifier ~= nil then
        v1.product_identifier = a1.product_identifier
    end

    if a1.productIdentifier ~= nil then
        v1.product_identifier = a1.productIdentifier
    end

    if a1.game_pass ~= nil then
        v1.details = {
            type = "game_pass",
            value = u19.BuyRobuxGamePassBonusData.jsonDecode(a1.game_pass),
        }
    end

    if a1.gamePass ~= nil then
        v1.details = {
            type = "game_pass",
            value = u19.BuyRobuxGamePassBonusData.jsonDecode(a1.gamePass),
        }
    end

    if a1.collectible_item ~= nil then
        v1.details = {
            type = "collectible_item",
            value = u19.BuyRobuxCollectibleItemBonusData.jsonDecode(a1.collectible_item),
        }
    end

    if a1.collectibleItem ~= nil then
        v1.details = {
            type = "collectible_item",
            value = u19.BuyRobuxCollectibleItemBonusData.jsonDecode(a1.collectibleItem),
        }
    end

    return v1
end

u20.descriptor = {
    name = "BuyRobuxBonusItemData",
    fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxBonusItemData",
}
u19.BuyRobuxBonusItemData = u20

typeRegistry.default:register(u19.BuyRobuxBonusItemData)

local u32 = {}
u32.__index = u32

function u32.new(a1) -- Line: 299; upvalues: u32 (val); types: a1: table?
    local v1 = {
        root_place_id = if a1 == nil then "" else if a1.root_place_id ~= nil then a1.root_place_id else "",
    }
    v1.game_pass_display_name = if a1 == nil then
        ""
    else
        if a1.game_pass_display_name ~= nil then a1.game_pass_display_name else ""
    v1.experience_display_name = if a1 == nil then
        ""
    else
        if a1.experience_display_name ~= nil then a1.experience_display_name else ""

    return (setmetatable(v1, u32))
end

function u32:encode() -- Line: 313; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.root_place_id ~= nil and self.root_place_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.root_place_id)
        v3 = v1
        v4 = v2
    end

    if self.game_pass_display_name ~= nil and self.game_pass_display_name ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.game_pass_display_name)
        v3 = v1
        v4 = v2
    end

    if self.experience_display_name ~= nil and self.experience_display_name ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.experience_display_name)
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
            v6.root_place_id = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.game_pass_display_name = buffer.tostring(v4)
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.experience_display_name = buffer.tostring(v4)
        end
    end

    return v6
end

function u32:jsonEncode() -- Line: 390
    local v1 = {}

    if self.root_place_id ~= nil and self.root_place_id ~= "" then
        v1.rootPlaceId = self.root_place_id
    end

    if self.game_pass_display_name ~= nil and self.game_pass_display_name ~= "" then
        v1.gamePassDisplayName = self.game_pass_display_name
    end

    if self.experience_display_name ~= nil and self.experience_display_name ~= "" then
        v1.experienceDisplayName = self.experience_display_name
    end

    return v1
end

function u32.jsonDecode(a1) -- Line: 408; upvalues: u32 (val); types: a1: table
    local v1 = u32.new()

    if a1.root_place_id ~= nil then
        v1.root_place_id = a1.root_place_id
    end

    if a1.rootPlaceId ~= nil then
        v1.root_place_id = a1.rootPlaceId
    end

    if a1.game_pass_display_name ~= nil then
        v1.game_pass_display_name = a1.game_pass_display_name
    end

    if a1.gamePassDisplayName ~= nil then
        v1.game_pass_display_name = a1.gamePassDisplayName
    end

    if a1.experience_display_name ~= nil then
        v1.experience_display_name = a1.experience_display_name
    end

    if a1.experienceDisplayName ~= nil then
        v1.experience_display_name = a1.experienceDisplayName
    end

    return v1
end

u32.descriptor = {
    name = "BuyRobuxGamePassBonusData",
    fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxGamePassBonusData",
}
u19.BuyRobuxGamePassBonusData = u32

typeRegistry.default:register(u19.BuyRobuxGamePassBonusData)

local u44 = {}
u44.__index = u44

function u44.new(a1) -- Line: 452; upvalues: u44 (val); types: a1: table?
    local v1 = {
        display_name = if a1 == nil then "" else if a1.display_name ~= nil then a1.display_name else "",
    }
    v1.image_2d_url = if a1 == nil then
        ""
    else
        if a1.image_2d_url ~= nil then a1.image_2d_url else ""
    v1.background_image_2d_url = if a1 == nil then
        nil
    else
        if a1.background_image_2d_url ~= nil then a1.background_image_2d_url else nil
    v1.creator_display_name = if a1 == nil then
        nil
    else
        if a1.creator_display_name ~= nil then a1.creator_display_name else nil
    v1.creator_is_verified = if a1 == nil then
        false
    else
        if a1.creator_is_verified ~= nil then a1.creator_is_verified else false

    return (setmetatable(v1, u44))
end

function u44:encode() -- Line: 470; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.display_name ~= nil and self.display_name ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.display_name)
        v3 = v1
        v4 = v2
    end

    if self.image_2d_url ~= nil and self.image_2d_url ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.image_2d_url)
        v3 = v1
        v4 = v2
    end

    if self.background_image_2d_url ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.background_image_2d_url)
        v3 = v1
        v4 = v2
    end

    if self.creator_display_name ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.creator_display_name)
        v3 = v1
        v4 = v2
    end

    if self.creator_is_verified then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.creator_is_verified then 0 else 1)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u44.decode(a1) -- Line: 504; upvalues: u44 (val), proto (val); types: a1: buffer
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
                v6.display_name = buffer.tostring(v4)
            elseif v1 == 2 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.image_2d_url = buffer.tostring(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.background_image_2d_url = buffer.tostring(v4)
            elseif v1 ~= 4 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.creator_display_name = buffer.tostring(v4)
            end
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.creator_is_verified = v4
        end
    end

    return v6
end

function u44:jsonEncode() -- Line: 567
    local v1 = {}

    if self.display_name ~= nil and self.display_name ~= "" then
        v1.displayName = self.display_name
    end

    if self.image_2d_url ~= nil and self.image_2d_url ~= "" then
        v1.image2dUrl = self.image_2d_url
    end

    if self.background_image_2d_url ~= nil then
        v1.backgroundImage2dUrl = self.background_image_2d_url
    end

    if self.creator_display_name ~= nil then
        v1.creatorDisplayName = self.creator_display_name
    end

    if self.creator_is_verified then
        v1.creatorIsVerified = self.creator_is_verified
    end

    return v1
end

function u44.jsonDecode(a1) -- Line: 593; upvalues: u44 (val); types: a1: table
    local v1 = u44.new()

    if a1.display_name ~= nil then
        v1.display_name = a1.display_name
    end

    if a1.displayName ~= nil then
        v1.display_name = a1.displayName
    end

    if a1.image_2d_url ~= nil then
        v1.image_2d_url = a1.image_2d_url
    end

    if a1.image2dUrl ~= nil then
        v1.image_2d_url = a1.image2dUrl
    end

    if a1.background_image_2d_url ~= nil then
        v1.background_image_2d_url = a1.background_image_2d_url
    end

    if a1.backgroundImage2dUrl ~= nil then
        v1.background_image_2d_url = a1.backgroundImage2dUrl
    end

    if a1.creator_display_name ~= nil then
        v1.creator_display_name = a1.creator_display_name
    end

    if a1.creatorDisplayName ~= nil then
        v1.creator_display_name = a1.creatorDisplayName
    end

    if a1.creator_is_verified ~= nil then
        v1.creator_is_verified = a1.creator_is_verified
    end

    if a1.creatorIsVerified ~= nil then
        v1.creator_is_verified = a1.creatorIsVerified
    end

    return v1
end

u44.descriptor = {
    name = "BuyRobuxCollectibleItemBonusData",
    fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxCollectibleItemBonusData",
}
u19.BuyRobuxCollectibleItemBonusData = u44

typeRegistry.default:register(u19.BuyRobuxCollectibleItemBonusData)

return {
    BuyRobuxBonusItemData = u19.BuyRobuxBonusItemData,
    BuyRobuxGamePassBonusData = u19.BuyRobuxGamePassBonusData,
    BuyRobuxCollectibleItemBonusData = u19.BuyRobuxCollectibleItemBonusData,
}