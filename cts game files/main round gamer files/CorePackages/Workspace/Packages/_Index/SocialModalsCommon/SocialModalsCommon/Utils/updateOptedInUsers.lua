-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialModalsCommon.SocialModalsCommon.Utils.updateOptedInUsers
-- Decompile time: 2.95 ms

local Constants = require(script.Parent.Parent.Constants)
local EngineFeature = game:GetEngineFeature(Constants.UNIVERSAL_APP_CONTACT_IMPORTER_STORAGE_KEYS)

return {
    clearLocalStorage = function(a1, a2) -- Line: 6; upvalues: EngineFeature (val), Constants (val)
        if not EngineFeature then
            return
        end

        pcall(function() -- Line: 10; upvalues: a2 (val), Constants (upval)
            a2:SetItem(Constants.LOCAL_STORAGE_KEY_OPTED_IN_USERS, "")
            a2:Flush()
        end)
    end,
    addUserToLocalStorage = function(a1, a2, a3) -- Line: 16; upvalues: EngineFeature (val), Constants (val)
        if not EngineFeature then
            return
        end

        local success, err = pcall(function() -- Line: 21; upvalues: a2 (val), Constants (upval)
            return a2:GetItem(Constants.LOCAL_STORAGE_KEY_OPTED_IN_USERS)
        end)

        if success then
            local v1 = {a3}

            if err ~= nil and err ~= "" then
                local v2 = #v1 + 1

                for i in string.gmatch(err, "([^,]+)") do
                    if i == a3 then
                        return
                    end

                    v1[v2] = i
                    v2 = v2 + 1
                end
            end

            local u37 = (table.concat(v1, ","):gsub("%s+", ""))
            pcall(function() -- Line: 41; upvalues: a2 (val), Constants (upval), u37 (ref)
                local v1 = u37
                a2:SetItem(Constants.LOCAL_STORAGE_KEY_OPTED_IN_USERS, v1)
                a2:Flush()
            end)
        end
    end,
}