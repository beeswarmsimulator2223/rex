-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.HeliUI.Bird
-- Decompile time: 3.63 ms

local v1 = {}
local v2 = Color3.fromRGB(240, 240, 240)
local v3 = Color3.fromRGB(0, 0, 0)
local u11 = {}
local v4 = {
    z = 1,
    stroke = 4,
    span = 6,
    colour = v3,
    wing = Vector2.new(9, 4),
    fin = Vector2.new(4, 7),
}
local v5 = {
    z = 2,
    stroke = 2,
    span = 7,
    colour = v2,
    wing = Vector2.new(7, 2),
    fin = Vector2.new(2, 5),
}
u11[1] = v4
u11[2] = v5

local function bar(a1, a2, a3, a4, a5) -- Line: 39
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.fromOffset(a2.X, a2.Y)
    Frame.Position = UDim2.fromOffset(a3.X, a3.Y)
    Frame.AnchorPoint = a4
    Frame.BackgroundColor3 = a5.colour
    Frame.BorderSizePixel = 0
    Frame.ZIndex = a5.z
    Frame.Parent = a1

    return Frame
end

function v1.new(a1, a2) -- Line: 53; upvalues: u11 (val), bar (val); types: a1: userdata, a2: number?
    local Frame_2, UICorner, UIStroke, v1, v2, v3, v4
    local v5 = a2 or 1
    local Frame = Instance.new("Frame")
    Frame.Name = "Bird"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Size = UDim2.fromOffset(0, 0)
    Frame.BackgroundTransparency = 1
    Frame.Visible = false
    Frame.Parent = a1

    for i, v in ipairs(u11) do
        Frame_2 = Instance.new("Frame")
        Frame_2.Name = "ring"
        Frame_2.Size = UDim2.fromOffset(10 * v5, 10 * v5)
        Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame_2.BackgroundTransparency = 1
        Frame_2.BorderSizePixel = 0
        Frame_2.ZIndex = v.z
        Frame_2.Parent = Frame
        UICorner = Instance.new("UICorner")
        UICorner.CornerRadius = UDim.new(1, 0)
        UICorner.Parent = Frame_2
        UIStroke = Instance.new("UIStroke")
        UIStroke.Color = v.colour
        UIStroke.Thickness = v.stroke * v5
        UIStroke.Parent = Frame_2
        v1 = v.span * v5
        v4 = v.wing * v5
        v2 = v.fin * v5
        v3 = bar(Frame, v4, Vector2.new(-v1, 0), Vector2.new(1, 0.5), v)
        v3.Name = "l"
        v3 = bar(Frame, v4, Vector2.new(v1, 0), Vector2.new(0, 0.5), v)
        v3.Name = "r"
        v3 = bar(Frame, v2, Vector2.new(0, -v1), Vector2.new(0.5, 1), v)
        v3.Name = "t"
    end

    return Frame
end

return v1