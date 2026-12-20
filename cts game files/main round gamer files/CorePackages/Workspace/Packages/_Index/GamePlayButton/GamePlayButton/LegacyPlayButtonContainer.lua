-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.LegacyPlayButtonContainer
-- Decompile time: 12.95 ms

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local Cryo = require(Parent.Cryo)
local t = require(Parent.t)
local GamesProductInfoReducer = require(Parent.GameProductInfoRodux).GamesProductInfoReducer
local Roact = require(Parent.Roact)
local RoactRodux = require(Parent.RoactRodux)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local PlayButtonStates = require(script.Parent.PlayButtonStates)
local useOnPlayButtonCallback = require(script.Parent.useOnPlayButtonCallback)
local useOnPlaySquadButtonCallback = require(script.Parent.useOnPlaySquadButtonCallback)
local usePlayButtonState = require(script.Parent.usePlayButtonState)
local PlayButtonView = require(script.Parent.PlayButtonView)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local InputSize = Foundation.Enums.InputSize
local useTokens = Foundation.Hooks.useTokens
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local MenuDirection = require(Parent.UIBlox).App.Menu.MenuDirection
local LegacyPlayButton = require(script.Parent.LegacyPlayButton)
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local FFlagLuaAppPlayButtonLoadingDurationTelemetry = require(Parent.SharedFlags).FFlagLuaAppPlayButtonLoadingDurationTelemetry
local FFlagLuaAppMobileEdpPlayButtonPartialUnificationIXP = require(Parent.SharedFlags).FFlagLuaAppMobileEdpPlayButtonPartialUnificationIXP
local FIntLuaAppPlayButtonSecondaryButtonGap = require(Parent.SharedFlags).FIntLuaAppPlayButtonSecondaryButtonGap
local FFlagLuaAppPlayButtonPrivatePT = require(Parent.SharedFlags).FFlagLuaAppPlayButtonPrivatePT
local FFlagLuaAppPlayButtonShowedMaturityRating = require(Parent.SharedFlags).FFlagLuaAppPlayButtonShowedMaturityRating

local function u102(a1)
    -- Line: 37
    -- upvalues: useLocalization (val), FFlagLuaAppPlayButtonPrivatePT (val), useTokens (val), Roact (val)
    -- upvalues: PlayButtonView (val), MenuDirection (val), InputSize (val)
    local v1 = useLocalization({
        join = "Feature.ExperienceDetails.PlayButtonText.ActionNeeded",
        play = "Feature.ExperienceDetails.PlayButtonText.Play",
        playDemo = "Feature.ExperienceDetails.PlayButtonText.PlayDemo",
        unlock = "Feature.ExperienceDetails.PlayButtonText.Unlock",
        joinWithParty = "Feature.Squads.Action.JoinWithParty",
        unavailable = "Feature.ExperienceDetails.PlayButtonText.Unavailable",
        waitingForParty = "Feature.Squads.Action.WaitingForParty",
        playtest = if not FFlagLuaAppPlayButtonPrivatePT then nil else "Feature.ExperienceDetails.PlayButtonText.Playtest",
    })
    local v2 = useTokens()
    local createElement = Roact.createElement
    local v3 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = a1.Size,
        LayoutOrder = a1.LayoutOrder,
    }
    local v4 = {}
    local createElement_2 = Roact.createElement
    local v5 = {
        shouldLaunchWhenLoading = false,
        shouldLaunchOnReleaseAfterUnmount = false,
        useUIBloxButton = true,
        playButtonState = a1.playButtonState,
        gameProductInfo = a1.gameProductInfo,
        localized = v1,
        tokens = v2,
        onPlayButtonActivated = a1.onPlayButtonActivated,
    }
    local onPlaySquadButtonActivated = a1.onPlaySquadButtonActivated
        or function() -- Line: 62
        end
    v5.onPlaySquadButtonActivated = onPlaySquadButtonActivated
    v5.squadButtonMenuDirection = MenuDirection.Up
    v5.buttonSize = InputSize.Large
    v5.width = UDim.new(1, 0)
    v5.testId = a1.testId
    v4.PlayButtonView = createElement_2(PlayButtonView, v5)

    return createElement("Frame", v3, v4)
end

local v1 = Roact.PureComponent:extend("PlayButtonContainer")
v1.validateProps = t.strictInterface({
    universeId = t.string,
    Size = t.optional(t.UDim2),
    LayoutOrder = t.optional(t.number),
    referralSource = t.optional(t.string),
    experienceJoinData = t.optional(t.table),
    placeId = t.optional(t.string),
    testId = t.optional(t.string),
    shouldUseUnifiedPlayButtonView = if not FFlagLuaAppMobileEdpPlayButtonPartialUnificationIXP then nil else t.optional(t.boolean),
    hasShownCompleteIarcRating = if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else t.optional(t.boolean),
    onPlayButtonCallback = t.callback,
    onPlaySquadButtonCallback = if not GetFFlagIsSquadEnabled() then nil else t.callback,
    playButtonState = t.string,
    secondaryPlayButtonState = t.optional(t.string),
    gameProductInfo = t.optional(t.table),
})

function v1.init(a1) -- Line: 99; upvalues: GetFFlagIsSquadEnabled (val)
    a1.isMounted = false

    function a1.onPlayButtonActivated() -- Line: 102; upvalues: a1 (val)
        if not a1.isMounted then
            return
        end

        a1.props.onPlayButtonCallback(a1.props.playButtonState)
    end

    function a1.onSecondaryPlayButtonActivated() -- Line: 110; upvalues: a1 (val)
        if not a1.isMounted then
            return
        end

        a1.props.onPlayButtonCallback(a1.props.secondaryPlayButtonState)
    end

    a1.onPlaySquadButtonActivated = if not GetFFlagIsSquadEnabled() then
        nil
    else
        function(a1_2) -- Line: 119; upvalues: a1 (val)
            if not a1.isMounted then
                return
            end

            a1.props.onPlaySquadButtonCallback(a1_2)
        end
end

function v1.didMount(a1) -- Line: 129
    a1.isMounted = true
end

function v1.willUnmount(a1) -- Line: 133
    a1.isMounted = false
end

function v1.render(a1)
    -- Line: 137
    -- upvalues: FFlagLuaAppMobileEdpPlayButtonPartialUnificationIXP (val), FIntLuaAppPlayButtonSecondaryButtonGap (val)
    -- upvalues: Roact (val), u102 (val), LegacyPlayButton (val), GetFFlagIsSquadEnabled (val)
    local v1
    local Size = a1.props.Size
    local LayoutOrder = a1.props.LayoutOrder
    local playButtonState = a1.props.playButtonState
    local gameProductInfo = a1.props.gameProductInfo
    local price = gameProductInfo and gameProductInfo.price or 0

    if FFlagLuaAppMobileEdpPlayButtonPartialUnificationIXP and a1.props.shouldUseUnifiedPlayButtonView then
        if a1.props.secondaryPlayButtonState == nil then
            return Roact.createElement(
                u102,
                {
                    Size = Size,
                    LayoutOrder = LayoutOrder,
                    playButtonState = playButtonState,
                    gameProductInfo = gameProductInfo,
                    onPlayButtonActivated = a1.onPlayButtonActivated,
                    onPlaySquadButtonActivated = a1.onPlaySquadButtonActivated,
                    testId = a1.props.testId,
                }
            )
        end

        v1 = UDim2.new(0.5, -FIntLuaAppPlayButtonSecondaryButtonGap / 2, 1, 0)

        return Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = Size,
                LayoutOrder = LayoutOrder,
            },
            {
                Layout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, FIntLuaAppPlayButtonSecondaryButtonGap),
                    }
                ),
                PlayButton = Roact.createElement(
                    u102,
                    {
                        LayoutOrder = 1,
                        Size = v1,
                        playButtonState = playButtonState,
                        gameProductInfo = gameProductInfo,
                        onPlayButtonActivated = a1.onPlayButtonActivated,
                        onPlaySquadButtonActivated = a1.onPlaySquadButtonActivated,
                        testId = a1.props.testId,
                    }
                ),
                SecondaryPlayButton = Roact.createElement(
                    u102,
                    {
                        LayoutOrder = 2,
                        Size = v1,
                        playButtonState = a1.props.secondaryPlayButtonState,
                        gameProductInfo = gameProductInfo,
                        onPlayButtonActivated = a1.onSecondaryPlayButtonActivated,
                        onPlaySquadButtonActivated = a1.onPlaySquadButtonActivated,
                        testId = if not a1.props.testId then
                            nil
                        else
                            a1.props.testId .. "--secondary",
                    }
                ),
            }
        )
    end

    if a1.props.secondaryPlayButtonState == nil then
        local createElement_10 = Roact.createElement
        local v2 = {
            Size = Size,
            LayoutOrder = LayoutOrder,
            playButtonState = playButtonState,
            price = price,
        }
        v2.localizedFiatPrice = gameProductInfo and gameProductInfo.localizedFiatPrice or ""
        v2.onPlayButtonActivated = a1.onPlayButtonActivated
        v2.onPlaySquadButtonActivated = if not GetFFlagIsSquadEnabled() then
            nil
        else
            a1.onPlaySquadButtonActivated
        v2.testId = a1.props.testId

        return createElement_10(LegacyPlayButton, v2)
    end

    v1 = UDim2.new(0.5, -FIntLuaAppPlayButtonSecondaryButtonGap / 2, 1, 0)
    local createElement_6 = Roact.createElement
    local v3 = {
        Layout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, FIntLuaAppPlayButtonSecondaryButtonGap),
            }
        ),
    }
    local createElement_8 = Roact.createElement
    local v4 = {LayoutOrder = 1, Size = v1, playButtonState = playButtonState, price = price}
    v4.localizedFiatPrice = gameProductInfo and gameProductInfo.localizedFiatPrice or ""
    v4.onPlayButtonActivated = a1.onPlayButtonActivated
    v4.onPlaySquadButtonActivated = if not GetFFlagIsSquadEnabled() then
        nil
    else
        a1.onPlaySquadButtonActivated
    v4.testId = a1.props.testId
    v3.PlayButton = createElement_8(LegacyPlayButton, v4)
    local createElement_9 = Roact.createElement
    v4 = {
        LayoutOrder = 2,
        Size = v1,
        playButtonState = a1.props.secondaryPlayButtonState,
        price = price,
    }
    v4.localizedFiatPrice = gameProductInfo and gameProductInfo.localizedFiatPrice or ""
    v4.onPlayButtonActivated = a1.onSecondaryPlayButtonActivated
    v4.onPlaySquadButtonActivated = if not GetFFlagIsSquadEnabled() then
        nil
    else
        a1.onPlaySquadButtonActivated
    v4.testId = if not a1.props.testId then nil else a1.props.testId .. "--secondary"
    v3.SecondaryPlayButton = createElement_9(LegacyPlayButton, v4)

    return createElement_6(
        "Frame",
        {BackgroundTransparency = 1, BorderSizePixel = 0, Size = Size, LayoutOrder = LayoutOrder},
        v3
    )
end

local u188 = v1

return (RoactRodux.connect(function(a1, a2) -- Line: 298; upvalues: GamesProductInfoReducer (val)
    local universeId = a2.universeId
    return {gameProductInfo = a1[GamesProductInfoReducer.key][universeId]}
end)(function(a1)
    -- Line: 241
    -- upvalues: useRoactService (val), RoactNetworking (val), usePlayButtonState (val)
    -- upvalues: FFlagLuaAppPlayButtonLoadingDurationTelemetry (val), useOnPlayButtonCallback (val)
    -- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (val), GetFFlagIsSquadEnabled (val)
    -- upvalues: useOnPlaySquadButtonCallback (val), MenuDirection (val), PlayButtonStates (val), Cryo (val)
    -- upvalues: Roact (val), u188 (val)
    local v1 = if not FFlagLuaAppPlayButtonLoadingDurationTelemetry then nil else true
    local v2 = if not FFlagLuaAppPlayButtonLoadingDurationTelemetry then nil else "PlayButton"
    local v3 = usePlayButtonState(useRoactService(RoactNetworking), a1.universeId, nil, nil, v1, v2)
    local v4 = useOnPlayButtonCallback(a1.universeId, a1.referralSource, "PlayButton", nil, "LuaGameCard", a1.experienceJoinData, a1.placeId, nil, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else a1.hasShownCompleteIarcRating)
    local v5 = if not GetFFlagIsSquadEnabled() then
        nil
    else
        useOnPlaySquadButtonCallback(MenuDirection.Up, v3.playButtonState, a1.referralSource, a1.universeId)
    local playButtonState = v3.playButtonState
    local secondaryPlayButtonState = v3.secondaryPlayButtonState

    if secondaryPlayButtonState ~= nil then
        v1 = playButtonState == PlayButtonStates.UnplayableOther
        v2 = secondaryPlayButtonState == PlayButtonStates.UnplayableOther

        if not v1 then
            if v2 then
                secondaryPlayButtonState = nil
            end
        elseif not v2 then
            playButtonState = secondaryPlayButtonState
            secondaryPlayButtonState = nil
        elseif v2 then
            secondaryPlayButtonState = nil
        end
    end

    return Roact.createElement(
        u188,
        (Cryo.Dictionary.join(
            a1,
            {
                onPlayButtonCallback = v4,
                onPlaySquadButtonCallback = v5,
                playButtonState = playButtonState,
                secondaryPlayButtonState = secondaryPlayButtonState,
            }
        ))
    )
end))