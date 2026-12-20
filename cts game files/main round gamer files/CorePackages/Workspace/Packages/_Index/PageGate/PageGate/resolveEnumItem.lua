-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PageGate.PageGate.resolveEnumItem
-- Decompile time: 0.66 ms

return function(a1, a2) -- Line: 1; types: a1: string, a2: string
    local success, err = pcall(function() -- Line: 2; upvalues: a1 (val), a2 (val)
        return Enum[a1][a2]
    end)

    if success then
        return err
    end

    return nil
end