-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.Hooks.useMeProfileEntryTooltip
-- Decompile time: 1.49 ms

local AppStorageService = game:GetService("AppStorageService")
local Parent = (script:FindFirstAncestor("AvatarExperienceControlBar")).Parent
local React = require(Parent.React)
local u14 = false

return function(a1, a2)
    -- Line: 10
    -- upvalues: React (val), u14 (ref), AppStorageService (val)
    -- types: a1: boolean, a2: string?
    local v1, u6 = React.useState(nil)
    local v2 = {a1, a2}

    React.useEffect(
        function() -- Line: 13; upvalues: a1 (val), u6 (val), u14 (upval), AppStorageService (upval), a2 (val)
            if not a1 or u14 then
                u6(nil)
                return
            end

            local success, err = pcall(function() -- Line: 22; upvalues: AppStorageService (upval)
                return AppStorageService:GetItem("MeProfileEntryTooltipShown")
            end)
            u6(if not success then a2 else if err == "1" then nil else a2)
        end,
        v2
    )

    local u18 = React.useCallback(
        function() -- Line: 28; upvalues: u14 (upval), AppStorageService (upval)
            if u14 then
                return
            end

            u14 = true
            pcall(function() -- Line: 34; upvalues: AppStorageService (upval)
                AppStorageService:SetItem("MeProfileEntryTooltipShown", "1")
                AppStorageService:Flush()
            end)
        end,
        {}
    )
    local u22 = a1

    if u22 then
        u22 = false

        if a2 ~= nil then
            u22 = v1 == a2
        end
    end

    local v3 = {u22, u18}

    return {
        showTooltip = u22,
        onShown = u18,
        dismiss = React.useCallback(
            function() -- Line: 41; upvalues: u22 (val), u18 (val), u6 (val)
                if u22 then
                    u18()
                end

                u6(nil)
            end,
            v3
        ),
    }
end