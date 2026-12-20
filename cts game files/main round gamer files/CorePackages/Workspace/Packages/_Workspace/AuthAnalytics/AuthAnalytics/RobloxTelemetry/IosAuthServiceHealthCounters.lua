-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.RobloxTelemetry.IosAuthServiceHealthCounters
-- Decompile time: 11.21 ms

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Parent = script:FindFirstAncestor("AuthAnalytics").Parent
local default = require(Parent.LoggingProtocol).default
local TelemetryConfigs = require(script.Parent.TelemetryConfigs)
local GetFFlagEnableIosAuthServiceLuaIXP = require(Parent.SharedFlags).GetFFlagEnableIosAuthServiceLuaIXP

local function isIos() -- Line: 33; upvalues: UserInputService (val)
    return (UserInputService:GetPlatform()) == Enum.Platform.IOS
end

local function majorMinor(a1) -- Line: 40; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        local v1 = string.split(a1, ".")

        if #v1 == 0 then
            return nil
        end

        if #v1 == 1 then
            return v1[1]
        end

        return v1[1] .. "." .. v1[2]
    end

    return nil
end

local function buildCustomFields(a1, a2, a3, a4)
    -- Line: 55
    -- upvalues: RunService (val)
    -- types: a1: string, a2: string?, a3: string?, a4: boolean
    local v1
    local v2 = {source = "lua", surface = a1}
    v2.iosAuthServiceEnabled = if not a4 then "false" else "true"

    if a2 ~= nil and a2 ~= "" then
        v2.credentialType = a2
    end

    if a3 ~= nil and a3 ~= "" then
        v2.errorCode = a3
    end

    local RobloxVersion = RunService:GetRobloxVersion()

    if RobloxVersion == nil then
        v1 = nil
    elseif RobloxVersion ~= "" then
        local v3 = string.split(RobloxVersion, ".")
        v1 = if #v3 ~= 0 then if #v3 ~= 1 then v3[1] .. "." .. v3[2] else v3[1] else nil
    else
        v1 = nil
    end

    if v1 ~= nil and v1 ~= "" then
        v2.robloxVersion = v1
    end

    return v2
end

local function logCounter(a1, a2, a3, a4, a5)
    -- Line: 82
    -- upvalues: GetFFlagEnableIosAuthServiceLuaIXP (val), UserInputService (val), default (val)
    -- upvalues: buildCustomFields (val)
    -- types: a2: string, a3: string?, a4: string?, a5: boolean
    if not GetFFlagEnableIosAuthServiceLuaIXP()
        or not ((UserInputService:GetPlatform()) == Enum.Platform.IOS) then
        return
    end

    default:logRobloxTelemetryCounter(a1, 1, (buildCustomFields(a2, a3, a4, a5)))
end

return {
    reportLoginSuccess = function(a1)
        -- Line: 106
        -- upvalues: TelemetryConfigs (val), GetFFlagEnableIosAuthServiceLuaIXP (val), UserInputService (val)
        -- upvalues: default (val), buildCustomFields (val)
        -- types: a1: table
        local IosAuthServiceLoginSuccessConfig = TelemetryConfigs.IosAuthServiceLoginSuccessConfig
        local credentialType = a1.credentialType
        local iosAuthServiceEnabled = a1.iosAuthServiceEnabled

        if not GetFFlagEnableIosAuthServiceLuaIXP()
            or not ((UserInputService:GetPlatform()) == Enum.Platform.IOS) then
            return
        end

        default:logRobloxTelemetryCounter(IosAuthServiceLoginSuccessConfig, 1, (buildCustomFields("login", credentialType, nil, iosAuthServiceEnabled)))
    end,
    reportLoginFailure = function(a1)
        -- Line: 116
        -- upvalues: TelemetryConfigs (val), GetFFlagEnableIosAuthServiceLuaIXP (val), UserInputService (val)
        -- upvalues: default (val), buildCustomFields (val)
        -- types: a1: table
        local IosAuthServiceLoginFailureConfig = TelemetryConfigs.IosAuthServiceLoginFailureConfig
        local credentialType = a1.credentialType
        local errorCode = a1.errorCode
        local iosAuthServiceEnabled = a1.iosAuthServiceEnabled

        if not GetFFlagEnableIosAuthServiceLuaIXP()
            or not ((UserInputService:GetPlatform()) == Enum.Platform.IOS) then
            return
        end

        default:logRobloxTelemetryCounter(IosAuthServiceLoginFailureConfig, 1, (buildCustomFields("login", credentialType, errorCode, iosAuthServiceEnabled)))
    end,
    reportLoginTwoStepRequired = function(a1)
        -- Line: 128
        -- upvalues: TelemetryConfigs (val), GetFFlagEnableIosAuthServiceLuaIXP (val), UserInputService (val)
        -- upvalues: default (val), buildCustomFields (val)
        -- types: a1: table
        local IosAuthServiceLoginTwoStepRequiredConfig = TelemetryConfigs.IosAuthServiceLoginTwoStepRequiredConfig
        local credentialType = a1.credentialType
        local iosAuthServiceEnabled = a1.iosAuthServiceEnabled

        if not GetFFlagEnableIosAuthServiceLuaIXP()
            or not ((UserInputService:GetPlatform()) == Enum.Platform.IOS) then
            return
        end

        default:logRobloxTelemetryCounter(IosAuthServiceLoginTwoStepRequiredConfig, 1, (buildCustomFields("login", credentialType, nil, iosAuthServiceEnabled)))
    end,
    reportSignupSuccess = function(a1)
        -- Line: 138
        -- upvalues: TelemetryConfigs (val), GetFFlagEnableIosAuthServiceLuaIXP (val), UserInputService (val)
        -- upvalues: default (val), buildCustomFields (val)
        -- types: a1: table
        local IosAuthServiceSignupSuccessConfig = TelemetryConfigs.IosAuthServiceSignupSuccessConfig
        local credentialType = a1.credentialType
        local iosAuthServiceEnabled = a1.iosAuthServiceEnabled

        if not GetFFlagEnableIosAuthServiceLuaIXP()
            or not ((UserInputService:GetPlatform()) == Enum.Platform.IOS) then
            return
        end

        default:logRobloxTelemetryCounter(IosAuthServiceSignupSuccessConfig, 1, (buildCustomFields("signup", credentialType, nil, iosAuthServiceEnabled)))
    end,
    reportSignupFailure = function(a1)
        -- Line: 148
        -- upvalues: TelemetryConfigs (val), GetFFlagEnableIosAuthServiceLuaIXP (val), UserInputService (val)
        -- upvalues: default (val), buildCustomFields (val)
        -- types: a1: table
        local IosAuthServiceSignupFailureConfig = TelemetryConfigs.IosAuthServiceSignupFailureConfig
        local credentialType = a1.credentialType
        local errorCode = a1.errorCode
        local iosAuthServiceEnabled = a1.iosAuthServiceEnabled

        if not GetFFlagEnableIosAuthServiceLuaIXP()
            or not ((UserInputService:GetPlatform()) == Enum.Platform.IOS) then
            return
        end

        default:logRobloxTelemetryCounter(IosAuthServiceSignupFailureConfig, 1, (buildCustomFields("signup", credentialType, errorCode, iosAuthServiceEnabled)))
    end,
    reportPasswordSaveSuccess = function(a1)
        -- Line: 158
        -- upvalues: TelemetryConfigs (val), GetFFlagEnableIosAuthServiceLuaIXP (val), UserInputService (val)
        -- upvalues: default (val), buildCustomFields (val)
        -- types: a1: table
        local IosAuthServicePasswordSaveSuccessConfig = TelemetryConfigs.IosAuthServicePasswordSaveSuccessConfig
        local credentialType = a1.credentialType
        local iosAuthServiceEnabled = a1.iosAuthServiceEnabled

        if not GetFFlagEnableIosAuthServiceLuaIXP()
            or not ((UserInputService:GetPlatform()) == Enum.Platform.IOS) then
            return
        end

        default:logRobloxTelemetryCounter(IosAuthServicePasswordSaveSuccessConfig, 1, (buildCustomFields("passwordSave", credentialType, nil, iosAuthServiceEnabled)))
    end,
    reportPasswordSaveFailure = function(a1)
        -- Line: 168
        -- upvalues: TelemetryConfigs (val), GetFFlagEnableIosAuthServiceLuaIXP (val), UserInputService (val)
        -- upvalues: default (val), buildCustomFields (val)
        -- types: a1: table
        local IosAuthServicePasswordSaveFailureConfig = TelemetryConfigs.IosAuthServicePasswordSaveFailureConfig
        local credentialType = a1.credentialType
        local errorCode = a1.errorCode
        local iosAuthServiceEnabled = a1.iosAuthServiceEnabled

        if not GetFFlagEnableIosAuthServiceLuaIXP()
            or not ((UserInputService:GetPlatform()) == Enum.Platform.IOS) then
            return
        end

        default:logRobloxTelemetryCounter(IosAuthServicePasswordSaveFailureConfig, 1, (buildCustomFields("passwordSave", credentialType, errorCode, iosAuthServiceEnabled)))
    end,
}