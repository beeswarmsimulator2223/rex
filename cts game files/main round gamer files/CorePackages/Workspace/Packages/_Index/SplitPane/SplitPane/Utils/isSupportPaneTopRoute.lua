-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Utils.isSupportPaneTopRoute
-- Decompile time: 0.51 ms

local SplitPaneStore = require(script.Parent.Parent.Stores.SplitPaneStore)
return function(a1, a2) -- Line: 3; upvalues: SplitPaneStore (val); types: a1: string, a2: table?
    local v1 = SplitPaneStore.getStore().getSupportPaneTopRouteMatcher(false)
    local v2 = false

    if v1 ~= nil then
        v2 = v1(a1, a2)
    end

    return v2
end