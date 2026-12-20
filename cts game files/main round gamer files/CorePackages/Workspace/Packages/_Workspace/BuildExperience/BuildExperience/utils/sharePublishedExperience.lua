-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.sharePublishedExperience
-- Decompile time: 6.21 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local UniversalShareSheet = require(Parent.ShareSheet).UniversalShareSheet
local SharedFlags = require(Parent.SharedFlags)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local createExperienceShareLink = require(BuildExperience.utils.createExperienceShareLink)
local FFlagEnableShareSheet = SharedFlags.FFlagEnableShareSheet
local isSubjectToDesktopPolicies = SharedFlags.isSubjectToDesktopPolicies
local DataHydration = if not FFlagEnableShareSheet then nil else require(Parent.DataHydration)
local Signals = if not FFlagEnableShareSheet then nil else require(Parent.Signals)
local SignalsReact = if not FFlagEnableShareSheet then nil else require(Parent.SignalsReact)

local function formatSuccessSnackbarText(a1) -- Line: 30; upvalues: LocalizationStrings (val); types: a1: table
    local v1 = a1[1]
    return LocalizationStrings.formatGameSharedWithTarget(if not v1 then "" else v1.displayName)
end

local function sharePublishedExperience(a1, a2)
    -- Line: 35
    -- upvalues: FFlagEnableShareSheet (val), UniversalShareSheet (val), formatSuccessSnackbarText (val)
    -- upvalues: LocalizationStrings (val), isSubjectToDesktopPolicies (val), default (val)
    -- types: a1: number, a2: string?
    local v1 = ("https://www.roblox.com/games/%*"):format(a1)

    if FFlagEnableShareSheet then
        UniversalShareSheet.show({
            context = "BuildExperienceGameShare",
            telemetryId = tostring(a1),
            formatSuccessSnackbarText = formatSuccessSnackbarText,
            messagePlaceholder = if not a2 then nil else LocalizationStrings.formatShareExperience(a2),
            url = v1,
        })
        return nil
    end

    if isSubjectToDesktopPolicies() then
        default:setClipboardText({context = "BuildExperienceGameShare", text = v1})
        return {copiedToClipboard = true, url = v1}
    end

    default:shareUrl({context = "BuildExperienceGameShare", url = v1})

    return {copiedToClipboard = false, url = v1}
end

local v1 = if not FFlagEnableShareSheet then
    function() -- Line: 142; upvalues: React (val), sharePublishedExperience (val)
        return React.useCallback(
            function(a1) -- Line: 143; upvalues: sharePublishedExperience (upval); types: a1: number
                sharePublishedExperience(a1, nil)
            end,
            {}
        )
    end
else
    function(a1)
        -- Line: 77
        -- upvalues: React (val), Signals (val), DataHydration (val), SignalsReact (val), Localization (val)
        -- upvalues: LocalizationStrings (val), UniversalShareSheet (val), createExperienceShareLink (val)
        -- types: a1: number?
        local u4 = if not a1 then nil else tostring(a1)
        local v1 = {u4}
        local v2 = SignalsReact.useSignalState(
            (React.useMemo(
                function() -- Line: 79; upvalues: Signals (upval), u4 (val), DataHydration (upval)
                    return Signals.createComputed(function(a1)
                        -- Line: 80
                        -- upvalues: u4 (upval), DataHydration (upval)
                        if u4 == nil then
                            return nil
                        end

                        return DataHydration.Game.getGameInfoStore(a1).getAndFetchGameInfo(u4).data(a1)
                    end)
                end,
                v1
            ))
        )
        local name = if not v2 then
            nil
        else
            if v2.isUnavailable then nil else if v2.name == "" then nil else v2.name
        local u34 = Localization.Hooks.useLocalization({
            gameShared = LocalizationStrings.SHARE_GAME_SHARED,
            messagePlaceholder = if name == nil then nil else {LocalizationStrings.SHARE_EXPERIENCE, EXPERIENCE_NAME = name},
        })
        local u39 = React.useContext(Localization.LocalizationRoactContext)
        local useCallback = React.useCallback
        local v3 = {u34.gameShared, u39}
        local u46 = useCallback(
            function(a1) -- Line: 106; upvalues: u34 (val), u39 (val), LocalizationStrings (upval); types: a1: table
                local v1 = a1[1]

                if v1 ~= nil and v1.displayName ~= "" then
                    return u39:Format(
                        LocalizationStrings.SHARE_GAME_SHARED_WITH_TARGET,
                        {DISPLAY_NAME = v1.displayName}
                    )
                end

                return u34.gameShared
            end,
            v3
        )
        local messagePlaceholder = u34.messagePlaceholder

        return React.useCallback(
            function(a1_2)
                -- Line: 119
                -- upvalues: UniversalShareSheet (upval), u46 (val), messagePlaceholder (val), a1 (val)
                -- upvalues: createExperienceShareLink (upval)
                -- types: a1_2: number
                local function showShareSheet(a1)
                    -- Line: 120
                    -- upvalues: UniversalShareSheet (upval), a1_2 (val), u46 (upval), messagePlaceholder (upval)
                    -- types: a1: string?
                    UniversalShareSheet.show({
                        context = "BuildExperienceGameShare",
                        recipientSource = UniversalShareSheet.RecipientSource.OneToOneFriends,
                        telemetryId = tostring(a1_2),
                        formatSuccessSnackbarText = u46,
                        messagePlaceholder = messagePlaceholder,
                        url = a1 or ("https://www.roblox.com/games/%*"):format(a1_2),
                    })
                end

                if a1 ~= nil then
                    (createExperienceShareLink(a1, false)):andThen(
                        showShareSheet,
                        function() -- Line: 133; upvalues: showShareSheet (val)
                            showShareSheet(nil)
                        end
                    )
                    return
                end

                showShareSheet(nil)
            end,
            {u46, messagePlaceholder, a1}
        )
    end

return {
    getGameShareUrl = function(a1) -- Line: 26; types: a1: number
        return (("https://www.roblox.com/games/%*"):format(a1))
    end,
    sharePublishedExperience = sharePublishedExperience,
    useSharePublishedExperience = v1,
}