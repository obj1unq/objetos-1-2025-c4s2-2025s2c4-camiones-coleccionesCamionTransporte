// Knight Rider: pesa 500 kilos, peligrosidad 10, 1 bulto
object knightRider {
	method peso() { return 500 }
	method nivelPeligrosidad() { return 10 }
	method bultos() { return 1 }
	method sufrirAccidente() {
		// No hace nada
	}
}

// Arena a granel: peso variable, peligrosidad 1, 1 bulto
object arenaAGranel {
	var property peso = 0
	
	method nivelPeligrosidad() { return 1 }
	method bultos() { return 1 }
	method sufrirAccidente() {
		peso = peso + 20
	}
}

// Bumblebee: pesa 800, peligrosidad 15 (auto) o 30 (robot), 2 bultos
object bumblebee {
	var property esRobot = false
	
	method peso() { return 800 }
	method nivelPeligrosidad() { return if (esRobot) 30 else 15 }
	method bultos() { return 2 }
	method sufrirAccidente() {
		esRobot = !esRobot
	}
}

// Paquete de ladrillos: peso 2*cantidad, peligrosidad 2
object paqueteDeLadrillos {
	var property cantidad = 0
	
	method peso() { return cantidad * 2 }
	method nivelPeligrosidad() { return 2 }
	method bultos() {
		if (cantidad <= 100) return 1
		if (cantidad <= 300) return 2
		return 3
	}
	method sufrirAccidente() {
		cantidad = 0.max(cantidad - 12)
	}
}

// Batería antiaérea: peso 300/200, peligrosidad 100/0
object bateriaAntiaerea {
	var property tieneMisiles = false
	
	method peso() { return if (tieneMisiles) 300 else 200 }
	method nivelPeligrosidad() { return if (tieneMisiles) 100 else 0 }
	method bultos() { return if (tieneMisiles) 2 else 1 }
	method sufrirAccidente() {
		tieneMisiles = false
	}
}

// Residuos radiactivos: peso variable, peligrosidad 200, 1 bulto
object residuosRadiactivos {
	var property peso = 0
	
	method nivelPeligrosidad() { return 200 }
	method bultos() { return 1 }
	method sufrirAccidente() {
		peso = peso + 15
	}
}

// Contenedor portuario: peso 100 + contenido, peligrosidad máxima del contenido
object contenedorPortuario {
	const property cosas = #{}
	
	method peso() { return 100 + cosas.sum({ c => c.peso() }) }
	method nivelPeligrosidad() {
		if (cosas.isEmpty()) return 0
		return cosas.max({ c => c.nivelPeligrosidad() }).nivelPeligrosidad()
	}
	method bultos() { return 1 + cosas.sum({ c => c.bultos() }) }
	method sufrirAccidente() {
		cosas.forEach({ c => c.sufrirAccidente() })
	}
	method agregar(cosa) {
		cosas.add(cosa)
	}
}

// Embalaje de seguridad: peso de lo envuelto, peligrosidad mitad
object embalajeDeSeguridad {
	var property cosaEnvuelta = null
	
	method peso() { return cosaEnvuelta.peso() }
	method nivelPeligrosidad() { return cosaEnvuelta.nivelPeligrosidad() / 2 }
	method bultos() { return 2 }
	method sufrirAccidente() {
		// No hace nada
	}
}

