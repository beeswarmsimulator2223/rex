-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.google.protobuf.struct
-- Decompile time: 18.68 ms

local proto = require(script.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.proto.typeRegistry)
local u15 = {}
local u16 = {}
u16.__index = u16

function u16.new(a1) -- Line: 125; upvalues: u16 (val); types: a1: table?
    return (setmetatable(
        {
            fields = if a1 == nil then {} else if a1.fields ~= nil then a1.fields else {},
        },
        u16
    ))
end

function u16:encode() -- Line: 131; upvalues: proto (val)
    local v1 = buffer.create(0)
    local v2 = 0

    if self.fields ~= nil and next(self.fields) ~= nil then
        local v3, v4, v5, v6, v7

        for i, j in self.fields do
            v3, v4 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v3, v4 = proto.writeString(v3, v4, i)
            v6 = v3
            v3 = j:encode()
            v4, v5 = proto.writeTag(v6, v4, 2, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v3, buffer.len(v3))
            v6 = v4
            v7 = v5
            v4, v5 = proto.writeTag(v1, v2, 1, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v6, v7)
            v1 = v4
            v2 = v5
        end
    end

    local v8 = buffer.create(v2)
    buffer.copy(v8, 0, v1, 0, v2)

    return v8
end

function u16.decode(a1) -- Line: 154; upvalues: u16 (val), proto (val), u15 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u16.new()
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
            v3 = u15.Struct_FieldsEntry.decode(v3)
            v4 = u15.Value.new()
            v5.fields[v3.key or ""] = v3.value or v4
        end
    end

    return v5
end

function u16:jsonEncode() -- Line: 204; upvalues: u15 (val)
    local v1 = {}

    for i, j in self.fields do
        v1[i] = (u15.Value.jsonEncode(j))
    end

    return v1
end

function u16.jsonDecode(a1) -- Line: 214; upvalues: u15 (val), u16 (val); types: a1: table
    local v1 = {}

    for i, j in a1 do
        v1[i] = (u15.Value.jsonDecode(j))
    end

    return u16.new({fields = v1})
end

u16.descriptor = {name = "Struct", fullName = "google.protobuf.Struct"}
u15.Struct = u16

typeRegistry.default:register(u15.Struct)

local u28 = {}
u28.__index = u28

function u28.new(a1) -- Line: 240; upvalues: u28 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u28))
end

function u28:encode() -- Line: 247; upvalues: proto (val)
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

function u28.decode(a1) -- Line: 267; upvalues: u28 (val), proto (val), u15 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u28.new()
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
            v6.value = u15.Value.decode(v4)
        end
    end

    return v6
end

function u28:jsonEncode() -- Line: 315
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u28.jsonDecode(a1) -- Line: 329; upvalues: u28 (val), u15 (val); types: a1: table
    local v1 = u28.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = u15.Value.jsonDecode(a1.value)
    end

    return v1
end

u28.descriptor = {name = "Struct_FieldsEntry", fullName = "google.protobuf.FieldsEntry"}
u15.Struct_FieldsEntry = u28

typeRegistry.default:register(u15.Struct_FieldsEntry)

local u40 = {}
u40.__index = u40

function u40.new(a1) -- Line: 357; upvalues: u40 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u40
    ))
end

function u40:encode() -- Line: 363; upvalues: proto (val), u15 (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4

        if self.kind.type == "null_value" then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, u15.NullValue.toNumber(self.kind.value))
            v2 = v1
            v3 = v4
        elseif self.kind.type == "number_value" then
            v1, v4 = proto.writeTag(v2, v3, 2, proto.wireTypes.i64)
            v1, v4 = proto.writeDouble(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "string_value" then
            v1, v4 = proto.writeTag(v2, v3, 3, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        elseif self.kind.type == "bool_value" then
            v1, v4 = proto.writeTag(v2, v3, 4, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, if not self.kind.value then 0 else 1)
            v2 = v1
            v3 = v4
        else
            local v5

            if self.kind.type == "struct_value" then
                v1 = self.kind.value:encode()
                v4, v5 = proto.writeTag(v2, v3, 5, proto.wireTypes.lengthDelimited)
                v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
                v2 = v4
                v3 = v5
            elseif self.kind.type == "list_value" then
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

function u40.decode(a1) -- Line: 396; upvalues: u40 (val), proto (val), u15 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u40.new()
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
                elseif v1 ~= 2 then
                    v4, v5 = proto.readFixed64(v8, v7)
                    v7 = v5
                else
                    v4, v5 = proto.readDouble(v8, v7)
                    v7 = v5
                    v6.kind = {type = "number_value", value = v4}
                end
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "string_value", value = buffer.tostring(v4)}
            elseif v1 == 5 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "struct_value", value = u15.Struct.decode(v4)}
            elseif v1 ~= 6 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.kind = {type = "list_value", value = u15.ListValue.decode(v4)}
            end
        elseif v1 == 1 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.kind = {type = "null_value", value = u15.NullValue.fromNumber(v3) or v3}
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v6.kind = {type = "bool_value", value = v4 ~= 0}
        end
    end

    return v6
end

function u40:jsonEncode() -- Line: 467; upvalues: u15 (val)
    local kind = self.kind

    if kind ~= nil and kind.type ~= "null_value" then
        if kind.type ~= "number_value"
            and kind.type ~= "string_value"
            and kind.type ~= "bool_value" then
            if kind.type == "list_value" then
                return u15.ListValue.jsonEncode(kind.value)
            end

            if kind.type == "struct_value" then
                return u15.Struct.jsonEncode(kind.value)
            end

            return kind.type
        end

        return kind.value
    end

    return nil
end

function u40.jsonDecode(a1) -- Line: 484; upvalues: u40 (val), u15 (val)
    if a1 == nil then
        return u40.new({kind = {type = "null_value", value = "NULL_VALUE"}})
    end

    if typeof(a1) == "number" then
        return u40.new({kind = {type = "number_value", value = a1}})
    end

    if typeof(a1) == "string" then
        return u40.new({kind = {type = "string_value", value = a1}})
    end

    if typeof(a1) == "boolean" then
        return u40.new({kind = {type = "bool_value", value = a1}})
    end

    if typeof(a1) ~= "table" then
        error((("Unknown input type: %*"):format((typeof(a1)))))
        return
    end

    local v1 = 0

    for i in a1 do
        v1 = v1 + 1

        if #a1 < v1 then
            break
        end
    end

    if v1 == #a1 then
        return u40.new({kind = {type = "list_value", value = u15.ListValue.jsonDecode(a1)}})
    end

    return u40.new({kind = {type = "struct_value", value = u15.Struct.jsonDecode(a1)}})
end

u40.descriptor = {name = "Value", fullName = "google.protobuf.Value"}
u15.Value = u40

typeRegistry.default:register(u15.Value)

local u52 = {}
u52.__index = u52

function u52.new(a1) -- Line: 530; upvalues: u52 (val); types: a1: table?
    return (setmetatable(
        {
            values = if a1 == nil then {} else if a1.values ~= nil then a1.values else {},
        },
        u52
    ))
end

function u52:encode() -- Line: 536; upvalues: proto (val)
    local v1 = buffer.create(0)
    local v2 = 0

    if self.values ~= nil and #self.values > 0 then
        local v3, v4, v5

        for i, j in self.values do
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

function u52.decode(a1) -- Line: 553; upvalues: u52 (val), proto (val), u15 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u52.new()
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

            table.insert(v5.values, (u15.Value.decode(v3)))
        end
    end

    return v5
end

function u52:jsonEncode() -- Line: 596; upvalues: u15 (val)
    local v1 = {}

    for i, j in self.values do
        table.insert(v1, (u15.Value.jsonEncode(j)))
    end

    return v1
end

function u52.jsonDecode(a1) -- Line: 606; upvalues: u15 (val), u52 (val)
    local v1 = {}

    for i, j in a1 do
        table.insert(v1, (u15.Value.jsonDecode(j)))
    end

    return u52.new({values = v1})
end

u52.descriptor = {name = "ListValue", fullName = "google.protobuf.ListValue"}
u15.ListValue = u52

typeRegistry.default:register(u15.ListValue)

u15.NullValue = {
    fromNumber = function(a1) -- Line: 631; types: a1: number
        if a1 == 0 then
            return "NULL_VALUE"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 639
        if a1 == "NULL_VALUE" then
            return 0
        end

        return a1
    end,
    fromName = function(a1) -- Line: 647; types: a1: string
        if a1 == "NULL_VALUE" then
            return "NULL_VALUE"
        end

        return nil
    end,
}

return {
    Struct = u15.Struct,
    Value = u15.Value,
    ListValue = u15.ListValue,
    NullValue = u15.NullValue,
}