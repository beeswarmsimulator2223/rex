-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfilePlatformPage.ProfilePlatformPage
-- Decompile time: 6.01 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Cryo = require(Parent.Cryo)
local UIBlox = require(Parent.UIBlox)
local React = require(Parent.React)
local useStyle = UIBlox.Core.Style.useStyle
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useProfileScrollContext = require(ProfilePlatform.Contexts.ProfileScrollContext.useProfileScrollContext)
local getPeekViewOpenHeightByProfileType = require(ProfilePlatform.Utils.getPeekViewOpenHeightByProfileType)
local FFlagProfilePlatformEnableImpressions = (require(Parent.SharedFlags)).FFlagProfilePlatformEnableImpressions

return function(a1)
    -- Line: 23
    -- upvalues: useProfileWrapperContext (val), useProfileScrollContext (val), useProfileFormFactor (val), Enums (val)
    -- upvalues: useStyle (val), FFlagProfilePlatformEnableImpressions (val), useProfileAnalyticsContext (val)
    -- upvalues: Cryo (val), React (val), getPeekViewOpenHeightByProfileType (val)
    -- types: a1: table
    local profileType = useProfileWrapperContext().profileType
    local u5 = useProfileScrollContext()
    local v1 = useProfileFormFactor()
    local v2 = v1.formFactor == Enums.ProfileFormFactor.Wide
    local isFullView = v1.isFullView
    local Theme = useStyle().Theme
    local v3 = if not FFlagProfilePlatformEnableImpressions then nil else useProfileAnalyticsContext()
    local scrollViewPositionChangedSignal = if not FFlagProfilePlatformEnableImpressions then
        nil
    else
        v3.scrollViewPositionChangedSignal
    local v4 = Cryo.Dictionary.join(
        {
            bottomPadding = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 99999,
                    Size = UDim2.fromOffset(0, 8),
                }
            ),
        },
        a1.children
    )
    local createElement_2 = React.createElement
    local v5 = {
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, 0, 0, getPeekViewOpenHeightByProfileType(profileType)),
        AutomaticSize = Enum.AutomaticSize.Y,
        BorderSizePixel = 0,
    }
    local Transparency = if profileType ~= Enums.ProfileTypes.Community then
        Theme.BackgroundDefault.Transparency
    else
        if v2 then
            Theme.BackgroundDefault.Transparency
        else
            if isFullView then
                Theme.BackgroundDefault.Transparency
            else
                Theme.BackgroundContrast.Transparency
    v5.BackgroundTransparency = Transparency
    local Color = if profileType ~= Enums.ProfileTypes.Community then
        Theme.BackgroundDefault.Color
    else
        if v2 then
            Theme.BackgroundDefault.Color
        else
            if isFullView then
                Theme.BackgroundDefault.Color
            else
                Theme.BackgroundContrast.Color
    v5.BackgroundColor3 = Color

    v5[React.Change.AbsolutePosition] = function(a1)
        -- Line: 65
        -- upvalues: u5 (val), scrollViewPositionChangedSignal (val)
        u5.setAbsoluteYPosition(a1.AbsolutePosition.Y)
        scrollViewPositionChangedSignal:fire()
    end

    return createElement_2("Frame", v5, v4)
end