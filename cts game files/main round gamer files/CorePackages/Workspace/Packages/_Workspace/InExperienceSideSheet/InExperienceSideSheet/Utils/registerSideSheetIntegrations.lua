-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.registerSideSheetIntegrations
-- Decompile time: 0.93 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent

require(Parent.Chrome)

local GetIntegrationsStore = require(InExperienceSideSheet.Stores.GetIntegrationsStore)

return function(a1) -- Line: 20; upvalues: GetIntegrationsStore (val); types: a1: table
    local v1 = GetIntegrationsStore()
    v1.setUnibarIntegrations(a1.unibarIntegrations)
    v1.setAboveFoldIntegrations(a1.aboveFoldIntegrations)
    v1.setBelowFoldIntegrations(a1.belowFoldIntegrations)
    v1.setSessionActionIntegrations(a1.sessionActionIntegrations)
    v1.setScrollableContentTopWidgetIntegrations(a1.scrollableContentTopWidgetIntegrations)
    v1.setScrollableContentBottomWidgetIntegrations(a1.scrollableContentBottomWidgetIntegrations)
end