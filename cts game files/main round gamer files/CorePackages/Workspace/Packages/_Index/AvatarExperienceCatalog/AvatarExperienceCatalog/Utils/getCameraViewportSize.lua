-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Utils.getCameraViewportSize
-- Decompile time: 0.25 ms

return function() -- Line: 5
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        return CurrentCamera.ViewportSize
    end

    return nil
end