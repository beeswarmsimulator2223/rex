-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Components.TrustedContactsModal.useModalTexts
-- Decompile time: 3.18 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TrustedConnectionStatus = (require(TrustedContacts.Enums)).TrustedConnectionStatus

return function(a1)
    -- Line: 14
    -- upvalues: useLocalization (val), React (val), TrustedConnectionStatus (val)
    -- types: a1: string?
    local u3 = useLocalization({
        addTFHeader = "Feature.Friends.TrustedFriend.Label.AddTrustedFriend",
        addTFBody = "Feature.Friends.Description.DoMoreWithTrustedFriends",
        acceptTFHeader = "Feature.Friends.TrustedFriend.AddBack.Header",
        acceptTFBody = "Feature.Friends.Description.TrustedFriendsRequestModalBody",
        newTFHeader = "Feature.Friends.TrustedFriend.Info.Modal.Header",
        newTFBody = "Feature.Friends.Description.YouCanDoMoreWithTrustedFriends",
    })
    local v1 = {u3}
    local v2 = React.useMemo(
        function() -- Line: 24; upvalues: TrustedConnectionStatus (upval), u3 (val)
            local v1 = {}
            v1[TrustedConnectionStatus.Friends] = {header = u3.addTFHeader, description = u3.addTFBody}
            v1[TrustedConnectionStatus.RequestReceived] = {header = u3.acceptTFHeader, description = u3.acceptTFBody}
            v1[TrustedConnectionStatus.TrustedFriends] = {header = u3.newTFHeader, description = u3.newTFBody}

            return v1
        end,
        v1
    )
    local v3 = if not a1 then nil else v2[a1]

    return {
        header = if not v3 then "" else v3.header,
        description = if not v3 then "" else v3.description,
    }
end