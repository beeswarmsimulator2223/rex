-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.InExperienceTransferUpsellApp
-- Decompile time: 1.51 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local InExperienceRobuxTransferSubscriptionUpsell = require(CurrencyTransfers.Components.InExperienceRobuxTransferSubscriptionUpsell)
local useRobuxTransferSubscriptionUpsellListenerEffect = require(CurrencyTransfers.Hooks.useRobuxTransferSubscriptionUpsellListenerEffect)

return function()
    -- Line: 16
    -- upvalues: React (val), useRobuxTransferSubscriptionUpsellListenerEffect (val)
    -- upvalues: InExperienceRobuxTransferSubscriptionUpsell (val)
    local v1, u4 = React.useState(false)
    local v2 = React.useCallback(
        function() -- Line: 19; upvalues: u4 (val)
            u4(true)
        end,
        {}
    )
    local v3 = React.useCallback(
        function() -- Line: 23; upvalues: u4 (val)
            u4(false)
        end,
        {}
    )

    useRobuxTransferSubscriptionUpsellListenerEffect(v2)

    if not v1 then
        return nil
    end

    return React.createElement(
        "ScreenGui",
        {
            DisplayOrder = 8,
            ScreenInsets = Enum.ScreenInsets.None,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        },
        {
            SubscriptionUpsell = React.createElement(
                InExperienceRobuxTransferSubscriptionUpsell,
                {onClose = v3}
            ),
        }
    )
end