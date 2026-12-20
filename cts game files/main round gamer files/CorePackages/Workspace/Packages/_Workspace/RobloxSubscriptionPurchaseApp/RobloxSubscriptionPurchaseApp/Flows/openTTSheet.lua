-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Flows.openTTSheet
-- Decompile time: 4.41 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local RobloxPlusSheetKind = require(RobloxSubscriptionPurchaseApp.Enums.RobloxPlusSheetKind)
local RobloxSubscriptionFlowCompleteReason = require(RobloxSubscriptionPurchaseApp.Enums.RobloxSubscriptionFlowCompleteReason)
local SurfaceContext = require(RobloxSubscriptionPurchaseApp.Enums.SurfaceContext)
local SurfaceName = require(RobloxSubscriptionPurchaseApp.Enums.SurfaceName)
local initiateRobloxSubscriptionPurchase = require(RobloxSubscriptionPurchaseApp.Flows.initiateRobloxSubscriptionPurchase)

return function(a1, a2, a3)
    -- Line: 13
    -- upvalues: initiateRobloxSubscriptionPurchase (val), RobloxPlusSheetKind (val)
    -- upvalues: RobloxSubscriptionFlowCompleteReason (val), SurfaceName (val), SurfaceContext (val)
    -- types: a1: function?
    return initiateRobloxSubscriptionPurchase(
        {sheetKind = RobloxPlusSheetKind.TT},
        {
            onFlowComplete = function(a1_2) -- Line: 21; upvalues: a1 (val), RobloxSubscriptionFlowCompleteReason (upval)
                if a1 and a1_2 == RobloxSubscriptionFlowCompleteReason.UpsellPurchaseSucceeded then
                    a1()
                end
            end,
        },
        nil,
        a2 or SurfaceName.TTGrantSheet,
        a3 or SurfaceContext.InApp
    )
end