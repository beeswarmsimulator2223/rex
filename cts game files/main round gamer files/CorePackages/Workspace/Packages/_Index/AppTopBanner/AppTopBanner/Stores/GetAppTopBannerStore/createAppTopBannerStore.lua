-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppTopBanner.AppTopBanner.Stores.GetAppTopBannerStore.createAppTopBannerStore
-- Decompile time: 7.57 ms

local AppTopBanner = script:FindFirstAncestor("AppTopBanner")
local Parent = AppTopBanner.Parent
local Signals = require(Parent.Signals)
local SignalsExperimental = require(Parent.SignalsExperimental)
local SignalsUtils = require(Parent.SignalsUtils)
local AppTopBannerType = require(AppTopBanner.Enums.AppTopBannerType)
local Constants = require(AppTopBanner.Constants)

local function defaultOnAppTopBannerClick() -- Line: 15
end

return function()
    -- Line: 17
    -- upvalues: SignalsUtils (val), AppTopBannerType (val), defaultOnAppTopBannerClick (val), Signals (val)
    -- upvalues: SignalsExperimental (val), Constants (val)
    local u3, u4 = SignalsUtils.createSessionScopedSignal(true)
    local u8, u9 = SignalsUtils.createSessionScopedSignal(false)
    local v1, u15 = SignalsUtils.createSessionScopedSignal(AppTopBannerType.None)
    local v2, u20 = SignalsUtils.createSessionScopedSignal(nil)
    local v3, u25 = SignalsUtils.createSessionScopedSignal(0)
    local v4, u32 = SignalsUtils.createSessionScopedSignal(
        {callback = defaultOnAppTopBannerClick},
        function(a1, a2) -- Line: 38
            return a1.callback == a2.callback
        end
    )
    local v5 = Signals.createComputed(function(a1) -- Line: 42; upvalues: u8 (val), u3 (val)
        return u8(a1) and not u3(a1)
    end)

    local function collapseToDefaults()
        -- Line: 46
        -- upvalues: SignalsExperimental (upval), u9 (val), u15 (val), AppTopBannerType (upval), u20 (val), u25 (val)
        -- upvalues: u32 (val), defaultOnAppTopBannerClick (upval)
        SignalsExperimental.batch(function()
            -- Line: 47
            -- upvalues: u9 (upval), u15 (upval), AppTopBannerType (upval), u20 (upval), u25 (upval), u32 (upval)
            -- upvalues: defaultOnAppTopBannerClick (upval)
            u9(false)
            u15(AppTopBannerType.None)
            u20(nil)
            u25(0)
            u32({callback = defaultOnAppTopBannerClick})
        end)
    end

    return {
        getIsDisabled = u3,
        getExpanded = u8,
        getAppTopBannerType = v1,
        getAppTopBannerContentProps = v2,
        getAppTopBannerContentHeight = v3,
        getOnAppTopBannerClick = v4,
        getIsVisible = v5,
        setAppTopBanner = function(a1, a2, a3, a4, a5)
            -- Line: 56
            -- upvalues: SignalsExperimental (upval), u9 (val), u15 (val), u20 (val), u32 (val), u25 (val)
            -- upvalues: Constants (upval), u8 (val), AppTopBannerType (upval), defaultOnAppTopBannerClick (upval)
            -- types: a1: boolean?, a4: function?, a5: number?
            if a1 then
                SignalsExperimental.batch(function()
                    -- Line: 64
                    -- upvalues: u9 (upval), a1 (val), a2 (val), u15 (upval), a3 (val), u20 (upval), a4 (val)
                    -- upvalues: u32 (upval), u25 (upval), a5 (val), Constants (upval)
                    u9(a1)

                    if a2 ~= nil then
                        u15(a2)
                    end

                    if a3 ~= nil then
                        u20(a3)
                    end

                    if a4 ~= nil then
                        u32({callback = a4})
                    end

                    u25(a5 or Constants.CONTENT_HEIGHT)
                end)
                return
            end

            if u8(false) ~= a1 then
                SignalsExperimental.batch(function()
                    -- Line: 47
                    -- upvalues: u9 (upval), u15 (upval), AppTopBannerType (upval), u20 (upval), u25 (upval)
                    -- upvalues: u32 (upval), defaultOnAppTopBannerClick (upval)
                    u9(false)
                    u15(AppTopBannerType.None)
                    u20(nil)
                    u25(0)
                    u32({callback = defaultOnAppTopBannerClick})
                end)
            end
        end,
        disableAppTopBanner = function(a1) -- Line: 82; upvalues: u3 (val), u4 (val); types: a1: boolean
            if u3(false) ~= a1 then
                u4(a1)
            end
        end,
        reset = function()
            -- Line: 88
            -- upvalues: SignalsExperimental (upval), u4 (val), u9 (val), u15 (val), AppTopBannerType (upval), u20 (val)
            -- upvalues: u25 (val), u32 (val), defaultOnAppTopBannerClick (upval)
            SignalsExperimental.batch(function()
                -- Line: 89
                -- upvalues: u4 (upval), SignalsExperimental (upval), u9 (upval), u15 (upval), AppTopBannerType (upval)
                -- upvalues: u20 (upval), u25 (upval), u32 (upval), defaultOnAppTopBannerClick (upval)
                u4(true)

                SignalsExperimental.batch(function()
                    -- Line: 47
                    -- upvalues: u9 (upval), u15 (upval), AppTopBannerType (upval), u20 (upval), u25 (upval)
                    -- upvalues: u32 (upval), defaultOnAppTopBannerClick (upval)
                    u9(false)
                    u15(AppTopBannerType.None)
                    u20(nil)
                    u25(0)
                    u32({callback = defaultOnAppTopBannerClick})
                end)
            end)
        end,
    }
end