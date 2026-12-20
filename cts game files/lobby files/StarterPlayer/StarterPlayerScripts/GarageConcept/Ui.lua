-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageConcept.Ui
-- Decompile time: 12.29 ms

local TweenService = game:GetService("TweenService")
local Theme = require(script.Parent.Theme)
local u10 = {}

function u10.new(a1, a2, a3) -- Line: 7
    local v1 = Instance.new(a1)
    local v2 = nil
    local _pairs = pairs

    for k, v in _pairs(
        a2 or {}
    ) do
        if k ~= "Parent" then
            v1[k] = v
        else
            v2 = v
        end
    end

    local _ipairs = ipairs

    for i, i2 in _ipairs(
        a3 or {}
    ) do
        i2.Parent = v1
    end

    if v2 then
        v1.Parent = v2
    end

    return v1
end

function u10.stroke(a1, a2, a3, a4) -- Line: 26; upvalues: u10 (val), Theme (val)
    return u10.new(
        "UIStroke",
        {
            Color = a2 or Theme.line,
            Thickness = a3 or 1,
            Transparency = a4 or 0,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            LineJoinMode = Enum.LineJoinMode.Miter,
            Parent = a1,
        }
    )
end

function u10.pad(a1, a2, a3, a4, a5) -- Line: 37; upvalues: u10 (val)
    return u10.new(
        "UIPadding",
        {
            PaddingLeft = UDim.new(0, a2 or 0),
            PaddingTop = UDim.new(0, a3 or a2 or 0),
            PaddingRight = UDim.new(0, a4 or a2 or 0),
            PaddingBottom = UDim.new(0, a5 or a3 or a2 or 0),
            Parent = a1,
        }
    )
end

function u10.list(a1, a2, a3, a4, a5) -- Line: 47; upvalues: u10 (val)
    return u10.new(
        "UIListLayout",
        {
            FillDirection = a2 or Enum.FillDirection.Vertical,
            Padding = UDim.new(0, a3 or 0),
            HorizontalAlignment = a4 or Enum.HorizontalAlignment.Left,
            VerticalAlignment = a5 or Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = a1,
        }
    )
end

function u10.frame(a1) -- Line: 58; upvalues: Theme (val), u10 (val)
    local v1 = {BackgroundTransparency = 0, BorderSizePixel = 0, BackgroundColor3 = Theme.panel}
    local _pairs = pairs

    for k, v in _pairs(
        a1 or {}
    ) do
        v1[k] = v
    end

    return u10.new("Frame", v1)
end

function u10.text(a1) -- Line: 70; upvalues: Theme (val), u10 (val)
    local v1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextSize = 13,
        Text = "",
        FontFace = Theme.bold,
        TextColor3 = Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }
    local _pairs = pairs

    for k, v in _pairs(
        a1 or {}
    ) do
        v1[k] = v
    end

    return u10.new("TextLabel", v1)
end

function u10.image(a1) -- Line: 88; upvalues: u10 (val)
    local v1 = {BackgroundTransparency = 1, BorderSizePixel = 0, ScaleType = Enum.ScaleType.Fit}
    local _pairs = pairs

    for k, v in _pairs(
        a1 or {}
    ) do
        v1[k] = v
    end

    return u10.new("ImageLabel", v1)
end

function u10.button(a1, a2) -- Line: 100; upvalues: Theme (val), u10 (val), TweenService (val)
    local v1 = {
        AutoButtonColor = false,
        BorderSizePixel = 0,
        TextSize = 13,
        Text = "",
        BackgroundColor3 = Theme.tile,
        FontFace = Theme.bold,
        TextColor3 = Theme.text,
    }
    local _pairs = pairs

    for k, v in _pairs(
        a1 or {}
    ) do
        v1[k] = v
    end

    local u29 = u10.new("TextButton", v1)
    local BackgroundColor3 = u29.BackgroundColor3
    local tileHover = a2

    if tileHover == nil then
        tileHover = Theme.tileHover
    end

    if tileHover then
        u29.MouseEnter:Connect(function()
            -- Line: 120
            -- upvalues: u29 (val), BackgroundColor3 (ref), TweenService (upval), tileHover (ref)
            if u29:GetAttribute("locked") then
                return
            end

            BackgroundColor3 = u29.BackgroundColor3
            TweenService:Create(
                u29,
                TweenInfo.new(0.08),
                {BackgroundColor3 = tileHover}
            ):Play()
        end)

        u29.MouseLeave:Connect(function()
            -- Line: 127
            -- upvalues: u29 (val), TweenService (upval), BackgroundColor3 (ref)
            if u29:GetAttribute("locked") then
                return
            end

            TweenService:Create(
                u29,
                TweenInfo.new(0.12),
                {BackgroundColor3 = BackgroundColor3}
            ):Play()
        end)
    end

    return u29
end

function u10.slashes(a1) -- Line: 137; upvalues: Theme (val), u10 (val)
    local v1 = {
        Text = "//",
        TextSize = 15,
        FontFace = Theme.number,
        TextColor3 = Theme.accent,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextTruncate = Enum.TextTruncate.None,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.new(0, 0, 1, 0),
    }
    local _pairs = pairs

    for k, v in _pairs(
        a1 or {}
    ) do
        v1[k] = v
    end

    return u10.text(v1)
end

function u10.heading(a1, a2) -- Line: 154; upvalues: Theme (val), u10 (val)
    local v1 = {
        TextSize = 12,
        RichText = true,
        Text = a1,
        FontFace = Theme.heavy,
        TextColor3 = Theme.textDim,
        Size = UDim2.new(1, 0, 0, 22),
    }
    local _pairs = pairs

    for k, v in _pairs(
        a2 or {}
    ) do
        v1[k] = v
    end

    return u10.text(v1)
end

function u10.spaced(a1) -- Line: 169
    local v1 = {}
    local v2 = #a1

    for i = 1, v2 do
        table.insert(v1, (string.sub(a1, i, i)))
    end

    return table.concat(v1, " ")
end

function u10.hex(a1) -- Line: 177
    return string.format("#%02x%02x%02x", math.floor(a1.R * 255 + 0.5), math.floor(a1.G * 255 + 0.5), (math.floor(a1.B * 255 + 0.5)))
end

function u10.headingText(a1) -- Line: 181; upvalues: u10 (val), Theme (val)
    return string.format("%s  <font color=\"%s\" family=\"%s\">//</font>", a1, u10.hex(Theme.accent), Theme.mono)
end

function u10.compact(a1) -- Line: 185
    local v1
    local v2 = tonumber(a1) or 0
    local v3 = math.abs(v2)

    for i, v in ipairs({{1000000000000, "T"}, {1000000000, "B"}, {1000000, "M"}, {1000, "K"}}) do
        if v[1] <= v3 then
            v1 = v2 / v[1]
            return (if not (100 <= (math.abs(v1))) then if not (10 <= (math.abs(v1))) then string.format("%.2f", v1) else string.format("%.1f", v1) else string.format("%d", (math.floor(v1 + 0.5)))):gsub("%.?0+$", "")
                .. v[2]
        end
    end

    return (tostring((math.floor(v2 + 0.5))))
end

function u10.commas(a1) -- Line: 207
    local v1
    local v2 = tostring((math.floor((tonumber(a1)) or 0)))

    if v2:sub(1, 1) == "-" then
        v2 = v2:sub(2)
    end

    local v3 = v2:reverse():gsub("(%d%d%d)", "%1,"):reverse()

    if v3:sub(1, 1) == "," then
        v3 = v3:sub(2)
    end

    return (if not v1 then "" else "-") .. v3
end

function u10.clear(a1, a2) -- Line: 220
    local v1 = a2

    for i, v in ipairs(a1:GetChildren()) do
        if not v1 then
            if not v:IsA("UIListLayout")
                and not v:IsA("UIGridLayout")
                and not v:IsA("UIPadding")
                and not v:IsA("UIStroke") then
                v:Destroy()
            end
        elseif not v:IsA(v1)
            and not v:IsA("UIListLayout")
            and not v:IsA("UIGridLayout")
            and not v:IsA("UIPadding")
            and not v:IsA("UIStroke") then
            v:Destroy()
        end
    end
end

function u10.maid() -- Line: 228
    return {
        items = {},
        give = function(a1, a2) -- Line: 230
            table.insert(a1.items, a2)
            return a2
        end,
        clean = function(a1) -- Line: 234
            local v1
            local v2 = a1

            for i = #a1.items, 1, -1 do
                v1 = v2.items[i]

                if typeof(v1) == "RBXScriptConnection" then
                    v1:Disconnect()
                elseif typeof(v1) == "Instance" then
                    v1:Destroy()
                elseif type(v1) == "function" then
                    v1()
                end

                v2.items[i] = nil
            end
        end,
    }
end

return u10