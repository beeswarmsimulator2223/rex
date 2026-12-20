-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.AppExperienceActionRow
-- Decompile time: 38.30 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local IXPService = game:GetService("IXPService")
local Cryo = require(Parent.Cryo)
local RoactServices = require(Parent.RoactServices).RoactServices
local RoactServiceTags = require(Parent.RoactServiceTags)
local AppSessionService = RoactServiceTags.AppSessionService
local RoactNetworking = RoactServiceTags.RoactNetworking
local Roact = require(Parent.Roact)
local React = require(Parent.React)
local RoactRodux = require(Parent.RoactRodux)
local t = require(Parent.t)
local ButtonSize = require(Parent.Foundation).Enums.ButtonSize
local UIBlox = require(Parent.UIBlox)
local ExperienceActionRow = UIBlox.App.Tile.ExperienceActionRow
local Images = UIBlox.App.ImageSet.Images
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local MenuDirection = UIBlox.App.Menu.MenuDirection
local RobloxAppSessionization = require(Parent.RobloxAppSessionization)
local SetGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local SessionType = RobloxAppSessionization.SessionType
local withLocalization = require(Parent.Localization).withLocalization
local GamePlayButton = require(Parent.GamePlayButton)
local PlayButton = GamePlayButton.PlayButton
local PlayButtonStates = GamePlayButton.PlayButtonStates
local usePlayButtonState = GamePlayButton.usePlayButtonState
local useOnPlaySquadButtonCallback = GamePlayButton.useOnPlaySquadButtonCallback
local useOnPlayButtonCallback = GamePlayButton.useOnPlayButtonCallback
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local GamesProductInfoReducer = require(Parent.GameProductInfoRodux).GamesProductInfoReducer
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local CloseCentralOverlay = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local useUserExperiment = require(Parent.RoactAppExperiment).useUserExperiment
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local FFlagDebugEnablePopForcePicker = require(Parent.SharedFlags).FFlagDebugEnablePopForcePicker
local FFlagLuaAppEnablePlayableStateWhenLoading = require(Parent.SharedFlags).FFlagLuaAppEnablePlayableStateWhenLoading
local FFlagLuaAppSupportDisablePlayableWhenLoading = require(Parent.SharedFlags).FFlagLuaAppSupportDisablePlayableWhenLoading
local FFlagLuaAppDisablePlayableWhenLoadingForce = require(Parent.SharedFlags).FFlagLuaAppDisablePlayableWhenLoadingForce
local FFlagLuaAppPlayButtonLoadingPrimary = require(Parent.SharedFlags).FFlagLuaAppPlayButtonLoadingPrimary
local FFlagLuaAppUnifyPlayButtonTile = require(Parent.SharedFlags).FFlagLuaAppUnifyPlayButtonTile
local FFlagLuaAppUnifyPlayButtonTileIxp = require(Parent.SharedFlags).FFlagLuaAppUnifyPlayButtonTileIxp
local FFlagLuaAppUnifyPlayButtonAllSurfacesIxp = require(Parent.SharedFlags).FFlagLuaAppUnifyPlayButtonAllSurfacesIxp
local GetFFlagUIBloxUseFoundationButton = require(Parent.SharedFlags).UIBlox.GetFFlagUIBloxUseFoundationButton
local FFlagLuaAppPlayButtonOptOutFoundationButton = require(Parent.SharedFlags).FFlagLuaAppPlayButtonOptOutFoundationButton
local FFlagLuaAppPlayButtonLoadingDurationTelemetry = require(Parent.SharedFlags).FFlagLuaAppPlayButtonLoadingDurationTelemetry
local FFlagLuaAppTextOnlyPlayButton = require(Parent.SharedFlags).FFlagLuaAppTextOnlyPlayButton
local FFlagLuaAppIconTextPlayButton = require(Parent.SharedFlags).FFlagLuaAppIconTextPlayButton
local FFlagLuaAppUpdatePlayButtonText = require(Parent.SharedFlags).FFlagLuaAppUpdatePlayButtonText
local FFlagLuaAppLogExposurePlayButtonUX = require(Parent.SharedFlags).FFlagLuaAppLogExposurePlayButtonUX
local FFlagLuaAppPlayButtonPrivatePT = require(Parent.SharedFlags).FFlagLuaAppPlayButtonPrivatePT
local FFlagLuaAppPlayButtonShowedMaturityRating = require(Parent.SharedFlags).FFlagLuaAppPlayButtonShowedMaturityRating
local u180 = game:DefineFastFlag("LuaAppFixAppExperienceActionRowLoadingState", false)
local GameTileExperimentation = require(GameTile.GameTileExperimentation)
local u185 = if not FFlagLuaAppUnifyPlayButtonTile then nil else 40
local v1 = Roact.PureComponent:extend("AppExperienceActionRow")
v1.validateProps = t.strictInterface({
    universeId = t.string,
    launchExperienceEventContext = t.optional(t.string),
    referralSource = t.optional(t.string),
    launchSource = t.string,
    reportExperienceLaunched = t.optional(t.callback),
    entry = t.table,
    openGameDetails = t.callback,
    horizontalPadding = t.optional(t.number),
    verticalPadding = t.optional(t.number),
    height = t.optional(t.number),
    fetchDelayInSeconds = t.optional(t.number),
    index = t.optional(t.number),
    showButtonText = t.optional(t.boolean),
    width = if not FFlagLuaAppUnifyPlayButtonTile then nil else t.optional(t.UDim),
    placeIdOverride = t.optional(t.string),
    launchDataOverride = t.optional(t.string),
    hasShownCompleteIarcRating = if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else t.optional(t.boolean),
    price = t.optional(t.number),
    centralOverlayType = t.optional(t.string),
    closeCentralOverlay = t.optional(t.callback),
    playButtonState = t.string,
    playabilityStatus = t.optional(t.table),
    onPlayButtonActivated = t.callback,
    onPlaySquadButtonActivated = t.optional(t.callback),
    sessionService = t.optional(t.union(t.Instance, t.table)),
    isUnifiedGameTileEnabled = t.optional(t.boolean),
    hasUnifiedPlayButtonIxp = if not FFlagLuaAppUnifyPlayButtonAllSurfacesIxp then nil else t.optional(t.boolean),
    unifyToUIBloxIxp = if not FFlagLuaAppUnifyPlayButtonAllSurfacesIxp then nil else t.optional(t.boolean),
})

local function modifyPlayButtonState(a1) -- Line: 118; upvalues: PlayButtonStates (val)
    if a1 == PlayButtonStates.Loading then
        return PlayButtonStates.Playable
    end

    return a1
end

function v1.init(a1)
    -- Line: 127
    -- upvalues: SetGamePlaySession (val), SessionType (val), FFlagLuaAppUnifyPlayButtonTile (val)
    function a1.onPlayPressed() -- Line: 128; upvalues: a1 (val), SetGamePlaySession (upval), SessionType (upval)
        if not a1:requiresPurchase() and not a1:requiresFiatPurchase() then
            if a1:isButtonEnabled() then
                SetGamePlaySession(a1.props.sessionService, SessionType.StructuralIdentifier.GamePlayFromHoverTile, true)
                a1.props.onPlayButtonActivated(a1.props.playButtonState, if not a1.props.reportExperienceLaunched then nil else a1.reportExperienceLaunched)
            end

            return
        end

        a1.props.openGameDetails()
    end

    function a1.reportExperienceLaunched(a1_2)
        -- Line: 142
        -- upvalues: FFlagLuaAppUnifyPlayButtonTile (upval), SetGamePlaySession (upval), a1 (val), SessionType (upval)
        -- types: a1_2: string?
        if FFlagLuaAppUnifyPlayButtonTile then
            SetGamePlaySession(a1.props.sessionService, SessionType.StructuralIdentifier.GamePlayFromHoverTile, true)
        end

        a1.props.reportExperienceLaunched(a1.props.entry, a1.props.referralSource, a1.props.launchSource, a1.props.launchExperienceEventContext, a1.props.index, a1_2)
    end
end

function v1.willUnmount(a1) -- Line: 158; upvalues: GetFFlagIsSquadEnabled (val), CentralOverlayType (val)
    if GetFFlagIsSquadEnabled()
        and a1.props.centralOverlayType == CentralOverlayType.GameDetailsSquad then
        a1.props.closeCentralOverlay()
    end
end

function v1.render(a1)
    -- Line: 165
    -- upvalues: FFlagLuaAppUnifyPlayButtonTile (val), FFlagLuaAppUnifyPlayButtonAllSurfacesIxp (val)
    -- upvalues: FFlagLuaAppUnifyPlayButtonTileIxp (val), GameTileExperimentation (val), withLocalization (val)
    -- upvalues: Roact (val), PlayButton (val), ButtonSize (val), FFlagLuaAppPlayButtonShowedMaturityRating (val)
    -- upvalues: u185 (val), FFlagLuaAppPlayButtonPrivatePT (val), FFlagLuaAppTextOnlyPlayButton (val)
    -- upvalues: FFlagLuaAppIconTextPlayButton (val), FFlagLuaAppUpdatePlayButtonText (val), ExperienceActionRow (val)
    -- upvalues: FFlagLuaAppSupportDisablePlayableWhenLoading (val), PlayButtonStates (val)
    -- upvalues: GetFFlagIsSquadEnabled (val), GetFFlagUIBloxUseFoundationButton (val)
    -- upvalues: FFlagLuaAppPlayButtonOptOutFoundationButton (val), FFlagDebugEnablePopForcePicker (val), Parent (val)
    if FFlagLuaAppUnifyPlayButtonTile then
        local isUnifiedGameTileEnabled = a1.props.isUnifiedGameTileEnabled
        local hasUnifiedPlayButtonIxp = FFlagLuaAppUnifyPlayButtonAllSurfacesIxp
            and a1.props.hasUnifiedPlayButtonIxp
            or FFlagLuaAppUnifyPlayButtonTileIxp
                and GameTileExperimentation.getIsPlayButtonMigrationEnabled()

        if isUnifiedGameTileEnabled then
            local u23, u26

            if not FFlagLuaAppUnifyPlayButtonTileIxp and not FFlagLuaAppUnifyPlayButtonAllSurfacesIxp then
                u23 = a1.props.horizontalPadding or 0
                u26 = a1.props.verticalPadding or 0

                return withLocalization({buyText = "Feature.ExperienceDetails.PlayButtonText.Buy"})(function(a1_2)
                    -- Line: 185
                    -- upvalues: Roact (upval), PlayButton (upval), a1 (val), ButtonSize (upval)
                    -- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (upval), u23 (val), u26 (val), u185 (upval)
                    return Roact.createElement(
                        PlayButton,
                        {
                            isPlayableWhenLoading = true,
                            preferSecondaryPlayButton = true,
                            universeId = a1.props.universeId,
                            placeId = a1.props.placeIdOverride,
                            referralSource = a1.props.referralSource,
                            eventContext = a1.props.launchExperienceEventContext,
                            launchSource = a1.props.launchSource,
                            experienceJoinData = if not a1.props.launchDataOverride then
                                nil
                            else
                                {launchData = a1.props.launchDataOverride},
                            reportExperienceLaunched = a1.reportExperienceLaunched,
                            fiatText = a1_2.buyText,
                            hideOptionalText = not a1.props.showButtonText,
                            buttonSize = ButtonSize.Medium,
                            useUIBloxButton = a1.props.unifyToUIBloxIxp,
                            onPurchaseRequiredCallback = a1.props.openGameDetails,
                            fillBehavior = if a1.props.width then nil else "Fill",
                            hasShownCompleteIarcRating = if not FFlagLuaAppPlayButtonShowedMaturityRating then
                                nil
                            else
                                a1.props.hasShownCompleteIarcRating,
                            width = a1.props.width,
                            Position = UDim2.new(0, u23, 1, -u26 - u185),
                        }
                    )
                end)
            end

            if hasUnifiedPlayButtonIxp then
                u23 = a1.props.horizontalPadding or 0
                u26 = a1.props.verticalPadding or 0

                return withLocalization({buyText = "Feature.ExperienceDetails.PlayButtonText.Buy"})(function(a1_2)
                    -- Line: 185
                    -- upvalues: Roact (upval), PlayButton (upval), a1 (val), ButtonSize (upval)
                    -- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (upval), u23 (val), u26 (val), u185 (upval)
                    return Roact.createElement(
                        PlayButton,
                        {
                            isPlayableWhenLoading = true,
                            preferSecondaryPlayButton = true,
                            universeId = a1.props.universeId,
                            placeId = a1.props.placeIdOverride,
                            referralSource = a1.props.referralSource,
                            eventContext = a1.props.launchExperienceEventContext,
                            launchSource = a1.props.launchSource,
                            experienceJoinData = if not a1.props.launchDataOverride then
                                nil
                            else
                                {launchData = a1.props.launchDataOverride},
                            reportExperienceLaunched = a1.reportExperienceLaunched,
                            fiatText = a1_2.buyText,
                            hideOptionalText = not a1.props.showButtonText,
                            buttonSize = ButtonSize.Medium,
                            useUIBloxButton = a1.props.unifyToUIBloxIxp,
                            onPurchaseRequiredCallback = a1.props.openGameDetails,
                            fillBehavior = if a1.props.width then nil else "Fill",
                            hasShownCompleteIarcRating = if not FFlagLuaAppPlayButtonShowedMaturityRating then
                                nil
                            else
                                a1.props.hasShownCompleteIarcRating,
                            width = a1.props.width,
                            Position = UDim2.new(0, u23, 1, -u26 - u185),
                        }
                    )
                end)
            end
        end
    end

    local v1 = {
        unlockText = "Feature.ExperienceDetails.PlayButtonText.Unlock",
        unavailableText = "Feature.ExperienceDetails.PlayButtonText.Unavailable",
        buyText = "Feature.ExperienceDetails.PlayButtonText.Buy",
        playDemoText = "Feature.ExperienceDetails.PlayButtonText.PlayDemo",
        playtestText = if not FFlagLuaAppPlayButtonPrivatePT then nil else "Feature.ExperienceDetails.PlayButtonText.Playtest",
    }
    v1.playText = if FFlagLuaAppTextOnlyPlayButton then
        if not FFlagLuaAppUpdatePlayButtonText then
            "Feature.ExperienceDetails.PlayButtonText.ActionNeeded"
        else
            "Feature.ExperienceDetails.PlayButtonText.Play"
    else
        if not FFlagLuaAppIconTextPlayButton then
            nil
        else
            if not FFlagLuaAppUpdatePlayButtonText then
                "Feature.ExperienceDetails.PlayButtonText.ActionNeeded"
            else
                "Feature.ExperienceDetails.PlayButtonText.Play"
    local v2 = withLocalization(v1)(function(a1_2)
        -- Line: 228
        -- upvalues: Roact (upval), ExperienceActionRow (upval), a1 (val)
        -- upvalues: FFlagLuaAppSupportDisablePlayableWhenLoading (upval), PlayButtonStates (upval)
        -- upvalues: GetFFlagIsSquadEnabled (upval), GetFFlagUIBloxUseFoundationButton (upval)
        -- upvalues: FFlagLuaAppPlayButtonOptOutFoundationButton (upval)
        local createElement = Roact.createElement
        local v1 = ExperienceActionRow
        local v2 = {isActionable = a1:isButtonEnabled()}
        v2.buttonLoading = if not FFlagLuaAppSupportDisablePlayableWhenLoading then
            nil
        else
            a1.props.playButtonState == PlayButtonStates.Loading
        v2.text = a1:getButtonText(a1_2)
        v2.icon = a1:getButtonIcon()
        v2.buttonType = a1:getButtonType()
        v2.onPlayPressed = a1.onPlayPressed
        v2.onOverflowPressed = if not GetFFlagIsSquadEnabled() then
            nil
        else
            if not a1:isOverflowButtonVisible() then nil else a1.props.onPlaySquadButtonActivated
        v2.horizontalPadding = a1.props.horizontalPadding
        v2.verticalPadding = a1.props.verticalPadding
        v2.height = a1.props.height
        v2.DO_NOT_USE_useUIBloxButton = if GetFFlagUIBloxUseFoundationButton() then
            true
        else
            if not FFlagLuaAppPlayButtonOptOutFoundationButton then nil else true

        return createElement(v1, v2)
    end)

    if not FFlagDebugEnablePopForcePicker then
        return v2
    end

    return Roact.createElement(
        "Frame",
        {
            Name = "PopForcePickerWrapper",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
        },
        {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 8),
                }
            ),
            PlaySlot = Roact.createElement(
                "Frame",
                {LayoutOrder = 1, BackgroundTransparency = 1, Size = UDim2.fromScale(0, 1)},
                {
                    Flex = Roact.createElement(
                        "UIFlexItem",
                        {FlexMode = Enum.UIFlexMode.Fill}
                    ),
                    AppExperienceActionRow = v2,
                }
            ),
            PopForcePickerAnchor = Roact.createElement(
                "Frame",
                {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.fromOffset(0, 0),
                    AutomaticSize = Enum.AutomaticSize.XY,
                },
                {
                    Picker = Roact.createElement(
                        require(Parent.GamePlayButton.PopForcePicker),
                        {compact = true}
                    ),
                }
            ),
        }
    )
end

function v1:isOverflowButtonVisible() -- Line: 289; upvalues: GetFFlagIsSquadEnabled (val), PlayButtonStates (val)
    local v1 = GetFFlagIsSquadEnabled()

    if v1 then
        v1 = true

        if self.props.playButtonState ~= PlayButtonStates.PlayableWithParty then
            v1 = self.props.playButtonState == PlayButtonStates.WaitingForParty
        end
    end

    return v1
end

function v1:isButtonEnabled()
    -- Line: 299
    -- upvalues: FFlagLuaAppEnablePlayableStateWhenLoading (val), GetFFlagIsSquadEnabled (val), PlayButtonStates (val)
    -- upvalues: FFlagLuaAppSupportDisablePlayableWhenLoading (val), FFlagLuaAppPlayButtonPrivatePT (val)
    if FFlagLuaAppEnablePlayableStateWhenLoading
        and self.props.playabilityStatus == nil
        and GetFFlagIsSquadEnabled()
        and self.props.playButtonState == PlayButtonStates.WaitingForParty then
        return false
    end

    local v1 = true

    if self.props.playabilityStatus ~= nil then
        v1 = true

        if self.props.playButtonState ~= PlayButtonStates.Playable then
            if not FFlagLuaAppSupportDisablePlayableWhenLoading then
                v1 = true

                if self.props.playButtonState ~= PlayButtonStates.Loading then
                    if not GetFFlagIsSquadEnabled() then
                        v1 = self:isActionNeeded()

                        if not v1 then
                            v1 = self:requiresPurchase()

                            if not v1 then
                                v1 = self:requiresFiatPurchase()

                                if not v1 then
                                    v1 = true

                                    if self.props.playButtonState ~= PlayButtonStates.DemoMode then
                                        v1 = FFlagLuaAppPlayButtonPrivatePT
                                            and self.props.playButtonState
                                                == PlayButtonStates.Playtest
                                    end
                                end
                            end
                        end
                    else
                        v1 = true

                        if self.props.playButtonState ~= PlayButtonStates.PlayableWithParty then
                            v1 = self:isActionNeeded()

                            if not v1 then
                                v1 = self:requiresPurchase()

                                if not v1 then
                                    v1 = self:requiresFiatPurchase()

                                    if not v1 then
                                        v1 = true

                                        if self.props.playButtonState ~= PlayButtonStates.DemoMode then
                                            v1 = FFlagLuaAppPlayButtonPrivatePT
                                                and self.props.playButtonState
                                                    == PlayButtonStates.Playtest
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            elseif not GetFFlagIsSquadEnabled() then
                v1 = self:isActionNeeded()

                if not v1 then
                    v1 = self:requiresPurchase()

                    if not v1 then
                        v1 = self:requiresFiatPurchase()

                        if not v1 then
                            v1 = true

                            if self.props.playButtonState ~= PlayButtonStates.DemoMode then
                                v1 = FFlagLuaAppPlayButtonPrivatePT
                                    and self.props.playButtonState == PlayButtonStates.Playtest
                            end
                        end
                    end
                end
            else
                v1 = true

                if self.props.playButtonState ~= PlayButtonStates.PlayableWithParty then
                    v1 = self:isActionNeeded()

                    if not v1 then
                        v1 = self:requiresPurchase()

                        if not v1 then
                            v1 = self:requiresFiatPurchase()

                            if not v1 then
                                v1 = true

                                if self.props.playButtonState ~= PlayButtonStates.DemoMode then
                                    v1 = FFlagLuaAppPlayButtonPrivatePT
                                        and self.props.playButtonState == PlayButtonStates.Playtest
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return v1
end

function v1:requiresFiatPurchase() -- Line: 326; upvalues: PlayButtonStates (val)
    return self.props.playButtonState == PlayButtonStates.FiatPaidAccess
end

function v1:requiresPurchase() -- Line: 330; upvalues: PlayButtonStates (val)
    return self.props.playButtonState == PlayButtonStates.PaidAccess
end

function v1:isActionNeeded() -- Line: 334; upvalues: PlayButtonStates (val)
    return self.props.playButtonState == PlayButtonStates.ActionNeeded
end

function v1:getButtonText(a2)
    -- Line: 338
    -- upvalues: GetFFlagIsSquadEnabled (val), PlayButtonStates (val), FFlagLuaAppPlayButtonPrivatePT (val)
    -- upvalues: FFlagLuaAppTextOnlyPlayButton (val), FFlagLuaAppIconTextPlayButton (val)
    if self.props.showButtonText and not self:isButtonEnabled() then
        if GetFFlagIsSquadEnabled()
            and self.props.playButtonState == PlayButtonStates.WaitingForParty then
            return nil
        end

        return a2.unavailableText
    end

    if self:isActionNeeded() then
        return a2.unlockText
    end

    if self:requiresPurchase() then
        return (tostring(self.props.price or "--"))
    end

    if self:requiresFiatPurchase() then
        return a2.buyText
    end

    if self.props.playButtonState == PlayButtonStates.DemoMode then
        return a2.playDemoText
    end

    if FFlagLuaAppPlayButtonPrivatePT and self.props.playButtonState == PlayButtonStates.Playtest then
        return a2.playtestText
    end

    if not FFlagLuaAppTextOnlyPlayButton and not FFlagLuaAppIconTextPlayButton then
        return nil
    end

    if self.props.playButtonState == PlayButtonStates.Playable then
        return a2.playText
    end

    return nil
end

function v1:getButtonType()
    -- Line: 372
    -- upvalues: FFlagLuaAppSupportDisablePlayableWhenLoading (val), u180 (val)
    -- upvalues: FFlagLuaAppPlayButtonLoadingPrimary (val), PlayButtonStates (val), ButtonType (val)
    -- upvalues: FFlagLuaAppPlayButtonPrivatePT (val)
    if FFlagLuaAppSupportDisablePlayableWhenLoading then
        if not u180 and FFlagLuaAppPlayButtonLoadingPrimary then
            if self.props.playButtonState == PlayButtonStates.DemoMode then
                return ButtonType.PrimarySystem
            end

            if FFlagLuaAppPlayButtonPrivatePT
                and self.props.playButtonState == PlayButtonStates.Playtest then
                return ButtonType.PrimarySystem
            end

            if not self:isButtonEnabled() then
                return ButtonType.Secondary
            end

            return ButtonType.PrimaryContextual
        end

        if self.props.playButtonState == PlayButtonStates.Loading then
            if not u180 then
                return ButtonType.Secondary
            end

            if FFlagLuaAppPlayButtonLoadingPrimary then
                return ButtonType.PrimaryContextual
            end

            return ButtonType.Secondary
        end
    end

    if self.props.playButtonState == PlayButtonStates.DemoMode then
        return ButtonType.PrimarySystem
    end

    if FFlagLuaAppPlayButtonPrivatePT and self.props.playButtonState == PlayButtonStates.Playtest then
        return ButtonType.PrimarySystem
    end

    if not self:isButtonEnabled() then
        return ButtonType.Secondary
    end

    return ButtonType.PrimaryContextual
end

function v1:getButtonIcon()
    -- Line: 395
    -- upvalues: FFlagLuaAppSupportDisablePlayableWhenLoading (val), PlayButtonStates (val), Images (val)
    -- upvalues: FFlagLuaAppPlayButtonPrivatePT (val), FFlagLuaAppTextOnlyPlayButton (val), GetFFlagIsSquadEnabled (val)
    if FFlagLuaAppSupportDisablePlayableWhenLoading
        and self.props.playButtonState == PlayButtonStates.Loading then
        return nil
    end

    if self:requiresPurchase() then
        return Images["icons/common/robux"]
    end

    if not self:requiresFiatPurchase()
        and self.props.playButtonState ~= PlayButtonStates.DemoMode then
        if FFlagLuaAppPlayButtonPrivatePT
            and self.props.playButtonState == PlayButtonStates.Playtest then
            return nil
        end

        if not self:isActionNeeded() then
            if FFlagLuaAppTextOnlyPlayButton
                and self.props.playButtonState == PlayButtonStates.Playable then
                return nil
            end

            if self:isButtonEnabled() then
                return Images["icons/common/play"]
            end

            if GetFFlagIsSquadEnabled()
                and self.props.playButtonState == PlayButtonStates.WaitingForParty then
                return Images["icons/common/play"]
            end

            return Images["icons/status/unavailable"]
        end
    end

    return nil
end

local u455 = v1

return (RoactServices.connect({sessionService = AppSessionService})(
    (RoactRodux.connect(
        function(a1, a2) -- Line: 508; upvalues: GamesProductInfoReducer (val), GetFFlagIsSquadEnabled (val)
            local universeId = a2.universeId
            local v1 = if not a1[GamesProductInfoReducer.key] then
                nil
            else
                a1[GamesProductInfoReducer.key][universeId]

            return {
                price = if v1 == nil then nil else v1.price,
                centralOverlayType = if not GetFFlagIsSquadEnabled() then nil else a1.CentralOverlay.OverlayType,
            }
        end,
        function(a1) -- Line: 517; upvalues: CloseCentralOverlay (val)
            return {
                closeCentralOverlay = function() -- Line: 519; upvalues: a1 (val), CloseCentralOverlay (upval)
                    return a1(CloseCentralOverlay())
                end,
            }
        end
    )(function(a1)
        -- Line: 421
        -- upvalues: useRoactService (val), RoactNetworking (val), usePlayButtonState (val)
        -- upvalues: FFlagLuaAppEnablePlayableStateWhenLoading (val)
        -- upvalues: FFlagLuaAppPlayButtonLoadingDurationTelemetry (val), useOnPlayButtonCallback (val)
        -- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (val), GetFFlagIsSquadEnabled (val)
        -- upvalues: useOnPlaySquadButtonCallback (val), MenuDirection (val)
        -- upvalues: FFlagLuaAppUnifyPlayButtonAllSurfacesIxp (val), useUserExperiment (val), AppUserLayers (val)
        -- upvalues: FFlagLuaAppLogExposurePlayButtonUX (val), React (val), IXPService (val)
        -- upvalues: FFlagLuaAppSupportDisablePlayableWhenLoading (val), useAppPolicy (val)
        -- upvalues: FFlagLuaAppDisablePlayableWhenLoadingForce (val), PlayButtonStates (val), Cryo (val), Roact (val)
        -- upvalues: u455 (val)
        local Playable, v1, v2
        local v3 = usePlayButtonState(useRoactService(RoactNetworking), a1.universeId, a1.fetchDelayInSeconds, if not FFlagLuaAppEnablePlayableStateWhenLoading then nil else true, if not FFlagLuaAppPlayButtonLoadingDurationTelemetry then nil else true, if not FFlagLuaAppPlayButtonLoadingDurationTelemetry then nil else a1.launchExperienceEventContext)
        local v4 = nil

        if a1.launchDataOverride then
            v4 = {launchData = a1.launchDataOverride}
        end

        local v5 = useOnPlayButtonCallback(a1.universeId, a1.referralSource, a1.launchExperienceEventContext or "PlayButton", nil, a1.launchSource or "UnknownLaunchSource", v4, a1.placeIdOverride, nil, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else a1.hasShownCompleteIarcRating)
        local v6 = if not GetFFlagIsSquadEnabled() then
            nil
        else
            useOnPlaySquadButtonCallback(MenuDirection.Up, v3.playButtonState, a1.referralSource, a1.universeId)
        local v7 = nil
        local v8 = nil

        if FFlagLuaAppUnifyPlayButtonAllSurfacesIxp then
            v1, v2 = useUserExperiment(
                {AppUserLayers.PlayButtonUXExposureLayer},
                function(a1) -- Line: 463; upvalues: AppUserLayers (upval)
                    local v1 = a1[AppUserLayers.PlayButtonUXExposureLayer] or {}
                    return v1.HasUnifiedPlayButton, v1.UnifyToUIBlox
                end,
                true
            )
            v7 = v1
            v8 = v2
        end

        if FFlagLuaAppLogExposurePlayButtonUX then
            React.useEffect(
                function() -- Line: 472; upvalues: IXPService (upval), AppUserLayers (upval)
                    IXPService:LogUserLayerExposure(AppUserLayers.PlayButtonUXExposureLayer)
                end,
                {}
            )
        end

        v1 = nil

        if FFlagLuaAppSupportDisablePlayableWhenLoading then
            v2 = useAppPolicy(function(a1) -- Line: 479
                return a1.getDisablePlayableWhenLoading()
            end)
            v1 = FFlagLuaAppDisablePlayableWhenLoadingForce or v2
        end

        if FFlagLuaAppEnablePlayableStateWhenLoading then
            Playable = v3.playButtonState
        elseif not FFlagLuaAppSupportDisablePlayableWhenLoading or not v1 then
            local playButtonState = v3.playButtonState
            Playable = if playButtonState ~= PlayButtonStates.Loading then
                playButtonState
            else
                PlayButtonStates.Playable
        else
            Playable = v3.playButtonState
        end

        if v3.secondaryPlayButtonState ~= nil then
            Playable = v3.secondaryPlayButtonState
        end

        return Roact.createElement(
            u455,
            (Cryo.Dictionary.join(
                a1,
                {
                    playabilityStatus = v3.playabilityStatus,
                    onPlayButtonActivated = v5,
                    onPlaySquadButtonActivated = v6,
                    playButtonState = Playable,
                    hasUnifiedPlayButtonIxp = if not FFlagLuaAppUnifyPlayButtonAllSurfacesIxp then nil else v7,
                    unifyToUIBloxIxp = if not FFlagLuaAppUnifyPlayButtonAllSurfacesIxp then nil else v8,
                }
            ))
        )
    end))
))