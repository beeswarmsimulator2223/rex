-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.PlayerListInitialVisibleState
-- Decompile time: 3.02 ms

local VRService = game:GetService("VRService")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Utility = require(RobloxGui.Modules.Settings.Utility)
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)
local Parent = script.Parent
local FFlagPlayerListPersistVisibility = require(Parent.Flags.FFlagPlayerListPersistVisibility)
local FStringPlayerListOverrideType = require(Parent.Flags.FStringPlayerListOverrideType)
local isReskinConsoleMobileRoute = PlayerList.Common.isReskinConsoleMobileRoute
local FFlagLuaSupportMicroGamepadPreferredInput = require(CorePackages.Workspace.Packages.SharedFlags).FFlagLuaSupportMicroGamepadPreferredInput

local function isTouchOrGamepad(a1) -- Line: 19; upvalues: FFlagLuaSupportMicroGamepadPreferredInput (val)
    local v1 = true

    if a1 ~= Enum.PreferredInput.Touch then
        v1 = true

        if a1 ~= Enum.PreferredInput.Gamepad then
            v1 = FFlagLuaSupportMicroGamepadPreferredInput
                and a1 == Enum.PreferredInput.MicroGamepad
        end
    end

    return v1
end

local function isCurrentReskinConsoleMobileRoute(a1)
    -- Line: 31
    -- upvalues: isReskinConsoleMobileRoute (val), GuiService (val)
    return isReskinConsoleMobileRoute({displaySize = GuiService.ViewportDisplaySize, preferredInput = a1})
end

local function isSmallTouchScreen(a1)
    -- Line: 38
    -- upvalues: isReskinConsoleMobileRoute (val), GuiService (val), FFlagLuaSupportMicroGamepadPreferredInput (val)
    -- upvalues: Utility (val), FStringPlayerListOverrideType (val)
    if isReskinConsoleMobileRoute({displaySize = GuiService.ViewportDisplaySize, preferredInput = a1}) then
        return true
    end

    local v1 = GuiService.ViewportDisplaySize == Enum.DisplaySize.Small
    local v2 = GuiService.ViewportDisplaySize == Enum.DisplaySize.Large
    local v3 = true

    if a1 ~= Enum.PreferredInput.Touch then
        v3 = true

        if a1 ~= Enum.PreferredInput.Gamepad then
            v3 = FFlagLuaSupportMicroGamepadPreferredInput
                and a1 == Enum.PreferredInput.MicroGamepad
        end
    end

    return Utility:IsSmallTouchScreen()
        or v2 and v3 or v1 and v3 or FStringPlayerListOverrideType == "mobile"
end

return function(a1)
    -- Line: 51
    -- upvalues: UserInputService (val), isSmallTouchScreen (val), VRService (val)
    -- upvalues: FFlagPlayerListPersistVisibility (val)
    local v1 = not isSmallTouchScreen(if a1 == nil then UserInputService.PreferredInput else a1)

    if v1 then
        v1 = not VRService.VREnabled

        if v1 then
            if FFlagPlayerListPersistVisibility then
                return UserSettings().GameSettings.PlayerListVisible
            end

            v1 = true
        end
    end

    return v1
end