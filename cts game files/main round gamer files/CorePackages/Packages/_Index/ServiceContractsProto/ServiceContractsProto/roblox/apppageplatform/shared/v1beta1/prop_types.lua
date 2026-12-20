-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.prop_types
-- Decompile time: 517.67 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local struct = require(script.Parent.Parent.Parent.Parent.Parent.google.protobuf.struct)
local hydration_data_spec = require(script.Parent.hydration_data_spec)
local prop_condition = require(script.Parent.prop_condition)
local u41 = {}
u41.__index = u41

function u41.new(a1) -- Line: 3296; upvalues: u41 (val); types: a1: table?
    local v1 = {
        namespace = if a1 == nil then "" else if a1.namespace ~= nil then a1.namespace else "",
    }
    v1.key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""
    v1.map_key = if a1 == nil then "" else if a1.map_key ~= nil then a1.map_key else ""

    return (setmetatable(v1, u41))
end

function u41:encode() -- Line: 3304; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.namespace ~= nil and self.namespace ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.namespace)
        v3 = v1
        v4 = v2
    end

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.map_key ~= nil and self.map_key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.map_key)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u41.decode(a1) -- Line: 3328; upvalues: u41 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u41.new()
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
            v6.namespace = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.map_key = buffer.tostring(v4)
        end
    end

    return v6
end

function u41:jsonEncode() -- Line: 3381
    local v1 = {}

    if self.namespace ~= nil and self.namespace ~= "" then
        v1.namespace = self.namespace
    end

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.map_key ~= nil and self.map_key ~= "" then
        v1.mapKey = self.map_key
    end

    return v1
end

function u41.jsonDecode(a1) -- Line: 3399; upvalues: u41 (val); types: a1: table
    local v1 = u41.new()

    if a1.namespace ~= nil then
        v1.namespace = a1.namespace
    end

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.map_key ~= nil then
        v1.map_key = a1.map_key
    end

    if a1.mapKey ~= nil then
        v1.map_key = a1.mapKey
    end

    return v1
end

u41.descriptor = {name = "TranslationRef", fullName = "roblox.apppageplatform.shared.v1beta1.TranslationRef"}
u19.TranslationRef = u41

typeRegistry.default:register(u19.TranslationRef)

local u53 = {}
u53.__index = u53

function u53.new(a1) -- Line: 3435; upvalues: u53 (val); types: a1: table?
    local v1 = {str = if a1 == nil then "" else if a1.str ~= nil then a1.str else ""}
    v1.args = if a1 == nil then {} else if a1.args ~= nil then a1.args else {}
    v1.translation = if a1 == nil then
        nil
    else
        if a1.translation ~= nil then a1.translation else nil

    return (setmetatable(v1, u53))
end

function u53:encode() -- Line: 3443; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.str ~= nil and self.str ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.str)
        v3 = v1
        v4 = v2
    end

    if self.args ~= nil and next(self.args) ~= nil then
        local v5, v6, v7, v8, v9

        for i, j in self.args do
            v5, v6 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v5, v6 = proto.writeString(v5, v6, i)
            v8 = v5
            v5 = j:encode()
            v6, v7 = proto.writeTag(v8, v6, 2, proto.wireTypes.lengthDelimited)
            v6, v7 = proto.writeBuffer(v6, v7, v5, buffer.len(v5))
            v8 = v6
            v9 = v7
            v6, v7 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
            v6, v7 = proto.writeBuffer(v6, v7, v8, v9)
            v3 = v6
            v4 = v7
        end
    end

    if self.translation ~= nil then
        local v10
        v1 = self.translation:encode()
        v2, v10 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v2, v10 = proto.writeBuffer(v2, v10, v1, buffer.len(v1))
        v3 = v2
        v4 = v10
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u53.decode(a1) -- Line: 3477; upvalues: u53 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u53.new()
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
            v6.str = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.StringFormat_ArgsEntry.decode(v4)
            v5 = u19.StringFormat_FormatArg.new()
            v6.args[v4.key or ""] = v4.value or v5
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.translation = u19.TranslationRef.decode(v4)
        end
    end

    return v6
end

function u53:jsonEncode() -- Line: 3537
    local v1 = {}

    if self.str ~= nil and self.str ~= "" then
        v1.str = self.str
    end

    if self.args ~= nil and next(self.args) ~= nil then
        local v2 = {}

        for i, j in self.args do
            v2[i] = (j:jsonEncode())
        end

        v1.args = v2
    end

    if self.translation ~= nil then
        v1.translation = self.translation:jsonEncode()
    end

    return v1
end

function u53.jsonDecode(a1) -- Line: 3559; upvalues: u53 (val), u19 (val); types: a1: table
    local v1 = u53.new()

    if a1.str ~= nil then
        v1.str = a1.str
    end

    if a1.args ~= nil then
        local v2 = {}

        for i, j in a1.args do
            v2[i] = (u19.StringFormat_FormatArg.jsonDecode(j))
        end

        v1.args = v2
    end

    if a1.translation ~= nil then
        v1.translation = u19.TranslationRef.jsonDecode(a1.translation)
    end

    return v1
end

u53.descriptor = {name = "StringFormat", fullName = "roblox.apppageplatform.shared.v1beta1.StringFormat"}
u19.StringFormat = u53

typeRegistry.default:register(u19.StringFormat)

local u65 = {}
u65.__index = u65

function u65.new(a1) -- Line: 3596; upvalues: u65 (val); types: a1: table?
    local v1 = {kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil}
    v1.formatter = if a1 == nil then nil else if a1.formatter ~= nil then a1.formatter else nil

    return (setmetatable(v1, u65))
end

function u65:encode() -- Line: 3603; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        end
    end

    if self.formatter ~= nil then
        local v5
        v1 = self.formatter:encode()
        v2, v5 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u65.decode(a1) -- Line: 3628; upvalues: u65 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u65.new()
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
            v6.kind = {type = "literal", value = buffer.tostring(v4)}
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
            v6.formatter = u19.StringFormat_FormatArg_Formatter.decode(v4)
        end
    end

    return v6
end

function u65:jsonEncode() -- Line: 3681
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
        elseif self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    if self.formatter ~= nil then
        v1.formatter = self.formatter:jsonEncode()
    end

    return v1
end

function u65.jsonDecode(a1) -- Line: 3699; upvalues: u65 (val), u19 (val); types: a1: table
    local v1 = u65.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.formatter ~= nil then
        v1.formatter = u19.StringFormat_FormatArg_Formatter.jsonDecode(a1.formatter)
    end

    return v1
end

u65.descriptor = {name = "StringFormat_FormatArg", fullName = "roblox.apppageplatform.shared.v1beta1.FormatArg"}
u19.StringFormat_FormatArg = u65

typeRegistry.default:register(u19.StringFormat_FormatArg)

local u77 = {}
u77.__index = u77

function u77.new(a1) -- Line: 3735; upvalues: u19 (val), u77 (val); types: a1: table?
    local v1 = {}
    local type = if a1 == nil then
        assert(u19.StringFormat_FormatArg_Formatter_Type.fromNumber(0), "Enum has no 0 default")
    else
        if a1.type ~= nil then
            a1.type
        else
            assert(u19.StringFormat_FormatArg_Formatter_Type.fromNumber(0), "Enum has no 0 default")
    v1.type = type
    v1.config = if a1 == nil then nil else if a1.config ~= nil then a1.config else nil

    return (setmetatable(v1, u77))
end

function u77:encode() -- Line: 3746; upvalues: u19 (val), proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.type ~= nil then
        if self.type == nil then
            if self.type ~= u19.StringFormat_FormatArg_Formatter_Type.fromNumber(0) then
                v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
                v1, v2 = proto.writeVarInt(v1, v2, u19.StringFormat_FormatArg_Formatter_Type.toNumber(self.type))
                v3 = v1
                v4 = v2
            end
        elseif self.type ~= 0
            or self.type ~= u19.StringFormat_FormatArg_Formatter_Type.fromNumber(0) then
            v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.StringFormat_FormatArg_Formatter_Type.toNumber(self.type))
            v3 = v1
            v4 = v2
        end
    end

    if self.config ~= nil and self.config.type == "date_config" then
        local v5
        v1 = self.config.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u77.decode(a1) -- Line: 3778; upvalues: u77 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u77.new()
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
            elseif v1 ~= 2 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.config = {
                    type = "date_config",
                    value = u19.StringFormat_FormatArg_Formatter_DateConfig.decode(v4),
                }
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.type = u19.StringFormat_FormatArg_Formatter_Type.fromNumber(v3) or v3
        end
    end

    return v6
end

function u77:jsonEncode() -- Line: 3829; upvalues: u19 (val)
    local v1 = {}

    if self.type ~= nil then
        local type_2

        if self.type == nil then
            if self.type ~= u19.StringFormat_FormatArg_Formatter_Type.fromNumber(0) then
                type_2 = if typeof(self.type) ~= "number" then
                    u19.StringFormat_FormatArg_Formatter_Type.toNumber(self.type)
                else
                    self.type
                v1.type = type_2
            end
        elseif self.type ~= 0
            or self.type ~= u19.StringFormat_FormatArg_Formatter_Type.fromNumber(0) then
            type_2 = if typeof(self.type) ~= "number" then
                u19.StringFormat_FormatArg_Formatter_Type.toNumber(self.type)
            else
                self.type
            v1.type = type_2
        end
    end

    if self.config ~= nil and self.config.type == "date_config" then
        v1.dateConfig = self.config.value:jsonEncode()
    end

    return v1
end

function u77.jsonDecode(a1) -- Line: 3853; upvalues: u77 (val), u19 (val); types: a1: table
    local v1 = u77.new()

    if a1.type ~= nil then
        local type_2 = if typeof(a1.type) ~= "number" then
            u19.StringFormat_FormatArg_Formatter_Type.fromName(a1.type) or a1.type
        else
            u19.StringFormat_FormatArg_Formatter_Type.fromNumber(a1.type) or a1.type
        v1.type = type_2
    end

    if a1.date_config ~= nil then
        v1.config = {
            type = "date_config",
            value = u19.StringFormat_FormatArg_Formatter_DateConfig.jsonDecode(a1.date_config),
        }
    end

    if a1.dateConfig ~= nil then
        v1.config = {
            type = "date_config",
            value = u19.StringFormat_FormatArg_Formatter_DateConfig.jsonDecode(a1.dateConfig),
        }
    end

    return v1
end

u77.descriptor = {
    name = "StringFormat_FormatArg_Formatter",
    fullName = "roblox.apppageplatform.shared.v1beta1.Formatter",
}
u19.StringFormat_FormatArg_Formatter = u77

typeRegistry.default:register(u19.StringFormat_FormatArg_Formatter)

local u89 = {}
u89.__index = u89

function u89.new(a1) -- Line: 3895; upvalues: u89 (val); types: a1: table?
    return (setmetatable(
        {
            pattern = if a1 == nil then "" else if a1.pattern ~= nil then a1.pattern else "",
        },
        u89
    ))
end

function u89:encode() -- Line: 3903; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.pattern ~= nil and self.pattern ~= "" then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v1, v4 = proto.writeString(v1, v4, self.pattern)
        v2 = v1
        v3 = v4
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u89.decode(a1) -- Line: 3919; upvalues: u89 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u89.new()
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
            v5.pattern = buffer.tostring(v3)
        end
    end

    return v5
end

function u89:jsonEncode() -- Line: 3964
    local v1 = {}

    if self.pattern ~= nil and self.pattern ~= "" then
        v1.pattern = self.pattern
    end

    return v1
end

function u89.jsonDecode(a1) -- Line: 3976; upvalues: u89 (val); types: a1: table
    local v1 = u89.new()

    if a1.pattern ~= nil then
        v1.pattern = a1.pattern
    end

    return v1
end

u89.descriptor = {
    name = "StringFormat_FormatArg_Formatter_DateConfig",
    fullName = "roblox.apppageplatform.shared.v1beta1.DateConfig",
}
u19.StringFormat_FormatArg_Formatter_DateConfig = u89

typeRegistry.default:register(u19.StringFormat_FormatArg_Formatter_DateConfig)

u19.StringFormat_FormatArg_Formatter_Type = {
    fromNumber = function(a1) -- Line: 3999; types: a1: number
        if a1 == 0 then
            return "TYPE_INVALID"
        end

        if a1 == 1 then
            return "TYPE_NUMBER_ABBREVIATE"
        end

        if a1 == 2 then
            return "TYPE_NUMBER_LOCALIZE"
        end

        if a1 == 3 then
            return "TYPE_DATE_FORMAT"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 4013
        if a1 == "TYPE_INVALID" then
            return 0
        end

        if a1 == "TYPE_NUMBER_ABBREVIATE" then
            return 1
        end

        if a1 == "TYPE_NUMBER_LOCALIZE" then
            return 2
        end

        if a1 == "TYPE_DATE_FORMAT" then
            return 3
        end

        return a1
    end,
    fromName = function(a1) -- Line: 4027; types: a1: string
        if a1 == "TYPE_INVALID" then
            return "TYPE_INVALID"
        end

        if a1 == "TYPE_NUMBER_ABBREVIATE" then
            return "TYPE_NUMBER_ABBREVIATE"
        end

        if a1 == "TYPE_NUMBER_LOCALIZE" then
            return "TYPE_NUMBER_LOCALIZE"
        end

        if a1 == "TYPE_DATE_FORMAT" then
            return "TYPE_DATE_FORMAT"
        end

        return nil
    end,
}
local u105 = {}
u105.__index = u105

function u105.new(a1) -- Line: 4046; upvalues: u105 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u105))
end

function u105:encode() -- Line: 4053; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u105.decode(a1) -- Line: 4073; upvalues: u105 (val), proto (val), u19 (val); types: a1: buffer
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
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = u19.StringFormat_FormatArg.decode(v4)
        end
    end

    return v6
end

function u105:jsonEncode() -- Line: 4121
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u105.jsonDecode(a1) -- Line: 4135; upvalues: u105 (val), u19 (val); types: a1: table
    local v1 = u105.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = u19.StringFormat_FormatArg.jsonDecode(a1.value)
    end

    return v1
end

u105.descriptor = {name = "StringFormat_ArgsEntry", fullName = "roblox.apppageplatform.shared.v1beta1.ArgsEntry"}
u19.StringFormat_ArgsEntry = u105

typeRegistry.default:register(u19.StringFormat_ArgsEntry)

local u117 = {}
u117.__index = u117

function u117.new(a1) -- Line: 4163; upvalues: u117 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u117
    ))
end

function u117:encode() -- Line: 4169; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "token" then
            v1, v4 = proto.writeTag(v2, v3, 3, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        else
            local v5

            if self.kind.type == "format" then
                v1 = self.kind.value:encode()
                v4, v5 = proto.writeTag(v2, v3, 4, proto.wireTypes.lengthDelimited)
                v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
                v2 = v4
                v3 = v5
            elseif self.kind.type == "conditional" then
                v1 = self.kind.value:encode()
                v4, v5 = proto.writeTag(v2, v3, 5, proto.wireTypes.lengthDelimited)
                v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
                v2 = v4
                v3 = v5
            elseif self.kind.type == "translation" then
                v1 = self.kind.value:encode()
                v4, v5 = proto.writeTag(v2, v3, 6, proto.wireTypes.lengthDelimited)
                v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
                v2 = v4
                v3 = v5
            end
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u117.decode(a1) -- Line: 4203; upvalues: u117 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u117.new()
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
            v6.kind = {type = "literal", value = buffer.tostring(v4)}
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "format", value = u19.StringFormat.decode(v4)}
        elseif v1 == 5 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "conditional", value = u19.StringProp_ConditionalOptions.decode(v4)}
        elseif v1 ~= 6 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "translation", value = u19.TranslationRef.decode(v4)}
        end
    end

    return v6
end

function u117:jsonEncode() -- Line: 4271
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "format" then
            v1.format = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "translation" then
            v1.translation = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u117.jsonDecode(a1) -- Line: 4293; upvalues: u117 (val), u19 (val); types: a1: table
    local v1 = u117.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.format ~= nil then
        v1.kind = {type = "format", value = u19.StringFormat.jsonDecode(a1.format)}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.StringProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    if a1.translation ~= nil then
        v1.kind = {
            type = "translation",
            value = u19.TranslationRef.jsonDecode(a1.translation),
        }
    end

    return v1
end

u117.descriptor = {name = "StringProp", fullName = "roblox.apppageplatform.shared.v1beta1.StringProp"}
u19.StringProp = u117

typeRegistry.default:register(u19.StringProp)

local u129 = {}
u129.__index = u129

function u129.new(a1) -- Line: 4342; upvalues: u129 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u129))
end

function u129:encode() -- Line: 4351; upvalues: proto (val)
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
            v1, v2 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v4 = v1
            v5 = v2
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v4 = v1
            v5 = v2
        elseif self.kind.type == "token" then
            v1, v2 = proto.writeTag(v4, v5, 4, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v4 = v1
            v5 = v2
        elseif self.kind.type == "format" then
            v1 = self.kind.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 5, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        elseif self.kind.type == "translation" then
            v1 = self.kind.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 6, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        end
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u129.decode(a1)
    -- Line: 4387
    -- upvalues: u129 (val), proto (val), prop_condition (val), u19 (val)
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
            v6.condition = prop_condition.PropCondition.decode(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "literal", value = buffer.tostring(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 == 5 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "format", value = u19.StringFormat.decode(v4)}
        elseif v1 ~= 6 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "translation", value = u19.TranslationRef.decode(v4)}
        end
    end

    return v6
end

function u129:jsonEncode() -- Line: 4455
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
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "format" then
            v1.format = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "translation" then
            v1.translation = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u129.jsonDecode(a1) -- Line: 4479; upvalues: u129 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u129.new()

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

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.format ~= nil then
        v1.kind = {type = "format", value = u19.StringFormat.jsonDecode(a1.format)}
    end

    if a1.translation ~= nil then
        v1.kind = {
            type = "translation",
            value = u19.TranslationRef.jsonDecode(a1.translation),
        }
    end

    return v1
end

u129.descriptor = {
    name = "StringProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.StringProp_ConditionalOption = u129

typeRegistry.default:register(u19.StringProp_ConditionalOption)

local u141 = {}
u141.__index = u141

function u141.new(a1) -- Line: 4528; upvalues: u141 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u141
    ))
end

function u141:encode() -- Line: 4536; upvalues: proto (val)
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

function u141.decode(a1) -- Line: 4553; upvalues: u141 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u141.new()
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

            table.insert(v5.options, (u19.StringProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u141:jsonEncode() -- Line: 4596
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

function u141.jsonDecode(a1) -- Line: 4610; upvalues: u141 (val), u19 (val); types: a1: table
    local v1 = u141.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.StringProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u141.descriptor = {
    name = "StringProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.StringProp_ConditionalOptions = u141

typeRegistry.default:register(u19.StringProp_ConditionalOptions)

local u153 = {}
u153.__index = u153

function u153.new(a1) -- Line: 4639; upvalues: u153 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u153
    ))
end

function u153:encode() -- Line: 4645; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.i32)
            v1, v4 = proto.writeFloat(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "token" then
            v1, v4 = proto.writeTag(v2, v3, 3, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "conditional" then
            local v5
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

function u153.decode(a1) -- Line: 4671; upvalues: u153 (val), proto (val), u19 (val); types: a1: buffer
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
            if v2 ~= proto.wireTypes.i32 then
                if v2 ~= proto.wireTypes.i64 then
                    error("Unsupported wire type: " .. v2)
                else
                    v4, v5 = proto.readFixed64(v8, v7)
                    v7 = v5
                end
            elseif v1 ~= 1 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            else
                v4, v5 = proto.readFloat(v8, v7)
                v7 = v5
                v6.kind = {type = "literal", value = v4}
            end
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "conditional", value = u19.FloatProp_ConditionalOptions.decode(v4)}
        end
    end

    return v6
end

function u153:jsonEncode() -- Line: 4729; upvalues: proto (val)
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = proto.json.serializeNumber(self.kind.value)
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u153.jsonDecode(a1) -- Line: 4747; upvalues: u153 (val), proto (val), u19 (val); types: a1: table
    local v1 = u153.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = proto.json.deserializeNumber(a1.literal)}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.FloatProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u153.descriptor = {name = "FloatProp", fullName = "roblox.apppageplatform.shared.v1beta1.FloatProp"}
u19.FloatProp = u153

typeRegistry.default:register(u19.FloatProp)

local u165 = {}
u165.__index = u165

function u165.new(a1) -- Line: 4788; upvalues: u165 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u165))
end

function u165:encode() -- Line: 4797; upvalues: proto (val)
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
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.i32)
            v1, v2 = proto.writeFloat(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "token" then
            v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u165.decode(a1) -- Line: 4825; upvalues: u165 (val), proto (val), prop_condition (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u165.new()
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
            if v2 ~= proto.wireTypes.i32 then
                if v2 ~= proto.wireTypes.i64 then
                    error("Unsupported wire type: " .. v2)
                else
                    v4, v5 = proto.readFixed64(v8, v7)
                    v7 = v5
                end
            elseif v1 ~= 2 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            else
                v4, v5 = proto.readFloat(v8, v7)
                v7 = v5
                v6.kind = {type = "literal", value = v4}
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.condition = prop_condition.PropCondition.decode(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        end
    end

    return v6
end

function u165:jsonEncode() -- Line: 4883; upvalues: proto (val)
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = proto.json.serializeNumber(self.kind.value)
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
        end
    end

    return v1
end

function u165.jsonDecode(a1)
    -- Line: 4903
    -- upvalues: u165 (val), prop_condition (val), proto (val)
    -- types: a1: table
    local v1 = u165.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = proto.json.deserializeNumber(a1.literal)}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    return v1
end

u165.descriptor = {
    name = "FloatProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.FloatProp_ConditionalOption = u165

typeRegistry.default:register(u19.FloatProp_ConditionalOption)

local u177 = {}
u177.__index = u177

function u177.new(a1) -- Line: 4944; upvalues: u177 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u177
    ))
end

function u177:encode() -- Line: 4952; upvalues: proto (val)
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

function u177.decode(a1) -- Line: 4969; upvalues: u177 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u177.new()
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

            table.insert(v5.options, (u19.FloatProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u177:jsonEncode() -- Line: 5012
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

function u177.jsonDecode(a1) -- Line: 5026; upvalues: u177 (val), u19 (val); types: a1: table
    local v1 = u177.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.FloatProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u177.descriptor = {
    name = "FloatProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.FloatProp_ConditionalOptions = u177

typeRegistry.default:register(u19.FloatProp_ConditionalOptions)

local u189 = {}
u189.__index = u189

function u189.new(a1) -- Line: 5055; upvalues: u189 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u189
    ))
end

function u189:encode() -- Line: 5061; upvalues: proto (val)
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

function u189.decode(a1) -- Line: 5085; upvalues: u189 (val), proto (val), u19 (val); types: a1: buffer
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
            v6.kind = {type = "literal", value = u19.ArrayOfFloatProp_ArrayOfFloats.decode(v4)}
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
                value = u19.ArrayOfFloatProp_ConditionalOptions.decode(v4),
            }
        end
    end

    return v6
end

function u189:jsonEncode() -- Line: 5139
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

function u189.jsonDecode(a1) -- Line: 5155; upvalues: u189 (val), u19 (val); types: a1: table
    local v1 = u189.new()

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.ArrayOfFloatProp_ArrayOfFloats.jsonDecode(a1.literal),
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
            value = u19.ArrayOfFloatProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u189.descriptor = {name = "ArrayOfFloatProp", fullName = "roblox.apppageplatform.shared.v1beta1.ArrayOfFloatProp"}
u19.ArrayOfFloatProp = u189

typeRegistry.default:register(u19.ArrayOfFloatProp)

local u201 = {}
u201.__index = u201

function u201.new(a1) -- Line: 5194; upvalues: u201 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u201))
end

function u201:encode() -- Line: 5203; upvalues: proto (val)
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
    -- Line: 5229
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
            v6.kind = {type = "literal", value = u19.ArrayOfFloatProp_ArrayOfFloats.decode(v4)}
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

function u201:jsonEncode() -- Line: 5282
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

function u201.jsonDecode(a1) -- Line: 5300; upvalues: u201 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u201.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.ArrayOfFloatProp_ArrayOfFloats.jsonDecode(a1.literal),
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
    name = "ArrayOfFloatProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.ArrayOfFloatProp_ConditionalOption = u201

typeRegistry.default:register(u19.ArrayOfFloatProp_ConditionalOption)

local u213 = {}
u213.__index = u213

function u213.new(a1) -- Line: 5339; upvalues: u213 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u213
    ))
end

function u213:encode() -- Line: 5347; upvalues: proto (val)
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

function u213.decode(a1) -- Line: 5364; upvalues: u213 (val), proto (val), u19 (val); types: a1: buffer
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

            table.insert(v5.options, (u19.ArrayOfFloatProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u213:jsonEncode() -- Line: 5407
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

function u213.jsonDecode(a1) -- Line: 5421; upvalues: u213 (val), u19 (val); types: a1: table
    local v1 = u213.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.ArrayOfFloatProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u213.descriptor = {
    name = "ArrayOfFloatProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.ArrayOfFloatProp_ConditionalOptions = u213

typeRegistry.default:register(u19.ArrayOfFloatProp_ConditionalOptions)

local u225 = {}
u225.__index = u225

function u225.new(a1) -- Line: 5452; upvalues: u225 (val); types: a1: table?
    return (setmetatable(
        {
            array = if a1 == nil then {} else if a1.array ~= nil then a1.array else {},
        },
        u225
    ))
end

function u225:encode() -- Line: 5460; upvalues: proto (val)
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

function u225.decode(a1) -- Line: 5477; upvalues: u225 (val), proto (val), u19 (val); types: a1: buffer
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

            table.insert(v5.array, (u19.FloatProp.decode(v3)))
        end
    end

    return v5
end

function u225:jsonEncode() -- Line: 5520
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

function u225.jsonDecode(a1) -- Line: 5534; upvalues: u225 (val), u19 (val); types: a1: table
    local v1 = u225.new()

    if a1.array ~= nil then
        local v2 = {}

        for i, j in a1.array do
            table.insert(v2, (u19.FloatProp.jsonDecode(j)))
        end

        v1.array = v2
    end

    return v1
end

u225.descriptor = {
    name = "ArrayOfFloatProp_ArrayOfFloats",
    fullName = "roblox.apppageplatform.shared.v1beta1.ArrayOfFloats",
}
u19.ArrayOfFloatProp_ArrayOfFloats = u225

typeRegistry.default:register(u19.ArrayOfFloatProp_ArrayOfFloats)

local u237 = {}
u237.__index = u237

function u237.new(a1) -- Line: 5563; upvalues: u237 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u237
    ))
end

function u237:encode() -- Line: 5569; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.i64)
            v1, v4 = proto.writeDouble(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "token" then
            v1, v4 = proto.writeTag(v2, v3, 3, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "conditional" then
            local v5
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

function u237.decode(a1) -- Line: 5595; upvalues: u237 (val), proto (val), u19 (val); types: a1: buffer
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
            elseif v1 ~= 1 then
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            else
                v4, v5 = proto.readDouble(v8, v7)
                v7 = v5
                v6.kind = {type = "literal", value = v4}
            end
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "conditional", value = u19.DoubleProp_ConditionalOptions.decode(v4)}
        end
    end

    return v6
end

function u237:jsonEncode() -- Line: 5653; upvalues: proto (val)
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = proto.json.serializeNumber(self.kind.value)
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u237.jsonDecode(a1) -- Line: 5671; upvalues: u237 (val), proto (val), u19 (val); types: a1: table
    local v1 = u237.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = proto.json.deserializeNumber(a1.literal)}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.DoubleProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u237.descriptor = {name = "DoubleProp", fullName = "roblox.apppageplatform.shared.v1beta1.DoubleProp"}
u19.DoubleProp = u237

typeRegistry.default:register(u19.DoubleProp)

local u249 = {}
u249.__index = u249

function u249.new(a1) -- Line: 5712; upvalues: u249 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u249))
end

function u249:encode() -- Line: 5721; upvalues: proto (val)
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
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.i64)
            v1, v2 = proto.writeDouble(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "token" then
            v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u249.decode(a1) -- Line: 5749; upvalues: u249 (val), proto (val), prop_condition (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u249.new()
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
            elseif v1 ~= 2 then
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            else
                v4, v5 = proto.readDouble(v8, v7)
                v7 = v5
                v6.kind = {type = "literal", value = v4}
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.condition = prop_condition.PropCondition.decode(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        end
    end

    return v6
end

function u249:jsonEncode() -- Line: 5807; upvalues: proto (val)
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = proto.json.serializeNumber(self.kind.value)
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
        end
    end

    return v1
end

function u249.jsonDecode(a1)
    -- Line: 5827
    -- upvalues: u249 (val), prop_condition (val), proto (val)
    -- types: a1: table
    local v1 = u249.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = proto.json.deserializeNumber(a1.literal)}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    return v1
end

u249.descriptor = {
    name = "DoubleProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.DoubleProp_ConditionalOption = u249

typeRegistry.default:register(u19.DoubleProp_ConditionalOption)

local u261 = {}
u261.__index = u261

function u261.new(a1) -- Line: 5868; upvalues: u261 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u261
    ))
end

function u261:encode() -- Line: 5876; upvalues: proto (val)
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

function u261.decode(a1) -- Line: 5893; upvalues: u261 (val), proto (val), u19 (val); types: a1: buffer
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

            table.insert(v5.options, (u19.DoubleProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u261:jsonEncode() -- Line: 5936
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

function u261.jsonDecode(a1) -- Line: 5950; upvalues: u261 (val), u19 (val); types: a1: table
    local v1 = u261.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.DoubleProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u261.descriptor = {
    name = "DoubleProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.DoubleProp_ConditionalOptions = u261

typeRegistry.default:register(u19.DoubleProp_ConditionalOptions)

local u273 = {}
u273.__index = u273

function u273.new(a1) -- Line: 5979; upvalues: u273 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u273
    ))
end

function u273:encode() -- Line: 5985; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "token" then
            v1, v4 = proto.writeTag(v2, v3, 3, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "conditional" then
            local v5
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

function u273.decode(a1) -- Line: 6011; upvalues: u273 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u273.new()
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
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "token", value = buffer.tostring(v4)}
            elseif v1 ~= 4 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {
                    type = "conditional",
                    value = u19.Int32Prop_ConditionalOptions.decode(v4),
                }
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.kind = {type = "literal", value = v4}
        end
    end

    return v6
end

function u273:jsonEncode() -- Line: 6069
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u273.jsonDecode(a1) -- Line: 6087; upvalues: u273 (val), u19 (val); types: a1: table
    local v1 = u273.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.Int32Prop_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u273.descriptor = {name = "Int32Prop", fullName = "roblox.apppageplatform.shared.v1beta1.Int32Prop"}
u19.Int32Prop = u273

typeRegistry.default:register(u19.Int32Prop)

local u285 = {}
u285.__index = u285

function u285.new(a1) -- Line: 6128; upvalues: u285 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u285))
end

function u285:encode() -- Line: 6137; upvalues: proto (val)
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
            v1, v2 = proto.writeVarInt(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "token" then
            v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u285.decode(a1) -- Line: 6165; upvalues: u285 (val), proto (val), prop_condition (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u285.new()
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
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            elseif v1 ~= 4 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "token", value = buffer.tostring(v4)}
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.kind = {type = "literal", value = v4}
        end
    end

    return v6
end

function u285:jsonEncode() -- Line: 6223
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
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
        end
    end

    return v1
end

function u285.jsonDecode(a1) -- Line: 6243; upvalues: u285 (val), prop_condition (val); types: a1: table
    local v1 = u285.new()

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

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    return v1
end

u285.descriptor = {
    name = "Int32Prop_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.Int32Prop_ConditionalOption = u285

typeRegistry.default:register(u19.Int32Prop_ConditionalOption)

local u297 = {}
u297.__index = u297

function u297.new(a1) -- Line: 6284; upvalues: u297 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u297
    ))
end

function u297:encode() -- Line: 6292; upvalues: proto (val)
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

function u297.decode(a1) -- Line: 6309; upvalues: u297 (val), proto (val), u19 (val); types: a1: buffer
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

            table.insert(v5.options, (u19.Int32Prop_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u297:jsonEncode() -- Line: 6352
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

function u297.jsonDecode(a1) -- Line: 6366; upvalues: u297 (val), u19 (val); types: a1: table
    local v1 = u297.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.Int32Prop_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u297.descriptor = {
    name = "Int32Prop_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.Int32Prop_ConditionalOptions = u297

typeRegistry.default:register(u19.Int32Prop_ConditionalOptions)

local u309 = {}
u309.__index = u309

function u309.new(a1) -- Line: 6395; upvalues: u309 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u309
    ))
end

function u309:encode() -- Line: 6401; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "token" then
            v1, v4 = proto.writeTag(v2, v3, 3, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "conditional" then
            local v5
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

function u309.decode(a1) -- Line: 6427; upvalues: u309 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u309.new()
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
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "token", value = buffer.tostring(v4)}
            elseif v1 ~= 4 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {
                    type = "conditional",
                    value = u19.Int64Prop_ConditionalOptions.decode(v4),
                }
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.kind = {type = "literal", value = v4}
        end
    end

    return v6
end

function u309:jsonEncode() -- Line: 6485
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u309.jsonDecode(a1) -- Line: 6503; upvalues: u309 (val), u19 (val); types: a1: table
    local v1 = u309.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.Int64Prop_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u309.descriptor = {name = "Int64Prop", fullName = "roblox.apppageplatform.shared.v1beta1.Int64Prop"}
u19.Int64Prop = u309

typeRegistry.default:register(u19.Int64Prop)

local u321 = {}
u321.__index = u321

function u321.new(a1) -- Line: 6544; upvalues: u321 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u321))
end

function u321:encode() -- Line: 6553; upvalues: proto (val)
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
            v1, v2 = proto.writeVarInt(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "token" then
            v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u321.decode(a1) -- Line: 6581; upvalues: u321 (val), proto (val), prop_condition (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u321.new()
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
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
            elseif v1 ~= 4 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "token", value = buffer.tostring(v4)}
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.kind = {type = "literal", value = v4}
        end
    end

    return v6
end

function u321:jsonEncode() -- Line: 6639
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
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
        end
    end

    return v1
end

function u321.jsonDecode(a1) -- Line: 6659; upvalues: u321 (val), prop_condition (val); types: a1: table
    local v1 = u321.new()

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

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    return v1
end

u321.descriptor = {
    name = "Int64Prop_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.Int64Prop_ConditionalOption = u321

typeRegistry.default:register(u19.Int64Prop_ConditionalOption)

local u333 = {}
u333.__index = u333

function u333.new(a1) -- Line: 6700; upvalues: u333 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u333
    ))
end

function u333:encode() -- Line: 6708; upvalues: proto (val)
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

function u333.decode(a1) -- Line: 6725; upvalues: u333 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u333.new()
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

            table.insert(v5.options, (u19.Int64Prop_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u333:jsonEncode() -- Line: 6768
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

function u333.jsonDecode(a1) -- Line: 6782; upvalues: u333 (val), u19 (val); types: a1: table
    local v1 = u333.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.Int64Prop_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u333.descriptor = {
    name = "Int64Prop_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.Int64Prop_ConditionalOptions = u333

typeRegistry.default:register(u19.Int64Prop_ConditionalOptions)

local u345 = {}
u345.__index = u345

function u345.new(a1) -- Line: 6811; upvalues: u345 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u345
    ))
end

function u345:encode() -- Line: 6817; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, if not self.kind.value then 0 else 1)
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

function u345.decode(a1) -- Line: 6840; upvalues: u345 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u345.new()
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
                    value = u19.BoolProp_ConditionalOptions.decode(v4),
                }
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v6.kind = {type = "literal", value = v4 ~= 0}
        end
    end

    return v6
end

function u345:jsonEncode() -- Line: 6893
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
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

function u345.jsonDecode(a1) -- Line: 6909; upvalues: u345 (val), u19 (val); types: a1: table
    local v1 = u345.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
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
            value = u19.BoolProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u345.descriptor = {name = "BoolProp", fullName = "roblox.apppageplatform.shared.v1beta1.BoolProp"}
u19.BoolProp = u345

typeRegistry.default:register(u19.BoolProp)

local u357 = {}
u357.__index = u357

function u357.new(a1) -- Line: 6946; upvalues: u357 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u357))
end

function u357:encode() -- Line: 6955; upvalues: proto (val)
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
            v1, v2 = proto.writeVarInt(v1, v2, if not self.kind.value then 0 else 1)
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

function u357.decode(a1) -- Line: 6980; upvalues: u357 (val), proto (val), prop_condition (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u357.new()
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
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v6.kind = {type = "literal", value = v4 ~= 0}
        end
    end

    return v6
end

function u357:jsonEncode() -- Line: 7033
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

function u357.jsonDecode(a1) -- Line: 7051; upvalues: u357 (val), prop_condition (val); types: a1: table
    local v1 = u357.new()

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

u357.descriptor = {
    name = "BoolProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.BoolProp_ConditionalOption = u357

typeRegistry.default:register(u19.BoolProp_ConditionalOption)

local u369 = {}
u369.__index = u369

function u369.new(a1) -- Line: 7088; upvalues: u369 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u369
    ))
end

function u369:encode() -- Line: 7096; upvalues: proto (val)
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

function u369.decode(a1) -- Line: 7113; upvalues: u369 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u369.new()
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

            table.insert(v5.options, (u19.BoolProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u369:jsonEncode() -- Line: 7156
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

function u369.jsonDecode(a1) -- Line: 7170; upvalues: u369 (val), u19 (val); types: a1: table
    local v1 = u369.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.BoolProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u369.descriptor = {
    name = "BoolProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.BoolProp_ConditionalOptions = u369

typeRegistry.default:register(u19.BoolProp_ConditionalOptions)

local u381 = {}
u381.__index = u381

function u381.new(a1) -- Line: 7199; upvalues: u381 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u381
    ))
end

function u381:encode() -- Line: 7205; upvalues: proto (val)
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

function u381.decode(a1)
    -- Line: 7229
    -- upvalues: u381 (val), proto (val), struct (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u381.new()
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
            v6.kind = {type = "literal", value = struct.Struct.decode(v4)}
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
            v6.kind = {type = "conditional", value = u19.StructProp_ConditionalOptions.decode(v4)}
        end
    end

    return v6
end

function u381:jsonEncode() -- Line: 7282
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

function u381.jsonDecode(a1) -- Line: 7298; upvalues: u381 (val), struct (val), u19 (val); types: a1: table
    local v1 = u381.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = struct.Struct.jsonDecode(a1.literal)}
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
            value = u19.StructProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u381.descriptor = {name = "StructProp", fullName = "roblox.apppageplatform.shared.v1beta1.StructProp"}
u19.StructProp = u381

typeRegistry.default:register(u19.StructProp)

local u393 = {}
u393.__index = u393

function u393.new(a1) -- Line: 7335; upvalues: u393 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u393))
end

function u393:encode() -- Line: 7344; upvalues: proto (val)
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

function u393.decode(a1)
    -- Line: 7370
    -- upvalues: u393 (val), proto (val), prop_condition (val), struct (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u393.new()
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
            v6.kind = {type = "literal", value = struct.Struct.decode(v4)}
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

function u393:jsonEncode() -- Line: 7423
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

function u393.jsonDecode(a1)
    -- Line: 7441
    -- upvalues: u393 (val), prop_condition (val), struct (val)
    -- types: a1: table
    local v1 = u393.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = struct.Struct.jsonDecode(a1.literal)}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u393.descriptor = {
    name = "StructProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.StructProp_ConditionalOption = u393

typeRegistry.default:register(u19.StructProp_ConditionalOption)

local u405 = {}
u405.__index = u405

function u405.new(a1) -- Line: 7478; upvalues: u405 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u405
    ))
end

function u405:encode() -- Line: 7486; upvalues: proto (val)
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

function u405.decode(a1) -- Line: 7503; upvalues: u405 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u405.new()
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

            table.insert(v5.options, (u19.StructProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u405:jsonEncode() -- Line: 7546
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

function u405.jsonDecode(a1) -- Line: 7560; upvalues: u405 (val), u19 (val); types: a1: table
    local v1 = u405.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.StructProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u405.descriptor = {
    name = "StructProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.StructProp_ConditionalOptions = u405

typeRegistry.default:register(u19.StructProp_ConditionalOptions)

local u417 = {}
u417.__index = u417

function u417.new(a1) -- Line: 7589; upvalues: u417 (val); types: a1: table?
    local v1 = {kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil}
    v1.alt = if a1 == nil then nil else if a1.alt ~= nil then a1.alt else nil

    return (setmetatable(v1, u417))
end

function u417:encode() -- Line: 7596; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1, v2 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v4 = v1
            v5 = v2
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v4 = v1
            v5 = v2
        elseif self.kind.type == "format" then
            v1 = self.kind.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        elseif self.kind.type == "conditional" then
            v1 = self.kind.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 4, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        elseif self.kind.type == "translation" then
            v1 = self.kind.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 5, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        end
    end

    if self.alt ~= nil then
        v1 = self.alt:encode()
        v2, v3 = proto.writeTag(v4, v5, 6, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u417.decode(a1) -- Line: 7633; upvalues: u417 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u417.new()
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
            v6.kind = {type = "literal", value = buffer.tostring(v4)}
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "format", value = u19.StringFormat.decode(v4)}
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {
                type = "conditional",
                value = u19.ImageStringProp_ConditionalOptions.decode(v4),
            }
        elseif v1 == 5 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "translation", value = u19.TranslationRef.decode(v4)}
        elseif v1 ~= 6 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.alt = u19.StringFormat.decode(v4)
        end
    end

    return v6
end

function u417:jsonEncode() -- Line: 7702
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
        elseif self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        elseif self.kind.type == "format" then
            v1.format = self.kind.value:jsonEncode()
        elseif self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        elseif self.kind.type == "translation" then
            v1.translation = self.kind.value:jsonEncode()
        end
    end

    if self.alt ~= nil then
        v1.alt = self.alt:jsonEncode()
    end

    return v1
end

function u417.jsonDecode(a1) -- Line: 7726; upvalues: u417 (val), u19 (val); types: a1: table
    local v1 = u417.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.format ~= nil then
        v1.kind = {type = "format", value = u19.StringFormat.jsonDecode(a1.format)}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.ImageStringProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    if a1.translation ~= nil then
        v1.kind = {
            type = "translation",
            value = u19.TranslationRef.jsonDecode(a1.translation),
        }
    end

    if a1.alt ~= nil then
        v1.alt = u19.StringFormat.jsonDecode(a1.alt)
    end

    return v1
end

u417.descriptor = {name = "ImageStringProp", fullName = "roblox.apppageplatform.shared.v1beta1.ImageStringProp"}
u19.ImageStringProp = u417

typeRegistry.default:register(u19.ImageStringProp)

local u429 = {}
u429.__index = u429

function u429.new(a1) -- Line: 7777; upvalues: u429 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u429))
end

function u429:encode() -- Line: 7786; upvalues: proto (val)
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
            v1, v2 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v4 = v1
            v5 = v2
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v4 = v1
            v5 = v2
        elseif self.kind.type == "format" then
            v1 = self.kind.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 4, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        elseif self.kind.type == "translation" then
            v1 = self.kind.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 5, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        end
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u429.decode(a1)
    -- Line: 7819
    -- upvalues: u429 (val), proto (val), prop_condition (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u429.new()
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
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "format", value = u19.StringFormat.decode(v4)}
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "translation", value = u19.TranslationRef.decode(v4)}
        end
    end

    return v6
end

function u429:jsonEncode() -- Line: 7882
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
            return v1
        end

        if self.kind.type == "format" then
            v1.format = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "translation" then
            v1.translation = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u429.jsonDecode(a1) -- Line: 7904; upvalues: u429 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u429.new()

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

    if a1.format ~= nil then
        v1.kind = {type = "format", value = u19.StringFormat.jsonDecode(a1.format)}
    end

    if a1.translation ~= nil then
        v1.kind = {
            type = "translation",
            value = u19.TranslationRef.jsonDecode(a1.translation),
        }
    end

    return v1
end

u429.descriptor = {
    name = "ImageStringProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.ImageStringProp_ConditionalOption = u429

typeRegistry.default:register(u19.ImageStringProp_ConditionalOption)

local u441 = {}
u441.__index = u441

function u441.new(a1) -- Line: 7951; upvalues: u441 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u441
    ))
end

function u441:encode() -- Line: 7959; upvalues: proto (val)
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

function u441.decode(a1) -- Line: 7976; upvalues: u441 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u441.new()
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

            table.insert(v5.options, (u19.ImageStringProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u441:jsonEncode() -- Line: 8019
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

function u441.jsonDecode(a1) -- Line: 8033; upvalues: u441 (val), u19 (val); types: a1: table
    local v1 = u441.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.ImageStringProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u441.descriptor = {
    name = "ImageStringProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.ImageStringProp_ConditionalOptions = u441

typeRegistry.default:register(u19.ImageStringProp_ConditionalOptions)

local u453 = {}
u453.__index = u453

function u453.new(a1) -- Line: 8064; upvalues: u453 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u453
    ))
end

function u453:encode() -- Line: 8070; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        else
            local v5

            if self.kind.type == "format" then
                v1 = self.kind.value:encode()
                v4, v5 = proto.writeTag(v2, v3, 3, proto.wireTypes.lengthDelimited)
                v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
                v2 = v4
                v3 = v5
            elseif self.kind.type == "conditional" then
                v1 = self.kind.value:encode()
                v4, v5 = proto.writeTag(v2, v3, 4, proto.wireTypes.lengthDelimited)
                v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
                v2 = v4
                v3 = v5
            elseif self.kind.type == "translation" then
                v1 = self.kind.value:encode()
                v4, v5 = proto.writeTag(v2, v3, 5, proto.wireTypes.lengthDelimited)
                v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
                v2 = v4
                v3 = v5
            end
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u453.decode(a1) -- Line: 8101; upvalues: u453 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u453.new()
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
            v6.kind = {type = "literal", value = buffer.tostring(v4)}
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "format", value = u19.StringFormat.decode(v4)}
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {
                type = "conditional",
                value = u19.ImageSetProp_ConditionalOptions.decode(v4),
            }
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "translation", value = u19.TranslationRef.decode(v4)}
        end
    end

    return v6
end

function u453:jsonEncode() -- Line: 8164
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
            return v1
        end

        if self.kind.type == "format" then
            v1.format = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "translation" then
            v1.translation = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u453.jsonDecode(a1) -- Line: 8184; upvalues: u453 (val), u19 (val); types: a1: table
    local v1 = u453.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    if a1.format ~= nil then
        v1.kind = {type = "format", value = u19.StringFormat.jsonDecode(a1.format)}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.ImageSetProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    if a1.translation ~= nil then
        v1.kind = {
            type = "translation",
            value = u19.TranslationRef.jsonDecode(a1.translation),
        }
    end

    return v1
end

u453.descriptor = {name = "ImageSetProp", fullName = "roblox.apppageplatform.shared.v1beta1.ImageSetProp"}
u19.ImageSetProp = u453

typeRegistry.default:register(u19.ImageSetProp)

local u465 = {}
u465.__index = u465

function u465.new(a1) -- Line: 8229; upvalues: u465 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u465))
end

function u465:encode() -- Line: 8238; upvalues: proto (val)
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
            v1, v2 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v4 = v1
            v5 = v2
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v4 = v1
            v5 = v2
        elseif self.kind.type == "format" then
            v1 = self.kind.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 4, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        elseif self.kind.type == "translation" then
            v1 = self.kind.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 5, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        end
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u465.decode(a1)
    -- Line: 8271
    -- upvalues: u465 (val), proto (val), prop_condition (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u465.new()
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
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "format", value = u19.StringFormat.decode(v4)}
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "translation", value = u19.TranslationRef.decode(v4)}
        end
    end

    return v6
end

function u465:jsonEncode() -- Line: 8334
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
            return v1
        end

        if self.kind.type == "format" then
            v1.format = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "translation" then
            v1.translation = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u465.jsonDecode(a1) -- Line: 8356; upvalues: u465 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u465.new()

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

    if a1.format ~= nil then
        v1.kind = {type = "format", value = u19.StringFormat.jsonDecode(a1.format)}
    end

    if a1.translation ~= nil then
        v1.kind = {
            type = "translation",
            value = u19.TranslationRef.jsonDecode(a1.translation),
        }
    end

    return v1
end

u465.descriptor = {
    name = "ImageSetProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.ImageSetProp_ConditionalOption = u465

typeRegistry.default:register(u19.ImageSetProp_ConditionalOption)

local u477 = {}
u477.__index = u477

function u477.new(a1) -- Line: 8401; upvalues: u477 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u477
    ))
end

function u477:encode() -- Line: 8409; upvalues: proto (val)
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

function u477.decode(a1) -- Line: 8426; upvalues: u477 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u477.new()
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

            table.insert(v5.options, (u19.ImageSetProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u477:jsonEncode() -- Line: 8469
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

function u477.jsonDecode(a1) -- Line: 8483; upvalues: u477 (val), u19 (val); types: a1: table
    local v1 = u477.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.ImageSetProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u477.descriptor = {
    name = "ImageSetProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.ImageSetProp_ConditionalOptions = u477

typeRegistry.default:register(u19.ImageSetProp_ConditionalOptions)

local u489 = {}
u489.__index = u489

function u489.new(a1) -- Line: 8512; upvalues: u489 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u489
    ))
end

function u489:encode() -- Line: 8518; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "token" then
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
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 4, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u489.decode(a1) -- Line: 8544; upvalues: u489 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u489.new()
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
            v6.kind = {type = "literal", value = buffer.tostring(v4)}
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "conditional", value = u19.ColorProp_ConditionalOptions.decode(v4)}
        elseif v1 ~= 4 then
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

function u489:jsonEncode() -- Line: 8602
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u489.jsonDecode(a1) -- Line: 8620; upvalues: u489 (val), u19 (val); types: a1: table
    local v1 = u489.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.ColorProp_ConditionalOptions.jsonDecode(a1.conditional),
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

u489.descriptor = {name = "ColorProp", fullName = "roblox.apppageplatform.shared.v1beta1.ColorProp"}
u19.ColorProp = u489

typeRegistry.default:register(u19.ColorProp)

local u501 = {}
u501.__index = u501

function u501.new(a1) -- Line: 8661; upvalues: u501 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u501))
end

function u501:encode() -- Line: 8670; upvalues: proto (val)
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
        elseif self.kind.type == "token" then
            v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u501.decode(a1) -- Line: 8698; upvalues: u501 (val), proto (val), prop_condition (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u501.new()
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
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 ~= 4 then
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

function u501:jsonEncode() -- Line: 8756
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u501.jsonDecode(a1) -- Line: 8776; upvalues: u501 (val), prop_condition (val); types: a1: table
    local v1 = u501.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u501.descriptor = {
    name = "ColorProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.ColorProp_ConditionalOption = u501

typeRegistry.default:register(u19.ColorProp_ConditionalOption)

local u513 = {}
u513.__index = u513

function u513.new(a1) -- Line: 8817; upvalues: u513 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u513
    ))
end

function u513:encode() -- Line: 8825; upvalues: proto (val)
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

function u513.decode(a1) -- Line: 8842; upvalues: u513 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u513.new()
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

            table.insert(v5.options, (u19.ColorProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u513:jsonEncode() -- Line: 8885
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

function u513.jsonDecode(a1) -- Line: 8899; upvalues: u513 (val), u19 (val); types: a1: table
    local v1 = u513.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.ColorProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u513.descriptor = {
    name = "ColorProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.ColorProp_ConditionalOptions = u513

typeRegistry.default:register(u19.ColorProp_ConditionalOptions)

local u525 = {}
u525.__index = u525

function u525.new(a1) -- Line: 8928; upvalues: u525 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u525
    ))
end

function u525:encode() -- Line: 8934; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "token" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "conditional" then
            local v5
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u525.decode(a1) -- Line: 8954; upvalues: u525 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u525.new()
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
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {
                type = "conditional",
                value = u19.TypographyProp_ConditionalOptions.decode(v4),
            }
        end
    end

    return v6
end

function u525:jsonEncode() -- Line: 9003
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u525.jsonDecode(a1) -- Line: 9017; upvalues: u525 (val), u19 (val); types: a1: table
    local v1 = u525.new()

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.TypographyProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u525.descriptor = {name = "TypographyProp", fullName = "roblox.apppageplatform.shared.v1beta1.TypographyProp"}
u19.TypographyProp = u525

typeRegistry.default:register(u19.TypographyProp)

local u537 = {}
u537.__index = u537

function u537.new(a1) -- Line: 9048; upvalues: u537 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u537))
end

function u537:encode() -- Line: 9057; upvalues: proto (val)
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

    if self.kind ~= nil and self.kind.type == "token" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.kind.value)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u537.decode(a1) -- Line: 9079; upvalues: u537 (val), proto (val), prop_condition (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u537.new()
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
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        end
    end

    return v6
end

function u537:jsonEncode() -- Line: 9127
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil and self.kind.type == "token" then
        v1.token = self.kind.value
    end

    return v1
end

function u537.jsonDecode(a1) -- Line: 9143; upvalues: u537 (val), prop_condition (val); types: a1: table
    local v1 = u537.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    return v1
end

u537.descriptor = {
    name = "TypographyProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.TypographyProp_ConditionalOption = u537

typeRegistry.default:register(u19.TypographyProp_ConditionalOption)

local u549 = {}
u549.__index = u549

function u549.new(a1) -- Line: 9174; upvalues: u549 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u549
    ))
end

function u549:encode() -- Line: 9182; upvalues: proto (val)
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

function u549.decode(a1) -- Line: 9199; upvalues: u549 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u549.new()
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

            table.insert(v5.options, (u19.TypographyProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u549:jsonEncode() -- Line: 9242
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

function u549.jsonDecode(a1) -- Line: 9256; upvalues: u549 (val), u19 (val); types: a1: table
    local v1 = u549.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.TypographyProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u549.descriptor = {
    name = "TypographyProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.TypographyProp_ConditionalOptions = u549

typeRegistry.default:register(u19.TypographyProp_ConditionalOptions)

local u561 = {}
u561.__index = u561

function u561.new(a1) -- Line: 9287; upvalues: u561 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u561
    ))
end

function u561:encode() -- Line: 9293; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "token" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "conditional" then
            local v5
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u561.decode(a1) -- Line: 9313; upvalues: u561 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u561.new()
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
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {
                type = "conditional",
                value = u19.TypographyFontProp_ConditionalOptions.decode(v4),
            }
        end
    end

    return v6
end

function u561:jsonEncode() -- Line: 9362
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u561.jsonDecode(a1) -- Line: 9376; upvalues: u561 (val), u19 (val); types: a1: table
    local v1 = u561.new()

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.TypographyFontProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u561.descriptor = {name = "TypographyFontProp", fullName = "roblox.apppageplatform.shared.v1beta1.TypographyFontProp"}
u19.TypographyFontProp = u561

typeRegistry.default:register(u19.TypographyFontProp)

local u573 = {}
u573.__index = u573

function u573.new(a1) -- Line: 9407; upvalues: u573 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u573))
end

function u573:encode() -- Line: 9416; upvalues: proto (val)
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

    if self.kind ~= nil and self.kind.type == "token" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.kind.value)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u573.decode(a1) -- Line: 9438; upvalues: u573 (val), proto (val), prop_condition (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u573.new()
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
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        end
    end

    return v6
end

function u573:jsonEncode() -- Line: 9486
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil and self.kind.type == "token" then
        v1.token = self.kind.value
    end

    return v1
end

function u573.jsonDecode(a1) -- Line: 9502; upvalues: u573 (val), prop_condition (val); types: a1: table
    local v1 = u573.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    return v1
end

u573.descriptor = {
    name = "TypographyFontProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.TypographyFontProp_ConditionalOption = u573

typeRegistry.default:register(u19.TypographyFontProp_ConditionalOption)

local u585 = {}
u585.__index = u585

function u585.new(a1) -- Line: 9533; upvalues: u585 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u585
    ))
end

function u585:encode() -- Line: 9541; upvalues: proto (val)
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

function u585.decode(a1) -- Line: 9558; upvalues: u585 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u585.new()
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

            table.insert(v5.options, (u19.TypographyFontProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u585:jsonEncode() -- Line: 9601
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

function u585.jsonDecode(a1) -- Line: 9615; upvalues: u585 (val), u19 (val); types: a1: table
    local v1 = u585.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.TypographyFontProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u585.descriptor = {
    name = "TypographyFontProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.TypographyFontProp_ConditionalOptions = u585

typeRegistry.default:register(u19.TypographyFontProp_ConditionalOptions)

local u597 = {}
u597.__index = u597

function u597.new(a1) -- Line: 9646; upvalues: u597 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u597
    ))
end

function u597:encode() -- Line: 9652; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "token" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "conditional" then
            local v5
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u597.decode(a1) -- Line: 9672; upvalues: u597 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u597.new()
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
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {
                type = "conditional",
                value = u19.ColorStyleProp_ConditionalOptions.decode(v4),
            }
        end
    end

    return v6
end

function u597:jsonEncode() -- Line: 9721
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u597.jsonDecode(a1) -- Line: 9735; upvalues: u597 (val), u19 (val); types: a1: table
    local v1 = u597.new()

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.ColorStyleProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u597.descriptor = {name = "ColorStyleProp", fullName = "roblox.apppageplatform.shared.v1beta1.ColorStyleProp"}
u19.ColorStyleProp = u597

typeRegistry.default:register(u19.ColorStyleProp)

local u609 = {}
u609.__index = u609

function u609.new(a1) -- Line: 9766; upvalues: u609 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u609))
end

function u609:encode() -- Line: 9775; upvalues: proto (val)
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

    if self.kind ~= nil and self.kind.type == "token" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.kind.value)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u609.decode(a1) -- Line: 9797; upvalues: u609 (val), proto (val), prop_condition (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u609.new()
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
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        end
    end

    return v6
end

function u609:jsonEncode() -- Line: 9845
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil and self.kind.type == "token" then
        v1.token = self.kind.value
    end

    return v1
end

function u609.jsonDecode(a1) -- Line: 9861; upvalues: u609 (val), prop_condition (val); types: a1: table
    local v1 = u609.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    return v1
end

u609.descriptor = {
    name = "ColorStyleProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.ColorStyleProp_ConditionalOption = u609

typeRegistry.default:register(u19.ColorStyleProp_ConditionalOption)

local u621 = {}
u621.__index = u621

function u621.new(a1) -- Line: 9892; upvalues: u621 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u621
    ))
end

function u621:encode() -- Line: 9900; upvalues: proto (val)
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

function u621.decode(a1) -- Line: 9917; upvalues: u621 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u621.new()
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

            table.insert(v5.options, (u19.ColorStyleProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u621:jsonEncode() -- Line: 9960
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

function u621.jsonDecode(a1) -- Line: 9974; upvalues: u621 (val), u19 (val); types: a1: table
    local v1 = u621.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.ColorStyleProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u621.descriptor = {
    name = "ColorStyleProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.ColorStyleProp_ConditionalOptions = u621

typeRegistry.default:register(u19.ColorStyleProp_ConditionalOptions)

local u633 = {}
u633.__index = u633

function u633.new(a1) -- Line: 10005; upvalues: u633 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u633
    ))
end

function u633:encode() -- Line: 10011; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "conditional" then
            local v5
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 3, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u633.decode(a1) -- Line: 10034; upvalues: u633 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u633.new()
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
            v6.kind = {type = "literal", value = buffer.tostring(v4)}
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {
                type = "conditional",
                value = u19.FillBehaviorProp_ConditionalOptions.decode(v4),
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

function u633:jsonEncode() -- Line: 10088
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u633.jsonDecode(a1) -- Line: 10104; upvalues: u633 (val), u19 (val); types: a1: table
    local v1 = u633.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.FillBehaviorProp_ConditionalOptions.jsonDecode(a1.conditional),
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

u633.descriptor = {name = "FillBehaviorProp", fullName = "roblox.apppageplatform.shared.v1beta1.FillBehaviorProp"}
u19.FillBehaviorProp = u633

typeRegistry.default:register(u19.FillBehaviorProp)

local u645 = {}
u645.__index = u645

function u645.new(a1) -- Line: 10143; upvalues: u645 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u645))
end

function u645:encode() -- Line: 10152; upvalues: proto (val)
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

function u645.decode(a1) -- Line: 10177; upvalues: u645 (val), proto (val), prop_condition (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u645.new()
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

function u645:jsonEncode() -- Line: 10230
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

function u645.jsonDecode(a1) -- Line: 10248; upvalues: u645 (val), prop_condition (val); types: a1: table
    local v1 = u645.new()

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

u645.descriptor = {
    name = "FillBehaviorProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.FillBehaviorProp_ConditionalOption = u645

typeRegistry.default:register(u19.FillBehaviorProp_ConditionalOption)

local u657 = {}
u657.__index = u657

function u657.new(a1) -- Line: 10287; upvalues: u657 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u657
    ))
end

function u657:encode() -- Line: 10295; upvalues: proto (val)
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

function u657.decode(a1) -- Line: 10312; upvalues: u657 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u657.new()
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

            table.insert(v5.options, (u19.FillBehaviorProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u657:jsonEncode() -- Line: 10355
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

function u657.jsonDecode(a1) -- Line: 10369; upvalues: u657 (val), u19 (val); types: a1: table
    local v1 = u657.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.FillBehaviorProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u657.descriptor = {
    name = "FillBehaviorProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.FillBehaviorProp_ConditionalOptions = u657

typeRegistry.default:register(u19.FillBehaviorProp_ConditionalOptions)

local u669 = {}
u669.__index = u669

function u669.new(a1) -- Line: 10400; upvalues: u669 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u669
    ))
end

function u669:encode() -- Line: 10406; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "conditional" then
            local v5
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 3, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u669.decode(a1) -- Line: 10429; upvalues: u669 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u669.new()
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
            v6.kind = {type = "literal", value = buffer.tostring(v4)}
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {
                type = "conditional",
                value = u19.InputSizeProp_ConditionalOptions.decode(v4),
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

function u669:jsonEncode() -- Line: 10483
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u669.jsonDecode(a1) -- Line: 10499; upvalues: u669 (val), u19 (val); types: a1: table
    local v1 = u669.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.InputSizeProp_ConditionalOptions.jsonDecode(a1.conditional),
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

u669.descriptor = {name = "InputSizeProp", fullName = "roblox.apppageplatform.shared.v1beta1.InputSizeProp"}
u19.InputSizeProp = u669

typeRegistry.default:register(u19.InputSizeProp)

local u681 = {}
u681.__index = u681

function u681.new(a1) -- Line: 10538; upvalues: u681 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u681))
end

function u681:encode() -- Line: 10547; upvalues: proto (val)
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

function u681.decode(a1) -- Line: 10572; upvalues: u681 (val), proto (val), prop_condition (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u681.new()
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

function u681:jsonEncode() -- Line: 10625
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

function u681.jsonDecode(a1) -- Line: 10643; upvalues: u681 (val), prop_condition (val); types: a1: table
    local v1 = u681.new()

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

u681.descriptor = {
    name = "InputSizeProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.InputSizeProp_ConditionalOption = u681

typeRegistry.default:register(u19.InputSizeProp_ConditionalOption)

local u693 = {}
u693.__index = u693

function u693.new(a1) -- Line: 10680; upvalues: u693 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u693
    ))
end

function u693:encode() -- Line: 10688; upvalues: proto (val)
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

function u693.decode(a1) -- Line: 10705; upvalues: u693 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u693.new()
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

            table.insert(v5.options, (u19.InputSizeProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u693:jsonEncode() -- Line: 10748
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

function u693.jsonDecode(a1) -- Line: 10762; upvalues: u693 (val), u19 (val); types: a1: table
    local v1 = u693.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.InputSizeProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u693.descriptor = {
    name = "InputSizeProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.InputSizeProp_ConditionalOptions = u693

typeRegistry.default:register(u19.InputSizeProp_ConditionalOptions)

local u705 = {}
u705.__index = u705

function u705.new(a1) -- Line: 10793; upvalues: u705 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u705
    ))
end

function u705:encode() -- Line: 10799; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "token" then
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
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 4, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u705.decode(a1) -- Line: 10825; upvalues: u705 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u705.new()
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
            v6.kind = {type = "literal", value = buffer.tostring(v4)}
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "conditional", value = u19.UDimProp_ConditionalOptions.decode(v4)}
        elseif v1 ~= 4 then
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

function u705:jsonEncode() -- Line: 10883
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u705.jsonDecode(a1) -- Line: 10901; upvalues: u705 (val), u19 (val); types: a1: table
    local v1 = u705.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.UDimProp_ConditionalOptions.jsonDecode(a1.conditional),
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

u705.descriptor = {name = "UDimProp", fullName = "roblox.apppageplatform.shared.v1beta1.UDimProp"}
u19.UDimProp = u705

typeRegistry.default:register(u19.UDimProp)

local u717 = {}
u717.__index = u717

function u717.new(a1) -- Line: 10942; upvalues: u717 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u717))
end

function u717:encode() -- Line: 10951; upvalues: proto (val)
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
        elseif self.kind.type == "token" then
            v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u717.decode(a1) -- Line: 10979; upvalues: u717 (val), proto (val), prop_condition (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u717.new()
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
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 ~= 4 then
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

function u717:jsonEncode() -- Line: 11037
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u717.jsonDecode(a1) -- Line: 11057; upvalues: u717 (val), prop_condition (val); types: a1: table
    local v1 = u717.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u717.descriptor = {
    name = "UDimProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.UDimProp_ConditionalOption = u717

typeRegistry.default:register(u19.UDimProp_ConditionalOption)

local u729 = {}
u729.__index = u729

function u729.new(a1) -- Line: 11098; upvalues: u729 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u729
    ))
end

function u729:encode() -- Line: 11106; upvalues: proto (val)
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

function u729.decode(a1) -- Line: 11123; upvalues: u729 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u729.new()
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

            table.insert(v5.options, (u19.UDimProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u729:jsonEncode() -- Line: 11166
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

function u729.jsonDecode(a1) -- Line: 11180; upvalues: u729 (val), u19 (val); types: a1: table
    local v1 = u729.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.UDimProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u729.descriptor = {
    name = "UDimProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.UDimProp_ConditionalOptions = u729

typeRegistry.default:register(u19.UDimProp_ConditionalOptions)

local u741 = {}
u741.__index = u741

function u741.new(a1) -- Line: 11209; upvalues: u741 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u741
    ))
end

function u741:encode() -- Line: 11215; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "token" then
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
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 4, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u741.decode(a1) -- Line: 11241; upvalues: u741 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u741.new()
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
            v6.kind = {type = "literal", value = buffer.tostring(v4)}
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "conditional", value = u19.UDim2Prop_ConditionalOptions.decode(v4)}
        elseif v1 ~= 4 then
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

function u741:jsonEncode() -- Line: 11299
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u741.jsonDecode(a1) -- Line: 11317; upvalues: u741 (val), u19 (val); types: a1: table
    local v1 = u741.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.UDim2Prop_ConditionalOptions.jsonDecode(a1.conditional),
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

u741.descriptor = {name = "UDim2Prop", fullName = "roblox.apppageplatform.shared.v1beta1.UDim2Prop"}
u19.UDim2Prop = u741

typeRegistry.default:register(u19.UDim2Prop)

local u753 = {}
u753.__index = u753

function u753.new(a1) -- Line: 11358; upvalues: u753 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u753))
end

function u753:encode() -- Line: 11367; upvalues: proto (val)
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
        elseif self.kind.type == "token" then
            v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u753.decode(a1) -- Line: 11395; upvalues: u753 (val), proto (val), prop_condition (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u753.new()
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
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 ~= 4 then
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

function u753:jsonEncode() -- Line: 11453
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u753.jsonDecode(a1) -- Line: 11473; upvalues: u753 (val), prop_condition (val); types: a1: table
    local v1 = u753.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u753.descriptor = {
    name = "UDim2Prop_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.UDim2Prop_ConditionalOption = u753

typeRegistry.default:register(u19.UDim2Prop_ConditionalOption)

local u765 = {}
u765.__index = u765

function u765.new(a1) -- Line: 11514; upvalues: u765 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u765
    ))
end

function u765:encode() -- Line: 11522; upvalues: proto (val)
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

function u765.decode(a1) -- Line: 11539; upvalues: u765 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u765.new()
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

            table.insert(v5.options, (u19.UDim2Prop_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u765:jsonEncode() -- Line: 11582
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

function u765.jsonDecode(a1) -- Line: 11596; upvalues: u765 (val), u19 (val); types: a1: table
    local v1 = u765.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.UDim2Prop_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u765.descriptor = {
    name = "UDim2Prop_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.UDim2Prop_ConditionalOptions = u765

typeRegistry.default:register(u19.UDim2Prop_ConditionalOptions)

local u777 = {}
u777.__index = u777

function u777.new(a1) -- Line: 11625; upvalues: u777 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u777
    ))
end

function u777:encode() -- Line: 11631; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "token" then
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
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 4, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u777.decode(a1) -- Line: 11657; upvalues: u777 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u777.new()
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
            v6.kind = {type = "literal", value = buffer.tostring(v4)}
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {
                type = "conditional",
                value = u19.Vector2Prop_ConditionalOptions.decode(v4),
            }
        elseif v1 ~= 4 then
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

function u777:jsonEncode() -- Line: 11715
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u777.jsonDecode(a1) -- Line: 11733; upvalues: u777 (val), u19 (val); types: a1: table
    local v1 = u777.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.Vector2Prop_ConditionalOptions.jsonDecode(a1.conditional),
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

u777.descriptor = {name = "Vector2Prop", fullName = "roblox.apppageplatform.shared.v1beta1.Vector2Prop"}
u19.Vector2Prop = u777

typeRegistry.default:register(u19.Vector2Prop)

local u789 = {}
u789.__index = u789

function u789.new(a1) -- Line: 11774; upvalues: u789 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u789))
end

function u789:encode() -- Line: 11783; upvalues: proto (val)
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
        elseif self.kind.type == "token" then
            v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u789.decode(a1) -- Line: 11811; upvalues: u789 (val), proto (val), prop_condition (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u789.new()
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
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 ~= 4 then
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

function u789:jsonEncode() -- Line: 11869
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u789.jsonDecode(a1) -- Line: 11889; upvalues: u789 (val), prop_condition (val); types: a1: table
    local v1 = u789.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u789.descriptor = {
    name = "Vector2Prop_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.Vector2Prop_ConditionalOption = u789

typeRegistry.default:register(u19.Vector2Prop_ConditionalOption)

local u801 = {}
u801.__index = u801

function u801.new(a1) -- Line: 11930; upvalues: u801 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u801
    ))
end

function u801:encode() -- Line: 11938; upvalues: proto (val)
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

function u801.decode(a1) -- Line: 11955; upvalues: u801 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u801.new()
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

            table.insert(v5.options, (u19.Vector2Prop_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u801:jsonEncode() -- Line: 11998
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

function u801.jsonDecode(a1) -- Line: 12012; upvalues: u801 (val), u19 (val); types: a1: table
    local v1 = u801.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.Vector2Prop_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u801.descriptor = {
    name = "Vector2Prop_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.Vector2Prop_ConditionalOptions = u801

typeRegistry.default:register(u19.Vector2Prop_ConditionalOptions)

local u813 = {}
u813.__index = u813

function u813.new(a1) -- Line: 12041; upvalues: u813 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u813
    ))
end

function u813:encode() -- Line: 12047; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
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

function u813.decode(a1) -- Line: 12070; upvalues: u813 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u813.new()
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
            v6.kind = {type = "literal", value = buffer.tostring(v4)}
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
            v6.kind = {type = "conditional", value = u19.IconProp_ConditionalOptions.decode(v4)}
        end
    end

    return v6
end

function u813:jsonEncode() -- Line: 12123
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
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

function u813.jsonDecode(a1) -- Line: 12139; upvalues: u813 (val), u19 (val); types: a1: table
    local v1 = u813.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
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
            value = u19.IconProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u813.descriptor = {name = "IconProp", fullName = "roblox.apppageplatform.shared.v1beta1.IconProp"}
u19.IconProp = u813

typeRegistry.default:register(u19.IconProp)

local u825 = {}
u825.__index = u825

function u825.new(a1) -- Line: 12176; upvalues: u825 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u825))
end

function u825:encode() -- Line: 12185; upvalues: proto (val)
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

function u825.decode(a1) -- Line: 12210; upvalues: u825 (val), proto (val), prop_condition (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u825.new()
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

function u825:jsonEncode() -- Line: 12263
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

function u825.jsonDecode(a1) -- Line: 12281; upvalues: u825 (val), prop_condition (val); types: a1: table
    local v1 = u825.new()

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

u825.descriptor = {
    name = "IconProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.IconProp_ConditionalOption = u825

typeRegistry.default:register(u19.IconProp_ConditionalOption)

local u837 = {}
u837.__index = u837

function u837.new(a1) -- Line: 12318; upvalues: u837 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u837
    ))
end

function u837:encode() -- Line: 12326; upvalues: proto (val)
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

function u837.decode(a1) -- Line: 12343; upvalues: u837 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u837.new()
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

            table.insert(v5.options, (u19.IconProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u837:jsonEncode() -- Line: 12386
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

function u837.jsonDecode(a1) -- Line: 12400; upvalues: u837 (val), u19 (val); types: a1: table
    local v1 = u837.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.IconProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u837.descriptor = {
    name = "IconProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.IconProp_ConditionalOptions = u837

typeRegistry.default:register(u19.IconProp_ConditionalOptions)

local u849 = {}
u849.__index = u849

function u849.new(a1) -- Line: 12429; upvalues: u849 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u849
    ))
end

function u849:encode() -- Line: 12435; upvalues: proto (val)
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

function u849.decode(a1) -- Line: 12459; upvalues: u849 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u849.new()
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
                value = u19.FoundationIconConfigProp_FoundationIconConfig.decode(v4),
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
                value = u19.FoundationIconConfigProp_ConditionalOptions.decode(v4),
            }
        end
    end

    return v6
end

function u849:jsonEncode() -- Line: 12518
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

function u849.jsonDecode(a1) -- Line: 12534; upvalues: u849 (val), u19 (val); types: a1: table
    local v1 = u849.new()

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.FoundationIconConfigProp_FoundationIconConfig.jsonDecode(a1.literal),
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
            value = u19.FoundationIconConfigProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u849.descriptor = {
    name = "FoundationIconConfigProp",
    fullName = "roblox.apppageplatform.shared.v1beta1.FoundationIconConfigProp",
}
u19.FoundationIconConfigProp = u849

typeRegistry.default:register(u19.FoundationIconConfigProp)

local u861 = {}
u861.__index = u861

function u861.new(a1) -- Line: 12576; upvalues: u861 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u861))
end

function u861:encode() -- Line: 12585; upvalues: proto (val)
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

function u861.decode(a1)
    -- Line: 12613
    -- upvalues: u861 (val), proto (val), prop_condition (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u861.new()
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
                value = u19.FoundationIconConfigProp_FoundationIconConfig.decode(v4),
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

function u861:jsonEncode() -- Line: 12671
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

function u861.jsonDecode(a1) -- Line: 12691; upvalues: u861 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u861.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.FoundationIconConfigProp_FoundationIconConfig.jsonDecode(a1.literal),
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

u861.descriptor = {
    name = "FoundationIconConfigProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.FoundationIconConfigProp_ConditionalOption = u861

typeRegistry.default:register(u19.FoundationIconConfigProp_ConditionalOption)

local u873 = {}
u873.__index = u873

function u873.new(a1) -- Line: 12733; upvalues: u873 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u873
    ))
end

function u873:encode() -- Line: 12741; upvalues: proto (val)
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

function u873.decode(a1) -- Line: 12760; upvalues: u873 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u873.new()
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

            table.insert(v5.options, (u19.FoundationIconConfigProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u873:jsonEncode() -- Line: 12805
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

function u873.jsonDecode(a1) -- Line: 12821; upvalues: u873 (val), u19 (val); types: a1: table
    local v1 = u873.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.FoundationIconConfigProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u873.descriptor = {
    name = "FoundationIconConfigProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.FoundationIconConfigProp_ConditionalOptions = u873

typeRegistry.default:register(u19.FoundationIconConfigProp_ConditionalOptions)

local u885 = {}
u885.__index = u885

function u885.new(a1) -- Line: 12852; upvalues: u885 (val); types: a1: table?
    local v1 = {name = if a1 == nil then nil else if a1.name ~= nil then a1.name else nil}
    v1.variant = if a1 == nil then nil else if a1.variant ~= nil then a1.variant else nil

    return (setmetatable(v1, u885))
end

function u885:encode() -- Line: 12861; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.name ~= nil then
        v1 = self.name:encode()
        v2, v3 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.variant ~= nil then
        v1 = self.variant:encode()
        v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u885.decode(a1) -- Line: 12884; upvalues: u885 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u885.new()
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
            v6.name = u19.StringProp.decode(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.variant = u19.StringProp.decode(v4)
        end
    end

    return v6
end

function u885:jsonEncode() -- Line: 12934
    local v1 = {}

    if self.name ~= nil then
        v1.name = self.name:jsonEncode()
    end

    if self.variant ~= nil then
        v1.variant = self.variant:jsonEncode()
    end

    return v1
end

function u885.jsonDecode(a1) -- Line: 12950; upvalues: u885 (val), u19 (val); types: a1: table
    local v1 = u885.new()

    if a1.name ~= nil then
        v1.name = u19.StringProp.jsonDecode(a1.name)
    end

    if a1.variant ~= nil then
        v1.variant = u19.StringProp.jsonDecode(a1.variant)
    end

    return v1
end

u885.descriptor = {
    name = "FoundationIconConfigProp_FoundationIconConfig",
    fullName = "roblox.apppageplatform.shared.v1beta1.FoundationIconConfig",
}
u19.FoundationIconConfigProp_FoundationIconConfig = u885

typeRegistry.default:register(u19.FoundationIconConfigProp_FoundationIconConfig)

local u897 = {}
u897.__index = u897

function u897.new(a1) -- Line: 12980; upvalues: u897 (val); types: a1: table?
    return (setmetatable(
        {
            oneof_prop = if a1 == nil then nil else if a1.oneof_prop ~= nil then a1.oneof_prop else nil,
        },
        u897
    ))
end

function u897:encode() -- Line: 12986; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.oneof_prop ~= nil then
        local v4, v5

        if self.oneof_prop.type == "string_prop" then
            v1 = self.oneof_prop.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.oneof_prop.type == "int32_prop" then
            v1 = self.oneof_prop.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u897.decode(a1) -- Line: 13007; upvalues: u897 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u897.new()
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
            v6.oneof_prop = {type = "string_prop", value = u19.StringProp.decode(v4)}
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "int32_prop", value = u19.Int32Prop.decode(v4)}
        end
    end

    return v6
end

function u897:jsonEncode() -- Line: 13055
    local v1 = {}

    if self.oneof_prop ~= nil then
        if self.oneof_prop.type == "string_prop" then
            v1.stringProp = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "int32_prop" then
            v1.int32Prop = self.oneof_prop.value:jsonEncode()
        end
    end

    return v1
end

function u897.jsonDecode(a1) -- Line: 13069; upvalues: u897 (val), u19 (val); types: a1: table
    local v1 = u897.new()

    if a1.string_prop ~= nil then
        v1.oneof_prop = {type = "string_prop", value = u19.StringProp.jsonDecode(a1.string_prop)}
    end

    if a1.stringProp ~= nil then
        v1.oneof_prop = {type = "string_prop", value = u19.StringProp.jsonDecode(a1.stringProp)}
    end

    if a1.int32_prop ~= nil then
        v1.oneof_prop = {type = "int32_prop", value = u19.Int32Prop.jsonDecode(a1.int32_prop)}
    end

    if a1.int32Prop ~= nil then
        v1.oneof_prop = {type = "int32_prop", value = u19.Int32Prop.jsonDecode(a1.int32Prop)}
    end

    return v1
end

u897.descriptor = {name = "IconSizeProp", fullName = "roblox.apppageplatform.shared.v1beta1.IconSizeProp"}
u19.IconSizeProp = u897

typeRegistry.default:register(u19.IconSizeProp)

local u909 = {}
u909.__index = u909

function u909.new(a1) -- Line: 13105; upvalues: u909 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u909
    ))
end

function u909:encode() -- Line: 13111; upvalues: proto (val)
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
        elseif self.kind.type == "conditional" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 3, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u909.decode(a1) -- Line: 13135; upvalues: u909 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u909.new()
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
            v6.kind = {type = "literal", value = u19.GradientProp_GradientData.decode(v4)}
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {
                type = "conditional",
                value = u19.GradientProp_ConditionalOptions.decode(v4),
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

function u909:jsonEncode() -- Line: 13188
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u909.jsonDecode(a1) -- Line: 13204; upvalues: u909 (val), u19 (val); types: a1: table
    local v1 = u909.new()

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.GradientProp_GradientData.jsonDecode(a1.literal),
        }
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.GradientProp_ConditionalOptions.jsonDecode(a1.conditional),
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

u909.descriptor = {name = "GradientProp", fullName = "roblox.apppageplatform.shared.v1beta1.GradientProp"}
u19.GradientProp = u909

typeRegistry.default:register(u19.GradientProp)

local u921 = {}
u921.__index = u921

function u921.new(a1) -- Line: 13241; upvalues: u921 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u921))
end

function u921:encode() -- Line: 13250; upvalues: proto (val)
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

function u921.decode(a1)
    -- Line: 13276
    -- upvalues: u921 (val), proto (val), prop_condition (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u921.new()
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
            v6.kind = {type = "literal", value = u19.GradientProp_GradientData.decode(v4)}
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

function u921:jsonEncode() -- Line: 13329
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

function u921.jsonDecode(a1) -- Line: 13347; upvalues: u921 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u921.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.GradientProp_GradientData.jsonDecode(a1.literal),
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

u921.descriptor = {
    name = "GradientProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.GradientProp_ConditionalOption = u921

typeRegistry.default:register(u19.GradientProp_ConditionalOption)

local u933 = {}
u933.__index = u933

function u933.new(a1) -- Line: 13384; upvalues: u933 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u933
    ))
end

function u933:encode() -- Line: 13392; upvalues: proto (val)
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

function u933.decode(a1) -- Line: 13409; upvalues: u933 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u933.new()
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

            table.insert(v5.options, (u19.GradientProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u933:jsonEncode() -- Line: 13452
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

function u933.jsonDecode(a1) -- Line: 13466; upvalues: u933 (val), u19 (val); types: a1: table
    local v1 = u933.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.GradientProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u933.descriptor = {
    name = "GradientProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.GradientProp_ConditionalOptions = u933

typeRegistry.default:register(u19.GradientProp_ConditionalOptions)

local u945 = {}
u945.__index = u945

function u945.new(a1) -- Line: 13495; upvalues: u945 (val); types: a1: table?
    local v1 = {
        start_color = if a1 == nil then "" else if a1.start_color ~= nil then a1.start_color else "",
    }
    v1.end_color = if a1 == nil then "" else if a1.end_color ~= nil then a1.end_color else ""
    v1.start_opacity = if a1 == nil then
        0
    else
        if a1.start_opacity ~= nil then a1.start_opacity else 0
    v1.end_opacity = if a1 == nil then 0 else if a1.end_opacity ~= nil then a1.end_opacity else 0
    v1.degree = if a1 == nil then 0 else if a1.degree ~= nil then a1.degree else 0
    v1.midpoint_percent = if a1 == nil then
        0
    else
        if a1.midpoint_percent ~= nil then a1.midpoint_percent else 0

    return (setmetatable(v1, u945))
end

function u945:encode() -- Line: 13508; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.start_color ~= nil and self.start_color ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.start_color)
        v3 = v1
        v4 = v2
    end

    if self.end_color ~= nil and self.end_color ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.end_color)
        v3 = v1
        v4 = v2
    end

    if self.start_opacity ~= nil and self.start_opacity ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, self.start_opacity)
        v3 = v1
        v4 = v2
    end

    if self.end_opacity ~= nil and self.end_opacity ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, self.end_opacity)
        v3 = v1
        v4 = v2
    end

    if self.degree ~= nil and self.degree ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.degree)
        v3 = v1
        v4 = v2
    end

    if self.midpoint_percent ~= nil and self.midpoint_percent ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 6, proto.wireTypes.i32)
        v1, v2 = proto.writeFloat(v1, v2, self.midpoint_percent)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u945.decode(a1) -- Line: 13547; upvalues: u945 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u945.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 ~= proto.wireTypes.varint then
            if v2 ~= proto.wireTypes.lengthDelimited then
                if v2 ~= proto.wireTypes.i32 then
                    if v2 ~= proto.wireTypes.i64 then
                        error("Unsupported wire type: " .. v2)
                    else
                        v4, v5 = proto.readFixed64(v8, v7)
                        v7 = v5
                    end
                elseif v1 == 3 then
                    v4, v5 = proto.readFloat(v8, v7)
                    v7 = v5
                    v6.start_opacity = v4
                elseif v1 == 4 then
                    v4, v5 = proto.readFloat(v8, v7)
                    v7 = v5
                    v6.end_opacity = v4
                elseif v1 ~= 6 then
                    v4, v5 = proto.readFixed32(v8, v7)
                    v7 = v5
                else
                    v4, v5 = proto.readFloat(v8, v7)
                    v7 = v5
                    v6.midpoint_percent = v4
                end
            elseif v1 == 1 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.start_color = buffer.tostring(v4)
            elseif v1 ~= 2 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.end_color = buffer.tostring(v4)
            end
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.degree = v4
        end
    end

    return v6
end

function u945:jsonEncode() -- Line: 13615; upvalues: proto (val)
    local v1 = {}

    if self.start_color ~= nil and self.start_color ~= "" then
        v1.startColor = self.start_color
    end

    if self.end_color ~= nil and self.end_color ~= "" then
        v1.endColor = self.end_color
    end

    if self.start_opacity ~= nil and self.start_opacity ~= 0 then
        v1.startOpacity = proto.json.serializeNumber(self.start_opacity)
    end

    if self.end_opacity ~= nil and self.end_opacity ~= 0 then
        v1.endOpacity = proto.json.serializeNumber(self.end_opacity)
    end

    if self.degree ~= nil and self.degree ~= 0 then
        v1.degree = self.degree
    end

    if self.midpoint_percent ~= nil and self.midpoint_percent ~= 0 then
        v1.midpointPercent = proto.json.serializeNumber(self.midpoint_percent)
    end

    return v1
end

function u945.jsonDecode(a1) -- Line: 13645; upvalues: u945 (val), proto (val); types: a1: table
    local v1 = u945.new()

    if a1.start_color ~= nil then
        v1.start_color = a1.start_color
    end

    if a1.startColor ~= nil then
        v1.start_color = a1.startColor
    end

    if a1.end_color ~= nil then
        v1.end_color = a1.end_color
    end

    if a1.endColor ~= nil then
        v1.end_color = a1.endColor
    end

    if a1.start_opacity ~= nil then
        v1.start_opacity = proto.json.deserializeNumber(a1.start_opacity)
    end

    if a1.startOpacity ~= nil then
        v1.start_opacity = proto.json.deserializeNumber(a1.startOpacity)
    end

    if a1.end_opacity ~= nil then
        v1.end_opacity = proto.json.deserializeNumber(a1.end_opacity)
    end

    if a1.endOpacity ~= nil then
        v1.end_opacity = proto.json.deserializeNumber(a1.endOpacity)
    end

    if a1.degree ~= nil then
        v1.degree = a1.degree
    end

    if a1.midpoint_percent ~= nil then
        v1.midpoint_percent = proto.json.deserializeNumber(a1.midpoint_percent)
    end

    if a1.midpointPercent ~= nil then
        v1.midpoint_percent = proto.json.deserializeNumber(a1.midpointPercent)
    end

    return v1
end

u945.descriptor = {name = "GradientProp_GradientData", fullName = "roblox.apppageplatform.shared.v1beta1.GradientData"}
u19.GradientProp_GradientData = u945

typeRegistry.default:register(u19.GradientProp_GradientData)

local u957 = {}
u957.__index = u957

function u957.new(a1) -- Line: 13709; upvalues: u957 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u957
    ))
end

function u957:encode() -- Line: 13715; upvalues: proto (val)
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

function u957.decode(a1) -- Line: 13739; upvalues: u957 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u957.new()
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
            v6.kind = {type = "literal", value = u19.ArrayOfStructProp_ArrayOfStructs.decode(v4)}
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
                value = u19.ArrayOfStructProp_ConditionalOptions.decode(v4),
            }
        end
    end

    return v6
end

function u957:jsonEncode() -- Line: 13793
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

function u957.jsonDecode(a1) -- Line: 13809; upvalues: u957 (val), u19 (val); types: a1: table
    local v1 = u957.new()

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.ArrayOfStructProp_ArrayOfStructs.jsonDecode(a1.literal),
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
            value = u19.ArrayOfStructProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u957.descriptor = {name = "ArrayOfStructProp", fullName = "roblox.apppageplatform.shared.v1beta1.ArrayOfStructProp"}
u19.ArrayOfStructProp = u957

typeRegistry.default:register(u19.ArrayOfStructProp)

local u969 = {}
u969.__index = u969

function u969.new(a1) -- Line: 13849; upvalues: u969 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u969))
end

function u969:encode() -- Line: 13858; upvalues: proto (val)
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

function u969.decode(a1)
    -- Line: 13884
    -- upvalues: u969 (val), proto (val), prop_condition (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u969.new()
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
            v6.kind = {type = "literal", value = u19.ArrayOfStructProp_ArrayOfStructs.decode(v4)}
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

function u969:jsonEncode() -- Line: 13937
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

function u969.jsonDecode(a1) -- Line: 13955; upvalues: u969 (val), prop_condition (val), u19 (val); types: a1: table
    local v1 = u969.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.ArrayOfStructProp_ArrayOfStructs.jsonDecode(a1.literal),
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

u969.descriptor = {
    name = "ArrayOfStructProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.ArrayOfStructProp_ConditionalOption = u969

typeRegistry.default:register(u19.ArrayOfStructProp_ConditionalOption)

local u981 = {}
u981.__index = u981

function u981.new(a1) -- Line: 13995; upvalues: u981 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u981
    ))
end

function u981:encode() -- Line: 14003; upvalues: proto (val)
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

function u981.decode(a1) -- Line: 14020; upvalues: u981 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u981.new()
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

            table.insert(v5.options, (u19.ArrayOfStructProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u981:jsonEncode() -- Line: 14063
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

function u981.jsonDecode(a1) -- Line: 14077; upvalues: u981 (val), u19 (val); types: a1: table
    local v1 = u981.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.ArrayOfStructProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u981.descriptor = {
    name = "ArrayOfStructProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.ArrayOfStructProp_ConditionalOptions = u981

typeRegistry.default:register(u19.ArrayOfStructProp_ConditionalOptions)

local u993 = {}
u993.__index = u993

function u993.new(a1) -- Line: 14108; upvalues: u993 (val); types: a1: table?
    return (setmetatable(
        {
            entry = if a1 == nil then {} else if a1.entry ~= nil then a1.entry else {},
        },
        u993
    ))
end

function u993:encode() -- Line: 14116; upvalues: proto (val)
    local v1 = buffer.create(0)
    local v2 = 0

    if self.entry ~= nil and #self.entry > 0 then
        local v3, v4, v5

        for i, j in self.entry do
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

function u993.decode(a1) -- Line: 14133; upvalues: u993 (val), proto (val), struct (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u993.new()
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

            table.insert(v5.entry, (struct.Struct.decode(v3)))
        end
    end

    return v5
end

function u993:jsonEncode() -- Line: 14176
    local v1 = {}

    if self.entry ~= nil then
        local v2 = #self.entry

        if v2 > 0 then
            v2 = {}

            for i, j in self.entry do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.entry = v2
        end
    end

    return v1
end

function u993.jsonDecode(a1) -- Line: 14190; upvalues: u993 (val), struct (val); types: a1: table
    local v1 = u993.new()

    if a1.entry ~= nil then
        local v2 = {}

        for i, j in a1.entry do
            table.insert(v2, (struct.Struct.jsonDecode(j)))
        end

        v1.entry = v2
    end

    return v1
end

u993.descriptor = {
    name = "ArrayOfStructProp_ArrayOfStructs",
    fullName = "roblox.apppageplatform.shared.v1beta1.ArrayOfStructs",
}
u19.ArrayOfStructProp_ArrayOfStructs = u993

typeRegistry.default:register(u19.ArrayOfStructProp_ArrayOfStructs)

local u1005 = {}
u1005.__index = u1005

function u1005.new(a1) -- Line: 14221; upvalues: u1005 (val); types: a1: table?
    local v1 = {
        item_id = if a1 == nil then "" else if a1.item_id ~= nil then a1.item_id else "",
    }
    v1.has_pending_friend_request = if a1 == nil then
        false
    else
        if a1.has_pending_friend_request ~= nil then a1.has_pending_friend_request else false
    v1.is_seed_user_friend = if a1 == nil then
        false
    else
        if a1.is_seed_user_friend ~= nil then a1.is_seed_user_friend else false

    return (setmetatable(v1, u1005))
end

function u1005:encode() -- Line: 14233; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.item_id ~= nil and self.item_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.item_id)
        v3 = v1
        v4 = v2
    end

    if self.has_pending_friend_request then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.has_pending_friend_request then 0 else 1)
        v3 = v1
        v4 = v2
    end

    if self.is_seed_user_friend then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.is_seed_user_friend then 0 else 1)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u1005.decode(a1) -- Line: 14257; upvalues: u1005 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u1005.new()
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
            elseif v1 ~= 1 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.item_id = buffer.tostring(v4)
            end
        elseif v1 == 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.has_pending_friend_request = v4
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_seed_user_friend = v4
        end
    end

    return v6
end

function u1005:jsonEncode() -- Line: 14310
    local v1 = {}

    if self.item_id ~= nil and self.item_id ~= "" then
        v1.itemId = self.item_id
    end

    if self.has_pending_friend_request then
        v1.hasPendingFriendRequest = self.has_pending_friend_request
    end

    if self.is_seed_user_friend then
        v1.isSeedUserFriend = self.is_seed_user_friend
    end

    return v1
end

function u1005.jsonDecode(a1) -- Line: 14328; upvalues: u1005 (val); types: a1: table
    local v1 = u1005.new()

    if a1.item_id ~= nil then
        v1.item_id = a1.item_id
    end

    if a1.itemId ~= nil then
        v1.item_id = a1.itemId
    end

    if a1.has_pending_friend_request ~= nil then
        v1.has_pending_friend_request = a1.has_pending_friend_request
    end

    if a1.hasPendingFriendRequest ~= nil then
        v1.has_pending_friend_request = a1.hasPendingFriendRequest
    end

    if a1.is_seed_user_friend ~= nil then
        v1.is_seed_user_friend = a1.is_seed_user_friend
    end

    if a1.isSeedUserFriend ~= nil then
        v1.is_seed_user_friend = a1.isSeedUserFriend
    end

    return v1
end

u1005.descriptor = {name = "PymkItemData", fullName = "roblox.apppageplatform.shared.v1beta1.PymkItemData"}
u19.PymkItemData = u1005

typeRegistry.default:register(u19.PymkItemData)

local u1017 = {}
u1017.__index = u1017

function u1017.new(a1) -- Line: 14372; upvalues: u1017 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u1017
    ))
end

function u1017:encode() -- Line: 14378; upvalues: proto (val)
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

function u1017.decode(a1) -- Line: 14402; upvalues: u1017 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u1017.new()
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
            v6.kind = {type = "literal", value = u19.ArrayOfPymkItemDataProp_PymkItems.decode(v4)}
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
                value = u19.ArrayOfPymkItemDataProp_ConditionalOptions.decode(v4),
            }
        end
    end

    return v6
end

function u1017:jsonEncode() -- Line: 14458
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

function u1017.jsonDecode(a1) -- Line: 14474; upvalues: u1017 (val), u19 (val); types: a1: table
    local v1 = u1017.new()

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.ArrayOfPymkItemDataProp_PymkItems.jsonDecode(a1.literal),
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
            value = u19.ArrayOfPymkItemDataProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u1017.descriptor = {
    name = "ArrayOfPymkItemDataProp",
    fullName = "roblox.apppageplatform.shared.v1beta1.ArrayOfPymkItemDataProp",
}
u19.ArrayOfPymkItemDataProp = u1017

typeRegistry.default:register(u19.ArrayOfPymkItemDataProp)

local u1029 = {}
u1029.__index = u1029

function u1029.new(a1) -- Line: 14514; upvalues: u1029 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u1029))
end

function u1029:encode() -- Line: 14523; upvalues: proto (val)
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

function u1029.decode(a1)
    -- Line: 14551
    -- upvalues: u1029 (val), proto (val), prop_condition (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u1029.new()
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
            v6.kind = {type = "literal", value = u19.ArrayOfPymkItemDataProp_PymkItems.decode(v4)}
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

function u1029:jsonEncode() -- Line: 14606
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

function u1029.jsonDecode(a1)
    -- Line: 14626
    -- upvalues: u1029 (val), prop_condition (val), u19 (val)
    -- types: a1: table
    local v1 = u1029.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.ArrayOfPymkItemDataProp_PymkItems.jsonDecode(a1.literal),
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

u1029.descriptor = {
    name = "ArrayOfPymkItemDataProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.ArrayOfPymkItemDataProp_ConditionalOption = u1029

typeRegistry.default:register(u19.ArrayOfPymkItemDataProp_ConditionalOption)

local u1041 = {}
u1041.__index = u1041

function u1041.new(a1) -- Line: 14666; upvalues: u1041 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u1041
    ))
end

function u1041:encode() -- Line: 14674; upvalues: proto (val)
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

function u1041.decode(a1) -- Line: 14693; upvalues: u1041 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u1041.new()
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

            table.insert(v5.options, (u19.ArrayOfPymkItemDataProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u1041:jsonEncode() -- Line: 14738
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

function u1041.jsonDecode(a1) -- Line: 14754; upvalues: u1041 (val), u19 (val); types: a1: table
    local v1 = u1041.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.ArrayOfPymkItemDataProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u1041.descriptor = {
    name = "ArrayOfPymkItemDataProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.ArrayOfPymkItemDataProp_ConditionalOptions = u1041

typeRegistry.default:register(u19.ArrayOfPymkItemDataProp_ConditionalOptions)

local u1053 = {}
u1053.__index = u1053

function u1053.new(a1) -- Line: 14785; upvalues: u1053 (val); types: a1: table?
    return (setmetatable(
        {
            items = if a1 == nil then {} else if a1.items ~= nil then a1.items else {},
        },
        u1053
    ))
end

function u1053:encode() -- Line: 14793; upvalues: proto (val)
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

function u1053.decode(a1) -- Line: 14810; upvalues: u1053 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u1053.new()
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

            table.insert(v5.items, (u19.PymkItemData.decode(v3)))
        end
    end

    return v5
end

function u1053:jsonEncode() -- Line: 14853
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

function u1053.jsonDecode(a1) -- Line: 14867; upvalues: u1053 (val), u19 (val); types: a1: table
    local v1 = u1053.new()

    if a1.items ~= nil then
        local v2 = {}

        for i, j in a1.items do
            table.insert(v2, (u19.PymkItemData.jsonDecode(j)))
        end

        v1.items = v2
    end

    return v1
end

u1053.descriptor = {
    name = "ArrayOfPymkItemDataProp_PymkItems",
    fullName = "roblox.apppageplatform.shared.v1beta1.PymkItems",
}
u19.ArrayOfPymkItemDataProp_PymkItems = u1053

typeRegistry.default:register(u19.ArrayOfPymkItemDataProp_PymkItems)

local u1065 = {}
u1065.__index = u1065

function u1065.new(a1) -- Line: 14898; upvalues: u1065 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u1065
    ))
end

function u1065:encode() -- Line: 14904; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "token" then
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
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 4, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u1065.decode(a1) -- Line: 14930; upvalues: u1065 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u1065.new()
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
            v6.kind = {type = "literal", value = buffer.tostring(v4)}
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {
                type = "conditional",
                value = u19.UiScaledFloatProp_ConditionalOptions.decode(v4),
            }
        elseif v1 ~= 4 then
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

function u1065:jsonEncode() -- Line: 14989
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u1065.jsonDecode(a1) -- Line: 15007; upvalues: u1065 (val), u19 (val); types: a1: table
    local v1 = u1065.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.UiScaledFloatProp_ConditionalOptions.jsonDecode(a1.conditional),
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

u1065.descriptor = {name = "UiScaledFloatProp", fullName = "roblox.apppageplatform.shared.v1beta1.UiScaledFloatProp"}
u19.UiScaledFloatProp = u1065

typeRegistry.default:register(u19.UiScaledFloatProp)

local u1077 = {}
u1077.__index = u1077

function u1077.new(a1) -- Line: 15050; upvalues: u1077 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u1077))
end

function u1077:encode() -- Line: 15059; upvalues: proto (val)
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
        elseif self.kind.type == "token" then
            v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u1077.decode(a1)
    -- Line: 15087
    -- upvalues: u1077 (val), proto (val), prop_condition (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u1077.new()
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
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 ~= 4 then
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

function u1077:jsonEncode() -- Line: 15145
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u1077.jsonDecode(a1) -- Line: 15165; upvalues: u1077 (val), prop_condition (val); types: a1: table
    local v1 = u1077.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u1077.descriptor = {
    name = "UiScaledFloatProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.UiScaledFloatProp_ConditionalOption = u1077

typeRegistry.default:register(u19.UiScaledFloatProp_ConditionalOption)

local u1089 = {}
u1089.__index = u1089

function u1089.new(a1) -- Line: 15208; upvalues: u1089 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u1089
    ))
end

function u1089:encode() -- Line: 15216; upvalues: proto (val)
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

function u1089.decode(a1) -- Line: 15233; upvalues: u1089 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u1089.new()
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

            table.insert(v5.options, (u19.UiScaledFloatProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u1089:jsonEncode() -- Line: 15276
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

function u1089.jsonDecode(a1) -- Line: 15290; upvalues: u1089 (val), u19 (val); types: a1: table
    local v1 = u1089.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.UiScaledFloatProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u1089.descriptor = {
    name = "UiScaledFloatProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.UiScaledFloatProp_ConditionalOptions = u1089

typeRegistry.default:register(u19.UiScaledFloatProp_ConditionalOptions)

local u1101 = {}
u1101.__index = u1101

function u1101.new(a1) -- Line: 15321; upvalues: u1101 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u1101
    ))
end

function u1101:encode() -- Line: 15327; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "token" then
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
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 4, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u1101.decode(a1) -- Line: 15353; upvalues: u1101 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u1101.new()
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
            v6.kind = {type = "literal", value = buffer.tostring(v4)}
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {
                type = "conditional",
                value = u19.UiScaledUDimProp_ConditionalOptions.decode(v4),
            }
        elseif v1 ~= 4 then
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

function u1101:jsonEncode() -- Line: 15412
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u1101.jsonDecode(a1) -- Line: 15430; upvalues: u1101 (val), u19 (val); types: a1: table
    local v1 = u1101.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.UiScaledUDimProp_ConditionalOptions.jsonDecode(a1.conditional),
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

u1101.descriptor = {name = "UiScaledUDimProp", fullName = "roblox.apppageplatform.shared.v1beta1.UiScaledUDimProp"}
u19.UiScaledUDimProp = u1101

typeRegistry.default:register(u19.UiScaledUDimProp)

local u1113 = {}
u1113.__index = u1113

function u1113.new(a1) -- Line: 15473; upvalues: u1113 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u1113))
end

function u1113:encode() -- Line: 15482; upvalues: proto (val)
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
        elseif self.kind.type == "token" then
            v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u1113.decode(a1)
    -- Line: 15510
    -- upvalues: u1113 (val), proto (val), prop_condition (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u1113.new()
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
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 ~= 4 then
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

function u1113:jsonEncode() -- Line: 15568
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u1113.jsonDecode(a1) -- Line: 15588; upvalues: u1113 (val), prop_condition (val); types: a1: table
    local v1 = u1113.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u1113.descriptor = {
    name = "UiScaledUDimProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.UiScaledUDimProp_ConditionalOption = u1113

typeRegistry.default:register(u19.UiScaledUDimProp_ConditionalOption)

local u1125 = {}
u1125.__index = u1125

function u1125.new(a1) -- Line: 15631; upvalues: u1125 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u1125
    ))
end

function u1125:encode() -- Line: 15639; upvalues: proto (val)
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

function u1125.decode(a1) -- Line: 15656; upvalues: u1125 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u1125.new()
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

            table.insert(v5.options, (u19.UiScaledUDimProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u1125:jsonEncode() -- Line: 15699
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

function u1125.jsonDecode(a1) -- Line: 15713; upvalues: u1125 (val), u19 (val); types: a1: table
    local v1 = u1125.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.UiScaledUDimProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u1125.descriptor = {
    name = "UiScaledUDimProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.UiScaledUDimProp_ConditionalOptions = u1125

typeRegistry.default:register(u19.UiScaledUDimProp_ConditionalOptions)

local u1137 = {}
u1137.__index = u1137

function u1137.new(a1) -- Line: 15744; upvalues: u1137 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u1137
    ))
end

function u1137:encode() -- Line: 15750; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "token" then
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
        elseif self.kind.type == "binding_path" then
            v1, v4 = proto.writeTag(v2, v3, 4, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u1137.decode(a1) -- Line: 15776; upvalues: u1137 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u1137.new()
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
            v6.kind = {type = "literal", value = buffer.tostring(v4)}
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {
                type = "conditional",
                value = u19.UiScaledUDim2Prop_ConditionalOptions.decode(v4),
            }
        elseif v1 ~= 4 then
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

function u1137:jsonEncode() -- Line: 15835
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u1137.jsonDecode(a1) -- Line: 15853; upvalues: u1137 (val), u19 (val); types: a1: table
    local v1 = u1137.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.conditional ~= nil then
        v1.kind = {
            type = "conditional",
            value = u19.UiScaledUDim2Prop_ConditionalOptions.jsonDecode(a1.conditional),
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

u1137.descriptor = {name = "UiScaledUDim2Prop", fullName = "roblox.apppageplatform.shared.v1beta1.UiScaledUDim2Prop"}
u19.UiScaledUDim2Prop = u1137

typeRegistry.default:register(u19.UiScaledUDim2Prop)

local u1149 = {}
u1149.__index = u1149

function u1149.new(a1) -- Line: 15896; upvalues: u1149 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u1149))
end

function u1149:encode() -- Line: 15905; upvalues: proto (val)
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
        elseif self.kind.type == "token" then
            v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "binding_path" then
            v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u1149.decode(a1)
    -- Line: 15933
    -- upvalues: u1149 (val), proto (val), prop_condition (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u1149.new()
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
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "token", value = buffer.tostring(v4)}
        elseif v1 ~= 4 then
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

function u1149:jsonEncode() -- Line: 15991
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "token" then
            v1.token = self.kind.value
            return v1
        end

        if self.kind.type == "binding_path" then
            v1.bindingPath = self.kind.value
        end
    end

    return v1
end

function u1149.jsonDecode(a1) -- Line: 16011; upvalues: u1149 (val), prop_condition (val); types: a1: table
    local v1 = u1149.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.token ~= nil then
        v1.kind = {type = "token", value = a1.token}
    end

    if a1.binding_path ~= nil then
        v1.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v1.kind = {type = "binding_path", value = a1.bindingPath}
    end

    return v1
end

u1149.descriptor = {
    name = "UiScaledUDim2Prop_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.UiScaledUDim2Prop_ConditionalOption = u1149

typeRegistry.default:register(u19.UiScaledUDim2Prop_ConditionalOption)

local u1161 = {}
u1161.__index = u1161

function u1161.new(a1) -- Line: 16054; upvalues: u1161 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u1161
    ))
end

function u1161:encode() -- Line: 16062; upvalues: proto (val)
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

function u1161.decode(a1) -- Line: 16079; upvalues: u1161 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u1161.new()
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

            table.insert(v5.options, (u19.UiScaledUDim2Prop_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u1161:jsonEncode() -- Line: 16122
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

function u1161.jsonDecode(a1) -- Line: 16136; upvalues: u1161 (val), u19 (val); types: a1: table
    local v1 = u1161.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.UiScaledUDim2Prop_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u1161.descriptor = {
    name = "UiScaledUDim2Prop_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.UiScaledUDim2Prop_ConditionalOptions = u1161

typeRegistry.default:register(u19.UiScaledUDim2Prop_ConditionalOptions)

local u1173 = {}
u1173.__index = u1173

function u1173.new(a1) -- Line: 16167; upvalues: u1173 (val); types: a1: table?
    local v1 = {
        user_id = if a1 == nil then nil else if a1.user_id ~= nil then a1.user_id else nil,
    }
    v1.user_presence = if a1 == nil then
        nil
    else
        if a1.user_presence ~= nil then a1.user_presence else nil

    return (setmetatable(v1, u1173))
end

function u1173:encode() -- Line: 16174; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.user_id ~= nil then
        v1 = self.user_id:encode()
        v2, v3 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.user_presence ~= nil then
        v1 = self.user_presence:encode()
        v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u1173.decode(a1) -- Line: 16195; upvalues: u1173 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u1173.new()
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
            v6.user_id = u19.Int64Prop.decode(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.user_presence = u19.StringProp.decode(v4)
        end
    end

    return v6
end

function u1173:jsonEncode() -- Line: 16243
    local v1 = {}

    if self.user_id ~= nil then
        v1.userId = self.user_id:jsonEncode()
    end

    if self.user_presence ~= nil then
        v1.userPresence = self.user_presence:jsonEncode()
    end

    return v1
end

function u1173.jsonDecode(a1) -- Line: 16257; upvalues: u1173 (val), u19 (val); types: a1: table
    local v1 = u1173.new()

    if a1.user_id ~= nil then
        v1.user_id = u19.Int64Prop.jsonDecode(a1.user_id)
    end

    if a1.userId ~= nil then
        v1.user_id = u19.Int64Prop.jsonDecode(a1.userId)
    end

    if a1.user_presence ~= nil then
        v1.user_presence = u19.StringProp.jsonDecode(a1.user_presence)
    end

    if a1.userPresence ~= nil then
        v1.user_presence = u19.StringProp.jsonDecode(a1.userPresence)
    end

    return v1
end

u1173.descriptor = {name = "AvatarConfigProp", fullName = "roblox.apppageplatform.shared.v1beta1.AvatarConfigProp"}
u19.AvatarConfigProp = u1173

typeRegistry.default:register(u19.AvatarConfigProp)

local u1185 = {}
u1185.__index = u1185

function u1185.new(a1) -- Line: 16293; upvalues: u1185 (val); types: a1: table?
    return (setmetatable(
        {
            oneof_prop = if a1 == nil then nil else if a1.oneof_prop ~= nil then a1.oneof_prop else nil,
        },
        u1185
    ))
end

function u1185:encode() -- Line: 16299; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.oneof_prop ~= nil then
        local v4, v5

        if self.oneof_prop.type == "user_id" then
            v1 = self.oneof_prop.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.oneof_prop.type == "avatar_config" then
            v1 = self.oneof_prop.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u1185.decode(a1) -- Line: 16320; upvalues: u1185 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u1185.new()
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
            v6.oneof_prop = {type = "user_id", value = u19.Int64Prop.decode(v4)}
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {type = "avatar_config", value = u19.AvatarConfigProp.decode(v4)}
        end
    end

    return v6
end

function u1185:jsonEncode() -- Line: 16368
    local v1 = {}

    if self.oneof_prop ~= nil then
        if self.oneof_prop.type == "user_id" then
            v1.userId = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "avatar_config" then
            v1.avatarConfig = self.oneof_prop.value:jsonEncode()
        end
    end

    return v1
end

function u1185.jsonDecode(a1) -- Line: 16382; upvalues: u1185 (val), u19 (val); types: a1: table
    local v1 = u1185.new()

    if a1.user_id ~= nil then
        v1.oneof_prop = {type = "user_id", value = u19.Int64Prop.jsonDecode(a1.user_id)}
    end

    if a1.userId ~= nil then
        v1.oneof_prop = {type = "user_id", value = u19.Int64Prop.jsonDecode(a1.userId)}
    end

    if a1.avatar_config ~= nil then
        v1.oneof_prop = {
            type = "avatar_config",
            value = u19.AvatarConfigProp.jsonDecode(a1.avatar_config),
        }
    end

    if a1.avatarConfig ~= nil then
        v1.oneof_prop = {
            type = "avatar_config",
            value = u19.AvatarConfigProp.jsonDecode(a1.avatarConfig),
        }
    end

    return v1
end

u1185.descriptor = {name = "AvatarProp", fullName = "roblox.apppageplatform.shared.v1beta1.AvatarProp"}
u19.AvatarProp = u1185

typeRegistry.default:register(u19.AvatarProp)

local u1197 = {}
u1197.__index = u1197

function u1197.new(a1) -- Line: 16420; upvalues: u1197 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u1197
    ))
end

function u1197:encode() -- Line: 16426; upvalues: proto (val)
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

function u1197.decode(a1) -- Line: 16454; upvalues: u1197 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u1197.new()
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
            v6.kind = {type = "literal", value = u19.ArrayOfAvatarProp_ArrayOfAvatars.decode(v4)}
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {
                type = "conditional",
                value = u19.ArrayOfAvatarProp_ConditionalOptions.decode(v4),
            }
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "array_map", value = u19.ArrayOfAvatarProp_ArrayMap.decode(v4)}
        end
    end

    return v6
end

function u1197:jsonEncode() -- Line: 16513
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

function u1197.jsonDecode(a1) -- Line: 16531; upvalues: u1197 (val), u19 (val); types: a1: table
    local v1 = u1197.new()

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.ArrayOfAvatarProp_ArrayOfAvatars.jsonDecode(a1.literal),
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
            value = u19.ArrayOfAvatarProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    if a1.array_map ~= nil then
        v1.kind = {
            type = "array_map",
            value = u19.ArrayOfAvatarProp_ArrayMap.jsonDecode(a1.array_map),
        }
    end

    if a1.arrayMap ~= nil then
        v1.kind = {
            type = "array_map",
            value = u19.ArrayOfAvatarProp_ArrayMap.jsonDecode(a1.arrayMap),
        }
    end

    return v1
end

u1197.descriptor = {name = "ArrayOfAvatarProp", fullName = "roblox.apppageplatform.shared.v1beta1.ArrayOfAvatarProp"}
u19.ArrayOfAvatarProp = u1197

typeRegistry.default:register(u19.ArrayOfAvatarProp)

local u1209 = {}
u1209.__index = u1209

function u1209.new(a1) -- Line: 16579; upvalues: u1209 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u1209))
end

function u1209:encode() -- Line: 16588; upvalues: proto (val)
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

function u1209.decode(a1)
    -- Line: 16614
    -- upvalues: u1209 (val), proto (val), prop_condition (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u1209.new()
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
            v6.kind = {type = "literal", value = u19.ArrayOfAvatarProp_ArrayOfAvatars.decode(v4)}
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

function u1209:jsonEncode() -- Line: 16667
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

function u1209.jsonDecode(a1)
    -- Line: 16685
    -- upvalues: u1209 (val), prop_condition (val), u19 (val)
    -- types: a1: table
    local v1 = u1209.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.ArrayOfAvatarProp_ArrayOfAvatars.jsonDecode(a1.literal),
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

u1209.descriptor = {
    name = "ArrayOfAvatarProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.ArrayOfAvatarProp_ConditionalOption = u1209

typeRegistry.default:register(u19.ArrayOfAvatarProp_ConditionalOption)

local u1221 = {}
u1221.__index = u1221

function u1221.new(a1) -- Line: 16725; upvalues: u1221 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u1221
    ))
end

function u1221:encode() -- Line: 16733; upvalues: proto (val)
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

function u1221.decode(a1) -- Line: 16750; upvalues: u1221 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u1221.new()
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

            table.insert(v5.options, (u19.ArrayOfAvatarProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u1221:jsonEncode() -- Line: 16793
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

function u1221.jsonDecode(a1) -- Line: 16807; upvalues: u1221 (val), u19 (val); types: a1: table
    local v1 = u1221.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.ArrayOfAvatarProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u1221.descriptor = {
    name = "ArrayOfAvatarProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.ArrayOfAvatarProp_ConditionalOptions = u1221

typeRegistry.default:register(u19.ArrayOfAvatarProp_ConditionalOptions)

local u1233 = {}
u1233.__index = u1233

function u1233.new(a1) -- Line: 16838; upvalues: u1233 (val); types: a1: table?
    return (setmetatable(
        {
            array = if a1 == nil then {} else if a1.array ~= nil then a1.array else {},
        },
        u1233
    ))
end

function u1233:encode() -- Line: 16846; upvalues: proto (val)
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

function u1233.decode(a1) -- Line: 16863; upvalues: u1233 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u1233.new()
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

            table.insert(v5.array, (u19.AvatarProp.decode(v3)))
        end
    end

    return v5
end

function u1233:jsonEncode() -- Line: 16906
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

function u1233.jsonDecode(a1) -- Line: 16920; upvalues: u1233 (val), u19 (val); types: a1: table
    local v1 = u1233.new()

    if a1.array ~= nil then
        local v2 = {}

        for i, j in a1.array do
            table.insert(v2, (u19.AvatarProp.jsonDecode(j)))
        end

        v1.array = v2
    end

    return v1
end

u1233.descriptor = {
    name = "ArrayOfAvatarProp_ArrayOfAvatars",
    fullName = "roblox.apppageplatform.shared.v1beta1.ArrayOfAvatars",
}
u19.ArrayOfAvatarProp_ArrayOfAvatars = u1233

typeRegistry.default:register(u19.ArrayOfAvatarProp_ArrayOfAvatars)

local u1245 = {}
u1245.__index = u1245

function u1245.new(a1) -- Line: 16951; upvalues: u1245 (val); types: a1: table?
    local v1 = {kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil}
    v1.item_hydration_specs = if a1 == nil then
        {}
    else
        if a1.item_hydration_specs ~= nil then a1.item_hydration_specs else {}
    v1.field_map = if a1 == nil then nil else if a1.field_map ~= nil then a1.field_map else nil

    return (setmetatable(v1, u1245))
end

function u1245:encode() -- Line: 16963; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.kind ~= nil and self.kind.type == "binding_path" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.kind.value)
        v3 = v1
        v4 = v2
    end

    if self.item_hydration_specs ~= nil and #self.item_hydration_specs > 0 then
        local v5, v6, v7

        for i, j in self.item_hydration_specs do
            v6 = j:encode()
            v7, v5 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
            v7, v5 = proto.writeBuffer(v7, v5, v6, buffer.len(v6))
            v3 = v7
            v4 = v5
        end
    end

    if self.field_map ~= nil then
        local v8
        v1 = self.field_map:encode()
        v2, v8 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v2, v8 = proto.writeBuffer(v2, v8, v1, buffer.len(v1))
        v3 = v2
        v4 = v8
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u1245.decode(a1)
    -- Line: 16993
    -- upvalues: u1245 (val), proto (val), hydration_data_spec (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u1245.new()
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
            v6.field_map = u19.AvatarConfigProp.decode(v4)
        end
    end

    return v6
end

function u1245:jsonEncode() -- Line: 17049
    local v1 = {}

    if self.kind ~= nil and self.kind.type == "binding_path" then
        v1.bindingPath = self.kind.value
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

function u1245.jsonDecode(a1)
    -- Line: 17073
    -- upvalues: u1245 (val), hydration_data_spec (val), u19 (val)
    -- types: a1: table
    local v1
    local v2 = u1245.new()

    if a1.binding_path ~= nil then
        v2.kind = {type = "binding_path", value = a1.binding_path}
    end

    if a1.bindingPath ~= nil then
        v2.kind = {type = "binding_path", value = a1.bindingPath}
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
        v2.field_map = u19.AvatarConfigProp.jsonDecode(a1.field_map)
    end

    if a1.fieldMap ~= nil then
        v2.field_map = u19.AvatarConfigProp.jsonDecode(a1.fieldMap)
    end

    return v2
end

u1245.descriptor = {name = "ArrayOfAvatarProp_ArrayMap", fullName = "roblox.apppageplatform.shared.v1beta1.ArrayMap"}
u19.ArrayOfAvatarProp_ArrayMap = u1245

typeRegistry.default:register(u19.ArrayOfAvatarProp_ArrayMap)

local u1257 = {}
u1257.__index = u1257

function u1257.new(a1) -- Line: 17133; upvalues: u1257 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u1257
    ))
end

function u1257:encode() -- Line: 17139; upvalues: proto (val), u19 (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "literal" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, u19.ScaleBasis.toNumber(self.kind.value))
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

function u1257.decode(a1) -- Line: 17162; upvalues: u1257 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u1257.new()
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
                    value = u19.ScaleBasisProp_ConditionalOptions.decode(v4),
                }
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "literal", value = u19.ScaleBasis.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u1257:jsonEncode() -- Line: 17219; upvalues: u19 (val)
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.ScaleBasis.toNumber(self.kind.value)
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

function u1257.jsonDecode(a1) -- Line: 17237; upvalues: u1257 (val), u19 (val); types: a1: table
    local v1 = u1257.new()

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.ScaleBasis.fromName(a1.literal) or a1.literal
        else
            u19.ScaleBasis.fromNumber(a1.literal) or a1.literal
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
            value = u19.ScaleBasisProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u1257.descriptor = {name = "ScaleBasisProp", fullName = "roblox.apppageplatform.shared.v1beta1.ScaleBasisProp"}
u19.ScaleBasisProp = u1257

typeRegistry.default:register(u19.ScaleBasisProp)

local u1269 = {}
u1269.__index = u1269

function u1269.new(a1) -- Line: 17281; upvalues: u1269 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u1269))
end

function u1269:encode() -- Line: 17290; upvalues: proto (val), u19 (val)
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
            v1, v2 = proto.writeVarInt(v1, v2, u19.ScaleBasis.toNumber(self.kind.value))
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

function u1269.decode(a1)
    -- Line: 17315
    -- upvalues: u1269 (val), proto (val), u19 (val), prop_condition (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u1269.new()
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
            v6.kind = {type = "literal", value = u19.ScaleBasis.fromNumber(v3) or v3}
        end
    end

    return v6
end

function u1269:jsonEncode() -- Line: 17371; upvalues: u19 (val)
    local v1 = {}

    if self.condition ~= nil then
        v1.condition = self.condition:jsonEncode()
    end

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            local value_2 = if typeof(self.kind.value) ~= "number" then
                u19.ScaleBasis.toNumber(self.kind.value)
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

function u1269.jsonDecode(a1)
    -- Line: 17391
    -- upvalues: u1269 (val), prop_condition (val), u19 (val)
    -- types: a1: table
    local v1 = u1269.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        local v2 = {type = "literal"}
        local literal_2 = if typeof(a1.literal) ~= "number" then
            u19.ScaleBasis.fromName(a1.literal) or a1.literal
        else
            u19.ScaleBasis.fromNumber(a1.literal) or a1.literal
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

u1269.descriptor = {
    name = "ScaleBasisProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.ScaleBasisProp_ConditionalOption = u1269

typeRegistry.default:register(u19.ScaleBasisProp_ConditionalOption)

local u1281 = {}
u1281.__index = u1281

function u1281.new(a1) -- Line: 17435; upvalues: u1281 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u1281
    ))
end

function u1281:encode() -- Line: 17443; upvalues: proto (val)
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

function u1281.decode(a1) -- Line: 17460; upvalues: u1281 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u1281.new()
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

            table.insert(v5.options, (u19.ScaleBasisProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u1281:jsonEncode() -- Line: 17503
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

function u1281.jsonDecode(a1) -- Line: 17517; upvalues: u1281 (val), u19 (val); types: a1: table
    local v1 = u1281.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.ScaleBasisProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u1281.descriptor = {
    name = "ScaleBasisProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.ScaleBasisProp_ConditionalOptions = u1281

typeRegistry.default:register(u19.ScaleBasisProp_ConditionalOptions)

local u1293 = {}
u1293.__index = u1293

function u1293.new(a1) -- Line: 17548; upvalues: u1293 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u1293
    ))
end

function u1293:encode() -- Line: 17554; upvalues: proto (val)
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

function u1293.decode(a1) -- Line: 17578; upvalues: u1293 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u1293.new()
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
            v6.kind = {type = "literal", value = u19.StringArrayProp_LiteralValue.decode(v4)}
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
                value = u19.StringArrayProp_ConditionalOptions.decode(v4),
            }
        end
    end

    return v6
end

function u1293:jsonEncode() -- Line: 17632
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

function u1293.jsonDecode(a1) -- Line: 17648; upvalues: u1293 (val), u19 (val); types: a1: table
    local v1 = u1293.new()

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.StringArrayProp_LiteralValue.jsonDecode(a1.literal),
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
            value = u19.StringArrayProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u1293.descriptor = {name = "StringArrayProp", fullName = "roblox.apppageplatform.shared.v1beta1.StringArrayProp"}
u19.StringArrayProp = u1293

typeRegistry.default:register(u19.StringArrayProp)

local u1305 = {}
u1305.__index = u1305

function u1305.new(a1) -- Line: 17687; upvalues: u1305 (val); types: a1: table?
    return (setmetatable(
        {
            items = if a1 == nil then {} else if a1.items ~= nil then a1.items else {},
        },
        u1305
    ))
end

function u1305:encode() -- Line: 17695; upvalues: proto (val)
    local v1 = buffer.create(0)
    local v2 = 0

    if self.items ~= nil and #self.items > 0 then
        local v3, v4

        for i, j in self.items do
            v3, v4 = proto.writeTag(v1, v2, 1, proto.wireTypes.lengthDelimited)
            v3, v4 = proto.writeString(v3, v4, j)
            v1 = v3
            v2 = v4
        end
    end

    local v5 = buffer.create(v2)
    buffer.copy(v5, 0, v1, 0, v2)

    return v5
end

function u1305.decode(a1) -- Line: 17711; upvalues: u1305 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u1305.new()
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

            table.insert(v5.items, (buffer.tostring(v3)))
        end
    end

    return v5
end

function u1305:jsonEncode() -- Line: 17754
    local v1 = {}

    if self.items ~= nil then
        local v2 = #self.items

        if v2 > 0 then
            v2 = {}

            for i, j in self.items do
                table.insert(v2, j)
            end

            v1.items = v2
        end
    end

    return v1
end

function u1305.jsonDecode(a1) -- Line: 17768; upvalues: u1305 (val); types: a1: table
    local v1 = u1305.new()

    if a1.items ~= nil then
        local v2 = {}

        for i, j in a1.items do
            table.insert(v2, j)
        end

        v1.items = v2
    end

    return v1
end

u1305.descriptor = {name = "StringArrayProp_LiteralValue", fullName = "roblox.apppageplatform.shared.v1beta1.LiteralValue"}
u19.StringArrayProp_LiteralValue = u1305

typeRegistry.default:register(u19.StringArrayProp_LiteralValue)

local u1317 = {}
u1317.__index = u1317

function u1317.new(a1) -- Line: 17797; upvalues: u1317 (val); types: a1: table?
    local v1 = {
        condition = if a1 == nil then nil else if a1.condition ~= nil then a1.condition else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u1317))
end

function u1317:encode() -- Line: 17806; upvalues: proto (val)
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
        elseif self.kind.type == "conditional" then
            v1 = self.kind.value:encode()
            v2, v3 = proto.writeTag(v4, v5, 4, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
        end
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u1317.decode(a1)
    -- Line: 17836
    -- upvalues: u1317 (val), proto (val), prop_condition (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u1317.new()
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
            v6.kind = {type = "literal", value = u19.StringArrayProp_LiteralValue.decode(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "binding_path", value = buffer.tostring(v4)}
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {
                type = "conditional",
                value = u19.StringArrayProp_ConditionalOptions.decode(v4),
            }
        end
    end

    return v6
end

function u1317:jsonEncode() -- Line: 17895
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
            return v1
        end

        if self.kind.type == "conditional" then
            v1.conditional = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u1317.jsonDecode(a1)
    -- Line: 17915
    -- upvalues: u1317 (val), prop_condition (val), u19 (val)
    -- types: a1: table
    local v1 = u1317.new()

    if a1.condition ~= nil then
        v1.condition = prop_condition.PropCondition.jsonDecode(a1.condition)
    end

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.StringArrayProp_LiteralValue.jsonDecode(a1.literal),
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
            value = u19.StringArrayProp_ConditionalOptions.jsonDecode(a1.conditional),
        }
    end

    return v1
end

u1317.descriptor = {
    name = "StringArrayProp_ConditionalOption",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOption",
}
u19.StringArrayProp_ConditionalOption = u1317

typeRegistry.default:register(u19.StringArrayProp_ConditionalOption)

local u1329 = {}
u1329.__index = u1329

function u1329.new(a1) -- Line: 17961; upvalues: u1329 (val); types: a1: table?
    return (setmetatable(
        {
            options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {},
        },
        u1329
    ))
end

function u1329:encode() -- Line: 17969; upvalues: proto (val)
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

function u1329.decode(a1) -- Line: 17986; upvalues: u1329 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u1329.new()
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

            table.insert(v5.options, (u19.StringArrayProp_ConditionalOption.decode(v3)))
        end
    end

    return v5
end

function u1329:jsonEncode() -- Line: 18029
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

function u1329.jsonDecode(a1) -- Line: 18043; upvalues: u1329 (val), u19 (val); types: a1: table
    local v1 = u1329.new()

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.StringArrayProp_ConditionalOption.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u1329.descriptor = {
    name = "StringArrayProp_ConditionalOptions",
    fullName = "roblox.apppageplatform.shared.v1beta1.ConditionalOptions",
}
u19.StringArrayProp_ConditionalOptions = u1329

typeRegistry.default:register(u19.StringArrayProp_ConditionalOptions)

u19.ScaleBasis = {
    fromNumber = function(a1) -- Line: 18071; types: a1: number
        if a1 == 0 then
            return "SCALE_BASIS_INVALID"
        end

        if a1 == 1 then
            return "SCALE_BASIS_PARENT"
        end

        if a1 == 2 then
            return "SCALE_BASIS_VIEWPORT"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 18083
        if a1 == "SCALE_BASIS_INVALID" then
            return 0
        end

        if a1 == "SCALE_BASIS_PARENT" then
            return 1
        end

        if a1 == "SCALE_BASIS_VIEWPORT" then
            return 2
        end

        return a1
    end,
    fromName = function(a1) -- Line: 18095; types: a1: string
        if a1 == "SCALE_BASIS_INVALID" then
            return "SCALE_BASIS_INVALID"
        end

        if a1 == "SCALE_BASIS_PARENT" then
            return "SCALE_BASIS_PARENT"
        end

        if a1 == "SCALE_BASIS_VIEWPORT" then
            return "SCALE_BASIS_VIEWPORT"
        end

        return nil
    end,
}

return {
    TranslationRef = u19.TranslationRef,
    StringFormat = u19.StringFormat,
    StringFormat_FormatArg = u19.StringFormat_FormatArg,
    StringFormat_FormatArg_Formatter = u19.StringFormat_FormatArg_Formatter,
    StringFormat_FormatArg_Formatter_DateConfig = u19.StringFormat_FormatArg_Formatter_DateConfig,
    StringFormat_FormatArg_Formatter_Type = u19.StringFormat_FormatArg_Formatter_Type,
    StringProp = u19.StringProp,
    StringProp_ConditionalOption = u19.StringProp_ConditionalOption,
    StringProp_ConditionalOptions = u19.StringProp_ConditionalOptions,
    FloatProp = u19.FloatProp,
    FloatProp_ConditionalOption = u19.FloatProp_ConditionalOption,
    FloatProp_ConditionalOptions = u19.FloatProp_ConditionalOptions,
    ArrayOfFloatProp = u19.ArrayOfFloatProp,
    ArrayOfFloatProp_ConditionalOption = u19.ArrayOfFloatProp_ConditionalOption,
    ArrayOfFloatProp_ConditionalOptions = u19.ArrayOfFloatProp_ConditionalOptions,
    ArrayOfFloatProp_ArrayOfFloats = u19.ArrayOfFloatProp_ArrayOfFloats,
    DoubleProp = u19.DoubleProp,
    DoubleProp_ConditionalOption = u19.DoubleProp_ConditionalOption,
    DoubleProp_ConditionalOptions = u19.DoubleProp_ConditionalOptions,
    Int32Prop = u19.Int32Prop,
    Int32Prop_ConditionalOption = u19.Int32Prop_ConditionalOption,
    Int32Prop_ConditionalOptions = u19.Int32Prop_ConditionalOptions,
    Int64Prop = u19.Int64Prop,
    Int64Prop_ConditionalOption = u19.Int64Prop_ConditionalOption,
    Int64Prop_ConditionalOptions = u19.Int64Prop_ConditionalOptions,
    BoolProp = u19.BoolProp,
    BoolProp_ConditionalOption = u19.BoolProp_ConditionalOption,
    BoolProp_ConditionalOptions = u19.BoolProp_ConditionalOptions,
    StructProp = u19.StructProp,
    StructProp_ConditionalOption = u19.StructProp_ConditionalOption,
    StructProp_ConditionalOptions = u19.StructProp_ConditionalOptions,
    ImageStringProp = u19.ImageStringProp,
    ImageStringProp_ConditionalOption = u19.ImageStringProp_ConditionalOption,
    ImageStringProp_ConditionalOptions = u19.ImageStringProp_ConditionalOptions,
    ImageSetProp = u19.ImageSetProp,
    ImageSetProp_ConditionalOption = u19.ImageSetProp_ConditionalOption,
    ImageSetProp_ConditionalOptions = u19.ImageSetProp_ConditionalOptions,
    ColorProp = u19.ColorProp,
    ColorProp_ConditionalOption = u19.ColorProp_ConditionalOption,
    ColorProp_ConditionalOptions = u19.ColorProp_ConditionalOptions,
    TypographyProp = u19.TypographyProp,
    TypographyProp_ConditionalOption = u19.TypographyProp_ConditionalOption,
    TypographyProp_ConditionalOptions = u19.TypographyProp_ConditionalOptions,
    TypographyFontProp = u19.TypographyFontProp,
    TypographyFontProp_ConditionalOption = u19.TypographyFontProp_ConditionalOption,
    TypographyFontProp_ConditionalOptions = u19.TypographyFontProp_ConditionalOptions,
    ColorStyleProp = u19.ColorStyleProp,
    ColorStyleProp_ConditionalOption = u19.ColorStyleProp_ConditionalOption,
    ColorStyleProp_ConditionalOptions = u19.ColorStyleProp_ConditionalOptions,
    FillBehaviorProp = u19.FillBehaviorProp,
    FillBehaviorProp_ConditionalOption = u19.FillBehaviorProp_ConditionalOption,
    FillBehaviorProp_ConditionalOptions = u19.FillBehaviorProp_ConditionalOptions,
    InputSizeProp = u19.InputSizeProp,
    InputSizeProp_ConditionalOption = u19.InputSizeProp_ConditionalOption,
    InputSizeProp_ConditionalOptions = u19.InputSizeProp_ConditionalOptions,
    UDimProp = u19.UDimProp,
    UDimProp_ConditionalOption = u19.UDimProp_ConditionalOption,
    UDimProp_ConditionalOptions = u19.UDimProp_ConditionalOptions,
    UDim2Prop = u19.UDim2Prop,
    UDim2Prop_ConditionalOption = u19.UDim2Prop_ConditionalOption,
    UDim2Prop_ConditionalOptions = u19.UDim2Prop_ConditionalOptions,
    Vector2Prop = u19.Vector2Prop,
    Vector2Prop_ConditionalOption = u19.Vector2Prop_ConditionalOption,
    Vector2Prop_ConditionalOptions = u19.Vector2Prop_ConditionalOptions,
    IconProp = u19.IconProp,
    IconProp_ConditionalOption = u19.IconProp_ConditionalOption,
    IconProp_ConditionalOptions = u19.IconProp_ConditionalOptions,
    FoundationIconConfigProp = u19.FoundationIconConfigProp,
    FoundationIconConfigProp_ConditionalOption = u19.FoundationIconConfigProp_ConditionalOption,
    FoundationIconConfigProp_ConditionalOptions = u19.FoundationIconConfigProp_ConditionalOptions,
    FoundationIconConfigProp_FoundationIconConfig = u19.FoundationIconConfigProp_FoundationIconConfig,
    IconSizeProp = u19.IconSizeProp,
    GradientProp = u19.GradientProp,
    GradientProp_ConditionalOption = u19.GradientProp_ConditionalOption,
    GradientProp_ConditionalOptions = u19.GradientProp_ConditionalOptions,
    GradientProp_GradientData = u19.GradientProp_GradientData,
    ArrayOfStructProp = u19.ArrayOfStructProp,
    ArrayOfStructProp_ConditionalOption = u19.ArrayOfStructProp_ConditionalOption,
    ArrayOfStructProp_ConditionalOptions = u19.ArrayOfStructProp_ConditionalOptions,
    ArrayOfStructProp_ArrayOfStructs = u19.ArrayOfStructProp_ArrayOfStructs,
    PymkItemData = u19.PymkItemData,
    ArrayOfPymkItemDataProp = u19.ArrayOfPymkItemDataProp,
    ArrayOfPymkItemDataProp_ConditionalOption = u19.ArrayOfPymkItemDataProp_ConditionalOption,
    ArrayOfPymkItemDataProp_ConditionalOptions = u19.ArrayOfPymkItemDataProp_ConditionalOptions,
    ArrayOfPymkItemDataProp_PymkItems = u19.ArrayOfPymkItemDataProp_PymkItems,
    UiScaledFloatProp = u19.UiScaledFloatProp,
    UiScaledFloatProp_ConditionalOption = u19.UiScaledFloatProp_ConditionalOption,
    UiScaledFloatProp_ConditionalOptions = u19.UiScaledFloatProp_ConditionalOptions,
    UiScaledUDimProp = u19.UiScaledUDimProp,
    UiScaledUDimProp_ConditionalOption = u19.UiScaledUDimProp_ConditionalOption,
    UiScaledUDimProp_ConditionalOptions = u19.UiScaledUDimProp_ConditionalOptions,
    UiScaledUDim2Prop = u19.UiScaledUDim2Prop,
    UiScaledUDim2Prop_ConditionalOption = u19.UiScaledUDim2Prop_ConditionalOption,
    UiScaledUDim2Prop_ConditionalOptions = u19.UiScaledUDim2Prop_ConditionalOptions,
    AvatarConfigProp = u19.AvatarConfigProp,
    AvatarProp = u19.AvatarProp,
    ArrayOfAvatarProp = u19.ArrayOfAvatarProp,
    ArrayOfAvatarProp_ConditionalOption = u19.ArrayOfAvatarProp_ConditionalOption,
    ArrayOfAvatarProp_ConditionalOptions = u19.ArrayOfAvatarProp_ConditionalOptions,
    ArrayOfAvatarProp_ArrayOfAvatars = u19.ArrayOfAvatarProp_ArrayOfAvatars,
    ArrayOfAvatarProp_ArrayMap = u19.ArrayOfAvatarProp_ArrayMap,
    ScaleBasisProp = u19.ScaleBasisProp,
    ScaleBasisProp_ConditionalOption = u19.ScaleBasisProp_ConditionalOption,
    ScaleBasisProp_ConditionalOptions = u19.ScaleBasisProp_ConditionalOptions,
    StringArrayProp = u19.StringArrayProp,
    StringArrayProp_LiteralValue = u19.StringArrayProp_LiteralValue,
    StringArrayProp_ConditionalOption = u19.StringArrayProp_ConditionalOption,
    StringArrayProp_ConditionalOptions = u19.StringArrayProp_ConditionalOptions,
    ScaleBasis = u19.ScaleBasis,
}