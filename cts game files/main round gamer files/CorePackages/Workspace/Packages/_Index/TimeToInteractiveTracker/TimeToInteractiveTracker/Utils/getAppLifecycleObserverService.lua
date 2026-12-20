-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Utils.getAppLifecycleObserverService
-- Decompile time: 0.53 ms

return function() -- Line: 2
    local success, err = pcall(function() -- Line: 3
        return game:GetService("AppLifecycleObserverService")
    end)

    if success then
        return err
    end

    return nil
end