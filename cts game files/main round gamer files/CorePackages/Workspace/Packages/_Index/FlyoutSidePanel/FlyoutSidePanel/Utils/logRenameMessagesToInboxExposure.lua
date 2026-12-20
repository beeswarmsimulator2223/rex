-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Utils.logRenameMessagesToInboxExposure
-- Decompile time: 0.99 ms

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local FStringRenameMessagesToInboxIxpLayer = require(FlyoutSidePanel.Flags.FStringRenameMessagesToInboxIxpLayer)
local u9 = {MorePage = {}, SidePanel = {}}

return function(a1, a2, a3)
    -- Line: 9
    -- upvalues: u9 (val), FStringRenameMessagesToInboxIxpLayer (val)
    -- types: a1: string, a2: string?, a3: userdata?
    if a2 and a2 ~= "" and not u9[a1][a2] then
        local u6 = FStringRenameMessagesToInboxIxpLayer

        if u6 == "" then
            return
        end

        if a3 == nil and not game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then
            return
        end

        local IXPService = if a3 ~= nil then a3 else game:GetService("IXPService")

        if pcall(function() -- Line: 24; upvalues: IXPService (val), u6 (val)
            IXPService:LogFlagLinkedUserLayerExposure(u6)
        end) then
            local v1 = u9[a1]
            v1[a2] = true
        end
    end
end