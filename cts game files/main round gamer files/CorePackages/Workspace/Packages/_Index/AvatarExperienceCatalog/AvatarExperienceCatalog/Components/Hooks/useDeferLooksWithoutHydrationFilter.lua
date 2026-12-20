-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Hooks.useDeferLooksWithoutHydrationFilter
-- Decompile time: 2.95 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local ItemTypeEnum = require(Parent.AvatarExperienceModel).Enums.ItemTypeEnum
local FIntAXLookImpressionDeferTimeoutMs = (require(Parent.AvatarExperienceFlags)).FIntAXLookImpressionDeferTimeoutMs
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore

require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)

local selectHydratedLookType = require(AvatarExperienceCatalog.State.Selectors.selectHydratedLookType)

return function(a1)
    -- Line: 48
    -- upvalues: useStore (val), React (val), FIntAXLookImpressionDeferTimeoutMs (val), ItemTypeEnum (val)
    -- upvalues: selectHydratedLookType (val)
    local u2 = useStore()
    local content = if not a1 then nil else a1.content
    local u8 = React.useRef(false)

    React.useEffect(
        function() -- Line: 54; upvalues: u8 (val), FIntAXLookImpressionDeferTimeoutMs (upval)
            u8.current = false
            local u10 = task.delay(
                math.max(0, FIntAXLookImpressionDeferTimeoutMs) / 1000,
                function() -- Line: 58; upvalues: u8 (upval)
                    u8.current = true
                end
            )

            return function() -- Line: 62; upvalues: u10 (val)
                task.cancel(u10)
            end
        end,
        {}
    )

    return React.useCallback(
        function(a1)
            -- Line: 67
            -- upvalues: u8 (val), content (val), ItemTypeEnum (upval), selectHydratedLookType (upval), u2 (val)
            -- types: a1: number
            if u8.current then
                return true
            end

            local v1 = content and content[a1] or nil

            if v1 == nil or v1.type ~= ItemTypeEnum.Look then
                return true
            end

            local id = v1.id

            if id == nil then
                return true
            end

            return selectHydratedLookType(u2:getState(), (tostring(id))) ~= nil
        end,
        {content, u2}
    )
end