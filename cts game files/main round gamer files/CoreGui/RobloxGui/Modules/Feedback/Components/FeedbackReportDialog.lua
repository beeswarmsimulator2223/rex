-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Components.FeedbackReportDialog
-- Decompile time: 25.18 ms

local CorePackages = game:GetService("CorePackages")
local ExperienceStateCaptureService = game:GetService("ExperienceStateCaptureService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local VerticalScrollView = UIBlox.App.Container.VerticalScrollView
local Signals = require(CorePackages.Packages.Signals)
local Display = require(CorePackages.Workspace.Packages.Display)
local ReactUtils = require(CorePackages.Packages.ReactUtils)
local Parent = script.Parent.Parent
local Constants = require(Parent.Resources.Constants)
local SendFeedbackThunk = require(Parent.Thunks.SendFeedbackThunk)
local GetSourceLanguageThunk = require(Parent.Thunks.GetSourceLanguageThunk)
local SetFeedbackFlowState = require(Parent.Actions.SetFeedbackFlowState)
local SetFeedbackReason = require(Parent.Actions.SetFeedbackReason)
local TextEntryField = require(Parent.Components.TextEntryField)
local ModalDialog = require(Parent.Components.ModalDialog)
local ThemedTextLabel = require(Parent.Components.PortedComponents.ThemedTextLabel)
local buildImageFeedbackFields = require(Parent.Components.buildImageFeedbackFields)
local withLocalization = require(CorePackages.Workspace.Packages.Localization).withLocalization
local RadioButtonList = UIBlox.App.InputButton.RadioButtonList
local ButtonStack = UIBlox.App.Button.ButtonStack
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local withStyle = UIBlox.Core.Style.withStyle
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local GetFFlagEnableSendImageFeedbackToBackend = require(RobloxGui.Modules.Flags.GetFFlagEnableSendImageFeedbackToBackend)
local GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements = require(RobloxGui.Modules.Flags.GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements)
local u128 = game:DefineFastFlag("EnableFeedbackSelectionUpdate", false)
local FFlagTopBarSignalizeScreenSize = require(CorePackages.Workspace.Packages.CoreGuiCommon).Flags.FFlagTopBarSignalizeScreenSize

local function getContentAssetUri(a1) -- Line: 59
    if a1 ~= nil and a1.SourceType == Enum.ContentSourceType.Uri then
        return a1.Uri
    end

    return ""
end

local v1 = Roact.PureComponent:extend("FeedbackReportDialog")
v1.validateProps = t.strictInterface({
    isReportDialogOpen = t.boolean,
    screenSize = if not FFlagTopBarSignalizeScreenSize then t.Vector2 else nil,
    closeDialog = t.optional(t.callback),
    reportCategory = t.optional(t.string),
})

function v1.init(a1)
    -- Line: 79
    -- upvalues: u128 (val), ExperienceStateCaptureService (val), GetFFlagEnableSendImageFeedbackToBackend (val)
    -- upvalues: Constants (val), buildImageFeedbackFields (val), FFlagTopBarSignalizeScreenSize (val), Display (val)
    -- upvalues: Signals (val)
    if not u128 then
        a1.state = {
            feedbackText = "",
            feedbackOriginalText = "",
            feedbackIdentifier = "",
            correctTranslationText = "",
            additionalCommentsText = "",
            numFeedbackSubmissionAttempts = 0,
            shouldDisplayFeedbackImage = false,
            feedbackImageUri = "",
            feedbackTranslatedImageUri = "",
        }
    else
        a1.state = {
            feedbackText = "",
            feedbackOriginalText = "",
            feedbackIdentifier = "",
            correctTranslationText = "",
            additionalCommentsText = "",
            numFeedbackSubmissionAttempts = 0,
            isGenericSelection = false,
            shouldDisplayFeedbackImage = false,
            feedbackImageUri = "",
            feedbackTranslatedImageUri = "",
        }
    end

    function a1.calculateFieldHeight(a1, a2, a3) -- Line: 108; types: a1: number, a2: number, a3: number
        if a1 < 180 and a3 then
            return a2 * 5
        end

        return a2 * (a1 / 45 + 2)
    end

    function a1.resetLocalState()
        -- Line: 117
        -- upvalues: u128 (upval), a1 (val), ExperienceStateCaptureService (upval)
        if u128 then
            a1:setState({isGenericSelection = false})
        end

        a1:setState({
            shouldDisplayFeedbackImage = false,
            feedbackImageUri = "",
            feedbackTranslatedImageUri = "",
            correctTranslationText = "",
            additionalCommentsText = "",
            feedbackText = "",
            feedbackOriginalText = "",
            feedbackIdentifier = "",
        })

        a1.props.setFeedbackReason(0)
        ExperienceStateCaptureService:ResetHighlight()
    end

    function a1.setInstanceRelatedReportDialogState(a1_2)
        -- Line: 139
        -- upvalues: a1 (val), u128 (upval), GetFFlagEnableSendImageFeedbackToBackend (upval)
        local v1

        if a1_2:IsA("TextBox") then
            v1 = {}
            local Text = if a1_2.PlaceholderText ~= "" then a1_2.PlaceholderText else a1_2.Text
            v1.feedbackText = Text
            v1.feedbackOriginalText = a1_2.LocalizationMatchedSourceText
            v1.feedbackIdentifier = a1_2.LocalizationMatchIdentifier

            a1:setState(v1)

            if not u128 then
                return
            end

            a1:setState({isGenericSelection = false})

            return
        end

        if not a1_2:IsA("TextLabel") and not a1_2:IsA("TextButton") then
            local Uri_2

            if not a1_2:IsA("ImageLabel") and not a1_2:IsA("ImageButton") then
                if a1_2:IsA("Decal") then
                    local Uri
                    v1 = {shouldDisplayFeedbackImage = true, feedbackImageUri = a1_2.Texture}

                    if not GetFFlagEnableSendImageFeedbackToBackend() then
                        Uri = ""
                    else
                        local LocalizedTextureContent = a1_2.LocalizedTextureContent
                        Uri = if LocalizedTextureContent == nil then
                            ""
                        else
                            if LocalizedTextureContent.SourceType
                                ~= Enum.ContentSourceType.Uri then
                                ""
                            else
                                LocalizedTextureContent.Uri
                    end

                    v1.feedbackTranslatedImageUri = Uri
                    a1:setState(v1)

                    return
                end

                if not a1_2:IsA("MeshPart") then
                    if u128 then
                        a1:setState({
                            feedbackIdentifier = "",
                            isGenericSelection = true,
                            feedbackText = a1_2.ClassName,
                            feedbackOriginalText = a1_2.ClassName,
                        })
                    end

                    return
                end

                if a1_2.TextureContent.SourceType == Enum.ContentSourceType.Uri then
                    a1:setState({shouldDisplayFeedbackImage = true, feedbackImageUri = a1_2.TextureID})
                    return
                end

                if a1_2.MeshContent.SourceType == Enum.ContentSourceType.Uri then
                    a1:setState({shouldDisplayFeedbackImage = true, feedbackImageUri = a1_2.MeshId})
                    return
                end

                local SurfaceAppearance = a1_2:FindFirstChildOfClass("SurfaceAppearance")

                if SurfaceAppearance and SurfaceAppearance.ColorMap then
                    a1:setState({
                        shouldDisplayFeedbackImage = true,
                        feedbackImageUri = SurfaceAppearance.ColorMap,
                    })
                    return
                end

                return
            end

            v1 = {shouldDisplayFeedbackImage = true}
            v1.feedbackImageUri = a1_2.Image

            if not GetFFlagEnableSendImageFeedbackToBackend() then
                Uri_2 = ""
            else
                local LocalizedImageContent = a1_2.LocalizedImageContent
                Uri_2 = if LocalizedImageContent == nil then
                    ""
                else
                    if LocalizedImageContent.SourceType ~= Enum.ContentSourceType.Uri then
                        ""
                    else
                        LocalizedImageContent.Uri
            end

            v1.feedbackTranslatedImageUri = Uri_2
            a1:setState(v1)

            return
        end

        a1:setState({
            feedbackText = a1_2.Text,
            feedbackOriginalText = a1_2.LocalizationMatchedSourceText,
            feedbackIdentifier = a1_2.LocalizationMatchIdentifier,
        })

        if not u128 then
            return
        end

        a1:setState({isGenericSelection = false})
    end

    ExperienceStateCaptureService.ItemSelectedInCaptureMode:Connect(function(a1_2)
        -- Line: 213
        -- upvalues: a1 (val), Constants (upval)
        a1.resetLocalState()
        a1.setInstanceRelatedReportDialogState(a1_2)
        a1.props.setFeedbackFlowState(Constants.State.CurrentlyLeavingFeedback)
    end)

    function a1.onCorrectTranslationTextChanged(a1_2) -- Line: 220; upvalues: a1 (val)
        a1:setState({correctTranslationText = a1_2})
    end

    function a1.onAdditionalCommentsTextChanged(a1_2) -- Line: 226; upvalues: a1 (val)
        a1:setState({additionalCommentsText = a1_2})
    end

    function a1.onSubmitFeedback()
        -- Line: 232
        -- upvalues: a1 (val), Constants (upval), GetFFlagEnableSendImageFeedbackToBackend (upval)
        -- upvalues: buildImageFeedbackFields (upval)
        a1:setState({numFeedbackSubmissionAttempts = a1.state.numFeedbackSubmissionAttempts + 1})

        local Text = Constants.ContentType.Text
        local feedbackOriginalText = a1.state.feedbackOriginalText
        local feedbackText = a1.state.feedbackText
        local feedbackIdentifier = a1.state.feedbackIdentifier

        if GetFFlagEnableSendImageFeedbackToBackend() and a1.state.shouldDisplayFeedbackImage then
            local v1 = buildImageFeedbackFields(game.GameId, a1.state.feedbackImageUri, a1.state.feedbackTranslatedImageUri)

            if not v1 then
                a1.props.setFeedbackFlowState(Constants.State.Default)
                a1.resetLocalState()

                return
            end

            feedbackOriginalText = v1.source
            Text = Constants.ContentType.Image
            feedbackIdentifier = v1.identifier
            feedbackText = v1.translation
        end

        a1.props.sendFeedback(Text, feedbackOriginalText, feedbackText, feedbackIdentifier, a1.state.correctTranslationText, a1.state.additionalCommentsText, a1.props.feedbackReason, a1.state.numFeedbackSubmissionAttempts)
        a1.props.setFeedbackFlowState(Constants.State.Default)
        a1.resetLocalState()
    end

    function a1.onCancel() -- Line: 279; upvalues: a1 (val), Constants (upval)
        a1.props.setFeedbackFlowState(Constants.State.Default)
        a1.resetLocalState()
    end

    if FFlagTopBarSignalizeScreenSize then
        local getViewportSize = (Display.GetDisplayStore(false)).getViewportSize
        a1.disposeScreenSize = Signals.createEffect(function(a1_2)
            -- Line: 287
            -- upvalues: a1 (val), getViewportSize (val)
            a1:setState({screenSize = getViewportSize(a1_2)})
        end)
    end
end

function v1.renderContents(a1, a2)
    -- Line: 295
    -- upvalues: withStyle (val), GetFFlagEnableSendImageFeedbackToBackend (val)
    -- upvalues: GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements (val), ReactUtils (val), Roact (val)
    -- upvalues: StyledTextLabel (val), ThemedTextLabel (val), u128 (val), TextEntryField (val), RadioButtonList (val)
    return withStyle(function(a1_2)
        -- Line: 296
        -- upvalues: a1 (val), a2 (val), GetFFlagEnableSendImageFeedbackToBackend (upval)
        -- upvalues: GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements (upval), ReactUtils (upval)
        -- upvalues: Roact (upval), StyledTextLabel (upval), ThemedTextLabel (upval), u128 (upval)
        -- upvalues: TextEntryField (upval), RadioButtonList (upval)
        local v1, v2
        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local v3 = not a1.state.shouldDisplayFeedbackImage

        if v3 then
            v3 = not a1.state.isGenericSelection

            if v3 then
                v3 = false

                if a1.state.feedbackOriginalText ~= nil then
                    v3 = a1.state.feedbackOriginalText ~= ""
                end
            end
        end

        local v4 = {
            a2.untranslated,
            a2.accuracyIssue,
            a2.spellingOrGrammarIssue,
            a2.inappropriateOrDerogatory,
        }

        if GetFFlagEnableSendImageFeedbackToBackend() and a1.state.shouldDisplayFeedbackImage then
            table.insert(v4, a2.imageQuality)
        end

        if not GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements() then
            v1 = {
                SelectedTextHeader = 1,
                SelectedTextLabel = 2,
                TranslationProblemsHeader = 3,
                TranslationProblemsListFrame = 4,
                CorrectTranslationHeader = 5,
                CorrectTranslationTextEntryField = 6,
                AdditionalCommentsHeader = 7,
                AdditionalCommentsTextEntryField = 8,
            }
        else
            local v5 = ReactUtils.createNextOrder()
            v1 = {
                SelectedTextHeader = v5(),
                SelectedTextLabel = v5(),
                OriginalTextHeader = v5(),
                OriginalTextLabel = v5(),
                CorrectTranslationHeader = v5(),
                CorrectTranslationTextEntryField = v5(),
                TranslationProblemsHeader = v5(),
                TranslationProblemsListFrame = v5(),
                AdditionalCommentsHeader = v5(),
                AdditionalCommentsTextEntryField = v5(),
            }
        end

        local createFragment = Roact.createFragment
        local v6 = {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                }
            ),
        }
        local createElement_2 = Roact.createElement
        local v7 = {richText = true, fluidSizing = true}
        local imageSelectionHeader = if not a1.state.shouldDisplayFeedbackImage then
            a2.textSelectionHeader
        else
            a2.imageSelectionHeader
        v7.text = imageSelectionHeader
        v7.size = UDim2.new(1, 0, 0, 72)
        v7.textTruncate = Enum.TextTruncate.AtEnd
        v7.textXAlignment = Enum.TextXAlignment.Left
        v7.textYAlignment = Enum.TextYAlignment.Center
        v7.fontStyle = Font.Header2
        v7.colorStyle = Theme.TextEmphasis
        v7.layoutOrder = v1.SelectedTextHeader
        v7.automaticSize = Enum.AutomaticSize.X
        v6.SelectedTextHeader = createElement_2(StyledTextLabel, v7)

        if not a1.state.shouldDisplayFeedbackImage then
            local v8
            local createElement_4 = Roact.createElement
            v7 = {
                fontKey = "Body",
                themeKey = "TextDefault",
                TextWrapped = true,
                LayoutOrder = v1.SelectedTextLabel,
            }
            v7.Size = UDim2.new(1, 0, 0, a1.calculateFieldHeight(string.len(a1.state.feedbackText), 14, false))

            if not u128 then
                v8 = a1.state.feedbackText or ""
            else
                local genericSelectionWrapper = if not a1.state.isGenericSelection then
                    a1.state.feedbackText
                else
                    a2.genericSelectionWrapper
                v8 = genericSelectionWrapper or ""
            end

            v7.Text = v8
            v7.TextXAlignment = Enum.TextXAlignment.Left
            v2 = createElement_4(ThemedTextLabel, v7)
        else
            local createElement_3 = Roact.createElement
            v7 = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = v1.SelectedTextLabel,
                Size = UDim2.new(1, 0, 0, 72),
            }
            local feedbackTranslatedImageUri = if a1.state.feedbackTranslatedImageUri == nil then
                a1.state.feedbackImageUri
            else
                if a1.state.feedbackTranslatedImageUri == "" then
                    a1.state.feedbackImageUri
                else
                    a1.state.feedbackTranslatedImageUri
            v7.Image = feedbackTranslatedImageUri
            v7.ScaleType = Enum.ScaleType.Fit
            v2 = createElement_3("ImageLabel", v7)
        end

        v6.SelectedTextLabel = v2
        v6.OriginalTextHeader = if not GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements()
            or not v3 then
            nil
        else
            Roact.createElement(
                StyledTextLabel,
                {
                    richText = true,
                    fluidSizing = true,
                    text = a2.originalTextHeader,
                    size = UDim2.new(1, 0, 0, 72),
                    textTruncate = Enum.TextTruncate.AtEnd,
                    textXAlignment = Enum.TextXAlignment.Left,
                    textYAlignment = Enum.TextYAlignment.Center,
                    fontStyle = Font.Header2,
                    colorStyle = Theme.TextEmphasis,
                    layoutOrder = v1.OriginalTextHeader,
                    automaticSize = Enum.AutomaticSize.X,
                }
            )
        v6.OriginalTextLabel = if not GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements()
            or not v3 then
            nil
        else
            Roact.createElement(
                ThemedTextLabel,
                {
                    fontKey = "Body",
                    themeKey = "TextDefault",
                    TextWrapped = true,
                    LayoutOrder = v1.OriginalTextLabel,
                    Size = UDim2.new(1, 0, 0, a1.calculateFieldHeight(string.len(a1.state.feedbackOriginalText), 14, false)),
                    Text = a1.state.feedbackOriginalText or "",
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            )
        v6.CorrectTranslationHeader = Roact.createElement(
            StyledTextLabel,
            {
                richText = true,
                fluidSizing = true,
                text = a2.correctTranslationHeader,
                size = UDim2.new(1, 0, 0, 72),
                textTruncate = Enum.TextTruncate.AtEnd,
                textXAlignment = Enum.TextXAlignment.Left,
                textYAlignment = Enum.TextYAlignment.Center,
                fontStyle = Font.Header2,
                colorStyle = Theme.TextEmphasis,
                layoutOrder = v1.CorrectTranslationHeader,
                automaticSize = Enum.AutomaticSize.X,
            }
        )
        v6.CorrectTranslationTextEntryField = Roact.createElement(
            TextEntryField,
            {
                enabled = true,
                autoFocusOnEnabled = false,
                LayoutOrder = v1.CorrectTranslationTextEntryField,
                text = a1.state.correctTranslationText,
                textChanged = a1.onCorrectTranslationTextChanged,
                maxTextLength = math.max(string.len(a1.state.correctTranslationText), 180),
                PlaceholderText = a2.correctTranslationPlaceholder,
                Size = UDim2.new(1, 0, 0, a1.calculateFieldHeight(string.len(a1.state.correctTranslationText), 14, true)),
            }
        )
        v6.TranslationProblemsHeader = Roact.createElement(
            StyledTextLabel,
            {
                richText = true,
                fluidSizing = true,
                text = a2.problemDropdownSelectionHeader,
                size = UDim2.new(1, 0, 0, 72),
                textTruncate = Enum.TextTruncate.AtEnd,
                textXAlignment = Enum.TextXAlignment.Left,
                textYAlignment = Enum.TextYAlignment.Center,
                fontStyle = Font.Header2,
                colorStyle = Theme.TextEmphasis,
                layoutOrder = v1.TranslationProblemsHeader,
                automaticSize = Enum.AutomaticSize.X,
            }
        )
        v6.TranslationProblemsListFrame = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, #v4 * 40),
                LayoutOrder = v1.TranslationProblemsListFrame,
            },
            {
                RadioButtonList = Roact.createElement(
                    RadioButtonList,
                    {
                        radioButtons = v4,
                        onActivated = function(a1_2) -- Line: 492; upvalues: a1 (upval)
                            a1.props.setFeedbackReason(a1_2)
                        end,
                        currentValue = a1.props.feedbackReason,
                        elementSize = UDim2.new(1, 0, 0, 40),
                    }
                ),
            }
        )
        v6.AdditionalCommentsHeader = Roact.createElement(
            StyledTextLabel,
            {
                richText = true,
                fluidSizing = true,
                text = a2.additionalCommentsHeader,
                size = UDim2.new(1, 0, 0, 72),
                textTruncate = Enum.TextTruncate.AtEnd,
                textXAlignment = Enum.TextXAlignment.Left,
                textYAlignment = Enum.TextYAlignment.Center,
                fontStyle = Font.Header2,
                colorStyle = Theme.TextEmphasis,
                layoutOrder = v1.AdditionalCommentsHeader,
                automaticSize = Enum.AutomaticSize.X,
            }
        )
        v6.AdditionalCommentsTextEntryField = Roact.createElement(
            TextEntryField,
            {
                enabled = true,
                maxTextLength = 180,
                autoFocusOnEnabled = false,
                LayoutOrder = v1.AdditionalCommentsTextEntryField,
                text = a1.state.additionalCommentsText,
                textChanged = a1.onAdditionalCommentsTextChanged,
                PlaceholderText = a2.additionalCommentsPlaceholder,
                Size = UDim2.new(1, 0, 0, 90),
            }
        )

        return createFragment(v6)
    end)
end

function v1.render(a1)
    -- Line: 527
    -- upvalues: GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements (val), withLocalization (val), Roact (val)
    -- upvalues: ModalDialog (val), Constants (val), FFlagTopBarSignalizeScreenSize (val), VerticalScrollView (val)
    -- upvalues: GetFFlagEnableSendImageFeedbackToBackend (val), ButtonStack (val), ButtonType (val)
    local v1 = {
        mainHeader = "CoreScripts.Feedback.FeedbackReportDialog.MainHeader",
        cancel = "CoreScripts.Feedback.FeedbackReportDialog.Cancel",
        submitFeedback = "CoreScripts.Feedback.FeedbackReportDialog.SubmitFeedback",
        untranslated = "CoreScripts.Feedback.FeedbackReportDialog.ProblemOption.Untranslated",
        accuracyIssue = "CoreScripts.Feedback.FeedbackReportDialog.ProblemOption.AccuracyIssue",
        spellingOrGrammarIssue = "CoreScripts.Feedback.FeedbackReportDialog.ProblemOption.SpellingOrGrammarIssue",
        inappropriateOrDerogatory = "CoreScripts.Feedback.FeedbackReportDialog.ProblemOption.InappropriateOrDerogatory",
        imageQuality = "CoreScripts.Feedback.FeedbackReportDialog.ProblemOption.ImageQuality",
        textSelectionHeader = "CoreScripts.Feedback.FeedbackReportDialog.TextSelectionHeader",
        correctTranslationHeader = "CoreScripts.Feedback.FeedbackReportDialog.CorrectTranslationHeader",
        correctTranslationPlaceholder = "CoreScripts.Feedback.FeedbackReportDialog.CorrectTranslationPlaceholder",
        additionalCommentsHeader = "CoreScripts.Feedback.FeedbackReportDialog.AdditionalCommentsHeader",
        additionalCommentsPlaceholder = "CoreScripts.Feedback.FeedbackReportDialog.AdditionalCommentsPlaceholder",
        problemDropdownSelectionHeader = "CoreScripts.Feedback.FeedbackReportDialog.ProblemDropdownSelectionHeader",
        imageSelectionHeader = "CoreScripts.Feedback.FeedbackReportDialog.ImageSelectionHeader",
        genericSelectionWrapper = {
            "CoreScripts.Feedback.FeedbackReportDialog.CorrectTranslationObjectPlaceholder",
            ObjectType = a1.state.feedbackText,
        },
    }

    if GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements() then
        v1.originalTextHeader = {
            "CoreScripts.Feedback.FeedbackReportDialog.OriginalTextHeader",
            SourceLanguage = a1.props.sourceLanguageName,
        }
    end

    return withLocalization(v1)(function(a1_2)
        -- Line: 557
        -- upvalues: Roact (upval), ModalDialog (upval), a1 (val), Constants (upval)
        -- upvalues: FFlagTopBarSignalizeScreenSize (upval), VerticalScrollView (upval)
        -- upvalues: GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements (upval)
        -- upvalues: GetFFlagEnableSendImageFeedbackToBackend (upval), ButtonStack (upval), ButtonType (upval)
        local v1, v2
        local createElement = Roact.createElement
        local v3 = ModalDialog
        local v4 = {
            showCloseButton = true,
            visible = a1.props.feedbackFlowState == Constants.State.CurrentlyLeavingFeedback,
        }
        local screenSize = if not FFlagTopBarSignalizeScreenSize then
            a1.props.screenSize
        else
            a1.state.screenSize
        v4.screenSize = screenSize
        v4.titleText = a1_2.mainHeader
        local createElement_2 = Roact.createElement
        local v5 = {useAutomaticCanvasSize = false}

        if not GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements() then
            local new_2 = UDim.new
            local calculateFieldHeight_3 = a1.calculateFieldHeight
            v1 = if not GetFFlagEnableSendImageFeedbackToBackend() then
                0
            else
                if not a1.state.shouldDisplayFeedbackImage then 0 else 40
            v2 = new_2(0, 600 + calculateFieldHeight_3(string.len(a1.state.feedbackText), 14, false) * 2 + v1)
        else
            local new = UDim.new
            v1 = if not GetFFlagEnableSendImageFeedbackToBackend() then
                0
            else
                if not a1.state.shouldDisplayFeedbackImage then 0 else 40
            v2 = new(0, 600 + a1.calculateFieldHeight(string.len(a1.state.feedbackText), 14, false) * 2 + 72 + a1.calculateFieldHeight(string.len(a1.state.feedbackOriginalText), 14, false) + v1)
        end

        v5.canvasSizeY = v2
        local createElement_3 = Roact.createElement
        local v6 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
        local v7 = {
            Padding = Roact.createElement(
                "UIPadding",
                {PaddingLeft = UDim.new(0, 24), PaddingRight = UDim.new(0, 24)}
            ),
            Contents = a1:renderContents(a1_2),
        }
        v4.contents = createElement_2(VerticalScrollView, v5, createElement_3("Frame", v6, v7))
        local createElement_5 = Roact.createElement
        v5 = {buttonHeight = 36}
        v2 = {}
        local v8 = {buttonType = ButtonType.Secondary}
        v8.props = {onActivated = a1.onCancel, text = a1_2.cancel}
        v6 = {buttonType = ButtonType.PrimarySystem}
        v6.props = {
            isDisabled = if not GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements() then
                false
            else
                a1.state.correctTranslationText:match("%S") == nil,
            onActivated = a1.onSubmitFeedback,
            text = a1_2.submitFeedback,
        }
        v2[1] = v8
        v2[2] = v6
        v5.buttons = v2
        v4.actionButtons = createElement_5(ButtonStack, v5)
        v4.onDismiss = a1.onCancel
        v4.onBackButtonActivated = if not a1.props.canNavigateBack then nil else a1.navigateBack

        return createElement(v3, v4)
    end)
end

function v1.didMount(a1) -- Line: 638; upvalues: GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements (val)
    if GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements()
        and a1.props.sourceLanguageName == "" then
        a1.props.getSourceLanguageName()
    end
end

function v1.willUnmount(a1) -- Line: 645; upvalues: FFlagTopBarSignalizeScreenSize (val)
    if FFlagTopBarSignalizeScreenSize then
        a1.disposeScreenSize()
    end
end

return RoactRodux.connect(
    function(a1)
        -- Line: 652
        -- upvalues: FFlagTopBarSignalizeScreenSize (val)
        -- upvalues: GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements (val)
        return {
            screenSize = if not FFlagTopBarSignalizeScreenSize then a1.displayOptions.screenSize else nil,
            feedbackFlowState = a1.feedbackFlowState.feedbackFlowState,
            feedbackReason = a1.feedbackFlowState.feedbackReason,
            sourceLanguageName = if not GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements() then
                nil
            else
                a1.common.sourceLanguageName,
        }
    end,
    function(a1)
        -- Line: 661
        -- upvalues: SendFeedbackThunk (val), SetFeedbackFlowState (val), SetFeedbackReason (val)
        -- upvalues: GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements (val), GetSourceLanguageThunk (val)
        return {
            sendFeedback = function(a1_2, a2, a3, a4, a5, a6, a7, a8) -- Line: 663; upvalues: a1 (val), SendFeedbackThunk (upval)
                a1(SendFeedbackThunk(a1_2, a2, a3, a4, a5, a6, a7, a8))
            end,
            setFeedbackFlowState = function(a1_2) -- Line: 686; upvalues: a1 (val), SetFeedbackFlowState (upval)
                a1(function(a1) -- Line: 687; upvalues: SetFeedbackFlowState (upval), a1_2 (val)
                    a1:dispatch((SetFeedbackFlowState(a1_2)))
                end)
            end,
            setFeedbackReason = function(a1_2) -- Line: 691; upvalues: a1 (val), SetFeedbackReason (upval)
                a1(function(a1) -- Line: 692; upvalues: SetFeedbackReason (upval), a1_2 (val)
                    a1:dispatch((SetFeedbackReason(a1_2)))
                end)
            end,
            getSourceLanguageName = function()
                -- Line: 696
                -- upvalues: GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements (upval), a1 (val)
                -- upvalues: GetSourceLanguageThunk (upval)
                if GetFFlagEnableFeedbackShowSourceTextAndOtherUXImprovements() then
                    a1(GetSourceLanguageThunk())
                end
            end,
        }
    end
)(v1)