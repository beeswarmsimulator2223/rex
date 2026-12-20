-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFStringPioneerLaunchPlaceId
-- Decompile time: 1.92 ms

game:DefineFastString("PioneerLaunchPlaceId", "")
return function() -- Line: 3
    local v1 = tonumber((game:GetFastString("PioneerLaunchPlaceId")))

    if v1 and not (v1 <= 0) then
        return v1
    end

    return nil
end