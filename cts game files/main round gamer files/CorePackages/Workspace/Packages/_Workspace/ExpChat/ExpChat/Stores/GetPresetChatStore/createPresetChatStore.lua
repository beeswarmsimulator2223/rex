-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetPresetChatStore.createPresetChatStore
-- Decompile time: 3.26 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 75; upvalues: createSignal (val)
    local v1, v2 = createSignal(false)
    local v3, v4 = createSignal(true)
    local v5, v6 = createSignal(false)
    local v7, v8 = createSignal({})
    local v9, v10 = createSignal(1)
    local v11, v12 = createSignal("")
    local Disabled, Disabled_2 = createSignal("Disabled")
    local v13, v14 = createSignal(nil)
    local v15, v16 = createSignal(nil)
    local v17, v18 = createSignal(0)
    local u42, u43 = createSignal({})
    local u46, u47 = createSignal({})

    return {
        getIsEnabled = v1,
        getIsLoading = v3,
        getIsTrayOpen = v5,
        getCategoryGroups = v7,
        getSelectedGroupIndex = v9,
        getVersion = v11,
        getAccessLevel = Disabled,
        getLayoutModeOverride = v13,
        getPresetCooldownEndsAt = v15,
        getChatWindowBottomY = v17,
        getPresetClickCounts = u42,
        getViewedGroupIds = u46,
        setIsEnabled = v2,
        setIsLoading = v4,
        setIsTrayOpen = v6,
        setCategoryGroups = v8,
        setSelectedGroupIndex = v10,
        setVersion = v12,
        setAccessLevel = Disabled_2,
        setLayoutModeOverride = v14,
        setPresetCooldownEndsAt = v16,
        setChatWindowBottomY = v18,
        setPresetClickCounts = u43,
        incrementPresetClickCount = function(a1) -- Line: 89; upvalues: u42 (val), u43 (val); types: a1: string
            local v1 = table.clone(u42(false))
            v1[a1] = if not v1[a1] then 1 else v1[a1] + 1

            u43(v1)
        end,
        setViewedGroupIds = u47,
        markGroupViewed = function(a1) -- Line: 95; upvalues: u46 (val), u47 (val); types: a1: string
            if u46(false)[a1] then
                return
            end

            local v1 = table.clone(u46(false))
            v1[a1] = true

            u47(v1)
        end,
    }
end