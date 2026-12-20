-- Script path: game:GetService("CorePackages").Packages._Index.SceneUnderstanding.SceneUnderstanding.safelyAccessProperty
-- Decompile time: 0.41 ms

return function(a1, a2, a3) -- Line: 15; types: a1: userdata, a2: string
    local success, err = pcall(function() -- Line: 16; upvalues: a1 (val), a2 (val)
        return a1[a2]
    end)

    if success then
        return err
    end

    return a3
end