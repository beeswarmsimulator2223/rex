-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.custom_options
-- Decompile time: 2.88 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 44; upvalues: u20 (val); types: a1: table?
    local v1 = {name = if a1 == nil then "" else if a1.name ~= nil then a1.name else ""}
    v1.description = if a1 == nil then
        ""
    else
        if a1.description ~= nil then a1.description else ""

    return (setmetatable(v1, u20))
end

function u20.encode(a1) -- Line: 51; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.name ~= nil and a1.name ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.name)
        v3 = v1
        v4 = v2
    end

    if a1.description ~= nil and a1.description ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.description)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u20.decode(a1) -- Line: 70; upvalues: u20 (val), proto (val); types: a1: buffer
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
            v6.name = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.description = buffer.tostring(v4)
        end
    end

    return v6
end

function u20.jsonEncode(a1) -- Line: 118
    local v1 = {}

    if a1.name ~= nil and a1.name ~= "" then
        v1.name = a1.name
    end

    if a1.description ~= nil and a1.description ~= "" then
        v1.description = a1.description
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 132; upvalues: u20 (val); types: a1: table
    local v1 = u20.new()

    if a1.name ~= nil then
        v1.name = a1.name
    end

    if a1.description ~= nil then
        v1.description = a1.description
    end

    return v1
end

u20.descriptor = {
    name = "ClientSideHydrationField",
    fullName = "roblox.apppageplatform.shared.v1beta1.ClientSideHydrationField",
}
v1.ClientSideHydrationField = u20

typeRegistry.default:register(v1.ClientSideHydrationField)

return {ClientSideHydrationField = v1.ClientSideHydrationField}