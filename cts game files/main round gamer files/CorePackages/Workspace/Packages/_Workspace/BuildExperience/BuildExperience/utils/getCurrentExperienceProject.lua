-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.getCurrentExperienceProject
-- Decompile time: 0.53 ms

return function() -- Line: 9
    local GameId = game.GameId
    local PlaceId = game.PlaceId

    return {
        universeId = if GameId ~= 0 then GameId else nil,
        placeId = if PlaceId ~= 0 then PlaceId else nil,
    }
end