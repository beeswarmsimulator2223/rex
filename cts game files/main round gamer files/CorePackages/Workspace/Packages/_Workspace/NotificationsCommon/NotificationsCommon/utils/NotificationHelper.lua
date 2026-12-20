-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.utils.NotificationHelper
-- Decompile time: 4.64 ms

local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local NotificationsCommon = script:FindFirstAncestor("NotificationsCommon")
local Parent = NotificationsCommon.Parent
local Cryo = require(Parent.Cryo)
local type = require(NotificationsCommon.type)
local constants = require(NotificationsCommon.constants)
local u30 = game:DefineFastFlag("FFlagLuaAppFixToastNotificationClosePosition", false)

return {
    calculateToastPosition = function(a1, a2, a3)
        -- Line: 67
        -- upvalues: u30 (val), GuiService (val)
        -- types: a1: boolean, a2: boolean, a3: number
        local v1 = 60

        if u30 and GuiService then
            v1 = GuiService:GetGuiInset().Y + 20
        end

        if a1 then
            if a2 then
                return {
                    positionX = 1,
                    positionXOffset = -20,
                    positionY = 0,
                    anchorX = 1,
                    anchorY = 0,
                    positionYOffset = a3,
                }
            end

            return {
                positionX = 0.5,
                positionXOffset = 0,
                positionY = 0,
                anchorX = 0.5,
                anchorY = 0,
                positionYOffset = a3,
            }
        end

        if a2 then
            return {
                positionX = 1,
                positionXOffset = 20,
                positionY = 0,
                anchorX = 0,
                anchorY = 0,
                positionYOffset = a3,
            }
        end

        return {
            positionX = 0.5,
            positionXOffset = 0,
            positionY = 0,
            anchorX = 0.5,
            anchorY = 1,
            positionYOffset = if not u30 then -50 else v1 * -1,
        }
    end,
    getDeviceOrientation = function(a1) -- Line: 22; upvalues: type (val); types: a1: userdata
        if a1.Y < a1.X then
            return type.DeviceOrientationEnum.Landscape
        end

        return type.DeviceOrientationEnum.Portrait
    end,
    getNotificationSize = function(a1, a2) -- Line: 28; upvalues: constants (val); types: a1: boolean, a2: number
        if a2 < constants.FullWidthDeviceThreshold then
            return UDim2.new(0, a2 - 24, 0, 0)
        end

        if not a1 then
            return UDim2.new(0, constants.InAppToastWidth, 0, 0)
        end

        if a2 < constants.CompactCardThreashold then
            return UDim2.new(0, constants.InExperienceToastWidth, 0, 0)
        end

        return UDim2.new(0, constants.InAppToastWidth, 0, 0)
    end,
    marshalStreamNotificationData = function(a1, a2) -- Line: 42; types: a2: number?
        local v1 = {
            currentState = a1.content.currentState,
            notificationType = a1.content.notificationType,
            id = a1.id,
        }

        if a1.content.states then
            local v2 = a1.content.states[a1.content.currentState]
            v1.state = {
                layoutKey = v2.layoutKey,
                name = v2.name,
                visualItems = v2.visualItems,
            }
        end

        return v1
    end,
    isToastToRight = function(a1) -- Line: 63; upvalues: type (val)
        if a1 == type.DeviceOrientationEnum.Landscape then
            return true
        end

        return false
    end,
    isDesktopDevice = function() -- Line: 141; upvalues: UserInputService (val)
        local None = Enum.Platform.None
        pcall(function() -- Line: 143; upvalues: None (ref), UserInputService (upval)
            None = UserInputService:GetPlatform()
        end)

        local v1 = true

        if None ~= Enum.Platform.Windows then
            v1 = true

            if None ~= Enum.Platform.OSX then
                v1 = None == Enum.Platform.UWP
            end
        end

        return v1
    end,
    fireEvent = function(a1, a2, a3, a4)
        -- Line: 121
        -- upvalues: constants (val), Cryo (val)
        -- types: a2: string, a3: string, a4: table?
        if a3 == nil or a3 == "" then
            a3 = constants.NotificationsClientEventNameDefault
        end

        a1.sendEventDeferred(
            a2,
            a3,
            Cryo.Dictionary.join(
                a4,
                {streamContext = "InApp"}
            )
        )
    end,
}