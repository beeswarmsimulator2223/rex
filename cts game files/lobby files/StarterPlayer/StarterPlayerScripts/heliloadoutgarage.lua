-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.heliloadoutgarage
-- Decompile time: 192.76 ms

local v1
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

local u187 = {
    Missile = "M",
    Rocket = "R",
    Gun = "G",
    Bomb = "B",
    Pylon = "P",
}

local function segParts(a1) -- Line: 410
    local v1, v2 = a1:match("^(%a+)#(%d+)$")

    if not v1 then
        return nil
    end

    v2 = tonumber(v2)

    if v2 > 100 then
        return v1, v2 - 100, true
    end

    return v1, v2, false
end

local function keyLabel(a1) -- Line: 422; upvalues: u187 (val)
    local v1, v2, v3, v4, v5
    local v6 = a1:split(".")
    local v7 = {}

    for i, v in ipairs(v6) do
        v2, v3 = v:match("^(%a+)#(%d+)$")

        if v2 then
            v3 = tonumber(v3)

            if not (v3 > 100) then
                v4 = v2
                v5 = v3
                v1 = false
            else
                v4 = v2
                v5 = v3 - 100
                v1 = true
            end
        else
            v4 = nil
            v5 = nil
            v1 = nil
        end

        if not v4 then
            table.insert(v7, (v:upper()))
        elseif i ~= #v6 then
            table.insert(v7, (("%*%*%*"):format(if not v1 then "" else "T", u187[v4] or v4:sub(1, 1), v5)))
        else
            table.insert(v7, (("%*%* %*"):format(if not v1 then "" else "TURRET ", v4:upper(), v5)))
        end
    end

    return table.concat(v7, " // ")
end

local function slotIcon(a1, a2) -- Line: 438; upvalues: ReplicatedStorage (val), u57 (val)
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

local u191 = nil
local u192 = nil
local u193 = nil
local u194 = nil
local u195 = {}
local u196 = 0
local u197 = {}
local u198 = false
local u199 = false
local u200 = false
local u201 = false
local u202 = 0
local u203 = {}
local u204 = {}
local u205 = {}
local u206 = {}
local u207 = {}
local u208 = {}
local u209 = {}
local u210 = {}
local u211 = {}
local u212 = {}
local u213 = nil
local u214 = nil
local u215 = nil
local u216 = nil
local u217 = 0
local u218 = nil
local u219 = {}
local u220 = false
local u223 = nil
local u224 = nil
local u225 = nil
local u226 = nil
local u227 = nil
local u233 = nil

local function applySlot5Gate() -- Line: 480; upvalues: u191 (ref)
    if not u191 then
        return
    end

    local change = u191.change

    if change and change.Parent and change.Visible ~= false then
        change.Visible = false
    end

    local panel = u191.panel

    if panel and panel.Parent and panel.Visible then
        panel.Visible = false
    end
end

local function activeSet() -- Line: 499; upvalues: u193 (ref)
    return u193 and u193.sets and u193.sets[tonumber(u193.active) or 1] or nil
end

local function markNodesDirty() -- Line: 503; upvalues: u198 (ref)
    u198 = true
end

local function bumpPresets() -- Line: 507; upvalues: u202 (ref)
    u202 = u202 + 1
end

local function syncHardpoints()
    -- Line: 511
    -- upvalues: u194 (ref), chassisModules (val), u195 (ref), hardpointsFor (val)
    local v1 = u194 and u194:IsDescendantOf(workspace) and chassisModules(u194)
    u195 = v1 and hardpointsFor(v1) or {}
end

local function normalizeLoadoutGui(a1) -- Line: 516
    a1.ResetOnSpawn = false
    a1.Enabled = true

    if a1.DisplayOrder < 12 then
        a1.DisplayOrder = 12
    end

    if not a1:HasTag("main_ui") then
        a1:AddTag("main_ui")
    end
end

local function stripScaleAttributes(a1) -- Line: 527; upvalues: u52 (val)
    for i, v in ipairs(u52) do
        if a1:GetAttribute(v) ~= nil then
            a1:SetAttribute(v, nil)
        end
    end
end

local function stripScaleAttributesDeep(a1) -- Line: 535; upvalues: stripScaleAttributes (val)
    stripScaleAttributes(a1)

    for i, v in ipairs(a1:GetDescendants()) do
        stripScaleAttributes(v)
    end
end

local function resolveLayer(a1) -- Line: 542; upvalues: stripScaleAttributes (val)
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

local function waitDescendant(a1, a2, a3) -- Line: 582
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
    -- Line: 592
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

local function dockTooltip() -- Line: 692; upvalues: u191 (ref)
    local tooltip = u191 and u191.tooltip

    if not tooltip then
        return
    end

    local picker = if not u191.picker.Visible then
        if not u191.panel then
            u191.change
        else
            if not u191.panel.Visible then u191.change else u191.panel
    else
        u191.picker

    if not picker then
        return
    end

    local AbsolutePosition = u191.gui.AbsolutePosition
    tooltip.Position = UDim2.fromOffset(picker.AbsolutePosition.X - AbsolutePosition.X + picker.AbsoluteSize.X / 2, picker.AbsolutePosition.Y - AbsolutePosition.Y - tooltip.AbsoluteSize.Y / 2 - 8)
end

local function addTip(a1, a2, a3) -- Line: 717; upvalues: u191 (ref), dockTooltip (val)
    if u191 and u191.tooltip and u191.tooltiplabel then
        a1.Selectable = true

        local function show() -- Line: 724; upvalues: u191 (upval), a2 (val), dockTooltip (upval)
            u191.tooltiplabel.Text = a2
            dockTooltip()

            u191.tooltip.Visible = true
            local u8 = a2

            task.defer(function() -- Line: 730; upvalues: u191 (upval), u8 (val), dockTooltip (upval)
                if u191
                    and u191.tooltip
                    and u191.tooltip.Visible
                    and u191.tooltiplabel.Text == u8 then
                    dockTooltip()
                end
            end)
        end

        local function hide() -- Line: 736; upvalues: u191 (upval)
            u191.tooltip.Visible = false
        end

        table.insert(a3, (a1.MouseEnter:Connect(show)))
        table.insert(a3, (a1.MouseLeave:Connect(hide)))
        table.insert(a3, (a1.SelectionGained:Connect(show)))
        table.insert(a3, (a1.SelectionLost:Connect(hide)))
    end
end

local function pveItemsIn(a1) -- Line: 746; upvalues: ReplicatedStorage (val)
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

local function warnPvE(a1) -- Line: 765; upvalues: u125 (ref), u143 (ref)
    if u125 and u143 then
        u125.New(
            u143,
            a1,
            false,
            {TextColor3 = Color3.fromRGB(255, 200, 90)}
        )
    end
end

local function u274()
    -- Line: 771
    -- upvalues: u213 (ref), u214 (ref), u204 (val), u211 (val), u215 (ref), u216 (ref), u191 (ref), u202 (ref)
    u213 = nil
    u214 = nil
    _G.loadoutPickerShowing = false
    local v1 = u204

    for i = #v1, 1, -1 do
        v1[i]:Disconnect()

        v1[i] = nil
    end

    v1 = u211

    for j = #v1, 1, -1 do
        v1[j]:Destroy()

        v1[j] = nil
    end

    if u215 and u216 and u215.Parent then
        u215.BackgroundColor3 = u216
    end

    u215 = nil
    u216 = nil

    if u191 then
        u191.focus.Visible = false
        u191.picker.Visible = false

        if u191.tooltip then
            u191.tooltip.Visible = false
        end
    end

    u202 = u202 + 1
end

local function u275(a1, a2, a3, a4)
    -- Line: 792
    -- upvalues: u191 (ref), u213 (ref), u274 (ref), u214 (ref), u202 (ref), u215 (ref), u216 (ref), THEME (val)
    -- upvalues: u196 (ref), u193 (ref), keyLabel (val), u211 (val), ReplicatedStorage (val), u57 (val), seekerFor (val)
    -- upvalues: u58 (val), u204 (val), UserInputService (val), addTip (val), u59 (val), connectActivated (val)
    -- upvalues: u125 (ref), u143 (ref), u225 (ref), u226 (ref), warnPvE (val), classifyItems (val)
    local v1, v2

    if not u191 then
        return
    end

    local key = a4

    if not key then
        key = a2.key
    end

    local v3 = a1 .. "|" .. key

    if u213 == v3 then
        u274()
        return
    end

    u274()

    u213 = v3
    u214 = key
    u202 = u202 + 1

    if a3 then
        u215 = a3
        u216 = a3.BackgroundColor3

        if THEME then
            a3.BackgroundColor3 = THEME.Value
        end
    end

    u191.focus.Visible = false
    u191.picker.Visible = true
    _G.loadoutPickerShowing = true
    u196 = 0

    for i, v in ipairs(u191.list:GetChildren()) do
        if v:IsA("GuiObject")
            and v ~= u191.optemplate
            and v.Name ~= "template"
            and v.Visible then
            v.Visible = false
        end
    end

    local u57_2 = tonumber((a2.att:GetAttribute("MaxLoad")))
    local v4 = u193 and u193.sets and u193.sets[tonumber(u193.active) or 1] or nil
    local v5 = v4 and v4[key]
    local u83 = not (typeof(v5) ~= "string") and v5 or nil
    local header = u191.picker:FindFirstChild("header", true)
    local v6 = keyLabel(key)

    if header then
        if header:IsA("TextLabel") or header:IsA("TextButton") or header:IsA("TextBox") then
            header.Text = v6 or ""
        end
    end

    local detail = u191.picker:FindFirstChild("detail", true)
    v6 = u57_2 and ("MAX %*KG"):format(u57_2) or ""

    if detail then
        if detail:IsA("TextLabel") or detail:IsA("TextButton") or detail:IsA("TextBox") then
            detail.Text = v6 or ""
        end
    end

    local function addOption(a1_2, a2_2)
        -- Line: 838
        -- upvalues: u191 (upval), u211 (upval), a2 (val), ReplicatedStorage (upval), u57 (upval), seekerFor (upval)
        -- upvalues: u58 (upval), u57_2 (val), u83 (ref), THEME (upval), u204 (upval), UserInputService (upval)
        -- upvalues: addTip (upval), u59 (upval), connectActivated (upval), u125 (upval), u143 (upval), u225 (upval)
        -- upvalues: a1 (val), key (val), u226 (upval), u214 (upval), warnPvE (upval)
        local v1
        local u6 = u191.optemplate:Clone()

        table.insert(u211, u6)

        u6.Name = a1_2 and a1_2.Name or "empty"
        local icon = u6:FindFirstChild("icon")

        if icon then
            local v2

            if not a1_2 then
                v2 = "rbxassetid://3944676352"
            else
                local Name_2 = a1_2.Name
                local type_2 = a2.type
                local Loadouts = Name_2 and ReplicatedStorage:FindFirstChild("Loadouts")
                local v3 = Loadouts and Loadouts:FindFirstChild(Name_2)
                v1 = v3 and v3:GetAttribute("Icon")

                if typeof(v1) ~= "string" or v1 == "" then
                    v1 = u57[type_2]
                end

                v2 = v1 or "" or "rbxassetid://3944676352"
            end

            icon.Image = v2

            if a2_2 and icon:IsA("ImageLabel") then
                icon.ImageTransparency = 0.6
            end
        end

        local Name_3 = a1_2 and a1_2.Name or "Empty"
        local item = u6:FindFirstChild("item", true)
        local v4 = Name_3:upper()

        if item then
            if item:IsA("TextLabel") or item:IsA("TextButton") or item:IsA("TextBox") then
                item.Text = v4 or ""
            end
        end

        local Attribute = a1_2 and a1_2:GetAttribute("MunitionType")
        local v5 = seekerFor(a1_2)
        v1 = {}

        if typeof(Attribute) == "string" and Attribute ~= "" then
            table.insert(v1, Attribute)
        end

        if v5 and Attribute ~= v5 then
            table.insert(v1, (("<font color=\"%*\">%*</font>"):format(u58[v5] or "rgb(220, 220, 220)", v5)))
        end

        v4 = a1_2 and tonumber((a1_2:GetAttribute("Tier")))

        if v4 then
            table.insert(v1, (("<font color=\"rgb(255, 200, 90)\">T%*</font>"):format(v4)))
        end

        v4 = a1_2 and tonumber((a1_2:GetAttribute("Mass")))

        if v4 then
            table.insert(v1, u57_2 and u57_2 < v4 and ("<font color=\"rgb(255, 82, 47)\">%*KG</font>"):format(v4) or ("%*KG"):format(v4))
        end

        if a1_2 and a1_2:GetAttribute("PvE") then
            table.insert(v1, "<font color=\"rgb(255, 82, 47)\">PVE ONLY</font>")
        end

        v4 = a1_2 and table.concat(v1, " | ") or "CLEAR THIS PYLON"
        local type_3 = u6:FindFirstChild("type", true)

        if type_3 then
            if type_3:IsA("TextLabel") or type_3:IsA("TextButton") or type_3:IsA("TextBox") then
                type_3.RichText = true
            end
        end

        if type_3 then
            if type_3:IsA("TextLabel") or type_3:IsA("TextButton") or type_3:IsA("TextBox") then
                type_3.Text = v4 or ""
            end
        end

        if a2_2 then
            if item and item:IsA("TextLabel") then
                item.TextTransparency = 0.5
            end

            if type_3 and type_3:IsA("TextLabel") then
                type_3.TextTransparency = 0.3
            end
        end

        local selected = u6:FindFirstChild("selected")

        if selected and selected:IsA("UIStroke") then
            selected.Enabled = (a1_2 and a1_2.Name or nil) == u83

            if THEME then
                selected.Color = THEME.Value
            end
        end

        local u371 = nil
        table.insert(
            u204,
            (u6.MouseEnter:Connect(function()
                -- Line: 901
                -- upvalues: u371 (ref), UserInputService (upval), u6 (val), THEME (upval)
                if not u371 and (UserInputService:GetLastInputType()) ~= Enum.UserInputType.Touch then
                    u371 = u6.BackgroundColor3

                    if THEME then
                        u6.BackgroundColor3 = u371:Lerp(THEME.Value, 0.3)
                    end
                end
            end))
        )

        table.insert(
            u204,
            (u6.MouseLeave:Connect(function() -- Line: 910; upvalues: u371 (ref), u6 (val)
                if u371 then
                    u6.BackgroundColor3 = u371
                    u371 = nil
                end
            end))
        )

        u6.Visible = true
        u6.Parent = u191.list

        if not u191.normalpicker then
            local v6 = addTip
            v1 = v5 and u59[v5]

            v6(u6, if v1 then ("%*\n\n%*\n%*\n\n%*"):format(Name_3, v1.title, v1.homes, v1.quality) else Name_3, u204)
        end

        table.insert(
            u204,
            (connectActivated(
                u6,
                function()
                    -- Line: 927
                    -- upvalues: a2_2 (val), u125 (upval), u143 (upval), a1_2 (val), u191 (upval), u225 (upval)
                    -- upvalues: a1 (upval), key (upval), u226 (upval), u214 (upval), warnPvE (upval)
                    local CanvasPosition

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

                    if not u191.list:IsA("ScrollingFrame") then
                        CanvasPosition = nil
                    else
                        CanvasPosition = u191.list.CanvasPosition

                        if not CanvasPosition then
                            CanvasPosition = nil
                        end
                    end

                    local v1 = u225
                    local Name_2 = a1_2 and a1_2.Name or false

                    v1(
                        "assign",
                        a1,
                        key,
                        Name_2,
                        function()
                            -- Line: 942
                            -- upvalues: u226 (upval), key (upval), CanvasPosition (val), u191 (upval), u214 (upval)
                            u226(key)

                            if CanvasPosition
                                and u191
                                and u214 == key
                                and u191.list:IsA("ScrollingFrame") then
                                u191.list.CanvasPosition = CanvasPosition
                                task.defer(function()
                                    -- Line: 946
                                    -- upvalues: u191 (upval), u214 (upval), key (upval), CanvasPosition (upval)
                                    if u191 and u214 == key then
                                        u191.list.CanvasPosition = CanvasPosition
                                    end
                                end)
                            end
                        end
                    )

                    if a1_2 and a1_2:GetAttribute("PvE") then
                        warnPvE((("%* is PvE only. It will not work in battles!"):format(a1_2.Name)))
                    end
                end
            ))
        )
    end

    v2, v6, v1 = classifyItems(a2.att)

    addOption(nil, false)

    for i2, i3 in ipairs(v2) do
        addOption(i3, false)
    end

    for i4, j in ipairs(v6) do
        addOption(j, true)
    end

    if #v2 == 0 then
        if v1 ~= 0 then
            warn((("[heliloadout garage] pylon %*: 0 of %* loadout items eligible, an item needs its PrimaryPart named '%*' (with an Attachment inside) and a numeric Mass <= MaxLoad (%*)"):format(key, v1, a2.type, (tostring((a2.att:GetAttribute("MaxLoad")))))))
        else
            warn("[heliloadout garage] picker: ReplicatedStorage.Loadouts is missing or empty, nothing to offer")
        end
    end

    local Frame = Instance.new("Frame")
    table.insert(u211, Frame)

    Frame.Name = "spacer"
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Size = UDim2.new(1, 0, 0, 6)
    Frame.LayoutOrder = 1000000
    Frame.Parent = u191.list
end

local function u294()
    -- Line: 990
    -- upvalues: u191 (ref), u210 (val), u193 (ref), u195 (ref), ReplicatedStorage (val), u57 (val), addTip (val)
    -- upvalues: u203 (val)
    if u191 and u191.changelist and u191.changetemplate then
        local Loadouts, icon, type_2, v1, v2, v3, v4, v5
        u191.changetemplate.Visible = false
        local v6 = u210

        for i = #v6, 1, -1 do
            v6[i]:Destroy()

            v6[i] = nil
        end

        v6 = u193 and u193.sets and u193.sets[tonumber(u193.active) or 1] or nil

        for i2, v in ipairs(u195) do
            v4 = u191.changetemplate:Clone()
            table.insert(u210, v4)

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
            v4.Parent = u191.changelist

            addTip(v4, v5 or "Empty", u203)
        end
    end
end

local function u295()
    -- Line: 1016
    -- upvalues: u191 (ref), u209 (val), u193 (ref), ReplicatedStorage (val), u57 (val), addTip (val), u203 (val)
    -- upvalues: connectActivated (val), u275 (ref), hardpointsFor (val), u195 (ref), u225 (ref), pveItemsIn (val)
    -- upvalues: warnPvE (val)
    if u191 and u191.options and u191.rowtemplate then
        local UIStroke, id, mirror, remove, v1, v2
        local v3 = u209

        for i = #v3, 1, -1 do
            v3[i]:Destroy()

            v3[i] = nil
        end

        if not u193 then
            return
        end

        local _ipairs = ipairs
        local sets = u193.sets or {}

        for i2, v in _ipairs(sets) do
            v1 = u191.rowtemplate:Clone()
            table.insert(u209, v1)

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
                UIStroke.Enabled = i2 == (tonumber(u193.active) or 1)
            end

            local list = v1:FindFirstChild("list")
            local template = list

            if template then
                template = list:FindFirstChild("template")
            end

            if template then
                template.Visible = false

                local function addSlot(a1, a2, a3, a4)
                    -- Line: 1043
                    -- upvalues: template (val), v (val), ReplicatedStorage (upval), u57 (upval), list (val)
                    -- upvalues: addTip (upval), u203 (upval), connectActivated (upval), u275 (upval), i2 (val)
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

                    v5(u7, v1 or a3 and "Empty (" .. a1.key .. ")" or "Empty", u203)

                    table.insert(
                        u203,
                        (connectActivated(
                            u7,
                            function()
                                -- Line: 1058
                                -- upvalues: u275 (upval), i2 (upval), a1 (val), u7 (val), a3 (val), a2 (val)
                                u275(i2, a1, u7, a3 and a2 or nil)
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

                for i3, j in ipairs(u195) do
                    addSlot(j, j.key, false, 0)
                end
            end

            remove = v1:FindFirstChild("remove")

            if remove and remove:IsA("GuiButton") then
                table.insert(
                    u203,
                    (connectActivated(
                        remove,
                        function() -- Line: 1083; upvalues: u225 (upval), i2 (val)
                            u225("remove", i2)
                        end
                    ))
                )
            end

            mirror = v1:FindFirstChild("mirror")

            if mirror and mirror:IsA("GuiButton") then
                table.insert(
                    u203,
                    (connectActivated(
                        mirror,
                        function() -- Line: 1093; upvalues: u225 (upval), i2 (val)
                            u225("mirror", i2)
                        end
                    ))
                )
            end

            v1.Visible = true
            v1.Parent = u191.options

            table.insert(
                u203,
                (connectActivated(
                    v1,
                    function()
                        -- Line: 1103
                        -- upvalues: u225 (upval), i2 (val), pveItemsIn (upval), v (val), warnPvE (upval)
                        u225("select", i2)

                        if pveItemsIn(v) then
                            warnPvE("This loadout has PvE only weapons. It will not work in battles!")
                        end
                    end
                ))
            )
        end
    end
end

local function presetIndex() -- Line: 1114; upvalues: u193 (ref)
    local sets = u193 and u193.sets
    local v1 = sets and #sets or 0
    local v2 = tonumber(u193 and u193.active) or 0

    return v2 >= 1 and v2 <= v1 and v2 or 0
end

local function keyLiveInSet(a1, a2) -- Line: 1121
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

function u226(a1)
    -- Line: 1140
    -- upvalues: u191 (ref), u192 (ref), u193 (ref), keyLiveInSet (val), u198 (ref), u227 (ref), u197 (val), u275 (ref)
    if a1 and u191 and u192 then
        local sets = u193 and u193.sets
        local v1 = sets and #sets or 0
        local v2 = tonumber(u193 and u193.active) or 0
        local v3 = v2 >= 1 and v2 <= v1 and v2 or 0

        if v3 ~= 0 then
            v2 = keyLiveInSet
            local v4 = u193 and u193.sets and u193.sets[tonumber(u193.active) or 1]
                or nil

            if v2(a1, v4) then
                if u198 then
                    u227()
                end

                v2 = u197[a1]

                if v2 and v2.hp then
                    u275(v3, v2.hp, v2.btn, v2.sub and a1 or nil)
                end
            end
        end
    end
end

local function selectPreset(a1)
    -- Line: 1160
    -- upvalues: u193 (ref), u214 (ref), u225 (ref), u226 (ref), pveItemsIn (val), warnPvE (val)
    local sets = u193 and u193.sets
    local v1 = sets and #sets or 0
    local v2 = tonumber(u193 and u193.active) or 0

    if (v2 >= 1 and v2 <= v1 and v2 or 0) == a1 then
        return
    end

    local u26 = u214
    u225(
        "select",
        a1,
        nil,
        nil,
        function() -- Line: 1166; upvalues: u226 (upval), u26 (val)
            u226(u26)
        end
    )

    v2 = pveItemsIn(u193 and u193.sets and u193.sets[a1])

    if v2 then
        warnPvE((("This loadout has PvE-only weapons (%*). They won't mount in battles!"):format((table.concat(v2, ", ")))))
    end
end

local function createPreset() -- Line: 1175; upvalues: u214 (ref), u225 (ref), u226 (ref)
    local u0 = u214
    u225(
        "create",
        nil,
        nil,
        nil,
        function() -- Line: 1177; upvalues: u226 (upval), u0 (val)
            u226(u0)
        end
    )
end

local function removePreset() -- Line: 1182; upvalues: u193 (ref), u214 (ref), u225 (ref), u226 (ref)
    local sets = u193 and u193.sets
    local v1 = sets and #sets or 0
    local v2 = tonumber(u193 and u193.active) or 0
    local v3 = v2 >= 1 and v2 <= v1 and v2 or 0

    if v3 == 0 then
        return
    end

    local u19 = u214
    u225(
        "remove",
        v3,
        nil,
        nil,
        function() -- Line: 1189; upvalues: u226 (upval), u19 (val)
            u226(u19)
        end
    )
end

local u302 = {docked = false}

function u302.state() -- Line: 1198; upvalues: u193 (ref), u200 (ref)
    local sets = u193 and u193.sets
    local v1 = u200
    local v2 = sets and #sets or 0
    local sets_2 = u193 and u193.sets
    local v3 = sets_2 and #sets_2 or 0
    local v4 = tonumber(u193 and u193.active) or 0

    return v1, v2, v4 >= 1 and v4 <= v3 and v4 or 0
end

function u302.select(a1) -- Line: 1203; upvalues: u191 (ref), u200 (ref), selectPreset (val)
    if u191 and u200 then
        selectPreset(a1)
    end
end

function u302.create() -- Line: 1209; upvalues: u191 (ref), u200 (ref), u214 (ref), u225 (ref), u226 (ref)
    if u191 and u200 then
        local u2 = u214
        u225(
            "create",
            nil,
            nil,
            nil,
            function() -- Line: 1177; upvalues: u226 (upval), u2 (val)
                u226(u2)
            end
        )
    end
end

function u302.remove() -- Line: 1215; upvalues: u191 (ref), u200 (ref), u193 (ref), u214 (ref), u225 (ref), u226 (ref)
    if u191 and u200 then
        local sets = u193 and u193.sets
        local v1 = sets and #sets or 0
        local v2 = tonumber(u193 and u193.active) or 0
        local v3 = v2 >= 1 and v2 <= v1 and v2 or 0

        if v3 == 0 then
            return
        end

        local u21 = u214
        u225(
            "remove",
            v3,
            nil,
            nil,
            function() -- Line: 1189; upvalues: u226 (upval), u21 (val)
                u226(u21)
            end
        )
    end
end

function u302.revision() -- Line: 1221; upvalues: u202 (ref)
    return u202
end

function u302.editing() -- Line: 1225; upvalues: u214 (ref)
    return u214
end

function u302.resuming() -- Line: 1230; upvalues: u196 (ref)
    return os.clock() < u196
end

function u302.assigned() -- Line: 1235; upvalues: u214 (ref), u193 (ref)
    local v1 = u214
        and (u193 and u193.sets and u193.sets[tonumber(u193.active) or 1] or nil)
    local v2 = v1 and v1[u214]

    return not (typeof(v2) ~= "string") and v2 or nil
end

function u302.focuspoint(a1) -- Line: 1247; upvalues: u214 (ref), u191 (ref), u197 (val)
    if u214 and u191 and u191.picker.Visible then
        local v1 = u214:match("^[^%.]+")
        local v2 = v1 and u197[v1]
        local hp = v2 and v2.hp and v2.hp.att

        if hp and hp.Parent and hp:IsDescendantOf(workspace) then
            local v3
            local WorldPosition = hp.WorldPosition
            local v4 = v1 .. "."
            local u157 = {}
            local u158 = nil
            local u159 = nil

            local function take(a1) -- Line: 1264; upvalues: u157 (val), u158 (ref), u159 (ref)
                local success, err, v1 = pcall(a1.GetBoundingBox, a1)

                if success and err then
                    local Position
                    table.insert(u157, a1)

                    for i, v in ipairs({-0.5, 0.5}) do
                        for i2, i3 in ipairs({-0.5, 0.5}) do
                            for i4, j in ipairs({-0.5, 0.5}) do
                                Position = (err * CFrame.new(v1.X * v, v1.Y * i3, v1.Z * j)).Position
                                u158 = u158 and u158:Min(Position) or Position
                                u159 = u159 and u159:Max(Position) or Position
                            end
                        end
                    end
                end
            end

            for k, v in pairs(u197) do
                if k ~= v1 then
                    v3 = #v4

                    if k:sub(1, v3) == v4 and v.mounted and v.mounted.Parent then
                        take(v.mounted)
                    end
                elseif v.mounted and v.mounted.Parent then
                    take(v.mounted)
                end
            end

            local loadoutstand = not a1 and shared.loadoutstand
            local model_2 = type(loadoutstand) == "table"
                and loadoutstand.key == v1
                    and not (typeof(loadoutstand.model) ~= "Instance")
                        and loadoutstand.model.Parent and loadoutstand.model
                or nil
            v4 = model_2 and ("%*|stand"):format(v1) or v1

            if model_2 then
                take(model_2)
            end

            if not u158 then
                return WorldPosition, nil, nil, v4
            end

            u158 = u158:Min(WorldPosition)
            u159 = u159:Max(WorldPosition)

            return (u158 + u159) * 0.5, (u159 - u158).Magnitude, u157, v4
        end

        return nil
    end

    return nil
end

local function walkSlots(a1, a2) -- Line: 1303; upvalues: ReplicatedStorage (val), hardpointsFor (val), u195 (ref)
    local walk
    local Loadouts = ReplicatedStorage:FindFirstChild("Loadouts")

    function walk(a1_2, a2_2, a3)
        -- Line: 1305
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

    for i, v in ipairs(u195) do
        if walk(v, v.key, 0) then
            return
        end
    end
end

function u302.slots(a1) -- Line: 1332; upvalues: u193 (ref), walkSlots (val), ReplicatedStorage (val), u57 (val)
    local v1
    local sets = u193 and u193.sets

    if not sets then
        v1 = nil
    else
        local v2 = a1

        if not v2 then
            local sets_2 = u193 and u193.sets
            local v3 = sets_2 and #sets_2 or 0
            local v4 = tonumber(u193 and u193.active) or 0
            v2 = v4 >= 1 and v4 <= v3 and v4 or 0
        end

        v1 = sets[v2] or nil
    end

    local u34 = {}
    walkSlots(
        v1,
        function(a1, a2, a3, a4) -- Line: 1336; upvalues: u34 (val), ReplicatedStorage (upval), u57 (upval)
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

function u302.edit(a1)
    -- Line: 1350
    -- upvalues: u191 (ref), u200 (ref), u192 (ref), u198 (ref), u227 (ref), u197 (val), u223 (ref), u193 (ref)
    -- upvalues: u214 (ref), u274 (ref), walkSlots (val), u275 (ref)
    if u191 and u200 and u192 then
        if u198 then
            u227()
        end

        local v1 = u197[a1]

        if v1 and v1.hp then
            u223(v1)
            return
        end

        local sets = u193 and u193.sets
        local v2 = sets and #sets or 0
        local v3 = tonumber(u193 and u193.active) or 0
        v1 = v3 >= 1 and v3 <= v2 and v3 or 0

        if v1 == 0 then
            return
        end

        if u214 == a1 then
            u274()
            return
        end

        local u43 = nil
        v2 = walkSlots

        v2(
            u193 and u193.sets and u193.sets[tonumber(u193.active) or 1] or nil,
            function(a1_2, a2) -- Line: 1371; upvalues: a1 (val), u43 (ref)
                if a2 ~= a1 then
                    return false
                end

                u43 = a1_2

                return true
            end
        )

        if u43 then
            v2 = u275
            local v4 = not (u43.key == a1) and a1 or nil

            v2(v1, u43, nil, v4)
        end
    end
end

shared.loadoutpresets = u302

RunService.RenderStepped:Connect(function(a1) -- Line: 1386; upvalues: u191 (ref), u211 (val)
    if u191 and u191.picker.Visible then
        local Enabled, selected

        for i, v in ipairs(u211) do
            selected = v:FindFirstChild("selected")
            Enabled = selected and selected.Enabled and selected:FindFirstChildOfClass("UIGradient")

            if Enabled then
                Enabled.Rotation = (Enabled.Rotation + 28 * v1) % 360
            end
        end
    end
end)

local function applyPresetsUI() -- Line: 1399; upvalues: u191 (ref), u200 (ref), u302 (val), u201 (ref)
    if not u191 then
        return
    end

    local v1 = u200 and not u302.docked

    if u191.presets and u191.presets.Visible ~= v1 then
        u191.presets.Visible = v1
    end

    if u191.delete then
        local v2 = v1 and u201

        if u191.delete.Visible ~= v2 then
            u191.delete.Visible = v2
        end
    end
end

local function u322()
    -- Line: 1417
    -- upvalues: u191 (ref), u212 (val), u193 (ref), u201 (ref), u200 (ref), u302 (val), THEME (val), u74 (val)
    -- upvalues: u203 (val), connectActivated (val), selectPreset (val)
    if u191 and u191.presetlist and u191.presettemplate then
        local id, v1, v2, v3
        u191.presettemplate.Visible = false
        local v4 = u212

        for i = #v4, 1, -1 do
            v4[i]:Destroy()

            v4[i] = nil
        end

        local sets = u193 and u193.sets
        local v5 = sets and #sets or 0
        local v6 = tonumber(u193 and u193.active) or 0
        v4 = v6 >= 1 and v6 <= v5 and v6 or 0
        u201 = v4 > 0

        if u191 then
            v6 = u200 and not u302.docked

            if u191.presets and u191.presets.Visible ~= v6 then
                u191.presets.Visible = v6
            end

            if u191.delete then
                v5 = v6 and u201

                if u191.delete.Visible ~= v5 then
                    u191.delete.Visible = v5
                end
            end
        end

        local _ipairs = ipairs

        for i2 in _ipairs(
            u193 and u193.sets or {}
        ) do
            v1 = u191.presettemplate:Clone()
            table.insert(u212, v1)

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
            v1.Parent = u191.presetlist

            table.insert(
                u203,
                (connectActivated(
                    v1,
                    function() -- Line: 1444; upvalues: selectPreset (upval), i2 (val)
                        selectPreset(i2)
                    end
                ))
            )
        end
    end
end

local u330 = 0

local function fireNode(a1) -- Line: 1453; upvalues: u330 (ref), u223 (ref)
    if os.clock() - u330 < 0.2 then
        return
    end

    u330 = os.clock()
    u223(a1)
end

local function releaseNode(a1) -- Line: 1461
    a1.click.Disconnect()
    a1.btn:Destroy()
end

local function releaseAllNodes() -- Line: 1466; upvalues: u197 (val)
    for k, v in pairs(u197) do
        v.click.Disconnect()
        v.btn:Destroy()
    end

    table.clear(u197)
end

local function nodeBaseSize() -- Line: 1473; upvalues: heliloadouttemplate (ref)
    local Attribute = heliloadouttemplate:GetAttribute(if _G.PLATFORM ~= "mobile" then "pc" else "mobile")
    return not (typeof(Attribute) ~= "UDim2") and Attribute or heliloadouttemplate.Size
end

local function createNode(a1, a2)
    -- Line: 1478
    -- upvalues: heliloadouttemplate (ref), stripScaleAttributes (val), THEME_ALT (val), connectActivated (val)
    -- upvalues: u197 (val), u330 (ref), u223 (ref), u191 (ref)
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
        function() -- Line: 1506; upvalues: u197 (upval), a1 (val), u89 (val), u330 (upval), u223 (upval)
            if u197[a1] == u89 then
                if os.clock() - u330 < 0.2 then
                    return
                end

                u330 = os.clock()
                u223(u89)
            end
        end
    )
    u197[a1] = u89
    v2.Parent = u191.layer

    return u89
end

local function acquireNode(a1, a2) -- Line: 1517; upvalues: u197 (val), u191 (ref), createNode (val)
    local v1 = u197[a1]

    if v1 then
        if v1.btn.Parent == u191.layer and v1.sub == a2 then
            return v1
        end

        u197[a1] = nil
        v1.click.Disconnect()
        v1.btn:Destroy()
    end

    return (createNode(a1, a2))
end

local function u346(a1) -- Line: 1529; upvalues: u193 (ref), u197 (val), ReplicatedStorage (val), u57 (val)
    local Loadouts, hp, v1, v2, v3, v4, v5
    local v6 = a1
        or u193 and u193.sets and u193.sets[tonumber(u193.active) or 1] or nil

    for k, v in pairs(u197) do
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

function u227()
    -- Line: 1548
    -- upvalues: u198 (ref), u191 (ref), heliloadouttemplate (ref), u194 (ref), u197 (val), chassisModules (val)
    -- upvalues: u195 (ref), hardpointsFor (val), u193 (ref), createNode (val), u346 (ref), u202 (ref)
    u198 = false

    if u191 and heliloadouttemplate and u194 then
        local v1 = u194

        if v1:IsDescendantOf(workspace) then
            local Attribute, u51, walk
            v1 = u194 and u194:IsDescendantOf(workspace) and chassisModules(u194)
            u195 = v1 and hardpointsFor(v1) or {}
            local u24 = {}

            for i, v in ipairs(u194:GetDescendants()) do
                if v:IsA("Model") and v:GetAttribute("loadoutweapon") then
                    Attribute = v:GetAttribute("hardpoint")

                    if typeof(Attribute) == "string" then
                        u24[Attribute] = v
                    end
                end
            end

            if not u193 or not u193.sets then
                u51 = nil
            else
                u51 = u193.sets[tonumber(u193.active) or 1]

                if not u51 then
                    u51 = nil
                end
            end

            local u52 = {}

            function walk(a1, a2, a3, a4)
                -- Line: 1571
                -- upvalues: u52 (val), u197 (upval), u191 (upval), createNode (upval), u24 (val), u51 (val)
                -- upvalues: hardpointsFor (upval), walk (val)
                local v1
                u52[a2] = true
                local v2 = u197[a2]

                if not v2 then
                    v1 = createNode(a2, a3)
                elseif v2.btn.Parent ~= u191.layer or v2.sub ~= a3 then
                    u197[a2] = nil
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

            for i2, i3 in ipairs(u195) do
                walk(i3, i3.key, false, 0)
            end

            for k, j in pairs(u197) do
                if not u52[k] then
                    u197[k] = nil
                    j.click.Disconnect()
                    j.btn:Destroy()
                end
            end

            u346(u51)

            u202 = u202 + 1

            return
        end
    end

    for k2, k3 in pairs(u197) do
        k3.click.Disconnect()
        k3.btn:Destroy()
    end

    table.clear(u197)
end

function u223(a1)
    -- Line: 1600
    -- upvalues: u214 (ref), u274 (ref), HeliLoadout (val), u192 (ref), u193 (ref), u224 (ref), u191 (ref), u197 (val)
    -- upvalues: u275 (ref)
    if u214 == a1.key then
        u274()
        return
    end

    if not HeliLoadout then
        warn("[heliloadout garage] pylon click ignored: ReplicatedStorage.HeliLoadout is missing")
        return
    end

    if not u192 then
        warn("[heliloadout garage] pylon click ignored: no vehicle is bound")
        return
    end

    local u13 = u192
    local key = a1.key

    task.spawn(function()
        -- Line: 1617
        -- upvalues: HeliLoadout (upval), u13 (val), u192 (upval), u193 (upval), u224 (upval), u191 (upval)
        -- upvalues: u197 (upval), key (val), u275 (upval)
        local success, err = pcall(function() -- Line: 1618; upvalues: HeliLoadout (upval), u13 (upval)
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

        if u192 ~= u13 then
            return
        end

        u193 = err
        u224()

        if u191 and u191.panel then
            u191.panel.Visible = false
        end

        local v2 = u197[key]

        if v2 and v2.hp then
            local v3 = u275
            local hp = v2.hp
            local btn = v2.btn
            local v4 = v2.sub and key or nil

            v3(tonumber(err.active) or 1, hp, btn, v4)
        end
    end)
end

function u225(a1, a2, a3, a4, a5) -- Line: 1652; upvalues: HeliLoadout (val), u192 (ref), u193 (ref), u224 (ref)
    if not HeliLoadout then
        warn((("[heliloadout garage] cannot %*: ReplicatedStorage.HeliLoadout is missing"):format(a1)))
        return
    end

    if not u192 then
        return
    end

    local u14 = u192
    task.spawn(function()
        -- Line: 1662
        -- upvalues: HeliLoadout (upval), a1 (val), u14 (val), a2 (val), a3 (val), a4 (val), u192 (upval), u193 (upval)
        -- upvalues: u224 (upval), a5 (val)
        local success, err = pcall(function()
            -- Line: 1663
            -- upvalues: HeliLoadout (upval), a1 (upval), u14 (upval), a2 (upval), a3 (upval), a4 (upval)
            return HeliLoadout:InvokeServer(a1, u14, a2, a3, a4)
        end)

        if u192 ~= u14 then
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

        u193 = err
        u224()

        if a5 then
            a5()
        end
    end)
end

function u224()
    -- Line: 1684
    -- upvalues: u274 (ref), u203 (val), u194 (ref), chassisModules (val), u195 (ref), hardpointsFor (val), u294 (ref)
    -- upvalues: u295 (ref), u322 (ref), u198 (ref), u202 (ref)
    u274()

    local v1 = u203

    for i = #v1, 1, -1 do
        v1[i]:Disconnect()

        v1[i] = nil
    end

    v1 = u194 and u194:IsDescendantOf(workspace) and chassisModules(u194)
    u195 = v1 and hardpointsFor(v1) or {}

    u294()
    u295()
    u322()

    u198 = true
    u202 = u202 + 1
end

local function unwatchChassis() -- Line: 1695; upvalues: u207 (val), u208 (val)
    local v1 = u207

    for i = #v1, 1, -1 do
        v1[i]:Disconnect()

        v1[i] = nil
    end

    for k, v in pairs(u208) do
        v:Disconnect()

        u208[k] = nil
    end
end

local function watchMount(a1) -- Line: 1703; upvalues: u208 (val), markNodesDirty (val)
    if u208[a1] then
        return
    end

    u208[a1] = ((a1:GetAttributeChangedSignal("hardpoint")):Connect(markNodesDirty))
end

local function watchChassis(a1)
    -- Line: 1710
    -- upvalues: u207 (val), u208 (val), markNodesDirty (val), u198 (ref), u45 (val), u194 (ref), chassisKey (val)
    -- upvalues: u192 (ref), u233 (ref)
    local AttributeChangedSignal, v1
    table.insert(
        u207,
        (a1.DescendantAdded:Connect(function(a1)
            -- Line: 1713
            -- upvalues: u208 (upval), markNodesDirty (upval), u198 (upval), u45 (upval)
            if a1:IsA("Model") then
                if not u208[a1] then
                    u208[a1] = ((a1:GetAttributeChangedSignal("hardpoint")):Connect(markNodesDirty))
                end

                u198 = true

                return
            end

            if a1:IsA("Attachment") and u45[a1.Name] then
                u198 = true
            end
        end))
    )

    table.insert(
        u207,
        (a1.DescendantRemoving:Connect(function(a1) -- Line: 1724; upvalues: u208 (upval), u198 (upval), u45 (upval)
            if not a1:IsA("Model") then
                if a1:IsA("Attachment") and u45[a1.Name] then
                    u198 = true
                end

                return
            end

            local v1 = u208[a1]

            if v1 then
                v1:Disconnect()

                u208[a1] = nil
            end

            if not a1:GetAttribute("loadoutweapon") then
                return
            end

            u198 = true
        end))
    )

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("Model") and not u208[v] then
            v1 = u208
            AttributeChangedSignal = v:GetAttributeChangedSignal("hardpoint")
            v1[v] = (AttributeChangedSignal:Connect(markNodesDirty))
        end
    end

    for i2, i3 in ipairs({"HullStr", "TurretStr"}) do
        v1 = a1:FindFirstChild(i3)

        if v1 and v1:IsA("StringValue") then
            table.insert(
                u207,
                ((v1:GetPropertyChangedSignal("Value")):Connect(function()
                    -- Line: 1751
                    -- upvalues: u194 (upval), a1 (val), chassisKey (upval), u192 (upval), u233 (upval)
                    if u194 == a1 and (chassisKey(a1)) ~= u192 then
                        u233()
                    end
                end))
            )
        end
    end
end

local u361 = nil
local u362 = nil
local u363 = 0

local function u364()
    -- Line: 1770
    -- upvalues: u214 (ref), u192 (ref), u361 (ref), u196 (ref), u194 (ref), u362 (ref), u363 (ref), u207 (val)
    -- upvalues: u208 (val), u195 (ref), u193 (ref), u274 (ref), u203 (val), u209 (val), u210 (val), u212 (val)
    -- upvalues: u197 (val), u201 (ref), u191 (ref), u200 (ref), u302 (val), u202 (ref)
    if u214 and u192 then
        u361 = {key = u214, hull = u192, t = os.clock()}
        u196 = os.clock() + 6
    end

    local HullNode = u194 and (u194:FindFirstChild("HullNode") or u194.PrimaryPart)

    if HullNode and HullNode:IsA("BasePart") then
        local Position = HullNode.Position
        local v1 = (os.clock()) + 6
        u362 = Position
        u363 = v1
    end

    local v2 = u207

    for i = #v2, 1, -1 do
        v2[i]:Disconnect()

        v2[i] = nil
    end

    for k, v in pairs(u208) do
        v:Disconnect()

        u208[k] = nil
    end

    u194 = nil
    u195 = {}
    u192 = nil
    u193 = nil

    u274()

    v2 = u203

    for j = #v2, 1, -1 do
        v2[j]:Disconnect()

        v2[j] = nil
    end

    v2 = u209

    for k2 = #v2, 1, -1 do
        v2[k2]:Destroy()

        v2[k2] = nil
    end

    v2 = u210

    for n = #v2, 1, -1 do
        v2[n]:Destroy()

        v2[n] = nil
    end

    v2 = u212

    for m = #v2, 1, -1 do
        v2[m]:Destroy()

        v2[m] = nil
    end

    for k3, i5 in pairs(u197) do
        i5.click.Disconnect()
        i5.btn:Destroy()
    end

    table.clear(u197)

    u201 = false

    if u191 then
        local v3 = u200 and not u302.docked

        if u191.presets and u191.presets.Visible ~= v3 then
            u191.presets.Visible = v3
        end

        if u191.delete then
            v2 = v3 and u201

            if u191.delete.Visible ~= v2 then
                u191.delete.Visible = v2
            end
        end
    end

    u202 = u202 + 1

    if u191 then
        if u191.panel then
            u191.panel.Visible = false
        end

        if not u191 then
            return
        end

        local change = u191.change

        if change and change.Parent and change.Visible ~= false then
            change.Visible = false
        end

        local panel = u191.panel

        if panel and panel.Parent and panel.Visible then
            panel.Visible = false
        end
    end
end

local function warnNoHardpoints(a1, a2)
    -- Line: 1804
    -- upvalues: u219 (val), chassisModules (val), u45 (val), insideMountedItem (val)
    if a1 and not u219[a1] then
        u219[a1] = true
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
    -- Line: 1830
    -- upvalues: u207 (val), u208 (val), u194 (ref), watchChassis (val), chassisModules (val), u195 (ref)
    -- upvalues: hardpointsFor (val), u219 (val), u217 (ref), warnNoHardpoints (val), u198 (ref), u192 (ref), u191 (ref)
    -- upvalues: u361 (ref), u193 (ref), u274 (ref), u225 (ref), u226 (ref), u214 (ref), u224 (ref)
    local key
    local v1 = u207

    for i = #v1, 1, -1 do
        v1[i]:Disconnect()

        v1[i] = nil
    end

    for k, v in pairs(u208) do
        v:Disconnect()

        u208[k] = nil
    end

    u194 = a1
    watchChassis(a1)

    v1 = u194 and u194:IsDescendantOf(workspace) and chassisModules(u194)
    u195 = v1 and hardpointsFor(v1) or {}

    if not (#u195 > 0) then
        local u59 = u217
        task.delay(
            3,
            function()
                -- Line: 1840
                -- upvalues: u217 (upval), u59 (val), u194 (upval), a1 (val), chassisModules (upval), u195 (upval)
                -- upvalues: hardpointsFor (upval), warnNoHardpoints (upval), a2 (val), u198 (upval)
                if u217 == u59 and u194 == a1 then
                    local v1 = u194 and u194:IsDescendantOf(workspace) and chassisModules(u194)
                    u195 = v1 and hardpointsFor(v1) or {}

                    if #u195 == 0 then
                        warnNoHardpoints(a2, a1)
                        return
                    end

                    u198 = true
                end
            end
        )
    else
        u219[a2] = nil
    end

    v1 = a2 ~= u192
    u192 = a2

    if u191 then
        local change = u191.change

        if change and change.Parent and change.Visible ~= false then
            change.Visible = false
        end

        local panel = u191.panel

        if panel and panel.Parent and panel.Visible then
            panel.Visible = false
        end
    end

    if not u361 or u361.hull ~= a2 or not (os.clock() - u361.t < 6) then
        key = nil
    else
        key = u361.key

        if not key then
            key = nil
        end
    end

    u361 = nil

    if not v1 then
        u224()
        u226(key or u214)
    else
        u193 = nil
        u274()

        u198 = true
        u225(
            "get",
            nil,
            nil,
            nil,
            key
                and function() -- Line: 1863; upvalues: u226 (upval), key (ref)
                    u226(key)
                end
                or nil
        )
    end
end

local function resolveChassis(a1) -- Line: 1873; upvalues: u217 (ref), LocalPlayer (val), u218 (ref), chassisKey (val)
    local VehiclesGarage, v1, v2
    local v3 = os.clock() + 20

    while a1 == u217 do
        VehiclesGarage = workspace:FindFirstChild("VehiclesGarage")
        v2 = VehiclesGarage and VehiclesGarage:FindFirstChild("Chassis" .. LocalPlayer.Name)

        if not v2 then
            if v2 then
                u218 = nil
            end
        elseif v2 == u218 then
            v2 = nil
        elseif v2 then
            u218 = nil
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

function u233() -- Line: 1908; upvalues: u217 (ref), resolveChassis (val), bindVehicle (val), u364 (ref)
    u217 = u217 + 1
    local u2 = u217

    task.spawn(function()
        -- Line: 1912
        -- upvalues: resolveChassis (upval), u2 (val), u217 (upval), bindVehicle (upval), u364 (upval)
        local v1, v2 = resolveChassis(u2)

        if u2 ~= u217 then
            return
        end

        if v1 then
            bindVehicle(v1, v2)
            return
        end

        u364()
    end)
end

local function vehicleCentre() -- Line: 1925; upvalues: u194 (ref)
    local HullNode = u194 and (u194:FindFirstChild("HullNode") or u194.PrimaryPart)

    if HullNode and HullNode:IsA("BasePart") then
        return HullNode.Position
    end

    return u194 and u194:GetPivot().Position or nil
end

local function inVehicleZone() -- Line: 1933; upvalues: u194 (ref), CurrentCamera (val), u362 (ref), u363 (ref)
    local HullNode = u194 and (u194:FindFirstChild("HullNode") or u194.PrimaryPart)
    local Position = if not HullNode then
        u194 and u194:GetPivot().Position or nil
    else
        if not HullNode:IsA("BasePart") then
            u194 and u194:GetPivot().Position or nil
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

    local function near(a1) -- Line: 1945; upvalues: xPos (ref), yPos (ref), zPos (ref)
        local v1 = false

        if (math.abs(xPos - a1.X)) < 55 then
            v1 = false

            if (math.abs(yPos - a1.Y)) < 55 then
                v1 = (math.abs(zPos - a1.Z)) < 55
            end
        end

        return v1
    end

    local v1 = false
    local X = Position.X

    if (math.abs(xPos - X)) < 55 then
        v1 = false
        local Y = Position.Y

        if (math.abs(yPos - Y)) < 55 then
            local Z = Position.Z
            v1 = (math.abs(zPos - Z)) < 55
        end
    end

    if not v1 then
        v1 = false

        if u362 ~= nil then
            v1 = false

            if os.clock() < u363 then
                local v2 = u362
                v1 = false
                local X_2 = v2.X

                if (math.abs(xPos - X_2)) < 55 then
                    v1 = false
                    local Y_2 = v2.Y

                    if (math.abs(yPos - Y_2)) < 55 then
                        local Z_2 = v2.Z
                        v1 = (math.abs(zPos - Z_2)) < 55
                    end
                end
            end
        end
    end

    return v1
end

local function menuBlocking() -- Line: 1952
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
    -- Line: 1956
    -- upvalues: u191 (ref), u194 (ref), inVehicleZone (val), u200 (ref), u192 (ref), u195 (ref), u302 (val), u201 (ref)
    -- upvalues: heliloadouttemplate (ref), u199 (ref), u274 (ref), u198 (ref), u227 (ref), CurrentCamera (val)
    -- upvalues: u197 (val), u214 (ref)
    local WorldPosition, X_3, Y_3, basebg, baseicon, btn, hp, icon, mounted, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10,
        v11
    local v12 = false

    if u191 ~= nil then
        v12 = false

        if u194 ~= nil then
            v12 = u194:IsDescendantOf(workspace)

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

        if u192 ~= nil then
            v1 = #u195 > 0
        end
    end

    if u191 then
        v1 = v1 and not u302.docked

        if u191.presets and u191.presets.Visible ~= v1 then
            u191.presets.Visible = v1
        end

        if u191.delete then
            local v13 = v1 and u201

            if u191.delete.Visible ~= v13 then
                u191.delete.Visible = v13
            end
        end
    end

    if not v12 or not (heliloadouttemplate ~= nil) then
        u199 = false

        if _G.loadoutPickerShowing or u191 and u191.picker.Visible then
            u274()
        end

        if u191 then
            if u191.panel and u191.panel.Visible then
                u191.panel.Visible = false
            end

            if u191.layer.Visible then
                u191.layer.Visible = false
            end
        end

        return
    end

    if not u199 then
        u199 = true
        u191.gui.Enabled = true

        if u191 then
            local change = u191.change

            if change and change.Parent and change.Visible ~= false then
                change.Visible = false
            end

            local panel = u191.panel

            if panel and panel.Parent and panel.Visible then
                panel.Visible = false
            end
        end
    end

    if u198 then
        u227()
    end

    local layer = u191.layer

    if not layer.Visible then
        layer.Visible = true
    end

    local HullNode = u194 and (u194:FindFirstChild("HullNode") or u194.PrimaryPart)
    local Position = (if not HullNode then
        u194 and u194:GetPivot().Position or nil
    else
        if not HullNode:IsA("BasePart") then
            u194 and u194:GetPivot().Position or nil
        else
            HullNode.Position)
        or u194:GetPivot().Position
    local Position_2 = CurrentCamera.CFrame.Position
    local X = layer.AbsolutePosition.X
    local Y = layer.AbsolutePosition.Y
    local X_2 = u191.gui.AbsolutePosition.X
    local Y_2 = u191.gui.AbsolutePosition.Y

    for k, v in pairs(u197) do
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
                v4 = Position_2 - WorldPosition

                if 0.001 < v4.Magnitude then
                    v2 = (v3.Unit:Dot(v4.Unit)) < -0.35
                end
            end

            v3 = v2 and k ~= u214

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

            v4 = X_3 - X
            v5 = Y_3 - Y

            if v.offx ~= v4 or v.offy ~= v5 then
                v.offx = v4
                v.offy = v5
                v.btn.Position = UDim2.fromOffset(v4, v5)
            end

            if k == u214 then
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

                u191.focus.Position = UDim2.fromOffset(v6 - X_2, v7 - Y_2)
                u191.focus.Size = UDim2.fromOffset(v5, v5)
            end
        elseif v.shown then
            v.shown = false
            v.btn.Visible = false
        end
    end

    u191.focus.Visible = false
end)

local u391 = nil
local u392 = nil

local function nodeUnderCursor(a1, a2) -- Line: 2082; upvalues: PlayerGui (val), u191 (ref), u197 (val)
    local AbsolutePosition, AbsoluteSize, btn, v1, v2
    local v3 = false
    local success, err = pcall(function() -- Line: 2084; upvalues: PlayerGui (upval), a1 (val), a2 (val)
        return PlayerGui:GetGuiObjectsAtPosition(a1, a2)
    end)

    if success and err then
        local layer

        for i, v in ipairs(err) do
            if v == u191.layer then
                break
            end

            layer = u191.layer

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

    for k, i2 in pairs(u197) do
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

UserInputService.InputBegan:Connect(function(a1) -- Line: 2115; upvalues: u391 (ref), u392 (ref)
    if a1.UserInputType == Enum.UserInputType.MouseButton1
        or a1.UserInputType == Enum.UserInputType.Touch then
        local X = a1.Position.X
        local Y = a1.Position.Y
        u391 = X
        u392 = Y
    end
end)

UserInputService.InputEnded:Connect(function(a1)
    -- Line: 2121
    -- upvalues: u391 (ref), u392 (ref), u191 (ref), u199 (ref), nodeUnderCursor (val), u330 (ref), u223 (ref)
    if a1.UserInputType ~= Enum.UserInputType.MouseButton1
        and a1.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    local v1 = u391
    local v2 = u392
    u391 = nil
    u392 = nil

    if v1 and u191 and u199 then
        local X = a1.Position.X
        local Y = a1.Position.Y
        local v3 = math.abs(X - v1)

        if not (v3 > 12) then
            v3 = math.abs(Y - v2)

            if not (v3 > 12) then
                if u191.picker.Visible then
                    local picker = u191.picker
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

                if u191.presets and u191.presets.Visible then
                    local presets = u191.presets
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

                if u191.delete and u191.delete.Visible then
                    local delete = u191.delete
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
                    if os.clock() - u330 < 0.2 then
                        return
                    end

                    u330 = os.clock()
                    u223(v2)
                end
            end
        end
    end
end)

local function wireUI()
    -- Line: 2154
    -- upvalues: u191 (ref), u205 (val), connectActivated (val), u274 (ref), createPreset (val), removePreset (val)
    if u191.focus:IsA("GuiButton") then
        local v1 = u274
        table.insert(u205, (connectActivated(u191.focus, v1)))
    end

    local close = u191.picker:FindFirstChild("close", true)

    if close and close:IsA("GuiButton") then
        table.insert(u205, (connectActivated(close, u274)))
    end

    if u191.presetcreate and u191.presetcreate:IsA("GuiButton") then
        table.insert(u205, (connectActivated(u191.presetcreate, createPreset)))
    end

    if u191.delete and u191.delete:IsA("GuiButton") then
        table.insert(u205, (connectActivated(u191.delete, removePreset)))
    end
end

local function bindSlot5(a1)
    -- Line: 2173
    -- upvalues: PlayerGui (val), waitDescendant (val), u191 (ref), u220 (ref), u206 (val), connectActivated (val)
    -- upvalues: u225 (ref), u192 (ref), u274 (ref), u224 (ref)
    local Garage = PlayerGui:WaitForChild("Garage", 30)
    local v1 = Garage and waitDescendant(Garage, "Slot5", 20)
    local v2 = v1 and v1:FindFirstChild("loadouts", true)
    local options = v2 and v2:FindFirstChild("options")

    if u191 ~= a1 then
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

        if u191 then
            local change_2 = u191.change

            if change_2 and change_2.Parent and change_2.Visible ~= false then
                change_2.Visible = false
            end

            local panel = u191.panel

            if panel and panel.Parent and panel.Visible then
                panel.Visible = false
            end
        end

        for i, v in ipairs({a1.change, a1.panel}) do
            table.insert(
                u206,
                ((v:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 2210; upvalues: v (val)
                    if v.Visible then
                        v.Visible = false
                    end
                end))
            )
        end

        table.insert(
            u206,
            (connectActivated(
                a1.create,
                function() -- Line: 2221; upvalues: u225 (upval)
                    u225("create")
                end
            ))
        )

        if a1.change:IsA("GuiButton") then
            table.insert(
                u206,
                (connectActivated(
                    a1.change,
                    function() -- Line: 2229; upvalues: u192 (upval), a1 (val), u225 (upval), u274 (upval)
                    end
                ))
            )
        end

        u224()

        return a1.change
    end

    if not u220 then
        u220 = true
        warn("[heliloadout garage] PlayerGui.Garage Slot5.change / Slot5.loadouts.options(.create/.template) incomplete, the loadout-set panel stays disabled, pylon nodes are unaffected")
    end

    return nil
end

local function attachSlot5(a1) -- Line: 2247; upvalues: u191 (ref), bindSlot5 (val), PlayerGui (val), u206 (val)
    local Garage, v1, v2, v3

    while u191 == a1 do
        v2 = bindSlot5(a1)

        if not v2 then
            Garage = PlayerGui:FindFirstChild("Garage")

            while true do
                task.wait(1)

                if u191 ~= a1 then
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

                if u191 ~= a1 then
                    break
                end

                if not v2.Parent or not v2:IsDescendantOf(PlayerGui) then
                    v1 = a1
                    break
                end
            end
        end

        if u191 ~= v1 then
            return
        end

        v3 = u206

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
    -- Line: 2273
    -- upvalues: resolveUI (val), u191 (ref), wireUI (val), attachSlot5 (val), u198 (ref), PlayerGui (val), u205 (val)
    -- upvalues: u206 (val), u197 (val), u203 (val), u204 (val), u209 (val), u210 (val), u211 (val), u212 (val)
    -- upvalues: u213 (ref), u214 (ref), u215 (ref), u216 (ref), u199 (ref), u200 (ref), u201 (ref)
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
            u191 = v1
            wireUI()
            task.spawn(attachSlot5, v1)

            u198 = true

            repeat
                task.wait(0.5)
            until not u191.gui.Parent or not u191.gui:IsDescendantOf(PlayerGui)

            warn("[heliloadout garage] PlayerGui.loadout went away, rebinding the loadout UI")

            v3 = u205

            for i = #v3, 1, -1 do
                v3[i]:Disconnect()

                v3[i] = nil
            end

            v3 = u206

            for j = #v3, 1, -1 do
                v3[j]:Disconnect()

                v3[j] = nil
            end

            for k, v in pairs(u197) do
                v.click.Disconnect()
                v.btn:Destroy()
            end

            table.clear(u197)

            v3 = u203

            for k2 = #v3, 1, -1 do
                v3[k2]:Disconnect()

                v3[k2] = nil
            end

            v3 = u204

            for n = #v3, 1, -1 do
                v3[n]:Disconnect()

                v3[n] = nil
            end

            table.clear(u209)
            table.clear(u210)
            table.clear(u211)
            table.clear(u212)

            u213 = nil
            u214 = nil
            u215 = nil
            u216 = nil
            _G.loadoutPickerShowing = false
            u199 = false
            u200 = false
            u201 = false
            u191 = nil
        end
    end
end)

task.spawn(function() -- Line: 2314; upvalues: u233 (ref)
    local VehiclesGarage = workspace:WaitForChild("VehiclesGarage", 60)

    if not VehiclesGarage then
        warn("[heliloadout garage] workspace.VehiclesGarage missing, the loadout UI has no vehicle to bind to")
        return
    end

    VehiclesGarage.ChildAdded:Connect(u233)
    VehiclesGarage.ChildRemoved:Connect(u233)
    u233()
end)

task.spawn(function() -- Line: 2326; upvalues: u217 (ref), u218 (ref), LocalPlayer (val), u364 (ref), u233 (ref)
    repeat
        task.wait()
    until shared.selectedslot

    ;(shared.selectedslot:GetPropertyChangedSignal("Value")):Connect(function()
        -- Line: 2331
        -- upvalues: u217 (upval), u218 (upval), LocalPlayer (upval), u364 (upval), u233 (upval)
        u217 = u217 + 1
        local VehiclesGarage = workspace:FindFirstChild("VehiclesGarage")
        u218 = VehiclesGarage and VehiclesGarage:FindFirstChild("Chassis" .. LocalPlayer.Name) or nil

        u364()
        u233()
    end)
end)