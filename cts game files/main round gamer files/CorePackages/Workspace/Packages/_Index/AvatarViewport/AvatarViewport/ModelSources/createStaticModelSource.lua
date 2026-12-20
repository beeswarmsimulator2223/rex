-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarViewport.AvatarViewport.ModelSources.createStaticModelSource
-- Decompile time: 0.42 ms

require(script.Parent.Parent.Types)
return function(a1) -- Line: 7; types: a1: userdata
    return function(a1_2) -- Line: 8; upvalues: a1 (val)
        local v1 = a1:Clone()
        local Humanoid = v1:FindFirstChildOfClass("Humanoid")

        return {
            model = v1,
            humanoid = Humanoid,
            animator = if not Humanoid then nil else Humanoid:FindFirstChildOfClass("Animator"),
        }
    end
end