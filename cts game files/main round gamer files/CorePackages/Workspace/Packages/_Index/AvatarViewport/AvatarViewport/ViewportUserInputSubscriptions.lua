-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarViewport.AvatarViewport.ViewportUserInputSubscriptions
-- Decompile time: 0.58 ms

local UserInputService = game:GetService("UserInputService")
return {
    connectInputChanged = function(a1) -- Line: 5; upvalues: UserInputService (val); types: a1: function
        return UserInputService.InputChanged:Connect(a1)
    end,
    connectInputEnded = function(a1) -- Line: 11; upvalues: UserInputService (val); types: a1: function
        return UserInputService.InputEnded:Connect(a1)
    end,
}