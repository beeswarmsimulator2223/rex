-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Components.Constants
-- Decompile time: 2.68 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
require(AbuseReportMenu.Components.Types)

local v1 = {
    LegacyAbuseReportMenuRootName = "LegacyAbuseReportMenuRoot",
    AbuseReportMenuPlaceholderFrame = "AbuseReportMenuPlaceholderFrame",
    ModalBaseSelectorDialogRootName = "ModalBaseSelectorDialog",
    ReportModes = {Classic = "Classic", SelectInScene = "SelectInScene"},
    ReportTypes = {Person = "Person", Experience = "Experience"},
    PlayerAbuseTypes = {
        Swearing = "Swearing",
        Username = "Inappropriate Username",
        Bullying = "Bullying",
        Scamming = "Scamming",
        Dating = "Dating",
        Cheating = "Cheating/Exploiting",
        Personal = "Personal Question",
        Links = "Offsite Links",
    },
    PlayerVoiceAbuseTypes = {
        Swearing = "Swearing",
        Username = "Inappropriate Username",
        Bullying = "Bullying",
        Scamming = "Scamming",
        Dating = "Dating",
        Cheating = "Cheating/Exploiting",
        Personal = "Personal Question",
    },
    InappropriateContentAbuseReason = "Inappropriate Content",
    AbuseMethods = {TextChat = "Text Chat", VoiceChat = "Voice Chat", Other = "Other", Avatar = "Avatar"},
}
v1.AbuseMethodToVectorMapping = {
    [v1.AbuseMethods.TextChat] = "chat",
    [v1.AbuseMethods.VoiceChat] = "voice",
    [v1.AbuseMethods.Other] = "other",
    [v1.AbuseMethods.Avatar] = "avatar",
}
v1.AnalyticsAbuseMethods = {Chat = "Chat", Voice = "Voice", Other = "Other", Game = "Game"}
local v2 = {}
v2[v1.AbuseMethods.TextChat] = v1.AnalyticsAbuseMethods.Chat
v2[v1.AbuseMethods.VoiceChat] = v1.AnalyticsAbuseMethods.Voice
v2[v1.AbuseMethods.Other] = v1.AnalyticsAbuseMethods.Other
v2[v1.AbuseMethods.Avatar] = v1.AnalyticsAbuseMethods.Other
v1.AbuseMethodToAnalyticsMapping = v2
v1.AbuseMethodSublabel = {
    TextChat = "This person typed a mean word in text chat",
    VoiceChat = "This person was screaming on top of their lungs",
    Other = "This person is following me, wearing a bad shirt, etc.",
    Avatar = "This person's avatar is wearing offensive clothing",
}
v1.PlayerMenuActions = {
    UpdateAbuseReason = "UpdateAbuseReason",
    UpdateComment = "UpdateComment",
    UpdateMethodOfAbuse = "UpdateMethodOfAbuse",
    UpdateAbuser = "UpdateAbuser",
    UpdatePlayerNameMap = "UpdatePlayerNameMap",
    SetVoiceEnabled = "SetVoiceEnabled",
    ClearState = "ClearState",
    SetShowModalSelector = "SetShowModalSelector",
    SetMenuOpenTimestamp = "SetMenuOpenTimestamp",
    SetPreselectedPlayer = "SetPreselectedPlayer",
}
v1.ReportAnythingActions = {
    ClearAll = "ClearAll",
    ClearAnnotationFlowProperties = "ClearAnnotationFlowProperties",
    SetScreenshotId = "SetScreenshotId",
    SetScreenshotContentId = "SetScreenshotContentId",
    SetAnnotationPoints = "SetAnnotationPoints",
    SetIdentificationResults = "SetIdentificationResults",
    CompleteAttachment = "CompleteAttachment",
    SetAnnotationAreaDimensions = "SetAnnotationAreaDimensions",
    SetAnnotationCircleRadius = "SetAnnotationCircleRadius",
    SetAnnotationOptionSeen = "SetAnnotationOptionSeen",
}
v1.AnalyticsActions = {
    Reset = "Reset",
    SetMenuOpenedTimestamp = "SetMenuOpenedTimestamp",
    IncrementExperiencePersonChanged = "IncrementExperiencePersonChanged",
    IncrementTypeofabuseChanged = "IncrementTypeofabuseChanged",
    IncrementPersonChanged = "IncrementPersonChanged",
    IncrementReasonChanged = "IncrementReasonChanged",
    IncrementCaptureScene = "IncrementCaptureScene",
    SetMemoryRequirementMet = "SetMemoryRequirementMet",
    SetViewportInformation = "SetViewportInformation",
    SetSubmissionCompleted = "SetSubmissionCompleted",
    SetTypeOfAbuseSelection = "SetTypeOfAbuseSelection",
    SetPreselectedAbuseSelection = "SetPreselectedAbuseSelection",
    SetReasonSelection = "SetReasonSelection",
    SetCommentAdded = "SetCommentAdded",
    SwitchToExperienceInitialSelections = "SwitchToExperienceInitialSelections",
    SwitchToPersonInitialSelections = "SwitchToPersonInitialSelections",
}
v1.ReportSuccessToast = {
    ReportAnythingGeneric = "We’ve received your report and will take action soon if needed. Your feedback helps keep our community safe.",
    ChatGeneric = "Thanks for your report! Our moderators will review the chat logs and evaluate what happened.",
    Cheating = "Thanks for your report! We've recorded your report for evaluation.",
    BadUserName = "Thanks for your report! Our moderators will evaluate the username.",
    Place = "Thanks for your report! Our moderators will review the place and make a determination.",
}
v1.localizationKeys = {
    ReportType = "Feature.ReportAbuse.Label.ReportType",
    Person = "Feature.ReportAbuse.Label.Person",
    Experience = "Feature.ReportAbuse.Label.Experience",
    SelectInScene = "Feature.ReportAbuse.Action.SelectInScene",
    BuildAReport = "Feature.ReportAbuse.Action.BuildAReport",
    [v1.AbuseMethods.TextChat] = "Feature.ReportAbuse.Label.TextChat",
    [v1.AbuseMethods.VoiceChat] = "Feature.SettingsHub.MethodOfAbuse.VoiceChat.Title",
    [v1.AbuseMethods.Other] = "Feature.SettingsHub.MethodOfAbuse.Other.Title",
    [v1.AbuseMethods.Avatar] = "Feature.ReportAbuse.Label.Avatar",
    [v1.InappropriateContentAbuseReason] = "Feature.ReportAbuse.Label.Content",
    [v1.PlayerAbuseTypes.Swearing] = "Feature.ReportAbuse.Problem.Swearing",
    [v1.PlayerAbuseTypes.Username] = "Feature.ReportAbuse.ProblemSurface.Username",
    [v1.PlayerAbuseTypes.Bullying] = "Feature.ReportAbuse.Problem.Bullying",
    [v1.PlayerAbuseTypes.Scamming] = "Feature.ReportAbuse.Problem.Scamming",
    [v1.PlayerAbuseTypes.Dating] = "Feature.ReportAbuse.Problem.Dating",
    [v1.PlayerAbuseTypes.Cheating] = "Feature.ReportAbuse.Problem.Cheating",
    [v1.PlayerAbuseTypes.Personal] = "Feature.ReportAbuse.Problem.Personal",
    [v1.PlayerAbuseTypes.Links] = "Feature.ReportAbuse.Problem.Links",
    [v1.PlayerVoiceAbuseTypes.Swearing] = "Feature.ReportAbuse.Problem.Swearing",
    [v1.PlayerVoiceAbuseTypes.Username] = "Feature.ReportAbuse.ProblemSurface.Username",
    [v1.PlayerVoiceAbuseTypes.Bullying] = "Feature.ReportAbuse.Problem.Bullying",
    [v1.PlayerVoiceAbuseTypes.Scamming] = "Feature.ReportAbuse.Problem.Scamming",
    [v1.PlayerVoiceAbuseTypes.Dating] = "Feature.ReportAbuse.Problem.Dating",
    [v1.PlayerVoiceAbuseTypes.Cheating] = "Feature.ReportAbuse.Problem.Cheating",
    [v1.PlayerVoiceAbuseTypes.Personal] = "Feature.ReportAbuse.Problem.Personal",
    ["ReasonForAbuse"] = "Feature.SettingsHub.Label.ReasonForAbuse",
    ["AttachScreenshot"] = "Feature.SettingsHub.Label.AttachScreenshot",
    ["SceneCaptured"] = "Feature.SettingsHub.Label.SceneCaptured",
    ["CaptureScene"] = "Feature.SettingsHub.Action.CaptureScene",
    ["MethodOfAbuse"] = "Feature.SettingsHub.Label.MethodOfAbuse",
    ["WhichPerson"] = "Feature.SettingsHub.Label.WhichPlayer",
    ["ChooseOne"] = "Feature.SettingsHub.Label.ChooseOne",
    ["ReportCommentPlaceholder"] = "Feature.SettingsHub.Label.ReportComment",
    ["SubmitButton"] = "Feature.ReportAbuse.Action.Submit",
    ["FooterInformation1"] = "Feature.ReportAbuse.Message.OSACopy1",
    ["FooterInformation2"] = "Feature.ReportAbuse.Message.ReportInformationCopy",
}
v1.InitialIdentificationResults = {
    identifiedAvatars = {},
    identifiedAds = {},
    avatarIDStats = {totalPlayers = 0, checkedPlayers = 0, duration = 0},
    adIDStats = {totalPlayers = 0, checkedPlayers = 0, duration = 0},
}
v1.ReportAnythingInitialState = {
    screenshotId = "",
    screenshotContentId = "",
    attachCompleted = false,
    identificationResults = v1.InitialIdentificationResults,
    annotationPoints = {},
}
v1.AnalyticsInitialState = {
    menuEverShown = false,
    menuOpenedUnixTimestampMilliseconds = 0,
    experiencePersonChangeCount = 0,
    typeofabuseChangeCount = 0,
    personChangeCount = 0,
    reasonChangeCount = 0,
    captureSceneCount = 0,
    viewportSizeX = -1,
    viewportSizeY = -1,
    isPortraitMode = false,
    isSubmissionCompleted = false,
    commentAdded = false,
    memoryRequirementMet = -1,
}
v1.AnalyticsPersonInitialSelections = {
    commentAdded = false,
    experiencePersonSelection = string.lower(v1.ReportTypes.Person),
}
v1.AnalyticsExpeirenceInitialSelections = {
    commentAdded = false,
    typeofabuseSelection = v1.AnalyticsAbuseMethods.Game,
    reasonSelection = v1.InappropriateContentAbuseReason,
    experiencePersonSelection = string.lower(v1.ReportTypes.Experience),
}
v1.AbuseVector = {Voice = "voice"}
v1.MenuItemHeight = 42
v1.MenuItemHeightTight = 36
v1.FreeCommentsMenuItemHeight = 60
v1.FieldLabelSize = 18
v1.LeftContainerWidth = 240
v1.RightContainerWidth = 300
v1.MenuItemDynamicWidthOffset = 100
v1.FieldLabelSizeSmall = 16
v1.LeftContainerWidthSmall = 100
v1.RightContainerWidthSmall = 180
v1.SmallLayoutThreshold = 540
v1.ReportMenuFontStyle = "Header1"
v1.ReportMenuButtonSize = 36
v1.ReportMenuButtonSizeConsole = 48
v1.InitPersonUIState = {
    comment = "",
    menuContainerWidth = 0,
    reportType = v1.ReportTypes.Person,
    playerObjects = {},
}
v1.InitExperienceUIState = {
    comment = "",
    menuContainerWidth = 0,
    reportType = v1.ReportTypes.Experience,
    abuseReason = v1.InappropriateContentAbuseReason,
}

return v1