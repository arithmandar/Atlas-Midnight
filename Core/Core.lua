-- ----------------------------------------------------------------------------
-- Midnight module for Atlas addon.
-- ----------------------------------------------------------------------------
local _G = getfenv(0)

local _, private = ...

private.addon_name = "Atlas_Midnight"
private.module_name = "Midnight"

local LibStub = _G.LibStub
local Atlas = LibStub("AceAddon-3.0"):GetAddon("Atlas")
local addon = Atlas:NewModule(private.module_name)
