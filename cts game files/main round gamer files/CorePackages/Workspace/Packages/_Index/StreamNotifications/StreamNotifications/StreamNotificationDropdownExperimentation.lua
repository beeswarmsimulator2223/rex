-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.StreamNotificationDropdownExperimentation
-- Decompile time: 4.66 ms

local StreamNotifications = script:FindFirstAncestor("StreamNotifications")
local Parent = StreamNotifications.Parent
local FFlagStreamNotificationUXDropdown = require(Parent.SharedFlags).FFlagStreamNotificationUXDropdown
local ixpHelper = require(Parent.NotificationsCommon).ixpHelper
local constants = require(StreamNotifications.constants)
local u22 = game:DefineFastString("StreamNotificationUXExposureLayer", "Notifications.StreamNotificationUXExposure")
local u28 = game:DefineFastString("StreamNotificationUXDropdownVariant", "enableStreamDropdown")

local function getIsLargeScreen() -- Line: 20; upvalues: constants (val)
    local CurrentCamera = workspace.CurrentCamera
    local v1 = false

    if CurrentCamera ~= nil then
        v1 = constants.Modal.WidthLimit <= CurrentCamera.ViewportSize.X
    end

    return v1
end

local function getIsUserInTreatment() -- Line: 25; upvalues: ixpHelper (val), u22 (val), u28 (val)
    local v1 = ixpHelper.getIxpLayerData(u22)

    if v1 and v1[u28] ~= nil then
        return v1[u28] == true
    end

    return false
end

return {
    getDropdownEnabled = function()
        -- Line: 36
        -- upvalues: FFlagStreamNotificationUXDropdown (val), constants (val), ixpHelper (val), u22 (val), u28 (val)
        local v1 = FFlagStreamNotificationUXDropdown

        if v1 then
            local CurrentCamera = workspace.CurrentCamera
            v1 = false

            if CurrentCamera ~= nil then
                v1 = constants.Modal.WidthLimit <= CurrentCamera.ViewportSize.X
            end

            if v1 then
                local v2 = ixpHelper.getIxpLayerData(u22)

                if v2 and v2[u28] ~= nil then
                    return v2[u28] == true
                end

                v1 = false
            end
        end

        return v1
    end,
    logExposure = function()
        -- Line: 43
        -- upvalues: FFlagStreamNotificationUXDropdown (val), constants (val), ixpHelper (val), u22 (val), u28 (val)
        if FFlagStreamNotificationUXDropdown then
            local CurrentCamera = workspace.CurrentCamera
            local v1 = false

            if CurrentCamera ~= nil then
                v1 = constants.Modal.WidthLimit <= CurrentCamera.ViewportSize.X
            end

            if v1 then
                v1 = ixpHelper.getIxpLayerData(u22)

                if v1 and v1[u28] ~= nil then
                    ixpHelper.logUserLayerExposure(u22)
                end
            end
        end
    end,
}