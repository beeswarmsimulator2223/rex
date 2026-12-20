-- Script path: game:GetService("ReplicatedStorage").ToastNotifications
-- Decompile time: 13.44 ms

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local Debris = game:GetService("Debris")
local v1 = {}
local u21 = {}

function AnimateToast(a1, a2, a3)
    -- Line: 10
    -- upvalues: SoundService (val), TweenService (val), Debris (val), u21 (val)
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
    local v4 = if not v2 then
        UDim2.new(0, 0, 0, 0)
    else
        a3 and UDim2.new(0, GetGui().Parent.AbsoluteSize.X / 2, 0, 58)
            or UDim2.new(0, 400, 0, 58) or UDim2.new(0, 0, 0, 0)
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
    v1.Position = UDim2.new(0.5, 0, 0.965, -49)
    local v2 = Instance.new("UIListLayout", v1)
    v2.Padding = UDim.new(0, 5)
    v2.SortOrder = Enum.SortOrder.LayoutOrder
    v2.HorizontalAlignment = Enum.HorizontalAlignment.Center
    v2.VerticalAlignment = Enum.VerticalAlignment.Bottom

    return v1
end

function v1.CreateToast(a1, a2, a3, a4, a5, a6, a7) -- Line: 84; upvalues: Debris (val), u21 (val)
    local u11 = script.Toast:Clone()
    u11.TextBuffer.Upper.Text = not (type(a2) ~= "string") and a2:gsub("BOT__", "🤖 ") or a2
    u11.TextBuffer.Lower.Text = not (type(a3) ~= "string") and a3:gsub("BOT__", "🤖 ") or a3
    u11.IconBuffer.Icon.Image = a4
    u11.IconBuffer.Icon.ImageColor3 = a5 or Color3.fromRGB(255, 255, 255)
    u11.Name = tostring(a1)
    u11.LayoutOrder = a1

    if a7 then
        u11.Size = UDim2.new(0, GetGui().Parent.AbsoluteSize.X - 200, 0, 58)
    end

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

    Debris:AddItem(u11, a6 and a6 + 0.25 or 30)
    AnimateToast(u11, "open", a7)

    u11.Parent = GetGui()
    task.delay(
        a6 or 30,
        function() -- Line: 110; upvalues: u11 (val), a7 (val)
            if u11 and u11.Parent then
                AnimateToast(u11, "close", a7)
            end
        end
    )

    u21[u11] = true
    CheckMaxToasts()
    UpdateToastPositions()

    return {
        CancelToast = function() -- Line: 120; upvalues: u11 (val), a7 (val)
            AnimateToast(u11, "cancel", a7)
        end,
        DestroyToast = function(a1) -- Line: 124; upvalues: Debris (upval), u11 (val)
            Debris:AddItem(u11, a1 + 0.25 or 0)
        end,
        HideToast = function() -- Line: 128; upvalues: u11 (val)
            u11.Visible = false
        end,
        ShowToast = function() -- Line: 132; upvalues: u11 (val)
            u11.Visible = true
        end,
    }
end

function empty() -- Line: 141
    return function() -- Line: 142
    end
end

function v1.GetToast(a1) -- Line: 145; upvalues: Debris (val)
    local u6 = GetGui():FindFirstChild(a1)

    if u6 then
        return {
            CancelToast = function() -- Line: 151; upvalues: u6 (val)
                AnimateToast(u6, "cancel")
            end,
            DestroyToast = function(a1) -- Line: 155; upvalues: Debris (upval), u6 (val)
                Debris:AddItem(u6, a1 or 0)
            end,
            HideToast = function() -- Line: 159; upvalues: u6 (val)
                u6.Visible = false
            end,
            ShowToast = function() -- Line: 163; upvalues: u6 (val)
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

function v1.CancelAllToasts() -- Line: 172
    for k, v in pairs(GetGui():GetChildren()) do
        AnimateToast(v, "cancel")
    end
end

function UpdateToastPositions() -- Line: 178
    local v1 = 0

    for i, v in ipairs((GetGui():GetChildren())) do
        if v:IsA("Frame") then
            v.Position = UDim2.new(0, 0, 0, v1)
            v1 = v1 + v.Size.Y.Offset
        end
    end
end

function CheckMaxToasts() -- Line: 192
    local v1 = {}

    for i, v in ipairs((GetGui()):GetChildren()) do
        if v:IsA("ImageLabel") then
            table.insert(v1, v)
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 202
            return a1.LayoutOrder < a2.LayoutOrder
        end
    )

    while #v1 > 5 do
        AnimateToast(v1[1], "cancel")
        table.remove(v1, 1)
    end
end

return v1