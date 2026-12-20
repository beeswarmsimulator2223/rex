-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AdLabel.AdLabel.AdLabel
-- Decompile time: 3.33 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local Icon = Foundation.Icon
local View = Foundation.View
local Text = Foundation.Text
local Menu = Foundation.Menu
local Enums = Foundation.Enums
local WhyThisAdModal = require(Parent_2.WhyThisAdModal)
local AdDisclosureTelemetry = require(Parent_2.AdDisclosureTelemetry)
local useLocalization = Localization.Hooks.useLocalization

return React.memo(function(a1)
    -- Line: 23
    -- upvalues: useLocalization (val), Enums (val), React (val), AdDisclosureTelemetry (val), View (val), Menu (val)
    -- upvalues: Text (val), Icon (val), WhyThisAdModal (val)
    -- types: a1: table
    local v1
    local v2 = useLocalization({
        adLabel = "Feature.EnhancedVideo.Label.Ad",
        whyThisAdLabel = "Feature.GameDetails.Action.WhyThisAd",
        errorAdDisclosureText = "Feature.GameDetails.Message.SponsoredDisclosure.Error",
    })
    local v3 = {{id = "whyThisAd", icon = Enums.IconName.CircleI, text = v2.whyThisAdLabel}}
    local u13, u14 = React.useState(false)
    local v4, u19 = React.useState(false)

    local function toggleMenu(a1)
        -- Line: 37
        -- upvalues: AdDisclosureTelemetry (upval), u14 (val)
        -- types: a1: boolean
        AdDisclosureTelemetry.logAdDisclosureMenuToggled(a1)
        u14(a1)
    end

    local function toggleWhyThisAdModal(a1)
        -- Line: 42
        -- upvalues: AdDisclosureTelemetry (upval), u19 (val)
        -- types: a1: boolean
        AdDisclosureTelemetry.logAdDisclosureWhyThisAdToggled(a1)
        u19(a1)
    end

    local createElement = React.createElement
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -10, 1, 0),
        isOpen = u13,
        items = v3,
        size = Enums.InputSize.Medium,
        align = Enums.PopoverAlign.End,
        width = UDim.new(0, 180),
        onPressedOutside = function() -- Line: 58; upvalues: AdDisclosureTelemetry (upval), u14 (val)
            AdDisclosureTelemetry.logAdDisclosureMenuToggled(false)
            u14(false)
        end,
        onActivated = function(a1_2) -- Line: 61; upvalues: AdDisclosureTelemetry (upval), u14 (val), u19 (val), a1 (val)
            if a1_2 == "whyThisAd" then
                AdDisclosureTelemetry.logAdDisclosureMenuToggled(false)
                u14(false)
                AdDisclosureTelemetry.logAdDisclosureWhyThisAdToggled(true)
                u19(true)
                a1.sendPauseEvent()
            end
        end,
    }
    v5.Menu = createElement_2(
        Menu,
        v6,
        {
            AdLabel = React.createElement(
                View,
                {
                    tag = "row align-x-center align-y-center size-1300-600 stroke-standard stroke-default radius-small bg-over-media-100",
                    onActivated = function() -- Line: 71; upvalues: u13 (val), AdDisclosureTelemetry (upval), u14 (val)
                        local v1 = not u13
                        AdDisclosureTelemetry.logAdDisclosureMenuToggled(v1)
                        u14(v1)
                    end,
                },
                {
                    AdText = React.createElement(
                        Text,
                        {
                            tag = "size-0-full auto-x text-label-small",
                            LayoutOrder = 1,
                            Text = v2.adLabel,
                        }
                    ),
                    TrailingIconWrapper = React.createElement(
                        View,
                        {tag = "auto-xy padding-left-small", LayoutOrder = 2},
                        {
                            MoreIcon = React.createElement(
                                Icon,
                                {
                                    name = Enums.IconName.CircleThreeDotsHorizontal,
                                    size = Enums.IconSize.XSmall,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )

    if not v4 then
        v1 = nil
    else
        local createElement_7 = React.createElement
        v6 = {}
        local adDisclosureText = if a1.adDisclosureText == nil then
            v2.errorAdDisclosureText
        else
            if a1.adDisclosureText == "" then v2.errorAdDisclosureText else a1.adDisclosureText
        v6.adDisclosureBody = adDisclosureText
        v6.showAdPreferencesUrl = a1.showAdPreferencesUrl

        function v6.onClose() -- Line: 97; upvalues: AdDisclosureTelemetry (upval), u19 (val)
            AdDisclosureTelemetry.logAdDisclosureWhyThisAdToggled(false)
            u19(false)
        end

        v1 = createElement_7(WhyThisAdModal, v6)
    end

    v5.WhyThisAdModal = v1

    return createElement(
        View,
        {tag = "size-full margin-bottom-medium"},
        v5
    )
end)