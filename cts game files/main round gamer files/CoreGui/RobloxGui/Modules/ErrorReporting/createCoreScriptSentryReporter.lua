-- Script path: game:GetService("CoreGui").RobloxGui.Modules.ErrorReporting.createCoreScriptSentryReporter
-- Decompile time: 7.62 ms

local AppStorageService = game:GetService("AppStorageService")
local CorePackages = game:GetService("CorePackages")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local SentryReporter = require(CorePackages.Workspace.Packages.ErrorReporters).SentryReporter
local FFlagCoreScriptSentryReportDeviceContext = require(script.Parent.Parent.Flags.FFlagCoreScriptSentryReportDeviceContext)
local SystemInfoProtocol = if not FFlagCoreScriptSentryReportDeviceContext then
    nil
else
    require(CorePackages.Workspace.Packages.SystemInfoProtocol).SystemInfoProtocol
local FFlagCoreScriptSentrySetUser = require(script.Parent.Parent.Flags.FFlagCoreScriptSentrySetUser)
local FFlagCoreScriptSentryReportTags = require(script.Parent.Parent.Flags.FFlagCoreScriptSentryReportTags)
local FFlagCoreScriptSentryReportCountryCode = require(script.Parent.Parent.Flags.FFlagCoreScriptSentryReportCountryCode)

local function getDeviceAttributes(a1) -- Line: 39; upvalues: SystemInfoProtocol (val)
    local v1 = {}
    local success, err = pcall(function() -- Line: 42; upvalues: SystemInfoProtocol (upval)
        return SystemInfoProtocol.default:getSystemInfo(SystemInfoProtocol.ALL_INFO_NAMES)
    end)

    if success and typeof(err) == "table" then
        for i, j in err do
            v1[i] = j
        end
    end

    local success_2, err_2, v2 = pcall(function() -- Line: 51; upvalues: a1 (val)
        return a1:GetControlAndVariantRolloutFlags()
    end)

    if success_2 then
        if err_2 ~= nil and err_2 ~= "" then
            v1.RolloutFlagsInControl = err_2
        end

        if v2 ~= nil and v2 ~= "" then
            v1.RolloutFlagsInVariant = v2
        end
    end

    return v1
end

local function getSentryUserId(a1) -- Line: 66; upvalues: HttpService (val)
    local success, err = pcall(function() -- Line: 67; upvalues: a1 (val)
        return a1:GetItem("AppInstallationId")
    end)

    if success and err ~= nil and err ~= "" then
        return err
    end

    return HttpService:GenerateGUID(false)
end

local function getCountryCode(a1) -- Line: 78
    local success, err = pcall(function() -- Line: 79; upvalues: a1 (val)
        return a1:GetItem("CountryCode")
    end)

    if success and err ~= nil and err ~= "" then
        return err
    end

    return "Unknown"
end

local u66 = {
    client_platform = "Platform",
    place_id = "PlaceId",
    app_version = "LocalVersion",
    roblox_channel = "RobloxChannel",
}

local function getTags(a1) -- Line: 95; upvalues: u66 (val)
    local v1
    local v2 = {}

    for i, j in u66 do
        v1 = a1[j]

        if v1 ~= nil then
            v2[i] = (tostring(v1))
        end
    end

    return v2
end

return function(a1)
    -- Line: 108
    -- upvalues: RunService (val), AppStorageService (val), FFlagCoreScriptSentryReportTags (val), getTags (val)
    -- upvalues: FFlagCoreScriptSentryReportCountryCode (val), FFlagCoreScriptSentryReportDeviceContext (val)
    -- upvalues: getDeviceAttributes (val), SentryReporter (val), HttpService (val), FFlagCoreScriptSentrySetUser (val)
    -- types: a1: table
    local runService = a1.runService

    if not runService then
        runService = RunService
    end

    local appStorageService = a1.appStorageService

    if not appStorageService then
        appStorageService = AppStorageService
    end

    local u6 = false

    local function processErrorReport(a1_2)
        -- Line: 116
        -- upvalues: a1 (val), FFlagCoreScriptSentryReportTags (upval), getTags (upval)
        -- upvalues: FFlagCoreScriptSentryReportCountryCode (upval), appStorageService (val)
        -- upvalues: FFlagCoreScriptSentryReportDeviceContext (upval), getDeviceAttributes (upval), runService (val)
        local v1 = a1.processErrorReportMethod(a1_2)
        v1:addCustomMetadata({CoreScripts = v1.attributes})

        if FFlagCoreScriptSentryReportTags then
            v1.tags = getTags(v1.attributes)
        end

        if FFlagCoreScriptSentryReportCountryCode then
            local tags = v1.tags or {}
            v1.tags = tags
            local tags_2 = v1.tags
            local u21 = appStorageService
            local success, err = pcall(function() -- Line: 79; upvalues: u21 (val)
                return u21:GetItem("CountryCode")
            end)
            tags_2.country_code = if not success then
                "Unknown"
            else
                if err == nil then "Unknown" else if err == "" then "Unknown" else err
        end

        if FFlagCoreScriptSentryReportDeviceContext then
            v1:addAttributes((getDeviceAttributes(runService)))
        end

        return v1
    end

    local success, err = pcall(function()
        -- Line: 134
        -- upvalues: u6 (ref), runService (val), SentryReporter (upval), HttpService (upval), processErrorReport (val)
        -- upvalues: a1 (val), FFlagCoreScriptSentrySetUser (upval), appStorageService (val)
        u6 = runService:IsStudio()
        local v1 = SentryReporter.new({
            disableDevelopmentLogging = true,
            httpService = HttpService,
            processErrorReportMethod = processErrorReport,
            dsn = a1.dsn,
            environment = if not u6 then "production" else "development",
            release = runService:GetCoreScriptVersion() or "unknown",
        })

        if FFlagCoreScriptSentrySetUser and v1 ~= nil then
            local v2 = {}
            local u25 = appStorageService
            local success, err = pcall(function() -- Line: 67; upvalues: u25 (val)
                return u25:GetItem("AppInstallationId")
            end)
            v2.id = if not success then
                HttpService:GenerateGUID(false)
            else
                if err == nil then
                    HttpService:GenerateGUID(false)
                else
                    if err == "" then HttpService:GenerateGUID(false) else err

            v1:setUser(v2)
        end

        return v1
    end)

    if success then
        return err
    end

    if u6 then
        warn(("[CoreScriptSentryReporter] Failed to initialize: %s"):format((tostring(err))))
    end

    return nil
end