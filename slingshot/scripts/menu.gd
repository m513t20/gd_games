extends CanvasLayer

func result(hits):
	visible = true
	$Center/Buttons/Play.text = "Ещё раз"
	if hits > 0:
		$Center/Buttons/Title.text = "Победа! Разбито: %d" % hits
	else:
		$Center/Buttons/Title.text = "Мимо!"

func exit_game():
	get_tree().quit()
