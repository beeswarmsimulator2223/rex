-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.Utility
-- Decompile time: 30.95 ms

local findAssetsHelper
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local TextService = game:GetService("TextService")
local Players = game:GetService("Players")

game:GetService("CoreGui")

local LocalizationService = game:GetService("LocalizationService")
local u30 = nil

pcall(function() -- Line: 10; upvalues: u30 (ref)
    u30 = game:GetService("PlatformService")
end)

local u34 = {}

function u34.IsFinite(a1) -- Line: 15
    local v1 = false

    if a1 == a1 then
        v1 = false

        if a1 ~= (1 / 0) then
            v1 = a1 ~= (-1 / 0)
        end
    end

    return v1
end

function u34.FindAncestorOfType(a1, a2) -- Line: 19; upvalues: u34 (val)
    local Parent = a1 and a1.Parent

    if not Parent then
        return nil
    end

    if Parent:IsA(a2) then
        return Parent
    end

    return u34.FindAncestorOfType(Parent, a2)
end

function u34.CalculateRelativeDimensions(a1, a2, a3, a4) -- Line: 31; upvalues: GuiService (val), u34 (val)
    local ScreenResolution = GuiService:GetScreenResolution()
    local v1 = u34.FindAncestorOfType(a1, "SurfaceGui")

    if v1 then
        ScreenResolution = v1.CanvasSize
    end

    local v2 = a2 / a3

    if 0 < a3.y and 0 < ScreenResolution.y then
        v2 = v2 * (a3.x / a3.y / (ScreenResolution.x / ScreenResolution.y))
        local Parent = a1.Parent

        if Parent then
            local v3 = 1 / (Parent.AbsoluteSize / ScreenResolution)

            if u34.IsFinite(v3.x) and u34.IsFinite(v3.y) then
                return UDim2.new(v3.x * v2.x, 0, v3.y * v2.y, 0)
            end
        end
    end

    return UDim2.new(v2.x, 0, v2.y, 0)
end

u34.Enum = {
    Anchor = {
        TopLeft = 1,
        TopMiddle = 2,
        TopRight = 3,
        CenterLeft = 4,
        Center = 5,
        CenterRight = 6,
        BottomLeft = 7,
        BottomMiddle = 8,
        BottomRight = 9,
    },
}

function u34.CalculateFit(a1, a2) -- Line: 76
    local v1 = a1.AbsoluteSize / a2
    local v2 = a2 * math.min(v1.X, v1.Y)

    return UDim2.new(0, v2.X, 0, v2.Y)
end

function u34.CalculateFill(a1, a2) -- Line: 84
    local v1 = a1.AbsoluteSize / a2
    local v2 = a2 * math.max(v1.X, v1.Y)

    return UDim2.new(0, v2.X, 0, v2.Y)
end

local u42 = {}

local function getActiveTween(a1, a2) -- Line: 95; upvalues: u42 (val)
    return u42[a1] and u42[a1][a2]
end

local function setActiveTween(a1, a2, a3) -- Line: 99; upvalues: u42 (val)
    if not u42[a1] then
        u42[a1] = {}
    end

    u42[a1][a2] = a3
end

function u34.Linear(a1, a2, a3, a4) -- Line: 106
    if a4 <= a1 then
        return a2 + a3
    end

    return a3 * a1 / a4 + a2
end

function u34.EaseOutQuad(a1, a2, a3, a4) -- Line: 112
    if a4 <= a1 then
        return a2 + a3
    end

    local v1 = a1 / a4

    return -a3 * v1 * (v1 - 2) + a2
end

function u34.EaseInOutQuad(a1, a2, a3, a4) -- Line: 119
    if a4 <= a1 then
        return a2 + a3
    end

    local v1 = a1 / (a4 / 2)

    if v1 < 1 then
        return a3 / 2 * v1 * v1 + a2
    end

    v1 = v1 - 1

    return -a3 / 2 * (v1 * (v1 - 2) - 1) + a2
end

function u34.SCurveUDim2(a1, a2, a3, a4) -- Line: 128
    if a4 <= a1 then
        return a2 + a3
    end

    local v1 = a1 / a4

    if v1 < 0 then
        v1 = 0
    end

    if v1 > 1 then
        v1 = 1
    end

    local v2 = 3 * v1 * v1 - 2 * v1 * v1 * v1

    return UDim2.new(v2 * a3.X.Scale, v2 * a3.X.Offset, v2 * a3.Y.Scale, v2 * a3.Y.Offset)
        + a2
end

function u34.SCurveVector2(a1, a2, a3, a4) -- Line: 141
    if a4 <= a1 then
        return a2 + a3
    end

    local v1 = a1 / a4

    if v1 < 0 then
        v1 = 0
    end

    if v1 > 1 then
        v1 = 1
    end

    local v2 = 3 * v1 * v1 - 2 * v1 * v1 * v1

    return Vector2.new(v2 * a3.X, v2 * a3.Y) + a2
end

function u34.PropertyTweener(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 152
    -- upvalues: u34 (val), u42 (val), RunService (val)
    local v1
    local u12 = a6 or u34.Linear
    local u15 = {}
    u15.StartTime = tick()
    u15.EndTime = u15.StartTime + a5
    u15.Cancelled = false
    local u37 = false
    local u23 = 0

    local function setValue(a1_2) -- Line: 165; upvalues: a1 (val), a2 (val)
        if a1 then
            a1[a2] = a1_2
        end
    end

    local function finalize()
        -- Line: 171
        -- upvalues: u12 (ref), a3 (val), a4 (val), a1 (val), a2 (val), u37 (ref), u23 (ref), u42 (upval), u15 (val)
        -- upvalues: a8 (val)
        local v1 = u12(1, a3, a4 - a3, 1)

        if a1 then
            a1[a2] = v1
        end

        u37 = true
        u23 = 1
        v1 = u42[a2] and u42[a2][a1]

        if v1 == u15 then
            v1 = a2

            if not u42[v1] then
                u42[v1] = {}
            end

            local v2 = u42[v1]
            v2[a1] = nil
        end

        if a8 then
            a8()
        end
    end

    if a7 or false then
        v1 = u42[a2] and u42[a2][a1]

        if v1 then
            (u42[a2] and u42[a2][a1]):Cancel()
        end

        if not u42[a2] then
            u42[a2] = {}
        end

        u42[a2][a1] = u15
        v1 = u12(0, a3, a4 - a3, a5)

        if a1 then
            a1[a2] = v1
        end

        spawn(function()
            -- Line: 193
            -- upvalues: u15 (val), a1 (val), u12 (ref), a3 (val), a4 (val), a5 (val), a2 (val), u23 (ref), u34 (upval)
            -- upvalues: RunService (upval), finalize (val), u42 (upval)
            local v1
            local v2 = tick()

            while v2 < u15.EndTime do
                if not a1 or u15.Cancelled then
                    break
                end

                v1 = u12(v2 - u15.StartTime, a3, a4 - a3, a5)

                if a1 then
                    a1[a2] = v1
                end

                u23 = u34.Clamp(0, 1, (v2 - u15.StartTime) / a5)
                RunService.RenderStepped:wait()

                v2 = tick()
            end

            if u15.Cancelled == false and a1 then
                finalize()
            end

            v1 = u42[a2] and u42[a2][a1]

            if v1 == u15 then
                v1 = a2

                if not u42[v1] then
                    u42[v1] = {}
                end

                local v3 = u42[v1]
                v3[a1] = nil
            end
        end)
    else
        v1 = u42[a2] and u42[a2][a1]

        if v1 then
            u37 = true
        else
            v1 = u42[a2] and u42[a2][a1]

            if v1 then
                (u42[a2] and u42[a2][a1]):Cancel()
            end

            if not u42[a2] then
                u42[a2] = {}
            end

            u42[a2][a1] = u15
            v1 = u12(0, a3, a4 - a3, a5)

            if a1 then
                a1[a2] = v1
            end

            spawn(function()
                -- Line: 193
                -- upvalues: u15 (val), a1 (val), u12 (ref), a3 (val), a4 (val), a5 (val), a2 (val), u23 (ref)
                -- upvalues: u34 (upval), RunService (upval), finalize (val), u42 (upval)
                local v1
                local v2 = tick()

                while v2 < u15.EndTime do
                    if not a1 or u15.Cancelled then
                        break
                    end

                    v1 = u12(v2 - u15.StartTime, a3, a4 - a3, a5)

                    if a1 then
                        a1[a2] = v1
                    end

                    u23 = u34.Clamp(0, 1, (v2 - u15.StartTime) / a5)
                    RunService.RenderStepped:wait()

                    v2 = tick()
                end

                if u15.Cancelled == false and a1 then
                    finalize()
                end

                v1 = u42[a2] and u42[a2][a1]

                if v1 == u15 then
                    v1 = a2

                    if not u42[v1] then
                        u42[v1] = {}
                    end

                    local v3 = u42[v1]
                    v3[a1] = nil
                end
            end)
        end
    end

    function u15.GetFinal(a1) -- Line: 213; upvalues: a4 (val)
        return a4
    end

    function u15.GetPercentComplete(a1) -- Line: 217; upvalues: u23 (ref)
        return u23
    end

    function u15.IsFinished(a1) -- Line: 221; upvalues: u37 (ref)
        return u37
    end

    function u15:Finish() -- Line: 225; upvalues: u37 (ref), finalize (val)
        if not u37 then
            self:Cancel()
            finalize()
        end
    end

    function u15.Cancel(a1_2) -- Line: 232; upvalues: u15 (val), u37 (ref), a2 (val), a1 (val), u42 (upval)
        u15.Cancelled = true
        u37 = true
        local v1 = u42[a2] and u42[a2][a1]

        if v1 == u15 then
            v1 = a2

            if not u42[v1] then
                u42[v1] = {}
            end

            local v2 = u42[v1]
            v2[a1] = nil
        end
    end

    return u15
end

function u34.CancelTweens(a1) -- Line: 243
    for k, v in pairs(a1) do
        v:Finish()

        a1[k] = nil
    end
end

function u34.Signal() -- Line: 252
    local v1 = {}
    local BindableEvent = Instance.new("BindableEvent")
    local u4 = nil
    local u5 = nil

    function v1.fire(a1, ...) -- Line: 260; upvalues: u4 (ref), u5 (ref), BindableEvent (val)
        u4 = {...}
        u5 = select("#", ...)

        BindableEvent:Fire()
    end

    function v1.connect(a1, a2) -- Line: 266; upvalues: BindableEvent (val), u4 (ref), u5 (ref)
        if not a2 then
            error("connect(nil)", 2)
        end

        return BindableEvent.Event:connect(function() -- Line: 268; upvalues: a2 (val), u4 (upval), u5 (upval)
            local v1 = u5
            a2(unpack(u4, 1, v1))
        end)
    end

    function v1.wait(a1) -- Line: 273; upvalues: BindableEvent (val), u4 (ref), u5 (ref)
        BindableEvent.Event:wait()
        assert(u4, "Missing arg data, likely due to :TweenSize/Position corrupting threadrefs.")

        return unpack(u4, 1, u5)
    end

    return v1
end

function u34.DisconnectEvent(a1) -- Line: 282
    if a1 then
        a1:disconnect()
    end

    return nil
end

function u34.DisconnectEvents(a1) -- Line: 289
    if a1 and type(a1) == "table" then
        for k, v in pairs(a1) do
            v:disconnect()
        end
    end
end

function u34.Clamp(a1, a2, a3) -- Line: 299
    return (math.max(a1, (math.min(a2, a3))))
end

function u34.ClampVector2(a1, a2, a3) -- Line: 303; upvalues: u34 (val)
    return Vector2.new(u34.Clamp(a1.x, a2.x, a3.x), u34.Clamp(a1.y, a2.y, a3.y))
end

function u34.TweenPositionOrSet(a1, ...) -- Line: 307
    if a1:IsDescendantOf(game) then
        a1:TweenPositionInternal(...)
        return
    end

    a1.Position = select(1, ...)
end

function u34.ClampCanvasPosition(a1, a2) -- Line: 316; upvalues: u34 (val)
    local AbsoluteSize = a1.Parent and a1.Parent.AbsoluteSize or Vector2.new(0, 0)
    local v1 = Vector2.new(a1.CanvasSize.X.Scale * AbsoluteSize.X + a1.CanvasSize.X.Offset, a1.CanvasSize.Y.Scale * AbsoluteSize.Y + a1.CanvasSize.Y.Offset)

    return Vector2.new(u34.Clamp(0, v1.X - a1.AbsoluteWindowSize.X, a2.X), (u34.Clamp(0, v1.Y - a1.AbsoluteWindowSize.Y, a2.Y)))
end

function u34.Round(a1, a2) -- Line: 327
    local v1 = a2 or 1
    return math.floor((a1 + v1 / 2) / v1) * v1
end

function u34.ChompString(a1) -- Line: 335
    return (tostring(a1):gsub("^%s+", "")):gsub("%s+$", "")
end

function u34.SpaceNormalizeString(a1) -- Line: 340
    return ((tostring(a1):gsub("%s+", " ")):gsub("^%s+", "")):gsub("%s+$", "")
end

local function getDelimiterByLocale() -- Line: 344; upvalues: LocalizationService (val)
    local v1 = LocalizationService.RobloxLocaleId:lower()
    local v2 = {
        ["en-us"] = ",",
        ["zh-hk"] = "",
        ["zh-tw"] = "",
        ["nb-no"] = " ",
        ["es-es"] = " ",
        ["nl-nl"] = ".",
        ["it-it"] = ".",
        ["tr-tr"] = ".",
        ["ru-ru"] = " ",
        ["fi-fi"] = " ",
        ["da-dk"] = ".",
        ["de-de"] = ".",
        ["fr-fr"] = " ",
        ["pt-br"] = ".",
        ["pt-pt"] = ".",
        ["pl-pl"] = " ",
        ["sv-se"] = " ",
    }

    if v2[v1] then
        return v2[v1]
    end

    return ","
end

function u34.FormatNumberString(a1) -- Line: 375; upvalues: getDelimiterByLocale (val), u34 (val)
    local v1, v2
    local v3 = getDelimiterByLocale()
    local v4 = u34.ChompString(a1)
    local v5 = string.format("%%1%s%%2", v3)

    repeat
        v1, v2 = string.gsub(v4, "^(-?%d+)(%d%d%d)", v5)
        v4 = v1
    until v2 == 0

    return v4
end

function u34.PrettyPrint(a1) -- Line: 391; upvalues: u34 (val)
    if type(a1) ~= "table" then
        if type(a1) == "string" then
            return "'" .. a1 .. "'"
        end

        return (tostring(a1))
    end

    local v1 = "{"

    for k, v in pairs(a1) do
        v1 = not (v1 ~= "{") and v1 or v1 .. ", "

        if type(k) == "string" then
            v1 = v1 .. k .. " = "
        elseif type(k) ~= "number" then
            v1 = v1 .. "[" .. k .. "] = "
        end

        v1 = v1 .. u34.PrettyPrint(v)
    end

    return v1 .. "}"
end

local function SCurveTranform(a1, a2, a3) -- Line: 415; upvalues: u34 (val)
    local v1 = a2 or 0.35
    local v2 = a3 or 0.8
    local v3 = u34.Clamp(-1, 1, a1)

    if v3 >= 0 then
        return v1 * v3 / (v1 - v3 + 1)
    end

    return -(v2 * -v3 / (v2 + v3 + 1))
end

local function toSCurveSpace(a1, a2) -- Line: 425
    local v1 = a2 or 0.1
    return (1 + v1) * (math.abs(a1) * 2 - 1) - v1
end

local function fromSCurveSpace(a1) -- Line: 430
    return a1 / 2 + 0.5
end

function u34.GamepadLinearToCurve(a1, a2, a3, a4) -- Line: 434; upvalues: u34 (val)
    local function onAxis(a1) -- Line: 435; upvalues: a2 (val), u34 (upval)
        local v1 = if not (a1 < 0) then 1 else -1
        local v2 = math.abs(a1)
        local v3 = a2 or 0.1
        local v4 = (1 + v3) * (math.abs(v2) * 2 - 1) - v3
        v2 = 0.35
        v3 = 0.8
        v4 = u34.Clamp(-1, 1, v4)

        return u34.Clamp(-1, 1, ((if not (v4 >= 0) then -(v3 * -v4 / (v3 + v4 + 1)) else v2 * v4 / (v2 - v4 + 1)) / 2 + 0.5) * v1)
    end

    local new = Vector2.new
    local x = a1.x
    local v1 = if not (x < 0) then 1 else -1
    local v2 = math.abs(x)
    local v3 = a2 or 0.1
    local v4 = (1 + v3) * (math.abs(v2) * 2 - 1) - v3
    v2 = 0.35
    v3 = 0.8
    v4 = u34.Clamp(-1, 1, v4)

    return new(u34.Clamp(-1, 1, ((if not (v4 >= 0) then -(v3 * -v4 / (v3 + v4 + 1)) else v2 * v4 / (v2 - v4 + 1)) / 2 + 0.5) * v1), onAxis(a1.y))
end

function u34.IsFastFlagEnabled(a1) -- Line: 444
    local success, err = pcall(function() -- Line: 445; upvalues: a1 (val)
        return settings():GetFFlag(a1)
    end)
    return success and err
end

function u34.GetFastVariable(a1) -- Line: 452
    local success, err = pcall(function() -- Line: 453; upvalues: a1 (val)
        return settings():GetFVariable(a1)
    end)
    return success and err
end

local function getLocalPlayer() -- Line: 460; upvalues: Players (val)
    while Players.LocalPlayer == nil do
        wait()
    end

    return Players.LocalPlayer
end

function u34.IsFeatureNonZero(a1) -- Line: 467; upvalues: u34 (val)
    return (tonumber((u34.GetFastVariable(a1))) or 0) ~= 0
end

function u34.IsFeatureRolledOut(a1) -- Line: 471; upvalues: Players (val), u34 (val)
    while Players.LocalPlayer == nil do
        wait()
    end

    return Players.LocalPlayer.UserId % 100 < (tonumber((u34.GetFastVariable(a1))) or 0)
end

function u34.ExponentialRepeat(a1, a2, a3) -- Line: 476
    local v1 = 1

    while v1 <= (a3 or 6) do
        if not a1() then
            break
        end

        if a2() then
            return
        end

        wait(v1 ^ 2)

        v1 = v1 + 1
    end
end

function u34.SplitString(a1, a2) -- Line: 490
    local v1 = {}

    if a1 and a2 then
        for i in string.gmatch(a1, "([^" .. a2 .. "]+)") do
            table.insert(v1, i)
        end
    end

    return v1
end

function findAssetsHelper(a1, a2, a3) -- Line: 501; upvalues: findAssetsHelper (val)
    if not a1 then
        return
    end

    if a1:IsA("CharacterMesh") then
        if 0 < a1.MeshId then
            table.insert(a2, a3 .. (tostring(a1.MeshId)))
        end

        if 0 < a1.BaseTextureId then
            table.insert(a2, a3 .. (tostring(a1.BaseTextureId)))
        end

        if 0 < a1.OverlayTextureId then
            table.insert(a2, a3 .. (tostring(a1.OverlayTextureId)))
        end
    elseif a1:IsA("FileMesh") then
        table.insert(a2, a1.MeshId)
        table.insert(a2, a1.TextureId)
    elseif a1:IsA("Decal") then
        table.insert(a2, a1.Texture)
    elseif a1:IsA("Pants") then
        table.insert(a2, a1.PantsTemplate)
    elseif a1:IsA("Shirt") then
        table.insert(a2, a1.ShirtTemplate)
    end

    for k, v in pairs(a1:GetChildren()) do
        findAssetsHelper(v, a2, a3)
    end
end

function u34.FindAssetsInModel(a1, a2) -- Line: 529; upvalues: findAssetsHelper (val)
    local v1 = {}
    findAssetsHelper(a1, v1, a2 or "https://assetgame.roblox.com/asset/?id=")

    return v1
end

function u34.ConvertFontSizeEnumToInt(a1) -- Line: 536
    return string.match(a1.Name, "%d+") or 10
end

function u34.Upper(a1) -- Line: 543; upvalues: u30 (ref)
    if u30 then
        return u30:Upper(a1)
    end

    return string.upper(a1)
end

function u34.SetSelectedCoreObject(a1) -- Line: 551; upvalues: GuiService (val)
    GuiService.SelectedCoreObject = a1
end

function u34.AddSelectionParent(a1, a2) -- Line: 555; upvalues: GuiService (val)
    GuiService:AddSelectionParent(a1, a2)
end

function u34.RemoveSelectionGroup(a1) -- Line: 559; upvalues: GuiService (val)
    GuiService:RemoveSelectionGroup(a1)
end

function u34.GetTextBounds(a1) -- Line: 563; upvalues: TextService (val)
    local v1 = false
    local v2 = nil

    if a1 then
        if a1.TextFits then
            return true, a1.TextBounds
        end

        if not a1.TextWrapped then
            v2 = TextService:GetTextSize(a1.Text, a1.TextSize, a1.Font, (Vector2.new(0, 0)))
            v1 = true
        end
    end

    return v1, v2
end

function u34.ResizeButtonWithText(a1, a2, a3, a4) -- Line: 589; upvalues: u34 (val)
    local v1 = false
    local v2, v3 = u34.GetTextBounds(a2)

    if v2 and a1.Size.X.Scale == 0 and a1.Size.Y.Scale == 0 then
        local v4 = Vector2.new(a1.Size.X.Offset, a1.Size.Y.Offset)
        local X = v4.X
        local Y = v4.Y

        if a3 and v4.X < v3.X + a3 * 2 then
            X = v3.X + a3 * 2
            v1 = true
        end

        if a4 and v4.Y < v3.Y + a4 * 2 then
            Y = v3.Y + a4 * 2
            v1 = true
        end

        if v1 then
            a1.Size = UDim2.new(0, X, 0, Y)
        end
    end

    return v1
end

function u34.ResizeButtonWithDynamicText(a1, a2, a3, a4, a5) -- Line: 616; upvalues: u34 (val)
    local v1 = u34.ResizeButtonWithText(a1, a2, a4, a5) or false
    local Text = a2.Text

    if a3 and #a3 > 0 then
        local v2 = #a3

        for i = 1, v2 do
            a2.Text = a3[i]
            v1 = u34.ResizeButtonWithText(a1, a2, a4, a5) or v1
        end
    end

    a2.Text = Text

    return v1
end

return u34