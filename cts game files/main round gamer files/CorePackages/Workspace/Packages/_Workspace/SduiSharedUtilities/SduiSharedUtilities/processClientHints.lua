-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.processClientHints
-- Decompile time: 13.59 ms

local attributeHintsInInputData, collectHintsInTemplateTree, v1, v2
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local SduiGameIconPrewarm = require(SduiSharedUtilities.SduiGameIconPrewarm)

require(SduiSharedUtilities.SduiIntegrationTypes)

local FFlagSduiPreloadImageClientHint = require(Parent.SharedFlags).FFlagSduiPreloadImageClientHint
local u17 = {
    prewarm_icon = SduiGameIconPrewarm.prewarmSmallIcons,
    prewarm_large_icon = SduiGameIconPrewarm.prewarmLargeIcons,
}

function collectHintsInTemplateTree(a1, a2, a3, a4)
    -- Line: 49
    -- upvalues: collectHintsInTemplateTree (val)
    -- types: a2: function, a3: table, a4: table
    local v1

    if type(a1) ~= "table" then
        return
    end

    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        if i ~= "client_hints" then
            if i ~= "roblox_component" or type(j) ~= "string" or j == "" then
                if type(j) == "table" then
                    collectHintsInTemplateTree(j, v4, v5, v6)
                end
            elseif not v6[j] then
                v6[j] = true
                v1 = v4(j)

                if v1 ~= nil then
                    collectHintsInTemplateTree(v1, v4, v5, v6)
                end
            end
        elseif type(j) == "table" then
            for k, n in j do
                if type(n) == "string" then
                    v5[n] = true
                end
            end
        elseif i ~= "roblox_component" or type(j) ~= "string" or j == "" then
            if type(j) == "table" then
                collectHintsInTemplateTree(j, v4, v5, v6)
            end
        elseif not v6[j] then
            v6[j] = true
            v1 = v4(j)

            if v1 ~= nil then
                collectHintsInTemplateTree(v1, v4, v5, v6)
            end
        end
    end
end

local u24 = setmetatable(
    {},
    {__mode = "k"}
)

local function getHintsDeclaredBy(a1, a2)
    -- Line: 89
    -- upvalues: u24 (val), collectHintsInTemplateTree (val)
    -- types: a2: function
    if a1 == nil then
        return {}
    end

    local v1 = u24[a1]

    if v1 ~= nil then
        return v1
    end

    local v2 = {}
    collectHintsInTemplateTree(
        a1,
        a2,
        v2,
        {}
    )

    u24[a1] = v2

    return v2
end

local function declaresHintWithHandler(a1, a2)
    -- Line: 106
    -- upvalues: getHintsDeclaredBy (val), u17 (val)
    -- types: a2: function
    for i in getHintsDeclaredBy(a1, a2) do
        if u17[i] then
            return true
        end
    end

    return false
end

local function anyTemplateDeclaresHintWithHandler(a1, a2)
    -- Line: 118
    -- upvalues: getHintsDeclaredBy (val), u17 (val)
    -- types: a2: function
    for i, j in a1.getKnownTemplates() do
        for k in getHintsDeclaredBy(j, a2) do
            if u17[k] then
                if true then
                    return true
                end

                break
            end
        end

        if false then
            return true
        end
    end

    return false
end

local u28 = {}

function u28.preload_image(a1) -- Line: 132; upvalues: SduiSharedUtilities (val)
    local builtConfigs = a1.builtConfigs

    if builtConfigs ~= nil then
        require(SduiSharedUtilities.SduiImagePreload).preloadImages(builtConfigs, a1.configKey, a1.surfaceKey)
    end
end

local function runResponseHandlers(a1, a2)
    -- Line: 145
    -- upvalues: getHintsDeclaredBy (val), u28 (val)
    -- types: a2: function
    local v1
    local v2 = {}

    for i, j in a1.getKnownTemplates() do
        for k in getHintsDeclaredBy(j, a2) do
            v1 = u28[k]

            if v1 and not v2[k] then
                v2[k] = true
                v1(v3)
            end
        end
    end
end

local function attributeHintTo(a1, a2, a3) -- Line: 158; types: a1: table, a2: string
    local v1 = a1[a2]

    if v1 == nil then
        a1[a2] = {}
    end

    table.insert(v1, a3)
end

function attributeHintsInInputData(a1, a2, a3, a4)
    -- Line: 181
    -- upvalues: getHintsDeclaredBy (val), u17 (val), attributeHintsInInputData (val)
    -- types: a2: function, a3: table, a4: table
    if type(a1) ~= "table" then
        return
    end

    local v1 = a3
    local roblox_component = a1.roblox_component
    local v2 = if type(roblox_component) ~= "string" then
        nil
    else
        if roblox_component == "" then nil else a2(roblox_component)

    if v2 ~= nil then
        local v3

        for i in getHintsDeclaredBy(v2, a2) do
            if u17[i] and not v1[i] then
                if v1 == a3 then
                    v1 = table.clone(a3)
                end

                v1[i] = true
                v3 = a4[i]

                if v3 == nil then
                    a4[i] = {}
                end

                table.insert(v3, a1)
            end
        end
    end

    for j, k in a1 do
        if type(k) == "table" then
            attributeHintsInInputData(k, a2, v1, a4)
        end
    end
end

local function runSubtreeHandlers(a1, a2)
    -- Line: 224
    -- upvalues: getHintsDeclaredBy (val), u17 (val), attributeHintsInInputData (val)
    -- types: a2: function
    local componentInputData, robloxComponentType, v1, v2, v3
    local v4 = {}
    local v5 = nil
    local v6 = nil
    local v7 = a2

    for i, j in a1.pageEntries, v5, v6 do
        robloxComponentType = j.robloxComponentType
        componentInputData = j.componentInputData

        if robloxComponentType and componentInputData then
            v1 = {}
            v2 = v7(robloxComponentType)

            if v2 ~= nil then
                for k in getHintsDeclaredBy(v2, v7) do
                    if u17[k] then
                        v1[k] = true
                        v3 = v4[k]

                        if v3 == nil then
                            v4[k] = {}
                        end

                        table.insert(v3, componentInputData)
                    end
                end
            end

            attributeHintsInInputData(componentInputData, v7, v1, v4)
        end
    end

    for n, m in v4 do
        u17[n](m)
    end
end

return function(a1)
    -- Line: 258
    -- upvalues: getHintsDeclaredBy (val), u17 (val), runSubtreeHandlers (val), FFlagSduiPreloadImageClientHint (val)
    -- upvalues: runResponseHandlers (val)
    local v1
    local getTemplateForRobloxComponent = a1.getTemplateForRobloxComponent

    if getTemplateForRobloxComponent == nil then
        return
    end

    local v2 = a1

    for i, j in a1.getKnownTemplates() do
        for k in getHintsDeclaredBy(j, getTemplateForRobloxComponent) do
            if u17[k] then
                if false then
                    break
                else
                    v1 = true
                end

                if v1 then
                    runSubtreeHandlers(v2, getTemplateForRobloxComponent)
                end

                if FFlagSduiPreloadImageClientHint then
                    runResponseHandlers(v2, getTemplateForRobloxComponent)
                end

                return
            end
        end

        if false then
            if true then
                runSubtreeHandlers(v2, getTemplateForRobloxComponent)
            end

            if FFlagSduiPreloadImageClientHint then
                runResponseHandlers(v2, getTemplateForRobloxComponent)
            end

            return
        end
    end

    if false then
        runSubtreeHandlers(v2, getTemplateForRobloxComponent)
    end

    if FFlagSduiPreloadImageClientHint then
        runResponseHandlers(v2, getTemplateForRobloxComponent)
    end
end