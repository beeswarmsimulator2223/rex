-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FilePicker.readImageContentAsync
-- Decompile time: 0.73 ms

local AssetService = game:GetService("AssetService")
return function(a1) -- Line: 5; upvalues: AssetService (val); types: a1: userdata
    local success, err = pcall(function() -- Line: 6; upvalues: AssetService (upval), a1 (val)
        return AssetService:ReadImageContentAsync(a1)
    end)

    if success then
        return err
    end

    return nil
end