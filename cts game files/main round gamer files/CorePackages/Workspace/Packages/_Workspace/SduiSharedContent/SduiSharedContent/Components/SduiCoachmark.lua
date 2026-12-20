-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiCoachmark
-- Decompile time: 12.22 ms

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Navigation = require(Parent.Navigation)
local Drawer = require(Parent.Drawer)
local RoactUtils = require(Parent.RoactUtils)
local SignalsReact = require(Parent.SignalsReact)
local StreamNotifications = require(Parent.StreamNotifications)
local sendCoachmarkImpression = require(SduiSharedContent.Analytics.sendCoachmarkImpression)
local FFlagPromptsCoachmarkImpressionOnShow = (require(Parent.SharedFlags)).FFlagPromptsCoachmarkImpressionOnShow
local u40 = game:DefineFastFlag("LuaAppUseNavFocusInSduiCoachmark", false)
local u46 = game:DefineFastFlag("LuaAppCoachmarkImpression", false)
local u52 = game:DefineFastFlag("LuaAppHideSduiCoachmarkWhenFlyoutOpen", false)
local u58 = game:DefineFastFlag("LuaAppHideSduiCoachmarkWhenCentralOverlayOpen", false)
local u64 = game:DefineFastFlag("LuaAppHideSduiCoachmarkWhenNotificationStreamOpen", false)
local FFlagEnableOnScreenAPIIntegration = require(Parent.SharedFlags).FFlagEnableOnScreenAPIIntegration
local useIsRouteOnScreen = require(Parent.RobloxAppNavigation).useIsRouteOnScreen
local Coachmark = Foundation.Coachmark
local useNavigationFocus = Navigation.useNavigationFocus
local useDrawerVisible = Drawer.Hooks.useDrawerVisible
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useSignalState = SignalsReact.useSignalState
local StreamNotificationStore = StreamNotifications.StreamNotificationStore
local CollectionService = game:GetService("CollectionService")

return React.memo(function(a1)
    -- Line: 52
    -- upvalues: React (val), u40 (val), FFlagEnableOnScreenAPIIntegration (val), useIsRouteOnScreen (val)
    -- upvalues: useNavigationFocus (val), u52 (val), useDrawerVisible (val), u58 (val), useSelector (val), u64 (val)
    -- upvalues: useSignalState (val), StreamNotificationStore (val), CollectionService (val), u46 (val)
    -- upvalues: FFlagPromptsCoachmarkImpressionOnShow (val), sendCoachmarkImpression (val), Coachmark (val)
    -- types: a1: table
    local u194 = React.useRef(nil)
    local v1, u9 = React.useState(false)
    local v2, u14 = React.useState(false)
    local v3 = if not u40 then
        if not u40 then nil else useNavigationFocus()
    else
        if not FFlagEnableOnScreenAPIIntegration then
            if not u40 then nil else useNavigationFocus()
        else
            useIsRouteOnScreen()
    local v4 = if not u52 then false else useDrawerVisible()
    local v5 = if not u58 then
        nil
    else
        useSelector(function(a1) -- Line: 62
            return a1.CentralOverlay.OverlayType ~= nil
        end)
    local v6 = if not u64 then nil else useSignalState(StreamNotificationStore.getStreamPresented)
    local useEffect = React.useEffect
    local v7 = {a1.collectionServiceAnchorTag}

    useEffect(
        function() -- Line: 70; upvalues: u194 (val), u14 (val), CollectionService (upval), a1 (val)
            for i, j in (CollectionService:GetTagged(a1.collectionServiceAnchorTag)) do
                if j:IsA("GuiObject") then
                    if not j:IsA("GuiObject") then
                        break
                    end

                    u194.current = j
                    u14(true)
                    break
                end
            end

            local u41 = (CollectionService:GetInstanceAddedSignal(a1.collectionServiceAnchorTag)):Connect(function(a1)
                -- Line: 71
                -- upvalues: u194 (upval), u14 (upval)
                -- types: a1: userdata
                if not a1:IsA("GuiObject") then
                    return
                end

                u194.current = a1
                u14(true)
            end)
            local u53 = (CollectionService:GetInstanceRemovedSignal(a1.collectionServiceAnchorTag)):Connect(function(a1)
                -- Line: 79
                -- upvalues: u194 (upval), u14 (upval)
                -- types: a1: userdata
                u194.current = nil
                u14(false)
            end)

            return function() -- Line: 96; upvalues: u41 (val), u53 (val)
                u41:Disconnect()
                u53:Disconnect()
            end
        end,
        v7
    )

    local useCallback = React.useCallback
    v7 = {a1.onClose}
    local v8 = useCallback(
        function() -- Line: 102; upvalues: u9 (val), a1 (val)
            u9(true)

            if a1.onClose then
                a1.onClose()
            end
        end,
        v7
    )

    if not u46 and not FFlagPromptsCoachmarkImpressionOnShow then
        if v2 and not v1 then
            if u40 and not v3 then
                return nil
            end

            if u52 and v4 then
                return nil
            end

            if u58 and v5 then
                return nil
            end

            if u64 and v6 then
                return nil
            end

            return React.createElement(
                Coachmark,
                {
                    title = a1.title,
                    text = a1.body,
                    isOpen = if not u40 then v2 and not v1 else true,
                    side = a1.side,
                    align = a1.align,
                    anchorRef = u194,
                    onClose = v8,
                    actions = a1.actions,
                    media = a1.media,
                    testId = a1.testId,
                }
            )
        end

        return nil
    end

    local u106 = React.useRef(false)
    local u130 = v2

    if u130 then
        u130 = not v1

        if u130 then
            u130 = not (u40 and not v3)

            if u130 then
                u130 = not (u52 and v4)

                if u130 then
                    u130 = not (u58 and v5)

                    if u130 then
                        u130 = not (u64 and v6)
                    end
                end
            end
        end
    end

    local useEffect_2 = React.useEffect
    local v9 = {}
    local collectionServiceAnchorTag = a1.collectionServiceAnchorTag
    local media = a1.media
    local onShown = if not FFlagPromptsCoachmarkImpressionOnShow then nil else a1.onShown
    v9[1] = u130
    v9[2] = collectionServiceAnchorTag
    v9[3] = media
    v9[4] = onShown

    useEffect_2(
        function()
            -- Line: 119
            -- upvalues: u130 (val), u106 (val), FFlagPromptsCoachmarkImpressionOnShow (upval), a1 (val), u46 (upval)
            -- upvalues: sendCoachmarkImpression (upval)
            if u130 and not u106.current then
                if FFlagPromptsCoachmarkImpressionOnShow and a1.onShown then
                    a1.onShown()
                end

                if u46 then
                    local media = a1.media
                    local v1 = media ~= nil

                    if typeof(media) == "table" and next(media) == nil then
                        v1 = false
                    end

                    sendCoachmarkImpression(a1.collectionServiceAnchorTag, v1)
                end

                u106.current = true
            end
        end,
        v9
    )

    if not u130 then
        return nil
    end

    return React.createElement(
        Coachmark,
        {
            title = a1.title,
            text = a1.body,
            isOpen = if not u40 then v2 and not v1 else true,
            side = a1.side,
            align = a1.align,
            anchorRef = u194,
            onClose = v8,
            actions = a1.actions,
            media = a1.media,
            testId = a1.testId,
        }
    )
end)