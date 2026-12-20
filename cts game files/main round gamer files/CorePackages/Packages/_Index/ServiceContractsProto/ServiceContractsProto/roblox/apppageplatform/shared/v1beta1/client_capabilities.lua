-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.client_capabilities
-- Decompile time: 15.22 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local actions = require(script.Parent.actions)
local capability = require(script.Parent.capability)
local ui_component_type = require(script.Parent.ui_component_type)
local u35 = {}
u35.__index = u35

function u35.new(a1) -- Line: 89; upvalues: u19 (val), u35 (val); types: a1: table?
    local v1 = {
        enabled_capabilities = if a1 == nil then
            {}
        else
            if a1.enabled_capabilities ~= nil then a1.enabled_capabilities else {},
    }
    v1.proto_version = if a1 == nil then
        ""
    else
        if a1.proto_version ~= nil then a1.proto_version else ""
    local platform = if a1 == nil then
        assert(u19.Platform.fromNumber(0), "Enum has no 0 default")
    else
        if a1.platform ~= nil then
            a1.platform
        else
            assert(u19.Platform.fromNumber(0), "Enum has no 0 default")
    v1.platform = platform
    v1.registered_ui_component_types = if a1 == nil then
        {}
    else
        if a1.registered_ui_component_types ~= nil then a1.registered_ui_component_types else {}
    v1.registered_action_types = if a1 == nil then
        {}
    else
        if a1.registered_action_types ~= nil then a1.registered_action_types else {}
    v1.runtime_flag_values = if a1 == nil then
        {}
    else
        if a1.runtime_flag_values ~= nil then a1.runtime_flag_values else {}

    return (setmetatable(v1, u35))
end

function u35.encode(a1)
    -- Line: 110
    -- upvalues: proto (val), capability (val), u19 (val), ui_component_type (val), actions (val)
    local v1, v2, v3, v4
    local v5 = buffer.create(0)
    local v6 = 0

    if a1.enabled_capabilities ~= nil and #a1.enabled_capabilities > 0 then
        for i, j in a1.enabled_capabilities do
            v3, v4 = proto.writeTag(v5, v6, 1, proto.wireTypes.varint)
            v3, v4 = proto.writeVarInt(v3, v4, capability.Capability.toNumber(j))
            v5 = v3
            v6 = v4
        end
    end

    if a1.proto_version ~= nil and a1.proto_version ~= "" then
        v1, v2 = proto.writeTag(v5, v6, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.proto_version)
        v5 = v1
        v6 = v2
    end

    if a1.platform ~= nil then
        if a1.platform == nil then
            if a1.platform ~= u19.Platform.fromNumber(0) then
                v1, v2 = proto.writeTag(v5, v6, 3, proto.wireTypes.varint)
                v1, v2 = proto.writeVarInt(v1, v2, u19.Platform.toNumber(a1.platform))
                v5 = v1
                v6 = v2
            end
        elseif a1.platform ~= 0 or a1.platform ~= u19.Platform.fromNumber(0) then
            v1, v2 = proto.writeTag(v5, v6, 3, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.Platform.toNumber(a1.platform))
            v5 = v1
            v6 = v2
        end
    end

    if a1.registered_ui_component_types ~= nil and #a1.registered_ui_component_types > 0 then
        for k, n in a1.registered_ui_component_types do
            v3, v4 = proto.writeTag(v5, v6, 4, proto.wireTypes.varint)
            v3, v4 = proto.writeVarInt(v3, v4, ui_component_type.UiComponentType.toNumber(n))
            v5 = v3
            v6 = v4
        end
    end

    if a1.registered_action_types ~= nil and #a1.registered_action_types > 0 then
        for m, i5 in a1.registered_action_types do
            v3, v4 = proto.writeTag(v5, v6, 5, proto.wireTypes.varint)
            v3, v4 = proto.writeVarInt(v3, v4, actions.ActionType.toNumber(i5))
            v5 = v3
            v6 = v4
        end
    end

    if a1.runtime_flag_values ~= nil and next(a1.runtime_flag_values) ~= nil then
        local v7, v8
        v2 = nil
        local v9 = nil

        for i6, i7 in a1.runtime_flag_values, v2, v9 do
            v7, v8 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v7, v8 = proto.writeString(v7, v8, i6)
            v7, v8 = proto.writeTag(v7, v8, 2, proto.wireTypes.varint)
            v7, v8 = proto.writeVarInt(v7, v8, if not i7 then 0 else 1)
            v3 = v7
            v4 = v8
            v7, v8 = proto.writeTag(v5, v6, 7, proto.wireTypes.lengthDelimited)
            v7, v8 = proto.writeBuffer(v7, v8, v3, v4)
            v5 = v7
            v6 = v8
        end
    end

    v1 = buffer.create(v6)
    buffer.copy(v1, 0, v5, 0, v6)

    return v1
end

function u35.decode(a1)
    -- Line: 178
    -- upvalues: u35 (val), proto (val), capability (val), u19 (val), ui_component_type (val), actions (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u35.new()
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
                v6.proto_version = buffer.tostring(v4)
            elseif v1 ~= 7 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v4 = u19.ClientCapabilities_RuntimeFlagValuesEntry.decode(v4)
                v6.runtime_flag_values[v4.key or ""] = v4.value or false
            end
        elseif v1 == 1 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5

            table.insert(v6.enabled_capabilities, (capability.Capability.fromNumber(v3)) or v3)
        elseif v1 == 3 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.platform = u19.Platform.fromNumber(v3) or v3
        elseif v1 == 4 then
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5

            table.insert(v6.registered_ui_component_types, (ui_component_type.UiComponentType.fromNumber(v3)) or v3)
        elseif v1 ~= 5 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5

            table.insert(v6.registered_action_types, (actions.ActionType.fromNumber(v3)) or v3)
        end
    end

    return v6
end

function u35.jsonEncode(a1)
    -- Line: 266
    -- upvalues: capability (val), u19 (val), ui_component_type (val), actions (val)
    local v1, v2, v3
    local v4 = {}

    if a1.enabled_capabilities ~= nil then
        v1 = #a1.enabled_capabilities

        if v1 > 0 then
            v1 = {}
            v2 = nil
            v3 = nil

            for i, j in a1.enabled_capabilities, v2, v3 do
                table.insert(v1, if typeof(j) ~= "number" then capability.Capability.toNumber(j) else j)
            end

            v4.enabledCapabilities = v1
        end
    end

    if a1.proto_version ~= nil and a1.proto_version ~= "" then
        v4.protoVersion = a1.proto_version
    end

    if a1.platform ~= nil then
        local platform_2

        if a1.platform == nil then
            if a1.platform ~= u19.Platform.fromNumber(0) then
                platform_2 = if typeof(a1.platform) ~= "number" then
                    u19.Platform.toNumber(a1.platform)
                else
                    a1.platform
                v4.platform = platform_2
            end
        elseif a1.platform ~= 0 or a1.platform ~= u19.Platform.fromNumber(0) then
            platform_2 = if typeof(a1.platform) ~= "number" then
                u19.Platform.toNumber(a1.platform)
            else
                a1.platform
            v4.platform = platform_2
        end
    end

    if a1.registered_ui_component_types ~= nil then
        v1 = #a1.registered_ui_component_types

        if v1 > 0 then
            v1 = {}
            v2 = nil
            v3 = nil

            for k, n in a1.registered_ui_component_types, v2, v3 do
                table.insert(v1, if typeof(n) ~= "number" then ui_component_type.UiComponentType.toNumber(n) else n)
            end

            v4.registeredUiComponentTypes = v1
        end
    end

    if a1.registered_action_types ~= nil then
        v1 = #a1.registered_action_types

        if v1 > 0 then
            v1 = {}
            v2 = nil
            v3 = nil

            for m, i5 in a1.registered_action_types, v2, v3 do
                table.insert(v1, if typeof(i5) ~= "number" then actions.ActionType.toNumber(i5) else i5)
            end

            v4.registeredActionTypes = v1
        end
    end

    if a1.runtime_flag_values ~= nil and next(a1.runtime_flag_values) ~= nil then
        v1 = {}

        for i6, i7 in a1.runtime_flag_values do
            v1[i6] = i7
        end

        v4.runtimeFlagValues = v1
    end

    return v4
end

function u35.jsonDecode(a1)
    -- Line: 334
    -- upvalues: u35 (val), capability (val), u19 (val), ui_component_type (val), actions (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = u35.new()

    if a1.enabled_capabilities ~= nil then
        v1 = {}
        v2 = nil
        v3 = nil

        for i, j in a1.enabled_capabilities, v2, v3 do
            table.insert(v1, if typeof(j) ~= "number" then capability.Capability.fromName(j) or j else capability.Capability.fromNumber(j) or j)
        end

        v4.enabled_capabilities = v1
    end

    if a1.enabledCapabilities ~= nil then
        v1 = {}
        v2 = nil
        v3 = nil

        for k, n in a1.enabledCapabilities, v2, v3 do
            table.insert(v1, if typeof(n) ~= "number" then capability.Capability.fromName(n) or n else capability.Capability.fromNumber(n) or n)
        end

        v4.enabled_capabilities = v1
    end

    if a1.proto_version ~= nil then
        v4.proto_version = a1.proto_version
    end

    if a1.protoVersion ~= nil then
        v4.proto_version = a1.protoVersion
    end

    if a1.platform ~= nil then
        local platform_2 = if typeof(a1.platform) ~= "number" then
            u19.Platform.fromName(a1.platform) or a1.platform
        else
            u19.Platform.fromNumber(a1.platform) or a1.platform
        v4.platform = platform_2
    end

    if a1.registered_ui_component_types ~= nil then
        v1 = {}
        v2 = nil
        v3 = nil

        for m, i5 in a1.registered_ui_component_types, v2, v3 do
            table.insert(v1, if typeof(i5) ~= "number" then ui_component_type.UiComponentType.fromName(i5) or i5 else ui_component_type.UiComponentType.fromNumber(i5) or i5)
        end

        v4.registered_ui_component_types = v1
    end

    if a1.registeredUiComponentTypes ~= nil then
        v1 = {}
        v2 = nil
        v3 = nil

        for i6, i7 in a1.registeredUiComponentTypes, v2, v3 do
            table.insert(v1, if typeof(i7) ~= "number" then ui_component_type.UiComponentType.fromName(i7) or i7 else ui_component_type.UiComponentType.fromNumber(i7) or i7)
        end

        v4.registered_ui_component_types = v1
    end

    if a1.registered_action_types ~= nil then
        v1 = {}
        v2 = nil
        v3 = nil

        for i8, i9 in a1.registered_action_types, v2, v3 do
            table.insert(v1, if typeof(i9) ~= "number" then actions.ActionType.fromName(i9) or i9 else actions.ActionType.fromNumber(i9) or i9)
        end

        v4.registered_action_types = v1
    end

    if a1.registeredActionTypes ~= nil then
        v1 = {}
        v2 = nil
        v3 = nil

        for i10, i11 in a1.registeredActionTypes, v2, v3 do
            table.insert(v1, if typeof(i11) ~= "number" then actions.ActionType.fromName(i11) or i11 else actions.ActionType.fromNumber(i11) or i11)
        end

        v4.registered_action_types = v1
    end

    if a1.runtime_flag_values ~= nil then
        v1 = {}

        for i12, i13 in a1.runtime_flag_values do
            v1[i12] = i13
        end

        v4.runtime_flag_values = v1
    end

    if a1.runtimeFlagValues ~= nil then
        v1 = {}

        for i14, i15 in a1.runtimeFlagValues do
            v1[i14] = i15
        end

        v4.runtime_flag_values = v1
    end

    return v4
end

u35.descriptor = {name = "ClientCapabilities", fullName = "roblox.apppageplatform.shared.v1beta1.ClientCapabilities"}
u19.ClientCapabilities = u35

typeRegistry.default:register(u19.ClientCapabilities)

local u47 = {}
u47.__index = u47

function u47.new(a1) -- Line: 480; upvalues: u47 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then false else if a1.value ~= nil then a1.value else false

    return (setmetatable(v1, u47))
end

function u47.encode(a1) -- Line: 489; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.key ~= nil and a1.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.key)
        v3 = v1
        v4 = v2
    end

    if a1.value then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.value then 0 else 1)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u47.decode(a1) -- Line: 510; upvalues: u47 (val), proto (val); types: a1: buffer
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
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.value = v4
        end
    end

    return v6
end

function u47.jsonEncode(a1) -- Line: 560
    local v1 = {}

    if a1.key ~= nil and a1.key ~= "" then
        v1.key = a1.key
    end

    if a1.value then
        v1.value = a1.value
    end

    return v1
end

function u47.jsonDecode(a1) -- Line: 576; upvalues: u47 (val); types: a1: table
    local v1 = u47.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u47.descriptor = {
    name = "ClientCapabilities_RuntimeFlagValuesEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.RuntimeFlagValuesEntry",
}
u19.ClientCapabilities_RuntimeFlagValuesEntry = u47

typeRegistry.default:register(u19.ClientCapabilities_RuntimeFlagValuesEntry)

u19.Platform = {
    fromNumber = function(a1) -- Line: 603; types: a1: number
        if a1 == 0 then
            return "PLATFORM_INVALID"
        end

        if a1 == 1 then
            return "PLATFORM_WEB"
        end

        if a1 == 2 then
            return "PLATFORM_APP"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 615
        if a1 == "PLATFORM_INVALID" then
            return 0
        end

        if a1 == "PLATFORM_WEB" then
            return 1
        end

        if a1 == "PLATFORM_APP" then
            return 2
        end

        return a1
    end,
    fromName = function(a1) -- Line: 627; types: a1: string
        if a1 == "PLATFORM_INVALID" then
            return "PLATFORM_INVALID"
        end

        if a1 == "PLATFORM_WEB" then
            return "PLATFORM_WEB"
        end

        if a1 == "PLATFORM_APP" then
            return "PLATFORM_APP"
        end

        return nil
    end,
}

return {ClientCapabilities = u19.ClientCapabilities, Platform = u19.Platform}