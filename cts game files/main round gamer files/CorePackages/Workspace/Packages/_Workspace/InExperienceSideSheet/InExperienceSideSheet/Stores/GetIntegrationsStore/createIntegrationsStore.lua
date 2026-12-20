-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Stores.GetIntegrationsStore.createIntegrationsStore
-- Decompile time: 1.49 ms

local Parent = script:FindFirstAncestor("InExperienceSideSheet").Parent
require(Parent.Chrome)

local Signals = require(Parent.Signals)

return function() -- Line: 25; upvalues: Signals (val)
    local v1, v2 = Signals.createSignal({})
    local v3, v4 = Signals.createSignal({})
    local v5, v6 = Signals.createSignal({})
    local v7, v8 = Signals.createSignal({})
    local v9, v10 = Signals.createSignal({})
    local v11, v12 = Signals.createSignal({})

    return {
        getUnibarIntegrations = v1,
        setUnibarIntegrations = v2,
        getAboveFoldIntegrations = v3,
        setAboveFoldIntegrations = v4,
        getBelowFoldIntegrations = v5,
        setBelowFoldIntegrations = v6,
        getSessionActionIntegrations = v7,
        setSessionActionIntegrations = v8,
        getScrollableContentTopWidgetIntegrations = v9,
        setScrollableContentTopWidgetIntegrations = v10,
        getScrollableContentBottomWidgetIntegrations = v11,
        setScrollableContentBottomWidgetIntegrations = v12,
    }
end