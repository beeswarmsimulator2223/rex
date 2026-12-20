-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.badges.v1beta1.badge_details_page
-- Decompile time: 48.48 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities)
local hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content)
local page_entry = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry)
local template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
local page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
local u65 = {}
u65.__index = u65

function u65.new(a1) -- Line: 374; upvalues: page_entry_content (val), u65 (val); types: a1: table?
    local v1 = {
        badge_id = if a1 == nil then 0 else if a1.badge_id ~= nil then a1.badge_id else 0,
    }
    v1.user_id = if a1 == nil then 0 else if a1.user_id ~= nil then a1.user_id else 0
    local page_entry_format = if a1 == nil then
        assert(page_entry_content.PageEntryFormat.fromNumber(0), "Enum has no 0 default")
    else
        if a1.page_entry_format ~= nil then
            a1.page_entry_format
        else
            assert(page_entry_content.PageEntryFormat.fromNumber(0), "Enum has no 0 default")
    v1.page_entry_format = page_entry_format
    v1.client_capabilities = if a1 == nil then
        nil
    else
        if a1.client_capabilities ~= nil then a1.client_capabilities else nil

    return (setmetatable(v1, u65))
end

function u65:encode() -- Line: 390; upvalues: proto (val), page_entry_content (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.badge_id ~= nil and self.badge_id ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.badge_id)
        v3 = v1
        v4 = v2
    end

    if self.user_id ~= nil and self.user_id ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.user_id)
        v3 = v1
        v4 = v2
    end

    if self.page_entry_format ~= nil then
        if self.page_entry_format == nil then
            if self.page_entry_format ~= page_entry_content.PageEntryFormat.fromNumber(0) then
                v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.varint)
                v1, v2 = proto.writeVarInt(v1, v2, page_entry_content.PageEntryFormat.toNumber(self.page_entry_format))
                v3 = v1
                v4 = v2
            end
        elseif self.page_entry_format ~= 0
            or self.page_entry_format ~= page_entry_content.PageEntryFormat.fromNumber(0) then
            v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, page_entry_content.PageEntryFormat.toNumber(self.page_entry_format))
            v3 = v1
            v4 = v2
        end
    end

    if self.client_capabilities ~= nil then
        local v5
        v1 = self.client_capabilities:encode()
        v2, v5 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u65.decode(a1)
    -- Line: 433
    -- upvalues: u65 (val), proto (val), page_entry_content (val), client_capabilities (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u65.new()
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
            elseif v1 ~= 4 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.client_capabilities = client_capabilities.ClientCapabilities.decode(v4)
            end
        elseif v1 == 1 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.badge_id = v4
        elseif v1 == 2 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.user_id = v4
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.page_entry_format = page_entry_content.PageEntryFormat.fromNumber(v3) or v3
        end
    end

    return v6
end

function u65:jsonEncode() -- Line: 495; upvalues: page_entry_content (val)
    local v1 = {}

    if self.badge_id ~= nil and self.badge_id ~= 0 then
        v1.badgeId = self.badge_id
    end

    if self.user_id ~= nil and self.user_id ~= 0 then
        v1.userId = self.user_id
    end

    if self.page_entry_format ~= nil then
        local page_entry_format_2

        if self.page_entry_format == nil then
            if self.page_entry_format ~= page_entry_content.PageEntryFormat.fromNumber(0) then
                page_entry_format_2 = if typeof(self.page_entry_format) ~= "number" then
                    page_entry_content.PageEntryFormat.toNumber(self.page_entry_format)
                else
                    self.page_entry_format
                v1.pageEntryFormat = page_entry_format_2
            end
        elseif self.page_entry_format ~= 0
            or self.page_entry_format ~= page_entry_content.PageEntryFormat.fromNumber(0) then
            page_entry_format_2 = if typeof(self.page_entry_format) ~= "number" then
                page_entry_content.PageEntryFormat.toNumber(self.page_entry_format)
            else
                self.page_entry_format
            v1.pageEntryFormat = page_entry_format_2
        end
    end

    if self.client_capabilities ~= nil then
        v1.clientCapabilities = self.client_capabilities:jsonEncode()
    end

    return v1
end

function u65.jsonDecode(a1)
    -- Line: 528
    -- upvalues: u65 (val), page_entry_content (val), client_capabilities (val)
    -- types: a1: table
    local v1 = u65.new()

    if a1.badge_id ~= nil then
        v1.badge_id = a1.badge_id
    end

    if a1.badgeId ~= nil then
        v1.badge_id = a1.badgeId
    end

    if a1.user_id ~= nil then
        v1.user_id = a1.user_id
    end

    if a1.userId ~= nil then
        v1.user_id = a1.userId
    end

    if a1.page_entry_format ~= nil then
        local page_entry_format_2 = if typeof(a1.page_entry_format) ~= "number" then
            page_entry_content.PageEntryFormat.fromName(a1.page_entry_format)
                or a1.page_entry_format
        else
            page_entry_content.PageEntryFormat.fromNumber(a1.page_entry_format)
                or a1.page_entry_format
        v1.page_entry_format = page_entry_format_2
    end

    if a1.pageEntryFormat ~= nil then
        local pageEntryFormat_2 = if typeof(a1.pageEntryFormat) ~= "number" then
            page_entry_content.PageEntryFormat.fromName(a1.pageEntryFormat)
                or a1.pageEntryFormat
        else
            page_entry_content.PageEntryFormat.fromNumber(a1.pageEntryFormat)
                or a1.pageEntryFormat
        v1.page_entry_format = pageEntryFormat_2
    end

    if a1.client_capabilities ~= nil then
        v1.client_capabilities = client_capabilities.ClientCapabilities.jsonDecode(a1.client_capabilities)
    end

    if a1.clientCapabilities ~= nil then
        v1.client_capabilities = client_capabilities.ClientCapabilities.jsonDecode(a1.clientCapabilities)
    end

    return v1
end

u65.descriptor = {
    name = "BadgeDetailsPageRequest",
    fullName = "roblox.apppageplatform.badges.v1beta1.BadgeDetailsPageRequest",
}
u19.BadgeDetailsPageRequest = u65

typeRegistry.default:register(u19.BadgeDetailsPageRequest)

local u77 = {}
u77.__index = u77

function u77.new(a1) -- Line: 598; upvalues: u77 (val); types: a1: table?
    local v1 = {
        page_entries = if a1 == nil then {} else if a1.page_entries ~= nil then a1.page_entries else {},
    }
    v1.hydration_data = if a1 == nil then
        nil
    else
        if a1.hydration_data ~= nil then a1.hydration_data else nil
    v1.templates = if a1 == nil then {} else if a1.templates ~= nil then a1.templates else {}

    return (setmetatable(v1, u77))
end

function u77:encode() -- Line: 606; upvalues: proto (val)
    local v1, v2, v3, v4
    local v5 = buffer.create(0)
    local v6 = 0

    if self.page_entries ~= nil and #self.page_entries > 0 then
        for i, j in self.page_entries do
            v3 = j:encode()
            v4, v1 = proto.writeTag(v5, v6, 1, proto.wireTypes.lengthDelimited)
            v4, v1 = proto.writeBuffer(v4, v1, v3, buffer.len(v3))
            v5 = v4
            v6 = v1
        end
    end

    if self.hydration_data ~= nil then
        v2 = self.hydration_data:encode()
        local v7, v8 = proto.writeTag(v5, v6, 2, proto.wireTypes.lengthDelimited)
        v7, v8 = proto.writeBuffer(v7, v8, v2, buffer.len(v2))
        v5 = v7
        v6 = v8
    end

    if self.templates ~= nil and next(self.templates) ~= nil then
        local v9, v10

        for k, n in self.templates do
            v1, v9 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v9 = proto.writeString(v1, v9, k)
            v3 = v1
            v1 = n:encode()
            v9, v10 = proto.writeTag(v3, v9, 2, proto.wireTypes.lengthDelimited)
            v9, v10 = proto.writeBuffer(v9, v10, v1, buffer.len(v1))
            v3 = v9
            v4 = v10
            v9, v10 = proto.writeTag(v5, v6, 3, proto.wireTypes.lengthDelimited)
            v9, v10 = proto.writeBuffer(v9, v10, v3, v4)
            v5 = v9
            v6 = v10
        end
    end

    v2 = buffer.create(v6)
    buffer.copy(v2, 0, v5, 0, v6)

    return v2
end

function u77.decode(a1)
    -- Line: 643
    -- upvalues: u77 (val), proto (val), u19 (val), hydration_content (val), template_entry (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u77.new()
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

            table.insert(v6.page_entries, (u19.BadgeDetailsPageEntry.decode(v4)))
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.hydration_data = hydration_content.HydrationContent.decode(v4)
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.BadgeDetailsPageResponse_TemplatesEntry.decode(v4)
            v5 = template_entry.TemplateEntry.new()
            v6.templates[v4.key or ""] = v4.value or v5
        end
    end

    return v6
end

function u77:jsonEncode() -- Line: 704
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

    return v2
end

function u77.jsonDecode(a1)
    -- Line: 730
    -- upvalues: u77 (val), u19 (val), hydration_content (val), template_entry (val)
    -- types: a1: table
    local v1
    local v2 = u77.new()

    if a1.page_entries ~= nil then
        v1 = {}

        for i, j in a1.page_entries do
            table.insert(v1, (u19.BadgeDetailsPageEntry.jsonDecode(j)))
        end

        v2.page_entries = v1
    end

    if a1.pageEntries ~= nil then
        v1 = {}

        for k, n in a1.pageEntries do
            table.insert(v1, (u19.BadgeDetailsPageEntry.jsonDecode(n)))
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

    return v2
end

u77.descriptor = {
    name = "BadgeDetailsPageResponse",
    fullName = "roblox.apppageplatform.badges.v1beta1.BadgeDetailsPageResponse",
}
u19.BadgeDetailsPageResponse = u77

typeRegistry.default:register(u19.BadgeDetailsPageResponse)

local u89 = {}
u89.__index = u89

function u89.new(a1) -- Line: 789; upvalues: u89 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u89))
end

function u89:encode() -- Line: 798; upvalues: proto (val)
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

function u89.decode(a1) -- Line: 818; upvalues: u89 (val), proto (val), template_entry (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u89.new()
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

function u89:jsonEncode() -- Line: 866
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u89.jsonDecode(a1) -- Line: 880; upvalues: u89 (val), template_entry (val); types: a1: table
    local v1 = u89.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = template_entry.TemplateEntry.jsonDecode(a1.value)
    end

    return v1
end

u89.descriptor = {
    name = "BadgeDetailsPageResponse_TemplatesEntry",
    fullName = "roblox.apppageplatform.badges.v1beta1.TemplatesEntry",
}
u19.BadgeDetailsPageResponse_TemplatesEntry = u89

typeRegistry.default:register(u19.BadgeDetailsPageResponse_TemplatesEntry)

local u101 = {}
u101.__index = u101

function u101.new(a1) -- Line: 910; upvalues: u101 (val); types: a1: table?
    local v1 = {
        page_entries = if a1 == nil then {} else if a1.page_entries ~= nil then a1.page_entries else {},
    }
    v1.hydration_data = if a1 == nil then
        nil
    else
        if a1.hydration_data ~= nil then a1.hydration_data else nil
    v1.templates = if a1 == nil then {} else if a1.templates ~= nil then a1.templates else {}

    return (setmetatable(v1, u101))
end

function u101:encode() -- Line: 920; upvalues: proto (val)
    local v1, v2, v3, v4
    local v5 = buffer.create(0)
    local v6 = 0

    if self.page_entries ~= nil and #self.page_entries > 0 then
        for i, j in self.page_entries do
            v3 = j:encode()
            v4, v1 = proto.writeTag(v5, v6, 1, proto.wireTypes.lengthDelimited)
            v4, v1 = proto.writeBuffer(v4, v1, v3, buffer.len(v3))
            v5 = v4
            v6 = v1
        end
    end

    if self.hydration_data ~= nil then
        v2 = self.hydration_data:encode()
        local v7, v8 = proto.writeTag(v5, v6, 2, proto.wireTypes.lengthDelimited)
        v7, v8 = proto.writeBuffer(v7, v8, v2, buffer.len(v2))
        v5 = v7
        v6 = v8
    end

    if self.templates ~= nil and next(self.templates) ~= nil then
        local v9, v10

        for k, n in self.templates do
            v1, v9 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v9 = proto.writeString(v1, v9, k)
            v3 = v1
            v1 = n:encode()
            v9, v10 = proto.writeTag(v3, v9, 2, proto.wireTypes.lengthDelimited)
            v9, v10 = proto.writeBuffer(v9, v10, v1, buffer.len(v1))
            v3 = v9
            v4 = v10
            v9, v10 = proto.writeTag(v5, v6, 3, proto.wireTypes.lengthDelimited)
            v9, v10 = proto.writeBuffer(v9, v10, v3, v4)
            v5 = v9
            v6 = v10
        end
    end

    v2 = buffer.create(v6)
    buffer.copy(v2, 0, v5, 0, v6)

    return v2
end

function u101.decode(a1)
    -- Line: 957
    -- upvalues: u101 (val), proto (val), page_entry_content (val), hydration_content (val), u19 (val)
    -- upvalues: template_entry (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u101.new()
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
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.BadgeDetailsPageV2Response_TemplatesEntry.decode(v4)
            v5 = template_entry.TemplateEntry.new()
            v6.templates[v4.key or ""] = v4.value or v5
        end
    end

    return v6
end

function u101:jsonEncode() -- Line: 1021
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

    return v2
end

function u101.jsonDecode(a1)
    -- Line: 1047
    -- upvalues: u101 (val), page_entry_content (val), hydration_content (val), template_entry (val)
    -- types: a1: table
    local v1
    local v2 = u101.new()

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

    return v2
end

u101.descriptor = {
    name = "BadgeDetailsPageV2Response",
    fullName = "roblox.apppageplatform.badges.v1beta1.BadgeDetailsPageV2Response",
}
u19.BadgeDetailsPageV2Response = u101

typeRegistry.default:register(u19.BadgeDetailsPageV2Response)

local u113 = {}
u113.__index = u113

function u113.new(a1) -- Line: 1112; upvalues: u113 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u113))
end

function u113:encode() -- Line: 1121; upvalues: proto (val)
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

function u113.decode(a1) -- Line: 1143; upvalues: u113 (val), proto (val), template_entry (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u113.new()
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

function u113:jsonEncode() -- Line: 1193
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u113.jsonDecode(a1) -- Line: 1209; upvalues: u113 (val), template_entry (val); types: a1: table
    local v1 = u113.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = template_entry.TemplateEntry.jsonDecode(a1.value)
    end

    return v1
end

u113.descriptor = {
    name = "BadgeDetailsPageV2Response_TemplatesEntry",
    fullName = "roblox.apppageplatform.badges.v1beta1.TemplatesEntry",
}
u19.BadgeDetailsPageV2Response_TemplatesEntry = u113

typeRegistry.default:register(u19.BadgeDetailsPageV2Response_TemplatesEntry)

local u125 = {}
u125.__index = u125

function u125.new(a1) -- Line: 1239; upvalues: u125 (val); types: a1: table?
    local v1 = {
        page_entry = if a1 == nil then nil else if a1.page_entry ~= nil then a1.page_entry else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u125))
end

function u125:encode() -- Line: 1246; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.page_entry ~= nil then
        v1 = self.page_entry:encode()
        v2, v3 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.kind ~= nil and self.kind.type == "badge_details" then
        v1 = self.kind.value:encode()
        v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u125.decode(a1)
    -- Line: 1269
    -- upvalues: u125 (val), proto (val), page_entry (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u125.new()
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
            v6.page_entry = page_entry.PageEntry.decode(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "badge_details", value = u19.BadgeDetailsContent.decode(v4)}
        end
    end

    return v6
end

function u125:jsonEncode() -- Line: 1317
    local v1 = {}

    if self.page_entry ~= nil then
        v1.pageEntry = self.page_entry:jsonEncode()
    end

    if self.kind ~= nil and self.kind.type == "badge_details" then
        v1.badgeDetails = self.kind.value:jsonEncode()
    end

    return v1
end

function u125.jsonDecode(a1) -- Line: 1333; upvalues: u125 (val), page_entry (val), u19 (val); types: a1: table
    local v1 = u125.new()

    if a1.page_entry ~= nil then
        v1.page_entry = page_entry.PageEntry.jsonDecode(a1.page_entry)
    end

    if a1.pageEntry ~= nil then
        v1.page_entry = page_entry.PageEntry.jsonDecode(a1.pageEntry)
    end

    if a1.badge_details ~= nil then
        v1.kind = {
            type = "badge_details",
            value = u19.BadgeDetailsContent.jsonDecode(a1.badge_details),
        }
    end

    if a1.badgeDetails ~= nil then
        v1.kind = {
            type = "badge_details",
            value = u19.BadgeDetailsContent.jsonDecode(a1.badgeDetails),
        }
    end

    return v1
end

u125.descriptor = {
    name = "BadgeDetailsPageEntry",
    fullName = "roblox.apppageplatform.badges.v1beta1.BadgeDetailsPageEntry",
}
u19.BadgeDetailsPageEntry = u125

typeRegistry.default:register(u19.BadgeDetailsPageEntry)

local u137 = {}
u137.__index = u137

function u137.new(a1) -- Line: 1369; upvalues: u137 (val); types: a1: table?
    local v1 = {
        badge_id = if a1 == nil then "" else if a1.badge_id ~= nil then a1.badge_id else "",
    }
    v1.universe_id = if a1 == nil then
        ""
    else
        if a1.universe_id ~= nil then a1.universe_id else ""
    v1.localized_literals = if a1 == nil then
        nil
    else
        if a1.localized_literals ~= nil then a1.localized_literals else nil
    v1.creator_key = if a1 == nil then
        ""
    else
        if a1.creator_key ~= nil then a1.creator_key else ""

    return (setmetatable(v1, u137))
end

function u137:encode() -- Line: 1378; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.badge_id ~= nil and self.badge_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.badge_id)
        v3 = v1
        v4 = v2
    end

    if self.universe_id ~= nil and self.universe_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.universe_id)
        v3 = v1
        v4 = v2
    end

    if self.localized_literals ~= nil then
        local v5
        v1 = self.localized_literals:encode()
        v2, v5 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    if self.creator_key ~= nil and self.creator_key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.creator_key)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u137.decode(a1) -- Line: 1408; upvalues: u137 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u137.new()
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
            v6.badge_id = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.universe_id = buffer.tostring(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.localized_literals = u19.BadgeDetailsContent_LocalizedLiterals.decode(v4)
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.creator_key = buffer.tostring(v4)
        end
    end

    return v6
end

function u137:jsonEncode() -- Line: 1466
    local v1 = {}

    if self.badge_id ~= nil and self.badge_id ~= "" then
        v1.badgeId = self.badge_id
    end

    if self.universe_id ~= nil and self.universe_id ~= "" then
        v1.universeId = self.universe_id
    end

    if self.localized_literals ~= nil then
        v1.localizedLiterals = self.localized_literals:jsonEncode()
    end

    if self.creator_key ~= nil and self.creator_key ~= "" then
        v1.creatorKey = self.creator_key
    end

    return v1
end

function u137.jsonDecode(a1) -- Line: 1488; upvalues: u137 (val), u19 (val); types: a1: table
    local v1 = u137.new()

    if a1.badge_id ~= nil then
        v1.badge_id = a1.badge_id
    end

    if a1.badgeId ~= nil then
        v1.badge_id = a1.badgeId
    end

    if a1.universe_id ~= nil then
        v1.universe_id = a1.universe_id
    end

    if a1.universeId ~= nil then
        v1.universe_id = a1.universeId
    end

    if a1.localized_literals ~= nil then
        v1.localized_literals = u19.BadgeDetailsContent_LocalizedLiterals.jsonDecode(a1.localized_literals)
    end

    if a1.localizedLiterals ~= nil then
        v1.localized_literals = u19.BadgeDetailsContent_LocalizedLiterals.jsonDecode(a1.localizedLiterals)
    end

    if a1.creator_key ~= nil then
        v1.creator_key = a1.creator_key
    end

    if a1.creatorKey ~= nil then
        v1.creator_key = a1.creatorKey
    end

    return v1
end

u137.descriptor = {name = "BadgeDetailsContent", fullName = "roblox.apppageplatform.badges.v1beta1.BadgeDetailsContent"}
u19.BadgeDetailsContent = u137

typeRegistry.default:register(u19.BadgeDetailsContent)

local u149 = {}
u149.__index = u149

function u149.new(a1) -- Line: 1541; upvalues: u149 (val); types: a1: table?
    local v1 = {
        info_table = if a1 == nil then nil else if a1.info_table ~= nil then a1.info_table else nil,
    }
    v1.action_module = if a1 == nil then
        nil
    else
        if a1.action_module ~= nil then a1.action_module else nil
    v1.overflow_menu = if a1 == nil then
        nil
    else
        if a1.overflow_menu ~= nil then a1.overflow_menu else nil

    return (setmetatable(v1, u149))
end

function u149:encode() -- Line: 1551; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.info_table ~= nil then
        v1 = self.info_table:encode()
        v2, v3 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.action_module ~= nil then
        v1 = self.action_module:encode()
        v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.overflow_menu ~= nil then
        v1 = self.overflow_menu:encode()
        v2, v3 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u149.decode(a1) -- Line: 1578; upvalues: u149 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u149.new()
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
            v6.info_table = u19.BadgeDetailsContent_LocalizedLiterals_InfoTable.decode(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.action_module = u19.BadgeDetailsContent_LocalizedLiterals_ActionModule.decode(v4)
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.overflow_menu = u19.BadgeDetailsContent_LocalizedLiterals_OverflowMenu.decode(v4)
        end
    end

    return v6
end

function u149:jsonEncode() -- Line: 1631
    local v1 = {}

    if self.info_table ~= nil then
        v1.infoTable = self.info_table:jsonEncode()
    end

    if self.action_module ~= nil then
        v1.actionModule = self.action_module:jsonEncode()
    end

    if self.overflow_menu ~= nil then
        v1.overflowMenu = self.overflow_menu:jsonEncode()
    end

    return v1
end

function u149.jsonDecode(a1) -- Line: 1649; upvalues: u149 (val), u19 (val); types: a1: table
    local v1 = u149.new()

    if a1.info_table ~= nil then
        v1.info_table = u19.BadgeDetailsContent_LocalizedLiterals_InfoTable.jsonDecode(a1.info_table)
    end

    if a1.infoTable ~= nil then
        v1.info_table = u19.BadgeDetailsContent_LocalizedLiterals_InfoTable.jsonDecode(a1.infoTable)
    end

    if a1.action_module ~= nil then
        v1.action_module = u19.BadgeDetailsContent_LocalizedLiterals_ActionModule.jsonDecode(a1.action_module)
    end

    if a1.actionModule ~= nil then
        v1.action_module = u19.BadgeDetailsContent_LocalizedLiterals_ActionModule.jsonDecode(a1.actionModule)
    end

    if a1.overflow_menu ~= nil then
        v1.overflow_menu = u19.BadgeDetailsContent_LocalizedLiterals_OverflowMenu.jsonDecode(a1.overflow_menu)
    end

    if a1.overflowMenu ~= nil then
        v1.overflow_menu = u19.BadgeDetailsContent_LocalizedLiterals_OverflowMenu.jsonDecode(a1.overflowMenu)
    end

    return v1
end

u149.descriptor = {
    name = "BadgeDetailsContent_LocalizedLiterals",
    fullName = "roblox.apppageplatform.badges.v1beta1.LocalizedLiterals",
}
u19.BadgeDetailsContent_LocalizedLiterals = u149

typeRegistry.default:register(u19.BadgeDetailsContent_LocalizedLiterals)

local u161 = {}
u161.__index = u161

function u161.new(a1) -- Line: 1699; upvalues: u161 (val); types: a1: table?
    local v1 = {
        type_label = if a1 == nil then "" else if a1.type_label ~= nil then a1.type_label else "",
    }
    v1.earned_label = if a1 == nil then
        ""
    else
        if a1.earned_label ~= nil then a1.earned_label else ""
    v1.updated_label = if a1 == nil then
        ""
    else
        if a1.updated_label ~= nil then a1.updated_label else ""
    v1.experience_label = if a1 == nil then
        ""
    else
        if a1.experience_label ~= nil then a1.experience_label else ""
    v1.rarity_label = if a1 == nil then
        ""
    else
        if a1.rarity_label ~= nil then a1.rarity_label else ""
    v1.won_yesterday_label = if a1 == nil then
        ""
    else
        if a1.won_yesterday_label ~= nil then a1.won_yesterday_label else ""
    v1.won_ever_label = if a1 == nil then
        ""
    else
        if a1.won_ever_label ~= nil then a1.won_ever_label else ""

    return (setmetatable(v1, u161))
end

function u161:encode() -- Line: 1715; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.type_label ~= nil and self.type_label ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.type_label)
        v3 = v1
        v4 = v2
    end

    if self.earned_label ~= nil and self.earned_label ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.earned_label)
        v3 = v1
        v4 = v2
    end

    if self.updated_label ~= nil and self.updated_label ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.updated_label)
        v3 = v1
        v4 = v2
    end

    if self.experience_label ~= nil and self.experience_label ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.experience_label)
        v3 = v1
        v4 = v2
    end

    if self.rarity_label ~= nil and self.rarity_label ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.rarity_label)
        v3 = v1
        v4 = v2
    end

    if self.won_yesterday_label ~= nil and self.won_yesterday_label ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 6, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.won_yesterday_label)
        v3 = v1
        v4 = v2
    end

    if self.won_ever_label ~= nil and self.won_ever_label ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 7, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.won_ever_label)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u161.decode(a1) -- Line: 1761; upvalues: u161 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u161.new()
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
            v6.type_label = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.earned_label = buffer.tostring(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.updated_label = buffer.tostring(v4)
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.experience_label = buffer.tostring(v4)
        elseif v1 == 5 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.rarity_label = buffer.tostring(v4)
        elseif v1 == 6 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.won_yesterday_label = buffer.tostring(v4)
        elseif v1 ~= 7 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.won_ever_label = buffer.tostring(v4)
        end
    end

    return v6
end

function u161:jsonEncode() -- Line: 1836
    local v1 = {}

    if self.type_label ~= nil and self.type_label ~= "" then
        v1.typeLabel = self.type_label
    end

    if self.earned_label ~= nil and self.earned_label ~= "" then
        v1.earnedLabel = self.earned_label
    end

    if self.updated_label ~= nil and self.updated_label ~= "" then
        v1.updatedLabel = self.updated_label
    end

    if self.experience_label ~= nil and self.experience_label ~= "" then
        v1.experienceLabel = self.experience_label
    end

    if self.rarity_label ~= nil and self.rarity_label ~= "" then
        v1.rarityLabel = self.rarity_label
    end

    if self.won_yesterday_label ~= nil and self.won_yesterday_label ~= "" then
        v1.wonYesterdayLabel = self.won_yesterday_label
    end

    if self.won_ever_label ~= nil and self.won_ever_label ~= "" then
        v1.wonEverLabel = self.won_ever_label
    end

    return v1
end

function u161.jsonDecode(a1) -- Line: 1872; upvalues: u161 (val); types: a1: table
    local v1 = u161.new()

    if a1.type_label ~= nil then
        v1.type_label = a1.type_label
    end

    if a1.typeLabel ~= nil then
        v1.type_label = a1.typeLabel
    end

    if a1.earned_label ~= nil then
        v1.earned_label = a1.earned_label
    end

    if a1.earnedLabel ~= nil then
        v1.earned_label = a1.earnedLabel
    end

    if a1.updated_label ~= nil then
        v1.updated_label = a1.updated_label
    end

    if a1.updatedLabel ~= nil then
        v1.updated_label = a1.updatedLabel
    end

    if a1.experience_label ~= nil then
        v1.experience_label = a1.experience_label
    end

    if a1.experienceLabel ~= nil then
        v1.experience_label = a1.experienceLabel
    end

    if a1.rarity_label ~= nil then
        v1.rarity_label = a1.rarity_label
    end

    if a1.rarityLabel ~= nil then
        v1.rarity_label = a1.rarityLabel
    end

    if a1.won_yesterday_label ~= nil then
        v1.won_yesterday_label = a1.won_yesterday_label
    end

    if a1.wonYesterdayLabel ~= nil then
        v1.won_yesterday_label = a1.wonYesterdayLabel
    end

    if a1.won_ever_label ~= nil then
        v1.won_ever_label = a1.won_ever_label
    end

    if a1.wonEverLabel ~= nil then
        v1.won_ever_label = a1.wonEverLabel
    end

    return v1
end

u161.descriptor = {
    name = "BadgeDetailsContent_LocalizedLiterals_InfoTable",
    fullName = "roblox.apppageplatform.badges.v1beta1.InfoTable",
}
u19.BadgeDetailsContent_LocalizedLiterals_InfoTable = u161

typeRegistry.default:register(u19.BadgeDetailsContent_LocalizedLiterals_InfoTable)

local u173 = {}
u173.__index = u173

function u173.new(a1) -- Line: 1952; upvalues: u173 (val); types: a1: table?
    local v1 = {share = if a1 == nil then "" else if a1.share ~= nil then a1.share else ""}
    v1.report = if a1 == nil then "" else if a1.report ~= nil then a1.report else ""

    return (setmetatable(v1, u173))
end

function u173:encode() -- Line: 1964; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.share ~= nil and self.share ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.share)
        v3 = v1
        v4 = v2
    end

    if self.report ~= nil and self.report ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.report)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u173.decode(a1) -- Line: 1985; upvalues: u173 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u173.new()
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
            v6.share = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.report = buffer.tostring(v4)
        end
    end

    return v6
end

function u173:jsonEncode() -- Line: 2035
    local v1 = {}

    if self.share ~= nil and self.share ~= "" then
        v1.share = self.share
    end

    if self.report ~= nil and self.report ~= "" then
        v1.report = self.report
    end

    return v1
end

function u173.jsonDecode(a1) -- Line: 2051; upvalues: u173 (val); types: a1: table
    local v1 = u173.new()

    if a1.share ~= nil then
        v1.share = a1.share
    end

    if a1.report ~= nil then
        v1.report = a1.report
    end

    return v1
end

u173.descriptor = {
    name = "BadgeDetailsContent_LocalizedLiterals_ActionModule",
    fullName = "roblox.apppageplatform.badges.v1beta1.ActionModule",
}
u19.BadgeDetailsContent_LocalizedLiterals_ActionModule = u173

typeRegistry.default:register(u19.BadgeDetailsContent_LocalizedLiterals_ActionModule)

local u185 = {}
u185.__index = u185

function u185.new(a1) -- Line: 2083; upvalues: u185 (val); types: a1: table?
    local v1 = {
        report = if a1 == nil then "" else if a1.report ~= nil then a1.report else "",
    }
    v1.remove = if a1 == nil then "" else if a1.remove ~= nil then a1.remove else ""

    return (setmetatable(v1, u185))
end

function u185:encode() -- Line: 2095; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.report ~= nil and self.report ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.report)
        v3 = v1
        v4 = v2
    end

    if self.remove ~= nil and self.remove ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.remove)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u185.decode(a1) -- Line: 2116; upvalues: u185 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u185.new()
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
            v6.report = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.remove = buffer.tostring(v4)
        end
    end

    return v6
end

function u185:jsonEncode() -- Line: 2166
    local v1 = {}

    if self.report ~= nil and self.report ~= "" then
        v1.report = self.report
    end

    if self.remove ~= nil and self.remove ~= "" then
        v1.remove = self.remove
    end

    return v1
end

function u185.jsonDecode(a1) -- Line: 2182; upvalues: u185 (val); types: a1: table
    local v1 = u185.new()

    if a1.report ~= nil then
        v1.report = a1.report
    end

    if a1.remove ~= nil then
        v1.remove = a1.remove
    end

    return v1
end

u185.descriptor = {
    name = "BadgeDetailsContent_LocalizedLiterals_OverflowMenu",
    fullName = "roblox.apppageplatform.badges.v1beta1.OverflowMenu",
}
u19.BadgeDetailsContent_LocalizedLiterals_OverflowMenu = u185

typeRegistry.default:register(u19.BadgeDetailsContent_LocalizedLiterals_OverflowMenu)

return {
    BadgeDetailsPageRequest = u19.BadgeDetailsPageRequest,
    BadgeDetailsPageResponse = u19.BadgeDetailsPageResponse,
    BadgeDetailsPageV2Response = u19.BadgeDetailsPageV2Response,
    BadgeDetailsPageEntry = u19.BadgeDetailsPageEntry,
    BadgeDetailsContent = u19.BadgeDetailsContent,
    BadgeDetailsContent_LocalizedLiterals = u19.BadgeDetailsContent_LocalizedLiterals,
    BadgeDetailsContent_LocalizedLiterals_InfoTable = u19.BadgeDetailsContent_LocalizedLiterals_InfoTable,
    BadgeDetailsContent_LocalizedLiterals_ActionModule = u19.BadgeDetailsContent_LocalizedLiterals_ActionModule,
    BadgeDetailsContent_LocalizedLiterals_OverflowMenu = u19.BadgeDetailsContent_LocalizedLiterals_OverflowMenu,
}