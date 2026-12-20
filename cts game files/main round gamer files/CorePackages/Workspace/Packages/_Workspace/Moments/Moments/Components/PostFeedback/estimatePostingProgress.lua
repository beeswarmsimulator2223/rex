-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.estimatePostingProgress
-- Decompile time: 0.69 ms

return function(a1, a2, a3, a4) -- Line: 10; types: a1: number, a2: number, a3: number, a4: number
    local v1 = math.clamp(a4, 0, 1)

    if a3 <= 0 then
        return v1
    end

    return v1 * math.clamp((a1 - a2) / a3, 0, 1)
end