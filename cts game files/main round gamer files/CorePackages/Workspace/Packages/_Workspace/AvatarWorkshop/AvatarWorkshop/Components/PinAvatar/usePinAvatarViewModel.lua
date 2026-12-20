-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.PinAvatar.usePinAvatarViewModel
-- Decompile time: 17.71 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Localization = require(Parent.Localization)
local DataHydration = require(Parent.DataHydration)
local GameGetGameInfoStore = require(Parent.DataHydration.GameGetGameInfoStore)
local FFlagAXAvatarWorkshopDecodeStringOutfitId = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopDecodeStringOutfitId)
local FFlagAXAvatarWorkshopPinning = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local usePinnedOutfitId = require(AvatarWorkshop.Hooks.usePinnedOutfitId)
local useCanUseCustomOutfitNames = require(AvatarWorkshop.Hooks.useCanUseCustomOutfitNames)
local useShowToast = require(AvatarWorkshop.Hooks.useShowToast)
local useStartSaveAvatarFlow = require(AvatarWorkshop.Hooks.useStartSaveAvatarFlow)
local useWornOutfit = require(AvatarWorkshop.Hooks.useWornOutfit)
local PinnedOutfitGetPinnedOutfitStore = require(Parent.DataHydration.PinnedOutfitGetPinnedOutfitStore)
local getWornOutfitStore = require(AvatarWorkshop.Stores.Getters.getWornOutfitStore)
local escapeRichText = require(AvatarWorkshop.Utils.escapeRichText)
local getUniverseId = require(AvatarWorkshop.Utils.getUniverseId)

require(script.Parent.PinAvatarView)

local useLocalization = Localization.Hooks.useLocalization
local useSignalState = SignalsReact.useSignalState
local DataStatus = DataHydration.DataStatus
local u81, u82 = Signals.createSignal(0)
local u83 = 0
local u86 = Signals.createComputed(function() -- Line: 47
    return nil
end)

local function outfitIdToString(a1) -- Line: 54; types: a1: number
    return string.format("%.0f", a1)
end

local function useGameName(a1)
    -- Line: 58
    -- upvalues: GameGetGameInfoStore (val), useSignalState (val), u86 (val), DataStatus (val)
    -- types: a1: string?
    local v1 = if not a1 then nil else GameGetGameInfoStore(false).getAndFetchGameInfo(a1)
    local v2 = useSignalState(if not v1 then u86 else v1.data)
    local v3 = useSignalState(if not v1 then u86 else v1.status)

    return if not v2 then nil else v2.name, v3 == DataStatus.NotReady
end

return function()
    -- Line: 65
    -- upvalues: getUniverseId (val), useSignalState (val), PinnedOutfitGetPinnedOutfitStore (val)
    -- upvalues: usePinnedOutfitId (val), useWornOutfit (val), FFlagAXAvatarWorkshopPinning (val)
    -- upvalues: getWornOutfitStore (val), useStartSaveAvatarFlow (val), useGameName (val)
    -- upvalues: useCanUseCustomOutfitNames (val), useLocalization (val), DataStatus (val), escapeRichText (val)
    -- upvalues: React (val), u81 (val), useShowToast (val), u82 (val), u83 (ref)
    -- upvalues: FFlagAXAvatarWorkshopDecodeStringOutfitId (val)
    local u1 = getUniverseId()
    local u4 = useSignalState(PinnedOutfitGetPinnedOutfitStore)
    local v1, v2 = usePinnedOutfitId(u1)
    local v3 = useWornOutfit(if not FFlagAXAvatarWorkshopPinning then nil else v1)
    local u19 = if not v3 then nil else tostring(v3.itemId)
    local u22 = useSignalState(getWornOutfitStore)
    local v4 = useSignalState(u22.getIsSearchComplete)
    local u27 = useStartSaveAvatarFlow()
    local u32, v5 = useGameName(u1)
    local v6 = useCanUseCustomOutfitNames()
    local avatar = useLocalization({avatar = "CommonUI.Features.Label.Avatar"}).avatar
    local itemName = if not v3 then avatar else if not v6 then avatar else v3.itemName
    local v7 = v2 == DataStatus.NotReady
    local v8 = u32 or ""
    local u71 = useLocalization({
        confirmText = "CommonUI.Controls.Action.OK",
        cancelText = "CommonUI.Controls.Action.Cancel",
        pinErrorText = "Feature.AvatarWorkshop.Message.PinAvatarError",
        unpinErrorText = "Feature.AvatarWorkshop.Message.UnpinAvatarError",
        confirmTitle = {"Feature.AvatarWorkshop.Heading.PinAvatarToGame", gameName = v8},
        confirmBody = {"Feature.AvatarWorkshop.Description.PinAvatarToGame", gameName = escapeRichText(v8)},
        pinnedText = {"Feature.AvatarWorkshop.Message.AvatarPinned", avatarName = itemName, gameName = v8},
        unpinnedText = {"Feature.AvatarWorkshop.Message.AvatarUnpinned", avatarName = itemName, gameName = v8},
    })
    local v9, u76 = React.useState(false)
    local v10, u81_2 = React.useState(false)
    local v11 = 0 < (useSignalState(u81))
    local u89 = useShowToast()
    local u93 = React.useRef(true)

    React.useEffect(
        function() -- Line: 121; upvalues: u93 (val)
            u93.current = true
            return function() -- Line: 123; upvalues: u93 (upval)
                u93.current = false
            end
        end,
        {}
    )

    local useEffect_2 = React.useEffect
    local v12 = {}
    local v13 = u19 == nil
    v12[1] = u1
    v12[2] = u22
    v12[3] = v13
    v12[4] = v4

    useEffect_2(
        function() -- Line: 130; upvalues: u1 (val), u19 (val), u22 (val)
            if u1 ~= nil and u19 == nil then
                return u22.fetchRemainingPages()
            end

            return function() -- Line: 132
            end
        end,
        v12
    )

    v12 = {u89}
    local u139 = React.useCallback(
        function(a1) -- Line: 137; upvalues: u89 (val); types: a1: string
            if a1 == "" then
                return
            end

            u89({testId = "avatar-workshop-pin-avatar-toast", title = a1})
        end,
        v12
    )
    local v14 = {u139}
    local u146 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 145
            -- upvalues: u82 (upval), u81 (upval), FFlagAXAvatarWorkshopPinning (upval), u83 (upval), u93 (val)
            -- upvalues: u139 (val)
            -- types: a1: function, a2: string, a3: string
            u82(u81() + 1)

            if FFlagAXAvatarWorkshopPinning then
                u83 = u83 + 1
            end

            ;((a1()):andThen(
                function() -- Line: 151; upvalues: u93 (upval), u139 (upval), a2 (val)
                    if u93.current then
                        u139(a2)
                    end
                end,
                function() -- Line: 155; upvalues: u93 (upval), u139 (upval), a3 (val)
                    if u93.current then
                        u139(a3)
                    end
                end
            )):finally(function() -- Line: 160; upvalues: u82 (upval), u81 (upval)
                u82(u81() - 1)
            end)
        end,
        v14
    )
    local u157 = false

    if u19 ~= nil then
        u157 = u19 == v1
    end

    local useCallback_3 = React.useCallback
    v13 = {
        u1,
        u19,
        u157,
        u32,
        u4,
        u146,
        u139,
        u71.unpinnedText,
        u71.pinErrorText,
        u71.unpinErrorText,
    }
    v14 = useCallback_3(
        function()
            -- Line: 168
            -- upvalues: u1 (val), u19 (val), u32 (val), u139 (val), u71 (val), u81_2 (val), u157 (val), u146 (val)
            -- upvalues: u4 (val), u76 (val)
            if not u1 then
                return
            end

            if not u19 then
                if u32 == nil then
                    u139(u71.pinErrorText)
                    return
                end

                u81_2(true)

                return
            end

            if u157 then
                local unpinnedText = if u32 == nil then "" else u71.unpinnedText
                u146(
                    function() -- Line: 185; upvalues: u4 (upval), u1 (upval), u19 (upval)
                        return u4.unpinOutfit(u1, u19)
                    end,
                    unpinnedText,
                    u71.unpinErrorText
                )

                return
            end

            if u32 == nil then
                u139(u71.pinErrorText)
                return
            end

            u76(true)
        end,
        v13
    )
    local useCallback_4 = React.useCallback
    local v15 = {u1, u19, u4, u146, u71.pinnedText, u71.pinErrorText}
    local v16 = useCallback_4(
        function() -- Line: 210; upvalues: u76 (val), u1 (val), u19 (val), u146 (val), u4 (val), u71 (val)
            u76(false)

            if u1 and u19 then
                u146(
                    function() -- Line: 216; upvalues: u4 (upval), u1 (upval), u19 (upval)
                        return u4.pinOutfit(u1, u19)
                    end,
                    u71.pinnedText,
                    u71.pinErrorText
                )
            end
        end,
        v15
    )
    v13 = React.useCallback(
        function() -- Line: 230; upvalues: u76 (val)
            u76(false)
        end,
        {}
    )
    local useCallback_6 = React.useCallback
    local v17 = {u1, u27, u4, u146, u139, u71.pinnedText, u71.pinErrorText}
    v15 = useCallback_6(
        function()
            -- Line: 237
            -- upvalues: u81_2 (val), u83 (upval), u27 (val), FFlagAXAvatarWorkshopPinning (upval), u1 (val), u93 (val)
            -- upvalues: u139 (val), u71 (val), u146 (val), u4 (val), FFlagAXAvatarWorkshopDecodeStringOutfitId (upval)
            u81_2(false)

            local u3 = u83
            u27({
                onSaved = function(a1)
                    -- Line: 241
                    -- upvalues: FFlagAXAvatarWorkshopPinning (upval), u83 (upval), u3 (val), u1 (upval), u93 (upval)
                    -- upvalues: u139 (upval), u71 (upval), u146 (upval), u4 (upval)
                    -- upvalues: FFlagAXAvatarWorkshopDecodeStringOutfitId (upval)
                    -- types: a1: number?
                    if FFlagAXAvatarWorkshopPinning and u83 ~= u3 then
                        return
                    end

                    if a1 ~= nil and u1 ~= nil then
                        u146(
                            function()
                                -- Line: 252
                                -- upvalues: u4 (upval), u1 (upval), FFlagAXAvatarWorkshopDecodeStringOutfitId (upval)
                                -- upvalues: a1 (val)
                                return u4.pinOutfit(u1, if not FFlagAXAvatarWorkshopDecodeStringOutfitId then tostring(a1) else string.format("%.0f", a1))
                            end,
                            u71.pinnedText,
                            u71.pinErrorText
                        )
                        return
                    end

                    if u93.current then
                        u139(u71.pinErrorText)
                    end
                end,
            })
        end,
        v17
    )
    local v18 = React.useCallback(
        function() -- Line: 274; upvalues: u81_2 (val)
            u81_2(false)
        end,
        {}
    )
    v17 = {isPinVisible = u1 ~= nil, isPinned = u157}
    local v19 = v11

    if not v19 then
        if u19 ~= nil then
            v19 = v7

            if not v19 then
                if u19 ~= nil then
                    v19 = false

                    if u32 == nil then
                        v19 = v5
                    end
                else
                    v19 = not v4

                    if not v19 then
                        v19 = false

                        if u32 == nil then
                            v19 = v5
                        end
                    end
                end
            end
        elseif u19 ~= nil then
            v19 = false

            if u32 == nil then
                v19 = v5
            end
        else
            v19 = not v4

            if not v19 then
                v19 = false

                if u32 == nil then
                    v19 = v5
                end
            end
        end
    end

    v17.isPinDisabled = v19
    v17.onPinActivated = v14
    v17.isConfirmOpen = v9
    v17.confirmTitle = u71.confirmTitle
    v17.confirmBody = u71.confirmBody
    v17.confirmText = u71.confirmText
    v17.cancelText = u71.cancelText
    v17.onConfirm = v16
    v17.onCancel = v13
    v17.isAddFirstOpen = v10
    v17.addFirstGameName = v8
    v17.onAddFirstConfirm = v15
    v17.onAddFirstCancel = v18

    return v17
end