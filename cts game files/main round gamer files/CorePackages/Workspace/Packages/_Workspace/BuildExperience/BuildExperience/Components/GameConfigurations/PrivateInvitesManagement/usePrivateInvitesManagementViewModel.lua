-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.GameConfigurations.PrivateInvitesManagement.usePrivateInvitesManagementViewModel
-- Decompile time: 7.56 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local getPrivatePlaytestersStore = require(Parent.DataHydration.PrivatePlaytesters).getPrivatePlaytestersStore
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local useBuildPageImpression = require(BuildExperience.Telemetry.useBuildPageImpression)
local FFlagBuildExperiencePageImpressions = require(BuildExperience.Flags.FFlagBuildExperiencePageImpressions)

require(script.Parent.PrivateInvitesManagementView)

return function(a1)
    -- Line: 28
    -- upvalues: getPrivatePlaytestersStore (val), React (val), SignalsReact (val), useLocalization (val)
    -- upvalues: LocalizationStrings (val), sendBuildExperienceEvent (val), FFlagBuildExperiencePageImpressions (val)
    -- upvalues: useBuildPageImpression (val)
    -- types: a1: table
    local u3 = getPrivatePlaytestersStore(false)
    local useMemo = React.useMemo
    local v1 = {u3, a1.universeId}
    local v2 = SignalsReact.useSignalState(
        (useMemo(
            function() -- Line: 30; upvalues: u3 (val), a1 (val)
                return u3.getAndFetchInvitedPlayers(a1.universeId)
            end,
            v1
        )).players
    )
    v1 = #v2
    local MAX_INVITES = u3.MAX_INVITES
    local v3 = useLocalization({
        count = {LocalizationStrings.PRIVATE_INVITES_COUNT, COUNT = v1, MAX_INVITES = MAX_INVITES},
        inviteButton = LocalizationStrings.PRIVATE_INVITES_INVITE_BUTTON,
        subtitle = {LocalizationStrings.PRIVATE_INVITES_SUBTITLE, MAX_INVITES = MAX_INVITES},
        title = LocalizationStrings.PRIVATE_INVITES_TITLE,
    })
    local inviteButton = v3.inviteButton
    local count = v3.count
    local subtitle = v3.subtitle
    local title = v3.title
    local universeId = a1.universeId
    local u38 = React.useRef(false)
    local v4 = {universeId}

    React.useEffect(
        function() -- Line: 57; upvalues: u38 (val), sendBuildExperienceEvent (upval), universeId (val)
            if u38.current then
                return
            end

            u38.current = true
            sendBuildExperienceEvent(
                "PLAYTEST_MANAGEMENT_IMPRESSION",
                {universeId = universeId}
            )
        end,
        v4
    )

    if FFlagBuildExperiencePageImpressions then
        useBuildPageImpression(
            "invite-management",
            {universeId = universeId}
        )
    end

    local v5, u54 = React.useState({})
    local v6 = {u3, universeId}
    v4 = React.useCallback(
        function(a1)
            -- Line: 70
            -- upvalues: u54 (val), u3 (val), universeId (val), sendBuildExperienceEvent (upval)
            -- types: a1: number
            u54(function(a1_2) -- Line: 71; upvalues: a1 (val)
                local v1 = table.clone(a1_2)
                v1[a1] = true

                return v1
            end)

            ;((u3.removeInvite(universeId, a1)):andThen(function()
                -- Line: 78
                -- upvalues: sendBuildExperienceEvent (upval), universeId (upval)
                sendBuildExperienceEvent(
                    "PLAYTESTER_REMOVED",
                    {universeId = universeId}
                )
            end)):finally(function() -- Line: 81; upvalues: u54 (upval), a1 (val)
                u54(function(a1_2) -- Line: 82; upvalues: a1 (upval)
                    local v1 = table.clone(a1_2)
                    v1[a1] = nil

                    return v1
                end)
            end)
        end,
        v6
    )
    local useCallback_2 = React.useCallback
    local v7 = {universeId, a1.onOpenInvitePicker}
    local v8 = useCallback_2(
        function() -- Line: 90; upvalues: sendBuildExperienceEvent (upval), universeId (val), a1 (val)
            sendBuildExperienceEvent(
                "ADD_TO_PLAYTEST_CLICK",
                {universeId = universeId},
                {source = "management_page"}
            )

            a1.onOpenInvitePicker()
        end,
        v7
    )

    return {
        title = title,
        countText = count,
        subtitle = subtitle,
        inviteButtonText = inviteButton,
        userIds = v2,
        removingUserIds = v5,
        onRemove = v4,
        isInviteDisabled = MAX_INVITES <= v1,
        onOpenInvitePicker = v8,
        layoutOrder = a1.layoutOrder,
        testId = a1.testId,
    }
end