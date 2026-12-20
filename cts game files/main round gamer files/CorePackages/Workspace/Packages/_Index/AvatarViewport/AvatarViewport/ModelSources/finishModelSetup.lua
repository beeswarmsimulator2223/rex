-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarViewport.AvatarViewport.ModelSources.finishModelSetup
-- Decompile time: 0.80 ms

require(script.Parent.Parent.Types)
return function(a1) -- Line: 5; types: a1: userdata
    a1:PivotTo((CFrame.new()))

    local HumanoidRootPart = a1:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
        a1.PrimaryPart = HumanoidRootPart
        HumanoidRootPart.Anchored = true
    end

    local Humanoid = a1:FindFirstChildOfClass("Humanoid")
    local Animator = if not Humanoid then nil else Humanoid:FindFirstChildOfClass("Animator")

    if Humanoid and not Animator then
        local Animator_2 = Instance.new("Animator")
        Animator_2.Parent = Humanoid
        Animator = Animator_2
    end

    return {model = a1, humanoid = Humanoid, animator = Animator}
end