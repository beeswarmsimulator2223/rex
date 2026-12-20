-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Components.EditProfileBackgroundPage
-- Decompile time: 10.44 ms

local EditProfileBackground = script:FindFirstAncestor("EditProfileBackground")
local Parent = EditProfileBackground.Parent
local React = require(Parent.React)
local useNavigation = (require(Parent.Navigation)).useNavigation
local editProfileBackgroundTopBar = require(EditProfileBackground.Components.editProfileBackgroundTopBar)
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local SelectionCarousel = require(EditProfileBackground.Components.SelectionCarousel)
local DisplayBackground = require(EditProfileBackground.Components.DisplayBackground)
local ProfileCustomizationNetworking = require(EditProfileBackground.Networking.ProfileCustomizationNetworking)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useEffectOnMount = require(Parent.RoactUtils).Hooks.useEffectOnMount
local View = (require(Parent.Foundation)).View
local SocialToast = require(Parent.SocialToast)
local ErrorHandling = require(EditProfileBackground.Common.ErrorHandling)
local Constants = require(EditProfileBackground.Common.Constants)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local InputHandlers = require(Parent.InputHandlers)
local Cryo = require(Parent.Cryo)
local Analytics = require(EditProfileBackground.Analytics)
local useAnalytics = Analytics.useAnalytics
local EventNames = Analytics.EventNames
local ErrorTypes = Analytics.ErrorTypes
local u88 = Constants.BACKGROUND_ASSET_IDS[1]
local DEFAULT_ERROR_MESSAGES = ErrorHandling.DEFAULT_ERROR_MESSAGES
local InsertService = game:GetService("InsertService")

local function preloadBackgroundAssets(a1)
    -- Line: 52
    -- upvalues: Cryo (val), Constants (val), u88 (val), InsertService (val), EventNames (val), ErrorTypes (val)
    task.spawn(function()
        -- Line: 53
        -- upvalues: Cryo (upval), Constants (upval), u88 (upval), InsertService (upval), a1 (val), EventNames (upval)
        -- upvalues: ErrorTypes (upval)
        local err, success

        for i, v in ipairs(
            (Cryo.Dictionary.join(
                Constants.DEFAULT_BACKGROUND_ASSET_IDS,
                Cryo.List.filter(
                    Constants.BACKGROUND_ASSET_IDS,
                    function(a1) -- Line: 57; upvalues: u88 (upval)
                        return a1 ~= u88
                    end
                )
            ))
        ) do
            success, err = pcall(function() -- Line: 63; upvalues: InsertService (upval), v (val)
                return InsertService:LoadAsset(v)
            end)

            if not success or not err then
                a1.fireAnalyticsEvent(
                    EventNames.EditProfileBackgroundFailure,
                    {errorType = ErrorTypes.AssetPreloadFailed}
                )
            else
                err:Destroy()
            end
        end
    end)
end

return function(a1)
    -- Line: 84
    -- upvalues: useScreenSize (val), useLocalUserId (val), useDispatch (val), SocialToast (val), useAnalytics (val)
    -- upvalues: useSelector (val), useEffectOnMount (val), EventNames (val), Cryo (val), Constants (val), u88 (val)
    -- upvalues: InsertService (val), ErrorTypes (val), React (val), useNavigation (val)
    -- upvalues: ProfileCustomizationNetworking (val), DEFAULT_ERROR_MESSAGES (val), FocusNavigableSurfaceWrapper (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: View (val), editProfileBackgroundTopBar (val), DisplayBackground (val), SelectionCarousel (val)
    -- types: a1: table
    local u2 = useScreenSize()
    local u4 = useLocalUserId()
    local u6 = useDispatch()
    local u9 = SocialToast.useOpenToast()
    local u11 = useAnalytics()
    local u14 = useSelector(function(a1) -- Line: 92
        if a1.GlobalGuiInset then
            return a1.GlobalGuiInset.bottom + 5
        end

        return 0
    end)

    useEffectOnMount(function()
        -- Line: 96
        -- upvalues: u11 (val), EventNames (upval), Cryo (upval), Constants (upval), u88 (upval), InsertService (upval)
        -- upvalues: ErrorTypes (upval)
        u11.fireAnalyticsEvent(EventNames.EditProfileBackgroundOpened)

        local v1 = tick()
        local u7 = u11

        task.spawn(function()
            -- Line: 53
            -- upvalues: Cryo (upval), Constants (upval), u88 (upval), InsertService (upval), u7 (val)
            -- upvalues: EventNames (upval), ErrorTypes (upval)
            local err, success

            for i, v in ipairs(
                (Cryo.Dictionary.join(
                    Constants.DEFAULT_BACKGROUND_ASSET_IDS,
                    Cryo.List.filter(
                        Constants.BACKGROUND_ASSET_IDS,
                        function(a1) -- Line: 57; upvalues: u88 (upval)
                            return a1 ~= u88
                        end
                    )
                ))
            ) do
                success, err = pcall(function() -- Line: 63; upvalues: InsertService (upval), v (val)
                    return InsertService:LoadAsset(v)
                end)

                if not success or not err then
                    u7.fireAnalyticsEvent(
                        EventNames.EditProfileBackgroundFailure,
                        {errorType = ErrorTypes.AssetPreloadFailed}
                    )
                else
                    err:Destroy()
                end
            end
        end)

        local v2 = (tick()) - v1
        u11.fireAnalyticsEvent(
            EventNames.EditProfileBackgroundLoadingStage,
            {status = "loaded", statValue = v2}
        )
    end)

    local assetId = if not a1.profileBackgroundData then
        u88
    else
        if not a1.profileBackgroundData.assetId then
            u88
        else
            a1.profileBackgroundData.assetId
    local v1, u28 = React.useState(nil)
    local v2 = v1 or assetId
    local v3 = {u2, u14}
    local v4 = React.useMemo(
        function() -- Line: 121; upvalues: u2 (val), u14 (val)
            local v1
            local v2 = math.min(640, u2.X)
            local v3 = math.ceil(8 / (if not (v2 >= 540) then 4 else 8))
            local v4 = (v2 - 32 - (v1 - 1) * 16) / v1
            local v5 = v3 * v4 + (v3 + 1) * 16
            local v6 = u2.Y - 48 - 40 - 24 - u14

            return {
                width = v2,
                buttonSize = v4,
                carouselHeight = v5,
                contentAreaHeight = v6,
                displayBackgroundHeight = v6 - v5,
                buttonsPerRow = v1,
                numRows = v3,
            }
        end,
        v3
    )
    local u43 = useNavigation()
    local createElement = React.createElement
    local v5 = {isIsolated = true, surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp}
    local v6 = {}
    v6[FocusNavigationEventNameEnum.NavigateBack] = {
        handler = InputHandlers.onRelease(function(a1_2) -- Line: 197; upvalues: a1 (val), u43 (val)
            if a1.onBackgroundChanged then
                a1.onBackgroundChanged()
            end

            u43.goBack()
            a1_2:cancel()
        end),
    }
    v5.customEventHandlers = v6

    return createElement(
        FocusNavigableSurfaceWrapper,
        v5,
        {
            React.createElement(
                View,
                {tag = "size-full bg-surface-0 anchor-top-right position-top-right"},
                {
                    SizeConstraint = React.createElement(
                        "UISizeConstraint",
                        {MaxSize = Vector2.new(640, (1 / 0))}
                    ),
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, 24),
                        }
                    ),
                    TopPadding = React.createElement(
                        View,
                        {tag = "size-full-500"}
                    ),
                    TopBar = React.createElement(
                        editProfileBackgroundTopBar,
                        {
                            layoutOrder = 1,
                            onClose = function() -- Line: 143; upvalues: a1 (val), u43 (val)
                                if a1.onBackgroundChanged then
                                    a1.onBackgroundChanged()
                                end

                                u43.goBack()
                            end,
                        }
                    ),
                    ContentArea = React.createElement(
                        View,
                        {
                            LayoutOrder = 2,
                            Size = UDim2.new(1, 0, 0, v4.contentAreaHeight),
                        },
                        {
                            Layout = React.createElement(
                                "UIListLayout",
                                {
                                    FillDirection = Enum.FillDirection.Vertical,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    Padding = UDim.new(0, 0),
                                }
                            ),
                            BackgroundDisplay = React.createElement(
                                DisplayBackground,
                                {
                                    LayoutOrder = 1,
                                    height = v4.displayBackgroundHeight,
                                    currentBackgroundId = v2,
                                    userId = tonumber(u4),
                                    analytics = u11,
                                }
                            ),
                            SelectionCarousel = React.createElement(
                                SelectionCarousel,
                                {
                                    LayoutOrder = 2,
                                    height = v4.carouselHeight,
                                    width = v4.width,
                                    buttonSize = v4.buttonSize,
                                    buttonsPerRow = v4.buttonsPerRow,
                                    numRows = v4.numRows,
                                    onBackgroundSelected = function(a1_2)
                                        -- Line: 151
                                        -- upvalues: u11 (val), EventNames (upval), u28 (val), u4 (val), u6 (val)
                                        -- upvalues: ProfileCustomizationNetworking (upval), a1 (val)
                                        -- upvalues: ErrorTypes (upval), u9 (val), DEFAULT_ERROR_MESSAGES (upval)
                                        -- types: a1_2: number
                                        u11.fireAnalyticsEvent(
                                            EventNames.BackgroundSelected,
                                            {backgroundId = a1_2}
                                        )

                                        u28(a1_2)

                                        task.spawn(function()
                                            -- Line: 158
                                            -- upvalues: u4 (upval), a1_2 (val), u6 (upval)
                                            -- upvalues: ProfileCustomizationNetworking (upval), a1 (upval), u11 (upval)
                                            -- upvalues: EventNames (upval), ErrorTypes (upval), u9 (upval)
                                            -- upvalues: DEFAULT_ERROR_MESSAGES (upval)
                                            local v1 = {
                                                profileEntity = {type = "User", id = tostring(u4)},
                                                customizedComponents = {profileBackground = {assetId = a1_2}},
                                            }
                                            ;((u6((ProfileCustomizationNetworking.UpdateProfileCustomization.API(v1)))):andThen(function(a1_2)
                                                -- Line: 172
                                                -- upvalues: a1 (upval)
                                                if a1.onBackgroundChanged then
                                                    a1.onBackgroundChanged()
                                                end
                                            end)):catch(function(a1)
                                                -- Line: 177
                                                -- upvalues: u11 (upval), EventNames (upval), ErrorTypes (upval)
                                                -- upvalues: u9 (upval), DEFAULT_ERROR_MESSAGES (upval)
                                                local fireAnalyticsEvent = u11.fireAnalyticsEvent
                                                local EditProfileBackgroundFailure = EventNames.EditProfileBackgroundFailure
                                                local v1 = {errorType = ErrorTypes.BackgroundSaveFailed}
                                                v1.errorCode = tostring(a1 and a1.StatusCode or "unknown")

                                                fireAnalyticsEvent(EditProfileBackgroundFailure, v1)
                                                u9({toastTitle = DEFAULT_ERROR_MESSAGES.SAVE_BACKGROUND, iconImage = {Image = "icons/actions/error"}})
                                            end)
                                        end)
                                    end,
                                    currentBackgroundId = v2,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end