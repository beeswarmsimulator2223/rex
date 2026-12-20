-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Chrome.Chrome.FocusUtils.FocusOnChrome
-- Decompile time: 1.07 ms

local GamepadService = game:GetService("GamepadService")
local Parent_2 = script.Parent.Parent
local FocusOnChromeSignal = require(Parent_2.FocusUtils.FocusOnChromeSignal)

return function(a1, a2)
    -- Line: 8
    -- upvalues: GamepadService (val), FocusOnChromeSignal (val)
    -- types: a1: function?, a2: string?
    if GamepadService.GamepadCursorEnabled then
        return
    end

    if a1 then
        a1()
    end

    FocusOnChromeSignal:fire(a2)
end