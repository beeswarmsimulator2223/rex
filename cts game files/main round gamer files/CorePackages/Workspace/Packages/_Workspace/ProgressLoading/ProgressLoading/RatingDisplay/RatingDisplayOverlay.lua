-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.RatingDisplay.RatingDisplayOverlay
-- Decompile time: 8.52 ms

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local InExperienceLocales = require(Parent.InExperienceLocales)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local RatingBadgeView = require(script.Parent.RatingBadgeView)

require(script.Parent.RatingDisplayTypes)

local useRatingBadgeViewModel = require(script.Parent.useRatingBadgeViewModel)
local LocalizationService = game:GetService("LocalizationService")

local function OverlayBadge(a1)
    -- Line: 26
    -- upvalues: useRatingBadgeViewModel (val), SignalsReact (val), React (val), Foundation (val), RatingBadgeView (val)
    -- types: a1: table
    local v1 = useRatingBadgeViewModel(a1.controller)
    local v2 = SignalsReact.useSignalState(a1.getVariant)
    local v3 = SignalsReact.useSignalState(a1.getCompact)
    local v4 = SignalsReact.useSignalState(a1.getCarried)

    return React.createElement(
        Foundation.View,
        {tag = "size-full-full padding-bottom-large"},
        {
            Holder = React.createElement(
                Foundation.View,
                {
                    Visible = false,
                    testId = "rating-display-overlay",
                    tag = {
                        ["auto-xy"] = true,
                        ["anchor-bottom-center"] = v4,
                        ["anchor-center-center"] = not v4,
                    },
                    Position = if not v4 then nil else UDim2.fromScale(0.5, 1),
                    ref = a1.holderRef,
                },
                {
                    Badge = if not v1.content then
                        nil
                    else
                        React.createElement(
                            RatingBadgeView,
                            {
                                variant = if not v4 then v2 else "Card",
                                compact = v3,
                                content = v1.content,
                                fade = SignalsReact.useSignalBinding(a1.getFade),
                                onPresented = v1.onPresented,
                            }
                        ),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 67
    -- upvalues: React (val), InExperienceLocales (val), LocalizationService (val), Foundation (val), Localization (val)
    -- upvalues: OverlayBadge (val)
    -- types: a1: table
    return React.createElement(
        Foundation.FoundationProvider,
        {colorMode = Foundation.Enums.ColorMode.Dark},
        {
            Localization = React.createElement(
                Localization.LocalizationProvider,
                {
                    localization = React.useMemo(
                        function() -- Line: 68; upvalues: InExperienceLocales (upval), LocalizationService (upval)
                            return InExperienceLocales.Localization.new(LocalizationService.RobloxLocaleId)
                        end,
                        {}
                    ),
                },
                {Badge = React.createElement(OverlayBadge, a1)}
            ),
        }
    )
end