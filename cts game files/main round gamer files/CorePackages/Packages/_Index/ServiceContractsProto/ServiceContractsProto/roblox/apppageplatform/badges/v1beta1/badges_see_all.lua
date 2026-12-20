-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.badges.v1beta1.badges_see_all
-- Decompile time: 51.06 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities)
local hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content)
local template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
local page_entry = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry)
local page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
local u65 = {}
u65.__index = u65

function u65.new(a1) -- Line: 294; upvalues: page_entry_content (val), u65 (val); types: a1: table?
    local v1 = {
        universe_id = if a1 == nil then 0 else if a1.universe_id ~= nil then a1.universe_id else 0,
    }
    v1.user_id = if a1 == nil then 0 else if a1.user_id ~= nil then a1.user_id else 0
    v1.page_size = if a1 == nil then 0 else if a1.page_size ~= nil then a1.page_size else 0
    v1.cursor = if a1 == nil then "" else if a1.cursor ~= nil then a1.cursor else ""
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

function u65:encode() -- Line: 312; upvalues: proto (val), page_entry_content (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.universe_id ~= nil and self.universe_id ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.universe_id)
        v3 = v1
        v4 = v2
    end

    if self.user_id ~= nil and self.user_id ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.user_id)
        v3 = v1
        v4 = v2
    end

    if self.page_size ~= nil and self.page_size ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.page_size)
        v3 = v1
        v4 = v2
    end

    if self.cursor ~= nil and self.cursor ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.cursor)
        v3 = v1
        v4 = v2
    end

    if self.page_entry_format ~= nil then
        if self.page_entry_format == nil then
            if self.page_entry_format ~= page_entry_content.PageEntryFormat.fromNumber(0) then
                v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.varint)
                v1, v2 = proto.writeVarInt(v1, v2, page_entry_content.PageEntryFormat.toNumber(self.page_entry_format))
                v3 = v1
                v4 = v2
            end
        elseif self.page_entry_format ~= 0
            or self.page_entry_format ~= page_entry_content.PageEntryFormat.fromNumber(0) then
            v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, page_entry_content.PageEntryFormat.toNumber(self.page_entry_format))
            v3 = v1
            v4 = v2
        end
    end

    if self.client_capabilities ~= nil then
        local v5
        v1 = self.client_capabilities:encode()
        v2, v5 = proto.writeTag(v3, v4, 6, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u65.decode(a1)
    -- Line: 365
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
            elseif v1 == 4 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.cursor = buffer.tostring(v4)
            elseif v1 ~= 6 then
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
            v6.universe_id = v4
        elseif v1 == 2 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.user_id = v4
        elseif v1 == 3 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.page_size = v4
        elseif v1 ~= 5 then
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

function u65:jsonEncode() -- Line: 437; upvalues: page_entry_content (val)
    local v1 = {}

    if self.universe_id ~= nil and self.universe_id ~= 0 then
        v1.universeId = self.universe_id
    end

    if self.user_id ~= nil and self.user_id ~= 0 then
        v1.userId = self.user_id
    end

    if self.page_size ~= nil and self.page_size ~= 0 then
        v1.pageSize = self.page_size
    end

    if self.cursor ~= nil and self.cursor ~= "" then
        v1.cursor = self.cursor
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
    -- Line: 478
    -- upvalues: u65 (val), page_entry_content (val), client_capabilities (val)
    -- types: a1: table
    local v1 = u65.new()

    if a1.universe_id ~= nil then
        v1.universe_id = a1.universe_id
    end

    if a1.universeId ~= nil then
        v1.universe_id = a1.universeId
    end

    if a1.user_id ~= nil then
        v1.user_id = a1.user_id
    end

    if a1.userId ~= nil then
        v1.user_id = a1.userId
    end

    if a1.page_size ~= nil then
        v1.page_size = a1.page_size
    end

    if a1.pageSize ~= nil then
        v1.page_size = a1.pageSize
    end

    if a1.cursor ~= nil then
        v1.cursor = a1.cursor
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

u65.descriptor = {name = "BadgesSeeAllRequest", fullName = "roblox.apppageplatform.badges.v1beta1.BadgesSeeAllRequest"}
u19.BadgesSeeAllRequest = u65

typeRegistry.default:register(u19.BadgesSeeAllRequest)

local u77 = {}
u77.__index = u77

function u77.new(a1) -- Line: 560; upvalues: u77 (val); types: a1: table?
    local v1 = {
        page_size = if a1 == nil then 0 else if a1.page_size ~= nil then a1.page_size else 0,
    }
    v1.next_cursor = if a1 == nil then
        ""
    else
        if a1.next_cursor ~= nil then a1.next_cursor else ""
    v1.prev_cursor = if a1 == nil then
        ""
    else
        if a1.prev_cursor ~= nil then a1.prev_cursor else ""
    v1.total = if a1 == nil then 0 else if a1.total ~= nil then a1.total else 0

    return (setmetatable(v1, u77))
end

function u77:encode() -- Line: 569; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.page_size ~= nil and self.page_size ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.page_size)
        v3 = v1
        v4 = v2
    end

    if self.next_cursor ~= nil and self.next_cursor ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.next_cursor)
        v3 = v1
        v4 = v2
    end

    if self.prev_cursor ~= nil and self.prev_cursor ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.prev_cursor)
        v3 = v1
        v4 = v2
    end

    if self.total ~= nil and self.total ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.total)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u77.decode(a1) -- Line: 598; upvalues: u77 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u77.new()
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
                v6.next_cursor = buffer.tostring(v4)
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.prev_cursor = buffer.tostring(v4)
            end
        elseif v1 == 1 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.page_size = v4
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.total = v4
        end
    end

    return v6
end

function u77:jsonEncode() -- Line: 656
    local v1 = {}

    if self.page_size ~= nil and self.page_size ~= 0 then
        v1.pageSize = self.page_size
    end

    if self.next_cursor ~= nil and self.next_cursor ~= "" then
        v1.nextCursor = self.next_cursor
    end

    if self.prev_cursor ~= nil and self.prev_cursor ~= "" then
        v1.prevCursor = self.prev_cursor
    end

    if self.total ~= nil and self.total ~= 0 then
        v1.total = self.total
    end

    return v1
end

function u77.jsonDecode(a1) -- Line: 678; upvalues: u77 (val); types: a1: table
    local v1 = u77.new()

    if a1.page_size ~= nil then
        v1.page_size = a1.page_size
    end

    if a1.pageSize ~= nil then
        v1.page_size = a1.pageSize
    end

    if a1.next_cursor ~= nil then
        v1.next_cursor = a1.next_cursor
    end

    if a1.nextCursor ~= nil then
        v1.next_cursor = a1.nextCursor
    end

    if a1.prev_cursor ~= nil then
        v1.prev_cursor = a1.prev_cursor
    end

    if a1.prevCursor ~= nil then
        v1.prev_cursor = a1.prevCursor
    end

    if a1.total ~= nil then
        v1.total = a1.total
    end

    return v1
end

u77.descriptor = {name = "Pagination", fullName = "roblox.apppageplatform.badges.v1beta1.Pagination"}
u19.Pagination = u77

typeRegistry.default:register(u19.Pagination)

local u89 = {}
u89.__index = u89

function u89.new(a1) -- Line: 726; upvalues: u89 (val); types: a1: table?
    local v1 = {
        section_title = if a1 == nil then "" else if a1.section_title ~= nil then a1.section_title else "",
    }
    v1.badges = if a1 == nil then {} else if a1.badges ~= nil then a1.badges else {}
    v1.collection_id = if a1 == nil then
        ""
    else
        if a1.collection_id ~= nil then a1.collection_id else ""
    v1.collection_position = if a1 == nil then
        ""
    else
        if a1.collection_position ~= nil then a1.collection_position else ""
    v1.universe_id = if a1 == nil then
        ""
    else
        if a1.universe_id ~= nil then a1.universe_id else ""

    return (setmetatable(v1, u89))
end

function u89:encode() -- Line: 738; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.section_title ~= nil and self.section_title ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.section_title)
        v3 = v1
        v4 = v2
    end

    if self.badges ~= nil and #self.badges > 0 then
        local v5, v6, v7

        for i, j in self.badges do
            v6 = j:encode()
            v7, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
            v7, v5 = proto.writeBuffer(v7, v5, v6, buffer.len(v6))
            v3 = v7
            v4 = v5
        end
    end

    if self.collection_id ~= nil and self.collection_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.collection_id)
        v3 = v1
        v4 = v2
    end

    if self.collection_position ~= nil and self.collection_position ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.collection_position)
        v3 = v1
        v4 = v2
    end

    if self.universe_id ~= nil and self.universe_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.universe_id)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u89.decode(a1) -- Line: 775; upvalues: u89 (val), proto (val), u19 (val); types: a1: buffer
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
            v6.section_title = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.badges, (u19.BadgesGridPageEntry_BadgeInputData.decode(v4)))
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.collection_id = buffer.tostring(v4)
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.collection_position = buffer.tostring(v4)
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.universe_id = buffer.tostring(v4)
        end
    end

    return v6
end

function u89:jsonEncode() -- Line: 838
    local v1 = {}

    if self.section_title ~= nil and self.section_title ~= "" then
        v1.sectionTitle = self.section_title
    end

    if self.badges ~= nil then
        local v2 = #self.badges

        if v2 > 0 then
            v2 = {}

            for i, j in self.badges do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.badges = v2
        end
    end

    if self.collection_id ~= nil and self.collection_id ~= "" then
        v1.collectionId = self.collection_id
    end

    if self.collection_position ~= nil and self.collection_position ~= "" then
        v1.collectionPosition = self.collection_position
    end

    if self.universe_id ~= nil and self.universe_id ~= "" then
        v1.universeId = self.universe_id
    end

    return v1
end

function u89.jsonDecode(a1) -- Line: 868; upvalues: u89 (val), u19 (val); types: a1: table
    local v1 = u89.new()

    if a1.section_title ~= nil then
        v1.section_title = a1.section_title
    end

    if a1.sectionTitle ~= nil then
        v1.section_title = a1.sectionTitle
    end

    if a1.badges ~= nil then
        local v2 = {}

        for i, j in a1.badges do
            table.insert(v2, (u19.BadgesGridPageEntry_BadgeInputData.jsonDecode(j)))
        end

        v1.badges = v2
    end

    if a1.collection_id ~= nil then
        v1.collection_id = a1.collection_id
    end

    if a1.collectionId ~= nil then
        v1.collection_id = a1.collectionId
    end

    if a1.collection_position ~= nil then
        v1.collection_position = a1.collection_position
    end

    if a1.collectionPosition ~= nil then
        v1.collection_position = a1.collectionPosition
    end

    if a1.universe_id ~= nil then
        v1.universe_id = a1.universe_id
    end

    if a1.universeId ~= nil then
        v1.universe_id = a1.universeId
    end

    return v1
end

u89.descriptor = {name = "BadgesGridPageEntry", fullName = "roblox.apppageplatform.badges.v1beta1.BadgesGridPageEntry"}
u19.BadgesGridPageEntry = u89

typeRegistry.default:register(u19.BadgesGridPageEntry)

local u101 = {}
u101.__index = u101

function u101.new(a1) -- Line: 929; upvalues: u101 (val); types: a1: table?
    return (setmetatable(
        {
            badge_id = if a1 == nil then "" else if a1.badge_id ~= nil then a1.badge_id else "",
        },
        u101
    ))
end

function u101:encode() -- Line: 937; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.badge_id ~= nil and self.badge_id ~= "" then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v1, v4 = proto.writeString(v1, v4, self.badge_id)
        v2 = v1
        v3 = v4
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u101.decode(a1) -- Line: 951; upvalues: u101 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u101.new()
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
            v5.badge_id = buffer.tostring(v3)
        end
    end

    return v5
end

function u101:jsonEncode() -- Line: 994
    local v1 = {}

    if self.badge_id ~= nil and self.badge_id ~= "" then
        v1.badgeId = self.badge_id
    end

    return v1
end

function u101.jsonDecode(a1) -- Line: 1004; upvalues: u101 (val); types: a1: table
    local v1 = u101.new()

    if a1.badge_id ~= nil then
        v1.badge_id = a1.badge_id
    end

    if a1.badgeId ~= nil then
        v1.badge_id = a1.badgeId
    end

    return v1
end

u101.descriptor = {
    name = "BadgesGridPageEntry_BadgeInputData",
    fullName = "roblox.apppageplatform.badges.v1beta1.BadgeInputData",
}
u19.BadgesGridPageEntry_BadgeInputData = u101

typeRegistry.default:register(u19.BadgesGridPageEntry_BadgeInputData)

local u113 = {}
u113.__index = u113

function u113.new(a1) -- Line: 1034; upvalues: u113 (val); types: a1: table?
    local v1 = {
        page_entry = if a1 == nil then nil else if a1.page_entry ~= nil then a1.page_entry else nil,
    }
    v1.kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil

    return (setmetatable(v1, u113))
end

function u113:encode() -- Line: 1041; upvalues: proto (val)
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

    if self.kind ~= nil and self.kind.type == "badges_grid" then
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

function u113.decode(a1)
    -- Line: 1064
    -- upvalues: u113 (val), proto (val), page_entry (val), u19 (val)
    -- types: a1: buffer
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
            v6.page_entry = page_entry.PageEntry.decode(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "badges_grid", value = u19.BadgesGridPageEntry.decode(v4)}
        end
    end

    return v6
end

function u113:jsonEncode() -- Line: 1112
    local v1 = {}

    if self.page_entry ~= nil then
        v1.pageEntry = self.page_entry:jsonEncode()
    end

    if self.kind ~= nil and self.kind.type == "badges_grid" then
        v1.badgesGrid = self.kind.value:jsonEncode()
    end

    return v1
end

function u113.jsonDecode(a1) -- Line: 1128; upvalues: u113 (val), page_entry (val), u19 (val); types: a1: table
    local v1 = u113.new()

    if a1.page_entry ~= nil then
        v1.page_entry = page_entry.PageEntry.jsonDecode(a1.page_entry)
    end

    if a1.pageEntry ~= nil then
        v1.page_entry = page_entry.PageEntry.jsonDecode(a1.pageEntry)
    end

    if a1.badges_grid ~= nil then
        v1.kind = {
            type = "badges_grid",
            value = u19.BadgesGridPageEntry.jsonDecode(a1.badges_grid),
        }
    end

    if a1.badgesGrid ~= nil then
        v1.kind = {
            type = "badges_grid",
            value = u19.BadgesGridPageEntry.jsonDecode(a1.badgesGrid),
        }
    end

    return v1
end

u113.descriptor = {
    name = "BadgesSeeAllPageEntry",
    fullName = "roblox.apppageplatform.badges.v1beta1.BadgesSeeAllPageEntry",
}
u19.BadgesSeeAllPageEntry = u113

typeRegistry.default:register(u19.BadgesSeeAllPageEntry)

local u125 = {}
u125.__index = u125

function u125.new(a1) -- Line: 1164; upvalues: u125 (val); types: a1: table?
    local v1 = {
        page_entries = if a1 == nil then {} else if a1.page_entries ~= nil then a1.page_entries else {},
    }
    v1.hydration_data = if a1 == nil then
        nil
    else
        if a1.hydration_data ~= nil then a1.hydration_data else nil
    v1.templates = if a1 == nil then {} else if a1.templates ~= nil then a1.templates else {}
    v1.pagination = if a1 == nil then nil else if a1.pagination ~= nil then a1.pagination else nil

    return (setmetatable(v1, u125))
end

function u125:encode() -- Line: 1173; upvalues: proto (val)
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
        v2 = self.hydration_data:encode()
        v3, v4 = proto.writeTag(v7, v8, 2, proto.wireTypes.lengthDelimited)
        v3, v4 = proto.writeBuffer(v3, v4, v2, buffer.len(v2))
        v7 = v3
        v8 = v4
    end

    if self.templates ~= nil and next(self.templates) ~= nil then
        local v9, v10

        for k, n in self.templates do
            v1, v9 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v9 = proto.writeString(v1, v9, k)
            v5 = v1
            v1 = n:encode()
            v9, v10 = proto.writeTag(v5, v9, 2, proto.wireTypes.lengthDelimited)
            v9, v10 = proto.writeBuffer(v9, v10, v1, buffer.len(v1))
            v5 = v9
            v6 = v10
            v9, v10 = proto.writeTag(v7, v8, 3, proto.wireTypes.lengthDelimited)
            v9, v10 = proto.writeBuffer(v9, v10, v5, v6)
            v7 = v9
            v8 = v10
        end
    end

    if self.pagination ~= nil then
        v2 = self.pagination:encode()
        v3, v4 = proto.writeTag(v7, v8, 4, proto.wireTypes.lengthDelimited)
        v3, v4 = proto.writeBuffer(v3, v4, v2, buffer.len(v2))
        v7 = v3
        v8 = v4
    end

    v2 = buffer.create(v8)
    buffer.copy(v2, 0, v7, 0, v8)

    return v2
end

function u125.decode(a1)
    -- Line: 1216
    -- upvalues: u125 (val), proto (val), u19 (val), hydration_content (val), template_entry (val)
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

            table.insert(v6.page_entries, (u19.BadgesSeeAllPageEntry.decode(v4)))
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.hydration_data = hydration_content.HydrationContent.decode(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.BadgesSeeAllResponse_TemplatesEntry.decode(v4)
            v5 = template_entry.TemplateEntry.new()
            v6.templates[v4.key or ""] = v4.value or v5
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.pagination = u19.Pagination.decode(v4)
        end
    end

    return v6
end

function u125:jsonEncode() -- Line: 1282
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

    if self.pagination ~= nil then
        v2.pagination = self.pagination:jsonEncode()
    end

    return v2
end

function u125.jsonDecode(a1)
    -- Line: 1312
    -- upvalues: u125 (val), u19 (val), hydration_content (val), template_entry (val)
    -- types: a1: table
    local v1
    local v2 = u125.new()

    if a1.page_entries ~= nil then
        v1 = {}

        for i, j in a1.page_entries do
            table.insert(v1, (u19.BadgesSeeAllPageEntry.jsonDecode(j)))
        end

        v2.page_entries = v1
    end

    if a1.pageEntries ~= nil then
        v1 = {}

        for k, n in a1.pageEntries do
            table.insert(v1, (u19.BadgesSeeAllPageEntry.jsonDecode(n)))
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

    if a1.pagination ~= nil then
        v2.pagination = u19.Pagination.jsonDecode(a1.pagination)
    end

    return v2
end

u125.descriptor = {name = "BadgesSeeAllResponse", fullName = "roblox.apppageplatform.badges.v1beta1.BadgesSeeAllResponse"}
u19.BadgesSeeAllResponse = u125

typeRegistry.default:register(u19.BadgesSeeAllResponse)

local u137 = {}
u137.__index = u137

function u137.new(a1) -- Line: 1375; upvalues: u137 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u137))
end

function u137:encode() -- Line: 1384; upvalues: proto (val)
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

function u137.decode(a1) -- Line: 1404; upvalues: u137 (val), proto (val), template_entry (val); types: a1: buffer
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

function u137:jsonEncode() -- Line: 1452
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u137.jsonDecode(a1) -- Line: 1466; upvalues: u137 (val), template_entry (val); types: a1: table
    local v1 = u137.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = template_entry.TemplateEntry.jsonDecode(a1.value)
    end

    return v1
end

u137.descriptor = {
    name = "BadgesSeeAllResponse_TemplatesEntry",
    fullName = "roblox.apppageplatform.badges.v1beta1.TemplatesEntry",
}
u19.BadgesSeeAllResponse_TemplatesEntry = u137

typeRegistry.default:register(u19.BadgesSeeAllResponse_TemplatesEntry)

local u149 = {}
u149.__index = u149

function u149.new(a1) -- Line: 1496; upvalues: u149 (val); types: a1: table?
    local v1 = {
        page_entries = if a1 == nil then {} else if a1.page_entries ~= nil then a1.page_entries else {},
    }
    v1.hydration_data = if a1 == nil then
        nil
    else
        if a1.hydration_data ~= nil then a1.hydration_data else nil
    v1.templates = if a1 == nil then {} else if a1.templates ~= nil then a1.templates else {}
    v1.pagination = if a1 == nil then nil else if a1.pagination ~= nil then a1.pagination else nil

    return (setmetatable(v1, u149))
end

function u149:encode() -- Line: 1505; upvalues: proto (val)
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
        v2 = self.hydration_data:encode()
        v3, v4 = proto.writeTag(v7, v8, 2, proto.wireTypes.lengthDelimited)
        v3, v4 = proto.writeBuffer(v3, v4, v2, buffer.len(v2))
        v7 = v3
        v8 = v4
    end

    if self.templates ~= nil and next(self.templates) ~= nil then
        local v9, v10

        for k, n in self.templates do
            v1, v9 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v9 = proto.writeString(v1, v9, k)
            v5 = v1
            v1 = n:encode()
            v9, v10 = proto.writeTag(v5, v9, 2, proto.wireTypes.lengthDelimited)
            v9, v10 = proto.writeBuffer(v9, v10, v1, buffer.len(v1))
            v5 = v9
            v6 = v10
            v9, v10 = proto.writeTag(v7, v8, 3, proto.wireTypes.lengthDelimited)
            v9, v10 = proto.writeBuffer(v9, v10, v5, v6)
            v7 = v9
            v8 = v10
        end
    end

    if self.pagination ~= nil then
        v2 = self.pagination:encode()
        v3, v4 = proto.writeTag(v7, v8, 4, proto.wireTypes.lengthDelimited)
        v3, v4 = proto.writeBuffer(v3, v4, v2, buffer.len(v2))
        v7 = v3
        v8 = v4
    end

    v2 = buffer.create(v8)
    buffer.copy(v2, 0, v7, 0, v8)

    return v2
end

function u149.decode(a1)
    -- Line: 1548
    -- upvalues: u149 (val), proto (val), page_entry_content (val), hydration_content (val), u19 (val)
    -- upvalues: template_entry (val)
    -- types: a1: buffer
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

            table.insert(v6.page_entries, (page_entry_content.UniversalPageEntry.decode(v4)))
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.hydration_data = hydration_content.HydrationContent.decode(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.BadgesSeeAllV2Response_TemplatesEntry.decode(v4)
            v5 = template_entry.TemplateEntry.new()
            v6.templates[v4.key or ""] = v4.value or v5
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.pagination = u19.Pagination.decode(v4)
        end
    end

    return v6
end

function u149:jsonEncode() -- Line: 1617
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

    if self.pagination ~= nil then
        v2.pagination = self.pagination:jsonEncode()
    end

    return v2
end

function u149.jsonDecode(a1)
    -- Line: 1647
    -- upvalues: u149 (val), page_entry_content (val), hydration_content (val), template_entry (val), u19 (val)
    -- types: a1: table
    local v1
    local v2 = u149.new()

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

    if a1.pagination ~= nil then
        v2.pagination = u19.Pagination.jsonDecode(a1.pagination)
    end

    return v2
end

u149.descriptor = {
    name = "BadgesSeeAllV2Response",
    fullName = "roblox.apppageplatform.badges.v1beta1.BadgesSeeAllV2Response",
}
u19.BadgesSeeAllV2Response = u149

typeRegistry.default:register(u19.BadgesSeeAllV2Response)

local u161 = {}
u161.__index = u161

function u161.new(a1) -- Line: 1716; upvalues: u161 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u161))
end

function u161:encode() -- Line: 1725; upvalues: proto (val)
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

function u161.decode(a1) -- Line: 1745; upvalues: u161 (val), proto (val), template_entry (val); types: a1: buffer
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

function u161:jsonEncode() -- Line: 1793
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u161.jsonDecode(a1) -- Line: 1807; upvalues: u161 (val), template_entry (val); types: a1: table
    local v1 = u161.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = template_entry.TemplateEntry.jsonDecode(a1.value)
    end

    return v1
end

u161.descriptor = {
    name = "BadgesSeeAllV2Response_TemplatesEntry",
    fullName = "roblox.apppageplatform.badges.v1beta1.TemplatesEntry",
}
u19.BadgesSeeAllV2Response_TemplatesEntry = u161

typeRegistry.default:register(u19.BadgesSeeAllV2Response_TemplatesEntry)

return {
    BadgesSeeAllRequest = u19.BadgesSeeAllRequest,
    Pagination = u19.Pagination,
    BadgesGridPageEntry = u19.BadgesGridPageEntry,
    BadgesGridPageEntry_BadgeInputData = u19.BadgesGridPageEntry_BadgeInputData,
    BadgesSeeAllPageEntry = u19.BadgesSeeAllPageEntry,
    BadgesSeeAllResponse = u19.BadgesSeeAllResponse,
    BadgesSeeAllV2Response = u19.BadgesSeeAllV2Response,
}