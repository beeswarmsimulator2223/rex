-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.Inputs.SightLines
-- Decompile time: 37.34 ms

local v1 = {}
local u5 = Color3.new(0, 0, 0)
local baseFov = shared.baseFov

function v1.getColor() -- Line: 8; upvalues: u5 (ref)
    return u5
end

local function GetHeightAtDistance(a1) -- Line: 12
    return a1
        * math.tan((math.asin(shared.BulletGravity * (a1 - shared.sightVal.Value * 3.57) / (shared.ShellSpeed * 3.57) ^ 2)) * 0.5)
end

local function GenerateSightLines(a1, a2) -- Line: 17
    local v1, v2
    local v3 = {}

    for i = 1, a1 do
        v2 = a2 * i
        v1 = v2
            * math.tan((math.asin(shared.BulletGravity * (v2 - shared.sightVal.Value * 3.57) / (shared.ShellSpeed * 3.57) ^ 2)) * 0.5)
            / 2
        v3[i] = (CFrame.new(0, v1, 0))
    end

    return v3
end

local function updateUIStrokeAndGradient(a1, a2) -- Line: 26
    local v1 = {
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0),
        (NumberSequenceKeypoint.new(1, 1)),
    }
    local UIGradient = a1:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient")
    UIGradient.Transparency = NumberSequence.new(v1)
    UIGradient.Rotation = a2
    v1 = a1:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke")
    v1.Transparency = 0.8
    v1.Color = Color3.fromRGB(255, 255, 255)
    v1.Parent = a1
    UIGradient.Parent = a1
    local UIGradient_2 = v1:FindFirstChildOfClass("UIGradient") or UIGradient:Clone()
    UIGradient_2.Transparency = UIGradient.Transparency
    UIGradient_2.Rotation = a2
    UIGradient_2.Parent = v1
end

local function updateMilMarkers(a1, a2, a3) -- Line: 52; upvalues: u5 (ref)
    local v1, v2, v3, v4, v5, v6, v7
    local CurrentCamera = workspace.CurrentCamera
    local u313 = a1.AbsoluteSize.X / 2
    local v8 = a1.AbsoluteSize.Y / 2

    local function milToPx(a1) -- Line: 58; upvalues: CurrentCamera (val), u313 (val)
        return CurrentCamera:WorldToViewportPoint((workspace.Camera.CFrame * (CFrame.new(math.tan(a1 / 1000) * 100, 0, -100))).Position).X
            - u313
    end

    local v9 = math.abs((CurrentCamera:WorldToViewportPoint((workspace.Camera.CFrame * (CFrame.new(0.5000041667083338, 0, -100))).Position)).X - u313)
    local v10 = 5

    if v9 < 7 then
        v10 = 10
    end

    if v9 * 2 < 7 then
        v10 = 20
    end

    local v11 = math.max(10, v10)
    local v12 = math.abs((CurrentCamera:WorldToViewportPoint((workspace.Camera.CFrame * (CFrame.new(math.tan(v11 / 1000) * 100, 0, -100))).Position)).X - u313)
    v11 = a3 * 1.4 < v12

    for i = 5, 40, 5 do
        v9 = CurrentCamera:WorldToViewportPoint((workspace.Camera.CFrame * (CFrame.new(math.tan(i / 1000) * 100, 0, -100))).Position).X
            - u313
        v2 = i % 10 == 0
        v3 = false

        if i % v10 == 0 then
            v3 = (math.abs(v9)) <= v8 * 0.98
        end

        for i2, v in ipairs({1, -1}) do
            v7 = if not (v > 0) then "L" else "R"
            v5 = "Mil" .. i .. v7
            v6 = v1:FindFirstChild(v5)

            if v3 then
                v6 = v6 or Instance.new("Frame", v1)
                v6.Name = v5
                v6.Visible = true
                v6.AnchorPoint = Vector2.new(0.5, 0.5)
                v6.BorderSizePixel = 0
                v6.BackgroundColor3 = u5
                v6.Position = UDim2.new(0.5, v9 * v, 0.5, 0)
                v6.Size = UDim2.new(0, 1, if not v2 then 0.005 else 0.01, 0)
                v5 = v6:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke", v6)
                v5.Transparency = 0.8
                v5.Color = Color3.fromRGB(255, 255, 255)

                if v2 then
                    v5 = v6:FindFirstChild("MilText") or Instance.new("TextLabel", v6)
                    v5.Name = "MilText"
                    v5.Visible = v11
                    v5.BackgroundTransparency = 1
                    v5.Text = tostring(i)
                    v5.TextColor3 = u5
                    v5.FontFace = Font.fromName("Jura", Enum.FontWeight.Bold)
                    v5.TextSize = v4
                    v5.TextStrokeTransparency = 0.8
                    v5.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
                    v5.AnchorPoint = Vector2.new(0.5, 0)
                    v5.Position = UDim2.new(0.5, 0, 1, 2)
                    v5.Size = UDim2.new(0, v4 * 2, 0, v4)
                    v5.TextXAlignment = Enum.TextXAlignment.Center
                end
            elseif v6 then
                v6.Visible = false
            end
        end
    end
end

local u13 = {4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28}
local u27 = {4, 6, 8, 12, 20, 28}

local function updateStadiaScale(a1, a2, a3) -- Line: 121; upvalues: u13 (val), u5 (ref), u27 (val)
    local handle, new_7, v1, v2, v3, v4, v5, v6, v7, v8
    local stadiaFunnel = shared.stadiaFunnel

    if stadiaFunnel == nil then
        stadiaFunnel = true
    end

    local CurrentCamera = workspace.CurrentCamera
    local u659 = a1.AbsoluteSize.X / 2
    local u664 = a1.AbsoluteSize.Y / 2
    local u668 = #u13

    local function milsToPx(a1, a2) -- Line: 129; upvalues: CurrentCamera (val), u659 (val), u664 (val)
        local v1 = CurrentCamera:WorldToViewportPoint((workspace.Camera.CFrame * (CFrame.new(math.tan(a1 / 1000) * 100, math.tan(a2 / 1000) * 100, -100))).Position)
        return v1.X - u659, v1.Y - u664
    end

    local function gapMils(a1) -- Line: 134
        return 27 / a1
    end

    local function markMils(a1) -- Line: 137; upvalues: u668 (val)
        return -36 + 26 * (a1 - 1) / (u668 - 1)
    end

    local v9 = CurrentCamera:WorldToViewportPoint((workspace.Camera.CFrame * (CFrame.new(-3.6015560066388197, -1.6001365473157954, -100))).Position)
    local v10 = v9.X - u659
    local v11 = v9.Y - u664
    local v12 = CurrentCamera:WorldToViewportPoint((workspace.Camera.CFrame * (CFrame.new(-1.0000333346667207, -1.6001365473157954, -100))).Position)
    local v13 = v12.X - u659
    local v14 = v12.Y - u664
    v14 = -16 + 27 / u13[1]
    local v15 = CurrentCamera:WorldToViewportPoint((workspace.Camera.CFrame * (CFrame.new(-3.6015560066388197, math.tan(v14 / 1000) * 100, -100))).Position)
    v9 = v15.X - u659
    v12 = v15.Y - u664
    v9 = v11 - v12
    v14 = stadiaFunnel

    if v14 then
        v14 = false

        if v9 == v9 then
            v14 = false

            if v9 >= 20 then
                v14 = -v10 <= u664 * 0.98
            end
        end
    end

    if not v14 then
        for i3, j in ipairs(a2:GetChildren()) do
            if j.Name:sub(1, 6) == "Stadia" then
                j.Visible = false
            end
        end

        return
    end

    local u696 = u5

    local function frameNamed(a1) -- Line: 156; upvalues: a2 (val), u696 (val)
        local v1 = a2:FindFirstChild(a1) or Instance.new("Frame", a2)
        v1.Name = a1
        v1.Visible = true
        v1.BorderSizePixel = 0
        v1.BackgroundColor3 = u696
        local UIStroke = v1:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke", v1)
        UIStroke.Transparency = 0.8
        UIStroke.Color = Color3.fromRGB(255, 255, 255)

        return v1
    end

    local v16 = frameNamed("StadiaBase")
    v16.AnchorPoint = Vector2.new(0, 0.5)
    v16.Position = UDim2.new(0.5, v10, 0.5, v11)
    v16.Size = UDim2.new(0, v13 - v10, 0, 1)
    local u699 = u13[1]
    local u650 = 26 / (u13[u668] - u699)

    local function xOfRange(a1) -- Line: 175; upvalues: u650 (val), u699 (val)
        return -36 + u650 * (a1 - u699)
    end

    local u613 = math.max(a1.AbsoluteSize.X, 1)
    local u621 = math.max(a1.AbsoluteSize.Y, 1)
    local v17 = #u27
    local v18 = table.create(v17)
    local v19 = a3

    for i, v in ipairs(u27) do
        local u507 = -36 + u650 * (v - u699)
        local u508 = 27 / v
        local u512 = -(27 / (v * v)) / u650
        u518, u519 = milsToPx(u507, -16 + u508)

        function handle(a1)
            -- Line: 185
            -- upvalues: milsToPx (val), u507 (val), u508 (val), u512 (val), u518 (val), u613 (val), u519 (val)
            -- upvalues: u621 (val)
            local v1, v2 = milsToPx(u507 + a1 / 3, -16 + u508 + u512 * a1 / 3)
            return UDim2.new((v1 - u518) / u613, 0, (v2 - u519) / u621, 0)
        end

        if not (i > 1) then
            v4 = UDim2.new()
        else
            v5 = -36 + u650 * (u27[i - 1] - u699) - u507
            v6, v7 = milsToPx(u507 + v5 / 3, -16 + u508 + u512 * v5 / 3)
            v4 = UDim2.new((v6 - u518) / u613, 0, (v7 - u519) / u621, 0)
                or UDim2.new()
        end

        if not (i < v17) then
            v5 = UDim2.new()
        else
            v6 = -36 + u650 * (u27[i + 1] - u699) - u507
            v7, v8 = milsToPx(u507 + v6 / 3, -16 + u508 + u512 * v6 / 3)
            v5 = UDim2.new((v7 - u518) / u613, 0, (v8 - u519) / u621, 0)
                or UDim2.new()
        end

        new_7 = Path2DControlPoint.new
        v7 = UDim2.new(0.5 + u518 / u613, 0, 0.5 + u519 / u621, 0)
        v18[i] = (new_7(v7, v4, v5))
    end

    v17 = a2:FindFirstChild("StadiaCurveHost")

    if not v17 then
        v17 = Instance.new("Frame")
        v17.Name = "StadiaCurveHost"
        v17.BackgroundTransparency = 1
        v17.BorderSizePixel = 0
        v17.AnchorPoint = Vector2.new(0.5, 0.5)
        v17.Position = UDim2.new(0.5, 0, 0.5, 0)
        v17.Size = UDim2.new(1, 0, 1, 0)
        v17.Parent = a2
    end

    v17.Visible = true
    v15 = v17:FindFirstChild("StadiaCurve") or Instance.new("Path2D", v17)
    v15.Name = "StadiaCurve"
    v15.Visible = true
    v15.ZIndex = 2
    v15.Thickness = 1
    v15.Color3 = u696

    v15:SetControlPoints(v18)

    v18 = (v13 - v10) / (u668 - 1)
    v17 = math.max(1, (math.ceil(v19 * 1.4 / (math.max(v18, 1)))))
    v18 = math.max(3, (math.floor(v19 * 0.35)))
    v15 = math.max(8, (math.floor(v19 * 0.9)))

    for i2 = 1, u668 do
        v1 = -36 + 26 * (i2 - 1) / (u668 - 1)
        v2 = CurrentCamera:WorldToViewportPoint((workspace.Camera.CFrame * (CFrame.new(math.tan(v1 / 1000) * 100, -1.6001365473157954, -100))).Position)
        v13 = v2.X - u659
        v3 = v2.Y - u664
        v1 = frameNamed("StadiaTick" .. i2)
        v1.AnchorPoint = Vector2.new(0.5, 0)
        v1.Position = UDim2.new(0.5, v13, 0.5, v11)
        v1.Size = UDim2.new(0, 1, 0, v18)
        v13 = v1:FindFirstChild("StadiaText") or Instance.new("TextLabel", v1)
        v13.Name = "StadiaText"
        v13.Visible = (i2 - 1) % v17 == 0
        v13.BackgroundTransparency = 1
        v13.Text = tostring(u13[i2])
        v13.TextColor3 = u696
        v13.FontFace = Font.fromName("Jura", Enum.FontWeight.Bold)
        v13.TextSize = v15
        v13.TextStrokeTransparency = 0.8
        v13.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
        v13.AnchorPoint = Vector2.new(0.5, 0)
        v13.Position = UDim2.new(0.5, 0, 1, 1)
        v13.Size = UDim2.new(0, v15 * 2, 0, v15)
        v13.TextXAlignment = Enum.TextXAlignment.Center
    end

    local StadiaHeight = a2:FindFirstChild("StadiaHeight") or Instance.new("TextLabel", a2)
    StadiaHeight.Name = "StadiaHeight"
    StadiaHeight.Visible = true
    StadiaHeight.BackgroundTransparency = 1
    StadiaHeight.Text = tostring(2.7)
    StadiaHeight.TextColor3 = u696
    StadiaHeight.FontFace = Font.fromName("Jura", Enum.FontWeight.Bold)
    StadiaHeight.TextSize = v15
    StadiaHeight.TextStrokeTransparency = 0.8
    StadiaHeight.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
    StadiaHeight.AnchorPoint = Vector2.new(1, 0.5)
    StadiaHeight.Position = UDim2.new(0.5, v10 - 3, 0.5, (v11 + v12) / 2)
    StadiaHeight.Size = UDim2.new(0, v15 * 2, 0, v15)
    StadiaHeight.TextXAlignment = Enum.TextXAlignment.Right
end

v1.updateStadiaScale = updateStadiaScale

local function updateSightLines(a1, a2, a3, a4)
    -- Line: 257
    -- upvalues: GenerateSightLines (val), u5 (ref), updateMilMarkers (val), updateStadiaScale (val)
    if shared.zoomed.Value and not shared.BToggle then
        local DistanceText, v1, v2, v3

        if (math.abs(workspace.CurrentCamera.FieldOfView - shared.fov)) > 0.5 then
            return
        end

        local v4 = GenerateSightLines(a3, a4)
        local v5 = a1.AbsoluteSize.Y / 2
        local v6 = v5 / 40
        local Y = a2.HorizontalFrame.AbsolutePosition.Y
        local v7 = {}

        for i, v in ipairs(a2:GetChildren()) do
            if v:IsA("Frame") and v.Name:find("Line") then
                v7[v.Name] = v
            end
        end

        local v8 = a2

        for i2, i3 in ipairs(v4) do
            v1 = "Line" .. tostring(i2)
            v2 = v7[v1] or Instance.new("Frame", v8)
            v7[v1] = nil
            v2.Name = v1
            v2.AnchorPoint = Vector2.new(0.5, 0)
            v2.BorderSizePixel = 0
            v2.BackgroundColor3 = u5
            v1 = workspace.Camera.CFrame * CFrame.new(0, -i3.Y, -178.5 * i2)
            v2.Position = UDim2.new(0.5, 0, 0.5, (workspace.CurrentCamera:WorldToViewportPoint(v1.p)).Y - v5)

            if not (0 < i2 % 2) then
                v2.Size = UDim2.new(0.01, 0, 0, 1)
                DistanceText = v2:FindFirstChild("DistanceText") or Instance.new("TextLabel", v2)
                DistanceText.Name = "DistanceText"
                DistanceText.Position = UDim2.new(-1, 0, 0, 0)
                DistanceText.Text = tostring(1 * i2)
                DistanceText.TextColor3 = u5
                DistanceText.BackgroundTransparency = 1
                DistanceText.FontFace = Font.fromName("Jura", Enum.FontWeight.Bold)
                DistanceText.TextSize = v6
                DistanceText.TextStrokeTransparency = 0.8
                DistanceText.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)

                if not ((math.abs(DistanceText.AbsolutePosition.Y - Y)) < v6 / 1.6) then
                    v2.Visible = true
                    Y = DistanceText.AbsolutePosition.Y
                else
                    v2.Visible = false
                end
            else
                v2.Size = UDim2.new(0.005, 0, 0, 1)
            end

            v3 = v2:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke", v2)
            v3.Transparency = 0.8
            v3.Color = Color3.fromRGB(255, 255, 255)
        end

        for k, j in pairs(v7) do
            j:Destroy()
        end

        updateMilMarkers(v9, v8, v6)
        updateStadiaScale(v9, v8, v6)
    end
end

function v1.setColor(a1) -- Line: 322; upvalues: u5 (ref); types: a1: userdata
    u5 = a1
end

function v1.load(a1, a2, a3, a4, a5)
    -- Line: 326
    -- upvalues: u5 (ref), baseFov (val), updateUIStrokeAndGradient (val), updateSightLines (val)
    -- types: a1: userdata, a2: userdata, a3: userdata, a4: userdata, a5: userdata
    local Children_10, Children_7, Children_8, Children_9, DistanceLabelBtn, TextLabel, ZoomUIElements, _next_4,
        _next_5, v1, v2, v3, v4
    debug.profilebegin("loadSightLines")

    local v5 = a5.Turret[a5.TurretStr.value]
    local v6 = a5.Gun[a5.GunStr.Value]

    if not v5:GetAttribute("Range") then
        if not shared.zoomed.Value then
            _next_5 = next
            Children_9, Children_10 = a1:GetChildren()

            for k, v in _next_5, Children_9, Children_10 do
                if not v:IsA("UIListLayout") and v.Name ~= "0" then
                    v:Destroy()
                end
            end
        elseif shared.BToggle then
            _next_5 = next
            Children_9, Children_10 = a1:GetChildren()

            for k2, i in _next_5, Children_9, Children_10 do
                if not i:IsA("UIListLayout") and i.Name ~= "0" then
                    i:Destroy()
                end
            end
        else
            _next_4 = next
            Children_7, Children_8 = a1:GetChildren()

            for k3, j in _next_4, Children_7, Children_8 do
                if j.Name ~= "ZoomUIElements" then
                    j:Destroy()
                end
            end

            ZoomUIElements = a1:FindFirstChild("ZoomUIElements")

            if ZoomUIElements then
                v4 = ZoomUIElements:FindFirstChild("ShellLabel")
                v3 = ZoomUIElements:FindFirstChild("VerticalFrame")
                v1 = ZoomUIElements:FindFirstChild("HorizontalFrame")

                for i2, k4 in ipairs(ZoomUIElements:GetDescendants()) do
                    if k4:IsA("TextLabel") then
                        k4.TextColor3 = u5
                    end
                end
            else
                ZoomUIElements = Instance.new("Folder")
                ZoomUIElements.Name = "ZoomUIElements"
                ZoomUIElements.Parent = a1
                v3 = Instance.new("Frame", ZoomUIElements)
                v3.Name = "VerticalFrame"
                v1 = Instance.new("Frame", ZoomUIElements)
                v1.Name = "HorizontalFrame"
                v3.SizeConstraint = Enum.SizeConstraint.RelativeYY
                v1.SizeConstraint = Enum.SizeConstraint.RelativeYY
                TextLabel = Instance.new("TextLabel")
                TextLabel.Font = Enum.Font.Jura
                TextLabel.FontFace.Bold = true
                TextLabel.BackgroundTransparency = 1
                TextLabel.TextColor3 = u5
                TextLabel.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
                TextLabel.TextStrokeTransparency = 0.8
                TextLabel.AnchorPoint = Vector2.new(0.5, 1)
                TextLabel.TextScaled = true
                TextLabel.Position = UDim2.new(0.57, 0, 0.485, 0)
                TextLabel.RichText = true
                TextLabel.Size = UDim2.new(0.06, 0, 0.02, 0)
                TextLabel.Text = math.floor(baseFov * 10 / shared.fov + 0.5) / 10 .. "x"
                TextLabel.TextXAlignment = Enum.TextXAlignment.Left
                TextLabel.Name = "Zoom"
                TextLabel.Parent = ZoomUIElements
                v2 = TextLabel:Clone()
                v2.Name = "DistanceLabel"
                v2.AnchorPoint = Vector2.new(0.5, 0)
                v2.Position = UDim2.new(0.57, 0, 0.54, 0)
                v2.Parent = ZoomUIElements
                v4 = TextLabel:Clone()
                v4.Name = "ShellLabel"
                v4.Size = UDim2.new(0.2, 0, 0.02, 0)
                v4.AnchorPoint = Vector2.new(0.5, 1)
                v4.TextXAlignment = Enum.TextXAlignment.Right
                v4.Position = UDim2.new(0.36, 0, 0.485, 0)
                v4.Parent = ZoomUIElements
            end

            v4.Text = (v6.Config.Shells[shared.SelectedShell]:GetAttribute("ShellName"))
                .. " <b>" .. shared.SelectedShell .. "</b>"
            ZoomUIElements.DistanceLabel.Text = "Offset: <b>" .. shared.sightVal.Value .. "</b>"
            DistanceLabelBtn = shared.ui.DistanceLabelBtn.DistanceLabelBtn
            DistanceLabelBtn.Visible = 0 < shared.sightVal.Value
            v3.Size = UDim2.new(0.002, 0, 1, 0)
            v3.Position = UDim2.new(0.5, 0, 0.5, 0)
            v3.BorderSizePixel = 0
            v3.BackgroundColor3 = u5
            v3.AnchorPoint = Vector2.new(0.5, 0.5)

            updateUIStrokeAndGradient(v3, 90)

            v1.Size = UDim2.new(1, 0, 0.002, 0)
            v1.Position = UDim2.new(0.5, 0, 0.5, 0)
            v1.BorderSizePixel = 0
            v1.BackgroundColor3 = u5
            v1.AnchorPoint = Vector2.new(0.5, 0.5)

            updateUIStrokeAndGradient(v1, 0)
            updateSightLines(a1, ZoomUIElements, 30, 357)
        end
    elseif shared.FCS then
        local Children_5, Children_6, _next_3
        local _next = next
        local Children, Children_2 = a1:GetChildren()

        for k8, i7 in _next, Children, Children_2 do
            if i7.Name ~= "FCS" then
                i7:Destroy()
            end
        end

        if not shared.zoomed.Value then
            _next_3 = next
            Children_5, Children_6 = a1:GetChildren()

            for k9, i8 in _next_3, Children_5, Children_6 do
                if not i8:IsA("UIListLayout") and i8.Name ~= "0" then
                    i8:Destroy()
                end
            end
        elseif shared.BToggle then
            _next_3 = next
            Children_5, Children_6 = a1:GetChildren()

            for k10, i9 in _next_3, Children_5, Children_6 do
                if not i9:IsA("UIListLayout") and i9.Name ~= "0" then
                    i9:Destroy()
                end
            end
        else
            local FCS = a1:FindFirstChild("FCS")

            if not FCS then
                local FCS_2 = game.ReplicatedStorage.VehicleModuleScripts.FCS
                local Attribute = if not shared.DefaultFCSSight then
                    v5:GetAttribute("FCSType") or nil
                else
                    not shared.DefaultFCSSight.Value and v5:GetAttribute("FCSType") or nil
                FCS = (Attribute and FCS_2:FindFirstChild(Attribute) or FCS_2.German1):Clone()
                FCS.Name = "FCS"
                FCS.Parent = a1
            end

            if FCS:FindFirstChild("ShellType") then
                FCS.ShellType.Value.Text = string.upper(shared.SelectedShell)
            end

            if FCS:FindFirstChild("ShellName") then
                FCS.ShellName.Value.Text = string.upper(v6.Config.Shells[shared.SelectedShell]:GetAttribute("ShellName"))
            end

            local Elev = FCS:FindFirstChild("Elev")

            if Elev then
                local BackgroundColor3
                local _next_2 = next
                local Children_3, Children_4 = Elev.Value.Ref:GetChildren()

                for k11, i10 in _next_2, Children_3, Children_4 do
                    BackgroundColor3 = i10.BackgroundColor3
                    i10:SetAttribute("OrigColor", BackgroundColor3)
                end

                Elev.Value.VtLinePos.Size = UDim2.new(Elev.Value.VtLinePos.Size.X.Scale, 0, math.max(-a5.Turret.AlignPartVt.HingeConstraint.LowerAngle, 0) / 180, 0)
                Elev.Value.VtLineNeg.Size = UDim2.new(Elev.Value.VtLineNeg.Size.X.Scale, 0, math.max(a5.Turret.AlignPartVt.HingeConstraint.UpperAngle, 0) / 180, 0)
            end
        end

        v1, v3 = a2, a3
    elseif not shared.zoomed.Value then
        _next_5 = next
        Children_9, Children_10 = a1:GetChildren()

        for k5, n in _next_5, Children_9, Children_10 do
            if not n:IsA("UIListLayout") and n.Name ~= "0" then
                n:Destroy()
            end
        end
    elseif shared.BToggle then
        _next_5 = next
        Children_9, Children_10 = a1:GetChildren()

        for k6, m in _next_5, Children_9, Children_10 do
            if not m:IsA("UIListLayout") and m.Name ~= "0" then
                m:Destroy()
            end
        end
    else
        _next_4 = next
        Children_7, Children_8 = a1:GetChildren()

        for k7, i5 in _next_4, Children_7, Children_8 do
            if i5.Name ~= "ZoomUIElements" then
                i5:Destroy()
            end
        end

        ZoomUIElements = a1:FindFirstChild("ZoomUIElements")

        if ZoomUIElements then
            v4 = ZoomUIElements:FindFirstChild("ShellLabel")
            v3 = ZoomUIElements:FindFirstChild("VerticalFrame")
            v1 = ZoomUIElements:FindFirstChild("HorizontalFrame")

            for i3, i6 in ipairs(ZoomUIElements:GetDescendants()) do
                if i6:IsA("TextLabel") then
                    i6.TextColor3 = u5
                end
            end
        else
            ZoomUIElements = Instance.new("Folder")
            ZoomUIElements.Name = "ZoomUIElements"
            ZoomUIElements.Parent = a1
            v3 = Instance.new("Frame", ZoomUIElements)
            v3.Name = "VerticalFrame"
            v1 = Instance.new("Frame", ZoomUIElements)
            v1.Name = "HorizontalFrame"
            v3.SizeConstraint = Enum.SizeConstraint.RelativeYY
            v1.SizeConstraint = Enum.SizeConstraint.RelativeYY
            TextLabel = Instance.new("TextLabel")
            TextLabel.Font = Enum.Font.Jura
            TextLabel.FontFace.Bold = true
            TextLabel.BackgroundTransparency = 1
            TextLabel.TextColor3 = u5
            TextLabel.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
            TextLabel.TextStrokeTransparency = 0.8
            TextLabel.AnchorPoint = Vector2.new(0.5, 1)
            TextLabel.TextScaled = true
            TextLabel.Position = UDim2.new(0.57, 0, 0.485, 0)
            TextLabel.RichText = true
            TextLabel.Size = UDim2.new(0.06, 0, 0.02, 0)
            TextLabel.Text = math.floor(baseFov * 10 / shared.fov + 0.5) / 10 .. "x"
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left
            TextLabel.Name = "Zoom"
            TextLabel.Parent = ZoomUIElements
            v2 = TextLabel:Clone()
            v2.Name = "DistanceLabel"
            v2.AnchorPoint = Vector2.new(0.5, 0)
            v2.Position = UDim2.new(0.57, 0, 0.54, 0)
            v2.Parent = ZoomUIElements
            v4 = TextLabel:Clone()
            v4.Name = "ShellLabel"
            v4.Size = UDim2.new(0.2, 0, 0.02, 0)
            v4.AnchorPoint = Vector2.new(0.5, 1)
            v4.TextXAlignment = Enum.TextXAlignment.Right
            v4.Position = UDim2.new(0.36, 0, 0.485, 0)
            v4.Parent = ZoomUIElements
        end

        v4.Text = (v6.Config.Shells[shared.SelectedShell]:GetAttribute("ShellName"))
            .. " <b>" .. shared.SelectedShell .. "</b>"
        ZoomUIElements.DistanceLabel.Text = "Offset: <b>" .. shared.sightVal.Value .. "</b>"
        DistanceLabelBtn = shared.ui.DistanceLabelBtn.DistanceLabelBtn
        DistanceLabelBtn.Visible = 0 < shared.sightVal.Value
        v3.Size = UDim2.new(0.002, 0, 1, 0)
        v3.Position = UDim2.new(0.5, 0, 0.5, 0)
        v3.BorderSizePixel = 0
        v3.BackgroundColor3 = u5
        v3.AnchorPoint = Vector2.new(0.5, 0.5)

        updateUIStrokeAndGradient(v3, 90)

        v1.Size = UDim2.new(1, 0, 0.002, 0)
        v1.Position = UDim2.new(0.5, 0, 0.5, 0)
        v1.BorderSizePixel = 0
        v1.BackgroundColor3 = u5
        v1.AnchorPoint = Vector2.new(0.5, 0.5)

        updateUIStrokeAndGradient(v1, 0)
        updateSightLines(a1, ZoomUIElements, 30, 357)
    end

    debug.profileend()

    return v1, v3
end

return v1