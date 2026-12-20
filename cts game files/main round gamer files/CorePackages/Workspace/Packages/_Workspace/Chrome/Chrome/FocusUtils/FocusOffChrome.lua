-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Chrome.Chrome.FocusUtils.FocusOffChrome
-- Decompile time: 0.73 ms

local GamepadService = game:GetService("GamepadService")
local Parent_2 = script.Parent.Parent
local FocusOffChromeSignal = require(Parent_2.FocusUtils.FocusOffChromeSignal)

return function(a1) -- Line: 8; upvalues: GamepadService (val), FocusOffChromeSignal (val); types: a1: function?
    if GamepadService.GamepadCursorEnabled then
        return
    end

    FocusOffChromeSignal:fire()

    if a1 then
        a1()
    end
end