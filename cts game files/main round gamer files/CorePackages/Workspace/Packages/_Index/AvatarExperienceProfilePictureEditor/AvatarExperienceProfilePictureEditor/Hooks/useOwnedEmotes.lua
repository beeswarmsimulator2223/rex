-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Hooks.useOwnedEmotes
-- Decompile time: 5.12 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local EditProfileImageAnalytics = require(AvatarExperienceProfilePictureEditor.Analytics.EditProfileImageAnalytics)
local AvatarEditorService = game:GetService("AvatarEditorService")

local function getEmoteLabel(a1) -- Line: 42; types: a1: table
    local Name = a1.Name or a1.name

    if typeof(Name) == "string" and Name ~= "" then
        return Name
    end

    return ""
end

local function getCurrentPageItems(a1) -- Line: 51; types: a1: table
    local Name, v1
    local v2 = {}

    for i, j in a1:GetCurrentPage() do
        v1 = {id = tostring(j.AssetId)}
        Name = j.Name or j.name
        v1.label = if typeof(Name) ~= "string" then "" else if Name == "" then "" else Name

        table.insert(v2, v1)
    end

    return v2
end

return function()
    -- Line: 62
    -- upvalues: React (val), Cryo (val), getCurrentPageItems (val), AvatarEditorService (val)
    -- upvalues: EditProfileImageAnalytics (val)
    local v1, u4 = React.useState({})
    local v2, u9 = React.useState(true)
    local v3, u14 = React.useState(false)
    local v4, u19 = React.useState(false)
    local v5, u24 = React.useState(false)
    local v6, u29 = React.useState(false)
    local v7, u34 = React.useState(0)
    local u38 = React.useRef(nil)
    local u42 = React.useRef(false)
    local v8 = React.useCallback(
        function(a1, a2) -- Line: 73; upvalues: u4 (val), Cryo (upval); types: a1: string, a2: string?
            u4(function(a1_2) -- Line: 74; upvalues: a1 (val), Cryo (upval), a2 (val)
                for i, j in a1_2 do
                    if j.id == a1 then
                        return a1_2
                    end
                end

                return Cryo.List.join(
                    {{id = a1, label = a2 or ""}},
                    a1_2
                )
            end)
        end,
        {}
    )
    local v9 = React.useCallback(
        function()
            -- Line: 88
            -- upvalues: u38 (val), u42 (val), u9 (val), u14 (val), u19 (val), u24 (val), u29 (val), u34 (val)
            u38.current = nil
            u42.current = false

            u9(true)
            u14(false)
            u19(false)
            u24(false)
            u29(false)

            u34(function(a1) -- Line: 96
                return a1 + 1
            end)
        end,
        {}
    )
    local v10 = React.useCallback(
        function()
            -- Line: 101
            -- upvalues: u38 (val), u42 (val), u24 (val), u29 (val), getCurrentPageItems (upval), u4 (val), Cryo (upval)
            -- upvalues: u19 (val)
            local current = u38.current

            if current ~= nil and not current.IsFinished and not u42.current then
                u42.current = true
                u24(true)
                u29(false)

                task.spawn(function()
                    -- Line: 110
                    -- upvalues: current (val), getCurrentPageItems (upval), u42 (upval), u24 (upval), u4 (upval)
                    -- upvalues: Cryo (upval), u19 (upval), u29 (upval)
                    local success, err = pcall(function()
                        -- Line: 111
                        -- upvalues: current (upval), getCurrentPageItems (upval)
                        current:AdvanceToNextPageAsync()
                        return (getCurrentPageItems(current))
                    end)
                    u42.current = false

                    u24(false)

                    if not success then
                        u29(true)
                        return
                    end

                    u4(function(a1) -- Line: 119; upvalues: Cryo (upval), err (val)
                        return Cryo.List.join(a1, err)
                    end)

                    u19(not current.IsFinished)
                end)
            end
        end,
        {}
    )
    local v11 = {v7}

    React.useEffect(
        function()
            -- Line: 129
            -- upvalues: u38 (val), u42 (val), u24 (val), u29 (val), AvatarEditorService (upval)
            -- upvalues: getCurrentPageItems (upval), u4 (val), u19 (val), EditProfileImageAnalytics (upval), u14 (val)
            -- upvalues: u9 (val)
            local u0 = false
            u38.current = nil
            u42.current = false

            u24(false)
            u29(false)

            task.spawn(function()
                -- Line: 136
                -- upvalues: AvatarEditorService (upval), getCurrentPageItems (upval), u0 (ref), u38 (upval), u4 (upval)
                -- upvalues: u19 (upval), EditProfileImageAnalytics (upval), u14 (upval), u9 (upval)
                local success, err = pcall(function()
                    -- Line: 137
                    -- upvalues: AvatarEditorService (upval), getCurrentPageItems (upval)
                    local InventoryAsync = AvatarEditorService:GetInventoryAsync({Enum.AvatarAssetType.EmoteAnimation})
                    return {items = getCurrentPageItems(InventoryAsync), pageObject = InventoryAsync}
                end)

                if u0 then
                    return
                end

                if not success then
                    EditProfileImageAnalytics.logFetchFailure({assetType = "emotes"})
                    u14(true)
                    u19(false)
                else
                    u38.current = err.pageObject
                    u4(err.items)
                    u19(not err.pageObject.IsFinished)
                end

                u9(false)
            end)

            return function() -- Line: 163; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v11
    )

    return {
        emoteItems = v1,
        isLoading = v2,
        hasError = v3,
        refetch = v9,
        onMoreEmotes = v10,
        hasMoreEmotes = v4,
        isLoadingMoreEmotes = v5,
        hasLoadMoreError = v6,
        markEmoteOwned = v8,
    }
end