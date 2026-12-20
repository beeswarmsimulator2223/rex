-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.StyleSheet.StyleSheetRegistry
-- Decompile time: 9.89 ms

local Parent = script.Parent.Parent
require(Parent.Enums.ColorMode)

local Device = require(Parent.Enums.Device)
local ThemeName = require(Parent.Enums.ThemeName)

require(Parent.Providers.Style.Tokens)
require(script.Parent.Rules.Types)

local Flags = require(Parent.Utility.Flags)
local devAssert = require(Parent.Utility.devAssert)
local getGeneratedRules = require(Parent.Utility.getGeneratedRules)
local getMainGui = require(Parent.Utility.getMainGui)
local getOverrideAttributes = require(script.Parent.getOverrideAttributes)
local scaleValue = require(Parent.Utility.scaleValue)
local HttpService = game:GetService("HttpService")
local Folder = Instance.new("Folder")
Folder.Name = "FoundationStyleSheets" .. HttpService:GenerateGUID(false)
local v1 = getMainGui()

devAssert(v1 ~= nil, "MainGui not found")

Folder.Parent = v1
local u76 = {}
local u77 = {}
local u78 = false

local function createStyleSheet(a1, a2, a3, a4, a5)
    -- Line: 61
    -- upvalues: Device (val), ThemeName (val), Folder (val), getOverrideAttributes (val), getGeneratedRules (val)
    -- types: a3: number?
    local Desktop = a2 or Device.Desktop
    local v1 = a3 or 1
    local Default = a5 or ThemeName.Default
    local StyleSheet = Instance.new("StyleSheet")
    local v2 = ("%*-"):format(Default)
    local v3 = if a4 == nil then
        ("%*%*-%*-%*"):format(v2, a1, Desktop, v1)
    else
        ("%*%*-%*-%*-%*"):format(v2, a1, Desktop, v1, (tostring(a4)))
    StyleSheet.Name = v3
    StyleSheet.Parent = Folder

    return {
        refCount = 0,
        themeName = Default,
        colorMode = a1,
        device = Desktop,
        scale = v1,
        tokenOverrides = a4,
        overrideAttributes = getOverrideAttributes(Default, a1, Desktop, a4),
        instance = StyleSheet,
        tags = {},
        rules = getGeneratedRules(Default, a1, Desktop),
        attributes = {},
    }
end

local function createStyleRule(a1, a2) -- Line: 92; types: a2: string
    local v1 = "." .. a2
    local v2 = v1
        .. (if a1.modifier == nil then "" else ":" .. a1.modifier)
            .. (if a1.pseudo == nil then "" else " ::" .. a1.pseudo)

    if a1.pseudoName ~= nil then
        v2 = v2 .. " #" .. a1.pseudoName
    end

    if a1.pseudo ~= nil and a1.pseudoName == nil then
        local v3
        v2 = v2 .. ", " .. v1 .. v3 .. " > " .. a1.pseudo
    end

    local StyleRule = Instance.new("StyleRule")
    StyleRule.Name = v2
    StyleRule.Priority = a1.priority or 1
    StyleRule.Selector = v2

    StyleRule:SetProperties(a1.properties)

    return StyleRule
end

local function applyAttributes(a1, a2)
    -- Line: 115
    -- upvalues: Flags (val), scaleValue (val)
    -- types: a1: table, a2: table?
    local v1, v2, value

    if not a2 then
        return
    end

    local v3 = nil
    local v4 = nil
    local v5 = a1

    for i, j in a2, v3, v4 do
        if not v5.attributes[j.name] then
            v1 = v5.overrideAttributes[j.name]
            value = if v1 == nil then j.value else v1
            v2 = if not Flags.FoundationDisableTokenScaling then
                scaleValue(value, v5.scale)
            else
                value
            v5.attributes[j.name] = true

            v5.instance:SetAttribute(j.name, v2)
        end
    end
end

local function addRegisteredStyleSheetTags(a1, a2)
    -- Line: 133
    -- upvalues: createStyleRule (val), applyAttributes (val)
    -- types: a1: table, a2: table
    local v1, v2, v3
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in a2, v4, v5 do
        if not v6.tags[j] then
            v2 = v6.rules[j]

            if v2 then
                v3 = createStyleRule(v2, j)
                v3.Parent = v6.instance

                applyAttributes(v6, v2.attributes)

                if v2.children then
                    for k, n in v2.children do
                        v1 = createStyleRule(n, n.tag)
                        v1.Parent = v6.instance

                        applyAttributes(v6, n.attributes)
                    end
                end

                v6.tags[j] = true
            end
        end
    end
end

local function resolveStyleSheet(a1, a2, a3, a4, a5)
    -- Line: 167
    -- upvalues: Device (val), ThemeName (val), u76 (val), u77 (val), createStyleSheet (val)
    -- types: a3: number?
    local Desktop = a2 or Device.Desktop
    local v1 = a3 or 1
    local Default = a5 or ThemeName.Default

    for i, j in u76 do
        if j.themeName == Default
            and j.colorMode == a1
            and j.device == Desktop
            and j.scale == v1
            and j.tokenOverrides == a4 then
            u77[i] = nil
            return i
        end
    end

    local v2 = createStyleSheet(a1, Desktop, v1, a4, Default)
    u76[v2.instance] = v2

    return v2.instance
end

local function destroyStyleSheet(a1) -- Line: 212; upvalues: u76 (val); types: a1: userdata
    local v1 = u76[a1]

    if v1 ~= nil and not (0 < v1.refCount) then
        u76[a1] = nil
        a1:Destroy()
    end
end

local function flushPendingCleanup() -- Line: 221; upvalues: u78 (ref), u77 (val), u76 (val)
    local v1
    u78 = false

    for i in u77 do
        u77[i] = nil
        v1 = u76[i]

        if v1 ~= nil and not (0 < v1.refCount) then
            u76[i] = nil
            i:Destroy()
        end
    end
end

local function scheduleCleanup(a1)
    -- Line: 229
    -- upvalues: u77 (val), u78 (ref), flushPendingCleanup (val)
    -- types: a1: userdata
    u77[a1] = true

    if u78 then
        return
    end

    u78 = true
    task.delay(5, flushPendingCleanup)
end

return {
    resolveStyleSheet = resolveStyleSheet,
    getStyleSheet = function(a1, a2, a3, a4, a5)
        -- Line: 273
        -- upvalues: resolveStyleSheet (val), u76 (val), u77 (val)
        -- types: a3: number?
        local v1 = resolveStyleSheet(a1, a2, a3, a4, a5)
        local v2 = u76[v1]

        if v2 == nil then
            return v1
        end

        v2.refCount = v2.refCount + 1
        u77[v1] = nil

        return v1
    end,
    addStyleTags = function(a1, a2)
        -- Line: 194
        -- upvalues: u76 (val), addRegisteredStyleSheetTags (val)
        -- types: a1: userdata, a2: table
        local v1 = u76[a1]

        if not v1 then
            error("StyleSheet not found in registry")
        end

        addRegisteredStyleSheetTags(v1, a2)
    end,
    acquireStyleSheet = function(a1) -- Line: 238; upvalues: u76 (val), u77 (val); types: a1: userdata
        local v1 = u76[a1]

        if v1 == nil then
            return
        end

        v1.refCount = v1.refCount + 1
        u77[a1] = nil
    end,
    releaseStyleSheet = function(a1)
        -- Line: 248
        -- upvalues: u76 (val), u77 (val), u78 (ref), flushPendingCleanup (val)
        -- types: a1: userdata
        local v1 = u76[a1]

        if v1 ~= nil and v1.refCount ~= 0 then
            v1.refCount = v1.refCount - 1

            if v1.refCount == 0 then
                u77[a1] = true

                if u78 then
                    return
                end

                u78 = true
                task.delay(5, flushPendingCleanup)
            end
        end
    end,
    flushPendingCleanup = flushPendingCleanup,
}