-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageConcept.Dialog
-- Decompile time: 12.27 ms

local Theme = require(script.Parent.Theme)
local Ui = require(script.Parent.Ui)
local u10 = {}
u10.__index = u10

function u10.new(a1) -- Line: 7; upvalues: u10 (val), Ui (val), Theme (val)
    local u4 = setmetatable(
        {},
        u10
    )
    u4.stage = a1
    u4.compact = a1.compact
    u4.maid = Ui.maid()
    u4.callback = nil
    u4.blocker = Ui.button(
        {
            Name = "Dialog",
            BackgroundTransparency = 0.3,
            Visible = false,
            ZIndex = 50,
            BackgroundColor3 = Theme.dim,
            Size = UDim2.fromScale(1, 1),
            Parent = a1.root,
        },
        false
    )
    local compact = u4.compact
    local v1 = Ui.frame({
        Active = true,
        BackgroundColor3 = Theme.panelDeep,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(if not compact then 460 else 380, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = u4.blocker,
    })

    Ui.stroke(v1, Theme.lineStrong, 1)
    Ui.list(v1, Enum.FillDirection.Vertical, 0)

    u4.card = v1
    u4.bar = Ui.frame({
        LayoutOrder = 0,
        BackgroundColor3 = Theme.accent,
        Size = UDim2.new(1, 0, 0, 3),
        Parent = v1,
    })
    local v2 = Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = v1,
    })

    Ui.pad(v2, if not compact then 22 else 16, if not compact then 18 else 14, if not compact then 22 else 16, if not compact then 18 else 14)
    Ui.list(v2, Enum.FillDirection.Vertical, if not compact then 10 else 8)

    u4.body = v2
    u4.kicker = Ui.text({
        Text = "",
        RichText = true,
        TextSize = 11,
        LayoutOrder = 1,
        FontFace = Theme.heavy,
        TextColor3 = Theme.textDim,
        Size = UDim2.new(1, 0, 0, 14),
        Parent = v2,
    })
    u4.title = Ui.text({
        Text = "",
        TextWrapped = true,
        LayoutOrder = 2,
        TextSize = if not compact then 22 else 18,
        FontFace = Theme.heavy,
        TextTruncate = Enum.TextTruncate.None,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, if not compact then 26 else 20),
        Parent = v2,
    })
    u4.message = Ui.text({
        Text = "",
        RichText = true,
        TextWrapped = true,
        LayoutOrder = 3,
        TextSize = if not compact then 13 else 12,
        FontFace = Theme.medium,
        TextColor3 = Theme.textDim,
        TextTruncate = Enum.TextTruncate.None,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 16),
        Parent = v2,
    })
    u4.rows = Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 4,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = v2,
    })

    Ui.list(u4.rows, Enum.FillDirection.Vertical, 6)

    u4.input = Ui.new(
        "TextBox",
        {
            Text = "",
            PlaceholderText = "",
            ClearTextOnFocus = false,
            TextSize = 14,
            BorderSizePixel = 0,
            LayoutOrder = 5,
            Visible = false,
            PlaceholderColor3 = Color3.fromRGB(125, 125, 125),
            FontFace = Theme.bold,
            TextColor3 = Theme.text,
            TextXAlignment = Enum.TextXAlignment.Left,
            BackgroundColor3 = Color3.fromRGB(22, 22, 22),
            Size = UDim2.new(1, 0, 0, if not compact then 44 else 40),
            Parent = v2,
        }
    )
    Ui.pad(u4.input, 12, 0, 12, 0)

    u4.inputStroke = Ui.stroke(u4.input, Color3.fromRGB(46, 46, 46), 1)
    u4.errorLabel = Ui.text({
        Text = "",
        TextSize = 12,
        LayoutOrder = 6,
        Visible = false,
        TextColor3 = Theme.due,
        Size = UDim2.new(1, 0, 0, 14),
        Parent = v2,
    })
    v1 = Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 7,
        Size = UDim2.new(1, 0, 0, if not compact then 44 else 40),
        Parent = v2,
    })
    u4.cancelButton = Ui.button({
        Text = "Cancel",
        TextSize = 13,
        FontFace = Theme.heavy,
        BackgroundColor3 = Color3.fromRGB(21, 21, 21),
        Size = UDim2.new(0.5, -4, 1, 0),
        Parent = v1,
    })

    Ui.stroke(u4.cancelButton, Theme.lineStrong, 1)

    u4.confirmButton = Ui.button(
        {
            Text = "Confirm",
            TextSize = 13,
            FontFace = Theme.heavy,
            TextColor3 = Theme.ink,
            BackgroundColor3 = Theme.accent,
            Position = UDim2.new(0.5, 4, 0, 0),
            Size = UDim2.new(0.5, -4, 1, 0),
            Parent = v1,
        },
        Color3.fromRGB(205, 216, 255)
    )
    u4.maid:give(
        (u4.cancelButton.Activated:Connect(function() -- Line: 133; upvalues: u4 (val)
            u4:finish(false)
        end))
    )

    u4.maid:give(
        (u4.blocker.Activated:Connect(function() -- Line: 136; upvalues: u4 (val)
            if not u4.busy then
                u4:finish(false)
            end
        end))
    )

    u4.maid:give(
        (u4.confirmButton.Activated:Connect(function() -- Line: 141; upvalues: u4 (val)
            if u4.busy then
                return
            end

            if u4.input.Visible then
                u4:finish(true, u4.input.Text)
                return
            end

            u4:finish(true)
        end))
    )

    u4.maid:give(
        (u4.input.FocusLost:Connect(function(a1) -- Line: 151; upvalues: u4 (val)
            if a1 and u4.blocker.Visible and not u4.busy then
                u4:finish(true, u4.input.Text)
            end
        end))
    )

    return u4
end

function u10:addRow(a2, a3, a4, a5) -- Line: 159; upvalues: Ui (val), Theme (val)
    local v1 = Ui.frame({BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 22), Parent = self.rows})
    v1.LayoutOrder = #self.rows:GetChildren()
    local v2 = 0

    if a5 then
        Ui.image({
            Image = a5,
            Size = UDim2.fromOffset(20, 20),
            Position = UDim2.fromOffset(0, 1),
            Parent = v1,
        })

        v2 = 28
    end

    Ui.text({
        TextSize = 13,
        Text = a2,
        TextColor3 = Theme.textDim,
        Position = UDim2.fromOffset(v2, 0),
        Size = UDim2.new(0.6, -v2, 1, 0),
        Parent = v1,
    })

    Ui.text({
        RichText = true,
        TextSize = 14,
        Text = a3,
        FontFace = Theme.number,
        TextColor3 = a4 or Theme.text,
        TextXAlignment = Enum.TextXAlignment.Right,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0.4, 0, 1, 0),
        Parent = v1,
    })
end

function u10.open(a1, a2, a3) -- Line: 189; upvalues: Ui (val), Theme (val)
    if a1.callback then
        local callback = a1.callback
        a1.callback = nil

        task.spawn(callback, false)
    end

    a1.callback = a3
    a1.busy = false
    a1.kicker.Text = a2.kicker and Ui.headingText(a2.kicker) or ""
    a1.kicker.Visible = a2.kicker ~= nil
    a1.title.Text = a2.title or ""
    a1.message.Text = a2.message or ""
    local message = a1.message
    local v1 = false

    if a2.message ~= nil then
        v1 = a2.message ~= ""
    end

    message.Visible = v1
    Ui.clear(a1.rows)

    local _ipairs = ipairs
    local rows = a2.rows or {}

    for i, v in _ipairs(rows) do
        a1:addRow(v[1], v[2], v[3], v[4])
    end

    local rows_2 = a1.rows
    v1 = false

    if a2.rows ~= nil then
        v1 = #a2.rows > 0
    end

    rows_2.Visible = v1
    a1.input.Visible = a2.input ~= nil
    a1.input.Text = ""
    a1.input.PlaceholderText = a2.input or ""
    a1.inputStroke.Color = Color3.fromRGB(46, 46, 46)
    a1.errorLabel.Visible = false
    a1.confirmButton.Text = a2.confirm or "Confirm"
    a1.confirmButton.Visible = a2.confirm ~= false
    a1.cancelButton.Text = a2.cancel or "Cancel"

    if a2.confirm ~= false then
        a1.cancelButton.Size = UDim2.new(0.5, -4, 1, 0)
    else
        a1.cancelButton.Size = UDim2.new(1, 0, 1, 0)
    end

    local bad = not (a2.tone ~= "bad") and Theme.bad or Theme.accent
    a1.bar.BackgroundColor3 = bad
    a1.confirmButton.BackgroundColor3 = bad
    local confirmButton_2 = a1.confirmButton
    local text = not (a2.tone ~= "bad") and Theme.text or Theme.ink
    confirmButton_2.TextColor3 = text
    a1.confirmButton.TextTransparency = 0
    a1.blocker.Visible = true

    if a1.input.Visible and not a1.compact then
        task.defer(function() -- Line: 227; upvalues: a1 (val)
            if a1.blocker.Visible then
                a1.input:CaptureFocus()
            end
        end)
    end
end

function u10.setBusy(a1, a2) -- Line: 235
    a1.busy = a2 ~= nil

    if a2 then
        a1.confirmButton.Text = a2
        a1.confirmButton.TextTransparency = 0.35
    end
end

function u10.showError(a1, a2) -- Line: 243; upvalues: Theme (val)
    a1.busy = false
    a1.errorLabel.Text = a2
    a1.errorLabel.Visible = true
    a1.inputStroke.Color = Theme.bad
    a1.input.Text = ""
    a1.confirmButton.TextTransparency = 0
end

function u10:finish(a2, a3) -- Line: 252
    local callback = self.callback

    if callback and a2 and callback(true, a3) == "keep" then
        return
    end

    self.callback = nil
    self.blocker.Visible = false
    self.busy = false

    if callback and not a2 then
        task.spawn(callback, false)
    end
end

function u10.close(a1) -- Line: 268
    a1:finish(false)
end

function u10.isOpen(a1) -- Line: 272
    return a1.blocker.Visible
end

function u10.destroy(a1) -- Line: 276
    a1.maid:clean()
    a1.blocker:Destroy()
end

return u10