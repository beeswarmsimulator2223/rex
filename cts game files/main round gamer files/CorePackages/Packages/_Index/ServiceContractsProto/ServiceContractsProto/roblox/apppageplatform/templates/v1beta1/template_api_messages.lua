-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.templates.v1beta1.template_api_messages
-- Decompile time: 28.96 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities)
local display_location = require(script.Parent.Parent.Parent.shared.v1beta1.display_location)
local template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
local u47 = {}
u47.__index = u47

function u47.new(a1) -- Line: 208; upvalues: display_location (val), u47 (val); types: a1: table?
    local v1 = {}
    local display_location_2 = if a1 == nil then
        assert(display_location.DisplayLocation.fromNumber(0), "Enum has no 0 default")
    else
        if a1.display_location ~= nil then
            a1.display_location
        else
            assert(display_location.DisplayLocation.fromNumber(0), "Enum has no 0 default")
    v1.display_location = display_location_2
    v1.roblox_component_to_template_id = if a1 == nil then
        {}
    else
        if a1.roblox_component_to_template_id ~= nil then a1.roblox_component_to_template_id else {}

    return (setmetatable(v1, u47))
end

function u47:encode() -- Line: 224; upvalues: display_location (val), proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.display_location ~= nil then
        local v4

        if self.display_location == nil then
            if self.display_location ~= display_location.DisplayLocation.fromNumber(0) then
                v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
                v1, v4 = proto.writeVarInt(v1, v4, display_location.DisplayLocation.toNumber(self.display_location))
                v2 = v1
                v3 = v4
            end
        elseif self.display_location ~= 0
            or self.display_location ~= display_location.DisplayLocation.fromNumber(0) then
            v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
            v1, v4 = proto.writeVarInt(v1, v4, display_location.DisplayLocation.toNumber(self.display_location))
            v2 = v1
            v3 = v4
        end
    end

    if self.roblox_component_to_template_id ~= nil
        and next(self.roblox_component_to_template_id) ~= nil then
        local v5, v6, v7, v8

        for i, j in self.roblox_component_to_template_id do
            v5, v6 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v5, v6 = proto.writeString(v5, v6, i)
            v5, v6 = proto.writeTag(v5, v6, 2, proto.wireTypes.lengthDelimited)
            v5, v6 = proto.writeString(v5, v6, j)
            v7 = v5
            v8 = v6
            v5, v6 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v5, v6 = proto.writeBuffer(v5, v6, v7, v8)
            v2 = v5
            v3 = v6
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u47.decode(a1)
    -- Line: 264
    -- upvalues: u47 (val), proto (val), display_location (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u47.new()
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
            elseif v1 ~= 2 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v4 = u19.DisplayLocationTemplateMapping_RobloxComponentToTemplateIdEntry.decode(v4)
                v6.roblox_component_to_template_id[v4.key or ""] = v4.value or ""
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.display_location = display_location.DisplayLocation.fromNumber(v3) or v3
        end
    end

    return v6
end

function u47:jsonEncode() -- Line: 323; upvalues: display_location (val)
    local v1 = {}

    if self.display_location ~= nil then
        local display_location_3

        if self.display_location == nil then
            if self.display_location ~= display_location.DisplayLocation.fromNumber(0) then
                display_location_3 = if typeof(self.display_location) ~= "number" then
                    display_location.DisplayLocation.toNumber(self.display_location)
                else
                    self.display_location
                v1.displayLocation = display_location_3
            end
        elseif self.display_location ~= 0
            or self.display_location ~= display_location.DisplayLocation.fromNumber(0) then
            display_location_3 = if typeof(self.display_location) ~= "number" then
                display_location.DisplayLocation.toNumber(self.display_location)
            else
                self.display_location
            v1.displayLocation = display_location_3
        end
    end

    if self.roblox_component_to_template_id ~= nil
        and next(self.roblox_component_to_template_id) ~= nil then
        local v2 = {}

        for i, j in self.roblox_component_to_template_id do
            v2[i] = j
        end

        v1.robloxComponentToTemplateId = v2
    end

    return v1
end

function u47.jsonDecode(a1) -- Line: 352; upvalues: u47 (val), display_location (val); types: a1: table
    local v1
    local v2 = u47.new()

    if a1.display_location ~= nil then
        local display_location_3 = if typeof(a1.display_location) ~= "number" then
            display_location.DisplayLocation.fromName(a1.display_location)
                or a1.display_location
        else
            display_location.DisplayLocation.fromNumber(a1.display_location)
                or a1.display_location
        v2.display_location = display_location_3
    end

    if a1.displayLocation ~= nil then
        local displayLocation_2 = if typeof(a1.displayLocation) ~= "number" then
            display_location.DisplayLocation.fromName(a1.displayLocation)
                or a1.displayLocation
        else
            display_location.DisplayLocation.fromNumber(a1.displayLocation)
                or a1.displayLocation
        v2.display_location = displayLocation_2
    end

    if a1.roblox_component_to_template_id ~= nil then
        v1 = {}

        for i, j in a1.roblox_component_to_template_id do
            v1[i] = j
        end

        v2.roblox_component_to_template_id = v1
    end

    if a1.robloxComponentToTemplateId ~= nil then
        v1 = {}

        for k, n in a1.robloxComponentToTemplateId do
            v1[k] = n
        end

        v2.roblox_component_to_template_id = v1
    end

    return v2
end

u47.descriptor = {
    name = "DisplayLocationTemplateMapping",
    fullName = "roblox.apppageplatform.templates.v1beta1.DisplayLocationTemplateMapping",
}
u19.DisplayLocationTemplateMapping = u47

typeRegistry.default:register(u19.DisplayLocationTemplateMapping)

local u59 = {}
u59.__index = u59

function u59.new(a1) -- Line: 411; upvalues: u59 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u59))
end

function u59:encode() -- Line: 423; upvalues: proto (val)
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

function u59.decode(a1) -- Line: 444; upvalues: u59 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u59.new()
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

function u59:jsonEncode() -- Line: 494
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u59.jsonDecode(a1) -- Line: 510; upvalues: u59 (val); types: a1: table
    local v1 = u59.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u59.descriptor = {
    name = "DisplayLocationTemplateMapping_RobloxComponentToTemplateIdEntry",
    fullName = "roblox.apppageplatform.templates.v1beta1.RobloxComponentToTemplateIdEntry",
}
u19.DisplayLocationTemplateMapping_RobloxComponentToTemplateIdEntry = u59

typeRegistry.default:register(u19.DisplayLocationTemplateMapping_RobloxComponentToTemplateIdEntry)

local u71 = {}
u71.__index = u71

function u71.new(a1) -- Line: 541; upvalues: u71 (val); types: a1: table?
    local v1 = {
        display_locations = if a1 == nil then {} else if a1.display_locations ~= nil then a1.display_locations else {},
    }
    v1.client_capabilities = if a1 == nil then
        nil
    else
        if a1.client_capabilities ~= nil then a1.client_capabilities else nil
    v1.cached_component_mappings = if a1 == nil then
        {}
    else
        if a1.cached_component_mappings ~= nil then a1.cached_component_mappings else {}
    v1.locale = if a1 == nil then "" else if a1.locale ~= nil then a1.locale else ""

    return (setmetatable(v1, u71))
end

function u71:encode() -- Line: 554; upvalues: proto (val), display_location (val)
    local v1, v2, v3, v4
    local v5 = buffer.create(0)
    local v6 = 0

    if self.display_locations ~= nil and #self.display_locations > 0 then
        for i, j in self.display_locations do
            v3, v4 = proto.writeTag(v5, v6, 1, proto.wireTypes.varint)
            v3, v4 = proto.writeVarInt(v3, v4, display_location.DisplayLocation.toNumber(j))
            v5 = v3
            v6 = v4
        end
    end

    if self.client_capabilities ~= nil then
        local v7
        v1 = self.client_capabilities:encode()
        v2, v7 = proto.writeTag(v5, v6, 2, proto.wireTypes.lengthDelimited)
        v2, v7 = proto.writeBuffer(v2, v7, v1, buffer.len(v1))
        v5 = v2
        v6 = v7
    end

    if self.cached_component_mappings ~= nil and #self.cached_component_mappings > 0 then
        local v8

        for k, n in self.cached_component_mappings do
            v3 = n:encode()
            v4, v8 = proto.writeTag(v5, v6, 3, proto.wireTypes.lengthDelimited)
            v4, v8 = proto.writeBuffer(v4, v8, v3, buffer.len(v3))
            v5 = v4
            v6 = v8
        end
    end

    if self.locale ~= nil and self.locale ~= "" then
        v1, v2 = proto.writeTag(v5, v6, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.locale)
        v5 = v1
        v6 = v2
    end

    v1 = buffer.create(v6)
    buffer.copy(v1, 0, v5, 0, v6)

    return v1
end

function u71.decode(a1)
    -- Line: 593
    -- upvalues: u71 (val), proto (val), display_location (val), client_capabilities (val), u19 (val)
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
                v6.client_capabilities = client_capabilities.ClientCapabilities.decode(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.cached_component_mappings, (u19.DisplayLocationTemplateMapping.decode(v4)))
            elseif v1 ~= 4 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.locale = buffer.tostring(v4)
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5

            table.insert(v6.display_locations, (display_location.DisplayLocation.fromNumber(v3)) or v3)
        end
    end

    return v6
end

function u71:jsonEncode() -- Line: 659; upvalues: display_location (val)
    local v1
    local v2 = {}

    if self.display_locations ~= nil then
        v1 = #self.display_locations

        if v1 > 0 then
            v1 = {}
            local v3 = nil
            local v4 = nil

            for i, j in self.display_locations, v3, v4 do
                table.insert(v1, if typeof(j) ~= "number" then display_location.DisplayLocation.toNumber(j) else j)
            end

            v2.displayLocations = v1
        end
    end

    if self.client_capabilities ~= nil then
        v2.clientCapabilities = self.client_capabilities:jsonEncode()
    end

    if self.cached_component_mappings ~= nil then
        v1 = #self.cached_component_mappings

        if v1 > 0 then
            v1 = {}

            for k, n in self.cached_component_mappings do
                table.insert(v1, (n:jsonEncode()))
            end

            v2.cachedComponentMappings = v1
        end
    end

    if self.locale ~= nil and self.locale ~= "" then
        v2.locale = self.locale
    end

    return v2
end

function u71.jsonDecode(a1)
    -- Line: 696
    -- upvalues: u71 (val), display_location (val), client_capabilities (val), u19 (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = u71.new()

    if a1.display_locations ~= nil then
        v1 = {}
        v2 = nil
        v3 = nil

        for i, j in a1.display_locations, v2, v3 do
            table.insert(v1, if typeof(j) ~= "number" then display_location.DisplayLocation.fromName(j) or j else display_location.DisplayLocation.fromNumber(j) or j)
        end

        v4.display_locations = v1
    end

    if a1.displayLocations ~= nil then
        v1 = {}
        v2 = nil
        v3 = nil

        for k, n in a1.displayLocations, v2, v3 do
            table.insert(v1, if typeof(n) ~= "number" then display_location.DisplayLocation.fromName(n) or n else display_location.DisplayLocation.fromNumber(n) or n)
        end

        v4.display_locations = v1
    end

    if a1.client_capabilities ~= nil then
        v4.client_capabilities = client_capabilities.ClientCapabilities.jsonDecode(a1.client_capabilities)
    end

    if a1.clientCapabilities ~= nil then
        v4.client_capabilities = client_capabilities.ClientCapabilities.jsonDecode(a1.clientCapabilities)
    end

    if a1.cached_component_mappings ~= nil then
        v1 = {}

        for m, i5 in a1.cached_component_mappings do
            table.insert(v1, (u19.DisplayLocationTemplateMapping.jsonDecode(i5)))
        end

        v4.cached_component_mappings = v1
    end

    if a1.cachedComponentMappings ~= nil then
        v1 = {}

        for i6, i7 in a1.cachedComponentMappings do
            table.insert(v1, (u19.DisplayLocationTemplateMapping.jsonDecode(i7)))
        end

        v4.cached_component_mappings = v1
    end

    if a1.locale ~= nil then
        v4.locale = a1.locale
    end

    return v4
end

u71.descriptor = {
    name = "GetTemplatesRequest",
    fullName = "roblox.apppageplatform.templates.v1beta1.GetTemplatesRequest",
}
u19.GetTemplatesRequest = u71

typeRegistry.default:register(u19.GetTemplatesRequest)

local u83 = {}
u83.__index = u83

function u83.new(a1) -- Line: 790; upvalues: u83 (val); types: a1: table?
    local v1 = {
        templates = if a1 == nil then {} else if a1.templates ~= nil then a1.templates else {},
    }
    v1.component_mappings = if a1 == nil then
        {}
    else
        if a1.component_mappings ~= nil then a1.component_mappings else {}
    v1.valid_cached_component_mappings = if a1 == nil then
        {}
    else
        if a1.valid_cached_component_mappings ~= nil then a1.valid_cached_component_mappings else {}
    v1.localized_literals = if a1 == nil then
        {}
    else
        if a1.localized_literals ~= nil then a1.localized_literals else {}

    return (setmetatable(v1, u83))
end

function u83:encode() -- Line: 801; upvalues: proto (val)
    local v1, v2, v3, v4
    local v5 = buffer.create(0)
    local v6 = 0

    if self.templates ~= nil and next(self.templates) ~= nil then
        local v7

        for i, j in self.templates do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i)
            v3 = v1
            v1 = j:encode()
            v2, v7 = proto.writeTag(v3, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v7 = proto.writeBuffer(v2, v7, v1, buffer.len(v1))
            v3 = v2
            v4 = v7
            v2, v7 = proto.writeTag(v5, v6, 1, proto.wireTypes.lengthDelimited)
            v2, v7 = proto.writeBuffer(v2, v7, v3, v4)
            v5 = v2
            v6 = v7
        end
    end

    if self.component_mappings ~= nil and #self.component_mappings > 0 then
        for k, n in self.component_mappings do
            v3 = n:encode()
            v4, v1 = proto.writeTag(v5, v6, 2, proto.wireTypes.lengthDelimited)
            v4, v1 = proto.writeBuffer(v4, v1, v3, buffer.len(v3))
            v5 = v4
            v6 = v1
        end
    end

    if self.valid_cached_component_mappings ~= nil and #self.valid_cached_component_mappings > 0 then
        for m, i5 in self.valid_cached_component_mappings do
            v3 = i5:encode()
            v4, v1 = proto.writeTag(v5, v6, 3, proto.wireTypes.lengthDelimited)
            v4, v1 = proto.writeBuffer(v4, v1, v3, buffer.len(v3))
            v5 = v4
            v6 = v1
        end
    end

    if self.localized_literals ~= nil and next(self.localized_literals) ~= nil then
        for i6, i7 in self.localized_literals do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i6)
            v1, v2 = proto.writeTag(v1, v2, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i7)
            v3 = v1
            v4 = v2
            v1, v2 = proto.writeTag(v5, v6, 4, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeBuffer(v1, v2, v3, v4)
            v5 = v1
            v6 = v2
        end
    end

    local v8 = buffer.create(v6)
    buffer.copy(v8, 0, v5, 0, v6)

    return v8
end

function u83.decode(a1)
    -- Line: 853
    -- upvalues: u83 (val), proto (val), u19 (val), template_entry (val)
    -- types: a1: buffer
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
            v4 = u19.GetTemplatesResponse_TemplatesEntry.decode(v4)
            v5 = template_entry.TemplateEntry.new()
            v6.templates[v4.key or ""] = v4.value or v5
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.component_mappings, (u19.DisplayLocationTemplateMapping.decode(v4)))
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.valid_cached_component_mappings, (u19.DisplayLocationTemplateMapping.decode(v4)))
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.GetTemplatesResponse_LocalizedLiteralsEntry.decode(v4)
            v6.localized_literals[v4.key or ""] = v4.value or ""
        end
    end

    return v6
end

function u83:jsonEncode() -- Line: 928
    local v1
    local v2 = {}

    if self.templates ~= nil and next(self.templates) ~= nil then
        v1 = {}

        for i, j in self.templates do
            v1[i] = (j:jsonEncode())
        end

        v2.templates = v1
    end

    if self.component_mappings ~= nil then
        v1 = #self.component_mappings

        if v1 > 0 then
            v1 = {}

            for k, n in self.component_mappings do
                table.insert(v1, (n:jsonEncode()))
            end

            v2.componentMappings = v1
        end
    end

    if self.valid_cached_component_mappings ~= nil then
        v1 = #self.valid_cached_component_mappings

        if v1 > 0 then
            v1 = {}

            for m, i5 in self.valid_cached_component_mappings do
                table.insert(v1, (i5:jsonEncode()))
            end

            v2.validCachedComponentMappings = v1
        end
    end

    if self.localized_literals ~= nil and next(self.localized_literals) ~= nil then
        v1 = {}

        for i6, i7 in self.localized_literals do
            v1[i6] = i7
        end

        v2.localizedLiterals = v1
    end

    return v2
end

function u83.jsonDecode(a1) -- Line: 966; upvalues: u83 (val), template_entry (val), u19 (val); types: a1: table
    local v1
    local v2 = u83.new()

    if a1.templates ~= nil then
        v1 = {}

        for i, j in a1.templates do
            v1[i] = (template_entry.TemplateEntry.jsonDecode(j))
        end

        v2.templates = v1
    end

    if a1.component_mappings ~= nil then
        v1 = {}

        for k, n in a1.component_mappings do
            table.insert(v1, (u19.DisplayLocationTemplateMapping.jsonDecode(n)))
        end

        v2.component_mappings = v1
    end

    if a1.componentMappings ~= nil then
        v1 = {}

        for m, i5 in a1.componentMappings do
            table.insert(v1, (u19.DisplayLocationTemplateMapping.jsonDecode(i5)))
        end

        v2.component_mappings = v1
    end

    if a1.valid_cached_component_mappings ~= nil then
        v1 = {}

        for i6, i7 in a1.valid_cached_component_mappings do
            table.insert(v1, (u19.DisplayLocationTemplateMapping.jsonDecode(i7)))
        end

        v2.valid_cached_component_mappings = v1
    end

    if a1.validCachedComponentMappings ~= nil then
        v1 = {}

        for i8, i9 in a1.validCachedComponentMappings do
            table.insert(v1, (u19.DisplayLocationTemplateMapping.jsonDecode(i9)))
        end

        v2.valid_cached_component_mappings = v1
    end

    if a1.localized_literals ~= nil then
        v1 = {}

        for i10, i11 in a1.localized_literals do
            v1[i10] = i11
        end

        v2.localized_literals = v1
    end

    if a1.localizedLiterals ~= nil then
        v1 = {}

        for i12, i13 in a1.localizedLiterals do
            v1[i12] = i13
        end

        v2.localized_literals = v1
    end

    return v2
end

u83.descriptor = {
    name = "GetTemplatesResponse",
    fullName = "roblox.apppageplatform.templates.v1beta1.GetTemplatesResponse",
}
u19.GetTemplatesResponse = u83

typeRegistry.default:register(u19.GetTemplatesResponse)

local u95 = {}
u95.__index = u95

function u95.new(a1) -- Line: 1049; upvalues: u95 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u95))
end

function u95:encode() -- Line: 1058; upvalues: proto (val)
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

function u95.decode(a1) -- Line: 1078; upvalues: u95 (val), proto (val), template_entry (val); types: a1: buffer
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
            v6.value = template_entry.TemplateEntry.decode(v4)
        end
    end

    return v6
end

function u95:jsonEncode() -- Line: 1126
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u95.jsonDecode(a1) -- Line: 1140; upvalues: u95 (val), template_entry (val); types: a1: table
    local v1 = u95.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = template_entry.TemplateEntry.jsonDecode(a1.value)
    end

    return v1
end

u95.descriptor = {
    name = "GetTemplatesResponse_TemplatesEntry",
    fullName = "roblox.apppageplatform.templates.v1beta1.TemplatesEntry",
}
u19.GetTemplatesResponse_TemplatesEntry = u95

typeRegistry.default:register(u19.GetTemplatesResponse_TemplatesEntry)

local u107 = {}
u107.__index = u107

function u107.new(a1) -- Line: 1170; upvalues: u107 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u107))
end

function u107:encode() -- Line: 1179; upvalues: proto (val)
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

function u107.decode(a1) -- Line: 1200; upvalues: u107 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u107.new()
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

function u107:jsonEncode() -- Line: 1250
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u107.jsonDecode(a1) -- Line: 1266; upvalues: u107 (val); types: a1: table
    local v1 = u107.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u107.descriptor = {
    name = "GetTemplatesResponse_LocalizedLiteralsEntry",
    fullName = "roblox.apppageplatform.templates.v1beta1.LocalizedLiteralsEntry",
}
u19.GetTemplatesResponse_LocalizedLiteralsEntry = u107

typeRegistry.default:register(u19.GetTemplatesResponse_LocalizedLiteralsEntry)

return {
    DisplayLocationTemplateMapping = u19.DisplayLocationTemplateMapping,
    GetTemplatesRequest = u19.GetTemplatesRequest,
    GetTemplatesResponse = u19.GetTemplatesResponse,
}