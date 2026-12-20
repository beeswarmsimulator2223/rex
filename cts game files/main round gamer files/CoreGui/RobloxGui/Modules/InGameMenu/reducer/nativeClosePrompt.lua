-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.reducer.nativeClosePrompt
-- Decompile time: 1.80 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Rodux = InGameMenuDependencies.Rodux
local Cryo = InGameMenuDependencies.Cryo
local Parent = script.Parent.Parent
local OpenNativeClosePrompt = require(Parent.Actions.OpenNativeClosePrompt)
local CloseNativeClosePrompt = require(Parent.Actions.CloseNativeClosePrompt)
local SetMenuIconTooltipOpen = require(Parent.Actions.SetMenuIconTooltipOpen)
local createReducer = Rodux.createReducer
local v1 = {}

v1[OpenNativeClosePrompt.name] = function(a1, a2) -- Line: 17; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {closingApp = true}
    )
end

v1[CloseNativeClosePrompt.name] = function(a1, a2) -- Line: 22; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {closingApp = false}
    )
end

v1[SetMenuIconTooltipOpen.name] = function(a1, a2) -- Line: 27; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {menuIconTooltipOpen = a2.menuIconTooltipOpen}
    )
end

return createReducer(
    {closingApp = false, menuIconTooltipOpen = false},
    v1
)