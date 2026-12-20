-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Persists.PersistStorage.PersistStorage
-- Decompile time: 1.93 ms

local MemStorageService = game:GetService("MemStorageService")
local HttpService = game:GetService("HttpService")
local u10 = {}
u10.__index = u10

function u10.new(a1) -- Line: 14; upvalues: u10 (val)
    return (setmetatable(
        {memStorageKey = a1},
        u10
    ))
end

function u10.getItem(a1) -- Line: 21; upvalues: MemStorageService (val), HttpService (val)
    local success, err = pcall(function()
        -- Line: 22
        -- upvalues: MemStorageService (upval), a1 (val), HttpService (upval)
        local Item = MemStorageService:GetItem(a1.memStorageKey)

        if Item and Item ~= "" then
            return HttpService:JSONDecode(Item)
        end

        return nil
    end)

    if success then
        return err
    end

    return nil
end

function u10.setItem(a1, a2) -- Line: 35; upvalues: MemStorageService (val), HttpService (val)
    return (pcall(function() -- Line: 36; upvalues: MemStorageService (upval), a1 (val), a2 (val), HttpService (upval)
        MemStorageService:SetItem(a1.memStorageKey, if not a2 then "" else if a2 == "" then "" else HttpService:JSONEncode(a2))
    end))
end

function u10.bindAndFire(a1, a2) -- Line: 42; upvalues: MemStorageService (val), HttpService (val)
    return (MemStorageService:BindAndFire(
        a1.memStorageKey,
        function(a1) -- Line: 43; upvalues: HttpService (upval), a2 (val)
            local v1 = nil

            if a1 and a1 ~= "" then
                v1 = HttpService:JSONDecode(a1)
            end

            if a2 then
                a2(v1)
            end
        end
    ))
end

return u10