-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.getUniverseId
-- Decompile time: 0.72 ms

return function() -- Line: 3
    if 0 < game.GameId then
        return (tostring(game.GameId))
    end

    return nil
end