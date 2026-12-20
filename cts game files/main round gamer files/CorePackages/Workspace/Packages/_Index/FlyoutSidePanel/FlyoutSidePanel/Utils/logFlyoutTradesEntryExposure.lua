-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Utils.logFlyoutTradesEntryExposure
-- Decompile time: 1.14 ms

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local FFlagFlyoutTradesEntryExposureLogging = require(FlyoutSidePanel.Flags.FFlagFlyoutTradesEntryExposureLogging)
local FStringFlyoutTradesEntryIxpLayer = require(FlyoutSidePanel.Flags.FStringFlyoutTradesEntryIxpLayer)

return function(a1)
    -- Line: 7
    -- upvalues: FFlagFlyoutTradesEntryExposureLogging (val), FStringFlyoutTradesEntryIxpLayer (val)
    if not FFlagFlyoutTradesEntryExposureLogging then
        return
    end

    local u2 = FStringFlyoutTradesEntryIxpLayer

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
    pcall(function() -- Line: 27; upvalues: u23 (val), u2 (val)
        u23:LogFlagLinkedUserLayerExposure(u2)
    end)
end