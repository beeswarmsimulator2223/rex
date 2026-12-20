-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.onToggleActivation
-- Decompile time: 1.72 ms

local Parent = script.Parent.Parent
local CapturesActivated = require(Parent.Actions.CapturesActivated)
local CapturesDeactivated = require(Parent.Actions.CapturesDeactivated)
local CapturesToastType = require(Parent.Enums.CapturesToastType)
local ToastDismissed = require(Parent.Actions.ToastDismissed)
local ToastTriggered = require(Parent.Actions.ToastTriggered)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 9
    -- upvalues: CapturesActivated (val), ToastTriggered (val), CapturesToastType (val), CapturesDeactivated (val)
    -- upvalues: ToastDismissed (val)
    -- types: a1: boolean, a2: number?
    if a2 and a2 ~= 1 then
        if a1 then
            a3(a6)
            a4(CapturesDeactivated())
            a4(ToastDismissed())
        end

        return
    end

    if not a1 then
        a3(a5)
        a4(CapturesActivated())
        a4(ToastTriggered(CapturesToastType.CapturesActivated))

        return
    end

    if a1 then
        a3(a6)
        a4(CapturesDeactivated())
        a4(ToastDismissed())
    end
end