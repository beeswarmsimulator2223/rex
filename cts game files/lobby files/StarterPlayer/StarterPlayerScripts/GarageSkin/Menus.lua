-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageSkin.Menus
-- Decompile time: 32.68 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Theme = require(script.Parent.Theme)
local Skin = require(script.Parent.Skin)
local v1 = {}
local brightness = Skin.brightness

local function dotsIn(a1, a2) -- Line: 10
    for i, j in a2:GetChildren() do
        if a1:isDots(j) then
            a1:dots(j)
        end
    end
end

local function closeAll() -- Line: 18; upvalues: ReplicatedStorage (val)
    local closeall = ReplicatedStorage:FindFirstChild("closeall")

    if closeall and closeall:IsA("BindableEvent") then
        closeall:Fire()
    end
end

local function title(a1, a2) -- Line: 25; upvalues: Theme (val)
    if not a2 then
        return
    end

    a1:text(a2, Enum.FontWeight.Bold, Theme.text)
    a1:upper(a2)
    a1:fit(a2, 0.6)
end

local function dropdown(a1, a2) -- Line: 34; upvalues: Theme (val)
    if not a2 then
        return
    end

    a1:set(a2, "BackgroundColor3", Theme.panel)
    a1:set(a2, "BackgroundTransparency", 0)
    a1:flat(a2)

    if a2:IsA("ScrollingFrame") then
        a1:set(a2, "ScrollBarImageColor3", Theme.hint)
    end

    local Template = a2:FindFirstChild("Template")

    if not Template then
        Template = a2:FindFirstChild("template")
    end

    a1:kids(
        a2,
        function(a1_2) -- Line: 45; upvalues: Template (val), a1 (val)
            if a1_2 ~= Template and a1_2:IsA("GuiButton") then
                a1:input(a1_2, nil, true)
                a1:fit(a1_2, 0.5)
            end
        end
    )
end

local function codes(a1, a2) -- Line: 53; upvalues: Theme (val), dotsIn (val), brightness (val), closeAll (val)
    local v1 = a1:find(a2, "Garage.Codes")

    if not v1 then
        return
    end

    a1:panel(v1, Theme.panel, Theme.glass)
    dotsIn(a1, v1)

    local Title = v1:FindFirstChild("Title")

    if Title then
        a1:text(Title, Enum.FontWeight.Bold, Theme.text)
        a1:upper(Title)
        a1:fit(Title, 0.6)
    end

    local Scale = Title and Title.Size.Y.Scale or 0.125
    a1:divider(v1, (UDim2.new(0, 0, Scale, 0)))

    local v2 = v1:FindFirstChild("Entry")

    if v2 then
        a1:input(v2)
        a1:recess(v2)

        local u80 = a1:outline(v2, Theme.accent, 1)
        local SkinEdge = v2:FindFirstChild("SkinEdge")

        local function focus(a1) -- Line: 70; upvalues: u80 (val), SkinEdge (val)
            u80.Enabled = a1

            if SkinEdge then
                SkinEdge.Enabled = not a1
            end
        end

        local v3 = v2:IsFocused()
        u80.Enabled = v3

        if SkinEdge then
            SkinEdge.Enabled = not v3
        end

        a1:connect(
            v2.Focused,
            function() -- Line: 77; upvalues: u80 (val), SkinEdge (val)
                u80.Enabled = true

                if SkinEdge then
                    SkinEdge.Enabled = false
                end
            end
        )

        a1:connect(
            v2.FocusLost,
            function() -- Line: 80; upvalues: u80 (val), SkinEdge (val)
                u80.Enabled = false

                if SkinEdge then
                    SkinEdge.Enabled = true
                end
            end
        )
    end

    v2 = v1:FindFirstChild("Submit")

    if v2 then
        a1:button(v2, Theme.second, Theme.text)
        a1:upper(v2)
        a1:fit(v2, 0.45)

        a1:map(
            v2,
            "BackgroundColor3",
            function(a1) -- Line: 89; upvalues: brightness (upval), Theme (upval)
                return 0.5 < (brightness(a1)) and Theme.second or Theme.off
            end
        )

        a1:autoFade(v2)
    end

    a1:text(v1:FindFirstChild("Info"), Enum.FontWeight.Medium, Theme.text2)

    v2 = a1:make(
        "TextButton",
        {
            Name = "SkinClose",
            AutoButtonColor = false,
            Text = "X",
            ZIndex = 5,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.fromScale(1, Scale),
            Parent = v1,
        }
    )
    a1:make(
        "UIAspectRatioConstraint",
        {AspectRatio = 1, DominantAxis = Enum.DominantAxis.Height, Parent = v2}
    )

    a1:closeX(v2)
    a1:connect(v2.Activated, closeAll)
end

local function randomize(a1, a2)
    -- Line: 110
    -- upvalues: Theme (val), dotsIn (val), dropdown (val), brightness (val), Skin (val)
    local Detail, Title_3, v1
    local v2 = a1:find(a2, "Garage.Randomize")

    if not v2 then
        return
    end

    a1:panel(v2, Theme.panel, Theme.glass)
    dotsIn(a1, v2)

    local Title = v2:FindFirstChild("Title")

    if Title then
        if Title then
            a1:text(Title, Enum.FontWeight.Bold, Theme.text)
            a1:upper(Title)
            a1:fit(Title, 0.6)
        end

        a1:divider(Title)
        a1:closeX((Title:FindFirstChild("Close")))
    end

    for i, j in {"MinTier", "MaxTier"} do
        v1 = v2:FindFirstChild(j)

        if v1 then
            a1:lift(v1)
            a1:label(v1, Enum.FontWeight.Medium, Theme.text)
            a1:fit(v1, 0.5)

            Title_3 = v1:FindFirstChild("Title")
            a1:text(Title_3, Enum.FontWeight.Bold, Theme.accent)
            a1:fit(Title_3, 0.75)

            Detail = v1:FindFirstChild("Detail")
            a1:text(Detail, Enum.FontWeight.Bold, Theme.hint)
            a1:fit(Detail, 0.4, v1)
            dropdown(a1, v1:FindFirstChild("Options"))
        end
    end

    local Options = v2:FindFirstChild("Options")

    if Options then
        local Title_2

        for k, n in {"All", "Turret", "Gun", "Hull"} do
            local u87 = Options:FindFirstChild(n)

            if u87 then
                a1:flat(u87)
                a1:label(u87, Enum.FontWeight.Bold, Theme.panel)

                a1:map(
                    u87,
                    "BackgroundColor3",
                    function(a1, a2) -- Line: 145; upvalues: Theme (upval)
                        return not (a2.Text == "") and Theme.accent or Theme.line
                    end
                )

                a1:autoFade(u87)

                a1:connect(
                    u87:GetPropertyChangedSignal("Text"),
                    function() -- Line: 149; upvalues: a1 (val), u87 (val)
                        a1:refresh(u87, "BackgroundColor3")
                    end
                )

                a1:fit(u87, 0.6)

                Title_2 = u87:FindFirstChild("Title")
                a1:text(Title_2, Enum.FontWeight.Bold, Theme.text2)
                a1:fit(Title_2, 0.75)
            end
        end
    end

    local Randomize = v2:FindFirstChild("Randomize")

    if Randomize then
        a1:flat(Randomize)
        a1:label(Randomize, Enum.FontWeight.Bold, Theme.text)
        a1:upper(Randomize)
        a1:fit(Randomize, 0.42)

        a1:map(
            Randomize,
            "BackgroundColor3",
            function(a1) -- Line: 165; upvalues: brightness (upval), Theme (upval)
                return 0.5 < (brightness(a1)) and Theme.go or Theme.off
            end
        )

        a1:map(
            Randomize,
            "BackgroundTransparency",
            function(a1) -- Line: 168; upvalues: Skin (upval), Randomize (val)
                if a1 >= 0.3 then
                    return Skin.faded(0.4)
                end

                return Skin.neutral(Randomize.BackgroundColor3) and Skin.faded(0) or 0
            end
        )

        a1:track(Randomize, "BackgroundTransparency")

        a1:connect(
            Randomize:GetPropertyChangedSignal("BackgroundColor3"),
            function() -- Line: 175; upvalues: a1 (val), Randomize (val)
                a1:refresh(Randomize, "BackgroundTransparency")
            end
        )

        a1:map(
            Randomize,
            "TextTransparency",
            function(a1) -- Line: 178
                if a1 < 0.25 then
                    return 0
                end

                return 0.4
            end
        )
    end
end

local function penList(a1, a2) -- Line: 184; upvalues: Theme (val), dropdown (val)
    local v1
    local v2 = a1:find(a2, "Garage.PenSimList")

    if not v2 then
        return
    end

    a1:panel(v2, Theme.panel, Theme.glass)

    local Items = v2:FindFirstChild("Items")

    if Items then
        a1:set(Items, "BackgroundTransparency", 1)
        a1:set(Items, "BorderSizePixel", 0)
        a1:set(Items, "ScrollBarImageColor3", Theme.hint)
        a1:set(Items, "ScrollBarThickness", 3)

        local UIListLayout = Items:FindFirstChildOfClass("UIListLayout")

        if UIListLayout then
            a1:set(UIListLayout, "Padding", (UDim.new(0, 4)))
        end

        local Template = Items:FindFirstChild("Template")
        a1:kids(
            Items,
            function(a1_2) -- Line: 201; upvalues: Template (val), a1 (val), Theme (upval)
                if a1_2 ~= Template and a1_2:IsA("TextButton") then
                    a1:tile(a1_2, Theme.tile)
                    a1:set(a1_2, "FontFace", Theme.bold)
                    a1:set(a1_2, "TextColor3", Theme.text)
                    a1:set(a1_2, "TextStrokeTransparency", 1)

                    local UIPadding = a1_2:FindFirstChildOfClass("UIPadding")

                    if UIPadding then
                        a1:set(UIPadding, "PaddingLeft", (UDim.new(0, 10)))
                    end

                    a1:fit(a1_2, 0.5)
                end
            end
        )
    end

    for i, j in {"SearchBox", "Tier", "Secondary"} do
        v1 = v2:FindFirstChild(j)

        if v1 then
            a1:input(v1)
            a1:fit(v1, 0.45)
        end
    end

    local Tier = v2:FindFirstChild("Tier")

    if Tier then
        dropdown(a1, Tier:FindFirstChild("Options"))
    end

    a1:closeX((v2:FindFirstChild("Close")))
end

function v1.garage(a1, a2) -- Line: 230; upvalues: codes (val), randomize (val), penList (val)
    a1.fadeOn = true
    codes(a1, a2)
    randomize(a1, a2)
    penList(a1, a2)
end

function v1.garageRoots(a1) -- Line: 237
    return {a1:FindFirstChild("Garage") or false}
end

local function prefixed(a1, a2) -- Line: 241; upvalues: Skin (val), brightness (val)
    local v1 = Skin.escape(a1)
    local v2, v3 = v1:match("^(%b[])(.*)$")

    if not v2 then
        return v1
    end

    if (brightness(a2)) < 0.35 then
        a2 = a2:Lerp(Color3.new(1, 1, 1), 0.5)
    end

    return string.format("<font color=\"#%s\">%s</font>%s", a2:ToHex(), v2, v3)
end

local function entry(a1, a2) -- Line: 253; upvalues: Theme (val), prefixed (val)
    if a2:IsA("TextButton") and a2.Name ~= "template" then
        a1:set(a2, "BackgroundTransparency", 0)
        a1:set(a2, "BackgroundColor3", Theme.tile)

        local UIStroke = a2:FindFirstChild("UIStroke")
        local v1 = a2

        for i, j in a2:GetChildren() do
            if not j:IsA("UIStroke") then
                if j:IsA("UIGradient") then
                    a1:set(j, "Enabled", false)
                elseif j:IsA("UICorner") then
                    a1:square(j)
                elseif j.ClassName == "UIShadow" then
                    a1:set(j, "Enabled", false)
                end
            elseif j ~= UIStroke or j:IsA("UIGradient") then
                a1:set(j, "Enabled", false)
            elseif j:IsA("UICorner") then
                a1:square(j)
            elseif j.ClassName == "UIShadow" then
                a1:set(j, "Enabled", false)
            end
        end

        if UIStroke then
            a1:set(UIStroke, "Color", Theme.accent)
            a1:set(UIStroke, "Thickness", 2)
            a1:set(UIStroke, "Transparency", 0)
            a1:set(UIStroke, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
            a1:inner(UIStroke, v1)
        end

        local header = v1:FindFirstChild("header")

        if header then
            a1:label(header, Enum.FontWeight.Bold, Theme.text)
            a1:set(header, "RichText", true)

            a1:map(
                header,
                "Text",
                function(a1_2) -- Line: 282; upvalues: UIStroke (val), a1 (val), Theme (upval), prefixed (upval)
                    return prefixed(a1_2, UIStroke and a1:legacyOf(UIStroke, "Color") or Theme.accent)
                end
            )

            if UIStroke then
                a1:connect(
                    UIStroke:GetPropertyChangedSignal("Color"),
                    function() -- Line: 287; upvalues: a1 (val), header (val)
                        task.defer(function() -- Line: 288; upvalues: a1 (upval), header (upval)
                            a1:refresh(header, "Text")
                        end)
                    end
                )
            end
        end

        a1:label(v1:FindFirstChild("date"), Enum.FontWeight.Medium, Theme.hint)
    end
end

function v1.changelogs(a1, a2) -- Line: 297; upvalues: Theme (val), prefixed (val), entry (val)
    local changelogs = a2:FindFirstChild("changelogs")
    local Background = changelogs and changelogs:FindFirstChild("Background")

    if not Background then
        return
    end

    a1:dots((Background:FindFirstChild("ImageLabel")))

    local u25 = a1:find(Background, "updateheader.label")

    if u25 then
        a1:set(u25, "BackgroundColor3", Theme.panel)
        a1:set(u25, "BackgroundTransparency", 0)
        a1:flat(u25)
        a1:label(u25, Enum.FontWeight.Bold, Theme.text)
        a1:set(u25, "RichText", true)

        a1:map(
            u25,
            "Text",
            function(a1_2) -- Line: 311; upvalues: prefixed (upval), a1 (val), u25 (val)
                return prefixed(a1_2, a1:legacyOf(u25, "BackgroundColor3"))
            end
        )

        a1:map(
            u25,
            "TextColor3",
            function() -- Line: 314; upvalues: Theme (upval)
                return Theme.text
            end
        )

        a1:connect(
            u25:GetPropertyChangedSignal("BackgroundColor3"),
            function() -- Line: 317; upvalues: a1 (val), u25 (val)
                task.defer(function() -- Line: 318; upvalues: a1 (upval), u25 (upval)
                    a1:refresh(u25, "Text")
                end)
            end
        )
    end

    local v1 = a1:find(Background, "top.close")

    if v1 then
        a1:closeX(v1)
    end

    local top = Background:FindFirstChild("top")
    local updateheader = Background:FindFirstChild("updateheader")

    if top and updateheader then
        a1:offset(
            top,
            "Position",
            function() -- Line: 330; upvalues: a1 (val), updateheader (val), top (val)
                return UDim2.new((a1:legacyOf(updateheader, "Position")).X.Scale + (1 - updateheader.AnchorPoint.X) * updateheader.Size.X.Scale - ((a1:legacyOf(top, "Position")).X.Scale + (1 - top.AnchorPoint.X) * top.Size.X.Scale), 0, 0, 0)
            end
        )
    end

    local changes = Background:FindFirstChild("changes")

    if changes then
        a1:kids(
            changes,
            function(a1_2) -- Line: 340; upvalues: entry (upval), a1 (val)
                entry(a1, a1_2)
            end
        )
    end
end

function v1.changelogsRoots(a1) -- Line: 346
    return {a1:FindFirstChild("changelogs") or false}
end

local function helpText(a1, a2) -- Line: 350; upvalues: Skin (val), Theme (val), brightness (val)
    if not Skin.isText(a2) then
        return
    end

    local TextColor3 = a2.TextColor3

    if not Skin.near(TextColor3, Theme.accent) then
        local B = TextColor3.B

        if not (TextColor3.R + 0.1 < B) then
            if 0.9 < (brightness(TextColor3)) then
                a1:label(a2, Enum.FontWeight.Bold, Theme.text)
                return
            end

            a1:label(a2, Enum.FontWeight.Medium, Theme.text2)

            return
        end
    end

    a1:label(a2, Enum.FontWeight.Bold, Theme.accent)
end

function v1.help(a1, a2) -- Line: 364; upvalues: Theme (val), Skin (val), helpText (val)
    local HelpGui = a2:FindFirstChild("HelpGui")

    if not HelpGui then
        return
    end

    local Close = HelpGui:FindFirstChild("Close")

    if Close then
        a1:closeX(Close)
    end

    local Header = HelpGui:FindFirstChild("Header")

    if Header then
        a1:set(Header, "BackgroundColor3", Theme.panel)
        a1:set(Header, "BackgroundTransparency", 0)
        a1:flat(Header)
        a1:label(Header, Enum.FontWeight.Bold, Theme.text)
    end

    local function factor() -- Line: 380; upvalues: HelpGui (val)
        return (math.clamp(HelpGui.AbsoluteSize.Y / 720, 0.6, 1))
    end

    local u46 = {}

    local function shrink(a1_2) -- Line: 384; upvalues: Skin (upval), u46 (val), a1 (val), HelpGui (val)
        if Skin.isText(a1_2) and not a1_2.TextScaled then
            table.insert(u46, a1_2)

            a1:map(
                a1_2,
                "TextSize",
                function(a1) -- Line: 387; upvalues: HelpGui (upval)
                    return (math.max(8, (math.floor(a1 * (math.clamp(HelpGui.AbsoluteSize.Y / 720, 0.6, 1)) + 0.5))))
                end
            )
        end
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        a1:connect(
            CurrentCamera:GetPropertyChangedSignal("ViewportSize"),
            function() -- Line: 394; upvalues: u46 (val), a1 (val)
                task.defer(function() -- Line: 395; upvalues: u46 (upval), a1 (upval)
                    for i, j in u46 do
                        a1:refresh(j, "TextSize")
                    end
                end)
            end
        )
    end

    local ScrollingFrame = HelpGui:FindFirstChild("ScrollingFrame")

    if ScrollingFrame then
        local Bold_2, line, text_2

        for i, j in ScrollingFrame:GetDescendants() do
            if Skin.isText(j) and not j.TextScaled then
                table.insert(u46, j)

                a1:map(
                    j,
                    "TextSize",
                    function(a1) -- Line: 387; upvalues: HelpGui (val)
                        return (math.max(8, (math.floor(a1 * (math.clamp(HelpGui.AbsoluteSize.Y / 720, 0.6, 1)) + 0.5))))
                    end
                )
            end
        end

        a1:set(ScrollingFrame, "BackgroundColor3", Theme.panel)
        a1:set(ScrollingFrame, "BackgroundTransparency", 0)
        a1:flat(ScrollingFrame)
        a1:set(ScrollingFrame, "ScrollBarImageColor3", Theme.hint)

        for k, n in ScrollingFrame:GetChildren() do
            if not n:IsA("Frame") then
                if n:IsA("Frame") then
                    a1:set(n, "BackgroundTransparency", 1)
                    a1:flat(n)

                    for m, i5 in n:GetChildren() do
                        if not i5:IsA("ImageLabel") then
                            helpText(a1, i5)
                        else
                            a1:set(i5, "ImageTransparency", 0.8)
                        end
                    end
                elseif n.Name ~= "FAQ" then
                    helpText(a1, n)
                else
                    Bold_2 = Enum.FontWeight.Bold
                    text_2 = Theme.text

                    a1:label(n, Bold_2, text_2)
                end
            elseif n.Name:match("^Line") then
                line = Theme.line
                a1:set(n, "BackgroundColor3", line)
            elseif n:IsA("Frame") then
                a1:set(n, "BackgroundTransparency", 1)
                a1:flat(n)

                for i6, i7 in n:GetChildren() do
                    if not i7:IsA("ImageLabel") then
                        helpText(a1, i7)
                    else
                        a1:set(i7, "ImageTransparency", 0.8)
                    end
                end
            elseif n.Name ~= "FAQ" then
                helpText(a1, n)
            else
                Bold_2 = Enum.FontWeight.Bold
                text_2 = Theme.text

                a1:label(n, Bold_2, text_2)
            end
        end
    end

    local Gui = HelpGui:FindFirstChild("Gui")

    if Gui then
        a1:plate(Gui, Theme.panel)
        a1:label(Gui:FindFirstChild("Header"), Enum.FontWeight.Bold, Theme.text)
        a1:label(Gui:FindFirstChild("Body"), Enum.FontWeight.Medium, Theme.text2)

        local v1 = Gui:FindFirstChild("Line")

        if v1 then
            a1:set(v1, "BackgroundColor3", Theme.line)
        end
    end

    local KB = HelpGui:FindFirstChild("KB")

    if KB then
        local Bold_4, text_4, tile
        a1:set(KB, "ImageColor3", (Color3.fromRGB(58, 58, 58)))

        for i8, i9 in KB:GetChildren() do
            if i9:IsA("TextButton") then
                tile = Theme.tile
                a1:tile(i9, tile)

                for i10, i11 in i9:GetChildren() do
                    if i11:IsA("TextLabel") then
                        Bold_4 = Enum.FontWeight.Bold
                        text_4 = Theme.text

                        a1:label(i11, Bold_4, text_4)
                    end
                end
            end
        end
    end

    local Gamepad = HelpGui:FindFirstChild("Gamepad")

    if Gamepad then
        local Bold_5

        for i12, i13 in Gamepad:GetDescendants() do
            if Skin.isText(i13) then
                Bold_5 = Enum.FontWeight.Bold
                a1:label(i13, Bold_5, nil)
            end
        end
    end
end

function v1.helpRoots(a1) -- Line: 465
    return {a1:FindFirstChild("HelpGui") or false}
end

return v1