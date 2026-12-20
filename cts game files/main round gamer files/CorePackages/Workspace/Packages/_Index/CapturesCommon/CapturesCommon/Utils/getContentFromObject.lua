-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.Utils.getContentFromObject
-- Decompile time: 0.32 ms

return function(a1) -- Line: 1
    if typeof(a1) == "Object" then
        return Content.fromObject(a1)
    end

    return Content.none
end