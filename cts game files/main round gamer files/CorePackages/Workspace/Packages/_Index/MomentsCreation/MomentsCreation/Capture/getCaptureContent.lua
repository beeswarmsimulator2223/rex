-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Capture.getCaptureContent
-- Decompile time: 0.54 ms

return function(a1) -- Line: 11
    if typeof(a1) == "table" and a1.assetId ~= nil then
        return Content.fromUri((("rbxthumb://type=Asset&id=%*&w=420&h=420"):format(a1.assetId)))
    end

    return Content.fromObject(a1)
end