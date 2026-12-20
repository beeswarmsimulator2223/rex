-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.PlaneControls.Visual
-- Decompile time: 100.01 ms

local v1 = {}
local ViewportHud = require(game.ReplicatedStorage.VehicleModuleScripts.ViewportHud)

function v1.init(a1) -- Line: 4; upvalues: ViewportHud (val)
    local Airframe, Children, Children_2, PrimaryPart, X, _next, _next_2, _next_3, _next_4, cm, hm, makeGroupLabel,
        new, paintRatio, resourcetext, u684, u702, u720, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14,
        v15, v16, v17, v18, v19, v20, v21, v22
    local dispatch = 0

    while true do
        if dispatch < 13 then
            if dispatch < 1 then
                v1 = {}
                shared.aoeitems = {}
                dispatch = if shared.heliConns then 2 else 1
            elseif dispatch < 2 then
                shared.heliConns = {}
                dispatch = 2
            else
                function resourcetext(a1) -- Line: 14
                    local v1 = math.floor(((a1:GetAttribute("resources")) or 0) * 10 + 0.5) / 10
                    return not (v1 % 1 ~= 0) and string.format("%d", v1) or tostring(v1)
                end

                local dispatchExit = nil

                for k6, n in pairs(a1.chassis:GetDescendants()) do
                    local u987
                    local dispatch2 = 3

                    while true do
                        if dispatch2 < 7 then
                            if dispatch2 < 5 then
                                if dispatch2 < 4 then
                                    if not n:GetAttribute("aoe") then
                                        break
                                    else
                                        dispatch2 = 4
                                    end
                                elseif n:FindFirstChild("yok", true) then
                                    break
                                else
                                    dispatch2 = 5
                                end
                            elseif dispatch2 < 6 then
                                new = Instance.new
                                v22 = "Attachment"
                                dispatch2 = if not n:IsA("Model") then 7 else 6
                            else
                                PrimaryPart = n.PrimaryPart
                                dispatch2 = if PrimaryPart then 8 else 7
                            end
                        elseif dispatch2 < 9 then
                            if dispatch2 < 8 then
                                PrimaryPart = n
                                dispatch2 = 8
                            else
                                v21 = new(v22, PrimaryPart)
                                v21.Name = "yok"
                                v21.Position = Vector3.new(0, 0, 0)
                                v22 = Instance.new("BillboardGui", v21)
                                v22.Enabled = false
                                v22.Size = UDim2.new(2, 0, 0.4, 0)
                                v22.Adornee = v21
                                u987 = Instance.new("TextLabel", v22)
                                u987.TextStrokeTransparency = 0.8
                                u987.BackgroundTransparency = 0.5
                                u987.RichText = true
                                v3 = "<font color=\"rgb(147,149,151)\">"
                                v4 = "Resources"
                                v5 = "</font>"
                                v6 = ": "
                                v7 = "<font color=\"rgb(245,223,77)\">"
                                v9 = math.floor(((n:GetAttribute("resources")) or 0) * 10 + 0.5) / 10
                                dispatch2 = if v9 % 1 ~= 0 then 10 else 9
                            end
                        elseif dispatch2 < 10 then
                            v8 = string.format("%d", v9)
                            dispatch2 = if v8 then 11 else 10
                        else
                            if not (dispatch2 < 11) then
                                u987.Text = v3 .. v4 .. v5 .. v6 .. v7 .. v8 .. "</font>"
                                u987.Size = UDim2.new(1, 0, 1, 0)
                                u987.AnchorPoint = Vector2.new(0.5, 0.5)
                                u987.Position = UDim2.new(0.5, 0, 0.5, 0)
                                u987.BackgroundColor3 = Color3.new(0, 0, 0)
                                u987.Font = Enum.Font.Gotham
                                u987.TextScaled = true
                                u987.TextColor3 = Color3.new(1, 1, 1)
                                v22.AlwaysOnTop = true
                                v2 = Instance.new("UICorner", u987)
                                v2.CornerRadius = UDim.new(0.2, 0)
                                v2 = (n:GetAttributeChangedSignal("resources")):Connect(
                                    ((function(u987) -- upvalues: n (val)
                                        return function() -- Line: 47; upvalues: u987 (val), n (val)
                                            if u987 then
                                                local v1 = math.floor(((n:GetAttribute("resources")) or 0) * 10 + 0.5)
                                                    / 10
                                                u987.Text = "<font color=\"rgb(147,149,151)\">"
                                                    .. "Resources"
                                                        .. "</font>"
                                                            .. ": "
                                                                .. "<font color=\"rgb(245,223,77)\">"
                                                                    .. (not (v1 % 1 ~= 0)
                                                                        and string.format("%d", v1)
                                                                        or tostring(v1))
                                                                        .. "</font>"
                                            end

                                            if n:GetAttribute("resources") == 0 then
                                                for k, v in pairs(n:GetChildren()) do
                                                    if v:IsA("BasePart") then
                                                        v.Transparency = 1
                                                    end
                                                end
                                            end
                                        end
                                    end)(u987))
                                )

                                table.insert(shared.heliConns, v2)

                                table.insert(
                                    shared.aoeitems,
                                    {n, v22, u987}
                                )
                                break
                            end

                            v8 = tostring(v9)
                            dispatch2 = 11
                        end
                    end

                    if dispatchExit then
                        break
                    end
                end

                dispatch = 13
            end
        elseif dispatch < 16 then
            v15 = false
            v17 = false
            v18 = false
            v19 = false
            v20 = false
            v21 = false
            v22 = false
            v2 = false
            v3 = false
            a1.notifGuiOwn = Instance.new("ScreenGui", a1.plr.PlayerGui)
            a1.notifGuiOwn.Name = "ownNotif"
            a1.frameNotif = Instance.new("ImageLabel", a1.notifGuiOwn)
            a1.frameNotif.Name = "FrameNotif"
            X = 0
            a1.moduleframe = Instance.new("Frame", a1.notifGuiOwn)
            a1.moduleframe.SizeConstraint = Enum.SizeConstraint.RelativeYY
            a1.moduleframe.BackgroundTransparency = 1
            a1.moduleframe.Name = "ModuleFrame"
            v5 = Instance.new("UIListLayout", a1.moduleframe)
            v5.FillDirection = Enum.FillDirection.Vertical
            v5.VerticalAlignment = Enum.VerticalAlignment.Bottom
            _next = next
            cm = a1.cm
            v8 = nil
            local dispatchExit2 = nil

            for k7, m in _next, cm, v8 do
                local dispatch3 = 14

                while true do
                    v5 = Instance.new("Attachment", m)
                    v5.Name = "yok"
                    v5.Position = Vector3.new(0, 0, 0)
                    v10 = Instance.new("BillboardGui", v5)
                    v10.Enabled = false
                    v10.Size = UDim2.new(2, 0, 0.4, 0)
                    v10.Adornee = v5
                    v5 = Instance.new("TextLabel", v10)
                    v5.TextStrokeTransparency = 0.8
                    v5.BackgroundTransparency = 0.5
                    v5.Text = m.Name
                    v5.Size = UDim2.new(1, 0, 1, 0)
                    v5.AnchorPoint = Vector2.new(0.5, 0.5)
                    v5.Position = UDim2.new(0.5, 0, 0.5, 0)
                    v5.BackgroundColor3 = Color3.new(0, 0, 0)
                    v5.Font = Enum.Font.Gotham
                    v5.TextScaled = true
                    v5.TextColor3 = Color3.new(1, 1, 1)
                    v10.AlwaysOnTop = true
                    v10 = Instance.new("UICorner", v5)
                    v10.CornerRadius = UDim.new(0.2, 0)
                    local u898 = Instance.new("TextLabel", a1.moduleframe)
                    u898.AnchorPoint = Vector2.new(0, 0)
                    u898.BackgroundTransparency = 1
                    u898.BorderSizePixel = 0
                    u898.BackgroundColor3 = Color3.new(1, 1, 1)
                    u898.TextColor3 = Color3.fromRGB(200, 200, 200)
                    u898.Text = tostring(a1.cm[k7])
                    u898.Position = UDim2.new(0, 0, 0.5, 0)
                    u898.Size = UDim2.new(0, 0, 0.04, 0)
                    u898.AutomaticSize = Enum.AutomaticSize.X
                    u898.TextXAlignment = Enum.TextXAlignment.Left
                    u898.TextStrokeTransparency = 0.8
                    u898.TextScaled = true
                    u898.Font = Enum.Font.Gotham
                    u898.TextStrokeColor3 = Color3.fromRGB(138, 44, 44)
                    a1.modulesforlabels[u898] = m

                    task.defer(function() -- Line: 132; upvalues: a1 (val), k7 (val), m (val), u898 (val)
                        local _shared = shared
                        _shared.crewattrc1 = (a1.cm[k7]:GetAttributeChangedSignal("Health")):Connect(function()
                            -- Line: 133
                            -- upvalues: m (upval), a1 (upval), k7 (upval), u898 (upval)
                            if m.TextureID then
                                local Attribute = a1.cm[k7]:GetAttribute("Health")
                                local v1 = a1.cm[k7]

                                if Attribute == v1:GetAttribute("TotalHealth") then
                                    a1.cm[k7]:GetAttribute("Health")

                                    v1 = a1.cm[k7]
                                end
                            end

                            local Attribute_3 = a1.cm[k7]:GetAttribute("Health")

                            if a1.cm[k7]:GetAttribute("TotalHealth") / 2 <= Attribute_3
                                and (a1.cm[k7]:GetAttribute("Health"))
                                    ~= a1.cm[k7]:GetAttribute("TotalHealth") then
                                u898.TextColor3 = Color3.new(((a1.cm[k7]:GetAttribute("TotalHealth")) - a1.cm[k7]:GetAttribute("Health")) / (a1.cm[k7]:GetAttribute("TotalHealth") / 2), 1, 0)
                                return
                            end

                            if (a1.cm[k7]:GetAttribute("Health"))
                                    < a1.cm[k7]:GetAttribute("TotalHealth") / 2
                                and 0 < (a1.cm[k7]:GetAttribute("Health")) then
                                u898.TextColor3 = Color3.new(1, (a1.cm[k7]:GetAttribute("Health")) / a1.cm[k7]:GetAttribute("TotalHealth") * 2, 0)
                                return
                            end

                            if (a1.cm[k7]:GetAttribute("Health")) <= 0 then
                                u898.TextColor3 = Color3.new(0.4, 0.4, 0.4)
                                return
                            end

                            if (a1.cm[k7]:GetAttribute("Health"))
                                == a1.cm[k7]:GetAttribute("TotalHealth") then
                                u898.TextColor3 = Color3.fromRGB(200, 200, 200)
                            end
                        end)

                        return nil
                    end)
                    break
                end

                if dispatchExit2 then
                    break
                end
            end

            dispatch = 16
        else
            if not (dispatch < 106) then
                task.delay(
                    2,
                    function()
                        -- Line: 323
                        -- upvalues: a1 (val), ViewportHud (upval), u720 (val), u702 (val), u684 (val), paintRatio (val)
                        -- upvalues: Airframe (val)
                        local Attribute, Attribute_2, Attribute_3, Enabled, PlaneFlightDisplay, _next, _next_2,
                            _next_3, format_2, new_2, new_3, repairInputConns, repairMods, v1, v2, v3, v4, v5, v6, v7,
                            v8, v9, v10, v11, v12

                        repeat
                            v1 = 0
                            _next = next
                            repairMods = shared.repairMods or {}

                            for k, v in _next, repairMods do
                                if v:GetAttribute("Severed") then
                                    v1 = v1 + 1
                                elseif not string.find(v.Name, "Wheel") then
                                    if (v:GetAttribute("Health")) == v:GetAttribute("TotalHealth") then
                                        v1 = v1 + 1
                                    end
                                elseif 0 < (v:GetAttribute("Health")) then
                                    v1 = v1 + 1
                                end
                            end

                            if shared.planeCrashed then
                                if a1.notifGuiOwn:FindFirstChild("RepairLabel") then
                                    a1.notifGuiOwn.RepairLabel:Destroy()
                                end

                                if a1.notifGuiOwn:FindFirstChild("UnRepairLabel") then
                                    a1.notifGuiOwn.UnRepairLabel:Destroy()
                                end
                            elseif v1 == #shared.repairMods or shared.repairing then
                                if v1 == #shared.repairMods or not shared.repairing then
                                    shared.repairing = false

                                    if a1.notifGuiOwn:FindFirstChild("RepairLabel") then
                                        a1.notifGuiOwn.RepairLabel:Destroy()
                                    end

                                    if a1.notifGuiOwn:FindFirstChild("UnRepairLabel") then
                                        a1.notifGuiOwn.UnRepairLabel:Destroy()
                                        shared.stopRep()
                                    end
                                else
                                    shared.repairFunc()
                                end
                            elseif not a1.notifGuiOwn:FindFirstChild("RepairLabel")
                                and a1.chassis:GetAttribute("Dead") ~= true
                                and not shared.onFire then
                                if shared.repairInputConns then
                                    _next_2 = next
                                    repairInputConns = shared.repairInputConns

                                    for k2, i in _next_2, repairInputConns do
                                        i:Disconnect()
                                    end
                                end

                                if workspace:GetAttribute("allowrepairs") ~= false then
                                    if (a1.UserInputService:GetLastInputType())
                                        ~= Enum.UserInputType.Gamepad1 then end

                                    shared.makeRepairButton("Hold <b>" .. (_G.getKeybind("repair")) .. "</b> to repair", "RepairLabel")
                                end
                            end

                            v1 = shared.ui2.AbsoluteSize.X + 30
                            PlaneFlightDisplay = a1.plr.PlayerGui:FindFirstChild("PlaneFlightDisplay")
                            Enabled = PlaneFlightDisplay
                                and PlaneFlightDisplay.Enabled
                                    and PlaneFlightDisplay:FindFirstChild("Frame")

                            if Enabled and Enabled.Visible then
                                v1 = math.max(v1, Enabled.AbsolutePosition.X + Enabled.AbsoluteSize.X + 12)
                            end

                            a1.moduleframe.Size = UDim2.new(0, shared.ui2.AbsoluteSize.X / 2, 0, shared.ui2.AbsoluteSize.Y)
                            ViewportHud.placeList(a1.moduleframe, v1)

                            for i2, j in ipairs(u720) do
                                v9 = u702[j]
                                v2 = 0
                                v1 = 0
                                v11 = 1
                                _next_3 = next
                                v3 = u684[j]

                                for k3, k4 in _next_3, v3 do
                                    v7 = k4:GetAttribute("Health") or 0
                                    v8 = k4:GetAttribute("TotalHealth") or 0
                                    v2 = v2 + v7
                                    v1 = v1 + v8

                                    if v8 > 0 and v7 / v8 < v11 then
                                        v11 = v7 / v8
                                    end
                                end

                                if not (v1 > 0) or not (v2 < v1) then
                                    v9.Visible = false
                                else
                                    v9.Visible = true
                                    v12 = v2 / v1

                                    if #u684[j] > 1 then
                                        format_2 = string.format
                                        v7 = v12 * 100 + 0.5
                                        v9.Text = format_2("%s %d%%", j, (math.floor(v7)))
                                    end

                                    v6 = true

                                    if not (v2 <= 0) then
                                        v6 = v11 <= 0
                                    end

                                    paintRatio(v9, v12, v6)
                                end
                            end

                            Attribute = a1.chassis:GetAttribute("HullIntegrity")
                            Attribute_2 = a1.chassis:GetAttribute("HullIntegrityMax")

                            if type(Attribute) ~= "number"
                                or type(Attribute_2) ~= "number"
                                or not (Attribute_2 > 0)
                                or not (Attribute < Attribute_2) then
                                Airframe.Visible = false
                            else
                                v10 = math.clamp(Attribute / Attribute_2, 0, 1)
                                Airframe.Visible = true
                                Airframe.Text = string.format("Airframe %d%%", (math.floor(v10 * 100 + 0.5)))

                                paintRatio(Airframe, v10, v10 <= 0.25)
                            end

                            for k5, n in pairs(a1.modulesforlabels) do
                                if n ~= nil then
                                    Attribute_3 = n:GetAttribute("Health")

                                    if not (n:GetAttribute("TotalHealth") / 2 <= Attribute_3) then
                                        if not ((n:GetAttribute("Health")) < n:GetAttribute("TotalHealth") / 2) then
                                            if (n:GetAttribute("Health")) <= 0 then
                                                k5.TextColor3 = Color3.new(0.4, 0.4, 0.4)
                                            elseif (n:GetAttribute("Health")) == n:GetAttribute("TotalHealth")
                                                and k5 then
                                                k5.TextColor3 = Color3.fromRGB(200, 200, 200)
                                            end
                                        elseif 0 < (n:GetAttribute("Health")) then
                                            new_3 = Color3.new
                                            v5 = (n:GetAttribute("Health")) / n:GetAttribute("TotalHealth")
                                                * 2
                                            k5.TextColor3 = new_3(1, v5, 0)
                                        elseif (n:GetAttribute("Health")) <= 0 then
                                            k5.TextColor3 = Color3.new(0.4, 0.4, 0.4)
                                        elseif (n:GetAttribute("Health")) == n:GetAttribute("TotalHealth") and k5 then
                                            k5.TextColor3 = Color3.fromRGB(200, 200, 200)
                                        end
                                    elseif (n:GetAttribute("Health")) ~= n:GetAttribute("TotalHealth") then
                                        new_2 = Color3.new
                                        v4 = ((n:GetAttribute("TotalHealth")) - n:GetAttribute("Health"))
                                            / (n:GetAttribute("TotalHealth") / 2)
                                        k5.TextColor3 = new_2(v4, 1, 0)
                                    elseif not ((n:GetAttribute("Health")) < n:GetAttribute("TotalHealth") / 2) then
                                        if (n:GetAttribute("Health")) <= 0 then
                                            k5.TextColor3 = Color3.new(0.4, 0.4, 0.4)
                                        elseif (n:GetAttribute("Health")) == n:GetAttribute("TotalHealth") and k5 then
                                            k5.TextColor3 = Color3.fromRGB(200, 200, 200)
                                        end
                                    elseif 0 < (n:GetAttribute("Health")) then
                                        new_3 = Color3.new
                                        v5 = (n:GetAttribute("Health")) / n:GetAttribute("TotalHealth") * 2
                                        k5.TextColor3 = new_3(1, v5, 0)
                                    elseif (n:GetAttribute("Health")) <= 0 then
                                        k5.TextColor3 = Color3.new(0.4, 0.4, 0.4)
                                    elseif (n:GetAttribute("Health")) == n:GetAttribute("TotalHealth") and k5 then
                                        k5.TextColor3 = Color3.fromRGB(200, 200, 200)
                                    end

                                    if not n
                                        or not n:GetAttribute("Health")
                                        or not n:GetAttribute("TotalHealth")
                                        or not ((n:GetAttribute("Health")) < n:GetAttribute("TotalHealth")) then
                                        k5.Visible = false
                                    else
                                        k5.Visible = true
                                    end

                                    if n and n:GetAttribute("Health") then
                                        if not ((n:GetAttribute("Health")) <= 0) then
                                            k5.TextStrokeTransparency = 1
                                        else
                                            k5.TextStrokeTransparency = 0.3
                                        end
                                    end
                                end
                            end

                            task.wait(0.4)
                        until not a1.chassis
                            or a1.chassis:GetAttribute("Dead") == true
                            or not workspace.Vehicles:FindFirstChild(a1.chassis.Name)
                    end
                )
                return
            end

            v6 = {
                Wing = true,
                Tail = true,
                Rotors = true,
                Elevator = true,
                Aileron = true,
                Flap = true,
            }
            u684 = {}
            u702 = {}
            u720 = {}

            function makeGroupLabel(a1_2) -- Line: 159; upvalues: a1 (val)
                local TextLabel = Instance.new("TextLabel")
                TextLabel.TextStrokeTransparency = 0.8
                TextLabel.AnchorPoint = Vector2.new(0, 0)
                TextLabel.BackgroundTransparency = 1
                TextLabel.BorderSizePixel = 0
                TextLabel.BackgroundColor3 = Color3.new(1, 1, 1)
                TextLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
                TextLabel.Text = a1_2
                TextLabel.Position = UDim2.new(0, 0, 0.5, 0)
                TextLabel.Size = UDim2.new(0, 0, 0.04, 0)
                TextLabel.AutomaticSize = Enum.AutomaticSize.X
                TextLabel.TextXAlignment = Enum.TextXAlignment.Left
                TextLabel.TextScaled = true
                TextLabel.Font = Enum.Font.Gotham
                TextLabel.Parent = a1.moduleframe
                TextLabel.Visible = false
                TextLabel.TextStrokeColor3 = Color3.fromRGB(138, 44, 44)

                return TextLabel
            end

            Airframe = makeGroupLabel("Airframe")
            Airframe.LayoutOrder = -1

            function paintRatio(a1, a2, a3) -- Line: 183
                if a2 >= 0.5 then
                    a1.TextColor3 = Color3.new((1 - a2) * 2, 1, 0)
                elseif not (a2 > 0) then
                    a1.TextColor3 = Color3.new(0.4, 0.4, 0.4)
                else
                    a1.TextColor3 = Color3.new(1, a2 * 2, 0)
                end

                a1.TextStrokeTransparency = if not a3 then 1 else 0.3
            end

            _next_2 = next
            hm = a1.hm
            v11 = nil
            local dispatchExit3 = nil

            for k8, i5 in _next_2, hm, v11 do
                local dispatch4 = 17

                while true do
                    if dispatch4 < 69 then
                        if dispatch4 < 53 then
                            if dispatch4 < 25 then
                                if dispatch4 < 21 then
                                    dispatch4 = if dispatch4 < 19 then
                                        if dispatch4 < 18 then
                                            if i5.Name == "Right Track" then 77 else 18
                                        else
                                            if i5.Name == "Left Track" then 77 else 19
                                    else
                                        if dispatch4 < 20 then
                                            if string.find(i5.Name, "Wheel") then 77 else 20
                                        else
                                            if i5.Name ~= "Fuselage" then 22 else 21
                                elseif dispatch4 < 23 then
                                    dispatch4 = if dispatch4 < 22 then
                                        77
                                    else
                                        if not v6[i5.Name] then 26 else 23
                                elseif dispatch4 < 24 then
                                    dispatch4 = if u684[i5.Name] then 25 else 24
                                else
                                    u684[i5.Name] = {}
                                    u702[i5.Name] = (makeGroupLabel(i5.Name))

                                    table.insert(u720, i5.Name)

                                    dispatch4 = 25
                                end
                            elseif not (dispatch4 < 49) then
                                dispatch4 = if dispatch4 < 51 then
                                    if dispatch4 < 50 then
                                        if i5.Name ~= "Fuel Tank" then 51 else 50
                                    else
                                        if v17 then 77 else 51
                                else
                                    if dispatch4 < 52 then
                                        if i5.Name ~= "Radiator" then 53 else 52
                                    else
                                        if v18 then 77 else 53
                            elseif not (dispatch4 < 47) then
                                dispatch4 = if dispatch4 < 48 then
                                    if i5.Name ~= "Ammunition" then 49 else 48
                                else
                                    if v15 then 77 else 49
                            elseif dispatch4 < 26 then
                                table.insert(u684[i5.Name], i5)

                                dispatch4 = 77
                            else
                                _next_3 = next
                                Children, Children_2 = a1.moduleframe:GetChildren()
                                local dispatchExit4 = nil

                                for k9, i6 in _next_3, Children, Children_2 do
                                    local dispatch5 = 27

                                    while true do
                                        if dispatch5 < 36 then
                                            if dispatch5 < 31 then
                                                if dispatch5 < 29 then
                                                    if not (dispatch5 < 28) then
                                                        dispatch5 = if i6.Text ~= "Ammunition" then 30 else 29
                                                    elseif not i6:IsA("TextLabel") then
                                                        break
                                                    else
                                                        dispatch5 = 28
                                                    end
                                                elseif dispatch5 < 30 then
                                                    v15 = true
                                                    break
                                                else
                                                    dispatch5 = if i6.Text ~= "Fuel Tank" then 32 else 31
                                                end
                                            elseif dispatch5 < 33 then
                                                if dispatch5 < 32 then
                                                    v17 = true
                                                    break
                                                else
                                                    dispatch5 = if i6.Text ~= "Radiator" then 34 else 33
                                                end
                                            elseif dispatch5 < 34 then
                                                v18 = true
                                                break
                                            else
                                                if not (dispatch5 < 35) then
                                                    v19 = true
                                                    break
                                                end

                                                dispatch5 = if i6.Text ~= "Missile" then 36 else 35
                                            end
                                        elseif dispatch5 < 41 then
                                            if dispatch5 < 38 then
                                                if not (dispatch5 < 37) then
                                                    v20 = true
                                                    break
                                                end

                                                dispatch5 = if i6.Text ~= "Secondary" then 38 else 37
                                            elseif dispatch5 < 39 then
                                                dispatch5 = if i6.Text ~= "APS Radar" then 40 else 39
                                            elseif dispatch5 < 40 then
                                                v21 = true
                                                break
                                            else
                                                dispatch5 = if i6.Text ~= "LWS" then 42 else 41
                                            end
                                        elseif dispatch5 < 43 then
                                            if dispatch5 < 42 then
                                                v22 = true
                                                break
                                            else
                                                dispatch5 = if i6.Text ~= "MAW" then 44 else 43
                                            end
                                        elseif dispatch5 < 44 then
                                            v2 = true
                                            break
                                        else
                                            if not (dispatch5 < 45) then
                                                v3 = true
                                                break
                                            end

                                            if i6.Text ~= "IRCM" then
                                                break
                                            else
                                                dispatch5 = 45
                                            end
                                        end
                                    end

                                    if dispatchExit4 then
                                        break
                                    end
                                end

                                dispatch4 = 47
                            end
                        elseif dispatch4 < 61 then
                            dispatch4 = if dispatch4 < 57 then
                                if dispatch4 < 55 then
                                    if dispatch4 < 54 then
                                        if i5.Name ~= "Missile" then 55 else 54
                                    else
                                        if v19 then 77 else 55
                                else
                                    if dispatch4 < 56 then
                                        if i5.Name ~= "Secondary" then 57 else 56
                                    else
                                        if v20 then 77 else 57
                            else
                                if dispatch4 < 59 then
                                    if dispatch4 < 58 then
                                        if i5.Name ~= "APS Radar" then 59 else 58
                                    else
                                        if v21 then 77 else 59
                                else
                                    if dispatch4 < 60 then
                                        if i5.Name ~= "LWS" then 61 else 60
                                    else
                                        if v22 then 77 else 61
                        elseif dispatch4 < 65 then
                            dispatch4 = if dispatch4 < 63 then
                                if dispatch4 < 62 then
                                    if i5.Name ~= "MAW" then 63 else 62
                                else
                                    if v2 then 77 else 63
                            else
                                if dispatch4 < 64 then
                                    if i5.Name ~= "IRCM" then 65 else 64
                                else
                                    if v3 then 77 else 65
                        elseif not (dispatch4 < 67) then
                            dispatch4 = if dispatch4 < 68 then
                                if i5:GetAttribute("Search") ~= true then 70 else 68
                            else
                                if i5:GetAttribute("Track") ~= true then 70 else 69
                        elseif dispatch4 < 66 then
                            dispatch4 = if i5.Name == "APS" then 77 else 66
                        else
                            v12 = Instance.new("TextLabel")
                            v12.TextStrokeTransparency = 0.8
                            v12.AnchorPoint = Vector2.new(0, 0)
                            v12.BackgroundTransparency = 1
                            v12.BorderSizePixel = 0
                            v12.BackgroundColor3 = Color3.new(1, 1, 1)
                            v12.TextColor3 = Color3.fromRGB(200, 200, 200)
                            dispatch4 = if i5.Name ~= "Radar" then 74 else 67
                        end
                    elseif dispatch4 < 85 then
                        if not (dispatch4 < 77) then
                            dispatch4 = if dispatch4 < 81 then
                                if dispatch4 < 79 then
                                    if dispatch4 < 78 then
                                        if i5.Name == "IRCM" then 104 else 78
                                    else
                                        if i5.Name == "MAW" then 104 else 79
                                else
                                    if dispatch4 < 80 then
                                        if i5.Name == "LWS" then 104 else 80
                                    else
                                        if i5.Name == "Engine" then 104 else 81
                            else
                                if dispatch4 < 83 then
                                    if dispatch4 < 82 then
                                        if i5.Name == "Transmission" then 104 else 82
                                    else
                                        if i5.Name == "Radio" then 104 else 83
                                else
                                    if dispatch4 < 84 then
                                        if i5.Name == "Horizontal Drive" then 104 else 84
                                    else
                                        if i5.Name == "Vertical Drive" then 104 else 85
                        elseif dispatch4 < 73 then
                            if dispatch4 < 71 then
                                if dispatch4 < 70 then
                                    v12.Text = "Radar"
                                    dispatch4 = 75
                                else
                                    dispatch4 = if i5:GetAttribute("Search") ~= true then 72 else 71
                                end
                            elseif dispatch4 < 72 then
                                v12.Text = "Search Radar"
                                dispatch4 = 75
                            else
                                dispatch4 = if i5:GetAttribute("Track") ~= true then 75 else 73
                            end
                        elseif dispatch4 < 75 then
                            if dispatch4 < 74 then
                                v12.Text = "Track Radar"
                            else
                                v12.Text = tostring(i5)
                            end

                            dispatch4 = 75
                        elseif dispatch4 < 76 then
                            v12.Position = UDim2.new(0, 0, 0.5, 0)
                            v12.Size = UDim2.new(0, 0, 0.04, 0)
                            v12.AutomaticSize = Enum.AutomaticSize.X
                            v12.TextXAlignment = Enum.TextXAlignment.Left
                            v12.TextStrokeTransparency = 0.8
                            v12.TextScaled = true
                            v12.Font = Enum.Font.Gotham
                            v12.Parent = a1.moduleframe
                            v12.Visible = false
                            v12.TextStrokeColor3 = Color3.fromRGB(138, 44, 44)
                            a1.modulesforlabels[v12] = i5
                            dispatch4 = if not (X < v12.AbsoluteSize.X) then 77 else 76
                        else
                            X = v12.AbsoluteSize.X
                            dispatch4 = 77
                        end
                    elseif dispatch4 < 93 then
                        dispatch4 = if dispatch4 < 89 then
                            if dispatch4 < 87 then
                                if dispatch4 < 86 then
                                    if i5.Name == "Cannon" then 104 else 86
                                else
                                    if i5.Name == "Breech" then 104 else 87
                            else
                                if dispatch4 < 88 then
                                    if i5.Name == "APS" then 104 else 88
                                else
                                    if i5.Name == "APS Radar" then 104 else 89
                        else
                            if dispatch4 < 91 then
                                if dispatch4 < 90 then
                                    if i5.Name == "Radar" then 104 else 90
                                else
                                    if i5.Name == "Secondary" then 104 else 91
                            else
                                if dispatch4 < 92 then
                                    if not string.find(i5.Name, "Wheel") then 94 else 92
                                else
                                    if not a1.wheeled then 94 else 93
                    elseif dispatch4 < 97 then
                        dispatch4 = if dispatch4 < 95 then
                            if dispatch4 < 94 then 104 else if i5.Name == "Ammunition" then 97 else 95
                        else
                            if dispatch4 < 96 then
                                if i5.Name == "Missile" then 97 else 96
                            else
                                if i5.Name ~= "Secondary" then 104 else 97
                    elseif dispatch4 < 99 then
                        dispatch4 = if dispatch4 < 98 then
                            98
                        else
                            if i5.Name == "Missile" then 104 else 99
                    elseif dispatch4 < 100 then
                        v12 = Instance.new("Attachment", i5)
                        v12.Name = "yok"
                        v12.Position = Vector3.new(0, 0, 0)
                        v13 = Instance.new("BillboardGui", v12)
                        v13.Enabled = false
                        v13.Size = UDim2.new(2, 0, 0.4, 0)
                        v13.Adornee = v12
                        v12 = Instance.new("TextLabel", v13)
                        v12.TextStrokeTransparency = 0.8
                        v12.BackgroundTransparency = 0.5
                        v12.RichText = true
                        v12.Text = "<font color=\"rgb(147,149,151)\">"
                            .. "Ammo"
                                .. "</font>"
                                    .. ": "
                                        .. "<font color=\"rgb(245,223,77)\">"
                                            .. (i5:GetAttribute("Ammo"))
                                                .. "/" .. (i5:GetAttribute("MaxAmmo")) .. "</font>"
                        v12.Size = UDim2.new(1, 0, 1, 0)
                        v12.AnchorPoint = Vector2.new(0.5, 0.5)
                        v12.Position = UDim2.new(0.5, 0, 0.5, 0)
                        v12.BackgroundColor3 = Color3.new(0, 0, 0)
                        v12.Font = Enum.Font.Gotham
                        v12.TextScaled = true
                        v12.TextColor3 = Color3.new(1, 1, 1)
                        v13.AlwaysOnTop = true
                        v13 = Instance.new("UICorner", v12)
                        v13.CornerRadius = UDim.new(0.2, 0)
                        dispatch4 = if i5:GetAttribute("Ammo") ~= 0 then 104 else 100
                    else
                        if not (dispatch4 < 104) then
                            task.defer(function() -- Line: 304; upvalues: a1 (val), k8 (val), i5 (val)
                                local _shared = shared
                                _shared.hmc = (a1.hm[k8]:GetAttributeChangedSignal("Health")):Connect(function()
                                    -- Line: 305
                                    -- upvalues: i5 (upval), a1 (upval)
                                    if i5.Name == "Ammunition" and (i5:GetAttribute("Health")) <= 0 then
                                        local _shared, _shared_2
                                        shared.currentammo = 1
                                        shared.ammobrought = 1
                                        local _next = next
                                        local ammoracktbl = shared.ammoracktbl

                                        for k, v in _next, ammoracktbl do
                                            if v ~= i5 then
                                                _shared = shared
                                                _shared.currentammo = _shared.currentammo
                                                    + v:GetAttribute("Ammo")
                                                _shared_2 = shared
                                                _shared_2.ammobrought = _shared_2.ammobrought
                                                    + v:GetAttribute("MaxAmmo")
                                            end
                                        end

                                        shared.ui3.ammoTextLbl.Text = "Ammo: "
                                            .. shared.currentammo .. "/" .. shared.ammobrought
                                    end
                                end)
                            end)
                            break
                        end

                        _next_4 = next
                        v14 = v1
                        v16 = nil
                        local dispatchExit5 = nil

                        for k10, i7 in _next_4, v14, v16 do
                            local dispatch6 = 101

                            while true do
                                if not (dispatch6 < 102) then
                                    i7.Transparency = 1
                                    break
                                end

                                if i5.Name ~= i7.Name then
                                    break
                                else
                                    dispatch6 = 102
                                end
                            end

                            if dispatchExit5 then
                                break
                            end
                        end

                        if not dispatchExit5 then end

                        dispatch4 = 104
                    end
                end

                if dispatchExit3 then
                    break
                end
            end

            dispatch = 106
        end
    end
end

return v1