-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.SettingsPageFactory
-- Decompile time: 20.59 ms

local GuiService = game:GetService("GuiService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local TweenService = game:GetService("TweenService")
local Utility = require(RobloxGui.Modules.Settings.Utility)
local Theme = require(RobloxGui.Modules.Settings.Theme)
local AppCommonLib = require(CorePackages.Workspace.Packages.AppCommonLib)
local Create = AppCommonLib.Create
local Signal = AppCommonLib.Signal
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)

;(RobloxGui:WaitForChild("Modules")):WaitForChild("TenFootInterface")

local FFlagResponsiveUnitsDeprecateTenFoot = SharedFlags.FFlagResponsiveUnitsDeprecateTenFoot
local u68 = require(RobloxGui.Modules.TenFootInterface):IsEnabled()

if u68 then
    u68 = not FFlagResponsiveUnitsDeprecateTenFoot
end

local GetFFlagFixIGMTabTransitions = require(script.Parent.Flags.GetFFlagFixIGMTabTransitions)
local FFlagIEMFocusNavSupportNewButtons = require(script.Parent.Flags.FFlagIEMFocusNavSupportNewButtons)
local FFlagIEMTabFocusNav = SharedFlags.FFlagIEMTabFocusNav
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)

local function Initialize()
    -- Line: 42
    -- upvalues: isSideSheetEnabled (val), Signal (val), FFlagIEMTabFocusNav (val), Create (val), Utility (val)
    -- upvalues: u68 (val), Theme (val), GuiService (val), FFlagIEMFocusNavSupportNewButtons (val), CoreGui (val)
    -- upvalues: UserGameSettings (val), GetFFlagFixIGMTabTransitions (val), TweenService (val)
    local u0 = {
        HubRef = nil,
        LastSelectedObject = nil,
        TabPosition = 0,
        Active = false,
        OpenStateChangedCount = 0,
        ShouldShowBottomBar = not isSideSheetEnabled,
        ShouldShowHubBar = true,
        ShouldDisableDefaultScroll = false,
        IsPageClipped = true,
        SelectARow = nil,
    }
    u0.LastSelectableObjectsUpdated = Signal.new()
    u0.LastSelectableObjects = {}
    u0.PageNextSelectionDown = nil

    if FFlagIEMTabFocusNav then
        u0.FirstSelectableObjectsUpdated = Signal.new()
        u0.FirstSelectableObjects = {}
    end

    local u22 = {}
    local u23 = false
    u0.TabHeader = Create("TextButton")({
        Name = "Header",
        Text = "",
        BackgroundTransparency = 1,
        Size = UDim2.new(0.2, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        Selectable = not not FFlagIEMTabFocusNav,
    })

    if Utility:IsSmallTouchScreen() then
        u0.TabHeader.Size = UDim2.new(0, 84, 1, 0)
    elseif u68 then
        u0.TabHeader.Size = UDim2.new(0, 220, 1, 0)
    end

    if not FFlagIEMTabFocusNav then
        u0.TabHeader.MouseButton1Click:connect(function() -- Line: 87; upvalues: u0 (val)
            if u0.HubRef then
                u0.HubRef:SwitchToPage(u0, true)
            end
        end)
    else
        local function switchToPage() -- Line: 79; upvalues: u0 (val)
            if u0.HubRef and u0.HubRef.Pages.CurrentPage ~= u0 then
                u0.HubRef:SwitchToPage(u0, true)
            end
        end

        u0.TabHeader.Activated:connect(switchToPage)
        u0.TabHeader.SelectionGained:connect(switchToPage)
    end

    local u112 = Create("TextLabel")({
        Name = "Icon",
        BackgroundTransparency = 1,
        Text = "",
        TextScaled = true,
        TextTransparency = 0.5,
        Size = UDim2.new(0.5, 0, 0.5, 0),
        Position = UDim2.new(0, 10, 0.5, -18),
        TextColor3 = Color3.new(1, 1, 1),
        Parent = u0.TabHeader,
    })
    Create("UIAspectRatioConstraint")({Name = "AspectRatioConstraint", AspectRatio = 1, Parent = u112})

    local u146 = Create("TextLabel")({
        Name = "Title",
        Text = "",
        BackgroundTransparency = 1,
        TextTransparency = 0.5,
        Font = Theme.font(Enum.Font.SourceSansBold, "Button"),
        TextColor3 = Color3.new(1, 1, 1),
        Size = UDim2.new(1.05, 0, 1, 0),
        Position = UDim2.new(1.2, Theme.TabHeaderIconPadding, 0, -2),
        TextXAlignment = Enum.TextXAlignment.Left,
    })
    u146.TextSize = Theme.textSize(24)
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
    UITextSizeConstraint.MaxTextSize = Theme.textSize(24)
    u146.Parent = u112

    if Utility:IsPortrait() and Utility:IsSmallTouchScreen() then
        UITextSizeConstraint.Parent = u146
    end

    if Utility:IsSmallTouchScreen() then
        u146.TextSize = Theme.textSize(18)
        UITextSizeConstraint.MaxTextSize = Theme.textSize(18)
    elseif u68 then
        u146.TextSize = Theme.textSize(48)
        UITextSizeConstraint.MaxTextSize = Theme.textSize(48)
    end

    Create("ImageLabel")({
        Name = "TabSelection",
        Visible = false,
        BorderSizePixel = 0,
        BackgroundColor3 = Theme.color("TabSelection"),
        BackgroundTransparency = Theme.transparency("TabSelection"),
        Size = UDim2.new(1, -2, 0, 2),
        Position = UDim2.new(0, 3, 1, -2),
        Parent = u0.TabHeader,
    })

    local u228 = Create("Frame")({
        Name = "TabLabel",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 1, 0),
        Parent = u0.TabHeader,
    })
    Create("UIListLayout")({
        Name = "Layout",
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 10),
        Parent = u228,
    })

    u112.Parent = u228
    u146.Parent = u228
    u146.Size = UDim2.new(0, 0, 0, 0)
    u146.AutomaticSize = Enum.AutomaticSize.XY

    Utility:OnResized(
        u0.TabHeader,
        function()
            -- Line: 172
            -- upvalues: u0 (val), Utility (upval), u112 (val), u68 (upval), Theme (upval), u228 (val), u146 (val)
            local v1

            if not u0.TabHeader then
                return
            end

            if Utility:IsSmallTouchScreen() then
                u112.Size = UDim2.new(0, 34, 0, 28)
            elseif not u68 then
                v1 = Theme.getIconSize(Theme.IconSize.Medium)
                u112.Size = UDim2.fromOffset(v1, v1)
            else
                u112.Size = UDim2.new(0, 88, 0, 74)
            end

            v1 = Utility:IsPortrait()
            local Layout = u228.Layout

            if not v1 then
                if Utility:IsSmallTouchScreen() then
                    u146.FontSize = Theme.fontSize(Enum.FontSize.Size18)
                end

                Layout.FillDirection = Enum.FillDirection.Horizontal
                Layout.Padding = UDim.new(0, 10)
            else
                if Utility:IsSmallTouchScreen() then
                    u146.FontSize = Theme.fontSize(Enum.FontSize.Size14)
                end

                u112.Size = UDim2.new(0, 22, 0, 22)
                Layout.FillDirection = Enum.FillDirection.Vertical
                Layout.Padding = UDim.new(0, 0)
            end

            u112.Size = UDim2.fromOffset(u112.Size.X.Offset * 0.6666666666666666, u112.Size.Y.Offset * 0.6666666666666666)
        end
    )

    u0.Page = Create("Frame")({
        Name = "Page",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    })
    Create("UIPadding")({
        PaddingLeft = UDim.new(0, 12),
        PaddingRight = UDim.new(0, 11),
        Parent = u0.Page,
    })

    u0.PageListLayout = Create("UIListLayout")({
        Name = "RowListLayout",
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Top,
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = u0.Page,
    })
    u0.Page.SelectionGroup = true
    u0.Displaying = Instance.new("BindableEvent")
    u0.Displaying.Name = "Displaying"
    u0.Displayed = Instance.new("BindableEvent")
    u0.Displayed.Name = "Displayed"

    u0.Displayed.Event:connect(function() -- Line: 243; upvalues: u0 (val)
        if not u0.HubRef.Shield.Visible then
            return
        end

        u0:SelectARow()
    end)

    u0.Hidden = Instance.new("BindableEvent")
    u0.Hidden.Event:connect(function() -- Line: 251; upvalues: GuiService (upval), u0 (val)
        if GuiService.SelectedCoreObject and GuiService.SelectedCoreObject:IsDescendantOf(u0.Page) then
            GuiService.SelectedCoreObject = nil
        end
    end)

    u0.Hidden.Name = "Hidden"

    function u0.getValueChangerFrame(a1, a2) -- Line: 259
        if type(a2) ~= "table" then
            return a2
        end

        return a2.SliderFrame and a2.SliderFrame
            or a2.SelectorFrame or a2.DropDownFrame
    end

    function u0.SelectARow(a1, a2)
        -- Line: 273
        -- upvalues: FFlagIEMTabFocusNav (upval), GuiService (upval), u0 (val), u22 (val)
        -- upvalues: FFlagIEMFocusNavSupportNewButtons (upval), CoreGui (upval)
        if FFlagIEMTabFocusNav and not a2 and GuiService.SelectedCoreObject == u0.TabHeader then
            return
        end

        if not a2
            and GuiService.SelectedCoreObject
            and GuiService.SelectedCoreObject:IsDescendantOf(u0.Page) then
            return
        end

        if u0.LastSelectedObject then
            GuiService.SelectedCoreObject = u0.LastSelectedObject
            return
        end

        if u22 and #u22 > 0 then
            local LayoutOrder = (1 / 0)
            local ValueChanger = u22[1].ValueChanger

            for i, j in u22 do
                if j.SelectionFrame and j.SelectionFrame.LayoutOrder < LayoutOrder then
                    LayoutOrder = j.SelectionFrame.LayoutOrder
                    ValueChanger = j
                end
            end

            GuiService.SelectedCoreObject = u0:getValueChangerFrame(ValueChanger.ValueChanger)

            return
        end

        if u0.PageNextSelectionDown then
            if not FFlagIEMFocusNavSupportNewButtons or u0.PageNextSelectionDown:IsDescendantOf(CoreGui) then
                GuiService.SelectedCoreObject = u0.PageNextSelectionDown
            end
        end
    end

    function u0.Display(a1, a2, a3)
        -- Line: 305
        -- upvalues: u0 (val), u112 (val), u146 (val), UserGameSettings (upval), GetFFlagFixIGMTabTransitions (upval)
        -- upvalues: u23 (ref), TweenService (upval)
        u0.OpenStateChangedCount = u0.OpenStateChangedCount + 1

        if u0.TabHeader then
            u0.TabHeader.TabSelection.Visible = true
            u112.TextTransparency = 0
            u146.TextTransparency = 0
        end

        u0.Page.Parent = a2
        u0.Page.Visible = true

        u0.Displaying:Fire()

        local u33 = UDim2.new(0, 0, 0, 0)

        if a3 then
            u0.Page.Position = u33

            if UserGameSettings.ReducedMotion then
                a2.InnerCanvasGroupShow.Visible = false
            end

            if GetFFlagFixIGMTabTransitions() then
                if UserGameSettings.ReducedMotion then
                    a2.InnerCanvasGroupShow.GroupTransparency = 0
                end

                u0.Page.Position = u33
            end

            u0.Page.Visible = true
            u23 = true

            u0.Displayed:Fire()

            return
        end

        if not UserGameSettings.ReducedMotion then
            u0.Page:TweenPositionInternal(
                u33,
                Enum.EasingDirection.In,
                Enum.EasingStyle.Quad,
                0.1,
                true,
                function()
                    -- Line: 320
                    -- upvalues: UserGameSettings (upval), a2 (val), GetFFlagFixIGMTabTransitions (upval), u0 (upval)
                    -- upvalues: u33 (val), u23 (upval)
                    if UserGameSettings.ReducedMotion then
                        a2.InnerCanvasGroupShow.Visible = false
                    end

                    if GetFFlagFixIGMTabTransitions() then
                        if UserGameSettings.ReducedMotion then
                            a2.InnerCanvasGroupShow.GroupTransparency = 0
                        end

                        u0.Page.Position = u33
                    end

                    u0.Page.Visible = true
                    u23 = true

                    u0.Displayed:Fire()
                end
            )
            return
        end

        u0.Page.Position = u33
        a2.InnerCanvasGroupShow.GroupTransparency = 1
        a2.InnerCanvasGroupShow.Visible = true
        u0.Page.Parent = a2.InnerCanvasGroupShow
        u0.Page.Visible = true
        local v1 = TweenInfo.new(0.25)
        local v2 = TweenService:Create(
            a2.InnerCanvasGroupShow,
            v1,
            {GroupTransparency = 0}
        )

        v2:Play()

        v2.Completed:Connect(function()
            -- Line: 351
            -- upvalues: u0 (upval), a2 (val), UserGameSettings (upval), GetFFlagFixIGMTabTransitions (upval), u33 (val)
            -- upvalues: u23 (upval)
            u0.Page.Parent = a2

            if UserGameSettings.ReducedMotion then
                a2.InnerCanvasGroupShow.Visible = false
            end

            if GetFFlagFixIGMTabTransitions() then
                if UserGameSettings.ReducedMotion then
                    a2.InnerCanvasGroupShow.GroupTransparency = 0
                end

                u0.Page.Position = u33
            end

            u0.Page.Visible = true
            u23 = true

            u0.Displayed:Fire()
        end)
    end

    function u0.Hide(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 366
        -- upvalues: u0 (val), u112 (val), u146 (val), UserGameSettings (upval), u23 (ref), TweenService (upval)
        u0.OpenStateChangedCount = u0.OpenStateChangedCount + 1

        if u0.TabHeader then
            u0.TabHeader.TabSelection.Visible = false
            u112.TextTransparency = 0.5
            u146.TextTransparency = 0.5
        end

        if u0.Page.Parent then
            local u31 = UDim2.new(1 * a2, 0, 0, 0)

            local function u32()
                -- Line: 377
                -- upvalues: UserGameSettings (upval), a7 (val), a6 (val), u0 (upval), a3 (val), u23 (upval)
                if UserGameSettings.ReducedMotion and a7 then
                    a6.InnerCanvasGroupHide.Visible = false
                end

                u0.Page.Visible = false
                u0.Page.Position = UDim2.new(u0.TabPosition - a3, 0, 0, 0)
                u23 = false

                u0.Hidden:Fire()
            end

            local function u36()
                -- Line: 387
                -- upvalues: a4 (val), u0 (upval), u31 (val), UserGameSettings (upval), a7 (val), a6 (val), a3 (val)
                -- upvalues: u23 (upval), TweenService (upval), u32 (val)
                if a4 then
                    u0.Page.Position = u31

                    if UserGameSettings.ReducedMotion and a7 then
                        a6.InnerCanvasGroupHide.Visible = false
                    end

                    u0.Page.Visible = false
                    u0.Page.Position = UDim2.new(u0.TabPosition - a3, 0, 0, 0)
                    u23 = false

                    u0.Hidden:Fire()

                    return
                end

                if UserGameSettings.ReducedMotion and a7 then
                    a6.InnerCanvasGroupHide.GroupTransparency = 0
                    a6.InnerCanvasGroupHide.Visible = true
                    u0.Page.Parent = a6.InnerCanvasGroupHide
                    local v1 = TweenInfo.new(0.25)
                    local v2 = TweenService:Create(
                        a6.InnerCanvasGroupHide,
                        v1,
                        {GroupTransparency = 1}
                    )

                    v2:Play()

                    v2.Completed:Connect(function()
                        -- Line: 403
                        -- upvalues: u0 (upval), a6 (upval), u31 (upval), UserGameSettings (upval), a7 (upval)
                        -- upvalues: a3 (upval), u23 (upval)
                        u0.Page.Parent = a6
                        u0.Page.Position = u31

                        if UserGameSettings.ReducedMotion and a7 then
                            a6.InnerCanvasGroupHide.Visible = false
                        end

                        u0.Page.Visible = false
                        u0.Page.Position = UDim2.new(u0.TabPosition - a3, 0, 0, 0)
                        u23 = false

                        u0.Hidden:Fire()
                    end)

                    return
                end

                u0.Page:TweenPositionInternal(u31, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.1, true, u32)
            end

            if a5 then
                local OpenStateChangedCount = u0.OpenStateChangedCount
                delay(
                    a5,
                    function() -- Line: 422; upvalues: OpenStateChangedCount (val), u0 (upval), u36 (val)
                        if OpenStateChangedCount == u0.OpenStateChangedCount then
                            u36()
                        end
                    end
                )

                return
            end

            u36()
        end
    end

    function u0.GetDisplayed(a1) -- Line: 433; upvalues: u23 (ref)
        return u23
    end

    function u0.GetVisibility(a1) -- Line: 437; upvalues: u0 (val)
        return u0.Page.Parent
    end

    function u0.GetTabHeader(a1) -- Line: 441; upvalues: u0 (val)
        return u0.TabHeader
    end

    function u0.GetRows(a1) -- Line: 445; upvalues: u22 (val)
        return u22
    end

    function u0.SetHub(a1, a2) -- Line: 449; upvalues: u0 (val), u22 (val)
        u0.HubRef = a2

        for k, v in next, u22 do
            if type(v.ValueChanger) == "table" then
                v.ValueChanger.HubRef = u0.HubRef
            end
        end
    end

    function u0.GetSize(a1) -- Line: 459; upvalues: u0 (val)
        return u0.Page.AbsoluteSize
    end

    function u0.AddRow(a1, a2, a3, a4, a5) -- Line: 463; upvalues: u22 (val), u0 (val)
        u22[#u22 + 1] = {SelectionFrame = a2, Label = a3, ValueChanger = a4}
        local Offset = 0

        if a2 then
            Offset = a2.Size.Y.Offset
        end

        if not a5 then
            u0.Page.Size = UDim2.new(1, 0, 0, u0.Page.Size.Y.Offset + Offset)
        else
            u0.Page.Size = UDim2.new(1, 0, 0, u0.Page.Size.Y.Offset + Offset + a5)
        end

        if u0.HubRef and type(a4) == "table" then
            a4.HubRef = u0.HubRef
        end
    end

    return u0
end

return {
    CreateNewPage = function(a1) -- Line: 488; upvalues: Initialize (val)
        return (Initialize())
    end,
}