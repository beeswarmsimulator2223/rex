-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.page_entry
-- Decompile time: 5.78 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local surfacing = require(script.Parent.surfacing)
local u25 = {}
u25.__index = u25

function u25.new(a1) -- Line: 49; upvalues: u25 (val); types: a1: table?
    local v1 = {
        roblox_component = if a1 == nil then "" else if a1.roblox_component ~= nil then a1.roblox_component else "",
    }
    v1.identifier = if a1 == nil then "" else if a1.identifier ~= nil then a1.identifier else ""
    v1.title = if a1 == nil then "" else if a1.title ~= nil then a1.title else ""
    v1.category = if a1 == nil then "" else if a1.category ~= nil then a1.category else ""
    v1.surfacing = if a1 == nil then nil else if a1.surfacing ~= nil then a1.surfacing else nil

    return (setmetatable(v1, u25))
end

function u25:encode() -- Line: 59; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.roblox_component ~= nil and self.roblox_component ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.roblox_component)
        v3 = v1
        v4 = v2
    end

    if self.identifier ~= nil and self.identifier ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.identifier)
        v3 = v1
        v4 = v2
    end

    if self.title ~= nil and self.title ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.title)
        v3 = v1
        v4 = v2
    end

    if self.category ~= nil and self.category ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.category)
        v3 = v1
        v4 = v2
    end

    if self.surfacing ~= nil then
        local v5
        v1 = self.surfacing:encode()
        v2, v5 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u25.decode(a1) -- Line: 94; upvalues: u25 (val), proto (val), surfacing (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u25.new()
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
            v6.roblox_component = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.identifier = buffer.tostring(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.title = buffer.tostring(v4)
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.category = buffer.tostring(v4)
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.surfacing = surfacing.Surfacing.decode(v4)
        end
    end

    return v6
end

function u25:jsonEncode() -- Line: 157
    local v1 = {}

    if self.roblox_component ~= nil and self.roblox_component ~= "" then
        v1.robloxComponent = self.roblox_component
    end

    if self.identifier ~= nil and self.identifier ~= "" then
        v1.identifier = self.identifier
    end

    if self.title ~= nil and self.title ~= "" then
        v1.title = self.title
    end

    if self.category ~= nil and self.category ~= "" then
        v1.category = self.category
    end

    if self.surfacing ~= nil then
        v1.surfacing = self.surfacing:jsonEncode()
    end

    return v1
end

function u25.jsonDecode(a1) -- Line: 183; upvalues: u25 (val), surfacing (val); types: a1: table
    local v1 = u25.new()

    if a1.roblox_component ~= nil then
        v1.roblox_component = a1.roblox_component
    end

    if a1.robloxComponent ~= nil then
        v1.roblox_component = a1.robloxComponent
    end

    if a1.identifier ~= nil then
        v1.identifier = a1.identifier
    end

    if a1.title ~= nil then
        v1.title = a1.title
    end

    if a1.category ~= nil then
        v1.category = a1.category
    end

    if a1.surfacing ~= nil then
        v1.surfacing = surfacing.Surfacing.jsonDecode(a1.surfacing)
    end

    return v1
end

u25.descriptor = {name = "PageEntry", fullName = "roblox.apppageplatform.shared.v1beta1.PageEntry"}
v1.PageEntry = u25

typeRegistry.default:register(v1.PageEntry)

return {PageEntry = v1.PageEntry}