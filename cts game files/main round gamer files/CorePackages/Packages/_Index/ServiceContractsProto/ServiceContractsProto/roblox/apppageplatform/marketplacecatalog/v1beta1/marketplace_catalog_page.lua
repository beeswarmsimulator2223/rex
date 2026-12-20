-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.marketplacecatalog.v1beta1.marketplace_catalog_page
-- Decompile time: 34.82 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content)
local template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
local page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
local u47 = {}
u47.__index = u47

function u47.new(a1) -- Line: 218; upvalues: u47 (val); types: a1: table?
    local v1 = {
        request_id = if a1 == nil then "" else if a1.request_id ~= nil then a1.request_id else "",
    }
    v1.context = if a1 == nil then "" else if a1.context ~= nil then a1.context else ""
    v1.screen_size = if a1 == nil then
        ""
    else
        if a1.screen_size ~= nil then a1.screen_size else ""
    v1.pagination = if a1 == nil then nil else if a1.pagination ~= nil then a1.pagination else nil
    v1.config_key = if a1 == nil then "" else if a1.config_key ~= nil then a1.config_key else ""
    v1.surface_key = if a1 == nil then
        ""
    else
        if a1.surface_key ~= nil then a1.surface_key else ""

    return (setmetatable(v1, u47))
end

function u47:encode() -- Line: 231; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.request_id ~= nil and self.request_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.request_id)
        v3 = v1
        v4 = v2
    end

    if self.context ~= nil and self.context ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.context)
        v3 = v1
        v4 = v2
    end

    if self.screen_size ~= nil and self.screen_size ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.screen_size)
        v3 = v1
        v4 = v2
    end

    if self.pagination ~= nil then
        local v5
        v1 = self.pagination:encode()
        v2, v5 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    if self.config_key ~= nil and self.config_key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.config_key)
        v3 = v1
        v4 = v2
    end

    if self.surface_key ~= nil and self.surface_key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 6, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.surface_key)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u47.decode(a1) -- Line: 271; upvalues: u47 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u47.new()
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
            v6.request_id = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.context = buffer.tostring(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.screen_size = buffer.tostring(v4)
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.pagination = u19.RequestPagination.decode(v4)
        elseif v1 == 5 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.config_key = buffer.tostring(v4)
        elseif v1 ~= 6 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.surface_key = buffer.tostring(v4)
        end
    end

    return v6
end

function u47:jsonEncode() -- Line: 339
    local v1 = {}

    if self.request_id ~= nil and self.request_id ~= "" then
        v1.requestId = self.request_id
    end

    if self.context ~= nil and self.context ~= "" then
        v1.context = self.context
    end

    if self.screen_size ~= nil and self.screen_size ~= "" then
        v1.screenSize = self.screen_size
    end

    if self.pagination ~= nil then
        v1.pagination = self.pagination:jsonEncode()
    end

    if self.config_key ~= nil and self.config_key ~= "" then
        v1.configKey = self.config_key
    end

    if self.surface_key ~= nil and self.surface_key ~= "" then
        v1.surfaceKey = self.surface_key
    end

    return v1
end

function u47.jsonDecode(a1) -- Line: 369; upvalues: u47 (val), u19 (val); types: a1: table
    local v1 = u47.new()

    if a1.request_id ~= nil then
        v1.request_id = a1.request_id
    end

    if a1.requestId ~= nil then
        v1.request_id = a1.requestId
    end

    if a1.context ~= nil then
        v1.context = a1.context
    end

    if a1.screen_size ~= nil then
        v1.screen_size = a1.screen_size
    end

    if a1.screenSize ~= nil then
        v1.screen_size = a1.screenSize
    end

    if a1.pagination ~= nil then
        v1.pagination = u19.RequestPagination.jsonDecode(a1.pagination)
    end

    if a1.config_key ~= nil then
        v1.config_key = a1.config_key
    end

    if a1.configKey ~= nil then
        v1.config_key = a1.configKey
    end

    if a1.surface_key ~= nil then
        v1.surface_key = a1.surface_key
    end

    if a1.surfaceKey ~= nil then
        v1.surface_key = a1.surfaceKey
    end

    return v1
end

u47.descriptor = {
    name = "MarketplaceCatalogPageRequest",
    fullName = "roblox.apppageplatform.marketplacecatalog.v1beta1.MarketplaceCatalogPageRequest",
}
u19.MarketplaceCatalogPageRequest = u47

typeRegistry.default:register(u19.MarketplaceCatalogPageRequest)

local u59 = {}
u59.__index = u59

function u59.new(a1) -- Line: 429; upvalues: u59 (val); types: a1: table?
    local v1 = {
        cursor = if a1 == nil then nil else if a1.cursor ~= nil then a1.cursor else nil,
    }
    v1.page_size = if a1 == nil then nil else if a1.page_size ~= nil then a1.page_size else nil
    v1.direction = if a1 == nil then nil else if a1.direction ~= nil then a1.direction else nil

    return (setmetatable(v1, u59))
end

function u59:encode() -- Line: 437; upvalues: proto (val), u19 (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.cursor ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.cursor)
        v3 = v1
        v4 = v2
    end

    if self.page_size ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.page_size)
        v3 = v1
        v4 = v2
    end

    if self.direction ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, u19.PaginationDirection.toNumber(self.direction))
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u59.decode(a1) -- Line: 462; upvalues: u59 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u59.new()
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
                v6.cursor = buffer.tostring(v4)
            end
        elseif v1 == 2 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.page_size = v4
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.direction = u19.PaginationDirection.fromNumber(v3) or v3
        end
    end

    return v6
end

function u59:jsonEncode() -- Line: 515; upvalues: u19 (val)
    local v1 = {}

    if self.cursor ~= nil then
        v1.cursor = self.cursor
    end

    if self.page_size ~= nil then
        v1.pageSize = self.page_size
    end

    if self.direction ~= nil then
        local direction_2 = if typeof(self.direction) ~= "number" then
            u19.PaginationDirection.toNumber(self.direction)
        else
            self.direction
        v1.direction = direction_2
    end

    return v1
end

function u59.jsonDecode(a1) -- Line: 535; upvalues: u59 (val), u19 (val); types: a1: table
    local v1 = u59.new()

    if a1.cursor ~= nil then
        v1.cursor = a1.cursor
    end

    if a1.page_size ~= nil then
        v1.page_size = a1.page_size
    end

    if a1.pageSize ~= nil then
        v1.page_size = a1.pageSize
    end

    if a1.direction ~= nil then
        local direction_2 = if typeof(a1.direction) ~= "number" then
            u19.PaginationDirection.fromName(a1.direction) or a1.direction
        else
            u19.PaginationDirection.fromNumber(a1.direction) or a1.direction
        v1.direction = direction_2
    end

    return v1
end

u59.descriptor = {
    name = "RequestPagination",
    fullName = "roblox.apppageplatform.marketplacecatalog.v1beta1.RequestPagination",
}
u19.RequestPagination = u59

typeRegistry.default:register(u19.RequestPagination)

local u71 = {}
u71.__index = u71

function u71.new(a1) -- Line: 573; upvalues: u71 (val); types: a1: table?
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

    return (setmetatable(v1, u71))
end

function u71:encode() -- Line: 585; upvalues: proto (val)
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

function u71.decode(a1)
    -- Line: 641
    -- upvalues: u71 (val), proto (val), page_entry_content (val), hydration_content (val), u19 (val)
    -- upvalues: template_entry (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u71.new()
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
            v4 = u19.MarketplaceCatalogPageResponse_TemplatesEntry.decode(v4)
            v5 = template_entry.TemplateEntry.new()
            v6.templates[v4.key or ""] = v4.value or v5
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.MarketplaceCatalogPageResponse_LocalizedLiteralsEntry.decode(v4)
            v6.localized_literals[v4.key or ""] = v4.value or ""
        elseif v1 ~= 5 then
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

function u71:jsonEncode() -- Line: 722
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

function u71.jsonDecode(a1)
    -- Line: 760
    -- upvalues: u71 (val), page_entry_content (val), hydration_content (val), template_entry (val), u19 (val)
    -- types: a1: table
    local v1
    local v2 = u71.new()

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
        v2.pagination = u19.Pagination.jsonDecode(a1.pagination)
    end

    return v2
end

u71.descriptor = {
    name = "MarketplaceCatalogPageResponse",
    fullName = "roblox.apppageplatform.marketplacecatalog.v1beta1.MarketplaceCatalogPageResponse",
}
u19.MarketplaceCatalogPageResponse = u71

typeRegistry.default:register(u19.MarketplaceCatalogPageResponse)

local u83 = {}
u83.__index = u83

function u83.new(a1) -- Line: 847; upvalues: u83 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u83))
end

function u83:encode() -- Line: 856; upvalues: proto (val)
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

function u83.decode(a1) -- Line: 878; upvalues: u83 (val), proto (val), template_entry (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u83.new()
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

function u83:jsonEncode() -- Line: 928
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u83.jsonDecode(a1) -- Line: 944; upvalues: u83 (val), template_entry (val); types: a1: table
    local v1 = u83.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = template_entry.TemplateEntry.jsonDecode(a1.value)
    end

    return v1
end

u83.descriptor = {
    name = "MarketplaceCatalogPageResponse_TemplatesEntry",
    fullName = "roblox.apppageplatform.marketplacecatalog.v1beta1.TemplatesEntry",
}
u19.MarketplaceCatalogPageResponse_TemplatesEntry = u83

typeRegistry.default:register(u19.MarketplaceCatalogPageResponse_TemplatesEntry)

local u95 = {}
u95.__index = u95

function u95.new(a1) -- Line: 975; upvalues: u95 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u95))
end

function u95:encode() -- Line: 987; upvalues: proto (val)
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

function u95.decode(a1) -- Line: 1008; upvalues: u95 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u95.new()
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

function u95:jsonEncode() -- Line: 1058
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u95.jsonDecode(a1) -- Line: 1074; upvalues: u95 (val); types: a1: table
    local v1 = u95.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u95.descriptor = {
    name = "MarketplaceCatalogPageResponse_LocalizedLiteralsEntry",
    fullName = "roblox.apppageplatform.marketplacecatalog.v1beta1.LocalizedLiteralsEntry",
}
u19.MarketplaceCatalogPageResponse_LocalizedLiteralsEntry = u95

typeRegistry.default:register(u19.MarketplaceCatalogPageResponse_LocalizedLiteralsEntry)

local u107 = {}
u107.__index = u107

function u107.new(a1) -- Line: 1105; upvalues: u107 (val); types: a1: table?
    return (setmetatable(
        {
            next_cursor = if a1 == nil then nil else if a1.next_cursor ~= nil then a1.next_cursor else nil,
        },
        u107
    ))
end

function u107:encode() -- Line: 1111; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.next_cursor ~= nil then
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

function u107.decode(a1) -- Line: 1125; upvalues: u107 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u107.new()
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

function u107:jsonEncode() -- Line: 1168
    local v1 = {}

    if self.next_cursor ~= nil then
        v1.nextCursor = self.next_cursor
    end

    return v1
end

function u107.jsonDecode(a1) -- Line: 1178; upvalues: u107 (val); types: a1: table
    local v1 = u107.new()

    if a1.next_cursor ~= nil then
        v1.next_cursor = a1.next_cursor
    end

    if a1.nextCursor ~= nil then
        v1.next_cursor = a1.nextCursor
    end

    return v1
end

u107.descriptor = {name = "Pagination", fullName = "roblox.apppageplatform.marketplacecatalog.v1beta1.Pagination"}
u19.Pagination = u107

typeRegistry.default:register(u19.Pagination)

u19.PaginationDirection = {
    fromNumber = function(a1) -- Line: 1203; types: a1: number
        if a1 == 0 then
            return "PAGINATION_DIRECTION_INVALID"
        end

        if a1 == 1 then
            return "PAGINATION_DIRECTION_FORWARD"
        end

        if a1 == 2 then
            return "PAGINATION_DIRECTION_BACKWARD"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 1215
        if a1 == "PAGINATION_DIRECTION_INVALID" then
            return 0
        end

        if a1 == "PAGINATION_DIRECTION_FORWARD" then
            return 1
        end

        if a1 == "PAGINATION_DIRECTION_BACKWARD" then
            return 2
        end

        return a1
    end,
    fromName = function(a1) -- Line: 1227; types: a1: string
        if a1 == "PAGINATION_DIRECTION_INVALID" then
            return "PAGINATION_DIRECTION_INVALID"
        end

        if a1 == "PAGINATION_DIRECTION_FORWARD" then
            return "PAGINATION_DIRECTION_FORWARD"
        end

        if a1 == "PAGINATION_DIRECTION_BACKWARD" then
            return "PAGINATION_DIRECTION_BACKWARD"
        end

        return nil
    end,
}

return {
    MarketplaceCatalogPageRequest = u19.MarketplaceCatalogPageRequest,
    RequestPagination = u19.RequestPagination,
    MarketplaceCatalogPageResponse = u19.MarketplaceCatalogPageResponse,
    Pagination = u19.Pagination,
    PaginationDirection = u19.PaginationDirection,
}