-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.connectIECPromptWrapper
-- Decompile time: 2.12 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Cryo = require(CorePackages.Packages.Cryo)
local Signals = require(CorePackages.Packages.Signals)
local useSignalState = require(CorePackages.Packages.SignalsReact).useSignalState
local Parent = script.Parent
local GetIECPublishPromptStore = require(Parent.Stores.GetIECPublishPromptStore)

require(Parent.Stores.GetIECPublishPromptStore.createIECPublishPromptStore)

local function IECPromptWrapper(a1)
    -- Line: 19
    -- upvalues: useSignalState (val), React (val), Cryo (val)
    -- types: a1: table
    return React.createElement(a1.component, Cryo.Dictionary.union(a1.componentProps, (useSignalState(a1.getMappedProps))))
end

local function renderConnection(a1) -- Line: 28; upvalues: React (val), IECPromptWrapper (val)
    return React.createElement(
        IECPromptWrapper,
        {
            component = a1.component,
            getMappedProps = a1.getMappedProps,
            componentProps = a1.props,
        }
    )
end

return function(a1)
    -- Line: 36
    -- upvalues: React (val), renderConnection (val), Signals (val), GetIECPublishPromptStore (val), Cryo (val)
    -- types: a1: function
    return function(a1_2)
        -- Line: 37
        -- upvalues: React (upval), renderConnection (upval), Signals (upval), GetIECPublishPromptStore (upval)
        -- upvalues: a1 (val), Cryo (upval)
        local v1 = React.PureComponent:extend("IECPromptWrapper(" .. (tostring(a1_2)) .. ")")
        v1.component = a1_2
        v1.render = renderConnection
        v1.getMappedProps = Signals.createComputed(
            function(a1_2) -- Line: 41; upvalues: GetIECPublishPromptStore (upval), a1 (upval)
                return a1(GetIECPublishPromptStore(false), a1_2)
            end,
            Cryo.Dictionary.equals
        )

        return v1
    end
end