-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Utils.validateRefs
-- Decompile time: 0.31 ms

return function(a1) -- Line: 1; types: a1: table
    for i, j in a1 do
        if j.current == nil then
            return false
        end
    end

    return true
end