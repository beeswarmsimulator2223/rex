-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppStoreAgeSignalsManager.AppStoreAgeSignalsManager.Components.AppAgeSignalsServiceWrapper
-- Decompile time: 2.08 ms

local AppStoreAgeSignalsManager = script:FindFirstAncestor("AppStoreAgeSignalsManager")
local Parent = AppStoreAgeSignalsManager.Parent
local Promise = require(Parent.Promise)
local AppAgeSignalsTelemetryConfigs = require(AppStoreAgeSignalsManager.Telemetry.AppAgeSignalsTelemetryConfigs)
local u18 = game:DefineFastFlag("EnableAppAgeSignalsService", false)

return {
    isAvailable = function() -- Line: 10; upvalues: u18 (val), AppAgeSignalsTelemetryConfigs (val)
        if not u18 then
            return false
        end

        local success, err = pcall(function() -- Line: 14
            return game:GetService("AppAgeSignalsService")
        end)

        if success and err then
            local success_2, err_2 = pcall(function() -- Line: 20; upvalues: err (val)
                return err:IsAvailable()
            end)

            if success_2 then
                return err_2
            end

            AppAgeSignalsTelemetryConfigs.reportError({signalSource = "unknown", error = "IsAvailable threw: " .. tostring(err_2)})

            return false
        end

        return false
    end,
    getAppAgeSignalsAsync = function() -- Line: 32; upvalues: Promise (val)
        return Promise.new(function(a1, a2) -- Line: 33
            local success, err = pcall(function() -- Line: 34
                return game:GetService("AppAgeSignalsService"):GetAppAgeSignalsAsync()
            end)

            if not success then
                a2(err)
                return
            end

            if err.Error and err.Error ~= "" then
                a2(err.Error)
                return
            end

            a1(err.PlatformPayload)
        end)
    end,
}