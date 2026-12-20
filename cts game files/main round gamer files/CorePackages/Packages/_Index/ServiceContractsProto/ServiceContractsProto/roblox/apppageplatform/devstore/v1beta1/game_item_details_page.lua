-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.devstore.v1beta1.game_item_details_page
-- Decompile time: 21.69 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities)
local hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content)
local template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
local page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
local u56 = {}
u56.__index = u56

function u56.new(a1) -- Line: 167; upvalues: u19 (val), u56 (val); types: a1: table?
    local v1 = {
        item_id = if a1 == nil then "" else if a1.item_id ~= nil then a1.item_id else "",
    }
    local item_type = if a1 == nil then
        assert(u19.GameItemType.fromNumber(0), "Enum has no 0 default")
    else
        if a1.item_type ~= nil then
            a1.item_type
        else
            assert(u19.GameItemType.fromNumber(0), "Enum has no 0 default")
    v1.item_type = item_type
    v1.universe_id = if a1 == nil then 0 else if a1.universe_id ~= nil then a1.universe_id else 0
    v1.client_capabilities = if a1 == nil then
        nil
    else
        if a1.client_capabilities ~= nil then a1.client_capabilities else nil

    return (setmetatable(v1, u56))
end

function u56:encode() -- Line: 182; upvalues: proto (val), u19 (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.item_id ~= nil and self.item_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.item_id)
        v3 = v1
        v4 = v2
    end

    if self.item_type ~= nil then
        if self.item_type == nil then
            if self.item_type ~= u19.GameItemType.fromNumber(0) then
                v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
                v1, v2 = proto.writeVarInt(v1, v2, u19.GameItemType.toNumber(self.item_type))
                v3 = v1
                v4 = v2
            end
        elseif self.item_type ~= 0 or self.item_type ~= u19.GameItemType.fromNumber(0) then
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.GameItemType.toNumber(self.item_type))
            v3 = v1
            v4 = v2
        end
    end

    if self.universe_id ~= nil and self.universe_id ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.universe_id)
        v3 = v1
        v4 = v2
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

function u56.decode(a1)
    -- Line: 215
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
                v6.item_id = buffer.tostring(v4)
            elseif v1 ~= 4 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.client_capabilities = client_capabilities.ClientCapabilities.decode(v4)
            end
        elseif v1 == 2 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.item_type = u19.GameItemType.fromNumber(v3) or v3
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.universe_id = v4
        end
    end

    return v6
end

function u56:jsonEncode() -- Line: 274; upvalues: u19 (val)
    local v1 = {}

    if self.item_id ~= nil and self.item_id ~= "" then
        v1.itemId = self.item_id
    end

    if self.item_type ~= nil then
        local item_type_2

        if self.item_type == nil then
            if self.item_type ~= u19.GameItemType.fromNumber(0) then
                item_type_2 = if typeof(self.item_type) ~= "number" then
                    u19.GameItemType.toNumber(self.item_type)
                else
                    self.item_type
                v1.itemType = item_type_2
            end
        elseif self.item_type ~= 0 or self.item_type ~= u19.GameItemType.fromNumber(0) then
            item_type_2 = if typeof(self.item_type) ~= "number" then
                u19.GameItemType.toNumber(self.item_type)
            else
                self.item_type
            v1.itemType = item_type_2
        end
    end

    if self.universe_id ~= nil and self.universe_id ~= 0 then
        v1.universeId = self.universe_id
    end

    if self.client_capabilities ~= nil then
        v1.clientCapabilities = self.client_capabilities:jsonEncode()
    end

    return v1
end

function u56.jsonDecode(a1)
    -- Line: 301
    -- upvalues: u56 (val), u19 (val), client_capabilities (val)
    -- types: a1: table
    local v1 = u56.new()

    if a1.item_id ~= nil then
        v1.item_id = a1.item_id
    end

    if a1.itemId ~= nil then
        v1.item_id = a1.itemId
    end

    if a1.item_type ~= nil then
        local item_type_2 = if typeof(a1.item_type) ~= "number" then
            u19.GameItemType.fromName(a1.item_type) or a1.item_type
        else
            u19.GameItemType.fromNumber(a1.item_type) or a1.item_type
        v1.item_type = item_type_2
    end

    if a1.itemType ~= nil then
        local itemType_2 = if typeof(a1.itemType) ~= "number" then
            u19.GameItemType.fromName(a1.itemType) or a1.itemType
        else
            u19.GameItemType.fromNumber(a1.itemType) or a1.itemType
        v1.item_type = itemType_2
    end

    if a1.universe_id ~= nil then
        v1.universe_id = a1.universe_id
    end

    if a1.universeId ~= nil then
        v1.universe_id = a1.universeId
    end

    if a1.client_capabilities ~= nil then
        v1.client_capabilities = client_capabilities.ClientCapabilities.jsonDecode(a1.client_capabilities)
    end

    if a1.clientCapabilities ~= nil then
        v1.client_capabilities = client_capabilities.ClientCapabilities.jsonDecode(a1.clientCapabilities)
    end

    return v1
end

u56.descriptor = {
    name = "GameItemDetailsPageRequest",
    fullName = "roblox.apppageplatform.devstore.v1beta1.GameItemDetailsPageRequest",
}
u19.GameItemDetailsPageRequest = u56

typeRegistry.default:register(u19.GameItemDetailsPageRequest)

local u68 = {}
u68.__index = u68

function u68.new(a1) -- Line: 363; upvalues: u68 (val); types: a1: table?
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

    return (setmetatable(v1, u68))
end

function u68:encode() -- Line: 374; upvalues: proto (val)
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

function u68.decode(a1)
    -- Line: 424
    -- upvalues: u68 (val), proto (val), page_entry_content (val), hydration_content (val), u19 (val)
    -- upvalues: template_entry (val)
    -- types: a1: buffer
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

            table.insert(v6.page_entries, (page_entry_content.UniversalPageEntry.decode(v4)))
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.hydration_data = hydration_content.HydrationContent.decode(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.GameItemDetailsPageResponse_TemplatesEntry.decode(v4)
            v5 = template_entry.TemplateEntry.new()
            v6.templates[v4.key or ""] = v4.value or v5
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.GameItemDetailsPageResponse_LocalizedLiteralsEntry.decode(v4)
            v6.localized_literals[v4.key or ""] = v4.value or ""
        end
    end

    return v6
end

function u68:jsonEncode() -- Line: 500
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

function u68.jsonDecode(a1)
    -- Line: 534
    -- upvalues: u68 (val), page_entry_content (val), hydration_content (val), template_entry (val)
    -- types: a1: table
    local v1
    local v2 = u68.new()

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

u68.descriptor = {
    name = "GameItemDetailsPageResponse",
    fullName = "roblox.apppageplatform.devstore.v1beta1.GameItemDetailsPageResponse",
}
u19.GameItemDetailsPageResponse = u68

typeRegistry.default:register(u19.GameItemDetailsPageResponse)

local u80 = {}
u80.__index = u80

function u80.new(a1) -- Line: 617; upvalues: u80 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u80))
end

function u80:encode() -- Line: 626; upvalues: proto (val)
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

function u80.decode(a1) -- Line: 648; upvalues: u80 (val), proto (val), template_entry (val); types: a1: buffer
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
            v6.value = template_entry.TemplateEntry.decode(v4)
        end
    end

    return v6
end

function u80:jsonEncode() -- Line: 698
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u80.jsonDecode(a1) -- Line: 714; upvalues: u80 (val), template_entry (val); types: a1: table
    local v1 = u80.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = template_entry.TemplateEntry.jsonDecode(a1.value)
    end

    return v1
end

u80.descriptor = {
    name = "GameItemDetailsPageResponse_TemplatesEntry",
    fullName = "roblox.apppageplatform.devstore.v1beta1.TemplatesEntry",
}
u19.GameItemDetailsPageResponse_TemplatesEntry = u80

typeRegistry.default:register(u19.GameItemDetailsPageResponse_TemplatesEntry)

local u92 = {}
u92.__index = u92

function u92.new(a1) -- Line: 745; upvalues: u92 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u92))
end

function u92:encode() -- Line: 757; upvalues: proto (val)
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

function u92.decode(a1) -- Line: 778; upvalues: u92 (val), proto (val); types: a1: buffer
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
            v6.value = buffer.tostring(v4)
        end
    end

    return v6
end

function u92:jsonEncode() -- Line: 828
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u92.jsonDecode(a1) -- Line: 844; upvalues: u92 (val); types: a1: table
    local v1 = u92.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u92.descriptor = {
    name = "GameItemDetailsPageResponse_LocalizedLiteralsEntry",
    fullName = "roblox.apppageplatform.devstore.v1beta1.LocalizedLiteralsEntry",
}
u19.GameItemDetailsPageResponse_LocalizedLiteralsEntry = u92

typeRegistry.default:register(u19.GameItemDetailsPageResponse_LocalizedLiteralsEntry)

u19.GameItemType = {
    fromNumber = function(a1) -- Line: 872; types: a1: number
        if a1 == 0 then
            return "GAME_ITEM_TYPE_INVALID"
        end

        if a1 == 1 then
            return "GAME_ITEM_TYPE_GAME_PASS"
        end

        if a1 == 2 then
            return "GAME_ITEM_TYPE_DEVELOPER_PRODUCT"
        end

        if a1 == 3 then
            return "GAME_ITEM_TYPE_SUBSCRIPTION"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 886
        if a1 == "GAME_ITEM_TYPE_INVALID" then
            return 0
        end

        if a1 == "GAME_ITEM_TYPE_GAME_PASS" then
            return 1
        end

        if a1 == "GAME_ITEM_TYPE_DEVELOPER_PRODUCT" then
            return 2
        end

        if a1 == "GAME_ITEM_TYPE_SUBSCRIPTION" then
            return 3
        end

        return a1
    end,
    fromName = function(a1) -- Line: 900; types: a1: string
        if a1 == "GAME_ITEM_TYPE_INVALID" then
            return "GAME_ITEM_TYPE_INVALID"
        end

        if a1 == "GAME_ITEM_TYPE_GAME_PASS" then
            return "GAME_ITEM_TYPE_GAME_PASS"
        end

        if a1 == "GAME_ITEM_TYPE_DEVELOPER_PRODUCT" then
            return "GAME_ITEM_TYPE_DEVELOPER_PRODUCT"
        end

        if a1 == "GAME_ITEM_TYPE_SUBSCRIPTION" then
            return "GAME_ITEM_TYPE_SUBSCRIPTION"
        end

        return nil
    end,
}

return {
    GameItemDetailsPageRequest = u19.GameItemDetailsPageRequest,
    GameItemDetailsPageResponse = u19.GameItemDetailsPageResponse,
    GameItemType = u19.GameItemType,
}