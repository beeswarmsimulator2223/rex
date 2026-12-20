-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SetAlias.SetAlias.Analytics.DiagActionList
-- Decompile time: 1.03 ms

local EventNames = require(script.Parent.Enums.EventNames)
local v1 = {}
v1[EventNames.CustomizeNameModalOpened] = {name = game:DefineFastString("CustomizeNameModalOpened", "CustomizeNameModalOpened")}
v1[EventNames.CustomizeNameClearedInput] = {name = game:DefineFastString("CustomizeNameClearedInput", "CustomizeNameClearedInput")}
v1[EventNames.CustomizeNameMaximumCharLimitTyped] = {
    name = game:DefineFastString("CustomizeNameMaximumCharLimitTyped", "CustomizeNameMaximumCharLimitTyped"),
}
v1[EventNames.CustomizeNameModalClosed] = {name = game:DefineFastString("CustomizeNameModalClosed", "CustomizeNameModalClosed")}
v1[EventNames.CustomizeNameSaved] = {name = game:DefineFastString("CustomizeNameSaved", "CustomizeNameSaved")}
v1[EventNames.CustomizeNameSaveAttemptInvalidInput] = {
    name = game:DefineFastString("CustomizeNameSaveAttemptInvalidInput", "CustomizeNameSaveAttemptInvalidInput"),
}

return v1