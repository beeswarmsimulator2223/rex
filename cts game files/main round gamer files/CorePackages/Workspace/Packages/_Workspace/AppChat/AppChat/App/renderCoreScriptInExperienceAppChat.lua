-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.renderCoreScriptInExperienceAppChat
-- Decompile time: 6.85 ms

local CoreGui = game:GetService("CoreGui")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local ReactRoblox = require(Parent.ReactRoblox)
local Rodux = require(Parent.Rodux)
local Provider = FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider
local AppChatReducer = require(AppChat.App.AppChatReducer)
local InExperienceAppChat = require(AppChat.App.InExperienceAppChat)
local InExperienceAppChatProviders = require(AppChat.App.InExperienceAppChatProviders)
local FFlagUseSignalsForSquadExperienceInvite = require(Parent.SharedFlags).FFlagUseSignalsForSquadExperienceInvite
local ChatModerationStatusHydrationMiddleware = require(AppChat.Middleware.ChatModerationStatusHydrationMiddleware)
local SignalsConversationMiddleware = require(AppChat.Middleware.SignalsConversationMiddleware)
local SignalsMessageIngestionMiddleware = require(AppChat.Middleware.SignalsMessageIngestionMiddleware)
local SignalsUnreadMessageCountMiddleware = require(AppChat.Middleware.SignalsUnreadMessageCountMiddleware)
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local ChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext)

return function(a1, a2, a3)
    -- Line: 28
    -- upvalues: CoreGui (val), FFlagAppChatPerfTracking (val), AppChatPerfTracker (val), ChatPlacementContext (val)
    -- upvalues: ReactRoblox (val), Rodux (val), SignalsMessageIngestionMiddleware (val)
    -- upvalues: SignalsConversationMiddleware (val), AppChat (val), ChatModerationStatusHydrationMiddleware (val)
    -- upvalues: SignalsUnreadMessageCountMiddleware (val), FFlagUseSignalsForSquadExperienceInvite (val), Parent (val)
    -- upvalues: AppChatReducer (val), ReactFocusNavigation (val), React (val), Provider (val)
    -- upvalues: InExperienceAppChatProviders (val), InExperienceAppChat (val)
    local Folder = Instance.new("Folder")
    Folder.Name = "AppChat"
    Folder.Parent = CoreGui

    if FFlagAppChatPerfTracking then
        AppChatPerfTracker.setSharedContext({placement = ChatPlacementContext.Enum.InExperienceDefault})
    end

    local v1 = ReactRoblox.createRoot(Folder)
    local v2 = {Rodux.thunkMiddleware}

    table.insert(v2, SignalsMessageIngestionMiddleware)
    table.insert(v2, SignalsConversationMiddleware)
    table.insert(v2, (require(AppChat.Middleware.SignalsFriendsChatSettingsMiddleware)))
    table.insert(v2, ChatModerationStatusHydrationMiddleware)
    table.insert(v2, SignalsUnreadMessageCountMiddleware)

    if FFlagUseSignalsForSquadExperienceInvite then
        table.insert(v2, (require(Parent.SquadsCore.Middleware)).SignalsSquadMiddleware)
    end

    local SignalsMiddleware = require(Parent.SignalsMiddleware)
    local v3 = SignalsMiddleware.ActionHandlers.create()

    require(AppChat.Handlers.registerAppChatSignalsActionHandlers)(v3)
    table.insert(v2, (SignalsMiddleware.createSignalsMiddleware(v3)))

    local u85 = Rodux.Store.new(AppChatReducer, nil, v2)
    local u92 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)

    v1:render(
        ((function()
            -- Line: 73
            -- upvalues: React (upval), ReactFocusNavigation (upval), u92 (val), Provider (upval)
            -- upvalues: InExperienceAppChatProviders (upval), u85 (val), a3 (val), a2 (val), a1 (val)
            -- upvalues: InExperienceAppChat (upval)
            return React.createElement(
                ReactFocusNavigation.FocusNavigationContext.Provider,
                {value = u92},
                {
                    FocusNavigationRegistryProvider = React.createElement(
                        Provider,
                        nil,
                        {
                            InExperienceAppChatProviders = React.createElement(
                                InExperienceAppChatProviders,
                                {
                                    store = u85,
                                    updateAppChatUnreadMessagesCount = a3,
                                    parentContainerContext = a2,
                                    apolloClient = a1,
                                },
                                {appChat = React.createElement(InExperienceAppChat)}
                            ),
                        }
                    ),
                }
            )
        end)())
    )

    return v1
end