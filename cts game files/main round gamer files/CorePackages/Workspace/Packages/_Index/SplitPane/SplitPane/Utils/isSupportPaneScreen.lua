-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Utils.isSupportPaneScreen
-- Decompile time: 0.42 ms

local Parent = (script:FindFirstAncestor("SplitPane")).Parent
local SplitPaneSlot = require(Parent.AppSplitView).Enums.SplitPaneSlot

return function(a1) -- Line: 7; upvalues: SplitPaneSlot (val)
    return a1.descriptor.options.splitPaneEligibility == SplitPaneSlot.Support
end