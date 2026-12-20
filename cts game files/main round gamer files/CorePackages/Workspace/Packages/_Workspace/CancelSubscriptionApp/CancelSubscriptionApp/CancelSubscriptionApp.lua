-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.CancelSubscriptionApp
-- Decompile time: 8.59 ms

local GuiService = game:GetService("GuiService")
local CancelSubscriptionApp = script:FindFirstAncestor("CancelSubscriptionApp")
local Parent = CancelSubscriptionApp.Parent
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local CancelUserSubscriptionRequestContainer = require(CancelSubscriptionApp.Features.CancelSubscriptionRequest.CancelUserSubscriptionRequestContainer)
local CancelUserSubscriptionErrorContainer = require(CancelSubscriptionApp.Features.CancelSubscriptionError.CancelUserSubscriptionErrorContainer)
local CancelUserSubscriptionSuccessContainer = require(CancelSubscriptionApp.Features.CancelSubscriptionSuccess.CancelUserSubscriptionSuccessContainer)
local ScreenSizeContext = require(Parent.EconomyCommonCoreScriptHooks).ScreenSizeContext
local useCancelSubscriptionRequestedListenerEffect = require(CancelSubscriptionApp.Hooks.useCancelSubscriptionRequestedListenerEffect)
local selectPromptState = require(CancelSubscriptionApp.Store.Selectors.selectPromptState)
local CancelUserSubscriptionAsyncPromptStateEnum = require(CancelSubscriptionApp.Enums.CancelUserSubscriptionAsyncPromptStateEnum)
local FocusNavigationModalSurface = (require(Parent.EconomyCommonCoreScriptHooks)).FocusNavigationModalSurface

return function()
    -- Line: 20
    -- upvalues: React (val), useSelector (val), selectPromptState (val)
    -- upvalues: useCancelSubscriptionRequestedListenerEffect (val), CancelUserSubscriptionAsyncPromptStateEnum (val)
    -- upvalues: GuiService (val), ScreenSizeContext (val), FocusNavigationModalSurface (val)
    -- upvalues: CancelUserSubscriptionErrorContainer (val), CancelUserSubscriptionSuccessContainer (val)
    -- upvalues: CancelUserSubscriptionRequestContainer (val)
    local v1, u7 = React.useState(Vector2.new(0, 0))
    local u10 = useSelector(selectPromptState)

    useCancelSubscriptionRequestedListenerEffect(u10)

    local v2 = {u10}
    React.useEffect(
        function()
            -- Line: 26
            -- upvalues: u10 (val), CancelUserSubscriptionAsyncPromptStateEnum (upval), GuiService (upval)
            if u10 == CancelUserSubscriptionAsyncPromptStateEnum.None then
                GuiService.SelectedCoreObject = nil
            end
        end,
        v2
    )

    if u10 == CancelUserSubscriptionAsyncPromptStateEnum.None then
        return nil
    end

    local createElement = React.createElement
    local Provider = ScreenSizeContext.Provider
    local createElement_2 = React.createElement
    local v3 = {}

    v3[React.Change.AbsoluteSize] = function(a1) -- Line: 37; upvalues: u7 (val)
        u7(a1.AbsoluteSize)
    end

    v3.ScreenInsets = Enum.ScreenInsets.None

    return (createElement(
        Provider,
        {value = v1},
        createElement_2(
            "ScreenGui",
            v3,
            {
                FocusNavigationEffects = React.createElement(
                    FocusNavigationModalSurface,
                    {selectionGroupName = "CancelSubscriptionApp"},
                    {
                        Error = if u10 ~= CancelUserSubscriptionAsyncPromptStateEnum.Error then
                            nil
                        else
                            React.createElement(CancelUserSubscriptionErrorContainer),
                        Success = if u10 ~= CancelUserSubscriptionAsyncPromptStateEnum.Success then
                            nil
                        else
                            React.createElement(CancelUserSubscriptionSuccessContainer),
                        Request = if u10 ~= CancelUserSubscriptionAsyncPromptStateEnum.Request then
                            nil
                        else
                            React.createElement(CancelUserSubscriptionRequestContainer),
                    }
                ),
            }
        )
    ))
end