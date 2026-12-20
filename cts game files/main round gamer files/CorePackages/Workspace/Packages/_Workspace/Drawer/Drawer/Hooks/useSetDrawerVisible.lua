-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Drawer.Drawer.Hooks.useSetDrawerVisible
-- Decompile time: 0.36 ms

local GetDrawerVisibleStore = require(script.Parent.Parent.Stores.GetDrawerVisibleStore)
return function() -- Line: 3; upvalues: GetDrawerVisibleStore (val)
    return GetDrawerVisibleStore(false).setDrawerVisible
end