extends CPUParticles2D

func _ready():
	emitting = true # Start immediately
	
func _process(delta):
	# If the particles are done playing, delete this object
	if not emitting:
		queue_free()
