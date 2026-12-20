-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.SpawnGui.OnClick
-- Decompile time: 119.74 ms

local u569 = false
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local v1 = game:GetService("GuiService")
local v2 = game:GetService("SoundService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = game.Players.LocalPlayer
shared.RTB = false
shared.mouseEn = false
shared.kbEn = false
shared.zoomed = Instance.new("BoolValue")
local v3 = LocalPlayer:WaitForChild("PlayerGui")
local Notification = require(game.ReplicatedStorage:WaitForChild("Notification"))
local Notifications = (v3:WaitForChild("Notifications")):WaitForChild("Notifications")
local u64 = nil
local u65 = nil
local u67 = false

function v3() -- Line: 25
    return workspace:GetAttribute("spawn_wave_enabled") == true
end

local function waveQueued() -- Line: 29; upvalues: LocalPlayer (val), u67 (ref)
    if not (workspace:GetAttribute("spawn_wave_enabled") == true) then
        return false
    end

    if LocalPlayer:GetAttribute("spawn_wave_queued") ~= true then
        return u67
    end

    u67 = false

    return true
end

local u70 = false
local CC = require(ReplicatedStorage:WaitForChild("CC"))
local defaultkeybinds = require(game.ReplicatedStorage:WaitForChild("defaultkeybinds"))

if UserInputService.MouseEnabled or v1:IsTenFootInterface() then
    shared.mouseEn = true
end

if (game:GetService("VRService")):GetUserCFrameEnabled(Enum.UserCFrame.Head) then
    print("bye")
    LocalPlayer:Kick("VR is not supported in this game. (S-110)")
end

if UserInputService.KeyboardEnabled then
    shared.kbEn = true
end

if UserInputService.TouchEnabled
    and not v1:IsTenFootInterface()
    and not shared.kbEn
    and not shared.mouseEn then
    shared.isMobile = true
end

local function comma_value(a1) -- Line: 65
    local v1, v2
    local v3 = a1

    repeat
        v1, v2 = string.gsub(v3, "^(-?%d+)(%d%d%d)", "%1,%2")
        v3 = v1
    until v2 == 0

    return v3
end

local u131 = {"slot1", "slot2", "slot3", "slot4", "slot5"}
local v4 = script.Parent:WaitForChild("slot5")
local change = v4:WaitForChild("change")
local loadouts = v4:WaitForChild("loadouts")
local u155 = loadouts:WaitForChild("options")
local v5 = u155:WaitForChild("create")
local template = u155:WaitForChild("template")
local loadouttooltip = script.Parent:WaitForChild("loadouttooltip", 15)
local lbl = loadouttooltip

if lbl then
    lbl = loadouttooltip:WaitForChild("lbl", 5)
end

local loadoutopts = script.Parent:WaitForChild("loadoutopts")
local list = loadoutopts:WaitForChild("list")
local template_2 = list:WaitForChild("template")
local loadoutfocus = script.Parent:WaitForChild("loadoutfocus")
local u197 = {Rocket = "rbxassetid://108669069345174", Missile = "rbxassetid://78611387672975"}
local u200 = {
    Missile = true,
    Rocket = true,
    Gun = true,
    Bomb = true,
    Pylon = true,
}
local u201 = {Missile = true, Rocket = true, Gun = true, Bomb = true}
local HeliLoadout = ReplicatedStorage:WaitForChild("HeliLoadout", 15)
local u213 = nil
local u214 = nil
local u215 = {}
local u216 = {}
local u217 = {}
local u218 = nil
local u219 = nil
local u220 = nil
change.Visible = false
loadouts.Visible = false
loadoutopts.Visible = false
loadoutfocus.Visible = false

if loadouttooltip then
    loadouttooltip.Visible = false
end

local Position = loadouttooltip

if Position then
    Position = loadouttooltip.Position
end

local function lo_tip(a1, a2, a3)
    -- Line: 123
    -- upvalues: loadouttooltip (val), lbl (val), loadoutopts (val), Position (val), loadouts (val)
    if loadouttooltip and lbl then
        a1.Selectable = true

        local function showTip()
            -- Line: 129
            -- upvalues: lbl (upval), a2 (val), loadoutopts (upval), loadouttooltip (upval), Position (upval)
            -- upvalues: loadouts (upval)
            lbl.Text = a2

            if loadoutopts.Visible then
                loadouttooltip.Position = Position
            elseif not loadouts.Visible then
                loadouttooltip.Position = UDim2.new(0.985, 0, 0.725, 0)
            else
                loadouttooltip.Position = UDim2.new(0.985, 0, 0.46, 0)
            end

            loadouttooltip.Visible = true
        end

        local function hideTip() -- Line: 141; upvalues: loadouttooltip (upval)
            loadouttooltip.Visible = false
        end

        table.insert(a3, (a1.MouseEnter:Connect(showTip)))
        table.insert(a3, (a1.MouseLeave:Connect(hideTip)))
        table.insert(a3, (a1.SelectionGained:Connect(showTip)))
        table.insert(a3, (a1.SelectionLost:Connect(hideTip)))
    end
end

local function lo_gethardpoints(a1) -- Line: 151; upvalues: u200 (val)
    local v1 = {}

    for k, v in pairs(a1:GetDescendants()) do
        if v:IsA("Attachment")
            and u200[v.Name]
            and v.Parent
            and v.Parent:IsA("BasePart") then
            table.insert(v1, v)
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 159
            if a1.Name ~= a2.Name then
                return a1.Name < a2.Name
            end

            local Name = a1.Parent and a1.Parent.Name or ""
            local Name_2 = a2.Parent and a2.Parent.Name or ""

            if Name ~= Name_2 then
                return Name < Name_2
            end

            local Position_2 = a1.Position
            local Position = a2.Position

            if Position_2.X ~= Position.X then
                return Position_2.X < Position.X
            end

            if Position_2.Y ~= Position.Y then
                return Position_2.Y < Position.Y
            end

            return Position_2.Z < Position.Z
        end
    )

    local v2 = {}
    local v3 = {}

    for i, i2 in ipairs(v1) do
        v3[i2.Name] = (v3[i2.Name] or 0) + 1
        table.insert(
            v2,
            {
                key = i2.Name .. "#" .. v3[i2.Name],
                att = i2,
                type = i2.Name,
            }
        )
    end

    return v2
end

local function lo_getpylonhardpoints(a1) -- Line: 176; upvalues: u201 (val)
    local v1 = {}

    for k, v in pairs(a1:GetDescendants()) do
        if v:IsA("Attachment")
            and u201[v.Name]
            and v.Parent
            and v.Parent:IsA("BasePart") then
            table.insert(v1, v)
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 183
            if a1.Name ~= a2.Name then
                return a1.Name < a2.Name
            end

            local Name = a1.Parent and a1.Parent.Name or ""
            local Name_2 = a2.Parent and a2.Parent.Name or ""

            if Name ~= Name_2 then
                return Name < Name_2
            end

            local Position_2 = a1.Position
            local Position = a2.Position

            if Position_2.X ~= Position.X then
                return Position_2.X < Position.X
            end

            if Position_2.Y ~= Position.Y then
                return Position_2.Y < Position.Y
            end

            return Position_2.Z < Position.Z
        end
    )

    local v2 = {}
    local v3 = {}

    for i, i2 in ipairs(v1) do
        v3[i2.Name] = (v3[i2.Name] or 0) + 1
        table.insert(
            v2,
            {
                key = i2.Name .. "#" .. v3[i2.Name],
                att = i2,
                type = i2.Name,
            }
        )
    end

    return v2
end

local function lo_mountpart(a1, a2) -- Line: 200
    local PrimaryPart = a1:IsA("Model") and a1.PrimaryPart

    if PrimaryPart and PrimaryPart.Name == a2 and PrimaryPart:FindFirstChildWhichIsA("Attachment") then
        return PrimaryPart
    end

    return nil
end

local function lo_allowedset(a1) -- Line: 208
    local v1 = nil

    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("ModuleScript") and v.Name:lower() == "allowed" then
            v1 = v
            break
        end
    end

    if v1 and v1:IsA("ModuleScript") then
        local success, err = pcall(require, v1)

        if success and typeof(err) == "table" then
            local v2 = {}
            v1 = 0

            for k, i2 in pairs(err) do
                if typeof(i2) == "string" then
                    v2[(i2:lower())] = true
                    v1 = v1 + 1
                end
            end

            if v1 == 0 then
                return nil
            end

            return v2
        end

        return nil
    end

    return nil
end

local function lo_eligible(a1) -- Line: 230; upvalues: ReplicatedStorage (val), lo_allowedset (val)
    local Name, PrimaryPart, PrimaryPart_2, PrimaryPart_3, PrimaryPart_4, PrimaryPart_5, PrimaryPart_6, PrimaryPart_7,
        PrimaryPart_8, v1, v2
    local v3 = {}
    local Loadouts = ReplicatedStorage:FindFirstChild("Loadouts")
    local v4 = tonumber((a1:GetAttribute("MaxLoad"))) or (1 / 0)

    if not Loadouts then
        return v3
    end

    local v5 = a1.Name == "Pylon"
    local v6 = lo_allowedset(a1)

    for k, v in pairs(Loadouts:GetChildren()) do
        if not v5 then
            Name = a1.Name
            PrimaryPart_6 = v:IsA("Model") and v.PrimaryPart
            v2 = if not PrimaryPart_6 then
                nil
            else
                if PrimaryPart_6.Name ~= Name then
                    nil
                else
                    if not PrimaryPart_6:FindFirstChildWhichIsA("Attachment") then nil else PrimaryPart_6

            if v2 then
                PrimaryPart_7 = v:IsA("Model") and v.PrimaryPart
                v2 = not (if not PrimaryPart_7 then
                    nil
                else
                    if PrimaryPart_7.Name ~= "Pylon" then
                        nil
                    else
                        if not PrimaryPart_7:FindFirstChildWhichIsA("Attachment") then nil else PrimaryPart_7)
            end
        else
            PrimaryPart = v:IsA("Model") and v.PrimaryPart
            v2 = if not PrimaryPart then
                nil
            else
                if PrimaryPart.Name ~= "Pylon" then
                    nil
                else
                    if not PrimaryPart:FindFirstChildWhichIsA("Attachment") then nil else PrimaryPart

            if not v2 then
                PrimaryPart_2 = v:IsA("Model") and v.PrimaryPart
                v2 = if not PrimaryPart_2 then
                    nil
                else
                    if PrimaryPart_2.Name ~= "Missile" then
                        nil
                    else
                        if not PrimaryPart_2:FindFirstChildWhichIsA("Attachment") then nil else PrimaryPart_2

                if not v2 then
                    PrimaryPart_3 = v:IsA("Model") and v.PrimaryPart
                    v2 = if not PrimaryPart_3 then
                        nil
                    else
                        if PrimaryPart_3.Name ~= "Rocket" then
                            nil
                        else
                            if not PrimaryPart_3:FindFirstChildWhichIsA("Attachment") then
                                nil
                            else
                                PrimaryPart_3

                    if not v2 then
                        PrimaryPart_4 = v:IsA("Model") and v.PrimaryPart
                        v2 = if not PrimaryPart_4 then
                            nil
                        else
                            if PrimaryPart_4.Name ~= "Gun" then
                                nil
                            else
                                if not PrimaryPart_4:FindFirstChildWhichIsA("Attachment") then
                                    nil
                                else
                                    PrimaryPart_4

                        if not v2 then
                            PrimaryPart_5 = v:IsA("Model") and v.PrimaryPart
                            v2 = if not PrimaryPart_5 then
                                nil
                            else
                                if PrimaryPart_5.Name ~= "Bomb" then
                                    nil
                                else
                                    if not PrimaryPart_5:FindFirstChildWhichIsA("Attachment") then
                                        nil
                                    else
                                        PrimaryPart_5
                        end
                    end
                end
            end
        end

        v1 = v2

        if v1 and v6 and not v6[v.Name:lower()] then
            v1 = false
        end

        if v1 then
            v2 = tonumber((v:GetAttribute("Mass")))

            if not v2 then
                if not v5 then
                    v2 = nil
                else
                    PrimaryPart_8 = v:IsA("Model") and v.PrimaryPart
                    v2 = if not (if not PrimaryPart_8 then
                        nil
                    else
                        if PrimaryPart_8.Name ~= "Pylon" then
                            nil
                        else
                            if not PrimaryPart_8:FindFirstChildWhichIsA("Attachment") then
                                nil
                            else
                                PrimaryPart_8) then
                        nil
                    else
                        0
                end
            end

            if v2 and v2 <= v4 then
                table.insert(v3, v)
            end
        end
    end

    table.sort(
        v3,
        function(a1, a2) -- Line: 256
            return a1.Name < a2.Name
        end
    )

    return v3
end

local function lo_finditem(a1) -- Line: 260; upvalues: ReplicatedStorage (val)
    if typeof(a1) == "string" and a1 ~= "" then
        local Loadouts = ReplicatedStorage:FindFirstChild("Loadouts")
        return Loadouts and Loadouts:FindFirstChild(a1) or nil
    end

    return nil
end

local function lo_icon(a1, a2) -- Line: 266; upvalues: ReplicatedStorage (val), u197 (val)
    local v1

    if not a1 then
        return ""
    end

    if typeof(a1) ~= "string" then
        v1 = nil
    elseif a1 ~= "" then
        local Loadouts = ReplicatedStorage:FindFirstChild("Loadouts")
        v1 = Loadouts and Loadouts:FindFirstChild(a1) or nil
    else
        v1 = nil
    end

    return v1 and v1:GetAttribute("Icon") or u197[a2] or ""
end

local u257 = {
    IR = "rgb(255, 100, 100)",
    ARH = "rgb(120, 200, 255)",
    SARH = "rgb(120, 200, 255)",
    ARM = "rgb(255, 200, 90)",
    SALH = "rgb(160, 255, 160)",
    Laser = "rgb(160, 255, 160)",
    TV = "rgb(200, 160, 255)",
    MCLOS = "rgb(200, 200, 200)",
    SACLOS = "rgb(200, 200, 200)",
    default = "rgb(220, 220, 220)",
}

local function lo_seeker(a1) -- Line: 285; upvalues: ReplicatedStorage (val)
    local Config, Shells, v1

    if not a1 then
        return nil
    end

    local Attribute = a1:GetAttribute("SeekerType")

    if typeof(Attribute) == "string" and Attribute ~= "" then
        return Attribute
    end

    local Attribute_2 = a1:GetAttribute("MunitionType")

    if typeof(Attribute_2) ~= "string" then
        Config = a1:FindFirstChild("Config")
        Shells = Config and Config:FindFirstChild("Shells")

        if Shells then
            for k, v in pairs(Shells:GetChildren()) do
                v1 = v:FindFirstChild("ATGMType")

                if v1 and v1:IsA("StringValue") and v1.Value ~= "" then
                    Attribute_2 = v1.Value
                    break
                end
            end
        end
    elseif Attribute_2 == "" then
        Config = a1:FindFirstChild("Config")
        Shells = Config and Config:FindFirstChild("Shells")

        if Shells then
            for k2, i in pairs(Shells:GetChildren()) do
                v1 = i:FindFirstChild("ATGMType")

                if v1 and v1:IsA("StringValue") and v1.Value ~= "" then
                    Attribute_2 = v1.Value
                    break
                end
            end
        end
    end

    if typeof(Attribute_2) ~= "string" or Attribute_2 == "" then
        Attribute_2 = a1.Name
    end

    local VehicleModuleScripts = ReplicatedStorage:FindFirstChild("VehicleModuleScripts")
    local ATGMTypes = VehicleModuleScripts and VehicleModuleScripts:FindFirstChild("ATGMTypes")
    v1 = ATGMTypes and ATGMTypes:FindFirstChild(Attribute_2)

    if not v1 then
        return nil
    end

    local Attribute_3 = v1:GetAttribute("SeekerType")

    return not (typeof(Attribute_3) ~= "string") and not (Attribute_3 == "") and Attribute_3 or "IR"
end

local function lo_settype(a1, a2) -- Line: 316; upvalues: lo_seeker (val), u257 (val)
    local v1
    local type_2 = a1:FindFirstChild("type", true)

    if not type_2 then
        return
    end

    if not type_2:IsA("TextLabel") and not type_2:IsA("TextButton") and not type_2:IsA("TextBox") then
        return
    end

    local Attribute = a2 and a2:GetAttribute("MunitionType")
    local v2 = not (typeof(Attribute) ~= "string") and Attribute or ""
    local v3 = lo_seeker(a2)

    if v3 then
        v1 = ("<font color=\"%*\">%*</font>"):format(u257[v3] or "rgb(220, 220, 220)", v3)
        v2 = not (v2 == "") and v2 .. " | " .. v1 or v1
    end

    v3 = a2 and tonumber((a2:GetAttribute("Tier")))

    if v3 then
        v1 = ("<font color=\"rgb(255, 200, 90)\">T%*</font>"):format(v3)
        v2 = not (v2 == "") and v2 .. " | " .. v1 or v1
    end

    type_2.RichText = true
    type_2.Text = v2
end

local function lo_activeset() -- Line: 336; upvalues: u214 (ref)
    return u214 and u214.sets and u214.sets[tonumber(u214.active) or 1] or nil
end

local function lo_pveallowed() -- Line: 340; upvalues: RunService (val)
    local v1 = true

    if workspace:GetAttribute("custom") ~= true then
        v1 = RunService:IsStudio()
    end

    return v1
end

local function lo_activesethaspve() -- Line: 344; upvalues: RunService (val), u214 (ref), ReplicatedStorage (val)
    local v1
    local v2 = true

    if workspace:GetAttribute("custom") ~= true then
        v2 = RunService:IsStudio()
    end

    if v2 then
        return false
    end

    v2 = u214 and u214.sets and u214.sets[tonumber(u214.active) or 1] or nil

    if not v2 then
        return false
    end

    local Loadouts = ReplicatedStorage:FindFirstChild("Loadouts")

    if not Loadouts then
        return false
    end

    for k, v in pairs(v2) do
        v1 = false

        if typeof(v) == "string" then
            v1 = Loadouts:FindFirstChild(v)
        end

        if v1 and v1:GetAttribute("PvE") then
            return true
        end
    end

    return false
end

local function lo_clear(a1) -- Line: 359
    for k, v in pairs(a1:GetChildren()) do
        if v:GetAttribute("lo_clone") then
            v:Destroy()
        end
    end
end

local function lo_disconnect(a1) -- Line: 365
    for k, v in pairs(a1) do
        v:Disconnect()

        a1[k] = nil
    end
end

local u275 = nil

local function lo_op(a1, a2, a3, a4) -- Line: 374; upvalues: HeliLoadout (val), u213 (ref), u214 (ref), u275 (ref)
    if HeliLoadout and u213 then
        local u6 = u213
        task.spawn(function()
            -- Line: 377
            -- upvalues: HeliLoadout (upval), a1 (val), u6 (val), a2 (val), a3 (val), a4 (val), u213 (upval)
            -- upvalues: u214 (upval), u275 (upval)
            local success, err = pcall(function()
                -- Line: 378
                -- upvalues: HeliLoadout (upval), a1 (upval), u6 (upval), a2 (upval), a3 (upval), a4 (upval)
                return HeliLoadout:InvokeServer(a1, u6, a2, a3, a4)
            end)

            if success and err and u213 == u6 then
                u214 = err
                u275()

                return
            end

            if not success then
                local v1 = a1
                warn((("[heliloadout] %* errored: %*"):format(v1, err)))

                return
            end

            if not err then
                local v2 = u6
                warn((("[heliloadout] server rejected %* for %*"):format(a1, v2)))
            end
        end)
    end
end

local function lo_displayorder(a1) -- Line: 409
    local v1 = {}

    for i, v in ipairs(a1) do
        if v.type == "Pylon" then
            table.insert(v1, v)
        end
    end

    for i2, i3 in ipairs(a1) do
        if i3.type ~= "Pylon" then
            table.insert(v1, i3)
        end
    end

    return v1
end

local function lo_refreshchange()
    -- Line: 420
    -- upvalues: change (val), lo_clear (val), u214 (ref), ReplicatedStorage (val), u197 (val), lo_settype (val)
    -- upvalues: lo_tip (val), u216 (val), lo_displayorder (val), u215 (ref), lo_getpylonhardpoints (val)
    local Loadouts, PrimaryPart, v1, v2, v3, v4, v5
    local list = change:FindFirstChild("list")
    local template = list

    if template then
        template = list:FindFirstChild("template")
    end

    if not template then
        return
    end

    lo_clear(list)

    local v6 = u214 and u214.sets and u214.sets[tonumber(u214.active) or 1] or nil

    local function addIcon(a1, a2, a3, a4)
        -- Line: 427
        -- upvalues: template (val), ReplicatedStorage (upval), u197 (upval), lo_settype (upval), list (val)
        -- upvalues: lo_tip (upval), u216 (upval)
        local v1, v2
        local v3 = template:Clone()

        v3:SetAttribute("lo_clone", true)

        v3.Name = a2
        local icon = v3:FindFirstChild("icon")

        if icon then
            if not a1 then
                v1 = "rbxassetid://4335485422"
            else
                if a1 then
                    local v4

                    if typeof(a1) ~= "string" then
                        v4 = nil
                    elseif a1 ~= "" then
                        local Loadouts = ReplicatedStorage:FindFirstChild("Loadouts")
                        v4 = Loadouts and Loadouts:FindFirstChild(a1) or nil
                    else
                        v4 = nil
                    end

                    v1 = v4 and v4:GetAttribute("Icon") or u197[a3] or ""
                else
                    v1 = ""
                end

                if not v1 then
                    v1 = "rbxassetid://4335485422"
                end
            end

            icon.Image = v1
        end

        v1 = lo_settype

        if typeof(a1) ~= "string" then
            v2 = nil
        elseif a1 ~= "" then
            local v5 = ReplicatedStorage:FindFirstChild("Loadouts")
            v2 = v5 and v5:FindFirstChild(a1) or nil
        else
            v2 = nil
        end

        v1(v3, v2)

        v3.Visible = true
        v3.Parent = list

        lo_tip(v3, a4, u216)
    end

    for i, v in ipairs((lo_displayorder(u215))) do
        v5 = v6 and v6[v.key]
        v1 = false

        if v.type == "Pylon" and v5 then
            Loadouts = ReplicatedStorage:FindFirstChild("Loadouts")
            v2 = Loadouts and Loadouts:FindFirstChild(v5)

            if v2 then
                PrimaryPart = v2:IsA("Model") and v2.PrimaryPart

                if if not PrimaryPart then
                    nil
                else
                    if PrimaryPart.Name ~= "Pylon" then
                        nil
                    else
                        if not PrimaryPart:FindFirstChildWhichIsA("Attachment") then nil else PrimaryPart then
                    for i2, i3 in ipairs((lo_getpylonhardpoints(v2))) do
                        v3 = v.key .. "." .. i3.key
                        v4 = v6[v3]

                        if v4 then
                            addIcon(v4, v3, i3.type, (("%* (%*)"):format(v4, v5)))

                            v1 = true
                        end
                    end
                end
            end
        end

        if not v1 then
            addIcon(v5, v.key, v.type, v5 or "Empty")
        end
    end
end

local function lo_openpicker(a1, a2, a3, a4)
    -- Line: 464
    -- upvalues: u218 (ref), loadoutfocus (val), loadoutopts (val), u217 (val), lo_clear (val), list (val)
    -- upvalues: loadouttooltip (val), u219 (ref), u220 (ref), ReplicatedStorage (val), template_2 (val)
    -- upvalues: RunService (val), u197 (val), lo_settype (val), lo_tip (val), Notification (val), Notifications (val)
    -- upvalues: HeliLoadout (val), u213 (ref), u214 (ref), u275 (ref), lo_eligible (val), lo_allowedset (val)
    local v1
    local key = a4

    if not key then
        key = a2.key
    end

    local v2 = a1 .. "|" .. key

    if u218 == v2 then
        loadoutfocus.Visible = false
        loadoutopts.Visible = false
        v1 = u217

        for k5, n in pairs(v1) do
            n:Disconnect()

            v1[k5] = nil
        end

        lo_clear(list)

        if loadouttooltip then
            loadouttooltip.Visible = false
        end

        if u219 and u220 then
            u219.BackgroundColor3 = u220
        end

        u218 = nil
        u219 = nil
        u220 = nil

        return
    end

    loadoutfocus.Visible = false
    loadoutopts.Visible = false
    v1 = u217

    for k, v in pairs(v1) do
        v:Disconnect()

        v1[k] = nil
    end

    lo_clear(list)

    if loadouttooltip then
        loadouttooltip.Visible = false
    end

    if u219 and u220 then
        u219.BackgroundColor3 = u220
    end

    u218 = nil
    u219 = nil
    u220 = nil
    u218 = v2

    if a3 then
        u219 = a3
        u220 = a3.BackgroundColor3
        local THEME = ReplicatedStorage:FindFirstChild("THEME")

        if THEME then
            a3.BackgroundColor3 = THEME.Value
        end
    end

    loadoutfocus.Visible = true
    loadoutopts.Visible = true

    for k2, i in pairs(list:GetChildren()) do
        if i:IsA("GuiObject")
            and i.Name ~= "template"
            and not i:GetAttribute("lo_clone")
            and i.Visible then
            i.Visible = false
        end
    end

    v1 = a2.type == "Pylon"

    local function addopt(a1_2)
        -- Line: 495
        -- upvalues: template_2 (upval), RunService (upval), a2 (val), ReplicatedStorage (upval), u197 (upval)
        -- upvalues: lo_settype (upval), list (upval), lo_tip (upval), u217 (upval), Notification (upval)
        -- upvalues: Notifications (upval), a1 (val), key (val), HeliLoadout (upval), u213 (upval), u214 (upval)
        -- upvalues: u275 (upval), loadoutfocus (upval), loadoutopts (upval), lo_clear (upval), loadouttooltip (upval)
        -- upvalues: u219 (upval), u220 (upval), u218 (upval)
        local v1 = template_2:Clone()
        v1:SetAttribute("lo_clone", true)

        v1.Name = a1_2 and a1_2.Name or "empty"
        local u34 = a1_2

        if u34 then
            u34 = false

            if a1_2:GetAttribute("PvE") == true then
                local v2 = true

                if workspace:GetAttribute("custom") ~= true then
                    v2 = RunService:IsStudio()
                end

                u34 = not v2
            end
        end

        local icon = v1:FindFirstChild("icon")

        if icon then
            local v3

            if not a1_2 then
                v3 = "rbxassetid://3944676352"
            else
                local Name_2 = a1_2.Name
                local type_2 = a2.type

                if Name_2 then
                    local v4

                    if typeof(Name_2) ~= "string" then
                        v4 = nil
                    elseif Name_2 ~= "" then
                        local Loadouts = ReplicatedStorage:FindFirstChild("Loadouts")
                        v4 = Loadouts and Loadouts:FindFirstChild(Name_2) or nil
                    else
                        v4 = nil
                    end

                    v3 = v4 and v4:GetAttribute("Icon") or u197[type_2] or ""
                else
                    v3 = ""
                end

                if not v3 then
                    v3 = "rbxassetid://3944676352"
                end
            end

            icon.Image = v3

            if u34 then
                icon.ImageTransparency = 0.6
            end
        end

        lo_settype(v1, a1_2)

        v1.Visible = true
        v1.Parent = list

        lo_tip(v1, a1_2 and a1_2.Name or "Empty", u217)

        table.insert(
            u217,
            (v1.MouseButton1Click:Connect(function()
                -- Line: 512
                -- upvalues: u34 (val), Notification (upval), Notifications (upval), a1_2 (val), a1 (upval), key (upval)
                -- upvalues: HeliLoadout (upval), u213 (upval), u214 (upval), u275 (upval), loadoutfocus (upval)
                -- upvalues: loadoutopts (upval), u217 (upval), lo_clear (upval), list (upval), loadouttooltip (upval)
                -- upvalues: u219 (upval), u220 (upval), u218 (upval)
                local Name

                if u34 then
                    Notification.New(
                        Notifications,
                        ("%* is PvE only!"):format(a1_2.Name),
                        false,
                        {TextColor3 = Color3.fromRGB(255, 82, 47)}
                    )
                    return
                end

                local u18 = a1
                local u19 = key

                if not a1_2 then
                    Name = false
                else
                    Name = a1_2.Name

                    if not Name then
                        Name = false
                    end
                end

                if HeliLoadout and u213 then
                    local u26 = u213
                    local spawn = task.spawn
                    local u28 = "assign"

                    spawn(function()
                        -- Line: 377
                        -- upvalues: HeliLoadout (upval), u28 (val), u26 (val), u18 (val), u19 (val), Name (val)
                        -- upvalues: u213 (upval), u214 (upval), u275 (upval)
                        local success, err = pcall(function()
                            -- Line: 378
                            -- upvalues: HeliLoadout (upval), u28 (upval), u26 (upval), u18 (upval), u19 (upval)
                            -- upvalues: Name (upval)
                            return HeliLoadout:InvokeServer(u28, u26, u18, u19, Name)
                        end)

                        if success and err and u213 == u26 then
                            u214 = err
                            u275()

                            return
                        end

                        if not success then
                            local v1 = u28
                            warn((("[heliloadout] %* errored: %*"):format(v1, err)))

                            return
                        end

                        if not err then
                            local v2 = u26
                            warn((("[heliloadout] server rejected %* for %*"):format(u28, v2)))
                        end
                    end)
                end

                loadoutfocus.Visible = false
                loadoutopts.Visible = false
                local v1 = u217

                for k, v in pairs(v1) do
                    v:Disconnect()

                    v1[k] = nil
                end

                lo_clear(list)

                if loadouttooltip then
                    loadouttooltip.Visible = false
                end

                if u219 and u220 then
                    u219.BackgroundColor3 = u220
                end

                u218 = nil
                u219 = nil
                u220 = nil
            end))
        )
    end

    addopt(nil)

    for i2, j in ipairs((lo_eligible(a2.att))) do
        addopt(j)
    end

    local Loadouts = ReplicatedStorage:FindFirstChild("Loadouts")

    if Loadouts then
        local Loadouts_2, Name, Name_2, PrimaryPart, PrimaryPart_2, PrimaryPart_3, PrimaryPart_4, PrimaryPart_5,
            PrimaryPart_6, PrimaryPart_7, PrimaryPart_8, icon, type_2, v3, v4, v5, v6, v7
        local v8 = tonumber((a2.att:GetAttribute("MaxLoad"))) or (1 / 0)
        local v9 = lo_allowedset(a2.att)

        for k3, k4 in pairs(Loadouts:GetChildren()) do
            if not v1 then
                Name = a2.att.Name
                PrimaryPart_6 = k4:IsA("Model") and k4.PrimaryPart
                v4 = if not PrimaryPart_6 then
                    nil
                else
                    if PrimaryPart_6.Name ~= Name then
                        nil
                    else
                        if not PrimaryPart_6:FindFirstChildWhichIsA("Attachment") then nil else PrimaryPart_6

                if v4 then
                    PrimaryPart_7 = k4:IsA("Model") and k4.PrimaryPart
                    v4 = not (if not PrimaryPart_7 then
                        nil
                    else
                        if PrimaryPart_7.Name ~= "Pylon" then
                            nil
                        else
                            if not PrimaryPart_7:FindFirstChildWhichIsA("Attachment") then
                                nil
                            else
                                PrimaryPart_7)
                end
            else
                PrimaryPart = k4:IsA("Model") and k4.PrimaryPart
                v4 = if not PrimaryPart then
                    nil
                else
                    if PrimaryPart.Name ~= "Pylon" then
                        nil
                    else
                        if not PrimaryPart:FindFirstChildWhichIsA("Attachment") then nil else PrimaryPart

                if not v4 then
                    PrimaryPart_2 = k4:IsA("Model") and k4.PrimaryPart
                    v4 = if not PrimaryPart_2 then
                        nil
                    else
                        if PrimaryPart_2.Name ~= "Missile" then
                            nil
                        else
                            if not PrimaryPart_2:FindFirstChildWhichIsA("Attachment") then
                                nil
                            else
                                PrimaryPart_2

                    if not v4 then
                        PrimaryPart_3 = k4:IsA("Model") and k4.PrimaryPart
                        v4 = if not PrimaryPart_3 then
                            nil
                        else
                            if PrimaryPart_3.Name ~= "Rocket" then
                                nil
                            else
                                if not PrimaryPart_3:FindFirstChildWhichIsA("Attachment") then
                                    nil
                                else
                                    PrimaryPart_3

                        if not v4 then
                            PrimaryPart_4 = k4:IsA("Model") and k4.PrimaryPart
                            v4 = if not PrimaryPart_4 then
                                nil
                            else
                                if PrimaryPart_4.Name ~= "Gun" then
                                    nil
                                else
                                    if not PrimaryPart_4:FindFirstChildWhichIsA("Attachment") then
                                        nil
                                    else
                                        PrimaryPart_4

                            if not v4 then
                                PrimaryPart_5 = k4:IsA("Model") and k4.PrimaryPart
                                v4 = if not PrimaryPart_5 then
                                    nil
                                else
                                    if PrimaryPart_5.Name ~= "Bomb" then
                                        nil
                                    else
                                        if not PrimaryPart_5:FindFirstChildWhichIsA("Attachment") then
                                            nil
                                        else
                                            PrimaryPart_5
                            end
                        end
                    end
                end
            end

            v3 = v4

            if v3 and v9 and not v9[k4.Name:lower()] then
                v3 = false
            end

            if v3 then
                v4 = tonumber((k4:GetAttribute("Mass")))

                if not v4 then
                    if not v1 then
                        v4 = nil
                    else
                        PrimaryPart_8 = k4:IsA("Model") and k4.PrimaryPart
                        v4 = if not (if not PrimaryPart_8 then
                            nil
                        else
                            if PrimaryPart_8.Name ~= "Pylon" then
                                nil
                            else
                                if not PrimaryPart_8:FindFirstChildWhichIsA("Attachment") then
                                    nil
                                else
                                    PrimaryPart_8) then
                            nil
                        else
                            0
                    end
                end

                if v4 and v8 < v4 then
                    v5 = template_2:Clone()
                    v5:SetAttribute("lo_clone", true)

                    v5.Name = k4.Name
                    icon = v5:FindFirstChild("icon")

                    if icon then
                        Name_2 = k4.Name
                        type_2 = a2.type

                        if Name_2 then
                            if typeof(Name_2) ~= "string" then
                                v7 = nil
                            elseif Name_2 ~= "" then
                                Loadouts_2 = ReplicatedStorage:FindFirstChild("Loadouts")
                                v7 = Loadouts_2 and Loadouts_2:FindFirstChild(Name_2) or nil
                            else
                                v7 = nil
                            end

                            v6 = v7 and v7:GetAttribute("Icon") or u197[type_2] or ""
                        else
                            v6 = ""
                        end

                        icon.Image = v6
                        icon.ImageTransparency = 0.6
                    end

                    lo_settype(v5, k4)

                    v5.Visible = true
                    v5.Parent = list

                    lo_tip(v5, k4.Name, u217)

                    table.insert(
                        u217,
                        (v5.MouseButton1Click:Connect(function()
                            -- Line: 558
                            -- upvalues: Notification (upval), Notifications (upval), k4 (val)
                            Notification.New(
                                Notifications,
                                ("This pylon can't support %*!"):format(k4.Name),
                                false,
                                {TextColor3 = Color3.fromRGB(255, 82, 47)}
                            )
                        end))
                    )
                end
            end
        end
    end
end

function u275()
    -- Line: 567
    -- upvalues: loadoutfocus (val), loadoutopts (val), u217 (val), lo_clear (val), list (val), loadouttooltip (val)
    -- upvalues: u219 (ref), u220 (ref), u218 (ref), u216 (val), lo_refreshchange (val), u155 (val), u214 (ref)
    -- upvalues: template (val), lo_displayorder (val), u215 (ref), ReplicatedStorage (val), u197 (val)
    -- upvalues: lo_settype (val), lo_tip (val), lo_openpicker (val), lo_getpylonhardpoints (val), HeliLoadout (val)
    -- upvalues: u213 (ref), u275 (ref), RunService (val), Notification (val), Notifications (val)
    local Loadouts, Loadouts_2, Loadouts_3, UIStroke, icon, icon_2, id, list_2, remove, template_2, type_2, type_3,
        v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    loadoutfocus.Visible = false
    loadoutopts.Visible = false
    local v11 = u217

    for k, v in pairs(v11) do
        v:Disconnect()

        v11[k] = nil
    end

    lo_clear(list)

    if loadouttooltip then
        loadouttooltip.Visible = false
    end

    if u219 and u220 then
        u219.BackgroundColor3 = u220
    end

    u218 = nil
    u219 = nil
    u220 = nil
    v11 = u216

    for k2, i in pairs(v11) do
        i:Disconnect()

        v11[k2] = nil
    end

    lo_refreshchange()
    lo_clear(u155)

    if not u214 then
        return
    end

    local _ipairs = ipairs
    local sets = u214.sets or {}

    for i2, j in _ipairs(sets) do
        v10 = template:Clone()
        v10:SetAttribute("lo_clone", true)

        v10.Name = "loadout" .. i2
        id = v10:FindFirstChild("id")

        if id then
            id.Text = tostring(i2)
        end

        UIStroke = v10:FindFirstChildWhichIsA("UIStroke")

        if UIStroke then
            UIStroke.Enabled = i2 == (tonumber(u214.active) or 1)
        end

        list_2 = v10:FindFirstChild("list")
        template_2 = list_2 and list_2:FindFirstChild("template")

        if template_2 then
            for i3, k3 in ipairs((lo_displayorder(u215))) do
                local u129 = template_2:Clone()
                u129:SetAttribute("lo_clone", true)

                u129.Name = k3.key
                v1 = j[k3.key]
                icon = u129:FindFirstChild("icon")

                if icon then
                    if not v1 then
                        v3 = "rbxassetid://4335485422"
                    else
                        type_2 = k3.type

                        if v1 then
                            if typeof(v1) ~= "string" then
                                v5 = nil
                            elseif v1 ~= "" then
                                Loadouts = ReplicatedStorage:FindFirstChild("Loadouts")
                                v5 = Loadouts and Loadouts:FindFirstChild(v1) or nil
                            else
                                v5 = nil
                            end

                            v3 = v5 and v5:GetAttribute("Icon") or u197[type_2] or ""
                        else
                            v3 = ""
                        end

                        if not v3 then
                            v3 = "rbxassetid://4335485422"
                        end
                    end

                    icon.Image = v3
                end

                v4 = u129

                if typeof(v1) ~= "string" then
                    v5 = nil
                elseif v1 ~= "" then
                    v2 = ReplicatedStorage:FindFirstChild("Loadouts")
                    v5 = v2 and v2:FindFirstChild(v1) or nil
                else
                    v5 = nil
                end

                lo_settype(v4, v5)

                u129.Visible = true
                u129.Parent = list_2

                lo_tip(u129, v1 or "Empty", u216)

                table.insert(
                    u216,
                    (u129.MouseButton1Click:Connect(function()
                        -- Line: 607
                        -- upvalues: lo_openpicker (upval), i2 (val), k3 (val), u129 (val)
                        lo_openpicker(i2, k3, u129)
                    end))
                )

                if k3.type == "Pylon" and v1 then
                    Loadouts_2 = ReplicatedStorage:FindFirstChild("Loadouts")
                    v4 = Loadouts_2 and Loadouts_2:FindFirstChild(v1)

                    if v4 then
                        for i4, n in ipairs((lo_getpylonhardpoints(v4))) do
                            local u387 = k3.key .. "." .. n.key
                            local u390 = template_2:Clone()

                            u390:SetAttribute("lo_clone", true)

                            u390.Name = u387
                            v6 = j[u387]
                            icon_2 = u390:FindFirstChild("icon")

                            if icon_2 then
                                if not v6 then
                                    v8 = "rbxassetid://4335485422"
                                else
                                    type_3 = n.type

                                    if v6 then
                                        if typeof(v6) ~= "string" then
                                            v9 = nil
                                        elseif v6 ~= "" then
                                            Loadouts_3 = ReplicatedStorage:FindFirstChild("Loadouts")
                                            v9 = Loadouts_3 and Loadouts_3:FindFirstChild(v6) or nil
                                        else
                                            v9 = nil
                                        end

                                        v8 = v9 and v9:GetAttribute("Icon") or u197[type_3] or ""
                                    else
                                        v8 = ""
                                    end

                                    if not v8 then
                                        v8 = "rbxassetid://4335485422"
                                    end
                                end

                                icon_2.Image = v8
                            end

                            if typeof(v6) ~= "string" then
                                v9 = nil
                            elseif v6 ~= "" then
                                v7 = ReplicatedStorage:FindFirstChild("Loadouts")
                                v9 = v7 and v7:FindFirstChild(v6) or nil
                            else
                                v9 = nil
                            end

                            lo_settype(u390, v9)

                            u390.Visible = true
                            u390.Parent = list_2

                            lo_tip(u390, v6 or "Empty (" .. n.key .. ")", u216)

                            table.insert(
                                u216,
                                (u390.MouseButton1Click:Connect(function()
                                    -- Line: 629
                                    -- upvalues: lo_openpicker (upval), i2 (val), n (val), u390 (val), u387 (val)
                                    lo_openpicker(i2, n, u390, u387)
                                end))
                            )
                        end
                    end
                end
            end
        end

        remove = v10:FindFirstChild("remove")

        if remove and remove:IsA("GuiButton") then
            table.insert(
                u216,
                (remove.MouseButton1Click:Connect(function()
                    -- Line: 640
                    -- upvalues: i2 (val), HeliLoadout (upval), u213 (upval), u214 (upval), u275 (upval)
                    local u0 = i2

                    if HeliLoadout then
                        if not u213 then
                            return
                        end

                        local u3 = u213
                        local spawn = task.spawn
                        local u5 = "remove"
                        local u6 = nil
                        local u7 = nil

                        spawn(function()
                            -- Line: 377
                            -- upvalues: HeliLoadout (upval), u5 (val), u3 (val), u0 (val), u6 (val), u7 (val)
                            -- upvalues: u213 (upval), u214 (upval), u275 (upval)
                            local success, err = pcall(function()
                                -- Line: 378
                                -- upvalues: HeliLoadout (upval), u5 (upval), u3 (upval), u0 (upval), u6 (upval)
                                -- upvalues: u7 (upval)
                                return HeliLoadout:InvokeServer(u5, u3, u0, u6, u7)
                            end)

                            if success and err and u213 == u3 then
                                u214 = err
                                u275()

                                return
                            end

                            if not success then
                                local v1 = u5
                                warn((("[heliloadout] %* errored: %*"):format(v1, err)))

                                return
                            end

                            if not err then
                                local v2 = u3
                                warn((("[heliloadout] server rejected %* for %*"):format(u5, v2)))
                            end
                        end)
                    end
                end))
            )
        end

        v10.Visible = true
        v10.Parent = u155

        table.insert(
            u216,
            (v10.MouseButton1Click:Connect(function()
                -- Line: 648
                -- upvalues: i2 (val), HeliLoadout (upval), u213 (upval), u214 (upval), u275 (upval), RunService (upval)
                -- upvalues: ReplicatedStorage (upval), j (val), Notification (upval), Notifications (upval)
                local u0 = i2

                if HeliLoadout and u213 then
                    local u3 = u213
                    local spawn = task.spawn
                    local u5 = "select"
                    local u6 = nil
                    local u7 = nil

                    spawn(function()
                        -- Line: 377
                        -- upvalues: HeliLoadout (upval), u5 (val), u3 (val), u0 (val), u6 (val), u7 (val), u213 (upval)
                        -- upvalues: u214 (upval), u275 (upval)
                        local success, err = pcall(function()
                            -- Line: 378
                            -- upvalues: HeliLoadout (upval), u5 (upval), u3 (upval), u0 (upval), u6 (upval), u7 (upval)
                            return HeliLoadout:InvokeServer(u5, u3, u0, u6, u7)
                        end)

                        if success and err and u213 == u3 then
                            u214 = err
                            u275()

                            return
                        end

                        if not success then
                            local v1 = u5
                            warn((("[heliloadout] %* errored: %*"):format(v1, err)))

                            return
                        end

                        if not err then
                            local v2 = u3
                            warn((("[heliloadout] server rejected %* for %*"):format(u5, v2)))
                        end
                    end)
                end

                local v1 = nil
                local v2 = true

                if workspace:GetAttribute("custom") ~= true then
                    v2 = RunService:IsStudio()
                end

                local Loadouts = not v2 and ReplicatedStorage:FindFirstChild("Loadouts")

                if Loadouts then
                    local v3

                    for k, v in pairs(j) do
                        v3 = false

                        if typeof(v) == "string" then
                            v3 = Loadouts:FindFirstChild(v)
                        end

                        if v3 and v3:GetAttribute("PvE") then
                            if not v1 or not table.find(v1, v3.Name) then
                                v1 = v1 or {}
                                table.insert(v1, v3.Name)
                            end
                        end
                    end
                end

                if v1 then
                    Notification.New(
                        Notifications,
                        "This loadout has PvE only weapons. It cannot spawn in battles!",
                        false,
                        {TextColor3 = Color3.fromRGB(255, 82, 47)}
                    )
                end
            end))
        )
    end
end

local u328 = {}

local function lo_setvehicle(a1, a2, a3)
    -- Line: 670
    -- upvalues: ReplicatedStorage (val), lo_gethardpoints (val), u328 (val), u200 (val), change (val), loadouts (val)
    -- upvalues: loadoutfocus (val), loadoutopts (val), u217 (val), lo_clear (val), list (val), loadouttooltip (val)
    -- upvalues: u219 (ref), u220 (ref), u218 (ref), u213 (ref), u214 (ref), u215 (ref), HeliLoadout (val), u275 (ref)
    local v1
    local Hulls = a2
        and (a3
            or a1
                and ReplicatedStorage:FindFirstChild("Hulls")
                    and ReplicatedStorage.Hulls:FindFirstChild(a1))
    local v2 = Hulls and lo_gethardpoints(Hulls) or {}

    if #v2 == 0 then
        if Hulls and a1 and not u328[a1] then
            u328[a1] = true

            for k2, i in pairs(Hulls:GetDescendants()) do
                if i:IsA("Attachment") and u200[i.Name] then
                    warn((("[heliloadout] hull '%*': attachment '%*' is under %* '%*' -- hardpoints must be direct children of a BasePart, UI stays hidden"):format(a1, i.Name, i.Parent and i.Parent.ClassName or "?", i.Parent and i.Parent.Name or "?")))
                end
            end
        end

        change.Visible = false
        loadouts.Visible = false
        loadoutfocus.Visible = false
        loadoutopts.Visible = false
        v1 = u217

        for k3, j in pairs(v1) do
            j:Disconnect()

            v1[k3] = nil
        end

        lo_clear(list)

        if loadouttooltip then
            loadouttooltip.Visible = false
        end

        if u219 and u220 then
            u219.BackgroundColor3 = u220
        end

        u218 = nil
        u219 = nil
        u220 = nil
        u213 = nil
        u214 = nil
        u215 = {}

        return
    end

    u328[a1] = nil
    change.Visible = true
    u215 = v2

    if a1 ~= u213 then
        u213 = a1
        u214 = nil
        loadoutfocus.Visible = false
        loadoutopts.Visible = false
        v1 = u217

        for k, v in pairs(v1) do
            v:Disconnect()

            v1[k] = nil
        end

        lo_clear(list)

        if loadouttooltip then
            loadouttooltip.Visible = false
        end

        if u219 and u220 then
            u219.BackgroundColor3 = u220
        end

        u218 = nil
        u219 = nil
        u220 = nil

        if HeliLoadout then
            if not u213 then
                return
            end

            local u189 = u213
            local spawn = task.spawn
            local u191 = "get"
            local u192 = nil
            local u193 = nil
            local u194 = nil

            spawn(function()
                -- Line: 377
                -- upvalues: HeliLoadout (upval), u191 (val), u189 (val), u192 (val), u193 (val), u194 (val)
                -- upvalues: u213 (upval), u214 (upval), u275 (upval)
                local success, err = pcall(function()
                    -- Line: 378
                    -- upvalues: HeliLoadout (upval), u191 (upval), u189 (upval), u192 (upval), u193 (upval)
                    -- upvalues: u194 (upval)
                    return HeliLoadout:InvokeServer(u191, u189, u192, u193, u194)
                end)

                if success and err and u213 == u189 then
                    u214 = err
                    u275()

                    return
                end

                if not success then
                    local v1 = u191
                    warn((("[heliloadout] %* errored: %*"):format(v1, err)))

                    return
                end

                if not err then
                    local v2 = u189
                    warn((("[heliloadout] server rejected %* for %*"):format(u191, v2)))
                end
            end)
        end
    end
end

change.MouseButton1Click:Connect(function()
    -- Line: 700
    -- upvalues: u213 (ref), loadouts (val), HeliLoadout (val), u214 (ref), u275 (ref), loadoutfocus (val)
    -- upvalues: loadoutopts (val), u217 (val), lo_clear (val), list (val), loadouttooltip (val), u219 (ref), u220 (ref)
    -- upvalues: u218 (ref)
    if not u213 then
        return
    end

    loadouts.Visible = not loadouts.Visible

    if loadouts.Visible then
        if not HeliLoadout or not u213 then
            return
        end

        local u9 = u213
        local spawn = task.spawn
        local u11 = "get"
        local u12 = nil
        local u13 = nil
        local u14 = nil

        spawn(function()
            -- Line: 377
            -- upvalues: HeliLoadout (upval), u11 (val), u9 (val), u12 (val), u13 (val), u14 (val), u213 (upval)
            -- upvalues: u214 (upval), u275 (upval)
            local success, err = pcall(function()
                -- Line: 378
                -- upvalues: HeliLoadout (upval), u11 (upval), u9 (upval), u12 (upval), u13 (upval), u14 (upval)
                return HeliLoadout:InvokeServer(u11, u9, u12, u13, u14)
            end)

            if success and err and u213 == u9 then
                u214 = err
                u275()

                return
            end

            if not success then
                local v1 = u11
                warn((("[heliloadout] %* errored: %*"):format(v1, err)))

                return
            end

            if not err then
                local v2 = u9
                warn((("[heliloadout] server rejected %* for %*"):format(u11, v2)))
            end
        end)

        return
    end

    loadoutfocus.Visible = false
    loadoutopts.Visible = false
    local v1 = u217

    for k, v in pairs(v1) do
        v:Disconnect()

        v1[k] = nil
    end

    lo_clear(list)

    if loadouttooltip then
        loadouttooltip.Visible = false
    end

    if u219 and u220 then
        u219.BackgroundColor3 = u220
    end

    u218 = nil
    u219 = nil
    u220 = nil
end)

v5.MouseButton1Click:Connect(function() -- Line: 710; upvalues: HeliLoadout (val), u213 (ref), u214 (ref), u275 (ref)
    if HeliLoadout then
        if not u213 then
            return
        end

        local u2 = u213
        local spawn = task.spawn
        local u4 = "create"
        local u5 = nil
        local u6 = nil
        local u7 = nil

        spawn(function()
            -- Line: 377
            -- upvalues: HeliLoadout (upval), u4 (val), u2 (val), u5 (val), u6 (val), u7 (val), u213 (upval)
            -- upvalues: u214 (upval), u275 (upval)
            local success, err = pcall(function()
                -- Line: 378
                -- upvalues: HeliLoadout (upval), u4 (upval), u2 (upval), u5 (upval), u6 (upval), u7 (upval)
                return HeliLoadout:InvokeServer(u4, u2, u5, u6, u7)
            end)

            if success and err and u213 == u2 then
                u214 = err
                u275()

                return
            end

            if not success then
                local v1 = u4
                warn((("[heliloadout] %* errored: %*"):format(v1, err)))

                return
            end

            if not err then
                local v2 = u2
                warn((("[heliloadout] server rejected %* for %*"):format(u4, v2)))
            end
        end)
    end
end)

if loadoutfocus:IsA("GuiButton") then
    loadoutfocus.MouseButton1Click:Connect(function()
        -- Line: 393
        -- upvalues: loadoutfocus (val), loadoutopts (val), u217 (val), lo_clear (val), list (val), loadouttooltip (val)
        -- upvalues: u219 (ref), u220 (ref), u218 (ref)
        loadoutfocus.Visible = false
        loadoutopts.Visible = false
        local v1 = u217

        for k, v in pairs(v1) do
            v:Disconnect()

            v1[k] = nil
        end

        lo_clear(list)

        if loadouttooltip then
            loadouttooltip.Visible = false
        end

        if u219 and u220 then
            u219.BackgroundColor3 = u220
        end

        u218 = nil
        u219 = nil
        u220 = nil
    end)
end

ReplicatedStorage.SlotVP:FireServer("init")

local u358 = {}
local SliderModule = require(ReplicatedStorage:WaitForChild("SliderModule"))
local ColorC = ReplicatedStorage:WaitForChild("ColorC")
local v6 = ReplicatedStorage:WaitForChild("requesthelis"):InvokeServer()
local u376 = {hulls = {}, turrets = {}, guns = {"7.7mm Bren", "No gun"}, air = {}}

for k, v in pairs(v6) do
    table.insert(u376.hulls, v)
    table.insert(u376.turrets, v)
    table.insert(u376.guns, v)
    table.insert(u376.air, v)
end

function v6(a1) -- Line: 738
    local Attribute = a1:GetAttribute("Color")

    if typeof(Attribute) == "boolean" then
        return Attribute
    end

    return a1:IsA("MeshPart") and a1.BrickColor.Name == "Sand green"
end

local function setColor(a1, a2, a3, a4, a5) -- Line: 748
    local Attribute
    local _next = next
    local Descendants, Descendants_2 = a1:GetDescendants()
    local v1, v2, v3, v4 = a2, a3, a4, a5

    for k, v in _next, Descendants, Descendants_2 do
        if v:IsA("BasePart") then
            Attribute = v:GetAttribute("Color")

            if if typeof(Attribute) ~= "boolean" then
                v:IsA("MeshPart") and v.BrickColor.Name == "Sand green"
            else
                Attribute then
                v.Color = Color3.new(v1, v2, v3)
                v.MaterialVariant = v4
            end
        end
    end
end

local function calcAmmo(a1, a2) -- Line: 757
    local v1 = 0
    local v2 = a2

    if v2 > 130 then
        v2 = 130 + (v2 - 130) * 0.3
    end

    local _next = next
    local Descendants, Descendants_2 = a1:GetDescendants()

    for k, v in _next, Descendants, Descendants_2 do
        if v:IsA("MeshPart") and string.find(v.Name, "Ammunition") then
            v1 = v1 + math.floor(v:GetMass() * 100 / ((v2 * 1.15 * 0.00357) ^ 2.3 * 5.8))
        end
    end

    return v1
end

local function slotIsPvEOnly(a1) -- Line: 769; upvalues: ReplicatedStorage (val)
    local v1, v2

    if typeof(a1) ~= "table" then
        return false
    end

    local v3 = {
        {dir = "Hulls", name = a1.hullstr},
        {dir = "Turrets", name = a1.turretstr},
        {dir = "Guns", name = a1.gunstr},
    }
    local _next = next
    local v4 = nil

    for k, v in _next, v3, v4 do
        v1 = false

        if typeof(v.name) == "string" then
            v1 = ReplicatedStorage:FindFirstChild(v.dir)
        end

        v2 = v1 and v1:FindFirstChild(v.name)

        if v2 and v2:GetAttribute("PvEOnly") then
            return true
        end
    end

    return false
end

local function setupSlotColors(a1, a2, a3) -- Line: 786; upvalues: ColorC (val), u358 (val)
    a1.Colors.Orig.UIStroke.Enabled = false

    if not a3 or not a3.selectedcolor then
        a1.Colors.Orig.UIStroke.Enabled = true
    else
        for k, v in pairs(a1.Colors:GetChildren()) do
            if v:IsA("TextButton") then
                v.UIStroke.Enabled = v.Name == a3.selectedcolor
            end
        end
    end

    if shared.isMobile then
        a1.Colors.Size = UDim2.new(0, 0, 0.315, 0)
    end

    for k2, i in pairs(a1.Colors:GetChildren()) do
        if i:IsA("TextButton") then
            table.insert(
                u358,
                (i.MouseButton1Click:Connect(function()
                    -- Line: 804
                    -- upvalues: ColorC (upval), a2 (val), i (val), a1 (val)
                    local UIStroke, v1
                    local v2 = ColorC:InvokeServer(a2, i.Name)

                    for k, v in pairs(a1.Colors:GetChildren()) do
                        if v:IsA("TextButton") then
                            UIStroke = v.UIStroke

                            if not v2 then
                                v1 = not v2 and v.Name == "Orig"
                            else
                                v1 = true

                                if v.Name ~= v2 then
                                    v1 = not v2 and v.Name == "Orig"
                                end
                            end

                            UIStroke.Enabled = v1
                        end
                    end

                    if not v2 then
                        a1.Colors.Orig.UIStroke.Enabled = true
                    end
                end))
            )
        end
    end
end

local function updateSliderUI(a1, a2, a3) -- Line: 820; upvalues: ReplicatedStorage (val), SliderModule (val)
    local v1 = script.Parent["slot" .. a1]
    local v2 = math.clamp(a3.ammocount, 0, a2)
    v1.SliderContainer.Slider.Text = v2
    shared["totalammo" .. a1] = a2

    if a2 == 0
        and ReplicatedStorage.Hulls:FindFirstChild(a3.hullstr)
        and (ReplicatedStorage.Hulls:FindFirstChild(a3.hullstr)):GetAttribute("support") then
        v1.SliderContainer.Visible = false
        return
    end

    v1.SliderContainer.Visible = true
    SliderModule.Initialize(v1.SliderContainer, a2, v2)
end

local function setupVPCamera(a1, a2) -- Line: 833
    local Camera = a1:FindFirstChildOfClass("Camera") or Instance.new("Camera", a1)
    a1.CurrentCamera = Camera
    Camera.FieldOfView = 1
    Camera.CameraSubject = a2.PrimaryPart
    Camera.CFrame = (CFrame.new(a2.PrimaryPart.CFrame.p))
        * CFrame.Angles(0, 3.6651914291880923, 0)
        * CFrame.Angles(-0.5235987755982988, 0, 0)
        * CFrame.new(0, 3, 1200)
end

local function v7(a1) -- Line: 844
    if typeof(a1[1]) == "string" then
        return {a1}
    end

    return a1
end

local function applyDecors(a1, a2, a3, a4, a5, a6, a7) -- Line: 851; upvalues: ReplicatedStorage (val)
    local _next_2, v1, v2, v3, v4, v5
    local Decors = ReplicatedStorage:FindFirstChild("Decors")
    local _next = next
    local v6 = {
        {key = "hulldecor", nodeKey = "HullNode", name = a2, folder = a3},
        {key = "turretdecor", name = a4, folder = a5},
        {key = "gundecor", name = a6, folder = a7},
    }
    local v7 = nil

    for k, v in _next, v6, v7 do
        v1 = a1[v.key]

        if v1 and v1[v.name] then
            _next_2 = next
            v2 = v1[v.name]
            v3 = nil

            for k2, i in _next_2, v2, v3 do
                v4 = Decors and Decors:FindFirstChild(k2)

                if not v4 then
                    warn(k2 .. " decor not updated")
                else
                    for k3, j in next, if typeof(i[1]) ~= "string" then i else {i} do
                        v5 = v4:Clone()

                        if not v.nodeKey then
                            v5:PivotTo(v.folder[j[1]].PrimaryPart.CFrame * (CFrame.new((table.unpack(j[2])))))

                            v5.Parent = v.folder[j[1]]
                        else
                            v5:PivotTo(v.folder[v.nodeKey].CFrame * (CFrame.new((table.unpack(j[2])))))

                            v5.Parent = v.folder
                        end
                    end
                end
            end
        end
    end
end

local u408 = nil

local function watviewport(a1) -- Line: 885; upvalues: TweenService (val)
    local _next = next
    local Children, Children_2 = script.Parent:GetChildren()

    for k, v in _next, Children, Children_2 do
        if v:IsA("TextButton") and string.find(v.Name, "slot") then
            TweenService:Create(
                v.ViewportFrame,
                TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {ImageTransparency = a1}
            ):Play()
        end
    end
end

function check() -- Line: 893; upvalues: LocalPlayer (val), u67 (ref), watviewport (val), ReplicatedStorage (val)
    if shared.spawnroomcam then
        for k8, i5 in pairs(script.Parent:GetChildren()) do
            if i5:IsA("TextButton") and i5.Name:find("slot") then
                i5.Visible = false
            end
        end

        return
    end

    if not _G.spectating then
        local v1

        if not (workspace:GetAttribute("spawn_wave_enabled") == true) then
            v1 = false
        elseif LocalPlayer:GetAttribute("spawn_wave_queued") ~= true then
            v1 = u67
        else
            u67 = false
            v1 = true
        end

        if not v1 then
            if workspace:GetAttribute("gamemode") ~= "Elimination" then
                if not ReplicatedStorage.Intermission.Value
                    and not ReplicatedStorage.PreMatchTimer.Value then
                    for k4, k5 in pairs(script.Parent:GetChildren()) do
                        if k5:IsA("TextButton") and k5.Name:find("slot") then
                            if workspace:GetAttribute("gamemode") ~= "boss"
                                or not LocalPlayer.Team
                                or not LocalPlayer.Team:GetAttribute("boss") then
                                k5.Visible = true
                            else
                                k5.Visible = false
                            end
                        end
                    end

                    watviewport(0)

                    return
                end

                watviewport(0.5)

                for k6, n in pairs(script.Parent:GetChildren()) do
                    if n:IsA("TextButton") and n.Name:find("slot") then
                        n.Visible = false
                    end
                end

                return
            end

            if not LocalPlayer:GetAttribute("elim_out") and workspace:GetAttribute("elim_canspawn") then
                if not ReplicatedStorage.Intermission.Value
                    and not ReplicatedStorage.PreMatchTimer.Value then
                    for k, v in pairs(script.Parent:GetChildren()) do
                        if v:IsA("TextButton") and v.Name:find("slot") then
                            if workspace:GetAttribute("gamemode") ~= "boss"
                                or not LocalPlayer.Team
                                or not LocalPlayer.Team:GetAttribute("boss") then
                                v.Visible = true
                            else
                                v.Visible = false
                            end
                        end
                    end

                    watviewport(0)

                    return
                end

                watviewport(0.5)

                for k2, i in pairs(script.Parent:GetChildren()) do
                    if i:IsA("TextButton") and i.Name:find("slot") then
                        i.Visible = false
                    end
                end

                return
            end

            watviewport(0.5)

            for k3, j in pairs(script.Parent:GetChildren()) do
                if j:IsA("TextButton") and j.Name:find("slot") then
                    j.Visible = false
                end
            end

            return
        end
    end

    for k7, m in pairs(script.Parent:GetChildren()) do
        if m:IsA("TextButton") and m.Name:find("slot") then
            m.Visible = false
        end
    end
end

watviewport(0.5)

;((ReplicatedStorage:WaitForChild("Intermission")):GetPropertyChangedSignal("Value")):Connect(function() -- Line: 953
    check()
end)

;((ReplicatedStorage:WaitForChild("PreMatchTimer")):GetPropertyChangedSignal("Value")):Connect(function() -- Line: 957
    check()
end)

check()

local u443 = {}
local u444 = nil
local u445 = false

local function isCustomServer() -- Line: 968
    return workspace:GetAttribute("custom") == true
end

local function allowsPvEOnly() -- Line: 972; upvalues: RunService (val)
    return workspace:GetAttribute("custom") == true or RunService:IsStudio()
end

local function hidePvEOnlyLabels() -- Line: 976; upvalues: u131 (val), u443 (val)
    local pveonly, v1

    for k, v in pairs(u131) do
        v1 = u443[v] or script.Parent:FindFirstChild(v)
        pveonly = v1 and v1:FindFirstChild("pveonly")

        if pveonly then
            pveonly.Visible = false
        end
    end
end

;(workspace:GetAttributeChangedSignal("custom")):Connect(function() -- Line: 986; upvalues: hidePvEOnlyLabels (val)
    if workspace:GetAttribute("custom") == true then
        hidePvEOnlyLabels()
    end
end)

ReplicatedStorage.SlotVP.OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
    -- Line: 992
    -- upvalues: u358 (val), u443 (val), u408 (ref), ReplicatedStorage (val), watviewport (val), LocalPlayer (val)
    -- upvalues: u67 (ref), u131 (val), u376 (val), u444 (ref), u445 (ref), setColor (val), updateSliderUI (val)
    -- upvalues: calcAmmo (val), applyDecors (val), setupSlotColors (val), RunService (val), slotIsPvEOnly (val)
    -- upvalues: lo_setvehicle (val), setupVPCamera (val)
    local Descendants, Descendants_2, Fixed, Model, Team, Value, ViewportFrame, _next, _next_2, _warn, camo, gunstr_3,
        hullstr_6, hullstr_7, spawnroomcam, turretstr_3, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14,
        v15, v16, v17
    local dispatch = 0

    while true do
        if dispatch < 22 then
            if dispatch < 14 then
                if dispatch < 6 then
                    if dispatch < 2 then
                        if not (dispatch < 1) then
                            return
                        end

                        dispatch = if a3 then 2 else 1
                    elseif dispatch < 5 then
                        local dispatchExit = nil

                        for k9, i6 in pairs(u358) do
                            local dispatch2 = 3

                            while true do
                                i6:Disconnect()

                                u358[k9] = nil
                                break
                            end

                            if dispatchExit then
                                break
                            end
                        end

                        dispatch = 5
                    else
                        dispatch = if next(u443) then 11 else 6
                    end
                elseif dispatch < 12 then
                    if dispatch < 11 then
                        local dispatchExit2 = nil

                        for k10, i7 in pairs(script.Parent:GetChildren()) do
                            local dispatch3 = 7

                            while true do
                                if not (dispatch3 < 8) then
                                    if not (dispatch3 < 9) then
                                        u443[i7.Name] = i7
                                        break
                                    end

                                    if not i7.Name:find("slot") then
                                        break
                                    else
                                        dispatch3 = 9
                                    end
                                elseif not i7:IsA("TextButton") then
                                    break
                                else
                                    dispatch3 = 8
                                end
                            end

                            if dispatchExit2 then
                                break
                            end
                        end

                        dispatch = 11
                    else
                        dispatch = if a4 == u408 then 13 else 12
                    end
                elseif dispatch < 13 then
                    u408 = a4
                    dispatch = 13
                else
                    dispatch = if ReplicatedStorage.Intermission.Value then 15 else 14
                end
            elseif dispatch < 18 then
                if dispatch < 16 then
                    if dispatch < 15 then
                        dispatch = if not ReplicatedStorage.PreMatchTimer.Value then 16 else 15
                    else
                        watviewport(0.5)

                        dispatch = 17
                    end
                elseif dispatch < 17 then
                    watviewport(0)

                    dispatch = 17
                else
                    Team = false
                    dispatch = if workspace:GetAttribute("gamemode") ~= "boss" then 20 else 18
                end
            elseif dispatch < 20 then
                if dispatch < 19 then
                    Team = LocalPlayer.Team
                    dispatch = if not Team then 20 else 19
                else
                    Team = LocalPlayer.Team:GetAttribute("boss")
                    dispatch = 20
                end
            elseif dispatch < 21 then
                spawnroomcam = shared.spawnroomcam
                dispatch = if spawnroomcam then 34 else 21
            else
                spawnroomcam = _G.spectating
                dispatch = if spawnroomcam then 34 else 22
            end
        elseif dispatch < 30 then
            if dispatch < 26 then
                if dispatch < 24 then
                    if dispatch < 23 then
                        dispatch = if workspace:GetAttribute("spawn_wave_enabled") == true then 24 else 23
                    else
                        v15 = false
                        dispatch = 25
                    end
                elseif dispatch < 25 then
                    v15 = true
                    dispatch = 25
                else
                    dispatch = if v15 then 27 else 26
                end
            elseif dispatch < 28 then
                if dispatch < 27 then
                    spawnroomcam = false
                    dispatch = 30
                else
                    dispatch = if LocalPlayer:GetAttribute("spawn_wave_queued") ~= true then 29 else 28
                end
            else
                if dispatch < 29 then
                    u67 = false
                    spawnroomcam = true
                else
                    spawnroomcam = u67
                end

                dispatch = 30
            end
        elseif dispatch < 34 then
            if dispatch < 32 then
                if dispatch < 31 then
                    dispatch = if spawnroomcam then 34 else 31
                else
                    spawnroomcam = false
                    dispatch = if workspace:GetAttribute("gamemode") ~= "Elimination" then 34 else 32
                end
            elseif dispatch < 33 then
                spawnroomcam = LocalPlayer:GetAttribute("elim_out")
                dispatch = if spawnroomcam then 34 else 33
            else
                spawnroomcam = not workspace:GetAttribute("elim_canspawn")
                dispatch = 34
            end
        elseif not (dispatch < 118) then
            if not (dispatch < 119) then
                return
            end

            check()

            dispatch = 119
        elseif dispatch < 117 then
            _next = next
            v16 = u131
            v17 = nil
            local dispatchExit3 = nil
            v8, v14 = a3, a5

            for k11, i8 in _next, v16, v17 do
                local dispatch4 = 35

                while true do
                    if dispatch4 < 80 then
                        if dispatch4 < 65 then
                            if dispatch4 < 42 then
                                if dispatch4 < 38 then
                                    if dispatch4 < 36 then
                                        v1 = v8[i8]
                                        dispatch4 = if ReplicatedStorage.Intermission.Value then 37 else 36
                                    elseif dispatch4 < 37 then
                                        dispatch4 = if not ReplicatedStorage.PreMatchTimer.Value then
                                            38
                                        else
                                            37
                                    else
                                        v2 = u443[("slot%*"):format(k11)]
                                        v2.Visible = false
                                        dispatch4 = 44
                                    end
                                elseif dispatch4 < 40 then
                                    dispatch4 = if dispatch4 < 39 then
                                        if not Team then 43 else 39
                                    else
                                        if k11 == 1 then 41 else 40
                                else
                                    if not (dispatch4 < 41) then
                                        v2 = u443[("slot%*"):format(k11)]
                                        v2.Visible = false
                                        break
                                    end

                                    dispatch4 = if k11 ~= 5 then 42 else 41
                                end
                            elseif dispatch4 < 46 then
                                if dispatch4 < 44 then
                                    if dispatch4 < 43 then end

                                    v2 = u443[("slot%*"):format(k11)]
                                    v2.Visible = not spawnroomcam
                                    dispatch4 = 44
                                elseif dispatch4 < 45 then
                                    dispatch4 = if v1 then 47 else 45
                                elseif not script.Parent["slot" .. k11] then
                                    break
                                else
                                    dispatch4 = 46
                                end
                            elseif dispatch4 < 48 then
                                if dispatch4 < 47 then
                                    v2 = script.Parent["slot" .. k11]
                                    v2.Visible = false
                                    break
                                else
                                    v2 = v1.colour[1]
                                    v3 = v1.colour[2]
                                    v4 = v1.colour[3]
                                    camo = v1.camo
                                    ViewportFrame = script.Parent[i8].ViewportFrame
                                    v6 = table.find(u376.air, v1.hullstr)
                                    v7 = false
                                    dispatch4 = if v8 == u444 then 65 else 48
                                end
                            elseif dispatch4 < 64 then
                                local dispatchExit4 = nil

                                for k12, i9 in pairs(ViewportFrame:GetChildren()) do
                                    local dispatch5 = 49

                                    while true do
                                        if dispatch5 < 56 then
                                            if dispatch5 < 52 then
                                                if dispatch5 < 50 then
                                                    if not i9:IsA("Model") then
                                                        break
                                                    else
                                                        dispatch5 = 50
                                                    end
                                                elseif dispatch5 < 51 then
                                                    dispatch5 = if not i9:FindFirstChild("HullNode") then
                                                        52
                                                    else
                                                        51
                                                else
                                                    Fixed = "Hulls"
                                                    dispatch5 = 58
                                                end
                                            elseif dispatch5 < 54 then
                                                dispatch5 = if dispatch5 < 53 then
                                                    if i9:FindFirstChild("Turret") then 54 else 53
                                                else
                                                    if not i9:FindFirstChild("Mantlet") then 55 else 54
                                            elseif dispatch5 < 55 then
                                                Fixed = "Turrets"
                                                dispatch5 = 58
                                            else
                                                dispatch5 = if i9:FindFirstChild("Recoil") then 57 else 56
                                            end
                                        elseif not (dispatch5 < 59) then
                                            if not (dispatch5 < 61) then
                                                if dispatch5 < 62 then
                                                    i9.Parent = Fixed
                                                    break
                                                end

                                                i9:Destroy()

                                                v7 = true
                                                break
                                            end

                                            dispatch5 = if dispatch5 < 60 then
                                                if not ReplicatedStorage:FindFirstChild(Fixed) then 62 else 60
                                            else
                                                if (ReplicatedStorage:FindFirstChild(Fixed)):FindFirstChild(i9.Name) then
                                                    62
                                                else
                                                    61
                                        elseif dispatch5 < 57 then
                                            Fixed = i9:FindFirstChild("Fixed")
                                            dispatch5 = if not Fixed then 58 else 57
                                        elseif dispatch5 < 58 then
                                            Fixed = "Guns"
                                            dispatch5 = 58
                                        else
                                            dispatch5 = if not Fixed then 62 else 59
                                        end
                                    end

                                    if dispatchExit4 then
                                        break
                                    end
                                end

                                dispatch4 = 64
                            else
                                u444 = v8
                                dispatch4 = 65
                            end
                        elseif dispatch4 < 72 then
                            if dispatch4 < 68 then
                                if dispatch4 < 66 then
                                    dispatch4 = if not v6 then 68 else 66
                                elseif dispatch4 < 67 then
                                    dispatch4 = if ReplicatedStorage.Hulls:FindFirstChild(v1.hullstr) then
                                        68
                                    else
                                        67
                                else
                                    ReplicatedStorage.RequestModels:InvokeServer()

                                    dispatch4 = 68
                                end
                            elseif not (dispatch4 < 70) then
                                dispatch4 = if dispatch4 < 71 then
                                    if not v14 then 93 else 71
                                else
                                    if not v6 then 74 else 72
                            elseif dispatch4 < 69 then
                                v9 = nil
                                dispatch4 = if v7 then 71 else 69
                            else
                                dispatch4 = if not u445 then 71 else 70
                            end
                        elseif dispatch4 < 76 then
                            if dispatch4 < 74 then
                                if dispatch4 < 73 then
                                    dispatch4 = if not ReplicatedStorage.Hulls:FindFirstChild(v1.hullstr) then
                                        74
                                    else
                                        73
                                else
                                    v9 = ReplicatedStorage.Hulls:FindFirstChild(v1.hullstr):Clone()
                                    setColor(v9, v2, v3, v4, camo)
                                    updateSliderUI(k11, 0, v8["slot" .. k11])

                                    v9.Parent = ViewportFrame
                                    dispatch4 = 93
                                end
                            elseif dispatch4 < 75 then
                                dispatch4 = if not v6 then 76 else 75
                            else
                                warn(v1.hullstr .. " air hull missing after RequestModels")

                                dispatch4 = 93
                            end
                        elseif dispatch4 < 78 then
                            dispatch4 = if dispatch4 < 77 then
                                if not ReplicatedStorage.Hulls:FindFirstChild(v1.hullstr) then
                                    79
                                else
                                    77
                            else
                                if not ReplicatedStorage.Turrets:FindFirstChild(v1.turretstr) then
                                    79
                                else
                                    78
                        elseif dispatch4 < 79 then
                            dispatch4 = if ReplicatedStorage.Guns:FindFirstChild(v1.gunstr) then
                                80
                            else
                                79
                        else
                            ReplicatedStorage.RequestModels:InvokeServer()

                            dispatch4 = 80
                        end
                    elseif dispatch4 < 100 then
                        if dispatch4 < 92 then
                            if dispatch4 < 83 then
                                if dispatch4 < 81 then
                                    v10 = ReplicatedStorage.Hulls:FindFirstChild(v1.hullstr)
                                    v11 = ReplicatedStorage.Turrets:WaitForChild(v1.turretstr, 10)
                                    v12 = ReplicatedStorage.Guns:WaitForChild(v1.gunstr, 10)
                                    dispatch4 = if not v10 then 83 else 81
                                else
                                    dispatch4 = if dispatch4 < 82 then
                                        if not v11 then 83 else 82
                                    else
                                        if v12 then 84 else 83
                                end
                            elseif dispatch4 < 90 then
                                if dispatch4 < 84 then
                                    _warn = warn
                                    hullstr_7 = v1.hullstr
                                    turretstr_3 = v1.turretstr
                                    gunstr_3 = v1.gunstr

                                    _warn((("slot%* preview skipped, model missing: %* / %* / %*"):format(k11, hullstr_7, turretstr_3, gunstr_3)))
                                    break
                                else
                                    v9 = v10:Clone()
                                    v10 = v11:Clone()
                                    v11 = v12:Clone()

                                    setColor(v9, v2, v3, v4, camo)
                                    setColor(v10, v2, v3, v4, camo)
                                    setColor(v11, v2, v3, v4, camo)

                                    _next_2 = next
                                    Descendants, Descendants_2 = v9:GetDescendants()
                                    local dispatchExit5 = nil

                                    for k13, i10 in _next_2, Descendants, Descendants_2 do
                                        local dispatch6 = 85

                                        while true do
                                            if not (dispatch6 < 87) then
                                                if not (dispatch6 < 88) then
                                                    i10.Transparency = 0
                                                    break
                                                end

                                                if i10.Name ~= "Right Track" then
                                                    break
                                                else
                                                    dispatch6 = 88
                                                end
                                            elseif not (dispatch6 < 86) then
                                                dispatch6 = if i10.Name == "Left Track" then 88 else 87
                                            elseif not i10:IsA("MeshPart") then
                                                break
                                            else
                                                dispatch6 = 86
                                            end
                                        end

                                        if dispatchExit5 then
                                            break
                                        end
                                    end

                                    dispatch4 = 90
                                end
                            elseif dispatch4 < 91 then
                                Value = v11.Config.GunCaliber.Value
                                v13 = (calcAmmo(v9, Value)) + calcAmmo(v10, Value)

                                updateSliderUI(k11, v13, v8["slot" .. k11])
                                v10:SetPrimaryPartCFrame(((v9:GetPivot()):ToWorldSpace((CFrame.new(v9.Config.HzPos.Value)))))
                                v10.Mantlet:SetPrimaryPartCFrame(((v10:GetPivot()):ToWorldSpace((CFrame.new(v10.Config.VtPos.Value)))))
                                v11:SetPrimaryPartCFrame(((v10:GetPivot()):ToWorldSpace((CFrame.new(v10.Config.VtPos.Value - v10.Config.GunPos.Value)))))

                                dispatch4 = if Team then 92 else 91
                            else
                                applyDecors(v8["slot" .. k11], v1.hullstr, v9, v1.turretstr, v10, v1.gunstr, v11)

                                dispatch4 = 92
                            end
                        elseif dispatch4 < 96 then
                            if dispatch4 < 94 then
                                if dispatch4 < 93 then
                                    v9.Parent = ViewportFrame
                                    v10.Parent = ViewportFrame
                                    v11.Parent = ViewportFrame
                                    dispatch4 = 93
                                else
                                    v7 = script.Parent["slot" .. k11]
                                    v7.Colors.Orig.BackgroundColor3 = Color3.new(v2, v3, v4)
                                    dispatch4 = if not Team then 95 else 94
                                end
                            elseif dispatch4 < 95 then
                                setupSlotColors(
                                    v7,
                                    k11,
                                    {selectedcolor = "Orig"}
                                )

                                dispatch4 = 98
                            else
                                v5 = v8["slot" .. tostring(v8.currentAslot)]
                                v10 = setupSlotColors
                                v13 = v5
                                dispatch4 = if not v13 then 97 else 96
                            end
                        elseif dispatch4 < 98 then
                            if dispatch4 < 97 then
                                v13 = v5["slot" .. k11]
                                dispatch4 = 97
                            else
                                v10(v7, k11, v13)

                                dispatch4 = 98
                            end
                        elseif dispatch4 < 99 then
                            v7 = u443[("slot%*"):format(k11)]:FindFirstChild("pveonly")
                            dispatch4 = if not v7 then 107 else 99
                        else
                            dispatch4 = if workspace:GetAttribute("custom") == true then 101 else 100
                        end
                    elseif dispatch4 < 108 then
                        if dispatch4 < 104 then
                            if dispatch4 < 102 then
                                v11 = not (dispatch4 < 101)
                                dispatch4 = 102
                            elseif dispatch4 < 103 then
                                dispatch4 = if v11 then 104 else 103
                            else
                                v11 = RunService:IsStudio()
                                dispatch4 = 104
                            end
                        elseif dispatch4 < 106 then
                            if dispatch4 < 105 then
                                v10 = not v11
                                dispatch4 = if not v10 then 106 else 105
                            else
                                v10 = slotIsPvEOnly(v1)
                                dispatch4 = 106
                            end
                        elseif dispatch4 < 107 then
                            v7.Visible = v10
                            dispatch4 = 107
                        else
                            dispatch4 = if k11 ~= 5 then 114 else 108
                        end
                    elseif dispatch4 < 112 then
                        if dispatch4 < 110 then
                            if dispatch4 < 109 then
                                v10 = lo_setvehicle
                                hullstr_6 = v1.hullstr
                                dispatch4 = if not v6 then 110 else 109
                            else
                                v12 = true
                                dispatch4 = 111
                            end
                        elseif dispatch4 < 111 then
                            v12 = false
                            dispatch4 = 111
                        else
                            Model = v9
                            dispatch4 = if Model then 113 else 112
                        end
                    elseif not (dispatch4 < 114) then
                        if not (dispatch4 < 115) then
                            setupVPCamera(ViewportFrame, v9)
                            break
                        end

                        if not v9 then
                            break
                        else
                            dispatch4 = 115
                        end
                    elseif dispatch4 < 113 then
                        Model = ViewportFrame:FindFirstChildWhichIsA("Model")
                        dispatch4 = 113
                    else
                        v10(hullstr_6, v12, Model)

                        dispatch4 = 114
                    end
                end

                if dispatchExit3 then
                    break
                end
            end

            dispatch = 117
        else
            u444 = v8
            u445 = true
            dispatch = if not shared.spawnroomcam then 119 else 118
        end
    end
end)

ReplicatedStorage.Loaded.OnClientEvent:Connect(function(a1) -- Line: 1168; upvalues: u569 (ref), comma_value (val)
    shared.totalMoney2 = a1.inventory.currency.maincurr
    shared.totalPounds2 = a1.inventory.currency.secondarycurr
    u569 = true
    local MainCurrency = script.Parent.TopBar.MainCurrency
    MainCurrency.Text = (comma_value((math.floor(a1.inventory.currency.maincurr))))
        .. "💴"
    local xp = a1.xp
    local v1 = 1000
    local v2 = 1

    while v1 <= xp do
        xp = xp - v1
        v1 = v1 + 500
        v2 = v2 + 1
    end

    script.Parent.TopBar.Level.Text = "Level " .. v2
    script.Parent.TopBar.Level.Frame.Frame.Size = UDim2.new(xp / v1, 0, 1, 0)
end)

local u476 = 0

local function orbit() -- Line: 1186; upvalues: u70 (ref), RunService (val), u476 (ref)
    if _G.spectating then
        return
    end

    if shared.spawnroomcam then
        if u70 then
            RunService:UnbindFromRenderStep("orbitCam")

            u70 = false
        end

        return
    end

    if not u70 then
        u70 = true
        RunService:UnbindFromRenderStep("orbitCam")

        RunService:BindToRenderStep(
            "orbitCam",
            1005,
            function(a1) -- Line: 1201; upvalues: u476 (upval)
                u476 = u476 + a1 / 15
                workspace.CurrentCamera.FieldOfView = 50
                local mapCentre = workspace.Map:FindFirstChildWhichIsA("Folder") and shared.mapCentre
                    or Vector3.new(0, 0, 0)
                local CurrentCamera = workspace.CurrentCamera
                CurrentCamera.CFrame = (CFrame.new(mapCentre)) * CFrame.Angles(0, u476, 0)
                    * CFrame.Angles(-0.5235987755982988, 0, 0)
                    * CFrame.new(0, 3, 400)
            end
        )
    end
end

local v8 = nil

local function v9() -- Line: 1215; upvalues: ReplicatedStorage (val)
    ReplicatedStorage:WaitForChild("retry_l"):FireServer()
end

local v10 = workspace.Map:FindFirstChildWhichIsA("Folder")

if v10 then
    shared.mapScale = v10:GetAttribute("MapScale")
    shared.mapCentre = v10:GetAttribute("MapCentre")
end

orbit()

workspace.Map.ChildAdded:Connect(function() -- Line: 1226; upvalues: u70 (ref), RunService (val), orbit (val)
    if u70 then
        RunService:UnbindFromRenderStep("orbitCam")

        u70 = false
    end

    local Folder = workspace.Map:FindFirstChildWhichIsA("Folder")
    shared.mapScale = Folder:GetAttribute("MapScale")
    shared.mapCentre = Folder:GetAttribute("MapCentre")

    orbit()
end)

local SpawnClick = ReplicatedStorage:WaitForChild("SpawnClick")
script.Parent.Enabled = true
local v11 = tick()

repeat
    task.wait(0.05)

    if not v8 or 3 <= tick() - v8 then
        v8 = tick()
        ReplicatedStorage:WaitForChild("retry_l"):FireServer()
    end

    if not u569 and 120 < tick() - v11 then
        warn((("[loading] no Loaded from the server after %* s"):format(120)))
        LocalPlayer:Kick("Your data didn't reach this server. This doesn't indicate loss. Please rejoin from the garage. (E-112)")

        return
    end
until u569 == true

workspace.Vehicles.ChildAdded:Connect(function(a1) -- Line: 1261; upvalues: LocalPlayer (val)
    task.delay(
        3,
        function() -- Line: 1262; upvalues: LocalPlayer (upval), a1 (val)
            if LocalPlayer.PlayerGui:FindFirstChild("hi")
                and shared.Thermals
                and shared.zoomed.Value then
                local Gun, Tracks, Wheels, WheelsFolder, v1
                local v2 = a1.Hull[a1.HullStr.Value]
                local Attribute = v2:GetAttribute("Wheeled")
                local _next = next
                local Descendants, Descendants_2 = a1:GetDescendants()

                for k, v in _next, Descendants, Descendants_2 do
                    if v:GetAttribute("OriginalColor") and v:IsA("BasePart") then
                        if not Attribute then
                            Tracks = a1.Tracks
                            v1 = v:IsDescendantOf(Tracks)

                            if not v1 then
                                WheelsFolder = a1.WheelsFolder
                                v1 = v:IsDescendantOf(WheelsFolder)

                                if not v1 then
                                    v1 = true

                                    if v.Name ~= "Left Track" then
                                        v1 = true

                                        if v.Name ~= "Right Track" then
                                            if not Attribute then
                                                Gun = a1.Gun
                                                v1 = v:IsDescendantOf(Gun)
                                            else
                                                Wheels = v2.Wheels
                                                v1 = v:IsDescendantOf(Wheels)

                                                if not v1 then
                                                    Gun = a1.Gun
                                                    v1 = v:IsDescendantOf(Gun)
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        elseif not Attribute then
                            Gun = a1.Gun
                            v1 = v:IsDescendantOf(Gun)
                        else
                            Wheels = v2.Wheels
                            v1 = v:IsDescendantOf(Wheels)

                            if not v1 then
                                Gun = a1.Gun
                                v1 = v:IsDescendantOf(Gun)
                            end
                        end

                        if v1 then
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
    )
end)

if not _G.informed then
    _G.informed = true
    game.TextChatService.TextChannels.RBXGeneral:DisplaySystemMessage("Hold <font color=\"#bdcbff\"><b>alt</b></font> to activate mouse cursor")
    game.TextChatService.TextChannels.RBXGeneral:DisplaySystemMessage("---")
end

function v11(a1) -- Line: 1293
    if a1 then
        a1:Disconnect()
    end
end

function v9(a1) -- Line: 1297
    if a1 then
        for k, v in next, a1 do
            v:Disconnect()
        end
    end
end

shared.ballisticstbl = {}
shared.ballisticstbl2 = {}
shared.hittbl = {}
local u614 = {"Wall", "Small Barricade", "Tank Trap", "67 Wall", "Platform", "Ramp", "AmmoCrate", "HealthCrate"}
local v12 = shared

function v12.RemoveTankFunc()
    -- Line: 1316
    -- upvalues: RunService (val), u614 (val), defaultkeybinds (val), CC (val), LocalPlayer (val)
    -- upvalues: UserInputService (val)
    local __G, err, success_2, v1, v2, v3

    if shared.clearTurretLockHint then
        shared.clearTurretLockHint()
    end

    if shared.clearGravityGunHint then
        shared.clearGravityGunHint()
    end

    RunService:UnbindFromRenderStep("placement")
    _G.clearkeybindconns()

    for k, v in pairs(u614) do
        if _G[("placing%*"):format(v)] ~= nil then
            __G = _G
            __G[(("placing%*"):format(v))] = false
        end
    end

    if workspace:FindFirstChild("_temp") then
        for k2, i in pairs(workspace._temp:GetChildren()) do
            if i:GetAttribute("filter") then
                i:Destroy()
            end
        end
    end

    for k3, j in pairs(defaultkeybinds) do
        for k4, k5 in pairs(j) do
            if not k5.persist then
                _G[k4] = nil
            end
        end
    end

    shared.SelectedShell = nil
    CC:TerminateDirConnections("controllers")

    LocalPlayer.PlayerScripts.CountDown.Disabled = true
    LocalPlayer.PlayerScripts.VehicleController.Disabled = true
    LocalPlayer.PlayerScripts.AirController.Disabled = true
    local PlaneController = LocalPlayer.PlayerScripts:FindFirstChild("PlaneController")

    if PlaneController and not PlaneController.Disabled then
        PlaneController.Disabled = true
        pcall(function() -- Line: 1358
            require(game.ReplicatedStorage.PlaneHi):Stop()
        end)
    end

    local v4 = {
        QConsole = true,
        QonsoleTournament = true,
        Warnings = true,
        BubbleChat = true,
        SurfaceGui = true,
        Chat = true,
        Freecam = true,
        SpawnGui = true,
        GameGui = true,
        Notifications = true,
        Extra = true,
        Other = true,
        TransitionGui = true,
        HelpGui = true,
        LoadingGui = true,
        Admin = true,
        LayoutEditor = true,
        LayoutEditorChrome = true,
        killcam = true,
        spawn = true,
        gameplay = true,
        mvp = true,
        safearea = true,
        shop_new = true,
        confetti = true,
        Prompts = true,
        customise = true,
        CustomiseDecors = true,
    }
    local _next = next
    local Children, Children_2 = LocalPlayer.PlayerGui:GetChildren()

    for k6, n in _next, Children, Children_2 do
        if not v4[n.Name] then
            n:Destroy()
        end
    end

    if LocalPlayer.PlayerGui:FindFirstChild("Other") then
        for k7, m in pairs(LocalPlayer.PlayerGui.Other:GetChildren()) do
            if m.Name ~= "UnibarLeftFrame" and m.Name ~= "compass" then
                m:Destroy()
            end
        end
    end

    shared.SelectedShell = nil
    shared.counterCrew = 9
    shared.repairing = false

    if shared.ui then
        shared.ui:Destroy()

        shared.ui = nil
    end

    if shared.ui2 then
        shared.ui2:Destroy()

        shared.ui2 = nil
    end

    if shared.ui3 then
        shared.ui3:Destroy()

        shared.ui3 = nil
    end

    for k8, i5 in next, {
        "rsvpcam",
        "rsfiregun1",
        "rsfiregun2",
        "turretc",
        "chassisc",
        "inputb",
        "inputc",
        "inpute",
        "modulesattrc",
        "crewattrc1",
        "crewattrc2",
        "mb1d",
        "mb1u",
        "mb2d",
        "mb2u",
        "intc",
        "mwf",
        "mwb",
        "zoomc",
        "ib",
        "ie",
        "tracklhpc",
        "trackrhpc",
        "fc",
        "rc",
        "ib2",
        "ie2",
        "th",
        "ltrackr",
        "rtrackr",
        "ib3",
        "svc",
        "fovc",
        "intc2",
        "zicc",
        "enginehpc",
        "er",
        "tr",
        "rr",
        "hzr",
        "vtr",
        "cr",
        "br",
        "rd",
        "rg",
        "acs",
        "zbtn",
        "me",
        "ml",
        "rpd",
        "ef",
        "rb",
        "wr",
    } do
        v1 = shared[i5]

        if v1 then
            v1:Disconnect()
        end
    end

    shared.fkeyhb = nil
    shared.fkeyhb2 = nil
    shared.jkeyhb = nil

    if shared.runserviceXD then
        shared.runserviceXD:UnbindFromRenderStep("cam")
    end

    local _next_3 = next
    local v5 = {
        "ballisticstbl",
        "ballisticstbl2",
        "hittbl",
        "connTblShell",
        "chassisConns",
        "turretConns",
        "gunConns",
        "repairConns",
        "repairInputConns",
        "putOutFireConns",
        "heliConns",
    }
    local v6 = nil

    for k9, i6 in _next_3, v5, v6 do
        v1 = shared[i6]

        if v1 then
            for k10, i7 in next, v1 do
                i7:Disconnect()
            end
        end
    end

    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    UserInputService.MouseIconEnabled = true
    UserInputService.MouseDeltaSensitivity = 1 * (shared.ThirdPersonSens or 1)
    shared.FCS = false
    shared.Thermals = false
    shared.gunBrick = nil
    local _next_4 = next
    local Attributes, Attributes_2 = game.Lighting:GetAttributes()

    for k11, i8 in _next_4, Attributes, Attributes_2 do
        pcall(function() -- Line: 1416; upvalues: k11 (val), i8 (val)
            game.Lighting[k11] = i8
        end)
    end

    if shared.GlobalShadows then
        game.Lighting.GlobalShadows = shared.GlobalShadows.Value
    end

    local ColorCorrectionEffect = game.Lighting:FindFirstChildWhichIsA("ColorCorrectionEffect")

    if ColorCorrectionEffect then
        local _next_5 = next
        local Attributes_3, Attributes_4 = ColorCorrectionEffect:GetAttributes()

        for k12, i9 in _next_5, Attributes_3, Attributes_4 do
            ColorCorrectionEffect[k12] = i9
        end
    end

    local Atmosphere = game.Lighting:FindFirstChildWhichIsA("Atmosphere")

    if Atmosphere then
        local _next_6 = next
        local Attributes_5, Attributes_6 = Atmosphere:GetAttributes()

        for k13, i10 in _next_6, Attributes_5, Attributes_6 do
            Atmosphere[k13] = i10
        end
    end

    local DepthOfField = game.Lighting:FindFirstChild("DepthOfField")

    if DepthOfField then
        DepthOfField.Enabled = false
    end

    local VehicleModuleScripts = game.ReplicatedStorage:FindFirstChild("VehicleModuleScripts")
    local _next_7 = next
    v5 = {"TurretControls", "HeliControls"}
    v6 = nil

    for k14, i11 in _next_7, v5, v6 do
        v1 = VehicleModuleScripts and VehicleModuleScripts:FindFirstChild(i11)
        v1 = v1 and v1:FindFirstChild("Lighting")
        v2 = false
        v3 = nil

        if v1 then
            success_2, err = pcall(require, v1)
            v2 = success_2
            v3 = err
        end

        if v2 and type(v3) == "table" then
            if v3.thermalsenabled or v3.nvdenabled or v3.nvdApplied then
                if type(v3.disarmSpawnWatch) == "function" then
                    pcall(v3.disarmSpawnWatch)
                end

                v3.thermalsenabled = false
                v3.nvdenabled = false
                v3.nvdApplied = false
                v1 = game.Lighting:FindFirstChildWhichIsA("SunRaysEffect")

                if v1 then
                    v1.Enabled = true
                end
            end
        end
    end

    local ThermalBlur = game.Lighting:FindFirstChild("ThermalBlur")

    if ThermalBlur then
        ThermalBlur:Destroy()
    end
end

local u648 = true
local TransitionGui = LocalPlayer.PlayerGui:WaitForChild("TransitionGui")
local v13 = TransitionGui.Frame
local TransitionGui_2 = game.StarterGui:FindFirstChild("TransitionGui")
local u665 = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
local u666 = {}

local function authoredCopy(a1) -- Line: 1466; upvalues: TransitionGui_2 (val), TransitionGui (val)
    if not TransitionGui_2 then
        return a1
    end

    local v1 = {}
    local Parent = a1

    while Parent do
        if Parent == TransitionGui then
            break
        end

        table.insert(v1, 1, Parent.Name)

        Parent = Parent.Parent
    end

    local v2 = TransitionGui_2

    for k, v in next, v1 do
        v2 = v2:FindFirstChild(v)

        if not v2 then
            return a1
        end
    end

    return v2
end

local function v14(a1) -- Line: 1484; upvalues: authoredCopy (val), u666 (val)
    local v1 = authoredCopy(a1)
    local v2 = nil

    if a1:IsA("GuiObject") then
        v2 = {BackgroundTransparency = v1.BackgroundTransparency}

        if a1:IsA("ImageLabel") or a1:IsA("ImageButton") then
            v2.ImageTransparency = v1.ImageTransparency
        elseif a1:IsA("TextLabel") or a1:IsA("TextButton") or a1:IsA("TextBox") then
            v2.TextTransparency = v1.TextTransparency
            v2.TextStrokeTransparency = v1.TextStrokeTransparency
        end
    elseif a1:IsA("UIStroke") or a1:IsA("UIShadow") then
        v2 = {Transparency = v1.Transparency}
    end

    if v2 then
        u666[a1] = v2
    end
end

v14(v13)

local v15 = next
local v16, v17 = v13:GetDescendants()

for k2, i in v15, v16, v17 do
    v14(i)
end

local function fadeTransition(a1, a2) -- Line: 1506; upvalues: u666 (val), TweenService (val), u665 (val)
    local _next_2, v1, v2
    local _next = next
    local v3 = nil
    local v4, v5 = a1, a2

    for k, v in _next, u666, v3 do
        v2 = {}
        _next_2 = next
        v1 = nil

        for k2, i in _next_2, v, v1 do
            v2[k2] = v4 and i or 1
        end

        TweenService:Create(k, v5 or u665, v2):Play()
    end
end

fadeTransition(false, TweenInfo.new(0))

local u694 = 0

function v13(a1) -- Line: 1520; upvalues: u665 (val)
    return a1 and TweenInfo.new(a1, u665.EasingStyle, u665.EasingDirection) or u665
end

function shared.closetransition(a1) -- Line: 1524; upvalues: u694 (ref), fadeTransition (val), u665 (val)
    u694 = u694 + 1
    fadeTransition(true, a1 and TweenInfo.new(a1, u665.EasingStyle, u665.EasingDirection) or u665)
    task.wait(a1 or u665.Time)
end

function shared.opentransition(a1)
    -- Line: 1530
    -- upvalues: u694 (ref), RunService (val), fadeTransition (val), u665 (val)
    u694 = u694 + 1
    local u3 = u694

    task.spawn(function()
        -- Line: 1535
        -- upvalues: RunService (upval), u3 (val), u694 (upval), fadeTransition (upval), a1 (val), u665 (upval)
        local v1 = os.clock() + 3

        repeat
        until (RunService.RenderStepped:Wait()) < 0.1 or v1 < os.clock()

        if u3 == u694 then
            fadeTransition(false, a1 and TweenInfo.new(a1, u665.EasingStyle, u665.EasingDirection) or u665)
        end
    end)
end

local u701 = 0

SpawnClick.OnClientEvent:Connect(function(a1, a2)
    -- Line: 1552
    -- upvalues: u67 (ref), u65 (ref), u694 (ref), fadeTransition (val), u665 (val), LocalPlayer (val), u648 (ref)
    -- upvalues: orbit (val), RunService (val), Notification (val), Notifications (val), u70 (ref), u701 (ref)
    local v1

    if a1 == "wave_release" then
        u67 = false

        if u65 then
            u65(true)
        end

        u694 = u694 + 1
        fadeTransition(true, u665)
        task.wait(u665.Time)

        LocalPlayer.PlayerGui.SpawnGui.Enabled = false

        return
    end

    if a1 == "wave_failed" then
        u67 = false

        if u65 then
            u65(true)
        end

        u648 = true
        LocalPlayer.PlayerGui.SpawnGui.Enabled = true

        orbit()

        u694 = u694 + 1
        local u35 = u694
        local spawn = task.spawn
        local u37 = nil

        spawn(function()
            -- Line: 1535
            -- upvalues: RunService (upval), u35 (val), u694 (upval), fadeTransition (upval), u37 (val), u665 (upval)
            local v1 = os.clock() + 3

            repeat
            until (RunService.RenderStepped:Wait()) < 0.1 or v1 < os.clock()

            if u35 == u694 then
                fadeTransition(false, u37 and TweenInfo.new(u37, u665.EasingStyle, u665.EasingDirection) or u665)
            end
        end)

        Notification.New(
            Notifications,
            "Spawn failed. Pick a vehicle for the next wave!",
            false,
            {TextColor3 = Color3.fromRGB(255, 82, 47)}
        )

        return
    end

    if a1 == "enable" then
        u67 = false

        if u65 then
            u65(true)
        end

        if u70 then
            RunService:UnbindFromRenderStep("orbitCam")

            u70 = false
        end

        v1 = a2
            or workspace.Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name)
        local Attribute_2 = v1 and v1:GetAttribute("heli")
        LocalPlayer.PlayerScripts.CountDown.Disabled = false
        local Attribute_3 = v1
            and v1:GetAttribute("plane") and LocalPlayer.PlayerScripts:FindFirstChild("PlaneController")

        if Attribute_3 then
            Attribute_3.Disabled = false
        elseif not Attribute_2 then
            LocalPlayer.PlayerScripts.VehicleController.Disabled = false
        else
            LocalPlayer.PlayerScripts.AirController.Disabled = false
        end

        u694 = u694 + 1
        local u119 = u694
        local spawn_2 = task.spawn
        local u121 = nil

        spawn_2(function()
            -- Line: 1535
            -- upvalues: RunService (upval), u119 (val), u694 (upval), fadeTransition (upval), u121 (val), u665 (upval)
            local v1 = os.clock() + 3

            repeat
            until (RunService.RenderStepped:Wait()) < 0.1 or v1 < os.clock()

            if u119 == u694 then
                fadeTransition(false, u121 and TweenInfo.new(u121, u665.EasingStyle, u665.EasingDirection) or u665)
            end
        end)

        return
    end

    if a1 == "onfoot" then
        if u70 then
            RunService:UnbindFromRenderStep("orbitCam")

            u70 = false
        end

        u694 = u694 + 1
        local u133 = u694
        local spawn_3 = task.spawn
        local u135 = nil

        spawn_3(function()
            -- Line: 1535
            -- upvalues: RunService (upval), u133 (val), u694 (upval), fadeTransition (upval), u135 (val), u665 (upval)
            local v1 = os.clock() + 3

            repeat
            until (RunService.RenderStepped:Wait()) < 0.1 or v1 < os.clock()

            if u133 == u694 then
                fadeTransition(false, u135 and TweenInfo.new(u135, u665.EasingStyle, u665.EasingDirection) or u665)
            end
        end)

        return
    end

    if a1 == "disable" and u701 == 0 then
        local Attribute_4, Vehicles_2
        LocalPlayer.PlayerGui.GameGui.Enabled = true
        u701 = 1
        u694 = u694 + 1

        fadeTransition(true, u665)
        task.wait(u665.Time)

        v1 = os.clock() + 3

        while true do
            Vehicles_2 = workspace.Vehicles
            Attribute_4 = LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name

            if not Vehicles_2:FindFirstChild(Attribute_4) or not (os.clock() < v1) then
                break
            end

            task.wait()
        end

        shared.RemoveTankFunc()

        u648 = true
        LocalPlayer.PlayerGui.SpawnGui.Enabled = true

        orbit()

        u694 = u694 + 1
        local u191 = u694
        local spawn_4 = task.spawn
        local u193 = nil

        spawn_4(function()
            -- Line: 1535
            -- upvalues: RunService (upval), u191 (val), u694 (upval), fadeTransition (upval), u193 (val), u665 (upval)
            local v1 = os.clock() + 3

            repeat
            until (RunService.RenderStepped:Wait()) < 0.1 or v1 < os.clock()

            if u191 == u694 then
                fadeTransition(false, u193 and TweenInfo.new(u193, u665.EasingStyle, u665.EasingDirection) or u665)
            end
        end)

        task.delay(
            2,
            function() -- Line: 1634; upvalues: u701 (upval)
                u701 = 0
            end
        )
    end
end)

local Sounds = v2:WaitForChild("Sounds")
local Interior = v2:WaitForChild("Interior")

local function applyMapObjects(a1) -- Line: 1642
    local Children, Children_2, Children_3, Children_4, _next_2, _next_3
    local _next = next
    local Descendants, Descendants_2 = a1:GetDescendants()

    for k, v in _next, Descendants, Descendants_2 do
        if v:IsA("PointLight") or v:IsA("SurfaceLight") or v:IsA("SpotLight") then
            v.Enabled = shared.MapLights.Value
        elseif string.find(v.Name, "TREELOW") then
            if not shared.HQTrees.Value then
                _next_3 = next
                Children_3, Children_4 = v.Parent:GetChildren()

                for k2, i in _next_3, Children_3, Children_4 do
                    i.Transparency = 1
                end

                v.Transparency = 0.02
            else
                _next_2 = next
                Children, Children_2 = v.Parent:GetChildren()

                for k3, j in _next_2, Children, Children_2 do
                    if j.Transparency == 1 and not v:FindFirstChildWhichIsA("ParticleEmitter") then
                        j.Transparency = 0
                    end
                end

                v.Transparency = 1
            end
        elseif string.find(v.Name, "CACTUSLOW") then
            if not shared.HQTrees.Value then
                _next_3 = next
                Children_3, Children_4 = v.Parent:GetChildren()

                for k4, k5 in _next_3, Children_3, Children_4 do
                    k5.Transparency = 1
                end

                v.Transparency = 0.02
            else
                _next_2 = next
                Children, Children_2 = v.Parent:GetChildren()

                for k6, n in _next_2, Children, Children_2 do
                    if n.Transparency == 1 and not v:FindFirstChildWhichIsA("ParticleEmitter") then
                        n.Transparency = 0
                    end
                end

                v.Transparency = 1
            end
        end
    end
end

local function refreshMapGraphics() -- Line: 1664; upvalues: applyMapObjects (val)
    local Map = workspace:FindFirstChild("Map")

    if Map then
        applyMapObjects(Map)
    end

    local DestructibleObjects = workspace:FindFirstChild("DestructibleObjects")

    if DestructibleObjects then
        applyMapObjects(DestructibleObjects)
    end
end

shared.refreshMapGraphics = refreshMapGraphics
local u728 = true
local v18 = next
local v19, v20 = script.Parent:GetChildren()

for k3, j in v18, v19, v20 do
    if j:IsA("TextButton") and string.find(j.Name, "slot") then
        j.MouseButton1Click:Connect(function()
            -- Line: 1676
            -- upvalues: LocalPlayer (val), Notification (val), Notifications (val), RunService (val), u444 (ref)
            -- upvalues: slotIsPvEOnly (val), j (val), Sounds (val), TweenService (val), Interior (val), u648 (ref)
            -- upvalues: ReplicatedStorage (val), lo_activesethaspve (val), u728 (ref), SpawnClick (val), u64 (ref)
            -- upvalues: u694 (ref), fadeTransition (val), u665 (val), refreshMapGraphics (val)
            local v1

            if shared.spawnroomcam
                or LocalPlayer.PlayerGui:FindFirstChild("LoadingGui")
                or shared.RTB ~= false then
                return
            end

            if workspace:GetAttribute("gamemode") == "Elimination" then
                if LocalPlayer:GetAttribute("elim_out") then
                    Notification.New(
                        Notifications,
                        "You're eliminated. Spectate until next round!",
                        false,
                        {TextColor3 = Color3.fromRGB(255, 82, 47)}
                    )
                    return
                end

                if not workspace:GetAttribute("elim_canspawn") then
                    Notification.New(
                        Notifications,
                        "Wait for the round to start!",
                        false,
                        {TextColor3 = Color3.fromRGB(255, 190, 70)}
                    )
                    return
                end
            end

            if not (workspace:GetAttribute("custom") == true)
                and not RunService:IsStudio()
                and u444
                and slotIsPvEOnly(u444[j.Name]) then
                Notification.New(
                    Notifications,
                    "Cannot use this here! (PvE only slot)",
                    false,
                    {TextColor3 = Color3.fromRGB(255, 82, 47)}
                )
                return
            end

            if Sounds:FindFirstChild("eqgroup") then
                v1 = TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
                TweenService:Create(
                    Sounds.EqualizerSoundEffect,
                    v1,
                    {HighGain = 0}
                ):Play()

                TweenService:Create(
                    Sounds.EqualizerSoundEffect,
                    v1,
                    {MidGain = 0}
                ):Play()
            end

            TweenService:Create(
                Interior,
                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
                {Volume = 0.3}
            ):Play()

            if u648
                and not ReplicatedStorage:WaitForChild("PreMatchTimer").Value
                and not ReplicatedStorage:WaitForChild("Intermission").Value then
                local v2, v3

                if shared.selspawn
                    and shared.selspawn:GetAttribute("spawntype") == "air"
                    and j.Name ~= "slot5" then
                    return
                end

                u648 = false
                task.spawn(function() -- Line: 1710; upvalues: ReplicatedStorage (upval)
                    local v1 = ReplicatedStorage.Click:Clone()
                    v1.Parent = workspace.Projectiles

                    v1:Play()
                    task.wait(v1.TimeLength)
                    v1:Destroy()
                end)

                if j.Name == "slot5" and lo_activesethaspve() then
                    Notification.New(
                        Notifications,
                        "This loadout has PvE only weapons. Change it to spawn!",
                        false,
                        {TextColor3 = Color3.fromRGB(255, 82, 47)}
                    )

                    u648 = true

                    return
                end

                v1, v2, v3 = (ReplicatedStorage:WaitForChild("canspawn")):InvokeServer(j.Name)

                if v2 == 1 then
                    Notification.New(
                        Notifications,
                        "Map is too small to spawn this!",
                        false,
                        {TextColor3 = Color3.fromRGB(255, 82, 47)}
                    )
                elseif v2 == 2 then
                    Notification.New(
                        Notifications,
                        ("This vehicle is above this room's max tier (Tier %*)!"):format((workspace:GetAttribute("custom_max_tier")) or 13),
                        false,
                        {TextColor3 = Color3.fromRGB(255, 82, 47)}
                    )
                elseif v2 == 3 then
                    Notification.New(
                        Notifications,
                        ("This vehicle is later than this room's max era (%*)!"):format((workspace:GetAttribute("custom_max_era")) or "any"),
                        false,
                        {TextColor3 = Color3.fromRGB(255, 82, 47)}
                    )
                elseif v2 == 4 then
                    Notification.New(
                        Notifications,
                        "This loadout has PvE only weapons. Change it to spawn!",
                        false,
                        {TextColor3 = Color3.fromRGB(255, 82, 47)}
                    )
                elseif v2 == 5 then
                    Notification.New(
                        Notifications,
                        ("%* is banned in this room!"):format(not (type(v3) ~= "string") and v3 or "A module on this vehicle"),
                        false,
                        {TextColor3 = Color3.fromRGB(255, 82, 47)}
                    )
                elseif v2 == 8 then
                    local New_10 = Notification.New
                    local v4 = {TextColor3 = Color3.fromRGB(255, 82, 47)}

                    New_10(Notifications, not (type(v3) ~= "string") and v3 or "A teammate already has a part on this vehicle!", false, v4)
                end

                if not v1 then
                    u648 = true
                    return
                end

                if workspace:GetAttribute("spawn_wave_enabled") == true then
                    if u728 then
                        u728 = false
                        SpawnClick:FireServer(j.Name, shared.selspawn)

                        task.delay(
                            1,
                            function() -- Line: 1754; upvalues: u728 (upval)
                                u728 = true
                            end
                        )
                    end

                    u648 = true

                    if u64 then
                        u64()
                    end

                    return
                end

                u694 = u694 + 1
                fadeTransition(true, u665)
                task.wait(u665.Time)

                LocalPlayer.PlayerGui.SpawnGui.Enabled = false

                if u728 then
                    u728 = false
                    SpawnClick:FireServer(j.Name, shared.selspawn)

                    task.delay(
                        5,
                        function() -- Line: 1773; upvalues: u728 (upval)
                            u728 = true
                        end
                    )

                    task.defer(refreshMapGraphics)
                end
            end
        end)
    end
end

_G.refreshSpawnSlots = check
local u745 = false
local u746 = nil
local u747 = {}
local Team = LocalPlayer.Team
local u753 = nil

local function elimMode() -- Line: 1790
    return workspace:GetAttribute("gamemode") == "Elimination"
end

local function outForRound() -- Line: 1794; upvalues: LocalPlayer (val)
    return workspace:GetAttribute("gamemode") == "Elimination"
        and LocalPlayer:GetAttribute("elim_out") == true
end

local function isAlive(a1) -- Line: 1798
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1.Parent ~= nil then
            v1 = a1:GetAttribute("Dead") ~= true
        end
    end

    return v1
end

local function crewChassisName(a1) -- Line: 1802
    local Attribute = a1:GetAttribute("CrewChassis")

    if type(Attribute) == "string" and Attribute ~= "" then
        return Attribute
    end

    return "Chassis" .. a1.Name
end

local function ownChassis() -- Line: 1810; upvalues: LocalPlayer (val)
    local Vehicles = workspace:FindFirstChild("Vehicles")
    local v1 = false

    if Vehicles ~= nil then
        v1 = false

        if LocalPlayer:GetAttribute("CrewOut") ~= true then
            local v2 = LocalPlayer
            local Attribute = v2:GetAttribute("CrewChassis")
            local v3 = Vehicles:FindFirstChild(if type(Attribute) ~= "string" then "Chassis" .. v2.Name else if Attribute == "" then "Chassis" .. v2.Name else Attribute)
            v1 = false

            if v3 ~= nil then
                v1 = false

                if v3.Parent ~= nil then
                    v1 = v3:GetAttribute("Dead") ~= true
                end
            end
        end
    end

    return v1
end

local function canSpectateNow() -- Line: 1815; upvalues: LocalPlayer (val), ReplicatedStorage (val), u67 (ref)
    local Vehicles = workspace:FindFirstChild("Vehicles")
    local v1 = false

    if Vehicles ~= nil then
        v1 = false

        if LocalPlayer:GetAttribute("CrewOut") ~= true then
            local v2 = LocalPlayer
            local Attribute = v2:GetAttribute("CrewChassis")
            local v3 = Vehicles:FindFirstChild(if type(Attribute) ~= "string" then "Chassis" .. v2.Name else if Attribute == "" then "Chassis" .. v2.Name else Attribute)
            v1 = false

            if v3 ~= nil then
                v1 = false

                if v3.Parent ~= nil then
                    v1 = v3:GetAttribute("Dead") ~= true
                end
            end
        end
    end

    local v4 = not v1

    if v4 then
        v4 = not ReplicatedStorage.Intermission.Value

        if v4 then
            v4 = not ReplicatedStorage.PreMatchTimer.Value

            if v4 then
                v4 = not (workspace:GetAttribute("gamemode") == "Elimination")

                if not v4 then
                    v4 = workspace:GetAttribute("gamemode") == "Elimination"
                        and LocalPlayer:GetAttribute("elim_out") == true

                    if not v4 then
                        if not (workspace:GetAttribute("spawn_wave_enabled") == true) then
                            return false
                        end

                        if LocalPlayer:GetAttribute("spawn_wave_queued") == true then
                            u67 = false
                            return true
                        end

                        v4 = u67
                    end
                end
            end
        end
    end

    return v4
end

local function buildTargets() -- Line: 1822; upvalues: LocalPlayer (val), Team (ref)
    local Attribute_2, v1, v2
    local v3 = {}
    local Vehicles = workspace:FindFirstChild("Vehicles")

    if not Vehicles then
        return v3
    end

    local Team_2 = LocalPlayer.Team or Team

    if not Team_2 then
        return v3
    end

    local v4 = {}

    if LocalPlayer:GetAttribute("CrewOut") == true then
        local v5 = LocalPlayer
        local Attribute = v5:GetAttribute("CrewChassis")
        local v6 = Vehicles:FindFirstChild(if type(Attribute) ~= "string" then "Chassis" .. v5.Name else if Attribute == "" then "Chassis" .. v5.Name else Attribute)
        local v7 = false

        if v6 ~= nil then
            v7 = false

            if v6.Parent ~= nil then
                v7 = v6:GetAttribute("Dead") ~= true
            end
        end

        if v7 then
            v4[v6] = true
            v3[#v3 + 1] = {key = "P:crew", label = "Your tank", chassis = v6}
        end
    end

    for i, v in ipairs(game.Players:GetPlayers()) do
        if v ~= LocalPlayer and v.Team == Team_2 then
            Attribute_2 = v:GetAttribute("CrewChassis")
            v2 = Vehicles:FindFirstChild(if type(Attribute_2) ~= "string" then "Chassis" .. v.Name else if Attribute_2 == "" then "Chassis" .. v.Name else Attribute_2)
            v1 = false

            if v2 ~= nil then
                v1 = false

                if v2.Parent ~= nil then
                    v1 = v2:GetAttribute("Dead") ~= true
                end
            end

            if v1 and not v4[v2] then
                v4[v2] = true
                v3[#v3 + 1] = {key = "P:" .. v.Name, label = v.DisplayName, chassis = v2}
            end
        end
    end

    return v3
end

local function indexOfKey(a1, a2) -- Line: 1852
    for i, v in ipairs(a1) do
        if v.key == a2 then
            return i
        end
    end

    return nil
end

local function stopOrbit() -- Line: 1861; upvalues: u70 (ref), RunService (val)
    if u70 then
        RunService:UnbindFromRenderStep("orbitCam")

        u70 = false
    end
end

local function disconnectTargetConns() -- Line: 1868; upvalues: u747 (val)
    for i, v in ipairs(u747) do
        v:Disconnect()
    end

    table.clear(u747)
end

local function u769(a1, a2) -- Line: 1875; upvalues: u747 (val), u746 (ref), u753 (ref)
    for i, v in ipairs(u747) do
        v:Disconnect()
    end

    table.clear(u747)

    local v1 = a1[a2]
    u746 = v1 and v1.key or nil

    if v1 then
        if _G.onspectatetarget then
            _G.onspectatetarget(v1.label)
        end

        if _G.Spectate and _G.Spectate.SetTarget then
            _G.Spectate.SetTarget(v1.chassis)
        end

        u747[#u747 + 1] = ((v1.chassis:GetAttributeChangedSignal("Dead")):Connect(function()
            -- Line: 1886
            -- upvalues: u753 (upval)
            if u753 then
                u753()
            end
        end))
    end
end

local function u770()
    -- Line: 1894
    -- upvalues: u745 (ref), LocalPlayer (val), ReplicatedStorage (val), u67 (ref), buildTargets (val), u70 (ref)
    -- upvalues: RunService (val), u746 (ref), u769 (ref), u753 (ref)
    if not u745 then
        local Vehicles = workspace:FindFirstChild("Vehicles")
        local v1 = false

        if Vehicles ~= nil then
            v1 = false

            if LocalPlayer:GetAttribute("CrewOut") ~= true then
                local v2 = LocalPlayer
                local Attribute = v2:GetAttribute("CrewChassis")
                local v3 = Vehicles:FindFirstChild(if type(Attribute) ~= "string" then "Chassis" .. v2.Name else if Attribute == "" then "Chassis" .. v2.Name else Attribute)
                v1 = false

                if v3 ~= nil then
                    v1 = false

                    if v3.Parent ~= nil then
                        v1 = v3:GetAttribute("Dead") ~= true
                    end
                end
            end
        end

        local v4 = not v1

        if v4 then
            v4 = not ReplicatedStorage.Intermission.Value

            if v4 then
                v4 = not ReplicatedStorage.PreMatchTimer.Value

                if v4 then
                    v4 = not (workspace:GetAttribute("gamemode") == "Elimination")

                    if not v4 then
                        v4 = workspace:GetAttribute("gamemode") == "Elimination"
                            and LocalPlayer:GetAttribute("elim_out") == true

                        if not v4 then
                            if not (workspace:GetAttribute("spawn_wave_enabled") == true) then
                                v4 = false
                            elseif LocalPlayer:GetAttribute("spawn_wave_queued") ~= true then
                                v4 = u67
                            else
                                u67 = false
                                v4 = true
                            end
                        end
                    end
                end
            end
        end

        if v4 then
            if _G.Spectate and _G.Spectate.Start then
                v4 = buildTargets()

                if #v4 == 0 then
                    return
                end

                u745 = true
                _G.spectating = true

                if u70 then
                    RunService:UnbindFromRenderStep("orbitCam")

                    u70 = false
                end

                if _G.refreshSpawnSlots then
                    _G.refreshSpawnSlots()
                end

                if _G.spectateMap then
                    _G.spectateMap(true)
                end

                if not u746 then
                    v1 = 1
                else
                    local v5 = u746

                    for i, v in ipairs(v4) do
                        if v.key == v5 then
                            v1 = i or 1
                            _G.Spectate.Start(v4[v1].chassis)
                            u769(v4, v1)
                            u753()

                            return
                        end
                    end

                    v1 = 1
                end

                _G.Spectate.Start(v4[v1].chassis)
                u769(v4, v1)
                u753()
            end
        end
    end
end

local function u771(a1)
    -- Line: 1922
    -- upvalues: LocalPlayer (val), u67 (ref), u745 (ref), u747 (val), orbit (val), u753 (ref)
    if not a1 then
        local v1

        if not (workspace:GetAttribute("spawn_wave_enabled") == true) then
            v1 = false
        elseif LocalPlayer:GetAttribute("spawn_wave_queued") ~= true then
            v1 = u67
        else
            u67 = false
            v1 = true
        end

        if v1 then
            return
        end
    end

    if not u745 then
        return
    end

    u745 = false

    for i, v in ipairs(u747) do
        v:Disconnect()
    end

    table.clear(u747)

    if _G.Spectate and _G.Spectate.Stop then
        _G.Spectate.Stop()
    end

    _G.spectating = false

    if _G.refreshSpawnSlots then
        _G.refreshSpawnSlots()
    end

    if _G.spectateMap then
        _G.spectateMap(false)
    end

    orbit()
    u753()
end

function u753()
    -- Line: 1961
    -- upvalues: LocalPlayer (val), ReplicatedStorage (val), u67 (ref), buildTargets (val), u745 (ref), u771 (ref)
    -- upvalues: u746 (ref), u769 (ref), u770 (ref)
    local v1
    local Vehicles = workspace:FindFirstChild("Vehicles")
    local v2 = false

    if Vehicles ~= nil then
        v2 = false

        if LocalPlayer:GetAttribute("CrewOut") ~= true then
            local v3 = LocalPlayer
            local Attribute = v3:GetAttribute("CrewChassis")
            v1 = Vehicles:FindFirstChild(if type(Attribute) ~= "string" then "Chassis" .. v3.Name else if Attribute == "" then "Chassis" .. v3.Name else Attribute)
            v2 = false

            if v1 ~= nil then
                v2 = false

                if v1.Parent ~= nil then
                    v2 = v1:GetAttribute("Dead") ~= true
                end
            end
        end
    end

    local v4 = not v2

    if v4 then
        v4 = not ReplicatedStorage.Intermission.Value

        if v4 then
            v4 = not ReplicatedStorage.PreMatchTimer.Value

            if v4 then
                v4 = not (workspace:GetAttribute("gamemode") == "Elimination")

                if not v4 then
                    v4 = workspace:GetAttribute("gamemode") == "Elimination"
                        and LocalPlayer:GetAttribute("elim_out") == true

                    if not v4 then
                        if not (workspace:GetAttribute("spawn_wave_enabled") == true) then
                            v4 = false
                        elseif LocalPlayer:GetAttribute("spawn_wave_queued") ~= true then
                            v4 = u67
                        else
                            u67 = false
                            v4 = true
                        end
                    end
                end
            end
        end
    end

    v2 = v4 and buildTargets() or {}
    local v5 = #v2 > 0

    if not (workspace:GetAttribute("spawn_wave_enabled") == true) then
        v1 = false
    elseif LocalPlayer:GetAttribute("spawn_wave_queued") ~= true then
        v1 = u67
    else
        u67 = false
        v1 = true
    end

    if not u745 then
        if v1 and v4 and v5 then
            u770()
        end
    elseif not v4 or not v5 then
        u771(true)
    elseif not u746 then
        u769(v2, 1)
    else
        local v6 = u746

        for i, v in ipairs(v2) do
            if v.key == v6 then
                if not i then
                    u769(v2, 1)
                end

                if _G.onspectatestate then
                    _G.onspectatestate(v4 and v5 and not u745 and not v1, u745, v1)
                end

                return
            end
        end

        if true then
            u769(v2, 1)
        end
    end

    if _G.onspectatestate then
        _G.onspectatestate(v4 and v5 and not u745 and not v1, u745, v1)
    end
end

local v21 = _G

function v21.togglespectate() -- Line: 1984; upvalues: u745 (ref), u771 (ref), u770 (ref)
    if u745 then
        u771()
        return
    end

    u770()
end

function _G.cyclespectate(a1)
    -- Line: 1947
    -- upvalues: u745 (ref), buildTargets (val), u771 (ref), u746 (ref), u769 (ref)
    local v1

    if not u745 then
        return
    end

    local v2 = buildTargets()

    if #v2 == 0 then
        u771(true)
        return
    end

    local v3 = u746

    if v3 then
        v1 = u746

        for i, v in ipairs(v2) do
            if v.key == v1 then
                v3 = i
                v1 = v3 and (v3 - 1 + a1) % #v2 + 1 or 1

                u769(v2, v1)

                return
            end
        end

        v3 = nil
    end

    v1 = v3 and (v3 - 1 + a1) % #v2 + 1 or 1
    u769(v2, v1)
end

u753()

;(LocalPlayer:GetAttributeChangedSignal("elim_out")):Connect(function() -- Line: 1995; upvalues: u753 (ref)
    check()
    u753()
end)

;(workspace:GetAttributeChangedSignal("elim_canspawn")):Connect(function() -- Line: 1999; upvalues: u753 (ref)
    check()
    u753()
end)

local v22 = u753
;(workspace:GetAttributeChangedSignal("gamemode")):Connect(v22)
game.Players.PlayerAdded:Connect(u753)
game.Players.PlayerRemoving:Connect(u753)

v22 = u753
;(ReplicatedStorage.Intermission:GetPropertyChangedSignal("Value")):Connect(v22)

v22 = u753
;(ReplicatedStorage.PreMatchTimer:GetPropertyChangedSignal("Value")):Connect(v22)

;(LocalPlayer:GetPropertyChangedSignal("Team")):Connect(function()
    -- Line: 2009
    -- upvalues: LocalPlayer (val), Team (ref), u753 (ref)
    if LocalPlayer.Team then
        Team = LocalPlayer.Team
    end

    u753()
end)

local v23 = workspace:FindFirstChild("Vehicles")

if v23 then
    v23.ChildAdded:Connect(u753)
    v23.ChildRemoved:Connect(u753)
end

u65 = u771
local u865 = u753

task.spawn(function() -- Line: 2024; upvalues: u753 (ref)
    while task.wait(1) do
        u753()
    end
end)

local u869 = {}
u869.queued = {color = Color3.fromRGB(255, 213, 128)}
u869.live = {color = Color3.fromRGB(150, 205, 255)}

function v19(a1, a2) -- Line: 2037
    return (pcall(function() -- Line: 2038; upvalues: a1 (val), a2 (val)
        a1.Text = a2
        a1:SetAttribute("OriginalText", a2)
    end))
end

local function set(a1, a2) -- Line: 2044; upvalues: u869 (val), Notification (val), Notifications (val)
    local v1 = u869[a1]

    if v1.notif and v1.last ~= a2 then
        local notif = v1.notif

        if not pcall(function() -- Line: 2038; upvalues: notif (val), a2 (val)
            notif.Text = a2
            notif:SetAttribute("OriginalText", a2)
        end) then
            v1.notif = nil
            v1.last = nil
        else
            v1.last = a2
        end
    end

    if not v1.notif then
        v1.notif = Notification.NewPersistent(
            Notifications,
            a2,
            false,
            {TextColor3 = v1.color}
        )
        v1.last = a2
    end
end

local function v24(a1) -- Line: 2061; upvalues: u869 (val), Notification (val)
    local v1 = u869[a1]

    if not v1.notif then
        return
    end

    local notif = v1.notif
    v1.notif = nil
    v1.last = nil

    Notification.Dismiss(notif)
end

local function v25() -- Line: 2074
    local v1 = tonumber((workspace:GetAttribute("spawn_wave_next")))

    if not v1 then
        return nil
    end

    return (math.max(0, (math.ceil(v1 - (workspace:GetServerTimeNow())))))
end

local function v26() -- Line: 2084; upvalues: LocalPlayer (val)
    local Vehicles = workspace:FindFirstChild("Vehicles")
    local v1 = false

    if Vehicles ~= nil then
        v1 = Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name))) ~= nil
    end

    return v1
end

task.spawn(function() -- Line: 2090; upvalues: u869 (val), Notification (val), LocalPlayer (val), u67 (ref), set (val)
    local Vehicles, live, live_2, live_3, notif, notif_2, notif_3, notif_4, notif_5, notif_6, queued, queued_2,
        queued_3, v1, v2

    while true do
        task.wait(0.25)

        v2 = tonumber((workspace:GetAttribute("spawn_wave_next")))
        v1 = if v2 then math.max(0, (math.ceil(v2 - (workspace:GetServerTimeNow())))) else nil
        v2 = workspace:GetAttribute("spawn_wave_enabled") == true

        if v2 then
            if not (workspace:GetAttribute("spawn_wave_enabled") == true) then
                v2 = false
            elseif LocalPlayer:GetAttribute("spawn_wave_queued") ~= true then
                v2 = u67
            else
                u67 = false
                v2 = true
            end

            if not v2 then
                Vehicles = workspace:FindFirstChild("Vehicles")
                v2 = false

                if Vehicles ~= nil then
                    v2 = Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name))) ~= nil
                end

                if not v2 then
                    queued_3 = u869.queued

                    if queued_3.notif then
                        notif_5 = queued_3.notif
                        queued_3.notif = nil
                        queued_3.last = nil

                        Notification.Dismiss(notif_5)
                    end

                    live_3 = u869.live

                    if live_3.notif then
                        notif_6 = live_3.notif
                        live_3.notif = nil
                        live_3.last = nil

                        Notification.Dismiss(notif_6)
                    end
                else
                    queued_2 = u869.queued

                    if queued_2.notif then
                        notif_4 = queued_2.notif
                        queued_2.notif = nil
                        queued_2.last = nil

                        Notification.Dismiss(notif_4)
                    end

                    set("live", if workspace:GetAttribute("spawn_wave_hold") ~= true then v1 and ("Next spawn wave in %*s"):format(v1) or "Next spawn wave pending" else "Spawns are on hold until the referee releases the wave")
                end
            else
                live_2 = u869.live

                if live_2.notif then
                    notif_3 = live_2.notif
                    live_2.notif = nil
                    live_2.last = nil

                    Notification.Dismiss(notif_3)
                end

                set("queued", if workspace:GetAttribute("spawn_wave_hold") ~= true then v1 and ("In the spawn queue, deploying in %*s"):format(v1) or "In the spawn queue, waiting for the next wave" else "In the spawn queue, held until the referee releases the wave")
            end
        else
            queued = u869.queued

            if queued.notif then
                notif = queued.notif
                queued.notif = nil
                queued.last = nil

                Notification.Dismiss(notif)
            end

            live = u869.live

            if live.notif then
                notif_2 = live.notif
                live.notif = nil
                live.last = nil

                Notification.Dismiss(notif_2)
            end
        end
    end
end)

function u64() -- Line: 2118; upvalues: u67 (ref), u865 (ref), LocalPlayer (val)
    u67 = true
    check()

    if u865 then
        u865()
    end

    task.delay(
        5,
        function() -- Line: 2127; upvalues: u67 (upval), LocalPlayer (upval), u865 (upval)
            if u67 and LocalPlayer:GetAttribute("spawn_wave_queued") ~= true then
                u67 = false
                check()

                if u865 then
                    u865()
                end
            end
        end
    )
end

_G.spawnwaveenqueue = u64

;(LocalPlayer:GetAttributeChangedSignal("spawn_wave_queued")):Connect(function()
    -- Line: 2142
    -- upvalues: LocalPlayer (val), u65 (ref), u865 (ref)
    if LocalPlayer:GetAttribute("spawn_wave_queued") ~= true
        and _G.spectating
        and LocalPlayer.PlayerGui.SpawnGui.Enabled
        and u65 then
        u65(true)
    end

    check()

    if u865 then
        u865()
    end
end)

;(workspace:GetAttributeChangedSignal("spawn_wave_enabled")):Connect(function() -- Line: 2157; upvalues: u865 (ref)
    check()

    if u865 then
        u865()
    end
end)