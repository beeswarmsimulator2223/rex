-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.BattleSkin.Spawn
-- Decompile time: 14.94 ms

local Theme = require(script.Parent.Theme)
local Skin = require(script.Parent.Skin)
local u10 = {}
local u11 = {left = true, right = true, more = true}
local u12 = {
    "bottom.return.return",
    "bottom.spawn.spawn",
    "bottom.spawn.spectate",
    "bottom.spawn.specnav.prev",
    "bottom.spawn.specnav.target",
    "bottom.spawn.specnav.next",
    "bottom.spawn.vk",
    "minimap.spawn.spawn",
    "mappreview.spawn.spawn",
}

local function dark(a1) -- Line: 20; upvalues: Skin (val)
    return Skin.neutral(a1) and (Skin.brightness(a1)) < 0.3
end

function u10.face(a1, a2) -- Line: 24; upvalues: Skin (val), Theme (val)
    local v1 = Skin.neutral(a2) and (Skin.brightness(a2)) < 0.3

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

function u10.tile(a1, a2) -- Line: 39; upvalues: Skin (val), u10 (val)
    if a2 and a2:IsA("GuiObject") and not a2:FindFirstChild("SkinLip") then
        if not a2:IsA("ScrollingFrame") and not (0.5 <= (Skin.legacy(a2, "BackgroundTransparency"))) then
            a1:lift(a2, u10.face, true)
        end
    end
end

function u10.card(a1, a2) -- Line: 49; upvalues: Theme (val), Skin (val)
    if a2 and a2:IsA("GuiObject") and not a2:FindFirstChild("SkinLip") then
        a1:sheen(a2, true, true)

        local u23, u24 = a1:band(a2, "SkinLip", false, Theme.lipAlpha)

        if u23.Parent and a2.Parent then
            u24(Skin.lipHeight(a2))
        end

        a1:connect(
            a2:GetPropertyChangedSignal("AbsoluteSize"),
            function() -- Line: 55; upvalues: u23 (val), a2 (val), u24 (val), Skin (upval)
                if u23.Parent and a2.Parent then
                    u24(Skin.lipHeight(a2))
                end
            end
        )
    end
end

function u10.bar(a1, a2) -- Line: 64; upvalues: u11 (val), u10 (val)
    if not a2 then
        return
    end

    a1:each(
        a2,
        function(a1_2) -- Line: 68; upvalues: u11 (upval), a2 (val), u10 (upval), a1 (val)
            local Parent = a1_2.Parent

            if a1_2:IsA("GuiButton")
                and Parent
                and u11[Parent.Name]
                and Parent.Parent == a2 then
                u10.tile(a1, a1_2)
            end
        end
    )
end

function u10.roots() -- Line: 78
    return {}
end

function u10.apply(a1, a2) -- Line: 82; upvalues: u10 (val), u12 (val)
    local spawn = a2:FindFirstChild("spawn")

    if not spawn then
        return
    end

    u10.bar(a1, spawn:FindFirstChild("top"))
    u10.bar(a1, spawn:FindFirstChild("bottom"))

    for i, j in u12 do
        u10.tile(a1, a1:find(spawn, j))
    end

    local reward = spawn:FindFirstChild("reward", true)
    u10.tile(a1, reward and reward:FindFirstChild("watch"))

    local sel = spawn:FindFirstChild("sel")

    if sel then
        a1:kids(
            sel,
            function(a1_2) -- Line: 96; upvalues: u10 (upval), a1 (val)
                if a1_2:IsA("GuiButton") and a1_2.Name:match("^slot%d$") then
                    u10.card(a1, a1_2)
                end
            end
        )
    end
end

return u10