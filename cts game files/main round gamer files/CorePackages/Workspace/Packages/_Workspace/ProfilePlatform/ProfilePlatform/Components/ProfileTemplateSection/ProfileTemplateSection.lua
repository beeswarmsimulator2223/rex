-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfileTemplateSection.ProfileTemplateSection
-- Decompile time: 7.58 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local CollectionLayoutStoreProvider = require(Parent.CollectionViews).CollectionLayoutStoreProvider
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)

require(ProfilePlatform.Common.Enums)

local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useDynamicSizeMargin = require(ProfilePlatform.Hooks.useDynamicSizeMargin)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local profileTemplateSections = require(script.Parent.profileTemplateSections)
local useSectionTemplate = require(script.Parent.useSectionTemplate)
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local View = Foundation.View

return React.memo(function(a1)
    -- Line: 26
    -- upvalues: profileTemplateSections (val), useProfileJsonComponent (val), React (val)
    -- upvalues: useProfileWrapperContext (val), useSectionTemplate (val), useProfileAnalyticsContext (val)
    -- upvalues: useDynamicSizeMargin (val), View (val), CollectionLayoutStoreProvider (val)
    -- upvalues: SduiFeatureEntryPoint (val), AppPage (val)
    -- types: a1: table
    local v1
    local u3 = profileTemplateSections[a1.section]
    local u6 = useProfileJsonComponent(a1.section)
    local v2 = {u3, u6}
    local u13 = React.useMemo(
        function() -- Line: 29; upvalues: u3 (val), u6 (val)
            return u3.getInputData(u6)
        end,
        v2
    )
    local profileId = useProfileWrapperContext().profileId
    local v3 = {u3, u13, profileId}

    React.useEffect(
        function() -- Line: 33; upvalues: u13 (val), u3 (val), profileId (val)
            if u13 and u3.loadData then
                u3.loadData(u13, profileId)
            end
        end,
        v3
    )

    v2, v1 = useSectionTemplate({
        section = a1.section,
        robloxComponentType = u3.robloxComponentType,
        inputData = u13,
    })
    local u32 = useProfileAnalyticsContext()
    local v4, v5 = useDynamicSizeMargin()
    local v6, v7 = React.useState(nil)
    local useMemo_2 = React.useMemo
    local v8 = {a1.layoutOrder, a1.section}
    local v9 = useMemo_2(
        function() -- Line: 48; upvalues: a1 (val)
            return {collectionPosition = a1.layoutOrder, profileSection = a1.section}
        end,
        v8
    )
    local useMemo_3 = React.useMemo
    local v10 = {u32.scrollViewPositionChangedSignal}
    local v11 = useMemo_3(
        function() -- Line: 55; upvalues: u32 (val)
            return {scrollViewPositionChangedSignal = u32.scrollViewPositionChangedSignal}
        end,
        v10
    )

    if u13 and v2 then
        return React.createElement(
            View,
            {
                tag = "size-full-0 auto-y",
                LayoutOrder = a1.layoutOrder,
                padding = {left = UDim.new(0, v4), right = UDim.new(0, v4)},
                onAbsoluteSizeChanged = v5,
            },
            {
                Content = React.createElement(
                    View,
                    {tag = "size-full-0 auto-y", ref = v7},
                    {
                        CollectionLayoutStoreProvider = React.createElement(
                            CollectionLayoutStoreProvider,
                            {container = v6},
                            {
                                SduiFeatureEntryPoint = React.createElement(
                                    SduiFeatureEntryPoint,
                                    {
                                        shouldDisplayLoading = false,
                                        shouldDisplayError = false,
                                        appPage = AppPage.ProfilePlatform,
                                        configKey = v1,
                                        additionalAnalyticsData = v9,
                                        extraLocalProps = v11,
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        )
    end

    return nil
end)