-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.canOnlyChatInRegion
-- Decompile time: 0.80 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local FFlagAEGIS2UseGuacToShowEnabledMessage = require(Parent.SharedFlags).FFlagAEGIS2UseGuacToShowEnabledMessage
local u14 = nil

if FFlagAEGIS2UseGuacToShowEnabledMessage then
    u14 = require(Parent.UniversalAppPolicy)
end

return function() -- Line: 12; upvalues: FFlagAEGIS2UseGuacToShowEnabledMessage (val), u14 (ref)
    if not FFlagAEGIS2UseGuacToShowEnabledMessage then
        return false
    end

    return u14.getAppFeaturePolicies().getInCommsRegionBubble()
end