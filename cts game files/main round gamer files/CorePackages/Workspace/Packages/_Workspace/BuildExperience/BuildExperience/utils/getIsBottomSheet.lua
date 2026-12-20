-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.getIsBottomSheet
-- Decompile time: 0.77 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Display = require(Parent.Display)

require(Parent.Signals)

return function(a1) -- Line: 8; upvalues: Display (val)
    local v1 = Display.GetDisplayStore(a1)
    local v2 = v1.getViewportSize(a1)
    local v3 = false

    if (v1.getDisplaySize(a1)) == Enum.DisplaySize.Small then
        v3 = v2.X <= v2.Y
    end

    return v3
end