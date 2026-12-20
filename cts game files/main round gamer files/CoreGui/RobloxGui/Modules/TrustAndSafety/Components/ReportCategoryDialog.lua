-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Components.ReportCategoryDialog
-- Decompile time: 18.53 ms

game:GetService("ContextActionService")

local CorePackages = game:GetService("CorePackages")
game:GetService("GuiService")

local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UIBlox = require(CorePackages.Packages.UIBlox)
local t = require(CorePackages.Packages.t)
local Cryo = require(CorePackages.Packages.Cryo)
local Signals = require(CorePackages.Packages.Signals)
local Display = require(CorePackages.Workspace.Packages.Display)
local Parent = script.Parent.Parent
local Dependencies = require(Parent.Dependencies)

require(Dependencies.FocusHandler)

local playerInterface = require(Dependencies.playerInterface)
local ThemedTextLabel = require(Dependencies.ThemedTextLabel)
local withLocalization = require(Dependencies.withLocalization)
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local withVoiceState = require(RobloxGui.Modules.VoiceChat.VoiceStateContext).withVoiceState
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local GameIcon = require(Dependencies.GameIcon)

require(Parent.Components.BlockPlayerItem)

local EndReportFlow = require(Parent.Actions.EndReportFlow)
require(Parent.Actions.OpenBlockPlayerDialog)

local SelectReportCategory = require(Parent.Actions.SelectReportCategory)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local SessionUtility = require(Parent.Utility.SessionUtility)
local Constants = require(Parent.Resources.Constants)
local ModalDialog = require(Parent.Components.ModalDialog)
local Assets = require(Parent.Resources.Assets)

require(Parent.Components.GameCell)

local BarOnTopScrollingFrame = require(Dependencies.BarOnTopScrollingFrame)
local Cell = UIBlox.App.Table.Cell
local Provider = UIBlox.Core.Style.Provider
local withStyle = UIBlox.Core.Style.withStyle
local Colors = UIBlox.App.Style.Colors
local FFlagTopBarSignalizeScreenSize = require(CorePackages.Workspace.Packages.CoreGuiCommon).Flags.FFlagTopBarSignalizeScreenSize
local u151 = {}
u151.BackgroundDefault = {Transparency = 1, Color = Colors.Flint}
u151.BackgroundOnHover = {Transparency = 0.666, Color = Colors.Graphite}
u151.BackgroundOnPress = {Transparency = 0, Color = Colors.Graphite}

local function Divider(a1) -- Line: 68; upvalues: Roact (val), Cryo (val), Colors (val)
    return Roact.createElement(
        "Frame",
        Cryo.Dictionary.join(
            {Size = UDim2.new(1, 0, 0, 1)},
            a1,
            {
                BorderSizePixel = 0,
                BackgroundTransparency = 0.5,
                BackgroundColor3 = Colors.Graphite,
                theme = Cryo.None,
            }
        )
    )
end

local function CategoryCellContent(a1) -- Line: 86; upvalues: Roact (val), ImageSetLabel (val), ThemedTextLabel (val)
    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 72),
        AutomaticSize = Enum.AutomaticSize.XY,
    }
    local v2 = {
        ListLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v3 = {BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.new(0, 68, 1, 0)}
    local v4 = {
        Layout = Roact.createElement(
            "UIListLayout",
            {
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
        CustomIcon = a1.iconComponent or nil,
    }
    local icon = a1.icon
        and Roact.createElement(
            ImageSetLabel,
            {
                BackgroundTransparency = 1,
                Image = a1.icon.Image,
                Size = a1.icon.Size,
            }
        )
    v4.Icon = icon
    v2.IconFrame = createElement_3("Frame", v3, v4)
    v2.TextFrame = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 2, Size = UDim2.new(1, -68, 1, 0)},
        {
            ListLayout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 2),
                }
            ),
            Text = Roact.createElement(
                ThemedTextLabel,
                {
                    themeKey = "TextEmphasis",
                    fontKey = "Header2",
                    AnchorPoint = Vector2.new(0, 0.5),
                    Size = UDim2.new(1, 0, 0, 20),
                    Text = a1.text,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            ),
            SubText = Roact.createElement(
                ThemedTextLabel,
                {
                    fontKey = "CaptionBody",
                    themeKey = "TextMuted",
                    AnchorPoint = Vector2.new(0, 0.5),
                    Size = UDim2.new(1, 0, 0, 14),
                    Text = a1.subtext,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            ),
        }
    )

    return createElement("Frame", v1, v2)
end

local function CategoryCell(a1) -- Line: 145; upvalues: Roact (val), Cell (val), CategoryCellContent (val)
    return Roact.createElement(
        Cell,
        {
            userInteractionEnabled = true,
            onActivated = a1.onActivated,
            layoutOrder = a1.layoutOrder,
            size = UDim2.new(1, 0, 0, 72),
            head = CategoryCellContent(a1),
            tail = Roact.createElement("Frame"),
        }
    )
end

local v1 = Roact.PureComponent:extend("ReportCategoryDialog")
v1.validateProps = t.strictInterface({
    isReportCategoryMenuOpen = t.boolean,
    screenSize = if not FFlagTopBarSignalizeScreenSize then t.Vector2 else nil,
    inputType = t.optional(t.string),
    reportType = t.optional(t.valueOf(Constants.ReportType)),
    targetPlayer = t.optional(playerInterface),
    closeDialog = t.callback,
    selectReportCategory = t.optional(t.callback),
    playerFocusedFlow = t.boolean,
})

function v1.init(a1)
    -- Line: 169
    -- upvalues: Roact (val), FFlagTopBarSignalizeScreenSize (val), Display (val), Signals (val)
    a1.buttonRef = Roact.createRef()

    function a1.onCancel() -- Line: 172; upvalues: a1 (val)
        a1.props.closeDialog()
    end

    if FFlagTopBarSignalizeScreenSize then
        local getViewportSize = (Display.GetDisplayStore(false)).getViewportSize
        a1.disposeScreenSize = Signals.createEffect(function(a1_2)
            -- Line: 179
            -- upvalues: a1 (val), getViewportSize (val)
            a1:setState({screenSize = getViewportSize(a1_2)})
        end)
    end
end

function v1.willUnmount(a1) -- Line: 187; upvalues: FFlagTopBarSignalizeScreenSize (val)
    if FFlagTopBarSignalizeScreenSize then
        a1.disposeScreenSize()
    end
end

function v1:renderContents(a2, a3)
    -- Line: 193
    -- upvalues: Roact (val), default (val), Cryo (val), CategoryCell (val), Assets (val), Constants (val)
    -- upvalues: Divider (val), GameIcon (val), withStyle (val), u151 (val), Provider (val)
    -- upvalues: BarOnTopScrollingFrame (val)
    local props = self.props
    local u4 = {}
    u4.ListLayout = Roact.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )
    local v1 = a2

    if a2 then
        local v2 = default:getRecentUsersInteractionData()

        if not v2 or Cryo.isEmpty(v2) then
            v1 = false
        elseif self.props.playerFocusedFlow then
            v1 = self.props.targetPlayer
                and v2[tostring(self.props.targetPlayer.UserId)] ~= nil
        end
    end

    if v1 then
        table.insert(
            u4,
            (Roact.createElement(
                CategoryCell,
                {
                    text = a3.voiceHeader,
                    subtext = a3.voiceDescription,
                    icon = Assets.Images.VoiceChatIcon,
                    layoutOrder = #u4 + 1,
                    onActivated = function() -- Line: 227; upvalues: self (val), Constants (upval)
                        self.props.selectReportCategory(Constants.Category.Voice)
                    end,
                }
            ))
        )

        table.insert(
            u4,
            (Roact.createElement(
                Divider,
                {LayoutOrder = #u4 + 1}
            ))
        )
    end

    table.insert(
        u4,
        (Roact.createElement(
            CategoryCell,
            {
                text = a3.textHeader,
                subtext = a3.textDescription,
                icon = Assets.Images.TextChatIcon,
                layoutOrder = #u4 + 1,
                onActivated = function() -- Line: 247; upvalues: self (val), Constants (upval)
                    self.props.selectReportCategory(Constants.Category.Text)
                end,
            }
        ))
    )

    table.insert(
        u4,
        (Roact.createElement(
            Divider,
            {LayoutOrder = #u4 + 1}
        ))
    )

    if not self.props.playerFocusedFlow then
        table.insert(
            u4,
            (Roact.createElement(
                CategoryCell,
                {
                    iconComponent = Roact.createElement(
                        GameIcon,
                        {
                            iconSize = 33,
                            gameId = game.GameId,
                            cornerRadius = UDim.new(0, 8),
                        }
                    ),
                    text = a3.experienceHeader,
                    subtext = a3.experienceDescription,
                    layoutOrder = #u4 + 1,
                    onActivated = function() -- Line: 271; upvalues: self (val), Constants (upval)
                        self.props.selectReportCategory(Constants.Category.Experience)
                    end,
                }
            ))
        )

        table.insert(
            u4,
            (Roact.createElement(
                Divider,
                {LayoutOrder = #u4 + 1}
            ))
        )
    end

    table.insert(
        u4,
        (Roact.createElement(
            CategoryCell,
            {
                text = a3.otherHeader,
                subtext = a3.otherDescription,
                icon = Assets.Images.OtherIcon,
                layoutOrder = #u4 + 1,
                onActivated = function() -- Line: 292; upvalues: self (val), Constants (upval)
                    self.props.selectReportCategory(Constants.Category.Other)
                end,
            }
        ))
    )

    table.insert(
        u4,
        (Roact.createElement(
            Divider,
            {LayoutOrder = #u4 + 1}
        ))
    )

    return withStyle(function(a1)
        -- Line: 305
        -- upvalues: Cryo (upval), u151 (upval), Roact (upval), Provider (upval), BarOnTopScrollingFrame (upval)
        -- upvalues: self (val), u4 (val)
        return Roact.createElement(
            Provider,
            {
                style = Cryo.Dictionary.join(
                    a1,
                    {Theme = Cryo.Dictionary.join(a1.Theme, u151)}
                ),
            },
            {
                Roact.createElement(
                    BarOnTopScrollingFrame,
                    {
                        Size = UDim2.fromScale(1, 1),
                        CanvasSize = UDim2.new(1, 0, 0, 72),
                        scrollingFrameRef = self.scrollingFrameRef,
                    },
                    u4
                ),
            }
        )
    end)
end

function v1.render(a1)
    -- Line: 322
    -- upvalues: withVoiceState (val), withLocalization (val), Roact (val), ModalDialog (val)
    -- upvalues: FFlagTopBarSignalizeScreenSize (val)
    return withVoiceState(function(a1_2)
        -- Line: 323
        -- upvalues: withLocalization (upval), Roact (upval), ModalDialog (upval), a1 (val)
        -- upvalues: FFlagTopBarSignalizeScreenSize (upval)
        return withLocalization({
            titleText = "CoreScripts.InGameMenu.Report.MenuTitle",
            dismissText = "CoreScripts.InGameMenu.Report.Done",
            voiceHeader = "CoreScripts.InGameMenu.Report.Category.Header.Voice",
            voiceDescription = "CoreScripts.InGameMenu.Report.Category.Description.Voice",
            textHeader = "CoreScripts.InGameMenu.Report.Category.Header.Text",
            textDescription = "CoreScripts.InGameMenu.Report.Category.Description.Text",
            experienceHeader = "CoreScripts.InGameMenu.Report.Category.Header.Experience",
            experienceDescription = "CoreScripts.InGameMenu.Report.Category.Description.Experience",
            otherHeader = "CoreScripts.InGameMenu.Report.Category.Header.Other",
            otherDescription = "CoreScripts.InGameMenu.Report.Category.Description.Other",
        })(function(a1_3)
            -- Line: 335
            -- upvalues: Roact (upval), ModalDialog (upval), a1 (upval), FFlagTopBarSignalizeScreenSize (upval)
            -- upvalues: a1_2 (val)
            local createFragment = Roact.createFragment
            local v1 = {}
            local createElement = Roact.createElement
            local v2 = {showCloseButton = true, visible = a1.props.isReportCategoryMenuOpen}
            local screenSize = if not FFlagTopBarSignalizeScreenSize then
                a1.props.screenSize
            else
                a1.state.screenSize
            v2.screenSize = screenSize
            v2.titleText = a1_3.titleText
            v2.contents = a1:renderContents(a1_2.voiceEnabled, a1_3)
            v2.onDismiss = a1.onCancel
            v1.ModalDialog = createElement(ModalDialog, v2)

            return createFragment(v1)
        end)
    end)
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 350; upvalues: Constants (val), FFlagTopBarSignalizeScreenSize (val)
        return {
            isReportCategoryMenuOpen = a1.report.currentPage == Constants.Page.Category,
            reportType = a1.report.reportType,
            targetPlayer = a1.report.targetPlayer,
            screenSize = if not FFlagTopBarSignalizeScreenSize then a1.displayOptions.screenSize else nil,
            playerFocusedFlow = a1.report.beginningReportType == Constants.ReportType.Player,
        }
    end,
    function(a1)
        -- Line: 359
        -- upvalues: SelectReportCategory (val), EndReportFlow (val), SendAnalytics (val), Constants (val)
        -- upvalues: SessionUtility (val)
        return {
            selectReportCategory = function(a1_2) -- Line: 361; upvalues: a1 (val), SelectReportCategory (upval)
                a1(SelectReportCategory(a1_2))
            end,
            closeDialog = function()
                -- Line: 364
                -- upvalues: a1 (val), EndReportFlow (upval), SendAnalytics (upval), Constants (upval)
                -- upvalues: SessionUtility (upval)
                a1(EndReportFlow())

                SendAnalytics(
                    Constants.Analytics.ReportType,
                    Constants.Analytics.ReportFlowAbandoned,
                    {source = Constants.Analytics.ReportType}
                )

                SessionUtility.endAbuseReportSession()
            end,
        }
    end
)(v1)