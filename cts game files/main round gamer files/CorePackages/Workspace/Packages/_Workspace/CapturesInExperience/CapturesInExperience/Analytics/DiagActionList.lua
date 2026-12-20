-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Analytics.DiagActionList
-- Decompile time: 2.99 ms

local EventNames = require(script.Parent.EventNames)
local v1 = {}
v1[EventNames.CapturesActivatedInGameMenu] = {name = game:DefineFastString("CapturesActivatedInGameMenu", "CapturesActivatedInGameMenu")}
v1[EventNames.CapturesCarouselOpened] = {name = game:DefineFastString("CapturesCarouselOpened", "CapturesCarouselOpened")}
v1[EventNames.CapturesDeactivatedInGameMenu] = {name = game:DefineFastString("CapturesDeactivatedInGameMenu", "CapturesDeactivatedInGameMenu")}
v1[EventNames.CapturesEntrypointActivated] = {name = game:DefineFastString("CapturesEntrypointActivated", "CapturesEntrypointActivated")}
v1[EventNames.CapturesPageOpenedInGameMenu] = {name = game:DefineFastString("CapturesPageOpenedInGameMenu", "CapturesPageOpenedInGameMenu")}
v1[EventNames.CapturesShareFromNonStandardServer] = {
    name = game:DefineFastString("CapturesShareToastButtonActivated", "CapturesShareToastButtonActivated"),
}
v1[EventNames.CapturesShareToastButtonActivated] = {
    name = game:DefineFastString("CapturesShareToastButtonActivated", "CapturesShareToastButtonActivated"),
}
v1[EventNames.ShareCaptureGenerateLinkFailed] = {name = game:DefineFastString("ShareCaptureGenerateLinkFailed", "ShareCaptureGenerateLinkFailed")}
v1[EventNames.ShareCapturePromptAccepted] = {name = game:DefineFastString("ShareCapturePromptAccepted", "ShareCapturePromptAccepted")}
v1[EventNames.ShareCapturePromptRejected] = {name = game:DefineFastString("ShareCapturePromptRejected", "ShareCapturePromptRejected")}

return v1