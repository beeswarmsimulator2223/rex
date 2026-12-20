-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.LeaveGameToHome
-- Decompile time: 10.52 ms

local CoreGui = game:GetService("CoreGui")
local ContextActionService = game:GetService("ContextActionService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CorePackages = game:GetService("CorePackages")
local PerfUtils = require(RobloxGui.Modules.Common.PerfUtils)
local Utility = require(RobloxGui.Modules.Settings.Utility)
local LinkingProtocol_2 = require(CorePackages.Workspace.Packages.LinkingProtocol)
local DeepLinkSource = LinkingProtocol_2.Enums.DeepLinkSource
local LinkingProtocol = LinkingProtocol_2.LinkingProtocol
local Theme = require(RobloxGui.Modules.Settings.Theme)
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create

;(RobloxGui:WaitForChild("Modules")):WaitForChild("TenFootInterface")

local FFlagResponsiveUnitsDeprecateTenFoot = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagResponsiveUnitsDeprecateTenFoot
local u85 = require(RobloxGui.Modules.TenFootInterface):IsEnabled()

if u85 then
    u85 = not FFlagResponsiveUnitsDeprecateTenFoot
end

local EngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local GetFFlagEnableInGameMenuDurationLogger = require(RobloxGui.Modules.Common.Flags.GetFFlagEnableInGameMenuDurationLogger)
local FFlag = settings():GetFFlag("CollectAnalyticsForSystemMenu")
local GetDefaultQualityLevel = require(CorePackages.Workspace.Packages.AppCommonLib).GetDefaultQualityLevel
local u127 = nil

if FFlag then
    u127 = require(((RobloxGui.Modules:WaitForChild("InGameMenu")):WaitForChild("Resources")):WaitForChild("Constants"))
end

local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local u163 = (function()
    -- Line: 54
    -- upvalues: RobloxGui (val), EngineFeature (val), RbxAnalyticsService (val)
    -- upvalues: GetFFlagEnableInGameMenuDurationLogger (val), PerfUtils (val), GuiService (val), FFlag (val)
    -- upvalues: u127 (ref), LinkingProtocol (val), DeepLinkSource (val), RunService (val), GetDefaultQualityLevel (val)
    -- upvalues: RobloxTranslator (val), Create (val), Theme (val), u85 (val), Utility (val)
    local u8 = require(RobloxGui.Modules.Settings.SettingsPageFactory):CreateNewPage()
    u8.playsessionid = ""

    if EngineFeature then
        u8.playsessionid = RbxAnalyticsService:GetPlaySessionId()
    end

    function u8.LeaveFunc()
        -- Line: 63
        -- upvalues: GetFFlagEnableInGameMenuDurationLogger (upval), PerfUtils (upval), GuiService (upval)
        -- upvalues: FFlag (upval), RbxAnalyticsService (upval), u127 (upval), u8 (val), LinkingProtocol (upval)
        -- upvalues: DeepLinkSource (upval), RunService (upval), GetDefaultQualityLevel (upval)
        if GetFFlagEnableInGameMenuDurationLogger() then
            PerfUtils.leavingGame()
        end

        GuiService.SelectedCoreObject = nil

        if FFlag then
            RbxAnalyticsService:SetRBXEventStream(
                u127.AnalyticsTargetName,
                u127.AnalyticsInGameMenuName,
                u127.AnalyticsLeaveGameName,
                {
                    confirmed = u127.AnalyticsConfirmedName,
                    universeid = tostring(game.GameId),
                    source = u127.AnalyticsLeaveToHomeSource,
                    playsessionid = u8.playsessionid,
                }
            )
        end

        if not LinkingProtocol.default:isInternalDlicEnabled() then
            LinkingProtocol.default:detectURL("roblox://navigation/home")
        else
            local v1 = LinkingProtocol.default:createInternalDlic("roblox://navigation/home", DeepLinkSource.LuaInternal)
            LinkingProtocol.default:detectDeeplinkIntent(v1)
        end

        RunService.RenderStepped:wait()
        RunService.RenderStepped:wait()
        game:Shutdown()

        settings().Rendering.QualityLevel = GetDefaultQualityLevel()
    end

    function u8.DontLeaveFunc(a1)
        -- Line: 103
        -- upvalues: u8 (val), FFlag (upval), RbxAnalyticsService (upval), u127 (upval)
        if u8.HubRef then
            u8.HubRef:PopMenu(a1, true)
        end

        if FFlag then
            RbxAnalyticsService:SetRBXEventStream(
                u127.AnalyticsTargetName,
                u127.AnalyticsInGameMenuName,
                u127.AnalyticsLeaveGameName,
                {
                    confirmed = u127.AnalyticsCancelledName,
                    universeid = tostring(game.GameId),
                    source = u127.AnalyticsLeaveToHomeSource,
                    playsessionid = u8.playsessionid,
                }
            )
        end
    end

    function u8.DontLeaveFromHotkey(a1, a2, a3) -- Line: 122; upvalues: u8 (val)
        if a2 == Enum.UserInputState.Begin then
            local v1 = true

            if a3.UserInputType ~= Enum.UserInputType.Gamepad1 then
                v1 = true

                if a3.UserInputType ~= Enum.UserInputType.Gamepad2 then
                    v1 = true

                    if a3.UserInputType ~= Enum.UserInputType.Gamepad3 then
                        v1 = a3.UserInputType == Enum.UserInputType.Gamepad4
                    end
                end
            end

            u8.DontLeaveFunc(v1)
        end
    end

    function u8.DontLeaveFromButton(a1) -- Line: 130; upvalues: u8 (val)
        u8.DontLeaveFunc(a1)
    end

    u8.TabHeader = nil
    u8.Page.Name = "LeaveGameToHomePage"
    u8.ShouldShowBottomBar = false
    u8.ShouldShowHubBar = false
    local v1 = RobloxTranslator:FormatByKey(if not FFlag then "CoreScripts.InGameMenu.Prompt.ConfirmLeaveGame" else u127.ConfirmLeaveGameLocalizedKey)
    local TextLabel = Create("TextLabel")
    local v2 = {
        Name = "LeaveGameText",
        BackgroundTransparency = 1,
        TextWrapped = true,
        ZIndex = 2,
        Text = v1,
        Font = Theme.font(Enum.Font.SourceSansBold, "Confirmation"),
        FontSize = Theme.fontSize(Enum.FontSize.Size36, "Confirmation"),
        TextColor3 = Color3.new(1, 1, 1),
        Size = UDim2.new(1, 0, 0, 200),
        Parent = u8.Page,
    }
    local v3 = u85 and UDim2.new(0, 0, 0, 100) or UDim2.new(0, 0, 0, 0)
    v2.Position = v3
    local v4 = TextLabel(v2)
    v2 = Create("Frame")({
        Name = "LeaveButtonContainer",
        BackgroundTransparency = 1,
        Parent = v4,
        Size = UDim2.new(1, 0, 0, 400),
        Position = UDim2.new(0, 0, 1, 0),
    })
    local UIGridLayout = Create("UIGridLayout")
    local v5 = {Name = "LeavetButtonsLayout"}
    local v6 = u85 and UDim2.new(0, 300, 0, 80) or UDim2.new(0, 200, 0, 50)
    v5.CellSize = v6
    v5.CellPadding = UDim2.new(0, 20, 0, 20)
    v5.FillDirection = Enum.FillDirection.Horizontal
    v5.HorizontalAlignment = Enum.HorizontalAlignment.Center
    v5.SortOrder = Enum.SortOrder.LayoutOrder
    v5.VerticalAlignment = Enum.VerticalAlignment.Top
    v5.Parent = v2

    UIGridLayout(v5)

    if Utility:IsSmallTouchScreen() then
        v4.FontSize = Enum.FontSize.Size24
        v4.Size = UDim2.new(1, 0, 0, 100)
    elseif u85 then
        v4.FontSize = Enum.FontSize.Size48
    end

    u8.LeaveGameButton = Utility:MakeStyledButton("LeaveGame", "Leave", nil, u8.LeaveFunc)
    u8.LeaveGameButton.NextSelectionRight = nil
    u8.LeaveGameButton.Parent = v2
    v5 = Utility:MakeStyledButton("DontLeaveGame", RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.DontLeaveButton"), nil, u8.DontLeaveFromButton)
    v5.NextSelectionLeft = nil
    v5.Parent = v2
    u8.Page.Size = UDim2.new(1, 0, 0, v5.AbsolutePosition.Y + v5.AbsoluteSize.Y)

    return u8
end)()

u163.Displayed.Event:connect(function()
    -- Line: 215
    -- upvalues: GuiService (val), u163 (ref), ContextActionService (val)
    GuiService.SelectedCoreObject = u163.LeaveGameButton
    ContextActionService:BindCoreAction("LeaveGameCancelAction", u163.DontLeaveFromHotkey, false, Enum.KeyCode.ButtonB)
end)

u163.Hidden.Event:connect(function() -- Line: 220; upvalues: ContextActionService (val)
    ContextActionService:UnbindCoreAction("LeaveGameCancelAction")
end)

return u163