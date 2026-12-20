-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.TiltLoadingScreen.TiltLoadingScreenContent
-- Decompile time: 8.04 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local React = require(Parent.React)
local TiltLoadingScreenView = require(script.Parent.TiltLoadingScreenView)
local useTiltLoadingScreenViewModel = require(script.Parent.Hooks.useTiltLoadingScreenViewModel)
local useLoadingScreenAnimation = require(script.Parent.Hooks.useLoadingScreenAnimation)
local useScreenSize = require(script.Parent.Hooks.useScreenSize)
local useViewportSettled = require(script.Parent.Hooks.useViewportSettled)
local FFlagLoadingScreenMilestones = require(Parent.SharedFlags).FFlagLoadingScreenMilestones
local FFlagTiltLoadingScreenCompactLandscapeKeyart = require(ProgressLoading.Flags.FFlagTiltLoadingScreenCompactLandscapeKeyart)
local FFlagTiltLoadingScreenDelayCancelButton = require(ProgressLoading.Flags.FFlagTiltLoadingScreenDelayCancelButton)
local FFlagLoadingScreenRatingBadge = require(Parent.SharedFlags).FFlagLoadingScreenRatingBadge

require(ProgressLoading.LoadingScreenMilestones.Types)

local ContentId = require(ProgressLoading.LoadingScreenMilestones.Constants).ContentId
require(script.Parent.Types)

return React.memo(function(a1)
    -- Line: 25
    -- upvalues: useScreenSize (val), useTiltLoadingScreenViewModel (val), useViewportSettled (val)
    -- upvalues: FFlagLoadingScreenMilestones (val), React (val), ContentId (val), useLoadingScreenAnimation (val)
    -- upvalues: TiltLoadingScreenView (val), FFlagTiltLoadingScreenCompactLandscapeKeyart (val)
    -- upvalues: FFlagTiltLoadingScreenDelayCancelButton (val), FFlagLoadingScreenRatingBadge (val)
    local u77, v1
    local v2 = useScreenSize()
    local v3 = useTiltLoadingScreenViewModel(a1.placeId, v2, a1.destinationUniverseId, a1.getJoiningUniverseId)
    local v4 = useViewportSettled(v2)
    local v5 = nil
    local v6 = nil

    if FFlagLoadingScreenMilestones then
        local v7, v8 = React.useState(nil)
        v5 = v7
        v6 = v8
    end

    local u27 = FFlagLoadingScreenMilestones

    if u27 then
        u27 = v4

        if u27 then
            u27 = not a1.isDismissing
        end
    end

    local u35 = false

    if v3.gameData ~= nil then
        u35 = v3.gameData.name ~= ""
    end

    local u42 = false

    if v3.gameData ~= nil then
        u42 = v3.gameData.creator ~= ""
    end

    local u51 = false

    if v5 ~= nil then
        u51 = v5 == v3.thumbnailUrl
    end

    if not FFlagLoadingScreenMilestones then
        u77 = nil
    else
        local useCallback = React.useCallback
        v1 = {u27, u35, u42, u51, a1.milestones}
        u77 = useCallback(
            function(a1_2)
                -- Line: 43
                -- upvalues: a1 (val), ContentId (upval), u35 (val), u42 (val), u51 (val), u27 (val)
                local v1
                local milestones = a1.milestones

                if a1_2 == ContentId.Title then
                    v1 = u35

                    if not v1 then
                        if a1_2 ~= ContentId.Creator then
                            v1 = false

                            if a1_2 == ContentId.Thumbnail then
                                v1 = u51
                            end
                        else
                            v1 = u42

                            if not v1 then
                                v1 = false

                                if a1_2 == ContentId.Thumbnail then
                                    v1 = u51
                                end
                            end
                        end
                    end
                elseif a1_2 ~= ContentId.Creator then
                    v1 = false

                    if a1_2 == ContentId.Thumbnail then
                        v1 = u51
                    end
                else
                    v1 = u42

                    if not v1 then
                        v1 = false

                        if a1_2 == ContentId.Thumbnail then
                            v1 = u51
                        end
                    end
                end

                if v1 and u27 and milestones then
                    milestones.contentVisible(a1_2)
                end
            end,
            v1
        )
    end

    v1 = {reducedMotion = a1.reducedMotion}
    local v9 = false

    if v3.gameData ~= nil then
        v9 = v4
    end

    v1.contentReady = v9
    v1.isDismissing = a1.isDismissing
    v1.onEnterComplete = a1.onEnterComplete
    v1.onContentRevealComplete = u77
    local u100 = useLoadingScreenAnimation(v1)

    if FFlagLoadingScreenMilestones then
        local v10 = {u100, u77}
        React.useEffect(
            function() -- Line: 62; upvalues: u100 (val), u77 (val), ContentId (upval)
                if u100.title.reveal:getValue() == 1 and u77 then
                    u77(ContentId.Title)
                end

                if u100.creator.reveal:getValue() == 1 and u77 then
                    u77(ContentId.Creator)
                end

                if u100.keyart.coverTransparency:getValue() == 1 and u77 then
                    u77(ContentId.Thumbnail)
                end
            end,
            v10
        )
    end

    return React.createElement(
        TiltLoadingScreenView,
        {
            isMobile = v3.isMobile,
            isCompactKeyart = if not FFlagTiltLoadingScreenCompactLandscapeKeyart then nil else v3.isCompactKeyart,
            isDirectionalInput = a1.isDirectionalInput,
            gamepadCancelIcon = a1.gamepadCancelIcon,
            showCancelButton = if not FFlagTiltLoadingScreenDelayCancelButton then nil else a1.showCancelButton,
            chromeReveal = a1.chromeReveal,
            animation = u100,
            gameData = v3.gameData,
            thumbnailUrl = v3.thumbnailUrl,
            onThumbnailLoaded = if not FFlagLoadingScreenMilestones then nil else v6,
            isAutoTranslated = v3.isAutoTranslated,
            statusPanel = v3.statusPanel,
            onCancel = a1.onCancel,
            safeAreaInsets = a1.safeAreaInsets,
            showContent = v4,
            ratingDisplay = if not FFlagLoadingScreenRatingBadge then nil else a1.ratingDisplay,
        }
    )
end)