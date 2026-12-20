-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Common.BackgroundUtils
-- Decompile time: 0.41 ms

local Constants = require(script.Parent.Constants)
local u6 = Constants.DEFAULT_BACKGROUND_ASSET_IDS[1]
local u8 = Constants.DEFAULT_BACKGROUND_ASSET_IDS[2]

return {
    getDisplayBackgroundId = function(a1, a2) -- Line: 8; upvalues: u6 (val), u8 (val); types: a1: number?, a2: string
        if a1 and a1 ~= -1 then
            return a1
        end

        if a2 == "dark" then
            return u6
        end

        return u8
    end,
}