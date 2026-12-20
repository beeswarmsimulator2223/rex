-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.notifications.v1beta1.stream_page
-- Decompile time: 29.58 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities)
local hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content)
local page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
local template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
local u56 = {}
u56.__index = u56

function u56.new(a1) -- Line: 215; upvalues: u56 (val); types: a1: table?
    local v1 = {
        cursor = if a1 == nil then "" else if a1.cursor ~= nil then a1.cursor else "",
    }
    v1.max_rows = if a1 == nil then 0 else if a1.max_rows ~= nil then a1.max_rows else 0
    v1.notification_id = if a1 == nil then
        nil
    else
        if a1.notification_id ~= nil then a1.notification_id else nil
    v1.state = if a1 == nil then nil else if a1.state ~= nil then a1.state else nil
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
    v1.client_attributes = if a1 == nil then
        {}
    else
        if a1.client_attributes ~= nil then a1.client_attributes else {}

    return (setmetatable(v1, u56))
end

function u56:encode() -- Line: 232; upvalues: proto (val)
    local v1, v2, v3, v4, v5, v6
    local v7 = buffer.create(0)
    local v8 = 0

    if self.cursor ~= nil and self.cursor ~= "" then
        v3, v4 = proto.writeTag(v7, v8, 1, proto.wireTypes.lengthDelimited)
        v3, v4 = proto.writeString(v3, v4, self.cursor)
        v7 = v3
        v8 = v4
    end

    if self.max_rows ~= nil and self.max_rows ~= 0 then
        v3, v4 = proto.writeTag(v7, v8, 2, proto.wireTypes.varint)
        v3, v4 = proto.writeVarInt(v3, v4, self.max_rows)
        v7 = v3
        v8 = v4
    end

    if self.notification_id ~= nil then
        v3, v4 = proto.writeTag(v7, v8, 3, proto.wireTypes.lengthDelimited)
        v3, v4 = proto.writeString(v3, v4, self.notification_id)
        v7 = v3
        v8 = v4
    end

    if self.state ~= nil then
        v3, v4 = proto.writeTag(v7, v8, 6, proto.wireTypes.lengthDelimited)
        v3, v4 = proto.writeString(v3, v4, self.state)
        v7 = v3
        v8 = v4
    end

    if self.client_capabilities ~= nil then
        local v9
        v3 = self.client_capabilities:encode()
        v4, v9 = proto.writeTag(v7, v8, 4, proto.wireTypes.lengthDelimited)
        v4, v9 = proto.writeBuffer(v4, v9, v3, buffer.len(v3))
        v7 = v4
        v8 = v9
    end

    if self.cached_roblox_component_to_template_id ~= nil
        and next(self.cached_roblox_component_to_template_id) ~= nil then
        for i, j in self.cached_roblox_component_to_template_id do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i)
            v1, v2 = proto.writeTag(v1, v2, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, j)
            v5 = v1
            v6 = v2
            v1, v2 = proto.writeTag(v7, v8, 5, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeBuffer(v1, v2, v5, v6)
            v7 = v1
            v8 = v2
        end
    end

    if self.client_attributes ~= nil and next(self.client_attributes) ~= nil then
        for k, n in self.client_attributes do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, k)
            v1, v2 = proto.writeTag(v1, v2, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, n)
            v5 = v1
            v6 = v2
            v1, v2 = proto.writeTag(v7, v8, 7, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeBuffer(v1, v2, v5, v6)
            v7 = v1
            v8 = v2
        end
    end

    v3 = buffer.create(v8)
    buffer.copy(v3, 0, v7, 0, v8)

    return v3
end

function u56.decode(a1)
    -- Line: 296
    -- upvalues: u56 (val), proto (val), client_capabilities (val), u19 (val)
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
                v6.cursor = buffer.tostring(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.notification_id = buffer.tostring(v4)
            elseif v1 == 4 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.client_capabilities = client_capabilities.ClientCapabilities.decode(v4)
            elseif v1 == 5 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v4 = u19.StreamPageRequest_CachedRobloxComponentToTemplateIdEntry.decode(v4)
                v6.cached_roblox_component_to_template_id[v4.key or ""] = v4.value or ""
            elseif v1 == 6 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.state = buffer.tostring(v4)
            elseif v1 ~= 7 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v4 = u19.StreamPageRequest_ClientAttributesEntry.decode(v4)
                v6.client_attributes[v4.key or ""] = v4.value or ""
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.max_rows = v4
        end
    end

    return v6
end

function u56:jsonEncode() -- Line: 385
    local v1
    local v2 = {}

    if self.cursor ~= nil and self.cursor ~= "" then
        v2.cursor = self.cursor
    end

    if self.max_rows ~= nil and self.max_rows ~= 0 then
        v2.maxRows = self.max_rows
    end

    if self.notification_id ~= nil then
        v2.notificationId = self.notification_id
    end

    if self.state ~= nil then
        v2.state = self.state
    end

    if self.client_capabilities ~= nil then
        v2.clientCapabilities = self.client_capabilities:jsonEncode()
    end

    if self.cached_roblox_component_to_template_id ~= nil
        and next(self.cached_roblox_component_to_template_id) ~= nil then
        v1 = {}

        for i, j in self.cached_roblox_component_to_template_id do
            v1[i] = j
        end

        v2.cachedRobloxComponentToTemplateId = v1
    end

    if self.client_attributes ~= nil and next(self.client_attributes) ~= nil then
        v1 = {}

        for k, n in self.client_attributes do
            v1[k] = n
        end

        v2.clientAttributes = v1
    end

    return v2
end

function u56.jsonDecode(a1) -- Line: 430; upvalues: u56 (val), client_capabilities (val); types: a1: table
    local v1
    local v2 = u56.new()

    if a1.cursor ~= nil then
        v2.cursor = a1.cursor
    end

    if a1.max_rows ~= nil then
        v2.max_rows = a1.max_rows
    end

    if a1.maxRows ~= nil then
        v2.max_rows = a1.maxRows
    end

    if a1.notification_id ~= nil then
        v2.notification_id = a1.notification_id
    end

    if a1.notificationId ~= nil then
        v2.notification_id = a1.notificationId
    end

    if a1.state ~= nil then
        v2.state = a1.state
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

    if a1.client_attributes ~= nil then
        v1 = {}

        for m, i5 in a1.client_attributes do
            v1[m] = i5
        end

        v2.client_attributes = v1
    end

    if a1.clientAttributes ~= nil then
        v1 = {}

        for i6, i7 in a1.clientAttributes do
            v1[i6] = i7
        end

        v2.client_attributes = v1
    end

    return v2
end

u56.descriptor = {
    name = "StreamPageRequest",
    fullName = "roblox.apppageplatform.notifications.v1beta1.StreamPageRequest",
}
u19.StreamPageRequest = u56

typeRegistry.default:register(u19.StreamPageRequest)

local u68 = {}
u68.__index = u68

function u68.new(a1) -- Line: 525; upvalues: u68 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u68))
end

function u68:encode() -- Line: 537; upvalues: proto (val)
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

function u68.decode(a1) -- Line: 558; upvalues: u68 (val), proto (val); types: a1: buffer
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

function u68:jsonEncode() -- Line: 608
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u68.jsonDecode(a1) -- Line: 624; upvalues: u68 (val); types: a1: table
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
    name = "StreamPageRequest_CachedRobloxComponentToTemplateIdEntry",
    fullName = "roblox.apppageplatform.notifications.v1beta1.CachedRobloxComponentToTemplateIdEntry",
}
u19.StreamPageRequest_CachedRobloxComponentToTemplateIdEntry = u68

typeRegistry.default:register(u19.StreamPageRequest_CachedRobloxComponentToTemplateIdEntry)

local u80 = {}
u80.__index = u80

function u80.new(a1) -- Line: 655; upvalues: u80 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u80))
end

function u80:encode() -- Line: 664; upvalues: proto (val)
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

function u80.decode(a1) -- Line: 683; upvalues: u80 (val), proto (val); types: a1: buffer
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

function u80:jsonEncode() -- Line: 731
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u80.jsonDecode(a1) -- Line: 745; upvalues: u80 (val); types: a1: table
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
    name = "StreamPageRequest_ClientAttributesEntry",
    fullName = "roblox.apppageplatform.notifications.v1beta1.ClientAttributesEntry",
}
u19.StreamPageRequest_ClientAttributesEntry = u80

typeRegistry.default:register(u19.StreamPageRequest_ClientAttributesEntry)

local u92 = {}
u92.__index = u92

function u92.new(a1) -- Line: 775; upvalues: u92 (val); types: a1: table?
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
    v1.next_cursor = if a1 == nil then
        ""
    else
        if a1.next_cursor ~= nil then a1.next_cursor else ""

    return (setmetatable(v1, u92))
end

function u92:encode() -- Line: 785; upvalues: proto (val)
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
        local v9
        v3 = self.hydration_data:encode()
        v4, v9 = proto.writeTag(v7, v8, 2, proto.wireTypes.lengthDelimited)
        v4, v9 = proto.writeBuffer(v4, v9, v3, buffer.len(v3))
        v7 = v4
        v8 = v9
    end

    if self.templates ~= nil and next(self.templates) ~= nil then
        local v10

        for k, n in self.templates do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, k)
            v5 = v1
            v1 = n:encode()
            v2, v10 = proto.writeTag(v5, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v10 = proto.writeBuffer(v2, v10, v1, buffer.len(v1))
            v5 = v2
            v6 = v10
            v2, v10 = proto.writeTag(v7, v8, 3, proto.wireTypes.lengthDelimited)
            v2, v10 = proto.writeBuffer(v2, v10, v5, v6)
            v7 = v2
            v8 = v10
        end
    end

    if self.localized_literals ~= nil and next(self.localized_literals) ~= nil then
        for m, i5 in self.localized_literals do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, m)
            v1, v2 = proto.writeTag(v1, v2, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i5)
            v5 = v1
            v6 = v2
            v1, v2 = proto.writeTag(v7, v8, 4, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeBuffer(v1, v2, v5, v6)
            v7 = v1
            v8 = v2
        end
    end

    if self.next_cursor ~= nil and self.next_cursor ~= "" then
        v3, v4 = proto.writeTag(v7, v8, 5, proto.wireTypes.lengthDelimited)
        v3, v4 = proto.writeString(v3, v4, self.next_cursor)
        v7 = v3
        v8 = v4
    end

    v3 = buffer.create(v8)
    buffer.copy(v3, 0, v7, 0, v8)

    return v3
end

function u92.decode(a1)
    -- Line: 840
    -- upvalues: u92 (val), proto (val), page_entry_content (val), hydration_content (val), u19 (val)
    -- upvalues: template_entry (val)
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
            v4 = u19.StreamPageResponse_TemplatesEntry.decode(v4)
            v5 = template_entry.TemplateEntry.new()
            v6.templates[v4.key or ""] = v4.value or v5
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.StreamPageResponse_LocalizedLiteralsEntry.decode(v4)
            v6.localized_literals[v4.key or ""] = v4.value or ""
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.next_cursor = buffer.tostring(v4)
        end
    end

    return v6
end

function u92:jsonEncode() -- Line: 921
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

    if self.next_cursor ~= nil and self.next_cursor ~= "" then
        v2.nextCursor = self.next_cursor
    end

    return v2
end

function u92.jsonDecode(a1)
    -- Line: 959
    -- upvalues: u92 (val), page_entry_content (val), hydration_content (val), template_entry (val)
    -- types: a1: table
    local v1
    local v2 = u92.new()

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

    if a1.next_cursor ~= nil then
        v2.next_cursor = a1.next_cursor
    end

    if a1.nextCursor ~= nil then
        v2.next_cursor = a1.nextCursor
    end

    return v2
end

u92.descriptor = {
    name = "StreamPageResponse",
    fullName = "roblox.apppageplatform.notifications.v1beta1.StreamPageResponse",
}
u19.StreamPageResponse = u92

typeRegistry.default:register(u19.StreamPageResponse)

local u104 = {}
u104.__index = u104

function u104.new(a1) -- Line: 1050; upvalues: u104 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u104))
end

function u104:encode() -- Line: 1059; upvalues: proto (val)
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

function u104.decode(a1) -- Line: 1079; upvalues: u104 (val), proto (val), template_entry (val); types: a1: buffer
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
            v6.value = template_entry.TemplateEntry.decode(v4)
        end
    end

    return v6
end

function u104:jsonEncode() -- Line: 1127
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u104.jsonDecode(a1) -- Line: 1141; upvalues: u104 (val), template_entry (val); types: a1: table
    local v1 = u104.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = template_entry.TemplateEntry.jsonDecode(a1.value)
    end

    return v1
end

u104.descriptor = {
    name = "StreamPageResponse_TemplatesEntry",
    fullName = "roblox.apppageplatform.notifications.v1beta1.TemplatesEntry",
}
u19.StreamPageResponse_TemplatesEntry = u104

typeRegistry.default:register(u19.StreamPageResponse_TemplatesEntry)

local u116 = {}
u116.__index = u116

function u116.new(a1) -- Line: 1171; upvalues: u116 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u116))
end

function u116:encode() -- Line: 1180; upvalues: proto (val)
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

function u116.decode(a1) -- Line: 1201; upvalues: u116 (val), proto (val); types: a1: buffer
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

function u116:jsonEncode() -- Line: 1251
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u116.jsonDecode(a1) -- Line: 1267; upvalues: u116 (val); types: a1: table
    local v1 = u116.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u116.descriptor = {
    name = "StreamPageResponse_LocalizedLiteralsEntry",
    fullName = "roblox.apppageplatform.notifications.v1beta1.LocalizedLiteralsEntry",
}
u19.StreamPageResponse_LocalizedLiteralsEntry = u116

typeRegistry.default:register(u19.StreamPageResponse_LocalizedLiteralsEntry)

return {StreamPageRequest = u19.StreamPageRequest, StreamPageResponse = u19.StreamPageResponse}