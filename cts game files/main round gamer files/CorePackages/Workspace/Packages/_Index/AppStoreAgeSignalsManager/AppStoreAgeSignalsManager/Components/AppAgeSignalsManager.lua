-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppStoreAgeSignalsManager.AppStoreAgeSignalsManager.Components.AppAgeSignalsManager
-- Decompile time: 2.04 ms

local AppStoreAgeSignalsManager = script:FindFirstAncestor("AppStoreAgeSignalsManager")
local Parent = AppStoreAgeSignalsManager.Parent
local Promise = require(Parent.Promise)
local AppAgeSignalsServiceWrapper = require(script.Parent.AppAgeSignalsServiceWrapper)
local AppStoreAgeSignalsProvider = require(AppStoreAgeSignalsManager.Utils.AppStoreAgeSignalsProvider)
local AppAgeSignalsTelemetryConfigs = require(AppStoreAgeSignalsManager.Telemetry.AppAgeSignalsTelemetryConfigs)

return {
    requestAppAgeSignals = function()
        -- Line: 10
        -- upvalues: AppAgeSignalsServiceWrapper (val), Promise (val), AppStoreAgeSignalsProvider (val)
        -- upvalues: AppAgeSignalsTelemetryConfigs (val)
        if not AppAgeSignalsServiceWrapper.isAvailable() then
            return Promise.reject("AppAgeSignalsService is not available")
        end

        return (AppStoreAgeSignalsProvider.checkEligibility()):andThen(function(a1)
            -- Line: 15
            -- upvalues: Promise (upval), AppAgeSignalsServiceWrapper (upval), AppStoreAgeSignalsProvider (upval)
            -- upvalues: AppAgeSignalsTelemetryConfigs (upval)
            if not a1.eligible then
                return Promise.reject("User is not eligible for app age signals")
            end

            return ((AppAgeSignalsServiceWrapper.getAppAgeSignalsAsync()):andThen(function(a1_2)
                -- Line: 21
                -- upvalues: AppStoreAgeSignalsProvider (upval), a1 (val)
                return AppStoreAgeSignalsProvider.publishResult(a1.signalSource, a1_2, "Complete")
            end)):catch(function(a1_2)
                -- Line: 24
                -- upvalues: AppAgeSignalsTelemetryConfigs (upval), a1 (val), Promise (upval)
                AppAgeSignalsTelemetryConfigs.reportError({error = tostring(a1_2), signalSource = a1.signalSource})
                return Promise.reject(a1_2)
            end)
        end)
    end,
}