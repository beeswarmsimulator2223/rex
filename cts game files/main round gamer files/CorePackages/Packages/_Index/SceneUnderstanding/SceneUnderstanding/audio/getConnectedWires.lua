-- Script path: game:GetService("CorePackages").Packages._Index.SceneUnderstanding.SceneUnderstanding.audio.getConnectedWires
-- Decompile time: 0.45 ms

return function(a1, a2) -- Line: 1; types: a1: userdata, a2: string
    local success, err = pcall(function() -- Line: 2; upvalues: a1 (val), a2 (val)
        return a1:GetConnectedWires(a2)
    end)

    if success then
        return err
    end

    return {}
end