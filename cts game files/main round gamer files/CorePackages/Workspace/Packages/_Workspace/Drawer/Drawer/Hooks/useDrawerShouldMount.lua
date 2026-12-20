-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Drawer.Drawer.Hooks.useDrawerShouldMount
-- Decompile time: 0.56 ms

local GetDrawerVisibleStore = require(script.Parent.Parent.Stores.GetDrawerVisibleStore)
return function() -- Line: 3; upvalues: GetDrawerVisibleStore (val)
    return GetDrawerVisibleStore(false).useDrawerShouldMount()
end