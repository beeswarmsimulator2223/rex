-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.parentalcontrols.v1beta1.parental_controls_page
-- Decompile time: 30.13 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local struct = require(script.Parent.Parent.Parent.Parent.Parent.google.protobuf.struct)
local client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities)
local hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content)
local page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
local template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
local u67 = {}
u67.__index = u67

function u67.new(a1) -- Line: 240; upvalues: u67 (val); types: a1: table?
    local v1 = {
        cached_roblox_component_to_template_id = if a1 == nil then
            {}
        else
            if a1.cached_roblox_component_to_template_id ~= nil then
                a1.cached_roblox_component_to_template_id
            else
                {},
    }
    v1.client_capabilities = if a1 == nil then
        nil
    else
        if a1.client_capabilities ~= nil then a1.client_capabilities else nil
    v1.page_key = if a1 == nil then "" else if a1.page_key ~= nil then a1.page_key else ""
    v1.page_params = if a1 == nil then
        nil
    else
        if a1.page_params ~= nil then a1.page_params else nil
    v1.pagination = if a1 == nil then nil else if a1.pagination ~= nil then a1.pagination else nil

    return (setmetatable(v1, u67))
end

function u67:encode() -- Line: 257; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.cached_roblox_component_to_template_id ~= nil
        and next(self.cached_roblox_component_to_template_id) ~= nil then
        local v6, v7, v8, v9

        for i, j in self.cached_roblox_component_to_template_id do
            v6, v7 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v6, v7 = proto.writeString(v6, v7, i)
            v6, v7 = proto.writeTag(v6, v7, 2, proto.wireTypes.lengthDelimited)
            v6, v7 = proto.writeString(v6, v7, j)
            v8 = v6
            v9 = v7
            v6, v7 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
            v6, v7 = proto.writeBuffer(v6, v7, v8, v9)
            v4 = v6
            v5 = v7
        end
    end

    if self.client_capabilities ~= nil then
        v1 = self.client_capabilities:encode()
        v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.page_key ~= nil and self.page_key ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.page_key)
        v4 = v1
        v5 = v2
    end

    if self.page_params ~= nil then
        v1 = self.page_params:encode()
        v2, v3 = proto.writeTag(v4, v5, 4, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.pagination ~= nil then
        v1 = self.pagination:encode()
        v2, v3 = proto.writeTag(v4, v5, 5, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u67.decode(a1)
    -- Line: 305
    -- upvalues: u67 (val), proto (val), u19 (val), client_capabilities (val), struct (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u67.new()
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
            v4 = u19.ParentalControlsPageRequest_CachedRobloxComponentToTemplateIdEntry.decode(v4)
            v6.cached_roblox_component_to_template_id[v4.key or ""] = v4.value or ""
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.client_capabilities = client_capabilities.ClientCapabilities.decode(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.page_key = buffer.tostring(v4)
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.page_params = struct.Struct.decode(v4)
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.pagination = u19.RequestPagination.decode(v4)
        end
    end

    return v6
end

function u67:jsonEncode() -- Line: 378
    local v1 = {}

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

    if self.page_key ~= nil and self.page_key ~= "" then
        v1.pageKey = self.page_key
    end

    if self.page_params ~= nil then
        v1.pageParams = self.page_params:jsonEncode()
    end

    if self.pagination ~= nil then
        v1.pagination = self.pagination:jsonEncode()
    end

    return v1
end

function u67.jsonDecode(a1)
    -- Line: 411
    -- upvalues: u67 (val), client_capabilities (val), struct (val), u19 (val)
    -- types: a1: table
    local v1
    local v2 = u67.new()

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

    if a1.page_key ~= nil then
        v2.page_key = a1.page_key
    end

    if a1.pageKey ~= nil then
        v2.page_key = a1.pageKey
    end

    if a1.page_params ~= nil then
        v2.page_params = struct.Struct.jsonDecode(a1.page_params)
    end

    if a1.pageParams ~= nil then
        v2.page_params = struct.Struct.jsonDecode(a1.pageParams)
    end

    if a1.pagination ~= nil then
        v2.pagination = u19.RequestPagination.jsonDecode(a1.pagination)
    end

    return v2
end

u67.descriptor = {
    name = "ParentalControlsPageRequest",
    fullName = "roblox.apppageplatform.parentalcontrols.v1beta1.ParentalControlsPageRequest",
}
u19.ParentalControlsPageRequest = u67

typeRegistry.default:register(u19.ParentalControlsPageRequest)

local u79 = {}
u79.__index = u79

function u79.new(a1) -- Line: 484; upvalues: u79 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u79))
end

function u79:encode() -- Line: 496; upvalues: proto (val)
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

function u79.decode(a1) -- Line: 517; upvalues: u79 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u79.new()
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

function u79:jsonEncode() -- Line: 567
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u79.jsonDecode(a1) -- Line: 583; upvalues: u79 (val); types: a1: table
    local v1 = u79.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u79.descriptor = {
    name = "ParentalControlsPageRequest_CachedRobloxComponentToTemplateIdEntry",
    fullName = "roblox.apppageplatform.parentalcontrols.v1beta1.CachedRobloxComponentToTemplateIdEntry",
}
u19.ParentalControlsPageRequest_CachedRobloxComponentToTemplateIdEntry = u79

typeRegistry.default:register(u19.ParentalControlsPageRequest_CachedRobloxComponentToTemplateIdEntry)

local u91 = {}
u91.__index = u91

function u91.new(a1) -- Line: 614; upvalues: u91 (val); types: a1: table?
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
    v1.pagination = if a1 == nil then nil else if a1.pagination ~= nil then a1.pagination else nil

    return (setmetatable(v1, u91))
end

function u91:encode() -- Line: 626; upvalues: proto (val)
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = buffer.create(0)
    local v9 = 0

    if self.page_entries ~= nil and #self.page_entries > 0 then
        for i, j in self.page_entries do
            v6 = j:encode()
            v7, v1 = proto.writeTag(v8, v9, 1, proto.wireTypes.lengthDelimited)
            v7, v1 = proto.writeBuffer(v7, v1, v6, buffer.len(v6))
            v8 = v7
            v9 = v1
        end
    end

    if self.hydration_data ~= nil then
        v3 = self.hydration_data:encode()
        v4, v5 = proto.writeTag(v8, v9, 2, proto.wireTypes.lengthDelimited)
        v4, v5 = proto.writeBuffer(v4, v5, v3, buffer.len(v3))
        v8 = v4
        v9 = v5
    end

    if self.templates ~= nil and next(self.templates) ~= nil then
        local v10

        for k, n in self.templates do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, k)
            v6 = v1
            v1 = n:encode()
            v2, v10 = proto.writeTag(v6, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v10 = proto.writeBuffer(v2, v10, v1, buffer.len(v1))
            v6 = v2
            v7 = v10
            v2, v10 = proto.writeTag(v8, v9, 3, proto.wireTypes.lengthDelimited)
            v2, v10 = proto.writeBuffer(v2, v10, v6, v7)
            v8 = v2
            v9 = v10
        end
    end

    if self.localized_literals ~= nil and next(self.localized_literals) ~= nil then
        for m, i5 in self.localized_literals do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, m)
            v1, v2 = proto.writeTag(v1, v2, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i5)
            v6 = v1
            v7 = v2
            v1, v2 = proto.writeTag(v8, v9, 4, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeBuffer(v1, v2, v6, v7)
            v8 = v1
            v9 = v2
        end
    end

    if self.pagination ~= nil then
        v3 = self.pagination:encode()
        v4, v5 = proto.writeTag(v8, v9, 5, proto.wireTypes.lengthDelimited)
        v4, v5 = proto.writeBuffer(v4, v5, v3, buffer.len(v3))
        v8 = v4
        v9 = v5
    end

    v3 = buffer.create(v9)
    buffer.copy(v3, 0, v8, 0, v9)

    return v3
end

function u91.decode(a1)
    -- Line: 682
    -- upvalues: u91 (val), proto (val), page_entry_content (val), hydration_content (val), u19 (val)
    -- upvalues: template_entry (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u91.new()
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
            v4 = u19.ParentalControlsPageResponse_TemplatesEntry.decode(v4)
            v5 = template_entry.TemplateEntry.new()
            v6.templates[v4.key or ""] = v4.value or v5
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.ParentalControlsPageResponse_LocalizedLiteralsEntry.decode(v4)
            v6.localized_literals[v4.key or ""] = v4.value or ""
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.pagination = u19.ResponsePagination.decode(v4)
        end
    end

    return v6
end

function u91:jsonEncode() -- Line: 763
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

    if self.pagination ~= nil then
        v2.pagination = self.pagination:jsonEncode()
    end

    return v2
end

function u91.jsonDecode(a1)
    -- Line: 801
    -- upvalues: u91 (val), page_entry_content (val), hydration_content (val), template_entry (val), u19 (val)
    -- types: a1: table
    local v1
    local v2 = u91.new()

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

    if a1.pagination ~= nil then
        v2.pagination = u19.ResponsePagination.jsonDecode(a1.pagination)
    end

    return v2
end

u91.descriptor = {
    name = "ParentalControlsPageResponse",
    fullName = "roblox.apppageplatform.parentalcontrols.v1beta1.ParentalControlsPageResponse",
}
u19.ParentalControlsPageResponse = u91

typeRegistry.default:register(u19.ParentalControlsPageResponse)

local u103 = {}
u103.__index = u103

function u103.new(a1) -- Line: 888; upvalues: u103 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u103))
end

function u103:encode() -- Line: 897; upvalues: proto (val)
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

function u103.decode(a1) -- Line: 919; upvalues: u103 (val), proto (val), template_entry (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u103.new()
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

function u103:jsonEncode() -- Line: 969
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u103.jsonDecode(a1) -- Line: 985; upvalues: u103 (val), template_entry (val); types: a1: table
    local v1 = u103.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = template_entry.TemplateEntry.jsonDecode(a1.value)
    end

    return v1
end

u103.descriptor = {
    name = "ParentalControlsPageResponse_TemplatesEntry",
    fullName = "roblox.apppageplatform.parentalcontrols.v1beta1.TemplatesEntry",
}
u19.ParentalControlsPageResponse_TemplatesEntry = u103

typeRegistry.default:register(u19.ParentalControlsPageResponse_TemplatesEntry)

local u115 = {}
u115.__index = u115

function u115.new(a1) -- Line: 1016; upvalues: u115 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u115))
end

function u115:encode() -- Line: 1028; upvalues: proto (val)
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

function u115.decode(a1) -- Line: 1049; upvalues: u115 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u115.new()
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

function u115:jsonEncode() -- Line: 1099
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u115.jsonDecode(a1) -- Line: 1115; upvalues: u115 (val); types: a1: table
    local v1 = u115.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u115.descriptor = {
    name = "ParentalControlsPageResponse_LocalizedLiteralsEntry",
    fullName = "roblox.apppageplatform.parentalcontrols.v1beta1.LocalizedLiteralsEntry",
}
u19.ParentalControlsPageResponse_LocalizedLiteralsEntry = u115

typeRegistry.default:register(u19.ParentalControlsPageResponse_LocalizedLiteralsEntry)

local u127 = {}
u127.__index = u127

function u127.new(a1) -- Line: 1146; upvalues: u127 (val); types: a1: table?
    return (setmetatable(
        {
            cursor = if a1 == nil then "" else if a1.cursor ~= nil then a1.cursor else "",
        },
        u127
    ))
end

function u127:encode() -- Line: 1152; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.cursor ~= nil and self.cursor ~= "" then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v1, v4 = proto.writeString(v1, v4, self.cursor)
        v2 = v1
        v3 = v4
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u127.decode(a1) -- Line: 1166; upvalues: u127 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u127.new()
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
            v5.cursor = buffer.tostring(v3)
        end
    end

    return v5
end

function u127:jsonEncode() -- Line: 1209
    local v1 = {}

    if self.cursor ~= nil and self.cursor ~= "" then
        v1.cursor = self.cursor
    end

    return v1
end

function u127.jsonDecode(a1) -- Line: 1219; upvalues: u127 (val); types: a1: table
    local v1 = u127.new()

    if a1.cursor ~= nil then
        v1.cursor = a1.cursor
    end

    return v1
end

u127.descriptor = {
    name = "RequestPagination",
    fullName = "roblox.apppageplatform.parentalcontrols.v1beta1.RequestPagination",
}
u19.RequestPagination = u127

typeRegistry.default:register(u19.RequestPagination)

local u139 = {}
u139.__index = u139

function u139.new(a1) -- Line: 1243; upvalues: u139 (val); types: a1: table?
    return (setmetatable(
        {
            next_cursor = if a1 == nil then "" else if a1.next_cursor ~= nil then a1.next_cursor else "",
        },
        u139
    ))
end

function u139:encode() -- Line: 1249; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.next_cursor ~= nil and self.next_cursor ~= "" then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v1, v4 = proto.writeString(v1, v4, self.next_cursor)
        v2 = v1
        v3 = v4
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u139.decode(a1) -- Line: 1263; upvalues: u139 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u139.new()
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
            v5.next_cursor = buffer.tostring(v3)
        end
    end

    return v5
end

function u139:jsonEncode() -- Line: 1306
    local v1 = {}

    if self.next_cursor ~= nil and self.next_cursor ~= "" then
        v1.nextCursor = self.next_cursor
    end

    return v1
end

function u139.jsonDecode(a1) -- Line: 1316; upvalues: u139 (val); types: a1: table
    local v1 = u139.new()

    if a1.next_cursor ~= nil then
        v1.next_cursor = a1.next_cursor
    end

    if a1.nextCursor ~= nil then
        v1.next_cursor = a1.nextCursor
    end

    return v1
end

u139.descriptor = {
    name = "ResponsePagination",
    fullName = "roblox.apppageplatform.parentalcontrols.v1beta1.ResponsePagination",
}
u19.ResponsePagination = u139

typeRegistry.default:register(u19.ResponsePagination)

return {
    ParentalControlsPageRequest = u19.ParentalControlsPageRequest,
    ParentalControlsPageResponse = u19.ParentalControlsPageResponse,
    RequestPagination = u19.RequestPagination,
    ResponsePagination = u19.ResponsePagination,
}