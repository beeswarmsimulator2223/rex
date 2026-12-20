-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatJoinIntent.ExpChatJoinIntent
-- Decompile time: 3.28 ms

local JoinIntentStore = require(script.JoinIntentStore)
local FStringOpenChatOnJoinNotificationTypes = require(script.Flags.FStringOpenChatOnJoinNotificationTypes)
local u9 = nil

local function getDefaultStore()
    -- Line: 11
    -- upvalues: u9 (ref), JoinIntentStore (val), FStringOpenChatOnJoinNotificationTypes (val)
    local v1 = u9

    if v1 then
        return v1
    end

    local v2 = JoinIntentStore.new({notificationTypes = FStringOpenChatOnJoinNotificationTypes})
    u9 = v2

    return v2
end

return {
    ["jest.config"] = script["jest.config"],
    FStringOpenChatOnJoinNotificationTypes = FStringOpenChatOnJoinNotificationTypes,
    JoinIntentStore = JoinIntentStore,
    handleDeeplinkTap = function(a1) -- Line: 25; upvalues: u9 (ref), JoinIntentStore (val), FStringOpenChatOnJoinNotificationTypes (val)
        local v1
        local v2 = u9

        if not v2 then
            local v3 = JoinIntentStore.new({notificationTypes = FStringOpenChatOnJoinNotificationTypes})
            u9 = v3
            v1 = v3
        else
            v1 = v2
        end

        v1:handleDeeplinkTap(a1)
    end,
    read = function(a1)
        -- Line: 28
        -- upvalues: u9 (ref), JoinIntentStore (val), FStringOpenChatOnJoinNotificationTypes (val)
        -- types: a1: number
        local v1
        local v2 = u9

        if not v2 then
            local v3 = JoinIntentStore.new({notificationTypes = FStringOpenChatOnJoinNotificationTypes})
            u9 = v3
            v1 = v3
        else
            v1 = v2
        end

        return v1:read(a1)
    end,
    getIntent = function() -- Line: 31; upvalues: u9 (ref), JoinIntentStore (val), FStringOpenChatOnJoinNotificationTypes (val)
        local v1
        local v2 = u9

        if not v2 then
            local v3 = JoinIntentStore.new({notificationTypes = FStringOpenChatOnJoinNotificationTypes})
            u9 = v3
            v1 = v3
        else
            v1 = v2
        end

        return v1:getIntent()
    end,
}