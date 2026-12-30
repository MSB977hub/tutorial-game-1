extends Area2D

const SPEED = 170.0
const DAMAGE = 5

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
var velocity := Vector2.ZERO


func _ready() -> void:
	get_tree().create_timer(4.0).timeout.connect(die)


func launch(target: Vector2) -> void:
	velocity = global_position.direction_to(target) * SPEED


func _physics_process(delta: float) -> void:
	if is_queued_for_deletion():
		return
	anim.rotation = velocity.angle()

	var next := global_position + velocity * delta
	var query := PhysicsRayQueryParameters2D.create(global_position, next)
	var hit := get_world_2d().direct_space_state.intersect_ray(query)
	if hit.is_empty():
		global_position = next
		return

	if hit.collider.is_in_group("player"):
		hit.collider.take_damage(DAMAGE)
	splat(hit.position, hit.normal)
	die()


func splat(point: Vector2, normal: Vector2) -> void:
	anim.reparent(get_parent())    # so it isn't deleted with the ball
	anim.global_position = point + normal * 7.0
	anim.rotation = (-normal).angle()
	anim.animation_finished.connect(anim.queue_free)
	anim.play("splat")


func die() -> void:
	queue_free()
