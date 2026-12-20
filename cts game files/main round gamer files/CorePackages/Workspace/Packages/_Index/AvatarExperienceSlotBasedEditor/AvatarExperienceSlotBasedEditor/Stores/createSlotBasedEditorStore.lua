-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Stores.createSlotBasedEditorStore
-- Decompile time: 1.47 ms

local AvatarExperienceSlotBasedEditor = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")
local Parent = AvatarExperienceSlotBasedEditor.Parent
local Signals = require(Parent.Signals)
local DeviceOrientationMode = require(Parent.RobloxAppEnums).DeviceOrientationMode
local Constants = require(AvatarExperienceSlotBasedEditor.Constants)
local Categories = require(AvatarExperienceSlotBasedEditor.Enums.Categories)
local createSelectorSignal = require(Parent.AXCommon).Utils.createSelectorSignal
local buildSlots = require(AvatarExperienceSlotBasedEditor.Utils.buildSlots)

require(AvatarExperienceSlotBasedEditor.Types)

local FFlagAXSlotsDesktopRedesign = (require(Parent.AvatarExperienceFlags)).FFlagAXSlotsDesktopRedesign

return function(a1)
    -- Line: 30
    -- upvalues: createSelectorSignal (val), DeviceOrientationMode (val), FFlagAXSlotsDesktopRedesign (val)
    -- upvalues: Categories (val), Signals (val), buildSlots (val), Constants (val)
    local v1 = createSelectorSignal(
        a1,
        function(a1) -- Line: 32; upvalues: DeviceOrientationMode (upval)
            return a1.DeviceOrientation == DeviceOrientationMode.Portrait
        end
    )
    local u24, v2 = Signals.createSignal(if not FFlagAXSlotsDesktopRedesign then if not v1(false) then Categories.Body else Categories.Avatars else if not v1(false) then Categories.All else Categories.Avatars)
    local v3, v4 = Signals.createSignal(1)
    local u35 = createSelectorSignal(
        a1,
        function(a1) -- Line: 45
            return a1.AvatarExperience.AvatarEditor.Character.EquippedAssets or {}
        end
    )

    return {
        getSlotCategory = u24,
        setSlotCategory = v2,
        getSlotIndex = v3,
        setSlotIndex = v4,
        getSlots = Signals.createComputed(function(a1)
            -- Line: 52
            -- upvalues: buildSlots (upval), Constants (upval), u24 (val), u35 (val)
            return buildSlots(Constants.SlotEditorCategories[u24(a1)].slots, u35(a1))
        end),
    }
end