-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.useExperienceShareFlow
-- Decompile time: 8.48 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Logger = require(Parent.Loggers).Logger
local UniverseConfiguration = require(Parent.DataHydration.UniverseConfiguration)
local GameConfigurationLabels = require(BuildExperience.utils.GameConfigurationLabels)
local useSharePublishedExperience = (require(BuildExperience.utils.sharePublishedExperience)).useSharePublishedExperience
local sharePrivateExperience = require(BuildExperience.utils.sharePrivateExperience)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildExperiencePrivateInvites = require(BuildExperience.Flags.FFlagBuildExperiencePrivateInvites)
local PrivacyType = UniverseConfiguration.PrivacyType
local u47 = Signals.createSignal(nil)

return function(a1, a2)
    -- Line: 57
    -- upvalues: useSharePublishedExperience (val), React (val), u47 (val), UniverseConfiguration (val)
    -- upvalues: SignalsReact (val), GameConfigurationLabels (val), PrivacyType (val)
    -- upvalues: FFlagBuildExperiencePrivateInvites (val), sendBuildExperienceEvent (val), sharePrivateExperience (val)
    -- upvalues: Logger (val)
    -- types: a1: number?, a2: number?
    local u4 = useSharePublishedExperience(a1)
    local v1 = {a1}
    local u14 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 59; upvalues: a1 (val), u47 (upval), UniverseConfiguration (upval)
                if a1 == nil then
                    return u47
                end

                return UniverseConfiguration.getUniverseConfigurationStore().getAndFetchSummary(a1).data
            end,
            v1
        ))
    )
    local none_2, none = React.useState("none")
    local v2, u24 = React.useState(false)
    local v3 = React.useCallback(
        function() -- Line: 75; upvalues: u24 (val), none (val)
            u24(false)
            none("none")
        end,
        {}
    )
    local v4 = {a2, u4}
    local u36 = React.useCallback(
        function() -- Line: 80; upvalues: a2 (val), u4 (val)
            if a2 ~= nil then
                u4(a2)
            end
        end,
        v4
    )
    local v5 = {u14}
    local u42 = React.useMemo(
        function() -- Line: 89; upvalues: GameConfigurationLabels (upval), u14 (val)
            return GameConfigurationLabels.getAudience(u14)
        end,
        v5
    )
    local v6 = {u42, u36, a1}
    v4 = React.useCallback(
        function()
            -- Line: 95
            -- upvalues: u42 (val), PrivacyType (upval), FFlagBuildExperiencePrivateInvites (upval), none (val)
            -- upvalues: a1 (val), sendBuildExperienceEvent (upval), u36 (val)
            if u42 == PrivacyType.Private then
                if FFlagBuildExperiencePrivateInvites then
                    none("playtesters")

                    if a1 ~= nil then
                        sendBuildExperienceEvent(
                            "PLAYTEST_SHARE_DIALOG_IMPRESSION",
                            {universeId = a1}
                        )
                        return
                    end
                end

                return
            end

            if u42 == PrivacyType.FriendsOnly then
                none("friends")
                return
            end

            if u42 == PrivacyType.Public then
                u36()
            end
        end,
        v6
    )
    local v7 = {u36}
    local v8 = {a1}

    return {
        onShare = v4,
        audience = u42,
        activeDialog = none_2,
        hasShareError = v2,
        onCancelDialog = v3,
        onConfirmFriends = React.useCallback(
            function() -- Line: 115; upvalues: none (val), u36 (val)
                none("none")
                u36()
            end,
            v7
        ),
        onConfirmPlaytesters = React.useCallback(
            function()
                -- Line: 120
                -- upvalues: a1 (val), sendBuildExperienceEvent (upval), u24 (val), sharePrivateExperience (upval)
                -- upvalues: none (val), Logger (upval)
                if a1 == nil then
                    return
                end

                sendBuildExperienceEvent(
                    "PLAYTEST_SHARE_CLICK",
                    {universeId = a1},
                    {source = "playtesters_dialog"}
                )

                u24(false)

                ;((sharePrivateExperience(a1)):andThen(function() -- Line: 132; upvalues: none (upval)
                    none("none")
                end)):catch(function(a1_2) -- Line: 135; upvalues: Logger (upval), a1 (upval), u24 (upval)
                    Logger:warning("useExperienceShareFlow: private share failed for universe {}: {}", a1, a1_2)
                    u24(true)
                end)
            end,
            v8
        ),
    }
end