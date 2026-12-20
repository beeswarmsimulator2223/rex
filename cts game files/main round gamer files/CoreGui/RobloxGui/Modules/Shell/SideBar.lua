-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.SideBar
-- Decompile time: 9.63 ms

local Shell = game:GetService("CoreGui"):FindFirstChild("RobloxGui"):FindFirstChild("Modules"):FindFirstChild("Shell")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local CorePackages = game:GetService("CorePackages")
local GlobalSettings = require(Shell:FindFirstChild("GlobalSettings"))
local Utility = require(Shell:FindFirstChild("Utility"))
local ScreenManager = require(Shell:FindFirstChild("ScreenManager"))
local SoundManager = require(Shell:FindFirstChild("SoundManager"))
local Analytics = require(Shell:FindFirstChild("Analytics"))
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create

return function()
    -- Line: 24
    -- upvalues: Create (val), GlobalSettings (val), SoundManager (val), Analytics (val), ScreenManager (val)
    -- upvalues: GuiService (val), Utility (val), ContextActionService (val)
    local u0 = {}
    local u1 = {}
    local u2 = nil
    local u3 = false
    local u16 = Create("Frame")({
        Name = "ModalOverlay",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 4,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = GlobalSettings.ModalBackgroundColor,
    })
    local u35 = Create("Frame")({
        Name = "SideBarContainer",
        BorderSizePixel = 0,
        ZIndex = 5,
        Size = UDim2.new(0.3, 0, 1, 0),
        Position = UDim2.new(1, 0, 0, 0),
        BackgroundColor3 = GlobalSettings.OverlayColor,
        Parent = u16,
    })
    local u53 = Create("TextButton")({
        Name = "DummySelectionImage",
        Size = UDim2.new(0, 0, 0, 0),
        Visible = false,
        SoundManager:CreateSound("MoveSelection"),
    })
    local u78 = Create("TextLabel")({
        Name = "Text",
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        ZIndex = 6,
        Text = "",
        TextWrapped = true,
        Size = UDim2.new(1, -165, 1, -156),
        Position = UDim2.new(0, 65, 0, 156),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextColor3 = GlobalSettings.WhiteTextColor,
        Font = GlobalSettings.RegularFont,
        FontSize = GlobalSettings.DescriptionSize,
    })

    local function recalcPositions() -- Line: 81; upvalues: u1 (val)
        local v1
        local v2 = #u1

        for i = 1, v2 do
            v1 = u1[i]
            v1.Position = UDim2.new(0, 0, 0, (i - 1) * 75 + 156)
        end
    end

    local BindableEvent = Instance.new("BindableEvent")
    BindableEvent.Name = "ClosedEvent"
    u0.Closed = BindableEvent.Event

    function u0.GetAnalyticsInfo(a1) -- Line: 94; upvalues: Analytics (upval)
        local v1 = {}
        local WidgetId = Analytics.WidgetNames("WidgetId")
        v1[WidgetId] = (Analytics.WidgetNames("SideBarId"))

        return v1
    end

    function u0.AddItem(a1, a2, a3)
        -- Line: 98
        -- upvalues: Create (upval), GlobalSettings (upval), u53 (val), u35 (val), SoundManager (upval)
        -- upvalues: ScreenManager (upval), u0 (val), BindableEvent (val), u1 (val), recalcPositions (val)
        local u27 = Create("TextButton")({
            Name = "SortButton",
            Size = UDim2.new(1, 0, 0, 75),
            BorderSizePixel = 0,
            BackgroundColor3 = GlobalSettings.BlueButtonColor,
            BackgroundTransparency = 1,
            ZIndex = 6,
            Text = "",
            SelectionImageObject = u53,
            Parent = u35,
            SoundManager:CreateSound("MoveSelection"),
        })
        local u51 = Create("TextLabel")({
            Name = "SortName",
            BackgroundTransparency = 1,
            ZIndex = 7,
            Size = UDim2.new(1, -65, 1, 0),
            Position = UDim2.new(0, 65, 0, 0),
            Text = a2,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = GlobalSettings.WhiteTextColor,
            Font = GlobalSettings.RegularFont,
            FontSize = GlobalSettings.MediumFontSize,
            Parent = u27,
        })

        u27.MouseButton1Click:connect(function()
            -- Line: 128
            -- upvalues: SoundManager (upval), ScreenManager (upval), u0 (upval), BindableEvent (upval), a3 (val)
            SoundManager:Play("ButtonPress")
            ScreenManager:CloseCurrent(u0)
            BindableEvent:Fire()
            a3()
        end)

        u27.SelectionGained:connect(function() -- Line: 134; upvalues: u27 (val), u51 (val), GlobalSettings (upval)
            u27.BackgroundTransparency = 0
            u51.TextColor3 = GlobalSettings.TextSelectedColor
        end)

        u27.SelectionLost:connect(function() -- Line: 138; upvalues: u27 (val), u51 (val), GlobalSettings (upval)
            u27.BackgroundTransparency = 1
            u51.TextColor3 = GlobalSettings.WhiteTextColor
        end)

        u1[#u1 + 1] = u27
        recalcPositions()
    end

    function u0.SetText(a1, a2) -- Line: 147; upvalues: u78 (val), u35 (val)
        u78.Text = a2
        u78.Parent = u35
    end

    function u0.ResetText(a1) -- Line: 152; upvalues: u78 (val)
        u78.Text = ""
        u78.Parent = nil
    end

    function u0.RemoveAllItems(a1) -- Line: 157; upvalues: u0 (val), u1 (val)
        u0:ResetText()

        for k, v in pairs(u1) do
            v:Destroy()

            u1[k] = nil
        end
    end

    function u0.SetSelectedObject(a1, a2, a3) -- Line: 165; upvalues: u1 (val), u2 (ref), u3 (ref), GuiService (upval)
        if not (#u1 > 0) then
            u2 = nil
            return
        end

        u2 = a2 and u1[a2] or u1[1]

        if a3 == true and u2 and u3 then
            GuiService.SelectedCoreObject = u2
        end
    end

    function u0.GetPriority(a1) -- Line: 177; upvalues: GlobalSettings (upval)
        return GlobalSettings.OverlayPriority
    end

    function u0.Show(a1)
        -- Line: 181
        -- upvalues: u16 (val), ScreenManager (upval), Utility (upval), GlobalSettings (upval), u35 (val)
        -- upvalues: SoundManager (upval)
        u16.Parent = ScreenManager:GetScreenGuiByPriority((a1:GetPriority()))
        Utility.PropertyTweener(u16, "BackgroundTransparency", 1, GlobalSettings.ModalBackgroundTransparency, 0.25, Utility.EaseInOutQuad, true, nil)
        u35:TweenPositionInternal(UDim2.new(1 - u35.Size.X.Scale, 0, 0, 0), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.25, true, nil)
        SoundManager:Play("SideMenuSlideIn")
    end

    function u0.Hide(a1) -- Line: 190; upvalues: Utility (upval), u16 (val), u35 (val)
        Utility.PropertyTweener(
            u16,
            "BackgroundTransparency",
            0.3,
            1,
            0.25,
            Utility.EaseInOutQuad,
            true,
            function() -- Line: 192; upvalues: u16 (upval)
                u16.Parent = nil
            end
        )

        u35:TweenPositionInternal(UDim2.new(1, 0, 0, 0), Enum.EasingDirection.InOut, Enum.EasingStyle.Sine, 0.25, true)
    end

    function u0.IsFocused(a1) -- Line: 198; upvalues: u3 (ref)
        return u3
    end

    function u0.Focus(a1)
        -- Line: 202
        -- upvalues: u3 (ref), GuiService (upval), u35 (val), u2 (ref), Utility (upval), ContextActionService (upval)
        -- upvalues: ScreenManager (upval), u0 (val), BindableEvent (val)
        u3 = true
        GuiService:AddSelectionParent("SideBar", u35)

        if not u2 then
            a1:SetSelectedObject(1)
        end

        Utility.SetSelectedCoreObject(u2)

        local v1 = ContextActionService
        local ButtonB = Enum.KeyCode.ButtonB

        v1:BindCoreAction(
            "CloseSideBar",
            function(a1, a2, a3) -- Line: 214; upvalues: ScreenManager (upval), u0 (upval), BindableEvent (upval)
                if a2 == Enum.UserInputState.End then
                    ScreenManager:CloseCurrent(u0)
                    BindableEvent:Fire()
                end
            end,
            false,
            ButtonB
        )
    end

    function u0.RemoveFocus(a1)
        -- Line: 223
        -- upvalues: u3 (ref), GuiService (upval), ContextActionService (upval), u2 (ref)
        u3 = false
        GuiService:RemoveSelectionGroup("SideBar")
        ContextActionService:UnbindCoreAction("CloseSideBar")

        u2 = nil
    end

    return u0
end