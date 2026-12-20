-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.LegacyPlayButton
-- Decompile time: 19.04 ms

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local Roact = require(Parent.Roact)
local React = require(Parent.React)
local t = require(Parent.t)
local PlayButtonStates = require(script.Parent.PlayButtonStates)
local UIBlox = require(Parent.UIBlox)
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local ComboButton = UIBlox.App.Button.ComboButton
local withLocalization = require(Parent.Localization).withLocalization
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local FFlagLuaAppPlayButtonLoadingPrimary = require(Parent.SharedFlags).FFlagLuaAppPlayButtonLoadingPrimary
local GetFFlagUIBloxUseFoundationButton = require(Parent.SharedFlags).UIBlox.GetFFlagUIBloxUseFoundationButton
local FFlagLuaAppPlayButtonOptOutFoundationButton = require(Parent.SharedFlags).FFlagLuaAppPlayButtonOptOutFoundationButton
local FFlagLuaAppPlayLoadingClickTelemetryMobile = require(Parent.SharedFlags).FFlagLuaAppPlayLoadingClickTelemetryMobile
local FFlagLuaAppTextOnlyPlayButton = require(Parent.SharedFlags).FFlagLuaAppTextOnlyPlayButton
local FFlagLuaAppIconTextPlayButton = require(Parent.SharedFlags).FFlagLuaAppIconTextPlayButton
local FFlagLuaAppUpdatePlayButtonText = require(Parent.SharedFlags).FFlagLuaAppUpdatePlayButtonText
local FFlagLuaAppPlayButtonPrivatePT = require(Parent.SharedFlags).FFlagLuaAppPlayButtonPrivatePT
local FFlagEnableGameJoinEarlyAccess = require(Parent.SharedFlags).FFlagEnableGameJoinEarlyAccess
local Images = UIBlox.App.ImageSet.Images
local u81 = Images["icons/common/play"]
local u82 = Images["icons/status/unavailable"]
local u83 = Images["icons/common/robux"]
local u84 = Images["icons/actions/truncationCollapse"]
local v1 = Roact.PureComponent:extend("PlayButton")
v1.validateProps = t.strictInterface({
    price = t.number,
    localizedFiatPrice = t.string,
    playButtonState = t.string,
    onPlayButtonActivated = t.callback,
    onPlaySquadButtonActivated = if not GetFFlagIsSquadEnabled() then nil else t.callback,
    Size = t.optional(t.UDim2),
    LayoutOrder = t.optional(t.number),
    testId = t.optional(t.string),
})

function v1:renderWithLocalization(a2)
    -- Line: 47
    -- upvalues: GetFFlagIsSquadEnabled (val), PlayButtonStates (val), FFlagLuaAppPlayButtonLoadingPrimary (val)
    -- upvalues: ButtonType (val), FFlagLuaAppTextOnlyPlayButton (val), FFlagLuaAppIconTextPlayButton (val)
    -- upvalues: FFlagLuaAppUpdatePlayButtonText (val), u81 (val), u83 (val), FFlagLuaAppPlayButtonPrivatePT (val)
    -- upvalues: u82 (val), FFlagEnableGameJoinEarlyAccess (val), Roact (val), ComboButton (val), u84 (val)
    -- upvalues: Button (val), FFlagLuaAppPlayLoadingClickTelemetryMobile (val), React (val)
    -- upvalues: GetFFlagUIBloxUseFoundationButton (val), FFlagLuaAppPlayButtonOptOutFoundationButton (val)
    local Size = self.props.Size
    local LayoutOrder = self.props.LayoutOrder
    local price = self.props.price
    local playButtonState = self.props.playButtonState
    local onPlayButtonActivated = self.props.onPlayButtonActivated
    local onPlaySquadButtonActivated = self.props.onPlaySquadButtonActivated
    local v1 = false
    local v2 = false
    local v3 = if not GetFFlagIsSquadEnabled() then nil else false
    local v4 = if not GetFFlagIsSquadEnabled() then nil else false
    local PrimaryContextual = nil
    local v5 = nil
    local play = nil

    if playButtonState == PlayButtonStates.Loading then
        PrimaryContextual = if not FFlagLuaAppPlayButtonLoadingPrimary then
            ButtonType.Secondary
        else
            ButtonType.PrimaryContextual
        v1 = true
    elseif playButtonState == PlayButtonStates.Playable then
        PrimaryContextual = ButtonType.PrimaryContextual

        if FFlagLuaAppTextOnlyPlayButton or FFlagLuaAppIconTextPlayButton then
            play = if not FFlagLuaAppUpdatePlayButtonText then a2.join else a2.play
        end

        if not FFlagLuaAppTextOnlyPlayButton then
            v5 = u81
        end
    elseif not GetFFlagIsSquadEnabled() then
        if not GetFFlagIsSquadEnabled() then
            if playButtonState == PlayButtonStates.PaidAccess then
                PrimaryContextual = ButtonType.PrimaryContextual
                v5 = u83
                play = tostring(price)
            elseif playButtonState == PlayButtonStates.FiatPaidAccess then
                PrimaryContextual = ButtonType.PrimaryContextual
                play = self.props.localizedFiatPrice
            elseif playButtonState == PlayButtonStates.DemoMode then
                PrimaryContextual = ButtonType.PrimarySystem
                play = a2.playDemo
            elseif not FFlagLuaAppPlayButtonPrivatePT then
                if playButtonState == PlayButtonStates.ActionNeeded then
                    PrimaryContextual = ButtonType.PrimaryContextual
                    play = a2.unlock
                elseif playButtonState == PlayButtonStates.UnplayableOther then
                    PrimaryContextual = ButtonType.Secondary
                    v5 = u82
                    play = a2.unavailable
                    v2 = true
                elseif not FFlagEnableGameJoinEarlyAccess
                    or playButtonState ~= PlayButtonStates.EarlyAccessLocked then
                    error("invalid play button state!")
                else
                    PrimaryContextual = ButtonType.Secondary
                    play = a2.unavailable
                    v2 = true
                end
            elseif playButtonState == PlayButtonStates.Playtest then
                PrimaryContextual = ButtonType.PrimarySystem
                play = a2.playtest
            elseif playButtonState == PlayButtonStates.ActionNeeded then
                PrimaryContextual = ButtonType.PrimaryContextual
                play = a2.unlock
            elseif playButtonState == PlayButtonStates.UnplayableOther then
                PrimaryContextual = ButtonType.Secondary
                v5 = u82
                play = a2.unavailable
                v2 = true
            elseif not FFlagEnableGameJoinEarlyAccess or playButtonState ~= PlayButtonStates.EarlyAccessLocked then
                error("invalid play button state!")
            else
                PrimaryContextual = ButtonType.Secondary
                play = a2.unavailable
                v2 = true
            end
        elseif playButtonState == PlayButtonStates.WaitingForParty then
            v5 = u81
            play = a2.waitingForParty
            v2 = true
            v4 = true
            v3 = true
        elseif playButtonState == PlayButtonStates.PaidAccess then
            PrimaryContextual = ButtonType.PrimaryContextual
            v5 = u83
            play = tostring(price)
        elseif playButtonState == PlayButtonStates.FiatPaidAccess then
            PrimaryContextual = ButtonType.PrimaryContextual
            play = self.props.localizedFiatPrice
        elseif playButtonState == PlayButtonStates.DemoMode then
            PrimaryContextual = ButtonType.PrimarySystem
            play = a2.playDemo
        elseif not FFlagLuaAppPlayButtonPrivatePT then
            if playButtonState == PlayButtonStates.ActionNeeded then
                PrimaryContextual = ButtonType.PrimaryContextual
                play = a2.unlock
            elseif playButtonState == PlayButtonStates.UnplayableOther then
                PrimaryContextual = ButtonType.Secondary
                v5 = u82
                play = a2.unavailable
                v2 = true
            elseif not FFlagEnableGameJoinEarlyAccess or playButtonState ~= PlayButtonStates.EarlyAccessLocked then
                error("invalid play button state!")
            else
                PrimaryContextual = ButtonType.Secondary
                play = a2.unavailable
                v2 = true
            end
        elseif playButtonState == PlayButtonStates.Playtest then
            PrimaryContextual = ButtonType.PrimarySystem
            play = a2.playtest
        elseif playButtonState == PlayButtonStates.ActionNeeded then
            PrimaryContextual = ButtonType.PrimaryContextual
            play = a2.unlock
        elseif playButtonState == PlayButtonStates.UnplayableOther then
            PrimaryContextual = ButtonType.Secondary
            v5 = u82
            play = a2.unavailable
            v2 = true
        elseif not FFlagEnableGameJoinEarlyAccess or playButtonState ~= PlayButtonStates.EarlyAccessLocked then
            error("invalid play button state!")
        else
            PrimaryContextual = ButtonType.Secondary
            play = a2.unavailable
            v2 = true
        end
    elseif playButtonState == PlayButtonStates.PlayableWithParty then
        v5 = u81
        play = a2.joinWithParty
        v3 = true
    elseif not GetFFlagIsSquadEnabled() then
        if playButtonState == PlayButtonStates.PaidAccess then
            PrimaryContextual = ButtonType.PrimaryContextual
            v5 = u83
            play = tostring(price)
        elseif playButtonState == PlayButtonStates.FiatPaidAccess then
            PrimaryContextual = ButtonType.PrimaryContextual
            play = self.props.localizedFiatPrice
        elseif playButtonState == PlayButtonStates.DemoMode then
            PrimaryContextual = ButtonType.PrimarySystem
            play = a2.playDemo
        elseif not FFlagLuaAppPlayButtonPrivatePT then
            if playButtonState == PlayButtonStates.ActionNeeded then
                PrimaryContextual = ButtonType.PrimaryContextual
                play = a2.unlock
            elseif playButtonState == PlayButtonStates.UnplayableOther then
                PrimaryContextual = ButtonType.Secondary
                v5 = u82
                play = a2.unavailable
                v2 = true
            elseif not FFlagEnableGameJoinEarlyAccess or playButtonState ~= PlayButtonStates.EarlyAccessLocked then
                error("invalid play button state!")
            else
                PrimaryContextual = ButtonType.Secondary
                play = a2.unavailable
                v2 = true
            end
        elseif playButtonState == PlayButtonStates.Playtest then
            PrimaryContextual = ButtonType.PrimarySystem
            play = a2.playtest
        elseif playButtonState == PlayButtonStates.ActionNeeded then
            PrimaryContextual = ButtonType.PrimaryContextual
            play = a2.unlock
        elseif playButtonState == PlayButtonStates.UnplayableOther then
            PrimaryContextual = ButtonType.Secondary
            v5 = u82
            play = a2.unavailable
            v2 = true
        elseif not FFlagEnableGameJoinEarlyAccess or playButtonState ~= PlayButtonStates.EarlyAccessLocked then
            error("invalid play button state!")
        else
            PrimaryContextual = ButtonType.Secondary
            play = a2.unavailable
            v2 = true
        end
    elseif playButtonState == PlayButtonStates.WaitingForParty then
        v5 = u81
        play = a2.waitingForParty
        v2 = true
        v4 = true
        v3 = true
    elseif playButtonState == PlayButtonStates.PaidAccess then
        PrimaryContextual = ButtonType.PrimaryContextual
        v5 = u83
        play = tostring(price)
    elseif playButtonState == PlayButtonStates.FiatPaidAccess then
        PrimaryContextual = ButtonType.PrimaryContextual
        play = self.props.localizedFiatPrice
    elseif playButtonState == PlayButtonStates.DemoMode then
        PrimaryContextual = ButtonType.PrimarySystem
        play = a2.playDemo
    elseif not FFlagLuaAppPlayButtonPrivatePT then
        if playButtonState == PlayButtonStates.ActionNeeded then
            PrimaryContextual = ButtonType.PrimaryContextual
            play = a2.unlock
        elseif playButtonState == PlayButtonStates.UnplayableOther then
            PrimaryContextual = ButtonType.Secondary
            v5 = u82
            play = a2.unavailable
            v2 = true
        elseif not FFlagEnableGameJoinEarlyAccess or playButtonState ~= PlayButtonStates.EarlyAccessLocked then
            error("invalid play button state!")
        else
            PrimaryContextual = ButtonType.Secondary
            play = a2.unavailable
            v2 = true
        end
    elseif playButtonState == PlayButtonStates.Playtest then
        PrimaryContextual = ButtonType.PrimarySystem
        play = a2.playtest
    elseif playButtonState == PlayButtonStates.ActionNeeded then
        PrimaryContextual = ButtonType.PrimaryContextual
        play = a2.unlock
    elseif playButtonState == PlayButtonStates.UnplayableOther then
        PrimaryContextual = ButtonType.Secondary
        v5 = u82
        play = a2.unavailable
        v2 = true
    elseif not FFlagEnableGameJoinEarlyAccess or playButtonState ~= PlayButtonStates.EarlyAccessLocked then
        error("invalid play button state!")
    else
        PrimaryContextual = ButtonType.Secondary
        play = a2.unavailable
        v2 = true
    end

    if GetFFlagIsSquadEnabled() and v3 then
        return Roact.createElement(
            ComboButton,
            {
                layoutOrder = LayoutOrder,
                size = Size,
                button = {
                    icon = v5,
                    text = play,
                    isDisabled = v2,
                    onActivated = if v2 then
                        function() -- Line: 120
                        end
                    else
                        onPlayButtonActivated,
                },
                overflow = {
                    icon = u84,
                    isDisabled = v4,
                    onActivated = if v4 then
                        function() -- Line: 125
                        end
                    else
                        onPlaySquadButtonActivated,
                },
                testId = self.props.testId,
            }
        )
    end

    local createElement_2 = Roact.createElement
    local v6 = {
        size = if not FFlagLuaAppPlayLoadingClickTelemetryMobile then Size else UDim2.fromScale(1, 1),
        layoutOrder = LayoutOrder,
        isLoading = v1,
        icon = v5,
        text = play,
        buttonType = PrimaryContextual,
        userInteractionEnabled = not v2,
        isDisabled = v2,
    }
    v6.onActivated = if v2 then
        function() -- Line: 139
        end
    else
        onPlayButtonActivated
    local Tag = React.Tag
    v6[Tag] = if not self.props.testId then
        nil
    else
        ("data-testid=%*"):format(self.props.testId)
    v6.DO_NOT_USE_useUIBloxButton = if GetFFlagUIBloxUseFoundationButton() then
        true
    else
        if not FFlagLuaAppPlayButtonOptOutFoundationButton then nil else true
    local v7 = createElement_2(Button, v6)

    if not FFlagLuaAppPlayLoadingClickTelemetryMobile then
        return v7
    end

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, BorderSizePixel = 0, Size = Size, LayoutOrder = LayoutOrder},
        {
            PlayButton = v7,
            LoadingTelemetryClickCatcher = if not v1 then
                nil
            else
                Roact.createElement(
                    "TextButton",
                    {
                        Size = UDim2.fromScale(1, 1),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Text = "",
                        AutoButtonColor = false,
                        ZIndex = 2,
                        [Roact.Event.Activated] = onPlayButtonActivated,
                    }
                ),
        }
    )
end

function v1.render(a1)
    -- Line: 173
    -- upvalues: withLocalization (val), FFlagLuaAppTextOnlyPlayButton (val), FFlagLuaAppIconTextPlayButton (val)
    -- upvalues: FFlagLuaAppUpdatePlayButtonText (val), FFlagLuaAppPlayButtonPrivatePT (val)
    local v1 = {
        join = "Feature.ExperienceDetails.PlayButtonText.ActionNeeded",
        unlock = "Feature.ExperienceDetails.PlayButtonText.Unlock",
        joinWithParty = "Feature.Squads.Action.JoinWithParty",
        unavailable = "Feature.ExperienceDetails.PlayButtonText.Unavailable",
        waitingForParty = "Feature.Squads.Action.WaitingForParty",
        playDemo = "Feature.ExperienceDetails.PlayButtonText.PlayDemo",
        play = if FFlagLuaAppTextOnlyPlayButton then
            if not FFlagLuaAppUpdatePlayButtonText then nil else "Feature.ExperienceDetails.PlayButtonText.Play"
        else
            if not FFlagLuaAppIconTextPlayButton then
                nil
            else
                if not FFlagLuaAppUpdatePlayButtonText then
                    nil
                else
                    "Feature.ExperienceDetails.PlayButtonText.Play",
    }
    v1.playtest = if not FFlagLuaAppPlayButtonPrivatePT then
        nil
    else
        "Feature.ExperienceDetails.PlayButtonText.Playtest"

    return withLocalization(v1)(function(a1_2) -- Line: 186; upvalues: a1 (val)
        return a1:renderWithLocalization(a1_2)
    end)
end

return v1