-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.PresentationCommon.TenFootSideBar
-- Decompile time: 5.35 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Parent = script.Parent.Parent.Parent
local ClosePlayerDropDown = require(Parent.Actions.ClosePlayerDropDown)
local SetPlayerListVisibility = require(Parent.Actions.SetPlayerListVisibility)
local isNewInGameMenuEnabled = require(CoreGui.RobloxGui.Modules.isNewInGameMenuEnabled)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local v1 = Roact.PureComponent:extend("TenFootSideBar")

function v1.init(a1) -- Line: 22
    a1.sideBar = nil
end

function v1.render(a1) -- Line: 26
    return nil
end

function v1:openSidebar(a2)
    -- Line: 30
    -- upvalues: RunService (val), Players (val), GuiService (val), RobloxGui (val), isNewInGameMenuEnabled (val)
    local v1 = not RunService:IsStudio() and a2 ~= Players.LocalPlayer

    if not v1 then
        self.props.closeSideBar()
        return
    end

    local SelectedCoreObject = GuiService.SelectedCoreObject
    local ScreenManager = RobloxGui.Modules:FindFirstChild("ScreenManager")
        or RobloxGui.Modules.Shell.ScreenManager
    local v2 = require(ScreenManager)
    local LocalizedStrings = RobloxGui.Modules:FindFirstChild("LocalizedStrings")
        or RobloxGui.Modules.Shell.LocalizedStrings
    local v3 = require(LocalizedStrings)

    if not self.sideBar then
        local SideBar = RobloxGui.Modules:FindFirstChild("SideBar")
            or RobloxGui.Modules.Shell.SideBar
        self.sideBar = require(SideBar)()
    end

    self.sideBar:RemoveAllItems()

    if v1 then
        self.sideBar:AddItem(
            v3:LocStringUA("Xbox.Old.ReportPlayer"),
            function()
                -- Line: 58
                -- upvalues: self (val), GuiService (upval), isNewInGameMenuEnabled (upval), RobloxGui (upval), a2 (val)
                self.props.closePlayerList()

                GuiService.SelectedCoreObject = nil

                if isNewInGameMenuEnabled() then
                    require(RobloxGui.Modules.InGameMenuInit).openReportDialog(a2, self.__componentName)
                    return
                end

                ;(require(RobloxGui.Modules.Settings.Pages.ReportAbuseMenuContainerPage)):ReportPlayer(a2, self.__componentName)
            end
        )
    end

    local u92 = nil
    u92 = (self.sideBar.Closed:connect(function()
        -- Line: 75
        -- upvalues: u92 (ref), self (val), SelectedCoreObject (val), GuiService (upval)
        u92:disconnect()
        self.props.closeSideBar()

        if self.props.playerListVisible then
            if SelectedCoreObject and SelectedCoreObject.Parent then
                GuiService.SelectedCoreObject = SelectedCoreObject
                return
            end

            self.props.closePlayerList()
            self.props.openPlayerList()
        end
    end))

    v2:OpenScreen(self.sideBar, false)
end

function v1.didMount(a1) -- Line: 92
    if a1.props.sideBarVisible then
        a1:openSidebar(a1.props.selectedPlayer)
    end
end

function v1.didUpdate(a1, a2) -- Line: 98
    if a1.props.sideBarVisible and a1.props.sideBarVisible ~= a2.sideBarVisible then
        a1:openSidebar(a1.props.selectedPlayer)
    end
end

return RoactRodux.connect(
    function(a1) -- Line: 104
        local v1 = {selectedPlayer = a1.playerDropDown.selectedPlayer}
        local isTenFootInterface = a1.displayOptions.isTenFootInterface
            and a1.playerDropDown.isVisible
        v1.sideBarVisible = isTenFootInterface
        v1.playerListVisible = a1.displayOptions.isVisible

        return v1
    end,
    function(a1) -- Line: 112; upvalues: ClosePlayerDropDown (val), SetPlayerListVisibility (val)
        return {
            closeSideBar = function() -- Line: 114; upvalues: a1 (val), ClosePlayerDropDown (upval)
                return a1(ClosePlayerDropDown())
            end,
            closePlayerList = function() -- Line: 118; upvalues: a1 (val), SetPlayerListVisibility (upval)
                return a1(SetPlayerListVisibility(false))
            end,
            openPlayerList = function() -- Line: 122; upvalues: a1 (val), SetPlayerListVisibility (upval)
                return a1(SetPlayerListVisibility(true))
            end,
        }
    end
)(v1)