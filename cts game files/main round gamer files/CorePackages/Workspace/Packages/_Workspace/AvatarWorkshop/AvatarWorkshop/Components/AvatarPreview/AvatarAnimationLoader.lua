-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarPreview.AvatarAnimationLoader
-- Decompile time: 0.55 ms

local InsertService = game:GetService("InsertService")
return {
    loadEmoteAnimation = function(a1) -- Line: 10; upvalues: InsertService (val)
        local success, err = pcall(function() -- Line: 11; upvalues: InsertService (upval), a1 (val)
            return InsertService:LoadAsset(a1)
        end)

        if not success then
            error(err, 0)
        end

        local Animation = err:FindFirstChildWhichIsA("Animation", true)
        local v1 = if not Animation then nil else Animation:Clone()

        err:Destroy()

        return v1
    end,
}