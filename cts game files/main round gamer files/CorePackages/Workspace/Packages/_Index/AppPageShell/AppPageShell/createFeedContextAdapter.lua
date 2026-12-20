-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppPageShell.AppPageShell.createFeedContextAdapter
-- Decompile time: 1.28 ms

local AppPageShell = script:FindFirstAncestor("AppPageShell")
local Parent = AppPageShell.Parent
local AppCommonLib = require(Parent.AppCommonLib)
local Signals = require(Parent.Signals)

require(AppPageShell.createPageScrollStore)

return function(a1, a2) -- Line: 25; upvalues: AppCommonLib (val), Signals (val); types: a2: table
    local u5 = AppCommonLib.Signal.new()
    local u9 = Signals.createEffect(function(a1_2) -- Line: 33; upvalues: a1 (val), u5 (val)
        a1.getCanvasPosition(a1_2)
        a1.getContentHeight(a1_2)
        u5:fire()
    end)

    return {
        scrollViewPositionChangedSignal = u5,
        verticalScrollingFrameRef = a2,
        destroy = function() -- Line: 42; upvalues: u9 (val)
            u9()
        end,
    }
end