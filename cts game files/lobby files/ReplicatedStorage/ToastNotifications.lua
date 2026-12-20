-- Script path: game:GetService("ReplicatedStorage").ToastNotifications
-- Decompile time: 11.94 ms

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local Debris = game:GetService("Debris")
local v1 = {}
local u21 = {}

function AnimateToast(a1, a2) -- Line: 10; upvalues: SoundService (val), TweenService (val), Debris (val), u21 (val)
    local v1
    local v2 = a2 == "open"

    if a2 == "open" then
        v1 = game.ReplicatedStorage.ToastSound:Clone()
        v1.SoundGroup = SoundService.Unaffected
        v1.Parent = a1

        v1:Play()
    end

    v1 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)
    local v3 = {TextTransparency = if not v2 then 1 else 0}
    local v4 = v2 and UDim2.new(0, 400, 0, 58) or UDim2.new(0, 0, 0, 0)
    local v5 = TweenService:Create(
        a1.IconBuffer.Icon,
        v1,
        {ImageTransparency = if not v2 then 1 else 0}
    )
    local v6 = TweenService:Create(a1.TextBuffer.Upper, v1, v3)
    local v7 = TweenService:Create(a1.TextBuffer.Lower, v1, v3)

    TweenService:Create(
        a1,
        v1,
        {ImageTransparency = 1, Size = v4}
    ):Play()

    v5:Play()
    v6:Play()
    v7:Play()

    if not v2 then
        Debris:AddItem(a1, 0.25)

        u21[a1] = nil
        v7 = {}

        for k in pairs(u21) do
            table.insert(v7, k)
        end

        table.sort(
            v7,
            function(a1, a2) -- Line: 49
                return a1.LayoutOrder < a2.LayoutOrder
            end
        )

        for i, v in ipairs(v7) do
            v.LayoutOrder = a1.LayoutOrder
        end
    end
end

function GetGui() -- Line: 57; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer
    local Toasts = (LocalPlayer:WaitForChild("PlayerGui", 5)):FindFirstChild("Toasts")
        or Instance.new("ScreenGui", LocalPlayer.PlayerGui)
    Toasts.DisplayOrder = 2147483647
    Toasts.Name = "Toasts"
    Toasts.IgnoreGuiInset = true

    if Toasts:FindFirstChild("Frame") then
        return Toasts:FindFirstChild("Frame")
    end

    local v1 = Instance.new("Frame", Toasts)
    v1.BackgroundTransparency = 1
    v1.Size = UDim2.new(0, 500, 0, 500)
    v1.AnchorPoint = Vector2.new(0.5, 1)
    v1.Position = UDim2.new(0.5, 0, 1, -100)
    local v2 = Instance.new("UIListLayout", v1)
    v2.Padding = UDim.new(0, 5)
    v2.SortOrder = Enum.SortOrder.LayoutOrder
    v2.HorizontalAlignment = Enum.HorizontalAlignment.Center
    v2.VerticalAlignment = Enum.VerticalAlignment.Bottom

    return v1
end

function v1.CreateToast(a1, a2, a3, a4, a5, a6) -- Line: 84; upvalues: Debris (val), u21 (val)
    local u10 = script.Toast:Clone()
    u10.TextBuffer.Upper.Text = not (type(a2) ~= "string") and a2:gsub("BOT__", "🤖 ") or a2
    u10.TextBuffer.Lower.Text = not (type(a3) ~= "string") and a3:gsub("BOT__", "🤖 ") or a3
    u10.IconBuffer.Icon.Image = a4
    u10.IconBuffer.Icon.ImageColor3 = a5 or Color3.fromRGB(255, 255, 255)
    u10.Name = tostring(a1)
    u10.LayoutOrder = a1
    local v1 = (GetGui()):FindFirstChild((tostring(a1)))
    local v2 = false

    if v1 then
        v2 = v1.ImageTransparency < 0.4
    end

    if v2 then
        return {
            CancelToast = empty(),
            DestroyToast = empty(),
            HideToast = empty(),
            ShowToast = empty(),
        }
    end

    Debris:AddItem(u10, a6 and a6 + 0.25 or 30)
    AnimateToast(u10, "open")

    u10.Parent = GetGui()
    task.delay(
        a6 or 30,
        function() -- Line: 106; upvalues: u10 (val)
            if u10 and u10.Parent then
                AnimateToast(u10, "close")
            end
        end
    )

    u21[u10] = true
    CheckMaxToasts()
    UpdateToastPositions()

    return {
        CancelToast = function() -- Line: 116; upvalues: u10 (val)
            AnimateToast(u10, "cancel")
        end,
        DestroyToast = function(a1) -- Line: 120; upvalues: Debris (upval), u10 (val)
            Debris:AddItem(u10, a1 + 0.25 or 0)
        end,
        HideToast = function() -- Line: 124; upvalues: u10 (val)
            u10.Visible = false
        end,
        ShowToast = function() -- Line: 128; upvalues: u10 (val)
            u10.Visible = true
        end,
    }
end

function empty() -- Line: 137
    return function() -- Line: 138
    end
end

function v1.GetToast(a1) -- Line: 141; upvalues: Debris (val)
    local u6 = GetGui():FindFirstChild(a1)

    if u6 then
        return {
            CancelToast = function() -- Line: 147; upvalues: u6 (val)
                AnimateToast(u6, "cancel")
            end,
            DestroyToast = function(a1) -- Line: 151; upvalues: Debris (upval), u6 (val)
                Debris:AddItem(u6, a1 or 0)
            end,
            HideToast = function() -- Line: 155; upvalues: u6 (val)
                u6.Visible = false
            end,
            ShowToast = function() -- Line: 159; upvalues: u6 (val)
                u6.Visible = true
            end,
        }
    end

    return {
        CancelToast = empty(),
        DestroyToast = empty(),
        HideToast = empty(),
        ShowToast = empty(),
    }
end

function v1.CancelAllToasts() -- Line: 168
    for k, v in pairs(GetGui():GetChildren()) do
        AnimateToast(v, "cancel")
    end
end

function UpdateToastPositions() -- Line: 174
    local v1 = 0

    for i, v in ipairs((GetGui():GetChildren())) do
        if v:IsA("Frame") then
            v.Position = UDim2.new(0, 0, 0, v1)
            v1 = v1 + v.Size.Y.Offset
        end
    end
end

function CheckMaxToasts() -- Line: 188
    local v1 = {}

    for i, v in ipairs((GetGui()):GetChildren()) do
        if v:IsA("ImageLabel") then
            table.insert(v1, v)
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 198
            return a1.LayoutOrder < a2.LayoutOrder
        end
    )

    while #v1 > 5 do
        AnimateToast(v1[1], "cancel")
        table.remove(v1, 1)
    end
end

return v1