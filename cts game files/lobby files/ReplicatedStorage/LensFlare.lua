-- Script path: game:GetService("ReplicatedStorage").LensFlare
-- Decompile time: 28.51 ms

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local u15 = {}
u15.__index = u15
local u16 = {
    main = {image = "rbxassetid://92824539823145", aspect = 0.9518828451882845},
    main2 = {image = "rbxassetid://140264987982731", aspect = 16.770491803278688},
    move1 = {image = "rbxassetid://73449086965528", aspect = 13.246753246753247},
    move2 = {image = "rbxassetid://138978811791368", aspect = 159.33333333333334},
    rotate = {image = "rbxassetid://86591499443359", aspect = 0.9979654120040692},
}
local u22 = {}
local v1 = {
    sprite = "move1",
    axis = "x",
    offset = 1.25,
    size = 0.6,
    alpha = 0.45,
    color = Color3.fromRGB(186, 216, 255),
}
local v2 = {
    sprite = "move1",
    axis = "x",
    offset = 0.72,
    size = 0.85,
    alpha = 0.6,
    color = Color3.fromRGB(255, 234, 196),
}
u22[1] = {
    sprite = "rotate",
    enabled = false,
    offset = 0,
    size = 0.8,
    alpha = 0.85,
    spin = 2.2,
    angle = 0,
    copies = 2,
    distScale = 0.5,
}
u22[2] = {
    sprite = "rotate",
    enabled = false,
    offset = 0,
    size = 0.8,
    alpha = 0.85,
    spin = 2.2,
    angle = 60,
    copies = 2,
    distScale = 0.5,
}
u22[3] = {
    sprite = "rotate",
    enabled = false,
    offset = 0,
    size = 0.8,
    alpha = 0.85,
    spin = 2.2,
    angle = 120,
    copies = 2,
    distScale = 0.5,
}
u22[4] = {
    sprite = "rotate",
    enabled = false,
    offset = 0,
    size = 0.52,
    alpha = 0.85,
    spin = -3.4,
    angle = 30,
    copies = 2,
    distScale = 0.5,
}
u22[5] = {
    sprite = "move2",
    axis = "x",
    offset = 1.75,
    size = 1.4,
    alpha = 0.3,
}
u22[6] = v1
u22[7] = v2
u22[8] = {
    sprite = "move2",
    axis = "x",
    offset = 0.42,
    size = 1.1,
    alpha = 0.45,
}
u22[9] = {
    sprite = "main2",
    offset = 0,
    size = 2.1,
    alpha = 0.55,
    aspect = 22.64016393442623,
    distScale = 0.35,
    sizeGain = 0.35,
}
u22[10] = {
    sprite = "main",
    offset = 0,
    size = 0.17,
    alpha = 0.8,
    distScale = 1,
    sizeGain = 0.5,
}
local u43 = {}
local u44 = nil
local u45 = false
local u46 = true
local u47 = 0
local u48 = 0

local function screenSpace() -- Line: 48; upvalues: u44 (ref), Players (val), u46 (ref)
    if u44 and u44.Parent then
        return u44
    end

    local LocalPlayer = Players.LocalPlayer
    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui")
    u44 = Instance.new("ScreenGui")
    u44.Name = "LensFlareGui"
    u44.IgnoreGuiInset = true
    u44.ResetOnSpawn = false
    u44.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    u44.DisplayOrder = -1000
    u44.Enabled = u46
    u44.Parent = PlayerGui

    return u44
end

function u15.loadSpritesFrom(a1) -- Line: 66; upvalues: u16 (val)
    local v1

    if not a1 then
        return
    end

    for i, v in ipairs(a1:GetChildren()) do
        v1 = u16[v.Name]

        if v1 and v:IsA("ImageLabel") and v.Image ~= "" then
            v1.image = v.Image
        end
    end
end

function u15.setGlobalEnabled(a1) -- Line: 78; upvalues: u46 (ref), u44 (ref)
    u46 = not not a1

    if u44 then
        u44.Enabled = u46
    end
end

function u15.isGlobalEnabled() -- Line: 85; upvalues: u46 (ref)
    return u46
end

function u15.new(a1, a2)
    -- Line: 89
    -- upvalues: u15 (val), u48 (ref), u47 (ref), screenSpace (val), u22 (val), u16 (val), u43 (val), u45 (ref)
    -- upvalues: RunService (val)
    local _elements, aspect, bloom, image, v1, v2, v3
    assert(a1, "LensFlare.new needs a source")

    local v4 = a2 or {}
    local v5 = setmetatable(
        {},
        u15
    )
    v5.Source = a1
    local Color = v4.Color or Color3.fromRGB(255, 245, 222)
    v5.Color = Color
    v5.Brightness = v4.Brightness or 1
    v5.Scale = v4.Scale or 1
    v5.Glow = v4.Glow or 1
    v5.MaxDistance = v4.MaxDistance or 1200
    local FadeDistance = v4.FadeDistance or v5.MaxDistance * 0.7
    v5.FadeDistance = FadeDistance
    v5.Occlusion = v4.Occlusion ~= false
    v5.Enabled = v4.Enabled ~= false
    v5._intensity = 0
    v5._visible = 0
    v5._elements = {}
    u48 = (u48 + 0.022222222222222223) % 0.06666666666666667
    v5._nextRay = u47 + u48
    v5._rayParams = RaycastParams.new()
    v5._rayParams.FilterType = Enum.RaycastFilterType.Exclude
    v5._rayParams.IgnoreWater = true
    v5._ignore = {}

    v5:_rebuildIgnore(v4.Ignore)

    local Frame = Instance.new("Frame")
    Frame.Name = "Flare"
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.Visible = false
    Frame.Active = false
    Frame.Selectable = false
    Frame.ZIndex = 1
    Frame.Parent = screenSpace()
    v5._frame = Frame
    local Layout = v4.Layout or u22
    local v6 = 0

    for i, v in ipairs(Layout) do
        if v.enabled ~= false then
            v1 = u16[v.sprite]
            image = v1 and v1.image or v.sprite
            aspect = v.aspect or v1 and v1.aspect or 1
            v2 = v.copies or 1

            for i2 = 1, v2 do
                v6 = v6 + 1
                v1 = Instance.new("ImageLabel")
                v1.Name = ("%s_%d"):format(tostring(v.sprite), v6)
                v1.BackgroundTransparency = 1
                v1.BorderSizePixel = 0
                v1.AnchorPoint = Vector2.new(0.5, 0.5)
                v1.ScaleType = Enum.ScaleType.Stretch
                v1.Image = image
                v1.ImageTransparency = 1
                v1.Active = false
                v1.Selectable = false
                v1.ZIndex = v6
                v1.Parent = Frame
                _elements = v5._elements
                v3 = {
                    label = v1,
                    aspect = aspect,
                    offset = v.offset or 0,
                    axisX = v.axis == "x",
                    size = v.size or 0.2,
                    alpha = v.alpha or 1,
                    spin = v.spin or 0,
                    angle = v.angle or 0,
                    align = v.align or false,
                    distScale = v.distScale or 0,
                    sizeGain = v.sizeGain or 0,
                }
                bloom = v.bloom or (if (v.offset or 0) ~= 0 then 0 else 1)
                v3.bloom = bloom
                v3.color = v.color

                table.insert(_elements, v3)
            end
        end
    end

    table.insert(u43, v5)

    if not u45 then
        u45 = true
        RunService:BindToRenderStep("LensFlare", Enum.RenderPriority.Camera.Value + 5, u15._step)
    end

    return v5
end

function u15:_rebuildIgnore(a2) -- Line: 183; upvalues: Players (val)
    local v1 = {}
    local Source = self.Source

    if typeof(Source) == "Instance" then
        local v2 = Source:FindFirstAncestorWhichIsA("Model")

        if v2 == workspace then
            v2 = nil
        end

        table.insert(v1, v2 or Source)
    end

    local LocalPlayer = Players.LocalPlayer and Players.LocalPlayer.Character

    if LocalPlayer then
        table.insert(v1, LocalPlayer)
    end

    if a2 then
        for i, v in ipairs(a2) do
            table.insert(v1, v)
        end
    end

    self._ignore = v1
    self._rayParams.FilterDescendantsInstances = v1
end

function u15:_position() -- Line: 207
    local Source = self.Source
    local v1 = typeof(Source)

    if v1 == "Vector3" then
        return Source
    end

    if v1 == "function" then
        return Source()
    end

    if v1 == "Instance" then
        if Source:IsA("Attachment") then
            return Source.WorldPosition
        end

        if Source:IsA("BasePart") then
            return Source.Position
        end

        if Source:IsA("Model") then
            return Source:GetPivot().Position
        end
    end

    return nil
end

function u15.SetEnabled(a1, a2) -- Line: 226
    a1.Enabled = not not a2
end

function u15.SetColor(a1, a2) -- Line: 230
    a1.Color = a2
end

function u15.SetBrightness(a1, a2) -- Line: 234
    a1.Brightness = a2
end

function u15.SetScale(a1, a2) -- Line: 238
    a1.Scale = a2
end

function u15.SetGlow(a1, a2) -- Line: 242
    a1.Glow = a2
end

function u15.SetMaxDistance(a1, a2) -- Line: 246
    a1.MaxDistance = a2
    a1.FadeDistance = a2 * 0.7
end

function u15.SetIgnored(a1, a2) -- Line: 251
    a1:_rebuildIgnore(a2)
end

function u15:Destroy() -- Line: 255; upvalues: u43 (val), u45 (ref), RunService (val)
    for i, v in ipairs(u43) do
        if v == self then
            table.remove(u43, i)
            break
        end
    end

    if self._frame then
        self._frame:Destroy()

        self._frame = nil
    end

    self._elements = {}

    if #u43 == 0 and u45 then
        u45 = false
        RunService:UnbindFromRenderStep("LensFlare")
    end
end

function u15:_occluded(a2, a3) -- Line: 273
    local Instance_2, v1
    local v2 = a3 - a2
    local Magnitude = v2.Magnitude

    if Magnitude < 0.1 then
        return false
    end

    local Unit = v2.Unit
    local v3 = Magnitude - 0.25

    for i = 1, 4 do
        if v3 <= 0 then
            return false
        end

        v1 = workspace:Raycast(a2, Unit * v3, self._rayParams)

        if not v1 then
            return false
        end

        Instance_2 = v1.Instance

        if Instance_2:IsA("BasePart") and 0.5 < Instance_2.Transparency then
            continue
        end

        return true
    end

    return false
end

function u15:_update(a2, a3, a4, a5) -- Line: 302; upvalues: u46 (ref), u47 (ref)
    local v1
    local v2 = self.Enabled and u46 and self:_position() or nil
    local v3 = 0
    local v4 = nil
    local Magnitude = nil

    if v2 then
        local Position = a3.CFrame.Position
        Magnitude = (v2 - Position).Magnitude
        v1 = a3:WorldToViewportPoint(v2)

        if 0 < v1.Z and Magnitude < self.MaxDistance then
            local v5
            v4 = Vector2.new(v1.X, v1.Y)
            local v6 = 1

            if self.FadeDistance < Magnitude then
                v5 = math.max(self.MaxDistance - self.FadeDistance, 1)
                v6 = 1 - math.clamp((Magnitude - self.FadeDistance) / v5, 0, 1)
            end

            v5 = Vector2.new(a4.X * 0.5, a4.Y * 0.5)
            local v7 = v5 + a5
            local v8 = 1
                - math.clamp((math.max((math.abs(v4.X - v7.X)) / math.max(v5.X, 1), (math.abs(v4.Y - v7.Y)) / math.max(v5.Y, 1)) - 0.85) / 0.35, 0, 1)
            v3 = v6 * (v8 * v8 * (3 - v8 * 2))
            self._centre = v7

            if v3 > 0 then
                if not self.Occlusion then
                    self._visible = 1
                else
                    if self._nextRay <= u47 then
                        self._nextRay = u47 + 0.06666666666666667
                        self._visible = if not self:_occluded(Position, v2) then 1 else 0
                    end

                    v3 = v3 * self._visible
                end
            end
        end
    end

    v2 = if not (self._intensity < v3) then 0.1 else 0.05
    self._intensity = self._intensity
        + (v3 - self._intensity) * (1 - math.exp(-a2 / v2))
    local _frame = self._frame

    if not _frame then
        return
    end

    if not (self._intensity < 0.004) and v4 then
        local angle, label, v9, v10, v11

        if not _frame.Visible then
            _frame.Visible = true
        end

        local _intensity_2 = self._intensity
        v2 = self._centre - v4
        local v12 = math.deg((math.atan2(v2.Y, v2.X)))
        v1 = math.clamp(60 / math.max(Magnitude, 1), 0.3, 1.8)
        local v13 = a4.Y * self.Scale
        local Brightness = self.Brightness
        local Glow = self.Glow
        local Color = self.Color

        for i, v in ipairs(self._elements) do
            v9 = if not v.axisX then
                v4 + v2 * v.offset
            else
                Vector2.new(v4.X + v2.X * v.offset, v4.Y)
            v10 = v13

            if v.distScale ~= 0 then
                v10 = v10 * v1 ^ v.distScale
            end

            if v.sizeGain ~= 0 then
                v10 = v10 * (1 - v.sizeGain + v.sizeGain * _intensity_2)
            end

            if v.bloom ~= 0 and Glow ~= 1 then
                v10 = v10 * (1 + (Glow - 1) * v.bloom)
            end

            v11 = v.size * v10
            v10 = v11 / v.aspect
            angle = v.angle

            if v.spin ~= 0 then
                angle = angle + u47 * v.spin
            end

            if v.align then
                angle = angle + v12
            end

            label = v.label
            label.Position = UDim2.fromOffset(v9.X, v9.Y)
            label.Size = UDim2.fromOffset(v11, v10)
            label.Rotation = angle % 360
            label.ImageTransparency = 1
                - math.clamp(v.alpha * _intensity_2 * Brightness, 0, 1)

            if not v.color then
                label.ImageColor3 = Color
            else
                label.ImageColor3 = Color3.new(Color.R * v.color.R, Color.G * v.color.G, Color.B * v.color.B)
            end
        end

        return
    end

    if _frame.Visible then
        _frame.Visible = false
    end
end

function u15._step(a1) -- Line: 416; upvalues: u47 (ref), u44 (ref), GuiService (val), u43 (val)
    u47 = u47 + a1
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local v1 = u44

    if v1 and v1.Parent then
        local Source, v2
        local GuiInset = GuiService:GetGuiInset()
        local v3 = Vector2.new(GuiInset.X, GuiInset.Y)

        for i = #u43, 1, -1 do
            v2 = u43[i]
            Source = v2.Source

            if typeof(Source) ~= "Instance" or Source.Parent then
                v2:_update(a1, CurrentCamera, CurrentCamera.ViewportSize, v3)
            else
                v2:Destroy()
            end
        end
    end
end

local function attributeConfig(a1) -- Line: 442
    local Attribute = a1:GetAttribute("FlareColor")

    if typeof(Attribute) ~= "Color3" then
        Attribute = a1:IsA("BasePart") and a1.Color or nil
    end

    local v1 = tonumber((a1:GetAttribute("FlareMaxDistance"))) or 900
    local v2 = {
        Enabled = a1:GetAttribute("FlareEnabled") ~= false,
        Color = Attribute,
        Brightness = tonumber((a1:GetAttribute("FlareBrightness"))) or 1,
        Glow = tonumber((a1:GetAttribute("FlareGlow"))) or 1,
        Scale = tonumber((a1:GetAttribute("FlareScale"))) or 1,
        MaxDistance = v1,
    }
    local v3 = tonumber((a1:GetAttribute("FlareFadeDistance"))) or v1 * 0.7
    v2.FadeDistance = v3
    v2.Occlusion = a1:GetAttribute("FlareOcclusion") ~= false

    return v2
end

function u15.fromInstance(a1, a2) -- Line: 461; upvalues: attributeConfig (val), u15 (val)
    local function config() -- Line: 462; upvalues: attributeConfig (upval), a1 (val), a2 (val)
        local v1 = attributeConfig(a1)

        if a2 then
            for k, v in pairs(a2) do
                v1[k] = v
            end
        end

        return v1
    end

    local new = u15.new
    local v1 = attributeConfig(a1)

    if a2 then
        for k, v in pairs(a2) do
            v1[k] = v
        end
    end

    local u27 = new(a1, v1)
    local u33 = {}
    u33[1] = a1.AttributeChanged:Connect(function(a1_2)
        -- Line: 487
        -- upvalues: attributeConfig (upval), a1 (val), a2 (val), u27 (val)
        if a1_2:sub(1, 5) == "Flare" then
            local v1 = attributeConfig(a1)

            if a2 then
                for k, v in pairs(a2) do
                    v1[k] = v
                end
            end

            u27.Enabled = v1.Enabled
            local Color = v1.Color or u27.Color
            u27.Color = Color
            u27.Brightness = v1.Brightness
            u27.Glow = v1.Glow
            u27.Scale = v1.Scale
            u27.MaxDistance = v1.MaxDistance
            u27.FadeDistance = v1.FadeDistance
            u27.Occlusion = v1.Occlusion
        end
    end)

    if a1:IsA("BasePart") then
        table.insert(
            u33,
            ((a1:GetPropertyChangedSignal("Color")):Connect(function()
                -- Line: 474
                -- upvalues: attributeConfig (upval), a1 (val), a2 (val), u27 (val)
                local v1 = attributeConfig(a1)

                if a2 then
                    for k, v in pairs(a2) do
                        v1[k] = v
                    end
                end

                u27.Enabled = v1.Enabled
                local Color = v1.Color or u27.Color
                u27.Color = Color
                u27.Brightness = v1.Brightness
                u27.Glow = v1.Glow
                u27.Scale = v1.Scale
                u27.MaxDistance = v1.MaxDistance
                u27.FadeDistance = v1.FadeDistance
                u27.Occlusion = v1.Occlusion
            end))
        )
    end

    local Destroy = u27.Destroy

    function u27.Destroy(a1) -- Line: 499; upvalues: u33 (val), Destroy (val)
        for i, v in ipairs(u33) do
            v:Disconnect()
        end

        table.clear(u33)
        Destroy(a1)
    end

    return u27
end

return u15