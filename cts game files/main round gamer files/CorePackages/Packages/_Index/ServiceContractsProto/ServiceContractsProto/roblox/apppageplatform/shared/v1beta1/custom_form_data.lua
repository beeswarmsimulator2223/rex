-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.custom_form_data
-- Decompile time: 47.32 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 311; upvalues: u20 (val); types: a1: table?
    local v1 = {
        form_definition = if a1 == nil then nil else if a1.form_definition ~= nil then a1.form_definition else nil,
    }
    v1.viewer_response = if a1 == nil then
        nil
    else
        if a1.viewer_response ~= nil then a1.viewer_response else nil
    v1.results = if a1 == nil then nil else if a1.results ~= nil then a1.results else nil
    v1.is_editable = if a1 == nil then
        nil
    else
        if a1.is_editable ~= nil then a1.is_editable else nil
    v1.disabled_message = if a1 == nil then
        nil
    else
        if a1.disabled_message ~= nil then a1.disabled_message else nil

    return (setmetatable(v1, u20))
end

function u20:encode() -- Line: 321; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.form_definition ~= nil then
        v1 = self.form_definition:encode()
        v2, v3 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.viewer_response ~= nil then
        v1 = self.viewer_response:encode()
        v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.results ~= nil then
        v1 = self.results:encode()
        v2, v3 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.is_editable ~= nil then
        v1, v2 = proto.writeTag(v4, v5, 4, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.is_editable then 0 else 1)
        v4 = v1
        v5 = v2
    end

    if self.disabled_message ~= nil then
        v1, v2 = proto.writeTag(v4, v5, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.disabled_message)
        v4 = v1
        v5 = v2
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u20.decode(a1) -- Line: 358; upvalues: u20 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u20.new()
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
                v6.form_definition = u19.CustomFormDefinitionData.decode(v4)
            elseif v1 == 2 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.viewer_response = u19.CustomFormResponseData.decode(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.results = u19.CustomFormResultsData.decode(v4)
            elseif v1 ~= 5 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.disabled_message = buffer.tostring(v4)
            end
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_editable = v4
        end
    end

    return v6
end

function u20:jsonEncode() -- Line: 421
    local v1 = {}

    if self.form_definition ~= nil then
        v1.formDefinition = self.form_definition:jsonEncode()
    end

    if self.viewer_response ~= nil then
        v1.viewerResponse = self.viewer_response:jsonEncode()
    end

    if self.results ~= nil then
        v1.results = self.results:jsonEncode()
    end

    if self.is_editable ~= nil then
        v1.isEditable = self.is_editable
    end

    if self.disabled_message ~= nil then
        v1.disabledMessage = self.disabled_message
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 447; upvalues: u20 (val), u19 (val); types: a1: table
    local v1 = u20.new()

    if a1.form_definition ~= nil then
        v1.form_definition = u19.CustomFormDefinitionData.jsonDecode(a1.form_definition)
    end

    if a1.formDefinition ~= nil then
        v1.form_definition = u19.CustomFormDefinitionData.jsonDecode(a1.formDefinition)
    end

    if a1.viewer_response ~= nil then
        v1.viewer_response = u19.CustomFormResponseData.jsonDecode(a1.viewer_response)
    end

    if a1.viewerResponse ~= nil then
        v1.viewer_response = u19.CustomFormResponseData.jsonDecode(a1.viewerResponse)
    end

    if a1.results ~= nil then
        v1.results = u19.CustomFormResultsData.jsonDecode(a1.results)
    end

    if a1.is_editable ~= nil then
        v1.is_editable = a1.is_editable
    end

    if a1.isEditable ~= nil then
        v1.is_editable = a1.isEditable
    end

    if a1.disabled_message ~= nil then
        v1.disabled_message = a1.disabled_message
    end

    if a1.disabledMessage ~= nil then
        v1.disabled_message = a1.disabledMessage
    end

    return v1
end

u20.descriptor = {name = "CustomFormData", fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormData"}
u19.CustomFormData = u20

typeRegistry.default:register(u19.CustomFormData)

local u32 = {}
u32.__index = u32

function u32.new(a1) -- Line: 503; upvalues: u32 (val); types: a1: table?
    local v1 = {
        form_id = if a1 == nil then "" else if a1.form_id ~= nil then a1.form_id else "",
    }
    v1.title = if a1 == nil then nil else if a1.title ~= nil then a1.title else nil
    v1.description = if a1 == nil then
        nil
    else
        if a1.description ~= nil then a1.description else nil
    v1.sections = if a1 == nil then {} else if a1.sections ~= nil then a1.sections else {}

    return (setmetatable(v1, u32))
end

function u32:encode() -- Line: 512; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.form_id ~= nil and self.form_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.form_id)
        v3 = v1
        v4 = v2
    end

    if self.title ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.title)
        v3 = v1
        v4 = v2
    end

    if self.description ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.description)
        v3 = v1
        v4 = v2
    end

    if self.sections ~= nil and #self.sections > 0 then
        local v5, v6, v7

        for i, j in self.sections do
            v6 = j:encode()
            v7, v5 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
            v7, v5 = proto.writeBuffer(v7, v5, v6, buffer.len(v6))
            v3 = v7
            v4 = v5
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u32.decode(a1) -- Line: 544; upvalues: u32 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u32.new()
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
            v6.form_id = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.title = buffer.tostring(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.description = buffer.tostring(v4)
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.sections, (u19.CustomFormSectionData.decode(v4)))
        end
    end

    return v6
end

function u32:jsonEncode() -- Line: 602
    local v1 = {}

    if self.form_id ~= nil and self.form_id ~= "" then
        v1.formId = self.form_id
    end

    if self.title ~= nil then
        v1.title = self.title
    end

    if self.description ~= nil then
        v1.description = self.description
    end

    if self.sections ~= nil then
        local v2 = #self.sections

        if v2 > 0 then
            v2 = {}

            for i, j in self.sections do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.sections = v2
        end
    end

    return v1
end

function u32.jsonDecode(a1) -- Line: 628; upvalues: u32 (val), u19 (val); types: a1: table
    local v1 = u32.new()

    if a1.form_id ~= nil then
        v1.form_id = a1.form_id
    end

    if a1.formId ~= nil then
        v1.form_id = a1.formId
    end

    if a1.title ~= nil then
        v1.title = a1.title
    end

    if a1.description ~= nil then
        v1.description = a1.description
    end

    if a1.sections ~= nil then
        local v2 = {}

        for i, j in a1.sections do
            table.insert(v2, (u19.CustomFormSectionData.jsonDecode(j)))
        end

        v1.sections = v2
    end

    return v1
end

u32.descriptor = {
    name = "CustomFormDefinitionData",
    fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormDefinitionData",
}
u19.CustomFormDefinitionData = u32

typeRegistry.default:register(u19.CustomFormDefinitionData)

local u44 = {}
u44.__index = u44

function u44.new(a1) -- Line: 673; upvalues: u44 (val); types: a1: table?
    local v1 = {id = if a1 == nil then "" else if a1.id ~= nil then a1.id else ""}
    v1.header = if a1 == nil then nil else if a1.header ~= nil then a1.header else nil
    v1.fields = if a1 == nil then {} else if a1.fields ~= nil then a1.fields else {}

    return (setmetatable(v1, u44))
end

function u44:encode() -- Line: 681; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.id ~= nil and self.id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.id)
        v3 = v1
        v4 = v2
    end

    if self.header ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.header)
        v3 = v1
        v4 = v2
    end

    if self.fields ~= nil and #self.fields > 0 then
        local v5, v6, v7

        for i, j in self.fields do
            v6 = j:encode()
            v7, v5 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
            v7, v5 = proto.writeBuffer(v7, v5, v6, buffer.len(v6))
            v3 = v7
            v4 = v5
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u44.decode(a1) -- Line: 708; upvalues: u44 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u44.new()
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
            v6.id = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.header = buffer.tostring(v4)
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.fields, (u19.CustomFormFieldData.decode(v4)))
        end
    end

    return v6
end

function u44:jsonEncode() -- Line: 761
    local v1 = {}

    if self.id ~= nil and self.id ~= "" then
        v1.id = self.id
    end

    if self.header ~= nil then
        v1.header = self.header
    end

    if self.fields ~= nil then
        local v2 = #self.fields

        if v2 > 0 then
            v2 = {}

            for i, j in self.fields do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.fields = v2
        end
    end

    return v1
end

function u44.jsonDecode(a1) -- Line: 783; upvalues: u44 (val), u19 (val); types: a1: table
    local v1 = u44.new()

    if a1.id ~= nil then
        v1.id = a1.id
    end

    if a1.header ~= nil then
        v1.header = a1.header
    end

    if a1.fields ~= nil then
        local v2 = {}

        for i, j in a1.fields do
            table.insert(v2, (u19.CustomFormFieldData.jsonDecode(j)))
        end

        v1.fields = v2
    end

    return v1
end

u44.descriptor = {
    name = "CustomFormSectionData",
    fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormSectionData",
}
u19.CustomFormSectionData = u44

typeRegistry.default:register(u19.CustomFormSectionData)

local u56 = {}
u56.__index = u56

function u56.new(a1) -- Line: 820; upvalues: u19 (val), u56 (val); types: a1: table?
    local v1 = {
        field_id = if a1 == nil then "" else if a1.field_id ~= nil then a1.field_id else "",
    }
    local field_type = if a1 == nil then
        assert(u19.CustomFormFieldType.fromNumber(0), "Enum has no 0 default")
    else
        if a1.field_type ~= nil then
            a1.field_type
        else
            assert(u19.CustomFormFieldType.fromNumber(0), "Enum has no 0 default")
    v1.field_type = field_type
    v1.label = if a1 == nil then nil else if a1.label ~= nil then a1.label else nil
    v1.options = if a1 == nil then {} else if a1.options ~= nil then a1.options else {}

    return (setmetatable(v1, u56))
end

function u56:encode() -- Line: 831; upvalues: proto (val), u19 (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.field_id ~= nil and self.field_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.field_id)
        v3 = v1
        v4 = v2
    end

    if self.field_type ~= nil then
        if self.field_type == nil then
            if self.field_type ~= u19.CustomFormFieldType.fromNumber(0) then
                v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
                v1, v2 = proto.writeVarInt(v1, v2, u19.CustomFormFieldType.toNumber(self.field_type))
                v3 = v1
                v4 = v2
            end
        elseif self.field_type ~= 0
            or self.field_type ~= u19.CustomFormFieldType.fromNumber(0) then
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.CustomFormFieldType.toNumber(self.field_type))
            v3 = v1
            v4 = v2
        end
    end

    if self.label ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.label)
        v3 = v1
        v4 = v2
    end

    if self.options ~= nil and #self.options > 0 then
        local v5, v6, v7

        for i, j in self.options do
            v6 = j:encode()
            v7, v5 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
            v7, v5 = proto.writeBuffer(v7, v5, v6, buffer.len(v6))
            v3 = v7
            v4 = v5
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u56.decode(a1) -- Line: 870; upvalues: u56 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u56.new()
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
                v6.field_id = buffer.tostring(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.label = buffer.tostring(v4)
            elseif v1 ~= 4 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.options, (u19.CustomFormOptionData.decode(v4)))
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.field_type = u19.CustomFormFieldType.fromNumber(v3) or v3
        end
    end

    return v6
end

function u56:jsonEncode() -- Line: 928; upvalues: u19 (val)
    local v1 = {}

    if self.field_id ~= nil and self.field_id ~= "" then
        v1.fieldId = self.field_id
    end

    if self.field_type ~= nil then
        local field_type_2

        if self.field_type == nil then
            if self.field_type ~= u19.CustomFormFieldType.fromNumber(0) then
                field_type_2 = if typeof(self.field_type) ~= "number" then
                    u19.CustomFormFieldType.toNumber(self.field_type)
                else
                    self.field_type
                v1.fieldType = field_type_2
            end
        elseif self.field_type ~= 0
            or self.field_type ~= u19.CustomFormFieldType.fromNumber(0) then
            field_type_2 = if typeof(self.field_type) ~= "number" then
                u19.CustomFormFieldType.toNumber(self.field_type)
            else
                self.field_type
            v1.fieldType = field_type_2
        end
    end

    if self.label ~= nil then
        v1.label = self.label
    end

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

function u56.jsonDecode(a1) -- Line: 962; upvalues: u56 (val), u19 (val); types: a1: table
    local v1 = u56.new()

    if a1.field_id ~= nil then
        v1.field_id = a1.field_id
    end

    if a1.fieldId ~= nil then
        v1.field_id = a1.fieldId
    end

    if a1.field_type ~= nil then
        local field_type_2 = if typeof(a1.field_type) ~= "number" then
            u19.CustomFormFieldType.fromName(a1.field_type) or a1.field_type
        else
            u19.CustomFormFieldType.fromNumber(a1.field_type) or a1.field_type
        v1.field_type = field_type_2
    end

    if a1.fieldType ~= nil then
        local fieldType_2 = if typeof(a1.fieldType) ~= "number" then
            u19.CustomFormFieldType.fromName(a1.fieldType) or a1.fieldType
        else
            u19.CustomFormFieldType.fromNumber(a1.fieldType) or a1.fieldType
        v1.field_type = fieldType_2
    end

    if a1.label ~= nil then
        v1.label = a1.label
    end

    if a1.options ~= nil then
        local v2 = {}

        for i, j in a1.options do
            table.insert(v2, (u19.CustomFormOptionData.jsonDecode(j)))
        end

        v1.options = v2
    end

    return v1
end

u56.descriptor = {name = "CustomFormFieldData", fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormFieldData"}
u19.CustomFormFieldData = u56

typeRegistry.default:register(u19.CustomFormFieldData)

local u68 = {}
u68.__index = u68

function u68.new(a1) -- Line: 1015; upvalues: u68 (val); types: a1: table?
    local v1 = {
        option_id = if a1 == nil then "" else if a1.option_id ~= nil then a1.option_id else "",
    }
    v1.label = if a1 == nil then "" else if a1.label ~= nil then a1.label else ""

    return (setmetatable(v1, u68))
end

function u68:encode() -- Line: 1022; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.option_id ~= nil and self.option_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.option_id)
        v3 = v1
        v4 = v2
    end

    if self.label ~= nil and self.label ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.label)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u68.decode(a1) -- Line: 1041; upvalues: u68 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u68.new()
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
            v6.option_id = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.label = buffer.tostring(v4)
        end
    end

    return v6
end

function u68:jsonEncode() -- Line: 1089
    local v1 = {}

    if self.option_id ~= nil and self.option_id ~= "" then
        v1.optionId = self.option_id
    end

    if self.label ~= nil and self.label ~= "" then
        v1.label = self.label
    end

    return v1
end

function u68.jsonDecode(a1) -- Line: 1103; upvalues: u68 (val); types: a1: table
    local v1 = u68.new()

    if a1.option_id ~= nil then
        v1.option_id = a1.option_id
    end

    if a1.optionId ~= nil then
        v1.option_id = a1.optionId
    end

    if a1.label ~= nil then
        v1.label = a1.label
    end

    return v1
end

u68.descriptor = {name = "CustomFormOptionData", fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormOptionData"}
u19.CustomFormOptionData = u68

typeRegistry.default:register(u19.CustomFormOptionData)

local u80 = {}
u80.__index = u80

function u80.new(a1) -- Line: 1135; upvalues: u80 (val); types: a1: table?
    return (setmetatable(
        {
            answers = if a1 == nil then {} else if a1.answers ~= nil then a1.answers else {},
        },
        u80
    ))
end

function u80:encode() -- Line: 1141; upvalues: proto (val)
    local v1 = buffer.create(0)
    local v2 = 0

    if self.answers ~= nil and #self.answers > 0 then
        local v3, v4, v5

        for i, j in self.answers do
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

function u80.decode(a1) -- Line: 1158; upvalues: u80 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u80.new()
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

            table.insert(v5.answers, (u19.CustomFormAnswerData.decode(v3)))
        end
    end

    return v5
end

function u80:jsonEncode() -- Line: 1201
    local v1 = {}

    if self.answers ~= nil then
        local v2 = #self.answers

        if v2 > 0 then
            v2 = {}

            for i, j in self.answers do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.answers = v2
        end
    end

    return v1
end

function u80.jsonDecode(a1) -- Line: 1215; upvalues: u80 (val), u19 (val); types: a1: table
    local v1 = u80.new()

    if a1.answers ~= nil then
        local v2 = {}

        for i, j in a1.answers do
            table.insert(v2, (u19.CustomFormAnswerData.jsonDecode(j)))
        end

        v1.answers = v2
    end

    return v1
end

u80.descriptor = {
    name = "CustomFormResponseData",
    fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormResponseData",
}
u19.CustomFormResponseData = u80

typeRegistry.default:register(u19.CustomFormResponseData)

local u92 = {}
u92.__index = u92

function u92.new(a1) -- Line: 1244; upvalues: u92 (val); types: a1: table?
    local v1 = {
        field_id = if a1 == nil then "" else if a1.field_id ~= nil then a1.field_id else "",
    }
    v1.option_ids = if a1 == nil then {} else if a1.option_ids ~= nil then a1.option_ids else {}

    return (setmetatable(v1, u92))
end

function u92:encode() -- Line: 1251; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.field_id ~= nil and self.field_id ~= "" then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v1, v4 = proto.writeString(v1, v4, self.field_id)
        v2 = v1
        v3 = v4
    end

    if self.option_ids ~= nil and #self.option_ids > 0 then
        local v5, v6

        for i, j in self.option_ids do
            v5, v6 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v5, v6 = proto.writeString(v5, v6, j)
            v2 = v5
            v3 = v6
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u92.decode(a1) -- Line: 1272; upvalues: u92 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u92.new()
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
            v6.field_id = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.option_ids, (buffer.tostring(v4)))
        end
    end

    return v6
end

function u92:jsonEncode() -- Line: 1320
    local v1 = {}

    if self.field_id ~= nil and self.field_id ~= "" then
        v1.fieldId = self.field_id
    end

    if self.option_ids ~= nil then
        local v2 = #self.option_ids

        if v2 > 0 then
            v2 = {}

            for i, j in self.option_ids do
                table.insert(v2, j)
            end

            v1.optionIds = v2
        end
    end

    return v1
end

function u92.jsonDecode(a1) -- Line: 1338; upvalues: u92 (val); types: a1: table
    local v1
    local v2 = u92.new()

    if a1.field_id ~= nil then
        v2.field_id = a1.field_id
    end

    if a1.fieldId ~= nil then
        v2.field_id = a1.fieldId
    end

    if a1.option_ids ~= nil then
        v1 = {}

        for i, j in a1.option_ids do
            table.insert(v1, j)
        end

        v2.option_ids = v1
    end

    if a1.optionIds ~= nil then
        v1 = {}

        for k, n in a1.optionIds do
            table.insert(v1, n)
        end

        v2.option_ids = v1
    end

    return v2
end

u92.descriptor = {name = "CustomFormAnswerData", fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormAnswerData"}
u19.CustomFormAnswerData = u92

typeRegistry.default:register(u19.CustomFormAnswerData)

local u104 = {}
u104.__index = u104

function u104.new(a1) -- Line: 1384; upvalues: u104 (val); types: a1: table?
    local v1 = {
        total_responses = if a1 == nil then 0 else if a1.total_responses ~= nil then a1.total_responses else 0,
    }
    v1.field_results = if a1 == nil then
        {}
    else
        if a1.field_results ~= nil then a1.field_results else {}

    return (setmetatable(v1, u104))
end

function u104:encode() -- Line: 1391; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.total_responses ~= nil and self.total_responses ~= 0 then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
        v1, v4 = proto.writeVarInt(v1, v4, self.total_responses)
        v2 = v1
        v3 = v4
    end

    if self.field_results ~= nil and #self.field_results > 0 then
        local v5, v6, v7

        for i, j in self.field_results do
            v6 = j:encode()
            v7, v5 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v7, v5 = proto.writeBuffer(v7, v5, v6, buffer.len(v6))
            v2 = v7
            v3 = v5
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u104.decode(a1) -- Line: 1413; upvalues: u104 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u104.new()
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

                table.insert(v6.field_results, (u19.CustomFormFieldResultData.decode(v4)))
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.total_responses = v4
        end
    end

    return v6
end

function u104:jsonEncode() -- Line: 1461
    local v1 = {}

    if self.total_responses ~= nil and self.total_responses ~= 0 then
        v1.totalResponses = self.total_responses
    end

    if self.field_results ~= nil then
        local v2 = #self.field_results

        if v2 > 0 then
            v2 = {}

            for i, j in self.field_results do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.fieldResults = v2
        end
    end

    return v1
end

function u104.jsonDecode(a1) -- Line: 1479; upvalues: u104 (val), u19 (val); types: a1: table
    local v1
    local v2 = u104.new()

    if a1.total_responses ~= nil then
        v2.total_responses = a1.total_responses
    end

    if a1.totalResponses ~= nil then
        v2.total_responses = a1.totalResponses
    end

    if a1.field_results ~= nil then
        v1 = {}

        for i, j in a1.field_results do
            table.insert(v1, (u19.CustomFormFieldResultData.jsonDecode(j)))
        end

        v2.field_results = v1
    end

    if a1.fieldResults ~= nil then
        v1 = {}

        for k, n in a1.fieldResults do
            table.insert(v1, (u19.CustomFormFieldResultData.jsonDecode(n)))
        end

        v2.field_results = v1
    end

    return v2
end

u104.descriptor = {
    name = "CustomFormResultsData",
    fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormResultsData",
}
u19.CustomFormResultsData = u104

typeRegistry.default:register(u19.CustomFormResultsData)

local u116 = {}
u116.__index = u116

function u116.new(a1) -- Line: 1525; upvalues: u116 (val); types: a1: table?
    local v1 = {
        field_id = if a1 == nil then "" else if a1.field_id ~= nil then a1.field_id else "",
    }
    v1.option_results = if a1 == nil then
        {}
    else
        if a1.option_results ~= nil then a1.option_results else {}

    return (setmetatable(v1, u116))
end

function u116:encode() -- Line: 1534; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.field_id ~= nil and self.field_id ~= "" then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v1, v4 = proto.writeString(v1, v4, self.field_id)
        v2 = v1
        v3 = v4
    end

    if self.option_results ~= nil and #self.option_results > 0 then
        local v5, v6, v7

        for i, j in self.option_results do
            v6 = j:encode()
            v7, v5 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v7, v5 = proto.writeBuffer(v7, v5, v6, buffer.len(v6))
            v2 = v7
            v3 = v5
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u116.decode(a1) -- Line: 1556; upvalues: u116 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u116.new()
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
            v6.field_id = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.option_results, (u19.CustomFormOptionResultData.decode(v4)))
        end
    end

    return v6
end

function u116:jsonEncode() -- Line: 1604
    local v1 = {}

    if self.field_id ~= nil and self.field_id ~= "" then
        v1.fieldId = self.field_id
    end

    if self.option_results ~= nil then
        local v2 = #self.option_results

        if v2 > 0 then
            v2 = {}

            for i, j in self.option_results do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.optionResults = v2
        end
    end

    return v1
end

function u116.jsonDecode(a1) -- Line: 1622; upvalues: u116 (val), u19 (val); types: a1: table
    local v1
    local v2 = u116.new()

    if a1.field_id ~= nil then
        v2.field_id = a1.field_id
    end

    if a1.fieldId ~= nil then
        v2.field_id = a1.fieldId
    end

    if a1.option_results ~= nil then
        v1 = {}

        for i, j in a1.option_results do
            table.insert(v1, (u19.CustomFormOptionResultData.jsonDecode(j)))
        end

        v2.option_results = v1
    end

    if a1.optionResults ~= nil then
        v1 = {}

        for k, n in a1.optionResults do
            table.insert(v1, (u19.CustomFormOptionResultData.jsonDecode(n)))
        end

        v2.option_results = v1
    end

    return v2
end

u116.descriptor = {
    name = "CustomFormFieldResultData",
    fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormFieldResultData",
}
u19.CustomFormFieldResultData = u116

typeRegistry.default:register(u19.CustomFormFieldResultData)

local u128 = {}
u128.__index = u128

function u128.new(a1) -- Line: 1668; upvalues: u128 (val); types: a1: table?
    local v1 = {
        option_id = if a1 == nil then "" else if a1.option_id ~= nil then a1.option_id else "",
    }
    v1.vote_count = if a1 == nil then 0 else if a1.vote_count ~= nil then a1.vote_count else 0
    v1.percentage = if a1 == nil then 0 else if a1.percentage ~= nil then a1.percentage else 0

    return (setmetatable(v1, u128))
end

function u128:encode() -- Line: 1678; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.option_id ~= nil and self.option_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.option_id)
        v3 = v1
        v4 = v2
    end

    if self.vote_count ~= nil and self.vote_count ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.vote_count)
        v3 = v1
        v4 = v2
    end

    if self.percentage ~= nil and self.percentage ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.percentage)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u128.decode(a1) -- Line: 1702; upvalues: u128 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u128.new()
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
                v6.option_id = buffer.tostring(v4)
            end
        elseif v1 == 2 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.vote_count = v4
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.percentage = v4
        end
    end

    return v6
end

function u128:jsonEncode() -- Line: 1755
    local v1 = {}

    if self.option_id ~= nil and self.option_id ~= "" then
        v1.optionId = self.option_id
    end

    if self.vote_count ~= nil and self.vote_count ~= 0 then
        v1.voteCount = self.vote_count
    end

    if self.percentage ~= nil and self.percentage ~= 0 then
        v1.percentage = self.percentage
    end

    return v1
end

function u128.jsonDecode(a1) -- Line: 1773; upvalues: u128 (val); types: a1: table
    local v1 = u128.new()

    if a1.option_id ~= nil then
        v1.option_id = a1.option_id
    end

    if a1.optionId ~= nil then
        v1.option_id = a1.optionId
    end

    if a1.vote_count ~= nil then
        v1.vote_count = a1.vote_count
    end

    if a1.voteCount ~= nil then
        v1.vote_count = a1.voteCount
    end

    if a1.percentage ~= nil then
        v1.percentage = a1.percentage
    end

    return v1
end

u128.descriptor = {
    name = "CustomFormOptionResultData",
    fullName = "roblox.apppageplatform.shared.v1beta1.CustomFormOptionResultData",
}
u19.CustomFormOptionResultData = u128

typeRegistry.default:register(u19.CustomFormOptionResultData)

u19.CustomFormFieldType = {
    fromNumber = function(a1) -- Line: 1810; types: a1: number
        if a1 == 0 then
            return "CUSTOM_FORM_FIELD_TYPE_INVALID"
        end

        if a1 == 1 then
            return "CUSTOM_FORM_FIELD_TYPE_RADIO"
        end

        if a1 == 2 then
            return "CUSTOM_FORM_FIELD_TYPE_CHECKBOX"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 1822
        if a1 == "CUSTOM_FORM_FIELD_TYPE_INVALID" then
            return 0
        end

        if a1 == "CUSTOM_FORM_FIELD_TYPE_RADIO" then
            return 1
        end

        if a1 == "CUSTOM_FORM_FIELD_TYPE_CHECKBOX" then
            return 2
        end

        return a1
    end,
    fromName = function(a1) -- Line: 1834; types: a1: string
        if a1 == "CUSTOM_FORM_FIELD_TYPE_INVALID" then
            return "CUSTOM_FORM_FIELD_TYPE_INVALID"
        end

        if a1 == "CUSTOM_FORM_FIELD_TYPE_RADIO" then
            return "CUSTOM_FORM_FIELD_TYPE_RADIO"
        end

        if a1 == "CUSTOM_FORM_FIELD_TYPE_CHECKBOX" then
            return "CUSTOM_FORM_FIELD_TYPE_CHECKBOX"
        end

        return nil
    end,
}

return {
    CustomFormData = u19.CustomFormData,
    CustomFormDefinitionData = u19.CustomFormDefinitionData,
    CustomFormSectionData = u19.CustomFormSectionData,
    CustomFormFieldData = u19.CustomFormFieldData,
    CustomFormOptionData = u19.CustomFormOptionData,
    CustomFormResponseData = u19.CustomFormResponseData,
    CustomFormAnswerData = u19.CustomFormAnswerData,
    CustomFormResultsData = u19.CustomFormResultsData,
    CustomFormFieldResultData = u19.CustomFormFieldResultData,
    CustomFormOptionResultData = u19.CustomFormOptionResultData,
    CustomFormFieldType = u19.CustomFormFieldType,
}