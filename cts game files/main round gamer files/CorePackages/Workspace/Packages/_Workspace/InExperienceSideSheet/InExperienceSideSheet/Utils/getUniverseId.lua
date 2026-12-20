-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.getUniverseId
-- Decompile time: 0.40 ms

return function() -- Line: 1
    if 0 < game.GameId then
        return (tostring(game.GameId))
    end

    return nil
end