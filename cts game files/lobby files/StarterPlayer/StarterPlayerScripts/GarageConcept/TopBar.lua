-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageConcept.TopBar
-- Decompile time: 29.05 ms

local Players = game:GetService("Players")
local Theme = require(script.Parent.Theme)
local Ui = require(script.Parent.Ui)
local Bridge = require(script.Parent.Bridge)
local u20 = {}
u20.__index = u20

local function iconLabel(a1, a2, a3, a4, a5) -- Line: 10; upvalues: Ui (val), Theme (val)
    return Ui.image({
        Image = a2,
        ImageColor3 = a4 or Theme.text,
        Size = UDim2.fromOffset(a3, a3),
        LayoutOrder = a5 or 0,
        Parent = a1,
    })
end

local function centeredIcon(a1, a2, a3, a4) -- Line: 20; upvalues: Ui (val), Theme (val)
    local v1 = Ui.image({
        LayoutOrder = 0,
        Image = a2,
        ImageColor3 = a4 or Theme.text,
        Size = UDim2.fromOffset(a3, a3),
        Parent = a1,
    })
    v1.AnchorPoint = Vector2.new(0.5, 0.5)
    v1.Position = UDim2.fromScale(0.5, 0.5)

    return v1
end

function u20.new(a1, a2) -- Line: 27; upvalues: u20 (val), Ui (val), Theme (val), Players (val), Bridge (val)
    local button_6, frame_12, nav, textDim, textDim_2, v1, v2, v3, v4, v5
    local u1144 = setmetatable(
        {},
        u20
    )
    u1144.handlers = a2
    u1144.stage = a1
    u1144.maid = Ui.maid()
    local compact = a1.compact
    local u1226 = if not compact then 44 else 40
    u1144.height = if not compact then 56 else 44
    local v6 = Ui.frame({
        Name = "TopBar",
        BackgroundColor3 = Theme.bar,
        BackgroundTransparency = if not compact then 0 else 0.15,
        Size = UDim2.new(1, 0, 0, v5),
        Parent = a1.root,
    })

    Ui.frame({
        BackgroundTransparency = 0.45,
        BackgroundColor3 = Theme.accent,
        Position = UDim2.new(0, 0, 1, 0),
        Size = UDim2.new(1, 0, 0, 2),
        Parent = v6,
    })

    u1144.bar = v6
    local frame_3 = Ui.frame
    local v7 = {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X}
    local fromOffset = UDim2.fromOffset
    local v8 = if not compact then 8 else 4
    v7.Position = fromOffset((a1:leftInset()) + v8, (v5 - u1226) / 2)
    v7.Size = UDim2.fromOffset(0, u1226)
    v7.Parent = v6
    local v9 = frame_3(v7)

    Ui.list(v9, Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

    u1144.left = v9
    local v10 = Ui.button({
        Name = "Profile",
        LayoutOrder = 1,
        BackgroundColor3 = Theme.tile,
        Size = UDim2.fromOffset(if not compact then 232 else 132, u1226),
        Parent = v9,
    })
    local u149 = Ui.image({
        Image = "",
        BackgroundTransparency = 0,
        BackgroundColor3 = Color3.fromRGB(35, 39, 51),
        Position = UDim2.fromOffset(if not compact then 10 else 8, (u1226 - (if not compact then 32 else 26)) / 2),
        Size = UDim2.fromOffset(v1, v1),
        ScaleType = Enum.ScaleType.Crop,
        Parent = v10,
    })

    Ui.stroke(u149, Theme.lineHeavy, 1)

    task.spawn(function() -- Line: 82; upvalues: Players (upval), Bridge (upval), u149 (val)
        local success, err = pcall(function() -- Line: 83; upvalues: Players (upval), Bridge (upval)
            return Players:GetUserThumbnailAsync(Bridge.player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
        end)

        if success then
            u149.Image = err
        end
    end)

    v8 = (if not compact then 10 else 8) + v1 + 10
    v1 = v7 - v8 - 10
    local text = Ui.text
    local v11 = {}
    local DisplayName = not (Bridge.player.DisplayName == "") and Bridge.player.DisplayName
        or Bridge.player.Name
    v11.Text = DisplayName
    v11.TextSize = if not compact then 14 else 12
    v11.Position = UDim2.fromOffset(v8, if not compact then 5 else 5)
    v11.Size = UDim2.fromOffset(v1 - 40, 16)
    v11.Parent = v10

    text(v11)

    u1144.levelLabel = Ui.text({
        Text = "",
        TextSize = 11,
        TextColor3 = Theme.textDim,
        TextXAlignment = Enum.TextXAlignment.Right,
        Position = UDim2.fromOffset(v8 + v1 - 64, 5),
        Size = UDim2.fromOffset(64, 16),
        Parent = v10,
    })
    v7 = Ui.frame({
        BackgroundColor3 = Color3.fromRGB(42, 42, 42),
        Position = UDim2.fromOffset(v8, if not compact then 23 else 24),
        Size = UDim2.fromOffset(v1, if not compact then 4 else 3),
        Parent = v10,
    })
    u1144.xpFill = Ui.frame({BackgroundColor3 = Theme.accent, Size = UDim2.fromScale(0, 1), Parent = v7})
    u1144.xpLabel = Ui.text({
        Text = "",
        TextSize = 11,
        FontFace = Theme.number,
        TextColor3 = Theme.textMute,
        Position = UDim2.fromOffset(v8, 28),
        Size = UDim2.fromOffset(v1, 12),
        Visible = not compact,
        Parent = v10,
    })

    u1144.maid:give(
        (v10.Activated:Connect(function() -- Line: 125; upvalues: a2 (val)
            a2.profile()
        end))
    )

    v8 = Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, u1226),
        Parent = v9,
    })
    Ui.list(v8, Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

    local v12 = if not compact then 8 else 4
    Ui.pad(v8, v12, 0, 0, 0)

    u1144.nav = {}

    for i, v in ipairs({
        {"Garage", Theme.icons.garage},
        {"Dealership", Theme.icons.dealership},
        {"Customise", Theme.icons.customise},
        {"Inventory", Theme.icons.inventory},
    }) do
        frame_12 = Ui.frame
        v2 = {BackgroundTransparency = 1, Name = v[1]}
        v2.AutomaticSize = compact and Enum.AutomaticSize.None or Enum.AutomaticSize.X
        v2.Size = UDim2.fromOffset(if not compact then 0 else 44, u1226)
        v2.LayoutOrder = i
        v2.Parent = v8
        v1 = frame_12(v2)
        button_6 = Ui.button
        v2 = {BackgroundColor3 = Theme.tile}
        v2.AutomaticSize = compact and Enum.AutomaticSize.None or Enum.AutomaticSize.X
        v3 = compact and UDim2.fromScale(1, 1) or UDim2.fromOffset(0, u1226)
        v2.Size = v3
        v2.Parent = v1
        local u1019 = button_6(v2)
        local u1111 = nil

        if not compact then
            Ui.pad(u1019, 16, 0, 16, 0)
            Ui.list(u1019, Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

            v4 = v[2]
            textDim_2 = Theme.textDim
            u1094 = Ui.image({
                LayoutOrder = 1,
                Image = v4,
                ImageColor3 = textDim_2 or Theme.text,
                Size = UDim2.fromOffset(16, 16),
                Parent = u1019,
            })
            u1111 = Ui.text({
                TextSize = 13,
                LayoutOrder = 2,
                Text = v[1],
                TextColor3 = Theme.textDim,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.fromOffset(0, u1226),
                TextTruncate = Enum.TextTruncate.None,
                Parent = u1019,
            })
        else
            v4 = v[2]
            textDim = Theme.textDim
            v3 = Ui.image({
                LayoutOrder = 0,
                Image = v4,
                ImageColor3 = textDim or Theme.text,
                Size = UDim2.fromOffset(18, 18),
                Parent = u1019,
            })
            v3.AnchorPoint = Vector2.new(0.5, 0.5)
            v3.Position = UDim2.fromScale(0.5, 0.5)
            local u1094 = v3
        end

        local u1137 = Ui.frame({
            Visible = false,
            ZIndex = 3,
            BackgroundColor3 = Theme.accent,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, 0),
            Size = UDim2.new(1, 0, 0, 3),
            Parent = v1,
        })
        nav = u1144.nav
        v4 = v[1]

        nav[v4] = function(a1)
            -- Line: 186
            -- upvalues: u1019 (val), Theme (upval), u1137 (val), u1094 (ref), u1111 (ref)
            local tileActive = a1 and Theme.tileActive or Theme.tile
            u1019.BackgroundColor3 = tileActive

            u1019:SetAttribute("locked", a1)

            u1137.Visible = a1
            local v1 = u1094
            local text = a1 and Theme.text or Theme.textDim
            v1.ImageColor3 = text

            if u1111 then
                v1 = u1111
                local text_2 = a1 and Theme.text or Theme.textDim
                v1.TextColor3 = text_2
            end
        end

        u1144.maid:give(
            (u1019.Activated:Connect(function() -- Line: 195; upvalues: a2 (val), v (val)
                a2.nav(v[1])
            end))
        )
    end

    local u452 = Ui.frame({
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.X,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, if not compact then -16 else -4, 0, (v5 - u1226) / 2),
        Size = UDim2.fromOffset(0, u1226),
        Parent = v6,
    })
    Ui.list(u452, Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)

    local function textButton(a1, a2, a3, a4)
        -- Line: 210
        -- upvalues: Ui (upval), Theme (upval), compact (val), u1226 (val), u452 (val)
        local button = Ui.button
        local v1 = {BackgroundColor3 = Theme.tile}
        v1.AutomaticSize = compact and Enum.AutomaticSize.None or Enum.AutomaticSize.X
        v1.Size = UDim2.fromOffset(if not compact then 0 else 40, u1226)
        v1.LayoutOrder = a3
        v1.Parent = u452
        local v2 = button(v1)

        if compact then
            local textDim = a4 or Theme.textDim
            local v3 = Ui.image({
                LayoutOrder = 0,
                Image = a2,
                ImageColor3 = textDim or Theme.text,
                Size = UDim2.fromOffset(18, 18),
                Parent = v2,
            })
            v3.AnchorPoint = Vector2.new(0.5, 0.5)
            v3.Position = UDim2.fromScale(0.5, 0.5)

            return v2
        end

        Ui.pad(v2, 14, 0, 14, 0)
        Ui.list(v2, Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

        local textDim_2 = a4 or Theme.textDim
        Ui.image({
            LayoutOrder = 1,
            Image = a2,
            ImageColor3 = textDim_2 or Theme.text,
            Size = UDim2.fromOffset(16, 16),
            Parent = v2,
        })

        Ui.text({
            TextSize = 13,
            LayoutOrder = 2,
            Text = a1,
            TextColor3 = Theme.textDim,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, u1226),
            TextTruncate = Enum.TextTruncate.None,
            Parent = v2,
        })

        return v2
    end

    v6 = textButton("Daily Rewards", Theme.icons.rewards, 1, Theme.yen)

    u1144.maid:give((v6.Activated:Connect(a2.rewards)))

    u1144.rewardsButton = v6

    if not compact then
        u1144.maid:give(((textButton("Codes", Theme.icons.codes, 2)).Activated:Connect(a2.codes)))
    end

    local v13 = textButton("Shop", Theme.icons.shop, 3)
    u1144.maid:give((v13.Activated:Connect(a2.shop)))

    u1144.shopButton = v13

    local function walletTile(a1, a2, a3)
        -- Line: 249
        -- upvalues: Ui (upval), Theme (upval), u1226 (val), u452 (val), compact (val)
        local v1 = Ui.frame({
            BackgroundColor3 = Theme.tile,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, u1226),
            LayoutOrder = a3,
            Parent = u452,
        })
        local v2 = if not compact then 14 else 10
        local v3 = if not compact then 14 else 10

        Ui.pad(v1, v2, 0, v3, 0)

        local v4 = if not compact then 8 else 6
        Ui.list(v1, Enum.FillDirection.Horizontal, v4, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

        Ui.text({
            LayoutOrder = 1,
            Text = a1,
            TextSize = if not compact then 16 else 14,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, u1226),
            TextTruncate = Enum.TextTruncate.None,
            Parent = v1,
        })

        local text_2 = Ui.text

        return v1,
            (text_2({
                Text = "0",
                LayoutOrder = 2,
                TextSize = if not compact then 17 else 14,
                FontFace = Theme.heavy,
                TextColor3 = a2,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.fromOffset(0, u1226),
                TextTruncate = Enum.TextTruncate.None,
                Parent = v1,
            }))
    end

    Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 4,
        Size = UDim2.fromOffset(4, u1226),
        Parent = u452,
    })

    v11, v12 = walletTile("💴", Theme.yen, 5)
    u1144.yenTile = v11
    u1144.yenValue = v12
    v11, v12 = walletTile("💷", Theme.quid, 6)
    u1144.quidTile = v11
    u1144.quidValue = v12
    v11, v12 = walletTile("⭐", Theme.token, 7)
    u1144.tokenTile = v11
    u1144.tokenValue = v12
    u1144.tokenTile.Visible = false
    v13 = Ui.button({
        Text = "+",
        TextSize = 22,
        LayoutOrder = 8,
        FontFace = Theme.heavy,
        BackgroundColor3 = Theme.tile,
        Size = UDim2.fromOffset(if not compact then 44 else 32, u1226),
        Parent = u452,
    })

    u1144.maid:give((v13.Activated:Connect(a2.shop)))

    u1144.plusButton = v13
    Ui.frame({
        BackgroundTransparency = 1,
        LayoutOrder = 9,
        Size = UDim2.fromOffset(4, u1226),
        Parent = u452,
    })

    v13 = Ui.button({
        LayoutOrder = 10,
        BackgroundColor3 = Theme.tile,
        Size = UDim2.fromOffset(if not compact then 44 else 40, u1226),
        Parent = u452,
    })
    local settings = Theme.icons.settings
    local text_4 = Theme.text
    v9 = Ui.image({
        LayoutOrder = 0,
        Image = settings,
        ImageColor3 = text_4 or Theme.text,
        Size = UDim2.fromOffset(20, 20),
        Parent = v13,
    })
    v9.AnchorPoint = Vector2.new(0.5, 0.5)
    v9.Position = UDim2.fromScale(0.5, 0.5)

    u1144.maid:give((v13.Activated:Connect(a2.settings)))

    v13 = Ui.button({
        TextSize = 18,
        LayoutOrder = 11,
        Text = if not compact then "" else "...",
        FontFace = Theme.heavy,
        BackgroundColor3 = Theme.tile,
        Size = UDim2.fromOffset(if not compact then 44 else 40, u1226),
        Parent = u452,
    })

    if not compact then
        local changelog = Theme.icons.changelog
        local text_6 = Theme.text
        local v14 = Ui.image({
            LayoutOrder = 0,
            Image = changelog,
            ImageColor3 = text_6 or Theme.text,
            Size = UDim2.fromOffset(20, 20),
            Parent = v13,
        })
        v14.AnchorPoint = Vector2.new(0.5, 0.5)
        v14.Position = UDim2.fromScale(0.5, 0.5)
    end

    u1144.menuDot = Ui.frame({
        Visible = false,
        BackgroundColor3 = Theme.bad,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -6, 0, 6),
        Size = UDim2.fromOffset(8, 8),
        Parent = v13,
    })
    local u917 = Ui.frame({
        Name = "Menu",
        Visible = false,
        ZIndex = 20,
        BackgroundColor3 = Theme.panelDeep,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, if not compact then -16 else -4, 0, v5 + 6),
        Size = UDim2.fromOffset(if not compact then 200 else 180, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = a1.root,
    })

    Ui.stroke(u917, Theme.lineStrong, 1)
    Ui.pad(u917, 6, 6, 6, 6)
    Ui.list(u917, Enum.FillDirection.Vertical, 4)

    u1144.menuPanel = u917
    v5 = {}

    if compact then
        table.insert(
            v5,
            {"Codes", a2.codes}
        )
    end

    table.insert(
        v5,
        {"Changelogs", a2.changelogs}
    )

    table.insert(
        v5,
        {"Tutorial", a2.tutorial}
    )

    table.insert(
        v5,
        {"Help", a2.help}
    )

    for i2, i3 in ipairs(v5) do
        v3 = Ui.button({
            TextSize = 13,
            ZIndex = 21,
            BackgroundColor3 = Theme.tile,
            Size = UDim2.new(1, 0, 0, if not compact then 38 else 40),
            Text = i3[1],
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = i2,
            Parent = u917,
        })
        Ui.pad(v3, 12, 0, 12, 0)

        u1144.maid:give(
            (v3.Activated:Connect(function() -- Line: 359; upvalues: u917 (val), i3 (val)
                u917.Visible = false
                i3[2]()
            end))
        )
    end

    u1144.maid:give(
        (v13.Activated:Connect(function() -- Line: 364; upvalues: u917 (val)
            u917.Visible = not u917.Visible
        end))
    )

    u1144:refresh()

    u1144.maid:give(
        (Bridge.changed:Connect(function(a1) -- Line: 369; upvalues: u1144 (val)
            if a1 == "wallet" or a1 == "dealer" then
                u1144:refresh()
            end
        end))
    )

    task.spawn(function() -- Line: 374; upvalues: u1144 (val), Bridge (upval)
        while u1144.bar.Parent do
            u1144.menuDot.Visible = Bridge.unreadChangelogs()
            task.wait(5)
        end
    end)

    return u1144
end

function u20:refresh() -- Line: 383; upvalues: Bridge (val), Ui (val)
    local state = Bridge.state
    self.yenValue.Text = Ui.compact(state.yen)
    self.quidValue.Text = Ui.compact(state.quid)
    self.tokenValue.Text = state.tokens and Ui.compact(state.tokens) or "0"
    self.levelLabel.Text = (if not self.stage.compact then "Level " else "Lv ")
        .. tostring(state.level or 1)
    local v1 = math.max(1, (tonumber(state.levelNeed)) or 1)
    local v2 = tonumber(state.levelXp) or 0
    self.xpFill.Size = UDim2.fromScale(math.clamp(v2 / v1, 0, 1), 1)
    self.xpLabel.Text = (Ui.commas(v2)) .. " / " .. (Ui.commas(v1)) .. " XP"
end

function u20.setActive(a1, a2) -- Line: 395
    local v1

    for k, v in pairs(a1.nav) do
        v1 = k == a2
        v(v1)
    end
end

function u20.showTokens(a1, a2) -- Line: 401
    local v1 = not not a2
    a1.tokenTile.Visible = v1

    if a1.stage.compact then
        a1.rewardsButton.Visible = not v1
        a1.shopButton.Visible = not v1
        a1.plusButton.Visible = not v1
    end
end

function u20.setVisible(a1, a2) -- Line: 411
    a1.bar.Visible = a2

    if not a2 then
        a1.menuPanel.Visible = false
    end
end

function u20.destroy(a1) -- Line: 418
    a1.maid:clean()
    a1.bar:Destroy()
    a1.menuPanel:Destroy()
end

return u20