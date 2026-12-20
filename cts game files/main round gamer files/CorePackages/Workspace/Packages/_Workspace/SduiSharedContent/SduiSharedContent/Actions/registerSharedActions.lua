-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Actions.registerSharedActions
-- Decompile time: 10.63 ms

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry
local FFlagSduiDismissPromptAction = require(Parent.SharedFlags).FFlagSduiDismissPromptAction
local FFlagLuaAppSduiMovePromptsActions = require(Parent.SharedFlags).FFlagLuaAppSduiMovePromptsActions
local FFlagSduiActionSequence = require(Parent.SharedFlags).FFlagSduiActionSequence
local FFlagSduiNavigate = require(Parent.SharedFlags).FFlagSduiNavigate
local FFlagSduiSetPageScopeFieldAction = require(SduiSharedContent.Flags.FFlagSduiSetPageScopeFieldAction)
local FFlagSduiReactionsComponent = (require(Parent.SharedFlags)).FFlagSduiReactionsComponent

return function()
    -- Line: 23
    -- upvalues: SduiActionType (val), SduiSharedContent (val), FFlagSduiDismissPromptAction (val)
    -- upvalues: FFlagLuaAppSduiMovePromptsActions (val), FFlagSduiActionSequence (val), FFlagSduiNavigate (val)
    -- upvalues: FFlagSduiSetPageScopeFieldAction (val), FFlagSduiReactionsComponent (val)
    -- upvalues: getSduiActionHandlerRegistry (val)
    local v1 = {}
    v1[SduiActionType.CustomAnalyticsEvent] = {
        skipUnifiedLogging = true,
        lazyHandler = function() -- Line: 29; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Actions.SduiAnalyticsEventAction)
        end,
    }
    v1[SduiActionType.LoadMoreFromApi] = {
        skipUnifiedLogging = true,
        lazyHandler = function() -- Line: 35; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Actions.SduiLoadMoreFromApi)
        end,
    }
    v1[SduiActionType.RefreshFromApi] = {
        skipUnifiedLogging = true,
        lazyHandler = function() -- Line: 41; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Actions.SduiRefreshFromApi)
        end,
    }
    v1[SduiActionType.Share] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 47; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Actions.SduiShareAction)
        end,
    }
    v1[SduiActionType.OpenSocialProofUserListSheet] = {
        skipUnifiedLogging = true,
        lazyHandler = function() -- Line: 53; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Actions.SduiOpenSocialProofUserListSheetAction)
        end,
    }
    local DismissPrompt = SduiActionType.DismissPrompt
    v1[DismissPrompt] = if not FFlagSduiDismissPromptAction or FFlagLuaAppSduiMovePromptsActions then
        nil
    else
        {
            skipUnifiedLogging = false,
            lazyHandler = function() -- Line: 62; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Actions.SduiDismissPromptAction)
            end,
        }
    v1[SduiActionType.ShowToast] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 69; upvalues: SduiSharedContent (upval)
            return require(SduiSharedContent.Actions.SduiShowToastAction)
        end,
    }
    local ActionSequence = SduiActionType.ActionSequence
    v1[ActionSequence] = if not FFlagSduiActionSequence then
        nil
    else
        {
            skipUnifiedLogging = true,
            lazyHandler = function() -- Line: 78; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Actions.SduiActionSequenceAction)
            end,
        }
    local Navigate = SduiActionType.Navigate
    v1[Navigate] = if not FFlagSduiNavigate then
        nil
    else
        {
            lazyHandler = function() -- Line: 86; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Actions.SduiNavigateAction)
            end,
        }
    local SetPageScopeField = SduiActionType.SetPageScopeField
    v1[SetPageScopeField] = if not FFlagSduiSetPageScopeFieldAction then
        nil
    else
        {
            lazyHandler = function() -- Line: 93; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Actions.SduiSetPageScopeFieldAction)
            end,
        }
    local ToggleContentReaction = SduiActionType.ToggleContentReaction
    v1[ToggleContentReaction] = if not FFlagSduiReactionsComponent then
        nil
    else
        {
            skipUnifiedLogging = false,
            lazyHandler = function() -- Line: 100; upvalues: SduiSharedContent (upval)
                return require(SduiSharedContent.Actions.SduiToggleContentReactionAction)
            end,
        }

    getSduiActionHandlerRegistry().registerActionHandlerConfigs(v1)
end