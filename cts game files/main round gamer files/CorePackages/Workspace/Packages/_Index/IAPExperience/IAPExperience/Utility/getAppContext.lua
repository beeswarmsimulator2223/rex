-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.getAppContext
-- Decompile time: 0.56 ms

return function() -- Line: 5
    if game.GameId == 0 then
        return "UA"
    end

    return "IN_EXPERIENCE"
end