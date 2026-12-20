-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Common.fetchSduiPageOnMount
-- Decompile time: 1.94 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)

require(Parent.Signals)
require(Groups.Common.getGroupSduiPageConfig)

local refreshSduiPage = require(Groups.Common.refreshSduiPage)
local sidebarChangeCounts = require(Groups.Common.sidebarChangeCounts)

return function(a1, a2, a3, a4)
    -- Line: 16
    -- upvalues: sidebarChangeCounts (val), SduiSharedUtilities (val), refreshSduiPage (val)
    -- types: a3: number?
    local configKey = a1.configKey
    local v1 = false

    if a4 ~= nil then
        v1 = sidebarChangeCounts.missedWebViewReturn(configKey, a4(false))
    end

    if not v1
        and not sidebarChangeCounts.isOutdated(configKey)
        and not SduiSharedUtilities.getSduiApiStore().isInFlight(configKey) then
        sidebarChangeCounts.fetchCounted(a1, a2, false, a3, a4)
        return
    end

    refreshSduiPage(a1, v1, a2, a3, a4)
end