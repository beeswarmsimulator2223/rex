-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Capture.getCaptureVideoContent
-- Decompile time: 0.68 ms

return function(a1) -- Line: 12
    if typeof(a1) == "table" and a1.assetId ~= nil then
        return Content.fromUri((("rbxassetid://%*"):format(a1.assetId)))
    end

    if typeof(a1) ~= "table" then
        local success, err = pcall(Content.fromObject, a1)

        if success then
            return err
        end
    end

    return nil
end