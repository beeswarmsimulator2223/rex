-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.BattleSkin.Tabs
-- Decompile time: 10.74 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Theme = require(script.Parent.Theme)
local Skin = require(script.Parent.Skin)
local u15 = {}
local u16 = {}
u16[1] = (Color3.fromRGB(28, 31, 40))
u16[2] = Color3.fromRGB(54, 131, 143)
local u27 = {}
u27[1] = Color3.fromRGB(52, 81, 95)
local u50 = nil
local LightMode = ReplicatedStorage:FindFirstChild("LightMode")

if LightMode and LightMode:IsA("ModuleScript") then
    local success, err = pcall(require, LightMode)

    if success and type(err) == "table" then
        u50 = err
    end
end

local function listed(a1, a2) -- Line: 30; upvalues: Skin (val)
    if typeof(a1) ~= "Color3" then
        return false
    end

    for i, j in a2 do
        if Skin.near(a1, j) then
            return true
        end
    end

    return false
end

function u15.picked(a1) -- Line: 42; upvalues: listed (val), u16 (val)
    return (listed(a1, u16))
end

function u15.muted(a1) -- Line: 46; upvalues: listed (val), u27 (val)
    return (listed(a1, u27))
end

function u15.accent() -- Line: 50; upvalues: u50 (ref), Skin (val)
    if u50 and u50.defaultTheme then
        local success, err = pcall(u50.defaultTheme)

        if success and typeof(err) == "Color3" then
            return err
        end
    end

    return Skin.themeColor()
end

local function dark(a1) -- Line: 60; upvalues: Skin (val)
    local v1 = false

    if (Skin.brightness(a1)) < 0.3 then
        v1 = Skin.neutral(a1)
    end

    return v1
end

local function states(a1, a2) -- Line: 64; upvalues: Theme (val)
    if a1 == Enum.GuiState.Press then
        return a2:Lerp(Theme.black, 0.2)
    end

    if a1 == Enum.GuiState.Hover then
        return a2:Lerp(Theme.text, 0.12)
    end

    return a2
end

function u15.face(a1, a2) -- Line: 73; upvalues: u15 (val), states (val), Theme (val), Skin (val)
    if u15.picked(a2) then
        return states(a1, u15.accent())
    end

    if u15.muted(a2) then
        return states(a1, (u15.accent()):Lerp(Theme.black, 0.55))
    end

    local v1 = false

    if (Skin.brightness(a2)) < 0.3 then
        v1 = Skin.neutral(a2)
    end

    if not v1 then
        if a1 == Enum.GuiState.Press then
            return a2:Lerp(Theme.black, 0.2)
        end

        return a2
    end

    if a1 == Enum.GuiState.Press then
        return Theme.raisedPress
    end

    if a1 == Enum.GuiState.Hover then
        return Theme.raisedHover
    end

    return Theme.raised
end

function u15.keep(a1, a2) -- Line: 94; upvalues: Theme (val)
    if a1 == Enum.GuiState.Press then
        return a2:Lerp(Theme.black, 0.2)
    end

    if a1 == Enum.GuiState.Hover then
        return a2:Lerp(Theme.text, 0.1)
    end

    return a2
end

local u65 = {"Enabled", "Color", "Transparency", "Rotation", "Offset"}

function u15.press(a1, a2, a3) -- Line: 105; upvalues: u15 (val), u65 (val)
    if a2 and a2:IsA("GuiButton") and not a2:FindFirstChild("SkinLip") then
        local UIGradient = a2:FindFirstChildOfClass("UIGradient")
        a1:lift(a2, u15.keep, a3)

        if UIGradient then
            for i, j in u65 do
                a1:map(
                    UIGradient,
                    j,
                    function(a1) -- Line: 113
                        return a1
                    end
                )
            end
        end
    end
end

function u15.tab(a1, a2) -- Line: 120; upvalues: u15 (val), Skin (val)
    if a2 and a2:IsA("GuiButton") and not a2:FindFirstChild("SkinLip") then
        local u13 = a2:IsA("TextButton")
        local u14 = false

        local function reink() -- Line: 126; upvalues: u14 (ref), u13 (val), a2 (val), a1 (val)
            if not u14 and u13 then
                u14 = true
                task.defer(function() -- Line: 131; upvalues: u14 (upval), a2 (upval), a1 (upval)
                    u14 = false

                    if a2.Parent then
                        a1:refresh(a2, "TextColor3")
                    end
                end)
            end
        end

        a1:lift(
            a2,
            function(a1_2, a2_2) -- Line: 138; upvalues: u14 (ref), u13 (val), a2 (val), a1 (val), u15 (upval)
                if not u14 and u13 then
                    u14 = true
                    task.defer(function() -- Line: 131; upvalues: u14 (upval), a2 (upval), a1 (upval)
                        u14 = false

                        if a2.Parent then
                            a1:refresh(a2, "TextColor3")
                        end
                    end)
                end

                return u15.face(a1_2, a2_2)
            end
        )

        if u13 then
            a1:map(
                a2,
                "TextColor3",
                function(a1_2) -- Line: 143; upvalues: u15 (upval), a1 (val), a2 (val), Skin (upval)
                    if u15.picked(a1:legacyOf(a2, "BackgroundColor3")) then
                        return Skin.inkFor(Skin.themeColor())
                    end

                    return a1_2
                end
            )
        end
    end
end

function u15.row(a1, a2) -- Line: 152; upvalues: u15 (val)
    if not a2 then
        return
    end

    a1:kids(
        a2,
        function(a1_2) -- Line: 156; upvalues: u15 (upval), a1 (val)
            u15.tab(a1, a1_2)
        end
    )
end

return u15