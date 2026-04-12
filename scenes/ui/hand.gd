class_name Hand
extends Control



@export var player: Player
@export var char_stats: CharacterStats

# 这里预加载卡牌子场景，这样后续抽卡时可以从代码中实例化卡牌
const CARD_UI_SCENE := preload("res://scenes/card_ui/card_ui.tscn")


func add_card(card: Card) -> void:
	var new_card_ui := CARD_UI_SCENE.instantiate() as CardUI
	add_child(new_card_ui)
	new_card_ui.reparent_requested.connect(_on_card_ui_reparent_requested)
	new_card_ui.card = card
	new_card_ui.parent = self
	new_card_ui.char_stats = char_stats
	new_card_ui.player_modifiers = player.modifier_handler
	_update_cards()

func discard_card(card: CardUI) -> void:
	card.queue_free()
	_update_cards()

func enable_hand() -> void:
	for card: CardUI in get_children():
		card.disabled = false
		if card.is_hovered():
			card.card_state_machine.on_mouse_entered()
	#_update_cards()

func disable_hand() -> void:
	for card: CardUI in get_children():
		card.disabled = true


func _on_card_ui_reparent_requested(child: CardUI) -> void:
	# 用于解决卡牌，移动-》取消时，卡牌提示框不消失的问题
	child.disabled = true
	
	child.reparent(self)
	# 这里用来确保卡牌取消时，卡牌会回到手牌的原来位置
	var new_index := clampi(child.original_index, 0, get_child_count())
	move_child.call_deferred(child, new_index)
	
	# 用于解决卡牌，移动-》取消时，卡牌提示框不消失的问题
	child.set_deferred("disabled", false)
	
	_update_cards()
	
# ===这里扇形手牌中卡牌的位置===
#设置卡牌从左到右y轴位置的曲线，从而实现中间偏高，两边偏低
@export var hand_curve: Curve
#设置卡牌从左到右订单旋转角度，从而实现中间不偏转，左右两边朝对应角度偏转
@export var rotation_curve: Curve

@export var max_rotation_degrees := 10
@export var x_sep := 2
@export var y_min := 5
@export var y_max := -5
# ===这里扇形手牌中卡牌的位置===

# 更新设置扇形手牌
func _update_cards() -> void:
	print('update fan hand card')
	var cards := get_child_count()
	print('card number: ',cards)
	var all_cards_size := Card.SIZE.x * cards + x_sep * (cards - 1)
	var final_x_sep = x_sep
	
	if all_cards_size > size.x && cards > 1:
		final_x_sep = (size.x - Card.SIZE.x * cards) / (cards - 1)
		all_cards_size = size.x

	var offset := (size.x - all_cards_size) / 2
	
	for i in cards:
		var card := get_child(i)
		var t := 0.0 if cards <= 1 else (float(i) / (cards - 1))
		# hand_curve设置扇形手牌中卡牌上下移动的高度
		var y_multiplier := hand_curve.sample(t)
		# rotation_curve设置扇形手牌中卡牌旋转的角度
		var rot_multiplier := rotation_curve.sample(t)
		
		var final_x: float = offset + Card.SIZE.x * i + final_x_sep * i
		var final_y: float = y_min + y_max * y_multiplier
		
		card.position = Vector2(final_x, final_y)
		card.rotation_degrees = max_rotation_degrees * rot_multiplier
		print(card.position)
		print(card.rotation_degrees)
