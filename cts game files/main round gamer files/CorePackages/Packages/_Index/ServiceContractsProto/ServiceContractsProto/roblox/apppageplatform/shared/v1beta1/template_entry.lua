-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.template_entry
-- Decompile time: 3.46 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local ui_component_schema = require(script.Parent.ui_component_schema)
local u25 = {}
u25.__index = u25

function u25.new(a1) -- Line: 43; upvalues: u25 (val); types: a1: table?
    local v1 = {
        template = if a1 == nil then nil else if a1.template ~= nil then a1.template else nil,
    }
    v1.roblox_component = if a1 == nil then
        ""
    else
        if a1.roblox_component ~= nil then a1.roblox_component else ""

    return (setmetatable(v1, u25))
end

function u25:encode() -- Line: 50; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.template ~= nil then
        local v5
        v1 = self.template:encode()
        v2, v5 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    if self.roblox_component ~= nil and self.roblox_component ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.roblox_component)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u25.decode(a1) -- Line: 70; upvalues: u25 (val), proto (val), ui_component_schema (val); types: a1: buffer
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
            v6.template = ui_component_schema.UiComponentSchema.decode(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.roblox_component = buffer.tostring(v4)
        end
    end

    return v6
end

function u25:jsonEncode() -- Line: 119
    local v1 = {}

    if self.template ~= nil then
        v1.template = self.template:jsonEncode()
    end

    if self.roblox_component ~= nil and self.roblox_component ~= "" then
        v1.robloxComponent = self.roblox_component
    end

    return v1
end

function u25.jsonDecode(a1) -- Line: 133; upvalues: u25 (val), ui_component_schema (val); types: a1: table
    local v1 = u25.new()

    if a1.template ~= nil then
        v1.template = ui_component_schema.UiComponentSchema.jsonDecode(a1.template)
    end

    if a1.roblox_component ~= nil then
        v1.roblox_component = a1.roblox_component
    end

    if a1.robloxComponent ~= nil then
        v1.roblox_component = a1.robloxComponent
    end

    return v1
end

u25.descriptor = {name = "TemplateEntry", fullName = "roblox.apppageplatform.shared.v1beta1.TemplateEntry"}
v1.TemplateEntry = u25

typeRegistry.default:register(v1.TemplateEntry)

return {TemplateEntry = v1.TemplateEntry}