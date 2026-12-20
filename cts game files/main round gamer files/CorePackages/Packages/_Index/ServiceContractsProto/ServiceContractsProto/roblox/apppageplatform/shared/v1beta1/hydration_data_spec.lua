-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.hydration_data_spec
-- Decompile time: 15.71 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local hydration_content_type = require(script.Parent.hydration_content_type)
local u25 = {}
u25.__index = u25

function u25.new(a1) -- Line: 75; upvalues: hydration_content_type (val), u25 (val); types: a1: table?
    local v1 = {}
    local content_type = if a1 == nil then
        assert(hydration_content_type.HydrationContentType.fromNumber(0), "Enum has no 0 default")
    else
        if a1.content_type ~= nil then
            a1.content_type
        else
            assert(hydration_content_type.HydrationContentType.fromNumber(0), "Enum has no 0 default")
    v1.content_type = content_type
    v1.id_binding = if a1 == nil then nil else if a1.id_binding ~= nil then a1.id_binding else nil
    v1.alias = if a1 == nil then "" else if a1.alias ~= nil then a1.alias else ""
    v1.client_fetch = if a1 == nil then
        false
    else
        if a1.client_fetch ~= nil then a1.client_fetch else false
    v1.required_fields = if a1 == nil then
        {}
    else
        if a1.required_fields ~= nil then a1.required_fields else {}
    v1.required = if a1 == nil then false else if a1.required ~= nil then a1.required else false
    v1.client_hints = if a1 == nil then
        {}
    else
        if a1.client_hints ~= nil then a1.client_hints else {}

    return (setmetatable(v1, u25))
end

function u25:encode() -- Line: 92; upvalues: hydration_content_type (val), proto (val)
    local v1, v2, v3, v4
    local v5 = buffer.create(0)
    local v6 = 0

    if self.content_type ~= nil then
        if self.content_type == nil then
            if self.content_type ~= hydration_content_type.HydrationContentType.fromNumber(0) then
                v1, v2 = proto.writeTag(v5, v6, 1, proto.wireTypes.varint)
                v1, v2 = proto.writeVarInt(v1, v2, hydration_content_type.HydrationContentType.toNumber(self.content_type))
                v5 = v1
                v6 = v2
            end
        elseif self.content_type ~= 0
            or self.content_type ~= hydration_content_type.HydrationContentType.fromNumber(0) then
            v1, v2 = proto.writeTag(v5, v6, 1, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, hydration_content_type.HydrationContentType.toNumber(self.content_type))
            v5 = v1
            v6 = v2
        end
    end

    if self.id_binding ~= nil then
        local v7
        v1 = self.id_binding:encode()
        v2, v7 = proto.writeTag(v5, v6, 2, proto.wireTypes.lengthDelimited)
        v2, v7 = proto.writeBuffer(v2, v7, v1, buffer.len(v1))
        v5 = v2
        v6 = v7
    end

    if self.alias ~= nil and self.alias ~= "" then
        v1, v2 = proto.writeTag(v5, v6, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.alias)
        v5 = v1
        v6 = v2
    end

    if self.client_fetch then
        v1, v2 = proto.writeTag(v5, v6, 4, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.client_fetch then 0 else 1)
        v5 = v1
        v6 = v2
    end

    if self.required_fields ~= nil and #self.required_fields > 0 then
        for i, j in self.required_fields do
            v3, v4 = proto.writeTag(v5, v6, 5, proto.wireTypes.lengthDelimited)
            v3, v4 = proto.writeString(v3, v4, j)
            v5 = v3
            v6 = v4
        end
    end

    if self.required then
        v1, v2 = proto.writeTag(v5, v6, 6, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.required then 0 else 1)
        v5 = v1
        v6 = v2
    end

    if self.client_hints ~= nil and #self.client_hints > 0 then
        for k, n in self.client_hints do
            v3, v4 = proto.writeTag(v5, v6, 7, proto.wireTypes.lengthDelimited)
            v3, v4 = proto.writeString(v3, v4, n)
            v5 = v3
            v6 = v4
        end
    end

    v1 = buffer.create(v6)
    buffer.copy(v1, 0, v5, 0, v6)

    return v1
end

function u25.decode(a1)
    -- Line: 154
    -- upvalues: u25 (val), proto (val), hydration_content_type (val), u19 (val)
    -- types: a1: buffer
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
                v6.id_binding = u19.IdBinding.decode(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.alias = buffer.tostring(v4)
            elseif v1 == 5 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.required_fields, (buffer.tostring(v4)))
            elseif v1 ~= 7 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.client_hints, (buffer.tostring(v4)))
            end
        elseif v1 == 1 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.content_type = hydration_content_type.HydrationContentType.fromNumber(v3) or v3
        elseif v1 == 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.client_fetch = v4
        elseif v1 ~= 6 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.required = v4
        end
    end

    return v6
end

function u25:jsonEncode() -- Line: 231; upvalues: hydration_content_type (val)
    local v1
    local v2 = {}

    if self.content_type ~= nil then
        local content_type_2

        if self.content_type == nil then
            if self.content_type ~= hydration_content_type.HydrationContentType.fromNumber(0) then
                content_type_2 = if typeof(self.content_type) ~= "number" then
                    hydration_content_type.HydrationContentType.toNumber(self.content_type)
                else
                    self.content_type
                v2.contentType = content_type_2
            end
        elseif self.content_type ~= 0
            or self.content_type ~= hydration_content_type.HydrationContentType.fromNumber(0) then
            content_type_2 = if typeof(self.content_type) ~= "number" then
                hydration_content_type.HydrationContentType.toNumber(self.content_type)
            else
                self.content_type
            v2.contentType = content_type_2
        end
    end

    if self.id_binding ~= nil then
        v2.idBinding = self.id_binding:jsonEncode()
    end

    if self.alias ~= nil and self.alias ~= "" then
        v2.alias = self.alias
    end

    if self.client_fetch then
        v2.clientFetch = self.client_fetch
    end

    if self.required_fields ~= nil then
        v1 = #self.required_fields

        if v1 > 0 then
            v1 = {}

            for i, j in self.required_fields do
                table.insert(v1, j)
            end

            v2.requiredFields = v1
        end
    end

    if self.required then
        v2.required = self.required
    end

    if self.client_hints ~= nil then
        v1 = #self.client_hints

        if v1 > 0 then
            v1 = {}

            for k, n in self.client_hints do
                table.insert(v1, n)
            end

            v2.clientHints = v1
        end
    end

    return v2
end

function u25.jsonDecode(a1)
    -- Line: 284
    -- upvalues: u25 (val), hydration_content_type (val), u19 (val)
    -- types: a1: table
    local v1
    local v2 = u25.new()

    if a1.content_type ~= nil then
        local content_type_2 = if typeof(a1.content_type) ~= "number" then
            hydration_content_type.HydrationContentType.fromName(a1.content_type)
                or a1.content_type
        else
            hydration_content_type.HydrationContentType.fromNumber(a1.content_type)
                or a1.content_type
        v2.content_type = content_type_2
    end

    if a1.contentType ~= nil then
        local contentType_2 = if typeof(a1.contentType) ~= "number" then
            hydration_content_type.HydrationContentType.fromName(a1.contentType)
                or a1.contentType
        else
            hydration_content_type.HydrationContentType.fromNumber(a1.contentType)
                or a1.contentType
        v2.content_type = contentType_2
    end

    if a1.id_binding ~= nil then
        v2.id_binding = u19.IdBinding.jsonDecode(a1.id_binding)
    end

    if a1.idBinding ~= nil then
        v2.id_binding = u19.IdBinding.jsonDecode(a1.idBinding)
    end

    if a1.alias ~= nil then
        v2.alias = a1.alias
    end

    if a1.client_fetch ~= nil then
        v2.client_fetch = a1.client_fetch
    end

    if a1.clientFetch ~= nil then
        v2.client_fetch = a1.clientFetch
    end

    if a1.required_fields ~= nil then
        v1 = {}

        for i, j in a1.required_fields do
            table.insert(v1, j)
        end

        v2.required_fields = v1
    end

    if a1.requiredFields ~= nil then
        v1 = {}

        for k, n in a1.requiredFields do
            table.insert(v1, n)
        end

        v2.required_fields = v1
    end

    if a1.required ~= nil then
        v2.required = a1.required
    end

    if a1.client_hints ~= nil then
        v1 = {}

        for m, i5 in a1.client_hints do
            table.insert(v1, i5)
        end

        v2.client_hints = v1
    end

    if a1.clientHints ~= nil then
        v1 = {}

        for i6, i7 in a1.clientHints do
            table.insert(v1, i7)
        end

        v2.client_hints = v1
    end

    return v2
end

u25.descriptor = {name = "HydrationDataSpec", fullName = "roblox.apppageplatform.shared.v1beta1.HydrationDataSpec"}
u19.HydrationDataSpec = u25

typeRegistry.default:register(u19.HydrationDataSpec)

local u37 = {}
u37.__index = u37

function u37.new(a1) -- Line: 384; upvalues: u37 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u37
    ))
end

function u37:encode() -- Line: 390; upvalues: proto (val)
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
        elseif self.kind.type == "input_path" then
            v1, v4 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v1, v4 = proto.writeString(v1, v4, self.kind.value)
            v2 = v1
            v3 = v4
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u37.decode(a1) -- Line: 409; upvalues: u37 (val), proto (val); types: a1: buffer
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
            v6.kind = {type = "literal", value = buffer.tostring(v4)}
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "input_path", value = buffer.tostring(v4)}
        end
    end

    return v6
end

function u37:jsonEncode() -- Line: 457
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "literal" then
            v1.literal = self.kind.value
            return v1
        end

        if self.kind.type == "input_path" then
            v1.inputPath = self.kind.value
        end
    end

    return v1
end

function u37.jsonDecode(a1) -- Line: 471; upvalues: u37 (val); types: a1: table
    local v1 = u37.new()

    if a1.literal ~= nil then
        v1.kind = {type = "literal", value = a1.literal}
    end

    if a1.input_path ~= nil then
        v1.kind = {type = "input_path", value = a1.input_path}
    end

    if a1.inputPath ~= nil then
        v1.kind = {type = "input_path", value = a1.inputPath}
    end

    return v1
end

u37.descriptor = {name = "IdBinding", fullName = "roblox.apppageplatform.shared.v1beta1.IdBinding"}
u19.IdBinding = u37

typeRegistry.default:register(u19.IdBinding)

return {HydrationDataSpec = u19.HydrationDataSpec, IdBinding = u19.IdBinding}