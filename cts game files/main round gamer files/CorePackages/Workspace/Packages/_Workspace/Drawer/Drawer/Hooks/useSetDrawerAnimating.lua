-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Drawer.Drawer.Hooks.useSetDrawerAnimating
-- Decompile time: 0.41 ms

local GetDrawerVisibleStore = require(script.Parent.Parent.Stores.GetDrawerVisibleStore)
return function() -- Line: 3; upvalues: GetDrawerVisibleStore (val)
    return GetDrawerVisibleStore(false).setDrawerAnimating
end