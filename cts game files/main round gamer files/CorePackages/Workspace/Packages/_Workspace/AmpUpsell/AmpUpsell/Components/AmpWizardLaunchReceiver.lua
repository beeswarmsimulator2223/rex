-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.AmpWizardLaunchReceiver
-- Decompile time: 1.82 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local AppAmpWizardLaunchBridge = require(AmpUpsell.Common.AppAmpWizardLaunchBridge)
local OpenAmpWizardContainer = require(AmpUpsell.Common.OpenAmpWizardContainer)

return function()
    -- Line: 9
    -- upvalues: useDispatch (val), React (val), AppAmpWizardLaunchBridge (val), OpenAmpWizardContainer (val)
    local u1 = useDispatch()
    local v1 = {u1}

    React.useEffect(
        function() -- Line: 12; upvalues: AppAmpWizardLaunchBridge (upval), u1 (val), OpenAmpWizardContainer (upval)
            local u3 = AppAmpWizardLaunchBridge.subscribe(function(a1)
                -- Line: 13
                -- upvalues: u1 (upval), OpenAmpWizardContainer (upval)
                local v1 = u1
                local featureName = a1.featureName
                local completionCallback = a1.completionCallback
                    or function() -- Line: 18
                    end

                v1(OpenAmpWizardContainer(featureName, completionCallback, a1.recourseData, a1.entryPointEventCtx, a1.extraParameters, a1.nameSpace, nil, nil, nil, a1.usePrologue, a1.prologueOptions))
            end)
            return function() -- Line: 31; upvalues: u3 (val)
                u3:disconnect()
            end
        end,
        v1
    )

    return nil
end