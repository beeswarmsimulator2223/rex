-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.flushDeferredWidgetLoaded
-- Decompile time: 1.60 ms

local getUnifiedDeferredEventStore = require(script.Parent.Store.getUnifiedDeferredEventStore)
local WIDGET_LOADED = (require(script.Parent.UnifiedEventLogEnums)).MarketplaceUnifiedAction.WIDGET_LOADED

return function() -- Line: 6; upvalues: getUnifiedDeferredEventStore (val), WIDGET_LOADED (val)
    local v1 = getUnifiedDeferredEventStore(false)
    v1.markEntered()

    for i, j in (v1.takePending(WIDGET_LOADED)) do
        j()
    end
end