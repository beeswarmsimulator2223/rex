-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.VRBottomUnibar
-- Decompile time: 9.81 ms

local CorePackages = game:GetService("CorePackages")
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local VrSpatialUi = require(CorePackages.Workspace.Packages.VrSpatialUi)
local PanelType = VrSpatialUi.Constants.PanelType
local Panel3DInSpatialUI = VrSpatialUi.Panel3DInSpatialUI
local Parent = script.Parent.Parent.Parent
local Unibar = require(Parent.Chrome.ChromeShared.Unibar)
local MenuIcon = require(Parent.TopBar.Components.Presentation.MenuIcon)
local MenuIcon_2 = require(Parent.TopBar.ComponentsV2.MenuIcon)
local useSelector = require(CorePackages.Workspace.Packages.RoactUtils).Hooks.RoactRodux.useSelector
local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local FFlagTopBarSignalizeKeepOutAreas = CoreGuiCommon.Flags.FFlagTopBarSignalizeKeepOutAreas
local InExperienceTopBar = require(CorePackages.Workspace.Packages.InExperienceTopBar)
local ExperienceAgeRatingBadge = require(CorePackages.Workspace.Packages.InExperienceTopBar.ExperienceAgeRatingBadge)
local FFlagExperienceAgeRatingBadge = InExperienceTopBar.Flags.FFlagExperienceAgeRatingBadge
local FFlagTopBarRefactor = InExperienceTopBar.Flags.FFlagTopBarRefactor

local function MenuIconWrapper(a1)
    -- Line: 30
    -- upvalues: FFlagTopBarSignalizeKeepOutAreas (val), CoreGuiCommon (val), useSelector (val)
    -- upvalues: FFlagTopBarRefactor (val), React (val), MenuIcon_2 (val), MenuIcon (val)
    local v1 = nil

    if FFlagTopBarSignalizeKeepOutAreas then
        v1 = CoreGuiCommon.Stores.GetKeepOutAreasStore(false)
    end

    local v2 = if not useSelector(function(a1) -- Line: 36
        if a1 and a1.displayOptions then
            return a1.displayOptions.menuOpen
        end

        return false
    end) then
        1
    else
        1.5

    if FFlagTopBarRefactor then
        return (React.createElement(
            MenuIcon_2,
            {showBadgeOver12 = a1.showBadgeOver12}
        ))
    end

    return (React.createElement(
        MenuIcon,
        {
            layout = a1.layout,
            iconScale = v2,
            showBadgeOver12 = a1.showBadgeOver12,
            onAreaChanged = if not FFlagTopBarSignalizeKeepOutAreas then nil else v1.setKeepOutArea,
        }
    ))
end

return React.memo(function(a1)
    -- Line: 52
    -- upvalues: FFlagExperienceAgeRatingBadge (val), FFlagExperienceAgeRatingBadge (val), React (val)
    -- upvalues: Panel3DInSpatialUI (val), PanelType (val), FFlagTopBarRefactor (val), Foundation (val)
    -- upvalues: MenuIconWrapper (val), Unibar (val), ExperienceAgeRatingBadge (val)
    -- types: a1: table
    local u4 = FFlagExperienceAgeRatingBadge

    if u4 then
        u4 = a1.showBadgeOver12 == true
    end

    local u14 = nil
    local u22 = nil

    if FFlagExperienceAgeRatingBadge then
        local v1, v2 = React.useBinding(true)
        u14 = v1
        local u15 = v2
        local v3 = {u15}
        u22 = React.useCallback(
            function(a1) -- Line: 58; upvalues: u15 (ref); types: a1: userdata
                u15(a1.GroupTransparency < 1)
            end,
            v3
        )
    end

    if not Panel3DInSpatialUI then
        return nil
    end

    return (React.createElement(
        Panel3DInSpatialUI,
        {
            panelType = PanelType.BottomBar,
            keepVisibleWhenTopBarHidden = if not FFlagExperienceAgeRatingBadge then nil else u4,
            controlsVisible = if not FFlagExperienceAgeRatingBadge then nil else u14,
            renderFunction = function(a1_2)
                -- Line: 69
                -- upvalues: React (upval), FFlagExperienceAgeRatingBadge (upval), u14 (ref), u22 (ref)
                -- upvalues: FFlagTopBarRefactor (upval), Foundation (upval), MenuIconWrapper (upval), a1 (val)
                -- upvalues: u4 (val), Unibar (upval), ExperienceAgeRatingBadge (upval)
                -- types: a1_2: userdata
                local v1, v2, v3
                local createElement = React.createElement
                local v4 = {
                    Name = if not FFlagExperienceAgeRatingBadge then nil else "AnimatablePanelManagedContent",
                }
                v4.Visible = if not FFlagExperienceAgeRatingBadge then nil else u14
                v4[React.Change.GroupTransparency] = u22
                v4.BackgroundTransparency = 1
                v4.BorderSizePixel = 0
                local v5 = if not FFlagExperienceAgeRatingBadge then
                    if not FFlagTopBarRefactor then
                        UDim2.new(1, 0, 1, 0)
                    else
                        UDim2.new(1, 0, 0, 0)
                else
                    UDim2.fromOffset(0, a1_2.Y)
                v4.Size = v5
                v4.AutomaticSize = if not FFlagExperienceAgeRatingBadge then
                    if not FFlagTopBarRefactor then nil else Enum.AutomaticSize.Y
                else
                    Enum.AutomaticSize.X
                v5 = {}
                local createElement_2 = React.createElement
                local v6 = {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 8),
                }
                v5.ListLayout = createElement_2("UIListLayout", v6)

                if not FFlagTopBarRefactor then
                    local createElement_5 = React.createElement
                    v6 = {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(0, 0, 1, 0),
                        AutomaticSize = Enum.AutomaticSize.X,
                    }
                    v3 = {}
                    local createElement_6 = React.createElement
                    v1 = {layout = 1}
                    local showBadgeOver12_2 = a1.showBadgeOver12 and not u4
                    v1.showBadgeOver12 = showBadgeOver12_2
                    v3.MenuIcon = createElement_6(MenuIconWrapper, v1)
                    v2 = createElement_5("Frame", v6, v3)
                else
                    local createElement_3 = React.createElement
                    local View = Foundation.View
                    v6 = {
                        Size = UDim2.new(0, 0, 1, 0),
                        AutomaticSize = Enum.AutomaticSize.X,
                        aspectRatio = {
                            AspectRatio = 1,
                            AspectType = Enum.AspectType.ScaleWithParentSize,
                            DominantAxis = Enum.DominantAxis.Height,
                        },
                    }
                    v3 = {}
                    local createElement_4 = React.createElement
                    v1 = {layout = 1}
                    local showBadgeOver12 = a1.showBadgeOver12 and not u4
                    v1.showBadgeOver12 = showBadgeOver12
                    v3.MenuIcon = createElement_4(MenuIconWrapper, v1)
                    v2 = createElement_3(View, v6, v3)
                end

                v5.MenuIconFrame = v2
                v5.UnibarFrame = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(0, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.XY,
                    },
                    {
                        Unibar = React.createElement(
                            Unibar,
                            {
                                layoutOrder = 1,
                                onAreaChanged = function() -- Line: 125
                                end,
                                onMinWidthChanged = function() -- Line: 126
                                end,
                            }
                        ),
                    }
                )
                local v7 = createElement(if not FFlagExperienceAgeRatingBadge then "Frame" else "CanvasGroup", v4, v5)

                if not FFlagExperienceAgeRatingBadge then
                    return v7
                end

                return React.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
                    {
                        Layout = React.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Horizontal,
                                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                Padding = UDim.new(0, 8),
                            }
                        ),
                        Controls = v7,
                        AgeRating = if not u4 then
                            nil
                        else
                            React.createElement(
                                ExperienceAgeRatingBadge,
                                {layoutOrder = 1, universeId = tostring(game.GameId)}
                            ),
                    }
                )
            end,
            requireCanvasGroup = not FFlagExperienceAgeRatingBadge,
        }
    ))
end)