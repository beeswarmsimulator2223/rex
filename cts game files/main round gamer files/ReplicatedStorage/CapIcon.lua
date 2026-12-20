-- Script path: game:GetService("ReplicatedStorage").CapIcon
-- Decompile time: 8.66 ms

local CollectionService = game:GetService("CollectionService")
local v1 = {}
local u9 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold)

local function smoothstep(a1) -- Line: 43
    local v1 = math.clamp(a1, 0, 1)
    return v1 * v1 * (3 - 2 * v1)
end

local function centred(a1, a2) -- Line: 48
    a1.AnchorPoint = Vector2.new(0.5, 0.5)
    a1.Position = UDim2.fromScale(0.5, 0.5)
    a1.Size = UDim2.fromScale(a2, a2)
end

local function addShadow(a1, a2) -- Line: 56
    local Frame, v1, v2, v3, v4, v5
    local v6 = 0

    for i = 1, 10 do
        v2 = (10 - i + 1) / 10
        v3 = v2 * 0.105
        v1 = math.clamp((10 - i + 0.5) / 10, 0, 1)
        v4 = 0.52 * (1 - v1 * v1 * (3 - 2 * v1))
        v5 = 1 - (1 - v4) / (1 - v6)
        v6 = v4
        v4 = math.min((1 - v2) * 1.4 * 2 + 1, 2.4)
        v2 = v3 * 2 + 0.5119453095790604
        Frame = Instance.new("Frame")
        Frame.Name = "Shadow" .. i
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.Position = UDim2.fromScale(0.5, 0.5)
        Frame.Size = UDim2.fromScale(v2, v2)
        Frame.Rotation = 45
        Frame.BackgroundColor3 = Color3.new(0, 0, 0)
        Frame.BackgroundTransparency = 1 - v5
        Frame.BorderSizePixel = 0
        Frame.ZIndex = a2 + 1
        v5 = Instance.new("UICorner")
        v5.CornerRadius = UDim.new(math.min(v3 * v4, v2 / 2) / v2, 0)
        v5.Parent = Frame
        Frame.Parent = a1
    end
end

local function fit(a1) -- Line: 84
    local Letter = a1:FindFirstChild("Letter")
    local Text = Letter and Letter:FindFirstChild("Text")
    local UIScale = Letter and Letter:FindFirstChildOfClass("UIScale")

    if Text and UIScale then
        local v1 = a1.AbsoluteSize.Y * 0.5879265091863517

        if v1 <= 0 then
            return
        end

        if v1 <= 100 then
            if UIScale.Scale ~= 1 then
                UIScale.Scale = 1
                Letter.Size = UDim2.fromScale(1, 0.5879265091863517)
            end

            Text.TextScaled = true

            return
        end

        local v2 = v1 / 100

        if 0.002 < (math.abs(UIScale.Scale - v2)) then
            UIScale.Scale = v2
            Letter.Size = UDim2.fromScale(1 / v2, 0.5879265091863517 / v2)
        end

        Text.TextScaled = false
        Text.TextSize = 100
    end
end

function v1.apply(a1, a2, a3) -- Line: 115; upvalues: addShadow (val), u9 (val), CollectionService (val)
    local v1 = a3 or {}
    local CapIcon = a1:FindFirstChild("CapIcon")

    if CapIcon then
        CapIcon:Destroy()
    end

    if a1:IsA("ImageLabel") or a1:IsA("ImageButton") then
        a1.Image = ""
    end

    local ZIndex = a1.ZIndex
    local v2 = Instance.new(if not v1.transparency then "Frame" else "CanvasGroup")
    v2.Name = "CapIcon"
    v2.BackgroundTransparency = 1
    v2.BorderSizePixel = 0
    v2.AnchorPoint = Vector2.new(0.5, 0.5)
    v2.Position = UDim2.fromScale(0.5, 0.5)
    v2.Size = UDim2.fromScale(1, 1)
    v2.ZIndex = ZIndex

    if v1.transparency then
        v2.GroupTransparency = v1.transparency
    end

    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
    UIAspectRatioConstraint.AspectRatio = 1
    UIAspectRatioConstraint.Parent = v2

    addShadow(v2, ZIndex)

    local Frame = Instance.new("Frame")
    Frame.Name = "Diamond"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    Frame.Size = UDim2.fromScale(0.5119453095790604, 0.5119453095790604)
    Frame.Rotation = 45
    Frame.BackgroundColor3 = Color3.new(1, 1, 1)
    Frame.BorderSizePixel = 0
    Frame.ZIndex = ZIndex + 2
    Frame.Parent = v2
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Name = "Progress"
    UIGradient.Rotation = -45
    UIGradient.Parent = Frame
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "Letter"
    Frame_2.BackgroundTransparency = 1
    Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_2.Position = UDim2.fromScale(0.4925, 0.4967328083989501)
    Frame_2.Size = UDim2.fromScale(1, 0.5879265091863517)
    Frame_2.ZIndex = ZIndex + 3
    local v3 = Instance.new("UIScale")
    v3.Name = "Fit"
    v3.Parent = Frame_2
    v3 = Instance.new("TextLabel")
    v3.Name = "Text"
    v3.BackgroundTransparency = 1
    v3.Size = UDim2.fromScale(1, 1)
    v3.FontFace = u9
    v3.TextScaled = true
    v3.Text = a2
    v3.TextColor3 = Color3.new(0, 0, 0)
    v3.TextTransparency = v1.letterTransparency or 0.22
    v3.ZIndex = ZIndex + 3
    v3.Parent = Frame_2
    Frame_2.Parent = v2

    CollectionService:AddTag(v2, "CapIcon")

    v2.Parent = a1

    return v2
end

function v1.setLetterTransparency(a1, a2) -- Line: 191
    local CapIcon = a1 and a1:FindFirstChild("CapIcon")
    local Letter = CapIcon
        and CapIcon:FindFirstChild("Letter") and CapIcon.Letter:FindFirstChild("Text")

    if Letter then
        Letter.TextTransparency = a2
    end
end

function v1.fill(a1, a2) -- Line: 199
    local CapIcon = a1 and a1:FindFirstChild("CapIcon")
    local Diamond = CapIcon and CapIcon:FindFirstChild("Diamond")
    local v1 = Diamond and Diamond:FindFirstChild("Progress")

    if not v1 then
        return nil
    end

    return v1, (a2 - 0.138) / 0.724
end

local u17 = false
local u21 = setmetatable(
    {},
    {__mode = "k"}
)

function v1.watch() -- Line: 212; upvalues: u17 (ref), u21 (val), fit (val), CollectionService (val)
    if u17 then
        return
    end

    u17 = true

    local function bind(a1) -- Line: 218; upvalues: u21 (upval), fit (upval)
        if not u21[a1] and a1:IsA("GuiObject") then
            u21[a1] = true
            fit(a1)
            task.defer(fit, a1)

            ;(a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                -- Line: 226
                -- upvalues: fit (upval), a1 (val)
                fit(a1)
            end)
        end
    end

    for i, j in CollectionService:GetTagged("CapIcon") do
        bind(j)
    end

    ;(CollectionService:GetInstanceAddedSignal("CapIcon")):Connect(bind)
end

return v1