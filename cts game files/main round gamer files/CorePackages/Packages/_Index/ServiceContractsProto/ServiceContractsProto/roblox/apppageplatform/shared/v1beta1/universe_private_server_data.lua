-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.universe_private_server_data
-- Decompile time: 3.47 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 45; upvalues: u20 (val); types: a1: table?
    return (setmetatable(
        {
            private_servers_enabled = if a1 == nil then
                false
            else
                if a1.private_servers_enabled ~= nil then a1.private_servers_enabled else false,
        },
        u20
    ))
end

function u20.encode(a1) -- Line: 55; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if a1.private_servers_enabled then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
        v1, v4 = proto.writeVarInt(v1, v4, if not a1.private_servers_enabled then 0 else 1)
        v2 = v1
        v3 = v4
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u20.decode(a1) -- Line: 69; upvalues: u20 (val), proto (val); types: a1: buffer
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
            v5.private_servers_enabled = v3
        end
    end

    return v5
end

function u20.jsonEncode(a1) -- Line: 112
    local v1 = {}

    if a1.private_servers_enabled then
        v1.privateServersEnabled = a1.private_servers_enabled
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 122; upvalues: u20 (val); types: a1: table
    local v1 = u20.new()

    if a1.private_servers_enabled ~= nil then
        v1.private_servers_enabled = a1.private_servers_enabled
    end

    if a1.privateServersEnabled ~= nil then
        v1.private_servers_enabled = a1.privateServersEnabled
    end

    return v1
end

u20.descriptor = {
    name = "UniversePrivateServerData",
    fullName = "roblox.apppageplatform.shared.v1beta1.UniversePrivateServerData",
}
v1.UniversePrivateServerData = u20

typeRegistry.default:register(v1.UniversePrivateServerData)

return {UniversePrivateServerData = v1.UniversePrivateServerData}