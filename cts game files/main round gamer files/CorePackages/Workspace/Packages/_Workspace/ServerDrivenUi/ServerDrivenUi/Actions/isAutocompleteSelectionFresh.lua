-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.isAutocompleteSelectionFresh
-- Decompile time: 2.15 ms

local Parent = (script:FindFirstAncestor("ServerDrivenUi")).Parent
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)

return function(a1, a2, a3, a4)
    -- Line: 13
    -- upvalues: SduiSharedUtilities (val)
    -- types: a1: string?, a2: string, a3: number, a4: string
    local v1 = if not a1 then
        nil
    else
        SduiSharedUtilities.getSduiApiStore().getInputData(a1, "suggestions")
    local v2 = if not v1 then nil else if not v1.suggestions then nil else v1.suggestions[a3]
    local v3 = false

    if v1 ~= nil then
        v3 = false

        if v1.prefix == a2 then
            v3 = false

            if v2 ~= nil then
                v3 = v2.search_query == a4
            end
        end
    end

    return v3
end