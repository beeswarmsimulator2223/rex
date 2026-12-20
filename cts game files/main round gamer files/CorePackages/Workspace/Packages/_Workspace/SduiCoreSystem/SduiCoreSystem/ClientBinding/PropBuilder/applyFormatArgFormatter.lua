-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.applyFormatArgFormatter
-- Decompile time: 11.70 ms

local resolveDateTimeForFormat
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local Localization = require(Parent.Localization)
local SduiErrors = require(SduiCoreSystem.SduiErrors)
local addSduiErrorContextFields = require(SduiCoreSystem.addSduiErrorContextFields)
local SduiLogger = require(SduiCoreSystem.SduiLogger)
local LocalizationService = game:GetService("LocalizationService")

local function coerceNumericArg(a1) -- Line: 32
    if type(a1) == "number" then
        return a1
    end

    if type(a1) == "string" then
        return (tonumber(a1))
    end

    return nil
end

local function tryDateTimeFromIsoString(a1) -- Line: 42; types: a1: string
    local success, err = pcall(function() -- Line: 43; upvalues: a1 (val)
        return DateTime.fromIsoDate(a1)
    end)

    if success and err then
        return err
    end

    return nil
end

function resolveDateTimeForFormat(a1) -- Line: 54; upvalues: resolveDateTimeForFormat (val)
    if type(a1) == "number" then
        return DateTime.fromUnixTimestamp(a1)
    end

    if type(a1) ~= "string" then
        if type(a1) == "table" and a1.seconds ~= nil then
            return resolveDateTimeForFormat(a1.seconds)
        end

        return nil
    end

    local v1 = if type(a1) ~= "number" then
        if type(a1) ~= "string" then nil else tonumber(a1)
    else
        a1

    if v1 ~= nil then
        return DateTime.fromUnixTimestamp(v1)
    end

    local success, err = pcall(function() -- Line: 43; upvalues: a1 (val)
        return DateTime.fromIsoDate(a1)
    end)

    if success and err then
        return err
    end

    return nil
end

return {
    applyFormatArgFormatter = function(a1, a2, a3, a4)
        -- Line: 80
        -- upvalues: FFlagSduiErrorPaths (val), addSduiErrorContextFields (val), SduiLogger (val), SduiErrors (val)
        -- upvalues: Localization (val), LocalizationService (val), resolveDateTimeForFormat (val)
        -- types: a2: table, a3: string
        local v1

        if a2.type ~= "TYPE_INVALID" and a2.type ~= nil then
            local v2

            if a2.type == "TYPE_NUMBER_ABBREVIATE" then
                v1 = if type(a1) ~= "number" then
                    if type(a1) ~= "string" then nil else tonumber(a1)
                else
                    a1

                if v1 ~= nil then
                    return Localization.NumberLocalization.abbreviate(v1, LocalizationService.RobloxLocaleId)
                end

                v2 = {
                    message = ("Formatter TYPE_NUMBER_ABBREVIATE received incompatible type '%*'"):format((typeof(a1))),
                }

                if FFlagSduiErrorPaths then
                    addSduiErrorContextFields(v2, a4)
                end

                SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v2, a3)

                return nil
            end

            if a2.type == "TYPE_NUMBER_LOCALIZE" then
                v1 = if type(a1) ~= "number" then
                    if type(a1) ~= "string" then nil else tonumber(a1)
                else
                    a1

                if v1 ~= nil then
                    return Localization.NumberLocalization.localize(v1, LocalizationService.RobloxLocaleId)
                end

                v2 = {
                    message = ("Formatter TYPE_NUMBER_LOCALIZE received incompatible type '%*'"):format((typeof(a1))),
                }

                if FFlagSduiErrorPaths then
                    addSduiErrorContextFields(v2, a4)
                end

                SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v2, a3)

                return nil
            end

            if a2.type ~= "TYPE_DATE_FORMAT" then
                v1 = {message = ("Unknown formatter type '%*'"):format(a2.type)}

                if FFlagSduiErrorPaths then
                    addSduiErrorContextFields(v1, a4)
                end

                SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v1, a3)

                return nil
            end

            v1 = resolveDateTimeForFormat(a1)

            if v1 ~= nil then
                local config = a2.config
                return v1:FormatLocalTime(if not config then "L" else if config.type ~= "date_config" then "L" else if not config.value.pattern then "L" else if config.value.pattern == "" then "L" else config.value.pattern, LocalizationService.RobloxLocaleId)
            end

            v2 = {
                message = ("Formatter TYPE_DATE_FORMAT received incompatible type '%*'"):format((typeof(a1))),
            }

            if FFlagSduiErrorPaths then
                addSduiErrorContextFields(v2, a4)
            end

            SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v2, a3)

            return nil
        end

        v1 = {message = "Formatter specified without a type"}

        if FFlagSduiErrorPaths then
            addSduiErrorContextFields(v1, a4)
        end

        SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v1, a3)

        return nil
    end,
}