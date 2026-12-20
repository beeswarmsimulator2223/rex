-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.isReskinConsoleMobileRoute
-- Decompile time: 6.27 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local FFlagPlayerListReskin = require(Parent_2.Flags.FFlagPlayerListReskin)
local FFlagEnableMobilePlayerListOnGamepad = require(Parent_2.Flags.FFlagEnableMobilePlayerListOnGamepad)
local FFlagLuaSupportMicroGamepadPreferredInput = (require(Parent.SharedFlags)).FFlagLuaSupportMicroGamepadPreferredInput

local function isGamepadPreferredInput(a1, a2) -- Line: 23; types: a2: boolean
    local v1 = true

    if a1 ~= Enum.PreferredInput.Gamepad then
        v1 = a2 and a1 == Enum.PreferredInput.MicroGamepad
    end

    return v1
end

return function(a1, a2)
    -- Line: 32
    -- upvalues: FFlagPlayerListReskin (val), FFlagEnableMobilePlayerListOnGamepad (val)
    -- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (val)
    -- types: a1: table, a2: table?
    local isReskinEnabled = if a2 == nil then FFlagPlayerListReskin else a2.isReskinEnabled
    local isGamepadMobileEnabled = if a2 == nil then
        FFlagEnableMobilePlayerListOnGamepad
    else
        a2.isGamepadMobileEnabled
    local isMicroGamepadEnabled = if a2 == nil then
        FFlagLuaSupportMicroGamepadPreferredInput
    else
        a2.isMicroGamepadEnabled

    if not isReskinEnabled then
        return false
    end

    local preferredInput = a1.preferredInput
    local v1 = true

    if preferredInput ~= Enum.PreferredInput.Gamepad then
        v1 = isMicroGamepadEnabled and preferredInput == Enum.PreferredInput.MicroGamepad
    end

    local v2 = true

    if a1.preferredInput ~= Enum.PreferredInput.Touch then
        v2 = v1
    end

    if v2 and a1.displaySize == Enum.DisplaySize.Large then
        return true
    end

    return isGamepadMobileEnabled and v1
end