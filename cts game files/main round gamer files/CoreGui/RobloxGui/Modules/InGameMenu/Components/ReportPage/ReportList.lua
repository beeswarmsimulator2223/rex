-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ReportPage.ReportList
-- Decompile time: 9.05 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local Cryo = InGameMenuDependencies.Cryo
local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Resources.Constants)
local PlayerLabel = require(Parent.Components.PlayerLabel)
local Divider = require(Parent.Components.Divider)
local BarOnTopScrollingFrame = require(Parent.Components.BarOnTopScrollingFrame)
local GameLabel = require(script.Parent.GameLabel)
local ReportButton = require(script.Parent.ReportButton)
local FocusHandler = require(script.Parent.Parent.Connection.FocusHandler)
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local withLocalization = require(Parent.Localization.withLocalization)
local isShowEUDSAIllegalContentReportingLink = require(CorePackages.Workspace.Packages.DsaIllegalContentReporting).isShowEUDSAIllegalContentReportingLink
local TrustAndSafety = require(RobloxGui.Modules.TrustAndSafety)
local v1 = Roact.PureComponent:extend("ReportList")
local GetFFlagIGMGamepadSelectionHistory = require(Parent.Flags.GetFFlagIGMGamepadSelectionHistory)
local strictInterface = t.strictInterface
local v2 = {placeName = t.string}
v2.players = t.array(
    t.union(
        t.instanceIsA("Player"),
        t.strictInterface({UserId = t.integer, Name = t.string})
    )
)
v2.canCaptureFocus = t.optional(t.boolean)
v2.currentPage = GetFFlagIGMGamepadSelectionHistory() and t.optional(t.string) or nil
v2.currentZone = GetFFlagIGMGamepadSelectionHistory() and t.optional(t.number) or nil
v1.validateProps = strictInterface(v2)

local function sortPlayers(a1, a2) -- Line: 57
    return (a1.Name:lower()) < a2.Name:lower()
end

function v1.init(a1) -- Line: 61; upvalues: Roact (val)
    a1.reportGameRef = Roact.createRef()
end

function v1:renderListEntries()
    -- Line: 65
    -- upvalues: Cryo (val), sortPlayers (val), Roact (val), GetFFlagIGMGamepadSelectionHistory (val)
    -- upvalues: FocusHandler (val), Constants (val), GuiService (val), GameLabel (val), TrustAndSafety (val)
    -- upvalues: ReportButton (val), Divider (val), PlayerLabel (val)
    local v1
    local v2 = Cryo.List.sort(self.props.players, sortPlayers)
    local v3 = #v2
    local v4 = 3
    local v5 = {}
    local createElement = Roact.createElement
    local v6 = {
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
    }
    v5.ListLayout = createElement("UIListLayout", v6)

    if GetFFlagIGMGamepadSelectionHistory() then
        local createElement_2 = Roact.createElement
        v6 = {isFocused = self.props.canCaptureFocus}
        local v7 = true

        if self.props.currentPage ~= Constants.MainPagePageKey then
            v7 = self.props.currentZone == 0
        end

        v6.shouldForgetPreviousSelection = v7

        function v6.didFocus(a1) -- Line: 83; upvalues: GuiService (upval), self (val)
            GuiService.SelectedCoreObject = a1 or self.reportGameRef:getValue()
        end

        v5.FocusHandler = createElement_2(FocusHandler, v6)
    end

    local createElement_3 = Roact.createElement
    v6 = {gameId = game.GameId, gameName = self.props.placeName, LayoutOrder = 1}
    v6[Roact.Ref] = self.reportGameRef

    function v6.onActivated() -- Line: 94; upvalues: TrustAndSafety (upval), Constants (upval)
        TrustAndSafety.openReportDialogForPlace(Constants.AnalyticsInGameMenuName)
    end

    v5.GameReport = createElement_3(
        GameLabel,
        v6,
        {
            ReportButton = Roact.createElement(
                ReportButton,
                {LayoutOrder = 1}
            ),
        }
    )

    if #v2 > 0 then
        local v8 = "divider_" .. v4
        v5[v8] = (Roact.createElement(
            Divider,
            {LayoutOrder = 2, Size = UDim2.new(1, -80, 0, 1)}
        ))
    end

    for k, v in pairs(v2) do
        v1 = "player_" .. k
        v5[v1] = (Roact.createElement(
            PlayerLabel,
            {
                isOnline = true,
                isSelected = false,
                username = v.Name,
                userId = v.UserId,
                LayoutOrder = v4,
                onActivated = function() -- Line: 118; upvalues: TrustAndSafety (upval), v (val), Constants (upval)
                    TrustAndSafety.openReportDialogForPlayer(v, Constants.AnalyticsInGameMenuName)
                end,
            },
            {
                ReportButton = Roact.createElement(
                    ReportButton,
                    {LayoutOrder = 1, userId = v.UserId, userName = v.Name}
                ),
            }
        ))
        v4 = v4 + 1

        if k < v3 then
            v1 = "divider_" .. v4
            v5[v1] = (Roact.createElement(
                Divider,
                {LayoutOrder = v4, Size = UDim2.new(1, -80, 0, 1)}
            ))
            v4 = v4 + 1
        end
    end

    return v5
end

function v1.didUpdate(a1, a2, a3) -- Line: 144; upvalues: GetFFlagIGMGamepadSelectionHistory (val), GuiService (val)
    if not GetFFlagIGMGamepadSelectionHistory()
        and a1.props.canCaptureFocus
        and not a2.canCaptureFocus then
        GuiService.SelectedCoreObject = a1.reportGameRef:getValue()
    end
end

function v1.render(a1)
    -- Line: 153
    -- upvalues: isShowEUDSAIllegalContentReportingLink (val), withLocalization (val), Roact (val)
    -- upvalues: BarOnTopScrollingFrame (val), ThemedTextLabel (val)
    local u5 = #a1.props.players * 71 + 70

    if isShowEUDSAIllegalContentReportingLink() then
        return withLocalization({DSAFooterText = "CoreScripts.InGameMenu.Report.DSAFooter"})(function(a1_2)
            -- Line: 159
            -- upvalues: Roact (upval), BarOnTopScrollingFrame (upval), u5 (val), a1 (val), ThemedTextLabel (upval)
            return Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 0, 0, 0),
                    Size = UDim2.new(1, 0, 1, -50),
                },
                {
                    ScrollingFrame = Roact.createElement(
                        BarOnTopScrollingFrame,
                        {
                            Position = UDim2.new(0, 0, 0, 0),
                            Size = UDim2.new(1, 0, 1, -50),
                            CanvasSize = UDim2.new(1, 0, 0, u5),
                        },
                        a1:renderListEntries()
                    ),
                    EUWarning = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            Size = UDim2.new(1, 0, 0, 50),
                            Position = UDim2.new(0, 0, 1, -50),
                        },
                        {
                            Padding = Roact.createElement(
                                "UIPadding",
                                {
                                    PaddingLeft = UDim.new(0, 30),
                                    PaddingRight = UDim.new(0, 30),
                                    PaddingTop = UDim.new(0, 20),
                                }
                            ),
                            TextLabel = Roact.createElement(
                                ThemedTextLabel,
                                {
                                    fontKey = "Footer",
                                    themeKey = "TextEmphasis",
                                    TextWrapped = true,
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    Position = UDim2.new(0.5, 0, 0.5, 0),
                                    Size = UDim2.new(1, 0, 1, 0),
                                    Text = a1_2.DSAFooterText,
                                    TextXAlignment = Enum.TextXAlignment.Center,
                                }
                            ),
                        }
                    ),
                }
            )
        end)
    end

    return Roact.createElement(
        BarOnTopScrollingFrame,
        {
            Position = UDim2.new(0, 0, 0, 0),
            Size = UDim2.new(1, 0, 1, 0),
            CanvasSize = UDim2.new(1, 0, 0, u5),
        },
        a1:renderListEntries()
    )
end

return RoactRodux.UNSTABLE_connect2(function(a1, a2)
    -- Line: 204
    -- upvalues: Constants (val), GetFFlagIGMGamepadSelectionHistory (val)
    local name = a1.gameInfo.name
    local v1 = false

    if a1.menuPage == "Report" then
        v1 = false

        if a1.displayOptions.inputType == Constants.InputType.Gamepad then
            local dialogOpen = a1.report.dialogOpen
                or a1.report.reportSentOpen or a1.respawn.dialogOpen
            v1 = not dialogOpen and a1.currentZone == 1
        end
    end

    return {
        placeName = name,
        canCaptureFocus = v1,
        currentPage = if GetFFlagIGMGamepadSelectionHistory() then a1.menuPage else nil,
        currentZone = if GetFFlagIGMGamepadSelectionHistory() then a1.currentZone else nil,
    }
end)(v1)