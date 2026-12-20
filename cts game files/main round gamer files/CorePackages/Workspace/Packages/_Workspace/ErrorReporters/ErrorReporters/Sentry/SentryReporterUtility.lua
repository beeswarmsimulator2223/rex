-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ErrorReporters.ErrorReporters.Sentry.SentryReporterUtility
-- Decompile time: 14.52 ms

require(script.Parent.ErrorReport)

local Parent = script:FindFirstAncestor("ErrorReporters").Parent
local u11 = {}
local u17 = game:DefineFastFlag("SentryIncludeRolloutFlagsContext", false)
local u23 = game:DefineFastFlag("SentryIncludeIxpEnrolledExperimentsContext", false)

local function isJsonCompatible(a1) -- Line: 128
    local v1 = typeof(a1)

    if a1 ~= nil and v1 ~= "string" and v1 ~= "boolean" then
        if v1 ~= "number" then
            return false
        end

        local v2 = false

        if a1 == a1 then
            v2 = false

            if a1 ~= (1 / 0) then
                v2 = a1 ~= (-1 / 0)
            end
        end

        return v2
    end

    return true
end

function u11.safeGet(a1, a2) -- Line: 162; types: a1: table, a2: string
    local v1
    local success, err = pcall(function() -- Line: 163; upvalues: a1 (val), a2 (val)
        return a1[a2]
    end)

    if not success then
        return "unparsable"
    end

    local v2 = typeof(err)

    if err == nil or v2 == "string" or v2 == "boolean" then
        v1 = true
    elseif v2 ~= "number" then
        v1 = false
    else
        v1 = false

        if err == err then
            v1 = false

            if err ~= (1 / 0) then
                v1 = err ~= (-1 / 0)
            end
        end
    end

    if not v1 then
        return "json_incompatible"
    end

    return err
end

local function toUnsignedInt(a1) -- Line: 194
    if a1 == nil then
        return nil
    end

    local v1 = tonumber(a1)

    if v1 == nil then
        return nil
    end

    if v1 < 0 then
        return 0
    end

    return (math.floor(v1))
end

local function convertErrorStackToSentryFrame(a1) -- Line: 254
    local v1 = {lineno = tonumber(a1.line) or 0}

    if a1.funcName then
        v1["function"] = a1.funcName
    end

    if a1.sourceCode then
        v1.filename = a1.sourceCode
        v1.abs_path = a1.sourceCode
    end

    if a1.column then
        v1.colno = tonumber(a1.column)
    end

    if a1.library then
        v1.module = a1.library
    end

    if a1.address then
        v1.instruction_addr = a1.address
    end

    if a1.guessed_frame == false then
        v1.in_app = true
    end

    return v1
end

function u11.parseThreadsToSentry(a1) -- Line: 356; upvalues: convertErrorStackToSentryFrame (val)
    local v1, v2, v3

    if not a1 then
        return nil
    end

    local v4 = {}
    local v5 = 1

    for k, v in pairs(a1) do
        v2 = {id = v5, name = v.name or k}

        if k == "main" or v.name == "main" then
            v2.main = true
        end

        if v.fault == true then
            v2.crashed = true
        end

        if v.stack then
            v3 = #v.stack

            if v3 > 0 then
                v3 = {}

                for i, i2 in ipairs(v.stack) do
                    table.insert(v3, (convertErrorStackToSentryFrame(i2)))
                end

                v1 = {}

                for j = #v3, 1, -1 do
                    table.insert(v1, v3[j])
                end

                v2.stacktrace = {frames = v1}
            end
        end

        table.insert(v4, v2)

        v5 = v5 + 1
    end

    if #v4 == 0 then
        return nil
    end

    return {values = v4}
end

local function parseAppContext(a1) -- Line: 441; upvalues: u11 (val), u17 (val), u23 (val)
    local v1
    local v2 = {}
    local attributes = a1.attributes
    local v3 = u11.safeGet(attributes, "appVersion")

    if v3 ~= nil then
        v2.app_version = v3
    end

    local v4 = u11.safeGet(attributes, "AppInstallationId")

    if v4 ~= nil then
        v2.device_app_hash = v4
    end

    local v5 = u11.safeGet(attributes, "CoreScriptVersion")

    if v5 ~= nil then
        v2.core_script_version = v5
    end

    local v6 = u11.safeGet(attributes, "RobloxChannel")

    if v6 ~= nil then
        v2.roblox_channel = v6
    end

    local v7 = u11.safeGet(attributes, "AppRunningTime")

    if v7 ~= nil then
        v2.app_running_time = v7
    end

    local v8 = u11.safeGet(attributes, "UserAgent")

    if v8 ~= nil then
        v2.user_agent = v8
    end

    local v9 = u11.safeGet(attributes, "BaseUrl")

    if v9 ~= nil then
        v2.base_url = v9
    end

    local v10 = u11.safeGet(attributes, "WindowsLaunchType")

    if v10 ~= nil then
        v2.windows_launch_type = v10
    end

    local v11 = u11.safeGet(attributes, "CountryCode")

    if v11 ~= nil then
        v2.country_code = v11
    end

    if u17 then
        v1 = u11.safeGet(attributes, "RolloutFlagsInControl")

        if v1 ~= nil then
            v2.rollout_flags_in_control = v1
        end

        local v12 = u11.safeGet(attributes, "RolloutFlagsInVariant")

        if v12 ~= nil then
            v2.rollout_flags_in_variant = v12
        end
    end

    if u23 then
        v1 = u11.safeGet(attributes, "IxpEnrolledExperiments")

        if v1 ~= nil then
            v2.ixp_enrolled_experiments = v1
        end
    end

    return v2
end

local function parseNetworkContext(a1) -- Line: 534; upvalues: u11 (val)
    local v1 = {}
    local v2 = u11.safeGet(a1.attributes, "networkType")

    if v2 ~= nil then
        v1.network_type = v2
    end

    return v1
end

local function parseOSContext(a1) -- Line: 569; upvalues: u11 (val)
    local v1 = {}
    local attributes = a1.attributes
    local v2 = u11.safeGet(attributes, "baseOs")

    if v2 ~= nil then
        v1.name = v2
    end

    local v3 = u11.safeGet(attributes, "systemVersion")

    if v3 ~= nil then
        v1.version = v3
    end

    return v1
end

local function parseDeviceContext(a1) -- Line: 638; upvalues: u11 (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = {}
    local attributes = a1.attributes
    local v11 = u11.safeGet(attributes, "deviceName")

    if v11 ~= nil then
        v10.name = v11
    end

    local v12 = u11.safeGet(attributes, "batteryLevel")

    if v12 ~= nil then
        v6 = tonumber(v12)

        if v6 ~= nil then
            v10.battery_level = v6
        end
    end

    v6 = u11.safeGet(attributes, "manufacturer")

    if v6 ~= nil then
        v10.manufacturer = v6
    end

    local v13 = u11.safeGet(attributes, "maxMemory")

    if v13 ~= nil then
        if v13 ~= nil then
            v8 = tonumber(v13)
            v7 = if v8 ~= nil then if not (v8 < 0) then math.floor(v8) else 0 else nil
        else
            v7 = nil
        end

        if v7 ~= nil then
            v10.memory_size = v7
        end
    end

    v7 = u11.safeGet(attributes, "availRAM")

    if v7 ~= nil then
        if v7 ~= nil then
            v9 = tonumber(v7)
            v8 = if v9 ~= nil then if not (v9 < 0) then math.floor(v9) else 0 else nil
        else
            v8 = nil
        end

        if v8 ~= nil then
            v10.free_memory = v8
        end
    end

    v8 = u11.safeGet(attributes, "maxResolution")

    if v8 ~= nil then
        v10.screen_resolution = v8
    end

    v9 = u11.safeGet(attributes, "thermalStatus")

    if v9 ~= nil then
        v10.thermal_status = v9
    end

    local v14 = u11.safeGet(attributes, "cpuLogicalCount")

    if v14 ~= nil then
        if v14 ~= nil then
            v2 = tonumber(v14)
            v1 = if v2 ~= nil then if not (v2 < 0) then math.floor(v2) else 0 else nil
        else
            v1 = nil
        end

        if v1 ~= nil then
            v10.processor_count = v1
        end
    end

    v1 = u11.safeGet(attributes, "cpuCoreCount")

    if v1 ~= nil then
        if v1 ~= nil then
            v3 = tonumber(v1)
            v2 = if v3 ~= nil then if not (v3 < 0) then math.floor(v3) else 0 else nil
        else
            v2 = nil
        end

        if v2 ~= nil then
            v10.cpu_core_count = v2
        end
    end

    v2 = u11.safeGet(attributes, "cpuMake")

    if v2 ~= nil then
        v10.cpu_description = v2
    end

    v3 = u11.safeGet(attributes, "cpuPhysCount")

    if v3 ~= nil then
        if v3 ~= nil then
            v5 = tonumber(v3)
            v4 = if v5 ~= nil then if not (v5 < 0) then math.floor(v5) else 0 else nil
        else
            v4 = nil
        end

        if v4 ~= nil then
            v10.cpu_physical_count = v4
        end
    end

    v4 = u11.safeGet(attributes, "cpuSpeed")

    if v4 ~= nil then
        if v4 ~= nil then
            local v15 = tonumber(v4)
            v5 = if v15 ~= nil then if not (v15 < 0) then math.floor(v15) else 0 else nil
        else
            v5 = nil
        end

        if v5 ~= nil then
            v10.cpu_speed = v5
        end
    end

    return v10
end

local function parseCustomMetadataContexts(a1) -- Line: 737
    local v1 = {}
    local customMetadata = a1.customMetadata

    if type(customMetadata) ~= "table" then
        return v1
    end

    for i, j in customMetadata do
        if type(j) == "table" and next(j) ~= nil then
            v1[i] = j
        end
    end

    return v1
end

function u11.parseErrorToContext(a1)
    -- Line: 801
    -- upvalues: parseAppContext (val), u11 (val), parseOSContext (val), parseDeviceContext (val)
    -- upvalues: parseCustomMetadataContexts (val)
    local v1 = {app = parseAppContext(a1)}
    local v2 = {}
    local v3 = u11.safeGet(a1.attributes, "networkType")

    if v3 ~= nil then
        v2.network_type = v3
    end

    v1.network = v2
    v1.os = parseOSContext(a1)
    v1.device = parseDeviceContext(a1)

    for i, j in parseCustomMetadataContexts(a1) do
        v1[i] = j
    end

    return v1
end

return u11