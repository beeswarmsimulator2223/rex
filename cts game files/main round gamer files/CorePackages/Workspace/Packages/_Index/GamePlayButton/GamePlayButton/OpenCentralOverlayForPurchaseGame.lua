-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.OpenCentralOverlayForPurchaseGame
-- Decompile time: 0.85 ms

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay

return function(a1, a2, a3, a4, a5, a6) -- Line: 6; upvalues: SetCentralOverlay (val), CentralOverlayType (val)
    return function(a1_2)
        -- Line: 7
        -- upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), a1 (val), a2 (val), a3 (val), a4 (val)
        -- upvalues: a5 (val), a6 (val)
        a1_2:dispatch(
            (SetCentralOverlay(
                CentralOverlayType.PurchaseGame,
                {
                    universeId = a1,
                    gameName = a2,
                    price = a3,
                    productId = a4,
                    sellerId = a5,
                    pageFilter = a6,
                }
            ))
        )
    end
end