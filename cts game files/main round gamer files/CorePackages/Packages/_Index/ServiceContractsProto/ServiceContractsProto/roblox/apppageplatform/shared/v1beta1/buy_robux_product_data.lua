-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.buy_robux_product_data
-- Decompile time: 50.23 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 303; upvalues: u20 (val); types: a1: table?
    local v1 = {
        product_id = if a1 == nil then "" else if a1.product_id ~= nil then a1.product_id else "",
    }
    v1.provider_product_id = if a1 == nil then
        ""
    else
        if a1.provider_product_id ~= nil then a1.provider_product_id else ""
    v1.robux_amount = if a1 == nil then
        0
    else
        if a1.robux_amount ~= nil then a1.robux_amount else 0
    v1.non_promotional_platform_robux_amount = if a1 == nil then
        nil
    else
        if a1.non_promotional_platform_robux_amount ~= nil then
            a1.non_promotional_platform_robux_amount
        else
            nil
    v1.display_price = if a1 == nil then
        ""
    else
        if a1.display_price ~= nil then a1.display_price else ""
    v1.display_name = if a1 == nil then
        ""
    else
        if a1.display_name ~= nil then a1.display_name else ""
    v1.inline_badge = if a1 == nil then
        nil
    else
        if a1.inline_badge ~= nil then a1.inline_badge else nil
    v1.is_call_to_action = if a1 == nil then
        false
    else
        if a1.is_call_to_action ~= nil then a1.is_call_to_action else false
    v1.bonus_robux = if a1 == nil then
        nil
    else
        if a1.bonus_robux ~= nil then a1.bonus_robux else nil

    return (setmetatable(v1, u20))
end

function u20:encode() -- Line: 324; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.product_id ~= nil and self.product_id ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.product_id)
        v4 = v1
        v5 = v2
    end

    if self.provider_product_id ~= nil and self.provider_product_id ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.provider_product_id)
        v4 = v1
        v5 = v2
    end

    if self.robux_amount ~= nil and self.robux_amount ~= 0 then
        v1, v2 = proto.writeTag(v4, v5, 3, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.robux_amount)
        v4 = v1
        v5 = v2
    end

    if self.non_promotional_platform_robux_amount ~= nil then
        v1, v2 = proto.writeTag(v4, v5, 4, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.non_promotional_platform_robux_amount)
        v4 = v1
        v5 = v2
    end

    if self.display_price ~= nil and self.display_price ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.display_price)
        v4 = v1
        v5 = v2
    end

    if self.display_name ~= nil and self.display_name ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 6, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.display_name)
        v4 = v1
        v5 = v2
    end

    if self.inline_badge ~= nil then
        v1 = self.inline_badge:encode()
        v2, v3 = proto.writeTag(v4, v5, 7, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.is_call_to_action then
        v1, v2 = proto.writeTag(v4, v5, 8, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.is_call_to_action then 0 else 1)
        v4 = v1
        v5 = v2
    end

    if self.bonus_robux ~= nil then
        v1 = self.bonus_robux:encode()
        v2, v3 = proto.writeTag(v4, v5, 9, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u20.decode(a1) -- Line: 380; upvalues: u20 (val), proto (val), u19 (val); types: a1: buffer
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
                v6.product_id = buffer.tostring(v4)
            elseif v1 == 2 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.provider_product_id = buffer.tostring(v4)
            elseif v1 == 5 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.display_price = buffer.tostring(v4)
            elseif v1 == 6 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.display_name = buffer.tostring(v4)
            elseif v1 == 7 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.inline_badge = u19.BuyRobuxInlineBadgeData.decode(v4)
            elseif v1 ~= 9 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.bonus_robux = u19.BuyRobuxBonusRobuxData.decode(v4)
            end
        elseif v1 == 3 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.robux_amount = v4
        elseif v1 == 4 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.non_promotional_platform_robux_amount = v4
        elseif v1 ~= 8 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_call_to_action = v4
        end
    end

    return v6
end

function u20:jsonEncode() -- Line: 463
    local v1 = {}

    if self.product_id ~= nil and self.product_id ~= "" then
        v1.productId = self.product_id
    end

    if self.provider_product_id ~= nil and self.provider_product_id ~= "" then
        v1.providerProductId = self.provider_product_id
    end

    if self.robux_amount ~= nil and self.robux_amount ~= 0 then
        v1.robuxAmount = self.robux_amount
    end

    if self.non_promotional_platform_robux_amount ~= nil then
        v1.nonPromotionalPlatformRobuxAmount = self.non_promotional_platform_robux_amount
    end

    if self.display_price ~= nil and self.display_price ~= "" then
        v1.displayPrice = self.display_price
    end

    if self.display_name ~= nil and self.display_name ~= "" then
        v1.displayName = self.display_name
    end

    if self.inline_badge ~= nil then
        v1.inlineBadge = self.inline_badge:jsonEncode()
    end

    if self.is_call_to_action then
        v1.isCallToAction = self.is_call_to_action
    end

    if self.bonus_robux ~= nil then
        v1.bonusRobux = self.bonus_robux:jsonEncode()
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 505; upvalues: u20 (val), u19 (val); types: a1: table
    local v1 = u20.new()

    if a1.product_id ~= nil then
        v1.product_id = a1.product_id
    end

    if a1.productId ~= nil then
        v1.product_id = a1.productId
    end

    if a1.provider_product_id ~= nil then
        v1.provider_product_id = a1.provider_product_id
    end

    if a1.providerProductId ~= nil then
        v1.provider_product_id = a1.providerProductId
    end

    if a1.robux_amount ~= nil then
        v1.robux_amount = a1.robux_amount
    end

    if a1.robuxAmount ~= nil then
        v1.robux_amount = a1.robuxAmount
    end

    if a1.non_promotional_platform_robux_amount ~= nil then
        v1.non_promotional_platform_robux_amount = a1.non_promotional_platform_robux_amount
    end

    if a1.nonPromotionalPlatformRobuxAmount ~= nil then
        v1.non_promotional_platform_robux_amount = a1.nonPromotionalPlatformRobuxAmount
    end

    if a1.display_price ~= nil then
        v1.display_price = a1.display_price
    end

    if a1.displayPrice ~= nil then
        v1.display_price = a1.displayPrice
    end

    if a1.display_name ~= nil then
        v1.display_name = a1.display_name
    end

    if a1.displayName ~= nil then
        v1.display_name = a1.displayName
    end

    if a1.inline_badge ~= nil then
        v1.inline_badge = u19.BuyRobuxInlineBadgeData.jsonDecode(a1.inline_badge)
    end

    if a1.inlineBadge ~= nil then
        v1.inline_badge = u19.BuyRobuxInlineBadgeData.jsonDecode(a1.inlineBadge)
    end

    if a1.is_call_to_action ~= nil then
        v1.is_call_to_action = a1.is_call_to_action
    end

    if a1.isCallToAction ~= nil then
        v1.is_call_to_action = a1.isCallToAction
    end

    if a1.bonus_robux ~= nil then
        v1.bonus_robux = u19.BuyRobuxBonusRobuxData.jsonDecode(a1.bonus_robux)
    end

    if a1.bonusRobux ~= nil then
        v1.bonus_robux = u19.BuyRobuxBonusRobuxData.jsonDecode(a1.bonusRobux)
    end

    return v1
end

u20.descriptor = {
    name = "BuyRobuxOneTimeProductData",
    fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxOneTimeProductData",
}
u19.BuyRobuxOneTimeProductData = u20

typeRegistry.default:register(u19.BuyRobuxOneTimeProductData)

local u32 = {}
u32.__index = u32

function u32.new(a1) -- Line: 597; upvalues: u32 (val); types: a1: table?
    local v1 = {name = if a1 == nil then "" else if a1.name ~= nil then a1.name else ""}
    v1.variant = if a1 == nil then "" else if a1.variant ~= nil then a1.variant else ""

    return (setmetatable(v1, u32))
end

function u32:encode() -- Line: 604; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.name ~= nil and self.name ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.name)
        v3 = v1
        v4 = v2
    end

    if self.variant ~= nil and self.variant ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.variant)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u32.decode(a1) -- Line: 623; upvalues: u32 (val), proto (val); types: a1: buffer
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
            v6.name = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.variant = buffer.tostring(v4)
        end
    end

    return v6
end

function u32:jsonEncode() -- Line: 671
    local v1 = {}

    if self.name ~= nil and self.name ~= "" then
        v1.name = self.name
    end

    if self.variant ~= nil and self.variant ~= "" then
        v1.variant = self.variant
    end

    return v1
end

function u32.jsonDecode(a1) -- Line: 685; upvalues: u32 (val); types: a1: table
    local v1 = u32.new()

    if a1.name ~= nil then
        v1.name = a1.name
    end

    if a1.variant ~= nil then
        v1.variant = a1.variant
    end

    return v1
end

u32.descriptor = {name = "BuyRobuxIconData", fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxIconData"}
u19.BuyRobuxIconData = u32

typeRegistry.default:register(u19.BuyRobuxIconData)

local u44 = {}
u44.__index = u44

function u44.new(a1) -- Line: 713; upvalues: u44 (val); types: a1: table?
    local v1 = {icon = if a1 == nil then nil else if a1.icon ~= nil then a1.icon else nil}
    v1.text = if a1 == nil then "" else if a1.text ~= nil then a1.text else ""

    return (setmetatable(v1, u44))
end

function u44:encode() -- Line: 720; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.icon ~= nil then
        local v5
        v1 = self.icon:encode()
        v2, v5 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    if self.text ~= nil and self.text ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.text)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u44.decode(a1) -- Line: 740; upvalues: u44 (val), proto (val), u19 (val); types: a1: buffer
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
            v6.icon = u19.BuyRobuxIconData.decode(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.text = buffer.tostring(v4)
        end
    end

    return v6
end

function u44:jsonEncode() -- Line: 788
    local v1 = {}

    if self.icon ~= nil then
        v1.icon = self.icon:jsonEncode()
    end

    if self.text ~= nil and self.text ~= "" then
        v1.text = self.text
    end

    return v1
end

function u44.jsonDecode(a1) -- Line: 802; upvalues: u44 (val), u19 (val); types: a1: table
    local v1 = u44.new()

    if a1.icon ~= nil then
        v1.icon = u19.BuyRobuxIconData.jsonDecode(a1.icon)
    end

    if a1.text ~= nil then
        v1.text = a1.text
    end

    return v1
end

u44.descriptor = {
    name = "BuyRobuxInlineBadgeData",
    fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxInlineBadgeData",
}
u19.BuyRobuxInlineBadgeData = u44

typeRegistry.default:register(u19.BuyRobuxInlineBadgeData)

local u56 = {}
u56.__index = u56

function u56.new(a1) -- Line: 830; upvalues: u56 (val); types: a1: table?
    local v1 = {amount = if a1 == nil then 0 else if a1.amount ~= nil then a1.amount else 0}
    v1.icon = if a1 == nil then nil else if a1.icon ~= nil then a1.icon else nil
    v1.text = if a1 == nil then "" else if a1.text ~= nil then a1.text else ""

    return (setmetatable(v1, u56))
end

function u56:encode() -- Line: 838; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.amount ~= nil and self.amount ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.amount)
        v3 = v1
        v4 = v2
    end

    if self.icon ~= nil then
        local v5
        v1 = self.icon:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    if self.text ~= nil and self.text ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.text)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u56.decode(a1) -- Line: 863; upvalues: u56 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u56.new()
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
                v6.icon = u19.BuyRobuxIconData.decode(v4)
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.text = buffer.tostring(v4)
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.amount = v4
        end
    end

    return v6
end

function u56:jsonEncode() -- Line: 916
    local v1 = {}

    if self.amount ~= nil and self.amount ~= 0 then
        v1.amount = self.amount
    end

    if self.icon ~= nil then
        v1.icon = self.icon:jsonEncode()
    end

    if self.text ~= nil and self.text ~= "" then
        v1.text = self.text
    end

    return v1
end

function u56.jsonDecode(a1) -- Line: 934; upvalues: u56 (val), u19 (val); types: a1: table
    local v1 = u56.new()

    if a1.amount ~= nil then
        v1.amount = a1.amount
    end

    if a1.icon ~= nil then
        v1.icon = u19.BuyRobuxIconData.jsonDecode(a1.icon)
    end

    if a1.text ~= nil then
        v1.text = a1.text
    end

    return v1
end

u56.descriptor = {
    name = "BuyRobuxBonusRobuxData",
    fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxBonusRobuxData",
}
u19.BuyRobuxBonusRobuxData = u56

typeRegistry.default:register(u19.BuyRobuxBonusRobuxData)

local u68 = {}
u68.__index = u68

function u68.new(a1) -- Line: 966; upvalues: u68 (val); types: a1: table?
    local v1 = {
        product_id = if a1 == nil then "" else if a1.product_id ~= nil then a1.product_id else "",
    }
    v1.is_free_trial = if a1 == nil then
        false
    else
        if a1.is_free_trial ~= nil then a1.is_free_trial else false
    v1.display_price = if a1 == nil then
        ""
    else
        if a1.display_price ~= nil then a1.display_price else ""
    v1.benefits = if a1 == nil then {} else if a1.benefits ~= nil then a1.benefits else {}
    v1.robux_amount = if a1 == nil then
        0
    else
        if a1.robux_amount ~= nil then a1.robux_amount else 0
    v1.strikethrough_display_price = if a1 == nil then
        nil
    else
        if a1.strikethrough_display_price ~= nil then a1.strikethrough_display_price else nil
    v1.is_redirect = if a1 == nil then
        false
    else
        if a1.is_redirect ~= nil then a1.is_redirect else false
    v1.button_text = if a1 == nil then
        ""
    else
        if a1.button_text ~= nil then a1.button_text else ""
    v1.title = if a1 == nil then "" else if a1.title ~= nil then a1.title else ""
    v1.billing_period_selection = if a1 == nil then
        nil
    else
        if a1.billing_period_selection ~= nil then a1.billing_period_selection else nil

    return (setmetatable(v1, u68))
end

function u68:encode() -- Line: 987; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.product_id ~= nil and self.product_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.product_id)
        v3 = v1
        v4 = v2
    end

    if self.is_free_trial then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.is_free_trial then 0 else 1)
        v3 = v1
        v4 = v2
    end

    if self.display_price ~= nil and self.display_price ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.display_price)
        v3 = v1
        v4 = v2
    end

    if self.benefits ~= nil and #self.benefits > 0 then
        local v5, v6, v7

        for i, j in self.benefits do
            v6 = j:encode()
            v7, v5 = proto.writeTag(v3, v4, 6, proto.wireTypes.lengthDelimited)
            v7, v5 = proto.writeBuffer(v7, v5, v6, buffer.len(v6))
            v3 = v7
            v4 = v5
        end
    end

    if self.robux_amount ~= nil and self.robux_amount ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 7, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.robux_amount)
        v3 = v1
        v4 = v2
    end

    if self.strikethrough_display_price ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 8, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.strikethrough_display_price)
        v3 = v1
        v4 = v2
    end

    if self.is_redirect then
        v1, v2 = proto.writeTag(v3, v4, 9, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.is_redirect then 0 else 1)
        v3 = v1
        v4 = v2
    end

    if self.button_text ~= nil and self.button_text ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 11, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.button_text)
        v3 = v1
        v4 = v2
    end

    if self.title ~= nil and self.title ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 12, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.title)
        v3 = v1
        v4 = v2
    end

    if self.billing_period_selection ~= nil then
        local v8
        v1 = self.billing_period_selection:encode()
        v2, v8 = proto.writeTag(v3, v4, 13, proto.wireTypes.lengthDelimited)
        v2, v8 = proto.writeBuffer(v2, v8, v1, buffer.len(v1))
        v3 = v2
        v4 = v8
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u68.decode(a1) -- Line: 1050; upvalues: u68 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u68.new()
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
                v6.product_id = buffer.tostring(v4)
            elseif v1 == 5 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.display_price = buffer.tostring(v4)
            elseif v1 == 6 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.benefits, (u19.BuyRobuxSubscriptionBenefitData.decode(v4)))
            elseif v1 == 8 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.strikethrough_display_price = buffer.tostring(v4)
            elseif v1 == 11 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.button_text = buffer.tostring(v4)
            elseif v1 == 12 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.title = buffer.tostring(v4)
            elseif v1 ~= 13 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.billing_period_selection = u19.BuyRobuxSubscriptionBillingPeriodSelectionData.decode(v4)
            end
        elseif v1 == 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_free_trial = v4
        elseif v1 == 7 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.robux_amount = v4
        elseif v1 ~= 9 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_redirect = v4
        end
    end

    return v6
end

function u68:jsonEncode() -- Line: 1139
    local v1 = {}

    if self.product_id ~= nil and self.product_id ~= "" then
        v1.productId = self.product_id
    end

    if self.is_free_trial then
        v1.isFreeTrial = self.is_free_trial
    end

    if self.display_price ~= nil and self.display_price ~= "" then
        v1.displayPrice = self.display_price
    end

    if self.benefits ~= nil then
        local v2 = #self.benefits

        if v2 > 0 then
            v2 = {}

            for i, j in self.benefits do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.benefits = v2
        end
    end

    if self.robux_amount ~= nil and self.robux_amount ~= 0 then
        v1.robuxAmount = self.robux_amount
    end

    if self.strikethrough_display_price ~= nil then
        v1.strikethroughDisplayPrice = self.strikethrough_display_price
    end

    if self.is_redirect then
        v1.isRedirect = self.is_redirect
    end

    if self.button_text ~= nil and self.button_text ~= "" then
        v1.buttonText = self.button_text
    end

    if self.title ~= nil and self.title ~= "" then
        v1.title = self.title
    end

    if self.billing_period_selection ~= nil then
        v1.billingPeriodSelection = self.billing_period_selection:jsonEncode()
    end

    return v1
end

function u68.jsonDecode(a1) -- Line: 1189; upvalues: u68 (val), u19 (val); types: a1: table
    local v1 = u68.new()

    if a1.product_id ~= nil then
        v1.product_id = a1.product_id
    end

    if a1.productId ~= nil then
        v1.product_id = a1.productId
    end

    if a1.is_free_trial ~= nil then
        v1.is_free_trial = a1.is_free_trial
    end

    if a1.isFreeTrial ~= nil then
        v1.is_free_trial = a1.isFreeTrial
    end

    if a1.display_price ~= nil then
        v1.display_price = a1.display_price
    end

    if a1.displayPrice ~= nil then
        v1.display_price = a1.displayPrice
    end

    if a1.benefits ~= nil then
        local v2 = {}

        for i, j in a1.benefits do
            table.insert(v2, (u19.BuyRobuxSubscriptionBenefitData.jsonDecode(j)))
        end

        v1.benefits = v2
    end

    if a1.robux_amount ~= nil then
        v1.robux_amount = a1.robux_amount
    end

    if a1.robuxAmount ~= nil then
        v1.robux_amount = a1.robuxAmount
    end

    if a1.strikethrough_display_price ~= nil then
        v1.strikethrough_display_price = a1.strikethrough_display_price
    end

    if a1.strikethroughDisplayPrice ~= nil then
        v1.strikethrough_display_price = a1.strikethroughDisplayPrice
    end

    if a1.is_redirect ~= nil then
        v1.is_redirect = a1.is_redirect
    end

    if a1.isRedirect ~= nil then
        v1.is_redirect = a1.isRedirect
    end

    if a1.button_text ~= nil then
        v1.button_text = a1.button_text
    end

    if a1.buttonText ~= nil then
        v1.button_text = a1.buttonText
    end

    if a1.title ~= nil then
        v1.title = a1.title
    end

    if a1.billing_period_selection ~= nil then
        v1.billing_period_selection = u19.BuyRobuxSubscriptionBillingPeriodSelectionData.jsonDecode(a1.billing_period_selection)
    end

    if a1.billingPeriodSelection ~= nil then
        v1.billing_period_selection = u19.BuyRobuxSubscriptionBillingPeriodSelectionData.jsonDecode(a1.billingPeriodSelection)
    end

    return v1
end

u68.descriptor = {
    name = "BuyRobuxSubscriptionProductData",
    fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxSubscriptionProductData",
}
u19.BuyRobuxSubscriptionProductData = u68

typeRegistry.default:register(u19.BuyRobuxSubscriptionProductData)

local u80 = {}
u80.__index = u80

function u80.new(a1) -- Line: 1288; upvalues: u80 (val); types: a1: table?
    local v1 = {title = if a1 == nil then "" else if a1.title ~= nil then a1.title else ""}
    v1.description = if a1 == nil then
        ""
    else
        if a1.description ~= nil then a1.description else ""
    v1.best_value_text = if a1 == nil then
        ""
    else
        if a1.best_value_text ~= nil then a1.best_value_text else ""
    v1.options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {}
    v1.terms_url_path = if a1 == nil then
        ""
    else
        if a1.terms_url_path ~= nil then a1.terms_url_path else ""

    return (setmetatable(v1, u80))
end

function u80:encode() -- Line: 1300; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.title ~= nil and self.title ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.title)
        v3 = v1
        v4 = v2
    end

    if self.description ~= nil and self.description ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.description)
        v3 = v1
        v4 = v2
    end

    if self.best_value_text ~= nil and self.best_value_text ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.best_value_text)
        v3 = v1
        v4 = v2
    end

    if self.options ~= nil and #self.options > 0 then
        local v5, v6, v7

        for i, j in self.options do
            v6 = j:encode()
            v7, v5 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
            v7, v5 = proto.writeBuffer(v7, v5, v6, buffer.len(v6))
            v3 = v7
            v4 = v5
        end
    end

    if self.terms_url_path ~= nil and self.terms_url_path ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.terms_url_path)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u80.decode(a1) -- Line: 1339; upvalues: u80 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u80.new()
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
            v6.title = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.description = buffer.tostring(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.best_value_text = buffer.tostring(v4)
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.options, (u19.BuyRobuxSubscriptionBillingPeriodOptionData.decode(v4)))
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.terms_url_path = buffer.tostring(v4)
        end
    end

    return v6
end

function u80:jsonEncode() -- Line: 1404
    local v1 = {}

    if self.title ~= nil and self.title ~= "" then
        v1.title = self.title
    end

    if self.description ~= nil and self.description ~= "" then
        v1.description = self.description
    end

    if self.best_value_text ~= nil and self.best_value_text ~= "" then
        v1.bestValueText = self.best_value_text
    end

    if self.options ~= nil then
        local v2 = #self.options

        if v2 > 0 then
            v2 = {}

            for i, j in self.options do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.options = v2
        end
    end

    if self.terms_url_path ~= nil and self.terms_url_path ~= "" then
        v1.termsUrlPath = self.terms_url_path
    end

    return v1
end

function u80.jsonDecode(a1) -- Line: 1436; upvalues: u80 (val), u19 (val); types: a1: table
    local v1 = u80.new()

    if a1.title ~= nil then
        v1.title = a1.title
    end

    if a1.description ~= nil then
        v1.description = a1.description
    end

    if a1.best_value_text ~= nil then
        v1.best_value_text = a1.best_value_text
    end

    if a1.bestValueText ~= nil then
        v1.best_value_text = a1.bestValueText
    end

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.BuyRobuxSubscriptionBillingPeriodOptionData.jsonDecode(j)))
        end

        v1.options = v2
    end

    if a1.terms_url_path ~= nil then
        v1.terms_url_path = a1.terms_url_path
    end

    if a1.termsUrlPath ~= nil then
        v1.terms_url_path = a1.termsUrlPath
    end

    return v1
end

u80.descriptor = {
    name = "BuyRobuxSubscriptionBillingPeriodSelectionData",
    fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxSubscriptionBillingPeriodSelectionData",
}
u19.BuyRobuxSubscriptionBillingPeriodSelectionData = u80

typeRegistry.default:register(u19.BuyRobuxSubscriptionBillingPeriodSelectionData)

local u92 = {}
u92.__index = u92

function u92.new(a1) -- Line: 1491; upvalues: u92 (val); types: a1: table?
    local v1 = {
        product_id = if a1 == nil then "" else if a1.product_id ~= nil then a1.product_id else "",
    }
    v1.months = if a1 == nil then 0 else if a1.months ~= nil then a1.months else 0
    v1.title = if a1 == nil then "" else if a1.title ~= nil then a1.title else ""
    v1.description = if a1 == nil then
        nil
    else
        if a1.description ~= nil then a1.description else nil
    v1.display_price = if a1 == nil then
        ""
    else
        if a1.display_price ~= nil then a1.display_price else ""
    v1.strikethrough_display_price = if a1 == nil then
        nil
    else
        if a1.strikethrough_display_price ~= nil then a1.strikethrough_display_price else nil
    v1.is_best_value = if a1 == nil then
        false
    else
        if a1.is_best_value ~= nil then a1.is_best_value else false
    v1.is_free_trial = if a1 == nil then
        false
    else
        if a1.is_free_trial ~= nil then a1.is_free_trial else false
    v1.button_text = if a1 == nil then
        ""
    else
        if a1.button_text ~= nil then a1.button_text else ""
    v1.legal_text = if a1 == nil then "" else if a1.legal_text ~= nil then a1.legal_text else ""

    return (setmetatable(v1, u92))
end

function u92:encode() -- Line: 1510; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.product_id ~= nil and self.product_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.product_id)
        v3 = v1
        v4 = v2
    end

    if self.months ~= nil and self.months ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.months)
        v3 = v1
        v4 = v2
    end

    if self.title ~= nil and self.title ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.title)
        v3 = v1
        v4 = v2
    end

    if self.description ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.description)
        v3 = v1
        v4 = v2
    end

    if self.display_price ~= nil and self.display_price ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.display_price)
        v3 = v1
        v4 = v2
    end

    if self.strikethrough_display_price ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 6, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.strikethrough_display_price)
        v3 = v1
        v4 = v2
    end

    if self.is_best_value then
        v1, v2 = proto.writeTag(v3, v4, 7, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.is_best_value then 0 else 1)
        v3 = v1
        v4 = v2
    end

    if self.is_free_trial then
        v1, v2 = proto.writeTag(v3, v4, 8, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.is_free_trial then 0 else 1)
        v3 = v1
        v4 = v2
    end

    if self.button_text ~= nil and self.button_text ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 9, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.button_text)
        v3 = v1
        v4 = v2
    end

    if self.legal_text ~= nil and self.legal_text ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 10, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.legal_text)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u92.decode(a1) -- Line: 1571; upvalues: u92 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u92.new()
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
                v6.product_id = buffer.tostring(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.title = buffer.tostring(v4)
            elseif v1 == 4 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.description = buffer.tostring(v4)
            elseif v1 == 5 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.display_price = buffer.tostring(v4)
            elseif v1 == 6 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.strikethrough_display_price = buffer.tostring(v4)
            elseif v1 == 9 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.button_text = buffer.tostring(v4)
            elseif v1 ~= 10 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.legal_text = buffer.tostring(v4)
            end
        elseif v1 == 2 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.months = v4
        elseif v1 == 7 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_best_value = v4
        elseif v1 ~= 8 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_free_trial = v4
        end
    end

    return v6
end

function u92:jsonEncode() -- Line: 1661
    local v1 = {}

    if self.product_id ~= nil and self.product_id ~= "" then
        v1.productId = self.product_id
    end

    if self.months ~= nil and self.months ~= 0 then
        v1.months = self.months
    end

    if self.title ~= nil and self.title ~= "" then
        v1.title = self.title
    end

    if self.description ~= nil then
        v1.description = self.description
    end

    if self.display_price ~= nil and self.display_price ~= "" then
        v1.displayPrice = self.display_price
    end

    if self.strikethrough_display_price ~= nil then
        v1.strikethroughDisplayPrice = self.strikethrough_display_price
    end

    if self.is_best_value then
        v1.isBestValue = self.is_best_value
    end

    if self.is_free_trial then
        v1.isFreeTrial = self.is_free_trial
    end

    if self.button_text ~= nil and self.button_text ~= "" then
        v1.buttonText = self.button_text
    end

    if self.legal_text ~= nil and self.legal_text ~= "" then
        v1.legalText = self.legal_text
    end

    return v1
end

function u92.jsonDecode(a1) -- Line: 1709; upvalues: u92 (val); types: a1: table
    local v1 = u92.new()

    if a1.product_id ~= nil then
        v1.product_id = a1.product_id
    end

    if a1.productId ~= nil then
        v1.product_id = a1.productId
    end

    if a1.months ~= nil then
        v1.months = a1.months
    end

    if a1.title ~= nil then
        v1.title = a1.title
    end

    if a1.description ~= nil then
        v1.description = a1.description
    end

    if a1.display_price ~= nil then
        v1.display_price = a1.display_price
    end

    if a1.displayPrice ~= nil then
        v1.display_price = a1.displayPrice
    end

    if a1.strikethrough_display_price ~= nil then
        v1.strikethrough_display_price = a1.strikethrough_display_price
    end

    if a1.strikethroughDisplayPrice ~= nil then
        v1.strikethrough_display_price = a1.strikethroughDisplayPrice
    end

    if a1.is_best_value ~= nil then
        v1.is_best_value = a1.is_best_value
    end

    if a1.isBestValue ~= nil then
        v1.is_best_value = a1.isBestValue
    end

    if a1.is_free_trial ~= nil then
        v1.is_free_trial = a1.is_free_trial
    end

    if a1.isFreeTrial ~= nil then
        v1.is_free_trial = a1.isFreeTrial
    end

    if a1.button_text ~= nil then
        v1.button_text = a1.button_text
    end

    if a1.buttonText ~= nil then
        v1.button_text = a1.buttonText
    end

    if a1.legal_text ~= nil then
        v1.legal_text = a1.legal_text
    end

    if a1.legalText ~= nil then
        v1.legal_text = a1.legalText
    end

    return v1
end

u92.descriptor = {
    name = "BuyRobuxSubscriptionBillingPeriodOptionData",
    fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxSubscriptionBillingPeriodOptionData",
}
u19.BuyRobuxSubscriptionBillingPeriodOptionData = u92

typeRegistry.default:register(u19.BuyRobuxSubscriptionBillingPeriodOptionData)

local u104 = {}
u104.__index = u104

function u104.new(a1) -- Line: 1799; upvalues: u104 (val); types: a1: table?
    local v1 = {icon = if a1 == nil then nil else if a1.icon ~= nil then a1.icon else nil}
    v1.text = if a1 == nil then "" else if a1.text ~= nil then a1.text else ""

    return (setmetatable(v1, u104))
end

function u104:encode() -- Line: 1808; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.icon ~= nil then
        local v5
        v1 = self.icon:encode()
        v2, v5 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    if self.text ~= nil and self.text ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.text)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u104.decode(a1) -- Line: 1828; upvalues: u104 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u104.new()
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
            v6.icon = u19.BuyRobuxIconData.decode(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.text = buffer.tostring(v4)
        end
    end

    return v6
end

function u104:jsonEncode() -- Line: 1876
    local v1 = {}

    if self.icon ~= nil then
        v1.icon = self.icon:jsonEncode()
    end

    if self.text ~= nil and self.text ~= "" then
        v1.text = self.text
    end

    return v1
end

function u104.jsonDecode(a1) -- Line: 1890; upvalues: u104 (val), u19 (val); types: a1: table
    local v1 = u104.new()

    if a1.icon ~= nil then
        v1.icon = u19.BuyRobuxIconData.jsonDecode(a1.icon)
    end

    if a1.text ~= nil then
        v1.text = a1.text
    end

    return v1
end

u104.descriptor = {
    name = "BuyRobuxSubscriptionBenefitData",
    fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxSubscriptionBenefitData",
}
u19.BuyRobuxSubscriptionBenefitData = u104

typeRegistry.default:register(u19.BuyRobuxSubscriptionBenefitData)

return {
    BuyRobuxOneTimeProductData = u19.BuyRobuxOneTimeProductData,
    BuyRobuxIconData = u19.BuyRobuxIconData,
    BuyRobuxInlineBadgeData = u19.BuyRobuxInlineBadgeData,
    BuyRobuxBonusRobuxData = u19.BuyRobuxBonusRobuxData,
    BuyRobuxSubscriptionProductData = u19.BuyRobuxSubscriptionProductData,
    BuyRobuxSubscriptionBillingPeriodSelectionData = u19.BuyRobuxSubscriptionBillingPeriodSelectionData,
    BuyRobuxSubscriptionBillingPeriodOptionData = u19.BuyRobuxSubscriptionBillingPeriodOptionData,
    BuyRobuxSubscriptionBenefitData = u19.BuyRobuxSubscriptionBenefitData,
}