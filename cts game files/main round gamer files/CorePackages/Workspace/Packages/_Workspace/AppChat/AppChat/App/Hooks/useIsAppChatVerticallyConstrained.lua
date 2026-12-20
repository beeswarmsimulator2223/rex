-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.Hooks.useIsAppChatVerticallyConstrained
-- Decompile time: 1.46 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local useLayerCollector = require(Parent.UIBlox).Core.Layout.LayerCollector.useLayerCollector
local u18 = game:DefineFastInt("AppChatVerticalConstraintThreshold", 300)

return function() -- Line: 10; upvalues: useLayerCollector (val), u18 (val)
    return useLayerCollector().absoluteSize.Y <= u18
end