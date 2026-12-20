-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ReportSentPage
-- Decompile time: 6.69 ms

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CorePackages = game:GetService("CorePackages")
local Modules = CoreGui:WaitForChild("RobloxGui"):WaitForChild("Modules")
local BlockingUtility = require(CorePackages.Workspace.Packages.BlockingUtility)
local SettingsPageFactory = require(Modules.Settings.SettingsPageFactory)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local onBlockButtonActivated = require(script:FindFirstAncestor("Settings").onBlockButtonActivated)
local BlockingAnalytics = require(script:FindFirstAncestor("Settings").Analytics.BlockingAnalytics)
local Utility = require(Modules.Settings.Utility)
local Theme = require(Modules.Settings.Theme)
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players.ChildAdded:wait()

    LocalPlayer = Players.LocalPlayer
end

local u86 = BlockingAnalytics.new(
    LocalPlayer.UserId,
    {EventStream = RbxAnalyticsService}
)
local u90 = Theme.textSize(36)
local u93 = Theme.textSize(24)
local u96 = Theme.textSize(16)
local u103 = (function()
    -- Line: 36
    -- upvalues: SettingsPageFactory (val), Create (val), Theme (val), Utility (val), RobloxTranslator (val), u90 (val)
    -- upvalues: u93 (val), u96 (val)
    local u3 = SettingsPageFactory:CreateNewPage()
    u3.TabHeader = nil
    u3.PageListLayout.Parent = nil
    u3.ShouldShowBottomBar = false
    u3.ShouldShowHubBar = false
    u3.IsPageClipped = false
    u3.Page.Name = "ReportSentPage"
    u3.Page.Size = UDim2.fromScale(1, 0)
    u3.Page.AutomaticSize = Enum.AutomaticSize.Y
    u3.Root = Create("Frame")({
        BackgroundTransparency = 1,
        Name = "ReportSentContents",
        Size = UDim2.fromScale(1, 1),
        Parent = u3.Page,
    })
    u3.RootLayout = Create("UIListLayout")({
        Name = "RootLayout",
        FillDirection = Enum.FillDirection.Vertical,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = u3.Root,
    })

    local function createTextLabel(a1, a2, a3, a4) -- Line: 64; upvalues: Create (upval), Theme (upval), u3 (val)
        return Create("TextLabel")({
            BackgroundTransparency = 1,
            TextWrap = true,
            Name = a1,
            LayoutOrder = a4,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = a2,
            TextSize = a3,
            Font = Theme.font(Enum.Font.SourceSansBold, "Bold"),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Center,
            Parent = u3.Root,
        })
    end

    local function createButton(a1, a2, a3, a4) -- Line: 81; upvalues: Utility (upval), u3 (val)
        local v1, v2 = Utility:MakeStyledButton(a1, a2, UDim2.new(1, 0, 0, 50), a4)
        v1.LayoutOrder = a3
        v1.Parent = u3.Root

        return v1, v2
    end

    local function createSpacer(a1, a2) -- Line: 89; upvalues: Create (upval), u3 (val)
        return Create("Frame")({
            LayoutOrder = a2,
            Name = "Spacer" .. tostring(a2),
            Size = UDim2.fromOffset(0, a1),
            Parent = u3.Root,
        })
    end

    u3.TitleLabel = createTextLabel("TitleLabel", RobloxTranslator:FormatByKey("Feature.SettingsHub.Heading.Report.ThanksForReport"), u90, 0)
    u3.BodyLabel = createTextLabel("BodyLabel", RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.Report.ReceivedReportBody"), u93, 1)
    u3.TopSpacer = createSpacer(10, 2)
    u3.ActionHeader = createTextLabel("ActionHeader", RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.Report.OtherActionsHeader"), u96, 3)
    u3.ActionHeader.TextXAlignment = Enum.TextXAlignment.Left
    local v1 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Action.Block")
    local v2, v3 = Utility:MakeStyledButton(
        "BlockButton",
        v1,
        UDim2.new(1, 0, 0, 50),
        function() -- Line: 111; upvalues: u3 (val)
            u3:HandleBlock()
        end
    )
    v2.LayoutOrder = 4
    v2.Parent = u3.Root
    u3.BlockButton = v2
    u3.BlockLabel = v3
    u3.MiddleSpacer = createSpacer(20, 6)
    local v4 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Action.Report.Done")
    v2 = Utility:MakeStyledButton(
        "DoneButton",
        v4,
        UDim2.new(1, 0, 0, 50),
        function() -- Line: 118; upvalues: u3 (val)
            u3:HandleDone()
        end
    )
    v2.LayoutOrder = 7
    v2.Parent = u3.Root
    u3.DoneButton = v2

    return u3
end)()

function u103:UpdateActions() -- Line: 127; upvalues: BlockingUtility (val), RobloxTranslator (val)
    if not self.ReportedPlayer then
        self.TopSpacer.Visible = false
        self.ActionHeader.Visible = false
        self.BlockButton.Visible = false

        return
    end

    self.TopSpacer.Visible = true
    self.ActionHeader.Visible = true
    local v1 = BlockingUtility:IsPlayerBlockedByUserId(self.ReportedPlayer.UserId)
    self.BlockButton.Visible = not v1
    local v2 = RobloxTranslator:FormatByKey(
        "Feature.SettingsHub.Label.Report.BlockDisplayName",
        {
            DISPLAY_NAME = self.ReportedPlayer.DisplayName,
            RBX_NAME = self.ReportedPlayer.Name,
        }
    )
    self.BlockLabel.Text = v2
end

function u103.ShowReportedPlayer(a1, a2) -- Line: 149; upvalues: u103 (val)
    a1.ReportedPlayer = a2
    a1:UpdateActions()
    a1.HubRef:SwitchToPage(u103, true)
end

function u103:HandleBlock() -- Line: 156; upvalues: onBlockButtonActivated (val), u86 (val)
    if self.ReportedPlayer then
        onBlockButtonActivated(self.ReportedPlayer, u86)
    end

    self:HandleDone()
end

function u103:HandleDone() -- Line: 163
    self.HubRef:SetVisibility(false, true)
end

return u103