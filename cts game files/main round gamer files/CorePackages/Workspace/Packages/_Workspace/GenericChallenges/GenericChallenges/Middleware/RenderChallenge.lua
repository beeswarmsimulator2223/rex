-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.RenderChallenge
-- Decompile time: 12.09 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
require(GenericChallenges.Types.ChallengeParameters)

local BuildHybridCallback = require(script.Parent.BuildHybridCallback)
local getLocalizedTitle = require(GenericChallenges.Utils.getLocalizedTitle)
local ChallengeWebView = require(script.Parent.ChallengeWebView)
local ChallengeError = require(script.Parent.ChallengeError)
local InitializeHybridCallback = require(script.Parent.InitializeHybridCallback)
local constants = require(GenericChallenges.Utils.constants)
local BuildCredentialsProtocolHook = require(script.Parent.Hooks.BuildCredentialsProtocolHook)
local ErrorKind = require(GenericChallenges.Types.ErrorKind)
local completionDataToRawHeaders = require(GenericChallenges.Utils.completionDataToRawHeaders)
local u56 = game:DefineFastFlag("EnableRejectPromiseOnWebviewClosed", false)
local Parent = GenericChallenges.Parent

require(Parent.LuauPolyfill)

return function(a1)
    -- Line: 41
    -- upvalues: ChallengeWebView (val), getLocalizedTitle (val), u56 (val), constants (val), BuildHybridCallback (val)
    -- upvalues: BuildCredentialsProtocolHook (val), ChallengeError (val), ErrorKind (val)
    -- upvalues: completionDataToRawHeaders (val), InitializeHybridCallback (val)
    -- types: a1: table
    if a1.rawResponseHeaders == nil then
        assert(a1.callbacks ~= nil, "Callbacks must be specified in manual challenge mode")
        assert(a1.challengeParameters ~= nil, "Challenge parameters must be specified in manual challenge mode")
        assert(a1.challengeType ~= nil, "Challenge type must be specified in manual challenge mode")

        local u117 = ChallengeWebView.new({
            title = getLocalizedTitle(a1.title),
            challengeType = a1.challengeType,
            challengeParameters = a1.challengeParameters,
            modal = a1.renderWebViewInModal,
        })
        local u118 = false

        u117:setHybridCallback(
            (BuildHybridCallback({
                Hooks = {BuildCredentialsProtocolHook()},
                OnChallengeLoadFailed = function(a1_2) -- Line: 131; upvalues: a1 (val), u117 (val); types: a1_2: table
                    a1.callbacks.OnChallengeLoadFailed(a1_2)
                    u117:close()
                end,
                OnChallengeInvalidated = function(a1_2) -- Line: 135; upvalues: a1 (val), u117 (val); types: a1_2: table
                    a1.callbacks.OnChallengeInvalidated(a1_2)
                    u117:close()
                end,
                OnChallengeCompleted = function(a1_2) -- Line: 139; upvalues: u118 (ref), a1 (val), u117 (val); types: a1_2: table
                    u118 = true
                    a1.callbacks.OnChallengeCompleted(a1_2)
                    u117:close()
                end,
            }))
        )

        u117:setCloseCallback(function() -- Line: 145; upvalues: u118 (ref), a1 (val)
            if not u118 and a1.callbacks.OnChallengeAbandoned ~= nil then
                a1.callbacks.OnChallengeAbandoned()
            end
        end)

        if a1.onWebViewOpen ~= nil then
            u117:setOpenCallback(a1.onWebViewOpen)
        end

        u117:open()

        return
    end

    assert(a1.retryRequestCallback ~= nil, "Retry request callback must be defined for generic handling")
    assert(a1.resolve ~= nil, "Promise resolution method must be provided for generic handling")
    assert(a1.reject ~= nil, "Promise rejection method must be provided for generic handling")

    local u34 = ChallengeWebView.new({
        title = getLocalizedTitle(a1.title),
        rawResponseHeaders = a1.rawResponseHeaders,
        modal = a1.renderWebViewInModal,
    })

    if not u56 then
        u34:setHybridCallback((InitializeHybridCallback(a1.rawResponseHeaders[constants.challengeIdHeader], a1.rawResponseHeaders[constants.challengeTypeHeader], u34, a1.retryRequestCallback, a1.challengeErrorCallback, a1.resolve, a1.reject)))
    else
        local u39 = a1.rawResponseHeaders[constants.challengeTypeHeader]
        local u43 = a1.rawResponseHeaders[constants.challengeIdHeader]
        local u44 = false

        u34:setHybridCallback(
            (BuildHybridCallback({
                Hooks = {BuildCredentialsProtocolHook()},
                OnChallengeLoadFailed = function(a1_2)
                    -- Line: 61
                    -- upvalues: a1 (val), ChallengeError (upval), ErrorKind (upval), u39 (val), u34 (val)
                    -- types: a1_2: table
                    if a1.challengeErrorCallback ~= nil then
                        a1.challengeErrorCallback()
                    end

                    a1.reject(
                        ChallengeError.new(
                            ErrorKind.LoadFailed,
                            {challengeType = u39}
                        )
                    )

                    u34:close()
                end,
                OnChallengeInvalidated = function(a1_2)
                    -- Line: 70
                    -- upvalues: a1 (val), ChallengeError (upval), ErrorKind (upval), u34 (val)
                    -- types: a1_2: table
                    if a1.challengeErrorCallback ~= nil and a1_2.data ~= nil then
                        a1.challengeErrorCallback(a1_2.data)
                    end

                    a1.reject(ChallengeError.new(ErrorKind.Invalidated, a1_2.data))
                    u34:close()
                end,
                OnChallengeDisplayed = function(a1) -- Line: 77; upvalues: u34 (val); types: a1: table
                    u34:setVisible(true)
                end,
                OnChallengeCompleted = function(a1_2)
                    -- Line: 80
                    -- upvalues: a1 (val), completionDataToRawHeaders (upval), u43 (val), u44 (ref), u34 (val)
                    -- types: a1_2: table
                    if a1_2.data ~= nil
                        and a1_2.data.challengeType ~= nil
                        and a1_2.data.metadata ~= nil then
                        a1.resolve(
                            a1.retryRequestCallback(
                                completionDataToRawHeaders({
                                    challengeId = u43,
                                    challengeType = a1_2.data.challengeType,
                                    metadata = a1_2.data.metadata,
                                })
                            )
                        )
                    end

                    u44 = true
                    u34:close()
                end,
            }))
        )

        u34:setCloseCallback(function()
            -- Line: 94
            -- upvalues: u44 (ref), a1 (val), ChallengeError (upval), ErrorKind (upval), u39 (val)
            if not u44 then
                a1.reject(
                    ChallengeError.new(
                        ErrorKind.Invalidated,
                        {challengeType = u39}
                    )
                )
            end
        end)
    end

    u34:open()
end