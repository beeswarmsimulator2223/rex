-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryNavigator
-- Decompile time: 8.49 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Motion = require(Parent.Motion)
local RoactNavigation = require(Parent.RoactNavigation)
local LibraryBrowserContainer = require(script.Parent.LibraryBrowser.LibraryBrowserContainer)
local LibraryCategoryContainer = require(script.Parent.LibraryCategory.LibraryCategoryContainer)
local LibraryDetailContainer = require(script.Parent.LibraryDetail.LibraryDetailContainer)

require(BuildExperience.Stores.BuildLibrary.createBuildLibraryStore)
require(script.Parent.LibraryCategories)
require(script.Parent.LibraryTypes)
require(script.Parent.LibraryWorldCutout.LibraryWorldCutoutView)

local UserGameSettings = UserSettings():GetService("UserGameSettings")

local function CategoryScreen(a1)
    -- Line: 73
    -- upvalues: React (val), LibraryCategoryContainer (val)
    -- types: a1: table
    local screenProps = a1.screenProps
    local params = a1.navigation.state.params
    local v1 = React.useRef(screenProps.query)

    if screenProps.query ~= "" then
        v1.current = screenProps.query
    end

    return React.createElement(
        LibraryCategoryContainer,
        {
            itemKind = params.itemKind,
            categoryKey = params.categoryKey,
            folderId = params.folderId,
            query = if a1.navigation.state.routeName ~= "Search" then "" else v1.current,
            onOpenItem = screenProps.onOpenItem,
            onOpenCategory = screenProps.onOpenCategory,
            library = screenProps.library,
            isReady = screenProps.isReady,
            isOpen = screenProps.isOpen,
        }
    )
end

local createAppContainer = RoactNavigation.createAppContainer
local createRobloxStackNavigator = RoactNavigation.createRobloxStackNavigator
local v1 = {}
local v2 = {
    Browser = {
        screen = function(a1) -- Line: 60; upvalues: React (val), LibraryBrowserContainer (val); types: a1: table
            local screenProps = a1.screenProps
            return React.createElement(
                LibraryBrowserContainer,
                {
                    query = "",
                    onOpenItem = screenProps.onOpenItem,
                    onOpenCategory = screenProps.onOpenCategory,
                    library = screenProps.library,
                    isReady = screenProps.isReady,
                    isOpen = screenProps.isOpen,
                    worldCutout = screenProps.worldCutout,
                }
            )
        end,
    },
}
local v3 = {
    Search = {
        screen = function(a1)
            -- Line: 93
            -- upvalues: Foundation (val), UserGameSettings (val), Motion (val), React (val), CategoryScreen (val)
            -- types: a1: table
            local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion

            if not reducedMotion then
                reducedMotion = UserGameSettings.ReducedMotion
            end

            local u12 = a1.screenProps.query ~= ""
            local v1, u24 = Motion.useMotion({transparency = if not reducedMotion then 1 else 0})
            local v2 = {u12, reducedMotion, u24}

            React.useEffect(
                function() -- Line: 97; upvalues: u24 (val), Motion (upval), u12 (val), reducedMotion (val)
                    u24(
                        Motion.createState(
                            {transparency = if not u12 then 1 else 0},
                            {
                                default = Motion.transition({duration = if not reducedMotion then 0.15 else 0}),
                            }
                        )
                    )
                end,
                v2
            )

            return React.createElement(
                Foundation.View,
                {
                    tag = "size-full bg-surface-0",
                    testId = "Library.Search.Results",
                    GroupTransparency = v1.transparency,
                },
                {Grid = React.createElement(CategoryScreen, a1)}
            )
        end,
        navigationOptions = {transparent = true},
    },
}
local v4 = {
    Detail = {
        screen = function(a1) -- Line: 111; upvalues: React (val), LibraryDetailContainer (val); types: a1: table
            local screenProps = a1.screenProps
            local state = a1.navigation.state
            local u7 = screenProps.activeRouteKey == state.key

            return React.createElement(
                LibraryDetailContainer,
                {
                    isActive = screenProps.isOpen and u7,
                    itemId = state.params.itemId,
                    itemKind = state.params.itemKind,
                    library = screenProps.library,
                    isReady = screenProps.isReady,
                    onBack = function() -- Line: 121; upvalues: u7 (val), screenProps (val)
                        if u7 then
                            screenProps.onBack()
                        end
                    end,
                    chatActions = screenProps.chatActions,
                    resourceActions = screenProps.resourceActions,
                    unavailableText = screenProps.unavailableText,
                }
            )
        end,
    },
}
v1[1] = v2
v1[2] = {Category = {screen = CategoryScreen}}
v1[3] = v3
v1[4] = v4

return createAppContainer(
    createRobloxStackNavigator(
        v1,
        {
            initialRouteName = "Browser",
            transitionConfig = function(a1, a2)
                -- Line: 19
                -- upvalues: RoactNavigation (val), UserGameSettings (val)
                -- types: a1: table, a2: table?
                local routeName = if a2 == nil then nil else a2.scene.route.routeName
                local routeName_2 = a1.scene.route.routeName
                local v1 = true

                if routeName_2 ~= "Search" then
                    v1 = routeName == "Search"
                end

                local v2 = true

                if routeName_2 ~= "Detail" then
                    v2 = routeName == "Detail"
                end

                if v1 and not v2 then
                    local v3 = table.clone(RoactNavigation.StackViewTransitionConfigs.FadeInPlace)

                    function v3.screenInterpolator(a1_2) -- Line: 26; upvalues: a1 (val), a2 (val)
                        local v1 = {initialPosition = UDim2.fromScale(0, 0)}
                        local v2 = false

                        if a1_2.scene.index ~= a1.index then
                            v2 = true

                            if a2 ~= nil then
                                v2 = a1_2.scene.index ~= a2.index
                            end
                        end

                        v1.forceHidden = v2

                        return v1
                    end

                    return v3
                end

                if UserGameSettings.ReducedMotion then
                    return RoactNavigation.StackViewTransitionConfigs.FadeInPlace
                end

                return RoactNavigation.StackViewTransitionConfigs.SlideFromRight
            end,
            defaultNavigationOptions = {absorbInputSelectable = false},
        }
    )
)