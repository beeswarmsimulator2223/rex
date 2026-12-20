-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.initializePresetChat
-- Decompile time: 9.07 ms

local TextChatService = game:GetService("TextChatService")
local GameSettings = UserSettings().GameSettings
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint = require(Parent.SharedFlags).EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint

require(ExpChat.Stores.GetPresetChatStore.createPresetChatStore)

local u30 = ExpChatShared.Logger:new("ExpChat/PresetChat/initializePresetChat")

local function getPresetsFromEngine() -- Line: 18; upvalues: TextChatService (val)
    return TextChatService:GetPresetsAsync()
end

local function fetchPresets(a1, a2, a3)
    -- Line: 22
    -- upvalues: u30 (val), EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (val)
    -- types: a2: boolean?, a3: function
    task.spawn(function()
        -- Line: 23
        -- upvalues: a3 (val), a2 (val), u30 (upval), a1 (val)
        -- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (upval)
        local success, err = pcall(a3)

        if a2 then
            if not success then
                u30:warning("GetPresetsAsync failed: {}", (tostring(err)))
            end

            return
        end

        if not success then
            u30:warning("GetPresetsAsync failed: {}", (tostring(err)))
            a1.setIsLoading(false)

            return
        end

        if not err then
            a1.setIsLoading(false)
            return
        end

        local status = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
            err.accessLevel
        else
            err.status
        local v1 = status or "Disabled"

        a1.setAccessLevel(v1)

        if v1 ~= "Disabled" then
            local categoryGroups
            local version = err.version

            if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
                if version and version ~= "" then
                    categoryGroups = err.categoryGroups

                    if categoryGroups and #categoryGroups > 0 then
                        a1.setCategoryGroups(categoryGroups)
                        a1.setVersion(version or "")
                        a1.setIsEnabled(true)
                    end

                    a1.setIsLoading(false)

                    return
                end

                u30:warning("Missing version in GetPresetsAsync response, treating as disabled")
                a1.setAccessLevel("Disabled")
                a1.setIsLoading(false)

                return
            end

            categoryGroups = err.categoryGroups

            if categoryGroups and #categoryGroups > 0 then
                a1.setCategoryGroups(categoryGroups)
                a1.setVersion(version or "")
                a1.setIsEnabled(true)
            end
        end

        a1.setIsLoading(false)
    end)
end

return function(a1, a2, a3)
    -- Line: 71
    -- upvalues: getPresetsFromEngine (val), u30 (val), EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (val)
    -- upvalues: GameSettings (val)
    -- types: a2: boolean?, a3: function?
    local u4 = a3

    if not u4 then
        u4 = getPresetsFromEngine
    end

    task.spawn(function()
        -- Line: 23
        -- upvalues: u4 (val), a2 (val), u30 (upval), a1 (val)
        -- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (upval)
        local success, err = pcall(u4)

        if a2 then
            if not success then
                u30:warning("GetPresetsAsync failed: {}", (tostring(err)))
            end

            return
        end

        if not success then
            u30:warning("GetPresetsAsync failed: {}", (tostring(err)))
            a1.setIsLoading(false)

            return
        end

        if not err then
            a1.setIsLoading(false)
            return
        end

        local status = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
            err.accessLevel
        else
            err.status
        local v1 = status or "Disabled"

        a1.setAccessLevel(v1)

        if v1 ~= "Disabled" then
            local categoryGroups
            local version = err.version

            if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
                if version and version ~= "" then
                    categoryGroups = err.categoryGroups

                    if categoryGroups and #categoryGroups > 0 then
                        a1.setCategoryGroups(categoryGroups)
                        a1.setVersion(version or "")
                        a1.setIsEnabled(true)
                    end

                    a1.setIsLoading(false)

                    return
                end

                u30:warning("Missing version in GetPresetsAsync response, treating as disabled")
                a1.setAccessLevel("Disabled")
                a1.setIsLoading(false)

                return
            end

            categoryGroups = err.categoryGroups

            if categoryGroups and #categoryGroups > 0 then
                a1.setCategoryGroups(categoryGroups)
                a1.setVersion(version or "")
                a1.setIsEnabled(true)
            end
        end

        a1.setIsLoading(false)
    end)

    ;(GameSettings:GetPropertyChangedSignal("ChatTranslationLocale")):Connect(function()
        -- Line: 75
        -- upvalues: a2 (val), a1 (val), u4 (val), u30 (upval)
        -- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (upval)
        if not a2 then
            a1.setIsLoading(true)
        end

        local u5 = a1
        local u6 = a2
        local u7 = u4

        task.spawn(function()
            -- Line: 23
            -- upvalues: u7 (val), u6 (val), u30 (upval), u5 (val)
            -- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (upval)
            local success, err = pcall(u7)

            if u6 then
                if not success then
                    u30:warning("GetPresetsAsync failed: {}", (tostring(err)))
                end

                return
            end

            if not success then
                u30:warning("GetPresetsAsync failed: {}", (tostring(err)))
                u5.setIsLoading(false)

                return
            end

            if not err then
                u5.setIsLoading(false)
                return
            end

            local status = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
                err.accessLevel
            else
                err.status
            local v1 = status or "Disabled"

            u5.setAccessLevel(v1)

            if v1 ~= "Disabled" then
                local categoryGroups
                local version = err.version

                if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
                    if version and version ~= "" then
                        categoryGroups = err.categoryGroups

                        if categoryGroups and #categoryGroups > 0 then
                            u5.setCategoryGroups(categoryGroups)
                            u5.setVersion(version or "")
                            u5.setIsEnabled(true)
                        end

                        u5.setIsLoading(false)

                        return
                    end

                    u30:warning("Missing version in GetPresetsAsync response, treating as disabled")
                    u5.setAccessLevel("Disabled")
                    u5.setIsLoading(false)

                    return
                end

                categoryGroups = err.categoryGroups

                if categoryGroups and #categoryGroups > 0 then
                    u5.setCategoryGroups(categoryGroups)
                    u5.setVersion(version or "")
                    u5.setIsEnabled(true)
                end
            end

            u5.setIsLoading(false)
        end)
    end)

    ;(GameSettings:GetPropertyChangedSignal("ChatTranslationEnabled")):Connect(function()
        -- Line: 82
        -- upvalues: a2 (val), a1 (val), u4 (val), u30 (upval)
        -- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (upval)
        if not a2 then
            a1.setIsLoading(true)
        end

        local u5 = a1
        local u6 = a2
        local u7 = u4

        task.spawn(function()
            -- Line: 23
            -- upvalues: u7 (val), u6 (val), u30 (upval), u5 (val)
            -- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (upval)
            local success, err = pcall(u7)

            if u6 then
                if not success then
                    u30:warning("GetPresetsAsync failed: {}", (tostring(err)))
                end

                return
            end

            if not success then
                u30:warning("GetPresetsAsync failed: {}", (tostring(err)))
                u5.setIsLoading(false)

                return
            end

            if not err then
                u5.setIsLoading(false)
                return
            end

            local status = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
                err.accessLevel
            else
                err.status
            local v1 = status or "Disabled"

            u5.setAccessLevel(v1)

            if v1 ~= "Disabled" then
                local categoryGroups
                local version = err.version

                if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
                    if version and version ~= "" then
                        categoryGroups = err.categoryGroups

                        if categoryGroups and #categoryGroups > 0 then
                            u5.setCategoryGroups(categoryGroups)
                            u5.setVersion(version or "")
                            u5.setIsEnabled(true)
                        end

                        u5.setIsLoading(false)

                        return
                    end

                    u30:warning("Missing version in GetPresetsAsync response, treating as disabled")
                    u5.setAccessLevel("Disabled")
                    u5.setIsLoading(false)

                    return
                end

                categoryGroups = err.categoryGroups

                if categoryGroups and #categoryGroups > 0 then
                    u5.setCategoryGroups(categoryGroups)
                    u5.setVersion(version or "")
                    u5.setIsEnabled(true)
                end
            end

            u5.setIsLoading(false)
        end)
    end)
end