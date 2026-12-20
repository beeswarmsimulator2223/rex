-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.computeKeyboardInset
-- Decompile time: 0.47 ms

return function(a1, a2, a3, a4, a5) -- Line: 20; types: a1: boolean, a2: boolean, a3: number, a4: number, a5: number
    if a1 and a2 then
        return (math.clamp(a4 - a3, 0, a5))
    end

    return 0
end