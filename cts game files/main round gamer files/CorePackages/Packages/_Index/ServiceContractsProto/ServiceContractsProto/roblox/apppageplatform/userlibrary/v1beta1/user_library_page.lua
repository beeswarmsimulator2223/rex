-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.userlibrary.v1beta1.user_library_page
-- Decompile time: 38.99 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities)
local hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content)
local page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
local template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
local u56 = {}
u56.__index = u56

function u56.new(a1) -- Line: 270; upvalues: u19 (val), u56 (val); types: a1: table?
    local v1 = {}
    local view = if a1 == nil then
        assert(u19.View.fromNumber(0), "Enum has no 0 default")
    else
        if a1.view ~= nil then
            a1.view
        else
            assert(u19.View.fromNumber(0), "Enum has no 0 default")
    v1.view = view
    v1.cursor = if a1 == nil then "" else if a1.cursor ~= nil then a1.cursor else ""
    v1.page_size = if a1 == nil then 0 else if a1.page_size ~= nil then a1.page_size else 0
    v1.config_key = if a1 == nil then "" else if a1.config_key ~= nil then a1.config_key else ""
    v1.surface_key = if a1 == nil then
        ""
    else
        if a1.surface_key ~= nil then a1.surface_key else ""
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
    v1.subcategory = if a1 == nil then
        nil
    else
        if a1.subcategory ~= nil then a1.subcategory else nil
    v1.owner_user_id = if a1 == nil then
        nil
    else
        if a1.owner_user_id ~= nil then a1.owner_user_id else nil
    v1.include_navigation = if a1 == nil then
        nil
    else
        if a1.include_navigation ~= nil then a1.include_navigation else nil

    return (setmetatable(v1, u56))
end

function u56:encode() -- Line: 292; upvalues: u19 (val), proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.view ~= nil then
        if self.view == nil then
            if self.view ~= u19.View.fromNumber(0) then
                v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
                v1, v2 = proto.writeVarInt(v1, v2, u19.View.toNumber(self.view))
                v3 = v1
                v4 = v2
            end
        elseif self.view ~= 0 or self.view ~= u19.View.fromNumber(0) then
            v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.View.toNumber(self.view))
            v3 = v1
            v4 = v2
        end
    end

    if self.cursor ~= nil and self.cursor ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.cursor)
        v3 = v1
        v4 = v2
    end

    if self.page_size ~= nil and self.page_size ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.page_size)
        v3 = v1
        v4 = v2
    end

    if self.config_key ~= nil and self.config_key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.config_key)
        v3 = v1
        v4 = v2
    end

    if self.surface_key ~= nil and self.surface_key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.surface_key)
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
            v5, v6 = proto.writeTag(v3, v4, 6, proto.wireTypes.lengthDelimited)
            v5, v6 = proto.writeBuffer(v5, v6, v7, v8)
            v3 = v5
            v4 = v6
        end
    end

    if self.client_capabilities ~= nil then
        local v9
        v1 = self.client_capabilities:encode()
        v2, v9 = proto.writeTag(v3, v4, 7, proto.wireTypes.lengthDelimited)
        v2, v9 = proto.writeBuffer(v2, v9, v1, buffer.len(v1))
        v3 = v2
        v4 = v9
    end

    if self.subcategory ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 8, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.subcategory)
        v3 = v1
        v4 = v2
    end

    if self.owner_user_id ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 9, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.owner_user_id)
        v3 = v1
        v4 = v2
    end

    if self.include_navigation ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 10, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.include_navigation then 0 else 1)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u56.decode(a1)
    -- Line: 363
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
            elseif v1 == 2 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.cursor = buffer.tostring(v4)
            elseif v1 == 4 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.config_key = buffer.tostring(v4)
            elseif v1 == 5 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.surface_key = buffer.tostring(v4)
            elseif v1 == 6 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v4 = u19.LibraryPageRequest_CachedRobloxComponentToTemplateIdEntry.decode(v4)
                v6.cached_roblox_component_to_template_id[v4.key or ""] = v4.value or ""
            elseif v1 == 7 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.client_capabilities = client_capabilities.ClientCapabilities.decode(v4)
            elseif v1 ~= 8 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.subcategory = buffer.tostring(v4)
            end
        elseif v1 == 1 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.view = u19.View.fromNumber(v3) or v3
        elseif v1 == 3 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.page_size = v4
        elseif v1 == 9 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.owner_user_id = v4
        elseif v1 ~= 10 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.include_navigation = v4
        end
    end

    return v6
end

function u56:jsonEncode() -- Line: 460; upvalues: u19 (val)
    local v1 = {}

    if self.view ~= nil then
        local view_2

        if self.view == nil then
            if self.view ~= u19.View.fromNumber(0) then
                view_2 = if typeof(self.view) ~= "number" then
                    u19.View.toNumber(self.view)
                else
                    self.view
                v1.view = view_2
            end
        elseif self.view ~= 0 or self.view ~= u19.View.fromNumber(0) then
            view_2 = if typeof(self.view) ~= "number" then
                u19.View.toNumber(self.view)
            else
                self.view
            v1.view = view_2
        end
    end

    if self.cursor ~= nil and self.cursor ~= "" then
        v1.cursor = self.cursor
    end

    if self.page_size ~= nil and self.page_size ~= 0 then
        v1.pageSize = self.page_size
    end

    if self.config_key ~= nil and self.config_key ~= "" then
        v1.configKey = self.config_key
    end

    if self.surface_key ~= nil and self.surface_key ~= "" then
        v1.surfaceKey = self.surface_key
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

    if self.subcategory ~= nil then
        v1.subcategory = self.subcategory
    end

    if self.owner_user_id ~= nil then
        v1.ownerUserId = self.owner_user_id
    end

    if self.include_navigation ~= nil then
        v1.includeNavigation = self.include_navigation
    end

    return v1
end

function u56.jsonDecode(a1)
    -- Line: 513
    -- upvalues: u56 (val), u19 (val), client_capabilities (val)
    -- types: a1: table
    local v1
    local v2 = u56.new()

    if a1.view ~= nil then
        local view_2 = if typeof(a1.view) ~= "number" then
            u19.View.fromName(a1.view) or a1.view
        else
            u19.View.fromNumber(a1.view) or a1.view
        v2.view = view_2
    end

    if a1.cursor ~= nil then
        v2.cursor = a1.cursor
    end

    if a1.page_size ~= nil then
        v2.page_size = a1.page_size
    end

    if a1.pageSize ~= nil then
        v2.page_size = a1.pageSize
    end

    if a1.config_key ~= nil then
        v2.config_key = a1.config_key
    end

    if a1.configKey ~= nil then
        v2.config_key = a1.configKey
    end

    if a1.surface_key ~= nil then
        v2.surface_key = a1.surface_key
    end

    if a1.surfaceKey ~= nil then
        v2.surface_key = a1.surfaceKey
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

    if a1.subcategory ~= nil then
        v2.subcategory = a1.subcategory
    end

    if a1.owner_user_id ~= nil then
        v2.owner_user_id = a1.owner_user_id
    end

    if a1.ownerUserId ~= nil then
        v2.owner_user_id = a1.ownerUserId
    end

    if a1.include_navigation ~= nil then
        v2.include_navigation = a1.include_navigation
    end

    if a1.includeNavigation ~= nil then
        v2.include_navigation = a1.includeNavigation
    end

    return v2
end

u56.descriptor = {
    name = "LibraryPageRequest",
    fullName = "roblox.apppageplatform.userlibrary.v1beta1.LibraryPageRequest",
}
u19.LibraryPageRequest = u56

typeRegistry.default:register(u19.LibraryPageRequest)

local u68 = {}
u68.__index = u68

function u68.new(a1) -- Line: 620; upvalues: u68 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u68))
end

function u68:encode() -- Line: 632; upvalues: proto (val)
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

function u68.decode(a1) -- Line: 653; upvalues: u68 (val), proto (val); types: a1: buffer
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

function u68:jsonEncode() -- Line: 703
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u68.jsonDecode(a1) -- Line: 719; upvalues: u68 (val); types: a1: table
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
    name = "LibraryPageRequest_CachedRobloxComponentToTemplateIdEntry",
    fullName = "roblox.apppageplatform.userlibrary.v1beta1.CachedRobloxComponentToTemplateIdEntry",
}
u19.LibraryPageRequest_CachedRobloxComponentToTemplateIdEntry = u68

typeRegistry.default:register(u19.LibraryPageRequest_CachedRobloxComponentToTemplateIdEntry)

local u80 = {}
u80.__index = u80

function u80.new(a1) -- Line: 750; upvalues: u19 (val), u80 (val); types: a1: table?
    local v1 = {
        collection_id = if a1 == nil then "" else if a1.collection_id ~= nil then a1.collection_id else "",
    }
    local view = if a1 == nil then
        assert(u19.View.fromNumber(0), "Enum has no 0 default")
    else
        if a1.view ~= nil then
            a1.view
        else
            assert(u19.View.fromNumber(0), "Enum has no 0 default")
    v1.view = view
    v1.cursor = if a1 == nil then "" else if a1.cursor ~= nil then a1.cursor else ""
    v1.page_size = if a1 == nil then 0 else if a1.page_size ~= nil then a1.page_size else 0
    v1.config_key = if a1 == nil then "" else if a1.config_key ~= nil then a1.config_key else ""
    v1.surface_key = if a1 == nil then
        ""
    else
        if a1.surface_key ~= nil then a1.surface_key else ""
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

    return (setmetatable(v1, u80))
end

function u80:encode() -- Line: 770; upvalues: proto (val), u19 (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.collection_id ~= nil and self.collection_id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.collection_id)
        v3 = v1
        v4 = v2
    end

    if self.view ~= nil then
        if self.view == nil then
            if self.view ~= u19.View.fromNumber(0) then
                v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
                v1, v2 = proto.writeVarInt(v1, v2, u19.View.toNumber(self.view))
                v3 = v1
                v4 = v2
            end
        elseif self.view ~= 0 or self.view ~= u19.View.fromNumber(0) then
            v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.View.toNumber(self.view))
            v3 = v1
            v4 = v2
        end
    end

    if self.cursor ~= nil and self.cursor ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.cursor)
        v3 = v1
        v4 = v2
    end

    if self.page_size ~= nil and self.page_size ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.page_size)
        v3 = v1
        v4 = v2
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
            v5, v6 = proto.writeTag(v3, v4, 7, proto.wireTypes.lengthDelimited)
            v5, v6 = proto.writeBuffer(v5, v6, v7, v8)
            v3 = v5
            v4 = v6
        end
    end

    if self.client_capabilities ~= nil then
        local v9
        v1 = self.client_capabilities:encode()
        v2, v9 = proto.writeTag(v3, v4, 8, proto.wireTypes.lengthDelimited)
        v2, v9 = proto.writeBuffer(v2, v9, v1, buffer.len(v1))
        v3 = v2
        v4 = v9
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u80.decode(a1)
    -- Line: 831
    -- upvalues: u80 (val), proto (val), u19 (val), client_capabilities (val)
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
                v6.collection_id = buffer.tostring(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.cursor = buffer.tostring(v4)
            elseif v1 == 5 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.config_key = buffer.tostring(v4)
            elseif v1 == 6 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.surface_key = buffer.tostring(v4)
            elseif v1 == 7 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v4 = u19.CollectionPageRequest_CachedRobloxComponentToTemplateIdEntry.decode(v4)
                v6.cached_roblox_component_to_template_id[v4.key or ""] = v4.value or ""
            elseif v1 ~= 8 then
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
            v6.view = u19.View.fromNumber(v3) or v3
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.page_size = v4
        end
    end

    return v6
end

function u80:jsonEncode() -- Line: 918; upvalues: u19 (val)
    local v1 = {}

    if self.collection_id ~= nil and self.collection_id ~= "" then
        v1.collectionId = self.collection_id
    end

    if self.view ~= nil then
        local view_2

        if self.view == nil then
            if self.view ~= u19.View.fromNumber(0) then
                view_2 = if typeof(self.view) ~= "number" then
                    u19.View.toNumber(self.view)
                else
                    self.view
                v1.view = view_2
            end
        elseif self.view ~= 0 or self.view ~= u19.View.fromNumber(0) then
            view_2 = if typeof(self.view) ~= "number" then
                u19.View.toNumber(self.view)
            else
                self.view
            v1.view = view_2
        end
    end

    if self.cursor ~= nil and self.cursor ~= "" then
        v1.cursor = self.cursor
    end

    if self.page_size ~= nil and self.page_size ~= 0 then
        v1.pageSize = self.page_size
    end

    if self.config_key ~= nil and self.config_key ~= "" then
        v1.configKey = self.config_key
    end

    if self.surface_key ~= nil and self.surface_key ~= "" then
        v1.surfaceKey = self.surface_key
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

function u80.jsonDecode(a1)
    -- Line: 963
    -- upvalues: u80 (val), u19 (val), client_capabilities (val)
    -- types: a1: table
    local v1
    local v2 = u80.new()

    if a1.collection_id ~= nil then
        v2.collection_id = a1.collection_id
    end

    if a1.collectionId ~= nil then
        v2.collection_id = a1.collectionId
    end

    if a1.view ~= nil then
        local view_2 = if typeof(a1.view) ~= "number" then
            u19.View.fromName(a1.view) or a1.view
        else
            u19.View.fromNumber(a1.view) or a1.view
        v2.view = view_2
    end

    if a1.cursor ~= nil then
        v2.cursor = a1.cursor
    end

    if a1.page_size ~= nil then
        v2.page_size = a1.page_size
    end

    if a1.pageSize ~= nil then
        v2.page_size = a1.pageSize
    end

    if a1.config_key ~= nil then
        v2.config_key = a1.config_key
    end

    if a1.configKey ~= nil then
        v2.config_key = a1.configKey
    end

    if a1.surface_key ~= nil then
        v2.surface_key = a1.surface_key
    end

    if a1.surfaceKey ~= nil then
        v2.surface_key = a1.surfaceKey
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

u80.descriptor = {
    name = "CollectionPageRequest",
    fullName = "roblox.apppageplatform.userlibrary.v1beta1.CollectionPageRequest",
}
u19.CollectionPageRequest = u80

typeRegistry.default:register(u19.CollectionPageRequest)

local u92 = {}
u92.__index = u92

function u92.new(a1) -- Line: 1058; upvalues: u92 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u92))
end

function u92:encode() -- Line: 1070; upvalues: proto (val)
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

function u92.decode(a1) -- Line: 1091; upvalues: u92 (val), proto (val); types: a1: buffer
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

function u92:jsonEncode() -- Line: 1141
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u92.jsonDecode(a1) -- Line: 1157; upvalues: u92 (val); types: a1: table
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
    name = "CollectionPageRequest_CachedRobloxComponentToTemplateIdEntry",
    fullName = "roblox.apppageplatform.userlibrary.v1beta1.CachedRobloxComponentToTemplateIdEntry",
}
u19.CollectionPageRequest_CachedRobloxComponentToTemplateIdEntry = u92

typeRegistry.default:register(u19.CollectionPageRequest_CachedRobloxComponentToTemplateIdEntry)

local u104 = {}
u104.__index = u104

function u104.new(a1) -- Line: 1188; upvalues: u104 (val); types: a1: table?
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

    return (setmetatable(v1, u104))
end

function u104:encode() -- Line: 1197; upvalues: proto (val)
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

function u104.decode(a1)
    -- Line: 1247
    -- upvalues: u104 (val), proto (val), page_entry_content (val), hydration_content (val), u19 (val)
    -- upvalues: template_entry (val)
    -- types: a1: buffer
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

            table.insert(v6.page_entries, (page_entry_content.UniversalPageEntry.decode(v4)))
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.hydration_data = hydration_content.HydrationContent.decode(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.PageResponse_TemplatesEntry.decode(v4)
            v5 = template_entry.TemplateEntry.new()
            v6.templates[v4.key or ""] = v4.value or v5
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.PageResponse_LocalizedLiteralsEntry.decode(v4)
            v6.localized_literals[v4.key or ""] = v4.value or ""
        end
    end

    return v6
end

function u104:jsonEncode() -- Line: 1323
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

function u104.jsonDecode(a1)
    -- Line: 1357
    -- upvalues: u104 (val), page_entry_content (val), hydration_content (val), template_entry (val)
    -- types: a1: table
    local v1
    local v2 = u104.new()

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

u104.descriptor = {name = "PageResponse", fullName = "roblox.apppageplatform.userlibrary.v1beta1.PageResponse"}
u19.PageResponse = u104

typeRegistry.default:register(u19.PageResponse)

local u116 = {}
u116.__index = u116

function u116.new(a1) -- Line: 1440; upvalues: u116 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u116))
end

function u116:encode() -- Line: 1449; upvalues: proto (val)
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

function u116.decode(a1) -- Line: 1469; upvalues: u116 (val), proto (val), template_entry (val); types: a1: buffer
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
            v6.value = template_entry.TemplateEntry.decode(v4)
        end
    end

    return v6
end

function u116:jsonEncode() -- Line: 1517
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u116.jsonDecode(a1) -- Line: 1531; upvalues: u116 (val), template_entry (val); types: a1: table
    local v1 = u116.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = template_entry.TemplateEntry.jsonDecode(a1.value)
    end

    return v1
end

u116.descriptor = {
    name = "PageResponse_TemplatesEntry",
    fullName = "roblox.apppageplatform.userlibrary.v1beta1.TemplatesEntry",
}
u19.PageResponse_TemplatesEntry = u116

typeRegistry.default:register(u19.PageResponse_TemplatesEntry)

local u128 = {}
u128.__index = u128

function u128.new(a1) -- Line: 1559; upvalues: u128 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u128))
end

function u128:encode() -- Line: 1568; upvalues: proto (val)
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

function u128.decode(a1) -- Line: 1587; upvalues: u128 (val), proto (val); types: a1: buffer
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
            v6.value = buffer.tostring(v4)
        end
    end

    return v6
end

function u128:jsonEncode() -- Line: 1635
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u128.jsonDecode(a1) -- Line: 1649; upvalues: u128 (val); types: a1: table
    local v1 = u128.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u128.descriptor = {
    name = "PageResponse_LocalizedLiteralsEntry",
    fullName = "roblox.apppageplatform.userlibrary.v1beta1.LocalizedLiteralsEntry",
}
u19.PageResponse_LocalizedLiteralsEntry = u128

typeRegistry.default:register(u19.PageResponse_LocalizedLiteralsEntry)

u19.View = {
    fromNumber = function(a1) -- Line: 1676; types: a1: number
        if a1 == 0 then
            return "VIEW_INVALID"
        end

        if a1 == 1 then
            return "VIEW_ALL"
        end

        if a1 == 2 then
            return "VIEW_COLLECTIONS"
        end

        if a1 == 3 then
            return "VIEW_GAMES"
        end

        if a1 == 4 then
            return "VIEW_AVATARS"
        end

        if a1 == 5 then
            return "VIEW_AVATAR_ITEMS"
        end

        if a1 == 6 then
            return "VIEW_SONGS"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 1696
        if a1 == "VIEW_INVALID" then
            return 0
        end

        if a1 == "VIEW_ALL" then
            return 1
        end

        if a1 == "VIEW_COLLECTIONS" then
            return 2
        end

        if a1 == "VIEW_GAMES" then
            return 3
        end

        if a1 == "VIEW_AVATARS" then
            return 4
        end

        if a1 == "VIEW_AVATAR_ITEMS" then
            return 5
        end

        if a1 == "VIEW_SONGS" then
            return 6
        end

        return a1
    end,
    fromName = function(a1) -- Line: 1716; types: a1: string
        if a1 == "VIEW_INVALID" then
            return "VIEW_INVALID"
        end

        if a1 == "VIEW_ALL" then
            return "VIEW_ALL"
        end

        if a1 == "VIEW_COLLECTIONS" then
            return "VIEW_COLLECTIONS"
        end

        if a1 == "VIEW_GAMES" then
            return "VIEW_GAMES"
        end

        if a1 == "VIEW_AVATARS" then
            return "VIEW_AVATARS"
        end

        if a1 == "VIEW_AVATAR_ITEMS" then
            return "VIEW_AVATAR_ITEMS"
        end

        if a1 == "VIEW_SONGS" then
            return "VIEW_SONGS"
        end

        return nil
    end,
}

return {
    LibraryPageRequest = u19.LibraryPageRequest,
    CollectionPageRequest = u19.CollectionPageRequest,
    PageResponse = u19.PageResponse,
    View = u19.View,
}