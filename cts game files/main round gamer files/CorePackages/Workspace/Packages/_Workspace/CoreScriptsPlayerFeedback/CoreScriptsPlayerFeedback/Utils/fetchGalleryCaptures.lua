-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Utils.fetchGalleryCaptures
-- Decompile time: 1.34 ms

return function(a1, a2) -- Line: 8; types: a1: table?, a2: table?
    local u3 = a2

    if not u3 then
        u3 = {Enum.CaptureType.Screenshot}
    end

    local u13 = if a1 == nil then game:GetService("CaptureService") else a1
    local success, err = pcall(function() -- Line: 17; upvalues: u13 (ref), u3 (val)
        local v1, v2 = u13:ReadCapturesFromGalleryAsync(u3, false)

        if v1 == Enum.ReadCapturesFromGalleryResult.Success then
            return v2
        end

        return nil
    end)

    if success and err ~= nil then
        return err
    end

    return nil
end