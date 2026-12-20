-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.checkUnifiedEventFields
-- Decompile time: 33.40 ms

local UnifiedEventTypes = require(script.Parent.Generated.UnifiedEventTypes)

local function hasValidValue(a1, a2) -- Line: 21
    local toEnum = a1.toEnum

    if toEnum ~= nil then
        local v1 = false

        if type(a2) == "number" then
            v1 = toEnum(a2) ~= nil
        end

        return v1
    end

    local luauType = a1.luauType
    local v2 = true

    if luauType ~= nil then
        v2 = type(a2) == luauType
    end

    return v2
end

local function hasValidValues(a1) -- Line: 30; upvalues: UnifiedEventTypes (val); types: a1: table
    local luauType, toEnum, v1, v2
    local v3 = nil
    local v4 = nil

    for i, j in UnifiedEventTypes.PayloadKeyChecks, v3, v4 do
        v1 = a1[i]

        if v1 ~= nil then
            toEnum = j.toEnum

            if toEnum == nil then
                luauType = j.luauType
                v2 = true

                if luauType ~= nil then
                    v2 = type(v1) == luauType
                end
            else
                v2 = false

                if type(v1) == "number" then
                    v2 = toEnum(v1) ~= nil
                end
            end

            if not v2 then
                return false
            end
        end
    end

    return true
end

local function hasAll(a1, a2) -- Line: 40; types: a1: table, a2: table
    for i, j in a2 do
        if a1[j] == nil then
            return false
        end
    end

    return true
end

local function hasAny(a1, a2) -- Line: 49; types: a1: table, a2: table
    for i, j in a2 do
        if a1[j] ~= nil then
            return true
        end
    end

    return false
end

local function hasAction(a1, a2) -- Line: 58
    for i, j in a1.actions do
        if j == a2 then
            return true
        end
    end

    return false
end

local function matchesShape(a1, a2, a3) -- Line: 67; types: a1: table
    local anyOf, v1

    for i, j in a3.actions do
        if j == a2 then
            if true then
                for k, n in a3.required do
                    if a1[n] == nil then
                        if false then
                            for m, i5 in a3.forbidden do
                                if a1[i5] ~= nil then
                                    if true then
                                        return false
                                    end

                                    anyOf = a3.anyOf
                                    v1 = true

                                    if anyOf ~= nil then
                                        for i6, i7 in anyOf do
                                            if a1[i7] ~= nil then
                                                return true
                                            end
                                        end

                                        v1 = false
                                    end

                                    return v1
                                end
                            end

                            if true then
                                anyOf = a3.anyOf
                                v1 = true

                                if anyOf ~= nil then
                                    for i8, i9 in anyOf do
                                        if a1[i9] ~= nil then
                                            return true
                                        end
                                    end

                                    v1 = false
                                end

                                return v1
                            end
                        end

                        return false
                    end
                end

                if true then
                    for i10, i11 in a3.forbidden do
                        if a1[i11] ~= nil then
                            if true then
                                return false
                            end

                            anyOf = a3.anyOf
                            v1 = true

                            if anyOf ~= nil then
                                for i12, i13 in anyOf do
                                    if a1[i13] ~= nil then
                                        return true
                                    end
                                end

                                v1 = false
                            end

                            return v1
                        end
                    end

                    if true then
                        anyOf = a3.anyOf
                        v1 = true

                        if anyOf ~= nil then
                            for i14, i15 in anyOf do
                                if a1[i15] ~= nil then
                                    return true
                                end
                            end

                            v1 = false
                        end

                        return v1
                    end
                end
            end

            return false
        end
    end

    if false then
        for i16, i17 in a3.required do
            if a1[i17] == nil then
                if false then
                    for i18, i19 in a3.forbidden do
                        if a1[i19] ~= nil then
                            if true then
                                return false
                            end

                            anyOf = a3.anyOf
                            v1 = true

                            if anyOf ~= nil then
                                for i20, i21 in anyOf do
                                    if a1[i21] ~= nil then
                                        return true
                                    end
                                end

                                v1 = false
                            end

                            return v1
                        end
                    end

                    if true then
                        anyOf = a3.anyOf
                        v1 = true

                        if anyOf ~= nil then
                            for i22, i23 in anyOf do
                                if a1[i23] ~= nil then
                                    return true
                                end
                            end

                            v1 = false
                        end

                        return v1
                    end
                end

                return false
            end
        end

        if true then
            for i24, i25 in a3.forbidden do
                if a1[i25] ~= nil then
                    if true then
                        return false
                    end

                    anyOf = a3.anyOf
                    v1 = true

                    if anyOf ~= nil then
                        for i26, i27 in anyOf do
                            if a1[i27] ~= nil then
                                return true
                            end
                        end

                        v1 = false
                    end

                    return v1
                end
            end

            if true then
                anyOf = a3.anyOf
                v1 = true

                if anyOf ~= nil then
                    for i28, i29 in anyOf do
                        if a1[i29] ~= nil then
                            return true
                        end
                    end

                    v1 = false
                end

                return v1
            end
        end
    end

    return false
end

return function(a1) -- Line: 75; upvalues: hasValidValues (val), UnifiedEventTypes (val), matchesShape (val)
    if not hasValidValues(a1) then
        return false
    end

    for i, j in UnifiedEventTypes.PayloadShapes do
        if matchesShape(a1, a1.action, j) then
            return true
        end
    end

    return false
end