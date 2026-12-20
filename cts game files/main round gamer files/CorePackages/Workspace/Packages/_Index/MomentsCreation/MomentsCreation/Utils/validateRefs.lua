-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.validateRefs
-- Decompile time: 0.27 ms

return function(a1) -- Line: 7; types: a1: table
    for i, j in a1 do
        if j.current == nil then
            return false
        end
    end

    return true
end