-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Components.TrustedFriendsVPCPrologue.TrustedFriendsVPCPrologue
-- Decompile time: 12.26 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local Analytics = require(script.Parent.Parent.Parent.Analytics)
local useTCAnalytics = Analytics.useTCAnalytics
local EventNames = Analytics.EventNames
local Contexts = require(Parent.SocialLuaAnalytics).Analytics.Enums.Contexts
local FStringConnectionGraphCoreAmpNameSpace = require(Parent.SharedFlags).FStringConnectionGraphCoreAmpNameSpace
local FFlagTCUpdateProfileCTAButton = require(Parent.SharedFlags).FFlagTCUpdateProfileCTAButton

require(TrustedContacts.Common.Types)

local function TrustedFriendsVPCPrologue(a1)
    -- Line: 32
    -- upvalues: useLocalization (val), useTCAnalytics (val), React (val), EventNames (val)
    -- upvalues: FFlagTCUpdateProfileCTAButton (val), Contexts (val), FStringConnectionGraphCoreAmpNameSpace (val)
    -- upvalues: Dialog (val), DialogSize (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = useLocalization({
        cancel = "CommonUI.Controls.Action.Cancel",
        ask = "Feature.Friends.Label.Ask",
        askYourParent = "Feature.Friends.Label.AskYourParent",
        vpcRequired = "Feature.Friends.Label.AddFriendVPC",
    })
    local fireAnalyticsEvent = useTCAnalytics({friendId = a1.userId}).fireAnalyticsEvent
    local useCallback = React.useCallback
    local v2 = {a1.externalNavigation}
    local u14 = useCallback(
        function() -- Line: 44; upvalues: a1 (val)
            a1.externalNavigation.closeModal()
        end,
        v2
    )
    local v3 = {u14, fireAnalyticsEvent}
    local v4 = React.useCallback(
        function() -- Line: 48; upvalues: fireAnalyticsEvent (val), EventNames (upval), u14 (val)
            fireAnalyticsEvent(EventNames.TrustedFriendsVPCCancelClicked)
            u14()
        end,
        v3
    )
    local useCallback_3 = React.useCallback
    local v5 = {if not FFlagTCUpdateProfileCTAButton then nil else a1.completionCallback}
    local u33 = useCallback_3(
        function(a1_2, a2) -- Line: 53; upvalues: FFlagTCUpdateProfileCTAButton (upval), a1 (val)
            if FFlagTCUpdateProfileCTAButton and a1.completionCallback then
                a1.completionCallback()
            end
        end,
        v5
    )

    return React.createElement(
        Dialog.Root,
        {size = DialogSize.Small},
        {
            Title = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v1.askYourParent}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    Text = React.createElement(
                        Dialog.Text,
                        {Text = v1.vpcRequired}
                    ),
                }
            ),
            Buttons = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = v1.ask,
                            variant = ButtonVariant.Emphasis,
                            onActivated = React.useCallback(
                                function()
                                    -- Line: 62
                                    -- upvalues: fireAnalyticsEvent (val), EventNames (upval), u14 (val), a1 (val)
                                    -- upvalues: u33 (val), Contexts (upval)
                                    -- upvalues: FStringConnectionGraphCoreAmpNameSpace (upval)
                                    fireAnalyticsEvent(EventNames.TrustedFriendsVPCAskClicked)
                                    u14()

                                    a1.externalNavigation.openAmpWizard({
                                        featureName = "TriggerTrustedFriendVPCRecourse",
                                        completionCallback = u33,
                                        recourseData = {targetUserId = a1.userId},
                                        entryPointEventCtx = Contexts.TrustedFriendsVPCPrologue,
                                        extraParameters = {
                                            {
                                                name = "targetUser",
                                                type = "UserId",
                                                value = a1.userId,
                                            },
                                        },
                                        nameSpace = FStringConnectionGraphCoreAmpNameSpace,
                                    })
                                end,
                                {
                                    fireAnalyticsEvent,
                                    u14,
                                    a1.externalNavigation,
                                    a1.userId,
                                    u33,
                                }
                            ),
                        },
                        {
                            text = v1.cancel,
                            variant = ButtonVariant.Standard,
                            onActivated = v4,
                        },
                    },
                }
            ),
        }
    )
end

return {
    Screen = function(a1) -- Line: 112; upvalues: React (val), TrustedFriendsVPCPrologue (val); types: a1: table
        return React.createElement(
            TrustedFriendsVPCPrologue,
            {
                userId = a1.navigation.getParam("userId"),
                completionCallback = a1.navigation.getParam("completionCallback"),
                externalNavigation = a1.screenProps.externalNavigation,
            }
        )
    end,
}