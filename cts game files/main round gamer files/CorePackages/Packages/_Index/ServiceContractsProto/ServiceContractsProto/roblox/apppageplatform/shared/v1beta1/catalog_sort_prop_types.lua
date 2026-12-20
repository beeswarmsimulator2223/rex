-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.catalog_sort_prop_types
-- Decompile time: 114.55 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local background_layer = require(script.Parent.background_layer)
local catalog_sort_data = require(script.Parent.catalog_sort_data)
local hydration_data_spec = require(script.Parent.hydration_data_spec)
local prop_condition = require(script.Parent.prop_condition)
local prop_types = require(script.Parent.prop_types)
local u45 = {}
u45.__index = u45

function u45.new(a1) -- Line: 689; upvalues: u45 (val); types: a1: table?
    return (setmetatable(
        {
            content_type = if a1 == nil then nil else if a1.content_type ~= nil then a1.content_type else nil,
        },
        u45
    ))
end

function u45:encode() -- Line: 695; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.content_type ~= nil then
        v1 = self.content_type:encode()
        local v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
        v2 = v4
        v3 = v5
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u45.decode(a1) -- Line: 710; upvalues: u45 (val), proto (val), prop_types (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u45.new()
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
            v5.content_type = prop_types.StringProp.decode(v3)
        end
    end

    return v5
end

function u45:jsonEncode() -- Line: 753
    local v1 = {}

    if self.content_type ~= nil then
        v1.contentType = self.content_type:jsonEncode()
    end

    return v1
end

function u45.jsonDecode(a1) -- Line: 763; upvalues: u45 (val), prop_types (val); types: a1: table
    local v1 = u45.new()

    if a1.content_type ~= nil then
        v1.content_type = prop_types.StringProp.jsonDecode(a1.content_type)
    end

    if a1.contentType ~= nil then
        v1.content_type = prop_types.StringProp.jsonDecode(a1.contentType)
    end

    return v1
end

u45.descriptor = {name = "ItemFooter", fullName = "roblox.apppageplatform.shared.v1beta1.ItemFooter"}
u19.ItemFooter = u45

typeRegistry.default:register(u19.ItemFooter)

local u57 = {}
u57.__index = u57

function u57.new(a1) -- Line: 793; upvalues: u57 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u57
    ))
end

function u57:encode() -- Line: 799; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4, v5

        if self.kind.type == "literal" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "conditional" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 3, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.kind.type == "array_map" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 4, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u57.decode(a1) -- Line: 827; upvalues: u57 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u57.new()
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
            v6.kind = {
                type = "literal",
                value = u19.ArrayOfItemFooterProp_ArrayOfItemFooter.decode(v4),
            }
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {
                type = "conditional",
                value = u19.ArrayOfItemFooterProp_ConditionalOptions.decode(v4),
            }
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "array_map", value = u19.ArrayOfItemFooterProp_ArrayMap.decode(v4)}
        end
    end

    return v6
end

function u57:jsonEncode() -- Line: 889
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "array_map" then
            v1.arrayMap = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u57.jsonDecode(a1) -- Line: 907; upvalues: u57 (val), u19 (val); types: a1: table
    local v1 = u57.new()

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.ArrayOfItemFooterProp_ArrayOfItemFooter.jsonDecode(a1.literal),
        }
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
            value = u19.ArrayOfItemFooterProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    if a1.array_map ~= nil then
        v1.kind = {
            type = "array_map",
            value = u19.ArrayOfItemFooterProp_ArrayMap.jsonDecode(a1.array_map),
        }
    end

    if a1.arrayMap ~= nil then
        v1.kind = {
            type = "array_map",
            value = u19.ArrayOfItemFooterProp_ArrayMap.jsonDecode(a1.arrayMap),
        }
    end

    return v1
end

u57.descriptor = {
    name = "ArrayOfItemFooterProp",
    fullName = "roblox.apppageplatform.shared.v1beta1.ArrayOfItemFooterProp",
}
u19.ArrayOfItemFooterProp = u57

typeRegistry.default:register(u19.ArrayOfItemFooterProp)

local u69 = {}
u69.__index = u69

function u69.new(a1) -- Line: 957; upvalues: u69 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u69))
end

function u69:encode() -- Line: 966; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.condition ~= nil then
        v1 = self.condition:encode()
        v2, v3 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1 = self.kind.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v4 = v1
            v5 = v2
        end
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u69.decode(a1)
    -- Line: 992
    -- upvalues: u69 (val), proto (val), prop_condition (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u69.new()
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
            v6.kind = {
                type = "literal",
                value = u19.ArrayOfItemFooterProp_ArrayOfItemFooter.decode(v4),
            }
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

function u69:jsonEncode() -- Line: 1046
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u69.jsonDecode(a1) -- Line: 1064; upvalues: u69 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u69.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.ArrayOfItemFooterProp_ArrayOfItemFooter.jsonDecode(a1.literal),
        }
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u69.descriptor = {
    name = "ArrayOfItemFooterProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.ArrayOfItemFooterProp_ConditionalOption = u69

typeRegistry.default:register(u19.ArrayOfItemFooterProp_ConditionalOption)

local u81 = {}
u81.__index = u81

function u81.new(a1) -- Line: 1104; upvalues: u81 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u81
    ))
end

function u81:encode() -- Line: 1112; upvalues: proto (val)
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

function u81.decode(a1) -- Line: 1131; upvalues: u81 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u81.new()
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

            table.insert(v5.options, (u19.ArrayOfItemFooterProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u81:jsonEncode() -- Line: 1176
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

function u81.jsonDecode(a1) -- Line: 1192; upvalues: u81 (val), u19 (val); types: a1: table
    local v1 = u81.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.ArrayOfItemFooterProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u81.descriptor = {
    name = "ArrayOfItemFooterProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.ArrayOfItemFooterProp_ConditionalOptions = u81

typeRegistry.default:register(u19.ArrayOfItemFooterProp_ConditionalOptions)

local u93 = {}
u93.__index = u93

function u93.new(a1) -- Line: 1223; upvalues: u93 (val); types: a1: table?
    return (setmetatable(
        {
            array = if a1 == nil then {} else if a1.array ~= nil then a1.array else {},
        },
        u93
    ))
end

function u93:encode() -- Line: 1231; upvalues: proto (val)
    local v1 = buffer.create(0)
    local v2 = 0

    if self.array ~= nil and #self.array > 0 then
        local v3, v4, v5

        for i, j in self.array do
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

function u93.decode(a1) -- Line: 1248; upvalues: u93 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u93.new()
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

            table.insert(v5.array, (u19.ItemFooter.decode(v3)))
        end
    end

    return v5
end

function u93:jsonEncode() -- Line: 1291
    local v1 = {}

    if self.array ~= nil then
        local v2 = #self.array

        if v2 > 0 then
            v2 = {}

            for i, j in self.array do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.array = v2
        end
    end

    return v1
end

function u93.jsonDecode(a1) -- Line: 1305; upvalues: u93 (val), u19 (val); types: a1: table
    local v1 = u93.new()

    if a1.array ~= nil then
        local v2 = {}

        for i, j in a1.array do
            table.insert(v2, (u19.ItemFooter.jsonDecode(j)))
        end

        v1.array = v2
    end

    return v1
end

u93.descriptor = {
    name = "ArrayOfItemFooterProp_ArrayOfItemFooter",
    fullName = "roblox.apppageplatform.shared.v1beta1.ArrayOfItemFooter",
}
u19.ArrayOfItemFooterProp_ArrayOfItemFooter = u93

typeRegistry.default:register(u19.ArrayOfItemFooterProp_ArrayOfItemFooter)

local u105 = {}
u105.__index = u105

function u105.new(a1) -- Line: 1336; upvalues: u105 (val); types: a1: table?
    local v1 = {kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil}
    v1.item_hydration_specs = if a1 == nil then
        {}
    else
        if a1.item_hydration_specs ~= nil then a1.item_hydration_specs else {}
    v1.field_map = if a1 == nil then nil else if a1.field_map ~= nil then a1.field_map else nil

    return (setmetatable(v1, u105))
end

function u105:encode() -- Line: 1348; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.kind ~= nil then
        if self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v4 = v1
            v5 = v2
        elseif self.kind.type == "literal" then
            v1 = self.kind.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        end
    end

    if self.item_hydration_specs ~= nil and #self.item_hydration_specs > 0 then
        local v6, v7, v8

        for i, j in self.item_hydration_specs do
            v7 = j:encode()
            v8, v6 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
            v8, v6 = proto.writeBuffer(v8, v6, v7, buffer.len(v7))
            v4 = v8
            v5 = v6
        end
    end

    if self.field_map ~= nil then
        v1 = self.field_map:encode()
        v2, v3 = proto.writeTag(v4, v5, 4, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u105.decode(a1)
    -- Line: 1382
    -- upvalues: u105 (val), proto (val), u19 (val), hydration_data_spec (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u105.new()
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
            v6.kind = {
                type = "literal",
                value = u19.ArrayOfItemFooterProp_ArrayMap_LiteralItems.decode(v4),
            }
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.item_hydration_specs, (hydration_data_spec.HydrationDataSpec.decode(v4)))
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.field_map = u19.ItemFooter.decode(v4)
        end
    end

    return v6
end

function u105:jsonEncode() -- Line: 1444
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        elseif self.kind.type == "literal" then
            v1.literal = self.kind.value:jsonEncode()
        end
    end

    if self.item_hydration_specs ~= nil then
        local v2 = #self.item_hydration_specs

        if v2 > 0 then
            v2 = {}

            for i, j in self.item_hydration_specs do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.itemHydrationSpecs = v2
        end
    end

    if self.field_map ~= nil then
        v1.fieldMap = self.field_map:jsonEncode()
    end

    return v1
end

function u105.jsonDecode(a1)
    -- Line: 1470
    -- upvalues: u105 (val), u19 (val), hydration_data_spec (val)
    -- types: a1: table
    local v1
    local v2 = u105.new()

    if a1.binding_path ~= nil then
        v2.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v2.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.literal ~= nil then
        v2.kind = {
            type = "literal",
            value = u19.ArrayOfItemFooterProp_ArrayMap_LiteralItems.jsonDecode(a1.literal),
        }
    end

    if a1.item_hydration_specs ~= nil then
        v1 = {}

        for i, j in a1.item_hydration_specs do
            table.insert(v1, (hydration_data_spec.HydrationDataSpec.jsonDecode(j)))
        end

        v2.item_hydration_specs = v1
    end

    if a1.itemHydrationSpecs ~= nil then
        v1 = {}

        for k, n in a1.itemHydrationSpecs do
            table.insert(v1, (hydration_data_spec.HydrationDataSpec.jsonDecode(n)))
        end

        v2.item_hydration_specs = v1
    end

    if a1.field_map ~= nil then
        v2.field_map = u19.ItemFooter.jsonDecode(a1.field_map)
    end

    if a1.fieldMap ~= nil then
        v2.field_map = u19.ItemFooter.jsonDecode(a1.fieldMap)
    end

    return v2
end

u105.descriptor = {name = "ArrayOfItemFooterProp_ArrayMap", fullName = "roblox.apppageplatform.shared.v1beta1.ArrayMap"}
u19.ArrayOfItemFooterProp_ArrayMap = u105

typeRegistry.default:register(u19.ArrayOfItemFooterProp_ArrayMap)

local u117 = {}
u117.__index = u117

function u117.new(a1) -- Line: 1537; upvalues: u117 (val); types: a1: table?
    return (setmetatable(
        {
            items = if a1 == nil then {} else if a1.items ~= nil then a1.items else {},
        },
        u117
    ))
end

function u117:encode() -- Line: 1545; upvalues: proto (val)
    local v1 = buffer.create(0)
    local v2 = 0

    if self.items ~= nil and #self.items > 0 then
        local v3, v4, v5

        for i, j in self.items do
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

function u117.decode(a1)
    -- Line: 1564
    -- upvalues: u117 (val), proto (val), catalog_sort_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u117.new()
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

            table.insert(v5.items, (catalog_sort_data.CatalogSortCardItemFooter.decode(v3)))
        end
    end

    return v5
end

function u117:jsonEncode() -- Line: 1612
    local v1 = {}

    if self.items ~= nil then
        local v2 = #self.items

        if v2 > 0 then
            v2 = {}

            for i, j in self.items do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.items = v2
        end
    end

    return v1
end

function u117.jsonDecode(a1) -- Line: 1628; upvalues: u117 (val), catalog_sort_data (val); types: a1: table
    local v1 = u117.new()

    if a1.items ~= nil then
        local v2 = {}

        for i, j in a1.items do
            table.insert(v2, (catalog_sort_data.CatalogSortCardItemFooter.jsonDecode(j)))
        end

        v1.items = v2
    end

    return v1
end

u117.descriptor = {
    name = "ArrayOfItemFooterProp_ArrayMap_LiteralItems",
    fullName = "roblox.apppageplatform.shared.v1beta1.LiteralItems",
}
u19.ArrayOfItemFooterProp_ArrayMap_LiteralItems = u117

typeRegistry.default:register(u19.ArrayOfItemFooterProp_ArrayMap_LiteralItems)

local u129 = {}
u129.__index = u129

function u129.new(a1) -- Line: 1662; upvalues: u129 (val); types: a1: table?
    local v1 = {
        thumbnail_aspect_ratio = if a1 == nil then
            nil
        else
            if a1.thumbnail_aspect_ratio ~= nil then a1.thumbnail_aspect_ratio else nil,
    }
    v1.background_layers = if a1 == nil then
        nil
    else
        if a1.background_layers ~= nil then a1.background_layers else nil

    return (setmetatable(v1, u129))
end

function u129:encode() -- Line: 1671; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.thumbnail_aspect_ratio ~= nil then
        v1 = self.thumbnail_aspect_ratio:encode()
        v2, v3 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.background_layers ~= nil then
        v1 = self.background_layers:encode()
        v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u129.decode(a1)
    -- Line: 1692
    -- upvalues: u129 (val), proto (val), prop_types (val), background_layer (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u129.new()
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
            v6.thumbnail_aspect_ratio = prop_types.StringProp.decode(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.background_layers = background_layer.ArrayOfBackgroundLayerProp.decode(v4)
        end
    end

    return v6
end

function u129:jsonEncode() -- Line: 1742
    local v1 = {}

    if self.thumbnail_aspect_ratio ~= nil then
        v1.thumbnailAspectRatio = self.thumbnail_aspect_ratio:jsonEncode()
    end

    if self.background_layers ~= nil then
        v1.backgroundLayers = self.background_layers:jsonEncode()
    end

    return v1
end

function u129.jsonDecode(a1)
    -- Line: 1756
    -- upvalues: u129 (val), prop_types (val), background_layer (val)
    -- types: a1: table
    local v1 = u129.new()

    if a1.thumbnail_aspect_ratio ~= nil then
        v1.thumbnail_aspect_ratio = prop_types.StringProp.jsonDecode(a1.thumbnail_aspect_ratio)
    end

    if a1.thumbnailAspectRatio ~= nil then
        v1.thumbnail_aspect_ratio = prop_types.StringProp.jsonDecode(a1.thumbnailAspectRatio)
    end

    if a1.background_layers ~= nil then
        v1.background_layers = background_layer.ArrayOfBackgroundLayerProp.jsonDecode(a1.background_layers)
    end

    if a1.backgroundLayers ~= nil then
        v1.background_layers = background_layer.ArrayOfBackgroundLayerProp.jsonDecode(a1.backgroundLayers)
    end

    return v1
end

u129.descriptor = {name = "CardStyle", fullName = "roblox.apppageplatform.shared.v1beta1.CardStyle"}
u19.CardStyle = u129

typeRegistry.default:register(u19.CardStyle)

local u141 = {}
u141.__index = u141

function u141.new(a1) -- Line: 1800; upvalues: u141 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u141
    ))
end

function u141:encode() -- Line: 1806; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4, v5

        if self.kind.type == "literal" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "conditional" then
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

function u141.decode(a1) -- Line: 1830; upvalues: u141 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u141.new()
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
            v6.kind = {type = "literal", value = u19.CardStyle.decode(v4)}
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
                value = u19.CardStyleProp_ConditionalOptions.decode(v4),
            }
        end
    end

    return v6
end

function u141:jsonEncode() -- Line: 1884
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value:jsonEncode()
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

function u141.jsonDecode(a1) -- Line: 1900; upvalues: u141 (val), u19 (val); types: a1: table
    local v1 = u141.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = u19.CardStyle.jsonDecode(a1.literal)}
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
            value = u19.CardStyleProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u141.descriptor = {name = "CardStyleProp", fullName = "roblox.apppageplatform.shared.v1beta1.CardStyleProp"}
u19.CardStyleProp = u141

typeRegistry.default:register(u19.CardStyleProp)

local u153 = {}
u153.__index = u153

function u153.new(a1) -- Line: 1939; upvalues: u153 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u153))
end

function u153:encode() -- Line: 1948; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.condition ~= nil then
        v1 = self.condition:encode()
        v2, v3 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1 = self.kind.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v4 = v1
            v5 = v2
        end
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u153.decode(a1)
    -- Line: 1974
    -- upvalues: u153 (val), proto (val), prop_condition (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u153.new()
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
            v6.kind = {type = "literal", value = u19.CardStyle.decode(v4)}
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

function u153:jsonEncode() -- Line: 2027
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u153.jsonDecode(a1) -- Line: 2045; upvalues: u153 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u153.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = u19.CardStyle.jsonDecode(a1.literal)}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u153.descriptor = {
    name = "CardStyleProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.CardStyleProp_ConditionalOption = u153

typeRegistry.default:register(u19.CardStyleProp_ConditionalOption)

local u165 = {}
u165.__index = u165

function u165.new(a1) -- Line: 2082; upvalues: u165 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u165
    ))
end

function u165:encode() -- Line: 2090; upvalues: proto (val)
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

function u165.decode(a1) -- Line: 2107; upvalues: u165 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u165.new()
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

            table.insert(v5.options, (u19.CardStyleProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u165:jsonEncode() -- Line: 2150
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

function u165.jsonDecode(a1) -- Line: 2164; upvalues: u165 (val), u19 (val); types: a1: table
    local v1 = u165.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.CardStyleProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u165.descriptor = {
    name = "CardStyleProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.CardStyleProp_ConditionalOptions = u165

typeRegistry.default:register(u19.CardStyleProp_ConditionalOptions)

local u177 = {}
u177.__index = u177

function u177.new(a1) -- Line: 2195; upvalues: u177 (val); types: a1: table?
    local v1 = {id = if a1 == nil then nil else if a1.id ~= nil then a1.id else nil}
    v1.type = if a1 == nil then nil else if a1.type ~= nil then a1.type else nil

    return (setmetatable(v1, u177))
end

function u177:encode() -- Line: 2202; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.id ~= nil then
        v1 = self.id:encode()
        v2, v3 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.type ~= nil then
        v1 = self.type:encode()
        v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u177.decode(a1) -- Line: 2223; upvalues: u177 (val), proto (val), prop_types (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u177.new()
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
            v6.id = prop_types.StringProp.decode(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.type = prop_types.StringProp.decode(v4)
        end
    end

    return v6
end

function u177:jsonEncode() -- Line: 2271
    local v1 = {}

    if self.id ~= nil then
        v1.id = self.id:jsonEncode()
    end

    if self.type ~= nil then
        v1.type = self.type:jsonEncode()
    end

    return v1
end

function u177.jsonDecode(a1) -- Line: 2285; upvalues: u177 (val), prop_types (val); types: a1: table
    local v1 = u177.new()

    if a1.id ~= nil then
        v1.id = prop_types.StringProp.jsonDecode(a1.id)
    end

    if a1.type ~= nil then
        v1.type = prop_types.StringProp.jsonDecode(a1.type)
    end

    return v1
end

u177.descriptor = {name = "CatalogSortContent", fullName = "roblox.apppageplatform.shared.v1beta1.CatalogSortContent"}
u19.CatalogSortContent = u177

typeRegistry.default:register(u19.CatalogSortContent)

local u189 = {}
u189.__index = u189

function u189.new(a1) -- Line: 2313; upvalues: u189 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u189
    ))
end

function u189:encode() -- Line: 2321; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4, v5

        if self.kind.type == "literal" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "conditional" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 3, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.kind.type == "array_map" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 4, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u189.decode(a1) -- Line: 2349; upvalues: u189 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u189.new()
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
            v6.kind = {
                type = "literal",
                value = u19.ArrayOfCatalogSortContentProp_ArrayOfCatalogSortContent.decode(v4),
            }
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {
                type = "conditional",
                value = u19.ArrayOfCatalogSortContentProp_ConditionalOptions.decode(v4),
            }
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {
                type = "array_map",
                value = u19.ArrayOfCatalogSortContentProp_ArrayMap.decode(v4),
            }
        end
    end

    return v6
end

function u189:jsonEncode() -- Line: 2414
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "array_map" then
            v1.arrayMap = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u189.jsonDecode(a1) -- Line: 2432; upvalues: u189 (val), u19 (val); types: a1: table
    local v1 = u189.new()

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.ArrayOfCatalogSortContentProp_ArrayOfCatalogSortContent.jsonDecode(a1.literal),
        }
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
            value = u19.ArrayOfCatalogSortContentProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    if a1.array_map ~= nil then
        v1.kind = {
            type = "array_map",
            value = u19.ArrayOfCatalogSortContentProp_ArrayMap.jsonDecode(a1.array_map),
        }
    end

    if a1.arrayMap ~= nil then
        v1.kind = {
            type = "array_map",
            value = u19.ArrayOfCatalogSortContentProp_ArrayMap.jsonDecode(a1.arrayMap),
        }
    end

    return v1
end

u189.descriptor = {
    name = "ArrayOfCatalogSortContentProp",
    fullName = "roblox.apppageplatform.shared.v1beta1.ArrayOfCatalogSortContentProp",
}
u19.ArrayOfCatalogSortContentProp = u189

typeRegistry.default:register(u19.ArrayOfCatalogSortContentProp)

local u201 = {}
u201.__index = u201

function u201.new(a1) -- Line: 2488; upvalues: u201 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u201))
end

function u201:encode() -- Line: 2497; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.condition ~= nil then
        v1 = self.condition:encode()
        v2, v3 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1 = self.kind.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v4 = v1
            v5 = v2
        end
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u201.decode(a1)
    -- Line: 2525
    -- upvalues: u201 (val), proto (val), prop_condition (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u201.new()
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
            v6.kind = {
                type = "literal",
                value = u19.ArrayOfCatalogSortContentProp_ArrayOfCatalogSortContent.decode(v4),
            }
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

function u201:jsonEncode() -- Line: 2583
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u201.jsonDecode(a1) -- Line: 2603; upvalues: u201 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u201.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.ArrayOfCatalogSortContentProp_ArrayOfCatalogSortContent.jsonDecode(a1.literal),
        }
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u201.descriptor = {
    name = "ArrayOfCatalogSortContentProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.ArrayOfCatalogSortContentProp_ConditionalOption = u201

typeRegistry.default:register(u19.ArrayOfCatalogSortContentProp_ConditionalOption)

local u213 = {}
u213.__index = u213

function u213.new(a1) -- Line: 2647; upvalues: u213 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u213
    ))
end

function u213:encode() -- Line: 2658; upvalues: proto (val)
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

function u213.decode(a1) -- Line: 2677; upvalues: u213 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u213.new()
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

            table.insert(v5.options, (u19.ArrayOfCatalogSortContentProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u213:jsonEncode() -- Line: 2722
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

function u213.jsonDecode(a1) -- Line: 2738; upvalues: u213 (val), u19 (val); types: a1: table
    local v1 = u213.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.ArrayOfCatalogSortContentProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u213.descriptor = {
    name = "ArrayOfCatalogSortContentProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.ArrayOfCatalogSortContentProp_ConditionalOptions = u213

typeRegistry.default:register(u19.ArrayOfCatalogSortContentProp_ConditionalOptions)

local u225 = {}
u225.__index = u225

function u225.new(a1) -- Line: 2771; upvalues: u225 (val); types: a1: table?
    return (setmetatable(
        {
            array = if a1 == nil then {} else if a1.array ~= nil then a1.array else {},
        },
        u225
    ))
end

function u225:encode() -- Line: 2782; upvalues: proto (val)
    local v1 = buffer.create(0)
    local v2 = 0

    if self.array ~= nil and #self.array > 0 then
        local v3, v4, v5

        for i, j in self.array do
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

function u225.decode(a1) -- Line: 2801; upvalues: u225 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u225.new()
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

            table.insert(v5.array, (u19.CatalogSortContent.decode(v3)))
        end
    end

    return v5
end

function u225:jsonEncode() -- Line: 2846
    local v1 = {}

    if self.array ~= nil then
        local v2 = #self.array

        if v2 > 0 then
            v2 = {}

            for i, j in self.array do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.array = v2
        end
    end

    return v1
end

function u225.jsonDecode(a1) -- Line: 2862; upvalues: u225 (val), u19 (val); types: a1: table
    local v1 = u225.new()

    if a1.array ~= nil then
        local v2 = {}

        for i, j in a1.array do
            table.insert(v2, (u19.CatalogSortContent.jsonDecode(j)))
        end

        v1.array = v2
    end

    return v1
end

u225.descriptor = {
    name = "ArrayOfCatalogSortContentProp_ArrayOfCatalogSortContent",
    fullName = "roblox.apppageplatform.shared.v1beta1.ArrayOfCatalogSortContent",
}
u19.ArrayOfCatalogSortContentProp_ArrayOfCatalogSortContent = u225

typeRegistry.default:register(u19.ArrayOfCatalogSortContentProp_ArrayOfCatalogSortContent)

local u237 = {}
u237.__index = u237

function u237.new(a1) -- Line: 2894; upvalues: u237 (val); types: a1: table?
    local v1 = {kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil}
    v1.item_hydration_specs = if a1 == nil then
        {}
    else
        if a1.item_hydration_specs ~= nil then a1.item_hydration_specs else {}
    v1.field_map = if a1 == nil then nil else if a1.field_map ~= nil then a1.field_map else nil

    return (setmetatable(v1, u237))
end

function u237:encode() -- Line: 2906; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.kind ~= nil then
        if self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v4 = v1
            v5 = v2
        elseif self.kind.type == "literal" then
            v1 = self.kind.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        end
    end

    if self.item_hydration_specs ~= nil and #self.item_hydration_specs > 0 then
        local v6, v7, v8

        for i, j in self.item_hydration_specs do
            v7 = j:encode()
            v8, v6 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
            v8, v6 = proto.writeBuffer(v8, v6, v7, buffer.len(v7))
            v4 = v8
            v5 = v6
        end
    end

    if self.field_map ~= nil then
        v1 = self.field_map:encode()
        v2, v3 = proto.writeTag(v4, v5, 4, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u237.decode(a1)
    -- Line: 2940
    -- upvalues: u237 (val), proto (val), u19 (val), hydration_data_spec (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u237.new()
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
            v6.kind = {
                type = "literal",
                value = u19.ArrayOfCatalogSortContentProp_ArrayMap_LiteralItems.decode(v4),
            }
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.item_hydration_specs, (hydration_data_spec.HydrationDataSpec.decode(v4)))
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.field_map = u19.CatalogSortContent.decode(v4)
        end
    end

    return v6
end

function u237:jsonEncode() -- Line: 3004
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        elseif self.kind.type == "literal" then
            v1.literal = self.kind.value:jsonEncode()
        end
    end

    if self.item_hydration_specs ~= nil then
        local v2 = #self.item_hydration_specs

        if v2 > 0 then
            v2 = {}

            for i, j in self.item_hydration_specs do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.itemHydrationSpecs = v2
        end
    end

    if self.field_map ~= nil then
        v1.fieldMap = self.field_map:jsonEncode()
    end

    return v1
end

function u237.jsonDecode(a1)
    -- Line: 3030
    -- upvalues: u237 (val), u19 (val), hydration_data_spec (val)
    -- types: a1: table
    local v1
    local v2 = u237.new()

    if a1.binding_path ~= nil then
        v2.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v2.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.literal ~= nil then
        v2.kind = {
            type = "literal",
            value = u19.ArrayOfCatalogSortContentProp_ArrayMap_LiteralItems.jsonDecode(a1.literal),
        }
    end

    if a1.item_hydration_specs ~= nil then
        v1 = {}

        for i, j in a1.item_hydration_specs do
            table.insert(v1, (hydration_data_spec.HydrationDataSpec.jsonDecode(j)))
        end

        v2.item_hydration_specs = v1
    end

    if a1.itemHydrationSpecs ~= nil then
        v1 = {}

        for k, n in a1.itemHydrationSpecs do
            table.insert(v1, (hydration_data_spec.HydrationDataSpec.jsonDecode(n)))
        end

        v2.item_hydration_specs = v1
    end

    if a1.field_map ~= nil then
        v2.field_map = u19.CatalogSortContent.jsonDecode(a1.field_map)
    end

    if a1.fieldMap ~= nil then
        v2.field_map = u19.CatalogSortContent.jsonDecode(a1.fieldMap)
    end

    return v2
end

u237.descriptor = {
    name = "ArrayOfCatalogSortContentProp_ArrayMap",
    fullName = "roblox.apppageplatform.shared.v1beta1.ArrayMap",
}
u19.ArrayOfCatalogSortContentProp_ArrayMap = u237

typeRegistry.default:register(u19.ArrayOfCatalogSortContentProp_ArrayMap)

local u249 = {}
u249.__index = u249

function u249.new(a1) -- Line: 3100; upvalues: u249 (val); types: a1: table?
    return (setmetatable(
        {
            items = if a1 == nil then {} else if a1.items ~= nil then a1.items else {},
        },
        u249
    ))
end

function u249:encode() -- Line: 3111; upvalues: proto (val)
    local v1 = buffer.create(0)
    local v2 = 0

    if self.items ~= nil and #self.items > 0 then
        local v3, v4, v5

        for i, j in self.items do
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

function u249.decode(a1)
    -- Line: 3130
    -- upvalues: u249 (val), proto (val), catalog_sort_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u249.new()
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

            table.insert(v5.items, (catalog_sort_data.CatalogSortContentData.decode(v3)))
        end
    end

    return v5
end

function u249:jsonEncode() -- Line: 3178
    local v1 = {}

    if self.items ~= nil then
        local v2 = #self.items

        if v2 > 0 then
            v2 = {}

            for i, j in self.items do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.items = v2
        end
    end

    return v1
end

function u249.jsonDecode(a1) -- Line: 3194; upvalues: u249 (val), catalog_sort_data (val); types: a1: table
    local v1 = u249.new()

    if a1.items ~= nil then
        local v2 = {}

        for i, j in a1.items do
            table.insert(v2, (catalog_sort_data.CatalogSortContentData.jsonDecode(j)))
        end

        v1.items = v2
    end

    return v1
end

u249.descriptor = {
    name = "ArrayOfCatalogSortContentProp_ArrayMap_LiteralItems",
    fullName = "roblox.apppageplatform.shared.v1beta1.LiteralItems",
}
u19.ArrayOfCatalogSortContentProp_ArrayMap_LiteralItems = u249

typeRegistry.default:register(u19.ArrayOfCatalogSortContentProp_ArrayMap_LiteralItems)

local u261 = {}
u261.__index = u261

function u261.new(a1) -- Line: 3229; upvalues: u261 (val); types: a1: table?
    return (setmetatable(
        {
            background_layers = if a1 == nil then
                nil
            else
                if a1.background_layers ~= nil then a1.background_layers else nil,
        },
        u261
    ))
end

function u261:encode() -- Line: 3235; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.background_layers ~= nil then
        v1 = self.background_layers:encode()
        local v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
        v2 = v4
        v3 = v5
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u261.decode(a1) -- Line: 3250; upvalues: u261 (val), proto (val), background_layer (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u261.new()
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
            v5.background_layers = background_layer.ArrayOfBackgroundLayerProp.decode(v3)
        end
    end

    return v5
end

function u261:jsonEncode() -- Line: 3294
    local v1 = {}

    if self.background_layers ~= nil then
        v1.backgroundLayers = self.background_layers:jsonEncode()
    end

    return v1
end

function u261.jsonDecode(a1) -- Line: 3304; upvalues: u261 (val), background_layer (val); types: a1: table
    local v1 = u261.new()

    if a1.background_layers ~= nil then
        v1.background_layers = background_layer.ArrayOfBackgroundLayerProp.jsonDecode(a1.background_layers)
    end

    if a1.backgroundLayers ~= nil then
        v1.background_layers = background_layer.ArrayOfBackgroundLayerProp.jsonDecode(a1.backgroundLayers)
    end

    return v1
end

u261.descriptor = {name = "WidgetStyle", fullName = "roblox.apppageplatform.shared.v1beta1.WidgetStyle"}
u19.WidgetStyle = u261

typeRegistry.default:register(u19.WidgetStyle)

local u273 = {}
u273.__index = u273

function u273.new(a1) -- Line: 3338; upvalues: u273 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u273
    ))
end

function u273:encode() -- Line: 3344; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4, v5

        if self.kind.type == "literal" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "conditional" then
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

function u273.decode(a1) -- Line: 3368; upvalues: u273 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u273.new()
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
            v6.kind = {type = "literal", value = u19.WidgetStyle.decode(v4)}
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
                value = u19.WidgetStyleProp_ConditionalOptions.decode(v4),
            }
        end
    end

    return v6
end

function u273:jsonEncode() -- Line: 3422
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value:jsonEncode()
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

function u273.jsonDecode(a1) -- Line: 3438; upvalues: u273 (val), u19 (val); types: a1: table
    local v1 = u273.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = u19.WidgetStyle.jsonDecode(a1.literal)}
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
            value = u19.WidgetStyleProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u273.descriptor = {name = "WidgetStyleProp", fullName = "roblox.apppageplatform.shared.v1beta1.WidgetStyleProp"}
u19.WidgetStyleProp = u273

typeRegistry.default:register(u19.WidgetStyleProp)

local u285 = {}
u285.__index = u285

function u285.new(a1) -- Line: 3477; upvalues: u285 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u285))
end

function u285:encode() -- Line: 3486; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.condition ~= nil then
        v1 = self.condition:encode()
        v2, v3 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1 = self.kind.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v4 = v1
            v5 = v2
        end
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u285.decode(a1)
    -- Line: 3512
    -- upvalues: u285 (val), proto (val), prop_condition (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u285.new()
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
            v6.kind = {type = "literal", value = u19.WidgetStyle.decode(v4)}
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

function u285:jsonEncode() -- Line: 3565
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u285.jsonDecode(a1) -- Line: 3583; upvalues: u285 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u285.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = u19.WidgetStyle.jsonDecode(a1.literal)}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u285.descriptor = {
    name = "WidgetStyleProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.WidgetStyleProp_ConditionalOption = u285

typeRegistry.default:register(u19.WidgetStyleProp_ConditionalOption)

local u297 = {}
u297.__index = u297

function u297.new(a1) -- Line: 3622; upvalues: u297 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u297
    ))
end

function u297:encode() -- Line: 3630; upvalues: proto (val)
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

function u297.decode(a1) -- Line: 3647; upvalues: u297 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u297.new()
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

            table.insert(v5.options, (u19.WidgetStyleProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u297:jsonEncode() -- Line: 3690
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

function u297.jsonDecode(a1) -- Line: 3704; upvalues: u297 (val), u19 (val); types: a1: table
    local v1 = u297.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.WidgetStyleProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u297.descriptor = {
    name = "WidgetStyleProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.WidgetStyleProp_ConditionalOptions = u297

typeRegistry.default:register(u19.WidgetStyleProp_ConditionalOptions)

return {
    ItemFooter = u19.ItemFooter,
    ArrayOfItemFooterProp = u19.ArrayOfItemFooterProp,
    ArrayOfItemFooterProp_ConditionalOption = u19.ArrayOfItemFooterProp_ConditionalOption,
    ArrayOfItemFooterProp_ConditionalOptions = u19.ArrayOfItemFooterProp_ConditionalOptions,
    ArrayOfItemFooterProp_ArrayOfItemFooter = u19.ArrayOfItemFooterProp_ArrayOfItemFooter,
    ArrayOfItemFooterProp_ArrayMap = u19.ArrayOfItemFooterProp_ArrayMap,
    ArrayOfItemFooterProp_ArrayMap_LiteralItems = u19.ArrayOfItemFooterProp_ArrayMap_LiteralItems,
    CardStyle = u19.CardStyle,
    CardStyleProp = u19.CardStyleProp,
    CardStyleProp_ConditionalOption = u19.CardStyleProp_ConditionalOption,
    CardStyleProp_ConditionalOptions = u19.CardStyleProp_ConditionalOptions,
    CatalogSortContent = u19.CatalogSortContent,
    ArrayOfCatalogSortContentProp = u19.ArrayOfCatalogSortContentProp,
    ArrayOfCatalogSortContentProp_ConditionalOption = u19.ArrayOfCatalogSortContentProp_ConditionalOption,
    ArrayOfCatalogSortContentProp_ConditionalOptions = u19.ArrayOfCatalogSortContentProp_ConditionalOptions,
    ArrayOfCatalogSortContentProp_ArrayOfCatalogSortContent = u19.ArrayOfCatalogSortContentProp_ArrayOfCatalogSortContent,
    ArrayOfCatalogSortContentProp_ArrayMap = u19.ArrayOfCatalogSortContentProp_ArrayMap,
    ArrayOfCatalogSortContentProp_ArrayMap_LiteralItems = u19.ArrayOfCatalogSortContentProp_ArrayMap_LiteralItems,
    WidgetStyle = u19.WidgetStyle,
    WidgetStyleProp = u19.WidgetStyleProp,
    WidgetStyleProp_ConditionalOption = u19.WidgetStyleProp_ConditionalOption,
    WidgetStyleProp_ConditionalOptions = u19.WidgetStyleProp_ConditionalOptions,
}