-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiPlusEarlyAccessUpsell
-- Decompile time: 0.93 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local PlusEarlyAccessUpsellBanner = (require(Parent.GamePlayButton)).PlusEarlyAccessUpsellBanner

return React.memo(function(a1)
    -- Line: 14
    -- upvalues: React (val), PlusEarlyAccessUpsellBanner (val)
    -- types: a1: table
    if a1.universeId == nil then
        return nil
    end

    return React.createElement(
        PlusEarlyAccessUpsellBanner,
        {universeId = a1.universeId, LayoutOrder = a1.layoutOrder}
    )
end)