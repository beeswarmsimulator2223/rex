-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageSkin.Inventory
-- Decompile time: 9.24 ms

local Skin = require(script.Parent.Skin)
local Tabs = require(script.Parent.Tabs)
local v1 = {}
local u11 = {"cratebuy"}
local u13 = {"options", "options2"}
local u16 = {"crates_extra", "bp_extra", "material_extra"}
local u20 = {"give", "receive", "amt"}
local u24 = {"back", "proceed"}

local function controls(a1, a2) -- Line: 12; upvalues: Tabs (val)
    if not a2 then
        return
    end

    a1:kids(
        a2,
        function(a1_2) -- Line: 16; upvalues: a1 (val), Tabs (upval)
            if not a1_2:IsA("TextBox") then
                if a1_2:IsA("GuiButton") then
                    Tabs.press(a1, a1_2, true)
                end

                return
            end

            if a1_2:FindFirstChild("SkinShade") then
                return
            end

            a1:recess(a1_2)
        end
    )
end

local function depth(a1, a2) -- Line: 27; upvalues: u16 (val), Tabs (val), u20 (val), u24 (val)
    local v1
    local items = a2:FindFirstChild("items")

    if items then
        local options
        local v2 = nil
        local v3 = nil

        for i, j in u16, v2, v3 do
            v1 = items:FindFirstChild(j)
            options = v1 and v1:FindFirstChild("options")

            if options then
                a1:kids(
                    options,
                    function(a1_2) -- Line: 16; upvalues: a1 (val), Tabs (upval)
                        if not a1_2:IsA("TextBox") then
                            if a1_2:IsA("GuiButton") then
                                Tabs.press(a1, a1_2, true)
                            end

                            return
                        end

                        if a1_2:FindFirstChild("SkinShade") then
                            return
                        end

                        a1:recess(a1_2)
                    end
                )
            end
        end

        a1:kids(
            a1:find(items, "pages.crates"),
            function(a1_2) -- Line: 35; upvalues: a1 (val), Tabs (upval)
                if a1_2:IsA("GuiObject") then
                    local u5 = a1
                    local frame = a1_2:FindFirstChild("frame")

                    if not frame then
                        return
                    end

                    u5:kids(
                        frame,
                        function(a1) -- Line: 16; upvalues: u5 (val), Tabs (upval)
                            if not a1:IsA("TextBox") then
                                if a1:IsA("GuiButton") then
                                    Tabs.press(u5, a1, true)
                                end

                                return
                            end

                            if a1:FindFirstChild("SkinShade") then
                                return
                            end

                            u5:recess(a1)
                        end
                    )
                end
            end
        )
    end

    local v4 = a1:find(a2, "cratebuy.bg")

    if v4 then
        for k, n in u20 do
            v1 = v4:FindFirstChild(n)

            if v1 and v1:IsA("GuiButton") and not v1:FindFirstChild("SkinLip") then
                a1:lift(v1, Tabs.face, true)
            end
        end

        for m, i5 in u24 do
            Tabs.press(a1, v4:FindFirstChild(i5), true)
        end
    end
end

local function crateCells(a1, a2) -- Line: 58
    local UIGridLayout = a2

    if UIGridLayout then
        UIGridLayout = a2:FindFirstChildOfClass("UIGridLayout")
    end

    if not UIGridLayout then
        return
    end

    local function shown() -- Line: 63; upvalues: a2 (val)
        local v1 = 0

        for i, j in a2:GetChildren() do
            if j:IsA("GuiObject") and j.Visible then
                v1 = v1 + 1
            end
        end

        return (math.max(v1, 1))
    end

    a1:map(
        UIGridLayout,
        "CellSize",
        function(a1) -- Line: 72; upvalues: shown (val)
            return UDim2.new(math.max(a1.X.Scale, (math.min(1 / shown(), 0.25)) - 0.0005), 0, a1.Y.Scale, a1.Y.Offset)
        end
    )

    local function refresh() -- Line: 76; upvalues: a1 (val), UIGridLayout (val)
        a1:refresh(UIGridLayout, "CellSize")
    end

    local function watch(a1_2) -- Line: 79; upvalues: a1 (val), refresh (val)
        if a1_2:IsA("GuiObject") then
            a1:connect(a1_2:GetPropertyChangedSignal("Visible"), refresh)
        end
    end

    for i, j in a2:GetChildren() do
        if j:IsA("GuiObject") then
            a1:connect(j:GetPropertyChangedSignal("Visible"), refresh)
        end
    end

    a1:connect(
        a2.ChildAdded,
        function(a1_2) -- Line: 87; upvalues: a1 (val), refresh (val), UIGridLayout (val)
            if a1_2:IsA("GuiObject") then
                a1:connect(a1_2:GetPropertyChangedSignal("Visible"), refresh)
            end

            a1:refresh(UIGridLayout, "CellSize")
        end
    )

    a1:connect(a2.ChildRemoved, refresh)
end

local function thin(a1) -- Line: 94
    local v1
    local Size = a1.Size

    if Size.X.Scale ~= 0 then
        v1 = false

        if Size.Y.Scale == 0 then
            v1 = Size.Y.Offset <= 3
        end
    else
        v1 = true

        if not (Size.X.Offset <= 3) then
            v1 = false

            if Size.Y.Scale == 0 then
                v1 = Size.Y.Offset <= 3
            end
        end
    end

    return v1
end

local function backdrop(a1, a2) -- Line: 99
    if a1 == a2 then
        return true
    end

    if a1.Parent == a2 and a1:IsA("GuiObject") then
        local Size = a1.Size
        local v1 = false

        if 0.99 <= Size.X.Scale then
            v1 = 0.99 <= Size.Y.Scale
        end

        return v1
    end

    return false
end

local function surface(a1) -- Line: 110; upvalues: Skin (val)
    if a1:IsA("GuiObject") and not a1:IsA("ViewportFrame") then
        if not (0.95 <= a1.BackgroundTransparency) then
            local v1
            local Size = a1.Size

            if Size.X.Scale ~= 0 then
                v1 = false

                if Size.Y.Scale == 0 then
                    v1 = Size.Y.Offset <= 3
                end
            else
                v1 = true

                if not (Size.X.Offset <= 3) then
                    v1 = false

                    if Size.Y.Scale == 0 then
                        v1 = Size.Y.Offset <= 3
                    end
                end
            end

            if not v1 then
                local BackgroundColor3 = a1.BackgroundColor3
                return Skin.neutral(BackgroundColor3)
                    and (Skin.brightness(BackgroundColor3)) < 0.45
            end
        end

        return false
    end

    return false
end

function v1.apply(a1, a2)
    -- Line: 121
    -- upvalues: u11 (val), u13 (val), Tabs (val), depth (val), crateCells (val), surface (val)
    local v1, v2
    local u6 = a1:find(a2, "Garage.InvFrame")

    if not u6 then
        return
    end

    a1.fadeOn = true
    local u8 = {}

    for i, j in u11 do
        v2 = u6:FindFirstChild(j)

        if v2 then
            table.insert(u8, v2)
        end
    end

    local u19 = {}

    for k, n in u13 do
        v1 = u6:FindFirstChild(n)

        if v1 then
            u19[v1] = true
            Tabs.row(a1, v1)
        end
    end

    depth(a1, u6)
    crateCells(a1, a1:find(u6, "items.pages.crates"))

    local function skipped(a1) -- Line: 144; upvalues: u6 (val), u19 (val), u8 (val)
        local v1

        if a1 == u6 then
            v1 = true
        elseif a1.Parent ~= u6 then
            v1 = false
        elseif a1:IsA("GuiObject") then
            local Size = a1.Size
            v1 = false

            if 0.99 <= Size.X.Scale then
                v1 = 0.99 <= Size.Y.Scale
            end
        else
            v1 = false
        end

        if not v1 and not u19[a1.Parent] then
            for i, j in u8 do
                if a1 ~= j and not a1:IsDescendantOf(j) then
                    continue
                end

                return true
            end

            return false
        end

        return true
    end

    a1:each(
        u6,
        function(a1_2) -- Line: 155; upvalues: skipped (val), a1 (val), surface (upval)
            if skipped(a1_2) then
                return
            end

            if a1_2:IsA("ImageLabel") then
                if a1:isDots(a1_2) then
                    a1:fade(a1_2, "ImageTransparency")
                end
            elseif a1_2:IsA("ImageButton") and a1:isDots(a1_2) then
                a1:fade(a1_2, "ImageTransparency")
            end

            if surface(a1_2) then
                a1:fade(a1_2, "BackgroundTransparency")
            end
        end
    )
end

function v1.roots(a1) -- Line: 168
    local Garage = a1:FindFirstChild("Garage")
    return {Garage or false, Garage and Garage:FindFirstChild("InvFrame") or false}
end

return v1