-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.EnhancedVideo.EnhancedVideo.dispatchEnhancedVideoConfig
-- Decompile time: 1.29 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
require(script.Parent.Types)

return function(a1) -- Line: 9; upvalues: ReplicatedStorage (val)
    task.spawn(function() -- Line: 10; upvalues: ReplicatedStorage (upval), a1 (val)
        local EnhancedVideoConfig = ReplicatedStorage:WaitForChild("EnhancedVideoConfig", 60)

        if EnhancedVideoConfig and EnhancedVideoConfig:IsA("BindableEvent") then
            EnhancedVideoConfig:Fire(a1)
        end
    end)
end