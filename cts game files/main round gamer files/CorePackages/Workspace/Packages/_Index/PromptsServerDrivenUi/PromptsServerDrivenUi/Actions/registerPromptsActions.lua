-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PromptsServerDrivenUi.PromptsServerDrivenUi.Actions.registerPromptsActions
-- Decompile time: 2.35 ms

local PromptsServerDrivenUi = script:FindFirstAncestor("PromptsServerDrivenUi")
local Parent = PromptsServerDrivenUi.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry
local FFlagSduiDismissPromptAction = require(Parent.SharedFlags).FFlagSduiDismissPromptAction
local FFlagLuaAppSduiMovePromptsActions = require(Parent.SharedFlags).FFlagLuaAppSduiMovePromptsActions
local FFlagSduiRequestPushNotificationPermissionActionHandler = require(Parent.SharedFlags).FFlagSduiRequestPushNotificationPermissionActionHandler
local FFlagSduiMilestoneCountActions = (require(Parent.SharedFlags)).FFlagSduiMilestoneCountActions

return function()
    -- Line: 17
    -- upvalues: SduiActionType (val), FFlagLuaAppSduiMovePromptsActions (val), FFlagSduiDismissPromptAction (val)
    -- upvalues: PromptsServerDrivenUi (val), FFlagSduiRequestPushNotificationPermissionActionHandler (val)
    -- upvalues: FFlagSduiMilestoneCountActions (val), getSduiActionHandlerRegistry (val)
    local v1 = {}
    local DismissPrompt = SduiActionType.DismissPrompt
    v1[DismissPrompt] = if not FFlagLuaAppSduiMovePromptsActions or not FFlagSduiDismissPromptAction then
        nil
    else
        {
            skipUnifiedLogging = false,
            lazyHandler = function() -- Line: 21; upvalues: PromptsServerDrivenUi (upval)
                return require(PromptsServerDrivenUi.Actions.SduiDismissPromptAction)
            end,
        }
    local RequestPushNotificationPermission = SduiActionType.RequestPushNotificationPermission
    v1[RequestPushNotificationPermission] = if not FFlagSduiRequestPushNotificationPermissionActionHandler then
        nil
    else
        {
            skipUnifiedLogging = false,
            lazyHandler = function() -- Line: 29; upvalues: PromptsServerDrivenUi (upval)
                return require(PromptsServerDrivenUi.Actions.SduiRequestPushNotificationPermissionAction)
            end,
        }
    local IncrementMilestoneCount = SduiActionType.IncrementMilestoneCount
    v1[IncrementMilestoneCount] = if not FFlagSduiMilestoneCountActions then
        nil
    else
        {
            skipUnifiedLogging = false,
            lazyHandler = function() -- Line: 37; upvalues: PromptsServerDrivenUi (upval)
                return require(PromptsServerDrivenUi.Actions.SduiIncrementMilestoneCountAction)
            end,
        }
    local SetMilestoneCount = SduiActionType.SetMilestoneCount
    v1[SetMilestoneCount] = if not FFlagSduiMilestoneCountActions then
        nil
    else
        {
            skipUnifiedLogging = false,
            lazyHandler = function() -- Line: 45; upvalues: PromptsServerDrivenUi (upval)
                return require(PromptsServerDrivenUi.Actions.SduiSetMilestoneCountAction)
            end,
        }

    getSduiActionHandlerRegistry().registerActionHandlerConfigs(v1)
end