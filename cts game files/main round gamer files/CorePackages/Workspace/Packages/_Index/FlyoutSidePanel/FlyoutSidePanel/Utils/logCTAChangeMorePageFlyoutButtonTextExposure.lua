-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Utils.logCTAChangeMorePageFlyoutButtonTextExposure
-- Decompile time: 0.89 ms

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled = (require(Parent.SharedFlags)).FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled
local FStringCTAChangeMorePageFlyoutButtonTextIxpLayer = require(FlyoutSidePanel.Flags.FStringCTAChangeMorePageFlyoutButtonTextIxpLayer)

return function(a1)
    -- Line: 10
    -- upvalues: FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled (val)
    -- upvalues: FStringCTAChangeMorePageFlyoutButtonTextIxpLayer (val)
    if not FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled then
        return
    end

    local u2 = FStringCTAChangeMorePageFlyoutButtonTextIxpLayer

    if u2 == "" then
        return
    end

    local v1 = a1

    if v1 == nil then
        if not game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then
            return
        end

        v1 = game:GetService("IXPService")
    end

    assert(v1 ~= nil, "IXPService is required to log layer exposure")

    local u23 = v1
    pcall(function() -- Line: 30; upvalues: u23 (val), u2 (val)
        u23:LogFlagLinkedUserLayerExposure(u2)
    end)
end