-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.component_shared
-- Decompile time: 17.97 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local hydration_data_spec = require(script.Parent.hydration_data_spec)
local ui_component_type = require(script.Parent.ui_component_type)
local analytics_data = require(script.Parent.analytics_data)
local prop_types = require(script.Parent.prop_types)
local u40 = {}
u40.__index = u40

function u40.new(a1) -- Line: 106; upvalues: u40 (val); types: a1: table?
    local v1 = {
        hidden = if a1 == nil then nil else if a1.hidden ~= nil then a1.hidden else nil,
    }
    v1.label = if a1 == nil then nil else if a1.label ~= nil then a1.label else nil

    return (setmetatable(v1, u40))
end

function u40:encode() -- Line: 113; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.hidden ~= nil then
        v1 = self.hidden:encode()
        v2, v3 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.label ~= nil then
        v1 = self.label:encode()
        v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u40.decode(a1) -- Line: 134; upvalues: u40 (val), proto (val), prop_types (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u40.new()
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
            v6.hidden = prop_types.BoolProp.decode(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.label = prop_types.StringProp.decode(v4)
        end
    end

    return v6
end

function u40:jsonEncode() -- Line: 182
    local v1 = {}

    if self.hidden ~= nil then
        v1.hidden = self.hidden:jsonEncode()
    end

    if self.label ~= nil then
        v1.label = self.label:jsonEncode()
    end

    return v1
end

function u40.jsonDecode(a1) -- Line: 196; upvalues: u40 (val), prop_types (val); types: a1: table
    local v1 = u40.new()

    if a1.hidden ~= nil then
        v1.hidden = prop_types.BoolProp.jsonDecode(a1.hidden)
    end

    if a1.label ~= nil then
        v1.label = prop_types.StringProp.jsonDecode(a1.label)
    end

    return v1
end

u40.descriptor = {name = "AccessibilityProps", fullName = "roblox.apppageplatform.shared.v1beta1.AccessibilityProps"}
u19.AccessibilityProps = u40

typeRegistry.default:register(u19.AccessibilityProps)

local u52 = {}
u52.__index = u52

function u52.new(a1) -- Line: 224; upvalues: ui_component_type (val), u52 (val); types: a1: table?
    local v1 = {}
    local component_type = if a1 == nil then
        assert(ui_component_type.UiComponentType.fromNumber(0), "Enum has no 0 default")
    else
        if a1.component_type ~= nil then
            a1.component_type
        else
            assert(ui_component_type.UiComponentType.fromNumber(0), "Enum has no 0 default")
    v1.component_type = component_type
    v1.data = if a1 == nil then {} else if a1.data ~= nil then a1.data else {}
    v1.analytics_data = if a1 == nil then
        {}
    else
        if a1.analytics_data ~= nil then a1.analytics_data else {}
    v1.is_component_filtered = if a1 == nil then
        nil
    else
        if a1.is_component_filtered ~= nil then a1.is_component_filtered else nil
    v1.accessibility = if a1 == nil then
        nil
    else
        if a1.accessibility ~= nil then a1.accessibility else nil

    return (setmetatable(v1, u52))
end

function u52:encode() -- Line: 241; upvalues: ui_component_type (val), proto (val)
    local v1, v2, v3, v4, v5, v6
    local v7 = buffer.create(0)
    local v8 = 0

    if self.component_type ~= nil then
        if self.component_type == nil then
            if self.component_type ~= ui_component_type.UiComponentType.fromNumber(0) then
                v2, v3 = proto.writeTag(v7, v8, 1, proto.wireTypes.varint)
                v2, v3 = proto.writeVarInt(v2, v3, ui_component_type.UiComponentType.toNumber(self.component_type))
                v7 = v2
                v8 = v3
            end
        elseif self.component_type ~= 0
            or self.component_type ~= ui_component_type.UiComponentType.fromNumber(0) then
            v2, v3 = proto.writeTag(v7, v8, 1, proto.wireTypes.varint)
            v2, v3 = proto.writeVarInt(v2, v3, ui_component_type.UiComponentType.toNumber(self.component_type))
            v7 = v2
            v8 = v3
        end
    end

    if self.data ~= nil and #self.data > 0 then
        for i, j in self.data do
            v5 = j:encode()
            v6, v1 = proto.writeTag(v7, v8, 2, proto.wireTypes.lengthDelimited)
            v6, v1 = proto.writeBuffer(v6, v1, v5, buffer.len(v5))
            v7 = v6
            v8 = v1
        end
    end

    if self.analytics_data ~= nil and next(self.analytics_data) ~= nil then
        local v9, v10

        for k, n in self.analytics_data do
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

    if self.is_component_filtered ~= nil then
        v2 = self.is_component_filtered:encode()
        v3, v4 = proto.writeTag(v7, v8, 4, proto.wireTypes.lengthDelimited)
        v3, v4 = proto.writeBuffer(v3, v4, v2, buffer.len(v2))
        v7 = v3
        v8 = v4
    end

    if self.accessibility ~= nil then
        v2 = self.accessibility:encode()
        v3, v4 = proto.writeTag(v7, v8, 5, proto.wireTypes.lengthDelimited)
        v3, v4 = proto.writeBuffer(v3, v4, v2, buffer.len(v2))
        v7 = v3
        v8 = v4
    end

    v2 = buffer.create(v8)
    buffer.copy(v2, 0, v7, 0, v8)

    return v2
end

function u52.decode(a1)
    -- Line: 302
    -- upvalues: u52 (val), proto (val), ui_component_type (val), hydration_data_spec (val), u19 (val)
    -- upvalues: analytics_data (val), prop_types (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u52.new()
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

                table.insert(v6.data, (hydration_data_spec.HydrationDataSpec.decode(v4)))
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v4 = u19.ComponentShared_AnalyticsDataEntry.decode(v4)
                v5 = analytics_data.AnalyticsDataField.new()
                v6.analytics_data[v4.key or ""] = v4.value or v5
            elseif v1 == 4 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.is_component_filtered = prop_types.BoolProp.decode(v4)
            elseif v1 ~= 5 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.accessibility = u19.AccessibilityProps.decode(v4)
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.component_type = ui_component_type.UiComponentType.fromNumber(v3) or v3
        end
    end

    return v6
end

function u52:jsonEncode() -- Line: 379; upvalues: ui_component_type (val)
    local v1
    local v2 = {}

    if self.component_type ~= nil then
        local component_type_2

        if self.component_type == nil then
            if self.component_type ~= ui_component_type.UiComponentType.fromNumber(0) then
                component_type_2 = if typeof(self.component_type) ~= "number" then
                    ui_component_type.UiComponentType.toNumber(self.component_type)
                else
                    self.component_type
                v2.componentType = component_type_2
            end
        elseif self.component_type ~= 0
            or self.component_type ~= ui_component_type.UiComponentType.fromNumber(0) then
            component_type_2 = if typeof(self.component_type) ~= "number" then
                ui_component_type.UiComponentType.toNumber(self.component_type)
            else
                self.component_type
            v2.componentType = component_type_2
        end
    end

    if self.data ~= nil then
        v1 = #self.data

        if v1 > 0 then
            v1 = {}

            for i, j in self.data do
                table.insert(v1, (j:jsonEncode()))
            end

            v2.data = v1
        end
    end

    if self.analytics_data ~= nil and next(self.analytics_data) ~= nil then
        v1 = {}

        for k, n in self.analytics_data do
            v1[k] = (n:jsonEncode())
        end

        v2.analyticsData = v1
    end

    if self.is_component_filtered ~= nil then
        v2.isComponentFiltered = self.is_component_filtered:jsonEncode()
    end

    if self.accessibility ~= nil then
        v2.accessibility = self.accessibility:jsonEncode()
    end

    return v2
end

function u52.jsonDecode(a1)
    -- Line: 424
    -- upvalues: u52 (val), ui_component_type (val), hydration_data_spec (val), analytics_data (val), prop_types (val)
    -- upvalues: u19 (val)
    -- types: a1: table
    local v1
    local v2 = u52.new()

    if a1.component_type ~= nil then
        local component_type_2 = if typeof(a1.component_type) ~= "number" then
            ui_component_type.UiComponentType.fromName(a1.component_type)
                or a1.component_type
        else
            ui_component_type.UiComponentType.fromNumber(a1.component_type)
                or a1.component_type
        v2.component_type = component_type_2
    end

    if a1.componentType ~= nil then
        local componentType_2 = if typeof(a1.componentType) ~= "number" then
            ui_component_type.UiComponentType.fromName(a1.componentType)
                or a1.componentType
        else
            ui_component_type.UiComponentType.fromNumber(a1.componentType)
                or a1.componentType
        v2.component_type = componentType_2
    end

    if a1.data ~= nil then
        v1 = {}

        for i, j in a1.data do
            table.insert(v1, (hydration_data_spec.HydrationDataSpec.jsonDecode(j)))
        end

        v2.data = v1
    end

    if a1.analytics_data ~= nil then
        v1 = {}

        for k, n in a1.analytics_data do
            v1[k] = (analytics_data.AnalyticsDataField.jsonDecode(n))
        end

        v2.analytics_data = v1
    end

    if a1.analyticsData ~= nil then
        v1 = {}

        for m, i5 in a1.analyticsData do
            v1[m] = (analytics_data.AnalyticsDataField.jsonDecode(i5))
        end

        v2.analytics_data = v1
    end

    if a1.is_component_filtered ~= nil then
        v2.is_component_filtered = prop_types.BoolProp.jsonDecode(a1.is_component_filtered)
    end

    if a1.isComponentFiltered ~= nil then
        v2.is_component_filtered = prop_types.BoolProp.jsonDecode(a1.isComponentFiltered)
    end

    if a1.accessibility ~= nil then
        v2.accessibility = u19.AccessibilityProps.jsonDecode(a1.accessibility)
    end

    return v2
end

u52.descriptor = {name = "ComponentShared", fullName = "roblox.apppageplatform.shared.v1beta1.ComponentShared"}
u19.ComponentShared = u52

typeRegistry.default:register(u19.ComponentShared)

local u64 = {}
u64.__index = u64

function u64.new(a1) -- Line: 510; upvalues: u64 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u64))
end

function u64:encode() -- Line: 519; upvalues: proto (val)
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

function u64.decode(a1) -- Line: 539; upvalues: u64 (val), proto (val), analytics_data (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u64.new()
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
            v6.value = analytics_data.AnalyticsDataField.decode(v4)
        end
    end

    return v6
end

function u64:jsonEncode() -- Line: 587
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u64.jsonDecode(a1) -- Line: 601; upvalues: u64 (val), analytics_data (val); types: a1: table
    local v1 = u64.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = analytics_data.AnalyticsDataField.jsonDecode(a1.value)
    end

    return v1
end

u64.descriptor = {
    name = "ComponentShared_AnalyticsDataEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.AnalyticsDataEntry",
}
u19.ComponentShared_AnalyticsDataEntry = u64

typeRegistry.default:register(u19.ComponentShared_AnalyticsDataEntry)

return {AccessibilityProps = u19.AccessibilityProps, ComponentShared = u19.ComponentShared}