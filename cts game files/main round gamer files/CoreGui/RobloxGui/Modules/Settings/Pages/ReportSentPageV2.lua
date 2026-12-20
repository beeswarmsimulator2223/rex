-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ReportSentPageV2
-- Decompile time: 6.75 ms

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Modules = RobloxGui:WaitForChild("Modules")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local EventIngestService = game:GetService("EventIngestService")
local v1 = require(CorePackages.Workspace.Packages.Analytics).Analytics.new(RbxAnalyticsService)
local EventIngest = require(CorePackages.Workspace.Packages.Analytics).AnalyticsReporters.EventIngest
local Roact = require(CorePackages.Packages.Roact)
local Settings = script:FindFirstAncestor("Settings")
local SettingsPageFactory = require(Modules.Settings.SettingsPageFactory)
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local ReportAbuseAnalytics = require(RobloxGui.Modules.AbuseReportMenu).ReportAbuseAnalytics
local BlockingAnalytics = require(Settings.Analytics.BlockingAnalytics)
local CoreScriptsRootProvider = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).CoreScriptsRootProvider
local FocusNavigationUtils = require(CorePackages.Workspace.Packages.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local ReportConfirmationContainer = require(Settings.Components.ReportConfirmation.ReportConfirmationContainer)
local Chrome = RobloxGui.Modules.Chrome
local u103 = require(CorePackages.Workspace.Packages.Chrome).Enabled()
local Service = if not u103 then nil else require(Chrome.Service)
local FFlagEnableConsoleExpControls = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableConsoleExpControls
local u115 = nil

local function v2() -- Line: 33; upvalues: u115 (ref), Roact (val)
    if u115 ~= nil then
        Roact.unmount(u115)

        u115 = nil
    end
end

local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players.ChildAdded:wait()

    LocalPlayer = Players.LocalPlayer
end

local u142 = ReportAbuseAnalytics.new(EventIngest.new(EventIngestService), v1.Diag, ReportAbuseAnalytics.MenuContexts.LegacySentPage)
local u150 = BlockingAnalytics.new(
    LocalPlayer.UserId,
    {EventStream = RbxAnalyticsService}
)
local u157 = (function() -- Line: 54; upvalues: SettingsPageFactory (val), Create (val)
    local v1 = SettingsPageFactory:CreateNewPage()
    v1.TabHeader = nil
    v1.PageListLayout.Parent = nil
    v1.ShouldShowBottomBar = false
    v1.ShouldShowHubBar = false
    v1.IsPageClipped = false
    v1.Page.Name = "ReportSentPageV2"
    v1.Page.Size = UDim2.fromScale(1, 0)
    v1.Page.AutomaticSize = Enum.AutomaticSize.Y
    v1.Root = Create("Frame")({
        BackgroundTransparency = 1,
        Name = "ReportSentContents",
        Size = UDim2.fromScale(1, 1),
        Parent = v1.Page,
    })

    return v1
end)()

function u157:UpdateMenu()
    -- Line: 78
    -- upvalues: u115 (ref), Roact (val), u142 (val), u150 (val), CoreScriptsRootProvider (val), FocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), ReportConfirmationContainer (val), u103 (val)
    -- upvalues: FFlagEnableConsoleExpControls (val), Service (val)
    local ReportedPlayer = self.ReportedPlayer

    if u115 ~= nil then
        Roact.unmount(u115)

        u115 = nil
    end

    if self.settingsShowChangedSignal then
        self.settingsShowChangedSignal:disconnect()

        self.settingsShowChangedSignal = nil
    end

    self.settingsShowChangedSignal = self.HubRef.SettingsShowSignal:connect(function(a1)
        -- Line: 87
        -- upvalues: self (val)
        if not a1 then
            self:HandleDone()
        end
    end)
    local BindableEvent = Instance.new("BindableEvent")
    self.SizeChangedSignal = (self.Root:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
        -- Line: 95
        -- upvalues: BindableEvent (val), self (val)
        BindableEvent:Fire(self.Root.AbsoluteSize)
    end)
    local v1 = {
        player = {
            UserId = ReportedPlayer.UserId,
            Name = ReportedPlayer.Name,
            DisplayName = ReportedPlayer.DisplayName,
        },
        closeMenu = function() -- Line: 105; upvalues: self (val)
            self:HandleDone()
        end,
        isVoiceReport = self.isVoiceReport,
        ZIndex = self.HubRef.Shield.ZIndex + 1,
        reportAbuseAnalytics = u142,
        blockingAnalytics = u150,
        onSizeChanged = BindableEvent.Event,
    }
    local v2 = Roact.createElement(
        CoreScriptsRootProvider,
        {},
        {
            FocusRoot = Roact.createElement(
                FocusRoot,
                {
                    isIsolated = true,
                    isAutoFocusRoot = true,
                    surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.RouterView,
                },
                {ThankYouScreenRoot = Roact.createElement(ReportConfirmationContainer, v1)}
            ),
        }
    )

    if u103 and FFlagEnableConsoleExpControls then
        Service:setHideShortcutBar("ReportSentPageV2", true)
    end

    u115 = Roact.mount(v2, self.Root, "ReportSentPageV2")
end

function u157.ShowReportedPlayer(a1, a2, a3) -- Line: 135; upvalues: u157 (val)
    a1.ReportedPlayer = a2
    a1.isVoiceReport = a3

    a1:UpdateMenu()
    a1.HubRef:SwitchToPage(u157, true)
end

function u157:HandleDone()
    -- Line: 143
    -- upvalues: u103 (val), FFlagEnableConsoleExpControls (val), Service (val), u115 (ref), Roact (val)
    if u103 and FFlagEnableConsoleExpControls then
        Service:setHideShortcutBar("ReportSentPageV2", false)
    end

    if u115 ~= nil then
        Roact.unmount(u115)

        u115 = nil
    end

    if self.settingsShowChangedSignal then
        self.settingsShowChangedSignal:disconnect()

        self.settingsShowChangedSignal = nil
    end

    if self.SizeChangedSignal then
        self.SizeChangedSignal:disconnect()

        self.SizeChangedSignal = nil
    end

    self.HubRef:SetVisibility(false, true)
end

return u157