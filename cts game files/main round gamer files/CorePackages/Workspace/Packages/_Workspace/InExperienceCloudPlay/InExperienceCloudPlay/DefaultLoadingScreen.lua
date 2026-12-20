-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceCloudPlay.InExperienceCloudPlay.DefaultLoadingScreen
-- Decompile time: 0.72 ms

local ReplicatedFirst = game:GetService("ReplicatedFirst")
return {
    isRemoved = function() -- Line: 4; upvalues: ReplicatedFirst (val)
        return ReplicatedFirst:IsDefaultLoadingGuiRemoved()
    end,
    subscribeRemoved = function(a1) -- Line: 8; upvalues: ReplicatedFirst (val); types: a1: function
        local u6 = ReplicatedFirst.DefaultLoadingGuiRemoved:Connect(a1)
        return function() -- Line: 10; upvalues: u6 (val)
            u6:Disconnect()
        end
    end,
}