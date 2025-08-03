local function getWindowsSameApp()
  local output, status, type, rc = hs.execute("/Users/kai/programing/shtest/get_same_window_id.sh", true)

  if status and output then
    local idList = {}
    for id in output:gmatch("%S+") do
      table.insert(idList, tonumber(id))
    end
    
    return idList
  else
    return nil
  end
end

local currentIndex = 2 -- 初期値は2に設定
local sameAppWindowIdList = {}
hs.hotkey.bind({"cmd", "ctrl"}, "tab", function()
  -- リストを取得
  if #sameAppWindowIdList == 0 then
    sameAppWindowIdList = getWindowsSameApp()
    currentIndex = 2
  end

  if #sameAppWindowIdList == 0 then
    hs.alert.show("No other windows found")
    return
  end

  local targetId = sameAppWindowIdList[currentIndex]
  print("sameAppWindowIdList:", hs.inspect(sameAppWindowIdList))
  print("Switching to Window ID:", targetId)

  -- ここにウィンドウ切り替えの処理を書く（例: yabaiコマンドなど）
  local output, status = hs.execute(string.format("/Users/kai/programing/shtest/switch_window_by_id.sh %d", targetId), true)
  print("Command output:", output)
  print(status)

  -- 次のインデックスへ
  currentIndex = currentIndex + 1
  if currentIndex > #sameAppWindowIdList then
    currentIndex = 1
  end
end)

-- 修飾キー離し検知用イベントタップ
local modifierWatcher = hs.eventtap.new({hs.eventtap.event.types.flagsChanged}, function(e)
  local flags = e:getFlags()
  -- cmdかctrlが押されているか判定
  local cmdDown = flags.cmd
  local ctrlDown = flags.ctrl

  -- もしcmdかctrlが離された（どちらかが押されていない状態）
  if not (cmdDown and ctrlDown) then
    -- リセット
    sameAppWindowIdList = {}
    currentIndex = 2
    print("Reset window list and index because cmd/ctrl released")
  end

  return false
end)

modifierWatcher:start()
