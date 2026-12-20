-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfileCompletion.ProfileCompletionContainer
-- Decompile time: 3.78 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local SocialServerDrivenUi = require(Parent.SocialServerDrivenUi)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local SocialSduiComponentWrapper = SocialServerDrivenUi.SocialSduiComponentWrapper
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local useDynamicSizeMargin = require(ProfilePlatform.Hooks.useDynamicSizeMargin)
local useProfileCompletionSduiContext = require(ProfilePlatform.Hooks.useProfileCompletionSduiContext)
local useProfileCompletionData = require(ProfilePlatform.Hooks.useProfileCompletionData)
local Enums = require(ProfilePlatform.Common.Enums)
local useScreenSize = RobloxAppHooks.useScreenSize

return React.memo(function(a1)
    -- Line: 22
    -- upvalues: useProfileAnalyticsContext (val), useScreenSize (val), useDynamicSizeMargin (val), React (val)
    -- upvalues: useProfileCompletionSduiContext (val), SocialServerDrivenUi (val), useProfileCompletionData (val)
    -- upvalues: RoactNavigation (val), SocialSduiComponentWrapper (val), Enums (val)
    -- types: a1: table
    local v1
    local v2 = useProfileAnalyticsContext()
    local v3 = useScreenSize()
    local v4, u7 = useDynamicSizeMargin()
    local v5, u12 = React.useState(v3.X)
    local v6 = useProfileCompletionSduiContext({sideMargin = v4, containerWidth = v5})
    local useMemo = React.useMemo
    local v7 = {a1.layoutOrder}
    local v8 = useMemo(
        function() -- Line: 33; upvalues: a1 (val)
            return {collectionPosition = a1.layoutOrder}
        end,
        v7
    )
    local v9 = React.useRef(nil)
    local v10 = {u7, u12}
    v7 = React.useCallback(
        function(a1) -- Line: 38; upvalues: u7 (val), u12 (val); types: a1: userdata
            u7(a1)
            u12(a1.AbsoluteSize.X)
        end,
        v10
    )

    React.useEffect(
        function() -- Line: 43; upvalues: SocialServerDrivenUi (upval)
            SocialServerDrivenUi.registerSocialActions()
        end,
        {}
    )

    v1, v10 = useProfileCompletionData()

    return React.createElement(
        React.Fragment,
        nil,
        {
            NavEvents = React.createElement(
                RoactNavigation.NavigationEvents,
                {onDidFocus = v10}
            ),
            Content = if not v1 then
                nil
            else
                React.createElement(
                    SocialSduiComponentWrapper,
                    {
                        testId = "profile-completion",
                        layoutOrder = a1.layoutOrder,
                        sduiContext = v6,
                        sduiComponentConfig = v1,
                        pageSideMargin = v4,
                        onFrameResized = v7,
                        verticalScrollingFrameRef = v9,
                        scrollViewPositionChangedSignal = v2.scrollViewPositionChangedSignal,
                        analyticsContext = v8,
                        debugName = Enums.Components.ProfileCompletion,
                    }
                ),
        }
    )
end)