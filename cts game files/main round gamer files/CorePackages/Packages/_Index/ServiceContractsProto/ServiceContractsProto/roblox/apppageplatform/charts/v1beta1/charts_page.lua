-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.charts.v1beta1.charts_page
-- Decompile time: 91.55 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content)
local hydration_stream_mode = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_stream_mode)
local template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
local page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
local client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities)
local u65 = {}
u65.__index = u65

function u65.new(a1) -- Line: 446; upvalues: hydration_stream_mode (val), u65 (val); types: a1: table?
    local v1 = {
        feed_page_token = if a1 == nil then "" else if a1.feed_page_token ~= nil then a1.feed_page_token else "",
    }
    v1.device = if a1 == nil then "" else if a1.device ~= nil then a1.device else ""
    v1.country = if a1 == nil then "" else if a1.country ~= nil then a1.country else ""
    v1.age_group = if a1 == nil then "" else if a1.age_group ~= nil then a1.age_group else ""
    v1.session_id = if a1 == nil then "" else if a1.session_id ~= nil then a1.session_id else ""
    v1.entry_pagination_key = if a1 == nil then
        ""
    else
        if a1.entry_pagination_key ~= nil then a1.entry_pagination_key else ""
    v1.entry_page_token = if a1 == nil then
        ""
    else
        if a1.entry_page_token ~= nil then a1.entry_page_token else ""
    v1.max_memory = if a1 == nil then "" else if a1.max_memory ~= nil then a1.max_memory else ""
    v1.page_type = if a1 == nil then "" else if a1.page_type ~= nil then a1.page_type else ""
    v1.include_placeholders = if a1 == nil then
        nil
    else
        if a1.include_placeholders ~= nil then a1.include_placeholders else nil
    v1.hydration_stream_enabled = if a1 == nil then
        nil
    else
        if a1.hydration_stream_enabled ~= nil then a1.hydration_stream_enabled else nil
    local hydration_stream_mode_2 = if a1 == nil then
        assert(hydration_stream_mode.HydrationStreamMode.fromNumber(0), "Enum has no 0 default")
    else
        if a1.hydration_stream_mode ~= nil then
            a1.hydration_stream_mode
        else
            assert(hydration_stream_mode.HydrationStreamMode.fromNumber(0), "Enum has no 0 default")
    v1.hydration_stream_mode = hydration_stream_mode_2
    v1.collection_layout = if a1 == nil then
        nil
    else
        if a1.collection_layout ~= nil then a1.collection_layout else nil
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
    v1.audience = if a1 == nil then "" else if a1.audience ~= nil then a1.audience else ""

    return (setmetatable(v1, u65))
end

function u65:encode() -- Line: 483; upvalues: proto (val), hydration_stream_mode (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.feed_page_token ~= nil and self.feed_page_token ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.feed_page_token)
        v4 = v1
        v5 = v2
    end

    if self.device ~= nil and self.device ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.device)
        v4 = v1
        v5 = v2
    end

    if self.country ~= nil and self.country ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.country)
        v4 = v1
        v5 = v2
    end

    if self.age_group ~= nil and self.age_group ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.age_group)
        v4 = v1
        v5 = v2
    end

    if self.session_id ~= nil and self.session_id ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.session_id)
        v4 = v1
        v5 = v2
    end

    if self.entry_pagination_key ~= nil and self.entry_pagination_key ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 6, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.entry_pagination_key)
        v4 = v1
        v5 = v2
    end

    if self.entry_page_token ~= nil and self.entry_page_token ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 7, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.entry_page_token)
        v4 = v1
        v5 = v2
    end

    if self.max_memory ~= nil and self.max_memory ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 8, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.max_memory)
        v4 = v1
        v5 = v2
    end

    if self.page_type ~= nil and self.page_type ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 9, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.page_type)
        v4 = v1
        v5 = v2
    end

    if self.include_placeholders ~= nil then
        v1, v2 = proto.writeTag(v4, v5, 10, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.include_placeholders then 0 else 1)
        v4 = v1
        v5 = v2
    end

    if self.hydration_stream_enabled ~= nil then
        v1, v2 = proto.writeTag(v4, v5, 11, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.hydration_stream_enabled then 0 else 1)
        v4 = v1
        v5 = v2
    end

    if self.hydration_stream_mode ~= nil then
        if self.hydration_stream_mode == nil then
            if self.hydration_stream_mode ~= hydration_stream_mode.HydrationStreamMode.fromNumber(0) then
                v1, v2 = proto.writeTag(v4, v5, 12, proto.wireTypes.varint)
                v1, v2 = proto.writeVarInt(v1, v2, hydration_stream_mode.HydrationStreamMode.toNumber(self.hydration_stream_mode))
                v4 = v1
                v5 = v2
            end
        elseif self.hydration_stream_mode ~= 0
            or self.hydration_stream_mode ~= hydration_stream_mode.HydrationStreamMode.fromNumber(0) then
            v1, v2 = proto.writeTag(v4, v5, 12, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, hydration_stream_mode.HydrationStreamMode.toNumber(self.hydration_stream_mode))
            v4 = v1
            v5 = v2
        end
    end

    if self.collection_layout ~= nil then
        v1 = self.collection_layout:encode()
        v2, v3 = proto.writeTag(v4, v5, 13, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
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
            v6, v7 = proto.writeTag(v4, v5, 14, proto.wireTypes.lengthDelimited)
            v6, v7 = proto.writeBuffer(v6, v7, v8, v9)
            v4 = v6
            v5 = v7
        end
    end

    if self.client_capabilities ~= nil then
        v1 = self.client_capabilities:encode()
        v2, v3 = proto.writeTag(v4, v5, 15, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.audience ~= nil and self.audience ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 16, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.audience)
        v4 = v1
        v5 = v2
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u65.decode(a1)
    -- Line: 598
    -- upvalues: u65 (val), proto (val), hydration_stream_mode (val), u19 (val), client_capabilities (val)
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
            elseif v1 == 1 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.feed_page_token = buffer.tostring(v4)
            elseif v1 == 2 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.device = buffer.tostring(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.country = buffer.tostring(v4)
            elseif v1 == 4 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.age_group = buffer.tostring(v4)
            elseif v1 == 5 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.session_id = buffer.tostring(v4)
            elseif v1 == 6 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.entry_pagination_key = buffer.tostring(v4)
            elseif v1 == 7 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.entry_page_token = buffer.tostring(v4)
            elseif v1 == 8 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.max_memory = buffer.tostring(v4)
            elseif v1 == 9 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.page_type = buffer.tostring(v4)
            elseif v1 == 13 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.collection_layout = u19.CollectionLayoutInfo.decode(v4)
            elseif v1 == 14 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v4 = u19.GetChartsPageRequest_CachedRobloxComponentToTemplateIdEntry.decode(v4)
                v6.cached_roblox_component_to_template_id[v4.key or ""] = v4.value or ""
            elseif v1 == 15 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.client_capabilities = client_capabilities.ClientCapabilities.decode(v4)
            elseif v1 ~= 16 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.audience = buffer.tostring(v4)
            end
        elseif v1 == 10 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.include_placeholders = v4
        elseif v1 == 11 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.hydration_stream_enabled = v4
        elseif v1 ~= 12 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.hydration_stream_mode = hydration_stream_mode.HydrationStreamMode.fromNumber(v3)
                or v3
        end
    end

    return v6
end

function u65:jsonEncode() -- Line: 729; upvalues: hydration_stream_mode (val)
    local v1 = {}

    if self.feed_page_token ~= nil and self.feed_page_token ~= "" then
        v1.feedPageToken = self.feed_page_token
    end

    if self.device ~= nil and self.device ~= "" then
        v1.device = self.device
    end

    if self.country ~= nil and self.country ~= "" then
        v1.country = self.country
    end

    if self.age_group ~= nil and self.age_group ~= "" then
        v1.ageGroup = self.age_group
    end

    if self.session_id ~= nil and self.session_id ~= "" then
        v1.sessionId = self.session_id
    end

    if self.entry_pagination_key ~= nil and self.entry_pagination_key ~= "" then
        v1.entryPaginationKey = self.entry_pagination_key
    end

    if self.entry_page_token ~= nil and self.entry_page_token ~= "" then
        v1.entryPageToken = self.entry_page_token
    end

    if self.max_memory ~= nil and self.max_memory ~= "" then
        v1.maxMemory = self.max_memory
    end

    if self.page_type ~= nil and self.page_type ~= "" then
        v1.pageType = self.page_type
    end

    if self.include_placeholders ~= nil then
        v1.includePlaceholders = self.include_placeholders
    end

    if self.hydration_stream_enabled ~= nil then
        v1.hydrationStreamEnabled = self.hydration_stream_enabled
    end

    if self.hydration_stream_mode ~= nil then
        local hydration_stream_mode_3

        if self.hydration_stream_mode == nil then
            if self.hydration_stream_mode ~= hydration_stream_mode.HydrationStreamMode.fromNumber(0) then
                hydration_stream_mode_3 = if typeof(self.hydration_stream_mode) ~= "number" then
                    hydration_stream_mode.HydrationStreamMode.toNumber(self.hydration_stream_mode)
                else
                    self.hydration_stream_mode
                v1.hydrationStreamMode = hydration_stream_mode_3
            end
        elseif self.hydration_stream_mode ~= 0
            or self.hydration_stream_mode ~= hydration_stream_mode.HydrationStreamMode.fromNumber(0) then
            hydration_stream_mode_3 = if typeof(self.hydration_stream_mode) ~= "number" then
                hydration_stream_mode.HydrationStreamMode.toNumber(self.hydration_stream_mode)
            else
                self.hydration_stream_mode
            v1.hydrationStreamMode = hydration_stream_mode_3
        end
    end

    if self.collection_layout ~= nil then
        v1.collectionLayout = self.collection_layout:jsonEncode()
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

    if self.audience ~= nil and self.audience ~= "" then
        v1.audience = self.audience
    end

    return v1
end

function u65.jsonDecode(a1)
    -- Line: 817
    -- upvalues: u65 (val), hydration_stream_mode (val), u19 (val), client_capabilities (val)
    -- types: a1: table
    local v1
    local v2 = u65.new()

    if a1.feed_page_token ~= nil then
        v2.feed_page_token = a1.feed_page_token
    end

    if a1.feedPageToken ~= nil then
        v2.feed_page_token = a1.feedPageToken
    end

    if a1.device ~= nil then
        v2.device = a1.device
    end

    if a1.country ~= nil then
        v2.country = a1.country
    end

    if a1.age_group ~= nil then
        v2.age_group = a1.age_group
    end

    if a1.ageGroup ~= nil then
        v2.age_group = a1.ageGroup
    end

    if a1.session_id ~= nil then
        v2.session_id = a1.session_id
    end

    if a1.sessionId ~= nil then
        v2.session_id = a1.sessionId
    end

    if a1.entry_pagination_key ~= nil then
        v2.entry_pagination_key = a1.entry_pagination_key
    end

    if a1.entryPaginationKey ~= nil then
        v2.entry_pagination_key = a1.entryPaginationKey
    end

    if a1.entry_page_token ~= nil then
        v2.entry_page_token = a1.entry_page_token
    end

    if a1.entryPageToken ~= nil then
        v2.entry_page_token = a1.entryPageToken
    end

    if a1.max_memory ~= nil then
        v2.max_memory = a1.max_memory
    end

    if a1.maxMemory ~= nil then
        v2.max_memory = a1.maxMemory
    end

    if a1.page_type ~= nil then
        v2.page_type = a1.page_type
    end

    if a1.pageType ~= nil then
        v2.page_type = a1.pageType
    end

    if a1.include_placeholders ~= nil then
        v2.include_placeholders = a1.include_placeholders
    end

    if a1.includePlaceholders ~= nil then
        v2.include_placeholders = a1.includePlaceholders
    end

    if a1.hydration_stream_enabled ~= nil then
        v2.hydration_stream_enabled = a1.hydration_stream_enabled
    end

    if a1.hydrationStreamEnabled ~= nil then
        v2.hydration_stream_enabled = a1.hydrationStreamEnabled
    end

    if a1.hydration_stream_mode ~= nil then
        local hydration_stream_mode_3 = if typeof(a1.hydration_stream_mode) ~= "number" then
            hydration_stream_mode.HydrationStreamMode.fromName(a1.hydration_stream_mode)
                or a1.hydration_stream_mode
        else
            hydration_stream_mode.HydrationStreamMode.fromNumber(a1.hydration_stream_mode)
                or a1.hydration_stream_mode
        v2.hydration_stream_mode = hydration_stream_mode_3
    end

    if a1.hydrationStreamMode ~= nil then
        local hydrationStreamMode_2 = if typeof(a1.hydrationStreamMode) ~= "number" then
            hydration_stream_mode.HydrationStreamMode.fromName(a1.hydrationStreamMode)
                or a1.hydrationStreamMode
        else
            hydration_stream_mode.HydrationStreamMode.fromNumber(a1.hydrationStreamMode)
                or a1.hydrationStreamMode
        v2.hydration_stream_mode = hydrationStreamMode_2
    end

    if a1.collection_layout ~= nil then
        v2.collection_layout = u19.CollectionLayoutInfo.jsonDecode(a1.collection_layout)
    end

    if a1.collectionLayout ~= nil then
        v2.collection_layout = u19.CollectionLayoutInfo.jsonDecode(a1.collectionLayout)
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

    if a1.audience ~= nil then
        v2.audience = a1.audience
    end

    return v2
end

u65.descriptor = {name = "GetChartsPageRequest", fullName = "roblox.apppageplatform.charts.v1beta1.GetChartsPageRequest"}
u19.GetChartsPageRequest = u65

typeRegistry.default:register(u19.GetChartsPageRequest)

local u77 = {}
u77.__index = u77

function u77.new(a1) -- Line: 982; upvalues: u77 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u77))
end

function u77:encode() -- Line: 994; upvalues: proto (val)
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

function u77.decode(a1) -- Line: 1015; upvalues: u77 (val), proto (val); types: a1: buffer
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

function u77:jsonEncode() -- Line: 1065
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u77.jsonDecode(a1) -- Line: 1081; upvalues: u77 (val); types: a1: table
    local v1 = u77.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u77.descriptor = {
    name = "GetChartsPageRequest_CachedRobloxComponentToTemplateIdEntry",
    fullName = "roblox.apppageplatform.charts.v1beta1.CachedRobloxComponentToTemplateIdEntry",
}
u19.GetChartsPageRequest_CachedRobloxComponentToTemplateIdEntry = u77

typeRegistry.default:register(u19.GetChartsPageRequest_CachedRobloxComponentToTemplateIdEntry)

local u89 = {}
u89.__index = u89

function u89.new(a1) -- Line: 1112; upvalues: u89 (val); types: a1: table?
    local v1 = {
        items_per_row = if a1 == nil then {} else if a1.items_per_row ~= nil then a1.items_per_row else {},
    }
    v1.rows_above_fold = if a1 == nil then
        0
    else
        if a1.rows_above_fold ~= nil then a1.rows_above_fold else 0

    return (setmetatable(v1, u89))
end

function u89:encode() -- Line: 1119; upvalues: proto (val)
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

function u89.decode(a1) -- Line: 1146; upvalues: u89 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u89.new()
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
                v4 = u19.CollectionLayoutInfo_ItemsPerRowEntry.decode(v4)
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

function u89:jsonEncode() -- Line: 1201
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

function u89.jsonDecode(a1) -- Line: 1219; upvalues: u89 (val); types: a1: table
    local v1
    local v2 = u89.new()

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

u89.descriptor = {name = "CollectionLayoutInfo", fullName = "roblox.apppageplatform.charts.v1beta1.CollectionLayoutInfo"}
u19.CollectionLayoutInfo = u89

typeRegistry.default:register(u19.CollectionLayoutInfo)

local u101 = {}
u101.__index = u101

function u101.new(a1) -- Line: 1265; upvalues: u101 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then 0 else if a1.value ~= nil then a1.value else 0

    return (setmetatable(v1, u101))
end

function u101:encode() -- Line: 1274; upvalues: proto (val)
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

function u101.decode(a1) -- Line: 1293; upvalues: u101 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u101.new()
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

function u101:jsonEncode() -- Line: 1341
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= 0 then
        v1.value = self.value
    end

    return v1
end

function u101.jsonDecode(a1) -- Line: 1355; upvalues: u101 (val); types: a1: table
    local v1 = u101.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u101.descriptor = {
    name = "CollectionLayoutInfo_ItemsPerRowEntry",
    fullName = "roblox.apppageplatform.charts.v1beta1.ItemsPerRowEntry",
}
u19.CollectionLayoutInfo_ItemsPerRowEntry = u101

typeRegistry.default:register(u19.CollectionLayoutInfo_ItemsPerRowEntry)

local u113 = {}
u113.__index = u113

function u113.new(a1) -- Line: 1385; upvalues: u113 (val); types: a1: table?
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

    return (setmetatable(v1, u113))
end

function u113:encode() -- Line: 1394; upvalues: proto (val)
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

function u113.decode(a1)
    -- Line: 1444
    -- upvalues: u113 (val), proto (val), page_entry_content (val), hydration_content (val), u19 (val)
    -- upvalues: template_entry (val)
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

            table.insert(v6.page_entries, (page_entry_content.UniversalPageEntry.decode(v4)))
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.hydration_data = hydration_content.HydrationContent.decode(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.GetChartsPageResponse_TemplatesEntry.decode(v4)
            v5 = template_entry.TemplateEntry.new()
            v6.templates[v4.key or ""] = v4.value or v5
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.GetChartsPageResponse_LocalizedLiteralsEntry.decode(v4)
            v6.localized_literals[v4.key or ""] = v4.value or ""
        end
    end

    return v6
end

function u113:jsonEncode() -- Line: 1520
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

function u113.jsonDecode(a1)
    -- Line: 1554
    -- upvalues: u113 (val), page_entry_content (val), hydration_content (val), template_entry (val)
    -- types: a1: table
    local v1
    local v2 = u113.new()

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

u113.descriptor = {
    name = "GetChartsPageResponse",
    fullName = "roblox.apppageplatform.charts.v1beta1.GetChartsPageResponse",
}
u19.GetChartsPageResponse = u113

typeRegistry.default:register(u19.GetChartsPageResponse)

local u125 = {}
u125.__index = u125

function u125.new(a1) -- Line: 1637; upvalues: u125 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u125))
end

function u125:encode() -- Line: 1646; upvalues: proto (val)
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

function u125.decode(a1) -- Line: 1666; upvalues: u125 (val), proto (val), template_entry (val); types: a1: buffer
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

function u125:jsonEncode() -- Line: 1714
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u125.jsonDecode(a1) -- Line: 1728; upvalues: u125 (val), template_entry (val); types: a1: table
    local v1 = u125.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = template_entry.TemplateEntry.jsonDecode(a1.value)
    end

    return v1
end

u125.descriptor = {
    name = "GetChartsPageResponse_TemplatesEntry",
    fullName = "roblox.apppageplatform.charts.v1beta1.TemplatesEntry",
}
u19.GetChartsPageResponse_TemplatesEntry = u125

typeRegistry.default:register(u19.GetChartsPageResponse_TemplatesEntry)

local u137 = {}
u137.__index = u137

function u137.new(a1) -- Line: 1758; upvalues: u137 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u137))
end

function u137:encode() -- Line: 1767; upvalues: proto (val)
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

function u137.decode(a1) -- Line: 1788; upvalues: u137 (val), proto (val); types: a1: buffer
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
            v6.value = buffer.tostring(v4)
        end
    end

    return v6
end

function u137:jsonEncode() -- Line: 1838
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u137.jsonDecode(a1) -- Line: 1854; upvalues: u137 (val); types: a1: table
    local v1 = u137.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u137.descriptor = {
    name = "GetChartsPageResponse_LocalizedLiteralsEntry",
    fullName = "roblox.apppageplatform.charts.v1beta1.LocalizedLiteralsEntry",
}
u19.GetChartsPageResponse_LocalizedLiteralsEntry = u137

typeRegistry.default:register(u19.GetChartsPageResponse_LocalizedLiteralsEntry)

local u149 = {}
u149.__index = u149

function u149.new(a1) -- Line: 1884; upvalues: u149 (val); types: a1: table?
    local v1 = {
        sort_id = if a1 == nil then "" else if a1.sort_id ~= nil then a1.sort_id else "",
    }
    v1.content_page_token = if a1 == nil then
        ""
    else
        if a1.content_page_token ~= nil then a1.content_page_token else ""
    v1.device = if a1 == nil then "" else if a1.device ~= nil then a1.device else ""
    v1.country = if a1 == nil then "" else if a1.country ~= nil then a1.country else ""
    v1.session_id = if a1 == nil then "" else if a1.session_id ~= nil then a1.session_id else ""
    v1.age_group = if a1 == nil then "" else if a1.age_group ~= nil then a1.age_group else ""
    v1.max_memory = if a1 == nil then "" else if a1.max_memory ~= nil then a1.max_memory else ""
    v1.selected_genre = if a1 == nil then
        ""
    else
        if a1.selected_genre ~= nil then a1.selected_genre else ""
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
    v1.audience = if a1 == nil then "" else if a1.audience ~= nil then a1.audience else ""

    return (setmetatable(v1, u149))
end

function u149:encode() -- Line: 1907; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.sort_id ~= nil and self.sort_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.sort_id)
        v3 = v1
        v4 = v2
    end

    if self.content_page_token ~= nil and self.content_page_token ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.content_page_token)
        v3 = v1
        v4 = v2
    end

    if self.device ~= nil and self.device ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.device)
        v3 = v1
        v4 = v2
    end

    if self.country ~= nil and self.country ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.country)
        v3 = v1
        v4 = v2
    end

    if self.session_id ~= nil and self.session_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.session_id)
        v3 = v1
        v4 = v2
    end

    if self.age_group ~= nil and self.age_group ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 6, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.age_group)
        v3 = v1
        v4 = v2
    end

    if self.max_memory ~= nil and self.max_memory ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 7, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.max_memory)
        v3 = v1
        v4 = v2
    end

    if self.selected_genre ~= nil and self.selected_genre ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 8, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.selected_genre)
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
            v5, v6 = proto.writeTag(v3, v4, 9, proto.wireTypes.lengthDelimited)
            v5, v6 = proto.writeBuffer(v5, v6, v7, v8)
            v3 = v5
            v4 = v6
        end
    end

    if self.client_capabilities ~= nil then
        local v9
        v1 = self.client_capabilities:encode()
        v2, v9 = proto.writeTag(v3, v4, 10, proto.wireTypes.lengthDelimited)
        v2, v9 = proto.writeBuffer(v2, v9, v1, buffer.len(v1))
        v3 = v2
        v4 = v9
    end

    if self.audience ~= nil and self.audience ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 11, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.audience)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u149.decode(a1)
    -- Line: 1983
    -- upvalues: u149 (val), proto (val), u19 (val), client_capabilities (val)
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
            v6.sort_id = buffer.tostring(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.content_page_token = buffer.tostring(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.device = buffer.tostring(v4)
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.country = buffer.tostring(v4)
        elseif v1 == 5 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.session_id = buffer.tostring(v4)
        elseif v1 == 6 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.age_group = buffer.tostring(v4)
        elseif v1 == 7 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.max_memory = buffer.tostring(v4)
        elseif v1 == 8 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.selected_genre = buffer.tostring(v4)
        elseif v1 == 9 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.GetChartsSortDetailRequest_CachedRobloxComponentToTemplateIdEntry.decode(v4)
            v6.cached_roblox_component_to_template_id[v4.key or ""] = v4.value or ""
        elseif v1 == 10 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.client_capabilities = client_capabilities.ClientCapabilities.decode(v4)
        elseif v1 ~= 11 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.audience = buffer.tostring(v4)
        end
    end

    return v6
end

function u149:jsonEncode() -- Line: 2086
    local v1 = {}

    if self.sort_id ~= nil and self.sort_id ~= "" then
        v1.sortId = self.sort_id
    end

    if self.content_page_token ~= nil and self.content_page_token ~= "" then
        v1.contentPageToken = self.content_page_token
    end

    if self.device ~= nil and self.device ~= "" then
        v1.device = self.device
    end

    if self.country ~= nil and self.country ~= "" then
        v1.country = self.country
    end

    if self.session_id ~= nil and self.session_id ~= "" then
        v1.sessionId = self.session_id
    end

    if self.age_group ~= nil and self.age_group ~= "" then
        v1.ageGroup = self.age_group
    end

    if self.max_memory ~= nil and self.max_memory ~= "" then
        v1.maxMemory = self.max_memory
    end

    if self.selected_genre ~= nil and self.selected_genre ~= "" then
        v1.selectedGenre = self.selected_genre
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

    if self.audience ~= nil and self.audience ~= "" then
        v1.audience = self.audience
    end

    return v1
end

function u149.jsonDecode(a1) -- Line: 2143; upvalues: u149 (val), client_capabilities (val); types: a1: table
    local v1
    local v2 = u149.new()

    if a1.sort_id ~= nil then
        v2.sort_id = a1.sort_id
    end

    if a1.sortId ~= nil then
        v2.sort_id = a1.sortId
    end

    if a1.content_page_token ~= nil then
        v2.content_page_token = a1.content_page_token
    end

    if a1.contentPageToken ~= nil then
        v2.content_page_token = a1.contentPageToken
    end

    if a1.device ~= nil then
        v2.device = a1.device
    end

    if a1.country ~= nil then
        v2.country = a1.country
    end

    if a1.session_id ~= nil then
        v2.session_id = a1.session_id
    end

    if a1.sessionId ~= nil then
        v2.session_id = a1.sessionId
    end

    if a1.age_group ~= nil then
        v2.age_group = a1.age_group
    end

    if a1.ageGroup ~= nil then
        v2.age_group = a1.ageGroup
    end

    if a1.max_memory ~= nil then
        v2.max_memory = a1.max_memory
    end

    if a1.maxMemory ~= nil then
        v2.max_memory = a1.maxMemory
    end

    if a1.selected_genre ~= nil then
        v2.selected_genre = a1.selected_genre
    end

    if a1.selectedGenre ~= nil then
        v2.selected_genre = a1.selectedGenre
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

    if a1.audience ~= nil then
        v2.audience = a1.audience
    end

    return v2
end

u149.descriptor = {
    name = "GetChartsSortDetailRequest",
    fullName = "roblox.apppageplatform.charts.v1beta1.GetChartsSortDetailRequest",
}
u19.GetChartsSortDetailRequest = u149

typeRegistry.default:register(u19.GetChartsSortDetailRequest)

local u161 = {}
u161.__index = u161

function u161.new(a1) -- Line: 2256; upvalues: u161 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u161))
end

function u161:encode() -- Line: 2268; upvalues: proto (val)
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

function u161.decode(a1) -- Line: 2289; upvalues: u161 (val), proto (val); types: a1: buffer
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
            v6.value = buffer.tostring(v4)
        end
    end

    return v6
end

function u161:jsonEncode() -- Line: 2339
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u161.jsonDecode(a1) -- Line: 2355; upvalues: u161 (val); types: a1: table
    local v1 = u161.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u161.descriptor = {
    name = "GetChartsSortDetailRequest_CachedRobloxComponentToTemplateIdEntry",
    fullName = "roblox.apppageplatform.charts.v1beta1.CachedRobloxComponentToTemplateIdEntry",
}
u19.GetChartsSortDetailRequest_CachedRobloxComponentToTemplateIdEntry = u161

typeRegistry.default:register(u19.GetChartsSortDetailRequest_CachedRobloxComponentToTemplateIdEntry)

local u173 = {}
u173.__index = u173

function u173.new(a1) -- Line: 2386; upvalues: u173 (val); types: a1: table?
    local v1 = {
        page_entries = if a1 == nil then {} else if a1.page_entries ~= nil then a1.page_entries else {},
    }
    v1.hydration_data = if a1 == nil then
        nil
    else
        if a1.hydration_data ~= nil then a1.hydration_data else nil
    v1.templates = if a1 == nil then {} else if a1.templates ~= nil then a1.templates else {}
    v1.next_content_page_token = if a1 == nil then
        ""
    else
        if a1.next_content_page_token ~= nil then a1.next_content_page_token else ""
    v1.localized_literals = if a1 == nil then
        {}
    else
        if a1.localized_literals ~= nil then a1.localized_literals else {}

    return (setmetatable(v1, u173))
end

function u173:encode() -- Line: 2400; upvalues: proto (val)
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

    if self.next_content_page_token ~= nil and self.next_content_page_token ~= "" then
        v3, v4 = proto.writeTag(v7, v8, 4, proto.wireTypes.lengthDelimited)
        v3, v4 = proto.writeString(v3, v4, self.next_content_page_token)
        v7 = v3
        v8 = v4
    end

    if self.localized_literals ~= nil and next(self.localized_literals) ~= nil then
        for m, i5 in self.localized_literals do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, m)
            v1, v2 = proto.writeTag(v1, v2, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i5)
            v5 = v1
            v6 = v2
            v1, v2 = proto.writeTag(v7, v8, 5, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeBuffer(v1, v2, v5, v6)
            v7 = v1
            v8 = v2
        end
    end

    v3 = buffer.create(v8)
    buffer.copy(v3, 0, v7, 0, v8)

    return v3
end

function u173.decode(a1)
    -- Line: 2455
    -- upvalues: u173 (val), proto (val), page_entry_content (val), hydration_content (val), u19 (val)
    -- upvalues: template_entry (val)
    -- types: a1: buffer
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

            table.insert(v6.page_entries, (page_entry_content.UniversalPageEntry.decode(v4)))
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.hydration_data = hydration_content.HydrationContent.decode(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.GetChartsSortDetailResponse_TemplatesEntry.decode(v4)
            v5 = template_entry.TemplateEntry.new()
            v6.templates[v4.key or ""] = v4.value or v5
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.next_content_page_token = buffer.tostring(v4)
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.GetChartsSortDetailResponse_LocalizedLiteralsEntry.decode(v4)
            v6.localized_literals[v4.key or ""] = v4.value or ""
        end
    end

    return v6
end

function u173:jsonEncode() -- Line: 2536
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

    if self.next_content_page_token ~= nil and self.next_content_page_token ~= "" then
        v2.nextContentPageToken = self.next_content_page_token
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

function u173.jsonDecode(a1)
    -- Line: 2574
    -- upvalues: u173 (val), page_entry_content (val), hydration_content (val), template_entry (val)
    -- types: a1: table
    local v1
    local v2 = u173.new()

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

    if a1.next_content_page_token ~= nil then
        v2.next_content_page_token = a1.next_content_page_token
    end

    if a1.nextContentPageToken ~= nil then
        v2.next_content_page_token = a1.nextContentPageToken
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

u173.descriptor = {
    name = "GetChartsSortDetailResponse",
    fullName = "roblox.apppageplatform.charts.v1beta1.GetChartsSortDetailResponse",
}
u19.GetChartsSortDetailResponse = u173

typeRegistry.default:register(u19.GetChartsSortDetailResponse)

local u185 = {}
u185.__index = u185

function u185.new(a1) -- Line: 2665; upvalues: u185 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u185))
end

function u185:encode() -- Line: 2674; upvalues: proto (val)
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

function u185.decode(a1) -- Line: 2696; upvalues: u185 (val), proto (val), template_entry (val); types: a1: buffer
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

function u185:jsonEncode() -- Line: 2746
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u185.jsonDecode(a1) -- Line: 2762; upvalues: u185 (val), template_entry (val); types: a1: table
    local v1 = u185.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = template_entry.TemplateEntry.jsonDecode(a1.value)
    end

    return v1
end

u185.descriptor = {
    name = "GetChartsSortDetailResponse_TemplatesEntry",
    fullName = "roblox.apppageplatform.charts.v1beta1.TemplatesEntry",
}
u19.GetChartsSortDetailResponse_TemplatesEntry = u185

typeRegistry.default:register(u19.GetChartsSortDetailResponse_TemplatesEntry)

local u197 = {}
u197.__index = u197

function u197.new(a1) -- Line: 2793; upvalues: u197 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u197))
end

function u197:encode() -- Line: 2805; upvalues: proto (val)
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

function u197.decode(a1) -- Line: 2826; upvalues: u197 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u197.new()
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

function u197:jsonEncode() -- Line: 2876
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u197.jsonDecode(a1) -- Line: 2892; upvalues: u197 (val); types: a1: table
    local v1 = u197.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u197.descriptor = {
    name = "GetChartsSortDetailResponse_LocalizedLiteralsEntry",
    fullName = "roblox.apppageplatform.charts.v1beta1.LocalizedLiteralsEntry",
}
u19.GetChartsSortDetailResponse_LocalizedLiteralsEntry = u197

typeRegistry.default:register(u19.GetChartsSortDetailResponse_LocalizedLiteralsEntry)

return {
    GetChartsPageRequest = u19.GetChartsPageRequest,
    CollectionLayoutInfo = u19.CollectionLayoutInfo,
    GetChartsPageResponse = u19.GetChartsPageResponse,
    GetChartsSortDetailRequest = u19.GetChartsSortDetailRequest,
    GetChartsSortDetailResponse = u19.GetChartsSortDetailResponse,
}