-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CustomForms.CustomForms.Sdui.registerCustomForms
-- Decompile time: 1.51 ms

local CustomForms = script:FindFirstAncestor("CustomForms")
local Parent = CustomForms.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiComponentType = SduiCoreSystem.SduiComponentType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry
local getSduiComponentRegistry = SduiCoreSystem.getSduiComponentRegistry
local SharedFlags = require(Parent.SharedFlags)
local FFlagSduiCustomFormEnabled = SharedFlags.FFlagSduiCustomFormEnabled

if FFlagSduiCustomFormEnabled then
    FFlagSduiCustomFormEnabled = SharedFlags.FFlagSduiUnwrapStructPropEnvelope

    if FFlagSduiCustomFormEnabled then
        FFlagSduiCustomFormEnabled = SharedFlags.FFlagSduiApiStoreUpdateInputData
    end
end

local function registerCustomFormActions()
    -- Line: 23
    -- upvalues: SduiActionType (val), FFlagSduiCustomFormEnabled (val), CustomForms (val)
    -- upvalues: getSduiActionHandlerRegistry (val)
    local v1 = {}
    local SubmitCustomFormResponse = SduiActionType.SubmitCustomFormResponse
    v1[SubmitCustomFormResponse] = if not FFlagSduiCustomFormEnabled then
        nil
    else
        {
            skipUnifiedLogging = false,
            lazyHandler = function() -- Line: 27; upvalues: CustomForms (upval)
                return require(CustomForms.Sdui.SduiSubmitCustomFormResponseAction)
            end,
        }
    local RefreshCustomFormResults = SduiActionType.RefreshCustomFormResults
    v1[RefreshCustomFormResults] = if not FFlagSduiCustomFormEnabled then
        nil
    else
        {
            skipUnifiedLogging = true,
            lazyHandler = function() -- Line: 35; upvalues: CustomForms (upval)
                return require(CustomForms.Sdui.SduiRefreshCustomFormResultsAction)
            end,
        }

    getSduiActionHandlerRegistry().registerActionHandlerConfigs(v1)
end

local function registerCustomFormComponents()
    -- Line: 46
    -- upvalues: SduiComponentType (val), FFlagSduiCustomFormEnabled (val), CustomForms (val)
    -- upvalues: getSduiComponentRegistry (val)
    local v1 = {}
    local CustomForm = SduiComponentType.CustomForm
    v1[CustomForm] = if not FFlagSduiCustomFormEnabled then
        nil
    else
        {
            getLazyComponent = function() -- Line: 50; upvalues: CustomForms (upval)
                return require(CustomForms.Sdui.SduiCustomForm)
            end,
        }

    getSduiComponentRegistry().registerComponentDefinitions(v1)
end

return {
    registerCustomForms = function() -- Line: 59; upvalues: registerCustomFormActions (val), registerCustomFormComponents (val)
        registerCustomFormActions()
        registerCustomFormComponents()
    end,
    registerCustomFormActions = registerCustomFormActions,
    registerCustomFormComponents = registerCustomFormComponents,
}