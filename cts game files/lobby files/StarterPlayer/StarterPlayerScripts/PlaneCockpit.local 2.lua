-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["PlaneCockpit.local 2"]
-- Decompile time: 100.38 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local flightdeck = require((ReplicatedStorage:WaitForChild("PlaneCockpit")):WaitForChild("flightdeck"))
local spawnedin = require((ReplicatedStorage:WaitForChild("PlaneCockpit")):WaitForChild("spawnedin"))
local altmode = require((ReplicatedStorage:WaitForChild("PlaneCockpit")):WaitForChild("altmode"))
local uitheme = require((ReplicatedStorage:WaitForChild("PlaneCockpit")):WaitForChild("uitheme"))
local units = require(ReplicatedStorage:WaitForChild("units"))
local adi = require((ReplicatedStorage:WaitForChild("PlaneCockpit")):WaitForChild("adi"))
local ecam = require((ReplicatedStorage:WaitForChild("PlaneCockpit")):WaitForChild("ecam"))
local callouts = require((ReplicatedStorage:WaitForChild("PlaneCockpit")):WaitForChild("callouts"))
local metar = require((ReplicatedStorage:WaitForChild("PlaneCockpit")):WaitForChild("metar"))
local startprompt = require((ReplicatedStorage:WaitForChild("PlaneCockpit")):WaitForChild("startprompt"))
local settings = require((ReplicatedStorage:WaitForChild("PlaneCockpit")):WaitForChild("settings"))
local hudscale = require((ReplicatedStorage:WaitForChild("PlaneCockpit")):WaitForChild("hudscale"))
local u141 = Players.LocalPlayer:WaitForChild("PlayerGui")
local white = uitheme.white
local grey = uitheme.grey
local text = uitheme.quests.text
local text_2 = uitheme.danger.text
local text_3 = uitheme.success.text
local bar = uitheme.success.bar
local u156 = Color3.fromRGB(255, 104, 104)
local u161 = Color3.fromRGB(62, 62, 62)
local u162 = {out = true, fail = true}
local u163 = {95, 105}
local u166 = {90, 110}
local u172 = Vector2.new(640, 560)
local u173 = {off = true, crank = true, start = true, light = true}
local u174 = {}
u174.cont = Color3.fromRGB(46, 128, 78)
u174.takeoff = Color3.fromRGB(166, 118, 28)
u174.reheat = Color3.fromRGB(184, 72, 36)
u174.reverse = Color3.fromRGB(150, 38, 30)
u174.fail = Color3.fromRGB(96, 28, 24)
local u200 = {cont = uitheme.fuel.text, takeoff = uitheme.quests.text}
u200.reheat = Color3.fromRGB(255, 128, 72)
u200.reverse = Color3.fromRGB(255, 96, 82)
u200.fail = uitheme.danger.text
local u217 = {off = {"OFF", grey}}
u217.crank = {"CRANK", text}
u217.start = {"START", text}
u217.light = {"LIGHT", text}
u217.run = {"RUN", text_3}
u217.out = {"OUT", text_2}
u217.fail = {"FAIL", text_2}
local u239 = {}
local u240 = (-1 / 0)
local u241 = (-1 / 0)
local u242 = true
local u243 = false

local function zoom() -- Line: 135; upvalues: u239 (ref)
    local scale = u239.scale
    return scale and 0 < scale.Scale and scale.Scale or 1
end

local function cellof(a1, a2) -- Line: 141
    local v1 = a1:FindFirstChild(a2, true)
    return {
        frame = v1,
        icon = v1:WaitForChild("icon"),
        value = v1:WaitForChild("value"),
        unit = v1:FindFirstChild("unit"),
        ring = v1:FindFirstChild("ring"),
    }
end

local function pitchmarks(a1) -- Line: 157
    local label

    if not a1 then
        return nil
    end

    local v1 = {}

    for i, v in ipairs(a1:GetChildren()) do
        label = v:FindFirstChild("label")

        if label then
            table.insert(
                v1,
                {frame = v, label = label, order = v.LayoutOrder}
            )
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 170
            return a1.order < a2.order
        end
    )

    return #v1 > 1 and {frame = a1, marks = v1} or nil
end

local function throttlebar(a1) -- Line: 177; upvalues: pitchmarks (val)
    local v1, v2
    local throttle = a1:FindFirstChild("throttle", true)

    if not throttle then
        return nil
    end

    local track = throttle:WaitForChild("track")
    local handle = throttle:WaitForChild("handle")
    local output = throttle:WaitForChild("output")
    local scale = throttle:WaitForChild("scale")
    local v3 = {}
    local caption = throttle:FindFirstChild("caption")
    local v4 = nil

    if caption then
        v4 = caption:Clone()
        v4:ClearAllChildren()

        v4.Name = "setspeed"
        v4.AnchorPoint = Vector2.zero
        v4.Position = UDim2.new(0, 0, 0, -24)
        v4.Size = UDim2.new(1, 0, 0, 20)
        v4.TextScaled = false
        v4.TextSize = 20
        v4.TextStrokeTransparency = 0.4
        v4.Visible = false
        v4.Parent = caption
    end

    for i = 1, 8 do
        v1 = track:FindFirstChild("bar" .. i)

        if not v1 then
            break
        end

        v2 = output:Clone()
        v2.Name = "chev" .. i
        v2.ZIndex = output.ZIndex + 2
        v2.Visible = false
        v2.Parent = throttle

        table.insert(
            v3,
            {
                frame = v1,
                cover = v1:WaitForChild("cover"),
                ab = v1:FindFirstChild("ab"),
                fill = v1.BackgroundColor3,
                chev = v2,
            }
        )
    end

    local revzone = track:FindFirstChild("revzone")
    local v5 = nil
    local v6 = nil
    local cont = scale:FindFirstChild("cont")

    if cont and not scale:FindFirstChild("rev") then
        v5 = cont:Clone()
        v5.Name = "rev"

        v5:ClearAllChildren()

        v5.Parent = scale
    end

    local regime = throttle:FindFirstChild("regime")

    if revzone and regime and not revzone:FindFirstChild("label") then
        v6 = regime:Clone()
        v6:ClearAllChildren()

        v6.Name = "label"
        v6.AnchorPoint = Vector2.zero
        v6.Position = UDim2.fromScale(0, 0)
        v6.Size = UDim2.fromScale(1, 1)
        v6.BackgroundTransparency = 1
        v6.TextScaled = false
        v6.TextSize = 11
        v6.TextXAlignment = Enum.TextXAlignment.Center
        v6.TextYAlignment = Enum.TextYAlignment.Center
        v6.ZIndex = revzone.ZIndex + 2
        v6.Parent = revzone
    end

    return {
        frame = throttle,
        track = track,
        bars = v3,
        width = track.Size.X.Offset,
        revzone = revzone,
        revband = v5 or scale:FindFirstChild("rev"),
        revlabel = v6 or revzone and revzone:FindFirstChild("label"),
        revtint = revzone and revzone.BackgroundColor3,
        handle = handle,
        value = handle:WaitForChild("value"),
        output = output,
        regime = throttle:FindFirstChild("regime"),
        bands = {
            cont = scale:FindFirstChild("cont"),
            takeoff = scale:FindFirstChild("takeoff"),
            reheat = scale:FindFirstChild("reheat"),
        },
        scale = scale,
        limit = scale:FindFirstChild("limit"),
        caption = caption,
        setspeed = v4,
        pitch = pitchmarks(throttle:FindFirstChild("pitch")),
        mct = throttle:GetAttribute("mct") or 0.85,
        outx = output.Position.X.Offset,
        handlex = track.Position.X.Offset + track.Size.X.Offset / 2,
        narrow = throttle.Size.X.Offset,
        top = track.Position.Y.Offset,
        height = track.Size.Y.Offset,
        size = handle.Size.Y.Offset,
    }
end

local function turbobox(a1) -- Line: 306; upvalues: grey (val), white (val)
    if a1 and a1.caption then
        local v1, v2, v3
        local Frame = Instance.new("Frame")
        Frame.Name = "turbo"
        Frame.BorderSizePixel = 0
        Frame.BackgroundColor3 = a1.frame.BackgroundColor3
        Frame.BackgroundTransparency = a1.frame.BackgroundTransparency
        Frame.Position = UDim2.fromOffset(0, -52)
        Frame.Size = UDim2.new(1, 0, 0, 46)
        Frame.Visible = false
        local UIShadow = a1.frame:FindFirstChildOfClass("UIShadow")

        if UIShadow then
            UIShadow:Clone().Parent = Frame
        end

        local v4 = {frame = Frame}

        for i, v in ipairs({"TQ", "ITT", "NG"}) do
            v2 = 2 + (i - 1) * 14
            v3 = a1.caption:Clone()

            v3:ClearAllChildren()

            v3.Name = "k" .. v
            v3.AnchorPoint = Vector2.zero
            v3.Position = UDim2.fromOffset(4, v2)
            v3.Size = UDim2.fromOffset(28, 14)
            v3.TextScaled = false
            v3.TextSize = 11
            v3.TextColor3 = grey
            v3.TextXAlignment = Enum.TextXAlignment.Left
            v3.Text = v
            v3.Parent = Frame
            v1 = v3:Clone()
            v1.Name = "v" .. v
            v1.Position = UDim2.fromOffset(30, v2)
            v1.Size = UDim2.new(1, -34, 0, 14)
            v1.TextSize = 12
            v1.TextColor3 = white
            v1.TextXAlignment = Enum.TextXAlignment.Right
            v1.Text = ""
            v1.Parent = Frame
            v4[v] = v1
        end

        a1.frame.ClipsDescendants = false
        Frame.Parent = a1.frame

        return v4
    end

    return nil
end

local function square(a1) -- Line: 365
    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("UICorner") and 6 <= v.CornerRadius.Offset then
            v.CornerRadius = UDim.new(0, 0)
        end
    end
end

local function shape(a1) -- Line: 373
    local v1 = a1:gsub("<[^>]*>", "")

    if v1 == "SPACE" then
        return "keyspace"
    end

    if utf8.len(v1) and (utf8.len(v1)) <= 1 then
        return "keynormal"
    end

    return "keywide"
end

local u251 = {
    planegear = "G",
    planeflapsup = "[",
    planeflapsdown = "]",
    planeairbrake = "'",
    planespoilers = "H",
}

local function lookatkeys() -- Line: 394; upvalues: u239 (ref), u251 (val)
    local Attribute, Attribute_2, Attribute_3, err, success, v1, v2, v3, v4, v5, v6, v7
    local getKeybind = _G.getKeybind

    for i, v in ipairs(u239.caps) do
        Attribute = v.key:GetAttribute("action")
        v5 = false
        v6 = nil

        if getKeybind then
            success, err = pcall(getKeybind, Attribute)
            v5 = success
            v6 = err
        end

        if not v5 or typeof(v6) ~= "string" or v6 == "" or v6 == "Not Bound" then
            v5 = true
            v6 = u251[Attribute] or "Not Bound"
        end

        if v5 and typeof(v6) == "string" then
            v4 = true

            if v6 ~= "" then
                v4 = v6 == "Not Bound"
            end

            v.key.Visible = not v4

            if not v4 then
                v7 = v6:find("<") and v6 or string.upper(v6)

                if v.label.Text ~= v7 then
                    v2 = v7:gsub("<[^>]*>", "")
                    v1 = if v2 == "SPACE" then
                        "keyspace"
                    else
                        if not utf8.len(v2) then
                            "keywide"
                        else
                            if not ((utf8.len(v2)) <= 1) then "keywide" else "keynormal"
                    Attribute_2 = u239.frame:GetAttribute(v1) or v.key.Size.X.Offset
                    Attribute_3 = u239.frame:GetAttribute(v1 .. "text") or v.label.TextSize
                    v.label.Text = v7
                    v.label.TextSize = Attribute_3

                    if v1 == "keywide" then
                        v3 = v7:gsub("<[^>]*>", "")
                        Attribute_2 = math.max(Attribute_2, (math.ceil((utf8.len(v3) or #v3) * Attribute_3 * 0.62)) + 12)
                    end

                    v.key.Size = UDim2.fromOffset(Attribute_2, v.key.Size.Y.Offset)
                end
            end
        end
    end
end

local function hover(a1) -- Line: 438
    local ring = a1.ring

    if not ring then
        return
    end

    ring.Enabled = false
    a1.frame.MouseEnter:Connect(function() -- Line: 445; upvalues: ring (val)
        ring.Enabled = true
    end)

    a1.frame.MouseLeave:Connect(function() -- Line: 449; upvalues: ring (val)
        ring.Enabled = false
    end)
end

local function folded() -- Line: 454; upvalues: u239 (ref), settings (val)
    local fold = u239.fold

    if not fold then
        return
    end

    local v1 = settings.get("hudcontrols") == 0

    if fold.block then
        fold.block.Visible = not v1
    end

    if fold.glyph then
        local v2 = if not v1 then 0 else 180
        fold.glyph.Rotation = v2
    end
end

local function wire(a1)
    -- Line: 470
    -- upvalues: u239 (ref), cellof (val), throttlebar (val), adi (val), hudscale (val), ecam (val), u240 (ref)
    -- upvalues: turbobox (val), flightdeck (val), altmode (val), settings (val), hover (val), square (val)
    if a1 and a1.Parent and u239.ui ~= a1 then
        local Attribute, Frame, TextLabel, face_2, v1, v2, v3, v4
        local cockpit = a1:WaitForChild("cockpit", 10)

        if not cockpit then
            return
        end

        if u239.unbind then
            u239.unbind()
        end

        u239 = {
            reveal = 0,
            on = false,
            ui = a1,
            frame = cockpit,
            home = cockpit.Position,
            size = cockpit.Size,
            row1 = cockpit:WaitForChild("row1"),
            ias = cellof(cockpit, "ias"),
            alt = cellof(cockpit, "alt"),
            throttle = throttlebar(cockpit),
            eng = cellof(cockpit, "eng"),
            flaps = cellof(cockpit, "flaps"),
            brake = cellof(cockpit, "brake"),
            adi = adi.wire(cockpit:FindFirstChild("adi", true)),
            windows = {},
        }
        u239.scale = hudscale.bind("flight", cockpit)
        u239.ecam = ecam.wire(cockpit, u239.row1)
        u239.keys = {}
        u239.caps = {}

        for i, v in ipairs(cockpit:GetDescendants()) do
            if v.Name == "key" and v:IsA("GuiObject") and not v:FindFirstChild("label", true) then
                Frame = Instance.new("Frame")
                Frame.Name = "cap"
                Frame.AutomaticSize = Enum.AutomaticSize.XY
                Frame.BackgroundTransparency = 1

                Frame:AddTag("ui-keycap")
                Frame:AddTag("ui-keypart")

                TextLabel = Instance.new("TextLabel")
                TextLabel.Name = "label"
                TextLabel.AutomaticSize = Enum.AutomaticSize.XY
                TextLabel.BackgroundTransparency = 1
                TextLabel.Text = ""

                TextLabel:AddTag("ui-keyface")
                TextLabel:AddTag("ui-keytext")

                TextLabel.Parent = Frame
                Frame.Parent = v
            end

            if v.Name == "key" and v:IsA("GuiObject") then
                face_2 = v:FindFirstChild("face")
                Attribute = v:GetAttribute("keycode")
                v4 = {
                    down = 0,
                    key = v,
                    face = face_2,
                    label = v:FindFirstChild("label", true),
                    action = v:GetAttribute("action"),
                    code = Attribute and Enum.KeyCode[Attribute],
                    at = face_2 and face_2.Position,
                    colour = face_2 and face_2.BackgroundColor3,
                }

                table.insert(u239.keys, v4)

                if v4.action then
                    table.insert(u239.caps, v4)
                end
            end
        end

        u240 = (-1 / 0)
        u239.needle = u239.ias.icon:WaitForChild("needle")
        u239.prop = u239.eng.icon:WaitForChild("prop")
        u239.rotor = u239.eng.icon:FindFirstChild("rotor")

        for i2, i3 in ipairs({"gear", "spoiler", "air", "dump"}) do
            if cockpit:FindFirstChild(i3, true) then
                u239[i3] = (cellof(cockpit, i3))
                u239[i3].frame.Visible = false
            end
        end

        for i4, j in ipairs({"nr", "ne"}) do
            if cockpit:FindFirstChild(j, true) then
                v3 = cellof(cockpit, j)
                v3.needle = v3.icon:FindFirstChild("needle")
                v3.frame.Visible = false
                u239[j] = v3
            end
        end

        u239.turbo = turbobox(u239.throttle)
        u239.main = cockpit:FindFirstChild("main")
        local v5 = u239
        local main = u239.main and u239.main.Size.Y.Offset
        v5.mainh = main
        u239.flap = u239.flaps.icon:WaitForChild("flap")
        u239.padl = u239.brake.icon:WaitForChild("padl")
        u239.padr = u239.brake.icon:WaitForChild("padr")
        u239.parked = ((u239.brake.icon:WaitForChild("disc")):WaitForChild("face")):WaitForChild("p")

        u239.eng.frame.MouseButton1Click:Connect(flightdeck.engine)
        u239.brake.frame.MouseButton1Click:Connect(flightdeck.park)

        if u239.dump then
            u239.dump.frame.MouseButton1Click:Connect(flightdeck.dump)
        end

        u239.flaps.frame.MouseButton1Click:Connect(function() -- Line: 593; upvalues: flightdeck (upval)
            flightdeck.flaps(1)
        end)

        u239.flaps.frame.MouseButton2Click:Connect(function() -- Line: 597; upvalues: flightdeck (upval)
            flightdeck.flaps(-1)
        end)

        v5 = u239
        local bind = altmode.bind
        local frame_6 = u239.flaps.frame
        local v6 = {
            wheel = function(a1) -- Line: 601; upvalues: flightdeck (upval)
                flightdeck.flaps(-a1)
            end,
        }
        v5.unbind = bind(frame_6, v6)
        local collapse = cockpit:FindFirstChild("collapse", true)

        if collapse then
            u239.fold = {
                frame = collapse,
                ring = collapse:FindFirstChild("ring"),
                glyph = collapse:FindFirstChild("glyph"),
                block = cockpit:FindFirstChild("controls", true),
            }
            collapse.MouseButton1Click:Connect(function() -- Line: 615; upvalues: settings (upval)
                settings.set("hudcontrols", if settings.get("hudcontrols") ~= 0 then 0 else 1)
            end)
        end

        local controls = cockpit:FindFirstChild("controls", true)
        local strips = controls and controls:FindFirstChild("strips")
        local stack = cockpit:FindFirstChild("stack", true)
        local main_2 = cockpit:FindFirstChild("main")
        local UISizeConstraint = strips and strips:FindFirstChildOfClass("UISizeConstraint")

        if controls and stack and main_2 and UISizeConstraint then
            v3 = {}

            for i5, k in ipairs(strips:GetChildren()) do
                if k:IsA("GuiObject") then
                    table.insert(v3, k)
                end
            end

            table.sort(
                v3,
                function(a1, a2) -- Line: 635
                    return a1.LayoutOrder < a2.LayoutOrder
                end
            )

            u239.dock = {
                controls = controls,
                items = v3,
                limit = UISizeConstraint,
                cap = UISizeConstraint.MaxSize.X,
                wrap = strips:FindFirstChildOfClass("UIListLayout"),
                pad = controls:FindFirstChildOfClass("UIPadding"),
                main = main_2,
                inset = main_2:FindFirstChildOfClass("UIPadding"),
                row = main_2:FindFirstChildOfClass("UIListLayout"),
                stack = stack,
                box = v1:FindFirstChild("quests2"),
                walls = {
                    v1:FindFirstChild("hotbar") or false,
                    v1:FindFirstChild("minimap") or false,
                },
            }
        end

        local _ipairs_3 = ipairs
        local v7 = {
            u239.eng,
            u239.flaps,
            u239.brake,
            u239.dump or false,
            u239.fold or false,
        }

        for i6, n in _ipairs_3(v7) do
            if n then
                hover(n)
            end
        end

        local fold = u239.fold

        if fold then
            v6 = settings.get("hudcontrols") == 0

            if fold.block then
                fold.block.Visible = not v6
            end

            if fold.glyph then
                v7 = if not v6 then 0 else 180
                fold.glyph.Rotation = v7
            end
        end

        for k2, m in pairs(v1:GetChildren()) do
            v2 = m:IsA("GuiObject") and m:FindFirstChild("frame")

            if v2 and v2:IsA("GuiObject") then
                table.insert(u239.windows, v2)
            end
        end

        square(cockpit)

        cockpit.Visible = false
    end
end

local function presskeys(a1) -- Line: 675; upvalues: UserInputService (val), u239 (ref)
    local at, down_2, face, v1, v2
    local keybindSystem = _G.keybindSystem
    local v3 = UserInputService:GetFocusedTextBox() ~= nil
    local v4 = 1 - math.exp(-a1 * 40)

    for i, v in ipairs(u239.keys) do
        face = v.face

        if face then
            v1 = false

            if not v3 then
                if v.code then
                    v1 = UserInputService:IsKeyDown(v.code)
                elseif v.action and keybindSystem and keybindSystem.areActionKeysPressed then
                    v1 = not not keybindSystem:areActionKeysPressed(v.action)
                end
            end

            down_2 = v.down
            v2 = if not v1 then 0 else 1
            v.down = v.down + (v2 - v.down) * v4

            if 0.001 < (math.abs(v.down - down_2)) or v1 and v.down < 1 then
                at = v.at
                face.Position = UDim2.new(at.X.Scale, at.X.Offset, at.Y.Scale, at.Y.Offset + math.floor(2 * v.down + 0.5))
                face.BackgroundColor3 = v.colour:Lerp(Color3.new(0, 0, 0), 0.12 * v.down)
            end
        end
    end
end

local function covered() -- Line: 708; upvalues: u239 (ref)
    local AbsolutePosition_2, AbsoluteSize
    local AbsolutePosition = u239.frame.AbsolutePosition
    local AbsoluteSize_2 = u239.frame.AbsoluteSize

    for i, v in ipairs(u239.windows) do
        if v.Parent and v.Visible and v.Parent.Visible then
            AbsolutePosition_2 = v.AbsolutePosition
            AbsoluteSize = v.AbsoluteSize

            if AbsolutePosition.X < AbsolutePosition_2.X + AbsoluteSize.X
                and AbsolutePosition_2.X < AbsolutePosition.X + AbsoluteSize_2.X
                and AbsolutePosition.Y < AbsolutePosition_2.Y + AbsoluteSize.Y
                and AbsolutePosition_2.Y < AbsolutePosition.Y + AbsoluteSize_2.Y then
                return true
            end
        end
    end

    return false
end

local function place(a1) -- Line: 724; upvalues: u239 (ref)
    local frame = u239.frame
    local home = u239.home
    local panel = a1.panel
    local v1 = home

    if panel and panel.Parent and panel.Visible and 0 < panel.AbsoluteSize.X then
        local v2 = frame.AbsolutePosition.X
            - (frame.Position.X.Offset - home.X.Offset)
        local v3 = panel.AbsolutePosition.X + panel.AbsoluteSize.X + 8

        if v2 < v3 then
            v1 = UDim2.new(home.X.Scale, home.X.Offset + math.floor(v3 - v2 + 0.5), home.Y.Scale, home.Y.Offset)
        end
    end

    if frame.Position ~= v1 then
        frame.Position = v1
    end
end

local function dock() -- Line: 743; upvalues: u239 (ref), u141 (val)
    local dock = u239.dock

    if dock and dock.controls.Visible then
        local X_2, Y
        local scale = u239.scale
        local Scale = scale and 0 < scale.Scale and scale.Scale or 1
        local box = dock.box or u239.ui
        local v1 = box.AbsolutePosition.X + box.AbsoluteSize.X
        local v2 = dock.stack.AbsolutePosition.X + dock.stack.AbsoluteSize.X
        local v3 = v2 + (dock.row and dock.row.Padding.Offset or 0) * Scale

        for i, v in ipairs(dock.walls) do
            if v and v.Visible and 0 < v.AbsoluteSize.X then
                v1 = math.min(v1, v.AbsolutePosition.X)
            end
        end

        local SSG = u141:FindFirstChild("SSG")
        local FrameBoxShade = SSG and SSG:FindFirstChild("FrameBoxShade")

        if FrameBoxShade and FrameBoxShade.Visible and 0 < FrameBoxShade.AbsoluteSize.X then
            v1 = math.min(v1, FrameBoxShade.AbsolutePosition.X)
        end

        v2 = math.floor(v1 - 20 - v3)
        v1 = (dock.wrap and dock.wrap.Padding.Offset or 0) * Scale
        v3 = v2 > 0
        local v4 = 0
        local v5 = 0
        local v6 = 0

        for i2, i3 in ipairs(dock.items) do
            if i3.Visible then
                X_2 = i3.AbsoluteSize.X
                Y = i3.AbsoluteSize.Y

                if v2 < X_2 then
                    v3 = false
                    break
                end

                if not (v5 > 0) or not (v5 + v1 + X_2 <= v2) then
                    v4 = v4 + (v5 > 0 and v6 + v1 or 0)
                    v5 = X_2
                    v6 = Y
                else
                    v5 = v5 + (v1 + X_2)
                    v6 = math.max(v6, Y)
                end
            end
        end

        local Y_2 = dock.main.AbsoluteSize.Y
        v5 = Y_2 - (dock.inset and dock.inset.PaddingTop.Offset or 0) * Scale
        v1 = v3 and v4 + v6 <= v5
        local main = v1 and dock.main or u239.frame

        if dock.controls.Parent ~= main then
            local controls = dock.controls
            local v7 = v1 and dock.stack.LayoutOrder + 1 or u239.row1.LayoutOrder - 1
            controls.LayoutOrder = v7
            dock.controls.Parent = main

            if dock.pad then
                dock.pad.PaddingBottom = UDim.new(0, if not v1 then 6 else 0)
            end
        end

        local cap = v1 and math.floor(v2 / Scale) or dock.cap

        if dock.limit.MaxSize.X ~= cap then
            dock.limit.MaxSize = Vector2.new(cap, (1 / 0))
        end
    end
end

local function set(a1, a2, a3) -- Line: 819
    if a1.Text ~= a2 then
        a1.Text = a2
    end

    if a3 and a1.TextColor3 ~= a3 then
        a1.TextColor3 = a3
    end
end

local function span(a1, a2, a3) -- Line: 829
    if not a1 then
        return
    end

    a1.Position = UDim2.fromOffset(a1.Position.X.Offset, a2)
    a1.Size = UDim2.fromOffset(a1.Size.X.Offset, a3 - a2)
end

local function lever(a1, a2, a3)
    -- Line: 836
    -- upvalues: u161 (val), u200 (val), grey (val), u156 (val), white (val), text_3 (val), units (val), bar (val)
    -- upvalues: text_2 (val), text (val), u162 (val), u174 (val)
    local v1, v2, v3, v4, v5, v6, v7

    if not a1 then
        return
    end

    local v8 = math.clamp(a2.throttle or 0, 0, 1)
    local detent = a2.detent
    local v9 = detent or 1
    local v10 = v9 * a1.mct
    local v11 = a2.lever == "collective"
    local v12 = a2.hasreverse == true
    local v13 = not v11
    local v14 = if not v13 then 0 else 30
    local u1118 = a1.height - a1.size - v14

    local function at(a1_2) -- Line: 856; upvalues: a1 (val), u1118 (val)
        return (math.floor(a1.size / 2 + (1 - a1_2) * u1118 + 0.5))
    end

    if a1.revzone then
        a1.revzone.Visible = v13

        if v13 then
            a1.revzone.Position = UDim2.fromOffset(0, a1.height - v14)
            a1.revzone.Size = UDim2.new(1, 0, 0, v14)
            local revtint = v12 and a1.revtint or u161

            if a1.revzone.BackgroundColor3 ~= revtint then
                a1.revzone.BackgroundColor3 = revtint
            end
        end
    end

    if a1.revlabel then
        a1.revlabel.Visible = v13
        local revlabel = a1.revlabel
        v3 = if not v12 then "NO REV" else "REV"
        local reverse = v12 and u200.reverse or grey

        if revlabel.Text ~= v3 then
            revlabel.Text = v3
        end

        if reverse and revlabel.TextColor3 ~= reverse then
            revlabel.TextColor3 = reverse
        end
    end

    if a1.revband then
        a1.revband.Visible = v13

        if v13 then
            local revband = a1.revband
            v3 = a1.height - v14
            local height = a1.height

            if revband then
                revband.Position = UDim2.fromOffset(revband.Position.X.Offset, v3)
                revband.Size = UDim2.fromOffset(revband.Size.X.Offset, height - v3)
            end

            v2 = v12 and u156 or grey

            if a1.revband.BackgroundColor3 ~= v2 then
                a1.revband.BackgroundColor3 = v2
            end
        end
    end

    if a1.caption then
        if v11 then
            local caption = a1.caption
            v3 = white

            if caption.Text ~= "COLL" then
                caption.Text = "COLL"
            end

            if v3 and caption.TextColor3 ~= v3 then
                caption.TextColor3 = v3
            end
        elseif not a2.autothrottle then
            local caption_3 = a1.caption
            v3 = white

            if caption_3.Text ~= "THR" then
                caption_3.Text = "THR"
            end

            if v3 and caption_3.TextColor3 ~= v3 then
                caption_3.TextColor3 = v3
            end
        else
            local caption_2 = a1.caption
            v3 = text_3

            if caption_2.Text ~= "A/THR" then
                caption_2.Text = "A/THR"
            end

            if v3 and caption_2.TextColor3 ~= v3 then
                caption_2.TextColor3 = v3
            end
        end
    end

    if a1.setspeed then
        local autothrottle = not v11 and a2.autothrottle and a2.speedset
        local setspeed = a1.setspeed
        v3 = false

        if autothrottle ~= nil then
            v3 = autothrottle ~= false
        end

        setspeed.Visible = v3

        if autothrottle then
            local setspeed_2 = a1.setspeed
            v3 = units.fmt(
                "speed",
                autothrottle / 1.94384,
                {nosym = true}
            )
            v4 = text_3

            if setspeed_2.Text ~= v3 then
                setspeed_2.Text = v3
            end

            if v4 and setspeed_2.TextColor3 ~= v4 then
                setspeed_2.TextColor3 = v4
            end
        end
    end

    if a1.limit then
        a1.limit.Visible = not v11
    end

    if a1.pitch then
        local pitchmax = v11 and a2.pitchmax or nil
        a1.pitch.frame.Visible = pitchmax ~= nil
        a1.scale.Visible = pitchmax == nil
        local narrow = pitchmax and a1.narrow + 34 or a1.narrow

        if a1.frame.Size.X.Offset ~= narrow then
            a1.frame.Size = UDim2.fromOffset(narrow, a1.frame.Size.Y.Offset)
        end

        if pitchmax and a1.pitchtop ~= pitchmax then
            a1.pitchtop = pitchmax
            v2 = a2.pitchmin or 0
            v3 = #a1.pitch.marks

            for i, v in ipairs(a1.pitch.marks) do
                v6 = (i - 1) / (v3 - 1)
                v.frame.Position = UDim2.new(0, v.frame.Position.X.Offset, 0, (math.floor(a1.size / 2 + (1 - v6) * u1118 + 0.5)))
                v.label.Text = tostring((math.floor(v2 + (pitchmax - v2) * v6 + 0.5)))
            end
        end
    end

    v2 = math.clamp(a2.reverse or 0, 0, 1)
    v3 = (math.floor(a1.size / 2 + (1 - v8) * u1118 + 0.5))
        + math.floor(v2 * v14 + 0.5)
    a1.handle.Position = UDim2.new(0, a1.handlex, 0, a1.top + v3)
    local value = a1.value
    local v15 = tostring((math.floor(v8 * 100 + 0.5)))

    if value.Text ~= v15 then
        value.Text = v15
    end

    v3 = a2.autothrottle and bar or white

    if a1.handle.BackgroundColor3 ~= v3 then
        a1.handle.BackgroundColor3 = v3
    end

    local v16 = nil

    if v11 then
        if v8 < 0.005 then
            v4 = "cont"
            v15 = "FLAT"
            v16 = grey
        elseif 1 <= (a2.output or 0) then
            v4 = "reheat"
            v15 = "MAX"
        elseif not (v10 <= v8) then
            v4 = "cont"
            v15 = "CONT"
        else
            v4 = "takeoff"
            v15 = "TO"
        end

        if a2.vrs then
            v15 = "VRS"
            v16 = text_2
        elseif a2.autorotating then
            v15 = "AUTO"
            v16 = text
        end
    elseif u162[a2.engine or ""] then
        v4 = "fail"
        v15 = "FAIL"
        v16 = text_2
    elseif v2 > 0.01 then
        v4 = "reverse"
        v15 = "REV"
    elseif a2.reheat then
        v4 = "reheat"
        v15 = "TOGA"
    elseif not detent then
        if v10 <= v8 then
            v4 = "takeoff"
            v15 = "TOGA"
        elseif not (v8 >= 0.005) then
            v4 = "cont"
            v15 = "IDLE"
        else
            v4 = "cont"
            v15 = "CLB"
        end
    elseif detent + 0.001 < v8 then
        v4 = "reheat"
        v15 = "TOGA"
    elseif v10 <= v8 then
        v4 = "takeoff"
        v15 = "TOGA"
    elseif not (v8 >= 0.005) then
        v4 = "cont"
        v15 = "IDLE"
    else
        v4 = "cont"
        v15 = "CLB"
    end

    if a1.regime then
        if not a2.autothrottle or v16 then
            local regime_2 = a1.regime
            v6 = v16 or not (v15 ~= "IDLE") and grey or u200[v4]

            if regime_2.Text ~= v15 then
                regime_2.Text = v15
            end

            if v6 and regime_2.TextColor3 ~= v6 then
                regime_2.TextColor3 = v6
            end
        else
            local regime = a1.regime
            v5 = a2.holdword or "SPD"
            v6 = text_3

            if regime.Text ~= v5 then
                regime.Text = v5
            end

            if v6 and regime.TextColor3 ~= v6 then
                regime.TextColor3 = v6
            end
        end
    end

    local engines = a2.engines
    v15 = engines and #engines or 0
    v3 = u174[v4]

    if a1.bars then
        local v17 = #a1.bars

        if v17 > 0 then
            local fail, v18, v19, v20, v21, v22
            local v23 = #a1.bars
            v4 = math.clamp(v15 > 0 and v15 or 1, 1, v23)
            v11 = math.max(2, (math.floor((a1.width - (v4 - 1) * 2) / v4)))
            v17 = 1 - math.exp(-a3 / 0.12)
            v1 = a2

            for i2, i3 in ipairs(a1.bars) do
                v18 = i2 <= v4
                i3.frame.Visible = v18

                if i3.chev and not v18 then
                    i3.chev.Visible = false
                end

                if v18 then
                    v19 = engines and engines[i2]
                    i3.frame.Position = UDim2.fromOffset((i2 - 1) * (v11 + 2), 0)
                    i3.frame.Size = UDim2.fromOffset(v11, a1.height - v14)
                    v7 = v19 and math.clamp(v19.output or 0, 0, 1) or v8
                    i3.cover.Size = UDim2.new(1, 0, 0, (math.floor(a1.size / 2 + (1 - v7) * u1118 + 0.5)))

                    if i3.chev then
                        v20 = v2 > 0.01
                            and (math.floor(a1.size / 2 + 1 * u1118 + 0.5))
                                + math.floor(v7 * v14 + 0.5)
                            or math.floor(a1.size / 2 + (1 - v7) * u1118 + 0.5)
                        v21 = math.floor(v4 / 2)
                        v22 = a1.handlex - a1.width / 2
                        i3.chev.Visible = v15 > 0

                        if not (i2 <= v21) then
                            i3.chev.Rotation = -90
                            i3.chev.AnchorPoint = Vector2.new(0, 0.5)
                            i3.chev.Position = UDim2.fromOffset(v22 + a1.width + 2 + (i2 - v21 - 1) * 6, a1.top + v20)
                        else
                            i3.chev.Rotation = 90
                            i3.chev.AnchorPoint = Vector2.new(1, 0.5)
                            i3.chev.Position = UDim2.fromOffset(v22 - 2 - (v21 - i2) * 6, a1.top + v20)
                        end

                        v22 = v19 and v19.failed and text_2 or white

                        if i3.chev.ImageColor3 ~= v22 then
                            i3.chev.ImageColor3 = v22
                        end
                    end

                    fail = v19 and v19.failed and u174.fail or v3
                    v19 = i3.fill:Lerp(fail, v17)

                    if (math.abs(v19.R - fail.R))
                        + math.abs(v19.G - fail.G)
                        + math.abs(v19.B - fail.B)
                        < 0.004 then
                        v19 = fail
                    end

                    if v19 ~= i3.fill then
                        i3.fill = v19
                        i3.frame.BackgroundColor3 = v19
                    end

                    if i3.ab then
                        i3.ab.Visible = detent ~= nil

                        if detent then
                            i3.ab.Size = UDim2.new(1, 0, 0, (math.floor(a1.size / 2 + (1 - detent) * u1118 + 0.5)))
                        end
                    end
                end
            end
        end
    end

    if a1.output then
        a1.output.Visible = v15 == 0

        if v15 == 0 then
            local output_2 = a1.output
            local new_4 = UDim2.new
            local outx = a1.outx
            local top = a1.top
            v7 = math.clamp(v1.output or 0, 0, 1)
            output_2.Position = new_4(0, outx, 0, top + math.floor(a1.size / 2 + (1 - v7) * u1118 + 0.5))
        end
    end

    v16 = (tostring(detent or false)) .. "/" .. v14

    if a1.laid ~= v16 then
        a1.laid = v16
        local cont = a1.bands.cont
        v5 = math.floor(a1.size / 2 + (1 - v10) * u1118 + 0.5)
        v6 = math.floor(a1.size / 2 + 1 * u1118 + 0.5)

        if cont then
            cont.Position = UDim2.fromOffset(cont.Position.X.Offset, v5)
            cont.Size = UDim2.fromOffset(cont.Size.X.Offset, v6 - v5)
        end

        local takeoff = a1.bands.takeoff
        v5 = math.floor(a1.size / 2 + (1 - v9) * u1118 + 0.5)
        v6 = math.floor(a1.size / 2 + (1 - v10) * u1118 + 0.5)

        if takeoff then
            takeoff.Position = UDim2.fromOffset(takeoff.Position.X.Offset, v5)
            takeoff.Size = UDim2.fromOffset(takeoff.Size.X.Offset, v6 - v5)
        end

        if a1.bands.reheat then
            a1.bands.reheat.Visible = detent ~= nil

            if detent then
                local reheat_2 = a1.bands.reheat
                v5 = math.floor(a1.size / 2 + 0 * u1118 + 0.5)
                v6 = math.floor(a1.size / 2 + (1 - detent) * u1118 + 0.5)

                if not reheat_2 then
                    return
                end

                reheat_2.Position = UDim2.fromOffset(reheat_2.Position.X.Offset, v5)
                reheat_2.Size = UDim2.fromOffset(reheat_2.Size.X.Offset, v6 - v5)
            end
        end
    end
end

local function nrcolour(a1, a2)
    -- Line: 1126
    -- upvalues: grey (val), u166 (val), text_2 (val), u163 (val), text (val), white (val), text_3 (val)
    if a1 < 1 then
        return grey
    end

    if u166[2] < a1 then
        return text_2
    end

    if u163[2] < a1 then
        return text
    end

    if a2 ~= "run" and a1 < u163[1] then
        return white
    end

    if u163[1] <= a1 then
        return text_3
    end

    if u166[1] <= a1 then
        return text
    end

    return text_2
end

local function necolour(a1) -- Line: 1146; upvalues: grey (val), text_2 (val), white (val)
    if a1 < 1 then
        return grey
    end

    if a1 > 105 then
        return text_2
    end

    return white
end

local function pct(a1, a2) -- Line: 1156
    return a1 and a2 and a2 > 0 and a1 / a2 * 100 or 0
end

local function tach(a1, a2, a3, a4, a5) -- Line: 1161
    if not a1 then
        return
    end

    a1.frame.Visible = a5 and a2 ~= nil

    if not a2 then
        return
    end

    local value = a1.value
    local v1 = tostring((math.floor(a2 + 0.5)))

    if value.Text ~= v1 then
        value.Text = v1
    end

    if a4 and value.TextColor3 ~= a4 then
        value.TextColor3 = a4
    end

    if a1.needle and a3 and a3 > 0 then
        a1.needle.Rotation = math.clamp(a2 / (a3 * 1.15), 0, 1) * 270 + 135
    end
end

local function smooth(a1) -- Line: 1175
    return a1 * a1 * (3 - 2 * a1)
end

local function reveal(a1, a2) -- Line: 1179; upvalues: u239 (ref), u173 (val), u242 (ref), u172 (val)
    debug.profilebegin("cockpithud.reveal")

    local frame = u239.frame
    local v1 = if not (u173[a1.engine or "off"] == true) then 1 else 0
    local v2 = u239
    v2.reveal = v2.reveal + (v1 - u239.reveal) * (1 - math.exp(-a2 / 0.13))

    if (math.abs(u239.reveal - v1)) < 0.003 then
        u239.reveal = v1
    end

    local reveal_3 = u239.reveal
    u239.eng.frame.Visible = false
    u239.on = reveal_3 > 0
    frame.Visible = u239.on
    u239.row1.Visible = u239.on
    u239.brake.frame.Visible = u239.on

    if u239.adi then
        u239.adi.frame.Visible = u239.on
    end

    if u239.throttle then
        u239.throttle.frame.Visible = u239.on
    end

    if not (reveal_3 >= 1) and not (reveal_3 <= 0) then
        frame.AutomaticSize = Enum.AutomaticSize.None
        frame.ClipsDescendants = true
        local shut = u239.shut

        if not shut then
            local AbsoluteSize = u239.eng.frame.AbsoluteSize
            local scale = u239.scale
            shut = AbsoluteSize / (scale and 0 < scale.Scale and scale.Scale or 1)
        end

        local full = u239.full or u172
        local v3 = reveal_3 * reveal_3 * (3 - 2 * reveal_3)
        frame.Size = UDim2.fromOffset(math.floor(shut.X + (full.X - shut.X) * v3 + 0.5), (math.floor(shut.Y + (full.Y - shut.Y) * v3 + 0.5)))

        debug.profileend()

        return
    end

    if frame.AutomaticSize ~= Enum.AutomaticSize.XY then
        frame.AutomaticSize = Enum.AutomaticSize.XY
        frame.ClipsDescendants = false
        frame.Size = u239.size
    end

    if not (reveal_3 >= 1) then
        if u242 or not u239.shut then
            v2 = u239
            local AbsoluteSize_3 = frame.AbsoluteSize
            local scale_3 = u239.scale
            v2.shut = AbsoluteSize_3 / (scale_3 and 0 < scale_3.Scale and scale_3.Scale or 1)
        end
    elseif u242 or not u239.full then
        v2 = u239
        local AbsoluteSize_2 = frame.AbsoluteSize
        local scale_2 = u239.scale
        v2.full = AbsoluteSize_2 / (scale_2 and 0 < scale_2.Scale and scale_2.Scale or 1)
    end

    debug.profileend()
end

local function unitlabel(a1, a2) -- Line: 1253; upvalues: units (val)
    local unit = a1 and a1.unit
    local v1 = string.upper(units.sym(a2))

    if unit and unit.Text ~= v1 then
        unit.Text = v1
    end
end

local function draw(a1, a2)
    -- Line: 1262
    -- upvalues: u239 (ref), units (val), text_2 (val), text (val), white (val), lever (val), u217 (val), tach (val)
    -- upvalues: grey (val), u166 (val), u163 (val), text_3 (val)
    local Attribute, fromOffset, v1, v2, v3, v4, v5
    debug.profilebegin("cockpithud.draw")

    local v6 = math.max(0, a1.ias or 0)
    local v7 = math.max(a1.stall or 0, a1.overspeed or 0)
    local value = u239.ias.value
    local v8 = units.fmt(
        "speed",
        v6 / 1.94384,
        {nosym = true}
    )
    local v9 = not (v7 ~= 2) and text_2 or not (v7 ~= 1) and text or white

    if value.Text ~= v8 then
        value.Text = v8
    end

    if v9 and value.TextColor3 ~= v9 then
        value.TextColor3 = v9
    end

    u239.needle.Rotation = math.clamp(v6 / (a1.dial or 250), 0, 1) * 270 + 135
    local value_2 = u239.alt.value
    v8 = units.fmt(
        "alt",
        math.max(0, a1.altitude or 0) / 3.28084,
        {nosym = true}
    )
    v9 = white

    if value_2.Text ~= v8 then
        value_2.Text = v8
    end

    if v9 and value_2.TextColor3 ~= v9 then
        value_2.TextColor3 = v9
    end

    local ias_2 = u239.ias
    local unit = ias_2 and ias_2.unit
    v6 = string.upper(units.sym("speed"))

    if unit and unit.Text ~= v6 then
        unit.Text = v6
    end

    local alt = u239.alt
    local unit_2 = alt and alt.unit
    v9 = string.upper(units.sym("alt"))

    if unit_2 and unit_2.Text ~= v9 then
        unit_2.Text = v9
    end

    lever(u239.throttle, a1, a2)

    local off = u217[a1.engine or "off"] or u217.off
    local value_3 = u239.eng.value
    v9 = off[1]
    local v10 = off[2]

    if value_3.Text ~= v9 then
        value_3.Text = v9
    end

    if v10 and value_3.TextColor3 ~= v10 then
        value_3.TextColor3 = v10
    end

    local v11 = false

    if a1.kind == "heli" then
        v11 = u239.rotor ~= nil
    end

    u239.prop.Visible = not v11

    if u239.rotor then
        u239.rotor.Visible = v11
    end

    local nr = u239.nr
    local nr_2 = a1.nr
    local nrmax = a1.nrmax
    local nr_3 = a1.nr
    local nrmax_2 = a1.nrmax
    local v12 = nr_3 and nrmax_2 and nrmax_2 > 0 and nr_3 / nrmax_2 * 100 or 0
    local engine = a1.engine

    tach(nr, nr_2, nrmax, if not (v12 < 1) then if not (u166[2] < v12) then if not (u163[2] < v12) then if engine == "run" then if not (u163[1] <= v12) then if not (u166[1] <= v12) then text_2 else text else text_3 else if not (v12 < u163[1]) then if not (u163[1] <= v12) then if not (u166[1] <= v12) then text_2 else text else text_3 else white else text else text_2 else grey, u239.on)

    local ne = u239.ne
    local ne_2 = a1.ne
    local nemax = a1.nemax
    local ne_3 = a1.ne
    local nemax_2 = a1.nemax
    v12 = ne_3 and nemax_2 and nemax_2 > 0 and ne_3 / nemax_2 * 100 or 0

    tach(ne, ne_2, nemax, if not (v12 < 1) then if not (v12 > 105) then white else text_2 else grey, u239.on)

    local tq = a1.tq
    local itt = a1.itt
    local ng = a1.ng
    local turbo = u239.turbo

    if turbo then
        local on = u239.on and tq ~= nil
        v5 = if not on then 0 else 52
        turbo.frame.Visible = on

        if u239.main
            and u239.mainh
            and u239.main.Size.Y.Offset ~= u239.mainh + v5 then
            u239.main.Size = UDim2.new(u239.main.Size.X.Scale, u239.main.Size.X.Offset, 0, u239.mainh + v5)
        end

        if u239.throttle and u239.throttle.setspeed then
            u239.throttle.setspeed.Position = UDim2.new(0, 0, 0, -24 - v5)
        end

        if on then
            v5 = a1.ittmax or 805
            local TQ = turbo.TQ
            v1 = ("%*%%"):format((math.floor(tq + 0.5)))
            v2 = tq > 105 and text_2 or tq > 100.5 and text or white

            if TQ.Text ~= v1 then
                TQ.Text = v1
            end

            if v2 and TQ.TextColor3 ~= v2 then
                TQ.TextColor3 = v2
            end

            local ITT = turbo.ITT
            v1 = units.fmt(
                "temp",
                itt or 0,
                {nosym = true}
            )
            v2 = v5 < (itt or 0) and text_2 or v5 - 40 < (itt or 0) and text or white

            if ITT.Text ~= v1 then
                ITT.Text = v1
            end

            if v2 and ITT.TextColor3 ~= v2 then
                ITT.TextColor3 = v2
            end

            local NG = turbo.NG
            v1 = ("%*%%"):format((math.floor((ng or 0) + 0.5)))
            v2 = 104 < (ng or 0) and text_2 or white

            if NG.Text ~= v1 then
                NG.Text = v1
            end

            if v2 and NG.TextColor3 ~= v2 then
                NG.TextColor3 = v2
            end
        end
    end

    local flaps = a1.flaps
    local frame = u239.flaps.frame
    local on_2 = u239.on and flaps ~= nil
    frame.Visible = on_2

    if flaps then
        v9 = 0.5 < (math.abs(flaps - (a1.flapsset or flaps)))
        local value_4 = u239.flaps.value
        v5 = ("%*°"):format((math.floor(flaps + 0.5)))
        v12 = v9 and text or white

        if value_4.Text ~= v5 then
            value_4.Text = v5
        end

        if v12 and value_4.TextColor3 ~= v12 then
            value_4.TextColor3 = v12
        end

        u239.flap.Rotation = flaps
    end

    if u239.gear then
        local gear = a1.gear
        local frame_2 = u239.gear.frame
        local on_3 = u239.on and gear ~= nil
        frame_2.Visible = on_3

        if gear ~= nil then
            local geardown = a1.geardown
            v11 = 0.02 < (math.abs(gear - (if not geardown then 0 else 1)))
            local value_5 = u239.gear.value
            v5 = if not v11 then if not geardown then "UP" else "DWN" else "-"
            v12 = v11 and text or geardown and text_3 or white

            if value_5.Text ~= v5 then
                value_5.Text = v5
            end

            if v12 and value_5.TextColor3 ~= v12 then
                value_5.TextColor3 = v12
            end
        end
    end

    if u239.spoiler then
        local spoiler = a1.spoiler
        local frame_3 = u239.spoiler.frame
        local on_4 = u239.on and spoiler ~= nil
        frame_3.Visible = on_4

        if spoiler ~= nil then
            if a1.groundspoil then
                v5 = "GND"
                v12 = text
            elseif spoiler > 0.02 then
                v5 = "EXT"
                v12 = text
            elseif not a1.spoilerarm then
                v5 = "RET"
                v12 = grey
            else
                v5 = "ARM"
                v12 = text_3
            end

            local value_6 = u239.spoiler.value

            if value_6.Text ~= v5 then
                value_6.Text = v5
            end

            if v12 and value_6.TextColor3 ~= v12 then
                value_6.TextColor3 = v12
            end
        end
    end

    if u239.air then
        local airbrake = a1.airbrake
        local frame_4 = u239.air.frame
        local on_5 = u239.on and airbrake ~= nil
        frame_4.Visible = on_5

        if airbrake ~= nil then
            v5 = airbrake > 0.02
            local value_7 = u239.air.value
            v1 = if not v5 then "IN" else "OUT"
            v2 = v5 and text or grey

            if value_7.Text ~= v1 then
                value_7.Text = v1
            end

            if v2 and value_7.TextColor3 ~= v2 then
                value_7.TextColor3 = v2
            end
        end
    end

    if u239.dump then
        local dump = a1.dump
        local frame_5 = u239.dump.frame
        local on_6 = u239.on and dump ~= nil
        frame_5.Visible = on_6

        if dump ~= nil then
            local value_8 = u239.dump.value
            v12 = if not dump then "SHUT" else "OPEN"
            v1 = dump and text or grey

            if value_8.Text ~= v12 then
                value_8.Text = v12
            end

            if v1 and value_8.TextColor3 ~= v1 then
                value_8.TextColor3 = v1
            end
        end
    end

    local v13 = math.clamp(a1.brake or 0, 0, 1)

    if a1.parked then
        local value_9 = u239.brake.value
        v12 = text

        if value_9.Text ~= "PARK" then
            value_9.Text = "PARK"
        end

        if v12 and value_9.TextColor3 ~= v12 then
            value_9.TextColor3 = v12
        end
    elseif not (v13 > 0.1) then
        local value_11 = u239.brake.value
        v12 = grey

        if value_11.Text ~= "OFF" then
            value_11.Text = "OFF"
        end

        if v12 and value_11.TextColor3 ~= v12 then
            value_11.TextColor3 = v12
        end
    else
        local value_10 = u239.brake.value
        v12 = white

        if value_10.Text ~= "ON" then
            value_10.Text = "ON"
        end

        if v12 and value_10.TextColor3 ~= v12 then
            value_10.TextColor3 = v12
        end
    end

    u239.parked.Visible = a1.parked == true

    for i, v in ipairs({u239.padl, u239.padr}) do
        v3 = v:GetAttribute("open")
        Attribute = v:GetAttribute("shut")

        if v3 and Attribute then
            fromOffset = UDim2.fromOffset
            v4 = v3 + (Attribute - v3) * v13
            v.Position = fromOffset(v4, v.Position.Y.Offset)
        end
    end

    debug.profileend()
end

local function hide() -- Line: 1421; upvalues: u239 (ref), ecam (val)
    if not u239.frame.Visible then
        return
    end

    u239.frame.Visible = false
    ecam.draw(u239.ecam, nil, 0, false)

    for i, v in ipairs({
        u239.eng,
        u239.flaps,
        u239.brake,
        u239.dump or false,
        u239.fold or false,
    }) do
        if v and v.ring then
            v.ring.Enabled = false
        end
    end
end

RunService.RenderStepped:Connect(function(a1)
    -- Line: 1434
    -- upvalues: u239 (ref), flightdeck (val), callouts (val), startprompt (val), metar (val), spawnedin (val)
    -- upvalues: hudscale (val), hide (val), u242 (ref), u241 (ref), place (val), u243 (ref), covered (val), u240 (ref)
    -- upvalues: lookatkeys (val), presskeys (val), reveal (val), draw (val), dock (val), adi (val), ecam (val)
    debug.profilebegin("cockpithud")

    local frame = u239.frame

    if frame and frame.Parent then
        local now = flightdeck.now
        callouts.draw(now, a1)
        startprompt.draw(now, a1)
        metar.draw(now)

        if now and spawnedin.now() and hudscale.shown("flight") then
            local v1 = os.clock()
            u242 = 0.15 <= v1 - u241

            if u242 then
                u241 = v1
                place(now)

                u243 = covered()
            end

            if u243 then
                debug.profileend()
                return hide()
            end

            if 1 <= v1 - u240 then
                u240 = v1
                lookatkeys()
            end

            presskeys(a1)
            reveal(now, a1)
            draw(now, a1)

            if u242 then
                dock()
            end

            adi.draw(u239.adi, now, a1)
            ecam.draw(u239.ecam, now, a1, u239.on)
            debug.profileend()

            return
        end

        debug.profileend()

        return hide()
    end

    debug.profileend()
end)

settings.changed:Connect(function(a1) -- Line: 1487; upvalues: u239 (ref), settings (val)
    if a1 == "hudcontrols" then
        local fold = u239.fold

        if not fold then
            return
        end

        local v1 = settings.get("hudcontrols") == 0

        if fold.block then
            fold.block.Visible = not v1
        end

        if fold.glyph then
            local v2 = if not v1 then 0 else 180
            fold.glyph.Rotation = v2
        end
    end
end)

u141.ChildAdded:Connect(function(a1) -- Line: 1493; upvalues: wire (val)
    if a1.Name == "ui" and a1:IsA("ScreenGui") then
        task.defer(wire, a1)
    end
end)

local ensure = nil
u141.ChildAdded:Connect(function(a1) -- Line: 1501; upvalues: u239 (ref), ensure (ref)
    if a1.Name == "PlaneCockpitUI" and u239.ui and u239.ui ~= a1 then
        task.defer(ensure)
    end
end)

function ensure() -- Line: 1509; upvalues: u239 (ref), u141 (val), wire (val)
    local ui = u239.ui and not (u239.ui.Parent ~= u141) and u239.ui
        or u141:FindFirstChild("PlaneCockpitUI")

    for i, v in ipairs(u141:GetChildren()) do
        if v.Name == "PlaneCockpitUI" and v ~= ui then
            v:Destroy()
        end
    end

    if not ui then
        local PlaneCockpitUI = (game:GetService("StarterGui")):FindFirstChild("PlaneCockpitUI")

        if PlaneCockpitUI then
            ui = PlaneCockpitUI:Clone()
            ui.Parent = u141
        end
    end

    if ui then
        wire(ui)
    end
end

ensure()

flightdeck.changed:Connect(function(a1) -- Line: 1536; upvalues: ensure (ref)
    if a1 then
        ensure()
    end
end)