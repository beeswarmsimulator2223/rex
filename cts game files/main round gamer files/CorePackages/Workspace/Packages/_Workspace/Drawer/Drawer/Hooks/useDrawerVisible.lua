-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Drawer.Drawer.Hooks.useDrawerVisible
-- Decompile time: 0.37 ms

local GetDrawerVisibleStore = require(script.Parent.Parent.Stores.GetDrawerVisibleStore)
return function() -- Line: 3; upvalues: GetDrawerVisibleStore (val)
    return GetDrawerVisibleStore(false).useDrawerVisible()
end