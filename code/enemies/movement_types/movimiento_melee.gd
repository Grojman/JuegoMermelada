class_name MovimientoMelee extends MovimientoEnemigo

## Persigue al jugador en línea recta.


func calculate_direction() -> Vector2:
	return (direccion_al_jugador() + separacion()).limit_length(1.0)
