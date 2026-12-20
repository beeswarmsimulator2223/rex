-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.isRecentInstall
-- Decompile time: 2.48 ms

local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("ServerTriggeredModals")).Parent
local FIntEdpGameLeavePromptsRecentInstallWindowDays = (require(Parent.SharedFlags)).FIntEdpGameLeavePromptsRecentInstallWindowDays
local isAppFirstLaunchTimestampsSupported = require(script.Parent.isAppFirstLaunchTimestampsSupported)

local function readFirstLaunchTimestamp(a1)
    -- Line: 16
    -- upvalues: AppStorageService (val), HttpService (val)
    -- types: a1: string
    local Item = AppStorageService:GetItem("AppFirstLaunchTimestamps")

    if typeof(Item) == "string" and Item ~= "" then
        local success, err = pcall(function() -- Line: 22; upvalues: HttpService (upval), Item (val)
            return HttpService:JSONDecode(Item)
        end)

        if success and type(err) == "table" then
            local v1 = err[a1]

            if type(v1) == "number" then
                return v1
            end

            return nil
        end

        return nil
    end

    return nil
end

return function(a1)
    -- Line: 35
    -- upvalues: isAppFirstLaunchTimestampsSupported (val), readFirstLaunchTimestamp (val)
    -- upvalues: FIntEdpGameLeavePromptsRecentInstallWindowDays (val)
    -- types: a1: string?
    if not isAppFirstLaunchTimestampsSupported() then
        return false
    end

    if a1 ~= nil and a1 ~= "" and a1 ~= "-1" then
        local v1 = readFirstLaunchTimestamp(a1)

        if v1 == nil then
            return false
        end

        local v2 = FIntEdpGameLeavePromptsRecentInstallWindowDays * 86400

        return DateTime.now().UnixTimestamp - v1 <= v2
    end

    return false
end