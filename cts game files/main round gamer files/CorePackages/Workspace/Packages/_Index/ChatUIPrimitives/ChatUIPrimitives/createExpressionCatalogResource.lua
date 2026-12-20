-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.createExpressionCatalogResource
-- Decompile time: 2.27 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local Signals = require(Parent.Signals)

require(ChatUIPrimitives.UniversalMessage.Types)

local createSignal = Signals.createSignal
local u14 = {}

local function createExpressionCatalogResource(a1)
    -- Line: 40
    -- upvalues: createSignal (val), u14 (val)
    -- types: a1: function
    local GameSettings = UserSettings().GameSettings
    local v1, u7 = createSignal(nil)
    local u8 = 0
    local u9 = {}
    local u10 = 0

    local function refresh() -- Line: 52; upvalues: u10 (ref), a1 (val), u7 (val)
        u10 = u10 + 1
        local u2 = u10

        task.spawn(function() -- Line: 55; upvalues: a1 (upval), u2 (val), u10 (upval), u7 (upval)
            local success, err = pcall(a1)

            if u2 == u10 and success then
                u7(err)
            end
        end)
    end

    return {
        getCatalog = v1,
        acquire = function()
            -- Line: 65
            -- upvalues: u8 (ref), u10 (ref), a1 (val), u7 (val), u14 (upval), refresh (val), u9 (val)
            -- upvalues: GameSettings (val)
            u8 = u8 + 1

            if u8 > 1 then
                return
            end

            u10 = u10 + 1
            local u6 = u10

            task.spawn(function() -- Line: 55; upvalues: a1 (upval), u6 (val), u10 (upval), u7 (upval)
                local success, err = pcall(a1)

                if u6 == u10 and success then
                    u7(err)
                end
            end)

            table.insert(u14, refresh)
            table.insert(u9, ((GameSettings:GetPropertyChangedSignal("ChatTranslationLocale")):Connect(refresh)))
            table.insert(u9, ((GameSettings:GetPropertyChangedSignal("ChatTranslationEnabled")):Connect(refresh)))
        end,
        release = function() -- Line: 76; upvalues: u8 (ref), u9 (val), u14 (upval), refresh (val), u10 (ref)
            if u8 == 0 then
                return
            end

            u8 = u8 - 1

            if u8 > 0 then
                return
            end

            for i, j in u9 do
                j:Disconnect()
            end

            table.clear(u9)

            local v1 = table.find(u14, refresh)

            if v1 ~= nil then
                table.remove(u14, v1)
            end

            u10 = u10 + 1
        end,
    }
end

return (setmetatable(
    {
        _notifySettingsChangedForTesting = function() -- Line: 33; upvalues: u14 (val)
            for i, j in (table.clone(u14)) do
                j()
            end
        end,
    },
    {
        __call = function(a1, a2) -- Line: 111; upvalues: createExpressionCatalogResource (val); types: a2: function
            return (createExpressionCatalogResource(a2))
        end,
    }
))