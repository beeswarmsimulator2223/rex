-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.playDragToDeleteHaptic
-- Decompile time: 0.45 ms

local u0 = nil
return function() -- Line: 9; upvalues: u0 (ref)
    pcall(function() -- Line: 11; upvalues: u0 (upval)
        if u0 == nil then
            local HapticEffect = Instance.new("HapticEffect")
            HapticEffect.Type = Enum.HapticEffectType.UIClick
            HapticEffect.Position = Vector3.new(0, 0, 0)
            HapticEffect.Radius = 100
            HapticEffect.Parent = workspace
            u0 = HapticEffect
        end

        u0:Play()
    end)
end