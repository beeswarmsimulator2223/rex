-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.createStore
-- Decompile time: 2.03 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local ChatModerationStatusHydrationMiddleware = require(Parent.AppChat.ChatModerationStatusHydrationMiddleware)
local ExpChatShared = require(Parent.ExpChatShared)
local Rodux = require(Parent.Rodux)
local RaiseActionAsEventMiddleware = ExpChatShared.RaiseActionAsEventMiddleware
local installReducer = require(script.Parent.installReducer)
local stickyTabMiddleware = require(script.Parent.StickyTabs.stickyTabMiddleware)
local FFlagAppChatReactiveFeatureRestrictions = require(Parent.SharedFlags).FFlagAppChatReactiveFeatureRestrictions
local FFlagExpChatStickyTabs = require(Parent.SharedFlags).FFlagExpChatStickyTabs

return function(a1)
    -- Line: 14
    -- upvalues: FFlagExpChatStickyTabs (val), Rodux (val), installReducer (val)
    -- upvalues: FFlagAppChatReactiveFeatureRestrictions (val), ChatModerationStatusHydrationMiddleware (val)
    -- upvalues: RaiseActionAsEventMiddleware (val), stickyTabMiddleware (val)
    if FFlagExpChatStickyTabs then
        return Rodux.Store.new(
            installReducer,
            a1,
            if not FFlagAppChatReactiveFeatureRestrictions then
                {Rodux.thunkMiddleware, RaiseActionAsEventMiddleware, stickyTabMiddleware}
            else
                {
                    Rodux.thunkMiddleware,
                    ChatModerationStatusHydrationMiddleware,
                    RaiseActionAsEventMiddleware,
                    stickyTabMiddleware,
                }
        )
    end

    return Rodux.Store.new(
        installReducer,
        a1,
        if not FFlagAppChatReactiveFeatureRestrictions then
            {Rodux.thunkMiddleware, RaiseActionAsEventMiddleware}
        else
            {
                Rodux.thunkMiddleware,
                ChatModerationStatusHydrationMiddleware,
                RaiseActionAsEventMiddleware,
            }
    )
end