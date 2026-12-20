-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageSkin.Customise
-- Decompile time: 239.70 ms

local GuiService = game:GetService("GuiService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local UserInputService = game:GetService("UserInputService")
local Theme = require(script.Parent.Theme)
local Skin = require(script.Parent.Skin)
local PartCard = require(script.Parent.PartCard)
local DecorView = require(script.Parent.DecorView)
local v1 = {}
local u49 = setmetatable(
    {},
    {__mode = "k"}
)
local u54 = Color3.fromRGB(18, 18, 18)
local u59 = Color3.fromRGB(70, 70, 70)
local u65 = UDim2.new(0, 0, 1.7, 0)
local u71 = UDim2.new(1, 0, 0.3, 0)
local u72 = {"Nation", "Era", "Tier"}
local u81 = UDim2.new(0, 0, 0.025, 25)
local u82 = {"Owned", "Shop", "Unlockables"}
local u86 = {"increase", "extra"}
local u89 = {"Visible", "AnchorPoint", "Position", "Size", "BackgroundColor3"}
local u95 = {"Hulls", "Turrets", "Guns"}
local u99 = {Name = {0.6, 0.15, 0.62}, Brand = {0.75, 0.1, 0.85}, Code = {0.86, 0.1, 0.85}}
local brightness = Skin.brightness

local function round(a1) -- Line: 68
    return (math.floor(a1 + 0.5))
end

local function washAlpha(a1) -- Line: 72; upvalues: Skin (val)
    if typeof(a1) == "Color3" and not Skin.neutral(a1) then
        return (math.min(0.1 / ((math.max(a1.R, a1.G, a1.B)) - (math.min(a1.R, a1.G, a1.B))), 0.3))
    end

    return 0
end

local function rarityWash(a1, a2) -- Line: 80; upvalues: Skin (val)
    local washes = a1.washes or setmetatable(
        {},
        {__mode = "k"}
    )
    a1.washes = washes

    if a1.washes[a2] and a1.washes[a2].Parent == a2 then
        return
    end

    local u26 = a1:make(
        "Frame",
        {
            Name = "SkinRarity",
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            ZIndex = a2.ZIndex,
            Parent = a2,
        }
    )
    a1.washes[a2] = u26

    local function paint() -- Line: 94; upvalues: a1 (val), a2 (val), Skin (upval), u26 (val)
        local v1
        local v2 = a1:legacyOf(a2, "BackgroundColor3")
        u26.Visible = (if typeof(v2) ~= "Color3" then
            0
        else
            if not Skin.neutral(v2) then
                math.min(0.1 / ((math.max(v2.R, v2.G, v2.B)) - (math.min(v2.R, v2.G, v2.B))), 0.3)
            else
                0)
            > 0

        if v1 > 0 then
            a1:set(u26, "BackgroundColor3", v2)
        end

        a1:fade(u26, "BackgroundTransparency", 1 - v1)
    end

    paint()
    a1:connect(a2:GetPropertyChangedSignal("BackgroundColor3"), paint)
end

local function tab(a1, a2) -- Line: 107; upvalues: Theme (val), brightness (val), u59 (val)
    if not a2:IsA("ImageButton") then
        return
    end

    a1:set(a2, "ImageTransparency", 1)
    a1:set(a2, "BackgroundColor3", Theme.tile)
    a1:surface(a2)
    a1:flat(a2)

    local u31 = a1:underline(a2, false)
    a1:map(
        a2,
        "ImageColor3",
        function(a1) -- Line: 116; upvalues: u31 (val), brightness (upval)
            if u31 then
                u31.Visible = 0.2 < (brightness(a1))
            end

            return a1
        end
    )

    local lbl = a2:FindFirstChild("lbl")

    if lbl then
        a1:label(lbl, Enum.FontWeight.Bold, nil)
        a1:fit(lbl, 0.62)

        a1:map(
            lbl,
            "TextColor3",
            function(a1) -- Line: 126; upvalues: brightness (upval), Theme (upval), u59 (upval)
                local v1 = brightness(a1)

                if v1 > 0.95 then
                    return Theme.text
                end

                if v1 > 0.6 then
                    return Theme.hint
                end

                return u59
            end
        )
    end

    local BG = a2:FindFirstChild("BG")

    if BG and a1:isDots(BG) then
        a1:dots(BG)
    end
end

local function subtab(a1, a2) -- Line: 142; upvalues: brightness (val), Theme (val)
    if not a2 then
        return
    end

    a1:flat(a2)
    a1:label(a2, Enum.FontWeight.Bold, nil)
    a1:fit(a2, 0.5)

    a1:map(
        a2,
        "BackgroundColor3",
        function(a1) -- Line: 149; upvalues: brightness (upval), Theme (upval)
            return 0.5 < (brightness(a1)) and Theme.second or Theme.line
        end
    )

    a1:autoFade(a2)

    a1:map(
        a2,
        "TextColor3",
        function() -- Line: 153; upvalues: brightness (upval), a1 (val), a2 (val), Theme (upval)
            return 0.5 < (brightness(a1:legacyOf(a2, "BackgroundColor3"))) and Theme.text
                or Theme.text2
        end
    )

    a1:connect(
        a2:GetPropertyChangedSignal("BackgroundColor3"),
        function() -- Line: 156; upvalues: a1 (val), a2 (val)
            a1:refresh(a2, "TextColor3")
        end
    )

    local BG = a2:FindFirstChild("BG")

    if BG and a1:isDots(BG) then
        a1:dots(BG)
    end
end

local function meta(a1, a2) -- Line: 165; upvalues: Theme (val), Skin (val)
    local Bold, Bold_2, Bold_3, Line, Medium, italic, text, text2
    a1:set(a2, "BackgroundTransparency", 1)
    a1:flat(a2)

    local v1 = a1

    for i, j in a2:GetChildren() do
        if j.Name == "ModuleName" then
            Bold = Enum.FontWeight.Bold
            text = Theme.text

            v1:label(j, Bold, text)

            italic = Theme.italic
            v1:set(j, "FontFace", italic)
            v1:fit(j, 0.62)
        elseif j.Name == "Rarity" or j.Name == "Price" then
            Bold_3 = Enum.FontWeight.Bold
            v1:label(j, Bold_3, nil)
            v1:fit(j, 0.85)

            if j.Name == "Price" then
                v1:commas(j)
            end
        elseif j.Name == "Tier" then
            Medium = Enum.FontWeight.Medium
            text2 = Theme.text2

            v1:label(j, Medium, text2)
            v1:fit(j, 0.85)
        elseif j:IsA("Frame") then
            v1:set(j, "BackgroundTransparency", 1)

            Line = j:FindFirstChild("Line")

            if Line then
                v1:set(Line, "BackgroundColor3", Theme.line)
            end
        elseif Skin.isText(j) then
            Bold_2 = Enum.FontWeight.Bold
            v1:label(j, Bold_2, nil)
        end
    end
end

local function quiet(a1, a2) -- Line: 194; upvalues: u65 (val), u71 (val)
    local Frame = a2:FindFirstChild("Frame")
    local LocalScript = Frame and Frame:FindFirstChildOfClass("LocalScript")

    if not LocalScript then
        return
    end

    a1:set(LocalScript, "Enabled", false)

    if Frame.Position ~= u65 then
        Frame.Position = u65
    end

    local FrameBottom = a2:FindFirstChild("FrameBottom")

    if FrameBottom and FrameBottom.Size ~= u71 then
        FrameBottom.Size = u71
    end
end

local function card(a1, a2, a3)
    -- Line: 210
    -- upvalues: quiet (val), Theme (val), rarityWash (val), u54 (val), meta (val), Skin (val)
    if a2:IsA("GuiButton") and a2.Name ~= "template" and a2.Name ~= "Template" then
        local Bold, Bold_2, Medium, italic, panel, sized, text, text2
        quiet(a1, a2)

        if a2:IsA("TextButton") then
            a1:set(a2, "BackgroundColor3", Theme.tile)
            a1:surface(a2)

            if a3 then
                rarityWash(a1, a2)
            end
        end

        a1:flat(a2)

        local Frame = a2:FindFirstChild("Frame")
        local ModuleName = Frame

        if ModuleName then
            ModuleName = Frame:FindFirstChild("ModuleName")
        end

        for i, j in a2:GetChildren() do
            if j:IsA("ViewportFrame") then
                a1:flat(j)

                if j.Size.Y.Scale < 0.95 then
                    a1:set(j, "BackgroundColor3", u54)
                    a1:surface(j)

                    if ModuleName then
                        a1:map(
                            j,
                            "Size",
                            function(a1) -- Line: 232; upvalues: a2 (val), ModuleName (val)
                                local Y = a2.AbsoluteSize.Y

                                if not (Y <= 0) and a1.Y.Offset == 0 then
                                    local v1 = (ModuleName.AbsolutePosition.Y
                                        - a2.AbsolutePosition.Y
                                        - 2)
                                        / Y

                                    if not (v1 <= 0.2) and not (a1.Y.Scale <= v1) then
                                        return UDim2.new(a1.X.Scale, a1.X.Offset, v1, 0)
                                    end

                                    return a1
                                end

                                return a1
                            end
                        )

                        task.defer(function() -- Line: 244; upvalues: a1 (val), j (val)
                            a1:refresh(j, "Size")
                        end)

                        sized = a1.sized or setmetatable(
                            {},
                            {__mode = "k"}
                        )
                        a1.sized = sized

                        if not a1.sized[a2] then
                            a1.sized[a2] = true
                            a1:connect(
                                a2:GetPropertyChangedSignal("AbsoluteSize"),
                                function() -- Line: 243; upvalues: a1 (val), j (val)
                                    task.defer(function() -- Line: 244; upvalues: a1 (upval), j (upval)
                                        a1:refresh(j, "Size")
                                    end)
                                end
                            )
                        end
                    end
                end
            elseif j.Name ~= "Frame" then
                if j.Name == "FrameBottom" then
                    a1:set(j, "BackgroundTransparency", 1)
                    a1:flat(j)
                elseif j.Name ~= "inspect" then
                    if Skin.isText(j) then
                        if j.Name == "name" then
                            Bold = Enum.FontWeight.Bold
                            text = Theme.text

                            a1:label(j, Bold, text)

                            italic = Theme.italic
                            a1:set(j, "FontFace", italic)
                        elseif j.Name ~= "tier" then
                            Bold_2 = Enum.FontWeight.Bold
                            a1:label(j, Bold_2, nil)
                        else
                            Medium = Enum.FontWeight.Medium
                            text2 = Theme.text2

                            a1:label(j, Medium, text2)
                        end
                    end
                elseif j:IsA("GuiButton") then
                    panel = Theme.panel
                    a1:tile(j, panel)
                elseif Skin.isText(j) then
                    if j.Name == "name" then
                        Bold = Enum.FontWeight.Bold
                        text = Theme.text

                        a1:label(j, Bold, text)

                        italic = Theme.italic
                        a1:set(j, "FontFace", italic)
                    elseif j.Name ~= "tier" then
                        Bold_2 = Enum.FontWeight.Bold
                        a1:label(j, Bold_2, nil)
                    else
                        Medium = Enum.FontWeight.Medium
                        text2 = Theme.text2

                        a1:label(j, Medium, text2)
                    end
                end
            elseif j:IsA("Frame") then
                meta(a1, j)
            elseif j.Name == "FrameBottom" then
                a1:set(j, "BackgroundTransparency", 1)
                a1:flat(j)
            elseif j.Name ~= "inspect" then
                if Skin.isText(j) then
                    if j.Name == "name" then
                        Bold = Enum.FontWeight.Bold
                        text = Theme.text

                        a1:label(j, Bold, text)

                        italic = Theme.italic
                        a1:set(j, "FontFace", italic)
                    elseif j.Name ~= "tier" then
                        Bold_2 = Enum.FontWeight.Bold
                        a1:label(j, Bold_2, nil)
                    else
                        Medium = Enum.FontWeight.Medium
                        text2 = Theme.text2

                        a1:label(j, Medium, text2)
                    end
                end
            elseif j:IsA("GuiButton") then
                panel = Theme.panel
                a1:tile(j, panel)
            elseif Skin.isText(j) then
                if j.Name == "name" then
                    Bold = Enum.FontWeight.Bold
                    text = Theme.text

                    a1:label(j, Bold, text)

                    italic = Theme.italic
                    a1:set(j, "FontFace", italic)
                elseif j.Name ~= "tier" then
                    Bold_2 = Enum.FontWeight.Bold
                    a1:label(j, Bold_2, nil)
                else
                    Medium = Enum.FontWeight.Medium
                    text2 = Theme.text2

                    a1:label(j, Medium, text2)
                end
            end
        end
    end
end

local function rgbSpacing(a1) -- Line: 276
    local v1, v2, v3 = a1:match("^%s*(%d+)%s*,%s*(%d+)%s*,%s*(%d+)%s*$")

    if v1 then
        return v1 .. ", " .. v2 .. ", " .. v3
    end

    return a1
end

local function paintInfo(a1, a2, a3) -- Line: 284; upvalues: u99 (val), Skin (val), Theme (val), rgbSpacing (val)
    local Bold, Bold_2, Center, Left, Medium, italic, text, text2, text2_2, v1, v2, v3, zero_2
    a1:set(a2, "AnchorPoint", Vector2.zero)
    a1:set(a2, "Position", (UDim2.new()))
    a1:set(a2, "Size", (UDim2.fromScale(1, 1)))
    a1:set(a2, "ZIndex", a3 + 1)
    a1:clean(a2)

    local v4, v5 = a1, a3

    for i, j in a2:GetChildren() do
        v3 = u99[j.Name]

        if not v3 then
            if j:IsA("UICorner") then
                v4:square(j)
            end
        elseif Skin.isText(j) then
            zero_2 = Vector2.zero
            v4:set(j, "AnchorPoint", zero_2)

            v2 = UDim2.new(0.05, 0, v3[1], 0)
            v4:set(j, "Position", v2)

            v2 = UDim2.new(0.9, 0, v3[2], 0)
            v4:set(j, "Size", v2)

            Left = Enum.TextXAlignment.Left
            v4:set(j, "TextXAlignment", Left)

            Center = Enum.TextYAlignment.Center
            v4:set(j, "TextYAlignment", Center)

            v2 = v5 + 1
            v4:set(j, "ZIndex", v2)

            if j.Name == "Name" then
                Bold = Enum.FontWeight.Bold
                text = Theme.text

                v4:text(j, Bold, text)

                italic = Theme.italic
                v4:set(j, "FontFace", italic)
            elseif j.Name ~= "Brand" then
                Medium = Enum.FontWeight.Medium
                text2_2 = Theme.text2

                v4:text(j, Medium, text2_2)
                v4:transform(j, "rgb", rgbSpacing)
            else
                Bold_2 = Enum.FontWeight.Bold
                text2 = Theme.text2

                v4:text(j, Bold_2, text2)
            end

            v1 = v3[3]
            v4:fit(j, v1)
        elseif j:IsA("UICorner") then
            v4:square(j)
        end
    end
end

local function paintPrompt(a1, a2, a3) -- Line: 315; upvalues: Theme (val), Skin (val)
    local Medium, raised, second, text, text_2, text_3, v1, v2, v3
    a1:set(a2, "BackgroundColor3", Theme.panel)
    a1:set(a2, "BackgroundTransparency", 0)
    a1:set(a2, "ZIndex", a3)
    a1:flat(a2)

    for i, j in a2:GetDescendants() do
        if j:IsA("GuiObject") then
            v1 = a3 + 1
            a1:set(j, "ZIndex", v1)
        elseif j:IsA("UICorner") then
            a1:square(j)
        end
    end

    local v4 = a1

    for k, n in a2:GetChildren() do
        if n.Name == "Yes" or n.Name == "No" then
            second = n.Name == "Yes" and Theme.second or Theme.danger
            text_3 = Theme.text

            v4:button(n, second, text_3)
            v4:fit(n, 0.6)

            v2 = Vector2.new(0, 1)
            v4:set(n, "AnchorPoint", v2)

            v2 = v3 and UDim2.new(0, 5, 1, -5) or UDim2.new(0.5, 2, 1, -5)
            v4:set(n, "Position", v2)

            v2 = UDim2.new(0.5, -7, n.Size.Y.Scale, n.Size.Y.Offset)
            v4:set(n, "Size", v2)
        elseif n.Name == "Preview" then
            raised = Theme.raised
            text = Theme.text

            v4:button(n, raised, text)
            v4:fit(n, 0.6)
        elseif Skin.isText(n) then
            Medium = Enum.FontWeight.Medium
            text_2 = Theme.text

            v4:text(n, Medium, text_2)
            v4:fit(n, 0.34)
        end
    end
end

local function paintLock(a1, a2, a3) -- Line: 346; upvalues: paintPrompt (val), Skin (val), u99 (val), Theme (val)
    local Bold, text, v1, v2

    if not a2:IsA("GuiObject") then
        return
    end

    a1:set(a2, "AnchorPoint", Vector2.zero)
    a1:set(a2, "Position", (UDim2.new()))
    a1:set(a2, "Size", (UDim2.fromScale(1, 1)))
    a1:set(a2, "BackgroundTransparency", 1)
    a1:set(a2, "ZIndex", a3 + 2)
    a1:flat(a2)

    local v3, v4 = a1, a3

    for i, j in a2:GetChildren() do
        if j.Name ~= "ConfirmPurchase" then
            if Skin.isText(j) then
                v2 = Vector2.new(0.5, 0.5)
                v3:set(j, "AnchorPoint", v2)

                v2 = UDim2.new(0.5, 0, 0.3, -1)
                v3:set(j, "Position", v2)

                v2 = UDim2.new(0.9, 0, u99.Name[2], 0)
                v3:set(j, "Size", v2)

                v2 = v4 + 3
                v3:set(j, "ZIndex", v2)

                Bold = Enum.FontWeight.Bold
                text = Theme.text

                v3:text(j, Bold, text)

                v1 = u99.Name[3]
                v3:fit(j, v1)
            end
        elseif j:IsA("GuiObject") then
            paintPrompt(v3, j, v4 + 6)
        elseif Skin.isText(j) then
            v2 = Vector2.new(0.5, 0.5)
            v3:set(j, "AnchorPoint", v2)

            v2 = UDim2.new(0.5, 0, 0.3, -1)
            v3:set(j, "Position", v2)

            v2 = UDim2.new(0.9, 0, u99.Name[2], 0)
            v3:set(j, "Size", v2)

            v2 = v4 + 3
            v3:set(j, "ZIndex", v2)

            Bold = Enum.FontWeight.Bold
            text = Theme.text

            v3:text(j, Bold, text)

            v1 = u99.Name[3]
            v3:fit(j, v1)
        end
    end
end

local function paintInspect(a1, a2, a3) -- Line: 370; upvalues: Theme (val)
    a1:tile(a2, Theme.panel)
    a1:set(a2, "SizeConstraint", Enum.SizeConstraint.RelativeXX)
    a1:set(a2, "AnchorPoint", (Vector2.new(1, 0)))
    a1:set(a2, "Position", (UDim2.new(1, -5, 0, 5)))
    a1:set(a2, "Size", (UDim2.fromScale(0.18, 0.18)))
    a1:set(a2, "ZIndex", a3 + 4)

    if a2:IsA("ImageButton") then
        a1:set(a2, "ImageColor3", Theme.text)
    end
end

local function paintCard(a1, a2)
    -- Line: 382
    -- upvalues: Theme (val), u54 (val), paintInfo (val), paintLock (val), paintInspect (val)
    if not a2:IsA("TextButton") and not a2:IsA("ImageButton") then
        return
    end

    if a2:FindFirstChild("SkinCard") then
        return
    end

    local ZIndex = a2.ZIndex
    local v1 = a2:IsA("ImageButton")

    a1:flat(a2)
    a1:set(a2, "BackgroundTransparency", 1)

    if v1 then
        a1:set(a2, "ImageTransparency", 1)
    end

    a1:surface(
        (a1:make(
            "Frame",
            {
                Name = "SkinCard",
                BorderSizePixel = 0,
                BackgroundColor3 = Theme.tile,
                Size = UDim2.fromScale(1, 1),
                ZIndex = ZIndex,
                Parent = a2,
            }
        ))
    )

    local u86 = a1:make(
        if not v1 then "Frame" else "ImageLabel",
        {
            Name = "SkinSwatch",
            BorderSizePixel = 0,
            BackgroundColor3 = v1 and u54 or a2.BackgroundColor3,
            Size = UDim2.new(1, 0, 0.6, -2),
            ZIndex = ZIndex + 1,
            Parent = a2,
        }
    )

    if not v1 then
        a1:connect(
            a2:GetPropertyChangedSignal("BackgroundColor3"),
            function() -- Line: 417; upvalues: u86 (val), a2 (val)
                u86.BackgroundColor3 = a2.BackgroundColor3
            end
        )
    else
        u86.Image = a2.Image
        u86.ScaleType = Enum.ScaleType.Crop

        a1:connect(
            a2:GetPropertyChangedSignal("Image"),
            function() -- Line: 413; upvalues: u86 (val), a2 (val)
                u86.Image = a2.Image
            end
        )
    end

    local u122 = a1:make(
        "Frame",
        {
            Name = "SkinDim",
            BorderSizePixel = 0,
            BackgroundTransparency = 0.45,
            BackgroundColor3 = Theme.panel,
            Size = UDim2.fromScale(1, 1),
            ZIndex = ZIndex + 2,
            Parent = u86,
        }
    )

    local function child(a1_2)
        -- Line: 433
        -- upvalues: paintInfo (upval), a1 (val), ZIndex (val), paintLock (upval), paintInspect (upval)
        if a1_2.Name == "Frame" and a1_2:IsA("GuiObject") then
            paintInfo(a1, a1_2, ZIndex)
            return
        end

        if a1_2.Name == "LockFrame" then
            paintLock(a1, a1_2, ZIndex)
            return
        end

        if a1_2.Name == "inspect" and a1_2:IsA("GuiButton") then
            paintInspect(a1, a1_2, ZIndex)
        end
    end

    for i, j in a2:GetChildren() do
        child(j)
    end

    a1:connect(
        a2.ChildAdded,
        function(a1_2) -- Line: 445; upvalues: a1 (val), a2 (val), child (val), u122 (val)
            task.defer(function()
                -- Line: 446
                -- upvalues: a1 (upval), a1_2 (val), a2 (upval), child (upval), u122 (upval)
                if a1.on and a1_2.Parent == a2 then
                    child(a1_2)

                    u122.Visible = a2:FindFirstChild("LockFrame") ~= nil
                end
            end)
        end
    )

    a1:connect(
        a2.ChildRemoved,
        function() -- Line: 430; upvalues: u122 (val), a2 (val)
            u122.Visible = a2:FindFirstChild("LockFrame") ~= nil
        end
    )

    u122.Visible = a2:FindFirstChild("LockFrame") ~= nil
end

local function pager(a1, a2) -- Line: 457; upvalues: Skin (val), Theme (val)
    local Bold, text, tile

    if not a2 then
        return
    end

    local u6 = a2:FindFirstChild("left")
    local u11 = a2:FindFirstChild("right")
    local page = a2:FindFirstChild("page")

    if u6 and u11 and page then
        a1:map(
            page,
            "Size",
            function(a1) -- Line: 463; upvalues: u11 (val), u6 (val), Skin (upval), a2 (val)
                local v1 = u11.AbsolutePosition.X
                    - (u6.AbsolutePosition.X + u6.AbsoluteSize.X)
                    - 6

                if v1 <= 4 then
                    return a1
                end

                return UDim2.new(0, math.floor(v1 / (Skin.scaleOf(a2))), a1.Y.Scale, a1.Y.Offset)
            end
        )

        task.defer(function() -- Line: 471; upvalues: a1 (val), page (val)
            a1:refresh(page, "Size")
        end)

        a1:connect(
            a2:GetPropertyChangedSignal("AbsoluteSize"),
            function() -- Line: 470; upvalues: a1 (val), page (val)
                task.defer(function() -- Line: 471; upvalues: a1 (upval), page (upval)
                    a1:refresh(page, "Size")
                end)
            end
        )
    end

    for i, j in a2:GetChildren() do
        if j:IsA("TextButton") then
            tile = Theme.tile
            a1:tile(j, tile)

            for k, n in j:GetChildren() do
                if n:IsA("ImageLabel") and a1:isDots(n) then
                    a1:dots(n)
                end
            end
        elseif j:IsA("TextLabel") then
            Bold = Enum.FontWeight.Bold
            text = Theme.text

            a1:label(j, Bold, text)
            a1:fit(j, 0.62)
        end
    end
end

local function dropdown(a1, a2) -- Line: 493; upvalues: Theme (val)
    if not a2 then
        return
    end

    a1:set(a2, "BackgroundColor3", Theme.panel)
    a1:set(a2, "BackgroundTransparency", 0)
    a1:flat(a2)

    if a2:IsA("ScrollingFrame") then
        a1:set(a2, "ScrollBarImageColor3", Theme.hint)
    end

    a1:kids(
        a2,
        function(a1_2) -- Line: 503; upvalues: a1 (val)
            if a1_2:IsA("GuiButton") then
                a1:input(a1_2, nil, true)
            end
        end
    )
end

local function sharedSize(a1) -- Line: 510; upvalues: Skin (val), TextService (val)
    local v1, v2, v3, v4, v5
    local v6 = nil
    local v7 = nil
    local v8 = nil

    for i, j in a1, v7, v8 do
        if j.Parent and 0 < j.AbsoluteSize.X then
            v3, v4, v5, v1 = Skin.padInset(j)
            v2 = j.AbsoluteSize.X - v3 - v4 - 2
            v4 = math.floor((math.min(j.AbsoluteSize.Y - v5 - v1, j.AbsoluteSize.Y * 0.5 + 0.5)))

            while v4 > 6 do
                if not (v2
                    < TextService:GetTextSize(j.Text, v4, Enum.Font.GothamBold, (Vector2.new(10000, 10000))).X) then
                    break
                end

                v4 = v4 - 1
            end

            v6 = v6 and math.min(v6, v4) or v4
        end
    end

    return v6
end

local function filterStyle(a1, a2) -- Line: 526; upvalues: u72 (val), Theme (val), sharedSize (val), dropdown (val)
    local v1
    local u2 = {}

    for i, j in u72 do
        v1 = a2:FindFirstChild(j)

        if v1 then
            table.insert(u2, v1)
            a1:lift(v1)
            a1:label(v1, Enum.FontWeight.Bold, nil)
            a1:label(v1:FindFirstChild("Chevron"), Enum.FontWeight.Bold, Theme.hint)
        end
    end

    for k, n in u2 do
        a1:limit(
            n,
            "fit",
            function() -- Line: 537; upvalues: sharedSize (upval), u2 (val)
                return (sharedSize(u2))
            end
        )

        a1:connect(
            n:GetPropertyChangedSignal("Text"),
            function() -- Line: 542; upvalues: u2 (val), a1 (val)
                for i, j in u2 do
                    a1:applyLimits(j)
                end
            end
        )

        a1:connect(
            n:GetPropertyChangedSignal("AbsoluteSize"),
            function() -- Line: 547; upvalues: u2 (val), n (val), a1 (val)
                for i, j in u2 do
                    if j ~= n then
                        a1:applyLimits(j)
                    end
                end
            end
        )
    end

    for m, i5 in u72 do
        dropdown(a1, a2:FindFirstChild(i5 .. "Options"))
    end
end

local function searchRow(a1, a2, a3)
    -- Line: 560
    -- upvalues: ReplicatedStorage (val), u49 (val), u95 (val), Skin (val), u81 (val), u72 (val), filterStyle (val)
    local SearchModules = a2:FindFirstChild("SearchModules")

    if SearchModules and SearchModules:IsA("TextBox") then
        local v1, v2
        local SearchInventoryModules = SearchModules:FindFirstChild("SearchInventoryModules")

        if SearchInventoryModules and SearchInventoryModules:IsA("LocalScript") then
            a1:set(SearchInventoryModules, "Enabled", false)

            local Decor = a3:FindFirstChild("Decor")
            local u29 = {}

            for i, j in {"Decor.Owned", "Decor.Shop", "Decor.Unlockables", "Guns", "Hulls", "Turrets"} do
                v1 = a1:find(a3, j)

                if v1 then
                    table.insert(u29, v1)
                end
            end

            local SearchModule = ReplicatedStorage:FindFirstChild("SearchModule")

            if Decor and SearchModule and not u49[SearchModules] then
                u49[SearchModules] = true
                task.spawn(function() -- Line: 579; upvalues: SearchModule (val), SearchModules (val), u29 (val)
                    local success, err = pcall(function()
                        -- Line: 580
                        -- upvalues: SearchModule (upval), SearchModules (upval), u29 (upval)
                        require(SearchModule).setupSearch(SearchModules, u29)
                    end)

                    if not success then
                        warn("[GarageSkin] search: " .. tostring(err))
                    end
                end)
            end
        end

        a1:input(SearchModules)
        a1:recess(SearchModules)
        a1:set(SearchModules, "TextTransparency", 0)
        a1:set(SearchModules, "TextXAlignment", Enum.TextXAlignment.Left)
        a1:fit(SearchModules, 0.5)

        for k, n in SearchModules:GetChildren() do
            if n.Name ~= "BG" or not n:IsA("ImageLabel") then
                if n.Name == "Info" then
                    a1:hide(n)
                end
            elseif not a1:isDots(n) then
                a1:hide(n)
            else
                a1:dots(n)
            end
        end

        local UIPadding = SearchModules:FindFirstChildOfClass("UIPadding")

        if not UIPadding then
            UIPadding = a1:make(
                "UIPadding",
                {Name = "SkinPad", Parent = SearchModules}
            )
        end

        local u123 = {}
        u123[1] = (a3:FindFirstChild("Selector"))
        u123[2] = a3:FindFirstChild("Selector2")
        local u134 = {}

        for m, i5 in u95 do
            v1 = a3:FindFirstChild(i5)

            if v1 and v1:IsA("GuiObject") then
                table.insert(u134, v1)
            end
        end

        local Decor_2 = a3:FindFirstChild("Decor")
        local u150 = {}

        for i6, i7 in {"Owned", "Shop", "Unlockables"} do
            v2 = a3:FindFirstChild(i7)

            if v2 and v2:IsA("GuiObject") then
                table.insert(u150, v2)
            end
        end

        local u164 = {
            shift = 0,
            row = 0,
            width = 0,
            filter = 0,
            gap = 5,
        }
        local u165 = nil
        local u166 = {}

        local function parked(a1_2) -- Line: 628; upvalues: a1 (val)
            return 0.5 < a1:legacyOf(a1_2, "Position").X.Scale
        end

        local u172 = table.clone(u134)

        if Decor_2 and Decor_2:IsA("GuiObject") then
            table.insert(u172, Decor_2)
        end

        local u182 = {}

        for i8, i9 in u172 do
            a1:map(
                i9,
                "Position",
                function(a1) -- Line: 637; upvalues: u164 (val)
                    if 0.5 < a1.X.Scale then
                        return a1
                    end

                    return a1 + UDim2.fromOffset(0, u164.shift)
                end
            )

            a1:map(
                i9,
                "Size",
                function(a1) -- Line: 643; upvalues: u164 (val), u182 (val), i9 (val)
                    return a1 - UDim2.fromOffset(0, u164.shift + (u182[i9] or 0))
                end
            )
        end

        local FrameBG = a3:FindFirstChild("FrameBG")

        local function fitPagers()
            -- Line: 648
            -- upvalues: FrameBG (val), u134 (val), Skin (upval), a1 (val), u164 (val), u81 (upval), u182 (val)
            if FrameBG and FrameBG:IsA("GuiObject") and FrameBG.Parent then
                local Parent, buttons, v1, v2, v3, v4, v5, v6
                local v7 = FrameBG.AbsolutePosition.Y + FrameBG.AbsoluteSize.Y
                local v8 = nil
                local v9 = nil

                for i, j in u134, v8, v9 do
                    buttons = j:FindFirstChild("buttons")
                    Parent = j.Parent

                    if buttons and buttons:IsA("GuiObject") and Parent and Parent:IsA("GuiObject") then
                        v5 = Skin.scaleOf(j)
                        v6 = a1:legacyOf(j, "Size")
                        v1 = v6.Y.Scale * Parent.AbsoluteSize.Y
                            + (v6.Y.Offset - u164.shift) * v5
                        v6 = 1 - buttons.AnchorPoint.Y
                        v2 = buttons.Position.Y.Scale
                            + v6 * buttons.Size.Y.Scale
                        v3 = (buttons.Position.Y.Offset
                            + v6 * buttons.Size.Y.Offset)
                            * v5
                        v6 = a1:legacyOf(j, "Position")

                        if 0.5 < v6.X.Scale then
                            v6 = u81
                        end

                        v4 = Parent.AbsolutePosition.Y
                            + v6.Y.Scale * Parent.AbsoluteSize.Y
                            + (v6.Y.Offset + u164.shift) * v5
                        v6 = 0

                        if v2 > 0 then
                            v6 = math.max(0, (math.ceil((v1 - (v7 - 5 * v5 - v4 - v3) / v2) / v5)))
                        end

                        if v6 ~= (u182[j] or 0) then
                            u182[j] = v6
                            a1:refresh(j, "Size")
                        end
                    end
                end
            end
        end

        for i10, i11 in u150 do
            a1:offset(
                i11,
                "Position",
                function() -- Line: 681; upvalues: u164 (val)
                    return UDim2.fromOffset(0, u164.shift)
                end
            )
        end

        local function open() -- Line: 685; upvalues: a3 (val)
            return a3.Position.Y.Scale <= 0.25
        end

        local function searchable() -- Line: 688; upvalues: u172 (val), a1 (val)
            local v1 = nil
            local v2 = nil

            for i, j in u172, v1, v2 do
                if j.Visible and not (0.5 < a1:legacyOf(j, "Position").X.Scale) then
                    return true
                end
            end

            return false
        end

        a1:map(
            SearchModules,
            "Visible",
            function(a1_2) -- Line: 696; upvalues: a3 (val), u172 (val), a1 (val)
                local v1 = a1_2

                if v1 then
                    v1 = a3.Position.Y.Scale <= 0.25

                    if v1 then
                        local v2 = nil
                        local v3 = nil

                        for i, j in u172, v2, v3 do
                            if j.Visible and not (0.5 < a1:legacyOf(j, "Position").X.Scale) then
                                return true
                            end
                        end

                        v1 = false
                    end
                end

                return v1
            end
        )

        a1:map(
            SearchModules,
            "AnchorPoint",
            function() -- Line: 699
                return Vector2.zero
            end
        )

        a1:map(
            SearchModules,
            "Position",
            function(a1) -- Line: 702; upvalues: u164 (val)
                if u164.row <= 0 then
                    return a1
                end

                return UDim2.fromOffset(u164.x, u164.y)
            end
        )

        a1:map(
            SearchModules,
            "Size",
            function(a1) -- Line: 708; upvalues: u164 (val)
                if u164.row <= 0 then
                    return a1
                end

                if u164.stacked then
                    return UDim2.fromOffset(u164.width, u164.row)
                end

                return UDim2.fromOffset(u164.width - (0 < u164.filter and u164.filter + u164.gap or 0), u164.row)
            end
        )

        local function layout()
            -- Line: 717
            -- upvalues: SearchModules (val), a3 (val), u123 (val), Skin (upval), a2 (val), u165 (ref), u164 (val)
            -- upvalues: a1 (val), u172 (val), u150 (val), u166 (val)
            if SearchModules.Parent and a3.Parent then
                local v1 = u123[1]

                if not v1 or not v1.Visible then
                    v1 = u123[2] or v1
                end

                if v1 and v1:IsA("GuiObject") then
                    local X_3
                    local v2 = Skin.scaleOf(a2)
                    local X = nil
                    local v3 = nil
                    local Folder = v1:FindFirstChild("Folder")
                    local v4 = Folder and Folder:GetChildren() or {}
                    local v5 = nil
                    local v6 = nil

                    for i, j in v4, v5, v6 do
                        if j:IsA("GuiObject") and j.Visible and 0 < j.AbsoluteSize.X then
                            X_3 = j.AbsolutePosition.X
                            X = X and math.min(X, X_3) or X_3
                            v3 = v3 and math.max(v3, X_3 + j.AbsoluteSize.X)
                                or X_3 + j.AbsoluteSize.X
                        end
                    end

                    if not X then
                        X = a3.AbsolutePosition.X
                        v3 = a3.AbsolutePosition.X + a3.AbsoluteSize.X
                    end

                    local AbsolutePosition = a2.AbsolutePosition
                    v4 = math.max(16, (math.floor(v1.AbsoluteSize.Y / v2 * 0.7 + 0.5)))
                    v5 = math.floor((v3 - X) / v2 + 0.5)
                    local Visible = false

                    if u165 ~= nil then
                        Visible = false

                        if u165.Parent ~= nil then
                            Visible = u165.Visible
                        end
                    end

                    v6 = Visible and v5 < 380
                    local v7 = 0

                    if Visible then
                        v7 = v6 and v5 or math.floor(v5 * 0.64 + 0.5)
                    end

                    v3 = {
                        gap = 5,
                        x = math.floor((X - AbsolutePosition.X) / v2 + 0.5),
                        y = math.floor((v1.AbsolutePosition.Y + v1.AbsoluteSize.Y - AbsolutePosition.Y) / v2 + 0.5)
                            + 5,
                        row = v4,
                        width = v5,
                        filter = v7,
                        stacked = v6,
                    }
                    local v8 = v4 + 5
                    v3.shift = v8 * (if not v6 then 1 else 2)
                    v6 = v3.shift ~= u164.shift

                    if not v6 then
                        v6 = true

                        if v3.x == u164.x then
                            v6 = true

                            if v3.y == u164.y then
                                v6 = true

                                if v3.row == u164.row then
                                    v6 = true

                                    if v3.width == u164.width then
                                        v6 = true

                                        if v3.filter == u164.filter then
                                            v6 = v3.stacked ~= u164.stacked
                                        end
                                    end
                                end
                            end
                        end
                    end

                    if not v6 then
                        return
                    end

                    for k, n in v3 do
                        u164[k] = n
                    end

                    a1:refresh(SearchModules, "Position")
                    a1:refresh(SearchModules, "Size")

                    if v7 then
                        for m, i5 in u172 do
                            a1:refresh(i5, "Position")
                            a1:refresh(i5, "Size")
                        end

                        for i6, i7 in u150 do
                            a1:refresh(i7, "Position")
                        end
                    end

                    if u165 and u165.Parent then
                        a1:refresh(u165, "Position")
                        a1:refresh(u165, "Size")
                    end

                    for i8, i9 in u166 do
                        if i9.Parent then
                            a1:refresh(i9, "Position")
                            a1:refresh(i9, "Size")
                        end
                    end
                end
            end
        end

        local u252 = false

        local function queue() -- Line: 798; upvalues: u252 (ref), a1 (val), layout (val), fitPagers (val)
            if u252 then
                return
            end

            u252 = true
            task.defer(function() -- Line: 803; upvalues: u252 (upval), a1 (upval), layout (upval), fitPagers (upval)
                u252 = false

                if a1.on then
                    layout()
                    fitPagers()
                end
            end)
        end

        local function revisit()
            -- Line: 811
            -- upvalues: a1 (val), SearchModules (val), u252 (ref), layout (val), fitPagers (val)
            a1:refresh(SearchModules, "Visible")

            if u252 then
                return
            end

            u252 = true
            task.defer(function() -- Line: 803; upvalues: u252 (upval), a1 (upval), layout (upval), fitPagers (upval)
                u252 = false

                if a1.on then
                    layout()
                    fitPagers()
                end
            end)
        end

        local function attach(a1_2)
            -- Line: 815
            -- upvalues: u165 (ref), ReplicatedStorage (upval), SearchModules (val), u72 (upval), a1 (val)
            -- upvalues: filterStyle (upval), u166 (val), u164 (val), UIPadding (ref), queue (val), u252 (ref)
            -- upvalues: layout (val), fitPagers (val)
            if not u165 and a1_2:IsA("GuiObject") and a1_2.Name == "NationEraFilter" then
                local v1
                u165 = a1_2
                local ModuleFilter = ReplicatedStorage:FindFirstChild("ModuleFilter")
                local success, err = pcall(function()
                    -- Line: 821
                    -- upvalues: ModuleFilter (val), SearchModules (upval)
                    return require(ModuleFilter).scope(SearchModules)
                end)

                if success and err and type(err.setFields) == "function" then
                    err:setFields(u72)

                    a1:onRevert(function() -- Line: 826; upvalues: err (val), ModuleFilter (val)
                        err:setFields((require(ModuleFilter)).DEFAULT_FIELDS)
                    end)
                end

                filterStyle(a1, a1_2)

                for i, j in u72 do
                    v1 = a1_2:FindFirstChild(j .. "Options")

                    if v1 and v1:IsA("GuiObject") then
                        table.insert(u166, v1)

                        a1:map(
                            v1,
                            "Position",
                            function(a1) -- Line: 835; upvalues: u164 (upval)
                                if u164.row <= 0 then
                                    return a1
                                end

                                return UDim2.new(0, -(if not u164.stacked then u164.width - u164.filter else 0), a1.Y.Scale, a1.Y.Offset)
                            end
                        )

                        a1:map(
                            v1,
                            "Size",
                            function(a1) -- Line: 842; upvalues: u164 (upval)
                                if u164.row <= 0 then
                                    return a1
                                end

                                return UDim2.new(0, u164.width, a1.Y.Scale, a1.Y.Offset)
                            end
                        )
                    end
                end

                a1:set(a1_2, "AnchorPoint", Vector2.zero)

                a1:map(
                    a1_2,
                    "Position",
                    function(a1) -- Line: 851; upvalues: u164 (upval), UIPadding (upval)
                        if u164.row <= 0 then
                            return a1
                        end

                        if u164.stacked then
                            return UDim2.fromOffset(-UIPadding.PaddingLeft.Offset, u164.row + u164.gap - UIPadding.PaddingTop.Offset)
                        end

                        return UDim2.fromOffset(u164.width - u164.filter - u164.gap + u164.gap - UIPadding.PaddingLeft.Offset, -UIPadding.PaddingTop.Offset)
                    end
                )

                a1:map(
                    a1_2,
                    "Size",
                    function(a1) -- Line: 861; upvalues: u164 (upval)
                        if u164.row <= 0 then
                            return a1
                        end

                        return UDim2.fromOffset(u164.filter, u164.row)
                    end
                )

                a1:connect(a1_2:GetPropertyChangedSignal("Visible"), queue)

                if u252 then
                    return
                end

                u252 = true
                task.defer(function()
                    -- Line: 803
                    -- upvalues: u252 (upval), a1 (upval), layout (upval), fitPagers (upval)
                    u252 = false

                    if a1.on then
                        layout()
                        fitPagers()
                    end
                end)
            end
        end

        local v3 = UDim.new(0, 8)

        a1:set(UIPadding, "PaddingLeft", v3)

        v3 = UDim.new(0, 8)
        a1:set(UIPadding, "PaddingRight", v3)

        v3 = UDim.new()
        a1:set(UIPadding, "PaddingTop", v3)

        v3 = UDim.new()
        a1:set(UIPadding, "PaddingBottom", v3)

        for i12, i13 in SearchModules:GetChildren() do
            attach(i13)
        end

        a1:connect(
            SearchModules.ChildAdded,
            function(a1) -- Line: 877; upvalues: attach (val)
                task.defer(attach, a1)
            end
        )

        a1:connect(a3:GetPropertyChangedSignal("Position"), revisit)
        a1:connect(a3:GetPropertyChangedSignal("AbsoluteSize"), queue)
        a1:connect(a3:GetPropertyChangedSignal("AbsolutePosition"), queue)

        if FrameBG and FrameBG:IsA("GuiObject") then
            a1:connect(FrameBG:GetPropertyChangedSignal("AbsoluteSize"), queue)
            a1:connect(FrameBG:GetPropertyChangedSignal("AbsolutePosition"), queue)
        end

        for i14, i15 in u172 do
            a1:connect(i15:GetPropertyChangedSignal("Visible"), revisit)
            a1:connect(i15:GetPropertyChangedSignal("Position"), revisit)
        end

        for i16, i17 in u123 do
            if i17 then
                a1:connect(i17:GetPropertyChangedSignal("Visible"), queue)
                a1:connect(i17:GetPropertyChangedSignal("AbsoluteSize"), queue)
            end
        end

        layout()
        fitPagers()
        a1:refresh(SearchModules, "Visible")

        if not u252 then
            u252 = true
            task.defer(function() -- Line: 803; upvalues: u252 (ref), a1 (val), layout (val), fitPagers (val)
                u252 = false

                if a1.on then
                    layout()
                    fitPagers()
                end
            end)
        end
    end
end

local function subtabRow(a1) -- Line: 902; upvalues: u82 (val)
    local Y, v1
    local v2 = nil
    local v3 = nil
    local v4 = nil
    local v5 = nil

    for i, j in u82, v4, v5 do
        v1 = a1:FindFirstChild(j)

        if v1 and v1:IsA("GuiObject") and 0 < v1.AbsoluteSize.Y then
            Y = v1.AbsolutePosition.Y
            v2 = v2 and math.min(v2, Y) or Y
            v3 = v3 and math.max(v3, Y + v1.AbsoluteSize.Y)
                or Y + v1.AbsoluteSize.Y
        end
    end

    return v2, v3
end

local function headerGap(a1, a2, a3) -- Line: 915; upvalues: Theme (val), subtabRow (val)
    local v1 = Theme.margin * a3
    local SearchModules = a2 and a2:FindFirstChild("SearchModules")
    local v2 = subtabRow(a1)

    if v2
        and SearchModules
        and SearchModules:IsA("GuiObject")
        and 0 < SearchModules.AbsoluteSize.Y then
        local v3 = v2 - (SearchModules.AbsolutePosition.Y + SearchModules.AbsoluteSize.Y)
        local NationEraFilter = SearchModules:FindFirstChild("NationEraFilter")

        if NationEraFilter
            and NationEraFilter:IsA("GuiObject")
            and NationEraFilter.Visible
            and 0 < NationEraFilter.AbsoluteSize.Y then
            v3 = math.min(v3, v2 - (NationEraFilter.AbsolutePosition.Y + NationEraFilter.AbsoluteSize.Y))
        end

        if v1 < v3 and v3 < v1 * 4 then
            return v3
        end

        return v1
    end

    return v1
end

local function watchHeader(a1, a2, a3, a4) -- Line: 933; upvalues: u82 (val)
    local v1

    for i, j in u82 do
        v1 = a2:FindFirstChild(j)

        if v1 and v1:IsA("GuiObject") then
            a1:connect(v1:GetPropertyChangedSignal("AbsolutePosition"), a4)
            a1:connect(v1:GetPropertyChangedSignal("AbsoluteSize"), a4)
        end
    end

    local SearchModules = a3 and a3:FindFirstChild("SearchModules")

    if SearchModules and SearchModules:IsA("GuiObject") then
        a1:connect(SearchModules:GetPropertyChangedSignal("AbsolutePosition"), a4)
        a1:connect(SearchModules:GetPropertyChangedSignal("AbsoluteSize"), a4)
    end
end

local function decorLists(a1, a2, a3)
    -- Line: 948
    -- upvalues: Skin (val), u82 (val), u81 (val), subtabRow (val), headerGap (val), Theme (val), watchHeader (val)
    local Decor = a2:FindFirstChild("Decor")
    local FrameBG = a2:FindFirstChild("FrameBG")

    if Decor and Decor:IsA("GuiObject") and FrameBG and FrameBG:IsA("GuiObject") then
        local UIGridLayout
        local u178 = {reserve = 0, drop = 0}
        local u193 = {}
        local u194 = {}
        local u195 = a1:find(a2, "Hulls.contents")

        local function cellWidth(a1, a2) -- Line: 958; upvalues: Skin (upval)
            local v1 = a2.X.Scale * a1.AbsoluteSize.X
                + a2.X.Offset * Skin.scaleOf(a1)
            return v1 > 0 and v1 or nil
        end

        local v1 = nil
        local v2 = nil

        for i, j in u82, v1, v2 do
            local u145 = Decor:FindFirstChild(j)

            if u145 and u145:IsA("GuiObject") then
                table.insert(u193, u145)

                UIGridLayout = u145:FindFirstChildOfClass("UIGridLayout")

                if UIGridLayout then
                    table.insert(u194, UIGridLayout)

                    a1:map(
                        UIGridLayout,
                        "CellSize",
                        function(a1) -- Line: 969; upvalues: u145 (val), Skin (upval), u178 (val)
                            local v1 = a1.X.Scale * u145.AbsoluteSize.X
                                + a1.X.Offset * Skin.scaleOf(u145)
                            local v2 = v1 > 0 and v1 or nil

                            if v2 and u178.ratio then
                                return UDim2.new(a1.X.Scale, a1.X.Offset, 0, (math.floor(v2 * u178.ratio / (Skin.scaleOf(u145)) + 0.5)))
                            end

                            return a1
                        end
                    )

                    a1:map(
                        UIGridLayout,
                        "CellPadding",
                        function(a1) -- Line: 976; upvalues: u145 (val), Skin (upval)
                            local v1 = a1.X.Scale * u145.AbsoluteSize.X
                                + a1.X.Offset * Skin.scaleOf(u145)
                            local v2 = v1 > 0 and v1 or nil

                            if not v2 then
                                return a1
                            end

                            return UDim2.new(a1.X.Scale, a1.X.Offset, 0, (math.floor(v2 / (Skin.scaleOf(u145)) + 0.5)))
                        end
                    )
                end

                a1:map(
                    u145,
                    "Position",
                    function(a1) -- Line: 984; upvalues: u178 (val)
                        if 0.5 < a1.X.Scale then
                            return a1
                        end

                        return a1 + UDim2.fromOffset(5, u178.drop)
                    end
                )

                a1:map(
                    u145,
                    "Size",
                    function(a1) -- Line: 990; upvalues: u178 (val)
                        if not u178.h then
                            return a1 - UDim2.fromOffset(10, 0)
                        end

                        return UDim2.new(a1.X.Scale, a1.X.Offset - 10, 0, u178.h)
                    end
                )
            end
        end

        local function measure()
            -- Line: 998
            -- upvalues: Decor (val), FrameBG (val), Skin (upval), u81 (upval), u178 (val), subtabRow (upval), a2 (val)
            -- upvalues: headerGap (upval), a3 (val), Theme (upval), u193 (val), a1 (val), u195 (val), u194 (val)
            if Decor.Parent and FrameBG.Parent then
                local v1
                local v2 = Skin.scaleOf(Decor)
                local v3 = Decor.AbsolutePosition.Y
                    + u81.Y.Scale * Decor.AbsoluteSize.Y
                    + u81.Y.Offset * v2
                local drop = u178.drop
                _, v1 = subtabRow(a2)

                if v1 then
                    drop = math.max(0, (math.ceil((v1 + (headerGap(a2, a3, v2)) - v3) / v2)))
                end

                v1 = v3 + drop * v2
                v3 = math.max(0, (math.floor((FrameBG.AbsolutePosition.Y + FrameBG.AbsoluteSize.Y - (Theme.margin + u178.reserve) * v2 - v1) / v2)))

                if v3 ~= u178.h then
                    u178.h = v3
                    u178.drop = drop

                    for i, j in u193 do
                        a1:refresh(j, "Position")
                        a1:refresh(j, "Size")
                    end
                elseif drop ~= u178.drop then
                    u178.h = v3
                    u178.drop = drop

                    for k, n in u193 do
                        a1:refresh(n, "Position")
                        a1:refresh(n, "Size")
                    end
                end

                local ratio = u178.ratio

                if u195
                    and u195.Parent
                    and 0 < u195.AbsoluteSize.X
                    and 0 < u195.AbsoluteSize.Y then
                    ratio = u195.AbsoluteSize.Y / u195.AbsoluteSize.X
                end

                local X = u193[1] and u193[1].AbsoluteSize.X or 0

                if ratio == u178.ratio then
                    if X ~= u178.width then
                        u178.ratio = ratio
                        u178.width = X

                        for m, i5 in u194 do
                            a1:refresh(i5, "CellSize")
                            a1:refresh(i5, "CellPadding")
                        end
                    end
                elseif not u178.ratio then
                    u178.ratio = ratio
                    u178.width = X

                    for i6, i7 in u194 do
                        a1:refresh(i7, "CellSize")
                        a1:refresh(i7, "CellPadding")
                    end
                elseif 0.005 < (math.abs(ratio - u178.ratio)) then
                    u178.ratio = ratio
                    u178.width = X

                    for i8, i9 in u194 do
                        a1:refresh(i9, "CellSize")
                        a1:refresh(i9, "CellPadding")
                    end
                elseif X ~= u178.width then
                    u178.ratio = ratio
                    u178.width = X

                    for i10, i11 in u194 do
                        a1:refresh(i11, "CellSize")
                        a1:refresh(i11, "CellPadding")
                    end
                end
            end
        end

        local u93 = false

        local function queue() -- Line: 1033; upvalues: u93 (ref), a1 (val), measure (val)
            if u93 then
                return
            end

            u93 = true
            task.defer(function() -- Line: 1038; upvalues: u93 (upval), a1 (upval), measure (upval)
                u93 = false

                if a1.on then
                    measure()
                end
            end)
        end

        for k, n in {Decor, FrameBG} do
            a1:connect(n:GetPropertyChangedSignal("AbsoluteSize"), queue)
            a1:connect(n:GetPropertyChangedSignal("AbsolutePosition"), queue)
        end

        local v3 = table.clone(u193)

        if u195 then
            table.insert(v3, u195)
        end

        for m, i5 in v3 do
            a1:connect(i5:GetPropertyChangedSignal("AbsoluteSize"), queue)
        end

        watchHeader(a1, a2, a3, queue)

        if not u93 then
            u93 = true
            task.defer(function() -- Line: 1038; upvalues: u93 (ref), a1 (val), measure (val)
                u93 = false

                if a1.on then
                    measure()
                end
            end)
        end

        return function(a1_2) -- Line: 1058; upvalues: u178 (val), u93 (ref), a1 (val), measure (val)
            if a1_2 ~= u178.reserve then
                u178.reserve = a1_2

                if u93 then
                    return
                end

                u93 = true
                task.defer(function() -- Line: 1038; upvalues: u93 (upval), a1 (upval), measure (upval)
                    u93 = false

                    if a1.on then
                        measure()
                    end
                end)
            end
        end
    end
end

local function colourPage(a1, a2, a3)
    -- Line: 1066
    -- upvalues: Skin (val), u81 (val), headerGap (val), Theme (val), watchHeader (val)
    local Colour = a2:FindFirstChild("Colour")
    local FrameBG = a2:FindFirstChild("FrameBG")
    local Folder = Colour and Colour:FindFirstChild("Folder")
    local UIGridLayout = Folder

    if UIGridLayout then
        UIGridLayout = Folder:FindFirstChildOfClass("UIGridLayout")
    end

    if Colour and Colour:IsA("GuiObject") and FrameBG and FrameBG:IsA("GuiObject") and UIGridLayout then
        local u44 = a1:find(a2, "Hulls.contents")
        local v1 = a1:find(a2, "Decor.Owned")
        local UIGridLayout_2 = v1

        if UIGridLayout_2 then
            UIGridLayout_2 = v1:FindFirstChildOfClass("UIGridLayout")
        end

        local u55 = {}
        u55[1] = (a2:FindFirstChild("Selector"))
        u55[2] = a2:FindFirstChild("Selector2")
        local u65 = {drop = 0}

        a1:map(
            Colour,
            "Position",
            function(a1) -- Line: 1079; upvalues: u65 (val)
                if 0.5 < a1.X.Scale then
                    return a1
                end

                return a1 + UDim2.fromOffset(5, u65.drop)
            end
        )

        a1:map(
            Colour,
            "Size",
            function(a1) -- Line: 1085; upvalues: u65 (val)
                if not u65.h then
                    return a1 - UDim2.fromOffset(10, 0)
                end

                return UDim2.new(a1.X.Scale, a1.X.Offset - 10, 0, u65.h)
            end
        )

        local function across(a1_2) -- Line: 1091; upvalues: UIGridLayout_2 (val), a1 (val)
            if UIGridLayout_2 then
                return a1:legacyOf(UIGridLayout_2, "CellSize").X
            end

            return a1_2.X
        end

        a1:map(
            UIGridLayout,
            "CellSize",
            function(a1_2)
                -- Line: 1097
                -- upvalues: UIGridLayout_2 (val), a1 (val), Skin (upval), Colour (val), u65 (val)
                local X = if not UIGridLayout_2 then
                    a1_2.X
                else
                    a1:legacyOf(UIGridLayout_2, "CellSize").X
                local v1 = Skin.scaleOf(Colour)
                local v2 = X.Scale * Colour.AbsoluteSize.X + X.Offset * v1

                if v2 > 0 and u65.ratio then
                    return UDim2.new(X.Scale, X.Offset, 0, (math.floor(v2 * u65.ratio / v1 + 0.5)))
                end

                return UDim2.new(X.Scale, X.Offset, a1_2.Y.Scale, a1_2.Y.Offset)
            end
        )

        a1:map(
            UIGridLayout,
            "CellPadding",
            function(a1) -- Line: 1106; upvalues: Skin (upval), Colour (val)
                local v1 = Skin.scaleOf(Colour)
                local v2 = a1.X.Scale * Colour.AbsoluteSize.X
                    + a1.X.Offset * v1

                if v2 <= 0 then
                    return a1
                end

                return UDim2.new(a1.X.Scale, a1.X.Offset, 0, (math.floor(v2 / v1 + 0.5)))
            end
        )

        local function measure()
            -- Line: 1114
            -- upvalues: Colour (val), a2 (val), FrameBG (val), u55 (val), Skin (upval), a1 (val), u81 (upval)
            -- upvalues: u65 (val), headerGap (upval), a3 (val), Theme (upval), u44 (val), UIGridLayout (val)
            if Colour.Parent and a2.Parent and FrameBG.Parent then
                local v1 = u55[1]

                if not v1 or not v1.Visible then
                    v1 = u55[2] or v1
                end

                local v2 = Skin.scaleOf(Colour)
                local v3 = a1:legacyOf(Colour, "Position")

                if 0.5 < v3.X.Scale then
                    v3 = u81
                end

                local v4 = a2.AbsolutePosition.Y
                    + v3.Y.Scale * a2.AbsoluteSize.Y
                    + v3.Y.Offset * v2
                local drop = u65.drop

                if v1 and v1:IsA("GuiObject") and 0 < v1.AbsoluteSize.Y then
                    drop = math.max(0, (math.ceil((v1.AbsolutePosition.Y + v1.AbsoluteSize.Y + (headerGap(a2, a3, v2)) - v4) / v2)))
                end

                local v5 = math.max(0, (math.floor((FrameBG.AbsolutePosition.Y + FrameBG.AbsoluteSize.Y - Theme.margin * v2 - v4 - drop * v2) / v2)))

                if v5 ~= u65.h or drop ~= u65.drop then
                    u65.h = v5
                    u65.drop = drop

                    a1:refresh(Colour, "Position")
                    a1:refresh(Colour, "Size")
                end

                local ratio = u65.ratio

                if u44
                    and u44.Parent
                    and 0 < u44.AbsoluteSize.X
                    and 0 < u44.AbsoluteSize.Y then
                    ratio = u44.AbsoluteSize.Y / u44.AbsoluteSize.X
                end

                local X = Colour.AbsoluteSize.X

                if ratio == u65.ratio then
                    if X ~= u65.width then
                        u65.ratio = ratio
                        u65.width = X

                        a1:refresh(UIGridLayout, "CellSize")
                        a1:refresh(UIGridLayout, "CellPadding")
                    end
                elseif not u65.ratio
                    or 0.005 < (math.abs(ratio - u65.ratio))
                    or X ~= u65.width then
                    u65.ratio = ratio
                    u65.width = X

                    a1:refresh(UIGridLayout, "CellSize")
                    a1:refresh(UIGridLayout, "CellPadding")
                end
            end
        end

        local u101 = false

        local function queue() -- Line: 1152; upvalues: u101 (ref), a1 (val), measure (val)
            if u101 then
                return
            end

            u101 = true
            task.defer(function() -- Line: 1157; upvalues: u101 (upval), a1 (upval), measure (upval)
                u101 = false

                if a1.on then
                    measure()
                end
            end)
        end

        for i, j in {a2, FrameBG} do
            a1:connect(j:GetPropertyChangedSignal("AbsoluteSize"), queue)
            a1:connect(j:GetPropertyChangedSignal("AbsolutePosition"), queue)
        end

        a1:connect(Colour:GetPropertyChangedSignal("AbsoluteSize"), queue)
        a1:connect(Colour:GetPropertyChangedSignal("Position"), queue)

        if u44 then
            a1:connect(u44:GetPropertyChangedSignal("AbsoluteSize"), queue)
        end

        if UIGridLayout_2 then
            a1:connect(
                UIGridLayout_2:GetPropertyChangedSignal("CellSize"),
                function() -- Line: 1174; upvalues: a1 (val), UIGridLayout (val)
                    task.defer(function() -- Line: 1175; upvalues: a1 (upval), UIGridLayout (upval)
                        if a1.on then
                            a1:refresh(UIGridLayout, "CellSize")
                        end
                    end)
                end
            )
        end

        for k, n in u55 do
            if n then
                a1:connect(n:GetPropertyChangedSignal("Visible"), queue)
                a1:connect(n:GetPropertyChangedSignal("AbsoluteSize"), queue)
            end
        end

        watchHeader(a1, a2, a3, queue)

        if not u101 then
            u101 = true
            task.defer(function() -- Line: 1157; upvalues: u101 (ref), a1 (val), measure (val)
                u101 = false

                if a1.on then
                    measure()
                end
            end)
        end
    end
end

local function bottomFloor(a1, a2) -- Line: 1192
    local u6 = a1:find(a2, "Garage.Frame")
    return function(a1_2, a2) -- Line: 1194; upvalues: u6 (val), a1 (val)
        local u2 = nil

        local function consider(a1) -- Line: 1196; upvalues: a2 (val), a1_2 (val), u2 (ref)
            if a1 and a1:IsA("GuiObject") and a1.Visible and 0 < a1.AbsoluteSize.X then
                local X = a1.AbsolutePosition.X

                if X < a2 and a1_2 < X + a1.AbsoluteSize.X then
                    local Y = a1.AbsolutePosition.Y
                    u2 = u2 and math.min(u2, Y) or Y
                end
            end
        end

        local Center = u6 and u6:FindFirstChild("Center")

        for i, j in Center and Center:GetChildren() or {} do
            if j.Name:match("^Slot%d$") then
                consider(j)
            end
        end

        consider(u6 and a1:find(u6, "Slider.ImageLabel"))

        return u2
    end
end

local function touchMode() -- Line: 1216; upvalues: UserInputService (val)
    local v1 = true

    if shared.isMobile ~= true then
        v1 = (UserInputService:GetLastInputType()) == Enum.UserInputType.Touch
    end

    return v1
end

local function within(a1, a2) -- Line: 1220
    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v1 = false

    if AbsolutePosition.X <= a2.X then
        v1 = false

        if a2.X <= AbsolutePosition.X + AbsoluteSize.X then
            v1 = false

            if AbsolutePosition.Y <= a2.Y then
                v1 = a2.Y <= AbsolutePosition.Y + AbsoluteSize.Y
            end
        end
    end

    return v1
end

local function decorItem(a1, a2, a3) -- Line: 1225; upvalues: Theme (val)
    local RelativeYY_2, text
    a1:tile(a2, Theme.tile)

    if not a2:FindFirstChild("SkinEdge") then
        a1:edge(a2)
    end

    a1:set(a2, "SizeConstraint", Enum.SizeConstraint.RelativeYY)

    a1:map(
        a2,
        "Size",
        function() -- Line: 1231; upvalues: a3 (val)
            return UDim2.fromScale(if not a3.touch then 1 else 2, 1)
        end
    )

    local v1 = {}
    local v2 = a1

    for i, j in a2:GetChildren() do
        if j:IsA("ViewportFrame") then
            v1.vp = j
            v2:flat(j)

            v2:map(
                j,
                "Size",
                function() -- Line: 1239; upvalues: a3 (val)
                    return UDim2.fromScale(if not a3.touch then 1 else 0.5, 1)
                end
            )
        elseif j.Name == "rem" and j:IsA("GuiButton") then
            v1.rem = j
            v2:map(
                j,
                "BackgroundColor3",
                function() -- Line: 1244; upvalues: a3 (val), a2 (val), Theme (upval)
                    return a3.over(a2, true) and Theme.danger:Lerp(Theme.text, 0.25)
                        or Theme.danger
                end
            )

            v2:set(j, "BackgroundTransparency", 0)
            v2:flat(j)

            if j:IsA("ImageButton") then
                text = Theme.text
                v2:set(j, "ImageColor3", text)
            end

            RelativeYY_2 = Enum.SizeConstraint.RelativeYY
            v2:set(j, "SizeConstraint", RelativeYY_2)

            v2:map(
                j,
                "Visible",
                function() -- Line: 1253; upvalues: a3 (val), a2 (val)
                    return a3.touch or a3.over(a2)
                end
            )

            v2:map(
                j,
                "AnchorPoint",
                function() -- Line: 1256; upvalues: a3 (val)
                    return a3.touch and Vector2.new(1, 0.5) or Vector2.new(1, 0)
                end
            )

            v2:map(
                j,
                "Position",
                function() -- Line: 1259; upvalues: a3 (val)
                    return a3.touch and UDim2.new(1, -a3.inset(), 0.5, 0)
                        or UDim2.new(1, -2, 0, 2)
                end
            )

            v2:map(
                j,
                "Size",
                function() -- Line: 1262; upvalues: a3 (val)
                    local v1 = a3.inset()
                    return a3.touch and UDim2.new(1, -v1 * 2, 1, -v1 * 2)
                        or UDim2.fromScale(0.5, 0.5)
                end
            )
        end
    end

    a3.track(a2, v1)
end

local function placingKey(a1, a2) -- Line: 1271; upvalues: Theme (val)
    a1:lift(a2)
    a1:label(a2, Enum.FontWeight.Bold, Theme.text)
end

local function placingGo(a1, a2) -- Line: 1276; upvalues: Skin (val), Theme (val), brightness (val)
    local txt = a2:FindFirstChild("txt")

    local function ready() -- Line: 1278; upvalues: a2 (val)
        return a2:GetAttribute("ready") == true
    end

    local u11 = a1:lift(
        a2,
        function(a1) -- Line: 1281; upvalues: a2 (val), Skin (upval), Theme (upval)
            if a2:GetAttribute("ready") == true then
                return Skin.themeColor()
            end

            if a1 == Enum.GuiState.Press then
                return Theme.raisedPress
            end

            if a1 == Enum.GuiState.Hover then
                return Theme.raisedHover
            end

            return Theme.raised
        end
    )

    if txt then
        a1:text(txt, Enum.FontWeight.Bold, nil)

        a1:map(
            txt,
            "TextColor3",
            function() -- Line: 1293; upvalues: a2 (val), Theme (upval), brightness (upval), Skin (upval)
                if not (a2:GetAttribute("ready") == true) then
                    return Theme.hint
                end

                return 0.55 < (brightness(Skin.themeColor())) and Theme.ink or Theme.text
            end
        )
    end

    a1:connect(
        a2:GetAttributeChangedSignal("ready"),
        function() -- Line: 1300; upvalues: a1 (val), a2 (val), txt (val), u11 (val)
            a1:refresh(a2, "BackgroundColor3")

            if txt then
                a1:refresh(txt, "TextColor3")
            end

            if u11 then
                u11.Enabled = not (a2:GetAttribute("ready") == true)
            end
        end
    )

    a1:refresh(a2, "BackgroundColor3")

    if txt then
        a1:refresh(txt, "TextColor3")
    end

    if u11 then
        u11.Enabled = not (a2:GetAttribute("ready") == true)
    end
end

local function placingToggle(a1, a2) -- Line: 1313; upvalues: Skin (val), Theme (val), ReplicatedStorage (val)
    local txt = a2:FindFirstChild("txt")

    local function on() -- Line: 1315; upvalues: a2 (val)
        return a2:GetAttribute("on") == true
    end

    local u12 = a1:lift(
        a2,
        function(a1) -- Line: 1318; upvalues: a2 (val), Skin (upval), Theme (upval)
            if not (a2:GetAttribute("on") == true) then
                if a1 == Enum.GuiState.Press then
                    return Theme.raisedPress
                end

                if a1 == Enum.GuiState.Hover then
                    return Theme.raisedHover
                end

                return Theme.raised
            end

            local v1 = Skin.themeColor()

            if a1 == Enum.GuiState.Press then
                return v1:Lerp(Theme.black, 0.2)
            end

            if a1 == Enum.GuiState.Hover then
                return v1:Lerp(Theme.text, 0.12)
            end

            return v1
        end,
        true
    )

    a1:set(a2, "BackgroundTransparency", 0)

    if txt then
        a1:text(txt, Enum.FontWeight.Bold, nil)

        a1:map(
            txt,
            "TextColor3",
            function() -- Line: 1337; upvalues: a2 (val), Skin (upval), Theme (upval)
                return a2:GetAttribute("on") == true and Skin.inkFor(Skin.themeColor())
                    or Theme.text
            end
        )
    end

    local function refresh() -- Line: 1341; upvalues: a1 (val), a2 (val), txt (val), u12 (val)
        a1:refresh(a2, "BackgroundColor3")

        if txt then
            a1:refresh(txt, "TextColor3")
        end

        if u12 then
            u12.Enabled = not (a2:GetAttribute("on") == true)
        end
    end

    a1:connect(a2:GetAttributeChangedSignal("on"), refresh)

    local THEME = ReplicatedStorage:FindFirstChild("THEME")

    if THEME and THEME:IsA("Color3Value") then
        a1:connect(THEME.Changed, refresh)
    end

    a1:refresh(a2, "BackgroundColor3")

    if txt then
        a1:refresh(txt, "TextColor3")
    end

    if u12 then
        u12.Enabled = not (a2:GetAttribute("on") == true)
    end
end

local function tipLabel(a1, a2) -- Line: 1358; upvalues: Skin (val), Theme (val)
    if not Skin.isText(a2) then
        return
    end

    a1:set(a2, "BackgroundColor3", Theme.panel)
    a1:set(a2, "BackgroundTransparency", 0)
    a1:flat(a2)
    a1:label(a2, Enum.FontWeight.Bold, Theme.text)
    a1:set(a2, "AnchorPoint", (Vector2.new(1, 1)))

    a1:map(
        a2,
        "Position",
        function(a1) -- Line: 1367
            return UDim2.new(1, 0, a1.Y.Scale, a1.Y.Offset)
        end
    )
end

local function rotationPanel(a1, a2) -- Line: 1372; upvalues: tipLabel (val)
    a1:clean(a2)

    local v1 = a1

    for i, j in a2:GetDescendants() do
        if not j:IsA("ImageLabel") then
            if j.Name == "Alt" or j.Name == "tooltip" then
                tipLabel(v1, j)
            elseif j:IsA("UICorner") then
                v1:square(j)
            end
        elseif v1:isDots(j) then
            v1:hide(j)
        elseif j.Name == "Alt" or j.Name == "tooltip" then
            tipLabel(v1, j)
        elseif j:IsA("UICorner") then
            v1:square(j)
        end
    end
end

local function decorBar(a1, a2, a3, a4)
    -- Line: 1385
    -- upvalues: Theme (val), Skin (val), UserInputService (val), GuiService (val), u89 (val), decorItem (val)
    -- upvalues: rotationPanel (val), u86 (val), RunService (val), placingGo (val), placingToggle (val)
    local Bold, CurrentCamera, FrameBG, Garage, Medium, Medium_2, Parent, UIListLayout, UIPadding, adoptPlacing,
        adoptToggle, danger, decorshow, docked, fill, hint, hoverCheck, lay, metrics, place, promptHeight, queue,
        queueHover, relayout, restack, second, split, stop, syncMode, text, text2, text2_2, text2_3, text_2, u1017,
        u1088, u130, u155, u228, u255, u849, u935, u989, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    local dispatch = 0

    while true do
        if dispatch < 15 then
            if dispatch < 7 then
                if dispatch < 3 then
                    if dispatch < 1 then
                        Garage = a2:FindFirstChild("Garage")
                        dispatch = if not Garage then 2 else 1
                    elseif dispatch < 2 then
                        decorshow = Garage:FindFirstChild("decorshow")
                        dispatch = if decorshow then 3 else 2
                    else
                        decorshow = a3:FindFirstChild("decorshow")
                        dispatch = 3
                    end
                elseif not (dispatch < 5) then
                    dispatch = if dispatch < 6 then
                        if not FrameBG then 7 else 6
                    else
                        if FrameBG:IsA("GuiObject") then 8 else 7
                elseif dispatch < 4 then
                    FrameBG = a3:FindFirstChild("FrameBG")
                    dispatch = if not decorshow then 7 else 4
                else
                    dispatch = if not decorshow:IsA("GuiObject") then 7 else 5
                end
            elseif dispatch < 11 then
                if dispatch < 9 then
                    if dispatch < 8 then
                        return
                    else
                        dispatch = if decorshow.Parent == a3 then 10 else 9
                    end
                elseif dispatch < 10 then
                    Parent = decorshow.Parent
                    dispatch = if Parent then 11 else 10
                else
                    Parent = Garage
                    dispatch = 11
                end
            elseif dispatch < 13 then
                if dispatch < 12 then
                    a1:tile(decorshow, Theme.base)

                    dispatch = if decorshow:FindFirstChild("SkinEdge") then 13 else 12
                else
                    a1:edge(decorshow)

                    dispatch = 13
                end
            elseif dispatch < 14 then
                u935 = {width = 0, bottom = 0, board = 0}

                function metrics() -- Line: 1398; upvalues: Skin (upval), u935 (val)
                    local v1 = Skin.resolution()
                    local v2 = math.floor((math.clamp(u935.board * 0.05, 36 * v1, 52 * v1)) + 0.5)
                    local v3 = math.floor(5 * v1 + 0.5)
                    local v4 = math.floor(6 * v1 + 0.5)
                    v1 = math.floor(v2 * 1.4 + 0.5)
                    local v5 = math.floor(v2 * 1.3 + 0.5)
                    local v6 = math.max(v2, (0 < u935.width and u935.width or 5 * (v2 + v4) + v3 * 2 + v4 + v1 + v5) - v3 * 2 - v4 * 2 - v1 - v5)

                    return v2, v3, v4, v2 + v3 * 2, v1, v5, v6
                end

                function docked() -- Line: 1409; upvalues: decorshow (val), a3 (val)
                    return decorshow.Parent == a3
                end

                u989 = {hotRem = false}
                v1 = true
                dispatch = if shared.isMobile == true then 17 else 14
            else
                dispatch = if (UserInputService:GetLastInputType()) == Enum.UserInputType.Touch then
                    16
                else
                    15
            end
        elseif dispatch < 69 then
            if dispatch < 59 then
                if dispatch < 16 then
                    v1 = false
                    dispatch = 17
                elseif dispatch < 17 then
                    v1 = true
                    dispatch = 17
                else
                    u989.touch = v1
                    u989.rows = setmetatable(
                        {},
                        {__mode = "k"}
                    )

                    function u989.inset() -- Line: 1413; upvalues: metrics (val)
                        local v1
                        _, v1 = metrics()

                        return v1
                    end

                    function u989.over(a1, a2) -- Line: 1417; upvalues: u989 (val)
                        local hotRem = false

                        if u989.hot == a1 then
                            hotRem = not a2 or u989.hotRem
                        end

                        return hotRem
                    end

                    function hoverCheck()
                        -- Line: 1420
                        -- upvalues: u989 (val), decorshow (val), a1 (val), a3 (val), UserInputService (upval)
                        -- upvalues: GuiService (upval)
                        local hot, rem_2, v1, v2, v3, v4
                        local v5 = nil
                        local v6 = false
                        local list = u989.list
                        local stop = decorshow:FindFirstChild("stop")
                        local Visible = false

                        if stop ~= nil then
                            Visible = stop:IsA("GuiObject") and stop.Visible
                        end

                        if a1.on
                            and not u989.touch
                            and list
                            and list.Parent
                            and decorshow.Visible then
                            v2 = decorshow.Parent == a3

                            if v2 and not Visible then
                                local AbsolutePosition_2, AbsolutePosition_3, AbsoluteSize_2, AbsoluteSize_3, rem, v7,
                                    v8, v9
                                local v10 = (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset()
                                local AbsolutePosition = list.AbsolutePosition
                                local AbsoluteSize = list.AbsoluteSize
                                v2 = false

                                if AbsolutePosition.X <= v10.X then
                                    v2 = false

                                    if v10.X <= AbsolutePosition.X + AbsoluteSize.X then
                                        v2 = false

                                        if AbsolutePosition.Y <= v10.Y then
                                            v2 = v10.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                                        end
                                    end
                                end

                                local SelectedObject = GuiService.SelectedObject
                                local v11 = nil
                                local v12 = nil

                                for i, j in u989.rows, v11, v12 do
                                    if i.Parent == list and i.Visible then
                                        rem = j.rem
                                        v7 = v2

                                        if v7 then
                                            v7 = false

                                            if rem ~= nil then
                                                v7 = false

                                                if rem.Parent == i then
                                                    AbsolutePosition_2 = rem.AbsolutePosition
                                                    AbsoluteSize_2 = rem.AbsoluteSize
                                                    v7 = false

                                                    if AbsolutePosition_2.X <= v10.X then
                                                        v7 = false

                                                        if v10.X
                                                            <= AbsolutePosition_2.X + AbsoluteSize_2.X then
                                                            v7 = false

                                                            if AbsolutePosition_2.Y <= v10.Y then
                                                                v7 = v10.Y
                                                                    <= AbsolutePosition_2.Y
                                                                        + AbsoluteSize_2.Y
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end

                                        v8 = false

                                        if SelectedObject ~= nil then
                                            v8 = true

                                            if SelectedObject ~= i then
                                                v8 = SelectedObject == rem
                                            end
                                        end

                                        if v2 then
                                            AbsolutePosition_3 = i.AbsolutePosition
                                            AbsoluteSize_3 = i.AbsoluteSize
                                            v9 = false

                                            if AbsolutePosition_3.X <= v10.X then
                                                v9 = false

                                                if v10.X
                                                    <= AbsolutePosition_3.X + AbsoluteSize_3.X then
                                                    v9 = false

                                                    if AbsolutePosition_3.Y <= v10.Y then
                                                        v9 = v10.Y
                                                            <= AbsolutePosition_3.Y + AbsoluteSize_3.Y
                                                    end
                                                end
                                            end

                                            if v9 then
                                                v5 = i
                                                v9 = v7

                                                if not v9 then
                                                    v9 = false

                                                    if SelectedObject ~= nil then
                                                        v9 = SelectedObject == rem
                                                    end
                                                end

                                                v6 = v9
                                                break
                                            end
                                        end

                                        if not v7 and not v8 then
                                            continue
                                        end

                                        v5 = i
                                        v9 = v7

                                        if not v9 then
                                            v9 = false

                                            if SelectedObject ~= nil then
                                                v9 = SelectedObject == rem
                                            end
                                        end

                                        v6 = v9
                                        break
                                    end
                                end
                            end
                        end

                        if v5 ~= u989.hot then
                            hot = u989.hot
                            u989.hot = v5
                            u989.hotRem = v6
                            v2 = {hot, v5}
                            v3 = nil
                            v4 = nil

                            for k, n in v2, v3, v4 do
                                v1 = u989.rows[n]
                                rem_2 = v1 and v1.rem

                                if rem_2 and rem_2.Parent then
                                    a1:refresh(rem_2, "Visible")
                                    a1:refresh(rem_2, "BackgroundColor3")
                                end
                            end
                        elseif v6 ~= u989.hotRem then
                            hot = u989.hot
                            u989.hot = v5
                            u989.hotRem = v6
                            v2 = {hot, v5}
                            v3 = nil
                            v4 = nil

                            for m, i5 in v2, v3, v4 do
                                v1 = u989.rows[i5]
                                rem_2 = v1 and v1.rem

                                if rem_2 and rem_2.Parent then
                                    a1:refresh(rem_2, "Visible")
                                    a1:refresh(rem_2, "BackgroundColor3")
                                end
                            end
                        end
                    end

                    u1017 = false

                    function queueHover() -- Line: 1455; upvalues: u1017 (ref), a1 (val), hoverCheck (val)
                        if u1017 then
                            return
                        end

                        u1017 = true
                        task.defer(function() -- Line: 1460; upvalues: u1017 (upval), a1 (upval), hoverCheck (upval)
                            u1017 = false

                            if a1.on then
                                hoverCheck()
                            end
                        end)
                    end

                    function relayout() -- Line: 1467; upvalues: u989 (val), a1 (val), u89 (upval)
                        local v1 = nil
                        local v2 = nil

                        for i, j in u989.rows, v1, v2 do
                            if i.Parent then
                                a1:refresh(i, "Size")

                                if j.vp then
                                    a1:refresh(j.vp, "Size")
                                end

                                if j.rem then
                                    for k, n in u89 do
                                        a1:refresh(j.rem, n)
                                    end
                                end
                            end
                        end
                    end

                    function syncMode()
                        -- Line: 1482
                        -- upvalues: UserInputService (upval), u989 (val), relayout (val), hoverCheck (val)
                        local v1 = true

                        if shared.isMobile ~= true then
                            v1 = (UserInputService:GetLastInputType()) == Enum.UserInputType.Touch
                        end

                        if v1 ~= u989.touch then
                            u989.touch = v1
                            relayout()
                            hoverCheck()
                        end
                    end

                    function u989.track(a1_2, a2)
                        -- Line: 1490
                        -- upvalues: u989 (val), u1017 (ref), a1 (val), hoverCheck (val)
                        u989.rows[a1_2] = a2

                        if u1017 then
                            return
                        end

                        u1017 = true
                        task.defer(function() -- Line: 1460; upvalues: u1017 (upval), a1 (upval), hoverCheck (upval)
                            u1017 = false

                            if a1.on then
                                hoverCheck()
                            end
                        end)
                    end

                    a1:map(
                        decorshow,
                        "AnchorPoint",
                        function(a1) -- Line: 1494; upvalues: decorshow (val), a3 (val)
                            return decorshow.Parent == a3 and Vector2.new(0, 1) or a1
                        end
                    )

                    a1:map(
                        decorshow,
                        "Size",
                        function(a1) -- Line: 1497; upvalues: decorshow (val), a3 (val), metrics (val), u935 (val)
                            local v1

                            if not (decorshow.Parent == a3) then
                                return a1
                            end

                            _, _, _, v1 = metrics()

                            return UDim2.fromOffset(u935.width, v1)
                        end
                    )

                    a1:map(
                        decorshow,
                        "Position",
                        function(a1) -- Line: 1504; upvalues: decorshow (val), a3 (val), u935 (val)
                            if not (decorshow.Parent == a3) then
                                return a1
                            end

                            return UDim2.fromOffset(5, u935.bottom)
                        end
                    )

                    u849 = {}

                    function lay(a1_2, a2, a3) -- Line: 1511; upvalues: a1 (val), u849 (val)
                        a1:map(a1_2, a2, a3)

                        table.insert(
                            u849,
                            {a1_2, a2}
                        )
                    end

                    function split() -- Line: 1515; upvalues: metrics (val), decorshow (val)
                        local v1, v2, v3, v4
                        v1, _, v2, _, _, v3, v4 = metrics()
                        local v5 = v4 + v2 + v3
                        local transparency = decorshow:FindFirstChild("transparency")

                        if transparency and transparency:IsA("GuiObject") and transparency.Visible then
                            v4 = math.floor((v5 - v2) / 2)

                            if v4 < 82 then
                                return v1, v5 - v2 - v1, true
                            end

                            return v5 - v2 - v4, v4, false
                        end

                        return v5, 0, false
                    end

                    function fill(a1_2) -- Line: 1528; upvalues: a1 (val), metrics (val), u849 (val)
                        a1:set(a1_2, "AnchorPoint", (Vector2.new(0, 0.5)))

                        a1:map(
                            a1_2,
                            "Position",
                            function() -- Line: 1530; upvalues: metrics (upval)
                                local v1
                                _, v1 = metrics()

                                return UDim2.new(0, v1, 0.5, 0)
                            end
                        )

                        table.insert(
                            u849,
                            {a1_2, "Position"}
                        )
                    end

                    u1088 = {}
                    local dispatchExit = nil

                    for i30, i31 in decorshow:GetChildren() do
                        local dispatch2 = 18

                        while true do
                            if dispatch2 < 35 then
                                if dispatch2 < 27 then
                                    if dispatch2 < 21 then
                                        if dispatch2 < 19 then
                                            dispatch2 = if not i31:IsA("ImageLabel") then 21 else 19
                                        else
                                            if not (dispatch2 < 20) then
                                                a1:dots(i31)
                                                break
                                            end

                                            dispatch2 = if not a1:isDots(i31) then 21 else 20
                                        end
                                    elseif dispatch2 < 23 then
                                        dispatch2 = if dispatch2 < 22 then
                                            if i31.Name ~= "current" then 30 else 22
                                        else
                                            if not i31:IsA("ScrollingFrame") then 30 else 23
                                    elseif dispatch2 < 24 then
                                        hint = Theme.hint
                                        a1:set(i31, "ScrollBarImageColor3", hint)
                                        a1:set(i31, "ScrollBarThickness", 3)
                                        fill(i31)

                                        a1:map(
                                            i31,
                                            "Size",
                                            function() -- Line: 1543; upvalues: metrics (val)
                                                local v1, v2
                                                _, v1, _, _, _, _, v2 = metrics()

                                                return UDim2.new(0, v2, 1, -v1 * 2)
                                            end
                                        )

                                        table.insert(
                                            u849,
                                            {i31, "Size"}
                                        )

                                        UIPadding = i31:FindFirstChildOfClass("UIPadding")
                                        dispatch2 = if not UIPadding then 27 else 24
                                    else
                                        v6 = {"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"}
                                        v7 = nil
                                        v8 = nil
                                        local dispatchExit2 = nil

                                        for i32, i33 in v6, v7, v8 do
                                            local dispatch3 = 25

                                            while true do
                                                v10 = UDim.new()
                                                a1:set(UIPadding, i33, v10)
                                                break
                                            end

                                            if dispatchExit2 then
                                                break
                                            end
                                        end

                                        if not dispatchExit2 then end

                                        dispatch2 = 27
                                    end
                                elseif dispatch2 < 31 then
                                    if dispatch2 < 29 then
                                        if dispatch2 < 28 then
                                            UIListLayout = i31:FindFirstChildOfClass("UIListLayout")
                                            dispatch2 = if not UIListLayout then 29 else 28
                                        else
                                            a1:map(
                                                UIListLayout,
                                                "Padding",
                                                function() -- Line: 1555; upvalues: metrics (val)
                                                    local v1
                                                    _, _, v1 = metrics()

                                                    return UDim.new(0, v1)
                                                end
                                            )

                                            table.insert(
                                                u849,
                                                {UIListLayout, "Padding"}
                                            )

                                            dispatch2 = 29
                                        end
                                    elseif dispatch2 < 30 then
                                        local template = i31:FindFirstChild("template")
                                        u989.list = i31

                                        a1:connect(i31.ChildRemoved, queueHover)
                                        a1:connect(i31:GetPropertyChangedSignal("CanvasPosition"), queueHover)

                                        a1:kids(
                                            i31,
                                            function(a1_2)
                                                -- Line: 1564
                                                -- upvalues: template (val), decorItem (upval), a1 (val), u989 (val)
                                                if a1_2 ~= template and a1_2:IsA("GuiButton") then
                                                    decorItem(a1, a1_2, u989)
                                                end
                                            end
                                        )
                                        break
                                    else
                                        dispatch2 = if i31.Name ~= "none" then 33 else 31
                                    end
                                elseif dispatch2 < 33 then
                                    if not (dispatch2 < 32) then
                                        Medium = Enum.FontWeight.Medium
                                        text2 = Theme.text2

                                        a1:text(i31, Medium, text2)
                                        a1:fit(i31, 0.3, decorshow)
                                        fill(i31)

                                        a1:map(
                                            i31,
                                            "Size",
                                            function(a1) -- Line: 1573; upvalues: metrics (val)
                                                local v1, v2, v3
                                                _, _, v1, _, _, v2, v3 = metrics()

                                                return UDim2.new(0, v3 + v1 + v2, a1.Y.Scale, a1.Y.Offset)
                                            end
                                        )

                                        table.insert(
                                            u849,
                                            {i31, "Size"}
                                        )
                                        break
                                    end

                                    dispatch2 = if not Skin.isText(i31) then 33 else 32
                                else
                                    dispatch2 = if dispatch2 < 34 then
                                        if i31.Name ~= "limit" then 36 else 34
                                    else
                                        if not Skin.isText(i31) then 36 else 35
                                end
                            elseif dispatch2 < 47 then
                                if dispatch2 < 38 then
                                    if dispatch2 < 36 then
                                        Bold = Enum.FontWeight.Bold
                                        text2_2 = Theme.text2

                                        a1:text(i31, Bold, text2_2)
                                        a1:fit(i31, 0.3, decorshow)

                                        v9 = Vector2.new(0, 0.5)
                                        a1:set(i31, "AnchorPoint", v9)

                                        a1:map(
                                            i31,
                                            "Position",
                                            function() -- Line: 1581; upvalues: metrics (val)
                                                local v1, v2, v3
                                                _, v1, v2, _, _, _, v3 = metrics()

                                                return UDim2.new(0, v1 + v3 + v2, 0.5, 0)
                                            end
                                        )

                                        table.insert(
                                            u849,
                                            {i31, "Position"}
                                        )

                                        a1:map(
                                            i31,
                                            "Size",
                                            function(a1) -- Line: 1585; upvalues: metrics (val)
                                                local v1
                                                _, _, _, _, _, v1 = metrics()

                                                return UDim2.new(0, v1, a1.Y.Scale, a1.Y.Offset)
                                            end
                                        )

                                        table.insert(
                                            u849,
                                            {i31, "Size"}
                                        )
                                        break
                                    else
                                        dispatch2 = if dispatch2 < 37 then
                                            if i31.Name ~= "stop" then 45 else 37
                                        else
                                            if not i31:IsA("GuiObject") then 45 else 38
                                    end
                                elseif dispatch2 < 45 then
                                    if not (dispatch2 < 44) then
                                        fill(i31)

                                        a1:map(
                                            i31,
                                            "Size",
                                            function() -- Line: 1605; upvalues: metrics (val), split (val)
                                                local v1
                                                _, v1 = metrics()

                                                return UDim2.new(0, split(), 1, -v1 * 2)
                                            end
                                        )

                                        table.insert(
                                            u849,
                                            {i31, "Size"}
                                        )
                                        break
                                    end

                                    danger = Theme.danger
                                    text = Theme.text

                                    a1:button(i31, danger, text)
                                    a1:set(i31, "ZIndex", 30)

                                    local dispatchExit3 = nil

                                    for i34, i35 in i31:GetDescendants() do
                                        local dispatch4 = 39

                                        while true do
                                            if not (dispatch4 < 41) then
                                                if not (dispatch4 < 42) then
                                                    a1:fit(i35, 0.45, i31)

                                                    a1:map(
                                                        i35,
                                                        "Text",
                                                        function(a1) -- Line: 1598; upvalues: split (val)
                                                            local v1
                                                            _, _, v1 = split()

                                                            if v1 then
                                                                return "X"
                                                            end

                                                            return a1
                                                        end
                                                    )

                                                    table.insert(
                                                        u849,
                                                        {i35, "Text"}
                                                    )
                                                    break
                                                end

                                                if not Skin.isText(i35) then
                                                    break
                                                else
                                                    dispatch4 = 42
                                                end
                                            elseif dispatch4 < 40 then
                                                dispatch4 = if not i35:IsA("GuiObject") then 41 else 40
                                            else
                                                a1:set(i35, "ZIndex", 31)

                                                dispatch4 = 41
                                            end
                                        end

                                        if dispatchExit3 then
                                            break
                                        end
                                    end

                                    dispatch2 = 44
                                else
                                    dispatch2 = if dispatch2 < 46 then
                                        if i31.Name == "increase" then 47 else 46
                                    else
                                        if i31.Name ~= "extra" then 53 else 47
                                end
                            elseif dispatch2 < 54 then
                                if dispatch2 < 52 then
                                    if dispatch2 < 48 then
                                        dispatch2 = if not i31:IsA("GuiObject") then 53 else 48
                                    else
                                        second = Theme.second
                                        text_2 = Theme.text

                                        a1:button(i31, second, text_2)

                                        local dispatchExit4 = nil

                                        for i36, i37 in i31:GetDescendants() do
                                            local dispatch5 = 49

                                            while true do
                                                if not (dispatch5 < 50) then
                                                    a1:fit(i37, 0.6, i31)
                                                    break
                                                end

                                                if not Skin.isText(i37) then
                                                    break
                                                else
                                                    dispatch5 = 50
                                                end
                                            end

                                            if dispatchExit4 then
                                                break
                                            end
                                        end

                                        dispatch2 = 52
                                    end
                                elseif dispatch2 < 53 then
                                    break
                                else
                                    dispatch2 = if i31.Name ~= "rotation" then 56 else 54
                                end
                            elseif dispatch2 < 56 then
                                if not (dispatch2 < 55) then
                                    rotationPanel(a1, i31)

                                    v9 = Vector2.new(1, 0.5)
                                    a1:set(i31, "AnchorPoint", v9)

                                    a1:map(
                                        i31,
                                        "Position",
                                        function() -- Line: 1619; upvalues: metrics (val)
                                            local v1
                                            _, v1 = metrics()

                                            return UDim2.new(1, -v1, 0.5, 0)
                                        end
                                    )

                                    table.insert(
                                        u849,
                                        {i31, "Position"}
                                    )

                                    a1:map(
                                        i31,
                                        "Size",
                                        function() -- Line: 1623; upvalues: metrics (val)
                                            local v1, v2
                                            _, v1, _, _, v2 = metrics()

                                            return UDim2.new(0, v2, 1, -v1 * 2)
                                        end
                                    )

                                    table.insert(
                                        u849,
                                        {i31, "Size"}
                                    )
                                    break
                                end

                                dispatch2 = if not i31:IsA("GuiObject") then 56 else 55
                            else
                                if not (dispatch2 < 57) then
                                    Medium_2 = Enum.FontWeight.Medium
                                    text2_3 = Theme.text2

                                    a1:text(i31, Medium_2, text2_3)
                                    a1:fit(i31, 0.3, decorshow)
                                    break
                                end

                                if not Skin.isText(i31) then
                                    break
                                else
                                    dispatch2 = 57
                                end
                            end
                        end

                        if dispatchExit then
                            break
                        end
                    end

                    dispatch = 59
                end
            elseif dispatch < 67 then
                if dispatch < 64 then
                    u130 = {}
                    v2 = u86
                    v3 = nil
                    v4 = nil
                    local dispatchExit5 = nil

                    for i38, i39 in v2, v3, v4 do
                        local u371
                        local dispatch6 = 60

                        while true do
                            if dispatch6 < 61 then
                                u371 = decorshow:FindFirstChild(i39)

                                if not u371 then
                                    break
                                else
                                    dispatch6 = 61
                                end
                            else
                                if not (dispatch6 < 62) then
                                    table.insert(u1088, u371)
                                    a1:set(u371, "AnchorPoint", (Vector2.new(0, 1)))

                                    a1:map(
                                        u371,
                                        "Position",
                                        ((function(u371) -- upvalues: u130 (val), Theme (upval)
                                            return function()
                                                -- Line: 1638
                                                -- upvalues: u130 (val), u371 (val), Theme (upval)
                                                return UDim2.new(0, 0, 0, -(u130[u371] or Theme.margin))
                                            end
                                        end)(u371))
                                    )

                                    table.insert(
                                        u849,
                                        {u371, "Position"}
                                    )

                                    a1:map(
                                        u371,
                                        "Size",
                                        function() -- Line: 1641; upvalues: metrics (val)
                                            local v1
                                            _, _, _, v1 = metrics()

                                            return UDim2.new(1, 0, 0, (math.floor(v1 * 0.45 + 0.5)))
                                        end
                                    )

                                    table.insert(
                                        u849,
                                        {u371, "Size"}
                                    )
                                    break
                                end

                                if not u371:IsA("GuiObject") then
                                    break
                                else
                                    dispatch6 = 62
                                end
                            end
                        end

                        if dispatchExit5 then
                            break
                        end
                    end

                    dispatch = 64
                else
                    function promptHeight(a1) -- Line: 1647; upvalues: metrics (val)
                        local v1, v2
                        v1, _, _, v2 = metrics()

                        if a1.Name == "placing" then
                            return v1
                        end

                        return (math.floor(v2 * 0.45 + 0.5))
                    end

                    function restack()
                        -- Line: 1654
                        -- upvalues: u1088 (val), u130 (val), Theme (upval), metrics (val), a1 (val)
                        local margin, v1, v2
                        local v3 = 0
                        local v4 = nil
                        local v5 = nil

                        for i, j in u1088, v4, v5 do
                            u130[j] = v3 + Theme.margin

                            if j.Visible then
                                margin = Theme.margin
                                v2, _, _, v1 = metrics()
                                v3 = v3
                                    + (margin
                                        + (if j.Name ~= "placing" then
                                            math.floor(v1 * 0.45 + 0.5)
                                        else
                                            v2))
                            end

                            a1:refresh(j, "Position")
                        end

                        return v3
                    end

                    function place()
                        -- Line: 1665
                        -- upvalues: decorshow (val), a3 (val), FrameBG (val), Parent (val), a1 (val), u935 (val)
                        -- upvalues: Skin (upval), Theme (upval), u849 (val), restack (val), a4 (val), metrics (val)
                        if decorshow.Parent and a3.Parent and FrameBG.Parent then
                            if decorshow.Visible
                                and not (decorshow.Parent == a3)
                                and Parent
                                and decorshow.Parent == Parent then
                                decorshow.Parent = a3
                                a1:refresh(decorshow, "AnchorPoint")

                                u935.width = 0
                            end

                            if not (decorshow.Parent == a3) then
                                return
                            end

                            local v1 = Skin.scaleOf(a3)
                            local v2 = math.floor(a3.AbsoluteSize.X / v1 + 0.5) - 10
                            local v3 = math.floor((FrameBG.AbsolutePosition.Y + FrameBG.AbsoluteSize.Y - a3.AbsolutePosition.Y) / v1 + 0.5)
                                - Theme.margin
                            local v4 = math.floor(FrameBG.AbsoluteSize.Y / v1 + 0.5)

                            if v2 ~= u935.width then
                                u935.width = v2
                                u935.bottom = v3
                                u935.board = v4

                                a1:refresh(decorshow, "Size")
                                a1:refresh(decorshow, "Position")

                                for i, j in u849 do
                                    a1:refresh(j[1], j[2])
                                end
                            elseif v3 ~= u935.bottom then
                                u935.width = v2
                                u935.bottom = v3
                                u935.board = v4

                                a1:refresh(decorshow, "Size")
                                a1:refresh(decorshow, "Position")

                                for k, n in u849 do
                                    a1:refresh(n[1], n[2])
                                end
                            elseif v4 ~= u935.board then
                                u935.width = v2
                                u935.bottom = v3
                                u935.board = v4

                                a1:refresh(decorshow, "Size")
                                a1:refresh(decorshow, "Position")

                                for m, i5 in u849 do
                                    a1:refresh(i5[1], i5[2])
                                end
                            end

                            v4 = restack()

                            if a4 then
                                local v5
                                _, _, _, v5 = metrics()

                                a4(decorshow.Visible and v5 + v4 + Theme.margin or 0)
                            end
                        end
                    end

                    u155 = false

                    function queue() -- Line: 1696; upvalues: u155 (ref), a1 (val), place (val)
                        if u155 then
                            return
                        end

                        u155 = true
                        task.defer(function() -- Line: 1701; upvalues: u155 (upval), a1 (upval), place (upval)
                            u155 = false

                            if a1.on then
                                place()
                            end
                        end)
                    end

                    a1:connect(
                        decorshow:GetPropertyChangedSignal("Visible"),
                        function()
                            -- Line: 1708
                            -- upvalues: a1 (val), place (val), UserInputService (upval), u989 (val), relayout (val)
                            -- upvalues: hoverCheck (val), u1017 (ref)
                            if a1.on then
                                place()

                                local v1 = true

                                if shared.isMobile ~= true then
                                    v1 = (UserInputService:GetLastInputType())
                                        == Enum.UserInputType.Touch
                                end

                                if v1 ~= u989.touch then
                                    u989.touch = v1
                                    relayout()
                                    hoverCheck()
                                end

                                if u1017 then
                                    return
                                end

                                u1017 = true
                                task.defer(function()
                                    -- Line: 1460
                                    -- upvalues: u1017 (upval), a1 (upval), hoverCheck (upval)
                                    u1017 = false

                                    if a1.on then
                                        hoverCheck()
                                    end
                                end)
                            end
                        end
                    )

                    v5 = u1088
                    v6 = nil
                    v7 = nil
                    local dispatchExit6 = nil

                    for i40, i41 in v5, v6, v7 do
                        local dispatch7 = 65

                        while true do
                            a1:connect(i41:GetPropertyChangedSignal("Visible"), queue)
                            break
                        end

                        if dispatchExit6 then
                            break
                        end
                    end

                    dispatch = 67
                end
            elseif dispatch < 68 then
                stop = decorshow:FindFirstChild("stop")
                dispatch = if not stop then 70 else 68
            else
                dispatch = if not stop:IsA("GuiObject") then 70 else 69
            end
        elseif dispatch < 75 then
            if dispatch < 73 then
                if dispatch < 70 then
                    a1:connect(stop:GetPropertyChangedSignal("Visible"), queueHover)

                    dispatch = 70
                else
                    a1:connect(UserInputService.LastInputTypeChanged, syncMode)

                    a1:connect(
                        UserInputService.InputChanged,
                        function(a1) -- Line: 1723; upvalues: decorshow (val), u989 (val), hoverCheck (val)
                            if a1.UserInputType == Enum.UserInputType.MouseMovement then
                                if decorshow.Visible or u989.hot then
                                    hoverCheck()
                                end
                            end
                        end
                    )

                    a1:connect(GuiService:GetPropertyChangedSignal("SelectedObject"), queueHover)

                    u228 = 0
                    a1:connect(
                        RunService.Heartbeat,
                        function(a1)
                            -- Line: 1730
                            -- upvalues: u228 (ref), decorshow (val), UserInputService (upval), u989 (val)
                            -- upvalues: relayout (val), hoverCheck (val)
                            u228 = u228 + a1

                            if u228 < 0.15 then
                                return
                            end

                            u228 = 0

                            if decorshow.Visible then
                                local v1 = true

                                if shared.isMobile ~= true then
                                    v1 = (UserInputService:GetLastInputType())
                                        == Enum.UserInputType.Touch
                                end

                                if v1 ~= u989.touch then
                                    u989.touch = v1
                                    relayout()
                                    hoverCheck()
                                end
                            end

                            if u989.hot or decorshow.Visible and not u989.touch then
                                hoverCheck()
                            end
                        end
                    )

                    function adoptPlacing(a1_2)
                        -- Line: 1743
                        -- upvalues: u1088 (val), a1 (val), metrics (val), u849 (val), placingGo (upval), Theme (upval)
                        -- upvalues: u130 (val), queue (val), u155 (ref), place (val)
                        if a1_2.Name == "placing"
                            and a1_2:IsA("GuiObject")
                            and not table.find(u1088, a1_2) then
                            local Bold, text, v1, v2, v3
                            a1:clean(a1_2)

                            for i, j in a1_2:GetDescendants() do
                                if not j:IsA("ImageLabel") then
                                    if j:IsA("UIPadding") then
                                        for k, n in {"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"} do
                                            v1 = a1
                                            v2 = UDim.new()

                                            v1:set(j, n, v2)
                                        end
                                    elseif j:IsA("UIListLayout") then
                                        a1:map(
                                            j,
                                            "Padding",
                                            function() -- Line: 1756; upvalues: metrics (upval)
                                                local v1
                                                _, _, v1 = metrics()

                                                return UDim.new(0, v1)
                                            end
                                        )

                                        table.insert(
                                            u849,
                                            {j, "Padding"}
                                        )
                                    elseif j:IsA("GuiButton") then
                                        if j.Name ~= "place" then
                                            v3 = a1
                                            v3:lift(j)

                                            Bold = Enum.FontWeight.Bold
                                            text = Theme.text

                                            v3:label(j, Bold, text)
                                        else
                                            placingGo(a1, j)
                                        end
                                    end
                                elseif a1:isDots(j) then
                                    a1:hide(j)
                                elseif j:IsA("UIPadding") then
                                    for m, i5 in {"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"} do
                                        v1 = a1
                                        v2 = UDim.new()

                                        v1:set(j, i5, v2)
                                    end
                                elseif j:IsA("UIListLayout") then
                                    a1:map(
                                        j,
                                        "Padding",
                                        function() -- Line: 1756; upvalues: metrics (upval)
                                            local v1
                                            _, _, v1 = metrics()

                                            return UDim.new(0, v1)
                                        end
                                    )

                                    table.insert(
                                        u849,
                                        {j, "Padding"}
                                    )
                                elseif j:IsA("GuiButton") then
                                    if j.Name ~= "place" then
                                        v3 = a1
                                        v3:lift(j)

                                        Bold = Enum.FontWeight.Bold
                                        text = Theme.text

                                        v3:label(j, Bold, text)
                                    else
                                        placingGo(a1, j)
                                    end
                                end
                            end

                            table.insert(u1088, 1, a1_2)
                            a1:set(a1_2, "AnchorPoint", (Vector2.new(0, 1)))

                            a1:map(
                                a1_2,
                                "Position",
                                function() -- Line: 1770; upvalues: u130 (upval), a1_2 (val), Theme (upval)
                                    return UDim2.new(0, 0, 0, -(u130[a1_2] or Theme.margin))
                                end
                            )

                            table.insert(
                                u849,
                                {a1_2, "Position"}
                            )

                            a1:map(
                                a1_2,
                                "Size",
                                function() -- Line: 1773; upvalues: a1_2 (val), metrics (upval)
                                    local v1, v2
                                    local new = UDim2.new
                                    v1, _, _, v2 = metrics()

                                    return new(1, 0, 0, if a1_2.Name ~= "placing" then math.floor(v2 * 0.45 + 0.5) else v1)
                                end
                            )

                            table.insert(
                                u849,
                                {a1_2, "Size"}
                            )

                            a1:connect(a1_2:GetPropertyChangedSignal("Visible"), queue)

                            if u155 then
                                return
                            end

                            u155 = true
                            task.defer(function() -- Line: 1701; upvalues: u155 (upval), a1 (upval), place (upval)
                                u155 = false

                                if a1.on then
                                    place()
                                end
                            end)
                        end
                    end

                    u255 = setmetatable(
                        {},
                        {__mode = "k"}
                    )

                    function adoptToggle(a1_2)
                        -- Line: 1780
                        -- upvalues: u255 (val), placingToggle (upval), a1 (val), Skin (upval), metrics (val)
                        -- upvalues: split (val), u849 (val)
                        if a1_2.Name == "transparency"
                            and a1_2:IsA("GuiButton")
                            and not u255[a1_2] then
                            u255[a1_2] = true
                            placingToggle(a1, a1_2)
                            a1:set(a1_2, "ZIndex", 30)

                            local v1 = a1_2

                            for i, j in a1_2:GetDescendants() do
                                if j:IsA("GuiObject") then
                                    a1:set(j, "ZIndex", 31)
                                end

                                if Skin.isText(j) then
                                    a1:fit(j, 0.45, v1)
                                end
                            end

                            a1:set(v1, "AnchorPoint", (Vector2.new(0, 0.5)))

                            a1:map(
                                v1,
                                "Position",
                                function() -- Line: 1796; upvalues: metrics (upval), split (upval)
                                    local v1, v2
                                    _, v1, v2 = metrics()

                                    return UDim2.new(0, v1 + split() + v2, 0.5, 0)
                                end
                            )

                            table.insert(
                                u849,
                                {v1, "Position"}
                            )

                            a1:map(
                                v1,
                                "Size",
                                function() -- Line: 1800; upvalues: metrics (upval), split (upval)
                                    local v1, v2
                                    _, v1 = metrics()
                                    _, v2 = split()

                                    return UDim2.new(0, v2, 1, -v1 * 2)
                                end
                            )

                            table.insert(
                                u849,
                                {v1, "Size"}
                            )

                            a1:connect(
                                v1:GetPropertyChangedSignal("Visible"),
                                function() -- Line: 1805; upvalues: a1 (upval), u849 (upval)
                                    if not a1.on then
                                        return
                                    end

                                    for i, j in u849 do
                                        a1:refresh(j[1], j[2])
                                    end
                                end
                            )
                        end
                    end

                    local dispatchExit7 = nil

                    for i42, i43 in decorshow:GetChildren() do
                        local dispatch8 = 71

                        while true do
                            adoptPlacing(i43)
                            adoptToggle(i43)
                            break
                        end

                        if dispatchExit7 then
                            break
                        end
                    end

                    dispatch = 73
                end
            elseif dispatch < 74 then
                a1:connect(
                    decorshow.ChildAdded,
                    function(a1) -- Line: 1814; upvalues: adoptPlacing (val), adoptToggle (val)
                        adoptPlacing(a1)
                        adoptToggle(a1)
                    end
                )

                a1:connect(a3:GetPropertyChangedSignal("AbsoluteSize"), queue)
                a1:connect(FrameBG:GetPropertyChangedSignal("AbsoluteSize"), queue)
                a1:connect(FrameBG:GetPropertyChangedSignal("AbsolutePosition"), queue)

                CurrentCamera = workspace.CurrentCamera
                dispatch = if not CurrentCamera then 75 else 74
            else
                a1:connect(
                    CurrentCamera:GetPropertyChangedSignal("ViewportSize"),
                    function()
                        -- Line: 1827
                        -- upvalues: u849 (val), a1 (val), decorshow (val), relayout (val), u155 (ref), place (val)
                        for i, j in u849 do
                            a1:refresh(j[1], j[2])
                        end

                        a1:refresh(decorshow, "Size")
                        relayout()

                        if u155 then
                            return
                        end

                        u155 = true
                        task.defer(function() -- Line: 1701; upvalues: u155 (upval), a1 (upval), place (upval)
                            u155 = false

                            if a1.on then
                                place()
                            end
                        end)
                    end
                )

                dispatch = 75
            end
        elseif not (dispatch < 77) then
            if not (dispatch < 78) then
                return
            end

            u155 = true
            task.defer(function() -- Line: 1701; upvalues: u155 (ref), a1 (val), place (val)
                u155 = false

                if a1.on then
                    place()
                end
            end)

            dispatch = 78
        elseif dispatch < 76 then
            a1:onSettings(queue)

            a1:onRevert(function() -- Line: 1837; upvalues: decorshow (val), a3 (val), Parent (val)
                if decorshow.Parent == a3 and Parent and Parent.Parent then
                    decorshow.Parent = Parent
                end
            end)

            place()

            dispatch = if not u155 then 77 else 76
        else
            dispatch = 78
        end
    end
end

local function partCard(a1, a2, a3, a4) -- Line: 1846; upvalues: PartCard (val)
    local v1
    local v2 = a4:FindFirstChild("FrameBG") or a4
    local new = PartCard.new
    local u19 = a1:find(a2, "Garage.Frame")
    local u21 = new(
        a1,
        a3,
        v2,
        a4,
        function(a1_2, a2) -- Line: 1194; upvalues: u19 (val), a1 (val)
            local u2 = nil

            local function consider(a1) -- Line: 1196; upvalues: a2 (val), a1_2 (val), u2 (ref)
                if a1 and a1:IsA("GuiObject") and a1.Visible and 0 < a1.AbsoluteSize.X then
                    local X = a1.AbsolutePosition.X

                    if X < a2 and a1_2 < X + a1.AbsoluteSize.X then
                        local Y = a1.AbsolutePosition.Y
                        u2 = u2 and math.min(u2, Y) or Y
                    end
                end
            end

            local Center = u19 and u19:FindFirstChild("Center")

            for i, j in Center and Center:GetChildren() or {} do
                if j.Name:match("^Slot%d$") then
                    consider(j)
                end
            end

            consider(u19 and a1:find(u19, "Slider.ImageLabel"))

            return u2
        end
    )
    local u25 = setmetatable(
        {},
        {__mode = "k"}
    )
    local _shared = shared
    local equipListWheelZones = shared.equipListWheelZones or {}
    _shared.equipListWheelZones = equipListWheelZones

    table.insert(
        shared.equipListWheelZones,
        function() -- Line: 1868; upvalues: a1 (val), u21 (val)
            local on = a1.on

            if on then
                on = false

                if u21.card.Parent ~= nil then
                    on = u21.card.Visible and u21.overCard == true
                end
            end

            return on
        end
    )

    a1:connect(
        a4:GetPropertyChangedSignal("Position"),
        function() -- Line: 1871; upvalues: a4 (val), u21 (val)
            if 0.25 < a4.Position.Y.Scale then
                u21:hide()
            end
        end
    )

    for i, j in {v2, a4} do
        a1:connect(
            j:GetPropertyChangedSignal("AbsolutePosition"),
            function() -- Line: 1877; upvalues: u21 (val)
                task.defer(function() -- Line: 1878; upvalues: u21 (upval)
                    if u21.card.Visible then
                        u21:place()
                    end
                end)
            end
        )

        a1:connect(
            j:GetPropertyChangedSignal("AbsoluteSize"),
            function() -- Line: 1886; upvalues: u21 (val)
                task.defer(function() -- Line: 1887; upvalues: u21 (upval)
                    u21:refresh()
                end)
            end
        )
    end

    a1:onSettings(function() -- Line: 1892; upvalues: u21 (val)
        u21:refresh()
    end)

    for k, n in {"Hulls", "Turrets", "Guns", "Colour", "Decor", "Ground", "Air"} do
        v1 = a4:FindFirstChild(n)

        if v1 and v1:IsA("GuiObject") then
            a1:connect(
                v1:GetPropertyChangedSignal("Visible"),
                function() -- Line: 1898; upvalues: u21 (val)
                    u21:hide()
                end
            )
        end
    end

    return function(a1_2) -- Line: 1850; upvalues: u25 (val), PartCard (upval), a1 (val), u21 (val)
        if not u25[a1_2] and a1_2:IsA("GuiButton") and PartCard.has(a1_2) then
            u25[a1_2] = true
            a1:connect(
                a1_2.MouseEnter,
                function() -- Line: 1855; upvalues: u21 (upval), a1_2 (val)
                    u21:hover(a1_2)
                end
            )

            a1:connect(
                a1_2.MouseLeave,
                function() -- Line: 1858; upvalues: u21 (upval), a1_2 (val)
                    u21:unhover(a1_2)
                end
            )

            a1:connect(
                a1_2.InputBegan,
                function(a1) -- Line: 1861; upvalues: u21 (upval), a1_2 (val)
                    if a1.UserInputType == Enum.UserInputType.Touch then
                        u21:tap(a1_2)
                    end
                end
            )
        end
    end
end

local function equipLists(a1, a2) -- Line: 1906
    local u5 = setmetatable(
        {},
        {__mode = "k"}
    )

    local function scan() -- Line: 1908; upvalues: u5 (val), a2 (val), a1 (val)
        local frameListCores = shared.frameListCores

        if type(frameListCores) ~= "table" then
            return
        end

        local v1 = nil
        local v2 = nil

        for i, j in frameListCores, v1, v2 do
            if type(j) == "table" and not u5[j] and type(j.buttons) == "function" then
                u5[j] = true

                local function sweep() -- Line: 1916; upvalues: j (val), a2 (upval)
                    for i, j2 in j.buttons() do
                        a2(j2)
                    end
                end

                for k, n in j.buttons() do
                    a2(n)
                end

                if typeof(j.rendered) == "Instance" and j.rendered:IsA("BindableEvent") then
                    a1:connect(
                        j.rendered.Event,
                        function() -- Line: 1923; upvalues: sweep (val)
                            task.defer(sweep)
                        end
                    )
                end
            end
        end
    end

    scan()

    return scan
end

function v1.apply(a1, a2)
    -- Line: 1934
    -- upvalues: Theme (val), Skin (val), GuiService (val), tab (val), subtab (val), partCard (val), equipLists (val)
    -- upvalues: quiet (val), u95 (val), card (val), pager (val), DecorView (val), u82 (val), paintCard (val)
    -- upvalues: searchRow (val), decorBar (val), decorLists (val), colourPage (val)
    local contents, v1, v2
    local u562 = a1:find(a2, "Garage.Frame.Left.Folder.Customise")
    local FrameList = u562

    if FrameList then
        FrameList = u562:FindFirstChild("FrameList")
    end

    if not FrameList then
        return
    end

    a1.fadeOn = true

    local function onScreen() -- Line: 1941; upvalues: FrameList (val)
        local v1 = FrameList:FindFirstAncestorWhichIsA("LayerCollector")

        if not v1 then
            return true
        end

        return FrameList.AbsolutePosition.Y
            < v1.AbsolutePosition.Y + v1.AbsoluteSize.Y
    end

    local v3 = FrameList:FindFirstAncestorWhichIsA("LayerCollector")
    local u29 = if v3 then
        FrameList.AbsolutePosition.Y < v3.AbsolutePosition.Y + v3.AbsoluteSize.Y
    else
        true

    function a1.cornerGate(a1) -- Line: 1949; upvalues: FrameList (val), u29 (ref)
        if a1:IsDescendantOf(FrameList) then
            return function() -- Line: 1951; upvalues: u29 (upval)
                return u29
            end
        end

        return nil
    end

    a1:connect(
        FrameList:GetPropertyChangedSignal("AbsolutePosition"),
        function() -- Line: 1957; upvalues: FrameList (val), u29 (ref), a1 (val)
            local v1 = FrameList:FindFirstAncestorWhichIsA("LayerCollector")
            local v2 = if v1 then
                FrameList.AbsolutePosition.Y
                    < v1.AbsolutePosition.Y + v1.AbsoluteSize.Y
            else
                true

            if v2 ~= u29 then
                u29 = v2
                a1:refreshGated()
            end
        end
    )

    a1:flat(FrameList)

    local u52 = a1:find(a2, "TopBar.FrameBar.FrameBarBG")
    local u57 = a1:find(a2, "Garage.Frame")

    if u52 then
        local u58 = {y = 0}
        local u59 = {}
        local u64 = a1:find(a2, "Garage.Frame.Left")

        a1:map(
            FrameList,
            "Size",
            function(a1) -- Line: 1971; upvalues: u59 (val), u58 (val)
                local X = u59.width and UDim.new(0, u59.width) or a1.X
                return UDim2.new(X.Scale, X.Offset, a1.Y.Scale, a1.Y.Offset - u58.y)
            end
        )

        a1:map(
            FrameList,
            "Position",
            function(a1) -- Line: 1975; upvalues: u58 (val), Theme (upval), u59 (val)
                local v1 = (math.max(0, -u58.y)) + Theme.margin
                local v2 = math.clamp(a1.Y.Scale / 19, 0, 1)
                local X = u59.x and UDim.new(0, u59.x) or a1.X

                return UDim2.new(X.Scale, X.Offset, a1.Y.Scale, (math.floor(v1 * v2 + 0.5)))
            end
        )

        local function align()
            -- Line: 1981
            -- upvalues: u64 (val), u562 (val), FrameList (val), Skin (upval), u59 (val), a1 (val)
            if u64 and u64.Parent and u562.Parent and FrameList.Parent then
                local v1 = Skin.scaleOf(u562)
                local v2 = math.floor(u64.AbsoluteSize.X / v1 + 0.5)
                local v3 = math.floor((u64.AbsolutePosition.X - u562.AbsolutePosition.X) / v1 + FrameList.AnchorPoint.X * v2 + 0.5)

                if v3 ~= u59.x or v2 ~= u59.width then
                    u59.x = v3
                    u59.width = v2

                    a1:refresh(FrameList, "Size")
                    a1:refresh(FrameList, "Position")
                end
            end
        end

        align()

        if u64 then
            for i, j in {"AbsoluteSize", "AbsolutePosition"} do
                a1:connect(
                    u64:GetPropertyChangedSignal(j),
                    function() -- Line: 1997; upvalues: align (val)
                        task.defer(align)
                    end
                )

                a1:connect(
                    u562:GetPropertyChangedSignal(j),
                    function() -- Line: 2000; upvalues: align (val)
                        task.defer(align)
                    end
                )
            end
        end

        local function clearBar()
            -- Line: 2005
            -- upvalues: FrameList (val), u562 (val), u52 (val), a1 (val), Skin (upval), u57 (val), Theme (upval)
            -- upvalues: GuiService (upval), u58 (val)
            if FrameList.Parent and u562.Parent and u52.Parent then
                if 0 < a1:legacyOf(u52, "Size").Y.Scale then
                    return
                end

                local v1 = Skin.scaleOf(u562)
                local v2 = a1:legacyOf(FrameList, "Size")
                local v3 = v2.Y.Scale * u562.AbsoluteSize.Y
                    + v2.Y.Offset * v1
                local v4 = u562.AbsolutePosition.Y
                    + (u57 and Skin.restShift(u57, Theme.bottomRest, -Theme.margin)
                        or 0)
                    - v3
                v2 = u52.AbsolutePosition.Y + u52.AbsoluteSize.Y + Theme.margin + 6
                local success, err = pcall(function() -- Line: 2019; upvalues: GuiService (upval)
                    return GuiService.TopbarInset
                end)

                if success
                    and typeof(err) == "Rect"
                    and 0 < err.Height
                    and FrameList.AbsolutePosition.X < err.Min.X then
                    v2 = math.max(v2, err.Max.Y - GuiService:GetGuiInset().Y + Theme.margin)
                end

                local v5 = math.ceil((v2 - v4) / v1)

                if v5 ~= u58.y then
                    u58.y = v5
                    a1:refresh(FrameList, "Size")
                    a1:refresh(FrameList, "Position")
                end
            end
        end

        task.defer(clearBar)

        a1:connect(
            FrameList:GetPropertyChangedSignal("Position"),
            function() -- Line: 2033; upvalues: clearBar (val)
                task.defer(clearBar)
            end
        )

        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            a1:connect(
                CurrentCamera:GetPropertyChangedSignal("ViewportSize"),
                function() -- Line: 2038; upvalues: clearBar (val)
                    task.defer(clearBar)
                end
            )
        end

        pcall(function() -- Line: 2042; upvalues: a1 (val), GuiService (upval), clearBar (val)
            a1:connect(
                GuiService:GetPropertyChangedSignal("TopbarInset"),
                function() -- Line: 2043; upvalues: clearBar (upval)
                    task.defer(clearBar)
                end
            )
        end)

        a1:connect(
            u562:GetPropertyChangedSignal("AbsoluteSize"),
            function() -- Line: 2047; upvalues: clearBar (val)
                task.defer(clearBar)
            end
        )

        a1:connect(
            u562:GetPropertyChangedSignal("AbsolutePosition"),
            function() -- Line: 2050; upvalues: clearBar (val)
                task.defer(clearBar)
            end
        )

        a1:connect(
            u52:GetPropertyChangedSignal("AbsoluteSize"),
            function() -- Line: 2053; upvalues: clearBar (val)
                task.defer(clearBar)
            end
        )

        a1:connect(
            u52:GetPropertyChangedSignal("AbsolutePosition"),
            function() -- Line: 2056; upvalues: clearBar (val)
                task.defer(clearBar)
            end
        )
    end

    local FrameBG = FrameList:FindFirstChild("FrameBG")

    if FrameBG then
        a1:panel(FrameBG, Theme.panel, Theme.glass)

        local BG = FrameBG:FindFirstChild("BG")

        if BG and a1:isDots(BG) then
            a1:dots(BG)
        end

        local Selector = FrameList:FindFirstChild("Selector")
        local u227 = a1:find(a2, "Garage.Frame.Left")
        local MusicTitle = u227

        if MusicTitle then
            MusicTitle = u227:FindFirstChild("MusicTitle")
        end

        if Selector then
            local u234 = {lift = 0, cut = 0}
            a1:map(
                FrameBG,
                "Position",
                function(a1) -- Line: 2072; upvalues: FrameBG (val), u234 (val)
                    return UDim2.new(FrameBG.AnchorPoint.X, 0, a1.Y.Scale, a1.Y.Offset - u234.lift)
                end
            )

            a1:map(
                FrameBG,
                "Size",
                function(a1) -- Line: 2075; upvalues: u234 (val)
                    return UDim2.new(1, 0, a1.Y.Scale, a1.Y.Offset + u234.lift - u234.cut)
                end
            )

            local function cover()
                -- Line: 2078
                -- upvalues: FrameBG (val), Selector (val), Skin (upval), FrameList (val), u234 (val), u227 (val)
                -- upvalues: MusicTitle (val), Theme (upval), a1 (val)
                if FrameBG.Parent and Selector.Parent then
                    local v1 = Skin.scaleOf(FrameList)
                    local v2 = FrameBG.AbsolutePosition.Y + u234.lift * v1
                    local v3 = FrameBG.AbsolutePosition.Y + FrameBG.AbsoluteSize.Y
                        + u234.cut * v1
                    local v4 = FrameList.AbsolutePosition.Y + FrameList.AbsoluteSize.Y
                    local v5 = 0

                    if u227 and MusicTitle and MusicTitle.Visible and MusicTitle.Text ~= "" then
                        v5 = math.max(0, u227.AbsolutePosition.Y - MusicTitle.AbsolutePosition.Y)
                    end

                    local v6 = math.max(0, (math.ceil((v2 - Selector.AbsolutePosition.Y) / v1 + 6)))
                    v2 = math.max(0, (math.ceil((v3 - v4 + v5) / v1 + Theme.margin)))

                    if v6 ~= u234.lift or v2 ~= u234.cut then
                        u234.lift = v6
                        u234.cut = v2

                        a1:refresh(FrameBG, "Position")
                        a1:refresh(FrameBG, "Size")
                    end
                end
            end

            task.defer(cover)

            a1:connect(
                FrameList:GetPropertyChangedSignal("AbsoluteSize"),
                function() -- Line: 2099; upvalues: cover (val)
                    task.defer(cover)
                end
            )

            if MusicTitle then
                a1:connect(
                    MusicTitle:GetPropertyChangedSignal("Text"),
                    function() -- Line: 2103; upvalues: cover (val)
                        task.defer(cover)
                    end
                )
            end
        end
    end

    local v4 = {"Selector", "Selector2"}
    local v5 = nil
    local v6 = nil
    local v7 = a2

    for k, n in v4, v5, v6 do
        v1 = a1:find(FrameList, n .. ".Folder")

        if v1 then
            for m, i5 in v1:GetChildren() do
                tab(a1, i5)
            end
        end
    end

    for i6, i7 in {"Owned", "Shop", "Unlockables"} do
        subtab(a1, FrameList:FindFirstChild(i7))
    end

    local u518 = partCard(a1, v7, u562, FrameList)
    v5 = equipLists(
        a1,
        function(a1_2) -- Line: 2121; upvalues: quiet (upval), a1 (val)
            quiet(a1, a1_2)
        end
    )
    local v8 = nil
    local v9 = nil

    for i8, i9 in u95, v8, v9 do
        v2 = FrameList:FindFirstChild(i9)

        if v2 then
            contents = v2:FindFirstChild("contents")

            if contents then
                a1:kids(
                    contents,
                    function(a1_2) -- Line: 2129; upvalues: card (upval), a1 (val), u518 (val)
                        card(a1, a1_2, true)
                        u518(a1_2)
                    end
                )

                a1:connect(contents.ChildAdded, v5)
            end

            pager(a1, v2:FindFirstChild("buttons"))
        end
    end

    local Decor = FrameList:FindFirstChild("Decor")

    if Decor then
        local u331 = DecorView.new(a1)
        v9 = nil
        v1 = nil

        for i10, i11 in u82, v9, v1 do
            local u346 = Decor:FindFirstChild(i11)

            if u346 then
                if u346:IsA("ScrollingFrame") then
                    a1:set(u346, "ScrollBarImageColor3", Theme.hint)
                end

                a1:kids(
                    u346,
                    function(a1_2) -- Line: 2147; upvalues: card (upval), a1 (val), u518 (val), u331 (val), u346 (val)
                        card(a1, a1_2)
                        u518(a1_2)

                        if u331 then
                            u331:add(u346, a1_2)
                        end
                    end
                )
            end
        end
    end

    v6 = {"Ground", "Air"}
    v8 = nil
    v9 = nil

    for i12, i13 in v6, v8, v9 do
        v5 = FrameList:FindFirstChild(i13)

        if v5 then
            if v5:IsA("ScrollingFrame") then
                a1:set(v5, "ScrollBarImageColor3", Theme.hint)
            end

            a1:kids(
                v5,
                function(a1_2) -- Line: 2163; upvalues: card (upval), a1 (val), u518 (val)
                    card(a1, a1_2)
                    u518(a1_2)
                end
            )
        end
    end

    local Colour = FrameList:FindFirstChild("Colour")

    if Colour then
        if Colour:IsA("ScrollingFrame") then
            a1:set(Colour, "ScrollBarImageColor3", Theme.hint)
        end

        a1:kids(
            Colour:FindFirstChild("Folder"),
            function(a1_2) -- Line: 2174; upvalues: paintCard (upval), a1 (val)
                paintCard(a1, a1_2)
            end
        )
    end

    searchRow(a1, u562, FrameList)
    decorBar(a1, v7, FrameList, decorLists(a1, FrameList, u562))
    colourPage(a1, FrameList, u562)
end

function v1.roots(a1) -- Line: 2183
    local Garage = a1:FindFirstChild("Garage")
    local Frame = Garage and Garage:FindFirstChild("Frame")
    local v1 = Frame and Frame:FindFirstChild("Left")
    v1 = v1 and v1:FindFirstChild("Folder")
    v1 = v1 and v1:FindFirstChild("Customise")
    v1 = v1 and v1:FindFirstChild("FrameList")

    return {Garage or false, v1 or false}
end

return v1