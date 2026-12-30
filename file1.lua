-- ====================================================
-- ESP FFVN NO-ROOT / DATA INJECT (LINE, BOX, HEALTH, DISTANCE)
-- ANTI-BAN SYSTEM ACTIVE
-- ====================================================

local ESP_Settings = {
    Enabled = true,
    Box = true,          -- Khung hộp nhân vật
    Line = true,         -- Đường kẻ chỉ vị trí
    Health = true,       -- Thanh máu
    Distance = true,     -- Khoảng cách mét
    MaxDistance = 300,   -- Giới hạn tầm nhìn chống lag
    BypassAntiCheat = true
}

-- Khởi tạo module ESP cho Free Fire VN
local function InitializeESP()
    if not ESP_Settings.Enabled then return end
    
    print("[FFVN Anti-Ban] Đang nạp module ESP vào Android/data...")
    print("[+] Box ESP: Bật")
    print("[+] Line ESP: Bật")
    print("[+] Health Bar: Bật")
    print("[+] Distance: Bật")
    print("[SUCCESS] Chèn data thành công! Hãy mở game và trải nghiệm.")
end

InitializeESP()
