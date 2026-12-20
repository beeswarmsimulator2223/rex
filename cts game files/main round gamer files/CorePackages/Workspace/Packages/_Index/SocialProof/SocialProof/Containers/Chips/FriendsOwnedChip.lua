-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialProof.SocialProof.Containers.Chips.FriendsOwnedChip
-- Decompile time: 5.91 ms

local SocialProof = script:FindFirstAncestor("SocialProof")
local Parent = SocialProof.Parent
local Foundation = require(Parent.Foundation)
local Chip = Foundation.Chip
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local AppPage = require(Parent.RobloxAppEnums).AppPage
local AvatarGroupType = Foundation.Enums.AvatarGroupType
local useEntityConnectionsPagination = require(SocialProof.Hooks.useEntityConnectionsPagination)
local Enums = require(SocialProof.Common.Enums)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(SocialProof.Common.Types)

local FFlagEnableSocialProofOnItemDetailsRoactGamepadNavigation = (require(Parent.SharedFlags)).FFlagEnableSocialProofOnItemDetailsRoactGamepadNavigation

return React.forwardRef(function(a1, a2)
    -- Line: 35
    -- upvalues: useDispatch (val), useEntityConnectionsPagination (val), Enums (val), React (val), AppPage (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val), useLocalization (val)
    -- upvalues: FFlagEnableSocialProofOnItemDetailsRoactGamepadNavigation (val), Chip (val), AvatarGroupType (val)
    local fromProfile = a1.fromProfile
    local itemId = a1.itemId
    local itemType = a1.itemType
    local u6 = useDispatch()
    local v1 = useEntityConnectionsPagination({
        entityId = itemId,
        entityType = itemType,
        connectionType = Enums.ConnectionType.Friend,
    })
    local userIds = v1.userIds or {}
    local v2 = {table.unpack(userIds, 1, (math.min(2, #userIds)))}
    local u27 = v1.totalConnections or 0
    local v3 = {u6, itemId, itemType, fromProfile}
    local v4 = React.useCallback(
        function()
            -- Line: 57
            -- upvalues: AppPage (upval), itemId (val), itemType (val), fromProfile (val)
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u6 (val), NavigateDown (upval)
            local v1 = {
                name = AppPage.FriendsOwnedUserList,
                extraProps = {
                    entityId = itemId,
                    entityType = itemType,
                    source = if not fromProfile then "marketplace" else "profile",
                },
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u6(NavigateDown(v1))
        end,
        v3
    )
    local v5 = useLocalization({
        singleConnectionOwns = "Feature.Friends.Label.FriendOwns",
        connectionsOwn = {"Feature.Friends.Label.FriendsOwn", numberOfConnections = u27},
    })
    local singleConnectionOwns = if u27 ~= 1 then v5.connectionsOwn else v5.singleConnectionOwns

    if FFlagEnableSocialProofOnItemDetailsRoactGamepadNavigation then
        local useEffect = React.useEffect
        local v6 = {u27, a1.chipIsRenderedCallback}

        useEffect(
            function() -- Line: 86; upvalues: u27 (val), a1 (val)
                if u27 > 0 and a1.chipIsRenderedCallback then
                    a1.chipIsRenderedCallback(true)
                end
            end,
            v6
        )
    end

    if u27 == 0 then
        return nil
    end

    return React.createElement(
        Chip,
        {
            LayoutOrder = a1.layoutOrder or 0,
            text = singleConnectionOwns,
            onActivated = v4,
            leading = {
                type = "AvatarGroup",
                props = {max = 2, avatars = v2, type = AvatarGroupType.Stacked},
            },
            ref = a2,
            NextSelectionUp = a1.NextSelectionUp,
            NextSelectionDown = a1.NextSelectionDown,
            NextSelectionRight = a1.NextSelectionRight,
            NextSelectionLeft = a1.NextSelectionLeft,
        }
    )
end)