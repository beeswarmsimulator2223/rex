-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Style.Tokens
-- Decompile time: 3.65 ms

local dependencies = require(script.dependencies)
local Parent_2 = script.Parent.Parent.Parent
local GetTokenGenerators = dependencies.GetTokenGenerators
local GetFoundationTokens = dependencies.GetFoundationTokens
local UIBloxConfig = require(Parent_2.UIBloxConfig)
local Types = require(script.Types)
local Constants = require(script.Parent.Constants)
local u22 = {}

local function getPlatformScale(a1, a2)
    -- Line: 19
    -- upvalues: UIBloxConfig (val), Constants (val)
    -- types: a2: number?
    if UIBloxConfig.disableTokenScaling then
        return 1
    end

    if a2 == nil then
        a2 = 1
    end

    local v1 = math.clamp(a2, 0, (1 / 0))
    local v2 = 1

    if a1 == Constants.DeviceType.Console then
        v2 = 1.5
    end

    return v2 * v1
end

return {
    getTokens = function(a1, a2, a3)
        -- Line: 39
        -- upvalues: GetTokenGenerators (val), Constants (val), UIBloxConfig (val)
        -- types: a3: number?
        local v1
        local v2 = GetTokenGenerators(a2) or GetTokenGenerators(Constants.DefaultThemeName)
        local v3 = a3

        if not UIBloxConfig.disableTokenScaling then
            if v3 == nil then
                v3 = 1
            end

            v3 = math.clamp(v3, 0, (1 / 0))
            local v4 = 1

            if a1 == Constants.DeviceType.Console then
                v4 = 1.5
            end

            v1 = v4 * v3
        else
            v1 = 1
        end

        return {
            Global = v2.Global(v1),
            Semantic = v2.Semantic(v1),
            Component = v2.Component(v1),
        }
    end,
    Types = Types,
    getFoundationTokens = function(a1, a2, a3)
        -- Line: 50
        -- upvalues: UIBloxConfig (val), Constants (val), u22 (val), GetFoundationTokens (val)
        -- types: a3: number?
        local v1, v2
        local v3 = a3

        if not UIBloxConfig.disableTokenScaling then
            if v3 == nil then
                v3 = 1
            end

            v3 = math.clamp(v3, 0, (1 / 0))
            v2 = 1

            if a1 == Constants.DeviceType.Console then
                v2 = 1.5
            end

            v1 = v2 * v3
        else
            v1 = 1
        end

        if not UIBloxConfig.shareDerivedStyleTokens then
            return (GetFoundationTokens(a2) or GetFoundationTokens(Constants.DefaultThemeName))(v1)
        end

        v3 = ("%*|%*"):format(a2, v1)
        v2 = u22[v3]

        if v2 == nil then
            u22[v3] = ((GetFoundationTokens(a2) or GetFoundationTokens(Constants.DefaultThemeName))(v1))
        end

        return v2
    end,
    getFoundationTokensDefaultScale = function(a1) -- Line: 72; upvalues: GetFoundationTokens (val), Constants (val)
        return (GetFoundationTokens(a1) or GetFoundationTokens(Constants.DefaultThemeName))(1)
    end,
    Mappers = require(script.mappers),
}