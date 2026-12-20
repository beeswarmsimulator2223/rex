-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.GroupPeekSduiSection.GroupPeekSduiSection
-- Decompile time: 9.98 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Promise = require(Parent.Promise)
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local HorizontalPageMargin = require(Parent.UIBlox).App.Container.HorizontalPageMargin
local Responsive = require(Parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local useComponentConfig = SduiSharedUtilities.useComponentConfig
local usePublishContainerWidth = SduiSharedUtilities.usePublishContainerWidth
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local FFlagGroupPeekEngagementTelemetry = require(Parent.SharedFlags).FFlagGroupPeekEngagementTelemetry
local FFlagGroupSduiPublishContainerWidth = (require(Parent.SharedFlags)).FFlagGroupSduiPublishContainerWidth
local u47 = nil

local function getGroupPeekSdui() -- Line: 27; upvalues: u47 (ref), Parent (val)
    if u47 == nil then
        u47 = require(Parent.GroupPeekSdui)
    end

    return u47
end

local function getIdentifier(a1, a2) -- Line: 65; upvalues: Enums (val); types: a2: string
    if a2 == Enums.Components.Announcements then
        return a1.Identifiers.Announcement
    end

    return a1.Identifiers.ForumsDiscovery
end

local function ContainerWidthFrame(a1)
    -- Line: 74
    -- upvalues: usePublishContainerWidth (val), React (val)
    -- types: a1: table
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            ref = usePublishContainerWidth(a1.configKey),
        },
        a1.children
    )
end

local function SectionEntry(a1)
    -- Line: 89
    -- upvalues: u47 (ref), Parent (val), Enums (val), useComponentConfig (val), FFlagGroupPeekEngagementTelemetry (val)
    -- upvalues: React (val), SduiFeatureEntryPoint (val), HorizontalPageMargin (val)
    -- upvalues: FFlagGroupSduiPublishContainerWidth (val), ContainerWidthFrame (val)
    -- types: a1: table
    local Announcement, v1

    if u47 == nil then
        u47 = require(Parent.GroupPeekSdui)
    end

    local v2 = u47
    local v3 = v2.getConfigKey(a1.groupId)
    local v4 = useComponentConfig(v3, if a1.section ~= Enums.Components.Announcements then v2.Identifiers.ForumsDiscovery else v2.Identifiers.Announcement)

    if not FFlagGroupPeekEngagementTelemetry then
        v1 = nil
    else
        local useMemo = React.useMemo
        local v5 = {a1.sessionId, a1.groupId, a1.layoutOrder}
        v1 = useMemo(
            function() -- Line: 103; upvalues: a1 (val)
                return {
                    locationTab = "peek",
                    pageRoute = "/peek",
                    channel = "communityPeekView",
                    sessionId = a1.sessionId,
                    groupId = tonumber(a1.groupId),
                    collectionPosition = a1.layoutOrder,
                }
            end,
            v5
        )
    end

    if v4 == nil then
        return nil
    end

    local v6 = React.createElement(
        SduiFeatureEntryPoint,
        {
            shouldDisplayLoading = false,
            shouldDisplayError = false,
            LayoutOrder = 1,
            appPage = v2.AppPage,
            configKey = v3,
            identifier = Announcement,
            additionalAnalyticsData = v1,
        }
    )

    return React.createElement(
        HorizontalPageMargin,
        {
            backgroundTransparency = 1,
            useAutomaticSizing = true,
            size = UDim2.new(1, 0, 0, 0),
            layoutOrder = a1.layoutOrder,
        },
        {
            Sdui = if not FFlagGroupSduiPublishContainerWidth then
                v6
            else
                React.createElement(
                    ContainerWidthFrame,
                    {configKey = v3},
                    {Sdui = v6}
                ),
        }
    )
end

return (React.memo(function(a1)
    -- Line: 148
    -- upvalues: useProfileWrapperContext (val), usePreferredInput (val), Responsive (val), React (val), Promise (val)
    -- upvalues: u47 (ref), Parent (val), RoactNavigation (val), SectionEntry (val)
    -- types: a1: table
    local v1 = useProfileWrapperContext()
    local profileId = v1.profileId
    local u16 = not (usePreferredInput() == Responsive.Input.Directional)

    if u16 then
        u16 = false

        if profileId ~= nil then
            u16 = profileId ~= ""
        end
    end

    local v2 = {profileId}
    local u23 = React.useCallback(
        function(a1)
            -- Line: 160
            -- upvalues: Promise (upval), u47 (upval), Parent (upval), profileId (val)
            -- types: a1: boolean
            Promise.try(function() -- Line: 161; upvalues: u47 (upval), Parent (upval), profileId (upval), a1 (val)
                if u47 == nil then
                    u47 = require(Parent.GroupPeekSdui)
                end

                return u47.fetchGroupPeekPage(profileId, a1)
            end):catch(function() -- Line: 163
            end)
        end,
        v2
    )
    local v3 = {u16, u23}

    React.useEffect(
        function() -- Line: 166; upvalues: u16 (val), u47 (upval), Parent (upval), u23 (val)
            if not u16 then
                return
            end

            if u47 == nil then
                u47 = require(Parent.GroupPeekSdui)
            end

            u47.registerGroupAnnouncementActions()
            u23(false)
        end,
        v3
    )

    if not u16 then
        return nil
    end

    return React.createElement(
        React.Fragment,
        nil,
        {
            NavEvents = React.createElement(
                RoactNavigation.NavigationEvents,
                {
                    onDidFocus = function() -- Line: 183; upvalues: u23 (val)
                        u23(true)
                    end,
                }
            ),
            Section = React.createElement(
                SectionEntry,
                {
                    groupId = profileId,
                    layoutOrder = a1.layoutOrder,
                    section = a1.section,
                    sessionId = v1.profileSessionId,
                }
            ),
        }
    )
end))