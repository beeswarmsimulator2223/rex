-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Utils.contactImporterModalInfoUpdater
-- Decompile time: 4.69 ms

local Constants = require(script.Parent.Parent.Parent.ContactImporter.Common.Constants)
local EngineFeature = game:GetEngineFeature(Constants.UNIVERSAL_APP_CONTACT_IMPORTER_STORAGE_KEYS)

return {
    addSeenCount = function(a1, a2, a3) -- Line: 9; upvalues: EngineFeature (val), Constants (val); types: a1: table, a3: string
        if not EngineFeature then
            return
        end

        local success, err = pcall(function() -- Line: 13; upvalues: a2 (val), Constants (upval)
            return a2:GetItem(Constants.LOCAL_STORAGE_KEY_MODAL_DISPLAY_COUNT)
        end)

        if success then
            local u34 = ""

            if err ~= "" then
                local v1, v2, v3, v4
                local v5 = false
                local v6 = a3

                for i in string.gmatch(err or "", "([^,]+)") do
                    v1 = string.split(i, ":")
                    v2 = v1[1]
                    v3 = tonumber(v1[2]) or 0

                    if v2 == v6 then
                        v5 = true
                        v3 = v3 + 1
                    end

                    v4 = v2 .. ":" .. tostring(v3)
                    u34 = if u34 == "" then v4 else u34 .. "," .. v4
                end

                if not v5 then
                    u34 = u34 .. "," .. v6 .. ":1"
                end
            else
                u34 = a3 .. ":1"
            end

            pcall(function() -- Line: 44; upvalues: a2 (val), Constants (upval), u34 (ref)
                local v1 = u34
                a2:SetItem(Constants.LOCAL_STORAGE_KEY_MODAL_DISPLAY_COUNT, v1)
                a2:Flush()
            end)
        end
    end,
    updateTimestamp = function(a1, a2, a3, a4)
        -- Line: 51
        -- upvalues: EngineFeature (val), Constants (val)
        -- types: a1: table, a3: string, a4: number
        if not EngineFeature then
            return
        end

        local success, err = pcall(function() -- Line: 60; upvalues: a2 (val), Constants (upval)
            return a2:GetItem(Constants.LOCAL_STORAGE_KEY_MODAL_TIMESTAMP)
        end)

        if success then
            local u40 = ""

            if err ~= "" then
                local v1, v2, v3, v4
                local v5 = false
                local v6, v7 = a3, a4

                for i in string.gmatch(err or "", "([^,]+)") do
                    v1 = string.split(i, ":")
                    v2 = v1[1]
                    v3 = v1[2]

                    if v2 == v6 then
                        v3 = tostring(v7)
                        v5 = true
                    end

                    v4 = v2 .. ":" .. tostring(v3)
                    u40 = if u40 == "" then v4 else u40 .. "," .. v4
                end

                if not v5 then
                    u40 = u40 .. "," .. v6 .. ":" .. tostring(v7)
                end
            else
                u40 = a3 .. ":" .. tostring(a4)
            end

            pcall(function() -- Line: 92; upvalues: a2 (val), Constants (upval), u40 (ref)
                local v1 = u40
                a2:SetItem(Constants.LOCAL_STORAGE_KEY_MODAL_TIMESTAMP, v1)
                a2:Flush()
            end)
        end
    end,
}