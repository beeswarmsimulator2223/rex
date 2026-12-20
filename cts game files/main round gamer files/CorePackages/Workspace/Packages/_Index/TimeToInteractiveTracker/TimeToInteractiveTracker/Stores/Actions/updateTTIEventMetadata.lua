-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Stores.Actions.updateTTIEventMetadata
-- Decompile time: 2.47 ms

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local u12 = (require(TimeToInteractiveTracker.Logger)):new(script.Name)

require(script.Parent.Parent.types)

local mergeTTIEventMetadata = require(script.Parent.Parent.Parent.Utils.mergeTTIEventMetadata)

return function(a1) -- Line: 14; upvalues: u12 (val), mergeTTIEventMetadata (val)
    return function(a1_2, a2)
        -- Line: 15
        -- upvalues: a1 (val), u12 (upval), mergeTTIEventMetadata (upval)
        -- types: a1_2: string
        a1(function(a1) -- Line: 16; upvalues: a1_2 (val), u12 (upval), mergeTTIEventMetadata (upval), a2 (val)
            local v1 = a1[a1_2]

            if v1 == nil then
                u12:warning((("called before trackStart for eventName=%*"):format(a1_2)))
                return a1
            end

            local v2 = table.clone(a1)
            local v3 = table.clone(v1)
            v3.metadata = mergeTTIEventMetadata(v1.metadata, a2)
            v2[a1_2] = v3

            return v2
        end)
    end
end