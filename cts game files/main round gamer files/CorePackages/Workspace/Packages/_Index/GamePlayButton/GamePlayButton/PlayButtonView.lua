-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PlayButtonView
-- Decompile time: 79.57 ms

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local CollectionService = game:GetService("CollectionService")
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local ComboButton = UIBlox.App.Button.ComboButton
local Images = UIBlox.App.ImageSet.Images
local MenuDirection = UIBlox.App.Menu.MenuDirection
local Foundation = require(Parent.Foundation)
local Button_2 = Foundation.Button
local IconButton = Foundation.IconButton
local Skeleton = Foundation.Skeleton
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize
local Radius = Foundation.Enums.Radius

require(Parent.GameProductInfoRodux)

local PlayButtonStates = require(script.Parent.PlayButtonStates)
local EarlyAccessPlusTooltip = require(script.Parent.EarlyAccess.EarlyAccessPlusTooltip)
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppPlayButtonPrivatePT = SharedFlags.FFlagLuaAppPlayButtonPrivatePT
local GetFFlagIsSquadEnabled = SharedFlags.GetFFlagIsSquadEnabled
local FFlagLuaAppUnifyPlayButtonAllSurfacesIxp = SharedFlags.FFlagLuaAppUnifyPlayButtonAllSurfacesIxp
local FFlagLuaAppJoinTextPlayableButton = SharedFlags.FFlagLuaAppJoinTextPlayableButton
local FFlagLuaAppIconPlayButton = SharedFlags.FFlagLuaAppIconPlayButton
local FFlagLuaAppPlayButtonLoadingSkeleton = SharedFlags.FFlagLuaAppPlayButtonLoadingSkeleton
local FFlagLuaAppUnifiedPlayButtonSquadMenuDirection = SharedFlags.FFlagLuaAppUnifiedPlayButtonSquadMenuDirection
local GetFFlagUIBloxUseFoundationButton = SharedFlags.UIBlox.GetFFlagUIBloxUseFoundationButton
local FFlagLuaAppPlayButtonOptOutFoundationButton = SharedFlags.FFlagLuaAppPlayButtonOptOutFoundationButton
local FFlagLuaAppMediaGalleryGamepadSupport = SharedFlags.FFlagLuaAppMediaGalleryGamepadSupport
local FFlagLuaAppTextOnlyPlayButton = SharedFlags.FFlagLuaAppTextOnlyPlayButton
local FFlagLuaAppIconTextPlayButton = SharedFlags.FFlagLuaAppIconTextPlayButton
local FFlagLuaAppUpdatePlayButtonText = SharedFlags.FFlagLuaAppUpdatePlayButtonText
local FFlagLuaAppUseTokenHeightForPlayButton = SharedFlags.FFlagLuaAppUseTokenHeightForPlayButton
local FFlagEnableGameJoinEarlyAccess = SharedFlags.FFlagEnableGameJoinEarlyAccess
local u81 = if not FFlagLuaAppIconPlayButton then nil else "play-xlarge"
local u83 = Images["icons/common/play"]
local u84 = Images["icons/actions/truncationCollapse"]
local u85 = Images["icons/actions/truncationExpand"]

local function u86() -- Line: 58
end

local ButtonHeightSizeKeyByInputSize = require(script.Parent.ButtonHeightSizeKeyByInputSize)

return React.memo(function(a1)
    -- Line: 112
    -- upvalues: FFlagEnableGameJoinEarlyAccess (val), React (val), EarlyAccessPlusTooltip (val)
    -- upvalues: FFlagLuaAppMediaGalleryGamepadSupport (val), CollectionService (val), InputSize (val)
    -- upvalues: FFlagLuaAppUseTokenHeightForPlayButton (val), ButtonHeightSizeKeyByInputSize (val), FillBehavior (val)
    -- upvalues: PlayButtonStates (val), FFlagLuaAppPlayButtonLoadingSkeleton (val)
    -- upvalues: FFlagLuaAppUnifyPlayButtonAllSurfacesIxp (val), Skeleton (val), Radius (val), ButtonVariant (val)
    -- upvalues: FFlagLuaAppIconTextPlayButton (val), FFlagLuaAppTextOnlyPlayButton (val)
    -- upvalues: FFlagLuaAppJoinTextPlayableButton (val), FFlagLuaAppUpdatePlayButtonText (val), u81 (val)
    -- upvalues: FFlagLuaAppIconPlayButton (val), GetFFlagIsSquadEnabled (val), u83 (val)
    -- upvalues: FFlagLuaAppPlayButtonPrivatePT (val), ComboButton (val)
    -- upvalues: FFlagLuaAppUnifiedPlayButtonSquadMenuDirection (val), MenuDirection (val), u85 (val), u84 (val)
    -- upvalues: ButtonType (val), Images (val), Button (val), u86 (val), GetFFlagUIBloxUseFoundationButton (val)
    -- upvalues: FFlagLuaAppPlayButtonOptOutFoundationButton (val), IconButton (val), Button_2 (val)
    -- types: a1: table
    local Emphasis, Fill, PrimarySystem, Tag, Tag_2, X, buttonSize, createElement_2, createElement_3, createElement_4,
        createElement_5, createElement_6, createElement_7, createElement_8, createElement_9, earlyAccessCaption,
        hasJoinTextPlayableButtonIxp, hasPlayButtonLoadingSkeletonIxp, localized, localizedFiatPrice, new,
        onPlayButtonActivated, onPlaySquadButtonActivated, playButtonCaptureRef, playButtonCaptureRef_2,
        playButtonCaptureRef_3, playButtonCaptureRef_4, playButtonState, playableText, playableText_2, price,
        shouldLaunchWhenLoading, tag, tag_2, tokens, u17, u40, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13,
        v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, width
    local dispatch = 0

    while true do
        if dispatch < 124 then
            if dispatch < 62 then
                if dispatch < 31 then
                    if dispatch < 15 then
                        if dispatch < 7 then
                            if dispatch < 3 then
                                if dispatch < 1 then
                                    tokens = a1.tokens
                                    playButtonState = a1.playButtonState
                                    localized = a1.localized
                                    v20 = false
                                    v21 = nil
                                    v22 = nil
                                    onPlayButtonActivated = a1.onPlayButtonActivated
                                    dispatch = if not FFlagEnableGameJoinEarlyAccess then 6 else 1
                                elseif dispatch < 2 then
                                    dispatch = if a1.showEarlyAccessTooltip == true then 3 else 2
                                else
                                    v20 = false
                                    dispatch = 4
                                end
                            elseif dispatch < 5 then
                                if dispatch < 4 then
                                    v20 = true
                                    dispatch = 4
                                else
                                    v23, u17 = React.useState(v20)
                                    v1 = React.useRef(nil)
                                    v22 = v1
                                    dispatch = if not v20 then 6 else 5
                                end
                            elseif dispatch < 6 then
                                function onPlayButtonActivated() -- Line: 128; upvalues: u17 (val), a1 (val)
                                    u17(false)
                                    a1.onPlayButtonActivated()
                                end

                                v21 = React.createElement(
                                    EarlyAccessPlusTooltip,
                                    {
                                        isOpen = v23,
                                        onRequestClose = function() -- Line: 134; upvalues: u17 (val)
                                            u17(false)
                                        end,
                                        anchorRef = v1,
                                    }
                                )
                                dispatch = 6
                            else
                                v23 = nil
                                dispatch = if not FFlagLuaAppMediaGalleryGamepadSupport then 8 else 7
                            end
                        elseif dispatch < 11 then
                            if dispatch < 9 then
                                if dispatch < 8 then
                                    tag = a1.tag
                                    playButtonCaptureRef = a1.playButtonCaptureRef
                                    u40 = React.useRef(nil)
                                    v4 = {tag, playButtonCaptureRef}
                                    v23 = React.useCallback(
                                        function(a1)
                                            -- Line: 148
                                            -- upvalues: u40 (val), tag (val), CollectionService (upval)
                                            -- upvalues: playButtonCaptureRef (val)
                                            -- types: a1: userdata?
                                            local current = u40.current

                                            if current ~= nil and current ~= a1 and tag ~= nil then
                                                CollectionService:RemoveTag(current, tag)
                                            end

                                            u40.current = a1

                                            if tag ~= nil and a1 ~= nil then
                                                CollectionService:AddTag(a1, tag)
                                            end

                                            if type(playButtonCaptureRef) == "function" then
                                                playButtonCaptureRef(a1)
                                                return
                                            end

                                            if playButtonCaptureRef ~= nil then
                                                playButtonCaptureRef.current = a1
                                            end
                                        end,
                                        v4
                                    )
                                    dispatch = 8
                                else
                                    v24 = false
                                    v1 = false
                                    v2 = false
                                    buttonSize = a1.buttonSize
                                    dispatch = if buttonSize then 10 else 9
                                end
                            elseif dispatch < 10 then
                                buttonSize = InputSize.Medium
                                dispatch = 10
                            else
                                v3 = nil
                                dispatch = if not FFlagLuaAppUseTokenHeightForPlayButton then 15 else 11
                            end
                        elseif dispatch < 13 then
                            if dispatch < 12 then
                                v4 = ButtonHeightSizeKeyByInputSize[buttonSize] or "Size_1000"
                                dispatch = if not tokens then 14 else 12
                            else
                                dispatch = if not tokens.Size[v4] then 14 else 13
                            end
                        else
                            v3 = if dispatch < 14 then tokens.Size[v4] else 40
                            dispatch = 15
                        end
                    elseif dispatch < 23 then
                        if dispatch < 19 then
                            if dispatch < 17 then
                                if dispatch < 16 then
                                    dispatch = if not a1.width then 17 else 16
                                else
                                    Fill = FillBehavior.Fill
                                    dispatch = 18
                                end
                            elseif dispatch < 18 then
                                Fill = a1.fillBehavior
                                dispatch = 18
                            else
                                Emphasis = nil
                                v5 = nil
                                playableText_2 = nil
                                v6 = nil
                                v7 = nil
                                v8 = FFlagEnableGameJoinEarlyAccess
                                dispatch = if not v8 then 23 else 19
                            end
                        elseif dispatch < 21 then
                            if dispatch < 20 then
                                v8 = false
                                dispatch = if playButtonState ~= PlayButtonStates.EarlyAccessLocked then
                                    23
                                else
                                    20
                            else
                                dispatch = if a1.earlyAccessPending == true then 22 else 21
                            end
                        else
                            v8 = not (dispatch < 22)
                            dispatch = 23
                        end
                    elseif dispatch < 27 then
                        if dispatch < 25 then
                            dispatch = if dispatch < 24 then
                                if playButtonState ~= PlayButtonStates.Loading then 50 else 24
                            else
                                if not a1.hideIfLoading then 26 else 25
                        elseif dispatch < 26 then
                            return nil
                        else
                            hasPlayButtonLoadingSkeletonIxp = FFlagLuaAppPlayButtonLoadingSkeleton
                            dispatch = if not hasPlayButtonLoadingSkeletonIxp then 30 else 27
                        end
                    elseif dispatch < 29 then
                        if dispatch < 28 then
                            hasPlayButtonLoadingSkeletonIxp = not a1.useUIBloxButton
                            dispatch = if not hasPlayButtonLoadingSkeletonIxp then 30 else 28
                        else
                            hasPlayButtonLoadingSkeletonIxp = not FFlagLuaAppUnifyPlayButtonAllSurfacesIxp
                            dispatch = if hasPlayButtonLoadingSkeletonIxp then 30 else 29
                        end
                    elseif dispatch < 30 then
                        hasPlayButtonLoadingSkeletonIxp = a1.hasPlayButtonLoadingSkeletonIxp
                        dispatch = 30
                    else
                        dispatch = if not hasPlayButtonLoadingSkeletonIxp then 49 else 31
                    end
                elseif dispatch < 46 then
                    if dispatch < 38 then
                        if dispatch < 34 then
                            if dispatch < 32 then
                                dispatch = if not FFlagLuaAppUseTokenHeightForPlayButton then 33 else 32
                            elseif dispatch < 33 then
                                v10 = v3
                                dispatch = 36
                            else
                                v11 = ButtonHeightSizeKeyByInputSize[buttonSize] or "Size_1000"
                                v12 = tokens
                                dispatch = if not v12 then 35 else 34
                            end
                        elseif dispatch < 36 then
                            if dispatch < 35 then
                                v12 = tokens.Size[v11]
                                dispatch = 35
                            else
                                v10 = v12
                                dispatch = 36
                            end
                        elseif dispatch < 37 then
                            dispatch = if Fill ~= "Fill" then 38 else 37
                        else
                            v7 = UDim.new(1, 0)
                            dispatch = 39
                        end
                    elseif dispatch < 42 then
                        if dispatch < 40 then
                            if dispatch < 39 then
                                v7 = UDim.new(0, v10)
                                dispatch = 39
                            else
                                v11 = UDim2.new(v7, UDim.new(0, v10))
                                shouldLaunchWhenLoading = FFlagLuaAppUnifyPlayButtonAllSurfacesIxp
                                dispatch = if shouldLaunchWhenLoading then 42 else 40
                            end
                        elseif dispatch < 41 then
                            shouldLaunchWhenLoading = a1.shouldLaunchWhenLoading
                            dispatch = if shouldLaunchWhenLoading then 42 else 41
                        else
                            shouldLaunchWhenLoading = a1.shouldLaunchOnReleaseAfterUnmount
                            dispatch = 42
                        end
                    elseif dispatch < 44 then
                        if dispatch < 43 then
                            createElement_2 = React.createElement
                            v14 = Skeleton
                            v15 = {ZIndex = 2}
                            dispatch = if not shouldLaunchWhenLoading then 44 else 43
                        else
                            v16 = UDim2.fromScale(1, 1)
                            dispatch = 45
                        end
                    elseif dispatch < 45 then
                        v16 = v11
                        dispatch = 45
                    else
                        v15.Size = v16
                        v15.radius = Radius.Medium
                        v13 = createElement_2(v14, v15)
                        dispatch = if not shouldLaunchWhenLoading then 47 else 46
                    end
                elseif dispatch < 54 then
                    if dispatch < 50 then
                        if dispatch < 48 then
                            if dispatch < 47 then
                                createElement_3 = React.createElement
                                v16 = {
                                    Size = v11,
                                    BackgroundTransparency = 1,
                                    BorderSizePixel = 0,
                                    Text = "",
                                    AutoButtonColor = false,
                                    ZIndex = 2,
                                    ref = a1.loadingCaptureRef,
                                }
                                v16[React.Event.Activated] = a1.onPlayButtonActivated
                                v6 = createElement_3(
                                    "TextButton",
                                    v16,
                                    {Skeleton = v13}
                                )
                            else
                                v6 = v13
                            end

                            dispatch = 48
                        elseif dispatch < 49 then
                            v2 = true
                            dispatch = 49
                        else
                            Emphasis = ButtonVariant.Emphasis
                            dispatch = 118
                        end
                    elseif dispatch < 52 then
                        if dispatch < 51 then
                            dispatch = if playButtonState ~= PlayButtonStates.Playable then 73 else 51
                        else
                            Emphasis = ButtonVariant.Emphasis
                            hasJoinTextPlayableButtonIxp = FFlagLuaAppIconTextPlayButton
                            dispatch = if hasJoinTextPlayableButtonIxp then 56 else 52
                        end
                    elseif dispatch < 53 then
                        hasJoinTextPlayableButtonIxp = FFlagLuaAppTextOnlyPlayButton
                        dispatch = if hasJoinTextPlayableButtonIxp then 56 else 53
                    else
                        hasJoinTextPlayableButtonIxp = FFlagLuaAppJoinTextPlayableButton
                        dispatch = if not hasJoinTextPlayableButtonIxp then 56 else 54
                    end
                elseif dispatch < 58 then
                    if dispatch < 56 then
                        if dispatch < 55 then
                            hasJoinTextPlayableButtonIxp = not FFlagLuaAppUnifyPlayButtonAllSurfacesIxp
                            dispatch = if hasJoinTextPlayableButtonIxp then 56 else 55
                        else
                            hasJoinTextPlayableButtonIxp = a1.hasJoinTextPlayableButtonIxp
                            dispatch = 56
                        end
                    elseif dispatch < 57 then
                        dispatch = if not hasJoinTextPlayableButtonIxp then 64 else 57
                    else
                        playableText = a1.playableText
                        dispatch = if playableText then 61 else 58
                    end
                elseif dispatch < 60 then
                    if dispatch < 59 then
                        dispatch = if not FFlagLuaAppUpdatePlayButtonText then 60 else 59
                    else
                        playableText = localized.play
                        dispatch = 61
                    end
                elseif dispatch < 61 then
                    playableText = localized.join
                    dispatch = 61
                else
                    playableText_2 = playableText
                    dispatch = if not FFlagLuaAppIconTextPlayButton then 118 else 62
                end
            elseif dispatch < 93 then
                if dispatch < 77 then
                    if dispatch < 69 then
                        if dispatch < 65 then
                            if dispatch < 63 then
                                dispatch = if a1.hidePlayableIcon then 118 else 63
                            elseif dispatch < 64 then
                                v5 = u81
                                dispatch = 118
                            else
                                dispatch = if FFlagLuaAppIconPlayButton then 67 else 65
                            end
                        elseif dispatch < 67 then
                            if dispatch < 66 then
                                dispatch = if a1.hidePlayableIcon then 67 else 66
                            else
                                v5 = "icons/common/play"
                                dispatch = 67
                            end
                        elseif dispatch < 68 then
                            playableText_2 = a1.playableText
                            dispatch = if not FFlagLuaAppIconPlayButton then 118 else 68
                        else
                            dispatch = if a1.hidePlayableIcon then 118 else 69
                        end
                    elseif dispatch < 73 then
                        if dispatch < 71 then
                            dispatch = if dispatch < 70 then
                                if not playableText_2 then 72 else 70
                            else
                                if playableText_2 == "" then 72 else 71
                        else
                            v5 = if dispatch < 72 then "icons/common/play" else u81
                            dispatch = 118
                        end
                    elseif dispatch < 75 then
                        dispatch = if dispatch < 74 then
                            if not GetFFlagIsSquadEnabled() then 79 else 74
                        else
                            if playButtonState ~= PlayButtonStates.PlayableWithParty then 79 else 75
                    elseif dispatch < 76 then
                        v5 = u83
                        dispatch = if not a1.hideOptionalText then 77 else 76
                    else
                        playableText_2 = nil
                        dispatch = 78
                    end
                elseif dispatch < 85 then
                    if dispatch < 81 then
                        if not (dispatch < 79) then
                            dispatch = if dispatch < 80 then
                                if not GetFFlagIsSquadEnabled() then 85 else 80
                            else
                                if playButtonState ~= PlayButtonStates.WaitingForParty then 85 else 81
                        elseif dispatch < 78 then
                            playableText_2 = localized.joinWithParty
                            dispatch = 78
                        else
                            v24 = true
                            dispatch = 118
                        end
                    elseif dispatch < 83 then
                        if dispatch < 82 then
                            v5 = u83
                            dispatch = if not a1.hideOptionalText then 83 else 82
                        else
                            playableText_2 = nil
                            dispatch = 84
                        end
                    elseif dispatch < 84 then
                        playableText_2 = localized.waitingForParty
                        dispatch = 84
                    else
                        v2 = true
                        v1 = true
                        v24 = true
                        dispatch = 118
                    end
                elseif dispatch < 89 then
                    if dispatch < 87 then
                        dispatch = if dispatch < 86 then
                            if playButtonState ~= PlayButtonStates.PaidAccess then 90 else 86
                        else
                            if not a1.gameProductInfo then 88 else 87
                    elseif dispatch < 88 then
                        price = a1.gameProductInfo.price
                        dispatch = if price then 89 else 88
                    else
                        price = 0
                        dispatch = 89
                    end
                elseif dispatch < 91 then
                    if dispatch < 90 then
                        playableText_2 = tostring(price)
                        Emphasis = ButtonVariant.Emphasis
                        v5 = "icons/common/robux"
                        dispatch = 118
                    else
                        dispatch = if playButtonState ~= PlayButtonStates.FiatPaidAccess then 95 else 91
                    end
                elseif dispatch < 92 then
                    Emphasis = ButtonVariant.Emphasis
                    dispatch = if not a1.gameProductInfo then 93 else 92
                else
                    localizedFiatPrice = a1.gameProductInfo.localizedFiatPrice
                    dispatch = if localizedFiatPrice then 94 else 93
                end
            elseif dispatch < 108 then
                if dispatch < 100 then
                    if dispatch < 96 then
                        if dispatch < 94 then
                            localizedFiatPrice = ""
                            dispatch = 94
                        elseif dispatch < 95 then
                            playableText_2 = a1.fiatText or localizedFiatPrice
                            dispatch = 118
                        else
                            dispatch = if playButtonState ~= PlayButtonStates.DemoMode then 97 else 96
                        end
                    elseif dispatch < 98 then
                        if dispatch < 97 then
                            Emphasis = ButtonVariant.SubEmphasis
                            playableText_2 = localized.playDemo
                            dispatch = 118
                        else
                            dispatch = if not FFlagLuaAppPlayButtonPrivatePT then 100 else 98
                        end
                    elseif dispatch < 99 then
                        dispatch = if playButtonState ~= PlayButtonStates.Playtest then 100 else 99
                    else
                        Emphasis = ButtonVariant.SubEmphasis
                        playableText_2 = localized.playtest
                        dispatch = 118
                    end
                elseif dispatch < 104 then
                    if not (dispatch < 102) then
                        dispatch = if dispatch < 103 then
                            if playButtonState ~= PlayButtonStates.UnplayableOther then 109 else 103
                        else
                            if not a1.hideIfUnplayable then 105 else 104
                    elseif dispatch < 101 then
                        dispatch = if playButtonState ~= PlayButtonStates.ActionNeeded then 102 else 101
                    else
                        Emphasis = ButtonVariant.Emphasis
                        playableText_2 = localized.unlock
                        dispatch = 118
                    end
                elseif dispatch < 106 then
                    if dispatch < 105 then
                        return nil
                    else
                        Emphasis = ButtonVariant.Subtle
                        v5 = "icons/status/unavailable"
                        dispatch = if not a1.hideOptionalText then 107 else 106
                    end
                else
                    playableText_2 = if dispatch < 107 then nil else localized.unavailable
                    dispatch = 108
                end
            elseif dispatch < 116 then
                if dispatch < 112 then
                    if dispatch < 110 then
                        if dispatch < 109 then
                            v2 = true
                            dispatch = 118
                        else
                            dispatch = if not FFlagEnableGameJoinEarlyAccess then 117 else 110
                        end
                    elseif dispatch < 111 then
                        dispatch = if playButtonState ~= PlayButtonStates.EarlyAccessLocked then
                            117
                        else
                            111
                    else
                        Emphasis = ButtonVariant.Subtle
                        dispatch = if not v8 then 113 else 112
                    end
                elseif dispatch < 114 then
                    if dispatch < 113 then
                        playableText_2 = nil
                        dispatch = 116
                    else
                        earlyAccessCaption = a1.earlyAccessCaption
                        dispatch = if earlyAccessCaption then 115 else 114
                    end
                elseif dispatch < 115 then
                    earlyAccessCaption = localized.earlyAccess
                    dispatch = 115
                else
                    playableText_2 = earlyAccessCaption
                    dispatch = 116
                end
            elseif dispatch < 120 then
                if not (dispatch < 118) then
                    dispatch = if dispatch < 119 then
                        if not v24 then 135 else 119
                    else
                        if FFlagLuaAppUseTokenHeightForPlayButton then 124 else 120
                else
                    if dispatch < 117 then
                        v2 = true
                    else
                        error("invalid play button state!")
                    end

                    dispatch = 118
                end
            elseif dispatch < 122 then
                if dispatch < 121 then
                    v10 = ButtonHeightSizeKeyByInputSize[buttonSize] or "Size_1000"
                    dispatch = if not tokens then 123 else 121
                else
                    dispatch = if not tokens.Size[v10] then 123 else 122
                end
            else
                v3 = if dispatch < 123 then tokens.Size[v10] else 40
                dispatch = 124
            end
        elseif dispatch < 186 then
            if dispatch < 155 then
                if dispatch < 139 then
                    if dispatch < 131 then
                        if dispatch < 127 then
                            if dispatch < 125 then
                                createElement_4 = React.createElement
                                v11 = ComboButton
                                v12 = {size = UDim2.new(1, 0, 0, v3)}
                                v13 = {icon = v5, text = playableText_2, isDisabled = v2}
                                dispatch = if v2 then 126 else 125
                            else
                                v14 = if dispatch < 126 then
                                    onPlayButtonActivated
                                else
                                    function() -- Line: 329
                                    end
                                dispatch = 127
                            end
                        elseif dispatch < 129 then
                            if dispatch < 128 then
                                v13.onActivated = v14
                                v12.button = v13
                                v13 = {}
                                dispatch = if not FFlagLuaAppUnifiedPlayButtonSquadMenuDirection then 130 else 128
                            else
                                dispatch = if a1.squadButtonMenuDirection ~= MenuDirection.Down then
                                    130
                                else
                                    129
                            end
                        else
                            v14 = if dispatch < 130 then u85 else u84
                            dispatch = 131
                        end
                    elseif dispatch < 135 then
                        if dispatch < 133 then
                            if dispatch < 132 then
                                v13.icon = v14
                                v13.isDisabled = v1
                                dispatch = if v1 then 133 else 132
                            else
                                onPlaySquadButtonActivated = a1.onPlaySquadButtonActivated
                                dispatch = 134
                            end
                        elseif dispatch < 134 then
                            function onPlaySquadButtonActivated() -- Line: 337
                            end

                            dispatch = 134
                        else
                            v13.onActivated = onPlaySquadButtonActivated
                            v12.overflow = v13
                            v12.testId = a1.testId
                            v9 = createElement_4(v11, v12)
                            dispatch = 216
                        end
                    elseif dispatch < 137 then
                        dispatch = if dispatch < 136 then
                            if not a1.useUIBloxButton then 179 else 136
                        else
                            if FFlagLuaAppUseTokenHeightForPlayButton then 141 else 137
                    elseif dispatch < 138 then
                        v10 = ButtonHeightSizeKeyByInputSize[buttonSize] or "Size_1000"
                        dispatch = if not tokens then 140 else 138
                    else
                        dispatch = if not tokens.Size[v10] then 140 else 139
                    end
                elseif dispatch < 147 then
                    if dispatch < 143 then
                        if dispatch < 141 then
                            v3 = if dispatch < 140 then tokens.Size[v10] else 40
                            dispatch = 141
                        elseif dispatch < 142 then
                            dispatch = if Fill == "Fit" then 143 else 142
                        else
                            v10 = false
                            dispatch = 144
                        end
                    elseif dispatch < 145 then
                        if dispatch < 144 then
                            v10 = true
                            dispatch = 144
                        else
                            dispatch = if not v10 then 146 else 145
                        end
                    else
                        v11 = if dispatch < 146 then
                            UDim2.new(0, 0, 0, v3)
                        else
                            UDim2.new(1, 0, 0, v3)
                        dispatch = 147
                    end
                elseif dispatch < 151 then
                    if dispatch < 149 then
                        if dispatch < 148 then
                            dispatch = if playButtonState == PlayButtonStates.Loading then 149 else 148
                        else
                            v12 = false
                            dispatch = 150
                        end
                    elseif dispatch < 150 then
                        v12 = true
                        dispatch = 150
                    else
                        dispatch = if Emphasis ~= ButtonVariant.SubEmphasis then 152 else 151
                    end
                elseif dispatch < 153 then
                    if dispatch < 152 then
                        PrimarySystem = ButtonType.PrimarySystem
                        dispatch = 155
                    else
                        dispatch = if Emphasis ~= ButtonVariant.Subtle then 154 else 153
                    end
                else
                    PrimarySystem = if dispatch < 154 then
                        ButtonType.Secondary
                    else
                        ButtonType.PrimaryContextual
                    dispatch = 155
                end
            elseif dispatch < 170 then
                if dispatch < 162 then
                    if dispatch < 158 then
                        if dispatch < 156 then
                            dispatch = if v5 ~= u81 then 157 else 156
                        else
                            v14 = if dispatch < 157 then u83 else v5
                            dispatch = 158
                        end
                    elseif dispatch < 160 then
                        if dispatch < 159 then
                            dispatch = if type(v14) ~= "string" then 160 else 159
                        else
                            v14 = Images[v14]
                            dispatch = 160
                        end
                    elseif dispatch < 161 then
                        createElement_5 = React.createElement
                        v16 = Button
                        v17 = {
                            size = v11,
                            fitContent = v10,
                            buttonType = PrimarySystem,
                            icon = v14,
                            text = playableText_2,
                            isLoading = v12 or v8,
                            isDisabled = v2 or v12,
                            userInteractionEnabled = not (v2 or v12),
                        }
                        dispatch = if v2 then 163 else 161
                    else
                        dispatch = if v12 then 163 else 162
                    end
                elseif dispatch < 166 then
                    if dispatch < 164 then
                        v18 = if dispatch < 163 then onPlayButtonActivated else u86
                        dispatch = 164
                    elseif dispatch < 165 then
                        v17.onActivated = v18
                        dispatch = if not FFlagLuaAppMediaGalleryGamepadSupport then 166 else 165
                    else
                        playButtonCaptureRef_2 = v23
                        dispatch = 167
                    end
                elseif dispatch < 168 then
                    if dispatch < 167 then
                        playButtonCaptureRef_2 = a1.playButtonCaptureRef
                        dispatch = 167
                    else
                        v17.ref = playButtonCaptureRef_2
                        Tag = React.Tag
                        dispatch = if not a1.testId then 169 else 168
                    end
                else
                    v19 = if dispatch < 169 then ("data-testid=%*"):format(a1.testId) else nil
                    dispatch = 170
                end
            elseif dispatch < 178 then
                if dispatch < 174 then
                    if dispatch < 172 then
                        if dispatch < 171 then
                            v17[Tag] = v19
                            dispatch = if GetFFlagUIBloxUseFoundationButton() then 172 else 171
                        else
                            dispatch = if not FFlagLuaAppPlayButtonOptOutFoundationButton then 173 else 172
                        end
                    else
                        v18 = if dispatch < 173 then true else nil
                        dispatch = 174
                    end
                elseif not (dispatch < 176) then
                    dispatch = if dispatch < 177 then
                        if not a1.shouldLaunchOnReleaseAfterUnmount then 216 else 177
                    else
                        if not v12 then 216 else 178
                elseif dispatch < 175 then
                    v17.DO_NOT_USE_useUIBloxButton = v18
                    v9 = createElement_5(v16, v17)
                    dispatch = if FFlagLuaAppUnifyPlayButtonAllSurfacesIxp then 177 else 175
                else
                    dispatch = if a1.shouldLaunchWhenLoading then 177 else 176
                end
            elseif dispatch < 182 then
                if dispatch < 180 then
                    if dispatch < 179 then
                        createElement_6 = React.createElement
                        v17 = {
                            Size = v11,
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Text = "",
                            AutoButtonColor = false,
                            ZIndex = 2,
                            ref = a1.loadingCaptureRef,
                        }
                        v17[React.Event.Activated] = a1.onPlayButtonActivated
                        v6 = createElement_6("TextButton", v17)
                        dispatch = 216
                    else
                        dispatch = if not FFlagLuaAppIconPlayButton then 186 else 180
                    end
                elseif dispatch < 181 then
                    dispatch = if playableText_2 == nil then 182 else 181
                else
                    v10 = false
                    dispatch = if playableText_2 ~= "" then 187 else 182
                end
            elseif dispatch < 184 then
                if dispatch < 183 then
                    dispatch = if v5 ~= nil then 184 else 183
                else
                    v10 = false
                    dispatch = 185
                end
            elseif dispatch < 185 then
                v10 = true
                dispatch = 185
            else
                dispatch = 187
            end
        elseif dispatch < 217 then
            if dispatch < 201 then
                if dispatch < 193 then
                    if dispatch < 189 then
                        if dispatch < 187 then
                            v10 = nil
                            dispatch = 187
                        else
                            dispatch = if dispatch < 188 then
                                if not FFlagLuaAppIconPlayButton then 202 else 188
                            else
                                if not FFlagLuaAppUnifyPlayButtonAllSurfacesIxp then 190 else 189
                        end
                    elseif dispatch < 191 then
                        dispatch = if dispatch < 190 then
                            if not a1.hasIconPlayButtonIxp then 202 else 190
                        else
                            if not v10 then 202 else 191
                    elseif dispatch < 192 then
                        createElement_7 = React.createElement
                        v12 = IconButton
                        v13 = {icon = v5, variant = Emphasis, size = buttonSize}
                        dispatch = if not FFlagLuaAppPlayButtonLoadingSkeleton then 194 else 192
                    else
                        dispatch = if playButtonState ~= PlayButtonStates.Loading then 194 else 193
                    end
                elseif dispatch < 197 then
                    if dispatch < 195 then
                        v14 = if dispatch < 194 then v7 else nil
                        dispatch = 195
                    elseif dispatch < 196 then
                        v13.width = v14
                        v13.fillBehavior = Fill
                        v13.isDisabled = v2
                        dispatch = if v2 then 197 else 196
                    else
                        v14 = onPlayButtonActivated
                        dispatch = 198
                    end
                elseif dispatch < 199 then
                    if dispatch < 198 then
                        v14 = u86
                        dispatch = 198
                    else
                        v13.onActivated = v14
                        dispatch = if not FFlagLuaAppMediaGalleryGamepadSupport then 200 else 199
                    end
                else
                    playButtonCaptureRef_3 = if dispatch < 200 then v23 else a1.playButtonCaptureRef
                    dispatch = 201
                end
            elseif dispatch < 209 then
                if dispatch < 205 then
                    if dispatch < 203 then
                        if dispatch < 202 then
                            v13.ref = playButtonCaptureRef_3
                            v13.testId = a1.testId
                            v9 = createElement_7(v12, v13)
                            dispatch = 216
                        else
                            createElement_8 = React.createElement
                            v12 = Button_2
                            v13 = {
                                icon = v5,
                                text = playableText_2,
                                variant = Emphasis,
                                size = buttonSize,
                            }
                            dispatch = if not FFlagLuaAppPlayButtonLoadingSkeleton then 205 else 203
                        end
                    elseif dispatch < 204 then
                        dispatch = if playButtonState ~= PlayButtonStates.Loading then 205 else 204
                    else
                        v14 = v7
                        dispatch = 206
                    end
                elseif dispatch < 207 then
                    if dispatch < 206 then
                        v14 = nil
                        dispatch = 206
                    else
                        v13.width = v14
                        v13.fillBehavior = Fill
                        dispatch = if not v8 then 208 else 207
                    end
                else
                    v14 = if dispatch < 208 then true else nil
                    dispatch = 209
                end
            elseif dispatch < 213 then
                if dispatch < 211 then
                    if dispatch < 210 then
                        v13.isLoading = v14
                        v13.isDisabled = v2
                        dispatch = if v2 then 211 else 210
                    else
                        v14 = onPlayButtonActivated
                        dispatch = 212
                    end
                elseif dispatch < 212 then
                    v14 = u86
                    dispatch = 212
                else
                    v13.onActivated = v14
                    dispatch = if not FFlagLuaAppMediaGalleryGamepadSupport then 214 else 213
                end
            elseif dispatch < 215 then
                playButtonCaptureRef_4 = if dispatch < 214 then v23 else a1.playButtonCaptureRef
                dispatch = 215
            elseif dispatch < 216 then
                v13.ref = playButtonCaptureRef_4
                v13.testId = a1.testId
                v9 = createElement_8(v12, v13)
                dispatch = 216
            else
                createElement_9 = React.createElement
                v11 = "Frame"
                v12 = {}
                dispatch = if not FFlagEnableGameJoinEarlyAccess then 219 else 217
            end
        elseif dispatch < 233 then
            if dispatch < 225 then
                if dispatch < 221 then
                    if dispatch < 219 then
                        if dispatch < 218 then
                            dispatch = if not v20 then 219 else 218
                        else
                            v13 = v22
                            dispatch = 220
                        end
                    elseif dispatch < 220 then
                        v13 = nil
                        dispatch = 220
                    else
                        v12.ref = v13
                        v12.LayoutOrder = a1.LayoutOrder
                        v12.Position = a1.Position
                        dispatch = if not FFlagLuaAppUseTokenHeightForPlayButton then 227 else 221
                    end
                elseif dispatch < 223 then
                    if dispatch < 222 then
                        new = UDim2.new
                        dispatch = if not a1.width then 223 else 222
                    else
                        width = a1.width
                        dispatch = 226
                    end
                elseif dispatch < 224 then
                    dispatch = if Fill ~= "Fill" then 225 else 224
                else
                    width = UDim.new(1, 0)
                    dispatch = 226
                end
            elseif dispatch < 229 then
                if dispatch < 227 then
                    if dispatch < 226 then
                        width = UDim.new(0, 0)
                        dispatch = 226
                    else
                        v13 = new(width, UDim.new(0, v3))
                        dispatch = 232
                    end
                elseif dispatch < 228 then
                    dispatch = if not a1.width then 229 else 228
                else
                    v13 = UDim2.new(a1.width, UDim.new(0, 0))
                    dispatch = 232
                end
            elseif dispatch < 231 then
                if dispatch < 230 then
                    dispatch = if Fill ~= "Fill" then 231 else 230
                else
                    v13 = UDim2.new(1, 0, 1, 0)
                    dispatch = 232
                end
            elseif dispatch < 232 then
                v13 = nil
                dispatch = 232
            else
                v12.Size = v13
                dispatch = if not FFlagLuaAppUseTokenHeightForPlayButton then 236 else 233
            end
        elseif dispatch < 241 then
            if dispatch < 237 then
                if dispatch < 235 then
                    if dispatch < 234 then
                        dispatch = if Fill ~= "Fill" then 235 else 234
                    else
                        X = nil
                        dispatch = 239
                    end
                elseif dispatch < 236 then
                    X = Enum.AutomaticSize.X
                    dispatch = 239
                else
                    dispatch = if Fill ~= "Fill" then 238 else 237
                end
            elseif dispatch < 239 then
                X = if dispatch < 238 then Enum.AutomaticSize.Y else Enum.AutomaticSize.XY
                dispatch = 239
            elseif dispatch < 240 then
                v12.AutomaticSize = X
                v12.BackgroundTransparency = 1
                v12.BorderSizePixel = 0
                Tag_2 = React.Tag
                dispatch = if not FFlagLuaAppMediaGalleryGamepadSupport then 241 else 240
            else
                tag_2 = nil
                dispatch = 242
            end
        elseif dispatch < 245 then
            if dispatch < 243 then
                if dispatch < 242 then
                    tag_2 = a1.tag
                    dispatch = 242
                else
                    v12[Tag_2] = tag_2
                    v13 = {}
                    dispatch = if playButtonState ~= PlayButtonStates.Loading then 244 else 243
                end
            else
                v14 = if dispatch < 244 then v6 else nil
                dispatch = 245
            end
        elseif not (dispatch < 247) then
            if not (dispatch < 248) then
                v13.EarlyAccessTooltip = v14
                return createElement_9(v11, v12, v13)
            end

            v14 = nil
            dispatch = 248
        elseif dispatch < 246 then
            v13.LoadingSkeleton = v14
            v13.PlayButton = v9
            dispatch = if not FFlagEnableGameJoinEarlyAccess then 247 else 246
        else
            v14 = v21
            dispatch = 248
        end
    end
end)