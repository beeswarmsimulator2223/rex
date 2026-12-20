-- Script path: game:GetService("ReplicatedStorage").Storage2.Decors.goog.item.decor
-- Decompile time: 3.57 ms

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local PlayerGui = Players.LocalPlayer.PlayerGui
local Value = script:WaitForChild("ref").Value

if Value and Value:IsDescendantOf(workspace) then
    repeat
        task.wait(0.5)
    until Value:GetAttribute("Owner")

    for k, v in pairs(PlayerGui:GetChildren()) do
        if not v:IsA("BillboardGui") then
            if v
                and v.Name:find("decor_")
                and not Players:FindFirstChild((v.Name:split("decor_"))[2]) then
                v:Destroy()
            end
        elseif v.Name == ("decor_%*"):format((Value:GetAttribute("Owner")))
            or v
                and v.Name:find("decor_")
                    and not Players:FindFirstChild((v.Name:split("decor_"))[2]) then
            v:Destroy()
        end
    end

    local Parent = Value.Parent
    local msg = Value:WaitForChild("msg")
    local u58 = Value:WaitForChild("dialog"):Clone()
    u58.Parent = PlayerGui
    u58.Name = ("decor_%*"):format((Value:GetAttribute("Owner")))
    local u68 = 0
    local u74 = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

    function npcBubble() -- Line: 46; upvalues: msg (val), Parent (val), TweenService (val), u74 (val)
        local v1 = msg:Clone()
        local text = (v1:WaitForChild("board")):WaitForChild("text")
        local frame = text:WaitForChild("frame")
        local detail = text:WaitForChild("detail")
        local text_2 = frame:WaitForChild("text")
        v1.Enabled = true
        v1.Name = "clone"
        v1.Parent = Parent

        TweenService:Create(
            text,
            u74,
            {Size = UDim2.new(0, 80, 0, 32)}
        ):Play()

        TweenService:Create(
            text_2,
            u74,
            {TextTransparency = 0.1}
        ):Play()

        TweenService:Create(
            frame,
            u74,
            {BackgroundTransparency = 0.5}
        ):Play()

        TweenService:Create(
            detail,
            u74,
            {ImageTransparency = 0.5}
        ):Play()

        task.wait(10)
        v1:Destroy()
        task.wait(1)

        return true
    end

    u58.Enabled = true
    u58.Active = true
    local bg = u58:WaitForChild("bg")
    bg.Active = true

    ;(u58:WaitForChild("bg")).MouseButton1Click:Connect(function()
        -- Line: 77
        -- upvalues: u68 (ref), u58 (val), Value (val)
        if 11 <= tick() - u68 then
            u68 = tick()
            u58.Enabled = false

            Value:WaitForChild("sound"):Play()
            npcBubble()
            task.wait()

            u58.Enabled = true
        end
    end)
end