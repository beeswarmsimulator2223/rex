-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.TopBar.SystemMenuTopBar
-- Decompile time: 2.71 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ChatTopBarBase = require(script.Parent.ChatTopBarBase)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local createSystemMenuButton = require(AppChat.Components.SelectChatMembers.createSystemMenuButton)
local Roact = require(Parent.Roact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useSignalState = (require(Parent.SignalsReact)).useSignalState

return function(a1)
    -- Line: 27
    -- upvalues: GetTopBarStore (val), useSignalState (val), useLocalization (val), createSystemMenuButton (val)
    -- upvalues: Roact (val), ChatTopBarBase (val)
    -- types: a1: table
    local screenName = a1.screenName
    local navigation = a1.navigation
    local v1 = useSignalState((GetTopBarStore(false).getScreenTopBar(screenName)))
    local systemButtonEnabled = v1.systemButtonEnabled
    local systemButtonActivated = v1.systemButtonActivated
    local u18 = useLocalization({
        networkErrorText = "Feature.Chat.Response.NetworkError",
        invalidParticipantText = "Feature.Chat.Toast.Error.InvalidUserSelected",
        cannotExpandToGroupChatActivePartyText = "Feature.Squads.Description.OneOnOneExpandedChatFeaturesActivePartyError",
        systemButtonText = v1.systemButtonText or "Feature.Chat.Action.Add",
    })

    return Roact.createElement(
        ChatTopBarBase,
        {
            screenName = screenName,
            navigation = navigation,
            renderRight = function()
                -- Line: 46
                -- upvalues: createSystemMenuButton (upval), u18 (val), systemButtonEnabled (val)
                -- upvalues: systemButtonActivated (val)
                return createSystemMenuButton({
                    localizedStrings = u18,
                    isDisabled = not systemButtonEnabled,
                    onActivated = systemButtonActivated,
                })
            end,
        }
    )
end