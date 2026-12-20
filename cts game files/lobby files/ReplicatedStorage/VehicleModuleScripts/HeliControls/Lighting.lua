-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliControls.Lighting
-- Decompile time: 37.03 ms

local u0 = {}
local u1 = {
    "Ambient",
    "Brightness",
    "ColorShift_Bottom",
    "ColorShift_Top",
    "EnvironmentDiffuseScale",
    "EnvironmentSpecularScale",
    "GlobalShadows",
    "OutdoorAmbient",
    "ExposureCompensation",
}
local u11 = {"Brightness", "Contrast", "Enabled", "Saturation", "TintColor"}

function u0.snapshotWorld() -- Line: 17; upvalues: u1 (val), u0 (val), u11 (val)
    for k in pairs(game.Lighting:GetAttributes()) do
        pcall(function() -- Line: 20; upvalues: k (val)
            game.Lighting:SetAttribute(k, game.Lighting[k])
        end)
    end

    for i, v in ipairs(u1) do
        pcall(function() -- Line: 26; upvalues: v (val)
            game.Lighting:SetAttribute(v, game.Lighting[v])
        end)
    end

    if u0.colorCorrection then
        for i2, i3 in ipairs(u11) do
            pcall(function() -- Line: 33; upvalues: u0 (upval), i3 (val)
                u0.colorCorrection:SetAttribute(i3, u0.colorCorrection[i3])
            end)
        end
    end
end

function u0.restoreWorld() -- Line: 40; upvalues: u0 (val)
    local _next = next
    local Attributes, Attributes_2 = game.Lighting:GetAttributes()

    for k, v in _next, Attributes, Attributes_2 do
        pcall(function() -- Line: 42; upvalues: k (val), v (val)
            game.Lighting[k] = v
        end)
    end

    if shared.GlobalShadows then
        game.Lighting.GlobalShadows = shared.GlobalShadows.Value
    end

    if u0.colorCorrection then
        local _next_2 = next
        local Attributes_3, Attributes_4 = u0.colorCorrection:GetAttributes()

        for k2, i in _next_2, Attributes_3, Attributes_4 do
            pcall(function() -- Line: 53; upvalues: u0 (upval), k2 (val), i (val)
                u0.colorCorrection[k2] = i
            end)
        end
    end
end

function u0.init(a1) -- Line: 60; upvalues: u0 (val)
    local ColorCorrection = game.Lighting:FindFirstChild("ColorCorrection")
        or Instance.new("ColorCorrectionEffect", game.Lighting)
    u0.colorCorrection = ColorCorrection
    a1.storeColorCorrection = {
        Brightness = u0.colorCorrection.Brightness,
        Contrast = u0.colorCorrection.Contrast,
        Enabled = u0.colorCorrection.Enabled,
        Saturation = u0.colorCorrection.Saturation,
        TintColor = u0.colorCorrection.TintColor,
    }

    for k, v in next, a1.storeColorCorrection do
        if not workspace:FindFirstChild("VehiclesGarage") then
            u0.colorCorrection:SetAttribute(k, v)
        end
    end

    u0.docheck = true
    u0.thermalsenabled = false
    u0.nvdenabled = false

    for k2, i in pairs(game.Lighting:GetChildren()) do
        if i:IsA("BlurEffect") and i.Name ~= "GarageBlur" and i.Name ~= "TermsBlur" then
            i:Destroy()
        end
    end

    u0.atmosphere = game.Lighting:FindFirstChildWhichIsA("Atmosphere")

    if u0.atmosphere then
        if not u0.atmosphere:GetAttribute("Density") then
            u0.atmosphere:SetAttribute("Density", u0.atmosphere.Density)
        end

        if not u0.atmosphere:GetAttribute("Color") then
            u0.atmosphere:SetAttribute("Color", u0.atmosphere.Color)
        end

        if not u0.atmosphere:GetAttribute("Decay") then
            u0.atmosphere:SetAttribute("Decay", u0.atmosphere.Decay)
        end
    end
end

local function scopeSurface() -- Line: 97
    local heliScopeSurface = shared.heliScopeSurface

    if typeof(heliScopeSurface) == "Instance" and heliScopeSurface.Parent then
        return heliScopeSurface
    end

    return nil
end

function u0.thermal_func(a1) -- Line: 103
    if a1:GetAttribute("thermal_ignore") then
        return
    end

    if a1:IsA("ImageLabel")
        and a1.Name ~= "Binocs"
        and a1.Name ~= "ScopeImg"
        and a1.Name ~= "Static1" then
        if not a1:GetAttribute("OrigColor") then
            a1:SetAttribute("OrigColor", a1.ImageColor3)
        end

        if not shared.Thermals or not shared.zoomed.Value or shared.BToggle then
            a1.ImageColor3 = a1:GetAttribute("OrigColor")
        elseif not a1.Parent:IsA("BillboardGui") or a1.Parent.AlwaysOnTop ~= true then
            a1.ImageColor3 = Color3.fromRGB(0, 0, 0)
        else
            a1.ImageColor3 = Color3.fromRGB(255, 255, 255)
        end
    end

    if a1:IsA("ParticleEmitter") or a1:IsA("Trail") or a1:IsA("Beam") then
        if not a1:GetAttribute("OrigColor") then
            a1:SetAttribute("OrigColor", a1.Color)
        end

        local Attribute = shared.Thermals
            and shared.zoomed.Value
                and not shared.BToggle
                    and ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
                        (ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))),
                    })
            or a1:GetAttribute("OrigColor")
        a1.Color = Attribute
    end
end

function u0.paintVehicleThermal(a1) -- Line: 124
    pcall(function() -- Line: 126; upvalues: a1 (val)
        local Gun, Tracks, WheelsFolder, WheelsFolder_2
        local _next = next
        local Descendants, Descendants_2 = a1:GetDescendants()

        for k, v in _next, Descendants, Descendants_2 do
            if v:GetAttribute("OriginalColor") and v:IsA("BasePart") then
                if a1:GetAttribute("heli") then
                    v.Color = Color3.fromRGB(0, 0, 0)
                elseif not a1.Hull[a1.HullStr.Value]:GetAttribute("Wheeled") then
                    Tracks = a1.Tracks

                    if v:IsDescendantOf(Tracks) then
                        v.Color = Color3.fromRGB(0, 0, 0)
                    else
                        WheelsFolder = a1.WheelsFolder

                        if v:IsDescendantOf(WheelsFolder)
                            or v.Name == "Left Track"
                            or v.Name == "Right Track" then
                            v.Color = Color3.fromRGB(0, 0, 0)
                        elseif not a1.Hull[a1.HullStr.Value]:GetAttribute("Wheeled")
                            or not a1.WheelsFolder then
                            Gun = a1.Gun

                            if v:IsDescendantOf(Gun) then
                                v.Color = Color3.fromRGB(0, 0, 0)
                            elseif v.Name == "ThermalPanel" then
                                v.Color = Color3.fromRGB(160, 160, 160)
                            elseif v.Material ~= Enum.Material.Metal then
                                v.Color = Color3.fromRGB(60, 60, 60)
                            else
                                v.Color = Color3.fromRGB(30, 30, 30)
                            end
                        else
                            WheelsFolder_2 = a1.WheelsFolder

                            if v:IsDescendantOf(WheelsFolder_2) then
                                v.Color = Color3.fromRGB(0, 0, 0)
                            else
                                Gun = a1.Gun

                                if v:IsDescendantOf(Gun) then
                                    v.Color = Color3.fromRGB(0, 0, 0)
                                elseif v.Name == "ThermalPanel" then
                                    v.Color = Color3.fromRGB(160, 160, 160)
                                elseif v.Material ~= Enum.Material.Metal then
                                    v.Color = Color3.fromRGB(60, 60, 60)
                                else
                                    v.Color = Color3.fromRGB(30, 30, 30)
                                end
                            end
                        end
                    end
                elseif not a1.Hull[a1.HullStr.Value]:GetAttribute("Wheeled")
                    or not a1.WheelsFolder then
                    Gun = a1.Gun

                    if v:IsDescendantOf(Gun) then
                        v.Color = Color3.fromRGB(0, 0, 0)
                    elseif v.Name == "ThermalPanel" then
                        v.Color = Color3.fromRGB(160, 160, 160)
                    elseif v.Material ~= Enum.Material.Metal then
                        v.Color = Color3.fromRGB(60, 60, 60)
                    else
                        v.Color = Color3.fromRGB(30, 30, 30)
                    end
                else
                    WheelsFolder_2 = a1.WheelsFolder

                    if v:IsDescendantOf(WheelsFolder_2) then
                        v.Color = Color3.fromRGB(0, 0, 0)
                    else
                        Gun = a1.Gun

                        if v:IsDescendantOf(Gun) then
                            v.Color = Color3.fromRGB(0, 0, 0)
                        elseif v.Name == "ThermalPanel" then
                            v.Color = Color3.fromRGB(160, 160, 160)
                        elseif v.Material ~= Enum.Material.Metal then
                            v.Color = Color3.fromRGB(60, 60, 60)
                        else
                            v.Color = Color3.fromRGB(30, 30, 30)
                        end
                    end
                end
            end
        end
    end)
end

function u0.armSpawnWatch() -- Line: 150; upvalues: u0 (val)
    if u0.spawnWatch then
        return
    end

    u0.spawnWatch = workspace.Vehicles.ChildAdded:Connect(function(a1) -- Line: 152; upvalues: u0 (upval)
        if not u0.thermalsenabled then
            return
        end

        u0.paintVehicleThermal(a1)

        task.delay(
            0.5,
            function() -- Line: 155; upvalues: u0 (upval), a1 (val)
                if u0.thermalsenabled then
                    u0.paintVehicleThermal(a1)

                    local _next = next
                    local Descendants, Descendants_2 = a1:GetDescendants()

                    for k, v in _next, Descendants, Descendants_2 do
                        u0.thermal_func(v)
                    end
                end
            end
        )
    end)
end

function u0.disarmSpawnWatch() -- Line: 166; upvalues: u0 (val)
    if u0.spawnWatch then
        u0.spawnWatch:Disconnect()

        u0.spawnWatch = nil
    end
end

function u0.thermal_f(a1, a2) -- Line: 173; upvalues: u0 (val)
    local v1
    local heliScopeSurface = shared.heliScopeSurface

    if not (if typeof(heliScopeSurface) ~= "Instance" then
        nil
    else
        if heliScopeSurface.Parent then heliScopeSurface else nil) then
        u0.thermalsenabled = false
        u0.disarmSpawnWatch()

        return
    end

    if not a2
        and shared.Thermals
        and shared.zoomed.Value
        and not shared.BToggle
        and not _G.controllingdrone then
        local v2, v3, v4
        u0.docheck = true
        u0.thermalsenabled = true

        if a1.chassis:GetAttribute("Dead") then
            return
        end

        local ThermalBlur = game.Lighting:FindFirstChild("ThermalBlur")
            or Instance.new("BlurEffect", game.Lighting)
        ThermalBlur.Name = "ThermalBlur"
        local v5 = v1:FindFirstChild("Static1")

        if not v5 then
            local Color_2, Descendants_7, Descendants_8, _next_5
            local _next = next
            local Descendants, Descendants_2 = workspace.Projectiles:GetDescendants()

            for k, v in _next, Descendants, Descendants_2 do
                u0.thermal_func(v)
            end

            local _next_2 = next
            local Descendants_3, Descendants_4 = workspace.Terrain:GetDescendants()

            for k2, i in _next_2, Descendants_3, Descendants_4 do
                u0.thermal_func(i)
            end

            local _next_3 = next
            local Descendants_5, Descendants_6 = workspace.Vehicles:GetDescendants()

            for k3, j in _next_3, Descendants_5, Descendants_6 do
                u0.thermal_func(j)
            end

            v5 = game.ReplicatedStorage.VehicleModuleScripts.Static1:Clone()

            if a1.thermals == 3 then
                v2 = 0.7
            elseif a1.thermals ~= 2 then
                v2 = false

                if a1.thermals == 1 then
                    v2 = 0.75
                end
            else
                v2 = 0.75
            end

            v5.ImageTransparency = v2
            v5.Parent = v1
            local _next_4 = next
            local Children, Children_2 = workspace.Vehicles:GetChildren()

            for k4, k5 in _next_4, Children, Children_2 do
                u0.paintVehicleThermal(k5)
            end

            u0.armSpawnWatch()

            for k6, n in pairs(workspace.Drones:GetChildren()) do
                _next_5 = next
                Descendants_7, Descendants_8 = n:GetDescendants()

                for k7, m in _next_5, Descendants_7, Descendants_8 do
                    if m:IsA("BasePart") and not m:GetAttribute("OriginalColor") then
                        Color_2 = m.Color
                        m:SetAttribute("OriginalColor", Color_2)
                    end

                    if m:GetAttribute("OriginalColor") and m:IsA("BasePart") then
                        if m.Material ~= Enum.Material.Metal then
                            m.Color = Color3.fromRGB(60, 60, 60)
                        else
                            m.Color = Color3.fromRGB(30, 30, 30)
                        end
                    end
                end
            end

            if typeof(shared.scopeBlack) == "Instance" then
                shared.scopeBlack.Color = Color3.fromRGB(255, 255, 255)
            end

            if shared.heliScopeImg then
                shared.heliScopeImg.ImageColor3 = Color3.fromRGB(255, 255, 255)
            end

            if a1.thermals == 3 then
                v2 = 4
            elseif a1.thermals ~= 2 then
                v2 = false

                if a1.thermals == 1 then
                    v2 = 8
                end
            else
                v2 = 6
            end

            a1.blurSizeBase = v2
            ThermalBlur.Enabled = true

            u0.atmosphere:SetAttribute("Density", u0.atmosphere.Density)
            u0.atmosphere:SetAttribute("Color", u0.atmosphere.Color)
            u0.atmosphere:SetAttribute("Decay", u0.atmosphere.Decay)
            u0.snapshotWorld()

            u0.atmosphere.Density = u0.atmosphere:GetAttribute("Density") / 4
            u0.atmosphere.Color = Color3.fromRGB(255, 255, 255)
            u0.atmosphere.Decay = Color3.fromRGB(255, 255, 255)
        end

        game.Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        game.Lighting.Brightness = 0
        game.Lighting.ColorShift_Bottom = Color3.fromRGB(0, 0, 0)
        game.Lighting.ColorShift_Top = Color3.fromRGB(0, 0, 0)
        game.Lighting.EnvironmentDiffuseScale = 0
        game.Lighting.EnvironmentSpecularScale = 0
        game.Lighting.GlobalShadows = false
        game.Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
        game.Lighting.ExposureCompensation = 1

        if a1.thermals == 3 then
            v2 = 4
        elseif a1.thermals ~= 2 then
            v2 = false

            if a1.thermals == 1 then
                v2 = 8
            end
        else
            v2 = 6
        end

        a1.blurSizeBase = v2
        local colorCorrection = u0.colorCorrection

        if a1.thermals == 3 then
            v3 = -0.1
        elseif a1.thermals ~= 2 then
            v3 = false

            if a1.thermals == 1 then
                v3 = -0.1
            end
        else
            v3 = -0.1
        end

        colorCorrection.Brightness = v3
        local colorCorrection_2 = u0.colorCorrection
        local Attribute = a1.opticsModel:GetAttribute("ThermalsContrast")

        if not Attribute then
            if a1.thermals == 3 then
                Attribute = -3
            elseif a1.thermals ~= 2 then
                Attribute = false

                if a1.thermals == 1 then
                    Attribute = -3
                end
            else
                Attribute = -3
            end
        end

        colorCorrection_2.Contrast = Attribute
        u0.colorCorrection.Enabled = true
        u0.colorCorrection.Saturation = -1
        local colorCorrection_3 = u0.colorCorrection
        local Attribute_2 = a1.opticsModel:GetAttribute("ThermalsColor")
            or Color3.fromRGB(255, 255, 255)
        colorCorrection_3.TintColor = Attribute_2

        if game.Lighting:FindFirstChildWhichIsA("SunRaysEffect") then
            local SunRaysEffect = game.Lighting:FindFirstChildWhichIsA("SunRaysEffect")
            SunRaysEffect.Enabled = false
        end

        ThermalBlur.Size = (a1.blurSizeBase or 8)
            * (shared.baseFov / a1.camera.DiagonalFieldOfView) ^ 0.05
        local v6 = workspace.CurrentCamera.ViewportSize.Y / 2160

        if a1.thermals == 3 then
            v4 = 1200
        elseif a1.thermals ~= 2 then
            v4 = false

            if a1.thermals == 1 then
                v4 = 800
            end
        else
            v4 = 900
        end

        v2 = v4 * shared.baseFov / a1.camera.FieldOfView * v6

        if a1.thermals == 3 then
            v3 = 0.7
        elseif a1.thermals ~= 2 then
            v3 = false

            if a1.thermals == 1 then
                v3 = 0.75
            end
        else
            v3 = 0.75
        end

        v5.ImageTransparency = v3
        v5.TileSize = UDim2.new(math.random(400, 600) / v2, 0, math.random(400, 600) / v2, 0)

        return
    end

    u0.thermalsenabled = false
    u0.disarmSpawnWatch()

    local Static1 = v1:FindFirstChild("Static1")

    if Static1 then
        local Descendants_17, Descendants_18, _next_10
        local _next_6 = next
        local Descendants_9, Descendants_10 = workspace.Projectiles:GetDescendants()

        for k8, i5 in _next_6, Descendants_9, Descendants_10 do
            u0.thermal_func(i5)
        end

        local _next_7 = next
        local Descendants_11, Descendants_12 = workspace.Terrain:GetDescendants()

        for k9, i6 in _next_7, Descendants_11, Descendants_12 do
            u0.thermal_func(i6)
        end

        local _next_8 = next
        local Descendants_13, Descendants_14 = workspace.Vehicles:GetDescendants()

        for k10, i7 in _next_8, Descendants_13, Descendants_14 do
            u0.thermal_func(i7)
        end

        Static1:Destroy()

        local _next_9 = next
        local Descendants_15, Descendants_16 = workspace.Vehicles:GetDescendants()

        for k11, i8 in _next_9, Descendants_15, Descendants_16 do
            if i8:GetAttribute("OriginalColor") then
                i8.Color = i8:GetAttribute("OriginalColor")
            end
        end

        for k12, i9 in pairs(workspace.Drones:GetChildren()) do
            _next_10 = next
            Descendants_17, Descendants_18 = i9:GetDescendants()

            for k13, i10 in _next_10, Descendants_17, Descendants_18 do
                if i10:GetAttribute("OriginalColor") and i10:IsA("BasePart") then
                    i10.Color = i10:GetAttribute("OriginalColor")
                end
            end
        end

        if not u0.nvdApplied then
            u0.restoreWorld()

            if game.Lighting:FindFirstChild("ThermalBlur") then
                game.Lighting:FindFirstChild("ThermalBlur"):Destroy()
            end

            if game.Lighting:FindFirstChildWhichIsA("SunRaysEffect") then
                local SunRaysEffect_2 = game.Lighting:FindFirstChildWhichIsA("SunRaysEffect")
                SunRaysEffect_2.Enabled = true
            end

            if typeof(shared.scopeBlack) == "Instance" then
                shared.scopeBlack.Color = Color3.fromRGB(0, 0, 0)
            end

            if shared.heliScopeImg then
                shared.heliScopeImg.ImageColor3 = Color3.fromRGB(0, 0, 0)
            end

            u0.atmosphere.Density = u0.atmosphere:GetAttribute("Density")
            u0.atmosphere.Color = u0.atmosphere:GetAttribute("Color")
            u0.atmosphere.Decay = u0.atmosphere:GetAttribute("Decay")
        end
    end
end

u0.nvdSentinel = "Static1NVD"

local function nvdHost(a1) -- Line: 336
    if shared.zoomed.Value then
        local heliScopeSurface = shared.heliScopeSurface

        if typeof(heliScopeSurface) == "Instance" and heliScopeSurface.Parent then
            return heliScopeSurface
        end

        return nil
    end

    local player = a1.player and a1.player:FindFirstChildOfClass("PlayerGui")

    if not player then
        return nil
    end

    local NVDOverlay = player:FindFirstChild("NVDOverlay")

    if not NVDOverlay then
        NVDOverlay = Instance.new("ScreenGui")
        NVDOverlay.Name = "NVDOverlay"
        NVDOverlay.ResetOnSpawn = false
        NVDOverlay.IgnoreGuiInset = true
        NVDOverlay.DisplayOrder = -1
        NVDOverlay.Parent = player
    end

    return NVDOverlay
end

local function fitOverlay(a1) -- Line: 354
    a1.AnchorPoint = Vector2.zero
    a1.Position = UDim2.fromScale(0, 0)
    a1.Size = UDim2.fromScale(1, 1)
    a1.BackgroundTransparency = 1
    a1.BorderSizePixel = 0
    a1.ScaleType = Enum.ScaleType.Tile
    a1.ZIndex = 0
end

local function clearNvdOverlay(a1) -- Line: 365; upvalues: u0 (val)
    local heliScopeSurface = shared.heliScopeSurface
    local v1 = if typeof(heliScopeSurface) ~= "Instance" then
        nil
    else
        if heliScopeSurface.Parent then heliScopeSurface else nil

    if v1 then
        local v2 = v1:FindFirstChild(u0.nvdSentinel)

        if v2 then
            v2:Destroy()
        end
    end

    local player = a1.player and a1.player:FindFirstChildOfClass("PlayerGui")
    local NVDOverlay = player and player:FindFirstChild("NVDOverlay")

    if NVDOverlay then
        v1 = NVDOverlay:FindFirstChild(u0.nvdSentinel)

        if v1 then
            v1:Destroy()
        end
    end
end

local function nvdAllowed(a1) -- Line: 379
    if not shared.NightVision or shared.BToggle then
        return false
    end

    if shared.zoomed.Value then
        return not a1.hasthermals
    end

    return a1.thirdpersonnvd == true
end

function u0.nvd_f(a1, a2) -- Line: 388; upvalues: u0 (val), nvdHost (val), clearNvdOverlay (val)
    if not a2
        and (if shared.NightVision then
            if not shared.BToggle then
                if not shared.zoomed.Value then
                    a1.thirdpersonnvd == true
                else
                    not a1.hasthermals
            else
                false
        else
            false) then
        local v1, v2, v3
        u0.docheck = true
        u0.nvdenabled = true

        if a1.chassis:GetAttribute("Dead") then
            return
        end

        local ThermalBlur = game.Lighting:FindFirstChild("ThermalBlur")
            or Instance.new("BlurEffect", game.Lighting)
        ThermalBlur.Name = "ThermalBlur"
        local v4 = nvdHost(a1)

        if not v4 then
            return
        end

        local v5 = v4:FindFirstChild(u0.nvdSentinel)
        local v6 = not u0.nvdApplied

        if not v5 then
            clearNvdOverlay(a1)

            v5 = game.ReplicatedStorage.VehicleModuleScripts.Static1:Clone()
            v5.Name = u0.nvdSentinel

            if a1.nightvision == 3 then
                v1 = 0.7
            elseif a1.nightvision ~= 2 then
                v1 = false

                if a1.nightvision == 1 then
                    v1 = 0.75
                end
            else
                v1 = 0.75
            end

            v5.ImageTransparency = v1
            v5.AnchorPoint = Vector2.zero
            v5.Position = UDim2.fromScale(0, 0)
            v5.Size = UDim2.fromScale(1, 1)
            v5.BackgroundTransparency = 1
            v5.BorderSizePixel = 0
            v5.ScaleType = Enum.ScaleType.Tile
            v5.ZIndex = 0
            v5.Parent = v4
        end

        if v6 then
            local chassis
            u0.nvdApplied = true

            for k, v in pairs(workspace.Vehicles:GetDescendants()) do
                if v:IsA("Beam") and v.Name == "IRBeam" then
                    chassis = a1.chassis

                    if not v:IsDescendantOf(chassis) then
                        v.Enabled = true
                    end
                end
            end

            if a1.nightvision == 3 then
                v1 = 1
            elseif a1.nightvision ~= 2 then
                v1 = false

                if a1.nightvision == 1 then
                    v1 = 5
                end
            else
                v1 = 3
            end

            a1.blurSizeBase = v1
            ThermalBlur.Enabled = false

            u0.atmosphere:SetAttribute("Density", u0.atmosphere.Density)
            u0.atmosphere:SetAttribute("Color", u0.atmosphere.Color)
            u0.atmosphere:SetAttribute("Decay", u0.atmosphere.Decay)
            u0.atmosphere:SetAttribute("Offset", u0.atmosphere.Offset)
            u0.snapshotWorld()

            u0.atmosphere.Density = u0.atmosphere:GetAttribute("Density") / 1.1
            u0.atmosphere.Color = Color3.fromRGB(24, 24, 24)
            u0.atmosphere.Decay = Color3.fromRGB(0, 0, 0)
            u0.atmosphere.Offset = 1
        end

        game.Lighting.Ambient = Color3.fromRGB(0, 0, 0)
        game.Lighting.Brightness = 10
        game.Lighting.ColorShift_Bottom = Color3.fromRGB(255, 255, 255)
        game.Lighting.ColorShift_Top = Color3.fromRGB(0, 0, 0)
        game.Lighting.EnvironmentDiffuseScale = 1
        game.Lighting.EnvironmentSpecularScale = 0
        game.Lighting.GlobalShadows = false
        game.Lighting.OutdoorAmbient = Color3.fromRGB(0, 0, 0)
        game.Lighting.ExposureCompensation = 1.34
        local colorCorrection = u0.colorCorrection

        if a1.nightvision == 3 then
            v2 = 1.5
        elseif a1.nightvision ~= 2 then
            v2 = false

            if a1.nightvision == 1 then
                v2 = 1.5
            end
        else
            v2 = 1.5
        end

        colorCorrection.Brightness = v2
        local colorCorrection_2 = u0.colorCorrection
        local Attribute = a1.opticsModel:GetAttribute("NightVisionContrast")

        if not Attribute then
            if a1.nightvision == 3 then
                Attribute = 7
            elseif a1.nightvision ~= 2 then
                Attribute = false

                if a1.nightvision == 1 then
                    Attribute = 7
                end
            else
                Attribute = 7
            end
        end

        colorCorrection_2.Contrast = Attribute
        u0.colorCorrection.Enabled = true
        u0.colorCorrection.Saturation = -1
        local colorCorrection_3 = u0.colorCorrection
        local Attribute_2 = a1.opticsModel:GetAttribute("NightVisionColor")
            or Color3.fromRGB(100, 115, 73)
        colorCorrection_3.TintColor = Attribute_2

        if game.Lighting:FindFirstChildWhichIsA("SunRaysEffect") then
            local SunRaysEffect = game.Lighting:FindFirstChildWhichIsA("SunRaysEffect")
            SunRaysEffect.Enabled = true
        end

        v6 = workspace.CurrentCamera.ViewportSize.Y / 2160

        if a1.nightvision == 3 then
            v3 = 2500
        elseif a1.nightvision ~= 2 then
            v3 = false

            if a1.nightvision == 1 then
                v3 = 1700
            end
        else
            v3 = 1900
        end

        v4 = v3 * shared.baseFov / a1.camera.FieldOfView * v6
        v5.TileSize = UDim2.new(math.random(400, 600) / v4, 0, math.random(400, 600) / v4, 0)
        ThermalBlur.Size = a1.blurSizeBase
            * (shared.baseFov / a1.camera.DiagonalFieldOfView) ^ 0.05

        return
    end

    u0.nvdenabled = false

    if u0.nvdApplied then
        u0.nvdApplied = false
        clearNvdOverlay(a1)

        for k2, i in pairs(workspace.Vehicles:GetDescendants()) do
            if i:IsA("Beam") and i.Name == "IRBeam" then
                i.Enabled = false
            end
        end

        if not u0.thermalsenabled then
            u0.restoreWorld()

            if game.Lighting:FindFirstChild("ThermalBlur") then
                game.Lighting:FindFirstChild("ThermalBlur"):Destroy()
            end

            if game.Lighting:FindFirstChildWhichIsA("SunRaysEffect") then
                local SunRaysEffect_2 = game.Lighting:FindFirstChildWhichIsA("SunRaysEffect")
                SunRaysEffect_2.Enabled = true
            end

            if typeof(shared.scopeBlack) == "Instance" then
                shared.scopeBlack.Color = Color3.fromRGB(0, 0, 0)
            end

            if shared.heliScopeImg then
                shared.heliScopeImg.ImageColor3 = Color3.fromRGB(0, 0, 0)
            end

            u0.atmosphere.Density = u0.atmosphere:GetAttribute("Density")
            u0.atmosphere.Color = u0.atmosphere:GetAttribute("Color")
            u0.atmosphere.Decay = u0.atmosphere:GetAttribute("Decay")

            if u0.atmosphere:GetAttribute("Offset") ~= nil then
                u0.atmosphere.Offset = u0.atmosphere:GetAttribute("Offset")
            end
        end
    end
end

return u0