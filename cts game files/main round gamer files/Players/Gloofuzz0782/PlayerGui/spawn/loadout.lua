-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.spawn.loadout
-- Decompile time: 81.52 ms

local v1
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local u30 = Players.LocalPlayer:WaitForChild("PlayerGui")
local Parent = script.Parent
local dock = Parent:WaitForChild("dock")
local top = Parent:WaitForChild("top")
local bottom = Parent:WaitForChild("bottom")
local mappreview = ((Parent:WaitForChild("side")):WaitForChild("mapcard")):WaitForChild("mappreview")
local minimap = mappreview.Parent:WaitForChild("minimap")
local camo = dock:WaitForChild("camo")
local pylons = Parent:WaitForChild("pylons")
local focus = pylons:WaitForChild("focus")
local heliloadouttemplate = ReplicatedStorage:WaitForChild("heliloadouttemplate")
local loadout = dock:WaitForChild("loadout")
local body = loadout:WaitForChild("body")
local top_2 = body:WaitForChild("top")
local title = top_2:WaitForChild("title")
local template = top_2:WaitForChild("template")
local create = top_2:WaitForChild("create")
local remove = top_2:WaitForChild("remove")
local picker = Parent:WaitForChild("picker")
local topbar = picker:WaitForChild("topbar")
local header = topbar:WaitForChild("header")
local detail = topbar:WaitForChild("detail")
local close = topbar:WaitForChild("close")
local list = picker:WaitForChild("list")
local template_2 = list:WaitForChild("template")
local tankpreview = (shared.spawnroom or workspace:WaitForChild("spawn_room")):WaitForChild("tankpreview")
local u151 = ReplicatedStorage:WaitForChild("THEME")
local THEME_ALT = ReplicatedStorage:WaitForChild("THEME_ALT")
local Notification = require(ReplicatedStorage:WaitForChild("Notification"))
local Notifications = (u30:WaitForChild("Notifications")):WaitForChild("Notifications")
local u177 = Parent:GetAttribute("pve") == true
local u178 = {
    Missile = true,
    Rocket = true,
    Gun = true,
    Bomb = true,
    Pylon = true,
}
local u184 = {"Pylon", "Missile", "Rocket", "Gun", "Bomb"}
local u190 = {"Caps", "progress", "extra", "timers", "modifiers"}
local u196 = {
    Missile = "M",
    Rocket = "R",
    Gun = "G",
    Bomb = "B",
    Pylon = "P",
}
local u202 = {Rocket = "rbxassetid://108669069345174", Missile = "rbxassetid://78611387672975"}
local u205 = {
    IR = "rgb(255, 100, 100)",
    ARH = "rgb(120, 200, 255)",
    SARH = "rgb(120, 200, 255)",
    ARM = "rgb(255, 200, 90)",
    SALH = "rgb(160, 255, 160)",
    Laser = "rgb(160, 255, 160)",
    TV = "rgb(200, 160, 255)",
    MCLOS = "rgb(200, 200, 200)",
    SACLOS = "rgb(200, 200, 200)",
}
local u215 = {"BasePart", "Model", "Folder", "DataModelMesh", "Decal", "Texture", "SurfaceAppearance"}
local u227 = Color3.fromRGB(255, 82, 47)
local u228 = {
    gap = 5,
    bar = {k = 0.052, min = 24, max = 36},
    node = {
        k = 0.68,
        ref = 1080,
        min = 24,
        max = 40,
        sub = 0.75,
        focus = 1.25,
        hot = 1.12,
        dimbg = 0.45,
        dimicon = 0.55,
        push = 1.1,
        passes = 3,
        side = 0.75,
    },
    row = {
        k = 0.075,
        min = 28,
        max = 44,
        top = 0.6,
        topmin = 18,
        topmax = 26,
        w = 7,
        wmin = 200,
        wmax = 340,
        show = 6.5,
    },
}
local ImageLabel = heliloadouttemplate:FindFirstChildWhichIsA("ImageLabel")
local u238 = {
    panel = loadout.Size,
    nodesize = heliloadouttemplate.Size.X.Offset,
    nodebg = heliloadouttemplate.BackgroundTransparency,
    nodecol = heliloadouttemplate.BackgroundColor3,
}
u238.nodeicon = ImageLabel and ImageLabel.ImageTransparency or 0
u238.nodeimage = ImageLabel and ImageLabel.Image or ""
local u259 = nil
local u260 = nil
local u261 = nil
local u262 = nil
local u263 = {}
local u264 = {}
local u265 = {}
local u266 = nil
local u267 = nil
local u268 = nil
local u269 = {}
local u270 = {}
local u271 = nil
local u272 = nil
local u273 = nil
local u274 = {}
local u275 = nil
local u276 = nil
local u277 = 0
local u278 = 0
local u279 = {}
local u280 = {}
local u284 = setmetatable(
    {},
    {__mode = "k"}
)
local u285 = {}
local u286 = {}
local u287 = {}
local u288 = {}
local u289 = {}
local u290 = {}
local u291 = 0
local u292 = false
local u293 = nil

function hullsdir() -- Line: 152; upvalues: ReplicatedStorage (val)
    return ReplicatedStorage:FindFirstChild("Hulls")
end

function turretsdir() -- Line: 156; upvalues: ReplicatedStorage (val)
    return ReplicatedStorage:FindFirstChild("Turrets")
end

function itemsdir() -- Line: 160; upvalues: ReplicatedStorage (val)
    return ReplicatedStorage:FindFirstChild("Loadouts")
end

function item(a1) -- Line: 164
    local v1 = itemsdir()

    if typeof(a1) == "string" and v1 then
        return v1:FindFirstChild(a1)
    end

    return nil
end

function byname(a1, a2) -- Line: 172
    return a1.Name < a2.Name
end

function pveallowed() -- Line: 178; upvalues: u177 (val)
    local v1 = u177

    if not v1 then
        v1 = true

        if workspace:GetAttribute("custom") ~= true then
            v1 = game:GetService("RunService"):IsStudio()
        end
    end

    return v1
end

function locked(a1) -- Line: 182
    local v1 = not pveallowed()

    if v1 then
        v1 = false

        if a1 ~= nil then
            v1 = a1:GetAttribute("PvE") == true
        end
    end

    return v1
end

function vehiclehardpoints(a1) -- Line: 186; upvalues: u178 (val)
    local v1, v2
    local v3 = {}

    for k, v in pairs(a1) do
        v1 = {}

        for k2, i in pairs(v.model:GetDescendants()) do
            if i:IsA("Attachment")
                and u178[i.Name]
                and i.Parent
                and i.Parent:IsA("BasePart") then
                table.insert(v1, i)
            end
        end

        table.sort(
            v1,
            function(a1, a2) -- Line: 198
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

        v2 = {}

        for k3, j in pairs(v1) do
            v2[j.Name] = (v2[j.Name] or 0) + 1
            table.insert(
                v3,
                {
                    key = ("%*#%*"):format(j.Name, v.base + v2[j.Name]),
                    att = j,
                    type = j.Name,
                    role = v.role,
                }
            )
        end
    end

    return v3
end

function hardpoints(a1) -- Line: 222
    return vehiclehardpoints({{base = 0, role = "hull", model = a1}})
end

function templatemods() -- Line: 226; upvalues: u260 (ref), u261 (ref)
    local v1 = hullsdir()
    local v2 = v1 and u260 and v1:FindFirstChild(u260) or nil

    if not v2 then
        return nil
    end

    v1 = {{base = 0, role = "hull", model = v2}}
    v2 = turretsdir()
    local v3 = v2 and u261 and v2:FindFirstChild(u261) or nil

    if v3 then
        table.insert(
            v1,
            {base = 100, role = "turret", model = v3}
        )
    end

    return v1
end

function previewmods(a1) -- Line: 243; upvalues: u260 (ref), u261 (ref)
    local Attribute
    local v1 = {}

    for k, v in pairs(a1:GetChildren()) do
        Attribute = v:GetAttribute("lomodule")

        if typeof(Attribute) == "string" then
            v1[Attribute] = v1[Attribute] or v
        end
    end

    local hull = v1.hull or u260 and a1:FindFirstChild(u260) or nil
    v1.hull = hull

    if u261 and not v1.turret then
        for k2, i in pairs(a1:GetChildren()) do
            if i.Name == u261 and i ~= v1.hull then
                v1.turret = i
                return v1
            end
        end
    end

    return v1
end

function mountpart(a1, a2) -- Line: 268
    local PrimaryPart = a1:IsA("Model") and a1.PrimaryPart

    if PrimaryPart and PrimaryPart.Name == a2 and PrimaryPart:FindFirstChildWhichIsA("Attachment") then
        return PrimaryPart
    end

    return nil
end

function fitsas(a1, a2) -- Line: 278; upvalues: u184 (val)
    if not a1 then
        return nil
    end

    if a2 == "Pylon" then
        for k, v in pairs(u184) do
            if mountpart(a1, v) then
                return v
            end
        end

        return nil
    end

    if mountpart(a1, a2) and not mountpart(a1, "Pylon") then
        return a2
    end

    return nil
end

function allowedof(a1) -- Line: 296; upvalues: u284 (val)
    local err, success, v1, v2
    local v3 = u284[a1]

    if v3 ~= nil then
        return v3 or nil
    end

    v3 = false

    for k, v in pairs(a1:GetChildren()) do
        if v:IsA("ModuleScript") and v.Name:lower() == "allowed" then
            success, err = pcall(require, v)

            if not success or typeof(err) ~= "table" then
                break
            end

            v2 = {}
            v1 = 0

            for k2, i in pairs(err) do
                if typeof(i) == "string" then
                    v2[(i:lower())] = true
                    v1 = v1 + 1
                end
            end

            if not (v1 > 0) then
                break
            end

            v3 = v2
            break
        end
    end

    u284[a1] = v3

    return v3 or nil
end

function massof(a1, a2) -- Line: 331
    local v1 = tonumber((a1:GetAttribute("Mass")))

    if not v1 and a2 == "Pylon" then
        v1 = 0
    end

    return v1
end

function classify(a1) -- Line: 341
    local v1, v2
    local v3 = itemsdir()
    local v4 = {}
    local v5 = {}
    local v6 = {}

    if not v3 then
        return v4, v5, v6
    end

    local v7 = tonumber((a1:GetAttribute("MaxLoad"))) or (1 / 0)
    local v8 = allowedof(a1)

    for k, v in pairs(v3:GetChildren()) do
        v1 = fitsas(v, a1.Name)

        if v1 then
            if not v8 or v8[v.Name:lower()] then
                v2 = massof(v, v1)

                if v2 then
                    if v7 < v2 then
                        table.insert(v6, v)
                    elseif not locked(v) then
                        table.insert(v4, v)
                    else
                        table.insert(v5, v)
                    end
                end
            end
        end
    end

    table.sort(v4, byname)
    table.sort(v5, byname)
    table.sort(v6, byname)

    return v4, v5, v6
end

function activeidx() -- Line: 376; upvalues: u262 (ref)
    local sets = u262 and u262.sets
    local v1 = not (typeof(sets) ~= "table") and #sets or 0
    local v2 = u262 and tonumber(u262.active) or 0

    return v2 >= 1 and v2 <= v1 and v2 or 0
end

function activeset() -- Line: 384; upvalues: u262 (ref)
    local v1 = activeidx()
    return v1 > 0 and u262.sets[v1] or nil
end

function haslocked(a1) -- Line: 390
    if not a1 then
        return false
    end

    for k, v in pairs(a1) do
        if locked(item(v)) then
            return true
        end
    end

    return false
end

function segparts(a1) -- Line: 402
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

function segshort(a1) -- Line: 416; upvalues: u196 (val)
    local v1
    local v2, v3, v4 = segparts(a1)

    if not v2 then
        v1 = a1
    else
        local v5 = u196[v2] or v2:sub(1, 1)
        v1 = ("%*%*%*"):format(if not v4 then "" else "T", v5, v3) or a1
    end

    return v1
end

function idof(a1) -- Line: 422
    return (a1:gsub("%.", "/"))
end

function seglabel(a1) -- Line: 426
    local v1, v2, v3 = segparts(a1)
    return v1 and ("%*%* %*"):format(if not v3 then "" else "TURRET ", v1:upper(), v2)
        or a1:upper()
end

function keylabel(a1) -- Line: 432
    local v1 = a1:split(".")
    local v2 = {}

    for k, v in pairs(v1) do
        table.insert(v2, not (k ~= #v1) and seglabel(v) or segshort(v))
    end

    return table.concat(v2, " · ")
end

function iconof(a1, a2) -- Line: 443; upvalues: u202 (val)
    local v1 = item(a1)
    local Attribute = v1 and v1:GetAttribute("Icon")

    if typeof(Attribute) ~= "string" or Attribute == "" then
        Attribute = u202[a2]
    end

    return Attribute or ""
end

function plain(a1) -- Line: 454
    return (a1:gsub("<[^>]->", ""))
end

function seekerof(a1) -- Line: 458; upvalues: ReplicatedStorage (val)
    local Config, Shells, v1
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

    local VehicleModuleScripts = ReplicatedStorage:FindFirstChild("VehicleModuleScripts")
    local ATGMTypes = VehicleModuleScripts and VehicleModuleScripts:FindFirstChild("ATGMTypes")
    v1 = ATGMTypes
        and (not (typeof(Attribute_2) ~= "string" or Attribute_2 == "")
            and ATGMTypes:FindFirstChild(Attribute_2)
            or ATGMTypes:FindFirstChild(a1.Name))

    if not v1 then
        return nil
    end

    local Attribute_3 = v1:GetAttribute("SeekerType")

    return not (typeof(Attribute_3) ~= "string") and not (Attribute_3 == "") and Attribute_3 or "IR"
end

function tagsof(a1, a2) -- Line: 492; upvalues: u205 (val)
    local v1 = {}
    local Attribute = a1:GetAttribute("MunitionType")

    if typeof(Attribute) == "string" and Attribute ~= "" then
        table.insert(v1, Attribute)
    end

    local v2 = seekerof(a1)

    if v2 then
        if typeof(Attribute) ~= "string" or plain(Attribute) ~= v2 then
            table.insert(v1, (("<font color=\"%*\">%*</font>"):format(u205[v2] or "rgb(220, 220, 220)", v2)))
        end
    end

    v2 = tonumber((a1:GetAttribute("Tier")))

    if v2 then
        table.insert(v1, (("<font color=\"rgb(255, 200, 90)\">T%*</font>"):format(v2)))
    end

    v2 = tonumber((a1:GetAttribute("Mass")))

    if v2 then
        table.insert(v1, a2 and a2 < v2 and ("<font color=\"rgb(255, 82, 47)\">%*KG</font>"):format(v2) or ("%*KG"):format(v2))
    end

    if locked(a1) then
        table.insert(v1, "<font color=\"rgb(255, 82, 47)\">PVE ONLY</font>")
    end

    return table.concat(v1, " | ")
end

function say(a1) -- Line: 525; upvalues: Notification (val), Notifications (val), u227 (val)
    Notification.New(
        Notifications,
        a1,
        false,
        {TextColor3 = u227}
    )
end

function clear(a1, a2) -- Line: 529
    for k, v in pairs(a2) do
        v:Disconnect()
    end

    table.clear(a2)

    for k2, i in pairs(a1) do
        i:Destroy()

        a1[k2] = nil
    end
end

function buildentries() -- Line: 542; upvalues: u264 (ref), u265 (ref)
    local add
    u264 = {}
    u265 = {}
    local v1 = templatemods()

    if not v1 then
        return
    end

    local u5 = activeset()

    function add(a1, a2, a3, a4) -- Line: 552; upvalues: u264 (upval), u265 (upval), u5 (val), add (val)
        local v1 = {
            key = a2,
            seg = a1.key,
            type = a1.type,
            att = a1.att,
            role = a1.role,
            depth = a3,
            parent = a4,
        }
        table.insert(u264, v1)

        u265[a2] = v1
        v1 = u5 and item(u5[a2])

        if a3 < 8 and v1 and fitsas(v1, a1.type) == "Pylon" then
            local v2

            for k, v in pairs(hardpoints(v1)) do
                v2 = ("%*.%*"):format(a2, v.key)
                add(v, v2, a3 + 1, a2)
            end
        end
    end

    local v2 = vehiclehardpoints(v1)

    for k, v in pairs(v2) do
        if v.type == "Pylon" then
            add(v, v.key, 0, nil)
        end
    end

    for k2, i in pairs(v2) do
        if i.type ~= "Pylon" then
            add(i, i.key, 0, nil)
        end
    end
end

function dress(a1, a2, a3) -- Line: 582; upvalues: u238 (val), u227 (val)
    local v1 = a3 and a3[a2.key]
    local v2 = v1 and iconof(v1, a2.type) or ""
    local ImageLabel = a1:FindFirstChildWhichIsA("ImageLabel")

    if ImageLabel then
        ImageLabel.Image = not (v2 == "") and v2 or u238.nodeimage
    end

    a1.BackgroundColor3 = locked(item(v1)) and u227 or u238.nodecol
end

function hover(a1, a2, a3) -- Line: 594; upvalues: UserInputService (val)
    table.insert(
        a3,
        (a1.MouseEnter:Connect(function() -- Line: 595; upvalues: UserInputService (upval), a2 (val)
            if (UserInputService:GetLastInputType()) == Enum.UserInputType.Touch then
                return
            end

            sethot(a2)
        end))
    )

    table.insert(
        a3,
        (a1.MouseLeave:Connect(function() -- Line: 601; upvalues: a2 (val)
            unhot(a2)
        end))
    )

    table.insert(
        a3,
        (a1.SelectionGained:Connect(function() -- Line: 605; upvalues: a2 (val)
            sethot(a2)
        end))
    )

    table.insert(
        a3,
        (a1.SelectionLost:Connect(function() -- Line: 609; upvalues: a2 (val)
            unhot(a2)
        end))
    )
end

function lit(a1, a2) -- Line: 614; upvalues: UserInputService (val), u151 (val)
    local u2 = nil

    local function on() -- Line: 617; upvalues: u2 (ref), UserInputService (upval), a1 (val), u151 (upval)
        if not u2 and (UserInputService:GetLastInputType()) ~= Enum.UserInputType.Touch then
            u2 = a1.BackgroundColor3
            a1.BackgroundColor3 = u2:Lerp(u151.Value, 0.3)
        end
    end

    local function off() -- Line: 624; upvalues: u2 (ref), a1 (val)
        if not u2 then
            return
        end

        a1.BackgroundColor3 = u2
        u2 = nil
    end

    table.insert(a2, (a1.MouseEnter:Connect(on)))
    table.insert(a2, (a1.MouseLeave:Connect(off)))
    table.insert(a2, (a1.SelectionGained:Connect(on)))
    table.insert(a2, (a1.SelectionLost:Connect(off)))
end

function buildnodes()
    -- Line: 637
    -- upvalues: u285 (val), u286 (val), u280 (val), u264 (ref), heliloadouttemplate (val), pylons (val)
    local v1
    clear(u285, u286)
    table.clear(u280)

    local v2 = activeset()

    for k, v in pairs(u264) do
        v1 = heliloadouttemplate:Clone()
        v1.Name = idof(v.key)
        v1.Visible = false
        v1.Selectable = true

        dress(v1, v, v2)

        v1.Parent = pylons
        u285[v.key] = v1

        table.insert(
            u286,
            (v1.Activated:Connect(function() -- Line: 656; upvalues: v (val)
                openpicker(v.key)
            end))
        )

        hover(v1, v.key, u286)
    end
end

function buildchips()
    -- Line: 664
    -- upvalues: u289 (val), u290 (val), u262 (ref), template (val), THEME_ALT (val), top_2 (val), create (val)
    -- upvalues: remove (val)
    local Value, v1, v2
    clear(u289, u290)

    local sets = u262 and u262.sets
    local v3 = not (typeof(sets) ~= "table") and #sets or 0
    local v4 = activeidx()

    for i = 1, v3 do
        v1 = template:Clone()
        v2 = i == v4
        v1.Name = ("set%*"):format(i)
        v1.LayoutOrder = i
        v1.Text = tostring(i)
        Value = v2 and THEME_ALT.Value or template.BackgroundColor3
        v1.BackgroundColor3 = Value
        v1.BackgroundTransparency = if not v2 then template.BackgroundTransparency else 0
        v1.Visible = true
        v1.Parent = top_2
        u289[i] = v1

        lit(v1, u290)

        table.insert(
            u290,
            (v1.Activated:Connect(function() -- Line: 687; upvalues: i (val)
                if activeidx() == i then
                    return
                end

                op(
                    "select",
                    i,
                    nil,
                    nil,
                    function() -- Line: 690
                        if haslocked(activeset()) then
                            say("This loadout has PvE only weapons. It cannot spawn in battles!")
                        end
                    end
                )
            end))
        )
    end

    local v5 = false

    if u262 ~= nil then
        v5 = v3 < 9
    end

    create.Visible = v5
    remove.Visible = v4 > 0
end

function hullpaint(a1) -- Line: 702
    for k, v in pairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and v:GetAttribute("Color") == true then
            return v.Color, v.MaterialVariant
        end
    end

    return nil, nil
end

function paintable(a1) -- Line: 712
    local Attribute = a1:GetAttribute("Color")

    if typeof(Attribute) == "boolean" then
        return Attribute
    end

    return a1:IsA("MeshPart") and a1.BrickColor.Name == "Sand green"
end

function paintitem(a1, a2, a3) -- Line: 722
    if not a2 then
        return
    end

    for k, v in pairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and paintable(v) then
            v.Color = a2
            v.MaterialVariant = a3 or ""

            v:SetAttribute("Color", true)
        end
    end
end

function strip(a1) -- Line: 734; upvalues: u178 (val), u215 (val)
    local v1

    for k, v in pairs(a1:GetDescendants()) do
        if v:IsA("BasePart") then
            v.Anchored = true
            v.CanCollide = false
            v.CanQuery = false
            v.CanTouch = false
            v.Massless = true
        elseif not v:IsA("Attachment") then
            v1 = false

            for k2, i in pairs(u215) do
                if v:IsA(i) then
                    v1 = true
                    break
                end
            end

            if not v1 then
                v:Destroy()
            end
        elseif not u178[v.Name] then
            v1 = false

            for k3, j in pairs(u215) do
                if v:IsA(j) then
                    v1 = true
                    break
                end
            end

            if not v1 then
                v:Destroy()
            end
        end
    end
end

function attcf(a1) -- Line: 762; upvalues: u270 (val), u269 (val), u274 (val)
    local v1

    if a1.depth ~= 0 then
        v1 = u274[a1.parent]
        local v2 = v1 and v1.hps[a1.seg]

        return v2 and v2.Parent and v2.WorldCFrame or nil
    end

    v1 = u270[a1.key]

    if v1 and v1.Parent then
        return v1.WorldCFrame
    end

    v1 = u269[a1.role]

    return v1 and v1 * a1.att.WorldCFrame or nil
end

function locate() -- Line: 781; upvalues: u264 (ref)
    local v1

    for k, v in pairs(u264) do
        v1 = attcf(v)
        v.pos = v1 and v1.Position or nil
    end
end

function unmount()
    -- Line: 789
    -- upvalues: u274 (val), u275 (ref), u273 (ref), u268 (ref), u269 (val), u270 (val), u271 (ref), u272 (ref)
    for k, v in pairs(u274) do
        v.model:Destroy()
    end

    table.clear(u274)

    if u275 then
        u275:Destroy()

        u275 = nil
    end

    u273 = nil
    u268 = nil

    table.clear(u269)
    table.clear(u270)

    u271 = nil
    u272 = nil
end

function setsig() -- Line: 809; upvalues: u259 (ref)
    local v1
    local v2 = {}
    local _pairs = pairs

    for k, v in _pairs(
        activeset() or {}
    ) do
        v1 = tostring(v)
        table.insert(v2, (("%*=%*"):format(k, v1)))
    end

    table.sort(v2)

    return (("%*|%*"):format(u259, (table.concat(v2, ";"))))
end

function mount()
    -- Line: 821
    -- upvalues: tankpreview (val), u273 (ref), u275 (ref), u269 (val), u270 (val), u268 (ref), u271 (ref), focus (val)
    -- upvalues: u264 (ref), u274 (val)
    local loaded = tankpreview:FindFirstChild("loaded")
    local v1 = templatemods()
    local v2 = loaded and previewmods(loaded) or {}
    local hull = v2.hull

    if v1 and hull then
        local v3, v4, v5
        local v6 = setsig()

        if v6 == u273 and u275 and u275.Parent == loaded then
            locate()
            return
        end

        unmount()

        u273 = v6
        v6 = {}

        for k, v in pairs(v1) do
            v3 = v2[v.role]

            if v3 then
                u269[v.role] = (v3:GetPivot()) * v.model:GetPivot():Inverse()
                table.insert(
                    v6,
                    {model = v3, base = v.base, role = v.role}
                )
            end
        end

        for k2, i in pairs(vehiclehardpoints(v6)) do
            u270[i.key] = i.att
        end

        u268 = u269.hull
        u271 = hull:GetPivot().Position
        u275 = focus:Clone()
        u275.Enabled = false
        u275.Parent = loaded
        v6 = activeset()
        local v7, v8 = hullpaint(hull)

        for k3, j in pairs(u264) do
            v5 = attcf(j)
            v2 = v6 and item(v6[j.key])
            v1 = v2 and fitsas(v2, j.type)

            if v5 and v1 then
                v4 = v2:Clone()
                v2 = mountpart(v4, v1)
                v1 = v2 and v2:FindFirstChildWhichIsA("Attachment")

                if v1 then
                    v4:PivotTo(v5 * v1.CFrame:Inverse() * v2.CFrame:Inverse() * (v4:GetPivot()))
                    strip(v4)
                    paintitem(v4, v7, v8)

                    v4.Parent = loaded
                    v5 = {}

                    for k4, k5 in pairs(hardpoints(v4)) do
                        v5[k5.key] = k5.att
                    end

                    u274[j.key] = {model = v4, hps = v5}
                else
                    v4:Destroy()
                end
            end
        end

        locate()

        return
    end

    unmount()
    locate()
end

function shown() -- Line: 904; upvalues: Parent (val), dock (val), u259 (ref), u264 (ref)
    local Enabled = Parent.Enabled

    if Enabled then
        Enabled = dock.Visible

        if Enabled then
            Enabled = false

            if dock:GetAttribute("loadout") == true then
                Enabled = false

                if u259 ~= nil then
                    Enabled = #u264 > 0
                end
            end
        end
    end

    return Enabled
end

function refresh()
    -- Line: 909
    -- upvalues: u259 (ref), u264 (ref), Parent (val), loadout (val), u292 (ref), pylons (val), u268 (ref), u267 (ref)
    -- upvalues: picker (val)
    local v1

    if u259 == nil then
        v1 = nil
    else
        v1 = true

        if not (#u264 > 0) then
            v1 = nil
        end
    end

    if Parent:GetAttribute("hasloadout") ~= v1 then
        Parent:SetAttribute("hasloadout", v1)
    end

    v1 = shown()
    local Visible = loadout.Visible
    loadout.Visible = v1 and not u292 and not crowded()
    pylons.Visible = v1 and u268 ~= nil

    if loadout.Visible and not Visible then
        task.defer(fitpanel)
    end

    if pylons.Visible then
        return
    end

    u267 = nil

    if picker.Visible then
        closepicker()
    end
end

function refreshtitle() -- Line: 935; upvalues: u267 (ref), u266 (ref), u265 (ref), title (val), u262 (ref)
    local v1 = u267 or u266
    local v2 = v1 and u265[v1]
    v1 = activeset()

    if v2 then
        local v3 = v1 and v1[v2.key]
        local v4 = v3 and v3:upper() or "EMPTY"

        if locked(item(v3)) then
            v4 = ("<font color=\"rgb(255, 82, 47)\">%*</font>"):format(v4)
        end

        title.Text = ("%* // %*"):format(keylabel(v2.key), v4)

        return
    end

    if not u262 then
        title.Text = "LOADOUT"
        return
    end

    v2 = activeidx()

    if v2 == 0 then
        title.Text = "LOADOUT // NO PRESET"
        return
    end

    if haslocked(v1) then
        title.Text = "LOADOUT // <font color=\"rgb(255, 82, 47)\">PVE ONLY</font>"
        return
    end

    title.Text = ("LOADOUT // PRESET %*"):format(v2)
end

function style() -- Line: 968; upvalues: u285 (val), u266 (ref), u267 (ref), u275 (ref), u274 (val)
    local v1

    for k, v in pairs(u285) do
        v1 = if k ~= u266 then if k ~= u267 then 1 else 2 else 3
        v.ZIndex = v1
    end

    if u275 then
        local v2 = u266 and u274[u266]
        u275.Adornee = v2 and v2.model or nil
        u275.Enabled = u275.Adornee ~= nil
    end

    refreshtitle()
end

function sethot(a1) -- Line: 983; upvalues: u267 (ref)
    if u267 == a1 then
        return
    end

    u267 = a1
    style()
end

function unhot(a1) -- Line: 991; upvalues: u267 (ref)
    if u267 ~= a1 then
        return
    end

    u267 = nil
    style()
end

function rowheight() -- Line: 999; upvalues: dock (val), u228 (val)
    return (math.clamp(math.floor(dock.AbsoluteSize.Y * u228.row.k), u228.row.min, u228.row.max))
end

function fitpicker()
    -- Line: 1003
    -- upvalues: picker (val), u228 (val), list (val), u287 (val), u277 (ref), u278 (ref), topbar (val)
    if not picker.Visible then
        return
    end

    local v1 = rowheight()
    local v2 = math.clamp(math.floor(v1 * u228.row.top), u228.row.topmin, u228.row.topmax)
    local UIPadding = picker:FindFirstChildOfClass("UIPadding")
    local UIPadding_2 = list:FindFirstChildOfClass("UIPadding")
    local UIListLayout = list:FindFirstChildOfClass("UIListLayout")
    local v3 = UIPadding and UIPadding.PaddingTop.Offset + UIPadding.PaddingBottom.Offset
        or 0
    local v4 = UIPadding_2
        and UIPadding_2.PaddingTop.Offset + UIPadding_2.PaddingBottom.Offset
        or 0
    local Offset = UIListLayout and UIListLayout.Padding.Offset or 0
    local v5 = math.min(#u287, u228.row.show)
    u277 = math.clamp(math.floor(v1 * u228.row.w), u228.row.wmin, u228.row.wmax)
    u278 = math.floor(v3 + v4 + v2 + u228.gap + v5 * v1 + (math.max(math.ceil(v5) - 1, 0)) * Offset)
    v3 = {}
    v3[topbar] = (UDim2.new(1, 0, 0, v2))
    v3[list] = (UDim2.new(1, 0, 1, -(v2 + u228.gap)))

    for k, v in pairs(v3) do
        if k.Size ~= v then
            k.Size = v
        end
    end

    v3 = UDim2.new(1, 0, 0, v1)

    for k2, i in pairs(u287) do
        if i.Size ~= v3 then
            i.Size = v3
        end
    end

    placepicker()
end

function blocker(a1, a2, a3) -- Line: 1037; upvalues: u285 (val), u266 (ref), u277 (ref)
    local Offset, Offset_2, v1

    for k, v in pairs(u285) do
        if k ~= u266 and v.Visible then
            Offset = v.Position.X.Offset
            Offset_2 = v.Position.Y.Offset
            v1 = v.Size.X.Offset * 0.7071067811865476

            if a1 < Offset + v1
                and Offset - v1 < a1 + u277
                and a2 < Offset_2 + v1
                and Offset_2 - v1 < a2 + a3 then
                return Offset, v1
            end
        end
    end

    return nil
end

function slide(a1, a2, a3, a4, a5, a6) -- Line: 1052; upvalues: u264 (ref), u228 (val), u277 (ref)
    local v1, v2, v3
    local v4 = #u264
    local v5, v6, v7, v8, v9, v10 = a1, a5, a6, a2, a3, a4

    for i = 0, v4 do
        if not (v5 < v6) and not (v7 < v5) then
            v3, v1 = blocker(v5, v8, v9)

            if not v3 then
                return v5
            end

            v2 = v10 > 0 and v3 + v1 + u228.gap or v3 - v1 - u228.gap - u277
            continue
        end

        return nil
    end

    return nil
end

function cardedge(a1) -- Line: 1066; upvalues: minimap (val), mappreview (val)
    local X, Y

    for k, v in pairs({minimap, mappreview}) do
        if v.Visible then
            X = v.AbsolutePosition.X
            Y = v.AbsolutePosition.Y

            for k2, i in pairs(v:GetChildren()) do
                if i:IsA("GuiObject") and i.Visible then
                    X = math.min(X, i.AbsolutePosition.X)
                    Y = math.min(Y, i.AbsolutePosition.Y)
                end
            end

            return X - a1.X, Y - a1.Y
        end
    end

    return nil
end

function hudbottom(a1, a2) -- Line: 1085; upvalues: u30 (val), u190 (val)
    local GameGui = u30:FindFirstChild("GameGui")
    local v1 = (-1 / 0)

    if GameGui and GameGui.Enabled then
        local Descendants, _pairs, v2, v3

        local function lit_2(a1, a2) -- Line: 1091
            local Parent

            while a1 do
                if a1 == a2.Parent then
                    break
                end

                if a1:IsA("GuiObject") and not a1.Visible then
                    return false
                end

                Parent = a1.Parent
            end

            return true
        end

        local v4, v5 = a1, a2

        for k, v in pairs(u190) do
            v2 = GameGui:FindFirstChild(v)

            if v2 and v2:IsA("GuiObject") and v2.Visible then
                _pairs = pairs
                v3 = {}
                Descendants = v2:GetDescendants()
                v3[1] = v2
                v3[2] = unpack(Descendants)

                for k2, i in _pairs(v3) do
                    if i:IsA("GuiObject")
                        and 0 < i.AbsoluteSize.Y
                        and i.AbsolutePosition.X < v4 + v5
                        and v4 < i.AbsolutePosition.X + i.AbsoluteSize.X
                        and lit_2(i, v2) then
                        v1 = math.max(v1, i.AbsolutePosition.Y + i.AbsoluteSize.Y)
                    end
                end
            end
        end

        return v1
    end

    return v1
end

function placebeside()
    -- Line: 1116
    -- upvalues: u293 (ref), pylons (val), u228 (val), dock (val), Parent (val), u277 (ref), top (val), bottom (val)
    -- upvalues: u278 (ref), picker (val)
    local v1 = u293

    if v1 and v1.Parent and v1.Visible then
        local AbsolutePosition = pylons.AbsolutePosition
        local AbsoluteSize = pylons.AbsoluteSize
        local v2 = u228.gap * 2
        local v3 = v1.AbsolutePosition.X + v1.AbsoluteSize.X

        if column() then
            v3 = math.max(v3, dock.AbsolutePosition.X + dock.AbsoluteSize.X)
        end

        local v4 = AbsoluteSize.X - (Parent:GetAttribute("safer") or 0) - v2 - u277
        local v5 = v3 - AbsolutePosition.X + v2
        v3 = v1.AbsolutePosition.X - AbsolutePosition.X - v2 - u277
        local v6 = cardedge(AbsolutePosition)

        if v6 then
            v4 = math.min(v4, v6 - v2 - u277)
        end

        local v7 = v4 < v5 and (Parent:GetAttribute("safel") or 0) + v2 <= v3 and v3
            or math.min(v5, v4)
        v6 = (math.max(top.AbsolutePosition.Y + top.AbsoluteSize.Y, (hudbottom(AbsolutePosition.X + v7, u277))))
            - AbsolutePosition.Y
            + v2
        v4 = bottom.AbsolutePosition.Y - AbsolutePosition.Y - v2
        v3 = math.min(u278, (math.max(v4 - v6, (rowheight()) * 3)))
        v2 = math.clamp(v1.AbsolutePosition.Y - AbsolutePosition.Y, v6, (math.max(v4 - v3, v6)))
        v6 = UDim2.fromOffset(math.round(v7), (math.round(v2)))
        v7 = UDim2.fromOffset(u277, (math.round(v3)))

        if picker.Position ~= v6 then
            picker.Position = v6
        end

        if picker.Size ~= v7 then
            picker.Size = v7
        end
    end
end

function placepicker()
    -- Line: 1152
    -- upvalues: u266 (ref), u285 (val), u277 (ref), u293 (ref), dock (val), pylons (val), u228 (val), Parent (val)
    -- upvalues: top (val), bottom (val), u278 (ref), u272 (ref), picker (val)
    local v1 = u266 and u285[u266]

    if u277 <= 0 then
        return
    end

    if v1 and v1.Visible then
        local AbsolutePosition, AbsoluteSize, Offset, Offset_2, fromOffset, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11

        if u293 and u293.Parent then
            if not column() and u293:IsDescendantOf(dock) then
                AbsolutePosition = pylons.AbsolutePosition
                AbsoluteSize = pylons.AbsoluteSize
                v5 = u228.gap * 2
                v6 = dock.AbsolutePosition.X - AbsolutePosition.X
                    + dock.AbsoluteSize.X * span()
                    + v5
                v7 = cardedge(AbsolutePosition)
                v8 = math.min(AbsoluteSize.X - (Parent:GetAttribute("safer") or 0) - v5 - u277, v7 and v7 - v5 - u277 or (1 / 0))
                v7 = top.AbsolutePosition.Y + top.AbsoluteSize.Y - AbsolutePosition.Y
                    + v5
                v4 = bottom.AbsolutePosition.Y - AbsolutePosition.Y - v5
                Offset = v1.Position.X.Offset
                Offset_2 = v1.Position.Y.Offset
                v5 = v1.Size.X.Offset * 0.7071067811865476 + u228.gap
                v2 = math.min(u278, (math.max(v4 - v7, (rowheight()) * 3)))
                v1 = math.clamp(Offset_2 - v2 * 0.5, v7, (math.max(v4 - v2, v7)))
                v10 = false

                if u272 ~= nil then
                    v10 = Offset < u272
                end

                if not v10 then
                    v7 = slide(Offset + v5, v1, v2, 1, v6, v8)
                        or slide(Offset - v5 - u277, v1, v2, -1, v6, v8)
                else
                    v7 = slide(Offset - v5 - u277, v1, v2, -1, v6, v8)
                        or slide(Offset + v5, v1, v2, 1, v6, v8)
                end

                v11 = v7

                if not v11 then
                    v3 = math.max(v8, v6)
                    v11 = math.clamp(v10 and Offset - v5 - u277 or Offset + v5, v6, v3)
                end

                fromOffset = UDim2.fromOffset
                v11 = math.round(v11)
                v10 = fromOffset(v11, (math.round(v1)))
                v9 = UDim2.fromOffset(u277, (math.round(v2)))

                if picker.Position ~= v10 then
                    picker.Position = v10
                end

                if picker.Size ~= v9 then
                    picker.Size = v9
                end

                return
            end

            placebeside()

            return
        end

        AbsolutePosition = pylons.AbsolutePosition
        AbsoluteSize = pylons.AbsoluteSize
        v5 = u228.gap * 2
        v6 = dock.AbsolutePosition.X - AbsolutePosition.X
            + dock.AbsoluteSize.X * span()
            + v5
        v7 = cardedge(AbsolutePosition)
        v8 = math.min(AbsoluteSize.X - (Parent:GetAttribute("safer") or 0) - v5 - u277, v7 and v7 - v5 - u277 or (1 / 0))
        v7 = top.AbsolutePosition.Y + top.AbsoluteSize.Y - AbsolutePosition.Y
            + v5
        v4 = bottom.AbsolutePosition.Y - AbsolutePosition.Y - v5
        Offset = v1.Position.X.Offset
        Offset_2 = v1.Position.Y.Offset
        v5 = v1.Size.X.Offset * 0.7071067811865476 + u228.gap
        v2 = math.min(u278, (math.max(v4 - v7, (rowheight()) * 3)))
        v1 = math.clamp(Offset_2 - v2 * 0.5, v7, (math.max(v4 - v2, v7)))
        v10 = false

        if u272 ~= nil then
            v10 = Offset < u272
        end

        if not v10 then
            v7 = slide(Offset + v5, v1, v2, 1, v6, v8)
                or slide(Offset - v5 - u277, v1, v2, -1, v6, v8)
        else
            v7 = slide(Offset - v5 - u277, v1, v2, -1, v6, v8)
                or slide(Offset + v5, v1, v2, 1, v6, v8)
        end

        v11 = v7

        if not v11 then
            v3 = math.max(v8, v6)
            v11 = math.clamp(v10 and Offset - v5 - u277 or Offset + v5, v6, v3)
        end

        fromOffset = UDim2.fromOffset
        v11 = math.round(v11)
        v10 = fromOffset(v11, (math.round(v1)))
        v9 = UDim2.fromOffset(u277, (math.round(v2)))

        if picker.Position ~= v10 then
            picker.Position = v10
        end

        if picker.Size ~= v9 then
            picker.Size = v9
        end

        return
    end

    placebeside()
end

function column() -- Line: 1192; upvalues: dock (val)
    local UIListLayout = dock:FindFirstChildOfClass("UIListLayout")
    local v1 = false

    if UIListLayout ~= nil then
        v1 = UIListLayout.FillDirection == Enum.FillDirection.Horizontal
    end

    return v1
end

function span() -- Line: 1198; upvalues: u238 (val)
    if column() then
        return 1
    end

    return u238.panel.X.Scale
end

function fitpanel() -- Line: 1202; upvalues: dock (val), u228 (val), body (val), u238 (val), loadout (val)
    local v1 = math.clamp(math.floor(dock.AbsoluteSize.Y * u228.bar.k), u228.bar.min, u228.bar.max)
    local UIPadding = body:FindFirstChildOfClass("UIPadding")
    local v2 = UDim2.new(span(), u238.panel.X.Offset, 0, v1 + (UIPadding and UIPadding.PaddingTop.Offset + UIPadding.PaddingBottom.Offset or 0))

    if loadout.Size ~= v2 then
        loadout.Size = v2
    end
end

function crowded() -- Line: 1212; upvalues: camo (val), loadout (val), u228 (val), bottom (val)
    if not camo.Visible then
        return false
    end

    local v1 = if not loadout.Visible then loadout.AbsoluteSize.Y + u228.gap else 0
    local v2 = camo.AbsolutePosition.Y + camo.AbsoluteSize.Y + v1

    return bottom.AbsolutePosition.Y - u228.gap < v2
end

function fillpicker()
    -- Line: 1220
    -- upvalues: u287 (val), u288 (val), u266 (ref), u265 (ref), header (val), detail (val), template_2 (val)
    -- upvalues: list (val), GuiService (val)
    local u13
    clear(u287, u288)

    local u7 = u266

    if u7 then
        u7 = u265[u266]
    end

    if not u7 then
        return
    end

    local v1 = activeset()

    if not v1 then
        u13 = nil
    else
        u13 = v1[u7.key]

        if not u13 then
            u13 = nil
        end
    end

    local u23 = tonumber((u7.att:GetAttribute("MaxLoad")))
    local u25 = activeidx()
    local u26 = 0
    local u27 = nil
    header.Text = keylabel(u7.key)
    detail.Text = u23 and ("MAX %*KG"):format(u23) or ""

    local function add(a1, a2)
        -- Line: 1237
        -- upvalues: template_2 (upval), u26 (ref), u7 (val), u23 (val), u13 (val), list (upval), u287 (upval)
        -- upvalues: u27 (ref), u288 (upval), u25 (val)
        local Name
        local v1 = template_2:Clone()

        if not a1 then
            Name = nil
        else
            Name = a1.Name

            if not Name then
                Name = nil
            end
        end

        u26 = u26 + 1
        v1.Name = Name or "empty"
        v1.LayoutOrder = u26
        v1.icon.Image = a1 and iconof(Name, u7.type) or "rbxassetid://3944676352"
        v1.info.name.Text = Name and Name:upper() or "EMPTY"
        v1.info.tags.Text = a1 and tagsof(a1, u23) or "CLEAR THIS PYLON"
        v1.selected.Enabled = Name == u13

        if a2 then
            v1.icon.ImageTransparency = 0.6
            v1.info.name.TextTransparency = 0.5
            v1.info.tags.TextTransparency = 0.3
        end

        v1.Visible = true
        v1.Parent = list

        table.insert(u287, v1)

        if Name == u13 then
            u27 = v1
        end

        lit(v1, u288)

        table.insert(
            u288,
            (v1.Activated:Connect(function()
                -- Line: 1267
                -- upvalues: a2 (val), Name (val), u13 (upval), u25 (upval), u7 (upval)
                if a2 == "heavy" then
                    say((("This pylon can't support %*!"):format(Name)))
                    return
                end

                if a2 == "pve" then
                    say((("%* is PvE only!"):format(Name)))
                    return
                end

                if Name == u13 then
                    return
                end

                op("assign", u25, u7.key, Name or false)
            end))
        )
    end

    add(nil, nil)

    local v2, v3, v4 = classify(u7.att)

    for k, v in pairs(v2) do
        add(v, nil)
    end

    for k2, i in pairs(v3) do
        add(i, "pve")
    end

    for k3, j in pairs(v4) do
        add(j, "heavy")
    end

    fitpicker()

    if GuiService.SelectedObject then
        local v5 = u27 or u287[1]
        GuiService.SelectedObject = v5
    end
end

function openpicker(a1)
    -- Line: 1306
    -- upvalues: u266 (ref), picker (val), u265 (ref), u262 (ref), u291 (ref), list (val)
    if u266 == a1 and picker.Visible then
        closepicker()
        return
    end

    if u265[a1] and u262 then
        if activeidx() == 0 then
            op(
                "create",
                nil,
                nil,
                nil,
                function() -- Line: 1315; upvalues: u265 (upval), a1 (val)
                    if u265[a1] and 0 < activeidx() then
                        openpicker(a1)
                    end
                end
            )
            return
        end

        local Visible = picker.Visible
        u266 = a1
        u291 = u291 + 1
        picker.Visible = true

        if not Visible then
            list.CanvasPosition = Vector2.zero
        end

        fillkept()
        style()
    end
end

function fillkept() -- Line: 1341; upvalues: list (val), picker (val)
    local CanvasPosition = list.CanvasPosition
    fillpicker()

    list.CanvasPosition = CanvasPosition
    task.defer(function() -- Line: 1348; upvalues: picker (upval), list (upval), CanvasPosition (val)
        if picker.Visible then
            list.CanvasPosition = CanvasPosition
        end
    end)
end

function closepicker()
    -- Line: 1355
    -- upvalues: u266 (ref), u293 (ref), u291 (ref), picker (val), UserInputService (val), u267 (ref), u287 (val)
    -- upvalues: u288 (val)
    u266 = nil
    u293 = nil
    u291 = u291 + 1
    picker.Visible = false

    if (UserInputService:GetLastInputType()) == Enum.UserInputType.Touch then
        u267 = nil
    end

    clear(u287, u288)
    style()
end

function refreshpicker() -- Line: 1369; upvalues: picker (val), u266 (ref), u265 (ref)
    if not picker.Visible then
        return
    end

    if u266 and u265[u266] then
        fillkept()
        return
    end

    closepicker()
end

function rebuild() -- Line: 1380; upvalues: u291 (ref)
    buildentries()
    buildnodes()
    buildchips()
    mount()
    refreshpicker()
    style()
    refresh()

    u291 = u291 + 1
end

function slotsfor(a1) -- Line: 1392; upvalues: u238 (val)
    local add
    local u1 = {}
    local v1 = templatemods()

    if not v1 then
        return u1
    end

    function add(a1_2, a2, a3) -- Line: 1398; upvalues: a1 (val), u1 (val), u238 (upval), add (val)
        local v1 = a1 and a1[a2]

        if typeof(v1) ~= "string" then
            v1 = nil
        end

        local v2, v3, v4 = segparts(a1_2.key)
        local v5 = v1 and iconof(v1, a1_2.type) or ""
        local v6 = {key = a2}
        local key_2 = v2 and ("%*%* %*"):format(if not v4 then "" else "Turret ", v2, v3)
            or a1_2.key
        v6.label = key_2
        v6.type = a1_2.type
        v6.assigned = v1
        v6.icon = not (v5 == "") and v5 or u238.nodeimage
        v6.depth = a3
        v6.locked = locked(v1 and item(v1))

        table.insert(u1, v6)

        v5 = v1 and item(v1)

        if a3 < 8 and v5 and fitsas(v5, a1_2.type) == "Pylon" then
            local v7

            for k, v in pairs(hardpoints(v5)) do
                v7 = ("%*.%*"):format(a2, v.key)
                add(v, v7, a3 + 1)
            end
        end
    end

    local v2 = vehiclehardpoints(v1)

    for k, v in pairs(v2) do
        if v.type == "Pylon" then
            add(v, v.key, 0)
        end
    end

    for k2, i in pairs(v2) do
        if i.type ~= "Pylon" then
            add(i, i.key, 0)
        end
    end

    return u1
end

function op(a1, a2, a3, a4, a5) -- Line: 1444; upvalues: ReplicatedStorage (val), u259 (ref), u262 (ref), u263 (val)
    local HeliLoadout = ReplicatedStorage:FindFirstChild("HeliLoadout")
    local u10 = u259

    if HeliLoadout and u10 then
        task.spawn(function()
            -- Line: 1450
            -- upvalues: HeliLoadout (val), a1 (val), u10 (val), a2 (val), a3 (val), a4 (val), u259 (upval)
            -- upvalues: u262 (upval), u263 (upval), a5 (val)
            local success, err = pcall(function()
                -- Line: 1451
                -- upvalues: HeliLoadout (upval), a1 (upval), u10 (upval), a2 (upval), a3 (upval), a4 (upval)
                return HeliLoadout:InvokeServer(a1, u10, a2, a3, a4)
            end)

            if u259 ~= u10 then
                return
            end

            if not success then
                local v1 = a1
                warn((("[loadout] %* errored: %*"):format(v1, err)))

                return
            end

            if typeof(err) ~= "table" then
                if a1 == "get" then
                    u262 = nil
                    u263[u10] = nil

                    rebuild()
                end

                return
            end

            u262 = err
            u263[u10] = err

            rebuild()

            if a5 then
                a5()
            end
        end)
    end
end

function vehiclekey() -- Line: 1483; upvalues: Parent (val)
    local Attribute = Parent:GetAttribute("lovehicle")

    if typeof(Attribute) == "string" and Attribute ~= "" then
        return Attribute
    end

    return Parent:GetAttribute("airhull")
end

function sethull(a1)
    -- Line: 1493
    -- upvalues: u259 (ref), u260 (ref), u261 (ref), u262 (ref), u263 (val), u266 (ref), u267 (ref), picker (val)
    -- upvalues: u287 (val), u288 (val)
    if typeof(a1) ~= "string" or a1 == "" then
        a1 = nil
    end

    local v1 = nil
    local v2 = nil

    if a1 then
        local v3, v4 = a1:match("^(.-)|(.+)$")
        v1 = v3
        v2 = v4

        if not v1 then
            v1 = a1
        end

        v3 = hullsdir()
        v4 = v3 and v3:FindFirstChild(v1)

        if v2 and v4 then
            if v4:GetAttribute("heli") or v4:GetAttribute("plane") then
                a1 = v1
                v2 = nil
            end
        end
    end

    if a1 == u259 then
        return
    end

    u259 = a1
    u260 = v1
    u261 = v2
    u262 = a1 and u263[a1] or nil
    u266 = nil
    u267 = nil
    picker.Visible = false

    clear(u287, u288)
    unmount()
    rebuild()

    if a1 then
        op("get")
    end
end

function inside(a1, a2) -- Line: 1534
    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v1 = false

    if AbsolutePosition.X <= a2.X then
        v1 = false

        if a2.X <= AbsolutePosition.X + AbsoluteSize.X then
            v1 = false

            if AbsolutePosition.Y <= a2.Y then
                v1 = a2.Y <= AbsolutePosition.Y + AbsoluteSize.Y
            end
        end
    end

    return v1
end

function spin(a1, a2) -- Line: 1540
    if a1 and a1.Enabled then
        local UIGradient = a1:FindFirstChildOfClass("UIGradient")

        if UIGradient then
            UIGradient.Rotation = (UIGradient.Rotation + 28 * a2) % 360
        end
    end
end

function relax(a1, a2, a3) -- Line: 1550; upvalues: u228 (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    local passes = u228.node.passes

    for i = 1, passes do
        for j = 1, a2 do
            v9 = a1[j]

            for k = j + 1, a2 do
                v1 = a1[k]
                v2 = v1.x - v9.x
                v3 = v1.y - v9.y
                v4 = math.sqrt(v2 * v2 + v3 * v3)
                v5 = (v9.s + v1.s) * 0.5 * u228.node.push

                if v4 < v5 then
                    if v4 < 0.001 then
                        v2 = 1
                        v3 = 0
                        v4 = 1
                    end

                    v6 = (v5 - v4) * 0.5
                    v9.x = v9.x - v2 / v4 * v6
                    v9.y = v9.y - v3 / v4 * v6
                    v1.x = v1.x + v2 / v4 * v6
                    v1.y = v1.y + v3 / v4 * v6
                end
            end
        end
    end

    for n = 1, a2 do
        v7 = a1[n]
        v8 = v7.s * 0.7071067811865476
        v7.x = math.clamp(v7.x, v8, (math.max(a3.X - v8, v8)))
        v7.y = math.clamp(v7.y, v8, (math.max(a3.Y - v8, v8)))
    end
end

function placenodes(a1)
    -- Line: 1586
    -- upvalues: u238 (val), u228 (val), u272 (ref), u271 (ref), u264 (ref), u285 (val), u266 (ref), u267 (ref)
    -- upvalues: u279 (val), u280 (val)
    local ImageLabel, b, e, nodeicon, v1, v2, v3, v4, v5, v6
    local ViewportSize = a1.ViewportSize
    local v7 = math.clamp(u238.nodesize * u228.node.k * ViewportSize.Y / u228.node.ref, u228.node.min, u228.node.max)
    local Position = a1.CFrame.Position
    local v8 = 0
    u272 = u271 and a1:WorldToViewportPoint(u271).X or nil

    for k, v in pairs(u264) do
        v2 = u285[v.key]

        if v2 then
            v3 = nil
            v4 = false

            if v.pos then
                v5, v6 = a1:WorldToViewportPoint(v.pos)
                v3 = v5
                v4 = v6
            end

            if v4 then
                v4 = (0 < v.depth and u228.node.sub or 1)
                    * (not (v.key ~= u266) and u228.node.focus
                        or not (v.key ~= u267) and u228.node.hot or 1)
                v8 = v8 + 1
                v5 = u279[v8]

                if not v5 then
                    u279[v8] = {}
                end

                v5.e = v
                v5.b = v2
                v5.x = v3.X
                v5.y = v3.Y
                v5.s = math.floor(v7 * v4)
            elseif v2.Visible then
                v2.Visible = false
            end
        end
    end

    relax(u279, v8, ViewportSize)

    for i = 1, v8 do
        v7 = u279[i]
        e = v7.e
        b = v7.b
        v1 = UDim2.fromOffset(math.round(v7.x), (math.round(v7.y)))
        v2 = UDim2.fromOffset(v7.s, v7.s)
        v7 = if e.key ~= u266 then "base" else "focus"

        if v7 == "base" and u271 and e.key ~= u267 then
            v3 = (e.pos - u271) * Vector3.new(1, 0, 1)
            v4 = (Position - e.pos) * Vector3.new(1, 0, 1)

            if u228.node.side < v3.Magnitude
                and 0.001 < v4.Magnitude
                and (v3.Unit:Dot(v4.Unit)) < -0.2 then
                v7 = "dim"
            end
        end

        if b.Position ~= v1 then
            b.Position = v1
        end

        if b.Size ~= v2 then
            b.Size = v2
        end

        if u280[b] ~= v7 then
            u280[b] = v7
            ImageLabel = b:FindFirstChildWhichIsA("ImageLabel")
            b.BackgroundTransparency = if v7 == "focus" then
                0
            else
                v7 == "dim" and math.min(u238.nodebg + u228.node.dimbg, 1)
                    or u238.nodebg

            if ImageLabel then
                nodeicon = v7 == "dim"
                    and math.min(u238.nodeicon + u228.node.dimicon, 1)
                    or u238.nodeicon
                ImageLabel.ImageTransparency = nodeicon
            end
        end

        if not b.Visible then
            b.Visible = true
        end
    end
end

for k, v in pairs({template_2, template}) do
    v.Visible = false
end

loadout.Visible = false
picker.Visible = false
pylons.Visible = false

lit(
    create,
    {}
)

lit(
    remove,
    {}
)

lit(
    close,
    {}
)

create.Activated:Connect(function() -- Line: 1679
    op("create")
end)

remove.Activated:Connect(function() -- Line: 1683
    local v1 = activeidx()

    if v1 == 0 then
        return
    end

    op("remove", v1)
end)

close.Activated:Connect(closepicker)

;(camo:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 1693
    task.defer(refresh)
end)

;(Parent:GetAttributeChangedSignal("airhull")):Connect(function() -- Line: 1697
    sethull(vehiclekey())
end)

;(Parent:GetAttributeChangedSignal("lovehicle")):Connect(function() -- Line: 1701
    sethull(vehiclekey())
end)

;(Parent:GetPropertyChangedSignal("Enabled")):Connect(refresh)
;(dock:GetPropertyChangedSignal("Visible")):Connect(refresh)
;(dock:GetAttributeChangedSignal("loadout")):Connect(refresh)

;(dock:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 1709
    fitpanel()
    fitpicker()
end)

;(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(fitpicker)

tankpreview.ChildAdded:Connect(function(a1) -- Line: 1716
    if a1.Name ~= "loaded" then
        return
    end

    task.defer(function() -- Line: 1719
        mount()
        style()
        refresh()
    end)
end)

tankpreview.ChildRemoved:Connect(function(a1) -- Line: 1726; upvalues: tankpreview (val)
    if a1.Name ~= "loaded" then
        return
    end

    task.defer(function() -- Line: 1729; upvalues: tankpreview (upval)
        if tankpreview:FindFirstChild("loaded") then
            return
        end

        unmount()
        locate()
        refresh()
    end)
end)

local function watch(a1, a2) -- Line: 1739
    a1.ChildAdded:Connect(function(a1) -- Line: 1740; upvalues: a2 (val)
        if a1.Name == a2() then
            task.defer(rebuild)
        end
    end)
end

local u723 = {}

function u723.Hulls() -- Line: 1748; upvalues: u260 (ref)
    return u260
end

function u723.Turrets() -- Line: 1749; upvalues: u261 (ref)
    return u261
end

local u834 = 0
local u729 = nil

for k2, i in pairs(u723) do
    v1 = ReplicatedStorage:FindFirstChild(k2)

    if not v1 then
        u834 = u834 + 1
    else
        v1.ChildAdded:Connect(function(a1) -- Line: 1740; upvalues: i (val)
            if a1.Name == i() then
                task.defer(rebuild)
            end
        end)
    end
end

if u834 > 0 then
    u729 = (ReplicatedStorage.ChildAdded:Connect(function(a1)
        -- Line: 1765
        -- upvalues: u723 (val), u834 (ref), u729 (ref)
        local u3 = u723[a1.Name]

        if not u3 then
            return
        end

        a1.ChildAdded:Connect(function(a1) -- Line: 1740; upvalues: u3 (val)
            if a1.Name == u3() then
                task.defer(rebuild)
            end
        end)

        task.defer(rebuild)

        u834 = u834 - 1

        if u834 <= 0 then
            u729:Disconnect()
        end
    end))
end

UserInputService.InputBegan:Connect(function(a1) -- Line: 1782; upvalues: u276 (ref), picker (val)
    local UserInputType = a1.UserInputType

    if UserInputType ~= Enum.UserInputType.MouseButton1
        and UserInputType ~= Enum.UserInputType.Touch then
        if a1.KeyCode == Enum.KeyCode.ButtonB and picker.Visible then
            closepicker()
        end

        return
    end

    u276 = Vector2.new(a1.Position.X, a1.Position.Y)
end)

UserInputService.InputEnded:Connect(function(a1)
    -- Line: 1792
    -- upvalues: u276 (ref), picker (val), loadout (val), u293 (ref), u285 (val)
    local UserInputType = a1.UserInputType

    if UserInputType ~= Enum.UserInputType.MouseButton1
        and UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    local v1 = u276
    u276 = nil

    if v1 and picker.Visible then
        local v2 = Vector2.new(a1.Position.X, a1.Position.Y)

        if 12 < (v2 - v1).Magnitude or inside(picker, v2) then
            return
        end

        if loadout.Visible and inside(loadout, v2) then
            return
        end

        if u293 and u293.Parent and inside(u293, v2) then
            return
        end

        for k, v in pairs(u285) do
            if v.Visible and inside(v, v2) then
                return
            end
        end

        closepicker()
    end
end)

RunService:BindToRenderStep(
    "pylonnodes",
    3001,
    function(a1) -- Line: 1816; upvalues: loadout (val), pylons (val), picker (val), u287 (val)
        if not loadout.Visible and not pylons.Visible then
            return
        end

        if picker.Visible then
            for k, v in pairs(u287) do
                spin(v.selected, a1)
            end
        end

        local CurrentCamera = workspace.CurrentCamera

        if pylons.Visible and CurrentCamera then
            placenodes(CurrentCamera)
        end

        if picker.Visible then
            placepicker()
        end
    end
)

local v2 = {
    state = function() -- Line: 1839; upvalues: u262 (ref)
        local sets = u262 and u262.sets
        local v1 = shown()

        return v1, not (typeof(sets) ~= "table") and #sets or 0, activeidx()
    end,
    select = function(a1) -- Line: 1845; upvalues: u262 (ref)
        if u262 and activeidx() ~= a1 then
            op(
                "select",
                a1,
                nil,
                nil,
                function() -- Line: 1848
                    if haslocked(activeset()) then
                        say("This loadout has PvE only weapons. It cannot spawn in battles!")
                    end
                end
            )
        end
    end,
    create = function() -- Line: 1855; upvalues: u262 (ref)
        local sets = u262 and u262.sets

        if not u262 then
            return
        end

        if typeof(sets) == "table" and #sets >= 9 then
            return
        end

        op("create")
    end,
    remove = function() -- Line: 1863
        local v1 = activeidx()

        if v1 == 0 then
            return
        end

        op("remove", v1)
    end,
    revision = function() -- Line: 1871; upvalues: u291 (ref)
        return u291
    end,
    editing = function() -- Line: 1875; upvalues: picker (val), u266 (ref)
        return picker.Visible and u266 or nil
    end,
    focuspoint = function(a1) -- Line: 1885; upvalues: picker (val), u266 (ref), u265 (ref), u274 (val)
        local v1
        local Visible = picker.Visible and u266 and u265[u266]

        if not Visible then
            return nil
        end

        while 0 < Visible.depth do
            if not Visible.parent or not u265[Visible.parent] then
                break
            end

            Visible = u265[Visible.parent]
        end

        local v2 = attcf(Visible)
        local Position = v2 and v2.Position or nil
        v2 = Visible.key .. "."
        local u166 = {}
        local u111 = nil
        local u123 = nil

        local function take(a1) -- Line: 1900; upvalues: u166 (val), u111 (ref), u123 (ref)
            local success, err, v1 = pcall(a1.GetBoundingBox, a1)

            if success and err then
                local Position
                table.insert(u166, a1)

                for k, v in pairs({-0.5, 0.5}) do
                    for k2, i in pairs({-0.5, 0.5}) do
                        for k3, j in pairs({-0.5, 0.5}) do
                            Position = (err * CFrame.new(v1.X * v, v1.Y * i, v1.Z * j)).Position
                            u111 = u111 and u111:Min(Position) or Position
                            u123 = u123 and u123:Max(Position) or Position
                        end
                    end
                end
            end
        end

        for k, v in pairs(u274) do
            if k ~= Visible.key then
                v1 = #v2

                if k:sub(1, v1) == v2 and v.model and v.model.Parent then
                    take(v.model)
                end
            elseif v.model and v.model.Parent then
                take(v.model)
            end
        end

        local loadoutstand = not a1 and shared.loadoutstand
        local model_2 = type(loadoutstand) == "table"
            and loadoutstand.key == Visible.key
                and not (typeof(loadoutstand.model) ~= "Instance")
                    and loadoutstand.model.Parent and loadoutstand.model
            or nil
        local key_2 = model_2 and ("%*|stand"):format(Visible.key) or Visible.key

        if model_2 then
            take(model_2)
        end

        if not u111 then
            return Position, nil, nil, key_2
        end

        if Position then
            u111 = u111:Min(Position)
            u123 = u123:Max(Position)
        end

        return (u111 + u123) * 0.5, (u123 - u111).Magnitude, u166, key_2
    end,
    slots = function(a1) -- Line: 1944; upvalues: u262 (ref)
        local sets = u262 and u262.sets
        return slotsfor(typeof(sets) == "table" and sets[a1 or activeidx()] or nil)
    end,
    edit = function(a1, a2) -- Line: 1951; upvalues: u265 (ref), u266 (ref), picker (val), u293 (ref)
        if not u265[a1] then
            return
        end

        if u266 == a1 and picker.Visible then
            closepicker()
            return
        end

        u293 = not (typeof(a2) ~= "Instance") and a2 or nil
        openpicker(a1)
    end,
}
local _shared = shared
local v3 = {
    __index = function(a1, a2) -- Line: 1965; upvalues: u292 (ref)
        if a2 == "docked" then
            return u292
        end

        return nil
    end,
    __newindex = function(a1, a2, a3) -- Line: 1972; upvalues: u292 (ref)
        if a2 ~= "docked" then
            rawset(a1, a2, a3)
            return
        end

        local v1 = a3 == true

        if v1 ~= u292 then
            u292 = v1
            task.defer(refresh)
        end
    end,
}
_shared.loadoutpresets = setmetatable(v2, v3)

fitpanel()
sethull(vehiclekey())
refresh()