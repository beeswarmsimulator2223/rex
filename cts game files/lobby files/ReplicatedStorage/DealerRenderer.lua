-- Script path: game:GetService("ReplicatedStorage").DealerRenderer
-- Decompile time: 36.52 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local rarity_colors = require(ReplicatedStorage:WaitForChild("rarity_colors"))
local MultModule = require(ReplicatedStorage:WaitForChild("MultModule"))
local GarageStats = require(ReplicatedStorage:WaitForChild("GarageStats"))
local THEME = ReplicatedStorage:WaitForChild("THEME")
local v1 = {}

local function comma_value(a1) -- Line: 12
    local v1, v2
    local v3 = tostring(a1)

    repeat
        v1, v2 = string.gsub(v3, "^(-?%d+)(%d%d%d)", "%1,%2")
        v3 = v1
    until v2 == 0

    return v3
end

local function applyRarity(a1, a2) -- Line: 22; upvalues: rarity_colors (val)
    a1.Frame.Rarity.Text = a2
    local v1 = rarity_colors[a2]

    if v1 then
        a1.Frame.Rarity.TextColor3 = v1.text
        a1.BackgroundColor3 = v1.bg
        a1.Frame.ModuleName.UIGradient.Color = v1.gradient
    end
end

local function addLine(a1) -- Line: 32
    local v1 = a1.Parent.Line:Clone()
    v1.Size = UDim2.new(1, 0, 0, 1)
    v1.Parent = a1

    return v1
end

local function addDescription(a1, a2, a3) -- Line: 39
    local v1 = a1[a3].TextLabel:Clone()
    v1.Text = "Description"
    v1.Font = Enum.Font.GothamBold
    v1.Parent = a1
    v1 = a1[a3].TextLabel:Clone()
    v1.TextScaled = false
    v1.TextSize = workspace.CurrentCamera.ViewportSize.X / 100
    v1.Text = a2.Desc or "No Description"
    v1.Parent = a1
    v1.TextYAlignment = Enum.TextYAlignment.Top
end

local function resizeRows(a1) -- Line: 53
    for k, v in pairs(a1:GetChildren()) do
        if not v:IsA("Frame") then
            if v:IsA("TextLabel") then
                v.Size = UDim2.new(1, 0, 0, 0.07 * v.Parent.AbsoluteSize.Y)

                if v.Name == "pleach" then
                    v.Size = UDim2.new(1, 0, 0, 0.4 * v.Parent.AbsoluteSize.Y)
                end
            end
        elseif v.Name ~= "Line" or v:IsA("TextLabel") then
            v.Size = UDim2.new(1, 0, 0, 0.07 * v.Parent.AbsoluteSize.Y)

            if v.Name == "pleach" then
                v.Size = UDim2.new(1, 0, 0, 0.4 * v.Parent.AbsoluteSize.Y)
            end
        end
    end
end

local function addMaterials(a1, a2, a3, a4) -- Line: 64; upvalues: MultModule (val), ReplicatedStorage (val)
    local update
    local v1 = a1.Parent.Line:Clone()
    v1.Size = UDim2.new(1, 0, 0, 1)
    v1.Parent = a1

    for k, v in pairs((MultModule.MaterialThing(a2))) do
        local u36 = a1[a3]:Clone()

        function update() -- Line: 69; upvalues: k (val), v (val), u36 (val), a3 (val)
            task.defer(function() -- Line: 70; upvalues: k (upval), v (upval), u36 (upval), a3 (upval)
                local v1 = shared.invtbl.materials[k]
                local v2 = if not (v <= v1) then "rgb(209, 67, 54)" else "rgb(117, 172, 35)"
                local v3 = u36[a3]
                v3.Text = "<font color= \"" .. v2 .. "\">" .. v1 .. "</font>/" .. v
            end)
        end

        task.defer(function() -- Line: 70; upvalues: k (val), v (val), u36 (val), a3 (val)
            local v1 = shared.invtbl.materials[k]
            local v2 = if not (v <= v1) then "rgb(209, 67, 54)" else "rgb(117, 172, 35)"
            local v3 = u36[a3]
            v3.Text = "<font color= \"" .. v2 .. "\">" .. v1 .. "</font>/" .. v
        end)

        a4[#a4 + 1] = (ReplicatedStorage.ForgeHandler.OnClientEvent:Connect(update))
        a4[#a4 + 1] = (ReplicatedStorage.CrateHandler.OnClientEvent:Connect(update))
        u36.TextLabel.Text = k:gsub("_", " ")
        u36.Parent = a1
        u36.Name = k
    end
end

local function buildCommon(a1, a2, a3, a4)
    -- Line: 85
    -- upvalues: ReplicatedStorage (val), THEME (val), rarity_colors (val), comma_value (val)
    local u4 = a3[2]
    local u5 = a3[1]
    local v1 = a3[a4.ownedIndex]
    local v2 = {}
    local u14 = ReplicatedStorage[a4.template]:Clone()
    u14.LayoutOrder = if not v1 then 0 else 1

    for k, v in pairs(u4) do
        u14:SetAttribute(k, v)
    end

    u14:SetAttribute("Owned", v1)

    local v3 = a1["Tier" .. u4.Tier]
    u14.Size = UDim2.new(0.95, 0, 0, 0.27 * a1.Tier1.ScrollingFrame.AbsoluteSize.Y)
    u14.Parent = v3.ScrollingFrame
    local _shared = shared
    local v4 = a4.itemWord .. u4.Tier
    _shared[v4] = _shared[v4] + 1
    local v5 = shared[a4.itemWord .. u4.Tier]
    v3.ScrollingFrame.CanvasSize = UDim2.new(1, 0, 0, 12 + u14.AbsoluteSize.Y * v5 + a1.Tier1.AbsoluteSize.Y * 0.01 * (v5 - 1))
    v3.ScrollingFrame.UIListLayout.Padding = UDim.new(0, 0.01 * v3.ScrollingFrame.AbsoluteSize.Y)
    u14.Name = u5
    u14.Frame.ModuleName.Text = u4.DisplayName or u5

    u14:SetAttribute("DisplayName", u4.DisplayName)

    v2[#v2 + 1] = (u14.MouseEnter:Connect(function() -- Line: 112; upvalues: ReplicatedStorage (upval)
        require(ReplicatedStorage.LocalFuncs).PlaySound("MouseOver")
    end))
    local PreReq = u4.PreReq

    if PreReq then
        for k2, i in pairs(a2) do
            if PreReq == i[1] and i[3] then
                PreReq = false
                u14:SetAttribute("PreReq", false)
                break
            end
        end
    end

    if not v1 then
        local Yen = u4.Yen

        if shared.yen < Yen then
            u14.Frame.Price.TextColor3 = Color3.new(0.819608, 0.262745, 0.211765)
        elseif not PreReq then
            u14.Frame.Price.TextColor3 = Color3.new(0.458824, 0.67451, 0.137255)
        else
            u14.Frame.Price.TextColor3 = Color3.new(0.819608, 0.262745, 0.211765)
        end

        local ModuleName = u14.Frame.ModuleName
        local DisplayName_2 = u4.DisplayName or u5 .. "\t🔒"
        ModuleName.Text = DisplayName_2
        v2[#v2 + 1] = (u14.MouseEnter:Connect(function()
            -- Line: 135
            -- upvalues: PreReq (ref), u14 (val), u4 (val), u5 (val)
            if not PreReq then
                local ModuleName = u14.Frame.ModuleName
                local DisplayName = u4.DisplayName or u5 .. "\t🔓"
                ModuleName.Text = DisplayName
            end
        end))
        v2[#v2 + 1] = (u14.MouseLeave:Connect(function() -- Line: 140; upvalues: u14 (val), u4 (val), u5 (val)
            local ModuleName = u14.Frame.ModuleName
            local DisplayName = u4.DisplayName or u5 .. "\t🔒"
            ModuleName.Text = DisplayName
        end))
    end

    if PreReq then
        u14.ConfirmPurchase.Yes:Destroy()

        u14.ConfirmPurchase.TextLabel.Text = "Must own <b>"
            .. PreReq .. "</b> " .. a4.itemWord .. " first!"
        u14.ConfirmPurchase.No.BackgroundColor3 = THEME.Value
        u14.ConfirmPurchase.No.Position = UDim2.new(0.25, 0, 1, 0)
        u14.ConfirmPurchase.No.Text = "OK"
        v5 = Instance.new("UICorner", u14.ConfirmPurchase.No)
        v5.CornerRadius = UDim.new(0.3, 0)
    end

    local Rarity = u4.Rarity
    u14.Frame.Rarity.Text = Rarity
    v3 = rarity_colors[Rarity]

    if v3 then
        u14.Frame.Rarity.TextColor3 = v3.text
        u14.BackgroundColor3 = v3.bg
        u14.Frame.ModuleName.UIGradient.Color = v3.gradient
    end

    u14.Frame.Price.Text = (comma_value(u4.Yen)) .. " 💴"

    if u4.ImageId then
        v1 = Instance.new("ImageLabel")
        v1.BackgroundTransparency = 1
        v1.BorderSizePixel = 0
        v1.ScaleType = Enum.ScaleType.Crop
        v1.Size = UDim2.new(1, 0, 0.7, 0)
        v1.ZIndex = -98
        v1.Image = "https://www.roblox.com/asset-thumbnail/image?assetId="
            .. u4.ImageId .. "&width=420&height=420&format=png"
        v1.Parent = u14
    end

    return u14, u4, u5, v2
end

local function bindCleanup(a1, a2) -- Line: 172; upvalues: ReplicatedStorage (val)
    ReplicatedStorage.clrstuff.OnClientEvent:Once(function() -- Line: 173; upvalues: a2 (val), a1 (val)
        for k, v in pairs(a2) do
            v:Disconnect()
        end

        a1:Destroy()
    end)
end

local function resetCounters(a1) -- Line: 181
    local _shared

    for i = 1, 12 do
        _shared = shared
        _shared[a1 .. i] = 0
    end
end

function v1.Guns(a1, a2, a3)
    -- Line: 187
    -- upvalues: resetCounters (val), buildCommon (val), GarageStats (val), addMaterials (val), addDescription (val)
    -- upvalues: resizeRows (val), ReplicatedStorage (val)
    local Container, v1, v2, v3, v4, v5, v6, v7, v8, v9
    resetCounters("gun")

    local v10, v11, v12 = a3, a1, a2

    for k, v in pairs(a2) do
        v8 = v[2]

        if v8.Dealer == v10.dealer then
            v9 = v[4]
            v1 = v[5]
            v3 = {template = "TextButtonGuns", itemWord = "gun", ownedIndex = v10.ownedIndex}
            u347, _, _, u352 = buildCommon(v11, v12, v, v3)
            Container = u347.Frame.Frame.Container

            for k2, i in pairs(v1) do
                v2 = Container.Parent.Line:Clone()
                v2.Size = UDim2.new(1, 0, 0, 1)
                v2.Parent = Container
                v4 = Container.Accuracy.TextLabel:Clone()
                v4.Name = k2
                v4.Text = k2 .. " <i>" .. i.ShellName .. "</i>"

                if i.Tandem == true then
                    v4.Text = v4.Text .. " (Tandem)"
                end

                v4.Font = Enum.Font.GothamBold
                v4.Parent = Container
                v4 = Container.Accuracy:Clone()
                v4.TextLabel.Text = "Penetration:"
                v4.Accuracy.Text = (tostring(i.Penetration)) .. "mm"
                v4.Parent = Container
                v4 = Container.Accuracy:Clone()
                v4.TextLabel.Text = "Pen@30°: "
                v4.Parent = Container
                v5 = Container.Accuracy:Clone()
                v5.TextLabel.Text = "Pen@60°: "
                v5.Parent = Container
                v6 = GarageStats.penAtAngle(k2, i, 30)
                v7 = GarageStats.penAtAngle(k2, i, 60)

                if not v6 then
                    print("not supported shell type")
                else
                    v4.Accuracy.Text = v6 .. "mm"
                    v5.Accuracy.Text = v7 .. "mm"
                end

                if k2 == "ATGM" then
                    v7 = Container.Accuracy:Clone()
                    v7.TextLabel.Text = "Range: "
                    v7.Parent = Container
                    v7.Accuracy.Text = i.MaxRange .. "km"
                end

                v6 = Container.Accuracy:Clone()
                v6.TextLabel.Text = "Velocity:"
                v6.Accuracy.Text = (tostring(i.ShellSpeed)) .. "m/s"
                v6.Parent = Container
                v6 = Container.Accuracy:Clone()
                v6.TextLabel.Text = "Ricochet Angle:"
                v6.Accuracy.Text = (tostring(i.RicochetAngle)) .. "°"
                v6.Parent = Container

                if k2 == "HE" or k2 == "HESH" or k2 == "APHE" then
                    v6 = Container.Accuracy:Clone()
                    v6.TextLabel.Text = "Explosive Mass:"
                    v6.Accuracy.Text = GarageStats.explosiveMass(k2, v9, i)

                    if k2 == "APHE" then
                        v5 = Container.Accuracy:Clone()
                        v5.TextLabel.Text = "Fuse Sensitivity:"
                        v5.Accuracy.Text = (tostring(i.FuseSensitivity)) .. "mm"
                        v5.Parent = Container
                        v5 = Container.Accuracy:Clone()
                        v5.TextLabel.Text = "Fuse Delay:"
                        v5.Accuracy.Text = (tostring(i.FuseDelay)) .. "m"
                        v5.Parent = Container
                    end

                    v6.Parent = Container
                end
            end

            Container.AmmoVolume.AmmoVolume.Text = (GarageStats.ammoVolume(v9.GunCaliber)) .. " units"
            Container.Caliber.Caliber.Text = v9.GunCaliber .. "mm"
            Container.ReloadTime.ReloadTime.Text = (string.format("%.2f", v9.ReloadTime)) .. "s"
            Container.Accuracy.Accuracy.Text = v9.Accuracy .. " units"
            Container.Weight.Weight.Text = GarageStats.weightLabel(v9.GunWeight)

            if v10.showMaterials then
                addMaterials(Container, v8, "AmmoVolume", u352)
            end

            v1 = Container.Parent.Line:Clone()
            v1.Size = UDim2.new(1, 0, 0, 1)
            v1.Parent = Container

            addDescription(Container, v8, "Accuracy")
            resizeRows(Container)

            ReplicatedStorage.clrstuff.OnClientEvent:Once(function() -- Line: 173; upvalues: u352 (val), u347 (val)
                for k, v in pairs(u352) do
                    v:Disconnect()
                end

                u347:Destroy()
            end)
        end
    end
end

function v1.Hulls(a1, a2, a3)
    -- Line: 289
    -- upvalues: resetCounters (val), buildCommon (val), GarageStats (val), addMaterials (val), addDescription (val)
    -- upvalues: resizeRows (val), ReplicatedStorage (val)
    local Armour_6, Armour_7, Container, HullAim, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    resetCounters("hull")

    local v15, v16, v17 = a3, a1, a2

    for k, v in pairs(a2) do
        v13 = v[2]

        if v13.Dealer == v15.dealer then
            v14 = v[4]
            v1 = v[5]
            v2 = v[6]
            v3 = v[7]
            v4 = v[8]
            v5 = v[10]
            v6 = v[11]
            v7 = v[12]
            v8 = v[13]
            v9 = v[14]
            v11 = {template = "TextButtonHulls", itemWord = "hull", ownedIndex = v15.ownedIndex}
            u40, _, _, u43 = buildCommon(v16, v17, v, v11)
            Container = u40.Frame.Frame.Container

            if v13.TD then
                v10 = Container.Armour:Clone()
                v10.TextLabel.Text = "Reload Multiplier: "
                v10.Armour.Text = v14
                v10.Parent = Container
                v10.Name = "yeehonk"
                v10 = Container.Armour:Clone()
                v10.TextLabel.Text = "↔ Limits: "
                v10.Armour.Text = (string.gsub(v4.HzLimits, ",", "/")) .. "°"
                v10.Parent = Container
                v10 = Container.Armour:Clone()
                v10.TextLabel.Text = "↕ Limits: "
                v10.Armour.Text = (string.gsub(v1, ",", "/")) .. "°"
                v10.Parent = Container
                v10 = Container.Armour:Clone()
                v10.TextLabel.Text = "Sight Zoom: "
                v10.Armour.Text = math.floor(v5.X * 10 + 0.5) / 10
                    .. "x-" .. math.floor(v5.Y * 10 + 0.5) / 10 .. "x"
                v10.Parent = Container
                v10 = Container.Armour:Clone()
                v10.TextLabel.Text = "Stabiliser: "
                v12 = if not v7 then "No" else "Yes"
                v10.Armour.Text = v12
                v10.Parent = Container
                v10 = Container.Armour:Clone()
                v10.TextLabel.Text = "FCS: "
                v10.Armour.Text = v6 and "Up to " .. v6 / 1000 .. "km" or "No"
                v10.Parent = Container
                v10 = Container.Armour:Clone()
                v10.TextLabel.Text = "Thermals: "
                Armour_6 = v10.Armour
                v12 = v8 and "Gen " .. v8 or "No"
                Armour_6.Text = v12
                v10.Parent = Container
                v10 = Container.Armour:Clone()
                v10.TextLabel.Text = "Rangefinder: "
                Armour_7 = v10.Armour

                if v9 == 0 then
                    v12 = "Eyeball Mk.1"
                elseif v9 ~= 1 then
                    v12 = false

                    if v9 == 2 then
                        v12 = "Laser"
                    end
                else
                    v12 = "Stereoscopic"
                end

                Armour_7.Text = v12
                v10.Parent = Container
            end

            Container.Armour.Armour.Text = (v13.Armour:gsub(" ", "")) .. " (mm)"
            v9 = GarageStats.maxGear(v4.ForwardGears)
            v8 = GarageStats.maxGear(v4.ReverseGears)
            v7 = Container.Parent.Line:Clone()
            v7.Size = UDim2.new(1, 0, 0, 1)
            v7.Parent = Container

            for k2, i in pairs(v2) do
                v6 = Container.Armour.TextLabel:Clone()
                v6.Name = i
                v6.Text = i
                v6.Parent = Container
                v6.Size = UDim2.new(1, 0, 0.07, 0)
            end

            if not (v3 > 0) then
                Container.AmmoStorage.AmmoStorage.Text = "None"
            else
                Container.AmmoStorage.AmmoStorage.Text = (tostring((math.floor(v3 * 1000 + 0.5)) / 10))
                    .. " units"
            end

            if not v13.Wheeled then
                Container.Traverse.Traverse.Text = v4.TurnSpeed .. "°/s"
            else
                Container.Traverse.TextLabel.Text = "Turning Radius:"
                Container.Traverse.Traverse.Text = math.floor(v4.TurnRadius / 3.57 * 100 + 0.5)
                    / 100
                    .. "m"
            end

            Container.Speed.Speed.Text = (tostring(v9)) .. "/" .. (tostring(-v8)) .. " (km/h)"
            Container.Torque.Torque.Text = (tostring(v4.Torque / 1000)) .. " units"
            Container.Acceleration.Acceleration.Text = (tostring(v4.Horsepower)) .. " HP"
            Container.Weight.Weight.Text = (string.format("%.2f", v4.HullWeight)) .. "t"
            HullAim = v13.HullAim and v13.TD
            Container.HullAim.HullAim.Text = if not v13.HullAim then
                "No"
            else
                if not HullAim then "Suspension only" else "Yes"

            if v15.showMaterials then
                addMaterials(Container, v13, "Armour", u43)
            end

            v9 = Container.Parent.Line:Clone()
            v9.Size = UDim2.new(1, 0, 0, 1)
            v9.Parent = Container

            addDescription(Container, v13, "Weight")
            resizeRows(Container)

            ReplicatedStorage.clrstuff.OnClientEvent:Once(function() -- Line: 173; upvalues: u43 (val), u40 (val)
                for k, v in pairs(u43) do
                    v:Disconnect()
                end

                u40:Destroy()
            end)
        end
    end
end

function v1.Turrets(a1, a2, a3)
    -- Line: 400
    -- upvalues: resetCounters (val), buildCommon (val), GarageStats (val), addMaterials (val), addDescription (val)
    -- upvalues: resizeRows (val), ReplicatedStorage (val)
    local Container, v1, v2, v3, v4, v5, v6
    resetCounters("turret")

    local v7, v8, v9 = a3, a1, a2

    for k, v in pairs(a2) do
        v5 = v[2]

        if not v5.TD and v5.Dealer == v7.dealer then
            v6 = v[4]
            v1 = v[5]
            v2 = v[6]
            v4 = {template = "TextButtonTurrets", itemWord = "turret", ownedIndex = v7.ownedIndex}
            u34, _, _, u37 = buildCommon(v8, v9, v, v4)
            Container = u34.Frame.Frame.Container

            if not (v1 > 0) then
                Container.AmmoStorage.AmmoStorage.Text = "None"
            else
                Container.AmmoStorage.AmmoStorage.Text = (tostring((math.floor(v1 * 1000 + 0.5)) / 10))
                    .. " units"
            end

            Container.Armour.Armour.Text = (v5.Armour:gsub(" ", "")) .. " (mm)"
            Container.ReloadMult.ReloadMult.Text = v5.ReloadMultiplier
            Container.TraverseSpeeds.TraverseSpeeds.Text = (tostring((GarageStats.round1((math.deg(v2.HzTraverse))))))
                .. "/"
                    .. (tostring((GarageStats.round1((math.deg(v2.VtTraverse)))))) .. " (°/s)"
            Container.VerticalGuidance.VerticalGuidance.Text = (v2.VtLimits:gsub(",", "/")) .. " (°)"
            Container.Stabiliser.Stabiliser.Text = if not v2.Stabiliser then "No" else "Yes"

            if not v5.Range then
                Container.FCS.FCS.Text = "No"
            else
                Container.FCS.FCS.Text = "Up to " .. v5.Range / 1000 .. "km"
            end

            if not v5.Thermals then
                Container.Thermals.Thermals.Text = "No"
            else
                Container.Thermals.Thermals.Text = "Gen " .. v5.Thermals
            end

            if not v5.RangefinderType or not (0 < v5.RangefinderType) then
                Container.Rangefinder.Rangefinder.Text = "Eyeball Mk.1"
            else
                Container.Rangefinder.Rangefinder.Text = if v5.RangefinderType ~= 1 then
                    "Laser"
                else
                    "Stereoscopic"
            end

            Container.Zoom.Zoom.Text = math.floor(v5.SightZoom.X * 10 + 0.5) / 10
                .. "x-" .. math.floor(v5.SightZoom.Y * 10 + 0.5) / 10 .. "x"
            Container.Weight.Weight.Text = GarageStats.weightLabel(v2.TurretWeight)
            v3 = Container.Parent.Line:Clone()
            v3.Size = UDim2.new(1, 0, 0, 1)
            v3.Parent = Container

            for k2, i in pairs(v6) do
                v2 = Container.Armour.TextLabel:Clone()
                v2.Name = i
                v2.Text = i
                v2.Parent = Container
                v2.Size = UDim2.new(1, 0, 0.07, 0)
            end

            if v7.showMaterials then
                addMaterials(Container, v5, "Armour", u37)
            end

            v1 = Container.Parent.Line:Clone()
            v1.Size = UDim2.new(1, 0, 0, 1)
            v1.Parent = Container

            addDescription(Container, v5, "Weight")
            resizeRows(Container)

            ReplicatedStorage.clrstuff.OnClientEvent:Once(function() -- Line: 173; upvalues: u37 (val), u34 (val)
                for k, v in pairs(u37) do
                    v:Disconnect()
                end

                u34:Destroy()
            end)
        end
    end
end

return v1