-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.prop_types_engine
-- Decompile time: 164.28 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local prop_condition = require(script.Parent.prop_condition)
local u25 = {}
u25.__index = u25

function u25.new(a1) -- Line: 1202; upvalues: u25 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u25
    ))
end

function u25:encode() -- Line: 1208; upvalues: proto (val), u19 (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, u19.AutomaticSize.toNumber(self.kind.value))
            v2 = v1
            v3 = v4
        elseif self.kind.type == "binding_path" then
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

function u25.decode(a1) -- Line: 1232; upvalues: u25 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u25.new()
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
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {
                    type = "conditional",
                    value = u19.AutomaticSizeProp_ConditionalOptions.decode(v4),
                }
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.AutomaticSize.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u25:jsonEncode() -- Line: 1289; upvalues: u19 (val)
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.AutomaticSize.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u25.jsonDecode(a1) -- Line: 1307; upvalues: u25 (val), u19 (val); types: a1: table
    local v1 = u25.new()

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.AutomaticSize.fromName(a1.literal) or a1.literal
        else
            u19.AutomaticSize.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.AutomaticSizeProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u25.descriptor = {name = "AutomaticSizeProp", fullName = "roblox.apppageplatform.shared.v1beta1.AutomaticSizeProp"}
u19.AutomaticSizeProp = u25

typeRegistry.default:register(u19.AutomaticSizeProp)

local u37 = {}
u37.__index = u37

function u37.new(a1) -- Line: 1351; upvalues: u37 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u37))
end

function u37:encode() -- Line: 1360; upvalues: proto (val), u19 (val)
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
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.AutomaticSize.toNumber(self.kind.value))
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

function u37.decode(a1)
    -- Line: 1386
    -- upvalues: u37 (val), proto (val), u19 (val), prop_condition (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u37.new()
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
                v6.condition = prop_condition.PropCondition.decode(v4)
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.AutomaticSize.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u37:jsonEncode() -- Line: 1442; upvalues: u19 (val)
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.AutomaticSize.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u37.jsonDecode(a1) -- Line: 1462; upvalues: u37 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u37.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.AutomaticSize.fromName(a1.literal) or a1.literal
        else
            u19.AutomaticSize.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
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
    name = "AutomaticSizeProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.AutomaticSizeProp_ConditionalOption = u37

typeRegistry.default:register(u19.AutomaticSizeProp_ConditionalOption)

local u49 = {}
u49.__index = u49

function u49.new(a1) -- Line: 1506; upvalues: u49 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u49
    ))
end

function u49:encode() -- Line: 1514; upvalues: proto (val)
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

function u49.decode(a1) -- Line: 1531; upvalues: u49 (val), proto (val), u19 (val); types: a1: buffer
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

            table.insert(v5.options, (u19.AutomaticSizeProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u49:jsonEncode() -- Line: 1574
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

function u49.jsonDecode(a1) -- Line: 1588; upvalues: u49 (val), u19 (val); types: a1: table
    local v1 = u49.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.AutomaticSizeProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u49.descriptor = {
    name = "AutomaticSizeProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.AutomaticSizeProp_ConditionalOptions = u49

typeRegistry.default:register(u19.AutomaticSizeProp_ConditionalOptions)

local u61 = {}
u61.__index = u61

function u61.new(a1) -- Line: 1619; upvalues: u61 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u61
    ))
end

function u61:encode() -- Line: 1625; upvalues: proto (val), u19 (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, u19.TextTruncate.toNumber(self.kind.value))
            v2 = v1
            v3 = v4
        elseif self.kind.type == "binding_path" then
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

function u61.decode(a1) -- Line: 1649; upvalues: u61 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u61.new()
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
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {
                    type = "conditional",
                    value = u19.TextTruncateProp_ConditionalOptions.decode(v4),
                }
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.TextTruncate.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u61:jsonEncode() -- Line: 1706; upvalues: u19 (val)
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.TextTruncate.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u61.jsonDecode(a1) -- Line: 1724; upvalues: u61 (val), u19 (val); types: a1: table
    local v1 = u61.new()

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.TextTruncate.fromName(a1.literal) or a1.literal
        else
            u19.TextTruncate.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.TextTruncateProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u61.descriptor = {name = "TextTruncateProp", fullName = "roblox.apppageplatform.shared.v1beta1.TextTruncateProp"}
u19.TextTruncateProp = u61

typeRegistry.default:register(u19.TextTruncateProp)

local u73 = {}
u73.__index = u73

function u73.new(a1) -- Line: 1768; upvalues: u73 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u73))
end

function u73:encode() -- Line: 1777; upvalues: proto (val), u19 (val)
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
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.TextTruncate.toNumber(self.kind.value))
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

function u73.decode(a1)
    -- Line: 1803
    -- upvalues: u73 (val), proto (val), u19 (val), prop_condition (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u73.new()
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
                v6.condition = prop_condition.PropCondition.decode(v4)
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.TextTruncate.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u73:jsonEncode() -- Line: 1859; upvalues: u19 (val)
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.TextTruncate.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u73.jsonDecode(a1) -- Line: 1879; upvalues: u73 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u73.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.TextTruncate.fromName(a1.literal) or a1.literal
        else
            u19.TextTruncate.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u73.descriptor = {
    name = "TextTruncateProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.TextTruncateProp_ConditionalOption = u73

typeRegistry.default:register(u19.TextTruncateProp_ConditionalOption)

local u85 = {}
u85.__index = u85

function u85.new(a1) -- Line: 1923; upvalues: u85 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u85
    ))
end

function u85:encode() -- Line: 1931; upvalues: proto (val)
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

function u85.decode(a1) -- Line: 1948; upvalues: u85 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u85.new()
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

            table.insert(v5.options, (u19.TextTruncateProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u85:jsonEncode() -- Line: 1991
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

function u85.jsonDecode(a1) -- Line: 2005; upvalues: u85 (val), u19 (val); types: a1: table
    local v1 = u85.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.TextTruncateProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u85.descriptor = {
    name = "TextTruncateProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.TextTruncateProp_ConditionalOptions = u85

typeRegistry.default:register(u19.TextTruncateProp_ConditionalOptions)

local u97 = {}
u97.__index = u97

function u97.new(a1) -- Line: 2036; upvalues: u97 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u97
    ))
end

function u97:encode() -- Line: 2042; upvalues: proto (val), u19 (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, u19.TextXAlignment.toNumber(self.kind.value))
            v2 = v1
            v3 = v4
        elseif self.kind.type == "binding_path" then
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

function u97.decode(a1) -- Line: 2066; upvalues: u97 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u97.new()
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
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {
                    type = "conditional",
                    value = u19.TextXAlignmentProp_ConditionalOptions.decode(v4),
                }
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.TextXAlignment.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u97:jsonEncode() -- Line: 2123; upvalues: u19 (val)
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.TextXAlignment.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u97.jsonDecode(a1) -- Line: 2141; upvalues: u97 (val), u19 (val); types: a1: table
    local v1 = u97.new()

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.TextXAlignment.fromName(a1.literal) or a1.literal
        else
            u19.TextXAlignment.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.TextXAlignmentProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u97.descriptor = {name = "TextXAlignmentProp", fullName = "roblox.apppageplatform.shared.v1beta1.TextXAlignmentProp"}
u19.TextXAlignmentProp = u97

typeRegistry.default:register(u19.TextXAlignmentProp)

local u109 = {}
u109.__index = u109

function u109.new(a1) -- Line: 2185; upvalues: u109 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u109))
end

function u109:encode() -- Line: 2194; upvalues: proto (val), u19 (val)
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
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.TextXAlignment.toNumber(self.kind.value))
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

function u109.decode(a1)
    -- Line: 2220
    -- upvalues: u109 (val), proto (val), u19 (val), prop_condition (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u109.new()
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
                v6.condition = prop_condition.PropCondition.decode(v4)
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.TextXAlignment.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u109:jsonEncode() -- Line: 2276; upvalues: u19 (val)
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.TextXAlignment.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u109.jsonDecode(a1) -- Line: 2296; upvalues: u109 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u109.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.TextXAlignment.fromName(a1.literal) or a1.literal
        else
            u19.TextXAlignment.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u109.descriptor = {
    name = "TextXAlignmentProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.TextXAlignmentProp_ConditionalOption = u109

typeRegistry.default:register(u19.TextXAlignmentProp_ConditionalOption)

local u121 = {}
u121.__index = u121

function u121.new(a1) -- Line: 2340; upvalues: u121 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u121
    ))
end

function u121:encode() -- Line: 2348; upvalues: proto (val)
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

function u121.decode(a1) -- Line: 2365; upvalues: u121 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u121.new()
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

            table.insert(v5.options, (u19.TextXAlignmentProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u121:jsonEncode() -- Line: 2408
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

function u121.jsonDecode(a1) -- Line: 2422; upvalues: u121 (val), u19 (val); types: a1: table
    local v1 = u121.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.TextXAlignmentProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u121.descriptor = {
    name = "TextXAlignmentProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.TextXAlignmentProp_ConditionalOptions = u121

typeRegistry.default:register(u19.TextXAlignmentProp_ConditionalOptions)

local u133 = {}
u133.__index = u133

function u133.new(a1) -- Line: 2453; upvalues: u133 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u133
    ))
end

function u133:encode() -- Line: 2459; upvalues: proto (val), u19 (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, u19.TextYAlignment.toNumber(self.kind.value))
            v2 = v1
            v3 = v4
        elseif self.kind.type == "binding_path" then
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

function u133.decode(a1) -- Line: 2483; upvalues: u133 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u133.new()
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
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {
                    type = "conditional",
                    value = u19.TextYAlignmentProp_ConditionalOptions.decode(v4),
                }
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.TextYAlignment.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u133:jsonEncode() -- Line: 2540; upvalues: u19 (val)
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.TextYAlignment.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u133.jsonDecode(a1) -- Line: 2558; upvalues: u133 (val), u19 (val); types: a1: table
    local v1 = u133.new()

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.TextYAlignment.fromName(a1.literal) or a1.literal
        else
            u19.TextYAlignment.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.TextYAlignmentProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u133.descriptor = {name = "TextYAlignmentProp", fullName = "roblox.apppageplatform.shared.v1beta1.TextYAlignmentProp"}
u19.TextYAlignmentProp = u133

typeRegistry.default:register(u19.TextYAlignmentProp)

local u145 = {}
u145.__index = u145

function u145.new(a1) -- Line: 2602; upvalues: u145 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u145))
end

function u145:encode() -- Line: 2611; upvalues: proto (val), u19 (val)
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
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.TextYAlignment.toNumber(self.kind.value))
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

function u145.decode(a1)
    -- Line: 2637
    -- upvalues: u145 (val), proto (val), u19 (val), prop_condition (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u145.new()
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
                v6.condition = prop_condition.PropCondition.decode(v4)
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.TextYAlignment.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u145:jsonEncode() -- Line: 2693; upvalues: u19 (val)
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.TextYAlignment.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u145.jsonDecode(a1) -- Line: 2713; upvalues: u145 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u145.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.TextYAlignment.fromName(a1.literal) or a1.literal
        else
            u19.TextYAlignment.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u145.descriptor = {
    name = "TextYAlignmentProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.TextYAlignmentProp_ConditionalOption = u145

typeRegistry.default:register(u19.TextYAlignmentProp_ConditionalOption)

local u157 = {}
u157.__index = u157

function u157.new(a1) -- Line: 2757; upvalues: u157 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u157
    ))
end

function u157:encode() -- Line: 2765; upvalues: proto (val)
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

function u157.decode(a1) -- Line: 2782; upvalues: u157 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u157.new()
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

            table.insert(v5.options, (u19.TextYAlignmentProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u157:jsonEncode() -- Line: 2825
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

function u157.jsonDecode(a1) -- Line: 2839; upvalues: u157 (val), u19 (val); types: a1: table
    local v1 = u157.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.TextYAlignmentProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u157.descriptor = {
    name = "TextYAlignmentProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.TextYAlignmentProp_ConditionalOptions = u157

typeRegistry.default:register(u19.TextYAlignmentProp_ConditionalOptions)

local u169 = {}
u169.__index = u169

function u169.new(a1) -- Line: 2870; upvalues: u169 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u169
    ))
end

function u169:encode() -- Line: 2876; upvalues: proto (val), u19 (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, u19.UIFlexMode.toNumber(self.kind.value))
            v2 = v1
            v3 = v4
        elseif self.kind.type == "binding_path" then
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

function u169.decode(a1) -- Line: 2899; upvalues: u169 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u169.new()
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
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {
                    type = "conditional",
                    value = u19.UIFlexModeProp_ConditionalOptions.decode(v4),
                }
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.UIFlexMode.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u169:jsonEncode() -- Line: 2956; upvalues: u19 (val)
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.UIFlexMode.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u169.jsonDecode(a1) -- Line: 2974; upvalues: u169 (val), u19 (val); types: a1: table
    local v1 = u169.new()

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.UIFlexMode.fromName(a1.literal) or a1.literal
        else
            u19.UIFlexMode.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.UIFlexModeProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u169.descriptor = {name = "UIFlexModeProp", fullName = "roblox.apppageplatform.shared.v1beta1.UIFlexModeProp"}
u19.UIFlexModeProp = u169

typeRegistry.default:register(u19.UIFlexModeProp)

local u181 = {}
u181.__index = u181

function u181.new(a1) -- Line: 3018; upvalues: u181 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u181))
end

function u181:encode() -- Line: 3027; upvalues: proto (val), u19 (val)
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
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.UIFlexMode.toNumber(self.kind.value))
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

function u181.decode(a1)
    -- Line: 3052
    -- upvalues: u181 (val), proto (val), u19 (val), prop_condition (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u181.new()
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
                v6.condition = prop_condition.PropCondition.decode(v4)
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.UIFlexMode.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u181:jsonEncode() -- Line: 3108; upvalues: u19 (val)
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.UIFlexMode.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u181.jsonDecode(a1) -- Line: 3128; upvalues: u181 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u181.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.UIFlexMode.fromName(a1.literal) or a1.literal
        else
            u19.UIFlexMode.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u181.descriptor = {
    name = "UIFlexModeProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.UIFlexModeProp_ConditionalOption = u181

typeRegistry.default:register(u19.UIFlexModeProp_ConditionalOption)

local u193 = {}
u193.__index = u193

function u193.new(a1) -- Line: 3172; upvalues: u193 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u193
    ))
end

function u193:encode() -- Line: 3180; upvalues: proto (val)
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

function u193.decode(a1) -- Line: 3197; upvalues: u193 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u193.new()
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

            table.insert(v5.options, (u19.UIFlexModeProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u193:jsonEncode() -- Line: 3240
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

function u193.jsonDecode(a1) -- Line: 3254; upvalues: u193 (val), u19 (val); types: a1: table
    local v1 = u193.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.UIFlexModeProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u193.descriptor = {
    name = "UIFlexModeProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.UIFlexModeProp_ConditionalOptions = u193

typeRegistry.default:register(u19.UIFlexModeProp_ConditionalOptions)

local u205 = {}
u205.__index = u205

function u205.new(a1) -- Line: 3285; upvalues: u205 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u205
    ))
end

function u205:encode() -- Line: 3291; upvalues: proto (val), u19 (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, u19.ScaleType.toNumber(self.kind.value))
            v2 = v1
            v3 = v4
        elseif self.kind.type == "binding_path" then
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

function u205.decode(a1) -- Line: 3314; upvalues: u205 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u205.new()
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
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {
                    type = "conditional",
                    value = u19.ScaleTypeProp_ConditionalOptions.decode(v4),
                }
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.ScaleType.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u205:jsonEncode() -- Line: 3371; upvalues: u19 (val)
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.ScaleType.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u205.jsonDecode(a1) -- Line: 3389; upvalues: u205 (val), u19 (val); types: a1: table
    local v1 = u205.new()

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.ScaleType.fromName(a1.literal) or a1.literal
        else
            u19.ScaleType.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.ScaleTypeProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u205.descriptor = {name = "ScaleTypeProp", fullName = "roblox.apppageplatform.shared.v1beta1.ScaleTypeProp"}
u19.ScaleTypeProp = u205

typeRegistry.default:register(u19.ScaleTypeProp)

local u217 = {}
u217.__index = u217

function u217.new(a1) -- Line: 3433; upvalues: u217 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u217))
end

function u217:encode() -- Line: 3442; upvalues: proto (val), u19 (val)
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
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.ScaleType.toNumber(self.kind.value))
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

function u217.decode(a1)
    -- Line: 3467
    -- upvalues: u217 (val), proto (val), u19 (val), prop_condition (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u217.new()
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
                v6.condition = prop_condition.PropCondition.decode(v4)
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.ScaleType.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u217:jsonEncode() -- Line: 3523; upvalues: u19 (val)
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.ScaleType.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u217.jsonDecode(a1) -- Line: 3543; upvalues: u217 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u217.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.ScaleType.fromName(a1.literal) or a1.literal
        else
            u19.ScaleType.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u217.descriptor = {
    name = "ScaleTypeProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.ScaleTypeProp_ConditionalOption = u217

typeRegistry.default:register(u19.ScaleTypeProp_ConditionalOption)

local u229 = {}
u229.__index = u229

function u229.new(a1) -- Line: 3585; upvalues: u229 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u229
    ))
end

function u229:encode() -- Line: 3593; upvalues: proto (val)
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

function u229.decode(a1) -- Line: 3610; upvalues: u229 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u229.new()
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

            table.insert(v5.options, (u19.ScaleTypeProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u229:jsonEncode() -- Line: 3653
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

function u229.jsonDecode(a1) -- Line: 3667; upvalues: u229 (val), u19 (val); types: a1: table
    local v1 = u229.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.ScaleTypeProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u229.descriptor = {
    name = "ScaleTypeProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.ScaleTypeProp_ConditionalOptions = u229

typeRegistry.default:register(u19.ScaleTypeProp_ConditionalOptions)

local u241 = {}
u241.__index = u241

function u241.new(a1) -- Line: 3698; upvalues: u241 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u241
    ))
end

function u241:encode() -- Line: 3704; upvalues: proto (val), u19 (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, u19.ResamplerMode.toNumber(self.kind.value))
            v2 = v1
            v3 = v4
        elseif self.kind.type == "binding_path" then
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

function u241.decode(a1) -- Line: 3728; upvalues: u241 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u241.new()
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
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {
                    type = "conditional",
                    value = u19.ResamplerModeProp_ConditionalOptions.decode(v4),
                }
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.ResamplerMode.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u241:jsonEncode() -- Line: 3785; upvalues: u19 (val)
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.ResamplerMode.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u241.jsonDecode(a1) -- Line: 3803; upvalues: u241 (val), u19 (val); types: a1: table
    local v1 = u241.new()

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.ResamplerMode.fromName(a1.literal) or a1.literal
        else
            u19.ResamplerMode.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.ResamplerModeProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u241.descriptor = {name = "ResamplerModeProp", fullName = "roblox.apppageplatform.shared.v1beta1.ResamplerModeProp"}
u19.ResamplerModeProp = u241

typeRegistry.default:register(u19.ResamplerModeProp)

local u253 = {}
u253.__index = u253

function u253.new(a1) -- Line: 3847; upvalues: u253 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u253))
end

function u253:encode() -- Line: 3856; upvalues: proto (val), u19 (val)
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
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.ResamplerMode.toNumber(self.kind.value))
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

function u253.decode(a1)
    -- Line: 3882
    -- upvalues: u253 (val), proto (val), u19 (val), prop_condition (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u253.new()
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
                v6.condition = prop_condition.PropCondition.decode(v4)
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.ResamplerMode.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u253:jsonEncode() -- Line: 3938; upvalues: u19 (val)
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.ResamplerMode.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u253.jsonDecode(a1) -- Line: 3958; upvalues: u253 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u253.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.ResamplerMode.fromName(a1.literal) or a1.literal
        else
            u19.ResamplerMode.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u253.descriptor = {
    name = "ResamplerModeProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.ResamplerModeProp_ConditionalOption = u253

typeRegistry.default:register(u19.ResamplerModeProp_ConditionalOption)

local u265 = {}
u265.__index = u265

function u265.new(a1) -- Line: 4002; upvalues: u265 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u265
    ))
end

function u265:encode() -- Line: 4010; upvalues: proto (val)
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

function u265.decode(a1) -- Line: 4027; upvalues: u265 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u265.new()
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

            table.insert(v5.options, (u19.ResamplerModeProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u265:jsonEncode() -- Line: 4070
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

function u265.jsonDecode(a1) -- Line: 4084; upvalues: u265 (val), u19 (val); types: a1: table
    local v1 = u265.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.ResamplerModeProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u265.descriptor = {
    name = "ResamplerModeProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.ResamplerModeProp_ConditionalOptions = u265

typeRegistry.default:register(u19.ResamplerModeProp_ConditionalOptions)

local u277 = {}
u277.__index = u277

function u277.new(a1) -- Line: 4115; upvalues: u277 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u277
    ))
end

function u277:encode() -- Line: 4121; upvalues: proto (val), u19 (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, u19.SizeConstraint.toNumber(self.kind.value))
            v2 = v1
            v3 = v4
        elseif self.kind.type == "binding_path" then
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

function u277.decode(a1) -- Line: 4145; upvalues: u277 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u277.new()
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
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {
                    type = "conditional",
                    value = u19.SizeConstraintProp_ConditionalOptions.decode(v4),
                }
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.SizeConstraint.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u277:jsonEncode() -- Line: 4202; upvalues: u19 (val)
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.SizeConstraint.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u277.jsonDecode(a1) -- Line: 4220; upvalues: u277 (val), u19 (val); types: a1: table
    local v1 = u277.new()

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.SizeConstraint.fromName(a1.literal) or a1.literal
        else
            u19.SizeConstraint.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.SizeConstraintProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u277.descriptor = {name = "SizeConstraintProp", fullName = "roblox.apppageplatform.shared.v1beta1.SizeConstraintProp"}
u19.SizeConstraintProp = u277

typeRegistry.default:register(u19.SizeConstraintProp)

local u289 = {}
u289.__index = u289

function u289.new(a1) -- Line: 4264; upvalues: u289 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u289))
end

function u289:encode() -- Line: 4273; upvalues: proto (val), u19 (val)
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
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.SizeConstraint.toNumber(self.kind.value))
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

function u289.decode(a1)
    -- Line: 4299
    -- upvalues: u289 (val), proto (val), u19 (val), prop_condition (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u289.new()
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
                v6.condition = prop_condition.PropCondition.decode(v4)
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.SizeConstraint.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u289:jsonEncode() -- Line: 4355; upvalues: u19 (val)
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.SizeConstraint.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u289.jsonDecode(a1) -- Line: 4375; upvalues: u289 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u289.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.SizeConstraint.fromName(a1.literal) or a1.literal
        else
            u19.SizeConstraint.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u289.descriptor = {
    name = "SizeConstraintProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.SizeConstraintProp_ConditionalOption = u289

typeRegistry.default:register(u19.SizeConstraintProp_ConditionalOption)

local u301 = {}
u301.__index = u301

function u301.new(a1) -- Line: 4419; upvalues: u301 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u301
    ))
end

function u301:encode() -- Line: 4427; upvalues: proto (val)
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

function u301.decode(a1) -- Line: 4444; upvalues: u301 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u301.new()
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

            table.insert(v5.options, (u19.SizeConstraintProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u301:jsonEncode() -- Line: 4487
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

function u301.jsonDecode(a1) -- Line: 4501; upvalues: u301 (val), u19 (val); types: a1: table
    local v1 = u301.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.SizeConstraintProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u301.descriptor = {
    name = "SizeConstraintProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.SizeConstraintProp_ConditionalOptions = u301

typeRegistry.default:register(u19.SizeConstraintProp_ConditionalOptions)

local u313 = {}
u313.__index = u313

function u313.new(a1) -- Line: 4532; upvalues: u313 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u313
    ))
end

function u313:encode() -- Line: 4538; upvalues: proto (val), u19 (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, u19.HorizontalAlignment.toNumber(self.kind.value))
            v2 = v1
            v3 = v4
        elseif self.kind.type == "binding_path" then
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

function u313.decode(a1) -- Line: 4562; upvalues: u313 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u313.new()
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
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {
                    type = "conditional",
                    value = u19.HorizontalAlignmentProp_ConditionalOptions.decode(v4),
                }
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.HorizontalAlignment.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u313:jsonEncode() -- Line: 4621; upvalues: u19 (val)
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.HorizontalAlignment.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u313.jsonDecode(a1) -- Line: 4639; upvalues: u313 (val), u19 (val); types: a1: table
    local v1 = u313.new()

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.HorizontalAlignment.fromName(a1.literal) or a1.literal
        else
            u19.HorizontalAlignment.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.HorizontalAlignmentProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u313.descriptor = {
    name = "HorizontalAlignmentProp",
    fullName = "roblox.apppageplatform.shared.v1beta1.HorizontalAlignmentProp",
}
u19.HorizontalAlignmentProp = u313

typeRegistry.default:register(u19.HorizontalAlignmentProp)

local u325 = {}
u325.__index = u325

function u325.new(a1) -- Line: 4683; upvalues: u325 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u325))
end

function u325:encode() -- Line: 4692; upvalues: proto (val), u19 (val)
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
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.HorizontalAlignment.toNumber(self.kind.value))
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

function u325.decode(a1)
    -- Line: 4720
    -- upvalues: u325 (val), proto (val), u19 (val), prop_condition (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u325.new()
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
                v6.condition = prop_condition.PropCondition.decode(v4)
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.HorizontalAlignment.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u325:jsonEncode() -- Line: 4778; upvalues: u19 (val)
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.HorizontalAlignment.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u325.jsonDecode(a1) -- Line: 4800; upvalues: u325 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u325.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.HorizontalAlignment.fromName(a1.literal) or a1.literal
        else
            u19.HorizontalAlignment.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u325.descriptor = {
    name = "HorizontalAlignmentProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.HorizontalAlignmentProp_ConditionalOption = u325

typeRegistry.default:register(u19.HorizontalAlignmentProp_ConditionalOption)

local u337 = {}
u337.__index = u337

function u337.new(a1) -- Line: 4844; upvalues: u337 (val); types: a1: table?
    return (setmetatable(
        {
            option = if a1 == nil then {} else if a1.option ~= nil then a1.option else {},
        },
        u337
    ))
end

function u337:encode() -- Line: 4852; upvalues: proto (val)
    local v1 = buffer.create(0)
    local v2 = 0

    if self.option ~= nil and #self.option > 0 then
        local v3, v4, v5

        for i, j in self.option do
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

function u337.decode(a1) -- Line: 4871; upvalues: u337 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u337.new()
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

            table.insert(v5.option, (u19.HorizontalAlignmentProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u337:jsonEncode() -- Line: 4916
    local v1 = {}

    if self.option ~= nil then
        local v2 = #self.option

        if v2 > 0 then
            v2 = {}

            for i, j in self.option do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.option = v2
        end
    end

    return v1
end

function u337.jsonDecode(a1) -- Line: 4932; upvalues: u337 (val), u19 (val); types: a1: table
    local v1 = u337.new()

    if a1.option ~= nil then
        local v2 = {}

        for i, j in a1.option do
            table.insert(v2, (u19.HorizontalAlignmentProp_ConditionalOption.jsonDecode(j)))
        end

        v1.option = v2
    end

    return v1
end

u337.descriptor = {
    name = "HorizontalAlignmentProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.HorizontalAlignmentProp_ConditionalOptions = u337

typeRegistry.default:register(u19.HorizontalAlignmentProp_ConditionalOptions)

local u349 = {}
u349.__index = u349

function u349.new(a1) -- Line: 4963; upvalues: u349 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u349
    ))
end

function u349:encode() -- Line: 4969; upvalues: proto (val), u19 (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, u19.SelectionBehavior.toNumber(self.kind.value))
            v2 = v1
            v3 = v4
        elseif self.kind.type == "binding_path" then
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

function u349.decode(a1) -- Line: 4993; upvalues: u349 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u349.new()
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
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {
                    type = "conditional",
                    value = u19.SelectionBehaviorProp_ConditionalOptions.decode(v4),
                }
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.SelectionBehavior.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u349:jsonEncode() -- Line: 5052; upvalues: u19 (val)
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.SelectionBehavior.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u349.jsonDecode(a1) -- Line: 5070; upvalues: u349 (val), u19 (val); types: a1: table
    local v1 = u349.new()

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.SelectionBehavior.fromName(a1.literal) or a1.literal
        else
            u19.SelectionBehavior.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.SelectionBehaviorProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u349.descriptor = {
    name = "SelectionBehaviorProp",
    fullName = "roblox.apppageplatform.shared.v1beta1.SelectionBehaviorProp",
}
u19.SelectionBehaviorProp = u349

typeRegistry.default:register(u19.SelectionBehaviorProp)

local u361 = {}
u361.__index = u361

function u361.new(a1) -- Line: 5114; upvalues: u361 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u361))
end

function u361:encode() -- Line: 5123; upvalues: proto (val), u19 (val)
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
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.SelectionBehavior.toNumber(self.kind.value))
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

function u361.decode(a1)
    -- Line: 5149
    -- upvalues: u361 (val), proto (val), u19 (val), prop_condition (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u361.new()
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
                v6.condition = prop_condition.PropCondition.decode(v4)
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.SelectionBehavior.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u361:jsonEncode() -- Line: 5205; upvalues: u19 (val)
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.SelectionBehavior.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u361.jsonDecode(a1) -- Line: 5225; upvalues: u361 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u361.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.SelectionBehavior.fromName(a1.literal) or a1.literal
        else
            u19.SelectionBehavior.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u361.descriptor = {
    name = "SelectionBehaviorProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.SelectionBehaviorProp_ConditionalOption = u361

typeRegistry.default:register(u19.SelectionBehaviorProp_ConditionalOption)

local u373 = {}
u373.__index = u373

function u373.new(a1) -- Line: 5269; upvalues: u373 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u373
    ))
end

function u373:encode() -- Line: 5277; upvalues: proto (val)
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

function u373.decode(a1) -- Line: 5296; upvalues: u373 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u373.new()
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

            table.insert(v5.options, (u19.SelectionBehaviorProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u373:jsonEncode() -- Line: 5341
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

function u373.jsonDecode(a1) -- Line: 5357; upvalues: u373 (val), u19 (val); types: a1: table
    local v1 = u373.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.SelectionBehaviorProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u373.descriptor = {
    name = "SelectionBehaviorProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.SelectionBehaviorProp_ConditionalOptions = u373

typeRegistry.default:register(u19.SelectionBehaviorProp_ConditionalOptions)

local u385 = {}
u385.__index = u385

function u385.new(a1) -- Line: 5388; upvalues: u385 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u385
    ))
end

function u385:encode() -- Line: 5394; upvalues: proto (val), u19 (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, u19.KeyCode.toNumber(self.kind.value))
            v2 = v1
            v3 = v4
        elseif self.kind.type == "binding_path" then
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

function u385.decode(a1) -- Line: 5417; upvalues: u385 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u385.new()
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
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {
                    type = "conditional",
                    value = u19.KeyCodeProp_ConditionalOptions.decode(v4),
                }
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.KeyCode.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u385:jsonEncode() -- Line: 5473; upvalues: u19 (val)
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.KeyCode.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u385.jsonDecode(a1) -- Line: 5491; upvalues: u385 (val), u19 (val); types: a1: table
    local v1 = u385.new()

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.KeyCode.fromName(a1.literal) or a1.literal
        else
            u19.KeyCode.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.KeyCodeProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u385.descriptor = {name = "KeyCodeProp", fullName = "roblox.apppageplatform.shared.v1beta1.KeyCodeProp"}
u19.KeyCodeProp = u385

typeRegistry.default:register(u19.KeyCodeProp)

local u397 = {}
u397.__index = u397

function u397.new(a1) -- Line: 5533; upvalues: u397 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u397))
end

function u397:encode() -- Line: 5542; upvalues: proto (val), u19 (val)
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
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.KeyCode.toNumber(self.kind.value))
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

function u397.decode(a1)
    -- Line: 5567
    -- upvalues: u397 (val), proto (val), u19 (val), prop_condition (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u397.new()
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
                v6.condition = prop_condition.PropCondition.decode(v4)
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.KeyCode.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u397:jsonEncode() -- Line: 5623; upvalues: u19 (val)
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.KeyCode.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u397.jsonDecode(a1) -- Line: 5643; upvalues: u397 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u397.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.KeyCode.fromName(a1.literal) or a1.literal
        else
            u19.KeyCode.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u397.descriptor = {
    name = "KeyCodeProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.KeyCodeProp_ConditionalOption = u397

typeRegistry.default:register(u19.KeyCodeProp_ConditionalOption)

local u409 = {}
u409.__index = u409

function u409.new(a1) -- Line: 5685; upvalues: u409 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u409
    ))
end

function u409:encode() -- Line: 5693; upvalues: proto (val)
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

function u409.decode(a1) -- Line: 5710; upvalues: u409 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u409.new()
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

            table.insert(v5.options, (u19.KeyCodeProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u409:jsonEncode() -- Line: 5753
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

function u409.jsonDecode(a1) -- Line: 5767; upvalues: u409 (val), u19 (val); types: a1: table
    local v1 = u409.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.KeyCodeProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u409.descriptor = {
    name = "KeyCodeProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.KeyCodeProp_ConditionalOptions = u409

typeRegistry.default:register(u19.KeyCodeProp_ConditionalOptions)

local u421 = {}
u421.__index = u421

function u421.new(a1) -- Line: 5796; upvalues: u421 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u421
    ))
end

function u421:encode() -- Line: 5802; upvalues: proto (val), u19 (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, u19.VerticalAlignment.toNumber(self.kind.value))
            v2 = v1
            v3 = v4
        elseif self.kind.type == "binding_path" then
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

function u421.decode(a1) -- Line: 5826; upvalues: u421 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u421.new()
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
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {
                    type = "conditional",
                    value = u19.VerticalAlignmentProp_ConditionalOptions.decode(v4),
                }
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.VerticalAlignment.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u421:jsonEncode() -- Line: 5885; upvalues: u19 (val)
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.VerticalAlignment.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u421.jsonDecode(a1) -- Line: 5903; upvalues: u421 (val), u19 (val); types: a1: table
    local v1 = u421.new()

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.VerticalAlignment.fromName(a1.literal) or a1.literal
        else
            u19.VerticalAlignment.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.VerticalAlignmentProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u421.descriptor = {
    name = "VerticalAlignmentProp",
    fullName = "roblox.apppageplatform.shared.v1beta1.VerticalAlignmentProp",
}
u19.VerticalAlignmentProp = u421

typeRegistry.default:register(u19.VerticalAlignmentProp)

local u433 = {}
u433.__index = u433

function u433.new(a1) -- Line: 5947; upvalues: u433 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u433))
end

function u433:encode() -- Line: 5956; upvalues: proto (val), u19 (val)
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
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.VerticalAlignment.toNumber(self.kind.value))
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

function u433.decode(a1)
    -- Line: 5982
    -- upvalues: u433 (val), proto (val), u19 (val), prop_condition (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u433.new()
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
                v6.condition = prop_condition.PropCondition.decode(v4)
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.VerticalAlignment.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u433:jsonEncode() -- Line: 6038; upvalues: u19 (val)
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.VerticalAlignment.toNumber(self.kind.value)
            else
                self.kind.value
            v1.literal = value_2

            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u433.jsonDecode(a1) -- Line: 6058; upvalues: u433 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u433.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.VerticalAlignment.fromName(a1.literal) or a1.literal
        else
            u19.VerticalAlignment.fromNumber(a1.literal) or a1.literal
        v2.value = literal_2
        v1.kind = v2
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u433.descriptor = {
    name = "VerticalAlignmentProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.VerticalAlignmentProp_ConditionalOption = u433

typeRegistry.default:register(u19.VerticalAlignmentProp_ConditionalOption)

local u445 = {}
u445.__index = u445

function u445.new(a1) -- Line: 6102; upvalues: u445 (val); types: a1: table?
    return (setmetatable(
        {
            option = if a1 == nil then {} else if a1.option ~= nil then a1.option else {},
        },
        u445
    ))
end

function u445:encode() -- Line: 6110; upvalues: proto (val)
    local v1 = buffer.create(0)
    local v2 = 0

    if self.option ~= nil and #self.option > 0 then
        local v3, v4, v5

        for i, j in self.option do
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

function u445.decode(a1) -- Line: 6129; upvalues: u445 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u445.new()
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

            table.insert(v5.option, (u19.VerticalAlignmentProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u445:jsonEncode() -- Line: 6174
    local v1 = {}

    if self.option ~= nil then
        local v2 = #self.option

        if v2 > 0 then
            v2 = {}

            for i, j in self.option do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.option = v2
        end
    end

    return v1
end

function u445.jsonDecode(a1) -- Line: 6190; upvalues: u445 (val), u19 (val); types: a1: table
    local v1 = u445.new()

    if a1.option ~= nil then
        local v2 = {}

        for i, j in a1.option do
            table.insert(v2, (u19.VerticalAlignmentProp_ConditionalOption.jsonDecode(j)))
        end

        v1.option = v2
    end

    return v1
end

u445.descriptor = {
    name = "VerticalAlignmentProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.VerticalAlignmentProp_ConditionalOptions = u445

typeRegistry.default:register(u19.VerticalAlignmentProp_ConditionalOptions)

u19.AutomaticSize = {
    fromNumber = function(a1) -- Line: 6218; types: a1: number
        if a1 == 0 then
            return "AUTOMATIC_SIZE_INVALID"
        end

        if a1 == 1 then
            return "AUTOMATIC_SIZE_NONE"
        end

        if a1 == 2 then
            return "AUTOMATIC_SIZE_X"
        end

        if a1 == 3 then
            return "AUTOMATIC_SIZE_Y"
        end

        if a1 == 4 then
            return "AUTOMATIC_SIZE_XY"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 6234
        if a1 == "AUTOMATIC_SIZE_INVALID" then
            return 0
        end

        if a1 == "AUTOMATIC_SIZE_NONE" then
            return 1
        end

        if a1 == "AUTOMATIC_SIZE_X" then
            return 2
        end

        if a1 == "AUTOMATIC_SIZE_Y" then
            return 3
        end

        if a1 == "AUTOMATIC_SIZE_XY" then
            return 4
        end

        return a1
    end,
    fromName = function(a1) -- Line: 6250; types: a1: string
        if a1 == "AUTOMATIC_SIZE_INVALID" then
            return "AUTOMATIC_SIZE_INVALID"
        end

        if a1 == "AUTOMATIC_SIZE_NONE" then
            return "AUTOMATIC_SIZE_NONE"
        end

        if a1 == "AUTOMATIC_SIZE_X" then
            return "AUTOMATIC_SIZE_X"
        end

        if a1 == "AUTOMATIC_SIZE_Y" then
            return "AUTOMATIC_SIZE_Y"
        end

        if a1 == "AUTOMATIC_SIZE_XY" then
            return "AUTOMATIC_SIZE_XY"
        end

        return nil
    end,
}
u19.TextTruncate = {
    fromNumber = function(a1) -- Line: 6268; types: a1: number
        if a1 == 0 then
            return "TEXT_TRUNCATE_INVALID"
        end

        if a1 == 1 then
            return "TEXT_TRUNCATE_NONE"
        end

        if a1 == 2 then
            return "TEXT_TRUNCATE_AT_END"
        end

        if a1 == 3 then
            return "TEXT_TRUNCATE_SPLIT_WORD"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 6282
        if a1 == "TEXT_TRUNCATE_INVALID" then
            return 0
        end

        if a1 == "TEXT_TRUNCATE_NONE" then
            return 1
        end

        if a1 == "TEXT_TRUNCATE_AT_END" then
            return 2
        end

        if a1 == "TEXT_TRUNCATE_SPLIT_WORD" then
            return 3
        end

        return a1
    end,
    fromName = function(a1) -- Line: 6296; types: a1: string
        if a1 == "TEXT_TRUNCATE_INVALID" then
            return "TEXT_TRUNCATE_INVALID"
        end

        if a1 == "TEXT_TRUNCATE_NONE" then
            return "TEXT_TRUNCATE_NONE"
        end

        if a1 == "TEXT_TRUNCATE_AT_END" then
            return "TEXT_TRUNCATE_AT_END"
        end

        if a1 == "TEXT_TRUNCATE_SPLIT_WORD" then
            return "TEXT_TRUNCATE_SPLIT_WORD"
        end

        return nil
    end,
}
u19.TextXAlignment = {
    fromNumber = function(a1) -- Line: 6312; types: a1: number
        if a1 == 0 then
            return "TEXT_X_ALIGNMENT_INVALID"
        end

        if a1 == 1 then
            return "TEXT_X_ALIGNMENT_LEFT"
        end

        if a1 == 2 then
            return "TEXT_X_ALIGNMENT_CENTER"
        end

        if a1 == 3 then
            return "TEXT_X_ALIGNMENT_RIGHT"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 6326
        if a1 == "TEXT_X_ALIGNMENT_INVALID" then
            return 0
        end

        if a1 == "TEXT_X_ALIGNMENT_LEFT" then
            return 1
        end

        if a1 == "TEXT_X_ALIGNMENT_CENTER" then
            return 2
        end

        if a1 == "TEXT_X_ALIGNMENT_RIGHT" then
            return 3
        end

        return a1
    end,
    fromName = function(a1) -- Line: 6340; types: a1: string
        if a1 == "TEXT_X_ALIGNMENT_INVALID" then
            return "TEXT_X_ALIGNMENT_INVALID"
        end

        if a1 == "TEXT_X_ALIGNMENT_LEFT" then
            return "TEXT_X_ALIGNMENT_LEFT"
        end

        if a1 == "TEXT_X_ALIGNMENT_CENTER" then
            return "TEXT_X_ALIGNMENT_CENTER"
        end

        if a1 == "TEXT_X_ALIGNMENT_RIGHT" then
            return "TEXT_X_ALIGNMENT_RIGHT"
        end

        return nil
    end,
}
u19.TextYAlignment = {
    fromNumber = function(a1) -- Line: 6356; types: a1: number
        if a1 == 0 then
            return "TEXT_Y_ALIGNMENT_INVALID"
        end

        if a1 == 1 then
            return "TEXT_Y_ALIGNMENT_TOP"
        end

        if a1 == 2 then
            return "TEXT_Y_ALIGNMENT_CENTER"
        end

        if a1 == 3 then
            return "TEXT_Y_ALIGNMENT_BOTTOM"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 6370
        if a1 == "TEXT_Y_ALIGNMENT_INVALID" then
            return 0
        end

        if a1 == "TEXT_Y_ALIGNMENT_TOP" then
            return 1
        end

        if a1 == "TEXT_Y_ALIGNMENT_CENTER" then
            return 2
        end

        if a1 == "TEXT_Y_ALIGNMENT_BOTTOM" then
            return 3
        end

        return a1
    end,
    fromName = function(a1) -- Line: 6384; types: a1: string
        if a1 == "TEXT_Y_ALIGNMENT_INVALID" then
            return "TEXT_Y_ALIGNMENT_INVALID"
        end

        if a1 == "TEXT_Y_ALIGNMENT_TOP" then
            return "TEXT_Y_ALIGNMENT_TOP"
        end

        if a1 == "TEXT_Y_ALIGNMENT_CENTER" then
            return "TEXT_Y_ALIGNMENT_CENTER"
        end

        if a1 == "TEXT_Y_ALIGNMENT_BOTTOM" then
            return "TEXT_Y_ALIGNMENT_BOTTOM"
        end

        return nil
    end,
}
u19.UIFlexMode = {
    fromNumber = function(a1) -- Line: 6400; types: a1: number
        if a1 == 0 then
            return "UI_FLEX_MODE_INVALID"
        end

        if a1 == 1 then
            return "UI_FLEX_MODE_NONE"
        end

        if a1 == 2 then
            return "UI_FLEX_MODE_GROW"
        end

        if a1 == 3 then
            return "UI_FLEX_MODE_SHRINK"
        end

        if a1 == 4 then
            return "UI_FLEX_MODE_FILL"
        end

        if a1 == 5 then
            return "UI_FLEX_MODE_CUSTOM"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 6418
        if a1 == "UI_FLEX_MODE_INVALID" then
            return 0
        end

        if a1 == "UI_FLEX_MODE_NONE" then
            return 1
        end

        if a1 == "UI_FLEX_MODE_GROW" then
            return 2
        end

        if a1 == "UI_FLEX_MODE_SHRINK" then
            return 3
        end

        if a1 == "UI_FLEX_MODE_FILL" then
            return 4
        end

        if a1 == "UI_FLEX_MODE_CUSTOM" then
            return 5
        end

        return a1
    end,
    fromName = function(a1) -- Line: 6436; types: a1: string
        if a1 == "UI_FLEX_MODE_INVALID" then
            return "UI_FLEX_MODE_INVALID"
        end

        if a1 == "UI_FLEX_MODE_NONE" then
            return "UI_FLEX_MODE_NONE"
        end

        if a1 == "UI_FLEX_MODE_GROW" then
            return "UI_FLEX_MODE_GROW"
        end

        if a1 == "UI_FLEX_MODE_SHRINK" then
            return "UI_FLEX_MODE_SHRINK"
        end

        if a1 == "UI_FLEX_MODE_FILL" then
            return "UI_FLEX_MODE_FILL"
        end

        if a1 == "UI_FLEX_MODE_CUSTOM" then
            return "UI_FLEX_MODE_CUSTOM"
        end

        return nil
    end,
}
u19.ScaleType = {
    fromNumber = function(a1) -- Line: 6456; types: a1: number
        if a1 == 0 then
            return "SCALE_TYPE_INVALID"
        end

        if a1 == 1 then
            return "SCALE_TYPE_STRETCH"
        end

        if a1 == 2 then
            return "SCALE_TYPE_SLICE"
        end

        if a1 == 3 then
            return "SCALE_TYPE_TILE"
        end

        if a1 == 4 then
            return "SCALE_TYPE_FIT"
        end

        if a1 == 5 then
            return "SCALE_TYPE_CROP"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 6474
        if a1 == "SCALE_TYPE_INVALID" then
            return 0
        end

        if a1 == "SCALE_TYPE_STRETCH" then
            return 1
        end

        if a1 == "SCALE_TYPE_SLICE" then
            return 2
        end

        if a1 == "SCALE_TYPE_TILE" then
            return 3
        end

        if a1 == "SCALE_TYPE_FIT" then
            return 4
        end

        if a1 == "SCALE_TYPE_CROP" then
            return 5
        end

        return a1
    end,
    fromName = function(a1) -- Line: 6492; types: a1: string
        if a1 == "SCALE_TYPE_INVALID" then
            return "SCALE_TYPE_INVALID"
        end

        if a1 == "SCALE_TYPE_STRETCH" then
            return "SCALE_TYPE_STRETCH"
        end

        if a1 == "SCALE_TYPE_SLICE" then
            return "SCALE_TYPE_SLICE"
        end

        if a1 == "SCALE_TYPE_TILE" then
            return "SCALE_TYPE_TILE"
        end

        if a1 == "SCALE_TYPE_FIT" then
            return "SCALE_TYPE_FIT"
        end

        if a1 == "SCALE_TYPE_CROP" then
            return "SCALE_TYPE_CROP"
        end

        return nil
    end,
}
u19.ResamplerMode = {
    fromNumber = function(a1) -- Line: 6512; types: a1: number
        if a1 == 0 then
            return "RESAMPLER_MODE_INVALID"
        end

        if a1 == 1 then
            return "RESAMPLER_MODE_DEFAULT"
        end

        if a1 == 2 then
            return "RESAMPLER_MODE_PIXELATED"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 6524
        if a1 == "RESAMPLER_MODE_INVALID" then
            return 0
        end

        if a1 == "RESAMPLER_MODE_DEFAULT" then
            return 1
        end

        if a1 == "RESAMPLER_MODE_PIXELATED" then
            return 2
        end

        return a1
    end,
    fromName = function(a1) -- Line: 6536; types: a1: string
        if a1 == "RESAMPLER_MODE_INVALID" then
            return "RESAMPLER_MODE_INVALID"
        end

        if a1 == "RESAMPLER_MODE_DEFAULT" then
            return "RESAMPLER_MODE_DEFAULT"
        end

        if a1 == "RESAMPLER_MODE_PIXELATED" then
            return "RESAMPLER_MODE_PIXELATED"
        end

        return nil
    end,
}
u19.SizeConstraint = {
    fromNumber = function(a1) -- Line: 6550; types: a1: number
        if a1 == 0 then
            return "SIZE_CONSTRAINT_INVALID"
        end

        if a1 == 1 then
            return "SIZE_CONSTRAINT_RELATIVE_XY"
        end

        if a1 == 2 then
            return "SIZE_CONSTRAINT_RELATIVE_XX"
        end

        if a1 == 3 then
            return "SIZE_CONSTRAINT_RELATIVE_YY"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 6564
        if a1 == "SIZE_CONSTRAINT_INVALID" then
            return 0
        end

        if a1 == "SIZE_CONSTRAINT_RELATIVE_XY" then
            return 1
        end

        if a1 == "SIZE_CONSTRAINT_RELATIVE_XX" then
            return 2
        end

        if a1 == "SIZE_CONSTRAINT_RELATIVE_YY" then
            return 3
        end

        return a1
    end,
    fromName = function(a1) -- Line: 6578; types: a1: string
        if a1 == "SIZE_CONSTRAINT_INVALID" then
            return "SIZE_CONSTRAINT_INVALID"
        end

        if a1 == "SIZE_CONSTRAINT_RELATIVE_XY" then
            return "SIZE_CONSTRAINT_RELATIVE_XY"
        end

        if a1 == "SIZE_CONSTRAINT_RELATIVE_XX" then
            return "SIZE_CONSTRAINT_RELATIVE_XX"
        end

        if a1 == "SIZE_CONSTRAINT_RELATIVE_YY" then
            return "SIZE_CONSTRAINT_RELATIVE_YY"
        end

        return nil
    end,
}
u19.HorizontalAlignment = {
    fromNumber = function(a1) -- Line: 6594; types: a1: number
        if a1 == 0 then
            return "HORIZONTAL_ALIGNMENT_INVALID"
        end

        if a1 == 1 then
            return "HORIZONTAL_ALIGNMENT_LEFT"
        end

        if a1 == 2 then
            return "HORIZONTAL_ALIGNMENT_CENTER"
        end

        if a1 == 3 then
            return "HORIZONTAL_ALIGNMENT_RIGHT"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 6608
        if a1 == "HORIZONTAL_ALIGNMENT_INVALID" then
            return 0
        end

        if a1 == "HORIZONTAL_ALIGNMENT_LEFT" then
            return 1
        end

        if a1 == "HORIZONTAL_ALIGNMENT_CENTER" then
            return 2
        end

        if a1 == "HORIZONTAL_ALIGNMENT_RIGHT" then
            return 3
        end

        return a1
    end,
    fromName = function(a1) -- Line: 6622; types: a1: string
        if a1 == "HORIZONTAL_ALIGNMENT_INVALID" then
            return "HORIZONTAL_ALIGNMENT_INVALID"
        end

        if a1 == "HORIZONTAL_ALIGNMENT_LEFT" then
            return "HORIZONTAL_ALIGNMENT_LEFT"
        end

        if a1 == "HORIZONTAL_ALIGNMENT_CENTER" then
            return "HORIZONTAL_ALIGNMENT_CENTER"
        end

        if a1 == "HORIZONTAL_ALIGNMENT_RIGHT" then
            return "HORIZONTAL_ALIGNMENT_RIGHT"
        end

        return nil
    end,
}
u19.VerticalAlignment = {
    fromNumber = function(a1) -- Line: 6638; types: a1: number
        if a1 == 0 then
            return "VERTICAL_ALIGNMENT_INVALID"
        end

        if a1 == 1 then
            return "VERTICAL_ALIGNMENT_TOP"
        end

        if a1 == 2 then
            return "VERTICAL_ALIGNMENT_CENTER"
        end

        if a1 == 3 then
            return "VERTICAL_ALIGNMENT_BOTTOM"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 6652
        if a1 == "VERTICAL_ALIGNMENT_INVALID" then
            return 0
        end

        if a1 == "VERTICAL_ALIGNMENT_TOP" then
            return 1
        end

        if a1 == "VERTICAL_ALIGNMENT_CENTER" then
            return 2
        end

        if a1 == "VERTICAL_ALIGNMENT_BOTTOM" then
            return 3
        end

        return a1
    end,
    fromName = function(a1) -- Line: 6666; types: a1: string
        if a1 == "VERTICAL_ALIGNMENT_INVALID" then
            return "VERTICAL_ALIGNMENT_INVALID"
        end

        if a1 == "VERTICAL_ALIGNMENT_TOP" then
            return "VERTICAL_ALIGNMENT_TOP"
        end

        if a1 == "VERTICAL_ALIGNMENT_CENTER" then
            return "VERTICAL_ALIGNMENT_CENTER"
        end

        if a1 == "VERTICAL_ALIGNMENT_BOTTOM" then
            return "VERTICAL_ALIGNMENT_BOTTOM"
        end

        return nil
    end,
}
u19.SelectionBehavior = {
    fromNumber = function(a1) -- Line: 6682; types: a1: number
        if a1 == 0 then
            return "SELECTION_BEHAVIOR_INVALID"
        end

        if a1 == 1 then
            return "SELECTION_BEHAVIOR_ESCAPE"
        end

        if a1 == 2 then
            return "SELECTION_BEHAVIOR_STOP"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 6694
        if a1 == "SELECTION_BEHAVIOR_INVALID" then
            return 0
        end

        if a1 == "SELECTION_BEHAVIOR_ESCAPE" then
            return 1
        end

        if a1 == "SELECTION_BEHAVIOR_STOP" then
            return 2
        end

        return a1
    end,
    fromName = function(a1) -- Line: 6706; types: a1: string
        if a1 == "SELECTION_BEHAVIOR_INVALID" then
            return "SELECTION_BEHAVIOR_INVALID"
        end

        if a1 == "SELECTION_BEHAVIOR_ESCAPE" then
            return "SELECTION_BEHAVIOR_ESCAPE"
        end

        if a1 == "SELECTION_BEHAVIOR_STOP" then
            return "SELECTION_BEHAVIOR_STOP"
        end

        return nil
    end,
}
u19.KeyCode = {
    fromNumber = function(a1) -- Line: 6720; types: a1: number
        if a1 == 0 then
            return "KEY_CODE_INVALID"
        end

        if a1 == 1 then
            return "KEY_CODE_BUTTON_A"
        end

        if a1 == 2 then
            return "KEY_CODE_BUTTON_B"
        end

        if a1 == 3 then
            return "KEY_CODE_BUTTON_X"
        end

        if a1 == 4 then
            return "KEY_CODE_BUTTON_Y"
        end

        if a1 == 5 then
            return "KEY_CODE_BUTTON_L1"
        end

        if a1 == 6 then
            return "KEY_CODE_BUTTON_R1"
        end

        if a1 == 7 then
            return "KEY_CODE_BUTTON_L2"
        end

        if a1 == 8 then
            return "KEY_CODE_BUTTON_R2"
        end

        if a1 == 9 then
            return "KEY_CODE_BUTTON_L3"
        end

        if a1 == 10 then
            return "KEY_CODE_BUTTON_R3"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 6748
        if a1 == "KEY_CODE_INVALID" then
            return 0
        end

        if a1 == "KEY_CODE_BUTTON_A" then
            return 1
        end

        if a1 == "KEY_CODE_BUTTON_B" then
            return 2
        end

        if a1 == "KEY_CODE_BUTTON_X" then
            return 3
        end

        if a1 == "KEY_CODE_BUTTON_Y" then
            return 4
        end

        if a1 == "KEY_CODE_BUTTON_L1" then
            return 5
        end

        if a1 == "KEY_CODE_BUTTON_R1" then
            return 6
        end

        if a1 == "KEY_CODE_BUTTON_L2" then
            return 7
        end

        if a1 == "KEY_CODE_BUTTON_R2" then
            return 8
        end

        if a1 == "KEY_CODE_BUTTON_L3" then
            return 9
        end

        if a1 == "KEY_CODE_BUTTON_R3" then
            return 10
        end

        return a1
    end,
    fromName = function(a1) -- Line: 6776; types: a1: string
        if a1 == "KEY_CODE_INVALID" then
            return "KEY_CODE_INVALID"
        end

        if a1 == "KEY_CODE_BUTTON_A" then
            return "KEY_CODE_BUTTON_A"
        end

        if a1 == "KEY_CODE_BUTTON_B" then
            return "KEY_CODE_BUTTON_B"
        end

        if a1 == "KEY_CODE_BUTTON_X" then
            return "KEY_CODE_BUTTON_X"
        end

        if a1 == "KEY_CODE_BUTTON_Y" then
            return "KEY_CODE_BUTTON_Y"
        end

        if a1 == "KEY_CODE_BUTTON_L1" then
            return "KEY_CODE_BUTTON_L1"
        end

        if a1 == "KEY_CODE_BUTTON_R1" then
            return "KEY_CODE_BUTTON_R1"
        end

        if a1 == "KEY_CODE_BUTTON_L2" then
            return "KEY_CODE_BUTTON_L2"
        end

        if a1 == "KEY_CODE_BUTTON_R2" then
            return "KEY_CODE_BUTTON_R2"
        end

        if a1 == "KEY_CODE_BUTTON_L3" then
            return "KEY_CODE_BUTTON_L3"
        end

        if a1 == "KEY_CODE_BUTTON_R3" then
            return "KEY_CODE_BUTTON_R3"
        end

        return nil
    end,
}

return {
    AutomaticSizeProp = u19.AutomaticSizeProp,
    AutomaticSizeProp_ConditionalOption = u19.AutomaticSizeProp_ConditionalOption,
    AutomaticSizeProp_ConditionalOptions = u19.AutomaticSizeProp_ConditionalOptions,
    TextTruncateProp = u19.TextTruncateProp,
    TextTruncateProp_ConditionalOption = u19.TextTruncateProp_ConditionalOption,
    TextTruncateProp_ConditionalOptions = u19.TextTruncateProp_ConditionalOptions,
    TextXAlignmentProp = u19.TextXAlignmentProp,
    TextXAlignmentProp_ConditionalOption = u19.TextXAlignmentProp_ConditionalOption,
    TextXAlignmentProp_ConditionalOptions = u19.TextXAlignmentProp_ConditionalOptions,
    TextYAlignmentProp = u19.TextYAlignmentProp,
    TextYAlignmentProp_ConditionalOption = u19.TextYAlignmentProp_ConditionalOption,
    TextYAlignmentProp_ConditionalOptions = u19.TextYAlignmentProp_ConditionalOptions,
    UIFlexModeProp = u19.UIFlexModeProp,
    UIFlexModeProp_ConditionalOption = u19.UIFlexModeProp_ConditionalOption,
    UIFlexModeProp_ConditionalOptions = u19.UIFlexModeProp_ConditionalOptions,
    ScaleTypeProp = u19.ScaleTypeProp,
    ScaleTypeProp_ConditionalOption = u19.ScaleTypeProp_ConditionalOption,
    ScaleTypeProp_ConditionalOptions = u19.ScaleTypeProp_ConditionalOptions,
    ResamplerModeProp = u19.ResamplerModeProp,
    ResamplerModeProp_ConditionalOption = u19.ResamplerModeProp_ConditionalOption,
    ResamplerModeProp_ConditionalOptions = u19.ResamplerModeProp_ConditionalOptions,
    SizeConstraintProp = u19.SizeConstraintProp,
    SizeConstraintProp_ConditionalOption = u19.SizeConstraintProp_ConditionalOption,
    SizeConstraintProp_ConditionalOptions = u19.SizeConstraintProp_ConditionalOptions,
    HorizontalAlignmentProp = u19.HorizontalAlignmentProp,
    HorizontalAlignmentProp_ConditionalOption = u19.HorizontalAlignmentProp_ConditionalOption,
    HorizontalAlignmentProp_ConditionalOptions = u19.HorizontalAlignmentProp_ConditionalOptions,
    SelectionBehaviorProp = u19.SelectionBehaviorProp,
    SelectionBehaviorProp_ConditionalOption = u19.SelectionBehaviorProp_ConditionalOption,
    SelectionBehaviorProp_ConditionalOptions = u19.SelectionBehaviorProp_ConditionalOptions,
    KeyCodeProp = u19.KeyCodeProp,
    KeyCodeProp_ConditionalOption = u19.KeyCodeProp_ConditionalOption,
    KeyCodeProp_ConditionalOptions = u19.KeyCodeProp_ConditionalOptions,
    VerticalAlignmentProp = u19.VerticalAlignmentProp,
    VerticalAlignmentProp_ConditionalOption = u19.VerticalAlignmentProp_ConditionalOption,
    VerticalAlignmentProp_ConditionalOptions = u19.VerticalAlignmentProp_ConditionalOptions,
    AutomaticSize = u19.AutomaticSize,
    TextTruncate = u19.TextTruncate,
    TextXAlignment = u19.TextXAlignment,
    TextYAlignment = u19.TextYAlignment,
    UIFlexMode = u19.UIFlexMode,
    ScaleType = u19.ScaleType,
    ResamplerMode = u19.ResamplerMode,
    SizeConstraint = u19.SizeConstraint,
    HorizontalAlignment = u19.HorizontalAlignment,
    VerticalAlignment = u19.VerticalAlignment,
    SelectionBehavior = u19.SelectionBehavior,
    KeyCode = u19.KeyCode,
}