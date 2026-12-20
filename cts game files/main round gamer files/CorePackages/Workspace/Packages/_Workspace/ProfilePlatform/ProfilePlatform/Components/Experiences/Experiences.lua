-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Experiences.Experiences
-- Decompile time: 9.23 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local TelemetryService = game:GetService("TelemetryService")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactAnalyticsCommonGameEvents = require(Parent.RoactServiceTags).RoactAnalyticsCommonGameEvents
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local ContentType = require(Parent.UnifiedLogging).ContentType
local Cryo = require(Parent.Cryo)
local SquareCollectionGridView = require(ProfilePlatform.BaseComponents.CollectionGridViews.SquareCollectionGridView)
local Enums = require(ProfilePlatform.Common.Enums)
local useRenderExperienceTile = require(ProfilePlatform.Hooks.Tiles.useRenderExperienceTile)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local formatExperienceDetailsForImpressions = require(ProfilePlatform.Hooks.formatExperienceDetailsForImpressions)
local useGenerateImpressionsTag = require(ProfilePlatform.Hooks.useGenerateImpressionsTag)
local useSendItemImpressions = require(ProfilePlatform.Hooks.useSendItemImpressions)
local EventNames = require(ProfilePlatform.Analytics.EventNames)

require(ProfilePlatform.Common.Types)

local AppPage = require(Parent.RobloxAppEnums).AppPage
local useTextSizeOffset = require(Parent.Foundation).Hooks.useTextSizeOffset
local u94 = game:DefineFastInt("CommunityProfileAffiliatedExperienceTelemetryThrottlePermyriad", 0)

local function getTextSizeAdjustedSquareExperienceTileHeight(a1) -- Line: 40; types: a1: number
    return function(a1_2) -- Line: 41; upvalues: a1 (val); types: a1_2: number
        return a1_2 + 80 + a1 * 3
    end
end

return function(a1)
    -- Line: 46
    -- upvalues: useTextSizeOffset (val), React (val), useProfileAnalyticsContext (val), useProfileWrapperContext (val)
    -- upvalues: useRoactService (val), RoactAnalyticsCommonGameEvents (val), useGenerateImpressionsTag (val)
    -- upvalues: Enums (val), formatExperienceDetailsForImpressions (val), useSendItemImpressions (val)
    -- upvalues: ContentType (val), EventNames (val), u94 (val), TelemetryService (val), AppPage (val)
    -- upvalues: useRenderExperienceTile (val), useLocalization (val), TextKeys (val), Cryo (val)
    -- upvalues: SquareCollectionGridView (val)
    -- types: a1: table
    local experienceDetails = a1.experienceDetails
    local u6 = useTextSizeOffset()
    local v1 = {u6}
    local v2 = React.useMemo(
        function() -- Line: 50; upvalues: u6 (ref)
            local u0 = u6
            return function(a1) -- Line: 41; upvalues: u0 (val); types: a1: number
                return a1 + 80 + u0 * 3
            end
        end,
        v1
    )
    local u15 = useProfileAnalyticsContext()
    local u17 = useProfileWrapperContext()
    local u20 = useRoactService(RoactAnalyticsCommonGameEvents)
    local v3 = useGenerateImpressionsTag(Enums.Components.Experiences)
    local v4 = {experienceDetails}
    local v5 = useSendItemImpressions(
        React.useMemo(
            function() -- Line: 58; upvalues: formatExperienceDetailsForImpressions (upval), experienceDetails (val)
                return formatExperienceDetailsForImpressions(experienceDetails)
            end,
            v4
        ),
        3,
        ContentType.Game,
        a1.layoutOrder,
        Enums.Components.Experiences
    )
    local useCallback = React.useCallback
    local v6 = {u15, experienceDetails, u20, a1.layoutOrder}
    local v7 = useRenderExperienceTile(
        v3,
        "ProfileExperienceTile",
        useCallback(
            function(a1_2, a2, a3)
                -- Line: 70
                -- upvalues: u15 (val), EventNames (upval), u94 (upval), u17 (val), TelemetryService (upval)
                -- upvalues: experienceDetails (val), u20 (val), AppPage (upval), a1 (val)
                -- types: a2: number, a3: number?
                u15.fireAnalyticsEvent(
                    EventNames.ExperienceOpened,
                    {experienceId = a1_2.experienceId, positionInComponent = a2}
                )

                local v1 = {
                    affiliationType = "owner",
                    community_id = u17.profileId,
                    place_id = a1_2.rootPlaceId,
                    universe_id = a1_2.experienceId,
                }
                TelemetryService:LogEvent(
                    {
                        eventName = "communityAffiliatedExperienceClick",
                        description = "Event fired from the client every time an experience is clicked from a community profile",
                        links = "https://github.rbx.com/Roblox/proto-schemas/pull/6250",
                        backends = {"EventIngest"},
                        throttlingPercentage = u94,
                        lastUpdated = {25, 6, 5},
                    },
                    {customFields = v1}
                )

                local v2 = 0

                if experienceDetails then
                    v2 = #experienceDetails
                end

                u20.reportOpenGameDetailFromProfile(a1_2.rootPlaceId, a2, v2, a1_2.experienceId, AppPage.ProfilePlatform, a1.layoutOrder, a3 or 1, nil)
            end,
            v6
        ),
        true
    )
    v6 = useLocalization({title = TextKeys.Experiences})

    return if not experienceDetails or Cryo.isEmpty(experienceDetails) then
        nil
    else
        React.createElement(
            SquareCollectionGridView,
            {
                hideHeaderButton = true,
                maxNumRows = 1,
                getItemHeight = v2,
                items = experienceDetails,
                layoutOrder = a1.layoutOrder,
                renderItem = v7,
                title = v6.title,
                impressionsTag = v3,
                sendImpressions = v5,
                overrides = {numColumns = 3},
            }
        )
end