-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Backgrounds.previewImageRegistry
-- Decompile time: 1.05 ms

local u0 = {}
return {
    register = function(a1, a2) -- Line: 5; upvalues: u0 (ref); types: a1: string, a2: userdata
        u0[a1] = a2
    end,
    resolve = function(a1) -- Line: 9; upvalues: u0 (ref); types: a1: string
        return u0[a1]
    end,
    destroy = function(a1) -- Line: 13; upvalues: u0 (ref); types: a1: string
        local v1 = u0[a1]

        if v1 then
            u0[a1] = nil
            v1:Destroy()
        end
    end,
    clear = function() -- Line: 21; upvalues: u0 (ref)
        local v1 = u0
        u0 = {}

        for i, j in v1 do
            j:Destroy()
        end
    end,
}