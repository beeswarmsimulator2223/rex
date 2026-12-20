-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Middlewares.createPersistenceMiddleware
-- Decompile time: 4.63 ms

local MemStorageService = game:GetService("MemStorageService")
local HttpService = game:GetService("HttpService")

return function(a1) -- Line: 8; upvalues: MemStorageService (val), HttpService (val); types: a1: table
    local u1 = {}

    function u1.persist(a1_2, a2) -- Line: 10; upvalues: MemStorageService (upval), a1 (val), HttpService (upval)
        local success = pcall(function()
            -- Line: 11
            -- upvalues: MemStorageService (upval), a1 (upval), HttpService (upval), a2 (val)
            MemStorageService:SetItem(a1.storeKey, (HttpService:JSONEncode(a2)))
        end)

        if not success then
            print("PersistenceMiddleware - failed to update the store", a1.storeKey)
        end

        return success
    end

    function u1.restore() -- Line: 19; upvalues: MemStorageService (upval), a1 (val), HttpService (upval)
        local success, err = pcall(function()
            -- Line: 20
            -- upvalues: MemStorageService (upval), a1 (upval), HttpService (upval)
            local Item = MemStorageService:GetItem(a1.storeKey)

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

    function u1.clean() -- Line: 32; upvalues: MemStorageService (upval), a1 (val)
        local success = pcall(function() -- Line: 33; upvalues: MemStorageService (upval), a1 (upval)
            MemStorageService:SetItem(a1.storeKey, "")
        end)

        if not success then
            print("PersistenceMiddleware - failed to clean the store", a1.storeKey)
        end

        return success
    end

    function u1.getMiddleware(a1) -- Line: 43; upvalues: u1 (val); types: a1: table
        return function(a1, a2) -- Line: 44; upvalues: u1 (upval)
            a2.changed:connect(function(a1, a2_2) -- Line: 47; upvalues: u1 (upval), a2 (val)
                u1.persist(a2, a1)
            end)
            return function(a1_2) -- Line: 50; upvalues: a1 (val)
                return a1(a1_2)
            end
        end
    end

    return u1
end