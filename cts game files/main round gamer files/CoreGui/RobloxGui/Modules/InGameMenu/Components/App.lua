-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.App
-- Decompile time: 3.21 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local Parent = script.Parent.Parent
local InGameMenuPolicy = require(Parent.InGameMenuPolicy)
local ViewportOverlay = require(script.Parent.ViewportOverlay)
local SideNavigation = require(script.Parent.SideNavigation)
local LeaveGameDialog = require(script.Parent.LeaveGameDialog)
local PageContainer = require(script.Parent.PageContainer)
local RespawnDialog = require(script.Parent.RespawnDialog)
local ReportDialog = require(script.Parent.ReportPage.ReportDialog)
local ReportSentDialog = require(script.Parent.ReportPage.ReportSentDialog)
local ControlLayoutSetter = require(script.Parent.ControlsPage.ControlLayoutSetter)
local Connection = require(script.Parent.Connection)
local EducationalPopup = require(script.Parent.EducationalPopup)
local MenuIconTooltip = require(script.Parent.MenuIconTooltip)
local FullscreenTitleBar = require(script.Parent.FullscreenTitleBar)
local Flags = Parent.Flags
local FFlagLuaMenuPerfImprovements = require(Flags.FFlagLuaMenuPerfImprovements)
local Constants = require(Parent.Resources.Constants)

return RoactRodux.connect(
    function(a1, a2) -- Line: 82
        return {isMenuOpen = a1.isMenuOpen}
    end,
    nil
)(
    (InGameMenuPolicy.connect(function(a1, a2) -- Line: 75
        return {
            enableFullscreenTitleBar = a1.enableFullscreenTitleBar(),
            isEducationalPopupEnabled = a1.enableEducationalPopup(),
        }
    end)(function(a1)
        -- Line: 32
        -- upvalues: Roact (val), FullscreenTitleBar (val), Constants (val), FFlagLuaMenuPerfImprovements (val)
        -- upvalues: ViewportOverlay (val), SideNavigation (val), LeaveGameDialog (val), PageContainer (val)
        -- upvalues: RespawnDialog (val), ReportDialog (val), ReportSentDialog (val), ControlLayoutSetter (val)
        -- upvalues: Connection (val), EducationalPopup (val), MenuIconTooltip (val)
        local v1
        local v2 = nil

        if a1.enableFullscreenTitleBar then
            v2 = Roact.createElement(
                FullscreenTitleBar,
                {displayOrder = Constants.DisplayOrder.FullscreenTitleBar}
            )
        end

        if not FFlagLuaMenuPerfImprovements then
            local createFragment_3 = Roact.createFragment
            v1 = {
                Overlay = Roact.createElement(ViewportOverlay),
                SideNavigation = Roact.createElement(SideNavigation),
                LeaveGameDialog = Roact.createElement(LeaveGameDialog),
                PageContainer = Roact.createElement(PageContainer),
                RespawnDialog = Roact.createElement(RespawnDialog),
                ReportDialog = Roact.createElement(ReportDialog),
                ReportSentDialog = Roact.createElement(ReportSentDialog),
                ControlLayoutSetter = Roact.createElement(ControlLayoutSetter),
                Connection = Roact.createElement(Connection),
            }
            v1.EducationalPopup = a1.isEducationalPopupEnabled
                and Roact.createElement(EducationalPopup)
                or nil
            v1.MenuIconTooltip = a1.isEducationalPopupEnabled
                and Roact.createElement(MenuIconTooltip)
                or nil
            v1.FullscreenTitleBar = v2

            return createFragment_3(v1)
        end

        local createFragment = Roact.createFragment
        v1 = {}
        local v3 = a1.isMenuOpen
            and Roact.createFragment({
                Overlay = Roact.createElement(ViewportOverlay),
                SideNavigation = Roact.createElement(SideNavigation),
                LeaveGameDialog = Roact.createElement(LeaveGameDialog),
                PageContainer = Roact.createElement(PageContainer),
                RespawnDialog = Roact.createElement(RespawnDialog),
                ReportDialog = Roact.createElement(ReportDialog),
                ReportSentDialog = Roact.createElement(ReportSentDialog),
                ControlLayoutSetter = Roact.createElement(ControlLayoutSetter),
            })
            or nil
        v1.Content = v3
        v1.Connection = Roact.createElement(Connection)
        v1.EducationalPopup = a1.isEducationalPopupEnabled and Roact.createElement(EducationalPopup)
            or nil
        v1.MenuIconTooltip = a1.isEducationalPopupEnabled and Roact.createElement(MenuIconTooltip)
            or nil
        v1.FullscreenTitleBar = v2

        return createFragment(v1)
    end))
)