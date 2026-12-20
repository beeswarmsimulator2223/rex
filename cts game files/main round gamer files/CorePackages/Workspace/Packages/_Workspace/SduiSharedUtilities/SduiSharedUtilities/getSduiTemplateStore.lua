-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.getSduiTemplateStore
-- Decompile time: 5.78 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local Cryo = require(Parent.Cryo)

require(SduiSharedUtilities.SduiIntegrationTypes)

local function createSduiTemplateStore() -- Line: 26; upvalues: Cryo (val)
    local u0 = {}
    local u1 = {}
    local u2 = {}

    return {
        getTemplate = function(a1) -- Line: 37; upvalues: u0 (ref); types: a1: string
            return u0[a1]
        end,
        addTemplates = function(a1) -- Line: 43; upvalues: u0 (ref), Cryo (upval); types: a1: table
            u0 = Cryo.Dictionary.join(u0, a1)
        end,
        recordSurfaceTemplates = function(a1, a2) -- Line: 50; upvalues: u1 (ref); types: a1: string, a2: table?
            if a2 == nil then
                return
            end

            local v1 = u1[a1]

            if v1 == nil then
                u1[a1] = {}
            end

            for i, j in a2 do
                v1[i] = j
            end
        end,
        getCachedRobloxComponentToTemplateId = function(a1) -- Line: 68; upvalues: u1 (ref); types: a1: string
            local v1 = u1[a1]

            if v1 == nil then
                return {}
            end

            return v1
        end,
        getTemplateForRobloxComponent = function(a1, a2) -- Line: 78; upvalues: u1 (ref), u0 (ref); types: a1: string, a2: string
            local v1 = u1[a1]

            if v1 == nil then
                return nil
            end

            local v2 = v1[a2]

            if v2 == nil then
                return nil
            end

            return u0[v2]
        end,
        getSurfaceTemplateMaps = function(a1) -- Line: 90; upvalues: u1 (ref), u0 (ref); types: a1: string
            local v1
            local v2 = {}
            local v3 = {}
            local v4 = u1[a1]

            if v4 == nil then
                return v2, v3
            end

            for i, j in v4 do
                v1 = u0[j]

                if v1 then
                    v3[i] = v1
                    v2[j] = v1
                end
            end

            return v2, v3
        end,
        addLocalizedLiterals = function(a1) -- Line: 109; upvalues: u2 (ref); types: a1: table
            u2 = u2 or {}
            assert(u2, "localizedLiterals is nil")

            for i, j in a1 do
                u2[i] = j
            end
        end,
        getLocalizedLiterals = function() -- Line: 117; upvalues: u2 (ref)
            return u2 or {}
        end,
        clear = function() -- Line: 121; upvalues: u0 (ref), u1 (ref), u2 (ref)
            u0 = {}
            u1 = {}
            u2 = {}
        end,
    }
end

local u13 = nil

return function() -- Line: 145; upvalues: u13 (ref), createSduiTemplateStore (val)
    if u13 == nil then
        u13 = createSduiTemplateStore()
    end

    return u13
end