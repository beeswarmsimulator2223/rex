-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.createExpressionCatalogStore
-- Decompile time: 5.56 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local Signals = require(Parent.Signals)
local FFlagExpChatUseExpressionCatalogNormalizer = require(ChatUIPrimitives.Flags.FFlagExpChatUseExpressionCatalogNormalizer)
local normalizeExpressionCatalog = require(ChatUIPrimitives.PresetChat.normalizeExpressionCatalog)
local normalizePresetCatalog = require(ChatUIPrimitives.PresetChat.normalizePresetCatalog)
local presetCatalogToExpressionCatalog = require(ChatUIPrimitives.PresetChat.presetCatalogToExpressionCatalog)

require(ChatUIPrimitives.UniversalMessage.Types)

local createSignal = Signals.createSignal

return function(a1)
    -- Line: 41
    -- upvalues: createSignal (val), FFlagExpChatUseExpressionCatalogNormalizer (val), normalizeExpressionCatalog (val)
    -- upvalues: normalizePresetCatalog (val), presetCatalogToExpressionCatalog (val)
    -- types: a1: function
    local GameSettings = UserSettings().GameSettings
    local disabled_2, disabled = createSignal("disabled")
    local v1, u11 = createSignal({})
    local v2, u15 = createSignal(false)
    local u16 = 0
    local u17 = {}
    local u18 = 0

    local function refresh()
        -- Line: 56
        -- upvalues: u18 (ref), u15 (val), a1 (val), FFlagExpChatUseExpressionCatalogNormalizer (upval)
        -- upvalues: normalizeExpressionCatalog (upval), disabled (val), u11 (val), normalizePresetCatalog (upval)
        -- upvalues: presetCatalogToExpressionCatalog (upval)
        u18 = u18 + 1
        local u2 = u18

        u15(true)

        task.spawn(function()
            -- Line: 60
            -- upvalues: a1 (upval), u2 (val), u18 (upval), u15 (upval)
            -- upvalues: FFlagExpChatUseExpressionCatalogNormalizer (upval), normalizeExpressionCatalog (upval)
            -- upvalues: disabled (upval), u11 (upval), normalizePresetCatalog (upval)
            -- upvalues: presetCatalogToExpressionCatalog (upval)
            local v1
            local v2 = a1()

            if u2 ~= u18 then
                return
            end

            u15(false)

            if FFlagExpChatUseExpressionCatalogNormalizer then
                if (if v2 == nil then nil else normalizeExpressionCatalog(v2)) == nil then
                    return
                end

                disabled(v1.status)
                u11(v1.categoryGroups)

                return
            end

            if (if v2 == nil then nil else normalizePresetCatalog(v2)) == nil then
                return
            end

            local v3 = presetCatalogToExpressionCatalog(v1)
            disabled(v3.status)
            u11(v3.categoryGroups)
        end)
    end

    return {
        getStatus = disabled_2,
        getCategoryGroups = v1,
        getIsLoading = v2,
        acquire = function()
            -- Line: 87
            -- upvalues: u16 (ref), u18 (ref), u15 (val), a1 (val), FFlagExpChatUseExpressionCatalogNormalizer (upval)
            -- upvalues: normalizeExpressionCatalog (upval), disabled (val), u11 (val), normalizePresetCatalog (upval)
            -- upvalues: presetCatalogToExpressionCatalog (upval), u17 (val), GameSettings (val), refresh (val)
            u16 = u16 + 1

            if u16 == 1 then
                u18 = u18 + 1
                local u5 = u18

                u15(true)

                task.spawn(function()
                    -- Line: 60
                    -- upvalues: a1 (upval), u5 (val), u18 (upval), u15 (upval)
                    -- upvalues: FFlagExpChatUseExpressionCatalogNormalizer (upval), normalizeExpressionCatalog (upval)
                    -- upvalues: disabled (upval), u11 (upval), normalizePresetCatalog (upval)
                    -- upvalues: presetCatalogToExpressionCatalog (upval)
                    local v1
                    local v2 = a1()

                    if u5 ~= u18 then
                        return
                    end

                    u15(false)

                    if FFlagExpChatUseExpressionCatalogNormalizer then
                        if (if v2 == nil then nil else normalizeExpressionCatalog(v2)) == nil then
                            return
                        end

                        disabled(v1.status)
                        u11(v1.categoryGroups)

                        return
                    end

                    if (if v2 == nil then nil else normalizePresetCatalog(v2)) == nil then
                        return
                    end

                    local v3 = presetCatalogToExpressionCatalog(v1)
                    disabled(v3.status)
                    u11(v3.categoryGroups)
                end)

                table.insert(u17, ((GameSettings:GetPropertyChangedSignal("ChatTranslationLocale")):Connect(refresh)))
                table.insert(u17, ((GameSettings:GetPropertyChangedSignal("ChatTranslationEnabled")):Connect(refresh)))
            end
        end,
        release = function() -- Line: 102; upvalues: u16 (ref), u17 (val), u18 (ref), u15 (val)
            u16 = u16 - 1

            if u16 <= 0 then
                u16 = 0

                for i, j in u17 do
                    j:Disconnect()
                end

                table.clear(u17)

                u18 = u18 + 1
                u15(false)
            end
        end,
        _resetForTesting = function() -- Line: 120; upvalues: u17 (val), u16 (ref), u18 (ref), disabled (val), u11 (val), u15 (val)
            for i, j in u17 do
                j:Disconnect()
            end

            table.clear(u17)

            u16 = 0
            u18 = u18 + 1

            disabled("disabled")
            u11({})
            u15(false)
        end,
    }
end