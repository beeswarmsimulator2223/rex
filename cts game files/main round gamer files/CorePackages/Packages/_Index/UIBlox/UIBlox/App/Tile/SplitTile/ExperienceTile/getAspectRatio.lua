-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.SplitTile.ExperienceTile.getAspectRatio
-- Decompile time: 0.95 ms

local AspectRatioMode = require(script.Parent.Enum.AspectRatioMode)
local u6 = {[AspectRatioMode.Wide] = 0.5625, [AspectRatioMode.Square] = 1}

return function(a1) -- Line: 14; upvalues: u6 (val)
    local v1 = u6[a1]

    if not v1 then
        error("Unkown aspect ratio " .. tostring(a1))
    end

    return v1
end