-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.SeededPymkCarousel.SeededPymkCarousel
-- Decompile time: 7.63 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent

require(Parent.AppCommonLib)

local CollectionLayoutStoreProvider = require(Parent.CollectionViews).CollectionLayoutStoreProvider
local React = require(Parent.React)
local HorizontalPageMargin = require(Parent.UIBlox).App.Container.HorizontalPageMargin
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local useComponentConfig = SduiSharedUtilities.useComponentConfig
local Enums = require(ProfilePlatform.Common.Enums)
local SeededPymk = require(ProfilePlatform.Networking.SeededPymk)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)

return React.memo(function(a1)
    -- Line: 36
    -- upvalues: SeededPymk (val), useComponentConfig (val), React (val), useProfileJsonComponent (val), Enums (val)
    -- upvalues: HorizontalPageMargin (val), CollectionLayoutStoreProvider (val), SduiFeatureEntryPoint (val)
    local v1 = SeededPymk.getConfigKey(a1.profileSessionId, a1.seedUserId)
    local v2 = useComponentConfig(v1)
    local v3, v4 = React.useState(nil)
    local names = useProfileJsonComponent(Enums.Components.UserProfileHeader).names
    local primaryName = if not names then nil else names.primaryName
    local useEffect = React.useEffect
    local v5 = {a1.profileSessionId, a1.seedUserId}

    useEffect(
        function() -- Line: 44; upvalues: a1 (val), SeededPymk (upval)
            local profileSessionId = a1.profileSessionId
            local seedUserId = a1.seedUserId

            return function() -- Line: 47; upvalues: SeededPymk (upval), profileSessionId (val), seedUserId (val)
                SeededPymk.clearSeededPymkRow(profileSessionId, seedUserId)
            end
        end,
        v5
    )

    local useMemo = React.useMemo
    v5 = {
        a1.analyticsSurface,
        a1.onRecommendationsShown,
        primaryName,
        a1.scrollViewPositionChangedSignal,
    }
    local v6 = useMemo(
        function() -- Line: 53; upvalues: a1 (val), primaryName (val)
            return {
                analyticsSurface = a1.analyticsSurface,
                onRecommendationsShown = a1.onRecommendationsShown,
                seedUserDisplayName = primaryName,
                scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal,
            }
        end,
        v5
    )

    if v2 == nil then
        return nil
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
            Row = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    ref = v4,
                },
                {
                    CollectionLayoutStoreProvider = React.createElement(
                        CollectionLayoutStoreProvider,
                        {container = v3},
                        {
                            SduiFeatureEntryPoint = React.createElement(
                                SduiFeatureEntryPoint,
                                {
                                    shouldDisplayLoading = false,
                                    shouldDisplayError = false,
                                    appPage = a1.appPage,
                                    configKey = v1,
                                    extraLocalProps = v6,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end)