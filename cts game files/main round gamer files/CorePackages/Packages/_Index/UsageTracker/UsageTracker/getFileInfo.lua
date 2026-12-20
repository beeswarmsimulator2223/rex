-- Script path: game:GetService("CorePackages").Packages._Index.UsageTracker.UsageTracker.getFileInfo
-- Decompile time: 0.94 ms

local CoreScriptSyncService = game:GetService("CoreScriptSyncService")
return function(a1, a2, a3)
    -- Line: 4
    -- upvalues: CoreScriptSyncService (val)
    -- types: a1: string, a2: string?, a3: boolean?
    local _game = game

    for i, j in string.split(a1, ".") do
        if _game == nil then
            break
        end

        _game = _game:FindFirstChild(j)
    end

    if typeof(_game) ~= "Instance" or not _game:IsA("ModuleScript") then
        warn("path led to non-ModuleScript:", a1, _game.ClassName)

        _game = nil
    end

    local v1 = nil

    if _game then
        v1 = CoreScriptSyncService:GetScriptFilePath(_game)

        if a2 then
            local v2, v3 = string.find(v1, a2, 1, true)

            if v2 then
                v1 = string.sub(v1, if not a3 then v3 + 1 else v2)
            end
        end
    end

    return _game, v1
end