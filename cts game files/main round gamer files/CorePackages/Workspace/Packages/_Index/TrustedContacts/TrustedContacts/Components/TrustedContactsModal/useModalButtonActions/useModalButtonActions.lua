-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Components.TrustedContactsModal.useModalButtonActions.useModalButtonActions
-- Decompile time: 5.37 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TFActionsEnum = require(TrustedContacts.TrustedFriendActions.TFActionsEnum)
local useGetTFActionsCallbacks = require(script.Parent.useGetTFActionsCallbacks)
local FFlagTrustedFriendsLinkVPC = require(TrustedContacts.Flags.FFlagTrustedFriendsLinkVPC)

return function(a1, a2, a3, a4)
    -- Line: 25
    -- upvalues: useGetTFActionsCallbacks (val), useLocalization (val), React (val), TFActionsEnum (val)
    -- upvalues: Foundation (val), FFlagTrustedFriendsLinkVPC (val)
    -- types: a1: string, a2: string?
    local u7 = useGetTFActionsCallbacks(a1, a4)
    local u10 = useLocalization({
        cancel = "CommonUI.Controls.Action.Cancel",
        add = "Feature.Friends.Action.Add",
        addViaLink = "Feature.Friends.Button.AddViaLink",
        ok = "CommonUI.Controls.Action.OK",
        accept = "CommonUI.Controls.Action.Accept",
    })
    local v1 = {a3, u10, u7}
    local v2 = React.useMemo(
        function()
            -- Line: 44
            -- upvalues: u10 (val), u7 (val), TFActionsEnum (upval), Foundation (upval)
            -- upvalues: FFlagTrustedFriendsLinkVPC (upval)
            local v1 = {isLoading = false, text = u10.cancel, onActivated = u7.onCancelButtonPress}
            local v2 = {}
            v2[TFActionsEnum.RemoveTrustedConnection] = {{text = u10.ok, onActivated = u7.onOkButtonPress}}
            v2[TFActionsEnum.AddTrustedConnectionViaLink] = {{text = u10.addViaLink, onActivated = u7.onAddViaLinkButtonPress}, v1}
            v2[TFActionsEnum.AddTrustedFriendDoubleOptin] = {{text = u10.add, onActivated = u7.onSendTrustedConnectionRequest}, v1}
            v2[TFActionsEnum.AddTrustedFriendWithVpc] = {
                {
                    text = u10.add,
                    icon = Foundation.Enums.IconName.LockClosed,
                    onActivated = u7.onOpenVPCProloguePress,
                },
                v1,
            }
            v2[TFActionsEnum.AcceptTrustedFriendWithVpcRecipient] = {
                {
                    text = u10.accept,
                    icon = Foundation.Enums.IconName.LockClosed,
                    onActivated = u7.onOpenVPCProloguePress,
                },
                v1,
            }
            v2[TFActionsEnum.AcceptTrustedFriendViaLink] = {{text = u10.accept, onActivated = u7.onAddTrustedFriendFromLink}, v1}
            v2[TFActionsEnum.AcceptTrustedFriend] = {{text = u10.accept, onActivated = u7.onAcceptRequestReceived}, v1}
            local AcceptTrustedFriendViaLinkWithVpcRecipient = TFActionsEnum.AcceptTrustedFriendViaLinkWithVpcRecipient
            v2[AcceptTrustedFriendViaLinkWithVpcRecipient] = if not FFlagTrustedFriendsLinkVPC then
                nil
            else
                {
                    {
                        text = u10.accept,
                        icon = Foundation.Enums.IconName.LockClosed,
                        onActivated = u7.onAddTrustedFriendFromLinkWithVPC,
                    },
                    v1,
                }
            v2[TFActionsEnum.AcceptTrustedFriendInvalid] = {
                {
                    isDisabled = true,
                    text = u10.accept,
                    onActivated = function() -- Line: 104
                    end,
                },
                v1,
            }
            v2[TFActionsEnum.PendingTrustedConnection] = {
                {
                    isDisabled = true,
                    text = u10.add,
                    onActivated = function() -- Line: 112
                    end,
                },
                v1,
            }
            v2[TFActionsEnum.PendingIncomingTrustedConnection] = {
                {
                    isDisabled = true,
                    text = u10.accept,
                    onActivated = function() -- Line: 120
                    end,
                },
                v1,
            }

            return v2
        end,
        v1
    )

    if a3 then
        return v2[a3]
    end

    return nil
end