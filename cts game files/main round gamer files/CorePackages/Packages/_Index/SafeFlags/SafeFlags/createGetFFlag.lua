-- Script path: game:GetService("CorePackages").Packages._Index.SafeFlags.SafeFlags.createGetFFlag
-- Decompile time: 0.54 ms

return function(a1, a2) -- Line: 1; types: a1: string, a2: boolean?
    local success, err = pcall(function() -- Line: 2; upvalues: a1 (val), a2 (val)
        game:DefineFastFlag(a1, if not a2 then false else a2)
    end)

    if not success and err:match("The current thread cannot call") then
        return function() -- Line: 7; upvalues: a1 (val)
            return a1:match("^Debug") == nil
        end
    end

    return function() -- Line: 13; upvalues: a1 (val)
        return game:GetFastFlag(a1)
    end
end