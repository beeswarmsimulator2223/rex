-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.AddPrivateServerMemberConfirmation.useAddPrivateServerMemberConfirmationViewModel
-- Decompile time: 6.32 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local React = require(Parent.React)
local UserProfiles = require(Parent.UserProfiles)
local u20 = (require(Parent.Loggers)).Logger:new(script.Name)

require(GameInvite.Stores.createVipServerFriendsAllowedStore)

local getVipServerFriendsAllowedStore = require(GameInvite.Stores.getVipServerFriendsAllowedStore)

return function(a1)
    -- Line: 29
    -- upvalues: getVipServerFriendsAllowedStore (val), UserProfiles (val), React (val), u20 (val)
    -- types: a1: table
    local u3 = getVipServerFriendsAllowedStore(false)
    local vipServerId = a1.vipServerId
    local userId = a1.userId
    local onAdded = a1.onAdded
    local onClose = a1.onClose
    local v1 = UserProfiles.Hooks.useUserProfilesFetch({
        userIds = {userId},
        query = UserProfiles.Queries.userProfilesCombinedNameAndUsernameByUserIds,
    })
    local v2, u22 = React.useState(false)
    local v3, u27 = React.useState(false)
    local u31 = React.useRef(false)
    local u35 = React.useRef(true)

    React.useEffect(
        function() -- Line: 46; upvalues: u35 (val)
            return function() -- Line: 47; upvalues: u35 (upval)
                u35.current = false
            end
        end,
        {}
    )

    local v4 = {u3, vipServerId, userId, onAdded}
    local v5 = React.useCallback(
        function()
            -- Line: 52
            -- upvalues: u31 (val), u22 (val), u27 (val), u3 (val), vipServerId (val), userId (val), onAdded (val)
            -- upvalues: u20 (upval), u35 (val)
            if u31.current then
                return
            end

            u31.current = true
            u22(true)
            u27(false)

            ;(u3.addMember(vipServerId, (tonumber(userId)))):andThen(
                onAdded,
                function(a1) -- Line: 59; upvalues: u20 (upval), u31 (upval), u35 (upval), u27 (upval), u22 (upval)
                    u20:warning((("Failed to add VIP server member: %*"):format(a1.errorMessage or a1)))

                    u31.current = false

                    if u35.current then
                        u27(true)
                        u22(false)
                    end
                end
            )
        end,
        v4
    )
    local v6 = {onClose}
    local v7 = React.useCallback(
        function() -- Line: 69; upvalues: u31 (val), onClose (val)
            if not u31.current then
                onClose()
            end
        end,
        v6
    )

    if v1.loading then
        return nil
    end

    return {
        displayName = if not v1.data then
            nil
        else
            UserProfiles.Selectors.getCombinedNameFromId(v1.data, userId),
        isAdding = v2,
        hasAddFailed = v3,
        onConfirm = v5,
        onCancel = v7,
    }
end