extends Node2D

# =====================================================================
# NEON KESIK: OVERDRIVE - ULTIMATE TAM SURUM (v3.0)
# Tek Dosya Mimari | Godot 4.3 - 4.8 Mobil Uyumlu | Sifir Dis Bagimlilik
# =====================================================================

class SkinDef:
	var title: String = ""
	var col: Color = Color.CYAN
	var cost: int = 0
	var rainbow: bool = false
	func _init(p_title: String, p_col: Color, p_cost: int, p_rainbow: bool = false) -> void:
		title = p_title
		col = p_col
		cost = p_cost
		rainbow = p_rainbow

class WeaponDef:
	var title: String = ""
	var sub: String = ""
	var cost: int = 0
	func _init(p_title: String, p_sub: String, p_cost: int) -> void:
		title = p_title
		sub = p_sub
		cost = p_cost

class DroneDef:
	var title: String = ""
	var sub: String = ""
	var col: Color = Color.CYAN
	var cost: int = 0
	func _init(p_title: String, p_sub: String, p_col: Color, p_cost: int) -> void:
		title = p_title
		sub = p_sub
		col = p_col
		cost = p_cost

class PerkDef:
	var id: String = ""
	var title: String = ""
	var desc: String = ""
	var accent: Color = Color.CYAN
	func _init(p_id: String, p_title: String, p_desc: String, p_accent: Color) -> void:
		id = p_id
		title = p_title
		desc = p_desc
		accent = p_accent

class AchieveDef:
	var id: String = ""
	var title: String = ""
	var desc: String = ""
	var goal: int = 1
	var reward: int = 100
	func _init(p_id: String, p_title: String, p_desc: String, p_goal: int, p_reward: int) -> void:
		id = p_id
		title = p_title
		desc = p_desc
		goal = p_goal
		reward = p_reward

class EnemyUnit:
	# kind: 0=Izci, 1=Nisanci, 2=Zirhli, 3=Kamikaze, 4=Bolunen, 5=Sifaci, 6=MiniMite, 10=BossOmega, 11=BossCellat, 12=BossHidra
	var kind: int = 0
	var pos: Vector2 = Vector2.ZERO
	var vel: Vector2 = Vector2.ZERO
	var aim_target: Vector2 = Vector2.ZERO
	var hp: int = 1
	var max_hp: int = 1
	var rad: float = 20.0
	var angle: float = 0.0
	var cd: float = 1.3
	var hurt_cd: float = 0.0
	var phase_flag: int = 0
	var dead: bool = false

class EnergyOrb:
	var pos: Vector2 = Vector2.ZERO
	var vel: Vector2 = Vector2.ZERO
	var friendly: bool = false
	var pierce: int = 1
	var return_boomerang: bool = false
	var life: float = 4.0
	var rad: float = 6.0
	var col: Color = Color(1.0, 0.3, 0.8)

class FieldDrop:
	# kind: 0=Cip, 1=CanPaketi, 2=MiknatisYildizi, 3=UltiKuresi
	var kind: int = 0
	var pos: Vector2 = Vector2.ZERO
	var vel: Vector2 = Vector2.ZERO
	var amount: int = 1
	var life: float = 11.0

class NeonSpark:
	var pos: Vector2 = Vector2.ZERO
	var vel: Vector2 = Vector2.ZERO
	var col: Color = Color.WHITE
	var sz: float = 4.5
	var life: float = 0.4
	var max_life: float = 0.4

class SlashLineFX:
	var a_pt: Vector2 = Vector2.ZERO
	var b_pt: Vector2 = Vector2.ZERO
	var col: Color = Color.CYAN
	var life: float = 0.32
	var max_life: float = 0.32

class FloatingMsg:
	var pos: Vector2 = Vector2.ZERO
	var text: String = ""
	var col: Color = Color.WHITE
	var fsize: int = 22
	var life: float = 0.95

class BlastWave:
	var pos: Vector2 = Vector2.ZERO
	var rad: float = 12.0
	var target_rad: float = 140.0
	var col: Color = Color.CYAN
	var alpha: float = 1.0

class ScreenBtn:
	var rect: Rect2 = Rect2()
	var code: String = ""

const SCENE_MENU: int = 0
const SCENE_PLAY: int = 1
const SCENE_PERKS: int = 2
const SCENE_SHOP: int = 3
const SCENE_CRATE: int = 4
const SCENE_ACHIEVE: int = 5
const SCENE_PAUSE: int = 6
const SCENE_OVER: int = 7

const MODE_NORMAL: int = 0
const MODE_ENDLESS: int = 1
const MODE_BOSSRUSH: int = 2

const SAVE_FILE: String = "user://neon_kesik_ultimate_v3.cfg"

var scene_mode: int = SCENE_MENU
var prev_scene_before_settings: int = SCENE_MENU
var game_mode: int = MODE_NORMAL
var shop_tab: int = 0

var screen_size: Vector2 = Vector2(720.0, 1280.0)
var arena_box: Rect2 = Rect2(24.0, 162.0, 672.0, 1068.0)
var touch_mode: bool = false

# Ayarlar
var opt_music: bool = true
var opt_sfx: bool = true
var opt_haptic: bool = true
var opt_shake: bool = true

# Kalici Kayit & Istatistikler
var total_chips: int = 50
var high_score: int = 0
var high_wave: int = 0
var stat_total_kills: int = 0
var stat_best_combo: int = 0
var stat_boss_kills: int = 0
var stat_ulti_uses: int = 0
var last_free_crate_day: String = ""

var lvl_hp: int = 0
var lvl_chip: int = 0
var lvl_speed: int = 0
var lvl_drone_pow: int = 0

var owned_skins: Array[int] = []
var active_skin: int = 0
var owned_weapons: Array[int] = []
var active_weapon: int = 0
var owned_drones: Array[int] = []
var active_drone: int = 0
var claimed_achieves: Array[String] = []

# Sandik / Gacha Sonucu
var crate_banner_title: String = "SIBER SANDIK HAZIR!"
var crate_banner_sub: String = "Silah, Dron, Kostum veya Buyuk Cip Ikramiyesi cikar!"
var crate_banner_col: Color = Color(0.0, 0.95, 1.0)
var crate_anim_timer: float = 0.0

# Dinamik Gorev Sistemi
var quest_type: int = 0
var quest_goal: int = 15
var quest_prog: int = 0
var quest_reward: int = 70

var skin_catalog: Array[SkinDef] = []
var weapon_catalog: Array[WeaponDef] = []
var drone_catalog: Array[DroneDef] = []
var achieve_catalog: Array[AchieveDef] = []
var perk_choices: Array[PerkDef] = []

# Oyuncu Degiskenleri
var hero_pos: Vector2 = Vector2.ZERO
var hero_vel: Vector2 = Vector2.ZERO
var slash_trail: Array[Vector2] = []
var hero_hp: int = 3
var hero_max_hp: int = 3
var dashes: int = 2
var max_dashes: int = 2
var dash_time: float = 0.0
var recharge_time: float = 0.0
var safe_time: float = 0.0
var bullet_time_fuel: float = 1.0
var ulti_charge: float = 0.0
var magnet_boost_timer: float = 0.0
var second_chance_used: bool = false
var double_chip_claimed: bool = false
var tutorial_shown: bool = false

# Dron Durumu
var drone_angle: float = 0.0
var drone_fire_cd: float = 0.6

# Aktif Roguelite Guclendirmeleri
var perk_pulse_lvl: int = 0
var perk_chain_lvl: int = 0
var perk_blade_extra: float = 0.0
var perk_wave_shield: bool = false
var shield_up: bool = false
var perk_orb_bomb: bool = false
var perk_vamp_kills: int = 0
var vamp_counter: int = 0
var perk_twin_shadow: bool = false
var perk_ulti_fast: float = 1.0
var weapon_spd_factor: float = 1.0
var reroll_cost: int = 25

# Dokunmatik Nisan / Sapan
var dragging: bool = false
var pull_origin: Vector2 = Vector2.ZERO
var pull_now: Vector2 = Vector2.ZERO

# Akis Degiskenleri
var run_score: int = 0
var earned_chips: int = 0
var run_kills: int = 0
var run_max_combo: int = 0
var combo_count: int = 0
var combo_clock: float = 0.0
var current_wave: int = 1
var pending_spawns: int = 0
var spawn_clock: float = 0.0
var endless_clock: float = 0.0
var new_record_flag: bool = false

var enemies: Array[EnemyUnit] = []
var orbs: Array[EnergyOrb] = []
var drops: Array[FieldDrop] = []
var sparks: Array[NeonSpark] = []
var slash_lines: Array[SlashLineFX] = []
var popups: Array[FloatingMsg] = []
var blasts: Array[BlastWave] = []
var buttons: Array[ScreenBtn] = []
var bg_stars: Array[Vector2] = []

var cam_shake: float = 0.0
var freeze_clock: float = 0.0
var flash_alpha: float = 0.0
var app_time: float = 0.0

# Prosedurel Ses & Muzik Sistemi
var music_player: AudioStreamPlayer
var audio_pool: Array[AudioStreamPlayer] = []
var bgm_stream: AudioStreamWAV
var sfx_slice: AudioStreamWAV
var sfx_kill: AudioStreamWAV
var sfx_hurt: AudioStreamWAV
var sfx_chip: AudioStreamWAV
var sfx_tap: AudioStreamWAV
var sfx_ulti: AudioStreamWAV
var sfx_crate: AudioStreamWAV

func _ready() -> void:
	randomize()
	DisplayServer.screen_set_orientation(DisplayServer.SCREEN_PORTRAIT)
	var win: Window = get_window()
	win.content_scale_size = Vector2i(720, 1280)
	win.content_scale_mode = Window.CONTENT_SCALE_MODE_CANVAS_ITEMS
	win.content_scale_aspect = Window.CONTENT_SCALE_ASPECT_EXPAND

	owned_skins.append(0)
	owned_weapons.append(0)
	owned_drones.append(0)

	init_catalogs()
	load_progress()
	build_audio_engine()
	refresh_bounds()
	init_starfield()
	hero_pos = arena_box.get_center()
	sync_music_state()

func init_starfield() -> void:
	bg_stars.clear()
	for _i in range(36):
		bg_stars.append(Vector2(randf_range(0.0, 720.0), randf_range(0.0, 1600.0)))

func init_catalogs() -> void:
	skin_catalog.clear()
	skin_catalog.append(SkinDef.new("Siber Buz", Color(0.0, 0.95, 1.0), 0, false))
	skin_catalog.append(SkinDef.new("Kizil Ofke", Color(1.0, 0.18, 0.36), 140, false))
	skin_catalog.append(SkinDef.new("Zumrut Zehir", Color(0.15, 1.0, 0.48), 260, false))
	skin_catalog.append(SkinDef.new("Altin Imparator", Color(1.0, 0.84, 0.15), 400, false))
	skin_catalog.append(SkinDef.new("Mor Firtina", Color(0.76, 0.28, 1.0), 550, false))
	skin_catalog.append(SkinDef.new("Prizma Efsanesi (RGB)", Color(1.0, 0.4, 0.9), 850, true))

	weapon_catalog.clear()
	weapon_catalog.append(WeaponDef.new("Siber Katana", "Dengeli hiz ve keskin odak", 0))
	weapon_catalog.append(WeaponDef.new("Golge Hanceri", "3 Atilma hakki + %18 hiz", 220))
	weapon_catalog.append(WeaponDef.new("Titan Bicici", "Dev kesik alani + Sok patlamasi", 420))
	weapon_catalog.append(WeaponDef.new("Yildirim Tirpani", "Her kesikte otomatik elektrik zinciri", 620))
	weapon_catalog.append(WeaponDef.new("Bumerang Cakram", "Atilirken arkaya donen neon disk atar", 820))

	drone_catalog.clear()
	drone_catalog.append(DroneDef.new("Dron Kapali", "Yardimci dron yok", Color(0.45, 0.5, 0.6), 0))
	drone_catalog.append(DroneDef.new("Plazma Dronu", "Yakindaki dusmana otomatik ates eder", Color(0.0, 0.92, 1.0), 240))
	drone_catalog.append(DroneDef.new("Kalkan & Miknatis", "Cip ceker ve dusman mermisi siler", Color(1.0, 0.85, 0.2), 450))
	drone_catalog.append(DroneDef.new("Testere Dronu", "Etrafinda donup dusmanlari dograr", Color(1.0, 0.22, 0.45), 700))

	achieve_catalog.clear()
	achieve_catalog.append(AchieveDef.new("kill_25", "Ilk Kan", "Toplam 25 dusman kes", 25, 80))
	achieve_catalog.append(AchieveDef.new("combo_10", "Kombo Avcisi", "Tek zincirde 10x komboya ulas", 10, 120))
	achieve_catalog.append(AchieveDef.new("combo_18", "Overdrive Tanrisi", "18x komboya ulas", 18, 240))
	achieve_catalog.append(AchieveDef.new("wave_10", "Arena Fatihi", "10. Dalgaya ulas", 10, 160))
	achieve_catalog.append(AchieveDef.new("boss_3", "Patron Celladi", "Toplam 3 Boss yok et", 3, 220))
	achieve_catalog.append(AchieveDef.new("ulti_5", "Omega Infazci", "5 kez Omega Ulti kullan", 5, 150))
	achieve_catalog.append(AchieveDef.new("kill_300", "Siber Kiyamet", "Toplam 300 dusman kes", 300, 350))
	achieve_catalog.append(AchieveDef.new("score_15k", "Neon Efsanesi", "15.000 rekor skoru gec", 15000, 450))

	roll_new_quest()

func get_rank_title() -> String:
	if high_score >= 30000:
		return "EFSANEVI KESICI"
	elif high_score >= 15000:
		return "GOLGE LORDU"
	elif high_score >= 6000:
		return "NEON USTASI"
	elif high_score >= 2000:
		return "SIBER AVCI"
	return "CAYLAK SAMURAY"

func is_free_crate_ready() -> bool:
	var today: String = Time.get_date_string_from_system()
	return last_free_crate_day != today

func count_claimable_achieves() -> int:
	var ready_cnt: int = 0
	for ach in achieve_catalog:
		if not claimed_achieves.has(ach.id) and get_achieve_progress(ach.id) >= ach.goal:
			ready_cnt += 1
	return ready_cnt

func get_achieve_progress(ach_id: String) -> int:
	if ach_id == "kill_25" or ach_id == "kill_300":
		return stat_total_kills
	elif ach_id == "combo_10" or ach_id == "combo_18":
		return stat_best_combo
	elif ach_id == "wave_10":
		return high_wave
	elif ach_id == "boss_3":
		return stat_boss_kills
	elif ach_id == "ulti_5":
		return stat_ulti_uses
	elif ach_id == "score_15k":
		return high_score
	return 0

func roll_new_quest() -> void:
	quest_type = randi_range(0, 2)
	quest_prog = 0
	if quest_type == 0:
		quest_goal = 18
		quest_reward = 75
	elif quest_type == 1:
		quest_goal = 8
		quest_reward = 90
	else:
		quest_goal = 3
		quest_reward = 85

func get_quest_text() -> String:
	var label: String = ""
	if quest_type == 0:
		label = "GOREV: " + str(quest_prog) + "/" + str(quest_goal) + " Kesik"
	elif quest_type == 1:
		label = "GOREV: " + str(quest_goal) + "x Kombo"
	else:
		label = "GOREV: " + str(quest_prog) + "/" + str(quest_goal) + " Dalga"
	return label + " (+" + str(quest_reward) + " Cip)"

func advance_quest(q_kind: int, val: int) -> void:
	if q_kind != quest_type:
		return
	if quest_type == 1:
		quest_prog = maxi(quest_prog, val)
	else:
		quest_prog += val

	if quest_prog >= quest_goal:
		total_chips += quest_reward
		earned_chips += quest_reward
		play_sound(sfx_chip, 1.35)
		spawn_popup(arena_box.get_center(), "GOREV TAMAM! +" + str(quest_reward) + " CIP", Color(1.0, 0.9, 0.2), 26)
		roll_new_quest()
		save_progress()

func pulse_haptic(duration_ms: int) -> void:
	if not opt_haptic:
		return
	if OS.has_feature("mobile") or OS.get_name() == "Android":
		Input.vibrate_handheld(duration_ms)

func add_shake(amount: float) -> void:
	if opt_shake:
		cam_shake = maxf(cam_shake, amount)

func build_audio_engine() -> void:
	sfx_slice = synth_wave(580.0, 145.0, 0.11, 0.28, 0.55)
	sfx_kill = synth_wave(320.0, 960.0, 0.14, 0.22, 0.72)
	sfx_hurt = synth_wave(190.0, 48.0, 0.24, 0.65, 0.82)
	sfx_chip = synth_wave(980.0, 1520.0, 0.07, 0.04, 0.42)
	sfx_tap = synth_wave(660.0, 900.0, 0.06, 0.04, 0.45)
	sfx_ulti = synth_wave(140.0, 1180.0, 0.36, 0.32, 0.85)
	sfx_crate = synth_wave(420.0, 1340.0, 0.28, 0.12, 0.75)

	for _i in range(8):
		var p: AudioStreamPlayer = AudioStreamPlayer.new()
		add_child(p)
		audio_pool.append(p)

	bgm_stream = build_synthwave_loop()
	music_player = AudioStreamPlayer.new()
	music_player.stream = bgm_stream
	music_player.volume_db = -7.5
	add_child(music_player)

func build_synthwave_loop() -> AudioStreamWAV:
	var rate: int = 11025
	var step_sec: float = 0.12
	var total_steps: int = 32
	var dur: float = step_sec * float(total_steps)
	var sample_count: int = int(dur * float(rate))
	var pcm: PackedByteArray = PackedByteArray()
	pcm.resize(sample_count * 2)

	var bass_notes: Array[float] = [
		73.42, 73.42, 73.42, 73.42, 87.31, 87.31, 98.00, 98.00,
		116.54, 116.54, 110.00, 110.00, 98.00, 98.00, 87.31, 82.41,
		73.42, 73.42, 73.42, 73.42, 87.31, 87.31, 98.00, 98.00,
		130.81, 130.81, 116.54, 116.54, 110.00, 110.00, 98.00, 87.31
	]
	var arp_notes: Array[float] = [
		293.66, 349.23, 440.00, 587.33, 440.00, 349.23, 523.25, 440.00
	]

	var bass_phase: float = 0.0
	var arp_phase: float = 0.0
	var kick_phase: float = 0.0

	for i in range(sample_count):
		var t: float = float(i) / float(rate)
		var step_idx: int = clampi(int(t / step_sec), 0, total_steps - 1)
		var local_t: float = fmod(t, step_sec) / step_sec

		# Siber Saw/Sub Bass
		var bf: float = bass_notes[step_idx]
		bass_phase += bf / float(rate)
		var b_env: float = pow(1.0 - local_t, 0.75)
		var saw: float = (fmod(bass_phase, 1.0) * 2.0 - 1.0) * 0.5 + sin(bass_phase * TAU) * 0.5
		var sig: float = saw * b_env * 0.34

		# Neon Arpej
		var af: float = arp_notes[step_idx % 8]
		arp_phase += af / float(rate)
		var a_env: float = pow(1.0 - local_t, 1.8)
		sig += sin(arp_phase * TAU) * a_env * 0.14

		# Kick (Her 4 adimda bir)
		if step_idx % 4 == 0:
			var k_env: float = maxf(0.0, 1.0 - local_t * 2.2)
			var k_freq: float = lerpf(135.0, 42.0, minf(1.0, local_t * 2.5))
			kick_phase += k_freq / float(rate)
			sig += sin(kick_phase * TAU) * k_env * 0.42
		else:
			kick_phase = 0.0

		# Snare / Hi-hat
		if step_idx % 8 == 4 and local_t < 0.45:
			var s_env: float = pow(1.0 - local_t / 0.45, 2.0)
			sig += randf_range(-1.0, 1.0) * s_env * 0.20
		elif step_idx % 2 == 1 and local_t < 0.2:
			sig += randf_range(-1.0, 1.0) * (1.0 - local_t / 0.2) * 0.06

		var val_i: int = clampi(int(sig * 26000.0), -32767, 32767)
		pcm[i * 2] = val_i & 0xFF
		pcm[i * 2 + 1] = (val_i >> 8) & 0xFF

	var wav: AudioStreamWAV = AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BIT
	wav.mix_rate = rate
	wav.stereo = false
	wav.loop_mode = AudioStreamWAV.LOOP_FORWARD
	wav.loop_begin = 0
	wav.loop_end = sample_count
	wav.data = pcm
	return wav

func sync_music_state() -> void:
	if music_player == null:
		return
	if opt_music:
		if not music_player.playing:
			music_player.play()
	else:
		if music_player.playing:
			music_player.stop()

func synth_wave(f_from: float, f_to: float, seconds: float, noise_amt: float, gain: float) -> AudioStreamWAV:
	var rate: int = 22050
	var count: int = maxi(1, int(seconds * float(rate)))
	var pcm_data: PackedByteArray = PackedByteArray()
	pcm_data.resize(count * 2)
	var phase: float = 0.0
	for i in range(count):
		var ratio: float = float(i) / float(count)
		var env: float = pow(1.0 - ratio, 1.5)
		var freq: float = lerpf(f_from, f_to, ratio)
		phase += freq / float(rate)
		var osc: float = sin(phase * TAU)
		var grit: float = randf_range(-1.0, 1.0)
		var mixed: float = lerpf(osc, grit, noise_amt) * env * gain
		var sample_i: int = clampi(int(mixed * 32000.0), -32767, 32767)
		pcm_data[i * 2] = sample_i & 0xFF
		pcm_data[i * 2 + 1] = (sample_i >> 8) & 0xFF
	var stream: AudioStreamWAV = AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BIT
	stream.mix_rate = rate
	stream.stereo = false
	stream.data = pcm_data
	return stream

func play_sound(stream: AudioStreamWAV, pitch_val: float = 1.0) -> void:
	if not opt_sfx or audio_pool.is_empty():
		return
	for p in audio_pool:
		if not p.playing:
			p.stream = stream
			p.pitch_scale = clampf(pitch_val, 0.5, 2.4)
			p.play()
			return
	var fallback: AudioStreamPlayer = audio_pool[0]
	fallback.stream = stream
	fallback.pitch_scale = clampf(pitch_val, 0.5, 2.4)
	fallback.play()

func save_progress() -> void:
	var cfg: ConfigFile = ConfigFile.new()
	cfg.set_value("player", "chips", total_chips)
	cfg.set_value("player", "high_score", high_score)
	cfg.set_value("player", "high_wave", high_wave)
	cfg.set_value("player", "kills", stat_total_kills)
	cfg.set_value("player", "best_combo", stat_best_combo)
	cfg.set_value("player", "boss_kills", stat_boss_kills)
	cfg.set_value("player", "ulti_uses", stat_ulti_uses)
	cfg.set_value("player", "free_crate_day", last_free_crate_day)

	cfg.set_value("upg", "hero_hp", lvl_hp)
	cfg.set_value("upg", "chip", lvl_chip)
	cfg.set_value("upg", "speed", lvl_speed)
	cfg.set_value("upg", "drone_pow", lvl_drone_pow)

	cfg.set_value("items", "skins", owned_skins)
	cfg.set_value("items", "active_skin", active_skin)
	cfg.set_value("items", "weapons", owned_weapons)
	cfg.set_value("items", "active_weapon", active_weapon)
	cfg.set_value("items", "drones", owned_drones)
	cfg.set_value("items", "active_drone", active_drone)
	cfg.set_value("items", "claimed_achieves", claimed_achieves)

	cfg.set_value("opt", "music", opt_music)
	cfg.set_value("opt", "sfx", opt_sfx)
	cfg.set_value("opt", "haptic", opt_haptic)
	cfg.set_value("opt", "shake", opt_shake)
	cfg.save(SAVE_FILE)

func load_progress() -> void:
	var cfg: ConfigFile = ConfigFile.new()
	if cfg.load(SAVE_FILE) != OK:
		return
	total_chips = int(cfg.get_value("player", "chips", 50))
	high_score = int(cfg.get_value("player", "high_score", 0))
	high_wave = int(cfg.get_value("player", "high_wave", 0))
	stat_total_kills = int(cfg.get_value("player", "kills", 0))
	stat_best_combo = int(cfg.get_value("player", "best_combo", 0))
	stat_boss_kills = int(cfg.get_value("player", "boss_kills", 0))
	stat_ulti_uses = int(cfg.get_value("player", "ulti_uses", 0))
	last_free_crate_day = String(cfg.get_value("player", "free_crate_day", ""))

	lvl_hp = clampi(int(cfg.get_value("upg", "hero_hp", 0)), 0, 5)
	lvl_chip = clampi(int(cfg.get_value("upg", "chip", 0)), 0, 5)
	lvl_speed = clampi(int(cfg.get_value("upg", "speed", 0)), 0, 5)
	lvl_drone_pow = clampi(int(cfg.get_value("upg", "drone_pow", 0)), 0, 5)

	owned_skins.clear()
	var raw_skins: Variant = cfg.get_value("items", "skins", [0])
	if raw_skins is Array:
		var s_arr: Array = raw_skins
		for i in range(s_arr.size()):
			var val_s: int = int(s_arr[i])
			if not owned_skins.has(val_s):
				owned_skins.append(val_s)
	if not owned_skins.has(0):
		owned_skins.append(0)
	active_skin = clampi(int(cfg.get_value("items", "active_skin", 0)), 0, skin_catalog.size() - 1)

	owned_weapons.clear()
	var raw_wpns: Variant = cfg.get_value("items", "weapons", [0])
	if raw_wpns is Array:
		var w_arr: Array = raw_wpns
		for i in range(w_arr.size()):
			var val_w: int = int(w_arr[i])
			if not owned_weapons.has(val_w):
				owned_weapons.append(val_w)
	if not owned_weapons.has(0):
		owned_weapons.append(0)
	active_weapon = clampi(int(cfg.get_value("items", "active_weapon", 0)), 0, weapon_catalog.size() - 1)

	owned_drones.clear()
	var raw_drns: Variant = cfg.get_value("items", "drones", [0])
	if raw_drns is Array:
		var d_arr: Array = raw_drns
		for i in range(d_arr.size()):
			var val_d: int = int(d_arr[i])
			if not owned_drones.has(val_d):
				owned_drones.append(val_d)
	if not owned_drones.has(0):
		owned_drones.append(0)
	active_drone = clampi(int(cfg.get_value("items", "active_drone", 0)), 0, drone_catalog.size() - 1)

	claimed_achieves.clear()
	var raw_ach: Variant = cfg.get_value("items", "claimed_achieves", [])
	if raw_ach is Array:
		var a_arr: Array = raw_ach
		for i in range(a_arr.size()):
			claimed_achieves.append(String(a_arr[i]))

	opt_music = bool(cfg.get_value("opt", "music", true))
	opt_sfx = bool(cfg.get_value("opt", "sfx", true))
	opt_haptic = bool(cfg.get_value("opt", "haptic", true))
	opt_shake = bool(cfg.get_value("opt", "shake", true))

func refresh_bounds() -> void:
	var vp_rect: Vector2 = get_viewport_rect().size
	if vp_rect.x > 100.0 and vp_rect.y > 100.0:
		screen_size = vp_rect
	arena_box = Rect2(24.0, 162.0, screen_size.x - 48.0, screen_size.y - 206.0)

func active_neon_color() -> Color:
	var sk: SkinDef = skin_catalog[clampi(active_skin, 0, skin_catalog.size() - 1)]
	if combo_count >= 8 or sk.rainbow:
		var hue: float = fmod(app_time * 1.65, 1.0)
		return Color.from_hsv(hue, 0.85, 1.0)
	return sk.col

func get_pause_btn_rect() -> Rect2:
	return Rect2(screen_size.x - 74.0, 16.0, 50.0, 44.0)

func get_ulti_btn_center() -> Vector2:
	return Vector2(arena_box.end.x - 58.0, arena_box.end.y - 62.0)

func start_new_run() -> void:
	refresh_bounds()
	scene_mode = SCENE_PLAY
	hero_max_hp = 3 + lvl_hp
	hero_hp = hero_max_hp
	second_chance_used = false
	double_chip_claimed = false
	new_record_flag = false
	tutorial_shown = true

	perk_wave_shield = false
	shield_up = false
	perk_orb_bomb = false
	perk_vamp_kills = 0
	vamp_counter = 0
	perk_twin_shadow = false
	perk_ulti_fast = 1.0
	reroll_cost = 25

	max_dashes = 2
	perk_blade_extra = 0.0
	perk_pulse_lvl = 0
	perk_chain_lvl = 0
	weapon_spd_factor = 1.0

	if active_weapon == 1: # Golge Hanceri
		max_dashes = 3
		weapon_spd_factor = 1.18
	elif active_weapon == 2: # Titan Bicici
		perk_blade_extra = 15.0
		perk_pulse_lvl = 1
		weapon_spd_factor = 0.94
	elif active_weapon == 3: # Yildirim Tirpani
		perk_chain_lvl = 1
		weapon_spd_factor = 1.05
	elif active_weapon == 4: # Bumerang Cakram
		weapon_spd_factor = 1.04

	dashes = max_dashes
	dash_time = 0.0
	recharge_time = 0.0
	safe_time = 1.2
	bullet_time_fuel = 1.0
	ulti_charge = 35.0
	magnet_boost_timer = 0.0

	run_score = 0
	earned_chips = 0
	run_kills = 0
	run_max_combo = 0
	combo_count = 0
	combo_clock = 0.0
	current_wave = 1
	endless_clock = 0.0

	hero_pos = arena_box.get_center()
	hero_vel = Vector2.ZERO
	slash_trail.clear()
	enemies.clear()
	orbs.clear()
	drops.clear()
	sparks.clear()
	slash_lines.clear()
	popups.clear()
	blasts.clear()
	dragging = false
	launch_wave()

func use_second_chance() -> void:
	second_chance_used = true
	hero_hp = mini(hero_max_hp, 2)
	dashes = max_dashes
	safe_time = 2.4
	ulti_charge = 100.0
	orbs.clear()
	emit_shockwave(hero_pos, 290.0, Color(0.2, 1.0, 0.55))
	sweep_dead_enemies()
	play_sound(sfx_ulti, 1.15)
	pulse_haptic(50)
	scene_mode = SCENE_PLAY
	spawn_popup(hero_pos, "SON SANS + TAM ULTI!", Color(0.2, 1.0, 0.55), 26)

func launch_wave() -> void:
	if perk_wave_shield:
		shield_up = true

	if game_mode == MODE_BOSSRUSH:
		pending_spawns = 2 + int(float(current_wave) / 2.0)
		create_boss((current_wave - 1) % 3)
		spawn_popup(arena_box.get_center() + Vector2(0.0, -120.0), "BOSS AVI #" + str(current_wave), Color(1.0, 0.25, 0.4), 34)
	elif game_mode == MODE_ENDLESS:
		pending_spawns = 999999
		spawn_popup(arena_box.get_center() + Vector2(0.0, -100.0), "SONSUZ AKIN BASLADI!", active_neon_color(), 30)
	else:
		if current_wave % 5 == 0:
			pending_spawns = 3 + int(float(current_wave) / 3.0)
			var b_variant: int = (int(float(current_wave) / 5.0) - 1) % 3
			create_boss(b_variant)
			spawn_popup(arena_box.get_center() + Vector2(0.0, -120.0), "BOSS DALGASI!", Color(1.0, 0.24, 0.36), 34)
		else:
			pending_spawns = 5 + current_wave * 2
			spawn_popup(arena_box.get_center() + Vector2(0.0, -90.0), "DALGA " + str(current_wave), active_neon_color(), 30)
	spawn_clock = 0.35

func activate_omega_ulti() -> void:
	if ulti_charge < 100.0 or scene_mode != SCENE_PLAY:
		return
	ulti_charge = 0.0
	stat_ulti_uses += 1
	safe_time = maxf(safe_time, 1.5)
	dashes = max_dashes
	bullet_time_fuel = 1.0
	flash_alpha = 0.82
	freeze_clock = 0.09
	add_shake(24.0)
	pulse_haptic(90)
	play_sound(sfx_ulti, 1.0)

	# Tum dusman mermilerini sil
	for orb in orbs:
		if not orb.friendly:
			emit_sparks(orb.pos, Color(0.0, 0.95, 1.0), 5, 180.0)
	var k_orb: int = orbs.size() - 1
	while k_orb >= 0:
		if not orbs[k_orb].friendly:
			orbs.remove_at(k_orb)
		k_orb -= 1

	# Anime Katana Infaz Cizgileri + Alan Hasari
	var accent: Color = active_neon_color()
	for _s in range(7):
		var fx: SlashLineFX = SlashLineFX.new()
		fx.a_pt = Vector2(arena_box.position.x, randf_range(arena_box.position.y, arena_box.end.y))
		fx.b_pt = Vector2(arena_box.end.x, randf_range(arena_box.position.y, arena_box.end.y))
		fx.col = accent
		slash_lines.append(fx)

	for foe in enemies:
		if foe.dead:
			continue
		var fx2: SlashLineFX = SlashLineFX.new()
		fx2.a_pt = foe.pos + Vector2(-75.0, -75.0)
		fx2.b_pt = foe.pos + Vector2(75.0, 75.0)
		fx2.col = Color.WHITE
		slash_lines.append(fx2)

		var dmg: int = 5 if foe.kind >= 10 else 99
		foe.hp -= dmg
		emit_sparks(foe.pos, accent, 16, 360.0)
		if foe.hp <= 0:
			on_enemy_killed(foe)

	sweep_dead_enemies()
	spawn_popup(arena_box.get_center(), "OMEGA KESIK!", Color.WHITE, 34)
	save_progress()

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		touch_mode = true
		var st: InputEventScreenTouch = event as InputEventScreenTouch
		if st != null:
			if st.pressed:
				pointer_begin(st.position)
			else:
				pointer_end()
	elif event is InputEventScreenDrag:
		touch_mode = true
		var sd: InputEventScreenDrag = event as InputEventScreenDrag
		if sd != null:
			pointer_drag(sd.position)
	elif not touch_mode:
		if event is InputEventMouseButton:
			var mb: InputEventMouseButton = event as InputEventMouseButton
			if mb != null and mb.button_index == MOUSE_BUTTON_LEFT:
				if mb.pressed:
					pointer_begin(mb.position)
				else:
					pointer_end()
		elif event is InputEventMouseMotion:
			var mm: InputEventMouseMotion = event as InputEventMouseMotion
			if mm != null and dragging:
				pointer_drag(mm.position)

func pointer_begin(pt: Vector2) -> void:
	if scene_mode != SCENE_PLAY:
		trigger_ui_at(pt)
		return

	# Duraklat Butonu Kontrolu
	if get_pause_btn_rect().grow(10.0).has_point(pt):
		dragging = false
		play_sound(sfx_tap, 0.95)
		prev_scene_before_settings = SCENE_PLAY
		scene_mode = SCENE_PAUSE
		return

	# Ulti Butonu Kontrolu
	if ulti_charge >= 100.0 and pt.distance_to(get_ulti_btn_center()) <= 54.0:
		dragging = false
		activate_omega_ulti()
		return

	dragging = true
	pull_origin = pt
	pull_now = pt

func pointer_drag(pt: Vector2) -> void:
	if scene_mode == SCENE_PLAY and dragging:
		pull_now = pt

func pointer_end() -> void:
	if scene_mode != SCENE_PLAY or not dragging:
		dragging = false
		return
	dragging = false
	var pull_vec: Vector2 = pull_origin - pull_now
	if pull_vec.length() > 18.0 and dashes > 0:
		tutorial_shown = false
		fire_dash(pull_vec.normalized())

func fire_dash(dir: Vector2) -> void:
	dashes -= 1
	var spd_mult: float = (1.0 + float(lvl_speed) * 0.08) * weapon_spd_factor
	hero_vel = dir * (1580.0 * spd_mult)
	dash_time = 0.24 + float(lvl_speed) * 0.015
	recharge_time = 0.76
	play_sound(sfx_slice, randf_range(0.92, 1.15))
	emit_sparks(hero_pos, active_neon_color(), 11, 270.0)

	# Bumerang Cakram Silahi
	if active_weapon == 4:
		var chakram: EnergyOrb = EnergyOrb.new()
		chakram.pos = hero_pos
		chakram.vel = -dir * 540.0
		chakram.friendly = true
		chakram.pierce = 4
		chakram.return_boomerang = true
		chakram.rad = 16.0
		chakram.life = 1.8
		chakram.col = active_neon_color()
		orbs.append(chakram)

	# Ikiz Golge Karti
	if perk_twin_shadow:
		var ghost_line: SlashLineFX = SlashLineFX.new()
		ghost_line.a_pt = hero_pos - dir * 130.0
		ghost_line.b_pt = hero_pos + dir * 40.0
		ghost_line.col = active_neon_color()
		slash_lines.append(ghost_line)
		for foe in enemies:
			if not foe.dead:
				var gp: Vector2 = Geometry2D.get_closest_point_to_segment(foe.pos, ghost_line.a_pt, ghost_line.b_pt)
				if foe.pos.distance_to(gp) <= (28.0 + foe.rad):
					strike_enemy(foe)

func _process(delta: float) -> void:
	refresh_bounds()
	app_time += delta
	cam_shake = maxf(0.0, cam_shake - delta * 38.0)
	flash_alpha = maxf(0.0, flash_alpha - delta * 2.8)
	if crate_anim_timer > 0.0:
		crate_anim_timer = maxf(0.0, crate_anim_timer - delta)

	if scene_mode == SCENE_PLAY:
		var dt: float = delta
		if freeze_clock > 0.0:
			freeze_clock -= delta
			dt = 0.0
		elif dragging and dashes > 0 and bullet_time_fuel > 0.0:
			if combo_count < 8:
				bullet_time_fuel = maxf(0.0, bullet_time_fuel - delta * 0.42)
			dt = delta * 0.15
		else:
			bullet_time_fuel = minf(1.0, bullet_time_fuel + delta * 0.38)

		if dt > 0.0:
			step_world(dt)

	step_visual_fx(delta)
	queue_redraw()

func step_world(dt: float) -> void:
	var old_pos: Vector2 = hero_pos
	var slicing_before: bool = dash_time > 0.0

	if magnet_boost_timer > 0.0:
		magnet_boost_timer -= dt

	if dash_time > 0.0:
		dash_time -= dt
		if dash_time <= 0.0:
			hero_vel *= 0.22
			if perk_pulse_lvl > 0:
				emit_shockwave(hero_pos, 115.0 + float(perk_pulse_lvl) * 38.0, active_neon_color())
	else:
		hero_vel = hero_vel.lerp(Vector2.ZERO, minf(1.0, dt * 7.5))
		if dashes < max_dashes:
			recharge_time -= dt
			if recharge_time <= 0.0:
				dashes = max_dashes
				recharge_time = 0.76

	if safe_time > 0.0:
		safe_time -= dt

	if combo_count > 0:
		combo_clock -= dt
		if combo_clock <= 0.0:
			combo_count = 0

	hero_pos += hero_vel * dt
	keep_hero_inside()
	step_companion_drone(dt)

	slash_trail.push_front(hero_pos)
	if slash_trail.size() > 16:
		slash_trail.pop_back()

	# Sonsuz Mod Zorluk ve Otomatik Dalga Artisi
	if game_mode == MODE_ENDLESS:
		endless_clock += dt
		if endless_clock >= 16.0:
			endless_clock = 0.0
			current_wave += 1
			if current_wave > high_wave:
				high_wave = current_wave
			advance_quest(2, 1)
			if current_wave % 4 == 0:
				create_boss((int(float(current_wave) / 4.0) - 1) % 3)
				spawn_popup(arena_box.get_center(), "SONSUZ BOSS DALGASI " + str(current_wave) + "!", Color(1.0, 0.25, 0.4), 30)
			else:
				grant_random_endless_perk()

	if pending_spawns > 0 and enemies.size() < 18:
		spawn_clock -= dt
		if spawn_clock <= 0.0:
			create_enemy()
			if game_mode != MODE_ENDLESS:
				pending_spawns -= 1
			var base_iv: float = 1.05 if game_mode == MODE_ENDLESS else 0.94
			spawn_clock = maxf(0.27, base_iv - float(current_wave) * 0.04)

	var slicing_now: bool = slicing_before or dash_time > 0.0
	var blade_reach: float = 30.0 + perk_blade_extra

	for foe in enemies:
		if foe.dead:
			continue
		step_enemy(foe, dt)
		var seg_pt: Vector2 = Geometry2D.get_closest_point_to_segment(foe.pos, old_pos, hero_pos)
		var dist: float = foe.pos.distance_to(seg_pt)
		if slicing_now and dist <= (blade_reach + foe.rad):
			if foe.hurt_cd <= 0.0:
				strike_enemy(foe)
		elif not slicing_now and hero_pos.distance_to(foe.pos) <= (15.5 + foe.rad):
			damage_hero()

	step_projectiles(dt, old_pos, slicing_now, blade_reach)
	sweep_dead_enemies()
	step_field_drops(dt)

	if game_mode != MODE_ENDLESS and pending_spawns <= 0 and enemies.is_empty() and scene_mode == SCENE_PLAY:
		finish_wave()

func grant_random_endless_perk() -> void:
	prepare_perks()
	if not perk_choices.is_empty():
		var auto_p: PerkDef = perk_choices[0]
		apply_perk_effect(auto_p.id)
		spawn_popup(hero_pos + Vector2(0.0, -40.0), "SONSUZ BONUS: " + auto_p.title, auto_p.accent, 24)

func step_companion_drone(dt: float) -> void:
	if active_drone <= 0:
		return
	var rot_spd: float = 5.4 if active_drone == 3 else 2.8
	drone_angle = fmod(drone_angle + dt * rot_spd, TAU)
	var orbit_r: float = 64.0 + (float(lvl_drone_pow) * 3.0 if active_drone == 3 else 0.0)
	var d_pos: Vector2 = hero_pos + Vector2(cos(drone_angle), sin(drone_angle)) * orbit_r

	if active_drone == 1: # Plazma Dronu
		drone_fire_cd -= dt
		var fire_iv: float = maxf(0.32, 0.85 - float(lvl_drone_pow) * 0.09)
		if drone_fire_cd <= 0.0 and not enemies.is_empty():
			var target: EnemyUnit = find_closest_enemy(d_pos, 520.0)
			if target != null:
				var bolt: EnergyOrb = EnergyOrb.new()
				bolt.pos = d_pos
				bolt.vel = (target.pos - d_pos).normalized() * 680.0
				bolt.friendly = true
				bolt.pierce = 1 + int(float(lvl_drone_pow) / 3.0)
				bolt.rad = 7.0
				bolt.col = Color(0.0, 0.95, 1.0)
				orbs.append(bolt)
				drone_fire_cd = fire_iv
	elif active_drone == 2: # Kalkan & Miknatis Dronu
		drone_fire_cd -= dt
		var zap_iv: float = maxf(0.45, 1.15 - float(lvl_drone_pow) * 0.12)
		if drone_fire_cd <= 0.0:
			for i in range(orbs.size()):
				if not orbs[i].friendly and orbs[i].pos.distance_to(hero_pos) < 165.0:
					emit_sparks(orbs[i].pos, Color(1.0, 0.88, 0.25), 8, 200.0)
					orbs.remove_at(i)
					drone_fire_cd = zap_iv
					break
	elif active_drone == 3: # Testere Dronu
		var saw_rad: float = 20.0 + float(lvl_drone_pow) * 2.5
		for foe in enemies:
			if not foe.dead and foe.hurt_cd <= 0.0 and foe.pos.distance_to(d_pos) <= (saw_rad + foe.rad):
				foe.hurt_cd = 0.22
				foe.hp -= 1
				emit_sparks(foe.pos, Color(1.0, 0.25, 0.45), 9, 240.0)
				if foe.hp <= 0:
					on_enemy_killed(foe)

func find_closest_enemy(from_pt: Vector2, max_d: float) -> EnemyUnit:
	var best: EnemyUnit = null
	var best_d: float = max_d
	for foe in enemies:
		if not foe.dead:
			var d: float = foe.pos.distance_to(from_pt)
			if d < best_d:
				best_d = d
				best = foe
	return best

func step_projectiles(dt: float, old_hero: Vector2, slicing_now: bool, blade_reach: float) -> void:
	var b_idx: int = orbs.size() - 1
	while b_idx >= 0:
		var orb: EnergyOrb = orbs[b_idx]
		orb.life -= dt
		if orb.friendly and orb.return_boomerang and orb.life < 1.1:
			var back_dir: Vector2 = (hero_pos - orb.pos).normalized()
			orb.vel = orb.vel.lerp(back_dir * 660.0, minf(1.0, dt * 6.5))

		orb.pos += orb.vel * dt

		if orb.life <= 0.0 or (not orb.return_boomerang and not arena_box.grow(30.0).has_point(orb.pos)):
			orbs.remove_at(b_idx)
		elif orb.friendly:
			var removed: bool = false
			for foe in enemies:
				if not foe.dead and foe.pos.distance_to(orb.pos) <= (orb.rad + foe.rad):
					if not orb.return_boomerang or foe.hurt_cd <= 0.0:
						foe.hurt_cd = 0.14
						foe.hp -= 1
						emit_sparks(orb.pos, orb.col, 8, 220.0)
						if foe.hp <= 0:
							on_enemy_killed(foe)
						orb.pierce -= 1
						if orb.pierce <= 0:
							orbs.remove_at(b_idx)
							removed = true
							break
			if not removed and orb.return_boomerang and orb.life < 0.9 and orb.pos.distance_to(hero_pos) < 26.0:
				orbs.remove_at(b_idx)
		else:
			var near_pt: Vector2 = Geometry2D.get_closest_point_to_segment(orb.pos, old_hero, hero_pos)
			if slicing_now and orb.pos.distance_to(near_pt) <= (blade_reach + 10.0):
				emit_sparks(orb.pos, Color(1.0, 0.42, 0.9), 8, 220.0)
				ulti_charge = minf(100.0, ulti_charge + 4.0 * perk_ulti_fast)
				if perk_orb_bomb:
					emit_shockwave(orb.pos, 98.0, Color(1.0, 0.45, 0.9))
				orbs.remove_at(b_idx)
			elif not slicing_now and orb.pos.distance_to(hero_pos) <= 18.5:
				orbs.remove_at(b_idx)
				damage_hero()
		b_idx -= 1

func step_field_drops(dt: float) -> void:
	var pull_range: float = 215.0
	if active_drone == 2:
		pull_range = 360.0 + float(lvl_drone_pow) * 35.0
	if magnet_boost_timer > 0.0:
		pull_range = 1200.0

	var d_idx: int = drops.size() - 1
	while d_idx >= 0:
		var item: FieldDrop = drops[d_idx]
		var to_hero: Vector2 = hero_pos - item.pos
		var c_dist: float = to_hero.length()
		if c_dist < pull_range:
			item.pos += to_hero.normalized() * (640.0 * dt)
		else:
			item.pos += item.vel * dt
			item.vel = item.vel.lerp(Vector2.ZERO, minf(1.0, dt * 5.0))
		item.life -= dt

		if c_dist < 30.0:
			collect_drop(item)
			drops.remove_at(d_idx)
		elif item.life <= 0.0:
			drops.remove_at(d_idx)
		d_idx -= 1

func collect_drop(item: FieldDrop) -> void:
	if item.kind == 0:
		earned_chips += item.amount
		total_chips += item.amount
		play_sound(sfx_chip, randf_range(0.96, 1.26))
	elif item.kind == 1:
		hero_hp = mini(hero_max_hp, hero_hp + 1)
		play_sound(sfx_crate, 1.2)
		spawn_popup(hero_pos, "+1 CAN!", Color(0.2, 1.0, 0.48), 24)
	elif item.kind == 2:
		magnet_boost_timer = 7.0
		var bonus_c: int = 12 + current_wave * 2
		earned_chips += bonus_c
		total_chips += bonus_c
		play_sound(sfx_crate, 1.35)
		spawn_popup(hero_pos, "MIKNATIS + " + str(bonus_c) + " CIP!", Color(1.0, 0.9, 0.25), 24)
	elif item.kind == 3:
		ulti_charge = minf(100.0, ulti_charge + 45.0)
		play_sound(sfx_crate, 1.1)
		spawn_popup(hero_pos, "+%45 ULTI ENERJISI!", Color(0.8, 0.4, 1.0), 23)

func sweep_dead_enemies() -> void:
	var k: int = enemies.size() - 1
	while k >= 0:
		if enemies[k].dead:
			enemies.remove_at(k)
		k -= 1

func keep_hero_inside() -> void:
	var margin: float = 18.0
	if hero_pos.x < arena_box.position.x + margin:
		hero_pos.x = arena_box.position.x + margin
		hero_vel.x = absf(hero_vel.x)
		emit_sparks(hero_pos, active_neon_color(), 5, 180.0)
	elif hero_pos.x > arena_box.end.x - margin:
		hero_pos.x = arena_box.end.x - margin
		hero_vel.x = -absf(hero_vel.x)
		emit_sparks(hero_pos, active_neon_color(), 5, 180.0)

	if hero_pos.y < arena_box.position.y + margin:
		hero_pos.y = arena_box.position.y + margin
		hero_vel.y = absf(hero_vel.y)
		emit_sparks(hero_pos, active_neon_color(), 5, 180.0)
	elif hero_pos.y > arena_box.end.y - margin:
		hero_pos.y = arena_box.end.y - margin
		hero_vel.y = -absf(hero_vel.y)
		emit_sparks(hero_pos, active_neon_color(), 5, 180.0)

func create_enemy() -> void:
	var foe: EnemyUnit = EnemyUnit.new()
	foe.pos = pick_spawn_point()
	foe.angle = randf() * TAU
	foe.cd = randf_range(0.9, 1.7)
	var dice: float = randf()

	if current_wave >= 6 and dice < 0.12:
		foe.kind = 5 # Sifaci Prizma
		foe.hp = 2
		foe.max_hp = 2
		foe.rad = 22.0
	elif current_wave >= 5 and dice < 0.28:
		foe.kind = 4 # Bolunen Cekirdek
		foe.rad = 24.0
	elif current_wave >= 4 and dice < 0.46:
		foe.kind = 3 # Kamikaze
		foe.rad = 17.5
	elif current_wave >= 3 and dice < 0.66:
		foe.kind = 2 # Zirhli Tank
		foe.hp = 2
		foe.max_hp = 2
		foe.rad = 26.0
	elif current_wave >= 2 and dice < 0.84:
		foe.kind = 1 # Nisanci
		foe.rad = 20.0
	else:
		foe.kind = 0 # Izci
		foe.rad = 20.0
	enemies.append(foe)

func create_boss(variant_idx: int) -> void:
	var boss: EnemyUnit = EnemyUnit.new()
	boss.kind = 10 + (variant_idx % 3)
	boss.pos = Vector2(arena_box.get_center().x, arena_box.position.y + 135.0)
	boss.vel = Vector2(125.0, 84.0)
	boss.hp = 10 + current_wave * 2
	boss.max_hp = boss.hp
	boss.rad = 48.0
	boss.cd = 1.6
	enemies.append(boss)

func pick_spawn_point() -> Vector2:
	for _attempt in range(14):
		var candidate: Vector2 = Vector2(
			randf_range(arena_box.position.x + 42.0, arena_box.end.x - 42.0),
			randf_range(arena_box.position.y + 42.0, arena_box.end.y - 42.0)
		)
		if candidate.distance_to(hero_pos) > 220.0:
			return candidate
	return arena_box.position + Vector2(54.0, 54.0)

func step_enemy(foe: EnemyUnit, dt: float) -> void:
	foe.angle += dt * 2.5
	foe.hurt_cd = maxf(0.0, foe.hurt_cd - dt)
	var diff: Vector2 = hero_pos - foe.pos
	var dir: Vector2 = diff.normalized()
	var pace: float = 1.0 + minf(0.85, float(current_wave) * 0.035)

	if foe.kind == 0 or foe.kind == 4:
		var base_spd: float = 148.0 if foe.kind == 0 else 118.0
		foe.pos += dir * (base_spd * pace * dt)
	elif foe.kind == 6: # Mini Mite
		foe.pos += dir * (215.0 * pace * dt)
	elif foe.kind == 1: # Nisanci
		var dist: float = diff.length()
		if dist > 295.0:
			foe.pos += dir * (112.0 * dt)
		elif dist < 180.0:
			foe.pos -= dir * (95.0 * dt)
		foe.aim_target = hero_pos
		foe.cd -= dt
		if foe.cd <= 0.0:
			var shot: EnergyOrb = EnergyOrb.new()
			shot.pos = foe.pos
			shot.vel = dir * (365.0 * pace)
			orbs.append(shot)
			foe.cd = maxf(1.1, 2.2 - float(current_wave) * 0.05)
	elif foe.kind == 2: # Zirhli
		foe.pos += dir * (96.0 * pace * dt)
	elif foe.kind == 3: # Kamikaze
		foe.cd -= dt
		if foe.cd > 0.38:
			foe.pos += dir * (92.0 * dt)
			foe.aim_target = foe.pos + dir * 260.0
			foe.vel = dir * (500.0 * pace)
		elif foe.cd > -0.35:
			if foe.cd <= 0.0:
				foe.pos += foe.vel * dt
		else:
			foe.cd = 1.55
	elif foe.kind == 5: # Sifaci Prizma
		foe.pos += Vector2(cos(foe.angle * 0.7), sin(foe.angle * 0.7)) * (70.0 * dt)
		foe.cd -= dt
		if foe.cd <= 0.0:
			foe.cd = 3.2
			emit_sparks(foe.pos, Color(0.2, 1.0, 0.5), 10, 180.0)
			for ally in enemies:
				if not ally.dead and ally != foe and ally.hp < ally.max_hp and ally.pos.distance_to(foe.pos) < 220.0:
					ally.hp += 1
	elif foe.kind == 10: # Boss Omega (Mermi Sarmali)
		foe.pos += foe.vel * dt
		bounce_boss(foe)
		foe.cd -= dt
		if foe.cd <= 0.0:
			var ring_shots: int = 8
			for k in range(ring_shots):
				var ang: float = foe.angle + float(k) * (TAU / float(ring_shots))
				var orb: EnergyOrb = EnergyOrb.new()
				orb.pos = foe.pos
				orb.vel = Vector2(cos(ang), sin(ang)) * 305.0
				orbs.append(orb)
			foe.cd = 1.6
	elif foe.kind == 11: # Boss Kizil Cellat (Atilma + Pompali)
		foe.cd -= dt
		if foe.cd > 0.45:
			foe.pos += dir * (105.0 * dt)
			foe.aim_target = foe.pos + dir * 340.0
			foe.vel = dir * 610.0
			foe.phase_flag = 0
		elif foe.cd > -0.40:
			if foe.cd <= 0.0:
				foe.pos += foe.vel * dt
				bounce_boss(foe)
		else:
			for s_i in range(-1, 2):
				var spread_a: float = dir.angle() + float(s_i) * 0.26
				var shot2: EnergyOrb = EnergyOrb.new()
				shot2.pos = foe.pos
				shot2.vel = Vector2(cos(spread_a), sin(spread_a)) * 370.0
				orbs.append(shot2)
			foe.cd = 2.0
	elif foe.kind == 12: # Boss Hidra Matrisi (Minyon + Lazer Halkasi)
		foe.pos += foe.vel * 0.85 * dt
		bounce_boss(foe)
		foe.cd -= dt
		if foe.cd <= 0.0:
			foe.phase_flag = (foe.phase_flag + 1) % 2
			if foe.phase_flag == 0 and enemies.size() < 14:
				for _m in range(2):
					var mite: EnemyUnit = EnemyUnit.new()
					mite.kind = 6
					mite.pos = foe.pos + Vector2(randf_range(-40.0, 40.0), randf_range(-40.0, 40.0))
					mite.rad = 13.0
					enemies.append(mite)
			else:
				for k2 in range(10):
					var ang2: float = float(k2) * (TAU / 10.0)
					var orb2: EnergyOrb = EnergyOrb.new()
					orb2.pos = foe.pos
					orb2.vel = Vector2(cos(ang2), sin(ang2)) * 285.0
					orbs.append(orb2)
			foe.cd = 1.85

	foe.pos.x = clampf(foe.pos.x, arena_box.position.x + 26.0, arena_box.end.x - 26.0)
	foe.pos.y = clampf(foe.pos.y, arena_box.position.y + 26.0, arena_box.end.y - 26.0)

func bounce_boss(foe: EnemyUnit) -> void:
	if foe.pos.x < arena_box.position.x + 60.0 or foe.pos.x > arena_box.end.x - 60.0:
		foe.vel.x = -foe.vel.x
	if foe.pos.y < arena_box.position.y + 60.0 or foe.pos.y > arena_box.end.y - 60.0:
		foe.vel.y = -foe.vel.y

func strike_enemy(foe: EnemyUnit) -> void:
	if foe.dead:
		return
	foe.hp -= 1
	foe.hurt_cd = 0.16
	dashes = max_dashes
	bullet_time_fuel = minf(1.0, bullet_time_fuel + 0.35)
	ulti_charge = minf(100.0, ulti_charge + 6.5 * perk_ulti_fast)

	if foe.hp <= 0:
		on_enemy_killed(foe)
	else:
		var bounce_dir: Vector2 = (hero_pos - foe.pos).normalized()
		if bounce_dir.length() < 0.1:
			bounce_dir = Vector2.UP
		hero_vel = bounce_dir * 540.0
		dash_time = 0.08
		safe_time = maxf(safe_time, 0.28)
		add_shake(9.5)
		freeze_clock = 0.03
		pulse_haptic(20)
		play_sound(sfx_kill, 0.76)
		emit_sparks(foe.pos, Color(1.0, 0.68, 0.16), 14, 300.0)
		if foe.kind == 2:
			spawn_popup(foe.pos, "ZIRH KIRILDI!", Color(1.0, 0.74, 0.22), 20)

func on_enemy_killed(foe: EnemyUnit) -> void:
	if foe.dead:
		return
	foe.dead = true
	var death_pos: Vector2 = foe.pos
	var was_boss: bool = foe.kind >= 10

	# Bolunen Cekirdek Ikiye Ayrilir
	if foe.kind == 4:
		for s_dir in range(-1, 2, 2):
			var mite: EnemyUnit = EnemyUnit.new()
			mite.kind = 6
			mite.pos = death_pos + Vector2(float(s_dir) * 18.0, 0.0)
			mite.rad = 13.0
			mite.hurt_cd = 0.22
			enemies.append(mite)

	run_kills += 1
	stat_total_kills += 1
	if was_boss:
		stat_boss_kills += 1

	combo_count += 1
	combo_clock = 3.0
	if combo_count > run_max_combo:
		run_max_combo = combo_count
	if combo_count > stat_best_combo:
		stat_best_combo = combo_count

	ulti_charge = minf(100.0, ulti_charge + (22.0 if was_boss else 7.5) * perk_ulti_fast)

	# Vampir Kesik Karti
	if perk_vamp_kills > 0:
		vamp_counter += 1
		if vamp_counter >= perk_vamp_kills:
			vamp_counter = 0
			if hero_hp < hero_max_hp:
				hero_hp += 1
				spawn_popup(hero_pos, "VAMPIR +1 CAN!", Color(1.0, 0.28, 0.45), 22)

	var base_pts: int = 320 if was_boss else 25
	run_score += base_pts * maxi(1, combo_count)
	if run_score > high_score:
		high_score = run_score
		new_record_flag = true

	add_shake(19.0 if was_boss else 10.5)
	freeze_clock = 0.065 if was_boss else 0.03
	pulse_haptic(70 if was_boss else 24)

	var sound_pitch: float = 0.95 + minf(float(combo_count) * 0.07, 1.2)
	play_sound(sfx_kill, sound_pitch)
	emit_sparks(death_pos, active_neon_color(), 36 if was_boss else 18, 440.0)

	var mode_mult: float = 1.0
	if game_mode == MODE_ENDLESS:
		mode_mult = 1.5
	elif game_mode == MODE_BOSSRUSH:
		mode_mult = 2.0

	var chip_bonus: float = (1.0 + float(lvl_chip) * 0.25 + (0.5 if combo_count >= 8 else 0.0)) * mode_mult
	var drop_qty: int = 14 if was_boss else (2 if randf() < 0.5 else 1)
	for _c in range(drop_qty):
		var drop: FieldDrop = FieldDrop.new()
		drop.kind = 0
		drop.pos = death_pos
		drop.vel = Vector2(randf_range(-190.0, 190.0), randf_range(-190.0, 190.0))
		drop.amount = maxi(1, roundi(chip_bonus))
		drops.append(drop)

	# Arena Ici OzelGuc Kuresi Dusurme
	var p_roll: float = randf()
	if foe.kind == 5 or was_boss or p_roll < 0.085:
		var bonus_drop: FieldDrop = FieldDrop.new()
		bonus_drop.pos = death_pos
		bonus_drop.vel = Vector2(randf_range(-90.0, 90.0), randf_range(-90.0, 90.0))
		if hero_hp < hero_max_hp and (foe.kind == 5 or p_roll < 0.035):
			bonus_drop.kind = 1 # Can Paketi
		elif p_roll < 0.06:
			bonus_drop.kind = 2 # Miknatis Yildizi
		else:
			bonus_drop.kind = 3 # Ulti Kuresi
		drops.append(bonus_drop)

	if combo_count >= 3:
		spawn_popup(death_pos + Vector2(0.0, -18.0), "x" + str(combo_count) + " KOMBO!", active_neon_color(), 22)

	if perk_chain_lvl > 0:
		zap_nearest_enemy(death_pos)

	advance_quest(0, 1)
	advance_quest(1, combo_count)

func zap_nearest_enemy(origin: Vector2) -> void:
	var best_foe: EnemyUnit = find_closest_enemy(origin, 250.0 + float(perk_chain_lvl) * 48.0)
	if best_foe != null:
		var bolt_line: SlashLineFX = SlashLineFX.new()
		bolt_line.a_pt = origin
		bolt_line.b_pt = best_foe.pos
		bolt_line.col = Color(0.35, 0.96, 1.0)
		slash_lines.append(bolt_line)

		emit_sparks(best_foe.pos, Color(0.4, 0.95, 1.0), 12, 260.0)
		best_foe.hp -= 1
		if best_foe.hp <= 0:
			on_enemy_killed(best_foe)

func emit_shockwave(center: Vector2, max_r: float, wave_col: Color) -> void:
	var bw: BlastWave = BlastWave.new()
	bw.pos = center
	bw.rad = 12.0
	bw.target_rad = max_r
	bw.col = wave_col
	blasts.append(bw)

	for foe in enemies:
		if not foe.dead and foe.pos.distance_to(center) <= (max_r + foe.rad):
			foe.hp -= 1
			if foe.hp <= 0:
				on_enemy_killed(foe)

func damage_hero() -> void:
	if safe_time > 0.0:
		return
	if shield_up:
		shield_up = false
		safe_time = 1.2
		add_shake(14.0)
		pulse_haptic(40)
		play_sound(sfx_hurt, 1.35)
		emit_sparks(hero_pos, Color(0.25, 0.9, 1.0), 22, 360.0)
		spawn_popup(hero_pos, "KALKAN KORUDU!", Color(0.3, 0.92, 1.0), 22)
		return

	hero_hp -= 1
	combo_count = 0
	safe_time = 1.3
	add_shake(21.0)
	freeze_clock = 0.06
	flash_alpha = 0.35
	pulse_haptic(85)
	play_sound(sfx_hurt, 0.9)
	emit_sparks(hero_pos, Color(1.0, 0.2, 0.32), 26, 400.0)

	if hero_hp <= 0:
		if run_score > high_score:
			high_score = run_score
			new_record_flag = true
		if current_wave > high_wave:
			high_wave = current_wave
		save_progress()
		dragging = false
		scene_mode = SCENE_OVER

func finish_wave() -> void:
	advance_quest(2, 1)
	if current_wave > high_wave:
		high_wave = current_wave
	save_progress()
	dragging = false
	prepare_perks()
	scene_mode = SCENE_PERKS

func prepare_perks() -> void:
	var deck: Array[PerkDef] = [
		PerkDef.new("pulse", "SOK DALGASI", "Atilma bitisinde etrafa patlama vurur.", Color(1.0, 0.55, 0.2)),
		PerkDef.new("dash", "EKSTRA ATILMA", "Havada +1 fazladan atilma hakki verir.", Color(0.0, 0.95, 1.0)),
		PerkDef.new("blade", "DEV NEON KILIC", "Kesme alanin kalici olarak genisler.", Color(1.0, 0.25, 0.5)),
		PerkDef.new("shield", "ENERJI KALKANI", "Her dalgada 1 hasari tamamen engeller.", Color(0.3, 0.88, 1.0)),
		PerkDef.new("heal", "TAMIR CEKIRDEGI", "+2 Can yeniler ve Maks. Cani +1 artirir.", Color(0.2, 1.0, 0.5)),
		PerkDef.new("chain", "YILDIRIM ZINCIRI", "Kesilen dusmandan yakindakine elektrik seker.", Color(0.45, 0.95, 1.0)),
		PerkDef.new("bomb", "MERMI PATLATICI", "Kestigin dusman mermileri sok dalgasi yayar.", Color(1.0, 0.4, 0.9)),
		PerkDef.new("vamp", "VAMPIR KESIK", "Her 12 kesikte otomatik +1 Can yeniler.", Color(1.0, 0.2, 0.35)),
		PerkDef.new("twin", "IKIZ GOLGE", "Atilirken arkanda hayalet kesik izi birakir.", Color(0.75, 0.35, 1.0)),
		PerkDef.new("ulti", "OMEGA REAKTORU", "Ulti enerjisi %45 daha hizli dolar.", Color(1.0, 0.88, 0.25))
	]
	deck.shuffle()
	perk_choices.clear()
	for i in range(3):
		perk_choices.append(deck[i])

func apply_perk_effect(perk_id: String) -> void:
	if perk_id == "pulse":
		perk_pulse_lvl += 1
	elif perk_id == "dash":
		max_dashes += 1
	elif perk_id == "blade":
		perk_blade_extra += 10.0
	elif perk_id == "shield":
		perk_wave_shield = true
		shield_up = true
	elif perk_id == "heal":
		hero_max_hp += 1
		hero_hp = mini(hero_max_hp, hero_hp + 2)
	elif perk_id == "chain":
		perk_chain_lvl += 1
	elif perk_id == "bomb":
		perk_orb_bomb = true
	elif perk_id == "vamp":
		perk_vamp_kills = 12 if perk_vamp_kills == 0 else maxi(6, perk_vamp_kills - 3)
	elif perk_id == "twin":
		perk_twin_shadow = true
	elif perk_id == "ulti":
		perk_ulti_fast += 0.45

func select_perk(perk_id: String) -> void:
	play_sound(sfx_tap, 1.15)
	apply_perk_effect(perk_id)
	current_wave += 1
	dashes = max_dashes
	scene_mode = SCENE_PLAY
	launch_wave()

func open_cyber_crate(tier: int) -> void:
	# tier: 0=Gunluk Ucretsiz, 1=Nadir (120), 2=Efsanevi (300)
	if tier == 0:
		if not is_free_crate_ready():
			return
		last_free_crate_day = Time.get_date_string_from_system()
	elif tier == 1:
		if total_chips < 120:
			return
		total_chips -= 120
	else:
		if total_chips < 300:
			return
		total_chips -= 300

	crate_anim_timer = 0.65
	flash_alpha = 0.55
	add_shake(14.0)
	pulse_haptic(55)
	play_sound(sfx_crate, 1.05 if tier < 2 else 1.25)
	emit_sparks(Vector2(screen_size.x * 0.5, screen_size.y * 0.30), Color(1.0, 0.88, 0.25), 36, 420.0)

	var roll: float = randf()
	var item_chance: float = 0.68 if tier == 2 else (0.38 if tier == 1 else 0.28)

	if roll < item_chance:
		# Kilitli Esya Havuzu Topla
		var locked_pool: Array[String] = []
		for w in range(weapon_catalog.size()):
			if not owned_weapons.has(w):
				locked_pool.append("w_" + str(w))
		for d in range(drone_catalog.size()):
			if not owned_drones.has(d):
				locked_pool.append("d_" + str(d))
		for s in range(skin_catalog.size()):
			if not owned_skins.has(s):
				locked_pool.append("s_" + str(s))

		if not locked_pool.is_empty():
			locked_pool.shuffle()
			var pick: String = locked_pool[0]
			if pick.begins_with("w_"):
				var wid: int = int(pick.trim_prefix("w_"))
				owned_weapons.append(wid)
				active_weapon = wid
				crate_banner_title = "YENI SILAH ACILDI!"
				crate_banner_sub = weapon_catalog[wid].title + " artik kusandi!"
				crate_banner_col = Color(0.2, 1.0, 0.65)
			elif pick.begins_with("d_"):
				var did: int = int(pick.trim_prefix("d_"))
				owned_drones.append(did)
				active_drone = did
				crate_banner_title = "YENI SIBER DRON!"
				crate_banner_sub = drone_catalog[did].title + " yaninda savasacak!"
				crate_banner_col = drone_catalog[did].col
			else:
				var sid: int = int(pick.trim_prefix("s_"))
				owned_skins.append(sid)
				active_skin = sid
				crate_banner_title = "YENI NEON KOSTUM!"
				crate_banner_sub = skin_catalog[sid].title + " koleksiyona eklendi!"
				crate_banner_col = skin_catalog[sid].col
			save_progress()
			return

	# Kalici Seviye veya Buyuk Cip Ikramiyesi
	if tier == 2 and lvl_drone_pow < 5 and randf() < 0.45:
		lvl_drone_pow += 1
		crate_banner_title = "DRON CEKIRDEGI GUCLENDI!"
		crate_banner_sub = "Kalici Dron Seviyesi Sv." + str(lvl_drone_pow) + " oldu!"
		crate_banner_col = Color(0.3, 0.95, 1.0)
	else:
		var min_c: int = 80 if tier == 0 else (140 if tier == 1 else 340)
		var max_c: int = 180 if tier == 0 else (290 if tier == 1 else 680)
		var prize: int = randi_range(min_c, max_c)
		total_chips += prize
		crate_banner_title = "SIBER CIP IKRAMIYESI!"
		crate_banner_sub = "Sandiktan tam +" + str(prize) + " Siber Cip cikti!"
		crate_banner_col = Color(1.0, 0.88, 0.22)

	save_progress()

func emit_sparks(origin: Vector2, col: Color, qty: int, top_spd: float) -> void:
	for _i in range(qty):
		var sp: NeonSpark = NeonSpark.new()
		var ang: float = randf() * TAU
		var spd: float = randf_range(65.0, top_spd)
		sp.pos = origin
		sp.vel = Vector2(cos(ang), sin(ang)) * spd
		sp.col = col
		sp.sz = randf_range(3.2, 6.0)
		sp.life = randf_range(0.22, 0.54)
		sp.max_life = 0.54
		sparks.append(sp)

func spawn_popup(origin: Vector2, msg: String, col: Color, font_px: int) -> void:
	var pop: FloatingMsg = FloatingMsg.new()
	pop.pos = origin
	pop.text = msg
	pop.col = col
	pop.fsize = font_px
	popups.append(pop)

func step_visual_fx(dt: float) -> void:
	for idx in range(bg_stars.size()):
		var st_pt: Vector2 = bg_stars[idx]
		st_pt.y += 28.0 * dt
		if st_pt.y > screen_size.y:
			st_pt.y = 0.0
			st_pt.x = randf_range(0.0, screen_size.x)
		bg_stars[idx] = st_pt

	var i: int = sparks.size() - 1
	while i >= 0:
		var sp: NeonSpark = sparks[i]
		sp.pos += sp.vel * dt
		sp.vel = sp.vel.lerp(Vector2.ZERO, minf(1.0, dt * 5.0))
		sp.life -= dt
		if sp.life <= 0.0:
			sparks.remove_at(i)
		i -= 1

	var sl_i: int = slash_lines.size() - 1
	while sl_i >= 0:
		slash_lines[sl_i].life -= dt
		if slash_lines[sl_i].life <= 0.0:
			slash_lines.remove_at(sl_i)
		sl_i -= 1

	var p_i: int = popups.size() - 1
	while p_i >= 0:
		var pop: FloatingMsg = popups[p_i]
		pop.pos.y -= 46.0 * dt
		pop.life -= dt
		if pop.life <= 0.0:
			popups.remove_at(p_i)
		p_i -= 1

	var b_i: int = blasts.size() - 1
	while b_i >= 0:
		var bw: BlastWave = blasts[b_i]
		bw.rad = lerpf(bw.rad, bw.target_rad, minf(1.0, dt * 14.0))
		bw.alpha -= dt * 3.2
		if bw.alpha <= 0.0:
			blasts.remove_at(b_i)
		b_i -= 1

func add_button(rect: Rect2, code: String) -> void:
	var b: ScreenBtn = ScreenBtn.new()
	b.rect = rect
	b.code = code
	buttons.append(b)

func trigger_ui_at(pt: Vector2) -> void:
	for b in buttons:
		if b.rect.has_point(pt):
			run_button_code(b.code)
			return

func run_button_code(code: String) -> void:
	if code == "play":
		play_sound(sfx_tap, 1.0)
		start_new_run()
	elif code == "resume":
		play_sound(sfx_tap, 1.05)
		scene_mode = prev_scene_before_settings
	elif code == "open_settings":
		play_sound(sfx_tap, 1.0)
		prev_scene_before_settings = SCENE_MENU
		scene_mode = SCENE_PAUSE
	elif code == "revive":
		if not second_chance_used:
			use_second_chance()
	elif code == "double_chips":
		if not double_chip_claimed and earned_chips > 0:
			double_chip_claimed = true
			total_chips += earned_chips
			earned_chips *= 2
			play_sound(sfx_crate, 1.25)
			pulse_haptic(40)
			save_progress()
	elif code == "shop":
		play_sound(sfx_tap, 1.0)
		scene_mode = SCENE_SHOP
	elif code == "crate_screen":
		play_sound(sfx_tap, 1.05)
		scene_mode = SCENE_CRATE
	elif code == "achieve_screen":
		play_sound(sfx_tap, 1.05)
		scene_mode = SCENE_ACHIEVE
	elif code == "menu":
		play_sound(sfx_tap, 0.92)
		scene_mode = SCENE_MENU
	elif code.begins_with("mode_"):
		game_mode = clampi(int(code.trim_prefix("mode_")), 0, 2)
		play_sound(sfx_tap, 1.1)
	elif code.begins_with("tab_"):
		shop_tab = clampi(int(code.trim_prefix("tab_")), 0, 2)
		play_sound(sfx_tap, 1.1)
	elif code == "reroll_perks":
		if total_chips >= reroll_cost:
			total_chips -= reroll_cost
			reroll_cost += 25
			prepare_perks()
			play_sound(sfx_crate, 1.15)
			save_progress()
	elif code.begins_with("perk_"):
		var p_idx: int = int(code.trim_prefix("perk_"))
		if p_idx >= 0 and p_idx < perk_choices.size():
			select_perk(perk_choices[p_idx].id)
	elif code == "crate_free":
		open_cyber_crate(0)
	elif code == "crate_rare":
		open_cyber_crate(1)
	elif code == "crate_legend":
		open_cyber_crate(2)
	elif code.begins_with("claim_ach_"):
		var a_idx: int = int(code.trim_prefix("claim_ach_"))
		if a_idx >= 0 and a_idx < achieve_catalog.size():
			var ach: AchieveDef = achieve_catalog[a_idx]
			if not claimed_achieves.has(ach.id) and get_achieve_progress(ach.id) >= ach.goal:
				claimed_achieves.append(ach.id)
				total_chips += ach.reward
				play_sound(sfx_crate, 1.3)
				pulse_haptic(45)
				save_progress()
	elif code == "tog_music":
		opt_music = not opt_music
		sync_music_state()
		play_sound(sfx_tap, 1.0)
		save_progress()
	elif code == "tog_sfx":
		opt_sfx = not opt_sfx
		play_sound(sfx_tap, 1.0)
		save_progress()
	elif code == "tog_haptic":
		opt_haptic = not opt_haptic
		pulse_haptic(30)
		play_sound(sfx_tap, 1.0)
		save_progress()
	elif code == "tog_shake":
		opt_shake = not opt_shake
		play_sound(sfx_tap, 1.0)
		save_progress()
	elif code == "buy_hp":
		var cost_hp: int = (lvl_hp + 1) * 80
		if lvl_hp < 5 and total_chips >= cost_hp:
			total_chips -= cost_hp
			lvl_hp += 1
			play_sound(sfx_chip, 1.2)
			save_progress()
	elif code == "buy_chip":
		var cost_ch: int = (lvl_chip + 1) * 100
		if lvl_chip < 5 and total_chips >= cost_ch:
			total_chips -= cost_ch
			lvl_chip += 1
			play_sound(sfx_chip, 1.2)
			save_progress()
	elif code == "buy_speed":
		var cost_sp: int = (lvl_speed + 1) * 90
		if lvl_speed < 5 and total_chips >= cost_sp:
			total_chips -= cost_sp
			lvl_speed += 1
			play_sound(sfx_chip, 1.2)
			save_progress()
	elif code == "buy_drone_pow":
		var cost_dp: int = (lvl_drone_pow + 1) * 110
		if lvl_drone_pow < 5 and total_chips >= cost_dp:
			total_chips -= cost_dp
			lvl_drone_pow += 1
			play_sound(sfx_chip, 1.25)
			save_progress()
	elif code.begins_with("wpn_"):
		var w_idx: int = int(code.trim_prefix("wpn_"))
		if w_idx >= 0 and w_idx < weapon_catalog.size():
			if owned_weapons.has(w_idx):
				active_weapon = w_idx
				play_sound(sfx_tap, 1.15)
				save_progress()
			elif total_chips >= weapon_catalog[w_idx].cost:
				total_chips -= weapon_catalog[w_idx].cost
				owned_weapons.append(w_idx)
				active_weapon = w_idx
				play_sound(sfx_chip, 1.35)
				save_progress()
	elif code.begins_with("drn_"):
		var d_idx: int = int(code.trim_prefix("drn_"))
		if d_idx >= 0 and d_idx < drone_catalog.size():
			if owned_drones.has(d_idx):
				active_drone = d_idx
				play_sound(sfx_tap, 1.15)
				save_progress()
			elif total_chips >= drone_catalog[d_idx].cost:
				total_chips -= drone_catalog[d_idx].cost
				owned_drones.append(d_idx)
				active_drone = d_idx
				play_sound(sfx_chip, 1.35)
				save_progress()
	elif code.begins_with("skin_"):
		var s_idx: int = int(code.trim_prefix("skin_"))
		if s_idx >= 0 and s_idx < skin_catalog.size():
			if owned_skins.has(s_idx):
				active_skin = s_idx
				play_sound(sfx_tap, 1.15)
				save_progress()
			elif total_chips >= skin_catalog[s_idx].cost:
				total_chips -= skin_catalog[s_idx].cost
				owned_skins.append(s_idx)
				active_skin = s_idx
				play_sound(sfx_chip, 1.35)
				save_progress()

func draw_aim_laser(origin_pt: Vector2, aim_dir: Vector2, col: Color, off: Vector2) -> void:
	var min_x: float = arena_box.position.x + 18.0 + off.x
	var max_x: float = arena_box.end.x - 18.0 + off.x
	var min_y: float = arena_box.position.y + 18.0 + off.y
	var max_y: float = arena_box.end.y - 18.0 + off.y

	var tx: float = 99999.0
	if aim_dir.x > 0.001:
		tx = (max_x - origin_pt.x) / aim_dir.x
	elif aim_dir.x < -0.001:
		tx = (min_x - origin_pt.x) / aim_dir.x

	var ty: float = 99999.0
	if aim_dir.y > 0.001:
		ty = (max_y - origin_pt.y) / aim_dir.y
	elif aim_dir.y < -0.001:
		ty = (min_y - origin_pt.y) / aim_dir.y

	var hit_dist: float = maxf(0.0, minf(tx, ty))
	var max_len: float = 390.0
	var line_col: Color = Color(col.r, col.g, col.b, 0.85)

	if hit_dist < max_len:
		var wall_pt: Vector2 = origin_pt + aim_dir * hit_dist
		draw_line(origin_pt, wall_pt, line_col, 3.2, true)
		draw_circle(wall_pt, 5.5, Color.WHITE)
		var bounce_dir: Vector2 = Vector2(-aim_dir.x, aim_dir.y) if tx < ty else Vector2(aim_dir.x, -aim_dir.y)
		var rem_pt: Vector2 = wall_pt + bounce_dir * (max_len - hit_dist)
		draw_line(wall_pt, rem_pt, Color(col.r, col.g, col.b, 0.45), 2.5, true)
	else:
		draw_line(origin_pt, origin_pt + aim_dir * max_len, line_col, 3.2, true)

func _draw() -> void:
	buttons.clear()
	var font: Font = ThemeDB.fallback_font
	var jitter: Vector2 = Vector2.ZERO
	if cam_shake > 0.2:
		jitter = Vector2(randf_range(-cam_shake, cam_shake), randf_range(-cam_shake, cam_shake))

	# Koyu Siber Uzay ve Izgara
	draw_rect(Rect2(Vector2.ZERO, screen_size), Color(0.02, 0.025, 0.068), true)
	for st_pt in bg_stars:
		draw_circle(st_pt, 1.6, Color(0.45, 0.75, 1.0, 0.35))

	var grid_c: Color = Color(0.1, 0.17, 0.32, 0.32)
	var cell: float = 56.0
	var gx: float = fmod(app_time * 15.0, cell)
	while gx < screen_size.x:
		draw_line(Vector2(gx, 0.0), Vector2(gx, screen_size.y), grid_c, 1.0)
		gx += cell
	var gy: float = fmod(app_time * 15.0, cell)
	while gy < screen_size.y:
		draw_line(Vector2(0.0, gy), Vector2(screen_size.x, gy), grid_c, 1.0)
		gy += cell

	if scene_mode == SCENE_MENU:
		render_menu(font)
		draw_sparks_only(Vector2.ZERO)
		return
	elif scene_mode == SCENE_SHOP:
		render_shop(font)
		return
	elif scene_mode == SCENE_CRATE:
		render_crate_screen(font)
		draw_sparks_only(jitter)
		return
	elif scene_mode == SCENE_ACHIEVE:
		render_achieve_screen(font)
		return
	elif scene_mode == SCENE_PAUSE and prev_scene_before_settings == SCENE_MENU:
		render_menu(font)
		buttons.clear()
		render_pause_modal(font, false)
		return

	# Arena Cizimi
	var a_box: Rect2 = Rect2(arena_box.position + jitter, arena_box.size)
	var accent: Color = active_neon_color()
	var edge_col: Color = accent if combo_count >= 5 else Color(0.18, 0.56, 0.88, 0.88)
	draw_rect(a_box, Color(0.035, 0.045, 0.105, 0.92), true)

	# Agir Cekim Vinyet Cercevesi
	if scene_mode == SCENE_PLAY and dragging and dashes > 0 and bullet_time_fuel > 0.0:
		draw_rect(a_box, Color(accent.r, accent.g, accent.b, 0.18), false, 18.0)

	draw_rect(a_box, Color(edge_col.r, edge_col.g, edge_col.b, 0.25), false, 8.0)
	draw_rect(a_box, edge_col, false, 2.6)

	# Zemin Kombo Filigrani
	if combo_count >= 2:
		var wm_col: Color = Color(accent.r, accent.g, accent.b, 0.11)
		draw_string(font, Vector2(0.0, arena_box.get_center().y + 38.0), "x" + str(combo_count), HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 128, wm_col)

	# Ilk Baslangic Parmak Ipucu
	if scene_mode == SCENE_PLAY and tutorial_shown:
		var tut_a: float = 0.55 + sin(app_time * 5.0) * 0.35
		draw_string(font, Vector2(0.0, arena_box.get_center().y + 135.0), "PARMAGINI GERI CEK, NISAN AL VE BIRAK!", HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 20, Color(1.0, 1.0, 1.0, tut_a))

	for bw in blasts:
		var wc: Color = bw.col
		wc.a = clampf(bw.alpha, 0.0, 1.0)
		draw_arc(bw.pos + jitter, bw.rad, 0.0, TAU, 40, wc, 4.2, true)

	for sl in slash_lines:
		var sl_ratio: float = clampf(sl.life / sl.max_life, 0.0, 1.0)
		var sl_c: Color = sl.col
		sl_c.a = sl_ratio
		draw_line(sl.a_pt + jitter, sl.b_pt + jitter, sl_c, 6.0 * sl_ratio + 1.5, true)

	for item in drops:
		render_field_drop(item, jitter)

	for orb in orbs:
		var op: Vector2 = orb.pos + jitter
		if orb.friendly and orb.return_boomerang:
			draw_arc(op, orb.rad, app_time * 14.0, app_time * 14.0 + PI * 1.5, 18, orb.col, 4.0, true)
			draw_circle(op, 6.0, Color.WHITE)
		else:
			draw_circle(op, orb.rad * 1.9, Color(orb.col.r, orb.col.g, orb.col.b, 0.32))
			draw_circle(op, orb.rad, orb.col if orb.friendly else Color(1.0, 0.55, 0.88))

	for foe in enemies:
		if not foe.dead:
			render_enemy(foe, jitter)

	# Kilic Izi ve Kahraman
	for idx in range(slash_trail.size()):
		var ratio: float = 1.0 - float(idx) / float(slash_trail.size())
		var tc: Color = Color(accent.r, accent.g, accent.b, ratio * 0.46)
		draw_circle(slash_trail[idx] + jitter, (16.5 + perk_blade_extra * 0.3) * ratio, tc)

	var h_draw: Vector2 = hero_pos + jitter
	if safe_time <= 0.0 or int(app_time * 20.0) % 2 == 0:
		draw_circle(h_draw, 28.0 + perk_blade_extra * 0.4, Color(accent.r, accent.g, accent.b, 0.25))
		draw_circle(h_draw, 15.0, accent)
		draw_circle(h_draw, 7.5, Color.WHITE)
		if shield_up:
			draw_arc(h_draw, 26.0, 0.0, TAU, 32, Color(0.28, 0.92, 1.0, 0.94), 3.0, true)

	# Yardimci Dron Cizimi
	if active_drone > 0:
		var orbit_r: float = 64.0 + (float(lvl_drone_pow) * 3.0 if active_drone == 3 else 0.0)
		var dr_pt: Vector2 = h_draw + Vector2(cos(drone_angle), sin(drone_angle)) * orbit_r
		var dr_col: Color = drone_catalog[active_drone].col
		draw_circle(dr_pt, 16.0 if active_drone == 3 else 11.0, Color(dr_col.r, dr_col.g, dr_col.b, 0.3))
		draw_circle(dr_pt, 8.0 if active_drone == 3 else 6.0, dr_col)
		draw_circle(dr_pt, 3.0, Color.WHITE)

	for d_i in range(max_dashes):
		var pip_ang: float = app_time * 3.2 + float(d_i) * (TAU / float(max_dashes))
		var pip_pt: Vector2 = h_draw + Vector2(cos(pip_ang), sin(pip_ang)) * 34.0
		var ready_col: Color = accent if d_i < dashes else Color(0.3, 0.35, 0.45, 0.45)
		draw_circle(pip_pt, 4.5, ready_col)

	if scene_mode == SCENE_PLAY and dragging and dashes > 0:
		var pull_v: Vector2 = pull_origin - pull_now
		if pull_v.length() > 18.0:
			draw_aim_laser(h_draw, pull_v.normalized(), accent, jitter)
			draw_circle(pull_origin, 24.0, Color(1.0, 1.0, 1.0, 0.16))
			draw_line(pull_origin, pull_now, Color(1.0, 1.0, 1.0, 0.4), 2.5)

	draw_sparks_only(jitter)

	for pop in popups:
		var pc: Color = pop.col
		pc.a = clampf(pop.life, 0.0, 1.0)
		var pp: Vector2 = pop.pos + jitter
		draw_string(font, Vector2(pp.x - 200.0, pp.y), pop.text, HORIZONTAL_ALIGNMENT_CENTER, 400.0, pop.fsize, pc)

	render_hud(font)

	if flash_alpha > 0.01:
		draw_rect(Rect2(Vector2.ZERO, screen_size), Color(1.0, 1.0, 1.0, flash_alpha), true)

	if scene_mode == SCENE_PERKS:
		render_perks_modal(font)
	elif scene_mode == SCENE_PAUSE:
		render_pause_modal(font, true)
	elif scene_mode == SCENE_OVER:
		render_gameover_modal(font)

func draw_sparks_only(off: Vector2) -> void:
	for sp in sparks:
		var sp_a: float = clampf(sp.life / sp.max_life, 0.0, 1.0)
		var sp_c: Color = sp.col
		sp_c.a = sp_a
		draw_circle(sp.pos + off, sp.sz * sp_a + 1.2, sp_c)

func render_field_drop(item: FieldDrop, off: Vector2) -> void:
	var dp: Vector2 = item.pos + off
	if item.kind == 0:
		draw_circle(dp, 10.5, Color(1.0, 0.86, 0.15, 0.28))
		draw_circle(dp, 5.5, Color(1.0, 0.94, 0.35))
	elif item.kind == 1: # Can Paketi
		draw_circle(dp, 15.0, Color(0.2, 1.0, 0.48, 0.3))
		draw_circle(dp, 9.5, Color(0.15, 0.95, 0.45))
		draw_line(dp + Vector2(-5.0, 0.0), dp + Vector2(5.0, 0.0), Color.WHITE, 2.6)
		draw_line(dp + Vector2(0.0, -5.0), dp + Vector2(0.0, 5.0), Color.WHITE, 2.6)
	elif item.kind == 2: # Miknatis Yildizi
		draw_circle(dp, 16.0, Color(1.0, 0.88, 0.2, 0.32))
		draw_arc(dp, 10.0, 0.0, TAU, 16, Color(1.0, 0.92, 0.25), 3.0, true)
		draw_circle(dp, 4.5, Color.WHITE)
	elif item.kind == 3: # Ulti Kuresi
		draw_circle(dp, 16.0, Color(0.78, 0.3, 1.0, 0.32))
		draw_circle(dp, 9.5, Color(0.85, 0.4, 1.0))
		draw_circle(dp, 4.0, Color.WHITE)

func render_enemy(foe: EnemyUnit, off: Vector2) -> void:
	var pt: Vector2 = foe.pos + off
	var col: Color = Color(1.0, 0.2, 0.36)
	var sides: int = 3

	if foe.kind == 1:
		col = Color(0.82, 0.26, 1.0)
		sides = 4
		if foe.cd < 0.35:
			draw_line(pt, foe.aim_target + off, Color(1.0, 0.3, 0.85, 0.35), 1.6)
	elif foe.kind == 2:
		col = Color(1.0, 0.58, 0.12)
		sides = 6
	elif foe.kind == 3:
		var blink: bool = foe.cd < 0.38 and foe.cd > 0.0
		col = Color.WHITE if blink else Color(1.0, 0.92, 0.2)
		sides = 3
		if blink:
			draw_line(pt, foe.aim_target + off, Color(1.0, 0.92, 0.2, 0.45), 2.2)
	elif foe.kind == 4:
		col = Color(0.15, 0.95, 0.78)
		sides = 5
	elif foe.kind == 5:
		col = Color(0.25, 1.0, 0.45)
		sides = 4
	elif foe.kind == 6:
		col = Color(0.2, 1.0, 0.88)
		sides = 3
	elif foe.kind == 10:
		col = Color(1.0, 0.12, 0.44)
		sides = 8
	elif foe.kind == 11:
		var b_blink: bool = foe.cd < 0.45 and foe.cd > 0.0
		col = Color.WHITE if b_blink else Color(1.0, 0.26, 0.12)
		sides = 6
		if b_blink:
			draw_line(pt, foe.aim_target + off, Color(1.0, 0.25, 0.2, 0.55), 4.0)
	elif foe.kind == 12:
		col = Color(0.72, 0.2, 1.0)
		sides = 9

	draw_circle(pt, foe.rad * 1.35, Color(col.r, col.g, col.b, 0.22))
	var poly: PackedVector2Array = PackedVector2Array()
	for i in range(sides):
		var a: float = foe.angle + float(i) * (TAU / float(sides))
		poly.append(pt + Vector2(cos(a), sin(a)) * foe.rad)
	draw_colored_polygon(poly, col)
	draw_circle(pt, foe.rad * 0.34, Color.WHITE)

	if foe.kind == 2 and foe.hp > 1:
		draw_arc(pt, foe.rad + 6.0, 0.0, TAU, 24, Color(1.0, 0.82, 0.3, 0.9), 3.0, true)

func render_hud(font: Font) -> void:
	var mode_tag: String = "DALGA " + str(current_wave)
	if game_mode == MODE_ENDLESS:
		mode_tag = "SONSUZ Sv." + str(current_wave)
	elif game_mode == MODE_BOSSRUSH:
		mode_tag = "BOSS #" + str(current_wave)

	draw_string(font, Vector2(24.0, 46.0), mode_tag, HORIZONTAL_ALIGNMENT_LEFT, 240.0, 25, Color.WHITE)
	draw_string(font, Vector2(24.0, 78.0), "SKOR: " + str(run_score), HORIZONTAL_ALIGNMENT_LEFT, 260.0, 19, Color(0.72, 0.86, 1.0))
	draw_string(font, Vector2(screen_size.x - 285.0, 46.0), "CIP: " + str(total_chips), HORIZONTAL_ALIGNMENT_RIGHT, 195.0, 22, Color(1.0, 0.88, 0.25))
	draw_string(font, Vector2(0.0, 148.0), get_quest_text(), HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 16, Color(0.75, 0.95, 0.82))

	# Duraklat Butonu
	var p_rect: Rect2 = get_pause_btn_rect()
	draw_rect(p_rect, Color(0.1, 0.16, 0.28, 0.9), true)
	draw_rect(p_rect, Color(0.4, 0.75, 1.0), false, 2.0)
	draw_string(font, Vector2(p_rect.position.x, p_rect.position.y + 30.0), "II", HORIZONTAL_ALIGNMENT_CENTER, p_rect.size.x, 22, Color.WHITE)

	for h in range(hero_max_hp):
		var hx: float = 32.0 + float(h) * 24.0
		var hc: Color = Color(1.0, 0.22, 0.38) if h < hero_hp else Color(0.25, 0.26, 0.34)
		draw_circle(Vector2(hx, 108.0), 8.2, hc)

	var bar_w: float = 148.0
	var bar_box: Rect2 = Rect2(screen_size.x - bar_w - 24.0, 100.0, bar_w, 12.0)
	draw_rect(bar_box, Color(0.15, 0.2, 0.3), true)
	draw_rect(Rect2(bar_box.position, Vector2(bar_w * bullet_time_fuel, 12.0)), active_neon_color(), true)

	if combo_count >= 2:
		var tag: String = ("OVERDRIVE x" if combo_count >= 8 else "KOMBO x") + str(combo_count)
		draw_string(font, Vector2(0.0, 78.0), tag, HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 24, active_neon_color())

	# Boss Can Cubugu
	for foe in enemies:
		if not foe.dead and foe.kind >= 10:
			var hp_ratio: float = float(foe.hp) / float(maxi(1, foe.max_hp))
			var boss_bar: Rect2 = Rect2(screen_size.x * 0.18, 174.0, screen_size.x * 0.64, 14.0)
			draw_rect(boss_bar, Color(0.2, 0.05, 0.1, 0.88), true)
			draw_rect(Rect2(boss_bar.position, Vector2(boss_bar.size.x * hp_ratio, 14.0)), Color(1.0, 0.18, 0.44), true)
			break

	# Omega Ulti Dairesel Butonu
	var u_pt: Vector2 = get_ulti_btn_center()
	var u_ready: bool = ulti_charge >= 100.0
	var u_col: Color = active_neon_color() if u_ready else Color(0.35, 0.55, 0.8)
	var pulse_r: float = 44.0 + (sin(app_time * 8.0) * 4.0 if u_ready else 0.0)
	draw_circle(u_pt, pulse_r, Color(0.05, 0.08, 0.16, 0.88))
	draw_arc(u_pt, pulse_r, -PI * 0.5, -PI * 0.5 + TAU * (ulti_charge / 100.0), 32, u_col, 5.0, true)
	var u_lbl: String = "ULTI!" if u_ready else "%" + str(int(ulti_charge))
	draw_string(font, Vector2(u_pt.x - 45.0, u_pt.y + 7.0), u_lbl, HORIZONTAL_ALIGNMENT_CENTER, 90.0, 18 if u_ready else 16, Color.WHITE if u_ready else Color(0.75, 0.85, 1.0))

func draw_btn_card(font: Font, rect: Rect2, caption: String, col: Color, code: String, fsize: int = 21) -> void:
	draw_rect(rect, Color(col.r * 0.18, col.g * 0.18, col.b * 0.25, 0.94), true)
	draw_rect(rect, col, false, 2.4)
	draw_string(font, Vector2(rect.position.x, rect.position.y + rect.size.y * 0.64), caption, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, fsize, Color.WHITE)
	add_button(rect, code)

func render_menu(font: Font) -> void:
	var accent: Color = active_neon_color()
	draw_string(font, Vector2(24.0, 44.0), "RUTBE: " + get_rank_title(), HORIZONTAL_ALIGNMENT_LEFT, 360.0, 18, accent)
	draw_string(font, Vector2(screen_size.x - 260.0, 44.0), "CIP: " + str(total_chips), HORIZONTAL_ALIGNMENT_RIGHT, 236.0, 22, Color(1.0, 0.88, 0.25))

	var beat: float = sin(app_time * 3.6) * 6.0
	var center_pt: Vector2 = Vector2(screen_size.x * 0.5, screen_size.y * 0.18)
	draw_circle(center_pt, 68.0 + beat, Color(accent.r, accent.g, accent.b, 0.18))
	draw_arc(center_pt, 50.0, app_time * 1.5, app_time * 1.5 + PI * 1.4, 28, accent, 3.5, true)
	draw_circle(center_pt, 26.0, accent)
	draw_circle(center_pt, 11.0, Color.WHITE)

	if active_drone > 0:
		var md_pt: Vector2 = center_pt + Vector2(cos(app_time * 3.0), sin(app_time * 3.0)) * 58.0
		draw_circle(md_pt, 7.0, drone_catalog[active_drone].col)

	draw_string(font, Vector2(0.0, screen_size.y * 0.30), "NEON KESIK", HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 52, Color.WHITE)
	draw_string(font, Vector2(0.0, screen_size.y * 0.34), "ULTIMATE OVERDRIVE v3.0", HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 18, accent)

	var loadout: String = weapon_catalog[active_weapon].title + "  |  " + drone_catalog[active_drone].title
	draw_string(font, Vector2(0.0, screen_size.y * 0.39), loadout, HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 17, Color(0.75, 0.96, 0.85))
	draw_string(font, Vector2(0.0, screen_size.y * 0.43), get_quest_text(), HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 17, Color(1.0, 0.9, 0.35))
	draw_string(font, Vector2(0.0, screen_size.y * 0.47), "REKOR: " + str(high_score) + "   |   EN IYI DALGA: " + str(high_wave), HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 19, Color(0.78, 0.86, 1.0))

	# Oyun Modu Secici (3 Sekme)
	var full_w: float = minf(560.0, screen_size.x - 48.0)
	var start_x: float = (screen_size.x - full_w) * 0.5
	var tab_w: float = (full_w - 16.0) / 3.0
	var mode_names: Array[String] = ["NORMAL", "SONSUZ", "BOSS AVI"]
	for m in range(3):
		var m_col: Color = accent if game_mode == m else Color(0.35, 0.45, 0.62)
		var m_rect: Rect2 = Rect2(start_x + float(m) * (tab_w + 8.0), screen_size.y * 0.50, tab_w, 48.0)
		draw_btn_card(font, m_rect, mode_names[m], m_col, "mode_" + str(m), 18)

	# Ana Oyun ve Alt Sistem Butonlari
	draw_btn_card(font, Rect2(start_x, screen_size.y * 0.56, full_w, 72.0), "HEMEN SAVASA GIR", accent, "play", 26)

	var half_w: float = (full_w - 12.0) * 0.5
	draw_btn_card(font, Rect2(start_x, screen_size.y * 0.64, half_w, 60.0), "CEPHANELIK", Color(1.0, 0.78, 0.2), "shop", 20)

	var crate_lbl: String = "SANDIK [BEDAVA!]" if is_free_crate_ready() else "SIBER SANDIK"
	var crate_col: Color = Color(0.2, 1.0, 0.55) if is_free_crate_ready() else Color(0.85, 0.4, 1.0)
	draw_btn_card(font, Rect2(start_x + half_w + 12.0, screen_size.y * 0.64, half_w, 60.0), crate_lbl, crate_col, "crate_screen", 19)

	var ready_ach: int = count_claimable_achieves()
	var ach_lbl: String = "BASARIM [" + str(ready_ach) + "!]" if ready_ach > 0 else "BASARIMLAR"
	var ach_col: Color = Color(1.0, 0.88, 0.2) if ready_ach > 0 else Color(0.35, 0.82, 1.0)
	draw_btn_card(font, Rect2(start_x, screen_size.y * 0.71, half_w, 56.0), ach_lbl, ach_col, "achieve_screen", 19)
	draw_btn_card(font, Rect2(start_x + half_w + 12.0, screen_size.y * 0.71, half_w, 56.0), "AYARLAR & SES", Color(0.6, 0.72, 0.9), "open_settings", 19)

func render_shop(font: Font) -> void:
	draw_string(font, Vector2(0.0, 52.0), "SIBER CEPHANELIK", HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 34, Color.WHITE)
	draw_string(font, Vector2(0.0, 84.0), "MEVCUT CIP: " + str(total_chips), HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 22, Color(1.0, 0.88, 0.25))

	var bw: float = minf(620.0, screen_size.x - 44.0)
	var bx: float = (screen_size.x - bw) * 0.5

	# 3 Market Sekmesi
	var tw: float = (bw - 16.0) / 3.0
	var t_titles: Array[String] = ["GUC & SILAH", "SIBER DRON", "KOSTUMLER"]
	for t in range(3):
		var tc: Color = active_neon_color() if shop_tab == t else Color(0.38, 0.46, 0.62)
		draw_btn_card(font, Rect2(bx + float(t) * (tw + 8.0), 104.0, tw, 48.0), t_titles[t], tc, "tab_" + str(t), 18)

	if shop_tab == 0:
		var hp_txt: String = "MAKS. CAN [Sv." + str(lvl_hp) + "/5] - " + ("MAKS" if lvl_hp >= 5 else str((lvl_hp + 1) * 80) + " Cip")
		draw_btn_card(font, Rect2(bx, 170.0, bw, 50.0), hp_txt, Color(1.0, 0.28, 0.45), "buy_hp", 19)

		var ch_txt: String = "CIP CARPANI [Sv." + str(lvl_chip) + "/5] - " + ("MAKS" if lvl_chip >= 5 else str((lvl_chip + 1) * 100) + " Cip")
		draw_btn_card(font, Rect2(bx, 228.0, bw, 50.0), ch_txt, Color(1.0, 0.82, 0.2), "buy_chip", 19)

		var sp_txt: String = "ATILMA HIZI [Sv." + str(lvl_speed) + "/5] - " + ("MAKS" if lvl_speed >= 5 else str((lvl_speed + 1) * 90) + " Cip")
		draw_btn_card(font, Rect2(bx, 286.0, bw, 50.0), sp_txt, Color(0.2, 0.9, 1.0), "buy_speed", 19)

		draw_string(font, Vector2(0.0, 372.0), "SILAH SINIFLARI", HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 22, Color(0.75, 1.0, 0.86))
		for w in range(weapon_catalog.size()):
			var wp: WeaponDef = weapon_catalog[w]
			var wy: float = 388.0 + float(w) * 76.0
			var w_tag: String = " [KUSANILDI]" if active_weapon == w else (" [ACIK]" if owned_weapons.has(w) else " - " + str(wp.cost) + " Cip")
			var w_col: Color = Color(0.2, 1.0, 0.65) if active_weapon == w else Color(0.4, 0.76, 0.94)
			var w_box: Rect2 = Rect2(bx, wy, bw, 66.0)
			draw_rect(w_box, Color(w_col.r * 0.16, w_col.g * 0.18, w_col.b * 0.24, 0.94), true)
			draw_rect(w_box, w_col, false, 2.3)
			draw_string(font, Vector2(bx, wy + 27.0), wp.title + w_tag, HORIZONTAL_ALIGNMENT_CENTER, bw, 20, Color.WHITE)
			draw_string(font, Vector2(bx, wy + 52.0), wp.sub, HORIZONTAL_ALIGNMENT_CENTER, bw, 16, Color(0.75, 0.88, 1.0))
			add_button(w_box, "wpn_" + str(w))

	elif shop_tab == 1:
		var dp_txt: String = "DRON GUCU [Sv." + str(lvl_drone_pow) + "/5] - " + ("MAKS" if lvl_drone_pow >= 5 else str((lvl_drone_pow + 1) * 110) + " Cip")
		draw_btn_card(font, Rect2(bx, 176.0, bw, 56.0), dp_txt, Color(0.25, 0.95, 1.0), "buy_drone_pow", 20)

		draw_string(font, Vector2(0.0, 272.0), "YARDIMCI SIBER DRONLAR", HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 22, Color(0.8, 0.95, 1.0))
		for d in range(drone_catalog.size()):
			var dr: DroneDef = drone_catalog[d]
			var dy: float = 294.0 + float(d) * 92.0
			var d_tag: String = " [AKTIF]" if active_drone == d else (" [ACIK]" if owned_drones.has(d) else " - " + str(dr.cost) + " Cip")
			var d_box: Rect2 = Rect2(bx, dy, bw, 78.0)
			draw_rect(d_box, Color(dr.col.r * 0.16, dr.col.g * 0.16, dr.col.b * 0.22, 0.94), true)
			draw_rect(d_box, dr.col, false, 2.4)
			draw_string(font, Vector2(bx, dy + 32.0), dr.title + d_tag, HORIZONTAL_ALIGNMENT_CENTER, bw, 21, Color.WHITE)
			draw_string(font, Vector2(bx, dy + 60.0), dr.sub, HORIZONTAL_ALIGNMENT_CENTER, bw, 17, Color(0.8, 0.88, 1.0))
			add_button(d_box, "drn_" + str(d))

	else:
		draw_string(font, Vector2(0.0, 192.0), "NEON KOSTUM & KILIC IZLERI", HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 22, Color(0.9, 0.92, 1.0))
		for s in range(skin_catalog.size()):
			var sk: SkinDef = skin_catalog[s]
			var sy: float = 214.0 + float(s) * 74.0
			var s_tag: String = " [SECILI]" if active_skin == s else (" [ACIK]" if owned_skins.has(s) else " - " + str(sk.cost) + " Cip")
			var s_col: Color = Color.from_hsv(fmod(app_time * 1.4, 1.0), 0.85, 1.0) if sk.rainbow else sk.col
			draw_btn_card(font, Rect2(bx, sy, bw, 60.0), sk.title + s_tag, s_col, "skin_" + str(s), 20)

	draw_btn_card(font, Rect2(bx, screen_size.y - 86.0, bw, 58.0), "ANA MENUYE DON", Color(0.6, 0.7, 0.9), "menu", 22)

func render_crate_screen(font: Font) -> void:
	draw_string(font, Vector2(0.0, 56.0), "SIBER SANDIK MERKEZI", HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 34, Color.WHITE)
	draw_string(font, Vector2(0.0, 90.0), "MEVCUT CIP: " + str(total_chips), HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 22, Color(1.0, 0.88, 0.25))

	var center_pt: Vector2 = Vector2(screen_size.x * 0.5, screen_size.y * 0.26)
	var wobble: float = sin(app_time * 32.0) * 10.0 if crate_anim_timer > 0.0 else sin(app_time * 3.0) * 5.0
	var hex_r: float = 76.0 + wobble * 0.4
	var hex_pts: PackedVector2Array = PackedVector2Array()
	for i in range(6):
		var a: float = app_time * 0.8 + float(i) * (TAU / 6.0)
		hex_pts.append(center_pt + Vector2(wobble, 0.0) + Vector2(cos(a), sin(a)) * hex_r)
	draw_colored_polygon(hex_pts, Color(crate_banner_col.r * 0.28, crate_banner_col.g * 0.28, crate_banner_col.b * 0.36, 0.95))
	draw_arc(center_pt + Vector2(wobble, 0.0), hex_r + 12.0, 0.0, TAU, 36, crate_banner_col, 3.5, true)
	draw_circle(center_pt + Vector2(wobble, 0.0), 22.0, Color.WHITE)

	var bw: float = minf(580.0, screen_size.x - 48.0)
	var bx: float = (screen_size.x - bw) * 0.5
	var banner_r: Rect2 = Rect2(bx, screen_size.y * 0.38, bw, 108.0)
	draw_rect(banner_r, Color(0.05, 0.08, 0.16, 0.95), true)
	draw_rect(banner_r, crate_banner_col, false, 2.5)
	draw_string(font, Vector2(bx, banner_r.position.y + 42.0), crate_banner_title, HORIZONTAL_ALIGNMENT_CENTER, bw, 25, crate_banner_col)
	draw_string(font, Vector2(bx, banner_r.position.y + 80.0), crate_banner_sub, HORIZONTAL_ALIGNMENT_CENTER, bw, 18, Color(0.88, 0.92, 1.0))

	var free_ok: bool = is_free_crate_ready()
	var free_txt: String = "GUNLUK UCRETSIZ SANDIK AC!" if free_ok else "GUNLUK SANDIK ALINDI (YARIN TEKRAR)"
	draw_btn_card(font, Rect2(bx, screen_size.y * 0.51, bw, 64.0), free_txt, Color(0.2, 1.0, 0.55) if free_ok else Color(0.35, 0.4, 0.5), "crate_free", 20)
	draw_btn_card(font, Rect2(bx, screen_size.y * 0.59, bw, 64.0), "NADIR SIBER SANDIK - 120 Cip", Color(0.0, 0.9, 1.0), "crate_rare", 21)
	draw_btn_card(font, Rect2(bx, screen_size.y * 0.67, bw, 68.0), "EFSANEVI OMEGA SANDIK - 300 Cip", Color(1.0, 0.78, 0.18), "crate_legend", 21)

	draw_btn_card(font, Rect2(bx, screen_size.y - 86.0, bw, 58.0), "ANA MENUYE DON", Color(0.6, 0.7, 0.9), "menu", 22)

func render_achieve_screen(font: Font) -> void:
	draw_string(font, Vector2(0.0, 52.0), "BASARIMLAR & ODULLER", HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 32, Color.WHITE)
	draw_string(font, Vector2(0.0, 84.0), "TOPLAM KESIK: " + str(stat_total_kills) + "  |  EN IYI KOMBO: x" + str(stat_best_combo), HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 18, Color(0.75, 0.88, 1.0))

	var bw: float = minf(620.0, screen_size.x - 44.0)
	var bx: float = (screen_size.x - bw) * 0.5

	for i in range(achieve_catalog.size()):
		var ach: AchieveDef = achieve_catalog[i]
		var prog: int = get_achieve_progress(ach.id)
		var done: bool = prog >= ach.goal
		var claimed: bool = claimed_achieves.has(ach.id)

		var ay: float = 104.0 + float(i) * 102.0
		var box: Rect2 = Rect2(bx, ay, bw, 90.0)
		var col: Color = Color(0.35, 0.45, 0.58)
		if claimed:
			col = Color(0.2, 0.75, 0.5)
		elif done:
			col = Color(1.0, 0.86, 0.2)

		draw_rect(box, Color(0.05, 0.08, 0.16, 0.94), true)
		draw_rect(box, col, false, 2.2)
		draw_string(font, Vector2(bx + 16.0, ay + 28.0), ach.title + " (+" + str(ach.reward) + " Cip)", HORIZONTAL_ALIGNMENT_LEFT, bw - 190.0, 20, Color.WHITE)
		draw_string(font, Vector2(bx + 16.0, ay + 54.0), ach.desc, HORIZONTAL_ALIGNMENT_LEFT, bw - 190.0, 16, Color(0.75, 0.85, 1.0))

		var p_ratio: float = clampf(float(prog) / float(maxi(1, ach.goal)), 0.0, 1.0)
		var bar_r: Rect2 = Rect2(bx + 16.0, ay + 68.0, bw - 210.0, 10.0)
		draw_rect(bar_r, Color(0.15, 0.2, 0.3), true)
		draw_rect(Rect2(bar_r.position, Vector2(bar_r.size.x * p_ratio, 10.0)), col, true)

		var btn_r: Rect2 = Rect2(bx + bw - 172.0, ay + 20.0, 156.0, 50.0)
		if claimed:
			draw_string(font, Vector2(btn_r.position.x, btn_r.position.y + 32.0), "ALINDI", HORIZONTAL_ALIGNMENT_CENTER, btn_r.size.x, 19, Color(0.3, 1.0, 0.6))
		elif done:
			draw_btn_card(font, btn_r, "ODULU AL!", Color(1.0, 0.85, 0.2), "claim_ach_" + str(i), 18)
		else:
			draw_string(font, Vector2(btn_r.position.x, btn_r.position.y + 32.0), str(mini(prog, ach.goal)) + "/" + str(ach.goal), HORIZONTAL_ALIGNMENT_CENTER, btn_r.size.x, 18, Color(0.65, 0.75, 0.9))

	draw_btn_card(font, Rect2(bx, screen_size.y - 80.0, bw, 56.0), "ANA MENUYE DON", Color(0.6, 0.7, 0.9), "menu", 21)

func render_pause_modal(font: Font, in_match: bool) -> void:
	draw_rect(Rect2(Vector2.ZERO, screen_size), Color(0.01, 0.02, 0.05, 0.88), true)
	var title_str: String = "OYUN DURAKLATILDI" if in_match else "AYARLAR & SES"
	draw_string(font, Vector2(0.0, screen_size.y * 0.22), title_str, HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 36, Color.WHITE)

	var bw: float = minf(460.0, screen_size.x - 64.0)
	var bx: float = (screen_size.x - bw) * 0.5

	draw_btn_card(font, Rect2(bx, screen_size.y * 0.30, bw, 60.0), "MUZIK: " + ("ACIK" if opt_music else "KAPALI"), Color(0.2, 0.95, 0.65) if opt_music else Color(0.5, 0.4, 0.5), "tog_music", 21)
	draw_btn_card(font, Rect2(bx, screen_size.y * 0.38, bw, 60.0), "SES EFEKTLERI: " + ("ACIK" if opt_sfx else "KAPALI"), Color(0.2, 0.9, 1.0) if opt_sfx else Color(0.5, 0.4, 0.5), "tog_sfx", 21)
	draw_btn_card(font, Rect2(bx, screen_size.y * 0.46, bw, 60.0), "TITRESIM: " + ("ACIK" if opt_haptic else "KAPALI"), Color(1.0, 0.8, 0.2) if opt_haptic else Color(0.5, 0.4, 0.5), "tog_haptic", 21)
	draw_btn_card(font, Rect2(bx, screen_size.y * 0.54, bw, 60.0), "EKRAN SARSINTISI: " + ("ACIK" if opt_shake else "KAPALI"), Color(0.85, 0.4, 1.0) if opt_shake else Color(0.5, 0.4, 0.5), "tog_shake", 21)

	draw_btn_card(font, Rect2(bx, screen_size.y * 0.65, bw, 66.0), "OYUNA DON" if in_match else "TAMAM", active_neon_color(), "resume", 23)
	if in_match:
		draw_btn_card(font, Rect2(bx, screen_size.y * 0.74, bw, 60.0), "ANA MENUYE CIK", Color(1.0, 0.3, 0.45), "menu", 21)

func render_perks_modal(font: Font) -> void:
	draw_rect(Rect2(Vector2.ZERO, screen_size), Color(0.02, 0.02, 0.06, 0.88), true)
	var accent: Color = active_neon_color()
	draw_string(font, Vector2(0.0, screen_size.y * 0.17), "DALGA " + str(current_wave) + " TEMIZLENDI!", HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 34, accent)
	draw_string(font, Vector2(0.0, screen_size.y * 0.22), "BIR ROGUELITE GUCLENDIRMESI SEC", HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 21, Color.WHITE)

	var cw: float = minf(570.0, screen_size.x - 56.0)
	var cx: float = (screen_size.x - cw) * 0.5
	for i in range(perk_choices.size()):
		var pk: PerkDef = perk_choices[i]
		var cy: float = screen_size.y * 0.27 + float(i) * 142.0
		var box: Rect2 = Rect2(cx, cy, cw, 120.0)
		draw_rect(box, Color(0.06, 0.09, 0.18, 0.96), true)
		draw_rect(box, pk.accent, false, 2.6)
		draw_string(font, Vector2(box.position.x, box.position.y + 46.0), pk.title, HORIZONTAL_ALIGNMENT_CENTER, box.size.x, 26, pk.accent)
		draw_string(font, Vector2(box.position.x, box.position.y + 86.0), pk.desc, HORIZONTAL_ALIGNMENT_CENTER, box.size.x, 18, Color(0.86, 0.92, 1.0))
		add_button(box, "perk_" + str(i))

	var rr_y: float = screen_size.y * 0.27 + 3.0 * 142.0 + 14.0
	draw_btn_card(font, Rect2(cx, rr_y, cw, 60.0), "KARTLARI YENILE (" + str(reroll_cost) + " Cip)", Color(1.0, 0.82, 0.2), "reroll_perks", 20)

func render_gameover_modal(font: Font) -> void:
	draw_rect(Rect2(Vector2.ZERO, screen_size), Color(0.04, 0.01, 0.03, 0.92), true)
	draw_string(font, Vector2(0.0, screen_size.y * 0.19), "SISTEM COKTU", HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 46, Color(1.0, 0.22, 0.38))

	if new_record_flag:
		draw_string(font, Vector2(0.0, screen_size.y * 0.24), "★ YENI REKOR SKOR! ★", HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 24, Color(1.0, 0.9, 0.2))

	draw_string(font, Vector2(0.0, screen_size.y * 0.29), "SKOR: " + str(run_score) + "   |   DALGA: " + str(current_wave), HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 25, Color.WHITE)
	draw_string(font, Vector2(0.0, screen_size.y * 0.34), "KESILEN: " + str(run_kills) + "   |   MAKS KOMBO: x" + str(run_max_combo), HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 19, Color(0.75, 0.88, 1.0))
	draw_string(font, Vector2(0.0, screen_size.y * 0.38), "BU ELDEN KAZANILAN CIP: +" + str(earned_chips), HORIZONTAL_ALIGNMENT_CENTER, screen_size.x, 22, Color(1.0, 0.88, 0.25))

	var bw: float = minf(440.0, screen_size.x - 64.0)
	var bx: float = (screen_size.x - bw) * 0.5
	var cur_y: float = screen_size.y * 0.43

	if not second_chance_used:
		draw_btn_card(font, Rect2(bx, cur_y, bw, 64.0), "SON SANS: +2 CAN & TAM ULTI!", Color(0.2, 1.0, 0.55), "revive", 20)
		cur_y += 76.0

	if not double_chip_claimed and earned_chips > 0:
		draw_btn_card(font, Rect2(bx, cur_y, bw, 60.0), "BONUS: KAZANILAN CIPI 2X KATLA!", Color(1.0, 0.85, 0.2), "double_chips", 19)
		cur_y += 72.0

	draw_btn_card(font, Rect2(bx, cur_y, bw, 66.0), "TEKRAR SALDIR", active_neon_color(), "play", 23)
	cur_y += 76.0
	draw_btn_card(font, Rect2(bx, cur_y, bw, 58.0), "CEPHANELIK & SANDIK", Color(0.85, 0.45, 1.0), "shop", 20)
	cur_y += 68.0
	draw_btn_card(font, Rect2(bx, cur_y, bw, 56.0), "ANA MENU", Color(0.6, 0.7, 0.85), "menu", 20)
