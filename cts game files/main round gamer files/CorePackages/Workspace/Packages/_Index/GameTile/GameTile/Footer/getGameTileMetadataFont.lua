-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Footer.getGameTileMetadataFont
-- Decompile time: 0.56 ms

local Parent = script:FindFirstAncestor("GameTile").Parent
require(Parent.Foundation)

local FFlagLuaAppMigrateGameTileFixConsoleMetadataText = require(Parent.SharedFlags).FFlagLuaAppMigrateGameTileFixConsoleMetadataText

return function(a1, a2, a3, a4, a5)
    -- Line: 10
    -- upvalues: FFlagLuaAppMigrateGameTileFixConsoleMetadataText (val)
    -- types: a1: boolean?, a4: boolean?, a5: boolean?
    if a4 and a3 then
        if a5 then
            return a3.Typography.BodySmall
        end

        if FFlagLuaAppMigrateGameTileFixConsoleMetadataText and a1 == false then
            return a3.Typography.BodySmall
        end

        return a3.Typography.BodyMedium
    end

    if a1 then
        return a2.Typography.BodyLarge
    end

    return a2.Typography.CaptionMedium
end