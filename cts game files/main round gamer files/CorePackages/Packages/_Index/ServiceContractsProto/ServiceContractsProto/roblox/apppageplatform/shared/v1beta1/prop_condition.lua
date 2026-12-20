-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.prop_condition
-- Decompile time: 55.56 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 259; upvalues: u20 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u20
    ))
end

function u20:encode() -- Line: 265; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4, v5

        if self.kind.type == "comparison" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.kind.type == "is_null" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.kind.type == "is_not_null" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 3, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.kind.type == "and_condition" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 4, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.kind.type == "or_condition" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 5, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.kind.type == "is_empty" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 6, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.kind.type == "is_not_empty" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 7, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.kind.type == "contains" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 8, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u20.decode(a1) -- Line: 310; upvalues: u20 (val), proto (val), u19 (val); types: a1: buffer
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
            v6.kind = {type = "comparison", value = u19.ComparisonCondition.decode(v4)}
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "is_null", value = u19.IsNullCondition.decode(v4)}
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "is_not_null", value = u19.IsNotNullCondition.decode(v4)}
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "and_condition", value = u19.AndCondition.decode(v4)}
        elseif v1 == 5 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "or_condition", value = u19.OrCondition.decode(v4)}
        elseif v1 == 6 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "is_empty", value = u19.IsEmptyCondition.decode(v4)}
        elseif v1 == 7 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "is_not_empty", value = u19.IsNotEmptyCondition.decode(v4)}
        elseif v1 ~= 8 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "contains", value = u19.ContainsCondition.decode(v4)}
        end
    end

    return v6
end

function u20:jsonEncode() -- Line: 388
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "comparison" then
            v1.comparison = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "is_null" then
            v1.isNull = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "is_not_null" then
            v1.isNotNull = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "and_condition" then
            v1.andCondition = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "or_condition" then
            v1.orCondition = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "is_empty" then
            v1.isEmpty = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "is_not_empty" then
            v1.isNotEmpty = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "contains" then
            v1.contains = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 414; upvalues: u20 (val), u19 (val); types: a1: table
    local v1 = u20.new()

    if a1.comparison ~= nil then
        v1.kind = {
            type = "comparison",
            value = u19.ComparisonCondition.jsonDecode(a1.comparison),
        }
    end

    if a1.is_null ~= nil then
        v1.kind = {type = "is_null", value = u19.IsNullCondition.jsonDecode(a1.is_null)}
    end

    if a1.isNull ~= nil then
        v1.kind = {type = "is_null", value = u19.IsNullCondition.jsonDecode(a1.isNull)}
    end

    if a1.is_not_null ~= nil then
        v1.kind = {
            type = "is_not_null",
            value = u19.IsNotNullCondition.jsonDecode(a1.is_not_null),
        }
    end

    if a1.isNotNull ~= nil then
        v1.kind = {
            type = "is_not_null",
            value = u19.IsNotNullCondition.jsonDecode(a1.isNotNull),
        }
    end

    if a1.and_condition ~= nil then
        v1.kind = {
            type = "and_condition",
            value = u19.AndCondition.jsonDecode(a1.and_condition),
        }
    end

    if a1.andCondition ~= nil then
        v1.kind = {
            type = "and_condition",
            value = u19.AndCondition.jsonDecode(a1.andCondition),
        }
    end

    if a1.or_condition ~= nil then
        v1.kind = {
            type = "or_condition",
            value = u19.OrCondition.jsonDecode(a1.or_condition),
        }
    end

    if a1.orCondition ~= nil then
        v1.kind = {type = "or_condition", value = u19.OrCondition.jsonDecode(a1.orCondition)}
    end

    if a1.is_empty ~= nil then
        v1.kind = {type = "is_empty", value = u19.IsEmptyCondition.jsonDecode(a1.is_empty)}
    end

    if a1.isEmpty ~= nil then
        v1.kind = {type = "is_empty", value = u19.IsEmptyCondition.jsonDecode(a1.isEmpty)}
    end

    if a1.is_not_empty ~= nil then
        v1.kind = {
            type = "is_not_empty",
            value = u19.IsNotEmptyCondition.jsonDecode(a1.is_not_empty),
        }
    end

    if a1.isNotEmpty ~= nil then
        v1.kind = {
            type = "is_not_empty",
            value = u19.IsNotEmptyCondition.jsonDecode(a1.isNotEmpty),
        }
    end

    if a1.contains ~= nil then
        v1.kind = {type = "contains", value = u19.ContainsCondition.jsonDecode(a1.contains)}
    end

    return v1
end

u20.descriptor = {name = "PropCondition", fullName = "roblox.apppageplatform.shared.v1beta1.PropCondition"}
u19.PropCondition = u20

typeRegistry.default:register(u19.PropCondition)

local u32 = {}
u32.__index = u32

function u32.new(a1) -- Line: 490; upvalues: u19 (val), u32 (val); types: a1: table?
    local v1 = {field = if a1 == nil then "" else if a1.field ~= nil then a1.field else ""}
    local op = if a1 == nil then
        assert(u19.ComparisonCondition_Op.fromNumber(0), "Enum has no 0 default")
    else
        if a1.op ~= nil then
            a1.op
        else
            assert(u19.ComparisonCondition_Op.fromNumber(0), "Enum has no 0 default")
    v1.op = op
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u32))
end

function u32:encode() -- Line: 500; upvalues: proto (val), u19 (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.field ~= nil and self.field ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.field)
        v3 = v1
        v4 = v2
    end

    if self.op ~= nil then
        if self.op == nil then
            if self.op ~= u19.ComparisonCondition_Op.fromNumber(0) then
                v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
                v1, v2 = proto.writeVarInt(v1, v2, u19.ComparisonCondition_Op.toNumber(self.op))
                v3 = v1
                v4 = v2
            end
        elseif self.op ~= 0 or self.op ~= u19.ComparisonCondition_Op.fromNumber(0) then
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.ComparisonCondition_Op.toNumber(self.op))
            v3 = v1
            v4 = v2
        end
    end

    if self.kind ~= nil then
        if self.kind.type == "string_value" then
            v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "bool_value" then
            v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, if not self.kind.value then 0 else 1)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "int32_value" then
            v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "int64_value" then
            v1, v2 = proto.writeTag(v3, v4, 6, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "float_value" then
            v1, v2 = proto.writeTag(v3, v4, 7, proto.wireTypes.i32)
            v1, v2 = proto.writeFloat(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "double_value" then
            v1, v2 = proto.writeTag(v3, v4, 8, proto.wireTypes.i64)
            v1, v2 = proto.writeDouble(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "binding_path_value" then
            v1, v2 = proto.writeTag(v3, v4, 9, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u32.decode(a1) -- Line: 547; upvalues: u32 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u32.new()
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
                    elseif v1 ~= 8 then
                        v4, v5 = proto.readFixed64(v8, v7)
                        v7 = v5
                    else
                        v4, v5 = proto.readDouble(v8, v7)
                        v7 = v5
                        v6.kind = {type = "double_value", value = v4}
                    end
                elseif v1 ~= 7 then
                    v4, v5 = proto.readFixed32(v8, v7)
                    v7 = v5
                else
                    v4, v5 = proto.readFloat(v8, v7)
                    v7 = v5
                    v6.kind = {type = "float_value", value = v4}
                end
            elseif v1 == 1 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.field = buffer.tostring(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "string_value", value = buffer.tostring(v4)}
            elseif v1 ~= 9 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "binding_path_value", value = buffer.tostring(v4)}
            end
        elseif v1 == 2 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.op = u19.ComparisonCondition_Op.fromNumber(v3) or v3
        elseif v1 == 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v6.kind = {type = "bool_value", value = v4 ~= 0}
        elseif v1 == 5 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.kind = {type = "int32_value", value = v4}
        elseif v1 ~= 6 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.kind = {type = "int64_value", value = v4}
        end
    end

    return v6
end

function u32:jsonEncode() -- Line: 630; upvalues: u19 (val), proto (val)
    local v1 = {}

    if self.field ~= nil and self.field ~= "" then
        v1.field = self.field
    end

    if self.op ~= nil then
        local op_2

        if self.op == nil then
            if self.op ~= u19.ComparisonCondition_Op.fromNumber(0) then
                op_2 = if typeof(self.op) ~= "number" then
                    u19.ComparisonCondition_Op.toNumber(self.op)
                else
                    self.op
                v1.op = op_2
            end
        elseif self.op ~= 0 or self.op ~= u19.ComparisonCondition_Op.fromNumber(0) then
            op_2 = if typeof(self.op) ~= "number" then
                u19.ComparisonCondition_Op.toNumber(self.op)
            else
                self.op
            v1.op = op_2
        end
    end

    if self.kind ~= nil then
        if self.kind.type == "string_value" then
            v1.stringValue = self.kind.value
            return v1
        end

        if self.kind.type == "bool_value" then
            v1.boolValue = self.kind.value
            return v1
        end

        if self.kind.type == "int32_value" then
            v1.int32Value = self.kind.value
            return v1
        end

        if self.kind.type == "int64_value" then
            v1.int64Value = self.kind.value
            return v1
        end

        if self.kind.type == "float_value" then
            v1.floatValue = proto.json.serializeNumber(self.kind.value)
            return v1
        end

        if self.kind.type == "double_value" then
            v1.doubleValue = proto.json.serializeNumber(self.kind.value)
            return v1
        end

        if self.kind.type == "binding_path_value" then
            v1.bindingPathValue = self.kind.value
        end
    end

    return v1
end

function u32.jsonDecode(a1) -- Line: 667; upvalues: u32 (val), u19 (val), proto (val); types: a1: table
    local v1 = u32.new()

    if a1.field ~= nil then
        v1.field = a1.field
    end

    if a1.op ~= nil then
        local op_2 = if typeof(a1.op) ~= "number" then
            u19.ComparisonCondition_Op.fromName(a1.op) or a1.op
        else
            u19.ComparisonCondition_Op.fromNumber(a1.op) or a1.op
        v1.op = op_2
    end

    if a1.string_value ~= nil then
        v1.kind = {type = "string_value", value = a1.string_value}
    end

    if a1.stringValue ~= nil then
        v1.kind = {type = "string_value", value = a1.stringValue}
    end

    if a1.bool_value ~= nil then
        v1.kind = {type = "bool_value", value = a1.bool_value}
    end

    if a1.boolValue ~= nil then
        v1.kind = {type = "bool_value", value = a1.boolValue}
    end

    if a1.int32_value ~= nil then
        v1.kind = {type = "int32_value", value = a1.int32_value}
    end

    if a1.int32Value ~= nil then
        v1.kind = {type = "int32_value", value = a1.int32Value}
    end

    if a1.int64_value ~= nil then
        v1.kind = {type = "int64_value", value = a1.int64_value}
    end

    if a1.int64Value ~= nil then
        v1.kind = {type = "int64_value", value = a1.int64Value}
    end

    if a1.float_value ~= nil then
        v1.kind = {
            type = "float_value",
            value = proto.json.deserializeNumber(a1.float_value),
        }
    end

    if a1.floatValue ~= nil then
        v1.kind = {type = "float_value", value = proto.json.deserializeNumber(a1.floatValue)}
    end

    if a1.double_value ~= nil then
        v1.kind = {
            type = "double_value",
            value = proto.json.deserializeNumber(a1.double_value),
        }
    end

    if a1.doubleValue ~= nil then
        v1.kind = {
            type = "double_value",
            value = proto.json.deserializeNumber(a1.doubleValue),
        }
    end

    if a1.binding_path_value ~= nil then
        v1.kind = {type = "binding_path_value", value = a1.binding_path_value}
    end

    if a1.bindingPathValue ~= nil then
        v1.kind = {type = "binding_path_value", value = a1.bindingPathValue}
    end

    return v1
end

u32.descriptor = {name = "ComparisonCondition", fullName = "roblox.apppageplatform.shared.v1beta1.ComparisonCondition"}
u19.ComparisonCondition = u32

typeRegistry.default:register(u19.ComparisonCondition)

u19.ComparisonCondition_Op = {
    fromNumber = function(a1) -- Line: 750; types: a1: number
        if a1 == 0 then
            return "OP_INVALID"
        end

        if a1 == 1 then
            return "OP_LT"
        end

        if a1 == 2 then
            return "OP_LTE"
        end

        if a1 == 3 then
            return "OP_GT"
        end

        if a1 == 4 then
            return "OP_GTE"
        end

        if a1 == 5 then
            return "OP_E"
        end

        if a1 == 6 then
            return "OP_NE"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 770
        if a1 == "OP_INVALID" then
            return 0
        end

        if a1 == "OP_LT" then
            return 1
        end

        if a1 == "OP_LTE" then
            return 2
        end

        if a1 == "OP_GT" then
            return 3
        end

        if a1 == "OP_GTE" then
            return 4
        end

        if a1 == "OP_E" then
            return 5
        end

        if a1 == "OP_NE" then
            return 6
        end

        return a1
    end,
    fromName = function(a1) -- Line: 790; types: a1: string
        if a1 == "OP_INVALID" then
            return "OP_INVALID"
        end

        if a1 == "OP_LT" then
            return "OP_LT"
        end

        if a1 == "OP_LTE" then
            return "OP_LTE"
        end

        if a1 == "OP_GT" then
            return "OP_GT"
        end

        if a1 == "OP_GTE" then
            return "OP_GTE"
        end

        if a1 == "OP_E" then
            return "OP_E"
        end

        if a1 == "OP_NE" then
            return "OP_NE"
        end

        return nil
    end,
}
local u48 = {}
u48.__index = u48

function u48.new(a1) -- Line: 815; upvalues: u48 (val); types: a1: table?
    return (setmetatable(
        {
            field = if a1 == nil then "" else if a1.field ~= nil then a1.field else "",
        },
        u48
    ))
end

function u48:encode() -- Line: 821; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.field ~= nil and self.field ~= "" then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v1, v4 = proto.writeString(v1, v4, self.field)
        v2 = v1
        v3 = v4
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u48.decode(a1) -- Line: 835; upvalues: u48 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u48.new()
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
            v5.field = buffer.tostring(v3)
        end
    end

    return v5
end

function u48:jsonEncode() -- Line: 878
    local v1 = {}

    if self.field ~= nil and self.field ~= "" then
        v1.field = self.field
    end

    return v1
end

function u48.jsonDecode(a1) -- Line: 888; upvalues: u48 (val); types: a1: table
    local v1 = u48.new()

    if a1.field ~= nil then
        v1.field = a1.field
    end

    return v1
end

u48.descriptor = {name = "IsNullCondition", fullName = "roblox.apppageplatform.shared.v1beta1.IsNullCondition"}
u19.IsNullCondition = u48

typeRegistry.default:register(u19.IsNullCondition)

local u60 = {}
u60.__index = u60

function u60.new(a1) -- Line: 912; upvalues: u60 (val); types: a1: table?
    return (setmetatable(
        {
            field = if a1 == nil then "" else if a1.field ~= nil then a1.field else "",
        },
        u60
    ))
end

function u60:encode() -- Line: 918; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.field ~= nil and self.field ~= "" then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v1, v4 = proto.writeString(v1, v4, self.field)
        v2 = v1
        v3 = v4
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u60.decode(a1) -- Line: 932; upvalues: u60 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u60.new()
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
            v5.field = buffer.tostring(v3)
        end
    end

    return v5
end

function u60:jsonEncode() -- Line: 975
    local v1 = {}

    if self.field ~= nil and self.field ~= "" then
        v1.field = self.field
    end

    return v1
end

function u60.jsonDecode(a1) -- Line: 985; upvalues: u60 (val); types: a1: table
    local v1 = u60.new()

    if a1.field ~= nil then
        v1.field = a1.field
    end

    return v1
end

u60.descriptor = {name = "IsNotNullCondition", fullName = "roblox.apppageplatform.shared.v1beta1.IsNotNullCondition"}
u19.IsNotNullCondition = u60

typeRegistry.default:register(u19.IsNotNullCondition)

local u72 = {}
u72.__index = u72

function u72.new(a1) -- Line: 1009; upvalues: u72 (val); types: a1: table?
    return (setmetatable(
        {
            field = if a1 == nil then "" else if a1.field ~= nil then a1.field else "",
        },
        u72
    ))
end

function u72:encode() -- Line: 1015; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.field ~= nil and self.field ~= "" then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v1, v4 = proto.writeString(v1, v4, self.field)
        v2 = v1
        v3 = v4
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u72.decode(a1) -- Line: 1029; upvalues: u72 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u72.new()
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
            v5.field = buffer.tostring(v3)
        end
    end

    return v5
end

function u72:jsonEncode() -- Line: 1072
    local v1 = {}

    if self.field ~= nil and self.field ~= "" then
        v1.field = self.field
    end

    return v1
end

function u72.jsonDecode(a1) -- Line: 1082; upvalues: u72 (val); types: a1: table
    local v1 = u72.new()

    if a1.field ~= nil then
        v1.field = a1.field
    end

    return v1
end

u72.descriptor = {name = "IsEmptyCondition", fullName = "roblox.apppageplatform.shared.v1beta1.IsEmptyCondition"}
u19.IsEmptyCondition = u72

typeRegistry.default:register(u19.IsEmptyCondition)

local u84 = {}
u84.__index = u84

function u84.new(a1) -- Line: 1106; upvalues: u84 (val); types: a1: table?
    return (setmetatable(
        {
            field = if a1 == nil then "" else if a1.field ~= nil then a1.field else "",
        },
        u84
    ))
end

function u84:encode() -- Line: 1112; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.field ~= nil and self.field ~= "" then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v1, v4 = proto.writeString(v1, v4, self.field)
        v2 = v1
        v3 = v4
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u84.decode(a1) -- Line: 1126; upvalues: u84 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u84.new()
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
            v5.field = buffer.tostring(v3)
        end
    end

    return v5
end

function u84:jsonEncode() -- Line: 1169
    local v1 = {}

    if self.field ~= nil and self.field ~= "" then
        v1.field = self.field
    end

    return v1
end

function u84.jsonDecode(a1) -- Line: 1179; upvalues: u84 (val); types: a1: table
    local v1 = u84.new()

    if a1.field ~= nil then
        v1.field = a1.field
    end

    return v1
end

u84.descriptor = {name = "IsNotEmptyCondition", fullName = "roblox.apppageplatform.shared.v1beta1.IsNotEmptyCondition"}
u19.IsNotEmptyCondition = u84

typeRegistry.default:register(u19.IsNotEmptyCondition)

local u96 = {}
u96.__index = u96

function u96.new(a1) -- Line: 1203; upvalues: u96 (val); types: a1: table?
    local v1 = {field = if a1 == nil then "" else if a1.field ~= nil then a1.field else ""}
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u96))
end

function u96:encode() -- Line: 1210; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.field ~= nil and self.field ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.field)
        v3 = v1
        v4 = v2
    end

    if self.kind ~= nil then
        if self.kind.type == "string_value" then
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, self.kind.value)
            v3 = v1
            v4 = v2
        elseif self.kind.type == "binding_path_value" then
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

function u96.decode(a1) -- Line: 1234; upvalues: u96 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u96.new()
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
            v6.field = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "string_value", value = buffer.tostring(v4)}
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "binding_path_value", value = buffer.tostring(v4)}
        end
    end

    return v6
end

function u96:jsonEncode() -- Line: 1287
    local v1 = {}

    if self.field ~= nil and self.field ~= "" then
        v1.field = self.field
    end

    if self.kind ~= nil then
        if self.kind.type == "string_value" then
            v1.stringValue = self.kind.value
            return v1
        end

        if self.kind.type == "binding_path_value" then
            v1.bindingPathValue = self.kind.value
        end
    end

    return v1
end

function u96.jsonDecode(a1) -- Line: 1305; upvalues: u96 (val); types: a1: table
    local v1 = u96.new()

    if a1.field ~= nil then
        v1.field = a1.field
    end

    if a1.string_value ~= nil then
        v1.kind = {type = "string_value", value = a1.string_value}
    end

    if a1.stringValue ~= nil then
        v1.kind = {type = "string_value", value = a1.stringValue}
    end

    if a1.binding_path_value ~= nil then
        v1.kind = {type = "binding_path_value", value = a1.binding_path_value}
    end

    if a1.bindingPathValue ~= nil then
        v1.kind = {type = "binding_path_value", value = a1.bindingPathValue}
    end

    return v1
end

u96.descriptor = {name = "ContainsCondition", fullName = "roblox.apppageplatform.shared.v1beta1.ContainsCondition"}
u19.ContainsCondition = u96

typeRegistry.default:register(u19.ContainsCondition)

local u108 = {}
u108.__index = u108

function u108.new(a1) -- Line: 1345; upvalues: u108 (val); types: a1: table?
    return (setmetatable(
        {
            conditions = if a1 == nil then {} else if a1.conditions ~= nil then a1.conditions else {},
        },
        u108
    ))
end

function u108:encode() -- Line: 1351; upvalues: proto (val)
    local v1 = buffer.create(0)
    local v2 = 0

    if self.conditions ~= nil and #self.conditions > 0 then
        local v3, v4, v5

        for i, j in self.conditions do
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

function u108.decode(a1) -- Line: 1368; upvalues: u108 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u108.new()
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

            table.insert(v5.conditions, (u19.PropCondition.decode(v3)))
        end
    end

    return v5
end

function u108:jsonEncode() -- Line: 1411
    local v1 = {}

    if self.conditions ~= nil then
        local v2 = #self.conditions

        if v2 > 0 then
            v2 = {}

            for i, j in self.conditions do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.conditions = v2
        end
    end

    return v1
end

function u108.jsonDecode(a1) -- Line: 1425; upvalues: u108 (val), u19 (val); types: a1: table
    local v1 = u108.new()

    if a1.conditions ~= nil then
        local v2 = {}

        for i, j in a1.conditions do
            table.insert(v2, (u19.PropCondition.jsonDecode(j)))
        end

        v1.conditions = v2
    end

    return v1
end

u108.descriptor = {name = "AndCondition", fullName = "roblox.apppageplatform.shared.v1beta1.AndCondition"}
u19.AndCondition = u108

typeRegistry.default:register(u19.AndCondition)

local u120 = {}
u120.__index = u120

function u120.new(a1) -- Line: 1454; upvalues: u120 (val); types: a1: table?
    return (setmetatable(
        {
            conditions = if a1 == nil then {} else if a1.conditions ~= nil then a1.conditions else {},
        },
        u120
    ))
end

function u120:encode() -- Line: 1460; upvalues: proto (val)
    local v1 = buffer.create(0)
    local v2 = 0

    if self.conditions ~= nil and #self.conditions > 0 then
        local v3, v4, v5

        for i, j in self.conditions do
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

function u120.decode(a1) -- Line: 1477; upvalues: u120 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u120.new()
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

            table.insert(v5.conditions, (u19.PropCondition.decode(v3)))
        end
    end

    return v5
end

function u120:jsonEncode() -- Line: 1520
    local v1 = {}

    if self.conditions ~= nil then
        local v2 = #self.conditions

        if v2 > 0 then
            v2 = {}

            for i, j in self.conditions do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.conditions = v2
        end
    end

    return v1
end

function u120.jsonDecode(a1) -- Line: 1534; upvalues: u120 (val), u19 (val); types: a1: table
    local v1 = u120.new()

    if a1.conditions ~= nil then
        local v2 = {}

        for i, j in a1.conditions do
            table.insert(v2, (u19.PropCondition.jsonDecode(j)))
        end

        v1.conditions = v2
    end

    return v1
end

u120.descriptor = {name = "OrCondition", fullName = "roblox.apppageplatform.shared.v1beta1.OrCondition"}
u19.OrCondition = u120

typeRegistry.default:register(u19.OrCondition)

return {
    PropCondition = u19.PropCondition,
    ComparisonCondition = u19.ComparisonCondition,
    ComparisonCondition_Op = u19.ComparisonCondition_Op,
    IsNullCondition = u19.IsNullCondition,
    IsNotNullCondition = u19.IsNotNullCondition,
    IsEmptyCondition = u19.IsEmptyCondition,
    IsNotEmptyCondition = u19.IsNotEmptyCondition,
    ContainsCondition = u19.ContainsCondition,
    AndCondition = u19.AndCondition,
    OrCondition = u19.OrCondition,
}