-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.TestUtils.createMockAvatarSwitcherStore
-- Decompile time: 2.40 ms

local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local Parent = AvatarSwitcher.Parent
local jest = (require(Parent.Dev.JestGlobals)).jest
local Signals = require(Parent.Signals)

require(AvatarSwitcher.Enums.ExperienceAvatarSupportType)
require(AvatarSwitcher.types)

return function() -- Line: 54; upvalues: Signals (val), jest (val)
    local v1, v2 = Signals.createSignal({})
    local v3, v4 = Signals.createSignal(false)
    local v5, v6 = Signals.createSignal(nil)
    local v7, v8 = Signals.createSignal(nil)
    local v9, v10 = Signals.createSignal(false)
    local v11, v12 = Signals.createSignal(false)
    local v13, v14 = Signals.createSignal(false)
    local v15, v16 = Signals.createSignal(nil)
    local v17, v18 = Signals.createSignal(nil)
    local v19, v20 = Signals.createSignal(nil)

    return {
        store = {
            getOutfits = v1,
            getLastPageReached = v3,
            getSelectedOutfitId = v5,
            getSelectedOutfitDetails = v7,
            getRespawnPromptShown = v9,
            getIsSwitching = v11,
            getIsEmpty = v13,
            getExperienceAvatarSupportType = v15,
            getExperienceAvatarType = v17,
            getPendingAvatarName = v19,
            toggleRespawnPrompt = jest.fn(),
            selectOutfit = jest.fn(),
            fetchNextOutfitsPage = jest.fn(),
            switchAvatar = jest.fn(),
            fetchExperienceAvatarSupportType = jest.fn(),
            clearPendingAvatarName = jest.fn(),
        },
        setOutfits = v2,
        setLastPageReached = v4,
        setSelectedOutfitId = v6,
        setSelectedOutfitDetails = v8,
        setRespawnPromptShown = v10,
        setIsSwitching = v12,
        setIsEmpty = v14,
        setExperienceAvatarSupportType = v16,
        setExperienceAvatarType = v18,
        setPendingAvatarName = v20,
    }
end