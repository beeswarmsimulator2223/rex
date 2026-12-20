-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetReactSchedulerIXPConfig
-- Decompile time: 3.14 ms

local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("SharedFlags")).Parent
local AppStorageJsonCacheUtils = (require(Parent.AppCommonLib)).Utils.AppStorageJsonCacheUtils
local GetFFlagEnableAppStorageJsonCacheInABTest = require(script.Parent.GetFFlagEnableAppStorageJsonCacheInABTest)
local u31 = game:DefineFastString("ExperienceReactDeferredScheduler_LayerName", "UIEcosystem.User")

return function()
    -- Line: 26
    -- upvalues: GetFFlagEnableAppStorageJsonCacheInABTest (val), AppStorageJsonCacheUtils (val), u31 (val)
    -- upvalues: AppStorageService (val), HttpService (val)
    if GetFFlagEnableAppStorageJsonCacheInABTest() then
        local v1 = AppStorageJsonCacheUtils.default:getCachedJsonForKey("ExperimentCache")

        if v1 then
            return v1[u31]
        end

        return nil
    end

    local success, err = pcall(function() -- Line: 33; upvalues: AppStorageService (upval)
        return AppStorageService:GetItem("ExperimentCache")
    end)

    if success then
        local success_2, err_2 = pcall(function() -- Line: 37; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if success_2 and err_2 then
            return err_2[u31]
        end
    end

    return nil
end