-- Script path: game:GetService("CorePackages").Packages._Index.React.React.React
-- Decompile time: 3.13 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local ReactGlobals = require(Parent.ReactGlobals)

require(Parent.LuauPolyfill)

local ReactMutableSource = require(Parent_2.ReactMutableSource)
local ReactSharedInternals = require(Parent.Shared).ReactSharedInternals
local ReactBaseClasses = require(Parent_2.ReactBaseClasses)
local ReactChildren = require(Parent_2.ReactChildren)
local ReactElementValidator = require(Parent_2.ReactElementValidator)
local ReactElement = require(Parent_2.ReactElement)
local ReactCreateRef = require(Parent_2.ReactCreateRef)
local ReactForwardRef = require(Parent_2.ReactForwardRef)
local ReactHooks = require(Parent_2.ReactHooks)
local ReactMemo = require(Parent_2.ReactMemo)
local ReactContext = require(Parent_2.ReactContext)
local ReactLazy = require(Parent_2.ReactLazy)
local v1 = require(Parent_2["ReactBinding.roblox"])
local v2 = require(Parent_2["None.roblox"])
local ReactSymbols = require(Parent.Shared).ReactSymbols
local __DEV__ = ReactGlobals.__DEV__ or ReactGlobals.__DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__

require(Parent.Shared)

local createElementWithValidation = if not __DEV__ then
    ReactElement.createElement
else
    ReactElementValidator.createElementWithValidation
local cloneElementWithValidation = if not __DEV__ then
    ReactElement.cloneElement
else
    ReactElementValidator.cloneElementWithValidation

return {
    Children = ReactChildren,
    createMutableSource = ReactMutableSource,
    createRef = ReactCreateRef.createRef,
    Component = ReactBaseClasses.Component,
    PureComponent = ReactBaseClasses.PureComponent,
    createContext = ReactContext.createContext,
    forwardRef = ReactForwardRef.forwardRef,
    lazy = ReactLazy.lazy,
    memo = ReactMemo.memo,
    useCallback = ReactHooks.useCallback,
    useContext = ReactHooks.useContext,
    useEffect = ReactHooks.useEffect,
    useImperativeHandle = ReactHooks.useImperativeHandle,
    useDebugValue = ReactHooks.useDebugValue,
    useLayoutEffect = ReactHooks.useLayoutEffect,
    useMemo = ReactHooks.useMemo,
    useMutableSource = ReactHooks.useMutableSource,
    useReducer = ReactHooks.useReducer,
    useRef = ReactHooks.useRef,
    useBinding = ReactHooks.useBinding,
    useState = ReactHooks.useState,
    Fragment = ReactSymbols.REACT_FRAGMENT_TYPE,
    Profiler = ReactSymbols.REACT_PROFILER_TYPE,
    StrictMode = ReactSymbols.REACT_STRICT_MODE_TYPE,
    unstable_DebugTracingMode = ReactSymbols.REACT_DEBUG_TRACING_MODE_TYPE,
    Suspense = ReactSymbols.REACT_SUSPENSE_TYPE,
    createElement = createElementWithValidation,
    cloneElement = cloneElementWithValidation,
    isValidElement = ReactElement.isValidElement,
    __SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED = ReactSharedInternals,
    unstable_LegacyHidden = ReactSymbols.REACT_LEGACY_HIDDEN_TYPE,
    createBinding = v1.create,
    joinBindings = v1.join,
    None = v2,
    __subscribeToBinding = v1.subscribe,
    Event = require(Parent.Shared).Event,
    Change = require(Parent.Shared).Change,
    Tag = require(Parent.Shared).Tag,
    unstable_parseReactError = require(Parent.Shared).parseReactError,
}