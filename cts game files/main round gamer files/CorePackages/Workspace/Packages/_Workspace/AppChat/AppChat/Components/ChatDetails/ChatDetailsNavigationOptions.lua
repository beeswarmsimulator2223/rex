-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.ChatDetailsNavigationOptions
-- Decompile time: 2.14 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local DomLocators = require(AppChat.Utils.DomLocators)
local u21 = {}

function u21.getHeaderText() -- Line: 28; upvalues: GetFFlagIsSquadEnabled (val)
    return {
        shouldLocalize = true,
        raw = if not GetFFlagIsSquadEnabled() then "Feature.Chat.Label.ChatDetails" else "Feature.Chat.Label.Details",
    }
end

function u21.getIsRooted(a1) -- Line: 35; types: a1: table?
    return a1 and a1.getParam and a1.getParam("isRooted", false) or false
end

function u21.getNavigationOptions(a1, a2)
    -- Line: 39
    -- upvalues: u21 (val), FFlagDebugAppChatEnableDomLocators (val), DomLocators (val), Cryo (val)
    -- types: a1: table?, a2: table?
    return Cryo.Dictionary.join(
        {
            backButtonEnabled = true,
            headerText = u21.getHeaderText(),
            backButtonTestId = if not FFlagDebugAppChatEnableDomLocators then
                nil
            else
                DomLocators.chatDetailsTopBarActionButton("back"),
            isRoot = u21.getIsRooted(a1 and a1.navigation),
        },
        a2 or {}
    )
end

function u21.getTopBarConfig(a1) -- Line: 55; upvalues: u21 (val); types: a1: table?
    return {
        backButtonEnabled = true,
        headerText = u21.getHeaderText(),
        isRoot = u21.getIsRooted(a1),
    }
end

return u21