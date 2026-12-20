-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.makeDefaultStickerOverlayEdit
-- Decompile time: 0.62 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Constants = require(MomentsCreation.Constants)

require(MomentsCreation.Parent.MomentsTypes)

return function() -- Line: 9; upvalues: Constants (val)
    return {
        rotation = 0,
        scale = 1,
        zIndex = 1,
        position = UDim2.fromScale(0.5, 0.5),
        stickerSize = Constants.StickerOverlay.DefaultStickerSize,
    }
end