-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.config_driven_form_data
-- Decompile time: 5.22 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local struct = require(script.Parent.Parent.Parent.Parent.Parent.google.protobuf.struct)
local u31 = {}
u31.__index = u31

function u31.new(a1) -- Line: 51; upvalues: u31 (val); types: a1: table?
    local v1 = {saved = if a1 == nil then nil else if a1.saved ~= nil then a1.saved else nil}
    v1.catalogs = if a1 == nil then nil else if a1.catalogs ~= nil then a1.catalogs else nil
    v1.capabilities = if a1 == nil then
        nil
    else
        if a1.capabilities ~= nil then a1.capabilities else nil

    return (setmetatable(v1, u31))
end

function u31:encode() -- Line: 61; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.saved ~= nil then
        v1 = self.saved:encode()
        v2, v3 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.catalogs ~= nil then
        v1 = self.catalogs:encode()
        v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.capabilities ~= nil then
        v1 = self.capabilities:encode()
        v2, v3 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u31.decode(a1) -- Line: 88; upvalues: u31 (val), proto (val), struct (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u31.new()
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
            v6.saved = struct.Struct.decode(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.catalogs = struct.Struct.decode(v4)
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.capabilities = struct.Struct.decode(v4)
        end
    end

    return v6
end

function u31:jsonEncode() -- Line: 141
    local v1 = {}

    if self.saved ~= nil then
        v1.saved = self.saved:jsonEncode()
    end

    if self.catalogs ~= nil then
        v1.catalogs = self.catalogs:jsonEncode()
    end

    if self.capabilities ~= nil then
        v1.capabilities = self.capabilities:jsonEncode()
    end

    return v1
end

function u31.jsonDecode(a1) -- Line: 159; upvalues: u31 (val), struct (val); types: a1: table
    local v1 = u31.new()

    if a1.saved ~= nil then
        v1.saved = struct.Struct.jsonDecode(a1.saved)
    end

    if a1.catalogs ~= nil then
        v1.catalogs = struct.Struct.jsonDecode(a1.catalogs)
    end

    if a1.capabilities ~= nil then
        v1.capabilities = struct.Struct.jsonDecode(a1.capabilities)
    end

    return v1
end

u31.descriptor = {
    name = "ConfigDrivenFormInputData",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConfigDrivenFormInputData",
}
v1.ConfigDrivenFormInputData = u31

typeRegistry.default:register(v1.ConfigDrivenFormInputData)

return {ConfigDrivenFormInputData = v1.ConfigDrivenFormInputData}