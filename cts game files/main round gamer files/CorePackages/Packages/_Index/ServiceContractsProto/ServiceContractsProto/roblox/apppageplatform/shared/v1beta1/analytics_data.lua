-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.analytics_data
-- Decompile time: 11.34 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local prop_condition = require(script.Parent.prop_condition)
local u25 = {}
u25.__index = u25

function u25.new(a1) -- Line: 107; upvalues: u25 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u25
    ))
end

function u25:encode() -- Line: 113; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "conditional" then
            local v5
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 3, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u25.decode(a1) -- Line: 136; upvalues: u25 (val), proto (val), u19 (val); types: a1: buffer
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
            v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "literal", value = buffer.tostring(v4)}
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {
                type = "conditional",
                value = u19.AnalyticsDataField_ConditionalOptions.decode(v4),
            }
        end
    end

    return v6
end

function u25:jsonEncode() -- Line: 190
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u25.jsonDecode(a1) -- Line: 206; upvalues: u25 (val), u19 (val); types: a1: table
    local v1 = u25.new()

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.AnalyticsDataField_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u25.descriptor = {name = "AnalyticsDataField", fullName = "roblox.apppageplatform.shared.v1beta1.AnalyticsDataField"}
u19.AnalyticsDataField = u25

typeRegistry.default:register(u19.AnalyticsDataField)

local u37 = {}
u37.__index = u37

function u37.new(a1) -- Line: 245; upvalues: u37 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u37))
end

function u37:encode() -- Line: 254; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.condition ~= nil then
        local v5
        v1 = self.condition:encode()
        v2, v5 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u37.decode(a1) -- Line: 279; upvalues: u37 (val), proto (val), prop_condition (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u37.new()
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
            v6.condition = prop_condition.PropCondition.decode(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "literal", value = buffer.tostring(v4)}
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
        end
    end

    return v6
end

function u37:jsonEncode() -- Line: 332
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u37.jsonDecode(a1) -- Line: 350; upvalues: u37 (val), prop_condition (val); types: a1: table
    local v1 = u37.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u37.descriptor = {
    name = "AnalyticsDataField_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.AnalyticsDataField_ConditionalOption = u37

typeRegistry.default:register(u19.AnalyticsDataField_ConditionalOption)

local u49 = {}
u49.__index = u49

function u49.new(a1) -- Line: 389; upvalues: u49 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u49
    ))
end

function u49:encode() -- Line: 397; upvalues: proto (val)
    local v1 = buffer.create(0)
    local v2 = 0

    if self.options ~= nil and #self.options > 0 then
        local v3, v4, v5

        for i, j in self.options do
            v4 = j:encode()
            v5, v3 = proto.writeTag(v1, v2, 1, proto.wireTypes.lengthDelimited)
            v5, v3 = proto.writeBuffer(v5, v3, v4, buffer.len(v4))
            v1 = v5
            v2 = v3
        end
    end

    local v6 = buffer.create(v2)
    buffer.copy(v6, 0, v1, 0, v2)

    return v6
end

function u49.decode(a1) -- Line: 414; upvalues: u49 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u49.new()
    local v6 = 0
    local v7 = a1

    while v6 < buffer.len(v7) do
        v2, v3, v4 = proto.readTag(v7, v6)
        v1 = v3
        v6 = v4

        if v1 == proto.wireTypes.varint then
            v3, v4 = proto.readVarInt(v7, v6)
            v6 = v4
        elseif v1 ~= proto.wireTypes.lengthDelimited then
            if v1 == proto.wireTypes.i32 then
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
            v6 = v4 + v3
        else
            v3, v4 = proto.readBuffer(v7, v6)
            v6 = v4

            table.insert(v5.options, (u19.AnalyticsDataField_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u49:jsonEncode() -- Line: 457
    local v1 = {}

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

    return v1
end

function u49.jsonDecode(a1) -- Line: 471; upvalues: u49 (val), u19 (val); types: a1: table
    local v1 = u49.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.AnalyticsDataField_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u49.descriptor = {
    name = "AnalyticsDataField_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.AnalyticsDataField_ConditionalOptions = u49

typeRegistry.default:register(u19.AnalyticsDataField_ConditionalOptions)

return {
    AnalyticsDataField = u19.AnalyticsDataField,
    AnalyticsDataField_ConditionalOption = u19.AnalyticsDataField_ConditionalOption,
    AnalyticsDataField_ConditionalOptions = u19.AnalyticsDataField_ConditionalOptions,
}