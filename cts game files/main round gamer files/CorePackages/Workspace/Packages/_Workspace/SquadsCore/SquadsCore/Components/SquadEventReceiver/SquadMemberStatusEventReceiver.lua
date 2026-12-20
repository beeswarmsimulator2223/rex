-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadEventReceiver.SquadMemberStatusEventReceiver
-- Decompile time: 10.15 ms

local Parent = script:FindFirstAncestor("SquadsCore").Parent
local GuiService = game:GetService("GuiService")
local Cryo = require(Parent.Cryo)
local getStandardSizeAvatarHeadShotRbxthumb = require(Parent.UserLib).Utils.getStandardSizeAvatarHeadShotRbxthumb
local React = require(Parent.React)
local RoduxSquads = require(Parent.RoduxSquads)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UserProfileStore = require(Parent.UserProfiles).Stores.UserProfileStore
local useSelector = (require(Parent.RoactUtils)).Hooks.RoactRodux.useSelector
local useCurrentSquadSelector = RoduxSquads.Hooks.useCurrentSquadSelector

return function()
    -- Line: 18
    -- upvalues: useCurrentSquadSelector (val), useLocalUserId (val), React (val), useLocalization (val)
    -- upvalues: useSelector (val), Cryo (val), GuiService (val), getStandardSizeAvatarHeadShotRbxthumb (val)
    -- upvalues: UserProfileStore (val)
    local u1 = useCurrentSquadSelector()
    local u3 = useLocalUserId()
    local u7 = React.useRef(nil)
    local u10 = useLocalization({
        friendJoinedYourPartyText = "Feature.Squads.Label.FriendJoinedYourParty",
        multiplePeopleJoinedYourPartyText = "Feature.Squads.Label.MultiplePeopleJoinedYourParty",
        twoFriendsJoinedYourPartyText = "Feature.Squads.Label.TwoFriendsJoinedYourParty",
    })
    local u18 = useSelector(
        (React.useCallback(
            function(a1) -- Line: 29
                return a1.Squad.UserBlocking.isBlockedByMe
            end,
            {}
        ))
    )
    local useEffect = React.useEffect
    local v1 = {u1 and u1.members}

    useEffect(
        function()
            -- Line: 34
            -- upvalues: u1 (val), u7 (val), Cryo (upval), u3 (val), u18 (val), GuiService (upval), u10 (val)
            -- upvalues: getStandardSizeAvatarHeadShotRbxthumb (upval), UserProfileStore (upval)
            local members = if not u1 then nil else u1.members

            if u7.current and members then
                local v1
                local v2 = Cryo.List.toSet(
                    Cryo.List.map(
                        u7.current,
                        function(a1) -- Line: 39
                            return (tostring(a1.userId))
                        end
                    )
                )
                local u18_2 = {}

                for i, j in members do
                    v1 = tostring(j.userId)

                    if not v2[v1] and v1 ~= u3 and not u18[v1] then
                        table.insert(u18_2, v1)
                    end
                end

                local u30 = #u18_2

                if u30 > 0 then
                    if not (u30 > 2) then
                        (UserProfileStore.get()).fetchNamesByUserIds(
                            u18_2,
                            function(a1)
                                -- Line: 63
                                -- upvalues: u30 (val), u10 (upval), getStandardSizeAvatarHeadShotRbxthumb (upval)
                                -- upvalues: u18_2 (val), GuiService (upval)
                                local v1 = #a1.data

                                if v1 > 0 and a1.status == "success" then
                                    v1 = if u30 ~= 1 then
                                        u10.twoFriendsJoinedYourPartyText:gsub(
                                            "{(.-)}",
                                            {
                                                combinedName1 = a1.data[1].names.getCombinedName(false),
                                                combinedName2 = a1.data[2].names.getCombinedName(false),
                                            }
                                        )
                                    else
                                        u10.friendJoinedYourPartyText:gsub(
                                            "{(.-)}",
                                            {
                                                combinedName = a1.data[1].names.getCombinedName(false),
                                            }
                                        )
                                    local v2 = if u30 ~= 1 then
                                        getStandardSizeAvatarHeadShotRbxthumb(u18_2[1])
                                    else
                                        getStandardSizeAvatarHeadShotRbxthumb(u18_2[1])

                                    GuiService:SendNotification({Title = v1, Icon = v2})
                                end
                            end
                        )
                    else
                        GuiService:SendNotification({
                            Title = u10.multiplePeopleJoinedYourPartyText,
                            Icon = getStandardSizeAvatarHeadShotRbxthumb(u18_2[1]),
                        })
                    end
                end
            end

            u7.current = members
        end,
        v1
    )

    return nil
end