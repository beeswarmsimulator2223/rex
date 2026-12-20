-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.installReducer.Toast
-- Decompile time: 2.98 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Dash = require(Parent.Dash)
local Rodux = require(Parent.Rodux)
local CapturesToastType = require(Parent_2.Enums.CapturesToastType)
local ToastDismissed = require(Parent_2.Actions.ToastDismissed)
local ToastTriggered = require(Parent_2.Actions.ToastTriggered)
local ToastVanished = require(Parent_2.Actions.ToastVanished)

require(Parent_2.Types)

local v1 = {IsDismissed = false, ToastType = CapturesToastType.None}
local createReducer = Rodux.createReducer
local v2 = {}

v2[ToastVanished.name] = function(a1, a2)
    -- Line: 26
    -- upvalues: CapturesToastType (val)
    -- types: a1: table, a2: table
    if a1.ToastType == CapturesToastType.None then
        return a1
    end

    return {IsDismissed = false, ToastType = CapturesToastType.None}
end

v2[ToastDismissed.name] = function(a1, a2)
    -- Line: 37
    -- upvalues: CapturesToastType (val), Dash (val)
    -- types: a1: table, a2: table
    if a1.IsDismissed or a1.ToastType == CapturesToastType.None then
        return a1
    end

    return Dash.join(
        a1,
        {IsDismissed = true}
    )
end

v2[ToastTriggered.name] = function(a1, a2) -- Line: 51; upvalues: Dash (val); types: a1: table
    local v1 = Dash.shallowEqual(a1.ToastConfig, a2.toastConfig)

    if a1.ToastType == a2.toastType and not a1.IsDismissed and v1 then
        return a1
    end

    return {IsDismissed = false, ToastType = a2.toastType, ToastConfig = a2.toastConfig}
end

return createReducer(v1, v2)