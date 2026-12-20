-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Stores.GetIECPublishPromptStore.createIECPublishPromptStore
-- Decompile time: 6.44 ms

local CorePackages = game:GetService("CorePackages")
local Signals = require(CorePackages.Packages.Signals)
local SignalsExperimental = require(CorePackages.Packages.SignalsExperimental)
local Parent_3 = script.Parent.Parent.Parent
local PromptType = require(Parent_3.PromptType)

return function() -- Line: 27; upvalues: Signals (val), SignalsExperimental (val), PromptType (val)
    local u0 = {}
    local u4, u5 = Signals.createSignal(nil)
    local v1, u10 = Signals.createSignal(nil)
    local v2, u15 = Signals.createSignal(nil)
    local v3, u20 = Signals.createSignal(nil)
    local v4, u25 = Signals.createSignal(nil)
    local v5, u30 = Signals.createSignal(nil)
    local v6, u35 = Signals.createSignal(nil)
    local v7, u40 = Signals.createSignal(nil)
    local v8, u45 = Signals.createSignal(nil)
    local v9, u50 = Signals.createSignal(nil)
    local v10, u55 = Signals.createSignal(nil)
    local v11, u60 = Signals.createSignal(nil)
    local v12, u65 = Signals.createSignal(nil)

    local function setPromptInfo(a1)
        -- Line: 44
        -- upvalues: u5 (val), u10 (val), u15 (val), u20 (val), u25 (val), u30 (val), u35 (val), u40 (val), u45 (val)
        -- upvalues: u50 (val), u55 (val), u60 (val)
        -- types: a1: table
        u5(a1.promptType)
        u10(a1.guid)
        u15(a1.scopes)
        u20(a1.assetInstance)
        u25(a1.assetType)
        u30(a1.accessoryType)
        u35(a1.makeupEntries)
        u40(a1.humanoidModel)
        u45(a1.accessoryInstance)
        u50(a1.priceInRobux)
        u55(a1.errorMessage)
        u60(a1.promptVisible)
    end

    local function openPrompt(a1)
        -- Line: 59
        -- upvalues: u4 (val), u0 (val), SignalsExperimental (upval), setPromptInfo (val)
        -- types: a1: table
        if u4(false) then
            table.insert(u0, a1)
            return
        end

        SignalsExperimental.batch(function() -- Line: 65; upvalues: setPromptInfo (upval), a1 (val)
            setPromptInfo(a1)
        end)
    end

    return {
        getPromptType = u4,
        getGuid = v1,
        getScopes = v2,
        getAssetInstance = v3,
        getAssetType = v4,
        getAccessoryType = v5,
        getMakeupEntries = v6,
        getHumanoidModel = v7,
        getAccessoryInstance = v8,
        getPriceInRobux = v9,
        getErrorMessage = v10,
        getPromptVisible = v11,
        getResultModalType = v12,
        openPublishAssetPrompt = function(a1, a2, a3, a4)
            -- Line: 71
            -- upvalues: PromptType (upval), u4 (val), u0 (val), SignalsExperimental (upval), setPromptInfo (val)
            -- types: a1: userdata, a3: string
            if a1:IsA("Accessory") then
                local Model = Instance.new("Model")
                Model.Parent = a1.Parent
                a1.Parent = Model
                local BasePart = a1:FindFirstChildWhichIsA("BasePart", true)

                if BasePart ~= nil then
                    Model.PrimaryPart = BasePart
                    a1 = Model
                else
                    print("Error: accessory to be published does not contain a BasePart")
                end
            end

            local u21 = {}
            u21.promptType = PromptType.PublishAssetSingleStep
            u21.assetInstance = a1
            u21.assetType = a2
            u21.guid = a3
            u21.scopes = a4

            if u4(false) then
                table.insert(u0, u21)
                return
            end

            SignalsExperimental.batch(function() -- Line: 65; upvalues: setPromptInfo (upval), u21 (val)
                setPromptInfo(u21)
            end)
        end,
        openPublishAvatarPrompt = function(a1, a2)
            -- Line: 94
            -- upvalues: PromptType (upval), u4 (val), u0 (val), SignalsExperimental (upval), setPromptInfo (val)
            -- types: a1: string
            local u2 = {}
            u2.promptType = PromptType.PublishAvatar
            u2.guid = a1
            u2.scopes = a2

            if u4(false) then
                table.insert(u0, u2)
                return
            end

            SignalsExperimental.batch(function() -- Line: 65; upvalues: setPromptInfo (upval), u2 (val)
                setPromptInfo(u2)
            end)
        end,
        openPublishAvatarAssetPrompt = function(a1, a2, a3)
            -- Line: 102
            -- upvalues: PromptType (upval), u4 (val), u0 (val), SignalsExperimental (upval), setPromptInfo (val)
            -- types: a2: string
            local u3 = {}
            u3.promptType = PromptType.PublishAvatarAsset
            u3.accessoryType = a1
            u3.guid = a2
            u3.scopes = a3

            if u4(false) then
                table.insert(u0, u3)
                return
            end

            SignalsExperimental.batch(function() -- Line: 65; upvalues: setPromptInfo (upval), u3 (val)
                setPromptInfo(u3)
            end)
        end,
        openPublishMakeupLookPrompt = function(a1, a2, a3)
            -- Line: 111
            -- upvalues: PromptType (upval), u4 (val), u0 (val), SignalsExperimental (upval), setPromptInfo (val)
            -- types: a1: string
            local u3 = {}
            u3.promptType = PromptType.PublishMakeupLook
            u3.guid = a1
            u3.scopes = a2
            u3.makeupEntries = a3

            if u4(false) then
                table.insert(u0, u3)
                return
            end

            SignalsExperimental.batch(function() -- Line: 65; upvalues: setPromptInfo (upval), u3 (val)
                setPromptInfo(u3)
            end)
        end,
        closeOpenPrompt = function() -- Line: 120; upvalues: SignalsExperimental (upval), u0 (val), setPromptInfo (val), u65 (val)
            SignalsExperimental.batch(function()
                -- Line: 121
                -- upvalues: u0 (upval), setPromptInfo (upval), u65 (upval)
                if #u0 ~= 0 then
                    setPromptInfo((table.remove(u0, 1)))
                    return
                end

                setPromptInfo({})
                u65(nil)
            end)
        end,
        reset = function() -- Line: 131; upvalues: SignalsExperimental (upval), u0 (val), setPromptInfo (val), u65 (val)
            SignalsExperimental.batch(function()
                -- Line: 132
                -- upvalues: u0 (upval), setPromptInfo (upval), u65 (upval)
                table.clear(u0)
                setPromptInfo({})
                u65(nil)
            end)
        end,
        openResultModal = function(a1) -- Line: 159; upvalues: u65 (val); types: a1: userdata?
            if a1 ~= nil then
                u65(a1)
            end
        end,
        closeResultModal = function() -- Line: 164; upvalues: u65 (val)
            u65(nil)
        end,
        setHumanoidModel = function(a1) -- Line: 167; upvalues: u40 (val); types: a1: userdata?
            if a1 ~= nil then
                u40(a1)
            end
        end,
        setAccessoryInstance = function(a1) -- Line: 172; upvalues: u45 (val); types: a1: userdata?
            if a1 ~= nil then
                u45(a1)
            end
        end,
        setPriceInRobux = function(a1) -- Line: 177; upvalues: u50 (val); types: a1: number?
            if a1 ~= nil then
                u50(a1)
            end
        end,
        setPromptVisibility = function(a1) -- Line: 182; upvalues: u60 (val); types: a1: boolean?
            if a1 ~= nil then
                u60(a1)
            end
        end,
        openValidationErrorModal = function(a1) -- Line: 187; upvalues: u55 (val); types: a1: string?
            if a1 ~= nil then
                u55(a1)
            end
        end,
    }
end