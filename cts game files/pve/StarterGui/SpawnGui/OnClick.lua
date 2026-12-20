-- Script path: game:GetService("StarterGui").SpawnGui.OnClick
-- Decompile time: 293.27 ms

local u563 = false
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local v1 = game:GetService("SoundService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = game.Players.LocalPlayer
shared.RTB = false
shared.mouseEn = false
shared.kbEn = false
shared.zoomed = Instance.new("BoolValue")
local v2 = LocalPlayer:WaitForChild("PlayerGui")
local Notification = require(game.ReplicatedStorage:WaitForChild("Notification"))
local Notifications = (v2:WaitForChild("Notifications")):WaitForChild("Notifications")
local u64 = false
local u71 = require(ReplicatedStorage:WaitForChild("CC"))
local v3 = ReplicatedStorage:WaitForChild("VoteSignal")
local defaultkeybinds = require(game.ReplicatedStorage:WaitForChild("defaultkeybinds"))

if UserInputService.MouseEnabled or GuiService:IsTenFootInterface() then
    shared.mouseEn = true
end

if (game:GetService("VRService")):GetUserCFrameEnabled(Enum.UserCFrame.Head) then
    print("bye")
    LocalPlayer:Kick("VR is not supported in this game. (S-110)")
end

if UserInputService.KeyboardEnabled then
    shared.kbEn = true
end

local v4 = shared
local v5 = false

if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
    v5 = not GuiService:IsTenFootInterface() and not shared.kbEn and not shared.mouseEn
end

v4.isMobile = v5
;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
    -- Line: 40
    -- upvalues: UserInputService (val), GuiService (val)
    local _shared = shared
    local v1 = false

    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
        v1 = not GuiService:IsTenFootInterface() and not shared.kbEn and not shared.mouseEn
    end

    _shared.isMobile = v1
end)

local function comma_value(a1) -- Line: 51
    local v1, v2
    local v3 = a1

    repeat
        v1, v2 = string.gsub(v3, "^(-?%d+)(%d%d%d)", "%1,%2")
        v3 = v1
    until v2 == 0

    return v3
end

local u147 = {"slot1", "slot2", "slot3", "slot4", "slot5"}
v5 = script.Parent:WaitForChild("slot5")
local change = v5:WaitForChild("change")
local loadouts = v5:WaitForChild("loadouts")
local u171 = loadouts:WaitForChild("options")
local v6 = u171:WaitForChild("create")
local template = u171:WaitForChild("template")
local loadouttooltip = script.Parent:WaitForChild("loadouttooltip", 15)
local lbl = loadouttooltip

if lbl then
    lbl = loadouttooltip:WaitForChild("lbl", 5)
end

local loadoutopts = script.Parent:WaitForChild("loadoutopts")
local list = loadoutopts:WaitForChild("list")
local template_2 = list:WaitForChild("template")
local loadoutfocus = script.Parent:WaitForChild("loadoutfocus")
local u213 = {Rocket = "rbxassetid://108669069345174", Missile = "rbxassetid://78611387672975"}
local u216 = {
    Missile = true,
    Rocket = true,
    Gun = true,
    Bomb = true,
    Pylon = true,
}
local u217 = {Missile = true, Rocket = true, Gun = true, Bomb = true}
local HeliLoadout = ReplicatedStorage:WaitForChild("HeliLoadout", 15)
local u229 = nil
local u230 = nil
local u231 = {}
local u232 = {}
local u233 = {}
local u234 = nil
local u235 = nil
local u236 = nil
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
    -- Line: 111
    -- upvalues: loadouttooltip (val), lbl (val), loadoutopts (val), Position (val), loadouts (val)
    if loadouttooltip and lbl then
        a1.Selectable = true

        local function showTip()
            -- Line: 117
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

        local function hideTip() -- Line: 129; upvalues: loadouttooltip (upval)
            loadouttooltip.Visible = false
        end

        table.insert(a3, (a1.MouseEnter:Connect(showTip)))
        table.insert(a3, (a1.MouseLeave:Connect(hideTip)))
        table.insert(a3, (a1.SelectionGained:Connect(showTip)))
        table.insert(a3, (a1.SelectionLost:Connect(hideTip)))
    end
end

local function lo_gethardpoints(a1) -- Line: 139; upvalues: u216 (val)
    local v1 = {}

    for k, v in pairs(a1:GetDescendants()) do
        if v:IsA("Attachment")
            and u216[v.Name]
            and v.Parent
            and v.Parent:IsA("BasePart") then
            table.insert(v1, v)
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 147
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

local function lo_getpylonhardpoints(a1) -- Line: 164; upvalues: u217 (val)
    local v1 = {}

    for k, v in pairs(a1:GetDescendants()) do
        if v:IsA("Attachment")
            and u217[v.Name]
            and v.Parent
            and v.Parent:IsA("BasePart") then
            table.insert(v1, v)
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 171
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

local function lo_mountpart(a1, a2) -- Line: 188
    local PrimaryPart = a1:IsA("Model") and a1.PrimaryPart

    if PrimaryPart and PrimaryPart.Name == a2 and PrimaryPart:FindFirstChildWhichIsA("Attachment") then
        return PrimaryPart
    end

    return nil
end

local function lo_allowedset(a1) -- Line: 196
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

local function lo_eligible(a1) -- Line: 218; upvalues: ReplicatedStorage (val), lo_allowedset (val)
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
        function(a1, a2) -- Line: 244
            return a1.Name < a2.Name
        end
    )

    return v3
end

local function lo_finditem(a1) -- Line: 248; upvalues: ReplicatedStorage (val)
    if typeof(a1) == "string" and a1 ~= "" then
        local Loadouts = ReplicatedStorage:FindFirstChild("Loadouts")
        return Loadouts and Loadouts:FindFirstChild(a1) or nil
    end

    return nil
end

local function lo_icon(a1, a2) -- Line: 254; upvalues: ReplicatedStorage (val), u213 (val)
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

    return v1 and v1:GetAttribute("Icon") or u213[a2] or ""
end

local u273 = {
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

local function lo_seeker(a1) -- Line: 273; upvalues: ReplicatedStorage (val)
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

local function lo_settype(a1, a2) -- Line: 304; upvalues: lo_seeker (val), u273 (val)
    local type = a1:FindFirstChild("type", true)

    if not type then
        return
    end

    if not type:IsA("TextLabel") and not type:IsA("TextButton") and not type:IsA("TextBox") then
        return
    end

    local Attribute = a2 and a2:GetAttribute("MunitionType")
    local v1 = not (typeof(Attribute) ~= "string") and Attribute or ""
    local v2 = lo_seeker(a2)

    if v2 then
        local v3 = ("<font color=\"%*\">%*</font>"):format(u273[v2] or "rgb(220, 220, 220)", v2)
        v1 = not (v1 == "") and v1 .. " | " .. v3 or v3
    end

    type.RichText = true
    type.Text = v1
end

local function lo_activeset() -- Line: 318; upvalues: u230 (ref)
    return u230 and u230.sets and u230.sets[tonumber(u230.active) or 1] or nil
end

local function lo_clear(a1) -- Line: 322
    for k, v in pairs(a1:GetChildren()) do
        if v:GetAttribute("lo_clone") then
            v:Destroy()
        end
    end
end

local function lo_disconnect(a1) -- Line: 328
    for k, v in pairs(a1) do
        v:Disconnect()

        a1[k] = nil
    end
end

local u281 = nil

local function lo_op(a1, a2, a3, a4) -- Line: 337; upvalues: HeliLoadout (val), u229 (ref), u230 (ref), u281 (ref)
    if HeliLoadout and u229 then
        local u6 = u229
        task.spawn(function()
            -- Line: 340
            -- upvalues: HeliLoadout (upval), a1 (val), u6 (val), a2 (val), a3 (val), a4 (val), u229 (upval)
            -- upvalues: u230 (upval), u281 (upval)
            local success, err = pcall(function()
                -- Line: 341
                -- upvalues: HeliLoadout (upval), a1 (upval), u6 (upval), a2 (upval), a3 (upval), a4 (upval)
                return HeliLoadout:InvokeServer(a1, u6, a2, a3, a4)
            end)

            if success and err and u229 == u6 then
                u230 = err
                u281()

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

local function lo_displayorder(a1) -- Line: 372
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
    -- Line: 383
    -- upvalues: change (val), lo_clear (val), u230 (ref), ReplicatedStorage (val), u213 (val), lo_settype (val)
    -- upvalues: lo_tip (val), u232 (val), lo_displayorder (val), u231 (ref), lo_getpylonhardpoints (val)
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

    local v6 = u230 and u230.sets and u230.sets[tonumber(u230.active) or 1] or nil

    local function addIcon(a1, a2, a3, a4)
        -- Line: 390
        -- upvalues: template (val), ReplicatedStorage (upval), u213 (upval), lo_settype (upval), list (val)
        -- upvalues: lo_tip (upval), u232 (upval)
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

                    v1 = v4 and v4:GetAttribute("Icon") or u213[a3] or ""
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

        lo_tip(v3, a4, u232)
    end

    for i, v in ipairs((lo_displayorder(u231))) do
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
    -- Line: 427
    -- upvalues: u234 (ref), loadoutfocus (val), loadoutopts (val), u233 (val), lo_clear (val), list (val)
    -- upvalues: loadouttooltip (val), u235 (ref), u236 (ref), ReplicatedStorage (val), template_2 (val), u213 (val)
    -- upvalues: lo_settype (val), lo_tip (val), HeliLoadout (val), u229 (ref), u230 (ref), u281 (ref)
    -- upvalues: lo_eligible (val), lo_allowedset (val), Notification (val), Notifications (val)
    local v1
    local key = a4

    if not key then
        key = a2.key
    end

    local v2 = a1 .. "|" .. key

    if u234 == v2 then
        loadoutfocus.Visible = false
        loadoutopts.Visible = false
        v1 = u233

        for k5, n in pairs(v1) do
            n:Disconnect()

            v1[k5] = nil
        end

        lo_clear(list)

        if loadouttooltip then
            loadouttooltip.Visible = false
        end

        if u235 and u236 then
            u235.BackgroundColor3 = u236
        end

        u234 = nil
        u235 = nil
        u236 = nil

        return
    end

    loadoutfocus.Visible = false
    loadoutopts.Visible = false
    v1 = u233

    for k, v in pairs(v1) do
        v:Disconnect()

        v1[k] = nil
    end

    lo_clear(list)

    if loadouttooltip then
        loadouttooltip.Visible = false
    end

    if u235 and u236 then
        u235.BackgroundColor3 = u236
    end

    u234 = nil
    u235 = nil
    u236 = nil
    u234 = v2

    if a3 then
        u235 = a3
        u236 = a3.BackgroundColor3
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
        -- Line: 458
        -- upvalues: template_2 (upval), a2 (val), ReplicatedStorage (upval), u213 (upval), lo_settype (upval)
        -- upvalues: list (upval), lo_tip (upval), u233 (upval), a1 (val), key (val), HeliLoadout (upval), u229 (upval)
        -- upvalues: u230 (upval), u281 (upval), loadoutfocus (upval), loadoutopts (upval), lo_clear (upval)
        -- upvalues: loadouttooltip (upval), u235 (upval), u236 (upval), u234 (upval)
        local v1 = template_2:Clone()
        v1:SetAttribute("lo_clone", true)

        v1.Name = a1_2 and a1_2.Name or "empty"
        local icon = v1:FindFirstChild("icon")

        if icon then
            local v2

            if not a1_2 then
                v2 = "rbxassetid://3944676352"
            else
                local Name_2 = a1_2.Name
                local type = a2.type

                if Name_2 then
                    local v3

                    if typeof(Name_2) ~= "string" then
                        v3 = nil
                    elseif Name_2 ~= "" then
                        local Loadouts = ReplicatedStorage:FindFirstChild("Loadouts")
                        v3 = Loadouts and Loadouts:FindFirstChild(Name_2) or nil
                    else
                        v3 = nil
                    end

                    v2 = v3 and v3:GetAttribute("Icon") or u213[type] or ""
                else
                    v2 = ""
                end

                if not v2 then
                    v2 = "rbxassetid://3944676352"
                end
            end

            icon.Image = v2
        end

        lo_settype(v1, a1_2)

        v1.Visible = true
        v1.Parent = list

        lo_tip(v1, a1_2 and a1_2.Name or "Empty", u233)

        table.insert(
            u233,
            (v1.MouseButton1Click:Connect(function()
                -- Line: 470
                -- upvalues: a1 (upval), key (upval), a1_2 (val), HeliLoadout (upval), u229 (upval), u230 (upval)
                -- upvalues: u281 (upval), loadoutfocus (upval), loadoutopts (upval), u233 (upval), lo_clear (upval)
                -- upvalues: list (upval), loadouttooltip (upval), u235 (upval), u236 (upval), u234 (upval)
                local Name
                local u0 = a1
                local u1 = key

                if not a1_2 then
                    Name = false
                else
                    Name = a1_2.Name

                    if not Name then
                        Name = false
                    end
                end

                if HeliLoadout and u229 then
                    local u8 = u229
                    local spawn = task.spawn
                    local u10 = "assign"

                    spawn(function()
                        -- Line: 340
                        -- upvalues: HeliLoadout (upval), u10 (val), u8 (val), u0 (val), u1 (val), Name (val)
                        -- upvalues: u229 (upval), u230 (upval), u281 (upval)
                        local success, err = pcall(function()
                            -- Line: 341
                            -- upvalues: HeliLoadout (upval), u10 (upval), u8 (upval), u0 (upval), u1 (upval)
                            -- upvalues: Name (upval)
                            return HeliLoadout:InvokeServer(u10, u8, u0, u1, Name)
                        end)

                        if success and err and u229 == u8 then
                            u230 = err
                            u281()

                            return
                        end

                        if not success then
                            local v1 = u10
                            warn((("[heliloadout] %* errored: %*"):format(v1, err)))

                            return
                        end

                        if not err then
                            local v2 = u8
                            warn((("[heliloadout] server rejected %* for %*"):format(u10, v2)))
                        end
                    end)
                end

                loadoutfocus.Visible = false
                loadoutopts.Visible = false
                local v1 = u233

                for k, v in pairs(v1) do
                    v:Disconnect()

                    v1[k] = nil
                end

                lo_clear(list)

                if loadouttooltip then
                    loadouttooltip.Visible = false
                end

                if u235 and u236 then
                    u235.BackgroundColor3 = u236
                end

                u234 = nil
                u235 = nil
                u236 = nil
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
            PrimaryPart_6, PrimaryPart_7, PrimaryPart_8, icon, type, v3, v4, v5, v6, v7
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
                        type = a2.type

                        if Name_2 then
                            if typeof(Name_2) ~= "string" then
                                v7 = nil
                            elseif Name_2 ~= "" then
                                Loadouts_2 = ReplicatedStorage:FindFirstChild("Loadouts")
                                v7 = Loadouts_2 and Loadouts_2:FindFirstChild(Name_2) or nil
                            else
                                v7 = nil
                            end

                            v6 = v7 and v7:GetAttribute("Icon") or u213[type] or ""
                        else
                            v6 = ""
                        end

                        icon.Image = v6
                        icon.ImageTransparency = 0.6
                    end

                    lo_settype(v5, k4)

                    v5.Visible = true
                    v5.Parent = list

                    lo_tip(v5, k4.Name, u233)

                    table.insert(
                        u233,
                        (v5.MouseButton1Click:Connect(function()
                            -- Line: 512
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

function u281()
    -- Line: 521
    -- upvalues: loadoutfocus (val), loadoutopts (val), u233 (val), lo_clear (val), list (val), loadouttooltip (val)
    -- upvalues: u235 (ref), u236 (ref), u234 (ref), u232 (val), lo_refreshchange (val), u171 (val), u230 (ref)
    -- upvalues: template (val), lo_displayorder (val), u231 (ref), ReplicatedStorage (val), u213 (val)
    -- upvalues: lo_settype (val), lo_tip (val), lo_openpicker (val), lo_getpylonhardpoints (val), HeliLoadout (val)
    -- upvalues: u229 (ref), u281 (ref)
    local Loadouts, Loadouts_2, Loadouts_3, UIStroke, icon, icon_2, id, list_2, remove, template_2, type, type_2, v1,
        v2, v3, v4, v5, v6, v7, v8, v9, v10
    loadoutfocus.Visible = false
    loadoutopts.Visible = false
    local v11 = u233

    for k, v in pairs(v11) do
        v:Disconnect()

        v11[k] = nil
    end

    lo_clear(list)

    if loadouttooltip then
        loadouttooltip.Visible = false
    end

    if u235 and u236 then
        u235.BackgroundColor3 = u236
    end

    u234 = nil
    u235 = nil
    u236 = nil
    v11 = u232

    for k2, i in pairs(v11) do
        i:Disconnect()

        v11[k2] = nil
    end

    lo_refreshchange()
    lo_clear(u171)

    if not u230 then
        return
    end

    local _ipairs = ipairs
    local sets = u230.sets or {}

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
            UIStroke.Enabled = i2 == (tonumber(u230.active) or 1)
        end

        list_2 = v10:FindFirstChild("list")
        template_2 = list_2 and list_2:FindFirstChild("template")

        if template_2 then
            for i3, k3 in ipairs((lo_displayorder(u231))) do
                local u129 = template_2:Clone()
                u129:SetAttribute("lo_clone", true)

                u129.Name = k3.key
                v1 = j[k3.key]
                icon = u129:FindFirstChild("icon")

                if icon then
                    if not v1 then
                        v3 = "rbxassetid://4335485422"
                    else
                        type = k3.type

                        if v1 then
                            if typeof(v1) ~= "string" then
                                v5 = nil
                            elseif v1 ~= "" then
                                Loadouts = ReplicatedStorage:FindFirstChild("Loadouts")
                                v5 = Loadouts and Loadouts:FindFirstChild(v1) or nil
                            else
                                v5 = nil
                            end

                            v3 = v5 and v5:GetAttribute("Icon") or u213[type] or ""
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

                lo_tip(u129, v1 or "Empty", u232)

                table.insert(
                    u232,
                    (u129.MouseButton1Click:Connect(function()
                        -- Line: 561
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
                                    type_2 = n.type

                                    if v6 then
                                        if typeof(v6) ~= "string" then
                                            v9 = nil
                                        elseif v6 ~= "" then
                                            Loadouts_3 = ReplicatedStorage:FindFirstChild("Loadouts")
                                            v9 = Loadouts_3 and Loadouts_3:FindFirstChild(v6) or nil
                                        else
                                            v9 = nil
                                        end

                                        v8 = v9 and v9:GetAttribute("Icon") or u213[type_2] or ""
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

                            lo_tip(u390, v6 or "Empty (" .. n.key .. ")", u232)

                            table.insert(
                                u232,
                                (u390.MouseButton1Click:Connect(function()
                                    -- Line: 583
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
                u232,
                (remove.MouseButton1Click:Connect(function()
                    -- Line: 594
                    -- upvalues: i2 (val), HeliLoadout (upval), u229 (upval), u230 (upval), u281 (upval)
                    local u0 = i2

                    if HeliLoadout then
                        if not u229 then
                            return
                        end

                        local u3 = u229
                        local spawn = task.spawn
                        local u5 = "remove"
                        local u6 = nil
                        local u7 = nil

                        spawn(function()
                            -- Line: 340
                            -- upvalues: HeliLoadout (upval), u5 (val), u3 (val), u0 (val), u6 (val), u7 (val)
                            -- upvalues: u229 (upval), u230 (upval), u281 (upval)
                            local success, err = pcall(function()
                                -- Line: 341
                                -- upvalues: HeliLoadout (upval), u5 (upval), u3 (upval), u0 (upval), u6 (upval)
                                -- upvalues: u7 (upval)
                                return HeliLoadout:InvokeServer(u5, u3, u0, u6, u7)
                            end)

                            if success and err and u229 == u3 then
                                u230 = err
                                u281()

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
        v10.Parent = u171

        table.insert(
            u232,
            (v10.MouseButton1Click:Connect(function()
                -- Line: 602
                -- upvalues: i2 (val), HeliLoadout (upval), u229 (upval), u230 (upval), u281 (upval)
                local u0 = i2

                if HeliLoadout then
                    if not u229 then
                        return
                    end

                    local u3 = u229
                    local spawn = task.spawn
                    local u5 = "select"
                    local u6 = nil
                    local u7 = nil

                    spawn(function()
                        -- Line: 340
                        -- upvalues: HeliLoadout (upval), u5 (val), u3 (val), u0 (val), u6 (val), u7 (val), u229 (upval)
                        -- upvalues: u230 (upval), u281 (upval)
                        local success, err = pcall(function()
                            -- Line: 341
                            -- upvalues: HeliLoadout (upval), u5 (upval), u3 (upval), u0 (upval), u6 (upval), u7 (upval)
                            return HeliLoadout:InvokeServer(u5, u3, u0, u6, u7)
                        end)

                        if success and err and u229 == u3 then
                            u230 = err
                            u281()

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
end

local u334 = {}

local function lo_setvehicle(a1, a2, a3)
    -- Line: 609
    -- upvalues: ReplicatedStorage (val), lo_gethardpoints (val), u334 (val), u216 (val), change (val), loadouts (val)
    -- upvalues: loadoutfocus (val), loadoutopts (val), u233 (val), lo_clear (val), list (val), loadouttooltip (val)
    -- upvalues: u235 (ref), u236 (ref), u234 (ref), u229 (ref), u230 (ref), u231 (ref), HeliLoadout (val), u281 (ref)
    local v1
    local Hulls = a2
        and (a3
            or a1
                and ReplicatedStorage:FindFirstChild("Hulls")
                    and ReplicatedStorage.Hulls:FindFirstChild(a1))
    local v2 = Hulls and lo_gethardpoints(Hulls) or {}

    if #v2 == 0 then
        if Hulls and a1 and not u334[a1] then
            u334[a1] = true

            for k2, i in pairs(Hulls:GetDescendants()) do
                if i:IsA("Attachment") and u216[i.Name] then
                    warn((("[heliloadout] hull '%*': attachment '%*' is under %* '%*' -- hardpoints must be direct children of a BasePart, UI stays hidden"):format(a1, i.Name, i.Parent and i.Parent.ClassName or "?", i.Parent and i.Parent.Name or "?")))
                end
            end
        end

        change.Visible = false
        loadouts.Visible = false
        loadoutfocus.Visible = false
        loadoutopts.Visible = false
        v1 = u233

        for k3, j in pairs(v1) do
            j:Disconnect()

            v1[k3] = nil
        end

        lo_clear(list)

        if loadouttooltip then
            loadouttooltip.Visible = false
        end

        if u235 and u236 then
            u235.BackgroundColor3 = u236
        end

        u234 = nil
        u235 = nil
        u236 = nil
        u229 = nil
        u230 = nil
        u231 = {}

        return
    end

    u334[a1] = nil
    change.Visible = true
    u231 = v2

    if a1 ~= u229 then
        u229 = a1
        u230 = nil
        loadoutfocus.Visible = false
        loadoutopts.Visible = false
        v1 = u233

        for k, v in pairs(v1) do
            v:Disconnect()

            v1[k] = nil
        end

        lo_clear(list)

        if loadouttooltip then
            loadouttooltip.Visible = false
        end

        if u235 and u236 then
            u235.BackgroundColor3 = u236
        end

        u234 = nil
        u235 = nil
        u236 = nil

        if HeliLoadout then
            if not u229 then
                return
            end

            local u189 = u229
            local spawn = task.spawn
            local u191 = "get"
            local u192 = nil
            local u193 = nil
            local u194 = nil

            spawn(function()
                -- Line: 340
                -- upvalues: HeliLoadout (upval), u191 (val), u189 (val), u192 (val), u193 (val), u194 (val)
                -- upvalues: u229 (upval), u230 (upval), u281 (upval)
                local success, err = pcall(function()
                    -- Line: 341
                    -- upvalues: HeliLoadout (upval), u191 (upval), u189 (upval), u192 (upval), u193 (upval)
                    -- upvalues: u194 (upval)
                    return HeliLoadout:InvokeServer(u191, u189, u192, u193, u194)
                end)

                if success and err and u229 == u189 then
                    u230 = err
                    u281()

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
    -- Line: 639
    -- upvalues: u229 (ref), loadouts (val), HeliLoadout (val), u230 (ref), u281 (ref), loadoutfocus (val)
    -- upvalues: loadoutopts (val), u233 (val), lo_clear (val), list (val), loadouttooltip (val), u235 (ref), u236 (ref)
    -- upvalues: u234 (ref)
    if not u229 then
        return
    end

    loadouts.Visible = not loadouts.Visible

    if loadouts.Visible then
        if not HeliLoadout or not u229 then
            return
        end

        local u9 = u229
        local spawn = task.spawn
        local u11 = "get"
        local u12 = nil
        local u13 = nil
        local u14 = nil

        spawn(function()
            -- Line: 340
            -- upvalues: HeliLoadout (upval), u11 (val), u9 (val), u12 (val), u13 (val), u14 (val), u229 (upval)
            -- upvalues: u230 (upval), u281 (upval)
            local success, err = pcall(function()
                -- Line: 341
                -- upvalues: HeliLoadout (upval), u11 (upval), u9 (upval), u12 (upval), u13 (upval), u14 (upval)
                return HeliLoadout:InvokeServer(u11, u9, u12, u13, u14)
            end)

            if success and err and u229 == u9 then
                u230 = err
                u281()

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
    local v1 = u233

    for k, v in pairs(v1) do
        v:Disconnect()

        v1[k] = nil
    end

    lo_clear(list)

    if loadouttooltip then
        loadouttooltip.Visible = false
    end

    if u235 and u236 then
        u235.BackgroundColor3 = u236
    end

    u234 = nil
    u235 = nil
    u236 = nil
end)

v6.MouseButton1Click:Connect(function() -- Line: 649; upvalues: HeliLoadout (val), u229 (ref), u230 (ref), u281 (ref)
    if HeliLoadout then
        if not u229 then
            return
        end

        local u2 = u229
        local spawn = task.spawn
        local u4 = "create"
        local u5 = nil
        local u6 = nil
        local u7 = nil

        spawn(function()
            -- Line: 340
            -- upvalues: HeliLoadout (upval), u4 (val), u2 (val), u5 (val), u6 (val), u7 (val), u229 (upval)
            -- upvalues: u230 (upval), u281 (upval)
            local success, err = pcall(function()
                -- Line: 341
                -- upvalues: HeliLoadout (upval), u4 (upval), u2 (upval), u5 (upval), u6 (upval), u7 (upval)
                return HeliLoadout:InvokeServer(u4, u2, u5, u6, u7)
            end)

            if success and err and u229 == u2 then
                u230 = err
                u281()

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
        -- Line: 356
        -- upvalues: loadoutfocus (val), loadoutopts (val), u233 (val), lo_clear (val), list (val), loadouttooltip (val)
        -- upvalues: u235 (ref), u236 (ref), u234 (ref)
        loadoutfocus.Visible = false
        loadoutopts.Visible = false
        local v1 = u233

        for k, v in pairs(v1) do
            v:Disconnect()

            v1[k] = nil
        end

        lo_clear(list)

        if loadouttooltip then
            loadouttooltip.Visible = false
        end

        if u235 and u236 then
            u235.BackgroundColor3 = u236
        end

        u234 = nil
        u235 = nil
        u236 = nil
    end)
end

ReplicatedStorage.SlotVP:FireServer("init")

local u364 = {}

for i = 1, 5 do
    u364[i] = {}
end

local SliderModule = require(ReplicatedStorage:WaitForChild("SliderModule"))
local ColorC = ReplicatedStorage:WaitForChild("ColorC")
local v7 = ReplicatedStorage:WaitForChild("requesthelis"):InvokeServer()
local u396 = {hulls = {}, turrets = {}, guns = {"7.7mm Bren", "No gun"}, air = {}}

for k, v in pairs(v7) do
    table.insert(u396.hulls, v)
    table.insert(u396.turrets, v)
    table.insert(u396.guns, v)
    table.insert(u396.air, v)
end

function v7(a1) -- Line: 684
    local Attribute = a1:GetAttribute("Color")

    if typeof(Attribute) == "boolean" then
        return Attribute
    end

    return a1:IsA("MeshPart") and a1.BrickColor.Name == "Sand green"
end

local function setColor(a1, a2, a3, a4, a5) -- Line: 694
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

local function calcAmmo(a1, a2) -- Line: 703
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

local function setupSlotColors(a1, a2, a3) -- Line: 717; upvalues: u364 (val), ColorC (val)
    local v1

    for k, v in pairs(u364[a2]) do
        v:Disconnect()

        v1 = u364[a2]
        v1[k] = nil
    end

    a1.Colors.Orig.UIStroke.Enabled = false

    if not a3 or not a3.selectedcolor then
        a1.Colors.Orig.UIStroke.Enabled = true
    else
        for k2, i in pairs(a1.Colors:GetChildren()) do
            if i:IsA("TextButton") then
                i.UIStroke.Enabled = i.Name == a3.selectedcolor
            end
        end
    end

    if shared.isMobile then
        a1.Colors.Size = UDim2.new(0, 0, 0.315, 0)
    end

    for k3, j in pairs(a1.Colors:GetChildren()) do
        if j:IsA("TextButton") then
            v1 = j.MouseButton1Click:Connect(function()
                -- Line: 741
                -- upvalues: ColorC (upval), a2 (val), j (val), a1 (val)
                local UIStroke, v1
                local v2 = ColorC:InvokeServer(a2, j.Name)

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
            end)
            table.insert(u364[a2], v1)
        end
    end
end

local function updateSliderUI(a1, a2, a3) -- Line: 757; upvalues: ReplicatedStorage (val), SliderModule (val)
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

local function setupVPCamera(a1, a2) -- Line: 774
    local Camera = a1:FindFirstChildOfClass("Camera") or Instance.new("Camera", a1)
    a1.CurrentCamera = Camera
    Camera.FieldOfView = 1
    Camera.CameraSubject = a2.PrimaryPart
    Camera.CFrame = (CFrame.new(a2.PrimaryPart.CFrame.p))
        * CFrame.Angles(0, 3.6651914291880923, 0)
        * CFrame.Angles(-0.5235987755982988, 0, 0)
        * CFrame.new(0, 3, 1200)
end

local function v8(a1) -- Line: 785
    if typeof(a1[1]) == "string" then
        return {a1}
    end

    return a1
end

local function applyDecors(a1, a2, a3, a4, a5, a6, a7) -- Line: 792; upvalues: ReplicatedStorage (val)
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
                            v5:SetPrimaryPartCFrame(v.folder[j[1]].PrimaryPart.CFrame * (CFrame.new((table.unpack(j[2])))))

                            v5.Parent = v.folder[j[1]]
                        else
                            v5:SetPrimaryPartCFrame(v.folder[v.nodeKey].CFrame * (CFrame.new((table.unpack(j[2])))))

                            v5.Parent = v.folder
                        end
                    end
                end
            end
        end
    end
end

local u427 = nil

local function watviewport(a1) -- Line: 828; upvalues: TweenService (val)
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

function check() -- Line: 840; upvalues: ReplicatedStorage (val), watviewport (val), LocalPlayer (val)
    if shared.spawnroomcam then
        for k4, k5 in pairs(script.Parent:GetChildren()) do
            if k5:IsA("TextButton") and k5.Name:find("slot") then
                k5.Visible = false
            end
        end

        return
    end

    if _G.spectating then
        for k3, j in pairs(script.Parent:GetChildren()) do
            if j:IsA("TextButton") and j.Name:find("slot") then
                j.Visible = false
            end
        end

        return
    end

    if not ReplicatedStorage.Intermission.Value and not ReplicatedStorage.PreMatchTimer.Value then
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
end

watviewport(0.5)

;((ReplicatedStorage:WaitForChild("Intermission")):GetPropertyChangedSignal("Value")):Connect(function() -- Line: 889
    check()
end)

check()

local u449 = {}
local u450 = nil
local u451 = false

ReplicatedStorage.SlotVP.OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
    -- Line: 900
    -- upvalues: u449 (val), u427 (ref), ReplicatedStorage (val), watviewport (val), LocalPlayer (val), u147 (val)
    -- upvalues: u396 (val), u450 (ref), u451 (ref), setColor (val), updateSliderUI (val), calcAmmo (val)
    -- upvalues: applyDecors (val), setupSlotColors (val), lo_setvehicle (val), setupVPCamera (val)
    local Attribute, Descendants, Descendants_2, Fixed, Model, Value, ViewportFrame, _next, _next_2, _warn, camo,
        gunstr_3, hullstr_6, hullstr_7, spectating, spectating_2, turretstr_3, v1, v2, v3, v4, v5, v6, v7, v8, v9,
        v10, v11, v12, v13, v14
    local dispatch = 0

    while true do
        if dispatch < 12 then
            if dispatch < 8 then
                if dispatch < 2 then
                    if not (dispatch < 1) then
                        return
                    end

                    dispatch = if a3 then 2 else 1
                elseif dispatch < 3 then
                    dispatch = if next(u449) then 8 else 3
                else
                    local dispatchExit = nil

                    for k9, i6 in pairs(script.Parent:GetChildren()) do
                        local dispatch2 = 4

                        while true do
                            if not (dispatch2 < 5) then
                                if not (dispatch2 < 6) then
                                    u449[i6.Name] = i6
                                    break
                                end

                                if not i6.Name:find("slot") then
                                    break
                                else
                                    dispatch2 = 6
                                end
                            elseif not i6:IsA("TextButton") then
                                break
                            else
                                dispatch2 = 5
                            end
                        end

                        if dispatchExit then
                            break
                        end
                    end

                    dispatch = 8
                end
            elseif not (dispatch < 10) then
                dispatch = if dispatch < 11 then
                    if ReplicatedStorage.Intermission.Value then 12 else 11
                else
                    if not ReplicatedStorage.PreMatchTimer.Value then 13 else 12
            elseif dispatch < 9 then
                dispatch = if a4 == u427 then 10 else 9
            else
                u427 = a4
                dispatch = 10
            end
        elseif dispatch < 16 then
            if dispatch < 14 then
                if dispatch < 13 then
                    watviewport(0.5)
                else
                    watviewport(0)
                end

                dispatch = 14
            elseif dispatch < 15 then
                Attribute = false
                dispatch = if workspace:GetAttribute("gamemode") ~= "boss" then 16 else 15
            else
                Attribute = LocalPlayer.Team:GetAttribute("boss")
                dispatch = 16
            end
        elseif not (dispatch < 95) then
            if not (dispatch < 96) then
                u450 = a3
                u451 = true

                return
            end

            check()

            dispatch = 96
        elseif dispatch < 94 then
            _next = next
            v13 = u147
            v14 = nil
            local dispatchExit2 = nil

            for k10, i7 in _next, v13, v14 do
                local dispatch3 = 17

                while true do
                    if dispatch3 < 60 then
                        if dispatch3 < 31 then
                            if dispatch3 < 24 then
                                if dispatch3 < 20 then
                                    if dispatch3 < 18 then
                                        v1 = a3[i7]
                                        dispatch3 = if not Attribute then 24 else 18
                                    else
                                        dispatch3 = if dispatch3 < 19 then
                                            if k10 == 1 then 20 else 19
                                        else
                                            if k10 ~= 5 then 21 else 20
                                    end
                                elseif dispatch3 < 22 then
                                    if dispatch3 < 21 then
                                        v2 = u449[("slot%*"):format(k10)]
                                        v2.Visible = false
                                        break
                                    else
                                        v2 = u449[("slot%*"):format(k10)]
                                        spectating = _G.spectating
                                        dispatch3 = if spectating then 23 else 22
                                    end
                                elseif dispatch3 < 23 then
                                    spectating = shared.spawnroomcam
                                    dispatch3 = 23
                                else
                                    v2.Visible = not spectating
                                    dispatch3 = 27
                                end
                            elseif dispatch3 < 27 then
                                if dispatch3 < 25 then
                                    v2 = u449[("slot%*"):format(k10)]
                                    spectating_2 = _G.spectating
                                    dispatch3 = if spectating_2 then 26 else 25
                                elseif dispatch3 < 26 then
                                    spectating_2 = shared.spawnroomcam
                                    dispatch3 = 26
                                else
                                    v2.Visible = not spectating_2
                                    dispatch3 = 27
                                end
                            elseif dispatch3 < 29 then
                                if dispatch3 < 28 then
                                    dispatch3 = if v1 then 30 else 28
                                elseif not script.Parent["slot" .. k10] then
                                    break
                                else
                                    dispatch3 = 29
                                end
                            elseif dispatch3 < 30 then
                                v2 = script.Parent["slot" .. k10]
                                v2.Visible = false
                                break
                            else
                                v2 = v1.colour[1]
                                v3 = v1.colour[2]
                                v4 = v1.colour[3]
                                camo = v1.camo
                                ViewportFrame = script.Parent[i7].ViewportFrame
                                v5 = table.find(u396.air, v1.hullstr)
                                v6 = false
                                dispatch3 = if a3 == u450 then 48 else 31
                            end
                        elseif dispatch3 < 53 then
                            if dispatch3 < 49 then
                                if dispatch3 < 47 then
                                    local dispatchExit3 = nil

                                    for k11, i8 in pairs(ViewportFrame:GetChildren()) do
                                        local dispatch4 = 32

                                        while true do
                                            if dispatch4 < 39 then
                                                if dispatch4 < 35 then
                                                    if dispatch4 < 33 then
                                                        if not i8:IsA("Model") then
                                                            break
                                                        else
                                                            dispatch4 = 33
                                                        end
                                                    elseif dispatch4 < 34 then
                                                        dispatch4 = if not i8:FindFirstChild("HullNode") then
                                                            35
                                                        else
                                                            34
                                                    else
                                                        Fixed = "Hulls"
                                                        dispatch4 = 41
                                                    end
                                                elseif dispatch4 < 37 then
                                                    dispatch4 = if dispatch4 < 36 then
                                                        if i8:FindFirstChild("Turret") then 37 else 36
                                                    else
                                                        if not i8:FindFirstChild("Mantlet") then 38 else 37
                                                elseif dispatch4 < 38 then
                                                    Fixed = "Turrets"
                                                    dispatch4 = 41
                                                else
                                                    dispatch4 = if i8:FindFirstChild("Recoil") then 40 else 39
                                                end
                                            elseif not (dispatch4 < 42) then
                                                if not (dispatch4 < 44) then
                                                    if dispatch4 < 45 then
                                                        i8.Parent = Fixed
                                                        break
                                                    end

                                                    i8:Destroy()

                                                    v6 = true
                                                    break
                                                end

                                                dispatch4 = if dispatch4 < 43 then
                                                    if not ReplicatedStorage:FindFirstChild(Fixed) then
                                                        45
                                                    else
                                                        43
                                                else
                                                    if (ReplicatedStorage:FindFirstChild(Fixed)):FindFirstChild(i8.Name) then
                                                        45
                                                    else
                                                        44
                                            elseif dispatch4 < 40 then
                                                Fixed = i8:FindFirstChild("Fixed")
                                                dispatch4 = if not Fixed then 41 else 40
                                            elseif dispatch4 < 41 then
                                                Fixed = "Guns"
                                                dispatch4 = 41
                                            else
                                                dispatch4 = if not Fixed then 45 else 42
                                            end
                                        end

                                        if dispatchExit3 then
                                            break
                                        end
                                    end

                                    dispatch3 = 47
                                elseif dispatch3 < 48 then
                                    u450 = a3
                                    dispatch3 = 48
                                else
                                    dispatch3 = if not v5 then 51 else 49
                                end
                            elseif dispatch3 < 51 then
                                if dispatch3 < 50 then
                                    dispatch3 = if ReplicatedStorage.Hulls:FindFirstChild(v1.hullstr) then
                                        51
                                    else
                                        50
                                else
                                    ReplicatedStorage.RequestModels:InvokeServer()

                                    dispatch3 = 51
                                end
                            elseif dispatch3 < 52 then
                                v7 = nil
                                dispatch3 = if v6 then 54 else 52
                            else
                                dispatch3 = if not u451 then 54 else 53
                            end
                        elseif dispatch3 < 56 then
                            dispatch3 = if dispatch3 < 54 then
                                if not a5 then 79 else 54
                            else
                                if dispatch3 < 55 then
                                    if not v5 then 57 else 55
                                else
                                    if not ReplicatedStorage.Hulls:FindFirstChild(v1.hullstr) then
                                        57
                                    else
                                        56
                        elseif dispatch3 < 58 then
                            if dispatch3 < 57 then
                                v7 = ReplicatedStorage.Hulls:FindFirstChild(v1.hullstr):Clone()
                                setColor(v7, v2, v3, v4, camo)

                                script.Parent["slot" .. k10].Colors.Orig.BackgroundColor3 = Color3.new(v2, v3, v4)
                                updateSliderUI(k10, 0, a3["slot" .. k10])

                                v7.Parent = ViewportFrame
                                dispatch3 = 79
                            else
                                dispatch3 = if not v5 then 59 else 58
                            end
                        elseif dispatch3 < 59 then
                            warn(v1.hullstr .. " air hull missing after RequestModels")

                            dispatch3 = 79
                        else
                            dispatch3 = if not ReplicatedStorage.Hulls:FindFirstChild(v1.hullstr) then
                                62
                            else
                                60
                        end
                    elseif dispatch3 < 79 then
                        if dispatch3 < 67 then
                            if dispatch3 < 63 then
                                if dispatch3 < 61 then
                                    dispatch3 = if not ReplicatedStorage.Turrets:FindFirstChild(v1.turretstr) then
                                        62
                                    else
                                        61
                                elseif dispatch3 < 62 then
                                    dispatch3 = if ReplicatedStorage.Guns:FindFirstChild(v1.gunstr) then
                                        63
                                    else
                                        62
                                else
                                    ReplicatedStorage.RequestModels:InvokeServer()

                                    dispatch3 = 63
                                end
                            elseif not (dispatch3 < 65) then
                                if not (dispatch3 < 66) then
                                    _warn = warn
                                    hullstr_7 = v1.hullstr
                                    turretstr_3 = v1.turretstr
                                    gunstr_3 = v1.gunstr

                                    _warn((("slot%* preview skipped, model missing: %* / %* / %*"):format(k10, hullstr_7, turretstr_3, gunstr_3)))
                                    break
                                end

                                dispatch3 = if v10 then 67 else 66
                            elseif dispatch3 < 64 then
                                v8 = ReplicatedStorage.Hulls:FindFirstChild(v1.hullstr)
                                v9 = ReplicatedStorage.Turrets:WaitForChild(v1.turretstr, 10)
                                v10 = ReplicatedStorage.Guns:WaitForChild(v1.gunstr, 10)
                                dispatch3 = if not v8 then 66 else 64
                            else
                                dispatch3 = if not v9 then 66 else 65
                            end
                        elseif dispatch3 < 75 then
                            if dispatch3 < 73 then
                                v7 = v8:Clone()
                                v8 = v9:Clone()
                                v9 = v10:Clone()

                                setColor(v7, v2, v3, v4, camo)
                                setColor(v8, v2, v3, v4, camo)
                                setColor(v9, v2, v3, v4, camo)

                                _next_2 = next
                                Descendants, Descendants_2 = v7:GetDescendants()
                                local dispatchExit4 = nil

                                for k12, i9 in _next_2, Descendants, Descendants_2 do
                                    local dispatch5 = 68

                                    while true do
                                        if not (dispatch5 < 70) then
                                            if not (dispatch5 < 71) then
                                                i9.Transparency = 0
                                                break
                                            end

                                            if i9.Name ~= "Right Track" then
                                                break
                                            else
                                                dispatch5 = 71
                                            end
                                        elseif not (dispatch5 < 69) then
                                            dispatch5 = if i9.Name == "Left Track" then 71 else 70
                                        elseif not i9:IsA("MeshPart") then
                                            break
                                        else
                                            dispatch5 = 69
                                        end
                                    end

                                    if dispatchExit4 then
                                        break
                                    end
                                end

                                dispatch3 = 73
                            elseif dispatch3 < 74 then
                                Value = v9.Config.GunCaliber.Value
                                v11 = (calcAmmo(v7, Value)) + calcAmmo(v8, Value)
                                script.Parent["slot" .. k10].Colors.Orig.BackgroundColor3 = Color3.new(v2, v3, v4)
                                dispatch3 = if not Attribute then 75 else 74
                            else
                                updateSliderUI(k10, v11, a3["slot" .. k10])

                                dispatch3 = 76
                            end
                        elseif dispatch3 < 77 then
                            if dispatch3 < 76 then
                                updateSliderUI(k10, v11, a3["slot" .. k10])

                                dispatch3 = 76
                            else
                                v8:SetPrimaryPartCFrame(((v7:GetPivot()):ToWorldSpace((CFrame.new(v7.Config.HzPos.Value)))))
                                v8.Mantlet:SetPrimaryPartCFrame(((v8:GetPivot()):ToWorldSpace((CFrame.new(v8.Config.VtPos.Value)))))
                                v9:SetPrimaryPartCFrame(((v8:GetPivot()):ToWorldSpace((CFrame.new(v8.Config.VtPos.Value - v8.Config.GunPos.Value)))))

                                dispatch3 = if Attribute then 78 else 77
                            end
                        elseif dispatch3 < 78 then
                            applyDecors(a3["slot" .. a3.currentAslot]["slot" .. k10], v1.hullstr, v7, v1.turretstr, v8, v1.gunstr, v9)

                            dispatch3 = 78
                        else
                            v7.Parent = ViewportFrame
                            v8.Parent = ViewportFrame
                            v9.Parent = ViewportFrame
                            dispatch3 = 79
                        end
                    elseif dispatch3 < 86 then
                        if dispatch3 < 82 then
                            if dispatch3 < 80 then
                                v6 = script.Parent["slot" .. k10]
                                v6.Colors.Orig.BackgroundColor3 = Color3.new(v2, v3, v4)
                                dispatch3 = if not Attribute then 81 else 80
                            else
                                if dispatch3 < 81 then
                                    setupSlotColors(
                                        v6,
                                        k10,
                                        {selectedcolor = "Orig"}
                                    )
                                else
                                    v12 = a3["slot" .. a3.currentAslot]
                                    setupSlotColors(v6, k10, v12["slot" .. k10])
                                end

                                dispatch3 = 82
                            end
                        elseif dispatch3 < 84 then
                            if dispatch3 < 83 then
                                v6 = u449[("slot%*"):format(k10)]:FindFirstChild("pveonly")
                                dispatch3 = if not v6 then 84 else 83
                            else
                                v6.Visible = false
                                dispatch3 = 84
                            end
                        elseif dispatch3 < 85 then
                            dispatch3 = if k10 ~= 5 then 91 else 85
                        else
                            v8 = lo_setvehicle
                            hullstr_6 = v1.hullstr
                            dispatch3 = if not v5 then 87 else 86
                        end
                    elseif dispatch3 < 89 then
                        if dispatch3 < 87 then
                            v10 = true
                            dispatch3 = 88
                        elseif dispatch3 < 88 then
                            v10 = false
                            dispatch3 = 88
                        else
                            Model = v7
                            dispatch3 = if Model then 90 else 89
                        end
                    elseif not (dispatch3 < 91) then
                        if not (dispatch3 < 92) then
                            setupVPCamera(ViewportFrame, v7)
                            break
                        end

                        if not v7 then
                            break
                        else
                            dispatch3 = 92
                        end
                    elseif dispatch3 < 90 then
                        Model = ViewportFrame:FindFirstChildWhichIsA("Model")
                        dispatch3 = 90
                    else
                        v8(hullstr_6, v10, Model)

                        dispatch3 = 91
                    end
                end

                if dispatchExit2 then
                    break
                end
            end

            dispatch = 94
        else
            dispatch = if not shared.spawnroomcam then 96 else 95
        end
    end
end)

ReplicatedStorage.Loaded.OnClientEvent:Connect(function(a1) -- Line: 1097; upvalues: u563 (ref), comma_value (val)
    shared.totalMoney2 = a1.inventory.currency.maincurr
    shared.totalPounds2 = a1.inventory.currency.secondarycurr
    u563 = true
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

local u469 = 0

local function orbit() -- Line: 1115; upvalues: u64 (ref), RunService (val), u469 (ref)
    if _G.spectating then
        return
    end

    if shared.spawnroomcam then
        if u64 then
            RunService:UnbindFromRenderStep("orbitCam")

            u64 = false
        end

        return
    end

    if not u64 then
        u64 = true
        RunService:UnbindFromRenderStep("orbitCam")

        RunService:BindToRenderStep(
            "orbitCam",
            1005,
            function(a1) -- Line: 1130; upvalues: u469 (upval)
                u469 = u469 + a1 / 15
                workspace.CurrentCamera.FieldOfView = 50
                local mapCentre = workspace.Map:FindFirstChildWhichIsA("Folder") and shared.mapCentre
                    or Vector3.new(0, 0, 0)
                local CurrentCamera = workspace.CurrentCamera
                CurrentCamera.CFrame = (CFrame.new(mapCentre)) * CFrame.Angles(0, u469, 0)
                    * CFrame.Angles(-0.5235987755982988, 0, 0)
                    * CFrame.new(0, 3, 400)
            end
        )
    end
end

local v9 = nil

local function v10() -- Line: 1144; upvalues: ReplicatedStorage (val)
    ReplicatedStorage:WaitForChild("retry_l"):FireServer()
end

local v11 = workspace.Map:FindFirstChildWhichIsA("Folder")

if v11 then
    shared.mapScale = v11:GetAttribute("MapScale")
    shared.mapCentre = v11:GetAttribute("MapCentre")
end

orbit()

workspace.Map.ChildAdded:Connect(function() -- Line: 1155; upvalues: u64 (ref), RunService (val), orbit (val)
    if u64 then
        RunService:UnbindFromRenderStep("orbitCam")

        u64 = false
    end

    local Folder = workspace.Map:FindFirstChildWhichIsA("Folder")
    shared.mapScale = Folder:GetAttribute("MapScale")
    shared.mapCentre = Folder:GetAttribute("MapCentre")

    orbit()
end)

local SpawnClick = ReplicatedStorage:WaitForChild("SpawnClick")
script.Parent.Enabled = true
local v12 = tick()

repeat
    task.wait(0.05)

    if not v9 or 3 <= tick() - v9 then
        v9 = tick()
        ReplicatedStorage:WaitForChild("retry_l"):FireServer()
    end

    if not u563 and 120 < tick() - v12 then
        warn((("[loading] no Loaded from the server after %* s"):format(120)))
        LocalPlayer:Kick("Your data didn't reach this server. This doesn't indicate loss. Please rejoin from the garage. (E-112)")

        return
    end
until u563 == true

workspace.Vehicles.ChildAdded:Connect(function(a1) -- Line: 1191; upvalues: LocalPlayer (val)
    task.delay(
        3,
        function() -- Line: 1192; upvalues: LocalPlayer (upval), a1 (val)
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

local u600 = {
    "slot1",
    "slot2",
    "slot3",
    "slot4",
    "slot5",
    "Summary",
    "TextLabel",
    "GameOptions",
    "GameOptionsBG",
    "GraphicsOptions",
    "GraphicsOptionsBG",
    "Commands",
    "EntireBG",
}
v3.OnClientEvent:Connect(function(a1) -- Line: 1247; upvalues: u600 (val), LocalPlayer (val)
    local Header, v1
    local MapVote = script.Parent.MapVote
    MapVote.Visible = true

    for k, v in pairs(u600) do
        v1 = script.Parent:FindFirstChild(v)

        if v1 then
            v1.Visible = false
        end
    end

    local v2 = a1

    for k2, i in pairs(LocalPlayer.PlayerGui:WaitForChild("GameGui"):GetChildren()) do
        if i.Name == "MapBG" or i.Name == "DailyQuest" or i.Name == "MapBGDetail" then
            i.Visible = false
        end
    end

    script.Parent.MapVote.Header.Text = "Vote For Next Match (10)"

    for j = 1, v2 do
        Header = script.Parent.MapVote.Header
        Header.Text = "Vote For Next Match" .. (" (%*)"):format(v2 - j)

        task.wait(1)
    end
end)

function v10(a1) -- Line: 1271
    if a1 then
        a1:Disconnect()
    end
end

function v9(a1) -- Line: 1277
    if a1 then
        for k, v in next, a1 do
            v:Disconnect()
        end
    end
end

shared.ballisticstbl = {}
shared.ballisticstbl2 = {}
shared.hittbl = {}
local u634 = {"Wall", "Small Barricade", "Tank Trap", "67 Wall", "Platform", "Ramp", "AmmoCrate", "HealthCrate"}
local v13 = shared

function v13.RemoveTankFunc()
    -- Line: 1300
    -- upvalues: RunService (val), u634 (val), defaultkeybinds (val), u71 (val), LocalPlayer (val)
    -- upvalues: UserInputService (val)
    local __G, v1

    if shared.clearTurretLockHint then
        shared.clearTurretLockHint()
    end

    RunService:UnbindFromRenderStep("placement")
    _G.clearkeybindconns()

    for k, v in pairs(u634) do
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
    u71:TerminateDirConnections("controllers")

    LocalPlayer.PlayerScripts.CountDown.Disabled = true
    LocalPlayer.PlayerScripts.VehicleController.Disabled = true
    LocalPlayer.PlayerScripts.AirController.Disabled = true
    local PlaneController = LocalPlayer.PlayerScripts:FindFirstChild("PlaneController")

    if PlaneController and not PlaneController.Disabled then
        PlaneController.Disabled = true
        pcall(function() -- Line: 1340
            require(game.ReplicatedStorage.PlaneHi):Stop()
        end)
    end

    local v2 = {
        QConsole = true,
        dialog = true,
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
        spawn = true,
        gameplay = true,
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
        if not v2[n.Name] then
            n:Destroy()
        end
    end

    if LocalPlayer.PlayerGui:FindFirstChild("Other") then
        for k7, m in pairs(LocalPlayer.PlayerGui.Other:GetChildren()) do
            if m.Name ~= "UnibarLeftFrame" and not m:HasTag("keep") then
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
    local v3 = {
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
    local v4 = nil

    for k9, i6 in _next_3, v3, v4 do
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
        pcall(function() -- Line: 1497; upvalues: k11 (val), i8 (val)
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
end

local u667 = true
local TransitionGui = LocalPlayer.PlayerGui:WaitForChild("TransitionGui")
local v14 = TransitionGui.Frame
local TransitionGui_2 = game.StarterGui:FindFirstChild("TransitionGui")
local u684 = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
local u685 = {}

local function authoredCopy(a1) -- Line: 1529; upvalues: TransitionGui_2 (val), TransitionGui (val)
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

local function v15(a1) -- Line: 1547; upvalues: authoredCopy (val), u685 (val)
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
        u685[a1] = v2
    end
end

v15(v14)

local v16 = next
local v17, v18 = v14:GetDescendants()

for k2, j in v16, v17, v18 do
    v15(j)
end

local function fadeTransition(a1, a2) -- Line: 1569; upvalues: u685 (val), TweenService (val), u684 (val)
    local _next_2, v1, v2
    local _next = next
    local v3 = nil
    local v4, v5 = a1, a2

    for k, v in _next, u685, v3 do
        v2 = {}
        _next_2 = next
        v1 = nil

        for k2, i in _next_2, v, v1 do
            v2[k2] = v4 and i or 1
        end

        TweenService:Create(k, v5 or u684, v2):Play()
    end
end

fadeTransition(false, TweenInfo.new(0))

local u713 = 0

function v14(a1) -- Line: 1583; upvalues: u684 (val)
    return a1 and TweenInfo.new(a1, u684.EasingStyle, u684.EasingDirection) or u684
end

function shared.closetransition(a1) -- Line: 1587; upvalues: u713 (ref), fadeTransition (val), u684 (val)
    u713 = u713 + 1
    fadeTransition(true, a1 and TweenInfo.new(a1, u684.EasingStyle, u684.EasingDirection) or u684)
    task.wait(a1 or u684.Time)
end

function shared.opentransition(a1)
    -- Line: 1593
    -- upvalues: u713 (ref), RunService (val), fadeTransition (val), u684 (val)
    u713 = u713 + 1
    local u3 = u713

    task.spawn(function()
        -- Line: 1598
        -- upvalues: RunService (upval), u3 (val), u713 (upval), fadeTransition (upval), a1 (val), u684 (upval)
        local v1 = os.clock() + 3

        repeat
        until (RunService.RenderStepped:Wait()) < 0.1 or v1 < os.clock()

        if u3 == u713 then
            fadeTransition(false, a1 and TweenInfo.new(a1, u684.EasingStyle, u684.EasingDirection) or u684)
        end
    end)
end

local u720 = 0

SpawnClick.OnClientEvent:Connect(function(a1, a2)
    -- Line: 1615
    -- upvalues: u64 (ref), RunService (val), LocalPlayer (val), u713 (ref), fadeTransition (val), u684 (val)
    -- upvalues: u720 (ref), u667 (ref), orbit (val)
    local v1

    if a1 == "enable" then
        if u64 then
            RunService:UnbindFromRenderStep("orbitCam")

            u64 = false
        end

        v1 = a2 or workspace.Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
        local Attribute = v1 and v1:GetAttribute("heli")
        LocalPlayer.PlayerScripts.CountDown.Disabled = false
        local Attribute_2 = v1
            and v1:GetAttribute("plane") and LocalPlayer.PlayerScripts:FindFirstChild("PlaneController")

        if Attribute_2 then
            Attribute_2.Disabled = false
        elseif not Attribute then
            LocalPlayer.PlayerScripts.VehicleController.Disabled = false
        else
            LocalPlayer.PlayerScripts.AirController.Disabled = false
        end

        u713 = u713 + 1
        local u56 = u713
        local spawn = task.spawn
        local u58 = nil

        spawn(function()
            -- Line: 1598
            -- upvalues: RunService (upval), u56 (val), u713 (upval), fadeTransition (upval), u58 (val), u684 (upval)
            local v1 = os.clock() + 3

            repeat
            until (RunService.RenderStepped:Wait()) < 0.1 or v1 < os.clock()

            if u56 == u713 then
                fadeTransition(false, u58 and TweenInfo.new(u58, u684.EasingStyle, u684.EasingDirection) or u684)
            end
        end)

        return
    end

    if a1 == "onfoot" then
        if u64 then
            RunService:UnbindFromRenderStep("orbitCam")

            u64 = false
        end

        u713 = u713 + 1
        local u70 = u713
        local spawn_2 = task.spawn
        local u72 = nil

        spawn_2(function()
            -- Line: 1598
            -- upvalues: RunService (upval), u70 (val), u713 (upval), fadeTransition (upval), u72 (val), u684 (upval)
            local v1 = os.clock() + 3

            repeat
            until (RunService.RenderStepped:Wait()) < 0.1 or v1 < os.clock()

            if u70 == u713 then
                fadeTransition(false, u72 and TweenInfo.new(u72, u684.EasingStyle, u684.EasingDirection) or u684)
            end
        end)

        return
    end

    if a1 == "disable" and u720 == 0 then
        LocalPlayer.PlayerGui.GameGui.Enabled = true
        u720 = 1
        u713 = u713 + 1

        fadeTransition(true, u684)
        task.wait(u684.Time)

        v1 = os.clock() + 3

        while true do
            if not workspace.Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
                or not (os.clock() < v1) then
                break
            end

            task.wait()
        end

        shared.RemoveTankFunc()

        u667 = true
        LocalPlayer.PlayerGui.SpawnGui.Enabled = true

        orbit()

        u713 = u713 + 1
        local u120 = u713
        local spawn_3 = task.spawn
        local u122 = nil

        spawn_3(function()
            -- Line: 1598
            -- upvalues: RunService (upval), u120 (val), u713 (upval), fadeTransition (upval), u122 (val), u684 (upval)
            local v1 = os.clock() + 3

            repeat
            until (RunService.RenderStepped:Wait()) < 0.1 or v1 < os.clock()

            if u120 == u713 then
                fadeTransition(false, u122 and TweenInfo.new(u122, u684.EasingStyle, u684.EasingDirection) or u684)
            end
        end)

        task.delay(
            2,
            function() -- Line: 1659; upvalues: u720 (upval)
                u720 = 0
            end
        )
    end
end)

local Sounds = v1:WaitForChild("Sounds")
local Interior = v1:WaitForChild("Interior")

local function applyMapObjects(a1) -- Line: 1669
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

local prompt = LocalPlayer.PlayerGui:WaitForChild("Other"):WaitForChild("prompt")
local u754 = prompt:WaitForChild("prompt")
local v19 = u754:WaitForChild("Buttons")
local Prompt = u754:WaitForChild("Prompt")
local Yes = v19:WaitForChild("Yes")
local No = v19:WaitForChild("No")
prompt.Visible = false
local u772 = false

local function confirmSpend(a1)
    -- Line: 1705
    -- upvalues: u772 (ref), prompt (val), u754 (val), Prompt (val), Yes (val), No (val)
    if u772 then
        return false
    end

    if prompt.Parent and u754.Parent then
        u772 = true
        local u8 = nil
        Prompt.Text = a1
        u754.Visible = true
        prompt.Visible = true
        local u14 = nil
        local u15 = nil

        local function close(a1) -- Line: 1724; upvalues: u14 (ref), u15 (ref), prompt (upval), u8 (ref)
            if u14 then
                u14:Disconnect()

                u14 = nil
            end

            if u15 then
                u15:Disconnect()

                u15 = nil
            end

            prompt.Visible = false
            u8 = a1
        end

        u14 = Yes.MouseButton1Click:Connect(function()
            -- Line: 1739
            -- upvalues: u14 (ref), u15 (ref), prompt (upval), u8 (ref)
            if u14 then
                u14:Disconnect()

                u14 = nil
            end

            if u15 then
                u15:Disconnect()

                u15 = nil
            end

            prompt.Visible = false
            u8 = true
        end)
        u15 = No.MouseButton1Click:Connect(function()
            -- Line: 1743
            -- upvalues: u14 (ref), u15 (ref), prompt (upval), u8 (ref)
            if u14 then
                u14:Disconnect()

                u14 = nil
            end

            if u15 then
                u15:Disconnect()

                u15 = nil
            end

            prompt.Visible = false
            u8 = false
        end)

        repeat
            task.wait()
        until u8 ~= nil or not prompt.Parent

        if u8 ~= nil then
            u772 = false
            return u8 == true
        end

        if u14 then
            u14:Disconnect()

            u14 = nil
        end

        if u15 then
            u15:Disconnect()

            u15 = nil
        end

        prompt.Visible = false
        u8 = false
        u772 = false

        return true
    end

    return true
end

local function refreshMapGraphics() -- Line: 1761; upvalues: applyMapObjects (val)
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
local u776 = true
local v20 = next
local v21, v22 = script.Parent:GetChildren()

for k3, k4 in v20, v21, v22 do
    if k4:IsA("TextButton") and string.find(k4.Name, "slot") then
        k4.MouseButton1Click:Connect(function()
            -- Line: 1777
            -- upvalues: ReplicatedStorage (val), LocalPlayer (val), Sounds (val), TweenService (val), Interior (val)
            -- upvalues: Notification (val), Notifications (val), confirmSpend (val), u667 (ref), k4 (val), u776 (ref)
            -- upvalues: u713 (ref), fadeTransition (val), u684 (val), SpawnClick (val), refreshMapGraphics (val)
            local Attribute_3, v1, v2, v3, v4

            if shared.spawnroomcam
                or not ReplicatedStorage:WaitForChild("css"):InvokeServer()
                or workspace:GetAttribute("game_over")
                or not workspace:GetAttribute("game_ready")
                or game.ReplicatedStorage.Intermission.Value
                or game.ReplicatedStorage.PreMatchTimer.Value
                or not workspace:GetAttribute("challenge")
                or LocalPlayer.PlayerGui:FindFirstChild("LoadingGui")
                or shared.RTB ~= false then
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

            v1 = if workspace:GetAttribute("challenge") ~= "Challenge3" then 5 else 3

            if LocalPlayer:GetAttribute("respawns") and v1 <= LocalPlayer:GetAttribute("respawns") then
                if LocalPlayer:GetAttribute("rt") and not ((LocalPlayer:GetAttribute("rt")) <= 0) then
                    Attribute_3 = LocalPlayer:GetAttribute("respawns")
                    v3 = LocalPlayer:GetAttribute("rt") or 0

                    if Attribute_3 and v1 < Attribute_3 and v3 > 0 then
                        v4 = v3 - 1

                        if not confirmSpend((("Use 1 respawn token to spawn? You have currently have %*"):format(v3))) then
                            return
                        end
                    end

                    if u667
                        and not ReplicatedStorage:WaitForChild("PreMatchTimer").Value
                        and not ReplicatedStorage:WaitForChild("Intermission").Value then
                        if shared.selspawn
                            and shared.selspawn:GetAttribute("spawntype") == "air"
                            and k4.Name ~= "slot5" then
                            return
                        end

                        u667 = false
                        task.spawn(function() -- Line: 1866; upvalues: ReplicatedStorage (upval)
                            local v1 = ReplicatedStorage.Click:Clone()
                            v1.Parent = workspace.Projectiles

                            v1:Play()
                            task.wait(v1.TimeLength)
                            v1:Destroy()
                        end)

                        if k4.Name == "slot5" and not workspace:GetAttribute("heli_spawn") then
                            v2, v3 = (ReplicatedStorage:WaitForChild("canspawn")):InvokeServer(k4.Name)

                            if v3 == 1 then
                                Notification.New(
                                    Notifications,
                                    "Map is too small to spawn this!",
                                    false,
                                    {TextColor3 = Color3.fromRGB(255, 82, 47)}
                                )
                            elseif v3 == 2 then
                                Notification.New(
                                    Notifications,
                                    "Cannot spawn this in challenges!",
                                    false,
                                    {TextColor3 = Color3.fromRGB(255, 82, 47)}
                                )
                            end

                            if not v2 then
                                u667 = true
                                return
                            end
                        end

                        if u776
                            and not workspace:GetAttribute("game_over")
                            and workspace:GetAttribute("game_ready")
                            and not game.ReplicatedStorage.Intermission.Value
                            and not game.ReplicatedStorage.PreMatchTimer.Value
                            and workspace:GetAttribute("challenge") then
                            u713 = u713 + 1
                            fadeTransition(true, u684)
                            task.wait(u684.Time)

                            LocalPlayer.PlayerGui.SpawnGui.Enabled = false
                            u776 = false

                            SpawnClick:FireServer(k4.Name, shared.selspawn)

                            task.delay(
                                3,
                                function() -- Line: 1922; upvalues: u776 (upval)
                                    u776 = true
                                end
                            )

                            task.defer(refreshMapGraphics)

                            return
                        end

                        u667 = true

                        return
                    end

                    return
                end

                if LocalPlayer:GetAttribute("rt") and not ((LocalPlayer:GetAttribute("rt")) <= 0) then
                    Attribute_3 = LocalPlayer:GetAttribute("respawns")
                    v3 = LocalPlayer:GetAttribute("rt") or 0

                    if Attribute_3 and v1 < Attribute_3 and v3 > 0 then
                        v4 = v3 - 1

                        if not confirmSpend((("Use 1 respawn token to spawn? You have currently have %*"):format(v3))) then
                            return
                        end
                    end

                    if u667
                        and not ReplicatedStorage:WaitForChild("PreMatchTimer").Value
                        and not ReplicatedStorage:WaitForChild("Intermission").Value then
                        if shared.selspawn
                            and shared.selspawn:GetAttribute("spawntype") == "air"
                            and k4.Name ~= "slot5" then
                            return
                        end

                        u667 = false
                        task.spawn(function() -- Line: 1866; upvalues: ReplicatedStorage (upval)
                            local v1 = ReplicatedStorage.Click:Clone()
                            v1.Parent = workspace.Projectiles

                            v1:Play()
                            task.wait(v1.TimeLength)
                            v1:Destroy()
                        end)

                        if k4.Name == "slot5" and not workspace:GetAttribute("heli_spawn") then
                            v2, v3 = (ReplicatedStorage:WaitForChild("canspawn")):InvokeServer(k4.Name)

                            if v3 == 1 then
                                Notification.New(
                                    Notifications,
                                    "Map is too small to spawn this!",
                                    false,
                                    {TextColor3 = Color3.fromRGB(255, 82, 47)}
                                )
                            elseif v3 == 2 then
                                Notification.New(
                                    Notifications,
                                    "Cannot spawn this in challenges!",
                                    false,
                                    {TextColor3 = Color3.fromRGB(255, 82, 47)}
                                )
                            end

                            if not v2 then
                                u667 = true
                                return
                            end
                        end

                        if u776
                            and not workspace:GetAttribute("game_over")
                            and workspace:GetAttribute("game_ready")
                            and not game.ReplicatedStorage.Intermission.Value
                            and not game.ReplicatedStorage.PreMatchTimer.Value
                            and workspace:GetAttribute("challenge") then
                            u713 = u713 + 1
                            fadeTransition(true, u684)
                            task.wait(u684.Time)

                            LocalPlayer.PlayerGui.SpawnGui.Enabled = false
                            u776 = false

                            SpawnClick:FireServer(k4.Name, shared.selspawn)

                            task.delay(
                                3,
                                function() -- Line: 1922; upvalues: u776 (upval)
                                    u776 = true
                                end
                            )

                            task.defer(refreshMapGraphics)

                            return
                        end

                        u667 = true

                        return
                    end

                    return
                end

                Notification.New(
                    Notifications,
                    "Out of respawns!",
                    true,
                    {TextColor3 = Color3.fromRGB(255, 82, 47)}
                )

                ReplicatedStorage:WaitForChild("respawn_prompt"):FireServer()

                return
            end

            Attribute_3 = LocalPlayer:GetAttribute("respawns")
            v3 = LocalPlayer:GetAttribute("rt") or 0

            if Attribute_3 and v1 < Attribute_3 and v3 > 0 then
                v4 = v3 - 1

                if not confirmSpend((("Use 1 respawn token to spawn? You have currently have %*"):format(v3))) then
                    return
                end
            end

            if u667
                and not ReplicatedStorage:WaitForChild("PreMatchTimer").Value
                and not ReplicatedStorage:WaitForChild("Intermission").Value then
                if shared.selspawn
                    and shared.selspawn:GetAttribute("spawntype") == "air"
                    and k4.Name ~= "slot5" then
                    return
                end

                u667 = false
                task.spawn(function() -- Line: 1866; upvalues: ReplicatedStorage (upval)
                    local v1 = ReplicatedStorage.Click:Clone()
                    v1.Parent = workspace.Projectiles

                    v1:Play()
                    task.wait(v1.TimeLength)
                    v1:Destroy()
                end)

                if k4.Name == "slot5" and not workspace:GetAttribute("heli_spawn") then
                    v2, v3 = (ReplicatedStorage:WaitForChild("canspawn")):InvokeServer(k4.Name)

                    if v3 == 1 then
                        Notification.New(
                            Notifications,
                            "Map is too small to spawn this!",
                            false,
                            {TextColor3 = Color3.fromRGB(255, 82, 47)}
                        )
                    elseif v3 == 2 then
                        Notification.New(
                            Notifications,
                            "Cannot spawn this in challenges!",
                            false,
                            {TextColor3 = Color3.fromRGB(255, 82, 47)}
                        )
                    end

                    if not v2 then
                        u667 = true
                        return
                    end
                end

                if u776
                    and not workspace:GetAttribute("game_over")
                    and workspace:GetAttribute("game_ready")
                    and not game.ReplicatedStorage.Intermission.Value
                    and not game.ReplicatedStorage.PreMatchTimer.Value
                    and workspace:GetAttribute("challenge") then
                    u713 = u713 + 1
                    fadeTransition(true, u684)
                    task.wait(u684.Time)

                    LocalPlayer.PlayerGui.SpawnGui.Enabled = false
                    u776 = false

                    SpawnClick:FireServer(k4.Name, shared.selspawn)

                    task.delay(
                        3,
                        function() -- Line: 1922; upvalues: u776 (upval)
                            u776 = true
                        end
                    )

                    task.defer(refreshMapGraphics)

                    return
                end

                u667 = true
            end
        end)
    end
end

_G.refreshSpawnSlots = check
local spectate = script.Parent:FindFirstChild("spectate")
local spectate2 = script.Parent:FindFirstChild("spectate2")

if spectate then
    local focus = script.Parent:FindFirstChild("focus")

    if not focus then
        focus = script.Parent:FindFirstChild("Focus")
    end

    local spectateextra = script.Parent:FindFirstChild("spectateextra")
    local controller = spectate:FindFirstChild("controller")
    local text = spectate:FindFirstChild("text")
    local v23 = controller and controller:FindFirstChild("left")
    local v24 = controller and controller:FindFirstChild("right")
    local current = controller

    if current then
        current = controller:FindFirstChild("current")
    end

    local u849 = false
    local u850 = nil
    local refresh = nil
    local u852 = {}

    local function ownChassis() -- Line: 1952; upvalues: LocalPlayer (val)
        return workspace.Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
    end

    local function isAlive(a1) -- Line: 1956
        local v1 = false

        if a1 ~= nil then
            v1 = false

            if a1.Parent ~= nil then
                v1 = a1:GetAttribute("Dead") ~= true
            end
        end

        return v1
    end

    local function botLabel(a1) -- Line: 1962
        return ((a1:GetAttribute("name") or a1.Name:gsub("^Chassis", "")):gsub("^BOT__", "🤖 "))
    end

    local function outOfRespawns() -- Line: 1971; upvalues: LocalPlayer (val)
        local v1 = if workspace:GetAttribute("challenge") ~= "Challenge3" then 5 else 3
        local Attribute = LocalPlayer:GetAttribute("respawns")
        local v2 = false

        if Attribute ~= nil then
            v2 = false

            if v1 <= Attribute then
                v2 = not LocalPlayer:GetAttribute("rt") or (LocalPlayer:GetAttribute("rt")) <= 0
            end
        end

        return v2
    end

    local function inSpawnMenu() -- Line: 1979; upvalues: LocalPlayer (val), ReplicatedStorage (val)
        return not workspace.Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
            and not ReplicatedStorage.Intermission.Value
                and not ReplicatedStorage.PreMatchTimer.Value
    end

    local function hasTokens() -- Line: 1985; upvalues: LocalPlayer (val)
        local Attribute = LocalPlayer:GetAttribute("rt")
        local v1 = false

        if Attribute ~= nil then
            v1 = Attribute > 0
        end

        return v1
    end

    local function canSpectateNow()
        -- Line: 1990
        -- upvalues: LocalPlayer (val), ReplicatedStorage (val), outOfRespawns (val)
        local v1 = not workspace.Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
            and not ReplicatedStorage.Intermission.Value
                and not ReplicatedStorage.PreMatchTimer.Value

        if v1 then
            v1 = outOfRespawns()

            if not v1 then
                local Attribute = LocalPlayer:GetAttribute("rt")
                v1 = false

                if Attribute ~= nil then
                    v1 = Attribute > 0
                end
            end
        end

        return v1
    end

    local function buildTargets() -- Line: 1994; upvalues: LocalPlayer (val)
        local v1, v2
        local v3 = {}

        for i, v in ipairs(game.Players:GetPlayers()) do
            if v ~= LocalPlayer then
                v1 = workspace.Vehicles:FindFirstChild("Chassis" .. v.Name)
                v2 = false

                if v1 ~= nil then
                    v2 = false

                    if v1.Parent ~= nil then
                        v2 = v1:GetAttribute("Dead") ~= true
                    end
                end

                if v2 then
                    v3[#v3 + 1] = {key = "P:" .. v.Name, label = v.DisplayName, chassis = v1}
                end
            end
        end

        for i2, i3 in ipairs(workspace.Vehicles:GetChildren()) do
            if i3:GetAttribute("BOT") == true and i3:GetAttribute("team") == "Team 1" then
                v1 = false

                if i3 ~= nil then
                    v1 = false

                    if i3.Parent ~= nil then
                        v1 = i3:GetAttribute("Dead") ~= true
                    end
                end

                if v1 then
                    v1 = #v3 + 1
                    v3[v1] = {
                        key = "B:" .. i3.Name,
                        label = (i3:GetAttribute("name") or i3.Name:gsub("^Chassis", "")):gsub("^BOT__", "🤖 "),
                        chassis = i3,
                    }
                end
            end
        end

        return v3
    end

    local function indexOfKey(a1, a2) -- Line: 2012
        for i, v in ipairs(a1) do
            if v.key == a2 then
                return i
            end
        end

        return nil
    end

    local function stopOrbit() -- Line: 2021; upvalues: u64 (ref), RunService (val)
        if u64 then
            RunService:UnbindFromRenderStep("orbitCam")

            u64 = false
        end
    end

    local function setText() -- Line: 2028; upvalues: text (val), u849 (ref)
        if text then
            text.Text = if not u849 then "Spectate" else "Stop Spectating"
        end
    end

    local function disconnectTargetConns() -- Line: 2034; upvalues: u852 (val)
        for i, v in ipairs(u852) do
            v:Disconnect()
        end

        table.clear(u852)
    end

    local function selectByIndex(a1, a2) -- Line: 2041; upvalues: u852 (val), u850 (ref), current (val), refresh (ref)
        for i, v in ipairs(u852) do
            v:Disconnect()
        end

        table.clear(u852)

        local v1 = a1[a2]
        u850 = v1 and v1.key or nil

        if v1 then
            if current then
                current.Text = v1.label
            end

            if _G.Spectate and _G.Spectate.SetTarget then
                _G.Spectate.SetTarget(v1.chassis)
            end

            u852[#u852 + 1] = ((v1.chassis:GetAttributeChangedSignal("Dead")):Connect(function()
                -- Line: 2055
                -- upvalues: refresh (upval)
                if refresh then
                    refresh()
                end
            end))
        end
    end

    local function startSpectate()
        -- Line: 2063
        -- upvalues: u849 (ref), LocalPlayer (val), ReplicatedStorage (val), outOfRespawns (val), buildTargets (val)
        -- upvalues: u64 (ref), RunService (val), controller (val), text (val), u850 (ref), selectByIndex (val)
        -- upvalues: refresh (ref)
        if not u849 then
            local v1 = not workspace.Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
                and not ReplicatedStorage.Intermission.Value
                    and not ReplicatedStorage.PreMatchTimer.Value

            if v1 then
                v1 = outOfRespawns()

                if not v1 then
                    local Attribute = LocalPlayer:GetAttribute("rt")
                    v1 = false

                    if Attribute ~= nil then
                        v1 = Attribute > 0
                    end
                end
            end

            if v1 then
                if _G.Spectate and _G.Spectate.Start then
                    local v2
                    v1 = buildTargets()

                    if #v1 == 0 then
                        return
                    end

                    u849 = true
                    _G.spectating = true

                    if u64 then
                        RunService:UnbindFromRenderStep("orbitCam")

                        u64 = false
                    end

                    check()

                    if _G.spectateMap then
                        _G.spectateMap(true)
                    end

                    if controller then
                        controller.Visible = true
                    end

                    if text then
                        text.Text = if not u849 then "Spectate" else "Stop Spectating"
                    end

                    if not u850 then
                        v2 = 1
                    else
                        local v3 = u850

                        for i, v in ipairs(v1) do
                            if v.key == v3 then
                                v2 = i or 1

                                if _G.Spectate and _G.Spectate.Start then
                                    _G.Spectate.Start(v1[v2].chassis)
                                end

                                selectByIndex(v1, v2)
                                refresh()

                                return
                            end
                        end

                        v2 = 1
                    end

                    if _G.Spectate and _G.Spectate.Start then
                        _G.Spectate.Start(v1[v2].chassis)
                    end

                    selectByIndex(v1, v2)
                    refresh()
                end
            end
        end
    end

    local function stopSpectate()
        -- Line: 2097
        -- upvalues: u849 (ref), u852 (val), controller (val), text (val), orbit (val), refresh (ref)
        if not u849 then
            return
        end

        u849 = false

        for i, v in ipairs(u852) do
            v:Disconnect()
        end

        table.clear(u852)

        if _G.Spectate and _G.Spectate.Stop then
            _G.Spectate.Stop()
        end

        if controller then
            controller.Visible = false
        end

        if text then
            text.Text = if not u849 then "Spectate" else "Stop Spectating"
        end

        _G.spectating = false
        check()

        if _G.spectateMap then
            _G.spectateMap(false)
        end

        orbit()
        refresh()
    end

    local function cycle(a1)
        -- Line: 2121
        -- upvalues: u849 (ref), buildTargets (val), stopSpectate (val), u850 (ref), selectByIndex (val)
        if not u849 then
            return
        end

        local v1 = buildTargets()

        if #v1 == 0 then
            stopSpectate()
            return
        end

        local v2 = u850

        if v2 then
            local v3 = u850

            for i, v in ipairs(v1) do
                if v.key == v3 then
                    v2 = i
                    selectByIndex(v1, v2 and (v2 - 1 + a1) % #v1 + 1 or 1)

                    return
                end
            end

            v2 = nil
        end

        selectByIndex(v1, v2 and (v2 - 1 + a1) % #v1 + 1 or 1)
    end

    function refresh()
        -- Line: 2136
        -- upvalues: LocalPlayer (val), ReplicatedStorage (val), outOfRespawns (val), focus (val), buildTargets (val)
        -- upvalues: spectate (val), u849 (ref), spectateextra (val), spectate2 (val), stopSpectate (val), u850 (ref)
        -- upvalues: selectByIndex (val)
        local v1 = not workspace.Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
            and not ReplicatedStorage.Intermission.Value
                and not ReplicatedStorage.PreMatchTimer.Value
        local v2 = v1 and outOfRespawns()
        local v3 = v1

        if v3 then
            local Attribute = LocalPlayer:GetAttribute("rt")
            v3 = false

            if Attribute ~= nil then
                v3 = Attribute > 0
            end
        end

        if focus then
            focus.Visible = false
        end

        v1 = if v2 then buildTargets() or {} else v3 and buildTargets() or {}
        local v4 = #v1 > 0
        spectate.Visible = u849

        if spectateextra then
            spectateextra.Visible = false
        end

        if spectate2 then
            spectate2.Visible = false
        end

        if u849 then
            local v5

            if v2 then
                if not v4 then
                    stopSpectate()
                elseif not u850 then
                    selectByIndex(v1, 1)
                else
                    v5 = u850

                    for i, v in ipairs(v1) do
                        if v.key == v5 then
                            if not i then
                                selectByIndex(v1, 1)
                            end

                            if _G.onspectatestate then
                                _G.onspectatestate(if v2 then v4 and not u849 else v3 and v4 and not u849, u849)
                            end

                            return
                        end
                    end

                    if true then
                        selectByIndex(v1, 1)
                    end
                end
            elseif not v3 or not v4 then
                stopSpectate()
            elseif not u850 then
                selectByIndex(v1, 1)
            else
                v5 = u850

                for i2, i3 in ipairs(v1) do
                    if i3.key == v5 then
                        if not i2 then
                            selectByIndex(v1, 1)
                        end

                        if _G.onspectatestate then
                            _G.onspectatestate(if v2 then v4 and not u849 else v3 and v4 and not u849, u849)
                        end

                        return
                    end
                end

                if true then
                    selectByIndex(v1, 1)
                end
            end
        end

        if _G.onspectatestate then
            _G.onspectatestate(if v2 then v4 and not u849 else v3 and v4 and not u849, u849)
        end
    end

    local v25 = _G

    function v25.togglespectate() -- Line: 2171; upvalues: u849 (ref), stopSpectate (val), startSpectate (val)
        if u849 then
            stopSpectate()
            return
        end

        startSpectate()
    end

    if controller then
        controller.Visible = false
    end

    setText()
    refresh()

    spectate.MouseButton1Click:Connect(function()
        -- Line: 2185
        -- upvalues: u849 (ref), stopSpectate (val), startSpectate (val)
        if u849 then
            stopSpectate()
            return
        end

        startSpectate()
    end)

    if spectate2 then
        spectate2.MouseButton1Click:Connect(function()
            -- Line: 2193
            -- upvalues: u849 (ref), stopSpectate (val), startSpectate (val)
            if u849 then
                stopSpectate()
                return
            end

            startSpectate()
        end)
    end

    if v23 then
        v23.MouseButton1Click:Connect(function() -- Line: 2202; upvalues: cycle (val)
            cycle(-1)
        end)
    end

    if v24 then
        v24.MouseButton1Click:Connect(function() -- Line: 2207; upvalues: cycle (val)
            cycle(1)
        end)
    end

    local v26 = refresh
    ;(LocalPlayer:GetAttributeChangedSignal("respawns")):Connect(v26)

    v26 = refresh
    ;(LocalPlayer:GetAttributeChangedSignal("rt")):Connect(v26)
    game.Players.PlayerAdded:Connect(refresh)
    game.Players.PlayerRemoving:Connect(refresh)
    workspace.Vehicles.ChildAdded:Connect(refresh)
    workspace.Vehicles.ChildRemoved:Connect(refresh)

    v26 = refresh
    ;(ReplicatedStorage.Intermission:GetPropertyChangedSignal("Value")):Connect(v26)

    v26 = refresh
    ;(ReplicatedStorage.PreMatchTimer:GetPropertyChangedSignal("Value")):Connect(v26)

    task.spawn(function() -- Line: 2221; upvalues: refresh (ref)
        while task.wait(1) do
            refresh()
        end
    end)
end