-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Analytics.DiagActionList
-- Decompile time: 0.74 ms

local EventNames = require(script.Parent.Enums.EventNames)
local v1 = {}
v1[EventNames.EditProfileBackgroundOpened] = {name = game:DefineFastString("EditProfileBackgroundOpened", "EditProfileBackgroundOpened")}
v1[EventNames.EditProfileBackgroundLoadingStage] = {
    name = game:DefineFastString("EditProfileBackgroundLoadingStage", "EditProfileBackgroundLoadingStage"),
}
v1[EventNames.BackgroundSelected] = {name = game:DefineFastString("BackgroundSelected", "BackgroundSelected")}
v1[EventNames.EditProfileBackgroundFailure] = {name = game:DefineFastString("EditProfileBackgroundFailure", "EditProfileBackgroundFailure")}

return v1