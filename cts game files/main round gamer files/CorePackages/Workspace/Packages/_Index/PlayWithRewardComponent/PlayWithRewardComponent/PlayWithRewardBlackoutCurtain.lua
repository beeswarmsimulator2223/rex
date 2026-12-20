-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayWithRewardComponent.PlayWithRewardComponent.PlayWithRewardBlackoutCurtain
-- Decompile time: 1.16 ms

local CoreGui = game:GetService("CoreGui")
local v1 = {}
local u6 = nil

function v1.show() -- Line: 9; upvalues: u6 (ref), CoreGui (val)
    if u6 and u6.Parent then
        return
    end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "PlayWithRewardBlackoutCurtain"
    ScreenGui.DisplayOrder = 99
    ScreenGui.IgnoreGuiInset = true
    local Frame = Instance.new("Frame")
    Frame.Name = "BlackoutCurtainFrame"
    Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    Frame.BackgroundTransparency = 0
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.Active = true
    Frame.Parent = ScreenGui
    ScreenGui.Parent = CoreGui
    u6 = ScreenGui
end

function v1.hide() -- Line: 31; upvalues: u6 (ref)
    if u6 then
        u6:Destroy()

        u6 = nil
    end
end

return v1