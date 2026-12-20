-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["heliloadoutgarage.local 2"]
-- Decompile time: 166.53 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = game.Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local CurrentCamera = workspace.CurrentCamera

if _G.__heliloadoutgarage then
    warn((("[heliloadout garage] a SECOND copy of this script is running: %* (first was %*). Two copies fight over the pylon buttons, destroying each other's clones every frame, which is exactly what produces the parent warnings and dead clicks. This copy is standing down; delete the duplicate."):format(script:GetFullName(), (tostring(_G.__heliloadoutgarage)))))
    return
end

_G.__heliloadoutgarage = script:GetFullName()
local u45 = {
    Missile = true,
    Rocket = true,
    Gun = true,
    Bomb = true,
    Pylon = true,
}
local u46 = {"Pylon", "Missile", "Rocket", "Gun", "Bomb"}
local u52 = {"mobile", "pc", "scale_2k", "scale_4k"}
local u57 = {Rocket = "rbxassetid://108669069345174", Missile = "rbxassetid://78611387672975"}
local u58 = {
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
local u59 = {
    IR = {
        title = "Infrared (IR)",
        homes = "Heat. Tracks the hottest visible point on the target - engines and exhausts run hottest, so rear aspect gives the strongest lock.",
        quality = "Better: closer range, hotter target, clear line of sight. Worse: flares (hotter than the target and will pull the lock), cold or head-on targets, anything blocking sight of the hot parts.",
    },
    ARH = {
        title = "Active Radar (ARH)",
        homes = "Its own radar return. The missile lights up the target itself, so it keeps guiding after you break your own lock - fire and forget.",
        quality = "Better: bigger radar cross-section, closer range, broadside targets. Worse: chaff, small or angled airframes that scatter radar away, terrain blocking the beam.",
    },
    SARH = {
        title = "Semi-Active Radar (SARH)",
        homes = "Radar energy your vehicle reflects off the target. Your radar must stay locked the whole flight - break lock and the missile goes blind.",
        quality = "Better: bigger radar cross-section, closer range, holding a steady lock. Worse: chaff, losing the lock, terrain blocking either your radar or the missile.",
    },
    ARM = {
        title = "Anti-Radiation (ARM)",
        homes = "Enemy radar emissions. Tracks whichever radar is transmitting - it needs a live emitter, not a vehicle.",
        quality = "Better: closer and more powerful emitters, radars that stay switched on. Worse: the target shutting its radar down (the missile loses its source), emitters outside the frequency band this missile covers.",
    },
    TV = {
        title = "Electro-Optical (TV)",
        homes = "A visual image of the target. The seeker literally has to see it, so it works in daylight only and needs clear line of sight.",
        quality = "Better: midday sun, clear air, large targets, slow or stationary targets, shorter range. Worse: dawn and dusk (no lock at all after dark), fog and haze, small targets, fast movers, and pointing near the sun (glare blinds it).",
    },
    SALH = {
        title = "Semi-Active Laser (SALH)",
        homes = "A laser spot on the target. Something has to keep the target lased for the whole flight.",
        quality = "Better: holding the designator steady on the target. Worse: losing the spot, or anything blocking line of sight between the designator and the target.",
    },
    MCLOS = {
        title = "Manual Command (MCLOS)",
        homes = "Nothing on its own - you fly the missile onto the target by hand for the entire flight.",
        quality = "Entirely down to the operator. Keep the target in view and steer smoothly; the missile has no tracking of its own.",
    },
    SACLOS = {
        title = "Semi-Automatic Command (SACLOS)",
        homes = "Wherever you keep your sight pointed. The missile steers itself onto your crosshair, so you only have to track the target.",
        quality = "Better: keeping the target centred in the sight. Worse: letting the target leave your sight, or losing line of sight mid-flight.",
    },
}
u59.Laser = u59.SALH

local function tipTextFor(a1, a2) -- Line: 85; upvalues: u59 (val)
    local v1 = a2 and u59[a2]

    if not v1 then
        return a1
    end

    return (("%*\n\n%*\n%*\n\n%*"):format(a1, v1.title, v1.homes, v1.quality))
end

local u74 = Color3.fromRGB(105, 113, 141)
local HeliLoadout = ReplicatedStorage:WaitForChild("HeliLoadout", 30)

if not HeliLoadout then
    warn("[heliloadout garage] ReplicatedStorage.HeliLoadout missing, pylon clicks and loadout edits will do nothing")
end

local heliloadouttemplate = ReplicatedStorage:WaitForChild("heliloadouttemplate", 30)

if not heliloadouttemplate then
    if not heliloadouttemplate then
        warn("[heliloadout garage] ReplicatedStorage.heliloadouttemplate missing, pylon nodes disabled")
    end
elseif not heliloadouttemplate:IsA("GuiButton") then
    warn("[heliloadout garage] ReplicatedStorage.heliloadouttemplate is a " .. heliloadouttemplate.ClassName .. ", it must be a GuiButton, pylon nodes disabled")

    heliloadouttemplate = nil
elseif not heliloadouttemplate then
    warn("[heliloadout garage] ReplicatedStorage.heliloadouttemplate missing, pylon nodes disabled")
end

local THEME = ReplicatedStorage:WaitForChild("THEME", 30)
local THEME_ALT = ReplicatedStorage:WaitForChild("THEME_ALT", 30)
local Notification = ReplicatedStorage:FindFirstChild("Notification")
local u125 = Notification and require(Notification) or nil
local Notifications = PlayerGui:WaitForChild("Notifications", 30)
local u143 = Notifications and Notifications:WaitForChild("Notifications", 10) or nil
_G.loadoutPickerShowing = false

local function connectActivated(a1, a2) -- Line: 132
    a1.Active = true
    a1.Selectable = true
    a1.Interactable = true
    local u5 = 0

    local function fire() -- Line: 138; upvalues: u5 (ref), a2 (val)
        if os.clock() - u5 < 0.05 then
            return
        end

        u5 = os.clock()
        a2()
    end

    local u11 = a1.Activated:Connect(fire)
    local u16 = a1.MouseButton1Click:Connect(fire)

    return {
        Disconnect = function() -- Line: 150; upvalues: u11 (val), u16 (val)
            u11:Disconnect()
            u16:Disconnect()
        end,
    }
end

local function disconnectAll(a1) -- Line: 157
    for i = #a1, 1, -1 do
        a1[i]:Disconnect()

        a1[i] = nil
    end
end

local function clearClones(a1) -- Line: 164
    for i = #a1, 1, -1 do
        a1[i]:Destroy()

        a1[i] = nil
    end
end

local function withinRect(a1, a2, a3) -- Line: 171
    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v1 = false

    if AbsolutePosition.X <= a2 then
        v1 = false

        if a2 <= AbsolutePosition.X + AbsoluteSize.X then
            v1 = false

            if AbsolutePosition.Y <= a3 then
                v1 = a3 <= AbsolutePosition.Y + AbsoluteSize.Y
            end
        end
    end

    return v1
end

local function setText(a1, a2) -- Line: 176
    if a1 then
        if a1:IsA("TextLabel") or a1:IsA("TextButton") or a1:IsA("TextBox") then
            a1.Text = a2 or ""
        end
    end
end

local function insideMountedItem(a1, a2) -- Line: 182
    local Parent = a1.Parent

    while Parent do
        if Parent == a2 then
            break
        end

        if Parent:IsA("Model") and Parent:GetAttribute("loadoutweapon") then
            return true
        end

        Parent = Parent.Parent
    end

    return false
end

local function hardpointsFor(a1) -- Line: 193; upvalues: u45 (val), insideMountedItem (val)
    local model, v1, v2
    local v3 = {}

    for i, v in ipairs(a1) do
        model = v.model
        v2 = {}

        for i2, i3 in ipairs(model:GetDescendants()) do
            if i3:IsA("Attachment")
                and u45[i3.Name]
                and i3.Parent
                and i3.Parent:IsA("BasePart")
                and not insideMountedItem(i3, model) then
                table.insert(v2, i3)
            end
        end

        table.sort(
            v2,
            function(a1, a2) -- Line: 210
                if a1.Name ~= a2.Name then
                    return a1.Name < a2.Name
                end

                if a1.Parent.Name ~= a2.Parent.Name then
                    return a1.Parent.Name < a2.Parent.Name
                end

                local Position = a1.Position
                local Position_2 = a2.Position

                if Position.X ~= Position_2.X then
                    return Position.X < Position_2.X
                end

                if Position.Y ~= Position_2.Y then
                    return Position.Y < Position_2.Y
                end

                return Position.Z < Position_2.Z
            end
        )

        v1 = {}

        for i4, j in ipairs(v2) do
            v1[j.Name] = (v1[j.Name] or 0) + 1
            table.insert(
                v3,
                {
                    key = j.Name .. "#" .. v.base + v1[j.Name],
                    att = j,
                    type = j.Name,
                }
            )
        end
    end

    return v3
end

local function hardpointsIn(a1) -- Line: 236; upvalues: hardpointsFor (val)
    return (hardpointsFor({{base = 0, model = a1}}))
end

local function chassisModules(a1) -- Line: 240
    local Hull = a1:FindFirstChild("Hull")
    local HullStr = a1:FindFirstChild("HullStr")

    if a1:GetAttribute("heli") ~= true and a1:GetAttribute("plane") ~= true then
        if Hull and Hull:IsA("Folder") and HullStr then
            local v1 = Hull:FindFirstChild(HullStr.Value)

            if not v1 then
                return nil
            end

            local v2 = {{base = 0, model = v1}}
            local Turret = a1:FindFirstChild("Turret")
            local v3 = a1:FindFirstChild("TurretStr")
            local v4 = Turret and v3 and Turret:FindFirstChild(v3.Value)

            if v4 then
                table.insert(
                    v2,
                    {base = 100, model = v4}
                )
            end

            return v2
        end

        return nil
    end

    return {{base = 0, model = a1}}
end

local function chassisKey(a1) -- Line: 263
    local HullStr = a1:FindFirstChild("HullStr")

    if HullStr and HullStr:IsA("StringValue") and HullStr.Value ~= "" then
        if a1:GetAttribute("heli") ~= true and a1:GetAttribute("plane") ~= true then
            local Hull = a1:FindFirstChild("Hull")
            local v1 = Hull and Hull:IsA("Folder") and Hull:FindFirstChild(HullStr.Value)
            local v2 = a1:FindFirstChild("TurretStr")

            if v1 and v2 and v2:IsA("StringValue") and v2.Value ~= "" then
                local Value_2 = v1:GetAttribute("TD") and HullStr.Value or v2.Value
                return HullStr.Value .. "|" .. Value_2
            end

            return nil
        end

        return HullStr.Value
    end

    return nil
end

local function mountPart(a1, a2) -- Line: 283
    local PrimaryPart = a1:IsA("Model") and a1.PrimaryPart

    if PrimaryPart and PrimaryPart.Name == a2 and PrimaryPart:FindFirstChildWhichIsA("Attachment") then
        return PrimaryPart
    end

    return nil
end

local function fitsType(a1, a2) -- Line: 291; upvalues: u46 (val)
    if a2 == "Pylon" then
        local PrimaryPart
        local v1 = a1

        for i, v in ipairs(u46) do
            PrimaryPart = v1:IsA("Model") and v1.PrimaryPart

            if if not PrimaryPart then
                nil
            else
                if PrimaryPart.Name ~= v then
                    nil
                else
                    if not PrimaryPart:FindFirstChildWhichIsA("Attachment") then nil else PrimaryPart then
                return v
            end
        end

        return nil
    end

    local PrimaryPart_2 = a1:IsA("Model") and a1.PrimaryPart

    if if not PrimaryPart_2 then
        nil
    else
        if PrimaryPart_2.Name ~= a2 then
            nil
        else
            if not PrimaryPart_2:FindFirstChildWhichIsA("Attachment") then nil else PrimaryPart_2 then
        local PrimaryPart_3 = a1:IsA("Model") and a1.PrimaryPart

        if not (if not PrimaryPart_3 then
            nil
        else
            if PrimaryPart_3.Name ~= "Pylon" then
                nil
            else
                if not PrimaryPart_3:FindFirstChildWhichIsA("Attachment") then nil else PrimaryPart_3) then
            return a2
        end
    end

    return nil
end

local function allowedSet(a1) -- Line: 306
    local v1 = nil

    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("ModuleScript") and v.Name:lower() == "allowed" then
            v1 = v
            break
        end
    end

    if not v1 then
        return nil
    end

    local success, err = pcall(require, v1)

    if success and typeof(err) == "table" then
        local v2 = {}
        local v3 = 0

        for k, i2 in pairs(err) do
            if typeof(i2) == "string" then
                v2[(i2:lower())] = true
                v3 = v3 + 1
            end
        end

        return v3 > 0 and v2 or nil
    end

    return nil
end

local function classifyItems(a1) -- Line: 333; upvalues: ReplicatedStorage (val), allowedSet (val), fitsType (val)
    local v1, v2
    local Loadouts = ReplicatedStorage:FindFirstChild("Loadouts")
    local v3 = {}
    local v4 = {}

    if not Loadouts then
        return v3, v4, 0
    end

    local v5 = tonumber((a1:GetAttribute("MaxLoad"))) or (1 / 0)
    local v6 = allowedSet(a1)
    local v7 = 0

    for i, v in ipairs(Loadouts:GetChildren()) do
        v7 = v7 + 1
        v1 = fitsType(v, a1.Name)

        if v1 then
            if not v6 or v6[v.Name:lower()] then
                v2 = tonumber((v:GetAttribute("Mass")))

                if not v2 and v1 == "Pylon" then
                    v2 = 0
                end

                if v2 then
                    table.insert(v2 <= v5 and v3 or v4, v)
                end
            end
        end
    end

    function v6(a1, a2) -- Line: 358
        return a1.Name < a2.Name
    end

    table.sort(v3, v6)
    table.sort(v4, v6)

    return v3, v4, v7
end

local function iconFor(a1, a2) -- Line: 366; upvalues: ReplicatedStorage (val), u57 (val)
    local Loadouts = a1 and ReplicatedStorage:FindFirstChild("Loadouts")
    local v1 = Loadouts and Loadouts:FindFirstChild(a1)
    local v2 = v1 and v1:GetAttribute("Icon")

    if typeof(v2) ~= "string" or v2 == "" then
        v2 = u57[a2]
    end

    return v2 or ""
end

local function seekerFor(a1) -- Line: 376; upvalues: ReplicatedStorage (val)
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

local function slotIcon(a1, a2) -- Line: 407; upvalues: ReplicatedStorage (val), u57 (val)
    local v1

    if not a1 then
        v1 = ""
    else
        local Loadouts = a1 and ReplicatedStorage:FindFirstChild("Loadouts")
        local v2 = Loadouts and Loadouts:FindFirstChild(a1)
        local v3 = v2 and v2:GetAttribute("Icon")

        if typeof(v3) ~= "string" or v3 == "" then
            v3 = u57[a2]
        end

        v1 = v3 or "" or ""
    end

    return not (v1 == "") and v1 or "rbxassetid://4335485422"
end

local u188 = nil
local u189 = nil
local u190 = nil
local u191 = nil
local u192 = {}
local u193 = {}
local u194 = false
local u195 = false
local u196 = false
local u197 = false
local u198 = 0
local u199 = {}
local u200 = {}
local u201 = {}
local u202 = {}
local u203 = {}
local u204 = {}
local u205 = {}
local u206 = {}
local u207 = {}
local u208 = {}
local u209 = nil
local u210 = nil
local u211 = nil
local u212 = nil
local u213 = 0
local u214 = nil
local u215 = {}
local u216 = false
local u219 = nil
local u220 = nil
local u221 = nil
local u222 = nil
local u228 = nil

local function applySlot5Gate() -- Line: 448; upvalues: u188 (ref)
    if not u188 then
        return
    end

    local change = u188.change

    if change and change.Parent and change.Visible ~= false then
        change.Visible = false
    end

    local panel = u188.panel

    if panel and panel.Parent and panel.Visible then
        panel.Visible = false
    end
end

local function activeSet() -- Line: 467; upvalues: u190 (ref)
    return u190 and u190.sets and u190.sets[tonumber(u190.active) or 1] or nil
end

local function markNodesDirty() -- Line: 471; upvalues: u194 (ref)
    u194 = true
end

local function bumpPresets() -- Line: 475; upvalues: u198 (ref)
    u198 = u198 + 1
end

local function syncHardpoints()
    -- Line: 479
    -- upvalues: u191 (ref), chassisModules (val), u192 (ref), hardpointsFor (val)
    local v1 = u191 and u191:IsDescendantOf(workspace) and chassisModules(u191)
    u192 = v1 and hardpointsFor(v1) or {}
end

local function normalizeLoadoutGui(a1) -- Line: 484
    a1.ResetOnSpawn = false
    a1.Enabled = true

    if a1.DisplayOrder < 12 then
        a1.DisplayOrder = 12
    end

    if not a1:HasTag("main_ui") then
        a1:AddTag("main_ui")
    end
end

local function stripScaleAttributes(a1) -- Line: 495; upvalues: u52 (val)
    for i, v in ipairs(u52) do
        if a1:GetAttribute(v) ~= nil then
            a1:SetAttribute(v, nil)
        end
    end
end

local function stripScaleAttributesDeep(a1) -- Line: 503; upvalues: stripScaleAttributes (val)
    stripScaleAttributes(a1)

    for i, v in ipairs(a1:GetDescendants()) do
        stripScaleAttributes(v)
    end
end

local function resolveLayer(a1) -- Line: 510; upvalues: stripScaleAttributes (val)
    local buttons = a1:FindFirstChild("buttons")

    if not buttons then
        if not buttons then
            buttons = Instance.new("Frame")
            buttons.Name = "buttons"
            buttons.Parent = a1
        end
    elseif not buttons:IsA("GuiObject") then
        buttons = a1:FindFirstChild("pylonnodes")

        if buttons and not buttons:IsA("GuiObject") then
            buttons = nil
        end

        if not buttons then
            buttons = Instance.new("Frame")
            buttons.Name = "pylonnodes"
            buttons.Parent = a1
        end
    elseif not buttons then
        buttons = Instance.new("Frame")
        buttons.Name = "buttons"
        buttons.Parent = a1
    end

    for i, v in ipairs(buttons:GetChildren()) do
        if v:IsA("UILayout")
            or v:IsA("UIConstraint")
            or v:IsA("UIPadding")
            or v:IsA("UIScale")
            or v:IsA("GuiObject") and v.Name:sub(1, 6) == "pylon_" then
            v:Destroy()
        end
    end

    stripScaleAttributes(buttons)

    buttons.BackgroundTransparency = 1
    buttons.BorderSizePixel = 0
    buttons.ClipsDescendants = false
    buttons.Active = false
    buttons.Interactable = true
    buttons.Rotation = 0
    buttons.AnchorPoint = Vector2.new(0, 0)
    buttons.Position = UDim2.fromScale(0, 0)
    buttons.Size = UDim2.fromScale(1, 1)
    buttons.Visible = false

    return buttons
end

local function waitDescendant(a1, a2, a3) -- Line: 550
    local v1 = a1:FindFirstChild(a2, true)
    local v2 = os.clock() + (a3 or 15)

    while not v1 do
        if not (os.clock() < v2) then
            break
        end

        task.wait(0.25)

        v1 = a1:FindFirstChild(a2, true)
    end

    return v1
end

local function resolveUI()
    -- Line: 560
    -- upvalues: PlayerGui (val), RunService (val), UserInputService (val), resolveLayer (val)
    local v1
    local loadout = PlayerGui:WaitForChild("loadout", 30)

    if not loadout then
        return nil, "PlayerGui.loadout missing"
    end

    if not loadout:IsA("ScreenGui") then
        return nil, "PlayerGui.loadout is a " .. loadout.ClassName .. ", it must be a ScreenGui"
    end

    loadout.ResetOnSpawn = false
    loadout.Enabled = true

    if loadout.DisplayOrder < 12 then
        loadout.DisplayOrder = 12
    end

    if not loadout:HasTag("main_ui") then
        loadout:AddTag("main_ui")
    end

    local TouchEnabled = RunService:IsStudio() and UserInputService.TouchEnabled
        or UserInputService.TouchEnabled
            and not UserInputService.KeyboardEnabled and not UserInputService.GamepadEnabled
    local v2 = nil

    if not TouchEnabled then
        v1 = loadout:FindFirstChild("loadoutoptsnormal")
        v2 = v1 ~= nil
        v1 = v1 or loadout:WaitForChild("loadoutopts", 10)
    else
        v1 = loadout:FindFirstChild("loadoutopts_mobile") or loadout:WaitForChild("loadoutopts", 10)
    end

    local v3 = v1 and v1:WaitForChild("list", 5)
    local template = v3 and v3:WaitForChild("template", 5)
    local loadoutfocus = loadout:WaitForChild("loadoutfocus", 10)

    if v1 and v3 and template and loadoutfocus then
        local loadouttooltip = loadout:WaitForChild("loadouttooltip", 5)
        local presets = loadout:FindFirstChild("presets") or v1:FindFirstChild("presets")
            or loadout:WaitForChild("presets", 3)
        local list = presets and presets:FindFirstChild("list")
        local template_2 = list and list:FindFirstChild("template")
        local create = list and list:FindFirstChild("create")
        local delete = presets and presets:FindFirstChild("delete")
            or loadout:FindFirstChild("delete") or v1:FindFirstChild("delete")

        if presets then
            if not list or not template_2 then
                warn((("[heliloadout garage] %*.presets needs a 'list' holding a 'template' button, the preset switcher stays empty"):format(v1.Name)))
            end
        end

        if presets and not delete then
            warn((("[heliloadout garage] %* has 'presets' but no sibling 'delete' button, presets can be made and switched, not removed"):format(v1.Name)))
        end

        local v4 = {gui = loadout, layer = resolveLayer(loadout), picker = v1}
        v4.normalpicker = v2 == true
        v4.list = v3
        v4.optemplate = template
        v4.focus = loadoutfocus
        v4.tooltip = loadouttooltip
        v4.tooltiplabel = loadouttooltip and loadouttooltip:FindFirstChild("lbl") or nil
        v4.presets = presets
        v4.presetlist = list
        v4.presettemplate = template_2
        v4.presetcreate = create
        v4.delete = delete
        v1.Visible = false
        template.Visible = false
        loadoutfocus.AnchorPoint = Vector2.new(0.5, 0.5)
        loadoutfocus.Visible = false

        if loadouttooltip then
            loadouttooltip.Visible = false
            local v5 = loadouttooltip:FindFirstChild("lbl")

            if v5 and v5:IsA("TextLabel") then
                v5.TextWrapped = true
                v5.TextYAlignment = Enum.TextYAlignment.Top
                v5.TextScaled = false
                v5.AutomaticSize = Enum.AutomaticSize.Y
                v5.Size = UDim2.new(v5.Size.X.Scale, v5.Size.X.Offset, 0, 0)
                loadouttooltip.AutomaticSize = Enum.AutomaticSize.Y
            end
        end

        if template_2 then
            template_2.Visible = false
        end

        if presets then
            presets.Visible = false
        end

        if delete then
            delete.Visible = false
        end

        return v4
    end

    return nil, "loadoutopts(.list.template) / loadoutfocus incomplete"
end

local function dockTooltip() -- Line: 660; upvalues: u188 (ref)
    local tooltip = u188 and u188.tooltip

    if not tooltip then
        return
    end

    local picker = if not u188.picker.Visible then
        if not u188.panel then
            u188.change
        else
            if not u188.panel.Visible then u188.change else u188.panel
    else
        u188.picker

    if not picker then
        return
    end

    local AbsolutePosition = u188.gui.AbsolutePosition
    tooltip.Position = UDim2.fromOffset(picker.AbsolutePosition.X - AbsolutePosition.X + picker.AbsoluteSize.X / 2, picker.AbsolutePosition.Y - AbsolutePosition.Y - tooltip.AbsoluteSize.Y / 2 - 8)
end

local function addTip(a1, a2, a3) -- Line: 685; upvalues: u188 (ref), dockTooltip (val)
    if u188 and u188.tooltip and u188.tooltiplabel then
        a1.Selectable = true

        local function show() -- Line: 692; upvalues: u188 (upval), a2 (val), dockTooltip (upval)
            u188.tooltiplabel.Text = a2
            dockTooltip()

            u188.tooltip.Visible = true
            local u8 = a2

            task.defer(function() -- Line: 698; upvalues: u188 (upval), u8 (val), dockTooltip (upval)
                if u188
                    and u188.tooltip
                    and u188.tooltip.Visible
                    and u188.tooltiplabel.Text == u8 then
                    dockTooltip()
                end
            end)
        end

        local function hide() -- Line: 704; upvalues: u188 (upval)
            u188.tooltip.Visible = false
        end

        table.insert(a3, (a1.MouseEnter:Connect(show)))
        table.insert(a3, (a1.MouseLeave:Connect(hide)))
        table.insert(a3, (a1.SelectionGained:Connect(show)))
        table.insert(a3, (a1.SelectionLost:Connect(hide)))
    end
end

local function pveItemsIn(a1) -- Line: 714; upvalues: ReplicatedStorage (val)
    local v1

    if type(a1) ~= "table" then
        return nil
    end

    local Loadouts = ReplicatedStorage:FindFirstChild("Loadouts")

    if not Loadouts then
        return nil
    end

    local v2 = nil

    for k, v in pairs(a1) do
        v1 = false

        if typeof(v) == "string" then
            v1 = Loadouts:FindFirstChild(v)
        end

        if v1 and v1:GetAttribute("PvE") then
            if not v2 or not table.find(v2, v1.Name) then
                v2 = v2 or {}
                table.insert(v2, v1.Name)
            end
        end
    end

    return v2
end

local function warnPvE(a1) -- Line: 733; upvalues: u125 (ref), u143 (ref)
    if u125 and u143 then
        u125.New(
            u143,
            a1,
            false,
            {TextColor3 = Color3.fromRGB(255, 200, 90)}
        )
    end
end

local function u269()
    -- Line: 739
    -- upvalues: u209 (ref), u210 (ref), u200 (val), u207 (val), u211 (ref), u212 (ref), u188 (ref), u198 (ref)
    u209 = nil
    u210 = nil
    _G.loadoutPickerShowing = false
    local v1 = u200

    for i = #v1, 1, -1 do
        v1[i]:Disconnect()

        v1[i] = nil
    end

    v1 = u207

    for j = #v1, 1, -1 do
        v1[j]:Destroy()

        v1[j] = nil
    end

    if u211 and u212 and u211.Parent then
        u211.BackgroundColor3 = u212
    end

    u211 = nil
    u212 = nil

    if u188 then
        u188.focus.Visible = false
        u188.picker.Visible = false

        if u188.tooltip then
            u188.tooltip.Visible = false
        end
    end

    u198 = u198 + 1
end

local function u270(a1, a2, a3, a4)
    -- Line: 760
    -- upvalues: u188 (ref), u209 (ref), u269 (ref), u210 (ref), u198 (ref), u211 (ref), u212 (ref), THEME (val)
    -- upvalues: u207 (val), ReplicatedStorage (val), u57 (val), seekerFor (val), u58 (val), addTip (val), u59 (val)
    -- upvalues: u200 (val), connectActivated (val), u125 (ref), u143 (ref), u221 (ref), warnPvE (val)
    -- upvalues: classifyItems (val)
    if not u188 then
        return
    end

    local key = a4

    if not key then
        key = a2.key
    end

    local v1 = a1 .. "|" .. key

    if u209 == v1 then
        u269()
        return
    end

    u269()

    u209 = v1
    u210 = key
    u198 = u198 + 1

    if a3 then
        u211 = a3
        u212 = a3.BackgroundColor3

        if THEME then
            a3.BackgroundColor3 = THEME.Value
        end
    end

    u188.focus.Visible = true
    u188.picker.Visible = true
    _G.loadoutPickerShowing = true

    for i, v in ipairs(u188.list:GetChildren()) do
        if v:IsA("GuiObject")
            and v ~= u188.optemplate
            and v.Name ~= "template"
            and v.Visible then
            v.Visible = false
        end
    end

    local function addOption(a1_2, a2_2)
        -- Line: 795
        -- upvalues: u188 (upval), u207 (upval), a2 (val), ReplicatedStorage (upval), u57 (upval), seekerFor (upval)
        -- upvalues: u58 (upval), addTip (upval), u59 (upval), u200 (upval), connectActivated (upval), u125 (upval)
        -- upvalues: u143 (upval), u221 (upval), a1 (val), key (val), warnPvE (upval), u269 (upval)
        local v1, v2, v3
        local v4 = u188.optemplate:Clone()

        table.insert(u207, v4)

        v4.Name = a1_2 and a1_2.Name or "empty"
        local icon = v4:FindFirstChild("icon")

        if icon then
            if not a1_2 then
                v1 = "rbxassetid://3944676352"
            else
                local Name_2 = a1_2.Name
                local type_2 = a2.type
                local Loadouts = Name_2 and ReplicatedStorage:FindFirstChild("Loadouts")
                v3 = Loadouts and Loadouts:FindFirstChild(Name_2)
                v2 = v3 and v3:GetAttribute("Icon")

                if typeof(v2) ~= "string" or v2 == "" then
                    v2 = u57[type_2]
                end

                v1 = v2 or "" or "rbxassetid://3944676352"
            end

            icon.Image = v1

            if a2_2 and icon:IsA("ImageLabel") then
                icon.ImageTransparency = 0.6
            end
        end

        local Name_3 = a1_2 and a1_2.Name or "Empty"
        local item = v4:FindFirstChild("item", true)

        if item then
            if item:IsA("TextLabel") or item:IsA("TextButton") or item:IsA("TextBox") then
                item.Text = Name_3 or ""
            end
        end

        local Attribute = a1_2 and a1_2:GetAttribute("MunitionType")
        local v5 = seekerFor(a1_2)
        local v6 = not (typeof(Attribute) ~= "string") and Attribute or ""

        if v5 then
            v1 = ("<font color=\"%*\">%*</font>"):format(u58[v5] or "rgb(220, 220, 220)", v5)
            v6 = not (v6 == "") and v6 .. " | " .. v1 or v1
        end

        v2 = a1_2 and tonumber((a1_2:GetAttribute("Tier")))

        if v2 then
            v3 = ("<font color=\"rgb(255, 200, 90)\">T%*</font>"):format(v2)
            v6 = not (v6 == "") and v6 .. " | " .. v3 or v3
        end

        if a1_2 and a1_2:GetAttribute("PvE") then
            v6 = not (v6 == "") and v6 .. " | <font color=\"rgb(120, 205, 120)\">PvE only</font>"
                or "<font color=\"rgb(120, 205, 120)\">PvE only</font>"
        end

        local type_3 = v4:FindFirstChild("type", true)

        if type_3 then
            if type_3:IsA("TextLabel") or type_3:IsA("TextButton") or type_3:IsA("TextBox") then
                type_3.RichText = true
            end
        end

        if type_3 then
            if type_3:IsA("TextLabel") or type_3:IsA("TextButton") or type_3:IsA("TextBox") then
                type_3.Text = v6 or ""
            end
        end

        v4.Visible = true
        v4.Parent = u188.list

        if not u188.normalpicker then
            v3 = addTip
            v2 = v5 and u59[v5]

            v3(v4, if v2 then ("%*\n\n%*\n%*\n\n%*"):format(Name_3, v2.title, v2.homes, v2.quality) else Name_3, u200)
        end

        table.insert(
            u200,
            (connectActivated(
                v4,
                function()
                    -- Line: 844
                    -- upvalues: a2_2 (val), u125 (upval), u143 (upval), a1_2 (val), u221 (upval), a1 (upval)
                    -- upvalues: key (upval), warnPvE (upval), u269 (upval)
                    if a2_2 then
                        if u125 and u143 then
                            u125.New(
                                u143,
                                ("This pylon can't support %*!"):format(a1_2.Name),
                                false,
                                {TextColor3 = Color3.fromRGB(255, 82, 47)}
                            )
                        end

                        return
                    end

                    local v1 = u221
                    local Name_2 = a1_2 and a1_2.Name or false

                    v1("assign", a1, key, Name_2)

                    if a1_2 and a1_2:GetAttribute("PvE") then
                        warnPvE((("%* is PvE only. It will not work in battles!"):format(a1_2.Name)))
                    end

                    u269()
                end
            ))
        )
    end

    local v2, v3, v4 = classifyItems(a2.att)

    addOption(nil, false)

    for i2, i3 in ipairs(v2) do
        addOption(i3, false)
    end

    for i4, j in ipairs(v3) do
        addOption(j, true)
    end

    if #v2 == 0 then
        if v4 ~= 0 then
            warn((("[heliloadout garage] pylon %*: 0 of %* loadout items eligible, an item needs its PrimaryPart named '%*' (with an Attachment inside) and a numeric Mass <= MaxLoad (%*)"):format(key, v4, a2.type, (tostring((a2.att:GetAttribute("MaxLoad")))))))
        else
            warn("[heliloadout garage] picker: ReplicatedStorage.Loadouts is missing or empty, nothing to offer")
        end
    end

    local Frame = Instance.new("Frame")
    table.insert(u207, Frame)

    Frame.Name = "spacer"
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Size = UDim2.new(1, 0, 0, 6)
    Frame.LayoutOrder = 1000000
    Frame.Parent = u188.list
end

local function u289()
    -- Line: 895
    -- upvalues: u188 (ref), u206 (val), u190 (ref), u192 (ref), ReplicatedStorage (val), u57 (val), addTip (val)
    -- upvalues: u199 (val)
    if u188 and u188.changelist and u188.changetemplate then
        local Loadouts, icon, type_2, v1, v2, v3, v4, v5
        u188.changetemplate.Visible = false
        local v6 = u206

        for i = #v6, 1, -1 do
            v6[i]:Destroy()

            v6[i] = nil
        end

        v6 = u190 and u190.sets and u190.sets[tonumber(u190.active) or 1] or nil

        for i2, v in ipairs(u192) do
            v4 = u188.changetemplate:Clone()
            table.insert(u206, v4)

            v4.Name = v.key
            v5 = v6 and v6[v.key]
            icon = v4:FindFirstChild("icon")

            if icon then
                type_2 = v.type

                if not v5 then
                    v1 = ""
                else
                    Loadouts = v5 and ReplicatedStorage:FindFirstChild("Loadouts")
                    v3 = Loadouts and Loadouts:FindFirstChild(v5)
                    v2 = v3 and v3:GetAttribute("Icon")

                    if typeof(v2) ~= "string" or v2 == "" then
                        v2 = u57[type_2]
                    end

                    v1 = v2 or "" or ""
                end

                icon.Image = not (v1 == "") and v1 or "rbxassetid://4335485422"
            end

            v4.Visible = true
            v4.Parent = u188.changelist

            addTip(v4, v5 or "Empty", u199)
        end
    end
end

local function u290()
    -- Line: 921
    -- upvalues: u188 (ref), u205 (val), u190 (ref), ReplicatedStorage (val), u57 (val), addTip (val), u199 (val)
    -- upvalues: connectActivated (val), u270 (ref), hardpointsFor (val), u192 (ref), u221 (ref), pveItemsIn (val)
    -- upvalues: warnPvE (val)
    if u188 and u188.options and u188.rowtemplate then
        local UIStroke, id, mirror, remove, v1, v2
        local v3 = u205

        for i = #v3, 1, -1 do
            v3[i]:Destroy()

            v3[i] = nil
        end

        if not u190 then
            return
        end

        local _ipairs = ipairs
        local sets = u190.sets or {}

        for i2, v in _ipairs(sets) do
            v1 = u188.rowtemplate:Clone()
            table.insert(u205, v1)

            v1.Name = "loadout" .. i2
            id = v1:FindFirstChild("id")
            v2 = tostring(i2)

            if id then
                if id:IsA("TextLabel") or id:IsA("TextButton") or id:IsA("TextBox") then
                    id.Text = v2 or ""
                end
            end

            UIStroke = v1:FindFirstChildWhichIsA("UIStroke")

            if UIStroke then
                UIStroke.Enabled = i2 == (tonumber(u190.active) or 1)
            end

            local list = v1:FindFirstChild("list")
            local template = list

            if template then
                template = list:FindFirstChild("template")
            end

            if template then
                template.Visible = false

                local function addSlot(a1, a2, a3, a4)
                    -- Line: 948
                    -- upvalues: template (val), v (val), ReplicatedStorage (upval), u57 (upval), list (val)
                    -- upvalues: addTip (upval), u199 (upval), connectActivated (upval), u270 (upval), i2 (val)
                    -- upvalues: hardpointsFor (upval), addSlot (val)
                    local u7 = template:Clone()
                    u7.Name = a2
                    local v1 = v[a2]
                    local icon = u7:FindFirstChild("icon")

                    if icon then
                        local v2
                        local type_2 = a1.type

                        if not v1 then
                            v2 = ""
                        else
                            local Loadouts = v1 and ReplicatedStorage:FindFirstChild("Loadouts")
                            local v3 = Loadouts and Loadouts:FindFirstChild(v1)
                            local v4 = v3 and v3:GetAttribute("Icon")

                            if typeof(v4) ~= "string" or v4 == "" then
                                v4 = u57[type_2]
                            end

                            v2 = v4 or "" or ""
                        end

                        icon.Image = not (v2 == "") and v2 or "rbxassetid://4335485422"
                    end

                    u7.Visible = true
                    u7.Parent = list
                    local v5 = addTip

                    v5(u7, v1 or a3 and "Empty (" .. a1.key .. ")" or "Empty", u199)

                    table.insert(
                        u199,
                        (connectActivated(
                            u7,
                            function()
                                -- Line: 963
                                -- upvalues: u270 (upval), i2 (upval), a1 (val), u7 (val), a3 (val), a2 (val)
                                u270(i2, a1, u7, a3 and a2 or nil)
                            end
                        ))
                    )

                    if v1 and a4 < 8 then
                        local Loadouts_2 = ReplicatedStorage:FindFirstChild("Loadouts")
                        v5 = Loadouts_2 and Loadouts_2:FindFirstChild(v1)

                        if v5 then
                            local PrimaryPart = v5:IsA("Model") and v5.PrimaryPart

                            if if not PrimaryPart then
                                nil
                            else
                                if PrimaryPart.Name ~= "Pylon" then
                                    nil
                                else
                                    if not PrimaryPart:FindFirstChildWhichIsA("Attachment") then
                                        nil
                                    else
                                        PrimaryPart then
                                local v6

                                for i, i3 in ipairs(
                                    (hardpointsFor({{base = 0, model = v5}}))
                                ) do
                                    v6 = a2 .. "." .. i3.key
                                    addSlot(i3, v6, true, a4 + 1)
                                end
                            end
                        end
                    end
                end

                for i3, j in ipairs(u192) do
                    addSlot(j, j.key, false, 0)
                end
            end

            remove = v1:FindFirstChild("remove")

            if remove and remove:IsA("GuiButton") then
                table.insert(
                    u199,
                    (connectActivated(
                        remove,
                        function() -- Line: 988; upvalues: u221 (upval), i2 (val)
                            u221("remove", i2)
                        end
                    ))
                )
            end

            mirror = v1:FindFirstChild("mirror")

            if mirror and mirror:IsA("GuiButton") then
                table.insert(
                    u199,
                    (connectActivated(
                        mirror,
                        function() -- Line: 998; upvalues: u221 (upval), i2 (val)
                            u221("mirror", i2)
                        end
                    ))
                )
            end

            v1.Visible = true
            v1.Parent = u188.options

            table.insert(
                u199,
                (connectActivated(
                    v1,
                    function()
                        -- Line: 1008
                        -- upvalues: u221 (upval), i2 (val), pveItemsIn (upval), v (val), warnPvE (upval)
                        u221("select", i2)

                        if pveItemsIn(v) then
                            warnPvE("This loadout has PvE only weapons. It will not work in battles!")
                        end
                    end
                ))
            )
        end
    end
end

local function presetIndex() -- Line: 1019; upvalues: u190 (ref)
    local sets = u190 and u190.sets
    local v1 = sets and #sets or 0
    local v2 = tonumber(u190 and u190.active) or 0

    return v2 >= 1 and v2 <= v1 and v2 or 0
end

local function keyLiveInSet(a1, a2) -- Line: 1026
    if not a2 then
        return false
    end

    local v1 = nil

    for i in a1:gmatch("([^%.]+)") do
        if not v1 then
            v1 = i
        else
            if not a2[v1] then
                return false
            end

            v1 = v1 .. "." .. i
        end
    end

    return true
end

local function reopenPicker(a1)
    -- Line: 1045
    -- upvalues: u188 (ref), u189 (ref), u190 (ref), keyLiveInSet (val), u194 (ref), u222 (ref), u193 (val), u270 (ref)
    if a1 and u188 and u189 then
        local sets = u190 and u190.sets
        local v1 = sets and #sets or 0
        local v2 = tonumber(u190 and u190.active) or 0
        local v3 = v2 >= 1 and v2 <= v1 and v2 or 0

        if v3 ~= 0 then
            v2 = keyLiveInSet
            local v4 = u190 and u190.sets and u190.sets[tonumber(u190.active) or 1]
                or nil

            if v2(a1, v4) then
                if u194 then
                    u222()
                end

                v2 = u193[a1]

                if v2 and v2.hp then
                    u270(v3, v2.hp, v2.btn, v2.sub and a1 or nil)
                end
            end
        end
    end
end

local function selectPreset(a1)
    -- Line: 1065
    -- upvalues: u190 (ref), u210 (ref), u221 (ref), reopenPicker (val), pveItemsIn (val), warnPvE (val)
    local sets = u190 and u190.sets
    local v1 = sets and #sets or 0
    local v2 = tonumber(u190 and u190.active) or 0

    if (v2 >= 1 and v2 <= v1 and v2 or 0) == a1 then
        return
    end

    local u26 = u210
    u221(
        "select",
        a1,
        nil,
        nil,
        function() -- Line: 1071; upvalues: reopenPicker (upval), u26 (val)
            reopenPicker(u26)
        end
    )

    v2 = pveItemsIn(u190 and u190.sets and u190.sets[a1])

    if v2 then
        warnPvE((("This loadout has PvE-only weapons (%*). They won't mount in battles!"):format((table.concat(v2, ", ")))))
    end
end

local function createPreset() -- Line: 1080; upvalues: u210 (ref), u221 (ref), reopenPicker (val)
    local u0 = u210
    u221(
        "create",
        nil,
        nil,
        nil,
        function() -- Line: 1082; upvalues: reopenPicker (upval), u0 (val)
            reopenPicker(u0)
        end
    )
end

local function removePreset() -- Line: 1087; upvalues: u190 (ref), u210 (ref), u221 (ref), reopenPicker (val)
    local sets = u190 and u190.sets
    local v1 = sets and #sets or 0
    local v2 = tonumber(u190 and u190.active) or 0
    local v3 = v2 >= 1 and v2 <= v1 and v2 or 0

    if v3 == 0 then
        return
    end

    local u19 = u210
    u221(
        "remove",
        v3,
        nil,
        nil,
        function() -- Line: 1094; upvalues: reopenPicker (upval), u19 (val)
            reopenPicker(u19)
        end
    )
end

local u297 = {docked = false}

function u297.state() -- Line: 1103; upvalues: u190 (ref), u196 (ref)
    local sets = u190 and u190.sets
    local v1 = u196
    local v2 = sets and #sets or 0
    local sets_2 = u190 and u190.sets
    local v3 = sets_2 and #sets_2 or 0
    local v4 = tonumber(u190 and u190.active) or 0

    return v1, v2, v4 >= 1 and v4 <= v3 and v4 or 0
end

function u297.select(a1) -- Line: 1108; upvalues: u188 (ref), u196 (ref), selectPreset (val)
    if u188 and u196 then
        selectPreset(a1)
    end
end

function u297.create() -- Line: 1114; upvalues: u188 (ref), u196 (ref), u210 (ref), u221 (ref), reopenPicker (val)
    if u188 and u196 then
        local u2 = u210
        u221(
            "create",
            nil,
            nil,
            nil,
            function() -- Line: 1082; upvalues: reopenPicker (upval), u2 (val)
                reopenPicker(u2)
            end
        )
    end
end

function u297.remove()
    -- Line: 1120
    -- upvalues: u188 (ref), u196 (ref), u190 (ref), u210 (ref), u221 (ref), reopenPicker (val)
    if u188 and u196 then
        local sets = u190 and u190.sets
        local v1 = sets and #sets or 0
        local v2 = tonumber(u190 and u190.active) or 0
        local v3 = v2 >= 1 and v2 <= v1 and v2 or 0

        if v3 == 0 then
            return
        end

        local u21 = u210
        u221(
            "remove",
            v3,
            nil,
            nil,
            function() -- Line: 1094; upvalues: reopenPicker (upval), u21 (val)
                reopenPicker(u21)
            end
        )
    end
end

function u297.revision() -- Line: 1126; upvalues: u198 (ref)
    return u198
end

function u297.editing() -- Line: 1130; upvalues: u210 (ref)
    return u210
end

local function walkSlots(a1, a2) -- Line: 1134; upvalues: ReplicatedStorage (val), hardpointsFor (val), u192 (ref)
    local walk
    local Loadouts = ReplicatedStorage:FindFirstChild("Loadouts")

    function walk(a1_2, a2_2, a3)
        -- Line: 1136
        -- upvalues: a1 (val), a2 (val), Loadouts (val), hardpointsFor (upval), walk (val)
        local v1 = a1 and a1[a2_2]

        if typeof(v1) ~= "string" then
            v1 = nil
        end

        if a2(a1_2, a2_2, a3, v1) then
            return true
        end

        if v1 and a3 < 8 then
            local v2 = Loadouts and Loadouts:FindFirstChild(v1)

            if v2 then
                local PrimaryPart = v2:IsA("Model") and v2.PrimaryPart

                if if not PrimaryPart then
                    nil
                else
                    if PrimaryPart.Name ~= "Pylon" then
                        nil
                    else
                        if not PrimaryPart:FindFirstChildWhichIsA("Attachment") then nil else PrimaryPart then
                    local v3

                    for i, v in ipairs(
                        (hardpointsFor({{base = 0, model = v2}}))
                    ) do
                        v3 = a2_2 .. "." .. v.key

                        if walk(v, v3, a3 + 1) then
                            return true
                        end
                    end
                end
            end
        end

        return false
    end

    for i, v in ipairs(u192) do
        if walk(v, v.key, 0) then
            return
        end
    end
end

function u297.slots(a1) -- Line: 1163; upvalues: u190 (ref), walkSlots (val), ReplicatedStorage (val), u57 (val)
    local v1
    local sets = u190 and u190.sets

    if not sets then
        v1 = nil
    else
        local v2 = a1

        if not v2 then
            local sets_2 = u190 and u190.sets
            local v3 = sets_2 and #sets_2 or 0
            local v4 = tonumber(u190 and u190.active) or 0
            v2 = v4 >= 1 and v4 <= v3 and v4 or 0
        end

        v1 = sets[v2] or nil
    end

    local u34 = {}
    walkSlots(
        v1,
        function(a1, a2, a3, a4) -- Line: 1167; upvalues: u34 (val), ReplicatedStorage (upval), u57 (upval)
            local v1
            local v2 = {key = a2, label = a1.key:gsub("#", " "), type = a1.type, assigned = a4}
            local type_2 = a1.type

            if not a4 then
                v1 = ""
            else
                local Loadouts = a4 and ReplicatedStorage:FindFirstChild("Loadouts")
                local v3 = Loadouts and Loadouts:FindFirstChild(a4)
                local v4 = v3 and v3:GetAttribute("Icon")

                if typeof(v4) ~= "string" or v4 == "" then
                    v4 = u57[type_2]
                end

                v1 = v4 or "" or ""
            end

            v2.icon = not (v1 == "") and v1 or "rbxassetid://4335485422"
            v2.depth = a3

            table.insert(u34, v2)

            return false
        end
    )

    return u34
end

function u297.edit(a1)
    -- Line: 1181
    -- upvalues: u188 (ref), u196 (ref), u189 (ref), u194 (ref), u222 (ref), u193 (val), u219 (ref), u190 (ref)
    -- upvalues: u210 (ref), u269 (ref), walkSlots (val), u270 (ref)
    if u188 and u196 and u189 then
        if u194 then
            u222()
        end

        local v1 = u193[a1]

        if v1 and v1.hp then
            u219(v1)
            return
        end

        local sets = u190 and u190.sets
        local v2 = sets and #sets or 0
        local v3 = tonumber(u190 and u190.active) or 0
        v1 = v3 >= 1 and v3 <= v2 and v3 or 0

        if v1 == 0 then
            return
        end

        if u210 == a1 then
            u269()
            return
        end

        local u43 = nil
        v2 = walkSlots

        v2(
            u190 and u190.sets and u190.sets[tonumber(u190.active) or 1] or nil,
            function(a1_2, a2) -- Line: 1202; upvalues: a1 (val), u43 (ref)
                if a2 ~= a1 then
                    return false
                end

                u43 = a1_2

                return true
            end
        )

        if u43 then
            v2 = u270
            local v4 = not (u43.key == a1) and a1 or nil

            v2(v1, u43, nil, v4)
        end
    end
end

shared.loadoutpresets = u297

local function applyPresetsUI() -- Line: 1216; upvalues: u188 (ref), u196 (ref), u297 (val), u197 (ref)
    if not u188 then
        return
    end

    local v1 = u196 and not u297.docked

    if u188.presets and u188.presets.Visible ~= v1 then
        u188.presets.Visible = v1
    end

    if u188.delete then
        local v2 = v1 and u197

        if u188.delete.Visible ~= v2 then
            u188.delete.Visible = v2
        end
    end
end

local function u309()
    -- Line: 1234
    -- upvalues: u188 (ref), u208 (val), u190 (ref), u197 (ref), u196 (ref), u297 (val), THEME (val), u74 (val)
    -- upvalues: u199 (val), connectActivated (val), selectPreset (val)
    if u188 and u188.presetlist and u188.presettemplate then
        local id, v1, v2, v3
        u188.presettemplate.Visible = false
        local v4 = u208

        for i = #v4, 1, -1 do
            v4[i]:Destroy()

            v4[i] = nil
        end

        local sets = u190 and u190.sets
        local v5 = sets and #sets or 0
        local v6 = tonumber(u190 and u190.active) or 0
        v4 = v6 >= 1 and v6 <= v5 and v6 or 0
        u197 = v4 > 0

        if u188 then
            v6 = u196 and not u297.docked

            if u188.presets and u188.presets.Visible ~= v6 then
                u188.presets.Visible = v6
            end

            if u188.delete then
                v5 = v6 and u197

                if u188.delete.Visible ~= v5 then
                    u188.delete.Visible = v5
                end
            end
        end

        local _ipairs = ipairs

        for i2 in _ipairs(
            u190 and u190.sets or {}
        ) do
            v1 = u188.presettemplate:Clone()
            table.insert(u208, v1)

            v1.Name = "preset" .. i2
            v1.LayoutOrder = i2
            v2 = tostring(i2)

            if v1 then
                if v1:IsA("TextLabel") or v1:IsA("TextButton") or v1:IsA("TextBox") then
                    v1.Text = v2 or ""
                end
            end

            id = v1:FindFirstChild("id", true)
            v3 = tostring(i2)

            if id then
                if id:IsA("TextLabel") or id:IsA("TextButton") or id:IsA("TextBox") then
                    id.Text = v3 or ""
                end
            end

            v1.BackgroundColor3 = not (i2 ~= v4) and THEME and THEME.Value or u74
            v1.Visible = true
            v1.Parent = u188.presetlist

            table.insert(
                u199,
                (connectActivated(
                    v1,
                    function() -- Line: 1261; upvalues: selectPreset (upval), i2 (val)
                        selectPreset(i2)
                    end
                ))
            )
        end
    end
end

local u317 = 0

local function fireNode(a1) -- Line: 1270; upvalues: u317 (ref), u219 (ref)
    if os.clock() - u317 < 0.2 then
        return
    end

    u317 = os.clock()
    u219(a1)
end

local function releaseNode(a1) -- Line: 1278
    a1.click.Disconnect()
    a1.btn:Destroy()
end

local function releaseAllNodes() -- Line: 1283; upvalues: u193 (val)
    for k, v in pairs(u193) do
        v.click.Disconnect()
        v.btn:Destroy()
    end

    table.clear(u193)
end

local function nodeBaseSize() -- Line: 1290; upvalues: heliloadouttemplate (ref)
    local Attribute = heliloadouttemplate:GetAttribute(if _G.PLATFORM ~= "mobile" then "pc" else "mobile")
    return not (typeof(Attribute) ~= "UDim2") and Attribute or heliloadouttemplate.Size
end

local function createNode(a1, a2)
    -- Line: 1295
    -- upvalues: heliloadouttemplate (ref), stripScaleAttributes (val), THEME_ALT (val), connectActivated (val)
    -- upvalues: u193 (val), u317 (ref), u219 (ref), u188 (ref)
    local v1
    local v2 = heliloadouttemplate:Clone()
    v2.Name = "pylon_" .. a1
    local Attribute = heliloadouttemplate:GetAttribute(if _G.PLATFORM ~= "mobile" then "pc" else "mobile")
    local Size = not (typeof(Attribute) ~= "UDim2") and Attribute or heliloadouttemplate.Size

    stripScaleAttributes(v2)

    for i, v in ipairs(v2:GetDescendants()) do
        stripScaleAttributes(v)
    end

    v2.Size = UDim2.new(Size.X.Scale * (if not a2 then 0.6 else 0.4), Size.X.Offset * v1, Size.Y.Scale * v1, Size.Y.Offset * v1)
    v2.AnchorPoint = Vector2.new(0.5, 0.5)
    v2.Visible = false

    if THEME_ALT then
        v2.BackgroundColor3 = THEME_ALT.Value
    end

    local icon = v2:FindFirstChild("icon")
    v1 = icon and icon:IsA("ImageLabel") and icon or nil
    local u89 = {
        shown = false,
        key = a1,
        btn = v2,
        icon = v1,
        sub = a2,
        basebg = v2.BackgroundTransparency,
    }
    u89.baseicon = v1 and v1.ImageTransparency or nil
    u89.click = connectActivated(
        v2,
        function() -- Line: 1323; upvalues: u193 (upval), a1 (val), u89 (val), u317 (upval), u219 (upval)
            if u193[a1] == u89 then
                if os.clock() - u317 < 0.2 then
                    return
                end

                u317 = os.clock()
                u219(u89)
            end
        end
    )
    u193[a1] = u89
    v2.Parent = u188.layer

    return u89
end

local function acquireNode(a1, a2) -- Line: 1334; upvalues: u193 (val), u188 (ref), createNode (val)
    local v1 = u193[a1]

    if v1 then
        if v1.btn.Parent == u188.layer and v1.sub == a2 then
            return v1
        end

        u193[a1] = nil
        v1.click.Disconnect()
        v1.btn:Destroy()
    end

    return (createNode(a1, a2))
end

local function u333(a1) -- Line: 1346; upvalues: u190 (ref), u193 (val), ReplicatedStorage (val), u57 (val)
    local Loadouts, hp, v1, v2, v3, v4, v5
    local v6 = a1
        or u190 and u190.sets and u190.sets[tonumber(u190.active) or 1] or nil

    for k, v in pairs(u193) do
        v3 = v6 and v6[k]

        if v.icon then
            hp = v.hp and v.hp.type

            if not v3 then
                v5 = ""
            else
                Loadouts = v3 and ReplicatedStorage:FindFirstChild("Loadouts")
                v2 = Loadouts and Loadouts:FindFirstChild(v3)
                v1 = v2 and v2:GetAttribute("Icon")

                if typeof(v1) ~= "string" or v1 == "" then
                    v1 = u57[hp]
                end

                v5 = v1 or "" or ""
            end

            v4 = not (v5 == "") and v5 or "rbxassetid://4335485422"

            if v.iconid ~= v4 then
                v.iconid = v4
                v.icon.Image = v4
            end
        elseif v.btn:IsA("TextButton") then
            v4 = v3 or "+"

            if v.btn.Text ~= v4 then
                v.btn.Text = v4
            end
        end
    end
end

function u222()
    -- Line: 1365
    -- upvalues: u194 (ref), u188 (ref), heliloadouttemplate (ref), u191 (ref), u193 (val), chassisModules (val)
    -- upvalues: u192 (ref), hardpointsFor (val), u190 (ref), createNode (val), u333 (ref), u198 (ref)
    u194 = false

    if u188 and heliloadouttemplate and u191 then
        local v1 = u191

        if v1:IsDescendantOf(workspace) then
            local Attribute, u51, walk
            v1 = u191 and u191:IsDescendantOf(workspace) and chassisModules(u191)
            u192 = v1 and hardpointsFor(v1) or {}
            local u24 = {}

            for i, v in ipairs(u191:GetDescendants()) do
                if v:IsA("Model") and v:GetAttribute("loadoutweapon") then
                    Attribute = v:GetAttribute("hardpoint")

                    if typeof(Attribute) == "string" then
                        u24[Attribute] = v
                    end
                end
            end

            if not u190 or not u190.sets then
                u51 = nil
            else
                u51 = u190.sets[tonumber(u190.active) or 1]

                if not u51 then
                    u51 = nil
                end
            end

            local u52 = {}

            function walk(a1, a2, a3, a4)
                -- Line: 1388
                -- upvalues: u52 (val), u193 (upval), u188 (upval), createNode (upval), u24 (val), u51 (val)
                -- upvalues: hardpointsFor (upval), walk (val)
                local v1
                u52[a2] = true
                local v2 = u193[a2]

                if not v2 then
                    v1 = createNode(a2, a3)
                elseif v2.btn.Parent ~= u188.layer or v2.sub ~= a3 then
                    u193[a2] = nil
                    v2.click.Disconnect()
                    v2.btn:Destroy()

                    v1 = createNode(a2, a3)
                else
                    v1 = v2
                end

                v1.hp = a1
                v1.mounted = u24[a2]

                if a4 < 8 and a1.type == "Pylon" and v1.mounted and u51 and u51[a2] then
                    local v3

                    for i, v in ipairs(
                        (hardpointsFor({{base = 0, model = v1.mounted}}))
                    ) do
                        v3 = a2 .. "." .. v.key
                        walk(v, v3, true, a4 + 1)
                    end
                end
            end

            for i2, i3 in ipairs(u192) do
                walk(i3, i3.key, false, 0)
            end

            for k, j in pairs(u193) do
                if not u52[k] then
                    u193[k] = nil
                    j.click.Disconnect()
                    j.btn:Destroy()
                end
            end

            u333(u51)

            u198 = u198 + 1

            return
        end
    end

    for k2, k3 in pairs(u193) do
        k3.click.Disconnect()
        k3.btn:Destroy()
    end

    table.clear(u193)
end

function u219(a1)
    -- Line: 1417
    -- upvalues: u210 (ref), u269 (ref), HeliLoadout (val), u189 (ref), u190 (ref), u220 (ref), u188 (ref), u193 (val)
    -- upvalues: u270 (ref)
    if u210 == a1.key then
        u269()
        return
    end

    if not HeliLoadout then
        warn("[heliloadout garage] pylon click ignored: ReplicatedStorage.HeliLoadout is missing")
        return
    end

    if not u189 then
        warn("[heliloadout garage] pylon click ignored: no vehicle is bound")
        return
    end

    local u13 = u189
    local key = a1.key

    task.spawn(function()
        -- Line: 1434
        -- upvalues: HeliLoadout (upval), u13 (val), u189 (upval), u190 (upval), u220 (upval), u188 (upval)
        -- upvalues: u193 (upval), key (val), u270 (upval)
        local success, err = pcall(function() -- Line: 1435; upvalues: HeliLoadout (upval), u13 (upval)
            local v1 = HeliLoadout:InvokeServer("get", u13)

            if v1 and (tonumber(v1.active) or 0) == 0 then
                v1 = HeliLoadout:InvokeServer("create", u13)
            end

            return v1
        end)

        if not success then
            warn((("[heliloadout garage] pylon click errored: %*"):format(err)))
            return
        end

        if not err then
            local v1 = u13
            warn((("[heliloadout garage] server rejected the loadout for %*"):format(v1)))

            return
        end

        if u189 ~= u13 then
            return
        end

        u190 = err
        u220()

        if u188 and u188.panel then
            u188.panel.Visible = false
        end

        local v2 = u193[key]

        if v2 and v2.hp then
            local v3 = u270
            local hp = v2.hp
            local btn = v2.btn
            local v4 = v2.sub and key or nil

            v3(tonumber(err.active) or 1, hp, btn, v4)
        end
    end)
end

function u221(a1, a2, a3, a4, a5) -- Line: 1469; upvalues: HeliLoadout (val), u189 (ref), u190 (ref), u220 (ref)
    if not HeliLoadout then
        warn((("[heliloadout garage] cannot %*: ReplicatedStorage.HeliLoadout is missing"):format(a1)))
        return
    end

    if not u189 then
        return
    end

    local u14 = u189
    task.spawn(function()
        -- Line: 1479
        -- upvalues: HeliLoadout (upval), a1 (val), u14 (val), a2 (val), a3 (val), a4 (val), u189 (upval), u190 (upval)
        -- upvalues: u220 (upval), a5 (val)
        local success, err = pcall(function()
            -- Line: 1480
            -- upvalues: HeliLoadout (upval), a1 (upval), u14 (upval), a2 (upval), a3 (upval), a4 (upval)
            return HeliLoadout:InvokeServer(a1, u14, a2, a3, a4)
        end)

        if u189 ~= u14 then
            return
        end

        if not success then
            local v1 = a1
            warn((("[heliloadout garage] %* errored: %*"):format(v1, err)))

            return
        end

        if not err then
            local v2 = u14
            warn((("[heliloadout garage] server rejected %* for %*"):format(a1, v2)))

            return
        end

        u190 = err
        u220()

        if a5 then
            a5()
        end
    end)
end

function u220()
    -- Line: 1501
    -- upvalues: u269 (ref), u199 (val), u191 (ref), chassisModules (val), u192 (ref), hardpointsFor (val), u289 (ref)
    -- upvalues: u290 (ref), u309 (ref), u194 (ref), u198 (ref)
    u269()

    local v1 = u199

    for i = #v1, 1, -1 do
        v1[i]:Disconnect()

        v1[i] = nil
    end

    v1 = u191 and u191:IsDescendantOf(workspace) and chassisModules(u191)
    u192 = v1 and hardpointsFor(v1) or {}

    u289()
    u290()
    u309()

    u194 = true
    u198 = u198 + 1
end

local function unwatchChassis() -- Line: 1512; upvalues: u203 (val), u204 (val)
    local v1 = u203

    for i = #v1, 1, -1 do
        v1[i]:Disconnect()

        v1[i] = nil
    end

    for k, v in pairs(u204) do
        v:Disconnect()

        u204[k] = nil
    end
end

local function watchMount(a1) -- Line: 1520; upvalues: u204 (val), markNodesDirty (val)
    if u204[a1] then
        return
    end

    u204[a1] = ((a1:GetAttributeChangedSignal("hardpoint")):Connect(markNodesDirty))
end

local function watchChassis(a1)
    -- Line: 1527
    -- upvalues: u203 (val), u204 (val), markNodesDirty (val), u194 (ref), u45 (val), u191 (ref), chassisKey (val)
    -- upvalues: u189 (ref), u228 (ref)
    local AttributeChangedSignal, v1
    table.insert(
        u203,
        (a1.DescendantAdded:Connect(function(a1)
            -- Line: 1530
            -- upvalues: u204 (upval), markNodesDirty (upval), u194 (upval), u45 (upval)
            if a1:IsA("Model") then
                if not u204[a1] then
                    u204[a1] = ((a1:GetAttributeChangedSignal("hardpoint")):Connect(markNodesDirty))
                end

                u194 = true

                return
            end

            if a1:IsA("Attachment") and u45[a1.Name] then
                u194 = true
            end
        end))
    )

    table.insert(
        u203,
        (a1.DescendantRemoving:Connect(function(a1) -- Line: 1541; upvalues: u204 (upval), u194 (upval), u45 (upval)
            if not a1:IsA("Model") then
                if a1:IsA("Attachment") and u45[a1.Name] then
                    u194 = true
                end

                return
            end

            local v1 = u204[a1]

            if v1 then
                v1:Disconnect()

                u204[a1] = nil
            end

            if not a1:GetAttribute("loadoutweapon") then
                return
            end

            u194 = true
        end))
    )

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("Model") and not u204[v] then
            v1 = u204
            AttributeChangedSignal = v:GetAttributeChangedSignal("hardpoint")
            v1[v] = (AttributeChangedSignal:Connect(markNodesDirty))
        end
    end

    for i2, i3 in ipairs({"HullStr", "TurretStr"}) do
        v1 = a1:FindFirstChild(i3)

        if v1 and v1:IsA("StringValue") then
            table.insert(
                u203,
                ((v1:GetPropertyChangedSignal("Value")):Connect(function()
                    -- Line: 1568
                    -- upvalues: u191 (upval), a1 (val), chassisKey (upval), u189 (upval), u228 (upval)
                    if u191 == a1 and (chassisKey(a1)) ~= u189 then
                        u228()
                    end
                end))
            )
        end
    end
end

local function u348()
    -- Line: 1578
    -- upvalues: u203 (val), u204 (val), u191 (ref), u192 (ref), u189 (ref), u190 (ref), u269 (ref), u199 (val)
    -- upvalues: u205 (val), u206 (val), u208 (val), u193 (val), u197 (ref), u188 (ref), u196 (ref), u297 (val)
    -- upvalues: u198 (ref)
    local v1 = u203

    for i = #v1, 1, -1 do
        v1[i]:Disconnect()

        v1[i] = nil
    end

    for k, v in pairs(u204) do
        v:Disconnect()

        u204[k] = nil
    end

    u191 = nil
    u192 = {}
    u189 = nil
    u190 = nil

    u269()

    v1 = u199

    for j = #v1, 1, -1 do
        v1[j]:Disconnect()

        v1[j] = nil
    end

    v1 = u205

    for k2 = #v1, 1, -1 do
        v1[k2]:Destroy()

        v1[k2] = nil
    end

    v1 = u206

    for n = #v1, 1, -1 do
        v1[n]:Destroy()

        v1[n] = nil
    end

    v1 = u208

    for m = #v1, 1, -1 do
        v1[m]:Destroy()

        v1[m] = nil
    end

    for k3, i5 in pairs(u193) do
        i5.click.Disconnect()
        i5.btn:Destroy()
    end

    table.clear(u193)

    u197 = false

    if u188 then
        v1 = u196 and not u297.docked

        if u188.presets and u188.presets.Visible ~= v1 then
            u188.presets.Visible = v1
        end

        if u188.delete then
            local v2 = v1 and u197

            if u188.delete.Visible ~= v2 then
                u188.delete.Visible = v2
            end
        end
    end

    u198 = u198 + 1

    if u188 then
        if u188.panel then
            u188.panel.Visible = false
        end

        if not u188 then
            return
        end

        local change = u188.change

        if change and change.Parent and change.Visible ~= false then
            change.Visible = false
        end

        local panel = u188.panel

        if panel and panel.Parent and panel.Visible then
            panel.Visible = false
        end
    end
end

local function warnNoHardpoints(a1, a2)
    -- Line: 1604
    -- upvalues: u215 (val), chassisModules (val), u45 (val), insideMountedItem (val)
    if a1 and not u215[a1] then
        u215[a1] = true
        local v1 = chassisModules(a2) or {{base = 0, model = a2}}
        local v2 = false
        local v3, v4 = a2, a1

        for i, v in ipairs(v1) do
            for i2, i3 in ipairs(v.model:GetDescendants()) do
                if i3:IsA("Attachment")
                    and u45[i3.Name]
                    and not insideMountedItem(i3, v.model) then
                    v2 = true
                    warn((("[heliloadout garage] vehicle '%*': attachment '%*' sits under %* '%*', hardpoints must be direct children of a BasePart, no pylon node is built for it"):format(v4, i3.Name, i3.Parent and i3.Parent.ClassName or "?", i3.Parent and i3.Parent.Name or "?")))
                end
            end
        end

        if not v2 then
            if v3:GetAttribute("heli") == true or v3:GetAttribute("plane") == true then
                warn((("[heliloadout garage] hull '%*': no Missile/Rocket/Gun/Bomb/Pylon attachment on the chassis, no pylon nodes"):format(v4)))
            end
        end
    end
end

local function bindVehicle(a1, a2)
    -- Line: 1630
    -- upvalues: u203 (val), u204 (val), u191 (ref), watchChassis (val), chassisModules (val), u192 (ref)
    -- upvalues: hardpointsFor (val), u215 (val), u213 (ref), warnNoHardpoints (val), u194 (ref), u189 (ref), u188 (ref)
    -- upvalues: u190 (ref), u269 (ref), u221 (ref), u220 (ref)
    local v1 = u203

    for i = #v1, 1, -1 do
        v1[i]:Disconnect()

        v1[i] = nil
    end

    for k, v in pairs(u204) do
        v:Disconnect()

        u204[k] = nil
    end

    u191 = a1
    watchChassis(a1)

    v1 = u191 and u191:IsDescendantOf(workspace) and chassisModules(u191)
    u192 = v1 and hardpointsFor(v1) or {}

    if not (#u192 > 0) then
        local u59 = u213
        task.delay(
            3,
            function()
                -- Line: 1640
                -- upvalues: u213 (upval), u59 (val), u191 (upval), a1 (val), chassisModules (upval), u192 (upval)
                -- upvalues: hardpointsFor (upval), warnNoHardpoints (upval), a2 (val), u194 (upval)
                if u213 == u59 and u191 == a1 then
                    local v1 = u191 and u191:IsDescendantOf(workspace) and chassisModules(u191)
                    u192 = v1 and hardpointsFor(v1) or {}

                    if #u192 == 0 then
                        warnNoHardpoints(a2, a1)
                        return
                    end

                    u194 = true
                end
            end
        )
    else
        u215[a2] = nil
    end

    v1 = a2 ~= u189
    u189 = a2

    if u188 then
        local change = u188.change

        if change and change.Parent and change.Visible ~= false then
            change.Visible = false
        end

        local panel = u188.panel

        if panel and panel.Parent and panel.Visible then
            panel.Visible = false
        end
    end

    if not v1 then
        u220()
        return
    end

    u190 = nil
    u269()

    u194 = true
    u221("get")
end

local function resolveChassis(a1) -- Line: 1666; upvalues: u213 (ref), LocalPlayer (val), u214 (ref), chassisKey (val)
    local VehiclesGarage, v1, v2
    local v3 = os.clock() + 20

    while a1 == u213 do
        VehiclesGarage = workspace:FindFirstChild("VehiclesGarage")
        v2 = VehiclesGarage and VehiclesGarage:FindFirstChild("Chassis" .. LocalPlayer.Name)

        if not v2 then
            if v2 then
                u214 = nil
            end
        elseif v2 == u214 then
            v2 = nil
        elseif v2 then
            u214 = nil
        end

        if not v2 or v2:GetAttribute("heli") == false then
            return nil
        end

        v1 = chassisKey(v2)

        if v1 then
            return v2, v1
        end

        task.wait(0.2)

        if v3 < os.clock() then
            return nil
        end
    end

    return nil
end

function u228() -- Line: 1701; upvalues: u213 (ref), resolveChassis (val), bindVehicle (val), u348 (ref)
    u213 = u213 + 1
    local u2 = u213

    task.spawn(function()
        -- Line: 1705
        -- upvalues: resolveChassis (upval), u2 (val), u213 (upval), bindVehicle (upval), u348 (upval)
        local v1, v2 = resolveChassis(u2)

        if u2 ~= u213 then
            return
        end

        if v1 then
            bindVehicle(v1, v2)
            return
        end

        u348()
    end)
end

local function vehicleCentre() -- Line: 1718; upvalues: u191 (ref)
    local HullNode = u191 and (u191:FindFirstChild("HullNode") or u191.PrimaryPart)

    if HullNode and HullNode:IsA("BasePart") then
        return HullNode.Position
    end

    return u191 and u191:GetPivot().Position or nil
end

local function inVehicleZone() -- Line: 1726; upvalues: u191 (ref), CurrentCamera (val)
    local HullNode = u191 and (u191:FindFirstChild("HullNode") or u191.PrimaryPart)
    local Position = if not HullNode then
        u191 and u191:GetPivot().Position or nil
    else
        if not HullNode:IsA("BasePart") then
            u191 and u191:GetPivot().Position or nil
        else
            HullNode.Position

    if not Position then
        return false
    end

    local xPos = shared.xPos
    local yPos = shared.yPos
    local zPos = shared.zPos

    if not xPos or not yPos or not zPos then
        local Position_2 = CurrentCamera.CFrame.Position
        xPos = Position_2.X
        yPos = Position_2.Y
        zPos = Position_2.Z
    end

    local v1 = false

    if (math.abs(xPos - Position.X)) < 55 then
        v1 = false

        if (math.abs(yPos - Position.Y)) < 55 then
            v1 = (math.abs(zPos - Position.Z)) < 55
        end
    end

    return v1
end

local function menuBlocking() -- Line: 1743
    local v1 = true

    if _G.play_showing ~= true then
        v1 = true

        if shared.invOpened ~= true then
            v1 = shared.DRFrameOpened == true
        end
    end

    return v1
end

RunService.RenderStepped:Connect(function()
    -- Line: 1747
    -- upvalues: u188 (ref), u191 (ref), inVehicleZone (val), u196 (ref), u189 (ref), u192 (ref), u297 (val), u197 (ref)
    -- upvalues: heliloadouttemplate (ref), u195 (ref), u269 (ref), u194 (ref), u222 (ref), CurrentCamera (val)
    -- upvalues: u193 (val), u210 (ref)
    local WorldPosition, X_3, Y_3, basebg, baseicon, btn, hp, icon, mounted, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10,
        v11
    local v12 = false

    if u188 ~= nil then
        v12 = false

        if u191 ~= nil then
            v12 = u191:IsDescendantOf(workspace)

            if v12 then
                v12 = not _G.testing

                if v12 then
                    v12 = inVehicleZone()

                    if v12 then
                        v1 = true

                        if _G.play_showing ~= true then
                            v1 = true

                            if shared.invOpened ~= true then
                                v1 = shared.DRFrameOpened == true
                            end
                        end

                        v12 = not v1
                    end
                end
            end
        end
    end

    v1 = v12

    if v1 then
        v1 = false

        if u189 ~= nil then
            v1 = #u192 > 0
        end
    end

    if u188 then
        v1 = v1 and not u297.docked

        if u188.presets and u188.presets.Visible ~= v1 then
            u188.presets.Visible = v1
        end

        if u188.delete then
            local v13 = v1 and u197

            if u188.delete.Visible ~= v13 then
                u188.delete.Visible = v13
            end
        end
    end

    if not v12 or not (heliloadouttemplate ~= nil) then
        u195 = false

        if _G.loadoutPickerShowing or u188 and u188.picker.Visible then
            u269()
        end

        if u188 then
            if u188.panel and u188.panel.Visible then
                u188.panel.Visible = false
            end

            if u188.layer.Visible then
                u188.layer.Visible = false
            end
        end

        return
    end

    if not u195 then
        u195 = true
        u188.gui.Enabled = true

        if u188 then
            local change = u188.change

            if change and change.Parent and change.Visible ~= false then
                change.Visible = false
            end

            local panel = u188.panel

            if panel and panel.Parent and panel.Visible then
                panel.Visible = false
            end
        end
    end

    if u194 then
        u222()
    end

    local layer = u188.layer

    if not layer.Visible then
        layer.Visible = true
    end

    local HullNode = u191 and (u191:FindFirstChild("HullNode") or u191.PrimaryPart)
    local Position = (if not HullNode then
        u191 and u191:GetPivot().Position or nil
    else
        if not HullNode:IsA("BasePart") then
            u191 and u191:GetPivot().Position or nil
        else
            HullNode.Position)
        or u191:GetPivot().Position
    v12 = false

    for k, v in pairs(u193) do
        hp = v.hp and v.hp.att
        WorldPosition = nil
        X_3 = nil
        Y_3 = nil

        if hp and hp.Parent and hp:IsDescendantOf(workspace) then
            v3, v4 = CurrentCamera:WorldToScreenPoint(hp.WorldPosition)

            if v4 then
                X_3 = v3.X
                Y_3 = v3.Y
            end
        end

        if X_3 then
            v2 = false
            v3 = WorldPosition - Position

            if 0.5 < v3.Magnitude then
                v4 = CurrentCamera.CFrame.Position - WorldPosition

                if 0.001 < v4.Magnitude then
                    v2 = (v3.Unit:Dot(v4.Unit)) < -0.35
                end
            end

            v3 = v2 and k ~= u210

            if not v.shown then
                v.shown = true
                v.btn.Visible = true
            end

            if v.dim ~= v3 then
                v.dim = v3
                btn = v.btn
                basebg = v3 and math.clamp(v.basebg + 0.5, 0, 1) or v.basebg
                btn.BackgroundTransparency = basebg

                if v.icon and v.baseicon then
                    icon = v.icon
                    baseicon = v3 and math.clamp(v.baseicon + 0.55, 0, 1) or v.baseicon
                    icon.ImageTransparency = baseicon
                end
            end

            v4 = X_3 - layer.AbsolutePosition.X
            v5 = Y_3 - layer.AbsolutePosition.Y

            if v.offx ~= v4 or v.offy ~= v5 then
                v.offx = v4
                v.offy = v5
                v.btn.Position = UDim2.fromOffset(v4, v5)
            end

            if k == u210 then
                v6 = X_3
                v7 = Y_3
                v5 = math.max(v.btn.AbsoluteSize.X, v.btn.AbsoluteSize.Y)
                    + 24
                mounted = v.mounted and v.mounted.Parent and v.mounted.PrimaryPart

                if mounted then
                    v8, v9 = CurrentCamera:WorldToScreenPoint(mounted.Position)

                    if v9 then
                        v6 = (v6 + v8.X) / 2
                        v7 = (v7 + v8.Y) / 2
                        v10 = v8.X - X_3
                        v11 = v8.Y - Y_3
                        v5 = math.sqrt(v10 * v10 + v11 * v11) + 24
                    end
                end

                u188.focus.Position = UDim2.fromOffset(v6 - u188.gui.AbsolutePosition.X, v7 - u188.gui.AbsolutePosition.Y)
                u188.focus.Size = UDim2.fromOffset(v5, v5)
                v12 = true
            end
        elseif v.shown then
            v.shown = false
            v.btn.Visible = false
        end
    end

    if u188.picker.Visible then
        u188.focus.Visible = v12
    end
end)

local u375 = nil
local u376 = nil

local function nodeUnderCursor(a1, a2) -- Line: 1875; upvalues: PlayerGui (val), u188 (ref), u193 (val)
    local AbsolutePosition, AbsoluteSize, btn, v1, v2
    local v3 = false
    local success, err = pcall(function() -- Line: 1877; upvalues: PlayerGui (upval), a1 (val), a2 (val)
        return PlayerGui:GetGuiObjectsAtPosition(a1, a2)
    end)

    if success and err then
        local layer

        for i, v in ipairs(err) do
            if v == u188.layer then
                break
            end

            layer = u188.layer

            if v:IsDescendantOf(layer) then
                break
            end

            if not v:IsA("GuiButton") and not v.Active then
                continue
            end

            v3 = true
            break
        end
    end

    if v3 then
        return nil
    end

    local v4 = nil
    local v5 = nil

    for k, i2 in pairs(u193) do
        if i2.shown then
            btn = i2.btn
            AbsolutePosition = btn.AbsolutePosition
            AbsoluteSize = btn.AbsoluteSize
            v1 = false

            if AbsolutePosition.X <= a1 then
                v1 = false

                if a1 <= AbsolutePosition.X + AbsoluteSize.X then
                    v1 = false

                    if AbsolutePosition.Y <= a2 then
                        v1 = a2 <= AbsolutePosition.Y + AbsoluteSize.Y
                    end
                end
            end

            if v1 then
                v2 = i2.btn.AbsoluteSize.X * i2.btn.AbsoluteSize.Y

                if not v5 or v2 < v5 then
                    v4 = i2
                    v5 = v2
                end
            end
        end
    end

    return v4
end

UserInputService.InputBegan:Connect(function(a1) -- Line: 1908; upvalues: u375 (ref), u376 (ref)
    if a1.UserInputType == Enum.UserInputType.MouseButton1
        or a1.UserInputType == Enum.UserInputType.Touch then
        local X = a1.Position.X
        local Y = a1.Position.Y
        u375 = X
        u376 = Y
    end
end)

UserInputService.InputEnded:Connect(function(a1)
    -- Line: 1914
    -- upvalues: u375 (ref), u376 (ref), u188 (ref), u195 (ref), nodeUnderCursor (val), u317 (ref), u219 (ref)
    if a1.UserInputType ~= Enum.UserInputType.MouseButton1
        and a1.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    local v1 = u375
    local v2 = u376
    u375 = nil
    u376 = nil

    if v1 and u188 and u195 then
        local X = a1.Position.X
        local Y = a1.Position.Y
        local v3 = math.abs(X - v1)

        if not (v3 > 12) then
            v3 = math.abs(Y - v2)

            if not (v3 > 12) then
                if u188.picker.Visible then
                    local picker = u188.picker
                    local AbsolutePosition = picker.AbsolutePosition
                    local AbsoluteSize = picker.AbsoluteSize
                    v3 = false

                    if AbsolutePosition.X <= X then
                        v3 = false

                        if X <= AbsolutePosition.X + AbsoluteSize.X then
                            v3 = false

                            if AbsolutePosition.Y <= Y then
                                v3 = Y <= AbsolutePosition.Y + AbsoluteSize.Y
                            end
                        end
                    end

                    if v3 then
                        return
                    end
                end

                if u188.presets and u188.presets.Visible then
                    local presets = u188.presets
                    local AbsolutePosition_2 = presets.AbsolutePosition
                    local AbsoluteSize_2 = presets.AbsoluteSize
                    v3 = false

                    if AbsolutePosition_2.X <= X then
                        v3 = false

                        if X <= AbsolutePosition_2.X + AbsoluteSize_2.X then
                            v3 = false

                            if AbsolutePosition_2.Y <= Y then
                                v3 = Y <= AbsolutePosition_2.Y + AbsoluteSize_2.Y
                            end
                        end
                    end

                    if v3 then
                        return
                    end
                end

                if u188.delete and u188.delete.Visible then
                    local delete = u188.delete
                    local AbsolutePosition_3 = delete.AbsolutePosition
                    local AbsoluteSize_3 = delete.AbsoluteSize
                    v3 = false

                    if AbsolutePosition_3.X <= X then
                        v3 = false

                        if X <= AbsolutePosition_3.X + AbsoluteSize_3.X then
                            v3 = false

                            if AbsolutePosition_3.Y <= Y then
                                v3 = Y <= AbsolutePosition_3.Y + AbsoluteSize_3.Y
                            end
                        end
                    end

                    if v3 then
                        return
                    end
                end

                v2 = nodeUnderCursor(X, Y)

                if v2 then
                    if os.clock() - u317 < 0.2 then
                        return
                    end

                    u317 = os.clock()
                    u219(v2)
                end
            end
        end
    end
end)

local function wireUI()
    -- Line: 1947
    -- upvalues: u188 (ref), u201 (val), connectActivated (val), u269 (ref), createPreset (val), removePreset (val)
    if u188.focus:IsA("GuiButton") then
        local v1 = u269
        table.insert(u201, (connectActivated(u188.focus, v1)))
    end

    local close = u188.picker:FindFirstChild("close", true)

    if close and close:IsA("GuiButton") then
        table.insert(u201, (connectActivated(close, u269)))
    end

    if u188.presetcreate and u188.presetcreate:IsA("GuiButton") then
        table.insert(u201, (connectActivated(u188.presetcreate, createPreset)))
    end

    if u188.delete and u188.delete:IsA("GuiButton") then
        table.insert(u201, (connectActivated(u188.delete, removePreset)))
    end
end

local function bindSlot5(a1)
    -- Line: 1966
    -- upvalues: PlayerGui (val), waitDescendant (val), u188 (ref), u216 (ref), u202 (val), connectActivated (val)
    -- upvalues: u221 (ref), u189 (ref), u269 (ref), u220 (ref)
    local Garage = PlayerGui:WaitForChild("Garage", 30)
    local v1 = Garage and waitDescendant(Garage, "Slot5", 20)
    local v2 = v1 and v1:FindFirstChild("loadouts", true)
    local options = v2 and v2:FindFirstChild("options")

    if u188 ~= a1 then
        return nil
    end

    a1.change = v1 and v1:FindFirstChild("change", true) or nil
    a1.changelist = a1.change and a1.change:FindFirstChild("list") or nil
    a1.changetemplate = a1.changelist and a1.changelist:FindFirstChild("template") or nil
    a1.panel = v2
    a1.options = options
    a1.create = options and options:FindFirstChild("create") or nil
    a1.rowtemplate = options and options:FindFirstChild("template") or nil

    if a1.change
        and a1.changetemplate
        and a1.options
        and a1.create
        and a1.rowtemplate then
        a1.panel.Visible = false
        a1.changetemplate.Visible = false
        a1.rowtemplate.Visible = false

        if u188 then
            local change_2 = u188.change

            if change_2 and change_2.Parent and change_2.Visible ~= false then
                change_2.Visible = false
            end

            local panel = u188.panel

            if panel and panel.Parent and panel.Visible then
                panel.Visible = false
            end
        end

        for i, v in ipairs({a1.change, a1.panel}) do
            table.insert(
                u202,
                ((v:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 2003; upvalues: v (val)
                    if v.Visible then
                        v.Visible = false
                    end
                end))
            )
        end

        table.insert(
            u202,
            (connectActivated(
                a1.create,
                function() -- Line: 2014; upvalues: u221 (upval)
                    u221("create")
                end
            ))
        )

        if a1.change:IsA("GuiButton") then
            table.insert(
                u202,
                (connectActivated(
                    a1.change,
                    function() -- Line: 2022; upvalues: u189 (upval), a1 (val), u221 (upval), u269 (upval)
                    end
                ))
            )
        end

        u220()

        return a1.change
    end

    if not u216 then
        u216 = true
        warn("[heliloadout garage] PlayerGui.Garage Slot5.change / Slot5.loadouts.options(.create/.template) incomplete, the loadout-set panel stays disabled, pylon nodes are unaffected")
    end

    return nil
end

local function attachSlot5(a1) -- Line: 2040; upvalues: u188 (ref), bindSlot5 (val), PlayerGui (val), u202 (val)
    local Garage, v1, v2, v3

    while u188 == a1 do
        v2 = bindSlot5(a1)

        if not v2 then
            Garage = PlayerGui:FindFirstChild("Garage")

            while true do
                task.wait(1)

                if u188 ~= a1 then
                    break
                end

                if PlayerGui:FindFirstChild("Garage") ~= Garage then
                    v1 = a1
                    break
                end
            end
        else
            while true do
                task.wait(0.5)

                if u188 ~= a1 then
                    break
                end

                if not v2.Parent or not v2:IsDescendantOf(PlayerGui) then
                    v1 = a1
                    break
                end
            end
        end

        if u188 ~= v1 then
            return
        end

        v3 = u202

        for i = #v3, 1, -1 do
            v3[i]:Disconnect()

            v3[i] = nil
        end

        v1.change = nil
        v1.changelist = nil
        v1.changetemplate = nil
        v1.panel = nil
        v1.options = nil
        v1.create = nil
        v1.rowtemplate = nil
    end
end

task.spawn(function()
    -- Line: 2066
    -- upvalues: resolveUI (val), u188 (ref), wireUI (val), attachSlot5 (val), u194 (ref), PlayerGui (val), u201 (val)
    -- upvalues: u202 (val), u193 (val), u199 (val), u200 (val), u205 (val), u206 (val), u207 (val), u208 (val)
    -- upvalues: u209 (ref), u210 (ref), u211 (ref), u212 (ref), u195 (ref), u196 (ref), u197 (ref)
    local v1, v2, v3
    local v4 = false

    while true do
        v1, v2 = resolveUI()

        if not v1 then
            if not v4 then
                v4 = true
                warn((("[heliloadout garage] %*, the loadout UI is disabled until it appears"):format(v2)))
            end

            task.wait(5)
        else
            u188 = v1
            wireUI()
            task.spawn(attachSlot5, v1)

            u194 = true

            repeat
                task.wait(0.5)
            until not u188.gui.Parent or not u188.gui:IsDescendantOf(PlayerGui)

            warn("[heliloadout garage] PlayerGui.loadout went away, rebinding the loadout UI")

            v3 = u201

            for i = #v3, 1, -1 do
                v3[i]:Disconnect()

                v3[i] = nil
            end

            v3 = u202

            for j = #v3, 1, -1 do
                v3[j]:Disconnect()

                v3[j] = nil
            end

            for k, v in pairs(u193) do
                v.click.Disconnect()
                v.btn:Destroy()
            end

            table.clear(u193)

            v3 = u199

            for k2 = #v3, 1, -1 do
                v3[k2]:Disconnect()

                v3[k2] = nil
            end

            v3 = u200

            for n = #v3, 1, -1 do
                v3[n]:Disconnect()

                v3[n] = nil
            end

            table.clear(u205)
            table.clear(u206)
            table.clear(u207)
            table.clear(u208)

            u209 = nil
            u210 = nil
            u211 = nil
            u212 = nil
            _G.loadoutPickerShowing = false
            u195 = false
            u196 = false
            u197 = false
            u188 = nil
        end
    end
end)

task.spawn(function() -- Line: 2107; upvalues: u228 (ref)
    local VehiclesGarage = workspace:WaitForChild("VehiclesGarage", 60)

    if not VehiclesGarage then
        warn("[heliloadout garage] workspace.VehiclesGarage missing, the loadout UI has no vehicle to bind to")
        return
    end

    VehiclesGarage.ChildAdded:Connect(u228)
    VehiclesGarage.ChildRemoved:Connect(u228)
    u228()
end)

task.spawn(function() -- Line: 2119; upvalues: u213 (ref), u214 (ref), LocalPlayer (val), u348 (ref), u228 (ref)
    repeat
        task.wait()
    until shared.selectedslot

    ;(shared.selectedslot:GetPropertyChangedSignal("Value")):Connect(function()
        -- Line: 2124
        -- upvalues: u213 (upval), u214 (upval), LocalPlayer (upval), u348 (upval), u228 (upval)
        u213 = u213 + 1
        local VehiclesGarage = workspace:FindFirstChild("VehiclesGarage")
        u214 = VehiclesGarage and VehiclesGarage:FindFirstChild("Chassis" .. LocalPlayer.Name) or nil

        u348()
        u228()
    end)
end)