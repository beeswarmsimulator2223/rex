-- Script path: game:GetService("ReplicatedStorage").TextButtonHulls.ConfirmPurchase.TextButton.InspectHulls
-- Decompile time: 17.07 ms

shared.xrayModulesInspect = {}
local u5 = {}
local u6 = {}
local u7 = {}
shared.xrayModules = {}
local u10 = {}
local u11 = {}
local CollectionService = game:GetService("CollectionService")
local u17 = {}
local u18 = {}
local helimodules = require(game.ReplicatedStorage:WaitForChild("helimodules"))
local module_tbl = require(game.ReplicatedStorage:WaitForChild("module_tbl"))
local crewtbl = require(game.ReplicatedStorage:WaitForChild("crewtbl"))
local u43 = {
    "ThermalPanel",
    "Details",
    "Structural Steel",
    "RHA",
    "HHRA",
    "Gun Steel",
    "GunSteel",
    "CHA",
    "NERA",
    "Internal RHA",
    "Internal HHRA",
    "Internal CHA",
    "Composite Screen",
    "Rubber-fabric Screen",
    "Internal Aluminium",
    "Aluminium",
    "Aluminium Alloy",
    "Internal Aluminium Alloy",
    "Internal Structural Steel",
    "ERA",
    "Wood",
}

function detail(a1, a2) -- Line: 27
    local UIStroke = a2.UIStroke
    local v1 = a1 and Color3.fromRGB(127, 162, 119) or Color3.fromRGB(162, 109, 109)
    UIStroke.Color = v1
    a2.TextColor3 = a2.UIStroke.Color
    a2.BG.UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, a2.UIStroke.Color),
        (ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))),
    })
end

function search_(a1, a2) -- Line: 37
    for k, v in pairs(a1:GetChildren()) do
        if v:IsA("TextButton") and v.Name ~= "Template" then
            if (a2.Text:len()) <= 0 then
                v.Visible = true
            elseif not (v.Name:lower()):find((a2.Text:lower())) then
                v.Visible = false
            else
                v.Visible = true
            end
        end
    end
end

local _shared = shared

function _shared.xRayTankInspect(a1, a2, a3)
    -- Line: 53
    -- upvalues: CollectionService (val), u11 (ref), u17 (val), crewtbl (val), u43 (val), module_tbl (val)
    -- upvalues: helimodules (val), u18 (ref), u5 (val), u6 (val), u10 (val), u7 (val)
    local Color, Material, Transparency

    if a2 then
        local v1 = CollectionService:GetTagged("inspectsearch")[1]
        v1.Visible = false

        return
    end

    local VehiclesSim = a3 or workspace.VehiclesSim

    if not a1 then
        u11 = {}
        _G.xrayfilter = {}

        for k, v in pairs(u17) do
            v:Disconnect()

            u17[k] = nil
        end

        local u225 = CollectionService:GetTagged("xraylist2")[1]
        local v2 = CollectionService:GetTagged("xrayoptions2")[1]

        for k2, i in pairs(u225:GetChildren()) do
            if i:IsA("TextButton") and i.Name ~= "Template" then
                i:Destroy()
            end
        end

        local u234 = CollectionService:GetTagged("xraysearch2")[1]

        for k3, j in pairs(VehiclesSim:GetDescendants()) do
            if j:IsA("BasePart") then
                if table.find(crewtbl, j.Name)
                    or table.find(u43, j.Name)
                    or table.find(module_tbl, j.Name) then
                    if not table.find(_G.xrayfilter, j.Name) then
                        if not table.find(u11, j.Name) then
                            table.insert(u11, j.Name)
                        end

                        if not table.find(u43, j.Name) then
                            if j.Name ~= "Details" then
                                table.insert(_G.xrayfilter, j.Name)
                            else
                                table.insert(u18, j.Name)
                            end
                        elseif not j.Name:find("Internal") then
                            table.insert(u18, j.Name)
                        elseif j.Name ~= "Details" then
                            table.insert(_G.xrayfilter, j.Name)
                        else
                            table.insert(u18, j.Name)
                        end
                    end
                elseif table.find(helimodules, j.Name)
                    and not table.find(_G.xrayfilter, j.Name) then
                    if not table.find(u11, j.Name) then
                        table.insert(u11, j.Name)
                    end

                    if not table.find(u43, j.Name) then
                        if j.Name ~= "Details" then
                            table.insert(_G.xrayfilter, j.Name)
                        else
                            table.insert(u18, j.Name)
                        end
                    elseif not j.Name:find("Internal") then
                        table.insert(u18, j.Name)
                    elseif j.Name ~= "Details" then
                        table.insert(_G.xrayfilter, j.Name)
                    else
                        table.insert(u18, j.Name)
                    end
                end
            end
        end

        table.sort(
            _G.xrayfilter,
            function(a1, a2) -- Line: 98
                return a1 < a2
            end
        )

        local Template = u225.Template

        for k4, k5 in pairs(u11) do
            local u137 = Template:Clone()
            u137.Text = k5
            u137.Name = k5
            u137.Parent = u225
            u137.Visible = true

            u137:SetAttribute("Enabled", not (table.find(u18, k5)))
            detail(u137:GetAttribute("Enabled"), u137)

            table.insert(
                u17,
                (u137.MouseButton1Click:Connect(function() -- Line: 115; upvalues: u137 (val), k5 (val)
                    u137:SetAttribute("Enabled", not (u137:GetAttribute("Enabled")))

                    if u137:GetAttribute("Enabled") then
                        if u137:GetAttribute("Enabled") and not table.find(_G.xrayfilter, k5) then
                            table.insert(_G.xrayfilter, k5)
                        end
                    elseif table.find(_G.xrayfilter, k5) then
                        table.remove(_G.xrayfilter, table.find(_G.xrayfilter, k5))
                    elseif u137:GetAttribute("Enabled") and not table.find(_G.xrayfilter, k5) then
                        table.insert(_G.xrayfilter, k5)
                    end

                    if next(_G.xrayfilter) then
                        table.sort(
                            _G.xrayfilter,
                            function(a1, a2) -- Line: 125
                                return a1 < a2
                            end
                        )
                    end

                    shared.xRayTankInspect(true)
                    detail(u137:GetAttribute("Enabled"), u137)
                end))
            )
        end

        search_(u225, u234)

        table.insert(
            u17,
            ((u234:GetPropertyChangedSignal("Text")):Connect(function() -- Line: 140; upvalues: u225 (val), u234 (val)
                search_(u225, u234)
            end))
        )

        table.insert(
            u17,
            (v2.Show.MouseButton1Click:Connect(function() -- Line: 146; upvalues: u18 (upval), u225 (val)
                _G.xrayfilter = {}
                u18 = {}

                for k, v in pairs(u225:GetChildren()) do
                    if v:IsA("TextButton") and v.Name ~= "Template" then
                        v:SetAttribute("Enabled", true)
                        table.insert(_G.xrayfilter, v.Name)
                        detail(true, v)
                    end
                end

                shared.xRayTankInspect(true)
            end))
        )

        table.insert(
            u17,
            (v2.Hide.MouseButton1Click:Connect(function() -- Line: 164; upvalues: u18 (upval), u225 (val)
                _G.xrayfilter = {}
                u18 = {}

                shared.xRayTankInspect(true)

                for k, v in pairs(u225:GetChildren()) do
                    if v:IsA("TextButton") and v.Name ~= "Template" then
                        v:SetAttribute("Enabled", false)
                        detail(false, v)
                    end
                end
            end))
        )
    end

    if not shared.xRay then
        local _next_6 = next
        local Descendants_3, Descendants_4 = VehiclesSim:GetDescendants()

        for k6, n in _next_6, Descendants_3, Descendants_4 do
            if n:IsA("BasePart") then
                n.CastShadow = not shared.xRay
            end

            if n:GetAttribute("OrigColor") then
                n.Color = n:GetAttribute("OrigColor")
            end

            if n:GetAttribute("OrigMaterial") then
                n.Material = n:GetAttribute("OrigMaterial")
            end

            if n:GetAttribute("OrigTransparency") then
                n.Transparency = n:GetAttribute("OrigTransparency")
            end
        end

        return
    end

    for k7, m in next, u5 do
        u5[k7] = nil
    end

    local _next_2 = next
    local xrayModules = shared.xrayModules

    for k8, i5 in _next_2, xrayModules do
        shared.xrayModules[k8] = nil
    end

    for k9, i6 in next, u6 do
        u6[k9] = nil
    end

    for k10, i7 in next, u10 do
        u6[k10] = nil
    end

    local _next_5 = next
    local Descendants, Descendants_2 = VehiclesSim:GetDescendants()

    for k11, i8 in _next_5, Descendants, Descendants_2 do
        if i8:IsA("BasePart") then
            i8.CastShadow = not shared.xRay
        end

        if i8:IsA("MeshPart") or i8:IsA("BasePart") then
            if not i8:GetAttribute("OrigColor") then
                Color = i8.Color
                i8:SetAttribute("OrigColor", Color)
            end

            if not i8:GetAttribute("OrigMaterial") then
                Material = i8.Material
                i8:SetAttribute("OrigMaterial", Material)
            end

            if not i8:GetAttribute("OrigTransparency") then
                Transparency = i8.Transparency
                i8:SetAttribute("OrigTransparency", Transparency)
            end

            if table.find(_G.xrayfilter, i8.Name) then
                table.insert(shared.xrayModulesInspect, i8)
                table.insert(u7, i8.Transparency)

                i8.Transparency = 0
            elseif table.find(crewtbl, i8.Name)
                or table.find(u43, i8.Name)
                or table.find(module_tbl, i8.Name) then
                table.insert(u6, i8.Material)
                table.insert(u10, i8.Transparency)

                i8.Transparency = 1
            elseif i8.Transparency ~= 1 then
                table.insert(u5, i8)
                table.insert(u6, i8.Material)
                table.insert(u10, i8.Transparency)

                i8.Material = Enum.Material.SmoothPlastic
                i8.Transparency = 0.9
            end
        end
    end
end

local Position = (workspace.SpawnNode2.CFrame * CFrame.Angles(0.5235987755982988, 3.6651914291880923, 0) * CFrame.new(0, 0, 35)).Position
local u98, u99 = CFrame.new(Position, workspace.SpawnNode2.Position):ToOrientation()

repeat
    wait()
until script.Parent.Parent.Parent.Name ~= "TextButton"

local Name = script.Parent.Parent.Parent.Name
script.Parent.MouseButton1Click:Connect(function()
    -- Line: 264
    -- upvalues: Position (val), u99 (val), u98 (val), Name (val)
    shared.closeBtnClicked()

    shared.xPos = Position.X
    shared.yPos = Position.Y
    shared.zPos = Position.Z
    shared.xAngle = math.deg(u99)
    shared.yAngle = math.deg(u98)
    _G.inspectmodel = Name
    workspace.CurrentCamera.FieldOfView = 48

    ;(game:GetService("TweenService")):Create(
        script.Parent.Parent,
        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Position = UDim2.new(1, 0, 0, 0)}
    ):Play()

    game.ReplicatedStorage.CloneModules:FireServer(Name, "Hull")
end)