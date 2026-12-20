-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.AvatarSpin.Easing
-- Decompile time: 0.85 ms

return {
    smoothstep = function(a1, a2, a3) -- Line: 3; types: a1: number, a2: number, a3: number
        local v1 = math.clamp((a3 - a1) / (a2 - a1), 0, 1)
        return v1 * v1 * (3 - v1 * 2)
    end,
}