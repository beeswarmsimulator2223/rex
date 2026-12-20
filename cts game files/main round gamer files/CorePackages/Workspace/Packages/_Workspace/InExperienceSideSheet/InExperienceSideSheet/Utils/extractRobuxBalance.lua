-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.extractRobuxBalance
-- Decompile time: 0.84 ms

return function(a1) -- Line: 1
    if typeof(a1) == "table" then
        local robux = a1.robux or a1.Robux

        if typeof(robux) == "number" then
            return robux
        end
    end

    return nil
end