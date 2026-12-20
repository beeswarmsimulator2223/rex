-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Utils.getTopOpaqueScreenIndex
-- Decompile time: 0.94 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
require(Parent.Navigation)

local SharedFlags = require(Parent.SharedFlags)
local isSupportPaneScreen = require(script.Parent.isSupportPaneScreen)
local FFlagEnableSplitPaneStackFallbackFix = SharedFlags.FFlagEnableSplitPaneStackFallbackFix

return function(a1, a2, a3)
    -- Line: 13
    -- upvalues: FFlagEnableSplitPaneStackFallbackFix (val), isSupportPaneScreen (val)
    -- types: a1: table, a2: boolean, a3: boolean
    local options, v1
    local v2 = if not FFlagEnableSplitPaneStackFallbackFix then not a2 else a3 and not a2

    for i = #a1, 1, -1 do
        v1 = a1[i]

        if v2 and isSupportPaneScreen(v1) then
            continue
        end

        options = v1.descriptor.options

        if not options.transparent and not options.overlayEnabled then
            return i
        end
    end

    return 0
end