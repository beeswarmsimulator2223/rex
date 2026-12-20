-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ReportAbuseMenuContainerPage
-- Decompile time: 7.32 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Roact = require(CorePackages.Packages.Roact)
local Utility = require(RobloxGui.Modules.Settings.Utility)
local BuilderIcons = require(CorePackages.Packages.BuilderIcons)
local uiblox = BuilderIcons.Migration.uiblox
local Foundation = require(CorePackages.Packages.Foundation)
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local LegacyAbuseReportMenu = require(RobloxGui.Modules.AbuseReportMenu).LegacyAbuseReportMenu
local AbuseReportMenuV2 = require(RobloxGui.Modules.AbuseReportMenu).AbuseReportMenuV2
local ReportAbuseAnalytics = require(RobloxGui.Modules.AbuseReportMenu).ReportAbuseAnalytics
local Chrome = RobloxGui.Modules.Chrome
local u60 = require(CorePackages.Workspace.Packages.Chrome).Enabled()
local Service = if not u60 then nil else require(Chrome.Service)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagInExperienceReportClosingBugfix = SharedFlags.FFlagInExperienceReportClosingBugfix
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagHideShortcutsOnReportDropdown = require(RobloxGui.Modules.AbuseReportMenu.Flags.FFlagHideShortcutsOnReportDropdown)
local FFlagReportFocusNavIEMButtons = require(RobloxGui.Modules.AbuseReportMenu.Flags.FFlagReportFocusNavIEMButtons)
local FFlagReportFocusNavCloseButton = require(RobloxGui.Modules.AbuseReportMenu.Flags.FFlagReportFocusNavCloseButton)
local FFlagStandardizeSafetyIcon = SharedFlags.FFlagStandardizeSafetyIcon
local u103 = game:DefineFastFlag("SwitchOverToAbuseReportMenuV2", false)
local u118 = (function()
    -- Line: 38
    -- upvalues: RobloxGui (val), Utility (val), uiblox (val), FFlagStandardizeSafetyIcon (val), IconName (val)
    -- upvalues: IconVariant (val), BuilderIcons (val), isSideSheetEnabled (val), u103 (val), Roact (val)
    -- upvalues: AbuseReportMenuV2 (val), LegacyAbuseReportMenu (val), FFlagInExperienceReportClosingBugfix (val)
    -- upvalues: u60 (val), Service (val), FFlagHideShortcutsOnReportDropdown (val), FFlagReportFocusNavIEMButtons (val)
    -- upvalues: FFlagReportFocusNavCloseButton (val)
    local u8 = require(RobloxGui.Modules.Settings.SettingsPageFactory):CreateNewPage()

    function u8._onHiddenCallback() -- Line: 42
    end

    function u8._onDisplayedCallback() -- Line: 43
    end

    function u8._onDisplayingCallback() -- Line: 44
    end

    function u8._onSettingsHiddenCallback() -- Line: 45
    end

    function u8._setNextPlayerToReportCallback() -- Line: 46
    end

    function u8._onMenuWidthChange() -- Line: 47
    end

    function u8.SetHub(a1, a2) -- Line: 49; upvalues: u8 (val)
        u8.HubRef = a2
        u8.HubRef.SettingsShowSignal:connect(function(a1) -- Line: 53; upvalues: u8 (upval)
            if not a1 then
                u8:onSettingsHidden()
            end
        end)

        return u8
    end

    function u8.showAlert(a1, a2, a3, a4) -- Line: 62; upvalues: Utility (upval), u8 (val)
        Utility:ShowAlert(a2, a3, u8.HubRef, a4)
    end

    function u8.showReportSentPage(a1, a2) -- Line: 66; upvalues: u8 (val)
        u8.HubRef.ReportSentPageV2:ShowReportedPlayer(a2, true)
    end

    function u8.HideMenu(a1) -- Line: 70; upvalues: u8 (val)
        u8.HubRef:SetVisibility(false, true)
    end

    function u8.ShowMenu(a1) -- Line: 74; upvalues: u8 (val)
        u8.HubRef:SetVisibility(true, true, u8, nil, "ScreenshotUnhide")
    end

    function u8.onHidden(a1) -- Line: 78; upvalues: u8 (val)
        u8._onHiddenCallback()
    end

    function u8.onSettingsHidden(a1) -- Line: 82; upvalues: u8 (val)
        u8._onSettingsHiddenCallback()
    end

    function u8.onDisplayed(a1) -- Line: 86; upvalues: u8 (val)
        u8._onDisplayedCallback()
    end

    function u8.onDisplaying(a1) -- Line: 90; upvalues: u8 (val)
        u8._onDisplayingCallback()
    end

    function u8.setNextPlayerToReport(a1, a2) -- Line: 94; upvalues: u8 (val)
        u8._setNextPlayerToReportCallback(a2)
    end

    u8.TabHeader.Name = "ReportAbuseTab"
    local v1 = uiblox["icons/actions/feedback"]

    if FFlagStandardizeSafetyIcon then
        v1 = {name = IconName.Flag, variant = IconVariant.Regular}
    end

    u8.TabHeader.TabLabel.Icon.Text = v1.name
    u8.TabHeader.TabLabel.Icon.FontFace = BuilderIcons.Font[v1.variant]
    u8.TabHeader.TabLabel.Title.Text = "Report"
    u8.Page.Name = "ReportAbuseMenuNewContainerPage"
    u8.ShouldShowBottomBar = not isSideSheetEnabled
    u8.ShouldShowHubBar = true
    u8.ShouldDisableDefaultScroll = u103
    local createElement = Roact.createElement
    local v2 = {
        hideReportTab = function() -- Line: 120; upvalues: u8 (val)
            u8:HideMenu()
        end,
        showReportTab = function() -- Line: 123; upvalues: u8 (val)
            u8:ShowMenu()
        end,
        registerOnReportTabHidden = function(a1) -- Line: 126; upvalues: u8 (val)
            u8._onHiddenCallback = a1
        end,
        registerOnReportTabDisplayed = function(a1) -- Line: 129; upvalues: u8 (val)
            u8._onDisplayedCallback = a1
        end,
        registerOnReportTabDisplaying = function(a1) -- Line: 132; upvalues: u8 (val)
            u8._onDisplayingCallback = a1
        end,
        registerOnMenuWidthChange = function(a1) -- Line: 135; upvalues: u8 (val)
            u8._onMenuWidthChange = a1
        end,
        registerSetNextPlayerToReport = function(a1) -- Line: 138; upvalues: u8 (val)
            u8._setNextPlayerToReportCallback = a1
        end,
        registerOnSettingsHidden = function(a1) -- Line: 141; upvalues: u8 (val)
            u8._onSettingsHiddenCallback = a1
        end,
        showReportSentPage = function(a1) -- Line: 144; upvalues: u8 (val)
            u8:showReportSentPage(a1)
        end,
        onReportComplete = function(a1)
            -- Line: 147
            -- upvalues: FFlagInExperienceReportClosingBugfix (upval), u60 (upval), Service (upval), u8 (val)
            if FFlagInExperienceReportClosingBugfix and u60 then
                Service:setShortcutBar(nil)
            end

            u8:showAlert(
                a1,
                "Ok",
                function() -- Line: 151; upvalues: u8 (upval)
                    u8:HideMenu()
                end
            )
        end,
    }
    v2.onDropdownMenuOpenChange = if not FFlagHideShortcutsOnReportDropdown then
        nil
    else
        if not u60 then
            nil
        else
            function(a1) -- Line: 157; upvalues: Service (upval)
                Service:setHideShortcutBar("InExperienceReportDropdown", a1)
            end
    v2.getSettingsHubRef = if FFlagReportFocusNavIEMButtons then
        function() -- Line: 162; upvalues: u8 (val)
            return u8.HubRef
        end
    else
        if not FFlagReportFocusNavCloseButton then
            nil
        else
            function() -- Line: 162; upvalues: u8 (val)
                return u8.HubRef
            end

    Roact.mount(createElement(if not u103 then LegacyAbuseReportMenu else AbuseReportMenuV2, v2), u8.Page, "AbuseReportMenu")

    u8.Page.Size = UDim2.new(1, 0, 0, 0)
    u8.Page.AutomaticSize = Enum.AutomaticSize.Y

    ;(u8.Page:GetPropertyChangedSignal("AbsolutePosition")):Connect(function() -- Line: 176; upvalues: u8 (val)
        u8._onMenuWidthChange(u8.Page.AbsoluteSize.X)
    end)

    return u8
end)()

u118.Displayed.Event:connect(function() -- Line: 186; upvalues: u118 (ref)
    u118:onDisplayed()
end)

u118.Displaying.Event:connect(function() -- Line: 190; upvalues: u118 (ref)
    u118:onDisplaying()
end)

u118.Hidden.Event:connect(function() -- Line: 194; upvalues: u118 (ref)
    u118:onHidden()
end)

function u118.ReportPlayer(a1, a2, a3) -- Line: 198; upvalues: ReportAbuseAnalytics (val), u118 (ref)
    if a2 then
        ReportAbuseAnalytics:startAbuseReportSession(a3)
        u118:setNextPlayerToReport(a2)

        if not u118.HubRef:GetVisibility() then
            local v1 = u118
            u118.HubRef:SetVisibility(true, false, v1)

            return
        end

        u118.HubRef:SwitchToPage(
            u118,
            false,
            nil,
            nil,
            nil,
            {entrypoint = ReportAbuseAnalytics:getAbuseReportSessionEntryPoint()}
        )
    end
end

return u118