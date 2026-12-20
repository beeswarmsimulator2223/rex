-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageSkin.Loadout
-- Decompile time: 15.34 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Theme = require(script.Parent.Theme)
local Skin = require(script.Parent.Skin)
local v1 = {}
local u21 = {
    "loadoutopts",
    "loadoutoptsnormal",
    "loadoutopts_mobile",
    "loadouttooltip",
    "loadoutfocus",
    "loadoutfocus_",
    "presets",
}

local function themeColor() -- Line: 12; upvalues: ReplicatedStorage (val), Theme (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME.Value or Theme.accent
end

local function near(a1, a2) -- Line: 17
    local v1 = false

    if (math.abs(a1.R - a2.R)) < 0.03 then
        v1 = false

        if (math.abs(a1.G - a2.G)) < 0.03 then
            v1 = (math.abs(a1.B - a2.B)) < 0.03
        end
    end

    return v1
end

local function danger(a1, a2) -- Line: 21; upvalues: Theme (val)
    local text_2

    if not a2 then
        return
    end

    a1:set(a2, "BackgroundColor3", Theme.danger)
    a1:set(a2, "BackgroundTransparency", 0)
    a1:flat(a2)

    if a2:IsA("TextButton") then
        a1:label(a2, Enum.FontWeight.Bold, Theme.text)
    end

    for i, j in a2:GetChildren() do
        if j:IsA("ImageLabel") then
            text_2 = Theme.text
            a1:set(j, "ImageColor3", text_2)
        end
    end
end

local function chip(a1, a2) -- Line: 38; upvalues: Theme (val), Skin (val), near (val)
    if a2:IsA("TextButton") and a2.Name ~= "template" and a2.Name ~= "create" then
        a1:surface(a2)
        a1:flat(a2)

        local u22 = a1:outline(a2, Theme.accent, 2)
        local id = a2:FindFirstChild("id", true)

        a1:label(id, Enum.FontWeight.Bold, nil)

        a1:map(
            a2,
            "BackgroundColor3",
            function(a1_2)
                -- Line: 47
                -- upvalues: Skin (upval), near (upval), u22 (val), id (val), a1 (val), Theme (upval)
                local v1 = Skin.isTheme(a1_2, near)

                if u22 then
                    u22.Enabled = v1
                end

                if id then
                    a1:set(id, "TextColor3", v1 and Theme.text or Theme.text2)
                end

                return Theme.tile
            end
        )
    end
end

local function row(a1, a2) -- Line: 59; upvalues: Skin (val), near (val), Theme (val)
    if a2:IsA("TextButton") and a2.Name ~= "template" then
        local Bold
        a1:flat(a2)

        a1:map(
            a2,
            "BackgroundColor3",
            function(a1) -- Line: 64; upvalues: Skin (upval), near (upval), Theme (upval)
                return Skin.isTheme(a1, near) and Theme.second or Theme.tile
            end
        )

        a1:autoFade(a2)

        for i, j in a2:GetChildren() do
            if j:IsA("TextLabel") then
                Bold = Enum.FontWeight.Bold
                a1:label(j, Bold, nil)
            end
        end
    end
end

local function presets(a1, a2) -- Line: 75; upvalues: Theme (val), chip (val), danger (val)
    if not a2 then
        return
    end

    a1:panel(a2, Theme.panel, Theme.glass)

    local list = a2:FindFirstChild("list")
    local UIListLayout = list

    if UIListLayout then
        UIListLayout = list:FindFirstChildOfClass("UIListLayout")
    end

    if list then
        local create = list:FindFirstChild("create")

        if create then
            a1:button(create, Theme.second, Theme.text)
        end

        local Frame = list:FindFirstChild("Frame")

        if Frame and Frame:IsA("Frame") then
            a1:set(Frame, "Size", (UDim2.new(0, 4, 1, 0)))

            local function hasChips() -- Line: 90; upvalues: list (val)
                for i, j in list:GetChildren() do
                    if j:IsA("TextButton")
                        and j.Name ~= "template"
                        and j.Name ~= "create"
                        and j.Visible then
                        return true
                    end
                end

                return false
            end

            a1:map(
                Frame,
                "Visible",
                function(a1) -- Line: 98; upvalues: hasChips (val)
                    return a1 and hasChips()
                end
            )

            local function recheck() -- Line: 101; upvalues: a1 (val), Frame (val)
                task.defer(function() -- Line: 102; upvalues: a1 (upval), Frame (upval)
                    a1:refresh(Frame, "Visible")
                end)
            end

            a1:connect(list.ChildAdded, recheck)
            a1:connect(list.ChildRemoved, recheck)
        end

        a1:kids(
            list,
            function(a1_2) -- Line: 109; upvalues: chip (upval), a1 (val)
                chip(a1, a1_2)
            end
        )
    end

    danger(a1, a2:FindFirstChild("delete"))

    if list and UIListLayout then
        local UIPadding = a2:FindFirstChildOfClass("UIPadding")

        local function fit() -- Line: 116; upvalues: a2 (val), list (val), a1 (val)
            if a2.Parent and list.Parent then
                a1:refresh(a2, "Size")
            end
        end

        a1:map(
            a2,
            "Size",
            function(a1) -- Line: 122; upvalues: a2 (val), UIPadding (val), UIListLayout (val)
                local Parent = a2.Parent

                if Parent and Parent:IsA("GuiBase2d") then
                    local v1 = a1.X.Scale * Parent.AbsoluteSize.X + a1.X.Offset
                    local v2 = 0

                    if UIPadding then
                        v2 = UIPadding.PaddingLeft.Offset + UIPadding.PaddingRight.Offset
                            + (UIPadding.PaddingLeft.Scale + UIPadding.PaddingRight.Scale)
                                * v1
                    end

                    local v3 = math.ceil(UIListLayout.AbsoluteContentSize.X + v2)

                    if not (v3 <= v2) and not (v1 <= v3) then
                        return UDim2.new(0, v3, a1.Y.Scale, a1.Y.Offset)
                    end

                    return a1
                end

                return a1
            end
        )

        a1:connect(
            UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"),
            function() -- Line: 138; upvalues: fit (val)
                task.defer(fit)
            end
        )

        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            a1:connect(
                CurrentCamera:GetPropertyChangedSignal("ViewportSize"),
                function() -- Line: 143; upvalues: fit (val)
                    task.defer(fit)
                end
            )
        end
    end
end

local function picker(a1, a2, a3) -- Line: 150; upvalues: Theme (val), row (val), danger (val)
    if not a2 then
        return
    end

    a1:panel(a2, Theme.panel, Theme.glass, a3)

    local list = a2:FindFirstChild("list")

    if list then
        a1:kids(
            list,
            function(a1_2) -- Line: 157; upvalues: row (upval), a1 (val)
                row(a1, a1_2)
            end
        )
    end

    local close = a2:FindFirstChild("close")

    if close then
        a1:closeX(close)
    end

    danger(a1, a2:FindFirstChild("delete"))

    local lbl = a2:FindFirstChild("lbl")

    if lbl then
        a1:label(lbl, Enum.FontWeight.Bold, Theme.text)
    end
end

local function node(a1, a2) -- Line: 172
    if a2:IsA("GuiButton") and a2.Name:match("^pylon_") then
        for i, j in a2:GetChildren() do
            if j:IsA("UIStroke") or j.ClassName == "UIShadow" then
                a1:set(j, "Enabled", false)
            elseif j:IsA("UICorner") then
                a1:square(j)
            end
        end
    end
end

local function blocked(a1) -- Line: 187
    if not _G.infoopen
        and not _G.changelogsopen
        and not _G.randomizeopen
        and not _G.showing1
        and not _G.showing2
        and not _G.showing3
        and not _G.gunlistshowing then
        local v1

        for i, j in {"Garage", "TopBar"} do
            v1 = a1:FindFirstChild(j)

            if v1 and not v1.Enabled then
                return true
            end
        end

        for k, n in {"HelpGui", "changelogs", "GarageTutorial"} do
            v1 = a1:FindFirstChild(n)

            if v1 and v1.Enabled then
                return true
            end
        end

        local Tutorial = a1:FindFirstChild("Tutorial")

        if Tutorial and Tutorial.Enabled then
            for m, i5 in Tutorial:GetChildren() do
                if i5:IsA("GuiObject") and i5.Visible then
                    return true
                end
            end
        end

        local dealer = a1:FindFirstChild("dealer")
        local BG = dealer and dealer:FindFirstChild("BG")

        if dealer and dealer.Enabled and BG and BG.Visible then
            return true
        end

        return false
    end

    return true
end

function v1.apply(a1, a2)
    -- Line: 219
    -- upvalues: blocked (val), RunService (val), presets (val), picker (val), u21 (val), node (val)
    local v1
    local loadout = a2:FindFirstChild("loadout")

    if not loadout then
        return
    end

    a1.fadeOn = true
    local u9 = blocked(a2)

    a1:map(
        loadout,
        "Enabled",
        function(a1) -- Line: 226; upvalues: blocked (upval), a2 (val)
            return a1 and not blocked(a2)
        end
    )

    a1:connect(
        RunService.Heartbeat,
        function() -- Line: 229; upvalues: blocked (upval), a2 (val), u9 (ref), a1 (val), loadout (val)
            local v1 = blocked(a2)

            if v1 ~= u9 then
                u9 = v1
                a1:refresh(loadout, "Enabled")
            end
        end
    )

    presets(a1, loadout:FindFirstChild("presets"))

    local v2 = {"loadoutopts", "loadouttooltip"}
    local v3 = nil
    local v4 = nil

    for i, j in v2, v3, v4 do
        picker(a1, loadout:FindFirstChild(j), j == "loadouttooltip")
    end

    local u41 = {}

    for k, n in u21 do
        v1 = loadout:FindFirstChild(n)

        if v1 and v1:IsA("GuiObject") then
            table.insert(u41, v1)
        end
    end

    local function popupOpen() -- Line: 248; upvalues: u41 (val)
        for i, j in u41 do
            if j.Visible then
                return true
            end
        end

        return false
    end

    a1:map(
        loadout,
        "DisplayOrder",
        function(a1) -- Line: 256; upvalues: u41 (val)
            for i, j in u41 do
                if j.Visible then
                    return a1 or 8
                end
            end

            return 8
        end
    )

    for m, i5 in u41 do
        a1:connect(
            i5:GetPropertyChangedSignal("Visible"),
            function() -- Line: 260; upvalues: a1 (val), loadout (val)
                a1:refresh(loadout, "DisplayOrder")
            end
        )
    end

    local buttons = loadout:FindFirstChild("buttons")

    if buttons then
        a1:kids(
            buttons,
            function(a1_2) -- Line: 266; upvalues: node (upval), a1 (val)
                node(a1, a1_2)
            end
        )
    end
end

function v1.roots(a1) -- Line: 272
    return {a1:FindFirstChild("loadout") or false}
end

return v1