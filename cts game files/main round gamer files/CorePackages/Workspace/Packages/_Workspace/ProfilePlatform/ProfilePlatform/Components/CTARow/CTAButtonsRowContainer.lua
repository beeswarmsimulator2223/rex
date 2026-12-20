-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.CTAButtonsRowContainer
-- Decompile time: 4.58 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local HorizontalPageMargin = require(Parent.UIBlox).App.Container.HorizontalPageMargin
local CTAButtonsRow = require(ProfilePlatform.Components.CTARow.CTAButtonsRow)
local useMapJsonToButtonList = require(ProfilePlatform.Components.CTARow.useMapJsonToButtonList)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useIsMeTab = require(ProfilePlatform.Hooks.useIsMeTab)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local SocialStopwatch = require(Parent.SocialStopwatch)
local LoadingStagesExtension = require(ProfilePlatform.Analytics.LoadingStagesExtension)
local useEffectOnMount = require(Parent.RoactUtils).Hooks.useEffectOnMount
local FFlagAXEnableProfileTab = (require(Parent.SharedFlags)).FFlagAXEnableProfileTab

return function(a1)
    -- Line: 24
    -- upvalues: useProfileWrapperContext (val), useMapJsonToButtonList (val), FFlagAXEnableProfileTab (val)
    -- upvalues: useIsMeTab (val), useProfileAnalyticsContext (val), useEffectOnMount (val), SocialStopwatch (val)
    -- upvalues: EventNames (val), LoadingStagesExtension (val), React (val), CTAButtonsRow (val)
    -- upvalues: HorizontalPageMargin (val)
    -- types: a1: table
    local v1 = useMapJsonToButtonList(useProfileWrapperContext().profileId)
    local v2 = if not FFlagAXEnableProfileTab then nil else useIsMeTab()
    local u12 = useProfileAnalyticsContext()

    useEffectOnMount(function()
        -- Line: 30
        -- upvalues: SocialStopwatch (upval), u12 (val), EventNames (upval), LoadingStagesExtension (upval)
        local v1 = SocialStopwatch.Stopwatch.get(SocialStopwatch.Events.ProfileOpened)
        u12.fireAnalyticsEvent(
            EventNames.ProfileLoadingStage,
            {
                isProfilePlatform = true,
                statValue = if not v1 then nil else v1.timeElapsed,
                status = LoadingStagesExtension.CTALoaded,
            }
        )
    end)

    if FFlagAXEnableProfileTab and v2 then
        return React.createElement(
            CTAButtonsRow,
            {buttonList = v1, layoutOrder = a1.layoutOrder}
        )
    end

    return React.createElement(
        HorizontalPageMargin,
        {
            backgroundTransparency = 1,
            useAutomaticSizing = true,
            size = UDim2.new(1, 0, 0, 0),
            layoutOrder = a1.layoutOrder,
        },
        {
            Content = React.createElement(
                CTAButtonsRow,
                {layoutOrder = 1, buttonList = v1}
            ),
        }
    )
end