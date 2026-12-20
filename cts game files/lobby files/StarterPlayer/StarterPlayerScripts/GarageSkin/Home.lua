-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageSkin.Home
-- Decompile time: 165.37 ms

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local u46 = ColorSequence.new(Color3.fromRGB(98, 130, 170), Color3.fromRGB(255, 255, 255))
local Theme = require(script.Parent.Theme)
local Skin = require(script.Parent.Skin)
local Topbar = require(script.Parent.Topbar)
local v1 = {}
local u68 = UDim2.new(0.995, 0, 1, 0)
local u74 = UDim2.new(0.995, 0, 0.425, 0)
local u80 = UDim2.new(0.995, 0, 10.65, 0)
local bottomRest = Theme.bottomRest
local u84 = Theme.shadowBlur.Offset + 4

local function themeColor() -- Line: 42; upvalues: ReplicatedStorage (val), Theme (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME.Value or Theme.accent
end

local function themeAlt() -- Line: 47; upvalues: ReplicatedStorage (val), Theme (val)
    local THEME_ALT = ReplicatedStorage:FindFirstChild("THEME_ALT")
    return THEME_ALT and THEME_ALT:IsA("Color3Value") and THEME_ALT.Value or Theme.second
end

local function testReady() -- Line: 52; upvalues: Players (val)
    local Vehicles = workspace:FindFirstChild("Vehicles")
    local showing = _G.showing
        or Vehicles and Vehicles:FindFirstChild("Chassis" .. Players.LocalPlayer.Name)
            or _G.GARAGE_TUTORIAL_ACTIVE
                or workspace:GetAttribute("randomizing")
                    or not _G.cantest or not workspace:GetAttribute("canswitchvehicles")

    return not showing
end

local function readiness(a1)
    -- Line: 64
    -- upvalues: testReady (val), ReplicatedStorage (val), RunService (val), Theme (val), Skin (val)
    local u4 = if not testReady() then 0 else 1
    local u6 = u4
    local u7 = 0
    local u8 = {}

    local function refresh() -- Line: 69; upvalues: u8 (val), a1 (val)
        for i, j in u8 do
            a1:refresh(j, "BackgroundColor3")
            a1:refresh(j, "BackgroundTransparency")
        end
    end

    local THEME_ALT = ReplicatedStorage:FindFirstChild("THEME_ALT")

    if THEME_ALT and THEME_ALT:IsA("Color3Value") then
        a1:connect(THEME_ALT.Changed, refresh)
    end

    a1:connect(
        RunService.Heartbeat,
        function(a1) -- Line: 79; upvalues: u7 (ref), u6 (ref), testReady (upval), u4 (ref), refresh (val)
            u7 = u7 + a1

            if u7 >= 0.1 then
                u7 = 0
                u6 = if not testReady() then 0 else 1
            end

            if u4 ~= u6 then
                local v1 = a1 / 0.25
                u4 = u4 < u6 and math.min(u6, u4 + v1)
                    or math.max(u6, u4 - v1)

                refresh()
            end
        end
    )

    return function(a1_2)
        -- Line: 91
        -- upvalues: u8 (val), a1 (val), Theme (upval), ReplicatedStorage (upval), u4 (ref), Skin (upval)
        table.insert(u8, a1_2)

        a1:map(
            a1_2,
            "BackgroundColor3",
            function() -- Line: 93; upvalues: Theme (upval), ReplicatedStorage (upval), u4 (upval)
                local raised = Theme.raised
                local THEME_ALT = ReplicatedStorage:FindFirstChild("THEME_ALT")
                local Value = THEME_ALT and THEME_ALT:IsA("Color3Value") and THEME_ALT.Value
                    or Theme.second

                return raised:Lerp(Value, u4)
            end
        )

        a1:map(
            a1_2,
            "BackgroundTransparency",
            function() -- Line: 96; upvalues: Skin (upval), u4 (upval)
                return (Skin.faded(0)) * (1 - u4)
            end
        )
    end
end

local function brightness(a1) -- Line: 102
    return (a1.R + a1.G + a1.B) / 3
end

local function labelsIn(a1) -- Line: 106
    local v1 = {}

    for i, j in a1:GetChildren() do
        if j:IsA("TextLabel") then
            table.insert(v1, j)
        end
    end

    return v1
end

local function round(a1) -- Line: 116
    return (math.floor(a1 + 0.5))
end

local function deferred(a1) -- Line: 120
    local u1 = false
    return function() -- Line: 122; upvalues: u1 (ref), a1 (val)
        if u1 then
            return
        end

        u1 = true
        task.defer(function() -- Line: 127; upvalues: u1 (upval), a1 (upval)
            u1 = false
            a1()
        end)
    end
end

local function largestFit(a1, a2, a3) -- Line: 134
    local v1

    if a2 <= a3(a2) then
        return a2
    end

    local v2, v3 = a2, a3

    for i = 1, 10 do
        v1 = (a1 + v2) / 2

        if not (v1 <= v3(v1)) then
            v2 = v1
        else
            a1 = v1
        end
    end

    return a1
end

local function probe(a1, a2) -- Line: 149; upvalues: CollectionService (val)
    local probe = a1.probe

    if probe and probe.Parent then
        return probe
    end

    local v1 = a1:make(
        "ScreenGui",
        {
            Name = "SkinProbe",
            IgnoreGuiInset = true,
            ResetOnSpawn = false,
            ScreenInsets = Enum.ScreenInsets.None,
            Parent = a2,
        }
    )
    CollectionService:AddTag(v1, "main_ui")

    a1.probe = v1

    return v1
end

local function topInset(a1, a2, a3) -- Line: 166; upvalues: probe (val)
    if a3 and a3.IgnoreGuiInset then
        return (math.max(0, (math.floor(a3.AbsolutePosition.Y - (probe(a1, a2)).AbsolutePosition.Y + 0.5))))
    end

    return 0
end

local function barHeight(a1, a2, a3) -- Line: 173
    if a3.Y.Scale == 0 and not (a3.Y.Offset <= 0) then
        local ViewServerButton = a2:FindFirstChild("ViewServerButton")
        local v1 = ViewServerButton and a1:legacyOf(ViewServerButton, "Size")

        if v1 and v1.Y.Scale == 0 and 0 < v1.Y.Offset then
            return v1.Y.Offset
        end

        return (math.floor(a3.Y.Offset / 0.85 + 0.5))
    end

    return nil
end

local function topBar(a1, a2) -- Line: 185; upvalues: probe (val), Topbar (val)
    local u6 = a1:find(a2, "TopBar.FrameBar")

    if not u6 then
        return nil
    end

    local TopBar = a2:FindFirstChild("TopBar")
    a1:offset(
        u6,
        "Position",
        function() -- Line: 191; upvalues: a1 (val), a2 (val), TopBar (val), probe (upval)
            return UDim2.fromOffset(0, -(if not TopBar then 0 else if TopBar.IgnoreGuiInset then math.max(0, (math.floor(TopBar.AbsolutePosition.Y - (probe(a1, a2)).AbsolutePosition.Y + 0.5))) else 0))
        end
    )

    if TopBar then
        a1:set(TopBar, "ClipToDeviceSafeArea", false)
    end

    local CurrentCamera = workspace.CurrentCamera

    local function refit() -- Line: 198; upvalues: a1 (val), u6 (val)
        a1:refresh(u6, "Position")
    end

    if CurrentCamera then
        a1:connect(
            CurrentCamera:GetPropertyChangedSignal("ViewportSize"),
            function() -- Line: 202; upvalues: refit (val)
                task.defer(refit)
            end
        )
    end

    task.delay(0.1, refit)

    return Topbar.apply(a1, a2)
end

local function header(a1, a2, a3) -- Line: 210; upvalues: Theme (val)
    if not a2 then
        return
    end

    a1:text(a2, Enum.FontWeight.Bold, Theme.accent)

    if a3 then
        a1:set(a2, "Text", a3)
    end
end

local function serverRow(a1, a2, a3) -- Line: 220; upvalues: ReplicatedStorage (val), Theme (val), Skin (val)
    a1:flat(a3)

    local v1 = nil

    for i, j in a3:GetChildren() do
        if j:IsA("GuiObject") and j.Name ~= "SkinFill" then
            v1 = v1 and math.min(v1, j.ZIndex) or j.ZIndex
        end
    end

    local SkinFill = a3:FindFirstChild("SkinFill")

    if not SkinFill then
        return
    end

    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    local Value = THEME and THEME.Value or Theme.accent
    SkinFill.BackgroundColor3 = Value
    SkinFill.BackgroundTransparency = 0.7
    local v2 = v1 or a3.ZIndex + 1
    SkinFill.ZIndex = v2 - 1

    a1:onRevert(function() -- Line: 235; upvalues: SkinFill (val)
        SkinFill.Visible = false
    end)

    v1 = a3:FindFirstChildOfClass("UIGradient")

    if not v1 then
        a1:make(
            "UIGradient",
            {Name = "SkinHide", Transparency = NumberSequence.new(1), Parent = a3}
        )
    else
        a1:set(v1, "Enabled", true)
        a1:set(v1, "Transparency", (NumberSequence.new(1)))
    end

    local u89 = a3:FindFirstChild("Tier")
    a1:text(u89, Enum.FontWeight.Medium, Theme.text2)
    a1:text(a3:FindFirstChild("Count"), Enum.FontWeight.Bold, Theme.text)

    local function mark()
        -- Line: 248
        -- upvalues: SkinFill (val), a3 (val), ReplicatedStorage (upval), Theme (upval), u89 (val), a1 (val)
        if not SkinFill.Parent then
            return
        end

        SkinFill.Visible = a3.BackgroundTransparency < 0.99
        local THEME = ReplicatedStorage:FindFirstChild("THEME")
        local Value = THEME and THEME.Value or Theme.accent
        SkinFill.BackgroundColor3 = Value

        if u89 then
            local v1
            a1:set(u89, "TextColor3", v1 and Theme.text or Theme.text2)
        end
    end

    if SkinFill.Parent then
        SkinFill.Visible = a3.BackgroundTransparency < 0.99
        local THEME_2 = ReplicatedStorage:FindFirstChild("THEME")
        local Value_2 = THEME_2 and THEME_2.Value or Theme.accent
        SkinFill.BackgroundColor3 = Value_2

        if u89 then
            a1:set(u89, "TextColor3", v2 and Theme.text or Theme.text2)
        end
    end

    a1:connect(a3:GetPropertyChangedSignal("BackgroundTransparency"), mark)

    local THEME_3 = ReplicatedStorage:FindFirstChild("THEME")

    if THEME_3 and THEME_3:IsA("Color3Value") then
        a1:connect(THEME_3.Changed, mark)
    end

    local function place() -- Line: 265; upvalues: SkinFill (val), a2 (val), Skin (upval), a3 (val)
        if SkinFill.Parent and a2.Parent then
            local v1 = Skin.scaleOf(a3)
            local v2 = (a3.AbsolutePosition.X - a2.AbsolutePosition.X) / v1
            local v3 = (a2.AbsolutePosition.X + a2.AbsoluteSize.X
                - a3.AbsolutePosition.X
                - a3.AbsoluteSize.X)
                / v1
            SkinFill.Position = UDim2.new(0, 5 - math.floor(v2 + 0.5), 0, 0)
            SkinFill.Size = UDim2.new(1, (math.floor(v2 + 0.5)) + math.floor(v3 + 0.5) - 10, 1, 0)
        end
    end

    task.defer(place)

    a1:connect(
        a2:GetPropertyChangedSignal("AbsoluteSize"),
        function() -- Line: 276; upvalues: place (val)
            task.defer(place)
        end
    )

    a1:connect(
        a3:GetPropertyChangedSignal("AbsoluteSize"),
        function() -- Line: 279; upvalues: place (val)
            task.defer(place)
        end
    )
end

local function stateFade(a1, a2) -- Line: 284; upvalues: Skin (val), Theme (val)
    local UIGradient = a2:FindFirstChildOfClass("UIGradient")

    if not UIGradient then
        UIGradient = a1:make(
            "UIGradient",
            {Name = "SkinFade", Parent = a2}
        )
    else
        a1:set(UIGradient, "Enabled", true)

        local v1 = ColorSequence.new((Color3.new(1, 1, 1)))
        a1:set(UIGradient, "Color", v1)
        a1:set(UIGradient, "Rotation", 0)

        local zero = Vector2.zero
        a1:set(UIGradient, "Offset", zero)
    end

    a1:map(
        UIGradient,
        "Transparency",
        function() -- Line: 294; upvalues: Skin (upval), a2 (val)
            return NumberSequence.new(Skin.neutral(a2.BackgroundColor3) and 1 - Skin.opacity() or 0)
        end
    )

    a1:track(UIGradient, "Transparency")

    a1:connect(
        a2:GetPropertyChangedSignal("BackgroundColor3"),
        function() -- Line: 299; upvalues: a1 (val), UIGradient (ref)
            a1:refresh(UIGradient, "Transparency")
        end
    )

    if a2:IsA("TextButton") then
        a1:set(a2, "TextTransparency", 1)

        local u89 = a1:make(
            "TextLabel",
            {
                Name = "SkinText",
                BackgroundTransparency = 1,
                TextScaled = true,
                Size = UDim2.fromScale(1, 1),
                Text = a2.Text,
                FontFace = Theme.bold,
                TextColor3 = Theme.text,
                ZIndex = a2.ZIndex + 1,
                Parent = a2,
            }
        )
        a1:fit(u89, 0.62)

        a1:connect(
            a2:GetPropertyChangedSignal("Text"),
            function() -- Line: 316; upvalues: u89 (val), a2 (val)
                u89.Text = a2.Text
            end
        )
    end
end

local function railItems(a1, a2) -- Line: 322
    local v1
    local v2 = a1:find(a2, "Garage.Frame")
    local v3 = {}
    local Center = v2 and v2:FindFirstChild("Center")

    if not Center then
        v1 = a1
    else
        local v4
        v1 = a1

        for i, j in Center:GetChildren() do
            if j:IsA("GuiObject") and j.Name:match("^Slot%d$") then
                table.insert(
                    v3,
                    {slot = true, inst = j, owner = j}
                )

                for k, n in {"test", "Randomize"} do
                    v4 = j:FindFirstChild(n)

                    if v4 and v4:IsA("GuiObject") then
                        table.insert(
                            v3,
                            {inst = v4, owner = j}
                        )
                    end
                end
            end
        end
    end

    local v5 = v2 and v1:find(v2, "Slider.ImageLabel")

    if v5 then
        table.insert(
            v3,
            {inst = v5, owner = v5}
        )
    end

    local Left = v2 and v2:FindFirstChild("Left")

    if Left and Left:IsA("GuiObject") then
        table.insert(
            v3,
            {inst = Left, owner = Left}
        )
    end

    return v2, v3
end

local function slotsResting(a1) -- Line: 350
    for i, j in a1 do
        if j.slot
            and j.inst.Visible
            and 0.001 < (math.abs(j.inst.Size.Y.Scale - 3)) then
            return false
        end
    end

    return true
end

local function railFloor(a1, a2, a3, a4, a5) -- Line: 359; upvalues: Skin (val), bottomRest (val), Theme (val)
    local Parent = a2 and a2.Parent

    if Parent and Parent:IsA("GuiBase2d") then
        local X, inst, v1
        local v2 = Skin.restShift(a2, bottomRest, -Theme.margin)
        local v3 = nil
        local v4 = nil
        local v5 = nil
        local v6, v7 = a5, a4

        for i, j in a3, v4, v5 do
            inst = j.inst

            if inst.Parent
                and j.owner.Visible
                and 0 < inst.AbsoluteSize.X
                and 0 < inst.AbsoluteSize.Y then
                X = inst.AbsolutePosition.X

                if X < v6 and v7 < X + inst.AbsoluteSize.X then
                    v1 = inst.AbsolutePosition.Y + v2
                    v3 = v3 and math.min(v3, v1) or v1
                end
            end
        end

        return v3
    end

    return nil
end

local function watchRow(a1, a2, a3, a4) -- Line: 379
    if a1.rowMoved then
        a1:connect(a1.rowMoved, a4)
    end

    if a2 then
        a1:connect(a2:GetPropertyChangedSignal("AbsoluteSize"), a4)
    end

    local v1 = nil
    local v2 = nil
    local v3, v4 = a4, a1

    for i, j in a3, v1, v2 do
        v4:connect(j.inst:GetPropertyChangedSignal("AbsoluteSize"), v3)

        if j.slot then
            v4:connect(j.inst:GetPropertyChangedSignal("Size"), v3)
        end

        if j.inst ~= j.owner then
            v4:connect(j.inst:GetPropertyChangedSignal("Position"), v3)
        else
            v4:connect(j.inst:GetPropertyChangedSignal("Visible"), v3)
        end
    end
end

local function rightRail(a1, a2, a3)
    -- Line: 399
    -- upvalues: railItems (val), UserInputService (val), probe (val), barHeight (val), Theme (val), slotsResting (val)
    -- upvalues: Skin (val), railFloor (val), largestFit (val), u68 (val), u74 (val), u80 (val), u84 (val)
    -- upvalues: watchRow (val), serverRow (val), stateFade (val)
    local TopBar = a2:FindFirstChild("TopBar")
    local u11 = a1:find(a2, "TopBar.FrameBar")
    local ServersInfo = u11

    if ServersInfo then
        ServersInfo = u11:FindFirstChild("ServersInfo")
    end

    local FrameBarBG = u11

    if FrameBarBG then
        FrameBarBG = u11:FindFirstChild("FrameBarBG")
    end

    local DailyQuest = u11

    if DailyQuest then
        DailyQuest = u11:FindFirstChild("DailyQuest")
    end

    local u39 = a1:find(a2, "Garage.PenSim")
    local Garage = a2:FindFirstChild("Garage")

    if TopBar and ServersInfo and FrameBarBG and DailyQuest and u39 and Garage then
        local v1, v2
        local u53 = {}
        local u54 = {ServersInfo, u39, DailyQuest}
        local u58 = {}

        for i, j in u54 do
            if not j:FindFirstChildOfClass("UIScale") then
                u58[j] = (a1:make(
                    "UIScale",
                    {Name = "SkinScale", Scale = 1, Parent = j}
                ))
            end
        end

        local u74_2, u75 = railItems(a1, a2)
        local u76 = {}

        local function scaleOf(a1) -- Line: 418
            local UIScale = a1:FindFirstChildOfClass("UIScale")
            return (math.max(UIScale and UIScale.Scale or 1, 0.01))
        end

        local function baseScale() -- Line: 422; upvalues: UserInputService (upval)
            local CurrentCamera = workspace.CurrentCamera
            local v1 = CurrentCamera and CurrentCamera.ViewportSize.Y <= 600

            if UserInputService.TouchEnabled and v1 then
                return 1.2
            end

            return 1
        end

        local function restTop(a1_2, a2, a3, a4, a5) -- Line: 427; upvalues: a1 (val)
            local v1 = a1:legacyOf(a1_2, "AnchorPoint")
            return a2 + a4.Y.Scale * a3 + a4.Y.Offset - v1.Y * a5
        end

        local function layoutRail()
            -- Line: 431
            -- upvalues: ServersInfo (val), FrameBarBG (val), DailyQuest (val), u39 (val), a1 (val), a2 (val)
            -- upvalues: TopBar (val), probe (upval), u11 (val), a3 (val), barHeight (upval), Theme (upval), u54 (val)
            -- upvalues: u76 (val), slotsResting (upval), u75 (val), UserInputService (upval), Skin (upval)
            -- upvalues: railFloor (upval), u74_2 (val), largestFit (upval), u58 (val), u68 (upval), u53 (val)
            -- upvalues: Garage (val), u74 (upval), u80 (upval)
            if ServersInfo.Parent
                and FrameBarBG.Parent
                and DailyQuest.Parent
                and u39.Parent then
                local AbsoluteSize_8, UIScale, v1, v2, v3, v4
                local v5 = a1
                local v6 = if not TopBar then
                    0
                else
                    if TopBar.IgnoreGuiInset then
                        math.max(0, (math.floor(TopBar.AbsolutePosition.Y - (probe(v5, a2)).AbsolutePosition.Y + 0.5)))
                    else
                        0
                v5 = a1:legacyOf(u11, "Position")
                local v7 = TopBar.AbsolutePosition.Y
                    + v5.Y.Scale * TopBar.AbsoluteSize.Y
                    + v5.Y.Offset
                    - v6
                local Y_3 = u11.AbsoluteSize.Y

                if not a3 then
                    v6 = a1:legacyOf(FrameBarBG, "Position")
                    local Y_4 = barHeight(a1, u11, a1:legacyOf(FrameBarBG, "Size"))
                        or FrameBarBG.AbsoluteSize.Y
                    v3 = v7 + v6.Y.Scale * Y_3 + v6.Y.Offset
                        + (1 - FrameBarBG.AnchorPoint.Y) * Y_4
                    v4 = v6.X.Scale * u11.AbsoluteSize.X + v6.X.Offset
                        + (1 - FrameBarBG.AnchorPoint.X) * FrameBarBG.AbsoluteSize.X
                else
                    v3 = a3.bottom()
                    v4 = a3.right()
                end

                local u618 = math.max(Theme.margin, (math.floor(TopBar.AbsoluteSize.Y * 0.0105 + 0.5)))
                local u620 = v3 + u618
                local u605 = {}
                local v8 = nil
                local v9 = nil

                for i, j in u54, v8, v9 do
                    AbsoluteSize_8 = j.AbsoluteSize
                    UIScale = j:FindFirstChildOfClass("UIScale")
                    u605[j] = AbsoluteSize_8 / math.max(UIScale and UIScale.Scale or 1, 0.01)
                end

                local want = u76.want

                if not want or slotsResting(u75) then
                    local CurrentCamera = workspace.CurrentCamera
                    v1 = CurrentCamera and CurrentCamera.ViewportSize.Y <= 600
                    v8 = if not UserInputService.TouchEnabled then 1 else if not v1 then 1 else 1.2
                    v9 = Skin.userScale()
                    local u174 = u11.AbsolutePosition.X + v4
                    local u190 = u605[ServersInfo].Y + u605[u39].Y
                        + u605[DailyQuest].Y

                    local function fitFor(a1_2)
                        -- Line: 461
                        -- upvalues: railFloor (upval), a1 (upval), u74_2 (upval), u75 (upval), u174 (val), u605 (val)
                        -- upvalues: ServersInfo (upval), Theme (upval), u190 (val), u618 (val), u620 (ref)
                        local v1 = railFloor(a1, u74_2, u75, u174 - u605[ServersInfo].X * a1_2 - Theme.margin, u174)

                        if v1 and not (u190 <= 0) then
                            return (v1 - u618 - u620 - u618 * 2) / u190
                        end

                        return (1 / 0)
                    end

                    v2 = largestFit(0.7, v8, fitFor)
                    local v10 = v9 <= 1 and v2 * v9 or largestFit(v2, v8 * v9, fitFor)
                    want = math.floor(v10 * 100) / 100
                    u76.want = want
                end

                for k, n in u58 do
                    if 0.004 < (math.abs(n.Scale - want)) then
                        n.Scale = want
                    end
                end

                local function sizeOf(a1) -- Line: 478; upvalues: u58 (upval), u605 (val), want (ref)
                    return u58[a1] and u605[a1] * want or a1.AbsoluteSize
                end

                v9 = a1:legacyOf(ServersInfo, "AnchorPoint")
                local v11 = u68.X.Scale * u11.AbsoluteSize.X + u68.X.Offset
                v2 = 1 - v9.X
                local v12 = ServersInfo
                local AbsoluteSize_2 = u58[v12] and u605[v12] * want or v12.AbsoluteSize
                v11 = v4 - (v11 + v2 * AbsoluteSize_2.X)
                v9 = math.floor(v11 + 0.5)
                local v13 = ServersInfo
                local new = Vector2.new
                local v14 = u68
                local v15 = ServersInfo
                local AbsoluteSize_3 = u58[v15] and u605[v15] * want or v15.AbsoluteSize
                local Y_6 = AbsoluteSize_3.Y
                v1 = a1:legacyOf(ServersInfo, "AnchorPoint")
                local v16 = v7 + v14.Y.Scale * Y_3 + v14.Y.Offset
                    - v1.Y * Y_6
                u53[v13] = (new(v9, (math.floor(u620 - v16 + 0.5))))
                v2 = ServersInfo
                local AbsoluteSize_4 = u58[v2] and u605[v2] * want or v2.AbsoluteSize
                u620 = u620 + (AbsoluteSize_4.Y + u618)
                local new_2 = Vector2.new
                local Y_8 = Garage.AbsolutePosition.Y
                local Y_9 = Garage.AbsoluteSize.Y
                v15 = u74
                local v17 = u39
                local AbsoluteSize_5 = u58[v17] and u605[v17] * want or v17.AbsoluteSize
                local Y_10 = AbsoluteSize_5.Y
                v4 = a1:legacyOf(u39, "AnchorPoint")
                v16 = Y_8 + v15.Y.Scale * Y_9 + v15.Y.Offset
                    - v4.Y * Y_10
                u53[u39] = (new_2(v9, (math.floor(u620 - v16 + 0.5))))
                v2 = u39
                local AbsoluteSize_6 = u58[v2] and u605[v2] * want or v2.AbsoluteSize
                u620 = u620 + (AbsoluteSize_6.Y + u618)
                local new_3 = Vector2.new
                v14 = u80
                v15 = DailyQuest
                local AbsoluteSize_7 = u58[v15] and u605[v15] * want or v15.AbsoluteSize
                local Y_12 = AbsoluteSize_7.Y
                v15 = a1:legacyOf(DailyQuest, "AnchorPoint")
                v16 = v7 + v14.Y.Scale * Y_3 + v14.Y.Offset
                    - v15.Y * Y_12
                u53[DailyQuest] = (new_3(v9, (math.floor(u620 - v16 + 0.5))))

                for m in u53 do
                    a1:refresh(m, "Position")
                end
            end
        end

        local u92 = false

        local function v3() -- Line: 122; upvalues: u92 (ref), layoutRail (val)
            if u92 then
                return
            end

            u92 = true
            task.defer(function() -- Line: 127; upvalues: u92 (upval), layoutRail (upval)
                u92 = false
                layoutRail()
            end)
        end

        for k, n in {[ServersInfo] = {u68, 1.12}, [u39] = {u74, 1.3}, [DailyQuest] = {u80, 1.2}} do
            v1 = n[1]
            v2 = {
                x = n[2],
                edge = function(a1_2) -- Line: 494; upvalues: probe (upval), a1 (val), a2 (val)
                    local v1 = probe(a1, a2)
                    local Parent = a1_2.Parent

                    if v1 and Parent and Parent:IsA("GuiBase2d") then
                        return (math.max(0, v1.AbsolutePosition.X + v1.AbsoluteSize.X - Parent.AbsolutePosition.X - Parent.AbsoluteSize.X))
                    end

                    return 0
                end,
                pad = u84,
            }

            a1:settle(
                k,
                v1,
                function() -- Line: 504; upvalues: u53 (val), k (val)
                    return u53[k]
                end,
                v2
            )
        end

        a1:map(
            ServersInfo,
            "Size",
            function(a1_2) -- Line: 508; upvalues: a1 (val), u39 (val)
                local v1 = a1:legacyOf(u39, "Size")
                return UDim2.new(v1.X.Scale, v1.X.Offset, a1_2.Y.Scale, a1_2.Y.Offset)
            end
        )

        a1:connect(
            u39:GetPropertyChangedSignal("Size"),
            function() -- Line: 512; upvalues: a1 (val), ServersInfo (val)
                task.defer(function() -- Line: 513; upvalues: a1 (upval), ServersInfo (upval)
                    a1:refresh(ServersInfo, "Size")
                end)
            end
        )

        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            a1:connect(CurrentCamera:GetPropertyChangedSignal("ViewportSize"), v3)
        end

        layoutRail()
        task.delay(0.1, layoutRail)

        if a3 then
            a3.changed = v3
        end

        a1:onSettings(v3)
        a1:connect(u11:GetPropertyChangedSignal("AbsoluteSize"), v3)

        for m, i5 in u54 do
            a1:connect(i5:GetPropertyChangedSignal("AbsoluteSize"), v3)
        end

        watchRow(a1, u74_2, u75, v3)
    end

    if ServersInfo then
        a1:panel(ServersInfo, Theme.panel, Theme.glass)

        local TextLabel = ServersInfo:FindFirstChild("TextLabel")

        if TextLabel then
            a1:text(TextLabel, Enum.FontWeight.Bold, Theme.accent)
            a1:set(TextLabel, "Text", "SERVERS")
        end

        for i6, i7 in ServersInfo:GetChildren() do
            if i7:IsA("Frame") and i7.Name:match("^Tier%d+$") then
                serverRow(a1, ServersInfo, i7)
            end
        end
    end

    if DailyQuest then
        a1:panel(DailyQuest, Theme.panel, Theme.glass)

        local Header = DailyQuest:FindFirstChild("Header")

        if Header then
            a1:text(Header, Enum.FontWeight.Bold, Theme.accent)
            a1:set(Header, "Text", "DAILY MISSIONS")
        end

        local RerollButton = Header and Header:FindFirstChild("RerollButton")

        if RerollButton then
            a1:set(RerollButton, "BackgroundColor3", Theme.second)
            a1:set(RerollButton, "BackgroundTransparency", 0)
            a1:set(RerollButton, "TextColor3", Theme.text)
            a1:set(RerollButton, "FontFace", Theme.bold)
            a1:flat(RerollButton)
        end

        for i8, i9 in DailyQuest:GetChildren() do
            if i9:IsA("Frame") and i9.Name:match("^Mission%d$") then
                a1:text(i9:FindFirstChild("Mission"), Enum.FontWeight.Medium, Theme.text)
                a1:text(i9:FindFirstChild("Status"), Enum.FontWeight.Bold, nil)
                a1:commas((i9:FindFirstChild("Mission")))
                a1:commas((i9:FindFirstChild("Status")))
            end
        end

        local Footer = DailyQuest:FindFirstChild("Footer")
        a1:text(Footer, Enum.FontWeight.Medium, Theme.hint)

        if Footer and Footer:IsA("TextLabel") and Footer.TextScaled then
            a1:set(
                Footer:FindFirstChildOfClass("UITextSizeConstraint")
                    or a1:make(
                        "UITextSizeConstraint",
                        {Name = "SkinCap", MaxTextSize = 100, Parent = Footer}
                    ),
                "MinTextSize",
                (math.ceil(10 * (Skin.resolution())))
            )
        end
    end

    if u39 then
        local v4
        a1:panel(u39, Theme.panel, Theme.glass)

        local Header_2 = u39:FindFirstChild("Header")

        if Header_2 then
            a1:text(Header_2, Enum.FontWeight.Bold, Theme.accent)
            a1:set(Header_2, "Text", "PEN SIM")
        end

        local v5 = {"Selection", "Ammo", "Range", "SearchBox", "Search"}

        for i10, i11 in v5 do
            v4 = u39:FindFirstChild(i11)

            if v4 then
                a1:set(v4, "FontFace", Theme.medium)

                if not v4:IsA("TextBox") then
                    a1:lift(v4)
                else
                    a1:set(v4, "BackgroundColor3", Theme.tile)
                    a1:surface(v4)
                    a1:flat(v4)
                    a1:recess(v4)
                end
            end
        end

        local Start = u39:FindFirstChild("Start")

        if Start then
            a1:set(Start, "TextColor3", Theme.text)
            a1:set(Start, "FontFace", Theme.bold)
            a1:flat(Start)

            a1:map(
                Start,
                "BackgroundColor3",
                function(a1) -- Line: 594; upvalues: Theme (upval)
                    return 0.33 < (a1.R + a1.G + a1.B) / 3 and Theme.go
                        or Theme.off
                end
            )

            a1:autoFade(Start)
        end

        for i12, i13 in {"Ballistics", "APS"} do
            v5 = u39:FindFirstChild(i13)

            if v5 then
                a1:set(v5, "TextColor3", Theme.text)
                a1:set(v5, "FontFace", Theme.bold)
                a1:flat(v5)

                a1:map(
                    v5,
                    "BackgroundColor3",
                    function(a1) -- Line: 605; upvalues: Theme (upval)
                        return a1.R < a1.G and Theme.second or Theme.off
                    end
                )

                if i13 ~= "APS" then
                    a1:autoFade(v5)
                else
                    stateFade(a1, v5)
                end
            end
        end

        a1:text(u39:FindFirstChild("CurrentPen"), Enum.FontWeight.Bold, Theme.text)
        a1:commas((u39:FindFirstChild("CurrentPen")))
    end
end

local function bottomMargin(a1, a2) -- Line: 620; upvalues: Theme (val), bottomRest (val), u84 (val)
    if not a2 then
        return
    end

    local u7 = Vector2.new(0, -Theme.margin)
    local v1 = {y = 1.05, pad = u84}

    a1:settle(
        a2,
        bottomRest,
        function() -- Line: 625; upvalues: u7 (val)
            return u7
        end,
        v1
    )

    a1:make(
        "UIPadding",
        {
            Name = "SkinMargin",
            PaddingLeft = UDim.new(0, Theme.margin),
            PaddingRight = UDim.new(0, Theme.margin),
            Parent = a2,
        }
    )
end

local function slotWidths(a1, a2, a3) -- Line: 636; upvalues: Skin (val)
    local UIListLayout = a2:FindFirstChildOfClass("UIListLayout")

    if UIListLayout and not (#a3 < 2) then
        a1:set(UIListLayout, "Padding", (UDim.new(0.012, 0)))

        local u18 = {}

        for i, j in a3 do
            u18[j] = (a1:make(
                "UISizeConstraint",
                {Name = "SkinWidth", Parent = j}
            ))
        end

        local function update() -- Line: 646; upvalues: a2 (val), a3 (val), Skin (upval), u18 (val)
            local v1

            if not a2.Parent then
                return
            end

            local v2 = 0

            for i, j in a3 do
                v2 = v2 + j.Size.X.Scale
            end

            if v2 <= 0 then
                return
            end

            local v3 = math.max(0.5, (v2 - (#a3 - 1) * 0.012) / v2)
            v2 = a2.AbsoluteSize.X / Skin.scaleOf(a2)

            for k, n in a3 do
                v1 = u18[n]

                if v1 and v1.Parent then
                    v1.MaxSize = Vector2.new(math.max(1, (math.floor(n.Size.X.Scale * v2 * v3))), (1 / 0))
                end
            end
        end

        update()
        a1:connect(a2:GetPropertyChangedSignal("AbsoluteSize"), update)

        for k, n in a3 do
            a1:connect(n:GetPropertyChangedSignal("Size"), update)
        end
    end
end

local function textWidth(a1, a2) -- Line: 673; upvalues: TextService (val)
    local success, err = pcall(TextService.GetTextSize, TextService, a1, a2, Enum.Font.GothamBold, (Vector2.new(10000, 10000)))
    return success and err.X or #a1 * a2 * 0.6
end

local function slotTools(a1, a2) -- Line: 678; upvalues: Skin (val), TextService (val)
    local UIPadding, txt, v1, v2, v3
    local u176 = {}

    for i, j in {"Randomize", "test"} do
        v3 = a2:FindFirstChild(j)

        if v3 and v3:IsA("GuiObject") then
            table.insert(u176, v3)
        end
    end

    if #u176 == 0 then
        return
    end

    local u178 = {}
    local v4 = nil
    local v5 = nil

    for k, n in u176, v4, v5 do
        a1:map(
            n,
            "AnchorPoint",
            function() -- Line: 691
                return Vector2.new(1, 1)
            end
        )

        a1:map(
            n,
            "Position",
            function(a1) -- Line: 694; upvalues: u178 (val), n (val)
                local v1 = u178[n]
                return v1 and UDim2.new(1, -v1.right, 1, -v1.bottom) or a1
            end
        )

        a1:map(
            n,
            "Size",
            function(a1) -- Line: 698; upvalues: u178 (val), n (val)
                local v1 = u178[n]
                return v1 and UDim2.fromOffset(v1.w, v1.h) or a1
            end
        )

        UIPadding = n:FindFirstChildOfClass("UIPadding")
        txt = n:FindFirstChild("txt")

        if not txt then
            if UIPadding then
                for m, i5 in {"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"} do
                    v2 = UDim.new(0.22, 0)
                    a1:set(UIPadding, i5, v2)
                end
            end
        elseif txt:IsA("TextLabel") then
            a1:set(txt, "AnchorPoint", (Vector2.new(0.5, 0.5)))
            a1:set(txt, "Position", (UDim2.fromScale(0.5, 0.5)))
            a1:set(txt, "Size", (UDim2.fromScale(1, 1)))

            v1 = math.ceil(10 * (Skin.resolution()))
            a1:fit(txt, 0.4, n, v1)

            if UIPadding then
                a1:set(UIPadding, "PaddingTop", (UDim.new()))
                a1:set(UIPadding, "PaddingBottom", (UDim.new()))
            end
        elseif UIPadding then
            for i6, i7 in {"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"} do
                v2 = UDim.new(0.22, 0)
                a1:set(UIPadding, i7, v2)
            end
        end
    end

    local function place()
        -- Line: 719
        -- upvalues: a2 (val), Skin (upval), u176 (val), TextService (upval), a1 (val), u178 (val)
        if not a2.Parent then
            return
        end

        local v1 = Skin.scaleOf(a2)
        local v2 = a2.AbsoluteSize.X / v1
        local v3 = a2.AbsoluteSize.Y / v1

        if not (v2 <= 0) and not (v3 <= 0) then
            local UIPadding, err, success, v4, v5, v6, v7, v8
            local v9 = math.floor(v3 * 0.24 + 0.5)
            local v10 = math.max(5, (math.floor(v3 * 0.04 + 0.5)))
            v3 = v10
            local SlotTransferButton = a2:FindFirstChild("SlotTransferButton")

            if SlotTransferButton
                and SlotTransferButton:IsA("GuiObject")
                and SlotTransferButton.Visible
                and 0 < SlotTransferButton.AbsoluteSize.Y then
                v9 = math.floor(SlotTransferButton.AbsoluteSize.Y / v1 + 0.5)
                local v11 = a2.AbsolutePosition.X + a2.AbsoluteSize.X
                v10 = math.floor((a2.AbsolutePosition.Y + a2.AbsoluteSize.Y - SlotTransferButton.AbsolutePosition.Y - SlotTransferButton.AbsoluteSize.Y) / v1 + 0.5)
                v3 = math.floor((v11 - SlotTransferButton.AbsolutePosition.X) / v1 + 0.5)
            end

            local v12 = math.max(3, (math.floor(v9 * 0.12 + 0.5)))

            if v10 < v3 then
                v3 = v3 + v12
            end

            local v13 = nil
            local v14 = nil

            for i, j in u176, v13, v14 do
                v4 = v9

                if j.Name == "test" then
                    v5 = math.floor(v9 * 0.3 + 0.5)
                    v6 = v2 - v3 - v10
                    v8 = math.max(v9 * 0.4, 10 * (Skin.resolution()) / v1)
                    success, err = pcall(TextService.GetTextSize, TextService, "Test Drive", v8, Enum.Font.GothamBold, (Vector2.new(10000, 10000)))
                    v7 = math.ceil((success and err.X or 10 * v8 * 0.6) * 1.15)

                    if v6 < v7 + v5 * 2 then
                        v5 = math.max(2, (math.floor(v9 * 0.12 + 0.5)))
                    end

                    v4 = math.clamp(v7 + v5 * 2, v9, (math.max(v9, v6)))
                    UIPadding = j:FindFirstChildOfClass("UIPadding")

                    if UIPadding then
                        a1:set(UIPadding, "PaddingLeft", (UDim.new(0, v5)))
                        a1:set(UIPadding, "PaddingRight", (UDim.new(0, v5)))
                    end
                end

                v5 = u178[j]

                if not v5
                    or v5.right ~= v3
                    or v5.bottom ~= v10
                    or v5.w ~= v4
                    or v5.h ~= v9 then
                    u178[j] = {right = v3, bottom = v10, w = v4, h = v9}
                    a1:refresh(j, "Position")
                    a1:refresh(j, "Size")
                end

                v3 = v3 + (v4 + v12)
            end
        end
    end

    local u33 = false

    local function u34() -- Line: 122; upvalues: u33 (ref), place (val)
        if u33 then
            return
        end

        u33 = true
        task.defer(function() -- Line: 127; upvalues: u33 (upval), place (upval)
            u33 = false
            place()
        end)
    end

    local function watchCopy(a1_2) -- Line: 769; upvalues: a1 (val), u34 (val)
        if a1_2.Name == "SlotTransferButton" and a1_2:IsA("GuiObject") then
            for i, j in {"AbsoluteSize", "AbsolutePosition", "Visible"} do
                a1:connect(a1_2:GetPropertyChangedSignal(j), u34)
            end

            u34()
        end
    end

    for i8, i9 in a2:GetChildren() do
        watchCopy(i9)
    end

    a1:connect(a2.ChildAdded, watchCopy)
    a1:connect(a2:GetPropertyChangedSignal("AbsoluteSize"), u34)
    u34()
end

local function slotCard(a1, a2, a3) -- Line: 785; upvalues: Theme (val), labelsIn (val), slotTools (val)
    local Bold, text_2, v1
    a1:raised(a2, Theme.raised, Theme.glass)
    a1:shadow(a2)
    a1:text(a2:FindFirstChild("idk"), Enum.FontWeight.Bold, Theme.text)

    local v2 = {"test", "Randomize"}
    local v3 = nil
    local v4 = nil
    local v5, v6, v7 = a1, a2, a3

    for i, j in v2, v3, v4 do
        v1 = v6:FindFirstChild(j)

        if v1 then
            v5:raised(v1, Theme.raised, 0)
            v7(v1)

            for k, n in labelsIn(v1) do
                Bold = Enum.FontWeight.Bold
                text_2 = Theme.text

                v5:text(n, Bold, text_2)
            end
        end
    end

    slotTools(v5, v6)

    local ViewportFrame = v6:FindFirstChildOfClass("ViewportFrame")

    if ViewportFrame then
        v5:set(ViewportFrame, "BackgroundTransparency", 1)
        v5:set(ViewportFrame, "BorderSizePixel", 0)
    end

    local u67 = v5:outline(v6, Theme.accent, 2)
    v5:map(
        v6,
        "ImageColor3",
        function(a1) -- Line: 806; upvalues: u67 (val)
            if u67 then
                u67.Enabled = 0.3 < (a1.R + a1.G + a1.B) / 3
            end

            return a1
        end
    )
end

local function lineup(a1, a2) -- Line: 814; upvalues: Theme (val), Skin (val), ReplicatedStorage (val)
    local bold

    if not a2 then
        return
    end

    a1:panel(a2, Theme.panel, Theme.glass)
    a1:dots((a1:find(a2, "Folder.BG")))
    a1:pad(a2, 6, 6)

    local UIListLayout = a2:FindFirstChildOfClass("UIListLayout")

    if UIListLayout then
        a1:set(UIListLayout, "Padding", (UDim.new(0, 2)))
    end

    local u172 = {}

    for i, j in a2:GetChildren() do
        if j:IsA("TextButton") and #j.Name == 1 then
            table.insert(u172, j)
        end
    end

    local u173 = 1 / math.max(1, #u172)

    local function chosen(a1) -- Line: 832
        return string.find(a1.Text, "<b>", 1, true) ~= nil
    end

    local u58 = false

    local function recheck() -- Line: 836; upvalues: u58 (ref), a1 (val), u172 (val)
        if u58 then
            return
        end

        u58 = true
        task.defer(function() -- Line: 841; upvalues: u58 (upval), a1 (upval), u172 (upval)
            u58 = false

            if a1.on then
                for i, j in u172 do
                    a1:refresh(j, "TextColor3")
                end
            end
        end)
    end

    local v1 = nil
    local v2 = nil

    for k, n in u172, v1, v2 do
        a1:flat(n)

        bold = Theme.bold
        a1:set(n, "FontFace", bold)
        a1:set(n, "TextStrokeTransparency", 1)
        a1:set(n, "AutoButtonColor", false)

        a1:map(
            n,
            "Size",
            function(a1) -- Line: 855; upvalues: u173 (val)
                return UDim2.new(u173, -2, 1, 0)
            end
        )

        local u124 = a1:cap(n, 18)

        if u124 and u124.Parent and u124.Name == "SkinCap" then
            u124.MaxTextSize = math.max(10, (math.floor(n.AbsoluteSize.Y * 0.62 + 0.5)))
        end

        a1:connect(
            n:GetPropertyChangedSignal("AbsoluteSize"),
            function() -- Line: 859; upvalues: u124 (val), n (val)
                if u124 and u124.Parent and u124.Name == "SkinCap" then
                    u124.MaxTextSize = math.max(10, (math.floor(n.AbsoluteSize.Y * 0.62 + 0.5)))
                end
            end
        )

        a1:map(
            n,
            "TextColor3",
            function() -- Line: 866; upvalues: n (val), a1 (val), Theme (upval), Skin (upval)
                local v1
                a1:set(n, "BackgroundColor3", Theme.accent)
                a1:set(n, "BackgroundTransparency", if not (string.find(n.Text, "<b>", 1, true) ~= nil) then 1 else 0)

                return v1 and Skin.inkFor(n.BackgroundColor3) or Theme.text2
            end
        )

        a1:connect(n:GetPropertyChangedSignal("Text"), recheck)
        a1:connect(n:GetPropertyChangedSignal("TextColor3"), recheck)
    end

    local THEME = ReplicatedStorage:FindFirstChild("THEME")

    if THEME then
        a1:connect(THEME.Changed, recheck)
    end

    a1:onRevert(function() -- Line: 879; upvalues: u172 (val), ReplicatedStorage (upval), Theme (upval)
        local THEME, Value
        local v1 = nil
        local v2 = nil

        for i, j in u172, v1, v2 do
            if not (string.find(j.Text, "<b>", 1, true) ~= nil) then
                Value = Color3.fromRGB(255, 255, 255)
            else
                THEME = ReplicatedStorage:FindFirstChild("THEME")
                Value = THEME and THEME.Value or Theme.accent
                    or Color3.fromRGB(255, 255, 255)
            end

            j.TextColor3 = Value
        end
    end)
end

local function bottomScale(a1, a2)
    -- Line: 886
    -- upvalues: railItems (val), slotsResting (val), Skin (val), Theme (val)
    local u240 = a1:find(a2, "Garage.Frame")
    local Left = u240

    if Left then
        Left = u240:FindFirstChild("Left")
    end

    local Center = u240

    if Center then
        Center = u240:FindFirstChild("Center")
    end

    local v1 = u240 and a1:find(u240, "Slider.ImageLabel")

    if Left and Center and Left:IsA("GuiObject") and Center:IsA("GuiObject") then
        local v2, v3
        local u229 = {}
        local u246 = {x = 0}
        local v4 = {left = {Left, Vector2.new(0, 1)}}
        v4.center = {Center, Vector2.new(0.5, 1)}
        v4.lineup = {v1, Vector2.new(1, 1)}
        local v5 = nil
        local v6 = nil

        for i, j in v4, v5, v6 do
            v2 = j[1]

            if v2 and v2:IsA("GuiObject") and not v2:FindFirstChildOfClass("UIScale") then
                a1:pivot(
                    v2,
                    j[2],
                    not (i ~= "center")
                        and function() -- Line: 899; upvalues: u246 (val)
                            return not (u246.x == 0) and UDim2.fromOffset(u246.x, 0) or nil
                        end
                        or nil
                )

                v3 = {
                    inst = v2,
                    scale = a1:make(
                        "UIScale",
                        {Name = "SkinScale", Scale = 1, Parent = v2}
                    ),
                }
                u229[i] = v3
            end
        end

        if u229.left and u229.center then
            local u87
            local u80 = a1:make(
                "BindableEvent",
                {Name = "SkinRowMoved"}
            )
            a1.rowMoved = u80.Event
            _, u87 = railItems(a1, a2)
            local u88 = {}
            local u89 = {}

            if u229.lineup then
                a1:map(
                    u229.lineup.inst,
                    "Size",
                    function(a1) -- Line: 915; upvalues: u89 (val)
                        if not u89.w then
                            return a1
                        end

                        return UDim2.new(0, u89.w, a1.Y.Scale, a1.Y.Offset)
                    end
                )
            end

            local function natural(a1) -- Line: 922
                return a1.inst.AbsoluteSize.X / math.max(a1.scale.Scale, 0.01)
            end

            local function lineupWidths() -- Line: 925; upvalues: u229 (val), u240 (val), a1 (val)
                local lineup = u229.lineup

                if not lineup then
                    return 0, nil
                end

                local inst = lineup.inst
                local SkinMargin = u240:FindFirstChild("SkinMargin")
                local X = u240.AbsoluteSize.X
                local v1 = X
                    - (SkinMargin
                        and SkinMargin.PaddingLeft.Offset + SkinMargin.PaddingRight.Offset
                        or 0)
                local v2 = a1:legacyOf(inst, "Size")
                local v3 = v2.X.Scale * v1 + v2.X.Offset
                v1 = inst:FindFirstChildOfClass("UIPadding")
                v2 = inst:FindFirstChildOfClass("UIListLayout")
                local Offset = v2 and v2.Padding.Offset or 0
                v2 = 0

                for i, j in inst:GetChildren() do
                    if j:IsA("TextButton") and #j.Name == 1 then
                        v2 = v2 + 1
                    end
                end

                if v2 == 0 then
                    return v3, nil
                end

                local v4 = inst.AbsoluteSize.Y / math.max(lineup.scale.Scale, 0.01)
                local v5 = v4
                    - (v1 and v1.PaddingTop.Offset + v1.PaddingBottom.Offset or 0)
                v4 = v1 and v1.PaddingLeft.Offset + v1.PaddingRight.Offset or 0

                return v3, (math.ceil(v2 * (v5 + Offset) + v4))
            end

            local function extents() -- Line: 952; upvalues: Center (val)
                local X
                local v1 = nil
                local v2 = nil

                for i, j in Center:GetChildren() do
                    if j:IsA("GuiObject")
                        and j.Name:match("^Slot%d$")
                        and j.Visible
                        and 0 < j.AbsoluteSize.X then
                        X = j.AbsolutePosition.X
                        v1 = v1 and math.min(v1, X) or X
                        v2 = v2 and math.max(v2, X + j.AbsoluteSize.X)
                            or X + j.AbsoluteSize.X
                    end
                end

                return v1, v2
            end

            local function fit()
                -- Line: 963
                -- upvalues: Left (val), Center (val), u240 (val), u88 (val), slotsResting (upval), u87 (val)
                -- upvalues: Skin (upval), Theme (upval), u229 (val), extents (val), lineupWidths (val), u246 (val)
                -- upvalues: u89 (val), a1 (val), u80 (val)
                if Left.Parent and Center.Parent and u240.Parent then
                    local want = u88.want
                    local shift = u88.shift
                    local lineupW = u88.lineupW

                    if not want or slotsResting(u87) then
                        local u50, v1, v2
                        local u17 = Skin.userScale()
                        local margin = Theme.margin
                        local u26 = math.max(u229.center.scale.Scale, 0.01)
                        local u28, u29 = extents()
                        local lineup = u229.lineup
                        local X = Left.AbsolutePosition.X

                        if not lineup then
                            u50 = u240.AbsolutePosition.X + u240.AbsoluteSize.X - margin
                        else
                            u50 = lineup.inst.AbsolutePosition.X
                                + lineup.inst.AbsoluteSize.X

                            if not u50 then
                                u50 = u240.AbsolutePosition.X + u240.AbsoluteSize.X
                                    - margin
                            end
                        end

                        local left = u229.left
                        local u61 = left.inst.AbsoluteSize.X
                            / math.max(left.scale.Scale, 0.01)
                        local v3, v4 = lineupWidths()
                        local u73 = margin + (lineup and margin or 0)
                        local u81 = u240.AbsolutePosition.X + u240.AbsoluteSize.X / 2

                        local function solve(a1)
                            -- Line: 980
                            -- upvalues: u17 (val), u28 (val), u246 (upval), u29 (val), u26 (val), u50 (val), X (val)
                            -- upvalues: u73 (val), u61 (val), Center (upval), margin (val), lineup (val), u81 (val)
                            local v1 = u17

                            if not u28 then
                                return math.floor((math.min(v1, 1)) * 100) / 100, u246.x, true
                            end

                            local v2 = (u29 - u28) / u26

                            if u17 > 1 then
                                v1 = math.clamp((u50 - X - u73) / (u61 + v2 + a1), 1, u17)
                            end

                            v1 = math.floor(v1 * 100) / 100
                            local v3 = Center.AbsolutePosition.X
                                + Center.AbsoluteSize.X * 0.5
                            local v4 = ((u28 + u29) / 2 - v3) / u26
                            local v5 = X + u61 * v1 + margin + v2 * v1 / 2
                            local v6 = u50 - a1 * v1
                            local v7 = v6 - (lineup and margin or 0) - v2 * v1 / 2
                            v2 = v5 <= v7 and math.clamp(u81, v5, v7) or (v5 + v7) / 2

                            return v1, (math.floor(u246.x + v2 - v4 * v1 - v3 + 0.5)), v5 <= v7
                        end

                        if v4 then
                            local v5
                            v1, v2, v5 = solve(v4)
                            want = v1
                            shift = v2
                            lineupW = v5 and v4 or nil
                        end

                        if true then
                            v1, v2 = solve(v3)
                            want = v1
                            shift = v2
                            lineupW = nil
                        end

                        u88.want = want
                        u88.shift = shift
                        u88.lineupW = lineupW
                    end

                    if lineupW ~= u89.w and u229.lineup then
                        u89.w = lineupW
                        a1:refresh(u229.lineup.inst, "Size")
                    end

                    local v6 = false

                    for i, j in u229 do
                        if 0.004 < (math.abs(j.scale.Scale - want)) then
                            j.scale.Scale = want
                            v6 = true
                        end
                    end

                    if shift ~= u246.x then
                        u246.x = shift
                        a1:refresh(Center, "Position")

                        v6 = true
                    end

                    if v6 then
                        u80:Fire()
                    end
                end
            end

            local u116 = false

            function v3() -- Line: 122; upvalues: u116 (ref), fit (val)
                if u116 then
                    return
                end

                u116 = true
                task.defer(function() -- Line: 127; upvalues: u116 (upval), fit (upval)
                    u116 = false
                    fit()
                end)
            end

            a1:onSettings(v3)

            local CurrentCamera = workspace.CurrentCamera

            if CurrentCamera then
                a1:connect(CurrentCamera:GetPropertyChangedSignal("ViewportSize"), v3)
            end

            for k, n in u229 do
                a1:connect(n.inst:GetPropertyChangedSignal("AbsoluteSize"), v3)
            end

            for m, i5 in u87 do
                if i5.slot then
                    a1:connect(i5.inst:GetPropertyChangedSignal("Size"), v3)
                    a1:connect(i5.inst:GetPropertyChangedSignal("Visible"), v3)
                end
            end

            fit()
            task.delay(0.1, fit)
        end
    end
end

local function bottom(a1, a2)
    -- Line: 1047
    -- upvalues: bottomMargin (val), bottomScale (val), Theme (val), labelsIn (val), slotWidths (val), readiness (val)
    -- upvalues: slotCard (val), lineup (val)
    local v1
    bottomMargin(a1, (a1:find(a2, "Garage.Frame")))
    bottomScale(a1, a2)

    local v2 = a1:find(a2, "Garage.Frame.Left")

    if v2 then
        a1:panel(v2, Theme.panel, Theme.glass)
        a1:dots((v2:FindFirstChild("BG")))

        local Folder = v2:FindFirstChild("Folder")

        if Folder then
            local bold, v3
            v1 = {"Music", "Inventory", "Customise"}
            local v4 = nil
            local v5 = nil

            for i, j in v1, v4, v5 do
                v3 = Folder:FindFirstChild(j)

                if v3 then
                    a1:clean(v3)

                    for k, n in labelsIn(v3) do
                        a1:tint(n, nil)
                    end

                    for m, i5 in v3:GetChildren() do
                        if i5:IsA("TextButton") then
                            if i5.Name == "MuteButton" or i5.Name == "SkipButton" then
                                bold = Theme.bold
                                a1:set(i5, "FontFace", bold)
                            end
                        end
                    end
                end
            end
        end
    end

    v2 = a1:find(a2, "Garage.Frame.Center")

    if v2 then
        local v6 = {}

        for i6, i7 in v2:GetChildren() do
            if i7:IsA("ImageButton") and i7.Name:match("^Slot%d$") then
                table.insert(v6, i7)
            end
        end

        slotWidths(a1, v2, v6)

        v1 = readiness(a1)

        for i8, i9 in v6 do
            slotCard(a1, i9, v1)
        end
    end

    v2 = a1:find(a2, "Garage.Frame.SlotHighlight")

    if v2 then
        a1:set(v2, "BackgroundTransparency", 1)
        a1:flat(v2)

        if v2:IsA("ImageLabel") or v2:IsA("ImageButton") then
            a1:set(v2, "ImageTransparency", 1)
        end
    end

    lineup(a1, a1:find(a2, "Garage.Frame.Slider.ImageLabel"))
end

local function hoverCard(a1, a2, a3)
    -- Line: 1102
    -- upvalues: railItems (val), Players (val), bottomRest (val), slotsResting (val), Theme (val), RunService (val)
    -- upvalues: TweenService (val)
    local Garage = a2:FindFirstChild("Garage")
    local Stats2 = Garage

    if Stats2 then
        Stats2 = Garage:FindFirstChild("Stats2")
    end

    local u18 = a1:find(a2, "Garage.Frame")
    local Center = u18

    if Center then
        Center = u18:FindFirstChild("Center")
    end

    if Stats2 and Stats2:IsA("GuiObject") and u18 and Center then
        local u51
        local u32 = {}

        for i, j in Center:GetChildren() do
            if j:IsA("GuiObject") and j.Name:match("^Slot%d$") then
                u32[j.Name] = j
            end
        end

        _, u51 = railItems(a1, a2)
        local u57 = Players.LocalPlayer:GetMouse()
        local u68 = not Stats2:FindFirstChildOfClass("UIScale")

        if u68 then
            u68 = a1:make(
                "UIScale",
                {Name = "SkinScale", Scale = 1, Parent = Stats2}
            )
        end

        local u69 = {}
        local v1 = a1:find(a2, "Garage.Frame.Left.Folder.Customise.FrameList")
        local v2 = a1:find(a2, "TopBar.statcard")
        local v3 = a1:find(a2, "TopBar.FrameBar.ServersInfo")
        local v4 = a1:find(a2, "Garage.PenSim")
        u69[1] = v1
        u69[2] = v2
        u69[3] = v3
        u69[4] = v4
        u69[5] = a1:find(a2, "TopBar.FrameBar.DailyQuest")
        local u97 = {show = false, seen = 0}

        local function under() -- Line: 1128; upvalues: u57 (val), u32 (val)
            local AbsolutePosition, AbsoluteSize
            local X = u57.X
            local Y = u57.Y

            for i, j in u32 do
                if j.Visible then
                    AbsolutePosition = j.AbsolutePosition
                    AbsoluteSize = j.AbsoluteSize

                    if 0 < AbsoluteSize.X
                        and AbsolutePosition.X <= X
                        and X <= AbsolutePosition.X + AbsoluteSize.X
                        and AbsolutePosition.Y <= Y
                        and Y <= AbsolutePosition.Y + AbsoluteSize.Y then
                        return j
                    end
                end
            end

            return nil
        end

        local function resting(a1_2)
            -- Line: 1140
            -- upvalues: Garage (val), u18 (val), Center (val), a1 (val), bottomRest (upval), slotsResting (upval)
            -- upvalues: u51 (val)
            if Garage.Enabled and u18.Visible and Center.Visible then
                if not _G.showing and not _G.testing and not _G.slotTransferShowing then
                    local vpslots = _G.vpslots

                    if type(vpslots) == "table" and vpslots[a1_2.Name:lower()] then
                        local v1 = a1:legacyOf(u18, "Position")

                        if not (0.001 < (math.abs(v1.Y.Scale - bottomRest.Y.Scale)))
                            and not (0.5 < (math.abs(v1.Y.Offset - bottomRest.Y.Offset))) then
                            return (slotsResting(u51))
                        end

                        return false
                    end

                    return false
                end

                return false
            end

            return false
        end

        local function shrink(a1)
            -- Line: 1157
            -- upvalues: u68 (val), Stats2 (val), a3 (val), Garage (val), Theme (upval)
            if u68 and u68.Parent then
                local v1 = Stats2.AbsoluteSize.Y / math.max(u68.Scale, 0.01)

                if v1 <= 0 then
                    return
                end

                local Y_2 = a3 and a3.bottom() or Garage.AbsolutePosition.Y
                local v2 = Y_2 + Theme.margin
                v2 = math.clamp(math.floor((a1.AbsolutePosition.Y - Theme.margin - v2) / v1 * 100) / 100, 0.6, 1)

                if 0.004 < (math.abs(u68.Scale - v2)) then
                    u68.Scale = v2
                end
            end
        end

        local function place(a1) -- Line: 1172; upvalues: Garage (val), Theme (upval), Stats2 (val), u69 (val)
            local AbsolutePosition_2, AbsoluteSize_3
            local AbsolutePosition = Garage.AbsolutePosition
            local AbsoluteSize = Garage.AbsoluteSize
            local margin = Theme.margin
            local X_2 = Stats2.AbsoluteSize.X
            local Y = Stats2.AbsoluteSize.Y
            local v1 = a1.AbsolutePosition.Y - margin
            local v2 = v1 - Y
            local v3 = a1.AbsolutePosition.X + a1.AbsoluteSize.X / 2
            local v4 = AbsolutePosition.X + margin
            local v5 = AbsolutePosition.X + AbsoluteSize.X - margin - X_2

            for i, j in u69 do
                if j and j.Parent and j.Visible and 0 < j.AbsoluteSize.X then
                    AbsolutePosition_2 = j.AbsolutePosition
                    AbsoluteSize_3 = j.AbsoluteSize

                    if AbsolutePosition_2.Y < v1
                        and v2 < AbsolutePosition_2.Y + AbsoluteSize_3.Y then
                        if not (AbsolutePosition_2.X + AbsoluteSize_3.X / 2 < v3) then
                            v5 = math.min(v5, AbsolutePosition_2.X - margin - X_2)
                        else
                            v4 = math.max(v4, AbsolutePosition_2.X + AbsoluteSize_3.X + margin)
                        end
                    end
                end
            end

            v2 = v3 - X_2 / 2

            if v4 <= v5 then
                v2 = math.clamp(v2, v4, v5)
            end

            return (math.floor(v2 - AbsolutePosition.X + 0.5)),
                (math.floor(v1 - AbsolutePosition.Y + 0.5))
        end

        a1:set(Stats2, "AnchorPoint", (Vector2.new(0, 1)))

        a1:map(
            Stats2,
            "Visible",
            function() -- Line: 1199; upvalues: u97 (val)
                return u97.show
            end
        )

        a1:map(
            Stats2,
            "Position",
            function(a1) -- Line: 1202; upvalues: u97 (val)
                if not u97.x then
                    return a1
                end

                return UDim2.fromOffset(u97.x, u97.y)
            end
        )

        a1:connect(
            RunService.Heartbeat,
            function()
                -- Line: 1208
                -- upvalues: under (val), u32 (val), u97 (val), resting (val), shrink (val), place (val)
                -- upvalues: TweenService (upval), a1 (val), Stats2 (val)
                local v1 = os.clock()
                local v2 = under()
                local slot = nil

                if not v2 then
                    if u97.show and v1 - u97.seen < 0.15 then
                        slot = u97.slot
                    end
                elseif v2 == u32[tostring(_G.mouseoverslot)] then
                    slot = v2
                    u97.seen = v1
                elseif u97.show and v1 - u97.seen < 0.15 then
                    slot = u97.slot
                end

                v2 = false

                if slot ~= nil then
                    v2 = resting(slot)
                end

                if not v2 then
                    u97.glide = nil
                else
                    shrink(slot)

                    local v3, v4 = place(slot)
                    local glide = u97.glide

                    if not u97.show or not u97.x then
                        glide = nil
                        u97.x = v3
                    elseif not glide then
                        if not glide and 1 <= (math.abs(v3 - u97.x)) then
                            glide = {from = u97.x, to = v3, start = v1}
                        end
                    elseif 1 <= (math.abs(v3 - glide.to))
                        or not glide and 1 <= (math.abs(v3 - u97.x)) then
                        glide = {from = u97.x, to = v3, start = v1}
                    end

                    if glide then
                        v3 = math.clamp((v1 - glide.start) / 0.25, 0, 1)
                        local Value = TweenService:GetValue(v3, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
                        u97.x = math.floor(glide.from + (glide.to - glide.from) * Value + 0.5)

                        if v3 >= 1 then
                            glide = nil
                        end
                    end

                    u97.glide = glide
                    u97.y = v4
                    u97.slot = slot
                end

                if v2 ~= u97.show then
                    u97.show = v2
                    a1:refresh(Stats2, "Visible")
                end

                if u97.x then
                    if u97.x ~= u97.drawnX or u97.y ~= u97.drawnY then
                        local x_2 = u97.x
                        local y = u97.y
                        u97.drawnX = x_2
                        u97.drawnY = y

                        a1:refresh(Stats2, "Position")
                    end
                end
            end
        )
    end
end

local function cardScale(a1, a2, a3, a4)
    -- Line: 1251
    -- upvalues: railItems (val), slotsResting (val), Skin (val), railFloor (val), Theme (val), largestFit (val)
    -- upvalues: watchRow (val)
    if a3:FindFirstChildOfClass("UIScale") then
        return
    end

    local u12 = a1:make(
        "UIScale",
        {Name = "SkinScale", Scale = 1, Parent = a3}
    )
    local u23 = a4

    if u23 then
        u23 = not a4:FindFirstChildOfClass("UIScale")

        if u23 then
            u23 = a1:make(
                "UIScale",
                {Name = "SkinScale", Scale = 1, Parent = a4}
            )
        end
    end

    local u29, u30 = railItems(a1, a2)
    local u31 = {}

    local function fit()
        -- Line: 1260
        -- upvalues: a3 (val), u12 (val), u31 (val), slotsResting (upval), u30 (val), Skin (upval), railFloor (upval)
        -- upvalues: a1 (val), u29 (val), Theme (upval), largestFit (upval), u23 (val)
        local Parent = a3.Parent

        if u12.Parent and Parent and Parent:IsA("GuiBase2d") then
            local want = u31.want

            if not want or slotsResting(u30) then
                local v1 = Skin.userScale()
                local u23_2 = a3.AbsoluteSize / math.max(u12.Scale, 0.01)
                local v2 = v1

                if v1 > 1 and 0 < u23_2.Y then
                    local X = a3.AbsolutePosition.X
                    local u36 = Parent.AbsolutePosition.Y + Parent.AbsoluteSize.Y
                    v2 = math.max(
                        1,
                        (largestFit(
                            1,
                            v1,
                            function(a1_2)
                                -- Line: 1273
                                -- upvalues: railFloor (upval), a1 (upval), u29 (upval), u30 (upval), X (val)
                                -- upvalues: u23_2 (val), Theme (upval), u36 (val), a3 (upval)
                                return ((math.min((railFloor(a1, u29, u30, X, X + u23_2.X * a1_2 + Theme.margin)) or (1 / 0), u36))
                                    - Theme.margin
                                    - a3.AbsolutePosition.Y)
                                    / u23_2.Y
                            end
                        ))
                    )
                end

                want = math.floor(v2 * 100) / 100
                u31.want = want
            end

            if 0.004 < (math.abs(u12.Scale - want)) then
                u12.Scale = want
            end

            if u23 then
                u23.Scale = want
            end
        end
    end

    local u36 = false

    local function v1() -- Line: 122; upvalues: u36 (ref), fit (val)
        if u36 then
            return
        end

        u36 = true
        task.defer(function() -- Line: 127; upvalues: u36 (upval), fit (upval)
            u36 = false
            fit()
        end)
    end

    a1:onSettings(v1)
    a1:connect(a3:GetPropertyChangedSignal("AbsoluteSize"), v1)

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        a1:connect(CurrentCamera:GetPropertyChangedSignal("ViewportSize"), v1)
    end

    watchRow(a1, u29, u30, v1)
    fit()
    task.delay(0.1, fit)
end

local function shellIcon(a1, a2) -- Line: 1302; upvalues: ReplicatedStorage (val), Skin (val), Theme (val)
    if a2:FindFirstChild("SkinShellIcon", true) then
        return
    end

    local VehicleModuleScripts = ReplicatedStorage:FindFirstChild("VehicleModuleScripts")
    local v1 = VehicleModuleScripts
        and VehicleModuleScripts:FindFirstChild((a2.Name:gsub("^RoundGraph_", "")))
    local v2 = v1 and v1:FindFirstChild("Icon")

    if v2 and v2:IsA("StringValue") and v2.Value ~= "" then
        local v3 = nil
        local v4 = a1

        for i, j in a2:GetChildren() do
            if j:IsA("Frame") and j:FindFirstChildOfClass("TextLabel") then
                if not v3 or j.LayoutOrder < v3.LayoutOrder then
                    v3 = j
                end
            end
        end

        if not v3 then
            return
        end

        local Offset = v3.Size.Y.Offset

        if Offset <= 0 then
            Offset = math.floor(v3.AbsoluteSize.Y / (Skin.scaleOf(v3)) + 0.5)
        end

        local u69 = Offset + Theme.margin
        local v5 = v4:make(
            "Frame",
            {
                Name = "SkinShellIcon",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromOffset(Offset, Offset),
                ZIndex = v3.ZIndex + 1,
                Parent = v3,
            }
        )

        v4:make(
            "ImageLabel",
            {
                Name = "Icon",
                BackgroundTransparency = 1,
                Image = v2.Value,
                ScaleType = Enum.ScaleType.Fit,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.8, 0.8),
                ZIndex = v3.ZIndex + 2,
                Parent = v5,
            }
        )

        for k, n in v3:GetChildren() do
            if n:IsA("TextLabel") then
                v4:offset(
                    n,
                    "Position",
                    function() -- Line: 1347; upvalues: u69 (val)
                        return UDim2.fromOffset(u69, 0)
                    end
                )

                v4:offset(
                    n,
                    "Size",
                    function() -- Line: 1350; upvalues: u69 (val)
                        return UDim2.fromOffset(-u69, 0)
                    end
                )
            end
        end
    end
end

local function graphSurfaces(a1, a2) -- Line: 1357; upvalues: Skin (val)
    local function surface(a1_2) -- Line: 1358; upvalues: Skin (upval), a1 (val)
        if a1_2:IsA("GuiObject") and not a1_2:IsA("ImageLabel") and not a1_2:IsA("ImageButton") then
            if not (0.95 <= a1_2.BackgroundTransparency) and Skin.neutral(a1_2.BackgroundColor3) then
                local BackgroundColor3 = a1_2.BackgroundColor3

                if not (0.45
                    < (BackgroundColor3.R + BackgroundColor3.G + BackgroundColor3.B) / 3) then
                    local AbsoluteSize = a1_2.AbsoluteSize

                    if not (AbsoluteSize.X <= 3) and not (AbsoluteSize.Y <= 3) then
                        a1:fade(a1_2, "BackgroundTransparency")
                    end
                end
            end
        end
    end

    surface(a2)

    for i, j in a2:GetDescendants() do
        surface(j)
    end
end

local function statCard(a1, a2)
    -- Line: 1377
    -- upvalues: Theme (val), u46 (val), cardScale (val), shellIcon (val), graphSurfaces (val), CollectionService (val)
    -- upvalues: labelsIn (val)
    local v1
    local u6 = a1:find(a2, "TopBar.statcard")

    if not u6 then
        return
    end

    a1:panel(u6, Theme.panel, Theme.glass)

    local BG = u6:FindFirstChild("BG")
    a1:dots(BG)

    if BG then
        local UIGradient = BG:FindFirstChildOfClass("UIGradient")

        if UIGradient then
            a1:set(UIGradient, "Color", u46)
        end
    end

    local v2 = a1:find(a2, "TopBar.statcardtoggle")

    if v2 then
        a1:set(v2, "ZIndex", u6.ZIndex + 1)
        a1:square((v2:FindFirstChildOfClass("UICorner")))
        a1:fade(v2, "BackgroundTransparency")
    end

    cardScale(a1, a2, u6, v2)

    local title = u6:FindFirstChild("title")

    if title then
        a1:set(title, "BackgroundTransparency", 1)
        a1:set(title, "FontFace", Theme.bold)
        a1:set(title, "TextColor3", Theme.text)
    end

    local function loadoutOpen() -- Line: 1404; upvalues: u6 (val)
        return u6:GetAttribute("skin_tab") == "loadout"
    end

    local u96 = {}

    for i, j in {"basic_p", "xray_p"} do
        local u276 = u6:FindFirstChild(j)

        if u276 then
            table.insert(u96, u276)
            a1:set(u276, "FontFace", Theme.bold)
            a1:flat(u276)
            a1:fade(u276, "BackgroundTransparency")
            a1:fit(u276, 0.5)

            local u306 = a1:underline(u276, false)
            a1:map(
                u276,
                "BackgroundColor3",
                function(a1) -- Line: 1417; upvalues: u6 (val), j (val), u306 (val), Theme (upval)
                    local v1

                    if 0.2 < (a1.R + a1.G + a1.B) / 3 then
                        u6:SetAttribute("skin_page", if j ~= "xray_p" then "overview" else "xray")
                    end

                    local v2 = v1 and not (u6:GetAttribute("skin_tab") == "loadout")

                    if u306 then
                        u306.Visible = v2
                    end

                    return v2 and Theme.raised or Theme.tile
                end
            )

            a1:map(
                u276,
                "TextColor3",
                function(a1_2) -- Line: 1428; upvalues: a1 (val), u276 (val), u6 (val), Theme (upval)
                    local v1 = a1:legacyOf(u276, "BackgroundColor3")
                    return 0.2 < (v1.R + v1.G + v1.B) / 3
                        and not (u6:GetAttribute("skin_tab") == "loadout") and Theme.text
                        or Theme.hint
                end
            )

            a1:connect(
                u276:GetPropertyChangedSignal("BackgroundColor3"),
                function() -- Line: 1432; upvalues: a1 (val), u276 (val)
                    a1:refresh(u276, "TextColor3")
                end
            )
        end
    end

    a1:connect(
        u6:GetAttributeChangedSignal("skin_tab"),
        function() -- Line: 1437; upvalues: u96 (val), a1 (val)
            for i, j in u96 do
                a1:refresh(j, "BackgroundColor3")
                a1:refresh(j, "TextColor3")
            end
        end
    )

    a1:onRevert(function() -- Line: 1443; upvalues: u6 (val)
        if u6.Parent then
            u6:SetAttribute("skin_page", nil)
        end
    end)

    for k, n in {"xray_show_all", "xray_hide_all"} do
        v1 = u6:FindFirstChild(n)

        if v1 then
            a1:tile(v1, Theme.second)
            a1:set(v1, "TextColor3", Theme.text)
            a1:set(v1, "FontFace", Theme.bold)
        end
    end

    local xray_src = u6:FindFirstChild("xray_src")

    if xray_src then
        a1:tile(xray_src, Theme.tile)
        a1:set(xray_src, "FontFace", Theme.medium)
    end

    local function decorate(a1_2)
        -- Line: 1462
        -- upvalues: u6 (val), shellIcon (upval), a1 (val), graphSurfaces (upval)
        if a1_2:IsA("GuiObject") and a1_2.Name:match("^RoundGraph_") and a1_2:IsDescendantOf(u6) then
            task.defer(function()
                -- Line: 1464
                -- upvalues: a1_2 (val), shellIcon (upval), a1 (upval), graphSurfaces (upval)
                if a1_2.Parent then
                    shellIcon(a1, a1_2)
                    graphSurfaces(a1, a1_2)
                end
            end)
        end
    end

    for m, i5 in CollectionService:GetTagged("StatcardPenGraph") do
        decorate(i5)
    end

    a1:connect(CollectionService:GetInstanceAddedSignal("StatcardPenGraph"), decorate)

    local SliderContainer = u6:FindFirstChild("SliderContainer")

    if SliderContainer then
        for i6, i7 in SliderContainer:GetDescendants() do
            if i7:IsA("UICorner") then
                a1:square(i7)
            end
        end
    end

    local stats = u6:FindFirstChild("stats")

    if stats then
        local UIPadding = stats:FindFirstChildOfClass("UIPadding")

        if UIPadding then
            a1:set(UIPadding, "PaddingLeft", (UDim.new(0, 10)))
            a1:set(UIPadding, "PaddingRight", (UDim.new(0, 10)))
        end

        local u238 = {info = "INFO", firepower = "FIREPOWER", stats = "STATS", performance = "PERFORMANCE"}
        a1:kids(
            stats,
            function(a1_2) -- Line: 1494; upvalues: u238 (val), a1 (val), Theme (upval), labelsIn (upval)
                if a1_2:IsA("Frame")
                    and a1_2.Name ~= "pengraphs"
                    and not a1_2.Name:match("^pengraphs?spacer")
                    and not a1_2.Name:match("^RoundGraph_") then
                    local Bold_2, Medium, text, text2
                    local v1 = u238[a1_2.Name]

                    if v1 then
                        local TextLabel = a1_2:FindFirstChild("TextLabel")

                        if TextLabel then
                            a1:text(TextLabel, Enum.FontWeight.Bold, Theme.accent)

                            if v1 then
                                a1:set(TextLabel, "Text", v1)
                            end
                        end

                        local Line = a1_2:FindFirstChild("Line")

                        if not Line then
                            return
                        end

                        a1:set(Line, "BackgroundColor3", Theme.line)
                        a1:flat(Line)

                        return
                    end

                    a1:set(a1_2, "BackgroundTransparency", 1)
                    a1:flat(a1_2)

                    for i, j in (labelsIn(a1_2)) do
                        if j.Name ~= "TextLabel" then
                            Bold_2 = Enum.FontWeight.Bold
                            text = Theme.text

                            a1:text(j, Bold_2, text)
                            a1:commas(j)
                        else
                            Medium = Enum.FontWeight.Medium
                            text2 = Theme.text2

                            a1:text(j, Medium, text2)
                        end
                    end
                end
            end
        )
    end
end

function v1.apply(a1, a2)
    -- Line: 1524
    -- upvalues: topBar (val), bottom (val), rightRail (val), statCard (val), hoverCard (val)
    a1.fadeOn = true
    local v1 = topBar(a1, a2)

    bottom(a1, a2)
    rightRail(a1, a2, v1)
    statCard(a1, a2)
    hoverCard(a1, a2, v1)
end

function v1.roots(a1) -- Line: 1533
    return {a1:FindFirstChild("TopBar") or false, a1:FindFirstChild("Garage") or false}
end

return v1