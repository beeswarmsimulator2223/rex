-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.settings.v1beta1.settings_page
-- Decompile time: 41.40 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local struct = require(script.Parent.Parent.Parent.Parent.Parent.google.protobuf.struct)
local client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities)
local config_driven_form_data = require(script.Parent.Parent.Parent.shared.v1beta1.config_driven_form_data)
local hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content)
local page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
local template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
local u76 = {}
u76.__index = u76

function u76.new(a1) -- Line: 285; upvalues: u76 (val); types: a1: table?
    local v1 = {
        session_id = if a1 == nil then "" else if a1.session_id ~= nil then a1.session_id else "",
    }
    v1.cached_roblox_component_to_template_id = if a1 == nil then
        {}
    else
        if a1.cached_roblox_component_to_template_id ~= nil then
            a1.cached_roblox_component_to_template_id
        else
            {}
    v1.client_capabilities = if a1 == nil then
        nil
    else
        if a1.client_capabilities ~= nil then a1.client_capabilities else nil

    return (setmetatable(v1, u76))
end

function u76:encode() -- Line: 298; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.session_id ~= nil and self.session_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.session_id)
        v3 = v1
        v4 = v2
    end

    if self.cached_roblox_component_to_template_id ~= nil
        and next(self.cached_roblox_component_to_template_id) ~= nil then
        local v5, v6, v7, v8

        for i, j in self.cached_roblox_component_to_template_id do
            v5, v6 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v5, v6 = proto.writeString(v5, v6, i)
            v5, v6 = proto.writeTag(v5, v6, 2, proto.wireTypes.lengthDelimited)
            v5, v6 = proto.writeString(v5, v6, j)
            v7 = v5
            v8 = v6
            v5, v6 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
            v5, v6 = proto.writeBuffer(v5, v6, v7, v8)
            v3 = v5
            v4 = v6
        end
    end

    if self.client_capabilities ~= nil then
        local v9
        v1 = self.client_capabilities:encode()
        v2, v9 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v2, v9 = proto.writeBuffer(v2, v9, v1, buffer.len(v1))
        v3 = v2
        v4 = v9
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u76.decode(a1)
    -- Line: 334
    -- upvalues: u76 (val), proto (val), u19 (val), client_capabilities (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u76.new()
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
            v6.session_id = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.SettingsPageRequest_CachedRobloxComponentToTemplateIdEntry.decode(v4)
            v6.cached_roblox_component_to_template_id[v4.key or ""] = v4.value or ""
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.client_capabilities = client_capabilities.ClientCapabilities.decode(v4)
        end
    end

    return v6
end

function u76:jsonEncode() -- Line: 396
    local v1 = {}

    if self.session_id ~= nil and self.session_id ~= "" then
        v1.sessionId = self.session_id
    end

    if self.cached_roblox_component_to_template_id ~= nil
        and next(self.cached_roblox_component_to_template_id) ~= nil then
        local v2 = {}

        for i, j in self.cached_roblox_component_to_template_id do
            v2[i] = j
        end

        v1.cachedRobloxComponentToTemplateId = v2
    end

    if self.client_capabilities ~= nil then
        v1.clientCapabilities = self.client_capabilities:jsonEncode()
    end

    return v1
end

function u76.jsonDecode(a1) -- Line: 421; upvalues: u76 (val), client_capabilities (val); types: a1: table
    local v1
    local v2 = u76.new()

    if a1.session_id ~= nil then
        v2.session_id = a1.session_id
    end

    if a1.sessionId ~= nil then
        v2.session_id = a1.sessionId
    end

    if a1.cached_roblox_component_to_template_id ~= nil then
        v1 = {}

        for i, j in a1.cached_roblox_component_to_template_id do
            v1[i] = j
        end

        v2.cached_roblox_component_to_template_id = v1
    end

    if a1.cachedRobloxComponentToTemplateId ~= nil then
        v1 = {}

        for k, n in a1.cachedRobloxComponentToTemplateId do
            v1[k] = n
        end

        v2.cached_roblox_component_to_template_id = v1
    end

    if a1.client_capabilities ~= nil then
        v2.client_capabilities = client_capabilities.ClientCapabilities.jsonDecode(a1.client_capabilities)
    end

    if a1.clientCapabilities ~= nil then
        v2.client_capabilities = client_capabilities.ClientCapabilities.jsonDecode(a1.clientCapabilities)
    end

    return v2
end

u76.descriptor = {name = "SettingsPageRequest", fullName = "roblox.apppageplatform.settings.v1beta1.SettingsPageRequest"}
u19.SettingsPageRequest = u76

typeRegistry.default:register(u19.SettingsPageRequest)

local u88 = {}
u88.__index = u88

function u88.new(a1) -- Line: 482; upvalues: u88 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u88))
end

function u88:encode() -- Line: 494; upvalues: proto (val)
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

function u88.decode(a1) -- Line: 515; upvalues: u88 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u88.new()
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

function u88:jsonEncode() -- Line: 565
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u88.jsonDecode(a1) -- Line: 581; upvalues: u88 (val); types: a1: table
    local v1 = u88.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u88.descriptor = {
    name = "SettingsPageRequest_CachedRobloxComponentToTemplateIdEntry",
    fullName = "roblox.apppageplatform.settings.v1beta1.CachedRobloxComponentToTemplateIdEntry",
}
u19.SettingsPageRequest_CachedRobloxComponentToTemplateIdEntry = u88

typeRegistry.default:register(u19.SettingsPageRequest_CachedRobloxComponentToTemplateIdEntry)

local u100 = {}
u100.__index = u100

function u100.new(a1) -- Line: 612; upvalues: u100 (val); types: a1: table?
    local v1 = {
        page_entries = if a1 == nil then {} else if a1.page_entries ~= nil then a1.page_entries else {},
    }
    v1.hydration_data = if a1 == nil then
        nil
    else
        if a1.hydration_data ~= nil then a1.hydration_data else nil
    v1.templates = if a1 == nil then {} else if a1.templates ~= nil then a1.templates else {}
    v1.localized_literals = if a1 == nil then
        {}
    else
        if a1.localized_literals ~= nil then a1.localized_literals else {}

    return (setmetatable(v1, u100))
end

function u100:encode() -- Line: 621; upvalues: proto (val)
    local v1, v2, v3, v4, v5
    local v6 = buffer.create(0)
    local v7 = 0

    if self.page_entries ~= nil and #self.page_entries > 0 then
        for i, j in self.page_entries do
            v4 = j:encode()
            v5, v1 = proto.writeTag(v6, v7, 1, proto.wireTypes.lengthDelimited)
            v5, v1 = proto.writeBuffer(v5, v1, v4, buffer.len(v4))
            v6 = v5
            v7 = v1
        end
    end

    if self.hydration_data ~= nil then
        v3 = self.hydration_data:encode()
        local v8, v9 = proto.writeTag(v6, v7, 2, proto.wireTypes.lengthDelimited)
        v8, v9 = proto.writeBuffer(v8, v9, v3, buffer.len(v3))
        v6 = v8
        v7 = v9
    end

    if self.templates ~= nil and next(self.templates) ~= nil then
        local v10

        for k, n in self.templates do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, k)
            v4 = v1
            v1 = n:encode()
            v2, v10 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v10 = proto.writeBuffer(v2, v10, v1, buffer.len(v1))
            v4 = v2
            v5 = v10
            v2, v10 = proto.writeTag(v6, v7, 3, proto.wireTypes.lengthDelimited)
            v2, v10 = proto.writeBuffer(v2, v10, v4, v5)
            v6 = v2
            v7 = v10
        end
    end

    if self.localized_literals ~= nil and next(self.localized_literals) ~= nil then
        for m, i5 in self.localized_literals do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, m)
            v1, v2 = proto.writeTag(v1, v2, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i5)
            v4 = v1
            v5 = v2
            v1, v2 = proto.writeTag(v6, v7, 4, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeBuffer(v1, v2, v4, v5)
            v6 = v1
            v7 = v2
        end
    end

    v3 = buffer.create(v7)
    buffer.copy(v3, 0, v6, 0, v7)

    return v3
end

function u100.decode(a1)
    -- Line: 671
    -- upvalues: u100 (val), proto (val), page_entry_content (val), hydration_content (val), u19 (val)
    -- upvalues: template_entry (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u100.new()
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
            v4 = u19.SettingsPageResponse_TemplatesEntry.decode(v4)
            v5 = template_entry.TemplateEntry.new()
            v6.templates[v4.key or ""] = v4.value or v5
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.SettingsPageResponse_LocalizedLiteralsEntry.decode(v4)
            v6.localized_literals[v4.key or ""] = v4.value or ""
        end
    end

    return v6
end

function u100:jsonEncode() -- Line: 747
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

    if self.localized_literals ~= nil and next(self.localized_literals) ~= nil then
        v1 = {}

        for m, i5 in self.localized_literals do
            v1[m] = i5
        end

        v2.localizedLiterals = v1
    end

    return v2
end

function u100.jsonDecode(a1)
    -- Line: 781
    -- upvalues: u100 (val), page_entry_content (val), hydration_content (val), template_entry (val)
    -- types: a1: table
    local v1
    local v2 = u100.new()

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

    if a1.localized_literals ~= nil then
        v1 = {}

        for i6, i7 in a1.localized_literals do
            v1[i6] = i7
        end

        v2.localized_literals = v1
    end

    if a1.localizedLiterals ~= nil then
        v1 = {}

        for i8, i9 in a1.localizedLiterals do
            v1[i8] = i9
        end

        v2.localized_literals = v1
    end

    return v2
end

u100.descriptor = {
    name = "SettingsPageResponse",
    fullName = "roblox.apppageplatform.settings.v1beta1.SettingsPageResponse",
}
u19.SettingsPageResponse = u100

typeRegistry.default:register(u19.SettingsPageResponse)

local u112 = {}
u112.__index = u112

function u112.new(a1) -- Line: 864; upvalues: u112 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u112))
end

function u112:encode() -- Line: 873; upvalues: proto (val)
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

function u112.decode(a1) -- Line: 893; upvalues: u112 (val), proto (val), template_entry (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u112.new()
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

function u112:jsonEncode() -- Line: 941
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u112.jsonDecode(a1) -- Line: 955; upvalues: u112 (val), template_entry (val); types: a1: table
    local v1 = u112.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = template_entry.TemplateEntry.jsonDecode(a1.value)
    end

    return v1
end

u112.descriptor = {
    name = "SettingsPageResponse_TemplatesEntry",
    fullName = "roblox.apppageplatform.settings.v1beta1.TemplatesEntry",
}
u19.SettingsPageResponse_TemplatesEntry = u112

typeRegistry.default:register(u19.SettingsPageResponse_TemplatesEntry)

local u124 = {}
u124.__index = u124

function u124.new(a1) -- Line: 985; upvalues: u124 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u124))
end

function u124:encode() -- Line: 994; upvalues: proto (val)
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

function u124.decode(a1) -- Line: 1015; upvalues: u124 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u124.new()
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

function u124:jsonEncode() -- Line: 1065
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u124.jsonDecode(a1) -- Line: 1081; upvalues: u124 (val); types: a1: table
    local v1 = u124.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u124.descriptor = {
    name = "SettingsPageResponse_LocalizedLiteralsEntry",
    fullName = "roblox.apppageplatform.settings.v1beta1.LocalizedLiteralsEntry",
}
u19.SettingsPageResponse_LocalizedLiteralsEntry = u124

typeRegistry.default:register(u19.SettingsPageResponse_LocalizedLiteralsEntry)

local u136 = {}
u136.__index = u136

function u136.new(a1) -- Line: 1111; upvalues: u136 (val); types: a1: table?
    local v1 = {name = if a1 == nil then "" else if a1.name ~= nil then a1.name else ""}
    v1.parameters = if a1 == nil then nil else if a1.parameters ~= nil then a1.parameters else nil

    return (setmetatable(v1, u136))
end

function u136:encode() -- Line: 1118; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.name ~= nil and self.name ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.name)
        v3 = v1
        v4 = v2
    end

    if self.parameters ~= nil then
        local v5
        v1 = self.parameters:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u136.decode(a1) -- Line: 1138; upvalues: u136 (val), proto (val), struct (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u136.new()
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
            v6.name = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.parameters = struct.Struct.decode(v4)
        end
    end

    return v6
end

function u136:jsonEncode() -- Line: 1186
    local v1 = {}

    if self.name ~= nil and self.name ~= "" then
        v1.name = self.name
    end

    if self.parameters ~= nil then
        v1.parameters = self.parameters:jsonEncode()
    end

    return v1
end

function u136.jsonDecode(a1) -- Line: 1200; upvalues: u136 (val), struct (val); types: a1: table
    local v1 = u136.new()

    if a1.name ~= nil then
        v1.name = a1.name
    end

    if a1.parameters ~= nil then
        v1.parameters = struct.Struct.jsonDecode(a1.parameters)
    end

    return v1
end

u136.descriptor = {name = "FormAction", fullName = "roblox.apppageplatform.settings.v1beta1.FormAction"}
u19.FormAction = u136

typeRegistry.default:register(u19.FormAction)

local u148 = {}
u148.__index = u148

function u148.new(a1) -- Line: 1228; upvalues: u148 (val); types: a1: table?
    return (setmetatable(
        {
            operation = if a1 == nil then nil else if a1.operation ~= nil then a1.operation else nil,
        },
        u148
    ))
end

function u148:encode() -- Line: 1234; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.operation ~= nil then
        local v4, v5

        if self.operation.type == "diff" then
            v1 = self.operation.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.operation.type == "action" then
            v1 = self.operation.value:encode()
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

function u148.decode(a1)
    -- Line: 1255
    -- upvalues: u148 (val), proto (val), struct (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u148.new()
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
            v6.operation = {type = "diff", value = struct.Struct.decode(v4)}
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.operation = {type = "action", value = u19.FormAction.decode(v4)}
        end
    end

    return v6
end

function u148:jsonEncode() -- Line: 1303
    local v1 = {}

    if self.operation ~= nil then
        if self.operation.type == "diff" then
            v1.diff = self.operation.value:jsonEncode()
            return v1
        end

        if self.operation.type == "action" then
            v1.action = self.operation.value:jsonEncode()
        end
    end

    return v1
end

function u148.jsonDecode(a1) -- Line: 1317; upvalues: u148 (val), struct (val), u19 (val); types: a1: table
    local v1 = u148.new()

    if a1.diff ~= nil then
        v1.operation = {type = "diff", value = struct.Struct.jsonDecode(a1.diff)}
    end

    if a1.action ~= nil then
        v1.operation = {type = "action", value = u19.FormAction.jsonDecode(a1.action)}
    end

    return v1
end

u148.descriptor = {
    name = "SaveSettingsFormRequest",
    fullName = "roblox.apppageplatform.settings.v1beta1.SaveSettingsFormRequest",
}
u19.SaveSettingsFormRequest = u148

typeRegistry.default:register(u19.SaveSettingsFormRequest)

local u160 = {}
u160.__index = u160

function u160.new(a1) -- Line: 1345; upvalues: u160 (val); types: a1: table?
    local v1 = {name = if a1 == nil then "" else if a1.name ~= nil then a1.name else ""}
    v1.status = if a1 == nil then 0 else if a1.status ~= nil then a1.status else 0
    v1.message = if a1 == nil then "" else if a1.message ~= nil then a1.message else ""

    return (setmetatable(v1, u160))
end

function u160:encode() -- Line: 1353; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.name ~= nil and self.name ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.name)
        v3 = v1
        v4 = v2
    end

    if self.status ~= nil and self.status ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.status)
        v3 = v1
        v4 = v2
    end

    if self.message ~= nil and self.message ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.message)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u160.decode(a1) -- Line: 1377; upvalues: u160 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u160.new()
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
                v6.name = buffer.tostring(v4)
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.message = buffer.tostring(v4)
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.status = v4
        end
    end

    return v6
end

function u160:jsonEncode() -- Line: 1430
    local v1 = {}

    if self.name ~= nil and self.name ~= "" then
        v1.name = self.name
    end

    if self.status ~= nil and self.status ~= 0 then
        v1.status = self.status
    end

    if self.message ~= nil and self.message ~= "" then
        v1.message = self.message
    end

    return v1
end

function u160.jsonDecode(a1) -- Line: 1448; upvalues: u160 (val); types: a1: table
    local v1 = u160.new()

    if a1.name ~= nil then
        v1.name = a1.name
    end

    if a1.status ~= nil then
        v1.status = a1.status
    end

    if a1.message ~= nil then
        v1.message = a1.message
    end

    return v1
end

u160.descriptor = {name = "FormWriteError", fullName = "roblox.apppageplatform.settings.v1beta1.FormWriteError"}
u19.FormWriteError = u160

typeRegistry.default:register(u19.FormWriteError)

local u172 = {}
u172.__index = u172

function u172.new(a1) -- Line: 1480; upvalues: u172 (val); types: a1: table?
    local v1 = {
        refreshed_data = if a1 == nil then nil else if a1.refreshed_data ~= nil then a1.refreshed_data else nil,
    }
    v1.committed_groups = if a1 == nil then
        {}
    else
        if a1.committed_groups ~= nil then a1.committed_groups else {}
    v1.write_errors = if a1 == nil then
        {}
    else
        if a1.write_errors ~= nil then a1.write_errors else {}

    return (setmetatable(v1, u172))
end

function u172:encode() -- Line: 1488; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.refreshed_data ~= nil then
        v1 = self.refreshed_data:encode()
        local v6, v7 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v6, v7 = proto.writeBuffer(v6, v7, v1, buffer.len(v1))
        v4 = v6
        v5 = v7
    end

    if self.committed_groups ~= nil and #self.committed_groups > 0 then
        for i, j in self.committed_groups do
            v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeString(v2, v3, j)
            v4 = v2
            v5 = v3
        end
    end

    if self.write_errors ~= nil and #self.write_errors > 0 then
        local v8

        for k, n in self.write_errors do
            v2 = n:encode()
            v3, v8 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
            v3, v8 = proto.writeBuffer(v3, v8, v2, buffer.len(v2))
            v4 = v3
            v5 = v8
        end
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u172.decode(a1)
    -- Line: 1518
    -- upvalues: u172 (val), proto (val), config_driven_form_data (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u172.new()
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
            v6.refreshed_data = config_driven_form_data.ConfigDrivenFormInputData.decode(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.committed_groups, (buffer.tostring(v4)))
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.write_errors, (u19.FormWriteError.decode(v4)))
        end
    end

    return v6
end

function u172:jsonEncode() -- Line: 1574
    local v1
    local v2 = {}

    if self.refreshed_data ~= nil then
        v2.refreshedData = self.refreshed_data:jsonEncode()
    end

    if self.committed_groups ~= nil then
        v1 = #self.committed_groups

        if v1 > 0 then
            v1 = {}

            for i, j in self.committed_groups do
                table.insert(v1, j)
            end

            v2.committedGroups = v1
        end
    end

    if self.write_errors ~= nil then
        v1 = #self.write_errors

        if v1 > 0 then
            v1 = {}

            for k, n in self.write_errors do
                table.insert(v1, (n:jsonEncode()))
            end

            v2.writeErrors = v1
        end
    end

    return v2
end

function u172.jsonDecode(a1)
    -- Line: 1600
    -- upvalues: u172 (val), config_driven_form_data (val), u19 (val)
    -- types: a1: table
    local v1
    local v2 = u172.new()

    if a1.refreshed_data ~= nil then
        v2.refreshed_data = config_driven_form_data.ConfigDrivenFormInputData.jsonDecode(a1.refreshed_data)
    end

    if a1.refreshedData ~= nil then
        v2.refreshed_data = config_driven_form_data.ConfigDrivenFormInputData.jsonDecode(a1.refreshedData)
    end

    if a1.committed_groups ~= nil then
        v1 = {}

        for i, j in a1.committed_groups do
            table.insert(v1, j)
        end

        v2.committed_groups = v1
    end

    if a1.committedGroups ~= nil then
        v1 = {}

        for k, n in a1.committedGroups do
            table.insert(v1, n)
        end

        v2.committed_groups = v1
    end

    if a1.write_errors ~= nil then
        v1 = {}

        for m, i5 in a1.write_errors do
            table.insert(v1, (u19.FormWriteError.jsonDecode(i5)))
        end

        v2.write_errors = v1
    end

    if a1.writeErrors ~= nil then
        v1 = {}

        for i6, i7 in a1.writeErrors do
            table.insert(v1, (u19.FormWriteError.jsonDecode(i7)))
        end

        v2.write_errors = v1
    end

    return v2
end

u172.descriptor = {
    name = "SaveSettingsFormResponse",
    fullName = "roblox.apppageplatform.settings.v1beta1.SaveSettingsFormResponse",
}
u19.SaveSettingsFormResponse = u172

typeRegistry.default:register(u19.SaveSettingsFormResponse)

return {
    SettingsPageRequest = u19.SettingsPageRequest,
    SettingsPageResponse = u19.SettingsPageResponse,
    FormAction = u19.FormAction,
    SaveSettingsFormRequest = u19.SaveSettingsFormRequest,
    FormWriteError = u19.FormWriteError,
    SaveSettingsFormResponse = u19.SaveSettingsFormResponse,
}