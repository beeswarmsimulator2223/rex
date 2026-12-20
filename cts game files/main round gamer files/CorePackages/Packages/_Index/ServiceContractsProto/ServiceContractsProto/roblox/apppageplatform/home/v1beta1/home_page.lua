-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.home.v1beta1.home_page
-- Decompile time: 38.78 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content)
local template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
local page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
local client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities)
local u56 = {}
u56.__index = u56

function u56.new(a1) -- Line: 269; upvalues: u56 (val); types: a1: table?
    local v1 = {
        session_id = if a1 == nil then "" else if a1.session_id ~= nil then a1.session_id else "",
    }
    v1.topic_ids = if a1 == nil then {} else if a1.topic_ids ~= nil then a1.topic_ids else {}
    v1.contextual_features = if a1 == nil then
        {}
    else
        if a1.contextual_features ~= nil then a1.contextual_features else {}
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
    v1.collection_layout = if a1 == nil then
        nil
    else
        if a1.collection_layout ~= nil then a1.collection_layout else nil

    return (setmetatable(v1, u56))
end

function u56:encode() -- Line: 287; upvalues: proto (val)
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = buffer.create(0)
    local v9 = 0

    if self.session_id ~= nil and self.session_id ~= "" then
        v3, v4 = proto.writeTag(v8, v9, 1, proto.wireTypes.lengthDelimited)
        v3, v4 = proto.writeString(v3, v4, self.session_id)
        v8 = v3
        v9 = v4
    end

    if self.topic_ids ~= nil and #self.topic_ids > 0 then
        for i, j in self.topic_ids do
            v6, v7 = proto.writeTag(v8, v9, 2, proto.wireTypes.lengthDelimited)
            v6, v7 = proto.writeString(v6, v7, j)
            v8 = v6
            v9 = v7
        end
    end

    if self.contextual_features ~= nil and next(self.contextual_features) ~= nil then
        for k, n in self.contextual_features do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, k)
            v1, v2 = proto.writeTag(v1, v2, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, n)
            v6 = v1
            v7 = v2
            v1, v2 = proto.writeTag(v8, v9, 3, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeBuffer(v1, v2, v6, v7)
            v8 = v1
            v9 = v2
        end
    end

    if self.cached_roblox_component_to_template_id ~= nil
        and next(self.cached_roblox_component_to_template_id) ~= nil then
        for m, i5 in self.cached_roblox_component_to_template_id do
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

    if self.client_capabilities ~= nil then
        v3 = self.client_capabilities:encode()
        v4, v5 = proto.writeTag(v8, v9, 5, proto.wireTypes.lengthDelimited)
        v4, v5 = proto.writeBuffer(v4, v5, v3, buffer.len(v3))
        v8 = v4
        v9 = v5
    end

    if self.collection_layout ~= nil then
        v3 = self.collection_layout:encode()
        v4, v5 = proto.writeTag(v8, v9, 6, proto.wireTypes.lengthDelimited)
        v4, v5 = proto.writeBuffer(v4, v5, v3, buffer.len(v3))
        v8 = v4
        v9 = v5
    end

    v3 = buffer.create(v9)
    buffer.copy(v3, 0, v8, 0, v9)

    return v3
end

function u56.decode(a1)
    -- Line: 349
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

            table.insert(v6.topic_ids, (buffer.tostring(v4)))
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HomePageRequest_ContextualFeaturesEntry.decode(v4)
            v6.contextual_features[v4.key or ""] = v4.value or ""
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HomePageRequest_CachedRobloxComponentToTemplateIdEntry.decode(v4)
            v6.cached_roblox_component_to_template_id[v4.key or ""] = v4.value or ""
        elseif v1 == 5 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.client_capabilities = client_capabilities.ClientCapabilities.decode(v4)
        elseif v1 ~= 6 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.collection_layout = u19.HomeCollectionLayoutInfo.decode(v4)
        end
    end

    return v6
end

function u56:jsonEncode() -- Line: 433
    local v1
    local v2 = {}

    if self.session_id ~= nil and self.session_id ~= "" then
        v2.sessionId = self.session_id
    end

    if self.topic_ids ~= nil then
        v1 = #self.topic_ids

        if v1 > 0 then
            v1 = {}

            for i, j in self.topic_ids do
                table.insert(v1, j)
            end

            v2.topicIds = v1
        end
    end

    if self.contextual_features ~= nil and next(self.contextual_features) ~= nil then
        v1 = {}

        for k, n in self.contextual_features do
            v1[k] = n
        end

        v2.contextualFeatures = v1
    end

    if self.cached_roblox_component_to_template_id ~= nil
        and next(self.cached_roblox_component_to_template_id) ~= nil then
        v1 = {}

        for m, i5 in self.cached_roblox_component_to_template_id do
            v1[m] = i5
        end

        v2.cachedRobloxComponentToTemplateId = v1
    end

    if self.client_capabilities ~= nil then
        v2.clientCapabilities = self.client_capabilities:jsonEncode()
    end

    if self.collection_layout ~= nil then
        v2.collectionLayout = self.collection_layout:jsonEncode()
    end

    return v2
end

function u56.jsonDecode(a1)
    -- Line: 478
    -- upvalues: u56 (val), client_capabilities (val), u19 (val)
    -- types: a1: table
    local v1
    local v2 = u56.new()

    if a1.session_id ~= nil then
        v2.session_id = a1.session_id
    end

    if a1.sessionId ~= nil then
        v2.session_id = a1.sessionId
    end

    if a1.topic_ids ~= nil then
        v1 = {}

        for i, j in a1.topic_ids do
            table.insert(v1, j)
        end

        v2.topic_ids = v1
    end

    if a1.topicIds ~= nil then
        v1 = {}

        for k, n in a1.topicIds do
            table.insert(v1, n)
        end

        v2.topic_ids = v1
    end

    if a1.contextual_features ~= nil then
        v1 = {}

        for m, i5 in a1.contextual_features do
            v1[m] = i5
        end

        v2.contextual_features = v1
    end

    if a1.contextualFeatures ~= nil then
        v1 = {}

        for i6, i7 in a1.contextualFeatures do
            v1[i6] = i7
        end

        v2.contextual_features = v1
    end

    if a1.cached_roblox_component_to_template_id ~= nil then
        v1 = {}

        for i8, i9 in a1.cached_roblox_component_to_template_id do
            v1[i8] = i9
        end

        v2.cached_roblox_component_to_template_id = v1
    end

    if a1.cachedRobloxComponentToTemplateId ~= nil then
        v1 = {}

        for i10, i11 in a1.cachedRobloxComponentToTemplateId do
            v1[i10] = i11
        end

        v2.cached_roblox_component_to_template_id = v1
    end

    if a1.client_capabilities ~= nil then
        v2.client_capabilities = client_capabilities.ClientCapabilities.jsonDecode(a1.client_capabilities)
    end

    if a1.clientCapabilities ~= nil then
        v2.client_capabilities = client_capabilities.ClientCapabilities.jsonDecode(a1.clientCapabilities)
    end

    if a1.collection_layout ~= nil then
        v2.collection_layout = u19.HomeCollectionLayoutInfo.jsonDecode(a1.collection_layout)
    end

    if a1.collectionLayout ~= nil then
        v2.collection_layout = u19.HomeCollectionLayoutInfo.jsonDecode(a1.collectionLayout)
    end

    return v2
end

u56.descriptor = {name = "HomePageRequest", fullName = "roblox.apppageplatform.home.v1beta1.HomePageRequest"}
u19.HomePageRequest = u56

typeRegistry.default:register(u19.HomePageRequest)

local u68 = {}
u68.__index = u68

function u68.new(a1) -- Line: 582; upvalues: u68 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u68))
end

function u68:encode() -- Line: 591; upvalues: proto (val)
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

function u68.decode(a1) -- Line: 610; upvalues: u68 (val), proto (val); types: a1: buffer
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

function u68:jsonEncode() -- Line: 658
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u68.jsonDecode(a1) -- Line: 672; upvalues: u68 (val); types: a1: table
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
    name = "HomePageRequest_ContextualFeaturesEntry",
    fullName = "roblox.apppageplatform.home.v1beta1.ContextualFeaturesEntry",
}
u19.HomePageRequest_ContextualFeaturesEntry = u68

typeRegistry.default:register(u19.HomePageRequest_ContextualFeaturesEntry)

local u80 = {}
u80.__index = u80

function u80.new(a1) -- Line: 703; upvalues: u80 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u80))
end

function u80:encode() -- Line: 715; upvalues: proto (val)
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

function u80.decode(a1) -- Line: 736; upvalues: u80 (val), proto (val); types: a1: buffer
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

function u80:jsonEncode() -- Line: 786
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u80.jsonDecode(a1) -- Line: 802; upvalues: u80 (val); types: a1: table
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
    name = "HomePageRequest_CachedRobloxComponentToTemplateIdEntry",
    fullName = "roblox.apppageplatform.home.v1beta1.CachedRobloxComponentToTemplateIdEntry",
}
u19.HomePageRequest_CachedRobloxComponentToTemplateIdEntry = u80

typeRegistry.default:register(u19.HomePageRequest_CachedRobloxComponentToTemplateIdEntry)

local u92 = {}
u92.__index = u92

function u92.new(a1) -- Line: 833; upvalues: u92 (val); types: a1: table?
    local v1 = {
        items_per_row = if a1 == nil then {} else if a1.items_per_row ~= nil then a1.items_per_row else {},
    }
    v1.rows_above_fold = if a1 == nil then
        0
    else
        if a1.rows_above_fold ~= nil then a1.rows_above_fold else 0

    return (setmetatable(v1, u92))
end

function u92:encode() -- Line: 840; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.items_per_row ~= nil and next(self.items_per_row) ~= nil then
        local v4, v5, v6, v7

        for i, j in self.items_per_row do
            v4, v5 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeString(v4, v5, i)
            v4, v5 = proto.writeTag(v4, v5, 2, proto.wireTypes.varint)
            v4, v5 = proto.writeVarInt(v4, v5, j)
            v6 = v4
            v7 = v5
            v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v6, v7)
            v2 = v4
            v3 = v5
        end
    end

    if self.rows_above_fold ~= nil and self.rows_above_fold ~= 0 then
        local v8
        v1, v8 = proto.writeTag(v2, v3, 2, proto.wireTypes.varint)
        v1, v8 = proto.writeVarInt(v1, v8, self.rows_above_fold)
        v2 = v1
        v3 = v8
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u92.decode(a1) -- Line: 867; upvalues: u92 (val), proto (val), u19 (val); types: a1: buffer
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
            elseif v1 ~= 1 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v4 = u19.HomeCollectionLayoutInfo_ItemsPerRowEntry.decode(v4)
                v6.items_per_row[v4.key or ""] = v4.value or 0
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.rows_above_fold = v4
        end
    end

    return v6
end

function u92:jsonEncode() -- Line: 922
    local v1 = {}

    if self.items_per_row ~= nil and next(self.items_per_row) ~= nil then
        local v2 = {}

        for i, j in self.items_per_row do
            v2[i] = j
        end

        v1.itemsPerRow = v2
    end

    if self.rows_above_fold ~= nil and self.rows_above_fold ~= 0 then
        v1.rowsAboveFold = self.rows_above_fold
    end

    return v1
end

function u92.jsonDecode(a1) -- Line: 940; upvalues: u92 (val); types: a1: table
    local v1
    local v2 = u92.new()

    if a1.items_per_row ~= nil then
        v1 = {}

        for i, j in a1.items_per_row do
            v1[i] = j
        end

        v2.items_per_row = v1
    end

    if a1.itemsPerRow ~= nil then
        v1 = {}

        for k, n in a1.itemsPerRow do
            v1[k] = n
        end

        v2.items_per_row = v1
    end

    if a1.rows_above_fold ~= nil then
        v2.rows_above_fold = a1.rows_above_fold
    end

    if a1.rowsAboveFold ~= nil then
        v2.rows_above_fold = a1.rowsAboveFold
    end

    return v2
end

u92.descriptor = {
    name = "HomeCollectionLayoutInfo",
    fullName = "roblox.apppageplatform.home.v1beta1.HomeCollectionLayoutInfo",
}
u19.HomeCollectionLayoutInfo = u92

typeRegistry.default:register(u19.HomeCollectionLayoutInfo)

local u104 = {}
u104.__index = u104

function u104.new(a1) -- Line: 986; upvalues: u104 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then 0 else if a1.value ~= nil then a1.value else 0

    return (setmetatable(v1, u104))
end

function u104:encode() -- Line: 995; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil and self.value ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.value)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u104.decode(a1) -- Line: 1016; upvalues: u104 (val), proto (val); types: a1: buffer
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
            elseif v1 ~= 1 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.key = buffer.tostring(v4)
            end
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.value = v4
        end
    end

    return v6
end

function u104:jsonEncode() -- Line: 1066
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= 0 then
        v1.value = self.value
    end

    return v1
end

function u104.jsonDecode(a1) -- Line: 1082; upvalues: u104 (val); types: a1: table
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
    name = "HomeCollectionLayoutInfo_ItemsPerRowEntry",
    fullName = "roblox.apppageplatform.home.v1beta1.ItemsPerRowEntry",
}
u19.HomeCollectionLayoutInfo_ItemsPerRowEntry = u104

typeRegistry.default:register(u19.HomeCollectionLayoutInfo_ItemsPerRowEntry)

local u116 = {}
u116.__index = u116

function u116.new(a1) -- Line: 1112; upvalues: u116 (val); types: a1: table?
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
    v1.request_id = if a1 == nil then "" else if a1.request_id ~= nil then a1.request_id else ""

    return (setmetatable(v1, u116))
end

function u116:encode() -- Line: 1122; upvalues: proto (val)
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

    if self.request_id ~= nil and self.request_id ~= "" then
        v3, v4 = proto.writeTag(v7, v8, 5, proto.wireTypes.lengthDelimited)
        v3, v4 = proto.writeString(v3, v4, self.request_id)
        v7 = v3
        v8 = v4
    end

    v3 = buffer.create(v8)
    buffer.copy(v3, 0, v7, 0, v8)

    return v3
end

function u116.decode(a1)
    -- Line: 1177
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
            v4 = u19.HomePageResponse_TemplatesEntry.decode(v4)
            v5 = template_entry.TemplateEntry.new()
            v6.templates[v4.key or ""] = v4.value or v5
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HomePageResponse_LocalizedLiteralsEntry.decode(v4)
            v6.localized_literals[v4.key or ""] = v4.value or ""
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.request_id = buffer.tostring(v4)
        end
    end

    return v6
end

function u116:jsonEncode() -- Line: 1258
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

    if self.request_id ~= nil and self.request_id ~= "" then
        v2.requestId = self.request_id
    end

    return v2
end

function u116.jsonDecode(a1)
    -- Line: 1296
    -- upvalues: u116 (val), page_entry_content (val), hydration_content (val), template_entry (val)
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

    if a1.request_id ~= nil then
        v2.request_id = a1.request_id
    end

    if a1.requestId ~= nil then
        v2.request_id = a1.requestId
    end

    return v2
end

u116.descriptor = {name = "HomePageResponse", fullName = "roblox.apppageplatform.home.v1beta1.HomePageResponse"}
u19.HomePageResponse = u116

typeRegistry.default:register(u19.HomePageResponse)

local u128 = {}
u128.__index = u128

function u128.new(a1) -- Line: 1387; upvalues: u128 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u128))
end

function u128:encode() -- Line: 1396; upvalues: proto (val)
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

function u128.decode(a1) -- Line: 1416; upvalues: u128 (val), proto (val), template_entry (val); types: a1: buffer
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

function u128:jsonEncode() -- Line: 1464
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u128.jsonDecode(a1) -- Line: 1478; upvalues: u128 (val), template_entry (val); types: a1: table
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
    name = "HomePageResponse_TemplatesEntry",
    fullName = "roblox.apppageplatform.home.v1beta1.TemplatesEntry",
}
u19.HomePageResponse_TemplatesEntry = u128

typeRegistry.default:register(u19.HomePageResponse_TemplatesEntry)

local u140 = {}
u140.__index = u140

function u140.new(a1) -- Line: 1506; upvalues: u140 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u140))
end

function u140:encode() -- Line: 1515; upvalues: proto (val)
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

function u140.decode(a1) -- Line: 1534; upvalues: u140 (val), proto (val); types: a1: buffer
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
            v6.value = buffer.tostring(v4)
        end
    end

    return v6
end

function u140:jsonEncode() -- Line: 1582
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u140.jsonDecode(a1) -- Line: 1596; upvalues: u140 (val); types: a1: table
    local v1 = u140.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u140.descriptor = {
    name = "HomePageResponse_LocalizedLiteralsEntry",
    fullName = "roblox.apppageplatform.home.v1beta1.LocalizedLiteralsEntry",
}
u19.HomePageResponse_LocalizedLiteralsEntry = u140

typeRegistry.default:register(u19.HomePageResponse_LocalizedLiteralsEntry)

return {
    HomePageRequest = u19.HomePageRequest,
    HomeCollectionLayoutInfo = u19.HomeCollectionLayoutInfo,
    HomePageResponse = u19.HomePageResponse,
}