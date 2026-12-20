-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.fetchSduiTemplates
-- Decompile time: 3.53 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent

require(SduiSharedUtilities.SduiLoadTimer)

local createTemplateApiPrewarmRequestConfig = require(SduiSharedUtilities.createTemplateApiPrewarmRequestConfig)
local getSduiApiStore = require(SduiSharedUtilities.getSduiApiStore)
local Promise = require(Parent.Promise)

return function(a1, a2)
    -- Line: 18
    -- upvalues: createTemplateApiPrewarmRequestConfig (val), Promise (val), getSduiApiStore (val)
    -- types: a1: table, a2: boolean?
    local v1 = createTemplateApiPrewarmRequestConfig(a1)

    if v1 == nil then
        return Promise.reject("No valid SDUI surfaceKeys provided")
    end

    return getSduiApiStore().fetchIfNeeded(v1, a2)
end