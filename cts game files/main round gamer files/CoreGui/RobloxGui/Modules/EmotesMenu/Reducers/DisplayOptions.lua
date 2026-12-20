-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Reducers.DisplayOptions
-- Decompile time: 1.91 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Rodux = require(CorePackages.Packages.Rodux)
local Actions = script.Parent.Parent.Actions
local ShowMenu = require(Actions.ShowMenu)
local HideMenu = require(Actions.HideMenu)
local ShowError = require(Actions.ShowError)
local HideError = require(Actions.HideError)
local SetGuiInset = require(Actions.SetGuiInset)
local createReducer = Rodux.createReducer
local v1 = {}

v1[ShowMenu.name] = function(a1, a2) -- Line: 30; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {menuVisible = true}
    )
end

v1[HideMenu.name] = function(a1, a2) -- Line: 36; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {menuVisible = false}
    )
end

v1[ShowError.name] = function(a1, a2) -- Line: 42; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {errorVisible = true, errorText = a2.errorText}
    )
end

v1[HideError.name] = function(a1, a2) -- Line: 49; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {errorVisible = false}
    )
end

v1[SetGuiInset.name] = function(a1, a2) -- Line: 55; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {guiInset = a2.guiInset}
    )
end

return createReducer(
    {menuVisible = false, guiInset = 0, errorVisible = false, errorText = ""},
    v1
)