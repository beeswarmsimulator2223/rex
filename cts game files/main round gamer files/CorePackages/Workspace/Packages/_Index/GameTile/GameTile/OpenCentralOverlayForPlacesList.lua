-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.OpenCentralOverlayForPlacesList
-- Decompile time: 0.68 ms

local Parent = script:FindFirstAncestor("GameTile").Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay

return function(a1, a2, a3) -- Line: 6; upvalues: SetCentralOverlay (val), CentralOverlayType (val)
    return function(a1_2)
        -- Line: 7
        -- upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), a1 (val), a2 (val), a3 (val)
        a1_2:dispatch(
            (SetCentralOverlay(
                CentralOverlayType.PlacesList,
                {game = a1, anchorSpaceSize = a2, anchorSpacePosition = a3}
            ))
        )
    end
end