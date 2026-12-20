-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageSkin.Dealer
-- Decompile time: 14.68 ms

local Theme = require(script.Parent.Theme)
local Skin = require(script.Parent.Skin)
local v1 = {}
local u15 = Color3.fromRGB(55, 68, 64)

local function dotsIn(a1, a2) -- Line: 9
    for i, j in a2:GetDescendants() do
        if a1:isDots(j) then
            a1:dots(j)
        end
    end
end

local function group(a1, a2, a3) -- Line: 17; upvalues: Theme (val), dotsIn (val)
    a1:set(a2, "BackgroundColor3", a3 or Theme.tile)
    a1:set(a2, "BackgroundTransparency", 0)
    a1:flat(a2)
    dotsIn(a1, a2)
end

local function toggle(a1, a2, a3) -- Line: 24; upvalues: Skin (val), Theme (val)
    a1:label(a2, Enum.FontWeight.Bold, nil)
    a1:fit(a2, 0.5)

    local u26, u27 = a1:underline(
        a2,
        false,
        a3
            and function() -- Line: 27; upvalues: a3 (val), a2 (val)
                if a3.Parent and a2.Parent then
                    return math.max(0, (math.floor(a3.AbsolutePosition.Y + a3.AbsoluteSize.Y - (a2.AbsolutePosition.Y + a2.AbsoluteSize.Y) + 0.5)))
                        + 2
                end

                return 2
            end
            or nil
    )

    if u26 and a3 then
        a1:connect(
            a3:GetPropertyChangedSignal("AbsoluteSize"),
            function() -- Line: 36; upvalues: u27 (val)
                task.defer(u27)
            end
        )

        a1:connect(
            a2:GetPropertyChangedSignal("AbsolutePosition"),
            function() -- Line: 39; upvalues: u27 (val)
                task.defer(u27)
            end
        )
    end

    a1:map(
        a2,
        "TextColor3",
        function(a1) -- Line: 43; upvalues: Skin (upval), u26 (val), Theme (upval)
            local v1 = 0.45 < (Skin.brightness(a1))

            if u26 then
                u26.Visible = v1
            end

            return v1 and Theme.text or Theme.hint
        end
    )
end

local function top(a1, a2) -- Line: 52; upvalues: u15 (val), Theme (val), dotsIn (val), Skin (val), toggle (val)
    local btn, close, entry, tile, tile_2, tile_3, tile_4

    if not a2 then
        return
    end

    a1:flat(a2)

    local v1 = a1

    for i, j in a2:GetChildren() do
        if j:IsA("Frame") then
            if j.Name == "test" then
                tile = u15 or Theme.tile
                v1:set(j, "BackgroundColor3", tile)
                v1:set(j, "BackgroundTransparency", 0)
                v1:flat(j)
                dotsIn(v1, j)

                btn = j:FindFirstChild("btn")

                if btn then
                    v1:label(btn, Enum.FontWeight.Bold, Theme.text)
                    v1:upper(btn)
                    v1:fit(btn, 0.42, nil, (math.ceil(10 * (Skin.resolution()))))
                end
            elseif j.Name == "close" then
                tile_2 = Theme.tile
                v1:set(j, "BackgroundColor3", tile_2)
                v1:set(j, "BackgroundTransparency", 0)
                v1:flat(j)
                dotsIn(v1, j)

                close = j:FindFirstChild("close")

                if close then
                    v1:closeX(close)
                end
            elseif j.Name ~= "search" then
                tile_4 = Theme.tile
                v1:set(j, "BackgroundColor3", tile_4)
                v1:set(j, "BackgroundTransparency", 0)
                v1:flat(j)
                dotsIn(v1, j)

                for k, n in j:GetChildren() do
                    if n:IsA("TextButton") then
                        toggle(v1, n, j)
                    elseif n:IsA("ImageButton") and n.Name == "close" then
                        v1:closeX(n)
                    end
                end
            else
                tile_3 = Theme.tile
                v1:set(j, "BackgroundColor3", tile_3)
                v1:set(j, "BackgroundTransparency", 0)
                v1:flat(j)
                dotsIn(v1, j)

                entry = j:FindFirstChild("entry")

                if entry then
                    v1:label(entry, Enum.FontWeight.Medium, Theme.text)
                    v1:set(entry, "PlaceholderColor3", Theme.hint)
                end
            end
        end
    end
end

local function card(a1, a2) -- Line: 94; upvalues: Theme (val), Skin (val)
    if not a2:IsA("TextButton") then
        return
    end

    local Frame = a2:FindFirstChild("Frame")

    if Frame and Frame:FindFirstChild("ModuleName") then
        local Bold, Bold_2, Medium, panel, text
        a1:set(a2, "BackgroundColor3", Theme.tile)
        a1:set(a2, "BackgroundTransparency", 0)
        a1:flat(a2)
        a1:set(Frame, "BackgroundTransparency", 1)
        a1:flat(Frame)

        for i, j in Frame:GetChildren() do
            if j.Name == "ModuleName" then
                Bold = Enum.FontWeight.Bold
                text = Theme.text

                a1:label(j, Bold, text)
            elseif j.Name == "Price" then
                Medium = Enum.FontWeight.Medium
                a1:label(j, Medium, nil)
                a1:commas(j)
            elseif Skin.isText(j) then
                Bold_2 = Enum.FontWeight.Bold
                a1:label(j, Bold_2, nil)
            end
        end

        local v1 = a1

        for k, n in a2:GetChildren() do
            if n.Name ~= "BG" then
                if n.Name ~= "inspect" then
                    if n.Name == "owns" then
                        v1:flat(n)
                    end
                elseif n:IsA("GuiButton") then
                    panel = Theme.panel
                    v1:tile(n, panel)
                elseif n.Name == "owns" then
                    v1:flat(n)
                end
            elseif v1:isDots(n) then
                v1:dots(n)
            elseif n.Name ~= "inspect" then
                if n.Name == "owns" then
                    v1:flat(n)
                end
            elseif n:IsA("GuiButton") then
                panel = Theme.panel
                v1:tile(n, panel)
            elseif n.Name == "owns" then
                v1:flat(n)
            end
        end
    end
end

local function nav(a1, a2) -- Line: 128; upvalues: Theme (val), dotsIn (val), toggle (val), Skin (val)
    local Bold, tile

    if not a2 then
        return
    end

    a1:set(a2, "BackgroundTransparency", 1)
    a1:flat(a2)

    local v1 = a1

    for i, j in a2:GetChildren() do
        if j:IsA("Frame") then
            tile = Theme.tile
            v1:set(j, "BackgroundColor3", tile)
            v1:set(j, "BackgroundTransparency", 0)
            v1:flat(j)
            dotsIn(v1, j)

            for k, n in j:GetChildren() do
                if n:IsA("TextButton") then
                    toggle(v1, n, j)
                elseif Skin.isText(n) then
                    Bold = Enum.FontWeight.Bold
                    v1:label(n, Bold, nil)
                end
            end
        end
    end
end

local function filters(a1, a2) -- Line: 148; upvalues: Theme (val)
    local v1
    local NationEraFilter = a2:FindFirstChild("NationEraFilter")

    if NationEraFilter then
        local Chevron, v2
        a1:flat(NationEraFilter)

        for i, j in {"Nation", "Era"} do
            v2 = NationEraFilter:FindFirstChild(j)

            if v2 then
                a1:lift(v2)
                a1:label(v2, Enum.FontWeight.Medium, Theme.text)

                Chevron = v2:FindFirstChild("Chevron")

                if Chevron then
                    a1:label(Chevron, Enum.FontWeight.Bold, Theme.hint)
                end
            end
        end
    end

    local v3 = {"NationOptions", "EraOptions"}
    local v4 = nil
    local v5 = nil

    for k, n in v3, v4, v5 do
        v1 = a2:FindFirstChild(n)

        if v1 then
            a1:set(v1, "BackgroundColor3", Theme.panel)
            a1:set(v1, "BackgroundTransparency", 0)
            a1:flat(v1)

            if v1:IsA("ScrollingFrame") then
                a1:set(v1, "ScrollBarImageColor3", Theme.hint)
            end

            a1:kids(
                v1,
                function(a1_2) -- Line: 173; upvalues: a1 (val)
                    if a1_2:IsA("GuiButton") then
                        a1:input(a1_2)
                    end
                end
            )
        end
    end
end

function v1.apply(a1, a2) -- Line: 182; upvalues: Theme (val), top (val), nav (val), filters (val), card (val)
    local v1
    local dealer = a2:FindFirstChild("dealer")
    local BG = dealer and dealer:FindFirstChild("BG")
    local v2 = BG and BG:FindFirstChild("Frame")

    if not v2 then
        return
    end

    a1:set(BG, "BackgroundColor3", Theme.base)
    a1:set(BG, "BackgroundTransparency", 0)
    top(a1, v2:FindFirstChild("top"))
    nav(a1, v2:FindFirstChild("Navigation"))
    filters(a1, v2)

    local Path = v2:FindFirstChild("Path")
    local NationEraFilter = v2:FindFirstChild("NationEraFilter")

    if Path and NationEraFilter then
        local u61 = {y = 0}
        a1:offset(
            Path,
            "Position",
            function() -- Line: 198; upvalues: u61 (val)
                return UDim2.fromOffset(0, u61.y)
            end
        )

        a1:map(
            Path,
            "Size",
            function(a1) -- Line: 201; upvalues: u61 (val)
                return a1 - UDim2.fromOffset(0, u61.y)
            end
        )

        local function clearFilter() -- Line: 204; upvalues: Path (val), NationEraFilter (val), u61 (val), a1 (val)
            if Path.Parent and NationEraFilter.Parent then
                local v1 = 0

                if NationEraFilter.Visible then
                    v1 = math.max(0, (math.ceil(NationEraFilter.AbsolutePosition.Y + NationEraFilter.AbsoluteSize.Y - (Path.AbsolutePosition.Y - u61.y) + 4)))
                end

                if v1 ~= u61.y then
                    u61.y = v1
                    a1:refresh(Path, "Position")
                    a1:refresh(Path, "Size")
                end
            end
        end

        task.defer(clearFilter)

        a1:connect(
            v2:GetPropertyChangedSignal("AbsoluteSize"),
            function() -- Line: 221; upvalues: clearFilter (val)
                task.defer(clearFilter)
            end
        )

        a1:connect(
            NationEraFilter:GetPropertyChangedSignal("Visible"),
            function() -- Line: 224; upvalues: clearFilter (val)
                task.defer(clearFilter)
            end
        )
    end

    if Path then
        if Path:IsA("ScrollingFrame") then
            a1:set(Path, "ScrollBarImageColor3", Theme.hint)
        end

        a1:each(
            Path,
            function(a1_2) -- Line: 232; upvalues: card (upval), a1 (val), Theme (upval)
                if a1_2:IsA("TextButton") then
                    card(a1, a1_2)
                    return
                end

                if a1_2:IsA("Frame") and a1_2.Name == "divider" then
                    a1:set(a1_2, "BackgroundColor3", Theme.line)
                    a1:set(a1_2, "BackgroundTransparency", 0)
                    a1:flat(a1_2)

                    for i, j in a1_2:GetChildren() do
                        if j:IsA("UIGradient") then
                            a1:set(j, "Enabled", false)
                        end
                    end
                end
            end
        )
    end

    for i, j in {"folder", "stats", "Search", "FreeRow", "Packs"} do
        v1 = v2:FindFirstChild(j)

        if v1 then
            a1:each(
                v1,
                function(a1_2) -- Line: 250; upvalues: card (upval), a1 (val)
                    if a1_2:IsA("TextButton")
                        and a1_2:FindFirstChild("Frame")
                        and a1_2.Frame:FindFirstChild("ModuleName") then
                        card(a1, a1_2)
                        return
                    end

                    if not a1_2.Parent
                        or not a1_2.Parent:IsA("TextButton")
                        or not a1_2.Parent:FindFirstChild("Frame")
                        or not a1_2.Parent.Frame:FindFirstChild("ModuleName") then
                        a1:generic(a1_2)
                    end
                end
            )
        end
    end
end

function v1.roots(a1) -- Line: 261
    local dealer = a1:FindFirstChild("dealer")
    local BG = dealer and dealer:FindFirstChild("BG")

    return {dealer or false, BG and BG:FindFirstChild("Frame") or false}
end

return v1