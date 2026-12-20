-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Reducer.DisplayOptions
-- Decompile time: 6.60 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
local Parent = script.Parent.Parent

if require(Parent.Flags.FFlagTopBarDeprecateDisplayOptionsRodux) then
    return nil
end

local Actions = Parent.Actions
local SetMenuOpen = require(Actions.SetMenuOpen)
local SetTopBarEnabled = require(Actions.SetTopBarEnabled)
local SetSmallTouchDevice = require(Actions.SetSmallTouchDevice)
local SetScreenSize = require(Actions.SetScreenSize)
local SetKeepOutArea = require(Actions.SetKeepOutArea)
local RemoveKeepOutArea = require(Actions.RemoveKeepOutArea)

require(Actions.SetInputType)

local SetInspectMenuOpen = require(Actions.SetInspectMenuOpen)
local SetGamepadMenuOpen = require(Actions.SetGamepadMenuOpen)
local SetGamepadNavigationDialogOpen = require(Actions.SetGamepadNavigationDialogOpen)
local FFlagGamepadNavigationDialogABTest = require(script.Parent.Parent.Flags.FFlagGamepadNavigationDialogABTest)
local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local FFlagTopBarSignalizeMenuOpen = CoreGuiCommon.Flags.FFlagTopBarSignalizeMenuOpen
local FFlagTopBarSignalizeKeepOutAreas = CoreGuiCommon.Flags.FFlagTopBarSignalizeKeepOutAreas
local FFlagTopBarSignalizeScreenSize = CoreGuiCommon.Flags.FFlagTopBarSignalizeScreenSize
local InputType = require(Parent.Constants).InputType

game:GetService("CoreGui"):WaitForChild("RobloxGui")

local v1 = {
    menuOpen = false,
    inspectMenuOpen = false,
    topbarEnabled = true,
    isSmallTouchDevice = false,
    isGamepadMenuOpen = false,
    screenSize = Vector2.new(0, 0),
    isGamepadNavigationDialogOpen = if not FFlagGamepadNavigationDialogABTest then nil else false,
    keepOutAreas = {},
}
local createReducer = Rodux.createReducer
local v2 = {}
local name = if not FFlagTopBarSignalizeMenuOpen then SetMenuOpen.name else ""
v2[name] = if not FFlagTopBarSignalizeMenuOpen then
    function(a1, a2) -- Line: 51; upvalues: Cryo (val)
        local isGamepadMenuOpen = a1.isGamepadMenuOpen

        if not a1.menuOpen and a2.menuOpen then
            isGamepadMenuOpen = false
        end

        return Cryo.Dictionary.join(
            a1,
            {menuOpen = a2.menuOpen, isGamepadMenuOpen = isGamepadMenuOpen}
        )
    end
else
    nil

v2[SetTopBarEnabled.name] = function(a1, a2) -- Line: 64; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {topbarEnabled = a2.enabled}
    )
end

v2[SetSmallTouchDevice.name] = function(a1, a2) -- Line: 70; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {isSmallTouchDevice = a2.isSmallTouchDevice}
    )
end

local name_4 = if not FFlagTopBarSignalizeScreenSize then SetScreenSize.name else ""
v2[name_4] = if not FFlagTopBarSignalizeScreenSize then
    function(a1, a2) -- Line: 76; upvalues: Cryo (val)
        return Cryo.Dictionary.join(
            a1,
            {screenSize = a2.screenSize}
        )
    end
else
    nil
local name_5 = if not FFlagTopBarSignalizeMenuOpen then SetInspectMenuOpen.name else ""
v2[name_5] = if not FFlagTopBarSignalizeMenuOpen then
    function(a1, a2) -- Line: 82; upvalues: Cryo (val)
        return Cryo.Dictionary.join(
            a1,
            {inspectMenuOpen = a2.inspectMenuOpen}
        )
    end
else
    nil

v2[SetGamepadMenuOpen.name] = function(a1, a2)
    -- Line: 88
    -- upvalues: Cryo (val), FFlagGamepadNavigationDialogABTest (val)
    return Cryo.Dictionary.join(
        a1,
        {
            isGamepadMenuOpen = a2.open,
            isGamepadNavigationDialogOpen = if not FFlagGamepadNavigationDialogABTest then nil else false,
        }
    )
end

local name_7 = SetGamepadNavigationDialogOpen.name
v2[name_7] = if not FFlagGamepadNavigationDialogABTest then
    nil
else
    function(a1, a2) -- Line: 96; upvalues: Cryo (val)
        return Cryo.Dictionary.join(
            a1,
            {isGamepadNavigationDialogOpen = a2.open}
        )
    end
local name_8 = if not FFlagTopBarSignalizeKeepOutAreas then SetKeepOutArea.name else ""
v2[name_8] = if not FFlagTopBarSignalizeKeepOutAreas then
    function(a1, a2) -- Line: 103; upvalues: Cryo (val)
        local v1 = table.clone(a1.keepOutAreas)
        v1[a2.id] = {size = a2.size, position = a2.position}

        return Cryo.Dictionary.join(
            a1,
            {keepOutAreas = v1}
        )
    end
else
    nil
local name_9 = if not FFlagTopBarSignalizeKeepOutAreas then RemoveKeepOutArea.name else ""
v2[name_9] = if not FFlagTopBarSignalizeKeepOutAreas then
    function(a1, a2) -- Line: 115; upvalues: Cryo (val)
        local v1 = table.clone(a1.keepOutAreas)
        v1[a2.id] = nil

        return Cryo.Dictionary.join(
            a1,
            {keepOutAreas = v1}
        )
    end
else
    nil

return (createReducer(v1, v2))