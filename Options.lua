local addonName, ns = ...
local L = ns.L

-- Tylesser - Brimful: the options page (Tylesser's settings window), the addon compartment entry and /brimful. The
-- same choices as Codex's Experience bar section (Codex/Modules/Bars/XPPage.lua).

local T = ns.T
local X = ns.xpbar

local WIDTH = 560
local panel, view

local CHECKS = {
  { key = "quests", name = L["Completed quests ahead of the fill"] },
  { key = "trackedOnly", name = L["Only tracked quests"] },
  { key = "rested", name = L["Rested experience"] },
  { key = "segments", name = L["20 segments"] },
  { key = "glass", name = L["Glass shine"] },
  { key = "bubbles", name = L["Bubbles"] },
  { key = "sparkles", name = L["Sparkles"] },
  { key = "gains", name = L["Gains float up over the bar"] },
  { key = "hideCombat", name = L["Hide in combat"] },
}

local function Label(parent, text, small)
  local label = parent:CreateFontString(nil, "OVERLAY", small and "GameFontHighlightSmall" or "GameFontNormal")
  label:SetText(text or "")
  label:SetJustifyH("LEFT")
  return label
end

local function NameOf(list, key)
  for _, item in ipairs(list) do
    if item.key == key then
      return item.name
    end
  end
  return list[1].name
end

-- A menu of choices under a button (the game's own menus); without the menu API, the next choice.
local function OpenChoice(button, list, current, pick)
  if MenuUtil and MenuUtil.CreateContextMenu then
    MenuUtil.CreateContextMenu(button, function(_, root)
      for _, item in ipairs(list) do
        if item.title then
          root:CreateTitle(item.name)
        else
          root:CreateRadio(item.name, function()
            return item.key == current
          end, function()
            pick(item.key)
          end)
        end
      end
    end)
    return
  end
  local at = 0
  for index, item in ipairs(list) do
    if item.key == current then
      at = index
    end
  end
  local nextItem = list[at % #list + 1]
  if nextItem.title then
    nextItem = list[(at + 1) % #list + 1]
  end
  pick(nextItem.key)
end

local function Refresh()
  if not view then
    return
  end
  view.status:SetText(X.StatusText())
  local db = X.DB()
  for _, picker in ipairs(view.pickers) do
    picker:SetText(NameOf(picker.list, db[picker.key]))
  end
  local own = db.place == "own"
  for _, stepper in ipairs(view.steppers) do
    local value, range = X.Size(stepper.key), X.SIZES[stepper.key]
    stepper.value:SetText(tostring(value))
    stepper.less:SetEnabled(own and value > range[1])
    stepper.more:SetEnabled(own and value < range[2])
  end
  for _, check in ipairs(view.checks) do
    check:SetChecked(db[check.key] and true or false)
  end
end
ns.RefreshOptions = Refresh

local function Build()
  view = { pickers = {}, steppers = {}, checks = {} }
  local content = CreateFrame("Frame", nil, panel)
  content:SetPoint("TOPLEFT", panel, "TOPLEFT", 24, T.OPTIONS_TOP)
  content:SetSize(WIDTH, 560)
  view.status = Label(content, "", true)
  view.status:SetTextColor(T.MUTED[1], T.MUTED[2], T.MUTED[3])
  view.status:SetPoint("TOPLEFT", 0, 0)
  view.status:SetWidth(WIDTH)
  local about = Label(content, L["Experience poured like a liquid: it sloshes in as you earn it, completed quests wait as an orange striped part, rested experience shows as a pale band, and a level up pours to the end and flashes. At the highest level it can follow your watched faction in its standing's colour. Hover it for this session's numbers."], true)
  about:SetPoint("TOPLEFT", view.status, "BOTTOMLEFT", 0, -10)
  about:SetWidth(WIDTH)
  about:SetWordWrap(true)

  -- left: what, where, look, texts (one row every LINE pixels)
  local LINE, LABEL, COLUMN = 30, 96, 300
  local top = CreateFrame("Frame", nil, content)
  top:SetPoint("TOPLEFT", about, "BOTTOMLEFT", 0, -14)
  top:SetSize(1, 1)
  local function Row(line, text)
    local label = Label(content, text)
    label:SetPoint("TOPLEFT", top, "TOPLEFT", 0, -6 - line * LINE)
    return label
  end
  local function Picker(line, text, list, key)
    local label = Row(line, text)
    local button = T.Button(content, COLUMN - LABEL - 10, 24, "")
    button:SetPoint("LEFT", label, "LEFT", LABEL, 0)
    button.list, button.key = list, key
    button:SetScript("OnClick", function(self)
      OpenChoice(self, list, X.DB()[key], function(value)
        X.Set(key, value)
      end)
    end)
    view.pickers[#view.pickers + 1] = button
  end
  local function Stepper(line, text, key)
    local label = Row(line, text)
    local less = T.Button(content, 24, 22, "-")
    less:SetPoint("LEFT", label, "LEFT", LABEL, 0)
    local value = Label(content, "", true)
    value:SetPoint("CENTER", less, "RIGHT", 28, 0)
    value:SetJustifyH("CENTER")
    local more = T.Button(content, 24, 22, "+")
    more:SetPoint("LEFT", less, "RIGHT", 56, 0)
    local step = X.SIZES[key][3]
    less:SetScript("OnClick", function()
      X.Set(key, X.Size(key) - step)
    end)
    more:SetScript("OnClick", function()
      X.Set(key, X.Size(key) + step)
    end)
    view.steppers[#view.steppers + 1] = { key = key, less = less, more = more, value = value }
  end
  Picker(0, L["Show"], X.SHOW_MODES, "show")
  Picker(1, L["At max level"], X.MAX_MODES, "maxLevel")
  Picker(2, L["Place"], X.PLACES, "place")
  Stepper(3, L["Width"], "width")
  Stepper(4, L["Height"], "height")
  Picker(5, L["Liquid"], X.LOOKS, "look")
  Picker(6, L["Left text"], X.TEXTS, "left")
  Picker(7, L["Middle text"], X.TEXTS, "middle")
  Picker(8, L["Right text"], X.TEXTS, "right")
  Picker(9, L["While idle"], X.IDLE_MODES, "idle")
  Picker(10, L["Idle after"], X.IDLE_DELAYS, "idleTime")
  local reset = T.Button(content, 150, 24, L["Reset position"])
  reset:SetPoint("TOPLEFT", top, "TOPLEFT", 0, -6 - 11 * LINE - 4)
  reset:SetScript("OnClick", function()
    X.ResetPosition()
  end)
  local note = Label(content, L["Its own bar moves in Edit Mode: drag the box over it, right-click puts it back; each layout keeps its own place. Over the game's bar it takes that bar's place and size. Reputation texts show the faction, its numbers and this session's gain. A faded or hidden bar comes back when something changes or you point at its place."], true)
  note:SetTextColor(T.MUTED[1], T.MUTED[2], T.MUTED[3])
  note:SetPoint("TOPLEFT", reset, "BOTTOMLEFT", 0, -8)
  note:SetWidth(WIDTH)
  note:SetWordWrap(true)

  -- right: the liquid's effects
  for index, spec in ipairs(CHECKS) do
    local check = T.Check(content, spec.name)
    check.key = spec.key
    check:SetPoint("TOPLEFT", top, "TOPLEFT", COLUMN + (index == 2 and 20 or 0), -2 - (index - 1) * 28)
    check:SetScript("OnClick", function(self)
      X.Set(spec.key, self:GetChecked() and true or false)
    end)
    view.checks[#view.checks + 1] = check
  end
  local gallery = T.Button(content, 170, 24, L["Show all liquids"])
  gallery:SetPoint("TOPLEFT", top, "TOPLEFT", COLUMN, -2 - #CHECKS * 28 - 10)
  gallery:SetScript("OnClick", function()
    X.Gallery()
  end)
  gallery:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText(L["A window with every liquid filling side by side."], 1, 1, 1, 1, true)
    GameTooltip:Show()
  end)
  gallery:SetScript("OnLeave", GameTooltip_Hide)
  view.gallery = gallery
  Refresh()
end

local function CreateOptions()
  panel = CreateFrame("Frame")
  T.OptionsPage(panel, "Brimful",
    L["A liquid experience bar with quests, rested experience, reputation and this session's numbers."])
  panel:SetScript("OnShow", function()
    if not view then
      Build()
    end
    Refresh()
  end)
  ns.optionsCategory = ns.T.RegisterOptions(panel, ns.TITLE)
  ns.panel = panel
end

function ns.OpenOptions()
  ns.T.OpenOptions(ns.optionsCategory)
end

local loader = CreateFrame("Frame")
loader:RegisterEvent("PLAYER_LOGIN")
loader:SetScript("OnEvent", function()
  CreateOptions()
  T.AddCompartment({ text = ns.TITLE, onClick = ns.OpenOptions,
    tooltip = { L["Click: the options."] } })
end)

SLASH_TYLESSERBRIMFUL1 = "/brimful"
SlashCmdList.TYLESSERBRIMFUL = function(msg)
  local command = strtrim(msg or ""):lower()
  if command == "" or command == "options" then
    ns.OpenOptions()
  elseif command == "liquids" or command == "looks" or command == "gallery" then
    X.Gallery()
  elseif command == "feedback" then
    T.ShowFeedback()
  elseif command == "status" then
    X.Say(X.StatusText())
  elseif command == "reset" then
    X.ResetPosition()
  else
    X.Say(L["/brimful opens the options. /brimful liquids, reset, status, feedback."])
  end
end
