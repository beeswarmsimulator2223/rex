-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarMood.AvatarMoodUtils
-- Decompile time: 0.65 ms

return {
    isAnimation = function(a1) -- Line: 4; types: a1: userdata?
        local v1 = false

        if a1 ~= nil then
            v1 = a1:IsA("Animation")
        end

        return v1
    end,
    connectHumanoidAdded = function(a1, a2) -- Line: 10; types: a1: userdata, a2: function
        return a1.ChildAdded:Connect(function(a1) -- Line: 14; upvalues: a2 (val)
            if a1:IsA("Humanoid") then
                a2(a1)
            end
        end)
    end,
}