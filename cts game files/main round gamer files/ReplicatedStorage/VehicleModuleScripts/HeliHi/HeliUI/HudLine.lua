-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.HeliUI.HudLine
-- Decompile time: 2.74 ms

local u0 = {}
u0.__index = u0

function u0.new(a1, a2) -- Line: 14; upvalues: u0 (val); types: a1: userdata, a2: table?
    local v1 = setmetatable(
        {},
        u0
    )
    local v2 = a2 or {}
    v1._thickness = v2.thickness or 2
    local Frame = Instance.new("Frame")
    Frame.Name = v2.name or "HudLine"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Size = UDim2.fromOffset(0, v1._thickness)
    local color = v2.color or Color3.fromRGB(0, 255, 0)
    Frame.BackgroundColor3 = color
    Frame.BackgroundTransparency = v2.transparency or 0
    Frame.BorderSizePixel = 0
    Frame.ZIndex = v2.zIndex or 0
    Frame.Visible = false
    Frame.Parent = a1
    v1._frame = Frame

    return v1
end

function u0.Update(a1, a2, a3) -- Line: 37; types: a1: table, a2: userdata, a3: userdata
    local v1 = a3 - a2
    local Magnitude = v1.Magnitude

    if Magnitude < 1 then
        a1._frame.Visible = false
        return
    end

    local v2 = a2 + v1 * 0.5
    a1._frame.Position = UDim2.fromOffset(v2.X, v2.Y)
    a1._frame.Size = UDim2.fromOffset(Magnitude, a1._thickness)
    a1._frame.Rotation = math.deg((math.atan2(v1.Y, v1.X)))
    a1._frame.Visible = true
end

function u0.UpdateBar(a1, a2, a3, a4) -- Line: 53; types: a1: table, a2: userdata, a3: number, a4: number
    a1._frame.Position = UDim2.fromOffset(a2.X, a2.Y)
    a1._frame.Size = UDim2.fromOffset(a3, a1._thickness)
    a1._frame.Rotation = a4
    a1._frame.Visible = true
end

function u0.SetVisible(a1, a2) -- Line: 60; types: a1: table, a2: boolean
    a1._frame.Visible = a2
end

function u0.SetColor(a1, a2) -- Line: 64; types: a1: table, a2: userdata
    a1._frame.BackgroundColor3 = a2
end

function u0.GetFrame(a1) -- Line: 68
    return a1._frame
end

function u0:Destroy() -- Line: 72
    if self._frame then
        self._frame:Destroy()

        self._frame = nil
    end
end

return u0