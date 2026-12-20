-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.SocialLinks.SocialLinksCarousel
-- Decompile time: 15.11 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local TelemetryService = game:GetService("TelemetryService")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local CollectionViews = require(Parent.CollectionViews)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppLinking = require(Parent.RoactServiceTags).AppLinking
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local SocialLinkTile = require(ProfilePlatform.Components.SocialLinks.SocialLinkTile)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local useDynamicSizeMargin = require(ProfilePlatform.Hooks.useDynamicSizeMargin)
local sendSocialLinkClickEvent = require(Parent.DiscoveryAnalytics).Events.sendSocialLinkClickEvent
local CollectionCarousel = CollectionViews.CollectionCarousel
local CollectionViewTypes = CollectionViews.CollectionViewTypes
local useCollectionLayoutParams = CollectionViews.useCollectionLayoutParams
local CollectionItemSize = CollectionViewTypes.CollectionItemSize
local FFlagLuaAppAddSocialLinkClickTelemetryToEdp = require(Parent.SharedFlags).FFlagLuaAppAddSocialLinkClickTelemetryToEdp
local FFlagProfileSocialLinkClickNumericId = require(ProfilePlatform.Flags.FFlagProfileSocialLinkClickNumericId)
local u70 = if not FFlagLuaAppAddSocialLinkClickTelemetryToEdp then
    game:DefineFastInt("SocialLinkClickTelemetryThrottlePermyriad", 0)
else
    nil

return function(a1)
    -- Line: 43
    -- upvalues: useProfileWrapperContext (val), useRoactService (val), AppLinking (val), React (val)
    -- upvalues: useLocalization (val), TextKeys (val), useDynamicSizeMargin (val), useCollectionLayoutParams (val)
    -- upvalues: CollectionItemSize (val), FFlagLuaAppAddSocialLinkClickTelemetryToEdp (val)
    -- upvalues: sendSocialLinkClickEvent (val), FFlagProfileSocialLinkClickNumericId (val), u70 (val)
    -- upvalues: TelemetryService (val), SocialLinkTile (val), CollectionCarousel (val)
    -- types: a1: table
    local u2 = useProfileWrapperContext()
    local openLeaveRobloxAlertUIBlox = u2.navigateTo.openLeaveRobloxAlertUIBlox
    local closeLeaveRobloxAlert = u2.navigateTo.closeLeaveRobloxAlert
    local u9 = useRoactService(AppLinking)
    local v1, v2 = React.useState(nil)
    local v3 = React.useRef(nil)
    local v4 = useLocalization({title = TextKeys.SocialMedia})
    local v5, v6 = useDynamicSizeMargin()
    local v7 = useCollectionLayoutParams(
        CollectionItemSize.XSmall,
        v1,
        true,
        {sideMargin = v5}
    )
    local v8 = React.useCallback(
        function(a1) -- Line: 59; types: a1: number
            return a1 + 36
        end,
        {}
    )

    local function v9(a1, a2)
        -- Line: 63
        -- upvalues: FFlagLuaAppAddSocialLinkClickTelemetryToEdp (upval), sendSocialLinkClickEvent (upval)
        -- upvalues: FFlagProfileSocialLinkClickNumericId (upval), u2 (val), u70 (upval), TelemetryService (upval)
        -- upvalues: u9 (val), closeLeaveRobloxAlert (val)
        return function()
            -- Line: 64
            -- upvalues: FFlagLuaAppAddSocialLinkClickTelemetryToEdp (upval), sendSocialLinkClickEvent (upval)
            -- upvalues: FFlagProfileSocialLinkClickNumericId (upval), u2 (upval), a1 (val), a2 (val), u70 (upval)
            -- upvalues: TelemetryService (upval), u9 (upval), closeLeaveRobloxAlert (upval)
            if not FFlagLuaAppAddSocialLinkClickTelemetryToEdp then
                local v1 = {
                    assignment_type = "group",
                    social_link_display_type = "badge",
                    assignment_id = u2.profileId,
                    social_link_type = a1,
                    social_link_url = a2,
                }
                TelemetryService:LogEvent(
                    {
                        eventName = "socialLinkClickEvent",
                        description = "Event fired from the client every time a social link is clicked",
                        links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/usercommunities/social_link_click_event.proto",
                        backends = {"EventIngest"},
                        throttlingPercentage = u70,
                        lastUpdated = {25, 5, 20},
                    },
                    {customFields = v1}
                )
            else
                sendSocialLinkClickEvent({
                    assignment_type = "group",
                    social_link_display_type = "badge",
                    assignment_id = if not FFlagProfileSocialLinkClickNumericId then
                        u2.profileId
                    else
                        tonumber(u2.profileId) or 0,
                    social_link_type = a1,
                    social_link_url = a2,
                })
            end

            if u9 then
                (u9:openURL(a2)):andThen(function(a1) -- Line: 96; upvalues: u9 (upval), a2 (upval)
                    if a1 == false then
                        u9:openURL(a2)
                    end
                end)
            end

            if closeLeaveRobloxAlert then
                closeLeaveRobloxAlert()
            end
        end
    end

    local v10 = {openLeaveRobloxAlertUIBlox, u9}
    local u47 = React.useCallback(
        function(a1)
            -- Line: 109
            -- upvalues: openLeaveRobloxAlertUIBlox (val), u9 (val), FFlagLuaAppAddSocialLinkClickTelemetryToEdp (upval)
            -- upvalues: sendSocialLinkClickEvent (upval), FFlagProfileSocialLinkClickNumericId (upval), u2 (val)
            -- upvalues: u70 (upval), TelemetryService (upval), closeLeaveRobloxAlert (val)
            return function()
                -- Line: 110
                -- upvalues: openLeaveRobloxAlertUIBlox (upval), u9 (upval), a1 (val)
                -- upvalues: FFlagLuaAppAddSocialLinkClickTelemetryToEdp (upval), sendSocialLinkClickEvent (upval)
                -- upvalues: FFlagProfileSocialLinkClickNumericId (upval), u2 (upval), u70 (upval)
                -- upvalues: TelemetryService (upval), closeLeaveRobloxAlert (upval)
                if openLeaveRobloxAlertUIBlox and u9 and a1.url then
                    local key = a1.key
                    local url = a1.url

                    openLeaveRobloxAlertUIBlox(function()
                        -- Line: 64
                        -- upvalues: FFlagLuaAppAddSocialLinkClickTelemetryToEdp (upval)
                        -- upvalues: sendSocialLinkClickEvent (upval), FFlagProfileSocialLinkClickNumericId (upval)
                        -- upvalues: u2 (upval), key (val), url (val), u70 (upval), TelemetryService (upval), u9 (upval)
                        -- upvalues: closeLeaveRobloxAlert (upval)
                        if not FFlagLuaAppAddSocialLinkClickTelemetryToEdp then
                            local v1 = {
                                assignment_type = "group",
                                social_link_display_type = "badge",
                                assignment_id = u2.profileId,
                                social_link_type = key,
                                social_link_url = url,
                            }
                            TelemetryService:LogEvent(
                                {
                                    eventName = "socialLinkClickEvent",
                                    description = "Event fired from the client every time a social link is clicked",
                                    links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/usercommunities/social_link_click_event.proto",
                                    backends = {"EventIngest"},
                                    throttlingPercentage = u70,
                                    lastUpdated = {25, 5, 20},
                                },
                                {customFields = v1}
                            )
                        else
                            sendSocialLinkClickEvent({
                                assignment_type = "group",
                                social_link_display_type = "badge",
                                assignment_id = if not FFlagProfileSocialLinkClickNumericId then
                                    u2.profileId
                                else
                                    tonumber(u2.profileId) or 0,
                                social_link_type = key,
                                social_link_url = url,
                            })
                        end

                        if u9 then
                            (u9:openURL(url)):andThen(function(a1) -- Line: 96; upvalues: u9 (upval), url (upval)
                                if a1 == false then
                                    u9:openURL(url)
                                end
                            end)
                        end

                        if closeLeaveRobloxAlert then
                            closeLeaveRobloxAlert()
                        end
                    end)
                end
            end
        end,
        v10
    )

    return React.createElement(
        "Frame",
        {
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1, 0, 0, 0),
            BackgroundTransparency = 1,
            LayoutOrder = a1.layoutOrder,
            [React.Change.AbsoluteSize] = v6,
        },
        {
            UIPadding = React.createElement(
                "UIPadding",
                {PaddingLeft = UDim.new(0, 0), PaddingRight = UDim.new(0, 0)}
            ),
            CollectionCarousel = React.createElement(
                CollectionCarousel,
                {
                    LayoutOrder = 1,
                    containerRef = v2,
                    scrollingFrameRef = v3,
                    title = v4.title,
                    items = a1.items,
                    renderItem = React.useCallback(
                        function(a1, a2, a3) -- Line: 118; upvalues: React (upval), SocialLinkTile (upval), u47 (val)
                            return (React.createElement(
                                SocialLinkTile,
                                {
                                    tileSize = 80,
                                    name = a1.name,
                                    icon = a1.logo,
                                    onActivated = u47(a1),
                                    layoutOrder = a2,
                                }
                            )), a1.key
                        end,
                        {u47}
                    ),
                    getItemHeight = v8,
                    numColumns = v7.numColumns,
                    fractionalItemAmount = v7.fractionalItemAmount,
                    columnGap = v7.columnGap,
                    sideMargin = v7.sideMargin,
                    maxItemsToShow = v7.maxTilesToShow,
                    thresholdFromEnd = v7.loadMoreThreshold,
                }
            ),
        }
    )
end