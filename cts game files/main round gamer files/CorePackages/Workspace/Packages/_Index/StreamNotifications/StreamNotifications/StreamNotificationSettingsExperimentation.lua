-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.StreamNotificationSettingsExperimentation
-- Decompile time: 5.57 ms

local Parent = script:FindFirstAncestor("StreamNotifications").Parent
local SharedFlags = require(Parent.SharedFlags)
local FFlagStreamNotificationUXSettingsHeader = SharedFlags.FFlagStreamNotificationUXSettingsHeader
local GetFStringNotificationsStreamNotificationUXLayer = SharedFlags.GetFStringNotificationsStreamNotificationUXLayer
local ixpHelper = require(Parent.NotificationsCommon).ixpHelper
local u20 = game:DefineFastString("StreamNotificationUXSettingsGearVariant", "enableStreamSettingsGear")

local function getLayerVariables()
    -- Line: 17
    -- upvalues: ixpHelper (val), GetFStringNotificationsStreamNotificationUXLayer (val)
    return ixpHelper.getIxpLayerData(GetFStringNotificationsStreamNotificationUXLayer())
end

local function getIsUserInTreatment()
    -- Line: 21
    -- upvalues: ixpHelper (val), GetFStringNotificationsStreamNotificationUXLayer (val), u20 (val)
    local v1 = ixpHelper.getIxpLayerData(GetFStringNotificationsStreamNotificationUXLayer())

    if v1 and v1[u20] ~= nil then
        return v1[u20] == true
    end

    return false
end

return {
    getSettingsGearEnabled = function()
        -- Line: 31
        -- upvalues: FFlagStreamNotificationUXSettingsHeader (val), ixpHelper (val)
        -- upvalues: GetFStringNotificationsStreamNotificationUXLayer (val), u20 (val)
        local v1 = FFlagStreamNotificationUXSettingsHeader

        if v1 then
            local v2 = ixpHelper.getIxpLayerData(GetFStringNotificationsStreamNotificationUXLayer())

            if v2 and v2[u20] ~= nil then
                return v2[u20] == true
            end

            v1 = false
        end

        return v1
    end,
}