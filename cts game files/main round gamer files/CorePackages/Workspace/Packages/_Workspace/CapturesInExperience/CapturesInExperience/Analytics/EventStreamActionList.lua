-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Analytics.EventStreamActionList
-- Decompile time: 19.21 ms

local Parent = script.Parent.Parent.Parent
local Dash = require(Parent.Dash)
local Enums = require(Parent.SocialLuaAnalytics).Analytics.Enums
local Contexts = Enums.Contexts
local EventTypes = Enums.EventTypes
local EventNames = require(script.Parent.EventNames)
local v1 = {}
v1[EventNames.CapturesActivatedChrome] = {
    additionalInfo = {btn = EventNames.CapturesActivatedChrome},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesActivatedInGameMenu] = {
    additionalInfo = {btn = EventNames.CapturesActivatedInGameMenu},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesCaptureCreated] = {
    additionalInfo = {btn = EventNames.CapturesCaptureCreated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
    formatRulesForAdditionalInfo = {captureType = Dash.identity, triggerSource = Dash.identity},
}
v1[EventNames.CapturesCarouselClosed] = {
    additionalInfo = {btn = EventNames.CapturesCarouselClosed},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesCarouselClosedByKeyboard] = {
    additionalInfo = {btn = EventNames.CapturesCarouselClosedByKeyboard},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesCarouselNavigated] = {
    additionalInfo = {btn = EventNames.CapturesCarouselNavigated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
    formatRulesForAdditionalInfo = {direction = Dash.identity},
}
v1[EventNames.CapturesCarouselNavigatedByKeyboard] = {
    additionalInfo = {btn = EventNames.CapturesCarouselNavigatedByKeyboard},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
    formatRulesForAdditionalInfo = {direction = Dash.identity},
}
v1[EventNames.CapturesCarouselOpened] = {
    additionalInfo = {btn = EventNames.CapturesCarouselOpened},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesCarouselSaveToExternalStorageActivated] = {
    additionalInfo = {btn = EventNames.CapturesCarouselSaveToExternalStorageActivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesCarouselScrolled] = {
    additionalInfo = {btn = EventNames.CapturesCarouselScrolled},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
    formatRulesForAdditionalInfo = {direction = Dash.identity},
}
v1[EventNames.CapturesCarouselVideoExpanded] = {
    additionalInfo = {btn = EventNames.CapturesCarouselVideoExpanded},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesCarouselVideoMuteButtonActivated] = {
    additionalInfo = {btn = EventNames.CapturesCarouselVideoMuteButtonActivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesCarouselVideoSaveToExternalStorageActivated] = {
    additionalInfo = {btn = EventNames.CapturesCarouselVideoSaveToExternalStorageActivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesCarouselVideoShareActivated] = {
    additionalInfo = {btn = EventNames.CapturesCarouselVideoShareActivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesCarouselVideoShrank] = {
    additionalInfo = {btn = EventNames.CapturesCarouselVideoShrank},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesCarouselShareActivated] = {
    additionalInfo = {btn = EventNames.CapturesCarouselShareActivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesCoreGuiDisabled] = {
    additionalInfo = {btn = EventNames.CapturesCoreGuiDisabled},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
    formatRulesForAdditionalInfo = {allTypeChanged = Dash.identity},
}
v1[EventNames.CapturesCoreGuiEnabled] = {
    additionalInfo = {btn = EventNames.CapturesCoreGuiEnabled},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
    formatRulesForAdditionalInfo = {allTypeChanged = Dash.identity},
}
v1[EventNames.CapturesDeactivatedChrome] = {
    additionalInfo = {btn = EventNames.CapturesDeactivatedChrome},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesDeactivatedInGameMenu] = {
    additionalInfo = {btn = EventNames.CapturesDeactivatedInGameMenu},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesDeleteActivatedInCaptureManager] = {
    additionalInfo = {btn = EventNames.CapturesDeleteActivatedInCaptureManager},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesDeleteActivatedInCarousel] = {
    additionalInfo = {btn = EventNames.CapturesDeleteActivatedInCarousel},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesVideoDeleteActivatedInCarousel] = {
    additionalInfo = {btn = EventNames.CapturesVideoDeleteActivatedInCarousel},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesDeleteWarningModalCancelPressed] = {
    additionalInfo = {btn = EventNames.CapturesDeleteWarningModalCancelPressed},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesDeleteWarningModalDeletePressed] = {
    additionalInfo = {btn = EventNames.CapturesDeleteWarningModalDeletePressed},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesDeleteWarningModalOptedOut] = {
    additionalInfo = {btn = EventNames.CapturesDeleteWarningModalOptedOut},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesDesktopHotkeyCaptureTriggered] = {
    additionalInfo = {btn = EventNames.CapturesDesktopHotkeyCaptureTriggered},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesEntrypointActivated] = {
    additionalInfo = {btn = EventNames.CapturesEntrypointActivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesEntrypointVideoActivated] = {
    additionalInfo = {btn = EventNames.CapturesEntrypointVideoActivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesEntrypointVideoDeactivated] = {
    additionalInfo = {btn = EventNames.CapturesEntrypointVideoDeactivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesEntrypointVideoDeactivatedAutomatically] = {
    additionalInfo = {btn = EventNames.CapturesEntrypointVideoDeactivatedAutomatically},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesEntrypointDragged] = {
    additionalInfo = {btn = EventNames.CapturesEntrypointDragged},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesEntrypointHotkeyTooltipActivated] = {
    additionalInfo = {btn = EventNames.CapturesEntrypointHotkeyTooltipActivated},
    context = Contexts.Captures,
    eventType = EventTypes.UserSeen,
}
v1[EventNames.CapturesEntrypointViewed] = {
    additionalInfo = {btn = EventNames.CapturesEntrypointViewed},
    context = Contexts.Captures,
    eventType = EventTypes.UserSeen,
}
v1[EventNames.CapturesManagerBulkSaveToExternalStorageActivated] = {
    additionalInfo = {btn = EventNames.CapturesManagerBulkSaveToExternalStorageActivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesManagerShareVideoActivated] = {
    additionalInfo = {btn = EventNames.CapturesManagerShareVideoActivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesManagerItemActivated] = {
    additionalInfo = {btn = EventNames.CapturesManagerItemActivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesManagerOpened] = {
    additionalInfo = {btn = EventNames.CapturesManagerOpened},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesManagerSaveToExternalStorageActivated] = {
    additionalInfo = {btn = EventNames.CapturesManagerSaveToExternalStorageActivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesManagerSelectAllActivated] = {
    additionalInfo = {btn = EventNames.CapturesManagerSelectAllActivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesManagerShareActivated] = {
    additionalInfo = {btn = EventNames.CapturesManagerShareActivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesMigratedLegacyVideoRecordActivated] = {
    additionalInfo = {btn = EventNames.CapturesMigratedLegacyVideoRecordActivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesMigratedLegacyVideoRecordDeactivated] = {
    additionalInfo = {btn = EventNames.CapturesMigratedLegacyVideoRecordDeactivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesPageOpenedInGameMenu] = {context = Contexts.Captures, eventType = EventTypes.PageLoad}
v1[EventNames.CapturesSavedToDeviceToastOpenButtonActivated] = {
    additionalInfo = {btn = EventNames.CapturesSavedToDeviceToastOpenButtonActivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesSavePermissionModalAllowPressed] = {
    additionalInfo = {btn = EventNames.CapturesSavePermissionModalAllowPressed},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesSavePermissionModalCancelPressed] = {
    additionalInfo = {btn = EventNames.CapturesSavePermissionModalCancelPressed},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesShareFromNonStandardServer] = {
    additionalInfo = {btn = EventNames.CapturesShareFromNonStandardServer},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesShareToastButtonActivated] = {
    additionalInfo = {btn = EventNames.CapturesShareToastButtonActivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesVideoShareToastButtonActivated] = {
    additionalInfo = {btn = EventNames.CapturesVideoShareToastButtonActivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesShareToastViewed] = {
    additionalInfo = {btn = EventNames.CapturesShareToastViewed},
    context = Contexts.Captures,
    eventType = EventTypes.UserSeen,
}
v1[EventNames.CapturesVideoShareToastViewed] = {
    additionalInfo = {btn = EventNames.CapturesVideoShareToastViewed},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesShowMoreInGameMenu] = {
    additionalInfo = {btn = EventNames.CapturesShowMoreInGameMenu},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesVideoCaptureDevApiStarted] = {
    additionalInfo = {btn = EventNames.CapturesVideoCaptureDevApiStarted},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesVideoCaptureDevApiEnded] = {
    additionalInfo = {btn = EventNames.CapturesVideoCaptureDevApiEnded},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturesViewToastButtonActivated] = {
    additionalInfo = {btn = EventNames.CapturesViewToastButtonActivated},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.SaveCapturesPromptVideoAccepted] = {
    additionalInfo = {btn = EventNames.SaveCapturesPromptVideoAccepted},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.SaveCapturesPromptVideoPrompted] = {
    additionalInfo = {btn = EventNames.SaveCapturesPromptVideoPrompted},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.SaveCapturesPromptVideoRejected] = {
    additionalInfo = {btn = EventNames.SaveCapturesPromptVideoRejected},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.SaveCapturesPromptAccepted] = {
    additionalInfo = {btn = EventNames.SaveCapturesPromptAccepted},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
    formatRulesForAdditionalInfo = {savedCaptures = Dash.identity, totalCaptures = Dash.identity},
}
v1[EventNames.SaveCapturesPromptRejected] = {
    additionalInfo = {btn = EventNames.SaveCapturesPromptRejected},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.SaveCapturesPromptViewed] = {
    additionalInfo = {btn = EventNames.SaveCapturesPromptViewed},
    context = Contexts.Captures,
    eventType = EventTypes.UserSeen,
}
v1[EventNames.ShareCaptureGenerateLinkFailed] = {
    additionalInfo = {btn = EventNames.ShareCaptureGenerateLinkFailed},
    context = Contexts.Captures,
    eventType = EventTypes.GenerateLinkFailed,
    formatRulesForAdditionalInfo = {httpError = Dash.identity},
}
v1[EventNames.ShareCapturePromptAccepted] = {
    additionalInfo = {btn = EventNames.ShareCapturePromptAccepted},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.ShareCapturePromptRejected] = {
    additionalInfo = {btn = EventNames.ShareCapturePromptRejected},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.ShareCapturePromptVideoAccepted] = {
    additionalInfo = {btn = EventNames.ShareCapturePromptVideoAccepted},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.ShareCapturePromptVideoPrompted] = {
    additionalInfo = {btn = EventNames.ShareCapturePromptVideoPrompted},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.ShareCapturePromptVideoRejected] = {
    additionalInfo = {btn = EventNames.ShareCapturePromptVideoRejected},
    context = Contexts.Captures,
    eventType = EventTypes.UserSeen,
}
v1[EventNames.ShareCapturePromptViewed] = {
    additionalInfo = {btn = EventNames.ShareCapturePromptViewed},
    context = Contexts.Captures,
    eventType = EventTypes.UserSeen,
}
v1[EventNames.CapturePermissionsPromptAccepted] = {
    additionalInfo = {btn = EventNames.CapturePermissionsPromptAccepted},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturePermissionsPromptRejected] = {
    additionalInfo = {btn = EventNames.CapturePermissionsPromptRejected},
    context = Contexts.Captures,
    eventType = EventTypes.ButtonClick,
}
v1[EventNames.CapturePermissionsPromptViewed] = {
    additionalInfo = {btn = EventNames.CapturePermissionsPromptViewed},
    context = Contexts.Captures,
    eventType = EventTypes.UserSeen,
}

return v1