-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LuauHeap.LuauHeapHelp.LuauHeapHelpContainer
-- Decompile time: 0.73 ms

local Packages = (game:GetService("CorePackages")).Packages
local React = require(Packages.React)
local LuauHeapHelpView = require(script.Parent.LuauHeapHelpView)
local useLuauHeapHelpViewModel = require(script.Parent.useLuauHeapHelpViewModel)

return function(a1) -- Line: 9; upvalues: useLuauHeapHelpViewModel (val), React (val), LuauHeapHelpView (val)
    return React.createElement(LuauHeapHelpView, (useLuauHeapHelpViewModel(a1)))
end