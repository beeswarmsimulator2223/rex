-- Script path: game:GetService("ReplicatedStorage").PlaneCockpit.adi
-- Decompile time: 24.58 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local uitheme = require((ReplicatedStorage:WaitForChild("PlaneCockpit")):WaitForChild("uitheme"))
local units = require(ReplicatedStorage:WaitForChild("units"))
local v1 = {}
local u26 = Color3.fromRGB(240, 240, 240)
local text = uitheme.quests.text
local text_2 = uitheme.danger.text

local function parts(a1) -- Line: 23
    local u1 = {}

    local function add(a1) -- Line: 26; upvalues: u1 (val)
        if a1:IsA("TextLabel") then
            table.insert(
                u1,
                {a1, "TextTransparency", a1.TextTransparency}
            )
            return
        end

        if a1:IsA("ImageLabel") then
            table.insert(
                u1,
                {a1, "ImageTransparency", a1.ImageTransparency}
            )
            return
        end

        if a1:IsA("UIStroke") then
            table.insert(
                u1,
                {a1, "Transparency", a1.Transparency}
            )
            return
        end

        if a1:IsA("GuiObject") and a1.BackgroundTransparency < 1 then
            table.insert(
                u1,
                {a1, "BackgroundTransparency", a1.BackgroundTransparency}
            )
        end
    end

    add(a1)

    for i, v in ipairs(a1:GetDescendants()) do
        add(v)
    end

    return u1
end

local function paint(a1, a2) -- Line: 47
    local v1 = {}

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("UIStroke") then
            table.insert(
                v1,
                {v, "Color"}
            )
        elseif v:IsA("GuiObject") and v.BackgroundTransparency < 1 then
            table.insert(
                v1,
                {v, "BackgroundColor3"}
            )
        end
    end

    return {list = v1, colour = a2}
end

local function recolour(a1, a2) -- Line: 61
    if a1.colour == a2 then
        return
    end

    a1.colour = a2

    for i, v in ipairs(a1.list) do
        v[1][v[2]] = a2
    end
end

local u38 = Color3.fromRGB(70, 235, 100)

local function protmarks(a1) -- Line: 80; upvalues: u38 (val), text (val)
    local Frame, Frame_2, TextLabel, v1

    if not a1 then
        return nil
    end

    local v2 = {}

    for i, v in ipairs({1, -1}) do
        v1 = 1.1693705988362009 * v
        Frame = Instance.new("Frame")
        Frame.Name = "prot"
        Frame.BackgroundTransparency = 1
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.Size = UDim2.fromOffset(12, 12)
        Frame.Position = UDim2.fromOffset(math.sin(v1) * 97, math.cos(v1) * -97)
        Frame.Rotation = 67 * v
        Frame.ZIndex = 3
        v1 = {}

        for i2, i3 in ipairs({3, 7}) do
            Frame_2 = Instance.new("Frame")
            Frame_2.BorderSizePixel = 0
            Frame_2.BackgroundColor3 = u38
            Frame_2.Position = UDim2.fromOffset(1, i3)
            Frame_2.Size = UDim2.fromOffset(10, 2)
            Frame_2.ZIndex = 3
            Frame_2.Parent = Frame
            v1[i2] = Frame_2
        end

        TextLabel = Instance.new("TextLabel")
        TextLabel.BackgroundTransparency = 1
        TextLabel.Size = UDim2.fromScale(1, 1)
        TextLabel.Text = "X"
        TextLabel.TextSize = 13
        TextLabel.Font = Enum.Font.GothamBold
        TextLabel.TextColor3 = text
        TextLabel.ZIndex = 3
        TextLabel.Rotation = -67 * v
        TextLabel.Parent = Frame
        Frame.Parent = v3

        table.insert(
            v2,
            {eq = v1, x = TextLabel}
        )
    end

    return v2
end

local function protection(a1, a2) -- Line: 130
    local v1

    if not a1.prot then
        return
    end

    local v2 = a2.bankprot ~= nil
    local v3 = a2.bankprot == true

    for i, v in ipairs(a1.prot) do
        for i2, i3 in ipairs(v.eq) do
            i3.Visible = v2 and v3
        end

        v1 = v2 and not v3
        v.x.Visible = v1
    end
end

local u45 = Color3.fromRGB(240, 120, 240)

local function ilsdot(a1, a2, a3) -- Line: 156; upvalues: u26 (val)
    local Frame = Instance.new("Frame")
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.BackgroundColor3 = u26
    Frame.BorderSizePixel = 0
    Frame.Size = UDim2.fromOffset(a2, a3)
    Frame.ZIndex = 8
    Frame.Parent = a1

    if a2 == a3 then
        local UICorner = Instance.new("UICorner")
        UICorner.CornerRadius = UDim.new(0.5, 0)
        UICorner.Parent = Frame
    end

    return Frame
end

local function ilsscale(a1, a2) -- Line: 176; upvalues: ilsdot (val), u45 (val)
    local v1
    local Frame = Instance.new("Frame")
    Frame.Name = if not a2 then "locscale" else "gsscale"
    Frame.BackgroundTransparency = 1
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    local v2 = a2 and UDim2.new(0.5, 88, 0.5, 0) or UDim2.new(0.5, 0, 0.5, 74)
    Frame.Position = v2
    Frame.Size = UDim2.fromOffset(0, 0)
    Frame.Visible = false
    Frame.ZIndex = 8
    Frame.Parent = a1
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "back"
    Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_2.BackgroundColor3 = Color3.new(0, 0, 0)
    Frame_2.BackgroundTransparency = 0.45
    Frame_2.BorderSizePixel = 0
    local v3 = a2 and UDim2.fromOffset(18, 110) or UDim2.fromOffset(110, 18)
    Frame_2.Size = v3
    Frame_2.ZIndex = 7
    Frame_2.Parent = Frame
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 4)
    UICorner.Parent = Frame_2
    local _ipairs = ipairs
    local v4 = a2

    for i, v in _ipairs({-2, -1, 1, 2}) do
        v3 = ilsdot(Frame, 5, 5)
        v1 = v4 and UDim2.fromOffset(0, v * 22) or UDim2.fromOffset(v * 22, 0)
        v3.Position = v1
    end

    ilsdot(Frame, if not v4 then 2 else 12, if not v4 then 12 else 2)

    v2 = Instance.new("Frame")
    v2.Name = "diamond"
    v2.AnchorPoint = Vector2.new(0.5, 0.5)
    v2.BackgroundColor3 = u45
    v2.BorderSizePixel = 0
    v2.Rotation = 45
    v2.Size = UDim2.fromOffset(9, 9)
    v2.ZIndex = 9
    v2.Parent = Frame

    return {holder = Frame, diamond = v2}
end

local function ilsneedle(a1, a2, a3, a4) -- Line: 229; upvalues: text (val), u45 (val)
    local v1 = a2 ~= nil
    a1.diamond.Visible = v1

    if not v1 then
        return
    end

    v1 = math.clamp(a2, -2, 2) * 22
    local diamond = a1.diamond
    local v2 = a4 and UDim2.fromOffset(0, v1) or UDim2.fromOffset(v1, 0)
    diamond.Position = v2
    v1 = a3 and text or u45

    if a1.diamond.BackgroundColor3 ~= v1 then
        a1.diamond.BackgroundColor3 = v1
    end
end

local function ils(a1, a2) -- Line: 247; upvalues: text (val), u45 (val), ilsneedle (val)
    local ils = a2.ils
    local v1 = ils ~= nil

    if a1.loc.holder.Visible ~= v1 then
        a1.loc.holder.Visible = v1
        a1.gs.holder.Visible = v1
    end

    if not v1 then
        return
    end

    local loc = a1.loc
    local loc_2 = ils.loc
    local locPegged = ils.locPegged
    v1 = loc_2 ~= nil
    loc.diamond.Visible = v1

    if v1 then
        v1 = math.clamp(loc_2, -2, 2) * 22
        loc.diamond.Position = UDim2.fromOffset(v1, 0)
        v1 = locPegged and text or u45

        if loc.diamond.BackgroundColor3 ~= v1 then
            loc.diamond.BackgroundColor3 = v1
        end
    end

    ilsneedle(a1.gs, ils.gs, ils.gsPegged, true)
end

function v1.wire(a1) -- Line: 262; upvalues: paint (val), text (val), protmarks (val), ilsscale (val), parts (val)
    local v1, v2, v3

    if not a1 then
        return nil
    end

    local screen = a1:WaitForChild("screen")
    local roll = screen:WaitForChild("roll")
    local pitch = roll:WaitForChild("pitch")
    local pointer = screen:WaitForChild("pointer")
    local v4 = {
        slip = 0,
        frame = a1,
        roll = roll,
        pitch = pitch,
        pointer = pointer,
        tri = pointer:WaitForChild("tri"),
        brick = pointer:WaitForChild("brick"),
        fpv = screen:WaitForChild("fpv"),
        pli = screen:WaitForChild("pli"),
        ra = screen:WaitForChild("ra"),
        px = a1:GetAttribute("pxdeg") or 4,
        from = a1:GetAttribute("fadefrom") or 82,
        to = a1:GetAttribute("fadeto") or 92,
        alert = a1:GetAttribute("bankalert") or 35,
    }
    v4.marks = {}
    v4.brickat = v4.brick.Position
    v4.plipaint = paint(v4.pli, text)
    v4.prot = protmarks(screen:FindFirstChild("scale"))

    for i, v in ipairs({"locscale", "gsscale"}) do
        v3 = screen:FindFirstChild(v)

        if v3 then
            v3:Destroy()
        end
    end

    v4.loc = ilsscale(screen, false)
    v4.gs = ilsscale(screen, true)

    for i2, i3 in ipairs({"ladder", "chevrons"}) do
        v2 = pitch:FindFirstChild(i3)

        if v2 then
            for i4, j in ipairs(v2:GetChildren()) do
                v1 = j:GetAttribute("deg")

                if v1 then
                    table.insert(
                        v4.marks,
                        {fade = -1, deg = v1, frame = j, parts = parts(j)}
                    )
                end
            end
        end
    end

    return v4
end

local function ease(a1) -- Line: 318
    return a1 * a1 * (3 - 2 * a1)
end

local function marks(a1, a2) -- Line: 322
    local v1, v2, v3
    local px = a1.px
    local from = a1.from
    local to = a1.to

    for i, v in ipairs(a1.marks) do
        v1 = math.abs(v.deg - a2) * px

        if v1 <= from then
            v2 = 0
        elseif not (to <= v1) then
            v3 = (v1 - from) / (to - from)
            v2 = v3 * v3 * (3 - 2 * v3)
        else
            v2 = 1
        end

        v2 = math.floor(v2 * 40 + 0.5) / 40

        if v2 ~= v.fade then
            v.fade = v2
            v.frame.Visible = v2 < 1

            if v2 < 1 then
                for i2, i3 in ipairs(v.parts) do
                    i3[1][i3[2]] = i3[3] + (1 - i3[3]) * v2
                end
            end
        end
    end
end

local function pointer(a1, a2, a3, a4) -- Line: 344; upvalues: text (val), u26 (val)
    local v1 = 1 - math.exp(-a4 / 0.25)
    local brickat = a1.brickat
    a1.slip = a1.slip + ((a2.slip or 0) - a1.slip) * v1
    v1 = math.clamp(a1.slip * 2.5, -14, 14)
    a1.brick.Position = UDim2.new(brickat.X.Scale, brickat.X.Offset + v1, brickat.Y.Scale, brickat.Y.Offset)
    local v2 = a1.alert < (math.abs(a3)) and text or u26

    if a1.tri.ImageColor3 ~= v2 then
        a1.tri.ImageColor3 = v2
        a1.brick.BackgroundColor3 = v2
    end
end

local function path(a1, a2, a3) -- Line: 362
    local fpv = a2.fpv

    if not fpv then
        a1.path = nil
        a1.fpv.Visible = false

        return
    end

    local v1 = a1.path and a1.path:Lerp(fpv, 1 - (math.exp(-a3 / 0.08))) or fpv
    a1.path = v1
    local v2 = math.clamp(a1.path.X * a1.px, -92, 92)
    v1 = math.clamp(-a1.path.Y * a1.px, -92, 92)
    a1.fpv.Position = UDim2.new(0.5, v2, 0.5, v1)
    a1.fpv.Visible = true
end

local function limit(a1, a2) -- Line: 381; upvalues: text_2 (val), text (val)
    local aoa = a2.aoa
    local stallaoa = a2.stallaoa
    local v1 = false

    if aoa ~= nil then
        v1 = false

        if stallaoa ~= nil then
            v1 = false

            if stallaoa > 0 then
                v1 = true

                if not (0.5 < (a2.flaps or 0)) then
                    v1 = stallaoa * 0.6 < aoa
                end
            end
        end
    end

    a1.pli.Visible = v1

    if not v1 then
        return
    end

    v1 = math.clamp(-(stallaoa - aoa) * a1.px, -92, 92)
    a1.pli.Position = UDim2.new(0.5, 0, 0.5, v1)
    local plipaint = a1.plipaint
    local v2 = not (a2.stall ~= 2) and text_2 or text

    if plipaint.colour == v2 then
        return
    end

    plipaint.colour = v2

    for i, v in ipairs(plipaint.list) do
        v[1][v[2]] = v2
    end
end

local function radio(a1, a2) -- Line: 396; upvalues: units (val), text (val), u26 (val)
    local radalt = a2.radalt
    local ra = a1.ra

    if radalt and not (radalt >= 2500) then
        local v1
        local v2 = math.max(radalt, 0)
        local v3 = units.convert("alt", v2 / 3.28084)
        v1 = ("<font size=\"12\" color=\"#C8C8C8\">RA</font> %*"):format(v1 * math.floor(v3 / (if not (units.sym("alt") == "m") then if not (v3 < 100) then 10 else 2 else if not (v3 < 30) then 5 else 1) + 0.5))
        local v4 = v2 < 200 and (a2.vs or 0) < -400 and text or u26

        if ra.Text ~= v1 then
            ra.Text = v1
        end

        if ra.TextColor3 ~= v4 then
            ra.TextColor3 = v4
        end

        ra.Visible = true

        return
    end

    ra.Visible = false
end

function v1.draw(a1, a2, a3)
    -- Line: 427
    -- upvalues: marks (val), pointer (val), path (val), limit (val), radio (val), protection (val), ils (val)
    debug.profilebegin("adi.draw")

    if a1 and a2 then
        if a1.now ~= a2 then
            a1.now = a2
            a1.slip = 0
            a1.path = nil
        end

        local v1 = a2.pitch or 0
        local v2 = a2.bank or 0
        a1.roll.Rotation = -v2
        a1.pointer.Rotation = -v2
        a1.pitch.Position = UDim2.fromOffset(0, v1 * a1.px)

        marks(a1, v1)
        pointer(a1, a2, v2, a3)
        path(a1, a2, a3)
        limit(a1, a2)
        radio(a1, a2)
        protection(a1, a2)
        ils(a1, a2)
        debug.profileend()

        return
    end

    debug.profileend()
end

return v1