-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.background_layer
-- Decompile time: 20.61 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local prop_condition = require(script.Parent.prop_condition)
local u25 = {}
u25.__index = u25

function u25.new(a1) -- Line: 197; upvalues: u25 (val); types: a1: table?
    return (setmetatable(
        {
            resource_identifier = if a1 == nil then
                ""
            else
                if a1.resource_identifier ~= nil then a1.resource_identifier else "",
        },
        u25
    ))
end

function u25:encode() -- Line: 205; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.resource_identifier ~= nil and self.resource_identifier ~= "" then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v1, v4 = proto.writeString(v1, v4, self.resource_identifier)
        v2 = v1
        v3 = v4
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u25.decode(a1) -- Line: 219; upvalues: u25 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u25.new()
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
            v5.resource_identifier = buffer.tostring(v3)
        end
    end

    return v5
end

function u25:jsonEncode() -- Line: 262
    local v1 = {}

    if self.resource_identifier ~= nil and self.resource_identifier ~= "" then
        v1.resourceIdentifier = self.resource_identifier
    end

    return v1
end

function u25.jsonDecode(a1) -- Line: 272; upvalues: u25 (val); types: a1: table
    local v1 = u25.new()

    if a1.resource_identifier ~= nil then
        v1.resource_identifier = a1.resource_identifier
    end

    if a1.resourceIdentifier ~= nil then
        v1.resource_identifier = a1.resourceIdentifier
    end

    return v1
end

u25.descriptor = {name = "ImageBackground", fullName = "roblox.apppageplatform.shared.v1beta1.ImageBackground"}
u19.ImageBackground = u25

typeRegistry.default:register(u19.ImageBackground)

local u37 = {}
u37.__index = u37

function u37.new(a1) -- Line: 300; upvalues: u37 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u37
    ))
end

function u37:encode() -- Line: 306; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil and self.kind.type == "image_background" then
        v1 = self.kind.value:encode()
        local v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
        v2 = v4
        v3 = v5
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u37.decode(a1) -- Line: 323; upvalues: u37 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u37.new()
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
            v5.kind = {type = "image_background", value = u19.ImageBackground.decode(v3)}
        end
    end

    return v5
end

function u37:jsonEncode() -- Line: 366
    local v1 = {}

    if self.kind ~= nil and self.kind.type == "image_background" then
        v1.imageBackground = self.kind.value:jsonEncode()
    end

    return v1
end

function u37.jsonDecode(a1) -- Line: 378; upvalues: u37 (val), u19 (val); types: a1: table
    local v1 = u37.new()

    if a1.image_background ~= nil then
        v1.kind = {
            type = "image_background",
            value = u19.ImageBackground.jsonDecode(a1.image_background),
        }
    end

    if a1.imageBackground ~= nil then
        v1.kind = {
            type = "image_background",
            value = u19.ImageBackground.jsonDecode(a1.imageBackground),
        }
    end

    return v1
end

u37.descriptor = {name = "BackgroundLayer", fullName = "roblox.apppageplatform.shared.v1beta1.BackgroundLayer"}
u19.BackgroundLayer = u37

typeRegistry.default:register(u19.BackgroundLayer)

local u49 = {}
u49.__index = u49

function u49.new(a1) -- Line: 408; upvalues: u49 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u49
    ))
end

function u49:encode() -- Line: 416; upvalues: proto (val)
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

function u49.decode(a1) -- Line: 440; upvalues: u49 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u49.new()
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
                value = u19.ArrayOfBackgroundLayerProp_ArrayOfBackgroundLayer.decode(v4),
            }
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
                value = u19.ArrayOfBackgroundLayerProp_ConditionalOptions.decode(v4),
            }
        end
    end

    return v6
end

function u49:jsonEncode() -- Line: 499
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

function u49.jsonDecode(a1) -- Line: 515; upvalues: u49 (val), u19 (val); types: a1: table
    local v1 = u49.new()

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.ArrayOfBackgroundLayerProp_ArrayOfBackgroundLayer.jsonDecode(a1.literal),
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
            value = u19.ArrayOfBackgroundLayerProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u49.descriptor = {
    name = "ArrayOfBackgroundLayerProp",
    fullName = "roblox.apppageplatform.shared.v1beta1.ArrayOfBackgroundLayerProp",
}
u19.ArrayOfBackgroundLayerProp = u49

typeRegistry.default:register(u19.ArrayOfBackgroundLayerProp)

local u61 = {}
u61.__index = u61

function u61.new(a1) -- Line: 557; upvalues: u61 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u61))
end

function u61:encode() -- Line: 566; upvalues: proto (val)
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

function u61.decode(a1)
    -- Line: 594
    -- upvalues: u61 (val), proto (val), prop_condition (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u61.new()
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
                value = u19.ArrayOfBackgroundLayerProp_ArrayOfBackgroundLayer.decode(v4),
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

function u61:jsonEncode() -- Line: 652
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

function u61.jsonDecode(a1) -- Line: 672; upvalues: u61 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u61.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.ArrayOfBackgroundLayerProp_ArrayOfBackgroundLayer.jsonDecode(a1.literal),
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

u61.descriptor = {
    name = "ArrayOfBackgroundLayerProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.ArrayOfBackgroundLayerProp_ConditionalOption = u61

typeRegistry.default:register(u19.ArrayOfBackgroundLayerProp_ConditionalOption)

local u73 = {}
u73.__index = u73

function u73.new(a1) -- Line: 714; upvalues: u73 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u73
    ))
end

function u73:encode() -- Line: 722; upvalues: proto (val)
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

function u73.decode(a1) -- Line: 741; upvalues: u73 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u73.new()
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

            table.insert(v5.options, (u19.ArrayOfBackgroundLayerProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u73:jsonEncode() -- Line: 786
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

function u73.jsonDecode(a1) -- Line: 802; upvalues: u73 (val), u19 (val); types: a1: table
    local v1 = u73.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.ArrayOfBackgroundLayerProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u73.descriptor = {
    name = "ArrayOfBackgroundLayerProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.ArrayOfBackgroundLayerProp_ConditionalOptions = u73

typeRegistry.default:register(u19.ArrayOfBackgroundLayerProp_ConditionalOptions)

local u85 = {}
u85.__index = u85

function u85.new(a1) -- Line: 834; upvalues: u85 (val); types: a1: table?
    return (setmetatable(
        {
            array = if a1 == nil then {} else if a1.array ~= nil then a1.array else {},
        },
        u85
    ))
end

function u85:encode() -- Line: 845; upvalues: proto (val)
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

function u85.decode(a1) -- Line: 864; upvalues: u85 (val), proto (val), u19 (val); types: a1: buffer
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

            table.insert(v5.array, (u19.BackgroundLayer.decode(v3)))
        end
    end

    return v5
end

function u85:jsonEncode() -- Line: 909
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

function u85.jsonDecode(a1) -- Line: 925; upvalues: u85 (val), u19 (val); types: a1: table
    local v1 = u85.new()

    if a1.array ~= nil then
        local v2 = {}

        for i, j in a1.array do
            table.insert(v2, (u19.BackgroundLayer.jsonDecode(j)))
        end

        v1.array = v2
    end

    return v1
end

u85.descriptor = {
    name = "ArrayOfBackgroundLayerProp_ArrayOfBackgroundLayer",
    fullName = "roblox.apppageplatform.shared.v1beta1.ArrayOfBackgroundLayer",
}
u19.ArrayOfBackgroundLayerProp_ArrayOfBackgroundLayer = u85

typeRegistry.default:register(u19.ArrayOfBackgroundLayerProp_ArrayOfBackgroundLayer)

return {
    ImageBackground = u19.ImageBackground,
    BackgroundLayer = u19.BackgroundLayer,
    ArrayOfBackgroundLayerProp = u19.ArrayOfBackgroundLayerProp,
    ArrayOfBackgroundLayerProp_ConditionalOption = u19.ArrayOfBackgroundLayerProp_ConditionalOption,
    ArrayOfBackgroundLayerProp_ConditionalOptions = u19.ArrayOfBackgroundLayerProp_ConditionalOptions,
    ArrayOfBackgroundLayerProp_ArrayOfBackgroundLayer = u19.ArrayOfBackgroundLayerProp_ArrayOfBackgroundLayer,
}