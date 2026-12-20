-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.CustomiseRoom
-- Decompile time: 154.89 ms

local ContextActionService = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GarageCatalog = require(ReplicatedStorage:WaitForChild("GarageCatalog"))
local PaintCatalog = require(ReplicatedStorage:WaitForChild("PaintCatalog"))
local Room = require(script:WaitForChild("Room"))
local Vehicle = require(script:WaitForChild("Vehicle"))
local View = require(script:WaitForChild("View"))
local Placer = require(script:WaitForChild("Placer"))
local Panel = require(script:WaitForChild("Panel"))
local Flags = require(script:WaitForChild("Flags"))
local LocalPlayer = Players.LocalPlayer
local u85 = Color3.fromRGB(234, 139, 139)
local u90 = Color3.fromRGB(137, 255, 94)
local u95 = Color3.fromRGB(255, 119, 78)
local u96 = {
    QConsole = true,
    QonsoleTournament = true,
    Warnings = true,
    BubbleChat = true,
    Chat = true,
    Freecam = true,
    SpawnGui = true,
    GameGui = true,
    Notifications = true,
    Extra = true,
    TransitionGui = true,
    HelpGui = true,
    LoadingGui = true,
    Admin = true,
    LayoutEditor = true,
    LayoutEditorChrome = true,
    killcam = true,
    spawn = true,
    mvp = true,
    safearea = true,
    shop_new = true,
    confetti = true,
    Prompts = true,
    Toasts = true,
    customise = true,
    customiseflag = true,
    CustomiseDecors = true,
}
local u97 = {
    open = false,
    busy = false,
    gen = 0,
    ready = false,
    owned = {},
}

local function api() -- Line: 54
    local slotoptions = shared.slotoptions
    return type(slotoptions) == "table"
        and type(slotoptions.data) == "function"
            and not (type(slotoptions.customise) ~= "function") and slotoptions
        or nil
end

local function remote() -- Line: 59; upvalues: ReplicatedStorage (val)
    return ReplicatedStorage:FindFirstChild("CustomiseC")
end

local function alive(a1) -- Line: 63
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1.Parent ~= nil then
            v1 = a1:GetAttribute("Dead") ~= true
        end
    end

    return v1
end

local function ownChassis() -- Line: 67; upvalues: LocalPlayer (val)
    local Vehicles = workspace:FindFirstChild("Vehicles")
    local v1 = Vehicles

    if v1 then
        v1 = Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name))
    end

    local v2 = false

    if v1 ~= nil then
        v2 = false

        if v1.Parent ~= nil then
            v2 = v1:GetAttribute("Dead") ~= true
        end
    end

    return v2 and v1 or nil
end

local function allowed() -- Line: 73; upvalues: u97 (val)
    local v1

    if u97.live then
        local live = u97.live
        v1 = false

        if live ~= nil then
            v1 = false

            if live.Parent ~= nil then
                v1 = live:GetAttribute("Dead") ~= true
            end
        end

        return v1
    end

    local slotoptions = shared.slotoptions
    v1 = type(slotoptions) == "table"
        and type(slotoptions.data) == "function"
            and not (type(slotoptions.customise) ~= "function") and slotoptions
        or nil
    local v2 = false

    if v1 ~= nil then
        v2 = false

        if v1.canshow ~= nil then
            v2 = v1.canshow() == true
        end
    end

    return v2
end

local function notify(a1, a2) -- Line: 81; upvalues: ReplicatedStorage (val), LocalPlayer (val), u85 (val)
    pcall(function()
        -- Line: 82
        -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), a1 (val), a2 (val), u85 (upval)
        (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
            (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
            a1,
            false,
            {TextColor3 = a2 or u85}
        )
    end)
end

local function warnText(a1) -- Line: 89; upvalues: u85 (val), ReplicatedStorage (val), LocalPlayer (val)
    local u1 = u85
    pcall(function()
        -- Line: 82
        -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), a1 (val), u1 (val), u85 (upval)
        (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
            (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
            a1,
            false,
            {TextColor3 = u1 or u85}
        )
    end)
end

local function comma(a1) -- Line: 93
    local v1, v2
    local v3 = tostring((math.floor((tonumber(a1)) or 0)))

    repeat
        v1, v2 = v3:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
        v3 = v1
    until v2 == 0

    return v3
end

local function current() -- Line: 102; upvalues: u97 (val)
    local slotoptions = shared.slotoptions
    local v1 = type(slotoptions) == "table"
        and type(slotoptions.data) == "function"
            and not (type(slotoptions.customise) ~= "function") and slotoptions
        or nil

    if not v1 then
        return nil
    end

    local v2, v3 = v1.data()

    if typeof(v2) ~= "table" then
        return nil
    end

    local num = u97.open and u97.num or v3

    if typeof(num) ~= "number" then
        return nil
    end

    v3 = v2["slot" .. num]
    local v4 = v2["slot" .. tostring(v2.currentAslot)]
    local v5 = not (typeof(v4) ~= "table") and v4["slot" .. num] or nil

    return v2, num, not (typeof(v3) ~= "table") and v3 or nil, not (typeof(v5) ~= "table") and v5 or nil
end

local function absorb(a1) -- Line: 121; upvalues: current (val), u97 (val)
    local v1, v2

    if typeof(a1) ~= "table" then
        return
    end

    _, _, v1, v2 = current()

    if v1 then
        if a1.colour ~= nil then
            v1.colour = a1.colour
        end

        if a1.camo ~= nil then
            v1.camo = a1.camo
        end
    end

    if v2 then
        v2.selectedcolor = a1.selectedcolor
        v2.hulldecor = a1.hulldecor
        v2.turretdecor = a1.turretdecor
        v2.gundecor = a1.gundecor
    end

    u97.info = a1
end

local function colourPick(a1, a2) -- Line: 143; upvalues: PaintCatalog (val), GarageCatalog (val)
    if a2 and PaintCatalog.presets[a2.selectedcolor] then
        return nil
    end

    local colour = a1 and a1.colour

    if typeof(colour) == "table" and typeof(colour[1]) == "number" then
        local rgb

        for i, j in GarageCatalog.get().paints do
            rgb = j.rgb

            if rgb
                and (math.abs(rgb[1] - colour[1])) < 0.003
                and (math.abs(rgb[2] - colour[2])) < 0.003
                and (math.abs(rgb[3] - colour[3])) < 0.003 then
                return j.name
            end
        end

        return nil
    end

    return nil
end

local function camoList(a1) -- Line: 160; upvalues: GarageCatalog (val), PaintCatalog (val)
    local v1 = GarageCatalog.paints(a1, true)

    for i, j in v1 do
        j.image = PaintCatalog.camoImage(j.name)
        j.label = PaintCatalog.camoLabel(j.name)
    end

    return v1
end

local function amount(a1) -- Line: 169; upvalues: comma (val)
    local v1 = ((string.format("%.2f", a1)):gsub("0+$", "")):gsub("%.$", "")
    local v2, v3 = v1:match("^(%d+)(.*)$")

    return v2 and (comma(v2)) .. v3 or v1
end

local function stackless() -- Line: 175; upvalues: u97 (val)
    local v1 = false

    if u97.info ~= nil then
        v1 = u97.info.stackless == true
    end

    return v1
end

local function stackOf(a1) -- Line: 179; upvalues: u97 (val)
    for i, j in u97.owned do
        if j.name == a1 then
            return tonumber(j.stack) or 1
        end
    end

    return 1
end

local function copies(a1) -- Line: 188; upvalues: u97 (val)
    local v1 = 0

    for i, j in u97.v and u97.v.decors or {} do
        if j.name == a1 then
            v1 = v1 + 1
        end
    end

    return v1
end

local function model()
    -- Line: 198
    -- upvalues: current (val), Placer (val), u97 (val), GarageCatalog (val), colourPick (val), camoList (val)
    -- upvalues: amount (val)
    local v1, v2, v3, v4
    v1, _, v2, v3 = current()
    _, v4 = Placer.active()
    local v5 = {}

    for i, j in u97.v and u97.v.decors or {} do
        table.insert(v5, j)
    end

    local v6 = {
        colours = GarageCatalog.paints(v1, false),
        colourPick = colourPick(v2, v3),
        camos = camoList(v1),
    }
    v6.camoPick = v2 and v2.camo
    v6.owned = u97.owned
    v6.placed = v5
    v6.usageText = amount(u97.info and u97.info.usage or 0)
    v6.cap = u97.info and u97.info.cap or 0
    local air = false

    if u97.v ~= nil then
        air = u97.v.air
    end

    v6.air = air
    v6.placing = v4
    v6.touch = Placer.touchMode()
    v6.ready = u97.ready
    v6.see = Placer.seeThrough()
    v6.smooth = Placer.smooth()
    v6.shop = u97.shop
    v6.unlock = u97.unlock
    v6.quid = u97.quid

    return v6
end

local function render() -- Line: 226; upvalues: u97 (val), Panel (val), model (val)
    if u97.open then
        Panel.render((model()))
    end
end

local function repaint() -- Line: 232; upvalues: current (val), u97 (val), Vehicle (val)
    local v1, v2
    _, _, v1, v2 = current()

    if u97.v and v1 then
        Vehicle.paint(u97.v, Vehicle.colourFor(v1, v2), v1.camo)
    end
end

local function glow(a1) -- Line: 239; upvalues: u97 (val), ReplicatedStorage (val)
    if u97.glow then
        u97.glow:Destroy()

        u97.glow = nil
    end

    if a1 and a1.model and a1.model.Parent then
        local Highlight = Instance.new("Highlight")
        Highlight.FillTransparency = 1
        local THEME = ReplicatedStorage:FindFirstChild("THEME")
        local Value = THEME and THEME:IsA("Color3Value") and THEME.Value
            or Color3.new(1, 1, 1)
        Highlight.OutlineColor = Value
        Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        Highlight.Adornee = a1.model
        Highlight.Parent = a1.model
        u97.glow = Highlight
    end
end

local function call(a1, ...) -- Line: 256; upvalues: ReplicatedStorage (val), u97 (val)
    local CustomiseC = ReplicatedStorage:FindFirstChild("CustomiseC")

    if not CustomiseC then
        return nil
    end

    local success, err, v1 = pcall(CustomiseC.InvokeServer, CustomiseC, a1, u97.num, ...)

    if not success then
        return nil
    end

    return err, v1
end

local function redecorate() -- Line: 268; upvalues: u97 (val), Vehicle (val), current (val), Flags (val)
    if u97.v then
        local v1, v2

        if u97.glow then
            u97.glow:Destroy()

            u97.glow = nil
        end

        Vehicle.decorate(u97.v, u97.info)

        _, _, v1, v2 = current()

        if u97.v and v1 then
            Vehicle.paint(u97.v, Vehicle.colourFor(v1, v2), v1.camo)
        end

        Flags.refresh()
    end
end

local u121 = {}

function u121.commit(a1, a2, a3)
    -- Line: 279
    -- upvalues: call (val), absorb (val), u97 (val), Vehicle (val), current (val), Flags (val), u85 (val)
    -- upvalues: ReplicatedStorage (val), LocalPlayer (val), copies (val), Panel (val), model (val)
    local cap, usage, v1, v2, v3
    local v4, v5 = call("place", a1, a2, a3)

    if v4 then
        absorb(v4)

        if u97.v then
            local v6

            if u97.glow then
                u97.glow:Destroy()

                u97.glow = nil
            end

            Vehicle.decorate(u97.v, u97.info)

            _, _, v6, v2 = current()

            if u97.v and v6 then
                Vehicle.paint(u97.v, Vehicle.colourFor(v6, v2), v6.camo)
            end

            Flags.refresh()
        end
    end

    if v5 == "cap" then
        local u55 = u85
        local u56 = "Decor limit reached!"

        pcall(function()
            -- Line: 82
            -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u56 (val), u55 (val), u85 (upval)
            (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                u56,
                false,
                {TextColor3 = u55 or u85}
            )
        end)
    elseif v5 == "stack" then
        local u87, u88
        v3 = nil

        for i, j in u97.owned, v3 do
            if j.name == a1 then
                u87 = ("You can only place %* of this decor!"):format(tonumber(j.stack) or 1)
                u88 = u85

                pcall(function()
                    -- Line: 82
                    -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u87 (val), u88 (val), u85 (upval)
                    (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                        (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                        u87,
                        false,
                        {TextColor3 = u88 or u85}
                    )
                end)

                v2 = nil

                for k, n in u97.owned, nil, v2 do
                    if n.name == a1 then
                        v1 = tonumber(n.stack) or 1
                        usage = u97.info and u97.info.usage or 0
                        cap = u97.info and u97.info.cap or 0
                        v2 = false

                        if u97.info ~= nil then
                            v2 = u97.info.stackless == true
                        end

                        if not v2 then
                            v2 = false

                            if v1 > 1 then
                                v2 = copies(a1) < v1
                            end
                        end

                        v3 = false

                        if v4 ~= nil then
                            v3 = false

                            if v5 == nil then
                                v3 = v2 and usage + 1 / v1 <= cap + 1e-06
                            end
                        end

                        if u97.open then
                            Panel.render((model()))
                        end

                        return v3
                    end
                end

                v1 = 1
                usage = u97.info and u97.info.usage or 0
                cap = u97.info and u97.info.cap or 0
                v2 = false

                if u97.info ~= nil then
                    v2 = u97.info.stackless == true
                end

                if not v2 then
                    v2 = false

                    if v1 > 1 then
                        v2 = copies(a1) < v1
                    end
                end

                v3 = false

                if v4 ~= nil then
                    v3 = false

                    if v5 == nil then
                        v3 = v2 and usage + 1 / v1 <= cap + 1e-06
                    end
                end

                if u97.open then
                    Panel.render((model()))
                end

                return v3
            end
        end

        u87 = ("You can only place %* of this decor!"):format(1)
        u88 = u85

        pcall(function()
            -- Line: 82
            -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u87 (val), u88 (val), u85 (upval)
            (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                u87,
                false,
                {TextColor3 = u88 or u85}
            )
        end)
    end

    v2 = nil

    for m, i5 in u97.owned, nil, v2 do
        if i5.name == a1 then
            v1 = tonumber(i5.stack) or 1
            usage = u97.info and u97.info.usage or 0
            cap = u97.info and u97.info.cap or 0
            v2 = false

            if u97.info ~= nil then
                v2 = u97.info.stackless == true
            end

            if not v2 then
                v2 = false

                if v1 > 1 then
                    v2 = copies(a1) < v1
                end
            end

            v3 = false

            if v4 ~= nil then
                v3 = false

                if v5 == nil then
                    v3 = v2 and usage + 1 / v1 <= cap + 1e-06
                end
            end

            if u97.open then
                Panel.render((model()))
            end

            return v3
        end
    end

    v1 = 1
    usage = u97.info and u97.info.usage or 0
    cap = u97.info and u97.info.cap or 0
    v2 = false

    if u97.info ~= nil then
        v2 = u97.info.stackless == true
    end

    if not v2 then
        v2 = false

        if v1 > 1 then
            v2 = copies(a1) < v1
        end
    end

    v3 = false

    if v4 ~= nil then
        v3 = false

        if v5 == nil then
            v3 = v2 and usage + 1 / v1 <= cap + 1e-06
        end
    end

    if u97.open then
        Panel.render((model()))
    end

    return v3
end

function u121.ready(a1) -- Line: 299; upvalues: u97 (val), Panel (val), model (val)
    u97.ready = a1

    if u97.open then
        Panel.render((model()))
    end
end

function u121.stopped() -- Line: 304; upvalues: u97 (val), Panel (val), model (val)
    u97.ready = false

    if u97.open then
        Panel.render((model()))
    end
end

function u121.blocked(a1) -- Line: 309; upvalues: Panel (val)
    return Panel.blocked(a1)
end

local u126 = false

local function guarded(a1) -- Line: 315; upvalues: u126 (ref), u97 (val), Panel (val), model (val)
    return function(...) -- Line: 316; upvalues: u126 (upval), u97 (upval), a1 (val), Panel (upval), model (upval)
        if not u126 and u97.open then
            u126 = true
            local success, err = pcall(a1, ...)
            u126 = false

            if not success then
                warn("[CustomiseRoom] " .. tostring(err))
            end

            if u97.open then
                Panel.render((model()))
            end
        end
    end
end

local u128 = nil
local u129 = {}

function u129.close() -- Line: 333; upvalues: u128 (ref)
    task.spawn(u128)
end

local function u131(a1) -- Line: 336; upvalues: call (val), absorb (val), current (val), u97 (val), Vehicle (val)
    local v1 = call("colour", a1)

    if v1 then
        local v2, v3
        absorb(v1)

        _, _, v2, v3 = current()

        if u97.v and v2 then
            Vehicle.paint(u97.v, Vehicle.colourFor(v2, v3), v2.camo)
        end

        local slotoptions = shared.slotoptions
        local v4 = type(slotoptions) == "table"
            and type(slotoptions.data) == "function"
                and not (type(slotoptions.customise) ~= "function") and slotoptions
            or nil

        if v4 and v4.refresh then
            pcall(v4.refresh)
        end
    end
end

function u129.colour(...) -- Line: 316; upvalues: u126 (ref), u97 (val), u131 (val), Panel (val), model (val)
    if not u126 and u97.open then
        u126 = true
        local success, err = pcall(u131, ...)
        u126 = false

        if not success then
            warn("[CustomiseRoom] " .. tostring(err))
        end

        if u97.open then
            Panel.render((model()))
        end
    end
end

local function u133(a1) -- Line: 347; upvalues: current (val), u97 (val), Vehicle (val)
    local v1, v2
    local slotoptions = shared.slotoptions
    local v3 = type(slotoptions) == "table"
        and type(slotoptions.data) == "function"
            and not (type(slotoptions.customise) ~= "function") and slotoptions
        or nil

    if v3 and v3.setcamo then
        v3.setcamo(a1)
    end

    _, _, v1, v2 = current()

    if u97.v and v1 then
        Vehicle.paint(u97.v, Vehicle.colourFor(v1, v2), v1.camo)
    end
end

function u129.camo(...) -- Line: 316; upvalues: u126 (ref), u97 (val), u133 (val), Panel (val), model (val)
    if not u126 and u97.open then
        u126 = true
        local success, err = pcall(u133, ...)
        u126 = false

        if not success then
            warn("[CustomiseRoom] " .. tostring(err))
        end

        if u97.open then
            Panel.render((model()))
        end
    end
end

function u129.decor(a1)
    -- Line: 354
    -- upvalues: u97 (val), Placer (val), copies (val), u85 (val), ReplicatedStorage (val), LocalPlayer (val)
    -- upvalues: u121 (val), Panel (val), model (val)
    if u97.open and u97.v and not u97.v.air then
        local cap, u74, u75, u98, u99, usage, v1, v2
        _, v1 = Placer.active()

        if v1 == a1 then
            Placer.stop()
            return
        end

        local v3 = nil
        local v4 = nil

        for i, j in u97.owned, v3, v4 do
            if j.name == a1 then
                v1 = tonumber(j.stack) or 1
                usage = u97.info and u97.info.usage or 0
                cap = u97.info and u97.info.cap or 0
                v3 = copies(a1)
                v4 = false

                if u97.info ~= nil then
                    v4 = u97.info.stackless == true
                end

                if not v4 and v1 > 1 and v1 <= v3 then
                    u74 = ("You can only place %* of this decor!"):format(v1)
                    u75 = u85

                    pcall(function()
                        -- Line: 82
                        -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u74 (val), u75 (val), u85 (upval)
                        (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                            (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                            u74,
                            false,
                            {TextColor3 = u75 or u85}
                        )
                    end)

                    return
                end

                if not v4 and v1 <= 1 and v3 > 0 then
                    u97.ready = false
                    Placer.start(a1, u97.v, u121)

                    if u97.open then
                        Panel.render((model()))
                    end

                    return
                end

                v2 = usage + 1 / v1

                if cap + 1e-06 < v2 then
                    u98 = u85
                    u99 = "Decor limit reached!"

                    pcall(function()
                        -- Line: 82
                        -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u99 (val), u98 (val), u85 (upval)
                        (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                            (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                            u99,
                            false,
                            {TextColor3 = u98 or u85}
                        )
                    end)

                    return
                end

                u97.ready = false
                Placer.start(a1, u97.v, u121)

                if u97.open then
                    Panel.render((model()))
                end

                return
            end
        end

        v1 = 1
        usage = u97.info and u97.info.usage or 0
        cap = u97.info and u97.info.cap or 0
        v3 = copies(a1)
        v4 = false

        if u97.info ~= nil then
            v4 = u97.info.stackless == true
        end

        if not v4 and v1 > 1 and v1 <= v3 then
            u74 = ("You can only place %* of this decor!"):format(v1)
            u75 = u85

            pcall(function()
                -- Line: 82
                -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u74 (val), u75 (val), u85 (upval)
                (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                    (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                    u74,
                    false,
                    {TextColor3 = u75 or u85}
                )
            end)

            return
        end

        if not v4 and v1 <= 1 and v3 > 0 then
            u97.ready = false
            Placer.start(a1, u97.v, u121)

            if u97.open then
                Panel.render((model()))
            end

            return
        end

        v2 = usage + 1 / v1

        if cap + 1e-06 < v2 then
            u98 = u85
            u99 = "Decor limit reached!"

            pcall(function()
                -- Line: 82
                -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u99 (val), u98 (val), u85 (upval)
                (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                    (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                    u99,
                    false,
                    {TextColor3 = u98 or u85}
                )
            end)

            return
        end

        u97.ready = false
        Placer.start(a1, u97.v, u121)

        if u97.open then
            Panel.render((model()))
        end
    end
end

local function u136(a1)
    -- Line: 380
    -- upvalues: call (val), absorb (val), Placer (val), u97 (val), Vehicle (val), current (val), Flags (val)
    local v1 = call("remove", a1.name, a1.key, a1.ident)

    if v1 then
        local v2
        absorb(v1)

        _, v2 = Placer.active()

        if u97.v then
            local v3, v4

            if u97.glow then
                u97.glow:Destroy()

                u97.glow = nil
            end

            Vehicle.decorate(u97.v, u97.info)

            _, _, v3, v4 = current()

            if u97.v and v3 then
                Vehicle.paint(u97.v, Vehicle.colourFor(v3, v4), v3.camo)
            end

            Flags.refresh()
        end

        if v2 then
            Placer.stop()
        end
    end
end

function u129.remove(...) -- Line: 316; upvalues: u126 (ref), u97 (val), u136 (val), Panel (val), model (val)
    if not u126 and u97.open then
        u126 = true
        local success, err = pcall(u136, ...)
        u126 = false

        if not success then
            warn("[CustomiseRoom] " .. tostring(err))
        end

        if u97.open then
            Panel.render((model()))
        end
    end
end

function u129.hover(a1) -- Line: 391; upvalues: glow (val)
    glow(a1)
end

function u129.stop() -- Line: 394; upvalues: Placer (val)
    Placer.stop()
end

function u129.turn(a1) -- Line: 397; upvalues: Placer (val)
    Placer.turn(a1)
end

function u129.place() -- Line: 400; upvalues: Placer (val)
    task.spawn(Placer.place)
end

function u129.see() -- Line: 403; upvalues: Placer (val), u97 (val), Panel (val), model (val)
    Placer.setSeeThrough(not Placer.seeThrough())

    if u97.open then
        Panel.render((model()))
    end
end

function u129.smooth(a1) -- Line: 407; upvalues: Placer (val), u97 (val), Panel (val), model (val)
    Placer.setSmooth(a1)

    if u97.open then
        Panel.render((model()))
    end
end

function u129.tab(a1) -- Line: 411; upvalues: Placer (val)
    if a1 ~= "decor" then
        Placer.stop()
    end
end

local u145 = {}
local u146 = false

local function flagSync() -- Line: 421; upvalues: u146 (ref), u97 (val), u145 (val), call (val), absorb (val)
    local v1, v2, v3, v4

    if u146 then
        return
    end

    u146 = true

    while u97.open do
        v1, v2 = next(u145)

        if not v1 then
            break
        end

        u145[v1] = nil
        v3, v4 = call("flag", v1.name, v1.key, v1.ident, v2)

        if not v3 then
            if v4 == "busy" and u145[v1] == nil then
                u145[v1] = v2
                task.wait(0.2)
            end
        elseif u97.open then
            absorb(v3)
        elseif v4 == "busy" and u145[v1] == nil then
            u145[v1] = v2
            task.wait(0.2)
        end
    end

    table.clear(u145)

    u146 = false
end

local u148 = {}

function u148.gui() -- Line: 445; upvalues: Panel (val)
    return Panel.gui()
end

function u148.hidden() -- Line: 448; upvalues: Placer (val)
    return (Placer.active())
end

function u148.blocked(a1) -- Line: 451; upvalues: Panel (val)
    return Panel.blocked(a1)
end

function u148.pick(a1, a2) -- Line: 454; upvalues: u145 (val), flagSync (val)
    u145[a1] = a2
    task.spawn(flagSync)
end

local BindableEvent = Instance.new("BindableEvent")

function u129.sub(a1) -- Line: 462; upvalues: BindableEvent (val)
    if a1 ~= "owned" then
        BindableEvent:Fire("shop")
    end
end

function u129.store(a1)
    -- Line: 468
    -- upvalues: u129 (val), u85 (val), ReplicatedStorage (val), LocalPlayer (val), comma (val), BindableEvent (val)
    if a1.owned then
        u129.decor(a1.name)
        return
    end

    if a1.stat and (a1.have or 0) < (a1.need or 0) then
        local u11 = u85
        local u12 = "You don't meet the requirement to unlock this yet!"

        pcall(function()
            -- Line: 82
            -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u12 (val), u11 (val), u85 (upval)
            (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                u12,
                false,
                {TextColor3 = u11 or u85}
            )
        end)

        return
    end

    if not a1.price then
        return
    end

    local success_2, err = pcall(require, (ReplicatedStorage:WaitForChild("Prompt", 5)))

    if success_2 and err and err.Send then
        err.Send({
            Title = "Decor",
            Button1 = "Yes",
            Button2 = "No",
            Duration = 20,
            Text = ("Would you like to purchase the %* decor for\n💷 %*?"):format(a1.name, (comma(a1.price))),
            Callback = function(a1_2) -- Line: 490; upvalues: BindableEvent (upval), a1 (val)
                if a1_2 == "Yes" then
                    BindableEvent:Fire("buy", a1.name)
                end
            end,
        })
    end
end

function u129.unlock(a1) -- Line: 498; upvalues: ReplicatedStorage (val), comma (val), BindableEvent (val)
    if not a1.price then
        return
    end

    local success, err = pcall(require, (ReplicatedStorage:WaitForChild("Prompt", 5)))

    if success and err and err.Send then
        err.Send({
            RichText = true,
            Button1 = "Yes",
            Button2 = "No",
            Duration = 20,
            Title = if not a1.image then "Colour" else "Camo",
            Text = ("Purchase <b>%*</b> for %* 💷?"):format(a1.name, (comma(a1.price))),
            Callback = function(a1_2) -- Line: 513; upvalues: BindableEvent (upval), a1 (val)
                if a1_2 == "Yes" then
                    BindableEvent:Fire("paint", a1.name)
                end
            end,
        })
    end
end

local function loadShop() -- Line: 521; upvalues: u97 (val), call (val), Panel (val), model (val)
    if not u97.shop and not u97.shopLoading and u97.open then
        u97.shopLoading = true
        local shop = call("shop")
        u97.shopLoading = false

        if typeof(shop) == "table" and u97.open then
            u97.shop = shop.shop
            u97.unlock = shop.unlock
            u97.quid = shop.quid
        end

        if u97.open then
            Panel.render((model()))
        end
    end
end

local function buyPaint(a1)
    -- Line: 536
    -- upvalues: u97 (val), u126 (ref), call (val), u95 (val), ReplicatedStorage (val), LocalPlayer (val), u85 (val)
    -- upvalues: u90 (val), current (val), GarageCatalog (val), Panel (val), model (val)
    if u97.open and not u126 then
        u126 = true
        local v1 = call("paint", a1)
        u126 = false

        if typeof(v1) ~= "table" then
            local u13 = u95
            local u14 = "Failed to purchase! Try again later!"

            pcall(function()
                -- Line: 82
                -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u14 (val), u13 (val), u85 (upval)
                (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                    (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                    u14,
                    false,
                    {TextColor3 = u13 or u85}
                )
            end)

            return
        end

        if v1.ok then
            local u19 = u90
            local u20 = "Purchase successful!"

            pcall(function()
                -- Line: 82
                -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u20 (val), u19 (val), u85 (upval)
                (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                    (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                    u20,
                    false,
                    {TextColor3 = u19 or u85}
                )
            end)
        elseif v1.code == 2 then
            local u25 = u95
            local u26 = "You don't have enough to purchase this!"

            pcall(function()
                -- Line: 82
                -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u26 (val), u25 (val), u85 (upval)
                (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                    (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                    u26,
                    false,
                    {TextColor3 = u25 or u85}
                )
            end)
        elseif v1.code == 3 then
            local u31 = u95
            local u32 = "You already own this!"

            pcall(function()
                -- Line: 82
                -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u32 (val), u31 (val), u85 (upval)
                (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                    (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                    u32,
                    false,
                    {TextColor3 = u31 or u85}
                )
            end)
        elseif v1.code ~= 5 then
            local u42 = u95
            local u43 = "Failed to purchase! Try again later!"

            pcall(function()
                -- Line: 82
                -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u43 (val), u42 (val), u85 (upval)
                (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                    (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                    u43,
                    false,
                    {TextColor3 = u42 or u85}
                )
            end)
        else
            local u37 = u95
            local u38 = "Colours and camos can't be purchased in custom servers!"

            pcall(function()
                -- Line: 82
                -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u38 (val), u37 (val), u85 (upval)
                (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                    (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                    u38,
                    false,
                    {TextColor3 = u37 or u85}
                )
            end)
        end

        local v2 = current()
        local inventory = v2 and v2.inventory
        v2 = GarageCatalog.paint(a1)

        if typeof(inventory) == "table" then
            if v1.ok and v2 then
                inventory.misctbl = not (typeof(inventory.misctbl) ~= "table")
                    and inventory.misctbl
                    or {}
                local v3 = if not v2.camo then "misc1" else "misc2"
                inventory.misctbl[v3] = not (typeof(inventory.misctbl[v3]) ~= "table")
                    and inventory.misctbl[v3]
                    or {}

                if not table.find(inventory.misctbl[v3], a1) then
                    table.insert(inventory.misctbl[v3], a1)
                end
            end

            if typeof(inventory.currency) == "table" and typeof(v1.quid) == "number" then
                inventory.currency.secondarycurr = v1.quid
            end
        end

        if typeof(v1.quid) == "number" then
            u97.quid = v1.quid
        end

        if u97.open then
            Panel.render((model()))
        end
    end
end

local function buy(a1)
    -- Line: 580
    -- upvalues: u97 (val), u126 (ref), call (val), u95 (val), ReplicatedStorage (val), LocalPlayer (val), u85 (val)
    -- upvalues: u90 (val), current (val), Panel (val), model (val)
    if u97.open and not u126 then
        local v1, v2, v3
        u126 = true
        local v4 = call("buy", a1)
        u126 = false

        if typeof(v4) ~= "table" then
            local u13 = u95
            local u14 = "Failed to purchase decor! Try again later!"

            pcall(function()
                -- Line: 82
                -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u14 (val), u13 (val), u85 (upval)
                (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                    (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                    u14,
                    false,
                    {TextColor3 = u13 or u85}
                )
            end)

            return
        end

        if v4.ok then
            local u19 = u90
            local u20 = "Purchase successful!"

            pcall(function()
                -- Line: 82
                -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u20 (val), u19 (val), u85 (upval)
                (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                    (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                    u20,
                    false,
                    {TextColor3 = u19 or u85}
                )
            end)
        elseif v4.code == 2 then
            local u25 = u95
            local u26 = "You don't have enough to purchase this!"

            pcall(function()
                -- Line: 82
                -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u26 (val), u25 (val), u85 (upval)
                (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                    (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                    u26,
                    false,
                    {TextColor3 = u25 or u85}
                )
            end)
        elseif v4.code == 3 then
            local u31 = u95
            local u32 = "You already own this decor!"

            pcall(function()
                -- Line: 82
                -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u32 (val), u31 (val), u85 (upval)
                (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                    (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                    u32,
                    false,
                    {TextColor3 = u31 or u85}
                )
            end)
        elseif v4.code == 4 then
            local u37 = u95
            local u38 = "You don't meet the requirement to unlock this yet!"

            pcall(function()
                -- Line: 82
                -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u38 (val), u37 (val), u85 (upval)
                (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                    (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                    u38,
                    false,
                    {TextColor3 = u37 or u85}
                )
            end)
        elseif v4.code ~= 5 then
            local u48 = u95
            local u49 = "Failed to purchase decor! Try again later!"

            pcall(function()
                -- Line: 82
                -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u49 (val), u48 (val), u85 (upval)
                (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                    (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                    u49,
                    false,
                    {TextColor3 = u48 or u85}
                )
            end)
        else
            local u43 = u95
            local u44 = "Decors can't be purchased in custom servers!"

            pcall(function()
                -- Line: 82
                -- upvalues: ReplicatedStorage (upval), LocalPlayer (upval), u44 (val), u43 (val), u85 (upval)
                (require(ReplicatedStorage:WaitForChild("Notification", 5))).New(
                    (LocalPlayer.PlayerGui:WaitForChild("Notifications", 5)):WaitForChild("Notifications", 5),
                    u44,
                    false,
                    {TextColor3 = u43 or u85}
                )
            end)
        end

        if typeof(v4.owned) == "table" then
            u97.owned = v4.owned
        end

        if typeof(v4.quid) == "number" then
            u97.quid = v4.quid
        end

        local v5 = {}

        for i, j in u97.owned do
            v5[j.name] = true
        end

        local v6 = {u97.shop, u97.unlock}
        local v7 = nil
        local v8 = nil

        for k, n in v6, v7, v8 do
            v3 = nil
            v1 = nil

            for m, i5 in n or {}, v3, v1 do
                v2 = v5[i5.name] == true
                i5.owned = v2
            end
        end

        v5 = current()
        local inventory = v5 and v5.inventory

        if typeof(inventory) == "table" then
            local v9

            if v4.ok
                and typeof(inventory.decorations) == "table"
                and not table.find(inventory.decorations, v9) then
                table.insert(inventory.decorations, v9)
            end

            if typeof(inventory.currency) == "table" and typeof(v4.quid) == "number" then
                inventory.currency.secondarycurr = v4.quid
            end
        end

        if u97.open then
            Panel.render((model()))
        end
    end
end

local function hideHud() -- Line: 632; upvalues: u97 (val), u96 (val), LocalPlayer (val)
    local u0 = {was = {}, conns = {}}
    u97.hud = u0

    local function hide(a1) -- Line: 635; upvalues: u96 (upval), u0 (val), u97 (upval)
        if a1:IsA("LayerCollector") and not u96[a1.Name] and u0.was[a1] == nil then
            u0.was[a1] = a1.Enabled
            a1.Enabled = false

            table.insert(
                u0.conns,
                ((a1:GetPropertyChangedSignal("Enabled")):Connect(function()
                    -- Line: 641
                    -- upvalues: u97 (upval), u0 (upval), a1 (val)
                    if u97.hud == u0 and a1.Enabled then
                        u0.was[a1] = true
                        a1.Enabled = false
                    end
                end))
            )
        end
    end

    for i, j in LocalPlayer.PlayerGui:GetChildren() do
        hide(j)
    end

    table.insert(
        u0.conns,
        (LocalPlayer.PlayerGui.ChildAdded:Connect(function(a1)
            -- Line: 651
            -- upvalues: u97 (upval), u0 (val), hide (val)
            task.defer(function() -- Line: 652; upvalues: u97 (upval), u0 (upval), a1 (val), hide (upval)
                if u97.hud == u0 and a1.Parent then
                    hide(a1)
                end
            end)
        end))
    )
end

local function restoreHud() -- Line: 660; upvalues: u97 (val)
    local hud = u97.hud
    u97.hud = nil

    if not hud then
        return
    end

    for i, j in hud.conns do
        j:Disconnect()
    end

    for k, n in hud.was do
        if n and k.Parent then
            k.Enabled = true
        end
    end
end

local function freeMouse() -- Line: 676; upvalues: UserInputService (val)
    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    UserInputService.MouseIconEnabled = true
end

local function liveBegin(a1) -- Line: 681; upvalues: u97 (val), hideHud (val), RunService (val), freeMouse (val)
    u97.live = a1
    shared.customiselive = true

    hideHud()
    RunService:BindToRenderStep("customiselive", 3002, freeMouse)
end

local function liveEnd() -- Line: 688; upvalues: u97 (val), RunService (val), restoreHud (val)
    if not u97.live then
        return
    end

    u97.live = nil
    pcall(RunService.UnbindFromRenderStep, RunService, "customiselive")
    restoreHud()

    shared.customiselive = nil
end

local function teardown()
    -- Line: 698
    -- upvalues: Placer (val), Flags (val), View (val), Panel (val), u97 (val), Vehicle (val), Room (val)
    -- upvalues: ContextActionService (val), RunService (val), restoreHud (val)
    Placer.stop()
    Flags.stop()
    View.stop()
    Panel.setSub("owned")
    Panel.hide()

    u97.shop = nil
    u97.unlock = nil

    if u97.glow then
        u97.glow:Destroy()

        u97.glow = nil
    end

    if u97.v then
        Vehicle.destroy(u97.v)

        u97.v = nil
    end

    Room.unload()

    if u97.watch then
        u97.watch:Disconnect()

        u97.watch = nil
    end

    ContextActionService:UnbindAction("customiseback")

    if not u97.live then
        return
    end

    u97.live = nil
    pcall(RunService.UnbindFromRenderStep, RunService, "customiselive")
    restoreHud()

    shared.customiselive = nil
end

local function progress(a1) -- Line: 720
    if shared.transitionprogress then
        pcall(shared.transitionprogress, a1)
    end
end

local function watch() -- Line: 726; upvalues: u97 (val), u128 (ref)
    local v1

    if not u97.live then
        local slotoptions = shared.slotoptions
        local v2 = type(slotoptions) == "table"
            and type(slotoptions.data) == "function"
                and not (type(slotoptions.customise) ~= "function") and slotoptions
            or nil
        v1 = false

        if v2 ~= nil then
            v1 = false

            if v2.canshow ~= nil then
                v1 = v2.canshow() == true
            end
        end
    else
        local live = u97.live
        v1 = false

        if live ~= nil then
            v1 = false

            if live.Parent ~= nil then
                v1 = live:GetAttribute("Dead") ~= true
            end
        end
    end

    if not v1 then
        task.spawn(u128, true)
    end
end

local function open(a1)
    -- Line: 732
    -- upvalues: u97 (val), LocalPlayer (val), Room (val), ReplicatedStorage (val), current (val), hideHud (val)
    -- upvalues: RunService (val), freeMouse (val), Vehicle (val), absorb (val), teardown (val), Panel (val), u129 (val)
    -- upvalues: View (val), Placer (val), model (val), Flags (val), u148 (val), watch (val), ContextActionService (val)
    -- upvalues: u128 (ref)
    if not u97.open and not u97.busy then
        local v1
        local slotoptions = shared.slotoptions
        local v2 = type(slotoptions) == "table"
            and type(slotoptions.data) == "function"
                and not (type(slotoptions.customise) ~= "function") and slotoptions
            or nil

        if a1 ~= true then
            v1 = nil
        else
            local Vehicles = workspace:FindFirstChild("Vehicles")
            local v3 = Vehicles

            if v3 then
                v3 = Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name))
            end

            local v4 = false

            if v3 ~= nil then
                v4 = false

                if v3.Parent ~= nil then
                    v4 = v3:GetAttribute("Dead") ~= true
                end
            end

            v1 = v4 and v3 or nil or nil
        end

        if v2 and v2.canshow then
            if not v1 and not v2.canshow() then
                return
            end

            if Room.available() and ReplicatedStorage:FindFirstChild("CustomiseC") then
                local u80, u81
                _, u80, u81 = current()

                if not u81 then
                    return
                end

                u97.busy = true
                local v5 = u97
                v5.gen = v5.gen + 1
                local gen = u97.gen

                if shared.closetransition then
                    shared.closetransition(0.25)
                end

                if v1 then
                    u97.live = v1
                    shared.customiselive = true

                    hideHud()
                    RunService:BindToRenderStep("customiselive", 3002, freeMouse)
                end

                if shared.transitioncard then
                    pcall(shared.transitioncard, "CUSTOMISE //", (tostring(u81.hullstr or ""):upper()))
                end

                u97.num = u80
                local success_2, err = pcall(function()
                    -- Line: 758
                    -- upvalues: Room (upval), Vehicle (upval), u81 (val), ReplicatedStorage (upval)
                    -- upvalues: LocalPlayer (upval), u97 (upval), u80 (val), absorb (upval), current (upval)
                    local v1, v2
                    Room.load(function(a1) -- Line: 759
                        local v1 = a1 * 0.6

                        if shared.transitionprogress then
                            pcall(shared.transitionprogress, v1)
                        end
                    end)

                    local v3 = Vehicle.isAir(u81.hullstr)
                    local CustomiseC = ReplicatedStorage:FindFirstChild("CustomiseC")
                    local v4 = not LocalPlayer.PlayerGui:FindFirstChild("CustomiseDecors")
                    u97.owned = not v3 and CustomiseC:InvokeServer("decors", u80, v4) or {}

                    if shared.transitionprogress then
                        pcall(shared.transitionprogress, 0.75)
                    end

                    v4 = CustomiseC:InvokeServer("state", u80)

                    if typeof(v4) ~= "table" then
                        error("no state")
                    end

                    u97.open = true
                    absorb(v4)

                    _, _, v1, v2 = current()
                    local v5 = Vehicle.build(v1, v2, u97.info)

                    if not v5 then
                        error("build failed")
                    end

                    local v6, v7 = Room.plate()
                    Vehicle.place(v5, v6, Room.facing(), v7)

                    v5.model.Parent = workspace
                    u97.v = v5

                    if shared.transitionprogress then
                        pcall(shared.transitionprogress, 1)
                    end
                end)

                if success_2 and gen == u97.gen then
                    local v6

                    if not u97.live then
                        local slotoptions_2 = shared.slotoptions
                        v1 = type(slotoptions_2) == "table"
                            and type(slotoptions_2.data) == "function"
                                and not (type(slotoptions_2.customise) ~= "function") and slotoptions_2
                            or nil
                        v6 = false

                        if v1 ~= nil then
                            v6 = false

                            if v1.canshow ~= nil then
                                v6 = v1.canshow() == true
                            end
                        end
                    else
                        local live = u97.live
                        v6 = false

                        if live ~= nil then
                            v6 = false

                            if live.Parent ~= nil then
                                v6 = live:GetAttribute("Dead") ~= true
                            end
                        end
                    end

                    if v6 then
                        v2.customise(true)
                        Panel.build(u129)
                        View.setFree(Panel.free)
                        View.setBlock(Panel.blocked)
                        View.setZoomHook(Placer.wheel)

                        View.setHold(function() -- Line: 801; upvalues: Placer (upval)
                            return (Placer.active())
                        end)

                        u97.ready = false
                        Panel.show((model()))
                        View.frame(u97.v.centre, u97.v.size, Room.model())

                        local v7 = (CFrame.Angles(0, 0.5235987755982988, 0))
                            * (u97.v.forward or Vector3.new(0, 0, -1))
                        View.start((math.atan2(v7.X, v7.Z)))
                        Flags.start(u97.v, u148)

                        u97.watch = RunService.Heartbeat:Connect(watch)
                        local ButtonB = Enum.KeyCode.ButtonB

                        ContextActionService:BindAction(
                            "customiseback",
                            function(a1, a2) -- Line: 811; upvalues: u128 (upval)
                                if a2 == Enum.UserInputState.Begin then
                                    task.spawn(u128)
                                end

                                return Enum.ContextActionResult.Sink
                            end,
                            false,
                            ButtonB
                        )

                        u97.busy = false

                        if shared.opentransition then
                            shared.opentransition(0.35)
                        end

                        return
                    end
                end

                if not success_2 then
                    warn("[CustomiseRoom] open failed: " .. tostring(err))
                end

                u97.open = false
                teardown()

                u97.busy = false

                if shared.opentransition then
                    shared.opentransition(0.35)
                end
            end
        end
    end
end

function u128(a1) -- Line: 823; upvalues: u97 (val), teardown (val)
    if u97.open and not u97.busy then
        u97.busy = true
        u97.gen = u97.gen + 1

        if a1 ~= true and shared.closetransition then
            shared.closetransition(0.25)
        end

        teardown()

        u97.open = false
        local slotoptions = shared.slotoptions
        local v1 = type(slotoptions) == "table"
            and type(slotoptions.data) == "function"
                and not (type(slotoptions.customise) ~= "function") and slotoptions
            or nil

        if v1 then
            v1.customise(false)

            if v1.refresh then
                pcall(v1.refresh)
            end
        end

        u97.busy = false

        if a1 ~= true and shared.opentransition then
            shared.opentransition(0.35)
        end
    end
end

local u172 = false

local function force() -- Line: 849; upvalues: u172 (ref), u97 (val), open (val), LocalPlayer (val)
    local Vehicles, slotoptions, v1, v2, v3

    if u172 then
        return
    end

    u172 = true
    local v4 = os.clock() + 12

    while not u97.open do
        if not (os.clock() < v4) then
            break
        end

        slotoptions = shared.slotoptions
        v1 = type(slotoptions) == "table"
            and type(slotoptions.data) == "function"
                and not (type(slotoptions.customise) ~= "function") and slotoptions
            or nil

        if v1 and v1.canshow and not u97.busy then
            if v1.canshow() then
                open()
                break
            end

            Vehicles = workspace:FindFirstChild("Vehicles")
            v2 = Vehicles

            if v2 then
                v2 = Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name))
            end

            v3 = false

            if v2 ~= nil then
                v3 = false

                if v2.Parent ~= nil then
                    v3 = v2:GetAttribute("Dead") ~= true
                end
            end

            if v3 and v2 or nil then
                open(true)
                break
            end
        end

        task.wait(0.25)
    end

    u172 = false
end

task.delay(
    15,
    function() -- Line: 871; upvalues: Room (val)
        if Room.available() then
            Room.warm()
        end
    end
)

BindableEvent.Event:Connect(function(a1, a2)
    -- Line: 877
    -- upvalues: open (val), u128 (ref), force (val), loadShop (val), buy (val), buyPaint (val)
    if a1 == "open" then
        open()
        return
    end

    if a1 == "close" then
        u128()
        return
    end

    if a1 == "force" then
        force()
        return
    end

    if a1 == "shop" then
        loadShop()
        return
    end

    if a1 == "buy" then
        buy(a2)
        return
    end

    if a1 == "paint" then
        buyPaint(a2)
    end
end)

task.spawn(function() -- Line: 893; upvalues: ReplicatedStorage (val), GarageCatalog (val), render (val)
    local v1 = ReplicatedStorage:WaitForChild(GarageCatalog.LIVE, 60)

    if v1 then
        v1.Changed:Connect(render)
    end
end)

local _shared = shared
_shared.customiseroom = {
    open = function() -- Line: 901; upvalues: BindableEvent (val)
        BindableEvent:Fire("open")
    end,
    close = function() -- Line: 904; upvalues: BindableEvent (val)
        BindableEvent:Fire("close")
    end,
    force = function() -- Line: 907; upvalues: BindableEvent (val)
        BindableEvent:Fire("force")
    end,
    active = function() -- Line: 910; upvalues: u97 (val)
        return u97.open
    end,
    available = function() -- Line: 913; upvalues: Room (val)
        return Room.available()
    end,
}

task.spawn(function() -- Line: 918; upvalues: ReplicatedStorage (val), BindableEvent (val)
    local Q = ReplicatedStorage:WaitForChild("Q", 60)

    if Q then
        Q.OnClientEvent:Connect(function(a1) -- Line: 921; upvalues: BindableEvent (upval)
            if a1 == 31 then
                BindableEvent:Fire("force")
            end
        end)
    end
end)