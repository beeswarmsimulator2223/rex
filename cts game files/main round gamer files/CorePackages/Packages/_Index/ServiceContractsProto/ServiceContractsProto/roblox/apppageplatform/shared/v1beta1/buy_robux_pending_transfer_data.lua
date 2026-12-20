-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.buy_robux_pending_transfer_data
-- Decompile time: 10.14 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 83; upvalues: u20 (val); types: a1: table?
    local v1 = {
        transfer_request_id = if a1 == nil then
            ""
        else
            if a1.transfer_request_id ~= nil then a1.transfer_request_id else "",
    }
    v1.net_transfer_robux_amount = if a1 == nil then
        0
    else
        if a1.net_transfer_robux_amount ~= nil then a1.net_transfer_robux_amount else 0
    v1.created_timestamp_ms = if a1 == nil then
        0
    else
        if a1.created_timestamp_ms ~= nil then a1.created_timestamp_ms else 0
    v1.sender = if a1 == nil then nil else if a1.sender ~= nil then a1.sender else nil

    return (setmetatable(v1, u20))
end

function u20:encode() -- Line: 100; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.transfer_request_id ~= nil and self.transfer_request_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.transfer_request_id)
        v3 = v1
        v4 = v2
    end

    if self.net_transfer_robux_amount ~= nil and self.net_transfer_robux_amount ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.net_transfer_robux_amount)
        v3 = v1
        v4 = v2
    end

    if self.created_timestamp_ms ~= nil and self.created_timestamp_ms ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.created_timestamp_ms)
        v3 = v1
        v4 = v2
    end

    if self.sender ~= nil then
        local v5
        v1 = self.sender:encode()
        v2, v5 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u20.decode(a1) -- Line: 130; upvalues: u20 (val), proto (val), u19 (val); types: a1: buffer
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
                v6.transfer_request_id = buffer.tostring(v4)
            elseif v1 ~= 4 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.sender = u19.BuyRobuxTransferSenderData.decode(v4)
            end
        elseif v1 == 2 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.net_transfer_robux_amount = v4
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.created_timestamp_ms = v4
        end
    end

    return v6
end

function u20:jsonEncode() -- Line: 188
    local v1 = {}

    if self.transfer_request_id ~= nil and self.transfer_request_id ~= "" then
        v1.transferRequestId = self.transfer_request_id
    end

    if self.net_transfer_robux_amount ~= nil and self.net_transfer_robux_amount ~= 0 then
        v1.netTransferRobuxAmount = self.net_transfer_robux_amount
    end

    if self.created_timestamp_ms ~= nil and self.created_timestamp_ms ~= 0 then
        v1.createdTimestampMs = self.created_timestamp_ms
    end

    if self.sender ~= nil then
        v1.sender = self.sender:jsonEncode()
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 210; upvalues: u20 (val), u19 (val); types: a1: table
    local v1 = u20.new()

    if a1.transfer_request_id ~= nil then
        v1.transfer_request_id = a1.transfer_request_id
    end

    if a1.transferRequestId ~= nil then
        v1.transfer_request_id = a1.transferRequestId
    end

    if a1.net_transfer_robux_amount ~= nil then
        v1.net_transfer_robux_amount = a1.net_transfer_robux_amount
    end

    if a1.netTransferRobuxAmount ~= nil then
        v1.net_transfer_robux_amount = a1.netTransferRobuxAmount
    end

    if a1.created_timestamp_ms ~= nil then
        v1.created_timestamp_ms = a1.created_timestamp_ms
    end

    if a1.createdTimestampMs ~= nil then
        v1.created_timestamp_ms = a1.createdTimestampMs
    end

    if a1.sender ~= nil then
        v1.sender = u19.BuyRobuxTransferSenderData.jsonDecode(a1.sender)
    end

    return v1
end

u20.descriptor = {
    name = "BuyRobuxPendingTransferData",
    fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxPendingTransferData",
}
u19.BuyRobuxPendingTransferData = u20

typeRegistry.default:register(u19.BuyRobuxPendingTransferData)

local u32 = {}
u32.__index = u32

function u32.new(a1) -- Line: 258; upvalues: u32 (val); types: a1: table?
    local v1 = {
        user_id = if a1 == nil then "" else if a1.user_id ~= nil then a1.user_id else "",
    }
    v1.display_name = if a1 == nil then
        ""
    else
        if a1.display_name ~= nil then a1.display_name else ""
    v1.thumbnail_url = if a1 == nil then
        ""
    else
        if a1.thumbnail_url ~= nil then a1.thumbnail_url else ""

    return (setmetatable(v1, u32))
end

function u32:encode() -- Line: 268; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.user_id ~= nil and self.user_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.user_id)
        v3 = v1
        v4 = v2
    end

    if self.display_name ~= nil and self.display_name ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.display_name)
        v3 = v1
        v4 = v2
    end

    if self.thumbnail_url ~= nil and self.thumbnail_url ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.thumbnail_url)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u32.decode(a1) -- Line: 292; upvalues: u32 (val), proto (val); types: a1: buffer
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
            v6.user_id = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.display_name = buffer.tostring(v4)
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.thumbnail_url = buffer.tostring(v4)
        end
    end

    return v6
end

function u32:jsonEncode() -- Line: 345
    local v1 = {}

    if self.user_id ~= nil and self.user_id ~= "" then
        v1.userId = self.user_id
    end

    if self.display_name ~= nil and self.display_name ~= "" then
        v1.displayName = self.display_name
    end

    if self.thumbnail_url ~= nil and self.thumbnail_url ~= "" then
        v1.thumbnailUrl = self.thumbnail_url
    end

    return v1
end

function u32.jsonDecode(a1) -- Line: 363; upvalues: u32 (val); types: a1: table
    local v1 = u32.new()

    if a1.user_id ~= nil then
        v1.user_id = a1.user_id
    end

    if a1.userId ~= nil then
        v1.user_id = a1.userId
    end

    if a1.display_name ~= nil then
        v1.display_name = a1.display_name
    end

    if a1.displayName ~= nil then
        v1.display_name = a1.displayName
    end

    if a1.thumbnail_url ~= nil then
        v1.thumbnail_url = a1.thumbnail_url
    end

    if a1.thumbnailUrl ~= nil then
        v1.thumbnail_url = a1.thumbnailUrl
    end

    return v1
end

u32.descriptor = {
    name = "BuyRobuxTransferSenderData",
    fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxTransferSenderData",
}
u19.BuyRobuxTransferSenderData = u32

typeRegistry.default:register(u19.BuyRobuxTransferSenderData)

return {
    BuyRobuxPendingTransferData = u19.BuyRobuxPendingTransferData,
    BuyRobuxTransferSenderData = u19.BuyRobuxTransferSenderData,
}