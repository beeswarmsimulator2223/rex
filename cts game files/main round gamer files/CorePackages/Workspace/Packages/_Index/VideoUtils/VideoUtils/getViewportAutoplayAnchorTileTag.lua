-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.getViewportAutoplayAnchorTileTag
-- Decompile time: 0.45 ms

local ViewportAutoplayAnchorTileTag = require(script.Parent.ViewportAutoplayAnchorTileTag)
local u10 = game:DefineFastInt("LuaAppVideoAutoplayAnchorTileCount", 2)

return function(a1) -- Line: 8; upvalues: u10 (val), ViewportAutoplayAnchorTileTag (val); types: a1: number
    if a1 <= u10 then
        return ViewportAutoplayAnchorTileTag
    end

    return nil
end