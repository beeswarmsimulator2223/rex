-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsUpsell.NotificationsUpsell.Util.PushNotificationsUpsellUtils
-- Decompile time: 3.74 ms

local NotificationsUpsellConstants = require(script.Parent.Parent.NotificationsUpsellConstants)
return {
    getPushUpsellPromptedCount = function(a1, a2) -- Line: 5; types: a2: string
        local success, err = pcall(function() -- Line: 6; upvalues: a1 (val), a2 (val)
            return a1:GetItem(a2)
        end)

        if not success then
            return -1
        end

        local v1 = tonumber(err)

        if v1 ~= nil then
            return v1
        end

        return 0
    end,
    getPushSysUpsellPromptTimestamp = function(a1) -- Line: 23; upvalues: NotificationsUpsellConstants (val)
        local success, err = pcall(function() -- Line: 24; upvalues: a1 (val), NotificationsUpsellConstants (upval)
            return a1:GetItem(NotificationsUpsellConstants.LocalStorageKeys.SysPromptShownTimestamp)
        end)

        if not success then
            return -1
        end

        local v1 = tonumber(err)

        if v1 ~= nil then
            return v1
        end

        return 0
    end,
    getPushEduUpsellResponseTimestamp = function(a1) -- Line: 41; upvalues: NotificationsUpsellConstants (val)
        local success, err = pcall(function() -- Line: 42; upvalues: a1 (val), NotificationsUpsellConstants (upval)
            return a1:GetItem(NotificationsUpsellConstants.LocalStorageKeys.EduPromptResponseTimestamp)
        end)

        if not success then
            return -1
        end

        local v1 = tonumber(err)

        if v1 ~= nil then
            return v1
        end

        return 0
    end,
    incrementPushUpsellPromptedCount = function(a1, a2) -- Line: 59; types: a2: string
        local success, err = pcall(function() -- Line: 60; upvalues: a1 (val), a2 (val)
            return a1:GetItem(a2)
        end)

        if success then
            local u9 = (tonumber(err)) or 0
            pcall(function() -- Line: 66; upvalues: a1 (val), a2 (val), u9 (val)
                a1:SetItem(a2, (tostring(u9 + 1)))
                a1:Flush()
            end)
        end
    end,
    setPushSysUpsellPromptTimestamp = function(a1, a2) -- Line: 73; upvalues: NotificationsUpsellConstants (val); types: a2: number
        pcall(function() -- Line: 74; upvalues: a1 (val), NotificationsUpsellConstants (upval), a2 (val)
            a1:SetItem(NotificationsUpsellConstants.LocalStorageKeys.SysPromptShownTimestamp, (tostring(a2)))
            a1:Flush()
        end)
    end,
    setPushEduUpsellResponseTimestamp = function(a1, a2) -- Line: 83; upvalues: NotificationsUpsellConstants (val); types: a2: number
        pcall(function() -- Line: 84; upvalues: a1 (val), NotificationsUpsellConstants (upval), a2 (val)
            a1:SetItem(NotificationsUpsellConstants.LocalStorageKeys.EduPromptResponseTimestamp, (tostring(a2)))
            a1:Flush()
        end)
    end,
    setPushEduUpsellResponse = function(a1, a2) -- Line: 93; upvalues: NotificationsUpsellConstants (val); types: a2: string
        pcall(function() -- Line: 94; upvalues: a1 (val), NotificationsUpsellConstants (upval), a2 (val)
            a1:SetItem(NotificationsUpsellConstants.LocalStorageKeys.EduPromptResponse, a2)
            a1:Flush()
        end)
    end,
}