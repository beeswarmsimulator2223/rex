-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Capture.getCaptureMomentId
-- Decompile time: 0.60 ms

return function(a1) -- Line: 12
    if typeof(a1) ~= "table" then
        return nil
    end

    if a1.assetId ~= nil then
        return (("creation:%*"):format(a1.assetId))
    end

    if a1.LocalId ~= nil then
        return (("creation:%*"):format(a1.LocalId))
    end

    return nil
end