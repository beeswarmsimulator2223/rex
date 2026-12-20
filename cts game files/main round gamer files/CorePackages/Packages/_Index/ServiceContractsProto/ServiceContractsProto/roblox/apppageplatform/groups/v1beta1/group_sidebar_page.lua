-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.groups.v1beta1.group_sidebar_page
-- Decompile time: 26.18 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities)
local hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content)
local page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
local template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
local u56 = {}
u56.__index = u56

function u56.new(a1) -- Line: 191; upvalues: u19 (val), u56 (val); types: a1: table?
    local v1 = {
        group_id = if a1 == nil then "" else if a1.group_id ~= nil then a1.group_id else "",
    }
    v1.client_capabilities = if a1 == nil then
        nil
    else
        if a1.client_capabilities ~= nil then a1.client_capabilities else nil
    v1.cached_roblox_component_to_template_id = if a1 == nil then
        {}
    else
        if a1.cached_roblox_component_to_template_id ~= nil then
            a1.cached_roblox_component_to_template_id
        else
            {}
    local presentation = if a1 == nil then
        assert(u19.GroupSidebarPresentation.fromNumber(0), "Enum has no 0 default")
    else
        if a1.presentation ~= nil then
            a1.presentation
        else
            assert(u19.GroupSidebarPresentation.fromNumber(0), "Enum has no 0 default")
    v1.presentation = presentation

    return (setmetatable(v1, u56))
end

function u56:encode() -- Line: 207; upvalues: proto (val), u19 (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.group_id ~= nil and self.group_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.group_id)
        v3 = v1
        v4 = v2
    end

    if self.client_capabilities ~= nil then
        local v5
        v1 = self.client_capabilities:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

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
            v6, v7 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
            v6, v7 = proto.writeBuffer(v6, v7, v8, v9)
            v3 = v6
            v4 = v7
        end
    end

    if self.presentation ~= nil then
        if self.presentation == nil then
            if self.presentation ~= u19.GroupSidebarPresentation.fromNumber(0) then
                v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.varint)
                v1, v2 = proto.writeVarInt(v1, v2, u19.GroupSidebarPresentation.toNumber(self.presentation))
                v3 = v1
                v4 = v2
            end
        elseif self.presentation ~= 0
            or self.presentation ~= u19.GroupSidebarPresentation.fromNumber(0) then
            v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.GroupSidebarPresentation.toNumber(self.presentation))
            v3 = v1
            v4 = v2
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u56.decode(a1)
    -- Line: 255
    -- upvalues: u56 (val), proto (val), u19 (val), client_capabilities (val)
    -- types: a1: buffer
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
                v6.group_id = buffer.tostring(v4)
            elseif v1 == 2 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.client_capabilities = client_capabilities.ClientCapabilities.decode(v4)
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v4 = u19.GroupSidebarPageRequest_CachedRobloxComponentToTemplateIdEntry.decode(v4)
                v6.cached_roblox_component_to_template_id[v4.key or ""] = v4.value or ""
            end
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.presentation = u19.GroupSidebarPresentation.fromNumber(v3) or v3
        end
    end

    return v6
end

function u56:jsonEncode() -- Line: 323; upvalues: u19 (val)
    local v1 = {}

    if self.group_id ~= nil and self.group_id ~= "" then
        v1.groupId = self.group_id
    end

    if self.client_capabilities ~= nil then
        v1.clientCapabilities = self.client_capabilities:jsonEncode()
    end

    if self.cached_roblox_component_to_template_id ~= nil
        and next(self.cached_roblox_component_to_template_id) ~= nil then
        local v2 = {}

        for i, j in self.cached_roblox_component_to_template_id do
            v2[i] = j
        end

        v1.cachedRobloxComponentToTemplateId = v2
    end

    if self.presentation ~= nil then
        local presentation_2

        if self.presentation == nil then
            if self.presentation ~= u19.GroupSidebarPresentation.fromNumber(0) then
                presentation_2 = if typeof(self.presentation) ~= "number" then
                    u19.GroupSidebarPresentation.toNumber(self.presentation)
                else
                    self.presentation
                v1.presentation = presentation_2
            end
        elseif self.presentation ~= 0
            or self.presentation ~= u19.GroupSidebarPresentation.fromNumber(0) then
            presentation_2 = if typeof(self.presentation) ~= "number" then
                u19.GroupSidebarPresentation.toNumber(self.presentation)
            else
                self.presentation
            v1.presentation = presentation_2
        end
    end

    return v1
end

function u56.jsonDecode(a1)
    -- Line: 360
    -- upvalues: u56 (val), client_capabilities (val), u19 (val)
    -- types: a1: table
    local v1
    local v2 = u56.new()

    if a1.group_id ~= nil then
        v2.group_id = a1.group_id
    end

    if a1.groupId ~= nil then
        v2.group_id = a1.groupId
    end

    if a1.client_capabilities ~= nil then
        v2.client_capabilities = client_capabilities.ClientCapabilities.jsonDecode(a1.client_capabilities)
    end

    if a1.clientCapabilities ~= nil then
        v2.client_capabilities = client_capabilities.ClientCapabilities.jsonDecode(a1.clientCapabilities)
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

    if a1.presentation ~= nil then
        local presentation_2 = if typeof(a1.presentation) ~= "number" then
            u19.GroupSidebarPresentation.fromName(a1.presentation) or a1.presentation
        else
            u19.GroupSidebarPresentation.fromNumber(a1.presentation) or a1.presentation
        v2.presentation = presentation_2
    end

    return v2
end

u56.descriptor = {
    name = "GroupSidebarPageRequest",
    fullName = "roblox.apppageplatform.groups.v1beta1.GroupSidebarPageRequest",
}
u19.GroupSidebarPageRequest = u56

typeRegistry.default:register(u19.GroupSidebarPageRequest)

local u68 = {}
u68.__index = u68

function u68.new(a1) -- Line: 427; upvalues: u68 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u68))
end

function u68:encode() -- Line: 439; upvalues: proto (val)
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

function u68.decode(a1) -- Line: 460; upvalues: u68 (val), proto (val); types: a1: buffer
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

function u68:jsonEncode() -- Line: 510
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u68.jsonDecode(a1) -- Line: 526; upvalues: u68 (val); types: a1: table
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
    name = "GroupSidebarPageRequest_CachedRobloxComponentToTemplateIdEntry",
    fullName = "roblox.apppageplatform.groups.v1beta1.CachedRobloxComponentToTemplateIdEntry",
}
u19.GroupSidebarPageRequest_CachedRobloxComponentToTemplateIdEntry = u68

typeRegistry.default:register(u19.GroupSidebarPageRequest_CachedRobloxComponentToTemplateIdEntry)

local u80 = {}
u80.__index = u80

function u80.new(a1) -- Line: 557; upvalues: u80 (val); types: a1: table?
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

    return (setmetatable(v1, u80))
end

function u80:encode() -- Line: 566; upvalues: proto (val)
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

function u80.decode(a1)
    -- Line: 616
    -- upvalues: u80 (val), proto (val), page_entry_content (val), hydration_content (val), u19 (val)
    -- upvalues: template_entry (val)
    -- types: a1: buffer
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

            table.insert(v6.page_entries, (page_entry_content.UniversalPageEntry.decode(v4)))
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.hydration_data = hydration_content.HydrationContent.decode(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.GroupSidebarPageResponse_TemplatesEntry.decode(v4)
            v5 = template_entry.TemplateEntry.new()
            v6.templates[v4.key or ""] = v4.value or v5
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.GroupSidebarPageResponse_LocalizedLiteralsEntry.decode(v4)
            v6.localized_literals[v4.key or ""] = v4.value or ""
        end
    end

    return v6
end

function u80:jsonEncode() -- Line: 692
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

function u80.jsonDecode(a1)
    -- Line: 726
    -- upvalues: u80 (val), page_entry_content (val), hydration_content (val), template_entry (val)
    -- types: a1: table
    local v1
    local v2 = u80.new()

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

u80.descriptor = {
    name = "GroupSidebarPageResponse",
    fullName = "roblox.apppageplatform.groups.v1beta1.GroupSidebarPageResponse",
}
u19.GroupSidebarPageResponse = u80

typeRegistry.default:register(u19.GroupSidebarPageResponse)

local u92 = {}
u92.__index = u92

function u92.new(a1) -- Line: 809; upvalues: u92 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u92))
end

function u92:encode() -- Line: 818; upvalues: proto (val)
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

function u92.decode(a1) -- Line: 838; upvalues: u92 (val), proto (val), template_entry (val); types: a1: buffer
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

function u92:jsonEncode() -- Line: 886
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u92.jsonDecode(a1) -- Line: 900; upvalues: u92 (val), template_entry (val); types: a1: table
    local v1 = u92.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = template_entry.TemplateEntry.jsonDecode(a1.value)
    end

    return v1
end

u92.descriptor = {
    name = "GroupSidebarPageResponse_TemplatesEntry",
    fullName = "roblox.apppageplatform.groups.v1beta1.TemplatesEntry",
}
u19.GroupSidebarPageResponse_TemplatesEntry = u92

typeRegistry.default:register(u19.GroupSidebarPageResponse_TemplatesEntry)

local u104 = {}
u104.__index = u104

function u104.new(a1) -- Line: 930; upvalues: u104 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u104))
end

function u104:encode() -- Line: 939; upvalues: proto (val)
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

function u104.decode(a1) -- Line: 960; upvalues: u104 (val), proto (val); types: a1: buffer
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

function u104:jsonEncode() -- Line: 1010
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u104.jsonDecode(a1) -- Line: 1026; upvalues: u104 (val); types: a1: table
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
    name = "GroupSidebarPageResponse_LocalizedLiteralsEntry",
    fullName = "roblox.apppageplatform.groups.v1beta1.LocalizedLiteralsEntry",
}
u19.GroupSidebarPageResponse_LocalizedLiteralsEntry = u104

typeRegistry.default:register(u19.GroupSidebarPageResponse_LocalizedLiteralsEntry)

u19.GroupSidebarPresentation = {
    fromNumber = function(a1) -- Line: 1054; types: a1: number
        if a1 == 0 then
            return "GROUP_SIDEBAR_PRESENTATION_INVALID"
        end

        if a1 == 1 then
            return "GROUP_SIDEBAR_PRESENTATION_EXPANDED"
        end

        if a1 == 2 then
            return "GROUP_SIDEBAR_PRESENTATION_COMPACT_TOUCH"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 1066
        if a1 == "GROUP_SIDEBAR_PRESENTATION_INVALID" then
            return 0
        end

        if a1 == "GROUP_SIDEBAR_PRESENTATION_EXPANDED" then
            return 1
        end

        if a1 == "GROUP_SIDEBAR_PRESENTATION_COMPACT_TOUCH" then
            return 2
        end

        return a1
    end,
    fromName = function(a1) -- Line: 1078; types: a1: string
        if a1 == "GROUP_SIDEBAR_PRESENTATION_INVALID" then
            return "GROUP_SIDEBAR_PRESENTATION_INVALID"
        end

        if a1 == "GROUP_SIDEBAR_PRESENTATION_EXPANDED" then
            return "GROUP_SIDEBAR_PRESENTATION_EXPANDED"
        end

        if a1 == "GROUP_SIDEBAR_PRESENTATION_COMPACT_TOUCH" then
            return "GROUP_SIDEBAR_PRESENTATION_COMPACT_TOUCH"
        end

        return nil
    end,
}

return {
    GroupSidebarPageRequest = u19.GroupSidebarPageRequest,
    GroupSidebarPageResponse = u19.GroupSidebarPageResponse,
    GroupSidebarPresentation = u19.GroupSidebarPresentation,
}