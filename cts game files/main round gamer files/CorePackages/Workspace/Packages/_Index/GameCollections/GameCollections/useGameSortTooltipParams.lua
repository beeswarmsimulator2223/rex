-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.useGameSortTooltipParams
-- Decompile time: 3.30 ms

local Parent = script:FindFirstAncestor("GameCollections").Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local CloseCentralOverlay = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local Responsive = require(Parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local GameTopicIds = require(Parent.DiscoveryTypes).GameTopicIds
local OpenInfoPeekView = require(Parent.DiscoveryRouting).OpenInfoPeekView
local OpenCloseOnlyInteractiveAlert = (require(Parent.DiscoveryRouting)).OpenCloseOnlyInteractiveAlert

local function isSponsoredSort(a1, a2) -- Line: 15; upvalues: GameTopicIds (val); types: a2: boolean
    if a2 then
        if a1 and a1.topicId == GameTopicIds.Sponsored then
            return true
        end

        return false
    end

    if a1 and a1.gameSetTypeId == "27" then
        return true
    end

    return false
end

return function(a1, a2, a3)
    -- Line: 31
    -- upvalues: useDispatch (val), useLocalization (val), usePreferredInput (val), GameTopicIds (val), React (val)
    -- upvalues: Responsive (val), OpenInfoPeekView (val), OpenCloseOnlyInteractiveAlert (val)
    -- upvalues: CloseCentralOverlay (val)
    -- types: a2: boolean, a3: string?
    local displayName, v1
    local u68 = useDispatch()
    local v2 = useLocalization({
        SponsoredDisclosure = "CoreScripts.Ads.Label.SponsoredAdsDisclosureStatic",
        SponsoredTitle = "CoreScripts.Ads.Label.SponsoredAds",
    })
    local u69 = usePreferredInput()
    local SponsoredDisclosure = v2.SponsoredDisclosure
    local SponsoredTitle = v2.SponsoredTitle
    local u26 = if not (if not a2 then
        if not a1 then false else not (a1.gameSetTypeId ~= "27")
    else
        if not a1 then false else not (a1.topicId ~= GameTopicIds.Sponsored)) then
        a3
    else
        if a3 ~= nil then a3 else SponsoredDisclosure

    if v1 then
        displayName = SponsoredTitle
    elseif not a1 then
        displayName = ""
    else
        displayName = a1.displayName

        if not displayName then
            displayName = ""
        end
    end

    local v3 = {displayName, u26, u69}

    return React.useCallback(
        function()
            -- Line: 44
            -- upvalues: u69 (val), Responsive (upval), u68 (val), OpenInfoPeekView (upval), displayName (val)
            -- upvalues: u26 (val), OpenCloseOnlyInteractiveAlert (upval), CloseCentralOverlay (upval)
            if u69 == Responsive.Input.Touch then
                u68(OpenInfoPeekView(displayName, u26))
                return
            end

            u68(
                OpenCloseOnlyInteractiveAlert(
                    displayName,
                    u26,
                    function() -- Line: 48; upvalues: u68 (upval), CloseCentralOverlay (upval)
                        return u68(CloseCentralOverlay())
                    end
                )
            )
        end,
        v3
    ), u26
end