-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.spawn.Responsive
-- Decompile time: 23.25 ms

local v1
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local Parent = script.Parent
local Parent_2 = Parent.Parent
local top = Parent:WaitForChild("top")
local left = top:WaitForChild("left")
local right = top:WaitForChild("right")
local mid = top:WaitForChild("mid")
local song = mid:WaitForChild("song")
local u41 = Vector2.new(1920, 1080)
local UIListLayout = left:FindFirstChildOfClass("UIListLayout")
local u47 = nil
local u48 = nil
local u49 = nil
local u50 = {}
local u51 = 0
local u52 = true

function set(a1, a2, a3) -- Line: 49
    if a1[a2] ~= a3 then
        a1[a2] = a3
    end
end

function publish(a1, a2) -- Line: 55; upvalues: Parent (val)
    if Parent:GetAttribute(a1) ~= a2 then
        Parent:SetAttribute(a1, a2)
    end
end

function need(a1) -- Line: 62; upvalues: left (val)
    local UIListLayout = a1:FindFirstChildOfClass("UIListLayout")
    local v1 = math.max(a1.ResponsiveScale.Scale, 0.001)
    local v2 = 0
    local v3 = 0
    local Offset = if not UIListLayout then
        0
    else
        if a1 ~= left then UIListLayout.Padding.Offset or 0 else 9

    for k, v in pairs(a1:GetChildren()) do
        if v:IsA("GuiObject") and v.Visible then
            v2 = v2 + v.AbsoluteSize.X / v1
            v3 = v3 + 1
        end
    end

    return (math.max(v2 + math.max(v3 - 1, 0) * Offset, 1)), v3
end

function middleend() -- Line: 79; upvalues: mid (val)
    local GameStart = mid:FindFirstChild("GameStart")
    local v1 = 0

    if GameStart and GameStart.Visible then
        for k, v in pairs(GameStart:GetChildren()) do
            if v:IsA("TextLabel") and v.Visible then
                v1 = math.max(v1, v.AbsolutePosition.X + (v.AbsoluteSize.X + v.TextBounds.X) / 2)
            end
        end
    end

    return v1
end

function safearea(a1, a2) -- Line: 94; upvalues: u47 (ref), Parent_2 (val)
    if not u47 or not u47.Parent or not u47.Parent.Parent then
        local ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Name = "safearea"
        ScreenGui.ResetOnSpawn = false
        ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
        u47 = Instance.new("Frame")
        u47.Size = UDim2.fromScale(1, 1)
        u47.BackgroundTransparency = 1
        u47.Parent = ScreenGui
        ScreenGui.Parent = Parent_2
    end

    local X = u47.AbsolutePosition.X
    local X_2 = u47.AbsoluteSize.X

    if X_2 <= 0 then
        return 0, 0
    end

    return (math.round((math.max(X - a1, 0)))),
        (math.round((math.max(a1 + a2 - X - X_2, 0))))
end

function metrics(a1) -- Line: 117; upvalues: GuiService (val), u41 (val)
    local TopbarInset = GuiService.TopbarInset

    if 14 < TopbarInset.Height then
        return TopbarInset.Height + 10, (TopbarInset.Height - 14) / 51.099999999999994, TopbarInset
    end

    local v1 = math.clamp(math.min(a1.X / u41.X, a1.Y / u41.Y), 0.3, 1.5)

    return (math.round(v1 * 73)), v1, nil
end

function minimap() -- Line: 129; upvalues: Parent_2 (val)
    local GameGui = Parent_2:FindFirstChild("GameGui")
    local MapBG = GameGui and GameGui:FindFirstChild("MapBG")

    if MapBG
        and GameGui.Enabled
        and MapBG:IsA("GuiObject")
        and MapBG.Visible
        and 0 < MapBG.AbsoluteSize.X then
        return MapBG
    end
end

function textfit(a1, a2, a3) -- Line: 138; upvalues: u50 (val), TextService (val), u48 (ref), u51 (ref)
    local v1 = a1 .. "|" .. a2 .. "|" .. a3

    if u50[v1] then
        return u50[v1]
    end

    local success, err = pcall(TextService.GetTextSize, TextService, a1, a3, u48.Font, (Vector2.new(10000, 10000)))
    local v2 = a3

    if success then
        local X = err.X

        if a2 - 1 < X then
            v2 = math.max(math.floor(a3 * (a2 - 1) / err.X), 1)
        end
    end

    u51 = u51 + 1

    if u51 > 64 then
        table.clear(u50)

        u51 = 0
    end

    u50[v1] = v2

    return v2
end

function placeregion(a1) -- Line: 163; upvalues: u48 (ref), Parent_2 (val), u49 (ref), u52 (ref), Parent (val)
    local AbsolutePosition_3, AbsoluteSize_2, Y_4, v1, v2, v3, v4, v5, v6, v7, v8

    if not u48 or not u48.Parent then
        local TransitionGui = Parent_2:FindFirstChild("TransitionGui")
        u48 = TransitionGui and TransitionGui:FindFirstChild("TextLabel")
        u49 = u48
            and {
                u48.AnchorPoint,
                u48.Position,
                u48.Size,
                u48.TextScaled,
                u48.TextWrapped,
                u48.TextSize,
                u48.LineHeight,
                u48.TextYAlignment,
            }
            or nil

        if u48 then
            (u48:GetPropertyChangedSignal("Text")):Connect(function() -- Line: 171; upvalues: u52 (upval)
                u52 = true
            end)
        end
    end

    if not u48 then
        return
    end

    local v9 = u48:FindFirstAncestorWhichIsA("LayerCollector")
    local AbsolutePosition = v9 and v9.AbsolutePosition
    local v10 = u49[1]
    local v11 = u49[2]
    local v12 = u49[3]
    local v13 = nil

    if not v9 or not a1 then
        if v9 and not a1 then
            v7 = minimap()
            Y_4 = v9.AbsoluteSize.Y
            v8 = v12.Y.Scale * Y_4 + v12.Y.Offset

            if v7 then
                AbsolutePosition_3 = v7.AbsolutePosition
                AbsoluteSize_2 = v7.AbsoluteSize
                v3 = math.ceil(AbsolutePosition_3.X)
                v4 = math.floor(AbsolutePosition_3.X + AbsoluteSize_2.X)
                v5 = AbsolutePosition_3.Y + AbsoluteSize_2.Y
                v2 = AbsolutePosition.Y + Y_4 - v5
                v1 = math.floor((math.min(v8, v2)))

                if v1 >= 5 and v3 < v4 then
                    v6 = v5 + math.min(2, v2 - v1)
                    v13 = Vector2.new(v4 - v3, v1)
                    v10 = Vector2.new(0, 0)
                    v11 = UDim2.fromOffset(v3 - AbsolutePosition.X, (math.ceil(v6 - AbsolutePosition.Y)))
                end
            end
        end
    elseif Parent:GetAttribute("customise") ~= true then
        local AbsolutePosition_2 = Parent.AbsolutePosition
        local AbsoluteSize = Parent.AbsoluteSize
        v8 = math.clamp(math.floor(AbsoluteSize.Y * 0.013) - 2, 8, 11)
        v13 = Vector2.new(math.max(math.floor(AbsoluteSize.X * 0.5), 1), v8)
        v10 = Vector2.new(1, 1)
        v11 = UDim2.fromOffset(math.round(AbsolutePosition_2.X + a1 - AbsolutePosition.X), (math.round(AbsolutePosition_2.Y + AbsoluteSize.Y - 1 - AbsolutePosition.Y)))
    elseif v9 and not a1 then
        v7 = minimap()
        Y_4 = v9.AbsoluteSize.Y
        v8 = v12.Y.Scale * Y_4 + v12.Y.Offset

        if v7 then
            AbsolutePosition_3 = v7.AbsolutePosition
            AbsoluteSize_2 = v7.AbsoluteSize
            v3 = math.ceil(AbsolutePosition_3.X)
            v4 = math.floor(AbsolutePosition_3.X + AbsoluteSize_2.X)
            v5 = AbsolutePosition_3.Y + AbsoluteSize_2.Y
            v2 = AbsolutePosition.Y + Y_4 - v5
            v1 = math.floor((math.min(v8, v2)))

            if v1 >= 5 and v3 < v4 then
                v6 = v5 + math.min(2, v2 - v1)
                v13 = Vector2.new(v4 - v3, v1)
                v10 = Vector2.new(0, 0)
                v11 = UDim2.fromOffset(v3 - AbsolutePosition.X, (math.ceil(v6 - AbsolutePosition.Y)))
            end
        end
    end

    set(u48, "AnchorPoint", v10)
    set(u48, "Position", v11)

    if not v13 then
        set(u48, "Size", v12)
        set(u48, "TextScaled", u49[4])
        set(u48, "TextWrapped", u49[5])
        set(u48, "TextSize", u49[6])
    else
        set(u48, "Size", UDim2.fromOffset(v13.X, v13.Y))
        set(u48, "TextWrapped", false)
        set(u48, "TextScaled", false)
        set(u48, "TextSize", textfit(u48.Text, v13.X, v13.Y))
    end

    set(u48, "LineHeight", u49[7])
    set(u48, "TextYAlignment", u49[8])

    if u48:GetAttribute("stack") ~= nil then
        u48:SetAttribute("stack", nil)
    end
end

local u62 = {}

function spot(a1, a2, a3, a4, a5) -- Line: 240; upvalues: u62 (val)
    if not a1 then
        return
    end

    local v1 = u62[a1]

    if not v1 then
        u62[a1] = {a1.Size, a1.Position, a1.AnchorPoint}
    end

    set(a1, "Size", a2 and a3 or v1[1])
    set(a1, "Position", a2 and a4 or v1[2])
    set(a1, "AnchorPoint", a2 and a5 or v1[3])
end

function spacing(a1, a2, a3) -- Line: 255; upvalues: u62 (val)
    if not a1 then
        return
    end

    local Padding = u62[a1] or a1.Padding
    u62[a1] = Padding

    set(a1, "Padding", a2 and a3 or u62[a1])
end

function at(a1, ...) -- Line: 262
    local _pairs = pairs
    local v1 = {...}
    local v2 = a1

    for k, v in _pairs(v1) do
        v2 = v2 and v2:FindFirstChild(v)
    end

    return v2
end

function fitcards(a1) -- Line: 272; upvalues: Parent (val)
    local _spot, _spot_2, _spot_3, _spot_4, _spot_5, _spot_6, _spot_7, opened, v1, v2, v3, v4, v5, v6, v7
    local sel = Parent:FindFirstChild("sel")

    if not sel then
        return
    end

    spacing(sel:FindFirstChildOfClass("UIListLayout"), a1, UDim.new(0.008, 0))

    for k, v in pairs(sel:GetChildren()) do
        opened = v:IsA("GuiButton") and v:FindFirstChild("opened")

        if opened then
            v6 = at(opened, "colors")
            v7 = at(v, "customise")
            v1 = at(v, "loadout")

            spot(v, v8, UDim2.fromScale(0.192, 1))

            _spot = spot
            v2 = at(opened, "slotname")
            v3 = UDim2.new(1, -62, 0, 13)

            _spot(v2, v8, v3, UDim2.fromOffset(6, 4))

            _spot_2 = spot
            v2 = at(opened, "tier")
            v3 = UDim2.new(0.5, 0, 0, 10)

            _spot_2(v2, v8, v3, UDim2.fromOffset(6, 17))

            _spot_3 = spot
            v3 = UDim2.fromOffset(48, 20)

            _spot_3(v1, v8, v3, UDim2.new(1, -4, 0, 4))

            _spot_4 = spot
            v2 = at(v1, "txt")
            v3 = UDim2.fromScale(0.86, 0.55)

            _spot_4(v2, v8, v3, UDim2.fromScale(0.07, 0.225))

            _spot_5 = spot
            v3 = UDim2.fromOffset(28, 24)
            v4 = UDim2.new(0, 5, 1, -5)

            _spot_5(v7, v8, v3, v4, Vector2.yAxis)

            _spot_6 = spot
            v2 = at(v7, "img")
            v3 = UDim2.fromScale(0.64, 0.64)
            v4 = UDim2.fromScale(0.5, 0.5)

            _spot_6(v2, v8, v3, v4, Vector2.one * 0.5)

            v1 = at(v7, "txt")

            if v1 then
                set(v1, "Visible", not v8)
            end

            if v6 then
                v1 = 0

                for k2, i in pairs(v6:GetChildren()) do
                    if i:IsA("GuiButton") and i.Visible then
                        v1 = v1 + 1
                    end
                end

                v1 = math.max(v1, 1)
                v5 = math.clamp(math.floor((v.AbsoluteSize.X - 28 - 15 - 3 * (v1 - 1)) / v1), 14, 22)
                _spot_7 = spot
                v3 = UDim2.fromOffset(v1 * v5 + (v1 - 1) * 3, v5)
                v4 = UDim2.new(1, -5, 1, -5 - math.floor((24 - v5) / 2))

                _spot_7(v6, v8, v3, v4, Vector2.one)
                spacing(v6:FindFirstChildOfClass("UIListLayout"), v8, UDim.new(0, 3))
            end
        end
    end
end

function fitside(a1) -- Line: 317; upvalues: Parent (val)
    local side = Parent:FindFirstChild("side")

    if not side then
        return
    end

    spot(at(side, "return", "TextLabel"), a1, UDim2.fromScale(0.88, 0.42), UDim2.fromScale(0.06, 0.29))
    spot(at(side, "mapcard", "spectate", "spawntext"), a1, UDim2.fromScale(0.625, 0.5), UDim2.fromScale(0.192, 0.25))
    spot(at(side, "mapcard", "specnav", "target", "caption"), a1, UDim2.fromScale(1, 0.34), UDim2.fromScale(0, 0.06))
    spot(at(side, "mapcard", "specnav", "target", "who"), a1, UDim2.fromScale(1, 0.5), UDim2.fromScale(0, 0.44))
    spot(at(side, "reward", "slottext"), a1, UDim2.fromScale(0.36, 0.42), UDim2.fromScale(0.045, 0.06))
    spot(at(side, "reward", "detail"), a1, UDim2.fromScale(0.18, 0.42), UDim2.fromScale(0.42, 0.06))
    spot(at(side, "reward", "yen"), a1, UDim2.fromScale(0.26, 0.4), UDim2.fromScale(0.045, 0.53))
    spot(at(side, "reward", "xp"), a1, UDim2.fromScale(0.26, 0.4), UDim2.fromScale(0.32, 0.53))
    spot(at(side, "reward", "watch", "spawntext"), a1, UDim2.fromScale(0.64, 0.46), UDim2.fromScale(0.28, 0.27))

    for k, v in pairs({"minimap", "mappreview"}) do
        spot(at(side, "mapcard", v, "slottext"), a1, UDim2.fromScale(0.42, 0.085), UDim2.fromScale(0.0417, 0.0165))
        spot(at(side, "mapcard", v, "detail"), a1, UDim2.fromScale(0.48, 0.085), UDim2.fromScale(0.479, 0.0165))
    end
end

function apply()
    -- Line: 338
    -- upvalues: Parent (val), mid (val), right (val), left (val), top (val), UIListLayout (val), song (val)
    local AbsoluteSize = Parent.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
        local X = Parent.AbsolutePosition.X
        local X_2 = AbsoluteSize.X
        local v1, v2, v3 = metrics(AbsoluteSize)
        local v4, v5 = safearea(X, X_2)

        publish("safel", v4)
        publish("safer", v5)

        local v6 = AbsoluteSize.Y < 500
        fitcards(v6)
        fitside(v6)

        if not Parent.Enabled then
            placeregion()
            return
        end

        local v7 = v4 + 8
        local v8 = X_2 - v5 - 8

        if v3 then
            v7 = math.max(v7, v3.Min.X - X + 10)
            v8 = math.min(v8, v3.Max.X - X - 8)
        end

        v6 = X_2 * (0.5 - (mid:GetAttribute("clear") or 0)) - 10
        v4 = middleend()
        local v9 = need(right)
        local v10, v11 = need(left)
        local v12 = math.min(v2, (v6 - v7) / v10)
        v10 = false

        if v11 > 1 then
            v10 = v12 < v2 * 0.75
        end

        v6 = Parent:FindFirstChild("sel")

        if v10 then
            v12 = math.min(v2, ((v6 and v6.AbsolutePosition.Y - Parent.AbsolutePosition.Y or AbsoluteSize.Y * 0.75) - 10 - v1 / 2) / ((v11 - 1) * 60 + 26))
        end

        v11 = math.clamp(v12, 0.3, 1.5)
        v12 = math.clamp(math.min(v2, (v8 - (math.max(v4 - X, X_2 * (0.5 + ((mid:GetAttribute("clear")) or 0))) + 10)) / v9), 0.3, 1.5)

        set(top, "Size", UDim2.new(1, 0, 0, v1))
        set(left.ResponsiveScale, "Scale", v11)
        set(right.ResponsiveScale, "Scale", v12)

        if UIListLayout then
            set(UIListLayout, "FillDirection", v10 and Enum.FillDirection.Vertical or Enum.FillDirection.Horizontal)
            set(UIListLayout, "VerticalAlignment", v10 and Enum.VerticalAlignment.Top or Enum.VerticalAlignment.Center)

            local new = UDim.new
            local v13 = if not v10 then 9 else -13

            set(UIListLayout, "Padding", new(0, v13))
        end

        set(left, "Position", UDim2.new(0, v7, 0.5, 0))
        set(right, "Position", UDim2.new(0, v8, 0.5, 0))

        local _set_4 = set
        local v14 = false
        local X_5 = song.AbsolutePosition.X

        if v4 + 4 < X_5 then
            v14 = song.AbsolutePosition.X + song.AbsoluteSize.X + 10
                < X + v8 - v9 * v12
        end

        _set_4(song, "Visible", v14)
        placeregion(X_2 - v5 - 8)
        publish("barh", v1)
    end
end

;(Parent:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 407; upvalues: u52 (ref)
    u52 = true
end)

;(Parent:GetPropertyChangedSignal("Enabled")):Connect(function() -- Line: 411; upvalues: u52 (ref)
    u52 = true
end)

;(GuiService:GetPropertyChangedSignal("TopbarInset")):Connect(function() -- Line: 415; upvalues: u52 (ref)
    u52 = true
end)

local u93 = 0
RunService.Heartbeat:Connect(function(a1) -- Line: 422; upvalues: u93 (ref), u52 (ref)
    u93 = u93 + a1

    if u52 or u93 >= 0.2 then
        u52 = false
        u93 = 0

        apply()
    end
end)