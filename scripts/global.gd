extends Node

onready var choiced_images = {}
export(Array, Resource) var mixed_animals

onready var names = [
"Limbo",
"Носок Судьбы",
"D҉O҉N҉A҉T҉҉1K҉",
"Føxy",
"HowlClaw","СвяТой_ТапоК","DarK_Knigt","ĴØЌÉŔ","NeZoX","ОпАSнЫй ВоЗрАSт","K♚I♚N♚G",">>¥¥♔Limbo♔¥¥<<","Cr1stal","Lemon4ik","⚡💥BlanderBot💥⚡","Ďęмøņ","3Jlou_4uTep","♠V1RUS♠","ĶpĀčĀB4úĶ","FINISH","Утка_в_тапках","† СтРеЛоК †","Fluffy","©ßЯ†ØÑ","He}I{g@H4uk","Haker♡ˢᶜᵃʳ","W1zarD","Ҕøрзǻя","_LegenDa_","JoKeR :D","Злобный_бульбулятор","Sa[Y]reX","Шаман","AnGeL","Agressor","KiSS_Ka","KoTuk","D_O_M_I_N_A_T_O_R","CJIoHuK","IceStorm","₦ɨ₭€","DoNaT1k","Kak_TaK?","N.E.O.N","Vitaminka","Red_Wolf_777","В_КеДАхХх ↑","CmeTanKa","Mirrox","Aim41K","ShOoTeR","☆Zigzag☆","3aHo3a","LiMon4k","Ceme4ka","SmoKKeR","Lиsичка","Летучий Олень","Nessa","N.E.V.E.N","G.R.I.Z.Z.L.I","AliceFox","I ♥ Cmpaх","ZikZak","4и®КаШ","¤πтими¢т","DIVERSANT_95","Mr.Negotive","-_-RuBiX-_-","Beep Beep I’am Jeep","JIuMoH4eG","Enigma","AņťůMýđäķ","-=HarDcore=-","XuMuK","ÇŤᵱẮχ","3JIou_4uTeP","I am LEGENDA☢❁","K_I_N_G","Pr!zrak?!","Сын_Маминой_Подруги","Cherry","Mr.GameFun","L7ocJleDHuu_CaMyPau","MANDARIN","FeNiKs","Foxy_[P]i]r]a]t]e]","DēFSťrøļķ","ᛖ ০ ρ я ҡ","Эрагон","SkILLzAr","RUDI","Black_Wolf","GaRDeX","Magic","ÇМеLöÇтѢ","Good_Joker","KyKyPy3a","Это_Недоразумение","4eJIoBeK","Чучундра","-k0FFe-","Revers","Ромашка_с_ядом","Суслик_переросток","Alpha","FeLix","Kacnuuckuu_moHcTp","ZeFir","G_L_O_B_A_L","STRANIK","FoXy","Y2J","Queenie","•Zǿ♍Đi","Cherry_Pie","DEADSHOT","Сherry","Hanter","SIREX","Fantasy","Дедушка с веслом","Бесшмертная_Бестия","Bambi","MamBa","MiNi_ZLoB@","Slasher","IIyJLu_oT_6a6yJLu","MaxTheGamer","ПА|","B_R_O_L_Y_K","DELIRIOUS►PLAY","Vito_Scaletta","MQ","GADZILO","СТАРЫЙ ДРУГ","4eByRaShKa","Kefir","JayS","NedStreX","T@NK pr!zrak","НУБОкиплер","Ezios","Mr. Zamo","Sweetheart","VeroN","Канеки кен","Fire fly","♔𝒢𝒜𝑀𝐸~oVeR♔","ArTeMk@","HELL™BOY","Палач","Bubbly","Doc","TauRus","¤Argon¤","CyxarЬIk","NyanCat","G[A]Me[R]","G_R_1_Z_Z","MaJIeHKuu’ KaIIuTa[H]","FrizYT","RedHulk","Assassin","Чучело","Шалтай","ШИПОКРЫЛ","Bella","Klaimmor","Fazer","Frost1k","LeMoN","Я_вернулась","FireBOY","Forever","Kitty","Lixo","Tekilla","WildHare","Jasper","Teнь",":AnGeL:","Doctor","KoTuk 400kg","NoName","Акива","Cherry Lips","Rpu3Jlu","Skrill","МOIIIK@","4EVERALON3","Barmaley","Bаunty","Coco","EzzzBOX","N0len","SkyDeaD","Dark_Reaper","E2E4","GhOsTiK","Kuki","Агент007","Dante","InKey","ISTRIBITEL","KILL_StAlKeR","M0nika","MeLisa","Piffy","SkOrPiOnUs","Амон_ра","Dazz","XFaZe","ZABY","Darz","HITM@N","LAS|SA","Link","Liona","Morkov4ik","Mr.Agressor","Безумный_автобус","Лапочка","DeMpDeeZ","FlooMeer","GameMen","GONZO","Kuku","L_A_R_o_N","Miss Priss","MonAmourKa","NAFYL","Nettron","NightKi11er","RaVeN","ZEE","Загорелая роза","Слеш","ᴋᴇғɪʀᴄʜɪᴋ","BaRsIk","Gabby","He4ayHo","Iguana","Klaus","Muhammad","Sting","Миллди","Chpon’k po golowam","Dustup","EnderDe","Essence","HouruSinkara","Kisa","LeamuR","MoDiE","Speed","SpeedBeast","Ама3онка","Каби","Aie","Ballistic","Beautiful","Black Look","BORODOTA","Cherro","Chilly","Dark wolf","Enroxes","Howfaralice","KiberTron","Mist(er)ror","Mo1oko","P@werate","PRO_Game","Оdїnokiy Воlk","Artcross","AsmodeuZ","Bambina","ElectroInUp"
]

onready var name_of_the_enemy

var win_streak: int = 0
var mix_scores: int

var enabled_animals = []

var img1 = load("res://sprites/back.jpg")

var mute = false


func _ready():
	randomize()
	names.shuffle()
	name_of_the_enemy  = Global.names[rand_range(0, Global.names.size())]
	var img_rid1 = RID(img1)
	VisualServer.black_bars_set_images(img_rid1, img_rid1, img_rid1, img_rid1)

