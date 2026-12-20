-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaPlayback.MediaPlayback.Common.assetIdAsContent
-- Decompile time: 0.31 ms

return function(a1) -- Line: 1
    if typeof(a1) == "string" and a1:find("^.+://") then
        return a1
    end

    return (("rbxassetid://%*"):format(a1))
end