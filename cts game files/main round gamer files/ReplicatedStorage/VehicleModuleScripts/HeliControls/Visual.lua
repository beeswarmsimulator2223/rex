-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliControls.Visual
-- Decompile time: 118.97 ms

local v1 = {}
local ViewportHud = require(game.ReplicatedStorage.VehicleModuleScripts.ViewportHud)

function v1.init(a1) -- Line: 4; upvalues: ViewportHud (val)
    local Airframe, Children, Children_2, PrimaryPart, X, _next, _next_2, _next_3, _next_4, cm, hm, makeGroupLabel,
        new, paintRatio, resourcetext, u685, u703, u721, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14,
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
                    local u988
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
                                u988 = Instance.new("TextLabel", v22)
                                u988.TextStrokeTransparency = 0.8
                                u988.BackgroundTransparency = 0.5
                                u988.RichText = true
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
                                u988.Text = v3 .. v4 .. v5 .. v6 .. v7 .. v8 .. "</font>"
                                u988.Size = UDim2.new(1, 0, 1, 0)
                                u988.AnchorPoint = Vector2.new(0.5, 0.5)
                                u988.Position = UDim2.new(0.5, 0, 0.5, 0)
                                u988.BackgroundColor3 = Color3.new(0, 0, 0)
                                u988.Font = Enum.Font.Gotham
                                u988.TextScaled = true
                                u988.TextColor3 = Color3.new(1, 1, 1)
                                v22.AlwaysOnTop = true
                                v2 = Instance.new("UICorner", u988)
                                v2.CornerRadius = UDim.new(0.2, 0)
                                v2 = (n:GetAttributeChangedSignal("resources")):Connect(
                                    ((function(u988) -- upvalues: n (val)
                                        return function() -- Line: 47; upvalues: u988 (val), n (val)
                                            if u988 then
                                                local v1 = math.floor(((n:GetAttribute("resources")) or 0) * 10 + 0.5)
                                                    / 10
                                                u988.Text = "<font color=\"rgb(147,149,151)\">"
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
                                    end)(u988))
                                )

                                table.insert(shared.heliConns, v2)

                                table.insert(
                                    shared.aoeitems,
                                    {n, v22, u988}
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
                    local u899 = Instance.new("TextLabel", a1.moduleframe)
                    u899.AnchorPoint = Vector2.new(0, 0)
                    u899.BackgroundTransparency = 1
                    u899.BorderSizePixel = 0
                    u899.BackgroundColor3 = Color3.new(1, 1, 1)
                    u899.TextColor3 = Color3.fromRGB(200, 200, 200)
                    u899.Text = tostring(a1.cm[k7])
                    u899.Position = UDim2.new(0, 0, 0.5, 0)
                    u899.Size = UDim2.new(0, 0, 0.04, 0)
                    u899.AutomaticSize = Enum.AutomaticSize.X
                    u899.TextXAlignment = Enum.TextXAlignment.Left
                    u899.TextStrokeTransparency = 0.8
                    u899.TextScaled = true
                    u899.Font = Enum.Font.Gotham
                    u899.TextStrokeColor3 = Color3.fromRGB(138, 44, 44)
                    a1.modulesforlabels[u899] = m

                    task.defer(function() -- Line: 133; upvalues: a1 (val), k7 (val), m (val), u899 (val)
                        local _shared = shared
                        _shared.crewattrc1 = (a1.cm[k7]:GetAttributeChangedSignal("Health")):Connect(function()
                            -- Line: 134
                            -- upvalues: m (upval), a1 (upval), k7 (upval), u899 (upval)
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
                                u899.TextColor3 = Color3.new(((a1.cm[k7]:GetAttribute("TotalHealth")) - a1.cm[k7]:GetAttribute("Health")) / (a1.cm[k7]:GetAttribute("TotalHealth") / 2), 1, 0)
                                return
                            end

                            if (a1.cm[k7]:GetAttribute("Health"))
                                    < a1.cm[k7]:GetAttribute("TotalHealth") / 2
                                and 0 < (a1.cm[k7]:GetAttribute("Health")) then
                                u899.TextColor3 = Color3.new(1, (a1.cm[k7]:GetAttribute("Health")) / a1.cm[k7]:GetAttribute("TotalHealth") * 2, 0)
                                return
                            end

                            if (a1.cm[k7]:GetAttribute("Health")) <= 0 then
                                u899.TextColor3 = Color3.new(0.4, 0.4, 0.4)
                                return
                            end

                            if (a1.cm[k7]:GetAttribute("Health"))
                                == a1.cm[k7]:GetAttribute("TotalHealth") then
                                u899.TextColor3 = Color3.fromRGB(200, 200, 200)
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
            if not (dispatch < 107) then
                task.delay(
                    2,
                    function()
                        -- Line: 329
                        -- upvalues: a1 (val), ViewportHud (upval), u721 (val), u703 (val), u685 (val), paintRatio (val)
                        -- upvalues: Airframe (val)
                        local Attribute, Attribute_2, Attribute_3, _next, _next_2, _next_3, format_2, new_2, new_3,
                            repairInputConns, repairMods, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10

                        repeat
                            v1 = 0
                            _next = next
                            repairMods = shared.repairMods or {}
                            v6 = nil

                            for k, v in _next, repairMods, v6 do
                                if not string.find(v.Name, "Wheel") then
                                    if (v:GetAttribute("Health")) == v:GetAttribute("TotalHealth") then
                                        v1 = v1 + 1
                                    end
                                elseif 0 < (v:GetAttribute("Health")) then
                                    v1 = v1 + 1
                                end
                            end

                            if v1 == #shared.repairMods or shared.repairing then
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
                                        ~= Enum.UserInputType.Gamepad1 then
                                        shared.makeRepairButton(if _G.LAST_INPUT ~= Enum.UserInputType.Touch then "Hold <b>" .. (_G.getKeybind("repair")) .. "</b> to repair" else "Hold to repair", "RepairLabel")
                                    else
                                        shared.makeRepairButton("Hold <b>" .. (_G.getKeybind("repair")) .. "</b> to repair", "RepairLabel")
                                    end
                                end
                            end

                            a1.moduleframe.Size = UDim2.new(0, shared.ui2.AbsoluteSize.X / 2, 0, shared.ui2.AbsoluteSize.Y)
                            ViewportHud.placeList(a1.moduleframe, shared.ui2.AbsoluteSize.X + 30)

                            for i2, j in ipairs(u721) do
                                v1 = u703[j]
                                v7 = 0
                                v8 = 0
                                v9 = 1
                                _next_3 = next
                                v2 = u685[j]

                                for k3, k4 in _next_3, v2 do
                                    v4 = k4:GetAttribute("Health") or 0
                                    v5 = k4:GetAttribute("TotalHealth") or 0
                                    v7 = v7 + v4
                                    v8 = v8 + v5

                                    if v5 > 0 and v4 / v5 < v9 then
                                        v9 = v4 / v5
                                    end
                                end

                                if not (v8 > 0) or not (v7 < v8) then
                                    v1.Visible = false
                                else
                                    v1.Visible = true
                                    v10 = v7 / v8

                                    if #u685[j] > 1 then
                                        format_2 = string.format
                                        v4 = v10 * 100 + 0.5
                                        v1.Text = format_2("%s %d%%", j, (math.floor(v4)))
                                    end

                                    v3 = true

                                    if not (v7 <= 0) then
                                        v3 = v9 <= 0
                                    end

                                    paintRatio(v1, v10, v3)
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
                                v6 = math.clamp(Attribute / Attribute_2, 0, 1)
                                Airframe.Visible = true
                                Airframe.Text = string.format("Airframe %d%%", (math.floor(v6 * 100 + 0.5)))

                                paintRatio(Airframe, v6, v6 <= 0.25)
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
                                            v2 = (n:GetAttribute("Health")) / n:GetAttribute("TotalHealth")
                                                * 2
                                            k5.TextColor3 = new_3(1, v2, 0)
                                        elseif (n:GetAttribute("Health")) <= 0 then
                                            k5.TextColor3 = Color3.new(0.4, 0.4, 0.4)
                                        elseif (n:GetAttribute("Health")) == n:GetAttribute("TotalHealth") and k5 then
                                            k5.TextColor3 = Color3.fromRGB(200, 200, 200)
                                        end
                                    elseif (n:GetAttribute("Health")) ~= n:GetAttribute("TotalHealth") then
                                        new_2 = Color3.new
                                        v10 = ((n:GetAttribute("TotalHealth")) - n:GetAttribute("Health"))
                                            / (n:GetAttribute("TotalHealth") / 2)
                                        k5.TextColor3 = new_2(v10, 1, 0)
                                    elseif not ((n:GetAttribute("Health")) < n:GetAttribute("TotalHealth") / 2) then
                                        if (n:GetAttribute("Health")) <= 0 then
                                            k5.TextColor3 = Color3.new(0.4, 0.4, 0.4)
                                        elseif (n:GetAttribute("Health")) == n:GetAttribute("TotalHealth") and k5 then
                                            k5.TextColor3 = Color3.fromRGB(200, 200, 200)
                                        end
                                    elseif 0 < (n:GetAttribute("Health")) then
                                        new_3 = Color3.new
                                        v2 = (n:GetAttribute("Health")) / n:GetAttribute("TotalHealth") * 2
                                        k5.TextColor3 = new_3(1, v2, 0)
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

            v6 = {Tail = true, Rotors = true}
            u685 = {}
            u703 = {}
            u721 = {}

            function makeGroupLabel(a1_2) -- Line: 160; upvalues: a1 (val)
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

            function paintRatio(a1, a2, a3) -- Line: 184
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
                    if dispatch4 < 70 then
                        if dispatch4 < 53 then
                            if dispatch4 < 25 then
                                if dispatch4 < 21 then
                                    dispatch4 = if dispatch4 < 19 then
                                        if dispatch4 < 18 then
                                            if i5.Name == "Right Track" then 78 else 18
                                        else
                                            if i5.Name == "Left Track" then 78 else 19
                                    else
                                        if dispatch4 < 20 then
                                            if string.find(i5.Name, "Wheel") then 78 else 20
                                        else
                                            if i5.Name ~= "Fuselage" then 22 else 21
                                elseif dispatch4 < 23 then
                                    dispatch4 = if dispatch4 < 22 then
                                        78
                                    else
                                        if not v6[i5.Name] then 26 else 23
                                elseif dispatch4 < 24 then
                                    dispatch4 = if u685[i5.Name] then 25 else 24
                                else
                                    u685[i5.Name] = {}
                                    u703[i5.Name] = (makeGroupLabel(i5.Name))

                                    table.insert(u721, i5.Name)

                                    dispatch4 = 25
                                end
                            elseif not (dispatch4 < 49) then
                                dispatch4 = if dispatch4 < 51 then
                                    if dispatch4 < 50 then
                                        if v15 then 78 else 50
                                    else
                                        if i5.Name ~= "Fuel Tank" then 52 else 51
                                else
                                    if dispatch4 < 52 then
                                        if v17 then 78 else 52
                                    else
                                        if i5.Name ~= "Radiator" then 54 else 53
                            elseif not (dispatch4 < 47) then
                                dispatch4 = if dispatch4 < 48 then
                                    48
                                else
                                    if i5.Name ~= "Ammunition" then 50 else 49
                            elseif dispatch4 < 26 then
                                table.insert(u685[i5.Name], i5)

                                dispatch4 = 78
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
                                        if v18 then 78 else 54
                                    else
                                        if i5.Name ~= "Missile" then 56 else 55
                                else
                                    if dispatch4 < 56 then
                                        if v19 then 78 else 56
                                    else
                                        if i5.Name ~= "Secondary" then 58 else 57
                            else
                                if dispatch4 < 59 then
                                    if dispatch4 < 58 then
                                        if v20 then 78 else 58
                                    else
                                        if i5.Name ~= "APS Radar" then 60 else 59
                                else
                                    if dispatch4 < 60 then
                                        if v21 then 78 else 60
                                    else
                                        if i5.Name ~= "LWS" then 62 else 61
                        elseif dispatch4 < 65 then
                            dispatch4 = if dispatch4 < 63 then
                                if dispatch4 < 62 then
                                    if v22 then 78 else 62
                                else
                                    if i5.Name ~= "MAW" then 64 else 63
                            else
                                if dispatch4 < 64 then
                                    if v2 then 78 else 64
                                else
                                    if i5.Name ~= "IRCM" then 66 else 65
                        elseif dispatch4 < 67 then
                            dispatch4 = if dispatch4 < 66 then
                                if v3 then 78 else 66
                            else
                                if i5.Name == "APS" then 78 else 67
                        elseif dispatch4 < 68 then
                            v12 = Instance.new("TextLabel")
                            v12.TextStrokeTransparency = 0.8
                            v12.AnchorPoint = Vector2.new(0, 0)
                            v12.BackgroundTransparency = 1
                            v12.BorderSizePixel = 0
                            v12.BackgroundColor3 = Color3.new(1, 1, 1)
                            v12.TextColor3 = Color3.fromRGB(200, 200, 200)
                            dispatch4 = if i5.Name ~= "Radar" then 75 else 68
                        else
                            dispatch4 = if dispatch4 < 69 then
                                if i5:GetAttribute("Search") ~= true then 71 else 69
                            else
                                if i5:GetAttribute("Track") ~= true then 71 else 70
                        end
                    elseif dispatch4 < 86 then
                        if not (dispatch4 < 78) then
                            dispatch4 = if dispatch4 < 82 then
                                if dispatch4 < 80 then
                                    if dispatch4 < 79 then
                                        if i5.Name == "IRCM" then 105 else 79
                                    else
                                        if i5.Name == "MAW" then 105 else 80
                                else
                                    if dispatch4 < 81 then
                                        if i5.Name == "LWS" then 105 else 81
                                    else
                                        if i5.Name == "Engine" then 105 else 82
                            else
                                if dispatch4 < 84 then
                                    if dispatch4 < 83 then
                                        if i5.Name == "Transmission" then 105 else 83
                                    else
                                        if i5.Name == "Radio" then 105 else 84
                                else
                                    if dispatch4 < 85 then
                                        if i5.Name == "Horizontal Drive" then 105 else 85
                                    else
                                        if i5.Name == "Vertical Drive" then 105 else 86
                        elseif dispatch4 < 74 then
                            if dispatch4 < 72 then
                                if dispatch4 < 71 then
                                    v12.Text = "Radar"
                                    dispatch4 = 76
                                else
                                    dispatch4 = if i5:GetAttribute("Search") ~= true then 73 else 72
                                end
                            elseif dispatch4 < 73 then
                                v12.Text = "Search Radar"
                                dispatch4 = 76
                            else
                                dispatch4 = if i5:GetAttribute("Track") ~= true then 76 else 74
                            end
                        elseif dispatch4 < 76 then
                            if dispatch4 < 75 then
                                v12.Text = "Track Radar"
                            else
                                v12.Text = tostring(i5)
                            end

                            dispatch4 = 76
                        elseif dispatch4 < 77 then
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
                            dispatch4 = if not (X < v12.AbsoluteSize.X) then 78 else 77
                        else
                            X = v12.AbsoluteSize.X
                            dispatch4 = 78
                        end
                    elseif dispatch4 < 94 then
                        dispatch4 = if dispatch4 < 90 then
                            if dispatch4 < 88 then
                                if dispatch4 < 87 then
                                    if i5.Name == "Cannon" then 105 else 87
                                else
                                    if i5.Name == "Breech" then 105 else 88
                            else
                                if dispatch4 < 89 then
                                    if i5.Name == "APS" then 105 else 89
                                else
                                    if i5.Name == "APS Radar" then 105 else 90
                        else
                            if dispatch4 < 92 then
                                if dispatch4 < 91 then
                                    if i5.Name == "Radar" then 105 else 91
                                else
                                    if i5.Name == "Secondary" then 105 else 92
                            else
                                if dispatch4 < 93 then
                                    if not string.find(i5.Name, "Wheel") then 95 else 93
                                else
                                    if not a1.wheeled then 95 else 94
                    elseif dispatch4 < 98 then
                        dispatch4 = if dispatch4 < 96 then
                            if dispatch4 < 95 then 105 else if i5.Name == "Ammunition" then 98 else 96
                        else
                            if dispatch4 < 97 then
                                if i5.Name == "Missile" then 98 else 97
                            else
                                if i5.Name ~= "Secondary" then 105 else 98
                    elseif dispatch4 < 100 then
                        dispatch4 = if dispatch4 < 99 then
                            99
                        else
                            if i5.Name == "Missile" then 105 else 100
                    elseif dispatch4 < 101 then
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
                        dispatch4 = if i5:GetAttribute("Ammo") ~= 0 then 105 else 101
                    else
                        if not (dispatch4 < 105) then
                            task.defer(function() -- Line: 305; upvalues: a1 (val), k8 (val), i5 (val)
                                local _shared = shared
                                _shared.hmc = (a1.hm[k8]:GetAttributeChangedSignal("Health")):Connect(function()
                                    -- Line: 306
                                    -- upvalues: i5 (upval), a1 (upval)
                                    if i5.Name == "Ammunition"
                                        and (i5:GetAttribute("Health")) <= 0
                                        and #shared.ammoracktbl > 0 then
                                        local currentammo = shared.currentammo
                                        local v1 = 0
                                        local v2 = 0
                                        local _next = next
                                        local ammoracktbl = shared.ammoracktbl

                                        for k, v in _next, ammoracktbl do
                                            if v ~= i5 and 0 < (v:GetAttribute("Health") or 0) then
                                                v1 = v1 + (v:GetAttribute("Ammo") or 0)
                                                v2 = v2 + (v:GetAttribute("MaxAmmo") or 0)
                                            end
                                        end

                                        local _shared = shared
                                        _shared.ammobrought = math.min(v2, shared.ammobrought)
                                        local _shared_3 = shared
                                        _shared_3.currentammo = math.clamp(math.min(v1, currentammo), 0, shared.ammobrought)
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
                            local dispatch6 = 102

                            while true do
                                if not (dispatch6 < 103) then
                                    i7.Transparency = 1
                                    break
                                end

                                if i5.Name ~= i7.Name then
                                    break
                                else
                                    dispatch6 = 103
                                end
                            end

                            if dispatchExit5 then
                                break
                            end
                        end

                        if not dispatchExit5 then end

                        dispatch4 = 105
                    end
                end

                if dispatchExit3 then
                    break
                end
            end

            dispatch = 107
        end
    end
end

return v1