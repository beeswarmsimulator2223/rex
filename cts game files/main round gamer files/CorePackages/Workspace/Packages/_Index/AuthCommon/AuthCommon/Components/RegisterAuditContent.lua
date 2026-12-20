-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.RegisterAuditContent
-- Decompile time: 1.85 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local useMemo = (require(Parent.React)).useMemo
local useCapturedAuditContent = (require(AuthCommon.Stores.AuditContentContext.AuditContentContext)).useCapturedAuditContent
local GetFFlagEnableAuditSystem = require(AuthCommon.Flags.GetFFlagEnableAuditSystem)

local function parseTranslationKey(a1) -- Line: 45; types: a1: string
    if a1 and a1 ~= "" then
        local v1 = string.split(a1, ".")

        if not (#v1 >= 3) then
            return "", a1
        end

        local v2 = v1[1] .. "." .. v1[2]
        local v3 = {}
        local v4 = #v1

        for i = 3, v4 do
            table.insert(v3, v1[i])
        end

        return v2, (table.concat(v3, "."))
    end

    return "", ""
end

return function(a1)
    -- Line: 70
    -- upvalues: GetFFlagEnableAuditSystem (val), useMemo (val), parseTranslationKey (val)
    -- upvalues: useCapturedAuditContent (val)
    -- types: a1: table
    if not GetFFlagEnableAuditSystem() then
        return nil
    end

    local translationKey = a1.translationKey
    local translatedSourceString = a1.translatedSourceString
    local parameters = a1.parameters
    local v1 = {translationKey, translatedSourceString, parameters}

    useCapturedAuditContent(
        translationKey,
        (useMemo(
            function()
                -- Line: 79
                -- upvalues: translationKey (val), translatedSourceString (val), parseTranslationKey (upval)
                -- upvalues: parameters (val)
                if translationKey and translatedSourceString then
                    local v1, v2 = parseTranslationKey(translationKey)

                    if v1 == "" then
                        return nil
                    end

                    return {
                        translationKey = v2,
                        translationNamespace = v1,
                        translatedSourceString = translatedSourceString,
                        parameters = parameters,
                    }
                end

                return nil
            end,
            v1
        ))
    )

    return nil
end