-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.Help
-- Decompile time: 38.58 ms

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local TextService = game:GetService("TextService")
local CorePackages = game:GetService("CorePackages")
local GameSettings = UserSettings().GameSettings
local Utility = require(RobloxGui.Modules.Settings.Utility)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local CachedPolicyService = require(CorePackages.Workspace.Packages.CachedPolicyService)
local Theme = require(RobloxGui.Modules.Settings.Theme)
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local BuilderIcons = require(CorePackages.Packages.BuilderIcons)
local uiblox = BuilderIcons.Migration.uiblox
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local FFlagResponsiveUnitsDeprecateTenFoot = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagResponsiveUnitsDeprecateTenFoot

;(RobloxGui:WaitForChild("Modules")):WaitForChild("TenFootInterface")

local u92 = require(RobloxGui.Modules.TenFootInterface):IsEnabled()

if u92 then
    u92 = not FFlagResponsiveUnitsDeprecateTenFoot
end

local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local u116 = nil

if isInExperienceUIVREnabled then
    local LocalizationService = game:GetService("LocalizationService")
    u116 = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization.new(LocalizationService.RobloxLocaleId)
end

local HelpConstants = if not isInExperienceUIVREnabled then
    nil
else
    require(RobloxGui.Modules.Settings.Resources.HelpConstants)
local u173 = (function()
    -- Line: 67
    -- upvalues: RobloxGui (val), isInExperienceUIVREnabled (val), isSpatial (val), UserInputService (val), Create (val)
    -- upvalues: Theme (val), RobloxTranslator (val), CachedPolicyService (val), u92 (val), TextService (val)
    -- upvalues: Utility (val), GuiService (val), HelpConstants (val), u116 (ref), GameSettings (val), uiblox (val)
    -- upvalues: BuilderIcons (val)
    local switchToHelp
    local u8 = require(RobloxGui.Modules.Settings.SettingsPageFactory):CreateNewPage()
    u8.HelpPages = {}
    u8.HelpPageContents = {}
    u8.ActiveHelpScheme = nil
    local u12 = nil

    function u8.GetCurrentInputType(a1)
        -- Line: 76
        -- upvalues: isInExperienceUIVREnabled (upval), isSpatial (upval), u12 (ref), UserInputService (upval)
        if isInExperienceUIVREnabled and isSpatial() then
            return "SpatialGamepad"
        end

        if u12 == nil then
            local Platform = UserInputService:GetPlatform()

            if Platform ~= Enum.Platform.XBoxOne and Platform ~= Enum.Platform.WiiU then
                if Platform ~= Enum.Platform.Windows and Platform ~= Enum.Platform.OSX then
                    return "Touch"
                end

                return "KeyboardMouse"
            end

            return "Gamepad"
        end

        if u12 ~= Enum.UserInputType.Keyboard
            and u12 ~= Enum.UserInputType.MouseMovement
            and u12 ~= Enum.UserInputType.MouseButton1
            and u12 ~= Enum.UserInputType.MouseButton2
            and u12 ~= Enum.UserInputType.MouseButton3
            and u12 ~= Enum.UserInputType.MouseWheel then
            if u12 == Enum.UserInputType.Touch then
                return "Touch"
            end

            if u12 ~= Enum.UserInputType.Gamepad1
                and u12 ~= Enum.UserInputType.Gamepad2
                and u12 ~= Enum.UserInputType.Gamepad3
                and u12 ~= Enum.UserInputType.Gamepad4 then
                return "KeyboardMouse"
            end

            return "Gamepad"
        end

        return "KeyboardMouse"
    end

    local function createPCHelp(a1)
        -- Line: 108
        -- upvalues: Create (upval), Theme (upval), UserInputService (upval), RobloxTranslator (upval)
        -- upvalues: CachedPolicyService (upval)
        local function createPCGroup(a1, a2) -- Line: 109; upvalues: Create (upval), Theme (upval)
            local v1, v2
            local v3 = Create("Frame")({
                BackgroundTransparency = 1,
                Size = UDim2.new(0.3333333333333333, -4, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Name = "PCGroupFrame" .. tostring(a1),
            })

            Create("UIListLayout")({
                FillDirection = Enum.FillDirection.Vertical,
                Padding = UDim.new(0, 2),
                Parent = v3,
                SortOrder = Enum.SortOrder.LayoutOrder,
            })

            local v4 = Create("TextLabel")({
                BackgroundTransparency = 1,
                TextWrapped = true,
                ZIndex = 2,
                LayoutOrder = 1,
                Position = UDim2.new(0, 9, 0, 0),
                Size = UDim2.new(1, -9, 0, 30),
                AutomaticSize = Enum.AutomaticSize.Y,
                Text = a1,
                Font = Theme.font(Enum.Font.SourceSansBold, "HelpTitle"),
                FontSize = Theme.fontSize(Enum.FontSize.Size18, "HelpTitle"),
                TextColor3 = Color3.new(1, 1, 1),
                TextXAlignment = Enum.TextXAlignment.Left,
                Name = "PCGroupTitle" .. tostring(a1),
                Parent = v3,
            })
            Create("UIPadding")({PaddingLeft = UDim.new(0, 9), Parent = v4})

            local v5 = 0
            local Offset = v4.Size.Y.Offset
            local v6 = #a2

            for i = 1, v6 do
                for k, v in pairs(a2[i]) do
                    v1 = Create("Frame")({
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        Size = UDim2.new(1, 0, 0, 42),
                        Position = UDim2.new(0, 0, 0, Offset + v5 * 44),
                        BackgroundTransparency = Theme.transparency("InputActionBackground", 0.65),
                        AutomaticSize = Enum.AutomaticSize.Y,
                        LayoutOrder = i + 1,
                        Name = "ActionInputBinding" .. tostring(k),
                        Parent = v3,
                    })
                    v1.BackgroundColor3 = Theme.color("InputActionBackground")

                    Create("UICorner")({CornerRadius = UDim.new(0, 3), Parent = v1})

                    v2 = Instance.new(
                        "UITextSizeConstraint",
                        (Create("TextLabel")({
                            BackgroundTransparency = 1,
                            ZIndex = 2,
                            TextWrapped = true,
                            Size = UDim2.new(0.4, -9, 0, 42),
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Position = UDim2.new(0, 9, 0, 0),
                            Text = k,
                            Font = Theme.font(Enum.Font.SourceSansBold, "HelpTitle"),
                            FontSize = Theme.fontSize(Enum.FontSize.Size18, "HelpTitle"),
                            TextColor3 = Color3.new(1, 1, 1),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            Name = k .. "Label",
                            Parent = v1,
                        }))
                    )
                    v2.MaxTextSize = Theme.textSize(28)

                    Create("TextLabel")({
                        BackgroundTransparency = 1,
                        ZIndex = 2,
                        TextWrapped = true,
                        TextScaled = false,
                        Size = UDim2.new(0.5, 0, 0, 42),
                        Position = UDim2.new(0.5, -4, 0, 0),
                        Text = v,
                        Font = Theme.font(Enum.Font.SourceSans, "HelpText"),
                        FontSize = Theme.fontSize(Enum.FontSize.Size18, "HelpText"),
                        TextColor3 = Color3.new(1, 1, 1),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Name = v .. "Label",
                        Parent = v1,
                        AutomaticSize = Enum.AutomaticSize.Y,
                    })

                    v5 = v5 + 1
                end
            end

            v3.Size = UDim2.new(v3.Size.X.Scale, v3.Size.X.Offset, 0, Offset + v5 * 44)

            return v3
        end

        local v1 = (UserInputService:GetPlatform()) == Enum.Platform.OSX
        local v2 = createPCGroup(
            "Character Movement",
            {
                {
                    ["Move Forward"] = (UserInputService:GetStringForKeyCode(Enum.KeyCode.W))
                        .. "/" .. RobloxTranslator:FormatByKey("InGame.HelpMenu.UpArrow"),
                },
                {
                    ["Move Backward"] = (UserInputService:GetStringForKeyCode(Enum.KeyCode.S))
                        .. "/" .. RobloxTranslator:FormatByKey("InGame.HelpMenu.DownArrow"),
                },
                {
                    ["Move Left"] = (UserInputService:GetStringForKeyCode(Enum.KeyCode.A))
                        .. "/" .. RobloxTranslator:FormatByKey("InGame.HelpMenu.LeftArrow"),
                },
                {
                    ["Move Right"] = (UserInputService:GetStringForKeyCode(Enum.KeyCode.D))
                        .. "/" .. RobloxTranslator:FormatByKey("InGame.HelpMenu.RightArrow"),
                },
                {Jump = "Space"},
            }
        )
        v2.Parent = a1
        v2.LayoutOrder = 1
        local v3 = (UserInputService:GetStringForKeyCode(Enum.KeyCode.One))
            .. ","
                .. (UserInputService:GetStringForKeyCode(Enum.KeyCode.Two))
                    .. "," .. (UserInputService:GetStringForKeyCode(Enum.KeyCode.Three)) .. "..."
        local v4 = createPCGroup(
            "Accessories",
            {
                {["Equip Tools"] = v3},
                {["Unequip Tools"] = v3},
                {["Drop Tool"] = "Backspace"},
                {["Use Tool"] = "Left Mouse Button"},
            }
        )
        v4.Position = UDim2.new(0.3333333333333333, 4, 0, 0)
        v4.Parent = a1
        v4.LayoutOrder = 2
        local v5 = {}

        table.insert(
            v5,
            {
                ["UI Selection Toggle"] = UserInputService:GetStringForKeyCode(Enum.KeyCode.BackSlash),
            }
        )

        local v6 = not CachedPolicyService:IsSubjectToChinaPolicies()

        if v6 then
            table.insert(
                v5,
                {Screenshot = if not v1 then "Alt + 1" else "Opt + 1"}
            )

            if not v1 then
                table.insert(
                    v5,
                    {["Record Video"] = "F12"}
                )
            end
        end

        if v6 then
            table.insert(
                v5,
                {["Dev Console"] = if not v1 then "F9" else "F9/fn + F9"}
            )
        end

        table.insert(
            v5,
            {Mouselock = "Shift"}
        )

        if v6 then
            table.insert(
                v5,
                {["Graphics Level"] = if not v1 then "F10" else "F10/fn + F10"}
            )

            table.insert(
                v5,
                {Fullscreen = if not v1 then "F11" else "Ctrl + Cmd + F"}
            )
        end

        if v6 then
            table.insert(
                v5,
                {["Perf. Stats"] = if not v1 then "Ctrl + Shift + F7" else "Fn+Opt+Cmd+F7"}
            )
        end

        local v7 = createPCGroup("Misc", v5)
        v7.Position = UDim2.new(0.6666666666666666, 8, 0, 0)
        v7.Parent = a1
        v7.LayoutOrder = 3
        local v8 = createPCGroup(
            "Camera Movement",
            {
                {Rotate = "Right Mouse Button"},
                {["Zoom In/Out"] = "Mouse Wheel"},
                {["Zoom In"] = UserInputService:GetStringForKeyCode(Enum.KeyCode.I)},
                {["Zoom Out"] = UserInputService:GetStringForKeyCode(Enum.KeyCode.O)},
            }
        )
        v8.Position = UDim2.new(0, 0, v2.Size.Y.Scale, v2.Size.Y.Offset + 50)
        v8.Parent = a1
        v8.LayoutOrder = 4
        local v9 = createPCGroup(
            "Menu Items",
            {
                {["Roblox Menu"] = "Esc"},
                {
                    Backpack = UserInputService:GetStringForKeyCode(Enum.KeyCode.Backquote),
                },
                {Playerlist = "Tab"},
                {Chat = UserInputService:GetStringForKeyCode(Enum.KeyCode.Slash)},
            }
        )
        v9.Position = UDim2.new(0.3333333333333333, 4, v2.Size.Y.Scale, v2.Size.Y.Offset + 50)
        v9.Parent = a1
        v9.LayoutOrder = 5
        a1.Size = UDim2.new(a1.Size.X.Scale, a1.Size.X.Offset, 0, v9.Size.Y.Offset + v9.Position.Y.Offset)
    end

    local function createGamepadHelp(a1)
        -- Line: 313
        -- upvalues: u8 (val), Create (upval), u92 (upval), Theme (upval), TextService (upval), RobloxTranslator (upval)
        local u55, u68
        local v1 = math.max(u8.Page.AbsoluteSize.X * 0.58, 270)
        local v2 = UDim2.new(0, v1, 0, v1 * 0.64)
        local v3 = UDim2.new(0.5, -v2.X.Offset / 2 + 30, 0.5, -v2.Y.Offset / 2 + 7)
        local u33 = Create("ImageLabel")({
            Name = "GamepadImage",
            Image = "rbxasset://textures/ui/Settings/Help/PlatformController.png",
            BackgroundTransparency = 1,
            ZIndex = 2,
            Size = v2,
            Position = v3,
            Parent = a1,
        })
        a1.Size = UDim2.new(a1.Size.X.Scale, a1.Size.X.Offset, 0, u33.Size.Y.Offset + 100)

        if not u92 then
            u55 = Theme.fontSize(Enum.FontSize.Size24)
        else
            u55 = Theme.fontSize(Enum.FontSize.Size36)

            if not u55 then
                u55 = Theme.fontSize(Enum.FontSize.Size24)
            end
        end

        if u55 ~= Theme.fontSize(Enum.FontSize.Size36) then
            u68 = Theme.textSize(24)
        else
            u68 = Theme.textSize(36)

            if not u68 then
                u68 = Theme.textSize(24)
            end
        end

        local function createGamepadLabel(a1_2, a2, a3, a4)
            -- Line: 333
            -- upvalues: Create (upval), Theme (upval), u55 (val), u33 (val), TextService (upval), u68 (val), a1 (val)
            local TextLabel = Create("TextLabel")
            local v1 = {
                BackgroundTransparency = 1,
                ZIndex = 2,
                Position = a2,
                Size = a3,
                Text = a1_2,
            }
            v1.TextXAlignment = a4 and Enum.TextXAlignment.Right
                or Enum.TextXAlignment.Left
            local v2 = a4 and Vector2.new(1, 0.5) or Vector2.new(0, 0.5)
            v1.AnchorPoint = v2
            v1.Font = Theme.font(Enum.Font.SourceSansBold, "HelpGamepad")
            v1.FontSize = u55
            v1.TextColor3 = Color3.new(1, 1, 1)
            v1.Name = a1_2 .. "Label"
            v1.Parent = u33
            v1.TextTruncate = Enum.TextTruncate.AtEnd
            local u50 = TextLabel(v1)
            u50.TextWrapped = true
            local X = (TextService:GetTextSize(a1_2, u68, Theme.font(Enum.Font.SourceSansBold, "Bold"), (Vector2.new(0, 0)))).X
            local u75 = math.abs(a2.X.Offset)
            local u76 = a1

            local function updateNameLabelSize()
                -- Line: 357
                -- upvalues: a4 (val), u76 (val), u75 (val), u50 (val), u68 (upval), X (val), u55 (upval)
                local v1 = a4 and u76.AbsoluteSize.X / 2 + 30 - u75
                    or u76.AbsoluteSize.X / 2 - 30 - u75
                u50.Size = UDim2.new(u50.Size.X.Scale, v1, u50.Size.Y.Scale, u68 * 2)
                u50.TextScaled = false

                if not (v1 < X) then
                    u50.FontSize = u55
                end
            end

            ;(u76:GetPropertyChangedSignal("AbsoluteSize")):connect(function()
                -- Line: 370
                -- upvalues: updateNameLabelSize (val)
                updateNameLabelSize()
            end)

            updateNameLabelSize()
        end

        local v4 = -u33.Size.X.Offset / 2 - 20
        local v5 = u33.Size.X.Offset / 2 - 20
        local v6 = v5 + 40

        createGamepadLabel("Switch Tool", UDim2.new(0.5, v4, 0, 15), UDim2.new(0, 100, 0, u68), true)
        createGamepadLabel(RobloxTranslator:FormatByKey("InGame.HelpMenu.Controls.ToggleGameMenu"), UDim2.new(0.5, v4, 0.15, 10), UDim2.new(0, 164, 0, u68), true)
        createGamepadLabel("Move", UDim2.new(0.5, v4, 0.31, 5), UDim2.new(0, 46, 0, u68), true)
        createGamepadLabel("Menu Navigation", UDim2.new(0.5, v4, 0.46, 0), UDim2.new(0, 164, 0, u68), true)
        createGamepadLabel("Use Tool", UDim2.new(0.5, v5, 0, 15), UDim2.new(0, 73, 0, u68))
        createGamepadLabel("Roblox Menu", UDim2.new(0.5, v5, 0.15, 10), UDim2.new(0, 122, 0, u68))
        createGamepadLabel("Back", UDim2.new(0.5, v5, 0.31, 5), UDim2.new(0, 43, 0, u68))
        createGamepadLabel("Jump", UDim2.new(0.5, v5, 0.46, 0), UDim2.new(0, 49, 0, u68))
        createGamepadLabel("Rotate Camera", UDim2.new(0.5, v6, 0.62, -10), UDim2.new(0, 132, 0, u68))
        createGamepadLabel("Camera Zoom", UDim2.new(0.5, v6, 0.77, -10), UDim2.new(0, 122, 0, u68))
    end

    local function updateTouchLayout(a1) -- Line: 402; upvalues: u8 (val), Utility (upval)
        u8.ActiveHelpScheme = a1
        local v1 = Utility:IsPortrait()

        if u8.HelpPages.Touch then
            local v2, v3
            local Touch = u8.HelpPageContents.Touch

            local function hideUneeded(a1) -- Line: 410; upvalues: Touch (val)
                if a1 then
                    for k, v in pairs(Touch) do
                        v.Visible = not a1[k]
                    end
                end
            end

            if a1 == Enum.TouchMovementMode.DynamicThumbstick
                or a1 == Enum.TouchMovementMode.Default then
                v2 = {MoveImageCTM = true}
                local MoveLabel_3 = Touch.MoveLabel
                v3 = v1
                    and UDim2.new(0.25, -Touch.MoveLabel.AbsoluteSize.x / 2, 0.75, -50)
                    or UDim2.new(0.15, -Touch.MoveLabel.AbsoluteSize.x / 2, 0.85, -Touch.MoveLabel.AbsoluteSize.y)
                MoveLabel_3.Position = v3
                local JumpLabel_2 = Touch.JumpLabel
                v3 = v1
                    and UDim2.new(0.75, -Touch.JumpLabel.AbsoluteSize.x / 2, 0.75, -50)
                    or UDim2.new(0.85, -60, 0.85, -Touch.JumpLabel.AbsoluteSize.y)
                JumpLabel_2.Position = v3
                local RotateLabel_3 = Touch.RotateLabel
                v3 = v1
                    and UDim2.new(1, -Touch.RotateLabel.AbsoluteSize.x - 20, 0.02, 0)
                    or UDim2.new(0.85, -Touch.RotateLabel.AbsoluteSize.x / 2, 0.02, 0)
                RotateLabel_3.Position = v3
                local UseToolLabel_3 = Touch.UseToolLabel
                v3 = v1
                    and UDim2.new(0.5, -Touch.UseToolLabel.AbsoluteSize.x / 2, 0.5, -100)
                    or UDim2.new(0.5, -Touch.UseToolLabel.AbsoluteSize.x / 2, 0.5, -60)
                UseToolLabel_3.Position = v3
                local EquipLabel_3 = Touch.EquipLabel
                v3 = v1 and UDim2.new(0.5, -60, 0.75, 50) or UDim2.new(0.5, -60, 0.64, 0)
                EquipLabel_3.Position = v3
                local ZoomLabel_3 = Touch.ZoomLabel
                v3 = v1 and UDim2.new(0, 20, 0.02, 0) or UDim2.new(0.15, -60, 0.02, 0)
                ZoomLabel_3.Position = v3
            elseif a1 ~= Enum.TouchMovementMode.ClickToMove then
                v2 = {MoveImageDTS = true, MoveImageCTM = true, JumpImage = true}
                local MoveLabel_2 = Touch.MoveLabel
                v3 = v1 and UDim2.new(0.06, 0, 1, -120) or UDim2.new(0.06, 0, 0.58, 0)
                MoveLabel_2.Position = v3
                local JumpLabel = Touch.JumpLabel
                v3 = v1 and UDim2.new(0.94, -Touch.JumpLabel.AbsoluteSize.x, 1, -120)
                    or UDim2.new(0.8, 0, 0.58, 0)
                JumpLabel.Position = v3
                local RotateLabel_2 = Touch.RotateLabel
                v3 = v1
                    and UDim2.new(1, -Touch.RotateLabel.AbsoluteSize.x - 20, 0.02, 0)
                    or UDim2.new(0.5, -60, 0.02, 0)
                RotateLabel_2.Position = v3
                local UseToolLabel_2 = Touch.UseToolLabel
                v3 = v1
                    and UDim2.new(0.5, -Touch.UseToolLabel.AbsoluteSize.x / 2, 0.25, 50)
                    or UDim2.new(0.85, -60, 0.02, 0)
                UseToolLabel_2.Position = v3
                local EquipLabel_2 = Touch.EquipLabel
                v3 = v1 and UDim2.new(0.5, -60, 0.75, 50) or UDim2.new(0.5, -60, 0.64, 0)
                EquipLabel_2.Position = v3
                local ZoomLabel_2 = Touch.ZoomLabel
                v3 = v1 and UDim2.new(0, 20, 0.02, 0) or UDim2.new(0.15, -60, 0.02, 0)
                ZoomLabel_2.Position = v3
            else
                v2 = {MoveImageDTS = true, JumpLabel = true}
                local MoveLabel = Touch.MoveLabel
                v3 = v1
                    and UDim2.new(0.25, -Touch.MoveLabel.AbsoluteSize.x / 2, 0.5, 0)
                    or UDim2.new(0.25, -Touch.MoveLabel.AbsoluteSize.x / 2, 0.5, 40)
                MoveLabel.Position = v3
                local RotateLabel = Touch.RotateLabel
                v3 = v1
                    and UDim2.new(1, -Touch.RotateLabel.AbsoluteSize.x - 20, 0.02, 0)
                    or UDim2.new(0.5, -60, 0.02, 0)
                RotateLabel.Position = v3
                local UseToolLabel = Touch.UseToolLabel
                v3 = v1
                    and UDim2.new(0.75, -Touch.UseToolLabel.AbsoluteSize.x / 2, 0.5, 0)
                    or UDim2.new(0.85, -60, 0.02, 0)
                UseToolLabel.Position = v3
                local EquipLabel = Touch.EquipLabel
                v3 = v1 and UDim2.new(0.5, -60, 0.75, 50) or UDim2.new(0.5, -60, 0.64, 0)
                EquipLabel.Position = v3
                local ZoomLabel = Touch.ZoomLabel
                v3 = v1 and UDim2.new(0, 20, 0.02, 0) or UDim2.new(0.15, -60, 0.02, 0)
                ZoomLabel.Position = v3
            end

            if v2 then
                for k, v in pairs(Touch) do
                    v.Visible = not v2[k]
                end
            end
        end
    end

    local function createTouchHelp(a1)
        -- Line: 458
        -- upvalues: Utility (upval), GuiService (upval), Create (upval), Theme (upval)
        local v1 = {}
        local u5 = Utility:IsSmallTouchScreen()
        local v2 = GuiService:GetScreenResolution().y - 350

        if u5 then
            v2 = GuiService:GetScreenResolution().y - 100
        end

        a1.Size = UDim2.new(1, 0, 0, v2)

        local function createTouchLabel(a1, a2, a3, a4)
            -- Line: 467
            -- upvalues: Create (upval), Theme (upval), u5 (val)
            local v1 = Create("TextLabel")({
                BackgroundTransparency = 1,
                Position = a2,
                Size = a3,
                Name = a1 .. "Frame",
                Parent = a4,
            })
            local v2 = Create("TextLabel")({
                BackgroundTransparency = 1,
                ZIndex = 3,
                TextScaled = true,
                TextWrapped = true,
                Position = UDim2.new(0, 0, 0, 0),
                Size = UDim2.new(1, 0, 1, 0),
                Text = a1,
                Font = Theme.font(Enum.Font.SourceSansBold, "HelpTouch"),
                FontSize = Theme.fontSize(Enum.FontSize.Size14, "HelpTouch"),
                TextColor3 = Color3.new(1, 1, 1),
                Name = a1 .. "Label",
                Parent = v1,
            })

            if not u5 then
                v2.FontSize = Theme.fontSize(Enum.FontSize.Size18, "HelpTitle")
                v2.Size = UDim2.new(v2.Size.X.Scale, v2.Size.X.Offset, v2.Size.Y.Scale, v2.Size.Y.Offset + 4)
            end

            Create("ImageLabel")({
                BackgroundTransparency = 1,
                Image = "rbxasset://textures/ui/Settings/Radial/RadialLabel.png",
                ZIndex = 2,
                Name = a1 .. "BackgroundImage",
                Size = UDim2.new(1.25, 0, 1.25, 0),
                Position = UDim2.new(-0.125, 0, -0.065, 0),
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(12, 2, 65, 21),
                Parent = v1,
            })

            local v3 = Instance.new("UITextSizeConstraint", v2)
            v3.MaxTextSize = Theme.textSize(18, "HelpText")

            return v1
        end

        local function createTouchGestureImage(a1, a2, a3, a4, a5) -- Line: 517; upvalues: Create (upval)
            return (Create("ImageLabel")({
                BackgroundTransparency = 1,
                ZIndex = 2,
                Name = a1,
                Size = a4,
                Position = a3,
                Image = a2,
                Parent = a5,
            }))
        end

        local v3 = 30

        if u5 then
            v3 = 0
        end

        v1.MoveLabel = createTouchLabel("Move", UDim2.new(0.06, 0, 0.58, 0), UDim2.new(0, v3 + 77, 0, 25), a1)
        local v4 = UDim2.new(0.5, -32, 1, 3)
        local v5 = UDim2.new(0, 65, 0, 48)
        v1.MoveImageDTS = Create("ImageLabel")({
            Name = "MoveImageDTS",
            BackgroundTransparency = 1,
            Image = "rbxasset://textures/ui/Settings/Help/RotateCameraGesture.png",
            ZIndex = 2,
            Size = v5,
            Position = v4,
            Parent = v1.MoveLabel,
        })
        v4 = UDim2.new(0.5, -19, 1, 3)
        v5 = UDim2.new(0, 38, 0, 52)
        v1.MoveImageCTM = Create("ImageLabel")({
            Name = "MoveImageCTM",
            BackgroundTransparency = 1,
            Image = "rbxasset://textures/ui/Settings/Help/UseToolGesture.png",
            ZIndex = 2,
            Size = v5,
            Position = v4,
            Parent = v1.MoveLabel,
        })
        v1.JumpLabel = createTouchLabel("Jump", UDim2.new(0.8, 0, 0.58, 0), UDim2.new(0, v3 + 77, 0, 25), a1)
        v4 = UDim2.new(0.5, -19, 1, 3)
        v5 = UDim2.new(0, 38, 0, 52)
        v1.JumpImage = Create("ImageLabel")({
            Name = "JumpImage",
            BackgroundTransparency = 1,
            Image = "rbxasset://textures/ui/Settings/Help/UseToolGesture.png",
            ZIndex = 2,
            Size = v5,
            Position = v4,
            Parent = v1.JumpLabel,
        })
        v1.EquipLabel = createTouchLabel("Equip/Unequip Tools", UDim2.new(0.5, -60, 0.64, 0), UDim2.new(0, v3 + 120, 0, 25), a1)
        v1.ZoomLabel = createTouchLabel("Zoom In/Out", UDim2.new(0.15, -60, 0.02, 0), UDim2.new(0, 120, 0, 25), a1)
        v4 = UDim2.new(0.5, -26, 1, 3)
        v5 = UDim2.new(0, 53, 0, 59)
        v1.ZoomImage = Create("ImageLabel")({
            Name = "ZoomImage",
            BackgroundTransparency = 1,
            Image = "rbxasset://textures/ui/Settings/Help/ZoomGesture.png",
            ZIndex = 2,
            Size = v5,
            Position = v4,
            Parent = v1.ZoomLabel,
        })
        v1.RotateLabel = createTouchLabel("Rotate Camera", UDim2.new(0.5, -60, 0.02, 0), UDim2.new(0, 120, 0, 25), a1)
        v4 = UDim2.new(0.5, -32, 1, 3)
        v5 = UDim2.new(0, 65, 0, 48)
        v1.RotateImage = Create("ImageLabel")({
            Name = "RotateImage",
            BackgroundTransparency = 1,
            Image = "rbxasset://textures/ui/Settings/Help/RotateCameraGesture.png",
            ZIndex = 2,
            Size = v5,
            Position = v4,
            Parent = v1.RotateLabel,
        })
        v1.UseToolLabel = createTouchLabel("Use Tool", UDim2.new(0.85, -60, 0.02, 0), UDim2.new(0, 120, 0, 25), a1)
        v4 = UDim2.new(0.5, -19, 1, 3)
        v5 = UDim2.new(0, 38, 0, 52)
        v1.ToolImage = Create("ImageLabel")({
            Name = "ToolImage",
            BackgroundTransparency = 1,
            Image = "rbxasset://textures/ui/Settings/Help/UseToolGesture.png",
            ZIndex = 2,
            Size = v5,
            Position = v4,
            Parent = v1.UseToolLabel,
        })

        return v1
    end

    local function createSpatialGamepadHelp(a1)
        -- Line: 557
        -- upvalues: HelpConstants (upval), Create (upval), u8 (val), u116 (upval), Theme (upval)
        local TextLabel, v1, v2, v3, xAlignment
        local GamepadQuest = HelpConstants.Images.GamepadQuest
        local QuestGamepadLabels = HelpConstants.Labels.QuestGamepadLabels
        local Image = GamepadQuest.Image
        local HeightRatio = GamepadQuest.HeightRatio
        local LocalizationKeyPrefix = QuestGamepadLabels.LocalizationKeyPrefix
        local LabelRelativeTextHeight = QuestGamepadLabels.LabelRelativeTextHeight
        local LabelsInfo = QuestGamepadLabels.LabelsInfo
        local v4 = Create("ImageLabel")({
            Name = "SpatialGamepadImage",
            BackgroundTransparency = 1,
            ZIndex = 2,
            Size = UDim2.new(1, 0, HeightRatio, 0),
            Position = UDim2.new(0.5, 0, 0, 0),
            AnchorPoint = Vector2.new(0.5, 0),
            SizeConstraint = Enum.SizeConstraint.RelativeXX,
            Image = Image,
            Parent = a1,
        })
        local UIPadding = u8.Page:FindFirstChildOfClass("UIPadding")
        a1.Size = UDim2.new(a1.Size.X.Scale, a1.Size.X.Offset, 0, (u8.Page.AbsoluteSize.X - (if not UIPadding then 0 else UIPadding.PaddingLeft.Offset + UIPadding.PaddingRight.Offset)) * HeightRatio)
        local v5 = nil
        local v6 = nil

        for i, j in LabelsInfo, v5, v6 do
            v1 = LocalizationKeyPrefix .. j.labelKey
            v2 = u116:Format(v1)
            TextLabel = Create("TextLabel")
            v3 = {
                BackgroundTransparency = 1,
                ZIndex = 2,
                TextScaled = true,
                Name = j.labelKey,
                Position = UDim2.fromScale(j.xPosition, j.yPosition),
                Size = UDim2.fromScale(j.width, LabelRelativeTextHeight),
                Text = v2,
            }
            xAlignment = j.xAlignment or Enum.TextXAlignment.Right
            v3.TextXAlignment = xAlignment
            v3.Font = Theme.font(nil, "HelpGamepad")
            v3.TextColor3 = Theme.color("TextEmphasis")
            v3.TextTransparency = Theme.transparency("TextEmphasis")
            v3.Parent = v4

            TextLabel(v3)
        end
    end

    local function createHelpDisplay(a1)
        -- Line: 609
        -- upvalues: Create (upval), createPCHelp (val), createGamepadHelp (val), createTouchHelp (val)
        -- upvalues: isInExperienceUIVREnabled (upval), createSpatialGamepadHelp (val)
        local v1 = nil
        local v2 = Create("Frame")({
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Name = "HelpFrame" .. tostring(a1),
        })

        if a1 == "KeyboardMouse" then
            Create("UIListLayout")({
                Wraps = true,
                FillDirection = Enum.FillDirection.Horizontal,
                Parent = v2,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 4),
            })
        end

        if a1 == "KeyboardMouse" then
            createPCHelp(v2)
        elseif a1 == "Gamepad" then
            createGamepadHelp(v2)
        elseif a1 == "Touch" then
            v1 = createTouchHelp(v2)
        elseif isInExperienceUIVREnabled and a1 == "SpatialGamepad" then
            createSpatialGamepadHelp(v2)
        end

        return v2, v1
    end

    local function displayHelp(a1) -- Line: 643; upvalues: u8 (val), u92 (upval), UserInputService (upval)
        for k, v in pairs(u8.HelpPages) do
            if v ~= a1 then
                v.Parent = nil
            else
                v.Parent = u8.Page
                u8.Page.Size = v.Size

                if u92 then
                    u8.Page.Size = UDim2.new(v.Size.X.Scale, v.Size.X.Offset, v.Size.Y.Scale, 0)
                end
            end
        end

        if (UserInputService:GetPlatform()) == Enum.Platform.XBoxOne then
            u8.HubRef.PageViewClipper.ClipsDescendants = false
            u8.HubRef.PageView.ClipsDescendants = false
        end
    end

    function switchToHelp(a1)
        -- Line: 661
        -- upvalues: u8 (val), displayHelp (val), GameSettings (upval), updateTouchLayout (val), createHelpDisplay (val)
        -- upvalues: switchToHelp (val)
        local v1 = u8.HelpPages[a1]

        if v1 then
            displayHelp(v1)

            if a1 == "Touch" then
                local TouchMovementMode = GameSettings.TouchMovementMode

                if u8.ActiveHelpScheme ~= TouchMovementMode then
                    updateTouchLayout(TouchMovementMode)
                    return
                end
            end

            return
        end

        local HelpPages = u8.HelpPages
        local HelpPageContents = u8.HelpPageContents
        local v2, v3 = createHelpDisplay(a1)
        HelpPages[a1] = v2
        HelpPageContents[a1] = v3

        switchToHelp(a1)
    end

    local function showTypeOfHelp() -- Line: 678; upvalues: switchToHelp (val), u8 (val)
        switchToHelp(u8:GetCurrentInputType())
    end

    function u8.PageDisplayed(a1)
        -- Line: 682
        -- upvalues: u8 (val), UserInputService (upval), u12 (ref), switchToHelp (val)
        if not u8.LastInputTypeChangedConnection then
            u8.LastInputTypeChangedConnection = UserInputService.LastInputTypeChanged:Connect(function(a1)
                -- Line: 684
                -- upvalues: u12 (upval), switchToHelp (upval), u8 (upval)
                if a1 ~= Enum.UserInputType.Focus and a1 ~= Enum.UserInputType.None then
                    u12 = a1
                    switchToHelp(u8:GetCurrentInputType())
                end
            end)
        end

        u12 = UserInputService:GetLastInputType()
        switchToHelp(u8:GetCurrentInputType())
    end

    function u8.PageHidden(a1) -- Line: 695; upvalues: u8 (val)
        if u8.LastInputTypeChangedConnection then
            u8.LastInputTypeChangedConnection:Disconnect()

            u8.LastInputTypeChangedConnection = nil
        end
    end

    local function adjustForScreenLayout(a1)
        -- Line: 702
        -- upvalues: u8 (val), GameSettings (upval), Utility (upval), GuiService (upval), updateTouchLayout (val)
        if u8:GetCurrentInputType() == "Touch" then
            local TouchMovementMode = GameSettings.TouchMovementMode
            local v1 = Utility:IsSmallTouchScreen()
            local ScreenResolution = a1 or GuiService:GetScreenResolution()
            local v2 = ScreenResolution.y - 350

            if v1 then
                v2 = ScreenResolution.y - 120
            end

            u8.HelpPages.Touch.Size = UDim2.new(1, 0, 0, v2)
            updateTouchLayout(TouchMovementMode)
        end
    end

    u8.TabHeader.Name = "HelpTab"
    local v1 = uiblox["icons/menu/help"]
    u8.TabHeader.TabLabel.Icon.FontFace = BuilderIcons.Font[v1.variant]
    u8.TabHeader.TabLabel.Icon.Text = v1.name
    u8.TabHeader.TabLabel.Title.Text = "Help"
    u8.Page.Name = "Help"

    Utility:OnResized(
        u8,
        function(a1, a2) -- Line: 726; upvalues: u8 (val), adjustForScreenLayout (val)
            if u8.HelpPages.Touch then
                adjustForScreenLayout(a1)
            end
        end
    )

    return u8
end)()

u173.Displayed.Event:connect(function() -- Line: 740; upvalues: u173 (ref)
    u173:PageDisplayed()

    if u173.HubRef.VersionContainer then
        u173.HubRef.VersionContainer.Visible = true
    end
end)

u173.Hidden.Event:connect(function() -- Line: 747; upvalues: u173 (ref)
    u173:PageHidden()

    u173.HubRef.PageViewClipper.ClipsDescendants = true
    u173.HubRef.PageView.ClipsDescendants = true

    u173.HubRef:ShowShield()

    if u173.HubRef.VersionContainer then
        u173.HubRef.VersionContainer.Visible = false
    end
end)

return u173