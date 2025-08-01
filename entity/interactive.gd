extends Area2D

# Run before ready
func set_size(width, height):
	var shape := RectangleShape2D.new()
	shape.size.x = width
	shape.size.y = height
	$CollisionBox.shape = shape
	$CollisionBox.position.x = width / 2
	$CollisionBox.position.y = height / 2

# Run before ready
func add_user_script(id):
	$UserScript.set_script(load("res://generated/%s.gd" % id))

func interact():
	$UserScript.user_script()
