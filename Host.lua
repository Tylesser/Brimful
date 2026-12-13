local addonName, ns = ...
local L = ns.L

-- Tylesser - Brimful (2026-12-13): what the shared file XPBar.lua (the same as Codex's Modules/Bars/XPBar.lua)
-- needs from its host. Settings in BrimfulDB.settings (its places per Edit Mode layout inside them). Starts at
-- PLAYER_LOGIN, unless Codex runs its own Experience bar module (the player forced it on there).

local T = ns.T
local X = {}
ns.xpbar = X

ns.TITLE = "Tylesser - Brimful"
ns.PREFIX = T.Prefix("Brimful")
X.MEDIA = "Interface\\AddOns\\Brimful\\Media\\"
X.FRAME = "BrimfulBar"
X.HINT = L["/brimful opens its options."]

local function DB()
  if type(BrimfulDB) ~= "table" then
    BrimfulDB = {}
  end
  return BrimfulDB
end

function X.HostDB(defaults)
  local db = DB()
  db.settings = type(db.settings) == "table" and db.settings or {}
  for key, value in pairs(defaults) do
    if db.settings[key] == nil then
      db.settings[key] = value
    end
  end
  return db.settings
end

-- The "theme" colour and the frame's line: the shared Tylesser theme (it follows the Theme button).
function X.Accent()
  return T.GOLD[1], T.GOLD[2], T.GOLD[3]
end

function X.Line()
  local line = T.GOLD_DEEP or T.GOLD
  return line[1], line[2], line[3]
end

function X.Font(fontString, size)
  if not fontString:SetFont("Fonts\\ARIALN.TTF", size, "OUTLINE") then
    fontString:SetFont(STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF", size, "OUTLINE")
  end
end

function X.Changed()
  if ns.RefreshOptions then
    ns.RefreshOptions()
  end
end

function X.Say(text)
  print(ns.PREFIX .. text)
end

-- Codex's own Experience bar module, when the player forced it on, does the job: two bars would show.
function X.CodexRuns()
  local codex = _G.TylesserCodex
  if type(codex) ~= "table" or type(codex.XPBarModuleOn) ~= "function" then
    return false
  end
  local ok, on = pcall(codex.XPBarModuleOn)
  return ok and on == true
end

function X.StatusText()
  if X.CodexRuns() then
    return L["Codex's Experience bar module does this job now; Brimful waits."]
  end
  if not X.running then
    return L["Starting..."]
  end
  local kind = X.Kind()
  if kind == "rep" then
    return L["Showing your watched faction."]
  elseif kind == "played" then
    return L["Showing your time played."]
  elseif kind == "xp" then
    return L["Showing your experience."]
  end
  return L["Nothing to show now (highest level, no faction watched)."]
end

local loader = CreateFrame("Frame")
loader:RegisterEvent("PLAYER_LOGIN")
loader:SetScript("OnEvent", function()
  if not X.CodexRuns() then
    X.Enable()
  end
end)
