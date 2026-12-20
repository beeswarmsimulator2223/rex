-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageConcept.Popup
-- Decompile time: 6.30 ms

local Theme = require(script.Parent.Theme)
local Ui = require(script.Parent.Ui)
local u10 = {}
u10.__index = u10

function u10.new(a1, a2, a3) -- Line: 7; upvalues: u10 (val), Ui (val)
    local u6 = setmetatable(
        {},
        u10
    )
    u6.stage = a1
    u6.host = a2
    u6.compact = a1.compact
    u6.catcher = Ui.button(
        {
            Name = "Popup",
            BackgroundTransparency = 1,
            Visible = false,
            Size = UDim2.fromScale(1, 1),
            ZIndex = a3 or 30,
            Parent = a2,
        },
        false
    )

    u6.catcher.Activated:Connect(function() -- Line: 20; upvalues: u6 (val)
        u6:close()
    end)

    return u6
end

function u10.open(a1, a2, a3, a4, a5, a6) -- Line: 26; upvalues: Ui (val), Theme (val)
    local accent, button, ink, v1
    a1:close()

    local v2 = a6 or {}
    local v3 = a1.stage.units or 1
    local AbsolutePosition = a1.host.AbsolutePosition
    local v4 = a1.host.AbsoluteSize.X / v3
    local v5 = a1.host.AbsoluteSize.Y / v3
    local v6 = (a2.AbsolutePosition.X - AbsolutePosition.X) / v3
    local v7 = (a2.AbsolutePosition.Y - AbsolutePosition.Y) / v3
    local v8 = math.max(a2.AbsoluteSize.X / v3, v2.minWidth or 0)
    local v9 = a2.AbsoluteSize.Y / v3
    v3 = if not a1.compact then 36 else 32
    local v10 = math.min(#a3 * v3 + 8, v2.maxHeight or (if not a1.compact then 320 else 220))
    local v11 = v7 + v9 + 4
    local v12 = v11 + v10

    if v5 - 8 < v12 then
        v11 = math.max(8, v7 - v10 - 4)
    end

    v6 = math.clamp(v6, 4, (math.max(4, v4 - v8 - 4)))
    v9 = Ui.new(
        "ScrollingFrame",
        {
            BorderSizePixel = 0,
            ScrollBarThickness = 4,
            BackgroundColor3 = Theme.panelDeep,
            Position = UDim2.fromOffset(v6, v11),
            Size = UDim2.fromOffset(v8, v10),
            CanvasSize = UDim2.new(),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollBarImageColor3 = Theme.lineHeavy,
            ZIndex = a1.catcher.ZIndex + 1,
            Parent = a1.catcher,
        }
    )

    Ui.stroke(v9, Theme.lineStrong, 1)
    Ui.pad(v9, 4, 4, 4, 4)
    Ui.list(v9, Enum.FillDirection.Vertical, 2)

    for i, v in ipairs(a3) do
        v11 = v[1] == a4
        button = Ui.button
        v1 = {Text = v[2]}
        v1.TextSize = if not a1.compact then 13 else 12
        v1.TextXAlignment = Enum.TextXAlignment.Left
        ink = v11 and Theme.ink or Theme.text
        v1.TextColor3 = ink
        accent = v11 and Theme.accent or Theme.panelDeep
        v1.BackgroundColor3 = accent
        v1.Size = UDim2.new(1, 0, 0, v3 - 2)
        v1.LayoutOrder = i
        v1.ZIndex = a1.catcher.ZIndex + 2
        v1.Parent = v9
        v10 = button(v1, not v11 and Theme.tileHover or false)

        Ui.pad(v10, 10, 0, 10, 0)

        v10.Activated:Connect(function() -- Line: 73; upvalues: a1 (val), a5 (val), v (val)
            a1:close()
            a5(v[1])
        end)
    end

    a1.catcher.Visible = true
end

function u10.isOpen(a1) -- Line: 81
    return a1.catcher.Visible
end

function u10:close() -- Line: 85
    for i, v in ipairs(self.catcher:GetChildren()) do
        v:Destroy()
    end

    self.catcher.Visible = false
end

return u10