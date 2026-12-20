-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.getSduiComponentWrapper
-- Decompile time: 2.29 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.React)

local SduiComponent = require(SduiCoreSystem.SduiComponent)
local SduiFastPathComponent = require(SduiCoreSystem.SduiFastPathComponent)
local createSduiClientBindingWrappers = require(SduiCoreSystem.ClientBinding.createSduiClientBindingWrappers)

require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.SduiConfigTypes)

local u25 = nil

local function v1(a1) -- Line: 30; upvalues: u25 (ref), SduiFastPathComponent (val), SduiComponent (val)
    if a1 and a1.__isClientBinding then
        if not a1.propSignals
            and a1.isComponentFilteredSignal == nil
            and a1._requiresDataBinding ~= true then
            return u25.SduiClientBindingThinWrapper
        end

        return u25.SduiDataBindingWrapper
    end

    if a1 and a1.__processed and a1.conditionalProps == nil and a1.children == nil then
        if a1.templateKey ~= nil and a1.templateKey ~= "NONE" then
            return SduiComponent
        end

        return SduiFastPathComponent
    end

    return SduiComponent
end

u25 = (createSduiClientBindingWrappers(v1))

return v1