-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.prompts.v1beta1.prompts
-- Decompile time: 52.38 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities)
local hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content)
local page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
local template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
local u56 = {}
u56.__index = u56

function u56.new(a1) -- Line: 310; upvalues: u56 (val); types: a1: table?
    local v1 = {
        parameters = if a1 == nil then {} else if a1.parameters ~= nil then a1.parameters else {},
    }
    v1.translations = if a1 == nil then
        {}
    else
        if a1.translations ~= nil then a1.translations else {}

    return (setmetatable(v1, u56))
end

function u56:encode() -- Line: 317; upvalues: proto (val)
    local v1, v2, v3, v4
    local v5 = buffer.create(0)
    local v6 = 0

    if self.parameters ~= nil and next(self.parameters) ~= nil then
        for i, j in self.parameters do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i)
            v1, v2 = proto.writeTag(v1, v2, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, j)
            v3 = v1
            v4 = v2
            v1, v2 = proto.writeTag(v5, v6, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeBuffer(v1, v2, v3, v4)
            v5 = v1
            v6 = v2
        end
    end

    if self.translations ~= nil and next(self.translations) ~= nil then
        for k, n in self.translations do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, k)
            v1, v2 = proto.writeTag(v1, v2, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, n)
            v3 = v1
            v4 = v2
            v1, v2 = proto.writeTag(v5, v6, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeBuffer(v1, v2, v3, v4)
            v5 = v1
            v6 = v2
        end
    end

    local v7 = buffer.create(v6)
    buffer.copy(v7, 0, v5, 0, v6)

    return v7
end

function u56.decode(a1) -- Line: 352; upvalues: u56 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u56.new()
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
            v4 = u19.CustomPrompt_ParametersEntry.decode(v4)
            v6.parameters[v4.key or ""] = v4.value or ""
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.CustomPrompt_TranslationsEntry.decode(v4)
            v6.translations[v4.key or ""] = v4.value or ""
        end
    end

    return v6
end

function u56:jsonEncode() -- Line: 414
    local v1
    local v2 = {}

    if self.parameters ~= nil and next(self.parameters) ~= nil then
        v1 = {}

        for i, j in self.parameters do
            v1[i] = j
        end

        v2.parameters = v1
    end

    if self.translations ~= nil and next(self.translations) ~= nil then
        v1 = {}

        for k, n in self.translations do
            v1[k] = n
        end

        v2.translations = v1
    end

    return v2
end

function u56.jsonDecode(a1) -- Line: 436; upvalues: u56 (val); types: a1: table
    local v1
    local v2 = u56.new()

    if a1.parameters ~= nil then
        v1 = {}

        for i, j in a1.parameters do
            v1[i] = j
        end

        v2.parameters = v1
    end

    if a1.translations ~= nil then
        v1 = {}

        for k, n in a1.translations do
            v1[k] = n
        end

        v2.translations = v1
    end

    return v2
end

u56.descriptor = {name = "CustomPrompt", fullName = "roblox.apppageplatform.prompts.v1beta1.CustomPrompt"}
u19.CustomPrompt = u56

typeRegistry.default:register(u19.CustomPrompt)

local u68 = {}
u68.__index = u68

function u68.new(a1) -- Line: 474; upvalues: u68 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u68))
end

function u68:encode() -- Line: 483; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil and self.value ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.value)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u68.decode(a1) -- Line: 502; upvalues: u68 (val), proto (val); types: a1: buffer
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
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = buffer.tostring(v4)
        end
    end

    return v6
end

function u68:jsonEncode() -- Line: 550
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u68.jsonDecode(a1) -- Line: 564; upvalues: u68 (val); types: a1: table
    local v1 = u68.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u68.descriptor = {
    name = "CustomPrompt_ParametersEntry",
    fullName = "roblox.apppageplatform.prompts.v1beta1.ParametersEntry",
}
u19.CustomPrompt_ParametersEntry = u68

typeRegistry.default:register(u19.CustomPrompt_ParametersEntry)

local u80 = {}
u80.__index = u80

function u80.new(a1) -- Line: 592; upvalues: u80 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u80))
end

function u80:encode() -- Line: 601; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil and self.value ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.value)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u80.decode(a1) -- Line: 620; upvalues: u80 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u80.new()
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
            v6.value = buffer.tostring(v4)
        end
    end

    return v6
end

function u80:jsonEncode() -- Line: 668
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u80.jsonDecode(a1) -- Line: 682; upvalues: u80 (val); types: a1: table
    local v1 = u80.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u80.descriptor = {
    name = "CustomPrompt_TranslationsEntry",
    fullName = "roblox.apppageplatform.prompts.v1beta1.TranslationsEntry",
}
u19.CustomPrompt_TranslationsEntry = u80

typeRegistry.default:register(u19.CustomPrompt_TranslationsEntry)

local u92 = {}
u92.__index = u92

function u92.new(a1) -- Line: 710; upvalues: u92 (val); types: a1: table?
    local v1 = {
        entry_points = if a1 == nil then {} else if a1.entry_points ~= nil then a1.entry_points else {},
    }
    v1.deeplink_detected = if a1 == nil then
        false
    else
        if a1.deeplink_detected ~= nil then a1.deeplink_detected else false
    v1.prompt_styles = if a1 == nil then
        {}
    else
        if a1.prompt_styles ~= nil then a1.prompt_styles else {}
    v1.client_attributes = if a1 == nil then
        {}
    else
        if a1.client_attributes ~= nil then a1.client_attributes else {}
    v1.client_capabilities = if a1 == nil then
        nil
    else
        if a1.client_capabilities ~= nil then a1.client_capabilities else nil

    return (setmetatable(v1, u92))
end

function u92:encode() -- Line: 724; upvalues: proto (val)
    local v1, v2, v3, v4
    local v5 = buffer.create(0)
    local v6 = 0

    if self.entry_points ~= nil and #self.entry_points > 0 then
        for i, j in self.entry_points do
            v3, v4 = proto.writeTag(v5, v6, 1, proto.wireTypes.lengthDelimited)
            v3, v4 = proto.writeString(v3, v4, j)
            v5 = v3
            v6 = v4
        end
    end

    if self.deeplink_detected then
        v1, v2 = proto.writeTag(v5, v6, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.deeplink_detected then 0 else 1)
        v5 = v1
        v6 = v2
    end

    if self.prompt_styles ~= nil and #self.prompt_styles > 0 then
        for k, n in self.prompt_styles do
            v3, v4 = proto.writeTag(v5, v6, 3, proto.wireTypes.lengthDelimited)
            v3, v4 = proto.writeString(v3, v4, n)
            v5 = v3
            v6 = v4
        end
    end

    if self.client_attributes ~= nil and next(self.client_attributes) ~= nil then
        local v7, v8

        for m, i5 in self.client_attributes do
            v7, v8 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v7, v8 = proto.writeString(v7, v8, m)
            v7, v8 = proto.writeTag(v7, v8, 2, proto.wireTypes.lengthDelimited)
            v7, v8 = proto.writeString(v7, v8, i5)
            v3 = v7
            v4 = v8
            v7, v8 = proto.writeTag(v5, v6, 4, proto.wireTypes.lengthDelimited)
            v7, v8 = proto.writeBuffer(v7, v8, v3, v4)
            v5 = v7
            v6 = v8
        end
    end

    if self.client_capabilities ~= nil then
        local v9
        v1 = self.client_capabilities:encode()
        v2, v9 = proto.writeTag(v5, v6, 5, proto.wireTypes.lengthDelimited)
        v2, v9 = proto.writeBuffer(v2, v9, v1, buffer.len(v1))
        v5 = v2
        v6 = v9
    end

    v1 = buffer.create(v6)
    buffer.copy(v1, 0, v5, 0, v6)

    return v1
end

function u92.decode(a1)
    -- Line: 771
    -- upvalues: u92 (val), proto (val), u19 (val), client_capabilities (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u92.new()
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

                table.insert(v6.entry_points, (buffer.tostring(v4)))
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.prompt_styles, (buffer.tostring(v4)))
            elseif v1 == 4 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v4 = u19.GetEligiblePromptsRequest_ClientAttributesEntry.decode(v4)
                v6.client_attributes[v4.key or ""] = v4.value or ""
            elseif v1 ~= 5 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.client_capabilities = client_capabilities.ClientCapabilities.decode(v4)
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.deeplink_detected = v4
        end
    end

    return v6
end

function u92:jsonEncode() -- Line: 842
    local v1
    local v2 = {}

    if self.entry_points ~= nil then
        v1 = #self.entry_points

        if v1 > 0 then
            v1 = {}

            for i, j in self.entry_points do
                table.insert(v1, j)
            end

            v2.entryPoints = v1
        end
    end

    if self.deeplink_detected then
        v2.deeplinkDetected = self.deeplink_detected
    end

    if self.prompt_styles ~= nil then
        v1 = #self.prompt_styles

        if v1 > 0 then
            v1 = {}

            for k, n in self.prompt_styles do
                table.insert(v1, n)
            end

            v2.promptStyles = v1
        end
    end

    if self.client_attributes ~= nil and next(self.client_attributes) ~= nil then
        v1 = {}

        for m, i5 in self.client_attributes do
            v1[m] = i5
        end

        v2.clientAttributes = v1
    end

    if self.client_capabilities ~= nil then
        v2.clientCapabilities = self.client_capabilities:jsonEncode()
    end

    return v2
end

function u92.jsonDecode(a1) -- Line: 880; upvalues: u92 (val), client_capabilities (val); types: a1: table
    local v1
    local v2 = u92.new()

    if a1.entry_points ~= nil then
        v1 = {}

        for i, j in a1.entry_points do
            table.insert(v1, j)
        end

        v2.entry_points = v1
    end

    if a1.entryPoints ~= nil then
        v1 = {}

        for k, n in a1.entryPoints do
            table.insert(v1, n)
        end

        v2.entry_points = v1
    end

    if a1.deeplink_detected ~= nil then
        v2.deeplink_detected = a1.deeplink_detected
    end

    if a1.deeplinkDetected ~= nil then
        v2.deeplink_detected = a1.deeplinkDetected
    end

    if a1.prompt_styles ~= nil then
        v1 = {}

        for m, i5 in a1.prompt_styles do
            table.insert(v1, i5)
        end

        v2.prompt_styles = v1
    end

    if a1.promptStyles ~= nil then
        v1 = {}

        for i6, i7 in a1.promptStyles do
            table.insert(v1, i7)
        end

        v2.prompt_styles = v1
    end

    if a1.client_attributes ~= nil then
        v1 = {}

        for i8, i9 in a1.client_attributes do
            v1[i8] = i9
        end

        v2.client_attributes = v1
    end

    if a1.clientAttributes ~= nil then
        v1 = {}

        for i10, i11 in a1.clientAttributes do
            v1[i10] = i11
        end

        v2.client_attributes = v1
    end

    if a1.client_capabilities ~= nil then
        v2.client_capabilities = client_capabilities.ClientCapabilities.jsonDecode(a1.client_capabilities)
    end

    if a1.clientCapabilities ~= nil then
        v2.client_capabilities = client_capabilities.ClientCapabilities.jsonDecode(a1.clientCapabilities)
    end

    return v2
end

u92.descriptor = {
    name = "GetEligiblePromptsRequest",
    fullName = "roblox.apppageplatform.prompts.v1beta1.GetEligiblePromptsRequest",
}
u19.GetEligiblePromptsRequest = u92

typeRegistry.default:register(u19.GetEligiblePromptsRequest)

local u104 = {}
u104.__index = u104

function u104.new(a1) -- Line: 976; upvalues: u104 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u104))
end

function u104:encode() -- Line: 985; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil and self.value ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.value)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u104.decode(a1) -- Line: 1006; upvalues: u104 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u104.new()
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
            v6.value = buffer.tostring(v4)
        end
    end

    return v6
end

function u104:jsonEncode() -- Line: 1056
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u104.jsonDecode(a1) -- Line: 1072; upvalues: u104 (val); types: a1: table
    local v1 = u104.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u104.descriptor = {
    name = "GetEligiblePromptsRequest_ClientAttributesEntry",
    fullName = "roblox.apppageplatform.prompts.v1beta1.ClientAttributesEntry",
}
u19.GetEligiblePromptsRequest_ClientAttributesEntry = u104

typeRegistry.default:register(u19.GetEligiblePromptsRequest_ClientAttributesEntry)

local u116 = {}
u116.__index = u116

function u116.new(a1) -- Line: 1103; upvalues: u116 (val); types: a1: table?
    local v1 = {
        page_entries = if a1 == nil then {} else if a1.page_entries ~= nil then a1.page_entries else {},
    }
    v1.hydration_data = if a1 == nil then
        nil
    else
        if a1.hydration_data ~= nil then a1.hydration_data else nil
    v1.templates = if a1 == nil then {} else if a1.templates ~= nil then a1.templates else {}
    v1.custom_prompts = if a1 == nil then
        {}
    else
        if a1.custom_prompts ~= nil then a1.custom_prompts else {}
    v1.localized_literals = if a1 == nil then
        {}
    else
        if a1.localized_literals ~= nil then a1.localized_literals else {}

    return (setmetatable(v1, u116))
end

function u116:encode() -- Line: 1115; upvalues: proto (val)
    local v1, v2, v3, v4, v5, v6
    local v7 = buffer.create(0)
    local v8 = 0

    if self.page_entries ~= nil and #self.page_entries > 0 then
        for i, j in self.page_entries do
            v5 = j:encode()
            v6, v1 = proto.writeTag(v7, v8, 1, proto.wireTypes.lengthDelimited)
            v6, v1 = proto.writeBuffer(v6, v1, v5, buffer.len(v5))
            v7 = v6
            v8 = v1
        end
    end

    if self.hydration_data ~= nil then
        v4 = self.hydration_data:encode()
        local v9, v10 = proto.writeTag(v7, v8, 2, proto.wireTypes.lengthDelimited)
        v9, v10 = proto.writeBuffer(v9, v10, v4, buffer.len(v4))
        v7 = v9
        v8 = v10
    end

    if self.templates ~= nil and next(self.templates) ~= nil then
        for k, n in self.templates do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, k)
            v5 = v1
            v1 = n:encode()
            v2, v3 = proto.writeTag(v5, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v5 = v2
            v6 = v3
            v2, v3 = proto.writeTag(v7, v8, 3, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v5, v6)
            v7 = v2
            v8 = v3
        end
    end

    if self.custom_prompts ~= nil and next(self.custom_prompts) ~= nil then
        for m, i5 in self.custom_prompts do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, m)
            v5 = v1
            v1 = i5:encode()
            v2, v3 = proto.writeTag(v5, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v5 = v2
            v6 = v3
            v2, v3 = proto.writeTag(v7, v8, 4, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v5, v6)
            v7 = v2
            v8 = v3
        end
    end

    if self.localized_literals ~= nil and next(self.localized_literals) ~= nil then
        for i6, i7 in self.localized_literals do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i6)
            v1, v2 = proto.writeTag(v1, v2, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i7)
            v5 = v1
            v6 = v2
            v1, v2 = proto.writeTag(v7, v8, 5, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeBuffer(v1, v2, v5, v6)
            v7 = v1
            v8 = v2
        end
    end

    v4 = buffer.create(v8)
    buffer.copy(v4, 0, v7, 0, v8)

    return v4
end

function u116.decode(a1)
    -- Line: 1179
    -- upvalues: u116 (val), proto (val), page_entry_content (val), hydration_content (val), u19 (val)
    -- upvalues: template_entry (val)
    -- types: a1: buffer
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

            table.insert(v6.page_entries, (page_entry_content.UniversalPageEntry.decode(v4)))
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.hydration_data = hydration_content.HydrationContent.decode(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.GetEligiblePromptsResponse_TemplatesEntry.decode(v4)
            v5 = template_entry.TemplateEntry.new()
            v6.templates[v4.key or ""] = v4.value or v5
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.GetEligiblePromptsResponse_CustomPromptsEntry.decode(v4)
            v5 = u19.CustomPrompt.new()
            v6.custom_prompts[v4.key or ""] = v4.value or v5
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.GetEligiblePromptsResponse_LocalizedLiteralsEntry.decode(v4)
            v6.localized_literals[v4.key or ""] = v4.value or ""
        end
    end

    return v6
end

function u116:jsonEncode() -- Line: 1267
    local v1
    local v2 = {}

    if self.page_entries ~= nil then
        v1 = #self.page_entries

        if v1 > 0 then
            v1 = {}

            for i, j in self.page_entries do
                table.insert(v1, (j:jsonEncode()))
            end

            v2.pageEntries = v1
        end
    end

    if self.hydration_data ~= nil then
        v2.hydrationData = self.hydration_data:jsonEncode()
    end

    if self.templates ~= nil and next(self.templates) ~= nil then
        v1 = {}

        for k, n in self.templates do
            v1[k] = (n:jsonEncode())
        end

        v2.templates = v1
    end

    if self.custom_prompts ~= nil and next(self.custom_prompts) ~= nil then
        v1 = {}

        for m, i5 in self.custom_prompts do
            v1[m] = (i5:jsonEncode())
        end

        v2.customPrompts = v1
    end

    if self.localized_literals ~= nil and next(self.localized_literals) ~= nil then
        v1 = {}

        for i6, i7 in self.localized_literals do
            v1[i6] = i7
        end

        v2.localizedLiterals = v1
    end

    return v2
end

function u116.jsonDecode(a1)
    -- Line: 1309
    -- upvalues: u116 (val), page_entry_content (val), hydration_content (val), template_entry (val), u19 (val)
    -- types: a1: table
    local v1
    local v2 = u116.new()

    if a1.page_entries ~= nil then
        v1 = {}

        for i, j in a1.page_entries do
            table.insert(v1, (page_entry_content.UniversalPageEntry.jsonDecode(j)))
        end

        v2.page_entries = v1
    end

    if a1.pageEntries ~= nil then
        v1 = {}

        for k, n in a1.pageEntries do
            table.insert(v1, (page_entry_content.UniversalPageEntry.jsonDecode(n)))
        end

        v2.page_entries = v1
    end

    if a1.hydration_data ~= nil then
        v2.hydration_data = hydration_content.HydrationContent.jsonDecode(a1.hydration_data)
    end

    if a1.hydrationData ~= nil then
        v2.hydration_data = hydration_content.HydrationContent.jsonDecode(a1.hydrationData)
    end

    if a1.templates ~= nil then
        v1 = {}

        for m, i5 in a1.templates do
            v1[m] = (template_entry.TemplateEntry.jsonDecode(i5))
        end

        v2.templates = v1
    end

    if a1.custom_prompts ~= nil then
        v1 = {}

        for i6, i7 in a1.custom_prompts do
            v1[i6] = (u19.CustomPrompt.jsonDecode(i7))
        end

        v2.custom_prompts = v1
    end

    if a1.customPrompts ~= nil then
        v1 = {}

        for i8, i9 in a1.customPrompts do
            v1[i8] = (u19.CustomPrompt.jsonDecode(i9))
        end

        v2.custom_prompts = v1
    end

    if a1.localized_literals ~= nil then
        v1 = {}

        for i10, i11 in a1.localized_literals do
            v1[i10] = i11
        end

        v2.localized_literals = v1
    end

    if a1.localizedLiterals ~= nil then
        v1 = {}

        for i12, i13 in a1.localizedLiterals do
            v1[i12] = i13
        end

        v2.localized_literals = v1
    end

    return v2
end

u116.descriptor = {
    name = "GetEligiblePromptsResponse",
    fullName = "roblox.apppageplatform.prompts.v1beta1.GetEligiblePromptsResponse",
}
u19.GetEligiblePromptsResponse = u116

typeRegistry.default:register(u19.GetEligiblePromptsResponse)

local u128 = {}
u128.__index = u128

function u128.new(a1) -- Line: 1410; upvalues: u128 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u128))
end

function u128:encode() -- Line: 1419; upvalues: proto (val)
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

function u128.decode(a1) -- Line: 1441; upvalues: u128 (val), proto (val), template_entry (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u128.new()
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
            v6.value = template_entry.TemplateEntry.decode(v4)
        end
    end

    return v6
end

function u128:jsonEncode() -- Line: 1491
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u128.jsonDecode(a1) -- Line: 1507; upvalues: u128 (val), template_entry (val); types: a1: table
    local v1 = u128.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = template_entry.TemplateEntry.jsonDecode(a1.value)
    end

    return v1
end

u128.descriptor = {
    name = "GetEligiblePromptsResponse_TemplatesEntry",
    fullName = "roblox.apppageplatform.prompts.v1beta1.TemplatesEntry",
}
u19.GetEligiblePromptsResponse_TemplatesEntry = u128

typeRegistry.default:register(u19.GetEligiblePromptsResponse_TemplatesEntry)

local u140 = {}
u140.__index = u140

function u140.new(a1) -- Line: 1537; upvalues: u140 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u140))
end

function u140:encode() -- Line: 1546; upvalues: proto (val)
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

function u140.decode(a1) -- Line: 1568; upvalues: u140 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u140.new()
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
            v6.value = u19.CustomPrompt.decode(v4)
        end
    end

    return v6
end

function u140:jsonEncode() -- Line: 1618
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u140.jsonDecode(a1) -- Line: 1634; upvalues: u140 (val), u19 (val); types: a1: table
    local v1 = u140.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = u19.CustomPrompt.jsonDecode(a1.value)
    end

    return v1
end

u140.descriptor = {
    name = "GetEligiblePromptsResponse_CustomPromptsEntry",
    fullName = "roblox.apppageplatform.prompts.v1beta1.CustomPromptsEntry",
}
u19.GetEligiblePromptsResponse_CustomPromptsEntry = u140

typeRegistry.default:register(u19.GetEligiblePromptsResponse_CustomPromptsEntry)

local u152 = {}
u152.__index = u152

function u152.new(a1) -- Line: 1665; upvalues: u152 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u152))
end

function u152:encode() -- Line: 1677; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil and self.value ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.value)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u152.decode(a1) -- Line: 1698; upvalues: u152 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u152.new()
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
            v6.value = buffer.tostring(v4)
        end
    end

    return v6
end

function u152:jsonEncode() -- Line: 1748
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u152.jsonDecode(a1) -- Line: 1764; upvalues: u152 (val); types: a1: table
    local v1 = u152.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u152.descriptor = {
    name = "GetEligiblePromptsResponse_LocalizedLiteralsEntry",
    fullName = "roblox.apppageplatform.prompts.v1beta1.LocalizedLiteralsEntry",
}
u19.GetEligiblePromptsResponse_LocalizedLiteralsEntry = u152

typeRegistry.default:register(u19.GetEligiblePromptsResponse_LocalizedLiteralsEntry)

return {
    CustomPrompt = u19.CustomPrompt,
    GetEligiblePromptsRequest = u19.GetEligiblePromptsRequest,
    GetEligiblePromptsResponse = u19.GetEligiblePromptsResponse,
}