-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FoundationFork.TextArea.getVisibleLineCount
-- Decompile time: 0.67 ms

return function(a1, a2) -- Line: 1; types: a1: string, a2: number
    local v1 = 1

    if a1 ~= "" then
        for i in string.gmatch(a1, "\n") do
            v1 = v1 + 1
        end
    end

    return (math.clamp(v1, 1, a2))
end