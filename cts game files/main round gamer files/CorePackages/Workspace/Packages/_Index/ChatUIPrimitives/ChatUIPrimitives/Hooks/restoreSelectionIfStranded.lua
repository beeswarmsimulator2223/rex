-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Hooks.restoreSelectionIfStranded
-- Decompile time: 0.67 ms

local function isSelectionOnScreen(a1) -- Line: 8; types: a1: userdata?
    if a1 == nil then
        return false
    end

    local success, err = pcall(function() -- Line: 12; upvalues: a1 (val)
        return a1:IsDescendantOf(game)
    end)

    return success and err
end

return function(a1, a2) -- Line: 18; types: a1: userdata, a2: userdata?
    local v1

    if a2 == nil then
        return
    end

    local SelectedCoreObject = a1.SelectedCoreObject

    if SelectedCoreObject ~= nil then
        local success, err = pcall(function() -- Line: 12; upvalues: SelectedCoreObject (val)
            return SelectedCoreObject:IsDescendantOf(game)
        end)
        v1 = success and err
    else
        v1 = false
    end

    if not v1 then
        a1.SelectedCoreObject = a2
    end
end