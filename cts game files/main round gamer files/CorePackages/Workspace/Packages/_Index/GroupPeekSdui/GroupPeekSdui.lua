-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupPeekSdui.GroupPeekSdui
-- Decompile time: 0.53 ms

local GroupPeekSduiConstants = require(script.GroupPeekSduiConstants)
return {
    ["jest.config"] = script["jest.config"],
    fetchGroupPeekPage = require(script.fetchGroupPeekPage),
    registerGroupAnnouncementActions = require(script.registerGroupAnnouncementActions),
    AppPage = GroupPeekSduiConstants.AppPage,
    Identifiers = GroupPeekSduiConstants.Identifiers,
    getConfigKey = GroupPeekSduiConstants.getConfigKey,
}