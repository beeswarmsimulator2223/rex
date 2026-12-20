-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ReportPage.ReportDialog
-- Decompile time: 17.49 ms

local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local UIBlox = InGameMenuDependencies.UIBlox
local t = InGameMenuDependencies.t
local Cryo = InGameMenuDependencies.Cryo
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Parent = script.Parent.Parent.Parent
local Flags = Parent.Flags
local GetFFlagIGMGamepadSelectionHistory = require(Flags.GetFFlagIGMGamepadSelectionHistory)
local FFlagIGMDialogButtonsUseUIBloxButton = require(Flags.FFlagIGMDialogButtonsUseUIBloxButton)
local FocusHandler = require(script.Parent.Parent.Connection.FocusHandler)
local Assets = require(Parent.Resources.Assets)
local CloseReportDialog = require(Parent.Actions.CloseReportDialog)
local withLocalization = require(Parent.Localization.withLocalization)
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local TextEntryField = require(script.Parent.TextEntryField)
local DropDownSelection = require(Parent.Components.DropDownSelection)
local Constants = require(Parent.Resources.Constants)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local SendReport = require(Parent.Thunks.SendReport)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Image = require(CorePackages.Packages.Foundation).Image
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local v1 = Roact.PureComponent:extend("ReportDialog")
local u111 = {
    "Swearing",
    "Inappropriate Username",
    "Bullying",
    "Scamming",
    "Dating",
    "Cheating/Exploiting",
    "Personal Question",
    "Offsite Links",
}
local u120 = {
    "CoreScripts.InGameMenu.Report.AbuseSwearing",
    "CoreScripts.InGameMenu.Report.AbuseUsername",
    "CoreScripts.InGameMenu.Report.AbuseBullying",
    "CoreScripts.InGameMenu.Report.AbuseScamming",
    "CoreScripts.InGameMenu.Report.AbuseDating",
    "CoreScripts.InGameMenu.Report.AbuseExploiting",
    "CoreScripts.InGameMenu.Report.AbusePersonalQuestion",
    "CoreScripts.InGameMenu.Report.AbuseOffsiteLink",
}
v1.validateProps = t.strictInterface({
    isOpen = t.boolean,
    userId = t.optional(t.integer),
    userName = t.optional(t.string),
    placeName = t.string,
    dispatchCloseReportDialog = t.callback,
    dispatchSendReport = t.callback,
    canCaptureFocus = t.optional(t.boolean),
    isGamepadLastInput = t.optional(t.boolean),
})

function v1.init(a1) -- Line: 88; upvalues: Roact (val)
    a1.state = {abuseDescription = "", typeOfAbuseIndex = 0}
    a1.selectionGroupRef = Roact.createRef()
    a1.reportTextEntryRef = Roact.createRef()
    a1.reportDropDownRef = Roact.createRef()
end

function v1.renderReportTitle(a1, a2, a3, a4) -- Line: 99; upvalues: Roact (val), ThemedTextLabel (val)
    a3.Title = Roact.createElement(
        ThemedTextLabel,
        {
            fontKey = "Header1",
            themeKey = "TextEmphasis",
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 48),
            Text = a4,
        }
    )
    a3.Divider = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            LayoutOrder = 2,
            BackgroundColor3 = a2.Theme.Divider.Color,
            BackgroundTransparency = a2.Theme.Divider.Transparency,
            Size = UDim2.new(0.8, 0, 0, 1),
        }
    )
end

function v1:renderTextEntryField(a2, a3, a4) -- Line: 118; upvalues: Roact (val), TextEntryField (val)
    local createElement = Roact.createElement
    local v1 = {
        enabled = self.props.isOpen,
        text = self.state.abuseDescription,
        textChanged = function(a1) -- Line: 122; upvalues: self (val)
            self:setState({abuseDescription = a1})
        end,
        maxTextLength = 160,
        autoFocusOnEnabled = not self.props.isGamepadLastInput,
        PlaceholderText = a2.textboxPlaceHolder,
        LayoutOrder = 5,
        Size = a4,
    }
    v1[Roact.Ref] = self.reportTextEntryRef
    a3.ReportDescription = createElement(TextEntryField, v1)
end

function v1:renderButtons(a2, a3, a4)
    -- Line: 137
    -- upvalues: u111 (val), Roact (val), Button (val), ButtonType (val), FFlagIGMDialogButtonsUseUIBloxButton (val)
    local v1 = utf8.len(utf8.nfcnormalize(self.state.abuseDescription))
    local v2 = false

    if v1 >= 0 then
        v2 = v1 <= 160
    end

    local v3 = true

    if not (0 < self.state.typeOfAbuseIndex) then
        v3 = self.props.userId == nil
    end

    a4.ButtonContainer = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 6, Size = UDim2.new(1, 0, 0, 60)},
        {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    Padding = UDim.new(0, 12),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Bottom,
                }
            ),
            CancelButton = Roact.createElement(
                Button,
                {
                    layoutOrder = 1,
                    buttonType = ButtonType.Secondary,
                    size = UDim2.fromOffset(144, 36),
                    text = a3.cancel,
                    onActivated = self.props.dispatchCloseReportDialog,
                    DO_NOT_USE_useUIBloxButton = if not FFlagIGMDialogButtonsUseUIBloxButton then nil else true,
                }
            ),
            ConfirmButton = Roact.createElement(
                Button,
                {
                    layoutOrder = 2,
                    buttonType = ButtonType.PrimarySystem,
                    size = UDim2.fromOffset(144, 36),
                    isDisabled = not (v2 and v3),
                    text = a3.report,
                    onActivated = function() -- Line: 142; upvalues: self (val), u111 (upval)
                        local v1 = "Inappropriate Content"

                        if self.props.userId ~= nil then
                            v1 = u111[self.state.typeOfAbuseIndex]
                        end

                        self.props.dispatchSendReport(v1, self.state.abuseDescription, self.props.userId)
                        self.props.dispatchCloseReportDialog()
                    end,
                    DO_NOT_USE_useUIBloxButton = if not FFlagIGMDialogButtonsUseUIBloxButton then nil else true,
                }
            ),
        }
    )
end

function v1:renderReportPlayer(a2, a3, a4)
    -- Line: 183
    -- upvalues: Roact (val), FFlagCoreUiMigrateUIBloxToFoundation (val), Image (val), Assets (val), ImageSetLabel (val)
    -- upvalues: Cryo (val), ThemedTextLabel (val), DropDownSelection (val), u120 (val)
    self:renderReportTitle(a2, a4, a3.reportPlayerTitle)

    local v1 = {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0.5, -140, 0.5, 0),
        Size = UDim2.new(0, 44, 0, 44),
    }
    local userId = self.props.userId
    local createElement = Roact.createElement
    local v2 = {BackgroundTransparency = 1, LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 68)}
    local v3 = {}
    local v4 = if not FFlagCoreUiMigrateUIBloxToFoundation then
        Roact.createElement(
            ImageSetLabel,
            Cryo.Dictionary.join(
                v1,
                {
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    Image = Assets.Images.CircleCutout,
                    ImageColor3 = a2.Theme.BackgroundUIDefault.Color,
                }
            )
        )
    else
        Roact.createElement(
            Image,
            {
                ZIndex = 2,
                AnchorPoint = v1.AnchorPoint,
                Position = v1.Position,
                Size = v1.Size,
                Image = Assets.Images.CircleCutout,
                imageStyle = {Transparency = 0, Color3 = a2.Theme.BackgroundUIDefault.Color},
            }
        )
    v3.PlayerCutout = v4

    if not FFlagCoreUiMigrateUIBloxToFoundation then
        v4 = Roact.createElement(
            ImageSetLabel,
            Cryo.Dictionary.join(
                v1,
                {
                    BackgroundTransparency = 1,
                    Image = userId > 0 and "rbxthumb://type=AvatarHeadShot&id=" .. userId .. "&w=48&h=48" or "",
                }
            )
        )
    else
        local createElement_4 = Roact.createElement
        local v5 = {AnchorPoint = v1.AnchorPoint, Position = v1.Position, Size = v1.Size}
        v5.Image = userId > 0 and "rbxthumb://type=AvatarHeadShot&id=" .. userId .. "&w=48&h=48" or ""
        v4 = createElement_4(Image, v5)
    end

    v3.PlayerIcon = v4
    v3.PlayerBackground = Roact.createElement(
        "Frame",
        Cryo.Dictionary.join(
            v1,
            {
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                ZIndex = 0,
                BackgroundColor3 = a2.Theme.UIDefault.Color,
            }
        )
    )
    v3.PlayerName = Roact.createElement(
        ThemedTextLabel,
        {
            fontKey = "Body",
            themeKey = "TextEmphasis",
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0.5, -76, 0.5, 0),
            Size = UDim2.new(0.5, 76, 0, 44),
            Text = self.props.userName,
            TextXAlignment = Enum.TextXAlignment.Left,
        }
    )
    a4.ReportPlayerTextContainer = createElement("Frame", v2, v3)
    a4.AbuseTypeDropDown = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 68)},
        {
            DropDown = Roact.createElement(
                DropDownSelection,
                {
                    localize = true,
                    enabled = true,
                    selectionParentName = "abuseTypeDropDown",
                    Size = UDim2.new(1, 0, 0, 44),
                    placeHolderText = a3.selectTypeOfAbuse,
                    selections = u120,
                    selectedIndex = self.state.typeOfAbuseIndex,
                    canOpen = self.props.canCaptureFocus,
                    canCaptureFocus = self.props.isGamepadLastInput,
                    selectionChanged = function(a1) -- Line: 269; upvalues: self (val)
                        self:setState({typeOfAbuseIndex = a1})
                    end,
                    ButtonRef = self.reportDropDownRef,
                }
            ),
        }
    )

    self:renderTextEntryField(a3, a4, (UDim2.new(1, 0, 0, 180)))
    self:renderButtons(a2, a3, a4)
end

function v1:renderReportGame(a2, a3, a4)
    -- Line: 282
    -- upvalues: Assets (val), Roact (val), FFlagCoreUiMigrateUIBloxToFoundation (val), Image (val), ImageSetLabel (val)
    -- upvalues: ThemedTextLabel (val)
    self:renderReportTitle(a2, a4, "Report " .. self.props.placeName)

    local PlaceholderGameIcon = Assets.Images.PlaceholderGameIcon

    if 0 < game.GameId then
        PlaceholderGameIcon = "rbxthumb://type=GameIcon&id=" .. game.GameId .. "&w=150&h=150"
    end

    local createElement = Roact.createElement
    local v1 = {BackgroundTransparency = 1, LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 126)}
    local v2 = {}
    local v3 = if not FFlagCoreUiMigrateUIBloxToFoundation then
        Roact.createElement(
            ImageSetLabel,
            {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 17, 0.5, 0),
                Size = UDim2.new(0, 64, 0, 64),
                Image = PlaceholderGameIcon,
            }
        )
    else
        Roact.createElement(
            Image,
            {
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 17, 0.5, 0),
                Size = UDim2.new(0, 64, 0, 64),
                Image = PlaceholderGameIcon,
            }
        )
    v2.GameIcon = v3
    v2.GameName = Roact.createElement(
        ThemedTextLabel,
        {
            fontKey = "Body",
            themeKey = "TextEmphasis",
            TextWrapped = true,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 104, 0.5, 0),
            Size = UDim2.new(1, -104, 0, 44),
            Text = a3.flagingGame,
            TextXAlignment = Enum.TextXAlignment.Left,
        }
    )
    a4.ReportGameTextContainer = createElement("Frame", v1, v2)

    self:renderTextEntryField(a3, a4, (UDim2.new(1, 0, 0, 191)))
    self:renderButtons(a2, a3, a4)
end

function v1.render(a1)
    -- Line: 327
    -- upvalues: withFoundationOrUIBloxStyle (val), withLocalization (val), Roact (val)
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), Image (val), Assets (val), ImageSetLabel (val)
    -- upvalues: GetFFlagIGMGamepadSelectionHistory (val), FocusHandler (val), GuiService (val)
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 328
            return {
                Theme = {
                    Overlay = {
                        Color = a1.Color.Common.Scrim.Color3,
                        Transparency = a1.Color.Common.Scrim.Transparency,
                    },
                    BackgroundUIDefault = {
                        Color = a1.Color.Surface.Surface_300.Color3,
                        Transparency = a1.Color.Surface.Surface_300.Transparency,
                    },
                    UIDefault = {
                        Color = a1.Color.Shift.Shift_200.Color3,
                        Transparency = a1.Color.Shift.Shift_200.Transparency,
                    },
                    Divider = {
                        Color = a1.Color.Stroke.Emphasis.Color3,
                        Transparency = a1.Color.Stroke.Emphasis.Transparency,
                    },
                },
            }
        end,
        function(a1_2)
            -- Line: 337
            -- upvalues: withLocalization (upval), a1 (val), Roact (upval), FFlagCoreUiMigrateUIBloxToFoundation (upval)
            -- upvalues: Image (upval), Assets (upval), ImageSetLabel (upval)
            -- upvalues: GetFFlagIGMGamepadSelectionHistory (upval), FocusHandler (upval), GuiService (upval)
            return withLocalization({
                reportPlayerTitle = "CoreScripts.InGameMenu.Report.ReportPlayerTitle",
                selectTypeOfAbuse = "CoreScripts.InGameMenu.Report.SelectAbuseType",
                cancel = "CoreScripts.InGameMenu.Cancel",
                report = "CoreScripts.InGameMenu.Report.SendReport",
                textboxPlaceHolder = "CoreScripts.InGameMenu.Report.AdditionalDetails",
                flagingGame = {"CoreScripts.InGameMenu.Report.FlagingGame", RBX_NAME = a1.props.placeName},
                reportGameTitle = {
                    "CoreScripts.InGameMenu.Report.ReportGameTitle",
                    RBX_NAME = a1.props.placeName,
                },
            })(function(a1_3)
                -- Line: 349
                -- upvalues: Roact (upval), a1 (upval), a1_2 (val), FFlagCoreUiMigrateUIBloxToFoundation (upval)
                -- upvalues: Image (upval), Assets (upval), ImageSetLabel (upval)
                -- upvalues: GetFFlagIGMGamepadSelectionHistory (upval), FocusHandler (upval), GuiService (upval)
                local v1 = {
                    Padding = Roact.createElement(
                        "UIPadding",
                        {
                            PaddingBottom = UDim.new(0, 24),
                            PaddingLeft = UDim.new(0, 24),
                            PaddingRight = UDim.new(0, 24),
                        }
                    ),
                    Layout = Roact.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                }

                if a1.props.userId ~= nil then
                    a1:renderReportPlayer(a1_2, a1_3, v1)
                else
                    a1:renderReportGame(a1_2, a1_3, v1)
                end

                local createElement_3 = Roact.createElement
                local v2 = {
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    ZIndex = 8,
                    Visible = a1.props.isOpen,
                }
                v2[Roact.Ref] = a1.selectionGroupRef
                local v3 = {}
                local createElement_4 = Roact.createElement
                local v4 = {
                    AutoButtonColor = false,
                    BorderSizePixel = 0,
                    Text = "",
                    Selectable = false,
                    BackgroundColor3 = a1_2.Theme.Overlay.Color,
                    BackgroundTransparency = a1_2.Theme.Overlay.Transparency,
                    Size = UDim2.new(1, 0, 1, 0),
                }
                v3.Overlay = createElement_4("TextButton", v4)
                local v5 = if not FFlagCoreUiMigrateUIBloxToFoundation then
                    Roact.createElement(
                        ImageSetLabel,
                        {
                            BackgroundTransparency = 1,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Image = Assets.Images.RoundedRect.Image,
                            ImageColor3 = a1_2.Theme.BackgroundUIDefault.Color,
                            ImageTransparency = a1_2.Theme.BackgroundUIDefault.Transparency,
                            Position = UDim2.new(0.5, 0, 0.5, 0),
                            ScaleType = Assets.Images.RoundedRect.ScaleType,
                            Size = UDim2.new(0, 600, 0, 450),
                            SliceCenter = Assets.Images.RoundedRect.SliceCenter,
                        },
                        v1
                    )
                else
                    Roact.createElement(
                        Image,
                        {
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Image = Assets.Images.RoundedRectImageKey,
                            imageStyle = {
                                Color3 = a1_2.Theme.BackgroundUIDefault.Color,
                                Transparency = a1_2.Theme.BackgroundUIDefault.Transparency,
                            },
                            Position = UDim2.new(0.5, 0, 0.5, 0),
                            Size = UDim2.new(0, 600, 0, 450),
                            slice = {center = Rect.new(8, 8, 9, 9)},
                        },
                        v1
                    )
                v3.DialogMainFrame = v5

                if not GetFFlagIGMGamepadSelectionHistory() then
                    v5 = nil
                else
                    local createElement_7 = Roact.createElement
                    local v6 = FocusHandler
                    v4 = {}
                    local canCaptureFocus = a1.props.canCaptureFocus
                        and a1.props.isGamepadLastInput
                    v4.isFocused = canCaptureFocus
                    v4.shouldForgetPreviousSelection = not a1.props.isOpen

                    function v4.didFocus(a1_2) -- Line: 411; upvalues: a1 (upval), GuiService (upval)
                        local v1 = if not a1.props.userId then
                            a1.reportTextEntryRef:getValue()
                        else
                            a1.reportDropDownRef:getValue()
                        GuiService.SelectedCoreObject = a1_2 or v1
                    end

                    v5 = createElement_7(v6, v4) or nil
                end

                v3.FocusHandler = v5

                return createElement_3("Frame", v2, v3)
            end)
        end
    )
end

function v1.bindActions(a1) -- Line: 426; upvalues: ContextActionService (val)
    local Escape = Enum.KeyCode.Escape
    ContextActionService:BindCoreAction(
        "InGameMenuReportModalClose",
        function(a1_2, a2, a3) -- Line: 427; upvalues: a1 (val)
            if a2 == Enum.UserInputState.Begin then
                a1.props.dispatchCloseReportDialog()
            end
        end,
        false,
        Escape
    )
end

function v1.unbindActions(a1) -- Line: 436; upvalues: ContextActionService (val)
    ContextActionService:UnbindCoreAction("InGameMenuReportModalClose")
end

function v1.didMount(a1) -- Line: 440; upvalues: GuiService (val)
    GuiService:RemoveSelectionGroup("ReportDialogGroup")
    GuiService:AddSelectionParent("ReportDialogGroup", (a1.selectionGroupRef:getValue()))

    if a1.props.isOpen then
        a1:bindActions()
    end
end

function v1.didUpdate(a1, a2) -- Line: 449; upvalues: GetFFlagIGMGamepadSelectionHistory (val), GuiService (val)
    if a2.isOpen and not a1.props.isOpen then
        a1:setState({typeOfAbuseIndex = 0, abuseDescription = ""})
    end

    if not GetFFlagIGMGamepadSelectionHistory() then
        if not a2.canCaptureFocus then
            if a1.props.canCaptureFocus and a1.props.isGamepadLastInput then
                GuiService.SelectedCoreObject = if not a1.props.userId then
                    a1.reportTextEntryRef:getValue()
                else
                    a1.reportDropDownRef:getValue()
            end
        elseif not a2.isGamepadLastInput
            and a1.props.canCaptureFocus
            and a1.props.isGamepadLastInput then
            GuiService.SelectedCoreObject = if not a1.props.userId then
                a1.reportTextEntryRef:getValue()
            else
                a1.reportDropDownRef:getValue()
        end
    end

    if a1.props.isOpen then
        a1:bindActions()
        return
    end

    a1:unbindActions()
end

function v1.willUnmount(a1) -- Line: 481
    a1:unbindActions()
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 485; upvalues: Constants (val)
        local v1 = {
            isOpen = a1.report.dialogOpen,
            userId = a1.report.userId,
            userName = a1.report.userName,
            placeName = a1.gameInfo.name,
        }
        local dialogOpen = a1.report.dialogOpen and not a1.respawn.dialogOpen
        v1.canCaptureFocus = dialogOpen
        v1.isGamepadLastInput = a1.displayOptions.inputType == Constants.InputType.Gamepad

        return v1
    end,
    function(a1)
        -- Line: 494
        -- upvalues: CloseReportDialog (val), SendReport (val), SendAnalytics (val), Constants (val)
        return {
            dispatchCloseReportDialog = function() -- Line: 496; upvalues: a1 (val), CloseReportDialog (upval)
                a1(CloseReportDialog())
            end,
            dispatchSendReport = function(a1_2, a2, a3)
                -- Line: 499
                -- upvalues: a1 (val), SendReport (upval), SendAnalytics (upval), Constants (upval)
                a1(SendReport(a1_2, a2, a3))

                local v1 = {}

                if a1_2 ~= "Inappropriate Content" then
                    table.insert(v1, "report_type=user")
                    table.insert(v1, "reported_entity_id=" .. (tostring(a3)))
                else
                    table.insert(v1, "report_type=game")
                    table.insert(v1, "reported_entity_id=" .. (tostring(game.GameId)))
                end

                table.insert(v1, "report_source=ingame")

                local v2 = table.concat(v1, "&")
                SendAnalytics(
                    Constants.AnalyticsReportSubmittedName,
                    v2,
                    {}
                )
            end,
        }
    end
)(v1)