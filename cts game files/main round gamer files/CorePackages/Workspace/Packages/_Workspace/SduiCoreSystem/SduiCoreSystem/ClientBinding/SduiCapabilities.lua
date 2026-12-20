-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.SduiCapabilities
-- Decompile time: 25.45 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local SduiCapabilityFlags = require(SduiCoreSystem.ClientBinding.SduiCapabilityFlags)
local resolveRuntimeFlagValues = require(SduiCoreSystem.ClientBinding.resolveRuntimeFlagValues)
local FFlagSduiDefineUnreadRuntimeFlags = (require(Parent.SharedFlags)).FFlagSduiDefineUnreadRuntimeFlags
local u18 = {}

function u18.isEnabled(a1) -- Line: 19; upvalues: SduiCapabilityFlags (val); types: a1: string
    return SduiCapabilityFlags[a1] == true
end

function u18.getEnabledCapabilities() -- Line: 23; upvalues: SduiCapabilityFlags (val)
    local v1 = {}

    for i, j in SduiCapabilityFlags do
        if j then
            table.insert(v1, i)
        end
    end

    return v1
end

local function resolveNamesToNumbers(a1) -- Line: 33; upvalues: Parent (val); types: a1: table
    local v1

    if #a1 == 0 then
        return {}
    end

    local Capability = require(Parent.ServiceContractsProto).apppageplatform.shared.capability.Capability
    local v2 = {}

    for i, j in a1 do
        v1 = Capability.fromName(j)

        if v1 ~= nil then
            table.insert(v2, (Capability.toNumber(v1)))
        else
            warn((("SduiCapabilities: unknown capability name %*"):format(j)))
        end
    end

    return v2
end

function u18.createQueryValue(a1) -- Line: 53; upvalues: resolveNamesToNumbers (val); types: a1: table
    local v1 = resolveNamesToNumbers(a1)

    if #v1 == 0 then
        return nil
    end

    table.sort(v1)

    local v2 = table.create(#v1)

    for i, j in v1 do
        table.insert(v2, (tostring(j)))
    end

    return table.concat(v2, ",")
end

function u18.addToQueryParams(a1, a2) -- Line: 73; upvalues: u18 (val); types: a1: table, a2: table
    local v1 = {}

    for i, j in a2 do
        if u18.isEnabled(j) then
            table.insert(v1, j)
        end
    end

    local v2 = u18.createQueryValue(v1)

    if v2 ~= nil then
        a1.enabledCapabilities = v2
    end
end

function u18.getEnabledCapabilityNumbers(a1)
    -- Line: 89
    -- upvalues: u18 (val), resolveNamesToNumbers (val)
    -- types: a1: table
    local v1 = {}

    for i, j in a1 do
        if u18.isEnabled(j) then
            table.insert(v1, j)
        end
    end

    local v2 = resolveNamesToNumbers(v1)
    table.sort(v2)

    return v2
end

function u18.getEnabledCapabilityNumbersWithoutExtendedMarker() -- Line: 103; upvalues: u18 (val)
    local v1 = {}

    for i, j in u18.getEnabledCapabilities() do
        if j ~= "CAPABILITY_SUPPORTS_EXTENDED_CLIENT_CAPABILITIES" then
            table.insert(v1, j)
        end
    end

    return u18.getEnabledCapabilityNumbers(v1)
end

function u18.addAllToQueryParams(a1) -- Line: 113; upvalues: u18 (val); types: a1: table
    local v1 = u18.createQueryValue(u18.getEnabledCapabilities())

    if v1 ~= nil then
        a1.enabledCapabilities = v1
    end
end

local function resolveRuntimeSupportNumbers(a1, a2, a3)
    -- Line: 126
    -- upvalues: SduiCoreSystem (val)
    -- types: a1: table, a3: string
    local v1, v2
    local ProtoVariableMapper = require(SduiCoreSystem.ClientBinding.ProtoVariableMapper)
    local v3 = {}

    for i, j in a1 do
        v1 = ProtoVariableMapper.mapLuaEnumFormatToProto(j, a3, a2)

        if v1 ~= nil then
            v2 = a2.toNumber(v1)

            if v2 ~= 0 then
                table.insert(v3, v2)
            end
        end
    end

    table.sort(v3)

    return v3
end

local u28 = false

local function readRuntimeFlag(a1) -- Line: 144; types: a1: string
    local success, err = pcall(game.GetFastFlag, game, a1)

    if success and type(err) == "boolean" then
        return true, err
    end

    return pcall(game.DefineFastFlag, game, a1, false)
end

local function getRuntimeFlagValues()
    -- Line: 152
    -- upvalues: resolveRuntimeFlagValues (val), FFlagSduiDefineUnreadRuntimeFlags (val), readRuntimeFlag (val)
    -- upvalues: u28 (ref)
    local v1, v2, v3 = resolveRuntimeFlagValues(
        if not FFlagSduiDefineUnreadRuntimeFlags then
            function(a1) -- Line: 155; types: a1: string
                return pcall(game.GetFastFlag, game, a1)
            end
        else
            readRuntimeFlag
    )

    if not u28 and 0 < v2 + v3 then
        u28 = true
        warn((("SduiCapabilities: ignored %* invalid runtime flag names and %* unreadable flags"):format(v2, v3)))
    end

    return v1
end

local function getRuntimeSupportFields()
    -- Line: 168
    -- upvalues: Parent (val), resolveRuntimeSupportNumbers (val), SduiCoreSystem (val), getRuntimeFlagValues (val)
    local shared = require(Parent.ServiceContractsProto).apppageplatform.shared
    return {
        registered_ui_component_types = resolveRuntimeSupportNumbers(require(SduiCoreSystem.getSduiComponentRegistry)().getRegisteredComponentTypes(), shared.ui_component_type.UiComponentType, "UI_COMPONENT_TYPE_"),
        registered_action_types = resolveRuntimeSupportNumbers(require(SduiCoreSystem.getSduiActionHandlerRegistry)().getRegisteredActionTypes(), shared.actions.ActionType, "ACTION_TYPE_"),
        runtime_flag_values = getRuntimeFlagValues(),
    }
end

function u18.buildClientCapabilities() -- Line: 185; upvalues: Parent (val), u18 (val), getRuntimeSupportFields (val)
    local ServiceContractsProto = require(Parent.ServiceContractsProto)
    local ClientCapabilities = ServiceContractsProto.apppageplatform.shared.client_capabilities.ClientCapabilities
    local Platform = ServiceContractsProto.apppageplatform.shared.client_capabilities.Platform
    local v1 = {
        enabled_capabilities = u18.getEnabledCapabilityNumbers(u18.getEnabledCapabilities()),
        platform = Platform.toNumber("PLATFORM_APP"),
    }

    for i, j in getRuntimeSupportFields() do
        v1[i] = j
    end

    return ClientCapabilities.new(v1)
end

return u18