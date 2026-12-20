-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Utils.getOnNewJoinAttempt
-- Decompile time: 0.87 ms

return function() -- Line: 2
    local success, err = pcall(function() -- Line: 3
        return game:GetService("ExperienceService").OnNewJoinAttempt
    end)

    if success then
        return err
    end

    return nil
end