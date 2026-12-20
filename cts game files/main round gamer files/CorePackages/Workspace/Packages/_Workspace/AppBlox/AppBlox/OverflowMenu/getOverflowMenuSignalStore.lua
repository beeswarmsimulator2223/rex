-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.OverflowMenu.getOverflowMenuSignalStore
-- Decompile time: 0.53 ms

local AppBlox = script:FindFirstAncestor("AppBlox")
local createOverflowMenuSignalStore = require(AppBlox.OverflowMenu.createOverflowMenuSignalStore)
local u9 = nil

return function() -- Line: 8; upvalues: u9 (ref), createOverflowMenuSignalStore (val)
    if u9 == nil then
        u9 = createOverflowMenuSignalStore()
    end

    return u9
end